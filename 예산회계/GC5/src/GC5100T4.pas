unit GC5100T4;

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
   QuickRpt,
   ExtCtrls,
   Qrctrls,
   Db,
   ADODB,
   Variants;

type
   TGC5100S4 = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      PageFooterBand1: TQRBand;
      qrlbl_bud_cdnm: TQRLabel;
      QRSysData3: TQRSysData;
      QRLabel32: TQRLabel;
      QRShape3: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      qrex_E_B: TQRExpr;
      QRSysData1: TQRSysData;
      QRLabel45: TQRLabel;
      CDSetMaster: TADOQuery;
      QRSysData2: TQRSysData;
      CDSetMasterACCT_CD: TStringField;
      CDSetMasterUSE_PRE2: TBCDField;
      CDSetMasterPRE_ALLO: TBCDField;
      CDSetMasterREQ_MONY: TBCDField;
      CDSetMasterCTRL_MONY: TBCDField;
      CDSetMasterALLO_MONY: TBCDField;
      CDSetMasterACCT_NM: TStringField;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRExpr3: TQRExpr;
      QRGroup1: TQRGroup;
      CDSetMasterDEPT_NM: TStringField;
      CDSetMasterCOST_UNT: TStringField;
      QRBand1: TQRBand;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      QRShape27: TQRShape;
      QRShape28: TQRShape;
      QRShape29: TQRShape;
      QRShape30: TQRShape;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel34: TQRLabel;
      QRLabel35: TQRLabel;
      QRLabel36: TQRLabel;
      qrlbl_pre2: TQRLabel;
      QRLabel2: TQRLabel;
      qrlbl_yr2: TQRLabel;
      qrlbl_yr1: TQRLabel;
      qrlbl_pre: TQRLabel;
      qrlbl_2re: TQRLabel;
      ChildBand1: TQRChildBand;
      QRDBText2: TQRDBText;
      QRLabel37: TQRLabel;
      procedure RatioErrorCheck(sender: TObject; var Value: string);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }
      fFis_Yr: string;
      fCOST_UNT: string;
   public
      function MakeData(AFis_yr, ABud_seqno, ACost_unt, ABud_cd, AAcct_cd: string): LongInt;
   end;

var
   GC5100S4: TGC5100S4;

implementation

uses GCCommon,
   mUtils,
   GC7DMT,
   GC5101T,
   GC5100T;

{$R *.DFM}

function TGC5100S4.MakeData(AFis_yr, ABud_seqno, ACost_unt, ABud_cd, AAcct_cd: string): LongInt;
var
   lQuery: TADOQuery;
   llRc, iLp: Integer;
