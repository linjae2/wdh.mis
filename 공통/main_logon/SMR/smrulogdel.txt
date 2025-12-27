unit smrulogdel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ComCtrls;

const
  WM_FORMLOADED = WM_USER + 7725;
  
type
  TSMRFMLOGDEL = class(TForm)
    DateTimePicker1: TDateTimePicker;
    Panel1: TPanel;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    ButtonDELETE: TButton;
    ButtonCANCEL: TButton;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    procedure ButtonCANCELClick(Sender: TObject);
    procedure ButtonDELETEClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: string;
    procedure WMFormLoaded(var msg: TMessage); message WM_FORMLOADED;
    procedure GetMinLstLogDt();
  public
  end;

var
  SMRFMLOGDEL: TSMRFMLOGDEL;

implementation

uses smr_dta_server_c, ComFunc, DateUtils, DLLUnit;

{$R *.dfm}

procedure TSMRFMLOGDEL.ButtonCANCELClick(Sender: TObject);
begin
  Close();
end;

procedure TSMRFMLOGDEL.ButtonDELETEClick(Sender: TObject);
const
  DELETE_FORMAT = '%d 개의 로그가 삭제되었습니다.';
begin
  if DateTimePicker1.Date > IncWeek(Date(), -1) then
  begin
    MessageBox(Handle, PChar('오늘 날짜보다 최소 일주일 전 로그부터 삭제할 수 있습니다.'#13#13+
                             '삭제 기준일을 조정한 후 다시 시도하십시요.'),
                       PChar('삭제 기준일 지정'), MB_OK+MB_ICONEXCLAMATION);
    Exit;
  end;

  Screen.Cursor := crHourGlass;
  try
    res := smr_dta_colghist_del01(FormatDateTime('yyyy/MM/dd', DateTimePicker1.Date));
    if IsError('smr_dta_colghist_del01') then Exit;

    MessageBox(Handle, PChar(Format(DELETE_FORMAT, [res])), PChar('로그 삭제'),
         MB_OK+MB_ICONINFORMATION);
  finally
    Screen.Cursor := crDefault;
  end;

  GetMinLstLogDt();
end;

procedure TSMRFMLOGDEL.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
    
  DateTimePicker1.Date := IncWeek(Date(), -1);
  
  PostMessage(Handle, WM_FORMLOADED, 0, 0);
end;

procedure TSMRFMLOGDEL.GetMinLstLogDt;
var
  v_min_lstlogdt: Variant;
begin
  res := smr_dta_colghist_qry02(v_min_lstlogdt);
  if IsError('smr_dta_colghist_qry02') then Exit;

  if res = 0 then
  begin
    Label7.Caption := '';
    Exit;
  end;

  Label7.Caption := v_min_lstlogdt[0];
end;

procedure TSMRFMLOGDEL.WMFormLoaded(var msg: TMessage);
begin
  Application.ProcessMessages();

  GetMinLstLogDt();
end;

procedure TSMRFMLOGDEL.FormCreate(Sender: TObject);
begin
  Label7.Caption := '';
end;

procedure TSMRFMLOGDEL.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
end;

end.
