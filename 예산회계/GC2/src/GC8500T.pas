unit GC8500T;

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
   ExtCtrls,
   StdCtrls,
   Buttons,
   ComCtrls,
   Grids,
   DBGrids,
   DBCGrids,
   Db,
   DBClient,
   Mask,
   DBCtrls,
   DBTables,
   Variants,
   ADODB;

type
   TGC8500S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label1: TLabel;
      BitBtnSel: TBitBtn;
      Cbo_LedgerNo: TComboBox;
      Label2: TLabel;
      DTP_FisDte: TDateTimePicker;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      Panel4: TPanel;
      Panel5: TPanel;
      Label3: TLabel;
      Label4: TLabel;
      DBG_FIja: TDBGrid;
      Panel6: TPanel;
      Label5: TLabel;
      Label6: TLabel;
      Label7: TLabel;
      Label8: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      Label15: TLabel;
      DBGrid1: TDBGrid;
      ds1: TDataSource;
      Panel11: TPanel;
      Panel12: TPanel;
      DBGrid2: TDBGrid;
      Bevel1: TBevel;
      Bevel2: TBevel;
      Bevel3: TBevel;
      DBEdit1: TDBEdit;
      Panel13: TPanel;
      Panel14: TPanel;
      DBEdit2: TDBEdit;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit5: TDBEdit;
      DBEdit6: TDBEdit;
      DBEdit7: TDBEdit;
      DBEdit8: TDBEdit;
      DBEdit9: TDBEdit;
      DBEdit10: TDBEdit;
      DBEdit11: TDBEdit;
      DBEdit12: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit14: TDBEdit;
      DBEdit15: TDBEdit;
      Panel15: TPanel;
      Pnl_F_PRINCP: TPanel;
      Panel17: TPanel;
      Pnl_F_Days: TPanel;
      Pnl_F_StdRate: TPanel;
      Pnl_F_ChgRate: TPanel;
      Pnl_F_SepRate: TPanel;
      Pnl_F_CtrlMony: TPanel;
      Pnl_F_CalMony: TPanel;
      Panel24: TPanel;
      Pnl_Sum: TPanel;
      Pnl_Rate: TPanel;
      Pnl_CalRate: TPanel;
      Pnl_BetRate: TPanel;
      Pnl_CalSum: TPanel;
      Panel32: TPanel;
      Panel25: TPanel;
      Bevel5: TBevel;
      Panel27: TPanel;
      Pnl_RPY_PRINCP: TPanel;
      Panel34: TPanel;
      Pnl_Days: TPanel;
      Pnl_BegRate: TPanel;
      Pnl_ChgRate: TPanel;
      Pnl_SepRate: TPanel;
      Pnl_CalMony: TPanel;
      Panel40: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      Panel41: TPanel;
      Panel42: TPanel;
      Panel43: TPanel;
      Panel44: TPanel;
      Panel45: TPanel;
      Panel46: TPanel;
      Panel47: TPanel;
      Panel49: TPanel;
      Panel50: TPanel;
      pnl_ContactNo: TPanel;
      pnl_BnkCd: TPanel;
      Pnl_Cnt: TPanel;
      Panel52: TPanel;
      Panel53: TPanel;
      Panel54: TPanel;
      Panel55: TPanel;
      Panel56: TPanel;
      dsMgtNo: TDataSource;
      dsCnt: TDataSource;
      Panel7: TPanel;
      Panel8: TPanel;
      Panel48: TPanel;
      DsSum: TDataSource;
      Label16: TLabel;
      pnl_ConvMony: TPanel;
      pnl_ConvIja: TPanel;
      pnl_ConvTotal: TPanel;
      pnl_Mony: TPanel;
      pnl_Ija: TPanel;
      pnl_F_Mony: TPanel;
      pnl_F_Ija: TPanel;
      Pnl_FTotal: TPanel;
      Pnl_SubMony: TPanel;
      pnl_SubTotal: TPanel;
      pnl_PluMony: TPanel;
      pnl_SubIja: TPanel;
      pnl_PluTotal: TPanel;
      pnl_MinMony: TPanel;
      pnl_MinTotal: TPanel;
      Pnl_TotMony: TPanel;
      pnl_TotIja: TPanel;
      pnl_TotTotal: TPanel;
      pnl_F_PluMony: TPanel;
      pnl_F_PluTotal: TPanel;
      pnl_F_MinMony: TPanel;
      pnl_F_MinTotal: TPanel;
      pnl_FIjaMony: TPanel;
      pnl_Total3: TPanel;
      Pnl_WIja: TPanel;
      pnl_Total1: TPanel;
      Pnl_FIja: TPanel;
      pnl_Total2: TPanel;
      DBGrid3: TDBGrid;
      Pnl_Total: TPanel;
      Panel16: TPanel;
      Panel18: TPanel;
      Panel19: TPanel;
      Panel20: TPanel;
      BitBtnNew: TBitBtn;
      pnl_DSum: TPanel;
      Pnl_CSum: TPanel;
      Panel21: TPanel;
      BitBtnAllDel: TBitBtn;
      BitBtnDel: TBitBtn;
      DSRate: TDataSource;
      Panel22: TPanel;
      DBEdit16: TDBEdit;
      Panel23: TPanel;
      DBEdit17: TDBEdit;
      pnl_WonFir: TPanel;
      pnl_FWonFir: TPanel;
      Panel29: TPanel;
      Panel30: TPanel;
      Panel31: TPanel;
      Panel33: TPanel;
      Panel35: TPanel;
      Panel36: TPanel;
      Panel37: TPanel;
      Panel38: TPanel;
      Panel39: TPanel;
      Panel51: TPanel;
      lbl_Date: TLabel;
      CDSet1: TADOQuery;
      CDMgtNo: TADOQuery;
      CDMgtNoLEASE_MGTNO: TStringField;
      CDMgtNoREG_USR2: TStringField;
      CDMgtNoREGDTE2: TStringField;
      CDMgtNoLEASE_CLS_CD: TStringField;
      CDMgtNoBNK_CD: TStringField;
      CDMgtNoACCNO: TStringField;
      CDMgtNoMGTNO: TStringField;
      CDMgtNoLEDGER_NO: TStringField;
      CDMgtNoLEASE_NM: TStringField;
      CDMgtNoASSET_KND_CD: TStringField;
      CDMgtNoFXASSET_MGTNO: TStringField;
      CDMgtNoSDTE: TStringField;
      CDMgtNoEDTE: TStringField;
      CDMgtNoRES_TERM: TIntegerField;
      CDMgtNoRPY_TERM: TIntegerField;
      CDMgtNoRPY_PRD_CD: TStringField;
      CDMgtNoT_RET_CNT: TIntegerField;
      CDMgtNoCUR_CD: TStringField;
      CDMgtNoEXC_RAT: TBCDField;
      CDMgtNoPRINCP: TBCDField;
      CDMgtNoF_PRINCP: TBCDField;
      CDMgtNoIJA_RAT: TBCDField;
      CDMgtNoBOR_GBN: TStringField;
      CDMgtNoHOSPI: TStringField;
      CDMgtNoIJA: TBCDField;
      CDMgtNoF_IJA: TBCDField;
      CDMgtNoFLAG: TStringField;
      CDMgtNoLuLEASE_CLS_CD: TStringField;
      CDMgtNoLuBNK_CD: TStringField;
      CDSetSum: TADOQuery;
      CDSetRate: TADOQuery;
      CDSetRateAPL_RATE: TBCDField;
      CDSetCnt: TADOQuery;
      CDSetCntDAYS: TIntegerField;
      CDSetCntNOW_PRINCP: TBCDField;
      CDSetCntNOW_F_PRINCP: TBCDField;
      CDSetCntNOW_IJA: TBCDField;
      CDSetCntNOW_F_IJA: TBCDField;
      CDSetCntNOW_RPY_PRINCP: TBCDField;
      CDSetCntNOW_RPY_F_PRINCP: TBCDField;
      CDSetCntNOW_RPY_IJA: TBCDField;
      CDSetCntNOW_RPY_F_IJA: TBCDField;
      CDSetCntST_DTE: TStringField;
      CDSetCntED_DTE: TStringField;
      CDSetCntBEF_PRINCP: TBCDField;
      CDSetCntBEF_F_PRINCP: TBCDField;
      CDSetCntBEF_IJA: TBCDField;
      CDSetCntBEF_F_IJA: TBCDField;
      CDSetCntBEF_RPY_PRINCP: TBCDField;
      CDSetCntBEF_RPY_F_PRINCP: TBCDField;
      CDSetCntBEF_RPY_IJA: TBCDField;
      CDSetCntBEF_RPY_F_IJA: TBCDField;
      CDSetCntIJA_RAT: TBCDField;
      CDSetCntCaNOW_SUM: TFloatField;
      CDSetCntCaNOW_F_SUM: TFloatField;
      Edt_CostUntCD: TEdit;
      DBLCBoxCU1: TDBLookupComboBox;
      CDSetCntNOW_RPY_CNT: TBCDField;
      CDSetCntBEF_RPY_CNT: TBCDField;
      CDMgtNoFRPY_DTE: TStringField;
      DBEdit18: TDBEdit;
      Pnl_Result: TPanel;
      Panel28: TPanel;
      CDSet1CaF_PRINCP: TFloatField;
      CDSet1CaPRINCP: TFloatField;
      CDSet1CaRPY_F_PRINCP: TFloatField;
      CDSet1CaRPY_PRINCP: TFloatField;
      CDSet1CaDAYS: TIntegerField;
      CDSet1CaF_Days: TIntegerField;
      CDSet1CaCONV_MONY: TFloatField;
      CDSet1CaCONV_IJA: TFloatField;
      CDSet1CaCONV_MINUS: TFloatField;
      CDSet1CaCONV_PLUS: TFloatField;
      CDSet1CaCONV_MINUS_IJA: TFloatField;
      CDSet1CaCONV_PLUS_IJA: TFloatField;
      CDSet1CaSUBTOT: TFloatField;
      CDSet1CaSUBTOT_IJA: TFloatField;
      CDSet1CaCONV_SUM: TCurrencyField;
      CDSet1CaCONV_PLUS_SUM: TCurrencyField;
      CDSet1CaCONV_MINUS_SUM: TCurrencyField;
      CDSet1CaSUB_SUM: TCurrencyField;
      CDSet1CaCONV_PL_F_MONY: TFloatField;
      CDSet1CaCONV_MI_F_MONY: TFloatField;
      CDSet1CaCONV_F_SUM: TCurrencyField;
      CDSet1CaCONV_PL_F_IJA: TFloatField;
      CDSet1CaCONV_MI_F_IJA: TFloatField;
      CDSet1CaCONV_PLUS_F_SUM: TFloatField;
      CDSet1CaCONV_MINUS_F_SUM: TCurrencyField;
      CDSet1CaSUM_MONY: TCurrencyField;
      CDSet1CaSUM_IJA: TCurrencyField;
      CDSet1CaSUM_TOTAL: TCurrencyField;
      CDSet1CaAPL_RATE: TFloatField;
      CDSet1CaRPY_CNT: TIntegerField;
      CDSet1CaDEF_RATE: TFloatField;
      CDSet1CaDEF_RATE1: TFloatField;
      CDSet1REGDTE: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1CONTACT_NO: TStringField;
      CDSet1RPY_CNT: TIntegerField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1SLP_NO: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACC_RATE: TBCDField;
      CDSet1APL_RATE: TBCDField;
      CDSet1IJA_SDTE: TStringField;
      CDSet1IJA_EDTE: TStringField;
      CDSet1IJA_BEGRATE: TBCDField;
      CDSet1IJA_CHGRATE: TBCDField;
      CDSet1IJA_SEPRATE: TBCDField;
      CDSet1IJA_CALMONY: TBCDField;
      CDSet1REMK1: TStringField;
      CDSet1F_IJA_SDTE: TStringField;
      CDSet1F_IJA_EDTE: TStringField;
      CDSet1F_IJA_STDRATE: TBCDField;
      CDSet1F_IJA_CHGRATE: TBCDField;
      CDSet1F_IJA_SEPRATE: TBCDField;
      CDSet1F_IJA_CTRLMON: TBCDField;
      CDSet1F_IJA_CALMONY: TBCDField;
      CDSet1F_PAYDTE1: TStringField;
      CDSet1F_CALRATE1: TBCDField;
      CDSet1F_CALMONY1: TBCDField;
      CDSet1REMK2: TStringField;
      CDSet1F_PAYDTE2: TStringField;
      CDSet1F_CALRATE2: TBCDField;
      CDSet1F_CALMONY2: TBCDField;
      CDSet1REMK3: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1FLAG: TStringField;
      CDSet1NOPAY_IJA: TBCDField;
      CDSet1F_PAYRATE1: TBCDField;
      CDSet1F_PAYRATE2: TBCDField;
      CDSet1LuSLP_ACT_CD: TStringField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure DBG_FIjaKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSetCntCalcFields(DataSet: TDataSet);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure BitBtnSavClick(Sender: TObject);
      procedure ds1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure Timer1Timer(Sender: TObject);
      procedure BitBtnAllDelClick(Sender: TObject);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure DBG_FIjaColExit(Sender: TObject);
      procedure DBEdit4Exit(Sender: TObject);
      procedure DBEdit5Exit(Sender: TObject);
      procedure DTP_FisDteChange(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure Edt_CostUntCDChange(Sender: TObject);
      procedure DBLCBoxCU1Click(Sender: TObject);
   private
      rv: Integer;
      wMsg: string;
      procedure LoadLedgerNo;
      procedure GetSumMony;
      procedure DisplaySumMony;
      procedure SettingPayDate(sRpyCnt: Integer);
      function SaveGCLEADEM: Boolean;
   public
      { Public declarations }
   end;

var
   GC8500S: TGC8500S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   gca_p_50;

var
   fFLAG: string = '';
   fS_DTE: string = '';
   fE_DTE: string = '';
   fREGDTE: string = '';
   fSEQNO: string = '';
   fFIS_DTE: string = '';
   fACCRATE: Double = 0;
   fAPLRATE: Double = 0;
   fDay: Integer = 0;
   fDaySum: Integer = 0;
   fPRINCP: Double = 0;
   fPRINCPSum: Double = 0;
   fBegRate: Double = 0;
   fBegSum: Double = 0;
   fChgRate: Double = 0;
   fChgSum: Double = 0;
   fSepRate: Double = 0;
   fSepSum: Double = 0;
   fCalMony: Double = 0;
   fCalSum: Double = 0;
   fF_Day: Integer = 0;
   fF_DaySum: Integer = 0;
   fF_PRINCP: Double = 0;
   fF_PRINCPSUM: Double = 0;
   fF_StdRate: Double = 0;
   fF_StdSum: Double = 0;
   fF_ChgRate: Double = 0;
   fF_ChgSum: Double = 0;
   fF_SepRate: Double = 0;
   fF_SepSum: Double = 0;
   fF_CtrlMony: Double = 0;
   fF_CtrlSum: Double = 0;
   fF_CalMony: Double = 0;
   fF_CalSum: Double = 0;
   fF_CalMony1: Double = 0;
   fF_CalSum1: Double = 0;
   fF_CalMony2: Double = 0;
   fF_CalSum2: Double = 0;
   // 금회차 원화환산금액, 환차익/손
   fPLU_ConvMony: Double = 0;
   fMIN_ConvMony: Double = 0;
   // 금회차 원화환산이자, 환차익/손
   fPLU_ConvIja: Double = 0;
   fMIN_ConvIja: Double = 0;

   // 환율차(원금, 이자)
   fDEF: Double = 0;
   fDEF_Sum: Double = 0;
   fDEF1: Double = 0;
   fDEF_Sum1: Double = 0;

   {$R *.DFM}

procedure TGC8500S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSetCU1.Close;
   GCCmnDMS.CDSetCU1.Open;
   GCCmnDMS.CDSet04.Close;
   GCCmnDMS.CDSet04.Open;
end;

// 화면뜰때

procedure TGC8500S.FormShow(Sender: TObject);
begin
   rv := 0;
   wMsg := '';
   DTP_FisDte.Date := StrToDate(gSysDate_1);
   // 계약번호로드
   LoadLedgerNo;
   Cbo_LedgerNo.ItemIndex := -1;
   Edt_CostUntCD.Text := s_DEPT_CD;
end;

// 화면종료시 변경사항저장

procedure TGC8500S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if not CDSet1.Active then
      Exit;

   // 부서결재이거나 신규인것만 저장하게 수정한다. (2005-01-18)
   if ((CDSet1.FieldByName('SLP_ACT_CD').AsString = '') or (CDSet1.FieldByName('SLP_ACT_CD').AsString = '1')) and
      (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes:
            begin
               try
                  // 저장
                  BitBtnSavClick(nil);
                  // 오류체크
                  if rv <= 0 then
                  begin
                     CanClose := False;
                     Exit;
                  end;
               finally
                  Timer1Timer(Sender);
               end;
            end;

         mrCancel:
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;                                        // Case Of
   end;                                           // if
end;

// 종료

procedure TGC8500S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 화면종료

procedure TGC8500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC8500S := nil;
end;

// 지출예정일자를 수정할 경우

procedure TGC8500S.DTP_FisDteChange(Sender: TObject);
begin
   // 날짜가 수정됨
   Dtp_FisDte.Tag := 1;
end;

// 조회

procedure TGC8500S.BitBtnSelClick(Sender: TObject);
var
   wDiff, wDiff1: Integer;
   wMgtNo, wDate: string;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      CDSet1.LockType := ltBatchOptimistic;

      // Initialize
      fFLAG := '';
      fS_DTE := '';
      fE_DTE := '';
      fDay := 0;
      fDaySum := 0;
      fPRINCP := 0;
      fPRINCPSum := 0;
      fBegRate := 0;
      fBegSum := 0;
      fChgRate := 0;
      fChgSum := 0;
      fSepRate := 0;
      fSepSum := 0;
      fCalMony := 0;
      fCalSum := 0;
      fF_Day := 0;
      fF_DaySum := 0;
      fF_PRINCP := 0;
      fF_PRINCPSUM := 0;
      fF_StdRate := 0;
      fF_StdSum := 0;
      fF_ChgRate := 0;
      fF_ChgSum := 0;
      fF_SepRate := 0;
      fF_SepSum := 0;
      fF_CtrlMony := 0;
      fF_CtrlSum := 0;
      fF_CalMony := 0;
      fF_CalSum := 0;
      fF_CalMony1 := 0;
      fF_CalSum1 := 0;
      fF_CalMony2 := 0;
      fF_CalSum2 := 0;
      fPLU_ConvMony := 0;
      fMIN_ConvMony := 0;
      fPLU_ConvIja := 0;
      fMIN_ConvIja := 0;
      fDEF := 0;
      fDEF_Sum := 0;
      fDEF1 := 0;
      fDEF_Sum1 := 0;

      // 합계 초기화
      Pnl_Days.Caption := '0';
      Pnl_Rpy_Princp.Caption := '0';
      Pnl_BegRate.Caption := '0';
      Pnl_ChgRate.Caption := '0';
      Pnl_SepRate.Caption := '0';
      Pnl_CalMony.Caption := '0';
      Pnl_F_Days.Caption := '0';
      Pnl_F_Princp.Caption := '0';
      Pnl_F_StdRate.Caption := '0';
      Pnl_F_ChgRate.Caption := '0';
      Pnl_F_SepRate.Caption := '0';
      Pnl_F_CtrlMony.Caption := '0';
      Pnl_F_CalMony.Caption := '0';
      Pnl_Sum.Caption := '0';
      Pnl_Rate.Caption := '0';
      Pnl_CalRate.Caption := '0';
      Pnl_BetRate.Caption := '0';
      Pnl_CalSum.Caption := '0';

      // 금회차 초기화
      Pnl_Mony.Caption := '0';
      Pnl_F_Mony.Caption := '0';
      Pnl_Ija.Caption := '0';
      Pnl_F_Ija.Caption := '0';
      Pnl_Total.Caption := '0';
      Pnl_FTotal.Caption := '0';
      Pnl_ConvMony.Caption := '0';
      Pnl_ConvIja.Caption := '0';
      Pnl_PluMony.Caption := '0';
      Pnl_MinMony.Caption := '0';
      Pnl_PluTotal.Caption := '0';
      Pnl_MinTotal.Caption := '0';
      Pnl_SubMony.Caption := '0';
      Pnl_SubIja.Caption := '0';
      Pnl_SubTotal.Caption := '0';
      pnl_F_PluTotal.Caption := '0';
      pnl_F_MinTotal.Caption := '0';
      Pnl_TotMony.Caption := '0';
      pnl_TotIja.Caption := '0';
      pnl_TotTotal.Caption := '0';
      Pnl_WIja.Caption := '0';
      Pnl_FIja.Caption := '0';
      Pnl_FIjaMony.Caption := '0';
      pnl_F_PluMony.Caption := '0';
      pnl_F_MinMony.Caption := '0';
      pnl_WonFir.Caption := '0';
      pnl_FWonFir.Caption := '0';
      lbl_Date.Caption := '';

      // 원화금리정산금액 합계
      Pnl_Total1.Caption := FormatFloat('###,##0', ROUND(fCalSum));
      // 외화금리정산금액 합계
      Pnl_Total2.Caption := FormatFloat('###,##0', ROUND(fF_CalSum));
      // 외화이자정산금액합계
      Pnl_Total3.Caption := FormatFloat('###,##0', ROUND(fF_CalSum2));

      CDSetCnt.Close;
      if Cbo_LedgerNo.Text = '' then
      begin
         MessageDlg('계약번호를 선택 입력하십시오.', mtInformation, [mbOK], 0);
         Cbo_LedgerNo.SetFocus;
         Exit;
      end;

      if not CDMgtNo.Locate('LEDGER_NO', cbo_LedgerNo.Text, [loCaseInsensitive]) then
      begin
         MessageDlg('입력하신 계약번호는 등록되어 있지 않은 계약번호입니다.', mtInformation, [mbOK], 0);
         Cbo_LedgerNo.SetFocus;
         Exit;
      end;

      wMgtNo := CDMgtNo.FieldByName('LEASE_MGTNO').AsString;
      wDate := FormatDateTime('YYYYMMDD', DTP_FisDte.Date);

      // 금회, 전회차조회
      with CDSetCnt do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT ISNULL(a.RPY_CNT, 1)            NOW_RPY_CNT,                                       '
            + '        ABS(DATEDIFF(day, CONVERT(DATE, b.PY_DTE), CONVERT(DATE, a.PY_DTE))-1) DAYS,       '
            + '        ISNULL(a.PRINCP, 0)             NOW_PRINCP,                                        '
            + '        ISNULL(a.F_PRINCP, 0)           NOW_F_PRINCP,                                      '
            + '        ISNULL(a.IJA,0)                 NOW_IJA,                                           '
            + '        ISNULL(a.F_IJA,0)               NOW_F_IJA,                                         '
            + '        ISNULL(a.RPY_PRINCP,0)          NOW_RPY_PRINCP,                                    '
            + '        ISNULL(a.RPY_F_PRINCP,0)        NOW_RPY_F_PRINCP,                                  '
            + '        ISNULL(a.RPY_IJA,0)             NOW_RPY_IJA,                                       '
            + '        ISNULL(a.RPY_F_IJA,0)           NOW_RPY_F_IJA,                                     '
            + '        ISNULL(b.RPY_CNT, 1)            BEF_RPY_CNT,                                       '
            + '        ISNULL(b.PY_DTE, ''19960725'')  ST_DTE,                                            '
            + '        CONVERT(VARCHAR(8), DATEADD(DD, -1, CONVERT(DATE, a.PY_DTE)), 112)     ED_DTE,     '
            + '        ISNULL(b.PRINCP, 0)             BEF_PRINCP,                                        '
            + '        ISNULL(b.F_PRINCP, 0)           BEF_F_PRINCP,                                      '
            + '        ISNULL(b.IJA,0)                 BEF_IJA,                                           '
            + '        ISNULL(b.F_IJA,0)               BEF_F_IJA,                                         '
            + '        ISNULL(b.RPY_PRINCP,0)          BEF_RPY_PRINCP,                                    '
            + '        ISNULL(b.RPY_F_PRINCP,0)        BEF_RPY_F_PRINCP,                                  '
            + '        ISNULL(b.RPY_IJA,0)             BEF_RPY_IJA,                                       '
            + '        ISNULL(b.RPY_F_IJA,0)           BEF_RPY_F_IJA,                                     '
            + '        ISNULL(c.IJA_RAT,0)             IJA_RAT                                            '
            + '   from                                                                                    '
            + '        (                                                                                  '
            + '          select distinct                                                                  '
            + '                 LEASE_MGTNO,                                                              '
            + '                 RPY_CNT,                                                                  '
            + '                 PY_DTE,                                                                   '
            + '                 ISNULL(PRINCP, 0)      PRINCP,                                            '
            + '                 ISNULL(F_PRINCP, 0)    F_PRINCP,                                          '
            + '                 ISNULL(IJA,0)          IJA,                                               '
            + '                 ISNULL(F_IJA,0)        F_IJA,                                             '
            + '                 ISNULL(RPY_PRINCP,0)   RPY_PRINCP,                                        '
            + '                 ISNULL(RPY_F_PRINCP,0) RPY_F_PRINCP,                                      '
            + '                 ISNULL(RPY_IJA,0)      RPY_IJA,                                           '
            + '                 ISNULL(RPY_F_IJA,0)    RPY_F_IJA                                          '
            + '            from GCLERPLT                                                                  '
            + '           where ABS(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT(DATE, ''' + wDate + '''))) = '
            + '               ( SELECT distinct MIN(ABS(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT(DATE, ''' + wDate + ''')))) '
            + '                   from GCLERPLT                                                           '
            + '                  WHERE RPY_CNT > 0 )                                                      '
            + '             and LEASE_MGTNO = ''' + wMgtNo + '''                                              '
            + '        ) a,                                                                               '
            + '        (                                                                                  '
            + '          select distinct                                                                  '
            + '                 LEASE_MGTNO,                                                              '
            + '                 RPY_CNT,                                                                  '
            + '                 PY_DTE,                                                                   '
            + '                 ISNULL(PRINCP, 0)          PRINCP,                                        '
            + '                 ISNULL(F_PRINCP, 0)        F_PRINCP,                                      '
            + '                 ISNULL(IJA,0)              IJA,                                           '
            + '                 ISNULL(F_IJA,0)            F_IJA,                                         '
            + '                 ISNULL(RPY_PRINCP,0)       RPY_PRINCP,                                    '
            + '                 ISNULL(RPY_F_PRINCP,0)     RPY_F_PRINCP,                                  '
            + '                 ISNULL(RPY_IJA,0)          RPY_IJA,                                       '
            + '                 ISNULL(RPY_F_IJA,0)        RPY_F_IJA                                      '
            + '            from GCLERPLT                                                                  '
            + '           where RPY_CNT = ( select distinct RPY_CNT - 1                                   '
            + '                               from GCLERPLT                                               '
            + '                              where ABS(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT(DATE, ''' + wDate + '''))) =              '
            + '                            ( SELECT distinct MIN(ABS(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT(DATE, ''' + wDate + ''')))) '
            + '                                from GCLERPLT )                                            '
            + '                                and LEASE_MGTNO = ''' + wMgtNo + '''                           '
            + '                       )                                                                   '
            + '             and LEASE_MGTNO = ''' + wMgtNo + '''                                              '
            + '        ) b,                                                                               '
            + '        (                                                                                  '
            + '          select LEASE_MGTNO,                                                              '
            + '                 ISNULL(IJA_RAT, 0)  IJA_RAT                                               '
            + '            from GCINTIJA                                                                  '
            + '           where LEASE_MGTNO = ''' + wMgtNo + '''                                              '
            + '             and UPDT_DTE    = (select MAX(UPDT_DTE) from GCINTIJA)                        '
            + '        ) c                                                                                '
            + '   where a.LEASE_MGTNO *= b.LEASE_MGTNO                                                    '
            + '     and a.LEASE_MGTNO *= c.LEASE_MGTNO                                                    ';
         Open;

         // 금회차 정보 체크
         if RecordCount = 0 then
         begin
            MessageDlg('리스관리번호 ' + '[' + CDMgtNo.FieldByName('LEASE_MGTNO').AsString + '] 는 ' +
               IntToStr(FieldByName('NOW_RPY_CNT').AsInteger) + '회차에 해당하는' + Chr(13) +
               '상환계획자료가 존재하지 않습니다.' + Chr(13) +
               '원무과로 문의바랍니다.', mtInformation, [mbOK], 0);
            BitBtnNew.Enabled := False;
            BitBtnAllDel.Enabled := False;
            BitBtnDel.Enabled := False;
            BitBtnSav.Enabled := False;
            Exit;
         end;

         // 납입시작일,납입만료일을 체크한다. 전회차에 대해서만,,,
         SettingPayDate(FieldByName('BEF_RPY_CNT').AsInteger);

         // 선급리스이자를 구한다. (납입기간이 해에 걸쳐져 있는 경우에만 계산한다.) 99.12.16
         if Copy(fS_DTE, 1, 4) <> Copy(fE_DTE, 1, 4) then
         begin
            // 원화
            wDiff := ROUND(StrToDate2(fE_DTE) - StrToDate2(fS_DTE));
            wDiff1 := ROUND(StrToDate2(fE_DTE) - StrToDate2(Copy(fE_DTE, 1, 4) + '0101'));
            pnl_WonFir.Caption := FormatFloat('###,##0', ROUND(FieldByName('NOW_IJA').AsFloat * (wDiff1 / wDiff)));
            pnl_fWonFir.Caption := FormatFloat('###,##0', ROUND(FieldByName('NOW_F_IJA').AsFloat * (wDiff1 / wDiff)));
         end;

         // 원화원금
         Pnl_Mony.Caption := FormatFloat('###,##0', ROUND(FieldByName('NOW_PRINCP').AsFloat));
         // 외화원금
         Pnl_F_Mony.Caption := FormatFloat('###,##0', ROUND(FieldByName('NOW_F_PRINCP').AsFloat));
         // 원화이자
         Pnl_Ija.Caption := FormatFloat('###,##0.00', FieldByName('NOW_IJA').AsFloat);
         // 외화이자
         Pnl_F_Ija.Caption := FormatFloat('###,##0.00', FieldByName('NOW_F_IJA').AsFloat);
         // 원화합계
         Pnl_Total.Caption := FormatFloat('###,##0.00', FieldByName('CaNOW_SUM').AsFloat +
            StrToFloat(DeleteComma(pnl_WonFir.Caption)));
         // 외화합계
         Pnl_FTotal.Caption := FormatFloat('###,##0.00', FieldByName('CaNOW_F_SUM').AsFloat +
            StrToFloat(DeleteComma(pnl_fWonFir.Caption)));
      end;

      // 전회차적용환율조회
      with CDSetRate do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select DISTINCT APL_RATE                       '
            + '   from GCLEADEM                                '
            + '  where CONTACT_NO = ''' + Cbo_LedgerNo.Text + ''''
            + '    and RPY_CNT    = ' + IntToStr(CDSetCnt.FieldByName('BEF_RPY_CNT').AsInteger);
         Open;
      end;

      // 리스상환내역조회
      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select b.REGDTE              REGDTE,              '
            + '        b.SLP_ACT_CD          SLP_ACT_CD,          '
            + '        ISNULL(b.SEQNO,''000'')  SEQNO,            '
            + '        b.HOSPI               HOSPI,               '
            + '        a.CONTACT_NO          CONTACT_NO,          '
            + '        a.RPY_CNT             RPY_CNT,             '
            + '        a.FIS_DTE             FIS_DTE,             '
            + '        a.SEQ                 SEQ,                 '
            + '        a.SLP_NO              SLP_NO,              '
            + '        ISNULL(a.BNK_CD,'''') BNK_CD,              '
            + '        a.COST_UNT            COST_UNT,            '
            + '        a.ACC_RATE            ACC_RATE,            '
            + '        a.APL_RATE            APL_RATE,            '
            + '        a.IJA_SDTE            IJA_SDTE,            '
            + '        a.IJA_EDTE            IJA_EDTE,            '
            + '        a.IJA_BEGRATE         IJA_BEGRATE,         '
            + '        a.IJA_CHGRATE         IJA_CHGRATE,         '
            + '        a.IJA_SEPRATE         IJA_SEPRATE,         '
            + '        a.IJA_CALMONY         IJA_CALMONY,         '
            + '        a.REMK1               REMK1,               '
            + '        a.F_IJA_SDTE          F_IJA_SDTE,          '
            + '        a.F_IJA_EDTE          F_IJA_EDTE,          '
            + '        a.F_IJA_STDRATE       F_IJA_STDRATE,       '
            + '        a.F_IJA_CHGRATE       F_IJA_CHGRATE,       '
            + '        a.F_IJA_SEPRATE       F_IJA_SEPRATE,       '
            + '        a.F_IJA_CTRLMON       F_IJA_CTRLMON,       '
            + '        a.F_IJA_CALMONY       F_IJA_CALMONY,       '
            + '        a.F_PAYDTE1           F_PAYDTE1,           '
            + '        a.F_CALRATE1          F_CALRATE1,          '
            + '        a.F_CALMONY1          F_CALMONY1,          '
            + '        a.REMK2               REMK2,               '
            + '        a.F_PAYDTE2           F_PAYDTE2,           '
            + '        a.F_CALRATE2          F_CALRATE2,          '
            + '        a.F_CALMONY2          F_CALMONY2,          '
            + '        a.REMK3               REMK3,               '
            + '        a.REG_USR             REG_USR,             '
            + '        '' ''                 FLAG,                '
            // 미지급이자대체 항목추가 (2005-01-14)
         + '        a.NOPAY_IJA           NOPAY_IJA ,          '
            + '        a.F_PAYRATE1          F_PAYRATE1,          '
            + '        a.F_PAYRATE2          F_PAYRATE2           '
            + '   from GCLEADEM a, GCPSLPFT b                     '
            + '  where a.CONTACT_NO = ''' + Cbo_LedgerNo.Text + '''   '
            + '    and a.RPY_CNT    = ' + IntToStr(CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger)
            + '    and ISNULL(a.COST_UNT,'''') = ''' + Edt_CostUntCD.Text + '''    '
            + '    and a.FIS_DTE    = ''' + DateToStr2(DTP_FisDte.Date) + '''  '
            + '    and a.SLP_NO     = b.REGDTE + ''2'' + b.SEQNO  '
            + '    and a.FIS_DTE    = b.FIS_DTE                   '
            + '    and b.SLP_CD     = ''2''                       '
            + '    and b.ROWNO      = 1                           '
            + '  order by b.FIS_DTE, b.SEQNO, b.ROWNO, a.SEQ      ';
         Open;

         // 계약번호와 금융기관, 회차를 조회한다.
         Pnl_ContactNo.Caption := Cbo_LedgerNo.Text;
         Pnl_BNKCD.Caption := CDMgtNo.FieldByName('LuBNK_CD').AsString;
         Pnl_Cnt.Caption := IntToStr(CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger);

         // FLAG SETTING
         if RecordCount = 0 then
         begin
            fFLAG := 'I';
            fFIS_DTE := '';
            fREGDTE := '';
            fSEQNO := '';
            fACCRATE := 0;
            fAPLRATE := 0;
            BitBtnNewClick(Sender);
         end
         else
         begin
            fFLAG := 'U';
            fFIS_DTE := FieldByName('FIS_DTE').AsString;
            fREGDTE := FieldByName('REGDTE').AsString;
            fSEQNO := FieldByName('SEQNO').AsString;
            fACCRATE := FieldByName('ACC_RATE').AsFloat;
            fAPLRATE := FieldByName('APL_RATE').AsFloat;
         end;
      end;

      // 합계금액 조회
      GetSumMony;
      // 금회차내역 조회
      DisplaySumMony;

      // 부서결재이상이고 합의취소나 회계반려가 아닌경우는 수정불가
      if (CDSet1.FieldByName('SLP_ACT_CD').AsString > '2') and (CDSet1.FieldByName('SLP_ACT_CD').AsString <> '4') and
         (CDSet1.FieldByName('SLP_ACT_CD').AsString <> '6') then
      begin
         MessageDlg('이미 ' + CDSet1.FieldByName('LuSLP_ACT_CD').AsString + ' 되었습니다.', mtInformation, [mbOK], 0);
         BitBtnNew.Enabled := False;
         BitBtnAllDel.Enabled := False;
         BitBtnDel.Enabled := False;
         BitBtnSav.Enabled := False;
      end
      else
      begin
         BitBtnNew.Enabled := True;
         BitBtnAllDel.Enabled := True;
         BitBtnDel.Enabled := True;
         BitBtnSav.Enabled := True;
      end;

   finally
      HideWait;
      // 결산환율입력.
      DBEdit16.SelectAll;
      DBEdit16.SetFocus;
   end;
end;

// Enter Key Press

procedure TGC8500S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      // 외화이자 비고
      if TDBEdit(Sender) = DBEdit15 then
      begin
         if CDSet1.Eof then
         begin
            CDSet1.Append;
            DBGrid1.SelectedIndex := 2;
            DBGrid1.SetFocus;
         end
         else
            BitBtnSav.SetFocus;
         DisplaySumMony;
      end
         // 결산환율
      else
         if TDBEdit(Sender) = DBEdit16 then
      begin
         DisplaySumMony;
         DBEdit17.SetFocus;
      end
         // 적용환율
      else
         if TDBEdit(Sender) = DBEdit17 then
      begin
         DisplaySumMony;
         DBEdit18.SetFocus;
      end
         // 미지급이자대체
      else
         if TDBEdit(Sender) = DBEdit18 then
      begin
         DisplaySumMony;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
      end
      else
         PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

// Enter Key Press

procedure TGC8500S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
      else
      begin
         DBG_FIja.SelectedIndex := 2;
         DBG_FIja.SetFocus;
      end;
   end;
end;

// Enter Key Press

procedure TGC8500S.DBG_FIjaKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBG_FIja.SelectedIndex) < (DBG_FIja.Columns.Count - 1) then
         DBG_FIja.SelectedIndex := DBG_FIja.SelectedIndex + 1
      else
         DBEdit4.SetFocus;
   end;
end;

// 신규레코드 추가

procedure TGC8500S.CDSet1NewRecord(DataSet: TDataSet);
begin
   fDay := 0;
   fPrincp := 0;
   fBegRate := 0;
   fChgRate := 0;
   fSepRate := 0;
   fCalMony := 0;
   fF_Princp := 0;
   fF_Day := 0;
   fF_StdRate := 0;
   fF_ChgRate := 0;
   fF_SepRate := 0;
   fF_CtrlMony := 0;
   fF_CalMony := 0;
   fF_CalMony1 := 0;
   fF_CalMony2 := 0;
   CDSet1.FieldByName('FLAG').AsString := 'I';
   CDSet1.FieldByName('CONTACT_NO').AsString := Cbo_LedgerNo.Text;
   CDSet1.FieldByName('BNK_CD').AsString := CDMgtNo.FieldByName('BNK_CD').AsString;
   CDSet1.FieldByName('RPY_CNT').AsInteger := CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger;
   // 지출예정일자,등록일자,일련번호,결산환율, 적용환율
   CDSet1.FieldByName('FIS_DTE').AsString := fFIS_DTE;
   CDSet1.FieldByName('REGDTE').AsString := fREGDTE;
   CDSet1.FieldByName('SEQNO').AsString := fSEQNO;
   CDSet1.FieldByName('ACC_RATE').AsFloat := fACCRATE;
   CDSet1.FieldByName('APL_RATE').AsFloat := fAPLRATE;
end;

// 미상환원금,이자 계산

procedure TGC8500S.CDSet1CalcFields(DataSet: TDataSet);
var
   wMONY, wIJA: Extended;
begin
   // 아래 그리드의 전회차, 미상환원화, 외화원금, 일수를 계산
   CDSet1.FieldByName('CaRPY_CNT').AsInteger := CDSetCnt.FieldByName('BEF_RPY_CNT').AsInteger;
   CDSet1.FieldByName('CaRPY_PRINCP').AsFloat := CDSetCnt.FieldByName('BEF_RPY_PRINCP').AsFloat;
   CDSet1.FieldByName('CaRPY_F_PRINCP').AsFloat := CDSetCnt.FieldByName('BEF_RPY_F_PRINCP').AsFloat;

   if (CDSet1.FieldByName('IJA_SDTE').AsString <> '') and
      (CDSet1.FieldByName('IJA_EDTE').AsString <> '') then
      CDSet1.FieldByName('CaDAYS').AsInteger := StrToInt(Format('%.f',
         [StrToDate2(CDSet1.FieldByName('IJA_EDTE').AsString) -
         StrToDate2(CDSet1.FieldByName('IJA_SDTE').AsString)]))
   else
      CDSet1.FieldByName('CaDAYS').AsInteger := 0;

   if (CDSet1.FieldByName('F_IJA_SDTE').AsString <> '') and
      (CDSet1.FieldByName('F_IJA_EDTE').AsString <> '') then
      CDSet1.FieldByName('CaF_DAYS').AsInteger := StrToInt(Format('%.f',
         [StrToDate2(CDSet1.FieldByName('F_IJA_EDTE').AsString) -
         StrToDate2(CDSet1.FieldByName('F_IJA_SDTE').AsString)]))
   else
      CDSet1.FieldByName('CaF_DAYS').AsInteger := 0;

   // 원화환산원금 = 금회차외화원금 * 결산환율
   CDSet1.FieldByName('CaCONV_MONY').AsFloat :=
      CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat *
      CDSet1.FieldByName('ACC_RATE').AsFloat;
   // 이자환산원금 = 금회차외화이자 * 결산환율
   CDSet1.FieldByName('CaCONV_IJA').AsFloat :=
      CDSetCnt.FieldByName('NOW_F_IJA').AsFloat *
      CDSet1.FieldByName('ACC_RATE').AsFloat;

   // (외화원금*결산환율) - (외화원금*적용환율)
   wMONY := (CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat * CDSet1.FieldByName('ACC_RATE').AsFloat) -
      (CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat * CDSet1.FieldByName('APL_RATE').AsFloat) * (-1);
   // (외화이자 환율) - (외화이자 환율)
   wIJA := (CDSetCnt.FieldByName('NOW_F_IJA').AsFloat * CDSet1.FieldByName('ACC_RATE').AsFloat) -
      (CDSetCnt.FieldByName('NOW_F_IJA').AsFloat * CDSet1.FieldByName('APL_RATE').AsFloat) * (-1);

   // 환차손, 환차익(원금)
   if wMONY > 0 then
   begin
      CDSet1.FieldByName('CaCONV_PLUS').AsFloat := wMONY;
      CDSet1.FieldByName('CaCONV_MINUS').AsFloat := 0;
   end
   else
   begin
      CDSet1.FieldByName('CaCONV_MINUS').AsFloat := wMONY;
      CDSet1.FieldByName('CaCONV_PLUS').AsFloat := 0;
   end;

   // 환차손, 환차익(이자)
   if wMONY < 0 then
   begin
      CDSet1.FieldByName('CaCONV_MINUS_IJA').AsFloat := wIJA;
      CDSet1.FieldByName('CaCONV_PLUS_IJA').AsFloat := 0;
   end
   else
   begin
      CDSet1.FieldByName('CaCONV_MINUS_IJA').AsFloat := wIJA;
      CDSet1.FieldByName('CaCONV_PLUS_IJA').AsFloat := 0;
   end;

   // 원금소계 = 금회차원화원금 + 금회차외화원금 + 원화환산금액 + 환차손 + 환차익
   CDSet1.FieldByName('CaSUBTOT').AsFloat :=
      CDSetCnt.FieldByName('NOW_PRINCP').AsFloat +
      CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat +
      CDSet1.FieldByName('CaCONV_MONY').AsFloat +
      CDSet1.FieldByName('CaCONV_PLUS').AsFloat +
      (CDSet1.FieldByName('CaCONV_MINUS').AsFloat * (-1));

   // 이자소계 = 금회차원화이자 + 금회차외화이자 + 이자환산금액 + 환차손이자 + 환차익이자
   CDSet1.FieldByName('CaSUBTOT_IJA').AsFloat :=
      CDSetCnt.FieldByName('NOW_IJA').AsFloat +
      CDSetCnt.FieldByName('NOW_F_IJA').AsFloat +
      CDSet1.FieldByName('CaCONV_IJA').AsFloat +
      CDSet1.FieldByName('CaCONV_PLUS_IJA').AsFloat +
      (CDSet1.FieldByName('CaCONV_MINUS_IJA').AsFloat * (-1));

   // 외화원금 환차익/환차손
   if CDSet1.FieldByName('F_CALMONY1').AsFloat > 0 then
   begin
      CDSet1.FieldByName('CaCONV_PL_F_MONY').AsFloat := CDSet1.FieldByName('F_CALMONY1').AsFloat;
      CDSet1.FieldByName('CaCONV_MI_F_MONY').AsFloat := 0;
   end
   else
   begin
      CDSet1.FieldByName('CaCONV_MI_F_MONY').AsFloat := CDSet1.FieldByName('F_CALMONY1').AsFloat * (-1);
      CDSet1.FieldByName('CaCONV_PL_F_MONY').AsFloat := 0;
   end;

   // 외화이자 환차익/환차손
   if CDSet1.FieldByName('F_CALMONY2').AsFloat > 0 then
   begin
      CDSet1.FieldByName('CaCONV_PL_F_IJA').AsFloat := CDSet1.FieldByName('F_CALMONY2').AsFloat;
      CDSet1.FieldByName('CaCONV_MI_F_IJA').AsFloat := 0;
   end
   else
   begin
      CDSet1.FieldByName('CaCONV_MI_F_IJA').AsFloat := CDSet1.FieldByName('F_CALMONY2').AsFloat * (-1);
      CDSet1.FieldByName('CaCONV_PL_F_IJA').AsFloat := 0;
   end;

   // 외화원금+이자  환차익합계
   CDSet1.FieldByName('CaCONV_PLUS_F_SUM').AsFloat :=
      CDSet1.FieldByName('CaCONV_PL_F_MONY').AsFloat +
      CDSet1.FieldByName('CaCONV_PL_F_IJA').AsFloat;
   // 외화원금+이자  환차손합계
   CDSet1.FieldByName('CaCONV_MINUS_F_SUM').AsFloat :=
      CDSet1.FieldByName('CaCONV_MI_F_MONY').AsFloat +
      CDSet1.FieldByName('CaCONV_MI_F_IJA').AsFloat;

   // 원금,이자,합계의 총합계
   CDSet1.FieldBYName('CaSUM_MONY').AsFloat :=
      CDSet1.FieldByName('CaSUBTOT').AsFloat +
      CDSet1.FieldByName('CaCONV_PL_F_MONY').AsFloat +
      (CDSet1.FieldByName('CaCONV_MI_F_MONY').AsFloat * (-1));
   CDSet1.FieldBYName('CaSUM_IJA').AsFloat :=
      CDSet1.FieldByName('CaSUBTOT_IJA').AsFloat +
      CDSet1.FieldByName('IJA_CALMONY').AsFloat +
      CDSet1.FieldByName('F_IJA_CALMONY').AsFloat +
      CDSet1.FieldByName('F_CALMONY2').AsFloat +
      CDSet1.FieldByName('CaCONV_PL_F_IJA').AsFloat +
      (CDSet1.FieldByName('CaCONV_MI_F_IJA').AsFloat * (-1));
   CDSet1.FieldBYName('CaSUM_TOTAL').AsFloat :=
      CDSet1.FieldByName('CaSUM_MONY').AsFloat +
      CDSet1.FieldByName('CaSUM_IJA').AsFloat;

   // 환율차(원금)
   CDSet1.FieldByName('CaDEF_RATE').AsFloat :=
      CDSet1.FieldByName('CaAPL_RATE').AsFloat -
      CDSet1.FieldByName('F_CALRATE1').AsFloat;

   // 환율차(이자)
   CDSet1.FieldByName('CaDEF_RATE1').AsFloat :=
      CDSet1.FieldByName('CaAPL_RATE').AsFloat -
      CDSet1.FieldByName('F_CALRATE2').AsFloat;

   // Panel의 합계자료를 Display한다.
   GetSumMony;
   DisplaySumMony;
end;

// 금회차금액계산

procedure TGC8500S.CDSetCntCalcFields(DataSet: TDataSet);
begin
   // 원화원금 + 원화이자  = 원화합계
   CDSetCnt.FieldByName('CaNOW_SUM').AsFloat :=
      CDSetCnt.FieldByName('NOW_PRINCP').AsFloat +
      CDSetCnt.FieldByName('NOW_IJA').AsFloat;
   // 외화원금 + 외화이자  = 외화합계
   CDSetCnt.FieldByName('CaNOW_F_SUM').AsFloat :=
      CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat +
      CDSetCnt.FieldByName('NOW_F_IJA').AsFloat;
end;

// 저장

procedure TGC8500S.BitBtnSavClick(Sender: TObject);
var
   i, j: Integer;
   Rows: Integer;
   ACCT_CD: Variant;
   C_MONY: Variant;
   D_MONY: Variant;
   TEXT: Variant;
   FLAG: string;
   CONTACT_NO: string;
   RPY_CNT: Integer;
   HOSPI: string;
   REGDTE: string;
   SEQNO: string;
   FIS_DTE: string;
   COST_UNT: string;
   DEPT_CD: string;
   BIL_CD: string;
   VENDOR: string;
   BNK_CD: string;
   ACCNO: string;
   MGTNO: string;
   REG_USR: string;
   wSLPNO: string;
   wCount: Integer;

   ldMoney: double;
begin
   if (not CDSet1.Active) then
      exit;

   // 차대변금액 체크
   if StrToFloat(DeleteComma(pnl_Result.Caption)) < 0 then
   begin
      MessageDlgTimer('대변금액이 차변금액보다 큽니다.');
      Exit;
   end;

   try
      ShowWait(112);
      Application.ProcessMessages;

      ds1.OnDataChange := nil;
      if (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Post;

      // 총 처리건수
      if Sender = BitBtnAllDel then
         Rows := 1
      else
         Rows := 8;

      // 메모리를 할당한다.
      ACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      C_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      D_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT := VarArrayCreate([0, Rows - 1], VarOleStr);

      // 전표의 적요를 세팅한다. (2005-01-18)
      TEXT[0] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-원화상환';
      TEXT[1] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-외화상환';
      TEXT[3] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-이자비용';
      TEXT[4] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-미지급이자 대체';
      TEXT[7] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-리스료 납부';

      // 외환차손(금융리스)
      if pnl_PluMony.Caption <> '0' then
      begin
         ACCT_CD[2] := '61182';
         TEXT[2] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-당기상환시 환차익';
      end
      else
      begin
         ACCT_CD[2] := '71182';
         TEXT[2] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-당기상환시 환차손';
      end;

      // 외환차손(금융리스)
      if pnl_F_PluMony.Caption <> '0' then
      begin
         ACCT_CD[5] := '61182';
         TEXT[5] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환원금 환차익';
      end
      else
      begin
         ACCT_CD[5] := '71182';
         TEXT[5] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환원금 환차손';
      end;

      // 외환차손(금융리스)
      if pnl_FIjaMony.Caption <> '0' then
      begin
         ACCT_CD[6] := '61182';
         TEXT[6] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환이자 환차익';
      end
      else
      begin
         ACCT_CD[6] := '71182';
         TEXT[6] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환이자 환차손';
      end;

      // 씨티리스(AC)
      if CDMgtNo.FieldByName('BNK_CD').AsString = 'AC' then
      begin
         ACCT_CD[0] := '21831';                   // 리스부채(씨티리스)
         ACCT_CD[1] := '21831';                   // 리스부채(씨티리스)
         ACCT_CD[3] := '21610';                   // 미지급이자
         ACCT_CD[4] := '711331';                  // 금융리스이자(씨티리스)
         ACCT_CD[7] := '11113';                   // 보통예금
      end
         // 신한캐피탈(AD)
      else
         if CDMgtNo.FieldByName('BNK_CD').AsString = 'AD' then
      begin
         ACCT_CD[0] := '21832';                   // 리스부채(신한캐피탈)
         ACCT_CD[1] := '21832';                   // 리스부채(신한캐피탈)
         ACCT_CD[3] := '21610';                   // 미지급이자
         ACCT_CD[4] := '711332';                  // 금융리스이자(신한캐피탈)
         ACCT_CD[7] := '11113';                   // 보통예금
      end;

      // 입력이나 수정인 경우에만 계정코드와 금액을 배열로 넘긴다.
      if Sender <> BitBtnAllDel then
      begin
         // 원화원금
         D_MONY[0] := DeleteComma(pnl_Mony.Caption);
         C_MONY[0] := '0';

         // 원화환산원금(외화금액)
         D_MONY[1] := DeleteComma(pnl_ConvMony.Caption);
         C_MONY[1] := '0';

         // 환차익,환차손 원금
         if pnl_PluMony.Caption <> '0' then
         begin
            D_MONY[2] := '0';
            C_MONY[2] := DeleteComma(pnl_PluMony.Caption);
         end
         else
         begin
            D_MONY[2] := DeleteComma(pnl_MinMony.Caption);
            C_MONY[2] := '0';
         end;

         // 미지급이자대체
         D_MONY[3] := FloatToStr(CDSet1.FieldByName('NOPAY_IJA').AsFloat);
         C_MONY[3] := '0';

         // 미지급이자대체 (이자소계-미지급이자)-차변에 금액넣음
         D_MONY[4] := FloatToStr(ROUND(StrToFloat(DeleteComma(pnl_SubIja.Caption)) - CDSet1.FieldByName('NOPAY_IJA').AsFloat));
         C_MONY[4] := '0';

         // 전회차상환원금 환차손익
         if pnl_F_PluMony.Caption <> '0' then
         begin
            D_MONY[5] := '0';
            C_MONY[5] := DeleteComma(pnl_F_PluMony.Caption);
         end
         else
         begin
            D_MONY[5] := DeleteComma(pnl_F_MinMony.Caption);
            C_MONY[5] := '0';
         end;

         // 전회차상환이자 환차손익
         if pnl_FIjaMony.Caption > '0' then
         begin
            D_MONY[6] := '0';
            C_MONY[6] := DeleteComma(pnl_FIjaMony.Caption);
         end
         else
         begin
            D_MONY[6] := DeleteComma(pnl_FIjaMony.Caption);
            C_MONY[6] := '0';
         end;

         // 보통예금
         D_MONY[7] := '0';
         C_MONY[7] := FloatToStr(StrToFloat(DeleteComma(pnl_DSum.Caption)) - StrToFloat(DeleteComma(pnl_CSum.Caption)));
         wCount := 8;
      end
         // 삭제인 경우에는 계정코드와 금액은 필요없다.
      else
      begin
         ACCT_CD[0] := '';
         D_MONY[0] := '0';
         C_MONY[0] := '0';
         wCount := 1;
      end;

      FLAG := fFLAG;
      CONTACT_NO := Cbo_LedgerNo.Text;
      RPY_CNT := CDSet1.FieldByName('RPY_CNT').AsInteger;
      HOSPI := CDSet1.FieldByName('HOSPI').AsString;
      REGDTE := CDSet1.FieldByName('REGDTE').AsString;
      SEQNO := CDSet1.FieldByName('SEQNO').AsString;
      FIS_DTE := CDSet1.FieldByName('FIS_DTE').AsString;
      COST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
      DEPT_CD := s_DEPT_CD;
      BIL_CD := '3';
      VENDOR := CDMgtNo.FieldByName('LuBNK_CD').AsString; // 거래처를 금융기관명칭으로 수정한다. (2005-01-18)
      BNK_CD := CDMgtNo.FieldByName('BNK_CD').AsString;
      ACCNO := CDMgtNo.FieldByName('ACCNO').AsString;
      MGTNO := CDMgtNo.FieldByName('MGTNO').AsString;
      REG_USR := gUserId;

      // 자본예산 통제
      for i := 0 to 7 do
      begin
         ldMoney := StrToFloat(VarToStr(D_MONY[i])) + StrToFloat(VarToStr(C_MONY[i]));
         GCCmnDMS.CheckingBudRange(VarToStr(COST_UNT), VarToStr(ACCT_CD[i]), '4', ldMoney);
{
         if not GCCmnDMS.CheckingBudRange(VarToStr(COST_UNT), VarToStr(ACCT_CD[i]), '4', ldMoney) then
            Exit;
}
      end;

      (* gca_p_50.pas *)
      rv := gca_p_demGCPSLPFT(wSLPNO,
         FLAG,
         CONTACT_NO,
         RPY_CNT,
         HOSPI,
         REGDTE,
         SEQNO,
         FIS_DTE,
         COST_UNT,
         ACCT_CD,
         C_MONY,
         D_MONY,
         DEPT_CD,
         TEXT,
         BIL_CD,
         VENDOR,
         BNK_CD,
         ACCNO,
         MGTNO,
         REG_USR,
         wCount
         );

      // TP Server 작업이 성공적으로 수행된 경우
      if (rv > 0) then
      begin
         // 삭제이면 전표번호를 수정할 필요가 없다.
         if Sender <> BitBtnAllDel then
         begin
            try
               // 리스상환내역 저장
               with CDSet1 do
               begin
                  DisableControls;
                  First;
                  while not eof do
                  begin
                     Edit;
                     FieldByName('SLP_NO').AsString := wSLPNO;
                     Post;
                     Next;
                  end;
               end;

               // 입력과 수정
               if not SaveGCLEADEM then
                  Exit;

            finally
               CDSet1.EnableControls;
            end;
         end;

         BItBtnSelClick(Sender);
         MessageDlgTimer('리스상환 전표처리가 완료되었습니다.');
      end;

   finally
      //메모리를 해제한다.
      Dtp_FisDte.Tag := 0;
      VarClear(ACCT_CD);
      VarClear(C_MONY);
      VarClear(D_MONY);
      VarClear(TEXT);
      ds1.OnDataChange := ds1DataChange;
      HideWait;
   end;
end;

// KeyValue Insert (계약번호;지출예정일;회차)

procedure TGC8500S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if Trim(Edt_CostUntCD.Text) = '' then
   begin
      MessageDlg('신청부서를 입력하십시오.', mtInformation, [mbOK], 0);
      Edt_CostUntCD.SetFocus;
      Abort;
   end;

   // 의과(본원)
   CDSet1.FieldByName('HOSPI').AsString := '1';
   CDSet1.FieldByName('CONTACT_NO').AsString := Cbo_LedgerNo.Text;
   CDSet1.FieldByName('FIS_DTE').AsString := DateToStr2(Dtp_FisDte.Date);
   CDSet1.FieldByName('RPY_CNT').AsInteger := CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger;
   CDSet1.FieldByName('COST_UNT').AsString := Edt_CostUntCD.Text;
   CDSet1.FieldByName('REG_USR').AsString := gUserId;

   // 결산환율과 적용환율은 동일하다.
   if (CDSet1.RecNo = 1) or (CDSet1.RecNo = -1) then
   begin
      fACCRATE := CDSet1.FieldByName('ACC_RATE').AsFloat;
      fAPLRATE := CDSet1.FieldByName('APL_RATE').AsFloat;
   end;

   // 1회차인경우엔 전회차 자료는 입력안해도 된다. (2004-07-28)
   if CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger <= 1 then
      Exit;

   if (CDSet1.FieldByName('IJA_SDTE').AsString < fS_DTE) or
      (CDSet1.FieldByName('IJA_SDTE').AsString > fE_DTE) then
   begin
      MessageDlg('납입시작일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('IJA_EDTE').AsString < fS_DTE) or
      (CDSet1.FieldByName('IJA_EDTE').AsString > fE_DTE) then
   begin
      MessageDlg('납입만료일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 3;
      DBGrid1.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('F_IJA_SDTE').AsString < fS_DTE) or
      (CDSet1.FieldByName('F_IJA_SDTE').AsString > fE_DTE) then
   begin
      MessageDlg('납입시작일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBG_FIja.SelectedIndex := 2;
      DBG_FIja.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('F_IJA_EDTE').AsString < fS_DTE) or
      (CDSet1.FieldByName('F_IJA_EDTE').AsString > fE_DTE) then
   begin
      MessageDlg('납입만료일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBG_FIja.SelectedIndex := 3;
      DBG_FIja.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('F_PAYDTE1').AsString < fS_DTE) or
      (CDSet1.FieldByName('F_PAYDTE1').AsString > fE_DTE) then
   begin
      MessageDlg('납입일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBEdit4.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('F_PAYDTE2').AsString < fS_DTE) or
      (CDSet1.FieldByName('F_PAYDTE2').AsString > fE_DTE) then
   begin
      MessageDlg('납입일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBEdit5.SetFocus;
      Abort;
   end;
end;

// 금액의 합계계산

procedure TGC8500S.ds1DataChange(Sender: TObject; Field: TField);
begin
   if Field = nil then
      Exit;

   fDay := CDSet1.FieldByName('CaDays').AsInteger;
   fPrincp := CDSet1.FieldByName('CaRPY_PRINCP').AsFloat;
   fF_Princp := CDSet1.FieldByName('CaRPY_F_PRINCP').AsFloat;
   fF_Day := CDSet1.FieldByName('CaF_Days').AsInteger;
   fDEF := CDSet1.FieldByName('CaDEF_RATE').AsFloat;
   fDEF1 := CDSet1.FieldByName('CaDEF_RATE1').AsFloat;

   if (Field = CDSet1IJA_BEGRATE) then
      fBegRate := CDSet1.FieldByName('IJA_BEGRATE').AsFloat;
   if (Field = CDSet1IJA_CHGRATE) then
      fChgRate := CDSet1.FieldByName('IJA_CHGRATE').AsFloat;
   if (Field = CDSet1IJA_SEPRATE) then
      fSepRate := CDSet1.FieldByName('IJA_SEPRATE').AsFloat;
   if (Field = CDSet1IJA_CALMONY) then
      fCalMony := CDSet1.FieldByName('IJA_CALMONY').AsFloat;
   if (Field = CDSet1F_IJA_STDRATE) then
      fF_StdRate := CDSet1.FieldByName('F_IJA_STDRATE').AsFloat;
   if (Field = CDSet1F_IJA_CHGRATE) then
      fF_ChgRate := CDSet1.FieldByName('F_IJA_CHGRATE').AsFloat;
   if (Field = CDSet1F_IJA_SEPRATE) then
      fF_SepRate := CDSet1.FieldByName('F_IJA_SEPRATE').AsFloat;
   if (Field = CDSet1F_IJA_CTRLMON) then
      fF_CtrlMony := CDSet1.FieldByName('F_IJA_CTRLMON').AsFloat;
   if (Field = CDSet1F_IJA_CALMONY) then
      fF_CalMony := CDSet1.FieldByName('F_IJA_CALMONY').AsFloat;
   if (Field = CDSet1F_CALMONY1) then
      fF_CalMony1 := CDSet1.FieldByName('F_CALMONY1').AsFloat;
   if (Field = CDSet1F_CALMONY2) then
      fF_CalMony2 := CDSet1.FieldByName('F_CALMONY2').AsFloat;
end;

// 납입시작일자와 납입만료일자를 구한다.

procedure TGC8500S.SettingPayDate(sRpyCnt: Integer);
var
   wADOQuery: TADOQuery;
begin
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GCCmnDMS.ADOConnection1;

   // 전회차상환일자+1 ~ 당회차상환일자까지...(2005-01-11)
   with wADOQuery do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' SELECT ISNULL(a.PY_DTE, b.PY_DTE) SDTE, b.PY_DTE EDTE FROM '
         + ' (  SELECT LEASE_MGTNO, CONVERT(VARCHAR(8), DATEADD(DD, 1, CONVERT(DATE, PY_DTE)), 112) PY_DTE '
         + '      FROM GCLERPLT '
         + '     WHERE LEASE_MGTNO = ''' + CDMgtNo.FieldByName('LEASE_MGTNO').AsString + ''' '
         + '       AND RPY_CNT = ' + IntToStr(sRpyCnt - 1)
         + ' ) a, '
         + ' (  SELECT LEASE_MGTNO, PY_DTE from GCLERPLT '
         + '     WHERE LEASE_MGTNO = ''' + CDMgtNo.FieldByName('LEASE_MGTNO').AsString + ''' '
         + '       AND RPY_CNT = ' + IntToStr(sRpyCnt)
         + ' ) b '
         + ' WHERE a.LEASE_MGTNO =* b.LEASE_MGTNO ';
      Open;
      fS_DTE := FieldByName('SDTE').AsString;
      fE_DTE := FieldByName('EDTE').AsString;
      lbl_Date.Caption := '전회차 납입기간:' + fS_DTE + '~' + fE_DTE;
      Close;
   end;
end;

// 입력된 계약번호를 가져온다.

procedure TGC8500S.LoadLedgerNo;
begin
   try
      Screen.Cursor := crHourGlass;

      with CDMgtNo do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select a.LEASE_MGTNO			     LEASE_MGTNO,                               '
            + '    	   a.REG_USR			         REG_USR,                                   '
            + ' 		   a.REGDTE			           REGDTE,                                    '
            + ' 		   a.LEASE_CLS_CD			     LEASE_CLS_CD,                              '
            + ' 		   a.BNK_CD			           BNK_CD,                                    '
            + '		     a.ACCNO				         ACCNO,                                     '
            + '		     a.MGTNO				         MGTNO,                                     '
            + ' 		   a.LEDGER_NO			       LEDGER_NO,                                 '
            + ' 		   a.LEASE_NM			         LEASE_NM,                                  '
            + ' 		   a.ASSET_KND_CD			     ASSET_KND_CD,                              '
            + ' 		   a.FXASSET_MGTNO		     FXASSET_MGTNO,	                            '
            // 계약시작일을 최초상환일자로 변경함.
         + ' 		   a.FRPY_DTE 	           SDTE,	                                    '
            + ' 		   a.EDTE				           EDTE,	                                    '
            + ' 		   ISNULL(a.RES_TERM,  0)	 RES_TERM,	                                '
            + ' 		   ISNULL(a.RPY_TERM,  0)	 RPY_TERM,	                                '
            + ' 		   a.RPY_PRD_CD			       RPY_PRD_CD,	                              '
            + ' 		   ISNULL(a.T_RET_CNT, 0)	 T_RET_CNT,                                 '
            + ' 		   a.CUR_CD			           CUR_CD,	                                  '
            + ' 		   ISNULL(a.EXC_RAT,  0)	 EXC_RAT,                                   '
            + ' 		   ISNULL(a.PRINCP,   0)	 PRINCP,                                    '
            + ' 		   ISNULL(a.F_PRINCP, 0)	 F_PRINCP,                                  '
            + ' 		   ISNULL(a.IJA_RAT,  0)	 IJA_RAT,                                   '
            + '		     a.BOR_GBN			         BOR_GBN,                                   '
            + '		     a.HOSPI				         HOSPI,                                     '
            + '	 	     ISNULL(a.IJA, 0)	       IJA,                                       '
            + '        ISNULL(a.F_IJA,0)		   F_IJA,                                     '
            + '		    (case ISNULL(b.COUNTS,0)  WHEN 0 THEN ''N'' else ''Y'' END)  FLAG,  '
            + '        a.FRPY_DTE              FRPY_DTE                                   '
            + '   from                                                                    '
            + '  	    (                                                                   '
            + '  	      select MAX(ISNULL(LEASE_MGTNO,'''')) LEASE_MGTNO,                 '
            + '		             ISNULL(COUNT(1),0)	         COUNTS                         '
            + '		        from GCLERPLT                                                   '
            + ' 		     where LEASE_MGTNO = ''''                                         '
            + '		         and (PRINCP > 0 or F_PRINCP > 0)                               '
            + '	       ) b, GCLEAMBT a                                                    '
            + '   where a.LEASE_MGTNO LIKE ''%''                                          ';
         Open;

         Filtered := False;
         Filter := 'LEASE_CLS_CD < ''5''';
         Filtered := True;

         Cbo_LedgerNo.Items.Clear;
         while not eof do
         begin
            Cbo_LedgerNo.Items.Add(FieldByName('LEDGER_NO').AsString);
            Next;
         end;
      end;

   finally
      CDMgtNo.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

// 금액의 합계를 구한다.

procedure TGC8500S.GetSumMony;
var
   bBookMark: TBookMark;
begin
   if not CDSet1.Active then
      Exit;

   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
   begin
      fDaySum := fDaySum + CDSet1.FieldByName('CaDays').AsInteger - fDay;
      fPrincpSum := fPrincpSum + CDSet1.FieldByName('CaRPY_PRINCP').AsFloat - fPRINCP;
      fBegSum := fBegSum + CDSet1.FieldByName('IJA_BEGRATE').AsFloat - fBegRate;
      fChgSum := fChgSum + CDSet1.FieldByName('IJA_CHGRATE').AsFloat - fChgRate;
      fSepSum := fSepSum + CDSet1.FieldByName('IJA_SEPRATE').AsFloat - fSepRate;
      fCalSum := fCalSum + CDSet1.FieldByName('IJA_CALMONY').AsFloat - fCalMony;
      fF_DaySum := fF_DaySum + CDSet1.FieldByName('CaF_Days').AsInteger - fF_Day;
      fF_PrincpSum := fF_PrincpSum + CDSet1.FieldByName('CaRPY_F_PRINCP').AsFloat - fF_PRINCP;
      fF_StdSum := fF_StdSum + CDSet1.FieldByName('F_IJA_STDRATE').AsFloat - fF_StdRate;
      fF_ChgSum := fF_ChgSum + CDSet1.FieldByName('F_IJA_CHGRATE').AsFloat - fF_ChgRate;
      fF_SepSum := fF_SepSum + CDSet1.FieldByName('F_IJA_SEPRATE').AsFloat - fF_SepRate;
      fF_CtrlSum := fF_CtrlSum + CDSet1.FieldByName('F_IJA_CTRLMON').AsFloat - fF_CtrlMony;
      fF_CalSum := fF_CalSum + CDSet1.FieldByName('F_IJA_CALMONY').AsFloat - fF_CalMony;
      fF_CalSum1 := fF_CalSum1 + CDSet1.FieldByName('F_CALMONY1').AsFloat - fF_CalMony1;
      fF_CalSum2 := fF_CalSum2 + CDSet1.FieldByName('F_CALMONY2').AsFloat - fF_CalMony2;
      fDEF_Sum := fDEF_Sum + CDSet1.FieldByName('CaDEF_RATE').AsFloat - fDEF;
      fDEF_Sum1 := fDEF_Sum1 + CDSet1.FieldByName('CaDEF_RATE1').AsFloat - fDEF1;
   end;

   // Display
   Pnl_Days.Caption := InsertComma(IntToStr(fDaySum));
   Pnl_Rpy_Princp.Caption := FormatFloat('#,##0', fPrincpSum);
   Pnl_BegRate.Caption := FormatFloat('#,##0', fBegSum);
   Pnl_ChgRate.Caption := FormatFloat('#,##0', fChgSum);
   Pnl_SepRate.Caption := FormatFloat('#,##0', fSepSum);
   Pnl_CalMony.Caption := FormatFloat('#,##0', fCalSum);
   Pnl_F_Days.Caption := InsertComma(IntToStr(fF_DaySum));
   Pnl_F_Princp.Caption := FormatFloat('#,##0', fF_PrincpSum);
   Pnl_F_StdRate.Caption := FormatFloat('#,##0', fF_StdSum);
   Pnl_F_ChgRate.Caption := FormatFloat('#,##0', fF_ChgSum);
   Pnl_F_SepRate.Caption := FormatFloat('#,##0', fF_SepSum);
   Pnl_F_CtrlMony.Caption := FormatFloat('#,##0', fF_CtrlSum);
   Pnl_F_CalMony.Caption := FormatFloat('#,##0', fF_CalSum);
   Pnl_Sum.Caption := FormatFloat('#,##0', CDSetCnt.FIeldByName('BEF_F_PRINCP').AsFloat +
      CDSetCnt.FIeldByName('BEF_F_IJA').AsFloat);
   Pnl_Rate.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('CaAPL_RATE').AsFloat);
   Pnl_CalRate.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('F_CALRATE1').AsFloat +
      CDSet1.FIeldByName('F_CALRATE2').AsFloat);
   Pnl_BetRate.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('F_CALRATE1').AsFloat +
      CDSet1.FIeldByName('F_CALRATE2').AsFloat);
   Pnl_CalSum.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('F_CALMONY1').AsFloat +
      CDSet1.FIeldByName('F_CALMONY2').AsFloat);
   Pnl_BetRate.Caption := FormatFloat('#,##0', fDEF_Sum + fDEF_Sum1);

   fDay := CDSet1.FieldByName('CaDays').AsInteger;
   fPRINCP := CDSet1.FieldByName('CaRPY_PRINCP').AsFloat;
   fBegRate := CDSet1.FieldByName('IJA_BEGRATE').AsFloat;
   fChgRate := CDSet1.FieldByName('IJA_CHGRATE').AsFloat;
   fSepRate := CDSet1.FieldByName('IJA_SEPRATE').AsFloat;
   fCalMony := CDSet1.FieldByName('IJA_CALMONY').AsFloat;
   fF_Day := CDSet1.FieldByName('CaF_Days').AsInteger;
   fF_PRINCP := CDSet1.FieldByName('CaRPY_F_PRINCP').AsFloat;
   fF_StdRate := CDSet1.FieldByName('F_IJA_STDRATE').AsFloat;
   fF_ChgRate := CDSet1.FieldByName('F_IJA_CHGRATE').AsFloat;
   fF_SepRate := CDSet1.FieldByName('F_IJA_SEPRATE').AsFloat;
   fF_CtrlMony := CDSet1.FieldByName('F_IJA_CTRLMON').AsFloat;
   fF_CalMony := CDSet1.FieldByName('F_IJA_CALMONY').AsFloat;
   fF_CalMony1 := CDSet1.FieldByName('F_CALMONY1').AsFloat;
   fF_CalMony2 := CDSet1.FieldByName('F_CALMONY2').AsFloat;

   // 조회할 때도 금액을 계산한다.
   if CDSet1.State = dsBrowse then
   begin
      bBookMark := CDSet1.GetBookmark;
      CDSet1.DisableControls;

      fDaySum := 0;
      fPRINCPSum := 0;
      fBegSum := 0;
      fChgSum := 0;
      fSepSum := 0;
      fCalSum := 0;
      fF_DaySum := 0;
      fF_PRINCPSUM := 0;
      fF_StdSum := 0;
      fF_ChgSum := 0;
      fF_SepSum := 0;
      fF_CtrlSum := 0;
      fF_CalSum := 0;
      fF_CalSum1 := 0;
      fF_CalSum2 := 0;
      fDEF_Sum := 0;
      fDEF_Sum1 := 0;

      CDSet1.First;
      while not CDSet1.EOF do
      begin
         fDaySum := fDaySum + CDSet1.FieldByName('CaDays').AsInteger;
         fPrincpSum := fPrincpSum + CDSet1.FieldByName('CaRPY_PRINCP').AsFloat;
         fBegSum := fBegSum + CDSet1.FieldByName('IJA_BEGRATE').AsFloat;
         fChgSum := fChgSum + CDSet1.FieldByName('IJA_CHGRATE').AsFloat;
         fSepSum := fSepSum + CDSet1.FieldByName('IJA_SEPRATE').AsFloat;
         fCalSum := fCalSum + CDSet1.FieldByName('IJA_CALMONY').AsFloat;
         fF_DaySum := fF_DaySum + CDSet1.FieldByName('CaF_Days').AsInteger;
         fF_PrincpSum := fF_PrincpSum + CDSet1.FieldByName('CaRPY_F_PRINCP').AsFloat;
         fF_StdSum := fF_StdSum + CDSet1.FieldByName('F_IJA_STDRATE').AsFloat;
         fF_ChgSum := fF_ChgSum + CDSet1.FieldByName('F_IJA_CHGRATE').AsFloat;
         fF_SepSum := fF_SepSum + CDSet1.FieldByName('F_IJA_SEPRATE').AsFloat;
         fF_CtrlSum := fF_CtrlSum + CDSet1.FieldByName('F_IJA_CTRLMON').AsFloat;
         fF_CalSum := fF_CalSum + CDSet1.FieldByName('F_IJA_CALMONY').AsFloat;
         fF_CalSum1 := fF_CalSum1 + CDSet1.FieldByName('F_CALMONY1').AsFloat;
         fF_CalSum2 := fF_CalSum2 + CDSet1.FieldByName('F_CALMONY2').AsFloat;
         fDEF_Sum := fDEF_Sum + CDSet1.FieldByName('CaDEF_RATE').AsFloat;
         fDEF_Sum1 := fDEF_Sum1 + CDSet1.FieldByName('CaDEF_RATE1').AsFloat;
         CDSet1.Next;
      end;

      // Display Panel
      Pnl_Days.Caption := InsertComma(IntToStr(fDaySum));
      Pnl_Rpy_Princp.Caption := FormatFloat('#,##0', fPrincpSum);
      Pnl_BegRate.Caption := FormatFloat('#,##0', fBegSum);
      Pnl_ChgRate.Caption := FormatFloat('#,##0', fChgSum);
      Pnl_SepRate.Caption := FormatFloat('#,##0', fSepSum);
      Pnl_CalMony.Caption := FormatFloat('#,##0', fCalSum);
      Pnl_F_Days.Caption := InsertComma(IntToStr(fF_DaySum));
      Pnl_F_Princp.Caption := FormatFloat('#,##0', fF_PrincpSum);
      Pnl_F_StdRate.Caption := FormatFloat('#,##0', fF_StdSum);
      Pnl_F_ChgRate.Caption := FormatFloat('#,##0', fF_ChgSum);
      Pnl_F_SepRate.Caption := FormatFloat('#,##0', fF_SepSum);
      Pnl_F_CtrlMony.Caption := FormatFloat('#,##0', fF_CtrlSum);
      Pnl_F_CalMony.Caption := FormatFloat('#,##0', fF_CalSum);
      Pnl_Sum.Caption := FormatFloat('#,##0', CDSetCnt.FIeldByName('BEF_F_PRINCP').AsFloat +
         CDSetCnt.FIeldByName('BEF_F_IJA').AsFloat);
      Pnl_Rate.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('CaAPL_RATE').AsFloat);
      Pnl_CalRate.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('F_CALRATE1').AsFloat +
         CDSet1.FIeldByName('F_CALRATE2').AsFloat);
      Pnl_BetRate.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('F_CALRATE1').AsFloat +
         CDSet1.FIeldByName('F_CALRATE2').AsFloat);
      Pnl_CalSum.Caption := FormatFloat('#,##0', CDSet1.FIeldByName('F_CALMONY1').AsFloat +
         CDSet1.FIeldByName('F_CALMONY2').AsFloat);
      Pnl_BetRate.Caption := FormatFloat('#,##0', fDEF_Sum + fDEF_Sum1);

      CDSet1.EnableControls;
      CDSet1.GotoBookMark(bBookMark);
   end;

   // 원화금리 정산금액
   Pnl_WIja.Caption := FormatFloat('###,##0', ROUND(fCalSum));
   // 외화금리 정산금액
   Pnl_FIja.Caption := FormatFloat('###,##0', ROUND(fF_CalSum));
   // 외화이자 정산금액
   Pnl_FIjaMony.Caption := FormatFloat('###,##0', ROUND(fF_CalSum2));
   // 외화원금 정산금액
   if fF_CalSum1 > 0 then
   begin
      pnl_F_PluMony.Caption := FormatFloat('###,##0', ROUND(fF_CalSum1));
      pnl_F_MinMony.Caption := '0';
   end
   else
   begin
      pnl_F_PluMony.Caption := '0';
      pnl_F_MinMony.Caption := FormatFloat('###,##0', ROUND(fF_CalSum1 * (-1)));
   end;

   // 원화금리정산금액 합계
   Pnl_Total1.Caption := FormatFloat('###,##0', ROUND(fCalSum));
   // 외화금리정산금액 합계
   Pnl_Total2.Caption := FormatFloat('###,##0', ROUND(fF_CalSum));
   // 외화이자정산금액합계
   Pnl_Total3.Caption := FormatFloat('###,##0', ROUND(fF_CalSum2));
