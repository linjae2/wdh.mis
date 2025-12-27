unit GC2226B;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   ExtCtrls,
   QuickRpt,
   QRCtrls,
   DB,
   ADODB;

type
   TGC2226R = class(TForm)
      QuickRep1: TQuickRep;
      QRBand1: TQRBand;
      QRBand2: TQRBand;
      QRBand3: TQRBand;
      QRLabel1: TQRLabel;
      qrl_Pre: TQRLabel;
      qrl_Cur: TQRLabel;
      QRShape1: TQRShape;
      QRLabel2: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      CDSet1: TADOQuery;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      CDSet1KBN: TIntegerField;
      CDSet1ACCT_CD: TStringField;
      CDSet1LEVL: TBCDField;
      CDSet1ACCT_NM: TStringField;
      CDSet1CUR_ACCU: TBCDField;
      CDSet1CUR_HAPP: TBCDField;
      CDSet1PRE_ACCU: TBCDField;
      CDSet1PRE_HAPP: TBCDField;
      QRLabel7: TQRLabel;
      CDSet1CaACCT_NM: TStringField;
      QRBand4: TQRBand;
      QRBand5: TQRBand;
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure QRDBText1Print(sender: TObject; var Value: string);
      procedure QRDBText2Print(sender: TObject; var Value: string);
   private
      fNo, fDeNo: Integer;
   public
      { Public declarations }
   end;

var
   GC2226R: TGC2226R;

   // 계정과목명칭
const
   fNm: array[1..10] of string = ('Ⅰ.', 'Ⅱ.', 'Ⅲ.', 'Ⅳ.', 'Ⅴ.', 'Ⅵ.', 'Ⅶ.', 'Ⅷ.', 'Ⅸ.', 'Ⅹ.');
   fDeNm: array[1..10] of string = ('1.', '2.', '3.', '4.', '5.', '6.', '7.', '8.', '9.', '10.');

implementation

uses GCCMNDMT,
   GCCommon;

{$R *.dfm}

procedure TGC2226R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fNo := 0;
   fDeNo := 0;
end;

procedure TGC2226R.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSet1 do
   begin
      if FieldByName('LEVL').AsInteger = 2 then
      begin
         Inc(fNo);
         FieldByName('CaACCT_NM').AsString := fNm[fNo] + FieldByName('ACCT_NM').AsString;
         fDeNo := 0;
      end
         // 출연금과 보조금은 들여쓰기 (04-11-30)
      else
         if (FieldByName('LEVL').AsInteger = 4) and (FieldByName('ACCT_CD').AsString = '31121') then
         FieldByName('CaACCT_NM').AsString := Format('%7s', ['1)']) + FieldByName('ACCT_NM').AsString
      else
         if (FieldByName('LEVL').AsInteger = 4) and (FieldByName('ACCT_CD').AsString = '31122') then
         FieldByName('CaACCT_NM').AsString := Format('%7s', ['2)']) + FieldByName('ACCT_NM').AsString
      else
      begin
         Inc(fDeNo);
         FieldByName('CaACCT_NM').AsString := '   ' + fDeNm[fDeNo] + FieldByName('ACCT_NM').AsString;
      end;
   end;
end;

procedure TGC2226R.QRDBText1Print(sender: TObject; var Value: string);
begin
   if CDSet1.FieldByName('LEVL').AsString = '2' then
      QRDBText1.Font.Style := [fsBold]
   else
      QRDBText1.Font.Style := [];
end;

procedure TGC2226R.QRDBText2Print(sender: TObject; var Value: string);
begin
   Value := Replace(Value, '-', '△');
end;

end.
