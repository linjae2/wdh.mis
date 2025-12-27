unit MessageUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons, ShadowUnit;

type
  PMailType = ^TMailType;
  TMailType = record
    workdate: string[19];
    userid: string[7];
    receid: string[7];
  end;
  TMessageType = (mtMail, mtUpdate);

  TMsgForm = class(TShadowForm)
    CloseTimer: TTimer;
    ShowTimer: TTimer;
    Panel2: TPanel;
    Panel3: TPanel;
    Label1: TLabel;
    SpeedButtonCLOSE: TSpeedButton;
    Panel4: TPanel;
    Panel1: TPanel;
    MsgLabel: TLabel;
    procedure CloseTimerTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ShowTimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure MsgLabelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButtonCLOSEClick(Sender: TObject);
  private
    AHeight, bHeight, bTop: Integer;
    FNewRect: TRect;
    OldWndProc: TWndMethod;
    DefaultLabelHeight: Integer;
    DefaultClientHeight: Integer;

    FMailStrings: TStringList;
    FMsgString: string;
    MailList: TList;
    FMessageType: TMessageType;
    FUpdateString: string;
    procedure SetMsgString(Value: string);
    procedure NewLabelProc(var Message: TMessage);
    procedure SetUpdateString(const Value: string);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    property MsgString: string read FMsgString write SetMsgString;
    property UpdateString: string read FUpdateString write SetUpdateString;
    property NewRect: TRect read FNewRect write FNewRect;
    property MessageType: TMessageType read FMessageType write FMessageType;
  end;

var
  MsgForm: TMsgForm;
  UpdateMsgForm: TMsgForm;
  SoundPlayable: Boolean;
  ResourceStream: TResourceStream;

procedure ViewMessage(msgstr: string; const MessageType: TMessageType);
procedure CloseMessage(const MessageType: TMessageType);

implementation

uses MainUnit, uDM, MMSystem, wvr_dta_i01_c, wvr_func;

{$R *.dfm}

const
  SNAP_SIZE           = 5; //10;
  TIMER_INTERVAL      = 15;
    
  ORIGIN_HEIGHT       = 45;
  ORIGIN_WIDTH        = 352;
  ORIGIN_UPDATE_WIDTH = 300;

resourcestring
  rsOCS_MAIL   = 'OCS 메일';
  rsOCS_NOTIFY = 'OCS 알림';

function IsNT4: Boolean;
var
  VersionInfo: _OSVERSIONINFOA;
begin
  Result := False;

  VersionInfo.dwOSVersionInfoSize := sizeof(VersionInfo);
  GetVersionEx(VersionInfo);

  if VersionInfo.dwPlatformId = VER_PLATFORM_WIN32_NT Then
  begin
    if (VersionInfo.dwMajorVersion <= 4) and ((VersionInfo.dwMinorVersion = 0) or
      (VersionInfo.dwMinorVersion = 51)) Then
      Result := True;
  end;
end;

function IsWinXP: Boolean;
begin
  Result := (Win32Platform = VER_PLATFORM_WIN32_NT) and (Win32MajorVersion >= 5)
              and (Win32MinorVersion >= 1);
end;

procedure ViewMessage(msgstr: string; const MessageType: TMessageType);
var
  Rect: TRect;
begin
  case MessageType of
    mtMail:
      begin
        if MsgForm <> nil then
        begin
          if MsgForm.MsgString <> msgstr then
            if SoundPlayable then
              SndPlaySound(ResourceStream.Memory, SND_MEMORY or SND_ASYNC);

          MsgForm.MsgString := msgstr;
        end
        else
        begin
          if SoundPlayable then
            SndPlaySound(ResourceStream.Memory, SND_MEMORY or SND_ASYNC);

          MsgForm := TMsgForm.Create(Application);
          MsgForm.MsgString := msgstr;
          SystemParametersInfo(SPI_GETWORKAREA, 0, Pointer(@Rect), 0);
          MsgForm.NewRect := Rect;
          MsgForm.Top := MsgForm.FNewRect.Bottom;
          MsgForm.Height := 0;
          MsgForm.Width := ORIGIN_WIDTH;
          MsgForm.MessageType := MessageType;
          MsgForm.Label1.Caption := rsOCS_MAIL;
          MsgForm.Show();
        end;
      end;
    mtUpdate:
      begin
        if UpdateMsgForm <> nil then
        begin
          if UpdateMsgForm.UpdateString <> msgstr then
            if SoundPlayable then
              SndPlaySound(ResourceStream.Memory, SND_MEMORY or SND_ASYNC);

          UpdateMsgForm.UpdateString := msgstr;
        end
        else
        begin
          if SoundPlayable then
            SndPlaySound(ResourceStream.Memory, SND_MEMORY or SND_ASYNC);

          UpdateMsgForm := TMsgForm.Create(Application);
          UpdateMsgForm.UpdateString := msgstr;
          SystemParametersInfo(SPI_GETWORKAREA, 0, Pointer(@Rect), 0);
          UpdateMsgForm.NewRect := Rect;
          UpdateMsgForm.Top := UpdateMsgForm.FNewRect.Bottom;
          UpdateMsgForm.Height := 0;
          UpdateMsgForm.Width := ORIGIN_UPDATE_WIDTH;
          UpdateMsgForm.MessageType := MessageType;
          UpdateMsgForm.Label1.Caption := rsOCS_NOTIFY;
          UpdateMsgForm.Show();
        end;      
      end;
  end;
