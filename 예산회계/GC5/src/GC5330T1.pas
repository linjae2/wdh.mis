unit GC5330T1;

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
   ExtCtrls,
   QuickRpt,
   Qrctrls,
   Db,
   ADODB;

type
   TGC5330S1 = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      TBand1: TQRBand;
      QRSysData2: TQRSysData;
      QRLabel2: TQRLabel;
      qrlbl_term: TQRLabel;
      SBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRLabel20: TQRLabel;
      DBand1: TQRBand;
      QRShape12: TQRShape;
      QRShape17: TQRShape;
      QRShape16: TQRShape;
      QRShape15: TQRShape;
      QRShape14: TQRShape;
      QRShape11: TQRShape;
      QRDBText2: TQRDBText;
      qrdb_ModelNm: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRShape9: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText9: TQRDBText;
      CHBand1: TQRBand;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRShape4: TQRShape;
      QRLabel10: TQRLabel;
      QRShape8: TQRShape;
      QRLabel11: TQRLabel;
      PageFooterBand1: TQRBand;
      QRSysData1: TQRSysData;
      QRLabel6: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRDBText3: TQRDBText;
      QRLabel19: TQRLabel;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      QRDBText4: TQRDBText;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRLabel18: TQRLabel;
      ChildBand1: TQRChildBand;
      QRShape18: TQRShape;
      QRShape13: TQRShape;
      QRLabel22: TQRLabel;
      qrlbl_Bud: TQRLabel;
      CDSet1MGTNO: TStringField;
      CDSet1ACQ_DTE: TStringField;
      CDSet1ASSET_OPER_DEPT: TStringField;
      CDSet1ASSET_USE_DEPT: TStringField;
      CDSet1MODEL_NM: TStringField;
      CDSet1SZ: TStringField;
      CDSet1UNT: TStringField;
      CDSet1ACQ_PRC: TFloatField;
      CDSet1ASSET_ACQ_CD: TStringField;
      CDSet1ASSET_ACQ_NM: TStringField;
      CDSet1ASSET_FRCT_CD: TStringField;
      CDSet1ASSET_FRCT_NM: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1BUD_DTE: TStringField;
      CDSet1ASSET_OPER_NM: TStringField;
      CDSet1ASSET_USE_NM: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1LuCONT_CD: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1LuHOSPI: TStringField;
      CDSet1MAKER_NM: TStringField;
      CDSet1REASON: TStringField;
      CDSet1PURPOSE: TStringField;
      QRSysData3: TQRSysData;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure ChildBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5330S1: TGC5330S1;

implementation

uses GC7DMT;

{$R *.DFM}

procedure TGC5330S1.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FloatToStrF(QRExpr2.Value.dblResult, ffCurrency, 15, 0);
end;

procedure TGC5330S1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5330S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRGroup1.Height := 0;
   QRGroup2.Height := 0;
end;

procedure TGC5330S1.ChildBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   Li_Idx: Integer;
begin
   qrlbl_Bud.Caption := '';
   PrintBand := (CDSet1.FieldByName('PURPOSE').AsString <> '');

   if not (PrintBand) then
      Exit;

   if CDSet1.FieldByName('PURPOSE').AsString <> '' then
      qrlbl_Bud.Caption := CDSet1.FieldByName('PURPOSE').AsString + chr(13);

   qrlbl_Bud.Height := Round(GC5330S1.Canvas.TextWidth(qrlbl_Bud.Caption) / 60);
   ChildBand1.Height := qrlbl_Bud.Height + 10;

   for Li_Idx := 0 to GC5330S1.ComponentCount - 1 do
   begin
      if TQRShape(GC5330S1.Components[Li_Idx]).Parent = ChildBand1 then
         TQRShape(GC5330S1.Components[Li_Idx]).Height := ChildBand1.Height;
   end;
end;

end.
