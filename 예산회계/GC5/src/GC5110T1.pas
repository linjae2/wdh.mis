unit GC5110T1;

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
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   Variants,
   Db,
   ADODB;

type
   TGC5110S1 = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      qrlbl_dept: TQRLabel;
      QRLabel32: TQRLabel;
      CDSet1: TADOQuery;
      QRSysData3: TQRSysData;
      ChildBand1: TQRChildBand;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel5: TQRLabel;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape3: TQRShape;
      QRShape1: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRDBText7: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText12: TQRDBText;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRShape27: TQRShape;
      QRShape28: TQRShape;
      QRShape29: TQRShape;
      CDSet1CODNAME: TStringField;
      CDSet1ACCT_NM1: TStringField;
      CDSet1ACCT_NM2: TStringField;
      CDSet1ACCT_NM3: TStringField;
      CDSet1ACCT_NM4: TStringField;
      CDSet1ACCT_NM5: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1BASE_BUD: TBCDField;
      CDSet1Q1: TBCDField;
      CDSet1Q2: TBCDField;
      CDSet1Q3: TBCDField;
      CDSet1Q4: TBCDField;
      CDSet1Q5: TBCDField;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRExpr1: TQRExpr;
      QRBand1: TQRBand;
      PageFooterBand1: TQRBand;
      QRGroup1: TQRGroup;
      CDSet1ACCT_CD: TStringField;
      QRSysData1: TQRSysData;
   private
      { Private declarations }
   public
      function pc_MakeData(st_AYear, st_ABud_seqno, st_ACost_unt,
         st_ABud_cd, st_AAcct_cd, st_AQuarter, sLevl: string): LongInt;
   end;

var
   GC5110S1: TGC5110S1;

implementation

uses GCCommon,
   mUtils,
   GC7DMT,
   GC5110T,
   GC5101T,
   GCCmnDMT;

{$R *.DFM}

function TGC5110S1.pc_MakeData(st_AYear, st_ABud_seqno, st_ACost_unt,
   st_ABud_cd, st_AAcct_cd, st_AQuarter, sLevl: string): LongInt;
begin

   // 부서의 분기배정계정과목과 상위계정 조회
   with CDSet1 do
   begin
      Close;
      sql.clear;
      SQL.Text := 'SELECT  EE.CODNAME, AA.ACCT_CD, ' + #13
         + '         (CASE WHEN AA.LEVL < 2 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM1,' + #13
         + '         (CASE WHEN AA.LEVL = 2 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM2,' + #13
         + '         (CASE WHEN AA.LEVL = 3 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM3,' + #13
         + '         (CASE WHEN AA.LEVL = 4 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM4,' + #13
         + '         (CASE WHEN AA.LEVL > 4 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM5,' + #13
         + '         (CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN DD.DEPT_NM ELSE '''' END) AS DEPT_NM,' + #13
         + '         SUM(CC.BASE_BUD) AS BASE_BUD,' + #13
         + '         SUM(CC.Q1) AS Q1,' + #13
         + '         SUM(CC.Q2) AS Q2,' + #13
         + '         SUM(CC.Q3) AS Q3,' + #13
         + '         SUM(CC.Q4) AS Q4,' + #13
         + '         SUM(CC.Q5) AS Q5 ' + #13
         + '    FROM GCCACCTT AA, GCCACCTT_CON BB, CCDEPART DD, CCCODEST EE, (' + #13
         + '  SELECT A.ACCT_CD, A.COST_UNT,' + #13
         + '         ROUND(SUM(ISNULL(A.BASE_BUD,0) * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END))/1000,0) BASE_BUD,' + #13
         + '         ROUND(SUM(CASE WHEN A.FIS_MONTH BETWEEN ''01'' AND ''03'' THEN' + #13
         + '                   ISNULL(A.BASE_BUD,0) * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) ELSE 0 END)/1000,0) Q1,' + #13
         + '         ROUND(SUM(CASE WHEN A.FIS_MONTH BETWEEN ''04'' AND ''06'' THEN' + #13
         + '                   ISNULL(A.BASE_BUD,0) * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) ELSE 0 END)/1000,0) Q2,' + #13
         + '         ROUND(SUM(CASE WHEN A.FIS_MONTH BETWEEN ''07'' AND ''09'' THEN' + #13
         + '                   ISNULL(A.BASE_BUD,0) * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) ELSE 0 END)/1000,0) Q3,' + #13
         + '         ROUND(SUM(CASE WHEN A.FIS_MONTH BETWEEN ''10'' AND ''12'' THEN' + #13
         + '                   ISNULL(A.BASE_BUD,0) * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) ELSE 0 END)/1000,0) Q4,' + #13
         + '         ROUND(SUM(CASE WHEN A.FIS_MONTH = ''99''                THEN' + #13
         + '                   ISNULL(A.BASE_BUD,0) * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END) ELSE 0 END)/1000,0) Q5' + #13
         + '    FROM GCBGEXTT A, GCCACCTT C' + #13
         + '   WHERE A.FIS_YR   =    ''' + Trim(st_AYear) + '''' + #13
         + '     AND A.COST_UNT LIKE ''' + Trim(st_ACost_Unt) + '%''' + #13
         + '     AND A.ACCT_CD  LIKE ''' + Trim(st_AAcct_cd) + '%''' + #13
         + '     AND C.BUD_CD   LIKE ''' + Trim(st_ABud_cd) + '%''' + #13
         + '     AND A.ACCT_CD = C.ACCT_CD' + #13
         + '   GROUP BY A.ACCT_CD, A.COST_UNT ) CC' + #13
         + ' WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5)' + #13
         + '   AND AA.LEVL <= ' + Trim(sLevl) + ' ' + #13
         + '   AND BB.ACCT_CD = CC.ACCT_CD' + #13
         + '   AND CC.COST_UNT *= DD.DEPT_CD' + #13
         + '   AND EE.CODEGUBN = ''111''' + #13
         + '   AND AA.BUD_CD = EE.CCD' + #13
         + ' GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL, EE.CODNAME,' + #13
         + '      (CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN DD.DEPT_NM ELSE '''' END)' + #13;

      SQLWriter(CDSet1);

      Open;

      Result := 1;
      if isEmpty then
      begin
         Result := 0;
         MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
      end;

   end;

end;

end.
