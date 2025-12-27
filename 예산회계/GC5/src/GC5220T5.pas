unit GC5220T5;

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
   Grids,
   DBGrids,
   StdCtrls,
   DBCtrls,
   Variants,
   ComCtrls,
   Buttons,
   ExtCtrls,
   ADODB;

type
   TGC5220S5 = class(TForm)
      DBGrid1: TDBGrid;
      DS1: TDataSource;
      Panel1: TPanel;
      Panel2: TPanel;
      bbt_select: TBitBtn;
      bbt_Exit: TBitBtn;
      dtp_From: TDateTimePicker;
      Label7: TLabel;
      dtp_To: TDateTimePicker;
      Label2: TLabel;
      ed_Dept: TEdit;
      dblcombx_Dept: TDBLookupComboBox;
      Label4: TLabel;
      ed_Acct: TEdit;
      dblcombx_Acct: TDBLookupComboBox;
      CDSet1: TADOQuery;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1YR_BASE: TBCDField;
      CDSet1Q_BASE: TBCDField;
      CDSet1ESTI_MONY: TBCDField;
      CDSet1USED_MONY: TBCDField;
      CDSet1Q_ESTI_MONY: TBCDField;
      CDSet1Q_USED_MONY: TBCDField;
      CDSet1CaJAN1: TFloatField;
      CDSet1CaJAN2: TFloatField;
      CDSet1CaJAN3: TFloatField;
      CDSet1CaJAN4: TFloatField;
      Panel3: TPanel;
      Panel4: TPanel;
      Panel5: TPanel;
      Panel7: TPanel;
      Panel6: TPanel;
      Panel8: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      Panel11: TPanel;
      Panel12: TPanel;
      Panel13: TPanel;
      Panel14: TPanel;
      Panel15: TPanel;
      CDSetAC: TADOQuery;
      DSAC: TDataSource;
      bbt_print: TBitBtn;
      CDSet1LuCOST_UNT: TStringField;
      Panel16: TPanel;
      Label5: TLabel;
      dblcombx_Bud_Cd: TDBLookupComboBox;
      Label1: TLabel;
      Label9: TLabel;
      combx_levl: TComboBox;
      bbt_Excel: TBitBtn;
      bbtnDateSelector: TBitBtn;
      BitBtn3: TBitBtn;
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure bbt_selectClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_AcctClick(Sender: TObject);
      procedure dblcombx_DeptClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5220S5: TGC5220S5;

implementation

uses GC7DMT,
   GCCommon,
   mUtils,
   GC9003T1,
   GC9002T1,
   gca_p_40,
   GC5220T8,
   GDA019T;

{$R *.DFM}

procedure TGC5220S5.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('CaJAN1').AsFloat := FieldByName('Q_BASE').AsFloat - FieldByName('Q_ESTI_MONY').AsFloat;
      FieldByName('CaJAN2').AsFloat := FieldByName('Q_BASE').AsFloat - FieldByName('Q_USED_MONY').AsFloat;
      FieldByName('CaJAN3').AsFloat := FieldByName('YR_BASE').AsFloat - FieldByName('ESTI_MONY').AsFloat;
      FieldByName('CaJAN4').AsFloat := FieldByName('YR_BASE').AsFloat - FieldByName('USED_MONY').AsFloat;
   end;
end;

