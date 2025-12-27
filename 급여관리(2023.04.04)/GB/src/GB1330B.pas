unit GB1330B;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Qrctrls, QuickRpt, ExtCtrls, Db, ADODB;

type
  TGB1330R = class(TForm)
    QuickRep1: TQuickRep;
    PageHeaderBand1: TQRBand;
    QRLabel14: TQRLabel;
    DetailBand1: TQRBand;
    qrdbtx_Id: TQRDBText;
    qrdbtx_Nm: TQRDBText;
    qrdbtx_Ssn: TQRDBText;
    qrdbtx_Jobtype_Cd: TQRDBText;
    qrdbtx_New_Pystep: TQRDBText;
    QRDBText1: TQRDBText;
    DS1: TDataSource;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRShape2: TQRShape;
    QRLabel1: TQRLabel;
    qrlb_Y_M: TQRLabel;
    QRLabel13: TQRLabel;
    qrlb_Sequence: TQRLabel;
    QRLabel2: TQRLabel;
    QRLabel21: TQRLabel;
    qrlb_Date: TQRLabel;
    qrlb_Page: TQRLabel;
    QRSysData_Page: TQRSysData;
    qrlb_Sysdate: TQRLabel;
    QRShape1: TQRShape;
    QRShape3: TQRShape;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    SummaryBand1: TQRBand;
    QRShape4: TQRShape;
    PageFooterBand1: TQRBand;
    QRLabel18: TQRLabel;
    QRShape5: TQRShape;
    QRLabel15: TQRLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_JobNm: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1A_POSRK_CD: TStringField;
    CDSet1B_POSRK_CD: TStringField;
    CDSet1A_NEW_PYSTEP: TStringField;
    CDSet1B_NEW_PYSTEP: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1330R: TGB1330R;

implementation

uses GBDMT, mUtils;

{$R *.DFM}

procedure TGB1330R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

end.
