unit GE2203B0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Db,
   QuickRpt,
   Qrctrls,
   ExtCtrls,
   DBSumLst,
   StdCtrls,
   ADODB,
   ComCtrls,
   Dialogs,
   DBCtrls;

type
   TGE2203R0 = class(TForm)
      QuickRep1: TQuickRep;
      QRGroup2: TQRGroup;
      QRBand3: TQRBand;
      QRBand4: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText7: TQRDBText;
      QRDBText14: TQRDBText;
      QRExpr3: TQRExpr;
      QRGroup1: TQRGroup;
      QRBand2: TQRBand;
      QRShape24: TQRShape;
      QRLabel3: TQRLabel;
      QRLabel5: TQRLabel;
      QRShape12: TQRShape;
      QRExpr2: TQRExpr;
      CDSet_ContSend: TADOQuery;
      CDSet_ContSendA_ACCT_CD: TStringField;
      CDSet_ContSendA_CONT_SEND_CD: TStringField;
      CDSet_ContSendA_DEPT_CD: TStringField;
      CDSet_ContSendA_YR: TStringField;
      CDSet_ContSendA_SEQ: TIntegerField;
      CDSet_ContSendContSendNo: TStringField;
      CDSet_ContSendA_LINE_NO: TIntegerField;
      CDSet_ContSendA_ASSET_CLS: TStringField;
      CDSet_ContSendA_MTR_CD: TStringField;
      CDSet_ContSendA_MTR_SUBCD: TStringField;
      CDSet_ContSendA_CASE_UNT: TStringField;
      CDSet_ContSendA_CONV_QTY: TBCDField;
      CDSet_ContSendA_CONT_POINT_QTY: TBCDField;
      CDSet_ContSendA_PRC: TBCDField;
      CDSet_ContSendA_MONY: TBCDField;
      CDSet_ContSendTOT_MONY: TBCDField;
      CDSet_ContSendB_MAKER_NM: TStringField;
      CDSet_ContSendC_MTR_NM_KOR: TStringField;
      CDSet_ContSendC_MTR_NM_ENG2: TStringField;
      CDSet_ContSendC_SZ: TStringField;
      CDSet_ContSendC_UNT: TStringField;
      CDSet_ContSendE_VENDOR_CD: TStringField;
      CDSet_ContSendF_VENDOR_NM: TStringField;
      CDSet_ContSendE_CONT_DTE: TStringField;
      CDSet_ContSendE_CONT_SDTE: TStringField;
      CDSet_ContSendE_CONT_EDTE: TStringField;
      CDSet_ContSendD_ACCT_NM: TStringField;
      CDSet_ContSendC_DEPT_NM: TStringField;
      QRShape39: TQRShape;
      QRShape40: TQRShape;
      QRShape41: TQRShape;
      QRShape42: TQRShape;
      QRShape43: TQRShape;
      QRLabel49: TQRLabel;
      QRLabel50: TQRLabel;
      QRSysData3: TQRSysData;
      QRLabel6: TQRLabel;
      QRLabel52: TQRLabel;
      QRLabel53: TQRLabel;
      QRLabel54: TQRLabel;
      QRLabel55: TQRLabel;
      QRLabel56: TQRLabel;
      QRLabel57: TQRLabel;
      QRShape44: TQRShape;
      QRShape45: TQRShape;
      QRLabel58: TQRLabel;
      QRDBText28: TQRDBText;
      QRDBText29: TQRDBText;
      QRDBText30: TQRDBText;
      QRDBText31: TQRDBText;
      QRDBText32: TQRDBText;
      QRDBText33: TQRDBText;
      QRDBText34: TQRDBText;
      QRDBText35: TQRDBText;
      QRDBText36: TQRDBText;
      QRShape46: TQRShape;
      QRLabel59: TQRLabel;
      QRShape47: TQRShape;
      QRShape48: TQRShape;
      QRLabel60: TQRLabel;
      QRShape49: TQRShape;
      QRLabel61: TQRLabel;
      QRLabel62: TQRLabel;
      QRLabel63: TQRLabel;
      QRLabel64: TQRLabel;
      QRLabel65: TQRLabel;
      QRShape50: TQRShape;
      QRShape51: TQRShape;
      QRShape52: TQRShape;
      QRLabel66: TQRLabel;
      QRLabel67: TQRLabel;
      QRShape53: TQRShape;
      QRLabel68: TQRLabel;
      QRShape54: TQRShape;
      QRLabel69: TQRLabel;
      QRLabel70: TQRLabel;
      QRLabel71: TQRLabel;
      QRShape55: TQRShape;
      QRShape56: TQRShape;
      qrlbl_Page: TQRLabel;
      CDSet_ContSendCOMMENTS: TStringField;
      qrCOMMENTS: TQRRichText;
    QRLabel4: TQRLabel;
    QRLabel12: TQRLabel;
    QRShape8: TQRShape;
    QRShape10: TQRShape;
    qrM_Box4: TQRShape;
    QRShape1: TQRShape;
    qrM_Box3: TQRShape;
    QRShape14: TQRShape;
    qrM_Box1: TQRShape;
    QRLabel13: TQRLabel;
    QRLabel14: TQRLabel;
    QRLabel15: TQRLabel;
    QRLabel16: TQRLabel;
    qrM_Title_Box: TQRShape;
    qrM_Title_4: TQRLabel;
    qrM_Title_1: TQRLabel;
    QRShape9: TQRShape;
    QRShape11: TQRShape;
    QRLabel18: TQRLabel;
    qrM_Box5: TQRShape;
    QRLabel1: TQRLabel;
      procedure FormCreate(Sender: TObject);
      procedure QRDBText10Print(sender: TObject; var Value: string);
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QRBand3AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrlbl_PagePrint(sender: TObject; var Value: string);
      procedure QRGroup2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand3BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      { Private declarations }
      // 페이지 총 수를 받아 놓을 변수를 만든다.
      nTotPage: string;
      cMony, cAcctMony: Currency;
      nPage: Integer;
   public
      { Public declarations }
   end;

