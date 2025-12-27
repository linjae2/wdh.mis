unit GC7120TM;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, StdCtrls,
   ExtCtrls, Buttons , Grids   , DBGridEH , ComCtrls,
   Mask    , DBCtrls , Variants, Db       , DBGrids ,
   ADODB   ;

type
   TGC7120SM = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Label13 : TLabel;
      Edit3 : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      PageControl1 : TPageControl;
      TabSheet1 : TTabSheet;
      TabSheet2 : TTabSheet;
      BitBtn1 : TBitBtn;
      TabSheet3 : TTabSheet;
      DS31 : TDataSource;
      DS32 : TDataSource;
      DTP2 : TDateTimePicker;
      DS11 : TDataSource;
      BitBtn6 : TBitBtn;
      DS21 : TDataSource;
      BitBtnEnd : TBitBtn;
      CDSET9 : TADOQuery;
      CDSET9MGTNO : TStringField;
      CDSET9MODEL_NM : TStringField;
      CDSET9SZ : TStringField;
      CDSET9ASSET_OPER_DEPT : TStringField;
      CDSET9DEPT_NM : TStringField;
      CDSET9ASSET_USE_DEPT : TStringField;
      CDSET9OLD_ASSET_USE_DEPT : TStringField;
      CDSET9BLDG : TStringField;
      CDSET9FLOOR : TStringField;
      CDSET9PART : TStringField;
      CDSET9ROOM : TStringField;
      CDSET9POS : TStringField;
      CDSET9ETC_IP : TStringField;
      CDSET9HOSPI : TStringField;
      CDSET11 : TADOQuery;
      CDSET21 : TADOQuery;
      CDSET21MGTNO : TStringField;
      CDSET21MV_DTE : TStringField;
      CDSET21REGDTE : TStringField;
      CDSET21OLD_COST_UNT : TStringField;
      CDSET21OLD_DEPT_CD : TStringField;
      CDSET21NEW_COST_UNT : TStringField;
      CDSET21NEW_DEPT_CD : TStringField;
      CDSET_CHK : TADOQuery;
      CDSET31 : TADOQuery;
      CDSET32 : TADOQuery;
      CDSET32MGTNO : TStringField;
      CDSET32MODEL_NM : TStringField;
      CDSET32SZ : TStringField;
      CDSET32ACCT_CD : TStringField;
      CDSET32ACQ_DTE : TStringField;
      CDSET32NEW_COST_UNT : TStringField;
      CDSET32NEW_DEPT_CD : TStringField;
      CDSET32NEW_POS : TStringField;
      CDSET32MV_DTE : TStringField;
      CDSET32REGDTE : TStringField;
      CDSET32lu_newcostunt : TStringField;
      CDSET32lu_newdeptnm : TStringField;
      CDSET32MV_DTE1 : TStringField;
      CDSET32OCHK_YN : TStringField;
      CDSET32HOSPI : TStringField;
      CDSet32_F : TADOQuery;
      CDSet32_FMGTNO : TStringField;
      CDSet32_FMODEL_NM : TStringField;
      CDSet32_FSZ : TStringField;
      CDSet32_FACCT_CD : TStringField;
      CDSet32_FACQ_DTE : TStringField;
      CDSet32_FNEW_COST_UNT : TStringField;
      CDSet32_FNEW_DEPT_CD : TStringField;
      CDSet32_FNEW_POS : TStringField;
      CDSet32_FMV_DTE : TStringField;
      CDSet32_FREGDTE : TStringField;
      CDSet32_Flu_newcostunt : TStringField;
      CDSet32_Flu_newdeptnm : TStringField;
      CDSet32_FMV_DTE1 : TStringField;
      CDSet32_FOCHK_YN : TStringField;
      CDSet32_FHOSPI : TStringField;
      CDset6 : TADOQuery;
      CDSET11MGTNO : TStringField;
      CDSET11MV_DTE1 : TStringField;
      CDSET11MODEL_NM : TStringField;
      CDSET11SZ : TStringField;
      CDSET11ASSET_OPER_DEPT : TStringField;
      CDSET11NEW_COST_UNT : TStringField;
      CDSET11BLDG : TStringField;
      CDSET11FLOOR : TStringField;
      CDSET11PART : TStringField;
      CDSET11ROOM : TStringField;
      CDSET11ROOM_NM : TStringField;
      CDSET11POS : TStringField;
      CDSET11ETC_IP : TStringField;
      CDSET11HOSPI : TStringField;
      CDSET11lu_newcostunt : TStringField;
      CDSET11lu_newbldg : TStringField;
      Memo1 : TMemo;
      Panel3 : TPanel;
      Panel5 : TPanel;
      DBGrid4 : TDBGrid;
      Panel6 : TPanel;
      DBGrid3 : TDBGrid;
      Panel8 : TPanel;
      DBGrid2 : TDBGrid;
      Panel9 : TPanel;
      DBGrid1 : TDBGrid;
      Panel11 : TPanel;
      cbo_acct : TComboBox;
      Label4 : TLabel;
      Label5 : TLabel;
      ed_mgtno_f : TEdit;
      ed_mgtno_t : TEdit;
      Label6 : TLabel;
      CDSET21lu_newcostunt : TStringField;
      CDSET21lu_newdepcd : TStringField;
      CDSET21lu_oldcostunt : TStringField;
      CDSET21lu_olddeptcd : TStringField;
      Panel13 : TPanel;
      Panel14 : TPanel;
      CDSET11ASSET_OPER_NM : TStringField;
      CDSET11NEW_BLDG : TStringField;
      CDSET11NEW_FLOOR : TStringField;
      CDSET11NEW_POS : TStringField;
      CDSET11lu_oldbldg : TStringField;
      Edit2 : TEdit;
      DBLCBoxCU2 : TDBLookupComboBox;
      Label7 : TLabel;
      BitBtn8 : TBitBtn;
      CDSET12 : TADOQuery;
      StringField1 : TStringField;
      StringField2 : TStringField;
      StringField3 : TStringField;
      StringField4 : TStringField;
      StringField5 : TStringField;
      StringField6 : TStringField;
      StringField7 : TStringField;
      StringField8 : TStringField;
      StringField9 : TStringField;
      StringField10 : TStringField;
      StringField11 : TStringField;
      StringField12 : TStringField;
      StringField13 : TStringField;
      StringField14 : TStringField;
      StringField15 : TStringField;
      StringField16 : TStringField;
      StringField17 : TStringField;
      StringField18 : TStringField;
      StringField19 : TStringField;
      StringField20 : TStringField;
      StringField21 : TStringField;
      Panel12 : TPanel;
      me_mvReason : TMemo;
      Panel15 : TPanel;
      Panel16 : TPanel;
      Panel17 : TPanel;
      DBText1 : TDBText;
      CDSET21REASON : TStringField;
      Panel18 : TPanel;
      Panel19 : TPanel;
      CDSET32REASON : TStringField;
      DBMemo1 : TDBMemo;
      Splitter1 : TSplitter;
      Panel7 : TPanel;
      Label3 : TLabel;
      SpeedButton1 : TSpeedButton;
      ed_mgtno : TEdit;
      Panel10 : TPanel;
      BitBtn3 : TBitBtn;
      BitBtn5 : TBitBtn;
      Panel4 : TPanel;
      BitBtn4 : TBitBtn;
      BtnSve3 : TBitBtn;
      CDSet32_FREASON : TStringField;
      GroupBox1 : TGroupBox;
      Label2 : TLabel;
      ed_DeptCD : TEdit;
      DBLCBoxCU1 : TDBLookupComboBox;
      med_mdte : TMaskEdit;
      DTP1 : TDateTimePicker;
      bbtnAllDefaultSet : TBitBtn;
      Label1 : TLabel;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure PageControl1Change(Sender : TObject);
      procedure DTP1Change(Sender : TObject);

      procedure ed_DeptCDKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU1KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU1Click(Sender : TObject);
      procedure DBLCBoxCU1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);

      procedure Edit2KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU2KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU2Click(Sender : TObject);
      procedure DBLCBoxCU2KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);

      procedure DS31DataChange(Sender : TObject; Field : TField);
      procedure BtnSve3Click(Sender : TObject);
      procedure DBGrid1ColExit(Sender : TObject);
      procedure BitBtn3Click(Sender : TObject);
      procedure BitBtn5Click(Sender : TObject);
      procedure BitBtn4Click(Sender : TObject);
      procedure SpeedButton1Click(Sender : TObject);
      procedure BitBtn6Click(Sender : TObject);
      procedure bbtnAllDefaultSetClick(Sender : TObject);
      procedure BitBtn8Click(Sender : TObject);
      procedure ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBGrid3ColExit(Sender : TObject);
      procedure DBGrid3KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure CDSET11BeforePost(DataSet : TDataSet);
      procedure ed_DeptCDChange(Sender : TObject);
      procedure Edit2Change(Sender : TObject);
      procedure Edit3Exit(Sender : TObject);
      procedure FormDestroy(Sender : TObject);
      procedure DBGrid1EditButtonClick(Sender : TObject);
      procedure DBGrid3EditButtonClick(Sender : TObject);

   private
      { Private declarations }
      function fc_SaveSheet_pro : Boolean;

      function Check_MVDTE(aQry: TADOQuery): Integer;
   public
      { Public declarations }
   end;

