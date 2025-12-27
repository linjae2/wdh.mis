unit GB5208_2011B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGB5208_2011R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape5: TQRShape;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel37: TQRLabel;
    QRShape23: TQRShape;
    QRShape16: TQRShape;
    QRShape7: TQRShape;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape18: TQRShape;
    QRShape20: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRShape29: TQRShape;
    QRShape30: TQRShape;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRLabel23: TQRLabel;
    QRLabel38: TQRLabel;
    QRShape22: TQRShape;
    QRShape1: TQRShape;
    QRLabel12: TQRLabel;
    QRLabel20: TQRLabel;
    QRShape3: TQRShape;
    QRShape46: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRLabel49: TQRLabel;
    QRLabel138: TQRLabel;
    QRLabel122: TQRLabel;
    QRLabel51: TQRLabel;
    QRShape4: TQRShape;
    QRLabel73: TQRLabel;
    QRLabel6: TQRLabel;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape76: TQRShape;
    QRShape77: TQRShape;
    QRShape78: TQRShape;
    QRShape87: TQRShape;
    QRShape88: TQRShape;
    QRLabel111: TQRLabel;
    QRLabel113: TQRLabel;
    QRShape98: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel27: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel31: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabel35: TQRLabel;
    QRLabel36: TQRLabel;
    QRLabel39: TQRLabel;
    QRLabel40: TQRLabel;
    QRLabel41: TQRLabel;
    QRLabel42: TQRLabel;
    QRLabel43: TQRLabel;
    QRLabel44: TQRLabel;
    QRLabel45: TQRLabel;
    QRLabel46: TQRLabel;
    QRLabel47: TQRLabel;
    QRLabel48: TQRLabel;
    QRLabel50: TQRLabel;
    QRShape6: TQRShape;
    QRShape10: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape17: TQRShape;
    QRShape19: TQRShape;
    QRShape8: TQRShape;
    QRShape21: TQRShape;
    QR_BANK15: TQRLabel;
    QR_BANK16: TQRLabel;
    QR_BANK17: TQRLabel;
    QR_BANK18: TQRLabel;
    QR_BANK19: TQRLabel;
    QR_BANK20: TQRLabel;
    QR_BANK21: TQRLabel;
    QR_BANK22: TQRLabel;
    QR_BANK23: TQRLabel;
    QR_BANK24: TQRLabel;
    QR_BANK25: TQRLabel;
    QR_ACCOUNT15: TQRLabel;
    QR_ACCOUNT16: TQRLabel;
    QR_ACCOUNT17: TQRLabel;
    QR_ACCOUNT18: TQRLabel;
    QR_ACCOUNT19: TQRLabel;
    QR_ACCOUNT20: TQRLabel;
    QR_ACCOUNT21: TQRLabel;
    QR_ACCOUNT22: TQRLabel;
    QR_ACCOUNT23: TQRLabel;
    QR_ACCOUNT24: TQRLabel;
    QR_ACCOUNT25: TQRLabel;
    QR_MN15: TQRLabel;
    QR_MN16: TQRLabel;
    QR_MN17: TQRLabel;
    QR_MN18: TQRLabel;
    QR_MN19: TQRLabel;
    QR_MN20: TQRLabel;
    QR_MN21: TQRLabel;
    QR_MN22: TQRLabel;
    QR_MN23: TQRLabel;
    QR_MN24: TQRLabel;
    QR_MN25: TQRLabel;
    QR_YEAR1: TQRLabel;
    QR_YEAR2: TQRLabel;
    QR_YEAR3: TQRLabel;
    QR_YEAR4: TQRLabel;
    QR_YEAR5: TQRLabel;
    QR_YEAR6: TQRLabel;
    QR_YEAR7: TQRLabel;
    QR_YEAR8: TQRLabel;
    QR_YEAR9: TQRLabel;
    QR_YEAR10: TQRLabel;
    QR_YEAR11: TQRLabel;
    CDSet2: TADOQuery;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    CDSet2EMP_RET1: TBCDField;
    CDSet2EMP_RET2: TBCDField;
    CDSet2EMP_RET3: TBCDField;
    CDSet2EMP_SAV1: TBCDField;
    CDSet2EMP_SAV2: TBCDField;
    CDSet2EMP_SAV3: TBCDField;
    CDSet2EMP_ESA1: TBCDField;
    CDSet2EMP_ESA2: TBCDField;
    CDSet2EMP_ESA3: TBCDField;
    CDSet2EMP_SAV1_ACCOUNT: TStringField;
    CDSet2EMP_SAV2_ACCOUNT: TStringField;
    CDSet2EMP_SAV3_ACCOUNT: TStringField;
    CDSet2EMP_ESA1_ACCOUNT: TStringField;
    CDSet2EMP_ESA2_ACCOUNT: TStringField;
    CDSet2EMP_ESA3_ACCOUNT: TStringField;
    CDSet2EMP_SAV1_BANKNM: TStringField;
    CDSet2EMP_SAV2_BANKNM: TStringField;
    CDSet2EMP_SAV3_BANKNM: TStringField;
    CDSet2EMP_ESA1_BANKNM: TStringField;
    CDSet2EMP_ESA2_BANKNM: TStringField;
    CDSet2EMP_ESA3_BANKNM: TStringField;
    CDSet2EMP_SAV1_BANKCD: TStringField;
    CDSet2EMP_SAV2_BANKCD: TStringField;
    CDSet2EMP_SAV3_BANKCD: TStringField;
    CDSet2EMP_ESA1_BANKCD: TStringField;
    CDSet2EMP_ESA2_BANKCD: TStringField;
    CDSet2EMP_ESA3_BANKCD: TStringField;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRDBText12: TQRDBText;
    QRDBText13: TQRDBText;
    QRDBText14: TQRDBText;
    QRDBText15: TQRDBText;
    QRDBText16: TQRDBText;
    QRDBText17: TQRDBText;
    QRDBText18: TQRDBText;
    QRDBText19: TQRDBText;
    QRDBText20: TQRDBText;
    QRDBText21: TQRDBText;
    CDSet3: TADOQuery;
    QRDBText22: TQRDBText;
    QRDBText23: TQRDBText;
    QRDBText24: TQRDBText;
    QRDBText25: TQRDBText;
    QRDBText26: TQRDBText;
    QRDBText27: TQRDBText;
    QRDBText28: TQRDBText;
    QRDBText29: TQRDBText;
    QRDBText30: TQRDBText;
    QRDBText31: TQRDBText;
    QRDBText32: TQRDBText;
    QRDBText33: TQRDBText;
    QRDBText34: TQRDBText;
    QRDBText35: TQRDBText;
    QRDBText36: TQRDBText;
    CDSet3STOC_INST2_BANKNM: TStringField;
    CDSet3STOC_INST3_BANKNM: TStringField;
    CDSet3STOC_SAVE1_BANKNM1: TStringField;
    CDSet3STOC_SAVE11_BANKNM: TStringField;
    CDSet3STOC_HLSA1_BANKNM: TStringField;
    CDSet3STOC_INST2: TBCDField;
    CDSet3STOC_INST2_BANKCD: TStringField;
    CDSet3STOC_INST2_ACCOUNT: TStringField;
    CDSet3STOC_INST3: TBCDField;
    CDSet3STOC_INST3_BANKCD: TStringField;
    CDSet3STOC_INST3_ACCOUNT: TStringField;
    CDSet3STOC_SAVE1: TBCDField;
    CDSet3STOC_SAVE1_BANKCD: TStringField;
    CDSet3STOC_SAVE1_ACCOUNT: TStringField;
    CDSet3STOC_SAVE11: TBCDField;
    CDSet3STOC_SAVE1_BANKCD1: TStringField;
    CDSet3STOC_SAVE1_ACCOUNT1: TStringField;
    CDSet3STOC_HLSA1: TBCDField;
    CDSet3STOC_HLSA1_BANKCD: TStringField;
    CDSet3STOC_HLSA1_ACCOUNT: TStringField;
    QRLabel129: TQRLabel;
    CDSet4: TADOQuery;
    CDSet4FUND_INST: TBCDField;
    CDSet4BANKCD: TStringField;
    CDSet4ACCOUNT: TStringField;
    CDSet4BANKCDNM: TStringField;
    CDSet4YEAR: TStringField;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5208_2011R: TGB5208_2011R;

