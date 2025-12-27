unit GC3430T;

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
   ComCtrls,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   Db,
   DBClient,
   Mask,
   DBCtrls,
   ADODB;

type
   TGC3430S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label2: TLabel;
      dsDetail: TDataSource;
      Label5: TLabel;
      BitBtnEnd: TBitBtn;
      Label17: TLabel;
      Label1: TLabel;
      DSSCH: TDataSource;
      DBLC_LeaCls: TDBLookupComboBox;
      DTP_SDte: TDateTimePicker;
      DTP_EDte: TDateTimePicker;
      BitBtnSel: TBitBtn;
      DBLC_BnkCd: TDBLookupComboBox;
      PC_Lease: TPageControl;
      TS_All: TTabSheet;
      DBG_All: TDBGrid;
      TS_Detail: TTabSheet;
      TS_Schedule: TTabSheet;
      DBG_Detail: TDBGrid;
      Panel4: TPanel;
      Label3: TLabel;
      Label4: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      PnlD_MONY: TPanel;
      Panel15: TPanel;
      Panel16: TPanel;
      Panel17: TPanel;
      Panel18: TPanel;
      Panel19: TPanel;
      Panel20: TPanel;
      Panel21: TPanel;
      Panel22: TPanel;
      Panel23: TPanel;
      Panel26: TPanel;
      RBT_MgtNo: TRadioButton;
      RBT_EndDate: TRadioButton;
      RBT_BnkCd: TRadioButton;
      RBT_Mony: TRadioButton;
      dsAll: TDataSource;
      DBText1: TDBText;
      DBText2: TDBText;
      DBText3: TDBText;
      DBText4: TDBText;
      DBText5: TDBText;
      DBText6: TDBText;
      DBText7: TDBText;
      DBText8: TDBText;
      DBText9: TDBText;
      DBText10: TDBText;
      Panel27: TPanel;
      Label10: TLabel;
      Label11: TLabel;
      pnl_Mony: TPanel;
      pnl_FMony: TPanel;
      Panel30: TPanel;
      Panel31: TPanel;
      Label12: TLabel;
      Label13: TLabel;
      pnl_ExcRate: TPanel;
      pnl_AccRate: TPanel;
      Label14: TLabel;
      pnl_AplRate: TPanel;
      Label15: TLabel;
      pnl_ExcMony: TPanel;
      Label16: TLabel;
      Label18: TLabel;
      pnl_MonyIJa: TPanel;
      pnl_FMonyIja: TPanel;
      Label19: TLabel;
      pnl_ExcMony1: TPanel;
      Panel39: TPanel;
      pnl_Ija: TPanel;
      pnl_FIja: TPanel;
      pnl_ExcIja: TPanel;
      pnl_CalMony1: TPanel;
      pnl_CalMony2: TPanel;
      dsRate: TDataSource;
      CDSetLea: TADOQuery;
      dsLea: TDataSource;
      CDSetAll: TADOQuery;
      CDSetAllLEASE_MGTNO: TStringField;
      CDSetAllREG_USR: TStringField;
      CDSetAllREGDTE: TStringField;
      CDSetAllLEASE_CLS_CD: TStringField;
      CDSetAllBNK_CD: TStringField;
      CDSetAllACCNO: TStringField;
      CDSetAllMGTNO: TStringField;
      CDSetAllLEDGER_NO: TStringField;
      CDSetAllLEASE_NM: TStringField;
      CDSetAllASSET_KND_CD: TStringField;
      CDSetAllFXASSET_MGTNO: TStringField;
      CDSetAllSDTE: TStringField;
      CDSetAllEDTE: TStringField;
      CDSetAllRES_TERM: TIntegerField;
      CDSetAllRPY_TERM: TIntegerField;
      CDSetAllRPY_PRD_CD: TStringField;
      CDSetAllT_RET_CNT: TIntegerField;
      CDSetAllCUR_CD: TStringField;
      CDSetAllEXC_RAT: TBCDField;
      CDSetAllPRINCP: TBCDField;
      CDSetAllF_PRINCP: TBCDField;
      CDSetAllIJA_RAT: TBCDField;
      CDSetAllLuLEASE_CLS_CD: TStringField;
      CDSetAllLuCUR_CD: TStringField;
      CDSetAllLuBNK_CD: TStringField;
      CDSetDetail: TADOQuery;
      CDSetDetailLEASE_MGTNO: TStringField;
      CDSetDetailLEASE_NM: TStringField;
      CDSetDetailBNK_CD: TStringField;
      CDSetDetailCUR_CD: TStringField;
      CDSetDetailEXC_RAT: TBCDField;
      CDSetDetailACC_RATE: TBCDField;
      CDSetDetailAPL_RATE: TBCDField;
      CDSetDetailPRINCP: TBCDField;
      CDSetDetailF_PRINCP: TBCDField;
      CDSetDetailIJA: TBCDField;
      CDSetDetailF_IJA: TBCDField;
      CDSetDetailRPY_PRINCP: TBCDField;
      CDSetDetailRPY_F_PRINCP: TBCDField;
      CDSetDetailEXG_PRINCP: TBCDField;
      CDSetDetailEXG_IJA: TBCDField;
      CDSetDetailLuCUR_CD: TStringField;
      CDSetDetailLuBNK_CD: TStringField;
      CDSetSCH: TADOQuery;
      CDSetSCHPY_DTE: TStringField;
      CDSetSCHPRINCP: TBCDField;
      CDSetSCHF_PRINCP: TBCDField;
      CDSetSCHRPY_PRINCP: TBCDField;
      CDSetSCHRPY_F_PRINCP: TBCDField;
      CDSetSCHIJA: TBCDField;
      CDSetSCHF_IJA: TBCDField;
      CDSetSCHCaRPY_CNT: TStringField;
      CDSetSCHCaPY_DTE: TStringField;
      CDSetRate: TADOQuery;
      CDSetRateTOT_IJA: TBCDField;
      CDSetRateTOT_F_IJA: TBCDField;
      CDSetRateCUR_IJA: TBCDField;
      CDSetRateCUR_F_IJA: TBCDField;
      CDSetSCHRPY_CNT: TBCDField;
      CDSetDetailRPY_CNT: TIntegerField;
      CDSetDetailIJA_CALMONY: TBCDField;
      CDSetDetailF_IJA_CALMONY: TBCDField;
      CDSetDetailF_CALMONY1: TBCDField;
      CDSetDetailF_CALMONY2: TBCDField;
      CDSetDetailPY_DTE: TStringField;
      DBGrid1: TDBGrid;
      Panel24: TPanel;
      Panel25: TPanel;
      Panel5: TPanel;
      Panel8: TPanel;
      Panel6: TPanel;
      Panel14: TPanel;
      Panel7: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      Panel11: TPanel;
      Panel12: TPanel;
      Panel13: TPanel;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure PC_LeaseChange(Sender: TObject);
      procedure CDSetSCHCalcFields(DataSet: TDataSet);
      procedure RBT_MgtNoClick(Sender: TObject);
      procedure dsDetailDataChange(Sender: TObject; Field: TField);
      procedure FormShow(Sender: TObject);
      procedure DTP_SDteChange(Sender: TObject);
   private
      procedure SelectLEASE(sTS: TTabSheet);
      procedure DisplaySumMony;
   public
      { Public declarations }
   end;

