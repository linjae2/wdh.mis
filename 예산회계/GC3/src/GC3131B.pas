unit GC3131B;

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
   DBClient,
   Qrctrls,
   quickrpt,
   ExtCtrls,
   Mask,
   MaskUtils,
   ADODB, GIFImage, jpeg;

type
   TGC3131R = class(TForm)
      QuickRep1: TQuickRep;
      DBand1: TQRBand;
      QRShape34: TQRShape;
      QRDBText3: TQRDBText;
      QRShape46: TQRShape;
      QRDBText1: TQRDBText;
      QRShape47: TQRShape;
      QRDBText4: TQRDBText;
      QRShape10: TQRShape;
      QRDBText6: TQRDBText;
      QRSysData1: TQRSysData;
      SBand1: TQRBand;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel11: TQRLabel;
      PageHeaderBand1: TQRBand;
      PHeader: TQRLabel;
      QRA_3: TQRShape;
      QRB_2: TQRShape;
      QRB_3: TQRShape;
      QRB_4: TQRShape;
      QRB_5: TQRShape;
      QRB_6: TQRShape;
      QRS_2: TQRShape;
      QRS_3: TQRShape;
      QRS_4: TQRShape;
      QRS_5: TQRShape;
      QRS_6: TQRShape;
      QRScom_1: TQRShape;
      QRLcom_1: TQRLabel;
      Qrl_3: TQRLabel;
      Qrl_4: TQRLabel;
      Qrl_5: TQRLabel;
      Qrl_6: TQRLabel;
      Qrl_2: TQRLabel;
      QRA_2: TQRShape;
      QRShape15: TQRShape;
      QRLabel4: TQRLabel;
      QRA_1: TQRShape;
      QRShape17: TQRShape;
      QRLabel12: TQRLabel;
      QRS_1: TQRShape;
      Qrl_1: TQRLabel;
      QRB_1: TQRShape;
      ChildBand2: TQRChildBand;
      PAGE: TQRLabel;
      QRBand1: TQRBand;
      QRLabel6: TQRLabel;
      qrs_total: TQRShape;
      qrl_total: TQRLabel;
      qrs_Dtotal: TQRShape;
      qrs_Ctotal: TQRShape;
      QRl_DrSum: TQRLabel;
      QRl_CrSum: TQRLabel;
      ChildBand3: TQRChildBand;
      QRLabel1: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      qrlbl_KorAmt: TQRLabel;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRLabel3: TQRLabel;
      QRShape8: TQRShape;
      QRShape41: TQRShape;
      QRLabel24: TQRLabel;
      QRShape45: TQRShape;
      QRLabel25: TQRLabel;
      QRShape44: TQRShape;
      QRLabel9: TQRLabel;
      ChildBand1: TQRChildBand;
      QRS_SubTot: TQRShape;
      QRS_CTot: TQRShape;
      QRS_DTot: TQRShape;
      qrl_SubTot: TQRLabel;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      QRDBText2: TQRDBText;
      QRLabel10: TQRLabel;
      qrl_Hospi: TQRLabel;
      QRl_Dept: TQRLabel;
      QRl_Mony: TQRLabel;
      QRl_Title: TQRLabel;
      QRl_SheetNo: TQRLabel;
      qrlbl_bank: TQRLabel;
      qrlbl_slpno: TQRExpr;
      QRDBText8: TQRDBText;
      QRDBText5: TQRDBText;
    QRImage3: TQRImage;
    QRPreSign: TQRLabel;
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRDBText7Print(sender: TObject; var Value: string);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRLabel6Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRDBText3Print(sender: TObject; var Value: string);
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure DBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure ChildBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrlbl_slpnoPrint(sender: TObject; var Value: string);
      procedure QRDBText8Print(sender: TObject; var Value: string);
   private
      D_Mony, C_Mony: Currency;
   public
      sBnkNm: string;
      fLIST, fAList: TStringList;
   end;

var
   GC3131R: TGC3131R;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC3130T;

{$R *.DFM}

procedure TGC3131R.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := GC3130S.CDSet1.FieldByName('FIS_DTE').AsString + '-'
          + GC3130S.CDSet1.FieldByName('SLP_CD').AsString + '-'
          + GC3130S.CDSet1.FieldByName('SEQNO').AsString;
end;

procedure TGC3131R.QRDBText7Print(sender: TObject; var Value: string);
begin
   (* 자체자금이 아닐 경우만 출력 *)
   if GC3130S.CDSet1.FieldByName('ACC_FUNDS_KND_CD').AsString = '1' then
      Value := ''
   else
      Value := '(' + Value + ')';
end;

