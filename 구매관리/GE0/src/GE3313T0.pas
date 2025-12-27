{==============================================================================
   화일이름 : GE3313T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매 외자관리 외자계약대장 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3313T0;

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
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   Spin,
   ADODB;

type
   TGE3313S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbtPrint: TBitBtn;
      bbtPreview: TBitBtn;
      Label1: TLabel;
      Label11: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      ED04: TEdit;
      SE03: TSpinEdit;
      ST01: TStaticText;
      CDSet1: TADOQuery;
      CDS_Sum: TADOQuery;
      CDS_Rcd: TADOQuery;
      CDS_S: TADOQuery;
      CDS_S2: TADOQuery;
      ST02: TEdit;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbtPreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      sum_52: Double;
      sum_53: Double;

      IMSI_A: Currency;
      IMSI_B: Currency;
      LAST_MONY: Currency;
      { Public declarations }
   end;

var
   GE3313S0: TGE3313S0;

implementation

uses GE3313B0,
   GeFunc,
   DBT0,
   GegValue;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3313S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3313S0 := nil;
end;

procedure TGE3313S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE3313S0 := nil;
end;

procedure TGE3313S0.bbtPreviewClick(Sender: TObject);
var
   i, j: Integer;
   sum: double;
begin
   //------------------------계약 관련 자료 MOVE -------------------------//
   // 계약번호을 읽어온다.
   CDSet1.Active := False;
   with CDSet1.SQL do
      begin
         Clear;
         ADD('Select A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,                       ');
         ADD('        A.REQ_DEPT_CD           REQ_DEPT_CD,                                        ');
         ADD('        A.CNSLT_NO              CNSLT_NO,                                           ');
         ADD('        A.CONT_DTE              CONT_DTE,                                           ');
         ADD('        A.VENDOR_CD             VENDOR_CD,                                          ');
         ADD('        A.CONT_WAY_CD           CONT_WAY_CD,                                        ');
         ADD('        A.CONT_SDTE             CONT_SDTE,                                          ');
         ADD('        A.CONT_EDTE             CONT_EDTE,                                          ');
         ADD('        A.CUR_UNT               CUR_UNT,                                            ');
         ADD('        A.CONT_MONY             CONT_MONY,                                          ');
         ADD('        A.MTR_CNT               MTR_CNT,                                            ');
         ADD('        A.EXP_NM                EXP_NM,                                             ');
         ADD('        A.OCC_CD                OCC_CD,                                             ');
         ADD('        A.SEND_END_CD           SEND_END_CD,                                        ');
         ADD('        A.CONT_CLS 		CONT_CLS,                                           ');
         ADD('        A.CHRG                  CHRG,                                               ');
         ADD('        A.ID                    ID,                                                 ');
         ADD('        A.USER_DATE             USER_DATE,                                          ');
         ADD('        B.LINE_NO               LINE_NO,                                            ');
         ADD('        B.CNSLT_GRP_CD          CNSLT_GRP_CD,                                       ');
         ADD('        B.ASSET_CLS             ASSET_CLS,                                          ');
         ADD('        B.MTR_CD		MTR_CD,                                             ');
         ADD('        B.MTR_SUBCD             MTR_SUBCD,                                          ');
         ADD('        B.CASE_UNT              CASE_UNT,                                           ');
         ADD('        B.CONV_QTY              CONV_QTY,                                           ');
         ADD('        B.ACCT_CD               ACCT_CD,                                            ');
         ADD('        B.REQ_QTY               REQ_QTY,                                            ');
         ADD('        B.CONT_POINT_QTY        QTY,                                                ');
         ADD('        B.PRC 		        PRC,                                                ');
         ADD('        B.MONY		        MONY,                                               ');
         ADD('        B.MAKER_CD	        MAKER_CD,                                           ');
         ADD('        B.PUTIN_SUM_QTY         PUTIN_SUM_QTY,                                      ');
         ADD('        B.LST_PUTIN_DTE         LST_PUTIN_DTE,                                      ');
         ADD('        B.PUTIN_END_YN          PUTIN_END_YN,                                       ');
         ADD('        B.ACPTNO                ACPTNO,                                             ');
         ADD('        C.MTR_NM_KOR            MTR_NM_KOR,                                         ');
         ADD('        C.SZ                    SZ,                                                 ');
         ADD('        C.UNT                   UNT,                                                ');
         ADD('        D.VENDOR_NM 		VENDOR_NM,                                          ');
         ADD('        D.PRESI                 PRESI,                                              ');
         ADD('        D.ADDR                  ADDR,                                               ');
         ADD('        D.PHONE1                PHONE1,                                             ');
         ADD('        E.MAKER_NM		MAKER_NM,                                           ');
         ADD('        F.DEPT_NM               DEPT_NM,                                            ');
         ADD('        G.CODNAME               CODNAME                                             ');
         ADD('from   GECDCMNT A, GECDDETT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G   ');
         ADD('Where  A.CONT_SEND_CD     = B.CONT_SEND_CD                                                  ');
         ADD('And    A.DEPT_CD          = B.DEPT_CD                                                       ');
         ADD('And    A.YR               = B.YR                                                            ');
         ADD('And    A.SEQ              = B.SEQ                                                           ');
         ADD('And    B.ASSET_CLS        = C.ASSET_CLS                                                     ');
         ADD('And    B.MTR_CD           = C.MTR_CD                                                        ');
         ADD('And    B.MTR_SUBCD        = C.MTR_SUBCD                                                     ');
         ADD('And    A.VENDOR_CD        = D.VENDOR_CD                                                     ');
         ADD('and    C.BUY_REQ_YN       = ''Y''                                                             ');
         ADD('And    B.MAKER_CD         *= E.MAKER_CD                                                   ');
         ADD('And    A.REQ_DEPT_CD      *= F.DEPT_CD                                                    ');
         ADD('And    G.CODEGUBN         = ''156''                                                           ');
         ADD('And    A.CONT_WAY_CD      = G.CCD                                                           ');
         ADD('And    A.CONT_SEND_CD     = :I_CONT_SEND_CD                                           ');
         ADD('And    A.DEPT_CD          = :I_DEPT_CD                                                ');
         ADD('And    A.YR               = :I_YR                                                     ');
         ADD('And    A.SEQ              = convert(integer, :I_SEQ)                                                     ');
         ADD('Order  by B.LINE_NO                                                                         ');
         CDSet1.Parameters.ParamByName('I_CONT_SEND_CD').Value := ST01.Caption;
         CDSet1.Parameters.ParamByName('I_DEPT_CD').Value := ST02.Text;
         CDSet1.Parameters.ParamByName('I_YR').Value := SE03.Text;
         CDSet1.Parameters.ParamByName('I_SEQ').Value := ED04.Text;
      end;
   CDSet1.Active := True;

   if CDSet1.RecordCount = 0 then
      begin
         ShowMessage('계약번호가 없습니다, 확인 후 다시하세요!!');
         ED04.SetFocus;
         Exit;
      end;

   GE3313R0 := TGE3313R0.Create(Application);
   //------------------------- Area Clear -----------------------//
   GE3313R0.QRL_01.Caption := '';
   GE3313R0.QRL_11.Caption := '';
   GE3313R0.QRL_12.Caption := '';
   GE3313R0.QRL_22.Caption := '';
   GE3313R0.QRL_23.Caption := '';
   GE3313R0.QRL_24.Caption := '';
   GE3313R0.QRL_29.Caption := '';
   GE3313R0.QRL_K1.Caption := '';
   GE3313R0.QRL_K2.Caption := '';
   GE3313R0.QRL_K3.Caption := '';
   GE3313R0.QRL_K4.Caption := '';
   GE3313R0.QRL_K5.Caption := '';
   GE3313R0.QRL_16.Caption := '';
   GE3313R0.QRL_17.Caption := '';
   GE3313R0.QRL_18.Caption := '';
   GE3313R0.QRL_19.Caption := '';
   GE3313R0.QRL_21.Caption := '';
   GE3313R0.QRL_25.Caption := '';
   GE3313R0.QRL_26.Caption := '';
   GE3313R0.QRL_27.Caption := '';
   GE3313R0.QRL_28.Caption := '';
   GE3313R0.QRL_31.Caption := '';
   GE3313R0.QRL_35.Caption := '';
   GE3313R0.QRL_38.Caption := '';
   GE3313R0.QRL_53.Caption := '';
   GE3313R0.QRL_52.Caption := '';
   GE3313R0.QRL_68.Caption := '';
   GE3313R0.QRL_69.Caption := '';
   GE3313R0.QRL_78.Caption := '';
   GE3313R0.QRL_79.Caption := '';
   GE3313R0.QRL_88.Caption := '';
   GE3313R0.QRL_89.Caption := '';
   GE3313R0.QRL_62.Caption := '';
   GE3313R0.QRL_63.Caption := '';
   GE3313R0.QRL_72.Caption := '';
   GE3313R0.QRL_73.Caption := '';
   GE3313R0.QRL_82.Caption := '';
   GE3313R0.QRL_83.Caption := '';
   GE3313R0.QRL_92.Caption := '';
   GE3313R0.QRL_93.Caption := '';
   GE3313R0.QRL_55.Caption := '';
   GE3313R0.QRL_56.Caption := '';
   GE3313R0.QRL_65.Caption := '';
   GE3313R0.QRL_66.Caption := '';
   GE3313R0.QRL_75.Caption := '';
   GE3313R0.QRL_76.Caption := '';
   GE3313R0.QRL_85.Caption := '';
   GE3313R0.QRL_86.Caption := '';
   GE3313R0.QRL_95.Caption := '';
   GE3313R0.QRL_96.Caption := '';
   GE3313R0.QRL_A5.Caption := '';
   GE3313R0.QRL_A6.Caption := '';
   GE3313R0.QRL_B5.Caption := '';
   GE3313R0.QRL_B6.Caption := '';
   GE3313R0.QRL_58.Caption := '';
   GE3313R0.QRL_59.Caption := '';
   GE3313R0.QRL_98.Caption := '';
   GE3313R0.QRL_99.Caption := '';
   GE3313R0.QRL_A8.Caption := '';
   GE3313R0.QRL_A9.Caption := '';
   GE3313R0.QRL_B8.Caption := '';
   GE3313R0.QRL_B9.Caption := '';
   GE3313R0.QRL_C8.Caption := '';
   GE3313R0.QRL_C9.Caption := '';
   GE3313R0.QRL_D8.Caption := '';
   GE3313R0.QRL_D9.Caption := '';
   GE3313R0.QRL_E8.Caption := '';
   GE3313R0.QRL_E9.Caption := '';
   GE3313R0.QRL_F8.Caption := '';
   GE3313R0.QRL_F9.Caption := '';
   GE3313R0.QRL_G8.Caption := '';
   GE3313R0.QRL_G9.Caption := '';
   GE3313R0.QRL_H8.Caption := '';
   GE3313R0.QRL_H9.Caption := '';
   GE3313R0.QRL_I8.Caption := '';
   GE3313R0.QRL_I9.Caption := '';
   GE3313R0.QRL_J8.Caption := '';
   GE3313R0.QRL_J9.Caption := '';
   //------------------------- Area Clear Complete-----------------------//

   GE3313R0.QRL_01.Caption := ST01.Caption + '-' + ST02.Text + '-'
      + SE03.Text + '-' + ED04.Text;              // 계약번호
   GE3313R0.QRL_11.Caption := CDSet1.FieldByName('ACCT_CD').AsString; // 계정과목
   GE3313R0.QRL_12.Caption := CDSet1.FieldByName('EXP_NM').AsString; // 계약건명
   GE3313R0.QRL_21.Caption := CDSet1.FieldByName('VENDOR_NM').AsString; // 계약자(계약된 계약업체)
   GE3313R0.QRL_22.Caption := FormatFloat('#,##0', CDSet1.FieldByName('CONT_MONY').AsFloat); // 계약금액
   GE3313R0.QRL_23.Caption := CDSet1.FieldByName('CONT_DTE').AsString; // 계약일자
   GE3313R0.QRL_24.Caption := CDSet1.FieldByName('CONT_EDTE').AsString; // 납품기한
   GE3313R0.QRL_29.Caption := CDSet1.FieldByName('MAKER_CD').AsString; // 제조회사 명
   //--------------------------- 대체 계정 MOVE ------------------------//
   CDS_Sum.Active := False;
   with CDS_Sum.SQL do
      begin
         Clear;
         ADD(' select sum(B.OG_MONY) OG_MONY,         ');
         ADD('        C.ETC          DAECHE_REM_CD    ');
         ADD('   from                                          ');
         ADD('        GEOGDCMT A, GEOGDDET B, CCCODEST C       ');
         ADD('  where                                          ');
         ADD('        A.SLP_CLS   = B.SLP_CLS                  ');
         ADD('    AND A.DEPT_CD   = B.DEPT_CD                  ');
         ADD('    AND A.YR        = B.YR                       ');
         ADD('    AND A.SEQ       = B.SEQ                      ');
         ADD('    AND B.REM_CD    = C.CCD                      ');
         ADD('    AND C.CODEGUBN  = ''169''                      ');
         ADD('    AND B.REM_CD   <> ''12''                       ');
         ADD('    AND A.CONT_NO   = :I_CONT_NO           ');
         ADD('  Group by C.ETC                                 ');
      end;
   CDS_Sum.Parameters.ParamByName('I_CONT_NO').Value := ST01.Caption
      + ConCatDept(ST02.Text)
      + SE03.Text
      + ED04.Text;
   CDS_Sum.Active := True;

   sum := 0;
   CDS_Sum.First;
   while not CDS_Sum.Eof do
      begin
         j := StrToInt(CDS_Sum.FieldByName('DAECHE_REM_CD').AsString); // 대체코드

         case j of
            81:
               begin                              // LC개설제비_________적요코드(81)
                  sum := sum + CDS_Sum.FieldByName('OG_MONY').AsFloat;
                  GE3313R0.QRL_K1.Caption := FormatFloat('#,##0', CDS_Sum.FieldByName('OG_MONY').AsFloat);
               end;
            82:
               begin                              // 수입물품대_________적요코드(82)
                  sum := sum + CDS_Sum.FieldByName('OG_MONY').AsFloat;
                  GE3313R0.QRL_K2.Caption := FormatFloat('#,##0', CDS_Sum.FieldByName('OG_MONY').AsFloat);
               end;
            83:
               begin                              // 항공운임___________적요코드(83)
                  sum := sum + CDS_Sum.FieldByName('OG_MONY').AsFloat;
                  GE3313R0.QRL_K3.Caption := FormatFloat('#,##0', CDS_Sum.FieldByName('OG_MONY').AsFloat);
               end;
            84:
               begin                              // 통관세및제비_______적요코드(84)
                  sum := sum + CDS_Sum.FieldByName('OG_MONY').AsFloat;
                  GE3313R0.QRL_K4.Caption := FormatFloat('#,##0', CDS_Sum.FieldByName('OG_MONY').AsFloat);
               end;
         end;
         CDS_Sum.Next;
      end;                                        // while end
   CDS_Sum.Active := False;

   GE3313R0.QRL_K5.Caption := FormatFloat('#,##0', sum); // 총 지출금액
   //--------------------------- 일반 계정 MOVE -----------------------//
   GE3313R0.QRL_16.Caption := '';                 // 수입대행자 (지출결의서의 LC개설료의 비고)
   GE3313R0.QRL_17.Caption := '';                 // LC개설은행 (지출결의서의 수입물품대 비고)
   GE3313R0.QRL_18.Caption := '';                 // 사용부서
   GE3313R0.QRL_19.Caption := '';                 // 일련번호
   GE3313R0.QRL_26.Caption := '';                 // 세관명
   GE3313R0.QRL_38.Caption := '';                 // 관세감면여부
   GE3313R0.QRL_53.Caption := '';                 // LC지출금(1)
   GE3313R0.QRL_52.Caption := '';                 // LC지출금(2)
   GE3313R0.QRL_68.Caption := '';                 // 잔금환입(1)
   GE3313R0.QRL_69.Caption := '';                 // 잔금환입(2)
   GE3313R0.QRL_78.Caption := '';                 // 전도금부족(1)
   GE3313R0.QRL_79.Caption := '';                 // 전도금부족(2)
   GE3313R0.QRL_88.Caption := '';                 // 통관지출총액(1)
   GE3313R0.QRL_89.Caption := '';                 // 통관지출총액(2)

   //---------------------- 전도금 정산보고서(1) MOVE --------------------//
   CDS_S2.Active := False;
   with CDS_S2.SQL do
      begin
         Clear;
         ADD(' select 	 A.SLP_CLS  A_SLP_CLS,              ');
         ADD('		A.DEPT_CD               A_DEPT_CD,           ');
         ADD('		A.YR                    A_YR,                ');
         ADD('	  A.SEQ                   A_SEQ,               ');
         ADD('		A.CONT_NO               A_CONT_NO,           ');
         ADD('		A.BMONY_SLPNO           A_BMONY_SLPNO,       ');
         ADD('		A.BMONY_SLI_DTE         A_BMONY_SLI_DTE,     ');
         ADD('		A.MAK_DTE               A_MAK_DTE,           ');
         ADD('	  A.OG_MONY               A_OG_MONY,           ');
         ADD('	  A.AMOUNT                A_AMOUNT,            ');
         ADD('		A.EXP_NM                A_EXP_NM,            ');
         ADD('		A.CTNT                  A_CTNT,              ');
         ADD('		A.ACCT_CD               A_ACCT_CD,           ');
         ADD('		A.US_VEN_CD             A_US_VEN_CD,         ');
         ADD('	  A.US_VEN_EXP            A_US_VEN_EXP,        ');
         ADD('	  A.US_VEN_NM             A_US_VEN_NM,         ');
         ADD('		A.LC_DTE                A_LC_DTE,            ');
         ADD('		A.LC_NO                 A_LC_NO,             ');
         ADD('		A.BL_NO                 A_BL_NO,             ');
         ADD('		A.SLP_CLS_CD            A_SLP_CLS_CD,        ');
         ADD('		A.PUTIN_DTE             A_PUTIN_DTE,         ');
         ADD('	  A.DELAY_DAYS            A_DELAY_DAYS,        ');
         ADD('	  A.DELAY_MONY            A_DELAY_MONY,        ');
         ADD('	  A.SLP_SEQ_NO            A_SLP_SEQ_NO,        ');
         ADD('	  A.SLP_BMONY_CD          A_SLP_BMONY_CD,      ');
         ADD('		A.USER_DATE             A_USER_DATE,         ');
         ADD('		A.ID                    A_ID,                ');
         ADD('	  B.REM_CD                B_REM_CD,            ');
         ADD('	  B.OG_MONY               B_OG_MONY,           ');
         ADD('	  B.REM                   B_REM                ');
         ADD('   from                                        ');
         ADD('	GEOGDCMT A, GEOGDDET B                 ');
         ADD('  where                                        ');
         ADD('        A.CONT_NO      = :I_CONT_NO      ');
         ADD('    and A.SLP_CLS_CD   = :I_SLP_CLS_CD   ');
         ADD('    and A.SLP_SEQ_NO   = convert(integer, :I_SLP_SEQ_NO)   ');
         ADD('    and A.SLP_CLS      = B.SLP_CLS             ');
         ADD('    and A.DEPT_CD      = B.DEPT_CD             ');
         ADD('    and A.YR           = B.YR                  ');
         ADD('    and A.SEQ          = B.SEQ                 ');
      end;

   with CDS_S2.Parameters do
      begin
         ParamByName('I_CONT_NO').Value := ST01.Caption
            + ConCatDept(ST02.Text)
            + SE03.Text
            + ED04.Text;
         ParamByName('I_SLP_CLS_CD').Value := '3';
         ParamByName('I_SLP_SEQ_NO').Value := '1';
      end;
   CDS_S2.Active := True;

   GE3313R0.QRL_31.Caption := CDS_S2.FieldByName('A_LC_NO').AsString; // LC 번호
   GE3313R0.QRL_35.Caption := CDS_S2.FieldByName('A_BL_NO').AsString; // BL 번호

   IMSI_A := 0;
   IMSI_B := 0;
   LAST_MONY := 0;

   IMSI_A := CDS_S2.FieldByName('A_AMOUNT').AsFloat;
   IMSI_B := CDS_S2.FieldByName('A_OG_MONY').AsFloat;

   if IMSI_A > IMSI_B then                        // 전도액 > 정산액
      begin                                       // 잔금 환입
         LAST_MONY := IMSI_A - IMSI_B;            // 전도액 - 정산액 = 잔금환입
         GE3313R0.QRL_68.Caption := Format('%m', [LAST_MONY]); // 잔금환입
         GE3313R0.QRL_78.Caption := '\' + '0';
      end
   else
      begin
         LAST_MONY := IMSI_B - IMSI_A;
         GE3313R0.QRL_68.Caption := '\' + '0';
         GE3313R0.QRL_78.Caption := Format('%m', [LAST_MONY]); // 잔금부족
      end;
   //---------------------- 전도금 정산보고서(2) MOVE --------------------//
   CDS_S2.Active := False;
   with CDS_S2.Parameters do
      begin
         ParamByName('I_CONT_NO').Value := ST01.Caption
            + ConCatDept(ST02.Text)
            + SE03.Text
            + ED04.Text;
         ParamByName('I_SLP_CLS_CD').Value := '3';
         ParamByName('I_SLP_SEQ_NO').Value := '2';
      end;
   CDS_S2.Active := True;

   IMSI_A := 0;
   IMSI_B := 0;
   LAST_MONY := 0;

   IMSI_A := CDS_S2.FieldByName('A_AMOUNT').AsFloat;
   IMSI_B := CDS_S2.FieldByName('A_OG_MONY').AsFloat;

   if IMSI_A > IMSI_B then                        // 전도액 > 정산액
      begin                                       // 잔금 환입
         LAST_MONY := IMSI_A - IMSI_B;            // 전도액 - 정산액 = 잔금환입
         GE3313R0.QRL_69.Caption := Format('%m', [LAST_MONY]); // 잔금환입
         GE3313R0.QRL_79.Caption := '\' + '0';
      end
   else
      begin
         LAST_MONY := IMSI_B - IMSI_A;
         GE3313R0.QRL_69.Caption := '\' + '0';
         GE3313R0.QRL_79.Caption := Format('%m', [LAST_MONY]); // 잔금부족
      end;
   //------------------------ 대체결의서 MOVE -------------------------//
   CDS_S.Active := False;
   with CDS_S.SQL do
      begin
         Clear;
         ADD(' select LC_NO,                   ');
         ADD('        BL_NO,                   ');
         ADD('        PUTIN_DTE,               ');
         ADD('        DELAY_DAYS,              ');
         ADD('        DELAY_MONY               ');
         ADD('   from                                   ');
         ADD('        GEOGDCMT                          ');
         ADD('  where                                   ');
         ADD('        CONT_NO    = :I_CONT_NO     ');
         ADD('    and SLP_CLS_CD = :I_SLP_CLS_CD  ');
      end;
   with CDS_S.Parameters do
      begin
         ParamByName('I_CONT_NO').Value := ST01.Caption
            + ConCatDept(ST02.Text)
            + SE03.Text
            + ED04.Text;
         ParamByName('I_SLP_CLS_CD').Value := '5';
      end;
   CDS_S.Active := True;

   GE3313R0.QRL_25.Caption := CDS_S.FieldByName('PUTIN_DTE').AsString; // 실제납품일(검수입고일)
   GE3313R0.QRL_28.Caption := CDS_S.FieldByName('DELAY_DAYS').AsString; // 지체상금
   GE3313R0.QRL_27.Caption := FormatFloat('#,##0', CDS_S.FieldByName('DELAY_MONY').AsFloat); // 지체일
   CDS_S.Active := False;
   //--------------------------- 일반 계정 MOVE -----------------------//
   CDS_Rcd.Active := False;
   with CDS_Rcd.SQL do
      begin
         Clear;
         ADD('select  A.SLP_SEQ_NO   A_SLP_SEQ_NO,         ');
         ADD('        B.REM_CD       B_REM_CD,             ');
         ADD('        B.OG_MONY      B_OG_MONY,            ');
         ADD('        B.REM          B_REM                 ');
         ADD('from   GEOGDCMT A, GEOGDDET B           ');
         ADD('where  A.SLP_CLS   = B.SLP_CLS          ');
         ADD('AND    A.DEPT_CD   = B.DEPT_CD          ');
         ADD('AND    A.YR        = B.YR               ');
         ADD('AND    A.SEQ       = B.SEQ              ');
         ADD('AND    A.CONT_NO   = :I_CONT_NO   ');
      end;

   with CDS_Rcd.Parameters do
      begin
         ParamByName('I_CONT_NO').Value := ST01.Caption
            + ConCatDept(ST02.Text)
            + SE03.Text
            + ED04.Text;
      end;
   CDS_Rcd.Active := True;

   sum_52 := 0;                                   // L/C 지출금은 LC개설료 + 전신료 + 대행수수료 + 적하보험료
   sum_53 := 0;                                   // L/C 지출금은 LC개설료 + 전신료 + 대행수수료 + 적하보험료

   CDS_Rcd.First;
   while not CDS_Rcd.Eof do
      begin
         i := StrToInt(CDS_Rcd.FieldByName('B_REM_CD').AsString);

         // 적요코드를 i에 move한다.
         case i of
            1:
               begin                              // LC개설료(1)________적요코드(1)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then // 회차
                     begin
                        sum_52 := sum_52 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_62.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                        // 수입대행자는 지출결의서에 LC개설료 비고(회차가 1인 경우 만)
                        GE3313R0.QRL_16.Caption := CDS_Rcd.FieldByName('B_REM').AsString;
                     end
                  else
                     begin
                        sum_53 := sum_53 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_63.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                     end;
               end;
            2:
               begin                              // 전신료(1)__________적요코드(2)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     begin
                        sum_52 := sum_52 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_72.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                     end
                  else
                     begin
                        sum_53 := sum_53 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_73.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                     end;
               end;
            3:
               begin                              // 대행수수료(1)______적요코드(3)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     begin
                        sum_52 := sum_52 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_82.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                     end
                  else
                     begin
                        sum_53 := sum_53 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_83.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                     end;
               end;
            4:
               begin                              // 적하보험료(1)______적요코드(4)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     begin
                        sum_52 := sum_52 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_92.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                     end
                  else
                     begin
                        sum_53 := sum_52 + CDS_Rcd.FieldByName('B_OG_MONY').AsFloat;
                        GE3313R0.QRL_93.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                     end;
               end;
            5:
               begin                              // 항공운임(1)________적요코드(5)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_55.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_56.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            6:
               begin                              // 수입물품대(1)______적요코드(6)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     begin
                        GE3313R0.QRL_65.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
                        // LC개설은행 지출결의서에 LC개설은행 비고(회차가 1인 경우 만)
                        GE3313R0.QRL_17.Caption := CDS_Rcd.FieldByName('B_REM').AsString;
                     end
                  else
                     GE3313R0.QRL_66.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            7:
               begin                              // 환가료(1)__________적요코드(7)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_75.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_76.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            8:
               begin
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_85.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_86.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            9:
               begin                              // 관세감면추천료(1)__적요코드(9)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_95.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_96.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            10:
               begin                              // 수입요건확인료(1)__적요코드(10)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_A5.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_A6.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            11:
               begin                              // 생기원 검사비용(1)_적요코드(11)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_B5.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_B6.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            12:
               begin                              // 전도금(1)__________적요코드(12)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_58.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_59.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            13:
               begin                              // 관세및부가세(1)____적요코드(13)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_98.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_99.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            14:
               begin                              // 창고료(1)__________적요코드(14)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_A8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_A9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            15:
               begin                              // 창고보험료(1)______적요코드(15)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_B8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_B9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            16:
               begin                              // 관세사 수수료(1)___적요코드(16)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_C8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_C9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            17:
               begin                              // 해상운임(1)________적요코드(17)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_D8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_D9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            18:
               begin                              // 국내운송료(1)______적요코드(18)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_E8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_E9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            19:
               begin                              // 파출료(1)__________적요코드(19)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_F8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_F9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            20:
               begin                              // 지게차(1)__________적요코드(20)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_G8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_G9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            21:
               begin                              // 하역비(1)__________적요코드(21)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_H8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_H9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            22:
               begin                              // 출고상차료(1)______적요코드(22)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_I8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_I9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
            23:
               begin                              // 기타1(1)___________적요코드(23)
                  if CDS_Rcd.FieldByName('A_SLP_SEQ_NO').AsInteger = 1 then
                     GE3313R0.QRL_J8.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat)
                  else
                     GE3313R0.QRL_J9.Caption := FormatFloat('#,##0', CDS_Rcd.FieldByName('B_OG_MONY').AsFloat);
               end;
         end;

         CDS_Rcd.Next;
      end;                                        // while end
   CDS_Rcd.Active := False;

   GE3313R0.QRL_52.Caption := FormatFloat('#,##0', sum_52);
   GE3313R0.QRL_53.Caption := FormatFloat('#,##0', sum_53);

   //NAME을 이용한 지정(미리보기)을 질문 한 것 임.
   if (TBitBtn(Sender).Name = 'bbtPreview') then
      GE3313R0.QuickRep1.Preview
   else
      GE3313R0.QuickRep1.Print;

   GE3313R0.Close;
end;

procedure TGE3313S0.FormCreate(Sender: TObject);
begin
   ST02.Text := gsPU;
   SE03.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

end.
