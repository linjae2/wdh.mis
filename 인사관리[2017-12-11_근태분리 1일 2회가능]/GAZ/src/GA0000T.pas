unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Grids, DBGridEH, Db, DBClient, Provider, EntProv, DBCtrls,
  StdCtrls, Mask, Buttons, DBGrids, ComCtrls, IniFiles;

type
  TGA0000S = class(TForm)
    MainMenu0: TMainMenu;
    MenuItem393: TMenuItem;
    MenuItem397: TMenuItem;
    Windows1: TMenuItem;
    N2: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N1: TMenuItem;
    N3: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    procedure N_CasCadeClick(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure MenuItem397Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GADMCOT,
    GALOGNT,
    mUtils,
    GA9450T,
    GA9460T,
    GA9452T,
    GA9470T
    ;

{$R *.DFM}

procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N_TileClick(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N13Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA0000S.FormShow(Sender: TObject);
begin
//   GA0000S.Menu := MainMenu1;  // 인사관리
//   GA0000S.Menu := MainMenu2;  // 교육연구부
//   GA0000S.Menu := MainMenu3;  // 교육관리
//   GA0000S.Menu := MainMenu4;  // 부서용
//   GA0000S.Menu := MainMenu5;  // 간호부
//   GA0000S.Menu := MainMenu6;  // 개인용
//   GA0000S.Menu := MainMenu7;  // 민방위
//   GA0000S.Menu := MainMenu8;  // 예비군
//   GA0000S.Menu := MainMenu9;  // 차량
//   GA0000S.Menu := MainMenu0;  // 전체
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

procedure TGA0000S.N8Click(Sender: TObject);
begin
  Close;
end;

procedure TGA0000S.MenuItem397Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA9450S = nil then
   begin
    GA9450S := TGA9450S.create(Application); //화면을 활성화
    GA9450S.show
   end
   else
   begin
     GA9450S.WindowState := wsNormal;
     GA9450S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N1Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA9460S = nil then
   begin
    GA9460S := TGA9460S.create(Application); //화면을 활성화
    GA9460S.show
   end
   else
   begin
     GA9460S.WindowState := wsNormal;
     GA9460S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N3Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA9452S = nil then
   begin
    GA9452S := TGA9452S.create(Application); //화면을 활성화
    GA9452S.show
   end
   else
   begin
     GA9452S.WindowState := wsNormal;
     GA9452S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝

end;

procedure TGA0000S.N2Click(Sender: TObject);
begin
   Tile;
end;

procedure TGA0000S.N4Click(Sender: TObject);
begin
   Cascade;
end;

procedure TGA0000S.N5Click(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N7Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N9Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA9470S = nil then
   begin
    GA9470S := TGA9470S.create(Application); //화면을 활성화
    GA9470S.show
   end
   else
   begin
     GA9470S.WindowState := wsNormal;
     GA9470S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

end.
