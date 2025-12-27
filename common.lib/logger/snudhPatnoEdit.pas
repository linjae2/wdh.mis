unit snudhPatnoEdit;

interface

uses
  SysUtils, Classes, Controls, StdCtrls, Buttons, Windows, Forms, Messages;

type
  TsnudhPatnoEdit = class(TCustomEdit)
  private
    FMaxLength: Integer;
    procedure CopyToClipboard();
    procedure PasteFromClipboard();

  protected
    procedure WMChar(var Msg: TWMChar); message WM_CHAR;
    procedure KeyPress(var Key: Char); override;

  public
    procedure SetClipBoard(const PatNo: pChar);

  published
    property Anchors;
    property AutoSelect;
    property AutoSize;
    property BevelEdges;
    property BevelInner;
    property BevelKind default bkNone;
    property BevelOuter;
    property BiDiMode;
    property BorderStyle;
    property CharCase default ecUpperCase;
    property Color;
    property Constraints;
    property Ctl3D;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property Font;
    property HideSelection;
    property ImeMode default imSAlpha;
    property ImeName;
    property MaxLength default 8;
    property OEMConvert;
    property ParentBiDiMode;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PasswordChar;
    property PopupMenu;
    property ReadOnly;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Text;
    property Visible;
    property OnChange;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;

  public
    constructor Create(AOwner: TComponent); override;
  end;

procedure Register;

implementation

//uses Controls;

type
  PPatRec = ^TPatRec;
  TPatRec = array[0..8] of Char;

var
  CF_PATNO: Word = 0;

//{$R 'PatnoEdit.dcr'}

procedure Register;
begin
  RegisterComponents('snudh OCS', [TsnudhPatnoEdit]);
end;

{ TPatnoEdit }

procedure TsnudhPatnoEdit.CopyToClipboard;
var
  DataHandle: THandle;
  ppr: PPatRec;
begin
  SendMessage(Handle, WM_COPY, 0, 0);
  DataHandle := GlobalAlloc(GMEM_DDESHARE or GMEM_MOVEABLE, SizeOf(TPatRec));
  ppr := GlobalLock(DataHandle);
  GetTextBuf(ppr^, SizeOf(TPatRec));
  GlobalUnlock(DataHandle);

  OpenClipboard(Handle);
  EmptyClipboard();
  SetClipboardData(CF_TEXT, DataHandle);
  SetClipboardData(CF_PATNO, DataHandle);
  CloseClipboard();
end;

constructor TsnudhPatnoEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);

  ImeMode     := imSAlpha;
  CharCase    := ecUpperCase;
  MaxLength   := 8;
end;

procedure TsnudhPatnoEdit.KeyPress(var Key: Char);
var
  Len: Integer;
  P: PChar;
  patNo: TPatRec;
begin
  inherited KeyPress(Key);
  if (Owner is TWinControl) then begin
    if Key = Char(VK_RETURN) then begin
      Len := GetTextLen();
      if (Len = 0) then begin
        PasteFromClipboard();
        Len := GetTextLen();
      end
      else begin
        // 차트번호 자리수 조정
        if (Len < MaxLength) then begin
          P := StrAlloc(SizeOf(TPatRec) + 1);
          try
            Len := MaxLength - Len;
            GetTextBuf(@P[Len], StrBufSize(P) - Len);
            if (P[Len] in ['0'..'9']) then begin
              FillChar(P[0], Len, '0');
              SetTextBuf(P);
              Len := MaxLength;
            end;
          finally
            StrDispose(P);
          end;
        end;
        if (Len = MaxLength) then CopyToClipboard();
      end;
      if (Len = MaxLength) then begin
        if HiWord(GetKeyState(VK_SHIFT)) <> 0 then
          PostMessage((Owner as TWinControl).Handle, WM_NEXTDLGCTL, 1, 0)
        else
          PostMessage((Owner as TWinControl).Handle, WM_NEXTDLGCTL, 0, 0);
      end;
    end;
  end;
end; (*KeyPress*)

procedure TsnudhPatnoEdit.PasteFromClipboard;
var
  DataHandle: THandle;
begin
  if IsClipboardFormatAvailable(CF_PATNO) then begin
    OpenClipboard(Handle);
    DataHandle := GetClipboardData(CF_PATNO);
    try
      //Text := PPatRec(GlobalLock(DataHandle))^;
      SetTextBuf(PPatRec(GlobalLock(DataHandle))^)
    finally
      GlobalUnlock(DataHandle);
      CloseClipboard();
    end;
  end
  else Perform(WM_PASTE, 0, 0);
end;


procedure TsnudhPatnoEdit.SetClipBoard(const PatNo: pChar);
var
  DataHandle: THandle;
  ppr: PPatRec;
begin
  DataHandle := GlobalAlloc(GMEM_DDESHARE or GMEM_MOVEABLE, SizeOf(TPatRec));
  ppr := GlobalLock(DataHandle);
  StrLCopy(pChar(ppr), PatNo, SizeOf(TPatRec));
  ppr[8] := #00;
  GlobalUnlock(DataHandle);

  OpenClipboard(Handle);
  EmptyClipboard();
  //SetClipboardData(CF_TEXT, DataHandle);
  SetClipboardData(CF_PATNO, DataHandle);
  CloseClipboard();
end;

procedure TsnudhPatnoEdit.WMChar(var Msg: TWMChar);
var
  Len: Integer;
begin
  if (GetKeyState(VK_CONTROL) < 0) then inherited else
  begin
    if char(Msg.CharCode) in ['a'..'z'] then Msg.CharCode := Msg.CharCode + Ord('Z') - Ord('z');
    if char(Msg.CharCode) in ['0'..'9', 'A'..'Z', #08, #13] then inherited
    else Msg.Result := 0;
  end;
  //Len := GetTextLen();
end;

initialization
  if CF_PATNO = 0 then CF_PATNO := RegisterClipboardFormat('SNUDH Patient Number');

end.
