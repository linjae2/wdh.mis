unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, Grids, DBGrids, DB, ADODB;

type
  TForm1 = class(TForm)
    ADOConn: TADOConnection;
    ADOQuery1: TADOQuery;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    Button1: TButton;
    ADOQuery2: TADOQuery;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

uses mUtils;

procedure TForm1.Button1Click(Sender: TObject);
var
  nWeek : String;
begin
  ADOConn.Connected := True;
  if ADOQuery1.Active = false then ADOQuery1.Active := True;
  ADOQuery1.First;
  while not ADOQuery1.Eof do
  begin
    nWeek := intToStr(dateDayOfWeek(StrToDate2(ADOQuery1.FieldByName('rejbdt').AsString)));
    with ADOQuery2 do
    begin
      Sql.Clear;
      Sql.ADd(' update request set ');
      Sql.Add('week = '+ '''' + Trim(nWeek) + ''' ');
      Sql.Add(' where  reclass  = ' + '''' + Trim(ADOQuery1.FieldByName('reclass').AsString) + ''' ');
      Sql.Add(' and    rejbdt   = ' + '''' + Trim(ADOQuery1.FieldByName('rejbdt').AsString) + ''' ');
      Sql.Add(' and    resttm   = ' + '''' + Trim(ADOQuery1.FieldByName('resttm').AsString) + ''' ');

      ExecSql;
    end;
    ADOQuery1.next;
  end;
end;

procedure TForm1.FormShow(Sender: TObject);
begin
  ADOConn.Connected := True;
  if ADOQuery1.Active = false then ADOQuery1.Active := True;
end;

end.
