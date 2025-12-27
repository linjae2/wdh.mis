unit SMRUSLIP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, StdCtrls, Buttons, ExtCtrls;

type
  TSMRFSLIP = class(TForm)
    StringGrid1: TStringGrid;
    BitBtn2: TBitBtn;
    BitBtnClose: TBitBtn;
    StringGrid2: TStringGrid;
    Panel1: TPanel;
    Panel2: TPanel;
    procedure FormShow(Sender: TObject);
    procedure BitBtnCloseClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormDestroy(Sender: TObject);
    procedure StringGrid1SelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure BitBtn2Click(Sender: TObject);
    procedure StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
    procedure Get_SS(row:integer);
  public
  end;

var
  SMRFSLIP: TSMRFSLIP;

implementation

uses smr_dta_server_c, SMRUSUGA, SMRUCOMM, ComFunc, DLLUnit;

{$R *.DFM}

procedure TSMRFSLIP.FormShow(Sender: TObject);
var va_slipcode: Variant;
var va_slipname: Variant;
var i,rows:integer;
var msg :array [0..100] of Char;
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
    
    //RPC CALL
    rows := sl_select(va_slipcode,va_slipname);

    if IsRpcError('sl_select', rows) then Exit;

    //Data가 없으면 끝낸다.
    if rows = 0 then
    begin
        StringGrid1.RowCount   := 2;
        StringGrid1.Cells[0,1] := '';
        StringGrid1.Cells[1,1] := '';
     end;
     
    //가져온 값의 총갯수를 보낸다.
    StringGrid1.RowCount := rows+1;

    //가져온 값을 화면에 보낸다.
    for i := 1 to rows do begin
        StringGrid1.Cells[0,i] := va_slipcode[i-1];
        StringGrid1.Cells[1,i] := va_slipname[i-1];
    end; 

    //소분류SLIP을 조회한다.
    Get_SS(StringGrid1.Row);
end;


procedure TSMRFSLIP.BitBtnCloseClick(Sender: TObject);
begin
    close;
end;

procedure TSMRFSLIP.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    release;
end;

procedure TSMRFSLIP.FormDestroy(Sender: TObject);
begin
    SMRFSLIP := nil;
end;

procedure TSMRFSLIP.StringGrid1SelectCell(Sender: TObject; Col,
  Row: Integer; var CanSelect: Boolean);
begin
    //소분류SLIP을 조회한다.
    Get_SS(ROW);
end;


procedure TSMRFSLIP.Get_SS(ROW:integer);
var va_slipcode: Variant;
var va_slipname: Variant;
var i,rows:integer;
var msg :array [0..100] of Char;
begin
    //RPC CALL
    rows := ss_select(StringGrid1.Cells[0,ROW],
            va_slipcode,va_slipname);

    if IsRpcError('ss_select', rows) then Exit;

    //Data가 없으면 끝낸다.
    if rows = 0 then
    begin
        StringGrid2.RowCount   := 2;
        StringGrid2.Cells[0,1] := '';
        StringGrid2.Cells[1,1] := '';
     end;
     
    //가져온 값의 총갯수를 보낸다.
    StringGrid2.RowCount := rows+1;

    //가져온 값을 화면에 보낸다.
    for i := 1 to rows do begin
        StringGrid2.Cells[0,i] := va_slipcode[i-1];
        StringGrid2.Cells[1,i] := va_slipname[i-1];
    end; 
end;


procedure TSMRFSLIP.BitBtn2Click(Sender: TObject);
begin
    SMRFSUGA.Edit3.Text := StringGrid2.Cells[0,StringGrid2.Row];
end;

procedure TSMRFSLIP.StringGrid1DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
     //TITLE 변경
     ALLDrawCell(Sender,Col, Row, Rect, State);
end;

procedure TSMRFSLIP.StringGrid2DrawCell(Sender: TObject; Col, Row: Integer;
  Rect: TRect; State: TGridDrawState);
begin
     //TITLE 변경
     ALLDrawCell(Sender,Col, Row, Rect, State);
end;


procedure TSMRFSLIP.FormCreate(Sender: TObject);
begin
      with StringGrid1 do
      begin
           Cells[0,0] := 'SLIP코드';
           Cells[1,0] := 'SLIP명';
      end;

      with StringGrid2 do
      begin
           Cells[0,0] := 'SLIP코드';
           Cells[1,0] := 'SLIP명';
      end;
end;

procedure TSMRFSLIP.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
end;

end.
