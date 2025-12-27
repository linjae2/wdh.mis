unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus;


type
  TGA0000S = class(TForm)
    MainMenu3: TMainMenu;
    MenuItem85: TMenuItem;
    MenuItem89: TMenuItem;
    MenuItem90: TMenuItem;
    MenuItem94: TMenuItem;
    Window1: TMenuItem;
    N_Tile: TMenuItem;
    N_CasCade: TMenuItem;
    N_Arrange: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N5: TMenuItem;
    N4: TMenuItem;
    procedure MenuItem89Click(Sender: TObject);
    procedure MenuItem90Click(Sender: TObject);
    procedure MenuItem94Click(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N_CasCadeClick(Sender: TObject);
    procedure N_ArrangeClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses  GA4250T,
      GA4260T,
      GA4400T,
      GA4270T
      ;

{$R *.DFM}

procedure TGA0000S.MenuItem89Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem90Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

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


  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem94Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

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


  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N_TileClick(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N_ArrangeClick(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N2Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N5Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA4270S = nil then
    begin
       GA4270S := TGA4270S.create(Application); //화면을 활성화
       GA4270S.show
    end
    else
    begin
       GA4270S.WindowState := wsNormal;
       GA4270S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N3Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.
