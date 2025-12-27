unit GC1280T;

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
   Menus,
   ExtCtrls,
   Db,
   Grids,
   DBGrids,
   StdCtrls,
   Buttons,
   Mask,
   ComCtrls,
   NumEdit,
   Variants,
   DBSumLst,
   ADODB,
   Math,ConvUtils;

type
   TGC1280S = class(TForm)
      Panel1: TPanel;
      Label1: TLabel;
      Label6: TLabel;
      Label10: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      CheckBox2: TCheckBox;
      BitBtnSel: TBitBtn;
      Panel2: TPanel;
      Panel3: TPanel;
      BitBtnPri: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      bbt_Excel: TBitBtn;
      DS1: TDataSource;
      StaticText6: TStaticText;
      edt_Cont_R: TNumEdit;
      edt_Cont_N: TNumEdit;
      StaticText7: TStaticText;
      sbt_Fee: TSpeedButton;
      bbt_All: TSpeedButton;
      combx_YN: TComboBox;
      Label2: TLabel;
      CDSet1: TADOQuery;
      CDSet1SHEET_NO: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1DET_REQ_NO: TStringField;
      CDSet1TITLE: TStringField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1SUB_DOC_NO: TStringField;
      CDSet1CONT_DESC: TStringField;
      CDSet1FEE: TBCDField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1FEE_MONY: TBCDField;
      CDSet1YN: TStringField;
      CDSet1CHK_DTE: TStringField;
      CDSet1FLAG: TStringField;
      bbtnDateSelector: TBitBtn;
      DBGrid1: TDBGrid;
      CDSet1ROWNO: TIntegerField;
    Bevel3: TBevel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label3: TLabel;
    StaticText1: TStaticText;
    StaticText9: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    StaticText2: TStaticText;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Label9: TLabel;
    Label11: TLabel;
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure DTP1Change(Sender: TObject);
      procedure sbt_FeeClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnPriClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure bbt_AllClick(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure bbtnDateSelectorClick(Sender: TObject);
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
   GC1280S: TGC1280S;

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

{$R *.DFM}

procedure TGC1280S.BitBtnSelClick(Sender: TObject);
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
            + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,                   ' + #13
            + '                         0 D_MONY,                                                                                         ' + #13
            + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN C_MONY ELSE 0 END) C_MONY,                            ' + #13
            + '                         0 DELAY_MONY                                                                                      ' + #13
            + '                   FROM GCSLIPFT                                                                                           ' + #13
            + '                  WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                    ' + #13
            + '                    AND ACCT_CD IN (''' + gsGIACCT_CD + ''')                                                                   ' + #13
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
            + '                         FIS_DTE CHK_DTE                                                                                   ' + #13
            + '                 FROM GCSLNPYT                                                                                             ' + #13
            + '                 WHERE OG_DTE IS NOT NULL                                                                                  ' + #13
            + '                   AND OG_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                      ' + #13
            + '                   AND LEN(VENDOR_CD) >= 10                                                                                ' + #13
            + '                   AND CHECK_NO IS NOT NULL                                                                                ' + #13
            + '                   AND CHECK_NO LIKE rtrim('''') + ''%''                                                                   ' + #13
            + '                   AND RPLC_YN = ''Y''                                                                                     ' + #13
            + '                   AND COMP_YN = ''M''                                                                                     ' + #13
            + '                   AND EZTRAN = ''Y''                                                                                     ' + #13
            + '                   AND MONY > 0                                                                                            ' + #13
            + '                 ) B,                                                                                                      ' + #13
            + '                 GEMDPICT C                                                                                                ' + #13
            + '             WHERE A.FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                       ' + #13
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
            + '             GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.CHK_DTE ';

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
            + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,                             ' + #13
            + '                         0 D_MONY,                                                                                         ' + #13
            + '                         0 C_MONY,                                                                                         ' + #13
            + '                         (CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END) DELAY_MONY                                  ' + #13
            + '                   FROM GCSLIPFT                                                                                           ' + #13
            + '                  WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                    ' + #13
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
            + '                         FIS_DTE CHK_DTE                                                                                   ' + #13
            + '                 FROM GCSLNPYT                                                                                             ' + #13
            + '                 WHERE OG_DTE IS NOT NULL                                                                                  ' + #13
            + '                   AND OG_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                              ' + #13
            + '                   AND LEN(VENDOR_CD) >= 10                                                                                ' + #13
            + '                   AND CHECK_NO IS NOT NULL                                                                                ' + #13
            + '                   AND CHECK_NO LIKE rtrim('''') + ''%''                                                                   ' + #13
            + '                   AND RPLC_YN = ''Y''                                                                                     ' + #13
            + '                   AND COMP_YN = ''M''                                                                                     ' + #13
            + '                   AND EZTRAN = ''Y''                                                                                     ' + #13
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
            + '             GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.CHK_DTE ' + #13
            + '         ) a                                                                                                             	' + #13
            + '         GROUP BY SHEET_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE, ORDER_DTE, SUB_DOC_NO, ACCT_CD, CHK_DTE          ';
         (*
                  SQL.Text := SQL.Text
                     + '         UNION ALL                                                                                                         ' + #13
                     + '         SELECT  A.SHEET_NO,                                                                                               ' + #13
                     + '                 A.VENDOR,                                                                                                 ' + #13
                     + '                 A.CHECK_NO,                                                                                               ' + #13
                     + '                 A.FIS_DTE,                                                                                                ' + #13
                     + '                 A.DET_REQ_NO,                                                                                             ' + #13
                     + '                 A.TITLE,                                                                                                  ' + #13
                     + '                 '''' ORDER_DTE,                                                                                           ' + #13
                     + '                 (CASE ISNULL(C.CONT_RN,''*'') WHEN ''*'' THEN ''N'' ELSE C.CONT_RN END) SUB_DOC_NO,                       ' + #13
                     + '                 (CASE A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN B.ACCT_CD ELSE (CASE A.ACCT_CD WHEN ''612992'' THEN B.ACCT_CD ELSE A.ACCT_CD END) END) ACCT_CD, ' + #13
                     + '                 ISNULL(SUM(A.C_MONY + A.DELAY_MONY),0) D_MONY,                                                            ' + #13
                     + '                 ISNULL(SUM(A.C_MONY),0)    C_MONY,                                                                        ' + #13
                     + '                 ISNULL(SUM(A.DELAY_MONY),0) DELAY_MONY,                                                                   ' + #13
                     + '                 C.PUTIN_DTE,                                                                                              ' + #13
                     + '                 MAX(B.ROWNO) ROWNO                                                                                        ' + #13
                     + '         FROM                                                                                                              ' + #13
                     + '         (                                                                                                                 ' + #13
                     + '         SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                                   ' + #13
                     + '                 VENDOR,                                                                                                   ' + #13
                     + '                 CHECK_NO,                                                                                                 ' + #13
                     + '                 FIS_DTE,                                                                                                  ' + #13
                     + '                 ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                                     ' + #13
                     + '                 TITLE,                                                                                                    ' + #13
                     + '                 ACCT_CD,                                                                                                  ' + #13
                     + '                 0 D_MONY,                                                                                                 ' + #13
                     + '                 (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + '''  THEN C_MONY ELSE 0 END) C_MONY,                                             ' + #13
                     + '                 (CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END) DELAY_MONY                                          ' + #13
                     + '           FROM GCSLIPFT                                                                                                   ' + #13
                     + '          WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                            ' + #13
                     + '            AND ACCT_CD IN (''' + gsGIACCT_CD + ''', ''612992'')                                                                         ' + #13
                     + '            AND SLP_CD IN (''2'')                                                                                          ' + #13
                     + '            AND LEN(VENDOR) >= 10                                                                                          ' + #13
                     + '            AND CHECK_NO IS NOT NULL                                                                                       ' + #13
                     + '            AND CHECK_NO LIKE rtrim('''') + ''%''                                                                          ' + #13
                     + '            AND C_MONY > 0                                                                                                 ' + #13
                     + '         ) A,                                                                                                              ' + #13
                     + '         (                                                                                                                 ' + #13
                     + '         SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                                   ' + #13
                     + '                 MAX(ROWNO) ROWNO,                                                                                         ' + #13
                     + '                 VENDOR,                                                                                                   ' + #13
                     + '                 CHECK_NO,                                                                                                 ' + #13
                     + '                 FIS_DTE,                                                                                                  ' + #13
                     + '                 ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                                     ' + #13
                     + '                 TITLE,                                                                                                    ' + #13
                     + '                 MAX(ACCT_CD) ACCT_CD                                                                                      ' + #13
                     + '            FROM GCSLIPFT                                                                                                  ' + #13
                     + '           WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                           ' + #13
                     + '             AND ACCT_CD NOT IN (''' + gsGIACCT_CD + ''', ''612992'')                                                                    ' + #13
                     + '             AND SLP_CD IN (''2'')                                                                                         ' + #13
                     + '             AND LEN(VENDOR) >= 10                                                                                         ' + #13
                     + '             AND CHECK_NO IS NOT NULL                                                                                      ' + #13
                     + '             AND CHECK_NO LIKE rtrim('''') + ''%''                                                                         ' + #13
                     + '             AND D_MONY > 0                                                                                                ' + #13
                     + '           GROUP BY FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE            ' + #13
                     + '         ) B                                                                                                              ' + #13
                     + '         ,GCSLNFET C                                                                                                        ' + #13
                     + '         WHERE A.FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                           ' + #13
                     + '           AND A.SHEET_NO   = B.SHEET_NO                                                                                   ' + #13
                     + '           AND A.VENDOR     = B.VENDOR                                                                                     ' + #13
                     + '           AND A.CHECK_NO   = B.CHECK_NO                                                                                   ' + #13
                     + '           AND A.FIS_DTE    = B.FIS_DTE                                                                                    ' + #13
                     + '           AND A.DET_REQ_NO = B.DET_REQ_NO                                                                                 ' + #13
                     + '           AND A.TITLE      = B.TITLE                                                                                      ' + #13
                     + '           AND C.SHEET_NO   =* B.SHEET_NO                                                                                  ' + #13
                     + '           AND C.PUTIN_NO   =* CONVERT(VARCHAR, B.ROWNO)                                                                   ' + #13
                     + '         GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, A.ACCT_CD, B.ACCT_CD, C.PUTIN_DTE, C.CONT_RN ' + #13
         *)
         SQL.Text := SQL.Text
            + '     ) A,                                                                                                       	      	' + #13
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
            (* 2009-10-07 test *)
            //+ '   AND A.VENDOR  in(''2048613381'', ''Z0075'')                                                                             ' + #13

            + ' GROUP BY A.SHEET_NO, B.VENDOR_NM, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, A.ORDER_DTE, A.SUB_DOC_NO, D.CONT_RN, D.FEE, D.FEE_MONY, A.ACCT_CD, C.ACCT_NM, D.YN, A.CHK_DTE ' + #13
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

