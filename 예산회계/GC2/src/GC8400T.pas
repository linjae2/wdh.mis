unit GC8400T;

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
   StdCtrls,
   ExtCtrls,
   Db,
   DBClient,
   Buttons,
   Mask,
   DBCtrls,
   Grids,
   DBGrids,
   ComCtrls,
   Variants,
   ADODB;

type
   TGC8400S = class(TForm)
      p1: TPanel;
      Panel3: TPanel;
      BitBtnSav: TBitBtn;
      BitBtnEnd: TBitBtn;
      Pnl_KeyArea: TPanel;
      DS1: TDataSource;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      Label2: TLabel;
      Timer1: TTimer;
      dsAC: TDataSource;
      BitBtnPri: TBitBtn;
      DS3: TDataSource;
      Label4: TLabel;
      Label24: TLabel;
      Label30: TLabel;
      DBGrid1: TDBGrid;
      BitBtnReg: TBitBtn;
      Pnl_DataArea: TPanel;
      Label9: TLabel;
      Label11: TLabel;
      Label12: TLabel;
      Label8: TLabel;
      Label7: TLabel;
      Label6: TLabel;
      Label10: TLabel;
      lbl_ContactNo: TLabel;
      Label18: TLabel;
      Dbe_ContactNo: TDBEdit;
      DBE_ContSDte: TDBEdit;
      DBE_ContEDte: TDBEdit;
      DBE_Vendor: TDBEdit;
      DBLC_Vendor: TDBLookupComboBox;
      DBE_ContMony: TDBEdit;
      Rg_SumCd: TRadioGroup;
      Dbe_SubmSDte: TDBEdit;
      Dbe_SubmEDte: TDBEdit;
      Dbe_SubmMony: TDBEdit;
      DBGrid2: TDBGrid;
      Panel4: TPanel;
      Label3: TLabel;
      Label29: TLabel;
      Label19: TLabel;
      pnl_RegDte: TPanel;
      pnlSEQNO: TPanel;
      DBE_DeptCd: TDBEdit;
      DBLCDeptCd: TDBLookupComboBox;
      Label22: TLabel;
      Label25: TLabel;
      DTP_FisDte: TDateTimePicker;
      DBE_CostUnt: TDBEdit;
      DBLCCostUnt: TDBLookupComboBox;
      Label5: TLabel;
      Label1: TLabel;
      pnl_Hospi: TPanel;
      pnl_Dept: TPanel;
      DSCU: TDataSource;
      BitBtnAllDel: TBitBtn;
      Med_StNo: TMaskEdit;
      Med_EdNo: TMaskEdit;
      cbo_SlpActCd: TComboBox;
      Edt_COSTUNT: TEdit;
      DBLCCU: TDBLookupComboBox;
      RBtnReg: TRadioButton;
      RBtnFis: TRadioButton;
      Dtp_Start: TDateTimePicker;
      Dtp_End: TDateTimePicker;
      BitBtnSel: TBitBtn;
      Panel5: TPanel;
      Label13: TLabel;
      pnl_DSum: TPanel;
      Pnl_CSum: TPanel;
      Label23: TLabel;
      DBLC_Hospi: TDBLookupComboBox;
      CDSet3: TADOQuery;
      CDSet3DEPT_CD: TStringField;
      CDSet3FIS_DTE: TStringField;
      CDSet3REGDTE: TStringField;
      CDSet3SLP_CD: TStringField;
      CDSet3SLP_ACT_CD: TStringField;
      CDSet3SEQNO: TStringField;
      CDSet3FUNDS_KND_CD: TStringField;
      CDSet3TITLE: TStringField;
      CDSet3D_SUM: TBCDField;
      CDSet3C_SUM: TBCDField;
      CDSet3VENDOR: TStringField;
      CDSet3c_DEPT: TStringField;
      CDSet3c_MONEY: TStringField;
      CDSet3c_SheetNo: TStringField;
      CDSet3c_TITLE: TStringField;
      CDSet3LuDEPT_CD: TStringField;
      CDSet3LuFKC: TStringField;
      CDSet3LuSLP_CD: TStringField;
      CDSet3CaSAC: TStringField;
      CDSet3LuSAC: TStringField;
      CDSetAC: TADOQuery;
      CDSetCU: TADOQuery;
      CDSetDelta: TADOQuery;
      CDSet1: TADOQuery;
      CDSet1FLAG: TStringField;
      CDSet1OLD_HOSPI: TStringField;
      CDSet1OLD_ACCT_CD: TStringField;
      CDSet1OLD_VENDOR_CD: TStringField;
      CDSet1OLD_SEQNO: TStringField;
      CDSet1OLD_CONT_SDTE: TStringField;
      CDSet1OLD_CONT_EDTE: TStringField;
      CDSet1OLD_DEPT_CD: TStringField;
      CDSet1CaSUBMIT_CD: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1S_SEQNO: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1MGTNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1C_MONY: TBCDField;
      CDSet1D_MONY: TBCDField;
      CDSet1COST_UNT: TStringField;
      CDSet1DET_REQ_NO: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1CONTACT_NO: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1TEXT: TStringField;
      CDSet1CONT_SDTE: TStringField;
      CDSet1CONT_EDTE: TStringField;
      CDSet1SUBMIT_CD: TStringField;
      CDSet1SUBM_SDTE: TStringField;
      CDSet1SUBM_EDTE: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1SUBM_MONY: TBCDField;
      CDSet1CONT_MONY: TBCDField;
      CDSet1BASE_MONY: TBCDField;
      CDSet1LST_MONY: TBCDField;
      CDSet1JAN_MONY: TBCDField;
      CDSet1FEB_MONY: TBCDField;
      CDSet1MAR_MONY: TBCDField;
      CDSet1APR_MONY: TBCDField;
      CDSet1MAY_MONY: TBCDField;
      CDSet1JUN_MONY: TBCDField;
      CDSet1JUL_MONY: TBCDField;
      CDSet1AUG_MONY: TBCDField;
      CDSet1SEP_MONY: TBCDField;
      CDSet1OCT_MONY: TBCDField;
      CDSet1NOV_MONY: TBCDField;
      CDSet1DEC_MONY: TBCDField;
      CDSet1REGUSR: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1CaRowNo: TIntegerField;
      CDSet1LuHOSPI1: TStringField;
      CDSet3PRESI: TStringField;
      CDSet1R_SEQNO: TIntegerField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure Rg_SumCdClick(Sender: TObject);
      procedure BitBtnSavClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DateKeyPress(Sender: TObject; var Key: Char);
      procedure Dbe_TextKeyPress(Sender: TObject; var Key: Char);
      procedure DBGrid1CellClick(Column: TColumn);
      procedure BitBtnSelClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure Timer1Timer(Sender: TObject);
      procedure Edt_COSTUNTChange(Sender: TObject);
      procedure DBLCCUClick(Sender: TObject);
      procedure DBE_CostUntChange(Sender: TObject);
      procedure DBLCCostUntClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure BitBtnPriClick(Sender: TObject);
      procedure DS3DataChange(Sender: TObject; Field: TField);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure BitBtnRegClick(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure DBLC_VendorClick(Sender: TObject);
      procedure DBE_VendorChange(Sender: TObject);
      procedure DTP_FisDteChange(Sender: TObject);
      procedure CDSet3CalcFields(DataSet: TDataSet);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtnAllDelClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure DBGrid1ColExit(Sender: TObject);
   private
      rv: Integer;
      wMsg: string;
      procedure GetSlipSum(Sender: TObject);      // 차대변금액합계
      function InputValueCheck: Boolean;          // 필수입력값체크
      procedure CalcSUBM_MONTH(sSDTE, sEDTE: string); // 납입금액계산
      procedure CheckEnabled(wSlpActCd: string);  // 회계처리단계체크
      function SettingCDMony: Boolean;            // 전표생성시 차/대금액 일치
   public
      fList, fAList: TStringList;
   end;

var
   GC8400S: TGC8400S;

implementation

uses GCCommon,
   mUtils,
   GCCMNDMT,
   GC8400T1,
   GC8000T,
   gca_p_50;

// 비용계정
const
   fCnt = 12;
   fMONTH: array[1..fCnt] of string = ('JAN_MONY', 'FEB_MONY', 'MAR_MONY',
      'APR_MONY', 'MAY_MONY', 'JUN_MONY',
      'JUL_MONY', 'AUG_MONY', 'SEP_MONY',
      'OCT_MONY', 'NOV_MONY', 'DEC_MONY');
   fMARK: array[1..fCnt] of string = ('JAN_MARK', 'FEB_MARK', 'MAR_MARK',
      'APR_MARK', 'MAY_MARK', 'JUN_MARK',
      'JUL_MARK', 'AUG_MARK', 'SEP_MARK',
      'OCT_MARK', 'NOV_MARK', 'DEC_MARK');
var
   fD_MONY, fD_SUM, fC_MONY, fC_SUM: Extended;
   iLastRowNo: Integer;
   sTITLE, sVENDOR: string;
   sSEQNO, sREGDTE, sCOST_UNT: string;

   fDelCount: Integer = 0;
   fLstMONY: Extended = 0;
   fCONTMONY: Extended = 0;
   fEDTE: string = '';
   fHOSPI: string = '';
   fREGDTE: string = '';
   fCONTNO: string = '';
   fVENDOR: string = '';
   fACCT_CD: string = '';
   fCOSTUNT: string = '';
   fCONTSDTE: string = '';
   fCONTEDTE: string = '';
   fSUBMSDTE: string = '';
   fSUBMEDTE: string = '';
   fSUBMITCD: string = '';

   {$R *.DFM}

procedure TGC8400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8400S.FormCreate(Sender: TObject);
begin
   // 공통코드오픈
   with GCCmnDMS do
   begin
      //부서코드
      CDSetCU.Close;
      CDSetCU.Open;
      //부서코드
      CDSetCU1.Close;
      CDSetCU1.Open;
      //거래처코드
      CDSetVC.Close;
      CDSetVC.Open;
      // 자금종류코드
      CDSet01.Close;
      CDSet01.Open;
      // 전표처리단계코드
      CDSet04.Close;
      CDSet04.Open;
      // 전표구분코드
      CDSet06.Close;
      CDSet06.Open;
      // 사업장코드
      CDSet07.Close;
      CDSet07.Open;
      // 금융기관코드
      CDSet08.Close;
      CDSet08.Open;
   end;

   rv := 0;
   wMsg := '';

   //경과비용계정만 조회한다.
   // 계정코드테이블 조회
   CDSetAC.Close;
   CDSetAC.Open;

   // 신청부서를 전체 책임회계단위로 선택할 수 있게 수정 (2005-01-04)
   CDSetCU.Clone(GCCmnDMS.CDSetCU1);

   // 부서세팅.
   Pnl_Hospi.Caption := gUserHospiNm;
   Pnl_Dept.Caption := gUserDeptNm;

   // 일자세팅
   Dtp_Start.Date := StrToDate(gSysDate_1);
   Dtp_End.Date := StrToDate(gSysDate_1);
   DTP_FisDte.Date := StrToDate(gSysDate_1);

   pnl_RegDte.Caption := gSysDate_1;
   fDelCount := 0;
   fLstMONY := 0;
   fCONTMONY := 0;
   fEDTE := '';
   fHOSPI := '';
   fREGDTE := '';
   fCONTNO := '';
   fVENDOR := '';
   fACCT_CD := '';
   fCOSTUNT := '';
   fCONTSDTE := '';
   fCONTEDTE := '';
   fSUBMSDTE := '';
   fSUBMEDTE := '';
   fSUBMITCD := '';

   // 회계처리단계를 '전체'로 한다.
   cbo_SlpActCd.ItemIndex := cbo_SlpActCd.Items.Count - 1;
end;

// 종료

procedure TGC8400S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// Enter Key Press

procedure TGC8400S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (TDBEdit(Sender) = DBE_SubmMony) then
      begin
         if CDSet1.Eof then
            CDSet1.Append
         else
            CDSet1.Next;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Exit;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

// 일자 Enter시

procedure TGC8400S.DateKeyPress(Sender: TObject; var Key: Char);
var
   wSUBM_EDTE: string;
begin
   if Key = #13 then
   begin
      if TDBEdit(Sender).Text = '' then
         exit;

      // 일자오류 체크
      if (TDBEdit(Sender) = DBE_ContSDte) and (DBE_ContSDte.Text <> '') then
      begin
         if (DateFail(TDBEdit(Sender).Text)) then
         begin
            MessageDlg('계약시작일자를 확인하십시오.', mtInformation, [mbOK], 0);
            Dbe_ContSDte.SetFocus;
            Dbe_ContSDte.SelectAll;
            Exit;
         end;
      end;
      if (TDBEdit(Sender) = DBE_ContEDte) and (DBE_ContEDte.Text <> '') then
      begin
         if (DateFail(TDBEdit(Sender).Text)) then
         begin
            MessageDlg('계약만료일자를 확인하십시오.', mtInformation, [mbOK], 0);
            Dbe_ContEDte.SetFocus;
            Dbe_ContEDte.SelectAll;
            Exit;
         end;
      end;
      if (TDBEdit(Sender) = DBE_SubmSDte) and (DBE_SubmSDte.Text <> '') then
      begin
         if (DateFail(TDBEdit(Sender).Text)) then
         begin
            MessageDlg('납입시작일자를 확인하십시오.', mtInformation, [mbOK], 0);
            Dbe_SubmSDte.SetFocus;
            Dbe_SubmSDte.SelectAll;
            Exit;
         end;
      end;
      if (TDBEdit(Sender) = DBE_SubmEDte) and (DBE_SubmEDte.Text <> '') then
      begin
         if (DateFail(TDBEdit(Sender).Text)) then
         begin
            MessageDlg('납입만료일자를 확인하십시오.', mtInformation, [mbOK], 0);
            Dbe_SubmEDte.SetFocus;
            Dbe_SubmEDte.SelectAll;
            Exit;
         end;
      end;

      // 계약기간을 기본적으로 1년을 한다.
      if (TDBEdit(Sender) = DBE_ContSDte) then
      begin
         if DBE_ContSDte.Text = '' then
            exit;
         wSUBM_EDTE := Copy(DBE_ContSDte.Text, 1, 4) + '-' +
            Copy(DBE_ContSDte.Text, 5, 2) + '-' +
            Copy(DBE_ContSDte.Text, 7, 2);
         CDSet1.Edit;
         CDSet1.FieldByName('CONT_EDTE').AsString := DateToStr2(GetQuarterDate(StrToDate(wSUBM_EDTE), 1));
      end;

      // 납입기간 체크
      if (TDBEdit(Sender) = DBE_SubmSDte) or (TDBEdit(Sender) = DBE_SubmEDte) then
      begin
         if ((Dbe_ContSDte.Text) > TDBEdit(Sender).Text) or
            ((Dbe_ContEDte.Text) < TDBEdit(Sender).Text) then
         begin
            MessageDlg('납품일자는 계약기간내로 입력하십시오.', mtInformation, [mbOK], 0);
            TDBEdit(Sender).SetFocus;
            TDBEdit(Sender).SelectAll;
            Exit;
         end;
      end;

      if (TDBEdit(Sender) = DBE_SubmSDte) then
      begin
         if DBE_SubmSDte.Text = '' then
            exit;
         wSUBM_EDTE := Copy(DBE_SubmSDte.Text, 1, 4) + '-' +
            Copy(DBE_SubmSDte.Text, 5, 2) + '-' +
            Copy(DBE_SubmSDte.Text, 7, 2);
         CDSet1.FieldByName('SUBM_EDTE').AsString :=
            DateToStr2(GetQuarterDate(StrToDate(wSUBM_EDTE), RG_SumCd.ItemIndex + 1));
      end;

      // Next Control
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

// 품명 Enter Key Press

procedure TGC8400S.Dbe_TextKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      BitBtnSav.SetFocus;
end;

// 납입방법 선택시

procedure TGC8400S.Rg_SumCdClick(Sender: TObject);
var
   wSUBM_EDTE: string;
begin
   // DBGRid를 클릭하면 타게 되므로 조회상태일때는 Edit모드로 할 필요가 없다.
   if (not CDSet1.Active) or (CDSet1.State = dsBrowse) then
      exit;

   wSUBM_EDTE := '';
   // 납입만료일자를 구한다.
   if CDSet1.FieldByName('SUBM_SDTE').AsString <> '' then
   begin
      wSUBM_EDTE := Copy(CDSet1.FieldByName('SUBM_SDTE').AsString, 1, 4) + '-' +
         Copy(CDSet1.FieldByName('SUBM_SDTE').AsString, 5, 2) + '-' +
         Copy(CDSet1.FieldByName('SUBM_SDTE').AsString, 7, 2);
      CDSet1.FieldByName('SUBM_EDTE').Asstring :=
         DateToStr2(GetQuarterDate(StrToDate(wSUBM_EDTE), RG_SumCd.ItemIndex + 1));
   end;

   // 납입방법코드 저장
   CDSet1.Edit;
   CDSet1.FieldByName('SUBMIT_CD').AsString := IntToStr(Rg_SumCd.ItemIndex + 1);
   Dbe_SubmSDte.SetFocus;
end;

// 전표저장시 차대금액을 맞춘다.

function TGC8400S.SettingCDMony: Boolean;
begin
   try
      Result := True;

      if CDSet1.LockType = ltReadOnly then
         Exit;

      DS1.OnDataChange := nil;

      // Locate가 잘 안되서 추가함.
      CDSet1.Filtered := False;
      CDSet1.Filter := '';
      CDSet1.Filtered := True;

      // 차변금액이 대변금액보다 클경우 차변금액-대변금액만큼 당좌계정으로 처리해준다.
      if fD_SUM > fC_SUM then
      begin
         // 기존의 등록된 기업자유예금계정이 있는 경우 처리한다.
         if CDSet1.Locate('ACCT_CD', gsGIACCT_CD, [loCaseInsensitive]) then
         begin
            CDSet1.Edit;
            CDSet1.FieldByName('FLAG').Value := 'U';
            CDSet1.FieldByName('C_MONY').Value := CDSet1.FieldByName('C_MONY').Value + (fD_SUM - fC_SUM);
            CDSet1.Post;
         end
         else
         begin
            CDSet1.AfterScroll := nil;

            CDSet1.Append;
            CDSet1.FieldByName('FLAG').Value := 'I';
            CDSet1.FieldByName('C_MONY').Value := fD_SUM - fC_SUM;
            // 차후에 원무과에서 11113계정에 대한 계좌정보를 받아야함.. */
            CDSet1.FieldByName('ACCT_CD').Value := gsGIACCT_CD;
            CDSet1.FieldByName('FUNDS_KND_CD').AsString := gsGIACCNOFUNDS;
            CDSet1.FieldByName('BNK_CD').AsString := gsGIACCNOBNKCD;
            CDSet1.FieldByName('ACCNO').AsString := gsGIACCNO;
            CDSet1.FieldByName('MGTNO').Value := gsGIACCNOSEQNO;
            CDSet1.FieldByName('VENDOR_CD').Value := sVENDOR;
            CDSet1.Post;
         end;
      end
         // 대변금액이 차변금액보다 클경우 대변금액-차변금액만큼 당좌계정으로 처리해준다.
      else
         if fD_SUM < fC_SUM then
      begin
         if CDSet1.Locate('ACCT_CD', gsGIACCT_CD, [loCaseInsensitive]) then
         begin
            CDSet1.Edit;
            // 차변-대변금액이 기업자유예금금액이랑 같으면 기업자유예금자료를 삭제한다.
            if (fC_SUM - fD_SUM) = CDSet1.FieldByName('C_MONY').Value then
            begin
               fDelCount := fDelCount + 1;
               CDSet1.FIeldByName('FLAG').Value := 'D';
               CDSet1.Post;
            end
            else
               if (CDSet1.FieldByName('C_MONY').Value > (fC_SUM - fD_SUM)) then
            begin
               CDSet1.FieldByName('FLAG').Value := 'U';
               CDSet1.FIeldByName('C_MONY').Value := CDSet1.FIeldByName('C_MONY').Value - (fC_SUM - fD_SUM);
               CDSet1.Post;
            end
            else
            begin
               MessageDlg('차변금액의 합계와 대변금액의 합계가 일치하지 않습니다.' + Chr(13) +
                  '원무과로 문의바랍니다.', mtInformation, [mbOK], 0);
               Result := False;
               DBGrid1.SetFocus;
               Abort;
            end;
         end
         else
         begin
            MessageDlg('차변금액의 합계와 대변금액의 합계가 일치하지 않습니다.' + Chr(13) +
               '원무과로 문의바랍니다.', mtInformation, [mbOK], 0);
            Result := False;
            DBGrid1.SetFocus;
            Abort;
         end;
      end;

   finally
      // Locate가 잘 안되서 추가함. 다시 필터건다.
      CDSet1.Filtered := False;
      CDSet1.Filter := 'FLAG <> ''D''';
      CDSet1.Filtered := True;
      DS1.OnDataChange := DS1DataChange;
   end;
end;

// 조회

procedure TGC8400S.BitBtnSavClick(Sender: TObject);
var
   DET_REQ_NO: Variant;
   S_SEQNO: Variant;
   R_SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   FIS_DTE: Variant;
   REGDTE: Variant;
   BNK_CD: Variant;
   ACCNO: Variant;
   MGTNO: Variant;
   CONTACT_NO: Variant;
   VENDOR_CD: Variant;
   ACCT_CD: Variant;
   DEPT_CD: Variant;
   COST_UNT: Variant;
   CONT_SDTE: Variant;
   CONT_EDTE: Variant;
   CONT_MONY: Variant;
   SUBIT_CD: Variant;
   SUBM_SDTE: Variant;
   SUBM_EDTE: Variant;
   SUBM_MONY: Variant;
   SUBMIT_CD: Variant;
   TEXT: Variant;
   REG_USR: Variant;
   FLAG: Variant;
   C_MONY: Variant;
   D_MONY: Variant;
   JAN_MONY: Variant;
   FEB_MONY: Variant;
   MAR_MONY: Variant;
   APR_MONY: Variant;
   MAY_MONY: Variant;
   JUN_MONY: Variant;
   JUL_MONY: Variant;
   AUG_MONY: Variant;
   SEP_MONY: Variant;
   OCT_MONY: Variant;
   NOV_MONY: Variant;
   DEC_MONY: Variant;
   LST_MONY: Variant;
   BASE_MONY: Variant;
   COUNT: Integer;
   Rows: Integer;
   i: LongInt;
   wBookMark: TBookMark;
begin
   if (not CDSet1.Active) then
      exit;

   try
      Pnl_DataArea.Enabled := True;
      if (CDSet1.State in [dsEdit, dsInsert]) or (Dtp_FisDte.Tag = 1) then
         CDSet1.Post;

      // 차대금액체크
      if not SettingCDMony then
         Exit;

      ShowWait(112);
      Application.ProcessMessages;

      // gca_p_50_c.pas (gca_p_51.pc)
      // 총 처리건수
      Rows := CDSet1.RecordCount + fDelCount;
      //메모리를 할당한다.
      DET_REQ_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      S_SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      R_SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      ROWNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);
      FIS_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      REGDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      BNK_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      MGTNO := VarArrayCreate([0, Rows - 1], VarOleStr);
      CONTACT_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      DEPT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT := VarArrayCreate([0, Rows - 1], VarOleStr);
      CONT_SDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      CONT_EDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      CONT_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUBIT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUBM_SDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUBM_EDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUBM_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      SUBMIT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      TEXT := VarArrayCreate([0, Rows - 1], VarOleStr);
      REG_USR := VarArrayCreate([0, Rows - 1], VarOleStr);
      FLAG := VarArrayCreate([0, Rows - 1], VarOleStr);
      C_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      D_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      JAN_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      FEB_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      MAR_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      APR_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      MAY_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      JUN_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      JUL_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      AUG_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEP_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      OCT_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      NOV_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      DEC_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      LST_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
      BASE_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);

      i := 0;

      CDSetDelta.Clone(CDSet1);

      CDSetDelta.DisableControls;
      CDSetDelta.First;
      with CDSetDelta do
      begin
         while not eof do
         begin
            // 입력,수정,삭제 플래그가 있는 경우에 처리한다.
            if (FieldByName('FLAG').AsString <> '') or (Dtp_FisDte.Tag = 1) then
            begin

               DET_REQ_NO[i] := FieldByName('DET_REQ_NO').AsString;
               S_SEQNO[i] := FieldByName('S_SEQNO').AsString;
               R_SEQNO[i] := FieldByName('R_SEQNO').AsString;
               ROWNO[i] := FieldByName('ROWNO').AsString;
               HOSPI[i] := FieldByName('HOSPI').AsString;
               FIS_DTE[i] := DateToStr2(DTP_FisDte.Date);
               REGDTE[i] := FieldByName('REGDTE').AsString;
               BNK_CD[i] := FieldByName('BNK_CD').AsString;
               ACCNO[i] := FieldByName('ACCNO').AsString;
               MGTNO[i] := FieldByName('MGTNO').AsString;
               CONTACT_NO[i] := FieldByName('CONTACT_NO').AsString;
               VENDOR_CD[i] := FieldByName('VENDOR_CD').AsString;
               ACCT_CD[i] := FieldByName('ACCT_CD').AsString;
               DEPT_CD[i] := FieldByName('DEPT_CD').AsString;
               COST_UNT[i] := FieldByName('COST_UNT').AsString;
               CONT_SDTE[i] := FieldByName('CONT_SDTE').AsString;
               CONT_EDTE[i] := FieldByName('CONT_EDTE').AsString;
               CONT_MONY[i] := FieldByName('CONT_MONY').AsString;
               SUBIT_CD[i] := FieldByName('SUBMIT_CD').AsString;
               SUBM_SDTE[i] := FieldByName('SUBM_SDTE').AsString;
               SUBM_EDTE[i] := FieldByName('SUBM_EDTE').AsString;
               SUBM_MONY[i] := FieldByName('SUBM_MONY').AsString;
               SUBMIT_CD[i] := FieldByName('SUBMIT_CD').AsString;
               TEXT[i] := FieldByName('TEXT').AsString;
               REG_USR[i] := FieldByName('REGUSR').AsString;
               // 지출예정일만 수정한 경우
               if (Dtp_FisDte.Tag = 1) and (FieldByName('FLAG').AsString = '') then
                  FLAG[i] := 'U'
               else
                  FLAG[i] := FieldByName('FLAG').AsString;
               C_MONY[i] := FieldByName('C_MONY').AsString;
               D_MONY[i] := FieldByName('D_MONY').AsString;
               JAN_MONY[i] := FieldByName('JAN_MONY').AsString;
               FEB_MONY[i] := FieldByName('FEB_MONY').AsString;
               MAR_MONY[i] := FieldByName('MAR_MONY').AsString;
               APR_MONY[i] := FieldByName('APR_MONY').AsString;
               MAY_MONY[i] := FieldByName('MAY_MONY').AsString;
               JUN_MONY[i] := FieldByName('JUN_MONY').AsString;
               JUL_MONY[i] := FieldByName('JUL_MONY').AsString;
               AUG_MONY[i] := FieldByName('AUG_MONY').AsString;
               SEP_MONY[i] := FieldByName('SEP_MONY').AsString;
               OCT_MONY[i] := FieldByName('OCT_MONY').AsString;
               NOV_MONY[i] := FieldByName('NOV_MONY').AsString;
               DEC_MONY[i] := FieldByName('DEC_MONY').AsString;
               LST_MONY[i] := FieldByName('LST_MONY').AsString;
               BASE_MONY[i] := FieldByName('BASE_MONY').AsString;
               Inc(i);
            end;
            Next;
         end;
      end;
      CDSetDelta.EnableControls;
      CDSetDelta.First;

      rv := gca_p_GCRPLCOT(DET_REQ_NO,
         S_SEQNO,
         R_SEQNO,
         ROWNO,
         HOSPI,
         FIS_DTE,
         REGDTE,
         BNK_CD,
         ACCNO,
         MGTNO,
         CONTACT_NO,
         VENDOR_CD,
         ACCT_CD,
         DEPT_CD,
         COST_UNT,
         CONT_SDTE,
         CONT_EDTE,
         CONT_MONY,
         SUBIT_CD,
         SUBM_SDTE,
         SUBM_EDTE,
         SUBM_MONY,
         TEXT,
         REG_USR,
         FLAG,
         C_MONY,
         D_MONY,
         JAN_MONY,
         FEB_MONY,
         MAR_MONY,
         APR_MONY,
         MAY_MONY,
         JUN_MONY,
         JUL_MONY,
         AUG_MONY,
         SEP_MONY,
         OCT_MONY,
         NOV_MONY,
         DEC_MONY,
         LST_MONY,
         BASE_MONY,
         i);
      // 대체처리중 에러발생시BASE_MONY
      if rv > 0 then
      begin
         // 전역변수 초기화
         fDelCount := 0;
         sCOST_UNT := '';
         sTITLE := '';
         sVENDOR := '';
         fHOSPI := '';
         fREGDTE := '';
         fCONTNO := '';
         fVENDOR := '';
         fACCT_CD := '';
         fCOSTUNT := '';
         fCONTSDTE := '';
         fCONTEDTE := '';
         fCONTMONY := 0;
         fSUBMSDTE := '';
         fSUBMEDTE := '';
         fSUBMITCD := '';

         // 다시 조회해준다.
         BitBtnSelClick(Sender);

         MessageDlgTimer('경과비용 전표처리가 완료되었습니다...');
      end;

   finally
      //메모리를 해제한다.
      Dtp_FisDte.Tag := 0;
      VarClear(DET_REQ_NO);
      VarClear(S_SEQNO);
      VarClear(R_SEQNO);
      VarClear(ROWNO);
      VarClear(HOSPI);
      VarClear(FIS_DTE);
      VarClear(REGDTE);
      VarClear(BNK_CD);
      VarClear(ACCNO);
      VarClear(MGTNO);
      VarClear(CONTACT_NO);
      VarClear(VENDOR_CD);
      VarClear(ACCT_CD);
      VarClear(DEPT_CD);
      VarClear(COST_UNT);
      VarClear(CONT_SDTE);
      VarClear(CONT_EDTE);
      VarClear(CONT_MONY);
      VarClear(SUBIT_CD);
      VarClear(SUBM_SDTE);
      VarClear(SUBM_EDTE);
      VarClear(SUBM_MONY);
      VarClear(SUBMIT_CD);
      VarClear(TEXT);
      VarClear(REG_USR);
      VarClear(FLAG);
      VarClear(C_MONY);
      VarClear(D_MONY);
      VarClear(JAN_MONY);
      VarClear(FEB_MONY);
      VarClear(MAR_MONY);
      VarClear(APR_MONY);
      VarClear(MAY_MONY);
      VarClear(JUN_MONY);
      VarClear(JUL_MONY);
      VarClear(AUG_MONY);
      VarClear(SEP_MONY);
      VarClear(OCT_MONY);
      VarClear(NOV_MONY);
      VarClear(DEC_MONY);
      VarClear(LST_MONY);

      CDSet1.AfterScroll := CDSet1AfterScroll;
      HideWait;
   end;