var
   GC7120SM : TGC7120SM;

implementation

uses GC7DMT, mUtils, GCCommon, GWFuncs , GC7120TR, GC7103T ;

{$R *.DFM}

function TGC7120SM.fc_SaveSheet_pro : Boolean;
var
   sMvdte : string;
begin
   with CDSet12 do
   begin
      First;
      DisableControls;
      while not CDSet12.Eof do
      begin
         sMvdte := Copy(FieldByName('MV_DTE1').AsString, 1, 4) + Copy(FieldByName('MV_DTE1').AsString, 6, 2) + Copy(FieldByName('MV_DTE1').AsString, 9, 2);
         if Trim(sMvdte) <> '' then
         begin
            Result := True;
            exit;
         end;
         next;
      end;
   end;
   Result := True;

end;

procedure TGC7120SM.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7120SM.FormShow(Sender : TObject);
begin
   // 관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;

   DBLCBoxCU.ListSource := GC7DMS.DS_DEPT;

   DBLCBoxCU.KeyValue := gUserDept;
   Edit3.Text := gUserDept;
   Edit3Exit(Sender);                             //관리부서별 계정과목 설정
   // 부서코드설정
   GC7DMS.pc_CDSetCU_pro;
   // Room코드설정
   GC7DMS.pc_CDSetRoom_pro;

   DTP1.Date := Date;

   // 관리부서는 승인처리가 주된 업무로 판단하여
   // 승인처리 화면이 최초 화면으로 처리하도록 한다.
   // 일괄지정관련 컨트롤 enable 설정값도 승인화면을 선택했을때의 값을 기본값으로 지정해 뒀음.
   self.PageControl1.ActivePage := TabSheet3;
end;

