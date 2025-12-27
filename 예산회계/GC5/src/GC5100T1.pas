unit GC5100T1;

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
   Variants,
   DB,
   ADODB,
   QRCtrls,
   QuickRpt,
   ExtCtrls;

type
   TGC5100S1 = class(TForm)
      CDSet1: TADOQuery;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1Ca2RE: TCurrencyField;
      CDSet1Ca1RE: TCurrencyField;
      CDSet1ACT_STEP: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1PRE_ALLO_MONY: TFloatField;
      CDSet1REQ_MONY: TFloatField;
      CDSet1CTRL_MONY: TFloatField;
      CDSet1ALLO_MONY: TFloatField;
      CDSet1REQ_Q1: TFloatField;
      CDSet1REQ_Q2: TFloatField;
      CDSet1REQ_Q3: TFloatField;
      CDSet1REQ_Q4: TFloatField;
      CDSet1BASE_BUD: TFloatField;
      CDSet1ALLO_Q1: TFloatField;
      CDSet1ALLO_Q2: TFloatField;
      CDSet1ALLO_Q3: TFloatField;
      CDSet1ALLO_Q4: TFloatField;
      CDSet1ALLO_Q5: TFloatField;
      CDSet1BUD_SEQNO: TStringField;
      CDSet1LuACT_STEP: TStringField;
      CDSet1CHG_RSN: TStringField;
      CDSet1PRE_COMMENTS: TStringField;
      CDSet1CTRL_RSN: TStringField;
      CDSet1REL_MONY: TFloatField;
      CDSet2: TADOQuery;
      CDSet2COST_UNT: TStringField;
      CDSet2BUD_CD: TStringField;
      CDSet2ACCT_CD: TStringField;
      CDSet2BUD_SEQNO: TStringField;
      CDSet2USED_PRE2: TFloatField;
      CDSet2USED_PRE1: TFloatField;
      QuickRep1: TQuickRep;
      DBand1: TQRBand;
      QRShape30: TQRShape;
      QRShape24: TQRShape;
      QRShape23: TQRShape;
      QRShape29: TQRShape;
      QRShape28: TQRShape;
      QRShape27: TQRShape;
      QRShape26: TQRShape;
      QRShape25: TQRShape;
      QRDBText12: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText2: TQRDBText;
      QRExpr8: TQRExpr;
      QRDBText10: TQRDBText;
      QRGroup1: TQRGroup;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      QRLabel43: TQRLabel;
      QRLabel51: TQRLabel;
      SBand1: TQRBand;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRLabel21: TQRLabel;
      QRShape19: TQRShape;
      QRShape21: TQRShape;
      QRShape31: TQRShape;
      PageFooterBand1: TQRBand;
      QRSysData1: TQRSysData;
      QRLabel45: TQRLabel;
      QRGroup2: TQRGroup;
      QRDBText1: TQRDBText;
      QRLabel3: TQRLabel;
      SBand2: TQRBand;
      QRShape50: TQRShape;
      QRShape46: TQRShape;
      QRShape45: TQRShape;
      QRShape47: TQRShape;
      QRShape51: TQRShape;
      QRShape44: TQRShape;
      QRLabel50: TQRLabel;
      QRDBText9: TQRDBText;
      QRShape3: TQRShape;
      QRShape20: TQRShape;
      QRBand1: TQRBand;
      QRBand2: TQRBand;
      QRDBText11: TQRDBText;
      QRDBText13: TQRDBText;
      QRLabel49: TQRLabel;
      QRLabel52: TQRLabel;
      CDSet1HOSPI: TStringField;
      CDSet2LuCOST_UNT: TStringField;
      QRLabel22: TQRLabel;
      qrlbl_page: TQRLabel;
      QRLabel47: TQRLabel;
      QRShape1: TQRShape;
      QRShape22: TQRShape;
      QRShape10: TQRShape;
      QRShape5: TQRShape;
      QRShape4: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      qrlbl_2re: TQRLabel;
      qrlbl_pre: TQRLabel;
      qrlbl_1re: TQRLabel;
      qrlbl_yr1: TQRLabel;
      qrlbl_yr2: TQRLabel;
      qrlbl_pre2: TQRLabel;
      QRLabel2: TQRLabel;
      QRShape13: TQRShape;
      QRShape2: TQRShape;
      QRShape32: TQRShape;
      QRShape34: TQRShape;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRShape38: TQRShape;
      QRShape39: TQRShape;
      QRShape40: TQRShape;
      QRLabel5: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel25: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel29: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel33: TQRLabel;
      QRLabel34: TQRLabel;
      QRLabel35: TQRLabel;
      QRLabel37: TQRLabel;
      QRLabel38: TQRLabel;
      QRLabel39: TQRLabel;
      QRLabel40: TQRLabel;
      QRLabel41: TQRLabel;
      QRLabel44: TQRLabel;
      QRLabel32: TQRLabel;
      QRLabel42: TQRLabel;
      QRShape33: TQRShape;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr11: TQRExpr;
      QRExpr13: TQRExpr;
      QRExpr14: TQRExpr;
      QRExpr15: TQRExpr;
      QRExpr16: TQRExpr;
      QRExpr1: TQRExpr;
      QRExpr4: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr9: TQRExpr;
      QRExpr12: TQRExpr;
      QRExpr17: TQRExpr;
      QRExpr18: TQRExpr;
      QRSysData3: TQRSysData;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure qrlbl_yr2Print(sender: TObject; var Value: string);
      procedure qrlbl_1rePrint(sender: TObject; var Value: string);
      procedure qrlbl_2rePrint(sender: TObject; var Value: string);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure SBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure SBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure qrlbl_pagePrint(sender: TObject; var Value: string);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure FormShow(Sender: TObject);
      procedure RatioErrorCheck(sender: TObject; var Value: string);
   private
      fColHeaderPrn: Boolean;
      fYear: string;
   public
      { Public declarations }
      procedure pc_Ceset1_pro(st_FisYr, st_Budseq, st_CostUnt, st_Acct, st_ActStep, st_BudCd: string);
   end;