end;

procedure CloseMessage(const MessageType: TMessageType);
begin
  case MessageType of
    mtMail:
      begin
        if MsgForm = nil then
          Exit;

        MsgForm.CloseTimer.Enabled := True;
      end;
    mtUpdate:
      begin
        if UpdateMsgForm = nil then
          Exit;
        UpdateMsgForm.CloseTimer.Enabled := True;
      end;
  end;
end;

procedure TMsgForm.CloseTimerTimer(Sender: TObject);
begin
  CloseTimer.Enabled := False;
  ShowTimer.Tag := 1;
  ShowTimer.Enabled := True;
  bTop := 0;
end;

procedure TMsgForm.FormClose(Sender: TObject; var Action: TCloseAction);
var
  pmt: PMailType;
  res, i: Integer;
begin
  case MessageType of
    mtMail:
      begin
        FreeAndNil(FMailStrings);

        for i := MailList.Count -1 downto 0 do
        begin
          pmt := PMailType(MailList[i]);
          if pmt <> nil then
          begin
            try
              res := WVR_DTA_MDXMAILT_UPD01(Trim(pmt^.workdate), Trim(pmt^.userid), Trim(pmt^.receid), 'Y');
              if res < 0 then begin
                 SQLError('WVR_DTA_MDXMAILT_UPD01');
                 Exit;
              end;
            finally
              Dispose(pmt);
            end;
          end;
        end;
        FreeAndNil(MailList);

        Action := caFree;
        MsgForm := nil;

        OCSMainForm.StartMailMonitor();
      end;
    mtUpdate:
      begin
        FreeAndNil(FMailStrings);
        FreeAndNil(MailList);

        Action := caFree;
        UpdateMsgForm := nil;

        OCSMainForm.StartUpdateMonitor();
      end;
  end;
end;

procedure TMsgForm.SetMsgString(Value: string);
var
  maildatalist: TStringList;
  i, j: Integer;
  pmt: PMailType;
  tmpStr: string;
