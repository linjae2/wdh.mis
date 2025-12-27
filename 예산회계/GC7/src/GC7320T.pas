//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7320S- 계정대체등록)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7320T;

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
   DBCtrls,
   ExtCtrls,
   Db,
   Variants,
   ADODB;

type
   TGC7320S = class(TForm)
      Panel2 : TPanel;
      Label3 : TLabel;
      Label1 : TLabel;
      Label4 : TLabel;
      rg1 : TRadioGroup;
      ed_newacct : TEdit;
      Panel1 : TPanel;
      Label9 : TLabel;
      ed_mgtno : TEdit;
      Panel4 : TPanel;
      Label12 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_dept : TEdit;
      Panel3 : TPanel;
      BitBtn1 : TBitBtn;
      cbo_acct : TComboBox;
      st_acct : TStaticText;
      Bit_Save : TBitBtn;
      DS1 : TDataSource;
      CDSet1 : TADOQuery;
      CDSET_MGT : TADOQuery;
      CDSet_ACC : TADOQuery;
      CDSet_ACCacct_cd : TStringField;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      BitBtn5 : TBitBtn;
      cbo_newacct : TComboBox;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn1Click(Sender : TObject);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure rg1Click(Sender : TObject);
      procedure Bit_SaveClick(Sender : TObject);
      procedure ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure cbo_acctKeyPress(Sender : TObject; var Key : Char);
      procedure ed_mgtnoKeyPress(Sender : TObject; var Key : Char);
      procedure BitBtn5Click(Sender : TObject);
      procedure ed_mgtnoChange(Sender : TObject);
      procedure cbo_newacctKeyPress(Sender : TObject; var Key : Char);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7320S : TGC7320S;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC9005T1;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7320S.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         DBLCBoxCUFA.KeyValue := ed_dept.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;
//------------------------------------------------------------------------------

procedure TGC7320S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;
//------------------------------------------------------------------------------

procedure TGC7320S.BitBtn1Click(Sender : TObject);
begin
   Close;
end;
//------------------------------------------------------------------------------

procedure TGC7320S.DBLCBoxCUFAClick(Sender : TObject);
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
         cbo_newacct.Items.Add(FieldbyName('acct_cd').AsString); // 신계정과목코드
         Next;
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7320S.FormShow(Sender : TObject);
begin
   ed_dept.Text := gUserDept;
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   // 자산관리 부서해당 계정코드 설정
   DBLCBoxCUFAClick(Sender);
end;
//------------------------------------------------------------------------------

procedure TGC7320S.rg1Click(Sender : TObject);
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
         end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7320S.Bit_SaveClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
   sEnduyr : string;
begin
   //  MessageDlgTimer('1111111111111');
   if Trim(cbo_newacct.Text) = '' then
   begin
      MessageDlgTimer('새로운 계정과목을 입력하세요');
      cbo_newacct.SetFocus;
      exit;
   end;
   // 관리번호가 관리부서에 속하는지 체크
   Screen.Cursor := crHourGlass;
   //  CDSet1.Active := False;
     // 고정자산 조회
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT MGTNO,  SEQNO FROM GCFXASDT ');
      case rg1.ItemIndex of
         0 :
            begin
               Sql.Add(' WHERE MGTNO = ''' + Trim(ed_mgtno.Text) + '''');
            end;
         1 :
            begin
               Sql.Add(' WHERE ACCT_CD = ''' + cbo_acct.Text + '''');
            end;
      end;
      Open;
   end;
   if CDSet1.RecordCount < 1 then
   begin
      MessageDlgTimer('조건에 해당하는 자료가 없습니다.');
      Screen.Cursor := crDefault;
      Exit;
   end;
   //---------------------------------------------------------------------------
 //  MessageDlgTimer('1111111111111');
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
         //  MessageDlgTimer('1111111111111');

         while not EOF do
         begin
            lQuery.Sql.Clear;
            // 내용연수
            lQuery.Sql.Add(' SELECT ENDU_YR FROM GCFXMGDT ');
            lQuery.Sql.Add('  WHERE COST_UNT = ''' + ed_dept.Text + '''');
            lQuery.Sql.Add('    AND ACCT_CD = ''' + cbo_newacct.Text + '''');
            lQuery.Open;
            sEnduyr := lQuery.FieldByName('ENDU_YR').AsString;
            //         MessageDlgTimer(sEnduyr);
            lQuery.Sql.Clear;
            lQuery.sql.add('   UPDATE GCFXASDT  SET ');
            lQuery.sql.add('          ACCT_CD   =  ''' + cbo_newacct.Text + ''',');
            lQuery.sql.add('          UPDT_DTE  =  ''' + FormatDateTime('yyyymmdd', Date) + ''',');
            lQuery.sql.add('          UPDTPS    =  ''' + gUserId + '''');
            lQuery.sql.add('    WHERE MGTNO     =  ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.add('      AND SEQNO     =  ' + FieldByName('SEQNO').AsString + '');
            lQuery.ExecSQL;

            lQuery.Sql.Clear;
            lQuery.sql.add('    UPDATE GCFXASTT SET ');
            lQuery.sql.add('           ACCT_CD  = ''' + cbo_newacct.Text + ''',');
            lQuery.sql.add('           ENDUYR  = ' + sEnduyr + ',');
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
//------------------------------------------------------------------------------

procedure TGC7320S.ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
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
//------------------------------------------------------------------------------

procedure TGC7320S.cbo_acctKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
      cbo_newacct.SetFocus;
end;

procedure TGC7320S.ed_mgtnoKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
      cbo_newacct.SetFocus;
end;

procedure TGC7320S.BitBtn5Click(Sender : TObject);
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

procedure TGC7320S.ed_mgtnoChange(Sender : TObject);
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

procedure TGC7320S.cbo_newacctKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
      Bit_Save.SetFocus;

end;

end.
