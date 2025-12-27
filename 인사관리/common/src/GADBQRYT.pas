unit GADBQRYT;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBAccess, ADODB;

type
  TGADBQRYS = class(TForm)
    ADOQry: TADOQuery;
    ADOConn: TADOConnection;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GADBQRYS: TGADBQRYS;

implementation

{$R *.dfm}

end.
