unit GC4500T1;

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
   DBClient,
   ADODB;

type
   TGC4500S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRBand4: TQRBand;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRGroup1: TQRGroup;
      ChildBand1: TQRChildBand;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      qrl_Hospi: TQRLabel;
      qrl_Year: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel2: TQRLabel;
    qrlblBizType: TQRLabel;
      QRLabel5: TQRLabel;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel20: TQRLabel;
      QRSysData2: TQRSysData;
      Qrl_Date: TQRLabel;
      QRDBText10: TQRDBText;
      QRBand2: TQRBand;
      QRLabel15: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      Qrl_No: TQRLabel;
      QRBand3: TQRBand;
      CDSet1: TADOQuery;
      CDSet1CaRowNo: TIntegerField;
      CDSet1BUY_YN: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1COUNTS: TIntegerField;
      CDSet1SPACE_CNT: TIntegerField;
      CDSet1SUP_MONY: TBCDField;
      CDSet1PRESI: TStringField;
      CDSet1TAX: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1BIZ_CLS: TStringField;
      CDSet1BIZ_TYPE: TStringField;
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand4BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure QRBand3AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
    procedure QRDBText2Print(sender: TObject; var Value: String);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC4500S1: TGC4500S1;

implementation

uses GCCommon;

var
   fCnt: Integer;

   {$R *.DFM}

procedure TGC4500S1.FormCreate(Sender: TObject);
begin
   fCnt := 0;
end;

procedure TGC4500S1.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   QRBand2.ForceNewPage := not (CDSet1.EOF);
   fCnt := 0;
end;

procedure TGC4500S1.QRBand4BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   fCnt := fCnt + 1;
   QRL_No.Caption := IntToStr(fCnt);
end;

procedure TGC4500S1.QRBand3AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC4500S1.QRDBText2Print(sender: TObject; var Value: String);
begin
   if Length(Trim(Value)) = 13 then
      Value := Copy(Trim(Value), 1, 6) + '-' + Copy(Trim(Value), 7, 7)
   else
      if Length(Trim(Value)) = 10 then
         Value := Copy(Trim(Value), 1, 3) + '-' + Copy(Trim(Value), 4, 2) + '-' + Copy(Trim(Value), 6, 5);
end;

end.
