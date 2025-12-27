unit GC5310T3;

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
   StdCtrls,
   ADODB;

type
   TGC5310S3 = class(TForm)
      QuickRep1: TQuickRep;
      SBand1: TQRBand;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape27: TQRShape;
      QRShape28: TQRShape;
      QRShape32: TQRShape;
      QRLabel14: TQRLabel;
      QRExpr4: TQRExpr;
      DBand1: TQRBand;
      QRShape14: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape21: TQRShape;
      qrsp_Cost: TQRShape;
      qred_CostUnt: TQRDBText;
      qrdb_Equip_nm: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      CHBand1: TQRBand;
      QRShape2: TQRShape;
      qrsp_PL1: TQRShape;
      QRShape1: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape12: TQRShape;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel13: TQRLabel;
      qrlbl_PL1: TQRLabel;
      QRGH1: TQRGroup;
      QRGF1: TQRBand;
      QRShape4: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRLabel9: TQRLabel;
      QRExpr2: TQRExpr;
      QRExpr1: TQRExpr;
      QRExpr3: TQRExpr;
      qrlbl_Reason: TQRLabel;
      qrlbl_PL2: TQRLabel;
      qrsp_PL2: TQRShape;
      qred_PL1: TQRDBText;
      qrsp_PL3: TQRShape;
      qrsp_PL4: TQRShape;
      qred_PL2: TQRDBText;
      qred_LuCostUnt: TQRDBText;
      PageFooterBand1: TQRBand;
      QRLabel10: TQRLabel;
      QRGH2: TQRGroup;
      QRGF2: TQRBand;
      QRShape18: TQRShape;
      QRLabel12: TQRLabel;
      QRShape20: TQRShape;
      QRExpr5: TQRExpr;
      QRShape23: TQRShape;
      QRExpr6: TQRExpr;
      QRShape26: TQRShape;
      QRShape29: TQRShape;
      QRDBText3: TQRDBText;
      QRDBText8: TQRDBText;
      PageHeaderBand1: TQRBand;
      ChildBand1: TQRChildBand;
      qrlbl_title: TQRLabel;
      qrlbl_YR: TQRLabel;
      QRLabel16: TQRLabel;
      qrlbl_ExcRat: TQRLabel;
      QRSysData3: TQRSysData;
      qrsp_Gita: TQRShape;
      qrsp_Gita2: TQRShape;
      qred_Gita: TQRDBText;
      CDSet2: TADOQuery;
      CDSet1: TADOQuery;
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
      CDSet1LuCOST_UNT: TStringField;
      CDSet1LuREQ_CD: TStringField;
      CDSet1LuCUR_EXCRAT: TStringField;
      CDSet1LuFUNDS_KND_CD: TStringField;
      CDSet1LuCONT_CD: TStringField;
      CDSet1LuCUR_CD: TStringField;
      qrlbl_Gita: TQRLabel;
      QRSysData1: TQRSysData;
      procedure FormCreate(Sender: TObject);
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure qrlbl_ExcRatPrint(sender: TObject; var Value: string);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure QRLabel15Print(sender: TObject; var Value: string);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }
      fOldDept: string;
   public
      { Public declarations }
   end;

var
   GC5310S3: TGC5310S3;

implementation
uses GC7DMT,
   GCCommon,
   mUtils,
   GC5310T;
{$R *.DFM}

procedure TGC5310S3.FormCreate(Sender: TObject);
begin
   QRGH1.Height := 0;
   QRGH2.Height := 0;
   GC7DMS.pc_CDSet_pro('106', GC7DMS.CDSet01);
   GC7DMS.pc_CDSet_pro('157', GC7DMS.CDSet02);    // 예산구분
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 예산구분
   GC7DMS.pc_CDSet_pro('117', GC7DMS.CDSet12);
   GC7DMS.pc_CDSet_pro('121', GC7DMS.CDSet21);
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드 조회

end;

