unit smrulog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, Buttons, Grids, UltraGrid, ImgList;

type
  TSMRFLOG = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    DateTimePickerFROM: TDateTimePicker;
    Label2: TLabel;
    DateTimePickerTO: TDateTimePicker;
    Label3: TLabel;
    EditUSER: TEdit;
    SpeedButton1: TSpeedButton;
    Label4: TLabel;
    Label5: TLabel;
    EditIP: TEdit;
    Label6: TLabel;
    EditPCNAME: TEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    UltraGridLOG: TUltraGrid;
    BitBtn3: TBitBtn;
    EditPGM: TEdit;
    SpeedButton2: TSpeedButton;
    ImageList1: TImageList;
    RadioGroup1: TRadioGroup;
    procedure FormCreate(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SpeedButton2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure UltraGridLOGMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure UltraGridLOGDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
  private
    LoginTime: String;
    v_rtbl, v_rtblnm: Variant;
    Ascending: Boolean;
    SortColumn: Integer;
  public
  end;

var
  SMRFLOG: TSMRFLOG;

const
  IDX_USERID = 0;
  IDX_HNAME  = 1;
  IDX_DEPT   = 2;
  IDX_PGM    = 3;
  IDX_PGMNM  = 4;
  IDX_IP     = 5;
  IDX_PCNAME = 6;
  IDX_LOGIN  = 7;
  IDX_LOGOUT = 8;

implementation

uses smruuserlist, ComFunc, smr_dta_server_c, smrqlog, DLLUnit, Inifiles;

{$R *.dfm}

procedure TSMRFLOG.FormCreate(Sender: TObject);
begin
  DateTimePickerFROM.Date := Date();
  DateTimePickerTO.Date := Date();

  with UltraGridLOG do begin
    SetColAlignment(IDX_IP, taCenter);
    SetColAlignment(IDX_LOGIN, taCenter);
    SetColAlignment(IDX_LOGOUT, taCenter);
  end;

  res := smr_dta_coexecut_qry01('G', v_rtbl, v_rtblnm);  // 그룹만 가져온다.
  if IsRpcError('smr_dta_coexecut_qry01', res) then begin
    MessageBox(Handle, PChar('모듈 리스트를 가져오는데 실패하였습니다.'),
            PChar('모듈 리스트'), MB_OK+MB_ICONERROR);
  end;

  SortColumn := 0;
  Ascending := True;

  with TIniFile.Create('..\cfg\ocs.ini') do
    try
      g_PREVIEW := ReadString('PRINT', 'PREVIEW', 'YES');
    finally
      Free;
    end;
end;

procedure TSMRFLOG.SpeedButton1Click(Sender: TObject);
begin
  with TSMRFUSERLIST.Create(Self) do
    try
      if ShowModal = mrOk then begin
        EditUSER.Text := SelectedUser;
        EditUSER.SetFocus();
      end;
    finally
      Free;
    end;
end;

procedure TSMRFLOG.BitBtn2Click(Sender: TObject);
begin
  Close();
end;

procedure TSMRFLOG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFLOG := nil;
end;

procedure TSMRFLOG.SpeedButton2Click(Sender: TObject);
var
  s_rtbl, s_rtblnm: String;
begin
  if Get_Code_APOFM910(v_rtbl, v_rtblnm, s_rtbl, s_rtblnm,
          Mouse.CursorPos.Y - 20, Mouse.CursorPos.X - 20) then
  begin
    EditPGM.Text := s_rtbl;
    ActiveControl := EditPGM;
  end;
end;

procedure TSMRFLOG.BitBtn1Click(Sender: TObject);
var
  v_userid, v_hname, v_deptname, v_rtbl, v_rtblnm, v_userip, v_pcname,
  v_lstlogdt, v_todate: Variant;
  i: Integer;
  recdtype: String;
begin
  UltraGridLOG.Clear();
  UltraGridLOG.RowCount := 2;

  case RadioGroup1.ItemIndex of
    1: recdtype := 'G';
    2: recdtype := 'S';
    else recdtype := '';
  end;

  res := smr_dta_colghist_qry01(FormatDateTime('yyyy/MM/dd', DateTimePickerFROM.Date),
                FormatDateTime('yyyy/MM/dd', DateTimePickerTO.Date),
                EditUSER.Text, EditPGM.Text, EditIP.Text, EditPCNAME.Text, recdtype,
                v_userid, v_hname, v_deptname, v_rtbl, v_rtblnm, v_userip, v_pcname,
                v_lstlogdt, v_todate);
  if IsRpcError('smr_dta_colghist_qry01', res) then Exit;

  if res = 0 then
    MessageBox(Handle, PChar('해당하는 로그 리스트가 없습니다.'), PChar('로그 검색'),
                MB_OK+MB_ICONINFORMATION)
  else begin
    with UltraGridLOG do begin
      RowCount := res + 1;
      for i := 0 to res -1 do begin
        Cells[IDX_USERID, i+1] := v_userid[i];
        Cells[IDX_HNAME,  i+1] := v_hname[i];
        Cells[IDX_DEPT,   i+1] := v_deptname[i];
        Cells[IDX_PGM,    i+1] := v_rtbl[i];
        Cells[IDX_PGMNM,  i+1] := v_rtblnm[i];
        Cells[IDX_IP,     i+1] := v_userip[i];
        Cells[IDX_PCNAME, i+1] := v_pcname[i];
        Cells[IDX_LOGIN,  i+1] := v_lstlogdt[i];
        if v_todate[i] = '' then
          Cells[IDX_LOGOUT, i+1] := '사용중'
        else
          Cells[IDX_LOGOUT, i+1] := v_todate[i];
      end;
    end;
    SortStringgrid(UltraGridLOG, SortColumn, Ascending);
  end;
end;

procedure TSMRFLOG.BitBtn3Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;

  SMRQFLOG := TSMRQFLOG.Create(Self);
  try
    if g_PREVIEW = 'YES' then
      SMRQFLOG.QuickRep1.PreviewModal()
    else
      SMRQFLOG.QuickRep1.Print();
  finally
    FreeAndNil(SMRQFLOG);
  end;
end;

procedure TSMRFLOG.UltraGridLOGMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  nCol, nRow: Integer;
  Rect: TRect;
begin
  if Button <> mbLeft then Exit;

  UltraGridLOG.MouseToCell(X, Y, nCol, nRow);
  Rect := UltraGridLOG.CellRect(nCol, nRow);
  if nRow = 0 then begin
    if SortColumn <> nCol then Ascending := True
    else Ascending := not Ascending;

    SortColumn := nCol;    
    SortStringgrid(UltraGridLOG, nCol, Ascending);
  end;
end;

procedure TSMRFLOG.UltraGridLOGDrawCell(Sender: TObject; ACol,
  ARow: Integer; Rect: TRect; State: TGridDrawState);
var
  Icon: TIcon;
begin
  if ARow <> 0 then Exit;

  if ACol <> SortColumn then Exit;
  
  Icon := TIcon.Create();
  try
    ImageList1.GetIcon(Integer(Ascending), Icon);
    if Icon.Empty then Exit;

    UltraGridLOG.Canvas.Draw(
         Rect.Right - ImageList1.Width - 3,
         Rect.Top + ((Rect.Bottom - Rect.Top - ImageList1.Height) div 2),
         Icon);
  finally
    Icon.Free;
  end;
end;

procedure TSMRFLOG.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

end.
