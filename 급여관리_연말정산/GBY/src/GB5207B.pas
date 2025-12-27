unit GB5207B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB, StdCtrls;

type
  TGB5207R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel62: TQRLabel;
    QRLabel63: TQRLabel;
    QRLabel64: TQRLabel;
    QRLabel65: TQRLabel;
    rpt_SSN: TQRLabel;
    rpt_ADDR: TQRLabel;
    QRLabel66: TQRLabel;
    QRLabel67: TQRLabel;
    QRShape30: TQRShape;
    QRShape19: TQRShape;
    QRLabel2: TQRLabel;
    rpt_NM: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel37: TQRLabel;
    QRLabel38: TQRLabel;
    QRShape37: TQRShape;
    QRShape38: TQRShape;
    QRLabel1: TQRLabel;
    QRShape39: TQRShape;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel39: TQRLabel;
    QRShape1: TQRShape;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel68: TQRLabel;
    QRLabel69: TQRLabel;
    QRLabel70: TQRLabel;
    QRLabel71: TQRLabel;
    QRLabel72: TQRLabel;
    QRLabel73: TQRLabel;
    QRLabel74: TQRLabel;
    QRLabel75: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel76: TQRLabel;
    QRLabel77: TQRLabel;
    QRLabel78: TQRLabel;
    QRLabel79: TQRLabel;
    QRLabel81: TQRLabel;
    QRLabel80: TQRLabel;
    QRLabel82: TQRLabel;
    QRLabel83: TQRLabel;
    QRLabel84: TQRLabel;
    QRLabel85: TQRLabel;
    QRLabel86: TQRLabel;
    QRLabel87: TQRLabel;
    QRLabel88: TQRLabel;
    QRLabel89: TQRLabel;
    QRLabel90: TQRLabel;
    QRLabel91: TQRLabel;
    QRShape110: TQRShape;
    QRLabel166: TQRLabel;
    QRLabel167: TQRLabel;
    QRLabel168: TQRLabel;
    pnm_00: TQRLabel;
    tmp0_Y1: TQRLabel;
    tmp0_N1: TQRLabel;
    tmp0_Y2: TQRLabel;
    tmp0_N2: TQRLabel;
    tmp0_Y3: TQRLabel;
    tmp0_N3: TQRLabel;
    tmp0_Y4: TQRLabel;
    tmp0_Y5: TQRLabel;
    tmp0_N5: TQRLabel;
    ssn00: TQRLabel;
    ssn01: TQRLabel;
    QRLabel152: TQRLabel;
    QRShape147: TQRShape;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel23: TQRLabel;
    gcd0: TQRLabel;
    tmp0_N4: TQRLabel;
    tmp0_Y6: TQRLabel;
    tmp0_N6: TQRLabel;
    tmp0_Y7: TQRLabel;
    tmp0_N7: TQRLabel;
    tmp0_Y8: TQRLabel;
    tmp0_N8: TQRLabel;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape20: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRLabel24: TQRLabel;
    QRShape24: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape121: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape113: TQRShape;
    QRShape129: TQRShape;
    QRShape122: TQRShape;
    QRShape132: TQRShape;
    QRShape133: TQRShape;
    QRShape134: TQRShape;
    QRShape135: TQRShape;
    QRShape16: TQRShape;
    QRShape136: TQRShape;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel92: TQRLabel;
    QRLabel93: TQRLabel;
    QRLabel94: TQRLabel;
    QRLabel95: TQRLabel;
    QRShape206: TQRShape;
    QRShape35: TQRShape;
    QRShape36: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRLabel96: TQRLabel;
    QRLabel97: TQRLabel;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    gcd1: TQRLabel;
    pnm_01: TQRLabel;
    ssn10: TQRLabel;
    ssn11: TQRLabel;
    QRLabel102: TQRLabel;
    tmp1_Y1: TQRLabel;
    tmp1_N1: TQRLabel;
    tmp1_Y2: TQRLabel;
    tmp1_N2: TQRLabel;
    tmp1_Y3: TQRLabel;
    tmp1_N3: TQRLabel;
    tmp1_Y4: TQRLabel;
    tmp1_Y5: TQRLabel;
    tmp1_N5: TQRLabel;
    tmp1_Y6: TQRLabel;
    tmp1_N6: TQRLabel;
    tmp1_Y7: TQRLabel;
    tmp1_N7: TQRLabel;
    tmp1_Y8: TQRLabel;
    tmp1_N8: TQRLabel;
    gcd2: TQRLabel;
    pnm_02: TQRLabel;
    ssn20: TQRLabel;
    ssn21: TQRLabel;
    QRLabel122: TQRLabel;
    tmp2_Y1: TQRLabel;
    tmp2_N1: TQRLabel;
    tmp2_Y2: TQRLabel;
    tmp2_N2: TQRLabel;
    tmp2_Y3: TQRLabel;
    tmp2_N3: TQRLabel;
    tmp2_Y4: TQRLabel;
    tmp2_Y5: TQRLabel;
    tmp2_N5: TQRLabel;
    tmp2_Y6: TQRLabel;
    tmp2_N6: TQRLabel;
    tmp2_Y7: TQRLabel;
    tmp2_N7: TQRLabel;
    tmp2_Y8: TQRLabel;
    tmp2_N8: TQRLabel;
    gcd3: TQRLabel;
    pnm_03: TQRLabel;
    ssn30: TQRLabel;
    ssn31: TQRLabel;
    QRLabel142: TQRLabel;
    tmp3_Y1: TQRLabel;
    tmp3_N1: TQRLabel;
    tmp3_Y2: TQRLabel;
    tmp3_N2: TQRLabel;
    tmp3_Y3: TQRLabel;
    tmp3_N3: TQRLabel;
    tmp3_Y4: TQRLabel;
    tmp3_Y5: TQRLabel;
    tmp3_N5: TQRLabel;
    tmp3_Y6: TQRLabel;
    tmp3_N6: TQRLabel;
    tmp3_Y7: TQRLabel;
    tmp3_N7: TQRLabel;
    tmp3_Y8: TQRLabel;
    tmp3_N8: TQRLabel;
    gcd4: TQRLabel;
    pnm_04: TQRLabel;
    ssn40: TQRLabel;
    ssn41: TQRLabel;
    QRLabel163: TQRLabel;
    tmp4_Y1: TQRLabel;
    tmp4_N1: TQRLabel;
    tmp4_Y2: TQRLabel;
    tmp4_N2: TQRLabel;
    tmp4_Y3: TQRLabel;
    tmp4_N3: TQRLabel;
    tmp4_Y4: TQRLabel;
    tmp4_Y5: TQRLabel;
    tmp4_N5: TQRLabel;
    tmp4_Y6: TQRLabel;
    tmp4_N6: TQRLabel;
    tmp4_Y7: TQRLabel;
    tmp4_N7: TQRLabel;
    tmp4_Y8: TQRLabel;
    tmp4_N8: TQRLabel;
    gcd5: TQRLabel;
    pnm_05: TQRLabel;
    ssn50: TQRLabel;
    ssn51: TQRLabel;
    QRLabel186: TQRLabel;
    tmp5_Y1: TQRLabel;
    tmp5_N1: TQRLabel;
    tmp5_Y2: TQRLabel;
    tmp5_N2: TQRLabel;
    tmp5_Y3: TQRLabel;
    tmp5_N3: TQRLabel;
    tmp5_Y4: TQRLabel;
    tmp5_Y5: TQRLabel;
    tmp5_N5: TQRLabel;
    tmp5_Y6: TQRLabel;
    tmp5_N6: TQRLabel;
    tmp5_Y7: TQRLabel;
    tmp5_N7: TQRLabel;
    tmp5_Y8: TQRLabel;
    tmp5_N8: TQRLabel;
    QRLabel129: TQRLabel;
    tmp6_Y1: TQRLabel;
    tmp6_N1: TQRLabel;
    tmp6_Y2: TQRLabel;
    tmp6_N2: TQRLabel;
    tmp6_Y3: TQRLabel;
    tmp6_N3: TQRLabel;
    tmp6_Y4: TQRLabel;
    tmp6_Y5: TQRLabel;
    tmp6_N5: TQRLabel;
    tmp6_Y6: TQRLabel;
    tmp6_N6: TQRLabel;
    tmp6_Y7: TQRLabel;
    tmp6_N7: TQRLabel;
    tmp6_Y8: TQRLabel;
    tmp6_N8: TQRLabel;
    QRShape13: TQRShape;
    QRLabel98: TQRLabel;
    QRShape25: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRLabel44: TQRLabel;
    QRLabel61: TQRLabel;
    QRLabel99: TQRLabel;
    QRLabel100: TQRLabel;
    QRShape47: TQRShape;
    QRShape26: TQRShape;
    QRShape48: TQRShape;
    QRLabel101: TQRLabel;
    QRLabel103: TQRLabel;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape52: TQRShape;
    QRShape51: TQRShape;
    QRLabel104: TQRLabel;
    QRLabel105: TQRLabel;
    QRLabel106: TQRLabel;
    QRLabel107: TQRLabel;
    QRLabel108: TQRLabel;
    QRLabel109: TQRLabel;
    QRLabel110: TQRLabel;
    QRLabel111: TQRLabel;
    QRLabel112: TQRLabel;
    QRLabel113: TQRLabel;
    QRLabel114: TQRLabel;
    QRLabel115: TQRLabel;
    QRShape53: TQRShape;
    QRLabel116: TQRLabel;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRShape60: TQRShape;
    QRLabel117: TQRLabel;
    QRLabel118: TQRLabel;
    QRLabel119: TQRLabel;
    QRLabel120: TQRLabel;
    QRLabel121: TQRLabel;
    QRLabel123: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel49: TQRLabel;
    QRLabel50: TQRLabel;
    QRLabel51: TQRLabel;
    QRLabel52: TQRLabel;
    QRLabel53: TQRLabel;
    RPT_PAY_TOT: TQRDBText;
    RPT_PAY_10: TQRDBText;
    RPT_CARD_10: TQRDBText;
    RPT_G_CARD: TQRDBText;
    RPT_G_CARDG: TQRDBText;
    RPT_CARD_SIGN: TQRDBText;
    QRShape14: TQRShape;
    QRLabel27: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel28: TQRLabel;
    rpt_NM3: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel54: TQRLabel;
    QRLabel55: TQRLabel;
    QRLabel56: TQRLabel;
    QRLabel57: TQRLabel;
      procedure QRBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5207R: TGB5207R;

