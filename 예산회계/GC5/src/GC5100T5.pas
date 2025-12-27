unit GC5100T5;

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
   Db,
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   GC5100T,
   ADODB,
   Variants;

type
   TGC5100S5 = class(TForm)
      CDSet1: TADOQuery;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet3: TADOQuery;
      CDSet1COST_UNT: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1BUD_SEQNO: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1PRE_COMMENTS: TStringField;
      CDSet1CHG_RSN: TStringField;
      CDSet1CTRL_RSN: TStringField;
      CDSet1PRE_ALLO_MONY: TBCDField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1CTRL_MONY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      CDSet1REQ_Q1: TBCDField;
      CDSet1REQ_Q2: TBCDField;
      CDSet1REQ_Q3: TBCDField;
      CDSet1REQ_Q4: TBCDField;
      CDSet1BASE_BUD: TBCDField;
      CDSet1ALLO_Q1: TBCDField;
      CDSet1ALLO_Q2: TBCDField;
      CDSet1ALLO_Q3: TBCDField;
      CDSet1ALLO_Q4: TBCDField;
      CDSet1ALLO_Q5: TBCDField;
      CDSet3HOSPI: TStringField;
      CDSet3REQ_MONY: TBCDField;
      CDSet3CHG_RSN: TStringField;
      CDSet3COMMENTS: TStringField;
      CDSet3PRE_COMMENTS: TStringField;
      CDSet3PRE_ALLO_MONY: TBCDField;
      QuickRep1: TQuickRep;
      DBand1: TQRBand;
      QRShape30: TQRShape;
      QRShape24: TQRShape;
      QRShape28: TQRShape;
      QRShape26: TQRShape;
      QRDBText7: TQRDBText;
      QRDBText5: TQRDBText;
      QRExpr8: TQRExpr;
      QRDBText10: TQRDBText;
      QRShape18: TQRShape;
      QRShape20: TQRShape;
      QRShape23: TQRShape;
      QRShape25: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText14: TQRDBText;
      QRShape16: TQRShape;
      QRDBText3: TQRDBText;
      QRShape39: TQRShape;
      QRDBText4: TQRDBText;
      QRDBText20: TQRDBText;
      QRDBText21: TQRDBText;
      QRDBText22: TQRDBText;
      QRDBText23: TQRDBText;
      QRDBText24: TQRDBText;
      QRGroup1: TQRGroup;
      SBand1: TQRBand;
      QRShape15: TQRShape;
      QRShape17: TQRShape;
      QRLabel21: TQRLabel;
      QRShape19: TQRShape;
      QRShape21: TQRShape;
      QRShape33: TQRShape;
      QRShape47: TQRShape;
      QRShape52: TQRShape;
      QRExpr19: TQRExpr;
      QRExpr20: TQRExpr;
      QRExpr21: TQRExpr;
      QRExpr26: TQRExpr;
      QRExpr27: TQRExpr;
      QRExpr28: TQRExpr;
      QRExpr29: TQRExpr;
      QRShape22: TQRShape;
      QRShape29: TQRShape;
      QRShape31: TQRShape;
      PageFooterBand1: TQRBand;
      QRSysData3: TQRSysData;
      QRLabel45: TQRLabel;
      SBand2: TQRBand;
      QRShape50: TQRShape;
      QRShape46: TQRShape;
      QRShape51: TQRShape;
      QRShape49: TQRShape;
      QRLabel50: TQRLabel;
      QRShape27: TQRShape;
      QRShape45: TQRShape;
      QRShape48: TQRShape;
      QRExpr16: TQRExpr;
      QRExpr17: TQRExpr;
      QRExpr18: TQRExpr;
      QRExpr22: TQRExpr;
      QRExpr23: TQRExpr;
      QRExpr24: TQRExpr;
      QRExpr25: TQRExpr;
      QRShape5: TQRShape;
      QRShape7: TQRShape;
      QRShape13: TQRShape;
      QRSubDetail1: TQRSubDetail;
      QRShape11: TQRShape;
      QRShape9: TQRShape;
      QRDBText15: TQRDBText;
      QRDBText17: TQRDBText;
      QRShape14: TQRShape;
      QRDBText19: TQRDBText;
      QRShape40: TQRShape;
      QRDBText16: TQRDBText;
      QRShape41: TQRShape;
      QRDBText18: TQRDBText;
      QRLabel11: TQRLabel;
      QRShape54: TQRShape;
      QRShape42: TQRShape;
      QRBand5: TQRBand;
      QRLabel1: TQRLabel;
      QRSysData2: TQRSysData;
      qrlbl_YR: TQRLabel;
      QRLabel22: TQRLabel;
      ChildBand2: TQRChildBand;
      QRShape44: TQRShape;
      QRShape2: TQRShape;
      QRShape10: TQRShape;
      QRShape12: TQRShape;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel20: TQRLabel;
      qrlbl_pre: TQRLabel;
      qrlbl_yr1: TQRLabel;
      QRShape1: TQRShape;
      QRLabel7: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRShape37: TQRShape;
      QRLabel2: TQRLabel;
      QRShape38: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel3: TQRLabel;
      QRShape55: TQRShape;
      QRLabel5: TQRLabel;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape6: TQRShape;
      QRShape8: TQRShape;
      QRDBText11: TQRDBText;
      QRDBText13: TQRDBText;
      QRLabel49: TQRLabel;
      QRLabel4: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText12: TQRDBText;
      qrlbl_seq1: TQRLabel;
      qrlbl_seq2: TQRLabel;
    qrlbl_BudCDNM1: TQRLabel;
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure SBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrlbl_prePrint(sender: TObject; var Value: string);
      procedure qrlbl_yr1Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
   public
      function pc_Print_pro(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep: string): Integer;
   end;

