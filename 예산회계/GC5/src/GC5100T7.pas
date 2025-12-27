unit GC5100T7;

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
   TGC5100S7 = class(TForm)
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
      SBand1: TQRBand;
      QRShape15: TQRShape;
      QRShape17: TQRShape;
      QRLabel21: TQRLabel;
      QRShape19: TQRShape;
      QRShape21: TQRShape;
      PageFooterBand1: TQRBand;
      SBand2: TQRBand;
      QRShape50: TQRShape;
      QRShape46: TQRShape;
      QRShape51: TQRShape;
      QRShape49: TQRShape;
      QRLabel50: TQRLabel;
      QRShape18: TQRShape;
      QRShape20: TQRShape;
      QRShape23: TQRShape;
      QRShape25: TQRShape;
      QRShape27: TQRShape;
      QRShape33: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText14: TQRDBText;
      QRSubDetail1: TQRSubDetail;
      QRShape9: TQRShape;
      QRShape11: TQRShape;
      QRDBText15: TQRDBText;
      QRDBText17: TQRDBText;
      QRShape14: TQRShape;
      QRDBText19: TQRDBText;
      QRSysData3: TQRSysData;
      QRLabel45: TQRLabel;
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
      QRShape45: TQRShape;
      QRShape47: TQRShape;
      QRShape48: TQRShape;
      QRShape52: TQRShape;
      CDSet3HOSPI: TStringField;
      CDSet3REQ_MONY: TBCDField;
      CDSet3CHG_RSN: TStringField;
      CDSet3COMMENTS: TStringField;
      QRShape16: TQRShape;
      QRDBText3: TQRDBText;
      QRShape39: TQRShape;
      QRDBText4: TQRDBText;
      QRShape40: TQRShape;
      QRDBText16: TQRDBText;
      QRShape41: TQRShape;
      QRDBText18: TQRDBText;
      QRLabel11: TQRLabel;
      QRShape54: TQRShape;
      QRShape42: TQRShape;
      CDSet3PRE_COMMENTS: TStringField;
      CDSet3PRE_ALLO_MONY: TBCDField;
      QRExpr16: TQRExpr;
      QRExpr17: TQRExpr;
      QRExpr18: TQRExpr;
      QRExpr19: TQRExpr;
      QRExpr20: TQRExpr;
      QRExpr21: TQRExpr;
      QRExpr22: TQRExpr;
      QRExpr23: TQRExpr;
      QRExpr24: TQRExpr;
      QRExpr25: TQRExpr;
      QRExpr26: TQRExpr;
      QRExpr27: TQRExpr;
      QRExpr28: TQRExpr;
      QRExpr29: TQRExpr;
      QRDBText20: TQRDBText;
      QRDBText21: TQRDBText;
      QRDBText22: TQRDBText;
      QRDBText23: TQRDBText;
      QRDBText24: TQRDBText;
      QRShape5: TQRShape;
      QRShape7: TQRShape;
      QRShape13: TQRShape;
      QRShape22: TQRShape;
      QRShape29: TQRShape;
      QRShape31: TQRShape;
      QRDBText11: TQRDBText;
      QRDBText13: TQRDBText;
      QRBand5: TQRBand;
      ChildBand2: TQRChildBand;
      QRLabel1: TQRLabel;
      QRSysData2: TQRSysData;
      qrlbl_YR: TQRLabel;
      QRLabel22: TQRLabel;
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
      QRLabel49: TQRLabel;
      qrlbl_seq1: TQRLabel;
      qrlbl_seq2: TQRLabel;
      CDSet1luAcctGroup: TStringField;
      CDSet1ACCTCDGROUP: TStringField;
      CDSet1LEVL: TIntegerField;
      CDSet1IN_ACCT_YN: TStringField;
      CDSet1S_PRE_ALLO_MONY: TBCDField;
      CDSet1S_REQ_MONY: TBCDField;
      CDSet1S_CTRL_MONY: TBCDField;
      CDSet1S_ALLO_MONY: TBCDField;
      CDSet1S_REQ_Q1: TBCDField;
      CDSet1S_REQ_Q2: TBCDField;
      CDSet1S_REQ_Q3: TBCDField;
      CDSet1S_REQ_Q4: TBCDField;
      CDSet1S_BASE_BUD: TBCDField;
      CDSet1S_ALLO_Q1: TBCDField;
      CDSet1S_ALLO_Q2: TBCDField;
      CDSet1S_ALLO_Q3: TBCDField;
      CDSet1S_ALLO_Q4: TBCDField;
      CDSet1S_ALLO_Q5: TBCDField;
      QRGroup3: TQRGroup;
      QRLabel19: TQRLabel;
      QRDBtxtMOK: TQRDBText;
      CDSet1ACCT_CD3: TStringField;
      QRDBText9: TQRDBText;
      CDSet1luMOK: TStringField;
      CDSet1luSEMOK: TStringField;
      CDSet1luBOJO: TStringField;
      QRDBtxtSEMOK: TQRDBText;
      QRDBtxtBOJO: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText12: TQRDBText;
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
      procedure QRGroup3BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure SBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
   public
      function pc_Print_pro(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep, st_Level: string): Integer;
   end;