begin

   fFis_Yr := AFIs_Yr;                            //출력회계년도
   fCOST_UNT := ACost_unt;

   self.QuickRep1.ReportTitle := AFIs_Yr + '년도 예산 요구 및 조정 총괄표';
   qrlbl_bud_cdnm.Caption := GC5101S.dblcombx_Bud_Cd.Text + ' ' + '예산';

   // 부서의 예산계정과목과 상위계정 조회
   with CDSetMaster do
   begin
      SQL.Clear;
      SQL.Text := ' SELECT CC.COST_UNT, DD.DEPT_NM, AA.ACCT_CD, ' + #13
         + '        RIGHT(''　　　　'', (AA.LEVL-1) * 2) + AA.ACCT_CD + ''　'' + AA.ACCT_NM ACCT_NM, ' + #13
         + '        SUM(ISNULL(CC.USED_PRE2,0)) USE_PRE2, ' + #13
         + '        SUM(ISNULL(CC.PRE_ALLO,0 )) PRE_ALLO, ' + #13
         + '        SUM(ISNULL(CC.REQ_MONY,0 )) REQ_MONY, ' + #13
         + '        SUM(ISNULL(CC.CTRL_MONY,0)) CTRL_MONY, ' + #13
         + '        SUM(ISNULL(CC.ALLO_MONY,0)) ALLO_MONY ' + #13
         + '   FROM GCCACCTT AA, GCCACCTT_CON BB, CCDEPART DD, ( ' + #13
         + '        SELECT A.COST_UNT, A.ACCT_CD, ' + #13
         + '               SUM(ISNULL(A.USED_MONY, A.ESTI_MONY)/1000 ' + #13
         + '               * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)) USED_PRE2, ' + #13
         + '               0 REQ_MONY, ' + #13
         + '               0 CTRL_MONY, ' + #13
         + '               0 ALLO_MONY, ' + #13
         + '               0 PRE_ALLO ' + #13
         + '          FROM GCBGAGRT A, GCCACCTT C ' + #13
         + '         WHERE A.BUD_DTE  LIKE ''' + intTostr(strToint(AFis_yr) - 2) + '%'' ' + #13
         + '           AND A.COST_UNT LIKE ''' + ACost_unt + '%'' ' + #13
         + '           AND A.ACCT_CD  LIKE ''' + AAcct_cd + '%'' ' + #13
         + '           AND A.BUD_CD   LIKE ''' + ABud_cd + '%'' ' + #13
         + '           AND A.ACCT_CD = C.ACCT_CD ' + #13
         + '         GROUP BY A.COST_UNT, A.ACCT_CD ' + #13
         + '         UNION ALL ' + #13
         + '        SELECT A.COST_UNT, A.ACCT_CD, ' + #13
         + '               0, ' + #13
         + '               FLOOR(SUM(CASE A.FIS_YR WHEN ''' + AFis_yr + ''' THEN ' + #13
         + '                   ISNULL(A.REQ_MONY,0)/1000 * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '               ELSE 0 END))  REQ_MONY, ' + #13
         + '               FLOOR(SUM(CASE A.FIS_YR WHEN ''' + AFis_yr + ''' THEN ' + #13
         + '                   ISNULL(A.CTRL_MONY,0)/1000 * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '               ELSE 0 END))  CTRL_MONY, ' + #13
         + '               FLOOR(SUM(CASE A.FIS_YR WHEN ''' + AFis_yr + ''' THEN ' + #13
         + '                   CASE A.ACT_STEP WHEN ''1'' THEN 0 ELSE ' + #13
         + '                       ISNULL(A.ALLO_MONY,0)/1000 * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '                   END ELSE 0 END)) ALLO_MONY, ' + #13
         + '               FLOOR(SUM(CASE A.FIS_YR WHEN ''' + AFis_yr + ''' THEN 0 ELSE ' + #13
         + '                   CASE A.ACT_STEP WHEN ''1'' THEN 0 ELSE ' + #13
         + '                       ISNULL(A.ALLO_MONY,0)/1000 * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '                   END END)) PRE_ALLO ' + #13
         + '          FROM GCBGBGTT A, GCCACCTT C ' + #13
         + '         WHERE A.FIS_YR   IN (''' + intTostr(strToint(AFis_yr) - 1) + ''', ''' + AFis_yr + ''') ' + #13
         + '           AND A.COST_UNT LIKE ''' + ACost_unt + '%'' ' + #13
         + '           AND A.ACCT_CD  LIKE ''' + AAcct_cd + '%'' ' + #13
         + '           AND A.BUD_CD   LIKE ''' + ABud_cd + '%'' ' + #13
         + '           AND A.ACCT_CD = C.ACCT_CD ' + #13
         + '         GROUP BY A.COST_UNT, A.ACCT_CD ) CC ' + #13
         + ' WHERE AA.ACCT_CD IN (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) ' + #13
         + '   AND AA.LEVL <= 6 ' + #13
         + '   AND BB.ACCT_CD = CC.ACCT_CD ' + #13
         + '   AND CC.COST_UNT = DD.DEPT_CD ' + #13
         + ' GROUP BY CC.COST_UNT, DD.DEPT_NM, AA.ACCT_CD,AA.ACCT_NM,AA.LEVL ' + #13
         + ' ORDER BY 1, 2 ' + #13;

      SQLWriter(CDSetMaster);

      open;
      if Recordcount = 0 then
      begin
         Result := 0;
         MessageDlg('출력할 자료가 없습니다', mtWarning, [mbOK], 0);
         exit;
      end;

      Result := RecordCount;
   end;
end;

procedure TGC5100S4.RatioErrorCheck(sender: TObject; var Value: string);
begin
   if pos('Can', Value) > 0 then
      Value := '0';
end;

procedure TGC5100S4.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if not self.QuickRep1.DataSet.Bof then
      self.QuickRep1.NewPage;

   qrlbl_2re.Caption := IntToStr(StrToInt(self.fFis_yr) - 2);
   qrlbl_pre.Caption := IntToStr(StrToInt(self.fFis_yr) - 1);

   qrlbl_yr1.Caption := self.fFis_yr;
   qrlbl_yr2.Caption := self.fFis_yr;
   QRLabel2.Caption := self.fFis_yr;
   qrlbl_pre2.Caption := self.fFis_yr;
end;

end.
