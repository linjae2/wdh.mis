unit GC8399T;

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
   ComCtrls,
   Grids,
   StdCtrls,
   ExtCtrls,
   Buttons,
   Menus,
   ToolWin,
   DB,
   ADODB,
   DBGrids,
   Mask,
   DBCtrls,
   QuickRpt,
   QRCtrls;

type
   TGC8399S = class(TForm)
      Panel1: TPanel;
      qry_CreditCard: TADOQuery;
      StringField13: TStringField;
      StringField14: TStringField;
      IntegerField2: TIntegerField;
      StringField15: TStringField;
      StringField16: TStringField;
      StringField17: TStringField;
      StringField18: TStringField;
      StringField19: TStringField;
      BCDField4: TBCDField;
      StringField24: TStringField;
      ds_CreditCard: TDataSource;
      qry_CreditCardREMARK: TStringField;
      qry_CreditCardTAX: TBCDField;
      qry_CreditCardSUMMONEY: TBCDField;
      qryHelp: TADOQuery;
      dsHelp: TDataSource;
      qryHelpCODE: TStringField;
      qryHelpNAME: TStringField;
      Panel2: TPanel;
      Panel3: TPanel;
      Panel9: TPanel;
      pl_ActionButtons: TPanel;
      bbtn_Append: TBitBtn;
      bbtn_Save: TBitBtn;
      bbtn_Delete: TBitBtn;
      bbtn_Exit: TBitBtn;
      Panel4: TPanel;
      Panel5: TPanel;
      Panel11: TPanel;
      Label5: TLabel;
      DBLCBox06: TDBLookupComboBox;
      Label6: TLabel;
      Edt_Dept: TEdit;
      DBLCBoxCU: TDBLookupComboBox;
      BitBtn1: TBitBtn;
      Label10: TLabel;
      Label24: TLabel;
      Med_SNo: TMaskEdit;
      MEd_ENo: TMaskEdit;
      Label30: TLabel;
      DTPR1: TDateTimePicker;
      DTPR2: TDateTimePicker;
      bbtnDateSelector: TBitBtn;
      Label4: TLabel;
      dsSlipData: TDataSource;
      qrySlipData: TADOQuery;
      qrySlipDataSLP_ACT_CD: TStringField;
      qrySlipDataLuSAC: TStringField;
      qrySlipDataCaSAC: TStringField;
      qrySlipDataFIS_DTE: TStringField;
      qrySlipDataSLP_CD: TStringField;
      qrySlipDataLuSLP_CD: TStringField;
      qrySlipDataFUNDS_KND_CD: TStringField;
      qrySlipDataLuFKC: TStringField;
      qrySlipDataTITLE: TStringField;
      qrySlipDataD_SUM: TFloatField;
      qrySlipDataC_SUM: TFloatField;
      qrySlipDataREGDTE: TStringField;
      qrySlipDataSEQNO: TStringField;
      qrySlipDatac_MONEY: TStringField;
      qrySlipDatac_TITLE: TStringField;
      qrySlipDatac_DEPT: TStringField;
      qrySlipDataVENDOR_NM: TStringField;
      qrySlipDataPRESI: TStringField;
      qrySlipDatac_SheetNo: TStringField;
      qrySlipDataVENDOR: TStringField;
      qrySlipDataDEPT_CD: TStringField;
      qrySlipDataLuDEPT_CD: TStringField;
      qrySlipDataEXENM: TStringField;
      qrySlipDataCaExeNM: TStringField;
      qrySlipDataGUBUN: TStringField;
      qrySlipDataGUBUN1: TStringField;
      qrySlipDataBUD_SEQNO: TIntegerField;
      qrySlipDataBIL_NO: TStringField;
      DBGrid3: TDBGrid;
      bbt_print1: TBitBtn;
      bbt_Excel: TBitBtn;
      BitBtnNot: TBitBtn;
      BitBtnSel: TBitBtn;
      pl_CreditCard: TPanel;
      dbg_CreditCard: TDBGrid;
      pl_CodeHelp: TPanel;
      dbg_Help: TDBGrid;
      mc_Date: TMonthCalendar;
      Panel8: TPanel;
    lb_HEAD: TLabel;
      Label8: TLabel;
      DBLCBox07: TDBLookupComboBox;
      qry_CreditCardHOSPI: TStringField;
      qrySlipDataHOSPI: TStringField;
      qry_CreditCardSLP_ACT_CD: TStringField;
      qrySlipDataREQ_NO: TStringField;
      qry_CreditCardREG_NO: TStringField;
      Splitter1: TSplitter;
    rb_CreditCard: TRadioButton;
    rb_CashCard: TRadioButton;
    qry_CashCard: TADOQuery;
    StringField6: TStringField;
    StringField8: TStringField;
    IntegerField3: TIntegerField;
    StringField9: TStringField;
    StringField10: TStringField;
    StringField11: TStringField;
    StringField20: TStringField;
    StringField21: TStringField;
    BCDField2: TBCDField;
    StringField22: TStringField;
    StringField23: TStringField;
    BCDField3: TBCDField;
    BCDField5: TBCDField;
    StringField25: TStringField;
    StringField26: TStringField;
    StringField27: TStringField;
    StringField28: TStringField;
    StringField29: TStringField;
    ds_CashCard: TDataSource;
    dbg_CashCard: TDBGrid;
    qryHelp_cash: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    dsHelp_cash: TDataSource;
    pl_CodeHelp_cash: TPanel;
    dbg_Help_cash: TDBGrid;
    mc_Date_cash: TMonthCalendar;
    rb_ACCOUNT: TRadioButton;
    qry_BNK_ID: TADOQuery;
    StringField3: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    StringField5: TStringField;
    StringField7: TStringField;
    StringField12: TStringField;
    StringField30: TStringField;
    StringField31: TStringField;
    BCDField1: TBCDField;
    StringField32: TStringField;
    StringField33: TStringField;
    BCDField6: TBCDField;
    BCDField7: TBCDField;
    StringField34: TStringField;
    StringField35: TStringField;
    StringField36: TStringField;
    StringField37: TStringField;
    StringField38: TStringField;
    qry_BNK_IDBNK_CD: TStringField;
    qry_BNK_IDBNK_NM: TStringField;
    qry_BNK_IDSVG_OWNR: TStringField;
    ds_BNK_ID: TDataSource;
    dbg_BNK_ID: TDBGrid;
      procedure FormCreate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure bbtn_ExitClick(Sender: TObject);
      procedure bbtn_AppendClick(Sender: TObject);
      procedure qry_TaxNewRecord(DataSet: TDataSet);
      procedure qry_TaxAfterEdit(DataSet: TDataSet);
      procedure bbtn_DeleteClick(Sender: TObject);
      procedure bbtn_SaveClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure DBGridEditButtonClick(Sender: TObject);
      procedure DBGridNextColumn(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure mc_DateDblClick(Sender: TObject);
      procedure DBGridSortOfColumn(Column: TColumn);
      procedure dbg_BillColExit(Sender: TObject);
      procedure dbg_HelpDblClick(Sender: TObject);
      procedure dbg_HelpKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbg_HelpExit(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure qrySlipDataCalcFields(DataSet: TDataSet);
      procedure DBGrid3DblClick(Sender: TObject);
      procedure BitBtnNotClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure bbt_print1Click(Sender: TObject);
      procedure DBLCBoxCUKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBLCBox07KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
    procedure rb_CreditCardClick(Sender: TObject);
    procedure dbg_CashCardEditButtonClick(Sender: TObject);
    procedure mc_Date_cashDblClick(Sender: TObject);
    procedure dbg_Help_cashDblClick(Sender: TObject);
    procedure dbg_Help_cashKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbg_CreditCardColExit(Sender: TObject);
    procedure dbg_CashCardColExit(Sender: TObject);
    procedure DBGrid3CellClick(Column: TColumn);
   private
      { Private declarations }
      FFieldName: string;
      isEditing: Boolean;

      procedure DataRefresh;
      procedure AllDelete(AttachDocKind: integer);
   public
      { Public declarations }
      FREG_NO, FREQ_NO, FHOSPI: string;           // 지출결의 요청서 번호.
      FSLP_ACT_CD: string;                        // 회계처리단계
   end;

var
   GC8399S: TGC8399S;

implementation
uses
   GCCMNDMT,
   mUtils,
   GCCommon,
   GC9003T,
   GC8300T1, GC8300CT, GC8300T2M;

{$R *.dfm}

procedure TGC8399S.FormCreate(Sender: TObject);
begin

   // 공통코드오픈
   with GCCmnDMS do
   begin
      //부서코드
      CDSetCU.Close;
      CDSetCU.Open;

      // 전표구분코드
      CDSet06.Close;
      CDSet06.Open;

      // 사업장코드
      CDSet07.Close;
      CDSet07.Open;
   end;

   DBLCBox07.KeyValue := '1';

end;

procedure TGC8399S.AllDelete(AttachDocKind: integer);
var
   DataSet: TDataSet;
   ADOQry: TADOQuery;
begin
   ADOQry := TADOQuery.Create(Self);
   try
      ADOQry.Connection := GCCmnDMS.ADOConnection1;

      ADOQry.SQL.Clear;

      ADOQry.SQL.Text := ' DELETE FROM GCATCHDC '
         + ' WHERE '
         + ' REQ_NO = ' + QuotedStr(self.FREQ_NO) + ' AND '
         + ' KIND = ' + QuotedStr(intTostr(AttachDocKind));

      ADOQry.ExecSQL;

      DataRefresh;

   finally
      ADOQry.Close;
      ADOQry.Free;
   end;

end;

procedure TGC8399S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8399S.FormDestroy(Sender: TObject);
begin
   GC8399S := nil;
end;

procedure TGC8399S.bbtn_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC8399S.bbtn_AppendClick(Sender: TObject);
begin
   if SameText(self.FREQ_NO, EmptyStr) then
   begin
      MessageDlgTimer('결의요청서 목록에서 작업을 원하는 결의요청서를' + #13#13 + '더블클릭하여 선택후 작업하십시오.');
      Exit;
   end;

 //2016.05.19 기존신용카드에 현금영수증 추가-start
 If rb_CreditCard.Checked = True Then
 Begin
   qry_CreditCard.Append;
   dbg_CreditCard.SelectedIndex := 0;
   dbg_CreditCard.SetFocus;
 End
 Else If rb_CashCard.Checked = True Then
 Begin
   qry_CashCard.Append;
   dbg_CashCard.SelectedIndex := 0;
   dbg_CashCard.SetFocus;
 End  ;
  //2016.05.19 기존신용카드에 현금영수증 추가-end
end;

procedure TGC8399S.qry_TaxNewRecord(DataSet: TDataSet);
begin
   DataSet.FieldByName('HOSPI').AsString := Self.FHOSPI;
   DataSet.FieldByName('FLAG').AsString := 'I';
 //2016.05.19 기존신용카드에 현금영수증 추가-start
 If rb_CreditCard.Checked = True Then
 Begin
   DataSet.FieldByName('KIND').AsString := '2';
 End
 Else If rb_CashCard.Checked = True Then
 Begin
   DataSet.FieldByName('KIND').AsString := '3';
 End ;
  //2016.05.19 기존신용카드에 현금영수증 추가-end

   DataSet.FieldByName('REG_NO').AsString := FREG_NO;
   DataSet.FieldByName('REQ_NO').AsString := FREQ_NO;
   DataSet.FieldByName('SEQ').AsInteger := DataSet.RecordCount + 1;
end;

procedure TGC8399S.qry_TaxAfterEdit(DataSet: TDataSet);
begin
   if DataSet.FieldByName('FLAG').AsString = ' ' then
   begin
      DataSet.Edit;
      DataSet.FieldByName('FLAG').AsString := 'U';
      DataSet.Post;
   end;
end;

procedure TGC8399S.bbtn_DeleteClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   try

      //2016.05.19 기존신용카드에 현금영수증 추가-start
      If rb_CreditCard.Checked = True Then
      Begin
       DataSet := qry_CreditCard;
      End
      Else If rb_CashCard.Checked = True Then
      Begin
       DataSet := qry_CashCard;
      End  ;
      //2016.05.19 기존신용카드에 현금영수증 추가-end

      if not DataSet.Active then
         Exit;

      if (DataSet.State in [dsEdit, dsInsert]) then
      begin
         DataSet.Cancel;
         Exit;
      end;

      if DataSet.FieldByName('FLAG').AsString = 'I' then
      begin
         DataSet.Delete;
         Exit;
      end;

      // DataSet.Edit; 실행후에 State가 dsEdit로 설정이 안되어서 두번연속 검사하여 처리함..ㅡㅡ;
      // 두번째 처리하면 반영됨..ㅡㅡ;
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('FLAG').AsString := 'D';
      DataSet.Post;

      // 삭제된 필드를 안 보여주기 위하여 필터링을 한다.
      DataSet.DisableControls;
      DataSet.Filtered := False;
      DataSet.Filter := '(FLAG <> ''D'')';
      DataSet.Filtered := True;
      DataSet.EnableControls;

   finally
      self.bbtn_Save.Click;
   end;

end;

procedure TGC8399S.bbtn_SaveClick(Sender: TObject);
var
   DataSet: TDataSet;
   ADOQry: TADOQuery;
begin

  //2016.05.19 기존신용카드에 현금영수증 추가-start
  If rb_CreditCard.Checked = True Then
  Begin
   DataSet := qry_CreditCard;
  End
  Else If rb_CashCard.Checked = True Then
  Begin
   DataSet := qry_CashCard;
  End
 //2016.05.19 기존신용카드에 현금영수증 추가-end
  Else If rb_ACCOUNT.Checked = True Then
  Begin
   DataSet := qry_BNK_ID;
  End  ;



   if (DataSet.State in [dsEdit, dsInsert]) then
      DataSet.Post;

   DataSet.Disablecontrols;
   DataSet.Filtered := False;
   DataSet.Enablecontrols;

   DataSet.AfterScroll := nil;

   ADOQry := TADOQuery.Create(Self);
   try
      ADOQry.Connection := GCCmnDMS.ADOConnection1;

      Begin_Work(ADOQry);
      with DataSet do
      begin
         First;
         while not Eof do
         begin
            ADOQry.SQL.Clear;

            if FieldByName('FLAG').AsString = 'I' then
            begin
               ADOQry.SQL.Text := ' INSERT INTO GCATCHDC (HOSPI,REG_NO,REQ_NO,KIND,SEQ,SLIP_NO,MAIN_NO,MAIN_NM,CREDIT_NO,PUB_DTE,REMARK,AMOUNT,TAX) '
                  + ' SELECT '
                  + QuotedStr(FieldByName('HOSPI').AsString)  + ' , '
                  + QuotedStr(FieldByName('REG_NO').AsString) + ' , '
                  + QuotedStr(FieldByName('REQ_NO').AsString) + ' , '
                  + QuotedStr(FieldByName('KIND').AsString)   + ' , '
                  + ' ISNULL(MAX(SEQ),0) + 1, '
                  + QuotedStr(FieldByName('SLIP_NO').AsString)  + ' , '
                  + QuotedStr(FieldByName('MAIN_NO').AsString)  + ' , '
                  + QuotedStr(FieldByName('MAIN_NM').AsString)  + ' , '
                  + QuotedStr(FieldByName('CREDIT_NO').AsString)+ ' , '
                  + QuotedStr(FieldByName('PUB_DTE').AsString)  + ' , '
                  + QuotedStr(FieldByName('REMARK').AsString)   + ' , '
                  + floatTostr(FieldByName('AMOUNT').AsFloat)   + ' , '
                  + floatTostr(FieldByName('TAX').AsFloat)
                  + ' FROM GCATCHDC '
                  + ' WHERE '
                  + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                  + ' KIND = ' + QuotedStr(FieldByName('KIND').AsString);
            end
            else
               if FieldByName('FLAG').AsString = 'U' then
            begin
               ADOQry.SQL.Text := ' UPDATE GCATCHDC SET '
                  + ' REQ_NO    = ' + QuotedStr(FieldByName('REQ_NO').AsString)   + ' , '
                  + ' SLIP_NO   = ' + QuotedStr(FieldByName('SLIP_NO').AsString)  + ' , '
                  + ' MAIN_NO   = ' + QuotedStr(FieldByName('MAIN_NO').AsString)  + ' , '
                  + ' MAIN_NM   = ' + QuotedStr(FieldByName('MAIN_NM').AsString)  + ' , '
                  + ' CREDIT_NO = ' + QuotedStr(FieldByName('CREDIT_NO').AsString)+ ' , '
                  + ' PUB_DTE   = ' + QuotedStr(FieldByName('PUB_DTE').AsString)  + ' , '
                  + ' REMARK    = ' + QuotedStr(FieldByName('REMARK').AsString)   + ' , '
                  + ' AMOUNT    = ' + floatTostr(FieldByName('AMOUNT').AsFloat)   + ' , '
                  + ' TAX       = ' + floatTostr(FieldByName('TAX').AsFloat)
                  + ' WHERE '
                  + ' HOSPI     = ' + QuotedStr(FieldByName('HOSPI').AsString)    + ' AND '
                  + ' REG_NO    = ' + QuotedStr(FieldByName('REG_NO').AsString)   + ' AND '
                  + ' KIND      = ' + QuotedStr(FieldByName('KIND').AsString)     + ' AND '
                  + ' SEQ       = ' + Trim(FieldByName('SEQ').AsString);
            end
            else
               if FieldByName('FLAG').AsString = 'D' then
            begin
               ADOQry.SQL.Text := ' DELETE FROM GCATCHDC '
                  + ' WHERE '
                  + ' HOSPI  = ' + QuotedStr(FieldByName('HOSPI').AsString)  + ' AND '
                  + ' REG_NO = ' + QuotedStr(FieldByName('REG_NO').AsString) + ' AND '
                  + ' KIND   = ' + QuotedStr(FieldByName('KIND').AsString)   + ' AND '
                  + ' SEQ    = ' + Trim(FieldByName('SEQ').AsString);
            end;

            //MessageDlgTimer(adoqry.sql.text);
            if not SameText(ADOQry.SQL.Text, EmptyStr) then
            begin
               SQLWriter(ADOQry);
               ADOQry.ExecSQL;
            end;

            Next;
         end;

         DataSet.Close;
         DataSet.Open;
         DataSet.Filtered := True;
      end;

      Commit_Work(ADOQry);
      ADOQry.Close;
      ADOQry.Free;
   except
      Rollback_Work(ADOQry);
      ADOQry.Close;
      ADOQry.Free;
   end;
end;

procedure TGC8399S.DataRefresh;
begin
//2016.05.19 기존신용카드에 현금영수증 추가-start
 If rb_CreditCard.Checked = True Then
 Begin
   Self.qry_CreditCard.Close;

   Self.qry_CreditCard.Parameters.ParamByName('HOSPI').Value := Self.FHOSPI;
   Self.qry_CreditCard.Parameters.ParamByName('REG_NO').Value := Self.FREG_NO;

   Self.qry_CreditCard.Open;

   if qry_CreditCard.Active and (qry_CreditCard.RecordCount = 0) then
      MessageDlgTimer('"' + Self.FREQ_NO + '"의 개인신용카드 사용내역 정보가 존재하지 않습니다.');
 End
 Else If rb_CashCard.Checked = True Then
 Begin
   Self.qry_CashCard.Close;

   Self.qry_CashCard.Parameters.ParamByName('HOSPI').Value := Self.FHOSPI;
   Self.qry_CashCard.Parameters.ParamByName('REG_NO').Value := Self.FREG_NO;

   Self.qry_CashCard.Open;

   if qry_CashCard.Active and (qry_CashCard.RecordCount = 0) then
      MessageDlgTimer('"' + Self.FREQ_NO + '"의 현금영수증  사용내역 정보가 존재하지 않습니다.');
 End
//2016.05.19 기존신용카드에 현금영수증 추가-end
 Else If rb_ACCOUNT.Checked = True Then
 Begin
   Self.qry_BNK_ID.Close;

   Self.qry_BNK_ID.Parameters.ParamByName('HOSPI').Value  := Self.FHOSPI;
   Self.qry_BNK_ID.Parameters.ParamByName('REG_NO').Value := Self.FREG_NO;

   Self.qry_BNK_ID.Open;

   if qry_BNK_ID.Active and (qry_BNK_ID.RecordCount = 0) then
      MessageDlgTimer('"' + Self.FREQ_NO + '"의 입금내역 정보가 존재하지 않습니다.');
 End ;

end;

procedure TGC8399S.FormShow(Sender: TObject);
begin

   // 일자
   DTPR1.Date := StrToDate(gSysDate_1);
   DTPR2.Date := StrToDate(gSysDate_1);

   // 결의구분(수입)
   DBLCBox06.KeyValue := '2';

   // 일련번호
   MEd_SNo.Text := '001';

   // 작성부서,신청부서,
   Edt_Dept.Text := s_DEPT_CD;
   DBLCBoxCU.KeyValue := s_DEPT_CD;

end;

procedure TGC8399S.DBGridEditButtonClick(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;
begin
   FFieldName := TDBGrid(Sender).Columns.Items[TDBGrid(Sender).SelectedIndex].FieldName;

  // if qry_CreditCard.State in [dsInsert, dsEdit] then
  //    qry_CreditCard.FieldByName(FFieldName).AsString := ' ';

   Rect := TStringGrid(Sender).CellRect(TDBGrid(Sender).SelectedIndex + 1, TDBGrid(Sender).DataSource.DataSet.RecNo);
   if pos('DTE', FFieldName) > 0 then
   begin

      mc_Date.Date := now;
      mc_Date.Parent := TDBGrid(Sender).Parent;

      mc_Date.Left := TDBGrid(Sender).Left + Rect.Left + 1;
      mc_Date.Top := Rect.Top + 1;

      mc_Date.Visible := True;

   end
   else
      if pos('MAIN_N', FFieldName) > 0 then
   begin

      qryHelp.Close;

      QryHelp.FieldByName('CODE').EditMask := '###-##-#####;0;';
      QryHelp.FieldByName('CODE').EditMask := EmptyStr;

   // 아무런 데이터도 입력된것이 없으면 빠져나간다.

      lsKeyWord := Trim(Qry_CreditCard.FieldByName(FFieldName).AsString) + '%';

      qryHelp.SQL.Text := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';

      qryHelp.Open;

      pl_CodeHelp.Parent := TDBGrid(Sender).Parent;

      pl_CodeHelp.Left := TDBGrid(Sender).Left + Rect.Left;
      pl_CodeHelp.Top := Rect.Top;                // + 18;

      pl_CodeHelp.Visible := True;
      dbg_Help.SetFocus;

   end;

end;

procedure TGC8399S.DBGridNextColumn(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case key of
      vk_Return:
         begin
            SendMessage(TDBGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
         end;
      vk_Escape:
         begin
            mc_Date.Visible := False;
         end;
   end;
end;

procedure TGC8399S.mc_DateDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   DataSet := qry_CreditCard;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName(FFieldName).AsString := FormatDateTime('yyyyMMdd', TMonthCalendar(Sender).Date);

      DataSet.Post;
   except
   end;

   TMonthCalendar(Sender).Visible := False;

   dbg_CreditCard.SetFocus;
   dbg_CreditCard.SelectedIndex := dbg_CreditCard.SelectedIndex + 1;

end;

procedure TGC8399S.DBGridSortOfColumn(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC8399S.dbg_BillColExit(Sender: TObject);
begin
   mc_Date.Visible := False;
end;

procedure TGC8399S.dbg_HelpDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   DataSet := qry_CreditCard;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('MAIN_NO').AsString := qryHelp.FieldByName('CODE').AsString;
      DataSet.FieldByName('MAIN_NM').AsString := qryHelp.FieldByName('NAME').AsString;

      DataSet.Post;
   except
   end;

   TDBGrid(Sender).Parent.Visible := False;

   dbg_CreditCard.SetFocus;
   dbg_CreditCard.SelectedIndex := dbg_CreditCard.SelectedIndex + 1;

end;

procedure TGC8399S.dbg_HelpKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case key of
      vk_Return: dbg_HelpDblClick(Self.dbg_Help);
      vk_Escape: pl_CodeHelp.Visible := False;
   end;
end;

procedure TGC8399S.dbg_HelpExit(Sender: TObject);
begin
   TDBGrid(Sender).Parent.Visible := False;
end;

procedure TGC8399S.BitBtn1Click(Sender: TObject);
begin
   GC9003S := TGC9003S.Create(Application);
   GC9003S.Visible := False;
   GC9003S.RGrp1.Enabled := False;
   GC9003S.ShowModal;

   // 인수를 받는다.
   Edt_Dept.Text := GC9003S.sDeptCd;
   GC9003S.Free;
end;

procedure TGC8399S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTPR1, DTPR2);
end;

procedure TGC8399S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with qrySlipData do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         Sql.Text := 'Select 	/*+ index_asc(b PK_GCPSLPFT) */                             ' + #13
            + '     c.HOSPI	      HOSPI,                                                  ' + #13
            + '     a.DEPT_CD	      DEPT_CD,                                              ' + #13
            + '     a.SLP_ACT_CD	  SLP_ACT_CD,                                           ' + #13
            + '     a.FIS_DTE	      FIS_DTE,                                              ' + #13
            + '     a.REGDTE	      REGDTE,                                               ' + #13
            + '     a.SLP_CD	      SLP_CD,                                               ' + #13
            + '     c.BIL_NO	      BIL_NO,                                               ' + #13
            + '     a.SEQNO		      SEQNO,                                                ' + #13
            + '     ISNULL(b.FUNDS_KND_CD, '''')	FUNDS_KND_CD,                           ' + #13
            + '     ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE else b.TITLE+'' 외 ''+CONVERT(VARCHAR(5), a.COUNTS - 1)+'' 건'' END, b.COMMENTS) TITLE, ' + #13
            + '     a.D_SUM		      D_SUM,                                                ' + #13
            + '     a.C_SUM		      C_SUM,                                                ' + #13
            + '     c.VENDOR	      VENDOR,                                               ' + #13
            + '     a.EXENM         EXENM,                                                ' + #13
            + '     a.BUD_SEQNO     BUD_SEQNO,                                            ' + #13
            + '     a.GUBUN         GUBUN,                                                ' + #13
            + '     a.GUBUN1        GUBUN1,                                               ' + #13
            + '     b.FIS_DTE + ''-'' + b.SLP_CD + ''-'' + ISNULL(RTRIM(b.BIL_NO),b.SEQNO) AS REQ_NO            ' + #13
            + 'from ( select DEPT_CD,                                                     ' + #13
            + '              MAX(SLP_ACT_CD)	SLP_ACT_CD,                                 ' + #13
            + '              REGDTE,                                                      ' + #13
            + '              SLP_CD,                                                      ' + #13
            + '              SEQNO,                                                       ' + #13
            + '              MIN(FIS_DTE)	          FIS_DTE,                              ' + #13
            + '              COUNT(DISTINCT TITLE)  COUNTS,                               ' + #13
            + '              SUM(D_MONY)	          D_SUM,                                ' + #13
            + '              SUM(C_MONY)	          C_SUM,                                ' + #13
            + '              EXENM                  EXENM,                                ' + #13
            + '              BUD_SEQNO              BUD_SEQNO,                            ' + #13
            + '              GUBUN                  GUBUN,                                ' + #13
            + '              GUBUN1                 GUBUN1                                ' + #13
            + '         from GCPSLPFT                                                     ' + #13
            + '        where REGDTE BETWEEN :iREGDTE1 AND :iREGDTE2                       ' + #13
            + '          and SLP_CD LIKE ISNULL(RTRIM(:iSLP_CD),''%'') + ''%''            ' + #13
            + '          and SEQNO BETWEEN  :iSEQNO1 AND :iSEQNO2                         ' + #13
            + '          and FIS_DTE BETWEEN :iFIS_DTE1 AND :iFIS_DTE2                    ' + #13
            + '          and SLP_ACT_CD   >= :iSLP_ACT_CD                                 ' + #13
            + '          and HOSPI LIKE ISNULL(RTRIM(:iHOSPI),''%'') + ''%''              ' + #13
            + '          and ((COST_UNT IS NULL) OR (COST_UNT LIKE RTRIM(:iCOST_UNT) + ''%'')) ' + #13
            + '          and ((DEPT_CD  IS NULL) OR (DEPT_CD  LIKE RTRIM(:iDEPT_CD)  + ''%'')) ' + #13
            + '        group by DEPT_CD,REGDTE,SLP_CD,SEQNO,EXENM,BUD_SEQNO,GUBUN,GUBUN1  ' + #13
            + '   ) a, GCPSLPFT b, GCSLIPFT c                                             ' + #13
            + 'where a.REGDTE	 = b.REGDTE                                                 ' + #13
            + '  and a.SLP_CD	 = b.SLP_CD                                                 ' + #13
            + '  and a.SEQNO	 = b.SEQNO                                                  ' + #13
            + '  and b.ROWNO	 = ( select MIN(ROWNO) from GCPSLPFT                        ' + #13
            + '                     where FIS_DTE = b.FIS_DTE                             ' + #13
            + '                       and SLP_CD  = b.SLP_CD                              ' + #13
            + '                       and SEQNO   = b.SEQNO                               ' + #13
            + '                       and REGDTE  = b.REGDTE )                            ' + #13
            + '  and a.FIS_DTE = b.FIS_DTE                                                ' + #13
            + '  and b.REGDTE	*= c.REGDTE                                                 ' + #13
            + '  and b.SLP_CD	*= c.SLP_CD                                                 ' + #13
            + '  and b.SEQNO	*= c.SEQNO                                                  ' + #13
            + '  and b.ROWNO	*= c.ROWNO                                                  ' + #13
            + '  and   (a.FIS_DTE + a.SLP_CD  + a.SEQNO  + a.REGDTE) not in               ' + #13
            + '(select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE                      ' + #13
            + '   from GCPSLPFT aa, GCCACCTT bb                                           ' + #13
            + '  where aa.FIS_DTE BETWEEN :iFIS_DTE11 AND :iFIS_DTE12                     ' + #13
            + '    and aa.REGDTE  BETWEEN :iREGDTE11  AND :iREGDTE12                      ' + #13
            + '    and aa.SEQNO   BETWEEN :iSEQNO11   AND :iSEQNO12                       ' + #13
            + '    and ( aa.SLP_CD = ''2'' OR aa.GUBUN = ''2'')                           ' + #13
            + '    and aa.SLP_ACT_CD  < ''3''                                             ' + #13
            + '    and aa.EXENM       = ''GC2''                                           ' + #13
            + '    and aa.ACCT_CD     = bb.ACCT_CD                                        ' + #13
            + '    and bb.BUD_AGRE_YN = ''Y'' )                                           ' + #13
            + 'order by a.FIS_DTE, a.SLP_CD, c.BIL_NO                                     ';

         Parameters.ParamByName('iDEPT_CD').Value    := Edt_Dept.Text; //작성부서
         Parameters.ParamByName('iCOST_UNT').Value   := EmptyStr; //신청부서
         Parameters.ParamByName('iHOSPI').Value      := VarToStr(DBLCBox07.KeyValue); //사업장
         Parameters.ParamByName('iSLP_CD').Value     := VarToStr(DBLCBox06.KeyValue);
         Parameters.ParamByName('iSLP_ACT_CD').Value := '7';

         //등록일자
         Parameters.ParamByName('iREGDTE1').Value   := FormatDateTime('YYYYMMDD', DTPR1.Date);
         Parameters.ParamByName('iREGDTE2').Value   := FormatDateTime('YYYYMMDD', DTPR2.Date);
         Parameters.ParamByName('iREGDTE11').Value  := FormatDateTime('YYYYMMDD', DTPR1.Date);
         Parameters.ParamByName('iREGDTE12').Value  := FormatDateTime('YYYYMMDD', DTPR2.Date);
         Parameters.ParamByName('iFIS_DTE1').Value  := '0';
         Parameters.ParamByName('iFIS_DTE2').Value  := '9';
         Parameters.ParamByName('iFIS_DTE11').Value := '0';
         Parameters.ParamByName('iFIS_DTE12').Value := '9';

         if Trim(MEd_SNo.Text) = '' then
         begin
            Parameters.ParamByName('iSEQNO1').Value  := '000';
            Parameters.ParamByName('iSEQNO11').Value := '000';
         end
         else
         begin
            Parameters.ParamByName('iSEQNO1').Value  := MEd_SNo.Text;
            Parameters.ParamByName('iSEQNO11').Value := MEd_SNo.Text;
         end;

         if Trim(MEd_ENo.Text) = '' then
         begin
            Parameters.ParamByName('iSEQNO2').Value  := '999';
            Parameters.ParamByName('iSEQNO12').Value := '999';
         end
         else
         begin
            Parameters.ParamByName('iSEQNO2').Value  := MEd_ENo.Text;
            Parameters.ParamByName('iSEQNO12').Value := '999';
         end;

         SQLWriter(qrySlipData);

         Open;
         Last;

         EnableControls;

      end;

   finally
      HideWait;
   end;

end;

procedure TGC8399S.qrySlipDataCalcFields(DataSet: TDataSet);
begin
   with qrySlipData do
   begin
      if FieldByName('EXENM').AsString = 'GC2' then
         FieldByName('CaExeNM').AsString := '부서행정'
      else
         FieldByName('CaExeNM').AsString := '재무회계';

      if FieldByName('SLP_ACT_CD').Value = '7' then
         FieldByName('CaSAC').Value := FieldByName('LuSLP_CD').Value + FieldByName('LuSAC').Value
      else
         FieldByName('CaSAC').Value := FieldByName('LuSAC').Value;
   end;

   // 전체출력 레포트
   qrySlipData.FieldByName('c_MONEY').AsString := '金' +
      To_KorNumber(qrySlipData.FieldByName('D_SUM').AsFloat) + '원정' + '(' +
      FloatToStrF(qrySlipData.FieldByName('D_SUM').AsFloat, ffCurrency, 15, 0) + ')';

   if qrySlipData.FieldByName('SLP_CD').AsString = '5' then
   begin
      qrySlipData.FieldByName('c_TITLE').AsString := '지출결의서';
   end
   else
      if qrySlipData.FieldByName('SLP_CD').AsString = '6' then
      qrySlipData.FieldByName('c_TITLE').AsString := '대체결의서'
   else
   begin
      qrySlipData.FieldByName('c_TITLE').AsString := qrySlipData.FieldByName('LuSLP_CD').AsString + '결의서';
   end;

   // 자동지출전표인 경우에는 작성부서를 '원무과'로 세팅.
   if qrySlipData.FieldByName('SLP_CD').AsString = '5' then
      qrySlipData.FieldByName('c_DEPT').AsString := '원무과'
   else
      qrySlipData.FieldByName('c_DEPT').AsString := qrySlipData.FieldByName('LuDEPT_CD').AsString;

   qrySlipData.FieldByName('c_SheetNo').AsString := qrySlipData.FieldByName('FIS_DTE').AsString + '-' +
      qrySlipData.FieldByName('SLP_CD').AsString + '-' +
      qrySlipData.FieldByName('BIL_NO').AsString;

end;

procedure TGC8399S.DBGrid3DblClick(Sender: TObject);
begin
   Self.FHOSPI := qrySlipData.FieldByName('HOSPI').AsString;

   Self.FREG_NO := Trim(qrySlipData.FieldByName('REGDTE').AsString) + '-'
      + Trim(qrySlipData.FieldByName('SLP_CD').AsString) + '-'
      + Trim(qrySlipData.FieldByName('SEQNO').AsString);

   Self.FREQ_NO := qrySlipData.FieldByName('c_SheetNo').AsString;
   Self.FSLP_ACT_CD := qrySlipData.FieldByName('SLP_ACT_CD').AsString;

   Self.DataRefresh;

   {
      103	1	부서결재
      103	2	예산반려
      103	3	예산합의
      103	4	합의취소
      103	5	감사합의
      103	6	회계반려
      103	7	처리
      103	8	지출완료
   }

   // 회계처리단계와 프로그램 모듈명을 검사하여 추가, 수정, 삭제 가능여부를 설정한다.
   isEditing := not ((pos('GC2', Application.ExeName) > 0) and (strToint(Self.FSLP_ACT_CD) in [3, 5..8]));

   // 재무프로그램일때..
   if pos('GC1', Application.ExeName) > 0 then
      isEditing := not (strToint(Self.FSLP_ACT_CD) in [3, 5..8]);

   //2016.05.20 수정은 결의화면에 가서 한다.
   //pl_ActionButtons.Visible := isEditing;

   //2016.05.19 현금영수증 추가-start
   if rb_CreditCard.Checked = true then
   begin
   dbg_CreditCard.ReadOnly := not isEditing;
   end
   else if rb_CashCard.Checked =true then
   begin
   dbg_CashCard.ReadOnly := not isEditing;
   end
   //2016.05.19 현금영수증 추가-end
   else if rb_ACCOUNT.Checked =true then
   begin
   dbg_BNK_ID.ReadOnly := not isEditing;
   end  ;
end;

procedure TGC8399S.BitBtnNotClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with qrySlipData do
      begin
         DisableControls;
         Active := False;
         Sql.Clear;

         if Trim(MEd_SNo.Text) = '' then
            MEd_SNo.Text := '000';

         if Trim(MEd_ENo.Text) = '' then
            MEd_ENo.Text := '999';

         Sql.Text := 'Select 	/*+ index_asc(b PK_GCPSLPFT) */                                   ' + #13
            + '     c.HOSPI	      HOSPI,                                              ' + #13
            + '     ISNULL(a.DEPT_CD,'''')     DEPT_CD,                                   ' + #13
            + '     a.SLP_ACT_CD	  SLP_ACT_CD,                                           ' + #13
            + '     a.FIS_DTE	      FIS_DTE,                                              ' + #13
            + '     a.REGDTE	      REGDTE,                                               ' + #13
            + '     a.SLP_CD	      SLP_CD,                                               ' + #13
            + '     c.BIL_NO	      BIL_NO,                                               ' + #13
            + '     a.SEQNO		      SEQNO,                                                ' + #13
            + '     ISNULL(b.FUNDS_KND_CD,'''')	FUNDS_KND_CD,                             ' + #13
            + '     ISNULL(CASE a.COUNTS WHEN 0 THEN b.TITLE WHEN 1 THEN b.TITLE else b.TITLE+'' 외 ''+CONVERT(VARCHAR(5), a.COUNTS - 1)+'' 건'' END, b.COMMENTS) TITLE, ' + #13
            + '     a.D_SUM		      D_SUM,                                                ' + #13
            + '     a.C_SUM		      C_SUM,                                                ' + #13
            + '     c.VENDOR	      VENDOR,                                               ' + #13
            + '     a.EXENM         EXENM,                                                ' + #13
            + '     a.BUD_SEQNO     BUD_SEQNO,                                            ' + #13
            + '     a.GUBUN         GUBUN,                                                ' + #13
            + '     a.GUBUN1        GUBUN1,                                                ' + #13
            + '     b.FIS_DTE + ''-'' + b.SLP_CD + ''-'' + ISNULL(RTRIM(b.BIL_NO),b.SEQNO) AS REQ_NO            ' + #13
            + 'from ( select DEPT_CD,                                                     ' + #13
            + '              MAX(SLP_ACT_CD)	SLP_ACT_CD,                                 ' + #13
            + '              REGDTE,                                                      ' + #13
            + '              SLP_CD,                                                      ' + #13
            + '              SEQNO,                                                       ' + #13
            + '              MIN(FIS_DTE)	          FIS_DTE,                              ' + #13
            + '              COUNT(DISTINCT TITLE)  COUNTS,                               ' + #13
            + '              SUM(D_MONY)	          D_SUM,                                ' + #13
            + '              SUM(C_MONY)	          C_SUM,                                ' + #13
            + '              EXENM                  EXENM,                                ' + #13
            + '              BUD_SEQNO              BUD_SEQNO,                            ' + #13
            + '              GUBUN                  GUBUN,                                ' + #13
            + '              GUBUN1                 GUBUN1                                ' + #13
            + '         from GCPSLPFT                                                     ' + #13;

         SQL.Text := SQL.Text + '        where REGDTE BETWEEN ' + QuotedStr(FormatDateTime('YYYYMMDD', DTPR1.Date))
            + ' AND ' + QuotedStr(FormatDateTime('YYYYMMDD', DTPR2.Date)) + '        ';

         SQL.Text := SQL.Text + '          and SLP_CD LIKE ISNULL(RTRIM(' + QuotedStr(VarToStr(DBLCBox06.KeyValue)) + '),''%'') + ''%''                          '
            + '          and SEQNO BETWEEN ' + QuotedStr(MEd_SNo.Text) + ' AND ' + QuotedStr(MEd_ENo.Text) + '                         ' + #13;

         SQL.Text := SQL.Text + '          and FIS_DTE BETWEEN ''0'' AND ''9'' ' + #13;

         SQL.Text := SQL.Text + '          and SLP_ACT_CD   < ''7'' '
            + '          and HOSPI LIKE ISNULL(RTRIM(' + QuotedStr(VarToStr(DBLCBox07.KeyValue)) + '),''%'') + ''%''                            ' + #13
            //            + '          and ((COST_UNT IS NULL) OR (COST_UNT LIKE RTRIM(' + QuotedStr(Edt_CostUntCd.TExt) + ') + ''%''))   ' + #13
         + '          and ((DEPT_CD IS NULL)  OR (DEPT_CD LIKE RTRIM(' + QuotedStr(Edt_Dept.TExt) + ') + ''%''))     ' + #13
            + '        group by DEPT_CD,REGDTE,SLP_CD,SEQNO,EXENM,BUD_SEQNO,GUBUN,GUBUN1  ' + #13
            + '   ) a, GCPSLPFT b, GCSLIPFT c                                             ' + #13
            + 'where a.REGDTE	 = b.REGDTE                                                 ' + #13
            + '  and a.SLP_CD	 = b.SLP_CD                                                 ' + #13
            + '  and a.SEQNO	 = b.SEQNO                                                  ' + #13
            + '  and b.ROWNO	 = ( select MIN(ROWNO) from GCPSLPFT                        ' + #13
            + '                     where FIS_DTE = b.FIS_DTE                             ' + #13
            + '                          and SLP_CD  = b.SLP_CD                           ' + #13
            + '                          and SEQNO   = b.SEQNO                            ' + #13
            + '                          and REGDTE  = b.REGDTE )                         ' + #13
            + '  and a.FIS_DTE = b.FIS_DTE                                                ' + #13
            + '  and b.REGDTE	*= c.REGDTE                                                 ' + #13
            + '  and b.SLP_CD	*= c.SLP_CD                                                 ' + #13
            + '  and b.SEQNO	*= c.SEQNO                                                  ' + #13
            + '  and b.ROWNO	*= c.ROWNO                                                  ' + #13
            + '  and   (a.FIS_DTE + a.SLP_CD  + a.SEQNO  + a.REGDTE) not in               ' + #13
            + '(select aa.FIS_DTE + aa.SLP_CD + aa.SEQNO + aa.REGDTE                      ' + #13
            + '   from GCPSLPFT aa, GCCACCTT bb                                           ' + #13;

         SQL.Text := SQL.Text + '          where aa.FIS_DTE BETWEEN ''0'' AND ''9'' ' + #13;

         SQL.Text := SQL.Text + '    and aa.REGDTE  BETWEEN ' + QuotedStr(FormatDateTime('YYYYMMDD', DTPR1.Date))
            + ' AND ' + QuotedStr(FormatDateTime('YYYYMMDD', DTPR2.Date)) + '        ' + #13;

         SQL.Text := SQL.Text + '    and aa.SEQNO   BETWEEN ' + QuotedStr(MEd_SNo.Text)
            + '   AND ' + QuotedStr(MEd_ENo.Text) + '                       ' + #13
            //+ '    and ( aa.SLP_CD = ''2'' OR aa.GUBUN = ''2'')                      '
// 전도금 계정의 미처리건 조회시 예산합의 되지 않았을경우 조회되지 않도록...
         + '    and (( aa.SLP_CD = ''2'' OR aa.GUBUN = ''2'')                      ' + #13
            + '    OR ( aa.SLP_CD = ''1'' AND aa.ACCT_CD = ''11291'') )                     ' + #13
            + '    and aa.SLP_ACT_CD  < ''3''                                             ' + #13
            + '    and aa.EXENM       = ''GC2''                                           ' + #13
            + '    and aa.ACCT_CD     = bb.ACCT_CD                                        ' + #13
            + '    and bb.BUD_AGRE_YN = ''Y'' )                                           ' + #13
            + '  order by a.FIS_DTE, a.SLP_CD, c.BIL_NO                                   ' + #13;

         //qrySlipData.SQL.SaveToFile('C:\신용카드.TXT');
         Active := True;
         Last;
         EnableControls;
      end;

   finally
      HideWait;
   end;
end;

procedure TGC8399S.bbt_ExcelClick(Sender: TObject);
begin
  //2016.05.20 현금영수증관련 추가 -start
   If  rb_CreditCard.Checked =TRUE Then
    CDSToExcel(qry_CreditCard)
   Else if rb_CashCard.Checked =TRUE  Then
    CDSToExcel(qry_CashCard)
   //2016.05.20 현금영수증관련 추가 -end
   //2016.05.25 입금계좌 -end
   Else if rb_ACCOUNT.Checked =TRUE  Then
    CDSToExcel(qry_BNK_ID) ;
end;

procedure TGC8399S.bbt_print1Click(Sender: TObject);
begin
  //2016.05.20 현금영수증관련 추가 -start
 IF  rb_CreditCard.Checked =TRUE THEN
 BEGIN
   if not Self.qry_CreditCard.Active or (Self.qry_CreditCard.RecordCount = 0) then
   begin
      MessageDlgTimer('출력할 개인신용카드 사용내역 자료가 없습니다.');
      exit;
   end;
   Application.CreateForm(TGC8300S1, GC8300S1);
   GC8300S1.qry_CreditCard.Clone(Self.qry_CreditCard);
   GC8300S1.QuickRep1.PreviewModal;
   GC8300S1.Close;
 END
 ELSE IF  rb_CashCard.Checked =TRUE THEN
 BEGIN
   if not Self.qry_CashCard.Active or (Self.qry_CashCard.RecordCount = 0) then
   begin
      MessageDlgTimer('출력할 현금영수증 사용내역 자료가 없습니다.');
      exit;
   end;
   Application.CreateForm(TGC8300S1C, GC8300S1C);
   GC8300S1C.qry_CashCard.Clone(Self.qry_CashCard);
   GC8300S1C.QuickRep1.PreviewModal;
   GC8300S1C.Close;
 END
  //2016.05.20 현금영수증관련 추가 -end
 ELSE IF  rb_ACCOUNT.Checked =TRUE THEN
 BEGIN
   if not Self.qry_BNK_ID.Active or (Self.qry_BNK_ID.RecordCount = 0) then
   begin
      MessageDlgTimer('출력할 입금내역 자료가 없습니다.');
      exit;
   end;
   Application.CreateForm(TGC8300S2M, GC8300S2M);
   GC8300S2M.qry_BNK_ID.Clone(Self.qry_BNK_ID);
   GC8300S2M.QuickRep1.PreviewModal;
   GC8300S2M.Close;
 END ;

end;

procedure TGC8399S.DBLCBoxCUKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Delete then
      TDBLookUpComboBox(Sender).KeyValue := '';
end;

procedure TGC8399S.DBLCBox07KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Delete then
      TDBLookUpComboBox(Sender).KeyValue := '';
end;

procedure TGC8399S.rb_CreditCardClick(Sender: TObject);
begin
if rb_CreditCard.Checked = true then
 begin
 lb_HEAD.Caption :='개 인 신 용 카 드';
 dbg_CreditCard.Refresh;
 dbg_CreditCard.Visible :=True;
 dbg_CashCard.Visible   :=False;
 dbg_BNK_ID.Visible     :=False;
 end
 else if rb_CashCard.Checked = true then
 begin
 lb_HEAD.Caption :='현 금 영 수 증';
 dbg_CashCard.Refresh;
 dbg_CashCard.Visible   :=True;
 dbg_CreditCard.Visible :=False;
 dbg_BNK_ID.Visible     :=False;
 end
 else if rb_ACCOUNT.Checked = true then
 begin
 lb_HEAD.Caption :='입 금 계 좌';
 dbg_BNK_ID.Refresh;
 dbg_BNK_ID.Visible     :=True;
 dbg_CashCard.Visible   :=False;
 dbg_CreditCard.Visible :=False;
 end ;

end;

procedure TGC8399S.dbg_CashCardEditButtonClick(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;
begin
   FFieldName := TDBGrid(Sender).Columns.Items[TDBGrid(Sender).SelectedIndex].FieldName;

   if qry_CashCard.State in [dsInsert, dsEdit] then
      qry_CashCard.FieldByName(FFieldName).AsString := ' ';

   Rect := TStringGrid(Sender).CellRect(TDBGrid(Sender).SelectedIndex + 1, TDBGrid(Sender).DataSource.DataSet.RecNo);
   if pos('DTE', FFieldName) > 0 then
   begin

      mc_Date_cash.Date   := now;
      mc_Date_cash.Parent := TDBGrid(Sender).Parent;

      mc_Date_cash.Left := TDBGrid(Sender).Left + Rect.Left + 1;
      mc_Date_cash.Top  := Rect.Top + 1;

      mc_Date_cash.Visible := True;

   end
   else
      if pos('MAIN_N', FFieldName) > 0 then
   begin

      qryHelp_cash.Close;

      qryHelp_cash.FieldByName('CODE').EditMask := '###-##-#####;0;';
      qryHelp_cash.FieldByName('CODE').EditMask := EmptyStr;

      lsKeyWord := Trim(qry_CashCard.FieldByName(FFieldName).AsString) + '%';

      qryHelp_cash.SQL.Text := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';

      qryHelp_cash.Open;

      if qryHelp_cash.RecordCount = 1 then
      begin
         dbg_Help_cashDblClick(Self.dbg_Help);
      end
      else if qryHelp_cash.RecordCount <= 0 then
      begin
            MessageDlg('등록된 사원 번호가 아닙니다' + #10#13 + '사원 정보를 확인하신(인사계 : T.1627) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[0].FieldName, 'MAIN_NO') = 0 then
                  TDBGrid(Sender).Fields[0].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NM') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
          end
      else
      begin

         pl_CodeHelp.Parent := TDBGrid(Sender).Parent;

         pl_CodeHelp.Left := TDBGrid(Sender).Left + Rect.Left;
         pl_CodeHelp.Top := Rect.Top;             // + 18;

         pl_CodeHelp.Visible := True;
         dbg_Help.SetFocus;
      end;

   end;

end;

procedure TGC8399S.mc_Date_cashDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   DataSet := qry_CashCard;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName(FFieldName).AsString := FormatDateTime('yyyyMMdd', TMonthCalendar(Sender).Date);

      DataSet.Post;
   except
   end;

   TMonthCalendar(Sender).Visible := False;

   dbg_CashCard.SetFocus;
   dbg_CashCard.SelectedIndex := dbg_CashCard.SelectedIndex + 1;

end;

procedure TGC8399S.dbg_Help_cashDblClick(Sender: TObject);
var
   DataSet: TDataSet;
begin
   DataSet := qry_CashCard;

   try
      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      if not (DataSet.State in [dsEdit, dsInsert]) then
         DataSet.Edit;

      DataSet.FieldByName('MAIN_NO').AsString := qryHelp.FieldByName('CODE').AsString;
      DataSet.FieldByName('MAIN_NM').AsString := qryHelp.FieldByName('NAME').AsString;

      DataSet.Post;
   except
   end;

   TDBGrid(Sender).Parent.Visible := False;

   dbg_CashCard.SetFocus;
   dbg_CashCard.SelectedIndex := dbg_CashCard.SelectedIndex + 1;

end;

procedure TGC8399S.dbg_Help_cashKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   case key of
      vk_Return: dbg_Help_cashDblClick(Self.dbg_Help);
      vk_Escape: pl_CodeHelp_cash.Visible := False;
   end;

end;

procedure TGC8399S.dbg_CreditCardColExit(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;

   DataSet: TDataSet;
begin
  DataSet := qry_CreditCard;

   mc_Date.Visible := False;
   pl_CodeHelp.Visible := False;

   FFieldName := TDBGrid(Sender).Columns.Items[TDBGrid(Sender).SelectedIndex].FieldName;

   // 아무런 데이터도 입력된것이 없으면 빠져나간다.
   if SameText(Trim(DataSet.FieldByName(FFieldName).AsString), EmptyStr) then
      Exit;

   lsKeyWord := Trim(DataSet.FieldByName(FFieldName).AsString) + '%';

   if pos('MAIN_N', FFieldName) > 0 then
   begin

      qryHelp.Close;

     QryHelp.FieldByName('CODE').EditMask := EmptyStr;
     qryHelp.SQL.Text := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';

      qryHelp.Open;

      if qryHelp.RecordCount = 1 then
      begin
         dbg_HelpDblClick(Self.dbg_Help);
      end
      else if qryHelp.RecordCount <= 0 then
      begin
            MessageDlg('등록된 사원 번호가 아닙니다' + #10#13 + '사원 정보를 확인하신(인사계 : T.1627) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[0].FieldName, 'MAIN_NO') = 0 then
                  TDBGrid(Sender).Fields[0].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NM') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
      end
      else
      begin
         pl_CodeHelp.Parent := TDBGrid(Sender).Parent;

         pl_CodeHelp.Left := TDBGrid(Sender).Left + Rect.Left;
         pl_CodeHelp.Top := Rect.Top;             // + 18;

         pl_CodeHelp.Visible := True;

      end ;
   end;
end;

procedure TGC8399S.dbg_CashCardColExit(Sender: TObject);
var
   Rect: TRect;
   lsKeyWord: string;

   DataSet: TDataSet;
begin
    DataSet := qry_CashCard;

   mc_Date_cash.Visible := False;
   pl_CodeHelp_cash.Visible := False;

   FFieldName := TDBGrid(Sender).Columns.Items[TDBGrid(Sender).SelectedIndex].FieldName;

   // 아무런 데이터도 입력된것이 없으면 빠져나간다.
   if SameText(Trim(DataSet.FieldByName(FFieldName).AsString), EmptyStr) then
      Exit;

   lsKeyWord := Trim(DataSet.FieldByName(FFieldName).AsString) + '%';

   if pos('MAIN_N', FFieldName) > 0 then
   begin

      qryHelp_cash.Close;

     QryHelp_cash.FieldByName('CODE').EditMask := EmptyStr;
     qryHelp_cash.SQL.Text := 'SELECT a.ID CODE, a.NM NAME FROM GAINSAMV a WHERE (a.ID LIKE ' + QuotedStr(lsKeyWord) + ' OR a.NM LIKE ' + QuotedStr(lsKeyWord) + ') AND a.RET_DTE IS NULL AND a.GUBUN = ''M''';

      qryHelp_cash.Open;

      if qryHelp_cash.RecordCount = 1 then
      begin
         dbg_Help_cashDblClick(Self.dbg_Help);
      end
      else if qryHelp_cash.RecordCount <= 0 then
      begin
            MessageDlg('등록된 사원 번호가 아닙니다' + #10#13 + '사원 정보를 확인하신(인사계 : T.1627) 후 사용하시기 바랍니다.',
                       mtInformation, [mbOk], 0);
            if AnsiCompareText(TDBGrid(Sender).Columns.Items[0].FieldName, 'MAIN_NO') = 0 then
                  TDBGrid(Sender).Fields[0].Text := '';
               if AnsiCompareText(TDBGrid(Sender).Columns.Items[1].FieldName, 'MAIN_NM') = 0 then
                  TDBGrid(Sender).Fields[1].Text := '';
               TDBGrid(Sender).SelectedIndex := 0;
               if TDBGrid(Sender).CanFocus then TDBGrid(Sender).SetFocus;
      end
      else
      begin
         pl_CodeHelp_cash.Parent := TDBGrid(Sender).Parent;

         pl_CodeHelp_cash.Left := TDBGrid(Sender).Left + Rect.Left;
         pl_CodeHelp_cash.Top := Rect.Top;             // + 18;

         pl_CodeHelp_cash.Visible := True;
         dbg_Help_cash.SetFocus;
      end ;
   end;
end;

procedure TGC8399S.DBGrid3CellClick(Column: TColumn);
begin
   Self.FHOSPI := qrySlipData.FieldByName('HOSPI').AsString;

   Self.FREG_NO := Trim(qrySlipData.FieldByName('REGDTE').AsString) + '-'
      + Trim(qrySlipData.FieldByName('SLP_CD').AsString) + '-'
      + Trim(qrySlipData.FieldByName('SEQNO').AsString);

   Self.FREQ_NO := qrySlipData.FieldByName('c_SheetNo').AsString;
   Self.FSLP_ACT_CD := qrySlipData.FieldByName('SLP_ACT_CD').AsString;

   Self.DataRefresh;

    // 회계처리단계와 프로그램 모듈명을 검사하여 추가, 수정, 삭제 가능여부를 설정한다.
   isEditing := not ((pos('GC2', Application.ExeName) > 0) and (strToint(Self.FSLP_ACT_CD) in [3, 5..8]));

   // 재무프로그램일때..
   if pos('GC1', Application.ExeName) > 0 then
      isEditing := not (strToint(Self.FSLP_ACT_CD) in [3, 5..8]);

   //2016.05.20 수정은 결의화면에 가서 한다.
   //pl_ActionButtons.Visible := isEditing;

   //2016.05.19 현금영수증 추가-start
   if rb_CreditCard.Checked = true then
   begin
   dbg_CreditCard.ReadOnly := not isEditing;
   end
   else if rb_CashCard.Checked =true then
   begin
   dbg_CashCard.ReadOnly := not isEditing;
   end
   //2016.05.19 현금영수증 추가-end
   else if rb_ACCOUNT.Checked =true then
   begin
   dbg_BNK_ID.ReadOnly := not isEditing;
   end  ;

end;

end.