var
   GC5100S7: TGC5100S7;

implementation

uses GCCommon,
   GC7DMT,
   GC5101T;

var
   fYear: string;

   {$R *.DFM}

function TGC5100S7.pc_Print_pro(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep, st_Level: string): Integer;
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

      //-- 자료를 관,항,목,세목(보조계정)까지 뽑기위해서..
      Sql.Add(' SELECT ');
      Sql.Add(' (CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.COST_UNT ELSE '''' END) COST_UNT ,CC.HOSPI    ,AA.ACCT_CD,CC.BUD_CD   ,CC.BUD_SEQNO, ');
      {
            Sql.Add(' (CASE WHEN AA.LEVL < 2 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM1, ');
            Sql.Add(' (CASE WHEN AA.LEVL = 2 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM2, ');
            Sql.Add(' (CASE WHEN AA.LEVL = 3 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM3, ');
            Sql.Add(' (CASE WHEN AA.LEVL = 4 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM4, ');
            Sql.Add(' (CASE WHEN AA.LEVL > 4 THEN AA.ACCT_CD + CHAR(10) + CHAR(13) + AA.ACCT_NM ELSE '''' END) AS ACCT_NM5, ');

            Sql.Add(' (CASE WHEN AA.LEVL < 2 THEN AA.ACCT_CD ELSE '''' END) AS ACCT_CD1, ');
            Sql.Add(' (CASE WHEN AA.LEVL = 2 THEN AA.ACCT_CD ELSE '''' END) AS ACCT_CD2, ');
            Sql.Add(' (CASE WHEN AA.LEVL = 3 THEN AA.ACCT_CD ELSE '''' END) AS ACCT_CD3, ');
            Sql.Add(' (CASE WHEN AA.LEVL = 4 THEN AA.ACCT_CD ELSE '''' END) AS ACCT_CD4, ');
            Sql.Add(' (CASE WHEN AA.LEVL > 4 THEN AA.ACCT_CD ELSE '''' END) AS ACCT_CD5, ');
      }
      Sql.Add(' MAX(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN AA.ACCT_CD ELSE ''000000'' END) AS ACCT_CD3, ');
      Sql.Add(' MAX(BB.ACCT3 ) ACCTCDGROUP, MAX(AA.LEVL) LEVL, MAX(ISNULL(AA.IN_ACCT_YN,''N'')) IN_ACCT_YN, ');
      Sql.Add(' MAX(CC.COMMENTS ) COMMENTS,MAX(CC.PRE_COMMENTS) PRE_COMMENTS,MAX(CC.CHG_RSN ) CHG_RSN,MAX(CC.CTRL_RSN) CTRL_RSN, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.PRE_ALLO_MONY)) AS PRE_ALLO_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.REQ_MONY)) AS REQ_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.CTRL_MONY)) AS CTRL_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.ALLO_MONY)) AS ALLO_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.REQ_Q1)) AS REQ_Q1, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.REQ_Q2)) AS REQ_Q2, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.REQ_Q3)) AS REQ_Q3, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.REQ_Q4)) AS REQ_Q4, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.BASE_BUD)) AS BASE_BUD, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.ALLO_Q1)) AS ALLO_Q1, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.ALLO_Q2)) AS ALLO_Q2, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.ALLO_Q3)) AS ALLO_Q3, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.ALLO_Q4)) AS ALLO_Q4, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CC.ALLO_Q5)) AS ALLO_Q5, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.PRE_ALLO_MONY ELSE 0 END)) AS S_PRE_ALLO_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.REQ_MONY ELSE 0 END)) AS S_REQ_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.CTRL_MONY ELSE 0 END)) AS S_CTRL_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.ALLO_MONY ELSE 0 END)) AS S_ALLO_MONY, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.REQ_Q1 ELSE 0 END)) AS S_REQ_Q1, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.REQ_Q2 ELSE 0 END)) AS S_REQ_Q2, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.REQ_Q3 ELSE 0 END)) AS S_REQ_Q3, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.REQ_Q4 ELSE 0 END)) AS S_REQ_Q4, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.BASE_BUD ELSE 0 END)) AS S_BASE_BUD, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.ALLO_Q1 ELSE 0 END)) AS S_ALLO_Q1, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.ALLO_Q2 ELSE 0 END)) AS S_ALLO_Q2, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.ALLO_Q3 ELSE 0 END)) AS S_ALLO_Q3, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.ALLO_Q4 ELSE 0 END)) AS S_ALLO_Q4, ');
      Sql.Add('          CONVERT(NUMERIC(12,2),SUM(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.ALLO_Q5 ELSE 0 END)) AS S_ALLO_Q5 ');
      Sql.Add('     FROM GCCACCTT AA, GCCACCTT_CON BB, ( ');
      //-----------------------------------------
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
      Sql.Add('         GROUP BY COST_UNT, ACCT_CD, BUD_CD, BUD_SEQNO, HOSPI ) C                                                   ');
      Sql.Add(' WHERE C.COST_UNT  *= B.COST_UNT                                                                                    ');
      Sql.Add('   AND C.ACCT_CD   *= B.ACCT_CD                                                                                     ');
      Sql.Add('   AND C.HOSPI     *= B.HOSPI                                                                                       ');
      Sql.Add('   AND C.BUD_CD    *= B.BUD_CD                                                                                      ');
      Sql.Add('   AND C.BUD_SEQNO *= B.BUD_SEQNO                                                                                   ');
      Sql.Add('   AND C.ACCT_CD    = A.ACCT_CD                                                                                     ');
      //      Sql.Add('   ORDER BY C.BUD_CD, C.ACCT_CD, C.COST_UNT                        ');

      Sql.Add(' ) CC       ');
      Sql.Add(' WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3, BB.ACCT4, BB.ACCT5)       ');
      Sql.Add('   AND AA.LEVL >= ' + st_Level + '       ');
      Sql.Add('   AND BB.ACCT_CD = CC.ACCT_CD       ');
      Sql.Add(' GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL,(CASE WHEN AA.IN_ACCT_YN = ''Y'' THEN CC.COST_UNT ELSE '''' END), CC.HOSPI    ,CC.HOSPI   ,CC.BUD_CD   ,CC.BUD_SEQNO       ');
      Sql.Add(' ORDER BY AA.ACCT_CD, CC.COST_UNT       ');

      SQLWriter(CDSet1);

      Open;
   end;

   Result := CDSet1.RecordCount;