end;

// Summary Data Display

procedure TGC8500S.DisplaySumMony;
var
   w_ConvMony: Double;
   w_ConvMony1: Double;
begin
   if not CDSet1.Active then
      Exit;

   Pnl_ConvMony.Caption := FormatFloat('###,##0', ROUND(CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat *
      CDSet1.FieldByName('ACC_RATE').AsFloat));
   Pnl_ConvIja.Caption := FormatFloat('###,##0', CDSetCnt.FieldByName('NOW_F_IJA').AsFloat *
      CDSet1.FieldByName('APL_RATE').AsFloat);
   pnl_ConvTotal.Caption := FormatFloat('###,##0', StrToFloatDef(DeleteComma(pnl_ConvMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_ConvIja.Caption), 0));

   // 원화환산금액 = 원금(이자) * 결산환율
   w_ConvMony := ROUND(CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat * CDSet1.FieldByName('ACC_RATE').AsFloat);
   w_ConvMony1 := ROUND(CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat * CDSet1.FieldByName('APL_RATE').AsFloat);

   // 환차손,익금액 = (외화*결산환율) - (외화 * 적용환율)
   if (w_ConvMony - w_ConvMony1) > 0 then
   begin
      pnl_MinMony.Caption := '0';
      pnl_PluMony.Caption := FormatFloat('###,##0', (w_ConvMony - w_ConvMony1));
   end
   else
   begin
      pnl_PluMony.Caption := '0';
      pnl_MinMony.Caption := FormatFloat('###,##0', (w_ConvMony - w_ConvMony1) * (-1));
   end;

   Pnl_PluTotal.Caption := Pnl_PluMony.Caption;
   Pnl_MinTotal.Caption := Pnl_MinMony.Caption;

   // 환차익,환차손 합계
   if StrToFloat(DeleteComma(pnl_F_PluMony.Caption)) > 0 then
   begin
      pnl_F_PluTotal.Caption := pnl_F_PluMony.Caption;
      pnl_F_MinTotal.Caption := '0';
   end
   else
   begin
      pnl_F_PluTotal.Caption := '0';
      pnl_F_MinTotal.Caption := pnl_F_MinMony.Caption;
   end;

   // 원금소계,이자소계, 소계합계
   Pnl_SubMony.Caption := FormatFloat('###,##0',
      StrToFloatDef(DeleteComma(pnl_Mony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_ConvMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_PluMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_MinMony.Caption), 0));

   Pnl_SubIja.Caption := FormatFloat('###,##0',
      StrToFloatDef(DeleteComma(pnl_Ija.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_ConvIja.Caption), 0));

   Pnl_SubTotal.Caption := FormatFloat('###,##0',
      StrToFloatDef(DeleteComma(pnl_SubMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_SubIja.Caption), 0));

   // 원금합계,이자합계,총합계
   Pnl_TotMony.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(Pnl_SubMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_F_PluMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_F_MinMony.Caption), 0)));

   pnl_TotIja.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(Pnl_SubIja.Caption), 0) +
      StrToFloatDef(DeleteComma(Pnl_WIja.Caption), 0) +
      StrToFloatDef(DeleteComma(Pnl_FIja.Caption), 0) +
      StrToFloatDef(DeleteComma(Pnl_FIjaMony.Caption), 0)));

   pnl_TotTotal.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(Pnl_TotMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_TotIja.Caption), 0)));

   // 차변금액합계 (원화원금 + 원환환산원금 + 환차손원금 + 환차손외화원금 + 미지급이자대체 + (이자소계-미지급이자대체) )
   pnl_DSum.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(pnl_Mony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_ConvMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_MinMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_F_MinMony.Caption), 0) +
      // 미지급이자대체 항목 추가 (2005-01-14)
      StrToFloatDef(DeleteComma(DBEdit18.Text), 0) +
      StrToFloatDef(DeleteComma(pnl_SubIja.Caption), 0) -
      StrToFloatDef(DeleteComma(DBEdit18.Text), 0)));

   // 대변금액합계 (원화이자 + 원환환산이자 + 환차익원금 + 환차익외화원금)
   pnl_CSum.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(pnl_PluMony.Caption), 0) +
      StrToFloatDef(DeleteComma(pnl_F_PluMony.Caption), 0)));

   // 전회차외화이자금액이 환차익이면 대변금액에 환차손이면 차변금액에 합계를 더해준다. (2005-01-18)
   if StrToFloatDef(DeleteComma(pnl_FIjaMony.Caption), 0) > 0 then
      pnl_CSum.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(pnl_CSum.Caption), 0) +
         StrToFloatDef(DeleteComma(pnl_FIjaMony.Caption), 0)))
   else
      pnl_DSum.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(pnl_DSum.Caption), 0) +
         StrToFloatDef(DeleteComma(pnl_FIjaMony.Caption), 0)));

   pnl_Result.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(pnl_DSum.Caption), 0) -
      StrToFloatDef(DeleteComma(pnl_CSum.Caption), 0)));
