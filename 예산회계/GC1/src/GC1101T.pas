unit GC1101T;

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
   ADODB,
   Mask,
   Variants,
   DateUtils, Menus;

type
  TGC1101S = class(TForm)
    Panel1: TPanel;
    Panel3: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label10: TLabel;
    DS1: TDataSource;
    DS3: TDataSource;
    Label8: TLabel;
    Label24: TLabel;
    BitBtn2: TBitBtn;
    Label30: TLabel;
    DSVC: TDataSource;
    DSCU: TDataSource;
    DSDelta: TDataSource;
    Timer1: TTimer;
    BitBtnNot: TBitBtn;
    BitBtnEnd: TBitBtn;
    BitBtnPri: TBitBtn;
    BitBtnSav: TBitBtn;
    BitBtnAllPri: TBitBtn;
    BitBtnNew: TBitBtn;
    BitBtnDel: TBitBtn;
    BBt_AllDelete: TBitBtn;
    Panel2: TPanel;
    Label4: TLabel;
    Label1: TLabel;
    DBLCBox07: TDBLookupComboBox;
    Edt_Dept: TEdit;
    DBLCBoxCU: TDBLookupComboBox;
    Edt_CostUntCD: TEdit;
    DBLCBoxCU1: TDBLookupComboBox;
    DBLCBox06: TDBLookupComboBox;
    Med_SNo: TMaskEdit;
    MEd_ENo: TMaskEdit;
    RBtnReg: TRadioButton;
    RBtnFis: TRadioButton;
    DTPR1: TDateTimePicker;
    DTPR2: TDateTimePicker;
    BitBtnSel: TBitBtn;
    DSAC: TDataSource;
    DSRplcot: TDataSource;
    BitBtnReg: TBitBtn;
    Pnl_DataArea: TPanel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    lbl_FundsCd: TLabel;
    lbl_Contactno: TLabel;
    lbl_SubmDte: TLabel;
    RBtn1: TRadioButton;
    Label15: TLabel;
    Label16: TLabel;
    Label22: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    RBtn2: TRadioButton;
    RBtn3: TRadioButton;
    DBEdit1: TDBEdit;
    DBLCBoxVC: TDBLookupComboBox;
    DBLCBox08: TDBLookupComboBox;
    DBCBox1: TDBComboBox;
    DBCBoxMgtNo: TDBComboBox;
    DBE_FundsCd: TDBEdit;
    DBLC_FundsCd: TDBLookupComboBox;
    DBE_ContactNo: TDBEdit;
    DBE_SubmDte: TDBEdit;
    DTP6: TDateTimePicker;
    DBLCBoxHOSPI: TDBLookupComboBox;
    DBLCBox01: TDBLookupComboBox;
    DBLCBoxSLP_CD: TDBLookupComboBox;
    Edt_CostUnt: TDBEdit;
    DBLCBoxCU0: TDBLookupComboBox;
    Bevel1: TBevel;
    BitBtn1: TBitBtn;
    CDSet3: TADOQuery;
    CDSet3SLP_ACT_CD: TStringField;
    CDSet3LuSAC: TStringField;
    CDSet3CaSAC: TStringField;
    CDSet3FIS_DTE: TStringField;
    CDSet3SLP_CD: TStringField;
    CDSet3LuSLP_CD: TStringField;
    CDSet3FUNDS_KND_CD: TStringField;
    CDSet3LuFKC: TStringField;
    CDSet3TITLE: TStringField;
    CDSet3D_SUM: TFloatField;
    CDSet3C_SUM: TFloatField;
    CDSet3REGDTE: TStringField;
    CDSet3SEQNO: TStringField;
    CDSet3c_MONEY: TStringField;
    CDSet3c_TITLE: TStringField;
    CDSet3c_DEPT: TStringField;
    CDSet3VENDOR_NM: TStringField;
    CDSet3PRESI: TStringField;
    CDSet3c_SheetNo: TStringField;
    CDSet3VENDOR: TStringField;
    CDSet3DEPT_CD: TStringField;
    CDSet3LuDEPT_CD: TStringField;
    CDSet3EXENM: TStringField;
    CDSet3CaExeNM: TStringField;
    CDSet3GUBUN: TStringField;
    CDSet3GUBUN1: TStringField;
    CDSetAC: TADOQuery;
    CDSetCU: TADOQuery;
    CDSetVC: TADOQuery;
    CDSet_Income: TADOQuery;
    CDSetDelta: TADOQuery;
    CDSetACCNO: TADOQuery;
    CDSet_Rplcot: TADOQuery;
    CDSet1: TADOQuery;
    CDSet1CaRowNo: TIntegerField;
    CDSet1LuHOSPI: TStringField;
    CDSet1LuACCT_CD: TStringField;
    CDSet1LuFUNDS_CD: TStringField;
    CDSet1LuHOSPI1: TStringField;
    CDSet3BUD_SEQNO: TIntegerField;
    CDSet3BIL_NO: TStringField;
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
    rbtn4: TRadioButton;
    chk_Bujang: TCheckBox;
    Panel5: TPanel;
    DBMemo1: TDBMemo;
    DBGrid1: TDBGrid;
    Splitter1: TSplitter;
    Panel6: TPanel;
    DBGrid3: TDBGrid;
    Panel7: TPanel;
    Panel4: TPanel;
    Label5: TLabel;
    Label31: TLabel;
    Label29: TLabel;
    PnlD_MONY: TPanel;
    PnlC_MONY: TPanel;
    PnlSEQNO: TPanel;
    StaticText1: TPanel;
    Splitter2: TSplitter;
    lbl_Income: TLabel;
    pnl_Mony: TPanel;
    Label26: TLabel;
    pnl_Income: TPanel;
    Label27: TLabel;
    Pnl_ProcMony: TPanel;
    Label28: TLabel;
    Pnl_NotConfMony: TPanel;
    Label9: TLabel;
    Pnl_NotProcMony: TPanel;
    dbg_help: TDBGrid;
    bbtnDateSelector: TBitBtn;
    bbtn_BillManager: TBitBtn;
    cbx_AttachDocs: TCheckBox;
    CDSet3REQ_NO: TStringField;
    CDSet1BUD_Money: TCurrencyField;
    bbtn_TempSave: TBitBtn;
    ADOQuery1: TADOQuery;
    dbg_Title: TDBGrid;
    CDSet_Title: TADOQuery;
    DTitle: TDataSource;
    CDSet_TitleCODNAME: TStringField;
    pnl_CopyBill: TPanel;
    Label6: TLabel;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    Label7: TLabel;
    dte_CopyBill: TDateTimePicker;
    Button1: TButton;
    Button2: TButton;
    CDSet1P_VENDOR_CD: TStringField;
    CDSet1Lu_P_Vendor_CD: TStringField;
    CDSetVendor_P: TADOQuery;
    CDSetVendor_PVENDOR_CD: TStringField;
    CDSetVendor_PVENDOR_NM: TStringField;
    dbg_Vendor: TDBGrid;
    DVendorP: TDataSource;
    bbt_Excel: TBitBtn;
    btn_ACCOUNT: TBitBtn;
      procedure FormShow(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure BitBtnSelClick(Sender: TObject);
      procedure DS3DataChange(Sender: TObject; Field: TField);
      procedure BitBtnSavClick(Sender: TObject);
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnNewClick(Sender: TObject);
      procedure BitBtnDelClick(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure DBLCBoxSLP_CDClick(Sender: TObject);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure DBLCBox01Click(Sender: TObject);
      procedure BitBtnPriClick(Sender: TObject);
      procedure CDSet3CalcFields(DataSet: TDataSet);
      procedure CDSet3BeforeInsert(DataSet: TDataSet);
      procedure BitBtnRegClick(Sender: TObject);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBLCBox06KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGrid3DblClick(Sender: TObject);
      procedure DTP6Change(Sender: TObject);
      procedure DBLCBoxHOSPIClick(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
      procedure BitBtn2Click(Sender: TObject);
      procedure DBLCBox06Click(Sender: TObject);
      procedure BitBtnAllPriClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure CDSet1D_MONYGetText(Sender: TField; var Text: string; DisplayText: Boolean);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DBLCBoxCU0Click(Sender: TObject);
      procedure RBtn1Click(Sender: TObject);
      procedure DBLCBox08Click(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure DBLCBoxCUClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BBt_AllDeleteClick(Sender: TObject);
      procedure Timer1Timer(Sender: TObject);
      procedure DBCBox1Click(Sender: TObject);
      procedure Edt_DeptChange(Sender: TObject);
      procedure DBEdit1Change(Sender: TObject);
      procedure BitBtnNotClick(Sender: TObject);
      procedure Edt_CostUntChange(Sender: TObject);
      procedure Edt_CostUntCDChange(Sender: TObject);
      procedure DBLCBoxCU1Click(Sender: TObject);
      procedure DBCBox1Change(Sender: TObject);
      procedure DBE_FundsCdChange(Sender: TObject);
      procedure DBLC_FundsCdClick(Sender: TObject);
      procedure CDSet1AfterScroll(DataSet: TDataSet);
      procedure DTPR1Change(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DisplayIncome;
      procedure GetSlipSum(Sender: TObject);
      procedure CheckACCT_CD(const sACCT_CD: string);
      procedure CheckSLP_CD;
      procedure CheckBNK_CD(Sender: TObject);
      procedure CheckSEQNO(const SlipSEQNO: string);
      function CheckMGTITEM(const sMGTITEM: string; const sMGTITEM_NM: string):
         Boolean;
      procedure CheckRPLCOT;
      procedure CDSet1AfterEdit(DataSet: TDataSet);
      procedure DBGrid1EditButtonClick(Sender: TObject);
      procedure dbg_helpDblClick(Sender: TObject);
      procedure dbg_helpKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbg_helpTitleClick(Column: TColumn);
      procedure dbg_helpExit(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure bbtn_BillManagerClick(Sender: TObject);
      procedure bbtn_TempSaveClick(Sender: TObject);

      procedure TemporaryLoad(CDSet: TADOQuery);
      procedure DBLCBox07Click(Sender: TObject);
    procedure DS1StateChange(Sender: TObject);
    procedure dbg_TitleDblClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure dbg_VendorDblClick(Sender: TObject);
    procedure dbg_VendorExit(Sender: TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure btn_ACCOUNTClick(Sender: TObject);
   private
///// 2007-07-05 (+)
      bACCTCD: String;  ////// 2007-08-06 (+)
      procedure Clear_MGTITEM(sMGTITEM, sMGTITEM_NM: String);
      function  IsModifyACCT_CD(sREGDTE, sSLP_CD, sSEQNO: String; sROWNO: Integer; sACCT_CD: String;
                                var BeforeACCT_CD: String): Boolean;
      procedure SetBeforeMGTITEM(sACCT_CD: String);
      procedure InitBank_CD(IsInCome: Boolean);     //// 2007-07-25(+)
      procedure ChangeACCT_CD(bACCT_CD, aACCT_CD: String);      ////// 2007-08-06 (+)
//////////////////////

//////2008-10-08 (+) 품명 자동 입력
      procedure InitTitle;
///////////////////////

      function  Copy_Bill(aQry: TAdoQuery; cDte: String): String;
      procedure SetQry_GCPSLPFT(aQry: TAdoQuery; REGDTE, SLP_CD, SEQNO, FIS_DTE, DEPT_CD: String);

  public
    { Public declarations }
    fList, fAList: TStringList; // 결재라인용, 합의라인용

    function BUDAgreCheck(DataSet: TDataSet): Boolean;
    procedure ManagementItemSeting(asBIL_CD: string);
  end;

var
  GC1101S: TGC1101S;

implementation

uses GC1000T,
   GCCMNDMT,
   mUtils,
   GCCommon,
   GC1111T,
   GC1101T1,
   GC1101T2,
   GC8000T,
   GC9003T,
   gca_p_50,
   gca_p_80,
   GC8100T2, GC1101T21
, DebugPrint, uLoggerConst, uLogger, GC8100T2N;

var
   fDelCount, iLastRowNo: Integer;
   fC_MONY, fD_MONY: Double;
   fC_SUM, fD_SUM: Double;
   sSEQNO, sREGDTE: string;
   sDEPT_CD, sCOST_UNT: string;
   sFUNDS_KND_CD, sHOSPI: string;
   sTITLE, sVENDOR: string;
   sBIL_CD, sCHECKNO: string;
   sSLP_ACT_CD, sSLP_CD: string;

{$R *.DFM}

procedure TGC1101S.TemporaryLoad(CDSet: TADOQuery);
var
   TempFileName: string;

   LoadDataSet: TADOQuery;
begin
   ShowWait(9);
   LoadDataSet := TADOQuery.Create(Self);

   try
      LoadDataSet.Connection := GCCmnDMS.ADOConnection1;

      LoadDataSet.SQL.Text := CDSet.SQL.Text;

      LoadDataSet.Open;

      //LoadDataSet.Assign(CDset);

      //LoadDataSet.Clone(CDSet);

      LoadDataSet.Close;

      TempFileName := s_UserID + '*.xml';

      GCCmnDMS.OpenDialog1.Filter := '결의요청서 임시파일|*.xml';
      GCCmnDMS.OpenDialog1.FileName := TempFileName;
      GCCmnDMS.OpenDialog1.DefaultExt := '.xml';

      if GCCmnDMS.OpenDialog1.Execute then begin
         if not FileExists(GCCmnDMS.OpenDialog1.FileName) then begin
            ShowMessage('지정하신 파일이 존재하지 않습니다.' + #13 +
               '작업중 임시 저장한 파일명을 다시 선택하여 주십시오.');
            Exit;
         end;

         try
            LoadDataSet.LoadFromFile(GCCmnDMS.OpenDialog1.FileName);

            //CDSet.Clone(LoadDataSet);

            if (LoadDataSet.RecordCount > 0) then begin

               LoadDataSet.First;
               while not LoadDataSet.Eof do begin
                  CDSet.Append;

                  //자동처리 대상 계정이면 로드작업을 건너뛴다.
                  if (LoadDataSet.FieldByName('ACCT_CD').AsString = gsSUACCT_CD)
                     or
                     (LoadDataSet.FieldByName('ACCT_CD').AsString = gsGIACCT_CD)
                        then begin
                     LoadDataSet.Next;
                     if LoadDataSet.Eof then begin
                        CDSet.Cancel;
                        Break;
                     end;
                  end;

                  if not (CDSet.State in [dsInsert, dsEdit]) then
                     CDSet.Edit;

                  CDSet.FieldByName('ACCT_CD').AsString :=
                     LoadDataSet.FieldByName('ACCT_CD').AsString;

                  if not (CDSet.State in [dsInsert, dsEdit]) then
                     CDSet.Edit;

                  CDSet.FieldByName('TITLE').AsString :=
                     LoadDataSet.FieldByName('TITLE').AsString;
                  CDSet.FieldByName('D_MONY').AsFloat :=
                     LoadDataSet.FieldByName('D_MONY').AsFloat;
                  CDSet.FieldByName('C_MONY').AsFloat :=
                     LoadDataSet.FieldByName('C_MONY').AsFloat;

                  CDSet.FieldByName('DEPT_CD').AsString :=
                     LoadDataSet.FieldByName('DEPT_CD').AsString; // 작성부서
                  CDSet.FieldByName('COST_UNT').AsString :=
                     LoadDataSet.FieldByName('COST_UNT').AsString; // 신청부서
                  CDSet.FieldByName('COMMENTS').AsString :=
                     LoadDataSet.FieldByName('COMMENTS').AsString; // 성명또는 주석
                  CDSet.FieldByName('REGDTE').AsString := gSysDate; // 등록일자
                  CDSet.FieldByName('FIS_DTE').AsString := gSysDate;
                     // 지출및 수입결의일자
                  CDSet.FieldByName('VENDOR').AsString :=
                     LoadDataSet.FieldByName('VENDOR').AsString; // 거래처

                  ManagementItemSeting(LoadDataSet.FieldByName('BIL_CD').AsString);

                  CDSet.FieldByName('BIL_CD').AsString :=
                     LoadDataSet.FieldByName('BIL_CD').AsString; // 구분
                  CDSet.FieldByName('CHECK_NO').AsString :=
                     LoadDataSet.FieldByName('CHECK_NO').AsString; //

                  LoadDataSet.Next;

                  CDSet.Append;

                  Application.ProcessMessages;

               end;

            end;

         except
            ShowMessage('결의요청서 임시보관파일을 불러오는중 오류가 발생하였습니다.');
            exit;
         end;
      end;
   finally
      HideWait;
      LoadDataSet.Close;
      LoadDataSet.Free;
   end;

end;

procedure TGC1101S.ManagementItemSeting(asBIL_CD: string);
var
   iBIL_CD: integer;
begin

   iBIL_CD := 0;
   if TryStrToint(asBIL_CD, iBIL_CD) then begin
      case iBIL_CD of
         1: begin
               RBtn1.Checked := True;
               RBtn1Click(RBtn1);
            end;
         2: begin
               RBtn2.Checked := True;
               RBtn1Click(RBtn2);
            end;
         3: begin
               RBtn3.Checked := True;
               RBtn1Click(RBtn3);
            end;
         5: begin
               RBtn4.Checked := True;
               RBtn1Click(RBtn4);
            end;
      end;
   end;
end;

procedure TGC1101S.FormShow(Sender: TObject);
begin
   // 일자
   DTPR1.Date := StrToDate(gSysDate_1);
   DTPR2.Date := StrToDate(gSysDate_1);
   DTP6.Date := StrToDate(gSysDate_1);
   StaticText1.Caption := gSysDate_1;
   //사업장구분(치과)
   DBLCBox07.KeyValue    := gUserHospi; // 치대로 임의설정...차후변경
   DBLCBoxHOSPI.KeyValue := gUserHospi;
   // 결의구분(수입)
   DBLCBox06.KeyValue := '1';
   DBLCBoxSLP_CD.KeyValue := '1';
   // 일련번호
   MEd_SNo.Text := '001';
   // 작성부서,신청부서,
   Edt_CostUnt.Text := s_DEPT_CD;
   DBLCBoxCU0.KeyValue := s_DEPT_CD;
   Edt_Dept.Text := s_DEPT_CD;
   DBLCBoxCU.KeyValue := s_DEPT_CD;
   sCOST_UNT := s_DEPT_CD;
   DBLCBox01.KeyValue := '1';
   sHOSPI := gUserHospi;
   sFUNDS_KND_CD := '1';
   sSLP_ACT_CD := '';
   sSLP_CD := '';

   //수입금정산테이블을 Enable or Disable
   DBLCBox06Click(Sender);
   //부서코드를 세팅하는 부분.
   RBtn1Click(RBtn2);

   CheckSLP_CD;
   // 조회하지 않고 신규등록이나 추가를 못하기 위함..
   CDSet1.LockType := ltUnspecified;
end;

// 화면을 닫을때 저장처리

procedure TGC1101S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if not CDSet1.Active then
      Exit;

   if CDSet1.State in [dsInsert, dsEdit] then begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo,
            mbCancel], 0) of
         mrYes: begin
               try
                  BitBtnSavClick(Sender);
                  if ((pnlD_Mony.Caption) <> (pnlC_Mony.Caption)) then begin
                     CanClose := False;
                     Exit;
                  end;

               finally
                  Timer1Timer(Sender);
               end;
            end;

         mrCancel: begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end; // Case Of
   end; // if

end;

// 조회

procedure TGC1101S.BitBtnSelClick(Sender: TObject);
begin
   BitBtnNot.Tag := 0;
   try
      ShowWait(001);
      Application.ProcessMessages;

      // 아래 하단의 쿼리를 닫는다..
      if (CDSet1.ACtive) then
         CDSet1.Active := False;

      with CDSet3 do begin
         DisableControls;
         Close;
         Sql.Clear;
         Sql.Text :=
            'Select 	/*+ index_asc(b PK_GCPSLPFT) */                                   ' + #13
            + '     a.DEPT_CD	      DEPT_CD,                                              ' +
               #13
            + '     a.SLP_ACT_CD	  SLP_ACT_CD,                                           ' +
               #13
            + '     a.FIS_DTE	      FIS_DTE,                                              ' +
               #13
            + '     a.REGDTE	      REGDTE,                                               ' +
               #13
            + '     a.SLP_CD	      SLP_CD,                                               ' +
               #13
            + '     c.BIL_NO	      BIL_NO,                                               ' +
               #13
            + '     a.SEQNO		      SEQNO,                                                ' +
               #13
            + '     ISNULL(b.FUNDS_KND_CD, '''')	FUNDS_KND_CD,                           ' +
               #13
            + '     ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE else b.TITLE+'' 외 ''+CONVERT(VARCHAR(5), a.COUNTS - 1)+'' 건'' END, b.COMMENTS) TITLE, ' +
               #13
            + '     a.D_SUM		      D_SUM,                                                ' +
               #13
            + '     a.C_SUM		      C_SUM,                                                ' +
               #13
            + '     c.VENDOR	      VENDOR,                                               ' +
               #13
            + '     a.EXENM         EXENM,                                                ' +
               #13
            + '     a.BUD_SEQNO     BUD_SEQNO,                                            ' +
               #13
            + '     a.GUBUN         GUBUN,                                                ' +
               #13
            + '     a.GUBUN1        GUBUN1,                                                ' +
               #13
            + '     b.FIS_DTE + ''-'' + b.SLP_CD + ''-'' + ISNULL(b.BIL_NO,b.SEQNO) AS REQ_NO            ' +
               #13
            + 'from ( select DEPT_CD,                                                     ' +
               #13
            + '              MAX(SLP_ACT_CD)	SLP_ACT_CD,                                 ' +
               #13
            + '              REGDTE,                                                      ' +
               #13
            + '              SLP_CD,                                                      ' +
               #13
            + '              SEQNO,                                                       ' +
               #13
            + '              MIN(FIS_DTE)	          FIS_DTE,                              ' +
               #13
            + '              COUNT(TITLE)  COUNTS,                               ' +
//            + '              COUNT(DISTINCT TITLE)  COUNTS,                               ' +
               #13
            + '              SUM(D_MONY)	          D_SUM,                                ' +
               #13
            + '              SUM(C_MONY)	          C_SUM,                                ' +
               #13
            + '              EXENM                  EXENM,                                ' +
               #13
            + '              BUD_SEQNO              BUD_SEQNO,                            ' +
               #13
            + '              GUBUN                  GUBUN,                                ' +
               #13
            + '              GUBUN1                 GUBUN1                                ' +
               #13
            + '         from GCPSLPFT                                                     ' +
               #13
            + '        where REGDTE BETWEEN :iREGDTE1 AND :iREGDTE2                       ' +
               #13
            + '          and SLP_CD LIKE RTRIM(:iSLP_CD) + ''%''                          ' +
               #13
            + '          and SEQNO BETWEEN  :iSEQNO1 AND :iSEQNO2                         ' +
               #13
            + '          and FIS_DTE BETWEEN :iFIS_DTE1 AND :iFIS_DTE2                    ' +
               #13
            + '          and SLP_ACT_CD   >= :iSLP_ACT_CD                                 ' +
               #13
            + '          and HOSPI LIKE RTRIM(:iHOSPI) + ''%''                            ' +
               #13
            + '          and ((COST_UNT IS NULL) OR (COST_UNT LIKE RTRIM(:iCOST_UNT) + ''%'')) ' +
               #13
            + '          and ((DEPT_CD  IS NULL) OR (DEPT_CD  LIKE RTRIM(:iDEPT_CD)  + ''%'')) ' +
               #13
            + '        group by DEPT_CD,REGDTE,SLP_CD,SEQNO,EXENM,BUD_SEQNO,GUBUN,GUBUN1  ' +
               #13
            + '   ) a, GCPSLPFT b, GCSLIPFT c                                             ' +
               #13
            + 'where a.REGDTE	 = b.REGDTE                                                 ' +
               #13
            + '  and a.SLP_CD	 = b.SLP_CD                                                 ' +
               #13
            + '  and a.SEQNO	 = b.SEQNO                                                  ' +
               #13
            + '  and b.ROWNO	 = ( select MIN(ROWNO) from GCPSLPFT                        ' +
               #13
            + '                     where FIS_DTE = b.FIS_DTE                             ' +
               #13
            + '                       and SLP_CD  = b.SLP_CD                              ' +
               #13
            + '                       and SEQNO   = b.SEQNO                               ' +
               #13
            + '                       and REGDTE  = b.REGDTE )                            ' +
               #13
            + '  and a.FIS_DTE = b.FIS_DTE                                                ' +
               #13
            + '  and b.REGDTE	*= c.REGDTE                                                 ' +
               #13
            + '  and b.SLP_CD	*= c.SLP_CD                                                 ' +
               #13
            + '  and b.SEQNO	*= c.SEQNO                                                  ' +
               #13
            + '  and b.ROWNO	*= c.ROWNO                                                  ' +
               #13
            + '  and   (a.FIS_DTE + a.SLP_CD  + a.SEQNO  + a.REGDTE) not in               ' +
               #13
            + '(select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE                      ' +
               #13
            + '   from GCPSLPFT aa, GCCACCTT bb                                           ' +
               #13
            + '  where aa.FIS_DTE BETWEEN :iFIS_DTE11 AND :iFIS_DTE12                     ' +
               #13
            + '    and aa.REGDTE  BETWEEN :iREGDTE11  AND :iREGDTE12                      ' +
               #13
            + '    and aa.SEQNO   BETWEEN :iSEQNO11   AND :iSEQNO12                       ' +
               #13
            + '    and ( aa.SLP_CD = ''2'' OR aa.GUBUN = ''2'')                           ' +
               #13
            + '    and aa.SLP_ACT_CD  < ''3''                                             ' +
               #13
            + '    and aa.EXENM       = ''GC2''                                           ' +
               #13
            + '    and aa.ACCT_CD     = bb.ACCT_CD                                        ' +
               #13
            + '    and bb.BUD_AGRE_YN = ''Y'' )                                           ' +
               #13
            + 'order by a.FIS_DTE, a.SLP_CD, c.BIL_NO                                     ';

         Parameters.ParamByName('iDEPT_CD').Value := Edt_Dept.Text; //작성부서
         Parameters.ParamByName('iCOST_UNT').Value := Edt_CostUntCd.Text;
            //신청부서
         Parameters.ParamByName('iHOSPI').Value := DBLCBox07.KeyValue; //사업장
         Parameters.ParamByName('iSLP_CD').Value := DBLCBox06.KeyValue;
         Parameters.ParamByName('iSLP_ACT_CD').Value := '7';

         //등록일자
         if RBtnReg.Checked then begin
            Parameters.ParamByName('iREGDTE1').Value :=
               FormatDateTime('YYYYMMDD', DTPR1.Date);
            Parameters.ParamByName('iREGDTE2').Value :=
               FormatDateTime('YYYYMMDD', DTPR2.Date);
            Parameters.ParamByName('iREGDTE11').Value :=
               FormatDateTime('YYYYMMDD', DTPR1.Date);
            Parameters.ParamByName('iREGDTE12').Value :=
               FormatDateTime('YYYYMMDD', DTPR2.Date);
            Parameters.ParamByName('iFIS_DTE1').Value := '0';
            Parameters.ParamByName('iFIS_DTE2').Value := '9';
            Parameters.ParamByName('iFIS_DTE11').Value := '0';
            Parameters.ParamByName('iFIS_DTE12').Value := '9';
         end;
         //회계일자
         if RBtnFis.Checked then begin
            Parameters.ParamByName('iREGDTE1').Value := '0';
            Parameters.ParamByName('iREGDTE2').Value := '9';
            Parameters.ParamByName('iREGDTE11').Value := '0';
            Parameters.ParamByName('iREGDTE12').Value := '9';
            Parameters.ParamByName('iFIS_DTE1').Value :=
               FormatDateTime('YYYYMMDD', DTPR1.Date);
            Parameters.ParamByName('iFIS_DTE2').Value :=
               FormatDateTime('YYYYMMDD', DTPR2.Date);
            Parameters.ParamByName('iFIS_DTE11').Value :=
               FormatDateTime('YYYYMMDD', DTPR1.Date);
            Parameters.ParamByName('iFIS_DTE12').Value :=
               FormatDateTime('YYYYMMDD', DTPR2.Date);
         end;

         if Trim(MEd_SNo.Text) = '' then begin
            Parameters.ParamByName('iSEQNO1').Value := '000';
            Parameters.ParamByName('iSEQNO11').Value := '000';
         end
         else begin
            Parameters.ParamByName('iSEQNO1').Value := MEd_SNo.Text;
            Parameters.ParamByName('iSEQNO11').Value := MEd_SNo.Text;
         end;

         if Trim(MEd_ENo.Text) = '' then begin
            Parameters.ParamByName('iSEQNO2').Value := '999';
            Parameters.ParamByName('iSEQNO12').Value := '999';
         end
         else begin
            Parameters.ParamByName('iSEQNO2').Value := MEd_ENo.Text;
            Parameters.ParamByName('iSEQNO12').Value := '999';
         end;

         LogWrite(TraceValue, 'TGC1101S', 'BitBtnSelClick' + CRLF + SQLDebug(CDSet3));
         SQLWriter(CDSet3);

         Open;
         Last;
         EnableControls;

      end;

      // 수입전표인 경우 미확인액을 조회한다.
      if DBLCBox06.KeyValue = '1' then
         DisplayIncome;

      // 처리내역조회시에는 증빙영수증 등록기능은 사용못하게 ??
      bbtn_BillManager.Enabled := (Self.CDSet3.RecordCount > 0);

      // 2020.05.06 세미샘 요청.....입금계좌 관련 기능 신설..
      btn_ACCOUNT.Enabled := (Self.CDSet3.RecordCount > 0);

     IF (CDSet3.FieldByName('SLP_ACT_CD').Value <> '') THEN
     BEGIN
         with GCCmnDMS.CDSet08 do begin
              Close;
              Sql.Clear;
              Sql.Text :=
                 'SELECT CODEGUBN, CCD	, CODNAME, ETC                   ' +
                 '  FROM CCCODEST                                        ' +
                 'WHERE CODEGUBN = ''107''                               ' +
                 'ORDER BY CODNAME                                       ';
              Open;
              First;
              EnableControls;
         end;
     END;

   finally
      HideWait;
   end;
end;

// 수입에 관련된 결의액과 미확인액을 구한다.

procedure TGC1101S.DisplayIncome;
begin
   with CDSet_Income do begin
      Active := False;
      Sql.Clear;
      Sql.Text :=
         ' select ISNULL(a.PROC_MONY,0)+ISNULL(b.NOT_PROC_MONY,0)+ISNULL(c.NOT_CONF_MONY,0)	INCOME_MONY,'
         + '	       ISNULL(a.PROC_MONY,0)		    PROC_MONY,              '
         + '	       ISNULL(b.NOT_PROC_MONY,0)	  NOT_PROC_MONY,          '
         + '        ISNULL(c.NOT_CONF_MONY,0)  	NOT_CONF_MONY           '
         + '   from ( select ''11'' aa,                                  '
         + '             	ISNULL(sum(D_MONY),0) PROC_MONY               '
         + ' 	       from GCPSLPFT                                      '
         + '           where REGDTE  BETWEEN :iREGDTE1 AND :iREGDTE2     '
         + '	            and SLP_CD = ''1''                              '
         + '	            and SEQNO   BETWEEN :iSEQNO1 AND :iSEQNO2       '
         + '	            and HOSPI LIKE RTRIM(:iHOSPI) + ''%''           '
         + '	            and FIS_DTE BETWEEN :iFIS_DTE1 AND :iFIS_DTE2   '
         + '	            and SLP_ACT_CD >= ''7''                         '
         + '             and DEPT_CD LIKE RTRIM(:iDEPT_CD) + ''%''       '
         + '	            and COST_UNT LIKE RTRIM(:iCOST_UNT) + ''%''     '
         + '	            and ACCT_CD IN (''' + gsSUACCT_CD + ''')            '
         + '	            and D_MONY > 0                                  '
         + '	       ) a,                                                 '
         + '	       ( select ''11'' aa,                                  '
         + '            	    ISNULL(sum(D_MONY),0) NOT_PROC_MONY         '
         + ' 	       from GCPSLPFT                                      '
         + '	          where REGDTE  BETWEEN :iREGDTE11 AND :iREGDTE12   '
         + '	            and SLP_CD = ''1''                              '
         + '	            and SEQNO   BETWEEN :iSEQNO11 AND :iSEQNO12     '
         + '	            and HOSPI LIKE RTRIM(:iHOSPI1) + ''%''          '
         + '	            and FIS_DTE BETWEEN :iFIS_DTE11 AND :iFIS_DTE12 '
         + '	            and SLP_ACT_CD < ''7''                          '
         + '             and DEPT_CD LIKE RTRIM(:iDEPT_CD1) + ''%''      '
         + '	            and COST_UNT LIKE RTRIM(:iCOST_UNT1) + ''%''    '
         + '	            and ACCT_CD IN (''11111'',''11113'',''11114'')  '
         + '	            and D_MONY > 0                                  '
         + '	       ) b,                                                 '
         + '	       ( select ''11'' aa,                                  '
         + '		            ISNULL(sum(MONY),0) 	NOT_CONF_MONY           '
         + '	           from GCSLNFIT                                    '
         + '	          where IDTE BETWEEN :iIDTE1 AND :iIDTE2            '
         + '	            and SEQNO > 0                                   '
         + '	            and CONF_DTE is NULL                            '
         + '	       ) c                                                  '
         + '  where a.aa = b.aa                                          '
         + '    and b.aa = c.aa                                          ';

      Parameters.ParamByName('iHOSPI').Value := DBLCBox07.KeyValue;
      Parameters.ParamByName('iHOSPI1').Value := DBLCBox07.KeyValue;
      Parameters.ParamByName('iDEPT_CD').Value := Edt_Dept.Text;
      Parameters.ParamByName('iDEPT_CD1').Value := Edt_Dept.Text;
      Parameters.ParamByName('iCOST_UNT').Value := Edt_CostUntCd.Text;
      Parameters.ParamByName('iCOST_UNT1').Value := Edt_CostUntCd.Text;
      Parameters.ParamByName('iIDTE1').Value := FormatDateTime('YYYYMMDD',
         DTPR1.Date);
      Parameters.ParamByName('iIDTE2').Value := FormatDateTime('YYYYMMDD',
         DTPR2.Date);

      //등록일자
      if RBtnReg.Checked then begin
         Parameters.ParamByName('iREGDTE1').Value := FormatDateTime('YYYYMMDD',
            DTPR1.Date);
         Parameters.ParamByName('iREGDTE2').Value := FormatDateTime('YYYYMMDD',
            DTPR2.Date);
         Parameters.ParamByName('iREGDTE11').Value := FormatDateTime('YYYYMMDD',
            DTPR1.Date);
         Parameters.ParamByName('iREGDTE12').Value := FormatDateTime('YYYYMMDD',
            DTPR2.Date);
         Parameters.ParamByName('iFIS_DTE1').Value := '0';
         Parameters.ParamByName('iFIS_DTE2').Value := '9';
         Parameters.ParamByName('iFIS_DTE11').Value := '0';
         Parameters.ParamByName('iFIS_DTE12').Value := '9';
      end;

      // 회계일자
      if RBtnFis.Checked then begin
         Parameters.ParamByName('iREGDTE1').Value := '0';
         Parameters.ParamByName('iREGDTE2').Value := '9';
         Parameters.ParamByName('iREGDTE11').Value := '0';
         Parameters.ParamByName('iREGDTE12').Value := '9';
         Parameters.ParamByName('iFIS_DTE1').Value := FormatDateTime('YYYYMMDD',
            DTPR1.Date);
         Parameters.ParamByName('iFIS_DTE2').Value := FormatDateTime('YYYYMMDD',
            DTPR2.Date);
         Parameters.ParamByName('iFIS_DTE11').Value :=
            FormatDateTime('YYYYMMDD', DTPR1.Date);
         Parameters.ParamByName('iFIS_DTE12').Value :=
            FormatDateTime('YYYYMMDD', DTPR2.Date);
      end;

      if Trim(MEd_SNo.Text) = '' then begin
         Parameters.ParamByName('iSEQNO1').Value := '000';
         Parameters.ParamByName('iSEQNO11').Value := '000';
      end
      else begin
         Parameters.ParamByName('iSEQNO1').Value := MEd_SNo.Text;
         Parameters.ParamByName('iSEQNO11').Value := MEd_SNo.Text;
      end;

      if Trim(MEd_ENo.Text) = '' then begin
         Parameters.ParamByName('iSEQNO2').Value := '999';
         Parameters.ParamByName('iSEQNO12').Value := '999';
      end
      else begin
         Parameters.ParamByName('iSEQNO2').Value := MEd_ENo.Text;
         Parameters.ParamByName('iSEQNO12').Value := MEd_ENo.Text;
      end;

      Active := True;
   end;

   //수입액, 결의액, 미처리액, 미확인액
   pnl_Income.Caption := Format('%m',
      [CDSet_Income.FieldByName('INCOME_MONY').AsFloat]);
   Pnl_ProcMony.Caption := Format('%m',
      [CDSet_Income.FieldByName('PROC_MONY').AsFloat]);
   Pnl_NotProcMony.Caption := Format('%m',
      [CDSet_Income.FieldByName('NOT_PROC_MONY').AsFloat]);
   Pnl_NotConfMony.Caption := Format('%m',
      [CDSet_Income.FieldByName('NOT_CONF_MONY').AsFloat]);
end;

// Summary 데이타 변경시

procedure TGC1101S.DS3DataChange(Sender: TObject; Field: TField);
var
   wMony: Extended;
   lsKeyWordHospi, lsKeyWord: string;

begin
   try
      Screen.Cursor := crHourGlass;

      CDSet1.DisableControls;

      // 신규등록일 경우엔 타입을 변경한다...
      if Sender = BitBtnReg then begin
         CDSet1.Active := False;
         CDSet1.LockType := ltBatchOptimistic;
         DetailEnabledChange(Self, Pnl_DataArea, True);
      end
      else begin
         // 전표처리가 된경우 수정불가.
         if (CDSet3.FieldByName('SLP_ACT_CD').Value = '7') or
            (CDSet3.FieldByName('SLP_ACT_CD').Value = '8') then begin
            CDSet1.Active := False;
            CDSet1.LockType := ltReadOnly;
            DetailEnabledChange(Self, Pnl_DataArea, False);
         end
         else begin
            CDSet1.Active := False;
            CDSet1.LockType := ltBatchOptimistic;
            DetailEnabledChange(Self, Pnl_DataArea, True);
         end;
      end;

      // 결의구분 세팅...
      if CDSet3.RecordCount > 0 then
         DBLCBoxSLP_CD.KeyValue := CDSet3.FieldByName('SLP_CD').Value;

      //전표테이블을 조회하는 루틴.
      with CDSet1 do begin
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
            + '  		  P_VENDOR_CD,                  '
            + '  		  '' '' 	FLAG                  '
            + '  from GCPSLPFT                      '
            + ' where REGDTE  = RTRIM(:iREGDTE)     '
            + '   and	SLP_CD  = RTRIM(:iSLP_CD)     '
            + '   and	SEQNO   = RTRIM(:iSEQNO)      '
            + '   and FIS_DTE LIKE RTRIM(:iFIS_DTE) + ''%'' '
            + '   and	DEPT_CD LIKE RTRIM(:iDEPT_CD) + ''%'' '
            + ' order by FIS_DTE, SLP_CD, SEQNO, ROWNO, HOSPI';

         // 신규등록일때 빈 쿼리를 열기 위함...
         if Sender = BitBtnReg then begin
            Parameters.ParamByName('iREGDTE').Value := '99999999';
            Parameters.ParamByName('iSLP_CD').Value := '';
            Parameters.ParamByName('iSEQNO').Value := '';
            Parameters.ParamByName('iFIS_DTE').Value := '';
            Parameters.ParamByName('iDEPT_CD').Value := '';
         end
         else begin
            Parameters.ParamByName('iREGDTE').Value :=
               CDSet3.FieldByName('REGDTE').AsString;
            Parameters.ParamByName('iSLP_CD').Value :=
               CDSet3.FieldByName('SLP_CD').AsString;
            Parameters.ParamByName('iSEQNO').Value :=
               CDSet3.FieldByName('SEQNO').AsString;
            Parameters.ParamByName('iFIS_DTE').Value :=
               CDSet3.FieldByName('FIS_DTE').AsString;
            Parameters.ParamByName('iDEPT_CD').Value :=
               CDSet3.FieldByName('DEPT_CD').AsString;
         end;
         Active := True;
      end;

      CDSet1.Last;
      // 전표번호,등록일자
      iLastRowNo := CDSet1.FieldByName('ROWNO').AsInteger;
      sSEQNO := CDSet1.FieldByName('SEQNO').AsString;
      sREGDTE := CDSet1.FieldByName('REGDTE').AsString;
      sDEPT_CD := CDSet1.FieldByName('DEPT_CD').AsString;

      //초기값을 세팅하는 부분.
      if sSEQNO = '' then
         sSEQNO := '000';
      PnlSEQNO.Caption := sSEQNO;

      CDSet1.First;
      CDSet1.EnableControls;

      // 등록일자
      if CDSet1.FieldByName('REGDTE').AsString <> '' then begin
         sREGDTE := CDSet1.FieldByName('REGDTE').AsString;

         sREGDTE := StringReplace(sREGDTE, '-', '', [rfReplaceAll]);

         StaticText1.Caption := Copy(sREGDTE, 1, 4) + '-' + Copy(sREGDTE, 5, 2) +
            '-' + Copy(sREGDTE, 7, 2);
      end
      else
         StaticText1.Caption := gSysDate_1;

      //회계일자
      if (CDSet3.FieldByName('FIS_DTE').AsString <> '') then
         DTP6.Date := StrToDate2(CDSet3.FieldByName('FIS_DTE').AsString);

      CheckSLP_CD;
      //회계승인이 끝난 전표에 대해서는 수정작업을 할 수 없다.
      CheckSEQNO(sSEQNO);

      ManagementItemSeting(CDSet1.FieldByName('BIL_CD').AsString);

      // 수입전표일 경우 - 건별결의액
      if CDSet3.FieldByName('SLP_CD').Value = '1' then begin
         wMony := 0;
         with CDSet1 do begin
            First;
            while not eof do begin
               if (FieldByName('ACCT_CD').AsString = '11113') or
                  (FieldByName('ACCT_CD').AsString = '11111') or
                  (FieldByName('ACCT_CD').AsString = '11112') then
                  wMony := wMony + FieldByName('D_MONY').AsFloat;
               Next;
            end;
         end;
         pnl_Mony.Caption := Format('%m', [wMony]);
      end;

      // 미처리내역인 경우 대체를 칠경우 윗 내용과 동일하게 처리해준다.
      if CDSet3.FieldByName('SLP_ACT_CD').AsString < '7' then begin
         sHOSPI := CDSet1.FieldByName('HOSPI').AsString;
         sFUNDS_KND_CD := CDSet1.FieldByName('FUNDS_KND_CD').AsString;
         sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
         sTitle := CDSet1.FieldByName('TITLE').AsString;
         sVENDOR := CDSet1.FieldByName('VENDOR').AsString;
         sBIL_CD := CDSet1.FieldByName('BIL_CD').AsString;
         sCHECKNO := CDSet1.FieldByName('CHECK_NO').AsString;
         sSLP_ACT_CD := CDSet1.FieldByName('SLP_ACT_CD').AsString;
         sSLP_CD := CDSet1.FieldByName('SLP_CD').AsString;
      end
      else begin
         // 입력초기값세팅.
         sTITLE := '';
         sVENDOR := '';
         sBIL_CD := '';
         sCHECKNO := '';
         sSLP_ACT_CD := '';
         sSLP_CD := '';
      end;

      //차변/대변의 합계를 구하는 루틴.
      GetSlipSum(Sender);

   finally
      Screen.Cursor := crDefault;

      lsKeyWordHospi := VarToStr(DBLCBoxHOSPI.KeyValue);

      lsKeyWord := CDSet3.FieldByName('REGDTE').AsString + '-'
         + CDSet3.FieldByName('SLP_CD').AsString + '-'
         + CDSet3.FieldByName('SEQNO').AsString;

      cbx_AttachDocs.Checked := GCCmnDMS.isAttachDocExists(lsKeyWordHospi, lsKeyWord);
   end;
end;

// 저장

procedure TGC1101S.BitBtnSavClick(Sender: TObject);
var
   i, rv: Integer;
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
   o_SEQNO: Variant;
   BUD_SEQNO: Variant;
   GUBUN: Variant;
   GUBUN1: Variant;
   P_VENDOR_CD: Variant;
   wState: string;

   ldMoney: double;
begin
     if (not CDSet1.Active) then
        exit;

     try
        CDSet1.AfterScroll := nil;
        if (CDSet1.State in [dsEdit, dsInsert]) then
           CDSet1.Post;

        if (pnlD_Mony.Caption) <> (pnlC_Mony.Caption) then begin
           MessageDlgTimer('차변금액과 대변금액이 일치하지 않습니다.');
           // 입력이나 수정후 차대금액이 틀린경우
           if (CDSet1.UpdateStatus = usModified) or (CDSet1.UpdateStatus = usInserted) then begin
              CDSet1.First;
              if CDSet1.FieldByName('D_MONY').Value > 0 then
                 DBGrid1.SelectedIndex := 5
              else
                  DBGrid1.SelectedIndex := 6;
              DBGrid1.SetFocus;
           end

           // 삭제후 다시 데이타를 원복시킨다.
           else
              CDSet1.CancelUpdates;
           Exit;
        end;

        CDSet1.AfterScroll := nil;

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
              if (PnlSEQNO.Caption = '000') or (PnlSEQNO.Caption = '') then
                 (*신규전표는 등록프로그램='GC1' *)
                 EXENM[i] := 'GC1'
              else
                  EXENM[i] := CDSet3.FieldByName('EXENM').AsString;

              wState := CDSetDelta.FieldByName('FLAG').AsString;

         // 수입/ 지출 결의서일때만 체크한다.
         // 비용계정애 대한 대체처리시에는 배정잔액이 0임.
         { 재무회계모듈에서는 예산통제를 하지 않는다. }
         (*
         if SameText(CDSetDelta.FieldByName('SLP_CD').AsString, '1') or
            SameText(CDSetDelta.FieldByName('SLP_CD').AsString, '2') then
         begin
            // if ((wState = 'I') or (wState = 'U')) then
            // 신규등록일때만 예산 배정액 초과여부를 검사한다.
            if ((wState = 'I')) then
            begin
               ldMoney := CDSetDelta.FieldByName('D_MONY').AsFloat + CDSetDelta.FieldByName('C_MONY').AsFloat;
               if not GCCmnDMS.CheckingBudRange(CDSetDelta.FieldByName('COST_UNT').AsString, CDSetDelta.FieldByName('ACCT_CD').AsString, '2', ldMoney) then
                  Exit;
            end;
         end;
         *)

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
         if wState = 'I' then begin
            US[i] := 'I';
            FIS_DTE[i] := FormatDateTime('YYYYMMDD', DTP6.Date);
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
            D_MONY[i] := CDSetDelta.FieldByName('D_MONY').AsString;
            C_MONY[i] := CDSetDelta.FieldByName('C_MONY').AsString;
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
            P_VENDOR_CD[i] := CDSetDelta.FieldByName('P_VENDOR_CD').AsString;

            if CDSet3.Active then begin
               BUD_SEQNO[i] := CDSet3.FieldByName('BUD_SEQNO').AsString;
               GUBUN[i] := CDSet3.FieldByName('GUBUN').AsString;
               GUBUN1[i] := CDSet3.FieldByName('GUBUN1').AsString;
            end;

            // 한번에 한건씩만 처리하기 위함.
            i := i + 1;
            CDSetDelta.Next;
            Continue;
         end;

         //수정된 데이타나 지출예정일자를 변경시킬 경우
         if (wState = 'U') or (DTP6.Tag = 1) then begin
            US[i] := 'U';
            FIS_DTE[i] := FormatDateTime('YYYYMMDD', DTP6.Date);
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
            P_VENDOR_CD[i] := CDSetDelta.FieldByName('P_VENDOR_CD').AsString;


            if CDSet3.Active then begin
               BUD_SEQNO[i] := CDSet3.FieldByName('BUD_SEQNO').AsString;
               GUBUN[i] := CDSet3.FieldByName('GUBUN').AsString;
               GUBUN1[i] := CDSet3.FieldByName('GUBUN1').AsString;
            end;

            if CDSetDelta.FieldByName('FIS_DTE').AsString <> '' then
               FIS_DTE[i] := FormatDateTime('YYYYMMDD', DTP6.Date);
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
               REG_USR[i] := CDSetDelta.FieldByName('REG_USR').AsString;
            if CDSetDelta.FieldByName('UPDT_DTE').AsString <> '' then
               UPDT_DTE[i] := CDSetDelta.FieldByName('UPDT_DTE').AsString;
            if CDSetDelta.FieldByName('UPDTPS').AsString <> '' then
               UPDTPS[i] := CDSetDelta.FieldByName('UPDTPS').AsString;
            if CDSetDelta.FieldByName('DEPT_CD').AsString <> '' then
               DEPT_CD[i] := CDSetDelta.FieldByName('DEPT_CD').AsString;
            if CDSetDelta.FieldByName('COST_UNT').AsString <> '' then
               COST_UNT[i] := CDSetDelta.FieldByName('COST_UNT').AsString;
            if CDSetDelta.FieldByName('FUNDS_KND_CD').AsString <> '' then
               FUNDS_KND_CD[i] :=
                  CDSetDelta.FieldByName('FUNDS_KND_CD').AsString;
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
               SLP_ACT_CD[i] := CDSetDelta.FieldByName('SLP_ACT_CD').AsString;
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

            if CDSet3.Active then begin
               if CDSet3.FieldByName('BUD_SEQNO').AsString <> '' then
                  BUD_SEQNO[i] := CDSet3.FieldByName('BUD_SEQNO').AsString;
               if CDSet3.FieldByName('GUBUN').AsString <> '' then
                  GUBUN[i] := CDSet3.FieldByName('GUBUN').AsString;
               if CDSet3.FieldByName('GUBUN').AsString <> '' then
                  GUBUN1[i] := CDSet3.FieldByName('GUBUN1').AsString;
            end;

            // 한번에 한건씩만 처리하기 위함.
            i := i + 1;
            CDSetDelta.Next;
            Continue;
         end;

         CDSetDelta.Next;
      end;

      if i = 0 then
         Exit;

      ShowWait(112);
      Application.ProcessMessages;

      // gca_p_80.pas
      try
         rv := gca_p_GCPSLPFT(IntToStr(i),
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
            o_SEQNO
            );

         // 성공체크
         if (rv > 0) then begin
            if (VarToStr(SEQNO[0]) = '000') then begin
               // 이부분에서 필수입력항목이 입력되지 않았다는 Message가 나온다.
               with CDSet1 do begin
                  DisableControls;
                  Tag := 1;
                  First;
                  while not eof do begin
                     Edit;
                     FieldByName('SEQNO').Value := VarToStr(o_SEQNO[0]);
                     Post;
                     Next;
                  end;
                  Tag := 0;
                  EnableControls;
               end;
            end;

            //Panel에 전표번호를 보여준다.
            if VarToStr(SEQNO[0]) = '000' then
               PnlSEQNO.Caption := VarToStr(o_SEQNO[0]);
            sSEQNO := PnlSEQNO.Caption;

            // 미처리인경우 미처리내역 조회
            if BitBtnNot.Tag = 1 then begin
               BitBtnNotClick(Sender);
               BitBtnNot.Tag := 0;
            end;
            fDelCount := 0; // 삭제된 건수 다시 리셋한다.

            MessageDlgTimer('전표처리가 완료되었습니다...');
         end;

      finally
         //메모리를 해제한다.
         DTP6.Tag := 0; // 수정된거 저장했다.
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

         //output parameter,
         VarClear(o_SEQNO);
      end;

      CheckSEQNO(sSEQNO);

   finally
      CDSet1.AfterScroll := CDSet1AfterScroll;
      HideWait;
   end;
end;

// 행번호 계산

procedure TGC1101S.CDSet1CalcFields(DataSet: TDataSet);
var
   ldMoney: double;
   lsACCTCD, lsCOSTUNT: string;
begin
   try
      if CDSet1.State = dsInsert then
         CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount + 1
      else begin
         if CDSet1.RecNo > 0 then
            CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecNo
         else
            CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount;
      end;
      GetSlipSum(TObject(DataSet));

      try
         lsACCTCD := CDSet1.FieldByName('ACCT_CD').AsString;
         lsCOSTUNT := CDSet1.FieldByName('COST_UNT').AsString;

         ldMoney := GCCmnDMS.getBudReminiderMoney(lsCOSTUNT, lsACCTCD, '2');
         CDSet1.FieldByName('BUD_Money').Value := ldMoney;
      except
      end;

   except
      on e: exception do begin
         MessageDlgTimer('Calc Fields Event' + #13 + e.Message);
      end;
   end;
end;

// 저장하기 전 처리

procedure TGC1101S.CDSet1BeforePost(DataSet: TDataSet);
   function IsIN_ACCT_CD(ACCT_CD: String): Boolean;
   begin
        Result := False;

        if (Trim(ACCT_CD) = '11114') or   (*기업자유예금   *)
           (Trim(ACCT_CD) = '11113') or   (*보통예금       *)
           (Trim(ACCT_CD) = '11111') or   (*현금           *)
           (Trim(ACCT_CD) = '61130') or   (*이자수익       *)
           (Trim(ACCT_CD) = '12114') or   (*특정예금(장기) *)
           (Trim(ACCT_CD) = '12140') or   (*퇴직보험예치금 *)
           (Trim(ACCT_CD) = '11221') then (*선급법인세     *)

           Result := True;
   end;
var
   BeforeACCT_CD, sACCT_CD: String;
begin
     if (CDSet1.Tag = 1) or (CDSet1.FIeldByName('FLAG').AsString = 'D') then
        Exit;

     ///// 2007-07-05(+)
     if (CDSet1.FIeldByName('FLAG').AsString = 'U') then begin

        //
        //
        //
        if IsModifyACCT_CD(Trim(CDSet1.FIeldByName('REGDTE').AsString),
                           Trim(CDSet1.FIeldByName('SLP_CD').AsString),
                           Trim(CDSet1.FIeldByName('SEQNO').AsString),
                           CDSet1.FIeldByName('ROWNO').AsInteger,
                           CDSet1.FIeldByName('ACCT_CD').AsString,
                           BeforeACCT_CD) then begin

           sACCT_CD := Trim(CDSet1.FIeldByName('ACCT_CD').AsString);


           if ((IsIN_ACCT_CD(BeforeACCT_CD)) and (not IsIN_ACCT_CD(sACCT_CD))) then
              CDSet1.FieldByName('SVG_TRS_CD').Value := NULL;

           if not((sACCT_CD = '11291') or                                       (* 전도금         *)
                  (sACCT_CD = '11219') or                                       (* 기타선급비용   *)
                  (sACCT_CD = '11292') or                                       (* 가지급금       *)
                  (sACCT_CD = '21690')) then                                    (* 기타미지급비용 *)
              CDSet1.FieldByName('FUNDS_CD').Value := NULL;



           if not DBCBoxMgtNo.Enabled then
              CDSet1.FieldByName('MGTNO').Value := NULL;


           //------------------------------------------------------------
           //계정이 바뀐 경우...여기서...MGTITEM이 clear되므로...
           //Accno check에서 걸려서...계좌번호 없다고 오류 발생함...
           //
           //만약 이걸 지우면...??
           //
           //------------------------------------------------------------
           //SetBeforeMGTITEM(BeforeACCT_CD);


           //
           //
           //
        end;
     end;
     ///////////////////////////////


     // 필수 입력값 체크 ( 계정과목, 금액, 결의구분, 자금종류, 사업장구분, 신청부서 )
     if Trim(CDSet1.FieldByName('ACCT_CD').AsString) = '' then begin
        MessageDlgTimer('계정과목을 입력하십시오.');
        DBGrid1.SelectedIndex := 2;
        DBGrid1.SetFocus;
        Abort;
     end;


     if Trim(CDSet1.FieldByName('TITLE').AsString) = '' then begin
        MessageDlgTimer('품명을 입력하십시오.');
        DBGrid1.SelectedIndex := 6;
        DBGrid1.SetFocus;
        Abort;
     end;

     if (Trim(CDSet1.FieldByName('D_MONY').AsString) = '') and
        (Trim(CDSet1.FieldByName('C_MONY').AsString) = '') then begin
        MessageDlgTimer('금액을 입력하십시오.');
        DBGrid1.SelectedIndex := 7;
        DBGrid1.SetFocus;
        Abort;
     end;

     if (CDSet1.FieldByName('D_MONY').AsFloat <> 0) and
        (CDSet1.FieldByName('C_MONY').AsFloat <> 0) then begin
        MessageDlgTimer('차변금액과 대변금액은 동시에 입력할 수 없습니다.');
        DBGrid1.SelectedIndex := 7;
        DBGrid1.SetFocus;
        Abort;
     end;

     if ((Trim(CDSet1.FieldByName('ACCT_CD').AsString) = '') and
         (Trim(CDSet1.FieldByName('C_MONY').AsString) = '') and
         (Trim(CDSet1.FieldByName('D_MONY').AsString) = '')) then begin
         CDSet1.CancelUpdates;
         Exit;
     end;
     
     if DBLCBoxSLP_CD.Text <> '' then
        CDSet1.FieldByName('SLP_CD').Value := DBLCBoxSLP_CD.KeyValue
     else begin
          MessageDlgTimer('결의구분을 선택하십시오.');
          DBLCBoxSLP_CD.SetFocus;
          Abort;
     end;

     if DBLCBox01.Text = '' then begin
        MessageDlgTimer('자금종류를 선택입력 하십시오.');
        DBLCBox01.SetFocus;
        Abort;
     end;

     if DBLCBoxHOSPI.Text <> '' then
        CDSet1.FieldByName('HOSPI').Value := DBLCBoxHOSPI.KeyValue
     else begin
          MessageDlgTimer('사업장구분을 선택하십시오.');
          DBLCBoxHOSPI.SetFocus;
          Abort;
     end;
     
     if (CDSet1.FieldByName('COST_UNT').AsString = '') or (DBLCBoxCU0.Text = '') then begin
        MessageDlgTimer('신청부서를 입력하십시오.');
        Edt_CostUnt.SetFocus;
        Abort;
     end;

     // 거래처 등록
     if (DBEdit1.Enabled) then begin
        if (DBEdit1.Text = '') or ((not RBtn3.Checked) and (DBLCBoxVC.Text = '')) then begin
           MessageDlgTimer('상대처를 선택 입력하십시오.');
           DBEdit1.SetFocus;
           Abort;
        end;
     end;

     if (RBtn2.Checked) and (Length(DBEdit1.Text) > 5) then begin
        MessageDlg('부서로 등록시에는 부서코드 5자리만 입력이 가능합니다.', mtInformation, [mbOK], 0);
        DBEdit1.SetFocus;
        DBEdit1.SelectAll;
        Abort;
     end;

     //관리번호 입력여부 확인
     if (DBCBoxMgtNo.Enabled) and (Trim(DBCBoxMgtNo.Text) = '') then begin
        MessageDlgTimer('관리번호를 입력하십시오.');
        DBCBoxMgtNo.SetFocus;
        Abort;
     end;

     
     //--------------------------------------------------------
     //관리번호 입력여부 확인
     //--------------------------------------------------------
     if (DBE_FundsCd.Enabled) and ((DBE_FundsCd.Text = '') or (DBLC_FundsCd.Text = '')) then begin
        MessageDlgTimer('전도금에 대한 대상계정을 입력하십시오.');
        DBE_FundsCd.SetFocus;
        Abort;
     end;

     
     //--------------------------------------------------------
     // 관리항목을 세팅한다.
     //--------------------------------------------------------
     if not CheckMGTITEM('MGTITEM1', 'MGTITEM1_NM') then
        Abort;

     if not CheckMGTITEM('MGTITEM2', 'MGTITEM2_NM') then
        Abort;

     if not CheckMGTITEM('MGTITEM3', 'MGTITEM3_NM') then
        Abort;


     //--------------------------------------------------------
     // 상대처, 은행코드, 거래처를 입력한다.
     //--------------------------------------------------------     
     if RBtn1.Checked then
        CDSet1.FieldByName('BIL_CD').Value := '1'
     else if RBtn2.Checked then
          CDSet1.FieldByName('BIL_CD').Value := '2'
     else if RBtn3.Checked then
          CDSet1.FieldByName('BIL_CD').Value := '3';

     //행번호
     if CDSet1.FieldByName('ROWNO').AsInteger = 0 then begin
        iLastRowNo := iLastRowNo + 1;
        CDSet1.FieldByName('ROWNO').ReadOnly := False;
        CDSet1.FieldByName('ROWNO').Value := iLastRowNo;
     end;

     
     //전표처리단계세팅
     if (CDSet1.FieldByName('SLP_ACT_CD').Value = Null) or (CDSet1.FieldByName('SLP_ACT_CD').AsString = '') then begin
        // 원무이거나 어드민 계정인 경우 회계처리로 입력한다..
        if ((s_DEPT_CD = gsAC) or (gUserID = gsAdmin)) then
           CDSet1.FieldByName('SLP_ACT_CD').Value := '7'
        else
            CDSet1.FieldByName('SLP_ACT_CD').Value := '1';
     end
     
     else
         CDSet1.FieldByName('SLP_ACT_CD').Value := sSLP_ACT_CD;


     // 전도금 계정 입력시에는 입력된 계정코드를 자금코드로 입력해준다.
     if (CDSet1.FieldByName('FUNDS_CD').Value = Null) or
        (CDSet1.FieldByName('FUNDS_CD').AsString = '') then
        CDSet1.FieldByName('FUNDS_CD').Value := CDSet1.FieldByName('ACCT_CD').Value;


     //등록부서.발생일자, 플래그세팅.
     if sDEPT_CD = '' then
        sDEPT_CD := s_DEPT_CD;

     CDSet1.FieldByName('DEPT_CD').AsString := sDEPT_CD;
     CDSet1.FieldByName('OCC_DTE').Value := CDSet1.FieldByName('FIS_DTE').Value;
     CDSet1.FieldByName('REGDTE').Value := sREGDTE;


     //금액이 Null이면 0을 대입한다.
     if CDSet1.FieldByName('D_MONY').AsString = '' then
        CDSet1.FieldByName('D_MONY').Value := 0;
        
     if CDSet1.FieldByName('C_MONY').AsString = '' then
        CDSet1.FieldByName('C_MONY').Value := 0;

     if CDSet1.FieldByName('EXC_RAT').AsString = '' then
        CDSet1.FieldByName('EXC_RAT').Value := 0;


     // 11111(현금),11113(보통예금),11114(기업자유예금),11221(선급법인세),12114(특정예금장기),12140(퇴직보험예치금),61130(이자수익):2005-02-14
     if (CDSet1.FieldByName('ACCT_CD').AsString = '11114') or
        (CDSet1.FieldByName('ACCT_CD').AsString = '11113') or
        (CDSet1.FieldByName('ACCT_CD').AsString = '11111') or
        (CDSet1.FieldByName('ACCT_CD').AsString = '61130') or
        (CDSet1.FieldByName('ACCT_CD').AsString = '12114') or
        (CDSet1.FieldByName('ACCT_CD').AsString = '12140') or
        (CDSet1.FieldByName('ACCT_CD').AsString = '11221') then begin

        // 수입전표일경우
        if (DBLCBoxSLP_CD.KeyValue = '1') then begin
           // 이자수익(수입이자(원금불산입)
           if CDSet1.FieldByname('ACCT_CD').AsString = '61130' then
              CDSet1.FieldByName('SVG_TRS_CD').Value := '6'

           // 선급제세(법인세지급)
           else if CDSet1.FieldByName('ACCT_CD').AsString = '11221' then
                CDSet1.FieldByName('SVG_TRS_CD').Value := '9'

           // 불입
           else
               CDSet1.FieldByName('SVG_TRS_CD').Value := '0'
        end

        // 지출전표일경우
        else if (CDSet1.FieldByName('ACCT_CD').AsString <> '11221') and
                (CDSet1.FieldByName('ACCT_CD').AsString <> '61130') and
                (DBLCBoxSLP_CD.KeyValue = '2') then
                // 인출
                CDSet1.FieldByName('SVG_TRS_CD').Value := '1';
        end;

        // 첫번째 행의 품명과 상대처를 저장한다.
        if (CDSet1.RecNo = 1) or (CDSet1.RecNo = -1) then begin
           sHOSPI        := CDSet1.FieldByName('HOSPI').AsString;
           sFUNDS_KND_CD := CDSet1.FieldByName('FUNDS_KND_CD').AsString;
           sCOST_UNT     := CDSet1.FieldByName('COST_UNT').AsString;
           sVENDOR       := CDSet1.FieldByName('VENDOR').AsString;
           sDEPT_CD      := CDSet1.FieldByName('DEPT_CD').AsString;
           sBIL_CD       := CDSet1.FieldByName('BIL_CD').AsString;
           sCHECKNO      := CDSet1.FieldByName('CHECK_NO').AsString;
           sTITLE        := CDSet1.FieldByName('TITLE').AsString;
           sSLP_ACT_CD   := CDSet1.FieldByName('SLP_ACT_CD').AsString;
           sSLP_CD       := CDSet1.FieldByName('SLP_CD').AsString;
        end

        else begin
             sHOSPI        := CDSet1.FieldByName('HOSPI').AsString;
             sSLP_CD       := CDSet1.FieldByName('SLP_CD').AsString;
             sFUNDS_KND_CD := CDSet1.FieldByName('FUNDS_KND_CD').AsString;
             sCOST_UNT     := CDSet1.FieldByName('COST_UNT').AsString;

             // 나중에 추가입력한 자료는 기존의 입력부서를 부서로 등록한다.
             sDEPT_CD      := CDSet1.FieldByName('DEPT_CD').AsString;
        end;
end;

procedure TGC1101S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 추가

procedure TGC1101S.BitBtnNewClick(Sender: TObject);
begin
   if (CDSet1.Active) and (CDSet1.LockType = ltBatchOptimistic) then begin
      CDSet1.Append;
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
   end;
end;

// 예산합의 자료가 현재 작업하고자 하는 전표의 행 데이터에 존재하는지 검사.

function TGC1101S.BUDAgreCheck(DataSet: TDataSet): Boolean;
var
   bm: TBookMark;
begin
   Result := False;
   DataSet.DisableControls;
   try
      // 현재 선택된 행 저장.
      bm := DataSet.GetBookmark;

      // 선택된 전표의 모든 행에서 검사하기위해서 최상위 행으로...
      DataSet.First;
      while not DataSet.Eof do begin
         // 합의 번호필드가 비어있는지 검사한다.
         Result := not
            SameText(Trim(DataSet.FieldByName('BUD_AGRE_NO').AsString), EmptyStr);

         if Result then begin
            MessageDlg('예산합의를 거친 결의서 입니다.' + #13#13 +
               '회계반려 > 예산반려 > 전표삭제 단계를 통해 처리 하십시오.',
               mtInformation, [mbOK], 0);

            Exit;
         end;

         // 다음행 검사.
         DataSet.Next;
      end;

   finally
      // 북마크 검사후 원래 선택된 행으로 선택포인트 이동한다.
      if DataSet.BookmarkValid(bm) then
         DataSet.GotoBookmark(bm);

      DataSet.FreeBookMark(bm);

      DataSet.EnableControls;
   end;
end;

// 삭제

procedure TGC1101S.BitBtnDelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then begin
      myDialogs.MessageDlgTimer('삭제할 자료가 없습니다.');
      Exit;
   end;

   if CDSet3.FieldByName('SLP_ACT_CD').AsString > '6' then begin
      MessageDlg('이미 처리된 전표는 삭제할 수 없습니다.', mtInformation,
         [mbOK], 0);
      Exit;
   end;

   // 증빙영수증이 계산서및 세금계산서자료로 반영되어있는지 검사.
   if GCCmnDMS.isAttachDocRegOfGCTAXBLT(CDSet3.FieldByName('c_SheetNo').AsString,
      '1') then begin
      MessageDlgTimer('결의서에 첨부된 증빙영수증이 계산서 및 세금계산서에 반영되어있습니다.'
         + #13#13 +
         '결의서를 회계반려하시기 전에 해당 계산서및 세금계산서를 ' + #13#13 +
         '세금계산서및 계산서 관리화면에서 삭제후 작업하십시오. ');
      Exit;
   end;

   {2007-12-13 변영만 : 행 삭제일 경우에도 회계 예산 변경 계정일 경우에는 삭제가 가능 하도록...}
   if not SameText(CDSetAC.FieldByName('ACCMODIFY').AsString,
                        'Y') then begin
       // 예산합의건 포함된 결의서인지 검사
       if BUDAgreCheck(Self.CDSet1) then begin
          Exit;
       end;
   end;

   if MessageDlg('선택된 행의 자료를 삭제하시겠습니까?', mtInformation,
      [mbOK, mbCancel], 0) = mrOk then begin
      //    if CDSet1.FieldByName('FLAG').AsString <> ' ' then Exit;
      CDSet1.Edit;
      CDSet1.FieldByName('FLAG').AsString := 'D';
      CDSet1.Post;
      // 삭제건수
      fDelCount := fDelCount + 1;
      // 삭제된 필드를 안 보여주기 위하여 필터링을 한다.
      CDSet1.DisableControls;
      CDSet1.Filtered := False;
      CDSet1.Filter := 'FLAG <> ''D''';
      CDSet1.Filtered := True;
      CDSet1.EnableControls;
      // 금액체크
      GetSlipSum(Sender);
   end;
end;

// Detail Date Change

procedure TGC1101S.DS1DataChange(Sender: TObject; Field: TField);
var
   wACCTCD: string;
begin
   try
      // 조회상태일때 계약번호/납입기간 조회...
      if CDSet1.State = dsBrowse then begin
         CheckACCT_CD(CDSet1.FieldByName('ACCT_CD').AsString);
         CheckRPLCOT;
      end;

      //전표의 합계를 구하기 위해 각행의 값을 기억한다.
      if (Field = CDSet1D_MONY) or (Field = CDSet1C_MONY) then begin
         fC_MONY := CDSet1.FieldByName('C_MONY').AsFloat;
         fD_MONY := CDSet1.FieldByName('D_MONY').AsFloat;
      end;

      // 입력, 수정상태일때 값 체크
      if (CDSet1.State in [dsInsert, dsEdit]) then begin
         // 전표 등록시에 신청부서가 변경시 증빙코드가 '부서'로 되어있으면 신청부서를 거래처로 넣어준다. 2000.01.18 (오옥경)
         if (Field = CDSet1COST_UNT) and (RBtn2.Checked) and
            (CDSet1.FieldByName('COST_UNT').AsString <> '') then
            // 거래처의 값을 신청부서로 입력해준다.
            CDSet1.FieldByName('VENDOR').AsString :=
               CDSet1.FieldByName('COST_UNT').AsString;

         // 풀명세팅.
         if (DBLCBoxSLP_CD.KeyValue = '1') and (Field = CDSet1ACCT_CD) and
            (CDSet1.FieldByName('ACCT_CD').AsString <> '') then
            CDSet1.FieldByName('TITLE').AsString := sTITLE;

         // 계정체크
         if (Field = CDSet1ACCT_CD) and (CDSet1.FieldByName('ACCT_CD').AsString
            <> '') then begin
            if (CDSet1.FieldByName('ACCT_CD').Value <> Null) and
               (CDSet1.FieldByName('LuACCT_CD').Value = Null) then begin
               MessageDlgTimer('입력계정이 아닙니다.');
               CDSet1.FieldByName('ACCT_CD').Value := Null;
               DBGrid1.SelectedIndex := 2;
               Abort;
            end
            else begin
////// 2007-08-06 (+)
               if Trim(CDSetAC.FieldByName('ACCT_CD').AsString) <> Trim(CDSet1.FieldByName('ACCT_CD').AsString) then
                  bACCTCD := CDSetAC.FieldByName('ACCT_CD').AsString; /// 2007-08-06 (+)
////////////////////

               CDSetAC.Locate('ACCT_CD',
                  VarArrayOf([CDSet1.FieldByName('ACCT_CD').AsString])[0], []);

               if CDSet3.Active then begin
                  // 대체전표이면 예산편성구분이 지정된 계정에 대한 편집가능 여부검사를 하지 않는다.
                  if (CDSet3.FieldByName('SLP_CD').AsString < '3') and
                     (CDSet3.FieldByName('SLP_ACT_CD').AsString >= '3') and
                     (CDSet3.FieldByName('SLP_ACT_CD').AsString <= '6') and
                     (CDSet3.FieldByName('BUD_SEQNO').AsString > '0') then begin
                     if not SameText(CDSetAC.FieldByName('ACCMODIFY').AsString,
                        'Y') then begin
                        MessageDlg('예산합의 전표에대한 변경 허용된 계정과목이 아닙니다.'
                           + #13 + #10 + '' + #13 + #10 +
                           '계정과목 코드를 확인 하신후 작업하십시오.' + #13 + #10 +
                           '', mtInformation, [mbOK], 0);
                        dbg_help.Visible := False;
                        CDSet1.Cancel;
                        Abort;
                     end;
                  end;
               end;
            end;
         end;

         //사용자가 입력한 계정으로 이동. 입력계정인지를 체크|필수입력항목들을 체크.

         if (Field = CDSet1ACCT_CD) then begin
            DBCBox1.Text := '';
            DBCBoxMgtNo.Text := '';
            wACCTCD := Trim(CDSet1.FieldByName('ACCT_CD').AsString);

            //계정에 대한 세팅을 실시
            if not SameText(wACCTCD, EmptyStr) then
            begin
///////////////  2007-08-06 (+)
               ChangeACCT_CD(bACCTCD, wACCTCD);

///////////////

               CheckACCT_CD(wACCTCD);
            end;
         end;
      end;
   except
      on e: exception do begin
         MessageDlgTimer('Data Change Event' + #13 + e.Message);
      end;
   end;
end;

procedure TGC1101S.CDSet1D_MONYGetText(Sender: TField; var Text: string;
   DisplayText: Boolean);
begin
   if (Sender.AsString = '') or (Sender.AsString = '0') then
      DisplayText := False
   else
      Text := FloatToStrF(Sender.AsFloat, ffCurrency, 15, 0);
end;

// 신규등록

procedure TGC1101S.CDSet1NewRecord(DataSet: TDataSet);
begin
   try
      fD_MONY := 0;
      fC_MONY := 0;
      with CDSet1 do begin
         FieldByName('FLAG').AsString := 'I';
         FieldByName('HOSPI').Value := sHOSPI;
         FieldByName('FUNDS_KND_CD').Value := sFUNDS_KND_CD;
         FieldByName('COST_UNT').Value := sCOST_UNT;
         FieldByName('DEPT_CD').Value := sDEPT_CD;
         FieldByName('FIS_DTE').Value := FormatDateTime('YYYYMMDD', DTP6.Date);
         FieldByName('SEQNO').Value := sSEQNO;
         FieldByName('VENDOR').Value := sVENDOR;
         FieldByName('BIL_CD').Value := sBIL_CD;
         FieldByName('CHECK_NO').Value := sCHECKNO;
         FieldByName('SLP_ACT_CD').Value := sSLP_ACT_CD;
         FieldByName('SLP_CD').Value := sSLP_CD;
         //수입전표의 경우.
         if (DBLCBoxSLP_CD.KeyValue = '1') and (sTITLE = '') then
            FieldByName('TITLE').Value := ''
         else
            FieldByName('TITLE').Value := sTITLE;

         FieldByName('P_VENDOR_CD').Value := '';
      end;
   except
      on e: exception do begin
         MessageDlgTimer('New Record Event' + #13 + e.Message);
      end;
   end;
end;

// 전표종류

procedure TGC1101S.DBLCBoxSLP_CDClick(Sender: TObject);
var
   sSLP_CD: string;
begin
     CheckSLP_CD;

     if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
        Exit;

     sSLP_CD := CDSet1.FieldByName('SLP_CD').AsString;

     
     // 저장된 전표: 전표코드를 수정할 수 없다.
     if (CDSet1.RecordCount > 0) and (CDSet1.FieldByName('SEQNO').AsString <> '000') then begin
        MessageDlgTimer('저장된 전표의 전표코드는 수정하실 수 없습니다.');
        DBLCBoxSLP_CD.KeyValue := sSLP_CD;
        Exit;
     end;


     // 신규 전표, 데이터가 없는 경우,
     if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then begin
        BitBtnRegClick(Sender);
        Exit;
     end;


     // 신규 전표, 데이터가 있는 경우,
     if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then
        CDSet1.Post;

     try
        CDSet1.DisableControls;
        CDSet1.First;
        sSLP_CD := CDSet1.FieldByName('SLP_CD').AsString;
        //신규 전표코드와 비교
        if DBLCBoxSLP_CD.KeyValue <> sSLP_CD then begin
           if MessageDlg('전표종류를 바꾸시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
              while not CDSet1.Eof do begin
                    CDSet1.Edit;
                    CDSet1.FieldByName('SLP_CD').Value := DBLCBoxSLP_CD.KeyValue;
                    CDSet1.Next;
              end;
           end
           else
               DBLCBoxSLP_CD.KeyValue := sSLP_CD;
        end;
     finally
            CDSet1.EnableControls;
     end;
end;

// Columns Color

procedure TGC1101S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   try
      if Column.ReadOnly then
         Column.Color := $00DADADA
      else
         Column.Color := clWhite;
   except
      on e: exception do begin
         MessageDlgTimer('Draw Column Event' + #13 + e.Message);
      end;
   end;
end;

// 자금종류

procedure TGC1101S.DBLCBox01Click(Sender: TObject);
begin
     if (not CDSet1.Active) then
        Exit;

     sFUNDS_KND_CD := DBLCBox01.KeyValue;

     CDSet1.Edit;
     CDSet1.FieldByName('FUNDS_KND_CD').Value := DBLCBox01.KeyValue;

     if DBLCBox08.KeyValue <> null then begin
        CDSet1.FieldByName('BNK_CD').AsString := DBLCBox08.KeyValue;
        CheckBNK_CD(DBLCBox08);
     end;
end;

// 출력

procedure TGC1101S.BitBtnPriClick(Sender: TObject);
var
   wFisDte: string;
   wADOQuery : TADOQuery;   
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then begin
      myDialogs.MessageDlgTimer('출력할 자료가 없습니다. ' + #13 +
         '등록중인 자료는 저장후 출력가능합니다.');
      exit;
   end;

   try
      SCreen.Cursor := crHourGlass;
      // 레포트화면생성 (낱장출력)
      Application.CreateForm(TGC1101S1, GC1101S1);

      CDSet1.DisableControls;

      with GC1101S1 do begin
         QRL_Hospi.Caption := CDSet1.FieldByName('LuHOSPI').AsString;
         // 작성부서,증빙서번호,성명,차변금액합계,대변금액합계,수표번호
         if CDSet3.FieldByName('SLP_CD').AsString = '2' then
            begin (* 지출이면 전도금지출결의서*)
            if CDSet1.Locate('ACCT_CD', '11291', [loCaseInsensitive]) then
               PHeader.Caption := '전도금지출결의서'
            else
               PHeader.Caption := '지출결의서'
         end
         else begin (* 전도금수입이면 전도금정산서 *)
            if CDSet1.Locate('ACCT_CD', '11291', [loCaseInsensitive]) then
               PHeader.Caption := '전도금정산서'
            else
               PHeader.Caption := CDSet3.FieldByName('LuSLP_CD').AsString +
                  '결의서';
            //QRLcom_2.Caption  := '';
         end;

         // 자동지출전표인 경우에는 작성부서를 '원무과'로 세팅.
         //if CDSet3.FieldByName('SLP_CD').AsString = '2' then    //1:수입,2:지출,3:대체,4:자동수입,5:자동지출,6:자동대체,7:예금,8:고유목적)
        //2019.07.03
         if CDSet3.FieldByName('SLP_CD').AsString = '5' then
            QRL_Dept.Caption := '원무과'
         else
            QRL_Dept.Caption := CDSet3.FieldByName('LuDEPT_CD').AsString;

         QRl_SheetNo.Caption := CDSet3.FieldByName('c_SheetNo').AsString;

//         QRL_Name.Caption := CDSet3.FieldByName('PRESI').AsString;

//       2021.01.14 혜지샘 요청....전표에서 선택한 행의 거래처(상대처)와 무관한 대표자 명이 찍힌다.
//       거래처는 하단 DBEdit1.Text 를 찍어주고, 대표자는 CDSet3의 PRESI를 찍어주는 형태여서 이런 현상이 발생함.
//       CDSet1의 선택행의 사업자번호를 받아서 대표자명을 다시 셀렉 하자.
         wADOQuery := TADOQuery.Create(Application);
         wADOQuery.Connection := GCCmnDMS.ADOConnection1;
         If CDSet1.FieldByName('VENDOR').AsString <> '' Then
         Begin
             With wADOQuery Do
             Begin
                 Close;
                 SQL.Clear;
                 SQL.Text := 'SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, BNK_CD, PRESI    '
                           + '  FROM GEVNDIFT                                              '
                           + ' WHERE ISNULL(VALID, ''Y'') <> ''N''                         '
                           + '   AND BIZSNO = :iBIZSNO                                     ';
                 Parameters.ParamByName('iBIZSNO').Value := CDSet1.FieldByName('VENDOR').AsString;
                 Open;

                 QRL_Name.Caption := FieldByName('PRESI').AsString;
             End;
             wADOQuery.Destroy;             
         End
         Else
         Begin
             QRL_Name.Caption := '';
         End;

         QRL_DrSum.Caption := PnlD_MONY.Caption;
         QRL_CrSum.Caption := PnlC_MONY.Caption;
         QRl_VendorNm.Caption := DBLCBoxVC.Text + '(' + DBEdit1.Text + ')';
         //작성년월일,적요
         if CDSet3.FieldByName('SLP_CD').AsString = '1' then
            wFisDte := CDSet1.FieldByName('FIS_DTE').AsString
         else
            wFisDte := CDSet1.FieldByName('REGDTE').AsString;

         wFisDte := StringReplace(wFisDte, '-', '', [rfReplaceAll]);

         QRL_DTE.Caption := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-'
            + Copy(wFisDte, 7, 2);
         QRL_TITLE.Caption := CDSet3.FieldByName('TITLE').AsString;

         FSlipNo := Self.CDSet3.FieldByName('c_SheetNo').AsString;

         //금액
         QRL_Mony.Caption := '金' + To_KorNumber(fD_SUM) + '원정' + '(' +
            pnlD_MONY.Caption + ')';

         QuickRep1.ReportTitle := PHeader.Caption;

         QuickRep1.Preview;
      end;

   finally
      GC1101S1 := nil;
      GC1101S1.Free;
      fList.Free;
      fAList.Free;
      CDSet1.EnableControls;
      CDSet1.Last;
   end;
end;

procedure TGC1101S.CDSet3BeforeInsert(DataSet: TDataSet);
begin
   if BitBtnReg.Tag = 0 then
      Abort;
end;

// 신규등록

procedure TGC1101S.BitBtnRegClick(Sender: TObject);
var
  bEdit: Boolean;
begin
   iLastRowNo := 0; // 신규최종행번호
   sTITLE := '';
   sVENDOR := '';
   sBIL_CD := '';
   sCHECKNO := '';
   sSLP_ACT_CD := '';
   sSLP_CD := '';
   sDEPT_CD := s_DEPT_CD;
   sHOSPI := gUserHospi;
   sREGDTE := ''; // 등록일자.
   sSEQNO := '000'; // 신규전표번호.
   PnlSEQNO.Caption := '000'; // 신규전표번호.
   StaticText1.Caption := gSysDate_1;
   Edt_CostUnt.Text := s_DEPT_CD; // 책임회계단위
   DBLCBoxCU0.KeyValue := s_DEPT_CD;
   DBLCBox01.KeyValue := '1';
   //금액합계를 초기화한다.
   fD_SUM := 0;
   fC_SUM := 0;
   PnlD_MONY.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   PnlC_MONY.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

  bEdit := False;
  if (CDSet1.Active) then
  begin
    bEdit := (CDSet1.State in [dsInsert, dsEdit]);
    bEdit := bEdit or (CDSet1.UpdateStatus <> usUnmodified);
    if (bEdit = False) then
    begin
      CDSet1.DisableControls;
      try
        CDSet1.First;
        while (not CDSet1.EOF) and (not bEdit) do begin
          bEdit := CDSet1.State in [dsInsert, dsEdit];
          bEdit := bEdit or (CDSet1.UpdateStatus <> usUnmodified);
          CDSet1.Next;
        end;
      finally
        CDSet1.EnableControls
      end;
    end;
  end;

  if (bEdit) then begin
    if MessageDlg('수정 / 입력 중의 데이터가 있습니다.'
             + #13'수정 또는 입력 중인 데이터가 삭제 될 수 있습니다.'
          + #13#13'전표를 신규 등록 하시겠습니까?', mtInformation, [mbOk,
      mbCancel], 0) <> mrOK then Exit;
  end;

   CheckSEQNO(sSEQNO);
   CheckACCT_CD('');


   //전표테이블을 조회하는 루틴.
   with CDSet1 do begin
      Close;
      LockType := ltBatchOptimistic;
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
         + '        CHECK_NO,                     '
         + '        P_VENDOR_CD,                  '
         + '  		  '' '' 	FLAG                  '
         + '  from GCPSLPFT                      '
         + ' where REGDTE  = ''9999''            ';
      Open;
      Append;
   end;

   // 입력된 신청부서를 거래처로 입력해준다.
   RBtn1Click(RBtn2);
   RBtn2.Checked := True;
   CDSet1.FieldByName('VENDOR').AsString :=
      CDSet1.FieldByName('COST_UNT').AsString;
   // DBGrid Focus

   DBGrid1.SelectedIndex := 2;
   DBGrid1.SetFocus;
end;

procedure TGC1101S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCU then
         Edt_Dept.Text := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCU0 then
         Edt_CostUnt.Text := '';
      if TDBLookupComboBox(Sender) = DBLCBoxCU1 then
         Edt_CostUntCd.Text := '';
   end;
end;

procedure TGC1101S.DBLCBox06KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_Back then begin
      DBLCBox06.KeyValue := '';
      DBLCBox06.SetFocus;
   end;
end;

// 윗 그리드 더블 클릭시 반전처리한다.

procedure TGC1101S.DBGrid3DblClick(Sender: TObject);
var
   CHK_Y: string;
   CHK_N: string;
   CHK_E: string;
   wFlag: Integer;
   rv: Integer;
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
      exit;

   wFlag := 0;
   CHK_E := '8'; //회계처리완료
   CHK_Y := '7'; //회계처리
   CHK_N := '6'; //회계반려

   try
      if (DBGrid3.SelectedIndex = 1) and (CDSet3.Active) and (CDSet3.RecordCount
         > 0) then begin
         if (s_DEPT_CD <> gsAC) and (s_UserID <> gsAdmin) then begin
            MessageDlg('전표처리단계는 원무과만 수정이 가능합니다.',
               mtInformation,
               [mbOK], 0);
            Exit;
         end;

         if CDSet3.FieldByName('SLP_ACT_CD').Value > CHK_Y then begin
            MessageDlgTimer('회계처리가 완료된 전표는 수정하실 수 없습니다.');
            DetailEnabledChange(Self, Pnl_DataArea, False);
            Exit;
         end;

         if CDSet3.FieldByName('SLP_ACT_CD').Value = CHK_Y then begin
            // 반려처리 하는단계로 증빙영수증이 계산서및 세금계산서에 반영되어있는지 검사하여
            // 메시지를 디스플레이 한다.

            if
               GCCmnDMS.isAttachDocRegOfGCTAXBLT(CDSet3.FieldByName('c_SheetNo').AsString, '1') then begin
               MessageDlgTimer('결의서에 첨부된 증빙영수증이 계산서 및 세금계산서에 반영되어있습니다.'
                  + #13#13 +
                  '결의서를 회계반려하시기 전에 해당 계산서및 세금계산서를 ' + #13#13
                     +
                  '세금계산서및 계산서 관리화면에서 삭제후 작업하십시오. ');
               Exit;
            end;
         end;

         //사용자가 원무과이면 처리하는 부분.
         if (s_DEPT_CD = gsAC) or (s_UserID = gsAdmin) then begin
            CDSet3.DisableControls;
            CDSet3.Edit;
            // 회계처리
            if CDSet3.FieldByName('SLP_ACT_CD').Value < CHK_Y then begin
               if (pnlD_Mony.Caption) <> (pnlC_Mony.Caption) then begin
                  MessageDlgTimer('차변금액과 대변금액이 일치하지 않습니다.');
                  Exit;
               end;

               // 지출전표이고 수표번호가 있으면 지출완료로 처리한다.
               if (CDSet3.FieldByName('SLP_CD').AsString = '2') and
                  (CDSet1.FieldByName('CHECK_NO').AsString <> '') then begin
                  CDSet3.FieldByName('SLP_ACT_CD').Value := CHK_E;
               end
               else begin
                  CDSet3.FieldByName('SLP_ACT_CD').Value := CHK_Y;
               end;

               DetailEnabledChange(Self, Pnl_DataArea, False);
               wFlag := 1;
            end
               // 회계반려
            else begin
               if CDSet3.FieldByName('SLP_ACT_CD').Value = CHK_Y then begin
                  CDSet3.FieldByName('SLP_ACT_CD').Value := CHK_N;
                  DetailEnabledChange(Self, Pnl_DataArea, True);
               end;
               wFlag := -1;
            end;

            ShowWait(109);
            Application.ProcessMessages;

            try
               Screen.Cursor := crHourGlass;
               // gca_p_50.pas
               rv := gca_p_updGCPSLPFT(CDSet3.FieldByName('REGDTE').AsString,
                  (*가전표등록일자    *)
                  CDSet3.FieldByName('FIS_DTE').AsString, (*가전표지출예정일자*)
                  CDSet3.FieldByName('SLP_CD').AsString, (*가전표코드        *)
                  CDSet3.FieldByName('SEQNO').AsString, (*가전표일련번호    *)
                  CDSet3.FieldByName('SLP_ACT_CD').AsString,
                     (*가전표처리단계    *)
                  gUserID, (*수정자            *)
                  CDSet3.FieldByName('EXENM').AsString); (*등록프로그램      *)
               if rv = 0 then begin
                  MessageDlg('회계처리단계 변경 중 오류가 발생했습니다...',
                     mtWarning, [mbOK], 0);
                  wFlag := wFlag * (-1);
               end
               else begin
                  // MessageBox 보여주면 키를 한번 더 쳐야하므로 삭제요청함. (윤원팔선생님)
                  // MessageDlgTimer('회계처리단계 변경작업이 완료되었습니다.');
                  if DBLCBox06.KeyValue = '1' then
                     DisplayIncome; // 결의구분이 수입일경우
               end;

            except
            end;
         end;
      end;

   finally
      CDSet3.EnableControls;
      // 지출처리를 했으면 조회를 다시 하고 회계반려를 했으면 미처리내역을 조회한다.
      if wFlag = -1 then
         BitBtnSelClick(Sender)
      else if wFlag = 1 then
         BitBtnNotClick(Sender);
      HideWait;
   end;
end;

// 지출예정일 변경시..

procedure TGC1101S.DTP6Change(Sender: TObject);
var
   wFIS_DTE: string;
begin
   if (not CDSet1.Active) then
      Exit;

   // 날짜가 수정됨
   DTP6.Tag := 1;

   //회계처리된 전표의 날짜는 수정할 수 없다.
   wFIS_DTE := CDSet1.FieldByName('FIS_DTE').AsString;
   if CDSet1.FieldByName('SLP_ACT_CD').AsString > '6' then begin
      MessageDlgTimer('회계처리된 전표의 날짜는 수정하실 수 없습니다.');
      DTP6.Date := StrToDate2(wFIS_DTE);
      Exit;
   end
   else begin
      // 지출예정일이 변경되면 저장한다..
      if wFIS_DTE <> FormatDateTime('YYYYMMDD', DTP6.Date) then begin
         CDSet1.Edit;
         CDSet1.FieldByName('FIS_DTE').AsString := FormatDateTime('YYYYMMDD',
            DTP6.Date);
      end;
   end;
end;

procedure TGC1101S.DBLCBoxHOSPIClick(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   sHOSPI := DBLCBoxHOSPI.KeyValue;
   CDSet1.Edit;
   CDSet1.FieldByName('HOSPI').Value := DBLCBoxHOSPI.KeyValue;
   if CDSet1.FieldByName('COST_UNT').Value <> gsAC then
      CDSet1.FieldByName('COST_UNT').Value := '';
end;

procedure TGC1101S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   //합계금액을 구하는 로직을 다른 이벤트로 보내야 한다.
   try
      if (Key = #13) then begin
         if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 2) then
            DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
         else begin
            if DTP6.Enabled then
               DTP6.SetFocus
            else
               SelectNext(TWinControl(Sender), True, True);
         end;
      end;
   except
      on e: exception do begin
         MessageDlgTimer('Key Press Event' + #13 + e.Message);
      end;
   end;
end;

procedure TGC1101S.BitBtn2Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1111S), TGC1111S);
end;

procedure TGC1101S.DBLCBox06Click(Sender: TObject);
begin
   if DBLCBox06.KeyValue = '1' then
      BitBtn2.Visible := True
   else
      BitBtn2.Visible := False;

   // 회계일자가 Default
   RBtnFis.Checked := True;
   // 수입전표이면 수입액, 결의액, 미확인액을 보여준다.
   if DBLCBox06.KeyValue = '1' then begin
      Label26.Visible := True;
      pnl_Income.Visible := True;
      Label27.Visible := True;
      Label28.Visible := True;
      Label9.Visible := True;
      Pnl_ProcMony.Visible := True;
      Pnl_NotConfMony.Visible := True;
      Pnl_NotProcMony.Visible := True;
      RBtnFis.Caption := '회 계  일 자';
      DBGrid3.Columns[2].Title.Caption := '회 계  일 자';
      lbl_Income.Visible := True;
      pnl_Mony.Visible := True;
   end
   else begin
      lbl_Income.Visible := False;
      pnl_Mony.Visible := False;
      Label26.Visible := False;
      pnl_Income.Visible := False;
      Label9.Visible := False;
      Label27.Visible := False;
      Label28.Visible := False;
      Pnl_ProcMony.Visible := False;
      Pnl_NotConfMony.Visible := False;
      Pnl_NotProcMony.Visible := False;

      if DBLCBox06.KeyValue = '2' then {//지출} begin
         RBtnFis.Caption := '지출예정일자';
         DBGrid3.Columns[2].Title.Caption := '지출예정일자';
      end
      else if DBLCBox06.KeyValue = '3' then {//대체} begin
         RBtnFis.Caption := '회 계  일 자';
         DBGrid3.Columns[2].Title.Caption := '회 계  일 자';
      end;
   end;
end;

// 전체출력

procedure TGC1101S.BitBtnAllPriClick(Sender: TObject);
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then begin
      myDialogs.MessageDlgTimer('출력할 자료가 없습니다. ' + #13 +
         '등록중인 자료는 저장후 출력가능합니다.');
      exit;
   end;
   try
      ShowWait(005);
      Application.ProcessMessages;

      CDSet3.First;
      CDSet1.DisableControls;

      GC1101S2 := TGC1101S2.Create(Application);

      GC1101S2.QuickRep1.Preview;

   finally
      GC1101S2 := nil;
      GC1101S2.Free;
      Application.ProcessMessages;
      CDSet1.EnableControls;
   end;


end;

// 신청부서

procedure TGC1101S.DBLCBoxCU0Click(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   Edt_CostUnt.Text := DBLCBoxCU0.KeyValue;
   CDSet1.Edit;
   CDSet1.FieldByName('COST_UNT').Value := DBLCBoxCU0.KeyValue;
end;

procedure TGC1101S.CDSet3CalcFields(DataSet: TDataSet);
begin
   with CDSet3 do begin
      if FieldByName('EXENM').AsString = 'GC2' then
         FieldByName('CaExeNM').AsString := '부서행정'
      else
         FieldByName('CaExeNM').AsString := '재무회계';

      if FieldByName('SLP_ACT_CD').Value = '7' then
         FieldByName('CaSAC').Value := FieldByName('LuSLP_CD').Value +
            FieldByName('LuSAC').Value
      else
         FieldByName('CaSAC').Value := FieldByName('LuSAC').Value;
   end;

   // 전체출력 레포트
   CDSet3.FieldByName('c_MONEY').AsString := '金' +
      To_KorNumber(CDSet3.FieldByName('D_SUM').AsFloat) + '원정' + '(' +
      FloatToStrF(CDSet3.FieldByName('D_SUM').AsFloat, ffCurrency, 15, 0) + ')';

   if CDSet3.FieldByName('SLP_CD').AsString = '5' then begin
      CDSet3.FieldByName('c_TITLE').AsString := '지출결의서';
   end
   else if CDSet3.FieldByName('SLP_CD').AsString = '6' then
      CDSet3.FieldByName('c_TITLE').AsString := '대체결의서'
   (*2009.08.26 고유목적사업준비금*)
   else if CDSet3.FieldByName('SLP_CD').AsString = '8' then
      CDSet3.FieldByName('c_TITLE').AsString := '대체결의서'
   else begin
      CDSet3.FieldByName('c_TITLE').AsString :=
         CDSet3.FieldByName('LuSLP_CD').AsString + '결의서';
   end;

   // 자동지출전표인 경우에는 작성부서를 '원무과'로 세팅.
   if CDSet3.FieldByName('SLP_CD').AsString = '5' then
      CDSet3.FieldByName('c_DEPT').AsString := '원무과'
   else
      CDSet3.FieldByName('c_DEPT').AsString :=
         CDSet3.FieldByName('LuDEPT_CD').AsString;

   CDSet3.FieldByName('c_SheetNo').AsString :=
      CDSet3.FieldByName('FIS_DTE').AsString + '-' +
      CDSet3.FieldByName('SLP_CD').AsString + '-' +
      CDSet3.FieldByName('BIL_NO').AsString;

end;

// 거래처,부서,기타 클리시

procedure TGC1101S.RBtn1Click(Sender: TObject);
begin
   DBLCBoxVC.ListSource := nil;
   DBLCBoxVC.KeyField := '';
   DBLCBoxVC.ListField := '';
   CDSet1.FieldByName('VENDOR').EditMask := '';
   DBEdit1.MaxLength := 0;

   if TRadioButton(Sender) = RBtn1 then begin
      DBLCBoxVC.ListSource := DSVC;
      DBLCBoxVC.KeyField := 'BIZSNO';
      DBLCBoxVC.ListField := 'VENDOR_NM';
      CDSet1.FieldByName('VENDOR').EditMask := '999-99-99999;0;';
   end;
   if TRadioButton(Sender) = RBtn2 then begin
      DBLCBoxVC.ListSource := GCCmnDMS.DSCU;
      DBLCBoxVC.KeyField := 'DEPT_CD';
      DBLCBoxVC.ListField := 'DEPT_NM';
      DBEdit1.MaxLength := 5;
   end;

   DBEDIT1.SelectAll;
   if CDSet1.State in [dsEdit, dsInsert] then begin
      if DBEDIT1.Enabled then
         DBEDIT1.SetFocus;
   end;
end;

// 계좌번호를 채우는 로직

procedure TGC1101S.DBLCBox08Click(Sender: TObject);
begin
     CDSet1.FieldByName('BNK_CD').AsString := DBLCBox08.KeyValue;
     CheckBNK_CD(DBLCBox08);
end;

// 비용계정내용 조회

procedure TGC1101S.CheckRPLCOT;
begin
   // 경과수익비용계정에 대한 계약번호, 납입기간을 조회한다.
   if CDSet1.FieldByName('DET_REQ_NO').AsString <> '' then begin
      with CDSet_Rplcot do begin
         Close;
         Sql.Clear;
         SQL.Text := ' select CONTACT_NO, '
            + '        Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_SDTE), 102), ''.'', ''-'')+''~''+ '
            + '        Str_replace(CONVERT(VARCHAR(10), CONVERT(DATE, SUBM_EDTE), 102), ''.'', ''-'') SUBM_DTE '
            + '   from GCRPLCOT    '
            + '  where DET_REQ_NO = ''' +
               CDSet1.FieldByName('DET_REQ_NO').AsString + '''';
         Open;
      end;
      lbl_ContactNo.Visible := True;
      DBE_Contactno.Visible := True;
      DBE_SubmDte.Visible := True;
   end
   else begin
      lbl_ContactNo.Visible := False;
      DBE_Contactno.Visible := False;
      DBE_SubmDte.Visible := False;
   end;
end;

// 계정체크

procedure TGC1101S.CheckACCT_CD(const sACCT_CD: string);
begin
   if CDSet1.LockType = ltReadOnly then
      Exit;

   if sACCT_CD = '' then begin
      // 전도금
      lbl_FundsCd.Visible := False;
      DBE_FundsCd.Visible := False;
      DBLC_FundsCd.Visible := False;
      lbl_FundsCd.Enabled := False;
      DBE_FundsCd.Enabled := False;
      DBLC_FundsCd.Enabled := False;
      //상대처입력여부
      Label11.Enabled := False;
      DBEdit1.Enabled := False;
      DBEdit1.Color := $00DADADA;
      DBLCBoxVC.Color := $00DADADA;
      DBLCBoxVC.Enabled := False;
      //은행
      Label12.Enabled := False;
      DBLCBox08.Enabled := False;
      DBLCBox08.Color := $00DADADA;
      //계좌번호
      Label13.Enabled := False;
      DBCBox1.Enabled := False;
      DBCBox1.Color := $00DADADA;
      //관리번호
      Label14.Enabled := False;
      DBCBoxMgtNo.Enabled := False;
      DBCBoxMgtNo.Color := $00DADADA;
   end
   else begin
      // 전도금.기타의선급비용.가지급금,기타미지급비용(대상계정입력)
      if (sACCT_CD = '11291') or (sACCT_CD = '11219') or
         (sACCT_CD = '11292') or (sACCT_CD = '21690') then begin
         lbl_FundsCd.Visible := True;
         DBE_FundsCd.Visible := True;
         DBLC_FundsCd.Visible := True;
         lbl_FundsCd.Enabled := True;
         DBE_FundsCd.Enabled := True;
         DBLC_FundsCd.Enabled := True;
         DBE_FundsCd.Color := clWhite;
         DBLC_FundsCd.Color := clWhite;
      end
      else begin
         lbl_FundsCd.Visible := False;
         DBE_FundsCd.Visible := False;
         DBLC_FundsCd.Visible := False;
         lbl_FundsCd.Enabled := False;
         DBE_FundsCd.Enabled := False;
         DBLC_FundsCd.Enabled := False;
      end;
      with CDSetAC do begin
         // 거래처
         if FieldByName('VENDOR_YN').Value = 'Y' then begin
            Label11.Enabled := True;
            DBEdit1.Enabled := True;
            DBLCBoxVC.Enabled := True;
            DBEdit1.Color := clWhite;
            DBLCBoxVC.Color := clWhite;
         end
         else begin
            Label11.Enabled := False;
            DBEdit1.Text := '';
            DBEdit1.Enabled := False;
            DBLCBoxVC.Enabled := False;
            DBEdit1.Color := $00DADADA;
            DBLCBoxVC.Color := $00DADADA;
         end;

         (* 은행유무체크 (은행등록사항이거나, 수입전표이고 (이자수익이거나 선급법인세일경우) *)
         if (FieldByName('BNK_YN').Value = 'Y') or
            ((DBLCBoxSLP_CD.KeyValue = '1') and
            ((FieldByName('ACCT_CD').AsString = '61130') or
            (FieldByName('ACCT_CD').AsString = '11221'))) then begin
            Label12.Enabled := True;
            DBLCBox08.Enabled := True;
            DBLCBox08.Color := clWhite;
         end
         else begin
            Label12.Enabled := False;
            DBLCBox08.KeyValue := '';
            DBLCBox08.Enabled := False;
            DBLCBox08.Color := $00DADADA;
         end;

         (* 계좌유무체크 (계좌번호등록사항이거나, 수입전표이고 (이자수익이거나 선급법인세일경우) *)
         if (FieldByName('ACCNO_YN').Value = 'Y') or
            ((DBLCBoxSLP_CD.KeyValue = '1') and
            ((FieldByName('ACCT_CD').AsString = '61130') or
            (FieldByName('ACCT_CD').AsString = '11221'))) then begin
            Label13.Enabled := True;
            DBCBox1.Enabled := True;
            DBCBox1.Color := clWhite;
         end
         else begin
            Label13.Enabled := False;
            DBCBox1.Text := '';
            DBCBox1.Enabled := False;
            DBCBox1.Color := $00DADADA;
         end;

         (* 관리번호입력유무 체크 *)
         if (DBLCBoxSLP_CD.KeyValue = '1') and
            ((FieldByName('ACCT_CD').AsString = '61130') or
            (FieldByName('ACCT_CD').AsString = '11221')) then begin
            (* 수입전표이고 (이자수익이거나 선급법인세일경우도 예금관리번호 등록해야한다 *)
            Label14.Enabled := True;
            DBCBoxMgtNo.Color := clWhite;
            DBCBoxMgtNo.Enabled := True;
         end
         else if (FieldByName('MGTNO_YN').Value = 'Y') and
            not ((DBLCBoxSLP_CD.KeyValue = '1') and
            ((FieldByName('ACCT_CD').AsString = '21910') or
               (FieldByName('ACCT_CD').AsString = '22110'))) then begin
            Label14.Enabled := True;
            DBCBoxMgtNo.Color := clWhite;
            DBCBoxMgtNo.Enabled := True;
         end
         else begin
            Label14.Enabled := False;
            DBCBoxMgtNo.Text := '';
            DBCBoxMgtNo.Enabled := False;
            DBCBoxMgtNo.Color := $00DADADA;
         end;
      end;
   end;
end;

// 일자세팅

procedure TGC1101S.CheckSLP_CD;
begin
   if DBLCBoxSLP_CD.KeyValue = '1' then begin
      Label22.Caption := '수입  일자';
      //    RBtn2.Checked   := True;
   end;
   if DBLCBoxSLP_CD.KeyValue = '2' then begin
      Label22.Caption := '지출예정일';
      //    RBtn1.Checked   := True;
   end;
   if DBLCBoxSLP_CD.KeyValue = '3' then begin
      Label22.Caption := '회계  일자';
      //    RBtn3.Checked   := True;
   end;
 //// 2007-07-25(+)
   InitBank_CD(DBLCBoxSLP_CD.KeyValue = '1');
/////////////////////
end;

// 은행별 계좌번호를 가져오는 로직

procedure TGC1101S.CheckBNK_CD(Sender: TObject);
var
   sfund_kind, sBnk_cd, sAcct_cd, sAccNo: string;
begin
     sfund_kind := CDSet1.FieldByName('FUNDS_KND_CD').AsString;
     sBnk_cd := DBLCBox08.KeyValue;
     sAcct_cd := CDSet1.FieldByName('ACCT_CD').AsString;
     sAccNo := CDSet1.FieldByName('ACCNO').AsString;

     // 정확한 값이 들어올 경우엔 그 값만 비교하기 위함..
     if sfund_kind = '' then
        sfund_kind := '%';
     if sBnk_cd = '' then
        sBnk_cd := '%';
     if sAcct_cd = '' then
        sAcct_cd := '%';
     if sAccNo = '' then
        sAccNo := '%';

     with CDSetACCNO do begin
          Close;
          Sql.Clear;
          Sql.Text := 'SELECT DISTINCT ACCNO, BNK_CD, SEQNO               '
                    + ' FROM GCMSVMBT                                     '
                    + ' WHERE FUNDS_KND_CD LIKE rtrim(''' + sfund_kind + ''') '
                    + '   AND BNK_CD       LIKE rtrim(''' + sBnk_cd + ''') '
                    + '   AND ACCT_CD      LIKE rtrim(''' + sAcct_cd + ''') '
                    + '   AND ACCNO        LIKE rtrim(''' + sAccNo + ''') '
                    + ' ORDER BY ACCNO                                    ';
          Open;
          First;
     end;

     if TDBLookupCombobox(Sender) = DBLCBox08 then begin
        //계좌번호를 콤보박스의 리스트에 삽입한다.
        DBCBox1.Items.Clear;
        while not CDSetACCNO.EOF do begin
              DBCBox1.Items.Add(CDSetACCNO.FieldByName('ACCNO').AsString);
              CDSetACCNO.Next;
        end;

        if CDSetACCNO.RecordCount = 1 then begin
           CDSet1.FieldByName('ACCNO').Value := DBCBox1.Items[0];
           CDSet1.FieldByName('MGTNO').AsString := CDSetACCNO.FieldByName('SEQNO').AsString;
        end;
     end
     
     else if TDBCombobox(Sender) = DBCBox1 then begin
          //MgtNo를 콤보박스의 리스트에 삽입한다.
          DBCBoxMgtNo.Items.Clear;
          if CDSetACCNO.RecordCount = 1 then begin
             DBCBoxMgtNo.Items.Add(CDSetACCNO.FieldByName('SEQNO').AsString);
             DBCBoxMgtNo.ItemIndex := 0;
             CDSet1.FieldByName('MGTNO').AsString := DBCBoxMgtNo.Items[0];
          end

          else begin
               while not CDSetACCNO.EOF do begin
                     DBCBoxMgtNo.Items.Add(CDSetACCNO.FieldByName('SEQNO').AsString);
                     CDSetACCNO.Next;
               end;
               CDSet1.FieldByName('MGTNO').AsString := DBCBoxMgtNo.Items[0];
          end;
     end;
end;

// 관리항목을 입력하는 부분

function TGC1101S.CheckMGTITEM(const sMGTITEM: string; const sMGTITEM_NM:
   string): Boolean;
begin
   Result := False;
   with CDSet1 do begin
      if CDSetAC.FieldByName(sMGTITEM_NM).Value = '1' then begin
         if DBEdit1.Text = '' then begin
            MessageDlgTimer('상대처를 입력하십시오.');
            DBEdit1.SetFocus;
            Exit;
         end
         else
            CDSet1.FieldByName(sMGTITEM).Value :=
               CDSet1.FieldByName('VENDOR').Value;
      end;

      if CDSetAC.FieldByName(sMGTITEM_NM).Value = '2' then begin
         if DBLCBox08.KeyValue = '' then begin
            MessageDlgTimer('은행코드를 입력하십시오.');
            DBLCBox08.SetFocus;
            Exit;
         end
         else
            CDSet1.FieldByName(sMGTITEM).Value :=
               CDSet1.FieldByName('BNK_CD').Value;
      end;

      if CDSetAC.FieldByName(sMGTITEM_NM).Value = '3' then begin
         if CDSet1.FieldByName('ACCNO').AsString = '' then begin
            MessageDlgTimer('계좌번호를 입력하십시오.');
            DBCBox1.SetFocus;
            Exit;
         end
         else
            CDSet1.FieldByName(sMGTITEM).Value :=
               CDSet1.FieldByName('ACCNO').Value;
      end;

      if CDSetAC.FieldByName(sMGTITEM_NM).Value = '4' then begin
         if (DBCBoxMgtNo.Enabled) and (DBCBoxMgtNo.Text = '') then begin
            MessageDlgTimer('관리번호를 입력하십시오.');
            DBCBoxMgtNo.SetFocus;
            Exit;
         end
         else begin
            CDSet1.FieldByName(sMGTITEM).Value :=
               CDSet1.FieldByName('MGTNO').Value;
         end;
      end;

      if CDSetAC.FieldByName(sMGTITEM_NM).Value = '5' then
         CDSet1.FieldByName(sMGTITEM).Value :=
            CDSet1.FieldByName('EXC_RAT').Value;
      if CDSetAC.FieldByName(sMGTITEM_NM).Value = '7' then
         CDSet1.FieldByName(sMGTITEM).Value := CDSet1.FieldByName('SDTE').Value;
      if CDSetAC.FieldByName(sMGTITEM_NM).Value = '8' then
         CDSet1.FieldByName(sMGTITEM).Value := CDSet1.FieldByName('EDTE').Value;
   end;

   Result := True;
end;

// 엔터키

procedure TGC1101S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then begin
      if TEdit(Sender) = Edt_Dept then
         DBLCBoxCU.KeyValue := Edt_Dept.Text;
      if TDBEdit(Sender) = Edt_CostUnt then
         DBLCBoxCU0.KeyValue := Edt_CostUnt.Text;
      if TDBLookupComboBox(Sender) = DBLCBoxCU1 then
         Edt_CostUntCd.Text := '';
      if TDBMemo(Sender) = DBMemo1 then begin
         if not CDSet1.Eof then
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

// 금액변경시 합계를 보여준다.

procedure TGC1101S.GetSlipSum(Sender: TObject);
begin
   //전표값을 표현하는 로직. 총계에서 빼주고 다시 값을 세팅한다.
   if (CDSet1.State = dsEdit) or (CDSet1.State = dsInsert) then begin
      fD_SUM := fD_SUM + CDSet1.FieldByName('D_MONY').AsFloat - fD_MONY;
      fC_SUM := fC_SUM + CDSet1.FieldByName('C_MONY').AsFloat - fC_MONY;
   end;

   PnlD_MONY.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   PnlC_MONY.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

   fD_MONY := CDSet1.FieldByName('D_MONY').AsFloat;
   fC_MONY := CDSet1.FieldByName('C_MONY').AsFloat;

   if CDSet1.State = dsBrowse then begin
      CDSet1.DisableControls;
      fD_SUM := 0;
      fC_SUM := 0;
      CDSet1.First;
      while not CDSet1.EOF do begin
         if CDSet1.FieldByName('FLAG').AsString <> 'D' then begin
            fD_SUM := fD_SUM + CDSet1.FieldByName('D_MONY').AsFloat;
            fC_SUM := fC_SUM + CDSet1.FieldByName('C_MONY').AsFloat;
         end;
         CDSet1.Next;
      end;
      // 이부분을 안주면 행번호가 이상하게 채번됨....(0421)
      CDSet1.Last;
      CDSet1.EnableControls;

      PnlD_MONY.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
      PnlC_MONY.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);
   end;
end;

// 작성부서

procedure TGC1101S.DBLCBoxCUClick(Sender: TObject);
begin
   Edt_Dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC1101S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1101S := nil;
end;

//전표를 체크해서 하단의 입력창을 세팅하게 한다.

procedure TGC1101S.CheckSEQNO(const SlipSEQNO: string);
begin
   if SlipSEQNO = '000' then begin
      DetailEnabledChange(Self, Pnl_DataArea, True);
      DTP6.Enabled := True;
      DBLCBoxSLP_CD.Enabled := True;
      DBLCBox01.Enabled := True;
      DBLCBoxHOSPI.Enabled := True;
      Edt_CostUnt.Enabled := True;
      DBLCBoxCU0.Enabled := True;
      DTP6.Color := clWhite;
      DBLCBoxSLP_CD.Color := clWhite;
      DBLCBox01.Color := clWhite;
      DBLCBoxHOSPI.Color := clWhite;
      Edt_CostUnt.Color := clWhite;
      DBLCBoxCU0.Color := clWhite;
   end;
   {
     else begin
       DetailEnabledChange(GC1101S, Pnl_DataArea, False);
   //    Pnl_DataArea.Enabled  := False;
       DetailEnabledChange(Self, Pnl_DataArea, False);
     end;
   }
end;

// 전체삭제

procedure TGC1101S.BBt_AllDeleteClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc: Integer;
   wSLP_ACT_CD: string;
begin
   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
      Exit;

   // 전표처리코드
   wSLP_ACT_CD := CDSet3.FieldByName('SLP_ACT_CD').AsString;
   if wSLP_ACT_CD >= '7' then begin
      MessageDlg('회계처리된 전표는 삭제할 수 없습니다.', mtInformation, [mbOK],
         0);
      //Exit;
   end;

   // 세금계산서및 계산서에 증빙영수증 자료가 자동반영되어있는지 검사.
   if GCCmnDMS.isAttachDocRegOfGCTAXBLT(CDSet3.FieldByName('c_SheetNo').AsString,
      '1') then begin
      MessageDlgTimer('결의서에 첨부된 증빙영수증이 계산서 및 세금계산서에 반영되어있습니다.'
         + #13#13 +
         '결의서를 회계반려하시기 전에 해당 계산서및 세금계산서를 ' + #13#13 +
         '세금계산서및 계산서 관리화면에서 삭제후 작업하십시오. ');
      Exit;
   end;

   // 예산합의 자료가 포함된 결의서인지 검사.
   if BUDAgreCheck(Self.CDSet1) then begin
      Exit;
   end;

   if ((s_DEPT_CD <> gsAC) and (wSLP_ACT_CD < '7')) or
      ((s_DEPT_CD = gsAC) and (wSLP_ACT_CD < '7')) or
      ((s_USERID = gsAdmin) and (wSLP_ACT_CD < '8')) then begin
      if MessageDlg('선택된 전표를 삭제하시겠습니까?', mtInformation, [mbOk,
         mbCancel], 0) = mrOK then begin
         // 삭제 쿼리
         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);

         // 2020.07.27, 김민우(2020210)...지난 전표를 자꾸 삭제하고...심지어 기억도 못함....Start
         // 불안해하는 문팀장님을 위해 특별히? 삭제 전표 HISTORY 테이블 인서트 되도록 생성....
         try
            wQuery.SQL.Clear;
            wQuery.SQL.Text := 'INSERT INTO GCPSLPFT_HIS '
               + ' SELECT *, ''' + gUserID + ''', getdate() FROM GCPSLPFT '
               + '  where REGDTE  = ''' + CDSet3.FieldByName('REGDTE').AsString +
                  ''''
               + '    and SLP_CD  = ''' + CDSet3.FieldByName('SLP_CD').AsString +
                  ''''
               + '    and SEQNO   = ''' + CDSet3.FieldByName('SEQNO').AsString +
                  '''';
            wQuery.ExecSQL;
         except
            on E: Exception do begin
               wRc := rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('전표 삭제이력 생성에 실패했습니다.' + #13#10 +
                  E.Message);
               Exit;
            end;
         end;
         // 2020.07.27, 김민우(2020210)...지난 전표를 자꾸 삭제하고...심지어 기억도 못함....End...
         // 불안해하는 문팀장님을 위해 특별히? 삭제 전표 HISTORY 테이블 인서트 되도록 생성....

         try
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' delete GCPSLPFT '
               + '  where REGDTE  = ''' + CDSet3.FieldByName('REGDTE').AsString +
                  ''''
               + '    and SLP_CD  = ''' + CDSet3.FieldByName('SLP_CD').AsString +
                  ''''
               + '    and SEQNO   = ''' + CDSet3.FieldByName('SEQNO').AsString +
                  '''';
            wQuery.ExecSQL;
         except
            on E: Exception do begin
               wRc := rollback_work(wQuery);
               wQuery.Destroy;
               MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 +
                  E.Message);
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

         // 수입전표이면 결의액과 미확인액을 조회한다.
         if DBLCBox06.KeyValue = '1' then
            DisplayIncome;

         MessageDlg('전표삭제가 완료되었습니다.', mtInformation, [mbOK], 0);
      end;
   end;
end;

// 저장완료 메세지 시간 체크

procedure TGC1101S.Timer1Timer(Sender: TObject);
begin
   HideWait;
   Timer1.Enabled := False;
end;

// 계좌

procedure TGC1101S.DBCBox1Click(Sender: TObject);
begin
     CDSet1.FieldByName('ACCNO').Value := DBCBox1.Text;
     CheckBNK_CD(DBCBox1);
end;

// 작성부서

procedure TGC1101S.Edt_DeptChange(Sender: TObject);
begin
   DBLCBoxCU.KeyValue := Edt_Dept.Text;
end;

// 상대처

procedure TGC1101S.DBEdit1Change(Sender: TObject);
begin
   if (CDSet1.FieldByName('BIL_CD').AsString = '1') or
      (CDSet1.FieldByName('BIL_CD').AsString = '2') then
      if DBLCBoxVC.Enabled then
         DBLCBoxVC.KeyValue := DBEdit1.Text;
end;

// 미처리내역

procedure TGC1101S.BitBtnNotClick(Sender: TObject);
begin
   BitBtnNot.Tag := 1;
   try
      ShowWait(001);
      Application.ProcessMessages;

      // 아래 하단의 쿼리를 닫는다..
      if (CDSet1.ACtive) then
         CDSet1.Active := False;

      with CDSet3 do begin
         DisableControls;
         Active := False;
         Sql.Clear;

         if Trim(MEd_SNo.Text) = '' then
            MEd_SNo.Text := '000';

         if Trim(MEd_ENo.Text) = '' then
            MEd_ENo.Text := '999';

         Sql.Text :=
            'Select 	/*+ index_asc(b PK_GCPSLPFT) */                                   ' + #13
            + '     ISNULL(a.DEPT_CD,'''')     DEPT_CD,                                   ' +
               #13
            + '     a.SLP_ACT_CD	  SLP_ACT_CD,                                           ' +
               #13
            + '     a.FIS_DTE	      FIS_DTE,                                              ' +
               #13
            + '     a.REGDTE	      REGDTE,                                               ' +
               #13
            + '     a.SLP_CD	      SLP_CD,                                               ' +
               #13
            + '     c.BIL_NO	      BIL_NO,                                               ' +
               #13
            + '     a.SEQNO		      SEQNO,                                                ' +
               #13
            + '     ISNULL(b.FUNDS_KND_CD,'''')	FUNDS_KND_CD,                             ' +
               #13
            + '     ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE else b.TITLE+'' 외 ''+CONVERT(VARCHAR(5), a.COUNTS - 1)+'' 건'' END, b.COMMENTS) TITLE, ' +
               #13
            + '     a.D_SUM		      D_SUM,                                                ' +
               #13
            + '     a.C_SUM		      C_SUM,                                                ' +
               #13
            + '     c.VENDOR	      VENDOR,                                               ' +
               #13
            + '     a.EXENM         EXENM,                                                ' +
               #13
            + '     a.BUD_SEQNO     BUD_SEQNO,                                            ' +
               #13
            + '     a.GUBUN         GUBUN,                                                ' +
               #13
            + '     a.GUBUN1        GUBUN1,                                                ' +
               #13
            + '     b.FIS_DTE + ''-'' + b.SLP_CD + ''-'' + ISNULL(b.BIL_NO,b.SEQNO) AS REQ_NO            ' +
               #13
            + 'from ( select DEPT_CD,                                                     ' +
               #13
            + '              MAX(SLP_ACT_CD)	SLP_ACT_CD,                                 ' +
               #13
            + '              REGDTE,                                                      ' +
               #13
            + '              SLP_CD,                                                      ' +
               #13
            + '              SEQNO,                                                       ' +
               #13
            + '              MIN(FIS_DTE)	          FIS_DTE,                              ' +
               #13
//            + '              COUNT(DISTINCT TITLE)  COUNTS,                               ' +
            + '              COUNT(TITLE)  COUNTS,                               ' +
               #13
            + '              SUM(D_MONY)	          D_SUM,                                ' +
               #13
            + '              SUM(C_MONY)	          C_SUM,                                ' +
               #13
            + '              EXENM                  EXENM,                                ' +
               #13
            + '              BUD_SEQNO              BUD_SEQNO,                            ' +
               #13
            + '              GUBUN                  GUBUN,                                ' +
               #13
            + '              GUBUN1                 GUBUN1                                ' +
               #13
            + '         from GCPSLPFT                                                     ' +
               #13;

         if RBtnReg.Checked then
            SQL.Text := SQL.Text + '        where REGDTE BETWEEN ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR1.Date)) + ' AND ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR2.Date)) + '        '
         else
            SQL.Text := SQL.Text +
               '        where REGDTE BETWEEN ''0'' AND ''9'' ' + #13;

         SQL.Text := SQL.Text + '          and SLP_CD LIKE RTRIM(' +
            QuotedStr(DBLCBox06.KeyValue) + ') + ''%''                          '
            + '          and SEQNO BETWEEN ' + QuotedStr(MEd_SNo.Text) + ' AND '
               + QuotedStr(MEd_ENo.Text) + '                         ' + #13;

         if RBtnReg.Checked then
            SQL.Text := SQL.Text +
               '          and FIS_DTE BETWEEN ''0'' AND ''9'' ' + #13
         else
            SQL.Text := SQL.Text + '          and FIS_DTE BETWEEN ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR1.Date)) + ' AND ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR2.Date)) + '        ' +
               #13;

         SQL.Text := SQL.Text + '          and SLP_ACT_CD   < ''7'' '
            + '          and HOSPI LIKE RTRIM(' + QuotedStr(DBLCBox07.KeyValue) +
               ') + ''%''                            ' + #13
            + '          and ((COST_UNT IS NULL) OR (COST_UNT LIKE RTRIM(' +
               QuotedStr(Edt_CostUntCd.TExt) + ') + ''%''))   ' + #13
            + '          and ((DEPT_CD IS NULL)  OR (DEPT_CD LIKE RTRIM(' +
               QuotedStr(Edt_Dept.TExt) + ') + ''%''))     ' + #13
            + '        group by DEPT_CD,REGDTE,SLP_CD,SEQNO,EXENM,BUD_SEQNO,GUBUN,GUBUN1  ' +
               #13
            + '   ) a, GCPSLPFT b, GCSLIPFT c                                             ' +
               #13
            + 'where a.REGDTE	 = b.REGDTE                                                 ' +
               #13
            + '  and a.SLP_CD	 = b.SLP_CD                                                 ' +
               #13
            + '  and a.SEQNO	 = b.SEQNO                                                  ' +
               #13
            + '  and b.ROWNO	 = ( select MIN(ROWNO) from GCPSLPFT                        ' +
               #13
            + '                     where FIS_DTE = b.FIS_DTE                             ' +
               #13
            + '                          and SLP_CD  = b.SLP_CD                           ' +
               #13
            + '                          and SEQNO   = b.SEQNO                            ' +
               #13
            + '                          and REGDTE  = b.REGDTE )                         ' +
               #13
            + '  and a.FIS_DTE = b.FIS_DTE                                                ' +
               #13
            + '  and b.REGDTE	*= c.REGDTE                                                 ' +
               #13
            + '  and b.SLP_CD	*= c.SLP_CD                                                 ' +
               #13
            + '  and b.SEQNO	*= c.SEQNO                                                  ' +
               #13
            + '  and b.ROWNO	*= c.ROWNO                                                  ' +
               #13
            + '  and   (a.FIS_DTE + a.SLP_CD  + a.SEQNO  + a.REGDTE) not in               ' +
               #13
            + '(select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE                      ' +
               #13
            + '   from GCPSLPFT aa, GCCACCTT bb                                           ' +
               #13;

         if RBtnReg.Checked then
            SQL.Text := SQL.Text +
               '          where aa.FIS_DTE BETWEEN ''0'' AND ''9'' ' + #13
         else
            SQL.Text := SQL.Text + '          where aa.FIS_DTE BETWEEN ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR1.Date)) + ' AND ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR2.Date)) + '        ' +
               #13;

         if RBtnReg.Checked then
            SQL.Text := SQL.Text + '    and aa.REGDTE  BETWEEN ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR1.Date)) + ' AND ' +
               QuotedStr(FormatDateTime('YYYYMMDD', DTPR2.Date)) + '        ' + #13
         else
            SQL.Text := SQL.Text + '    and aa.REGDTE  BETWEEN ''0'' AND ''9'' '
               + #13;

         SQL.Text := SQL.Text + '    and aa.SEQNO   BETWEEN ' +
            QuotedStr(MEd_SNo.Text) + '   AND ' + QuotedStr(MEd_ENo.Text) +
            '                       ' + #13
            //+ '    and ( aa.SLP_CD = ''2'' OR aa.GUBUN = ''2'')                      '
// 전도금 계정의 미처리건 조회시 예산합의 되지 않았을경우 조회되지 않도록...
         + '    and (( aa.SLP_CD = ''2'' OR aa.GUBUN = ''2'')                      ' +
            #13
            + '    OR ( aa.SLP_CD IN (''1'',''2'',''3'') AND aa.ACCT_CD = ''11291'') )                     ' +
               #13
            + '    and aa.SLP_ACT_CD  < ''3''                                             ' +
               #13
            + '    and aa.EXENM       = ''GC2''                                           ' +
               #13
            + '    and aa.ACCT_CD     = bb.ACCT_CD                                        ' +
               #13
            + '    and bb.BUD_AGRE_YN = ''Y'' )                                           ' +
               #13
            + '  order by a.FIS_DTE, a.SLP_CD, c.BIL_NO                                   ' +
               #13;

         SQLWriter(CDSet3);

         Active := True;
         CDSet3.Last;
         EnableControls;
      end;

      // 수입전표인 경우 미확인액을 조회한다.
      if DBLCBox06.KeyValue = '1' then
         DisplayIncome;

      bbtn_BillManager.Enabled := (Self.CDSet3.RecordCount > 0);

      // 2020.05.06 세미샘 요청.....입금계좌 관련 기능 신설..
      btn_ACCOUNT.Enabled := (Self.CDSet3.RecordCount > 0);      

{
     IF (CDSet3.FieldByName('SLP_ACT_CD').Value <> '7') AND
        (CDSet3.FieldByName('SLP_ACT_CD').Value <> '8') THEN
     BEGIN
        GCCmnDMS.CDSet08.Filtered := False;
        GCCmnDMS.CDSet08.Filter := 'CCD = ''A'' OR CCD = ''B'' ';
        GCCmnDMS.CDSet08.Filtered := True;
        GCCmnDMS.CDSet08.EnableControls;
     END;
}

//
     IF (CDSet3.FieldByName('SLP_ACT_CD').Value <> '7') AND
        (CDSet3.FieldByName('SLP_ACT_CD').Value <> '8') THEN
     BEGIN
         with GCCmnDMS.CDSet08 do begin
              Close;
              Sql.Clear;
              Sql.Text :=
                 'SELECT CODEGUBN, CCD	, CODNAME, ETC                    ' +
                 '  FROM CCCODEST                                        ' +
                 'WHERE CODEGUBN = ''107''                               ' +
                 '  AND CCD IN (''A'',''B'')                             ' +    //2020.04.13 세미샘 요청 신한/기업만 보이게
                 'ORDER BY CODNAME DESC                                  ';
              Open;
              First;
              EnableControls;
         end;
     END;
//

   finally
      HideWait;
   end;
end;

// 신청부서(입력)

procedure TGC1101S.Edt_CostUntChange(Sender: TObject);
begin
   if not CDSet1.Active then
      exit;
   if Edt_CostUnt.Text <> '' then begin
      sCOST_UNT := Edt_CostUnt.Text;
      DBLCBoxCU0.KeyValue := Edt_CostUnt.Text;
   end;
end;

// 신청부서(조회)

procedure TGC1101S.Edt_CostUntCDChange(Sender: TObject);
begin
   DBLCBoxCU1.KeyValue := Edt_CostUntCD.Text;
end;

procedure TGC1101S.DBLCBoxCU1Click(Sender: TObject);
begin
   Edt_CostUntCD.Text := DBLCBoxCU1.KeyValue;
end;

// 부서, 거래처, 기타를 표시한다.

procedure TGC1101S.DBCBox1Change(Sender: TObject);
begin
   if Length(DBCBox1.Text) >= 13 then
      DBCBox1Click(Sender);
end;

// 대상계정 1999.10.30

procedure TGC1101S.DBE_FundsCdChange(Sender: TObject);
begin
   DBLC_FundsCd.KeyValue := DBE_FundsCd.Text;
end;

procedure TGC1101S.DBLC_FundsCdClick(Sender: TObject);
begin
   DBE_FundsCd.Text := DBLC_FundsCd.KeyValue;
end;

procedure TGC1101S.CDSet1AfterScroll(DataSet: TDataSet);
begin
   ManagementItemSeting(DataSet.FieldByName('BIL_CD').AsString);
end;

procedure TGC1101S.DTPR1Change(Sender: TObject);
begin
   DTPR2.Date := DTPR1.Date;
end;

procedure TGC1101S.BitBtn1Click(Sender: TObject);
begin
   GC9003S := TGC9003S.Create(Application);
   GC9003S.Visible := False;
   GC9003S.RGrp1.Enabled := False;
   GC9003S.Bbt_Sel.Enabled := True;

   GC9003S.ShowModal;
   // 인수를 받는다.
   Edt_Dept.Text := GC9003S.sDeptCd;
   GC9003S.Free;
end;

procedure TGC1101S.FormCreate(Sender: TObject);
begin

   // 공통코드오픈
   with GCCmnDMS do begin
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

   CDSetVendor_P.Close;
   CDSetVendor_P.Open;

   // 부서코드테이블 조회
   CDSetCU.Clone(GCCmnDMS.CDSetCU);
   // 거래처코드테이블 조회
   CDSetVC.Clone(GCCmnDMS.CDSetVC);

   // 2008-10-08 품명 조회
   InitTitle;
end;

procedure TGC1101S.CDSet1AfterEdit(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('FLAG').AsString = ' ' then
      CDSet1.FieldByName('FLAG').AsString := 'U';
end;

//////////////// 2008-10-08 (*)
{
procedure TGC1101S.DBGrid1EditButtonClick(Sender: TObject);
begin
   try
      if not (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Edit;

      if SameText(CDSet1.FieldByName('ACCT_CD').AsString, EmptyStr) then
      begin
         bACCTCD := CDSet1.FieldByName('ACCT_CD').AsString; ///// 2007-08-06 (+)
         CDSet1.FieldByName('ACCT_CD').AsString :=
            CDSetAC.FieldByName('ACCT_CD').AsString;
      end;

      dbg_help.Visible := not dbg_help.Visible;

      if dbg_help.Visible then
         dbg_help.SetFocus;
   except
      on e: exception do begin
         MessageDlgTimer('Edit Button Click Event' + #13 + e.Message);
      end;
   end;
end;
}
procedure TGC1101S.DBGrid1EditButtonClick(Sender: TObject);
begin
   try
      if not (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Edit;

      if (Sender as TDBGrid).SelectedField = CDSet1ACCT_CD then
      begin
          if SameText(CDSet1.FieldByName('ACCT_CD').AsString, EmptyStr) then
          begin
             bACCTCD := CDSet1.FieldByName('ACCT_CD').AsString; ///// 2007-08-06 (+)
             CDSet1.FieldByName('ACCT_CD').AsString :=
                CDSetAC.FieldByName('ACCT_CD').AsString;
          end;

          dbg_help.Visible := not dbg_help.Visible;

          if dbg_help.Visible then
             dbg_help.SetFocus;
      end
      else if (Sender as TDBGrid).SelectedField = CDSet1TITLE then
      begin
         if (not dbg_Title.Visible) and
            (Trim(CDSet1.FieldByName('ACCT_CD').AsString) = '') then
         begin
            MessageDlgTimer('계정을 먼저 입력하세요');
            exit;
         end;

         dbg_Title.Visible := not dbg_Title.Visible;

         if dbg_Title.Visible then
         begin
            CDSet_Title.Filter   := 'ETC = ''' + Trim(CDSet1.FieldByName('ACCT_CD').AsString) + '''';
            if not CDSet_Title.Filtered then CDSet_Title.Filtered := True;
            if dbg_Title.CanFocus then
               dbg_Title.SetFocus;

         end;
      end
      else if (Sender as TDBGrid).SelectedField = CDSet1P_VENDOR_CD then
      begin
          if SameText(CDSet1.FieldByName('P_VENDOR_CD').AsString, EmptyStr) then
          begin
             bACCTCD := CDSet1.FieldByName('P_VENDOR_CD').AsString; ///// 2007-08-06 (+)
             CDSet1.FieldByName('P_VENDOR_CD').AsString :=
                CDSetVendor_P.FieldByName('VENDOR_CD').AsString;
          end;

          dbg_Vendor.Visible := not dbg_Vendor.Visible;

          if dbg_Vendor.Visible then
             dbg_Vendor.SetFocus;
      end;
   except
      on e: exception do begin
         MessageDlgTimer('Edit Button Click Event' + #13 + e.Message);
      end;
   end;
end;


////////////////////////////

procedure TGC1101S.dbg_helpDblClick(Sender: TObject);
begin
   if not SameText(Trim(CDSet1.FieldByName('ACCT_CD').AsString),
      Trim(CDSetAC.FieldByName('ACCT_CD').AsString)) then begin
      if not (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Edit;

      bACCTCD := CDSet1.FieldByName('ACCT_CD').AsString; ///// 2007-08-06 (+)

      CDSet1.FieldByName('ACCT_CD').AsString :=
         CDSetAC.FieldByName('ACCT_CD').AsString;
   end;

   dbg_help.Visible := false;

   DBGrid1.SelectedIndex := 4;

   DBGrid1.SetFocus;
end;

procedure TGC1101S.dbg_helpKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case key of
      vk_Return: (Sender as TDBGrid).OnDblClick(Sender);
      vk_Escape: (Sender as TDBGrid).Visible := false;
   end;
end;

procedure TGC1101S.dbg_helpTitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC1101S.dbg_helpExit(Sender: TObject);
begin
   self.dbg_Title.Visible := False;
end;

procedure TGC1101S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTPR1, DTPR2);
end;

procedure TGC1101S.bbtn_BillManagerClick(Sender: TObject);
var
   lsKeyWord: string;
begin
   if not Assigned(GC8100S2) then
      GC8100S2 := TGC8100S2.Create(Self);

   GC8100S2.FHOSPI := VarToStr(DBLCBoxHOSPI.KeyValue);

   GC8100S2.FREQ_NO := Trim(CDSet3.FieldByName('REQ_NO').AsString);

   GC8100S2.FREG_NO := Trim(CDSet3.FieldByName('REGDTE').AsString) + '-'
      + Trim(CDSet3.FieldByName('SLP_CD').AsString) + '-'
      + Trim(CDSet3.FieldByName('SEQNO').AsString);

   GC8100S2.FSLP_ACT_CD := Self.CDSet3.FieldByName('SLP_ACT_CD').AsString;

   GC8100S2.ShowModal;

   lsKeyWord := CDSet3.FieldByName('REGDTE').AsString + '-'
      + CDSet3.FieldByName('SLP_CD').AsString + '-'
      + CDSet3.FieldByName('SEQNO').AsString;

   cbx_AttachDocs.Checked :=
      GCCmnDMS.isAttachDocExists(VarToStr(DBLCBoxHOSPI.KeyValue), lsKeyWord);

end;

procedure TGC1101S.bbtn_TempSaveClick(Sender: TObject);
begin
   try
      if CDSet1.Active and (CDSet1.RecordCount > 0) then begin
         GCCmnDMS.TemporarySave(CDSet1);
      end
      else begin
         if not CDSet1.Active then
            BitBtnReg.Click;

         TemporaryLoad(CDSet1);

         GetSlipSum(TObject(CDSet1));
      end;
   except
   end;
end;

procedure TGC1101S.DBLCBox07Click(Sender: TObject);
begin
//   showmessage(ExtractFileName(application.ExeName) + ',' +
//      Application.MainForm.Name + ',' + TWincontrol(Sender).Parent.Name);
end;

//////////// 2007-07-05 (+)
function  TGC1101S.IsModifyACCT_CD(sREGDTE, sSLP_CD, sSEQNO: String; sROWNO: Integer; sACCT_CD: String;
                                   var BeforeACCT_CD: String): Boolean;
begin
     Result := False;

     with ADOQuery1 do begin
          Close;

          SQL.Clear;
          SQL.Add('Select * from GCPSLPFT  ');
          SQL.Add('where REGDTE = :sREGDTE ');
          SQL.Add('  and SLP_CD = :sSLP_CD ');
          SQL.Add('  and SEQNO  = :sSEQNO  ');
          SQL.Add('  and ROWNO  = :sROWNO  ');

          Parameters.ParamByName('sREGDTE').Value := sREGDTE;
          Parameters.ParamByName('sSLP_CD').Value := sSLP_CD;
          Parameters.ParamByName('sSEQNO').Value :=  sSEQNO;
          Parameters.ParamByName('sROWNO').Value :=  sROWNO;

          Open;

          if RecordCount < 1 then
             exit;

          BeforeACCT_CD := Trim(FieldByName('ACCT_CD').AsString);

          if Trim(sACCT_CD) <> Trim(BeforeACCT_CD) then
             Result := True;

     end;
end;

procedure TGC1101S.SetBeforeMGTITEM(sACCT_CD: String);
var
   sMGTITEM1, sMGTITEM2, sMGTITEM3: String;
begin
     with ADOQuery1 do begin
          Close;

          SQL.Clear;
          SQL.Add('Select * from GCCACCTT  ');
          SQL.Add('WHERE IN_ACCT_YN = ''Y'' ');
          SQL.Add('     and ACCT_CD = :sACCT_CD ');

          Parameters.ParamByName('sACCT_CD').Value := sACCT_CD;

          Open;

          if RecordCount < 1 then
             exit;

          sMGTITEM1 := Trim(FieldByName('MGTITEM1_NM').AsString);
          sMGTITEM2 := Trim(FieldByName('MGTITEM2_NM').AsString);
          sMGTITEM3 := Trim(FieldByName('MGTITEM3_NM').AsString);

          if Trim(sMGTITEM1) <> '' then
             Clear_MGTITEM(sMGTITEM1, 'MGTITEM1');

          if Trim(sMGTITEM1) <> '' then
             Clear_MGTITEM(sMGTITEM2, 'MGTITEM2');

          if Trim(sMGTITEM1) <> '' then
             Clear_MGTITEM(sMGTITEM3, 'MGTITEM3');
     end;
end;

procedure TGC1101S.Clear_MGTITEM(sMGTITEM, sMGTITEM_NM: String);
begin
   with CDSet1 do begin
      if Trim(sMGTITEM) = '1' then
         CDSet1.FieldByName(sMGTITEM_NM).Value := NULL;

      if Trim(sMGTITEM) = '2' then
      begin
         CDSet1.FieldByName(sMGTITEM_NM).Value := NULL;
         CDSet1.FieldByName('BNK_CD').Value := NULL;
      end;

      if Trim(sMGTITEM) = '3' then
      begin
         CDSet1.FieldByName(sMGTITEM_NM).Value := NULL;
         CDSet1.FieldByName('ACCNO').Value := NULL;
      end;

      if Trim(sMGTITEM) = '4' then
      begin
         CDSet1.FieldByName(sMGTITEM_NM).Value := NULL;
         CDSet1.FieldByName('MGTNO').Value := NULL;
      end;

      if Trim(sMGTITEM) = '5' then
         CDSet1.FieldByName(sMGTITEM_NM).Value := NULL;

      if Trim(sMGTITEM) = '7' then
         CDSet1.FieldByName(sMGTITEM_NM).Value := NULL;

      if Trim(sMGTITEM) = '8' then
         CDSet1.FieldByName(sMGTITEM).Value := NULL;
   end;
end;

//// 2007-07-25(+)
procedure TGC1101S.InitBank_CD(IsInCome: Boolean);     //// 2007-07-25(+)
begin
  IsInCome := False;
     with DBLCBox08.ListSource.DataSet do begin
          if IsInCome then
             Filter := ' CCD = ''B'' or CCD = ''A'' or CCD = ''E'' '
          else
              Filter := '';
          Filtered := IsInCome;
     end;
end;

/////////////////////////////////
procedure TGC1101S.ChangeACCT_CD(bACCT_CD, aACCT_CD: String);      ////// 2007-08-06 (+)
  function RtnFieldValue(sFieldName, ACCT_CD: String): Boolean;
  begin
       Result := False;
       if Trim(sFieldName) = '' then
          exit;

       with ADOQuery1 do begin
            Close;
            SQL.Clear;
            SQL.Add('Select ' + sFieldName + ' from GCCACCTT  ');
            SQL.Add('where IN_ACCT_YN = ''Y''');
            SQL.Add('  and ACCT_CD = :ACCT_CD ');
            Parameters.ParamByName('ACCT_CD').Value := ACCT_CD;
            Open;

            if RecordCount < 1 then
               exit;
               
            Result := AnsiCompareText(Trim(FieldByName(sFieldName).AsString), 'Y') = 0;
       end;
  end;
begin
   if (Trim(bACCT_CD) = '') or
      (Trim(aACCT_CD) = '') or
      (AnsiCompareText(bACCT_CD, aACCT_CD) = 0) then exit;

   // 전도금.기타의선급비용.가지급금,기타미지급비용(대상계정입력)
//   if  ((bACCT_CD = '11291') or  (bACCT_CD = '11219') or (bACCT_CD = '11292') or (bACCT_CD = '21690')) and
//       (not(aACCT_CD = '11291') or (aACCT_CD = '11219') or (aACCT_CD = '11292') or (aACCT_CD = '21690')) then
//   begin
//      Memo1.Lines.Add('Change FUNDS_CD');
//      CDSet1.FieldByName('FUNDS_CD').Value := NULL;
//      CDSet1.FieldByName('LuFUNDS_CD').Value := NULL;
//   end;

      // 전도금.기타의선급비용.가지급금,기타미지급비용(대상계정입력)
   if not((aACCT_CD = '11291') or (aACCT_CD = '11219') or
          (aACCT_CD = '11292') or (aACCT_CD = '21690')) then
      CDSet1.FieldByName('FUNDS_CD').Value := NULL;

   // 거래처
   if RtnFieldValue('VENDOR_YN', bACCT_CD) and (not RtnFieldValue('VENDOR_YN', aACCT_CD)) then
   begin
      CDSet1.FieldByName('VENDOR').Value := NULL;
   end;

   if (DBLCBoxSLP_CD.KeyValue = '1') then
      if ((bACCT_CD = '11221') or ( bACCT_CD = '61130')) and
         (not ((aACCT_CD = '11221') or (aACCT_CD = '61130'))) then
      begin
         CDSet1.FieldByName('BNK_CD').Value := NULL;
         CDSet1.FieldByName('ACCNO').Value := NULL;
         CDSet1.FieldByName('MGTNO').Value := NULL;
         exit;
      end;

   //(* 은행유무체크 (은행등록사항이거나, 수입전표이고 (이자수익이거나 선급법인세일경우) *)
   if (RtnFieldValue('BNK_YN', bACCT_CD) and (not RtnFieldValue('BNK_YN', aACCT_CD))) then
   begin
      CDSet1.FieldByName('BNK_CD').Value := NULL;
   end;

   (* 계좌유무체크 (계좌번호등록사항이거나, 수입전표이고 (이자수익이거나 선급법인세일경우) *)
   if (RtnFieldValue('ACCNO_YN', bACCT_CD) and (not RtnFieldValue('ACCNO_YN', aACCT_CD))) then
   begin
      CDSet1.FieldByName('ACCNO').Value := NULL;
   end;


   (* 관리번호입력유무 체크 *)
   if ((RtnFieldValue('MGTNO_YN', bACCT_CD) and
         not ((DBLCBoxSLP_CD.KeyValue = '1') and ((bACCT_CD = '21910') or (bACCT_CD = '22110')))) and
       not(RtnFieldValue('MGTNO_YN', aACCT_CD) and
           not ((DBLCBoxSLP_CD.KeyValue = '1') and ((aACCT_CD = '21910') or (aACCT_CD = '22110'))))) then
   begin
      CDSet1.FieldByName('MGTNO').Value := NULL;
   end;

   //
   //
   //
   SetBeforeMGTITEM(bACCT_CD);
end;


procedure TGC1101S.DS1StateChange(Sender: TObject);
begin
     bACCTCD := CDSet1.FieldByName('ACCT_CD').AsString;       //// 2007-08-06 (+)
end;

//////2008-10-08 (+)
procedure TGC1101S.InitTitle;
begin
   with CDSet_Title do
   begin
      Close;
      SQL.Clear;
      SQL.Text := 'SELECT CODNAME, ETC      '
                + '  FROM CCCODEST          '
                + ' WHERE CODEGUBN = ''915'''
                + 'ORDER BY CCD             ';
      Open;
   end;
end;

procedure TGC1101S.SetQry_GCPSLPFT(aQry: TAdoQuery; REGDTE, SLP_CD, SEQNO, FIS_DTE, DEPT_CD: String);
begin
   with aQry do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT FIS_DTE,                                            ');
      Sql.Add('        ISNULL(SLP_CD, '' '')        SLP_CD,                ');
      Sql.Add('        SEQNO,	                      ROWNO,                 ');
      Sql.Add('        HOSPI,                       VALID,                 ');
      Sql.Add('        DET_REQ_NO,	                BUD_AGRE_NO,           ');
      Sql.Add('        ACCT_CD,                                            ');
      Sql.Add('        ISNULL(DEPT_CD, '' '')       DEPT_CD,               ');
      Sql.Add('        ISNULL(COST_UNT, '' '')      COST_UNT,              ');
      Sql.Add('        OCC_DTE,                                            ');
      Sql.Add('        REGDTE,	                    REG_USR,               ');
      Sql.Add('        UPDT_DTE,	                  UPDTPS,                ');
      Sql.Add('        ISNULL(FUNDS_KND_CD, '' '')  FUNDS_KND_CD,          ');
      Sql.Add('        ISNULL(D_MONY, 0)            D_MONY,                ');
      Sql.Add('        ISNULL(C_MONY, 0)            C_MONY,                ');
      Sql.Add('        ISNULL(FUNDS_CD, '' '')      FUNDS_CD,              ');
      Sql.Add('        RPLC_SLPNO,                                         ');
      Sql.Add('        SLP_ACT_CD,                                         ');
      Sql.Add('        TITLE,                                              ');
      Sql.Add('        ISNULL(VENDOR, '' '')        VENDOR,                ');
      Sql.Add('        ISNULL(BNK_CD, '' '')        BNK_CD,                ');
      Sql.Add('        ACCNO,                                              ');
      Sql.Add('        MGTNO,                                              ');
      Sql.Add('        BIL_CD,                                             ');
      Sql.Add('        BIL_NO,                                             ');
      Sql.Add('        CUR_CD,                                             ');
      Sql.Add('        EXC_RAT,                                            ');
      Sql.Add('        SDTE,                                               ');
      Sql.Add('        EDTE,                                               ');
      Sql.Add('        COMMENTS,                                           ');
      Sql.Add('        SVG_TRS_CD,                                         ');
      Sql.Add('        MGTITEM1,                                           ');
      Sql.Add('        MGTITEM2,                                           ');
      Sql.Add('        MGTITEM3,                                           ');
      Sql.Add('        CHECK_NO,                                           ');
      Sql.Add('        '' '' 	FLAG ,                                       ');
      Sql.Add('        P_VENDOR_CD                                         ');
      Sql.Add('   FROM GCPSLPFT                                            ');
      Sql.Add('  WHERE REGDTE = RTRIM(''' + REGDTE + ''')                  ');
      Sql.Add('    AND SLP_CD = RTRIM(''' + SLP_CD + ''')                  ');
      Sql.Add('    AND SEQNO  = RTRIM(''' + SEQNO  + ''')                  ');
      Sql.Add('    AND FIS_DTE LIKE RTRIM(''' + FIS_DTE + ''') + ''%''     ');
      Sql.Add('    AND DEPT_CD LIKE RTRIM(''' + DEPT_CD + ''') + ''%''     ');
      Sql.Add(' ORDER BY FIS_DTE, SLP_CD, SEQNO, ROWNO, HOSPI              ');

      Open;

   end;
end;

function  TGC1101S.Copy_Bill(aQry: TAdoQuery; cDte: String): String;
var
   i, rv       : Integer;
   Rows        : Integer;

   US          : Variant;
   FIS_DTE     : Variant;
   SLP_CD      : Variant;
   SEQNO       : Variant;
   ROWNO       : Variant;
   HOSPI       : Variant;
   VALID       : Variant;
   OCC_DTE     : Variant;
   REGDTE      : Variant;
   REG_USR     : Variant;
   UPDT_DTE    : Variant;
   UPDTPS      : Variant;
   DEPT_CD     : Variant;
   COST_UNT    : Variant;
   ACCT_CD     : Variant;
   D_MONY      : Variant;
   C_MONY      : Variant;
   FUNDS_CD    : Variant;
   TITLE       : Variant;
   VENDOR      : Variant;
   BNK_CD      : Variant;
   ACCNO       : Variant;
   MGTNO       : Variant;
   BIL_CD      : Variant;
   BIL_NO      : Variant;
   CUR_CD      : Variant;
   EXC_RAT     : Variant;
   SDTE        : Variant;
   EDTE        : Variant;
   COMMENTS    : Variant;
   MGTITEM1    : Variant;
   MGTITEM2    : Variant;
   MGTITEM3    : Variant;
   CHECK_NO    : Variant;
   EXENM       : Variant;
   o_SEQNO     : Variant;
   SVG_TRS_CD  : Variant;
   BUD_SEQNO   : Variant;
   GUBUN       : Variant;
   GUBUN1      : Variant;
   wState      : string;
   BUD_AGRE_NO : Variant;
   DET_REQ_NO  : Variant;
   RPLC_SLPNO  : Variant;
   SLP_ACT_CD  : Variant;
   FUNDS_KND_CD: Variant;
   P_VENDOR_CD : Variant;
   ldMoney: double;
begin
   if (not CDSet1.Active) then
      exit;

   if aQry.RecordCount < 1 then
      exit;

   try
      // 총 처리건수
      Rows         := aQry.RecordCount;
      //메모리를 할당한다.
      US           := VarArrayCreate([0, Rows - 1], VarOleStr);
      FIS_DTE      := VarArrayCreate([0, Rows - 1], VarOleStr);
      SLP_CD       := VarArrayCreate([0, Rows - 1], VarOleStr);
      SEQNO        := VarArrayCreate([0, Rows - 1], VarOleStr);
      ROWNO        := VarArrayCreate([0, Rows - 1], VarOleStr);
      HOSPI        := VarArrayCreate([0, Rows - 1], VarOleStr);
      VALID        := VarArrayCreate([0, Rows - 1], VarOleStr);
      OCC_DTE      := VarArrayCreate([0, Rows - 1], VarOleStr);
      REGDTE       := VarArrayCreate([0, Rows - 1], VarOleStr);
      REG_USR      := VarArrayCreate([0, Rows - 1], VarOleStr);
      UPDT_DTE     := VarArrayCreate([0, Rows - 1], VarOleStr);
      UPDTPS       := VarArrayCreate([0, Rows - 1], VarOleStr);
      DEPT_CD      := VarArrayCreate([0, Rows - 1], VarOleStr);
      COST_UNT     := VarArrayCreate([0, Rows - 1], VarOleStr);
      FUNDS_KND_CD := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCT_CD      := VarArrayCreate([0, Rows - 1], VarOleStr);
      D_MONY       := VarArrayCreate([0, Rows - 1], VarOleStr);
      C_MONY       := VarArrayCreate([0, Rows - 1], VarOleStr);
      FUNDS_CD     := VarArrayCreate([0, Rows - 1], VarOleStr);
      BUD_AGRE_NO  := VarArrayCreate([0, Rows - 1], VarOleStr);
      DET_REQ_NO   := VarArrayCreate([0, Rows - 1], VarOleStr);
      RPLC_SLPNO   := VarArrayCreate([0, Rows - 1], VarOleStr);
      SLP_ACT_CD   := VarArrayCreate([0, Rows - 1], VarOleStr);
      TITLE        := VarArrayCreate([0, Rows - 1], VarOleStr);
      VENDOR       := VarArrayCreate([0, Rows - 1], VarOleStr);
      BNK_CD       := VarArrayCreate([0, Rows - 1], VarOleStr);
      ACCNO        := VarArrayCreate([0, Rows - 1], VarOleStr);
      MGTNO        := VarArrayCreate([0, Rows - 1], VarOleStr);
      BIL_CD       := VarArrayCreate([0, Rows - 1], VarOleStr);
      BIL_NO       := VarArrayCreate([0, Rows - 1], VarOleStr);
      CUR_CD       := VarArrayCreate([0, Rows - 1], VarOleStr);
      EXC_RAT      := VarArrayCreate([0, Rows - 1], VarOleStr);
      SDTE         := VarArrayCreate([0, Rows - 1], VarOleStr);
      EDTE         := VarArrayCreate([0, Rows - 1], VarOleStr);
      COMMENTS     := VarArrayCreate([0, Rows - 1], VarOleStr);
      SVG_TRS_CD   := VarArrayCreate([0, Rows - 1], VarOleStr);
      MGTITEM1     := VarArrayCreate([0, Rows - 1], VarOleStr);
      MGTITEM2     := VarArrayCreate([0, Rows - 1], VarOleStr);
      MGTITEM3     := VarArrayCreate([0, Rows - 1], VarOleStr);
      CHECK_NO     := VarArrayCreate([0, Rows - 1], VarOleStr);
      EXENM        := VarArrayCreate([0, Rows - 1], VarOleStr);
      BUD_SEQNO    := VarArrayCreate([0, Rows - 1], VarOleStr);
      GUBUN        := VarArrayCreate([0, Rows - 1], VarOleStr);
      GUBUN1       := VarArrayCreate([0, Rows - 1], VarOleStr);
      o_SEQNO      := VarArrayCreate([0, 0], VarOleStr);

      // CDSet Copy
      aQry.First;

      i := 0;
      for i:=0 to aQry.RecordCount-1 do
      begin
         EXENM[i]        := 'GC1';
         US[i]           := 'I';
         FIS_DTE[i]      := cDte;
         SLP_CD[i]       := aQry.FieldByName('SLP_CD').AsString;
         SEQNO[i]        := '';//aQry.FieldByName('SEQNO').AsString;
         ROWNO[i]        := aQry.FieldByName('ROWNO').AsString;
         HOSPI[i]        := aQry.FieldByName('HOSPI').AsString;
         VALID[i]        := aQry.FieldByName('VALID').AsString;
         OCC_DTE[i]      := cDte;
         REGDTE[i]       := cDte;
         REG_USR[i]      := s_UserID;
         UPDT_DTE[i]     := '';
         UPDTPS[i]       := '';
         DEPT_CD[i]      := aQry.FieldByName('DEPT_CD').AsString;
         COST_UNT[i]     := aQry.FieldByName('COST_UNT').AsString;
         FUNDS_KND_CD[i] := aQry.FieldByName('FUNDS_KND_CD').AsString;
         ACCT_CD[i]      := aQry.FieldByName('ACCT_CD').AsString;
         D_MONY[i]       := aQry.FieldByName('D_MONY').AsString;
         C_MONY[i]       := aQry.FieldByName('C_MONY').AsString;
         FUNDS_CD[i]     := aQry.FieldByName('FUNDS_CD').AsString;
         BUD_AGRE_NO[i]  := '';
         DET_REQ_NO[i]   := '';//aQry.FieldByName('DET_REQ_NO').AsString;
         RPLC_SLPNO[i]   := '';//aQry.FieldByName('RPLC_SLPNO').AsString;

//         SLP_ACT_CD[i]   := aQry.FieldByName('SLP_ACT_CD').AsString;
         if ((s_DEPT_CD = gsAC) or (gUserID = gsAdmin)) then
            SLP_ACT_CD[i] := '7'
         else
            SLP_ACT_CD[i] := '1';

         TITLE[i]        := aQry.FieldByName('TITLE').AsString;
         VENDOR[i]       := aQry.FieldByName('VENDOR').AsString;
         BNK_CD[i]       := aQry.FieldByName('BNK_CD').AsString;
         ACCNO[i]        := aQry.FieldByName('ACCNO').AsString;
         MGTNO[i]        := aQry.FieldByName('MGTNO').AsString;
         BIL_CD[i]       := aQry.FieldByName('BIL_CD').AsString;
         BIL_NO[i]       := aQry.FieldByName('BIL_NO').AsString;
         CUR_CD[i]       := aQry.FieldByName('CUR_CD').AsString;


         if Trim(aQry.FieldByName('EXC_RAT').AsString) = '' then
            EXC_RAT[i]   := 0
         else
            EXC_RAT[i]   := aQry.FieldByName('EXC_RAT').AsString;

         SDTE[i]         := aQry.FieldByName('SDTE').AsString;
         EDTE[i]         := aQry.FieldByName('EDTE').AsString;
         COMMENTS[i]     := aQry.FieldByName('COMMENTS').AsString;
         SVG_TRS_CD[i]   := aQry.FieldByName('SVG_TRS_CD').AsString;
         MGTITEM1[i]     := aQry.FieldByName('MGTITEM1').AsString;
         MGTITEM2[i]     := aQry.FieldByName('MGTITEM2').AsString;
         MGTITEM3[i]     := aQry.FieldByName('MGTITEM3').AsString;
         CHECK_NO[i]     := aQry.FieldByName('CHECK_NO').AsString;
         P_VENDOR_CD[i]  := aQry.FieldByName('P_VENDOR_CD').AsString;

         aQry.Next;
      end;

      ShowWait(112);
      Application.ProcessMessages;

      // gca_p_80.pas
      try
         rv := gca_p_GCPSLPFT(IntToStr(i),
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
            o_SEQNO
            );

         // 성공체크

         if (rv > 0) then begin
             Result := VarToStr(o_SEQNO[0]);

         end;

      finally
         //메모리를 해제한다.
         DTP6.Tag := 0; // 수정된거 저장했다.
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
         VarClear(P_VENDOR_CD);
         VarClear(EXENM);
         VarClear(GUBUN);
         VarClear(o_SEQNO);
      end;

   finally
      HideWait;
   end;
end;

procedure TGC1101S.dbg_TitleDblClick(Sender: TObject);
begin
   if not SameText(Trim(CDSet1.FieldByName('Title').AsString),
                   Trim(CDSet_Title.FieldByName('CODNAME').AsString)) then
   begin
      if not (CDSet1.State in [dsEdit, dsInsert]) then
         CDSet1.Edit;

      CDSet1.FieldByName('Title').AsString := Trim(CDSet_Title.FieldByName('CODNAME').AsString);
   end;

   dbg_Title.Visible := false;

   DBGrid1.SelectedIndex := 5;

   if DBGrid1.CanFocus then DBGrid1.SetFocus;
end;

///////////////////////



procedure TGC1101S.PopupMenu1Popup(Sender: TObject);
begin
   if not(CDSet3.Active)       or
      (CDSet3.RecordCount < 1) or
      (Trim(CDSet3.FieldByName('REGDTE').AsString) = '') then
      Abort;
end;

procedure TGC1101S.N1Click(Sender: TObject);
begin
   pnl_CopyBill.Visible := True;
   dte_CopyBill.Date    := StrToDate(gSysDate_1);
end;

procedure TGC1101S.Button1Click(Sender: TObject);
var
  tmpStr: String;
  sSeq  : String;
begin
   tmpStr := Format('%s 일자의 "%s"(%s)전표를 %s 일자로 복사하시겠습니까? ', [FormatDateTime('YYYY-MM-DD',StrToDate2(Trim(CDSet3.FieldByName('FIS_DTE').AsString))),
                                                                              Trim(CDSet3.FieldByName('TITLE').AsString),
                                                                              Trim(CDSet3.FieldByName('LuSLP_CD').AsString),
                                                                              FormatDateTime('YYYY-MM-DD', dte_CopyBill.Date)]);

   if MessageDlg(tmpStr, mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   try
      SetQry_GCPSLPFT(ADOQuery1, Trim(CDSet3.FieldByName('REGDTE').AsString),
                                 Trim(CDSet3.FieldByName('SLP_CD').AsString),
                                 Trim(CDSet3.FieldByName('SEQNO').AsString),
                                 Trim(CDSet3.FieldByName('FIS_DTE').AsString),
                                 Trim(CDSet3.FieldByName('DEPT_CD').AsString));

      sSeq := Copy_Bill(ADOQuery1, FormatDateTime('YYYYMMDD', dte_CopyBill.Date));
   except
      on e: exception do begin
         MessageDlg('전표를 복사하는 중에 오류가 있습니다. 복사에 실패했습니다. ' + #13 + e.Message, mtError, [mbOk], 0);
         exit;
      end;
   end;

   pnl_CopyBill.Visible := False;

   if MessageDlg('전표가 복사되었습니다. 저장된 내역을 확인하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;

   // 조회 코드 추가
   DTPR1.Date := dte_CopyBill.Date;
   DTPR2.Date := dte_CopyBill.Date;
   Med_SNo.Text := sSeq;
   Med_SNo.Text := sSeq;
   BitBtnNotClick(nil);
end;

procedure TGC1101S.Button2Click(Sender: TObject);
begin
     pnl_CopyBill.Visible := False;
end;

procedure TGC1101S.dbg_VendorDblClick(Sender: TObject);
begin
     if not SameText(Trim(CDSet1.FieldByName('P_VENDOR_CD').AsString), Trim(CDSetVendor_P.FieldByName('VENDOR_CD').AsString)) then begin
        if not (CDSet1.State in [dsEdit, dsInsert]) then
           CDSet1.Edit;

        CDSet1.FieldByName('P_VENDOR_CD').AsString := Trim(CDSetVendor_P.FieldByName('VENDOR_CD').AsString);
     end;

     dbg_Vendor.Visible := false;

     DBGrid1.SelectedIndex := 6;

     if DBGrid1.CanFocus then
        DBGrid1.SetFocus;
end;

procedure TGC1101S.dbg_VendorExit(Sender: TObject);
begin
     dbg_Vendor.Visible := False;
end;

procedure TGC1101S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC1101S.btn_ACCOUNTClick(Sender: TObject);
var
   lsKeyWord : string;
begin
   if not Assigned(GC8100S2N) then
      GC8100S2N := TGC8100S2N.Create(Self);

   GC8100S2N.FHOSPI := VarToStr(DBLCBoxHOSPI.KeyValue);

   // 결의요청서번호
   GC8100S2N.FREQ_NO :=  Trim(CDSet3.FieldByName('REQ_NO').AsString);

   // 등록번호
   GC8100S2N.FREG_NO := Trim(CDSet3.FieldByName('REGDTE').AsString) + '-'
      + Trim(CDSet3.FieldByName('SLP_CD').AsString) + '-'
      + Trim(CDSet3.FieldByName('SEQNO').AsString);

   GC8100S2N.FSLP_ACT_CD := Self.CDSet3.FieldByName('SLP_ACT_CD').AsString;

   GC8100S2N.ShowModal;

   lsKeyWord := CDSet3.FieldByName('REGDTE').AsString + '-'
      + CDSet3.FieldByName('SLP_CD').AsString + '-'
      + CDSet3.FieldByName('SEQNO').AsString;

   cbx_AttachDocs.Checked := GCCmnDMS.isAttachDocExists(VarToStr(DBLCBoxHOSPI.KeyValue), lsKeyWord);
end;

end.



