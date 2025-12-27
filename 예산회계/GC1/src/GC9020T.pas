unit GC9020T;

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
   Grids,
   DBGrids,
   Db,
   DBClient,
   StdCtrls,
   Mask,
   DBCtrls,
   Buttons,
   ExtCtrls,
   ADODB;

type
   TGC9020S = class(TForm)
      DS1: TDataSource;
      DSga1code: TDataSource;
      Panel1: TPanel;
      bbt_input: TBitBtn;
      bbt_delete: TBitBtn;
      BitBtnSav: TBitBtn;
      bbt_print: TBitBtn;
      bbt_close: TBitBtn;
      Panel2: TPanel;
      Panel3: TPanel;
      DBEditCCD: TDBEdit;
      DBEditCODNAME: TDBEdit;
      DBGrid2: TDBGrid;
      Panel4: TPanel;
      DBGrid1: TDBGrid;
      CDSetga1code: TADOQuery;
      CDSet1: TADOQuery;
      CDSetga1codeCODEGUBN: TStringField;
      CDSetga1codeCODNAME: TStringField;
      CDSetga1codeCLASS: TStringField;
      CDSetga1codeJOBID: TStringField;
      CDSet1CODEGUBN: TStringField;
      CDSet1CCD: TStringField;
      CDSet1CODNAME: TStringField;
      CDSet1ETC: TStringField;
      CDSet1SORT: TBCDField;
      CDSet1YN: TStringField;
      CDSet1CODNM2: TStringField;
      CDSet1FLAG: TStringField;
      Panel5: TPanel;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_closeClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_inputClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DBEditCCDChange(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
      procedure bbt_printClick(Sender: TObject);
   private
      rc: Integer;
      { Private declarations }
      procedure pc_MasteSelect;
      procedure pc_DetailSelect;
   public
      { Public declarations }
   end;

var
   GC9020S: TGC9020S;

implementation

uses GCCommon,
   GCCMNDMT,
   GC9020T1;

{$R *.DFM}

procedure TGC9020S.pc_MasteSelect;
begin
   with CDSetga1code do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      // 회계관련된 코드만 가져온다.
      Sql.Text := 'SELECT * FROM CCCODELT                      '
         + ' WHERE CODEGUBN between ''101'' and ''157'' '
         + ' ORDER BY CODEGUBN, CODNAME                 ';
      Open;
      EnableControls;
   end;
end;

procedure TGC9020S.pc_DetailSelect;
begin
   with CDSet1 do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      Sql.Text := 'SELECT CODEGUBN, CCD, CODNAME, ETC, SORT, CODNM2, YN, '' '' FLAG '
         + ' FROM CCCODEST                               '
         + ' WHERE CODEGUBN = ''' + DBEditCCD.Text + ''' '
         + ' ORDER BY CCD                                ';
      EnableControls;
      Open;
   end;
end;

procedure TGC9020S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GC9020S := nil;
   Action := caFree;
end;

procedure TGC9020S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC9020S.BitBtnSavClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
begin
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;

   try
      with CDSet1 do
      begin
         DisableControls;
         First;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         while not EOF do
         begin
            wQuery.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into CCCODEST  	'
                  + ' (    CCD               '
                  + '    , CODEGUBN          '
                  + '    , CODNAME           '
                  + '    , ETC               '
                  + '    , SORT              '
                  + '    , YN                '
                  + '    , CODNM2    )       '
                  + ' values                 '
                  + '  (   rtrim(''' + FieldByName('CCD').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('CODEGUBN').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('CODNAME').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('ETC').AsString + ''') '
                  + '    , ' + intTostr(FieldByName('SORT').AsInteger)
                  + '    , rtrim(''' + FieldByName('YN').AsString + ''') '
                  + '    , rtrim(''' + FieldByName('CODNM2').AsString + '''))';
               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update CCCODEST  '
                  + '    set CODNAME	 = rtrim(''' + FieldByName('CODNAME').AsString + ''') '
                  + '      , ETC	     = rtrim(''' + FieldByName('ETC').AsString + ''') '
                  + '      , SORT	   = ' + intTostr(FieldByName('SORT').AsInteger)
                  + '      , YN	     = rtrim(''' + FieldByName('YN').AsString + ''') '
                  + '      , CODNM2	 = rtrim(''' + FieldByName('CODNM2').AsString + ''') '
                  + '  where CODEGUBN = rtrim(''' + FieldByName('CODEGUBN').AsString + ''') '
                  + '    and CCD	     = rtrim(''' + FieldByName('CCD').AsString + ''') ';
               wQuery.ExecSQL;
            end;

            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         CDSet1.EnableControls;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;
   CDSet1.EnableControls;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   pc_DetailSelect;
   MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC9020S.bbt_deleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete CCCODEST  '
            + '  where CODEGUBN	 = ''' + CDSetga1code.FieldByName('CODEGUBN').AsString + ''''
            + '    and CCD       = ''' + CDSet1.FieldByName('CCD').AsString + '''';
         wQuery.ExecSQL;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;
   end;

   CDSet1.Delete;
   pc_DetailSelect;
   MessageDlg('삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

procedure TGC9020S.bbt_inputClick(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;
   CDSet1.Append;
   DBGrid2.SelectedIndex := 0;
   DBGrid2.SetFocus;
end;

procedure TGC9020S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes:
            begin
               BitBtnSavClick(Sender);
               if rc <> 0 then
                  CanClose := False;
            end;
         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

procedure TGC9020S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('FLAG').AsString := 'I';
   CDSet1.FieldByName('CODEGUBN').AsString := CDSetga1code.FieldByName('CODEGUBN').AsString;
   CDSet1.FieldByName('YN').AsString := 'Y';
end;

procedure TGC9020S.DBEditCCDChange(Sender: TObject);
begin
   pc_DetailSelect;
end;

procedure TGC9020S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if Length(CDSet1.FieldByName('CCD').AsString) > 4 then
      MessageDlgTimer('코드를 4자리 이하로 입력하십시요');
end;

procedure TGC9020S.FormShow(Sender: TObject);
begin
   pc_MasteSelect;
end;

procedure TGC9020S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC9020S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
   //합계금액을 구하는 로직을 다른 이벤트로 보내야 한다.
   if (Key = #13) then
   begin
      if (DBGrid2.SelectedIndex) < (DBGrid2.Columns.Count - 1) then
         DBGrid2.SelectedIndex := DBGrid2.SelectedIndex + 1
      else
         CDSet1.Next;

      DBGrid2.SetFocus;
   end;
end;

procedure TGC9020S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
      MessageDlgTimer('출력할 자료가 없습니다 !');
      Exit;
   end;

   try
      ShowWait(005);
      Application.ProcessMessages;

      GC9020S1 := TGC9020S1.create(Application);
      GC9020S1.QRLabelSubject.Caption := CDSetga1code.FieldByName('CODNAME').AsString;
      GC9020S1.QuickRep1.Preview

   finally
      GC9020S1 := nil;
      GC9020S1.Free;
   end;
end;

end.