end;

procedure TGC5100S7.CDSet1AfterScroll(DataSet: TDataSet);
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
      Sql.Add('       ''   '' + ISNULL(A.COMMENTS_T,'''')      PRE_COMMENTS, ');
      Sql.Add('       ''''                               COMMENTS, ');
      Sql.Add('       FLOOR( ISNULL(A.REQ_MONY_T,M.ALLO_MONY) / 1000 ) ');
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
      Sql.Add('       ''   '' + ISNULL(A.COMMENTS,M.COMMENTS)      COMMENTS, ');
      Sql.Add('       0                                  PRE_ALLO_MONY, ');
      Sql.Add('       FLOOR( CASE WHEN ISNULL(A.REQ_MONY,0) = 0 THEN ISNULL(M.REQ_MONY,0) ELSE ISNULL(A.REQ_MONY,0) END / 1000 ) ');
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

procedure TGC5100S7.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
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
      PrintBand := False;

   //  if CDSet3.Bof and (CDSet3.RecordCount > 1) then CDSet3.Next;
end;

procedure TGC5100S7.SBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if not (CDSet1.EOF) then
      QuickRep1.NewPage;
end;

procedure TGC5100S7.qrlbl_prePrint(sender: TObject; var Value: string);
begin
   Value := IntToStr(StrToInt(qrlbl_YR.Caption) - 1);
