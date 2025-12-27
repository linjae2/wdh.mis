unit GC5220TA;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, myDialogs, ExtCtrls, QuickRpt, QRCtrls, DB, ADODB;

type
  TGC5220SA = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRBand4: TQRBand;
    QRLabel2: TQRLabel;
    QRSysData2: TQRSysData;
    QRLabel32: TQRLabel;
    QRSysData1: TQRSysData;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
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
    QRShape15: TQRShape;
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
    QRLabel18: TQRLabel;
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
    QRShape27: TQRShape;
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
    QRBand6: TQRBand;
    QRShape38: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRShape45: TQRShape;
    QRShape46: TQRShape;
    QRShape47: TQRShape;
    QRShape48: TQRShape;
    QRShape49: TQRShape;
    QRShape50: TQRShape;
    QRShape51: TQRShape;
    QRShape52: TQRShape;
    QRShape53: TQRShape;
    QRShape54: TQRShape;
    QRShape55: TQRShape;
    QRShape56: TQRShape;
    QRShape57: TQRShape;
    QRShape58: TQRShape;
    QRShape59: TQRShape;
    QRDBText14: TQRDBText;
    QRDBText13: TQRDBText;
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
    procedure QRDBText2Print(sender: TObject; var Value: String);
  private
    { Private declarations }
  public
    { Public declarations }
    function pc_MakeData(AFis_yr, ABud_seqno, ACust_unt, ABud_cd,
                                   AAcct_cd, AFromMM, AToMM, ALevl: string) : Boolean;

  end;

var
  GC5220SA: TGC5220SA;

implementation

uses GCCommon, GC5101T;

{$R *.dfm}

function TGC5220SA.pc_MakeData(AFis_yr, ABud_seqno, ACust_unt, ABud_cd,
                               AAcct_cd, AFromMM, AToMM, ALevl: string) : Boolean;
begin
  try
    Result := False;
    ShowWait(001);
    Application.ProcessMessages;

    with CDSet1 do begin
      Close;
      Sql.Clear;
      CDSET1.
      SQL.Add('SELECT AA.ACCT_CD AS ACCT_CD,');
      SQL.Add('       REPLICATE('''', (AA.LEVL-1)*2) + AA.ACCT_NM AS ACCT_NM,');

      SQL.Add('       (CASE WHEN AA.LEVL <= 3 THEN '''' ELSE CC.COST_UNT END) AS COST_UNT,');
