unit GA0003T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus;


type
  TGA0003S = class(TForm)
    MainMenu3: TMainMenu;
    MenuItem4: TMenuItem;
    N0400: TMenuItem;
    MenuItem85: TMenuItem;
    MenuItem86: TMenuItem;
    MenuItem87: TMenuItem;
    MenuItem88: TMenuItem;
    MenuItem89: TMenuItem;
    MenuItem90: TMenuItem;
    MenuItem91: TMenuItem;
    MenuItem92: TMenuItem;
    MenuItem93: TMenuItem;
    MenuItem94: TMenuItem;
    MenuItem95: TMenuItem;
    MenuItem96: TMenuItem;
    MenuItem97: TMenuItem;
    MenuItem98: TMenuItem;
    MenuItem99: TMenuItem;
    MenuItem100: TMenuItem;
    MenuItem101: TMenuItem;
    MenuItem102: TMenuItem;
    Window1: TMenuItem;
    N_Tile: TMenuItem;
    N_CasCade: TMenuItem;
    N_Arrange: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    procedure N0400Click(Sender: TObject);
    procedure MenuItem86Click(Sender: TObject);
    procedure MenuItem87Click(Sender: TObject);
    procedure MenuItem89Click(Sender: TObject);
    procedure MenuItem90Click(Sender: TObject);
    procedure MenuItem92Click(Sender: TObject);
    procedure MenuItem93Click(Sender: TObject);
    procedure MenuItem94Click(Sender: TObject);
    procedure MenuItem95Click(Sender: TObject);
    procedure MenuItem97Click(Sender: TObject);
    procedure MenuItem98Click(Sender: TObject);
    procedure MenuItem99Click(Sender: TObject);
    procedure MenuItem101Click(Sender: TObject);
    procedure MenuItem102Click(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N_CasCadeClick(Sender: TObject);
    procedure N_ArrangeClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0003S: TGA0003S;

implementation

uses GA0400T, GA4100T, GA4200T, GA4250T, GA4260T, GA4300T, GA4350T, GA4400T,
  GA4450T, GA4500T, GA4600T, GA4650T, GA4700T, GA4800T;

{$R *.DFM}

procedure TGA0003S.N0400Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA0400S = nil then
   begin
      GA0400S := TGA0400S.create(Application);
      GA0400S.show
   end
   else
   begin
      GA0400S.WindowState := wsNormal;
      GA0400S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝

end;

procedure TGA0003S.MenuItem86Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4100S = nil then
   begin
      GA4100S := TGA4100S.create(Application); //화면을 활성화
      GA4100S.show
   end
   else
   begin
      GA4100S.WindowState := wsNormal;
      GA4100S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem87Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4200S = nil then
   begin
      GA4200S := TGA4200S.create(Application); //화면을 활성화
      GA4200S.show
   end
   else
   begin
      GA4200S.WindowState := wsNormal;
      GA4200S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem89Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4250S = nil then
   begin
      GA4250S := TGA4250S.create(Application); //화면을 활성화
      GA4250S.show
   end
   else
   begin
      GA4250S.WindowState := wsNormal;
      GA4250S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem90Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4260S = nil then
   begin
      GA4260S := TGA4260S.create(Application); //화면을 활성화
      GA4260S.show
   end
   else
   begin
      GA4260S.WindowState := wsNormal;
      GA4260S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem92Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4300S = nil then
   begin
      GA4300S := TGA4300S.create(Application); //화면을 활성화
      GA4300S.show
   end
   else
   begin
      GA4300S.WindowState := wsNormal;
      GA4300S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem93Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4350S = nil then
   begin
      GA4350S := TGA4350S.create(Application); //화면을 활성화
      GA4350S.show
   end
   else
   begin
      GA4350S.WindowState := wsNormal;
      GA4350S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem94Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4400S = nil then
   begin
      GA4400S := TGA4400S.create(Application); //화면을 활성화
      GA4400S.show
   end
   else
   begin
      GA4400S.WindowState := wsNormal;
      GA4400S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem95Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4450S = nil then
   begin
      GA4450S := TGA4450S.create(Application); //화면을 활성화
      GA4450S.show
   end
   else
   begin
      GA4450S.WindowState := wsNormal;
      GA4450S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem97Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4500S = nil then
   begin
      GA4500S := TGA4500S.create(Application); //화면을 활성화
      GA4500S.show
   end
   else
   begin
      GA4500S.WindowState := wsNormal;
      GA4500S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem98Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4600S = nil then
   begin
      GA4600S := TGA4600S.create(Application); //화면을 활성화
      GA4600S.show
   end
   else
   begin
      GA4600S.WindowState := wsNormal;
      GA4600S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem99Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4650S = nil then
   begin
      GA4650S := TGA4650S.create(Application); //화면을 활성화
      GA4650S.show
   end
   else
   begin
      GA4650S.WindowState := wsNormal;
      GA4650S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem101Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4700S = nil then
   begin
      GA4700S := TGA4700S.create(Application); //화면을 활성화
      GA4700S.show
   end
   else
   begin
      GA4700S.WindowState := wsNormal;
      GA4700S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.MenuItem102Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA4800S = nil then
   begin
      GA4800S := TGA4800S.create(Application); //화면을 활성화
      GA4800S.show
   end
   else
   begin
      GA4800S.WindowState := wsNormal;
      GA4800S.Show;
   end;
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0003S.N_TileClick(Sender: TObject);
begin
  Tile;
end;

procedure TGA0003S.N_CasCadeClick(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0003S.N_ArrangeClick(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0003S.N2Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

end.
