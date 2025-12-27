unit DataModuleUnit;

interface

uses
  SysUtils, Classes, DB, DBTables;

type
  TDM = class(TDataModule)
    Database1: TDatabase;
    Query1: TQuery;
    procedure DataModuleCreate(Sender: TObject);
  private
  public
  end;

var
  DM: TDM;

implementation

{$R *.dfm}

procedure TDM.DataModuleCreate(Sender: TObject);
begin
  Query1.Params.Clear();
  Query1.DatabaseName := Database1.DatabaseName;
end;

end.