var
   GE2203R0: TGE2203R0;

implementation

uses GE2203T0,
   DBT1,
   GeFunc,
   DBT0;                                          //,DModule3

{$R *.DFM}

procedure TGE2203R0.FormCreate(Sender: TObject);
begin
   QRGroup2.Height := 1;
   //2004-07-22비고출력할거라서 삭제   QRBand3.Height := 1;
    //  QuickRep1.Prepare;
   nPage := 0;

end;

procedure TGE2203R0.QRDBText10Print(sender: TObject; var Value: string);
begin
   if Value = '01' then
      Value := '';
end;

procedure TGE2203R0.QRDBText4Print(sender: TObject; var Value: string);
begin
   if CDSet_ContSend.FieldByName('A_CONV_QTY').AsFloat >= 2 then
      Value := CDSet_ContSend.FieldByName('A_CASE_UNT').AsString
   else
      Value := CDSet_ContSend.FieldByName('C_UNT').AsString
end;

procedure TGE2203R0.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   QRExpr3.Reset;                                 // count reset

   if not (CDSet_ContSend.EOF) then
      QuickRep1.NewPage;
end;

procedure TGE2203R0.QRExpr2Print(sender: TObject; var Value: string);
var
   Sum: Extended;
begin
   Sum := QRExpr2.Value.dblResult;
   Value := FormatFloat('#,##0', Sum);

end;

procedure TGE2203R0.QRBand3AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   nPage := 0;
end;

procedure TGE2203R0.qrlbl_PagePrint(sender: TObject; var Value: string);
var
    i: Integer;
begin
   Inc(nPage);
   Value := IntToStr(nPage);

   for i := 1 to nPage do
   begin
      if nPage = 1 then
      begin
        qrM_Title_Box.Enabled := True;
        qrM_Box1.Enabled      := True;
        qrM_Box3.Enabled      := True;
        qrM_Box4.Enabled      := True;
        qrM_Box5.Enabled      := True;
        QRShape8.Enabled      := True;
        QRShape10.Enabled     := True;
        QRShape1.Enabled      := True;
        QRShape14.Enabled     := True;
        QRLabel13.Enabled     := True;
        QRLabel14.Enabled     := True;
        QRLabel15.Enabled     := True;
        QRLabel16.Enabled     := True;
        qrM_Title_1.Enabled   := True;
        qrM_Title_4.Enabled   := True;
        QRLabel1.Enabled      := True;
      end
      else
      begin
        qrM_Title_Box.Enabled := False;
        qrM_Box1.Enabled      := False;
        qrM_Box3.Enabled      := False;
        qrM_Box4.Enabled      := False;
        qrM_Box5.Enabled      := False;
        QRShape8.Enabled      := False;
        QRShape10.Enabled     := False;
        QRShape1.Enabled      := False;
        QRShape14.Enabled     := False;
        QRLabel13.Enabled     := False;
        QRLabel14.Enabled     := False;
        QRLabel15.Enabled     := False;
        QRLabel16.Enabled     := False;
        qrM_Title_1.Enabled   := False;
        qrM_Title_4.Enabled   := False;
        QRLabel1.Enabled      := False;        
      end;
   end;
