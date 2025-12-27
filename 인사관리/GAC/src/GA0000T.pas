unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Grids, DBGridEH, Db, DBClient, DBCtrls,
  StdCtrls, Mask, Buttons, DBGrids, ComCtrls, Inifiles;

type
  TGA0000S = class(TForm)
    MainMenu1: TMainMenu;
    MenuItem66: TMenuItem;
    Window1: TMenuItem;
    N_Tile: TMenuItem;
    N_CasCade: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    GA6001S1: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N9: TMenuItem;
    N121: TMenuItem;
    N10: TMenuItem;
    N15: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N8: TMenuItem;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure MenuItem66Click(Sender: TObject);
    procedure GA6001S1Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N_CasCadeClick(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N121Click(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses GALOGNT, GA6000T, GA6001T, GA6010T, GA6100T, GA6910T, GA6920T, GA6110T,
  GA6050T, GA6060T, GA0900T, mUtils,GA6150T, GA6160T;

{$R *.DFM}

procedure TGA0000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA0000S.MenuItem66Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6000S = nil then
    begin
       GA6000S := TGA6000S.create(Application); //화면을 활성화
       GA6000S.show
    end
    else
    begin
       GA6000S.WindowState := wsNormal;
       GA6000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N121Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6050S = nil then
    begin
       GA6050S := TGA6050S.create(Application); //화면을 활성화
       GA6050S.show
    end
    else
    begin
       GA6050S.WindowState := wsNormal;
       GA6050S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.GA6001S1Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6001S = nil then
    begin
       GA6001S := TGA6001S.create(Application); //화면을 활성화
       GA6001S.show
    end
    else
    begin
       GA6001S.WindowState := wsNormal;
       GA6001S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N3Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6010S = nil then
    begin
       GA6010S := TGA6010S.create(Application); //화면을 활성화
       GA6010S.show
    end
    else
    begin
       GA6010S.WindowState := wsNormal;
       GA6010S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N6Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA0900S = nil then
    begin
       GA0900S := TGA0900S.create(Application); //화면을 활성화
       GA0900S.show
    end
    else
    begin
       GA0900S.WindowState := wsNormal;
       GA0900S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N7Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6920S = nil then
    begin
       GA6920S := TGA6920S.create(Application); //화면을 활성화
       GA6920S.show
    end
    else
    begin
       GA6920S.WindowState := wsNormal;
       GA6920S.Show;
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

procedure TGA0000S.N11Click(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N13Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N18Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6060S = nil then
    begin
       GA6060S := TGA6060S.create(Application); //화면을 활성화
       GA6060S.show
    end
    else
    begin
       GA6060S.WindowState := wsNormal;
       GA6060S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N20Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6100S = nil then
    begin
       GA6100S := TGA6100S.create(Application); //화면을 활성화
       GA6100S.show
    end
    else
    begin
       GA6100S.WindowState := wsNormal;
       GA6100S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N21Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6110S = nil then
    begin
       GA6110S := TGA6110S.create(Application); //화면을 활성화
       GA6110S.show
    end
    else
    begin
       GA6110S.WindowState := wsNormal;
       GA6110S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N10Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6001S = nil then
    begin
       GA6001S := TGA6001S.create(Application); //화면을 활성화
       GA6001S.show
    end
    else
    begin
       GA6001S.WindowState := wsNormal;
       GA6001S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N4Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6150S = nil then
    begin
       GA6150S := TGA6150S.create(Application); //화면을 활성화
       GA6150S.show
    end
    else
    begin
       GA6150S.WindowState := wsNormal;
       GA6150S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N9Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA6160S = nil then
    begin
       GA6160S := TGA6160S.create(Application); //화면을 활성화
       GA6160S.show
    end
    else
    begin
       GA6160S.WindowState := wsNormal;
       GA6160S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N14Click(Sender: TObject);
begin
   //Application.Terminate;
   Close;
end;

end.
