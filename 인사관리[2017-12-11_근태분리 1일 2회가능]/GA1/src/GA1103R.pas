unit GA1103R;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, QuickRpt, QRCtrls, Grids, DB, ADODB;

type
  TGA1103B = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    QRShape2: TQRShape;
    QRShape1: TQRShape;
    QRLabel1: TQRLabel;
    DetailBand1: TQRBand;
    QRDBText1: TQRDBText;
    QRDBText5: TQRDBText;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRLabel2: TQRLabel;
    QRShape5: TQRShape;
    QRLabel3: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel10: TQRLabel;
    QRShape6: TQRShape;
    QRShape8: TQRShape;
    QRShape9: TQRShape;
    QRShape10: TQRShape;
    QRShape12: TQRShape;
    GA1103B_CDSet1: TADOQuery;
    QRDBText2: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText10: TQRDBText;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    GA1103B_CDSet1ID: TStringField;
    GA1103B_CDSet1SCHOLAR_CLS_CD: TStringField;
    GA1103B_CDSet1SCHOLAR_SDTE: TStringField;
    GA1103B_CDSet1SCHOLAR_EDTE: TStringField;
    GA1103B_CDSet1SCHOOL_NM_CD: TStringField;
    GA1103B_CDSet1SUBJECT_CD: TStringField;
    GA1103B_CDSet1MAJ2_CD: TStringField;
    GA1103B_CDSet1DAY_NHT_CD: TStringField;
    GA1103B_CDSet1LECTURE_DUE_DTE: TBCDField;
    GA1103B_CDSet1EDIT_DTE: TStringField;
    GA1103B_CDSet1EDIT_ID: TStringField;
    QRShape7: TQRShape;
    QRShape11: TQRShape;
    GA1103B_CDSet1Lu_SCHOLAR_CLS_CD: TStringField;
    GA1103B_CDSet1CODNAME: TStringField;
    GA1103B_CDSet1SUBJECT_NM: TStringField;
    GA1103B_CDSet1MAJ2_NM: TStringField;
    QRShape13: TQRShape;
    QRShape14: TQRShape;
    QRShape15: TQRShape;
    QRShape16: TQRShape;
    QRShape17: TQRShape;
    QRShape18: TQRShape;
    procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1103B: TGA1103B;

implementation

{$R *.dfm}

uses GA1100T, GADMCOT;

procedure TGA1103B.DetailBand1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
  if Self.QuickRep1.DataSet.Bof then Self.QuickRep1.NewPage;
end;

end.