implementation

uses GBDMT;

{$R *.dfm}

procedure TGB5207R.QRBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);

var
   aq01, aq00, aq03, aq04: TADOQuery;
   aq21, aq10, aq31, aq20, aq41, aq30, aq51, aq40, aq61: TADOQuery;
   aqGB: TADOQuery;
   aq11: TADOQuery;
   inx: Integer;
begin
   aq01 := TADOQuery.Create(Application);
   aq00 := TADOQuery.Create(Application);
   aq11 := TADOQuery.Create(Application);
   aq21 := TADOQuery.Create(Application);
   aq10 := TADOQuery.Create(Application);
   aq31 := TADOQuery.Create(Application);
   aq20 := TADOQuery.Create(Application);
   aq41 := TADOQuery.Create(Application);
   aq30 := TADOQuery.Create(Application);
   aq51 := TADOQuery.Create(Application);
   aq40 := TADOQuery.Create(Application);
   aq61 := TADOQuery.Create(Application);
   aqGB := TADOQuery.Create(Application);

   //  aq03 := TADOQuery.Create(Application);
   //  aq04 := TADOQuery.Create(Application);
   aq01.Connection := GBDMS.ADOConnection1;
   aq00.Connection := GBDMS.ADOConnection1;
   aq11.Connection := GBDMS.ADOConnection1;
   aq21.Connection := GBDMS.ADOConnection1;
   aq10.Connection := GBDMS.ADOConnection1;
   aq31.Connection := GBDMS.ADOConnection1;
   aq20.Connection := GBDMS.ADOConnection1;
   aq41.Connection := GBDMS.ADOConnection1;
   aq30.Connection := GBDMS.ADOConnection1;
   aq51.Connection := GBDMS.ADOConnection1;
   aq40.Connection := GBDMS.ADOConnection1;
   aq61.Connection := GBDMS.ADOConnection1;
   aqGB.Connection := GBDMS.ADOConnection1;


   // 가족내역
   aq00.SQL.Text := 'SELECT *, '
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD '
      + #13 + 'FROM GBYFAMLLY '
      + #13 + 'WHERE YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel36.Caption)) + ' '
      + #13 + 'AND VCARD_YN = ''Y'''
      //      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '
