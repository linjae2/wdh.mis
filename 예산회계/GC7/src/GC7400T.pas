//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7400S - 고정자산총괄대장)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7400T;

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
   Grids,
   DBGridEH,
   DBCtrls,
   ExtCtrls,
   Db,
   Variants,
   DBGrids,
   ComCtrls,
   ShellAPI,
   ADODB;

type
   TGC7400S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      DS1 : TDataSource;
      DBGrid1 : TDBGrid;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Btn_Excel : TBitBtn;
      Label3 : TLabel;
      Label19 : TLabel;
      Label1 : TLabel;
      Label4 : TLabel;
      Label7 : TLabel;
      Label9 : TLabel;
      Label6 : TLabel;
      BitBtn3 : TBitBtn;
      BitBtn1 : TBitBtn;
      BitBtn2 : TBitBtn;
      CDSet1 : TADOQuery;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ACCT_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1UNT : TStringField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1ASSET_FRCT_CD : TStringField;
      CDSet1CODNAME : TStringField;
      CDSet1ASSET_SENTA_DEPT : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1lu_oper_nm : TStringField;
      CDSet1POS_CD : TStringField;
      CDSet1ENDUYR : TIntegerField;
      CDSet1VENDOR_CD : TStringField;
      CDSet1lu_vendor_nm : TStringField;
      CDSet1ASSET_ACQ_CD : TStringField;
      CDSet1MAKER_CD : TStringField;
      CDSet1SERIAL_NO : TStringField;
      CDSet1DEAL_DTE : TStringField;
      CDSet1INS_MGTNO : TStringField;
      CDSet1INS_FROM : TStringField;
      CDSet1INS_TO : TStringField;
      CDSet1INS_MONY : TFloatField;
      CDSet1DUTYFREE_EDTE : TStringField;
      CDSet1FLOAN_NO : TStringField;
      CDSet1IMP_NO : TStringField;
      CDSet1lu_senta_nm : TStringField;
      DBLCBoxCUFA : TDBLookupComboBox;
      cbo_acct_f : TComboBox;
      cbo_acct_t : TComboBox;
      DBLCBox101 : TDBLookupComboBox;
      RG1 : TRadioGroup;
      pnRg1 : TPanel;
      Label2 : TLabel;
      Label8 : TLabel;
      ed_year_f : TEdit;
      UpDown3 : TUpDown;
      ed_mon_f : TEdit;
      UpDown4 : TUpDown;
      ed_year_t : TEdit;
      UpDown5 : TUpDown;
      ed_mon_t : TEdit;
      UpDown6 : TUpDown;
      DBLCBoxSenta : TDBLookupComboBox;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      ed_use_dept : TEdit;
      DBLCBoxCU1 : TDBLookupComboBox;
      BitBtnSel : TBitBtn;
      pnRg0 : TPanel;
      UpDown2 : TUpDown;
      ed_year : TEdit;
      Label5 : TLabel;
      UpDown1 : TUpDown;
      ed_mon : TEdit;
      ed_senta : TEdit;
    CDSet1ACQ_CDNM: TStringField;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure cbo_acct_fClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure Btn_ExcelClick(Sender : TObject);
      procedure DBLCBox101KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BitBtn3Click(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure ed_sentaKeyPress(Sender : TObject; var Key : Char);
      procedure ed_use_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU1Click(Sender : TObject);
      procedure DBLCBoxSentaClick(Sender : TObject);
      procedure RG1Click(Sender : TObject);
      procedure ed_sentaExit(Sender : TObject);
      procedure ed_deptExit(Sender : TObject);
      procedure ed_use_deptExit(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7400S : TGC7400S;

implementation

uses GC7400T1,
   GC7400T2,
   mUtils,
   GC7DMT,
   GC7000T,
   GC7103T,
   GCCommon;

{$R *.DFM}

procedure TGC7400S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7400S.BitBtnSelClick(Sender : TObject);
var
   st_Acqf, st_Acqt : string;
begin

   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;

   if rg1.ItemIndex = 0 then
   begin
      st_Acqf := '19700101';
      st_Acqt := ed_year.Text + FormatFloat('00', StrToInt(ed_mon.Text)) + '31';
   end
   else
   begin
      st_Acqf := ed_year_f.Text + FormatFloat('00', StrToInt(ed_mon_f.Text)) + '01';
      st_Acqt := ed_year_t.Text + FormatFloat('00', StrToInt(ed_mon_t.Text)) + '31';
   end;

   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT                                                                                   ');
      Sql.Add('        A.MGTNO  + (CASE WHEN A.CAPITALNO > 0 THEN ''-''+ CONVERT(VARCHAR,A.CAPITALNO) ELSE '''' END)               MGTNO,                                                     ');
      Sql.Add('        A.SEQNO                SEQNO,                                                     ');
      Sql.Add('        B.ACCT_CD              ACCT_CD,                                                   ');
      Sql.Add('        B.ASSET_FRCT_CD        ASSET_FRCT_CD,                                             ');
      Sql.Add('        B.ASSET_SENTA_DEPT     ASSET_SENTA_DEPT,                                          ');
      Sql.Add('        B.ASSET_OPER_DEPT      ASSET_OPER_DEPT,                                           ');
      Sql.Add('        B.ASSET_USE_DEPT       ASSET_USE_DEPT,                                            ');
      Sql.Add('        B.POS_CD               POS_CD,                                                    ');
      Sql.Add('        B.ENDUYR               ENDUYR,                                                    ');
      Sql.Add('        B.INS_MGTNO            INS_MGTNO,                                                 ');
      Sql.Add('        B.INS_FROM             INS_FROM,                                                  ');
      Sql.Add('        B.INS_TO               INS_TO,                                                    ');
      Sql.Add('        B.INS_MONY             INS_MONY,                                                  ');
      Sql.Add('        B.DUTYFREE_EDTE        DUTYFREE_EDTE,                                             ');
      Sql.Add('        B.FLOAN_NO             FLOAN_NO,                                                  ');
      Sql.Add('        B.IMP_NO               IMP_NO,                                                    ');
      Sql.Add('        A.MODEL_NM             MODEL_NM,                                                  ');
      Sql.Add('        A.SZ                   SZ,                                                        ');
      Sql.Add('        A.UNT                  UNT,                                                       ');
      Sql.Add('        A.ACQ_DTE              ACQ_DTE,                                                   ');
      Sql.Add('        A.VENDOR_CD            VENDOR_CD,                                                 ');
      Sql.Add('        A.ASSET_ACQ_CD         ASSET_ACQ_CD,                                              ');
      Sql.Add('        ISNULL(D.CODNAME,'''') ACQ_CDNM,                                                  ');//자산취득구분명
      Sql.Add('        A.MAKER_CD             MAKER_CD,                                                  ');
      Sql.Add('        A.SERIAL_NO            SERIAL_NO,                                                 ');
      Sql.Add('        A.DEAL_DTE             DEAL_DTE,                                                  ');
      Sql.Add('        A.ACQ_PRC              ACQ_PRC,                                                   ');
      Sql.Add('        C.CODNAME              CODNAME                                                    ');
      Sql.Add('  FROM  GCFXASDT A, GCFXASTT B,                                                           ');
      Sql.Add('        (select CCD, CODNAME from CCCODEST where CODEGUBN = ''119'') C,                   ');
      Sql.Add('        (select CCD, CODNAME from CCCODEST where CODEGUBN = ''112'') D                    ');//자산취득구분코드
      Sql.Add(' WHERE                                                                                    ');
      Sql.Add('        A.MGTNO = B.MGTNO                                                                 ');
      Sql.Add('   AND  A.ACQ_DTE BETWEEN ''' + st_Acqf + ''' AND ''' + st_Acqt + '''                     ');
      Sql.Add('   AND  B.HOSPI   LIKE  isnull(rtrim(''' + VarToStr(DBLCBox101.KeyValue) + '''), B.HOSPI) ');
      Sql.Add('   AND  B.ACCT_CD BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''),B.ACCT_CD)            ');
      Sql.Add('                      AND isnull(rtrim(''' + cbo_acct_t.Text + '''),B.ACCT_CD)            ');
      Sql.Add('   AND  (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_Acqt + ''' )                         ');
      Sql.Add('   AND  B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT like isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''), COST_UNT) ) ');
      Sql.Add('   AND  C.CCD =* B.ASSET_FRCT_CD                                                          ');
      Sql.Add('   AND  D.CCD =* A.ASSET_ACQ_CD                                                           ');
      {if  Length(ed_senta.Text) > 0 then
          Sql.Add('   AND  B.ASSET_SENTA_DEPT  LIKE ''' + ed_senta.Text +'''     ');}
      if Length(Trim(ed_dept.Text)) > 0 then
         Sql.Add('   AND  B.ASSET_OPER_DEPT   = ''' + ed_dept.Text + '''  ');
      {if  Length(ed_use_dept.Text) > 0 then
          Sql.Add('   AND  B.ASSET_USE_DEPT    LIKE ''' + ed_use_dept.Text  +'''   ');}
      Sql.Add('   ORDER BY B.ACCT_CD, B.ASSET_OPER_DEPT, A.MGTNO, A.SEQNO ');
      CDSet1.Open;
   end;
   { DONE : 2009.04.02 modify }
   CDSet1.Active := True;
   Screen.Cursor := crDefault;
   {GC7000S.StatusBar1.Panels[1].Text := '총 '+ IntToStr(CDSet1.RecordCount)
    + '건의 자료가 조회되었습니다.';}
end;

procedure TGC7400S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
   GC7400S := nil;
end;

procedure TGC7400S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      DBLCBoxCUFA.KeyValue := '';
   end;
end;

procedure TGC7400S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      cbo_acct_t.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         cbo_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7400S.Bbt_PreviewClick(Sender : TObject);
begin

   if CDSet1.Active = False then
      exit;

   if CDSet1.RecordCount = 0 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;
   //2001-11-29 A4용지로 수정}
   GC7400S2 := TGC7400S2.Create(Application);
   GC7400S2.CDSet1.Clone(CDSet1);

   Screen.Cursor := crDefault;
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7400S2.QuickRep1.Preview
   else
      GC7400S2.QuickRep1.Print;

   GC7400S2.Close;
end;

procedure TGC7400S.cbo_acct_fClick(Sender : TObject);
begin
   if Cbo_Acct_T.Text = '' then
      Cbo_Acct_T.Text := Cbo_Acct_F.Text;
end;

procedure TGC7400S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         DBLCBoxCU.KeyValue := Ed_dept.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7400S.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7400S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   ed_mon.Text := smm;

   ed_year_f.Text := syy;
   ed_mon_f.Text := '01';

   ed_year_t.Text := syy;
   ed_mon_t.Text := smm;

   GC7DMS.pc_CDSetAC_pro;                         // 계정코드
   GC7DMS.pc_CDSetVC_pro;
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드

   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   DBLCbox101.KeyValue := '';
end;

procedure TGC7400S.Btn_ExcelClick(Sender : TObject);
begin
   AddTitle(CDSet1);
   PutData(CDSet1, '고정자산총괄대장');
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar('고정자산총괄대장' + '.xls'), '', '', SW_SHOW);
end;

procedure TGC7400S.DBLCBox101KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   try
      if (key = vk_Back) or (key = vk_Delete) then
      begin
         DBLCbox101.KeyValue := '';
      end;
   finally
   end;
end;

procedure TGC7400S.BitBtn3Click(Sender : TObject);
begin
   // 2005.06.14 현재 숨겨져 있음.
   if GC7103S = nil then
   begin
      GC7103S := TGC7103S.Create(Application);
      GC7103S.Label1.Caption := 'T1';
      GC7103S.Show;
   end
   else
   begin
      GC7103S.WindowState := wsNormal;
      GC7103S.Label1.Caption := 'T1';
      GC7103S.Show;
   end;
end;

procedure TGC7400S.BitBtn1Click(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;

      if GC7103S.ModalResult = mrOk then
      begin
         ed_dept.Text := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
         DBLCBoxCU.KeyValue := GC7103S.CDSet_like.FieldByName('DEPT_CD').AsString;
      end;

   finally
      GC7103S.Close;
   end;
end;

procedure TGC7400S.BitBtn2Click(Sender : TObject);
begin
   // 2005.06.14 현재 숨겨져 있음.
   if GC7103S = nil then
   begin
      GC7103S := TGC7103S.Create(Application);
      GC7103S.Label1.Caption := 'D1';
      GC7103S.Show;
   end
   else
   begin
      GC7103S.WindowState := wsNormal;
      GC7103S.Label1.Caption := 'D1';
      GC7103S.Show;
   end;
end;

procedure TGC7400S.ed_sentaKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_senta then
      begin
         DBLCBoxSenta.KeyValue := Ed_senta.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7400S.ed_use_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_use_dept then
      begin
         DBLCBoxCU1.KeyValue := Ed_use_dept.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7400S.DBLCBoxCU1Click(Sender : TObject);
begin
   ed_use_dept.Text := DBLCBoxCU1.KeyValue;
end;

procedure TGC7400S.DBLCBoxSentaClick(Sender : TObject);
begin
   ed_senta.Text := DBLCBoxSenta.KeyValue;
end;

procedure TGC7400S.RG1Click(Sender : TObject);
begin
   if rg1.ItemIndex = 0 then
   begin
      pnRg1.Visible := False;
      pnRg0.Visible := True;
      ed_year.Text := syy;
      ed_mon.Text := smm;

   end
   else
   begin
      pnRg0.Visible := False;
      pnRg1.Visible := True;

      ed_year_f.Text := syy;
      ed_mon_f.Text := '1';

      ed_year_t.Text := syy;
      ed_mon_t.Text := smm;

   end;

end;

procedure TGC7400S.ed_sentaExit(Sender : TObject);
begin
   DBLCBoxSenta.KeyValue := Ed_senta.Text;
end;

procedure TGC7400S.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Ed_dept.Text;
end;

procedure TGC7400S.ed_use_deptExit(Sender : TObject);
begin
   DBLCBoxCU1.KeyValue := Ed_use_dept.Text;
end;

end.