procedure TGC7120SM.BitBtn1Click(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   if Pagecontrol1.ActivePage = TabSheet1 then
   begin
      CDSet11.Active := False;
      (* 자산이동 등록 대상 조회*)
      with CDSet11 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT                                                       ');
         Sql.Add('       A.MGTNO                          MGTNO,               '); //관리번호
         Sql.Add('       convert(varchar,'''')            MV_DTE1,             '); //이동일자
         Sql.Add('       B.MODEL_NM                       MODEL_NM,            '); //모델명
         Sql.Add('       B.SZ                             SZ,                  '); //규격
         Sql.Add('       ISNULL(A.ASSET_OPER_DEPT, '''')  ASSET_OPER_DEPT,     '); //구 운영부서
         Sql.Add('       C.DEPT_NM                        ASSET_OPER_NM,       '); //구 운영부서명
         Sql.Add('       convert(varchar,'''')            NEW_COST_UNT,        '); //신 운영부서
         Sql.Add('       ISNULL(A.BLDG, '''')             BLDG,                ');
         Sql.Add('       ISNULL(A.FLOOR, '''')            FLOOR,               ');
         Sql.Add('       ISNULL(A.PART, '''')             PART,                ');
         Sql.Add('       ISNULL(A.ROOM, '''')             ROOM,                ');
         Sql.Add('       convert(varchar,'''')            ROOM_NM,             ');
         Sql.Add('       ISNULL(A.POS, '''')              POS,                 ');
         Sql.Add('       ISNULL(A.ETC_IP, '''')           ETC_IP,              ');
         Sql.Add('       ISNULL(A.HOSPI, '''')            HOSPI,               ');
         Sql.Add('       convert(varchar,'''')            NEW_BLDG,            ');
         Sql.Add('       convert(varchar,'''')            NEW_FLOOR,           ');
         Sql.Add('       convert(varchar,'''')            NEW_POS              ');
         Sql.Add('  FROM GCFXASTT A, GCFXASDT B, CCDEPART C                    ');
         Sql.Add(' WHERE                                                       ');
         Sql.Add('       A.MGTNO = B.MGTNO                                     ');
         Sql.Add('   AND B.SEQNO = 1                                           ');
         Sql.Add('   AND A.ASSET_OPER_DEPT = C.DEPT_CD                         ');
         Sql.Add('   AND A.MGTNO IS NOT NULL                                   ');
         Sql.Add('   AND B.DEAL_DTE IS NULL                                    ');
         Sql.Add('   AND A.ASSET_OPER_DEPT = IsNull(Rtrim(''' + Edit2.text + ''') ,A.ASSET_OPER_DEPT) ');
         Sql.Add('   AND A.ACCT_CD IN (SELECT ACCT_CD                          '); //2004-08-03 계정조건과 관리번호 From_to조건 추가
         Sql.Add('   	  	              FROM GCFXMGDT                          ');
         Sql.Add(' 	  	               WHERE COST_UNT = isnull(rtrim(''' + DBLCBoxCU.KeyValue + '''), COST_UNT) )');
         Sql.Add('   AND A.ACCT_CD like isnull(rtrim(''' + cbo_acct.Text + '''),A.ACCT_CD) ');
         Sql.Add('   AND A.MGTNO between isnull(rtrim(''' + ed_mgtno_f.Text + '''),A.MGTNO)');
         Sql.Add('                   and isnull(rtrim(''' + ed_mgtno_t.text + '''),A.MGTNO)');
         Sql.Add('   ORDER BY A.MGTNO, B.SEQNO                                             ');

         memo1.Text := sql.Text;
         Open;
      end;
      CDSet11.Active := True;
   end
   else
      if Pagecontrol1.ActivePage = TabSheet2 then
   begin
      CDSet21.Active := False;
      (* 관리번호별 자산이동 등록 내역 조회*)
      with CDSet21 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT                  ');
         Sql.Add('       A.MGTNO,         ');
         Sql.Add('       A.MV_DTE,        ');
         Sql.Add('       A.REGDTE,        ');
         Sql.Add('       A.OLD_COST_UNT,  ');
         Sql.Add('       A.OLD_DEPT_CD,   ');
         Sql.Add('       A.NEW_COST_UNT,  ');
         Sql.Add('       A.NEW_DEPT_CD,   ');
         Sql.Add('       R.REASON         ');
         Sql.Add('  FROM GCFXMVDT A, GCFXMVRT R        ');
         Sql.Add(' WHERE A.MGTNO LIKE :I_MGTNO         ');
         Sql.Add('   AND ((A.CHK_YN = ''Y'') OR (A.OCHK_YN = ''Y'')) ');
         Sql.Add('   AND A.MGTNO  *= R.MGTNO  ');
         Sql.Add('   AND A.REGDTE *= R.REGDTE ');
         Sql.Add('   AND A.MV_DTE *= R.MV_DTE ');
         Sql.Add(' ORDER BY A.MGTNO, A.MV_DTE, A.REGDTE ');
         Parameters.ParamByName('I_MGTNO').Value := Trim(ed_mgtno.Text + '%');
         Open;
      end;
      CDSet21.Active := True;
      if CDSet21.RecordCount < 1 then
         MessageDlgTimer('자료가 존재하지 않습니다.');
   end
   else
      if Pagecontrol1.ActivePage = TabSheet3 then
   begin
      (* 운영부서 승인대상  내역 조회*)
      with CDSet31 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT DISTINCT A.OLD_COST_UNT OLD_COST_UNT, ');
         Sql.Add('                C.DEPT_NM      DEPT_NM       ');
         Sql.Add('  FROM GCFXMVDT A, GCFXASTT B, CCDEPART C    ');
         Sql.Add(' WHERE A.MGTNO   = B.MGTNO                   ');
         Sql.Add('   AND A.OLD_COST_UNT *= C.DEPT_CD           ');
         Sql.Add('   AND A.CHK_YN = ''N''                      ');
         Sql.Add('   AND A.GW_STEP IN (''0'',''2'')            ');
         Sql.Add('   AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + Trim(Edit3.Text) + ''') ');
         if memo1.Visible then
            memo1.Lines.Add(sql.Text);
         Open;
      end;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7120SM.DBLCBoxCUClick(Sender : TObject);
begin
   Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7120SM.EnterKeyPress(Sender : TObject; var Key : Char);
begin

   if Key = #13 then
   begin
      if TEdit(Sender) = Edit3 then
      begin

         Edit3Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7120SM.DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Back then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      Edit3.Text := '';
   end;
end;

procedure TGC7120SM.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7120SM.PageControl1Change(Sender : TObject);
begin
   if Pagecontrol1.ActivePage = TabSheet1 then
   begin
      Label1.Enabled            := True;
      med_mdte.Enabled          := True;
      DTP1.Enabled              := True;
      bbtnAllDefaultSet.Enabled := True;
      Label2.Enabled            := True;
      ed_DeptCD.Enabled         := True;
      DBLCBoxCU1.Enabled        := True;
   end
   else
      if Pagecontrol1.ActivePage = TabSheet2 then
   begin
      Label1.Enabled            := False;
      med_mdte.Enabled          := False;
      DTP1.Enabled              := False;
      bbtnAllDefaultSet.Enabled := False;
      Label2.Enabled            := False;
      ed_DeptCD.Enabled         := False;
      DBLCBoxCU1.Enabled        := False;
   end
   else
      if Pagecontrol1.ActivePage = TabSheet3 then
   begin
      Label1.Enabled            := True;
      med_mdte.Enabled          := True;
      DTP1.Enabled              := True;
      bbtnAllDefaultSet.Enabled := True;
      Label2.Enabled            := False;
      ed_DeptCD.Enabled         := False;
      DBLCBoxCU1.Enabled        := False;
   end;

end;

procedure TGC7120SM.DTP1Change(Sender : TObject);
begin
   med_mdte.Text := DateToStr(DTP1.Date);
end;

procedure TGC7120SM.ed_DeptCDKeyPress(Sender : TObject; var Key : Char);
begin

   if Key = #13 then
   begin
      if TEdit(Sender) = ed_DeptCD then
      begin
         DBLCBoxCU1.KeyValue := ed_DeptCD.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SM.Edit2KeyPress(Sender : TObject; var Key : Char);
begin

   if Key = #13 then
   begin
      if TEdit(Sender) = Edit2 then
      begin
         DBLCBoxCU2.KeyValue := Edit2.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SM.DBLCBoxCU1KeyPress(Sender : TObject;
   var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = ed_DeptCD then
      begin
         CDSet6.Clone(GC7DMS.CDSetCU);
         ed_DeptCD.Text      := CDSet6.FieldByName('DEPT_CD').Value;
         DBLCBoxCU1.KeyValue := ed_DeptCD.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SM.DBLCBoxCU2KeyPress(Sender : TObject;
   var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit2 then
      begin
         CDSet6.Clone(GC7DMS.CDSetCU);
         Edit2.Text         := CDSet6.FieldByName('DEPT_CD').Value;
         DBLCBoxCU.KeyValue := Edit2.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7120SM.DBLCBoxCU1Click(Sender : TObject);
begin
   ed_DeptCD.Text := DBLCBoxCU1.KeyValue;
end;

procedure TGC7120SM.DBLCBoxCU2Click(Sender : TObject);
begin
   Edit2.Text := DBLCBoxCU2.KeyValue;
end;

procedure TGC7120SM.DBLCBoxCU1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Back then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      ed_DeptCD.Text := '';
   end;
end;

procedure TGC7120SM.DBLCBoxCU2KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Back then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      Edit2.Text := '';
   end;
end;

procedure TGC7120SM.DS31DataChange(Sender : TObject; Field : TField);
begin
   // 해당운용부서의 요청건 보여주기
   CDSet32.Active := False;

   if VarIsNull(CDSet31.FieldByName('OLD_COST_UNT').Value) = True then
      exit;

   with CDSet32 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT                                         ');
      Sql.Add('   C.MGTNO          MGTNO,                     ');
      Sql.Add('   C.MODEL_NM       MODEL_NM,                  ');
      Sql.Add('   C.SZ             SZ,                        ');
      Sql.Add('   A.ACCT_CD        ACCT_CD,                   ');
      Sql.Add('   C.ACQ_DTE        ACQ_DTE,                   ');
      Sql.Add('   B.NEW_COST_UNT   NEW_COST_UNT,              ');
      Sql.Add('   B.NEW_DEPT_CD    NEW_DEPT_CD,               ');
      Sql.Add('   B.NEW_POS        NEW_POS,                   ');
      Sql.Add('   B.MV_DTE         MV_DTE,                    ');
      Sql.Add('   ''          ''   MV_DTE1,                   ');
      Sql.Add('   B.REGDTE         REGDTE,                    ');
      Sql.Add('   B.OCHK_YN        OCHK_YN,                   ');
      Sql.Add('   D.HSP_CLS        HOSPI,                     ');
      Sql.Add('   R.REASON         REASON                     ');
      Sql.Add('FROM GCFXASTT A, GCFXMVDT B, GCFXMVRT R,       ');
      Sql.Add('     GCFXASDT C, CCDEPART D                    ');
      Sql.Add('WHERE                                          ');
      Sql.Add('    A.MGTNO = B.MGTNO                          ');
      Sql.Add('AND A.MGTNO = C.MGTNO                          ');
      Sql.Add('   AND B.MGTNO  *= R.MGTNO  ');
      Sql.Add('   AND B.REGDTE *= R.REGDTE ');
      Sql.Add('   AND B.MV_DTE *= R.MV_DTE ');
      Sql.Add('AND C.SEQNO = 1                            ');
      Sql.Add('AND B.OLD_COST_UNT = ISNULL(''' + CDSet31.FieldByName('OLD_COST_UNT').Value + ''', B.OLD_COST_UNT)  ');
      Sql.Add('AND B.CHK_YN       = ''N''                 ');
      Sql.Add('AND B.NEW_DEPT_CD  *= D.DEPT_CD            ');
      Sql.Add('AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + Edit3.Text + ''') ');
      Sql.Add('ORDER BY  A.MGTNO, B.MV_DTE, B.REGDTE');
      Open;
   end;
   CDSet32.Active := True;
   if med_mdte.Text <> '    -  -  ' then
   begin
      if CDSet32.RecordCount <> 0 then
      begin
         CDSet32.First;
         while not CDSet32.Eof do
         begin
            CDSet32.Edit;
            CDSet32.FieldByName('MV_DTE1').Value := med_mdte.Text;
            CDSet32.Next;
         end;
      end;
   end;

end;

procedure TGC7120SM.BtnSve3Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
   sMvdte : string;
   sMsg   : String;
   iChkMVDate: Integer;
begin

   if not (CDSet32.Active) then
      Exit;

   if CDSet32.State in [dsEdit, dsInsert] then
      CDSet32.Post;

   if CDSet32.RecordCount = 0 then
      Exit;

   if isGWProcessing(CDSet32, 'GCFXMVDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   iChkMVDate := Check_MVDTE(CDSET32);
   if iChkMVDate < 0 then
   begin
      if iChkMVDate = -1 then
         sMsg := '이동일자가 입력되지 않았습니다. 확인 후 저장하십시오.'
      else
         sMsg := '이동일자 형식에 오류가 있습니다. 확인 후 저장하십시오.(YYYY-MM-DD)';


      MessageDlg(sMsg, mtWarning, [mbOK], 0);
      if DBGrid3.CanFocus then DBGrid3.SetFocus;
      DBGrid3.SelectedIndex := 4;
      Exit;
   end;


   CDSet32_F.Clone(CDSet32);

   try
      with CDSet32_F do
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);

         First;
         CDSet32_F.DisableControls;

         while not CDSet32_F.Eof do
         begin
            sMvdte := Copy(FieldByName('MV_DTE1').AsString, 1, 4) + Copy(FieldByName('MV_DTE1').AsString, 6, 2) + Copy(FieldByName('MV_DTE1').AsString, 9, 2);
            lQuery.Sql.Clear;
            lQuery.sql.add('  UPDATE GCFXMVDT SET         ');
            lQuery.sql.add('      CHK_YN       = ''Y'', ');
            lQuery.sql.add('      MV_DTE       = ''' + sMvdte + ''', ');
            lQuery.sql.add('      NEW_COST_UNT = rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
            lQuery.sql.add('      NEW_DEPT_CD  = rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
            lQuery.sql.add('      NEW_POS      = rtrim(''' + FieldByName('NEW_POS').AsString + '''),     ');
            lQuery.sql.add('      UPDT_DTE     = CONVERT(VARCHAR(08), GETDATE(), 112),                   ');
            lQuery.sql.add('      UPDTPS       = ''' + gUserId + '''                                     ');
            lQuery.sql.add(' WHERE MGTNO 	     = ''' + FieldByName('MGTNO').AsString  + '''');
            lQuery.sql.add('  AND MV_DTE       = ''' + FieldByName('MV_DTE').AsString + '''');
            lQuery.sql.add('  AND REGDTE       = ''' + FieldByName('REGDTE').AsString + '''');
            MEMO1.Text := lQuery.sql.Text;
            lQuery.ExecSQL;

            //이동사유에대한 처리...
            if not SameText(Trim(FieldByName('REASON').AsString), EmptyStr) then
            begin
               lQuery.Close;
               lQuery.Sql.Clear;
               lQuery.SQL.Add('IF EXISTS (SELECT ''*'' FROM GCFXMVRT                                   ');
               lQuery.SQL.Add('            WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString  + '''   ');
               lQuery.SQL.Add('              AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + '''   ');
               lQuery.SQL.Add('              AND REGDTE = ''' + FieldByName('REGDTE').AsString + ''' ) ');
               lQuery.SQL.Add('BEGIN                                                               ');
               lQuery.SQL.Add('  UPDATE GCFXMVRT                                                   ');
               lQuery.SQL.Add('     SET REASON  = ''' + FieldByName('REASON').AsString + '''       ');
               lQuery.SQL.Add('   WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''          ');
               lQuery.SQL.Add('     AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + '''        ');
               lQuery.SQL.Add('     AND REGDTE = ''' + FieldByName('REGDTE').AsString + '''        ');
               lQuery.SQL.Add('END                                                                 ');
               lQuery.SQL.Add('ELSE                                                                ');
               lQuery.SQL.Add('BEGIN                                                               ');
               lQuery.SQL.Add('  INSERT INTO GCFXMVRT (MGTNO, REGDTE, MV_DTE, REASON )             ');
               lQuery.SQL.Add('  VALUES(' + QuotedStr(FieldByName('MGTNO').AsString));
               lQuery.SQL.Add(',' + QuotedStr(FieldByName('REGDTE').AsString));
               lQuery.SQL.Add(',' + QuotedStr(FieldByName('MV_DTE').AsString));
               lQuery.SQL.Add(',' + QuotedStr(FieldByName('REASON').AsString) + ')');
               lQuery.SQL.Add('END                                                                 ');

               if memo1.Visible then
                  MEMO1.Lines.Add(lQuery.sql.Text);
               lQuery.ExecSQL;
            end;
            // 이동사유처리 끝....

          //-------------------------------------------------------------------
            lQuery.Sql.Clear;
            lQuery.sql.add('UPDATE GCFXASTT SET ');
            lQuery.sql.add('      ASSET_OPER_DEPT  =  rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
            lQuery.sql.add('      ASSET_USE_DEPT   =  rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
            lQuery.sql.add('      POS              =  rtrim(''' + FieldByName('NEW_POS').AsString      + '''),');
            lQuery.sql.add('      UPDT_DTE         =  CONVERT(VARCHAR(08), GETDATE(), 112),   ');
            lQuery.sql.add('      UPDTPS           =  ''' + gUserId + ''' ');
            lQuery.sql.add('WHERE MGTNO 	         =  ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.ExecSQL;

            Next;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet32_F.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet32_F.EnableControls;
   llRc := commit_work(lQuery);
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);

   CDSet32.Active := False;
   with CDSet32 do
   begin
      Close;
      Sql.Clear;

      Sql.Add('SELECT                                    ');
      Sql.Add('   C.MGTNO          MGTNO,                ');
      Sql.Add('   C.MODEL_NM       MODEL_NM,             ');
      Sql.Add('   C.SZ             SZ,                   ');
      Sql.Add('   A.ACCT_CD        ACCT_CD,              ');
      Sql.Add('   C.ACQ_DTE        ACQ_DTE,              ');
      Sql.Add('   B.NEW_COST_UNT   NEW_COST_UNT,         ');
      Sql.Add('   B.NEW_DEPT_CD    NEW_DEPT_CD,          ');
      Sql.Add('   B.NEW_POS        NEW_POS,              ');
      Sql.Add('   B.MV_DTE         MV_DTE,               ');
      Sql.Add('   ''          ''   MV_DTE1,              ');
      Sql.Add('   B.REGDTE         REGDTE,               ');
      Sql.Add('   B.OCHK_YN        OCHK_YN,              ');
      Sql.Add('   D.HSP_CLS        HOSPI,                ');
      Sql.Add('   R.REASON         REASON                ');
      Sql.Add('FROM  GCFXASTT A, GCFXMVDT B, GCFXMVRT R, ');
      Sql.Add('      GCFXASDT C, CCDEPART D              ');
      Sql.Add('WHERE                                     ');
      Sql.Add('    A.MGTNO = B.MGTNO                     ');
      Sql.Add('AND A.MGTNO = C.MGTNO                     ');
      Sql.Add('   AND B.MGTNO  *= R.MGTNO  ');
      Sql.Add('   AND B.REGDTE *= R.REGDTE ');
      Sql.Add('   AND B.MV_DTE *= R.MV_DTE ');
      Sql.Add('AND C.SEQNO = 1             ');
      Sql.Add('AND B.OLD_COST_UNT = ISNULL(''' + CDSet31.FieldByName('OLD_COST_UNT').Value + ''', B.OLD_COST_UNT)  ');
      Sql.Add('AND B.CHK_YN       = ''N''        ');
      Sql.Add('AND B.NEW_DEPT_CD  *= D.DEPT_CD   ');
      Sql.Add('AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + Edit3.Text + ''') ');
      Sql.Add('ORDER BY  A.MGTNO, B.MV_DTE, B.REGDTE');

      Open;
   end;
   CDSet32.Active := True;

end;

procedure TGC7120SM.DBGrid1ColExit(Sender : TObject);
begin

   case DBGrid1.SelectedIndex of
      {   0 : begin
               // 관리번호에 대해 처분요청이 되었는지 체크
           if DBGrid1.Fields[0].Text = '' then
               Exit;
             CDSet9.Active := False;
             with CDSet9 do begin
               Sql.Clear;
               Sql.Add(' SELECT  A.MGTNO           MGTNO,              ');
               Sql.Add('         C.MODEL_NM        MODEL_NM,           ');
               Sql.Add('         C.SZ              SZ,                 ');
               Sql.Add('         A.ASSET_OPER_DEPT ASSET_OPER_DEPT,    ');
               Sql.Add('         B.DEPT_NM         DEPT_NM,            ');
               Sql.Add('         A.ASSET_OPER_DEPT  ASSET_USE_DEPT,     ');
               Sql.Add('         A.ASSET_OPER_DEPT  OLD_ASSET_USE_DEPT, ');
               Sql.Add('         A.BLDG            BLDG,               ');
               Sql.Add('         A.FLOOR           FLOOR,              ');
               Sql.Add('         A.PART            PART,               ');
               Sql.Add('         A.ROOM            ROOM,               ');
               Sql.Add('         A.POS             POS,                ');
               Sql.Add('         A.ETC_IP          ETC_IP,             ');
               Sql.Add('         A.HOSPI           HOSPI               ');
               Sql.Add('    FROM GCFXASTT A, CCDEPART B, GCFXASDT C    ');
               Sql.Add('   WHERE A.MGTNO = C.MGTNO                     ');
               Sql.Add('     AND    C.SEQNO = 1                        ');
               Sql.Add('     AND    A.ASSET_OPER_DEPT *= B.DEPT_CD     ');
               Sql.Add('     AND    A.MGTNO = ''' + DBGrid1.Fields[0].Text + '''                ');
               Sql.Add('     AND    C.DEAL_DTE IS NULL                 ');
               Sql.Add('     AND    A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + Edit3.Text + ''') ');
               MEMO1.Text := SQL.Text;
               Open;
             end;
             Screen.Cursor := crDefault;
             CDSet9.Active := True;
             if CDSet9.RecordCount < 1 then begin
                MessageDlg('해당코드에 대한 자료가 없습니다.!!', mtInformation, [mbOK],0);
                DBGrid1.Fields[0].Text := '';
                DBGrid1.SelectedIndex := 0;
                Exit;
             end
             Else
               CDSet11.Edit;

              // 해당관리번호에 대한 정보를 세팅
              with DBGrid1.Columns do begin
                  if med_mdte.Text <> '    -  -  ' then
                     CDSet11.FieldByName('MV_DTE1').Value := med_mdte.Text;// .EditMask;//(med_mdte.Text, 1,4) + copy(med_mdte.Text, 6,2) + copy(med_mdte.Text,9,2);
                  Items[2].Field.Value  := CDSet9.FieldByName('MODEL_NM').Value;
                  Items[3].Field.Value  := CDSet9.FieldByName('SZ').Value;
                  Items[4].Field.Value  := CDSet9.FieldByName('ASSET_OPER_DEPT').Value;
                  CDSet11.FieldByName('OLD_ASSET_USE_DEPT').Value := CDSet9.FieldByName('OLD_ASSET_USE_DEPT').Value;
                  Items[5].Field.Value  := CDSet9.FieldByName('DEPT_NM').Value;

                  if Edit1.Text <> '' then
                     CDSet11.FieldByName('NEW_COST_UNT').Value := Edit1.Text
                  else
                     CDSet11.FieldByName('NEW_COST_UNT').Value := '';

                  if Edit1.Text <> '' then begin
                     Items[8].Field.Value  := CDSet9.FieldByName('ASSET_USE_DEPT').Value;
                     GC7DMS.pc_CDSET_HSP_pro(CDSet11.FieldByName('ASSET_USE_DEPT').Value);
                     CDSet11.Edit;
                     CDSet11.FieldByName('HOSPI').AsString := GC7DMS.CDSet_HSP.FieldByName('HSP_CLS').AsString;
                  end
                  else
                     Items[8].Field.Value  := '';

                  CDSet11.FieldByName('hospi').Value   := CDSet9.FieldByName('hospi').Value;
                  CDSet11.FieldByName('bldg').Value    := CDSet9.FieldByName('BLDG').Value;
                  CDSet11.FieldByName('FLOOR').Value   := CDSet9.FieldByName('FLOOR').Value;
                  CDSet11.FieldByName('POS').Value     := CDSet9.FieldByName('POS').Value;
                  CDSet11.FieldByName('PART').Value    := CDSet9.FieldByName('PART').Value;
                  CDSet11.FieldByName('ROOM').Value    := CDSet9.FieldByName('ROOM').Value;
                  CDSet11.FieldByName('ROOM_NM').Value := '';
                  CDSet11.FieldByName('ETC_IP').Value  := CDSet9.FieldByName('ETC_IP').Value;
                end;

              end;   }

     //  나중에 주석에서 풀것
      6..7 :
         begin

            if Trim(CDSet11.FieldByName('MV_DTE1').AsString) = '' then
               EXIT;

            if Trim(CDSet11.FieldByName('NEW_COST_UNT').AsString) <> '' then
            begin
               if CDSet11.FieldByName('lu_newcostunt').Value = Null then
               begin
                  MessageDlgTimer('존재하지 않는 사용부서입니다.');
                  DBGrid1.SelectedField := CDSet11.FieldByName('NEW_COST_UNT');
                  Exit;
               end;
            end;

            if CDSet11.FieldByName('ASSET_OPER_DEPT').AsString = '' then
            begin
               CDSet11.Edit;
               CDSet11.FieldByName('ASSET_USE_DEPT').Value := CDSet11.FieldByName('NEW_COST_UNT').Value;
               GC7DMS.pc_CDSET_HSP_pro(CDSet11.FieldByName('NEW_COST_UNT').Value);
               CDSet11.Edit;
               CDSet11.FieldByName('HOSPI').AsString := GC7DMS.CDSet_HSP.FieldByName('HSP_CLS').AsString;
            end;
         end;
      {8 .. 9: begin
                if CDSet11.FieldByName('ASSET_USE_DEPT').AsString <> '' then begin
                   if CDSet11.FieldByName('lu_newdepcd').Value = Null then begin
                      MessageDlgTimer('존재하지 않는 사용부서입니다.');
                      DBGrid1.SelectedField := CDSet11.FieldByName('ASSET_USE_DEPT');
                      Exit;
                   end;
                end;

                if CDSet11.FieldByName('ASSET_USE_DEPT').AsString <> '' then begin
                   GC7DMS.pc_CDSET_HSP_pro(CDSet11.FieldByName('ASSET_USE_DEPT').Value);
                   CDSet11.Edit;
                   CDSet11.FieldByName('HOSPI').AsString := GC7DMS.CDSet_HSP.FieldByName('HSP_CLS').AsString;
                end;
             end; }
   end;                                           // case ends....

end;

procedure TGC7120SM.BitBtn3Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
   sMvdte, sMvdte1 : string;
   ls_Reason : string;
begin

   if not (CDSet11.Active) then
      Exit;
   if CDSet11.State in [dsEdit, dsInsert] then
      CDSet11.Post;
   if CDSet11.RecordCount = 0 then
      exit;

   CDSet12.Clone(CDSet11);

   if fc_SaveSheet_pro = False then
   begin
      MessageDlgTimer('저장할 자료가 없습니다.');
      Screen.Cursor := crDefault;
      exit;
   end;
   Screen.Cursor := crHourGlass;

   try
      with CDSet12 do
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);

         ls_Reason := Trim(me_mvReason.Lines.Text);
         me_mvReason.Clear;

         First;
         CDSet12.DisableControls;
         while not CDSet12.Eof do
         begin
            sMvdte := Copy(FieldByName('MV_DTE1').AsString, 1, 4) + Copy(FieldByName('MV_DTE1').AsString, 6, 2) + Copy(FieldByName('MV_DTE1').AsString, 9, 2);
            if Trim(sMvdte) <> '' then
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add(' SELECT MGTNO FROM  GCFXMVDT WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
               lQuery.sql.add('  AND MV_DTE = ''' + sMvdte + '''');
               lQuery.sql.add('  AND REGDTE =    CONVERT(VARCHAR(08), GETDATE(), 112)');
               MEMO1.Text := lQuery.sql.TEXT;
               lQuery.Open;

               if lQuery.RecordCount <= 0 then
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.add('INSERT INTO GCFXMVDT ');
                  lQuery.sql.add('         (MGTNO      , MV_DTE      , REGDTE     , REG_USR, OLD_COST_UNT,   ');
                  lQuery.sql.add('          OLD_DEPT_CD, NEW_COST_UNT, NEW_DEPT_CD, CHK_YN , OCHK_YN )       ');
                  lQuery.sql.add('       VALUES ( ');
                  lQuery.sql.add('               ''' + FieldByName('MGTNO').AsString + ''',');
                  lQuery.sql.add('			         ''' + sMvdte + ''',                       ');
                  lQuery.sql.add('			         CONVERT(VARCHAR(08), GETDATE(), 112),     ');
                  lQuery.sql.add('			         ''' + gUserId + ''',                      ');
                  lQuery.sql.add('					 		 rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''),');
                  lQuery.sql.add('					 		 rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''),');
                  lQuery.sql.add('					 		 rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),   ');
                  lQuery.sql.add('					 		 rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),   ');
                  lQuery.sql.add('					 		 ''Y'',');
                  lQuery.sql.add('					 		 ''Y'')');
                  Memo1.Text := Memo1.Text + lQuery.sql.text;
                  lQuery.ExecSQL;

                // 도저히 이해가 안되는 코드..--;
                // 머하러 인서트하고 다시 업뎃을 할까? 트리거가 걸려있는 테이블도 아니고..
                // 뭔짓인지 의도파악 안되서 그대로 둠..ㅡㅡ;
                  lQuery.Sql.Clear;
                  lQuery.sql.add('  UPDATE GCFXMVDT SET  ');
                  lQuery.sql.add('      OLD_COST_UNT =  ISNULL(rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''), OLD_COST_UNT), ');
                  lQuery.sql.add('      NEW_COST_UNT =  ISNULL(rtrim(''' + FieldByName('NEW_COST_UNT').AsString + ''')   , NEW_COST_UNT), ');
                  lQuery.sql.add('      OLD_DEPT_CD  =  ISNULL(rtrim(''' + FieldByName('ASSET_OPER_DEPT').AsString + '''), OLD_DEPT_CD ), ');
                  lQuery.sql.add('      NEW_DEPT_CD  =  ISNULL(rtrim(''' + FieldByName('NEW_COST_UNT').AsString + ''')   , NEW_DEPT_CD ), ');
                  lQuery.sql.add('      OLD_BLDG     =  ISNULL(rtrim(''' + FieldByName('BLDG').AsString + ''')     , OLD_BLDG ),  ');
                  lQuery.sql.add('      NEW_BLDG     =  ISNULL(rtrim(''' + FieldByName('NEW_BLDG').AsString + ''') , NEW_BLDG ),  ');
                  lQuery.sql.add('      OLD_FLOOR    =  ISNULL(rtrim(''' + FieldByName('FLOOR').AsString + ''')    , OLD_FLOOR ), ');
                  lQuery.sql.add('      NEW_FLOOR    =  ISNULL(rtrim(''' + FieldByName('NEW_FLOOR').AsString + '''), NEW_FLOOR ), ');
                  lQuery.sql.add('      OLD_POS      =  ISNULL(rtrim(''' + FieldByName('POS').AsString + ''')      , OLD_POS ),   ');
                  lQuery.sql.add('      NEW_POS      =  ISNULL(rtrim(''' + FieldByName('NEW_POS').AsString + ''')  , NEW_POS ),   ');
                  lQuery.sql.add('      CHK_YN       =  ''Y'',   ');
                  lQuery.sql.add('      OCHK_YN      =  ''Y'',   ');
                  lQuery.sql.add('      UPDT_DTE     =  CONVERT(VARCHAR(08), GETDATE(), 112),     ');
                  lQuery.sql.add('       UPDTPS      =  ''' + gUserId + '''                       ');
                  lQuery.sql.add('WHERE MGTNO 	     =  ''' + FieldByName('MGTNO').AsString + ''' ');
                  lQuery.sql.add('  AND MV_DTE       =  ''' + sMvdte + '''                        ');
                  lQuery.sql.add('  AND REGDTE       =  CONVERT(VARCHAR(08), GETDATE(), 112)      ');
                  Memo1.Text := Memo1.Text + lQuery.sql.text;
                  lQuery.ExecSQL;
               end
               else
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.add('UPDATE GCFXASTT SET ');
                  lQuery.sql.add('      ASSET_OPER_DEPT =  rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
                  lQuery.sql.add('      UPDT_DTE        =  CONVERT(VARCHAR(08), GETDATE(), 112),     ');
                  lQuery.sql.add('      UPDTPS          =  ''' + gUserId + '''                       ');
                  lQuery.sql.add('WHERE MGTNO 	        =  ''' + FieldByName('MGTNO').AsString + ''' ');
                  Memo1.Text := Memo1.Text + lQuery.sql.text;
                  lQuery.ExecSQL;

                  lQuery.Sql.Clear;
                  lQuery.sql.add('UPDATE GCFXMVDT SET ');
                  lQuery.sql.add('      NEW_COST_UNT  =  rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
                  lQuery.sql.add('      UPDT_DTE      =  CONVERT(VARCHAR(08), GETDATE(), 112),                   ');
                  lQuery.sql.add('      UPDTPS        =  ''' + gUserId + '''                                     ');
                  lQuery.sql.add('WHERE MGTNO 	      =  ''' + FieldByName('MGTNO').AsString + '''               ');
                  lQuery.sql.add('  AND MV_DTE        =  ''' + sMvdte + '''                                      ');
                  lQuery.sql.add('  AND REGDTE        =  CONVERT(VARCHAR(08), GETDATE(), 112)                    ');
                  Memo1.Text := Memo1.Text + lQuery.sql.text;
                  lQuery.ExecSQL;
               end;

               //이동사유에대한 처리...
               if not SameText(ls_Reason, EmptyStr) then
               begin
                  lQuery.Close;
                  lQuery.Sql.Clear;
                  lQuery.SQL.Add('IF EXISTS (SELECT ''*'' FROM GCFXMVRT                                ');
                  lQuery.SQL.Add('            WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString + ''' ');
                  lQuery.SQL.Add('              AND MV_DTE = ''' + sMvdte + '''                        ');
                  lQuery.SQL.Add('              AND REGDTE = CONVERT(VARCHAR(08), GETDATE(), 112) )    ');
                  lQuery.SQL.Add('BEGIN                                                                ');
                  lQuery.SQL.Add('  UPDATE GCFXMVRT                                                    ');
                  lQuery.SQL.Add('     SET REASON  = ''' + ls_Reason + '''                             ');
                  lQuery.SQL.Add('   WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''           ');
                  lQuery.SQL.Add('     AND MV_DTE = ''' + sMvdte + '''                                 ');
                  lQuery.SQL.Add('     AND REGDTE = CONVERT(VARCHAR(08), GETDATE(), 112)               ');
                  lQuery.SQL.Add('END                                                                  ');
                  lQuery.SQL.Add('ELSE                                                                 ');
                  lQuery.SQL.Add('BEGIN                                                                ');
                  lQuery.SQL.Add('  INSERT INTO GCFXMVRT (MGTNO, REGDTE, MV_DTE, REASON )              ');
                  lQuery.SQL.Add('  VALUES(' + QuotedStr(FieldByName('MGTNO').AsString) + ',CONVERT(VARCHAR(08), GETDATE(), 112),'
                                             + QuotedStr(sMvdte) + ',' + QuotedStr(ls_Reason) + ')     ');
                  lQuery.SQL.Add('END                                                                  ');

                  if memo1.Visible then
                     MEMO1.Lines.Add(lQuery.sql.Text);
                  lQuery.ExecSQL;
               end;
               // 이동사유처리 끝....

               lQuery.Sql.Clear;
               lQuery.sql.add('UPDATE GCFXASTT SET   ');
               lQuery.sql.add('      ASSET_USE_DEPT  =  rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
               lQuery.sql.add('      ASSET_OPER_DEPT =  rtrim(''' + FieldByName('NEW_COST_UNT').AsString + '''),');
               lQuery.sql.add('      HOSPI           =  rtrim(''' + FieldByName('HOSPI').AsString     + ''') ,  ');
               lQuery.sql.add('      BLDG            =  rtrim(''' + FieldByName('NEW_BLDG').AsString  + ''') ,  ');
               lQuery.sql.add('      FLOOR           =  rtrim(''' + FieldByName('NEW_FLOOR').AsString + ''') ,  ');
               lQuery.sql.add('      POS             =  rtrim(''' + FieldByName('NEW_POS').AsString   + ''') ,  ');
               lQuery.sql.add('      PART            =  rtrim(''' + FieldByName('PART').AsString      + ''') ,  ');
               lQuery.sql.add('      ETC_IP          =  rtrim(''' + FieldByName('ETC_IP').AsString    + ''') ,  ');
               lQuery.sql.add('      ROOM            =  rtrim(''' + FieldByName('ROOM').AsString      + ''') ,  ');
               lQuery.sql.add('      UPDT_DTE        =  CONVERT(VARCHAR(08), GETDATE(), 112),                   ');
               lQuery.sql.add('      UPDTPS          =  ''' + gUserId + '''                                     ');
               lQuery.sql.add('WHERE MGTNO 	         =  ''' + FieldByName('MGTNO').AsString + '''               ');
               Memo1.Text := Memo1.Text + lQuery.sql.text;
               lQuery.ExecSQL;

            end;
            Next;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         Screen.Cursor := crDefault;
         lQuery.Destroy;
         CDSet11.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet11.EnableControls;
   llRc := commit_work(lQuery);
   CDSet11.Close;
   CDSet11.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.TP!!', mtInformation, [mbOK], 0);

end;

procedure TGC7120SM.BitBtn5Click(Sender : TObject);
begin
   CDSet11.Delete;
end;

procedure TGC7120SM.BitBtn4Click(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc   : Integer;
   sMvdte : string;
begin
   if not (CDSet32.Active) then
      exit;

   if isGWProcessing(CDSet32, 'GCFXMVDT') then
   begin
      MessageDlgTimer('그룹웨어 결재 자료입니다.');
   end;

   try
      with CDSet32 do
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         sMvdte := Copy(FieldByName('MV_DTE1').AsString, 1, 4) + Copy(FieldByName('MV_DTE1').AsString, 6, 2) + Copy(FieldByName('MV_DTE1').AsString, 9, 2);

         if MessageDlg('자산이동요청을 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
         begin
            llRc := begin_work(lQuery);
            lQuery.Sql.Clear;
            lQuery.sql.add(' DELETE GCFXMVDT  ');
            lQuery.sql.add(' WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString  + '''');
            lQuery.sql.add('   AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + '''');
            lQuery.sql.add('   AND REGDTE = ''' + FieldByName('REGDTE').AsString + '''');
            lQuery.ExecSQL;

            lQuery.Sql.Clear;
            lQuery.sql.add(' DELETE GCFXMVRT  ');
            lQuery.sql.add('  WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString  + '''');
            lQuery.sql.add('    AND MV_DTE = ''' + FieldByName('MV_DTE').AsString + '''');
            lQuery.sql.add('    AND REGDTE = ''' + FieldByName('REGDTE').AsString + '''');
            lQuery.ExecSQL;
         end
         else
         begin
            Screen.Cursor := crDefault;
            lQuery.Destroy;
            exit;
         end;

      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet32.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet32.EnableControls;
   llRc := commit_work(lQuery);
   CDSet32.Close;
   CDSet32.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('사용부서 요청이 삭제되었습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7120SM.SpeedButton1Click(Sender : TObject);
begin
   CDSet21.Active := False;
   CDSet21.Active := False;
   with CDSet21 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT                    ');
      Sql.Add('       A.MGTNO,           ');
      Sql.Add('       A.MV_DTE,          ');
      Sql.Add('       A.REGDTE,          ');
      Sql.Add('       A.OLD_COST_UNT,    ');
      Sql.Add('       A.OLD_DEPT_CD,     ');
      Sql.Add('       A.NEW_COST_UNT,    ');
      Sql.Add('       A.NEW_DEPT_CD,     ');
      Sql.Add('       R.REASON           ');
      Sql.Add('  FROM GCFXMVDT A, GCFXMVRT R ');
      Sql.Add(' WHERE A.MGTNO = ''' + Trim(ed_mgtno.Text) + '''   ');
      Sql.Add('   AND ((A.CHK_YN = ''Y'') OR (A.OCHK_YN = ''Y'')) ');
      Sql.Add('   AND A.MGTNO  *= R.MGTNO  ');
      Sql.Add('   AND A.REGDTE *= R.REGDTE ');
      Sql.Add('   AND A.MV_DTE *= R.MV_DTE ');
      Open;
   end;
   CDSet21.Active := True;
   if CDSet21.RecordCount < 1 then
      MessageDlgTimer('관리번호 : ' + ed_mgtno.Text + '에 대한 이동내역이 없습니다.');
end;

procedure TGC7120SM.BitBtn6Click(Sender : TObject);
begin
   if GC7120SR = nil then
   begin
      GC7120SR := TGC7120SR.Create(Application);
      GC7120SR.Show;
   end
   else
   begin
      GC7120SR.WindowState := wsNormal;
      GC7120SR.Show;
   end;
end;

procedure TGC7120SM.bbtnAllDefaultSetClick(Sender : TObject);
var
   DataSet : TADOQuery;
   bm : TBookMark;
   CheckDate : TDateTime;
begin

   if CDSet11.State in [dsEdit, dsInsert] then
      CDSet11.Post;

   if Pagecontrol1.ActivePage = TabSheet1 then
      DataSet := CDSet11
   else
      DataSet := CDSet32;

   if not TryStrToDate(med_mdte.Text, CheckDate) then
   begin
      MessageDlg('이동일자가 올바르지 않습니다.      ' + #13 + #10 + '' + #13 + #10 +
                 '이동일자를 다시 지정하여 주십시오. ', mtInformation, [mbOK], 0);
      exit;
   end;

   if (not DataSet.Active) or (DataSet.RecordCount < 1) then
      Exit;

   Screen.Cursor := crHourGlass;
   try
      with DataSet do
      begin
         bm := GetBookMark;
         First;
         DisableControls;
         while not EOF do
         begin
            Edit;
            FieldByName('MV_DTE1').value := med_mdte.Text;

            if DataSet = CDSET11 then
               FieldByName('NEW_COST_UNT').value := ed_DeptCD.Text;
            Next;
         end;
         EnableControls;

         if BookmarkValid(bm) then
            GotoBookMark(bm);

         dataset.FreeBookmark(bm);
         bm := nil;

      end;

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGC7120SM.BitBtn8Click(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         Edit2.Text          := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
         DBLCBoxCU2.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;

end;

procedure TGC7120SM.ed_mgtnoKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
      SpeedButton1Click(Sender);
end;

procedure TGC7120SM.DBGrid3ColExit(Sender : TObject);
begin
   if (DBGrid3.SelectedIndex = 6) or (DBGrid3.SelectedIndex = 7) then
   begin
      if CDSet32.FieldByName('NEW_COST_UNT').Value <> '' then
      begin
         GC7DMS.pc_CDSET_HSP_pro(CDSet32.FieldByName('NEW_COST_UNT').Value);
         CDSet32.Edit;
         CDSet32.FieldByName('HOSPI').AsString := GC7DMS.CDSet_HSP.FieldByName('HSP_CLS').AsString;
      end;
   end;
end;

procedure TGC7120SM.DBGrid3KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Return then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC7120SM.CDSET11BeforePost(DataSet : TDataSet);
begin
   try
      CDSet_chk.Active := False;
      with CDSet_chk do
      begin
         Close;
         Sql.Clear;
         Sql.Add('SELECT MGTNO               ');
         Sql.Add('  FROM GCFXMVDT            ');
         Sql.Add(' WHERE MGTNO  = ''' + CDSet11.FieldByName('MGTNO').AsString   + '''  ');
         Sql.Add('   AND MV_DTE = ''' + CDSet11.FieldByName('MV_DTE1').AsString + '''  ');
         Sql.Add('   AND REGDTE = ''' + FormatDateTime('yyyymmdd', Date) + '''         ');
         Open;
      end;
      CDSet_chk.Active := True;

      (* 자산이동명세 GCFXMVDT 에 존재하는지 체크 *)
      if CDSet_chk.RecordCount > 0 then
      begin
         if MessageDlg(CDSet11.FieldByName('MGTNO').AsString + ': 금일 이동요청이 있습니다.' + chr(13) +
            '기존 이동요청을 수정하시겠습니까?', mtConfirmation, [mbYes] + [mbNO], 0) = mrNo then
         begin
            CDSet11.Cancel;
            DBGrid1.SelectedField := CDSet11.FieldByName('MV_DTE1');
            DBGrid1.SetFocus;
            Abort;
         end;
      end;

      if Trim(CDSet11.FieldByName('NEW_COST_UNT').AsString) = '' then
      begin
         MessageDlgTimer(CDSet11.FieldByName('MGTNO').AsString + ': 사용부서를 등록하세요.' + chr(13) +
                        '작업을 취소하려면 ESC키를 누르세요.');
         DBGrid1.SelectedField := CDSet11.FieldByName('NEW_COST_UNT');
         DBGrid1.SetFocus;
         Abort;
      end
      else
      begin
         if Trim(CDSet11.FieldByName('NEW_COST_UNT').AsString) <> '' then
         begin
            if CDSet11.FieldByName('lu_newcostunt').Value = Null then
            begin
               MessageDlgTimer('존재하지 않는 사용부서입니다.');
               DBGrid1.SelectedField := CDSet11.FieldByName('NEW_COST_UNT');
               DBGrid1.SetFocus;
               Abort;
            end;
         end;
      end;

      if Trim(CDSet11.FieldByName('MV_DTE1').AsString) = '' then
      begin
         MessageDlgTimer(CDSet11.FieldByName('MGTNO').AsString + ': 이동일자를 등록하세요.');
         DBGrid1.SelectedField := CDSet11.FieldByName('MV_DTE1');
         DBGrid1.SetFocus;
         Abort;
      end;
   finally
      DataSet.EnableControls;
   end;
end;

procedure TGC7120SM.ed_DeptCDChange(Sender : TObject);
begin
   DBLCBoxCU1.KeyValue := ed_DeptCD.Text;
end;

procedure TGC7120SM.Edit2Change(Sender : TObject);
begin
   DBLCBoxCU2.KeyValue := Edit2.Text;
end;

procedure TGC7120SM.Edit3Exit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Edit3.Text;

   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCU.KeyValue);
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

procedure TGC7120SM.FormDestroy(Sender : TObject);
begin
   GC7120SM := nil;
end;

procedure TGC7120SM.DBGrid1EditButtonClick(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         if not (TDBGrid(Sender).DataSource.DataSet.State in [dsEdit, dsInsert]) then
            TDBGrid(Sender).DataSource.DataSet.Edit;
         TDBGrid(Sender).DataSource.DataSet.FieldByName('NEW_COST_UNT').AsString := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
         TDBGrid(Sender).SelectedIndex := TDBGrid(Sender).SelectedIndex + 1;
      end;

   finally
      GC7103S.Close;
   end;
end;

procedure TGC7120SM.DBGrid3EditButtonClick(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         if not (TDBGrid(Sender).DataSource.DataSet.State in [dsEdit, dsInsert]) then
            TDBGrid(Sender).DataSource.DataSet.Edit;
         TDBGrid(Sender).DataSource.DataSet.FieldByName('NEW_DEPT_CD').AsString := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;

end;

function TGC7120SM.Check_MVDTE(aQry: TADOQuery): Integer;
var
  i: Integer;
begin
   Result := 0;
   aQry.First;
   for i:= 0 to aQry.RecordCount-1 do
   begin
      if (Trim(aQry.FieldByName('MV_DTE1').AsString) = '') or
         (Trim(aQry.FieldByName('MV_DTE1').AsString) = '-  -') then
      begin
         Result := -1;
         Exit;
      end;

      if Length(Trim(aQry.FieldByName('MV_DTE1').AsString))  <> 10 then
      begin
         Result := -2;
         Exit;
      end;

      aQry.Next;
   end;
end;

end.
