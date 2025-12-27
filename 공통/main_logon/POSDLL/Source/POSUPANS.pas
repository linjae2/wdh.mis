unit POSUPANS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids, IniFiles, Consts, Variants,
  UltraGrid;

type
  TPOSFPANS = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Splitter1: TSplitter;
    Panel1: TPanel;
    BitBtnWriteNotice: TBitBtn;
    BitBtnViewNotice: TBitBtn;
    Panel2: TPanel;
    BitBtnWRITE: TBitBtn;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    BitBtnRES: TBitBtn;
    BitBtnRELAY: TBitBtn;
    BitBtnDELETE: TBitBtn;
    BitBtnDeleteNotice: TBitBtn;
    Splitter2: TSplitter;
    GroupBox: TGroupBox;
    Image1: TImage;
    LabelFILENAME: TLabel;
    OpenDialog: TOpenDialog;
    SaveDialog: TSaveDialog;
    BitBtnREG: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn4: TBitBtn;
    BitBtnPrintNotice: TBitBtn;
    BitBtn6: TBitBtn;
    Panel3: TPanel;
    BitBtnReloadNotice: TBitBtn;
    ComboBox1: TComboBox;
    LabelTotalCnt: TLabel;
    ImagePAN: TImage;
    LabelFILENAME_PAN: TLabel;
    BitBtnREG_PAN: TBitBtn;
    Memo1: TRichEdit;
    Memo2: TRichEdit;
    BitBtn5: TBitBtn;
    BitBtn11: TBitBtn;
    BitBtnCLOSE2: TBitBtn;
    BitBtn12: TBitBtn;
    BitBtn13: TBitBtn;
    BitBtnCLOSE1: TBitBtn;
    Label2: TLabel;
    BitBtn15: TBitBtn;
    BitBtn16: TBitBtn;
    BitBtnZoomInNotice: TBitBtn;
    BitBtnZoomOutNotice: TBitBtn;
    UltraGridNOTICE: TUltraGrid;
    StringGrid2: TStringGrid;
    Image2: TImage;
    LabelMAIL: TLabel;
    Panel4: TPanel;
    TimerMAIL: TTimer;
    TabSheet3: TTabSheet;
    Panel5: TPanel;
    GroupBox1: TGroupBox;
    Memo3: TRichEdit;
    Splitter3: TSplitter;
    UltraGridPDS: TUltraGrid;
    Panel6: TPanel;
    EditSEARCH: TEdit;
    SpeedButton1: TSpeedButton;
    BitBtn1: TBitBtn;
    ImagePDS: TImage;
    LabelPDS: TLabel;
    BitBtnVIEWPDS: TBitBtn;
    BitBtn7: TBitBtn;
    BitBtn9: TBitBtn;
    BitBtnDeletePDS: TBitBtn;
    procedure BitBtnWriteNoticeClick(Sender: TObject);
    procedure BitBtnWRITEClick(Sender: TObject);
    procedure BitBtnCLOSE2Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure RadioButton1Click(Sender: TObject);
    procedure RadioButton2Click(Sender: TObject);
    procedure BitBtnDeleteNoticeClick(Sender: TObject);
    procedure BitBtnDELETEClick(Sender: TObject);
    procedure BitBtnViewNoticeClick(Sender: TObject);
    procedure BitBtnRESClick(Sender: TObject);
    procedure BitBtnRELAYClick(Sender: TObject);
    procedure Image1DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure StringGrid2SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure BitBtn2Click(Sender: TObject);
    procedure StringGrid2DblClick(Sender: TObject);
    procedure BitBtn4Click(Sender: TObject);
    procedure BitBtn5Click(Sender: TObject);
    procedure BitBtnPrintNoticeClick(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure BitBtnReloadNoticeClick(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
    procedure ComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn11Click(Sender: TObject);
    procedure StringGrid2KeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtnREG_PANClick(Sender: TObject);
    procedure BitBtnREGClick(Sender: TObject);
    procedure StringGrid2Click(Sender: TObject);
    procedure BitBtn15Click(Sender: TObject);
    procedure BitBtn16Click(Sender: TObject);
    procedure BitBtnZoomInNoticeClick(Sender: TObject);
    procedure BitBtnZoomOutNoticeClick(Sender: TObject);
    procedure ImagePANClick(Sender: TObject);
    procedure Image1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure UltraGridNOTICEClick(Sender: TObject);
    procedure UltraGridNOTICEKeyPress(Sender: TObject; var Key: Char);
    procedure TimerMAILTimer(Sender: TObject);
    procedure Image2Click(Sender: TObject);
    procedure UltraGridPDSClick(Sender: TObject);
    procedure ImagePDSClick(Sender: TObject);
    procedure BitBtnVIEWPDSClick(Sender: TObject);
    procedure BitBtn7Click(Sender: TObject);
    procedure BitBtnDeletePDSClick(Sender: TObject);
    procedure BitBtn9Click(Sender: TObject);
    procedure UltraGridPDSKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButton1Click(Sender: TObject);
    procedure EditSEARCHKeyPress(Sender: TObject; var Key: Char);
  private
    LoginTime: String;
    { Private declarations }
    WorkDir: string;
    AttachFiles: TStringList;
    procedure DownLoad;
    procedure DownLoad_PAN;
    procedure DownLoad_PDS;
    function Execute: Integer;
    function Execute_PAN: Integer;
    function Execute_PDS: Integer;
    procedure CopyFile(const SourceName, DestName: string);
    procedure ViewNotice(const ARow: Integer);
    procedure ViewPDS(const ARow: INteger);
    function GetFileIcon(const FileName: TFileName): HIcon;

    procedure SearchPDS(const SearchText: String);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    OwnerHandle: THandle;
    procedure ALLDrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure GetNotice;
    procedure GetPdsList();
    function GetNewMail(): Integer;
    function GetOldMail(): Integer;
    procedure GetDetail(Row: Integer; Sender: TObject);
  end;

var
  POSFPANS: TPOSFPANS;

  IsMailMode: Boolean;

implementation

uses POSUPANN, POSUMAIL, poswms_c, POSUMAIN,
  FmxUtils, POSUSEND, POSUQPAN, POSUQMAL, UNITVDEO, POSUPHON, smrposwms_c,
  ComFunc, ConfirmUnit, ShellAPI, POSUPDS, DataModuleUnit, DLLUnit, fileCtrl;

{$R *.DFM}

const
  N_FROMDATE = 0;
  N_TITLE    = 1;
  N_WRITER   = 2;
  N_TODATE   = 3;
  N_WORKER   = 4;
  N_READED   = 5;
  N_FILENAME = 6;
  N_ATTACH   = 7;

resourcestring
  MAIL_FORMAT = '%d 개의 새 메일이 있습니다.';
  NOMAIL_FORMAT = '수신된 새 메일이 없습니다.';

function INI_HANDLE(Operation, ExtName, Path: string): string;
begin
  with TIniFile.Create('..\cfg\ocs.ini') do try
    if Operation = 'READ' then
      Result := ReadString('ExecFile_Management', ExtName, '')
    else if Operation = 'WRITE' then
      WriteString('ExecFile_Management', ExtName, Path);
  finally
    Free;
  end;
end;

procedure TPOSFPANS.BitBtnWriteNoticeClick(Sender: TObject);
begin
  with TPOSFPANN.Create(Self) do try
    ShowModal();
  finally
    Free;
  end;
end;

procedure TPOSFPANS.BitBtnCLOSE2Click(Sender: TObject);
begin
  coen := 'Not_Continue';
  Close;
end;

procedure TPOSFPANS.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if coen = '' then coen := 'Not_Continue';
end;

procedure TPOSFPANS.StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
end;

procedure TPOSFPANS.ALLDrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
var
  StartPos_l, StartPos_t: Integer;
begin
  if gdFixed in State then begin
    with (Sender as TStringGrid).Canvas do begin
      //Font.Style := Font.Style + [fsBold];
      FillRect(Rect);
      StartPos_l := Rect.Left + trunc(((Rect.Right - Rect.Left) -
        TextWidth((Sender as TStringGrid).Cells[Col, Row])) / 2);
      StartPos_t := Rect.Top + trunc(((Rect.Bottom - Rect.Top) -
        TextHeight((Sender as TStringGrid).Cells[Col, Row])) / 2);
      TextOut(StartPos_l, StartPos_t, (Sender as TStringGrid).Cells[Col, Row]);
    end;
  end;
end;

procedure TPOSFPANS.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
    
  ComboBox1.ItemIndex := 1;
  {
  i := ComboBox1.Items.IndexOf('업무관련 공지사항');
  if i > -1 then ComboBox1.ItemIndex := i
  else ComboBox1.ItemIndex := 0;
  }

  //게시판을 가져온다.
  GetNotice;

  //우편함을 가져온다.
  if GetNewMail() <= 0 then begin
  //새로온 메일이 없으면 기존에 읽은 메일을 보여준다.
    RadioButton2.Checked := True;
    GetOldMail;
  end;

  GetPdsList();
end;

procedure TPOSFPANS.GetNotice;
var
  i, cnt: integer;
  va_workdate, va_rsltname, va_hname: Variant;
  va_deptname, va_enddate, va_userid: Variant;
  va_count9, va_afilename, va_aextension: Variant;
begin
  Memo1.Clear;
  LabelFILENAME_PAN.Caption := '';
  LabelFILENAME_PAN.Hint := '';
  ImagePAN.Visible := False;

  BitBtnREG_PAN.Enabled := False;
  
  try
    Screen.Cursor := crHourGlass;

    if ComboBox1.ItemIndex = -1 then ComboBox1.ItemIndex := 0; //default

    UltraGridNOTICE.Clear();
    UltraGridNOTICE.RowCount := 2;
    LabelTotalCnt.Caption := '0 건';

    cnt := wms_dta_pannt(IntToStr(ComboBox1.ItemIndex - 1),
      va_workdate, va_rsltname, va_hname,
      va_deptname, va_enddate, va_userid,
      va_count9, va_afilename, va_aextension);
    RPC_ERROR('wms_dta_pannt', cnt);
    if cnt <= 0 then exit;

    LabelTotalCnt.Caption := IntToStr(cnt) + ' 건';
    if cnt > 0 then
      UltraGridNOTICE.RowCount := cnt + 1;

    //가져온 값을 화면에 보낸다.
    with UltraGridNOTICE do begin
      for i := 1 to cnt do begin
        Cells[N_FROMDATE, i] := va_workdate[i - 1];
        Cells[N_TITLE, i] := va_rsltname[i - 1];
        Cells[N_WRITER, i] := va_hname[i - 1] + '/' + va_deptname[i - 1];
        Cells[N_TODATE, i] := va_enddate[i - 1];
        Cells[N_WORKER, i] := va_userid[i - 1];

        if StrToInt(va_count9[i - 1]) >= 200 then
          Cells[N_READED, i] := '★ ' + va_count9[i-1] //PADDING(va_count9[i - 1], 3, ' ', 'L') + ' ★'
        else if StrToInt(va_count9[i - 1]) >= 100 then
          Cells[N_READED, i] := '▲ ' + va_count9[i-1] //PADDING(va_count9[i - 1], 3, ' ', 'L') + ' ▲'
        else
          Cells[N_READED, i] := va_count9[i-1]; //PADDING(va_count9[i - 1], 3, ' ', 'L');

        if (va_afilename[i - 1] <> '') then
          Cells[N_FILENAME, i] := va_afilename[i - 1] + va_aextension[i - 1];
        if Cells[N_FILENAME, i] <> '' then Cells[N_ATTACH, i] := '【첨】';
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TPOSFPANS.GetNewMail(): Integer;
var
  i: integer;
  va_workdate, va_rsltname, va_hname, va_deptname,
    va_userid, va_filename, va_extension: Variant;
begin
  try
    Screen.Cursor := crHourGlass;

    Clear_Record(StringGrid2);
    StringGrid2.RowCount := 2;

    Result := wms_dta_mailt01(g_userid,
      va_workdate, va_rsltname, va_hname, va_deptname,
      va_userid, va_filename, va_extension);
    if RPC_ERROR('wms_dta_mailt01', Result) then Exit;

    if Result > 0 then begin
      LabelMAIL.Caption := Format(MAIL_FORMAT, [Result]);
      LabelMAIL.Font.Color := clBlue;
      TimerMAIL.Enabled := True;
    end
    else begin
      LabelMAIL.Caption := NOMAIL_FORMAT;
      LabelMAIL.Font.Color := clWindowText;
      TimerMAIL.Enabled := False;
    end;
        
    if Result <= 0 then Exit;

    //가져온 값의 총갯수를 보낸다.
    StringGrid2.RowCount := Result + 1;

    //가져온 값을 화면에 보낸다.
    with StringGrid2 do begin
      for i := 1 to Result do begin
        Cells[0, i] := va_workdate[i - 1];
        Cells[1, i] := MakeDelphiStr(va_rsltname[i - 1]);
        Cells[2, i] := va_hname[i - 1];
        Cells[3, i] := va_deptname[i - 1];
        Cells[4, i] := '';
        Cells[5, i] := va_userid[i - 1];
        if (va_filename[i - 1] <> '') then
          Cells[6, i] := va_filename[i - 1] + va_extension[i - 1];
        if Cells[6, i] <> '' then Cells[7, i] := '【첨】';
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TPOSFPANS.GetOldMail(): Integer;
var
  i: integer;
  va_workdate, va_rsltname, va_hname, va_deptname,
    va_recdate, va_userid, va_filename, va_extension: Variant;
begin
  try
    Screen.Cursor := crHourGlass;

    Clear_Record(StringGrid2);
    StringGrid2.RowCount := 2;

    Result := wms_dta_mailt02(g_Userid,
      va_workdate, va_rsltname, va_hname,
      va_deptname, va_recdate, va_userid,
      va_filename, va_extension);
    RPC_ERROR('wms_dta_mailt02', Result);
    if Result <= 0 then Exit;

    //가져온 값의 총갯수를 보낸다.
    StringGrid2.RowCount := Result + 1;
    //가져온 값을 화면에 보낸다.
    with StringGrid2 do begin
      for i := 1 to Result do begin
        Cells[0, i] := va_workdate[i - 1];
        Cells[1, i] := MakeDelphiStr(va_rsltname[i - 1]);
        Cells[2, i] := va_hname[i - 1];
        Cells[3, i] := va_deptname[i - 1];
        Cells[4, i] := va_recdate[i - 1];
        Cells[5, i] := va_userid[i - 1];
        if (va_filename[i - 1] <> '') and (va_extension[i - 1] <> '') then
          StringGrid2.Cells[6, i] := va_filename[i - 1] + va_extension[i - 1];
        if Cells[6, i] <> '' then Cells[7, i] := '【첨】';
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.RadioButton1Click(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    LabelFILENAME.Caption := '';
    LabelFILENAME.Hint := '';
    BitBtnREG.Enabled := False;
    Image1.Visible := False;
    Memo2.Text := '';
    GetNewMail;

    LabelFILENAME.Caption := '';
    LabelFILENAME.Hint := '';
    BitBtnREG.Enabled := False;
    Memo2.clear;
    Image1.Visible := False;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.RadioButton2Click(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    LabelFILENAME.Caption := '';
    LabelFILENAME.Hint := '';
    BitBtnREG.Enabled := False;
    Image1.Visible := False;
    Memo2.Text := '';
    GetOldMail;

    LabelFILENAME.Caption := '';
    LabelFILENAME.Hint := '';
    BitBtnREG.Enabled := False;
    Memo2.clear;
    Image1.Visible := False;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.BitBtnDeleteNoticeClick(Sender: TObject);
var
  cnt: integer;
begin
  if UltraGridNOTICE.Cells[N_FROMDATE, UltraGridNOTICE.Row] = '' then Exit;

  if UltraGridNOTICE.Cells[N_WORKER, UltraGridNOTICE.Row] <> g_Userid {POSFPANS.USERID} then begin
    MessageBox(Handle, PChar('삭제 권한이 없습니다.'), PChar('삭제'),
      MB_OK + MB_ICONSTOP);
    Exit;
  end;

  if MessageBox(Handle, PChar('게시물을 삭제합니다.'#13#13'삭제하시겠습니까?'),
    PChar('삭제'), MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) = ID_NO then Exit;

  Screen.Cursor := crHourGlass;
  try
    cnt := wms_dta_pann_del(UltraGridNOTICE.Cells[N_FROMDATE, UltraGridNOTICE.Row], g_Userid {POSFPANS.USERID});
    if RPC_ERROR('wms_dta_pann_del', cnt) then Exit;
    //다시조회한다.
    GetNotice;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.ViewNotice(const ARow: Integer);
var
  cnt: integer;
  va_text: Variant;
  tmp_count, str: string;
  AIcon: TIcon;
begin
  with UltraGridNOTICE do begin
    if Cells[N_FROMDATE, ARow] = '' then Exit;

    Screen.Cursor := crHourGlass;
    try
      // 내용 가져오기
      cnt := wms_dta_pann_text(Cells[N_FROMDATE, ARow], Cells[N_WORKER, ARow], va_text);
      if RPC_ERROR('wms_dta_pann_text', cnt) then Exit;
      //첨부파일 여부

      LabelFILENAME_PAN.Caption := Cells[N_FILENAME, ARow];
      ImagePAN.Visible := Cells[N_FILENAME, ARow] <> '';
      if Cells[N_FILENAME, ARow] <> '' then begin
        AIcon := TIcon.Create();
        try
          AIcon.Handle := GetFileIcon(Cells[N_FILENAME, ARow]);
          ImagePAN.Picture.Icon.Assign(AIcon);
        finally
          AIcon.Free;
        end;
      end;

      // 자신이 쓴 글에는 카운트 하지 않는다.
      if Cells[N_WORKER, ARow] <> g_userid then begin
        //정상적으로 조회되었으면 조회횟수를 증가시킨다.
        cnt := wms_dta_pann_up(Cells[N_FROMDATE, ARow], Cells[N_WORKER, ARow]);
        if RPC_ERROR('wms_dta_pann_up', cnt) then Exit;
        
        str := '';
        tmp_count := Cells[N_READED, ARow];
        for cnt := Length(tmp_count) downto 1 do
          if tmp_count[cnt] in ['0'..'9'] then str := tmp_count[cnt] + str
          else Break;

        if StrToInt(str) + 1 >= 200 then
          Cells[N_READED, ARow] := '★ ' + IntToStr(StrToInt(str) + 1)
        else if StrToInt(str) + 1 >= 100 then
          Cells[N_READED, ARow] := '▲ ' + IntToStr(StrToInt(str) + 1)
        else
          Cells[N_READED, ARow] := IntToStr(StrToInt(str) + 1);
      end;

      //화면에 보낸다.
      Memo1.Lines.Clear;
      Memo1.Lines.Text := MakeDelphiStr(va_text[0]);
      Memo1.SelStart := 0;
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TPOSFPANS.BitBtnViewNoticeClick(Sender: TObject);
begin
  ViewNotice(UltraGridNOTICE.Row);
end;

procedure TPOSFPANS.BitBtnRESClick(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    if StringGrid2.Cells[2, StringGrid2.Row] = '' then exit;

    POSFMAIL := TPOSFMAIL.Create(Self);
    try
      POSFMAIL.Edit1.Text := StringGrid2.Cells[2, StringGrid2.Row];
      POSFMAIL.LabelUSERID.Caption := StringGrid2.Cells[5, StringGrid2.Row];
      POSFMAIL.Edit2.Text := '(답장)' + StringGrid2.Cells[1, StringGrid2.Row];
      POSFMAIL.hint := '답장';
      POSFMAIL.rwsFlag := 1; //답장
      POSFMAIL.ShowModal;
    finally
      FreeAndNil(POSFMAIL);
    end;

    //다시조회한다.
    if StringGrid2.Cells[4, StringGrid2.Row] = '' then
      GetNewMail()
    else
      GetOldMail;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.BitBtnRELAYClick(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    if StringGrid2.Cells[2, StringGrid2.Row] = '' then exit;
    
    //일단 내용을 화면상에 가져온다.
    GetDetail(StringGrid2.Row, Sender);

    POSFMAIL := TPOSFMAIL.Create(Self);
    try
      POSFMAIL.Edit2.Text := '(재전송)' + StringGrid2.Cells[1, StringGrid2.Row];
      POSFMAIL.Memo1.Text := Memo2.Text;
      POSFMAIL.rwsFlag := 2; //재전송
      POSFMAIL.hint := '재전송';

      DownLoad;
      POSFMAIL.LabelFileName.Hint := TempDir + LabelFILENAME.Caption;
      POSFMAIL.LabelFileName.Caption := LabelFILENAME.Caption;
      POSFMAIL.ShowModal;
    finally
      FreeAndNil(POSFMAIL);
    end;

    //다시조회한다.
    if StringGrid2.Cells[4, StringGrid2.Row] = '' then
      GetNewMail
    else
      GetOldMail;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.BitBtnWRITEClick(Sender: TObject);
begin
  try
    Screen.Cursor := crHourGlass;

    POSFMAIL := TPOSFMAIL.Create(Self);
    try
      POSFMAIL.rwsFlag := 3; //편지쓰기
      POSFMAIL.ShowModal;
    finally
      FreeAndNil(POSFMAIL);
    end;
    
    //다시조회한다.
    if StringGrid2.Cells[4, StringGrid2.Row] = '' then
      GetNewMail()
    else
      GetOldMail;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.BitBtnDELETEClick(Sender: TObject);
var
  rows: integer;
begin
  if StringGrid2.Cells[0, StringGrid2.Row] = '' then Exit;
  
  if MessageBox(Handle, PChar('선택하신 메일을 삭제하시겠습니까?'), PChar('메일 삭제'),
              MB_YESNO+MB_ICONQUESTION) = ID_NO then Exit;

  try
    Screen.Cursor := crHourGlass;

    rows := wms_dta_mail_del(StringGrid2.Cells[0, StringGrid2.Row], //workdate
      StringGrid2.Cells[5, StringGrid2.Row]); //userid
    if RPC_ERROR('wms_dta_mail_del', rows) then Exit;
    {
    if dce_error(msg) <> 0 then begin
        MessageDlg('RPC ERROR :wms_dta_mail_del'+ chr(13)+msg,mtError,[mbOK],0); exit;
    end;

    if rows < 0 then begin
        MessageDlg('DataBase Error ==> ' + IntToStr(rows),mtError,[mbOK],0); exit;
    end;
    }

    //다시조회한다.
    if StringGrid2.Cells[4, StringGrid2.Row] = '' then
      GetNewMail()
    else
      GetOldMail;

    MessageBox(Handle, PChar('메일이 삭제되었습니다.'), PChar('삭제'), MB_OK+MB_ICONINFORMATION);
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.DownLoad;
var
  l_file_size, rows, i: Longint;
  p_file: Pointer;
  F: file of Byte;
  v_workdate, v_userid: string;
  va_filename, va_extension: Variant;
  AmtTransferred: Integer;
begin
  try
    Screen.Cursor := crHourGlass;

    if LabelFILENAME.Caption = '' then Exit;
    SetCurrentDir(TempDir);
    //PanelM.Caption :=  'temp 생성시:  '+GetCurrentDir;
    {TempDIR        :=  GetCurrentDir +'\';}
    v_workdate := StringGrid2.Cells[0, StringGrid2.Row];
    v_userid := StringGrid2.Cells[5, StringGrid2.Row];

    rows := wms_dta_file_s(' mdxmailt ', //v_table: String;
      v_workdate, //'yyyy/mm/dd hh24:mi:ss'
      v_userid,
      va_filename,
      va_extension,
      l_file_size,
      p_file);
    if rows <= 0 then exit;
    if l_file_size > 0 then begin
      //여기서 path 지정 확인
      AssignFile(F, LabelFILENAME.Caption);
      try
        Rewrite(F);
        BlockWrite(F, p_file^, l_file_size, AmtTransferred);
      finally
        CloseFile(F);

        FreeMem(p_file);
      end;

      if l_file_size < AmtTransferred then begin
        MessageDLG('Loading Error' + chr(13) + 'File 내려받기 중 실패!', mtError, [mbOk], 0);
        LabelFILENAME.Hint := '';
        Exit;
      end;
    end
    else begin
      MessageDLG('Loading Error' + chr(13) + 'File 내려받기 중 실패!', mtError, [mbOk], 0);
      LabelFILENAME.Hint := '';
      Exit;
    end;
    AttachFiles.Add(LabelFILENAME.Caption);

  finally
    Screen.Cursor := crDefault;
  end;
end;

function TPOSFPANS.Execute: Integer;
var
  ExecFileName: string;
  ToFile: string;
begin
  if LabelFILENAME.Caption = '' then exit;

  case CustomMessageBox('첨부 파일', '메일에 첨부된 파일을 열거나 다른 이름으로 저장하실 수 있습니다.') of
    // 열기
    ID_OK: begin
        ShellExecute(Handle, nil, PChar(TempDir + LabelFileName.Caption), nil, nil, SW_SHOWNORMAL);
      end;
    // 저장
    ID_YES: begin
        SaveDialog.FileName := LabelFileName.Caption;
        if SaveDialog.Execute then begin
          ToFile := SaveDialog.FileName;
          CopyFile(TempDir + LabelFileName.Caption, ToFile);
        end;
      end;
    // 취소
    ID_CANCEL: ;
  end;

  {
  try
    Screen.Cursor := crHourGlass;
    Result := 0;

    if UpperCase( LabelFILENAME.Hint ) <> 'EXE' then begin
      ExecFileName := INI_HANDLE( 'READ', UpperCase( LabelFILENAME.Hint ), '' );

      if ExecFileName = '' then begin
        if ( MessageDLG( '연결 프로그램이 등록되어 있지 않습니다.' + chr( 13 ) + chr( 13 ) +
          '연결 프로그램을 등록하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0 ) = mrYes ) then
            begin
          OpenDialog.Title := '연결 프로그램 찾기';
          if OpenDialog.Execute then ExecFileName := OpenDialog.FileName;
          INI_HANDLE( 'WRITE', UpperCase( LabelFILENAME.Hint ), ExecFileName );
        end
        else
          exit;
      end;
      //## 예전에 등록된 연결 프로그램이 잘못지정되어 있는지 확인
      //PanelM.Caption :=  'file : ' + TempDIR+LabelFILENAME.Caption +
      //                       '---   exe  : '+ ExecFileName ;
      Result := ExecuteFile( ExecFileName, TempDIR + LabelFILENAME.Caption, '', SW_SHOW );
    end
    else begin
      if ( MessageDLG( '실행 파일을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0 ) = mrYes )
        then begin
        SaveDialog.FileName := LabelFILENAME.Caption;
        if SaveDialog.Execute then begin
          ToFile := SaveDialog.FileName;
          CopyFile( TempDIR + LabelFILENAME.Caption, ToFile ); // Full Path +File NAME
        end;
      end;
      Result := ExecuteFile( TempDIR + LabelFILENAME.Caption, '', '', SW_SHOW );
    end;
  finally
    Screen.Cursor := crDefault;
  end;
  }
end;

procedure TPOSFPANS.Image1DblClick(Sender: TObject);
var
  ExecHandle: Integer;
begin
  if LabelFileName.Caption = '' then exit;
  DownLoad;
  ExecHandle := Execute;
end;

procedure TPOSFPANS.CopyFile(const SourceName, DestName: string); //Full Path& File Name
var
  p_file: Pointer; { buffer for copying }
  va_file: variant;
  AmtTransferred, l_size: Longint;
  SF, DF: file of Byte;
begin
  if SourceName = DestName then exit;

  AssignFile(SF, SourceName);
  AssignFile(DF, DestName);

  Reset(SF);
  Rewrite(DF);

  l_size := FileSize(SF);

  if l_size > 0 then begin
    va_file := VarArrayCreate([0, l_size - 1], varByte);
    p_file := VarArrayLock(va_file);

    BlockRead(SF, p_file^, l_size, AmtTransferred);
    BlockWrite(DF, p_file^, l_size, AmtTransferred);

    VarArrayUnLock(va_file);
  end;

  CloseFile(SF);
  CloseFile(DF);
end;

procedure TPOSFPANS.FormClose(Sender: TObject; var Action: TCloseAction);
var
  i: Integer;
begin
  TimerMAIL.Enabled := False;
  
  SetCurrentDir(TempDIR);

  for i := 0 to AttachFiles.Count - 1 do
    DeleteFile(TempDIR + AttachFiles.Strings[i]);

  AttachFiles.Free;
  SetCurrentDir(WorkDir);

  LogoutWrite(Self.Name, LoginTime);

  if IsMailMode then begin
    FreeAndNil(DM);
    Action := caFree;
    POSFPANS := nil;

    if OwnerHandle > 0 then
      PostMessage(OwnerHandle, WM_DLLFORM_CLOSE, 0, 0);
  end;
end;

procedure TPOSFPANS.StringGrid2SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  LabelFILENAME.Caption := '';
  LabelFILENAME.Hint := '';
  BitBtnREG.Enabled := False;
  Memo2.clear;
  Image1.Visible := False;
end;

procedure TPOSFPANS.BitBtn2Click(Sender: TObject);
begin
  POSFSEND := TPOSFSEND.Create(Self);
  try
    POSFSEND.ShowModal();
  finally
    FreeAndNil(POSFSEND);
  end;
end;

procedure TPOSFPANS.GetDetail(Row: Integer; Sender: TObject);
var
  rows: integer;
  v_recdate: string;
  va_text: Variant;
  AIcon: TIcon;

  icount, i: Integer;
begin
  if StringGrid2.Cells[0, Row] = '' then Exit;

  Screen.Cursor := crHourGlass;
  try
    if (StringGrid2.Cells[0, Row] <> '') and (StringGrid2.Cells[4, Row] = '') and
      (RadioButton1.Checked = true) then begin
      //RPC CALL(일단수신일을 현재로 수정한다.)
      v_recdate := FormatDateTime('yyyy/MM/dd hh:mm:ss', Now);

      rows := wms_dta_mailt03(v_recdate, //수신일
        StringGrid2.Cells[0, Row], //workdate
        g_userid{StringGrid2.Cells[5, Row]}); //recid
      if RPC_ERROR('wms_dta_mailt03', rows) then Exit;
      //화면을 바꾼다.
      StringGrid2.Cells[4, Row] := FormatDateTime('yyyy/MM/dd', Date);

      icount := 0;
      for i := 1 to StringGrid2.RowCount -1 do begin
        if (StringGrid2.Cells[0, i] <> '') and (StringGrid2.Cells[4, i] = '') then
          Inc(icount); 
      end;

      TimerMAIL.Enabled := icount > 0;
      if icount = 0 then begin
        LabelMAIL.Visible := True;
        LabelMAIL.Caption := NOMAIL_FORMAT;
        LabelMAIL.Font.Color := clBlack;
      end
      else begin
        LabelMAIL.Caption := Format(MAIL_FORMAT, [icount]);
      end;
    end;

    //내용보기/////////////////////////////////////////////////////
    rows := wms_dta_mail_text(StringGrid2.Cells[0, Row], //workdate
      StringGrid2.Cells[5, Row], //userid
      va_text);
    if RPC_ERROR('wms_dta_mail_text', rows) then Exit;

    //화면에 보낸다.
    Memo2.Lines.Clear;
    Memo2.Lines.Add(MakeDelphiStr(va_text[0]));
    Memo2.SelStart := 0;
    ////////////////////////////////////////////////////////////
    //첨부파일 보이기
    if StringGrid2.Cells[6, Row] <> '' then begin
      LabelFILENAME.Caption := StringGrid2.Cells[6, Row];
      LabelFILENAME.Hint := Copy(StringGrid2.Cells[6, Row],
        Pos('.', StringGrid2.Cells[6, Row]) + 1,
        Length(StringGrid2.Cells[6, Row]));
      BitBtnREG.Enabled := True;
      AIcon := TIcon.Create();
      try
        AIcon.Handle := GetFileIcon(StringGrid2.Cells[6, Row]);
        Image1.Picture.Icon.Assign(AIcon);
      finally
        AIcon.Free;
      end;
      Image1.Visible := True;
    end
    else begin
      LabelFILENAME.Caption := '';
      LabelFILENAME.Hint := '';
      BitBtnREG.Enabled := False;
      Image1.Visible := False;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.StringGrid2DblClick(Sender: TObject);
begin
  LabelFILENAME.Caption := '';
  LabelFILENAME.Hint := '';
  BitBtnREG.Enabled := False;
  GetDetail(StringGrid2.Row, Sender);
end;

procedure TPOSFPANS.BitBtn4Click(Sender: TObject);
begin
  StringGrid2DblClick(Sender);
end;

procedure TPOSFPANS.BitBtn5Click(Sender: TObject);
begin
  coen := 'Continue';
  close;
end;

procedure TPOSFPANS.BitBtnPrintNoticeClick(Sender: TObject);
begin
  if UltraGridNOTICE.Cells[N_FROMDATE, POSFPANS.UltraGridNOTICE.Row] <> '' then begin
    Application.CreateForm(TPOSFQPAN, POSFQPAN);
    QPRT_FUNC(POSFQPAN.QuickRep1);
    {
    POSFQPAN := TPOSFQPAN.Create(Self);
    try
      QPRT_FUNC( POSFQPAN.QuickRep1 );
    finally
      FreeAndNil(POSFQPAN);
    end;
    }
    {
    Application.CreateForm( TPOSFQPAN, POSFQPAN );
    QPRT_FUNC( POSFQPAN.QuickRep1 );
    POSFQPAN.QuickRep1.Free;
    }
  end;
end;

procedure TPOSFPANS.BitBtn6Click(Sender: TObject);
begin
  if StringGrid2.Cells[0, POSFPANS.StringGrid2.Row] <> '' then begin
    Application.CreateForm(TPOSFQMAL, POSFQMAL);
    QPRT_FUNC(POSFQMAL.QuickRep1);
    POSFQMAL.QuickRep1.Free;
  end;
end;

procedure TPOSFPANS.BitBtnReloadNoticeClick(Sender: TObject);
begin
  //다시조회한다.
  GetNotice;
end;

procedure TPOSFPANS.ComboBox1Change(Sender: TObject);
begin
  //다시조회한다.
  GetNotice;
end;

procedure TPOSFPANS.ComboBox1KeyPress(Sender: TObject; var Key: Char);
begin
  Key := #0;
end;

procedure TPOSFPANS.BitBtn11Click(Sender: TObject);
begin
  if (POSFPHON = nil) then
    Application.CreateForm(TPOSFPHON, POSFPHON);
  POSFPHON.ShowModal;
end;

procedure TPOSFPANS.StringGrid2KeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = 13 then BitBtn4.Click;
end;

procedure TPOSFPANS.DownLoad_PAN;
var
  l_file_size, rows, i: Longint;
  p_file: Pointer;
  F: file of Byte;
  v_workdate, v_userid: string;
  va_filename, va_extension: Variant;
  AmtTransferred: Integer;
begin
  try
    Screen.Cursor := crHourGlass;

    if LabelFILENAME_PAN.Caption = '' then Exit;

    // SetCurrentDir( TempDir );

    //PanelM.Caption :=  'temp 생성시:  '+GetCurrentDir;
    {TempDIR        :=  GetCurrentDir +'\';}

    v_workdate := UltraGridNOTICE.Cells[N_FROMDATE, UltraGridNOTICE.Row];
    v_userid := UltraGridNOTICE.Cells[N_WORKER, UltraGridNOTICE.Row];

    rows := wms_dta_file_s(' mdxpannt ', //v_table: String;
      v_workdate, //'yyyy/mm/dd hh24:mi:ss'
      v_userid,
      va_filename, va_extension,
      l_file_size, p_file);

    RPC_ERROR('wms_dta_file_s', rows);
    if rows <= 0 then exit;

    if l_file_size > 0 then begin
      ForceDirectories(TempDir);
      if TempDir[Length(TempDir)] <> '\' then TempDir := TempDir + '\';

      //여기서 path 지정 확인
      AssignFile(F, TempDir + LabelFILENAME_PAN.Caption);
      Rewrite(F);
      try
        BlockWrite(F, p_file^, l_file_size, AmtTransferred);
        if l_file_size < AmtTransferred then begin
          MessageBox(Handle, PChar('파일을 내려 받던 중 오류가 발생하였습니다.'#13#13+
                                   '전산실로 연락바랍니다.'),
                             PChar('내려 받기'), MB_OK+MB_ICONERROR);
          Exit;
        end;
      finally
        CloseFile(F);
        FreeMem(p_file);
      end;
    end
    else begin
      MessageBox(Handle, PChar('파일을 내려 받던 중 오류가 발생하였습니다.'#13#13+
                               '전산실로 연락바랍니다.'),
                         PChar('내려 받기'), MB_OK+MB_ICONERROR);
      Exit;
    end;
    
    AttachFiles.Add(LabelFILENAME_PAN.Caption);
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TPOSFPANS.Execute_PAN: Integer;
var
  ExecFileName: string;
  ToFile: string;
begin
  if LabelFILENAME_PAN.Caption = '' then exit;

  case CustomMessageBox('첨부 파일', '메일에 첨부된 파일을 열거나 다른 이름으로 저장하실 수 있습니다.') of
    // 열기
    ID_OK: begin
        ShellExecute(Handle, nil, PChar(TempDir + LabelFILENAME_PAN.Caption), nil, nil,
          SW_SHOWNORMAL);
      end;
    // 저장
    ID_YES: begin
        SaveDialog.FileName := LabelFILENAME_PAN.Caption;
        if SaveDialog.Execute then begin
          ToFile := SaveDialog.FileName;
          CopyFile(TempDir + LabelFILENAME_PAN.Caption, ToFile);
        end;
      end;
    // 취소
    ID_CANCEL: ;
  end;

  {
  try
    Screen.Cursor := crHourGlass;
    Result := 0;

    if UpperCase( LabelFILENAME_PAN.Hint ) <> 'EXE' then begin
      ExecFileName := INI_HANDLE( 'READ', UpperCase( LabelFILENAME_PAN.Hint ), '' );

      if ExecFileName = '' then begin
        if ( MessageDLG( '연결 프로그램이 등록되어 있지 않습니다.' + chr( 13 ) + chr( 13 ) +
          '연결 프로그램을 등록하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0 ) = mrYes ) then
            begin
          OpenDialog.Title := '연결 프로그램 찾기';
          if OpenDialog.Execute then
            ExecFileName := OpenDialog.FileName;
          INI_HANDLE( 'WRITE', UpperCase( LabelFILENAME_PAN.Hint ), ExecFileName );
        end
        else
          exit;
      end;
      Result := ExecuteFile( ExecFileName, TempDIR + LabelFILENAME_PAN.Caption, '', SW_SHOW );
    end
    else begin
      if ( MessageDLG( '실행 파일을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0 ) = mrYes )
        then begin
        SaveDialog.FileName := LabelFILENAME_PAN.Caption;
        if SaveDialog.Execute then begin
          ToFile := SaveDialog.FileName;
          CopyFile( TempDIR + LabelFILENAME_PAN.Caption, ToFile ); // Full Path +File NAME
        end;
      end;

      Result := ExecuteFile( TempDIR + LabelFILENAME_PAN.Caption, '', '', SW_SHOW );
    end;
  finally
    Screen.Cursor := crDefault;
  end;
  }
end;

procedure TPOSFPANS.BitBtnREG_PANClick(Sender: TObject);
begin
  if LabelFILENAME_PAN.Caption = '' then exit;

  OpenDialog.Title := '연결 프로그램 찾기';

  if OpenDialog.Execute then begin
    if UpperCase(ExtractFileEXT(OpenDialog.FileName)) = '.EXE' then
      INI_HANDLE('WRITE', UpperCase(LabelFILENAME_PAN.Hint), OpenDialog.FileName)
    else
      MessageBox(0, PChar('연결프로그램이 올바르지 않습니다.'), PChar('등록 실패'), 1);
  end;
end;

procedure TPOSFPANS.BitBtnREGClick(Sender: TObject);
begin
  if LabelFILENAME.Caption = '' then exit;

  OpenDialog.Title := '연결 프로그램 찾기';

  if OpenDialog.Execute then begin
    if UpperCase(ExtractFileEXT(OpenDialog.FileName)) = '.EXE' then
      INI_HANDLE('WRITE', UpperCase(LabelFILENAME.Hint), OpenDialog.FileName)
    else
      MessageBox(0, PChar('연결프로그램이 올바르지 않습니다.'), PChar('등록 실패'), 1);
  end;
end;

procedure TPOSFPANS.StringGrid2Click(Sender: TObject);
begin
  StringGrid2DblClick(Sender);
end;

procedure TPOSFPANS.BitBtn15Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if Memo2.Font.Size <= 15 then Memo2.Font.Size := Memo2.Font.Size + 1;
  Screen.Cursor := crArrow;
end;

procedure TPOSFPANS.BitBtn16Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if Memo2.Font.Size >= 5 then Memo2.Font.Size := Memo2.Font.Size - 1;
  Screen.Cursor := crArrow;
end;

procedure TPOSFPANS.BitBtnZoomInNoticeClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if Memo1.Font.Size <= 15 then Memo1.Font.Size := Memo1.Font.Size + 1;
  Screen.Cursor := crArrow;
end;

procedure TPOSFPANS.BitBtnZoomOutNoticeClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if Memo1.Font.Size >= 5 then Memo1.Font.Size := Memo1.Font.Size - 1;
  Screen.Cursor := crArrow;
end;

procedure TPOSFPANS.ImagePANClick(Sender: TObject);
var
  ExecHandle: Integer;
begin
  if LabelFILENAME_PAN.Caption = '' then exit;
  DownLoad_PAN;
  ExecHandle := Execute_PAN;
end;

procedure TPOSFPANS.Image1Click(Sender: TObject);
begin
  Image1DblClick(Sender);
end;

procedure TPOSFPANS.FormCreate(Sender: TObject);
var
  vcommcode, vcodename: Variant;
  i: Integer;
begin
  PageControl1.ActivePageIndex := 0;

  ComboBox1.Items.Clear();

  res := POS_DTA_COCODEMT_QRY01('914', vcommcode, vcodename);
  if IsError('POS_DTA_COCODEMT_QRY01') then Exit;

  ComboBox1.Items.Add('전체');
  for i := 0 to res - 1 do
    ComboBox1.Items.Add(vcodename[i]);

  //게시판 화면의 제목을 정한다.
  with UltraGridNOTICE do begin
    ColWidths[N_TODATE] := -1;
    ColWidths[N_WORKER] := -1;
    ColWidths[N_FILENAME] := -1;
    SetColAlignment(N_FROMDATE, taLeftJustify);
    SetColAlignment(N_TITLE, taLeftJustify);
    SetColAlignment(N_WRITER, taCenter);
    SetColAlignment(N_READED, taRightJustify);
    SetColAlignment(N_ATTACH, taCenter);
  end;

  //우편함 화면의 제목을 정한다.
  StringGrid2.Colcount := 8;
  with StringGrid2 do begin
    Cells[0, 0] := '작성일시';
    ColWidths[0] := 120;
    Cells[1, 0] := '제    목';
    ColWidths[1] := 380;
    Cells[2, 0] := '보낸이';
    ColWidths[2] := 50;
    Cells[3, 0] := '부서';
    ColWidths[3] := 90;
    Cells[4, 0] := '수신일자';
    ColWidths[4] := 80;
    Cells[5, 0] := '작업자';
    ColWidths[5] := -1;
    Cells[6, 0] := 'filename';
    ColWidths[6] := -1;
    Cells[7, 0] := '첨부';
    ColWidths[7] := 35;
  end;

  with UltraGridPDS do begin
    ColWidths[N_TODATE] := -1;
    ColWidths[N_WORKER] := -1;
    ColWidths[N_ATTACH] := -1;
    SetColAlignment(N_FROMDATE, taLeftJustify);
    SetColAlignment(N_TITLE, taLeftJustify);
    SetColAlignment(N_WRITER, taCenter);
    SetColAlignment(N_READED, taRightJustify);
    SetColAlignment(N_ATTACH, taCenter);
  end;

  //초기화면을 구성한다.
  Memo1.Clear;
  LabelFILENAME_PAN.Caption := '';
  LabelFILENAME_PAN.Hint := '';
  ImagePAN.Visible := False;

  BitBtnREG_PAN.Enabled := False;

  Memo2.clear;
  LabelFILENAME.Caption := '';
  LabelFILENAME.Hint := '';
  Image1.Visible := False;

  BitBtnREG.Enabled := False;

  Memo3.Clear();
  LabelPDS.Caption := '';
  ImagePDS.Visible := False;

  //현재PATH를 저장한다.
  WorkDir := GetCurrentDir + '\';
  TempDir := ExtractFilePath(GetCurrentDir) + 'tmp\';
  AttachFiles := TStringList.Create;
end;

procedure TPOSFPANS.UltraGridNOTICEClick(Sender: TObject);
begin
  Memo1.Clear;
  LabelFILENAME_PAN.Caption := '';
  LabelFILENAME_PAN.Hint := '';
  BitBtnREG_PAN.Enabled := False;
  ViewNotice(UltraGridNOTICE.Row);
end;

procedure TPOSFPANS.UltraGridNOTICEKeyPress(Sender: TObject;
  var Key: Char);
begin
  UltraGridNOTICEClick(Sender);
end;

function TPOSFPANS.GetFileIcon(const FileName: TFileName): HIcon;
var
  SHFileInfo: TSHFileInfo;
begin
  ShGetFileInfo( PChar( FileName ), 0, SHFileInfo, SizeOf( TSHFileInfo ), SHGFI_USEFILEATTRIBUTES or SHGFI_ICON or SHGFI_EXETYPE {or SHGFI_SMALLICON });
  Result := SHFileInfo.hIcon;
end;

procedure TPOSFPANS.TimerMAILTimer(Sender: TObject);
begin
  LabelMAIL.Visible := not LabelMAIL.Visible;
end;

procedure TPOSFPANS.Image2Click(Sender: TObject);
begin
  PageControl1.ActivePageIndex := 1;
end;

procedure TPOSFPANS.UltraGridPDSClick(Sender: TObject);
begin
  Memo3.Clear();
  LabelPDS.Caption := '';
  ImagePDS.Visible := False;
  ViewPDS(UltraGridPDS.Row);
end;

procedure TPOSFPANS.GetPdsList;
var
  i, cnt: integer;
  va_workdate, va_rsltname, va_hname: Variant;
  va_deptname, va_enddate, va_userid: Variant;
  va_count9, va_afilename, va_aextension: Variant;
begin
  Memo3.Clear;
  LabelPDS.Caption := '';
  ImagePDS.Visible := False;
  try
    Screen.Cursor := crHourGlass;

    UltraGridPDS.Clear();
    UltraGridPDS.RowCount := 2;
    //LabelTotalCnt.Caption := '0 건';

    cnt := wms_dta_pannt('X',                     // 자료실만 조회
      va_workdate, va_rsltname, va_hname,
      va_deptname, va_enddate, va_userid,
      va_count9, va_afilename, va_aextension);
    RPC_ERROR('wms_dta_pannt', cnt);
    if cnt <= 0 then exit;

    //LabelTotalCnt.Caption := IntToStr(cnt) + ' 건';
    if cnt > 0 then
      UltraGridPDS.RowCount := cnt + 1;

    //가져온 값을 화면에 보낸다.
    with UltraGridPDS do begin
      for i := 1 to cnt do begin
        Cells[N_FROMDATE, i] := va_workdate[i - 1];
        Cells[N_TITLE, i] := va_rsltname[i - 1];
        Cells[N_WRITER, i] := va_hname[i - 1] + '/' + va_deptname[i - 1];
        Cells[N_TODATE, i] := va_enddate[i - 1];
        Cells[N_WORKER, i] := va_userid[i - 1];

        if StrToInt(va_count9[i - 1]) >= 200 then
          Cells[N_READED, i] := '★ ' + va_count9[i-1] //PADDING(va_count9[i - 1], 3, ' ', 'L') + ' ★'
        else if StrToInt(va_count9[i - 1]) >= 100 then
          Cells[N_READED, i] := '▲ ' + va_count9[i-1] //PADDING(va_count9[i - 1], 3, ' ', 'L') + ' ▲'
        else
          Cells[N_READED, i] := va_count9[i-1]; //PADDING(va_count9[i - 1], 3, ' ', 'L');

        if (va_afilename[i - 1] <> '') then
          Cells[N_FILENAME, i] := va_afilename[i - 1] + va_aextension[i - 1];
        if Cells[N_FILENAME, i] <> '' then Cells[N_ATTACH, i] := '【첨】';
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.ImagePDSClick(Sender: TObject);
var
  ExecHandle: Integer;
begin
  if LabelPDS.Caption = '' then exit;
  DownLoad_PDS;
  ExecHandle := Execute_PDS;
end;

procedure TPOSFPANS.DownLoad_PDS;
var
  l_file_size, rows, i: Longint;
  p_file: Pointer;
  F: file of Byte;
  v_workdate, v_userid: string;
  va_filename, va_extension: Variant;
  AmtTransferred: Integer;
begin
  try
    Screen.Cursor := crHourGlass;

    if LabelPDS.Caption = '' then Exit;

    // SetCurrentDir( TempDir );

    //PanelM.Caption :=  'temp 생성시:  '+GetCurrentDir;
    {TempDIR        :=  GetCurrentDir +'\';}

    v_workdate := UltraGridPDS.Cells[N_FROMDATE, UltraGridPDS.Row];
    v_userid   := UltraGridPDS.Cells[N_WORKER, UltraGridPDS.Row];

    rows := wms_dta_file_s(' mdxpannt ', //v_table: String;
      v_workdate, //'yyyy/mm/dd hh24:mi:ss'
      v_userid,
      va_filename, va_extension,
      l_file_size, p_file);

    RPC_ERROR('wms_dta_file_s', rows);
    if rows <= 0 then exit;

    if l_file_size > 0 then begin
      ForceDirectories(TempDir);
      if TempDir[Length(TempDir)] <> '\' then TempDir := TempDir + '\';

      //여기서 path 지정 확인
      AssignFile(F, TempDir + LabelPDS.Caption);
      Rewrite(F);
      try
        BlockWrite(F, p_file^, l_file_size, AmtTransferred);
        
        if l_file_size < AmtTransferred then begin
          MessageBox(Handle, PChar('파일을 내려 받던 중 오류가 발생하였습니다.'#13#13+
                                   '전산실로 연락바랍니다.'),
                             PChar('내려 받기'), MB_OK+MB_ICONERROR);
          Exit;
        end;
      finally
        CloseFile(F);
        FreeMem(p_file);
      end;
    end
    else begin
      MessageBox(Handle, PChar('파일을 내려 받던 중 오류가 발생하였습니다.'#13#13+
                               '전산실로 연락바랍니다.'),
                         PChar('내려 받기'), MB_OK+MB_ICONERROR);
      Exit;
    end;
    
    AttachFiles.Add(LabelPDS.Caption);
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TPOSFPANS.Execute_PDS: Integer;
var
  ExecFileName: string;
  ToFile: string;
begin
  if LabelPDS.Caption = '' then exit;

  case CustomMessageBox('자료실', '다운로드 받으실 폴더와 파일명을 지정 해 주십시요.') of
    // 열기
    ID_OK: begin
        ShellExecute(Handle, nil, PChar(TempDir + LabelPDS.Caption), nil, nil,
          SW_SHOWNORMAL);
      end;
    // 저장
    ID_YES: begin
        SaveDialog.FileName := LabelPDS.Caption;
        if SaveDialog.Execute then begin
          ToFile := SaveDialog.FileName;
          CopyFile(TempDir + LabelPDS.Caption, ToFile);
        end;
      end;
    // 취소
    ID_CANCEL: ;
  end;
end;

procedure TPOSFPANS.BitBtnVIEWPDSClick(Sender: TObject);
begin
  ViewPDS(UltraGridPDS.Row);
end;

procedure TPOSFPANS.ViewPDS(const ARow: INteger);
var
  cnt: integer;
  va_text: Variant;
  tmp_count, str: string;
  AIcon: TIcon;
begin
  with UltraGridPDS do begin
    if Cells[N_FROMDATE, ARow] = '' then Exit;

    Screen.Cursor := crHourGlass;
    try
      // 내용 가져오기
      cnt := wms_dta_pann_text(Cells[N_FROMDATE, ARow], Cells[N_WORKER, ARow], va_text);
      if RPC_ERROR('wms_dta_pann_text', cnt) then Exit;
      //첨부파일 여부

      LabelPDS.Caption := Cells[N_FILENAME, ARow];
      ImagePDS.Visible := Cells[N_FILENAME, ARow] <> '';
      if Cells[N_FILENAME, ARow] <> '' then begin
        AIcon := TIcon.Create();
        try
          AIcon.Handle := GetFileIcon(Cells[N_FILENAME, ARow]);
          ImagePDS.Picture.Icon.Assign(AIcon);
        finally
          AIcon.Free;
        end;
      end;

      // 자신이 쓴 글에는 카운트 하지 않는다.
      if Cells[N_WORKER, ARow] <> g_userid then begin
        //정상적으로 조회되었으면 조회횟수를 증가시킨다.
        cnt := wms_dta_pann_up(Cells[N_FROMDATE, ARow], Cells[N_WORKER, ARow]);
        if RPC_ERROR('wms_dta_pann_up', cnt) then Exit;
        
        str := '';
        tmp_count := Cells[N_READED, ARow];
        for cnt := Length(tmp_count) downto 1 do
          if tmp_count[cnt] in ['0'..'9'] then str := tmp_count[cnt] + str
          else Break;

        if StrToInt(str) + 1 >= 200 then
          Cells[N_READED, ARow] := '★ ' + IntToStr(StrToInt(str) + 1)
        else if StrToInt(str) + 1 >= 100 then
          Cells[N_READED, ARow] := '▲ ' + IntToStr(StrToInt(str) + 1)
        else
          Cells[N_READED, ARow] := IntToStr(StrToInt(str) + 1);
      end;

      //화면에 보낸다.
      Memo3.Lines.Clear;
      Memo3.Lines.Text := MakeDelphiStr(va_text[0]);
      Memo3.SelStart := 0;
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TPOSFPANS.BitBtn7Click(Sender: TObject);
begin
  GetPdsList();
end;

procedure TPOSFPANS.BitBtnDeletePDSClick(Sender: TObject);
var
  cnt: integer;
begin
  if UltraGridPDS.Cells[N_FROMDATE, UltraGridPDS.Row] = '' then Exit;

  if UltraGridPDS.Cells[N_WORKER, UltraGridPDS.Row] <> g_Userid {POSFPANS.USERID} then begin
    MessageBox(Handle, PChar('삭제 권한이 없습니다.'), PChar('삭제'),
      MB_OK + MB_ICONSTOP);
    Exit;
  end;

  if MessageBox(Handle, PChar('게시물을 삭제합니다.'#13#13'삭제하시겠습니까?'),
    PChar('삭제'), MB_YESNO + MB_ICONQUESTION + MB_DEFBUTTON2) = ID_NO then Exit;

  Screen.Cursor := crHourGlass;
  try
    cnt := wms_dta_pann_del(UltraGridPDS.Cells[N_FROMDATE, UltraGridPDS.Row], g_Userid {POSFPANS.USERID});
    if RPC_ERROR('wms_dta_pann_del', cnt) then Exit;
    //다시조회한다.
    GetPdsList();
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.BitBtn9Click(Sender: TObject);
begin
  with TPOSFPDS.Create(Self) do try
    ShowModal();
  finally
    Free;
  end;
end;

procedure TPOSFPANS.UltraGridPDSKeyPress(Sender: TObject; var Key: Char);
begin
  UltraGridPDSClick(Sender);
end;

procedure TPOSFPANS.SearchPDS(const SearchText: String);
var
  i, cnt: integer;
  va_workdate, va_rsltname, va_hname: Variant;
  va_deptname, va_enddate, va_userid: Variant;
  va_count9, va_afilename, va_aextension: Variant;
begin
  Memo3.Clear;
  LabelPDS.Caption := '';
  ImagePDS.Visible := False;
  try
    Screen.Cursor := crHourGlass;

    UltraGridPDS.Clear();
    UltraGridPDS.RowCount := 2;
    //LabelTotalCnt.Caption := '0 건';

    cnt := wms_dta_pannt_s01(EditSEARCH.Text,                     // 자료실만 조회
      va_workdate, va_rsltname, va_hname,
      va_deptname, va_enddate, va_userid,
      va_count9, va_afilename, va_aextension);
    RPC_ERROR('wms_dta_pannt', cnt);
    if cnt <= 0 then exit;

    //LabelTotalCnt.Caption := IntToStr(cnt) + ' 건';
    if cnt > 0 then
      UltraGridPDS.RowCount := cnt + 1;

    //가져온 값을 화면에 보낸다.
    with UltraGridPDS do begin
      for i := 1 to cnt do begin
        Cells[N_FROMDATE, i] := va_workdate[i - 1];
        Cells[N_TITLE, i] := va_rsltname[i - 1];
        Cells[N_WRITER, i] := va_hname[i - 1] + '/' + va_deptname[i - 1];
        Cells[N_TODATE, i] := va_enddate[i - 1];
        Cells[N_WORKER, i] := va_userid[i - 1];

        if StrToInt(va_count9[i - 1]) >= 200 then
          Cells[N_READED, i] := '★ ' + va_count9[i-1] //PADDING(va_count9[i - 1], 3, ' ', 'L') + ' ★'
        else if StrToInt(va_count9[i - 1]) >= 100 then
          Cells[N_READED, i] := '▲ ' + va_count9[i-1] //PADDING(va_count9[i - 1], 3, ' ', 'L') + ' ▲'
        else
          Cells[N_READED, i] := va_count9[i-1]; //PADDING(va_count9[i - 1], 3, ' ', 'L');

        if (va_afilename[i - 1] <> '') then
          Cells[N_FILENAME, i] := va_afilename[i - 1] + va_aextension[i - 1];
        if Cells[N_FILENAME, i] <> '' then Cells[N_ATTACH, i] := '【첨】';
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TPOSFPANS.SpeedButton1Click(Sender: TObject);
begin
  SearchPDS(EditSEARCH.Text);
end;

procedure TPOSFPANS.EditSEARCHKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin
    Key := #0;

    SpeedButton1.Click();
  end;
end;

procedure TPOSFPANS.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);

  if IsMailMode then
    Params.WndParent := GetDesktopWindow();
end;

end.