end;

// Queary Close

procedure TGC8400S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if not CDSet1.Active then
      Exit;

   if (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes:
            begin
               // 차대금액체크
               if not SettingCDMony then
               begin
                  CanClose := False;
                  Exit;
               end;

               try
                  // 저장
                  BitBtnSavClick(nil);
                  // 대체처리중 에러발생시BASE_MONY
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

// 차변금액의 합계를 구한다.

procedure TGC8400S.GetSlipSum(Sender: TObject);
begin
   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
   begin
      fD_SUM := fD_SUM + CDSet1.FieldByName('D_MONY').AsFloat - fD_MONY;
      fC_SUM := fC_SUM + CDSet1.FieldByName('C_MONY').AsFloat - fC_MONY;
   end;

   Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);
   fD_MONY := CDSet1.FieldByName('D_MONY').AsFloat;
   fC_MONY := CDSet1.FieldByName('C_MONY').AsFloat;

   // 조회할 때도 금액을 계산한다.
   if CDSet1.State = dsBrowse then
   begin
      if CDSet1.RecordCount = 0 then
         Exit;

      CDSet1.AfterScroll := nil;
      CDset1.BeforePost := nil;
      CDSet1.DisableControls;
      CDSet1.Filtered := False;                   //2002-06-26
      fD_SUM := 0;
      fC_SUM := 0;
      CDSet1.First;
      while not CDSet1.EOF do
      begin
         if CDSet1.FieldByName('FLAG').AsString <> 'D' then
         begin
            fD_SUM := fD_SUM + CDSet1.FieldByName('D_MONY').AsFloat;
            fC_SUM := fC_SUM + CDSet1.FieldByName('C_MONY').AsFloat;
         end;
         CDSet1.Next;
      end;
      CDSet1.Filter := 'FLAG <> ''D''';
      CDSet1.Filtered := True;
      // 이부분을 안주면 행번호가 이상하게 채번됨....(0421)
      CDSet1.Last;
      CDSet1.EnableControls;
      Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
      Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);
   end;

   CDSet1.AfterScroll := CDset1AfterScroll;
   CDset1.BeforePost := CDSet1BeforePost;
