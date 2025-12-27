unit GC5910T1;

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
   quickrpt,
   StdCtrls,
   ExtCtrls,
   GC5910T;

type
   TGC5910S1 = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      qrlbl_currTitle: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      DetailBand1: TQRBand;
      qrlbl_acctnm: TQRLabel;
      qrlbl_pre: TQRLabel;
      qrlbl_curr_pre: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRShape2: TQRShape;
      QRShape5: TQRShape;
      QRShape8: TQRShape;
      QRShape10: TQRShape;
      QRLabel8: TQRLabel;
      qrlbl_preTitle: TQRLabel;
      QRShape3: TQRShape;
      QRShape4: TQRShape;
      PageFooterBand1: TQRBand;
      QRSysData3: TQRSysData;
      QRLabel45: TQRLabel;
      QRSysData1: TQRSysData;
      procedure qrlbl_curr_prePrint(sender: TObject; var Value: string);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure PageHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      iIdx: Integer;
   public
      { Public declarations }
   end;

var
   GC5910S1: TGC5910S1;

implementation

uses mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC5910S1.qrlbl_curr_prePrint(sender: TObject; var Value: string);
begin
   if Value = '0' then
      Value := ''
   else
      if Value <> '' then
      Value := FormatFloat('#,##0;△#,##0', To_Number(Value));
   //  Value := Replace(Value, '-', '△');
end;

procedure TGC5910S1.QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
begin
   with GC5910S.sgd_List do
   begin
      if iIdx >= (Rowcount - 1) then
      begin
         MoreData := False;
         iIdx := 0;
         Exit;
      end;
      MoreData := True;
      Inc(iIdx);
   end;
end;

procedure TGC5910S1.QuickRep1BeforePrint(Sender: TCustomQuickRep; var PrintReport: Boolean);
begin
   iIdx := 0;
end;

procedure TGC5910S1.PageHeaderBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
begin
   //  qrlbl_title.Caption := '추정' + Copy(GC5910S.combx_Kbn.Text, 3, 30);
   Self.QuickRep1.ReportTitle := '추정' + Copy(GC5910S.combx_Kbn.Text, 3, 30);
   qrlbl_preTitle.Caption := IntToStr(StrToInt(GC5910S.ed_YR.Text) - 1) + ' 예산';
   qrlbl_currTitle.Caption := GC5910S.ed_YR.Text + ' 예산';
end;

procedure TGC5910S1.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   iLevl: Integer;
begin
   with GC5910S.sgd_List do
   begin
      iLevl := StrToInt(Cells[5, iIdx]);
      DetailBand1.Frame.DrawBottom := (iIdx = (Rowcount - 1));

      (* 손익계산서 '관,항(levl<=2)'에는 박스표시,
         대차대조표 '자산구분,관(levl<=1)'에는 박스표시 *)
      if ((Copy(GC5910S.combx_Kbn.Text, 1, 2) = 'BS') and (iLevl <= 1)) or
         ((Copy(GC5910S.combx_Kbn.Text, 1, 2) = 'PL') and (iLevl <= 2)) then
         DetailBand1.Color := $00DADADA
      else
         DetailBand1.Color := clWhite;

      qrlbl_acctnm.Color := DetailBand1.Color;
      qrlbl_pre.Color := DetailBand1.Color;
      qrlbl_Curr.Color := DetailBand1.Color;
      qrlbl_curr_pre.Color := DetailBand1.Color;
      qrlbl_acctnm.Caption := Cells[1, iIdx];
      qrlbl_pre.Caption := Cells[2, iIdx];
      qrlbl_Curr.Caption := Cells[3, iIdx];
      qrlbl_curr_pre.Caption := Cells[4, iIdx];
   end;
end;

end.
