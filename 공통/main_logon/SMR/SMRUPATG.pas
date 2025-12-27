unit SMRUPATG;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids;

type
  TSMRFPATG = class(TForm)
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
    Edit3: TEdit;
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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    LoginTime: String;
    procedure Get_PG;
    procedure StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
  public
  end;

var
  SMRFPATG: TSMRFPATG;

implementation

{$R *.DFM}

uses smr_dta_server_c, SMRUCOMM, SMRUUSER, ComFunc, DLLUnit;

procedure TSMRFPATG.BitBtnCloseClick(Sender: TObject);
begin
  close;
end;

//String값을 ComBoBox의 지정위치까지의 값과 비교후 하여 ComboBox를 선택한다.

procedure TSMRFPATG.StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
var
  i: integer;
begin
  if length(temp_str) >= 1 then begin
    for i := 0 to Sender.Items.Count - 1 do begin
      if temp_str = copy(Sender.Items[i], 1, pos) then begin
        Sender.Text := Sender.Items[i];
        break;
      end;
    end;
  end
  else
    Sender.Text := '';
end;

procedure TSMRFPATG.FormCreate(Sender: TObject);
begin
  with StringGrid1 do begin
    Cells[0, 0] := '위치코드';
    ColWidths[0] := 80;
    Cells[1, 0] := '명칭(진료)';
    ColWidths[1] := 200;
    Cells[2, 0] := '세부명칭';
    ColWidths[2] := 280;
  end;
  Get_PG;

  //화면의 처음상태를 만들어 준다.
  Edit1.Text := StringGrid1.Cells[0, 1];
  Edit2.Text := StringGrid1.Cells[1, 1];
  Edit3.Text := StringGrid1.Cells[2, 1];
end;

procedure TSMRFPATG.BitBtn2Click(Sender: TObject);
begin
  Get_PG;
end;

procedure TSMRFPATG.BitBtn3Click(Sender: TObject);
var
  rows: integer;
begin
  //RPC CALL
  rows := copatgot_delete(Edit1.Text);
  if rows > 0 then
    ShowMessage('정상적으로 처리되었습니다.')
  else if rows = 0 then
    ShowMessage('존재하지 않는 코드 입니다.')
  else if rows = -2292 then
    ShowMessage('사용자가 사용중 입니다.')
  else
    ShowMessage('시스템에 문제가 있습니다.' + IntToStr(rows));

  //다시한번 조회한다.
  Get_PG;
end;

procedure TSMRFPATG.Get_PG;
var
  i, rows: integer;
var
  msg: array[0..100] of Char;
var
  va_patgoto, va_examdesc, va_examdetl: Variant;
begin
  //RPC CALL
  rows := copatgot_all(va_patgoto, va_examdesc, va_examdetl);

  if IsRpcError('copatgot_all', rows) then Exit;

  //Data가 없으면 끝낸다.
  if rows = 0 then begin
    StringGrid1.RowCount := 2;
    StringGrid1.Cells[0, 1] := '';
    StringGrid1.Cells[1, 1] := '';
    StringGrid1.Cells[2, 1] := '';
    exit;
  end;

  //가져온 값의 총갯수를 보낸다.
  StringGrid1.RowCount := rows + 1;

  //가져온 값을 화면에 보낸다.
  for i := 1 to rows do begin
    StringGrid1.Cells[0, i] := va_patgoto[i - 1];
    StringGrid1.Cells[1, i] := va_examdesc[i - 1];
    StringGrid1.Cells[2, i] := va_examdetl[i - 1];
  end;
end;

procedure TSMRFPATG.BitBtn1Click(Sender: TObject);
var
  rows: integer;
begin
  //현재 상태를 파악한다.
  if (Edit1.Text = '') or
    (Edit2.Text = '') or
    (Edit3.Text = '') then begin
    ShowMessage('입력창에 모든 값이 있어야 합니다.');
    exit;
  end;

  //RPC CALL
  rows := copatgot_insert(Edit1.Text, Edit2.Text, Edit3.Text);

  //MESSAGE처리
  if rows = 1 then begin
    ShowMessage('정상적으로 처리되었습니다.');
    Get_PG;
  end
  else if rows = -1 then begin
    ShowMessage('이미 등록되어 있습니다.');
    Get_PG;
  end
  else begin
    ShowMessage('전산과로 연락하십시요.');
    Get_PG;
  end;

  Edit1.Text := StringGrid1.Cells[0, StringGrid1.Row];
  Edit2.Text := StringGrid1.Cells[1, StringGrid1.Row];
  Edit3.Text := StringGrid1.Cells[2, StringGrid1.Row];
end;

procedure TSMRFPATG.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 13 then BitBtn2Click(Sender);
end;

procedure TSMRFPATG.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
end;

procedure TSMRFPATG.StringGrid1SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  Edit1.Text := StringGrid1.Cells[0, Row];
  Edit2.Text := StringGrid1.Cells[1, Row];
  Edit3.Text := StringGrid1.Cells[2, Row];
end;

procedure TSMRFPATG.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFPATG := nil;
end;

procedure TSMRFPATG.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

end.

