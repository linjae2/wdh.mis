unit GG1150T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, DBClient, Provider,
  EntProv;

type
  TGG1150S0 = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    DBGrid1: TDBGrid;
    EP_PART: TEnteraProvider;
    CDSET_PART: TClientDataSet;
    DS_PART: TDataSource;
    CDSET_PARTcalmony: TFloatField;
    CDSET_PARTPARTS_NM: TStringField;
    CDSET_PARTUSE_QTY: TIntegerField;
    CDSET_PARTUNT: TStringField;
    CDSET_PARTPRC: TFloatField;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSET_PARTCalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1150S0: TGG1150S0;

implementation

uses GG1130T;

{$R *.DFM}

procedure TGG1150S0.bbt_ExitClick(Sender: TObject);
begin
  GG1150S0.Close;
end;

procedure TGG1150S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1150S0 := nil;
  Action := caFree;
end;

procedure TGG1150S0.CDSET_PARTCalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
    FieldByName('calmony').AsFloat := FieldByName('USE_QTY').value * FieldByName('PRC').value;
  end;
end;

procedure TGG1150S0.FormShow(Sender: TObject);
begin
  with CDSet_PART  do
  begin
    Active := False;
    with EP_PART.SelectRPC.Params do
    begin
      ParamByName('I_EQUIP_MGTNO').value := GG1130S0.CDSET_REP.FieldByName('EQUIP_MGTNO').value;
      ParamByName('I_REQ_NO').value      := GG1130S0.CDSET_REP.FieldByName('REQ_NO').value;
    end;
    Active := True;
  end;
end;

end.