procedure TGC5220S5.bbt_selectClick(Sender: TObject);
var
   wAcctcd, wCostunt, wSQuarter, wEQuarter, wYear, wBudCd: string;
   wLevl: string;                                 // 목, 세목, 보조계정까지 출력및 조회조건.
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      wYear := Copy(FormatDateTime('YYYYMMDD', dtp_From.Date), 1, 4);
      wAcctcd := Trim(ed_Acct.Text) + '%';

      wCostunt := Trim(ed_Dept.Text) + '%';

      //wSQuarter := getQuarter(Self.dtp_From.DateTime,True);
      //wEQuarter := getQuarter(Self.dtp_To.DateTime,False);

      // 출력범위 (2004-12-09)
      wLevl := IntToStr(combx_levl.ItemIndex + 3);

      wSQuarter := Format('%2.2d', [(StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_From.Date), 5, 2)) - 1) div 3 * 3 + 1]);
      wEQuarter := Format('%2.2d', [(StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_To.Date), 5, 2)) - 1) div 3 * 3 + 1]);

      wBudCd := Trim(VarToStr(dblcombx_Bud_Cd.KeyValue)) + '%';

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         CDSET1.
            SQL.Add('SELECT AA.ACCT_CD AS ACCT_CD,');
         SQL.Add('       REPLICATE('''', (AA.LEVL-1)*2) + AA.ACCT_NM AS ACCT_NM,');
         SQL.Add('       (CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END) AS COST_UNT,');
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
         SQL.Add('       FLOOR(SUM((CASE WHEN FIS_MONTH BETWEEN ''' + wSQuarter + ''' AND ''' + wEQuarter + ''' ');
         SQL.Add('                         THEN ISNULL(M.BASE_BUD,0)+ISNULL(M.ADD_BUD,0)+ ISNULL(M.TRANS_BUD,0) ELSE 0 END) ');
         SQL.Add('               * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000) AS Q_BASE,  ');
         SQL.Add('       0 AS ESTI_MONY,');
         SQL.Add('       0 AS USED_MONY,');
         SQL.Add('       0 AS Q_ESTI_MONY,');
         SQL.Add('       0 AS Q_USED_MONY');
         SQL.Add('  FROM GCBGEXTT M, GCCACCTT C');
         SQL.Add(' WHERE M.FIS_YR     =   ''' + wYear + ''' ');
         // 소속 하위부서의 자료까지 조회할수 있도록하기위해서
         //      SQL.Add('   AND M.COST_UNT  LIKE ''' + wCostUnt + ''' ');
         SQL.Add('   AND M.ACCT_CD   LIKE ''' + wAcctCd + ''' ');
         SQL.Add('   AND M.BUD_CD    LIKE ''' + wBudCd + ''' ');
         SQL.Add('   AND M.ACCT_CD    = C.ACCT_CD ');
         // 1월부터 조회대상 달이 속한 분기 기준월(3,6,9,12)까지
         // 수시배정(99)금액 적용.
         SQL.Add('   AND (M.FIS_MONTH <= ''' + wEQuarter + ''' OR FIS_MONTH = ''99'') ');
         SQL.Add(' GROUP BY M.ACCT_CD, M.COST_UNT ');
         SQL.Add(' UNION ALL ');
         SQL.Add('SELECT M.ACCT_CD, ');
         SQL.Add('       M.COST_UNT, ');
         SQL.Add('       0, ');
         SQL.Add('       0, ');
         SQL.Add('       FLOOR(SUM(ISNULL(M.ESTI_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000), ');
         SQL.Add('       FLOOR(SUM(ISNULL(M.USED_MONY,0) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000), ');
         SQL.Add('       FLOOR(SUM((CASE WHEN M.BUD_DTE BETWEEN ');
         SQL.Add(' ''' + FormatDateTime('YYYYMMDD', dtp_From.Date) + '''  AND ''' + FormatDateTime('YYYYMMDD', dtp_To.Date) + ''' ');
         SQL.Add('THEN ISNULL(M.ESTI_MONY,0) ELSE 0 END) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000 ),');
         SQL.Add('       FLOOR(SUM((CASE WHEN M.BUD_DTE BETWEEN ');
         SQL.Add(' ''' + FormatDateTime('YYYYMMDD', dtp_From.Date) + '''  AND ''' + FormatDateTime('YYYYMMDD', dtp_To.Date) + ''' ');
         SQL.Add('THEN ISNULL(M.USED_MONY,0) ELSE 0 END) * (CASE WHEN C.ACCT_CD LIKE ''4%'' AND C.CD_YN = ''D'' THEN -1 ELSE 1 END)) / 1000 ) ');
         SQL.Add('  FROM GCBGAGRT M, GCCACCTT C ');
         // 예산관리부(GCBGAGRT)로 부터 조회되는 추산액및 집행액이
         // 관리부의 금액과 집행내역금액이 상이하여 조회조건을 맞춰주기위해 조회조건을 변경함. 
         //         SQL.Add('  WHERE M.FIS_YR   =   ''' + wYear + ''' ');
         SQL.Add('  WHERE SUBSTRING(M.BUD_DTE,1,4)   =   ''' + wYear + ''' ');
         SQL.Add('  AND M.BUD_DTE  <= ''' + FormatDateTime('YYYYMMDD', dtp_To.Date) + ''' ');
         //      SQL.Add('  AND M.COST_UNT  LIKE ''' + wCostUnt + ''' ');
         SQL.Add('  AND M.ACCT_CD   LIKE ''' + wAcctCd + ''' ');
         SQL.Add('  AND M.BUD_CD    LIKE ''' + wBudCd + ''' ');
         SQL.Add('  AND M.ACCT_CD   = C.ACCT_CD ');
         SQL.Add('  AND M.AGRE_STEP = ''3''  ');
         SQL.Add('GROUP BY M.ACCT_CD, M.COST_UNT ) CC ');
         SQL.Add('WHERE AA.ACCT_CD in (BB.ACCT0, BB.ACCT1,BB.ACCT2, BB.ACCT3,BB.ACCT4, BB.ACCT5) ');
         SQL.Add('  AND AA.LEVL <= ' + wLevl);
         SQL.Add('  AND BB.ACCT_CD = CC.ACCT_CD ');
         SQL.Add('  AND CC.COST_UNT IN (SELECT DEPT_CD FROM CCDEPART_CON WHERE FUL_DEPT_CD LIKE ''%' + wCostUnt + '%'') ');
         SQL.Add('GROUP BY AA.ACCT_CD,AA.ACCT_NM,AA.LEVL ');
         SQL.Add(',(CASE WHEN (AA.LEVL >= 3) AND (AA.IN_ACCT_YN = ''Y'') THEN CC.COST_UNT ELSE '''' END ) ');
         //      SQL.Add('(case when '''+wCostUnt+''' = ''%'' then '''' else CC.COST_UNT end ) ');

         SQLWriter(CDset1);

         Open;
      end;

      bbt_Print.Enabled := not (CDSet1.Eof);

   finally
      HideWait;
   end;
