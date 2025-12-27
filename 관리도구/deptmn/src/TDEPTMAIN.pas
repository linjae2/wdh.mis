unit TDEPTMAIN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, DB, DBTables;

type
  TTMAINS = class(TForm)
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    procedure N2Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  TMAINS: TTMAINS;

implementation

uses TDEPT1100P;

{$R *.dfm}

procedure TTMAINS.N2Click(Sender: TObject);
begin
   try
      if TDEPT1100S = nil then
      begin
         TDEPT1100S := TTDEPT1100S.Create(Application);
         TDEPT1100S.Show;
      end
      else
      begin
         TDEPT1100S.WindowState := wsMaximized;
         TDEPT1100S.Show;
      end;
   finally
   end;
end;

procedure TTMAINS.N3Click(Sender: TObject);
begin
  Close;
end;

end.