//      SQL.Add('       (CASE WHEN '''+wCostUnt+''' = ''%'' THEN '''' ELSE CC.COST_UNT END) AS COST_UNT,');
      SQL.Add('       SUM(ISNULL(CC.YR_BASE,0)     ) AS YR_BASE,');
      SQL.Add('       SUM(ISNULL(CC.Q_BASE,0)      ) AS Q_BASE,');
      SQL.Add('       SUM(ISNULL(CC.ESTI_MONY,0)   ) AS ESTI_MONY,');
      SQL.Add('       SUM(ISNULL(CC.USED_MONY,0)   ) AS USED_MONY,');
      SQL.Add('       SUM(ISNULL(CC.Q_ESTI_MONY,0) ) AS Q_ESTI_MONY,');
      SQL.Add('       SUM(ISNULL(CC.Q_USED_MONY,0) ) AS Q_USED_MONY');
      SQL.Add('  FROM GCCACCTT AA, GCCACCTT_CON BB,(');
      SQL.Add('SELECT M.ACCT_CD AS ACCT_CD,');
      SQL.Add('       M.COST_UNT AS COST_UNT,');
      SQL.Add('       FLOOR(SUM((ISNULL(M.BASE_BUD,0)+ISNULL(M.ADD_BUD,0)+ ISNULL(M.TRANS_BUD,0)) ');
      SQL.Add('               * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000) AS YR_BASE, ');
      SQL.Add('       FLOOR(SUM((CASE WHEN FIS_MONTH BETWEEN '''+AFromMM+''' AND '''+AToMM+''' ');
      SQL.Add('                        OR FIS_MONTH = ''99'' THEN ISNULL(M.BASE_BUD,0) ELSE 0 END) ');
      SQL.Add('               * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000) AS Q_BASE,  ');
      SQL.Add('       0 AS ESTI_MONY,');
      SQL.Add('       0 AS USED_MONY,');
      SQL.Add('       0 AS Q_ESTI_MONY,');
      SQL.Add('       0 AS Q_USED_MONY');
      SQL.Add('  FROM GCBGEXTT M, GCCACCTT C');
      SQL.Add(' WHERE M.FIS_YR     =   ''' + AFis_yr    + ''' ');
      SQL.Add('   AND M.COST_UNT  LIKE ''' + ACust_unt + '%'' ');
      SQL.Add('   AND M.ACCT_CD   LIKE ''' + AAcct_cd  + '%'' ');
      SQL.Add('   AND M.BUD_CD    LIKE ''' + ABud_cd   + '%'' ');
      SQL.Add('   AND M.ACCT_CD    = C.ACCT_CD ');
      // 1월부터 조회대상 달이 속한 분기 기준월(3,6,9,12)까지
      // 수시배정(99)금액 적용.
      SQL.Add('   AND (M.FIS_MONTH <= '''+AToMM+''' OR FIS_MONTH = ''99'') ');
      SQL.Add(' GROUP BY M.ACCT_CD, M.COST_UNT ');
      SQL.Add(' UNION ALL ');
      SQL.Add('SELECT M.ACCT_CD, ');
      SQL.Add('       M.COST_UNT, ');
      SQL.Add('       0, ');
      SQL.Add('       0, ');
      SQL.Add('       FLOOR(SUM(ISNULL(M.ESTI_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000), ');
      SQL.Add('       FLOOR(SUM(ISNULL(M.USED_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000), ');
      SQL.Add('       FLOOR(SUM((CASE WHEN M.BUD_DTE BETWEEN ');
      SQL.Add(' '''+AFis_yr+AFromMM+'01'+'''  AND '''+AFis_yr+AToMM+'31'+''' ');
      SQL.Add('THEN ISNULL(M.ESTI_MONY,0) ELSE 0 END) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000 ),');
      SQL.Add('       FLOOR(SUM((CASE WHEN M.BUD_DTE BETWEEN ');
      SQL.Add(' '''+AFis_yr+AFromMM+'01'+'''  AND '''+AFis_yr+AToMM+'31'+''' ');
      SQL.Add('THEN ISNULL(M.USED_MONY,0) ELSE 0 END) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000 ) ');
      SQL.Add('  FROM GCBGAGRT M, GCCACCTT C ');
      SQL.Add('  WHERE M.FIS_YR   =   ''' + AFis_yr    + ''' ');
      SQL.Add('  AND M.BUD_DTE  <= '''+AFis_yr+AToMM+'31'+''' ');
      SQL.Add('  AND M.COST_UNT  LIKE ''' + ACust_unt + '%'' ');
      SQL.Add('  AND M.ACCT_CD   LIKE ''' + AAcct_cd  + '%'' ');
      SQL.Add('  AND M.BUD_CD    LIKE ''' + ABud_cd   + '%'' ');
      SQL.Add('  AND M.ACCT_CD   = C.ACCT_CD ');
      SQL.Add('  AND M.AGRE_STEP = ''3''  ');
      SQL.Add('GROUP BY M.ACCT_CD, M.COST_UNT ) CC ');
      SQL.Add('WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) ');
      SQL.Add('  AND AA.LEVL <= ' + ALevl );
      SQL.Add('  AND BB.ACCT_CD = CC.ACCT_CD ');
      SQL.Add('GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL, ');
      SQL.Add('(case when AA.LEVL <= 3 then '''' else CC.COST_UNT end ) ');
//      SQL.Add('(case when '''+wCostUnt+''' = ''%'' then '''' else CC.COST_UNT end ) ');

      if GC5101S.Memo1.Visible then GC5101S.memo1.Text := sql.Text;
      Open;
    end;
    Result := True;                                                                                             
  finally
    HideWait;                                                                                    
  end;
end;


procedure TGC5220SA.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
begin
  HideWait;
end;

procedure TGC5220SA.QRDBText2Print(sender: TObject; var Value: String);
begin
  Value := Replace(Value , '-', '△');
end;

end.
