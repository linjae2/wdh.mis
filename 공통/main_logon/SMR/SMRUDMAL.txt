unit SMRUDMAL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ComCtrls;

type
  TSMRFDMAL = class(TForm)
    DateTimePicker1: TDateTimePicker;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    LoginTime: String;
  public
  end;

var
  SMRFDMAL: TSMRFDMAL;

implementation

uses poswms_c, DateUtils, DLLUnit;

{$R *.DFM}

procedure TSMRFDMAL.BitBtn1Click(Sender: TObject);
const
  DELETE_FORMAT = '%s을 포함한 그 이전의 모든 개인 메일이 삭제됩니다.'#13#13'삭제를 계속하시겠습니까?';
var
  rows: Integer;
begin
  if MessageBox(Handle, PChar(Format(DELETE_FORMAT, [
                                   FormatDateTime('yyyy"년" MM"월" dd"일"', DateTimePicker1.Date)])),
                        PChar('개인 메일 삭제'), MB_YESNO+MB_ICONQUESTION+MB_DEFBUTTON2) = ID_NO then Exit;

  { TODO -o개인 메일 삭제 -c전산 코드 관리 : 메일 삭제 기능 막혀 있음 }   
  //메일을 삭제한다--일단 막아놓음
  rows := wms_dta_mail_del01(FormatDateTime('yyyy/MM/dd', DateTimePicker1.Date));
  //rows := wms_dta_avail_del( FormatDateTime('yyyy/mm/dd',DateTimePicker1.Date) );
  if rows < 0 then begin
    MessageDlg('메일삭제오류: wms_dta_mail_del01', mtError, [mbOK], 0);
    exit;
  end;

  MessageBox(Handle, PChar(IntToStr(rows)+' 건의 메일이 삭제되었습니다.'),
                       PChar('메일 삭제'), MB_OK+MB_ICONINFORMATION);
end;

procedure TSMRFDMAL.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
  
  Action := caFree;
  SMRFDMAL := nil;
end;

procedure TSMRFDMAL.FormCreate(Sender: TObject);
begin
  DateTimePicker1.Date := IncMonth(Date(), -1);
end;

procedure TSMRFDMAL.BitBtn2Click(Sender: TObject);
begin
  Close();
end;

procedure TSMRFDMAL.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

end.

