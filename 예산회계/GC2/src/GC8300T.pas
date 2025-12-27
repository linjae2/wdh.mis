unit GC8300T;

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
   ComCtrls,
   Grids,
   Db,
   DBClient,
   Buttons,
   DBGrids,
   ExtCtrls,
   DBCtrls,
   Mask,
   Variants,
   ADODB;

type
   TGC8300S = class(TForm)
      DS2: TDataSource;
      Panel1: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      Panel2: TPanel;
      BitBtnSel: TBitBtn;
      BitBtnIncome: TBitBtn;
      BitBtnEnd: TBitBtn;
      rg_ConfYn: TRadioGroup;
      Timer1: TTimer;
      Panel5: TPanel;
      Label5: TLabel;
      Pnl_DSum: TPanel;
      pnl_CSum: TPanel;
      Panel3: TPanel;
      DBGrid1: TDBGrid;
      BitBtnNew: TBitBtn;
      BitBtnDel: TBitBtn;
      BitBtnSav: TBitBtn;
      BitBtnGa: TBitBtn;
      Label6: TLabel;
      pnl_Mony: TPanel;
      Label4: TLabel;
      pnl_Hospi: TPanel;
      pnl_Dept: TPanel;
      BitBtn2: TBitBtn;
      CDSet2: TADOQuery;
      CDSet2IDTE: TStringField;
      CDSet2SEQNO: TIntegerField;
      CDSet2ACCNO: TStringField;
      CDSet2MONY: TBCDField;
      CDSet2INNAME: TStringField;
      CDSet2IN_BNK: TStringField;
      CDSet2FIS_DTE: TStringField;
      CDSet2CONF_DTE: TStringField;
      CDSet2CONF_YN: TStringField;
      CDSet2CONF_DEPT: TStringField;
      CDSet2SLP_NO: TStringField;
      CDSet2REG_USR: TStringField;
      CDSet2CaSeqNo: TIntegerField;
      CDSet2LuBNK_CD: TStringField;
      CDSet2CaDEPT: TStringField;
      CDSet2CaHOSPI: TStringField;
      CDSet1: TADOQuery;
      CDSet1LuHOSPI1: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1LuFUNDS_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet1CaRowNo: TIntegerField;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1HOSPI: TStringField;
      CDSet1VALID: TStringField;
      CDSet1DET_REQ_NO: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1OCC_DTE: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1UPDT_DTE: TStringField;
      CDSet1UPDTPS: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1FUNDS_CD: TStringField;
      CDSet1RPLC_SLPNO: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1TITLE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1BNK_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1MGTNO: TStringField;
      CDSet1BIL_CD: TStringField;
      CDSet1BIL_NO: TStringField;
      CDSet1CUR_CD: TStringField;
      CDSet1EXC_RAT: TBCDField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1SVG_TRS_CD: TStringField;
      CDSet1MGTITEM1: TStringField;
      CDSet1MGTITEM2: TStringField;
      CDSet1MGTITEM3: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1FLAG: TStringField;
      DS1: TDataSource;
      CDSetDelta: TADOQuery;
      CDSetAC: TADOQuery;
      CDSetCU: TADOQuery;
      DSCU: TDataSource;
      DSVC: TDataSource;
      CDSetVC: TADOQuery;
      CDSetACCNO: TADOQuery;
      Panel6: TPanel;
      Panel4: TPanel;
      Label31: TLabel;
      Label29: TLabel;
      Label7: TLabel;
      Label23: TLabel;
      Label22: TLabel;
      St_RegDte: TPanel;
      PnlSEQNO: TPanel;
      DBE_DeptCd: TDBEdit;
      DBLCDeptCd: TDBLookupComboBox;
      DBLC_IHospi: TDBLookupComboBox;
      Dtp_FisDte: TDateTimePicker;
      Pnl_DataArea: TPanel;
      Label11: TLabel;
      Label25: TLabel;
      Label3: TLabel;
      Bevel1: TBevel;
      Edt_IDept: TDBEdit;
      DBLCBoxCU0: TDBLookupComboBox;
      Dbe_Vendor: TDBEdit;
      DBLCBoxVC: TDBLookupComboBox;
      DBE_COMMENTS: TDBEdit;
      RBtn2: TRadioButton;
      RBtn1: TRadioButton;
      RBtn4: TRadioButton;
      RBtn3: TRadioButton;
      Splitter1: TSplitter;
      Panel7: TPanel;
      DBGrid: TDBGrid;
      bbtnDateSelector: TBitBtn;
    CDSetVendor_P: TADOQuery;
    CDSetVendor_PVENDOR_CD: TStringField;
    CDSetVendor_PVENDOR_NM: TStringField;
    Label8: TLabel;
    DBEdit1: TDBEdit;
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtnSavClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBGridKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet2BeforeInsert(DataSet: TDataSet);
      procedure rg_ConfYnClick(Sender: TObject);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure BitBtnIncomeClick(Sender: TObject);
      procedure DBGrid1CellClick(Column: TColumn);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure RBtn1Click(Sender: TObject);
      procedure Timer1Timer(Sender: TObject);
      procedure CDSet2BeforePost(DataSet: TDataSet);
      procedure BitBtnGaClick(Sender: TObject);
      procedure CDSet2AfterPost(DataSet: TDataSet);
      procedure DBLCBoxCU0Click(Sender: TObject);
      procedure Edt_IDeptChange(Sender: TObject);
      procedure DBLCBoxVCClick(Sender: TObject);
      procedure Dbe_VendorChange(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBGrid1EditButtonClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      rv: Integer;
      procedure OpenQuery;                        // 입력쿼리열기
      procedure GetSlipSum(Sender: TObject);      // 차변금액합계
      procedure DisplaySumMony;                   // 금액합산
      function InsertINCOME: Boolean;             // 1113계정자동입력
      function CheckMGTNO(sBNKCD, sACCNO: string): string; // 관리번호조회
      procedure CheckACCT_CD(const sACCT_CD: string); // 입력계정체크
      function SaveGCSLNFIT: Integer;             // 수입금미확인내역저장
      //    function  CheckINPUT( sMONY : Double ) : Boolean;    // 보통계정금액체크
   public
      { Public declarations }
   end;

var
   GC8300S: TGC8300S;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC8200T,
   GC9001T,
   gca_p_80;

var
   fMONY: Extended;
   fD_MONY, fD_SUM: Extended;
   fC_MONY, fC_SUM: Extended;
   fDelCount, iLastRowNo: Integer;
   sTITLE, sVENDOR, sBIL_CD: string;
   sCOST_UNT, sCHECKNO: string;
   sCOMMENTS: string;
   sIDTE: string;
   eIDTE: string;

   {$R *.DFM}

procedure TGC8300S.FormCreate(Sender: TObject);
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
      //예산배정방법코드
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

   // 계정코드테이블 조회
   CDSetAC.Close;
   CDSetAC.Open;

   //거래처
   CDSetVC.Close;
   CDSetVC.Open;

   // 신청부서를 전체 책임회계단위로 선택할 수 있게 수정 (2005-01-04)
   CDSetCU.Clone(GCCmnDMS.CDSetCU1);
end;

procedure TGC8300S.FormShow(Sender: TObject);
begin
   rv := 0;
   eIDTE := '';

   // 일자세팅.
   Pnl_Hospi.Caption := gUserHospiNm;
   Pnl_Dept.Caption := gUserDeptNm;
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);

   // Initialize
   sTITLE := '';
   sVENDOR := '';
   sCOMMENTS := '';
   sBIL_CD := '';
   sCHECKNO := '';
   PnlSEQNO.Caption := '';
   fD_SUM := 0;
   fC_SUM := 0;
   fMONY := 0;
   Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

   BitBtnGa.Visible := True;
end;

// 조회

procedure TGC8300S.BitBtnSelClick(Sender: TObject);
begin
//// 2007-07-05 (+)
   eIDTE := '';
//////////////
   try
      Screen.Cursor := crHourGlass;

      // 수입금 미확인내역 조회
      with CDSet2 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := 'select IDTE,	SEQNO, ACCNO,	MONY, INNAME, IN_BNK, FIS_DTE, CONF_DTE, CONF_YN, CONF_DEPT, REG_USR, SLP_NO'
            + '  from GCSLNFIT                              '
            + ' where IDTE BETWEEN :iDTE1 AND :iDTE2        '
            + '   and CONF_YN LIKE RTRIM(:iCONF_YN) + ''%'' '
            + '   and ISNULL(CONF_DTE,'''') = ''''          '
            + ' order by IDTE DESC, IN_BNK                  ';

         Parameters.ParamByName('iDTE1').Value := FormatDateTime('YYYYMMDD', DTP1.Date);
         Parameters.ParamByName('iDTE2').Value := FormatDateTime('YYYYMMDD', DTP2.Date);
         Parameters.ParamByName('iCONF_YN').Value := IntToStr(rg_ConfYn.ItemIndex);

         // 이부분을 안주면 행번호가 이상하게 채번됨....(0421)
         Open;
         Last;
         EnableControls;
      end;

      Pnl_Mony.Caption := '0';
      fMONY := 0;

      if CDSet2.RecordCount = 0 then
         exit;

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 종료

procedure TGC8300S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 화면닫기

procedure TGC8300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

// 1113계정을 입력한다.

function TGC8300S.InsertINCOME: Boolean;
var
   wMony: Double;
   wBNKCD: string;
   wVendor: string;
   wMGTNO: string;
