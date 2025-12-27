unit GC3200B3;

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
   QuickRpt,
   Db,
   DBClient,
   StdCtrls,
   ExtCtrls,
   Mask,
   MaskUtils,
   ADODB;

type
   TGC3200R3 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      qrlbl_hospi: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_pre: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRLabel1: TQRLabel;
      QRGroup1: TQRGroup;
      QRBand1: TQRBand;
      QRGroup2: TQRGroup;
      QRBand2: TQRBand;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRExpr3: TQRExpr;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRDBText4: TQRDBText;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRBand3: TQRBand;
      QRExpr5: TQRExpr;
      QRLabel8: TQRLabel;
      QRExpr4: TQRExpr;
      QRLabel7: TQRLabel;
      QRLabel5: TQRLabel;
      QRDBText6: TQRDBText;
      QRDBText5: TQRDBText;
      QRLabel9: TQRLabel;
      PageFooterBand1: TQRBand;
      QRDBText7: TQRDBText;
      Label1: TLabel;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1FUNDS_CD: TStringField;
      CDSet1FUNDS_NM: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1FUNDS_MONY: TBCDField;
      CDSet1SLPNO: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      QRLabel4: TQRLabel;
      procedure QRDBText1Print(sender: TObject; var Value: string);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRDBText5Print(sender: TObject; var Value: string);
   private
      { Private declarations }
      fOutAmt1, fInAmt1, fOutAmt2, fInAmt2: Double;
   public
      { Public declarations }
   end;

var
   GC3200R3: TGC3200R3;

implementation

uses GCCMNDMT,
   GCCommon;

{$R *.DFM}

procedure TGC3200R3.QRDBText1Print(sender: TObject; var Value: string);
begin
   Value := FormatMaskText('####-##-##;0;', Value);
end;

procedure TGC3200R3.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := False;
end;

procedure TGC3200R3.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 자금코드가 2로시작되면 지출소계증가 아니면 수입소계증가 *)
   if Copy(CDSet1.FieldByName('FUNDS_CD').AsString, 1, 1) = '2' then
   begin
      fOutAmt1 := fOutAmt1 + CDSet1.FieldByName('FUNDS_MONY').AsFloat;
      fOutAmt2 := fOutAmt2 + CDSet1.FieldByName('FUNDS_MONY').AsFloat;
   end
   else
   begin
      fInAmt1 := fInAmt1 + CDSet1.FieldByName('FUNDS_MONY').AsFloat;
      fInAmt2 := fInAmt2 + CDSet1.FieldByName('FUNDS_MONY').AsFloat;
   end;

end;

procedure TGC3200R3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fOutAmt1 := 0;
   fInAmt1 := 0;
   fOutAmt2 := 0;
   fInAmt2 := 0;
   PageFooterBand1.Height := 1;
end;

procedure TGC3200R3.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fInAmt1);
end;

procedure TGC3200R3.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fOutAmt1 + fInAmt1);
end;

procedure TGC3200R3.QRBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fOutAmt1 := 0;
   fInAmt1 := 0;
end;

procedure TGC3200R3.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fInAmt2);
end;

procedure TGC3200R3.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', fOutAmt2 + fInAmt2);
end;

procedure TGC3200R3.QRDBText5Print(sender: TObject; var Value: string);
begin
   Value := '(' + Value + ')';
end;

end.
