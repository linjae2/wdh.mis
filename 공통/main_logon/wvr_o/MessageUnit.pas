unit MessageUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, Buttons;

type
  TMsgForm = class(TForm)
    CloseTimer: TTimer;
    ShowTimer: TTimer;
    Panel2: TPanel;
    Panel3: TPanel;
    Label1: TLabel;
    SpeedButton1: TSpeedButton;
    Panel4: TPanel;
    Panel1: TPanel;
    MsgLabel: TLabel;
    procedure CloseTimerTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ShowTimerTimer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure MsgLabelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
  private
    AHeight, bHeight, bTop: Integer;
    FNewRect: TRect;
    OldWndProc: TWndMethod;
    DefaultLabelHeight: Integer;
    DefaultClientHeight: Integer;
    
    FMailStrings: TStringList;
    procedure SetMsgString(Value: String);
    procedure NewLabelProc(var Message: TMessage);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  public
    property MsgString: String write SetMsgString;
    property NewRect: TRect read FNewRect write FNewRect;
  end;

var
  MsgForm: TMsgForm;

procedure ViewMessage(msgstr: String);
procedure CloseMessage();

implementation

uses MainUnit, DMUnit;

{$R *.dfm}

const
  SNAP_SIZE = 5;//10;
  ORIGIN_HEIGHT = 45;
  ORIGIN_WIDTH  = 352;
  TIMER_INTERVAL= 15;

procedure ViewMessage(msgstr: String);
var
  Rect: TRect;
begin
  if MsgForm <> nil then
    MsgForm.MsgString := msgstr
  else begin
    MsgForm := TMsgForm.Create(Application);
    MsgForm.MsgString := msgstr;
    SystemParametersInfo(SPI_GETWORKAREA, 0, Pointer(@Rect), 0);
    MsgForm.NewRect := Rect;
    MsgForm.Top := MsgForm.FNewRect.Bottom;
    MsgForm.Height := 0;
    MsgForm.Width := ORIGIN_WIDTH;
    MsgForm.Show();
  end;
end;

procedure CloseMessage();
begin
  if MsgForm = nil then
    Exit;

  MsgForm.CloseTimer.Enabled := True;
end;

procedure TMsgForm.CloseTimerTimer(Sender: TObject);
begin
  CloseTimer.Enabled := False;
  ShowTimer.Tag := 1;
  ShowTimer.Enabled := True;
  bTop := 0;
end;

procedure TMsgForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  FreeAndNil(FMailStrings);
  
  Action := caFree;
  MsgForm := nil;
end;

procedure TMsgForm.SetMsgString(Value: String);
var
  Rect: TRect;
begin
  FMailStrings.Text := Value;

  MsgLabel.Caption := Value;

  AHeight := DefaultClientHeight + (FMailStrings.Count * DefaultLabelHeight);
  if not ShowTimer.Enabled then
  begin
    Height := AHeight;
    Top := FNewRect.Bottom - Height;
  end;
end;

procedure TMsgForm.ShowTimerTimer(Sender: TObject);
begin
  Left := FNewRect.Right - Self.Width;
  // Æû »ý¼º
  if ShowTimer.Tag = 0 then begin
    Top := FNewRect.Bottom - bTop;

    Inc(bTop, SNAP_SIZE);    
    if bHeight >= AHeight then begin
      ShowTimer.Enabled := False;
      //CloseTimer.Enabled := True;
      Exit;
    end
    else begin
      Inc(bHeight, SNAP_SIZE);
      Height := bHeight;
    end;
  end
  // Æû ¼Ò¸ê
  else begin
    if bHeight = 0 then begin
      ShowTimer.Enabled := False;
      Close();
    end
    else begin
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
end;

procedure TMsgForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);

  Params.Style := Params.Style and not WS_CAPTION or WS_POPUP;
  Params.ExStyle := Params.ExStyle {or WS_EX_TOOLWINDOW} or WS_EX_NOACTIVATE;
  Params.WndParent := GetDesktopWindow();
end;

procedure TMsgForm.MsgLabelClick(Sender: TObject);
begin
  ShowTimer.Enabled := False;
  CloseTimer.Enabled := False;

  //PostMessage(OCSMainForm.Handle, WM_SHOWMAIL, 0, 0);
end;

procedure TMsgForm.NewLabelProc(var Message: TMessage);
begin
  case Message.Msg of
    CM_MOUSEENTER:
      begin
        MsgLabel.Font.Style := MsgLabel.Font.Style + [fsUnderline];
        MsgLabel.Font.Color := clBlue;
      end;
    CM_MOUSELEAVE:
      begin
        MsgLabel.Font.Style := MsgLabel.Font.Style - [fsUnderline];
        MsgLabel.Font.Color := clWindowText;
      end;
  end;

  OldWndProc(Message);
end;

procedure TMsgForm.FormCreate(Sender: TObject);
begin
  FMailStrings := TStringList.Create();
  
  DefaultLabelHeight := MsgLabel.Height;
  DefaultClientHeight := ORIGIN_HEIGHT - DefaultLabelHeight;

  OldWndProc := MsgLabel.WindowProc;
  MsgLabel.WindowProc := NewLabelProc;
end;

procedure TMsgForm.SpeedButton1Click(Sender: TObject);
begin
  Close();
end;

end.
