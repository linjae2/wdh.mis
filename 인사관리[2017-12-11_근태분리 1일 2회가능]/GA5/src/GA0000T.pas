unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Grids, DBGridEH, Db, DBClient, DBCtrls,
  StdCtrls, Mask, Buttons, DBGrids, ComCtrls;

type
  TGA0000S = class(TForm)
    MainMenu5: TMainMenu;
    MenuItem565: TMenuItem;
    MenuItem566: TMenuItem;
    MenuItem568: TMenuItem;
    MenuItem571: TMenuItem;
    MenuItem685: TMenuItem;
    MenuItem687: TMenuItem;
    MenuItem688: TMenuItem;
    N4: TMenuItem;
    Windows1: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    procedure MenuItem688Click(Sender: TObject);
    procedure MenuItem566Click(Sender: TObject);
    procedure MenuItem571Click(Sender: TObject);
    procedure MenuItem687Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GA9720T,  // 간호사인사정보관리
    GA1000T,  // 인사상세정보조회
    GA1300T,
    GA9730T,  // 직원조회
    GA9700T,   // 기숙사관리
    GA9740T,   // 초과근무일괄입력
    GADMCOT,
    GALOGNT,
    mUtils
    ;

{$R *.DFM}


procedure TGA0000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA0000S.FormShow(Sender: TObject);
begin
{
  GALOGNS := TGALOGNS.Create(Self);

  if GALOGNS.ShowModal <> mrOk then
  begin
    GALOGNS.Free;
    Close;
    Exit;
  end;

  GALOGNS.Free;
}
end;

procedure TGA0000S.MenuItem688Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 간호사인사정보관리
   if GA9720S = nil then
   begin
     GA9720S := TGA9720S.create(Application); //화면을 활성화
     GA9720S.show
   end
   else
   begin
     GA9720S.WindowState := wsNormal;
     GA9720S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.MenuItem566Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 인사상세정보조회
   if GA1000S = nil then
   begin
     GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화
     GA1000S.show;
   end
   else
   begin
     GA1000S.WindowState := wsNormal;
     GA1000S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.MenuItem571Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 직원조회
   if GA9730S = nil then
   begin
     GA9730S := TGA9730S.Create(Application); //직원조회화면을 활성화
     GA9730S.Show;
   end
   else
   begin
     GA9730S.WindowState := wsNormal;
     GA9730S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.MenuItem687Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
{
   // 기숙사관리
   if GA9700S = nil then
   begin
     GA9700S := TGA9700S.create(Application); //화면을 활성화
     GA9700S.show
   end
   else
   begin
     GA9700S.WindowState := wsNormal;
     GA9700S.Show;
   end;
}
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N4Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 초과근무일괄입력
   if GA9740S = nil then
   begin
     GA9740S := TGA9740S.create(Application); //화면을 활성화
     GA9740S.show
   end
   else
   begin
     GA9740S.WindowState := wsNormal;
     GA9740S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N1Click(Sender: TObject);
begin
  Tile;  // 바둑판배열
end;

procedure TGA0000S.N2Click(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N3Click(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N6Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N7Click(Sender: TObject);
begin
   Application.Terminate;
end;

{
procedure TGA0000S.N9Click(Sender: TObject);
begin
    FunctionKey(vk_F1, GA0000S);
end;

procedure TGA0000S.N10Click(Sender: TObject);
begin
    FunctionKey(vk_F10, GA0000S);
end;

procedure TGA0000S.MenuItem568Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA1300S = nil then
   begin
     GA1300S := TGA1300S.Create(Application); //직원조회화면을 활성화
     GA1300S.Show;
   end
   else
   begin
     GA1300S.WindowState := wsNormal;
     GA1300S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;
}

end.
