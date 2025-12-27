unit GC8100T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, StdCtrls,
   DBCtrls , ExtCtrls, Buttons , ComCtrls , Mask    ,
   Grids   , DBGrids , Db      , DBClient , Variants,
   ADODB   , RzRadChk, RzButton;

type
   TGC8100S = class(TForm)
      Panel1 : TPanel;
      Label10 : TLabel;
      Label24 : TLabel;
      Label30 : TLabel;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      BitBtnPri : TBitBtn;
      BitBtnSav : TBitBtn;
      BitBtnNew : TBitBtn;
      BitBtnDel : TBitBtn;
      BitBtnReg : TBitBtn;
      Panel4 : TPanel;
      DS3 : TDataSource;
      DSCU : TDataSource;
      DSVC : TDataSource;
      Timer1 : TTimer;
      BitBtnAllDel : TBitBtn;
      Label4 : TLabel;
      Label5 : TLabel;
      Med_StNo : TMaskEdit;
      Med_EdNo : TMaskEdit;
      cbo_SlpActCd : TComboBox;
      Dtp_Start : TDateTimePicker;
      Dtp_End : TDateTimePicker;
      BitBtnSel : TBitBtn;
      pl_info : TPanel;
      Label6 : TLabel;
      pnl_CSum : TPanel;
      DBGrid1 : TDBGrid;
      pn_Dept : TPanel;
      dblcombx_Dept : TDBLookupComboBox;
      Edt_Dept : TEdit;
      Panel6 : TPanel;
      BitBtn2 : TBitBtn;
      BitBtnDes : TBitBtn;
      CDSetAC : TADOQuery;
      CDSetCU : TADOQuery;
      CDSetVC : TADOQuery;
      CDSet3 : TADOQuery;
      CDSet3DEPT_CD : TStringField;
      CDSet3SLP_ACT_CD : TStringField;
      CDSet3FIS_DTE : TStringField;
      CDSet3REGDTE : TStringField;
      CDSet3SLP_CD : TStringField;
      CDSet3SEQNO : TStringField;
      CDSet3FUNDS_KND_CD : TStringField;
      CDSet3TITLE : TStringField;
      CDSet3D_SUM : TBCDField;
      CDSet3C_SUM : TBCDField;
      CDSet3VENDOR : TStringField;
      CDSet3LuSAC : TStringField;
      CDSet3CaSAC : TStringField;
      CDSet3LuSLP_CD : TStringField;
      CDSet3LuFKC : TStringField;
      CDSet3LuDEPT_CD : TStringField;
      CDSet3c_TITLE : TStringField;
      CDSet3c_SheetNo : TStringField;
      CDSet3c_MONEY : TStringField;
      CDSet3c_DEPT : TStringField;
      CDSetDelta : TADOQuery;
      CDSet1 : TADOQuery;
      CDSet1LuHOSPI1 : TStringField;
      CDSet1LuHOSPI : TStringField;
      CDSet1LuFUNDS_CD : TStringField;
      CDSet1LuACCT_CD : TStringField;
      CDSet1CaRowNo : TIntegerField;
      CDSet1FIS_DTE : TStringField;
      CDSet1SLP_CD : TStringField;
      CDSet1SEQNO : TStringField;
      CDSet1ROWNO : TIntegerField;
      CDSet1HOSPI : TStringField;
      CDSet1VALID : TStringField;
      CDSet1DET_REQ_NO : TStringField;
      CDSet1BUD_AGRE_NO : TStringField;
      CDSet1ACCT_CD : TStringField;
      CDSet1DEPT_CD : TStringField;
      CDSet1COST_UNT : TStringField;
      CDSet1OCC_DTE : TStringField;
      CDSet1REGDTE : TStringField;
      CDSet1REG_USR : TStringField;
      CDSet1UPDT_DTE : TStringField;
      CDSet1UPDTPS : TStringField;
      CDSet1FUNDS_KND_CD : TStringField;
      CDSet1D_MONY : TBCDField;
      CDSet1C_MONY : TBCDField;
      CDSet1FUNDS_CD : TStringField;
      CDSet1RPLC_SLPNO : TStringField;
      CDSet1SLP_ACT_CD : TStringField;
      CDSet1TITLE : TStringField;
      CDSet1VENDOR : TStringField;
      CDSet1BNK_CD : TStringField;
      CDSet1ACCNO : TStringField;
      CDSet1MGTNO : TStringField;
      CDSet1BIL_CD : TStringField;
      CDSet1BIL_NO : TStringField;
      CDSet1CUR_CD : TStringField;
      CDSet1EXC_RAT : TBCDField;
      CDSet1SDTE : TStringField;
      CDSet1EDTE : TStringField;
      CDSet1COMMENTS : TStringField;
      CDSet1SVG_TRS_CD : TStringField;
      CDSet1MGTITEM1 : TStringField;
      CDSet1MGTITEM2 : TStringField;
      CDSet1MGTITEM3 : TStringField;
      CDSet1CHECK_NO : TStringField;
      CDSet1FLAG : TStringField;
      DS1 : TDataSource;
      pnl_DSum : TPanel;
      Label3 : TLabel;
      Edt_COSTUNT : TEdit;
      DBLCCU : TDBLookupComboBox;
      RBtnReg : TRadioButton;
      RBtnFis : TRadioButton;
      qry_BudCheck : TADOQuery;
      pnl_Hospi : TPanel;
      pnl_Dept : TPanel;
      Panel7 : TPanel;
      Panel2 : TPanel;
      Label31 : TLabel;
      Label29 : TLabel;
      Label1 : TLabel;
      St_RegDte : TPanel;
      PnlSEQNO : TPanel;
      DBE_DeptCd : TDBEdit;
      DBLCDeptCd : TDBLookupComboBox;
      Pn_Hospi : TPanel;
      Label9 : TLabel;
      DBLC_IHospi : TDBLookupComboBox;
      pnl_DataArea : TPanel;
      Label11 : TLabel;
      Label25 : TLabel;
      Label7 : TLabel;
      Label2 : TLabel;
      Label22 : TLabel;
      Edt_IDept : TDBEdit;
      DBLCBoxCU0 : TDBLookupComboBox;
      Dbe_Vendor : TDBEdit;
      DBLCBoxVC : TDBLookupComboBox;
      DBE_GAEYAK : TDBEdit;
      DBE_COMMENTS : TDBEdit;
      Dtp_FisDte : TDateTimePicker;
      GroupBox1 : TGroupBox;
      RBtn2 : TRadioButton;
      RBtn3 : TRadioButton;
      RBtn1 : TRadioButton;
      RBtn4 : TRadioButton;
      Panel5 : TPanel;
      DBGrid3 : TDBGrid;
      bbtn_BillManager : TBitBtn;
      Panel8 : TPanel;
      cbx_AttachDocs : TCheckBox;
      CDSet3BIL_NO : TStringField;
      CDSet1BUD_Money : TCurrencyField;
      bbtnDateSelector : TBitBtn;
      bbtn_TempSave : TBitBtn;
    CDSet1P_VENDOR_CD: TStringField;
    CDSetVendor_P: TADOQuery;
    CDSetVendor_PVENDOR_CD: TStringField;
    CDSetVendor_PVENDOR_NM: TStringField;
    CDSet1LuP_Vendor_CD: TStringField;
    RzCheckBox1: TRzCheckBox;
    bbt_Excel: TBitBtn;
    btn_ACCOUNT: TBitBtn;
    GroupBox2: TGroupBox;
    Label8: TLabel;
    DBLCBoxPRESI: TDBLookupComboBox;
    Label12: TLabel;
    Label13: TLabel;
    pnl_CASHDSum: TPanel;
    pnl_CASHCSum: TPanel;
      procedure BackKeyDown(Sender : TObject; var Key : Word; Shift : TShiftState);
      procedure BitBtnDelClick(Sender : TObject);
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnNewClick(Sender : TObject);
      procedure BitBtnPriClick(Sender : TObject);
      procedure BitBtnRegClick(Sender : TObject);
      procedure BitBtnSavClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure Dbe_VendorChange(Sender : TObject);
      procedure DBLCBoxCU0Click(Sender : TObject);
      procedure DBLCBoxVCClick(Sender : TObject);
      procedure Dtp_FisDteChange(Sender : TObject);
      procedure Edt_IDeptChange(Sender : TObject);
      procedure DBGrid1CellClick(Column : TColumn);
      procedure DBGrid1DrawColumnCell(Sender : TObject; const Rect : TRect; DataCol : Integer; Column : TColumn;
         State : TGridDrawState);
      procedure DBGrid1KeyPress(Sender : TObject; var Key : Char);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormCloseQuery(Sender : TObject; var CanClose : Boolean);
      procedure FormShow(Sender : TObject);
      procedure DS3DataChange(Sender : TObject; Field : TField);
      procedure CDSet3CalcFields(DataSet : TDataSet);
      procedure CDSet1BeforePost(DataSet : TDataSet);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure DS1DataChange(Sender : TObject; Field : TField);
      procedure Timer1Timer(Sender : TObject);
      procedure RBtn1Click(Sender : TObject);
      procedure BitBtnAllDelClick(Sender : TObject);
      procedure CDSet1AfterScroll(DataSet : TDataSet);
      procedure DBGrid1ColExit(Sender : TObject);
      procedure dblcombx_DeptClick(Sender : TObject);
      procedure Edt_DeptChange(Sender : TObject);
      procedure Dtp_StartChange(Sender : TObject);
      procedure CDSet1AfterClose(DataSet : TDataSet);
      procedure BitBtn1Click(Sender : TObject);
      procedure BitBtndesClick(Sender : TObject);
      procedure CDSet1AfterOpen(DataSet : TDataSet);
      procedure CDSet1BeforeClose(DataSet : TDataSet);
      procedure FormCreate(Sender : TObject);
      procedure CDSet1NewRecord(DataSet : TDataSet);
      procedure DBGrid1EditButtonClick(Sender : TObject);
      procedure Edt_COSTUNTChange(Sender : TObject);
      procedure DBLCCUClick(Sender : TObject);
      procedure bbtn_BillManagerClick(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
    procedure bbt_ExcelClick(Sender: TObject);
    procedure btn_ACCOUNTClick(Sender: TObject);
   private
      rv : Integer;

      fD_MONY, fD_SUM, fC_MONY, fC_SUM : Extended;
      fCASHD_MONY, fCASHD_SUM, fCASHC_MONY, fCASHC_SUM : Extended;   // 2020.05.19 현금계정 합계용 변수...물품명세서 출력시 체크
      fDelCount, iLastRowNo : Integer;
      sHOSPI, sTITLE, sVENDOR, sBIL_CD, sCHECKNO : string;
      sSEQNO, sREGDTE, sCOST_UNT, sCOMMENTS, sDET_REQ_NO : string;
      sState : string;

      procedure GetSlipSum(Sender : TObject);     // 차변금액합계
      procedure CheckACCT_CD(const sACCT_CD : string); // 입력계정체크
      procedure CheckEnabled(wSlpActCd : string; wBudCheck : Boolean); // 회계처리단계체크

      procedure TemporaryLoad(CDSet : TADOQuery);

      function SettingCDMony : Boolean;           // 전표생성시 차/대금액일치

   public
      fList, fAList,fclist : TStringList;                // 결재라인용, 합의라인용

      procedure ManagementItemSeting(asBIL_CD : string);
   end;

var
   GC8100S : TGC8100S;

implementation

uses
   GCCMNDMT, GCCommon, mUtils , gca_p_80 ,
   GC8100T1, GC8000T , GC9001T, GC8700T  , GC9003T, GC8100T2, GC8100T2N;

{$R *.DFM}

procedure TGC8100S.TemporaryLoad(CDSet : TADOQuery);
var
   TempFileName : string;
   LoadDataSet : TADOQuery;
begin
   ShowWait(9);
   LoadDataSet := TADOQuery.Create(Self);

   try
      LoadDataSet.Connection := GCCmnDMS.ADOConnection1;

      LoadDataSet.SQL.Text := CDSet.SQL.Text;

      LoadDataSet.Open;

      LoadDataSet.Close;

      TempFileName := s_UserID + '*.xml';

      GCCmnDMS.OpenDialog1.Filter := '결의요청서 임시파일|*.xml';
      GCCmnDMS.OpenDialog1.FileName := TempFileName;
      GCCmnDMS.OpenDialog1.DefaultExt := '.xml';

      if GCCmnDMS.OpenDialog1.Execute then
      begin
         if not FileExists(GCCmnDMS.OpenDialog1.FileName) then
         begin
            ShowMessage('지정하신 파일이 존재하지 않습니다.' + #13 + '작업중 임시 저장한 파일명을 다시 선택하여 주십시오.');
            Exit;
         end;

         try
            LoadDataSet.LoadFromFile(GCCmnDMS.OpenDialog1.FileName);

            //CDSet.Clone(LoadDataSet);

            if (LoadDataSet.RecordCount > 0) then
            begin

               LoadDataSet.First;
               while not LoadDataSet.Eof do
               begin
                  CDSet.Append;

                  //자동처리 대상 계정이면 로드작업을 건너뛴다.
                  if (LoadDataSet.FieldByName('ACCT_CD').AsString = gsSUACCT_CD) or
                     (LoadDataSet.FieldByName('ACCT_CD').AsString = gsGIACCT_CD) then
                  begin
                     LoadDataSet.Next;
                     if LoadDataSet.Eof then
                     begin
                        CDSet.Cancel;
                        Break;
                     end;
                  end;

                  if not (CDSet.State in [dsInsert, dsEdit]) then
                     CDSet.Edit;

                  CDSet.FieldByName('ACCT_CD').AsString := LoadDataSet.FieldByName('ACCT_CD').AsString;

                  if not (CDSet.State in [dsInsert, dsEdit]) then
                     CDSet.Edit;

                  CDSet.FieldByName('TITLE').AsString := LoadDataSet.FieldByName('TITLE').AsString;
                  CDSet.FieldByName('D_MONY').AsFloat := LoadDataSet.FieldByName('D_MONY').AsFloat;
                  CDSet.FieldByName('C_MONY').AsFloat := LoadDataSet.FieldByName('C_MONY').AsFloat;

                  CDSet.FieldByName('DEPT_CD').AsString  := LoadDataSet.FieldByName('DEPT_CD').AsString; // 작성부서
                  CDSet.FieldByName('COST_UNT').AsString := LoadDataSet.FieldByName('COST_UNT').AsString; // 신청부서
                  CDSet.FieldByName('COMMENTS').AsString := LoadDataSet.FieldByName('COMMENTS').AsString; // 성명또는 주석
                  CDSet.FieldByName('REGDTE').AsString   := gSysDate; // 등록일자
                  CDSet.FieldByName('FIS_DTE').AsString  := gSysDate; // 지출및 수입결의일자
                  CDSet.FieldByName('VENDOR').AsString   := LoadDataSet.FieldByName('VENDOR').AsString; // 거래처

                  ManagementItemSeting(LoadDataSet.FieldByName('BIL_CD').AsString);

                  CDSet.FieldByName('BIL_CD').AsString   := LoadDataSet.FieldByName('BIL_CD').AsString; // 구분
                  CDSet.FieldByName('CHECK_NO').AsString := LoadDataSet.FieldByName('CHECK_NO').AsString; //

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

procedure TGC8100S.ManagementItemSeting(asBIL_CD : string);
var
   iBIL_CD : integer;
begin

   iBIL_CD := 0;
   if TryStrToint(asBIL_CD, iBIL_CD) then
   begin
      case iBIL_CD of
         1 :
            begin
               RBtn1.Checked := True;
               RBtn1Click(RBtn1);
            end;
         2 :
            begin
               RBtn2.Checked := True;
               RBtn1Click(RBtn2);
            end;
         3 :
            begin
               RBtn3.Checked := True;
               RBtn1Click(RBtn3);
            end;
         5 :
            begin
               RBtn4.Checked := True;
               RBtn1Click(RBtn4);
            end;
      end;
   end;
end;

procedure TGC8100S.FormShow(Sender : TObject);
begin
   sTITLE      := '';
   sCOMMENTS   := '';
   sDET_REQ_NO := '';
   sVENDOR     := '';
   sBIL_CD     := '';
   sCHECKNO    := '';
   fD_SUM      := 0;
   fC_SUM      := 0;
   iLastRowNo  := 0;                               //신규최종행번호
   sSEQNO      := '000';                           //신규전표번호.
   sCOST_UNT   := '';
   sREGDTE     := '';                              //등록일자.
   sState      := 'F';

   fCASHD_SUM  := 0;
   fCASHC_SUM  := 0;

   PnlSEQNO.Caption := '000';
   St_RegDte.Caption := gSysDate_1;
   rv := 0;

   //금액합계를 초기화한다.
   Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

   pnl_CASHDSum.Caption := FloatToStrF(fCASHD_SUM, ffCurrency, 15, 0);
   pnl_CASHCSum.Caption := FloatToStrF(fCASHC_SUM, ffCurrency, 15, 0);

   // 부서세팅.
   Pnl_Hospi.Caption := gUserHospiNm;
   Pnl_Dept.Caption  := gUserDeptNm;
   Edt_Dept.Text     := gUserDept;

     // 초기화.
   Med_StNo.Text     := '001';
   Dtp_Start.Date    := StrToDate(gSysDate_1);
   Dtp_End.Date      := StrToDate(gSysDate_1);
   St_RegDte.Caption := gSysDate_1;
   Dtp_FisDte.Date   := StrToDate(gSysDate_1);
   fDelCount         := 0;

   // 회계처리단계를 '전체'로 한다.
   cbo_SlpActCd.ItemIndex := cbo_SlpActCd.Items.Count - 1;

   //부서코드를 세팅하는 부분.
   RBtn1Click(RBtn2);
   RBtn2.Checked := True;

   Med_StNo.SetFocus;
   BitBtnDes.Enabled := False;

   // 조회하지 않고 신규등록이나 추가를 못하기 위함..
   CDSet1.LockType := ltUnspecified;
end;

procedure TGC8100S.BackKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      if TComboBox(Sender) = Cbo_SlpActCd then
      begin
         TComboBox(Sender).Text := '';
      end;

      if TDBLookupComboBox(Sender) = DBLCBoxCU0 then
      begin
         TDBLookupComboBox(Sender).KeyValue := '';
         Edt_IDept.Text := '';
      end;

      if TDBLookupComboBox(Sender) = dblcombx_Dept then
      begin
         TDBLookupComboBox(Sender).KeyValue := '';
         Edt_Dept.Text := '';
      end;
   end;
end;

procedure TGC8100S.BitBtnDelClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   if CDSet3.FieldByName('SLP_ACT_CD').AsString > '6' then
   begin
      MessageDlg('이미 처리된 전표는 삭제할 수 없습니다.', mtInformation, [mbOK], 0);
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
   CDSet1.Filter   := '(FLAG <> ''D'')';
   CDSet1.Filtered := True;
   CDSet1.EnableControls;
   // 차변금액의 합계를 구하는 루틴.
   GetSlipSum(Sender);
end;

procedure TGC8100S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC8100S.BitBtnNewClick(Sender : TObject);
begin
   if (CDSet1.Active) and (CDSet1.LockType = ltBatchOptimistic) then
   begin
      CDSet1.Append;
      DBGrid1.SelectedIndex := 2;
      DBGrid1.SetFocus;
      Pnl_DataArea.Enabled := True;
      sState := 'I';
   end;
end;

procedure TGC8100S.BitBtnPriClick(Sender : TObject);
var
   wFisDte : string;
   i : Integer;
   wVendor ,s_pass, s_pass1, s_pass2, s_ExeName: string;
begin
 s_ExeName := Copy(Application.ExeName, Length(Application.ExeName) - 6, 3);

   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
      exit;

   if DBLCBoxVC.Text = EmptyStr then
      wVendor := Dbe_Vendor.Text
   else
      wVendor := DBLCBoxVC.Text + '(' + Dbe_Vendor.Text + ')';

   // 걸재라인을 세팅한다.
   try
      fList  := TStringList.Create;
      fAList := TStringList.Create;


      GC8000S := TGC8000S.Create(Application);
      GC8000S.Position := poScreenCenter;
      if  s_ExeName ='GC2' then begin
        GC8000S.cb_pass.Visible  :=true;
        GC8000S.cb_pass1.Visible :=true;
        GC8000S.cb_pass2.Visible :=true;
      end else begin
        GC8000S.cb_pass.Visible  :=false;
        GC8000S.cb_pass1.Visible :=false;
        GC8000S.cb_pass2.Visible :=false;
      end;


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
      Application.CreateForm(TGC8100S1, GC8100S1);

      GC8100S1.fLIST  := TStringList.Create;
      GC8100S1.fALIST := TStringList.Create;

      for i := 0 to fLIST.Count - 1 do
      begin
        //2017.06.07 오성진쌤요청 과장님 전결표기 -start
       if fLIST.Strings[i] ='과    장' then
         s_pass :='Y'
       else if fLIST.Strings[i] ='진료처장' then    //2025.03.21 변경
         s_pass1 :='Y'
       else if fLIST.Strings[i] ='단    장' then
         s_pass2 :='Y' ;
       //2017.06.07 오성진쌤요청 과장님 전결표기 -end
         GC8100S1.fList.Add(fLIST.Strings[i]);
      end;

      for i := 0 to fALIST.Count - 1 do
      begin
        //2017.06.07 오성진쌤요청 과장님 전결표기 -start
         if (fALIST.Strings[i] = '전결') and (s_pass ='Y') then
            GC8100S1.cb_pass  :='Y'
         else if (fALIST.Strings[i] = '전결') and (s_pass1 ='Y') then
            GC8100S1.cb_pass1  :='Y'
         else if (fALIST.Strings[i] = '전결') and (s_pass2 ='Y') then
            GC8100S1.cb_pass2  :='Y'
         else if fALIST.Strings[i] <> '전결' then
         GC8100S1.fAList.Add(fALIST.Strings[i]);
        //2017.06.07 오성진쌤요청 과장님 전결표기 -end
      end;

      CDSet1.DisableControls;
      CDSet1.First;

      with GC8100S1 do
      begin
         QRL_Hospi.Caption := CDSet1.FieldByName('LuHOSPI').AsString;
         Qrl_Dept.Caption  := CDSet3.FieldByName('LuDEPT_CD').AsString;
         // Title 처리
         if CDSet1.Locate('ACCT_CD', '11291', [loCaseInsensitive]) then
            PHeader.Caption := '전도금지출예정서'
         else
            PHeader.Caption := '지출결의요청서';

         QRl_SheetNo.Caption := CDSet1.FieldByName('FIS_DTE').AsString + '-' + '2' + '-' + CDSet1.FieldByName('BIL_NO').AsString;


         if CDSet1.FieldByName('DET_REQ_NO').Value = EmptyStr then
         begin
            QRLabel14.Caption  := '';
            QRL_GAEYAK.Caption := '';
         end
         else
         begin
            QRL_GAEYAK.Caption := CDSet1.FieldByName('DET_REQ_NO').AsString;
         end;

         QRL_DrSum.Caption := Trim(Pnl_DSum.Caption);
         QRL_CrSum.Caption := Trim(Pnl_CSum.Caption);

         {
                If (CDSet1.FieldByName('BIL_CD').Value = '1') or (CDSet1.FieldByName('BIL_CD').Value = '2') Then Begin
                    QRl_VendorNm.Caption := DBLCBoxVC.Text + '(' + Dbe_Vendor.Text + ')';
                    QRL_Name.Caption     := CDSet1.FieldByName('COMMENTS').AsString;
                end
                else if CDSet1.FieldByName('BIL_CD').Value = '3' Then Begin
                    QRl_VendorNm.Caption := DBLCBoxVC.Text + '(' + Dbe_Vendor.Text + ')';
                    QRL_Name.Caption     := CDSet1.FieldByName('COMMENTS').AsString;
                end
                else if CDSet1.FieldByName('BIL_CD').Value = '5' Then Begin
                    QRl_VendorNm.Caption := DBLCBoxVC.Text + '(' + Dbe_Vendor.Text + ')';
                    QRL_Name.Caption  := CDSet1.FieldByName('COMMENTS').AsString;
                end;
         }

         wFisDte           := CDSet1.FieldByName('REGDTE').AsString;
         QRL_DTE.Caption   := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-' + Copy(wFisDte, 7, 2);   //작성년월일
         QRL_TITLE.Caption := CDSet3.FieldByName('TITLE').AsString;                                            // 적요
         QRL_Mony.Caption  := '金' + To_KorNumber(StrToFloat(DeleteComma(Trim(Pnl_DSum.Caption)))) + '원정'    //금액
                            + '(' + Trim(pnl_DSum.Caption) + ')';

         QRl_VendorNm.Caption := wVendor;
         QRL_Name.Caption     := CDSet1.FieldByName('COMMENTS').AsString;

         //QuickRep1.Print;
         QuickRep1.Preview;
      end;
   finally
      GC8100S1 := nil;
      GC8100S1.Free;
      fList.Free;
      fAList.Free;
      CDSet1.EnableControls;
      CDSet1.Last;
   end;
end;

procedure TGC8100S.BitBtnRegClick(Sender : TObject);
var
  CanClose: Boolean;
begin
   If (CDSet1.State in [dsInsert, dsEdit]) Then
   Begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '작성중인 내용을 저장하신 후 신규입력 하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes :
            begin
               try
                  if not SettingCDMony then
                  begin
                     CanClose := False;
                     Exit;
                  end;

                  // 저장
                  BitBtnSavClick(nil);
                  // 오류체크
                  if (rv <= 0) then
                  begin
                     CanClose := False;
                     Exit;
                  end;

               finally
                  Timer1Timer(Sender);
               end;
            end;

         mrCancel :
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
               Exit;
            end;
      end;
   End;

   if SameText(Trim(Edt_COSTUNT.Text), EmptyStr) then
   begin
      Edt_COSTUNT.Text := Edt_Dept.Text;
   end;

   bbtn_BillManager.Enabled := False;

   //2020.05.03  입금계좌등록 
   btn_ACCOUNT.Enabled := False;

   //금액합계를 초기화한다.
   Pnl_DSum.Caption := FloatToStrF(fD_SUM, ffCurrency, 15, 0);
   Pnl_CSum.Caption := FloatToStrF(fC_SUM, ffCurrency, 15, 0);

   pnl_CASHDSum.Caption := FloatToStrF(0, ffCurrency, 15, 0);
   pnl_CASHCSum.Caption := FloatToStrF(0, ffCurrency, 15, 0);

   DetailEnabledChange(Self, Pnl_DataArea, True);

   sTITLE      := '';
   sCOMMENTS   := '';
   sDET_REQ_NO := '';
   sVENDOR     := '';
   sBIL_CD     := '';
   sCHECKNO    := '';
   sCOST_UNT   := Trim(Edt_COSTUNT.Text);
   sHOSPI      := gUserHospi;
   fD_SUM      := 0;
   fC_SUM      := 0;
   iLastRowNo  := 0;                               //신규최종행번호
   sSEQNO      := '000';                           //신규전표번호.
   sREGDTE     := '';                              //등록일자.
   PnlSEQNO.Caption  := '000';
   St_RegDte.Caption := gSysDate_1;
   Dtp_FisDte.date   := StrToDate(gSysDate_1);

   fCASHD_SUM  := 0;
   fCASHC_SUM  := 0;

   CheckEnabled('', True);
   Dbe_Vendor.Text := gUserDept;

   with CDSet1 do
   begin
      Close;
      LockType := ltBatchOptimistic;
      Sql.Clear;
      Sql.Text := 'select FIS_DTE,		            '
         + ' 		  ISNULL(SLP_CD,'' '') SLP_CD,    '
         + '  		  SEQNO,	                      '
         + '  		  ROWNO,		                    '
         + '  		  ISNULL(HOSPI, '' '') HOSPI,   '
         + '  		  VALID,                        '
         + '  		  DET_REQ_NO	,	                '
         + '  		  BUD_AGRE_NO	,	                '
         + '  		  ACCT_CD	,	                    '
         + ' 		  ISNULL(DEPT_CD,'' '') DEPT_CD,'
         + '  		  ISNULL(COST_UNT,' + QuotedStr(sCOST_UNT) + ') COST_UNT,'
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
         + '       P_VENDOR_CD,                     '
         + '  		  ''U''  FLAG                   '
         + '  from GCPSLPFT                      '
         + ' where REGDTE  = ''0000''            ';
      Open;
      Append;
   end;

   // 부서코드를 세팅하는 부분.
   RBtn1Click(RBtn2);
   RBtn2.Checked := True;
   DBGrid1.SetFocus;
   sState := 'I';
end;

function TGC8100S.SettingCDMony : Boolean;
begin
     try
        Result := True;

        if CDSet1.LockType = ltReadOnly then
           Exit;

        DS1.OnDataChange := nil;

        // Locate가 잘 안되서 추가함.
        CDSet1.Filtered := False;
        CDSet1.Filter   := '';
        CDSet1.Filtered := True;

        // 차변금액이 대변금액보다 클경우 차변금액-대변금액만큼 당좌계정으로 처리해준다.
        if fD_SUM > fC_SUM then begin
           // 기존의 등록된 기업자유예금계정이 있는 경우 처리한다.
           if CDSet1.Locate('ACCT_CD', gsGIACCT_CD, [loCaseInsensitive]) then begin
              CDSet1.Edit;
              // 11113계정금액 수정 (04-11-17)
              if CDSet1.FieldByName('FLAG').AsString = 'D' then
                 CDSet1.FieldByName('C_MONY').Value := (fD_SUM - fC_SUM)
              else
                  CDSet1.FieldByName('C_MONY').Value := CDSet1.FieldByName('C_MONY').Value + (fD_SUM - fC_SUM);
              CDSet1.FieldByName('FLAG').Value := 'U';
              CDSet1.Post;
           end
           else begin
                CDSet1.AfterScroll := nil;

                CDSet1.Append;
                CDSet1.FieldByName('FLAG').Value    := 'I';
                CDSet1.FieldByName('C_MONY').Value  := fD_SUM - fC_SUM;
                // 차후에 원무과에서 11113계정에 대한 계좌정보를 받아야함.. */
                CDSet1.FieldByName('ACCT_CD').Value := gsGIACCT_CD;
                CDSet1.FieldByName('FUNDS_KND_CD').AsString := gsGIACCNOFUNDS;
                CDSet1.FieldByName('BNK_CD').AsString := gsGIACCNOBNKCD;
                CDSet1.FieldByName('ACCNO').AsString  := gsGIACCNO;
                CDSet1.FieldByName('MGTNO').Value     := gsGIACCNOSEQNO;
                // 기타의 거래처를 은행코드로 입력한다.
                CDSet1.FieldByName('VENDOR').Value     := sVENDOR;
                CDSet1.FieldByName('BIL_CD').Value     := sBIL_CD;
                CDSet1.FieldByName('DET_REQ_NO').Value := sDET_REQ_NO;

                ManagementItemSeting(CDSet1.FieldByName('BIL_CD').AsString);

                CDSet1.Post;
           end;
        end

        // 대변금액이 차변금액보다 클경우 대변금액-차변금액만큼 당좌계정으로 처리해준다.
        else if fD_SUM < fC_SUM then begin
             if CDSet1.Locate('ACCT_CD', gsGIACCT_CD, [loCaseInsensitive]) then begin
                CDSet1.Edit;
                // 차변-대변금액이 기업자유예금금액이랑 같으면 기업자유예금자료를 삭제한다.
                if (fC_SUM - fD_SUM) = CDSet1.FieldByName('C_MONY').Value then begin
                   fDelCount := fDelCount + 1;
                   CDSet1.FIeldByName('FLAG').Value := 'D';
                   CDSet1.Post;
                end

                else if (CDSet1.FieldByName('C_MONY').Value > (fC_SUM - fD_SUM)) then begin
                     if CDSet1.FieldByName('FLAG').Value = 'D' then
                        CDSet1.FIeldByName('C_MONY').Value := (fC_SUM - fD_SUM)
                     else
                         CDSet1.FIeldByName('C_MONY').Value := CDSet1.FIeldByName('C_MONY').Value - (fC_SUM - fD_SUM);
                     CDSet1.FieldByName('FLAG').Value := 'U';
                     CDSet1.Post;
                end
                else begin
                     MessageDlg('차변금액의 합계와 대변금액의 합계가 일치하지 않습니다.' + Chr(13) +
                                '원무과로 문의바랍니다.', mtInformation, [mbOK], 0);
                     Result := False;
                     DBGrid1.SetFocus;
                     Abort;
                end;
             end
             else begin
                  MessageDlg('차변금액의 합계와 대변금액의 합계가 일치하지 않습니다.' + Chr(13) +
                             '원무과로 문의바랍니다.', mtInformation, [mbOK], 0);
                  Result := False;
                  DBGrid1.SetFocus;
                  Abort;
             end;
        end;

     finally
            // Locate가 잘 안되서 추가함. 다시 필터건다.
            CDSet1.Filtered  := False;
            CDSet1.Filter    := 'FLAG <> ''D''';
            CDSet1.Filtered  := True;
            DS1.OnDataChange := DS1DataChange;
     end;
end;

procedure TGC8100S.BitBtnSavClick(Sender : TObject);
var
   i, j, rv       : Integer;
   Rows           : Integer;
   US             : Variant;
   FIS_DTE        : Variant;
   SLP_CD         : Variant;
   SEQNO          : Variant;
   ROWNO          : Variant;
   HOSPI          : Variant;
   VALID          : Variant;
   OCC_DTE        : Variant;
   REGDTE         : Variant;
   REG_USR        : Variant;
   UPDT_DTE       : Variant;
   UPDTPS         : Variant;
   DEPT_CD        : Variant;
   COST_UNT       : Variant;
   FUNDS_KND_CD   : Variant;
   ACCT_CD        : Variant;
   D_MONY         : Variant;
   C_MONY         : Variant;
   FUNDS_CD       : Variant;
   BUD_AGRE_NO    : Variant;
   DET_REQ_NO     : Variant;
   RPLC_SLPNO     : Variant;
   SLP_ACT_CD     : Variant;
   TITLE          : Variant;
   VENDOR         : Variant;
   BNK_CD         : Variant;
   ACCNO          : Variant;
   MGTNO          : Variant;
   BIL_CD         : Variant;
   BIL_NO         : Variant;
   CUR_CD         : Variant;
   EXC_RAT        : Variant;
   SDTE           : Variant;
   EDTE           : Variant;
   COMMENTS       : Variant;
   SVG_TRS_CD     : Variant;
   MGTITEM1       : Variant;
   MGTITEM2       : Variant;
   MGTITEM3       : Variant;
   CHECK_NO       : Variant;
   EXENM          : Variant;
   o_SEQNO        : Variant;
   BUD_SEQNO      : Variant;
   GUBUN          : Variant;
   GUBUN1         : Variant;
   P_VENDOR_CD    : Variant;
   wState         : string;
   ldMoney        : double;
begin
     if not CDSet1.Active then
        Exit;

     try
        CDSet1.AfterScroll := nil;

        if (CDSet1.State in [dsEdit, dsInsert]) then
           CDSet1.Post;

        if not (CDSet1.State in [dsEdit, dsInsert]) and (Dtp_FisDte.Tag = 1) then begin
           CDSet1.Edit;
           CDSet1.Post;
        end;

        // 차대금액체크 (상대계정-기업자유예금 SET)
        if not SettingCDMony then
           Exit;

        ShowWait(112);
        Application.ProcessMessages;

        CDSet1.Disablecontrols;                   
        CDSet1.Filtered := False;
        CDSet1.Enablecontrols;


        // 총 처리건수
        Rows := CDSet1.RecordCount + fDelCount;

        //메모리를 할당한다.
        US            := VarArrayCreate([0, Rows - 1], VarOleStr);
        FIS_DTE       := VarArrayCreate([0, Rows - 1], VarOleStr);
        SLP_CD        := VarArrayCreate([0, Rows - 1], VarOleStr);
        SEQNO         := VarArrayCreate([0, Rows - 1], VarOleStr);
        ROWNO         := VarArrayCreate([0, Rows - 1], VarOleStr);
        HOSPI         := VarArrayCreate([0, Rows - 1], VarOleStr);
        VALID         := VarArrayCreate([0, Rows - 1], VarOleStr);
        OCC_DTE       := VarArrayCreate([0, Rows - 1], VarOleStr);
        REGDTE        := VarArrayCreate([0, Rows - 1], VarOleStr);
        REG_USR       := VarArrayCreate([0, Rows - 1], VarOleStr);
        UPDT_DTE      := VarArrayCreate([0, Rows - 1], VarOleStr);
        UPDTPS        := VarArrayCreate([0, Rows - 1], VarOleStr);
        DEPT_CD       := VarArrayCreate([0, Rows - 1], VarOleStr);
        COST_UNT      := VarArrayCreate([0, Rows - 1], VarOleStr);
        FUNDS_KND_CD  := VarArrayCreate([0, Rows - 1], VarOleStr);
        ACCT_CD       := VarArrayCreate([0, Rows - 1], VarOleStr);
        D_MONY        := VarArrayCreate([0, Rows - 1], VarOleStr);
        C_MONY        := VarArrayCreate([0, Rows - 1], VarOleStr);
        FUNDS_CD      := VarArrayCreate([0, Rows - 1], VarOleStr);
        BUD_AGRE_NO   := VarArrayCreate([0, Rows - 1], VarOleStr);
        DET_REQ_NO    := VarArrayCreate([0, Rows - 1], VarOleStr);
        RPLC_SLPNO    := VarArrayCreate([0, Rows - 1], VarOleStr);
        SLP_ACT_CD    := VarArrayCreate([0, Rows - 1], VarOleStr);
        TITLE         := VarArrayCreate([0, Rows - 1], VarOleStr);
        VENDOR        := VarArrayCreate([0, Rows - 1], VarOleStr);
        BNK_CD        := VarArrayCreate([0, Rows - 1], VarOleStr);
        ACCNO         := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTNO         := VarArrayCreate([0, Rows - 1], VarOleStr);
        BIL_CD        := VarArrayCreate([0, Rows - 1], VarOleStr);
        BIL_NO        := VarArrayCreate([0, Rows - 1], VarOleStr);
        CUR_CD        := VarArrayCreate([0, Rows - 1], VarOleStr);
        EXC_RAT       := VarArrayCreate([0, Rows - 1], VarOleStr);
        SDTE          := VarArrayCreate([0, Rows - 1], VarOleStr);
        EDTE          := VarArrayCreate([0, Rows - 1], VarOleStr);
        COMMENTS      := VarArrayCreate([0, Rows - 1], VarOleStr);
        SVG_TRS_CD    := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTITEM1      := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTITEM2      := VarArrayCreate([0, Rows - 1], VarOleStr);
        MGTITEM3      := VarArrayCreate([0, Rows - 1], VarOleStr);
        CHECK_NO      := VarArrayCreate([0, Rows - 1], VarOleStr);
        EXENM         := VarArrayCreate([0, Rows - 1], VarOleStr);
        BUD_SEQNO     := VarArrayCreate([0, Rows - 1], VarOleStr);
        GUBUN         := VarArrayCreate([0, Rows - 1], VarOleStr);
        GUBUN1        := VarArrayCreate([0, Rows - 1], VarOleStr);
        P_VENDOR_CD   := VarArrayCreate([0, Rows - 1], VarOleStr);
        o_SEQNO       := VarArrayCreate([0, 0], VarOleStr);

        // CDSet Copy
        CDSetDelta.Clone(CDSet1);
        CDSetDelta.First;

        i := 0;
        while not CDSetDelta.EOF do begin
              wState := CDSetDelta.FieldByName('FLAG').AsString;

              if (wState = 'I') or (wState = 'U') then begin
                 ldMoney := CDSetDelta.FieldByName('D_MONY').AsFloat + CDSetDelta.FieldByName('C_MONY').AsFloat;
                 if not GCCmnDMS.CheckingBudRange(CDSetDelta.FieldByName('COST_UNT').AsString,
                                                  CDSetDelta.FieldByName('ACCT_CD').AsString , '2', ldMoney) then
                    Exit;
              end;

              //삭제된 데이타
              if wState = 'D' then begin
                 US[i] := 'D';
                 REGDTE[i] := CDSetDelta.FieldByName('REGDTE').AsString;
                 SLP_CD[i] := CDSetDelta.FieldByName('SLP_CD').AsString;
                 SEQNO[i]  := CDSetDelta.FieldByName('SEQNO').AsString;
                 ROWNO[i]  := CDSetDelta.FieldByName('ROWNO').AsString;
              end

              //입력된 데이타
              else if wState = 'I' then begin
                   US[i]            := 'I';
                   FIS_DTE[i]       := FormatDateTime('YYYYMMDD', Dtp_FisDte.Date);
                   SLP_CD[i]        := CDSetDelta.FieldByName('SLP_CD').AsString;
                   SEQNO[i]         := CDSetDelta.FieldByName('SEQNO').AsString;
                   ROWNO[i]         := CDSetDelta.FieldByName('ROWNO').AsString;
                   HOSPI[i]         := CDSetDelta.FieldByName('HOSPI').AsString;
                   VALID[i]         := CDSetDelta.FieldByName('VALID').AsString;
                   OCC_DTE[i]       := CDSetDelta.FieldByName('OCC_DTE').AsString;
                   REGDTE[i]        := CDSetDelta.FieldByName('REGDTE').AsString;
                   REG_USR[i]       := s_UserID;
                   UPDT_DTE[i]      := CDSetDelta.FieldByName('UPDT_DTE').AsString;
                   UPDTPS[i]        := CDSetDelta.FieldByName('UPDTPS').AsString;
                   DEPT_CD[i]       := CDSetDelta.FieldByName('DEPT_CD').AsString;
                   COST_UNT[i]      := CDSetDelta.FieldByName('COST_UNT').AsString;
                   FUNDS_KND_CD[i]  := CDSetDelta.FieldByName('FUNDS_KND_CD').AsString;
                   ACCT_CD[i]       := CDSetDelta.FieldByName('ACCT_CD').AsString;
                   D_MONY[i]        := CDSetDelta.FieldByName('D_MONY').AsString;
                   C_MONY[i]        := CDSetDelta.FieldByName('C_MONY').AsString;
                   FUNDS_CD[i]      := CDSetDelta.FieldByName('FUNDS_CD').AsString;
                   BUD_AGRE_NO[i]   := CDSetDelta.FieldByName('BUD_AGRE_NO').AsString;
                   DET_REQ_NO[i]    := CDSetDelta.FieldByName('DET_REQ_NO').AsString;
                   RPLC_SLPNO[i]    := CDSetDelta.FieldByName('RPLC_SLPNO').AsString;
                   SLP_ACT_CD[i]    := CDSetDelta.FieldByName('SLP_ACT_CD').AsString;
                   TITLE[i]         := CDSetDelta.FieldByName('TITLE').AsString;
                   VENDOR[i]        := CDSetDelta.FieldByName('VENDOR').AsString;
                   BNK_CD[i]        := CDSetDelta.FieldByName('BNK_CD').AsString;
                   ACCNO[i]         := CDSetDelta.FieldByName('ACCNO').AsString;
                   MGTNO[i]         := CDSetDelta.FieldByName('MGTNO').AsString;
                   BIL_CD[i]        := CDSetDelta.FieldByName('BIL_CD').AsString;
                   BIL_NO[i]        := CDSetDelta.FieldByName('BIL_NO').AsString;
                   CUR_CD[i]        := CDSetDelta.FieldByName('CUR_CD').AsString;
                   EXC_RAT[i]       := CDSetDelta.FieldByName('EXC_RAT').AsString;
                   SDTE[i]          := CDSetDelta.FieldByName('SDTE').AsString;
                   EDTE[i]          := CDSetDelta.FieldByName('EDTE').AsString;
                   COMMENTS[i]      := CDSetDelta.FieldByName('COMMENTS').AsString;
                   SVG_TRS_CD[i]    := CDSetDelta.FieldByName('SVG_TRS_CD').AsString;
                   MGTITEM1[i]      := CDSetDelta.FieldByName('MGTITEM1').AsString;
                   MGTITEM2[i]      := CDSetDelta.FieldByName('MGTITEM2').AsString;
                   MGTITEM3[i]      := CDSetDelta.FieldByName('MGTITEM3').AsString;
                   CHECK_NO[i]      := CDSetDelta.FieldByName('CHECK_NO').AsString;
                   P_VENDOR_CD[i]   := CDSetDelta.FieldByName('P_VENDOR_CD').AsString;
                   BUD_SEQNO[i]     := 1;
                   GUBUN[i]         := '1';
                   EXENM[i]         := 'GC2';                    (*등록프로그램 GC2 *)
              end

              else if (wState = 'U') or (Dtp_FisDte.Tag = 1) then begin //수정된 데이타나 지출예정일자를 변경시킬 경우
                   US[i]            := 'U';
                   FIS_DTE[i]       := FormatDateTime('YYYYMMDD', Dtp_FisDte.Date);
                   SLP_CD[i]        := CDSetDelta.FieldByName('SLP_CD').AsString;
                   SEQNO[i]         := CDSetDelta.FieldByName('SEQNO').AsString;
                   ROWNO[i]         := CDSetDelta.FieldByName('ROWNO').AsString;
                   HOSPI[i]         := CDSetDelta.FieldByName('HOSPI').AsString;
                   VALID[i]         := CDSetDelta.FieldByName('VALID').AsString;
                   OCC_DTE[i]       := CDSetDelta.FieldByName('OCC_DTE').AsString;
                   REGDTE[i]        := CDSetDelta.FieldByName('REGDTE').AsString;
                   REG_USR[i]       := CDSetDelta.FieldByName('REG_USR').AsString;
                   UPDT_DTE[i]      := CDSetDelta.FieldByName('UPDT_DTE').AsString;
                   UPDTPS[i]        := CDSetDelta.FieldByName('UPDTPS').AsString;
                   DEPT_CD[i]       := CDSetDelta.FieldByName('DEPT_CD').AsString;
                   COST_UNT[i]      := CDSetDelta.FieldByName('COST_UNT').AsString;
                   FUNDS_KND_CD[i]  := CDSetDelta.FieldByName('FUNDS_KND_CD').AsString;
                   ACCT_CD[i]       := CDSetDelta.FieldByName('ACCT_CD').AsString;
                   D_MONY[i]        := CDSetDelta.FieldByName('D_MONY').AsString;
                   C_MONY[i]        := CDSetDelta.FieldByName('C_MONY').AsString;
                   FUNDS_CD[i]      := CDSetDelta.FieldByName('FUNDS_CD').AsString;
                   BUD_AGRE_NO[i]   := CDSetDelta.FieldByName('BUD_AGRE_NO').AsString;
                   DET_REQ_NO[i]    := CDSetDelta.FieldByName('DET_REQ_NO').AsString;
                   RPLC_SLPNO[i]    := CDSetDelta.FieldByName('RPLC_SLPNO').AsString;
                   SLP_ACT_CD[i]    := '1';
                   TITLE[i]         := CDSetDelta.FieldByName('TITLE').AsString;
                   VENDOR[i]        := CDSetDelta.FieldByName('VENDOR').AsString;
                   BNK_CD[i]        := CDSetDelta.FieldByName('BNK_CD').AsString;
                   ACCNO[i]         := CDSetDelta.FieldByName('ACCNO').AsString;
                   MGTNO[i]         := CDSetDelta.FieldByName('MGTNO').AsString;
                   BIL_CD[i]        := CDSetDelta.FieldByName('BIL_CD').AsString;
                   BIL_NO[i]        := CDSetDelta.FieldByName('BIL_NO').AsString;
                   CUR_CD[i]        := CDSetDelta.FieldByName('CUR_CD').AsString;
                   EXC_RAT[i]       := CDSetDelta.FieldByName('EXC_RAT').AsString;
                   SDTE[i]          := CDSetDelta.FieldByName('SDTE').AsString;
                   EDTE[i]          := CDSetDelta.FieldByName('EDTE').AsString;
                   COMMENTS[i]      := CDSetDelta.FieldByName('COMMENTS').AsString;
                   SVG_TRS_CD[i]    := CDSetDelta.FieldByName('SVG_TRS_CD').AsString;
                   MGTITEM1[i]      := CDSetDelta.FieldByName('MGTITEM1').AsString;
                   MGTITEM2[i]      := CDSetDelta.FieldByName('MGTITEM2').AsString;
                   MGTITEM3[i]      := CDSetDelta.FieldByName('MGTITEM3').AsString;
                   CHECK_NO[i]      := CDSetDelta.FieldByName('CHECK_NO').AsString;
                   P_VENDOR_CD[i]   := CDSetDelta.FieldByName('P_VENDOR_CD').AsString;
                   EXENM[i]         := 'GC2';                    (*등록프로그램 GC2 *)
                   BUD_SEQNO[i]     := 1;
                   GUBUN[i]         := '1';
                   
                   if CDSetDelta.FieldByName('FIS_DTE').AsString <> '' then
                      FIS_DTE[i] := FormatDateTime('YYYYMMDD', Dtp_FisDte.Date);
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
              end;

              // 한번에 한건씩만 처리하기 위함.
              if CDSetDelta.FieldByName('HOSPI').AsString <> '' then
                HOSPI[i] := CDSetDelta.FieldByName('HOSPI').AsString;
              if (Trim(HOSPI[i]) = '') then HOSPI[i] := '1';
              i := i + 1;
              CDSetDelta.Next;
        end;

        // gca_p_80.pas
        try
           rv := gca_p_GCPSLPFT(  IntToStr(i)
                                 ,US
                                 ,FIS_DTE
                                 ,SLP_CD
                                 ,SEQNO
                                 ,ROWNO
                                 ,HOSPI
                                 ,VALID
                                 ,OCC_DTE
                                 ,REGDTE
                                 ,REG_USR
                                 ,UPDT_DTE
                                 ,UPDTPS
                                 ,DEPT_CD
                                 ,COST_UNT
                                 ,FUNDS_KND_CD
                                 ,ACCT_CD
                                 ,D_MONY
                                 ,C_MONY
                                 ,FUNDS_CD
                                 ,BUD_AGRE_NO
                                 ,DET_REQ_NO
                                 ,RPLC_SLPNO
                                 ,SLP_ACT_CD
                                 ,TITLE
                                 ,VENDOR
                                 ,BNK_CD
                                 ,ACCNO
                                 ,MGTNO
                                 ,BIL_CD
                                 ,BIL_NO
                                 ,CUR_CD
                                 ,EXC_RAT
                                 ,SDTE
                                 ,EDTE
                                 ,COMMENTS
                                 ,SVG_TRS_CD
                                 ,MGTITEM1
                                 ,MGTITEM2
                                 ,MGTITEM3
                                 ,CHECK_NO
                                 ,EXENM
                                 ,BUD_SEQNO
                                 ,GUBUN
                                 ,GUBUN1
                                 ,P_VENDOR_CD
                                 ,''
                                 ,o_SEQNO);
           // 성공할 경우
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

              fDelCount := 0;                       // 삭제된 건수 다시 리셋한다.

              // 다시 조회해준다.
              BitBtnSelClick(Sender);

              if MessageDlg('지출결의 전표처리가 완료되었습니다...   ' + #13#13
                          + '『물품명세서』또는 『증빙 영수증』을 등록 하십시요!   ',
                 mtConfirmation, [mbYes, mbNo], 0) = mrYes then
                 bbtn_BillManager.Click;
                 //BitBtnDesClick(Sender);
              end
              else begin
                   CDSet1.Disablecontrols;
                   CDSet1.Filtered := False;
                   CDSet1.Filter   := 'FLAG <> ''D''';
                   CDSet1.Filtered := True;
                   CDSet1.Last;
                   CDSet1.Enablecontrols;
              end;

           finally
                  //메모리를 해제한다.
                  Dtp_FisDte.Tag := 0;                     // 수정된거 저장했다.
                   VarClear(US)      ;
                   VarClear(FIS_DTE) ;
                   VarClear(SLP_CD)  ;
                   VarClear(SEQNO)   ;
                   VarClear(ROWNO)   ;
                   VarClear(HOSPI)   ;
                   VarClear(VALID)   ;
                   VarClear(OCC_DTE) ;
                   VarClear(REGDTE)  ;
                   VarClear(REG_USR) ;
                   VarClear(UPDT_DTE);
                   VarClear(UPDTPS)  ;
                   VarClear(DEPT_CD) ;
                   VarClear(COST_UNT);
                   VarClear(FUNDS_KND_CD);
                   VarClear(ACCT_CD) ;
                   VarClear(D_MONY)  ;
                   VarClear(C_MONY)  ;
                   VarClear(FUNDS_CD);
                   VarClear(BUD_AGRE_NO);
                   VarClear(DET_REQ_NO) ;
                   VarClear(RPLC_SLPNO) ;
                   VarClear(SLP_ACT_CD) ;
                   VarClear(TITLE)   ;
                   VarClear(VENDOR)  ;
                   VarClear(BNK_CD)  ;
                   VarClear(ACCNO)   ;
                   VarClear(MGTNO)   ;
                   VarClear(BIL_CD)  ;
                   VarClear(BIL_NO)  ;
                   VarClear(CUR_CD)  ;
                   VarClear(EXC_RAT) ;
                   VarClear(SDTE)    ;
                   VarClear(EDTE)    ;
                   VarClear(COMMENTS);
                   VarClear(SVG_TRS_CD);
                   VarClear(MGTITEM1);
                   VarClear(MGTITEM2);
                   VarClear(MGTITEM3);
                   VarClear(CHECK_NO);
                   VarClear(EXENM)   ;
                   VarClear(GUBUN)   ;
                   VarClear(P_VENDOR_CD);
                   VarClear(o_SEQNO) ;
                    VarClear(o_SEQNO);
           end;
        finally
               CDSet1.AfterScroll := CDSet1AfterScroll;
               HideWait;
        end;
end;

procedure TGC8100S.BitBtnAllDelClick(Sender : TObject);
var
   wQuery : TADOQuery;
   wRc : Integer;
   wSlipNo, wSLP_ACT_CD : string;
begin

   if not TBitBtn(Sender).Enabled then
      Exit;

   if (not CDSet3.Active) or (CDSet3.RecordCount = 0) then
      Exit;

   // 전표처리코드
   wSLP_ACT_CD := CDSet3.FieldByName('SLP_ACT_CD').AsString;

   if wSLP_ACT_CD >= '7' then
   begin
      MessageDlg('회계처리된 전표는 삭제할 수 없습니다.', mtInformation, [mbOK], 0);
      Exit;
   end;

   if ((s_DEPT_CD <> gsAC)  and (wSLP_ACT_CD < '7')) or
      ((s_DEPT_CD = gsAC)   and (wSLP_ACT_CD < '7')) or
      ((s_USERID = gsAdmin) and (wSLP_ACT_CD < '8')) then
   begin
      if MessageDlg('선택하신 지출전표를 삭제하시겠습니까?', mtInformation, [mbOk, mbCancel], 0) = mrOK then
      begin
         // 삭제 쿼리
         wQuery := TADOQuery.Create(Application);
         wQuery.Connection := GCCmnDMS.ADOConnection1;
         wRc := begin_work(wQuery);
         try
            // 증빙영수증 자료도 함께 삭제한다.
            wSlipNo := CDSet3.FieldByName('REGDTE').AsString + '-'
                     + CDSet3.FieldByName('SLP_CD').AsString + '-'
                     + CDSet3.FieldByName('BIL_NO').AsString;   //2017.05.29
                    // + CDSet3.FieldByName('SEQNO').AsString;

            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' delete GCATCHDC where REQ_NO  = ' + QuotedStr(wSlipNo);
            wQuery.ExecSQL;

            // 2008-02-01 기 등록된 전표를 삭제할경우 증빙영수증은 삭제가 되나, 물품명세서는 삭제가 되지 않는 현상 처리.
            wQuery.SQL.Clear;
            wQuery.SQL.Text := ' delete GCGOODES '
                             + '  where FIS_DTE  = ''' + CDSet3.FieldByName('REGDTE').AsString + ''''
                             + '    and SLP_CD   = ''' + CDSet3.FieldByName('SLP_CD').AsString + ''''
                             + '    and SEQNO    = ''' + CDSet3.FieldByName('SEQNO').AsString  + '''';
            wQuery.ExecSQL;

            wQuery.SQL.Clear;
            wQuery.SQL.Text :=  ' delete GCPSLPFT '
                              + '  where REGDTE  = ''' + CDSet3.FieldByName('REGDTE').AsString + ''''
                              + '    and SLP_CD  = ''' + CDSet3.FieldByName('SLP_CD').AsString + ''''
                              + '    and SEQNO   = ''' + CDSet3.FieldByName('SEQNO').AsString  + '''';
            wQuery.ExecSQL;

         except
            on E : Exception do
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

procedure TGC8100S.BitBtnSelClick(Sender : TObject);
begin
   try
      if dblcombx_Dept.KeyValue = EmptyStr then
      begin
         MessageDlg('작성부서를 입력하십시오', mtWarning, [mbOK], 0);
         Edt_Dept.SetFocus;
         Abort;
      end;

      ShowWait(001);
      Application.ProcessMessages;

      if (CDSet1.ACtive) then
          CDSet1.Active := False;

      with CDSet3 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select /*+ index_asc(b PK_GCPSLPFT) */                                                  ' + #13
            + '		  a.DEPT_CD   	  DEPT_CD,                                                                   ' + #13
            + '		  a.SLP_ACT_CD	  SLP_ACT_CD,                                                                ' + #13
            + '		  b.FIS_DTE	      FIS_DTE,		                                                               ' + #13
            + '		  a.REGDTE	      REGDTE,                                                                    ' + #13
            + ' 		a.SLP_CD	      SLP_CD,	                                                                   ' + #13
            + ' 		b.BIL_NO	      BIL_NO,	                                                                   ' + #13
            + ' 		a.SEQNO		      SEQNO,                                                                     ' + #13
            + ' 		b.FUNDS_KND_CD	FUNDS_KND_CD,                                                              ' + #13
            + '     ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE else b.TITLE+'' 외 ''+CONVERT(VARCHAR(5), a.COUNTS - 1)+'' 건'' END, b.COMMENTS) TITLE, ' + #13
            + ' 		a.D_SUM		      D_SUM,	                                                                   ' + #13
            + ' 		a.C_SUM		      C_SUM,                                                                     ' + #13
            + ' 		b.VENDOR	      VENDOR                                                                     ' + #13
            + '  from (                                                                                        ' + #13
            + '		   select DEPT_CD,                                                                           ' + #13
            + '		          max(SLP_ACT_CD)	SLP_ACT_CD,                                                        ' + #13
            + '		          REGDTE	,	                                                                         ' + #13
            + ' 	 	        SLP_CD	,	                                                                         ' + #13
            + '   	 	      SEQNO	,                                                                            ' + #13
            + '             max(ACCT_CD)  ACCT_CD,                                                             ' + #13
            + ' 	   	      min(FIS_DTE)	FIS_DTE,	                                                           ' + #13
            + '             count(1)  COUNTS,                                                                  ' + #13
            + ' 	 	        sum(D_MONY)	D_SUM,	                                                               ' + #13
            + ' 		        sum(C_MONY)	C_SUM                                                                  ' + #13
            + ' 		   from GCPSLPFT                                                                           ' + #13
            + ' 		  where	FIS_DTE between :iFIS_DTE1 and :iFIS_DTE2                                          ' + #13
            + ' 		    and SLP_CD = :iSLP_CD                                                                  ' + #13
            + ' 		    and	SEQNO between :iSEQNO1 and :iSEQNO2                                                ' + #13
            + '         and SLP_ACT_CD between :iSLP_ACT_CD1 and :iSLP_ACT_CD2                                 ' + #13
            + ' 		    and REGDTE between :iREGDTE1 and :iREGDTE2                                             ' + #13
            + ' 		    and ( (COST_UNT IS NULL) OR (COST_UNT like rtrim(:iCOST_UNT) + ''%'') )                ' + #13
            + '         and ( (DEPT_CD IS NULL) OR (DEPT_CD  like rtrim(:iDEPT_CD)  + ''%'') )                 ' + #13
            + '         and ISNULL(GUBUN, ''1'') <> ''2''                                                      ' + #13
            + '	  	  group by DEPT_CD, REGDTE, SLP_CD, SEQNO                                                  ' + #13
            + '	  	) a, GCPSLPFT b                                                                            ' + #13
            + '  where a.FIS_DTE	= b.FIS_DTE                                                                  ' + #13
            + '    and a.SLP_CD	  = b.SLP_CD                                                                   ' + #13
            + '    and a.SEQNO	  = b.SEQNO                                                                    ';

         SQL.Text := SQL.Text 
            + '    and a.REGDTE	  = b.REGDTE                                                                   ' + #13
            + '    and b.EXENM    = ''GC2''                                                                    ' + #13
            + '    and b.ROWNO	  = (select MIN(ROWNO) from GCPSLPFT                                           ' + #13
            + '                       where FIS_DTE  = b.FIS_DTE                                               ' + #13
            + '                         and SLP_CD   = b.SLP_CD                                                ' + #13
            + '                         and SEQNO    = b.SEQNO                                                 ' + #13
            + '                         and REGDTE   = b.REGDTE)                                               ' + #13
            + '    and (a.FIS_DTE + a.SLP_CD + a.SEQNO + a.REGDTE) not in                                      ' + #13
            + '        (select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE                                   ' + #13
            + '           from GCPSLPFT  aa, GCCACCTT bb                                                       ' + #13
            + '           where aa.FIS_DTE     = b.FIS_DTE                                                     ' + #13
            + '             and aa.SLP_CD      = ''2''                                                         ' + #13
            + '             and aa.SEQNO       = b.SEQNO                                                       ' + #13
            + '             and aa.REGDTE      = b.REGDTE                                                      ' + #13
            + '             and aa.ACCT_CD     = bb.ACCT_CD                                                    ' + #13
            + '             and ( bb.PASS_YN = ''Y'' or bb.LEASE_YN = ''Y'' or bb.RENT_YN = ''Y'') )           ' + #13
            + '  order by REGDTE, SEQNO                                                                        ';

         Parameters.ParamByName('iDEPT_CD').Value  := dblcombx_Dept.KeyValue; //작성부서
         Parameters.ParamByName('iCOST_UNT').Value := Edt_COSTUNT.Text; //신청부서
         Parameters.ParamByName('iSLP_CD').Value   := '2'; //지출결의

         // 회계처리단계
         case cbo_SlpActCd.ItemIndex of
            0 :
               begin                              // 부서결재
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '1';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '1';
               end;
            1 :
               begin                              // 예산반려
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '2';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '2';
               end;
            2 :
               begin                              // 회계반려
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '6';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '6';
               end;
            3 :
               begin                              // 회계처리
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '7';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '8';
               end;
            4 :
               begin                              // 전체
                  Parameters.ParamByName('iSLP_ACT_CD1').Value := '1';
                  Parameters.ParamByName('iSLP_ACT_CD2').Value := '8';
               end;
         end;                                     // case

         //등록일자
         if RBtnReg.Checked then
         begin
            Parameters.ParamByName('iREGDTE1').Value  := DateToStr2(Dtp_Start.Date);
            Parameters.ParamByName('iREGDTE2').Value  := DateToStr2(Dtp_End.Date);
            Parameters.ParamByName('iFIS_DTE1').Value := '0';
            Parameters.ParamByName('iFIS_DTE2').Value := '9';
         end
            //회계일자
         else
            if RBtnFis.Checked then
         begin
            Parameters.ParamByName('iREGDTE1').Value  := '0';
            Parameters.ParamByName('iREGDTE2').Value  := '9';
            Parameters.ParamByName('iFIS_DTE1').Value := DateToStr2(Dtp_Start.Date);
            Parameters.ParamByName('iFIS_DTE2').Value := DateToStr2(Dtp_End.Date);
         end;

         // 일련번호
         if Trim(Med_StNo.Text) = EmptyStr then
            Parameters.ParamByName('iSEQNO1').Value := '000'
         else
            Parameters.ParamByName('iSEQNO1').Value := Med_StNo.Text;
         if Trim(Med_EdNo.Text) = EmptyStr then
            Parameters.ParamByName('iSEQNO2').Value := '999'
         else
            Parameters.ParamByName('iSEQNO2').Value := Med_EdNo.Text;

         SQLWriter(CDSet3);
         Open;
         Last;
         EnableControls;
      end;
      sState := 'P';

      bbtn_BillManager.Enabled := (Self.CDSet3.RecordCount > 0);

      //2020.05.03  입금계좌등록
      btn_ACCOUNT.Enabled      := (Self.CDSet3.RecordCount > 0);
   finally
      HideWait;
      BitBtnDes.Enabled := True;
   end;
end;

procedure TGC8100S.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TDBEdit(Sender) = DBE_Vendor then
         DBLCBoxVC.KeyValue := DBE_Vendor.Text;

         // 2020.05.04 세미샘 요청....지출결의 입력시 거래처 선택하면 그 하단에 대표자명을 보여주면 좋겠다.
         DBLCBoxPRESI.KeyValue := DBE_Vendor.Text;

      if TDBEdit(Sender) = DBE_COMMENTS then
      begin
         sSEQNO := CDSet1.FieldByName('SEQNO').AsString;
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

procedure TGC8100S.Dbe_VendorChange(Sender : TObject);
begin
   if not CDSet1.Active then
      exit;
   DBLCBoxVC.KeyValue := Dbe_Vendor.Text;

   // 2020.05.04 세미샘 요청....지출결의 입력시 거래처 선택하면 그 하단에 대표자명을 보여주면 좋겠다.
   DBLCBoxPRESI.KeyValue := Dbe_Vendor.Text;
end;

procedure TGC8100S.DBLCBoxCU0Click(Sender : TObject);
begin
   Edt_IDept.Text := DBLCBoxCU0.KeyValue;
end;

procedure TGC8100S.DBLCBoxVCClick(Sender : TObject);
begin
   if not CDSet1.Active then
      exit;
   DBE_Vendor.Text := DBLCBoxVC.KeyValue;

   // 2020.05.04 세미샘 요청....지출결의 입력시 거래처 선택하면 그 하단에 대표자명을 보여주면 좋겠다.
   DBE_Vendor.Text := DBLCBoxVC.KeyValue;

   CDSet1.Edit;
   CDSet1.FieldByName('VENDOR').Value := DBLCBoxVC.KeyValue;

end;

procedure TGC8100S.Dtp_FisDteChange(Sender : TObject);
var
   sFIS_DTE : string;
begin
   if (not CDSet1.Active) then
      Exit;
   CDSet1.Edit;
   // 날짜가 수정됨
   Dtp_FisDte.Tag := 1;
   // 회계처리된 전표의 날짜는 수정할 수 없다.
   sFIS_DTE := CDSet1.FieldByName('FIS_DTE').AsString;
end;

procedure TGC8100S.Edt_IDeptChange(Sender : TObject);
begin
   DBLCBOXCU0.KeyValue := EDT_IDept.Text;
end;

procedure TGC8100S.DBGrid1CellClick(Column : TColumn);
begin
   if not CDSet1.Active then
      Exit;
   CheckACCT_CD(CDSet1.FieldByName('ACCT_CD').AsString);
end;

procedure TGC8100S.DBGrid1DrawColumnCell(Sender : TObject;
   const Rect : TRect; DataCol : Integer; Column : TColumn;
   State : TGridDrawState);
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

procedure TGC8100S.DBGrid1KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if (DBGrid1.SelectedIndex) < (DBGrid1.Columns.Count - 2) then
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1
      else
      begin
         if Pnl_DataArea.Enabled then
            Dtp_FisDte.SetFocus;
      end;
   end;
end;

// 차변금액의 합계를 구한다.

procedure TGC8100S.GetSlipSum(Sender : TObject);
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

   if CDSet1.State = dsBrowse then
   begin
      if CDSet1.RecordCount = 0 then
         Exit;

      CDSet1.AfterScroll := nil;
      CDset1.BeforePost  := nil;
      CDSet1.DisableControls;
      CDSet1.Filtered := False;
      fD_SUM := 0;
      fC_SUM := 0;

      fCASHD_SUM := 0;  // 2020.05.19 현금계정 합계용 변수...물품명세서 출력시 체크
      fCASHC_SUM := 0;  // 2020.05.19 현금계정 합계용 변수...물품명세서 출력시 체크

      CDSet1.First;
      while not CDSet1.EOF do
      begin
         if CDSet1.FieldByName('FLAG').AsString <> 'D' then
         begin
            fD_SUM := fD_SUM + CDSet1.FieldByName('D_MONY').AsFloat;
            fC_SUM := fC_SUM + CDSet1.FieldByName('C_MONY').AsFloat;

            // 2020.05.19 현금계정 합계용 변수...물품명세서 출력시 체크(세미샘 요청건)
            if CDSet1.FieldByName('ACCT_CD').AsString = '11113' then
            begin
               fCASHD_SUM := fCASHD_SUM + CDSet1.FieldByName('D_MONY').AsFloat;
               fCASHC_SUM := fCASHC_SUM + CDSet1.FieldByName('C_MONY').AsFloat;
            end;
            // 2020.05.19 현금계정 합계용 변수...물품명세서 출력시 체크(세미샘 요청건)            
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

      pnl_CASHDSum.Caption := FloatToStrF(fCASHD_SUM, ffCurrency, 15, 0);
      pnl_CASHCSum.Caption := FloatToStrF(fCASHC_SUM, ffCurrency, 15, 0);
   end;

   CDSet1.AfterScroll := CDset1AfterScroll;
   CDset1.BeforePost  := CDSet1BeforePost;
end;

// 계정체크

procedure TGC8100S.CheckACCT_CD(const sACCT_CD : string);
begin
   DBGrid1.Columns[5].ReadOnly := False;
   DBGrid1.Columns[6].ReadOnly := False;

   if sACCT_CD = EmptyStr then
   begin
      Label11.Enabled    := False;
      Dbe_Vendor.Enabled := False;
      DBLCBoxVC.Enabled  := False;
      Dbe_Vendor.Color   := $00DADADA;
      DBLCBoxVC.Color    := $00DADADA;
   end
   else
   begin
      with CDSetAC do
      begin
         // 거래처체크가 'Y'인 경우에만 거래처정보 입력 가능
         if FieldByName('VENDOR_YN').Value = 'Y' then
         begin
            Label11.Enabled    := True;
            Dbe_Vendor.Enabled := True;
            DBLCBoxVC.Enabled  := True;
            Dbe_Vendor.Color   := clWhite;
            DBLCBoxVC.Color    := clWhite;
         end
         else
         begin
            Label11.Enabled    := False;
            Dbe_Vendor.Text    := '';
            Dbe_Vendor.Enabled := False;
            DBLCBoxVC.Enabled  := False;
            Dbe_Vendor.Color   := $00DADADA;
            DBLCBoxVC.Color    := $00DADADA;
         end;
      end;
   end;
   if CDSetAC.FieldByName('NOFX_ACCT_YN').AsString <> 'Y' then
      Exit;
end;

procedure TGC8100S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action  := caFree;
   GC8100S := nil;
end;

procedure TGC8100S.FormCloseQuery(Sender : TObject; var CanClose : Boolean);
begin
   if not CDSet1.Active then
      Exit;

   if (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      case MessageDlg('ProgramID : ' + Self.Caption + Chr(13) +
         '변경된 내용을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
         mrYes :
            begin
               try
                  if not SettingCDMony then
                  begin
                     CanClose := False;
                     Exit;
                  end;

                  // 저장
                  BitBtnSavClick(nil);
                  // 오류체크
                  if (rv <= 0) then
                  begin
                     CanClose := False;
                     Exit;
                  end;

               finally
                  Timer1Timer(Sender);
               end;
            end;

         mrCancel :
            begin
               CanClose := False;
               Self.BringToFront;
               Self.SetFocus;
            end;
      end;
   end;
end;

procedure TGC8100S.DS3DataChange(Sender : TObject; Field : TField);
var
   lb_BudCheck : Boolean;
   lsKeyWord : string;
begin
   try
      fD_SUM  := 0;
      fC_SUM  := 0;
      fD_MONY := 0;
      fC_MONY := 0;

      fCASHD_SUM  := 0;
      fCASHC_SUM  := 0;

      if (CDSet3.Active) and (CDSet3.RecordCount = 0) then
      begin
         CheckEnabled('', True);
         fD_SUM := 0;
         fC_SUM := 0;

         fCASHD_SUM := 0;
         fCASHC_SUM := 0;
      end;

      // 신규등록일 경우엔 타입을 변경한다...
      if Sender = BitBtnReg then
      begin
         CDSet1.Active   := False;
         CDSet1.LockType := ltBatchOptimistic;
         DetailEnabledChange(Self, Pnl_DataArea, True);
      end
      else
      begin
         if (CDSet3.FieldByName('SLP_ACT_CD').Value < '7') and (CDSet3.FieldByName('SLP_ACT_CD').Value <> '3') then
         begin
            CDSet1.Active   := False;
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
         Filter := '';
         Sql.Clear;
         Sql.Text := 'select FIS_DTE,		            '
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
            + '       IsNull(rTrim(P_VENDOR_CD), '''') P_VENDOR_CD,                  '
            + '  		  ''U''  FLAG                   '
            + '  from GCPSLPFT                      ';

         // 신규등록일때 빈 쿼리를 열기 위함...
         if Sender = BitBtnReg then
         begin
            SQL.Text := SQL.Text + ' where REGDTE  = ''99999999'' ';
         end
         else
         begin
            SQL.Text := SQL.Text + ' where REGDTE  = ''' + CDSet3.FieldByName('REGDTE').AsString + ''' '
                               + '   and	SLP_CD   = ''2'' '
                               + '   and	SEQNO    = ''' + CDSet3.FieldByName('SEQNO').AsString   + ''' '
                               + '   and  FIS_DTE  = ''' + CDSet3.FieldByName('FIS_DTE').AsString + ''' '
                               + '   and	DEPT_CD  = ''' + CDSet3.FieldByName('DEPT_CD').AsString + ''' ';
         end;
         SQL.Text := SQL.Text + ' order by FIS_DTE, SLP_CD, SEQNO, ROWNO, HOSPI';
         SQLWriter(CDSet1);
         Active := True;
      end;

      // 전표번호,등록일자
      CDSet1.Last;
      iLastRowNo := CDSet1.FieldByName('ROWNO').AsInteger;
      sSEQNO     := CDSet1.FieldByName('SEQNO').AsString;
      sREGDTE    := CDSet1.FieldByName('REGDTE').AsString;
      if sSEQNO = EmptyStr then
         sSEQNO := '000';
      PnlSEQNO.Caption := sSEQNO;

      CDSet1.First;

      CDSet1.EnableControls;

      // 최근의 입력했던 값을 저장한다.
      sTITLE      := CDSet1.FieldByName('TITLE').AsString;
      sVENDOR     := CDSet1.FieldByName('VENDOR').AsString;
      sCOMMENTS   := CDSet1.FieldByName('COMMENTS').AsString;
      sBIL_CD     := CDSet1.FieldByName('BIL_CD').AsString;
      sCHECKNO    := CDSet1.FieldByName('CHECK_NO').AsString;
      sDET_REQ_NO := CDSet1.FieldByName('DET_REQ_NO').AsString;
      sCOST_UNT   := CDSet1.FieldByName('COST_UNT').AsString;
      sHOSPI      := CDSet1.FieldByName('HOSPI').AsString;

      with qry_BudCheck do
      begin
         Close;
         try
            // 조회건에 대해 선택된 전표가 예산 합의 계정이 포함된 전표인지 확인한다.
            Sql.Clear;
            Sql.Text := ' SELECT COUNT(*) AS CNT        '
                      + ' FROM GCPSLPFT A, GCCACCTT C   '
                      + ' WHERE A.ACCT_CD = C.ACCT_CD   '
                      + '   AND C.BUD_AGRE_YN = ''Y''   '
                      + '   AND A.REGDTE  = ''' + CDSet3.FieldByName('REGDTE').AsString  + ''' '
                      + '   AND A.SLP_CD  = ''2'' '
                      + '   AND A.SEQNO   = ''' + CDSet3.FieldByName('SEQNO').AsString   + ''' '
                      + '   AND A.FIS_DTE = ''' + CDSet3.FieldByName('FIS_DTE').AsString + ''' '
                      + '   AND A.DEPT_CD = ''' + CDSet3.FieldByName('DEPT_CD').AsString + ''' ';
            Open;

            lb_BudCheck := not (FieldByName('CNT').AsInteger > 0);

         finally
            Close;
         end;

      end;

      // 회계처리단계에 따른 처리
      CheckEnabled(CDSet3.FieldByName('SLP_ACT_CD').AsString, lb_BudCheck);

      if CDSet1.FieldByName('REGDTE').AsString <> '' then
      begin
         sREGDTE           := CDSet1.FieldByName('REGDTE').AsString;
         St_RegDte.Caption := Copy(sREGDTE, 1, 4) + '-' + Copy(sREGDTE, 5, 2) + '-' + Copy(sREGDTE, 7, 2);
      end
      else
         St_RegDte.Caption := gSysDate_1;

      //회계일자
      if (CDSet3.FieldByName('FIS_DTE').AsString <> '') then
         Dtp_FisDte.Date := StrToDate2(CDSet3.FieldByName('FIS_DTE').AsString);

      ManagementItemSeting(CDSet1.FieldByName('BIL_CD').AsString);

      //차변금액의 합계를 구하는 루틴.
      GetSlipSum(Sender);

   finally
      Screen.Cursor := crDefault;

      lsKeyWord := CDSet3.FieldByName('REGDTE').AsString + '-'
                 + CDSet3.FieldByName('SLP_CD').AsString + '-'
                 + CDSet3.FieldByName('SEQNO').AsString;

      cbx_AttachDocs.Checked := GCCmnDMS.isAttachDocExists(VarToStr(DBLC_IHospi.KeyValue), lsKeyWord);

   end;
end;

// 회계처리단계에 따른 처리
procedure TGC8100S.CheckEnabled(wSlpActCd : string; wBudCheck : Boolean);
var
   Enabled : Boolean;
begin
   if (wSlpActCd < '7') and (wSlpActCd <> '3') then
      Enabled := True
   else
      Enabled := False;

   // 회계반려 상태이지만 예산합의 번호가 있는 자료는 수정불가!!!
   if Enabled then
      if wSlpActCd = '6' then
         Enabled := wBudCheck;

   BitBtnAllDel.Enabled := Enabled;
   BitBtnNew.Enabled    := Enabled;
   BitBtnDel.Enabled    := Enabled;
   BitBtnSav.Enabled    := Enabled;
   pnl_DataArea.Enabled := Enabled;
end;

procedure TGC8100S.CDSet3CalcFields(DataSet : TDataSet);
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
   CDSet3.FieldByName('c_DEPT').AsString    := CDSet3.FieldByName('LuDEPT_CD').AsString;

   CDSet3.FieldByName('c_SheetNo').AsString := CDSet3.FieldByName('FIS_DTE').AsString + '-' +
                                               '2' + '-' +
                                               CDSet3.FieldByName('BIL_NO').AsString;
end;

procedure TGC8100S.CDSet1BeforePost(DataSet : TDataSet);
begin
     if (CDSet1.Tag = 1) or (CDSet1.FieldByName('FLAG').AsString = 'D') then
        Exit;

     if (Edt_Dept.Text = '') or (dblcombx_Dept.KeyValue = null) then begin
        MessageDlgTimer('작성부서를 입력하십시요.');
        Edt_Dept.SetFocus;
        Abort;
     end;

     if CDSet1.FieldByName('DEPT_CD').AsString = EmptyStr then begin
        MessageDlgTimer('작성부서를 입력하십시요.');
        DBE_DeptCd.SetFocus;
        Abort;
     end;

     if CDSet1.FieldByName('ACCT_CD').AsString = EmptyStr then begin
        MessageDlgTimer('계정과목을 입력하십시요.');
        DBGrid1.SelectedIndex := 2;
        DBGrid1.SetFocus;
        Abort;
     end;


     //품명 입력여부 확인
     if CDSet1.FieldByName('TITLE').AsString = EmptyStr then begin
        MessageDlgTimer('품명을 입력하십시요.');
        DBGrid1.SelectedIndex := 4;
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

     // 차변금액과 대변금액이 모두 있을때
     if (CDSet1.FieldByName('C_MONY').AsFloat > 0) and
        (CDSet1.FieldByName('D_MONY').AsFloat > 0) then
     begin
        MessageDlg('차변금액과 대변금액은 동시에 입력할 수 없습니다.', mtInformation, [mbOK], 0);
        DBGrid1.SelectedIndex := 6;
        DBGrid1.SetFocus;
        Abort;
     end;

     //신청부서 입력여부 확인
     if (CDSet1.FieldByName('COST_UNT').AsString = '') or (DBLCBoxCU0.Text = '') then begin
        MessageDlgTimer('신청부서를 입력하십시요.');
        Edt_IDept.SetFocus;
        Abort;
     end;

   {//2017.05.29
    // 신청부서와 그에 해당하는 사업장을 체크한다.
     if CDSet1.FieldByName('HOSPI').AsString <> CDSet1.FieldByName('LuHOSPI1').AsString then begin
        MessageDlg('신청부서에 해당하는 사업장이 아닙니다.', mtInformation, [mbOK], 0);
        Abort;
     end;
    }

     if RBtn1.checked then
     begin
        if (Dbe_Vendor.Text = '') or (DBLCBoxVC.Text = '') then begin
           MessageDlgTimer('상대처를 선택 입력하십시요.');
           Dbe_Vendor.SetFocus;
           Abort;
        end
        else
        if Dbe_comments.Text = EmptyStr then begin
             MessageDlgTimer('대표자명이나 지출수령자를 등록하십시요.');
             Dbe_comments.SetFocus;
             Abort;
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
        else if Dbe_comments.Text = EmptyStr then
        begin
             MessageDlgTimer('지출금액 수령자를 등록하십시요.');
             Dbe_comments.SetFocus;
             Abort;
        end
     end;

     if RBtn3.checked then begin
        if Dbe_comments.Text = EmptyStr then begin
           MessageDlgTimer('개인 수령자를 등록하십시요.');
           Dbe_comments.SetFocus;
           Abort;
        end
     end;

     if RBtn4.checked then begin
        if Dbe_comments.Text = EmptyStr then begin
           MessageDlgTimer('개인 수령자를 등록하십시요.');
           Dbe_comments.SetFocus;
           Abort;
        end
     end;

     if (RBtn2.Checked) and (Length(DBE_Vendor.Text) > 5) then begin
        MessageDlg('부서로 등록시에는 부서코드 5자리만 입력이 가능합니다.', mtInformation, [mbOK], 0);
        DBE_Vendor.SetFocus;
        DBE_Vendor.SelectAll;
        Abort;
     end;

     //행번호
     if CDSet1.FieldByName('ROWNO').AsString = EmptyStr then
     begin
        CDSet1.FieldByName('ROWNO').ReadOnly := False;
        iLastRowNo := iLastRowNo + 1;
        DataSet.FieldByName('ROWNO').Value   := iLastRowNo;
        CDSet1.FieldByName('ROWNO').ReadOnly := False;
     end;

     CDSet1.FieldByName('DEPT_CD').Value := dblcombx_Dept.KeyValue; // 작성부서

     CDSet1.FieldByName('FIS_DTE').Value := DateToStr2(Dtp_FisDte.Date);
     CDSet1.FieldByName('OCC_DTE').Value := CDSet1.FieldByName('FIS_DTE').Value;
     CDSet1.FieldByName('REGDTE').Value  := sREGDTE;

     // 자금코드를 계정코드로 한다.
     CDSet1.FieldByName('FUNDS_CD').AsString := CDSet1.FieldByName('ACCT_CD').AsString;

     if CDSet1.FieldByName('FLAG').AsString = EmptyStr then
        CDSet1.FieldByName('FLAG').AsString  := 'U';
     if CDSet1.FieldByName('D_MONY').AsString = EmptyStr then
        CDSet1.FieldByName('D_MONY').Value   := 0;
     if CDSet1.FieldByName('C_MONY').AsString = EmptyStr then
        CDSet1.FieldByName('C_MONY').Value   := 0;

     // 상대처, 은행코드, 거래처, 개인 한다.
     if RBtn1.Checked then
        CDSet1.FieldByName('BIL_CD').Value   := '1'
     else if RBtn2.Checked then
          CDSet1.FieldByName('BIL_CD').Value := '2'
     else if RBtn3.Checked then
          CDSet1.FieldByName('BIL_CD').Value := '3'
     else if RBtn4.Checked then
          CDSet1.FieldByName('BIL_CD').Value := '5';

     // 당좌계정(1112)이나 보통예금계정(1113)인 경우 예금처리를 하기 위함.
     if (CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD) or
        (CDSet1.FieldByName('ACCT_CD').AsString = '11111') then
     begin
        CDSet1.FieldByName('SVG_TRS_CD').Value := '1'; // 지출이니 '인출'로 세팅한다. (2004-09-03)
     end;

     // 첫번째 행의 품명과 상대처를 저장한다.
     if (CDSet1.RecNo = 1) or (CDSet1.RecNo = -1) then begin
        sCOST_UNT   := CDSet1.FieldByName('COST_UNT').AsString;
        sTITLE      := CDSet1.FieldByName('TITLE').AsString;
        sVENDOR     := CDSet1.FieldByName('VENDOR').AsString;
        sCOMMENTS   := CDSet1.FieldByName('COMMENTS').AsString;
        sBIL_CD     := CDSet1.FieldByName('BIL_CD').AsString;
        sDET_REQ_NO := CDSet1.FieldByName('DET_REQ_NO').AsString;
        sCHECKNO    := CDSet1.FieldByName('CHECK_NO').AsString;
        sHOSPI      := CDSet1.FieldByName('HOSPI').AsString;
     end
     else begin
          sCOST_UNT := CDSet1.FieldByName('COST_UNT').AsString;
     end;

     // 2건이상입력시 보통예금의 적요란은 맨처음 적요란 + '외 건' 으로 표시
     if (CDSet1.FieldByName('ACCT_CD').AsSTring = gsSUACCT_CD) and (CDSet1.RecordCount > 1) then
        CDSet1.FieldByName('TITLE').Value := sTitle + '외 ' + IntToStr(CDSet1.RecordCount - 1) + '건';
end;

procedure TGC8100S.CDSet1CalcFields(DataSet : TDataSet);
var
   ldMoney : double;
   lsACCTCD, lsCOSTUNT : string;
begin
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
        lsACCTCD  := CDSet1.FieldByName('ACCT_CD').AsString;
        lsCOSTUNT := CDSet1.FieldByName('COST_UNT').AsString;

        if RzCheckBox1.Checked then
            ldMoney := GCCmnDMS.getBudReminiderMoney_PAST(lsCOSTUNT, lsACCTCD, '2', FormatDateTime('YYYYMMDD', Dtp_FisDte.Date))
        else
            if Copy(lsACCTCD, 1, 1) = '1' then  //2024.07.18  계정코드 배정잔액 안나오는 현상 수정 - 총무팀 권민정 선생님 요청
            ldMoney := GCCmnDMS.getBudReminiderMoney(lsCOSTUNT, lsACCTCD, '4')
          else
            ldMoney := GCCmnDMS.getBudReminiderMoney(lsCOSTUNT, lsACCTCD, '2');

        CDSet1.FieldByName('BUD_Money').Value := ldMoney;
     except
     end;
end;

procedure TGC8100S.DS1DataChange(Sender : TObject; Field : TField);
begin
   if Field = nil then
      Exit;

   if (Field = CDSet1D_MONY) then
      fD_MONY := CDSet1.FieldByName('D_MONY').AsFloat;

   // 대변금액 저장
   if (Field = CDSet1C_MONY) then
      fC_MONY := CDSet1.FieldByName('C_MONY').AsFloat;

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
      CheckACCT_CD(CDSet1.FieldByName('ACCT_CD').AsString);
   end;

   // 회계처리된 전표이고 기업자유예금계정인 경우 자료를 수정할 수 없다.
   if CDSet3.Active then
   begin
      if (CDSet3.FieldByName('SLP_ACT_CD').AsString < '7') and
         (CDSet3.FieldByName('SLP_ACT_CD').AsString <> '3') then
      begin
         if (CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD) and
            (CDSet1.FieldByName('FLAG').AsString = '') then
         begin
            CDSet1.LockType      := ltReadOnly;
            Pnl_DataArea.Enabled := False;
         end
         else
         begin
            CDSet1.LockType      := ltBatchOptimistic;
            Pnl_DataArea.Enabled := True;
         end;
      end;
   end;

end;

procedure TGC8100S.Timer1Timer(Sender : TObject);
begin
   HideWait;
   Timer1.Enabled := False;
end;

procedure TGC8100S.RBtn1Click(Sender : TObject);
begin
   DBE_Vendor.Text      := '';
   DBLCBoxVC.ListSource := nil;
   DBLCBoxVC.KeyField   := '';
   DBLCBoxVC.ListField  := '';
   CDSet1.FieldByName('VENDOR').EditMask := '';
   DBE_Vendor.MaxLength := 0;

   if TRadioButton(Sender) = RBtn1 then
   begin
      DBLCBoxVC.ListSource := DSVC;
      DBLCBoxVC.KeyField   := 'BIZSNO';
      DBLCBoxVC.ListField  := 'VENDOR_NM';
      CDSet1.FieldByName('VENDOR').EditMask := '999-99-99999;0;';
      label11.caption      := '거  래  처';

      // 2020.05.04 세미샘 요청....지출결의 입력시 거래처 선택하면 그 하단에 대표자명을 보여주면 좋겠다.
      DBLCBoxPRESI.ListSource := DSVC;
      DBLCBoxPRESI.KeyField   := 'BIZSNO';
      DBLCBoxPRESI.ListField  := 'PRESI';
   end
      // 상대처인 부서도 '책임회계단위'로만 입력되게 수정함 (2005-01-10)
   else
      if TRadioButton(Sender) = RBtn2 then
   begin
      DBLCBoxVC.ListSource := GCCmnDMS.DSCU1;
      DBLCBoxVC.KeyField   := 'DEPT_CD';
      DBLCBoxVC.ListField  := 'DEPT_NM';
      DBE_Vendor.MaxLength := 5;
      label11.caption      := '부      서';
   end
   else
      if TRadioButton(Sender) = RBtn3 then
   begin
      label11.caption := '기      타';
   end
   else
      if TRadioButton(Sender) = RBtn4 then
   begin
      label11.caption := '개      인';
   end;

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

procedure TGC8100S.CDSet1AfterScroll(DataSet : TDataSet);
begin
   // 부서, 거래처, 개인, 기타를 표시한다.
   ManagementItemSeting(DataSet.FieldByName('BIL_CD').AsString);
end;

procedure TGC8100S.DBGrid1ColExit(Sender : TObject);

begin
   // 기업자유예금계정 및 전도금 계정 체크
   if (DBGrid1.SelectedIndex = 2) or (DBGrid1.SelectedIndex = 3) then
   begin
      // 계정코드 선택시 레코드 삭제되는거 막기위함..
      if (CDSet1.State in [dsEdit, dsInsert]) and (CDSet1.FieldByName('ACCT_CD').AsString = gsGIACCT_CD) then
      begin
         MessageDlgTimer('보통예금계정은 자동으로 입력이되므로' + Chr(13) +
                         '입력하실 필요가 없습니다.', mtInformation, [mbOK], 0);
         CDSet1.FieldByName('ACCT_CD').AsString := '';
         Pnl_DataArea.Enabled  := True;
         DBGrid1.SelectedIndex := 3;
         DBGrid1.SelectedIndex := 2;
         DBGrid1.SetFocus;
         Abort;
      end
      else
         DBGrid1.SelectedIndex := DBGrid1.SelectedIndex + 1;
   end;

end;

procedure TGC8100S.dblcombx_DeptClick(Sender : TObject);
begin
   Edt_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC8100S.Edt_DeptChange(Sender : TObject);
begin
   dblcombx_Dept.KeyValue := Edt_Dept.Text;

   DBE_DeptCd.Text     := Edt_Dept.Text;
   DBLCDeptCd.KeyValue := DBE_DeptCd.Text;
   Edt_IDept.Text      := '';
end;

procedure TGC8100S.Dtp_StartChange(Sender : TObject);
begin
     // 시작일이 종료일보다 클 경우만 종료일을 시작일로 변경한다.
   if Dtp_Start.Date > Dtp_End.Date then
      Dtp_End.Date := Dtp_Start.Date;
end;

procedure TGC8100S.CDSet1AfterClose(DataSet : TDataSet);
begin
   PnlSEQNO.Caption := '000';
   Pnl_DSum.Caption := '';
   Pnl_CSum.Caption := '';
end;

procedure TGC8100S.BitBtn1Click(Sender : TObject);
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
         if GC9001S.CDSet_Acct.FieldByName('ACCT_CD').AsString = gsGIACCT_CD then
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

procedure TGC8100S.BitBtnDesClick(Sender : TObject);
var
   sFIS_DTE : string;
   sSLP_CD  : string;
   sSEQNO   : string;
   sHOSPI   : string;
   sDEPT_CD : string;
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
   begin
      MessageDlgTimer('조회 버튼을 클릭 하신후 선택하십시요.!');
      Abort;
   end;

   GC8700S  := TGC8700S.Create(Self);
   sFIS_DTE := CDSet1.FieldByName('REGDTE').AsString;
   sSLP_CD  := CDSet1.FieldByName('SLP_CD').AsString;
   sSEQNO   := CDSet1.FieldByName('SEQNO').AsString;
   sDEPT_CD := CDSet1.FieldByName('DEPT_CD').AsString;
   sHOSPI   := CDSet1.FieldByName('HOSPI').AsString;

   GC8700S.PnlSEQNO.Caption := sSEQNO;
   GC8700S.edt_dept.Text    := sDEPT_CD;
   GC8700S.Dtp_Start.Date   := StrToDate2(sFIS_DTE);
   GC8700S.Dtp_End.Date     := StrToDate2(sFIS_DTE);
   GC8700S.Med_StNo.Text    := sSEQNO;
   GC8700S.Med_EdNo.Text    := sSEQNO;
   GC8700S.fSLP_CD          := sSLP_CD;
   GC8700S.BitBtnSelClick(nil);

   if GC8700S.CDSet1.RecordCount = 0 then
   begin
      GC8700S.BitBtnRegClick(Sender);
      GC8700S.Dtp_FisDte.Date := StrToDate2(sFIS_DTE);
      GC8700S.CDSet1.FieldByName('DEPT_CD').Value := sDEPT_CD;
      GC8700S.CDSet1.FieldByName('SEQNO').Value   := sSEQNO;
      GC8700S.CDSet1.FieldByName('HOSPI').Value   := sHOSPI;
      GC8700S.CDSet1.FieldByName('SLP_CD').Value  := sSLP_CD;
   end;
end;

procedure TGC8100S.CDSet1AfterOpen(DataSet : TDataSet);
begin
   sState := 'P';

   if CDSet1.RecordCount = 0 then
      Exit;
end;

procedure TGC8100S.CDSet1BeforeClose(DataSet : TDataSet);
begin
   CDSet1.DisableControls;
   CDSet1.Filtered := FALSE;
   CDSet1.Filtered := TRUE;
   CDSet1.EnableControls;
end;

procedure TGC8100S.FormCreate(Sender : TObject);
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

   // 신청부서를 전체 책임회계단위로 선택할 수 있게 수정 (2005-01-04)
   CDSetCU.Clone(GCCmnDMS.CDSetCU1);
   //거래처
   CDSetVC.Clone(GCCmnDMS.CDSetVC);
end;

procedure TGC8100S.CDSet1NewRecord(DataSet : TDataSet);
begin
   fD_MONY := 0;
   fC_MONY := 0;
   CDSet1.FieldByName('FLAG').AsString      := 'I';
   CDSet1.FieldByName('HOSPI').Value        := sHOSPI;   // 사업장구분
   CDSet1.FieldByName('COST_UNT').Value     := sCOST_UNT; // 신청부서
   CDSet1.FieldByName('DEPT_CD').Value      := dblcombx_Dept.KeyValue; // 작성부서
   CDSet1.FieldByName('FUNDS_KND_CD').Value := '1'; // 자금종류.
   CDSet1.FieldByName('TITLE').Value        := sTitle;
   CDSet1.FieldByName('COMMENTS').Value     := sCOMMENTS;
   CDSet1.FieldByName('DET_REQ_NO').Value   := sDET_REQ_NO;
   CDSet1.FieldByName('FIS_DTE').Value      := DateToStr2(Dtp_FisDte.Date); //회계일자
   CDSet1.FieldByName('SEQNO').Value        := sSEQNO;
   CDSet1.FieldByName('VENDOR').Value       := sVENDOR;
   CDSet1.FieldByName('BIL_CD').Value       := sBIL_CD;
   CDSet1.FieldByName('CHECK_NO').Value     := sCHECKNO;
   CDSet1.FieldByName('SLP_CD').Value       := '2';
   CDSet1.FieldByName('REGDTE').Value       := sRegDte;
   CDSet1.FieldByName('SLP_ACT_CD').Value   := '1';
   CDSet1.FieldByName('P_VENDOR_CD').Value  := '';
   CDSet1.FieldByName('EXC_RAT').Value      := 0;

   DBGrid1.SelectedIndex := 2;
end;

procedure TGC8100S.DBGrid1EditButtonClick(Sender : TObject);
begin
   BitBtn1Click(Sender);
end;

procedure TGC8100S.Edt_COSTUNTChange(Sender : TObject);
begin
   DBLCCU.KeyValue := Edt_CostUnt.Text;
end;

procedure TGC8100S.DBLCCUClick(Sender : TObject);
begin
   Edt_CostUnt.Text := DBLCCU.KeyValue;
end;

procedure TGC8100S.bbtn_BillManagerClick(Sender : TObject);
var
   lsKeyWord : string;
begin
   if not Assigned(GC8100S2) then
      GC8100S2 := TGC8100S2.Create(Self);

   GC8100S2.FHOSPI := VarToStr(DBLC_IHospi.KeyValue);

   // 결의요청서번호
   GC8100S2.FREQ_NO := Trim(CDSet3.FieldByName('c_SheetNo').AsString);

   // 등록번호
   GC8100S2.FREG_NO := Trim(CDSet3.FieldByName('REGDTE').AsString) + '-'
                     + Trim(CDSet3.FieldByName('SLP_CD').AsString) + '-'
                     + Trim(CDSet3.FieldByName('SEQNO').AsString);

   GC8100S2.FSLP_ACT_CD := Self.CDSet3.FieldByName('SLP_ACT_CD').AsString;

   GC8100S2.ShowModal;

   lsKeyWord :=  CDSet3.FieldByName('REGDTE').AsString + '-'
               + CDSet3.FieldByName('SLP_CD').AsString + '-'
               + CDSet3.FieldByName('SEQNO').AsString;

   cbx_AttachDocs.Checked := GCCmnDMS.isAttachDocExists(VarToStr(DBLC_IHospi.KeyValue), lsKeyWord);
end;

procedure TGC8100S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(Dtp_Start, Dtp_End);
end;

{
procedure TGC8100S.bbtn_TempSaveClick(Sender : TObject);
begin
   if CDSet1.Active and (CDSet1.RecordCount > 0) then
   begin
      GCCmnDMS.TemporarySave(CDSet1);
   end
   else
   begin
      if not CDSet1.Active then
         BitBtnReg.Click;

      TemporaryLoad(CDSet1);

      GetSlipSum(TObject(CDSet1));
   end;
end;
}
procedure TGC8100S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC8100S.btn_ACCOUNTClick(Sender: TObject);
var
   lsKeyWord : string;
begin
   if not Assigned(GC8100S2N) then
      GC8100S2N := TGC8100S2N.Create(Self);

   GC8100S2N.FHOSPI := VarToStr(DBLC_IHospi.KeyValue);

   // 결의요청서번호
   GC8100S2N.FREQ_NO := Trim(CDSet3.FieldByName('c_SheetNo').AsString);

   // 등록번호
   GC8100S2N.FREG_NO := Trim(CDSet3.FieldByName('REGDTE').AsString) + '-'
                      + Trim(CDSet3.FieldByName('SLP_CD').AsString) + '-'
                      + Trim(CDSet3.FieldByName('SEQNO').AsString)  ;

   GC8100S2N.FSLP_ACT_CD := Self.CDSet3.FieldByName('SLP_ACT_CD').AsString;

   GC8100S2N.ShowModal;

   lsKeyWord :=  CDSet3.FieldByName('REGDTE').AsString + '-'
               + CDSet3.FieldByName('SLP_CD').AsString + '-'
               + CDSet3.FieldByName('SEQNO').AsString  ;

   cbx_AttachDocs.Checked := GCCmnDMS.isAttachDocExists(VarToStr(DBLC_IHospi.KeyValue), lsKeyWord);
end;

end.