procedure TGC1280S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC1280S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1280S.FormShow(Sender: TObject);
begin
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);
   combx_YN.ItemIndex := 0;
end;

procedure TGC1280S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC1280S.SumMony;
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
   StaticText1.Caption := FloatToStrF(fMony, ffCurrency, 15, 0);
   //지체상금
   StaticText2.Caption := FloatToStrF(fDelayMony, ffCurrency, 15, 0);
   //지불할 금액
   StaticText3.Caption := FloatToStrF(fMony - fDelayMony, ffCurrency, 15, 0);
   //수수료
   StaticText9.Caption := FloatToStrF(fFee, ffCurrency, 15, 0);
end;

procedure TGC1280S.SetPayMony;
begin
   //지출금액합계
   StaticText4.Caption := FloatToStrF(fPay1 + fFee, ffCurrency, 15, 0);
   //미지출금액
   //StaticText5.Caption := FloatToStrF(fPay + fFee, ffCurrency, 15, 0);
end;

procedure TGC1280S.DTP1Change(Sender: TObject);
begin
   DTP2.Date := DTP1.Date;
end;

procedure TGC1280S.sbt_FeeClick(Sender: TObject);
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

procedure TGC1280S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if (CDSet1.State in [dsEdit]) and (Field = CDSet1FEE) then
   begin
      CDSet1.FieldByName('FEE_MONY').AsFloat := Trunc((CDSet1.FieldByName('C_MONY').AsFloat *
         CDSet1.FieldByName('FEE').AsFloat) / 100);
   end;