end;

procedure TGE2203R0.QRGroup2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   //2004-07-22 비고가 존재할 경우만 비고란 출력되도록 수정
   QRBand3.Enabled := (Trim(CDSet_ContSend.FieldByName('COMMENTS').AsString) <> '');
end;

procedure TGE2203R0.QRBand3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qrCOMMENTS.Lines.Clear;
   qrCOMMENTS.Lines.Add('[' + CDSet_ContSend.FieldByName('ContSendNo').AsString + '  특기사항]');
   qrCOMMENTS.Lines.Add('');
   qrCOMMENTS.Lines.Add(CDSet_ContSend.FieldByName('COMMENTS').AsString);
end;

procedure TGE2203R0.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   //2006-02-23  김준열 확인... 직접 비용에 대해서는 일자를 찍지 않는다....
   if CDSet_ContSend.FieldByName('A_ASSET_CLS').AsStrIng = '4' then
      QRDBText33.Enabled := False
   else
      QRDBText33.Enabled := True;
end;


// 2006-04-05 중앙공급실 공인숙 선생님 요청 : 단가계약 품목 납품 지시서 결재라인 지정할수 있게...(by 김준열)
procedure TGE2203R0.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
var
   i: Integer;
begin
   //   PageHeaderBand1.Enabled := False;
      //ShowMessage(IntToStr(st_ApprovalA.Count));
   try
      //for i := 0 to ComponentCount - 1 do
      //begin
      //   // 사용부서 결재라인
      //   if Components[i].GetParentComponent <> QRGroup1 then
      //      Continue;
      //
      //   if (TQRPrintable(Components[i]).Tag > 10) and
      //      (TQRPrintable(Components[i]).Tag <= 15) then
      //   begin
      //      if (TQRPrintable(Components[i]).Tag > st_ApprovalA.Count + 10) then
      //         TQRPrintable(Components[i]).Enabled := False
      //      else
      //      begin
      //         TQRPrintable(Components[i]).Enabled := True;
      //
      //         if (TQRPrintable(Components[i]).Tag > 10) and
      //            (TQRPrintable(Components[i]).Tag <= 15) then
      //         begin
      //            if TObject(Components[i]).ClassType = TQRLabel then
      //            begin
      //               TQRLabel(Components[i]).Caption :=
      //                  st_ApprovalA.Strings[st_ApprovalA.Count - (TQRPrintable(Components[i]).Tag - 1 - 10) - 1];
      //            end;
      //         end;
      //      end;
      //   end;
      //end;
      //if qrM_Box5.Enabled then
      //   qrM_Title_Box.Left := qrM_Box5.Left - qrM_Title_Box.Width + 1
      //else
      //   if qrM_Box4.Enabled then
      //   qrM_Title_Box.Left := qrM_Box4.Left - qrM_Title_Box.Width + 1
      //else
      //   if qrM_Box3.Enabled then
      //   qrM_Title_Box.Left := qrM_Box3.Left - qrM_Title_Box.Width + 1
      //else
      //   if qrM_Box2.Enabled then
      //   qrM_Title_Box.Left := qrM_Box2.Left - qrM_Title_Box.Width + 1
      //else
      //   if qrM_Box1.Enabled then
      //   qrM_Title_Box.Left := qrM_Box1.Left - qrM_Title_Box.Width + 1;
      //
      //qrM_Title_1.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
//    //  qrM_Title_2.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
//    //  qrM_Title_3.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
      //qrM_Title_4.Left := qrM_Title_Box.Left + 5; // 670 + (qrM_Box1.Width * (5 - fMList.Count));
      //
      //if st_ApprovalB.Count > 0 then
      //begin
      //   for i := 0 to ComponentCount - 1 do
      //   begin
      //      // 사용부서 결재라인
      //      if Components[i].GetParentComponent <> QRGroup1 then
      //         Continue;
      //      if (TQRPrintable(Components[i]).Tag = 20) then
      //      begin
      //         TQRPrintable(Components[i]).Enabled := True;
      //         if (TQRPrintable(Components[i]).Tag = 20) then
      //         begin
      //            if TObject(Components[i]).ClassType = TQRLabel then
      //            begin
      //               TQRLabel(Components[i]).Caption := st_ApprovalB.Strings[0];
      //            end;
      //         end;
      //      end;
      //   end;
      //end;
   except
      Showmessage(IntToStr(i) + TQRLabel(Components[i]).Caption);
      //Showmessage(IntToStr(i) + TObject(Components[i]).ClassName);
   end;
end;

end.

