unit GA8891B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB, QRExport;

type
  TGA8891R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    ColumnHeaderBand2: TQRBand;
    QRLabel2: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRDBText10: TQRDBText;
    QRDBText11: TQRDBText;
    QRShape1: TQRShape;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape24: TQRShape;
    QRLabel15: TQRLabel;
    QRLabelDate: TQRLabel;
    QRLabel16: TQRLabel;
    QRSysData3: TQRSysData;
    QRShp_6: TQRShape;
    QRLbl_6: TQRLabel;
    QRShp_5: TQRShape;
    QRShp_4: TQRShape;
    QRShp_3: TQRShape;
    QRShp_2: TQRShape;
    QRShp_1: TQRShape;
    QRShp_7: TQRShape;
    QRlbl_1: TQRLabel;
    QRlbl_2: TQRLabel;
    QRlbl_3: TQRLabel;
    QRlbl_4: TQRLabel;
    QRlbl_5: TQRLabel;
    QRLabel18: TQRLabel;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRSysData1: TQRSysData;
    QRBand2: TQRBand;
    QRShape31: TQRShape;
    QRShape32: TQRShape;
    QRShape33: TQRShape;
    QRShape34: TQRShape;
    QRShape35: TQRShape;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRLabel11: TQRLabel;
    QRShape21: TQRShape;
    QRLabel17: TQRLabel;
    QRExpr5: TQRExpr;
    QRShape22: TQRShape;
    QRDBText12: TQRDBText;
    QRLabel19: TQRLabel;
    QRShape37: TQRShape;
    QRExpr6: TQRExpr;
    QRShape23: TQRShape;
    QRShape38: TQRShape;
    QRShape30: TQRShape;
    QRShape28: TQRShape;
    QRShape25: TQRShape;
    QRGroup1: TQRGroup;
    CDSet1: TADOQuery;
    QRBand1: TQRBand;
    QRShape29: TQRShape;
    QRShape36: TQRShape;
    QRShape39: TQRShape;
    QRShape40: TQRShape;
    QRShape41: TQRShape;
    QRExpr7: TQRExpr;
    QRExpr8: TQRExpr;
    QRExpr9: TQRExpr;
    QRExpr10: TQRExpr;
    QRExpr11: TQRExpr;
    QRExpr12: TQRExpr;
    QRShape42: TQRShape;
    QRShape43: TQRShape;
    QRShape44: TQRShape;
    QRLabel20: TQRLabel;
    QRExcelFilter1: TQRExcelFilter;
    QRTextFilter1: TQRTextFilter;
    QRCSVFilter1: TQRCSVFilter;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
      var PrintReport: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8891R: TGA8891R;

implementation

uses GADMCOT,GA5600T;

{$R *.DFM}

procedure TGA8891R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8891R := nil;
   Action := caFree;
end;

procedure TGA8891R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
  var PrintReport: Boolean);
var
   i : Integer;
begin
  if QuickRep1.PageNumber = 1 then begin
    for i := 0 to (ComponentCount - 1) do
    begin
      if (Components[i] is TQRLabel)and (TQRLabel(Components[i]).Tag = 2) then
         TQRLabel(Components[i]).Enabled := True;
      if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 2) then
         TQRShape(Components[i]).Enabled := True;
    end;
  end
  else if QuickRep1.PageNumber > 1 then begin
    for i := 0 to (ComponentCount - 1) do
    begin
      if (Components[i] is TQRLabel)and (TQRLabel(Components[i]).Tag = 2) then
         TQRLabel(Components[i]).Enabled := False;
      if (Components[i] is TQRShape) and (TQRShape(Components[i]).Tag = 2) then
         TQRShape(Components[i]).Enabled := False;
    end;
  end;
end;

end.