procedure TGC3131R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   i, j: Integer;
begin
   for i := 0 to ComponentCount - 1 do
   begin
      if TQRPrintable(Components[i]).Name = 'CDSet1' then
         Continue;

      // 결재라인
      if (TQRPrintable(Components[i]).Tag < 7) then
      begin
         if (TQRPrintable(Components[i]).Tag > fList.Count) then
            TQRPrintable(Components[i]).Enabled := False
         else
         begin
            TQRPrintable(Components[i]).Enabled := True;
            if (TQRPrintable(Components[i]).Tag > 0) and
               (TQRPrintable(Components[i]).Tag < 7) then
            begin
               if Components[i].ClassName = 'TQRLabel' then
               begin
                  TQRLabel(Components[i]).Caption := fList.Strings[fList.Count - (TQRPrintable(Components[i]).Tag - 1) - 1];
                  //TQRLabel(Components[i]).Font.Size := 10;

                  // 결재라인 위치 중간으로...
                  if Length(TQRLabel(Components[i]).Caption) > 8 then
                  begin
                     //if Length(TQRLabel(Components[i]).Caption) > 17 then
                     //   TQRLabel(Components[i]).Font.Size := 9;
                     TQRLabel(Components[i]).Top := 84;
                     TQRLabel(Components[i]).Height := 27;
                  end
                  else
                  begin
                     TQRLabel(Components[i]).Top := 90;
                     TQRLabel(Components[i]).Height := 13;
                  end;
               end;
            end;
         end;
      end
         // 합의라인
      else
      begin

         if (TQRPrintable(Components[i]).Tag > fAList.Count + 6) then
            TQRPrintable(Components[i]).Enabled := False
         else
         begin
            TQRPrintable(Components[i]).Enabled := True;
            if (TQRPrintable(Components[i]).Tag > 6) then
            begin
               if Components[i].ClassName = 'TQRLabel' then
                  TQRLabel(Components[i]).Caption := fAList.Strings[TQRPrintable(Components[i]).Tag - 7];
            end;
         end;
      end;
   end;

   // 첫번째 페이지에만 타이틀을 출력한다.
   if QuickRep1.PageNumber = 1 then
      PageHeaderBand1.Height := 183
   else
      PageHeaderBand1.Height := 0;
end;

procedure TGC3131R.QRLabel6Print(sender: TObject; var Value: string);
begin
   if GC3130S.CDSet1.Eof then
      Value := '끝.'
   else
      Value := '계속'
end;

procedure TGC3131R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   ChildBand1.Height := 0;
   D_Mony := 0;
   C_Mony := 0;
end;

procedure TGC3131R.ChildBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

procedure TGC3131R.QRDBText3Print(sender: TObject; var Value: string);
begin
   D_Mony := D_Mony + StrToCurr(GetNumber(Value));
end;

procedure TGC3131R.QRDBText4Print(sender: TObject; var Value: string);
begin
   C_Mony := C_Mony + StrToCurr(GetNumber(Value));
end;

procedure TGC3131R.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := Format('%m', [D_Mony]);
   D_Mony := 0;
end;

procedure TGC3131R.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := Format('%m', [C_Mony]);
   C_Mony := 0;
end;

procedure TGC3131R.DBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   // 첫장인 경우
   if QuickRep1.PageNumber = 1 then
   begin
      if QuickRep1.RecordNumber = 19 then
      begin
         if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
            ChildBand1.Height := 26;
      end;
   end
      // 첫장이 아닌 경우
   else
   begin
      // 레코드 건수가 28건인 경우
      if ((QuickRep1.RecordNumber - 19) mod 28) = 0 then
      begin
         ChildBand1.Height := 26;
         if QuickRep1.RecordNumber = QuickRep1.RecordCount then
            ChildBand1.Height := 26;
      end
         // 마지막 데이타인 경우
      else
         if QuickRep1.RecordNumber = QuickRep1.RecordCount then
         ChildBand1.Height := 26
      else
         ChildBand1.Height := 0;
   end;
end;

procedure TGC3131R.ChildBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if ChildBand1.Height = 26 then
   begin
      // 자료를 아직 다 출력하지 않은 경우에는 페이지를 넘긴다.
      if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
         QuickRep1.NewPage;
   end;
end;

procedure TGC3131R.qrlbl_slpnoPrint(sender: TObject; var Value: string);
begin
   Value := GC3130S.CDSet1.FieldByName('FIS_DTE').AsString + '-'
      + GC3130S.CDSet1.FieldByName('SLP_CD').AsString + '-'
      + GC3130S.CDSet1.FieldByName('SEQNO').AsString;
end;

procedure TGC3131R.QRDBText8Print(sender: TObject; var Value: string);
begin
   Value := '작성년월일 : ' + Value;
end;

end.
