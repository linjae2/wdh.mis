unit GC3200B2;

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
   GC3200T,
   Db,
   DBClient,
   QuickRpt,
   Qrctrls,
   StdCtrls,
   ExtCtrls;

type
   TGC3200R2 = class(TForm)
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      PageHeaderBand1: TQRBand;
      Label1: TLabel;
      QRShape1: TQRShape;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      qrlbl_hospi: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel6: TQRLabel;
      qrlbl_pre: TQRLabel;
      QRLabel2: TQRLabel;
      qrme_term: TQRMemo;
      qrlbl_title: TQRLabel;
      QRSubDetail1: TQRSubDetail;
      qrlbl_funds_nm: TQRLabel;
      qrlbl_pre_month: TQRLabel;
      qrlbl_cur_amt: TQRLabel;
      qrlbl_cur_month: TQRLabel;
      QRSubDetail2: TQRSubDetail;
      qrlbl_funds_nm2: TQRLabel;
      qrlbl_pre_month2: TQRLabel;
      qrlbl_cur_amt2: TQRLabel;
      qrlbl_cur_month2: TQRLabel;
      GroupFooterBand1: TQRBand;
      GroupFooterBand2: TQRBand;
      QRLabel3: TQRLabel;
      qrlbl_sum_pre1: TQRLabel;
      qrlbl_sum_curamt1: TQRLabel;
      qrlbl_sum_cur1: TQRLabel;
      QRLabel7: TQRLabel;
      qrlbl_sum_pre2: TQRLabel;
      qrlbl_sum_curamt2: TQRLabel;
      qrlbl_sum_cur2: TQRLabel;
      QRLabel5: TQRLabel;
      procedure QRSubDetail1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure QRSubDetail2NeedData(Sender: TObject; var MoreData: Boolean);
      procedure GroupFooterBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      iIdx: Integer;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3200R2: TGC3200R2;

implementation

{$R *.DFM}

procedure TGC3200R2.QRSubDetail1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   with GC3200S do
   begin
      if iIdx >= (sgd_mm1.RowCount - 1) then
      begin
         MoreData := False;
         iIdx := 0;
         Exit;
      end;
      MoreData := True;
      iIdx := iIdx + 1;

      qrlbl_funds_nm.Caption := sgd_mm1.Cells[1, iidx];
      qrlbl_pre_month.Caption := sgd_mm1.Cells[2, iidx];
      qrlbl_cur_amt.Caption := sgd_mm1.Cells[3, iidx];
      qrlbl_cur_month.Caption := sgd_mm1.Cells[4, iidx];
   end;
end;

procedure TGC3200R2.QRSubDetail2NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   with GC3200S do
   begin
      if iIdx >= (sgd_mm2.RowCount - 1) then
      begin
         MoreData := False;
         iIdx := 0;
         Exit;
      end;
      MoreData := True;
      iIdx := iIdx + 1;

      qrlbl_funds_nm2.Caption := sgd_mm2.Cells[1, iidx];
      qrlbl_pre_month2.Caption := sgd_mm2.Cells[2, iidx];
      qrlbl_cur_amt2.Caption := sgd_mm2.Cells[3, iidx];
      qrlbl_cur_month2.Caption := sgd_mm2.Cells[4, iidx];
   end;
end;

procedure TGC3200R2.GroupFooterBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   if Sender = GroupFooterBand2 then
   begin
      qrlbl_sum_pre2.Caption := GC3200S.panel9.Caption;
      qrlbl_sum_curamt2.Caption := GC3200S.panel10.Caption;
      qrlbl_sum_cur2.Caption := GC3200S.panel11.Caption;
   end
   else
   begin
      qrlbl_sum_pre1.Caption := GC3200S.panel4.Caption;
      qrlbl_sum_curamt1.Caption := GC3200S.panel4.Caption;
      qrlbl_sum_cur1.Caption := GC3200S.panel5.Caption;
   end;
end;

procedure TGC3200R2.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   iIdx := 0;
   qrlbl_title.Caption := '지출 현황';
   QuickRep1.NewPage;
end;

procedure TGC3200R2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   qrlbl_title.Caption := '수입현황';
   DetailBand1.Height := 0;
end;

end.