end;

procedure TGC5100S7.qrlbl_yr1Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_YR.Caption;
end;

procedure TGC5100S7.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
var
   wQuery: TADOQuery;
   wCnt: Integer;
begin
end;

procedure TGC5100S7.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   Printed: Boolean;
   isMok: Boolean;
begin
   isMok := not SameText(Trim(CDSet1.FieldByName('IN_ACCT_YN').AsString), 'Y');

   QRDBText2.Enabled := (CDSet1.FieldByName('LEVL').AsInteger = 4) and isMok;
   QRDBText12.Enabled := (CDSet1.FieldByName('LEVL').AsInteger = 3) and isMok;

   //상세 내역이 1개일경우 상세내역을 현재 라인에 출력해준다.
   Printed := (CDSet3.RecordCount = 1);

   QRDBText5.Enabled := not Printed;
   QRDBText3.Enabled := not Printed;
   QRDBText7.Enabled := not Printed;
   QRDBText4.Enabled := not Printed;
   QRDBText10.Enabled := not Printed;

   QRDBText23.Enabled := Printed;
   QRDBText20.Enabled := Printed;
   QRDBText24.Enabled := Printed;
   QRDBText21.Enabled := Printed;
   QRDBText22.Enabled := Printed;

   // 다음줄로 이동한다...
   if Printed then
      self.CDSet3.Next;

end;

procedure TGC5100S7.QRGroup3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   isMok: Boolean;
begin
   isMok := not SameText(Trim(CDSet1.FieldByName('IN_ACCT_YN').AsString), 'Y');

   case CDSet1.FieldByName('LEVL').AsInteger of
      3: QRLabel19.Caption := '계정과목( 목 ):';
      4: QRLabel19.Caption := '계정과목(세목):';
      5: QRLabel19.Caption := '계정과목(보조):';
   end;

   QRDBtxtMOK.Enabled := (CDSet1.FieldByName('LEVL').AsInteger >= 3);
   QRDBtxtSEMOK.Enabled := (CDSet1.FieldByName('LEVL').AsInteger >= 4);
   QRDBtxtBOJO.Enabled := (CDSet1.FieldByName('LEVL').AsInteger >= 5);

   //isMok := SameText(Self.QuickRep1.DataSet.FieldByName('ACCTCDGROUP').AsString, Self.QuickRep1.DataSet.FieldByName('ACCT_CD').AsString);
   // 목계정이 입력계정이면 색깔구분을 주지 않기위해서...

   // 부서코드및 명칭
   QRDBText11.Enabled := not isMok;
   QRDBText13.Enabled := not isMok;

   // 목계정과 보조계정이 같으면..(목계정 출력중이면..)
   if isMok then
   begin
      //그룹벤드
      QRGroup3.Color := $00CECECE;
      //디테일벤드
      DBand1.Color := $00CECECE;
      DBand1.Height := 25;
   end
   else
   begin
      //그룹벤드
      QRGroup3.Color := $00EEEEEE;
      //디테일벤드
      DBand1.Color := clWhite;
      DBand1.Height := 40;
   end;

end;

procedure TGC5100S7.SBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := not SameText(Trim(CDSet1.FieldByName('ACCT_CD3').AsString), '000000');
end;

end.