var
   GC5100S1: TGC5100S1;

implementation

uses GC7DMT,
   GCCommon,
   GC5100T,
   GC5101T;

{$R *.DFM}

procedure TGC5100S1.pc_Ceset1_pro(st_FisYr, st_Budseq, st_CostUnt, st_Acct, st_ActStep, st_BudCd: string);
begin
   fYear := st_FisYr;

   with CDSet1 do
   begin
      Close;
      sql.Clear;
      sql.Add('    SELECT C.FIS_YR                                 FIS_YR   ,                                           ');
      sql.Add('           C.HOSPI                                  HOSPI    ,                                           ');
      sql.Add('           C.COST_UNT                               COST_UNT ,                                           ');
      sql.Add('           C.ACCT_CD                                ACCT_CD  ,                                           ');
      sql.Add('           C.BUD_CD                                 BUD_CD   ,                                           ');
      sql.Add('           CONVERT(VARCHAR(10), C.BUD_SEQNO)        BUD_SEQNO,                                           ');
      sql.Add('           C.COMMENTS                               COMMENTS ,                                           ');
      sql.Add('           A.PRE_COMMENTS                           PRE_COMMENTS,                                        ');
      sql.Add('           C.ACT_STEP                               ACT_STEP ,                                           ');
      sql.Add('           C.CHG_RSN                                CHG_RSN  ,                                           ');
      sql.Add('           C.CTRL_RSN                               CTRL_RSN ,                                           ');
      sql.Add('           FLOOR(ISNULL(A.PRE_ALLO_MONY /1000, 0))  PRE_ALLO_MONY,                                       ');
      sql.Add('           FLOOR(ISNULL(C.REQ_MONY /1000, 0))       REQ_MONY ,                                           ');
      sql.Add('           FLOOR(ISNULL(C.CTRL_MONY/1000, 0))       CTRL_MONY,                                           ');
      sql.Add('           FLOOR(ISNULL(C.ALLO_MONY/1000, 0))       ALLO_MONY,                                           ');
      sql.Add('           FLOOR(ISNULL(C.Q1/1000, 0))              REQ_Q1   ,                                           ');
      sql.Add('           FLOOR(ISNULL(C.Q2/1000, 0))              REQ_Q2   ,                                           ');
      sql.Add('           FLOOR(ISNULL(C.Q3/1000, 0))              REQ_Q3   ,                                           ');
      sql.Add('           FLOOR(ISNULL(C.Q4/1000, 0))              REQ_Q4   ,                                           ');
      sql.Add('           FLOOR(ISNULL(B.BASE_BUD/1000, 0))        BASE_BUD ,                                           ');
      sql.Add('           FLOOR(ISNULL(B.Q1/1000, 0))              ALLO_Q1  ,                                           ');
      sql.Add('           FLOOR(ISNULL(B.Q2/1000, 0))              ALLO_Q2  ,                                           ');
      sql.Add('           FLOOR(ISNULL(B.Q3/1000, 0))              ALLO_Q3  ,                                           ');
      sql.Add('           FLOOR(ISNULL(B.Q4/1000, 0))              ALLO_Q4  ,                                           ');
      sql.Add('           FLOOR(ISNULL(B.Q5/1000, 0))              ALLO_Q5  ,                                           ');
      sql.Add('           FLOOR(ISNULL(B.REL_MONY,0))              REL_MONY ,                                           ');
      sql.Add('           ''Q''                                    RECORD_TYPE                                          ');
      sql.Add('  FROM                                                                                                   ');
      sql.Add('       (SELECT A.COST_UNT        COST_UNT,                                                                 ');
      sql.Add('               A.HOSPI           HOSPI   ,                                                                 ');
      sql.Add('               A.ACCT_CD         ACCT_CD ,                                                                 ');
      sql.Add('               A.BUD_CD          BUD_CD  ,                                                                 ');
      sql.Add('               A.BUD_SEQNO       BUD_SEQNO,                                                                ');
      sql.Add('               A.COMMENTS        PRE_COMMENTS,                                                             ');
      sql.Add('               CASE A.ACT_STEP WHEN ''1'' THEN 0 ELSE  ISNULL(A.ALLO_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) END     PRE_ALLO_MONY                     ');
      sql.Add('          FROM GCBGBGTT A, GCCACCTT C                                                                                  ');
      sql.Add('         WHERE A.FIS_YR = CONVERT(VARCHAR(4),CONVERT(INTEGER,''' + st_FisYr + ''')-1)                          ');
      sql.Add('           AND A.COST_UNT  LIKE  ''' + st_CostUnt + '%''                                                    ');
      sql.Add('           AND A.ACCT_CD   LIKE  ''' + st_Acct + '%''                                                       ');
      sql.Add('           AND A.BUD_CD    LIKE ''' + st_BudCd + '%''                                                   ');
      sql.Add('           AND A.ACCT_CD = C.ACCT_CD ) A,                                                  ');
      sql.Add('       (SELECT A.FIS_YR            FIS_YR,                                                                 ');
      sql.Add('               A.HOSPI             HOSPI   ,                                                               ');
      sql.Add('               A.COST_UNT          COST_UNT,                                                               ');
      sql.Add('               A.ACCT_CD           ACCT_CD ,                                                               ');
      sql.Add('               A.BUD_CD            BUD_CD  ,                                                               ');
      sql.Add('               A.BUD_SEQNO         BUD_SEQNO,                                                              ');
      sql.Add('               SUM(ISNULL(A.BASE_BUD,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) )     BASE_BUD,                                                               ');
      sql.Add('               SUM(CASE (CONVERT(INT,A.FIS_MONTH)-1)/3*3+1  WHEN  1 THEN ISNULL(A.BASE_BUD,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ELSE 0 END) Q1,          ');
      sql.Add('               SUM(CASE (CONVERT(INT,A.FIS_MONTH)-1)/3*3+1  WHEN  4 THEN ISNULL(A.BASE_BUD,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ELSE 0 END) Q2,          ');
      sql.Add('               SUM(CASE (CONVERT(INT,A.FIS_MONTH)-1)/3*3+1  WHEN  7 THEN ISNULL(A.BASE_BUD,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ELSE 0 END) Q3,          ');
      sql.Add('               SUM(CASE (CONVERT(INT,A.FIS_MONTH)-1)/3*3+1  WHEN 10 THEN ISNULL(A.BASE_BUD,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ELSE 0 END) Q4,          ');
      sql.Add('               SUM(CASE A.FIS_MONTH WHEN ''99'' THEN ISNULL(A.BASE_BUD,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ELSE 0 END)   Q5 ,                           ');
      sql.Add('               SUM((ISNULL(ADD_BUD, 0) + ISNULL(TRANS_BUD,0) + ISNULL(ESTI_MONY,0)) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) )   REL_MONY           ');
      sql.Add('          FROM GCBGEXTT A, GCCACCTT C                                                                                  ');
      sql.Add('         WHERE A.FIS_YR       = ''' + st_FisYr + '''                                                       ');
      sql.Add('           AND A.COST_UNT  LIKE  ''' + st_CostUnt + '%''                                                    ');
      sql.Add('           AND A.ACCT_CD   LIKE  ''' + st_Acct + '%''                                                       ');
      sql.Add('           AND A.BUD_CD    LIKE ''' + st_BudCd + '%''                                                       ');
      sql.Add('           AND A.ACCT_CD = C.ACCT_CD                                                      ');
      sql.Add('      GROUP BY A.FIS_YR, A.HOSPI, A.COST_UNT, A.ACCT_CD, A.BUD_CD, A.BUD_SEQNO  ) B,                                 ');
      sql.Add('      (SELECT  A.FIS_YR          FIS_YR  ,                                                                 ');
      sql.Add('               A.HOSPI           HOSPI   ,                                                                 ');
      sql.Add('               A.COST_UNT        COST_UNT,                                                                 ');
      sql.Add('               A.ACCT_CD         ACCT_CD ,                                                                 ');
      sql.Add('               A.BUD_CD          BUD_CD  ,                                                                 ');
      sql.Add('               A.BUD_SEQNO       BUD_SEQNO,                                                                ');
      sql.Add('               A.ACT_STEP        ACT_STEP,                                                                 ');
      sql.Add('               A.COMMENTS        COMMENTS,                                                                 ');
      sql.Add('               A.CHG_RSN         CHG_RSN ,                                                                 ');
      sql.Add('               A.CTRL_RSN        CTRL_RSN,                                                                 ');
      sql.Add('               ISNULL(A.REQ_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)       REQ_MONY,                                                                 ');
      sql.Add('               ISNULL(A.CTRL_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)      CTRL_MONY,                                                                ');
      sql.Add('               CASE A.ACT_STEP WHEN ''1'' THEN 0 ELSE ISNULL(A.ALLO_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) END  ALLO_MONY,                            ');
      sql.Add('               ISNULL(A.Q1,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)              Q1,                                                                       ');
      sql.Add('               ISNULL(A.Q2,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)             Q2,                                                                       ');
      sql.Add('               ISNULL(A.Q3,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)             Q3,                                                                       ');
      sql.Add('               ISNULL(A.Q4,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)             Q4                                                                        ');
      sql.Add('         FROM  GCBGBGTT A, GCCACCTT C                                                                                 ');
      sql.Add('         WHERE A.FIS_YR      =  ''' + st_FisYr + '''                                                       ');
      sql.Add('           AND A.COST_UNT  LIKE ''' + st_CostUnt + '%''                                                     ');
      sql.Add('           AND A.ACCT_CD   LIKE ''' + st_Acct + '%''                                                        ');
      sql.Add('           AND A.ACT_STEP  LIKE ''' + st_ActStep + '%''                                                     ');
      sql.Add('           AND A.BUD_CD    LIKE ''' + st_BudCd + '%''                                                   ');
      sql.Add('           AND A.ACCT_CD = C.ACCT_CD  )C                                                 ');
      sql.Add(' WHERE C.FIS_YR    *= B.FIS_YR                                                                           ');
      sql.Add('   AND C.COST_UNT  *= B.COST_UNT                                                                         ');
      sql.Add('   AND C.ACCT_CD   *= B.ACCT_CD                                                                          ');
      sql.Add('   AND C.BUD_CD    *= B.BUD_CD                                                                           ');
      sql.Add('   AND C.BUD_SEQNO *= B.BUD_SEQNO                                                                        ');
      sql.Add('   AND C.HOSPI     *= B.HOSPI                                                                            ');
      sql.Add('   AND C.COST_UNT  *= A.COST_UNT                                                                         ');
      sql.Add('   AND C.ACCT_CD   *= A.ACCT_CD                                                                          ');
      sql.Add('   AND C.BUD_CD    *= A.BUD_CD                                                                           ');
      sql.Add('   AND C.BUD_SEQNO *= A.BUD_SEQNO                                                                        ');
      sql.Add('   AND C.HOSPI     *= A.HOSPI                                                                            ');
      sql.Add(' ORDER BY C.COST_UNT, C.BUD_CD, C.ACCT_CD                                                                ');

      SQLWriter(CDSet1);

   end;
