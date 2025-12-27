unit GA5676B;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, QRCtrls, QuickRpt, ExtCtrls, DB, ADODB;

type
  TGA5676R = class(TForm)
    QuickRep1: TQuickRep;
    QRBand1: TQRBand;
    qrlblTitle: TQRLabel;
    QRLabel1: TQRLabel;
    QRLabel2: TQRLabel;
    QRShape1: TQRShape;
    QRLabel3: TQRLabel;
    QRSysData1: TQRSysData;
    QRLabel6: TQRLabel;
    QRLabel7: TQRLabel;
    QRLabel8: TQRLabel;
    QRLabel9: TQRLabel;
    QRLabel10: TQRLabel;
    QRLabel11: TQRLabel;
    QRLabel12: TQRLabel;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRShape2: TQRShape;
    QRGroup1: TQRGroup;
    QRBand2: TQRBand;
    QRBand3: TQRBand;
    QRShape3: TQRShape;
    QRShape4: TQRShape;
    QRDBText1: TQRDBText;
    QRDBText3: TQRDBText;
    QRDBText4: TQRDBText;
    QRDBText5: TQRDBText;
    QRDBText6: TQRDBText;
    QRDBText7: TQRDBText;
    QRDBText8: TQRDBText;
    QRDBText9: TQRDBText;
    QRExpr1: TQRExpr;
    QRExpr2: TQRExpr;
    QRExpr3: TQRExpr;
    QRExpr4: TQRExpr;
    QRExpr5: TQRExpr;
    QRExpr6: TQRExpr;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    AdoQry: TADOQuery;
    QRExpr7: TQRExpr;
    qrlblWeek: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel5: TQRLabel;
    QRLabel17: TQRLabel;
    QRLabel18: TQRLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure QRDBText1Print(sender: TObject; var Value: String);
    procedure QRDBText5Print(sender: TObject; var Value: String);
    procedure QRDBText6Print(sender: TObject; var Value: String);
    procedure QRDBText7Print(sender: TObject; var Value: String);
    procedure QRDBText8Print(sender: TObject; var Value: String);
    procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRBand2BeforePrint(Sender: TQRCustomBand;
      var PrintBand: Boolean);
    procedure QRGroup1AfterPrint(Sender: TQRCustomBand;
      BandPrinted: Boolean);
  private
    { Private declarations }
    GroupLineNo: Integer;
  public
    { Public declarations }
  end;

var
  GA5676R: TGA5676R;

implementation

uses GADMCOT, mUtils, DateUtils;

{$R *.dfm}

procedure TGA5676R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA5676R := nil;
  Action := CaFree;
end;

procedure TGA5676R.QRDBText1Print(sender: TObject; var Value: String);
var
  sTmp, sTmp1: String;
begin
   Value := InsertBar(AdoQry.FieldByName('DTE').AsString);

   sTmp := Trim(AdoQry.FieldByName('DateType').AsString);

   if sTmp = 'HO' then
      sTmp1 := '(»ﬁ)'
   else if sTmp = 'SU' then
      sTmp1 := '(¿œ)'
   else if sTmp = 'ST' then
      sTmp1 := '(≈‰)'
   else
      sTmp1 := '';

   qrlblWeek.Caption := sTmp1;
end;

procedure TGA5676R.QRDBText5Print(sender: TObject; var Value: String);
begin
   if Trim(AdoQry.FieldByName('S_LATE_YN').AsString) = 'Y' then
      Value := '°€'
   else
      Value := '';
end;

procedure TGA5676R.QRDBText6Print(sender: TObject; var Value: String);
begin
   if Trim(AdoQry.FieldByName('N_LATE_YN').AsString) = 'Y' then
      Value := '°€'
   else
      Value := '';
end;

procedure TGA5676R.QRDBText7Print(sender: TObject; var Value: String);
begin
   if Trim(AdoQry.FieldByName('E_EARLY_YN').AsString) = 'Y' then
      Value := '°€'
   else
      Value := '';
end;

procedure TGA5676R.QRDBText8Print(sender: TObject; var Value: String);
begin
   if Trim(AdoQry.FieldByName('N_EARLY_YN').AsString) = 'Y' then
      Value := '°€'
   else
      Value := '';
end;

procedure TGA5676R.QRGroup1BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   QRLabel4.Caption := AdoQry.FieldByName('ID').AsString;
   QRLabel5.Caption := AdoQry.FieldByName('NM').AsString;
end;

procedure TGA5676R.QRBand2BeforePrint(Sender: TQRCustomBand;
  var PrintBand: Boolean);
begin
   Inc(GroupLineNo);

   if (GroupLineNo mod 2) = 1 then
      QRBand2.Color := clWhite
   else
      QRBand2.Color := $00D7D7D7;
end;

procedure TGA5676R.QRGroup1AfterPrint(Sender: TQRCustomBand;
  BandPrinted: Boolean);
begin
   GroupLineNo := 0;
end;

end.


