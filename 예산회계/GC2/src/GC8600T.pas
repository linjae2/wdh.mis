
unit GC8600T;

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
   ADODB,
   Variants;

type
   TGC8600S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label1: TLabel;
      Cbo_LedgerNo: TComboBox;
      Label2: TLabel;
      DTP_FisDte: TDateTimePicker;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      Panel5: TPanel;
      Label4: TLabel;
      Panel6: TPanel;
      Label5: TLabel;
      Label9: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label13: TLabel;
      Label15: TLabel;
      DBGrid1: TDBGrid;
      ds1: TDataSource;
      Bevel5: TBevel;
      Panel27: TPanel;
      pnl_RpyIja: TPanel;
      pnl_PayRate: TPanel;
      pnl_CalRate: TPanel;
      pnl_RateDiff: TPanel;
      Pnl_CalMony: TPanel;
      Panel9: TPanel;
      Panel10: TPanel;
      Panel41: TPanel;
      Panel42: TPanel;
      Panel43: TPanel;
      Panel44: TPanel;
      Panel45: TPanel;
      Panel49: TPanel;
      Panel50: TPanel;
      pnl_BorGbn: TPanel;
      pnl_BnkCd: TPanel;
      Pnl_Cnt: TPanel;
      Panel54: TPanel;
      Panel55: TPanel;
      Panel56: TPanel;
      dsMgtNo: TDataSource;
      dsCnt: TDataSource;
      Label16: TLabel;
      z: TDBGrid;
      BitBtnNew: TBitBtn;
      pnl_DSum: TPanel;
      Pnl_CSum: TPanel;
      Panel21: TPanel;
      BitBtnDel: TBitBtn;
      DSRate: TDataSource;
      Panel22: TPanel;
      DBE_AccRate: TDBEdit;
      Panel23: TPanel;
      DBE_PayRate: TDBEdit;
      Panel7: TPanel;
      Panel8: TPanel;
      lbl_Date: TLabel;
      Label6: TLabel;
      Bevel1: TBevel;
      Label3: TLabel;
      DBEdit6: TDBEdit;
      DBEdit20: TDBEdit;
      DBEdit21: TDBEdit;
      DBEdit22: TDBEdit;
      DBEdit23: TDBEdit;
      DBEdit24: TDBEdit;
      DBEdit25: TDBEdit;
      DBEdit26: TDBEdit;
      DBGrid2: TDBGrid;
      Panel4: TPanel;
      pnl_RpyMony: TPanel;
      pnl_PayRate1: TPanel;
      pnl_CalRate1: TPanel;
      pnl_RateDiff1: TPanel;
      pnl_CalMony1: TPanel;
      Panel18: TPanel;
      dsDET: TDataSource;
      BitBtnSel: TBitBtn;
      BitBtnAllDel: TBitBtn;
      DBEdit1: TDBEdit;
      DBEdit2: TDBEdit;
      DBEdit3: TDBEdit;
      DBEdit4: TDBEdit;
      DBEdit13: TDBEdit;
      DBEdit14: TDBEdit;
      DBEdit15: TDBEdit;
      DBEdit18: TDBEdit;
      DBEdit19: TDBEdit;
      DBEdit5: TDBEdit;
      CDSet1: TADOQuery;
      CDSet1CaPAY_RATE: TFloatField;
      CDSet1CaRPY_IJA: TFloatField;
      CDSet1CaRPY_MONY: TFloatField;
      CDSet1CaDif1: TFloatField;
      CDSet1CaDif2: TFloatField;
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
      CDSetCntIJA_RAT: TBCDField;
      CDSetCntBEF_RPY_F_IJA: TBCDField;
      CDSetCntCaNOW_SUM: TFloatField;
      CDSetCntCaNOW_F_SUM: TFloatField;
      CDSetRate: TADOQuery;
      CDSetDET: TADOQuery;
      CDSetDETCONTACT_NO: TStringField;
      CDSetDETMONY: TBCDField;
      CDSetDETF_MONY: TBCDField;
      CDSetDETIJA: TBCDField;
      CDSetDETF_IJA: TBCDField;
      CDSetDETNPAY_IJA: TBCDField;
      CDSetDETNPAY_F_IJA: TBCDField;
      CDSetDETCPAY_IJA: TBCDField;
      CDSetDETCPAY_F_IJA: TBCDField;
      CDSetDETCHG_MONY: TBCDField;
      CDSetDETCHG_F_MONY: TBCDField;
      CDSetDETCAL_MONY: TBCDField;
      CDSetDETIJA_MONY: TBCDField;
      CDSetDETCAL_MONY1: TBCDField;
      CDSetDETREG_USR2: TStringField;
      CDSetDETREGDTE2: TStringField;
      CDSetDETCaF_SUM: TFloatField;
      CDSetDETCaSUM: TFloatField;
      CDSetDETCaTOTAL: TFloatField;
      CDSetDETCaCAL_PLU: TFloatField;
      CDSetDETCaCAL_MIN: TFloatField;
      CDSetDETCaCAL_PLU1: TFloatField;
      CDSetDETCaCAL_MIN1: TFloatField;
      CDSetDETFLAG: TStringField;
      CDSetRatePAY_RATE: TBCDField;
      CDSetCntNOW_RPY_CNT: TBCDField;
      CDSetCntBEF_RPY_CNT: TBCDField;
      CDSet1REGDTE: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1CONTACT_NO: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1SLP_NO: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1ACC_RATE: TBCDField;
      CDSet1PAY_RATE: TBCDField;
      CDSet1PY_DTE: TStringField;
      CDSet1RPY_IJA: TBCDField;
      CDSet1CAL_RATE: TBCDField;
      CDSet1CAL_MONY: TBCDField;
      CDSet1REMK: TStringField;
      CDSet1PY_DTE1: TStringField;
      CDSet1RPY_MONY: TBCDField;
      CDSet1CAL_RATE1: TBCDField;
      CDSet1CAL_MONY1: TBCDField;
      CDSet1REMK1: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1FLAG: TStringField;
      Panel28: TPanel;
      Pnl_Result: TPanel;
      Edt_CostUntCD: TEdit;
      DBLCBoxCU1: TDBLookupComboBox;
      CDSet1LuSLP_ACT_CD: TStringField;
      CDSet1RPY_CNT: TBCDField;
      CDSetDETRPY_CNT: TBCDField;
      CDSet1CaRPY_CNT: TStringField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure BitBtnSavClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure BitBtnAllDelClick(Sender: TObject);
      procedure DTP_FisDteChange(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure ds1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure DBGrid2ColExit(Sender: TObject);
      procedure CDSetDETCalcFields(DataSet: TDataSet);
      procedure DBEdit1Exit(Sender: TObject);
      procedure DBEdit2Exit(Sender: TObject);
      procedure DBEdit3Exit(Sender: TObject);
      procedure DBEdit4Exit(Sender: TObject);
      procedure DBEdit5Exit(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure CDSetDETNewRecord(DataSet: TDataSet);
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure CDSetDETAfterEdit(DataSet: TDataSet);
      procedure Edt_CostUntCDChange(Sender: TObject);
      procedure DBLCBoxCU1Click(Sender: TObject);
   private
      rv: Integer;
      wMsg: string;
      procedure LoadLedgerNo;
      procedure GetSumMony;
      procedure SettingPayDate(sRpyCnt: Integer);
      function SaveGCOECDEM: Boolean;
      procedure DisplaySumMony;
   public
      { Public declarations }
   end;

var
   GC8600S: TGC8600S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC8800T,
   gca_p_50;

var
   fACCTCD: array[0..8] of string;
   fC_MONY: array[0..8] of string;
   fD_MONY: array[0..8] of string;
   fFLAG: string = '';
   fS_DTE: string = '';
   fE_DTE: string = '';
   fREGDTE: string = '';
   fSEQNO: string = '';
   fFIS_DTE: string = '';
   fACCRATE: Double = 0;
   fPAYRATE: Double = 0;

   // 환율차(원금, 이자)
   fPay_Rate: Double = 0;
   fPay_Sum: Double = 0;

   fRPY_Ija: Double = 0;
   fRPY_ISum: Double = 0;
   fCal_Rate: Double = 0;
   fCal_Sum: Double = 0;
   fCal_Mony: Double = 0;
   fCal_MSum: Double = 0;
   fRPY_Mony: Double = 0;
   fRPY_MSum: Double = 0;
   fCal_Rate1: Double = 0;
   fCal_Sum1: Double = 0;
   fCal_Mony1: Double = 0;
   fCal_MSum1: Double = 0;

   fDEF: Double = 0;
   fDEF_Sum: Double = 0;
   fDEF1: Double = 0;
   fDEF_Sum1: Double = 0;

   {$R *.DFM}

procedure TGC8600S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSetCU1.Close;
   GCCmnDMS.CDSetCU1.Open;
   GCCmnDMS.CDSet04.Close;
   GCCmnDMS.CDSet04.Open;
end;

// 화면뜰때

procedure TGC8600S.FormShow(Sender: TObject);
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

procedure TGC8600S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if not CDSet1.Active then
      Exit;

   if (CDSet1.State in [dsInsert, dsEdit]) then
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

procedure TGC8600S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 화면종료

procedure TGC8600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC8600S := nil;
end;

// 지출예정일자를 수정할 경우

procedure TGC8600S.DTP_FisDteChange(Sender: TObject);
begin
   if (not CDSet1.Active) then
      Exit;

   // 날짜가 수정됨
   Dtp_FisDte.Tag := 1;
end;

// 조회

procedure TGC8600S.BitBtnSelClick(Sender: TObject);
var
   wMgtNo, wDate: string;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      CDSet1.LockType := ltBatchOptimistic;
      // 합계 초기화
      Pnl_RpyIja.Caption := '0';
      Pnl_PayRate.Caption := '0';
      Pnl_CalRate.Caption := '0';
      Pnl_RateDiff.Caption := '0';
      Pnl_CalMony.Caption := '0';
      Pnl_RpyMony.Caption := '0';
      Pnl_PayRate1.Caption := '0';
      Pnl_CalRate1.Caption := '0';
      Pnl_RateDiff1.Caption := '0';
      Pnl_CalMony1.Caption := '0';
      lbl_Date.Caption := '';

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
            + '                   from GCLERPLT )                                                         '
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
            // 거취기간인 경우엔 +1회차가 전회차가 된다.
         + '           where RPY_CNT = ( SELECT (CASE SIGN(RPY_CNT-0) WHEN 1 THEN RPY_CNT-1 ELSE RPY_CNT+1 END) '
            + '                               from GCLERPLT                                               '
            + '                              where ABS(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT(DATE, ''' + wDate + '''))) =              '
            + '                           ( SELECT distinct MIN(ABS(DATEDIFF(day, CONVERT(DATE, PY_DTE), CONVERT(DATE, ''' + wDate + ''')))) '
            + '                               from GCLERPLT )                                             '
            + '                               and LEASE_MGTNO = ''' + wMgtNo + '''                            '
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
         if (RecordCount = 0) or ((FieldByName('NOW_RPY_CNT').AsInteger > 0) and (FieldByName('NOW_F_PRINCP').AsFloat = 0) and (FieldByName('NOW_PRINCP').AsFloat = 0)) then
         begin
            MessageDlg('차입금관리번호 ' + '[' + CDMgtNo.FieldByName('LEASE_MGTNO').AsString + '] 는 ' +
               IntToStr(FieldByName('NOW_RPY_CNT').AsInteger) + '회차에 해당하는' + Chr(13) +
               '상환계획자료가 존재하지 않습니다.' + Chr(13) +
               '원무과로 문의바랍니다. (TEL:2072-2726)', mtInformation, [mbOK], 0);
            BitBtnNew.Enabled := False;
            BitBtnAllDel.Enabled := False;
            BitBtnDel.Enabled := False;
            BitBtnSav.Enabled := False;
            Exit;
         end;

         // 납입시작일,납입만료일을 체크한다. 전회차에 대해서만...
         SettingPayDate(FieldByName('BEF_RPY_CNT').AsInteger);
      end;

      // 차입금 금회차 정보조회
      with CDSetDET do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select CONTACT_NO,                              '
            + '        RPY_CNT,                                 '
            + '        ISNULL(MONY, 0)           MONY,          '
            + '        ISNULL(F_MONY,0)          F_MONY,        '
            + '        ISNULL(IJA,0)             IJA,           '
            + '        ISNULL(F_IJA,0)           F_IJA,         '
            + '        ISNULL(NPAY_IJA,0)        NPAY_IJA,      '
            + '        ISNULL(NPAY_F_IJA,0)      NPAY_F_IJA,    '
            + '        ISNULL(CPAY_IJA,0)        CPAY_IJA,      '
            + '        ISNULL(CPAY_F_IJA,0)      CPAY_F_IJA,    '
            + '        ISNULL(CHG_MONY,0)        CHG_MONY,      '
            + '        ISNULL(CHG_F_MONY,0)      CHG_F_MONY,    '
            + '        ISNULL(CAL_MONY,0)        CAL_MONY,      '
            + '        ISNULL(IJA_MONY,0)        IJA_MONY,      '
            + '        ISNULL(CAL_MONY1,0)       CAL_MONY1,     '
            + '        REG_USR,                                 '
            + '        REGDTE,                                  '
            + '        '' ''                     FLAG           '
            + '   from GCOECDET                                 '
            + '  where CONTACT_NO = ''' + Cbo_LedgerNo.Text + '''  '
            + '    and RPY_CNT    = ' + IntToStr(CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger);
         Open;
         if RecordCount = 0 then
         begin
            Append;
            // 금회차 외화금액과 외화이자를 넣어준다.
            FieldByName('F_MONY').Value := CDSetCnt.FieldByName('NOW_F_PRINCP').AsFloat;
            FieldByName('F_IJA').Value := CDSetCnt.FieldByName('NOW_F_IJA').AsFloat;
            FieldByName('MONY').Value := CDSetCnt.FieldByName('NOW_PRINCP').AsFloat;
            FieldByName('IJA').Value := CDSetCnt.FieldByName('NOW_IJA').AsFloat;
         end;
      end;

      // 전회차적용환율조회
      with CDSetRate do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select DISTINCT PAY_RATE                       '
            + '   from GCOECDEM                                '
            + '  where CONTACT_NO = ''' + Cbo_LedgerNo.Text + ''''
            + '    and RPY_CNT    = ' + IntToStr(CDSetCnt.FieldByName('BEF_RPY_CNT').AsInteger);
         Open;
      end;

      // 차입금상환내역조회
      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' select b.REGDTE                REGDTE,              '
            + '        b.SLP_ACT_CD            SLP_ACT_CD,          '
            + '        ISNULL(b.SEQNO,''000'') SEQNO,               '
            + '        b.HOSPI                 HOSPI,               '
            + '        a.CONTACT_NO            CONTACT_NO,          '
            + '        a.RPY_CNT               RPY_CNT,             '
            + '        a.FIS_DTE               FIS_DTE,             '
            + '        a.SEQ                   SEQ,                 '
            + '        a.SLP_NO                SLP_NO,              '
            + '        ISNULL(a.BNK_CD,'''')   BNK_CD,              '
            + '        a.COST_UNT              COST_UNT,            '
            + '        ISNULL(a.ACC_RATE, 0)   ACC_RATE,            '
            + '        ISNULL(a.PAY_RATE, 0)   PAY_RATE,            '
            + '        a.PY_DTE                PY_DTE,              '
            + '        ISNULL(a.RPY_IJA, 0)    RPY_IJA,             '
            + '        ISNULL(a.CAL_RATE, 0)   CAL_RATE,            '
            + '        ISNULL(a.CAL_MONY, 0)   CAL_MONY,            '
            + '        a.REMK                  REMK,                '
            + '        a.PY_DTE1               PY_DTE1,             '
            + '        ISNULL(a.RPY_MONY, 0)   RPY_MONY,            '
            + '        ISNULL(a.CAL_RATE1, 0)  CAL_RATE1,           '
            + '        ISNULL(a.CAL_MONY1, 0)  CAL_MONY1,           '
            + '        a.REMK1                 REMK1,               '
            + '        a.REG_USR               REG_USR,             '
            + '        '' ''                   FLAG                 '
            + '   from GCOECDEM a, GCPSLPFT b                       '
            + '  where a.CONTACT_NO = ''' + Cbo_LedgerNo.Text + '''   '
            + '    and a.RPY_CNT    = ' + IntToStr(CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger)
            + '    and a.COST_UNT   = ''' + Edt_CostUntCD.Text + '''  '
            + '    and a.FIS_DTE    = ''' + DateToStr2(DTP_FisDte.Date) + ''' '
            + '    and a.SLP_NO     = b.REGDTE + ''2'' + b.SEQNO    '
            + '    and a.FIS_DTE    = b.FIS_DTE                     '
            + '    and b.SLP_CD     = ''2''                         '
            + '    and b.ROWNO      = 1                             '
            + '  order by b.FIS_DTE, b.SEQNO, b.ROWNO, a.SEQ        ';
         Open;

         // 차관종류와 금융기관, 회차를 조회한다.
         Pnl_BorGbn.Caption := CDMgtNo.FieldByName('BOR_GBN').AsString;
         Pnl_BNKCD.Caption := CDMgtNo.FieldByName('LuBNK_CD').AsString;
         // Caption 수정
         if FieldByName('RPY_CNT').AsFloat > 0 then
            Pnl_Cnt.Caption := FloatToStr(CDSetCnt.FieldByName('NOW_RPY_CNT').AsFloat) + '회'
         else
            Pnl_Cnt.Caption := '거치' + FloatToStr(CDSetCnt.FieldByName('NOW_RPY_CNT').AsFloat * (-1)) + '회';

         // FLAG SETTING
         if RecordCount = 0 then
         begin
            fFLAG := 'I';
            fFIS_DTE := '';
            fREGDTE := '';
            fSEQNO := '';
            fACCRATE := 0;
            fPAYRATE := 0;
            BitBtnNewClick(Sender);
         end
         else
         begin
            fFLAG := 'U';
            fFIS_DTE := CDSet1.FieldByName('FIS_DTE').AsString;
            fREGDTE := CDSet1.FieldByName('REGDTE').AsString;
            fSEQNO := CDSet1.FieldByName('SEQNO').AsString;
            fACCRATE := CDSet1.FieldByName('ACC_RATE').AsFloat;
            fPAYRATE := CDSet1.FieldByName('PAY_RATE').AsFloat;
         end;
      end;

      // 금회차내역 조회
      DisplaySumMony;
      GetSumMony;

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
      DBE_AccRate.SelectAll;
      DBE_AccRate.SetFocus;
   end;
end;

// Summary Data Display

procedure TGC8600S.DisplaySumMony;
var
   wCMony, wDMony: Double;
   wCMony1, wDMony1: Double;
begin
   if not CDSetDET.Active then
      Exit;

   if CDSetDET.State in [dsEdit, dsInsert] then
      CDSetDET.Post;

   // 환차익(환차손)금액
   if CDSetDET.FieldByName('IJA_MONY').Value > 0 then
   begin
      wDMony := 0;
      wCMony := CDSetDET.FieldByName('IJA_MONY').Value;
   end
   else
   begin
      wDMony := CDSetDET.FieldByName('IJA_MONY').Value;
      wCMony := 0;
   end;

   // 외화이자정산금액(환차손,환차익)
   if CDSetDET.FieldByName('CAL_MONY1').Value > 0 then
   begin
      wDMony1 := 0;
      wCMony1 := CDSetDET.FieldByName('CAL_MONY1').Value;
   end
   else
   begin
      wDMony1 := CDSetDET.FieldByName('CAL_MONY1').Value;
      wCMony1 := 0;
   end;

   // 차변금액합계(원화원금+외화원금+외화이자+원금이자+외화미지급이자+원화미지급이자+외화관리수수료+원화관리수수료+환차손원금+환차손외화원금)
   pnl_DSum.Caption := FormatFloat('###,##0', (CDSetDET.FieldByName('MONY').AsFloat +
      CDSetDET.FieldByName('F_MONY').AsFloat +
      (CDSetDET.FieldByName('IJA').AsFloat - CDSetDET.FieldByName('NPAY_IJA').AsFloat) +
      (CDSetDET.FieldByName('F_IJA').AsFloat - CDSetDET.FieldByName('NPAY_F_IJA').AsFloat) +
      CDSetDET.FieldByName('NPAY_IJA').AsFloat +
      CDSetDET.FieldByName('NPAY_F_IJA').AsFloat +
      CDSetDET.FieldByName('CHG_MONY').AsFloat +
      CDSetDET.FieldByName('CHG_F_MONY').AsFloat +
      wDMony + wDMony1));

   // 환차익원금+환차익외화원금
   pnl_CSum.Caption := FormatFloat('###,##0', (wCMony + wCMony1));

   pnl_Result.Caption := FormatFloat('###,##0', (StrToFloatDef(DeleteComma(pnl_DSum.Caption), 0) -
      StrToFloatDef(DeleteComma(pnl_CSum.Caption), 0)));
end;

// 납입시작일자와 납입만료일자를 구한다.

procedure TGC8600S.SettingPayDate(sRpyCnt: Integer);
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
         + '       AND RPY_CNT = ' + IntToStr(sRpyCnt)
         + ' ) a, '
         + ' (  SELECT LEASE_MGTNO, PY_DTE from GCLERPLT '
         + '     WHERE LEASE_MGTNO = ''' + CDMgtNo.FieldByName('LEASE_MGTNO').AsString + ''' '
         + '       AND RPY_CNT = ' + IntToStr(sRpyCnt - 1)
         + ' ) b '
         + ' WHERE a.LEASE_MGTNO =* b.LEASE_MGTNO ';

      SQLWriter(wADOQuery);

      Open;
      fS_DTE := FieldByName('SDTE').AsString;
      fE_DTE := FieldByName('EDTE').AsString;
      lbl_Date.Caption := '전회차 납입기간:' + fS_DTE + '~' + fE_DTE;
      Close;
   end;
end;

// Enter Key Press

procedure TGC8600S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      // 납입환율
      if TDBEdit(Sender) = DBE_PayRate then
      begin
         DBEdit1.SetFocus;
         Exit;
      end;

      // 외화원금정산금액
      if TDBEdit(Sender) = DBEdit19 then
      begin
         DBGrid1.SelectedIndex := 1;
         DBGrid1.SetFocus;
         Exit;
      end;

      DisplaySumMony;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

// Enter Key Press

procedure TGC8600S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
      begin
         if DBGrid1.SelectedIndex = 1 then
            DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 3
         else
            if DBGrid1.SelectedIndex = 4 then
            DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 2;
      end
      else
      begin
         DBGrid2.SelectedIndex := 1;
         DBGrid2.SetFocus;
      end;
   end;
end;

// 저장

procedure TGC8600S.BitBtnSavClick(Sender: TObject);
var
   i, j: Integer;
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

   try
      ShowWait(112);
      Application.ProcessMessages;

      ds1.OnDataChange := nil;
      if (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Post;
      if (CDSetDET.State in [dsEdit, dsInsert]) then
         CDSetDET.Post;

      // 삭제인 경우에는 계정코드와 금액은 필요없다.
      if Sender = BitBtnAllDel then
      begin
         ACCT_CD[0] := '';
         D_MONY[0] := '0';
         C_MONY[0] := '0';
         wCount := 1;
      end
         // 입력이나 수정인 경우에만 계정코드와 금액을 배열로 넘긴다.
      else
      begin
         // 조흥은행(A)
         if CDMgtNo.FieldByName('BNK_CD').AsString = 'A' then
         begin
            // 메모리를 할당한다.
            wCount := 4;
            ACCT_CD := VarArrayCreate([0, wCount - 1], VarOleStr);
            C_MONY := VarArrayCreate([0, wCount - 1], VarOleStr);
            D_MONY := VarArrayCreate([0, wCount - 1], VarOleStr);
            TEXT := VarArrayCreate([0, wCount - 1], VarOleStr);

            // 계정
            ACCT_CD[0] := '21811';                // 금융기관차입금(조흥은행)
            ACCT_CD[1] := '711311';               // 금융기관이자(조흥은행)
            ACCT_CD[2] := '21610';                // 미지급이자
            ACCT_CD[3] := '11113';                // 보통예금
            // 적요
            TEXT[0] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-원화상환';
            TEXT[1] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-원화이자비용';
            TEXT[2] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-미지급이자 대체';
            TEXT[3] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-대출원리금 납부';
            // 금액
            // 원화상환금액(차변)
            D_MONY[0] := FloatToStr(CDSetDET.FieldByName('MONY').AsFloat);
            C_MONY[0] := '0';
            // 원화이자비용금액(차변)=이자(원화)-미지급이자(원화)
            D_MONY[1] := FloatToStr(CDSetDET.FieldByName('IJA').AsFloat - CDSetDET.FieldByName('NPAY_IJA').AsFloat);
            C_MONY[1] := '0';
            // 미지급이자대체금액(차변)=미지급이자대체(원화)+미지급이자대체(외화)
            D_MONY[2] := FloatToStr(CDSetDET.FieldByName('NPAY_F_IJA').AsFloat + CDSetDET.FieldByName('NPAY_IJA').AsFloat);
            C_MONY[2] := '0';
            // 보통계정금액(대변)
            D_MONY[3] := '0';
            C_MONY[3] := FloatToStr(StrToFloat(DeleteComma(pnl_DSum.Caption)) - StrToFloat(DeleteComma(pnl_CSum.Caption)));
         end
            // OECF
         else
         begin
            // 메모리를 할당한다.
            wCount := 9;
            ACCT_CD := VarArrayCreate([0, wCount - 1], VarOleStr);
            C_MONY := VarArrayCreate([0, wCount - 1], VarOleStr);
            D_MONY := VarArrayCreate([0, wCount - 1], VarOleStr);
            TEXT := VarArrayCreate([0, wCount - 1], VarOleStr);

            ACCT_CD[0] := '21821';                // 외화차입금OECF(KO-40)
            ACCT_CD[1] := '21821';                // 외화차입금OECF(KO-40)
            ACCT_CD[2] := '711321';               // 차관이자OECF(KO-40)
            ACCT_CD[3] := '711321';               // 차관이자OECF(KO-40)
            ACCT_CD[4] := '21610';                // 미지급이자
            ACCT_CD[5] := '514123';               // 기타금융수수료
            ACCT_CD[8] := '11113';                // 보통예금

            // 적요
            TEXT[0] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-외화상환';
            TEXT[1] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-원화상환';
            TEXT[2] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-외화이자비용';
            TEXT[3] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-원화이자비용';
            TEXT[4] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-미지급이자 대체';
            TEXT[5] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-관리수수료';
            TEXT[8] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-차관원리금 납부';

            // 전표금액
            // 외화상환금액
            D_MONY[0] := FloatToStr(CDSetDET.FieldByName('F_MONY').AsFloat);
            C_MONY[0] := '0';
            // 원화상환금액=외화금액*환율
            D_MONY[1] := FloatToStr(CDSetDET.FieldByName('MONY').AsFloat);
            C_MONY[1] := '0';
            // 외화이자-외화미지급이자
            D_MONY[2] := FormatFloat('##0', (CDSetDET.FieldByName('F_IJA').AsFloat - CDSetDET.FieldByName('NPAY_F_IJA').AsFloat));
            C_MONY[2] := '0';
            // 원화이자-원화미지급이자
            D_MONY[3] := FormatFloat('##0', (CDSetDET.FieldByName('IJA').AsFloat - CDSetDET.FieldByName('NPAY_IJA').AsFloat));
            C_MONY[3] := '0';
            // 미지급이자외화+미지급이자원화
            D_MONY[4] := FloatToStr(CDSetDET.FieldByName('NPAY_F_IJA').AsFloat + CDSetDET.FieldByName('NPAY_IJA').AsFloat);
            C_MONY[4] := '0';
            // 관리수수료외화+관리수수료원화
            D_MONY[5] := FloatToStr(CDSetDET.FieldByName('CHG_F_MONY').AsFloat + CDSetDET.FieldByName('CHG_MONY').AsFloat);
            C_MONY[5] := '0';
            // 보통예금=차변금액-대변금액
            D_MONY[8] := '0';
            C_MONY[8] := FormatFloat('##0', (StrToFloat(DeleteComma(pnl_DSum.Caption)) - StrToFloat(DeleteComma(pnl_CSum.Caption))));

            // 전회차상환이자환차손익
            if CDSetDET.FieldByName('IJA_MONY').AsFloat > 0 then
            begin
               TEXT[6] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환이자 환차익';
               ACCT_CD[6] := '61181';
               D_MONY[6] := '0';
               C_MONY[6] := FloatToStr(CDSetDET.FieldByName('IJA_MONY').AsFloat);
            end
            else
            begin
               ACCT_CD[6] := '71181';
               TEXT[6] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환이자 환차손';
               D_MONY[6] := FloatToStr(CDSetDET.FieldByName('IJA_MONY').AsFloat);
               C_MONY[6] := '0';
            end;

            // 전회차상환원금환차손익
            if CDSetDET.FieldByName('CaCAL_PLU1').AsFloat > 0 then
            begin
               TEXT[7] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환원금 환차익';
               ACCT_CD[7] := '61181';
               D_MONY[7] := '0';
               C_MONY[7] := FloatToStr(CDSetDET.FieldByName('CaCAL_PLU1').AsFloat);
            end
            else
            begin
               ACCT_CD[7] := '71181';
               TEXT[7] := CDMgtNo.FieldByName('LEASE_NM').AsString + '-전회차 상환원금 환차손';
               D_MONY[7] := FloatToStr(CDSetDET.FieldByName('CaCAL_MIN1').AsFloat);
               C_MONY[7] := '0';
            end;
         end;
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
         if not GCCmnDMS.CheckingBudRange(VarToStr(COST_UNT), VarToStr(ACCT_CD[i]), '4', ldMoney) then
            Exit;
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
               if not SaveGCOECDEM then
                  Exit;

            finally
               CDSet1.EnableControls;
            end;
         end;

         BItBtnSelClick(Sender);
         MessageDlgTimer('차입금상환 전표처리가 완료되었습니다.');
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

procedure TGC8600S.CDSet1BeforePost(DataSet: TDataSet);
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
      fPAYRATE := CDSet1.FieldByName('PAY_RATE').AsFloat;
   end;

   // 1회차인경우엔 전회차 자료는 입력안해도 된다. (2004-07-28)
   if CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger <= 1 then
      Exit;

   if CDSet1.FieldByName('PY_DTE').AsString = '' then
   begin
      MessageDlg('납입일자를 입력하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('PY_DTE1').AsString = '' then
   begin
      MessageDlg('납입일자를 입력하십시오.', mtInformation, [mbOK], 0);
      DBGrid2.SelectedIndex := 1;
      DBGrid2.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('PY_DTE').AsString < fS_DTE) or
      (CDSet1.FieldByName('PY_DTE').AsString > fE_DTE) then
   begin
      MessageDlg('납입일자를 확인하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;
      Abort;
   end;

   if (CDSet1.FieldByName('PY_DTE1').AsString < fS_DTE) or
      (CDSet1.FieldByName('PY_DTE1').AsString > fE_DTE) then
   begin
      MessageDlg('납입일자를 확인하십시오.', mtInformation, [mbOK], 0);
      DBGrid2.SelectedIndex := 1;
      DBGrid2.SetFocus;
      Abort;
   end;
end;

// 입력된 계약번호를 가져온다.

procedure TGC8600S.LoadLedgerNo;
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
            + ' 		   a.SDTE				           SDTE,	                                    '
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
            + '		    (case ISNULL(b.COUNTS,0) WHEN 0 THEN ''N'' else ''Y'' END)  FLAG    '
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
         Filter := 'LEASE_CLS_CD >= ''5''';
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

// 추가

procedure TGC8600S.BitBtnNewClick(Sender: TObject);
begin
   if (not CDSet1.Active) then
      Exit;

   if CDSet1.Active then
      CDSet1.Append;
   if CDSet1.RecordCount > 0 then
   begin
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SetFocus;
   end
   else
      DBE_AccRate.SetFocus;
end;

// 삭제

procedure TGC8600S.BitBtnDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('선택하신 차입금상환내역을 삭제하시겠습니까 ', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCOECDEM  '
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
   MessageDlg('차입금상환내역 삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
end;

// 전체삭제

procedure TGC8600S.BitBtnAllDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRC: Integer;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if MessageDlg('차입금계정 전표를 삭제하시겠습니까 ?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;

   // 기존자료 삭제시
   if CDSet1.FieldByName('FLAG').AsString <> 'I' then
   begin
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      try
         // 가전표
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCPSLPFT  '
            + '  where REGDTE  = ''' + CDSet1.FieldByName('REGDTE').AsString + ''''
            + '    and SLP_CD	 = ''2'''
            + '    and FIS_DTE = ''' + CDSet1.FieldByName('FIS_DTE').AsString + ''''
            + '    and SEQNO   = ''' + CDSet1.FieldByName('SEQNO').AsString + '''';
         wQuery.ExecSQL;

         // 차입금상환내역
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCOECDEM  '
            + '  where CONTACT_NO = ''' + CDSet1.FieldByName('CONTACT_NO').AsString + ''''
            + '    and FIS_DTE    = ''' + CDSet1.FieldByName('FIS_DTE').AsString + ''''
            + '    and RPY_CNT    = ' + CDSet1.FieldByName('RPY_CNT').AsString;
         wQuery.ExecSQL;

         // 차입금상환상세내역
         wQuery.SQL.Clear;
         wQuery.SQL.Text := ' delete GCOECDET  '
            + '  where CONTACT_NO = ''' + CDSet1.FieldByName('CONTACT_NO').AsString + ''''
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

   MessageDlg('차입금계정 전표 삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
   BitBtnSelClick(Sender);
end;

// 합계금액계산

procedure TGC8600S.ds1DataChange(Sender: TObject; Field: TField);
var
   wAccRate, w_ConvMony, w_ConvMony1: Double;
begin
   if Field = nil then
      Exit;

   // 합계금액
   if (Field = CDSet1CaRPY_IJA) then
      fRpy_IJa := CDSet1.FieldByName('CaRPY_IJA').AsFloat;
   if (Field = CDSet1CaPAY_RATE) then
      fPay_Rate := CDSet1.FieldByName('CaPAY_RATE').AsFloat;
   if (Field = CDSet1CAL_RATE) then
      fCal_Rate := CDSet1.FieldByName('CAL_RATE').AsFloat;
   if (Field = CDSet1CaDif1) then
      fDEF := CDSet1.FieldByName('CaDif1').AsFloat;
   if (Field = CDSet1CAL_MONY) then
      fCal_Mony := CDSet1.FieldByName('CAL_MONY').AsFloat;
   if (Field = CDSet1CaRPY_MONY) then
      fRpy_Mony := CDSet1.FieldByName('CaRPY_MONY').AsFloat;
   if (Field = CDSet1CAL_RATE1) then
      fCal_Rate1 := CDSet1.FieldByName('CAL_RATE1').AsFloat;
   if (Field = CDSet1CaDif2) then
      fDEF1 := CDSet1.FieldByName('CaDif2').AsFloat;
   if (Field = CDSet1CAL_MONY1) then
      fCal_Mony1 := CDSet1.FieldByName('CAL_MONY1').AsFloat;

   // 결산환율변경시 원화금액을 재계산한다.
   if (CDSet1.State in [dsEdit, dsInsert]) then
   begin
      if (Field = CDSet1ACC_RATE) or (Field = CDSet1PAY_RATE) then
      begin
         wAccRate := TO_NUMBER(DBE_PayRate.Text);
         with CDSetDET do
         begin
            Edit;
            FieldByName('F_MONY').Value := FieldByName('F_MONY').AsFloat * wAccRate;
            FieldByName('F_IJA').Value := FieldByName('F_IJA').AsFloat * wAccRate;
            FieldByName('NPAY_F_IJA').Value := FieldByName('NPAY_F_IJA').AsFloat * wAccRate;
            FieldByName('CPAY_F_IJA').Value := FieldByName('CPAY_F_IJA').AsFloat * wAccRate;
            FieldByName('CHG_F_MONY').Value := FieldByName('CHG_F_MONY').AsFloat * wAccRate;
            // 환차손(환차익)금액 = (외화금액*결산환율) - (외화금액*납입환율)
            w_ConvMony := ROUND(CDSetDET.FieldByName('F_MONY').AsFloat * CDSet1.FieldByName('ACC_RATE').AsFloat);
            w_ConvMony1 := ROUND(CDSetDET.FieldByName('F_MONY').AsFloat * CDSet1.FieldByName('PAY_RATE').AsFloat);
            FieldByName('CAL_MONY').Value := w_ConvMony - w_ConvMony1;
         end;
      end;
   end;
end;

procedure TGC8600S.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if FieldByName('RPY_CNT').AsFloat > 0 then
         FieldByName('CaRPY_CNT').AsString := FloatToStr(CDSetCnt.FieldByName('BEF_RPY_CNT').AsFloat) + '회'
      else
         FieldByName('CaRPY_CNT').AsString := '거치' + FloatToStr(CDSetCnt.FieldByName('BEF_RPY_CNT').AsFloat * (-1)) + '회';

      FieldByName('CaPAY_RATE').Value := CDSetRate.FieldByName('PAY_RATE').AsFloat;
      FieldByName('CaRPY_IJA').Value := CDSetCnt.FieldByName('BEF_RPY_IJA').AsFloat;
      FieldByName('CaRPY_MONY').Value := CDSetCnt.FieldByName('BEF_RPY_PRINCP').AsFloat;
      // 환율차(원금)
      FieldByName('CaDif1').AsFloat := CDSet1.FieldByName('CaPAY_RATE').AsFloat -
         CDSet1.FieldByName('CAL_RATE').AsFloat;
      FieldByName('CaDif2').AsFloat := CDSet1.FieldByName('CaPAY_RATE').AsFloat -
         CDSet1.FieldByName('CAL_RATE1').AsFloat;
   end;
   GetSumMony;
   DisplaySumMony;
end;

// 신규레코드생성

procedure TGC8600S.CDSet1NewRecord(DataSet: TDataSet);
begin
   fPay_Rate := 0;
   fRPY_Ija := 0;
   fCal_Rate := 0;
   fCal_Mony := 0;
   fRPY_Mony := 0;
   fCal_Rate1 := 0;
   fCal_Mony1 := 0;
   CDSet1.FieldByName('FLAG').AsString := 'I';
   CDSet1.FieldByName('CONTACT_NO').AsString := Cbo_LedgerNo.Text;
   CDSet1.FieldByName('BNK_CD').AsString := CDMgtNo.FieldByName('BNK_CD').AsString;
   CDSet1.FieldByName('RPY_CNT').AsInteger := CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger;
   // 지출예정일자,등록일자,일련번호,결산환율,적용환율
   CDSet1.FieldByName('FIS_DTE').AsString := fFIS_DTE;
   CDSet1.FieldByName('REGDTE').AsString := fREGDTE;
   CDSet1.FieldByName('SEQNO').AsString := fSEQNO;
   CDSet1.FieldByName('ACC_RATE').AsFloat := fACCRATE;
   CDSet1.FieldByName('PAY_RATE').AsFloat := fPAYRATE;
end;

// 금액의 합계를 구한다.

procedure TGC8600S.GetSumMony;
var
   bBookMark: TBookMark;
begin
   if not CDSet1.ACtive then
      Exit;

   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
   begin
      fRpy_ISum := fRpy_ISum + CDSet1.FieldByName('CaRPY_IJA').AsFloat - fRpy_IJa;
      fPay_Sum := fPay_Sum + CDSet1.FieldByName('CaPAY_RATE').AsFloat - fPay_Rate;
      fCal_Sum := fCal_Sum + CDSet1.FieldByName('CAL_RATE').AsFloat - fCal_Rate;
      fDEF_Sum := fDEF_Sum + CDSet1.FieldByName('CaDif1').AsFloat - fDEF;
      fCal_MSum := fCal_MSum + CDSet1.FieldByName('CAL_MONY').AsFloat - fCal_Mony;
      fRpy_MSum := fRpy_MSum + CDSet1.FieldByName('CaRPY_MONY').AsFloat - fRpy_Mony;
      fCal_Sum1 := fCal_Sum1 + CDSet1.FieldByName('CAL_RATE1').AsFloat - fCal_Rate1;
      fDEF_Sum1 := fDEF_Sum1 + CDSet1.FieldByName('CaDif2').AsFloat - fDEF1;
      fCal_MSum1 := fCal_MSum1 + CDSet1.FieldByName('CAL_MONY1').AsFloat - fCal_Mony1;
   end;

   // Display
   Pnl_RpyIja.Caption := FormatFloat('#,##0', fRpy_ISum);
   Pnl_PayRate.Caption := FormatFloat('#,##0', fPay_Sum);
   Pnl_CalRate.Caption := FormatFloat('#,##0', fCal_Sum);
   Pnl_RateDiff.Caption := FormatFloat('#,##0', fDEF_Sum);
   Pnl_CalMony.Caption := FormatFloat('#,##0', fCal_MSum);
   Pnl_RpyMony.Caption := FormatFloat('#,##0', fRpy_MSum);
   Pnl_PayRate1.Caption := FormatFloat('#,##0', fPay_Sum);
   Pnl_CalRate1.Caption := FormatFloat('#,##0', fCal_Sum1);
   Pnl_RateDiff1.Caption := FormatFloat('#,##0', fDEF_Sum1);
   Pnl_CalMony1.Caption := FormatFloat('#,##0', fCal_MSum1);

   fRpy_IJa := CDSet1.FieldByName('CaRPY_IJA').AsFloat;
   fPay_Rate := CDSet1.FieldByName('CaPAY_RATE').AsFloat;
   fCal_Rate := CDSet1.FieldByName('CAL_RATE').AsFloat;
   fDEF := CDSet1.FieldByName('CaDif1').AsFloat;
   fCal_Mony := CDSet1.FieldByName('CAL_MONY').AsFloat;
   fRpy_Mony := CDSet1.FieldByName('CaRPY_MONY').AsFloat;
   fCal_Rate1 := CDSet1.FieldByName('CAL_RATE1').AsFloat;
   fDEF1 := CDSet1.FieldByName('CaDif2').AsFloat;
   fCal_Mony1 := CDSet1.FieldByName('CAL_MONY1').AsFloat;

   // 조회할 때도 금액을 계산한다.
   if CDSet1.State = dsBrowse then
   begin
      bBookMark := CDSet1.GetBookmark;
      CDSet1.DisableControls;

      fRpy_ISum := 0;
      fPay_Sum := 0;
      fCal_Sum := 0;
      fDEF_Sum := 0;
      fCal_MSum := 0;
      fRpy_MSum := 0;
      fCal_Sum1 := 0;
      fDEF_Sum1 := 0;
      fCal_MSum1 := 0;

      CDSet1.First;
      while not CDSet1.EOF do
      begin
         fRpy_ISum := fRpy_ISum + CDSet1.FieldByName('CaRPY_IJA').AsFloat;
         fPay_Sum := fPay_Sum + CDSet1.FieldByName('CaPAY_RATE').AsFloat;
         fCal_Sum := fCal_Sum + CDSet1.FieldByName('CAL_RATE').AsFloat;
         fDEF_Sum := fDEF_Sum + CDSet1.FieldByName('CaDif1').AsFloat;
         fCal_MSum := fCal_MSum + CDSet1.FieldByName('CAL_MONY').AsFloat;
         fRpy_MSum := fRpy_MSum + CDSet1.FieldByName('CaRPY_MONY').AsFloat;
         fCal_Sum1 := fCal_Sum1 + CDSet1.FieldByName('CAL_RATE1').AsFloat;
         fDEF_Sum1 := fDEF_Sum1 + CDSet1.FieldByName('CaDif2').AsFloat;
         fCal_MSum1 := fCal_MSum1 + CDSet1.FieldByName('CAL_MONY1').AsFloat;
         CDSet1.Next;
      end;

      // Display Panel
      Pnl_RpyIja.Caption := FormatFloat('#,##0', fRpy_ISum);
      Pnl_PayRate.Caption := FormatFloat('#,##0', fPay_Sum);
      Pnl_CalRate.Caption := FormatFloat('#,##0', fCal_Sum);
      Pnl_RateDiff.Caption := FormatFloat('#,##0', fDEF_Sum);
      Pnl_CalMony.Caption := FormatFloat('#,##0', fCal_MSum);
      Pnl_RpyMony.Caption := FormatFloat('#,##0', fRpy_MSum);
      Pnl_PayRate1.Caption := FormatFloat('#,##0', fPay_Sum);
      Pnl_CalRate1.Caption := FormatFloat('#,##0', fCal_Sum1);
      Pnl_RateDiff1.Caption := FormatFloat('#,##0', fDEF_Sum1);
      Pnl_CalMony1.Caption := FormatFloat('#,##0', fCal_MSum1);

      CDSet1.EnableControls;
      CDSet1.GotoBookMark(bBookMark);
   end;

   // 외화이자정산금액, 외화원금정산금액을 구한다.
   if CDSetDET.State in [dsEdit, dsInsert] then
   begin
      CDSetDET.FieldByName('IJA_MONY').AsFloat := ROUND(fCal_MSum);
      CDSetDET.FieldByName('CAL_MONY1').AsFloat := ROUND(fCal_MSum1);
   end;
end;

procedure TGC8600S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid2.SelectedIndex) < (DBGrid2.Columns.Count - 1) then
      begin
         if DBGrid2.SelectedIndex = 1 then
            DBGrid2.SelectedIndex := DBGrid2.SelectedIndex + 3
         else
            if DBGrid2.SelectedIndex = 4 then
            DBGrid2.SelectedIndex := DBGrid2.SelectedIndex + 2;
      end
      else
      begin
         DBGrid1.SelectedIndex := 1;
         DBGrid1.SetFocus;
         if CDSet1.FindLast then
            CDSet1.Append
         else
            CDSet1.Next;
      end;
   end;
end;

// 납입일자를 체크한다.

procedure TGC8600S.DBGrid1ColExit(Sender: TObject);
begin
   if (Sender as TDBGrid).SelectedIndex = 1 then
   begin
      if CDSet1.FieldByName('PY_DTE').AsString = '' then
         Exit;
      if (CDSet1.FieldByName('PY_DTE').AsString < fS_DTE) or
         (CDSet1.FieldByName('PY_DTE').AsString > fE_DTE) then
      begin
         MessageDlg('납입일자를 확인하십시오.', mtInformation, [mbOK], 0);
         (Sender as TDBGrid).SelectedIndex := 1;
         (Sender as TDBGrid).SetFocus;
         Abort;
      end;
   end;
   if (Sender as TDBGrid).SelectedIndex = 4 then
   begin
      // 정산금액 = 전회차상환이자 * (납입환율-정산환율)
      CDSet1.FieldByName('CAL_MONY').Value := CDSet1.FieldByName('CaRPY_IJA').AsFloat *
         CDSet1.FieldByName('CaDif1').AsFloat;
   end;
end;

procedure TGC8600S.DBGrid2ColExit(Sender: TObject);
begin
   if (Sender as TDBGrid).SelectedIndex = 1 then
   begin
      if CDSet1.FieldByName('PY_DTE1').AsString = '' then
         Exit;
      if (CDSet1.FieldByName('PY_DTE1').AsString < fS_DTE) or
         (CDSet1.FieldByName('PY_DTE1').AsString > fE_DTE) then
      begin
         MessageDlg('납입일자를 확인하십시오.', mtInformation, [mbOK], 0);
         (Sender as TDBGrid).SelectedIndex := 1;
         (Sender as TDBGrid).SetFocus;
         Abort;
      end;
   end;
   if (Sender as TDBGrid).SelectedIndex = 4 then
   begin
      // 정산금액 = 전회차상환이자 * (납입환율-정산환율)
      CDSet1.FieldByName('CAL_MONY1').Value := CDSet1.FieldByName('CaRPY_MONY').AsFloat *
         CDSet1.FieldByName('CaDif2').AsFloat;
   end;
end;

// 소계항목을 표시한다.

procedure TGC8600S.CDSetDETCalcFields(DataSet: TDataSet);
begin
   with CDSetDET do
   begin
      // 소계
      FieldByName('CaF_SUM').AsFloat := ROUND(
         FieldByName('F_MONY').AsFloat +
         FieldByName('F_IJA').AsFloat +
         FieldByName('NPAY_F_IJA').AsFloat +
         FieldByName('CPAY_F_IJA').AsFloat +
         FieldByName('CHG_F_MONY').AsFloat);
      FieldByName('CaSUM').AsFloat := ROUND(
         FieldByName('MONY').AsFloat +
         FieldByName('IJA').AsFloat +
         FieldByName('NPAY_IJA').AsFloat +
         FieldByName('CPAY_IJA').AsFloat +
         FieldByName('CHG_MONY').AsFloat);
      // 합계
      FieldByName('CaTOTAL').AsFloat := ROUND(
         FieldByName('CaSUM').AsFloat +
         FieldByName('CAL_MONY').AsFloat +
         FieldByName('IJA_MONY').AsFloat +
         FieldByName('CAL_MONY1').AsFloat);

      // 환차손(환차익)금액 = (외화*결산환율) - (외화*적용환율)
      if (FieldByName('CAL_MONY').AsFloat > 0) then
      begin
         FieldByName('CaCAL_MIN').Value := '0';
         FieldByName('CaCAL_PLU').Value := FormatFloat('###,##0', (FieldByName('CAL_MONY').AsFloat));
      end
      else
      begin
         FieldByName('CaCAL_PLU').Value := '0';
         FieldByName('CaCAL_MIN').Value := FormatFloat('###,##0', (FieldByName('CAL_MONY').AsFloat) * (-1));
      end;

      // 외화원금정산금액
      if (FieldByName('CAL_MONY1').AsFloat > 0) then
      begin
         FieldByName('CaCAL_MIN1').Value := '0';
         FieldByName('CaCAL_PLU1').Value := FormatFloat('###,##0', (FieldByName('CAL_MONY1').AsFloat));
      end
      else
      begin
         FieldByName('CaCAL_PLU1').Value := '0';
         FieldByName('CaCAL_MIN1').Value := FormatFloat('###,##0', (FieldByName('CAL_MONY1').AsFloat) * (-1));
      end;
   end;
end;

// 외화금액변경시 원화금액계산

procedure TGC8600S.DBEdit1Exit(Sender: TObject);
var
   w_ConvMony, w_ConvMony1: Double;
begin
   // 외화원금이 있고 수정이나 입력상태일 경우에만 계산해준다.
   if (CDSetDET.State in [dsEdit, dsInsert]) and (CDSetDET.FieldByName('F_MONY').AsFloat > 0) then
   begin
      CDSetDET.FieldByName('F_MONY').AsFloat := ROUND(CDSetDET.FieldByName('F_MONY').AsFloat * TO_NUMBER(DBE_AccRate.Text));
      // 환차손(환차익)금액 = (외화금액*결산환율) - (외화금액*납입환율)
      w_ConvMony := ROUND(CDSetDET.FieldByName('F_MONY').AsFloat * CDSet1.FieldByName('ACC_RATE').AsFloat);
      w_ConvMony1 := ROUND(CDSetDET.FieldByName('F_MONY').AsFloat * CDSet1.FieldByName('PAY_RATE').AsFloat);
      CDSetDET.FieldByName('CAL_MONY').Value := w_ConvMony - w_ConvMony1;
   end;
end;

procedure TGC8600S.DBEdit2Exit(Sender: TObject);
begin
   if (CDSetDET.State in [dsEdit, dsInsert]) and (CDSetDET.FieldByName('F_IJA').AsFloat > 0) then
      CDSetDET.FieldByName('F_IJA').AsFloat := ROUND(CDSetDET.FieldByName('F_IJA').AsFloat * TO_NUMBER(DBE_PayRate.Text));
end;

procedure TGC8600S.DBEdit3Exit(Sender: TObject);
begin
   if (CDSetDET.State in [dsEdit, dsInsert]) and (CDSetDET.FieldByName('NPAY_F_IJA').AsFloat > 0) then
      CDSetDET.FieldByName('NPAY_F_IJA').AsFloat := ROUND(CDSetDET.FieldByName('NPAY_F_IJA').AsFloat * TO_NUMBER(DBE_AccRate.Text));
end;

procedure TGC8600S.DBEdit4Exit(Sender: TObject);
begin
   if (CDSetDET.State in [dsEdit, dsInsert]) and (CDSetDET.FieldByName('CPAY_F_IJA').AsFloat > 0) then
      CDSetDET.FieldByName('CPAY_F_IJA').AsFloat := ROUND(CDSetDET.FieldByName('CPAY_F_IJA').AsFloat * TO_NUMBER(DBE_AccRate.Text));
end;

procedure TGC8600S.DBEdit5Exit(Sender: TObject);
begin
   if (CDSetDET.State in [dsEdit, dsInsert]) and (CDSetDET.FieldByName('CHG_F_MONY').AsFloat > 0) then
      CDSetDET.FieldByName('CHG_F_MONY').AsFloat := ROUND(CDSetDET.FieldByName('CHG_F_MONY').AsFloat * TO_NUMBER(DBE_AccRate.Text));
end;

// 리스상환내역 저장

function TGC8600S.SaveGCOECDEM: Boolean;
var
   wQuery: TADOQuery;
   wRc: Integer;
   wExist: Integer;
begin
   Result := False;
   wExist := 0;

   try
      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      with CDSet1 do
      begin
         First;

         while not EOF do
         begin
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' SELECT COUNT(1) FROM GCOECDEM '
               + '  WHERE CONTACT_NO = rtrim(''' + FieldByName('CONTACT_NO').AsString + ''')'
               + '    AND RPY_CNT    = ' + IntToStr(FieldByName('RPY_CNT').AsInteger)
               + '    AND FIS_DTE    = rtrim(''' + FieldByName('FIS_DTE').AsString + ''')';
            wQuery.Open;
            wExist := wQuery.Fields[0].AsInteger;

            wQuery.SQL.Clear;
            if wExist = 0 then
            begin
               wQuery.SQL.Text := ' insert into GCOECDEM '
                  + '(   CONTACT_NO        '
                  + '  , RPY_CNT           '
                  + '  , FIS_DTE           '
                  + '  , SEQ               '
                  + '  , SLP_NO            '
                  + '  , BNK_CD            '
                  + '  , COST_UNT          '
                  + '  , ACC_RATE          '
                  + '  , PAY_RATE          '
                  + '  , PY_DTE            '
                  + '  , RPY_IJA           '
                  + '  , CAL_RATE          '
                  + '  , CAL_MONY          '
                  + '  , REMK              '
                  + '  , PY_DTE1           '
                  + '  , RPY_MONY          '
                  + '  , CAL_RATE1         '
                  + '  , CAL_MONY1         '
                  + '  , REMK1             '
                  + '  , REG_USR           '
                  + '  , REGDTE            '
                  + ' )                    '
                  + ' select               '
                  + '        rtrim(''' + FieldByName('CONTACT_NO').AsString + ''')      '
                  + '      , ' + FieldByName('RPY_CNT').AsString
                  + '      , rtrim(''' + FieldByName('FIS_DTE').AsString + ''')      '
                  + '      , ISNULL(MAX(' + IntToStr(FieldByName('SEQ').AsInteger) + '),0) + 1 '
                  + '      , rtrim(''' + FieldByName('SLP_NO').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('BNK_CD').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('COST_UNT').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('ACC_RATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('PAY_RATE').AsString, 0))
                  + '      , rtrim(''' + FieldByName('PY_DTE').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('RPY_IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CAL_RATE').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY').AsString, 0))
                  + '      , rtrim(''' + FieldByName('REMK').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('PY_DTE1').AsString + ''')     '
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('RPY_MONY').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CAL_RATE1').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY1').AsString, 0))
                  + '      , rtrim(''' + FieldByName('REMK1').AsString + ''')     '
                  + '      , rtrim(''' + FieldByName('REG_USR').AsString + ''')     '
                  + '      , rtrim(''' + gSysDate + ''')     '
                  + ' from GCOECDEM                                                        '
                  + 'where CONTACT_NO = rtrim(''' + FieldByName('CONTACT_NO').AsString + ''')'
                  + '  and RPY_CNT    = ' + IntToStr(FieldByName('RPY_CNT').AsInteger)
                  + '  and FIS_DTE    = rtrim(''' + FieldByName('FIS_DTE').AsString + ''')';
               wQuery.ExecSQL;
            end
            else
            begin
               wQuery.SQL.Text := ' update GCOECDEM  '
                  + '    set BNK_CD     =  rtrim(''' + FieldByName('BNK_CD').AsString + ''') '
                  + '      , COST_UNT   =  rtrim(''' + FieldByName('COST_UNT').AsString + ''') '
                  + '      , ACC_RATE   =  ' + FloatToStr(StrToFloatDef(FieldByName('ACC_RATE').AsString, 0))
                  + '      , PAY_RATE   =  ' + FloatToStr(StrToFloatDef(FieldByName('PAY_RATE').AsString, 0))
                  + '      , PY_DTE     =  rtrim(''' + FieldByName('PY_DTE').AsString + ''') '
                  + '      , RPY_IJA    =  ' + FloatToStr(StrToFloatDef(FieldByName('RPY_IJA').AsString, 0))
                  + '      , CAL_RATE   =  ' + FloatToStr(StrToFloatDef(FieldByName('CAL_RATE').AsString, 0))
                  + '      , CAL_MONY   =  ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY').AsString, 0))
                  + '      , REMK       =  rtrim(''' + FieldByName('REMK').AsString + ''') '
                  + '      , PY_DTE1    =  rtrim(''' + FieldByName('PY_DTE1').AsString + ''') '
                  + '      , RPY_MONY   =  ' + FloatToStr(StrToFloatDef(FieldByName('RPY_MONY').AsString, 0))
                  + '      , CAL_RATE1  =  ' + FloatToStr(StrToFloatDef(FieldByName('CAL_RATE1').AsString, 0))
                  + '      , CAL_MONY1  =  ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY1').AsString, 0))
                  + '      , REMK1      =  rtrim(''' + FieldByName('REMK1').AsString + ''') '
                  + '      , REG_USR    =  rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '      , REGDTE     =  ''' + gSysDate + ''' '
                  + '  where CONTACT_NO =  rtrim(''' + FieldByName('CONTACT_NO').AsString + ''') '
                  + '    and RPY_CNT    =  ' + FieldByName('RPY_CNT').AsString
                  + '    and FIS_DTE    =  rtrim(''' + FieldByName('FIS_DTE').AsString + ''') '
                  + '    and SLP_NO     =  rtrim(''' + FieldByName('SLP_NO').AsString + ''') ';
               wQuery.ExecSQL;
            end;

            Next;
         end;
      end;

      with CDSetDET do
      begin
         First;

         while not EOF do
         begin
            wQuery.SQL.Clear;
            if FieldByName('FLAG').AsString = 'I' then
            begin
               wQuery.SQL.Text := ' insert into GCOECDET       '
                  + '(   CONTACT_NO              '
                  + '  , RPY_CNT                 '
                  + '  , MONY                    '
                  + '  , F_MONY                  '
                  + '  , IJA                     '
                  + '  , F_IJA                   '
                  + '  , NPAY_IJA                '
                  + '  , NPAY_F_IJA              '
                  + '  , CPAY_IJA                '
                  + '  , CPAY_F_IJA              '
                  + '  , CHG_MONY                '
                  + '  , CHG_F_MONY              '
                  + '  , CAL_MONY                '
                  + '  , IJA_MONY                '
                  + '  , CAL_MONY1               '
                  + '  , REG_USR                 '
                  + '  , REGDTE                  '
                  + ' )                          '
                  + ' VALUES                     '
                  + ' (      rtrim(''' + FieldByName('CONTACT_NO').AsString + ''') '
                  + '      , ' + IntToStr(FieldByName('RPY_CNT').AsInteger)
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('MONY').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_MONY').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('NPAY_IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('NPAY_F_IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CPAY_IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CPAY_F_IJA').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CHG_MONY').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CHG_F_MONY').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('IJA_MONY').AsString, 0))
                  + '      , ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY1').AsString, 0))
                  + '      , rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '      ,       ''' + gSysDate + ''') ';

               wQuery.ExecSQL;
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               wQuery.SQL.Text := ' update GCOECDET  '
                  + '    set MONY        =  ' + FloatToStr(StrToFloatDef(FieldByName('MONY').AsString, 0))
                  + '      , F_MONY      =  ' + FloatToStr(StrToFloatDef(FieldByName('F_MONY').AsString, 0))
                  + '      , IJA         =  ' + FloatToStr(StrToFloatDef(FieldByName('IJA').AsString, 0))
                  + '      , F_IJA       =  ' + FloatToStr(StrToFloatDef(FieldByName('F_IJA').AsString, 0))
                  + '      , NPAY_IJA    =  ' + FloatToStr(StrToFloatDef(FieldByName('NPAY_IJA').AsString, 0))
                  + '      , NPAY_F_IJA  =  ' + FloatToStr(StrToFloatDef(FieldByName('NPAY_F_IJA').AsString, 0))
                  + '      , CPAY_IJA    =  ' + FloatToStr(StrToFloatDef(FieldByName('CPAY_IJA').AsString, 0))
                  + '      , CPAY_F_IJA  =  ' + FloatToStr(StrToFloatDef(FieldByName('CPAY_F_IJA').AsString, 0))
                  + '      , CHG_MONY    =  ' + FloatToStr(StrToFloatDef(FieldByName('CHG_MONY').AsString, 0))
                  + '      , CHG_F_MONY  =  ' + FloatToStr(StrToFloatDef(FieldByName('CHG_F_MONY').AsString, 0))
                  + '      , CAL_MONY    =  ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY').AsString, 0))
                  + '      , IJA_MONY    =  ' + FloatToStr(StrToFloatDef(FieldByName('IJA_MONY').AsString, 0))
                  + '      , CAL_MONY1   =  ' + FloatToStr(StrToFloatDef(FieldByName('CAL_MONY1').AsString, 0))
                  + '      , REGDTE      =  ''' + gSysDate + ''' '
                  + '      , REG_USR     =  rtrim(''' + FieldByName('REG_USR').AsString + ''') '
                  + '  where CONTACT_NO  =  rtrim(''' + FieldByName('CONTACT_NO').AsString + ''') '
                  + '    and RPY_CNT     =  ' + IntToStr(FieldByName('RPY_CNT').AsInteger);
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

procedure TGC8600S.CDSetDETNewRecord(DataSet: TDataSet);
begin
   CDSetDET.FieldByName('CONTACT_NO').AsString := Cbo_LedgerNo.Text;
   CDSetDET.FieldByName('RPY_CNT').AsInteger := CDSetCnt.FieldByName('NOW_RPY_CNT').AsInteger;
   CDSetDET.FieldByName('FLAG').AsString := 'I';
end;

procedure TGC8600S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC8600S.CDSetDETAfterEdit(DataSet: TDataSet);
begin
   if CDSetDET.FieldByName('FLAG').AsString = ' ' then
      CDSetDET.FieldByName('FLAG').AsString := 'U';
end;

procedure TGC8600S.Edt_CostUntCDChange(Sender: TObject);
begin
   DBLCBoxCU1.KeyValue := Edt_CostUntCD.Text;
end;

procedure TGC8600S.DBLCBoxCU1Click(Sender: TObject);
begin
   Edt_CostUntCD.Text := DBLCBoxCU1.KeyValue;
end;

end.
