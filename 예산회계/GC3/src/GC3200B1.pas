unit GC3200B1;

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
   StdCtrls,
   ExtCtrls,
   GC3200T;

type
   TGC3200R1 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeader1: TQRBand;
      qrlbl_title: TQRLabel;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel4: TQRLabel;
      qrlbl_hospi: TQRLabel;
      qrme_term: TQRMemo;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRShape16: TQRShape;
      QRSysData2: TQRSysData;
      QRSysData1: TQRSysData;
      DetailBand1: TQRBand;
      QRSubDetail1: TQRSubDetail;
      QRShape28: TQRShape;
      QRShape29: TQRShape;
      QRShape30: TQRShape;
      qrlbl_fund_nm: TQRLabel;
      qrlbl_pretot: TQRLabel;
      qrlbl_dsum: TQRLabel;
      qrlbl_csum: TQRLabel;
      qrlbl_currtot: TQRLabel;
      QRShape31: TQRShape;
      GroupFooterBand1: TQRBand;
      QRShape34: TQRShape;
      QRShape35: TQRShape;
      QRLabel23: TQRLabel;
      qrlbl_totpre: TQRLabel;
      qrlbl_totdsum: TQRLabel;
      qrlbl_totcsum: TQRLabel;
      qrlbl_totcurr: TQRLabel;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRSubDetail2: TQRSubDetail;
      GroupFooterBand2: TQRBand;
      GroupHeaderBand2: TQRBand;
      QRShape43: TQRShape;
      QRShape44: TQRShape;
      QRShape45: TQRShape;
      QRLabel27: TQRLabel;
      qrlbl_totpre2: TQRLabel;
      qrlbl_totdsum2: TQRLabel;
      qrlbl_totcsum2: TQRLabel;
      qrlbl_totcurr2: TQRLabel;
      QRShape42: TQRShape;
      QRShape38: TQRShape;
      QRShape39: TQRShape;
      QRShape40: TQRShape;
      QRShape41: TQRShape;
      qrlbl_fund_nm2: TQRLabel;
      qrlbl_svgnm2: TQRLabel;
      qrlbl_pretot2: TQRLabel;
      qrlbl_currtot2: TQRLabel;
      qrlbl_cash_c: TQRLabel;
      qrlbl_cash_d: TQRLabel;
      qrlbl_trans_d: TQRLabel;
      qrlbl_trans_c: TQRLabel;
      QRShape32: TQRShape;
      QRShape33: TQRShape;
      QRShape46: TQRShape;
      QRShape47: TQRShape;
      QRLabel28: TQRLabel;
      QRLabel29: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      QRShape48: TQRShape;
      QRShape27: TQRShape;
      QRShape49: TQRShape;
      QRShape50: TQRShape;
      QRShape51: TQRShape;
      QRShape10: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRLabel5: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      qrlbl_kbn2: TLabel;
      qrlbl_kbn1: TLabel;
      QRLabel17: TQRLabel;
      QRShape18: TQRShape;
      QRShape14: TQRShape;
      QRShape11: TQRShape;
      QRShape15: TQRShape;
      QRShape17: TQRShape;
      ChildBand1: TQRChildBand;
      QRShape4: TQRShape;
      QRLcom_7: TQRLabel;
      QRShape3: TQRShape;
      QRLcom_6: TQRLabel;
      QRShape2: TQRShape;
      QRLcom_5: TQRLabel;
      QRScom_7: TQRShape;
      QRLcom_4: TQRLabel;
      QRScom_8: TQRShape;
      QRShape23: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRShape5: TQRShape;
      QRLabel2: TQRLabel;
      QRShape6: TQRShape;
      QRLabel1: TQRLabel;
      procedure QRSubDetail2NeedData(Sender: TObject; var MoreData: Boolean);
      procedure QRSubDetail1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure GroupFooterBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure GroupFooterBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure PageHeader1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRSubDetail2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrlbl_hospiPrint(sender: TObject; var Value: string);
   private
      { Private declarations }
      iidx: integer;
      procedure EnabledTF(bTF: Boolean);
      //    function  AAA;
   public
      { Public declarations }
   end;

var
   GC3200R1: TGC3200R1;

implementation

{$R *.DFM}

procedure TGC3200R1.QRSubDetail2NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   with GC3200S do
   begin
      if iIdx > (sgd_data4.RowCount - 3) then
      begin
         MoreData := False;
         iIdx := 0;
         Exit;
      end
      else
      begin
         MoreData := True;
         (* GC3200S의 그리드에 내용을 읽어서 수입/대체에 대해서 출력 *)
         iIdx := iIdx + 2;
         qrlbl_fund_nm2.Caption := sgd_data4.Cells[1, iIdx - 1];
         qrlbl_svgnm2.Caption := sgd_data4.Cells[2, iIdx - 1];
         qrlbl_pretot2.Caption := sgd_data4.Cells[4, iIdx - 1];
         qrlbl_cash_d.Caption := sgd_data4.Cells[5, iIdx - 1];
         qrlbl_cash_c.Caption := sgd_data4.Cells[6, iIdx - 1];
         qrlbl_trans_d.Caption := sgd_data4.Cells[5, iIdx];
         qrlbl_trans_c.Caption := sgd_data4.Cells[6, iIdx];
         qrlbl_currtot2.Caption := sgd_data4.Cells[7, iIdx - 1];

      end;
   end;