end;

procedure TGC8400S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.State = dsInsert then
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount + 1
   else
   begin
      if CDSet1.RecNo > 0 then
         CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecNo
      else
         CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount;
   end;
   GetSlipSum(TObject(DataSet));
end;

// 일자를 체크한다.

procedure TGC8400S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if (CDSet1.FieldByName('FLAG').AsString = 'D') then
      exit;

   // 수정 FLAG
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';

   // 지출예정일자를 수정한다.
   CDSet1.FIeldByName('FIS_DTE').AsString := DateToStr2(DTP_FisDte.Date);
   CDSet1.FieldByName('DEPT_CD').AsString := s_DEPT_CD;
   CDSet1.FieldByName('SUBMIT_CD').AsString := IntToStr(Rg_SumCd.ItemIndex + 1);

   if CDSet1.FieldByName('D_MONY').AsString = '' then
      CDSet1.FieldByName('D_MONY').Value := 0;
   if CDSet1.FieldByName('C_MONY').AsString = '' then
      CDSet1.FieldByName('C_MONY').Value := 0;
   if CDSet1.FieldByName('BNK_CD').Value = null then
      CDSet1.FieldByName('BNK_CD').Value := '';
   if CDSet1.FieldByName('ACCNO').Value = null then
      CDSet1.FieldByName('ACCNO').Value := '';
   if CDSet1.FieldByName('MGTNO').Value = null then
      CDSet1.FieldByName('MGTNO').Value := '';

   // 등록자
   CDSet1.FieldByName('REGUSR').Value := gUserId;

   // 필수입력값을 체크한다.
   if not InputValueCheck then
      Abort;

   // 용역비계정은 월별금액을 계산할 필요가 없다.
   if Copy(CDSet1.FieldByName('ACCT_CD').AsString, 1, 2) <> '64' then
   begin
      // 월별 금액을 계산하여 입력한다.
      CalcSUBM_MONTH(CDSet1.FieldByName('SUBM_SDTE').AsString,
         CDSet1.FieldByName('SUBM_EDTE').AsString);
   end;

   // 첫번째 행의 품명과 상대처를 저장한다.
   if (CDSet1.RecNo = 1) or (CDSet1.RecNo = -1) then
   begin
      sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
      sTITLE := CDSet1.FieldByName('TEXT').AsString;
      sVENDOR := CDSet1.FieldByName('VENDOR_CD').AsString;
      fHOSPI := CDSet1.FieldByName('HOSPI').AsString;
      fREGDTE := CDSet1.FieldByName('REGDTE').AsString;
      fCONTNO := CDSet1.FieldByName('CONTACT_NO').AsString;
      fVENDOR := CDSet1.FieldByName('VENDOR_CD').AsString;
      if CDSet1.FieldByName('ACCT_CD').AsString <> gsGIACCT_CD then
         fACCT_CD := CDSet1.FieldByName('ACCT_CD').AsString;
      fCOSTUNT := CDSet1.FieldByName('COST_UNT').AsString;
      fCONTSDTE := CDSet1.FieldByName('CONT_SDTE').AsString;
      fCONTEDTE := CDSet1.FieldByName('CONT_EDTE').AsString;
      fCONTMONY := CDSet1.FieldByName('CONT_MONY').AsFloat;
      fSUBMSDTE := CDSet1.FieldByName('SUBM_SDTE').AsString;
      fSUBMEDTE := CDSet1.FieldByName('SUBM_EDTE').AsString;
      fSUBMITCD := CDSet1.FieldByName('SUBMIT_CD').AsString;
      // 납입기간이 만료된 것은 납입만료일자를 Clear한다.
      if fCONTEDTE = fSUBMEDTE then
         fSUBMEDTE := '';
   end;

   //행번호
   if CDSet1.FieldByName('ROWNO').AsString = '' then
   begin
      CDSet1.FieldByName('ROWNO').ReadOnly := False;
      iLastRowNo := iLastRowNo + 1;
      DataSet.FieldByName('ROWNO').Value := iLastRowNo;
      CDSet1.FieldByName('ROWNO').ReadOnly := False;
   end
   else
   begin
      sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
   end;

   // 2건이상입력시 기업자유예금의 적요란은 맨처음 적요란 + '외 건' 으로 표시
   if (CDSet1.FieldByName('ACCT_CD').AsSTring = gsGIACCT_CD) and (CDSet1.RecordCount > 1) then
      CDSet1.FieldByName('TITLE').Value := sTitle + '외 ' + IntToStr(CDSet1.RecordCount - 1) + '건';
