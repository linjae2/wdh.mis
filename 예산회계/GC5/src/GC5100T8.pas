unit GC5100T8;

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
   TGC5100S8 = class(TForm)
      CDSet1: TADOQuery;
      CDSetMaster: TADOQuery;
      CDSetMasterACCT_CD: TStringField;
      CDSetMasterUSE_PRE2: TBCDField;
      CDSetMasterPRE_ALLO: TBCDField;
      CDSetMasterREQ_MONY: TBCDField;
      CDSetMasterCTRL_MONY: TBCDField;
      CDSetMasterALLO_MONY: TBCDField;
      CDSetMasterACCT_NM: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1USE_PRE2: TBCDField;
      CDSet1PRE_ALLO: TBCDField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1CTRL_MONY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRShape3: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      qrex_E_B: TQRExpr;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRExpr3: TQRExpr;
      PageHeaderBand1: TQRBand;
      qrlbl_bud_cdnm: TQRLabel;
      qrlbl_dept: TQRLabel;
      QRSysData3: TQRSysData;
      QRLabel32: TQRLabel;
      QRSysData2: TQRSysData;
      PageFooterBand1: TQRBand;
      QRSysData1: TQRSysData;
      QRLabel45: TQRLabel;
      QRSubDetail1: TQRSubDetail;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      ChildBand1: TQRChildBand;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape11: TQRShape;
      QRShape10: TQRShape;
      QRShape9: TQRShape;
      QRShape6: TQRShape;
      QRShape5: TQRShape;
      QRShape4: TQRShape;
      qrlbl_2re: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      qrlbl_pre: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      qrlbl_yr1: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      qrlbl_yr2: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      qrlbl_pre2: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure RatioErrorCheck(sender: TObject; var Value: string);
   private
      { Private declarations }
      fFis_Yr: string;
      fCOST_UNT: string;

   public
      function MakeData(AFis_yr, ABud_seqno, ACost_unt, ABud_cd, AAcct_cd: string): LongInt;
   end;

var
   GC5100S8: TGC5100S8;

implementation

uses GCCommon,
   mUtils,
   GC7DMT,
   GC5101T,
   GC5100T;

{$R *.DFM}

function TGC5100S8.MakeData(AFis_yr, ABud_seqno, ACost_unt, ABud_cd, AAcct_cd: string): LongInt;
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
      SQL.Text := ' SELECT AA.ACCT_CD, ' + #13
         + '        RIGHT(''　　　　'', (AA.LEVL-1) * 2) + AA.ACCT_CD + ''　'' + AA.ACCT_NM ACCT_NM, ' + #13
         + '        SUM(ISNULL(CC.USED_PRE2,0)) USE_PRE2, ' + #13
         + '        SUM(ISNULL(CC.PRE_ALLO,0 )) PRE_ALLO, ' + #13
         + '        SUM(ISNULL(CC.REQ_MONY,0 )) REQ_MONY, ' + #13
         + '        SUM(ISNULL(CC.CTRL_MONY,0)) CTRL_MONY, ' + #13
         + '        SUM(ISNULL(CC.ALLO_MONY,0)) ALLO_MONY ' + #13
         + '   FROM GCCACCTT AA, GCCACCTT_CON BB,( ' + #13
         + '        SELECT A.ACCT_CD, ' + #13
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
         + '         GROUP BY A.ACCT_CD ' + #13
         + '         UNION ALL ' + #13
         + '        SELECT A.ACCT_CD, ' + #13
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
         + '         GROUP BY A.ACCT_CD ) CC ' + #13
         + ' WHERE AA.ACCT_CD IN (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) ' + #13
         + '   AND AA.LEVL <= 6 ' + #13
         + '   AND BB.ACCT_CD = CC.ACCT_CD ' + #13
         + ' GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL ' + #13;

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