//      + #13 + 'GROUP BY ID, YEAR'
      + #13 + 'ORDER BY FAMLY_CD';

   // 신용카드 내역.
   aq01.SQL.Text := 'SELECT CCD, FAMIL_CLS, NAME,SSN,SUM(TSUM) TSUM ,SUM(ASUM) ASUM,SUM(BSUM) BSUM,SUM(CSUM) CSUM, SUM(FSUM) FSUM, SUM(DSUM) DSUM, SUM(ESUM) ESUM, REPORT_YN'
      + #13 + ' FROM ( '
//      + #13 + 'SELECT C.CCD, C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT-ADJMT_DAMT-ADJMT_OAMT) TSUM,SUM(ADJMT_AMT-ADJMT_OAMT) ASUM, 0 BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, SUM(ADJMT_OAMT) DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + 'SELECT C.CCD, C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT-ADJMT_DAMT) TSUM,SUM(ADJMT_AMT) ASUM, 0 BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, SUM(ADJMT_OAMT) DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + '      (SELECT CCD,  CODNAME FROM CCCODEST'
      + #13 + '            WHERE CODEGUBN = ''012'') C'
      + #13 + '   WHERE A.ID = B.ID '
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel36.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.SSN = B.SSN'
      + #13 + 'AND B.FAMLY_CD = C.CCD'
      + #13 + 'AND B.VCARD_YN = ''Y'''
      + #13 + 'AND  CARD_CLS < ''C'' '
      + #13 + 'GROUP BY C.CCD, C.CODNAME ,B.NM,A.SSN, REPORT_YN'
      + #13 + 'UNION ALL'
