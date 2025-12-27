unit GC1140B2;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Qrctrls,
   Db,
   DBClient,
   Provider,
   QuickRpt,
   ExtCtrls;

type
   TGC1140R2 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      DetailBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRShape8: TQRShape;
      QRLabel2: TQRLabel;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape16: TQRShape;
      QRShape18: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel12: TQRLabel;
      qrlbl_FisDte: TQRLabel;
      QRGroup1: TQRGroup;
      CDSet1: TClientDataSet;
      qrsp_line2: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape34: TQRShape;
      qrdbed_accunm2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      CDSet1itemtype_nm: TStringField;
      CDSet1accutype: TStringField;
      CDSet1accutype_nm: TStringField;
      CDSet1acct_cd: TStringField;
      CDSet1amount01: TFloatField;
      CDSet1amount02: TFloatField;
      CDSet1amount03: TFloatField;
      CDSet1amount: TFloatField;
      qrdbed_accunm1: TQRDBText;
      qrsp_Line1: TQRShape;
      QRShape1: TQRShape;
      QRShape7: TQRShape;
      QRShape9: TQRShape;
      qrdbed_itemnm: TQRDBText;
      qrsp_Line0: TQRShape;
      QRSysData2: TQRSysData;
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
      fsOldItemNm: string;
   public
      { Public declarations }
   end;

var
   GC1140R2: TGC1140R2;

implementation

uses GCCMNDMT;

{$R *.DFM}

procedure TGC1140R2.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := (CDSet1.FieldByName('itemtype_nm').AsString <> '');
end;

procedure TGC1140R2.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrdbed_itemnm.Enabled := False;
   qrdbed_accunm1.Enabled := False;
   qrdbed_accunm2.Enabled := False;
   qrdbed_accunm2.Font.Style := [];
   qrdbed_accunm2.Font.Size := 9;
   qrsp_Line0.Enabled := False;
   qrsp_Line1.Enabled := False;
   qrsp_Line2.Enabled := False;

   if CDSet1.FieldByname('itemtype_nm').AsString <> '' then
   begin
      if fsOldItemNm <> CDSet1.FieldByname('itemtype_nm').AsString then
      begin
         qrdbed_itemNm.Enabled := True;
         qrsp_line0.Enabled := True;
         fsOldItemNm := CDSet1.FieldByname('itemtype_nm').AsString;
      end;

      if CDSet1.FieldByname('accutype').AsString = '' then
      begin
         qrdbed_accunm2.Font.Style := [fsBold];
         qrdbed_accunm2.Font.Size := 8;
      end;

      qrdbed_accunm2.Enabled := True;
      qrsp_Line2.Enabled := True;
   end
   else
   begin
      qrdbed_accunm1.Enabled := True;
      qrsp_Line1.Enabled := True;
   end;
end;

procedure TGC1140R2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRGroup1.Height := 0;
   fsOldItemNm := '';
end;

end.

