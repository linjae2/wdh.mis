unit uBoard;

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
   DBCtrls,
   Mask,
   StdCtrls,
   ComCtrls,
   Buttons,
   DB,
   Grids,
   DBGrids,
   ExtCtrls,
   ADODB,
   DateUtils,
   QuickRpt,
   QRCtrls;

type
   TfrmBoard = class(TForm)
      Panel1 : TPanel;
      qrylist : TADOQuery;
      Panel2 : TPanel;
      Panel3 : TPanel;
      pl_view : TPanel;
      Panel5 : TPanel;
      Splitter1 : TSplitter;
      dbglist : TDBGrid;
      dslist : TDataSource;
      bbtnRefresh : TBitBtn;
      DateTimePicker1 : TDateTimePicker;
      Label1 : TLabel;
      bbtnClose : TBitBtn;
      bbtnAdd : TBitBtn;
      bbtnSave : TBitBtn;
      cmd : TADOCommand;
      DateTimePicker2 : TDateTimePicker;
      Label2 : TLabel;
      pl_request : TPanel;
      Panel7 : TPanel;
      Panel10 : TPanel;
      BD_REQUEST : TMemo;
      Panel6 : TPanel;
      Label4 : TLabel;
      Label5 : TLabel;
      Label6 : TLabel;
      Label7 : TLabel;
      Label12 : TLabel;
      BD_NAME : TEdit;
      BD_PHONE : TEdit;
      BD_SUBJECT : TEdit;
      BD_SEQ : TEdit;
      BD_STATE : TComboBox;
      BD_ID : TEdit;
      Label3 : TLabel;
      pl_response : TPanel;
      Panel12 : TPanel;
      Panel13 : TPanel;
      Label8 : TLabel;
      Panel14 : TPanel;
      Label14 : TLabel;
      BD_DEVELOPER : TEdit;
      BD_RESPONSE : TMemo;
      BD_CHECKDATE : TMaskEdit;
      DateTimePicker3 : TDateTimePicker;
      Label9 : TLabel;
      BD_DEVDATE : TMaskEdit;
      DateTimePicker4 : TDateTimePicker;
      Label10 : TLabel;
      ComboBox1 : TComboBox;
      Label11 : TLabel;
      bbtnDelete : TBitBtn;
      BitBtn2 : TBitBtn;
      bbtnCheck : TBitBtn;
      Label13 : TLabel;
      CheckBox1 : TCheckBox;
      qrylistBD_SEQ : TIntegerField;
      qrylistBD_ID : TStringField;
      qrylistBD_NAME : TStringField;
      qrylistBD_DEVELOPER : TStringField;
      qrylistBD_PHONE : TStringField;
      qrylistBD_REQUEST : TMemoField;
      qrylistBD_RESPONSE : TMemoField;
      qrylistBD_INPUTDATE : TStringField;
      qrylistBD_DEVDATE : TStringField;
      qrylistBD_CHECKDATE : TStringField;
      qrylistBD_STATE : TIntegerField;
      qrylistBD_STATENAME : TStringField;
      qry : TADOQuery;
      lbUser : TListBox;
      Label15 : TLabel;
      searchID : TEdit;
      qrylistBD_SUBJECT : TStringField;
      lbSearchUser : TListBox;
      searchName : TEdit;
      Panel4 : TPanel;
      QuickRep1 : TQuickRep;
      QRBand1 : TQRBand;
      QRDBText1 : TQRDBText;
      QRDBText3 : TQRDBText;
      QRDBText4 : TQRDBText;
      bbtnPrint : TBitBtn;
      QRDBText7 : TQRDBText;
      QRDBText8 : TQRDBText;
      ChildBand1 : TQRChildBand;
      ChildBand2 : TQRChildBand;
      ChildBand3 : TQRChildBand;
      QRDBText5 : TQRDBText;
      QRDBText2 : TQRDBText;
      QRDBText6 : TQRDBText;
      procedure bbtnRefreshClick(Sender : TObject);
      procedure bbtnCloseClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormDestroy(Sender : TObject);
      procedure DateRangeCheck(Sender : TObject);
      procedure bbtnAddClick(Sender : TObject);
      procedure bbtnSaveClick(Sender : TObject);
      procedure qrylistAfterScroll(DataSet : TDataSet);
      procedure bbtnDeleteClick(Sender : TObject);
      procedure FormCreate(Sender : TObject);
      procedure BD_STATEChange(Sender : TObject);
      procedure BD_DEVELOPERChange(Sender : TObject);
      procedure DateTimePicker4Change(Sender : TObject);
      procedure DateTimePicker3Change(Sender : TObject);
      procedure ComboBox1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbtnCheckClick(Sender : TObject);
      procedure BitBtn2Click(Sender : TObject);
      procedure ComboBox1Change(Sender : TObject);
      procedure CheckBox1Click(Sender : TObject);
      procedure UserSearch(Sender : TObject);
      procedure lbUserDblClick(Sender : TObject);
      procedure lbUserKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbtnPrintClick(Sender : TObject);
      procedure ChildBand2BeforePrint(Sender : TQRCustomBand;
         var PrintBand : Boolean);
   private
      { Private declarations }
      procedure ScreenInit(Obj : TComponent);
      procedure getScreenValue(cmd : TADOCommand; Obj : TComponent);
      procedure setScreenValue(qry : TADOQuery; Obj : TComponent);
   public
      { Public declarations }
   end;