begin
  if FMsgString <> Value then
  begin
    FMsgString := Value;

    FMailStrings.Text := Value;

    MsgLabel.Caption := '';

    AHeight := DefaultClientHeight + (FMailStrings.Count * DefaultLabelHeight);

    maildatalist := TStringList.Create();
    try
    
      for i := 0 to FMailStrings.Count -1 do
      begin
        maildatalist.Clear();

        ExtractStrings([#7], [' '], PChar(FMailStrings[i]), maildatalist);

        if maildatalist.Count = 4 then
        begin
          if tmpStr <> '' then tmpStr := tmpStr + #13;
          tmpStr := tmpStr + maildatalist[0];

          if MailList.Count = 0 then
          begin
            New(pmt);
            with pmt^ do
            begin
              workdate := Trim(maildatalist[1]);
              userid := Trim(maildatalist[2]);
              receid := Trim(maildatalist[3]);
            end;
            MailList.Add(pmt);
          end
          else
          begin
            for j := 0 to MailList.Count -1 do
            begin
              // 이전에 추가 되어 있는 메일이 없으면
              if not ( ( Trim(PMailType(MailList[j]).workdate) = Trim(maildatalist[1]) ) and
                 ( Trim(PMailType(MailList[j]).userid) = Trim(maildatalist[2]) ) and
                 ( Trim(PMailType(MailList[j]).receid) = Trim(maildatalist[3]) ) ) then
              begin
                New(pmt);
                with pmt^ do
                begin
                  workdate := Trim(maildatalist[1]);
                  userid := Trim(maildatalist[2]);
                  receid := Trim(maildatalist[3]);
                end;
                MailList.Add(pmt);
              end;
            end;
          end;
        end;
      end;

      MsgLabel.Caption := tmpStr;
    finally
      maildatalist.Free;
    end;
    
    if not ShowTimer.Enabled then
    begin
      Height := AHeight;
      Top := FNewRect.Bottom - Height;
    end;
  end;
end;

procedure TMsgForm.ShowTimerTimer(Sender: TObject);
begin
  Left := FNewRect.Right - Self.Width;
  // 폼 생성
  if ShowTimer.Tag = 0 then
  begin
    Top := FNewRect.Bottom - bTop;

    Inc(bTop, SNAP_SIZE);
    if bHeight >= AHeight then
    begin
      ShowTimer.Enabled := False;
      //CloseTimer.Enabled := True;
      Exit;
    end
    else
    begin
      Inc(bHeight, SNAP_SIZE);
      Height := bHeight;
    end;
  end
    // 폼 소멸
  else
  begin
    if bHeight = 0 then
    begin
      ShowTimer.Enabled := False;
      Close();
    end
    else
    begin
      Dec(bHeight, SNAP_SIZE);
      Height := bHeight;
    end;
    Inc(bTop, SNAP_SIZE);
    //Dec(bTop, 2);
    Top := (FNewRect.Bottom - AHeight) + bTop;
  end;
end;

procedure TMsgForm.FormShow(Sender: TObject);
begin
  ShowTimer.Interval := TIMER_INTERVAL;
  CloseTimer.Interval := TIMER_INTERVAL;

  bHeight := 0;
  bTop := 0;
  ShowTimer.Tag := 0;
  ShowTimer.Enabled := True;
  CloseTimer.Enabled := False;
end;

procedure TMsgForm.CreateParams(var Params: TCreateParams);
const
  CS_DROPSHADOW = $00020000;   // MS 12/01/2002
begin
  inherited CreateParams(Params);

  Params.Style := Params.Style and not WS_CAPTION or WS_POPUP;

  if IsNT4 then
    Params.ExStyle := Params.ExStyle or WS_EX_TOOLWINDOW
  else
    Params.ExStyle := Params.ExStyle or WS_EX_TOOLWINDOW or WS_EX_NOACTIVATE;

  if (IsWinXP) then
    Params.WindowClass.Style := Params.WindowClass.Style or CS_DROPSHADOW;

  Params.WndParent := GetDesktopWindow;
End;

procedure TMsgForm.MsgLabelClick(Sender: TObject);
begin
  case MessageType of
    mtMail:
      begin
        ShowTimer.Enabled := False;
        CloseTimer.Enabled := False;

        PostMessage(OCSMainForm.Handle, WM_SHOWMAIL, 0, 0);
      end;
    mtUpdate:
      begin
        ShowTimer.Enabled := False;
        CloseTimer.Enabled := False;

        PostMessage(OCSMainForm.Handle, WM_UPDATE, 0, 0);
      end;
  end;
end;

procedure TMsgForm.NewLabelProc(var Message: TMessage);
begin
  case Message.Msg of
    CM_MOUSEENTER:
      begin
        //MsgLabel.Font.Style := MsgLabel.Font.Style + [fsUnderline];
        MsgLabel.Font.Color := clBlue;
      end;
    CM_MOUSELEAVE:
      begin
        //MsgLabel.Font.Style := MsgLabel.Font.Style - [fsUnderline];
        MsgLabel.Font.Color := clWindowText;
      end;
  end;

  OldWndProc(Message);
end;

procedure TMsgForm.FormCreate(Sender: TObject);
begin
  FMailStrings := TStringList.Create();
  MailList := TList.Create();

  DefaultLabelHeight := MsgLabel.Height;
  DefaultClientHeight := ORIGIN_HEIGHT - DefaultLabelHeight;

  OldWndProc := MsgLabel.WindowProc;
  MsgLabel.WindowProc := NewLabelProc;
end;

procedure TMsgForm.SpeedButtonCLOSEClick(Sender: TObject);
begin
  case MessageType of
    mtMail:
      begin
        OCSMainForm.StopMailMonitor();
      end;
    mtUpdate:
      begin
        OCSMainForm.StopUpdateMonitor();
      end;
  end;
end;

procedure TMsgForm.SetUpdateString(const Value: string);
begin
  if FUpdateString <> Value then
  begin
    FUpdateString := Value;

    FMailStrings.Text := Value;

    MsgLabel.Caption := '';

    AHeight := DefaultClientHeight + (FMailStrings.Count * DefaultLabelHeight);

    MsgLabel.Caption := Value;

    if not ShowTimer.Enabled then
    begin
      Height := AHeight;
      Top := FNewRect.Bottom - Height;
    end;
  end;
end;

end.

