unit GA8871B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls;

type
  TGA8871R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRShape24: TQRShape;
    QRLabel1: TQRLabel;
    QRSysData1: TQRSysData;
    QRSysData2: TQRSysData;
    QRShape20: TQRShape;
    QRLabelDate: TQRLabel;
    QRLabel20: TQRLabel;
    QRLabel21: TQRLabel;
    QRLabel22: TQRLabel;
    QRLabel24: TQRLabel;
    QRLabel25: TQRLabel;
    QRLabel26: TQRLabel;
    QRLabel28: TQRLabel;
    QRLabel29: TQRLabel;
    QRLabel30: TQRLabel;
    QRLabel32: TQRLabel;
    QRLabel33: TQRLabel;
    QRLabelNM: TQRLabel;
    QRLabelDept: TQRLabel;
    QRLabelRSN: TQRLabel;
    QRLabelDate1: TQRLabel;
    QRLabelDate2: TQRLabel;
    QRLabelID: TQRLabel;
    QRLabelTel: TQRLabel;
    QRLabelDateCount: TQRLabel;
    QRLabelDTE_CNT: TQRLabel;
    QRLabelCLS: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabelJobType: TQRLabel;
    QRLabel34: TQRLabel;
    QRLabelPosrk: TQRLabel;
    QRLabelNM2: TQRLabel;
    QRLabel: TQRLabel;
    QRLabelRem: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel16: TQRLabel;
    QRShp_1: TQRShape;
    QRShp_7: TQRShape;
    QRlbl_2: TQRLabel;
    QRlbl_3: TQRLabel;
    QRlbl_4: TQRLabel;
    QRlbl_5: TQRLabel;
    QRShape2: TQRShape;
    QRShape3: TQRShape;
    QRShape5: TQRShape;
    QRShape6: TQRShape;
    QRShape7: TQRShape;
    QRShape8: TQRShape;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape15: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRLabel2: TQRLabel;
    QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRShape1: TQRShape;
    QRShape4: TQRShape;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA8871R: TGA8871R;

implementation

{$R *.DFM}

procedure TGA8871R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA8871R := nil;
   Action := caFree;
end;

end.