//      + #13 + 'SELECT C.CCD, C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT-ADJMT_DAMT-ADJMT_OAMT) TSUM,0 ASUM,SUM(ADJMT_AMT-ADJMT_OAMT) BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, SUM(ADJMT_OAMT) ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + 'SELECT C.CCD, C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT-ADJMT_DAMT) TSUM,0 ASUM,SUM(ADJMT_AMT) BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, SUM(ADJMT_OAMT) ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + '      (SELECT CCD,  CODNAME FROM CCCODEST'
      + #13 + '            WHERE CODEGUBN = ''012'') C'
      + #13 + '   WHERE A.ID = B.ID '
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel36.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.SSN = B.SSN'
      + #13 + 'AND B.FAMLY_CD = C.CCD'
      + #13 + 'AND B.VCARD_YN = ''Y'''
      + #13 + 'AND  CARD_CLS = ''D0'' '
      + #13 + 'GROUP BY C.CCD, C.CODNAME ,B.NM,A.SSN, REPORT_YN'
      + #13 + 'UNION ALL'
//      + #13 + 'SELECT C.CCD, C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT-ADJMT_DAMT-ADJMT_OAMT) TSUM,0 ASUM,0 BSUM,SUM(ADJMT_AMT-ADJMT_OAMT) CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + 'SELECT C.CCD, C.CODNAME FAMIL_CLS,B.NM NAME,A.SSN SSN,SUM(ADJMT_AMT-ADJMT_DAMT) TSUM,0 ASUM,0 BSUM,SUM(ADJMT_AMT) CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + '      (SELECT CCD,  CODNAME FROM CCCODEST'
      + #13 + '            WHERE CODEGUBN = ''012'') C'
      + #13 + '   WHERE A.ID = B.ID '
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel36.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.SSN = B.SSN'
      + #13 + 'AND B.FAMLY_CD = C.CCD'
      + #13 + 'AND B.VCARD_YN = ''Y'''
      + #13 + 'AND  CARD_CLS = ''C0'' '
      + #13 + 'GROUP BY C.CCD, C.CODNAME ,B.NM,A.SSN, REPORT_YN'
      + #13 + ') PP GROUP BY CCD, FAMIL_CLS ,NAME,SSN, REPORT_YN '
      + #13 + '  ORDER BY CCD, SSN, REPORT_YN DESC ' ;


   // 신용카드 합계 내역.
   aq11.SQL.Text := 'SELECT ID,SUM(TSUM) TSUM ,SUM(ASUM) ASUM,SUM(BSUM) BSUM,SUM(CSUM) CSUM, SUM(FSUM) FSUM, SUM(DSUM) DSUM, SUM(ESUM) ESUM, REPORT_YN'
      + #13 + ' FROM ( '
//      + #13 + 'SELECT A.ID,SUM(ADJMT_AMT-ADJMT_DAMT-ADJMT_OAMT) TSUM,SUM(ADJMT_AMT-ADJMT_OAMT) ASUM, 0 BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, SUM(ADJMT_OAMT) DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + 'SELECT A.ID,SUM(ADJMT_AMT-ADJMT_DAMT) TSUM,SUM(ADJMT_AMT) ASUM, 0 BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, SUM(ADJMT_OAMT) DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + '      (SELECT CCD,  CODNAME FROM CCCODEST'
      + #13 + '            WHERE CODEGUBN = ''012'') C'
      + #13 + '   WHERE A.ID = B.ID '
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel36.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.SSN = B.SSN'
      + #13 + 'AND B.FAMLY_CD = C.CCD'
      + #13 + 'AND B.VCARD_YN = ''Y'''
      + #13 + 'AND  CARD_CLS < ''C'' '
      + #13 + 'GROUP BY A.ID, REPORT_YN'
      + #13 + 'UNION ALL'
//      + #13 + 'SELECT A.ID,SUM(ADJMT_AMT-ADJMT_DAMT-ADJMT_OAMT) TSUM,0 ASUM,SUM(ADJMT_AMT-ADJMT_OAMT) BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, SUM(ADJMT_OAMT) ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + 'SELECT A.ID,SUM(ADJMT_AMT-ADJMT_DAMT) TSUM,0 ASUM,SUM(ADJMT_AMT) BSUM,0 CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, SUM(ADJMT_OAMT) ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + '      (SELECT CCD,  CODNAME FROM CCCODEST'
      + #13 + '            WHERE CODEGUBN = ''012'') C'
      + #13 + '   WHERE A.ID = B.ID '
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel36.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.SSN = B.SSN'
      + #13 + 'AND B.FAMLY_CD = C.CCD'
      + #13 + 'AND B.VCARD_YN = ''Y'''
      + #13 + 'AND  CARD_CLS = ''D0'' '
      + #13 + 'GROUP BY A.ID, REPORT_YN'
      + #13 + 'UNION ALL'