var
   frmBoard : TfrmBoard;

implementation
uses
   GCCommon;

{$R *.dfm}

procedure TfrmBoard.bbtnRefreshClick(Sender : TObject);
begin
   try
      self.qrylist.Close;

      self.qrylist.Parameters.ParamByName('BD_INPUTDATE1').Value := FormatDateTime('yyyyMMdd', DateTimePicker1.date);
      self.qrylist.Parameters.ParamByName('BD_INPUTDATE2').Value := FormatDateTime('yyyyMMdd', DateTimePicker2.date);

      //if SameText(s_UserId, 'US001') then
      //self.qrylist.Parameters.ParamByName('BD_ID').Value := '%';
      //else
//      self.qrylist.Parameters.ParamByName('BD_ID').Value := Trim(searchID.Text) + '%';
      self.qrylist.Parameters.ParamByName('BD_NAME').Value := Trim(searchName.Text) + '%';

      if self.ComboBox1.ItemIndex < 0 then
         self.qrylist.Parameters.ParamByName('BD_STATE').Value := '%'
      else
         self.qrylist.Parameters.ParamByName('BD_STATE').Value := intTostr(self.ComboBox1.ItemIndex) + '%';

      self.qrylist.Open;

      if self.qrylist.RecordCount < 1 then
         ScreenInit(pl_view);

      self.qrylist.Filtered := false;
   except
   end;
end;

procedure TfrmBoard.bbtnCloseClick(Sender : TObject);
begin
   Close;
end;

procedure TfrmBoard.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TfrmBoard.FormDestroy(Sender : TObject);
begin
   frmBoard := nil;
end;

procedure TfrmBoard.DateRangeCheck(Sender : TObject);
begin
   if DateTimePicker1.Date > DateTimePicker2.Date then
      if Sender = DateTimePicker1 then
         DateTimePicker2.Date := DateTimePicker1.Date
      else
         DateTimePicker1.Date := DateTimePicker2.Date;

   self.bbtnRefresh.Click;
end;

procedure TfrmBoard.ScreenInit(Obj : TComponent);
var
   i : integer;
   Control : TControl;
begin
   for i := 0 to TWinControl(Obj).controlcount - 1 do
   begin
      Control := TWinControl(Obj).Controls[i];

      if (Control.ClassType = TPanel) then
      begin
         ScreenInit(Control);
      end;

      if Control.ClassType = TEdit then
         TEdit(Control).Clear;
      if Control.ClassType = TMemo then
         TMemo(Control).Clear;
   end;