var
   GC5100S5: TGC5100S5;

implementation

uses GCCommon,
   GC7DMT,
   GC5101T;

var
   fYear: string;

   {$R *.DFM}

function TGC5100S5.pc_Print_pro(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep: string): Integer;
begin
   Result := 0;
   fYear := st_Yr;
   st_Budseq := Trim(st_Budseq) + '%';
   st_CostUnit := Trim(st_CostUnit) + '%';
   st_Acctcd := Trim(st_Acctcd) + '%';
   st_Budcd := Trim(st_Budcd) + '%';
   st_ActStep := Trim(st_ActStep) + '%';

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT C.COST_UNT                                      COST_UNT ,                                                  ');
      Sql.Add('        C.HOSPI                                         HOSPI    ,                                                  ');
      Sql.Add('        C.ACCT_CD                                       ACCT_CD  ,                                                  ');
      Sql.Add('        C.BUD_CD                                        BUD_CD   ,                                                  ');
      Sql.Add('        CONVERT(VARCHAR(4), C.BUD_SEQNO)                BUD_SEQNO,                                                  ');
      Sql.Add('        ISNULL(C.COMMENTS,'''')                         COMMENTS ,                                                  ');
      Sql.Add('        ISNULL(C.PRE_COMMENTS,'''')                     PRE_COMMENTS,                                               ');
      Sql.Add('        ISNULL(C.CHG_RSN,'''')                          CHG_RSN  ,                                                  ');
      Sql.Add('        ISNULL(C.CTRL_RSN,'''')                         CTRL_RSN ,                                                  ');
      Sql.Add('        FLOOR(ISNULL(C.PRE_ALLO_MONY /1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) PRE_ALLO_MONY, ');
      Sql.Add('        FLOOR(ISNULL(C.REQ_MONY /1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) REQ_MONY , ');
      Sql.Add('        FLOOR(ISNULL(C.CTRL_MONY/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) CTRL_MONY, ');
      Sql.Add('        FLOOR(ISNULL(C.ALLO_MONY/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) ALLO_MONY, ');
      Sql.Add('        FLOOR(ISNULL(C.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) REQ_Q1   , ');
      Sql.Add('        FLOOR(ISNULL(C.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) REQ_Q2   , ');
      Sql.Add('        FLOOR(ISNULL(C.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) REQ_Q3   , ');
      Sql.Add('        FLOOR(ISNULL(C.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) REQ_Q4   , ');
      Sql.Add('        FLOOR(ISNULL(B.BASE_BUD/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) BASE_BUD , ');
      Sql.Add('        FLOOR(ISNULL(B.Q1/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) ALLO_Q1  , ');
      Sql.Add('        FLOOR(ISNULL(B.Q2/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) ALLO_Q2  , ');
      Sql.Add('        FLOOR(ISNULL(B.Q3/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) ALLO_Q3  , ');
      Sql.Add('        FLOOR(ISNULL(B.Q4/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) ALLO_Q4  , ');
      Sql.Add('        FLOOR(ISNULL(B.Q5/1000, 0)) * (CASE WHEN A.BUD_CD = ''1'' AND A.CD_YN = ''D'' THEN -1 ELSE 1 END) ALLO_Q5 ');
      Sql.Add('   FROM GCCACCTT A,                                                                                                 ');
      Sql.Add('       (SELECT COST_UNT                    COST_UNT,                                                                ');
      Sql.Add('               ACCT_CD                     ACCT_CD ,                                                                ');
      Sql.Add('             	HOSPI                       HOSPI,                                                                   ');
      Sql.Add('               BUD_CD                      BUD_CD  ,                                                                ');
      Sql.Add('               BUD_SEQNO                   BUD_SEQNO,                                                               ');
      Sql.Add('               SUM(ISNULL(BASE_BUD,0))     BASE_BUD,                                                                ');
      Sql.Add('               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 1  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q1, ');
      Sql.Add('               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 4  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q2, ');
      Sql.Add('               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 7  THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q3, ');
      Sql.Add('               SUM(CASE FLOOR((CONVERT(NUMERIC,FIS_MONTH)-1)/3)*3+1 WHEN 10 THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q4, ');
      Sql.Add('               SUM(CASE FIS_MONTH WHEN ''99'' THEN ISNULL(BASE_BUD,0) ELSE 0 END) Q5                                ');
      Sql.Add('          FROM GCBGEXTT                                                                                             ');
      Sql.Add('         WHERE FIS_YR       = ''' + st_Yr + '''                                                               ');
      Sql.Add('           AND COST_UNT  LIKE ''' + st_CostUnit + '''                                                               ');
      Sql.Add('           AND ACCT_CD   LIKE ''' + st_Acctcd + '''                                                               ');
      Sql.Add('           AND BUD_CD    LIKE ''' + st_Budcd + '''                                                               ');
      Sql.Add('         GROUP BY FIS_YR,COST_UNT,ACCT_CD,BUD_CD,BUD_SEQNO,HOSPI ) B,                                               ');
      Sql.Add('       (SELECT COST_UNT        COST_UNT,                                                                            ');
      Sql.Add('               ACCT_CD         ACCT_CD ,                                                                            ');
      Sql.Add('   	          HOSPI           HOSPI,                                                                               ');
      Sql.Add('               BUD_CD          BUD_CD  ,                                                                            ');
      Sql.Add('               BUD_SEQNO       BUD_SEQNO,                                                                           ');
      Sql.Add('               MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN COMMENTS  ELSE null       END)    COMMENTS,               ');
      Sql.Add('               MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN null      ELSE COMMENTS   END)    PRE_COMMENTS,           ');
      Sql.Add('               MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN CHG_RSN   ELSE null       END)    CHG_RSN ,               ');
      Sql.Add('               MAX(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN CTRL_RSN  ELSE null       END)    CTRL_RSN,               ');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(REQ_MONY,0)  ELSE 0 END)   REQ_MONY,               ');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(CTRL_MONY,0) ELSE 0 END)   CTRL_MONY,              ');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN (CASE ACT_STEP WHEN ''1'' THEN 0 ELSE ISNULL(ALLO_MONY,0) END) ELSE 0 END) ALLO_MONY,    ');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN 0 ELSE (CASE ACT_STEP WHEN ''1'' THEN 0 ELSE ISNULL(ALLO_MONY,0) END )END) PRE_ALLO_MONY,');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q1,0) ELSE 0 END)  Q1,                             ');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q2,0) ELSE 0 END)  Q2,                             ');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q3,0) ELSE 0 END)  Q3,                             ');
      Sql.Add('               SUM(CASE FIS_YR WHEN ''' + st_Yr + ''' THEN ISNULL(Q4,0) ELSE 0 END)  Q4                              ');
      Sql.Add('          FROM GCBGBGTT  A                                                                                          ');
      Sql.Add('         WHERE FIS_YR    IN (''' + st_Yr + ''', ''' + intTostr(strToint(st_Yr) - 1) + ''' )     ');
      Sql.Add('           AND COST_UNT  LIKE  ''' + st_CostUnit + '''                                                              ');
      Sql.Add('           AND ACCT_CD   LIKE  ''' + st_Acctcd + '''                                                              ');
      Sql.Add('           AND ACT_STEP  LIKE  ''' + st_ActStep + '''                                                              ');
      Sql.Add('           AND BUD_CD    LIKE  ''' + st_Budcd + '''                                                              ');
      Sql.Add('           AND COST_UNT IN (SELECT COST_UNT FROM GCBGBGTT WHERE FIS_YR IN (''' + st_Yr + ''',''' + intTostr(strToint(st_Yr) - 1) + '''))          ');
      //      Sql.Add('           AND COST_UNT IN (SELECT COST_UNT FROM GCBGBGTT WHERE FIS_YR = ''' + st_Yr + ''')                          ');
      Sql.Add('         GROUP BY COST_UNT, ACCT_CD, BUD_CD, BUD_SEQNO, HOSPI ) C                                                   ');
      Sql.Add(' WHERE C.COST_UNT  *= B.COST_UNT                                                                                    ');
      Sql.Add('   AND C.ACCT_CD   *= B.ACCT_CD                                                                                     ');
      Sql.Add('   AND C.HOSPI     *= B.HOSPI                                                                                       ');
      Sql.Add('   AND C.BUD_CD    *= B.BUD_CD                                                                                      ');
      Sql.Add('   AND C.BUD_SEQNO *= B.BUD_SEQNO                                                                                   ');
      Sql.Add('   AND C.ACCT_CD    = A.ACCT_CD                                                                                     ');
      Sql.Add(' ORDER BY C.BUD_CD, C.COST_UNT, C.ACCT_CD                                                                           ');

      SQLWriter(CDSet1);

      Open;
   end;

   Result := CDSet1.RecordCount;
end;

procedure TGC5100S5.CDSet1AfterScroll(DataSet: TDataSet);
begin

   with CDSet3 do
   begin
      Close;
      Sql.Clear;

      Sql.Add(' SELECT  HOSPI, ');
      Sql.Add('         SEQNO, ');
      Sql.Add('         MAX(COMMENTS) COMMENTS, ');
      Sql.Add('         MAX(PRE_COMMENTS) PRE_COMMENTS, ');
      Sql.Add('         SUM(PRE_ALLO_MONY) PRE_ALLO_MONY, ');
      Sql.Add('         SUM(REQ_MONY) REQ_MONY, ');
      Sql.Add('         MAX(CHG_RSN) CHG_RSN ');
      Sql.Add('FROM ( ');
      Sql.Add('SELECT ISNULL(A.HOSPI,M.HOSPI)            HOSPI, ');
      Sql.Add('       ISNULL(A.BUD_CD,M.BUD_CD)          BUD_CD, ');
      Sql.Add('       ISNULL(A.ACCT_CD,M.ACCT_CD)        ACCT_CD, ');
      Sql.Add('       ISNULL(A.COST_UNT,M.COST_UNT)      COST_UNT, ');
      Sql.Add('       ISNULL(A.SEQNO,1)                  SEQNO, ');
      Sql.Add('       ''   '' + ISNULL(A.COMMENTS_T,'''')      PRE_COMMENTS, '); // 조정내역
      Sql.Add('       ''''                               COMMENTS, ');
//////// 2007-09-12 (*)
//      Sql.Add('       FLOOR(ISNULL(CASE A.REQ_MONY_T WHEN 0 THEN NULL ELSE A.REQ_MONY_T END, M.ALLO_MONY) / 1000 ) ');
      Sql.Add('       FLOOR(ISNULL(A.REQ_MONY_T, 0) / 1000 ) ');
////////////////////////////////////
      //      Modify by 김준열..2006-09-07 기획경영팀 심민경 요구
      //      (2007년도 예산요구서 출력시 2006년도 예산 계정별 내역 보이지 않는 현상 처리)
      //      Sql.Add('       FLOOR(ISNULL(A.REQ_MONY_T,M.ALLO_MONY) / 1000 ) ');
      //      Sql.Add('       FLOOR(ISNULL(A.REQ_MONY,M.REQ_MONY)/1000) ');
      Sql.Add('       * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)    PRE_ALLO_MONY, ');
      Sql.Add('       0                                  REQ_MONY, ');
      Sql.Add('       ''''                                 CHG_RSN ');
      Sql.Add('  FROM GCBGBGTT M, GCBGBGDT A, GCCACCTT C ');
      Sql.Add(' WHERE M.FIS_YR    = ''' + intTostr(strToint(fYear) - 1) + ''' ');
      Sql.Add('   AND M.HOSPI     = ''' + CDSet1.FieldByName('HOSPI').AsString + '''          ');
      Sql.Add('   AND M.COST_UNT  = ''' + CDSet1.FieldByName('COST_UNT').AsString + '''          ');
      Sql.Add('   AND M.ACCT_CD   = ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''          ');
      Sql.Add('   AND M.BUD_CD    = ''' + CDSet1.FieldByName('BUD_CD').AsString + '''          ');
      Sql.Add('   AND M.FIS_YR *= A.FIS_YR ');
      Sql.Add('   AND M.HOSPI *= A.HOSPI ');
      Sql.Add('   AND M.COST_UNT *= A.COST_UNT ');
      Sql.Add('   AND M.ACCT_CD *= A.ACCT_CD ');
      Sql.Add('   AND M.BUD_CD *= A.BUD_CD ');
      Sql.Add('   AND M.ACCT_CD *= A.ACCT_CD ');
      Sql.Add('   AND M.ACCT_CD *= C.ACCT_CD ');
      Sql.Add('UNION ALL ');
      Sql.Add('SELECT ISNULL(A.HOSPI,M.HOSPI)            HOSPI, ');
      Sql.Add('       ISNULL(A.BUD_CD,M.BUD_CD)          BUD_CD, ');
      Sql.Add('       ISNULL(A.ACCT_CD,M.ACCT_CD)        ACCT_CD, ');
      Sql.Add('       ISNULL(A.COST_UNT,M.COST_UNT)      COST_UNT, ');
      Sql.Add('       ISNULL(A.SEQNO,1)                  SEQNO, ');
      Sql.Add('       ''''                               PRE_COMMENTS, ');
      Sql.Add('       ''   '' + ISNULL(A.COMMENTS,M.COMMENTS)      COMMENTS, '); // 요구내역
      Sql.Add('       0                                  PRE_ALLO_MONY, ');