//      + #13 + 'SELECT A.ID,SUM(ADJMT_AMT-ADJMT_DAMT-ADJMT_OAMT) TSUM,0 ASUM,0 BSUM,SUM(ADJMT_AMT-ADJMT_OAMT) CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + 'SELECT A.ID,SUM(ADJMT_AMT-ADJMT_DAMT) TSUM,0 ASUM,0 BSUM,SUM(ADJMT_AMT) CSUM, SUM(ADJMT_DAMT) FSUM, 0 DSUM, 0 ESUM, REPORT_YN FROM GBYRADJT_CARD A,GBYFAMLLY B,'
      + #13 + '      (SELECT CCD,  CODNAME FROM CCCODEST'
      + #13 + '            WHERE CODEGUBN = ''012'') C'
      + #13 + '   WHERE A.ID = B.ID '
      + #13 + 'AND A.ID = ' + QuotedStr(Trim(QRLabel36.Caption)) + ' '
      + #13 + 'AND A.ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + 'AND A.SSN = B.SSN'
      + #13 + 'AND B.FAMLY_CD = C.CCD'
      + #13 + 'AND B.VCARD_YN = ''Y'''
      + #13 + 'AND  CARD_CLS = ''C0'' '
      + #13 + 'GROUP BY A.ID, REPORT_YN'
      + #13 + ') PP GROUP BY ID, REPORT_YN '
      + #13 + '  ORDER BY ID, REPORT_YN DESC ' ;


//      + #13 + 'WHERE YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
//      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      //      + #13 + '  AND ID = ' + QuotedStr(CDSet1.FieldByName('ID').AsString) + ' '


{
      // 카드비 Total 금액
   aq41.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS <> ''D0'''
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 카드비 가족별 지급내역
   aq30.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT) END GBYRADJT_CARD,'
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD'
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS <> ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 현금영수증 Total 금액
   aq51.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) CARD_SUM FROM GBYRADJT_CARD'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND CARD_CLS = ''D0'''
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';

   // 현금영수증 가족별 지급내역
   aq40.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT) END GBYRADJT_CARD,'
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''5'' WHEN ''22'' THEN ''5'' WHEN ''32'' THEN ''5'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''5'''
      + #13 + '              WHEN ''80'' THEN ''5'' WHEN ''81'' THEN ''5'' WHEN ''82'' THEN ''5'' ELSE ''6'' END CCD'
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(Trim(QRLabel129.Caption)) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(Trim(QRLabel4.Caption)) + ' '
      + #13 + '  AND A.CARD_CLS = ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
}


   aq00.Open;
   aq01.Open;
   aq11.Open;


   tmp6_Y1.Caption := '';
   tmp6_Y2.Caption := '';
   tmp6_Y3.Caption := '';
   tmp6_Y4.Caption := '';
   tmp6_Y5.Caption := '';
   tmp6_Y6.Caption := '';
   tmp6_Y7.Caption := '';
   tmp6_Y8.Caption := '';

   tmp6_N1.Caption := '';
   tmp6_N2.Caption := '';
   tmp6_N3.Caption := '';
