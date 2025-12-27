unit GC5320T1;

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
   Db,
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   ADODB;

type
   TGC5320S1 = class(TForm)
      CDSet1: TADOQuery;
      QuickRep1: TQuickRep;
      TBand1: TQRBand;
      QRShape22: TQRShape;
      QRLabel5: TQRLabel;
      qrlbl_YR: TQRLabel;
      qrlbl_ExcRat: TQRLabel;
      SBand1: TQRBand;
      QRLabel14: TQRLabel;
      QRExpr4: TQRExpr;
      QRExpr3: TQRExpr;
      QRExpr6: TQRExpr;
      QRExpr9: TQRExpr;
      DBand1: TQRBand;
      QRShape30: TQRShape;
      QRShape29: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape21: TQRShape;
      QRShape33: TQRShape;
      QRDBText1: TQRDBText;
      qrdb_Equip_nm: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      qrlbl_Reason: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText8: TQRDBText;
      QRDBText9: TQRDBText;
      QRShape31: TQRShape;
      qrsp_pl1: TQRShape;
      qred_PL1: TQRDBText;
      qrsp_Gita2: TQRShape;
      qred_PL2: TQRDBText;
      qred_Gita2: TQRDBText;
      CHBand1: TQRBand;
      QRLabel2: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      qrlbl_PL1: TQRLabel;
      qrlbl_PL2: TQRLabel;
      QRGH1: TQRGroup;
      QRGF1: TQRBand;
      QRLabel9: TQRLabel;
      QRExpr2: TQRExpr;
      QRExpr1: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr8: TQRExpr;
      QRDBText6: TQRDBText;
      PageFooterBand1: TQRBand;
      QRSysData1: TQRSysData;
      QRLabel11: TQRLabel;
      QRLabel10: TQRLabel;
      QRGH2: TQRGroup;
      QRGF2: TQRBand;
      QRLabel18: TQRLabel;
      QRExpr10: TQRExpr;
      QRExpr11: TQRExpr;
      QRExpr12: TQRExpr;
      QRExpr13: TQRExpr;
      QRDBText3: TQRDBText;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1HOSPI_NM: TStringField;
      CDSet1PRIOR_SEQ: TIntegerField;
      CDSet1RNK: TStringField;
      CDSet1MED_EQUIP_NM: TStringField;
      CDSet1CUR_CD: TStringField;
      CDSet1QTY: TBCDField;
      CDSet1REQ_MONY: TBCDField;
      CDSet1ALLO_MONY: TBCDField;
      CDSet1BUY_REQ_NO: TStringField;
      CDSet1CONT_CD: TStringField;
      CDSet1REASON: TStringField;
      CDSet1PURPOSE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1STATUS: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1BUD_DTE: TStringField;
      CDSet1AGRE_QTY: TIntegerField;
      CDSet1AGRE_MONY: TBCDField;
      CDSet1MTR_NO: TStringField;
      CDSet1AUTH_QTY: TBCDField;
      CDSet1MSG_REQ_NO: TStringField;
      CDSet1ACPT_NO: TStringField;
      CDSet1CNSLT_NO: TStringField;
      CDSet1BID_NO: TStringField;
      CDSet1CONT_NO: TStringField;
      CDSet1PUTIN_NO: TStringField;
      CDSet1MGTNO: TStringField;
      CDSet2: TADOQuery;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      qrsp_Gita: TQRShape;
      QRShape12: TQRShape;
      QRShape8: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      QRShape20: TQRShape;
      QRShape23: TQRShape;
      QRShape26: TQRShape;
      QRShape38: TQRShape;
      QRShape4: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape27: TQRShape;
      QRShape32: TQRShape;
      QRShape34: TQRShape;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRShape40: TQRShape;
      QRShape41: TQRShape;
      qrlbl_Gita: TQRLabel;
      QRExpr7: TQRExpr;
      QRExpr14: TQRExpr;
      QRSysData2: TQRSysData;
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrlbl_ExcRatPrint(sender: TObject; var Value: string);
      procedure FormCreate(Sender: TObject);
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5320S1: TGC5320S1;

implementation
uses GCCommon,
   mUtils,
   GC7DMT,
   GC5101T;
{$R *.DFM}

