unit GC5220T9;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   ExtCtrls,
   QuickRpt,
   QRCtrls,
   DB,
   ADODB;

type
   TGC5220S9 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRBand2: TQRBand;
      QRBand3: TQRBand;
      QRBand4: TQRBand;
      QRLabel2: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel32: TQRLabel;
      QRSysData1: TQRSysData;
      QRShape2: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel3: TQRLabel;
      QRShape8: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRShape9: TQRShape;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRShape10: TQRShape;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRShape13: TQRShape;
      QRLabel17: TQRLabel;
      QRShape14: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape21: TQRShape;
      QRShape22: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      Qrl_date: TQRLabel;
      QRDBText12: TQRDBText;
      QRShape1: TQRShape;
      QRShape25: TQRShape;
      QRShape26: TQRShape;
      CDSet1: TADOQuery;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1Q_BASE: TBCDField;
      CDSet1Q_ESTI_MONY: TBCDField;
      CDSet1Q_USED_MONY: TBCDField;
      CDSet1CaJAN1: TFloatField;
      CDSet1CaJAN2: TFloatField;
      CDSet1YR_BASE: TBCDField;
      CDSet1ESTI_MONY: TBCDField;
      CDSet1USED_MONY: TBCDField;
      CDSet1CaJAN3: TFloatField;
      CDSet1CaJAN4: TFloatField;
      qrme_term: TQRMemo;
      QRBand5: TQRBand;
      QRShape28: TQRShape;
      QRShape29: TQRShape;
      QRShape30: TQRShape;
      QRShape31: TQRShape;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape34: TQRShape;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRGroup1: TQRGroup;
      QRLabel18: TQRLabel;
      CDSet1LEVL: TIntegerField;
      qrlbl_01: TQRLabel;
      qrlbl_02: TQRLabel;
      qrlbl_04: TQRLabel;
      qrlbl_03: TQRLabel;
      qrlbl_08: TQRLabel;
      qrlbl_07: TQRLabel;
      qrlbl_06: TQRLabel;
      qrlbl_05: TQRLabel;
      qrlbl_09: TQRLabel;
      qrlbl_10: TQRLabel;
      QRDBText13: TQRDBText;
      QRShape3: TQRShape;
      QRShape15: TQRShape;
      QRLabel19: TQRLabel;
      QRSysData3: TQRSysData;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRBand3BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand5BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure CDSet1CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
      Value: array[1..10] of Double;
   public
      { Public declarations }
      function pc_MakeData(AFis_yr, ABud_seqno, ACust_unt, ABud_cd,
         AAcct_cd, AFromMM, AToMM, ALevl: string): Boolean;

   end;

var
   GC5220S9: TGC5220S9;

implementation

uses GC7DMT,
   GCCommon,
   GC5101T;

{$R *.dfm}

function TGC5220S9.pc_MakeData(AFis_yr, ABud_seqno, ACust_unt, ABud_cd,
   AAcct_cd, AFromMM, AToMM, ALevl: string): Boolean;
var
   i: integer;
