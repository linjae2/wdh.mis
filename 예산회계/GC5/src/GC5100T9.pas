unit GC5100T9;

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
   TGC5100S9 = class(TForm)
      QuickRep1: TQuickRep;
      DBand1: TQRBand;
      QRShape30: TQRShape;
      QRDBText10: TQRDBText;
      PageFooterBand1: TQRBand;
      QRShape20: TQRShape;
      QRShape23: TQRShape;
      QRShape25: TQRShape;
      QRDBText6: TQRDBText;
      QRDBText14: TQRDBText;
      QRSysData3: TQRSysData;
      QRLabel45: TQRLabel;
      CDSet1: TADOQuery;
      QRBand5: TQRBand;
      ChildBand2: TQRChildBand;
      QRLabel1: TQRLabel;
      QRSysData2: TQRSysData;
      qrlbl_YR: TQRLabel;
      QRLabel22: TQRLabel;
      QRShape12: TQRShape;
      QRLabel8: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel20: TQRLabel;
      qrlbl_pre: TQRLabel;
      qrlbl_yr1: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRShape4: TQRShape;
      QRShape6: TQRShape;
      QRShape8: TQRShape;
      QRLabel49: TQRLabel;
      QRShape1: TQRShape;
      QRDBText1: TQRDBText;
      QRShape2: TQRShape;
      QRShape5: TQRShape;
      QRShape7: TQRShape;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRShape9: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape3: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRDBText5: TQRDBText;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText11: TQRDBText;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      CDSet1ACCT_CD: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1SORT: TStringField;
      CDSet1SEQNO: TBCDField;
      CDSet1ACCT_NM: TStringField;
      CDSet1LEVL: TBCDField;
      CDSet1PRE_COMMENTS: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1PRE_ALLO_MONY: TBCDField;
      CDSet1PRE_USED_MONY: TBCDField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1REMD_MONY: TBCDField;
      CDSet1ACCT_CD0: TStringField;
      CDSet1ACCT_CD1: TStringField;
      CDSet1ACCT_CD2: TStringField;
      CDSet1ACCT_CD3: TStringField;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      QRLabel11: TQRLabel;
      QRDBText8: TQRDBText;
      QRLabel10: TQRLabel;
      QRDBText3: TQRDBText;
      CDSet1lu_DeptNM: TStringField;
      QRDBText12: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText15: TQRDBText;
      QRDBText16: TQRDBText;
      QRDBText17: TQRDBText;
      QRDBText18: TQRDBText;
      QRExpr3: TQRExpr;
      QRDBText19: TQRDBText;
      QRDBText20: TQRDBText;
      CDSet2: TADOQuery;
      CDSet2ACCT_CD: TStringField;
      CDSet2SORT: TStringField;
      CDSet2SEQNO: TIntegerField;
      CDSet2PRE_COMMENTS: TStringField;
      CDSet2COMMENTS: TStringField;
      CDSet2PRE_ALLO_MONY: TBCDField;
      CDSet2PRE_USED_MONY: TBCDField;
      CDSet2REQ_MONY: TBCDField;
      CDSet2REMD_MONY: TBCDField;
      CDSet2ACCT_NM: TStringField;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape24: TQRShape;
      QRShape26: TQRShape;
      QRShape27: TQRShape;
      QRShape28: TQRShape;
      QRShape29: TQRShape;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape34: TQRShape;
    qrlbl_BudCDNM1: TQRLabel;
      procedure qrlbl_prePrint(sender: TObject; var Value: string);
      procedure qrlbl_yr1Print(sender: TObject; var Value: string);
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroup2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      fYear, fBudseq, fCostUnit, fAcctcd, fBudcd, fActStep: string;

   public
      function pc_Print_pro(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep, st_Level: string): Integer;
      procedure pc_Print_pro2(asAcctcd: string);
   end;

var
   GC5100S9: TGC5100S9;

implementation

uses GCCommon,
   GC7DMT,
   GC5101T;

{$R *.DFM}

