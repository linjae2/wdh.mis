unit SMRUSLPL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls;

type
  TSMRFSLPL = class(TForm)
    StringGrid1: TStringGrid;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    BitBtnClose: TBitBtn;
    PanelSUGA: TPanel;
    PanelENG: TPanel;
    Edit1: TEdit;
    Edit2: TEdit;
    procedure FormShow(Sender: TObject);
    procedure BitBtnCloseClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure StringGrid1SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure BitBtn3Click(Sender: TObject);
    procedure StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
  public
  end;

var
  SMRFSLPL: TSMRFSLPL;

implementation

uses smr_dta_server_c, SMRUCOMM, ComFunc, DLLUnit;

{$R *.DFM}

procedure TSMRFSLPL.FormShow(Sender: TObject);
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

  Edit1.Text := StringGrid1.Cells[0, StringGrid1.Row];
  Edit2.Text := StringGrid1.Cells[1, StringGrid1.Row];
end;

procedure TSMRFSLPL.BitBtnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TSMRFSLPL.BitBtn2Click(Sender: TObject);
begin
  FormShow(Sender);
end;

procedure TSMRFSLPL.BitBtn1Click(Sender: TObject);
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
  rows := sl_cnt(Edit1.Text, va_count);
  if va_count[0] = '0' then
    rows := sl_insert(Edit1.Text, Edit2.Text)
  else
    rows := sl_update(Edit2.Text, Edit1.Text);

  //MESSAGE처리
  if rows > 0 then FormShow(Sender);
end;

procedure TSMRFSLPL.StringGrid1SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  Edit1.Text := StringGrid1.Cells[0, Row];
  Edit2.Text := StringGrid1.Cells[1, Row];
end;

procedure TSMRFSLPL.BitBtn3Click(Sender: TObject);
var
  rows: integer;
begin
  //조건이 되는 값을 가져온다.
  Edit1.Text := uppercase(Edit1.Text);
  if Edit1.Text = '' then Exit;

  if MessageBox(Handle, PChar('['+Edit1.Text + ' ' + Edit2.Text+'] 코드와 이 코드의 하위 코드를 모두 삭제합니다.'#13#13+
                              '삭제하시겠습니까?'),
                        PChar('대분류 삭제'),
                        MB_YESNO+MB_ICONQUESTION+MB_DEFBUTTON2) = ID_NO then Exit;
  //RPC CALL
  rows := sl_delete(Edit1.Text);
  if rows = 0 then
    ShowMessage('존재하지 않는 코드입니다.')
  else if rows < 0 then
    ShowMessage('시스템에 문제가 있습니다.');

  //다시한번 조회한다.
  FormShow(Sender);
end;

procedure TSMRFSLPL.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
end;

procedure TSMRFSLPL.FormCreate(Sender: TObject);
begin
  with StringGrid1 do begin
    Cells[0, 0] := 'SLIP코드';
    Cells[1, 0] := 'SLIP명';
  end;
end;

procedure TSMRFSLPL.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFSLPL := nil;
end;

end.