var
   GC3430S: TGC3430S;

implementation

uses GCCMNDMT,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC3430S.FormCreate(Sender: TObject);
begin
   with GCCmnDMS do
   begin
      CDSet02.Close;
      CDSet02.Open;
      CDSet08.Close;
      CDSet08.Open;
      CDSet16.Close;
      CDSet16.Open;
   end;

   // 리스구분코드를 가져온다
   CDSetLea.Close;
   CDSetLea.Open;
end;

procedure TGC3430S.FormShow(Sender: TObject);
begin
   DTP_SDte.Date := StrToDate(gSysDate_1);
   DTP_EDte.Date := StrToDate(gSysDate_1);
   DBLC_BnkCd.KeyValue := '';
   DBLC_LeaCls.KeyValue := '';
   PC_Lease.ActivePage := TS_All;
end;

procedure TGC3430S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC3430S := nil;
end;

// Close

procedure TGC3430S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// Enter Key

procedure TGC3430S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

// Back Key

procedure TGC3430S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
      TDBLookupComboBox(Sender).KeyValue := '';
end;

// 조회

procedure TGC3430S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      pnl_ExcRate.Caption := '0';
      pnl_AccRate.Caption := '0';
      pnl_AplRate.Caption := '0';
      // 금회차합계
      pnl_Mony.Caption := '0';
      pnl_FMony.Caption := '0';
      pnl_ExcMony.Caption := '0';
      pnl_Ija.Caption := '0';
      pnl_FIja.Caption := '0';
      pnl_ExcIja.Caption := '0';
      // 전회차합계
      pnl_MonyIja.Caption := '0';
      pnl_FMonyIja.Caption := '0';
      pnl_CalMony1.Caption := '0';
      pnl_CalMony2.Caption := '0';
      pnl_ExcMony1.Caption := '0';

      // 상환내역자료가 없으면 상세내역과 상환계획을 종료한다.
      if CDSetDetail.Active then
         CDSetDetail.Close;
      if CDSetSCH.Active then
         CDSetSCH.Close;
      if CDSetRate.Active then
         CDSetRate.Close;

      PC_Lease.ActivePage := TS_All;

      with CDSetAll do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select distinct b.LEASE_MGTNO	LEASE_MGTNO,                           '
            + '        b.REG_USR		          REG_USR,                               '
            + '        b.REGDTE		            REGDTE,                                '
            + '        b.LEASE_CLS_CD		      LEASE_CLS_CD,                          '
            + '        b.BNK_CD		            BNK_CD,                                '
            + '        b.ACCNO			          ACCNO,                                 '
            + '        b.MGTNO			          MGTNO,                                 '
            + '	       b.LEDGER_NO		        LEDGER_NO,                             '
            + '	       b.LEASE_NM		          LEASE_NM,                              '
            + '	       b.ASSET_KND_CD		      ASSET_KND_CD,                          '
            + '	       b.FXASSET_MGTNO		    FXASSET_MGTNO,	                       '
            + '	       b.SDTE			            SDTE,		                               '
            + '	       b.EDTE			            EDTE,	                                 '
            + '	       b.RES_TERM		          RES_TERM,	                             '
            + '	       b.RPY_TERM		          RPY_TERM,	                             '
            + '	       b.RPY_PRD_CD		        RPY_PRD_CD,	                           '
            + '	       b.T_RET_CNT		        T_RET_CNT,                             '
            + '	       b.CUR_CD		            CUR_CD,	                               '
            + '	       b.EXC_RAT		          EXC_RAT,                               '
            + '	       b.PRINCP		            PRINCP,                                '
            + '	       b.F_PRINCP		          F_PRINCP,                              '
            + '	       b.IJA_RAT		          IJA_RAT		                             '
            + '   from                                                               '
            + '       (  select a.REGDTE,                                            '
            + '                 a.FIS_DTE,                                           '
            + '                 a.SLP_CD,                                            '
            + '                 a.SEQNO                                              '
            + '            from GCPSLPFT a, GCSLIPFT b                               '
            + '           where a.SLP_CD = ''2''                                     '
            + '             and a.FIS_DTE between ''' + DateToStr2(DTP_SDte.Date) + '''  '
            + '             and ''' + DateToStr2(DTP_EDte.Date) + '''                    '
            + '             and a.ROWNO  = 1                                         '
            + '             and a.REGDTE = b.REGDTE                                  '
            + '             and a.SLP_CD = b.SLP_CD                                  '
            + '             and a.SEQNO  = b.SEQNO                                   '
            + '             and a.ROWNO  = b.ROWNO                                   '
            + '             and b.SLP_ACT_CD > ''6''                                 '
            + '        ) a,                                                          '
            + '          GCLEAMBT b, GCLEADEM c                                      '
            + '  where b.LEASE_CLS_CD LIKE rtrim(''' + DBLC_LeaCls.KeyValue + ''')+''%'' '
            + '    and b.BNK_CD LIKE rtrim(''' + DBLC_BnkCd.KeyValue + ''') + ''%''      '
            + '    and c.FIS_DTE between ''' + DateToStr2(DTP_SDte.Date) + '''           '
            + '    and ''' + DateToStr2(DTP_EDte.Date) + '''                             '
            + '    and a.FIS_DTE     = c.FIS_DTE                                     '
            + '    and b.LEDGER_NO   = c.CONTACT_NO                                  '
            + '    and c.SLP_NO IS NOT NULL                                          '
            + '    and c.SLP_NO      = a.REGDTE + a.SLP_CD + a.SEQNO                 ';

         if RBT_MgtNo.Checked then
            SQL.Text := SQL.Text + ' ORDER BY LEASE_MGTNO '
         else
            if RBT_EndDate.Checked then
            SQL.Text := SQL.Text + ' ORDER BY EDTE        '
         else
            if RBT_BnkCd.Checked then
            SQL.Text := SQL.Text + ' ORDER BY BNK_CD      '
         else
            if RBT_Mony.Checked then
            SQL.Text := SQL.Text + ' ORDER BY PRINCP      ';

         Open;
         EnableControls;
      end;

   finally
      HideWait;
   end;
end;

// 선택된 페이지에 해당하는 내역을 조회한다.

procedure TGC3430S.SelectLEASE(sTS: TTabSheet);
var
   wIDX: Integer;
begin
   try
      Screen.Cursor := crHourGlass;

      pnl_ExcRate.Caption := '0';
      pnl_AccRate.Caption := '0';
      pnl_AplRate.Caption := '0';
      // 금회차합계
      pnl_Mony.Caption := '0';
      pnl_FMony.Caption := '0';
      pnl_ExcMony.Caption := '0';
      pnl_Ija.Caption := '0';
      pnl_FIja.Caption := '0';
      pnl_ExcIja.Caption := '0';
      // 전회차합계
      pnl_MonyIja.Caption := '0';
      pnl_FMonyIja.Caption := '0';
      pnl_CalMony1.Caption := '0';
      pnl_CalMony2.Caption := '0';
      pnl_ExcMony1.Caption := '0';

      // 조회기준
      if RBT_MgtNo.Checked then
         wIDX := 1
      else
         if RBT_EndDate.Checked then
         wIDX := 2
      else
         if RBT_BnkCd.Checked then
         wIDX := 3
      else
         if RBT_Mony.Checked then
         wIDX := 4;

      // 상환내역
      if sTS = TS_All then
      begin
         if CDSetAll.Active then
            Exit;

         with CDSetAll do
         begin
            DisableControls;
            Close;
            Sql.Clear;
            SQL.Text := ' select distinct b.LEASE_MGTNO	LEASE_MGTNO,               '
               + '        b.REG_USR		          REG_USR,                   '
               + '        b.REGDTE		            REGDTE,                    '
               + '        b.LEASE_CLS_CD		      LEASE_CLS_CD,              '
               + '        b.BNK_CD		            BNK_CD,                    '
               + '        b.ACCNO			          ACCNO,                     '
               + '        b.MGTNO			          MGTNO,                     '
               + '	       b.LEDGER_NO		        LEDGER_NO,                 '
               + '	       b.LEASE_NM		          LEASE_NM,                  '
               + '	       b.ASSET_KND_CD		      ASSET_KND_CD,              '
               + '	       b.FXASSET_MGTNO		    FXASSET_MGTNO,	           '
               + '	       b.SDTE			            SDTE,		                   '
               + '	       b.EDTE			            EDTE,	                     '
               + '	       b.RES_TERM		          RES_TERM,	                 '
               + '	       b.RPY_TERM		          RPY_TERM,	                 '
               + '	       b.RPY_PRD_CD		        RPY_PRD_CD,	               '
               + '	       b.T_RET_CNT		        T_RET_CNT,                 '
               + '	       b.CUR_CD		            CUR_CD,	                   '
               + '	       b.EXC_RAT		          EXC_RAT,                   '
               + '	       b.PRINCP		            PRINCP,                    '
               + '	       b.F_PRINCP		          F_PRINCP,                  '
               + '	       b.IJA_RAT		          IJA_RAT		                 '
               + '   from                                                   '
               + '       (  select a.REGDTE,                                '
               + '                 a.FIS_DTE,                               '
               + '                 a.SLP_CD,                                '
               + '                 a.SEQNO                                  '
               + '            from GCPSLPFT a, GCSLIPFT b                   '
               + '           where a.SLP_CD = ''2''                         '
               + '             and a.FIS_DTE between ''' + DateToStr2(DTP_SDte.Date) + ''' and ''' + DateToStr2(DTP_EDte.Date) + ''' '
               + '             and a.ROWNO  = 1                             '
               + '             and a.REGDTE = b.REGDTE                      '
               + '             and a.SLP_CD = b.SLP_CD                      '
               + '             and a.SEQNO  = b.SEQNO                       '
               + '             and a.ROWNO  = b.ROWNO                       '
               + '             and b.SLP_ACT_CD > ''6''                     '
               + '        ) a,                                              '
               + '          GCLEAMBT b, GCLEADEM c                          '
               + '  where b.LEASE_CLS_CD LIKE rtrim(''' + DBLC_LeaCls.KeyValue + ''') + ''%'' '
               + '    and b.BNK_CD LIKE rtrim(''' + DBLC_BnkCd.KeyValue + ''') + ''%''             '
               + '    and c.FIS_DTE between ''' + DateToStr2(DTP_SDte.Date) + ''' and ''' + DateToStr2(DTP_EDte.Date) + ''' '
               + '    and a.FIS_DTE     = c.FIS_DTE                         '
               + '    and b.LEDGER_NO   = c.CONTACT_NO                      '
               + '    and c.SLP_NO IS NOT NULL                              '
               + '    and c.SLP_NO      = a.REGDTE + a.SLP_CD + a.SEQNO     '
               + '  order by b.LEASE_MGTNO                                  ';
            Open;
            EnableControls;

            // 상환내역자료가 없으면 상세내역과 상환계획을 종료한다.
            if RecordCount = 0 then
            begin
               if CDSetDetail.Active then
                  CDSetDetail.Close;
               if CDSetSCH.Active then
                  CDSetSCH.Close;
               if CDSetRate.Active then
                  CDSetRate.Close;
            end;
         end;
      end;
      // 상세내역
      if sTS = TS_Detail then
      begin
         with CDSetDetail do
         begin
            DisableControls;
            Close;
            Sql.Clear;
            SQL.Text := ' select a.LEASE_MGTNO      LEASE_MGTNO,                                    '
               + '        a.LEASE_NM         LEASE_NM,                                       '
               + '        b.RPY_CNT          RPY_CNT,                                        '
               + '        d.PY_DTE           PY_DTE,                                         '
               + '        a.BNK_CD           BNK_CD,                                         '
               + '        a.CUR_CD           CUR_CD,                                         '
               + '        a.EXC_RAT          EXC_RAT,                                        '
               + '        b.ACC_RATE         ACC_RATE,                                       '
               + '        b.APL_RATE         APL_RATE,                                       '
               + '        b.IJA_CALMONY      IJA_CALMONY,                                    '
               + '        b.F_IJA_CALMONY    F_IJA_CALMONY,                                  '
               + '        b.F_CALMONY1       F_CALMONY1,                                     '
               + '        b.F_CALMONY2       F_CALMONY2,                                     '
               + '        d.PRINCP           PRINCP,                                         '
               + '        d.F_PRINCP         F_PRINCP,                                       '
               + '        d.IJA              IJA,                                            '
               + '        d.F_IJA            F_IJA,                                          '
               + '        d.RPY_PRINCP       RPY_PRINCP,                                     '
               + '        d.RPY_F_PRINCP     RPY_F_PRINCP,                                   '
               + '        (d.F_PRINCP * b.ACC_RATE) - (d.F_PRINCP * b.APL_RATE) EXG_PRINCP,  '
               + '        (d.F_IJA    * b.ACC_RATE) - (d.F_IJA    * b.APL_RATE) EXG_IJA      '
               + '   from (                                                                  '
               + '          select /*+ index_asc(a PK_GCPSLPFT) */                           '
               + '                 a.REGDTE         REGDTE,                                  '
               + '                 a.FIS_DTE        FIS_DTE,                                 '
               + '                 a.SLP_CD         SLP_CD,                                  '
               + '                 a.SEQNO          SEQNO,                                   '
               + '                 SUM(a.C_MONY)    C_MONY,                                  '
               + '                 SUM(a.D_MONY)    D_MONY                                   '
               + '            from GCPSLPFT a, GCSLIPFT b                                    '
               + '           where a.SLP_CD = ''2''                                          '
               + '             and a.FIS_DTE between ''' + DateToStr2(DTP_SDte.Date) + '''       '
               + '             and ''' + DateToStr2(DTP_EDte.Date) + '''                         '
               + '             and a.ROWNO  = 1                                              '
               + '             and a.REGDTE = b.REGDTE                                       '
               + '             and a.SLP_CD = b.SLP_CD                                       '
               + '             and a.SEQNO  = b.SEQNO                                        '
               + '             and a.ROWNO  = b.ROWNO                                        '
               + '             and b.SLP_ACT_CD > ''6''                                      '
               + '           group by a.REGDTE, a.FIS_DTE, a.SLP_CD, a.SEQNO                 '
               + '        ) c,                                                               '
               + '          GCLEAMBT a, GCLEADEM b, GCLERPLT d                               '
               + '  where a.LEASE_CLS_CD LIKE rtrim(''' + DBLC_LeaCls.KeyValue + ''') + ''%''    '
               + '    and a.LEASE_MGTNO  LIKE rtrim(''' + CDSetAll.FieldByName('LEASE_MGTNO').AsString + ''') + ''%'''
               + '    and a.BNK_CD       LIKE rtrim(''' + CDSetAll.FieldByName('BNK_CD').AsString + ''') + ''%''     '
               + '    and a.LEASE_MGTNO = d.LEASE_MGTNO                                      '
               + '    and a.LEDGER_NO   = b.CONTACT_NO                                       '
               + '    and c.FIS_DTE     = b.FIS_DTE                                          '
               + '    and b.SLP_NO      = c.REGDTE + c.SLP_CD + c.SEQNO                      '
               + '    and b.SLP_NO IS NOT NULL                                               '
               + '    and b.RPY_CNT     = d.RPY_CNT                                          ';

            case wIDX of
               1:                                 // 관리번호순
                  SQL.Text := SQL.Text + '  order by a.LEASE_MGTNO ';
               2:                                 // 납입일자순
                  SQL.Text := SQL.Text + '  order by d.PY_DTE ';
               3:                                 // 금융기관별
                  SQL.Text := SQL.Text + '  order by a.BNK_CD ';
               4:                                 // 미상환원금순
                  SQL.Text := SQL.Text + '  order by d.RPY_PRINCP ';
            end;

            Open;
            EnableControls;

            DisplaySumMony;
         end;
      end;
      // 상환계획
      if sTS = TS_Schedule then
      begin
         with CDSetSCH do
         begin
            DisableControls;
            Close;
            Sql.Clear;
            SQL.Text := ' select b.RPY_CNT            RPY_CNT,                                     '
               + '        b.PY_DTE             PY_DTE,                                      '
               + '        SUM(b.PRINCP)        PRINCP,                                      '
               + '        SUM(b.F_PRINCP)      F_PRINCP,                                    '
               + '        SUM(b.RPY_PRINCP)    RPY_PRINCP,                                  '
               + '        SUM(b.RPY_F_PRINCP)  RPY_F_PRINCP,                                '
               + '        SUM(b.IJA)           IJA,                                         '
               + '        SUM(b.F_IJA)         F_IJA                                        '
               + '   from GCLEAMBT a, GCLERPLT b                                            '
               + '  where a.LEASE_MGTNO = b.LEASE_MGTNO                                     '
               + '    and b.LEASE_MGTNO LIKE rtrim(''' + CDSetAll.FieldByName('LEASE_MGTNO').AsString + ''') + ''%'' '
               + '    and a.BNK_CD      LIKE rtrim(''' + CDSetAll.FieldByName('BNK_CD').AsString + ''') + ''%''      '
               + '  group by b.RPY_CNT, b.PY_DTE                                            ';
            Open;
            EnableControls;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 페이지가 변경될 때

procedure TGC3430S.PC_LeaseChange(Sender: TObject);
begin
   if not (CDSetAll.Active) or (CDSetAll.RecordCount = 0) then
      Exit;
   SelectLEASE(PC_Lease.ActivePage);
end;

// 상환계획 CalcField

procedure TGC3430S.CDSetSCHCalcFields(DataSet: TDataSet);
begin
   // 1 => 제 1회
   CDSetSCH.FieldByName('CaRPY_CNT').AsString := '제 ' + Format('%2d', [CDSetSCH.FieldByName('RPY_CNT').AsInteger]) + ' 회';
   // 19961025 => 1999년 10월 25일
   CDSetSCH.FieldByName('CaPY_DTE').AsString := Copy(CDSetSCH.FieldByName('PY_DTE').AsString, 1, 4) + '년 ' +
      Copy(CDSetSCH.FieldByName('PY_DTE').AsString, 5, 2) + ' 월 ' +
      Copy(CDSetSCH.FieldByName('PY_DTE').AsString, 7, 2) + ' 일';
end;

// 정렬기준

procedure TGC3430S.RBT_MgtNoClick(Sender: TObject);
begin
   if not CDSetAll.Active then
      Exit;
   // Sort
   BitBtnSelClick(Sender);
end;

// 상세내역의 합계내역을 조회한다.

procedure TGC3430S.DisplaySumMony;
var
   wExcRate, wAccRate, wAplRate: Double;
   wMony, wFMony, wExcMony: Double;
   wIja, wFIja, wExcIja: Double;
   wMonyIja, wFMonyIja: Double;
   wCalMony1, wCalMony2: Double;
begin
   wExcRate := 0;
   wAccRate := 0;
   wAplRate := 0;
   wMony := 0;
   wFMony := 0;
   wExcMony := 0;
   wIja := 0;
   wFIja := 0;
   wExcIja := 0;
   wMonyIja := 0;
   wFMonyIja := 0;
   wCalMony1 := 0;
   wCalMony2 := 0;

   with CDSetDetail do
   begin
      DisableControls;
      First;
      while not eof do
      begin
         wExcRate := wExcRate + FieldByName('EXC_RAT').AsFloat;
         wAccRate := wAccRate + FieldByName('ACC_RATE').AsFloat;
         wAplRate := wAplRate + FieldByName('APL_RATE').AsFloat;
         wMony := wMony + FieldByName('PRINCP').AsFloat;
         wFMony := wFMony + FieldByName('F_PRINCP').AsFloat;
         wExcMony := wExcMony + FieldByName('EXG_PRINCP').AsFloat;
         wIja := wIja + FieldByName('IJA').AsFloat;
         wFIja := wFIja + FieldByName('F_IJA').AsFloat;
         wExcIja := wExcIja + FieldByName('EXG_IJA').AsFloat;
         wMonyIja := wMonyIja + FieldByName('IJA_CALMONY').AsFloat;
         wFMonyIja := wFMonyIja + FieldByName('F_IJA_CALMONY').AsFloat;
         wCalMony1 := wCalMony1 + FieldByName('F_CALMONY1').AsFloat;
         wCalMony2 := wCalMony2 + FieldByName('F_CALMONY2').AsFloat;

         Next;
      end;
      EnableControls;
   end;

   // 합계
   pnl_ExcRate.Caption := FormatFloat('###,##0.0', wExcRate);
   pnl_AccRate.Caption := FormatFloat('###,##0.0', wAccRate);
   pnl_AplRate.Caption := FormatFloat('###,##0.0', wAplRate);
   // 금회차합계
   pnl_Mony.Caption := FormatFloat('###,##0', wMony);
   pnl_FMony.Caption := FormatFloat('###,##0', wFMony);
   pnl_ExcMony.Caption := FormatFloat('###,##0', wExcMony);
   pnl_Ija.Caption := FormatFloat('###,##0', wIja);
   pnl_FIja.Caption := FormatFloat('###,##0', wFIja);
   pnl_ExcIja.Caption := FormatFloat('###,##0', wExcIja);
   // 전회차합계
   pnl_MonyIja.Caption := FormatFloat('###,##0', wMonyIja);
   pnl_FMonyIja.Caption := FormatFloat('###,##0', wFMonyIja);
   pnl_CalMony1.Caption := FormatFloat('###,##0', wCalMony1);
   pnl_CalMony2.Caption := FormatFloat('###,##0', wCalMony2);
   pnl_ExcMony1.Caption := pnl_CalMony1.Caption;
end;

procedure TGC3430S.dsDetailDataChange(Sender: TObject; Field: TField);
var
   wMgtNo, wCnt: string;
begin
   wMgtNo := CDSetDetail.FieldByName('LEASE_MGTNO').AsString;
   wCnt := IntToStr(CDSetDetail.FieldByName('RPY_CNT').AsInteger);

   with CDSetRate do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' select SUM(IJA)     TOT_IJA,       '
         + '        SUM(F_IJA)   TOT_F_IJA,     '
         + '        SUM(IJA)  -SUM(CASE RPY_CNT WHEN 1 THEN 0 ELSE (CASE SIGN(RPY_CNT-' + wCnt + ') WHEN 1 THEN 0 ELSE IJA   END) END)  CUR_IJA,  '
         + '        SUM(F_IJA)-SUM(CASE RPY_CNT WHEN 1 THEN 0 ELSE (CASE SIGN(RPY_CNT-' + wCnt + ') WHEN 1 THEN 0 ELSE F_IJA END) END)  CUR_F_IJA '
         + '   from GCLERPLT                    '
         + '  where LEASE_MGTNO = ''' + wMgtNO + '''';
      Open;
      EnableControls;
   end;
end;

procedure TGC3430S.DTP_SDteChange(Sender: TObject);
begin
   DTP_EDte.Date := DTP_SDTe.Date;
end;

end.
