unit GC1280T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, myDialogs,
  Menus, ExtCtrls, Db, Grids, DBGrids, StdCtrls, Buttons, Mask, ComCtrls, NumEdit, Variants, DBSumLst, ADODB;

type
  TGC1280S = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label6: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    CheckBox2: TCheckBox;
    StaticText1: TStaticText;
    StaticText9: TStaticText;
    StaticText3: TStaticText;
    StaticText4: TStaticText;
    BitBtnSel: TBitBtn;
    Panel2: TPanel;
    DBGrid1: TDBGrid;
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
    Label3: TLabel;
    StaticText2: TStaticText;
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
    CDSet1ROWNO: TBCDField;
    CDSet1FLAG: TStringField;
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
  CONT_DESC_R = 0.38; { 납품지시 -> 단가계약}
  CONT_DESC_N = 0.6; { 수의 -> 일반계약}


implementation

uses GCCMNDMT, mUtils, GCCommon, gca_p_30; //, GC1280T1;

{$R *.DFM}

procedure TGC1280S.BitBtnSelClick(Sender: TObject);
var
  wSDte, wEDte: string;
begin
  wSDte := DateToStr2(DTP1.Date);
  wEDte := DateToStr2(DTP2.Date);

  try
    ShowWait(001);
    Application.ProcessMessages;

    with CDSet1 do begin
      DisableControls;
      Close;
      Sql.Clear;
      SQl.Text := ' SELECT A.SHEET_NO              SHEET_NO,                                                              	              		'
        + '        B.VENDOR_NM             VENDOR_NM,                                                                                 '
        + '        A.FIS_DTE               FIS_DTE,                                                                                   '
        + '        (CASE A.DET_REQ_NO WHEN ''0'' THEN null ELSE A.DET_REQ_NO END) DET_REQ_NO,                                         '
        + '        A.TITLE                 TITLE,                                                                                     '
        + '        A.ORDER_DTE             ORDER_DTE,                                                                                 '
        + '        (CASE A.SUB_DOC_NO WHEN ''N'' THEN null ELSE A.SUB_DOC_NO END) SUB_DOC_NO,                                         '
        + '        (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN ''R'' THEN ''단가계약'' WHEN ''N'' THEN ''일반계약'' ELSE '''' END) CONT_DESC,  '
        + '        (CASE D.CONT_RN WHEN '''' THEN (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN ''R'' THEN 0.38 WHEN ''N'' THEN 0.6 ELSE 0.00 END) ELSE D.FEE END) FEE,'
        + '        A.ACCT_CD               ACCT_CD,                                                                                  	'
        + '        C.ACCT_NM               ACCT_NM,                                                                                   '
        + '        SUM(A.D_MONY)           D_MONY,                                                                                    '
        + '        SUM(A.C_MONY)           C_MONY,                                                                                    '
        + '        SUM(A.DELAY_MONY)       DELAY_MONY,                                                                                '
        + '        (CASE ISNULL(D.CONT_RN,''*'') WHEN ''*'' THEN SUM(FLOOR(A.D_MONY* (CASE SUBSTRING(A.SUB_DOC_NO,1,1) WHEN ''R'' THEN 0.38 WHEN ''N'' THEN 0.6 ELSE 0.0 END)) / 100) ELSE D.FEE_MONY END) FEE_MONY, '
        + '        ISNULL(D.YN, ''N'')     YN,                                                                                        '
        + '        A.CHK_DTE               CHK_DTE,                                                                                   '
        + '        MAX(A.ROWNO)            ROWNO,                                                                                     '
        + '        '' ''                   FLAG                                                                                       '
        + ' FROM                                                                                                                      '
        + '     (                                                                                                                     '
        + '         SELECT  a.SHEET_NO,                                                                                               '
        + '                 a.VENDOR,                                                                                                 '
        + '                 a.CHECK_NO,                                                                                               '
        + '                 a.FIS_DTE,                                                                                                '
        + '                 a.DET_REQ_NO,                                                                                             '
        + '                 a.TITLE,                                                                                                  '
        + '                 a.ORDER_DTE,                                                                                              '
        + '                 a.SUB_DOC_NO,                                                                                             '
        + '                 a.ACCT_CD,                                                                                                '
        + '                 ISNULL(SUM(a.D_MONY),0)     D_MONY,                                                                       '
        + '                 ISNULL(SUM(a.C_MONY),0)     C_MONY,                                                                       '
        + '                 ISNULL(SUM(a.DELAY_MONY),0) DELAY_MONY,                                                                   '
        + '                 a.CHK_DTE,                                                                                                '
        + '                 0 ROWNO                                                                                                   '
        + '         FROM                                                                                                              '
        + '         (                                                                                                                 '
        + '             SELECT  A.SHEET_NO,                                                                                           '
        + '                     A.VENDOR,                                                                                             '
        + '                     A.CHECK_NO,                                                                                           '
        + '                     A.FIS_DTE,                                                                                            '
        + '                     A.DET_REQ_NO,                                                                                         '
        + '                     A.TITLE,                                                                                              '
        + '                     B.ORDER_DTE,                                                                                          '
        + '                     ISNULL(C.SUB_DOC_NO, B.MGTNO) SUB_DOC_NO,                                                             '
        + '                     (CASE A.ACCT_CD WHEN ''612992'' THEN B.ACCT_CD ELSE A.ACCT_CD END) ACCT_CD,                           '
        + '                     ISNULL(SUM(A.C_MONY + A.DELAY_MONY),0) D_MONY,                                                        '
        + '                     ISNULL(SUM(A.C_MONY),0) C_MONY,                                                                       '
        + '                     ISNULL(SUM(A.DELAY_MONY),0) DELAY_MONY,                                                               '
        + '                     B.CHK_DTE                                                                                             '
        + '             FROM                                                                                                          '
        + '                 (                                                                                                         '
        + '                 SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                           '
        + '                         ROWNO,                                                                                            '
        + '                         VENDOR,                                                                                           '
        + '                         CHECK_NO,                                                                                         '
        + '                         FIS_DTE,                                                                                          '
        + '                         ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                             '
        + '                         TITLE,                                                                                            '
        + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,                   '
        + '                         0 D_MONY,                                                                                         '
        + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN C_MONY ELSE 0 END) C_MONY,                            '
        + '                         0 DELAY_MONY                                                                                      '
        + '                   FROM GCSLIPFT                                                                                           '
        + '                  WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                    '
        + '                    AND ACCT_CD IN (''' + gsGIACCT_CD + ''')                                                                   '
        + '                    AND SLP_CD IN (''5'')                                                                                  '
        + '                    AND LEN(VENDOR) >= 10                                                                                  '
        + '                    AND CHECK_NO IS NOT NULL                                                                               '
        + '                    AND CHECK_NO LIKE rtrim('''') + ''%''                                                                  '
        + '                    AND C_MONY > 0                                                                                         '
        + '                 ) A,                                                                                                      '
        + '                 (                                                                                                         '
        + '                 SELECT  PUTIN_NO,                                                                                         '
        + '                         VENDOR_CD,                                                                                        '
        + '                         CHECK_NO,                                                                                         '
        + '                         OG_DTE,                                                                                           '
        + '                         TEXT,                                                                                             '
        + '                         ORDER_DTE,                                                                                        '
        + '                         ACCT_CD,                                                                                          '
        + '                         MGTNO,                                                                                            '
        + '                         FIS_DTE CHK_DTE                                                                                   '
        + '                 FROM GCSLNPYT                                                                                             '
        + '                 WHERE OG_DTE IS NOT NULL                                                                                  '
        + '                   AND OG_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                      '
        + '                   AND LEN(VENDOR_CD) >= 10                                                                                '
        + '                   AND CHECK_NO IS NOT NULL                                                                                '
        + '                   AND CHECK_NO LIKE rtrim('''') + ''%''                                                                   '
        + '                   AND RPLC_YN = ''Y''                                                                                     '
        + '                   AND COMP_YN = ''M''                                                                                     '
        + '                   AND MONY > 0                                                                                            '
        + '                 ) B,                                                                                                      '
        + '                 GEMDPICT C                                                                                                '
        + '             WHERE A.FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                       '
        + '               AND A.DET_REQ_NO  = B.PUTIN_NO                                                                              '
        + '               AND A.VENDOR      = B.VENDOR_CD                                                                             '
        + '               AND A.CHECK_NO    = B.CHECK_NO                                                                              '
        + '               AND A.FIS_DTE     = B.OG_DTE                                                                                '
        + '               AND RTRIM(A.TITLE) = RTRIM(B.TEXT)                                                                          '
        + '               AND A.ACCT_CD     = B.ACCT_CD                                                                               '
        + '               AND C.PUTIN_CLS   =* SUBSTRING(A.DET_REQ_NO, 1, 1)                                                          '
        + '               AND C.DEPT_CD     =* RTRIM(SUBSTRING(A.DET_REQ_NO, 2, 5))                                                   '
        + '               AND C.YR          =* SUBSTRING(A.DET_REQ_NO, 7, 4)                                                          '
        + '               AND CONVERT(VARCHAR, C.SEQ)  =* RTRIM(SUBSTRING(A.DET_REQ_NO, 11, 5))                                       '
        + '             GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.CHK_DTE ';
      SQL.Text := SQL.Text
        + '             UNION ALL                                                                                                     '
        + '             SELECT  A.SHEET_NO,                                                                                           '
        + '                     A.VENDOR,                                                                                             '
        + '                     A.CHECK_NO,                                                                                           '
        + '                     A.FIS_DTE,                                                                                            '
        + '                     A.DET_REQ_NO,                                                                                         '
        + '                     A.TITLE,                                                                                              '
        + '                     B.ORDER_DTE,                                                                                          '
        + '                     ISNULL(C.SUB_DOC_NO, B.MGTNO) SUB_DOC_NO,                                                             '
        + '                     (CASE A.ACCT_CD WHEN ''612992'' THEN B.ACCT_CD ELSE A.ACCT_CD END) ACCT_CD,                           '
        + '                     SUM(A.C_MONY + ISNULL(A.DELAY_MONY,0)) D_MONY,                                                        '
        + '                     SUM(A.C_MONY) C_MONY,                                                                                 '
        + '                     SUM(A.DELAY_MONY) DELAY_MONY,                                                                         '
        + '                     CHK_DTE                                                                                               '
        + '             FROM                                                                                                          '
        + '                 (                                                                                                         '
        + '                 SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                           '
        + '                         VENDOR,                                                                                           '
        + '                         CHECK_NO,                                                                                         '
        + '                         FIS_DTE,                                                                                          '
        + '                         ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                             '
        + '                         TITLE,                                                                                            '
        + '                         (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN FUNDS_CD ELSE ACCT_CD END) ACCT_CD,                             '
        + '                         0 D_MONY,                                                                                         '
        + '                         0 C_MONY,                                                                                         '
        + '                         (CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END) DELAY_MONY                                  '
        + '                   FROM GCSLIPFT                                                                                           '
        + '                  WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                    '
        + '                    AND ACCT_CD IN (''612992'')                                                                            '
        + '                    AND SLP_CD IN (''5'')                                                                                  '
        + '                    AND LEN(VENDOR) >= 10                                                                                  '
        + '                    AND CHECK_NO IS NOT NULL                                                                               '
        + '                    AND CHECK_NO LIKE rtrim('''') + ''%''                                                                  '
        + '                    AND C_MONY > 0                                                                                         '
        + '                 ) A,                                                                                                      '
        + '                 (                                                                                                         '
        + '                 SELECT  PUTIN_NO,                                                                                         '
        + '                         VENDOR_CD,                                                                                        '
        + '                         CHECK_NO,                                                                                         '
        + '                         OG_DTE,                                                                                           '
        + '                         TEXT,                                                                                             '
        + '                         ORDER_DTE,                                                                                        '
        + '                         ACCT_CD,                                                                                          '
        + '                         MGTNO,                                                                                            '
        + '                         FIS_DTE CHK_DTE                                                                                   '
        + '                 FROM GCSLNPYT                                                                                             '
        + '                 WHERE OG_DTE IS NOT NULL                                                                                  '
        + '                   AND OG_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                      '
        + '                   AND LEN(VENDOR_CD) >= 10                                                                                '
        + '                   AND CHECK_NO IS NOT NULL                                                                                '
        + '                   AND CHECK_NO LIKE rtrim('''') + ''%''                                                                   '
        + '                   AND RPLC_YN = ''Y''                                                                                     '
        + '                   AND COMP_YN = ''M''                                                                                     '
        + '                   AND MONY > 0                                                                                            '
        + '                 ) B,                                                                                                      '
        + '                 GEMDPICT C                                                                                                '
        + '             WHERE A.FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                       '
        + '               AND A.DET_REQ_NO  = B.PUTIN_NO                                                                              '
        + '               AND A.VENDOR      = B.VENDOR_CD                                                                             '
        + '               AND A.CHECK_NO    = B.CHECK_NO                                                                              '
        + '               AND A.FIS_DTE     = B.OG_DTE                                                                                '
        + '               AND A.TITLE       = B.TEXT                                                                                  '
        + '               AND C.PUTIN_CLS   =* SUBSTRING(A.DET_REQ_NO, 1, 1)                                                          '
        + '               AND C.DEPT_CD     =* RTRIM(SUBSTRING(A.DET_REQ_NO, 2, 5))                                                   '
        + '               AND C.YR          =* SUBSTRING(A.DET_REQ_NO, 7, 4)                                                          '
        + '               AND CONVERT(VARCHAR,C.SEQ)  =* RTRIM(SUBSTRING(A.DET_REQ_NO, 11, 5))                                        '
        + '             GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, B.ORDER_DTE, C.SUB_DOC_NO, B.MGTNO, A.ACCT_CD, B.ACCT_CD, B.CHK_DTE '
        + '         ) a                                                                                                             	'
        + '         GROUP BY SHEET_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE, ORDER_DTE, SUB_DOC_NO, ACCT_CD, CHK_DTE          ';
      SQL.Text := SQL.Text
        + '         UNION ALL                                                                                                         '
        + '         SELECT  A.SHEET_NO,                                                                                               '
        + '                 A.VENDOR,                                                                                                 '
        + '                 A.CHECK_NO,                                                                                               '
        + '                 A.FIS_DTE,                                                                                                '
        + '                 A.DET_REQ_NO,                                                                                             '
        + '                 A.TITLE,                                                                                                  '
        + '                 '''' ORDER_DTE,                                                                                           '
        + '                 (CASE ISNULL(C.CONT_RN,''*'') WHEN ''*'' THEN ''N'' ELSE C.CONT_RN END) SUB_DOC_NO,                       '
        + '                 (CASE A.ACCT_CD WHEN ''' + gsGIACCT_CD + ''' THEN B.ACCT_CD ELSE (CASE A.ACCT_CD WHEN ''612992'' THEN B.ACCT_CD ELSE A.ACCT_CD END) END) ACCT_CD, '
        + '                 ISNULL(SUM(A.C_MONY + A.DELAY_MONY),0) D_MONY,                                                            '
        + '                 ISNULL(SUM(A.C_MONY),0)    C_MONY,                                                                        '
        + '                 ISNULL(SUM(A.DELAY_MONY),0) DELAY_MONY,                                                                   '
        + '                 C.PUTIN_DTE,                                                                                              '
        + '                 MAX(B.ROWNO) ROWNO                                                                                        '
        + '         FROM                                                                                                              '
        + '         (                                                                                                                 '
        + '         SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                                   '
        + '                 VENDOR,                                                                                                   '
        + '                 CHECK_NO,                                                                                                 '
        + '                 FIS_DTE,                                                                                                  '
        + '                 ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                                     '
        + '                 TITLE,                                                                                                    '
        + '                 ACCT_CD,                                                                                                  '
        + '                 0 D_MONY,                                                                                                 '
        + '                 (CASE ACCT_CD WHEN ''' + gsGIACCT_CD + '''  THEN C_MONY ELSE 0 END) C_MONY,                                             '
        + '                 (CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END) DELAY_MONY                                          '
        + '           FROM GCSLIPFT                                                                                                   '
        + '          WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                            '
        + '            AND ACCT_CD IN (''' + gsGIACCT_CD + ''', ''612992'')                                                                         '
        + '            AND SLP_CD IN (''2'')                                                                                          '
        + '            AND LEN(VENDOR) >= 10                                                                                          '
        + '            AND CHECK_NO IS NOT NULL                                                                                       '
        + '            AND CHECK_NO LIKE rtrim('''') + ''%''                                                                          '
        + '            AND C_MONY > 0                                                                                                 '
        + '         ) A,                                                                                                              '
        + '         (                                                                                                                 '
        + '         SELECT  FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO SHEET_NO,                                                   '
        + '                 MAX(ROWNO) ROWNO,                                                                                         '
        + '                 VENDOR,                                                                                                   '
        + '                 CHECK_NO,                                                                                                 '
        + '                 FIS_DTE,                                                                                                  '
        + '                 ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO,                                                                     '
        + '                 TITLE,                                                                                                    '
        + '                 MAX(ACCT_CD) ACCT_CD                                                                                      '
        + '            FROM GCSLIPFT                                                                                                  '
        + '           WHERE FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                           '
        + '             AND ACCT_CD NOT IN (''' + gsGIACCT_CD + ''', ''612992'')                                                                    '
        + '             AND SLP_CD IN (''2'')                                                                                         '
        + '             AND LEN(VENDOR) >= 10                                                                                         '
        + '             AND CHECK_NO IS NOT NULL                                                                                      '
        + '             AND CHECK_NO LIKE rtrim('''') + ''%''                                                                         '
        + '             AND D_MONY > 0                                                                                                '
        + '           GROUP BY FIS_DTE || ''-'' || SLP_CD || ''-'' || BIL_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE            '
        + '         ) B,                                                                                                              '
        + '         GCSLNFET C                                                                                                        '
        + '         WHERE A.FIS_DTE BETWEEN ''' + wSDte + ''' AND ''' + wEDte + '''                                                           '
        + '           AND A.SHEET_NO   = B.SHEET_NO                                                                                   '
        + '           AND A.VENDOR     = B.VENDOR                                                                                     '
        + '           AND A.CHECK_NO   = B.CHECK_NO                                                                                   '
        + '           AND A.FIS_DTE    = B.FIS_DTE                                                                                    '
        + '           AND A.DET_REQ_NO = B.DET_REQ_NO                                                                                 '
        + '           AND A.TITLE      = B.TITLE                                                                                      '
        + '           AND C.SHEET_NO   =* B.SHEET_NO                                                                                  '
        + '           AND C.PUTIN_NO   =* CONVERT(VARCHAR, B.ROWNO)                                                                   '
        + '         GROUP BY A.SHEET_NO, A.VENDOR, A.CHECK_NO, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, A.ACCT_CD, B.ACCT_CD, C.PUTIN_DTE, C.CONT_RN '
        + '     ) A,                                                                                                         	      	'
        + '     (                                                                                                                     '
        + '         SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1                                                         '
        + '           FROM GEVNDIFT                                                                                                   '
        + '          WHERE ISNULL(VALID, ''Y'') != ''N''                                                                              '
        + '     ) B,                                                                                                                  '
        + '       GCCACCTT C,                                                                                                         '
        + '       GCSLNFET D                                                                                                          '
        + ' WHERE A.VENDOR  *= B.BIZSNO                                                                                               '
        + '   AND A.ACCT_CD *= C.ACCT_CD                                                                                              '
        + '   AND D.SHEET_NO =* A.SHEET_NO                                                                                            '
        + '   AND D.PUTIN_NO =* A.DET_REQ_NO                                                                                          '
        + '   AND D.CONT_RN  =* ISNULL(SUBSTRING(A.SUB_DOC_NO,1,1), ''Z'')                                                            '
        + '   AND D.ACCT_CD  =* A.ACCT_CD                                                                                             '
        + ' GROUP BY A.SHEET_NO, B.VENDOR_NM, A.FIS_DTE, A.DET_REQ_NO, A.TITLE, A.ORDER_DTE, A.SUB_DOC_NO, D.CONT_RN, D.FEE, D.FEE_MONY, A.ACCT_CD, C.ACCT_NM, D.YN, A.CHK_DTE '
        + ' ORDER BY A.SHEET_NO 										                                                                            			';
      Open;
      EnableControls;
      First;
    end;

    if CDSet1.RecordCount > 0 then begin
      SumMony;
      SetPayMony;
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
  if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then exit;
  CDSToExcel(CDSet1);
end;

procedure TGC1280S.SumMony;
begin
  // 지출예정금액
  fMony := 0; fDelayMony := 0; fPay := 0; fPay1 := 0; fFee := 0;

  with CDSet1 do begin
    First;

    while not EOF do begin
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
  if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then Exit;

  if MessageDlg('전체 자료의 수수료율을 일괄 세팅하시겠습니까 ?', mtInformation, [mbOk, mbCancel], 0) = mrOk then begin
    try
      ShowWait(113);
      Application.ProcessMessages;
      CDSet1.DisableControls;
      CDSet1.First;
      while not CDSet1.eof do begin
        CDSet1.Edit;

        if CDSet1.FieldByName('CONT_DESC').AsString = '단가계약' then //old - 납품지시
          CDSet1.FieldByName('FEE').Value := StrToFloat(edt_Cont_R.Text);

        if CDSet1.FieldByName('CONT_DESC').AsString = '일반계약' then // old - 수의
          CDSet1.FieldByName('FEE').Value := StrToFloat(edt_Cont_N.Text);

        CDSet1.FieldByName('FEE_MONY').AsFloat :=
          Trunc((CDSet1.FieldByName('C_MONY').AsFloat *
          CDSet1.FieldByName('FEE').AsFloat) / 100);

        CDSet1.Post;
        CDSet1.Next;
      end;
      CDSet1.EnableControls;
      CDSet1.First;

    finally
      HideWait;
    end;
  end
  else Abort;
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
  Application.CreateForm(TGC1280S1,GC1280S1);
  GC1280S1.CDSet1.CloneCursor(CDSet1,False);
  GC1280S1.QuickRep1.Preview;
 }
end;

procedure TGC1280S.BitBtnSavClick(Sender: TObject);
var
  rc: LongInt;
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
  if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then CDSet1.Post;

  try
    // 저장이 완료되었다는 화면을 띄운다.
    ShowWait(003);
    Application.ProcessMessages;

    // 총 처리건수
    Rows := CDSet1.RecordCount;
    //메모리를 할당한다.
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
    with CDSet1 do begin
      while not eof do begin
        if FieldByName('FLAG').AsString <> 'U' then begin
          Next;
          Continue;
        end;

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
    rc := gca_p_saveGCSLNFEE(i,
      vSHEET_NO,
      vPUTIN_NO,
      vCONT_RN,
      vACCT_CD,
      vFEE,
      vFEE_MONY,
      vYN);

    if rc > 0 then MessageDlg('저장이 완료되었습니다.', mtInformation, [mbOk], 0);

  finally
    VarClear(vROWNO);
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
  if DBGrid1.SelectedIndex = 0 then begin
    CDSet1.Edit;
    if CDSet1.FieldByName('YN').AsString = 'N' then CDSet1.FieldByName('YN').Value := 'Y'
    else CDSet1.FieldByName('YN').Value := 'N';
    CDSet1.Post;
  end;
end;

procedure TGC1280S.bbt_AllClick(Sender: TObject);
begin
  if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then Exit;

  if MessageDlg('전체 자료를 일괄 세팅하시겠습니까 ?',
    mtInformation, [mbOk, mbCancel], 0) = mrOk then begin
    try
      ShowWait(113);
      Application.ProcessMessages;

      CDSet1.DisableControls;
      CDSet1.First;
      while not CDSet1.eof do begin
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
  else Abort;
end;

procedure TGC1280S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;
    PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
    PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
  end;
end;

procedure TGC1280S.CDSet1AfterEdit(DataSet: TDataSet);
begin
  if CDSet1.FieldByName('FLAG').AsString = ' ' then CDSet1.FieldByName('FLAG').AsString := 'U';
end;

end.
