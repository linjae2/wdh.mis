unit GE5605B0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
     Db,  QuickRpt, Qrctrls, ExtCtrls,  
    ADODB;

type
  TGE5605R0 = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRSysData2: TQRSysData;
    QRSysData3: TQRSysData;
    DetailBand1: TQRBand;
    SummaryBand1: TQRBand;
    QRLabel20: TQRLabel;
    QRDBT3: TQRDBText;
    QRDBT4: TQRDBText;
    QRDBT5: TQRDBText;
    QRDBT6: TQRDBText;
    QRDBT7: TQRDBText;
    QRDBT10: TQRDBText;
    QRLb9: TQRLabel;
    QRLb10: TQRLabel;
    QRGroup1: TQRGroup;
    QRBand1: TQRBand;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel9: TQRLabel;
    QRShape1: TQRShape;
    QRLabel6: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel14: TQRLabel;
    QRDBText1: TQRDBText;
    CDSet_MtrQry: TADOQuery;
    procedure QRDBT4Print(sender: TObject; var Value: String);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE5605R0: TGE5605R0;

implementation

uses
   DBT0, GE5504T0, GE5605T0;

{$R *.DFM}

procedure TGE5605R0.QRDBT4Print(sender: TObject; var Value: String);
begin
  if Value = '01' then Value := '';
end;

procedure TGE5605R0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
 GE5605R0 := nil;
 Action := cafree;
end;

end.