begin
   try
      Result := False;
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         CDSET1.
            SQL.Add('SELECT AA.ACCT_CD AS ACCT_CD, AA.LEVL, ');
         SQL.Add('       RIGHT(''　　　　　'', (AA.LEVL-1) * 2) + AA.ACCT_NM AS ACCT_NM, ');
         //      SQL.Add('       REPLICATE('''', (AA.LEVL-1)*2) + AA.ACCT_NM AS ACCT_NM,');
         SQL.Add('       (CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END) AS COST_UNT,');
         //      SQL.Add('       (CASE WHEN '''+wCostUnt+''' = ''%'' THEN '''' ELSE CC.COST_UNT END) AS COST_UNT,');
         SQL.Add('       CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.YR_BASE,0)     )) AS YR_BASE,');
         SQL.Add('       CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.Q_BASE,0)      )) AS Q_BASE,');
         SQL.Add('       CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.ESTI_MONY,0)   )) AS ESTI_MONY,');
         SQL.Add('       CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.USED_MONY,0)   )) AS USED_MONY,');
         SQL.Add('       CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.Q_ESTI_MONY,0) )) AS Q_ESTI_MONY,');
         SQL.Add('       CONVERT(NUMERIC(12,2),SUM(ISNULL(CC.Q_USED_MONY,0) )) AS Q_USED_MONY');
         SQL.Add('  FROM GCCACCTT AA, GCCACCTT_CON BB,(');
         SQL.Add('SELECT M.ACCT_CD AS ACCT_CD,');
         SQL.Add('       M.COST_UNT AS COST_UNT,');
         SQL.Add('       FLOOR(SUM((ISNULL(M.BASE_BUD,0)+ISNULL(M.ADD_BUD,0)+ ISNULL(M.TRANS_BUD,0)) ');
         SQL.Add('               * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000) AS YR_BASE, ');
         SQL.Add('       FLOOR(SUM((CASE WHEN FIS_MONTH BETWEEN ''' + AFromMM + ''' AND ''' + AToMM + ''' ');
         SQL.Add('                         THEN ISNULL(M.BASE_BUD,0)+ISNULL(M.ADD_BUD,0)+ ISNULL(M.TRANS_BUD,0) ELSE 0 END) ');
         //      SQL.Add('                        OR FIS_MONTH = ''99'' THEN ISNULL(M.BASE_BUD,0) ELSE 0 END) ');
         SQL.Add('               * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000) AS Q_BASE,  ');
         SQL.Add('       0 AS ESTI_MONY,');
         SQL.Add('       0 AS USED_MONY,');
         SQL.Add('       0 AS Q_ESTI_MONY,');
         SQL.Add('       0 AS Q_USED_MONY');
         SQL.Add('  FROM GCBGEXTT M, GCCACCTT C');
         SQL.Add(' WHERE M.FIS_YR     =   ''' + AFis_yr + ''' ');
         SQL.Add('   AND M.COST_UNT  LIKE ''' + ACust_unt + '%'' ');
         SQL.Add('   AND M.ACCT_CD   LIKE ''' + AAcct_cd + '%'' ');
         SQL.Add('   AND M.BUD_CD    LIKE ''' + ABud_cd + '%'' ');
         SQL.Add('   AND M.ACCT_CD    = C.ACCT_CD ');
         // 1월부터 조회대상 달이 속한 분기 기준월(3,6,9,12)까지
         // 수시배정(99)금액 적용.
   //      SQL.Add('   AND (M.FIS_MONTH <= '''+AToMM+''' OR FIS_MONTH = ''99'') ');
         SQL.Add(' GROUP BY M.ACCT_CD, M.COST_UNT ');
         SQL.Add(' UNION ALL ');
         SQL.Add('SELECT M.ACCT_CD, ');
         SQL.Add('       M.COST_UNT, ');
         SQL.Add('       0, ');
         SQL.Add('       0, ');
         SQL.Add('       FLOOR(SUM(ISNULL(M.ESTI_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000), ');
         SQL.Add('       FLOOR(SUM(ISNULL(M.USED_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000), ');
         SQL.Add('       FLOOR(SUM((CASE WHEN M.BUD_DTE BETWEEN ');
         SQL.Add(' ''' + AFis_yr + AFromMM + '01' + '''  AND ''' + AFis_yr + AToMM + '31' + ''' ');
         SQL.Add('THEN ISNULL(M.ESTI_MONY,0) ELSE 0 END) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000 ),');
         SQL.Add('       FLOOR(SUM((CASE WHEN M.BUD_DTE BETWEEN ');
         SQL.Add(' ''' + AFis_yr + AFromMM + '01' + '''  AND ''' + AFis_yr + AToMM + '31' + ''' ');
         SQL.Add('THEN ISNULL(M.USED_MONY,0) ELSE 0 END) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000 ) ');
         SQL.Add('  FROM GCBGAGRT M, GCCACCTT C ');
         SQL.Add('  WHERE M.FIS_YR   =   ''' + AFis_yr + ''' ');
         SQL.Add('  AND M.BUD_DTE  <= ''' + AFis_yr + AToMM + '31' + ''' ');
         SQL.Add('  AND M.COST_UNT  LIKE ''' + ACust_unt + '%'' ');
         SQL.Add('  AND M.ACCT_CD   LIKE ''' + AAcct_cd + '%'' ');
         SQL.Add('  AND M.BUD_CD    LIKE ''' + ABud_cd + '%'' ');
         SQL.Add('  AND M.ACCT_CD   = C.ACCT_CD ');
         SQL.Add('  AND M.AGRE_STEP = ''3''  ');
         SQL.Add('GROUP BY M.ACCT_CD, M.COST_UNT ) CC ');
         SQL.Add('WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) ');
         SQL.Add('  AND AA.LEVL <= ' + ALevl);
         SQL.Add('  AND BB.ACCT_CD = CC.ACCT_CD ');
         SQL.Add('GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL ');
         SQL.Add(',(CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END) ');
         //      SQL.Add(',(case when '''+wCostUnt+''' = ''%'' then '''' else CC.COST_UNT end ) ');

         SQLWriter(CDSet1);

         Open;
      end;
      Result := True;
   finally
      HideWait;

      for i := 1 to 10 do
         Value[i] := 0;
   end;
end;

procedure TGC5220S9.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   HideWait;
end;

procedure TGC5220S9.QRBand3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   i: integer;
begin
   if Self.QuickRep1.DataSet.FieldByName('LEVL').AsInteger = 3 then
   begin
      for i := 4 to 13 do
         Value[i - 3] := Value[i - 3] + Self.QuickRep1.DataSet.Fields[i].AsFloat;
   end;
end;

procedure TGC5220S9.QRBand5BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrlbl_01.Caption := FormatFloat('#,##0;△#,##0', Value[1]);
   qrlbl_02.Caption := FormatFloat('#,##0;△#,##0', Value[2]);
   qrlbl_03.Caption := FormatFloat('#,##0;△#,##0', Value[3]);
   qrlbl_04.Caption := FormatFloat('#,##0;△#,##0', Value[4]);
   qrlbl_05.Caption := FormatFloat('#,##0;△#,##0', Value[5]);
   qrlbl_06.Caption := FormatFloat('#,##0;△#,##0', Value[6]);
   qrlbl_07.Caption := FormatFloat('#,##0;△#,##0', Value[7]);
   qrlbl_08.Caption := FormatFloat('#,##0;△#,##0', Value[8]);
   qrlbl_09.Caption := FormatFloat('#,##0;△#,##0', Value[9]);
   qrlbl_10.Caption := FormatFloat('#,##0;△#,##0', Value[10]);
end;

procedure TGC5220S9.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('CaJAN1').AsFloat := FieldByName('Q_BASE').AsFloat - FieldByName('Q_ESTI_MONY').AsFloat;
      FieldByName('CaJAN2').AsFloat := FieldByName('Q_BASE').AsFloat - FieldByName('Q_USED_MONY').AsFloat;
      FieldByName('CaJAN3').AsFloat := FieldByName('YR_BASE').AsFloat - FieldByName('ESTI_MONY').AsFloat;
      FieldByName('CaJAN4').AsFloat := FieldByName('YR_BASE').AsFloat - FieldByName('USED_MONY').AsFloat;
   end;
end;

end.
