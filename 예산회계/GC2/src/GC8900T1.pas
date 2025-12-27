unit GC8900T1;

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
   quickrpt,
   Qrctrls,
   Db, GIFImage, jpeg;

type
   TGC8900S1 = class(TForm)
      QuickRep1: TQuickRep;
      DBand1: TQRBand;
      QRShape35: TQRShape;
      QRShape34: TQRShape;
      QRDBText3: TQRDBText;
      QRDBText2: TQRDBText;
      QRShape46: TQRShape;
      QRDBText1: TQRDBText;
      QRShape47: TQRShape;
      QRDBText4: TQRDBText;
      SBand1: TQRBand;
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
      ChildBand2: TQRChildBand;
      QRBand1: TQRBand;
      qrs_total: TQRShape;
      qrl_total: TQRLabel;
      qrs_Dtotal: TQRShape;
      qrs_Ctotal: TQRShape;
      QRl_DrSum: TQRLabel;
      QRl_CrSum: TQRLabel;
      QRLabel6: TQRLabel;
      QRShape6: TQRShape;
      QRShape7: TQRShape;
      QRLabel11: TQRLabel;
      QRl_SheetNo: TQRLabel;
      PAGE: TQRLabel;
      QRShape10: TQRShape;
      QRDBText6: TQRDBText;
      QRDBText9: TQRDBText;
      QRA_2: TQRShape;
      QRShape15: TQRShape;
      QRLabel4: TQRLabel;
      QRA_1: TQRShape;
      QRShape17: TQRShape;
      QRLabel12: TQRLabel;
      QRS_1: TQRShape;
      Qrl_1: TQRLabel;
      QRB_1: TQRShape;
      ChildBand1: TQRChildBand;
      QRS_SubTot: TQRShape;
      QRS_CTot: TQRShape;
      QRS_DTot: TQRShape;
      qrl_SubTot: TQRLabel;
      QRExpr3: TQRExpr;
      QRExpr4: TQRExpr;
      ChildBand3: TQRChildBand;
      QRLabel1: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRl_VendorNm: TQRLabel;
      QRLabel10: TQRLabel;
      QRl_Dept: TQRLabel;
      QRl_Mony: TQRLabel;
      QRl_Title: TQRLabel;
      QRl_Name: TQRLabel;
      QRLabel29: TQRLabel;
      QRShape1: TQRShape;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      QRLabel13: TQRLabel;
      QRL_Dte: TQRLabel;
      QRShape41: TQRShape;
      QRLabel24: TQRLabel;
      QRShape45: TQRShape;
      QRLabel25: TQRLabel;
      QRShape44: TQRShape;
      QRShape5: TQRShape;
      QRLabel22: TQRLabel;
      QRLgejng: TQRLabel;
      QRLabel3: TQRLabel;
      qrl_Hospi: TQRLabel;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRLabel9: TQRLabel;
      QRLabel14: TQRLabel;
      QRL_GAEYAK: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRL_InDte: TQRLabel;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape16: TQRShape;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      QRL_Kjung: TQRLabel;
      QRL_Banhan: TQRLabel;
      QRL_Jjung: TQRLabel;
      QRL_Chung: TQRLabel;
      QRLabel21: TQRLabel;
      QRSysData1: TQRSysData;
    QRImage1: TQRImage;
      procedure ChildBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRDBText3Print(sender: TObject; var Value: string);
      procedure QRDBText4Print(sender: TObject; var Value: string);
      procedure QRExpr3Print(sender: TObject; var Value: string);
      procedure QRExpr2Print(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure DBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure ChildBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRDBText2Print(sender: TObject; var Value: string);
      procedure QRDBText6Print(sender: TObject; var Value: string);
   private
      D_Mony, C_Mony: Currency;
   public
      fLIST, fAList: TStringList;
   end;

var
   GC8900S1: TGC8900S1;

implementation

uses GCCMNDMT,
   GC8900T,
   GCCommon;

{$R *.DFM}

// 소계를 0롤 한다.

procedure TGC8900S1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   ChildBand1.Height := 0;
   D_Mony := 0;
   C_Mony := 0;

end;

// 페이지출력

procedure TGC8900S1.ChildBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PAGE.Caption := '- ' + IntToStr(QuickRep1.PageNumber) + ' -';
end;

// 차변금액계산

procedure TGC8900S1.QRDBText3Print(sender: TObject; var Value: string);
begin
   D_Mony := D_Mony + StrToCurr(GetNumber(Value));
end;

// 대변금액계산

procedure TGC8900S1.QRDBText4Print(sender: TObject; var Value: string);
begin
   C_Mony := C_Mony + StrToCurr(GetNumber(Value));
end;

// 차변소계금액

procedure TGC8900S1.QRExpr3Print(sender: TObject; var Value: string);
begin
   Value := Format('%m', [D_Mony]);
   D_Mony := 0;
end;

// 대변소계금액

procedure TGC8900S1.QRExpr2Print(sender: TObject; var Value: string);
begin
   Value := Format('%m', [C_Mony]);
   C_Mony := 0;
end;

// 결재라인을 체크한다.

procedure TGC8900S1.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   i, j: Integer;
begin
   J := 0;
   for i := 0 to ComponentCount - 1 do
   begin
      if Components[i].GetParentComponent <> TQRBand(PageHeaderBand1) then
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
                  TQRLabel(Components[i]).Font.Size := 10;

                  // 결재라인 위치 중간으로...
                  if Length(TQRLabel(Components[i]).Caption) > 8 then
                  begin
                     if Length(TQRLabel(Components[i]).Caption) > 17 then
                        TQRLabel(Components[i]).Font.Size := 9;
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

// 디테일 데이타를 출력한 후 <소계부분>을 처리.

procedure TGC8900S1.DBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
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

// 소계출력 처리

procedure TGC8900S1.ChildBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   if ChildBand1.Height = 26 then
   begin
      // 자료를 아직 다 출력하지 않은 경우에는 페이지를 넘긴다.
      if QuickRep1.RecordNumber <> QuickRep1.RecordCount then
         QuickRep1.NewPage;
   end;
end;

procedure TGC8900S1.QRDBText2Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
   Value := Copy(Value, 1, 33);
end;

procedure TGC8900S1.QRDBText6Print(sender: TObject; var Value: string);
begin
   // 최대칸수만큼 글자수를 보여주기 위함 (2005-01-21)
   Value := Copy(Value, 1, 17);
end;

end.