end;

procedure TfrmBoard.getScreenValue(cmd : TADOCommand; Obj : TComponent);
var
   i, intValue : integer;
   Control : TControl;
begin
   for i := 0 to TWinControl(Obj).controlcount - 1 do
   begin
      try
         Control := TWinControl(Obj).Controls[i];

         if (Control.ClassType = TPanel) then
         begin
            getScreenValue(cmd, Control);
         end;

         // 해당 컴포넌트 이름에 맞는 파라미터가 존재하는지 검사..
         //if cmd.Parameters.FindParam(Control.Name) = nil then
         if pos(':' + Control.Name, cmd.CommandText) <= 0 then
            Continue;

         if Control.ClassType = TEdit then
            cmd.CommandText := StringReplace(cmd.CommandText, ':' + Control.Name, QuotedStr(Trim(TEdit(Control).Text)), [rfReplaceAll])
         else
            if Control.ClassType = TMemo then
            cmd.CommandText := StringReplace(cmd.CommandText, ':' + Control.Name, QuotedStr(Trim(TMemo(Control).Text)), [rfReplaceAll])
               //cmd.Parameters.ParamByName(Control.Name).Value := Trim(TMemo(Control).Text)
         else
            if Control.ClassType = TMaskEdit then
            cmd.CommandText := StringReplace(cmd.CommandText, ':' + Control.Name, QuotedStr(Trim(TMaskEdit(Control).Text)), [rfReplaceAll])
               //cmd.Parameters.ParamByName(Control.Name).Value := Trim(TMaskEdit(Control).Text)
         else
            if Control.ClassType = TComboBox then
            cmd.CommandText := StringReplace(cmd.CommandText, ':' + Control.Name, QuotedStr(intTostr(TComboBox(Control).ItemIndex)), [rfReplaceAll])
               //cmd.Parameters.ParamByName(Control.Name).Value := intTostr(TComboBox(Control).ItemIndex);
      except
         on e : exception do
         begin
            MessageDlgTimer(e.Message);
         end;
      end;
   end;
end;

procedure TfrmBoard.setScreenValue(qry : TADOQuery; Obj : TComponent);
var
   i : integer;
   Control : TControl;
begin
   for i := 0 to TWinControl(Obj).controlcount - 1 do
   begin
      Control := TWinControl(Obj).Controls[i];

      if (Control.ClassType = TPanel) then
      begin
         setScreenValue(qry, Control);
      end;

      if qry.FindField(TEdit(Control).Name) = nil then
         Continue;

      if Control.ClassType = TEdit then
         TEdit(Control).Text := qry.FieldByName(Control.Name).AsString
      else
         if Control.ClassType = TMemo then
         TMemo(Control).Text := qry.FieldByName(Control.Name).AsString
      else
         if Control.ClassType = TMaskEdit then
         TMaskEdit(Control).Text := qry.FieldByName(Control.Name).AsString
      else
         if Control.ClassType = TComboBox then
         TComboBox(Control).ItemIndex := qry.FieldByName(Control.Name).AsInteger;
   end;
end;

procedure TfrmBoard.bbtnAddClick(Sender : TObject);
begin
   self.qrylist.Append;

   ScreenInit(pl_view);

   BD_ID.Text := s_UserId;

   self.BD_NAME.SetFocus;
end;

procedure TfrmBoard.bbtnSaveClick(Sender : TObject);
var
   bm : TBookMark;