procedure TGC5310S3.QRDBText4Print(sender: TObject; var Value: string);
begin
   (* 화폐코드 '\'- CUR_CD='0'은 천단위그대로 화폐구분 표시하지 않음 *)
   with GC5310S.CDSet1 do
   begin
      if FieldByName('CUR_CD').AsString <> '0' then
         Value := FieldByName('LuCUR_CD').AsString + FormatFloat('#,##0', To_Number(Value))
      else
         Value := FormatFloat('#,##0', To_Number(Value));
   end;
end;

procedure TGC5310S3.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   Li_Idx: Integer;
begin
   with GC5310S3.CDSet1 do
   begin
      qred_CostUnt.Enabled := False;
      qred_LuCostUnt.Enabled := False;
      if fOldDept <> FieldByName('COST_UNT').AsString then
      begin
         qred_CostUnt.Enabled := True;
         qred_LuCostUnt.Enabled := True;
         fOldDept := FieldByName('COST_UNT').AsString;
      end;

      qrlbl_Reason.Caption := '';
      if (FieldByName('REASON').AsString = '') and (FieldByName('PURPOSE').AsString = '') and
         (FieldByName('COMMENTS').AsString = '') then
         qrlbl_ReaSon.Height := 24
      else
      begin
         if FieldByName('REASON').AsString <> '' then
            (* 비고size에 맞게 Detail높이 변경하기 *)
            qrlbl_Reason.Caption := FieldByName('REASON').AsString + chr(13);
         if FieldByName('PURPOSE').AsString <> '' then
            qrlbl_ReaSon.Caption := qrlbl_Reason.Caption + FieldByName('PURPOSE').AsString + chr(13);
         if FieldByName('COMMENTS').AsString <> '' then
            qrlbl_ReaSon.Caption := qrlbl_Reason.Caption + FieldByName('COMMENTS').AsString;

         qrlbl_Reason.Height := Round(GC5310S3.Canvas.TextWidth(qrlbl_Reason.Caption) / 24);
      end;

      if qrlbl_Reason.Height < 24 then
         qrlbl_Reason.Height := 24;

      qrdb_Equip_nm.Height := qrlbl_Reason.Height;
      DBand1.Height := qrlbl_Reason.Height + 10;
      for Li_Idx := 0 to GC5310S3.ComponentCount - 1 do
      begin
         if TQRShape(GC5310S3.Components[Li_Idx]).Parent = DBand1 then
            TQRShape(GC5310S3.Components[Li_Idx]).Height := DBand1.Height;
      end;
   end;

end;

procedure TGC5310S3.CDSet2CalcFields(DataSet: TDataSet);
begin
   with CDSet2 do
   begin
      if FieldByName('CUR_CD').AsString = '2' then (* 엔화일경우는 100엔단위*)
         FieldByName('CaCUR_UNT').AsString := '100'
      else
         FieldByName('CaCUR_UNT').AsString := '1';
   end;
end;

procedure TGC5310S3.qrlbl_ExcRatPrint(sender: TObject; var Value: string);
begin
   Value := '';
   GC7DMS.pc_CDSet_pro('157', GC7DMS.CDSet02);    // 화페정보
   with CDSet2 do
   begin
      if Eof then
         Exit;
      First;
      while not (Eof) do
      begin
         if Value <> '' then
            Value := Value + ' ';

         if CDSet2.FieldByName('CCD').AsString = '0' then //원화일경우
            Value := Value + '천원'
         else
         begin                                    //원화가 아닐경우 환율표시
            Value := Value + FieldByName('CODNAME').AsString + '=' + FormatFloat('#,##0.00', To_Number(FieldByName('ETC').AsString));
         end;

         CDSet2.Next;
      end;
      Value := '(단위: ' + Value + ')';
   end;
end;

procedure TGC5310S3.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.FieldByName('CUR_CD').AsString = '0' then
      CDSet1.FieldByName('CaALLO_MONY').AsFloat := CDSet1.FieldByName('REQ_MONY').AsFloat
   else
      (* 1.2금액은 부대비용 *)
      CDSet1.FieldByName('CaALLO_MONY').AsFloat :=
         Round((CDSet1.FieldByName('REQ_MONY').AsFloat * (1.2) * To_Number(CDSet1.FieldByName('LuCUR_EXCRAT').AsString)) / 1000);

end;

procedure TGC5310S3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   //  CDSet1.IndexFieldNames := 'HOSPI_NM; COST_NM';
   fOldDept := '';

   (* 신청등급/의공등급은 일반사용부서에서는 신청등급만 나와야 하므로
      QRShape와 QRLabel와 QRDBText의 Enabled속성을 가지고 컨드롤 한다 *)

   (*페이지 헤더*)
   qrsp_PL1.Enabled := False;
   qrsp_PL2.Enabled := False;
   qrsp_Gita.Enabled := False;
   qrlbl_PL1.Enabled := False;
   qrlbl_PL2.Enabled := False;
   qrlbl_Gita.Enabled := False;

   (* Detail내역 *)
   qrsp_PL3.Enabled := False;
   qrsp_PL4.Enabled := False;
   qrsp_Gita2.Enabled := False;
   qred_PL1.Enabled := False;
   qred_PL2.Enabled := False;
   qred_Gita.Enabled := False;

   if (gUserDept <> gsPL) and
      (gUserDept <> gsBE) and
      (gUserId <> gsAdmin) then
   begin
      qrsp_Gita.Enabled := True;
      qrlbl_Gita.Enabled := True;
      qrsp_Gita2.Enabled := True;
      qred_Gita.Enabled := True;

   end
   else
   begin
      qrsp_PL1.Enabled := True;
      qrsp_PL2.Enabled := True;
      qrlbl_PL1.Enabled := True;
      qrlbl_PL2.Enabled := True;
      qrsp_PL3.Enabled := True;
      qrsp_PL4.Enabled := True;
      qred_PL1.Enabled := True;
      qred_PL2.Enabled := True;

   end;

end;

procedure TGC5310S3.QRLabel15Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_YR.Caption;
end;

procedure TGC5310S3.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if QuickRep1.PageNumber > 1 then
      PageHeaderBand1.Height := 0
   else
      PageHeaderBand1.Height := 34;
end;

end.