procedure TGC5100S9.pc_Print_pro2(asAcctcd: string);
begin
   // 요구서는 기본적으로 보조계정단위까지 출력되도록 고정값 지정.

   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('         SELECT ');
      Sql.Add('         MM.ACCT_CD, ');
      Sql.Add('         CC.ACCT_NM + '' 소계'' AS ACCT_NM, ');
      Sql.Add('         ''1'' AS SORT, ');
      Sql.Add('         0 AS SEQNO, ');
      Sql.Add('         '''' AS PRE_COMMENTS, ');
      Sql.Add('         '''' AS COMMENTS, ');
      Sql.Add('         SUM(ROUND(MM.PRE_ALLO_MONY, 0)) AS PRE_ALLO_MONY, ');
      Sql.Add('         SUM(ROUND(MM.PRE_USED_MONY, 0)) AS PRE_USED_MONY, ');
      Sql.Add('         SUM(ROUND(MM.REQ_MONY, 0)) AS REQ_MONY, ');
      Sql.Add('         SUM(ROUND(MM.REQ_MONY, 0) - ROUND(PRE_ALLO_MONY, 0)) AS REMD_MONY ');
      Sql.Add('         FROM ( ');
      Sql.Add('                 SELECT ');
      Sql.Add('                         M.ACCT_CD, ');
      Sql.Add('                         SUM(CASE WHEN M.FIS_YR = ''' + intTostr(strToint(fYear) - 1) + ''' THEN ISNULL(M.ALLO_MONY,0) ELSE 0 END) / 1000 AS PRE_ALLO_MONY, ');
      Sql.Add('                         0 AS PRE_USED_MONY, ');
      Sql.Add('                         SUM(CASE WHEN M.FIS_YR = ''' + fYear + ''' THEN ISNULL(M.REQ_MONY,0) ELSE 0 END) / 1000 AS REQ_MONY ');
      Sql.Add('                 FROM GCBGBGTT M ');
      Sql.Add('                 WHERE M.FIS_YR IN (''' + fYear + ''',''' + intTostr(strToint(fYear) - 1) + ''') ');
      Sql.Add('                 AND M.COST_UNT LIKE ''' + fCostUnit + ''' ');
      Sql.Add('                 AND M.ACCT_CD LIKE ''' + asAcctcd + ''' ');
      Sql.Add('                 GROUP BY M.ACCT_CD ');
      Sql.Add('                 UNION ALL ');
      Sql.Add('                 SELECT ');
      Sql.Add('                         E.ACCT_CD, ');
      Sql.Add('                         0 AS PRE_ALLO_MONY, ');
      Sql.Add('                         SUM(CASE WHEN E.BUD_DTE LIKE ''' + intTostr(strToint(fYear) - 1) + '%'' THEN ISNULL(E.USED_MONY,0) ELSE 0 END) / 1000 AS PRE_USED_MONY, ');
      Sql.Add('                         0 AS REQ_MONY ');
      Sql.Add('                 FROM GCBGAGRT E ');
      Sql.Add('                 WHERE E.FIS_YR IN (''' + fYear + ''',''' + intTostr(strToint(fYear) - 1) + ''') ');
      Sql.Add('                 AND E.BUD_DTE LIKE ''' + intTostr(strToint(fYear) - 1) + '%'' ');
      Sql.Add('                 AND E.BUD_DTE <= ''' + intTostr(strToint(fYear) - 1) + '0699'' ');
      Sql.Add('                 AND E.COST_UNT LIKE ''' + fCostUnit + ''' ');
      Sql.Add('                 AND E.ACCT_CD LIKE ''' + asAcctcd + ''' ');
      Sql.Add('                 GROUP BY E.ACCT_CD ');
      Sql.Add('         )MM, GCCACCTT CC ');
      Sql.Add('         WHERE MM.ACCT_CD = CC.ACCT_CD ');
      Sql.Add('         GROUP BY MM.ACCT_CD, CC.ACCT_NM  ');

      SQLWriter(CDSet2, True);

      Open;
   end;
end;

function TGC5100S9.pc_Print_pro(st_Yr, st_Budseq, st_CostUnit, st_Acctcd, st_Budcd, st_ActStep, st_Level: string): Integer;
begin
   // 요구서는 기본적으로 보조계정단위까지 출력되도록 고정값 지정.
   st_Level := '4';

   Result := 0;
   st_Budseq := Trim(st_Budseq) + '%';
   st_CostUnit := Trim(st_CostUnit) + '%';
   st_Acctcd := Trim(st_Acctcd) + '%';
   st_Budcd := Trim(st_Budcd) + '%';
   st_ActStep := Trim(st_ActStep) + '%';

   fYear := st_Yr;
   fBudseq := Trim(st_Budseq) + '%';
   fCostUnit := Trim(st_CostUnit) + '%';
   fAcctcd := Trim(st_Acctcd) + '%';
   fBudcd := Trim(st_Budcd) + '%';
   fActStep := Trim(st_ActStep) + '%';

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT ');
      Sql.Add('        (CASE WHEN (AA.LEVL >= ' + st_Level + ') AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END) AS COST_UNT, ');
      Sql.Add('        AA.ACCT_CD, ');
      Sql.Add('        ''1'' AS SORT, ');
      Sql.Add('        0 AS SEQNO, ');
      Sql.Add('        RIGHT(''　　　　　'', (AA.LEVL-1) * 2) + AA.ACCT_NM AS ACCT_NM, ');
      Sql.Add('        AA.LEVL, ');
      Sql.Add('        CASE WHEN AA.LEVL < 3 THEN AA.ACCT_CD + '' '' + AA.ACCT_NM ELSE '''' END AS ACCT_CD0, ');
      Sql.Add('        CASE WHEN AA.LEVL = 3 THEN AA.ACCT_CD + '' '' + AA.ACCT_NM ELSE '''' END AS ACCT_CD1, ');
      Sql.Add('        CASE WHEN AA.LEVL = 4 THEN AA.ACCT_CD + '' '' + AA.ACCT_NM ELSE '''' END AS ACCT_CD2, ');
      Sql.Add('        CASE WHEN AA.LEVL > 4 THEN AA.ACCT_CD + '' '' + AA.ACCT_NM ELSE '''' END AS ACCT_CD3, ');
      Sql.Add('        '''' AS PRE_COMMENTS, ');
      Sql.Add('        '''' AS COMMENTS, ');
      Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.PRE_ALLO_MONY,0)     )) AS PRE_ALLO_MONY, ');
      Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.PRE_USED_MONY,0)      )) AS PRE_USED_MONY, ');
      Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.REQ_MONY,0)   )) AS REQ_MONY, ');
      Sql.Add('        CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.REMD_MONY,0)   )) AS REMD_MONY ');
      Sql.Add('   FROM GCCACCTT AA, GCCACCTT_CON BB,( ');
      Sql.Add('         SELECT ');
      Sql.Add('         MM.COST_UNT, ');
      Sql.Add('         MM.ACCT_CD, ');
      Sql.Add('         ''1'' AS SORT, ');
      Sql.Add('         0 AS SEQNO, ');
      Sql.Add('         '''' AS PRE_COMMENTS, ');
      Sql.Add('         '''' AS COMMENTS, ');
      Sql.Add('         SUM(ROUND(MM.PRE_ALLO_MONY, 0)) AS PRE_ALLO_MONY, ');
      Sql.Add('         SUM(ROUND(MM.PRE_USED_MONY, 0)) AS PRE_USED_MONY, ');
      Sql.Add('         SUM(ROUND(MM.REQ_MONY, 0)) AS REQ_MONY, ');
      Sql.Add('         SUM(ROUND(MM.REQ_MONY, 0) - ROUND(PRE_ALLO_MONY, 0)) AS REMD_MONY ');
      Sql.Add('         FROM ( ');
      Sql.Add('                 SELECT ');
      Sql.Add('                         M.COST_UNT, ');
      Sql.Add('                         M.ACCT_CD, ');
      Sql.Add('                         SUM(CASE WHEN M.FIS_YR = ''' + intTostr(strToint(st_Yr) - 1) + ''' THEN ISNULL(M.ALLO_MONY,0) ELSE 0 END) / 1000 AS PRE_ALLO_MONY, ');
      Sql.Add('                         0 AS PRE_USED_MONY, ');
      Sql.Add('                         SUM(CASE WHEN M.FIS_YR = ''' + st_Yr + ''' THEN ISNULL(M.REQ_MONY,0) ELSE 0 END) / 1000 AS REQ_MONY ');
      Sql.Add('                 FROM GCBGBGTT M ');
      Sql.Add('                 WHERE M.FIS_YR IN (''' + st_Yr + ''',''' + intTostr(strToint(st_Yr) - 1) + ''') ');
      Sql.Add('                 AND M.COST_UNT LIKE ''' + st_CostUnit + ''' ');
      Sql.Add('                 AND M.ACCT_CD LIKE ''' + st_Acctcd + ''' ');
      Sql.Add('                 GROUP BY  M.COST_UNT, M.ACCT_CD ');
      Sql.Add('                 UNION ALL ');
      Sql.Add('                 SELECT ');
      Sql.Add('                         E.COST_UNT, ');
      Sql.Add('                         E.ACCT_CD, ');
      Sql.Add('                         0 AS PRE_ALLO_MONY, ');
      Sql.Add('                         SUM(CASE WHEN E.BUD_DTE LIKE ''' + intTostr(strToint(st_Yr) - 1) + '%'' THEN ISNULL(E.USED_MONY,0) ELSE 0 END) / 1000 AS PRE_USED_MONY, ');
      Sql.Add('                         0 AS REQ_MONY ');
      Sql.Add('                 FROM GCBGAGRT E ');
      Sql.Add('                 WHERE E.FIS_YR IN (''' + st_Yr + ''',''' + intTostr(strToint(st_Yr) - 1) + ''') ');
      Sql.Add('                 AND E.BUD_DTE LIKE ''' + intTostr(strToint(st_Yr) - 1) + '%'' ');
      Sql.Add('                 AND E.BUD_DTE <= ''' + intTostr(strToint(st_Yr) - 1) + '0699'' ');
      Sql.Add('                 AND E.COST_UNT LIKE ''' + st_CostUnit + ''' ');
      Sql.Add('                 AND E.ACCT_CD LIKE ''' + st_Acctcd + ''' ');
      Sql.Add('                 GROUP BY  E.COST_UNT, E.ACCT_CD ');
      Sql.Add('         )MM ');
      Sql.Add('         GROUP BY MM.COST_UNT, MM.ACCT_CD  ) CC ');
      Sql.Add(' WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) ');
      Sql.Add('   AND AA.LEVL <= ' + st_Level + '       ');
      Sql.Add('   AND AA.BUD_CD LIKE ''' + st_Budcd + ''' ');
      Sql.Add('   AND BB.ACCT_CD = CC.ACCT_CD ');
      Sql.Add(' GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL ');
      Sql.Add('        ,(CASE WHEN (AA.LEVL >= ' + st_Level + ') AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END) ');
      Sql.Add(' UNION ALL ');
      Sql.Add(' SELECT ');
      Sql.Add('         D.COST_UNT, ');
      Sql.Add('         C.ACCT_CD, ');
      Sql.Add('         ''2'' AS SORT, ');
      Sql.Add('         D.SEQNO, ');
      Sql.Add('         '''' AS ACCT_NM, ');
      Sql.Add('         9 LEVL, ');
      Sql.Add('         '''' AS ACCT_CD0, ');
      Sql.Add('         '''' AS ACCT_CD1, ');
      Sql.Add('         '''' AS ACCT_CD2, ');
      Sql.Add('         '''' AS ACCT_CD3, ');
      Sql.Add('         MAX(CASE WHEN D.FIS_YR = ''' + intTostr(strToint(st_Yr) - 1) + ''' THEN D.COMMENTS_T ELSE '''' END) AS PRE_COMMENTS, ');
      Sql.Add('         MAX(CASE WHEN D.FIS_YR = ''' + st_Yr + ''' THEN D.COMMENTS ELSE '''' END) AS COMMENTS, ');
      Sql.Add('         CONVERT(NUMERIC(12,2),SUM(CASE WHEN D.FIS_YR = ''' + intTostr(strToint(st_Yr) - 1) + ''' THEN ROUND(ISNULL(REQ_MONY_T,0)/1000,0) ELSE 0 END)) AS REQ_MONY_T, ');
      Sql.Add('         0, ');
      Sql.Add('         CONVERT(NUMERIC(12,2),SUM(CASE WHEN D.FIS_YR = ''' + st_Yr + ''' THEN ROUND(ISNULL(REQ_MONY,0)/1000,0) ELSE 0 END)) AS REQ_MONY, ');
      Sql.Add('         0 ');
      Sql.Add(' FROM GCBGBGDT D, GCCACCTT C ');
      Sql.Add(' WHERE D.ACCT_CD = C.ACCT_CD ');
      //      Sql.Add(' AND RTRIM(D.COMMENTS_T) IS NOT NULL ');
      Sql.Add(' AND D.ACCT_CD LIKE ''' + st_Acctcd + ''' ');
      Sql.Add(' AND C.BUD_CD LIKE ''' + st_Budcd + ''' ');
      Sql.Add(' AND D.FIS_YR IN (''' + st_Yr + ''',''' + intTostr(strToint(st_Yr) - 1) + ''') ');
      Sql.Add(' AND D.COST_UNT LIKE ''' + st_CostUnit + ''' ');
      Sql.Add(' GROUP BY D.COST_UNT, C.ACCT_CD, C.LEVL, D.SEQNO ');
      Sql.Add(' ORDER BY 2,1,3,4 ');

      SQLWriter(CDSet1);

      Open;
   end;

   Result := CDSet1.RecordCount;
end;

procedure TGC5100S9.qrlbl_prePrint(sender: TObject; var Value: string);
begin
   Value := IntToStr(StrToInt(qrlbl_YR.Caption) - 1);
end;

procedure TGC5100S9.qrlbl_yr1Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_YR.Caption;
end;

procedure TGC5100S9.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   // $00EAEAEA
end;

procedure TGC5100S9.QRGroup2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := CDSet1.FieldByName('LEVL').AsString > '3';
end;

procedure TGC5100S9.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := CDSet1.FieldByName('LEVL').AsString > '3';
end;

procedure TGC5100S9.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := CDSet1.FieldByName('LEVL').AsString > '3';
end;

procedure TGC5100S9.QRBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   //  PrintBand := CDSet1.FieldByName('LEVL').AsString > '3';
   if (CDSet1.FieldByName('LEVL').AsString > '3') then
   begin
      TQRBand(Sender).Height := 20;
      pc_Print_pro2(self.CDSet1.FieldByName('ACCT_CD').AsString);
   end
   else
      TQRBand(Sender).Height := 0;

end;

end.
