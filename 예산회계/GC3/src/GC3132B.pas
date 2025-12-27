unit GC3132B;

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
   QuickRpt,
   ExtCtrls,
   Mask,
   MaskUtils,
   ADODB;

type
   TGC3132R = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      PageFooterBand1: TQRBand;
      ChildBand1: TQRChildBand;
      QRLabel24: TQRLabel;
      QRShape1: TQRShape;
      QRShape8: TQRShape;
      qrlbl_slpno2: TQRLabel;
      QRShape15: TQRShape;
      QRDBText2: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRShape19: TQRShape;
      QRDBText3: TQRDBText;
      QRShape18: TQRShape;
      QRShape7: TQRShape;
      SummaryBand1: TQRBand;
      QRShape16: TQRShape;
      QRShape24: TQRShape;
      QRLabel13: TQRLabel;
      QRShape11: TQRShape;
      qrlbl_DSum: TQRLabel;
      qrlbl_CSum: TQRLabel;
      QRLabel15: TQRLabel;
      qrlbl_gubun: TQRLabel;
      QRLabel14: TQRLabel;
      qrlbl_slp_no: TQRExpr;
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
      QRShape2: TQRShape;
      QRLabel4: TQRLabel;
      QRA_1: TQRShape;
      QRShape17: TQRShape;
      QRLabel12: TQRLabel;
      QRS_1: TQRShape;
      Qrl_1: TQRLabel;
      QRB_1: TQRShape;
      ChildBand2: TQRChildBand;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      qrlbl_koramt: TQRLabel;
      qrlbl_bank: TQRLabel;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      qrlbl_comments: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      qrlbl_dept: TQRLabel;
      QRShape13: TQRShape;
      qrlbl_hospi: TQRLabel;
      QRShape14: TQRShape;
      QRLabel11: TQRLabel;
      QRShape9: TQRShape;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRShape10: TQRShape;
      QRShape12: TQRShape;
      qrbl_FISDTE: TQRLabel;
      procedure qrlbl_commentsPrint(sender: TObject; var Value: string);
      procedure qrlbl_bankPrint(sender: TObject; var Value: string);
      procedure qrlbl_slp_noPrint(sender: TObject; var Value: string);
      procedure qrlbl_DSumPrint(sender: TObject; var Value: string);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }
   public
      gf_slpno: string;
      { Public declarations }
      fLIST, fAList: TStringList;
   end;

var
   GC3132R: TGC3132R;

implementation

uses GCCommon,
   GCCmnDMT,
   GC3132T;

{$R *.DFM}

procedure TGC3132R.qrlbl_commentsPrint(sender: TObject; var Value: string);
begin
   Value := GC3132S.ed_comments.Text;
end;

procedure TGC3132R.qrlbl_bankPrint(sender: TObject; var Value: string);
begin
   Value := GC3132S.ed_vendor.Text;
end;

procedure TGC3132R.qrlbl_slp_noPrint(sender: TObject; var Value: string);
var
   ILp, iCnt: Integer;
   sList: string;
begin
   sList := '';
   iCnt := 0;
   iLp := 0;

   Value := GC3132S.sgd_Data.Cells[1, 1] + '-' +
      GC3132S.sgd_Data.Cells[2, 1] + '-';

   with GC3132S.sgd_Data do
   begin
      for iLp := 1 to RowCount - 1 do
      begin
         if Cells[6, iLp] = 'Y' then
         begin
            icnt := icnt + 1;
            if sList = '' then
               sList := sList + Cells[3, iLp]
            else
               sList := sList + ', ' + Cells[3, iLp];
         end;
      end;

      if icnt = RowCount - 1 then
         Value := Value +
            GC3132S.sgd_Data.Cells[3, 1] + '~' +
            GC3132S.sgd_Data.Cells[3, GC3132S.sgd_Data.Rowcount - 1]
      else
         Value := Value + sList;
   end;
   gf_slpno := Value;
end;

procedure TGC3132R.qrlbl_DSumPrint(sender: TObject; var Value: string);
begin
   if Value <> '' then
      Value := '\' + FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC3132R.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC3132R.PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   i, j: Integer;
begin
   for i := 0 to ComponentCount - 1 do
   begin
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
                  // 결재라인 위치 중간으로...
                  if Length(TQRLabel(Components[i]).Caption) > 8 then
                  begin
                     TQRLabel(Components[i]).Top := 84;
                     TQRLabel(Components[i]).Height := 27;
                  end
                  else
                  begin
                     TQRLabel(Components[i]).Top := 89;
                     TQRLabel(Components[i]).Height := 14;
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

end.
