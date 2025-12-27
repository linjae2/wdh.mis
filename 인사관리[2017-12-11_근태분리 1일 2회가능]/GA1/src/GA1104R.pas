unit GA1104R;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, Grids, DB, ADODB;

type
  TGA1104B = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText5: TQRDBText;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRLabel2: TQRLabel;
    QRShape5: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel8: TQRLabel;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    GA1104B_CDSet1: TADOQuery;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRDBText1: TQRDBText;
    QRShape10: TQRShape;
    GA1104B_CDSet1ID: TStringField;
    GA1104B_CDSet1SSN: TStringField;
    GA1104B_CDSet1BRTH: TStringField;
    GA1104B_CDSet1FAMLY_NM: TStringField;
    GA1104B_CDSet1SCHOLAR_CD: TStringField;
    GA1104B_CDSet1JOB_CD: TStringField;
    GA1104B_CDSet1FAMLY_CD: TStringField;
    GA1104B_CDSet1FSPRT_YN: TStringField;
    GA1104B_CDSet1MONY_DSC_YN: TStringField;
    GA1104B_CDSet1CRIPPLE_YN: TStringField;
    GA1104B_CDSet1OLD_SPRT_YN: TStringField;
    GA1104B_CDSet1INS_CRDNO: TStringField;
    GA1104B_CDSet1ORGN_CD: TStringField;
    GA1104B_CDSet1EDIT_DTE: TStringField;
    GA1104B_CDSet1EDIT_ID: TStringField;
    GA1104B_CDSet1JOB: TStringField;
    GA1104B_CDSet1Lu_FAMLY_CD: TStringField;
    GA1104B_CDSet1Lu_SCHOLAR_CD: TStringField;
    GA1104B_CDSet1Lu_JOB_CD: TStringField;
    QRShape11: TQRShape;
    QRShape12: TQRShape;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape7: TQRShape;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1104B: TGA1104B;

implementation

{$R *.dfm}

uses GA1100T, GADMCOT;

procedure TGA1104B.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Self.QuickRep1.DataSet.Bof then Self.QuickRep1.NewPage;
end;

end.
