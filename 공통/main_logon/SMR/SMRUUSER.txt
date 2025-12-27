unit SMRUUSER;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids;

type
  TSMRFUSER = class(TForm)
    Edit1: TEdit;
    BitBtnClose: TBitBtn;
    BitBtn1: TBitBtn;
    BitBtn3: TBitBtn;
    PanelSUGA: TPanel;
    PanelENG: TPanel;
    BitBtn2: TBitBtn;
    StringGrid1: TStringGrid;
    ComboBoxEXEC: TComboBox;
    procedure BitBtnCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure StringGrid1Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure Edit1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
  private
    LoginTime: String;
    procedure Get_Ex;
    procedure StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
  public
  end;

var
  SMRFUSER: TSMRFUSER;

implementation

{$R *.DFM}

uses smr_dta_server_c, SMRUCOMM, ComFunc, DLLUnit;

procedure TSMRFUSER.BitBtnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TSMRFUSER.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFUSER := nil;
end;

//String값을 ComBoBox의 지정위치까지의 값과 비교후 하여 ComboBox를 선택한다.

procedure TSMRFUSER.StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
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

procedure TSMRFUSER.FormCreate(Sender: TObject);
var
  va_exec, va_execname: Variant;
var
  i, rows: integer;
var
  msg: array[0..100] of char;
begin
  //선택한 사람이 없는 상태가 되게 한다.
  Edit1.Text := '';
  with StringGrid1 do begin
    Cells[0, 0] := 'EXE';
    Cells[1, 0] := 'DESCRIPTION';
  end;

  //RPC CALL
  rows := exec_all(va_exec, va_execname);

  if IsRpcError('exec_all', rows) then Exit;

  //가져온 값을 ComBoBoxEXEC에 보낸다.
  ComboBoxEXEC.Items.Clear;
  ComboBoxEXEC.Items.Add('');
  for i := 1 to rows do
    ComboBoxEXEC.Items.Add(va_exec[i - 1] + ' ' + va_execname[i - 1]);
end;

procedure TSMRFUSER.BitBtn2Click(Sender: TObject);
begin
  Get_Ex;
end;

procedure TSMRFUSER.StringGrid1Click(Sender: TObject);
begin
  ComboBOXEXEC.Text := StringGrid1.Cells[0, StringGrid1.Row] + ' ' +
    StringGrid1.Cells[1, StringGrid1.Row];
end;

procedure TSMRFUSER.BitBtn3Click(Sender: TObject);
var
  rows: integer;
begin
  //조건이 되는 값을 가져온다.
  Edit1.Text := uppercase(Edit1.Text);

  //RPC CALL
  rows := ex_delete(Edit1.Text, StringGrid1.Cells[0, StringGrid1.Row]);
  if rows > 0 then
    ShowMessage('정상적으로 처리되었습니다.')
  else if rows = 0 then
    ShowMessage('존재하지 않는 코드입니다.')
  else
    ShowMessage('시스템에 문제가 있습니다.');

  //다시한번 조회한다.
  Get_EX;
end;

procedure TSMRFUSER.Get_Ex;
var
  i, rows: integer;
var
  msg: array[0..100] of Char;
var
  va_userid, va_rtblnm, va_groupb: Variant;
begin
  //RPC CALL
  Edit1.Text := uppercase(Edit1.Text);
  rows := ex_select(Edit1.Text, va_userid, va_rtblnm, va_groupb);

  if IsRpcError('ex_select', rows) then Exit;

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
    StringGrid1.Cells[0, i] := va_rtblnm[i - 1];
    StringGrid1.Cells[1, i] := va_groupb[i - 1];
  end;
end;

procedure TSMRFUSER.BitBtn1Click(Sender: TObject);
var
  rows: integer;
var
  va_count: Variant;
var
  str_exec, str_execname: string;
begin
  //현재 상태를 파악한다.
  if (Edit1.Text = '') or (ComboBoxEXEC.Text = '') then begin
    ShowMessage('사용자번호와 실행화일을 입력하십시요!!!.');
    exit;
  end;

  //RPC CALL
  str_exec := copy(ComboBoxEXEC.Text, 1, 3);
  rows := ex_cnt(Edit1.Text, str_exec, va_count);

  if rows = 0 then exit; //insert할 필요없네

  rows := ex_insert(Edit1.Text, str_exec);
  if rows = 1 then begin
    ShowMessage('정상적으로 처리되었습니다.');
    Get_EX;
    exit;
  end;
  if rows = -2291 then begin
    ShowMessage('사용자번호나 실행화일을 확인하십시요.');
    Get_EX;
    exit;
  end;
  ShowMessage('전산과로 연락하십시요.');
  Get_EX;
end;

procedure TSMRFUSER.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 13 then BitBtn2Click(Sender);
end;

procedure TSMRFUSER.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
end;

procedure TSMRFUSER.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

end.

