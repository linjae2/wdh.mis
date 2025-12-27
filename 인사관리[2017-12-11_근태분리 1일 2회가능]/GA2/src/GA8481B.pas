unit GA8481B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  QuickRpt, Qrctrls, ExtCtrls, Db, jpeg;

type
  TGA8481R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabelNO: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabelFrom: TQRLabel;
    QRLabelTo: TQRLabel;
    QRLabelKind: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabelT: TQRLabel;
    QRLabelYYYY: TQRLabel;
    QRLabelMM: TQRLabel;
    QRLabelDD: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabelDeal: TQRLabel;
    QRLabelSSN: TQRLabel;
    QRLabelUse: TQRLabel;
    QRImage2: TQRImage;
    QRLabel1: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabelJobtype: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabelDept: TQRLabel;
    QRLabelPosrk: TQRLabel;
    QRLabelCNT: TQRLabel;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8481R: TGA8481R;

implementation

uses GA1901T, mUtils;

{$R *.DFM}

end.