//      Sql.Add('       FLOOR( CASE WHEN ISNULL(A.REQ_MONY,0) = 0 THEN ISNULL(M.REQ_MONY,0) ELSE ISNULL(A.REQ_MONY,0) END / 1000 ) ');
      Sql.Add('       FLOOR( CASE WHEN ISNULL(A.REQ_MONY,0) = 0 THEN 0 ELSE ISNULL(A.REQ_MONY,0) END / 1000 ) ');
      //      2007-09-11 경리계장(송보순) 요청 세부내역에 금액이 0 일 경우 0 값을 그대로 찍어달라.
      //      Sql.Add('       FLOOR(ISNULL(A.REQ_MONY,M.REQ_MONY)/1000) ');
      Sql.Add('       * (CASE WHEN C.BUD_CD = ''1'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)    REQ_MONY, ');
      Sql.Add('       A.CHG_RSN                          CHG_RSN ');
      Sql.Add('  FROM GCBGBGTT M, GCBGBGDT A, GCCACCTT C ');
      Sql.Add(' WHERE M.FIS_YR    = ''' + fYear + ''' ');
      Sql.Add('   AND M.HOSPI     = ''' + CDSet1.FieldByName('HOSPI').AsString + '''          ');
      Sql.Add('   AND M.COST_UNT  = ''' + CDSet1.FieldByName('COST_UNT').AsString + '''          ');
      Sql.Add('   AND M.ACCT_CD   = ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''          ');
      Sql.Add('   AND M.BUD_CD    = ''' + CDSet1.FieldByName('BUD_CD').AsString + '''          ');
      Sql.Add('   AND M.FIS_YR *= A.FIS_YR ');
      Sql.Add('   AND M.HOSPI *= A.HOSPI ');
      Sql.Add('   AND M.COST_UNT *= A.COST_UNT ');
      Sql.Add('   AND M.ACCT_CD *= A.ACCT_CD ');
      Sql.Add('   AND M.BUD_CD *= A.BUD_CD ');
      Sql.Add('   AND M.ACCT_CD *= A.ACCT_CD ');
      Sql.Add('   AND M.ACCT_CD *= C.ACCT_CD) DD ');
      Sql.Add('GROUP BY  DD.HOSPI, DD.SEQNO ');
      Sql.Add('ORDER BY DD.SEQNO ');

      SQLWriter(CDSet3, True);

      Open;
   end;
end;

procedure TGC5100S5.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   ls_Caption: string;
   li_RecNo: integer;
begin

   li_RecNo := CDSet3.RecNo;

   case li_RecNo of
      1: ls_Caption := '①';
      2: ls_Caption := '②';
      3: ls_Caption := '③';
      4: ls_Caption := '④';
      5: ls_Caption := '⑤';
      6: ls_Caption := '⑥';
      7: ls_Caption := '⑦';
      8: ls_Caption := '⑧';
      9: ls_Caption := '⑨';
      10: ls_Caption := '⑩';
      11: ls_Caption := '⑪';
      12: ls_Caption := '⑫';
      13: ls_Caption := '⑬';
      14: ls_Caption := '⑭';
      15: ls_Caption := '⑮';
   end;

   if li_RecNo > 15 then
      ls_Caption := intTostr(li_RecNo);

   qrlbl_seq1.Caption := ls_Caption;
   qrlbl_seq2.Caption := ls_Caption;

   if CDSet3.RecordCount <= 1 then
   begin
      PrintBand := False;
////// 2007-09-12 (*)
      exit;
///////////////////////
   end;

////// 2007-09-12 (*)
   if (Trim(CDSet3.FieldByName('COMMENTS').AsString) = '')     and
      (Trim(CDSet3.FieldByName('PRE_COMMENTS').AsString) = '') and
      (CDSet3.FieldByName('PRE_ALLO_MONY').AsInteger <= 0 )    and
      (CDSet3.FieldByName('PRE_ALLO_MONY').AsInteger <= 0)     and
      (Trim(CDSet3.FieldByName('CHG_RSN').AsString) = '') then
      PrintBand := False;

//////////////////////

   //  if CDSet3.Bof and (CDSet3.RecordCount > 1) then CDSet3.Next;
end;

procedure TGC5100S5.SBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if not (CDSet1.EOF) then
      QuickRep1.NewPage;
end;

procedure TGC5100S5.qrlbl_prePrint(sender: TObject; var Value: string);
begin
   Value := IntToStr(StrToInt(qrlbl_YR.Caption) - 1);
end;

procedure TGC5100S5.qrlbl_yr1Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_YR.Caption;
end;

procedure TGC5100S5.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
var
   wQuery: TADOQuery;
   wCnt: Integer;
begin
end;

procedure TGC5100S5.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   Printed: Boolean;
begin

   Printed := (CDSet3.RecordCount = 1);

   QRDBText5.Enabled := not Printed;
   QRDBText3.Enabled := not Printed;
   QRDBText7.Enabled := not Printed;
   QRDBText4.Enabled := not Printed;
   QRDBText10.Enabled := not Printed;

   QRDBText23.Enabled := Printed;

//// 2007-09-12 (+)
   if Printed then
   begin
      if CDSet3.FieldByName('PRE_ALLO_MONY').AsInteger <= 0 then
      begin
         QRDBText23.Enabled := not Printed;
         QRDBText5.Enabled  := Printed;
      end;
   end;
////////////
   QRDBText20.Enabled := Printed;
   QRDBText24.Enabled := Printed;
   QRDBText21.Enabled := Printed;
   QRDBText22.Enabled := Printed;

   if Printed then
      self.CDSet3.Next;

end;

end.
