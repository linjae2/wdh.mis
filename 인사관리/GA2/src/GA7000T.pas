unit GA7000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ExtCtrls, Buttons, Db, DBClient, Provider, EntProv, Grids,
  DBGrids;

type
  TGA7000S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_print: TBitBtn;
    procedure CDSet7120RCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA7000S: TGA7000S;

implementation

uses GADMCOT, mUtils;

{$R *.DFM}

procedure TGA7000S.CDSet7120RCalcFields(DataSet: TDataSet);
begin
   //그리드에 번호를 매긴다
   DataSet.FieldByName('Ca_NO').AsInteger := DataSet.RecNo;
end;

end.
