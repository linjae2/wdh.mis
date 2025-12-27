////////////////////////////////////////////////////////////////////////////////
//  Title : 업무화면 설명서
//  Func  : 각각의 화면별 설명을 조회하는 기능 
////////////////////////////////////////////////////////////////////////////////
unit ccchelp2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Menus;

type
  TCCHELPS2 = class(TForm)
    Panel2: TPanel;
    stb_msg: TStatusBar;
    ried_help: TRichEdit;
    ed_formid: TEdit;
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    ed_formname: TEdit;
    N5: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ed_formidEnter(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  CCHELPS2: TCCHELPS2;

implementation

uses sld000_c;

{$R *.DFM}

procedure TCCHELPS2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
	Action := CaFree;
end;

procedure TCCHELPS2.FormShow(Sender: TObject);
var
	formid, formname, sysid, descrpt : variant;
	rc		: longint;
begin
	if ed_formid.text = '' then
   	exit;
   screen.cursor := crHourGlass;
	rc := cc_form_help_select(ed_formid.text,
   						formid, formname, sysid, descrpt);
   screen.cursor := crDefault;
   if rc > 0 then
   	begin
      	ed_formname.text := formname[0];
			ried_help.text   := descrpt [0];
   	end;
end;

procedure TCCHELPS2.ed_formidEnter(Sender: TObject);
begin
	ried_help.SetFocus;
end;

procedure TCCHELPS2.N3Click(Sender: TObject);
var
	rc	: longint;
   g_UserId: string;
begin
	if messagebox(0, '변경하신 자료를 저장하시겠습니까?', '<확인>',
   			mb_iconquestion + mb_taskmodal + mb_yesno) = 6 then
	begin
		screen.cursor := crHourGlass;
      // 각 시스템에 맞춰서 Login ID를 써주고 위에 선언한
      // g_UserId를 지운다.
		rc := cc_form_help_update(Trim(ried_help.text),
                                g_UserID,
                                Trim(ed_formid.text));
      screen.cursor := crDefault;
      // 수정된 내용이 없으면 Insert를 한다.
      if rc = 0 then
      begin
         rc := cc_form_help_insert( Trim(ed_FormId.Text),
                                    '**',
                                    Copy(Trim(ed_FormId.Text),1,2),
                                    Trim(ried_Help.Text),
                                    g_UserId);
      end;
   end;
end;

procedure TCCHELPS2.N5Click(Sender: TObject);
begin
	Close;
end;

procedure TCCHELPS2.N2Click(Sender: TObject);
var
	FP : TextFile;
begin
	AssignFile(FP, '..\spool\ccchelp2.lis');
   rewrite(FP);
	writeln(FP, ried_help.text);
	CloseFile(FP);
end;

procedure TCCHELPS2.FormDestroy(Sender: TObject);
begin
   CCHELPS2 := nil;
end;

end.
