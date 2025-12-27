unit GC4300T1;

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
   Qrctrls,
   ExtCtrls,
   Db,
   DBClient,
   Variants,
   ADODB;

type
   TGC4300S1 = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRLabel1: TQRLabel;
      QRLabel15: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRBand4: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRGroup1: TQRGroup;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      qrl_Hospi: TQRLabel;
      qrl_Year: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel20: TQRLabel;
      QRSysData2: TQRSysData;
      Qrl_Date: TQRLabel;
      QRDBText10: TQRDBText;
      ChildBand1: TQRChildBand;
      QRLabel2: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRBand2: TQRBand;
      QRLabel16: TQRLabel;
      QRLabel23: TQRLabel;
      QRDBText4: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText12: TQRDBText;
      Qrl_Count: TQRLabel;
      QRBand3: TQRBand;
      CDSet1: TADOQuery;
      CDSet1LuVENDOR_nm: TStringField;
      CDSet1LuMTR_CLS_CD: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1QUARTER: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1BOOK_NO: TIntegerField;
      CDSet1SEQNO: TIntegerField;
      CDSet1BUY_YN: TStringField;
      CDSet1MTR_CLS_CD: TStringField;
      CDSet1ISSUE_DTE: TStringField;
      CDSet1SPACE_CNT: TIntegerField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1TEXT: TStringField;
      CDSet1SUP_MONY: TBCDField;
      CDSet1TAX: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1COST_UNT: TStringField;
      CDSet1TAXBIL_CD: TStringField;
      CDSet1FLAG: TStringField;
      QRLabel3: TQRLabel;
    QRLabel4: TQRLabel;
    QRLabel6: TQRLabel;
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand3AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
    procedure QRDBText2Print(sender: TObject; var Value: String);
   private
   public
      { Public declarations }
   end;

var
   GC4300S1: TGC4300S1;

implementation

uses GCCmnDMT,
   GCCommon,
   GC4300T;

{$R *.DFM}

procedure TGC4300S1.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   sBookNo: Integer;
   sGubun: string;
begin
   if not CDSet1.Bof then
   begin
      sBookNo := CDSet1.FieldByName('BOOK_NO').AsInteger;
      if CDSet1.FieldByName('BUY_YN').AsString = '매출' then
         sGubun := '1'
      else
         if CDSet1.FieldByName('BUY_YN').AsString = '매입' then
         sGubun := '2'
      else
         sGubun := '';

      if GC4300S.CDSetCount.Locate('BUY_YN;BOOK_NO', VarArrayOf([sGubun, sBookNo]), [loCaseInsensitive]) then
         Qrl_Count.Caption := InsertComma(IntToStr(GC4300S.CDSetCount.FieldByName('CNT').AsInteger));
   end;
end;

procedure TGC4300S1.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   QRBand2.ForceNewPage := not (CDSet1.EOF);
end;

procedure TGC4300S1.QRBand3AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   HideWait;
end;

procedure TGC4300S1.QRDBText2Print(sender: TObject; var Value: String);
begin

   if Length(Trim(Value)) = 13 then
      Value := Copy(Trim(Value), 1, 6) + '-' + Copy(Trim(Value), 7, 7)
   else
      if Length(Trim(Value)) = 10 then
         Value := Copy(Trim(Value), 1, 3) + '-' + Copy(Trim(Value), 4, 2) + '-' + Copy(Trim(Value), 6, 5);

end;

end.