implementation

uses GB5450T, GBDMT;

{$R *.dfm}



procedure TGB5208_2011R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
   aq01: TADOQuery;
   inx,i: Integer;
   s_year :String ;
begin

   s_year := Trim(QRLabel129.Caption);
   aq01 := TADOQuery.Create(Application);
   aq01.Connection := GBDMS.ADOConnection1;
   aq01.SQL.Text :=
             ' SELECT x.FUND_INST,x.BANKCD,x.ACCOUNT,x.BANKCDNM,x.YEAR                                                                     '
      + #13 + 'FROM (                                                                                                                      '
      + #13 + 'select   a.FUND_INST1 FUND_INST  ,a.BANKCD1  BANKCD ,a.FUND_INST1_ACCOUNT1 ACCOUNT ,c.CODNAME BANKCDNM, ''1년차'' YEAR      '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') c                                                        '
      + #13 + 'where  c.CCD  =* a.BANKCD1                                                                                                  '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select   a.FUND_INST2 FUND_INST,a.BANKCD2 BANKCD ,a.FUND_INST1_ACCOUNT2 ACCOUNT ,d.CODNAME BANKCDNM, ''2년차'' YEAR         '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') d                                                        '
      + #13 + 'where  d.CCD  =* a.BANKCD2                                                                                                  '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select   a.FUND_INST3 FUND_INST ,a.BANKCD3 BANKCD ,a.FUND_INST1_ACCOUNT3 ACCOUNT ,e.CODNAME BANKCDNM, ''3년차'' YEAR        '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') e                                                        '
      + #13 + 'where  e.CCD  =* a.BANKCD3                                                                                                  '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select  a.FUND_INST11 FUND_INST,a.BANKCD11 BANKCD ,a.FUND_INST1_ACCOUNT11 ACCOUNT,f.CODNAME BANKCDNM, ''1년차'' YEAR        '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') f                                                        '
      + #13 + 'where  f.CCD  =* a.BANKCD11                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select   a.FUND_INST21 FUND_INST,a.BANKCD21 BANKCD ,a.FUND_INST1_ACCOUNT21 ACCOUNT,g.CODNAME BANKCDNM, ''2년차'' YEAR       '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') g                                                        '
      + #13 + 'where  g.CCD  =* a.BANKCD21                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select a.FUND_INST31 FUND_INST,a.BANKCD31 BANKCD,a.FUND_INST1_ACCOUNT31 ACCOUNT,h.CODNAME BANKCDNM, ''3년차'' YEAR          '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') h                                                        '
      + #13 + 'where  h.CCD  =* a.BANKCD31                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select   a.FUND_INST12 FUND_INST,a.BANKCD12 BANKCD,a.FUND_INST1_ACCOUNT12 ACCOUNT,i.CODNAME BANKCDNM, ''1년차'' YEAR        '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') i                                                        '
      + #13 + 'where i.CCD  =* a.BANKCD12                                                                                                  '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select   a.FUND_INST22 FUND_INST,a.BANKCD22 BANKCD,a.FUND_INST1_ACCOUNT22 ACCOUNT ,j.CODNAME BANKCDNM, ''2년차'' YEAR       '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') j                                                        '
      + #13 + 'where  j.CCD  =* a.BANKCD22                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select   a.FUND_INST32 FUND_INST,a.BANKCD32 BANKCD,a.FUND_INST1_ACCOUNT32 ACCOUNT,k.CODNAME BANKCDNM, ''3년차'' YEAR        '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') k                                                        '
      + #13 + 'where  k.CCD  =* a.BANKCD32                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select  a.FUND_INST13 FUND_INST,a.BANKCD13 BANKCD,a.FUND_INST1_ACCOUNT13 ACCOUNT ,l.CODNAME BANKCDNM, ''1년차'' YEAR        '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') l                                                        '
      + #13 + 'where  l.CCD  =* a.BANKCD13                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select a.FUND_INST23 FUND_INST,a.BANKCD23 BANKCD,a.FUND_INST1_ACCOUNT23  ACCOUNT,m.CODNAME BANKCDNM, ''2년차'' YEAR         '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') m                                                        '
      + #13 + 'where  m.CCD  =* a.BANKCD23                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select  a.FUND_INST33 FUND_INST,a.BANKCD33 BANKCD,a.FUND_INST1_ACCOUNT33 ACCOUNT ,n.CODNAME BANKCDNM, ''3년차'' YEAR        '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') n                                                        '
      + #13 + 'where  n.CCD  =* a.BANKCD33                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select  a.FUND_INST14 FUND_INST,a.BANKCD14 BANKCD,a.FUND_INST1_ACCOUNT14 ACCOUNT,o.CODNAME BANKCDNM, ''1년차'' YEAR         '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') o                                                        '
      + #13 + 'where  o.CCD  =* a.BANKCD14                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select  a.FUND_INST24 FUND_INST,a.BANKCD24 BANKCD,a.FUND_INST1_ACCOUNT24 ACCOUNT,p.CODNAME BANKCDNM, ''2년차'' YEAR         '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') p                                                        '
      + #13 + 'where  p.CCD  =* a.BANKCD24                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + 'union all                                                                                                                   '
      + #13 + 'select  a.FUND_INST34 FUND_INST,a.BANKCD34 BANKCD,a.FUND_INST1_ACCOUNT34 ACCOUNT,q.CODNAME BANKCDNM, ''3년차'' YEAR         '
      + #13 + 'from   GBYRADJT_FUND a,                                                                                                     '
      + #13 + '       (SELECT CCD,CODNAME FROM CCCODEST WHERE CODEGUBN = ''910'') q                                                        '
      + #13 + 'where  q.CCD  =* a.BANKCD34                                                                                                 '
      + #13 + 'and    a.ID =' + QuotedStr(Trim(QRLabel23.Caption)) + '                                                                     '
      + #13 + 'and    a.ADJMT_YR =' + QuotedStr(Trim(s_year)) + '                                                                          '
      + #13 + ') x                                                                                                                         '
      + #13 + 'GROUP BY x.FUND_INST,x.BANKCD,x.ACCOUNT,x.BANKCDNM,x.YEAR                                                                   '
      + #13 + 'HAVING x.FUND_INST > 0                                                                                                      ' ;

   aq01.Open;

   QR_BANK15.Caption    := '';
   QR_ACCOUNT15.Caption := '';
   QR_YEAR1.Caption     := '';
   QR_MN15.Caption      := '';


   QR_BANK16.Caption    := '';
   QR_ACCOUNT16.Caption := '';
   QR_YEAR2.Caption     := '';
   QR_MN16.Caption      := '';

   QR_BANK17.Caption    := '';
   QR_ACCOUNT17.Caption := '';
   QR_YEAR3.Caption     := '';
   QR_MN17.Caption      := '';

   QR_BANK18.Caption    := '';
   QR_ACCOUNT18.Caption := '';
   QR_YEAR4.Caption     := '';
   QR_MN18.Caption      := '';

   QR_BANK19.Caption    := '';
   QR_ACCOUNT19.Caption := '';
   QR_YEAR5.Caption     := '';
   QR_MN19.Caption      := '';

   QR_BANK20.Caption    := '';
   QR_ACCOUNT20.Caption := '';
   QR_YEAR6.Caption     := '';
   QR_MN20.Caption      := '';

   QR_BANK21.Caption    := '';
   QR_ACCOUNT21.Caption := '';
   QR_YEAR7.Caption     := '';
   QR_MN21.Caption      := '';

   QR_BANK22.Caption    := '';
   QR_ACCOUNT22.Caption := '';
   QR_YEAR8.Caption     := '';
   QR_MN22.Caption      := '';

   QR_BANK23.Caption    := '';
   QR_ACCOUNT23.Caption := '';
   QR_YEAR9.Caption     := '';
   QR_MN23.Caption      := '';


   QR_BANK24.Caption    := '';
   QR_ACCOUNT24.Caption := '';
   QR_YEAR10.Caption    := '';
   QR_MN24.Caption      := '';


   QR_BANK25.Caption    := '';
   QR_ACCOUNT25.Caption := '';
   QR_YEAR11.Caption    := '';
   QR_MN25.Caption      := '';
    i:= 1;

      If aq01.RecordCount > 0 Then
       Repeat
        if i= 1 then
         begin
         QR_BANK15.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT15.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR1.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN15.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 2 then
         begin
         QR_BANK16.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT16.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR2.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN16.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 3 then
         begin
         QR_BANK17.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT17.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR3.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN17.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 4 then
         begin
         QR_BANK18.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT18.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR4.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN18.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 5 then
         begin
         QR_BANK19.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT19.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR5.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN19.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 6 then
         begin
         QR_BANK20.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT20.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR6.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN20.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 7 then
         begin
         QR_BANK21.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT21.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR7.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN21.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 8 then
         begin
         QR_BANK22.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT22.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR8.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN22.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 9 then
         begin
         QR_BANK23.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT23.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR9.Caption     :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN23.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 10 then
         begin
         QR_BANK24.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT24.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR10.Caption    :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN24.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end
        else if i= 11 then
         begin
         QR_BANK25.Caption    :=  aq01.FieldByName('BANKCDNM').AsString;
         QR_ACCOUNT25.Caption :=  aq01.FieldByName('ACCOUNT').AsString ;
         QR_YEAR11.Caption    :=  aq01.FieldByName('YEAR').AsString    ;
         QR_MN25.Caption      :=  FormatFloat('###,###', aq01.FieldByName('FUND_INST').AsInteger);
         end ;
       aq01.Next;
      inc(i);
    Until aq01.Eof;
  aq01.Destroy;

end;

end.
