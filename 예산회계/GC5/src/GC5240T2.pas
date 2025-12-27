unit GC5240T2;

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
   QuickRpt,
   ExtCtrls,
   Qrctrls,
   Db,
   ADODB;

type
   TGC5240S2 = class(TForm)
      CDSet1: TADOQuery;
      CDSet1BUD_DTE: TStringField;
      CDSet1BUD_SEQ: TIntegerField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1BUD_REQ_NO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1ESTI_MONY: TFloatField;
      CDSet1AGRE_STEP: TStringField;
      CDSet1AGRE_STEPNM: TStringField;
      CDSet1USED_MONY: TFloatField;
      CDSet1CANCEL_DTE: TStringField;
      CDSet1CANCEL_STEP: TStringField;
      CDSet1VENDOR: TStringField;
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      PageHeaderBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRSysData3: TQRSysData;
      QRShape1: TQRShape;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRBand1: TQRBand;
      QRLabel3: TQRLabel;
      QRSysData1: TQRSysData;
      CDSet1AGRENO: TStringField;
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5240S2: TGC5240S2;

implementation

uses GC7DMT,
   GCCommon;

{$R *.DFM}

procedure TGC5240S2.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if Length(CDSet1.FieldByName('BUD_REQ_NO').AsString) = 12 then
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '########-#-###;0;'
   else
      if Length(CDSet1.FieldByName('BUD_REQ_NO').AsString) = 15 then
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '#-#####-####-###;0;'
   else
      CDSet1.FieldByName('BUD_REQ_NO').EditMask := '';
end;

procedure TGC5240S2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   HideWait;
end;

end.