end;

procedure TGC5100S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5100S1.qrlbl_yr2Print(sender: TObject; var Value: string);
begin
   Value := fYear;
end;

procedure TGC5100S1.qrlbl_1rePrint(sender: TObject; var Value: string);
begin
   Value := IntToStr(StrToInt(fYear) - 1);
end;

procedure TGC5100S1.qrlbl_2rePrint(sender: TObject; var Value: string);
begin
   Value := IntToStr(StrToInt(fYear) - 2);
end;

procedure TGC5100S1.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSet2 do
   begin
      Close;
      sql.Clear;
      sql.Add(' 	SELECT B.COST_UNT               COST_UNT ,                                              ');
      sql.Add(' 	       B.BUD_CD                 BUD_CD   ,                                              ');
      sql.Add(' 	       B.ACCT_CD                ACCT_CD  ,                                              ');
      sql.Add(' 	       CONVERT(VARCHAR(10), B.BUD_SEQNO)   BUD_SEQNO,                                   ');
      sql.Add(' 	       ISNULL(A.USED_MONY,0)    USED_PRE2,                                              ');
      sql.Add(' 	       ISNULL(B.USED_MONY,0)    USED_PRE1                                               ');
      sql.Add(' 	FROM                                                                                    ');
      sql.Add(' 	   (SELECT   A.COST_UNT     ,                                                           ');
      sql.Add(' 	             A.BUD_CD       ,                                                           ');
      sql.Add(' 	             A.ACCT_CD      ,                                                           ');
      sql.Add(' 	             A.BUD_SEQNO    ,                                                           ');
      sql.Add(' 	             SUM(ISNULL(A.USED_MONY,ISNULL(A.ESTI_MONY,0))                              ');
      sql.Add(' 	   * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ) USED_MONY    ');
      sql.Add(' 	      FROM GCBGAGRT A, GCCACCTT C                                                       ');
      sql.Add(' 	     WHERE A.BUD_DTE LIKE CONVERT(VARCHAR(4), CONVERT(INTEGER, ''' + fYear + ''')-2) + ''%''  ');
      sql.Add(' 	       AND A.HOSPI      =  ''' + CDSet1.FieldByName('HOSPI').AsString + '''             ');
      sql.Add(' 	       AND CONVERT(VARCHAR(10), A.BUD_SEQNO)  =  ''' + CDSet1.FieldByName('BUD_SEQNO').AsString + '''    ');
      sql.Add(' 	       AND A.COST_UNT   =  ''' + CDSet1.FieldByName('COST_UNT').AsString + '''            ');
      sql.Add(' 	       AND A.BUD_CD     =  ''' + CDSet1.FieldByName('BUD_CD').AsString + '''              ');
      sql.Add(' 	       AND A.ACCT_CD    =  ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''             ');
      sql.Add(' 	       AND A.AGRE_STEP   = ''3''                                                          ');
      sql.Add(' 	       AND A.ACCT_CD = C.ACCT_CD                                                          ');
      sql.Add(' 	  GROUP BY A.COST_UNT, A.BUD_CD,  A.ACCT_CD, A.BUD_SEQNO )  A,                            ');
      sql.Add(' 	   (SELECT A.COST_UNT   ,                                                                 ');
      sql.Add(' 		   A.BUD_CD     ,                                                                       ');
      sql.Add(' 		   A.ACCT_CD    ,                                                                       ');
      sql.Add(' 		   A.BUD_SEQNO  ,                                                                       ');
      sql.Add(' 		   SUM(ISNULL(A.USED_MONY, ISNULL(A.ESTI_MONY,0)) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) )USED_MONY                                   ');
      sql.Add('               FROM GCBGAGRT A, GCCACCTT C                                                   ');
      sql.Add(' 	     WHERE A.BUD_DTE  BETWEEN CONVERT(VARCHAR(4), CONVERT(INTEGER, ''' + fYear + ''')-1) + ''0101'' ');
      sql.Add(' 	                        AND CONVERT(VARCHAR(4), CONVERT(INTEGER, ''' + fYear + ''')-1) + ''0630'' ');
      //    sql.Add(' 	                        AND CONVERT(VARCHAR(4), CONVERT(INTEGER, ''' + fYear + ''')-1) + ''0831'' ');
      sql.Add(' 	       AND A.HOSPI     =  ''' + CDSet1.FieldByName('HOSPI').AsString + '''                ');
      sql.Add(' 	       AND CONVERT(VARCHAR(10), A.BUD_SEQNO)  =  ''' + CDSet1.FieldByName('BUD_SEQNO').AsString + ''' ');
      sql.Add(' 	       AND A.COST_UNT  =  ''' + CDSet1.FieldByName('COST_UNT').AsString + '''             ');
      sql.Add(' 	       AND A.BUD_CD    =  ''' + CDSet1.FieldByName('BUD_CD').AsString + '''               ');
      sql.Add(' 	       AND A.ACCT_CD   =  ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''              ');
      sql.Add(' 	       AND A.AGRE_STEP = ''3''                                                            ');
      sql.Add(' 	       AND A.ACCT_CD = C.ACCT_CD                                                         ');
      sql.Add(' 	  GROUP BY A.COST_UNT, A.BUD_CD,  A.ACCT_CD, A.BUD_SEQNO   )  B                                 ');
      sql.Add(' WHERE A.COST_UNT     = B.COST_UNT                                                       ');
      sql.Add('  	AND A.BUD_CD       = B.BUD_CD                                                         ');
      sql.Add('  	AND A.ACCT_CD      = B.ACCT_CD                                                        ');
      sql.Add('  	AND A.BUD_SEQNO    = B.BUD_SEQNO                                                      ');

      SQLWriter(CDSet1, True);

      Open;
   end;

   if CDSet2.Eof then
   begin
      CDSet1.FieldByName('Ca2RE').AsFloat := 0;
      CDSet1.FieldByName('Ca1RE').AsFloat := 0;
   end
   else
   begin
      CDSet1.FieldByName('Ca2RE').AsFloat := CDSet2.FieldByName('USED_PRE2').AsFloat;
      CDSet1.FieldByName('Ca1RE').AsFloat := CDSet2.FieldByName('USED_PRE1').AsFloat;
   end;
   CDSet2.Close;
end;

procedure TGC5100S1.SBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   SBand1.ForceNewPage := (CDSet1.RecordCount <> QuickRep1.RecordCount);
end;

procedure TGC5100S1.SBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   qrlbl_page.Tag := 0;
   if CDSet1.RecNo < CDSet1.RecordCount then
      QuickRep1.NewPage;
end;

procedure TGC5100S1.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fColHeaderPrn := True;                         // Flag변수 설정-컬럼헤더 출력
end;

procedure TGC5100S1.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   //2Page부터는 그룹헤더 출력하지 않음
   if qrlbl_Page.Tag > 1 then
   begin
      PrintBand := False;
      Exit;
   end;
end;

procedure TGC5100S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin

   fColHeaderPrn := False;
   QRGroup2.Height := 0;
   qrlbl_page.Tag := 0;

end;

procedure TGC5100S1.qrlbl_pagePrint(sender: TObject; var Value: string);
begin
   (* 페이지는 Group1(부서별)에 따라서 증가해야함-계산해서 보여줌*)

   qrlbl_page.Tag := qrlbl_page.Tag + 1;
   Value := Format('%d', [qrlbl_page.Tag]);
end;

procedure TGC5100S1.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := not (qrlbl_page.Tag = 0);
end;

procedure TGC5100S1.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSetCU_pro;
end;

procedure TGC5100S1.RatioErrorCheck(sender: TObject; var Value: string);
begin
   if pos('Can', Value) > 0 then
      Value := '0';
end;

end.