procedure TGC5100S8.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   with CDSet1 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' SELECT A.COST_UNT COST_UNT, ' + #13
         + '          A.COST_UNT + ''　'' + D.DEPT_NM DEPT_NM, ' + #13
         + '          ISNULL(ROUND(C.USED_PRE2/1000, 0), 0) USE_PRE2, ' + #13
         + '          ISNULL(A.PRE_ALLO /1000, 0) PRE_ALLO , ' + #13
         + '          ISNULL(A.REQ_MONY /1000, 0) REQ_MONY , ' + #13
         + '          ISNULL(A.CTRL_MONY/1000, 0) CTRL_MONY, ' + #13
         + '          ISNULL(A.ALLO_MONY/1000, 0) ALLO_MONY ' + #13
         + '     FROM CCDEPART D,  ' + #13
         // 조회회계년도 실행예산 총배정액
      + '         (SELECT A.COST_UNT COST_UNT, ' + #13
         + '                 SUM(ISNULL(A.BASE_BUD, 0) ' + #13
         + '                 * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)) BASE_BUD ' + #13
         + '            FROM GCBGEXTT A, GCCACCTT C ' + #13
         + '           WHERE A.FIS_YR = ''' + fFis_YR + ''' ' + #13
         + '             AND A.BUD_SEQNO = CONVERT(INTEGER, '''') ' + #13
         + '             AND A.ACCT_CD = ''' + CDSetMaster.FieldByName('ACCT_CD').AsString + ''' ' + #13
         + '             AND A.COST_UNT LIKE ''' + fCost_unt + '%'' ' + #13
         + '             AND A.ACCT_CD = C.ACCT_CD ' + #13
         + '           GROUP BY A.COST_UNT) B, ' + #13
         // 조회회계년도 2년전 실적
      + '         (SELECT A.COST_UNT COST_UNT, ' + #13
         + '                 SUM(ISNULL(A.USED_MONY,ISNULL(A.ESTI_MONY,0)) ' + #13
         + '                 * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END)) USED_PRE2 ' + #13
         + '            FROM GCBGAGRT A, GCCACCTT C ' + #13
         + '           WHERE A.BUD_DTE LIKE ''' + intTostr(strToint(fFis_YR) - 2) + '%'' ' + #13
         + '             AND A.ACCT_CD = ''' + CDSetMaster.FieldByName('ACCT_CD').AsString + ''' ' + #13
         + '             AND A.COST_UNT LIKE ''' + fCost_unt + '%'' ' + #13
         + '             AND A.ACCT_CD = C.ACCT_CD ' + #13
         + '             AND A.AGRE_STEP = ''3'' ' + #13
         + '           GROUP BY A.COST_UNT) C, ' + #13
         // 조회회계년도 예산 요구액과 1년전 예산 배정액
      + '         (SELECT A.COST_UNT COST_UNT, ' + #13
         + '                 SUM(CASE A.FIS_YR WHEN ''' + fFis_YR + ''' THEN ' + #13
         + '                     ISNULL(A.REQ_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '                 ELSE 0 END) REQ_MONY, ' + #13
         + '                 SUM(CASE A.FIS_YR WHEN ''' + fFis_YR + ''' THEN ' + #13
         + '                     ISNULL(A.CTRL_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '                 ELSE 0 END) CTRL_MONY, ' + #13
         + '                 SUM(CASE A.FIS_YR WHEN ''' + fFis_YR + ''' THEN ' + #13
         + '                     CASE A.ACT_STEP WHEN ''1'' THEN 0 ELSE ' + #13
         + '                         ISNULL(A.ALLO_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '                     END ELSE 0 ' + #13
         + '                 END) ALLO_MONY, ' + #13
         + '                 SUM(CASE A.FIS_YR WHEN ''' + fFis_YR + ''' THEN 0 ELSE ' + #13
         + '                     CASE A.ACT_STEP WHEN ''1'' THEN 0 ELSE ' + #13
         + '                         ISNULL(A.ALLO_MONY,0) * (CASE WHEN C.CD_YN = ''D'' AND A.BUD_CD = ''1'' THEN -1 ELSE 1 END) ' + #13
         + '                     END ' + #13
         + '                 END ) PRE_ALLO ' + #13
         + '            FROM GCBGBGTT A, GCCACCTT C ' + #13
         + '           WHERE A.FIS_YR IN (''' + intTostr(strToint(fFis_YR) - 1) + ''', ''' + fFis_YR + ''') ' + #13
         + '             AND A.ACCT_CD = ''' + CDSetMaster.FieldByName('ACCT_CD').AsString + ''' ' + #13
         + '             AND A.COST_UNT LIKE ''' + fCost_unt + '%'' ' + #13
         + '             AND A.ACCT_CD = C.ACCT_CD ' + #13
         + '           GROUP BY A.COST_UNT) A ' + #13
         + '    WHERE B.COST_UNT =* A.COST_UNT ' + #13
         + '      AND C.COST_UNT =* A.COST_UNT ' + #13
         + '      AND D.DEPT_CD =* A.COST_UNT ' + #13
         + '    ORDER BY 1 ' + #13;

      SQLWriter(CDSet1, True);

      Open;

      QRSubDetail1.Enabled := (RecordCount > 0);
   end;

end;

procedure TGC5100S8.ChildBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrlbl_2re.Caption := IntToStr(StrToInt(self.fFis_yr) - 2);
   qrlbl_pre.Caption := IntToStr(StrToInt(self.fFis_yr) - 1);

   qrlbl_yr1.Caption := self.fFis_yr;
   qrlbl_yr2.Caption := self.fFis_yr;
   QRLabel2.Caption := self.fFis_yr;
   qrlbl_pre2.Caption := self.fFis_yr;

end;

procedure TGC5100S8.RatioErrorCheck(sender: TObject; var Value: string);
begin
   if pos('Can', Value) > 0 then
      Value := '0';
end;

end.
