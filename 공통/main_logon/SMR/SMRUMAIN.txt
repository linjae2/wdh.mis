unit SMRUMAIN;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, StdCtrls, ExtCtrls, Buttons, ToolWin, ComCtrls, BDE;

//Dynamic DLL type선언
type
  //우편함게시판관리
  TShowPOS = procedure(AppHwnd: THandle; DBHandle: hDBIDb; userid, passwd: string); StdCall;
  //DLL ERROR CHECK
  EDLLLoadError = class(Exception);

type
  TSMRFMAIN = class(TForm)
    Splitter2: TSplitter;
    MainMenu1: TMainMenu;
    M0000: TMenuItem;
    FontDialog1: TFontDialog;
    PrintDialog1: TPrintDialog;
    EditSysdate: TEdit;
    EditWorkdate: TEdit;
    EditFlag: TEdit;
    M1000: TMenuItem;
    M2000: TMenuItem;
    M3000: TMenuItem;
    N1: TMenuItem;
    N3: TMenuItem;
    M5000: TMenuItem;
    ToolBar1: TToolBar;
    SpeedButton2: TSpeedButton;
    SpeedButton4: TSpeedButton;
    SpeedButton3: TSpeedButton;
    SpeedButton6: TSpeedButton;
    File1: TMenuItem;
    N2: TMenuItem;
    Help1: TMenuItem;
    About1: TMenuItem;
    SpeedButton1: TSpeedButton;
    Panel5: TPanel;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    DATA1: TMenuItem;
    N13: TMenuItem;
    MASTER1: TMenuItem;
    N14: TMenuItem;
    SpeedButton5: TSpeedButton;
    N15: TMenuItem;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    procedure btnEndClick(Sender: TObject);
    procedure menu_visible(i_visible: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure M1000Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure M0000Click(Sender: TObject);
    procedure M5000Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure MASTER1Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure About1Click(Sender: TObject);
  private
  public
    procedure GetPrevileges();
  end;

var
  SMRFMAIN: TSMRFMAIN;

implementation

{$R *.DFM}

uses SMRUCOMM, SMRUPASS, SMRUSUGA, SMRUUSER, SMRUSLPL, SMRUSLPS,
  FmxUtils, smr_dta_server_c, SMRUPWCK, SMRUEXEC, SMRUSSSS, SMRUPATG,
  SMRUEXPT, poswms_c, SMRUDMAL, ComFunc, DMUnit, smrulog, DLLUnit,
  smrulogdel, ShellAPI;

procedure TSMRFMAIN.btnEndClick(Sender: TObject);
begin
  Close();
end;

procedure TSMRFMAIN.menu_visible(i_visible: Boolean);
begin
  M0000.visible := i_visible;
  M1000.visible := i_visible;
  M2000.visible := i_visible;
  M3000.visible := i_visible;
  M5000.visible := i_visible;
end;

procedure TSMRFMAIN.FormCreate(Sender: TObject);
begin
  menu_visible(FALSE);
  Application.HelpFile := 'Pvcs.hlp';
  ToolBar1.Visible := False;
end;

procedure TSMRFMAIN.M1000Click(Sender: TObject);
begin
  if (SMRFSUGA = nil) then
    Application.CreateForm(TSMRFSUGA, SMRFSUGA);
  SMRFSUGA.Show();
end;

procedure TSMRFMAIN.N1Click(Sender: TObject);
begin
  if (SMRFSLPL = nil) then
    Application.CreateForm(TSMRFSLPL, SMRFSLPL);
  SMRFSLPL.Show();
end;

procedure TSMRFMAIN.N3Click(Sender: TObject);
begin
  if (SMRFSLPS = nil) then
    Application.CreateForm(TSMRFSLPS, SMRFSLPS);
  SMRFSLPS.Show();
end;

procedure TSMRFMAIN.M0000Click(Sender: TObject);
begin
  Close();
end;

procedure TSMRFMAIN.M5000Click(Sender: TObject);
var
  LibHandle: THandle;
  ShowPOS: TShowPOS;
begin

  LibHandle := LoadLibrary('..\dll\POSDLL.DLL');
  try
    if LibHandle = HINSTANCE_ERROR then
      raise EDLLLoadError.Create('Unable to Load DLL');
    @ShowPOS := GetProcAddress(LibHandle, 'ShowPOS');

    if not (@ShowPOS = nil) then
      ShowPOS(Self.Handle, DM.Database1.Handle, g_userid, g_password)
    else
      ShowMessage(IntToStr(GetLastError));
  finally
  end;

end;

procedure TSMRFMAIN.N9Click(Sender: TObject);
begin
  if (SMRFUSER = nil) then
    Application.CreateForm(TSMRFUSER, SMRFUSER);
  SMRFUSER.Show();
end;

procedure TSMRFMAIN.N8Click(Sender: TObject);
begin
  if (SMRFEXEC = nil) then
    Application.CreateForm(TSMRFEXEC, SMRFEXEC);
  SMRFEXEC.Show();
end;

procedure TSMRFMAIN.N10Click(Sender: TObject);
begin
  if SMRFPWCK = nil then
    Application.CreateForm(TSMRFPWCK, SMRFPWCK);
  SMRFPWCK.Show();
end;

procedure TSMRFMAIN.N12Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  if (SMRFSSSS = nil) then
    Application.CreateForm(TSMRFSSSS, SMRFSSSS);
  Screen.Cursor := crDefault;
  SMRFSSSS.ShowModal;
end;

procedure TSMRFMAIN.MASTER1Click(Sender: TObject);
begin
  if (SMRFPATG = nil) then
    Application.CreateForm(TSMRFPATG, SMRFPATG);
  SMRFPATG.Show();
end;

procedure TSMRFMAIN.N14Click(Sender: TObject);
begin
  if (SMRFEXPT = nil) then
    Application.CreateForm(TSMRFEXPT, SMRFEXPT);
  SMRFEXPT.Show();
end;

procedure TSMRFMAIN.N11Click(Sender: TObject);
var
  rows: Integer;
begin
  if MessageBox(Handle, PChar('게시 유효기간이 지난 공지사항을 삭제합니다.'#13#13'계속하시겠습니까?'),
             PChar('공지사항 삭제'), MB_YESNO+MB_ICONQUESTION+MB_DEFBUTTON2) = ID_NO then Exit;

  //게시유효기간이 지난 자료를 삭제한다.
  rows := pos_pannt_delete();
  if rows < 0 then begin
    MessageDlg('삭제오류:pos_pannt_delete', mtError, [mbOK], 0);
    exit;
  end;

  if res = 0 then
    MessageBox(Handle, PChar('조건에 해당하는 공지사항이 없습니다.'), PChar('삭제 완료'),
                         MB_OK+MB_ICONINFORMATION)
  else
    MessageBox(Handle, PChar(IntToStr(rows)+' 건의 공지사항이 삭제되었습니다.'),
                       PChar('삭제 완료'), MB_OK+MB_ICONINFORMATION);
end;

procedure TSMRFMAIN.N15Click(Sender: TObject);
begin
  if (SMRFDMAL = nil) then
    Application.CreateForm(TSMRFDMAL, SMRFDMAL);
  SMRFDMAL.Show();
end;

procedure TSMRFMAIN.GetPrevileges;
var
  v_userid: string;
  rows: Integer;
  userid, workdept, hname, password: Variant;
  hosptype, groupw, groupb: Variant;
  pwupdtt, v_sysdate, v_workdate, update_need: Variant;
  DECODE_SIGN_sysdate_add_months_pw: Variant;
begin
  //비밀번호Check
  v_userid := g_userid;
  rows := smr_dta_sel_main01(v_userid, userid, workdept, hname,
    password, hosptype, groupw, groupb,
    pwupdtt, v_sysdate, v_workdate, update_need);
  if IsRpcError('smr_dta_selmain01', rows) then Exit;

  if rows <> 1 then exit;

  EditSYSDATE.Text := v_sysdate[0]; // 작업일자
  EditWorkdate.Text := v_workdate[0]; // 작업일시

  Caption := Caption + '   [사용자: ' + hname[0] + ']';

  //초기화면 마무리
  ToolBar1.Visible := True;
  menu_visible(TRUE);
end;

procedure TSMRFMAIN.SpeedButton1Click(Sender: TObject);
begin
  Close();
end;

procedure TSMRFMAIN.N4Click(Sender: TObject);
begin
  if SMRFLOG = nil then
    Application.CreateForm(TSMRFLOG, SMRFLOG);
  SMRFLOG.Show();
end;

procedure TSMRFMAIN.N6Click(Sender: TObject);
begin
  with TSMRFMLOGDEL.Create(Self) do
    try
      ShowModal();
    finally
      Free;
    end;
end;

procedure TSMRFMAIN.About1Click(Sender: TObject);
begin
  ShellAbout(Self.Handle, '서울대학교 치과병원#전산코드관리 시스템',
               'Copyright (C) 2005  삼성SDS㈜', Application.Icon.Handle);
end;

end.

