unit GB1600B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, DBClient;

type
  TGB1600R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel1: TQRLabel;
    QRLabel3: TQRLabel;
    DetailBand1: TQRBand;
    QRBand2: TQRBand;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel16: TQRLabel;
    QRLabel17: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape2: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRLabel5: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    SummaryBand1: TQRBand;
    QRShape4: TQRShape;
    QRLabel2: TQRLabel;
    QRDBText11: TQRDBText;
    qrlb_Wtm_Sum: TQRLabel;
    qrlb_Otm_Sum: TQRLabel;
    qrlb_Tm2_Sum: TQRLabel;
    qrlb_Py_Sum: TQRLabel;
    QRDBText10: TQRDBText;
    qrlb_Go_Sum: TQRLabel;
    procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1600R: TGB1600R;

implementation

uses GB1600T, GBDMT, mUtils;

{$R *.DFM}

procedure TGB1600R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
     GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB1600R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
end;

end.