end;

// 수정은 불가능. 입력은 가능.

procedure TGC8400S.DBGrid1CellClick(Column: TColumn);
begin
end;

// 조회

procedure TGC8400S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet3 do
      begin
         DisableControls;
         Close;
         SQL.Clear;
         SQL.Text := ' select /*+ index_asc(b PK_GCPSLPFT) */				                                      			'
            + '        a.DEPT_CD       DEPT_CD,                                                           '
            + '        b.FIS_DTE       FIS_DTE,                                                           '
            + '        a.REGDTE        REGDTE,                                                            '
            + '        a.SLP_CD        SLP_CD,                                                            '
            + '        a.SLP_ACT_CD    SLP_ACT_CD,                                                        '
            + '        a.SEQNO         SEQNO,                                                             '
            + '        b.FUNDS_KND_CD  FUNDS_KND_CD,                                                      '
            + '        (CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE ELSE b.TITLE+'' 외 ''+CONVERT(VARCHAR, a.COUNTS-1)+'' 건'' END) TITLE,  '
            + '        a.D_SUM         D_SUM,  	                                            							'
            + '        a.C_SUM         C_SUM,                                                             '
            + '        b.VENDOR        VENDOR                                                             '
            + '   from (                                                                                  '
            + '          select DEPT_CD,                                                                  '
            + '                 max(SLP_ACT_CD) SLP_ACT_CD,                                               '
            + '                 REGDTE  ,                                                                 '
            + '                 SLP_CD  ,                                                                 '
            + '                 SEQNO   ,                                                                 '
            + '                 max(ACCT_CD)    ACCT_CD,                                                  '
            + '                 min(FIS_DTE)    FIS_DTE,                                                  '
            + '                 count(1)        COUNTS,                                                   '
            + '                 sum(D_MONY) D_SUM,                                                        '
            + '                 sum(C_MONY) C_SUM                                                         '
            + '            from GCPSLPFT                                                                  '
            + '            where FIS_DTE between :iFIS_DTE1 and :iFIS_DTE2                                '
            + '              and SLP_CD = ''2''                                                           '
            + '              and SLP_ACT_CD between :iSLP_ACT_CD1 and :iSLP_ACT_CD2                       '
            + '              and SEQNO between :iSEQNO1 and :iSEQNO2                                      '
            + '              and SLP_ACT_CD = ''1''                                                       '
            + '              and REGDTE between :iREGDTE1 and :iREGDTE2                                   '
            + '              and ( (COST_UNT IS NULL) OR (COST_UNT like ''%'' + rtrim(:iCOST_UNT)) )      '
            + '              and ( (DEPT_CD IS NULL)  OR (DEPT_CD  like ''%'' + rtrim(:iDEPT_CD))  )      '
            + '              and HOSPI like rtrim(:iHOSPI) + ''%''                                        '
            + '            group by DEPT_CD, REGDTE, SLP_CD, SEQNO                                        '
            + '        ) a, GCPSLPFT b                                                                    '
            + ' where a.FIS_DTE = b.FIS_DTE                                                               '
            + '   and a.SLP_CD  = b.SLP_CD                                                                '
            + '   and a.SEQNO   = b.SEQNO                                                                 '
            + '   and a.REGDTE  = b.REGDTE                                                                '
            + '   and b.ROWNO   = (select MIN(ROWNO)                                                      '
            + '                      from GCPSLPFT                                                        '
            + '                     where FIS_DTE  = b.FIS_DTE                                            '
            + '                       and SLP_CD   = b.SLP_CD                                             '
            + '                       and SEQNO    = b.SEQNO                                              '
            + '                       and REGDTE   = b.REGDTE)                                            '
            + '   and ( a.FIS_DTE + a.SLP_CD + a.SEQNO + a.REGDTE) in                                     '
            + '       (select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE                               '
            + '          from GCPSLPFT  aa, GCCACCTT bb                                                   '
            + '         where aa.FIS_DTE     = b.FIS_DTE                                                  '
            + '           and aa.SLP_CD      = ''2''                                                      '
            + '           and aa.SEQNO       = b.SEQNO                                                    '
            + '           and aa.REGDTE      = b.REGDTE                                                   '
            + '           and aa.ACCT_CD     = bb.ACCT_CD                                                 '
            + '           and bb.PASS_YN   = ''Y'' )                                                      '
            + ' order by b.REGDTE, b.FIS_DTE, a.SLP_CD, a.SEQNO                                           ';

         Parameters.ParamByName('iDEPT_CD').Value := s_DEPT_CD; //작성부서
         Parameters.ParamByName('iCOST_UNT').Value := Edt_COSTUNT.Text; //신청부서
         Parameters.ParamByName('iHOSPI').Value := gUserHospi; //사업장

         // 회계처리단계
         case cbo_SlpActCd.ItemIndex of
            0:
               begin                              // 부서결재
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '1';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '1';
               end;
            1:
               begin                              // 예산반려
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '3';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '3';
               end;
            2:
               begin                              // 회계반려
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '6';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '6';
               end;
            3:
               begin                              // 회계처리
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '7';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '8';
               end;
            4:
               begin                              // 전체
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '1';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '8';
               end;
         end;                                     // case
         //등록일자
         if RBtnReg.Checked then
         begin
            Parameters.ParamByName('iREGDTE1').Value := DateToStr2(Dtp_Start.Date);
            Parameters.ParamByName('iREGDTE2').Value := DateToStr2(Dtp_End.Date);
            Parameters.ParamByName('iFIS_DTE1').Value := '0';
            Parameters.ParamByName('iFIS_DTE2').Value := '9';
         end;
         //회계일자
         if RBtnFis.Checked then
         begin
            Parameters.ParamByName('iREGDTE1').Value := '0';
            Parameters.ParamByName('iREGDTE2').Value := '9';
            Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(Dtp_Start.Date);
            Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(Dtp_End.Date);
         end;

         // 일련번호
         if Trim(Med_StNo.Text) = '' then
            Parameters.ParamByName('iSEQNO1').Value := '000'
         else
            Parameters.ParamByName('iSEQNO1').Value := Med_StNo.Text;
         if Trim(Med_EdNo.Text) = '' then
            Parameters.ParamByName('iSEQNO2').Value := '999'
         else
            Parameters.ParamByName('iSEQNO2').Value := Med_EdNo.Text;

         Open;
         EnableControls;
      end;

   finally
      HideWait;
   end;
end;

// 신규입력

procedure TGC8400S.CDSet1NewRecord(DataSet: TDataSet);
begin
   fD_MONY := 0;
   fC_MONY := 0;
   CDSet1.FieldByName('FLAG').Value := 'I';       // 작성부서
   CDSet1.FieldByName('DEPT_CD').Value := s_DEPT_CD; // 작성부서
   CDSet1.FieldByName('FIS_DTE').Value := DateToStr2(Dtp_FisDte.Date); //회계일자
   CDSet1.FieldByName('S_SEQNO').Value := sSEQNO;
   CDSet1.FieldByName('REGDTE').Value := sRegDte;
   CDSet1.FieldByName('SLP_ACT_CD').Value := '1';
   CDSet1.FieldByName('COST_UNT').AsString := s_DEPT_CD; // Default로 원무과

   // 추가입력
   if fHOSPI <> '' then
   begin
      CDSet1.FieldByName('TEXT').AsString := sTITLE;
      CDSet1.FieldByName('HOSPI').AsString := fHOSPI;
      CDSet1.FieldByName('FIS_DTE').Value := DateToStr2(Dtp_FisDte.Date); //회계일자
      CDSet1.FieldByName('CONTACT_NO').AsString := fCONTNO;
      CDSet1.FieldByName('VENDOR_CD').AsString := fVENDOR;
      CDSet1.FieldByName('ACCT_CD').AsString := fACCT_CD;
      CDSet1.FieldByName('COST_UNT').AsString := fCOSTUNT;
      CDSet1.FieldByName('CONT_SDTE').AsString := fCONTSDTE;
      CDSet1.FieldByName('CONT_EDTE').AsString := fCONTEDTE;
      CDSet1.FieldByName('SUBMIT_CD').AsString := fSUBMITCD;
      CDSet1.FieldByName('CONT_MONY').AsFloat := fCONTMONY;
      // 차기에 해당하는 납입시작일자와 납입만료일자를 계산해준다.
      if fSUBMEDTE <> '' then
      begin
         CDSet1.FieldByName('SUBM_SDTE').AsString := DateToStr2(StrToDate2(fSUBMEDTE) + 1);
         fSUBMEDTE := DateToStr2(StrToDate2(fSUBMEDTE));
         // 납입방법에 따른 납입만료일자를 구한다.
         CDSet1.FieldByName('SUBM_EDTE').AsString :=
            DateToStr2(GetQuarterDate(StrToDate2(CDSet1.FieldByName('SUBM_SDTE').AsString), RG_SumCd.ItemIndex + 1));
      end;
      DBGrid1.SelectedIndex := 5;
   end
      // 신규입력
   else
   begin
      CDSet1.FieldByName('HOSPI').AsString := gUserHospi;
      DBGrid1.SelectedIndex := 2;
   end;
   DBGrid1.SetFocus;