begin
   Result := False;

   // 제일처음의 증빙코드와 거래처를 가져온다.
   CDSet1.DisableControls;
   CDSet1.First;
   sBIL_CD := CDSet1.FieldByName('BIL_CD').AsString;
   wVendor := CDSet1.FieldByName('VENDOR').AsString;
   CDSet1.EnableControls;

   // 가수금인 경우 계좌별로 1113계정을 입력해야 한다.
   if rg_ConfYn.ItemIndex = 0 then
   begin
      with CDSet2 do
      begin
         DisableControls;
         First;
         wMONY := 0;
         wBNKCD := CDSet2.FieldByName('IN_BNK').AsString;
         while not eof do
         begin
            // 확인일자가 있는 것만 체크한다.
            if Trim(FieldByName('CONF_DTE').AsString) <> '' then
            begin
               // 입금은행별로 금액을 합하여 보통계정으로 입력한다.
               if (wBNKCD <> CDSet2.FieldByName('IN_BNK').AsString) then
               begin
                  Prior;
                  // 관리번호
                  wMGTNO := CheckMGTNO(CDSet2.FieldByName('IN_BNK').AsString,
                     CDSet2.FieldByName('ACCNO').AsString);

                  // 기존의 보통계정으로 입력된 내용이 있으면 추가하지 않는다.
                  if CDSet1.Locate('ACCT_CD;BNK_CD;ACCNO;D_MONY',
                     VarArrayOf([gsSUACCT_CD,
                     CDSet2.FieldByName('IN_BNK').AsString,
                        CDSet2.FieldByName('ACCNO').AsString,
                        wMONY]), [loCaseInsensitive]) then
                     Break;

                  CDSet1.Append;
                  CDSet1.FieldByName('FLAG').Value := 'I';
                  CDSet1.FieldByName('ACCT_CD').Value := gsSUACCT_CD;
                  CDSet1.FieldByName('D_MONY').Value := wMONY;
                  CDSet1.FieldByName('BNK_CD').Value := CDSet2.FieldByName('IN_BNK').AsString;
                  CDSet1.FieldByName('ACCNO').Value := CDSet2.FieldByName('ACCNO').AsString;
                  CDSet1.FieldByName('VENDOR').Value := wVENDOR;
                  CDSet1.FieldByName('BIL_CD').Value := sBIL_CD;
                  CDSet1.FieldByName('MGTNO').Value := wMGTNO;

                  if sBIL_CD = '1' then
                  begin
                     RBtn1.Checked := True;
                     RBtn1Click(RBtn1);
                  end
                  else
                     if sBIL_CD = '2' then
                  begin
                     RBtn2.Checked := True;
                     RBtn1Click(RBtn2);
                  end
                  else
                     if sBIL_CD = '5' then
                  begin
                     RBtn4.Checked := True;
                     RBtn1Click(RBtn4);
                  end
                  else
                     if sBIL_CD = '3' then
                  begin
                     RBtn3.Checked := True;
                     RBtn1Click(RBtn3);
                  end;

                  CDSet1.Post;

                  Next;
                  wMONY := 0;
               end;

               wMONY := wMony + CDSet2.FieldByName('MONY').AsFloat;
               ;
            end;

            wBNKCD := CDSet2.FieldByName('IN_BNK').AsString;
            Next;
         end;

         EnableControls;
      end;

      // 관리번호
      wMGTNO := CheckMGTNO(CDSet2.FieldByName('IN_BNK').AsString,
         CDSet2.FieldByName('ACCNO').AsString);

      // 기존의 보통계정으로 입력된 내용이 있으면 추가하지 않는다.
      if CDSet1.Locate('ACCT_CD;BNK_CD;ACCNO;D_MONY',
         VarArrayOf([gsSUACCT_CD,
         CDSet2.FieldByName('IN_BNK').AsString,
            CDSet2.FieldByName('ACCNO').AsString,
            wMONY]), [loCaseInsensitive]) then
      begin
         Result := True;
         Exit;
      end;

      CDSet1.Append;
      CDSet1.FieldByName('FLAG').Value := 'I';
      CDSet1.FieldByName('ACCT_CD').Value := gsSUACCT_CD;
      CDSet1.FieldByName('D_MONY').Value := wMONY;
      CDSet1.FieldByName('BNK_CD').Value := CDSet2.FieldByName('IN_BNK').AsString;
      CDSet1.FieldByName('ACCNO').Value := CDSet2.FieldByName('ACCNO').AsString;
      CDSet1.FieldByName('VENDOR').Value := wVENDOR;
      CDSet1.FieldByName('BIL_CD').Value := sBIL_CD;
      CDSet1.FieldByName('MGTNO').Value := wMGTNO;

      if sBIL_CD = '1' then
      begin
         RBtn1.Checked := True;
         RBtn1Click(RBtn1);
      end
      else
         if sBIL_CD = '2' then
      begin
         RBtn2.Checked := True;
         RBtn1Click(RBtn2);
      end
      else
         if sBIL_CD = '5' then
      begin
         RBtn4.Checked := True;
         RBtn1Click(RBtn4);
      end
      else
         if sBIL_CD = '3' then
      begin
         RBtn3.Checked := True;
         RBtn1Click(RBtn3);
      end;

      CDSet1.Post;
   end
      // 일반미확인내역입력
   else
   begin
      // 기존의 보통계정으로 입력된 내용이 있으면 추가하지 않는다.
      if CDSet1.Locate('ACCT_CD', gsSUACCT_CD, [loCaseInsensitive]) then
      begin
         Result := True;
         Exit;
      end;

      // 관리번호
      wMGTNO := CheckMGTNO(CDSet2.FieldByName('IN_BNK').AsString,
         CDSet2.FieldByName('ACCNO').AsString);
      CDSet1.Append;
      CDSet1.FieldByName('FLAG').Value := 'I';
      CDSet1.FieldByName('ACCT_CD').Value := gsSUACCT_CD;
      CDSet1.FieldByName('D_MONY').Value := fMONY;
      CDSet1.FieldByName('BNK_CD').Value := CDSet2.FieldByName('IN_BNK').AsString;
      CDSet1.FieldByName('ACCNO').Value := CDSet2.FieldByName('ACCNO').AsString;
      CDSet1.FieldByName('BIL_CD').Value := sBIL_CD;
      CDSet1.FieldByName('VENDOR').Value := wVENDOR;
      CDSet1.FieldByName('MGTNO').Value := wMGTNO;
      CDSet1.Post;

      if sBIL_CD = '1' then
      begin
         RBtn1.Checked := True;
         RBtn1Click(RBtn1);
      end
      else
         if sBIL_CD = '2' then
      begin
         RBtn2.Checked := True;
         RBtn1Click(RBtn2);
      end
      else
         if sBIL_CD = '5' then
      begin
         RBtn4.Checked := True;
         RBtn1Click(RBtn4);
      end
      else
         if sBIL_CD = '3' then
      begin
         RBtn3.Checked := True;
         RBtn1Click(RBtn3);
      end;
   end;

   Result := True;
end;

// 은행,계좌에 해당하는 관리번호를 조회

function TGC8300S.CheckMGTNO(sBNKCD, sACCNO: string): string;
begin
   Result := '';
   with CDSetACCNO do
   begin
      Close;
      ;
      Parameters.ParamByName('iFUNDS_KND_CD').Value := '1';
      Parameters.ParamByName('iACCT_CD').Value := gsSUACCT_CD;
      Parameters.ParamByName('iBNK_CD').Value := sBNKCD;
      Parameters.ParamByName('iACCNO').Value := sACCNO;
      Open;
   end;
   Result := CDSetACCNO.FieldByName('SEQNO').AsString;
end;

// 저장

procedure TGC8300S.BitBtnSavClick(Sender: TObject);
var
   i, j: Integer;
   Rows: Integer;
   US: Variant;
   FIS_DTE: Variant;
   SLP_CD: Variant;
   SEQNO: Variant;
   ROWNO: Variant;
   HOSPI: Variant;
   VALID: Variant;
   OCC_DTE: Variant;
   REGDTE: Variant;
   REG_USR: Variant;
   UPDT_DTE: Variant;
   UPDTPS: Variant;
   DEPT_CD: Variant;
   COST_UNT: Variant;
   FUNDS_KND_CD: Variant;
   ACCT_CD: Variant;
   D_MONY: Variant;
   C_MONY: Variant;
   FUNDS_CD: Variant;
   BUD_AGRE_NO: Variant;
   DET_REQ_NO: Variant;
   RPLC_SLPNO: Variant;
   SLP_ACT_CD: Variant;
   TITLE: Variant;
   VENDOR: Variant;
   BNK_CD: Variant;
   ACCNO: Variant;
   MGTNO: Variant;
   BIL_CD: Variant;
   BIL_NO: Variant;
   CUR_CD: Variant;
   EXC_RAT: Variant;
   SDTE: Variant;
   EDTE: Variant;
   COMMENTS: Variant;
   SVG_TRS_CD: Variant;
   MGTITEM1: Variant;
   MGTITEM2: Variant;
   MGTITEM3: Variant;
   CHECK_NO: Variant;
   EXENM: Variant;
   BUD_SEQNO: Variant;
   GUBUN: Variant;
   GUBUN1: Variant;
   P_VENDOR_CD: Variant;
   o_SEQNO: Variant;
   wState: string;
