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
    Database1: TDatabase;
    Query1: TQuery;
    procedure N2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TTMAINS.FormShow(Sender: TObject);
begin
  Database1.Connected := True;
end;

procedure TTMAINS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Database1.Connected := False;
end;

procedure TTMAINS.N3Click(Sender: TObject);
begin
  Close;
end;

end.
