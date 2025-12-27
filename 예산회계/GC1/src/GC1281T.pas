unit GC1281T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, Grids, DBGrids, StdCtrls, Buttons, ComCtrls, ExtCtrls, myDialogs,
  Menus, Mask, NumEdit, DBSumLst, Math, ConvUtils;

type
  TGC1281S = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    CheckBox2: TCheckBox;
    BitBtnSel: TBitBtn;
    bbtnDateSelector: TBitBtn;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    BitBtnPri: TBitBtn;
    BitBtnEnd: TBitBtn;
    bbt_Excel: TBitBtn;
    Label2: TLabel;
    CDSet1: TADOQuery;
    CDSet1YN: TStringField;
    CDSet1VENDOR_NM: TStringField;
    CDSet1ACCT_CD: TStringField;
    CDSet1ACCT_NM: TStringField;
    CDSet1CONT_DESC: TStringField;
    CDSet1D_MONY: TBCDField;
    CDSet1C_MONY: TBCDField;
    CDSet1DELAY_MONY: TBCDField;
    CDSet1FEE: TBCDField;
    CDSet1FEE_MONY: TBCDField;
    CDSet1SHEET_NO: TStringField;
    CDSet1DET_REQ_NO: TStringField;
    CDSet1CHK_DTE: TStringField;
    CDSet1FIS_DTE: TStringField;
    CDSet1ORDER_DTE: TStringField;
    CDSet1SUB_DOC_NO: TStringField;
    CDSet1TITLE: TStringField;
    CDSet1FLAG: TStringField;
    CDSet1ROWNO: TIntegerField;
    DS1: TDataSource;
    CDSet1VENDOR: TStringField;
    CDSet1COMMISSION: TFloatField;
    Label10: TLabel;
    StaticText6: TStaticText;
    edt_Cont_R: TNumEdit;
    StaticText7: TStaticText;
    edt_Cont_N: TNumEdit;
    sbt_Fee: TSpeedButton;
    procedure BitBtnSelClick(Sender: TObject);
    procedure sbt_FeeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtnEndClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure bbtnDateSelectorClick(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
  private
    { Private declarations }
      fMony: Double;
      fPay: Double;
      fFee: Double;
      fPay1: Double;
      fDelayMony: Double;

      procedure SumMony;
      procedure SetPayMony;
  public
    { Public declarations }
  end;

var
  GC1281S: TGC1281S;

const
   CONT_DESC_R = 0.38;                            { 납품지시 -> 단가계약}
   CONT_DESC_N = 0.6;                             { 수의 -> 일반계약}

   EXP_AMOUNT1 = 100000000;                       {1억}
   EXP_AMOUNT2 = 1000000000;                      {10억}
   EXP_AMOUNT3 = 10000000000;                     {100억}  

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon,
   gca_p_30,
   GC1230T4
, DebugPrint, uLoggerConst, uLogger; 

{$R *.dfm}

procedure TGC1281S.BitBtnSelClick(Sender: TObject);
var
   wSDte, wEDte: string;
begin
   wSDte := DateToStr2(DTP1.Date);
   wEDte := DateToStr2(DTP2.Date);

   try
      //ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQl.Text := ' SELECT A.SHEET_NO              SHEET_NO,                                                              	            ' + #13
            + '        SUBSTRING(A.VENDOR, 1, 3) || ''-'' || SUBSTRING(A.VENDOR, 4, 2) || ''-'' || SUBSTRING(A.VENDOR, 6, 5)  AS VENDOR,  ' + #13
            + '        B.VENDOR_NM             VENDOR_NM,                                                                                 ' + #13
            + '        A.FIS_DTE               FIS_DTE,                                                                                   ' + #13
            + '        (CASE A.DET_REQ_NO WHEN ''0'' THEN null ELSE A.DET_REQ_NO END) DET_REQ_NO,                                         ' + #13
            + '        A.TITLE                 TITLE,                                                                                     ' + #13
            + '        A.ORDER_DTE             ORDER_DTE,                                                                                 ' + #13
            + '        (CASE A.SUB_DOC_NO WHEN ''N'' THEN null ELSE A.SUB_DOC_NO END) SUB_DOC_NO,                                         ' + #13
            + '        (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN ''R'' THEN ''단가계약'' WHEN ''N'' THEN ''일반계약'' ELSE '''' END) CONT_DESC,  ' + #13
            + '        (CASE WHEN RTRIM(D.CONT_RN) IS NULL THEN (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN ''R'' THEN 0.38 WHEN ''N'' THEN 0.6 ELSE 0.00 END) ELSE D.FEE END) FEE,' + #13
            + '        A.ACCT_CD               ACCT_CD,                                                                                  	' + #13
            + '        C.ACCT_NM               ACCT_NM,                                                                                   ' + #13
            + '        SUM(A.D_MONY)           D_MONY,                                                                                    ' + #13
            + '        SUM(A.C_MONY)           C_MONY,                                                                                    ' + #13
            + '        SUM(A.DELAY_MONY)       DELAY_MONY,                                                                                ' + #13
            + '        A.COMMISSION            COMMISSION,                                                                                ' + #13
            + '        CONVERT(NUMERIC(12,2),CASE ISNULL(D.CONT_RN,''*'') WHEN ''*'' THEN SUM(FLOOR(A.D_MONY* (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN ''R'' THEN 0.38 WHEN ''N'' THEN 0.6 ELSE 0.0 END)) / 100) ELSE D.FEE_MONY END) FEE_MONY, ' + #13
            + '        ISNULL(D.YN, ''N'')     YN,                                                                                        ' + #13
            + '        A.CHK_DTE               CHK_DTE,                                                                                   ' + #13
            + '        MAX(A.ROWNO)            ROWNO,                                                                                     ' + #13
            + '        '' ''                   FLAG                                                                                       ' + #13
            + ' FROM                                                                                                                      ' + #13
            + '     (                                                                                                                     ' + #13
            + '         SELECT  a.SHEET_NO,                                                                                               ' + #13
            + '                 a.VENDOR,                                                                                                 ' + #13
            + '                 a.CHECK_NO,                                                                                               ' + #13
            + '                 a.FIS_DTE,                                                                                                ' + #13
            + '                 a.DET_REQ_NO,                                                                                             ' + #13
            + '                 a.TITLE,                                                                                                  ' + #13
            + '                 a.ORDER_DTE,                                                                                              ' + #13
            + '                 a.SUB_DOC_NO,                                                                                             ' + #13
            + '                 a.ACCT_CD,                                                                                                ' + #13
            + '                 ISNULL(SUM(a.D_MONY),0)     D_MONY,                                                                       ' + #13
            + '                 ISNULL(SUM(a.C_MONY),0)     C_MONY,                                                                       ' + #13
            + '                 a.COMMISSION,                                                                                             ' + #13
            + '                 ISNULL(SUM(a.DELAY_MONY),0) DELAY_MONY,                                                                   ' + #13
            + '                 a.CHK_DTE,                                                                                                ' + #13
            + '                 0 ROWNO                                                                                                   ' + #13
            + '         FROM                                                                                                              ' + #13
            + '         (                                                                                                                 ' + #13
            + '             SELECT  A.SHEET_NO,                                                                                           ' + #13
            + '                     A.VENDOR,                                                                                             ' + #13
            + '                     A.CHECK_NO,                                                                                           ' + #13
            + '                     A.FIS_DTE,                                                                                            ' + #13
            + '                     A.DET_REQ_NO,                                                                                         ' + #13
            + '                     A.TITLE,                                                                                              ' + #13
            + '                     B.ORDER_DTE,                                                                                          ' + #13
            + '                     ISNULL(C.SUB_DOC_NO, B.MGTNO) SUB_DOC_NO,                                                             ' + #13
            + '                     (CASE A.ACCT_CD WHEN ''612992'' THEN B.ACCT_CD ELSE A.ACCT_CD END) ACCT_CD,                           ' + #13
            + '                     ISNULL(SUM(A.C_MONY + A.DELAY_MONY),0) D_MONY,                                                        ' + #13
            + '                     ISNULL(SUM(A.C_MONY),0) C_MONY,                                                                       ' + #13
            + '                     B.COMMISSION,                                                                                         ' + #13
            + '                     ISNULL(SUM(A.DELAY_MONY),0) DELAY_MONY,                                                               ' + #13
            + '                     B.CHK_DTE                                                                                             ' + #13
            + '             FROM                                                                                                          ' + #13
            + '                 (                                                                                                         ' + #13
            + '                 SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                           ' + #13
            + '                         ROWNO,                                                                                            ' + #13
            + '                         VENDOR,                                                                                           ' + #13
            + '                         CHECK_NO,                                                                                         ' + #13
            + '                         FIS_DTE,                                                                                          ' + #13
            + '                         ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                             ' + #13
            + '                         TITLE,                                                                                            ' + #13
            + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,               ' + #13
            + '                         0 D_MONY,                                                                                         ' + #13
            + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN C_MONY ELSE 0 END) C_MONY,                        ' + #13
            + '                         0 DELAY_MONY                                                                                      ' + #13
            + '                   FROM GCSLIPFT                                                                                           ' + #13
            + '                  WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                            ' + #13
            + '                    AND ACCT_CD IN (''' + gsGIACCT_CD + ''')                                                               ' + #13
            + '                    AND SLP_CD IN (''5'')                                                                                  ' + #13
            + '                    AND LEN(VENDOR) >= 10                                                                                  ' + #13
            + '                    AND CHECK_NO IS NOT NULL                                                                               ' + #13
            + '                    AND CHECK_NO LIKE rtrim('''') + ''%''                                                                  ' + #13
            + '                    AND C_MONY > 0                                                                                         ' + #13
            + '                 ) A,                                                                                                      ' + #13
            + '                 (                                                                                                         ' + #13
            + '                 SELECT  PUTIN_NO,                                                                                         ' + #13
            + '                         VENDOR_CD,                                                                                        ' + #13
            + '                         CHECK_NO,                                                                                         ' + #13
            + '                         OG_DTE,                                                                                           ' + #13
            + '                         TEXT,                                                                                             ' + #13
            + '                         ORDER_DTE,                                                                                        ' + #13
            + '                         ACCT_CD,                                                                                          ' + #13
            + '                         MGTNO,                                                                                            ' + #13
            + '                         ISNULL(COMMISSION,0) COMMISSION,                                                                  ' + #13
            + '                         FIS_DTE CHK_DTE                                                                                   ' + #13
            + '                 FROM GCSLNPYT                                                                                             ' + #13
            + '                 WHERE OG_DTE IS NOT NULL                                                                                  ' + #13
            + '                   AND OG_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                              ' + #13
            + '                   AND LEN(VENDOR_CD) >= 10                                                                                ' + #13
            + '                   AND CHECK_NO IS NOT NULL                                                                                ' + #13
            + '                   AND CHECK_NO LIKE rtrim('''') + ''%''                                                                   ' + #13
            + '                   AND RPLC_YN = ''Y''                                                                                     ' + #13
            + '                   AND COMP_YN = ''M''                                                                                     ' + #13
            + '                   AND EZTRAN = ''Y''                                                                                      ' + #13
            + '                   AND MONY > 0                                                                                            ' + #13
            + '                 ) B,                                                                                                      ' + #13
            + '                 GEMDPICT C                                                                                                ' + #13
            + '             WHERE A.FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                               ' + #13
            + '               AND A.DET_REQ_NO  = B.PUTIN_NO                                                                              ' + #13
            + '               AND A.VENDOR      = B.VENDOR_CD                                                                             ' + #13
            + '               AND A.CHECK_NO    = B.CHECK_NO                                                                              ' + #13
            + '               AND A.FIS_DTE     = B.OG_DTE                                                                                ' + #13
            + '               AND RTRIM(A.TITLE) = RTRIM(B.TEXT)                                                                          ' + #13
            + '               AND A.ACCT_CD     = B.ACCT_CD                                                                               ' + #13
            + '               AND C.PUTIN_CLS   =* SUBSTRING(A.DET_REQ_NO, 1, 1)                                                          ' + #13
            + '               AND C.DEPT_CD     =* RTRIM(SUBSTRING(A.DET_REQ_NO, 2, 5))                                                   ' + #13
            + '               AND C.YR          =* SUBSTRING(A.DET_REQ_NO, 7, 4)                                                          ' + #13
            + '               AND CONVERT(VARCHAR, C.SEQ)  =* RTRIM(SUBSTRING(A.DET_REQ_NO, 11, 5))                                       ' + #13
            + '             GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.COMMISSION, B.CHK_DTE';

         SQL.Text := SQL.Text + #13
            + '             UNION ALL                                                                                                     ' + #13
            + '             SELECT  A.SHEET_NO,                                                                                           ' + #13
            + '                     A.VENDOR,                                                                                             ' + #13
            + '                     A.CHECK_NO,                                                                                           ' + #13
            + '                     A.FIS_DTE,                                                                                            ' + #13
            + '                     A.DET_REQ_NO,                                                                                         ' + #13
            + '                     A.TITLE,                                                                                              ' + #13
            + '                     B.ORDER_DTE,                                                                                          ' + #13
            + '                     ISNULL(C.SUB_DOC_NO, B.MGTNO) SUB_DOC_NO,                                                             ' + #13
            + '                     (CASE A.ACCT_CD WHEN ''612992'' THEN B.ACCT_CD ELSE A.ACCT_CD END) ACCT_CD,                           ' + #13
            + '                     SUM(A.C_MONY + ISNULL(A.DELAY_MONY,0)) D_MONY,                                                        ' + #13
            + '                     SUM(A.C_MONY) C_MONY,                                                                                 ' + #13
            + '                     B.COMMISSION,                                                                                         ' + #13
            + '                     SUM(A.DELAY_MONY) DELAY_MONY,                                                                         ' + #13
            + '                     CHK_DTE                                                                                               ' + #13
            + '             FROM                                                                                                          ' + #13
            + '                 (                                                                                                         ' + #13
            + '                 SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                           ' + #13
            + '                         VENDOR,                                                                                           ' + #13
            + '                         CHECK_NO,                                                                                         ' + #13
            + '                         FIS_DTE,                                                                                          ' + #13
            + '                         ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                             ' + #13
            + '                         TITLE, MGTITEM2,                                                                                  ' + #13
            + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,               ' + #13
            + '                         0 D_MONY,                                                                                         ' + #13
            + '                         0 C_MONY,                                                                                         ' + #13
            + '                         (CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END) DELAY_MONY                                  ' + #13
            + '                   FROM GCSLIPFT                                                                                           ' + #13
            + '                  WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                            ' + #13
            + '                    AND ACCT_CD IN (''612992'')                                                                            ' + #13
            + '                    AND SLP_CD IN (''5'')                                                                                  ' + #13
            + '                    AND LEN(VENDOR) >= 10                                                                                  ' + #13
            + '                    AND CHECK_NO IS NOT NULL                                                                               ' + #13
            + '                    AND CHECK_NO LIKE rtrim('''') + ''%''                                                                  ' + #13
            + '                    AND C_MONY > 0                                                                                         ' + #13
            + '                 ) A,                                                                                                      ' + #13
            + '                 (                                                                                                         ' + #13
            + '                 SELECT  PUTIN_NO,                                                                                         ' + #13
            + '                         VENDOR_CD,                                                                                        ' + #13
            + '                         CHECK_NO,                                                                                         ' + #13
            + '                         OG_DTE,                                                                                           ' + #13
            + '                         TEXT,                                                                                             ' + #13
            + '                         ORDER_DTE,                                                                                        ' + #13
            + '                         ACCT_CD,                                                                                          ' + #13
            + '                         MGTNO,                                                                                            ' + #13
            + '                         ISNULL(COMMISSION,0) COMMISSION,                                                                  ' + #13
            + '                         FIS_DTE CHK_DTE                                                                                   ' + #13
            + '                 FROM GCSLNPYT                                                                                             ' + #13
            + '                 WHERE OG_DTE IS NOT NULL                                                                                  ' + #13
            + '                   AND OG_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                              ' + #13
            + '                   AND LEN(VENDOR_CD) >= 10                                                                                ' + #13
            + '                   AND CHECK_NO IS NOT NULL                                                                                ' + #13
            + '                   AND CHECK_NO LIKE rtrim('''') + ''%''                                                                   ' + #13
            + '                   AND RPLC_YN = ''Y''                                                                                     ' + #13
            + '                   AND COMP_YN = ''M''                                                                                     ' + #13
            + '                   AND EZTRAN = ''Y''                                                                                      ' + #13
            + '                   AND MONY > 0                                                                                            ' + #13
            + '                 ) B,                                                                                                      ' + #13
            + '                 GEMDPICT C                                                                                                ' + #13
            + '             WHERE A.FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                               ' + #13
            + '               AND A.DET_REQ_NO  = B.PUTIN_NO                                                                              ' + #13
            + '               AND A.VENDOR      = B.VENDOR_CD                                                                             ' + #13
            + '               AND A.CHECK_NO    = B.CHECK_NO                                                                              ' + #13
            + '               AND A.FIS_DTE     = B.OG_DTE                                                                                ' + #13
            + '               AND A.TITLE       = B.TEXT                                                                                  ' + #13
            + '               AND A.MGTITEM2    = B.ACCT_CD                                                                               ' + #13
            + '               AND C.PUTIN_CLS   =* SUBSTRING(A.DET_REQ_NO, 1, 1)                                                          ' + #13
            + '               AND C.DEPT_CD     =* RTRIM(SUBSTRING(A.DET_REQ_NO, 2, 5))                                                   ' + #13
            + '               AND C.YR          =* SUBSTRING(A.DET_REQ_NO, 7, 4)                                                          ' + #13
            + '               AND CONVERT(VARCHAR,C.SEQ)  =* RTRIM(SUBSTRING(A.DET_REQ_NO, 11, 5))                                        ' + #13
            + '             GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.COMMISSION, B.CHK_DTE ' + #13
            + '         ) a                                                                                                             	' + #13
            + '         GROUP BY SHEET_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE, ORDER_DTE, SUB_DOC_NO, ACCT_CD, CHK_DTE, COMMISSION ' + #13
            + '     ) A,                                                                                                       	      	  ' + #13
            + '     (                                                                                                                     ' + #13
            + '         SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1                                                         ' + #13
            + '           FROM GEVNDIFT                                                                                                   ' + #13
            + '          WHERE ISNULL(VALID, ''Y'') != ''N''                                                                              ' + #13
            + '     ) B,                                                                                                                  ' + #13
            + '       GCCACCTT C,                                                                                                         ' + #13
            + '       GCSLNFET D                                                                                                          ' + #13
            + ' WHERE A.VENDOR  *= B.BIZSNO                                                                                               ' + #13
            + '   AND A.ACCT_CD *= C.ACCT_CD                                                                                              ' + #13
            + '   AND D.SHEET_NO =* A.SHEET_NO                                                                                            ' + #13
            + '   AND D.PUTIN_NO =* A.DET_REQ_NO                                                                                          ' + #13
            + '   AND D.CONT_RN  =* ISNULL(SUBSTRING(A.SUB_DOC_NO,1,1), ''Z'')                                                            ' + #13
            + '   AND D.ACCT_CD  =* A.ACCT_CD                                                                                             ' + #13
            + ' GROUP BY A.SHEET_NO, SUBSTRING(A.VENDOR, 1, 3) || ''-'' || SUBSTRING(A.VENDOR, 4, 2) || ''-'' || SUBSTRING(A.VENDOR, 6, 5)' + #13
            + '        , B.VENDOR_NM, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, A.ORDER_DTE, A.SUB_DOC_NO, D.CONT_RN, D.FEE, D.FEE_MONY, A.ACCT_CD, C.ACCT_NM, D.YN, A.CHK_DTE, A.COMMISSION ' + #13
            + ' ORDER BY A.SHEET_NO 										                                                                            			';

         LogWrite(TraceValue, 'TGC1280S', 'BitBtnSelClick' + CRLF + SQLDebug(CDSet1));
         SQLWriter(CDSet1);

         Open;
         EnableControls;
         First;
      end;

      if CDSet1.RecordCount > 0 then
      begin
         SumMony;
         SetPayMony;
         sbt_FeeClick(Sender);
      end;

      DBGrid1.SelectedIndex := 8;

   finally
      CDSet1.First;
      DBGrid1.SetFocus;
      HideWait;
   end;
end;

procedure TGC1281S.SumMony;
begin
   // 지출예정금액
   fMony := 0;
   fDelayMony := 0;
   fPay := 0;
   fPay1 := 0;
   fFee := 0;

   with CDSet1 do
   begin
      First;

      while not EOF do
      begin
         //입고금액
         fMony := fMony + FieldByName('D_MONY').AsFloat;
         //수수료
         fFee := fFee + FieldByName('FEE_MONY').AsFloat;
         //지체상금
         fDelayMony := fDelayMony + FieldByName('DELAY_MONY').AsFloat;

         fPAY := fPAY + FieldByName('C_MONY').AsFloat;

         Next;
      end;
   end;

   fPay1 := fPay;

   //입고금액
//   StaticText1.Caption := FloatToStrF(fMony, ffCurrency, 15, 0);
   //지체상금
//   StaticText2.Caption := FloatToStrF(fDelayMony, ffCurrency, 15, 0);
   //지불할 금액
//   StaticText3.Caption := FloatToStrF(fMony - fDelayMony, ffCurrency, 15, 0);
   //수수료
//   StaticText9.Caption := FloatToStrF(fFee, ffCurrency, 15, 0);
end;

procedure TGC1281S.SetPayMony;
begin
   //지출금액합계
//   StaticText4.Caption := FloatToStrF(fPay1 + fFee, ffCurrency, 15, 0);
   //미지출금액
   //StaticText5.Caption := FloatToStrF(fPay + fFee, ffCurrency, 15, 0);
end;

procedure TGC1281S.sbt_FeeClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      Exit;

   //if MessageDlg('전체 자료의 수수료율을 일괄 세팅하시겠습니까 ?', mtInformation, [mbOk, mbCancel], 0) = mrOk then
   //begin
      try
         ShowWait(113);
         Application.ProcessMessages;
         CDSet1.DisableControls;
         CDSet1.First;
         while not CDSet1.eof do
         begin
            CDSet1.Edit;
            {
            if CDSet1.FieldByName('CONT_DESC').AsString = '단가계약' then //old - 납품지시
               CDSet1.FieldByName('FEE').Value := StrToFloat(edt_Cont_R.Text);

            if CDSet1.FieldByName('CONT_DESC').AsString = '일반계약' then // old - 수의
               CDSet1.FieldByName('FEE').Value := StrToFloat(edt_Cont_N.Text);
            }

            (*******************************************************************
             2009.10.01
             
             이지메디컴 수수료 2009년 9월 1일자 재계약에 따른 수수료율 변경

                    1.2009.08.31 까지
                      단가계약                : 0.38%
                      일반계약                :  0.6%
                    
                    2.2009.09.01 이후
                      단가계약                : 0.34%
                      일반계약      1억원까지 : 0.55%
                                   10억원까지 : 0.40%
                                  100억원까지 : 0.25%
                                 1000억원초과 : 0.20%
                                 
            *******************************************************************)

            //if CDSet1.FieldByName('FIS_DTE').AsString >= '20090901' then begin
            if CDSet1.FieldByName('FIS_DTE').AsString >= '20160301' then begin
               if CDSet1.FieldByName('CONT_DESC').AsString = '단가계약' then begin
                  CDSet1.FieldByName('FEE').Value := 0.33;
               end
               else begin
                  if CDSet1.FieldByName('CONT_DESC').AsString = '일반계약' then begin
                     if CDSet1.FieldByName('C_MONY').AsFloat < 50000000 then
                        CDSet1.FieldByName('FEE').Value := 0.45
                     else if CDSet1.FieldByName('C_MONY').AsFloat < 100000000 then
                        CDSet1.FieldByName('FEE').Value := 0.45
                     else if CDSet1.FieldByName('C_MONY').AsFloat < 1000000000 then
                        CDSet1.FieldByName('FEE').Value := 0.40
                     else if CDSet1.FieldByName('C_MONY').AsFloat < 10000000000 then
                        CDSet1.FieldByName('FEE').Value := 0.40
                     else
                        CDSet1.FieldByName('FEE').Value := 0;
                  end;
               end;
            end else
            if CDSet1.FieldByName('FIS_DTE').AsString >= '29991231' then begin
               if CDSet1.FieldByName('CONT_DESC').AsString = '단가계약' then begin
                  CDSet1.FieldByName('FEE').Value := 0.34;
               end
               else begin
                  if CDSet1.FieldByName('CONT_DESC').AsString = '일반계약' then begin
                     if CDSet1.FieldByName('C_MONY').AsFloat <= EXP_AMOUNT1 then
                        CDSet1.FieldByName('FEE').Value := 0.55
                     else if (CDSet1.FieldByName('C_MONY').AsFloat > EXP_AMOUNT1) and (CDSet1.FieldByName('C_MONY').AsFloat <= EXP_AMOUNT2) then
                        CDSet1.FieldByName('FEE').Value := 0.40
                     else if (CDSet1.FieldByName('C_MONY').AsFloat > EXP_AMOUNT2) and (CDSet1.FieldByName('C_MONY').AsFloat <= EXP_AMOUNT3) then
                        CDSet1.FieldByName('FEE').Value := 0.25
                     else if CDSet1.FieldByName('C_MONY').AsFloat > EXP_AMOUNT3 then
                        CDSet1.FieldByName('FEE').Value := 0.20
                     else
                        CDSet1.FieldByName('FEE').Value := 0;
                  end;
               end;
            end
            (* CONT_DESC_R = 0.38; { 납품지시 -> 단가계약}
               CONT_DESC_N = 0.6;  { 수의 -> 일반계약}    *)
            else begin
               if CDSet1.FieldByName('CONT_DESC').AsString = '단가계약' then
                  CDSet1.FieldByName('FEE').Value := CONT_DESC_R;

               if CDSet1.FieldByName('CONT_DESC').AsString = '일반계약' then
                  CDSet1.FieldByName('FEE').Value := CONT_DESC_N;
            end;
            (* 조회시 수수료계산식 *)
            //CONVERT(NUMERIC(12,2),CASE ISNULL(D.CONT_RN,'*') WHEN '*' THEN SUM(FLOOR(A.D_MONY* (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN 'R' THEN 0.38 WHEN 'N' THEN 0.6 ELSE 0.0 END)) / 100) ELSE D.FEE_MONY END) FEE_MONY,

            (* 2009.10.07 조회시 계산식에 맞춤/ 1.지출금액이 아닌 입고금액으로 계산 2.Round처리 *)
            //CDSet1.FieldByName('FEE_MONY').AsFloat := Trunc((CDSet1.FieldByName('C_MONY').AsFloat * CDSet1.FieldByName('FEE').AsFloat) / 100);
            CDSet1.FieldByName('FEE_MONY').AsFloat := Round(( CDSet1.FieldByName('D_MONY').AsFloat * CDSet1.FieldByName('FEE').AsFloat ) / 100);

            CDSet1.Post;
            CDSet1.Next;
         end;
         CDSet1.EnableControls;
         CDSet1.First;

      finally
         HideWait;
      end;
   //end
   //else
   //   Abort;

   if CDSet1.RecordCount > 0 then
   begin
      SumMony;
      SetPayMony;
   end;

   DBGrid1.SelectedIndex := 8;

end;

procedure TGC1281S.FormShow(Sender: TObject);
begin
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);
//   combx_YN.ItemIndex := 0;
end;

procedure TGC1281S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1281S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1281S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if (CDSet1.State in [dsEdit]) and (Field = CDSet1FEE) then
   begin
      CDSet1.FieldByName('FEE_MONY').AsFloat := Trunc((CDSet1.FieldByName('C_MONY').AsFloat *
         CDSet1.FieldByName('FEE').AsFloat) / 100);
   end;
end;

procedure TGC1281S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC1281S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

procedure TGC1281S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

end.
