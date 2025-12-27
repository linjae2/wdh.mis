unit GB1111T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBCtrls, Db, DBClient, ADODB;

type
  TGB1111S = class(TForm)
    DBImage1: TDBImage;
    DS1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1PHOTO: TBlobField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    procedure DBImage1DblClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1111S: TGB1111S;

implementation

uses GBDMT; //, GB1110T;

{$R *.DFM}

procedure TGB1111S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1111S := nil;
  Action := caFree;
end;

procedure TGB1111S.DBImage1DblClick(Sender: TObject);
begin
  // ÆûÀ» ´Ý´Â´Ù.
    GB1111S.Close;
end;

end.