//   tmp6_N4.Caption := '';
   tmp6_N5.Caption := '';
   tmp6_N6.Caption := '';
   tmp6_N7.Caption := '';
   tmp6_N8.Caption := '';

   if not aq00.Eof then
   begin
      gcd0.Caption := aq01.FieldByName('FAMIL_CLS').AsString;
      pnm_00.Caption := aq01.FieldByName('NAME').AsString;
      ssn00.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn01.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';

      if not aq11.Eof then
      begin
         if (aq11.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp6_Y1.Caption := FormatFloat('###,###', aq11.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp6_Y2.Caption := FormatFloat('###,###', aq11.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp6_Y3.Caption := FormatFloat('###,###', aq11.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp6_Y4.Caption := FormatFloat('###,###', aq11.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp6_Y5.Caption := FormatFloat('###,###', aq11.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp6_Y6.Caption := FormatFloat('###,###', aq11.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp6_Y7.Caption := FormatFloat('###,###', aq11.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp6_Y8.Caption := FormatFloat('###,###', aq11.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq11.Next;
         end
         else
         begin
            tmp6_Y1.Caption := '';
            tmp6_Y2.Caption := '';
            tmp6_Y3.Caption := '';
            tmp6_Y4.Caption := '';
            tmp6_Y5.Caption := '';
            tmp6_Y6.Caption := '';
            tmp6_Y7.Caption := '';
            tmp6_Y8.Caption := '';
         end;
         if (aq11.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp6_N1.Caption := FormatFloat('###,###', aq11.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp6_N2.Caption := FormatFloat('###,###', aq11.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp6_N3.Caption := FormatFloat('###,###', aq11.FieldByName('CSUM').AsInteger); // 학원비지로납부액
   //       tmp6_N4.Caption := FormatFloat('###,###', aq11.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp6_N5.Caption := FormatFloat('###,###', aq11.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp6_N6.Caption := FormatFloat('###,###', aq11.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp6_N7.Caption := FormatFloat('###,###', aq11.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp6_N8.Caption := FormatFloat('###,###', aq11.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq11.Next;            
         end
         else
         begin
            tmp6_N1.Caption := '';
            tmp6_N2.Caption := '';
            tmp6_N3.Caption := '';
            tmp6_N5.Caption := '';
            tmp6_N6.Caption := '';
            tmp6_N7.Caption := '';
            tmp6_N8.Caption := '';
         end;
      end;


      if not aq01.Eof then
      begin
         // 본인 카드사용 총액(사업관련비용, 의료비 지출 비용 제외)
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp0_Y2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp0_Y3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp0_Y4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp0_Y5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp0_Y6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp0_Y7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp0_Y8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp0_Y1.Caption := '';
            tmp0_Y2.Caption := '';
            tmp0_Y3.Caption := '';
            tmp0_Y4.Caption := '';
            tmp0_Y5.Caption := '';
            tmp0_Y6.Caption := '';
            tmp0_Y7.Caption := '';
            tmp0_Y8.Caption := '';
         end;
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp0_N2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp0_N3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp0_N4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp0_N5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp0_N6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp0_N7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp0_N8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp0_N1.Caption := '';
            tmp0_N2.Caption := '';
            tmp0_N3.Caption := '';
            tmp0_N4.Caption := '';
            tmp0_N5.Caption := '';
            tmp0_N6.Caption := '';
            tmp0_N7.Caption := '';
            tmp0_N8.Caption := '';
         end;
      end;
      aq00.Next;
   end
   else
   begin
      gcd0.Caption := '';
      pnm_00.Caption := '';
      ssn00.Caption := '';
      ssn01.Caption := '';
      tmp0_Y1.Caption := '';
      tmp0_Y2.Caption := '';
      tmp0_Y3.Caption := '';
      tmp0_Y4.Caption := '';
      tmp0_Y5.Caption := '';
      tmp0_Y6.Caption := '';
      tmp0_Y7.Caption := '';
      tmp0_Y8.Caption := '';
      tmp0_N1.Caption := '';
      tmp0_N2.Caption := '';
      tmp0_N3.Caption := '';
      tmp0_N4.Caption := '';
      tmp0_N5.Caption := '';
      tmp0_N6.Caption := '';
      tmp0_N7.Caption := '';
      tmp0_N8.Caption := '';
   end;


   if not aq00.Eof then
   begin
      gcd1.Caption := aq01.FieldByName('FAMIL_CLS').AsString;
      pnm_01.Caption := aq01.FieldByName('NAME').AsString;
      ssn10.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn11.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      if not aq01.Eof then
      begin
         // 가족1 카드사용 총액(사업관련비용, 의료비 지출 비용 제외)
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp1_Y2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp1_Y3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp1_Y4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp1_Y5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp1_Y6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp1_Y7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp1_Y8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp1_Y1.Caption := '';
            tmp1_Y2.Caption := '';
            tmp1_Y3.Caption := '';
            tmp1_Y4.Caption := '';
            tmp1_Y5.Caption := '';
            tmp1_Y6.Caption := '';
            tmp1_Y7.Caption := '';
            tmp1_Y8.Caption := '';
         end;
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp1_N2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp1_N3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            //tmp1_N4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp1_N5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp1_N6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp1_N7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp1_N8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp1_N1.Caption := '';
            tmp1_N2.Caption := '';
            tmp1_N3.Caption := '';
            //tmp1_N4.Caption := '';
            tmp1_N5.Caption := '';
            tmp1_N6.Caption := '';
            tmp1_N7.Caption := '';
            tmp1_N8.Caption := '';
         end;
      end;
      aq00.Next;
   end
   else
   begin
      gcd1.Caption := '';
      pnm_01.Caption := '';
      ssn10.Caption := '';
      ssn11.Caption := '';
      tmp1_Y1.Caption := '';
      tmp1_Y2.Caption := '';
      tmp1_Y3.Caption := '';
      tmp1_Y4.Caption := '';
      tmp1_Y5.Caption := '';
      tmp1_Y6.Caption := '';
      tmp1_Y7.Caption := '';
      tmp1_Y8.Caption := '';
      tmp1_N1.Caption := '';
      tmp1_N2.Caption := '';
      tmp1_N3.Caption := '';
//      tmp1_N4.Caption := '';
      tmp1_N5.Caption := '';
      tmp1_N6.Caption := '';
      tmp1_N7.Caption := '';
      tmp1_N8.Caption := '';
   end;


   if not aq00.Eof then
   begin
      gcd2.Caption := aq01.FieldByName('FAMIL_CLS').AsString;
      pnm_02.Caption := aq01.FieldByName('NAME').AsString;
      ssn20.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn21.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      if not aq01.Eof then
      begin
         // 가족2 카드사용 총액(사업관련비용, 의료비 지출 비용 제외)
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp2_Y2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp2_Y3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp2_Y4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp2_Y5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp2_Y6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp2_Y7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp2_Y8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp2_Y1.Caption := '';
            tmp2_Y2.Caption := '';
            tmp2_Y3.Caption := '';
            tmp2_Y4.Caption := '';
            tmp2_Y5.Caption := '';
            tmp2_Y6.Caption := '';
            tmp2_Y7.Caption := '';
            tmp2_Y8.Caption := '';
         end;
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp2_N2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp2_N3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
//            tmp2_N4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp2_N5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp2_N6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp2_N7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp2_N8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp2_N1.Caption := '';
            tmp2_N2.Caption := '';
            tmp2_N3.Caption := '';
//            tmp2_N4.Caption := '';
            tmp2_N5.Caption := '';
            tmp2_N6.Caption := '';
            tmp2_N7.Caption := '';
            tmp2_N8.Caption := '';
         end;
      end;
      aq00.Next;
   end
   else
   begin
      gcd2.Caption := '';
      pnm_02.Caption := '';
      ssn20.Caption := '';
      ssn21.Caption := '';
      tmp2_Y1.Caption := '';
      tmp2_Y2.Caption := '';
      tmp2_Y3.Caption := '';
      tmp2_Y4.Caption := '';
      tmp2_Y5.Caption := '';
      tmp2_Y6.Caption := '';
      tmp2_Y7.Caption := '';
      tmp2_Y8.Caption := '';
      tmp2_N1.Caption := '';
      tmp2_N2.Caption := '';
      tmp2_N3.Caption := '';
//      tmp2_N4.Caption := '';
      tmp2_N5.Caption := '';
      tmp2_N6.Caption := '';
      tmp2_N7.Caption := '';
      tmp2_N8.Caption := '';
   end;



   if not aq00.Eof then
   begin
      gcd3.Caption := aq01.FieldByName('FAMIL_CLS').AsString;
      pnm_03.Caption := aq01.FieldByName('NAME').AsString;
      ssn30.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn31.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      if not aq01.Eof then
      begin
         // 가족3 카드사용 총액(사업관련비용, 의료비 지출 비용 제외)
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp3_Y2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp3_Y3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp3_Y4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp3_Y5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp3_Y6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp3_Y7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp3_Y8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp3_Y1.Caption := '';
            tmp3_Y2.Caption := '';
            tmp3_Y3.Caption := '';
            tmp3_Y4.Caption := '';
            tmp3_Y5.Caption := '';
            tmp3_Y6.Caption := '';
            tmp3_Y7.Caption := '';
            tmp3_Y8.Caption := '';
         end;
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp3_N2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp3_N3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
//            tmp3_N4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp3_N5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp3_N6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp3_N7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp3_N8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp3_N1.Caption := '';
            tmp3_N2.Caption := '';
            tmp3_N3.Caption := '';
//            tmp3_N4.Caption := '';
            tmp3_N5.Caption := '';
            tmp3_N6.Caption := '';
            tmp3_N7.Caption := '';
            tmp3_N8.Caption := '';
         end;
      end;
      aq00.Next;
   end
   else
   begin
      gcd3.Caption := '';
      pnm_03.Caption := '';
      ssn30.Caption := '';
      ssn31.Caption := '';
      tmp3_Y1.Caption := '';
      tmp3_Y2.Caption := '';
      tmp3_Y3.Caption := '';
      tmp3_Y4.Caption := '';
      tmp3_Y5.Caption := '';
      tmp3_Y6.Caption := '';
      tmp3_Y7.Caption := '';
      tmp3_Y8.Caption := '';
      tmp3_N1.Caption := '';
      tmp3_N2.Caption := '';
      tmp3_N3.Caption := '';
//      tmp3_N4.Caption := '';
      tmp3_N5.Caption := '';
      tmp3_N6.Caption := '';
      tmp3_N7.Caption := '';
      tmp3_N8.Caption := '';
   end;



   if not aq00.Eof then
   begin
      gcd4.Caption := aq01.FieldByName('FAMIL_CLS').AsString;
      pnm_04.Caption := aq01.FieldByName('NAME').AsString;
      ssn40.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn41.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      if not aq01.Eof then
      begin
         // 가족4 카드사용 총액(사업관련비용, 의료비 지출 비용 제외)
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp4_Y2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp4_Y3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp4_Y4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp4_Y5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp4_Y6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp4_Y7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp4_Y8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp4_Y1.Caption := '';
            tmp4_Y2.Caption := '';
            tmp4_Y3.Caption := '';
            tmp4_Y4.Caption := '';
            tmp4_Y5.Caption := '';
            tmp4_Y6.Caption := '';
            tmp4_Y7.Caption := '';
            tmp4_Y8.Caption := '';
         end;
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp4_N2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp4_N3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
//            tmp4_N4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp4_N5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp4_N6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp4_N7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp4_N8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp4_N1.Caption := '';
            tmp4_N2.Caption := '';
            tmp4_N3.Caption := '';
//            tmp4_N4.Caption := '';
            tmp4_N5.Caption := '';
            tmp4_N6.Caption := '';
            tmp4_N7.Caption := '';
            tmp4_N8.Caption := '';
         end;
      end;
      aq00.Next;
   end
   else
   begin
      gcd4.Caption := '';
      pnm_04.Caption := '';
      ssn40.Caption := '';
      ssn41.Caption := '';
      tmp4_Y1.Caption := '';
      tmp4_Y2.Caption := '';
      tmp4_Y3.Caption := '';
      tmp4_Y4.Caption := '';
      tmp4_Y5.Caption := '';
      tmp4_Y6.Caption := '';
      tmp4_Y7.Caption := '';
      tmp4_Y8.Caption := '';
      tmp4_N1.Caption := '';
      tmp4_N2.Caption := '';
      tmp4_N3.Caption := '';
//      tmp4_N4.Caption := '';
      tmp4_N5.Caption := '';
      tmp4_N6.Caption := '';
      tmp4_N7.Caption := '';
      tmp4_N8.Caption := '';
   end;



   if not aq00.Eof then
   begin
      gcd5.Caption := aq01.FieldByName('FAMIL_CLS').AsString;
      pnm_05.Caption := aq01.FieldByName('NAME').AsString;
      ssn50.Caption := Copy(aq01.FieldByName('SSN').AsString, 1, 6); //Values.fieldby        '100';
      ssn51.Caption := Copy(aq01.FieldByName('SSN').AsString, 7, 7); //Values.fieldby        '100';
      if not aq01.Eof then
      begin
         // 가족5 카드사용 총액(사업관련비용, 의료비 지출 비용 제외)
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp5_Y1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp5_Y2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp5_Y3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
            tmp5_Y4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp5_Y5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp5_Y6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp5_Y7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp5_Y8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp5_Y1.Caption := '';
            tmp5_Y2.Caption := '';
            tmp5_Y3.Caption := '';
            tmp5_Y4.Caption := '';
            tmp5_Y5.Caption := '';
            tmp5_Y6.Caption := '';
            tmp5_Y7.Caption := '';
            tmp5_Y8.Caption := '';
         end;
         if (aq00.FieldByName('SSN').AsString = aq01.FieldByName('SSN').AsString) and (aq01.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp5_N1.Caption := FormatFloat('###,###', aq01.FieldByName('TSUM').AsInteger); // 신용카드 + 현금영수증 + 학원비 지로 납부액 - 사업관련비용 - 의료비
            tmp5_N2.Caption := FormatFloat('###,###', aq01.FieldByName('ASUM').AsInteger); // 신용카드 사용액
            tmp5_N3.Caption := FormatFloat('###,###', aq01.FieldByName('CSUM').AsInteger); // 학원비지로납부액
//            tmp5_N4.Caption := FormatFloat('###,###', aq01.FieldByName('BSUM').AsInteger); // 현금영수증 사용액
            tmp5_N5.Caption := FormatFloat('###,###', aq01.FieldByName('FSUM').AsInteger); // 사업관련비용
            tmp5_N6.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger + aq01.FieldByName('ESUM').AsInteger); // 의료비 사용총액
            tmp5_N7.Caption := FormatFloat('###,###', aq01.FieldByName('DSUM').AsInteger); // 의료비 현금영수증 사용액
            tmp5_N8.Caption := FormatFloat('###,###', aq01.FieldByName('ESUM').AsInteger); // 의료비 카드 사용액
            aq01.Next;
         end
         else
         begin
            tmp5_N1.Caption := '';
            tmp5_N2.Caption := '';
            tmp5_N3.Caption := '';
//            tmp5_N4.Caption := '';
            tmp5_N5.Caption := '';
            tmp5_N6.Caption := '';
            tmp5_N7.Caption := '';
            tmp5_N8.Caption := '';
         end;
      end;
      aq00.Next;
   end
   else
   begin
      gcd5.Caption := '';
      pnm_05.Caption := '';
      ssn50.Caption := '';
      ssn51.Caption := '';
      tmp5_Y1.Caption := '';
      tmp5_Y2.Caption := '';
      tmp5_Y3.Caption := '';
      tmp5_Y4.Caption := '';
      tmp5_Y5.Caption := '';
      tmp5_Y6.Caption := '';
      tmp5_Y7.Caption := '';
      tmp5_Y8.Caption := '';
      tmp5_N1.Caption := '';
      tmp5_N2.Caption := '';
      tmp5_N3.Caption := '';
//      tmp5_N4.Caption := '';
      tmp5_N5.Caption := '';
      tmp5_N6.Caption := '';
      tmp5_N7.Caption := '';
      tmp5_N8.Caption := '';
   end;

   aq01.Destroy;
   aq00.Destroy;
   aq11.Destroy;
end;
end.
