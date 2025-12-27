unit SMRUEXPT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids;

type
  TSMRFEXPT = class(TForm)
    Edit1: TEdit;
    BitBtnClose: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    PanelSUGA: TPanel;
    PanelENG: TPanel;
    BitBtn2: TBitBtn;
    StringGrid1: TStringGrid;
    Edit2: TEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    procedure BitBtnCloseClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure StringGrid1SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
    procedure Get_PT;
  public
    procedure ComboValue(Sender: TComboBox; len: integer; v_str: string);
  end;

var
  SMRFEXPT: TSMRFEXPT;

implementation

{$R *.DFM}

uses smr_dta_server_c, SMRUCOMM, SMRUUSER, ComFunc, DLLUnit;

procedure TSMRFEXPT.BitBtnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TSMRFEXPT.FormCreate(Sender: TObject);
begin
  with StringGrid1 do begin
    Cells[0, 0] := '진료과';
    ColWidths[0] := 100;
    Cells[1, 0] := '진료과코드';
    ColWidths[1] := 0;
    Cells[2, 0] := '순번';
    ColWidths[2] := 40;
    Cells[3, 0] := '검사코드';
    ColWidths[3] := 80;
    Cells[4, 0] := '위치코드';
    ColWidths[4] := 0;
    Cells[5, 0] := '환자가는곳';
    ColWidths[5] := 280;
  end;
  Get_PT;
end;

procedure TSMRFEXPT.BitBtn2Click(Sender: TObject);
begin
  Get_PT;
end;

procedure TSMRFEXPT.BitBtn3Click(Sender: TObject);
var
  rows: integer;
begin
  //RPC CALL
  rows := coexloct_delete(Edit1.Text, copy(ComboBox1.Text, 1, 3), Edit2.Text);
  if rows > 0 then
    ShowMessage('정상적으로 처리되었습니다.')
  else if rows = 0 then
    ShowMessage('존재하지 않는 코드 입니다.')
  else if rows = -2292 then
    ShowMessage('사용자가 사용중 입니다.')
  else
    ShowMessage('시스템에 문제가 있습니다.' + IntToStr(rows));

  //다시한번 조회한다.
  Get_PT;
end;

procedure TSMRFEXPT.Get_PT;
var
  i, rows: integer;
var
  msg: array[0..100] of Char;
var
  va_deptname, va_meddept, va_seqno: Variant;
var
  va_examcode, va_patgoto, va_examdesc: Variant;
begin
  //RPC CALL
  rows := coexloct_all(va_deptname, va_meddept, va_seqno,
    va_examcode, va_patgoto, va_examdesc);

  if IsRpcError('coexloct_all', rows) then Exit;

  //Data가 없으면 끝낸다.
  if rows = 0 then begin
    StringGrid1.RowCount := 2;
    StringGrid1.Cells[0, 1] := '';
    StringGrid1.Cells[1, 1] := '';
    StringGrid1.Cells[2, 1] := '';
    StringGrid1.Cells[3, 1] := '';
    StringGrid1.Cells[4, 1] := '';
    StringGrid1.Cells[5, 1] := '';
    exit;
  end;

  //가져온 값의 총갯수를 보낸다.
  StringGrid1.RowCount := rows + 1;

  //가져온 값을 화면에 보낸다.
  for i := 1 to rows do begin
    rows := coexloct_all(va_deptname, va_meddept, va_seqno,
      va_examcode, va_patgoto, va_examdesc);

    StringGrid1.Cells[0, i] := va_deptname[i - 1];
    StringGrid1.Cells[1, i] := va_meddept[i - 1];
    StringGrid1.Cells[2, i] := va_seqno[i - 1];
    StringGrid1.Cells[3, i] := va_examcode[i - 1];
    StringGrid1.Cells[4, i] := va_patgoto[i - 1];
    StringGrid1.Cells[5, i] := va_examdesc[i - 1];
  end;
end;

procedure TSMRFEXPT.BitBtn1Click(Sender: TObject);
var
  rows: integer;
begin
  //현재 상태를 파악한다.
  if (Edit1.Text = '') or
    (Edit2.Text = '') or
    (ComboBox1.Text = '') or
    (ComboBox2.Text = '') then begin
    ShowMessage('입력창에 모든 값이 있어야 합니다.');
    exit;
  end;

  //RPC CALL
  rows := coexloct_insert(Edit1.Text, copy(ComboBox1.Text, 1, 3),
    Edit2.Text, copy(ComboBox2.Text, 1, 2));

  //MESSAGE처리
  if rows = 1 then begin
    ShowMessage('정상적으로 처리되었습니다.');
    Get_PT;
  end
  else if rows = -1 then begin
    ShowMessage('이미 등록되어 있습니다.');
    Get_PT;
  end
  else begin
    ShowMessage('전산과로 연락하십시요.');
    Get_PT;
  end;

  Edit1.Text := StringGrid1.Cells[3, StringGrid1.Row];
  Edit2.Text := StringGrid1.Cells[2, StringGrid1.Row];
  ComboValue(ComboBox1, 3, StringGrid1.Cells[1, StringGrid1.Row]);
  ComboValue(ComboBox2, 2, StringGrid1.Cells[4, StringGrid1.Row]);
end;

procedure TSMRFEXPT.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 13 then BitBtn2Click(Sender);
end;

procedure TSMRFEXPT.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
end;

procedure TSMRFEXPT.StringGrid1SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  Edit1.Text := StringGrid1.Cells[3, Row];
  Edit2.Text := StringGrid1.Cells[2, Row];
  ComboValue(ComboBox1, 2, StringGrid1.Cells[1, Row]);
  ComboValue(ComboBox2, 2, StringGrid1.Cells[4, Row]);
end;

procedure TSMRFEXPT.FormShow(Sender: TObject);
var
  i, rows: integer;
var
  va_meddept, va_deptname: Variant;
  va_patgoto, va_examdesc, va_examdetl: Variant;
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
    
  //RPC CALL
  rows := smr_meddept(va_meddept, va_deptname);
  if IsRpcError('smr_meddept', rows) then Exit;

  if rows < 0 then exit;

  ComboBox1.Clear;
  for i := 1 to rows do
    ComboBox1.Items.Add(va_meddept[i - 1] + ' ' + va_deptname[i - 1]);

  //RPC CALL
  rows := copatgot_all(va_patgoto, va_examdesc, va_examdetl);
  if IsRpcError('copatgot_all', rows) then Exit;

  if rows < 0 then exit;

  ComboBox2.Clear;
  for i := 1 to rows do
    ComboBox2.Items.Add(va_patgoto[i - 1] + ' ' + va_examdesc[i - 1]);

  //화면의 처음상태를 만들어 준다.
  Edit1.Text := StringGrid1.Cells[3, 1];
  Edit2.Text := StringGrid1.Cells[2, 1];
  ComboValue(ComboBox1, 2, StringGrid1.Cells[1, 1]);
  ComboValue(ComboBox2, 2, StringGrid1.Cells[4, 1]);
end;

//현재 ComBoBox의 값을 치환한다.

procedure TSMRFEXPT.ComboValue(Sender: TComboBox; len: integer; v_str: string);
var
  i: integer;
begin
  for i := 0 to Sender.Items.Count - 1 do begin
    if copy(v_str, 1, len) = copy(Sender.Items[i], 1, len) then begin
      Sender.Text := Sender.Items[i];
      Sender.ItemIndex := i;
      break;
    end;
  end;
end;

procedure TSMRFEXPT.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFEXPT := nil;
end;

end.

