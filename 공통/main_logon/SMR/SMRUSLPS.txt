unit SMRUSLPS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls;

type
  TSMRFSLPS = class(TForm)
    StringGrid1: TStringGrid;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtnClose: TBitBtn;
    PanelSUGA: TPanel;
    PanelENG: TPanel;
    Edit1: TEdit;
    Edit2: TEdit;
    StringGrid2: TStringGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    procedure FormShow(Sender: TObject);
    procedure BitBtnCloseClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure StringGrid1SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure BitBtn3Click(Sender: TObject);
    procedure StringGrid2SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
    procedure Get_SS(row: integer);
  public
  end;

var
  SMRFSLPS: TSMRFSLPS;

implementation

uses smr_dta_server_c, SMRUCOMM, ComFunc, DLLUnit;

{$R *.DFM}

procedure TSMRFSLPS.FormShow(Sender: TObject);
var
  va_slipcode: Variant;
var
  va_slipname: Variant;
var
  i, rows: integer;
var
  msg: array[0..100] of Char;
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
    
  //RPC CALL
  rows := sl_select(va_slipcode, va_slipname);

  if IsRpcError('sl_select', rows) then Exit;

  //Data가 없으면 끝낸다.
  if rows = 0 then begin
    StringGrid1.RowCount := 2;
    StringGrid1.Cells[0, 1] := '';
    StringGrid1.Cells[1, 1] := '';
    exit;
  end;

  //가져온 값의 총갯수를 보낸다.
  StringGrid1.RowCount := rows + 1;

  //가져온 값을 화면에 보낸다.
  for i := 1 to rows do begin
    StringGrid1.Cells[0, i] := va_slipcode[i - 1];
    StringGrid1.Cells[1, i] := va_slipname[i - 1];
  end;

  //소분류SLIP을 조회한다.
  Get_SS(StringGrid1.Row);
end;

procedure TSMRFSLPS.BitBtnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TSMRFSLPS.BitBtn2Click(Sender: TObject);
begin
  FormShow(Sender);
end;

procedure TSMRFSLPS.BitBtn1Click(Sender: TObject);
var
  rows: integer;
var
  va_count: Variant;
begin
  //현재 상태를 파악한다.
  if (Edit1.Text = '') or
    (Edit2.Text = '') then begin
    ShowMessage('모든 값이 있어야 합니다.');
    exit;
  end;

  //RPC CALL
  rows := ss_cnt(Edit1.Text, StringGrid1.Cells[0, StringGrid1.Row], va_count);
  if va_count[0] = '0' then
    rows := ss_insert(Edit1.Text, Edit2.Text,
      StringGrid1.Cells[0, StringGrid1.Row])
  else
    rows := ss_update(Edit2.Text, Edit1.Text,
      StringGrid1.Cells[0, StringGrid1.Row]);

  //MESSAGE처리
  if rows > 0 then begin
    FormShow(Sender);
  end;
end;

procedure TSMRFSLPS.StringGrid1SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  //소분류SLIP을 조회한다.
  Get_SS(ROW);
end;

procedure TSMRFSLPS.BitBtn3Click(Sender: TObject);
var
  rows: integer;
begin
  //조건이 되는 값을 가져온다.
  Edit1.Text := uppercase(Edit1.Text);
  if Edit1.Text = '' then Exit;

  if MessageBox(Handle, PChar('['+Edit1.Text + ' ' + Edit2.Text+'] 코드를 삭제합니다.'#13#13+
                              '삭제하시겠습니까?'),
                        PChar('소분류 삭제'),
                        MB_YESNO+MB_ICONQUESTION+MB_DEFBUTTON2) = ID_NO then Exit;

  //RPC CALL
  rows := ss_delete(Edit1.Text, StringGrid1.Cells[0, StringGrid1.Row]);
  if rows = 0 then
    ShowMessage('존재하지 않는 코드입니다.')
  else if rows < 0 then
    ShowMessage('시스템에 문제가 있습니다.');

  //다시한번 조회한다.
  FormShow(Sender);
end;

procedure TSMRFSLPS.Get_SS(ROW: integer);
var
  va_slipcode: Variant;
var
  va_slipname: Variant;
var
  i, rows: integer;
var
  msg: array[0..100] of Char;
begin
  //RPC CALL
  rows := ss_select(StringGrid1.Cells[0, ROW],
    va_slipcode, va_slipname);

  if IsRpcError('ss_select', rows) then Exit;

  //Data가 없으면 끝낸다.
  if rows = 0 then begin
    StringGrid2.RowCount := 2;
    StringGrid2.Cells[0, 1] := '';
    StringGrid2.Cells[1, 1] := '';
    Exit;
  end;

  //가져온 값의 총갯수를 보낸다.
  StringGrid2.RowCount := rows + 1;

  //가져온 값을 화면에 보낸다.
  for i := 1 to rows do begin
    StringGrid2.Cells[0, i] := va_slipcode[i - 1];
    StringGrid2.Cells[1, i] := va_slipname[i - 1];
  end;

  Edit1.Text := StringGrid2.Cells[0, StringGrid2.Row];
  Edit2.Text := StringGrid2.Cells[1, StringGrid2.Row];
end;

procedure TSMRFSLPS.StringGrid2SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  Edit1.Text := StringGrid2.Cells[0, Row];
  Edit2.Text := StringGrid2.Cells[1, Row];
end;

procedure TSMRFSLPS.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
end;

procedure TSMRFSLPS.StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
end;

procedure TSMRFSLPS.FormCreate(Sender: TObject);
begin
  with StringGrid1 do begin
    Cells[0, 0] := 'SLIP코드';
    Cells[1, 0] := 'SLIP명';
  end;

  with StringGrid2 do begin
    Cells[0, 0] := 'SLIP코드';
    Cells[1, 0] := 'SLIP명';
  end;
end;

procedure TSMRFSLPS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFSLPS := nil;
end;

end.

