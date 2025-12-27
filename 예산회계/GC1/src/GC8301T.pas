unit GC8301T;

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
   TGC8301S = class(TForm)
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
      Panel2: TPanel;
      pl_DocKinds: TPanel;
      Panel10: TPanel;
      Panel9: TPanel;
      bbtn_Exit: TBitBtn;
      bbt_print1: TBitBtn;
      bbt_Excel: TBitBtn;
      BitBtnSel: TBitBtn;
      Label30: TLabel;
      Label4: TLabel;
      dtp_From: TDateTimePicker;
      dtp_To: TDateTimePicker;
      bbtnDateSelector: TBitBtn;
      pl_CreditCard: TPanel;
      Panel8: TPanel;
    lb_HEAD: TLabel;
      dbg_CreditCard: TDBGrid;
      Label1: TLabel;
      lbSearchUser: TListBox;
      searchID: TEdit;
      searchName: TEdit;
      qry: TADOQuery;
      ed_CardNumber: TEdit;
    lb_credit: TLabel;
      Panel3: TPanel;
      lbl_count: TLabel;
      lbl_amount: TLabel;
      Label8: TLabel;
      DBLCBox07: TDBLookupComboBox;
      qry_CreditCardHOSPI: TStringField;
    gb_gubun: TGroupBox;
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
    ds_CashCard: TDataSource;
    dbg_CashCard: TDBGrid;
    qry_BNK_ID: TADOQuery;
    StringField7: TStringField;
    StringField12: TStringField;
    StringField41: TStringField;
    StringField30: TStringField;
    BCDField1: TBCDField;
    StringField40: TStringField;
    StringField37: TStringField;
    StringField38: TStringField;
    StringField33: TStringField;
    StringField3: TStringField;
    StringField5: TStringField;
    StringField4: TStringField;
    IntegerField1: TIntegerField;
    StringField31: TStringField;
    StringField32: TStringField;
    BCDField6: TBCDField;
    BCDField7: TBCDField;
    StringField34: TStringField;
    StringField35: TStringField;
    StringField36: TStringField;
    StringField39: TStringField;
    ds_BNK_ID: TDataSource;
    dbg_BNK_ID: TDBGrid;
    rb_ACCOUNT: TRadioButton;
    gb_date: TGroupBox;
    qry_BNK_IDNO: TIntegerField;
    qry_CashCardCa_NO: TIntegerField;
    qry_CreditCardCa_NO: TIntegerField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure bbtn_ExitClick(Sender: TObject);
      procedure qry_TaxAfterEdit(DataSet: TDataSet);
      procedure FormShow(Sender: TObject);
      procedure DBGridNextColumn(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure bbt_print1Click(Sender: TObject);
      procedure lbSearchUserDblClick(Sender: TObject);
      procedure lbSearchUserKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure UserSearch(Sender: TObject);
      procedure qry_CreditCardAfterOpen(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtnSelClick(Sender: TObject);
      procedure lbSearchUserExit(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBLCBox07KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
    procedure rb_CreditCardClick(Sender: TObject);
    procedure qry_CashCardAfterOpen(DataSet: TDataSet);
    procedure qry_BNK_IDCalcFields(DataSet: TDataSet);
    procedure qry_CashCardCalcFields(DataSet: TDataSet);
    procedure qry_CreditCardCalcFields(DataSet: TDataSet);
    procedure qry_BNK_IDAfterOpen(DataSet: TDataSet);
   private
      { Private declarations }
      FFieldName: string;
      isEditing: Boolean;

      procedure DataRefresh;
      procedure AllDelete(AttachDocKind: integer);
   public
      { Public declarations }
   end;

var
   GC8301S: TGC8301S;

implementation
uses
   GCCMNDMT,
   mUtils,
   GCCommon,
   GC9003T,
   GC8300T1, GC8300CT, GC8300T2M;

{$R *.dfm}

procedure TGC8301S.AllDelete(AttachDocKind: integer);
begin

end;

procedure TGC8301S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC8301S.FormDestroy(Sender: TObject);
begin
   GC8301S := nil;
end;

procedure TGC8301S.bbtn_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC8301S.qry_TaxAfterEdit(DataSet: TDataSet);
begin
   if DataSet.FieldByName('FLAG').AsString = ' ' then
   begin
      DataSet.Edit;
      DataSet.FieldByName('FLAG').AsString := 'U';
      DataSet.Post;
   end;
end;

procedure TGC8301S.DataRefresh;
begin
//2016.05.23 기존신용카드에 현금영수증 추가-start
 If rb_CreditCard.Checked =True Then
 Begin
   Self.qry_CreditCard.Close;

   Self.qry_CreditCard.Parameters.ParamByName('HOSPI').Value        := VarToStr(DBLCBox07.KeyValue) + '%';
   Self.qry_CreditCard.Parameters.ParamByName('MAIN_NO').Value      := Trim(Self.searchID.Text) + '%';
   Self.qry_CreditCard.Parameters.ParamByName('CREDIT_NO').Value    := Trim(Self.ed_CardNumber.Text) + '%';
   Self.qry_CreditCard.Parameters.ParamByName('PUB_DTE_FROM').Value := FormatDateTime('yyyyMMdd', Self.dtp_From.Date);
   Self.qry_CreditCard.Parameters.ParamByName('PUB_DTE_TO').Value   := FormatDateTime('yyyyMMdd', Self.dtp_To.Date);
   // qry_CreditCard.SQL.SaveToFile('C:\qry_CreditCard.TXT');
   SQLWriter(qry_CreditCard);

   Self.qry_CreditCard.Open;

   if (qry_CreditCard.RecordCount = 0) then
      MessageDlgTimer(' 개인 신용카드 사용내역 정보가 존재하지 않습니다.');
 End
 Else If rb_CashCard.Checked =True Then
 Begin
   Self.qry_CashCard.Close;

   Self.qry_CashCard.Parameters.ParamByName('HOSPI').Value        := VarToStr(DBLCBox07.KeyValue) + '%';
   Self.qry_CashCard.Parameters.ParamByName('MAIN_NO').Value      := Trim(Self.searchID.Text) + '%';
   Self.qry_CashCard.Parameters.ParamByName('CREDIT_NO').Value    := Trim(Self.ed_CardNumber.Text) + '%';
   Self.qry_CashCard.Parameters.ParamByName('PUB_DTE_FROM').Value := FormatDateTime('yyyyMMdd', Self.dtp_From.Date);
   Self.qry_CashCard.Parameters.ParamByName('PUB_DTE_TO').Value   := FormatDateTime('yyyyMMdd', Self.dtp_To.Date);

  //  qry_CashCard.SQL.SaveToFile('C:\qry_CashCard.TXT');
   SQLWriter(qry_CashCard);

   Self.qry_CashCard.Open;

   if (qry_CashCard.RecordCount = 0) then
      MessageDlgTimer(' 개인 신용카드 사용내역 정보가 존재하지 않습니다.');
 End
//2016.05.23 기존신용카드에 현금영수증 추가-end
 Else If rb_ACCOUNT.Checked =True Then
 Begin
   Self.qry_BNK_ID.Close;

   Self.qry_BNK_ID.Parameters.ParamByName('HOSPI').Value        := VarToStr(DBLCBox07.KeyValue) + '%';
   Self.qry_BNK_ID.Parameters.ParamByName('MAIN_NO').Value      := Trim(Self.searchID.Text) + '%';
   Self.qry_BNK_ID.Parameters.ParamByName('CREDIT_NO').Value    := Trim(Self.ed_CardNumber.Text) + '%';
   Self.qry_BNK_ID.Parameters.ParamByName('PUB_DTE_FROM').Value := DateToStr2(Self.dtp_From.Date);//FormatDateTime('yyyyMMdd', Self.dtp_From.Date);
   Self.qry_BNK_ID.Parameters.ParamByName('PUB_DTE_TO').Value   := DateToStr2(Self.dtp_To.Date);//FormatDateTime('yyyyMMdd', Self.dtp_To.Date);

  //  qry_BNK_ID.SQL.SaveToFile('C:\qry_BNK_ID.TXT');
   SQLWriter(qry_BNK_ID);
   Self.qry_BNK_ID.Open;

   if (qry_BNK_ID.RecordCount = 0) then
      MessageDlgTimer(' 입금내역 정보가 존재하지 않습니다.');
 End;

end;

procedure TGC8301S.FormShow(Sender: TObject);
begin

   // 일자
   dtp_From.Date := StrToDate(gSysDate_1);
   dtp_to.Date   := StrToDate(gSysDate_1);

end;

procedure TGC8301S.DBGridNextColumn(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   case key of
      vk_Return:
         begin
            SendMessage(TDBGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
         end;
      vk_Escape:
         begin
         end;
   end;
end;

procedure TGC8301S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(dtp_From, dtp_To);
end;

procedure TGC8301S.bbt_ExcelClick(Sender: TObject);
begin
  //2016.05.20 현금영수증관련 추가 -start
   If  rb_CreditCard.Checked =TRUE Then
    CDSToExcel(qry_CreditCard)
   Else if rb_CashCard.Checked =TRUE  Then
    CDSToExcel(qry_CashCard)
   //2016.05.20 현금영수증관련 추가 -end
   Else if rb_ACCOUNT.Checked =TRUE  Then
    CDSToExcel(qry_BNK_ID) ;

end;

procedure TGC8301S.bbt_print1Click(Sender: TObject);
begin
  //2016.05.23 현금영수증관련 추가 -start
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
  //2016.05.23 현금영수증관련 추가 -end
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

procedure TGC8301S.lbSearchUserDblClick(Sender: TObject);
var
   p: integer;
   data: string;
begin
   if TListBox(Sender).ItemIndex >= 0 then
   begin
      data := TListBox(Sender).Items[TListBox(Sender).ItemIndex];

      p := pos('/', data) - 1;

      self.searchID.Text := Trim(Copy(data, 1, p));
      delete(data, 1, p + 1);

      p := pos('/', data) - 1;
      self.searchName.Text := Trim(Copy(data, 1, p));

      delete(data, 1, p + 1);

   end;

   TListBox(Sender).Visible := False;

end;

procedure TGC8301S.lbSearchUserKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      TListBox(Sender).OnDblClick(Sender);

   if key = vk_Escape then
      TListBox(Sender).Visible := False;

end;

procedure TGC8301S.UserSearch(Sender: TObject);
begin

   Screen.Cursor := crHourGlass;
   try

      // 검색할 데이터가 없을때는 빠져나간다...
      if SameText(Trim(TEdit(Sender).Text), EmptyStr) then
         exit;

      try
         with self.qry do
         begin
            Close;
            with SQL do
            begin
               Clear;
               Text :=
                  'SELECT A.ID, A.NM, D.DEPT_NM ' +
                  '  FROM GAINSAMT A, CCDEPART D ' +
                  ' WHERE A.DEPT_CD = D.DEPT_CD ' +
                  '   AND ISNULL(A.RET_DTE,'''') = ''''  ';
               // 아이디로 검색하면..
               if (Sender = searchID) then
                  Text := Text + '   AND A.ID LIKE ' + QuotedStr(Trim(TEdit(Sender).Text) + '%')
               else                               // 이름으로 검색하면..
                  Text := Text + '   AND A.NM LIKE ' + QuotedStr(Trim(TEdit(Sender).Text) + '%');

                  Text := Text + ' UNION ALL  ' +
                  'SELECT BIZSNO ID, VENDOR_NM NM, BIZSNO DEPT_NM ' +
                  '  FROM GEVNDIFT  ' ;

               if (Sender = searchID) then
                   Text := Text + ' WHERE BIZSNO LIKE ' + QuotedStr(Trim(TEdit(Sender).Text) + '%')
               else
                   Text := Text + ' WHERE VENDOR_NM LIKE' + QuotedStr(Trim(TEdit(Sender).Text) + '%') ;
           end;
            Open;
            if not isEmpty then
            begin
               if RecordCount = 1 then
               begin
                  // 등록자 아이디나 이름 검색이었다면..
                     // 검색기준 아이디와 이름에 설정한다.
                  self.searchID.Text := Fields[0].AsString;
                  self.searchName.Text := Fields[1].AsString;
               end
               else
               begin
                  // 자료가 1건 이상일경우 리스틀 보여주기위한 부분...
                  self.lbSearchUser.Clear;
                  while not Eof do
                  begin
                     // 유저 목록을 설정한다.
                     self.lbSearchUser.Items.Add(Fields[0].asString + ' / ' + Fields[1].asString + ' / ' + Fields[2].asString);
                     Next;
                  end;

                  self.lbSearchUser.Visible := (self.lbSearchUser.Count > 0);

                  // 디스플레이된 목록에 포커스를 이동한다.

                  if self.lbSearchUser.Visible then
                     self.lbSearchUser.SetFocus;
               end;
            end;
            Close;
         end;
      except
      end;
   finally
      if self.lbSearchUser.Visible then
         self.lbSearchUser.SetBounds(359, 43, 245, 300);

      Screen.Cursor := crDefault;
   end;

end;

procedure TGC8301S.qry_CreditCardAfterOpen(DataSet: TDataSet);
var
   bm: TBookMark;
   amt: Double;
begin
   with DataSet do
   begin
      try
         DisableControls;
         bm := GetBookMark;

         First;

         amt := 0;
         while not Eof do
         begin
            amt := amt + FieldByName('AMOUNT').AsFloat;
            Next;
         end;

         Self.lbl_amount.Caption := '사용금액 :  ' + FormatFloat('#,##0', amt) + '원';
         Self.lbl_count.Caption := '사용건수 :  ' + intTostr(RecordCount) + '건';

         if BookmarkValid(bm) then
            GotoBookMark(bm);

         FreeBookMark(bm);

      finally
         EnableControls;
      end;
   end;
end;

procedure TGC8301S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      if self.ActiveControl.ClassType <> TMemo then
         perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TGC8301S.BitBtnSelClick(Sender: TObject);
begin
   Self.DataRefresh;
end;

procedure TGC8301S.lbSearchUserExit(Sender: TObject);
begin
   TListBox(Sender).Visible := False;
end;

procedure TGC8301S.FormCreate(Sender: TObject);
begin

   // 공통코드오픈
   with GCCmnDMS do
   begin
      // 사업장코드
      CDSet07.Close;
      CDSet07.Open;
   end;

   DBLCBox07.KeyValue := '1';

end;

procedure TGC8301S.DBLCBox07KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Delete then
      TDBLookUpComboBox(Sender).KeyValue := '';
end;

procedure TGC8301S.rb_CreditCardClick(Sender: TObject);
begin

if rb_CreditCard.Checked = true then
 begin
 lb_HEAD.Caption   :='개 인 신 용 카 드';
 lb_credit.Caption :='카드번호';
 dbg_CreditCard.Visible :=True;
 dbg_CashCard.Visible   :=False;
 dbg_BNK_ID.Visible     :=False;
 Label4.Caption         :='사용기간';
 end
 else if rb_CashCard.Checked = true then
 begin
 lb_HEAD.Caption   :='현 금 영 수 증';
 lb_credit.Caption :='현금영수증번호';
 dbg_CashCard.Visible   :=True;
 dbg_CreditCard.Visible :=False;
 dbg_BNK_ID.Visible     :=False;
 Label4.Caption         :='사용기간';
 end
 else if rb_ACCOUNT.Checked = true then
 begin
 lb_HEAD.Caption   :='입 금 계 좌';
 lb_credit.Caption :='계좌번호';
 dbg_BNK_ID.Visible     :=True;
 dbg_CashCard.Visible   :=False;
 dbg_CreditCard.Visible :=False;
 Label4.Caption         :='지출기간';
 end ;

end;

procedure TGC8301S.qry_CashCardAfterOpen(DataSet: TDataSet);
var
   bm: TBookMark;
   amt: Double;
begin
   with DataSet do
   begin
      try
         DisableControls;
         bm := GetBookMark;

         First;

         amt := 0;
         while not Eof do
         begin
            amt := amt + FieldByName('AMOUNT').AsFloat;
            Next;
         end;

         Self.lbl_amount.Caption := '사용금액 :  ' + FormatFloat('#,##0', amt) + '원';
         Self.lbl_count.Caption := '사용건수 :  ' + intTostr(RecordCount) + '건';

         if BookmarkValid(bm) then
            GotoBookMark(bm);

         FreeBookMark(bm);

      finally
         EnableControls;
      end;
   end;

end;

procedure TGC8301S.qry_BNK_IDCalcFields(DataSet: TDataSet);
begin
 DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGC8301S.qry_CashCardCalcFields(DataSet: TDataSet);
begin
 DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGC8301S.qry_CreditCardCalcFields(DataSet: TDataSet);
begin
DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGC8301S.qry_BNK_IDAfterOpen(DataSet: TDataSet);
var
   bm: TBookMark;
   amt: Double;
begin
   with DataSet do
   begin
      try
         DisableControls;
         bm := GetBookMark;

         First;

         amt := 0;
         while not Eof do
         begin
            amt := amt + FieldByName('AMOUNT').AsFloat;
            Next;
         end;

         Self.lbl_amount.Caption := '사용금액 :  ' + FormatFloat('#,##0', amt) + '원';
         Self.lbl_count.Caption := '사용건수 :  ' + intTostr(RecordCount) + '건';

         if BookmarkValid(bm) then
            GotoBookMark(bm);

         FreeBookMark(bm);

      finally
         EnableControls;
      end;
   end;

end;

end.