end;

procedure TGC5220S5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5220S5.FormShow(Sender: TObject);
begin
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);    // 편성구분
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro;                     // 예산계정코드
   CDSetAC.Close;
   CDSetAC.Open;

   dtp_From.Date := StrToDate(Copy(gSysDate_1, 1, 8) + '01');
   dtp_To.Date := StrToDate2(GetLastDate(dtp_From.Date));
end;

procedure TGC5220S5.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5220S5.ed_AcctChange(Sender: TObject);
begin
   dblcombx_acct.KeyValue := ed_acct.Text;
end;

procedure TGC5220S5.dblcombx_AcctClick(Sender: TObject);
begin
   ed_acct.Text := dblcombx_acct.KeyValue;
end;

procedure TGC5220S5.dblcombx_DeptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5220S5.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5220S5.BitBtn1Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;
end;

procedure TGC5220S5.BitBtn2Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;

   GC9002S1.Free;
end;

procedure TGC5220S5.bbt_printClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      CDSet1.DisableControls;
      GC5220S8 := TGC5220S8.Create(Application);
      GC5220S8.Qrl_date.Caption := '조회기간:' + FormatDateTime('YYYYMMDD', dtp_From.Date) + '~' + FormatDateTime('YYYYMMDD', dtp_To.Date);

      GC5220S8.QuickRep1.Preview;

   finally
      CDSet1.EnableControls;
      GC5220S8 := nil;
      GC5220S8.Free;
   end;
end;

procedure TGC5220S5.bbt_ExcelClick(Sender: TObject);
begin
   if not CDSet1.Active or (CDSet1.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   CDSToExcel(CDSet1);
end;

procedure TGC5220S5.FormCreate(Sender: TObject);
begin

   // 기획경영팀만 사용가능하도록한다.
   dblcombx_Dept.Enabled := (s_Dept_CD = '22CA');

   ed_Dept.Enabled := (s_Dept_CD = '22CA');

   // 로그인 부서의 부서코드를 기본값으로 셋팅한다.
   ed_Dept.Text := s_DEPT_CD;
   dblcombx_Dept.KeyValue := s_DEPT_CD;

end;

procedure TGC5220S5.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

procedure TGC5220S5.BitBtn3Click(Sender: TObject);
begin
   //부서tree
   CreateChildForm(TForm(GDA019S), TGDA019S, Sender);
end;

end.