begin
   Screen.Cursor := crHourGlass;

   try
      bm := self.qrylist.GetBookmark;
      self.qrylist.DisableControls;

      if SameText(Trim(self.BD_ID.Text), EmptyStr) then
      begin
         MessageDlg('저장할 내용이 없습니다.' + #13 + #10 + '신규등록을 하시려면 신규버튼을 이용하여 작업하십시오.', mtInformation, [mbOK], 0);
         exit;
      end;

      with cmd do
      begin
         if SameText(Trim(BD_SEQ.Text), EmptyStr) then
         begin
            CommandText :=
               ' insert into DEVBOARD(BD_SEQ,BD_ID,BD_NAME,BD_DEVELOPER, '
               + ' BD_PHONE,BD_SUBJECT,BD_REQUEST,BD_RESPONSE,BD_INPUTDATE, '
               + ' BD_DEVDATE,BD_CHECKDATE,BD_STATE) '
               + ' SELECT ISNULL(MAX(BD_SEQ),0) + 1, '
               + ' :BD_ID,:BD_NAME,:BD_DEVELOPER, '
               + ' :BD_PHONE,:BD_SUBJECT,:BD_REQUEST,:BD_RESPONSE,CONVERT(VARCHAR(8),GETDATE(),112), '
               + ' :BD_DEVDATE,:BD_CHECKDATE,CONVERT(NUMERIC,:BD_STATE) FROM DEVBOARD ';
         end
         else
         begin
            CommandText :=
               ' UPDATE DEVBOARD SET '
               + ' BD_ID = :BD_ID, '
               + ' BD_NAME = :BD_NAME, '
               + ' BD_DEVELOPER = :BD_DEVELOPER, '
               + ' BD_PHONE = :BD_PHONE, '
               + ' BD_SUBJECT = :BD_SUBJECT, '
               + ' BD_REQUEST = :BD_REQUEST, '
               + ' BD_RESPONSE = :BD_RESPONSE, ';

            if BD_DEVDATE.Visible then
               CommandText := CommandText + ' BD_DEVDATE = :BD_DEVDATE, ';

            if BD_CHECKDATE.Visible then
               CommandText := CommandText + ' BD_CHECKDATE = :BD_CHECKDATE, ';

            CommandText := CommandText + ' BD_STATE = CONVERT(NUMERIC,:BD_STATE) '
               + ' WHERE BD_SEQ = CONVERT(NUMERIC, :BD_SEQ) '
         end;
         cmd.Prepared := False;
         cmd.ParamCheck := False;
         cmd.Parameters.Clear;

         getScreenValue(cmd, pl_view);

         Execute;

         bbtnRefresh.Click;
      end;
   finally
      Screen.Cursor := crDefault;

      self.qrylist.EnableControls;
      if self.qrylist.BookmarkValid(bm) then
         self.qrylist.GotoBookmark(bm);

      self.qrylist.FreeBookmark(bm);
      bm := nil;

   end;
end;

procedure TfrmBoard.qrylistAfterScroll(DataSet : TDataSet);
begin
   setScreenValue(qrylist, pl_view);

   // 접수상태일때만 수정가능...
   pl_request.Enabled := (BD_STATE.ItemIndex < 1);

   // 관리자인경우 수정불가이면 수정가능으로 변경시켜준다.
   if not pl_request.Enabled then
      pl_request.Enabled := SameText(s_UserId, 'US001');

   // 관리자가 아니고..확인요청자료인경우 확인처리버튼 보여주기..
   bbtnCheck.Visible := (BD_STATE.ItemIndex = 3) and not SameText(s_UserId, 'US001');

   // 신규요청 상태인자료만 삭제가능..
   bbtnDelete.Enabled := (BD_STATE.ItemIndex < 1);

   // 관리자가 아닐경우 조치내용이 없으면 보여주지 않음..
   if not SameText(s_UserId, 'US001') then
      pl_response.Visible := not SameText(Trim(BD_RESPONSE.Text), EmptyStr);

   // 관리자인경우 처리내역 나타나게한다.
   if not pl_response.Visible then
      pl_response.Visible := SameText(s_UserId, 'US001');
end;

procedure TfrmBoard.bbtnDeleteClick(Sender : TObject);
begin
   with cmd do
   begin
      CommandText := ' DELETE DEVBOARD WHERE BD_SEQ = CONVERT(NUMERIC,:BD_SEQ) '; //+ BD_SEQ.Text;
      getScreenValue(cmd, pl_view);
      Execute;

      //pl_response.Visible := Not SameText(Trim(BD_RESPONSE.Text), EmptyStr);

      bbtnRefresh.Click;
   end;
end;

procedure TfrmBoard.FormCreate(Sender : TObject);
begin
   DateTimePicker1.DateTime := dateutils.StartOfTheMonth(now);
   DateTimePicker2.DateTime := now;
   DateTimePicker3.DateTime := now;
   DateTimePicker4.DateTime := now;

   BD_RESPONSE.ReadOnly := not SameText(s_UserId, 'US001');
   BD_STATE.Enabled := SameText(s_UserId, 'US001');

   searchID.Text := s_UserId;

   bbtnRefresh.Click;
end;

procedure TfrmBoard.BD_STATEChange(Sender : TObject);
begin
   // 완료를 선택한경우 완료일자 설정받도록...
   Label9.Visible := (BD_STATE.ItemIndex = 4);
   BD_CHECKDATE.Visible := (BD_STATE.ItemIndex = 4);
   DateTimePicker3.Visible := (BD_STATE.ItemIndex = 4);

   if BD_CHECKDATE.Visible then
      BD_CHECKDATE.Text := FormatDateTime('yyyyMMdd', now)
   else
      BD_CHECKDATE.Text := EmptyStr;

end;

procedure TfrmBoard.BD_DEVELOPERChange(Sender : TObject);
begin
   Label10.Visible := not SameText(Trim(BD_DEVELOPER.Text), EmptyStr);
   BD_DEVDATE.Visible := Label10.Visible;
   DateTimePicker4.Visible := Label10.Visible;

   if BD_DEVDATE.Visible then
      BD_DEVDATE.Text := FormatDateTime('yyyyMMdd', now)
   else
      BD_DEVDATE.Text := EmptyStr;
end;

procedure TfrmBoard.DateTimePicker4Change(Sender : TObject);
begin
   BD_DEVDATE.Text := FormatDateTime('yyyyMMdd', DateTimePicker4.Date);
end;

procedure TfrmBoard.DateTimePicker3Change(Sender : TObject);
begin
   BD_CHECKDATE.Text := FormatDateTime('yyyyMMdd', DateTimePicker3.Date);
end;

procedure TfrmBoard.ComboBox1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Delete then
      ComboBox1.ItemIndex := -1;
end;

procedure TfrmBoard.bbtnCheckClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   try
      BD_STATE.ItemIndex := 4;
      BD_CHECKDATE.Text := FormatDateTime('yyyyMMdd', now);
      self.bbtnSave.Click;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TfrmBoard.BitBtn2Click(Sender : TObject);
begin
   MessageDlg('※ 신규요청자료만 수정가능하며 접수후 추가사항은 신규접수 바랍니다.' + #13 + #10 + '※ 수정사항 반영이 끝난후 확인요청자료는 확인 처리버튼을 이용하여 처리바랍니다.' + #13 + #10 + '※ 전화번호란에는 사내 내선번호를 입력바랍니다.' + #13 + #10 + '※ 요청자란에 요청내용을 작성하시는 분의 성함을 입력 바랍니다.', mtInformation, [mbOK], 0);
end;

procedure TfrmBoard.ComboBox1Change(Sender : TObject);
begin
   self.bbtnRefresh.Click;
end;

procedure TfrmBoard.CheckBox1Click(Sender : TObject);
begin
   if self.CheckBox1.Checked then
   begin
      self.ComboBox1.ItemIndex := -1;
      self.searchID.Clear;
   end
   else
   begin
      self.ComboBox1.ItemIndex := 4;
      self.searchID.Text := s_UserId;
   end;

   self.bbtnRefresh.Click;
end;

procedure TfrmBoard.UserSearch(Sender : TObject);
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
                  '   AND ISNULL(A.RET_DTE,'''') = '''' ';
               // 아이디로 검색하면..
               if (Sender = BD_ID) or (Sender = searchID) then
                  Text := Text + '   AND A.ID LIKE ' + QuotedStr(Trim(TEdit(Sender).Text) + '%')
               else                               // 이름으로 검색하면..
                  Text := Text + '   AND A.NM LIKE ' + QuotedStr(Trim(TEdit(Sender).Text) + '%');
            end;
            Open;
            if not isEmpty then
            begin
               if RecordCount = 1 then
               begin
                  // 등록자 아이디나 이름 검색이었다면..
                  if (Sender = BD_ID) or (Sender = BD_NAME) then
                  begin
                     // 검색된 자료가 1건이면 작성자 아이디와 이름을 설정한다.
                     self.BD_ID.Text := Fields[0].AsString;
                     self.BD_NAME.Text := Fields[1].AsString;
                  end
                  else
                  begin
                     // 검색기준 아이디와 이름에 설정한다.
                     self.searchID.Text := Fields[0].AsString;
                     self.searchName.Text := Fields[1].AsString;
                  end;
               end
               else
               begin
                  // 자료가 1건 이상일경우 리스틀 보여주기위한 부분...
                  self.lbUser.Clear;
                  self.lbSearchUser.Clear;
                  while not Eof do
                  begin
                     // 유저 목록을 설정한다.
                     self.lbSearchUser.Items.Add(Fields[0].asString + ' / ' + Fields[1].asString + ' / ' + Fields[2].asString);
                     self.lbUser.Items.Add(Fields[0].asString + ' / ' + Fields[1].asString + ' / ' + Fields[2].asString);
                     Next;
                  end;

                  // 작성자 검색이면..
                  if (Sender = BD_ID) or (Sender = BD_NAME) then
                     self.lbUser.Visible := (self.lbUser.Count > 0)
                  else                            // 검색기준으로 사용할 작성자 검색이면..
                     self.lbSearchUser.Visible := (self.lbSearchUser.Count > 0);

                  // 디스플레이된 목록에 포커스를 이동한다.
                  if self.lbUser.Visible then
                     self.lbUser.SetFocus;

                  if self.lbSearchUser.Visible then
                     self.lbSearchUser.SetFocus;
               end;
            end;
            Close;
         end;
      except
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TfrmBoard.lbUserDblClick(Sender : TObject);
var
   p : integer;
   data : string;
begin
   if TListBox(Sender).ItemIndex >= 0 then
   begin
      data := TListBox(Sender).Items[TListBox(Sender).ItemIndex];

      p := pos('/', data) - 1;
      if Sender = lbUser then
         self.BD_ID.Text := Trim(Copy(data, 1, p))
      else
         self.searchID.Text := Trim(Copy(data, 1, p));
      delete(data, 1, p + 1);

      p := pos('/', data) - 1;
      if Sender = lbUser then
         self.BD_NAME.Text := Trim(Copy(data, 1, p))
      else
         self.searchName.Text := Trim(Copy(data, 1, p));
      delete(data, 1, p + 1);

      if Sender = lbUser then
         BD_PHONE.SetFocus
      else
         bbtnRefresh.SetFocus;
   end;

   TListBox(Sender).Visible := False;
end;

procedure TfrmBoard.lbUserKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      TListBox(Sender).OnDblClick(Sender);
end;

procedure TfrmBoard.FormKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_Return then
      if self.ActiveControl.ClassType <> TMemo then
         perform(WM_NEXTDLGCTL, 0, 0);
end;

procedure TfrmBoard.bbtnPrintClick(Sender : TObject);
begin
   self.QuickRep1.PreviewModal;
end;

procedure TfrmBoard.ChildBand2BeforePrint(Sender : TQRCustomBand;
   var PrintBand : Boolean);
begin
   PrintBand := not SameText(Trim(qrylist.FieldByName('BD_RESPONSE').AsString), EmptyStr);
end;

end.