end;

// 필수입력값을 체크한다.

function TGC8400S.InputValueCheck: Boolean;
begin
   Result := False;

   //신청부서 입력여부 확인
   if CDSet1.FieldByName('COST_UNT').AsString = '' then
   begin
      MessageDlgTimer('신청부서를 입력하십시요.');
      DBE_CostUnt.SetFocus;
      Exit;
   end;

   // 신청부서와 그에 해당하는 사업장을 체크한다.
   if CDSet1.FieldByName('HOSPI').AsString <> CDSet1.FieldByName('LuHOSPI1').AsString then
   begin
      MessageDlg('신청부서에 해당하는 사업장이 아닙니다.', mtInformation, [mbOK], 0);
      DBE_CostUnt.SetFocus;
      Exit;
   end;

   //계정과목 입력여부 확인
   if CDSet1.FieldByName('ACCT_CD').AsString = '' then
   begin
      MessageDlgTimer('계정과목을 입력하십시요.');
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Exit;
   end;

   //품명 입력여부 확인
   if CDSet1.FieldByName('TEXT').AsString = '' then
   begin
      MessageDlgTimer('품명을 입력하십시요.');
      DBGrid1.SelectedIndex := 4;
      DBGrid1.SetFocus;
      Exit;
   end;

   // 차변금액과 대변금액이 모두 있을때
   if (CDSet1.FieldByName('C_MONY').AsFloat > 0) and
      (CDSet1.FieldByName('D_MONY').AsFloat > 0) then
   begin
      MessageDlg('차변금액과 대변금액은 동시에 입력할 수 없습니다.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 5;
      DBGrid1.SetFocus;
      Abort;
   end;

   // 차변금액과 대변금액이 모두 있을때
   if (CDSet1.FieldByName('C_MONY').AsFloat = 0) and
      (CDSet1.FieldByName('D_MONY').AsFloat = 0) then
   begin
      MessageDlg('금액을 입력하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 5;
      DBGrid1.SetFocus;
      Abort;
   end;

   if CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD then
   begin
      Result := True;
      exit;
   end;

   // 계약번호입력여부 확인
   if (DBE_ContactNo.Enabled) and (DBE_ContactNo.Text = '') then
   begin
      MessageDlgTimer('계약번호를 입력하십시요.');
      DBE_ContactNo.SetFocus;
      Exit;
   end;

   // 계약일자입력여부 확인
   if (CDSet1.FieldByName('CONT_SDTE').AsString = '') then
   begin
      MessageDlgTimer('계약시작일자를 입력하십시요.');
      DBE_ContSDte.SetFocus;
      Exit;
   end;
   if (CDSet1.FieldByName('CONT_EDTE').AsString = '') then
   begin
      MessageDlgTimer('계약만료일자를 입력하십시요.');
      DBE_ContEDte.SetFocus;
      Exit;
   end;
   // 계약회사 입력여부
   if (Dbe_Vendor.Text = '') or (DBLC_Vendor.Text = '') then
   begin
      MessageDlgTimer('계약회사를 선택 입력하십시요.');
      Dbe_Vendor.SetFocus;
      Exit;
   end;
   //금액 입력여부 확인
   if (CDSet1.FieldByName('CONT_MONY').AsString = '') then
   begin
      MessageDlgTimer('계약금액을 입력하십시요.');
      DBE_ContMony.SetFocus;
      Exit;
   end;

   // 납입일자와 금액
   if (CDSet1.FieldByName('SUBM_SDTE').AsString = '') then
   begin
      MessageDlgTimer('납입시작일자를 입력하십시요.');
      DBE_SubmSDte.SetFocus;
      Exit;
   end;
   if (CDSet1.FieldByName('SUBM_SDTE').AsString = '') then
   begin
      MessageDlgTimer('납입시작일자를 입력하십시요.');
      DBE_SubmEDte.SetFocus;
      Exit;
   end;
   if (CDSet1.FieldByName('SUBM_MONY').AsString = '') then
   begin
      MessageDlgTimer('납입금액을 입력하십시요.');
      DBE_SUBMMony.SetFocus;
      Exit;
   end;

   // 일자 오류 체크
   if DateFail(Dbe_ContSDte.Text) then
   begin
      MessageDlg('계약시작일자를 확인하십시오.', mtInformation, [mbOK], 0);
      Dbe_ContSDte.SetFocus;
      Exit;
   end;
   if DateFail(Dbe_ContEDte.Text) then
   begin
      MessageDlg('계약만료일자를 확인하십시오.', mtInformation, [mbOK], 0);
      Dbe_ContEDte.SetFocus;
      Exit;
   end;
   if DateFail(Dbe_SubmSDte.Text) then
   begin
      MessageDlg('납입시작일자를 확인하십시오.', mtInformation, [mbOK], 0);
      Dbe_SubmSDte.SetFocus;
      Exit;
   end;
   if DateFail(Dbe_SubmEDte.Text) then
   begin
      MessageDlg('납입만료일자를 확인하십시오.', mtInformation, [mbOK], 0);
      Dbe_SubmEDte.SetFocus;
      Exit;
   end;

   // 납입기간 체크
   if (Dbe_SubmSDte.Text <> '') and
      ((Dbe_ContSDte.Text > Dbe_SubmSDte.Text) or
      (Dbe_ContEDte.Text < Dbe_SubmSDte.Text)) then
   begin
      MessageDlg('납입일자는 계약기간내로 입력하십시오.', mtInformation, [mbOK], 0);
      Dbe_SubmSDte.SetFocus;
      Dbe_SubmSDte.SelectAll;
      Exit;
   end;
   if (Dbe_SubmEDte.Text <> '') and
      ((Dbe_ContSDte.Text > Dbe_SubmEDte.Text) or
      (Dbe_ContEDte.Text < Dbe_SubmEDte.Text)) then
   begin
      MessageDlg('납입일자는 계약기간내로 입력하십시오.', mtInformation, [mbOK], 0);
      Dbe_SubmEDte.SetFocus;
      Dbe_SubmEDte.SelectAll;
      Exit;
   end;

   Result := True;
end;

// 월별 납입금액을 계산한다.

procedure TGC8400S.CalcSUBM_MONTH(sSDTE, sEDTE: string);
var
   i: Integer;
   wBaseMony: Extended;
   wDiff, wTerm, wMony: Extended;
   w_DTE, wS_DTE, wE_DTE: string;
   wDTE, wSDTE, wEDTE: TDateTime;
   wS_LSTDTE, wE_LSTDTE: TDateTime;
   yyyy, mm, dd: Word;
   yyyy1, mm1, dd1: Word;
   yyyy2, mm2, dd2: Word;
   yyyyL, mmL, ddL: Word;
begin
   wBaseMony := 0;
   // 계약시작일자
   wSDTE := StrToDate(Copy(sSDTE, 1, 4) + '-' + Copy(sSDTE, 5, 2) + '-' + Copy(sSDTE, 7, 2));
   DecodeDate(wSDTE, yyyy1, mm1, dd1);
   // 계약시작일자의 마지막날짜
   wS_DTE := GetLastDate(wSDTE);
   wS_LSTDTE := StrToDate(Copy(wS_DTE, 1, 4) + '-' + Copy(wS_DTE, 5, 2) + '-' + Copy(wS_DTE, 7, 2));
   DecodeDate(wS_LSTDTE, yyyyL, mmL, ddL);

   // 계약만료일자
   wEDTE := StrToDate(Copy(sEDTE, 1, 4) + '-' + Copy(sEDTE, 5, 2) + '-' + Copy(sEDTE, 7, 2));
   DecodeDate(wEDTE, yyyy2, mm2, dd2);

   // 전체일수 = 납입만료일자 - 납입시작일자
   wDiff := StrToFloat(Format('%f', [wEDTE - wSDTE + 1]));
   // 기초잔액
   wBaseMony := CDSet1.FieldByName('BASE_MONY').AsFloat;

   // 납입시작일자와 만료일자의 년월이 동일할때는 그달의 금액만 Update한다.
   if (yyyy1 = yyyy2) and (mm1 = mm2) then
   begin
      CDSet1.Edit;
      CDSet1.FieldByName(fMONTH[mm1]).Value := CDSet1.FieldByName('SUBM_MONY').AsFloat + wBaseMony;
   end
   else
   begin
      CDSet1.Edit;
      wMony := 0;

      // 년도가 걸쳐져 있는 경우
      if yyyy1 < yyyy2 then
      begin
         // 당해 처리
         for i := mm1 to 12 do
         begin
            // 첫달 = 그달의 마지막일자 - 시작일자 + 1
            if i = mm1 then
               wTerm := StrToFloat(Format('%f', [wS_LSTDTE - wSDTE + 1]))
            else
            begin
               wDTE := StrToDate(IntToStr(yyyy1) + '-' + Format('%2.2d', [i]) + '-' + '01');
               w_DTE := GetLastDate(wDTE);
               wDTE := StrToDate(Copy(w_DTE, 1, 4) + '-' + Copy(w_DTE, 5, 2) + '-' + Copy(w_DTE, 7, 2));
               DecodeDate(wDTE, yyyy, mm, dd);
               wTerm := dd;
            end;

            CDSet1.FieldByName(fMONTH[i]).Value := StrToFloat(
               Format('%d', [TRUNC((CDSet1.FieldByName('SUBM_MONY').AsFloat + wBaseMony) * (wTerm / wDiff))]));
            wMony := wMony + CDSet1.FieldByName(fMONTH[i]).Value;
         end;
         // 기말잔액
         CDSet1.FieldByName('LST_MONY').Value := CDSet1.FieldByName('SUBM_MONY').AsFloat + wBaseMony - wMony;
      end
         // 년도가 동일한 경우
      else
         if yyyy1 = yyyy2 then
      begin
         // 납입기간만큼 금액을 계산한다.
         for i := mm1 to mm2 do
         begin
            // 첫달 = 그달의 마지막일자 - 시작일자 + 1
            if i = mm1 then
               wTerm := StrToFloat(Format('%f', [wS_LSTDTE - wSDTE + 1]))
                  // 마지막달 = 마지막일자
            else
               if i = mm2 then
               wTerm := ddL
                  // 중간달 = 그월의 일수
            else
            begin
               wDTE := StrToDate(IntToStr(yyyy1) + '-' + Format('%2.2d', [i]) + '-' + '01');
               w_DTE := GetLastDate(wDTE);
               wDTE := StrToDate(Copy(w_DTE, 1, 4) + '-' + Copy(w_DTE, 5, 2) + '-' + Copy(w_DTE, 7, 2));
               DecodeDate(wDTE, yyyy, mm, dd);
               wTerm := dd;
            end;

            // 마지막달의 납입금액은 계산금액만큼 전체금액에서 빼서 계산한다.
            if i <> mm2 then
            begin
               CDSet1.FieldByName(fMONTH[i]).Value := StrToFloat(
                  Format('%d', [TRUNC((CDSet1.FieldByName('SUBM_MONY').AsFloat + wBaseMony) * (wTerm / wDiff))]));
               wMony := wMony + CDSet1.FieldByName(fMONTH[i]).Value;
            end
            else
               CDSet1.FieldByName(fMONTH[i]).Value := CDSet1.FieldByName('SUBM_MONY').AsFloat + wBaseMony - wMony;
         end;
      end;
   end;
end;

// 추가

procedure TGC8400S.BitBtnNewClick(Sender: TObject);
begin
   if (CDSet1.Active) and (CDSet1.LockType = ltBatchOptimistic) then
   begin
      CDSet1.Append;
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Pnl_DataArea.Enabled := True;
   end;
end;

// 삭제

procedure TGC8400S.BitBtnDelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if CDSet3.FieldByName('SLP_ACT_CD').AsString > '6' then
   begin
      MessageDlg('이미 회계처리된 전표는 삭제할 수 없습니다.', mtInformation, [mbOK], 0);
      Exit;
   end;

   if MessageDlg('선택된 행의 자료를 삭제하시겠습니까?', mtInformation, [mbOK, mbCancel], 0) = mrCancel then
      Exit;

   // 삭제건수
   fDelCount := fDelCount + 1;

   CDSet1.Edit;
   CDSet1.FieldByName('FLAG').AsString := 'D';
   CDSet1.Post;

   // 삭제된 필드를 안 보여주기 위하여 필터링을 한다.
   CDSet1.DisableControls;
   CDSet1.Filtered := False;
   CDSet1.Filter := '(FLAG <> ''D'')';
   CDSet1.Filtered := True;
   CDSet1.EnableControls;
   // 차변금액의 합계를 구하는 루틴.
   GetSlipSum(Sender);
end;

// 시간체크

procedure TGC8400S.Timer1Timer(Sender: TObject);
begin
   HideWait;
   Timer1.Enabled := False;
end;

// 신청부서

procedure TGC8400S.Edt_COSTUNTChange(Sender: TObject);
begin
   DBLCCU.KeyValue := Edt_CostUnt.Text;
end;

procedure TGC8400S.DBLCCUClick(Sender: TObject);
begin
   Edt_CostUnt.Text := DBLCCU.KeyValue;
end;

// 신청부서(입력)

procedure TGC8400S.DBE_CostUntChange(Sender: TObject);
begin
   DBLCCostUnt.KeyValue := UpperCase(DBE_CostUnt.Text);
end;

procedure TGC8400S.DBLCCostUntClick(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   DBE_CostUnt.Text := DBLCCostUnt.KeyValue;
   CDSet1.Edit;
   CDSet1.FieldByName('COST_UNT').Value := DBLCCostUnt.KeyValue;
end;

procedure TGC8400S.BitBtnPriClick(Sender: TObject);
var
   wFisDte: string;
   i: Integer;
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
      exit;

   // 걸재라인을 세팅한다.
   try
      fList := TStringList.Create;
      fAList := TStringList.Create;

      GC8000S := TGC8000S.Create(Application);
      GC8000S.ShowModal;

      // 결재라인을 세팅.
      for i := 0 to GC8000S.LSB_Line.Items.Count - 1 do
      begin
         fList.Add(GC8000S.LSB_Line.Items[i]);
      end;
      // 합의라인을 세팅.
      for i := 0 to GC8000S.LSB_Agre.Items.Count - 1 do
      begin
         fAList.Add(GC8000S.LSB_Agre.Items[i]);
      end;

   finally
      GC8000S.Free;
   end;

   try
      // 레포트화면생성 (낱장출력)
      Application.CreateForm(TGC8400S1, GC8400S1);

      GC8400S1.fLIST := TStringList.Create;
      GC8400S1.fALIST := TStringList.Create;

      for i := 0 to fLIST.Count - 1 do
      begin
         GC8400S1.fList.Add(fLIST.Strings[i]);
      end;

      for i := 0 to fALIST.Count - 1 do
      begin
         GC8400S1.fAList.Add(fALIST.Strings[i]);
      end;

      with GC8400S1 do
      begin
         QRL_Hospi.Caption := CDSet1.FieldByName('LuHOSPI').AsString;
         QRL_Dept.Caption := CDSet3.FieldByName('LuDEPT_CD').AsString;
         ;
         QRl_SheetNo.Caption := CDSet1.FieldByName('REGDTE').AsString + '-' + '2' + '-' +
            CDSet1.FieldByName('S_SEQNO').AsString;
         QRL_Name.Caption := CDSet3.FieldByName('PRESI').AsString;
         QRL_DrSum.Caption := Trim(Pnl_DSum.Caption);
         QRL_CrSum.Caption := Trim(Pnl_CSum.Caption);
         QRl_VendorNm.Caption := DBLC_Vendor.Text + '(' + Dbe_Vendor.Text + ')';
         //작성년월일,적요
         wFisDte := CDSet1.FieldByName('REGDTE').AsString;
         QRL_DTE.Caption := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-' + Copy(wFisDte, 7, 2);
         QRL_TITLE.Caption := CDSet1.FieldByName('TEXT').AsString;
         //금액
         QRL_Mony.Caption := '金' + To_KorNumber(StrToFloat(DeleteComma(Trim(pnl_DSum.Caption)))) + '원정'
            + '(' + Trim(pnl_DSum.Caption) + ')';
         QuickRep1.Preview;
      end;
   finally
      GC8400S1 := nil;
      GC8400S1.Free;
      fList.Free;
      fAList.Free;
   end;
end;

procedure TGC8400S.DS3DataChange(Sender: TObject; Field: TField);
begin
   try
      if (CDSet3.Active) and (CDSet3.RecordCount = 0) then
      begin
         CheckEnabled('');
         fD_SUM := 0;
         fC_SUM := 0;
      end;

      // 신규등록일 경우엔 타입을 변경한다...
      if Sender = BitBtnReg then
      begin
         CDSet1.Active := False;
         CDSet1.LockType := ltBatchOptimistic;
         DetailEnabledChange(Self, Pnl_DataArea, True);
      end
      else
      begin
         if (CDSet3.FieldByName('SLP_ACT_CD').Value < '7') and (CDSet3.FieldByName('SLP_ACT_CD').Value <> '3') then
         begin
            CDSet1.Active := False;
            CDSet1.LockType := ltBatchOptimistic;
            DetailEnabledChange(Self, Pnl_DataArea, True);
         end
         else
         begin
            CDSet1.Active := False;
            CDSet1.LockType := ltReadOnly;
            DetailEnabledChange(Self, Pnl_DataArea, False);
         end;
      end;

      Screen.Cursor := crHourGlass;

      //전표테이블을 조회하는 루틴.
      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select '' ''                    FLAG,                    '
            + '        a.HOSPI                  OLD_HOSPI,               '
            + '        a.ACCT_CD                OLD_ACCT_CD,             '
            + '        b.VENDOR_CD              OLD_VENDOR_CD,           '
            + '        a.SEQNO                  OLD_SEQNO,               '
            + '        b.CONT_SDTE              OLD_CONT_SDTE,           '
            + '        b.CONT_EDTE              OLD_CONT_EDTE,           '
            + '        a.DEPT_CD                OLD_DEPT_CD,             '
            + '        (CASE b.SUBMIT_CD WHEN ''1'' THEN ''년'' WHEN ''2'' THEN ''반기'' WHEN ''3'' THEN ''분기'' WHEN ''4'' THEN ''월'' ELSE '''' END)   CaSUBMIT_CD, '
            + '        a.REGDTE                 REGDTE, 		       '
            + '        a.FIS_DTE                FIS_DTE,                 '
            + '        a.SLP_ACT_CD             SLP_ACT_CD,              '
            + '        a.SEQNO                  S_SEQNO,                 '
            + '        a.BNK_CD                 BNK_CD,                  '
            + '        a.ACCNO                  ACCNO,                   '
            + '        a.MGTNO                  MGTNO,                   '
            + '        a.ROWNO                  ROWNO,                   '
            + '        a.C_MONY                 C_MONY,                  '
            + '        a.D_MONY                 D_MONY,                  '
            + '        a.COST_UNT               COST_UNT,                '
            + '        a.DET_REQ_NO             DET_REQ_NO,              '
            + '        a.COMMENTS               COMMENTS,                '
            + '        b.HOSPI                  HOSPI,                   '
            + '        b.SEQNO                  R_SEQNO,                 '
            + '        a.ACCT_CD                ACCT_CD,                 '
            + '        (CASE b.CONTACT_NO WHEN ''*'' THEN '''' ELSE b.CONTACT_NO END) CONTACT_NO, '
            + '        b.VENDOR_CD              VENDOR_CD,               '
            + '        b.TEXT                   TEXT,                    '
            + '        b.CONT_SDTE              CONT_SDTE,               '
            + '        b.CONT_EDTE              CONT_EDTE,               '
            + '        b.SUBMIT_CD              SUBMIT_CD,               '
            + '        b.SUBM_SDTE              SUBM_SDTE,               '
            + '        b.SUBM_EDTE              SUBM_EDTE,               '
            + '        a.DEPT_CD                DEPT_CD,                 '
            + '        ISNULL(b.SUBM_MONY,0)    SUBM_MONY,               '
            + '        ISNULL(b.CONT_MONY,0)    CONT_MONY,               '
            + '        ISNULL(b.BASE_MONY,0)    BASE_MONY,               '
            + '        ISNULL(b.LST_MONY, 0)    LST_MONY,                '
            + '        ISNULL(b.JAN_MONY, 0)    JAN_MONY,                '
            + '        ISNULL(b.FEB_MONY, 0)    FEB_MONY,                '
            + '        ISNULL(b.MAR_MONY, 0)    MAR_MONY,                '
            + '        ISNULL(b.APR_MONY, 0)    APR_MONY,                '
            + '        ISNULL(b.MAY_MONY, 0)    MAY_MONY,                '
            + '        ISNULL(b.JUN_MONY, 0)    JUN_MONY,                '
            + '        ISNULL(b.JUL_MONY, 0)    JUL_MONY,                '
            + '        ISNULL(b.AUG_MONY, 0)    AUG_MONY,                '
            + '        ISNULL(b.SEP_MONY, 0)    SEP_MONY,                '
            + '        ISNULL(b.OCT_MONY, 0)    OCT_MONY,                '
            + '        ISNULL(b.NOV_MONY, 0)    NOV_MONY,                '
            + '        ISNULL(b.DEC_MONY, 0)    DEC_MONY,                '
            + '        b.REGUSR                 REGUSR                   '
            + '   from                                                   '
            + '       (                                                  '
            + '         select /*+ rule */                               '
            + '                REGDTE,                                   '
            + '                SLP_ACT_CD,                               '
            + '                FIS_DTE,                                  '
            + '                SEQNO,                                    '
            + '                ROWNO,                                    '
            + '                C_MONY,                                   '
            + '                D_MONY,                                   '
            + '                COST_UNT,                                 '
            + '                ACCT_CD,                                  '
            + '                DET_REQ_NO,                               '
            + '                VENDOR,                                   '
            + '                HOSPI,                                    '
            + '                DEPT_CD,                                  '
            + '                COMMENTS,                                 '
            + '                BNK_CD,                                   '
            + '                ACCNO,                                    '
            + '                MGTNO                                     '
            + '           from GCPSLPFT                                  '
            + '          where FIS_DTE = :iFIS_DTE                       '
            + '            and REGDTE  = :iREGDTE                        '
            + '            and SLP_CD  = ''2''                           '
            + '            and SLP_ACT_CD = ''1''                        '
            + '            and SEQNO   = :iSEQNO                         '
            + '            and DEPT_CD = :iDEPT_CD                       '
            + '            and DET_REQ_NO IS NOT NULL                    '
            + '        ) a,                                              '
            + '          GCRPLCOT b                                      '
            + '  where a.HOSPI      = b.HOSPI                            '
            + '    and a.VENDOR     = b.VENDOR_CD                        '
            + '    and a.DET_REQ_NO = b.DET_REQ_NO                       '
            + '    and a.DEPT_CD    = b.DEPT_CD                          '
            + '    and a.ACCT_CD    = b.ACCT_CD                          '
            + '    and a.COST_UNT   = b.COST_UNT                         '
            + '    and (CASE SUBSTRING(b.SUBM_EDTE,5,2) WHEN ''01'' THEN JAN_MARK			'
            + '                                         WHEN ''02'' THEN FEB_MARK                 '
            + '                                         WHEN ''03'' THEN MAR_MARK                 '
            + '                                         WHEN ''04'' THEN APR_MARK                 '
            + '                                         WHEN ''05'' THEN MAY_MARK                 '
            + '                                         WHEN ''06'' THEN JUN_MARK                 '
            + '                                         WHEN ''07'' THEN JUL_MARK                 '
            + '                                         WHEN ''08'' THEN AUG_MARK                 '
            + '                                         WHEN ''09'' THEN SEP_MARK                 '
            + '                                         WHEN ''10'' THEN OCT_MARK                 '
            + '                                         WHEN ''11'' THEN NOV_MARK                 '
            + '                                         WHEN ''12'' THEN DEC_MARK END) IS NULL    '
            + '  order by a.FIS_DTE, a.REGDTE, a.SEQNO, a.ROWNO';

         // 신규등록일때 빈 쿼리를 열기 위함...
         if Sender = BitBtnReg then
         begin
            Parameters.ParamByName('iREGDTE').Value := '99999999';
            Parameters.ParamByName('iSEQNO').Value := '';
            Parameters.ParamByName('iFIS_DTE').Value := '';
            Parameters.ParamByName('iDEPT_CD').Value := '';
         end
         else
         begin
            Parameters.ParamByName('iSEQNO').Value := CDSet3.FieldByName('SEQNO').AsString;
            Parameters.ParamByName('iREGDTE').Value := CDSet3.FieldByName('REGDTE').AsString;
            Parameters.ParamByName('iFIS_DTE').Value := CDSet3.FieldByName('FIS_DTE').AsString;
            Parameters.ParamByName('iDEPT_CD').Value := s_DEPT_CD;
         end;

         Open;
      end;

      // 전표번호,등록일자
      CDSet1.Last;
      // 바로 전의 입력된 값을 저장한다.
      iLastRowNo := StrToIntDef(CDSet1.FieldByName('ROWNO').AsString, 0);
      sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
      sTITLE := CDSet1.FieldByName('TEXT').AsString;
      sVENDOR := CDSet1.FieldByName('VENDOR_CD').AsString;
      sSEQNO := CDSet1.FieldByName('S_SEQNO').AsString;
      sREGDTE := CDSet1.FieldByName('REGDTE').AsString;
      fHOSPI := CDSet1.FieldByName('HOSPI').AsString;
      fREGDTE := CDSet1.FieldByName('REGDTE').AsString;
      fCONTNO := CDSet1.FieldByName('CONTACT_NO').AsString;
      fVENDOR := CDSet1.FieldByName('VENDOR_CD').AsString;
      if CDSet1.FieldByName('ACCT_CD').AsString <> gsGIACCT_CD then
         fACCT_CD := CDSet1.FieldByName('ACCT_CD').AsString;
      fCOSTUNT := CDSet1.FieldByName('COST_UNT').AsString;
      fCONTSDTE := CDSet1.FieldByName('CONT_SDTE').AsString;
      fCONTEDTE := CDSet1.FieldByName('CONT_EDTE').AsString;
      fCONTMONY := CDSet1.FieldByName('CONT_MONY').AsFloat;
      fSUBMSDTE := CDSet1.FieldByName('SUBM_SDTE').AsString;
      fSUBMEDTE := CDSet1.FieldByName('SUBM_EDTE').AsString;
      fSUBMITCD := CDSet1.FieldByName('SUBMIT_CD').AsString;
      // 납입기간이 만료된 것은 납입만료일자를 Clear한다.
      if fCONTEDTE = fSUBMEDTE then
         fSUBMEDTE := '';
      if sSEQNO = '' then
         sSEQNO := '000';
      PnlSEQNO.Caption := sSEQNO;

      CDSet1.First;
      CDSet1.EnableControls;

      // 최근의 입력했던 값을 저장한다.
      sTITLE := CDSet1.FieldByName('TEXT').AsString;
      sVENDOR := CDSet1.FieldByName('VENDOR_CD').AsString;

      // 회계처리단계에 따른 처리
      CheckEnabled(CDSet3.FieldByName('SLP_ACT_CD').AsString);

      //하단 각 박스에 대한 세팅을 실시한다.
      //사업장
      DBLC_HOspi.KeyValue := CDSet1.FieldByName('HOSPI').Value;

      if CDSet1.FieldByName('REGDTE').AsString <> '' then
      begin
         sREGDTE := CDSet1.FieldByName('REGDTE').AsString;
         pnl_RegDte.Caption := Copy(sREGDTE, 1, 4) + '-' + Copy(sREGDTE, 5, 2) + '-' + Copy(sREGDTE, 7, 2);
      end
      else
         pnl_RegDte.Caption := gSysDate_1;

      //회계일자
      if (CDSet3.FieldByName('FIS_DTE').AsString <> '') then
         Dtp_FisDte.Date := StrToDate2(CDSet3.FieldByName('FIS_DTE').AsString);

      //차변금액의 합계를 구하는 루틴.
      GetSlipSum(Sender);

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 히계처리단계에 따른 처리

procedure TGC8400S.CheckEnabled(wSlpActCd: string);
var
   Enabled: Boolean;
begin
   if (wSlpActCd < '7') and (wSlpActCd <> '3') then
      Enabled := True
   else
      Enabled := False;

   BitBtnAllDel.Enabled := Enabled;
   BitBtnPri.Enabled := Enabled;
   BitBtnNew.Enabled := Enabled;
   BitBtnDel.Enabled := Enabled;
   BitBtnSav.Enabled := Enabled;

   pnl_DataArea.Enabled := Enabled;
end;

procedure TGC8400S.DS1DataChange(Sender: TObject; Field: TField);
var
   wMony: Double;
begin
   // 차변금액 저장
   if (Field = CDSet1C_MONY) then
      fC_MONY := CDSet1.FieldByName('C_MONY').AsFloat;
   if (Field = CDSet1D_MONY) then
      fD_MONY := CDSet1.FieldByName('D_MONY').AsFloat;

   // 계정체크
   if (CDSet1.State <> dsInsert) or (CDSet1.FieldByName('ACCT_CD').AsString <> '') then
   begin
      if CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD then
         exit;

      if (Field = CDSet1ACCT_CD) and
         (CDSet1.FieldByName('ACCT_CD').Value <> Null) and
         (CDSet1.FieldByName('LuACCT_CD').Value = Null) then
      begin
         MessageDlgTimer('입력계정이 아닙니다.');
         CDSet1.FieldByName('ACCT_CD').Value := Null;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
         Exit;
      end
      else
         CDSetAC.Locate('ACCT_CD', VarArrayOf([CDSet1.FieldByName('ACCT_CD').AsString])[0], []);
   end;

   //계정에 대한 세팅을 실시
   if (CDSet1.State in [dsEdit, dsInsert]) and (Field = CDSet1ACCT_CD) then
   begin
      // 선수임대료의 납입금액 = 계약금액 / 1.1
      if CDSet1.FieldByName('ACCT_CD').AsString = '21910' then
      begin
         if (DBE_ContMony.Text = '0') or (DBE_ContMony.Text = '') then
            exit;

         CDSet1.Edit;
         wMony := StrToFloat(Format('%.f', [StrToFloat(DeleteComma(DBE_ContMony.Text)) / 1.1]));
         // 원단위에서 사사오입을 한다. ex) 365 -> 370, 362 -> 360
         CDSet1.FieldByName('SUBM_MONY').AsFloat :=
            StrToFloat(Format('%.f', [(wMony + 5) / 10])) * 10;
      end;

      // 용역비계정은 계약번호가 필요없다.
      if Copy(CDSet1.FieldByName('ACCT_CD').AsString, 1, 2) = '64' then
      begin
         DBE_ContactNo.Text := '';
         DBE_ContactNo.Enabled := False;
         lbl_ContactNo.Font.Color := clGray;
      end
      else
      begin
         lbl_ContactNo.Font.Color := clNavy;
         DBE_ContactNo.Enabled := True;
      end;
   end;

   if CDSet3.Active then
   begin
      // 당좌예금계정인 경우 자료를 수정할 수 없다.
      if (CDSet3.FieldByName('SLP_ACT_CD').AsString < '7') and
         (CDSet3.FieldByName('SLP_ACT_CD').AsString <> '3') then
      begin
         if (CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD) and
            (CDSet1.FieldByName('FLAG').AsString = '') then
         begin
            CDSet1.LockType := ltReadOnly;
            Pnl_DataArea.Enabled := False;
         end
         else
         begin
            CDSet1.LockType := ltBatchOptimistic;
            Pnl_DataArea.Enabled := True;
         end;
      end;
   end;
end;

procedure TGC8400S.BitBtnRegClick(Sender: TObject);
begin
   DetailEnabledChange(Self, Pnl_DataArea, True);

   fD_SUM := 0;
   fC_SUM := 0;
   sCOST_UNT := '';
   sTITLE := '';
   sVENDOR := '';
   fHOSPI := '';
   fREGDTE := '';
   fCONTNO := '';
   fVENDOR := '';
   fACCT_CD := '';
   fCOSTUNT := '';
   fCONTSDTE := '';
   fCONTEDTE := '';
   fCONTMONY := 0;
   fSUBMSDTE := '';
   fSUBMEDTE := '';
   fSUBMITCD := '';
   iLastRowNo := 0;                               //신규최종행번호
   sREGDTE := '';                                 //등록일자.
   sSEQNO := '000';                               //신규전표번호.
   PnlSEQNO.Caption := '000';
   pnl_RegDte.Caption := gSysDate_1;
   Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

   CheckEnabled('');

   // 신규등록일때 빈쿼리를 열기 위함...(JJY)
   with CDSet1 do
   begin
      Close;
      LockType := ltBatchOptimistic;
      Sql.Clear;
      SQL.Text := ' select '' ''                    FLAG,                    '
         + '        a.HOSPI                  OLD_HOSPI,               '
         + '        a.ACCT_CD                OLD_ACCT_CD,             '
         + '        b.VENDOR_CD              OLD_VENDOR_CD,           '
         + '        a.SEQNO                  OLD_SEQNO,               '
         + '        b.CONT_SDTE              OLD_CONT_SDTE,           '
         + '        b.CONT_EDTE              OLD_CONT_EDTE,           '
         + '        a.DEPT_CD                OLD_DEPT_CD,             '
         + '        (CASE b.SUBMIT_CD WHEN ''1'' THEN ''년'' WHEN ''2'' THEN ''반기'' WHEN ''3'' THEN ''분기'' WHEN ''4'' THEN ''월'' ELSE '''' END)   CaSUBMIT_CD, '
         + '        a.REGDTE                 REGDTE, 		             '
         + '        a.FIS_DTE                FIS_DTE,                 '
         + '        a.SLP_ACT_CD             SLP_ACT_CD,              '
         + '        a.SEQNO                  S_SEQNO,                 '
         + '        a.BNK_CD                 BNK_CD,                  '
         + '        a.ACCNO                  ACCNO,                   '
         + '        a.MGTNO                  MGTNO,                   '
         + '        a.ROWNO                  ROWNO,                   '
         + '        a.C_MONY                 C_MONY,                  '
         + '        a.D_MONY                 D_MONY,                  '
         + '        a.COST_UNT               COST_UNT,                '
         + '        a.DET_REQ_NO             DET_REQ_NO,              '
         + '        a.COMMENTS               COMMENTS,                '
         + '        b.HOSPI                  HOSPI,                   '
         + '        a.SEQNO                  R_SEQNO,                 '
         + '        a.ACCT_CD                ACCT_CD,                 '
         + '        (CASE b.CONTACT_NO WHEN ''*'' THEN '''' ELSE b.CONTACT_NO END) CONTACT_NO, '
         + '        b.VENDOR_CD              VENDOR_CD,               '
         + '        b.TEXT                   TEXT,                    '
         + '        b.CONT_SDTE              CONT_SDTE,               '
         + '        b.CONT_EDTE              CONT_EDTE,               '
         + '        b.SUBMIT_CD              SUBMIT_CD,               '
         + '        b.SUBM_SDTE              SUBM_SDTE,               '
         + '        b.SUBM_EDTE              SUBM_EDTE,               '
         + '        a.DEPT_CD                DEPT_CD,                 '
         + '        ISNULL(b.SUBM_MONY,0)    SUBM_MONY,               '
         + '        ISNULL(b.CONT_MONY,0)    CONT_MONY,               '
         + '        ISNULL(b.BASE_MONY,0)    BASE_MONY,               '
         + '        ISNULL(b.LST_MONY, 0)    LST_MONY,                '
         + '        ISNULL(b.JAN_MONY, 0)    JAN_MONY,                '
         + '        ISNULL(b.FEB_MONY, 0)    FEB_MONY,                '
         + '        ISNULL(b.MAR_MONY, 0)    MAR_MONY,                '
         + '        ISNULL(b.APR_MONY, 0)    APR_MONY,                '
         + '        ISNULL(b.MAY_MONY, 0)    MAY_MONY,                '
         + '        ISNULL(b.JUN_MONY, 0)    JUN_MONY,                '
         + '        ISNULL(b.JUL_MONY, 0)    JUL_MONY,                '
         + '        ISNULL(b.AUG_MONY, 0)    AUG_MONY,                '
         + '        ISNULL(b.SEP_MONY, 0)    SEP_MONY,                '
         + '        ISNULL(b.OCT_MONY, 0)    OCT_MONY,                '
         + '        ISNULL(b.NOV_MONY, 0)    NOV_MONY,                '
         + '        ISNULL(b.DEC_MONY, 0)    DEC_MONY,                '
         + '        b.REGUSR                 REGUSR                   '
         + '   from                                                   '
         + '       (                                                  '
         + '         select /*+ rule */                               '
         + '                REGDTE,                                   '
         + '                SLP_ACT_CD,                               '
         + '                FIS_DTE,                                  '
         + '                SEQNO,                                    '
         + '                ROWNO,                                    '
         + '                C_MONY,                                   '
         + '                D_MONY,                                   '
         + '                COST_UNT,                                 '
         + '                ACCT_CD,                                  '
         + '                DET_REQ_NO,                               '
         + '                VENDOR,                                   '
         + '                HOSPI,                                    '
         + '                DEPT_CD,                                  '
         + '                COMMENTS,                                 '
         + '                BNK_CD,                                   '
         + '                ACCNO,                                    '
         + '                MGTNO                                     '
         + '           from GCPSLPFT                                  '
         + '          where FIS_DTE = ''9999''                        '
         + '        ) a,                                              '
         + '          GCRPLCOT b                                      '
         + '  where a.HOSPI      = b.HOSPI                            '
         + '    and a.VENDOR     = b.VENDOR_CD                        '
         + '    and a.DET_REQ_NO = b.DET_REQ_NO                       '
         + '    and a.DEPT_CD    = b.DEPT_CD                          '
         + '    and a.ACCT_CD    = b.ACCT_CD                          '
         + '    and a.COST_UNT   = b.COST_UNT                         '
         + '    and (CASE SUBSTRING(b.SUBM_EDTE,5,2) WHEN ''01'' THEN JAN_MARK		            	'
         + '                                         WHEN ''02'' THEN FEB_MARK                 '
         + '                                         WHEN ''03'' THEN MAR_MARK                 '
         + '                                         WHEN ''04'' THEN APR_MARK                 '
         + '                                         WHEN ''05'' THEN MAY_MARK                 '
         + '                                         WHEN ''06'' THEN JUN_MARK                 '
         + '                                         WHEN ''07'' THEN JUL_MARK                 '
         + '                                         WHEN ''08'' THEN AUG_MARK                 '
         + '                                         WHEN ''09'' THEN SEP_MARK                 '
         + '                                         WHEN ''10'' THEN OCT_MARK                 '
         + '                                         WHEN ''11'' THEN NOV_MARK                 '
         + '                                         WHEN ''12'' THEN DEC_MARK END) IS NULL    '
         + '  order by a.HOSPI, a.SLP_ACT_CD, a.REGDTE, a.SEQNO, a.ROWNO, b.ACCT_CD, b.CONT_SDTE, b.CONT_EDTE, b.SUBM_SDTE, b.SUBM_EDTE, b.SEQNO ';
      Open;
      Append;
   end;
   DBGrid1.SelectedIndex := 2;
   DBGrid1.SetFocus;
end;

procedure TGC8400S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
      else
      begin
         if pnl_DataArea.Enabled then
            DTP_FisDte.SetFocus;
      end;
   end;
end;

procedure TGC8400S.DBLC_VendorClick(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   DBE_Vendor.Text := DBLC_Vendor.KeyValue;
   CDSet1.Edit;
   CDSet1.FieldByName('VENDOR_CD').Value := DBLC_Vendor.KeyValue;
end;

procedure TGC8400S.DBE_VendorChange(Sender: TObject);
begin
   DBLC_Vendor.KeyValue := UpperCase(DBE_Vendor.Text);
end;

procedure TGC8400S.DTP_FisDteChange(Sender: TObject);
var
   sFIS_DTE: string;
begin
   if (not CDSet1.Active) then
      Exit;
   CDSet1.Edit;
   // 날짜가 수정됨
   Dtp_FisDte.Tag := 1;
   // 회계처리된 전표의 날짜는 수정할 수 없다.
   sFIS_DTE := CDSet1.FieldByName('FIS_DTE').AsString;
end;

procedure TGC8400S.CDSet3CalcFields(DataSet: TDataSet);
begin
   with CDSet3 do
   begin
      if FieldByName('SLP_ACT_CD').Value = '7' then
         FieldByName('CaSAC').Value := FieldByName('LuSLP_CD').Value + FieldByName('LuSAC').Value
      else
         FieldByName('CaSAC').Value := FieldByName('LuSAC').Value;
   end;

   // 전체출력 레포트
   CDSet3.FieldByName('c_MONEY').AsString := '金' +
      To_KorNumber(CDSet3.FieldByName('D_SUM').AsFloat) + '원정' + '(' +
      FloatToStrF(CDSet3.FieldByName('D_SUM').AsFloat, ffCurrency, 15, 0) + ')';
   CDSet3.FieldByName('c_TITLE').AsString := '지출결의요청서';

   // 자동지출전표인 경우에는 작성부서를 '원무과'로 세팅.
   CDSet3.FieldByName('c_DEPT').AsString := CDSet3.FieldByName('LuDEPT_CD').AsString;
   CDSet3.FieldByName('c_SheetNo').AsString := CDSet3.FieldByName('FIS_DTE').AsString + '-' +
      '2' + '-' +
      CDSet3.FieldByName('SEQNO').AsString;
end;

procedure TGC8400S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = DBLCCU then
         Edt_COSTUNT.Text := '';
   end;
end;

procedure TGC8400S.BitBtnAllDelClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
   wSLP_ACT_CD: string;
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
      Exit;

   // 전표처리코드
   wSLP_ACT_CD := CDSet3.FieldByName('SLP_ACT_CD').AsString;
   if wSLP_ACT_CD >= '7' then
   begin
      MessageDlg('회계처리된 전표는 삭제할 수 없습니다.', mtInformation, [mbOK], 0);
      Exit;
   end;

   if ((s_DEPT_CD <> gsAC) and (wSLP_ACT_CD < '7')) or
      ((s_DEPT_CD = gsAC) and (wSLP_ACT_CD < '7')) or
      ((s_USERID = gsAdmin) and (wSLP_ACT_CD < '8')) then
   begin
      if MessageDlg('선택하신 지출전표를 삭제하시겠습니까?', mtInformation, [mbOk, mbCancel], 0) = mrOK then
      begin
         // 삭제 쿼리
         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);
         try
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' delete GCPSLPFT '
               + '  where REGDTE  = ''' + CDSet3.FieldByName('REGDTE').AsString + ''''
               + '    and SLP_CD  = ''' + CDSet3.FieldByName('SLP_CD').AsString + ''''
               + '    and SEQNO   = ''' + CDSet3.FieldByName('SEQNO').AsString + '''';
            wQuery.ExecSQL;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('삭제 중 에러가 발생했습니다.!!' + #13#10 + E.Message);
               Exit;
            end;
         end;
         wRc := commit_work(wQuery);
         wQuery.Destroy;

         CDSet3.Delete;
         CDSet3.DisableControls;
         CDSet3.Close;
         CDSet3.Open;
         CDSet3.EnableControls;

         MessageDlg('전표삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
      end;
   end;
end;

procedure TGC8400S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   // 납입방법코드조회.
   Rg_SumCd.ItemIndex := StrToIntDef(CDSet1.FieldByName('SUBMIT_CD').AsString, 0) - 1;
end;

procedure TGC8400S.DBGrid1ColExit(Sender: TObject);
begin
   // 당좌예금계정체크
   if (DBGrid1.SelectedIndex = 2) or (DBGrid1.SelectedIndex = 3) then
   begin
      if (CDSet1.State in [dsEdit, dsInsert]) and (CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD) then
      begin
         MessageDlg('보통예금계정은 자동으로 입력이되므로' + Chr(13) +
            '입력하실 필요가 없습니다.', mtInformation, [mbOK], 0);
         CDSet1.FieldByName('ACCT_CD').AsString := '';
         Pnl_DataArea.Enabled := True;
         DBGrid1.SelectedIndex := 3;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
      end
      else
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
   end
end;

end.

