unit wvrum1003;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, ImgList, Menus, StdCtrls, ShadowUnit,
  Buttons;

type
  PDeptData = ^TDeptData;
  TDeptData = record
    deptgubn: Char;
    meddept: String[3];
    deptname: string;
  end;

  PUserData = ^TUserData;
  TUserData = record
    userid: string;
    username: string;
    telno: string;
    email: string;
    grpname: string;
    pcname: string;
    ip: string;
  end;

  TViewType = (vtName, vtNameAndGroup, vtNameAndGroupAndTelNo);

  TWVRFM1003 = class(TShadowForm)
    PanelFUNCTION: TPanel;
    TreeViewUSER: TTreeView;
    ImageList1: TImageList;
    TimerREFRESH: TTimer;
    PopupMenu1: TPopupMenu;
    N1: TMenuItem;
    CheckBoxONLINE: TCheckBox;
    PopupMenu2: TPopupMenu;
    N2: TMenuItem;
    N3: TMenuItem;
    Label1: TLabel;
    N4: TMenuItem;
    SpeedButtonSetting: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TreeViewUSERExpanding(Sender: TObject; Node: TTreeNode;
      var AllowExpansion: Boolean);
    procedure TreeViewUSERKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure TreeViewUSERMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure TreeViewUSERDblClick(Sender: TObject);
    procedure TimerREFRESHTimer(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure TreeViewUSERMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure CheckBoxONLINEClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure Label1Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure SpeedButtonSettingClick(Sender: TObject);
  private
    CurrentNode: TTreeNode;
    FViewType: TViewType;
    FViewOnline: Boolean;
    procedure GetMeddept();
    procedure ClearItems();
    procedure ClearNodeItems(const Node: TTreeNode);
    procedure DeleteNodeItem(const Node: TTreeNode);
    procedure RefreshNode(const Node: TTreeNode);
    procedure RefreshAllNodes();
    function FindNodeUser(const Node: TTreeNode; const userid: string): TTreeNode;

    procedure SaveSettings();
    procedure LoadSettings();

    procedure VisibleHint(const AHint: string);
    procedure DisableHint();

    procedure SendNewMail();
    procedure SetViewType(const Value: TViewType);
    procedure SetViewOnline(const Value: Boolean);
  public
    property ViewType: TViewType read FViewType write SetViewType;
    property ViewOnline: Boolean read FViewOnline write SetViewOnline;
  end;

var
  WVRFM1003: TWVRFM1003;

implementation

uses wvr_dta_i01_c, IniFiles, uDM, BDE;

{$R *.dfm}

type
  TMailData = record
    receid: string;
    recename: string;
  end;
  TMailDatas = array of TMailData;
  TSendMail = procedure (AppHwnd: THandle; DBHandle: hDBIDb;
       userid: string; MailDatas: TMailDatas; const MailDataLength: Integer); stdcall;

const
  ICO_MEDDEPT = 0;
  ICO_ONLINE  = 1;
  ICO_OFFLINE = 2;

  LVL_MEDDEPT = 0;
  LVL_USER    = 1;

  CHAR_ONLINE = '1';
  CHAR_OFFLINE= '';

  VIEW_TYPE_NAME: array[vtName..vtNameAndGroupAndTelNo] of string =
    ('이름 보기', '이름 + 분과그룹 보기', '이름 + 분과그룹 + 전화번호 보기');
  VIEW_TYPE_FORMAT: array[vtName..vtNameAndGroupAndTelNo] of string =
    ('%s', '%s [ %s ]', '%s [ %s ] - %s');

{ TWVRFM1003 }

procedure TWVRFM1003.FormShow(Sender: TObject);
begin
  GetMeddept();
end;

procedure TWVRFM1003.GetMeddept;
var
  i: Integer;
  va_deptgubn, va_meddept, va_deptname: Variant;
  pdd: PDeptData;
  res: Integer;
begin
  res := WVR_DTA_CODEPTMT_QRY01(va_deptgubn, va_meddept, va_deptname);
  if IsError('WVR_DTA_CODEPTMT_QRY01') then
    Exit;

  with TreeViewUSER do
    for i := 0 to res -1 do
    begin
      New(pdd);
      with pdd^ do
      begin
        deptgubn := String(va_deptgubn[i])[1];
        meddept := va_meddept[i];
        deptname := va_deptname[i];
      end;

      with Items.AddObject(nil, va_deptname[i], pdd) do
      begin
        HasChildren := True;
        ImageIndex := ICO_MEDDEPT;
      end;
    end;
end;

procedure TWVRFM1003.FormDestroy(Sender: TObject);
begin
  ClearItems();
end;

procedure TWVRFM1003.ClearItems();
var
  i: Integer;
  pdd: PDeptData;
  pud: PUserData;
begin
  with TreeViewUSER do
  begin
    for i := Items.Count -1 downto 0 do
    begin
      case Items[i].Level of
        LVL_MEDDEPT: // 루트 - 진료과
          begin
            pdd := PDeptData(Items[i].Data);
            if pdd <> nil then
              Dispose(pdd);
          end;
        else
          begin
            pud := PUserData(Items[i].Data);
            if pud <> nil then
              Dispose(pud);
          end;
      end;
    end;

    Items.Clear();
  end;
end;

procedure TWVRFM1003.LoadSettings;
begin
  with TIniFile.Create(ExtractFilePath(Application.ExeName) + INI_FILENAME) do
    try
      if SectionExists('WVRFM1003') then
      begin
        Position := poDesigned;
        Left := ReadInteger('WVRFM1003', 'Left', 0);
        Top  := ReadInteger('WVRFM1003', 'Top', 0);
        Width := ReadInteger('WVRFM1003', 'Width', 355);
        Height:= ReadInteger('WVRFM1003', 'Height',557);
        if ReadBool('WVRFM1003', 'Maximized', False) then
          WindowState := wsMaximized;
      end;

      ViewType := TViewType(ReadInteger('WVRFM1003', 'ViewType', 0));
      ViewOnline := ReadBool('WVRFM1003', 'ViewOnline', False);
      TimerREFRESH.Interval := ReadInteger('WVRFM1003', 'Interval', 5000);
    finally
      Free;
    end;
end;

procedure TWVRFM1003.SaveSettings;
begin
  with TIniFile.Create(ExtractFilePath(Application.ExeName) + INI_FILENAME) do
    try
      WriteBool('WVRFM1003', 'Maximized', WindowState = wsMaximized);
      if WindowState = wsMaximized then Exit;

      WriteInteger('WVRFM1003', 'Left', Left);
      WriteInteger('WVRFM1003', 'Top',  Top);
      WriteInteger('WVRFM1003', 'Width', Width);
      WriteInteger('WVRFM1003', 'Height',Height);

      WriteInteger('WVRFM1003', 'ViewType', Ord(ViewType));
      WriteBool('WVRFM1003', 'ViewOnline', FViewOnline);
      WriteInteger('WVRFM1003', 'Interval', TimerREFRESH.Interval);
    finally
      Free;
    end;
end;

procedure TWVRFM1003.FormCreate(Sender: TObject);
begin
  CurrentNode := nil;
  ViewType := vtName;
  
  LoadSettings();

  TreeViewUSER.DoubleBuffered := True;
end;

procedure TWVRFM1003.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  TimerREFRESH.Enabled := False;

  SaveSettings();

  {
  Action := caFree;
  WVRFM1003 := nil;
  }
end;

procedure TWVRFM1003.TreeViewUSERExpanding(Sender: TObject;
  Node: TTreeNode; var AllowExpansion: Boolean);
begin
  TimerREFRESH.Enabled := False;

  Screen.Cursor := crHourGlass;
  try
    RefreshNode(Node);
    TreeViewUSER.Invalidate();
  finally
    Screen.Cursor := crDefault;
  end;

  TimerREFRESH.Enabled := True;
end;

procedure TWVRFM1003.TreeViewUSERKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if not (ssCtrl in Shift) then
    Exit;

  with TreeViewUSER do
    case Key of
      VK_ADD:
        begin
          Items.BeginUpdate();
          try
            FullExpand();

            Selected.MakeVisible();
          finally
            Items.EndUpdate();
          end;
        end;
      VK_SUBTRACT:
        begin
          Items.BeginUpdate();
          try
            FullCollapse();
          finally
            Items.EndUpdate();
          end;
        end;
    end;
end;

procedure TWVRFM1003.TreeViewUSERMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
const
  HINT_FORMAT = '사용자 ID: %-15s'#13'전화번호: %-15s'#13'E - M A I L: %-15s'#13+
                'PC 명: %-15s'#13'I  P: %-15s'#13#13'%-15s';
var
  Node: TTreeNode;
  pud: PUserData;
begin
  Node := TreeViewUSER.GetNodeAt(X, Y);
  if (Node = nil) or (Node.Level <> LVL_USER) or (Node.Data = nil) then
  begin
    CurrentNode := nil;
    DisableHint();
    Exit;
  end;

  if (CurrentNode <> Node) then
    DisableHint();

  CurrentNode := Node;
  pud := PUserData(Node.Data);
  with pud^ do
    VisibleHint(Format(HINT_FORMAT, [userid, telno, email, pcname, ip, grpname]));
end;

procedure TWVRFM1003.DisableHint;
begin
  Application.CancelHint();
  with TreeViewUSER do
  begin
    Hint := '';
    ShowHint := False;
  end;
end;

procedure TWVRFM1003.VisibleHint(const AHint: string);
begin
  with TreeViewUSER do
  begin
    Hint := AHint;
    ShowHint := True;
  end;
end;

procedure TWVRFM1003.TreeViewUSERDblClick(Sender: TObject);
begin
  SendNewMail();
end;

procedure TWVRFM1003.ClearNodeItems(const Node: TTreeNode);
var
  pdd: PDeptData;
  pud: PUserData;
  tmpNode: TTreeNode;
begin
  tmpNode := Node.getFirstChild();
  while tmpNode <> nil do
  begin
    case tmpNode.Level of
      LVL_MEDDEPT: // 루트 - 진료과
        begin
          pdd := PDeptData(tmpNode.Data);
          if pdd <> nil then
            Dispose(pdd);
        end;
      else
        begin
          pud := PUserData(tmpNode.Data);
          if pud <> nil then
            Dispose(pud);
        end;
    end;
    tmpNode := tmpNode.getNextSibling();
  end;

  Node.DeleteChildren();
end;

procedure TWVRFM1003.DeleteNodeItem(const Node: TTreeNode);
var
  pud: PUserData;
begin
  if Node.Level = LVL_MEDDEPT then
    ClearNodeItems(Node)
  else
  begin
    pud := PUserData(Node.Data);
    if pud <> nil then
      Dispose(pud);
    Node.Delete();
  end;
end;

procedure TWVRFM1003.RefreshNode(const Node: TTreeNode);
var
  pdd: PDeptData;
  pud: PUserData;
  i: Integer;
  va_userid, va_hname, va_onoff, va_telno, va_email, va_grpname,
    va_pcname, va_userip: Variant;
  UserNode: TTreeNode;
  iCount: Integer;
begin
  if (Node = nil) or (Node.Level <> LVL_MEDDEPT) or (Node.Data = nil) then
    Exit;

  pdd := PDeptData(Node.Data);

  if pdd^.deptgubn = 'M' then
  begin
    res := WVR_DTA_COUSERMT_QRY03(Trim(pdd^.meddept), va_userid, va_hname, va_onoff,
      va_telno, va_email, va_grpname, va_pcname, va_userip);
    if IsError('WVR_DTA_COUSERMT_QRY03') then
      Exit;
  end
  else
  begin
    res := WVR_DTA_COUSERMT_QRY04(Trim(pdd^.meddept), va_userid, va_hname, va_onoff,
      va_telno, va_email, va_grpname, va_pcname, va_userip);
    if IsError('WVR_DTA_COUSERMT_QRY04') then
      Exit;
  end;

  if res <= 0 then
  begin
    ClearNodeItems(Node);
    Node.HasChildren := False;
    Exit;
  end;

  iCount := 0;

  with TreeViewUSER do
    for i := 0 to res -1 do
    begin
      // 자기 자신일때는 건너띈다.
      if string(va_userid[i]) = g_userid then
        Continue;

      UserNode := FindNodeUser(Node, string(va_userid[i]));
      if UserNode = nil then
      begin
        if CheckBoxONLINE.Checked and (string(va_onoff[i]) = CHAR_OFFLINE) then
          Continue;
          
        New(pud);
        with pud^ do
        begin
          userid := string(va_userid[i]);
          username:=string(va_hname[i]);
          telno  := string(va_telno[i]);
          email  := string(va_email[i]);
          grpname:= string(va_grpname[i]);
          pcname := string(va_pcname[i]);
          ip := string(va_userip[i]);
        end;

        case ViewType of
          vtName: UserNode := Items.AddChildObject(Node,
            Format(VIEW_TYPE_FORMAT[vtName], [string(va_hname[i])]), pud);
          vtNameAndGroup: UserNode := Items.AddChildObject(Node,
            Format(VIEW_TYPE_FORMAT[vtNameAndGroup], [string(va_hname[i]), string(va_grpname[i])]),
              pud);
          vtNameAndGroupAndTelNo: UserNode := Items.AddChildObject(Node,
            Format(VIEW_TYPE_FORMAT[vtNameAndGroupAndTelNo], [string(va_hname[i]), string(va_grpname[i]),
              string(va_telno[i])]), pud);
        end;
      end
      else
      begin
        if CheckBoxONLINE.Checked and (string(va_onoff[i]) = CHAR_OFFLINE) then
        begin
          DeleteNodeItem(UserNode);
          Continue;
        end;

        case ViewType of
          vtName: UserNode.Text := Format(VIEW_TYPE_FORMAT[vtName], [string(va_hname[i])]);
          vtNameAndGroup: UserNode.Text := Format(VIEW_TYPE_FORMAT[vtNameAndGroup],
            [string(va_hname[i]), string(va_grpname[i])]);
          vtNameAndGroupAndTelNo: UserNode.Text := Format(VIEW_TYPE_FORMAT[vtNameAndGroupAndTelNo],
            [string(va_hname[i]), string(va_grpname[i]), string(va_telno[i])]);
        end;
      end;

      with UserNode do
      begin
        if string(va_onoff[i]) = CHAR_ONLINE then
        begin
          ImageIndex := ICO_ONLINE;
          SelectedIndex := ICO_ONLINE;
        end
        else
        begin
          ImageIndex := ICO_OFFLINE;
          SelectedIndex := ICO_OFFLINE;
        end;
      end;
      Inc(iCount);
    end;

  Node.HasChildren := iCount > 0;
end;

function TWVRFM1003.FindNodeUser(const Node: TTreeNode; const userid: string): TTreeNode;
var
  tmpNode: TTreeNode;
begin
  Result := nil;
  
  if not Node.HasChildren then
    Exit;

  tmpNode := Node.getFirstChild();
  while tmpNode <> nil do
  begin
    if (tmpNode.Data <> nil) and (tmpNode.Level = LVL_USER) then
    begin
      if PUserData(tmpNode.Data)^.userid = userid then
      begin
        Result := tmpNode;
        Break;
      end;
    end;
    tmpNode := tmpNode.getNextSibling();
  end;
end;

procedure TWVRFM1003.TimerREFRESHTimer(Sender: TObject);
begin
  TimerREFRESH.Enabled := False;

  RefreshAllNodes();

  TimerREFRESH.Enabled := True;
end;

procedure TWVRFM1003.RefreshAllNodes();
var
  tmpNode: TTreeNode;
begin
  if TreeViewUSER.Items.Count <= 0 then
    Exit;

  Screen.Cursor := crHourGlass;
  try
    tmpNode := TreeViewUSER.Items[0];
    while tmpNode <> nil do
    begin
      //if (tmpNode.Expanded) and (tmpNode.IsVisible) then
      RefreshNode(tmpNode);

      tmpNode := tmpNode.getNextSibling();
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TWVRFM1003.SendNewMail;
var
  dllHandle: THandle;
  SendMail: TSendMail;
  pud: PUserData;
  MailDatas: TMailDatas;
  i, MailDataLength: Integer;
begin
  with TreeViewUSER do
  begin
    if (SelectionCount <= 0) or (Selected.Level <> LVL_USER) then
      Exit;


    MailDataLength := TreeViewUSER.SelectionCount;
    SetLength(MailDatas, MailDataLength);
    
    for i := 0 to SelectionCount -1 do
    begin
      if (Selections[i].Level <> LVL_USER) or (Selections[i].Data = nil) then
      begin
        MailDatas[i].receid := '';
        MailDatas[i].recename := '';
      end
      else
      begin
        pud := PUserData(Selections[i].Data);
        MailDatas[i].receid := pud^.userid;
        MailDatas[i].recename := pud^.username;
      end;
    end;
    
    dllHandle := LoadLibrary('..\dll\posdll.dll');
    if dllHandle = HINSTANCE_ERROR then
      raise Exception.Create('Cannot load ''posdll.dll'' ');
    try
      TimerREFRESH.Enabled := False;

      @SendMail := GetProcAddress(dllHandle, 'SendMail');
      if @SendMail <> nil then
      begin
        SendMail(Self.Handle, DM.Database1.Handle, g_userid, MailDatas, MailDataLength);
      end
      else
        raise Exception.Create('Cannot load function ''SendMail'' ');
    finally
      FreeLibrary( dllHandle );
      TimerREFRESH.Enabled := True;
    end;
  end;
end;

procedure TWVRFM1003.N1Click(Sender: TObject);
begin
  SendNewMail();
end;

procedure TWVRFM1003.TreeViewUSERMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  with TreeViewUSER do
  begin
    if Button <> mbRight then
      Exit;
      
    Selected := GetNodeAt(X, Y);
    if (Selected <> nil) and (Selected.Level = LVL_USER) then
      PopupMenu1.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
  end;
end;

procedure TWVRFM1003.CheckBoxONLINEClick(Sender: TObject);
begin
  ViewOnline := CheckBoxONLINE.Checked;
end;

procedure TWVRFM1003.N2Click(Sender: TObject);
begin
  ViewType := vtName;
end;

procedure TWVRFM1003.N3Click(Sender: TObject);
begin
  ViewType := vtNameAndGroup;
end;

procedure TWVRFM1003.N4Click(Sender: TObject);
begin
  ViewType := vtNameAndGroupAndTelNo;
end;

procedure TWVRFM1003.SetViewType(const Value: TViewType);
begin
  if FViewType <> Value then
  begin
    TimerREFRESH.Enabled := False;

    FViewType := Value;

    Label1.Caption := ' ' + VIEW_TYPE_NAME[Value];
    Label1.Update();

    RefreshAllNodes();

    TimerREFRESH.Enabled := True;
  end;
end;

procedure TWVRFM1003.Label1Click(Sender: TObject);
begin
  PopupMenu2.Popup(Mouse.CursorPos.X, Mouse.CursorPos.Y);
end;

procedure TWVRFM1003.SetViewOnline(const Value: Boolean);
begin
  if FViewOnline <> Value then
  begin
    TimerREFRESH.Enabled := False;

    FViewOnline := Value;

    CheckBoxONLINE.Checked := FViewOnline;

    RefreshAllNodes();

    TimerREFRESH.Enabled := True;
  end;
end;

procedure TWVRFM1003.SpeedButtonSettingClick(Sender: TObject);
var
  s: string;
  i, code: Integer;
Label
  INPUT_TIME;
begin
  TimerREFRESH.Enabled := False;

  INPUT_TIME:

  s := IntToStr(TimerREFRESH.Interval div 1000);

  if InputQuery('업데이트 주기 설정', '설정하고자 하는 업데이트 주기를 초 단위로 입력하십시요.',
    s) then
  begin
    Val(s, i, code);
    if code <> 0 then
    begin
      MessageBox(Handle, PChar('숫자만 입력하셔야 합니다. 다시 입력하십시요.'),
        PChar('업데이트 주기 입력'),
        MB_OK+MB_ICONINFORMATION);
      goto INPUT_TIME;
    end;

    if i * 1000 < 3000 then
    begin
      MessageBox(Handle,
        PChar('입력하신 주기가 너무 짧습니다.'#13#13+
              '주기가 너무 짧을 경우 시스템에 과도한 부하를 유발할 수 도 있습니다.'#13#13+
              '주기를 늘려서 다시 설정하십시요.'),
        PChar('업데이트 주기 입력'),
        MB_OK+MB_ICONINFORMATION);
      goto INPUT_TIME;
    end;

    TimerREFRESH.Interval := i * 1000;
  end;

  TimerREFRESH.Enabled := True;
end;

end.
