unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Grids, DBGridEH, Db, DBClient, Provider, DBCtrls,
  StdCtrls, Mask, Buttons, DBGrids, ComCtrls, Inifiles;

type
  TGA0000S = class(TForm)
    MainMenu1: TMainMenu;
    MenuItem26: TMenuItem;
    MenuItem27: TMenuItem;
    MenuItem28: TMenuItem;
    MenuItem29: TMenuItem;
    MenuItem30: TMenuItem;
    MenuItem31: TMenuItem;
    MenuItem32: TMenuItem;
    MenuItem33: TMenuItem;
    MenuItem34: TMenuItem;
    MenuItem35: TMenuItem;
    MenuItem36: TMenuItem;
    MenuItem37: TMenuItem;
    Window1: TMenuItem;
    N_Tile: TMenuItem;
    N_CasCade: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N31: TMenuItem;
    N6: TMenuItem;
    procedure N_CasCadeClick(Sender: TObject);
    procedure N33Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N112Click(Sender: TObject);
    procedure MenuItem28Click(Sender: TObject);
    procedure MenuItem29Click(Sender: TObject);
    procedure MenuItem30Click(Sender: TObject);
    procedure MenuItem33Click(Sender: TObject);
    procedure MenuItem37Click(Sender: TObject);
    procedure MenuItem35Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    mUtils,
    GA2000T,
    GA2100T,
    GA2400T,
    GA2700T,
    GA2200T,
    GA2300T,
    GA2500T,
    GA2710T,
    GA3060T,
    GA2600T,
    GALOGNT,
    GA0900T,
    GA0160T
    ;

{$R *.DFM}


procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N33Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2000S = nil then
    begin
       GA2000S := TGA2000S.create(Application); //채용인원등록화면을 활성화
       GA2000S.show
    end
    else
    begin
       GA2000S.WindowState := wsNormal;
       GA2000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N15Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2100S = nil then
    begin
       GA2100S := TGA2100S.create(Application); //채용면접실기위원관리화면을 활성화
       GA2100S.show
    end
    else
    begin
       GA2100S.WindowState := wsNormal;
       GA2100S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N_TileClick(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N11Click(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N12Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2400S = nil then
    begin
       GA2400S := TGA2400S.create(Application); //채용관리화면을 활성화
       GA2400S.show
    end
    else
    begin
       GA2400S.WindowState := wsNormal;
       GA2400S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N13Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N112Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2700S = nil then
    begin
       GA2700S := TGA2700S.create(Application); //화면을 활성화
       GA2700S.show
    end
    else
    begin
       GA2700S.WindowState := wsNormal;
       GA2700S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem28Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    // 채용응시자관리
    if GA2200S = nil then
    begin
       GA2200S := TGA2200S.create(Application); //화면을 활성화
       GA2200S.show
    end
    else
    begin
       GA2200S.WindowState := wsNormal;
       GA2200S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem29Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2600S = nil then
    begin
       GA2600S := TGA2600S.create(Application); //화면을 활성화
       GA2600S.show
    end
    else
    begin
       GA2600S.WindowState := wsNormal;
       GA2600S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem30Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2300S = nil then
    begin
       GA2300S := TGA2300S.create(Application); //화면을 활성화
       GA2300S.show
    end
    else
    begin
       GA2300S.WindowState := wsNormal;
       GA2300S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem33Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2500S = nil then
    begin
       GA2500S := TGA2500S.create(Application); //화면을 활성화
       GA2500S.show
    end
    else
    begin
       GA2500S.WindowState := wsNormal;
       GA2500S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem37Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA2710S = nil then
    begin
       GA2710S := TGA2710S.create(Application); //화면을 활성화
       GA2710S.show
    end
    else
    begin
       GA2710S.WindowState := wsNormal;
       GA2710S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem35Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    if GA3060S = nil then
    begin
       GA3060S := TGA3060S.create(Application); //화면을 활성화
       GA3060S.show
    end
    else
    begin
       GA3060S.WindowState := wsNormal;
       GA3060S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.FormShow(Sender: TObject);
begin
{   GALOGNS := TGALOGNS.Create(Self);
   if GALOGNS.ShowModal <> mrOk then
   begin
      GALOGNS.Free;
      Close;
      Exit;
   end;
   GALOGNS.Free;  }
end;

procedure TGA0000S.N3Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    // 인사공통코드관리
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

procedure TGA0000S.N4Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

   // 학교코드관리
    if GA0160S = nil then
    begin
       GA0160S := TGA0160S.create(Application); //화면을 활성화
       GA0160S.show
    end
    else
    begin
       GA0160S.WindowState := wsNormal;
       GA0160S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N14Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.
