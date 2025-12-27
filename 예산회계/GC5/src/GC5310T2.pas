unit GC5310T2;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Db,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Grids,
   Variants,
   DBGrids,
   ADODB;

type
   TGC5310S2 = class(TForm)
      DBGrid1: TDBGrid;
      pn_job: TPanel;
      DS1: TDataSource;
      bbt_input: TBitBtn;
      BitBtnSav: TBitBtn;
      bbt_close: TBitBtn;
      bbt_delete: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1CCD: TStringField;
      CDSet1CODNAME: TStringField;
      CDSet1CODEGUBN: TStringField;
      CDSet1ETC: TStringField;
      CDSet1NEWUP: TStringField;
      bbt_Excel: TBitBtn;
      procedure bbt_inputClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet1_1NewRecord(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_deleteClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure bbt_ExcelClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5310S2: TGC5310S2;

implementation
uses GCCommon,
   GC7DMT;
{$R *.DFM}

procedure TGC5310S2.bbt_inputClick(Sender: TObject);
begin
   if not (CDSet1.Active) then
      Exit;

   CDSet1.Append;
   DBGrid1.EditorMode := True;
   DBGrid1.SelectedIndex := 0;
   DBGrid1.SetFocus;
end;

procedure TGC5310S2.BitBtnSavClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
   st_etc: string;
begin
   Screen.Cursor := crHourGlass;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet1 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;
         DisableControls;
         First;

         while not EOF do
         begin
            lQuery.Sql.Clear;
            // 추가일경우
            if FieldByName('NEWUP').AsString = 'I' then
            begin
               lQuery.sql.add(' INSERT INTO CCCODEST   ');
               lQuery.sql.add('        (  CODEGUBN, ');
               lQuery.sql.add('           CCD,  ');
               lQuery.sql.add('           CODNAME,   ');
               lQuery.sql.add('           ETC   ) ');
               lQuery.sql.add('    VALUES           ');
               lQuery.sql.add('        ( ''' + FieldByName('CODEGUBN').AsString + ''',');
               lQuery.sql.add('          ''' + FieldByName('CCD').AsString + ''',');
               if VarIsNull(FieldByName('CODNAME').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('        ''' + st_etc + ''',');
               end
               else
               begin
                  lQuery.sql.add('        ''' + FieldByName('CODNAME').AsString + ''',');
               end;
               if VarIsNull(FieldByName('ETC').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('        ''' + st_etc + ''')');
               end
               else
               begin
                  lQuery.sql.add('        ''' + FieldByName('ETC').AsString + ''')');
               end;
               lQuery.ExecSQL;
            end
            else
               if FieldByName('NEWUP').AsString = 'E' then
            begin
               lQuery.sql.add(' UPDATE CCCODEST SET ');
               if VarIsNull(FieldByName('CODNAME').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('   CODNAME  = ''' + st_etc + ''',');
               end
               else
               begin
                  lQuery.sql.add('   CODNAME  = ''' + FieldByName('CODNAME').AsString + ''',');
               end;
               if VarIsNull(FieldByName('ETC').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('   ETC      = ''' + st_etc + '''');
               end
               else
               begin
                  lQuery.sql.add('   ETC      = ''' + FieldByName('ETC').AsString + '''');
               end;
               lQuery.sql.add(' WHERE CODEGUBN = ''' + FieldByName('CODEGUBN').AsString + '''');
               lQuery.sql.add('   AND CCD      = ''' + FieldByName('CCD').AsString + '''');
               lQuery.ExecSQL;
            end;
            Next;
         end;
      end;

   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;

   CDSet1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet1.Close;
   CDSet1.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC5310S2.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5310S2.FormShow(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      // 화폐코드 조회
      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT  ');
         Sql.Add(' B.CODEGUBN CODEGUBN,  ');
         Sql.Add(' B.CCD      CCD,  ');
         Sql.Add(' B.CODNAME  CODNAME,   ');
         Sql.Add(' B.ETC      ETC, ');
         Sql.Add(' ''''       NEWUP ');
         Sql.Add(' FROM CCCODELT A, CCCODEST B  ');
         Sql.Add(' WHERE ');
         Sql.Add(' A.CODEGUBN = B.CODEGUBN  ');
         Sql.Add(' AND A.CODEGUBN = ''157'' ');
         Open;
      end;

   finally
      HideWait;
      DBGrid1.SetFocus;
   end;
end;

procedure TGC5310S2.CDSet1_1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('YN').AsString := 'Y';
   CDSet1.FieldByName('CODEGUBN').AsString := '157'; //화폐코드
end;

procedure TGC5310S2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC5310S2 := nil;
end;

procedure TGC5310S2.DBGrid1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5310S2.bbt_deleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   if (CDSet1.RecordCount = 0) then
      Exit;
   if MessageDlg('화폐코드는 전체시스템에서 사용합니다.' + chr(13) +
      '삭제시 시스템에 영향을 줄수 있습니다.' + chr(13) +
      '삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   with CDSet1 do
   begin
      if CDSet1.FieldByName('NEWUP').AsString <> 'I' then
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         try
            lQuery.Sql.Clear;
            lQuery.sql.add('DELETE FROM CCCODEST ');
            lQuery.sql.add(' WHERE CODEGUBN = ''' + FieldByName('CODEGUBN').AsString + '''');
            lQuery.sql.add('   AND CCD      = ''' + FieldByName('CCD').AsString + '''');
            lQuery.ExecSQL;
         except
            on E: Exception do
            begin
               llRc := rollback_work(lQuery);
               MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
               lQuery.Destroy;
               Exit;
            end;
         end;
         llRc := commit_work(lQuery);
         lQuery.Destroy;
      end;
   end;
   CDSet1.Delete;
   CDSet1.Close;
   CDSet1.Open;
end;

procedure TGC5310S2.CDSet1AfterScroll(DataSet: TDataSet);
begin
   (* 신규등록이 아닐경우는 코드,코드명 수정불가능*)
   if (CDSet1.FieldByName('NEWUP').AsString <> 'I') then
   begin
      DBGrid1.Columns.Items[0].ReadOnly := True;
      DBGrid1.Columns.Items[1].ReadOnly := True;

      (* 원화(CCD= '0')이면 환율수정할수 없음 *)
      if CDSet1.FieldByname('CCD').AsString = '0' then
         DBGrid1.Columns.Items[2].ReadOnly := True;
      DBGrid1.SelectedIndex := 2;
   end
   else
   begin
      DBGrid1.Columns.Items[0].ReadOnly := False;
      DBGrid1.Columns.Items[1].ReadOnly := False;
      DBGrid1.Columns.Items[2].ReadOnly := False;
      DBGrid1.SelectedIndex := 0;
   end;

   DBGrid1.SetFocus;
end;

procedure TGC5310S2.CDSet1CalcFields(DataSet: TDataSet);
begin
   CDSet1.FieldByName('CaCUR_UNT').AsString := '1';
end;

procedure TGC5310S2.CDSet1NewRecord(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('CODEGUBN').AsString := '157';
      FieldByName('NEWUP').AsString := 'I';
   end;
end;

procedure TGC5310S2.CDSet1AfterEdit(DataSet: TDataSet);
begin
   with CDSET1 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E';
   end;
end;

procedure TGC5310S2.bbt_ExcelClick(Sender: TObject);
begin
   if not CDSet1.Active or (CDSet1.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   CDSToExcel(CDSet1);

end;

end.