begin
     try
        if (not CDSet1.Active) then
           exit;

        if (CDSet2.State in [dsEdit, dsInsert]) then
           CDSet2.Post;
           
        if (CDSet1.State in [dsEdit, dsInsert]) then
           CDSet1.Post;

        // 1113금액이 없으면 처리하지 않는다.
        if fMony = 0 then begin
           DBGrid.SelectedIndex := 8;
           DBGrid.SetFocus;
           MessageDlgTimer('11113 계정금액이 없습니다.' + #13 + ' 수입금 미확인내역을 확인하십시오.(확인일자를 지정하십시오.)');
           Exit;
        end;

        if not InsertINCOME then
           Exit;

        ShowWait(112);
        Application.ProcessMessages;

        CDSet1.AfterScroll := nil;
        CDSet1.LockType := ltBatchOptimistic;
        Pnl_DataArea.Enabled := True;

        // 차대변의 금액이 틀릴경우 틀린 금액만큼 당좌계정으로 처리해준다.
        if pnl_DSUM.Caption <> pnl_CSUM.Caption then begin
           MessageDlg('차변금액의 합계와 대변금액의 합계가 일치하지 않습니다.' + #13 + '원무과로 문의바랍니다. ', mtInformation, [mbOK], 0);
           DBGrid1.SetFocus;
           Abort;
        end;

        CDSet1.Disablecontrols;                     //2002-06-26
        CDSet1.Filtered := False;                   //2002-06-26
        CDSet1.Enablecontrols;

        // 총 처리건수
        Rows := CDSet1.RecordCount + fDelCount;

        //메모리를 할당한다.
        US := VarArrayCreate([0, Rows - 1], VarOleStr);
        FIS_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
        SLP_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
        ROWNO := VarArrayCreate([0, Rows - 1], VarOleStr);
        HOSPI := VarArrayCreate([0, Rows - 1], VarOleStr);
        VALID := VarArrayCreate([0, Rows - 1], VarOleStr);
        OCC_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
        REGDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
        REG_USR := VarArrayCreate([0, Rows - 1], VarOleStr);
        UPDT_DTE := VarArrayCreate([0, Rows - 1], VarOleStr);
        UPDTPS := VarArrayCreate([0, Rows - 1], VarOleStr);
        DEPT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        COST_UNT := VarArrayCreate([0, Rows - 1], VarOleStr);
        FUNDS_KND_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        ACCT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        D_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
        C_MONY := VarArrayCreate([0, Rows - 1], VarOleStr);
        FUNDS_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        BUD_AGRE_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
        DET_REQ_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
        RPLC_SLPNO := VarArrayCreate([0, Rows - 1], VarOleStr);
        SLP_ACT_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        TITLE := VarArrayCreate([0, Rows - 1], VarOleStr);
        VENDOR := VarArrayCreate([0, Rows - 1], VarOleStr);
        BNK_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        ACCNO := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTNO := VarArrayCreate([0, Rows - 1], VarOleStr);
        BIL_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        BIL_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
        CUR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        EXC_RAT := VarArrayCreate([0, Rows - 1], VarOleStr);
        SDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
        EDTE := VarArrayCreate([0, Rows - 1], VarOleStr);
        COMMENTS := VarArrayCreate([0, Rows - 1], VarOleStr);
        SVG_TRS_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTITEM1 := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTITEM2 := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTITEM3 := VarArrayCreate([0, Rows - 1], VarOleStr);
        CHECK_NO := VarArrayCreate([0, Rows - 1], VarOleStr);
        EXENM := VarArrayCreate([0, Rows - 1], VarOleStr);
        BUD_SEQNO := VarArrayCreate([0, Rows - 1], VarOleStr);
        GUBUN := VarArrayCreate([0, Rows - 1], VarOleStr);
        GUBUN1 := VarArrayCreate([0, Rows - 1], VarOleStr);
        P_VENDOR_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
        o_SEQNO := VarArrayCreate([0, 0], VarOleStr);

        // CDSet Copy
        CDSetDelta.Clone(CDSet1);
        CDSetDelta.First;
        
        i := 0;
        while not CDSetDelta.EOF do begin
              // Flag
              wState := CDSetDelta.FieldByName('FLAG').AsString;

              //삭제된 데이타
              if wState = 'D' then begin
                 US[i] := 'D';
                 
                 REGDTE[i] := CDSetDelta.FieldByName('REGDTE').AsString;
                 SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
                 SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
                 ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
                 // 한번에 한건씩만 처리하기 위함.

                 i := i + 1;

                 CDSetDelta.Next;
                 Continue;
              end;

              //입력된 데이타
              if (wState = 'I') then begin
                 US[i] := 'I';
                 FIS_DTE[i] := DateToStr2(Dtp_FisDte.Date);
                 SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
                 SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
                 ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
                 HOSPI[i] := CDSetDelta.FieldByName('HOSPI').AsString;
                 VALID[i] := CDSetDelta.FieldByName('VALID').AsString;
                 OCC_DTE[i] := CDSetDelta.FieldByName('OCC_DTE').AsString;
                 REGDTE[i] := CDSetDelta.FieldByName('REGDTE').AsString;
                 REG_USR[i] := s_UserID;
                 UPDT_DTE[i] := CDSetDelta.FieldByName('UPDT_DTE').AsString;
                 UPDTPS[i] := CDSetDelta.FieldByName('UPDTPS').AsString;
                 DEPT_CD[i] := CDSetDelta.FieldByName('DEPT_CD').AsString;
                 COST_UNT[i] := CDSetDelta.FieldByName('COST_UNT').AsString;
                 FUNDS_KND_CD[i] := CDSetDelta.FieldByName('FUNDS_KND_CD').AsString;
                 ACCT_CD[i] := CDSetDelta.FieldByName('ACCT_CD').AsString;
                 C_MONY[i] := CDSetDelta.FieldByName('C_MONY').AsString;
                 D_MONY[i] := CDSetDelta.FieldByName('D_MONY').AsString;
                 FUNDS_CD[i] := CDSetDelta.FieldByName('FUNDS_CD').AsString;
                 BUD_AGRE_NO[i] := CDSetDelta.FieldByName('BUD_AGRE_NO').AsString;
                 DET_REQ_NO[i] := CDSetDelta.FieldByName('DET_REQ_NO').AsString;
                 RPLC_SLPNO[i] := CDSetDelta.FieldByName('RPLC_SLPNO').AsString;
                 SLP_ACT_CD[i] := CDSetDelta.FieldByName('SLP_ACT_CD').AsString;
                 TITLE[i] := CDSetDelta.FieldByName('TITLE').AsString;
                 VENDOR[i] := CDSetDelta.FieldByName('VENDOR').AsString;
                 BNK_CD[i] := CDSetDelta.FieldByName('BNK_CD').AsString;
                 ACCNO[i] := CDSetDelta.FieldByName('ACCNO').AsString;
                 MGTNO[i] := CDSetDelta.FieldByName('MGTNO').AsString;
                 BIL_CD[i] := CDSetDelta.FieldByName('BIL_CD').AsString;
                 BIL_NO[i] := CDSetDelta.FieldByName('BIL_NO').AsString;
                 CUR_CD[i] := CDSetDelta.FieldByName('CUR_CD').AsString;
                 EXC_RAT[i] := CDSetDelta.FieldByName('EXC_RAT').AsString;
                 SDTE[i] := CDSetDelta.FieldByName('SDTE').AsString;
                 EDTE[i] := CDSetDelta.FieldByName('EDTE').AsString;
                 COMMENTS[i] := CDSetDelta.FieldByName('COMMENTS').AsString;
                 SVG_TRS_CD[i] := CDSetDelta.FieldByName('SVG_TRS_CD').AsString;
                 MGTITEM1[i] := CDSetDelta.FieldByName('MGTITEM1').AsString;
                 MGTITEM2[i] := CDSetDelta.FieldByName('MGTITEM2').AsString;
                 MGTITEM3[i] := CDSetDelta.FieldByName('MGTITEM3').AsString;
                 CHECK_NO[i] := CDSetDelta.FieldByName('CHECK_NO').AsString;
                 P_VENDOR_CD[i] := ''; //CDSetDelta.FieldByName('P_VENDOR_CD').AsString;
                 EXENM[i] := 'GC2';
                 BUD_SEQNO[i] := 1;
                 GUBUN[i] := '1';
                 
                 // 한번에 한건씩만 처리하기 위함.
                 i := i + 1;

                 CDSetDelta.Next;
                 Continue;
              end;

              //수정된 데이타나 지출예정일자를 변경시킬 경우
              if (wState = 'U') or (Dtp_FisDte.Tag = 1) then begin
                 US[i] := 'U';
                 FIS_DTE[i] := DateToStr2(Dtp_FisDte.Date);
                 SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
                 SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
                 ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
                 HOSPI[i] := CDSetDelta.FieldByName('HOSPI').AsString;
                 VALID[i] := CDSetDelta.FieldByName('VALID').AsString;
                 OCC_DTE[i] := CDSetDelta.FieldByName('OCC_DTE').AsString;
                 REGDTE[i] := CDSetDelta.FieldByName('REGDTE').AsString;
                 REG_USR[i] := CDSetDelta.FieldByName('REG_USR').AsString;
                 UPDT_DTE[i] := CDSetDelta.FieldByName('UPDT_DTE').AsString;
                 UPDTPS[i] := CDSetDelta.FieldByName('UPDTPS').AsString;
                 DEPT_CD[i] := CDSetDelta.FieldByName('DEPT_CD').AsString;
                 COST_UNT[i] := CDSetDelta.FieldByName('COST_UNT').AsString;
                 FUNDS_KND_CD[i] := CDSetDelta.FieldByName('FUNDS_KND_CD').AsString;
                 ACCT_CD[i] := CDSetDelta.FieldByName('ACCT_CD').AsString;
                 D_MONY[i] := CDSetDelta.FieldByName('D_MONY').AsString;
                 C_MONY[i] := CDSetDelta.FieldByName('C_MONY').AsString;
                 FUNDS_CD[i] := CDSetDelta.FieldByName('FUNDS_CD').AsString;
                 BUD_AGRE_NO[i] := CDSetDelta.FieldByName('BUD_AGRE_NO').AsString;
                 DET_REQ_NO[i] := CDSetDelta.FieldByName('DET_REQ_NO').AsString;
                 RPLC_SLPNO[i] := CDSetDelta.FieldByName('RPLC_SLPNO').AsString;
                 SLP_ACT_CD[i] := '1';
                 TITLE[i] := CDSetDelta.FieldByName('TITLE').AsString;
                 VENDOR[i] := CDSetDelta.FieldByName('VENDOR').AsString;
                 BNK_CD[i] := CDSetDelta.FieldByName('BNK_CD').AsString;
                 ACCNO[i] := CDSetDelta.FieldByName('ACCNO').AsString;
                 MGTNO[i] := CDSetDelta.FieldByName('MGTNO').AsString;
                 BIL_CD[i] := CDSetDelta.FieldByName('BIL_CD').AsString;
                 BIL_NO[i] := CDSetDelta.FieldByName('BIL_NO').AsString;
                 CUR_CD[i] := CDSetDelta.FieldByName('CUR_CD').AsString;
                 EXC_RAT[i] := CDSetDelta.FieldByName('EXC_RAT').AsString;
                 SDTE[i] := CDSetDelta.FieldByName('SDTE').AsString;
                 EDTE[i] := CDSetDelta.FieldByName('EDTE').AsString;
                 COMMENTS[i] := CDSetDelta.FieldByName('COMMENTS').AsString;
                 SVG_TRS_CD[i] := CDSetDelta.FieldByName('SVG_TRS_CD').AsString;
                 MGTITEM1[i] := CDSetDelta.FieldByName('MGTITEM1').AsString;
                 MGTITEM2[i] := CDSetDelta.FieldByName('MGTITEM2').AsString;
                 MGTITEM3[i] := CDSetDelta.FieldByName('MGTITEM3').AsString;
                 CHECK_NO[i] := CDSetDelta.FieldByName('CHECK_NO').AsString;
                 P_VENDOR_CD[i] := ''; 
                 EXENM[i] := 'GC2';
                 BUD_SEQNO[i] := 1;
                 GUBUN[i] := '1';
                 
                 if CDSetDelta.FieldByName('FIS_DTE').AsString <> '' then
                    FIS_DTE[i] := DateToStr2(Dtp_FisDte.Date);
                 if CDSetDelta.FieldByName('SLP_CD').AsString <> '' then
                    SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
                 if CDSetDelta.FieldByName('SEQNO').AsString <> '' then
                    SEQNO[i] := CDSetDelta.FieldByName('SEQNO').AsString;
                 if CDSetDelta.FieldByName('ROWNO').AsString <> '' then
                    ROWNO[i] := CDSetDelta.FieldByName('ROWNO').AsString;
                 if CDSetDelta.FieldByName('HOSPI').AsString <> '' then
                    HOSPI[i] := CDSetDelta.FieldByName('HOSPI').AsString;
                 if CDSetDelta.FieldByName('VALID').AsString <> '' then
                    VALID[i] := CDSetDelta.FieldByName('VALID').AsString;
                 if CDSetDelta.FieldByName('OCC_DTE').AsString <> '' then
                    OCC_DTE[i] := CDSetDelta.FieldByName('OCC_DTE').AsString;
                 if CDSetDelta.FieldByName('REGDTE').AsString <> '' then
                    REGDTE[i] := CDSetDelta.FieldByName('REGDTE').AsString;
                 if CDSetDelta.FieldByName('REG_USR').AsString <> '' then
                    REG_USR[i] := s_UserID;           
                 if CDSetDelta.FieldByName('UPDT_DTE').AsString <> '' then
                    UPDT_DTE[i] := CDSetDelta.FieldByName('UPDT_DTE').AsString;
                 if CDSetDelta.FieldByName('UPDTPS').AsString <> '' then
                    UPDTPS[i] := CDSetDelta.FieldByName('UPDTPS').AsString;
                 if CDSetDelta.FieldByName('DEPT_CD').AsString <> '' then
                    DEPT_CD[i] := CDSetDelta.FieldByName('DEPT_CD').AsString;
                 if CDSetDelta.FieldByName('COST_UNT').AsString <> '' then
                    COST_UNT[i] := CDSetDelta.FieldByName('COST_UNT').AsString;
                 if CDSetDelta.FieldByName('FUNDS_KND_CD').AsString <> '' then
                    FUNDS_KND_CD[i] := CDSetDelta.FieldByName('FUNDS_KND_CD').AsString;
                 if CDSetDelta.FieldByName('ACCT_CD').AsString <> '' then
                    ACCT_CD[i] := CDSetDelta.FieldByName('ACCT_CD').AsString;
                 if CDSetDelta.FieldByName('D_MONY').AsString <> '' then
                    D_MONY[i] := CDSetDelta.FieldByName('D_MONY').AsString;
                 if CDSetDelta.FieldByName('C_MONY').AsString <> '' then
                    C_MONY[i] := CDSetDelta.FieldByName('C_MONY').AsString;
                 if CDSetDelta.FieldByName('FUNDS_CD').AsString <> '' then
                    FUNDS_CD[i] := CDSetDelta.FieldByName('FUNDS_CD').AsString;
                 if CDSetDelta.FieldByName('BUD_AGRE_NO').AsString <> '' then
                    BUD_AGRE_NO[i] := CDSetDelta.FieldByName('BUD_AGRE_NO').AsString;
                 if CDSetDelta.FieldByName('DET_REQ_NO').AsString <> '' then
                    DET_REQ_NO[i] := CDSetDelta.FieldByName('DET_REQ_NO').AsString;
                 if CDSetDelta.FieldByName('RPLC_SLPNO').AsString <> '' then
                    RPLC_SLPNO[i] := CDSetDelta.FieldByName('RPLC_SLPNO').AsString;
                 if CDSetDelta.FieldByName('SLP_ACT_CD').AsString <> '' then
                    SLP_ACT_CD[i] := '1';
                 if CDSetDelta.FieldByName('TITLE').AsString <> '' then
                    TITLE[i] := CDSetDelta.FieldByName('TITLE').AsString;
                 if CDSetDelta.FieldByName('VENDOR').AsString <> '' then
                    VENDOR[i] := CDSetDelta.FieldByName('VENDOR').AsString;
                 if CDSetDelta.FieldByName('BNK_CD').AsString <> '' then
                    BNK_CD[i] := CDSetDelta.FieldByName('BNK_CD').AsString;
                 if CDSetDelta.FieldByName('ACCNO').AsString <> '' then
                    ACCNO[i] := CDSetDelta.FieldByName('ACCNO').AsString;
                 if CDSetDelta.FieldByName('MGTNO').AsString <> '' then
                    MGTNO[i] := CDSetDelta.FieldByName('MGTNO').AsString;
                 if CDSetDelta.FieldByName('BIL_CD').AsString <> '' then
                    BIL_CD[i] := CDSetDelta.FieldByName('BIL_CD').AsString;
                 if CDSetDelta.FieldByName('BIL_NO').AsString <> '' then
                    BIL_NO[i] := CDSetDelta.FieldByName('BIL_NO').AsString;
                 if CDSetDelta.FieldByName('CUR_CD').AsString <> '' then
                    CUR_CD[i] := CDSetDelta.FieldByName('CUR_CD').AsString;
                 if CDSetDelta.FieldByName('EXC_RAT').AsString <> '' then
                    EXC_RAT[i] := CDSetDelta.FieldByName('EXC_RAT').AsString;
                 if CDSetDelta.FieldByName('SDTE').AsString <> '' then
                    SDTE[i] := CDSetDelta.FieldByName('SDTE').AsString;
                 if CDSetDelta.FieldByName('EDTE').AsString <> '' then
                    EDTE[i] := CDSetDelta.FieldByName('EDTE').AsString;
                 if CDSetDelta.FieldByName('COMMENTS').AsString <> '' then
                    COMMENTS[i] := CDSetDelta.FieldByName('COMMENTS').AsString;
                 if CDSetDelta.FieldByName('SVG_TRS_CD').AsString <> '' then
                    SVG_TRS_CD[i] := CDSetDelta.FieldByName('SVG_TRS_CD').AsString;
                 if CDSetDelta.FieldByName('MGTITEM1').AsString <> '' then
                    MGTITEM1[i] := CDSetDelta.FieldByName('MGTITEM1').AsString;
                 if CDSetDelta.FieldByName('MGTITEM2').AsString <> '' then
                    MGTITEM2[i] := CDSetDelta.FieldByName('MGTITEM2').AsString;
                 if CDSetDelta.FieldByName('MGTITEM3').AsString <> '' then
                    MGTITEM3[i] := CDSetDelta.FieldByName('MGTITEM3').AsString;
                 if CDSetDelta.FieldByName('CHECK_NO').AsString <> '' then
                    CHECK_NO[i] := CDSetDelta.FieldByName('CHECK_NO').AsString;

                 i := i + 1;
                 
                 CDSetDelta.Next;
                 Continue;
              end;

              CDSetDelta.Next;
        end;

        // gca_p_80 의 gca_p_80.pc
        try
           rv := gca_p_GCPSLPFT(inttostr(i),
                                US,
                                FIS_DTE,
                                SLP_CD,
                                SEQNO,
                                ROWNO,
                                HOSPI,
                                VALID,
                                OCC_DTE,
                                REGDTE,
                                REG_USR,
                                UPDT_DTE,
                                UPDTPS,
                                DEPT_CD,
                                COST_UNT,
                                FUNDS_KND_CD,
                                ACCT_CD,
                                D_MONY,
                                C_MONY,
                                FUNDS_CD,
                                BUD_AGRE_NO,
                                DET_REQ_NO,
                                RPLC_SLPNO,
                                SLP_ACT_CD,
                                TITLE,
                                VENDOR,
                                BNK_CD,
                                ACCNO,
                                MGTNO,
                                BIL_CD,
                                BIL_NO,
                                CUR_CD,
                                EXC_RAT,
                                SDTE,
                                EDTE,
                                COMMENTS,
                                SVG_TRS_CD,
                                MGTITEM1,
                                MGTITEM2,
                                MGTITEM3,
                                CHECK_NO,
                                EXENM,
                                BUD_SEQNO,
                                GUBUN,
                                GUBUN1,
                                P_VENDOR_CD,
                                '',
                                o_SEQNO);
                                
           //Panel에 전표번호를 보여준다.
           if VarToStr(SEQNO[0]) = '000' then
              PnlSEQNO.Caption := VarToStr(o_SEQNO[0]);

           //TP Server 작업이 성공적으로 수행된 경우
           if rv > 0 then begin
              if (VarToStr(SEQNO[0]) = '000') then begin
                 //이부분에서 필수입력항목이 입력되지 않았다는 Message가 나온다.
                 CDSet1.DisableControls;
                 CDSet1.Tag := 1;
                 CDSet1.First;

                 while not CDSet1.Eof do begin
                       CDSet1.Edit;
                       CDSet1.FieldByName('SEQNO').Value := VarToStr(o_SEQNO[0]);
                       CDSet1.Post;
                       CDSet1.Next;
                 end;

                 CDSet1.Tag := 0;
                 CDSet1.EnableControls;
              end;

              Timer1.Enabled := True;
              fDelCount := 0;                       // 삭제된 건수 다시 리셋한다.

              MessageDlgTimer('수입결의 전표처리가 완료되었습니다...');

              sIDTE := '';
              eIDTE := '';
              sTITLE := '';
              sVENDOR := '';
              sCOMMENTS := '';
              sBIL_CD := '';
              sCHECKNO := '';

              fD_SUM := 0;
              fC_SUM := 0;
              fMONY := 0;

              PnlSEQNO.Caption := '';
              Pnl_DSum.Caption := '0';
              Pnl_CSum.Caption := '0';
              Pnl_Mony.Caption := '0';
           end;

           // 전표처리가 끝나면 수입금미확인내역 처리를 한다.
           if rv > 0 then begin
              if SaveGCSLNFIT = 0 then
                 Exit;
           end;

           if Sender <> nil then begin
              CDSet1.Active := False;
              DBGrid1.ReadOnly := True;
              BitBtnNew.Enabled := False;
              BitBtnDel.Enabled := False;
              BitBtnSav.Enabled := False;
              Pnl_DataArea.Enabled := False;
              Pnl_DataArea.Enabled := False;
           end;

        finally
               //메모리를 해제한다.
               Dtp_FisDte.Tag := 0;
               VarClear(US);
               VarClear(FIS_DTE);
               VarClear(SLP_CD);
               VarClear(SEQNO);
               VarClear(ROWNO);
               VarClear(HOSPI);
               VarClear(VALID);
               VarClear(OCC_DTE);
               VarClear(REGDTE);
               VarClear(REG_USR);
               VarClear(UPDT_DTE);
               VarClear(UPDTPS);
               VarClear(DEPT_CD);
               VarClear(COST_UNT);
               VarClear(FUNDS_KND_CD);
               VarClear(ACCT_CD);
               VarClear(D_MONY);
               VarClear(C_MONY);
               VarClear(FUNDS_CD);
               VarClear(BUD_AGRE_NO);
               VarClear(DET_REQ_NO);
               VarClear(RPLC_SLPNO);
               VarClear(SLP_ACT_CD);
               VarClear(TITLE);
               VarClear(VENDOR);
               VarClear(BNK_CD);
               VarClear(ACCNO);
               VarClear(MGTNO);
               VarClear(BIL_CD);
               VarClear(BIL_NO);
               VarClear(CUR_CD);
               VarClear(EXC_RAT);
               VarClear(SDTE);
               VarClear(EDTE);
               VarClear(COMMENTS);
               VarClear(SVG_TRS_CD);
               VarClear(MGTITEM1);
               VarClear(MGTITEM2);
               VarClear(MGTITEM3);
               VarClear(CHECK_NO);
               VarClear(EXENM);
               VarClear(GUBUN);
               VarClear(P_VENDOR_CD);
               VarClear(o_SEQNO);
        end;

     finally
            CDSet1.AfterScroll := CDSet1AfterScroll;
            HideWait;
     end;
end;

// 금액의 합계를 계산한다.

procedure TGC8300S.DisplaySumMony;
begin
   // 가수금, 일반미확인액 조회
   if Rg_ConfYn.ItemIndex = 0 then
   begin
      with CDSet2 do
      begin
         DisableControls;
         First;
         fMONY := 0;
         while not eof do
         begin
            if (Trim(FieldByName('CONF_DTE').AsString) <> '') then
               fMONY := fMONY + CDSet2.FieldByName('MONY').AsFloat;
            Next;
         end;
         Last;
         EnableControls;
      end;
   end
   else
      fMONY := fMONY + CDSet2.FieldByName('MONY').AsFloat;
   Pnl_Mony.Caption := FloatToStrF(fMONY, ffCurrency, 15, 0);
end;

// 화면 닫기시 체크사항.

procedure TGC8300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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
                  BitBtnSavClick(nil);

                  // 차대변의 금액이 틀릴경우 틀린 금액만큼 당좌계정으로 처리해준다.
                  if pnl_DSUM.Caption <> pnl_CSUM.Caption then
                  begin
                     CanClose := False;
                     Abort;
                  end;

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

// Grid KeyPress

procedure TGC8300S.DBGridKeyPress(Sender: TObject; var Key: Char);
var
   wRecNo: Integer;
begin
   if Key = #13 then
   begin
//// 2007-07-05 (*)
//      if not CDSet2.Eof then
      if CDSet2.RecNo <= CDSet2.RecordCount then
////////////////////////////////
      begin
         sIDTE := CDSet2.FieldByName('IDTE').AsString;
         if (eIDTE <> '') and (sIDTE <> eIDTE) then
         begin
            MessageDlgTimer('입금일자가 동일하지 않습니다. 확인하십시요!.');
            CDSet2.CancelUpdates;
            DBGrid.SetFocus;
            Abort;
         end;
//// 2007-07-05 (+)
         if DateFail(Trim(CDSet2.FieldByName('CONF_DTE').AsString)) then
///////////////////
            eIDTE := sIDTE;

         // Focus 주기 위함 (2004-09-03)
         wRecNo := CDSet2.RecNo;
//// 2007-07-05 (*)
         if CDSet2.RecNo <= CDSet2.RecordCount then
         begin
            CDSet2.Next;
            CDSet2.RecNo := wRecNo + 1;
         end;
////////////////////////////
         DBGrid.SelectedIndex := 8;
         DBGrid.SetFocus;
      end;
   end;
end;

// 가수금 확인

procedure TGC8300S.BitBtnGaClick(Sender: TObject);
begin
   fD_SUM := 0;
   fC_SUM := 0;
   Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

   CDSet1.Close;
   OpenQuery;
end;

// 입력을 하기위하여 없는 데이타를 입력하여 쿼리를 오픈한다.

procedure TGC8300S.OpenQuery;
begin
   if not (CDSet2.Active) or (CDSet2.RecordCount = 0) then
      exit;

   try
      Screen.Cursor := crHourGlass;

      // 미확인내역 입력,수정상태이면 Post한다.
      if CDSet2.State in [dsEdit, dsInsert] then
         CDSet2.Post;

      BitBtnNew.Enabled := True;
      BitBtnDel.Enabled := True;
      BitBtnSav.Enabled := True;
      Pnl_DataArea.Enabled := True;
      DBGrid1.ReadOnly := False;
      Pnl_DataArea.Enabled := True;
      PnlSEQNO.Caption := '000';
      Dtp_FisDte.Date := StrToDate2(eIDTE);
      St_RegDte.Caption := gSysDate_1;

      RBtn1Click(RBtn2);
      RBtn2.Checked := True;

      //전표테이블을 조회하는 루틴.
      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         Sql.Text := 'select FIS_DTE,		                  '
            + ' 		  ISNULL(SLP_CD,'' '') SLP_CD,  '
            + '  		  SEQNO,	                      '
            + '  		  ROWNO,		                    '
            + '  		  HOSPI,                        '
            + '  		  VALID,                        '
            + '  		  DET_REQ_NO	,	                '
            + '  		  BUD_AGRE_NO	,	                '
            + '  		  ACCT_CD	,	                    '
            + ' 		  ISNULL(DEPT_CD,'' '') DEPT_CD,'
            + '  		  ISNULL(COST_UNT,'' '') COST_UNT,'
            + '  		  OCC_DTE	,	                    '
            + '  		  REGDTE	,	                    '
            + '  		  REG_USR	,	                    '
            + '  		  UPDT_DTE,	                    '
            + '  		  UPDTPS,	                      '
            + '  		  ISNULL(FUNDS_KND_CD,'' '') FUNDS_KND_CD, '
            + '  		  ISNULL(D_MONY,0)  D_MONY,	    '
            + '  		  ISNULL(C_MONY,0)  C_MONY,	    '
            + '  		  ISNULL(FUNDS_CD,'' '') FUNDS_CD, '
            + '  		  RPLC_SLPNO,	                  '
            + '  		  SLP_ACT_CD,                   '
            + '  		  TITLE	,                       '
            + '  		  ISNULL(VENDOR,'' '') VENDOR,  '
            + '  		  ISNULL(BNK_CD,'' '') BNK_CD,  '
            + '  		  ACCNO	,                       '
            + '  		  MGTNO	,                       '
            + '  		  BIL_CD,                       '
            + '  		  BIL_NO	,                     '
            + '  		  CUR_CD	,                     '
            + '  		  EXC_RAT	,                     '
            + '  		  SDTE	,                       '
            + '  		  EDTE	,                       '
            + '  		  COMMENTS,                     '
            + '  		  SVG_TRS_CD,                   '
            + '  		  MGTITEM1,	                    '
            + '  		  MGTITEM2,                     '
            + '  		  MGTITEM3,                     '
            + '       CHECK_NO,                     '
            + '  		  ''U'' 	FLAG                  '
            + '  from GCPSLPFT                      '
            + ' where REGDTE  = RTRIM(:iREGDTE)     '
            + '   and	SLP_CD  = RTRIM(:iSLP_CD)     '
            + '   and	SEQNO   = RTRIM(:iSEQNO)      '
            + '   and FIS_DTE LIKE RTRIM(:iFIS_DTE) + ''%'' '
            + '   and	DEPT_CD LIKE RTRIM(:iDEPT_CD) + ''%'' '
            + ' order by FIS_DTE, SLP_CD, SEQNO, ROWNO, HOSPI';

         Parameters.ParamByName('iREGDTE').Value := '';
         Parameters.ParamByName('iSLP_CD').Value := '9';
         Parameters.ParamByName('iSEQNO').Value := '';
         Parameters.ParamByName('iFIS_DTE').Value := '';
         Parameters.ParamByName('iDEPT_CD').Value := '';
         Open;
         First;
         EnableControls;
      end;

      CDSet1.Append;
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;

   finally
      Screen.Cursor := crDefault;
   end;
end;

// Grid Double Click

procedure TGC8300S.CDSet2BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC8300S.rg_ConfYnClick(Sender: TObject);
begin
   BitBtnNew.Enabled := False;
   BitBtnDel.Enabled := False;
   BitBtnSav.Enabled := False;
   Pnl_DataArea.Enabled := False;
   DBGrid1.ReadOnly := True;
   Pnl_DataArea.Enabled := False;
   BitBtnSelClick(Sender);
end;

procedure TGC8300S.CDSet2CalcFields(DataSet: TDataSet);
begin
   if CDSet2.RecNo > 0 then
      CDSet2.FieldByName('CaSeqNo').Value := CDSet2.RecNo
   else
      CDSet2.FieldByName('CaSeqNo').Value := CDSet2.RecordCount;
   CDSet2.FieldByName('CaHOSPI').AsString := gUserHospiNm;
   CDSet2.FieldByName('CaDEPT').AsString := gUserDeptNm;
end;

// 추가

procedure TGC8300S.BitBtnNewClick(Sender: TObject);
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

procedure TGC8300S.BitBtnDelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   // 삭제건수
   fDelCount := fDelCount + 1;

   CDSet1.Edit;
   CDSet1.FieldByName('FLAG').AsString := 'D';
   CDSet1.Post;

   // 삭제된 필드를 안 보여주기 위하여 필터링을 한다.
   CDSet1.DisableControls;
   CDSet1.Filtered := False;
   CDSet1.Filter := 'FLAG <> ''D''';
   CDSet1.Filtered := True;
   CDSet1.EnableControls;

   // 차변금액의 합계를 구하는 루틴.
   GetSlipSum(Sender);
end;

// 데이타 변경시

procedure TGC8300S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if CDSet1.FIeldByName('COST_UNT').AsString = '' then
      EDT_IDEPT.Text := sCOST_UNT;

   // 차변금액 저장
   if (Field = CDSet1D_MONY) then
      fD_MONY := CDSet1.FieldByName('D_MONY').AsFloat;
   // 대변금액 저장
   if (Field = CDSet1C_MONY) then
      fC_MONY := CDSet1.FieldByName('C_MONY').AsFloat;

   // 보통예금계정인 경우 자료를 수정할 수 없다.
   if (CDSet1.FieldByName('ACCT_CD').AsString = gsSUACCT_CD) and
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

   // 계정체크
   if (CDSet1.State <> dsInsert) or (CDSet1.FieldByName('ACCT_CD').AsString <> '') then
   begin
      if (Field = CDSet1ACCT_CD) and
         (CDSet1.FieldByName('ACCT_CD').Value <> Null) and
         (CDSet1.FieldByName('LuACCT_CD').Value = Null) then
      begin
         if CDSet1.FieldByName('ACCT_CD').AsString = gsSUACCT_CD then
            exit;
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
      CheckACCT_CD(CDSet1.FieldByName('ACCT_CD').AsString);

      // 보통예금계정
      if CDSet1.FieldByName('ACCT_CD').AsString = gsSUACCT_CD then
      begin
         CDSet1.FieldByName('D_MONY').Value := fMONY;
         CDSet1.FieldByName('BNK_CD').Value := CDSet2.FieldByName('IN_BNK').AsString;
         CDSet1.FieldByName('ACCNO').Value := CDSet2.FieldByName('ACCNO').AsString;
      end;

      if CDSet1.FieldByName('ACCT_CD').AsString = '11291' then
         MessageDlg('전도금계정(수입전표)은 대변금액만 입력이 가능합니다.', mtInformation, [mbOK], 0);
   end;
end;

// 번호, 금액계산

procedure TGC8300S.CDSet1CalcFields(DataSet: TDataSet);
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

// 차변금액의 합계를 구한다.

procedure TGC8300S.GetSlipSum(Sender: TObject);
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
      CDSet1.DisableControls;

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
      Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
      Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

      // 이부분을 안주면 행번호가 이상하게 채번됨....(0421)
      CDSet1.Last;
      CDSet1.EnableControls;
   end;
end;

// 계정체크

procedure TGC8300S.CheckACCT_CD(const sACCT_CD: string);
begin
   DBGrid1.Columns[5].ReadOnly := False;
   DBGrid1.Columns[6].ReadOnly := False;

   if sACCT_CD = '' then
   begin
      Label11.Enabled := False;
      Dbe_Vendor.Enabled := False;
      DBLCBoxVC.Enabled := False;
      Dbe_Vendor.Color := $00DADADA;
      DBLCBoxVC.Color := $00DADADA;
   end
   else
   begin
      // 전도금정산계정은 대변금액만 입력할 수 있다.
      if sACCT_CD = '11291' then
         DBGrid1.Columns[5].ReadOnly := True;

      with CDSetAC do
      begin
         if FieldByName('VENDOR_YN').Value = 'Y' then
         begin
            Label11.Enabled := True;
            Dbe_Vendor.Enabled := True;
            DBLCBoxVC.Enabled := True;
            Dbe_Vendor.Color := clWhite;
            DBLCBoxVC.Color := clWhite;
         end
         else
         begin
            Label11.Enabled := False;
            Dbe_Vendor.Text := '';
            Dbe_Vendor.Enabled := False;
            DBLCBoxVC.Enabled := False;
            Dbe_Vendor.Color := $00DADADA;
            DBLCBoxVC.Color := $00DADADA;
         end;
      end;
   end;
   if CDSetAC.FieldByName('NOFX_ACCT_YN').AsString <> 'Y' then
      Exit;
end;

procedure TGC8300S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if (CDSet1.FieldByName('FLAG').AsString = 'D') then
      exit;

   //계정과목 입력여부 확인
   if CDSet1.FieldByName('ACCT_CD').AsString = '' then
   begin
      MessageDlgTimer('계정과목을 입력하십시요.');
      DBGrid1.SelectedIndex := 2;
      Abort;
   end;

   //품명 입력여부 확인
   {
   if CDSet1.FieldByName('P_VENDOR_CD').AsString = '' then
   begin
      MessageDlgTimer('거래처를 입력하십시요.');
      DBGrid1.SelectedIndex := 4;
      DBGrid1.SetFocus;
      Abort;
   end;
   }

   //품명 입력여부 확인
   if CDSet1.FieldByName('TITLE').AsString = '' then
   begin
      MessageDlgTimer('품명을 입력하십시요.');
      DBGrid1.SelectedIndex := 6;
      DBGrid1.SetFocus;
      Abort;
   end;

   // 차변금액과 대변금액이 모두 있을때
   if (CDSet1.FieldByName('C_MONY').AsFloat = 0) and
      (CDSet1.FieldByName('D_MONY').AsFloat = 0) then
   begin
      MessageDlg('금액을 입력하십시오.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 7;
      DBGrid1.SetFocus;
      Abort;
   end;

   // 차변금액과 대변금액이 모두 있을때
   if (CDSet1.FieldByName('C_MONY').AsFloat > 0) and
      (CDSet1.FieldByName('D_MONY').AsFloat > 0) then
   begin
      MessageDlg('차변금액과 대변금액은 동시에 입력할 수 없습니다.', mtInformation, [mbOK], 0);
      DBGrid1.SelectedIndex := 7;
      DBGrid1.SetFocus;
      Abort;
   end;

   //신청부서 입력여부 확인
   if (CDSet1.FieldByName('COST_UNT').AsString = '') or (DBLCBoxCU0.Text = '') then
   begin
      MessageDlgTimer('신청부서를 입력하십시요.');
      Edt_IDept.SetFocus;
      Abort;
   end;

   if RBtn1.checked then
   begin
      if (Dbe_Vendor.Text = '') or (DBLCBoxVC.Text = '') then
      begin
         MessageDlgTimer('상대처를 선택 입력하십시요.');
         Dbe_Vendor.SetFocus;
         Abort;
         exit;
      end
      else
         if Dbe_comments.Text = '' then
      begin
         MessageDlgTimer('대표자명이나 지출수령자를 등록하십시요.');
         Dbe_comments.SetFocus;
         Abort;
         exit;
      end
   end;

   if RBtn2.checked then
   begin
      if (Dbe_Vendor.Text = '') or (DBLCBoxVC.Text = '') then
      begin
         MessageDlgTimer('부서를 입력하십시요.');
         Dbe_Vendor.SetFocus;
         Abort;
      end
      else
         if Dbe_comments.Text = '' then
      begin
         MessageDlgTimer('수령자를 등록하십시요.');
         Dbe_comments.SetFocus;
         Abort;
      end
   end;

   if RBtn3.checked then
   begin
      if Dbe_Vendor.Text = '' then
      begin
         MessageDlgTimer('기타 거래처를 입력하십시요.');
         Dbe_Vendor.SetFocus;
         Abort;
      end
   end;

   if RBtn4.checked then
   begin
      if Dbe_comments.Text = '' then
      begin
         MessageDlgTimer('개인 수령자를 등록하십시요.');
         Dbe_comments.SetFocus;
         Abort;
      end
   end;

   if (RBtn2.Checked) and (Length(DBE_Vendor.Text) > 5) then
   begin
      MessageDlg('부서로 등록시에는 부서코드 5자리만 입력이 가능합니다.', mtInformation, [mbOK], 0);
      DBE_Vendor.SetFocus;
      DBE_Vendor.SelectAll;
      Abort;
   end;

   //행번호
   if CDSet1.FieldByName('ROWNO').AsString = '' then
   begin
      CDSet1.FieldByName('ROWNO').ReadOnly := False;
      iLastRowNo := iLastRowNo + 1;
      DataSet.FieldByName('ROWNO').Value := iLastRowNo;
      CDSet1.FieldByName('ROWNO').ReadOnly := False;
   end;

   CDSet1.FieldByName('FIS_DTE').Value := DateToStr2(Dtp_FisDte.Date);
   CDSet1.FieldByName('OCC_DTE').Value := CDSet1.FieldByName('FIS_DTE').Value;
   CDSet1.FieldByName('REGDTE').Value := gSysDate;
   // 자금코드를 계정코드로 한다.
   CDSet1.FieldByName('FUNDS_CD').AsString := CDSet1.FieldByName('ACCT_CD').AsString;

   if CDSet1.FieldByName('D_MONY').AsString = '' then
      CDSet1.FieldByName('D_MONY').Value := 0;
   if CDSet1.FieldByName('C_MONY').AsString = '' then
      CDSet1.FieldByName('C_MONY').Value := 0;

   // 상대처, 은행코드, 거래처를 입력한다.
   if RBtn1.Checked then
      CDSet1.FieldByName('BIL_CD').Value := '1'
   else
      if RBtn2.Checked then
      CDSet1.FieldByName('BIL_CD').Value := '2'
   else
      if RBtn3.Checked then
      CDSet1.FieldByName('BIL_CD').Value := '3'
   else
      if RBtn4.Checked then
      CDSet1.FieldByName('BIL_CD').Value := '5';

   (* 현금(1111), 당좌예금(1112), 보통예금(1113), 이자수익(7110), 선급법인세(12911)인
      경우 예금처리구분을 설정 한다 *)
   if (CDSet1.FieldByName('ACCT_CD').AsString = '11114') or
      (CDSet1.FieldByName('ACCT_CD').AsString = '11111') or
      (CDSet1.FieldByName('ACCT_CD').AsString = '11113') or
      (CDSet1.FieldByName('ACCT_CD').AsString = '61130') or
      (CDSet1.FieldByName('ACCT_CD').AsString = '11221') then
   begin
      if CDSet1.FieldByname('ACCT_CD').AsString = '61130' then
         CDSet1.FieldByName('SVG_TRS_CD').Value := '6' (* 수입이자(원금불산입) *)
      else
         if CDSet1.FieldByName('ACCT_CD').AsString = '11221' then
         CDSet1.FieldByName('SVG_TRS_CD').Value := '9' (* 법인세지금 *)
      else
         CDSet1.FieldByName('SVG_TRS_CD').Value := '0' (* 불입       *)
   end;

   // 첫번째 행의 품명과 상대처를 저장한다.
   if (CDSet1.RecNo = 1) or (CDSet1.RecNo = -1) then
   begin
      sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
      sTITLE := CDSet1.FieldByName('TITLE').AsString;
      sVENDOR := CDSet1.FieldByName('VENDOR').AsString;
      sCOMMENTS := CDSet1.FieldByName('COMMENTS').AsString;
      sBIL_CD := CDSet1.FieldByName('BIL_CD').AsString;
      sCHECKNO := CDSet1.FieldByName('CHECK_NO').AsString;
   end
   else
   begin
      sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
   end;

   // 2건이상입력시 보통예금의 적요란은 맨처음 적요란 + '외 건' 으로 표시
   if (CDSet1.FieldByName('ACCT_CD').AsSTring = gsSUACCT_CD) and (CDSet1.RecordCount > 1) then
      CDSet1.FieldByName('TITLE').Value := sTitle + '외 ' + IntToStr(CDSet1.RecordCount - 1) + '건';
end;

// 수입금미확인내역 금액 합산

procedure TGC8300S.CDSet2AfterPost(DataSet: TDataSet);
begin
   DisplaySumMony;
end;

procedure TGC8300S.CDSet1NewRecord(DataSet: TDataSet);
begin
   fD_MONY := 0;
   fC_MONY := 0;
   CDSet1.FieldByName('FLAG').AsString := 'I';
   CDSet1.FieldByName('HOSPI').Value := gUserHospi; // 사업장구분
   CDSet1.FieldByName('COST_UNT').Value := sCOST_UNT; // 신청부서
   CDSet1.FieldByName('DEPT_CD').Value := s_DEPT_CD; // 작성부서
   CDSet1.FieldByName('FUNDS_KND_CD').Value := '1'; // 자금종류.
   CDSet1.FieldByName('TITLE').Value := sTitle;
   CDSet1.FieldByName('FIS_DTE').Value := DateToStr2(Dtp_FisDte.Date); //회계일자
   CDSet1.FieldByName('SEQNO').Value := '000';
   CDSet1.FieldByName('VENDOR').Value := sVENDOR;
   CDSet1.FieldByName('COMMENTS').Value := scomments;
   CDSet1.FieldByName('BIL_CD').Value := sBIL_CD;
   CDSet1.FieldByName('CHECK_NO').Value := sCHECKNO;
   CDSet1.FieldByName('SLP_CD').Value := '1';
   CDSet1.FieldByName('REGDTE').Value := gSysDate;
   CDSet1.FieldByName('SLP_ACT_CD').Value := '1';
   //CDSet1.FieldByName('P_VENDOR_CD').Value := '';
   CDSet1.FieldByName('EXC_RAT').Value := 0;

   DBGrid1.SelectedIndex := 2;
end;

procedure TGC8300S.BitBtnIncomeClick(Sender: TObject);
begin
   CreateChildForm(TForm(GC8200S), TGC8200S);
end;

procedure TGC8300S.DBGrid1CellClick(Column: TColumn);
begin
   if not CDSet1.Active then
      Exit;
   CheckACCT_CD(CDSet1.FieldByName('ACCT_CD').AsString);
end;

procedure TGC8300S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 1) then
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
      else
         if Pnl_DataArea.Enabled then
         Edt_IDept.SetFocus;
   end;
end;

procedure TGC8300S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TDBEdit(Sender) = Edt_IDept then
         DBLCBoxCU0.KeyValue := Edt_IDept.Text;
      if (TDBLookUpComboBox(Sender) = DBLCBoxVC) then
         DBLCBoxVC.KeyValue := DBE_Vendor.Text;
      if TDBEdit(Sender) = DBE_COMMENTS then
      begin
         if CDSet1.RecNo > 0 then
            CDSet1.Next
         else
            CDSet1.Append;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Exit;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC8300S.RBtn1Click(Sender: TObject);
begin
   DBLCBoxVC.ListSource := nil;
   DBLCBoxVC.KeyField := '';
   DBLCBoxVC.ListField := '';
   CDSet1.FieldByName('VENDOR').EditMask := '';
   DBE_Vendor.MaxLength := 0;

   if TRadioButton(Sender) = RBtn1 then
   begin
      DBLCBoxVC.ListSource := DSVC;
      ;
      DBLCBoxVC.KeyField := 'BIZSNO';
      DBLCBoxVC.ListField := 'VENDOR_NM';
      CDSet1.FieldByName('VENDOR').EditMask := '999-99-99999;0;';
      CDSet1.Edit;
      DBE_COMMENTS.Text := CDSetVC.FieldByName('PRESI').AsString;
   end
      // 상대처인 부서도 '책임회계단위'로만 입력되게 수정함 (2005-01-10)
   else
      if TRadioButton(Sender) = RBtn2 then
   begin
      DBLCBoxVC.ListSource := GCCmnDMS.DSCU1;
      DBLCBoxVC.KeyField := 'DEPT_CD';
      DBLCBoxVC.ListField := 'DEPT_NM';
      DBE_Vendor.MaxLength := 5;
   end;

   if (TRadioButton(Sender) = RBtn3) or (TRadioButton(Sender) = RBtn4) then
   begin
      if CDSet1.State in [dsEdit, dsInsert] then
      begin
         if DBE_Vendor.Enabled then
         begin
            DBE_Vendor.SetFocus;
            DBE_Vendor.SelectAll;
         end
         else
            DBE_COMMENTS.SetFocus;
      end;
   end;
end;

procedure TGC8300S.Timer1Timer(Sender: TObject);
begin
   HideWait;
   Timer1.Enabled := False;
end;

procedure TGC8300S.CDSet2BeforePost(DataSet: TDataSet);
begin
   if DateFail(Trim(CDSet2.FieldByName('CONF_DTE').AsString)) then
   begin
      MessageDlg('일자를 확인하십시오.', mtInformation, [mbOK], 0);
      DBGrid.SelectedIndex := 8;
      DBGrid.SetFocus;
      Abort;
   end;

   // 확인부서, 등록자 자동입력
   CDSet2.FieldByName('CONF_DEPT').AsString := s_DEPT_CD;
   CDSet2.FieldByName('REG_USR').AsString := gUserId;
//////// 2007-07-05 (+)
   if Trim(CDSet2.FieldByName('CONF_DTE').AsString) <> '' then
      eIDTE := CDSet2.FieldByName('IDTE').AsString;
///////////
end;

procedure TGC8300S.DBLCBoxCU0Click(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   Edt_IDept.Text := DBLCBoxCU0.KeyValue;
   CDSet1.Edit;
   CDSet1.FieldByName('COST_UNT').Value := DBLCBoxCU0.KeyValue;
end;

procedure TGC8300S.Edt_IDeptChange(Sender: TObject);
begin
   DBLCBOXCU0.KeyValue := UpperCase(EDT_IDept.Text);
end;

procedure TGC8300S.DBLCBoxVCClick(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   DBE_Vendor.Text := DBLCBoxVC.KeyValue;
   CDSet1.Edit;
   if RBtn1.Checked then
   begin
      CDSet1.FieldByName('COMMENTS').Value := CDSetVC.FieldByName('PRESI').AsString;
   end;
   CDSet1.FieldByName('VENDOR').Value := DBLCBoxVC.KeyValue;
end;

procedure TGC8300S.Dbe_VendorChange(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   sVendor := Dbe_Vendor.Text;
   sCOMMENTS := Dbe_COMMENTS.Text;
   DBLCBoxVC.KeyValue := Dbe_Vendor.Text;
end;

procedure TGC8300S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   //화살표를 Tab 처럼 사용하기 위해 Grid의 상태를 파악.
   if State = [gdSelected, gdFocused] then
      DBGrid1.Tag := 1
   else
      DBGrid1.Tag := 0;

   //필드의 상태에 따라 그리드의 색깔을 바꾼다.
   if Column.ReadOnly then
      Column.Color := $00DADADA
   else
      Column.Color := clWhite;
end;

procedure TGC8300S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   // 부서, 거래처, 기타를 표시한다.
   if CDSet1.FieldByName('BIL_CD').AsString = '1' then
   begin
      RBtn1Click(RBtn1);
      RBtn1.Checked := True;
   end
   else
      if CDSet1.FieldByName('BIL_CD').AsString = '2' then
   begin
      RBtn1Click(RBtn2);
      RBtn2.Checked := True;
   end
   else
      if CDSet1.FieldByName('BIL_CD').AsString = '5' then
   begin
      RBtn1Click(RBtn4);
      RBtn4.Checked := True;
   end
   else
      if CDSet1.FieldByName('BIL_CD').AsString = '3' then
   begin
      RBtn1Click(RBtn3);
      RBtn3.Checked := True;
   end;
end;

procedure TGC8300S.DBGrid1ColExit(Sender: TObject);
begin
   // 보통예금계정체크
   if (DBGrid1.SelectedIndex = 2) or (DBGrid1.SelectedIndex = 3) then
   begin
      if (CDSet1.State in [dsEdit, dsInsert]) and (CDSet1.FieldByName('ACCT_CD').AsString = gsSUACCT_CD) then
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

procedure TGC8300S.BitBtn2Click(Sender: TObject);
begin
   if (not CDSet1.Active) then
   begin
      MessageDlgTimer('먼저 신규등록 버튼을 누른후 계정을 선택하십시요?');
      Exit;
   end;

   try
      //계정과목 조회 화면을 띄운다
      GC9001S := TGC9001S.Create(Self);

      if GC9001S.ShowModal = mrOk then
      begin
         CDSet1.Edit;
         DBGrid1.OnColExit := nil;
         if GC9001S.CDSet_Acct.FieldByName('ACCT_CD').AsString = gsSUACCT_CD then
         begin
            MessageDlg('보통예금계정은 자동으로 입력이되므로' + Chr(13) +
               '입력하실 필요가 없습니다.', mtInformation, [mbOK], 0);
            CDSet1.FieldByName('ACCT_CD').AsString := '';
            DBGrid1.SelectedIndex := 3;
            DBGrid1.SelectedIndex := 2;
         end
         else
         begin
            CDSet1.FieldByName('ACCT_CD').AsString := GC9001S.CDSet_Acct.FieldByName('ACCT_CD').AsString;
            DBGrid1.SelectedIndex := 4;
         end;
      end;

   finally
      GC9001S := nil;
      GC9001S.Free;
      DBGrid1.SetFocus;
      DBGrid1.OnColExit := DBGrid1ColExit;
   end;
end;

// 프로시져 따로 처리 (0510)

function TGC8300S.SaveGCSLNFIT: Integer;
var
   wQuery: TADOQuery;
   wRc: Integer;
   wSLPNO: string;
begin
   try
      Result := 0;

      wQuery := TADOQuery.Create(Application);
      wQuery.Connection := GCCmnDMS.ADOConnection1;
      wRc := begin_work(wQuery);

      // 전표번호
      wSLPNO := CDSet1.FieldByName('REGDTE').AsString + '1' + CDSet1.FieldByName('SEQNO').AsString;

      with CDSet2 do
      begin
         // 수입금 미확인내역을 저장한다.
         First;
         while not EOF do
         begin
            // 확인일자가 있는 자료에 대해 전표번호를 수정해준다.
            if Trim(FieldByName('CONF_DTE').AsString) <> '' then
            begin
               wQuery.SQL.Clear;
               wQuery.SQL.Text := ' update GCSLNFIT  '
                  + '    set ACCNO	    = rtrim(''' + CDSet2.FieldByName('ACCNO').AsString + ''') '
                  + '      , MONY		  = ' + FieldByName('MONY').AsString
                  + '      , INNAME	  = rtrim(''' + CDSet2.FieldByName('INNAME').AsString + ''') '
                  + '      , IN_BNK	  = rtrim(''' + CDSet2.FieldByName('IN_BNK').AsString + ''') '
                  + '      , FIS_DTE	  = rtrim(''' + CDSet2.FieldByName('FIS_DTE').AsString + ''') '
                  + '      , CONF_DTE	= rtrim(''' + CDSet2.FieldByName('CONF_DTE').AsString + ''') '
                  + '      , CONF_YN	  = rtrim(''' + CDSet2.FieldByName('CONF_YN').AsString + ''') '
                  + '      , CONF_DEPT	= rtrim(''' + CDSet2.FieldByName('CONF_DEPT').AsString + ''') '
                  + '      , SLP_NO		= ''' + wSLPNO + ''' '
                  + '      , REG_USR	  = rtrim(''' + CDSet2.FieldByName('REG_USR').AsString + ''') '
                  + '  where IDTE	    = rtrim(''' + CDSet2.FieldByName('IDTE').AsString + ''') '
                  + '    and SEQNO	    = ' + CDSet2.FieldByName('SEQNO').AsString;

               wQuery.ExecSQL;
            end;

            Next;
         end;

         // 재조회
         Close;
         Open;
         Last;
         EnableControls;
      end;

      wRc := commit_work(wQuery);
      wQuery.Destroy;
      Result := 1;
      MessageDlgTimer('수입금미확인내역 처리가 완료되었습니다...');

   except
      wRc := rollback_work(wQuery);
      wQuery.Destroy;
      CDSet2.EnableControls;
      MessageDlgTimer('수입금 미확인내역 저장 중 오류가 발생했습니다.');
      Exit;
   end;
end;

procedure TGC8300S.DBGrid1EditButtonClick(Sender: TObject);
begin
   BitBtn2Click(Sender);
end;

procedure TGC8300S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

end.