end;

procedure TGC3200R1.QRSubDetail1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   with GC3200S do
   begin
      if iIdx >= (sgd_data1.RowCount - 1) then
      begin
         MoreData := False;
         iIdx := 0;
         Exit;
      end
      else
      begin
         Inc(iIdx);
         MoreData := True;
         qrlbl_fund_nm.Caption := '';
         qrlbl_pretot.Caption := '';
         qrlbl_dsum.Caption := '';
         qrlbl_csum.Caption := '';
         qrlbl_currtot.Caption := '';

         qrlbl_fund_nm.Caption := sgd_data1.Cells[1, iIdx];
         qrlbl_pretot.Caption := sgd_data1.Cells[2, iIdx];
         qrlbl_dsum.Caption := sgd_data1.Cells[3, iIdx];
         qrlbl_csum.Caption := sgd_data1.Cells[4, iIdx];
         qrlbl_currtot.Caption := sgd_data1.Cells[5, iIdx];
      end;
   end;

end;

procedure TGC3200R1.GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   with GC3200S do
   begin
      qrlbl_totpre.Caption := pn_pre_totsum.Caption;
      qrlbl_totdsum.Caption := pn_dsum.Caption;
      qrlbl_totcsum.Caption := pn_csum.Caption;
      qrlbl_totcurr.Caption := pn_curr_totsum.Caption;
   end;
end;

procedure TGC3200R1.GroupFooterBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   with GC3200S do
   begin
      qrlbl_totpre2.Caption := pn_pre_totsum.Caption;
      qrlbl_totdsum2.Caption := pn_dsum.Caption;
      qrlbl_totcsum2.Caption := pn_csum.Caption;
      qrlbl_totcurr2.Caption := pn_curr_totsum.Caption;
   end;
end;

procedure TGC3200R1.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   {  PageHeader1.Height := 168;
     PageHeader2.Height := 0;
     DetailBand1.Height := 0;  }
   EnabledTF(True);
end;

procedure TGC3200R1.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   {
     PageHeader1.Height := 0;
     PageHeader2.Height := 168;
   }
end;

procedure TGC3200R1.GroupFooterBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   {
     PageHeader1.Enabled := True;
     PageHeader2.Enabled := False;
   }
   EnabledTF(True);
end;

procedure TGC3200R1.FormCreate(Sender: TObject);
begin
   {
     PageHeader1.Height := 168;
     PageHeader2.Height := 0;
   }
   DetailBand1.Height := 0;
end;

procedure TGC3200R1.EnabledTF(bTF: Boolean);
var
   i: Integer;
begin
   for i := 0 to (ComponentCount - 1) do
   begin
      if (TQRPrintable(Components[i]).Tag = 0) then
         Continue;

      if (TQRLabel(Components[i]).Tag = 10) then
         TQRLabel(Components[i]).Enabled := bTF
      else
         TQRLabel(Components[i]).Enabled := not (bTF);

      if (TQRShape(Components[i]).Tag = 10) then
         TQRShape(Components[i]).Enabled := bTF
      else
         TQRShape(Components[i]).Enabled := not (bTF);
   end;
end;

procedure TGC3200R1.PageHeader1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   EnabledTF(False);
end;

procedure TGC3200R1.QRSubDetail2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   with GC3200S do
   begin
      (* GC3200S의 그리드에 내용을 읽어서 수입/대체에 대해서 출력 *)
      iIdx := iIdx + 2;
      qrlbl_fund_nm2.Caption := sgd_data3.Cells[1, iIdx - 1];
      qrlbl_svgnm2.Caption := sgd_data3.Cells[2, iIdx - 1];
      qrlbl_pretot2.Caption := sgd_data3.Cells[4, iIdx - 1];
      qrlbl_cash_d.Caption := sgd_data3.Cells[5, iIdx - 1];
      qrlbl_cash_c.Caption := sgd_data3.Cells[6, iIdx - 1];
      qrlbl_trans_d.Caption := sgd_data3.Cells[5, iIdx];
      qrlbl_trans_c.Caption := sgd_data3.Cells[6, iIdx];
      qrlbl_currtot2.Caption := sgd_data3.Cells[7, iIdx - 1];

   end;
end;

procedure TGC3200R1.qrlbl_hospiPrint(sender: TObject; var Value: string);
begin
   if Value = '' then
      Value := '전체';
end;

end.
