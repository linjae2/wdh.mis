unit GC5030T;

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
   Grids,
   DBGrids,
   StdCtrls,
   DBCtrls,
   Mask,
   ComCtrls,
   Buttons,
   ExtCtrls,
   ADODB;

type
   TGC5030S = class(TForm)
      pn_cond: TPanel;
      Label3: TLabel;
      pn_job: TPanel;
      bbt_save: TBitBtn;
      bbt_Exit: TBitBtn;
      DBGrid1: TDBGrid;
      DS1: TDataSource;
      ed_ACCT_CD: TEdit;
      bbt_select: TBitBtn;
      bbt_New: TBitBtn;
      bbt_delete: TBitBtn;
      pn_master: TPanel;
      sp_kbn: TSpeedButton;
      sp_OK: TSpeedButton;
      pn_key: TPanel;
      Label8: TLabel;
      dbed_acct: TDBEdit;
      dblcombx_acct: TDBLookupComboBox;
      Label1: TLabel;
      DBEdit1: TDBEdit;
      DBLookupComboBox1: TDBLookupComboBox;
      CDSet1: TADOQuery;
      CDSet1bud_acct_cd: TStringField;
      CDSet1acct_cd: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuBUD_ACCT_CD: TStringField;
      CDSet1record_type: TStringField;
      BitBtn2: TBitBtn;
      bbt_Excel: TBitBtn;
      procedure bbt_saveClick(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure bbt_selectClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_AddClick(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure bbt_NewClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure CDSet1AfterClose(DataSet: TDataSet);
      procedure ADOQuery1AfterClose(DataSet: TDataSet);
      procedure ADOQuery1AfterEdit(DataSet: TDataSet);
      procedure ADOQuery1AfterScroll(DataSet: TDataSet);
      procedure ADOQuery1NewRecord(DataSet: TDataSet);
      procedure BitBtn2Click(Sender: TObject);
      procedure dbed_acctChange(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
   private
      { Private declarations }
      procedure pc_Cdset_pro(st_AcctCd: string);
      function fc_Cdset_ChangeCount: Integer;

   public
      { Public declarations }
   end;

var
   GC5030S: TGC5030S;

implementation

uses GCCommon,
   mUtils,
   GC7DMT,
   GC9002T1;

{$R *.DFM}

function TGC5030S.fc_Cdset_ChangeCount: Integer;
begin
   with CDSet1 do
   begin
      if State in [dsEdit, dsInsert] then
         Post;
      DisableControls;
      First;
      while not EOF do
      begin
         if FieldByName('RECORD_TYPE').AsString <> 'Q' then
         begin
            Result := 1;
            exit;
         end;
         Next;
      end;
   end;
   Result := 0;
   CDSet1.EnableControls;

end;

procedure TGC5030S.pc_Cdset_pro(st_AcctCd: string);
begin
   st_AcctCd := Trim(st_AcctCd + '%');
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT A.BUD_ACCT_CD  BUD_ACCT_CD,	       '); //* 예산계정코드   */
      Sql.Add('       A.ACCT_CD      ACCT_CD,        '); //* 계정코드       */
      Sql.Add('       ''Q''          RECORD_TYPE   '); //* 신규,갱신여부  */
      Sql.Add('  FROM GCBGACCT A	         ');
      Sql.Add(' WHERE A.BUD_ACCT_CD LIKE   ''' + st_AcctCd + '''');
      Sql.Add('   ORDER BY  A.ACCT_CD	 ');
      Open;
   end;
end;

procedure TGC5030S.bbt_saveClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   Screen.Cursor := crHourGlass;

   with CDSet1 do
   begin
      if State in [dsEdit, dsInsert] then
         Post;
      DisableControls;
      First;
      while not EOF do
      begin
         if FieldByName('LuBUD_ACCT_CD').AsString = EmptyStr then
         begin
            MessageDlgTimer('예산계정과목을 정확하게 입력하십시요.');
            DBEdit1.SetFocus;
            Abort;
         end;
         if FieldByName('LuACCT_CD').AsString = EmptyStr then
         begin
            MessageDlgTimer('계정과목을 정확하게 입력하십시요.');
            dbed_Acct.SetFocus;
            Abort;
         end;
         next;
      end;
      EnableControls;
   end;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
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
            if FieldByName('RECORD_TYPE').AsString = 'I' then
            begin
               lQuery.sql.add(' INSERT INTO GCBGACCT   ');
               lQuery.sql.add('             (BUD_ACCT_CD, ');
               lQuery.sql.add('              ACCT_CD) ');
               lQuery.sql.add('       VALUES           ');
               lQuery.sql.add('             (rtrim(''' + FieldByName('BUD_ACCT_CD').AsString + '''),');
               lQuery.sql.add('              rtrim(''' + FieldByName('ACCT_CD').AsString + ''') )');
               lQuery.ExecSQL;
            end
            else
               if FieldByName('RECORD_TYPE').AsString = 'E' then
            begin
               lQuery.sql.add('           	UPDATE GCBGACCT SET ');
               lQuery.sql.add('           	       BUD_ACCT_CD  = rtrim(''' + FieldByName('BUD_ACCT_CD').AsString + ''')');
               lQuery.sql.add('           	 WHERE ACCT_CD = ''' + FieldByName('ACCT_CD').AsString + '''');
               lQuery.ExecSQL;
            end;
            if (FieldByName('RECORD_TYPE').AsString = 'I') or (FieldByName('RECORD_TYPE').AsString = 'E') then
            begin
               lQuery.sql.add('           	UPDATE GCCACCTT SET ');
               lQuery.sql.add('                    BUD_CALC     = ''2'',');
               lQuery.sql.add('           	       BUD_YN       = ''Y'',');
               lQuery.sql.add('           	       BUD_CD       = rtrim(''' + FieldByName('BUD_ACCT_CD').AsString + '''),');
               lQuery.sql.add('           	       BUD_ACCT_CD  = rtrim(''' + FieldByName('BUD_ACCT_CD').AsString + ''') ');
               lQuery.sql.add('           	 WHERE ACCT_CD = ''' + FieldByName('ACCT_CD').AsString + '''');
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

procedure TGC5030S.DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
   DataCol: Integer; Column: TColumn; State: TGridDrawState);
begin
   //필드의 상태에 따라 그리드의 색깔을 바꾼다.
   if Column.ReadOnly then
      Column.Color := $00DADADA
   else
      Column.Color := clWindow;
end;

procedure TGC5030S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if CDSet1.State in [dsInsert, dsEdit] then
      CDSet1.Post;
   if fc_Cdset_ChangeCount < 1 then
      Exit;
   case MessageDlg('수정된 사항을 저장하시겠습니까?',
      mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes: bbt_SaveClick(Sender);
      mrCancel:
         begin
            DBGrid1.SetFocus;
            CanClose := False;
            Exit;
         end;
   end;
end;

procedure TGC5030S.bbt_selectClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;
      CDSet1.Close;
      pc_Cdset_pro(ed_ACCT_CD.Text);
      if CDSet1.Eof then
      begin
         MessageDlg('조회자료가 없습니다.', mtInformation, [mbOK], 0);
         Exit;
      end
      else
         if not (CDSet1.Eof) then
      begin
         (*계정과목+부서는 수정할수 없도록 비활성화 *)
         DetailEnabledChange(Self, pn_Key, False);
         pn_Master.Enabled := True;
         DBGrid1.Color := clWindow;
         DBGrid1.SetFocus;
      end;

      //CDSet1.IndexFieldNames := 'DEPT_CD';
      //CDSet1.First;

   finally
      HideWait;
   end;

end;

procedure TGC5030S.DS1DataChange(Sender: TObject; Field: TField);
begin
   bbt_Save.Enabled := True;
end;

procedure TGC5030S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5030S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5030S := nil;
end;

procedure TGC5030S.FormShow(Sender: TObject);
begin
   ed_ACCT_CD.Text := '';
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet20);

   GC7DMS.pc_CDSetAC_pro;
   ed_ACCT_CD.SetFocus;
   bbt_selectClick(Sender);
end;

procedure TGC5030S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5030S.bbt_AddClick(Sender: TObject);
begin
   CDSet1.Append;
   CDSet1.FieldByName('RECORD_TYPE').AsString := 'I';
   DBGrid1.SetFocus;
end;

procedure TGC5030S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('RECORD_TYPE').AsString <> 'I' then
      CDSet1.FieldByName('RECORD_TYPE').AsString := 'U'
end;

procedure TGC5030S.bbt_NewClick(Sender: TObject);
begin
   //  if CDSet1.ReadOnly then CDSet1.ReadOnly := False;
   if not (CDSet1.Active) then
      CDSet1.Open;
   CDSet1.Append;
   CDSet1.FieldByName('RECORD_TYPE').AsString := 'I';
end;

procedure TGC5030S.bbt_deleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin

   if MessageDlg('예산계정코드에 [편성구분, 편성방법] 지워집니다., 그래도 자료를 삭제하시겠습니까?',
      mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   Screen.Cursor := crHourGlass;
   if CDSet1.FieldByName('record_type').AsString = 'I' then
   begin
      CDSet1.Delete;
      exit;
   end;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet1 do
      begin
         lQuery.Sql.Clear;
         // 추가일경우
         if FieldByName('record_type').AsString <> 'I' then
         begin
            lQuery.sql.add('    DELETE FROM GCBGACCT  ');
            lQuery.sql.add('     WHERE BUD_ACCT_CD = ''' + FieldByName('BUD_ACCT_CD').AsString + '''');
            lQuery.sql.add('       AND ACCT_CD = ''' + FieldByName('ACCT_CD').AsString + '''');
            lQuery.ExecSQL;

            lQuery.Sql.Clear;
            lQuery.sql.add('    UPDATE GCCACCTT SET ');
            lQuery.sql.add('           BUD_YN      = '''',');
            lQuery.sql.add('           BUD_CALC     = '''',');
            lQuery.sql.add('           BUD_CD       = '''',');
            lQuery.sql.add('           BUD_ACCT_CD  = '''' ');
            lQuery.sql.add('     WHERE ACCT_CD = ''' + FieldByName('ACCT_CD').AsString + '''');

            lQuery.ExecSQL;

         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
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
   MessageDlg('삭제되었습니다.!!', mtInformation, [mbOK], 0);
   DBGrid1.SetFocus;

end;

procedure TGC5030S.CDSet1NewRecord(DataSet: TDataSet);
begin
   pn_Master.Enabled := True;
   DetailEnabledChange(Self, pn_Key, True);
   DBEdit1.SetFocus;
end;

procedure TGC5030S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   bbt_Delete.Enabled := True;
   //  bbt_Delete.Enabled := Not(CDSet1.ReadOnly);
end;

procedure TGC5030S.CDSet1AfterClose(DataSet: TDataSet);
begin
   DBGrid1.Color := $00DADADA;
   pn_Master.Enabled := False;
end;

procedure TGC5030S.ADOQuery1AfterClose(DataSet: TDataSet);
begin
   DBGrid1.Color := $00DADADA;
   pn_Master.Enabled := False;

end;

procedure TGC5030S.ADOQuery1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('RECORD_TYPE').AsString <> 'I' then
      CDSet1.FieldByName('RECORD_TYPE').AsString := 'U'

end;

procedure TGC5030S.ADOQuery1AfterScroll(DataSet: TDataSet);
begin
   bbt_Delete.Enabled := True;

end;

procedure TGC5030S.ADOQuery1NewRecord(DataSet: TDataSet);
begin
   pn_Master.Enabled := True;
   DetailEnabledChange(Self, pn_Key, True);
   DBEdit1.SetFocus;

end;

procedure TGC5030S.BitBtn2Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      dbed_acct.Text := GC9002S1.sAcctCd;

   GC9002S1.Free;

end;

procedure TGC5030S.dbed_acctChange(Sender: TObject);
begin
   dblcombx_acct.KeyValue := dbed_acct.Text;

end;

procedure TGC5030S.bbt_ExcelClick(Sender: TObject);
begin
   if not CDSet1.Active or (CDSet1.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   CDSToExcel(CDSet1);

end;

end.
