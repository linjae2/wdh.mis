unit SMRUPWCK;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Spin, ExtCtrls;

type
  TSMRFPWCK = class(TForm)
    Panel1: TPanel;
    SpinEditCHECKTERM: TSpinEdit;
    BitBtnUPDATE: TBitBtn;
    BitBtnCLOSE: TBitBtn;
    procedure BitBtnCLOSEClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtnUPDATEClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    LoginTime: String;
  public
  end;

var
  SMRFPWCK: TSMRFPWCK;

implementation
uses smr_dta_server_c, SMRUCOMM, ComFunc, DLLUnit;
{$R *.DFM}

procedure TSMRFPWCK.BitBtnCLOSEClick(Sender: TObject);
begin
  Close;
end;

procedure TSMRFPWCK.FormCreate(Sender: TObject);
var
  va_checkterm: Variant;
  rows: Integer;
begin
  rows := smr_dta_smrfpwck_s01(va_checkterm);
  if IsRpcError('smr_dta_smrfpwck_s01', rows) then Exit;

  if rows < 0 then
    Exit
  else if rows = 0 then
    SpinEditCHECKTERM.Value := 30 //default
  else
    SpinEditCHECKTERM.Value := StrToInt(va_checkterm[0]);
end;

procedure TSMRFPWCK.BitBtnUPDATEClick(Sender: TObject);
var
  rows: Integer;
begin
  rows := smr_dta_smrfpwck_u01(SpinEditCHECKTERM.Text);
  if IsRpcError('smr_dta_smrfpwck_u01', rows) then Exit;

  if rows <> 1 then begin
    ShowMessage('smr_dta_smrfpwck_u01:오류');
    exit;
  end;

  ShowMessage('수정 완료');
end;

procedure TSMRFPWCK.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFPWCK := nil;
end;

procedure TSMRFPWCK.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

end.

