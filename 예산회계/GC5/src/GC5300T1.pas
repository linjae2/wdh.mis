unit GC5300T1;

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
   ExtCtrls,
   Db,
   ADODB;

type
   TGC5300S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      PageFooterBand1: TQRBand;
      DetailBand1: TQRBand;
      Qrl_Title: TQRLabel;
      QRShape1: TQRShape;
      QRLabel2: TQRLabel;
      QRShape2: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      qrlbl_Dept: TQRLabel;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText8: TQRDBText;
      qrdb_Equip_nm: TQRDBText;
      QRDBText6: TQRDBText;
      qrlbl_Reason: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel17: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel9: TQRLabel;
      SummaryBand1: TQRBand;
      QRExpr1: TQRExpr;
      QRExpr2: TQRExpr;
      QRLabel14: TQRLabel;
      CDSet1: TADOQuery;
      CDSet1FIS_YR: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1SEQNO: TIntegerField;
      CDSet1PRIOR_SEQ: TIntegerField;
      CDSet1RQDTE: TStringField;
      CDSet1VALID: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1REG_USR: TStringField;
      CDSet1BUD_IN_YN: TStringField;
      CDSet1CHK_YN: TStringField;
      CDSet1EQUIP_FRCT_CD: TStringField;
      CDSet1MED_EQUIP_NM: TStringField;
      CDSet1QTY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      CDSet1CUR_CD: TStringField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1REQ_CD: TStringField;
      CDSet1FUNDS_KND_CD: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1CONT_NO: TStringField;
      CDSet1FXASSET_MGTNO: TStringField;
      CDSet1CONT_KND_CD: TIntegerField;
      CDSet1RNK: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1REASON: TStringField;
      CDSet1SINGLE_YN: TStringField;
      CDSet1RPLC_FXASSET_NO: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1HOSPI_NM: TStringField;
      CDSet1BUY_REQ_NO: TStringField;
      CDSet1NEWUP: TStringField;
      CDSet1StringField: TStringField;
      CDSet1StringField2: TStringField;
      CDSet1StringField3: TStringField;
      CDSet1StringField4: TStringField;
      CDSet1StringField5: TStringField;
      CDSet1StringField6: TStringField;
      CDSet1FloatField: TFloatField;
      QRDBText3: TQRDBText;
      CDSet1FORIN_AMT: TBCDField;
      QRLabel22: TQRLabel;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRDBText7: TQRDBText;
      QRDBText9: TQRDBText;
      QRShape15: TQRShape;
      QRLabel1: TQRLabel;
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure QRDBText8Print(sender: TObject; var Value: string);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure CDSet1CalcFields(DataSet: TDataSet);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5300S1: TGC5300S1;

implementation

uses GC7DMT,
   GCCommon;

{$R *.DFM}

procedure TGC5300S1.QRDBText4Print(sender: TObject; var Value: string);
begin
   (* 화폐코드 '\'- CUR_CD='0'은 천단위그대로 화폐구분 표시하지 않음 *)
   if CDSet1.FieldByName('CUR_CD').AsString <> '0' then
      Value := CDSet1.FieldByName('LuCUR_CD').AsString + FormatFloat('#,##0', To_Number(Value))
   else
      Value := FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC5300S1.QRDBText8Print(sender: TObject; var Value: string);
begin
   if (Value = '') or (Value = 'N') then
      Value := '복수'
   else
      Value := '단수';
end;

procedure TGC5300S1.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   Li_Idx: Integer;
   li_LineCnt: Integer;
begin
   qrlbl_Reason.Caption := '';
   qrlbl_Reason.Lines.Clear;

   if (CDSet1.FieldByName('REASON').AsString = '') and (CDSet1.FieldByName('PURPOSE').AsString = '') and
      (CDSet1.FieldByName('COMMENTS').AsString = '') then
      qrlbl_ReaSon.Height := 24
   else
   begin
      if CDSet1.FieldByName('REASON').AsString <> '' then
         //      qrlbl_Reason.Caption :='♣신청사유' + chr(13) + CDSet1.FieldByName('REASON').AsString + chr(13);
         qrlbl_Reason.Lines.Add('♣신청사유' + chr(13) + CDSet1.FieldByName('REASON').AsString);

      if CDSet1.FieldByName('PURPOSE').AsString <> '' then
         //qrlbl_ReaSon.Caption := qrlbl_Reason.Caption + '♣용도' + chr(13) + CDSet1.FieldByName('PURPOSE').AsString + chr(13);
         qrlbl_Reason.Lines.Add('♣용도' + chr(13) + CDSet1.FieldByName('PURPOSE').AsString);

      if CDSet1.FieldByName('COMMENTS').AsString <> '' then
         //qrlbl_ReaSon.Caption := qrlbl_Reason.Caption + '♣비고' + chr(13) + CDSet1.FieldByName('COMMENTS').AsString;
         qrlbl_Reason.Lines.Add('♣비고' + chr(13) + CDSet1.FieldByName('COMMENTS').AsString);

      (* 비고size에 맞게 Detail높이 변경하기 *)
  //    qrlbl_Reason.Height  := Round(GC5300S1.Canvas.TextHeight.TextWidth(qrlbl_Reason.Caption) / 24);
      qrlbl_Reason.Height := Round(GC5300S1.Canvas.TextHeight(qrlbl_Reason.Lines.Text) * qrlbl_Reason.Lines.Count);
   end;

   qrlbl_Reason.Caption := qrlbl_Reason.Lines.Text;

   qrdb_Equip_nm.Height := qrlbl_Reason.Height;

   // 기본크기 45보다 클때 벤드높이를 조정한다.
   if (qrlbl_Reason.Height + 15) > 45 then
      DetailBand1.Height := qrlbl_Reason.Height + 15;

   for Li_Idx := 0 to GC5300S1.ComponentCount - 1 do
   begin
      if TQRShape(GC5300S1.Components[Li_Idx]).Parent = DetailBand1 then
         TQRShape(GC5300S1.Components[Li_Idx]).Height := DetailBand1.Height;
   end;
end;

procedure TGC5300S1.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('CUR_CD').AsString = '0' then
      CDSet1.FieldByName('CaALLO_MONY').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat
   else
      (* 1.2금액은 부대비용 *)
      CDSet1.FieldByName('CaALLO_MONY').AsFloat :=
         Round((CDSet1.FieldByName('REQ_MONY').AsFloat * (1.2) * To_Number(CDSet1.FieldByName('LuCUR_EXCRAT').AsString)) / 1000);
end;

end.
