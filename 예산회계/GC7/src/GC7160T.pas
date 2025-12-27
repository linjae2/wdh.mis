//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7160S - 주요고정자산조회)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7160T;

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
   DBGridEH,
   StdCtrls,
   DBCtrls,
   ExtCtrls,
   Db,
   ADODB,
   Buttons,
   ComCtrls,
   Mask,
   Variants,
   Numedit,
   ShellAPI,
   ComObj;

type
   TGC7160S = class(TForm)
      Panel1 : TPanel;
      Panel3 : TPanel;
      Label1 : TLabel;
      BitBtnEnd : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Label4 : TLabel;
      Label2 : TLabel;
      Label3 : TLabel;
      Label5 : TLabel;
      Label7 : TLabel;
      Label8 : TLabel;
      Label9 : TLabel;
      BtnExcel : TBitBtn;
      Label19 : TLabel;
      CDSet1 : TADOQuery;
      CDSet1lu_opernm : TStringField;
      CDSet1ca_ASSET_KBN : TStringField;
      CDSet1lu_Hospi : TStringField;
      DBLCBoxCUFA : TDBLookupComboBox;
      cbo_acct : TComboBox;
      DBLCBox101 : TDBLookupComboBox;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      med_mdte_f : TMaskEdit;
      dtp_f : TDateTimePicker;
      med_mdte_t : TMaskEdit;
      dtp_t : TDateTimePicker;
      ed_f : TEdit;
      ed_t : TEdit;
      rg1 : TRadioGroup;
      CDSet1ASSET_KBN : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1MGTNO : TStringField;
      CDSet1SEQNO : TIntegerField;
      CDSet1ACQ_DTE : TStringField;
      CDSet1ADTE : TStringField;
      CDSet1ENDUYR : TIntegerField;
      CDSet1REMAIN_MM : TIntegerField;
      CDSet1ACCT_CD : TStringField;
      CDSet1ASSET_OPER_DEPT : TStringField;
      CDSet1ASSET_FRCT_CD : TStringField;
      CDSet1MODEL_NM : TStringField;
      CDSet1SZ : TStringField;
      CDSet1ASSET_ACQ_CD : TStringField;
      Label10 : TLabel;
      DateTimePicker2 : TDateTimePicker;
      bbtnDateSelector : TBitBtn;
      cbxCapitalYN : TCheckBox;
      Label6 : TLabel;
      ed_capital : TEdit;
      DBLCBoxCapital : TDBLookupComboBox;
      cbx_medaccount : TComboBox;
      Label11 : TLabel;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1PRE_DPRC_SUM : TBCDField;
      CDSet1MED_ACCOUNT_YN : TStringField;
    CDSet1ca_DPRC_SUM: TFloatField;
    CDSet1ca_REMAIN_NM: TFloatField;
    CDSet1ACQ_PRC: TFloatField;
    CDSet1DPRC: TFloatField;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure dtp_fChange(Sender : TObject);
      procedure dtp_tChange(Sender : TObject);
      procedure BtnExcelClick(Sender : TObject);
      procedure CDSet12CalcFields(DataSet : TDataSet);
      procedure DBLCBox101KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure ed_deptExit(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
      procedure DBLCBoxCapitalClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7160S : TGC7160S;

implementation

uses GC7DMT,
   mUtils,
   GC7160T1,
   GCCommon;                                      //GC7340T1,

{$R *.DFM}

procedure TGC7160S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7160S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7160S := nil;
end;

procedure TGC7160S.Bbt_PreviewClick(Sender : TObject);
var
   I_ACQ_DTE_T, I_ACQ_DTE_F : string;
   sAcctcd, sOpdept, sAcqdte1, sAcqdte2, sAcqPrc1, sAcqPrc2 : string;
begin
   // 취득일자
   if med_mdte_f.Text = '    -  -  ' then
      sAcqdte1 := '00000000'
   else
      sAcqdte1 := copy(med_mdte_f.Text, 1, 4) + copy(med_mdte_f.Text, 6, 2) + copy(med_mdte_f.Text, 9, 2);
   if med_mdte_t.Text = '    -  -  ' then
      sAcqdte2 := FormatDateTime('yyyymmdd', DateTimePicker2.Date)
   else
      sAcqdte2 := copy(med_mdte_t.Text, 1, 4) + copy(med_mdte_t.Text, 6, 2) + copy(med_mdte_t.Text, 9, 2);
   // 계정코드
   sAcctcd := Trim(cbo_acct.Text);

   // 운여부서
   sOpdept := Trim(ed_dept.Text);
   // 취득금액
   sAcqPrc1 := '0';
   sAcqPrc2 := '0';
   if (Length(ed_f.Text) = 0) and (Length(ed_t.Text) = 0) then
   begin
      sAcqPrc1 := '0';
      sAcqPrc2 := '9999999999999';
   end
   else
   begin
      sAcqPrc1 := ed_f.Text;
      sAcqPrc2 := ed_t.Text;
   end;

   Screen.Cursor := crHourGlass;

   CDSet1.Active := False;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('    SELECT                             ');
      Sql.Add('           B.ASSET_KBN                             ASSET_KBN,                                ');
      Sql.Add('           B.HOSPI                                 HOSPI,                                    ');
      Sql.Add('           A.MGTNO + (CASE WHEN A.CAPITALNO > 0 THEN ''-''+ CONVERT(VARCHAR,A.CAPITALNO) ELSE ''  '' END)    MGTNO,                                    ');
      Sql.Add('           B.MED_ACCOUNT_YN                         MED_ACCOUNT_YN,                                    ');
      Sql.Add('           COUNT(A.SEQNO)                          SEQNO,                                    ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE ELSE '' '' END)   ACQ_DTE,                 ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN SUBSTRING(A.ACQ_DTE,1,4) ELSE  '' '' END) ADTE,      ');
      Sql.Add('           MAX(A.ACQ_DTE)                          ACQ_DTE,                 ');
      Sql.Add('           MAX(SUBSTRING(A.ACQ_DTE,1,4))           ADTE,      ');
      Sql.Add('           SUM(A.ACQ_PRC)                          ACQ_PRC,                                  ');
      Sql.Add('           MAX(B.ENDUYR)                           ENDUYR,                                   ');
      Sql.Add('           MAX(A.REMAIN_MM)                        REMAIN_MM,                                '); //2004-08-23
      Sql.Add('           B.ACCT_CD                               ACCT_CD,                                  ');
      Sql.Add('           MAX(B.ASSET_OPER_DEPT)                  ASSET_OPER_DEPT,                          ');
      Sql.Add('           MAX(B.ASSET_USE_DEPT)                   ASSET_USE_DEPT,                           ');
      Sql.Add('           MAX(B.ASSET_FRCT_CD)                    ASSET_FRCT_CD,                            ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM     ELSE '' '' END)   MODEL_NM,           ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.SZ           ELSE '' '' END)         SZ,           ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.ASSET_ACQ_CD ELSE '' '' END)   ASSET_ACQ_CD        ');

      Sql.Add('           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.MODEL_NM     ELSE '' '' END)   MODEL_NM,           ');
      Sql.Add('           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.SZ           ELSE '' '' END)         SZ,           ');
      Sql.Add('           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.ASSET_ACQ_CD ELSE '' '' END)   ASSET_ACQ_CD,        ');
      Sql.Add('           SUM(CASE ' + QuotedStr(FormatDateTime('MM', DateTimePicker2.Date)) + ' WHEN ''01'' THEN C.DPRC01       ');
      Sql.Add('                         WHEN ''02'' THEN C.DPRC01+C.DPRC02       ');
      Sql.Add('                         WHEN ''03'' THEN C.DPRC01+C.DPRC02+C.DPRC03       ');
      Sql.Add('                         WHEN ''04'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04       ');
      Sql.Add('                         WHEN ''05'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05       ');
      Sql.Add('                         WHEN ''06'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06       ');
      Sql.Add('                         WHEN ''07'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07       ');
      Sql.Add('                         WHEN ''08'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08       ');
      Sql.Add('                         WHEN ''09'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09       ');
      Sql.Add('                         WHEN ''10'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10       ');
      Sql.Add('                         WHEN ''11'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11       ');
      Sql.Add('                                   ELSE C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11+C.DPRC12 END) DPRC,       ');
      Sql.Add('            SUM(C.PRE_DPRC_SUM) PRE_DPRC_SUM       ');
      Sql.Add('       FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                                                           ');
      Sql.Add('       WHERE A.MGTNO = B.MGTNO                                                                                 ');
      Sql.Add('         AND A.MGTNO *= C.MGTNO                                                             ');
      Sql.Add('         AND A.SEQNO *= C.SEQNO                                                           ');
      Sql.Add('         AND C.FIS_YR = ' + QuotedStr(FormatDateTime('yyyy', DateTimePicker2.Date)) + '    ');

      if DBLCBox101.KeyValue <> Null then
         Sql.Add('       AND B.HOSPI     = ''' + VarTostr(DBLCBox101.KeyValue) + '''   ');
      if sAcctcd <> '' then
         Sql.Add('       AND B.ACCT_CD   = rtrim(''' + sAcctcd + ''')                  ');
      if sOpdept <> '' then
         Sql.Add('       AND B.ASSET_OPER_DEPT  = rtrim(''' + sOpdept + ''')           ');

      if cbxCapitalYN.Checked then
         sql.Add('    AND A.CAPITALYN = ''1''     ');

      // 자금종류.
      if not SameText(Trim(Self.ed_capital.Text), EmptyStr) then
      begin
         sql.Add('    AND A.ASSET_ACQ_CD = ' + QuotedStr(Self.ed_capital.Text) + '     ');
      end;

      // 의료발전회계 자료 구분.
      case Self.cbx_medaccount.ItemIndex of
         1 : sql.Add('    AND B.MED_ACCOUNT_YN = ''Y''     ');
         2 : sql.Add('    AND B.MED_ACCOUNT_YN = ''N''     ');
      end;

      Sql.Add('       AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''))');
      Sql.Add('       AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + FormatDateTime('yyyyMMdd', DateTimePicker2.Date) + ''')                           ');
      // 취득일자
      Sql.Add(' AND A.ACQ_DTE BETWEEN ''' + sAcqdte1 + ''' AND ''' + sAcqdte2 + '''      ');
      Sql.Add(' GROUP BY B.HOSPI, B.ASSET_KBN,  B.ACCT_CD , A.MGTNO, A.CAPITALNO,B.MED_ACCOUNT_YN                 ');
      case rg1.ItemIndex of
         0 :
            begin
               //계정(계) + 취득금액 + 취득일자
               Sql.Add(' ORDER BY  HOSPI,  ASSET_KBN,  ACCT_CD,  ACQ_PRC,  ACQ_DTE, A.CAPITALNO ');
            end;
         1 :
            begin
               // 계정(계) + 년도(계) + 취득일자
               Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  ACQ_DTE,  MGTNO, SEQNO, A.CAPITALNO ');
            end;

         2 :
            begin
               // 계정(계) + 물품명 + 운영부서 + 관리번호
               Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  MODEL_NM,  ASSET_OPER_DEPT,   MGTNO,  SEQNO, A.CAPITALNO ');
            end;
         3 :
            begin
               // 계정(계) + 부서(계) + 사용부서 + 관리번호
               Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  ASSET_OPER_DEPT,  MGTNO,  SEQNO, A.CAPITALNO ');
            end;
         {4 : begin
                // 계정(계) + 사용부서 + 관리번호
                Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  ASSET_OPER_DEPT,  MGTNO,  SEQNO, A.CAPITALNO');
             end;}
      end;

      SQLWriter(CDSet1);

      Open;
   end;
   CDSet1.Filtered := False;
   if (Length(ed_f.Text) > 0) and (Length(ed_t.Text) > 0) then
   begin
      CDSet1.Filtered := True;
      CDSet1.Filter := ' ACQ_PRC BETWEEN ' + VarToStr(sAcqPrc1) + ' AND ' + VarToStr(sAcqPrc2) + '';
   end;
   //  CDSet1.Active := True;
   //  CDSet1.EnableControls;

   Screen.Cursor := crDefault;
   if CDSet1.RecordCount < 1 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      Exit;
   end;

   GC7160S1 := TGC7160S1.Create(Application);
   GC7160S1.CDSet1.Clone(CDSet1);
   with GC7160S1 do
   begin
      if cbxCapitalYN.Checked then
         GC7160S1.QuickRep1.ReportTitle := '자본적지출명세'
      else
         GC7160S1.QuickRep1.ReportTitle := '주요고정자산명세';

      case Self.cbx_medaccount.ItemIndex of
         1 : QRlbl_medaccount.Caption := '의료 발전회계 : Y';
         2 : QRlbl_medaccount.Caption := '의료 발전회계 : N';
      else
         QRlbl_medaccount.Caption := EmptyStr;
      end;

      qrlbl_ACQ_DTE.Caption := sAcqdte1 + ' - ' + sAcqdte2; //2004-08-04
      //   QRGroup_asset_kbn.Enabled   := True;
      QRGroup_acct_cd.Enabled := False;
      QRGroup_oper.Enabled := False;
      QRGroup_adte.Enabled := False;

      QRGFooter_Adte.Enabled := False;
      QRGFooter_Oper.Enabled := False;
      QRGFooter_ACCT.Enabled := False;
      //     QRGFooter_Asset_kbn.Enabled := True;

      case GC7160S.rg1.ItemIndex of
         0 :
            begin
               //계정(계) + 취득금액 + 취득일자
               QRGroup_acct_cd.Enabled := True;
               QRGFooter_ACCT.Enabled := True;
            end;
         1 :
            begin
               // 계정(계) + 년도(계) + 취득일자
               QRGroup_acct_cd.Enabled := True;
               QRGFooter_ACCT.Enabled := True;
            end;

         2 :
            begin
               // 계정(계) + 물품명 + 운영부서 + 관리번호
               QRGroup_acct_cd.Enabled := True;
               QRGroup_oper.Enabled := True;
               QRGroup_oper.Enabled := True;
               QRGFooter_Oper.Enabled := True;

            end;
         3 :
            begin
               // 계정(계) + 부서(계) + 사용부서 + 관리번호
               QRGroup_acct_cd.Enabled := True;
               QRGroup_oper.Enabled := True;
               QRGFooter_Oper.Enabled := True;
               QRGFooter_ACCT.Enabled := True;
            end;
         { 4 : begin
                 // 계정(계) + 사용부서 + 관리번호
                 QRGroup_acct_cd.Enabled     := True;
                 QRGroup_oper.Enabled        := True;
                 QRGFooter_Oper.Enabled      := True;
                 QRGFooter_ACCT.Enabled      := True;
              end;}
      end;
   end;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7160S1.QuickRep1.Preview
   else
      GC7160S1.QuickRep1.Print;

   GC7160S1.Close;
end;

procedure TGC7160S.DBLCBoxCUFAClick(Sender : TObject);
begin
   with GC7DMS.CDSET_ACC do
   begin
      Active := False;
      Close;
      Sql.Clear;
      Sql.Add(' Select	ACCT_CD ');
      Sql.Add(' From  GCFXMGDT ');
      Sql.Add(' where (VALID is null OR VALID = ''Y'')  ');
      Sql.Add('   And (COST_UNT like :ICOST_UNT) ');
      Sql.Add(' Order by ACCT_CD ');
      Parameters.ParamByName('ICOST_UNT').Value := DBLCBoxCUFA.KeyValue + '%';
      Active := True;
      First;
      cbo_acct.Clear;
      while not EOF do
      begin
         cbo_acct.Items.Add(FieldbyName('ACCT_CD').AsString);
         Next;
      end;
   end;
end;

procedure TGC7160S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         ed_DeptExit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7160S.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7160S.FormShow(Sender : TObject);
begin
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   //  DBLCBoxCUFA.KeyValue := gUserDept;
   //  DBLCBoxCUFAClick(Sender);

     // 부서설정
   GC7DMS.pc_CDSetCU_pro;
   // lookup 필드설정
   GC7DMS.pc_CDSet_pro('119', GC7DMS.CDSet19);
   GC7DMS.pc_CDSet_pro('112', GC7DMS.CDSet14);
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;

   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);

   // 자산관리 부서해당 계정코드 설정
   DBLCBoxCUFAClick(Sender);

   DateTimePicker2.Date := now;
end;

procedure TGC7160S.dtp_fChange(Sender : TObject);
begin
   med_mdte_f.Text := DateToStr(dtp_f.Date);
end;

procedure TGC7160S.dtp_tChange(Sender : TObject);
begin
   med_mdte_t.Text := DateToStr(dtp_t.Date);
end;

procedure TGC7160S.BtnExcelClick(Sender : TObject);
var
   I_ACQ_DTE_T, I_ACQ_DTE_F : string;
   Index : string;
   sAcctcd, sOpdept, sAcqdte1, sAcqdte2, sAcqPrc1, sAcqPrc2 : string;
begin
   // 취득일자
   if med_mdte_f.Text = '    -  -  ' then
      sAcqdte1 := '00000000'
   else
      sAcqdte1 := copy(med_mdte_f.Text, 1, 4) + copy(med_mdte_f.Text, 6, 2) + copy(med_mdte_f.Text, 9, 2);
   if med_mdte_t.Text = '    -  -  ' then
      sAcqdte2 := '99991231'
   else
      sAcqdte2 := copy(med_mdte_t.Text, 1, 4) + copy(med_mdte_t.Text, 6, 2) + copy(med_mdte_t.Text, 9, 2);
   // 계정코드
   sAcctcd := Trim(cbo_acct.Text);

   // 운여부서
   sOpdept := Trim(ed_dept.Text);
   // 취득금액
   sAcqPrc1 := '0';
   sAcqPrc2 := '0';
   if (Length(ed_f.Text) = 0) and (Length(ed_t.Text) = 0) then
   begin
      sAcqPrc1 := '0';
      sAcqPrc2 := '9999999999999';
   end
   else
   begin
      sAcqPrc1 := ed_f.Text;
      sAcqPrc2 := ed_t.Text;
   end;

{
   case rg1.ItemIndex of
      0 : Index := ' Order By HOSPI,ASSET_KBN,ACCT_CD,ACQ_PRC,ACQ_DTE';
      1 : Index := ' Order By HOSPI,ASSET_KBN,ACCT_CD,ACQ_DTE,MGTNO,SEQNO';
      2 : Index := ' Order By HOSPI,ASSET_KBN,ACCT_CD,MODEL_NM,ASSET_OPER_DEPT,MGTNO,SEQNO';
      3 : Index := ' Order By HOSPI,ASSET_KBN,ACCT_CD,ASSET_OPER_DEPT,MGTNO,SEQNO';
      //4 :  Index := ' Order By HOSPI,ASSET_KBN,ACCT_CD,ASSET_USE_DEPT,MGTNO,SEQNO';
   end;

   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('    SELECT                             ');
      Sql.Add('           isnull(B.ASSET_KBN,'''')                ASSET_KBN,                                ');
      Sql.Add('           B.HOSPI                                 HOSPI,                                    ');
      Sql.Add('           A.MGTNO                                 MGTNO,                                    ');
      Sql.Add('           COUNT(A.SEQNO)                          SEQNO,                                    ');
      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE ELSE '' '' END)   ACQ_DTE,                 ');
      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN SUBSTRING(A.ACQ_DTE,1,4) ELSE  '' '' END) ADTE,      ');
      Sql.Add('           SUM(A.ACQ_PRC)                          ACQ_PRC,                                  ');
      Sql.Add('           MAX(B.ENDUYR)                           ENDUYR,                                   ');
      Sql.Add('           MAX(A.REMAIN_MM)                        REMAIN_MM,                                '); //2004-08-23
      Sql.Add('           B.ACCT_CD                               ACCT_CD,                                  ');
      Sql.Add('           MAX(B.ASSET_OPER_DEPT)                  ASSET_OPER_DEPT,                          ');
      Sql.Add('           MAX(B.ASSET_USE_DEPT)                   ASSET_USE_DEPT,                           ');
      Sql.Add('           MAX(B.ASSET_FRCT_CD)                    ASSET_FRCT_CD,                            ');
      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM     ELSE '' '' END)   MODEL_NM,           ');
      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.SZ           ELSE '' '' END)         SZ,           ');
      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.ASSET_ACQ_CD ELSE '' '' END)   ASSET_ACQ_CD        ');
      Sql.Add('       FROM GCFXASDT A, GCFXASTT B                                                           ');
      Sql.Add('       WHERE                                                                                 ');
      Sql.Add('           A.MGTNO     = B.MGTNO                                                             ');
      if DBLCBox101.KeyValue <> Null then
         Sql.Add('       AND B.HOSPI     = ''' + VarTostr(DBLCBox101.KeyValue) + '''   ');
      if sAcctcd <> '' then
         Sql.Add('       AND B.ACCT_CD   = rtrim(''' + sAcctcd + ''')                  ');
      if sOpdept <> '' then
         Sql.Add('       AND B.ASSET_OPER_DEPT  = rtrim(''' + sOpdept + ''')           ');
      Sql.Add('       AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''))');
      Sql.Add('       AND A.DEAL_DTE IS NULL 	  			                                  ');
      // 취득일자
      Sql.Add(' AND A.ACQ_DTE BETWEEN ''' + sAcqdte1 + ''' AND ''' + sAcqdte2 + '''      ');
      Sql.Add(' And A.ACQ_PRC BETWEEN ' + VarToStr(sAcqPrc1) + ' AND ' + VarToStr(sAcqPrc2) + ' ');
      Sql.Add(' GROUP BY B.HOSPI, B.ASSET_KBN,  B.ACCT_CD , A.MGTNO              ');
      Sql.Add(' ' + Index + '');

      SQLWriter(CDSet1);

      Open;
   end;
   CDset1.Active := True;
   Screen.Cursor := crDefault;
   CDSToExcel(CDSet1);

   //   Pc_AddTitle(CDSet1);
   //   Pc_PutData(CDSet1);
   //   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
   //      ShellExecute(handle, PChar('OPEN'), PChar('주요고정자산목록' + '.xls'), '', '', SW_SHOW);
}
   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('    SELECT                             ');
      Sql.Add('           B.ASSET_KBN                             ASSET_KBN,                                ');
      Sql.Add('           B.HOSPI                                 HOSPI,                                    ');
      Sql.Add('           A.MGTNO + (CASE WHEN A.CAPITALNO > 0 THEN ''-''+ CONVERT(VARCHAR,A.CAPITALNO) ELSE ''  '' END)    MGTNO,                                    ');
      Sql.Add('           B.MED_ACCOUNT_YN                         MED_ACCOUNT_YN,                                    ');
      Sql.Add('           COUNT(A.SEQNO)                          SEQNO,                                    ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE ELSE '' '' END)   ACQ_DTE,                 ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN SUBSTRING(A.ACQ_DTE,1,4) ELSE  '' '' END) ADTE,      ');
      Sql.Add('           MAX(A.ACQ_DTE)                          ACQ_DTE,                 ');
      Sql.Add('           MAX(SUBSTRING(A.ACQ_DTE,1,4))           ADTE,      ');
      Sql.Add('           SUM(A.ACQ_PRC)                          ACQ_PRC,                                  ');
      Sql.Add('           MAX(B.ENDUYR)                           ENDUYR,                                   ');
      Sql.Add('           MAX(A.REMAIN_MM)                        REMAIN_MM,                                '); //2004-08-23
      Sql.Add('           B.ACCT_CD                               ACCT_CD,                                  ');
      Sql.Add('           MAX(B.ASSET_OPER_DEPT)                  ASSET_OPER_DEPT,                          ');
      Sql.Add('           MAX(B.ASSET_USE_DEPT)                   ASSET_USE_DEPT,                           ');
      Sql.Add('           MAX(B.ASSET_FRCT_CD)                    ASSET_FRCT_CD,                            ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM     ELSE '' '' END)   MODEL_NM,           ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.SZ           ELSE '' '' END)         SZ,           ');
      //      Sql.Add('           MAX(CASE A.SEQNO WHEN 1 THEN A.ASSET_ACQ_CD ELSE '' '' END)   ASSET_ACQ_CD        ');

      Sql.Add('           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.MODEL_NM     ELSE '' '' END)   MODEL_NM,           ');
      Sql.Add('           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.SZ           ELSE '' '' END)         SZ,           ');
      Sql.Add('           MAX(CASE WHEN A.SEQNO = 1 OR A.CAPITALNO > 0 THEN A.ASSET_ACQ_CD ELSE '' '' END)   ASSET_ACQ_CD,        ');
      Sql.Add('           SUM(CASE ' + QuotedStr(FormatDateTime('MM', DateTimePicker2.Date)) + ' WHEN ''01'' THEN C.DPRC01       ');
      Sql.Add('                         WHEN ''02'' THEN C.DPRC01+C.DPRC02       ');
      Sql.Add('                         WHEN ''03'' THEN C.DPRC01+C.DPRC02+C.DPRC03       ');
      Sql.Add('                         WHEN ''04'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04       ');
      Sql.Add('                         WHEN ''05'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05       ');
      Sql.Add('                         WHEN ''06'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06       ');
      Sql.Add('                         WHEN ''07'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07       ');
      Sql.Add('                         WHEN ''08'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08       ');
      Sql.Add('                         WHEN ''09'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09       ');
      Sql.Add('                         WHEN ''10'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10       ');
      Sql.Add('                         WHEN ''11'' THEN C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11       ');
      Sql.Add('                                   ELSE C.DPRC01+C.DPRC02+C.DPRC03+C.DPRC04+C.DPRC05+C.DPRC06+C.DPRC07+C.DPRC08+C.DPRC09+C.DPRC10+C.DPRC11+C.DPRC12 END) DPRC,       ');
      Sql.Add('            SUM(C.PRE_DPRC_SUM) PRE_DPRC_SUM       ');
      Sql.Add('       FROM GCFXASDT A, GCFXASTT B, GCFADYDT C                                                           ');
      Sql.Add('       WHERE A.MGTNO = B.MGTNO                                                                                 ');
      Sql.Add('         AND A.MGTNO *= C.MGTNO                                                             ');
      Sql.Add('         AND A.SEQNO *= C.SEQNO                                                           ');
      Sql.Add('         AND C.FIS_YR = ' + QuotedStr(FormatDateTime('yyyy', DateTimePicker2.Date)) + '    ');

      if DBLCBox101.KeyValue <> Null then
         Sql.Add('       AND B.HOSPI     = ''' + VarTostr(DBLCBox101.KeyValue) + '''   ');
      if sAcctcd <> '' then
         Sql.Add('       AND B.ACCT_CD   = rtrim(''' + sAcctcd + ''')                  ');
      if sOpdept <> '' then
         Sql.Add('       AND B.ASSET_OPER_DEPT  = rtrim(''' + sOpdept + ''')           ');

      if cbxCapitalYN.Checked then
         sql.Add('    AND A.CAPITALYN = ''1''     ');

      // 자금종류.
      if not SameText(Trim(Self.ed_capital.Text), EmptyStr) then
      begin
         sql.Add('    AND A.ASSET_ACQ_CD = ' + QuotedStr(Self.ed_capital.Text) + '     ');
      end;

      // 의료발전회계 자료 구분.
      case Self.cbx_medaccount.ItemIndex of
         1 : sql.Add('    AND B.MED_ACCOUNT_YN = ''Y''     ');
         2 : sql.Add('    AND B.MED_ACCOUNT_YN = ''N''     ');
      end;

      Sql.Add('       AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''))');
      Sql.Add('       AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + FormatDateTime('yyyyMMdd', DateTimePicker2.Date) + ''')                           ');
      // 취득일자
      Sql.Add(' AND A.ACQ_DTE BETWEEN ''' + sAcqdte1 + ''' AND ''' + sAcqdte2 + '''      ');
      Sql.Add(' GROUP BY B.HOSPI, B.ASSET_KBN,  B.ACCT_CD , A.MGTNO, A.CAPITALNO,B.MED_ACCOUNT_YN                 ');
      case rg1.ItemIndex of
         0 :
            begin
               //계정(계) + 취득금액 + 취득일자
               Sql.Add(' ORDER BY  HOSPI,  ASSET_KBN,  ACCT_CD,  ACQ_PRC,  ACQ_DTE, A.CAPITALNO ');
            end;
         1 :
            begin
               // 계정(계) + 년도(계) + 취득일자
               Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  ACQ_DTE,  MGTNO, SEQNO, A.CAPITALNO ');
            end;

         2 :
            begin
               // 계정(계) + 물품명 + 운영부서 + 관리번호
               Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  MODEL_NM,  ASSET_OPER_DEPT,   MGTNO,  SEQNO, A.CAPITALNO ');
            end;
         3 :
            begin
               // 계정(계) + 부서(계) + 사용부서 + 관리번호
               Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  ASSET_OPER_DEPT,  MGTNO,  SEQNO, A.CAPITALNO ');
            end;
         {4 : begin
                // 계정(계) + 사용부서 + 관리번호
                Sql.Add(' ORDER BY   HOSPI,  ASSET_KBN,  ACCT_CD,  ASSET_OPER_DEPT,  MGTNO,  SEQNO, A.CAPITALNO');
             end;}
      end;

      SQLWriter(CDSet1);

      Open;
   end;
   CDSet1.Filtered := False;
   if (Length(ed_f.Text) > 0) and (Length(ed_t.Text) > 0) then
   begin
      CDSet1.Filtered := True;
      CDSet1.Filter := ' ACQ_PRC BETWEEN ' + VarToStr(sAcqPrc1) + ' AND ' + VarToStr(sAcqPrc2) + '';
   end;
   //  CDSet1.Active := True;
   //  CDSet1.EnableControls;

   Screen.Cursor := crDefault;
   CDSToExcel(CDSet1);
   if CDSet1.RecordCount < 1 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      Exit;
   end;
end;

procedure TGC7160S.CDSet12CalcFields(DataSet : TDataSet);
begin
   if CDSet1.FieldByName('ASSET_KBN').AsString = '1' then
      CDset1.FieldByName('ca_ASSET_KBN').AsString := '자체'
   else
      CDset1.FieldByName('ca_ASSET_KBN').AsString := '국유';
end;

procedure TGC7160S.DBLCBox101KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (key = vk_Back) or (key = vk_Delete) then
   begin
      DBLCbox101.KeyValue := '';
   end;
end;

procedure TGC7160S.CDSet1CalcFields(DataSet : TDataSet);
begin

   if CDSet1.FieldByName('ASSET_KBN').AsString = '' then
      CDset1.FieldByName('ca_ASSET_KBN').AsString := '자체'
   else
      CDset1.FieldByName('ca_ASSET_KBN').AsString := '국유';

  //2017.05.10 호진썜요청  -start
  //감가상각누계액
  CDSet1.FieldByName('ca_DPRC_SUM').Value :=
                                             CDset1.FieldByName('PRE_DPRC_SUM').AsFloat + CDset1.FieldByName('DPRC').AsFloat  ;
  //잔존가액
  CDSet1.FieldByName('ca_REMAIN_NM').Value :=
                                             CDset1.FieldByName('ACQ_PRC').AsFloat  -
                                            (CDset1.FieldByName('PRE_DPRC_SUM').AsFloat + CDset1.FieldByName('DPRC').AsFloat ) ;

   //2017.05.10 호진썜요청  -end

end;

procedure TGC7160S.ed_deptExit(Sender : TObject);
begin
   Ed_dept.Text := UpperCase(Ed_dept.Text);
   DBLCBoxCU.KeyValue := Ed_dept.Text;
end;

procedure TGC7160S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(self.dtp_F, self.dtp_T);

   med_mdte_f.Text := DateToStr(dtp_f.Date);
   med_mdte_t.Text := DateToStr(dtp_t.Date);
end;

procedure TGC7160S.DBLCBoxCapitalClick(Sender : TObject);
begin
   Self.ed_capital.Text := DBLCBoxCapital.KeyValue;
end;

end.

