unit GE3502B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBTables;

type
  TGE3502R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    DetailBand1: TQRBand;
    TitleBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel34: TQRLabel;
    QRShape01: TQRShape;
    QRShape02: TQRShape;
    QRShape03: TQRShape;
    QRShape04: TQRShape;
    QRShape05: TQRShape;
    QRShape06: TQRShape;
    QRShape07: TQRShape;
    QRShape08: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel19: TQRLabel;
    QRLabel20: TQRLabel;
    QRShape19: TQRShape;
    QRShape20: TQRShape;
    QRShape09: TQRShape;
    QRShape12: TQRShape;
    QRShape18: TQRShape;
    QRShape13: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape21: TQRShape;
    QRShape22: TQRShape;
    QRShape23: TQRShape;
    QRShape24: TQRShape;
    QRShape25: TQRShape;
    QRShape26: TQRShape;
    QRShape27: TQRShape;
    QRLabel9: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel18: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRShape10: TQRShape;
    QRLabel10: TQRLabel;
    QRShape11: TQRShape;
    QRLabel11: TQRLabel;
    QRDBT1: TQRDBText;
    QRDBT2: TQRDBText;
    QRSysData3: TQRSysData;
    QRDBT8: TQRDBText;
    QRDBT9: TQRDBText;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE3502R0: TGE3502R0;

implementation

uses GE3502T0;

{$R *.DFM}

procedure TGE3502R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
    