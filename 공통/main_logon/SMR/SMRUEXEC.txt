unit SMRUEXEC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls, ExtCtrls, Grids;

type
  TSMRFEXEC = class(TForm)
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
    StringGrid2: TStringGrid;
    Panel2: TPanel;
    RadioGroup1: TRadioGroup;
    procedure BitBtnCloseClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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
    procedure StringGrid2SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
  private
    LoginTime: String;
    procedure Get_Ex;
    procedure Get_Single(i_exename: String);
    procedure StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
  public
  end;

var
  SMRFEXEC: TSMRFEXEC;

implementation

{$R *.DFM}

uses smr_dta_server_c, SMRUCOMM, SMRUUSER, ComFunc, DLLUnit;

procedure TSMRFEXEC.BitBtnCloseClick(Sender: TObject);
begin
  close;
end;

procedure TSMRFEXEC.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFEXEC := nil;
end;

//String값을 ComBoBox의 지정위치까지의 값과 비교후 하여 ComboBox를 선택한다.

procedure TSMRFEXEC.StrToCombo(temp_str: string; Sender: TComboBox; pos: integer);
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

procedure TSMRFEXEC.FormCreate(Sender: TObject);
begin
  with StringGrid1 do begin
    Cells[0, 0] := 'EXE';
    Cells[1, 0] := 'DESCRIPTION';
  end;
  with StringGrid2 do begin
    Cells[0, 0] := 'PGM ID';
    Cells[1, 0] := 'PGM DESCRIPTION';
  end;
  Get_Ex;

  //화면의 처음상태를 만들어 준다.
  Edit1.Text := StringGrid1.Cells[0, 1];
  Edit2.Text := StringGrid1.Cells[1, 1];
end;

procedure TSMRFEXEC.BitBtn2Click(Sender: TObject);
begin
  Get_Ex;
end;

procedure TSMRFEXEC.BitBtn3Click(Sender: TObject);
var
  rows: integer;
begin
  //RPC CALL
  rows := ex_execd(UpperCase(Edit1.Text));
  if rows = 1 then
    ShowMessage('정상적으로 삭제처리가 되었습니다.')
  else if rows = 0 then
    ShowMessage('존재하지 않는 코드 입니다.')
  else if rows = -2292 then
    ShowMessage('사용자가 사용중 입니다.')
  else
    ShowMessage('시스템에 문제가 있습니다.' + IntToStr(rows));

  case RadioGroup1.ItemIndex of
    0: Get_EX; //다시한번 조회한다.
    1: Get_Single(StringGrid1.Cells[0, StringGrid1.Row]);
  end;
end;

procedure TSMRFEXEC.Get_Ex;
var
  i, rows: integer;
var
  msg: array[0..100] of Char;
var
  va_rtbl, va_rtblnm: Variant;
begin
  with StringGrid1 do begin
    RowCount := 2;
    Cells[0, 1] := '';
    Cells[1, 1] := '';
  end;
  with StringGrid2 do begin
    RowCount := 2;
    Cells[0, 1] := '';
    Cells[1, 1] := '';
  end;

  //RPC CALL
  // 그룹만 조회
  rows := exec_all(va_rtbl, va_rtblnm);
  if IsRpcError('exec_all', rows) then Exit;

  //Data가 없으면 끝낸다.
  if rows = 0 then Exit;

  //가져온 값의 총갯수를 보낸다.
  StringGrid1.RowCount := rows + 1;

  //가져온 값을 화면에 보낸다.
  for i := 1 to rows do begin
    StringGrid1.Cells[0, i] := va_rtbl[i - 1];
    StringGrid1.Cells[1, i] := va_rtblnm[i - 1];
  end;
  Edit1.Text := StringGrid1.Cells[0, StringGrid1.Row];
  Edit2.Text := StringGrid1.Cells[1, StringGrid1.Row];
end;

procedure TSMRFEXEC.BitBtn1Click(Sender: TObject);
var
  rows, rows1: Integer;
  cnt: Variant;
  recdtype: string;
begin
  //현재 상태를 파악한다.
  if (Edit1.Text = '') or (Edit2.Text = '') then begin
    case RadioGroup1.ItemIndex of
      0: ShowMessage('File Name과 Description을 입력하십시요.');
      else ShowMessage('PGM ID와 PGM Description을 입력하십시요.');
    end;
    exit;
  end;

  case RadioGroup1.ItemIndex of
    0: recdtype := 'G';
    else recdtype := 'S';
  end;

  //RPC CALL
  rows := ex_exec_cnt(Edit1.Text, recdtype, cnt);

  if cnt[0] = '0' then begin
    rows1 := ex_execi(Edit1.Text, Edit2.Text, recdtype);
    ShowMessage('정상적으로 입력되었습니다.');
  end
  else if cnt[0] = '1' then begin
    rows1 := ex_execu(Edit1.Text, Edit2.Text);
    Showmessage('정상적으로 수정되었습니다.');
  end
  else begin
    ShowMessage('전산과로 연락하십시요.');
    exit;
  end;

  case RadioGroup1.ItemIndex of
    0: Get_EX;
    else Get_Single(StringGrid1.Cells[0, StringGrid1.Row]);
  end;
end;

procedure TSMRFEXEC.Edit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = 13 then BitBtn2Click(Sender);
end;

procedure TSMRFEXEC.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
 {
  //TITLE 변경
  ALLDrawCell(Sender, Col, Row, Rect, State);
 }
end;

procedure TSMRFEXEC.StringGrid1SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
  Edit1.Text := StringGrid1.Cells[0, Row];
  Edit2.Text := StringGrid1.Cells[1, Row];
  PanelSUGA.Caption := 'File Name';
  PanelENG.Caption := 'Description';
  RadioGroup1.ItemIndex := 0;

  Get_Single(StringGrid1.Cells[0, Row]);
end;

procedure TSMRFEXEC.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

procedure TSMRFEXEC.Get_Single(i_exename: string);
var
  res: Integer;
  i: Integer;
  v_rtbl, v_rtblnm: Variant;
begin
  with StringGrid2 do begin
    RowCount := 2;
    Cells[0, 1] := '';
    Cells[1, 1] := '';
  end;

  res := exec_single(i_exename, v_rtbl, v_rtblnm);
  if IsRpcError('exec_single', res) then Exit;
  if res = 0 then Exit;

  with StringGrid2 do begin
    RowCount := res + 1;
    for i := 0 to res -1 do begin
      Cells[0, i+1] := v_rtbl[i];
      Cells[1, i+1] := v_rtblnm[i];
    end;
  end;
end;

procedure TSMRFEXEC.StringGrid2SelectCell(Sender: TObject; ACol,
  ARow: Integer; var CanSelect: Boolean);
begin
  Edit1.Text := StringGrid2.Cells[0, ARow];
  Edit2.Text := StringGrid2.Cells[1, ARow];

  PanelSUGA.Caption := 'PGM ID';
  PanelENG.Caption := 'PGM Description';
  RadioGroup1.ItemIndex := 1;
end;

end.

