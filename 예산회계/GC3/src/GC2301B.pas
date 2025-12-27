unit GC2301B;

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
   StdCtrls,
   ExtCtrls,
   GC2200T;

type
   TGC2301R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      qrlbl_title: TQRLabel;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      qrlbl_curr: TQRLabel;
      qrme_term: TQRMemo;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      DetailBand1: TQRBand;
      PageFooterBand1: TQRBand;
      qrlbl_acctnm: TQRLabel;
      qrlbl_pre1: TQRLabel;
      qrlbl_curr1: TQRLabel;
      qrlbl_curr2: TQRLabel;
      qrlbl_pre2: TQRLabel;
      qrlbl_dis: TQRLabel;
      qrlbl_add: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      QRShape2: TQRShape;
      qr_shape1: TQRShape;
      qr_shape2: TQRShape;
      QRShape7: TQRShape;
      QRShape5: TQRShape;
      QRShape6: TQRShape;
      QRShape8: TQRShape;
      QRShape9: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      qrlbl_pre: TQRLabel;
      QRLabel4: TQRLabel;
      qrlbl_hospi: TQRLabel;
      QRLabel15: TQRLabel;
    QRLabel1: TQRLabel;
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure qrlbl_curr1Print(sender: TObject; var Value: string);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure qrlbl_disPrint(sender: TObject; var Value: string);
//      procedure DetailBand1AfterPrint(Sender: TQRCustomBand; BandPrinted: Boolean);
   private
      rc: LongInt;
      vinY, vcd_plac,
         vacct_Bln, vmster_cd, vacct_cd,
         vacct_cdnm, vlevl, vpre1,
         vpre2, vcurr1, vcurr2,
         vadd, vdis: Variant;
      iIdx, iLevl: Integer;

      { Private declarations }
   public
      function MakeData(AKbn,
         ACurrYR, ACurrTMonth,
         ALevl, AHospi: string): LongInt;
      { Public declarations }
   end;

var
   GC2301R: TGC2301R;

implementation

uses
   mUtils,
   GCCommon,
   gca_p_21,
   GC2201T;

{$R *.DFM}

function TGC2301R.MakeData(AKbn,
   ACurrYR, ACurrTMonth,
   ALevl, AHospi: string): LongInt;
var
   ErrMsg: string;
begin
   (* 서버위치 : gca_p_21_c.pas *)
   rc := gca_p_selGCMDSUMT1(
      AKbn,
      ACurrYR,
      ACurrTMonth,
      ALevl,
      AHospi,
      vinY,
      vcd_plac,
      vacct_Bln,
      vmster_cd,
      vacct_cd,
      vacct_cdnm,
      vlevl,
      vpre1,
      vpre2,
      vcurr1,
      vcurr2,
      vadd,
      vdis);
   if rc <= 0 then
      MessageDlg('조회자료가 없습니다.' + ErrMsg + ' 오류번호:' + IntToStr(rc), mtWarning, [mbOK], 0);

   Result := rc;

end;

procedure TGC2301R.DetailBand1BeforePrint(Sender: TQRCustomBand; var PrintBand: Boolean);
var
   sAcctBln, sAcctNm: string;
   iSize: Integer;
begin
   sAcctBln := vAcct_bln[iIdx - 1];
   sAcctNm := vAcct_cdnm[iIdx - 1];
   if vinY[iIdx - 1] <> 'N' then
      iLevl := StrToIntDef(vLevl[iIdx - 1], 0);

   //관,항,목,세목에 따라 (2칸씩 안으로) 들여쓰기 한다.
   iSize := (iLevl - 1) * 2;
   qrlbl_acctnm.Caption := strPAD('', iSize, ' ', 'L') + sAcctNm;

   qr_shape1.Shape := qrsRightAndLeft;
   qr_shape2.Shape := qrsRightAndLeft;

   (* 상세식(세목이상조회)일때.. 출력계정이 관.항.목일경우 사각표시 *)
   if (StrToIntDef(vLevl[iIdx - 1], 0) <= 3) and
      ((GC2201S.combx_levl.ItemIndex + 3) > 3) then begin
      if (vpre2[iIdx - 1] <> '0') and
         (vpre2[iIdx - 1] <> '') then
         qr_shape1.Shape := qrsRectangle;
      if (vcurr2[iIdx - 1] <> '0') and
         (vcurr2[iIdx - 1] <> '') then
         qr_shape2.Shape := qrsRectangle;
   end;

   DetailBand1.Frame.DrawBottom := (rc = iIdx);

end;

procedure TGC2301R.FormCreate(Sender: TObject);
begin
   iIdx := 0;
end;

procedure TGC2301R.qrlbl_curr1Print(sender: TObject;
   var Value: string);
begin
   if Value = '0' then
      Value := ''
   else if Value <> '' then
      Value := FormatFloat('#,##0', To_Number(Value));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2301R.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   if iIdx >= rc then begin
      MoreData := False;
      iIdx := 0;
      Exit;
   end;

   MoreData := True;
   Inc(iIdx);

   qrlbl_acctnm.Caption := vacct_cdnm[iIdx - 1];
   qrlbl_pre1.Caption := vpre1[iIdx - 1];
   qrlbl_pre2.Caption := vpre2[iIdx - 1];
   qrlbl_curr1.Caption := vcurr1[iIdx - 1];
   qrlbl_curr2.Caption := vcurr2[iIdx - 1];
   qrlbl_add.Caption := vadd[iIdx - 1];
   qrlbl_dis.Caption := vdis[iIdx - 1];

end;

procedure TGC2301R.qrlbl_disPrint(sender: TObject; var Value: string);
begin
   if Value = '0' then
      Value := ''
   else
      Value := FormatFloat('#,##0', To_Number(Value));
end;

/////// 2007.06.20 (+)
//procedure TGC2301R.DetailBand1AfterPrint(Sender: TQRCustomBand;
//  BandPrinted: Boolean);
//begin
//   DetailBand1.Frame.DrawBottom := (not DetailBand1.Frame.DrawBottom and (QuickRep1.AvailableSpace < DetailBand1.Height* 3 + PageFooterBand1.Height))
//                                   or  (rc = iIdx + 1);;
//end;
//////////////////////////
end.