procedure TGC5320S1.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   Li_Idx: Integer;
begin
   try
      qrlbl_Reason.Caption := '';

      qrlbl_Reason.Height := 24;

      if (CDSet1.FieldByName('REASON').AsString = '') and
         (CDSet1.FieldByName('PURPOSE').AsString = '') and
         (CDSet1.FieldByName('COMMENTS').AsString = '') then
         Exit;

      if CDSet1.FieldByName('REASON').AsString <> '' then
         qrlbl_Reason.Caption := CDSet1.FieldByName('REASON').AsString + chr(13);

      if CDSet1.FieldByName('PURPOSE').AsString <> '' then
         qrlbl_Reason.Caption := qrlbl_Reason.Caption +
            CDSet1.FieldByName('PURPOSE').AsString + chr(13);
      if CDSet1.FieldByName('COMMENTS').AsString <> '' then
         qrlbl_Reason.Caption := qrlbl_Reason.Caption +
            CDSet1.FieldByName('COMMENTS').AsString + chr(13);

      if CDSet1.FieldByName('ACPT_NO').AsString = EmptyStr then
         Exit;

      qrlbl_Reason.Caption := qrlbl_Reason.Caption +
         '♣접수번호: ' + CDSet1.FieldByName('ACPT_NO').AsString + chr(13) +
         '♣계약번호: ' + CDSet1.FieldByName('CONT_NO').AsString + chr(13) +
         '♣자산번호: ' + CDSet1.FieldByName('MGTNO').AsString + chr(13);

      qrlbl_Reason.Height := Round(GC5101S.Canvas.TextWidth(qrlbl_Reason.Caption) / 24);
   finally
      if qrlbl_ReaSon.Height < 24 then
         qrlbl_Reason.Height := 24;

      qrdb_Equip_nm.Height := qrlbl_Reason.Height;
      DBand1.Height := qrlbl_Reason.Height + 30;

      for Li_Idx := 0 to Self.ComponentCount - 1 do
      begin
         if TQRShape(Self.Components[Li_Idx]).Parent = DBand1 then
            TQRShape(Self.Components[Li_Idx]).Height := DBand1.Height;
      end;
   end;

end;

procedure TGC5320S1.qrlbl_ExcRatPrint(sender: TObject; var Value: string);
begin
   Value := '';
   //  CDSet2.CloneCursor(GCCmnDMS.CDSet02, False);   //화폐코드정보를 가짐
   if CDSet2.Eof then
      Exit;

   CDSet2.First;
   while not (CDSet2.Eof) do
   begin
      if Value <> '' then
         Value := Value + ' ';

      if CDSet2.FieldByName('CCD').AsString = '0' then //원화일경우
         Value := Value + '천원'
      else
      begin                                       //원화가 아닐경우 환율표시
         Value := Value + CDSet2.FieldByName('CODNAME').AsString + '=' +
            FormatFloat('#,##0.00', To_Number(CDSet2.FieldByName('ETC').AsString));
      end;

      CDSet2.Next;
   end;
   Value := '(단위: ' + Value + ')';
end;

procedure TGC5320S1.FormCreate(Sender: TObject);
begin
   QRGH1.Height := 0;
   QRGH2.Height := 0;
end;

procedure TGC5320S1.QRDBText4Print(sender: TObject; var Value: string);
begin
   (* 화폐코드 '\'- CUR_CD='￦'은 천단위그대로 화폐구분 표시하지 않음 *)
   if (CDSet1.FieldByName('REQ_MONY').AsString <>
      CDSet1.FieldByName('ALLO_MONY').AsString) then
      Value := CDSet1.FieldByName('CUR_CD').AsString + FormatFloat('#,##0', To_Number(Value))
   else
      Value := FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC5320S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   (* 신청등급/의공등급은 일반사용부서에서는 신청등급만 나와야 하므로
      QRShape와 QRLabel와 QRDBText의 Enabled속성을 가지고 컨드롤 한다 *)

   (*페이지 헤더*)
   qrlbl_PL1.Enabled := False;
   qrlbl_PL2.Enabled := False;
   qrsp_Gita.Enabled := False;
   qrlbl_Gita.Enabled := False;

   (* Detail내역 *)
   qred_PL1.Enabled := False;
   qred_PL2.Enabled := False;
   qred_Gita2.Enabled := False;
   qrsp_Gita2.Enabled := False;

   if (gUserDept <> gsPL) and
      (gUserDept <> gsBE) and
      (gUserId <> gsAdmin) then
   begin
      qrlbl_Gita.Enabled := True;
      qred_Gita2.Enabled := True;
   end
   else
   begin
      qrsp_Gita.Enabled := True;
      qrsp_Gita2.Enabled := True;

      qrlbl_PL1.Enabled := True;
      qrlbl_PL2.Enabled := True;

      qred_PL1.Enabled := True;
      qred_PL2.Enabled := True;
   end;
end;

end.