end;

procedure TGC8500S.Timer1Timer(Sender: TObject);
begin
end;

// 추가

procedure TGC8500S.BitBtnNewClick(Sender: TObject);
begin
   if CDSet1.Active then
      CDSet1.Append;
   if CDSet1.RecordCount > 0 then
   begin
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
   end
   else
      DBEdit16.SetFocus;
end;

// 삭제

procedure TGC8500S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('선택하신 리스상환내역을 삭제하시겠습니까', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCLEADEM  '
            + '  where CONTACT_NO = ''' + CDSet1.FieldByName('CONTACT_NO').AsString + ''''
            + '    and FIS_DTE	  = ''' + CDSet1.FieldByName('FIS_DTE').AsString + ''''
            + '    and RPY_CNT    = ' + CDSet1.FieldByName('RPY_CNT').AsString
            + '    and SEQ        = ' + CDSet1.FieldByName('SEQ').AsString;
         wQuery.ExecSQL;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;
   end;

   CDSet1.Delete;
   // 다시 조회를 하지 않으면 저장시 삭제RPC를 찾기 때문에 에러발생..
   CDSet1.DisableControls;
   CDSet1.Close;
   CDSet1.Open;
   CDSet1.EnableControls;

   GetSumMony;
   DisplaySumMony;
   MessageDlg('리스상환내역 삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 전체삭제

procedure TGC8500S.BitBtnAllDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('리스계정 전표를 삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCPSLPFT  '
            + '  where REGDTE  = ''' + CDSet1.FieldByName('REGDTE').AsString + ''''
            + '    and SLP_CD	 = ''2'''
            + '    and FIS_DTE = ''' + CDSet1.FieldByName('FIS_DTE').AsString + ''''
            + '    and SEQNO   = ''' + CDSet1.FieldByName('SEQNO').AsString + '''';
         wQuery.ExecSQL;

         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCLEADEM  '
            + '  where CONTACT_NO = ''' + CDSet1.FieldByName('CONTACT_NO').AsString + ''''
            + '    and FIS_DTE    = ''' + CDSet1.FieldByName('FIS_DTE').AsString + ''''
            + '    and RPY_CNT    = ' + CDSet1.FieldByName('RPY_CNT').AsString;
         wQuery.ExecSQL;

      except
         on E: Exception do
         begin
            wRc := rollback_work(wQuery);
            wQuery.Destroy;
            MessageDlgTimer('삭제중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;
   end;

   MessageDlg('리스계정 전표 삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
   BitBtnSelClick(Sender);
end;

// 납입기간 체크

procedure TGC8500S.DBGrid1ColExit(Sender: TObject);
begin
   if DBGrid1.SelectedIndex = 2 then
   begin
      if (CDSet1.FieldByName('IJA_SDTE').AsString < fS_DTE) or
         (CDSet1.FieldByName('IJA_SDTE').AsString > fE_DTE) then
      begin
         MessageDlg('납입시작일을 확인하십시오.', mtInformation, [mbOK], 0);
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
      end;
   end
   else
      if DBGrid1.SelectedIndex = 3 then
   begin
      if (CDSet1.FieldByName('IJA_EDTE').AsString < fS_DTE) or
         (CDSet1.FieldByName('IJA_EDTE').AsString > fE_DTE) then
      begin
         MessageDlg('납입만료일을 확인하십시오.', mtInformation, [mbOK], 0);
         DBGrid1.SelectedIndex := 3;
         DBGrid1.SetFocus;
         Abort;
      end;
   end;
end;

procedure TGC8500S.DBG_FIjaColExit(Sender: TObject);
begin
   if DBG_FIja.SelectedIndex = 2 then
   begin
      if (CDSet1.FieldByName('F_IJA_SDTE').AsString < fS_DTE) or
         (CDSet1.FieldByName('F_IJA_SDTE').AsString > fE_DTE) then
      begin
         MessageDlg('납입시작일을 확인하십시오.', mtInformation, [mbOK], 0);
         DBG_FIja.SelectedIndex := 2;
         DBG_FIja.SetFocus;
         Abort;
      end;
   end
   else
      if DBG_FIja.SelectedIndex = 3 then
   begin
      if (CDSet1.FieldByName('F_IJA_EDTE').AsString < fS_DTE) or
         (CDSet1.FieldByName('F_IJA_EDTE').AsString > fE_DTE) then
      begin
         MessageDlg('납입만료일을 확인하십시오.', mtInformation, [mbOK], 0);
         DBG_FIja.SelectedIndex := 3;
         DBG_FIja.SetFocus;
         Abort;
      end;
   end;
end;

procedure TGC8500S.DBEdit4Exit(Sender: TObject);
begin
   if CDSet1.FieldByName('F_PAYDTE1').AsString = '' then
      Exit;
   if (CDSet1.FieldByName('F_PAYDTE1').AsString < fS_DTE) or
      (CDSet1.FieldByName('F_PAYDTE1').AsString > fE_DTE) then
   begin
      MessageDlg('납입일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBEdit4.SetFocus;
      Abort;
   end;
end;

procedure TGC8500S.DBEdit5Exit(Sender: TObject);
begin
   if CDSet1.FieldByName('F_PAYDTE2').AsString = '' then
      Exit;
   if (CDSet1.FieldByName('F_PAYDTE2').AsString < fS_DTE) or
      (CDSet1.FieldByName('F_PAYDTE2').AsString > fE_DTE) then
   begin
      MessageDlg('납입일을 확인하십시오.', mtInformation, [mbOK], 0);
      DBEdit5.SetFocus;
      Abort;
   end;
end;

procedure TGC8500S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

// 리스상환내역 저장

function TGC8500S.SaveGCLEADEM: Boolean;
var
   wQuery: TADOQuery;
   wRc: Integer;
   wExist: Integer;
begin
   Result := False;
   wExist := 0;

   try
      with CDSet1 do
      begin
         First;

         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         while not EOF do
         begin
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' SELECT COUNT(1) FROM GCLEADEM '
               + '  WHERE CONTACT_NO = rtrim(''' + FieldByName('CONTACT_NO').AsString + ''')'
               + '    AND RPY_CNT    = ' + IntToStr(FieldByName('RPY_CNT').AsInteger)
               + '    AND FIS_DTE    = rtrim(''' + FieldByName('FIS_DTE').AsString + ''')';
            wQuery.Open;
            wExist := wQuery.Fields[0].AsInteger;

            wQuery.SQL.Clear;
            if wExist = 0 then
            begin
               wQuery.SQL.Text := ' insert into GCLEADEM       '
                  + '(   CONTACT_NO              '
                  + '  , RPY_CNT                 '
                  + '  , FIS_DTE                 '
                  + '  , SEQ                     '
                  + '  , SLP_NO                  '
                  + '  , BNK_CD                  '
                  + '  , COST_UNT                '
                  + '  , ACC_RATE                '
                  + '  , APL_RATE                '
                  + '  , IJA_SDTE                '
                  + '  , IJA_EDTE                '
                  + '  , IJA_BEGRATE             '
                  + '  , IJA_CHGRATE             '
                  + '  , IJA_SEPRATE             '
                  + '  , IJA_CALMONY             '
                  + '  , REMK1                   '
                  + '  , F_IJA_SDTE              '
                  + '  , F_IJA_EDTE              '
                  + '  , F_IJA_STDRATE           '
                  + '  , F_IJA_CHGRATE           '
                  + '  , F_IJA_SEPRATE           '
                  + '  , F_IJA_CTRLMON           '
                  + '  , F_IJA_CALMONY           '
                  + '  , F_PAYDTE1               '
                  + '  , F_CALRATE1              '
                  + '  , F_CALMONY1              '
                  + '  , REMK2                   '
                  + '  , F_PAYDTE2               '
                  + '  , F_CALRATE2              '
                  + '  , F_CALMONY2              '
                  + '  , REMK3                   '
                  + '  , REG_USR                 '
                  + '  , REGDTE                  '
                  // 미지급이자대체 항목 추가 (2005-01-14)
               + '  , NOPAY_IJA               '
                  // 외화원금/이자 납부환율 추가 (2005-01-18)
               + '  , F_PAYRATE1              '
                  + '  , F_PAYRATE2              '
                  + ' )                          '
                  + ' select                     '
                  + '        rtrim(''' + FieldByName('CONTACT_NO').AsString + ''')     '
                  + '      , ' + FieldByName('RPY_CNT').AsString
                  + '      , rtrim(''' + FieldByName('FIS_DTE').AsString + ''')     '
                  + '      , ISNULL(MAX(' + IntToStr(FieldByName('SEQ').AsInteger) + '),0) + 1 '
                  + '      , rtrim(''' + FieldByName('SLP_NO').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('BNK_CD').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('COST_UNT').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('ACC_RATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('APL_RATE').AsString, 0))
                  + '      , rtrim(''' + FieldByName('IJA_SDTE').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('IJA_EDTE').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('IJA_BEGRATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('IJA_CHGRATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('IJA_SEPRATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('IJA_CALMONY').AsString, 0))
                  + '      , rtrim(''' + FieldByName('REMK1').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('F_IJA_SDTE').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('F_IJA_EDTE').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_STDRATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_CHGRATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_SEPRATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_CTRLMON').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_CALMONY').AsString, 0))
                  + '      , rtrim(''' + FieldByName('F_PAYDTE1').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_CALRATE1').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_CALMONY1').AsString, 0))
                  + '      , rtrim(''' + FieldByName('REMK2').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('F_PAYDTE2').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_CALRATE2').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_CALMONY2').AsString, 0))
                  + '      , rtrim(''' + FieldByName('REMK3').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('REG_USR').AsString + ''')     '
                  + '      , rtrim(''' + gSysDate + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('NOPAY_IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_PAYRATE1').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_PAYRATE2').AsString, 0))
                  + ' from GCLEADEM                                                        '
                  + 'where CONTACT_NO = rtrim(''' + FieldByName('CONTACT_NO').AsString + ''')'
                  + '  and RPY_CNT    = ' + IntToStr(FieldByName('RPY_CNT').AsInteger)
                  + '  and FIS_DTE    = rtrim(''' + FieldByName('FIS_DTE').AsString + ''')';
               wQuery.ExecSQL;
            end
            else
            begin
               wQuery.SQL.Text := ' update GCLEADEM  '
                  + '    set BNK_CD         =  rtrim(''' + FieldByName('BNK_CD').AsString + ''') '
                  + '      , COST_UNT       =  rtrim(''' + FieldByName('COST_UNT').AsString + ''') '
                  + '      , ACC_RATE       =  ' + FloatToStr(StrToFloatDef(FieldByName('ACC_RATE').AsString, 0))
                  + '      , APL_RATE       =  ' + FloatToStr(StrToFloatDef(FieldByName('APL_RATE').AsString, 0))
                  + '      , IJA_SDTE       =  rtrim(''' + FieldByName('IJA_SDTE').AsString + ''') '
                  + '      , IJA_EDTE       =  rtrim(''' + FieldByName('IJA_EDTE').AsString + ''') '
                  + '      , IJA_BEGRATE    =  ' + FloatToStr(StrToFloatDef(FieldByName('IJA_BEGRATE').AsString, 0))
                  + '      , IJA_CHGRATE    =  ' + FloatToStr(StrToFloatDef(FieldByName('IJA_CHGRATE').AsString, 0))
                  + '      , IJA_SEPRATE    =  ' + FloatToStr(StrToFloatDef(FieldByName('IJA_SEPRATE').AsString, 0))
                  + '      , IJA_CALMONY    =  ' + FloatToStr(StrToFloatDef(FieldByName('IJA_CALMONY').AsString, 0))
                  + '      , REMK1          =  rtrim(''' + FieldByName('REMK1').AsString + ''') '
                  + '      , F_IJA_SDTE     =  rtrim(''' + FieldByName('F_IJA_SDTE').AsString + ''') '
                  + '      , F_IJA_EDTE     =  rtrim(''' + FieldByName('F_IJA_EDTE').AsString + ''') '
                  + '      , F_IJA_STDRATE  =  ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_STDRATE').AsString, 0))
                  + '      , F_IJA_CHGRATE  =  ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_CHGRATE').AsString, 0))
                  + '      , F_IJA_SEPRATE  =  ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_SEPRATE').AsString, 0))
                  + '      , F_IJA_CTRLMON  =  ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_CTRLMON').AsString, 0))
                  + '      , F_IJA_CALMONY  =  ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA_CALMONY').AsString, 0))
                  + '      , F_PAYDTE1      =  rtrim(''' + FieldByName('F_PAYDTE1').AsString + ''') '
                  + '      , F_CALRATE1     =  ' + FloatToStr(StrToFloatDef(FieldByName('F_CALRATE1').AsString, 0))
                  + '      , F_CALMONY1     =  ' + FloatToStr(StrToFloatDef(FieldByName('F_CALMONY1').AsString, 0))
                  + '      , REMK2          =  rtrim(''' + FieldByName('REMK2').AsString + ''') '
                  + '      , F_PAYDTE2      =  rtrim(''' + FieldByName('F_PAYDTE2').AsString + ''') '
                  + '      , F_CALRATE2     =  ' + FloatToStr(StrToFloatDef(FieldByName('F_CALRATE2').AsString, 0))
                  + '      , F_CALMONY2     =  ' + FloatToStr(StrToFloatDef(FieldByName('F_CALMONY2').AsString, 0))
                  + '      , REMK3          =  rtrim(''' + FieldByName('REMK3').AsString + ''') '
                  + '      , REG_USR        =  rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '      , REGDTE         =  ''' + gSysDate + ''' '
                  // 미지급이자대체 항목추가 (2005-01-14)
               + '      , NOPAY_IJA      =  ' + FloatToStr(StrToFloatDef(FieldByName('NOPAY_IJA').AsString, 0))
                  // 외화원금/이자 납부환율추가 (2005-01-18)
               + '      , F_PAYRATE1     =  ' + FloatToStr(StrToFloatDef(FieldByName('F_PAYRATE1').AsString, 0))
                  + '      , F_PAYRATE2     =  ' + FloatToStr(StrToFloatDef(FieldByName('F_PAYRATE2').AsString, 0))
                  + '  where CONTACT_NO     =  rtrim(''' + FieldByName('CONTACT_NO').AsString + ''') '
                  + '    and RPY_CNT        =  ' + FieldByName('RPY_CNT').AsString
                  + '    and FIS_DTE        =  rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    and SEQ            =  ' + FieldByName('SEQ').AsString;
               wQuery.ExecSQL;
            end;

            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         wRc := rollback_work(wQuery);
         wQuery.Destroy;
         MessageDlgTimer('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
         Exit;
      end;
   end;

   wRc := commit_work(wQuery);
   wQuery.Destroy;
   Result := True;
end;

procedure TGC8500S.Edt_CostUntCDChange(Sender: TObject);
begin
   DBLCBoxCU1.KeyValue := Edt_CostUntCD.Text;
end;

procedure TGC8500S.DBLCBoxCU1Click(Sender: TObject);
begin
   Edt_CostUntCD.Text := DBLCBoxCU1.KeyValue;
end;

end.