end;

procedure TGC1280S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      Key := #0;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC1280S.BitBtnPriClick(Sender: TObject);
begin
   {
      if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
         exit;

      try
         ShowWait(005);
         Application.ProcessMessages;

         Application.CreateForm(TGC1230S4, GC1230S4);
         GC1230S4.CDSet1.Clone(CDSet1);

         GC1230S4.CDSet1.Filter := 'EZTRAN = ''Y''';
         GC1230S4.CDSet1.Filtered := True;

         if GC1230S4.CDSet1.RecordCount > 0 then
         begin
            GC1230S4.CDSet1.First;
            GC1230S4.isPrepare := True;
            GC1230S4.QuickRep1.Prepare;

            GC1230S4.CDSet1.First;
            GC1230S4.isPrepare := False;
            GC1230S4.QuickRep1.Preview;
         end
         else
         begin
            MessageDlg('이지수수료 공제내역 출력 대상 자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);
         end;
      finally
         GC1230S4.CDSet1.Filtered := False;
         GC1230S4 := nil;
         GC1230S4.Free;
      end;
     }
end;

procedure TGC1280S.BitBtnSavClick(Sender: TObject);
var
   rc: LongInt;
   vFIS_DTE: Variant;
   vROWNO: Variant;
   vSHEET_NO: Variant;
   vPUTIN_NO: Variant;
   vACCT_CD: Variant;
   vCONT_RN: Variant;
   vFEE: Variant;
   vFEE_MONY: Variant;
   vYN: Variant;
   Rows: Integer;
   I: LongInt;
begin
   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
      CDSet1.Post;

   try
      // 저장이 완료되었다는 화면을 띄운다.
      ShowWait(003);
      Application.ProcessMessages;

      // 총 처리건수
      Rows := CDSet1.RecordCount;
      //메모리를 할당한다.
      vFIS_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      vSHEET_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      vPUTIN_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      vCONT_RN := VarArrayCreate([0, Rows - 1], VarOleStr);
      vACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      vFEE := VarArrayCreate([0, Rows - 1], VarOleStr);
      vFEE_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      vYN := VarArrayCreate([0, Rows - 1], VarOleStr);

      i := 0;

      //vROWNO[0] := CDSet1.RecordCount;
      vROWNO := CDSet1.RecordCount;

      CDSet1.DisableControls;
      CDSet1.First;
      with CDSet1 do
      begin
         while not eof do
         begin
            if FieldByName('FLAG').AsString <> 'U' then
            begin
               Next;
               Continue;
            end;

            vFIS_DTE[i] := FormatDateTime('yyyyMMdd', now);
            vSHEET_NO[i] := FieldByName('SHEET_NO').AsString;
            if FieldByName('DET_REQ_NO').AsString = '' then
               vPUTIN_NO[i] := '0'
            else
               vPUTIN_NO[i] := FieldByName('DET_REQ_NO').AsString;

            if FieldByName('CONT_DESC').AsString = '단가계약' then //old - 납품지시
               vCONT_RN[i] := 'R'
            else
               if FieldByName('CONT_DESC').AsString = '일반계약' then //old - 수의
               vCONT_RN[i] := 'N'
            else
               vCONT_RN[i] := 'Z';

            //vCONT_RN[i]   := FieldByName('CONT_RN').AsString;
            vACCT_CD[i] := FieldByName('ACCT_CD').AsString;

            vFEE[i] := FieldByName('FEE').AsString;
            if SameText(Trim(VarToStr(vFEE[i])), EmptyStr) then
            begin
               MessageDlgTimer('수수료율이 지정되지 않았습니다.' + #13 + ' 확인 바랍니다.');
               Exit;
            end;

            vFEE_MONY[i] := FieldByName('FEE_MONY').AsString;
            vYN[i] := FieldByName('YN').AsString;

            Inc(i);

            Next;
         end;
      end;
      CDSet1.EnableControls;
      CDSet1.First;

      (*
          // gca_p_30_c.pas (gca_p_37.pc)      *)
      if i > 0 then
      begin
         rc := gca_p_saveGCSLNFEE(i,
            vFIS_DTE,
            vSHEET_NO,
            vPUTIN_NO,
            vCONT_RN,
            vACCT_CD,
            vFEE,
            vFEE_MONY,
            vYN);

         if rc > 0 then
            MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOk], 0);
      end
      else
      begin
         MessageDlg('저장할 자료가 없습니다.', mtInformation, [mbOk], 0);
      end;
   finally
      VarClear(vROWNO);
      VarClear(vFIS_DTE);
      VarClear(vSHEET_NO);
      VarClear(vPUTIN_NO);
      VarClear(vCONT_RN);
      VarClear(vACCT_CD);
      VarClear(vFEE);
      VarClear(vFEE_MONY);
      VarClear(vYN);

      HideWait;
   end;
end;

procedure TGC1280S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC1280S.DBGrid1DblClick(Sender: TObject);
begin
   if DBGrid1.SelectedIndex = 0 then
   begin
      CDSet1.Edit;
      if CDSet1.FieldByName('YN').AsString = 'N' then
         CDSet1.FieldByName('YN').Value := 'Y'
      else
         CDSet1.FieldByName('YN').Value := 'N';
      CDSet1.Post;
   end;
end;

procedure TGC1280S.bbt_AllClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      Exit;

   if MessageDlg('전체 자료를 일괄 세팅하시겠습니까 ?',
      mtInformation, [mbOk, mbCancel], 0) = mrOk then
   begin
      try
         ShowWait(113);
         Application.ProcessMessages;

         CDSet1.DisableControls;
         CDSet1.First;
         while not CDSet1.eof do
         begin
            CDSet1.Edit;

            CDSet1.FieldByName('YN').Value := combx_YN.Text;

            CDSet1.Post;
            CDSet1.Next;
         end;
         CDSet1.EnableControls;
         CDSet1.First;

      finally
         HideWait;
      end;
   end
   else
      Abort;
end;

procedure TGC1280S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      Key := #0;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC1280S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC1280S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

end.
