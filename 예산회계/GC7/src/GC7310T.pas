//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7310S - 고정자산내용년수변경등록)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7310T;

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
   StdCtrls,
   Buttons,
   ComCtrls,
   ExtCtrls,
   Mask,
   DBCtrls,
   Db,
   Variants,
   ADODB;

type
   TGC7310S = class(TForm)
      Panel3 : TPanel;
      BitBtnSav : TBitBtn;
      BitBtnEnd : TBitBtn;
      DS1 : TDataSource;
      Panel2 : TPanel;
      Label3 : TLabel;
      rg1 : TRadioGroup;
      Label1 : TLabel;
      Label2 : TLabel;
      Label4 : TLabel;
      dtp_app : TDateTimePicker;
      ed_enduyr : TEdit;
      Label5 : TLabel;
      Panel1 : TPanel;
      Label9 : TLabel;
      Panel4 : TPanel;
      Label12 : TLabel;
      ed_mgtno : TEdit;
      cbo_acct : TComboBox;
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_dept : TEdit;
      CDSET_MGT : TADOQuery;
      CDSet_ACC : TADOQuery;
      CDSet_ACCacct_cd : TStringField;
      CDSet1 : TADOQuery;
      CDSET_CHK : TADOQuery;
      BitBtn5 : TBitBtn;
      st_acct : TStaticText;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure rg1Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure BitBtnSavClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure cbo_acctKeyPress(Sender : TObject; var Key : Char);
      procedure ed_mgtnoKeyPress(Sender : TObject; var Key : Char);
      procedure BitBtn5Click(Sender : TObject);
      procedure ed_mgtnoChange(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7310S : TGC7310S;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC9005T1;                                      //ccc111p1,

{$R *.DFM}

procedure TGC7310S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7310S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7310S.rg1Click(Sender : TObject);
begin
   case rg1.ItemIndex of
      0 :
         begin
            Panel1.Visible := True;
            Panel4.Visible := False;
            ed_mgtno.SetFocus;
         end;
      1 :
         begin
            Panel1.Visible := False;
            Panel4.Visible := True;
            //cbo_acct.DropDownCount;
         end;
   end;
end;

procedure TGC7310S.DBLCBoxCUFAClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCUFA.KeyValue;
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct.Clear;
      while not EOF do
      begin
         cbo_acct.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;

end;

procedure TGC7310S.BitBtnSavClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if (Trim(ed_mgtno.Text) = '') and (Trim(cbo_acct.Text) = '') then
   begin
      MessageDlgTimer('관리번호 또는 계정과목 를 입력하세요');
      ed_enduyr.SetFocus;
      Exit;
   end;

   if ed_enduyr.Text = '' then
   begin
      MessageDlgTimer('내용년수을 입력하세요.');
      ed_enduyr.SetFocus;
      Abort;
   end;

   // 관리번호가 관리부서에 속하는지 체크
   Screen.Cursor := crHourGlass;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.MGTNO  MGTNO, A.ENDUYR ENDUYR ');
      Sql.Add('   FROM GCFXASTT A, GCFXASDT B ');
      Sql.Add('  WHERE A.MGTNO = B.MGTNO ');
      case rg1.ItemIndex of
         0 : Sql.Add('   AND A.MGTNO = ' + '''' + ed_mgtno.Text + '''');
         1 : Sql.Add('   AND A.ACCT_CD = ' + '''' + cbo_acct.Text + '''');
      end;
      Sql.Add('    AND B.SEQNO = 1 ');
      Sql.Add('    AND (ISNULL(B.DEAL_DTE, '' '') = '' '' OR B.DEAL_DTE > ''19981231'') ');
      Open;
   end;
   if CDSet1.RecordCount < 1 then
   begin
      MessageDlgTimer('조건에 해당하는 자료가 없습니다.');
      Screen.Cursor := crDefault;
      Exit;
   end;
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
            lQuery.Sql.Add(' SELECT MGTNO  FROM GCFADYHT ');
            lQuery.Sql.Add('   WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.Sql.Add('     AND APPDTE = ''' + FormatDateTime('yyyymmdd', dtp_app.Date) + ''' ');
            lQuery.Open;
            if lQuery.RecordCount > 0 then
            begin
               lQuery.Sql.Clear;
               lQuery.Sql.Add(' UPDATE GCFADYHT  SET ');
               lQuery.Sql.Add('        REG_USR      =  ''' + gUserId + ''',');
               lQuery.Sql.Add('        ENDUYR       =  ''' + ed_enduyr.Text + ''',');
               lQuery.Sql.Add('        REGDTE       =  CONVERT(VARCHAR(08), GETDATE(), 112),');
               lQuery.Sql.Add('        OLD_ENDUYR   =  ENDUYR ');
               lQuery.Sql.Add('  WHERE MGTNO  =  ''' + FieldByName('MGTNO').AsString + '''');
               lQuery.Sql.Add('    AND APPDTE =  ''' + FormatDateTime('yyyymmdd', dtp_app.Date) + '''');
               lQuery.ExecSQL;
            end
            else
            begin
               lQuery.Sql.Clear;
               lQuery.Sql.Add('INSERT INTO GCFADYHT (MGTNO,  APPDTE, REG_USR, ');
               lQuery.Sql.Add('                      ENDUYR, REGDTE, OLD_ENDUYR)  ');
               lQuery.Sql.Add(' VALUES ');
               lQuery.Sql.Add('             (''' + FieldByName('MGTNO').AsString + ''',');
               lQuery.Sql.Add('              ''' + FormatDateTime('yyyymmdd', dtp_app.Date) + ''',');
               lQuery.Sql.Add('              ''' + gUserId + ''',');
               lQuery.Sql.Add('              ''' + ed_enduyr.Text + ''',');
               lQuery.Sql.Add('              CONVERT(VARCHAR(08), GETDATE(), 112),');
               lQuery.Sql.Add('              ''' + ed_enduyr.Text + ''')');
               lQuery.ExecSQL;
            end;
            // 내용연수
            lQuery.Sql.Clear;
            lQuery.sql.add('    UPDATE GCFXASTT SET ');
            lQuery.sql.add('           ENDUYR  = ' + ed_enduyr.Text + ',');
            lQuery.sql.add('           UPDT_DTE =  ''' + FormatDateTime('yyyymmdd', Date) + ''',');
            lQuery.sql.add('           UPDTPS   = ''' + gUserId + '''');
            lQuery.sql.add('     WHERE MGTNO    = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.ExecSQL;

            Next;
         end;
      end;
   except
      on E : Exception do
      begin
         Screen.Cursor := crDefault;
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         CDSet1.EnableControls;
         lQuery.Destroy;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   llRc := commit_work(lQuery);
   CDSet1.EnableControls;
   Screen.Cursor := crDefault;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7310S.FormShow(Sender : TObject);
begin
   dtp_app.date := Date;

   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   ed_dept.Text := gUserDept;

   // 자산관리 부서해당 계정코드 설정
   DBLCBoxCUFAClick(Sender);

end;

procedure TGC7310S.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      DBLCBoxCUFA.KeyValue := ed_dept.Text;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7310S.ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
   begin
      with CDSet_MGT do
      begin
         Sql.Clear;
         Sql.Add(' SELECT A.ACCT_CD, B.ACCT_NM FROM GCFXASTT A, GCCACCTT B   ');
         Sql.Add(' WHERE A.MGTNO = ''' + ed_mgtno.Text + ''' ');
         Sql.Add('   AND A.ACCT_CD = B.ACCT_CD ');
         Sql.Add('   AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT ');
         if Length(ed_dept.Text) > 0 then
            Sql.Add('                  WHERE COST_UNT = ''' + ed_dept.Text + ''') ')
         else
            Sql.Add('                  WHERE COST_UNT = COST_UNT) ');
         //      Parameters.ParamByName('I_MGTNO').Value     := ed_mgtno.Text;;
         //      Parameters.ParamByName('I_COST_UNT').Value  := ed_dept.Text;
         //      MEMO1.Text := SQL.Text;
         Open;
      end;
      CDSet_MGT.Active := True;
      if CDSet_MGT.RecordCount <> 0 then
         st_acct.Caption := CDSet_MGT.FieldByName('ACCT_CD').AsString + ':' + CDSet_MGT.FieldByName('ACCT_NM').AsString
      else
      begin
         st_acct.Caption := '';
         MessageDlgTimer('해당관리부서의 관리번호가 아니거나, 존재하지 않는 관리번호입니다.');
      end;
   end;

end;

procedure TGC7310S.cbo_acctKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
      dtp_app.SetFocus;
end;

procedure TGC7310S.ed_mgtnoKeyPress(Sender : TObject; var Key : Char);
begin
   //  if Key = #13 then dtp_app.SetFocus;
end;

procedure TGC7310S.BitBtn5Click(Sender : TObject);
begin
   GCCommon.st_Gb := '1';
   sSentaDept := ed_dept.Text;
   GC9005S1 := TGC9005S1.Create(Application);
   GC9005S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9005S1.sMgtNo) > 0 then
      ed_mgtno.Text := GC9005S1.sMgtNo;
   GC9005S1.Free;

end;

procedure TGC7310S.ed_mgtnoChange(Sender : TObject);
begin
   if Length(ed_mgtno.Text) = 8 then
   begin
      with CDSet_MGT do
      begin
         Sql.Clear;
         Sql.Add(' SELECT A.ACCT_CD, B.ACCT_NM FROM GCFXASTT A, GCCACCTT B   ');
         Sql.Add(' WHERE A.MGTNO = ''' + ed_mgtno.Text + ''' ');
         Sql.Add('   AND A.ACCT_CD = B.ACCT_CD ');
         Sql.Add('   AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT ');
         if Length(ed_dept.Text) > 0 then
            Sql.Add('                  WHERE COST_UNT = ''' + ed_dept.Text + ''') ')
         else
            Sql.Add('                  WHERE COST_UNT = COST_UNT) ');
         //      Parameters.ParamByName('I_MGTNO').Value     := ed_mgtno.Text;;
         //      Parameters.ParamByName('I_COST_UNT').Value  := ed_dept.Text;
         //      MEMO1.Text := SQL.Text;
         Open;
      end;
      CDSet_MGT.Active := True;
      if CDSet_MGT.RecordCount <> 0 then
         st_acct.Caption := CDSet_MGT.FieldByName('ACCT_CD').AsString + ':' + CDSet_MGT.FieldByName('ACCT_NM').AsString
      else
      begin
         st_acct.Caption := '';
         MessageDlgTimer('해당관리부서의 관리번호가 아니거나, 존재하지 않는 관리번호입니다.');
      end;
   end;

end;

end.
