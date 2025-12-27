unit GC2202B;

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
   Qrctrls,
   QuickRpt,
   ExtCtrls,
   GC2200T,
   StdCtrls;

type
   TGC2202R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      qrlbl_title: TQRLabel;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      qrlbl_curr1: TQRLabel;
      qrme_term: TQRMemo;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel5: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      QRLabel12: TQRLabel;
      DetailBand1: TQRBand;
      qrlbl_d_acctnm: TQRLabel;
      qrlbl_d_pre1: TQRLabel;
      qrlbl_d_curr1: TQRLabel;
      qrlbl_d_curr2: TQRLabel;
      qrlbl_d_pre2: TQRLabel;
      PageFooterBand1: TQRBand;
      qrlbl_c_curr1: TQRLabel;
      qrlbl_c_pre1: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      qrlbl_curr2: TQRLabel;
      qrlbl_c_pre2: TQRLabel;
      qrlbl_c_curr2: TQRLabel;
      qrlbl_pre1: TQRLabel;
      qrlbl_pre2: TQRLabel;
      qr_shape1: TQRShape;
      QRShape3: TQRShape;
      qr_shape2: TQRShape;
      qr_shape3: TQRShape;
      QRShape9: TQRShape;
      QRShape6: TQRShape;
      QRShape10: TQRShape;
      QRShape11: TQRShape;
      QRShape12: TQRShape;
      QRShape13: TQRShape;
      QRShape14: TQRShape;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRShape17: TQRShape;
      QRShape18: TQRShape;
      QRShape19: TQRShape;
      qr_shape4: TQRShape;
      qrlbl_c_acctnm: TQRLabel;
      QRLabel4: TQRLabel;
      qrlbl_hospi: TQRLabel;
      Label1: TLabel;
      QRLabel1: TQRLabel;
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure qrlbl_d_pre1Print(sender: TObject; var Value: string);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
   private
      { Private declarations }
      rc: LongInt;
      iIdx: Integer;
      vd_inY,
         vd_cd_plac,
         vd_acct_bln,
         vd_mster_cd,
         vd_acct_cd,
         vd_acct_cdnm,
         vd_levl,
         vd_pre1,
         vd_pre2,
         vd_curr1,
         vd_curr2,
         vd_add,
         vd_dis,
         vc_inY,
         vc_cd_plac,
         vc_acct_bln,
         vc_mster_cd,
         vc_acct_cd,
         vc_acct_cdnm,
         vc_levl,
         vc_pre1,
         vc_pre2,
         vc_curr1,
         vc_curr2,
         vc_add,
         vc_dis: variant;

   public
      function MakeData(AKbn,
         ACurrYR, ACurrTMonth,
         ALevl, AHospi: string): LongInt;

      { Public declarations }
   end;

var
   GC2202R: TGC2202R;

implementation

uses gca_p_20,
   GCCommon;

{$R *.DFM}

function TGC2202R.MakeData(AKbn,
   ACurrYR, ACurrTMonth,
   ALevl, AHospi: string): LongInt;

var
   oerrmsg: string;
begin

   (* 서버위치 ; gca_p_20_c.pas (gca_p_21.pc) *)
   rc := gca_p_selGCSSSMNT2(
      AKbn,
      ACurrYR,
      ACurrTMonth,
      ALevl,
      AHospi,
      vd_inY,
      vd_cd_plac,
      vd_acct_bln,
      vd_mster_cd,
      vd_acct_cd,
      vd_acct_cdnm,
      vd_levl,
      vd_pre1,
      vd_pre2,
      vd_curr1,
      vd_curr2,
      vd_add,
      vd_dis,
      vc_inY,
      vc_cd_plac,
      vc_acct_bln,
      vc_mster_cd,
      vc_acct_cd,
      vc_acct_cdnm,
      vc_levl,
      vc_pre1,
      vc_pre2,
      vc_curr1,
      vc_curr2,
      vc_add,
      vc_dis);

   if rc <= 0 then
      MessageDlg('조회자료가 없습니다.' + oerrmsg + ' 오류번호:' + IntToStr(rc), mtWarning, [mbOK], 0);
                                                              
   Result := rc;
end;

procedure TGC2202R.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   if iIdx >= rc then
   begin
      MoreData := False;
      iIdx := 0;
      Exit;
   end;

   MoreData := True;
   Inc(iIdx);

   qrlbl_d_acctnm.Caption := vd_acct_cdnm[iIdx - 1];
   qrlbl_d_pre1.Caption := vd_pre1[iIdx - 1];
   qrlbl_d_pre2.Caption := vd_pre2[iIdx - 1];
   qrlbl_d_curr1.Caption := vd_curr1[iIdx - 1];
   qrlbl_d_curr2.Caption := vd_curr2[iIdx - 1];
   qrlbl_c_acctnm.Caption := vc_acct_cdnm[iIdx - 1];
   qrlbl_c_pre1.Caption := vc_pre1[iIdx - 1];
   qrlbl_c_pre2.Caption := vc_pre2[iIdx - 1];
   qrlbl_c_curr1.Caption := vc_curr1[iIdx - 1];
   qrlbl_c_curr2.Caption := vc_curr2[iIdx - 1];

end;

procedure TGC2202R.qrlbl_d_pre1Print(sender: TObject; var Value: string);
begin
   if Value = '0' then
      Value := ''
   else
      if Value <> '' then
      Value := FormatFloat('#,##0', To_Number(Value));
   Value := Replace(Value, '-', '△');
end;

procedure TGC2202R.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   qr_shape1.Shape := qrsRightAndLeft;
   qr_shape2.Shape := qrsRightAndLeft;
   qr_shape3.Shape := qrsRightAndLeft;
   qr_shape4.Shape := qrsRightAndLeft;

   (* 상세식(세목이상조회)일때.. 출력계정이 관.항.목일경우 사각표시 *)
   if ((GC2200S.combx_levl.ItemIndex + 3) > 3) and
      (StrToIntDef(vd_Levl[iIdx - 1], 0) <= 3) then
   begin
      if (vd_pre2[iIdx - 1] <> '0') and (vd_pre2[iIdx - 1] <> '') then
         qr_shape1.Shape := qrsRectangle;
      if (vd_curr2[iIdx - 1] <> '0') and (vd_curr2[iIdx - 1] <> '') then
         qr_shape2.Shape := qrsRectangle;
   end;

   if ((GC2200S.combx_levl.ItemIndex + 3) > 3) and
      (StrToIntDef(vc_Levl[iIdx - 1], 0) <= 3) then
   begin
      if (vc_pre2[iIdx - 1] <> '0') and (vc_pre2[iIdx - 1] <> '') then
         qr_shape3.Shape := qrsRectangle;
      if (vc_curr2[iIdx - 1] <> '0') and (vc_curr2[iIdx - 1] <> '') then
         qr_shape4.Shape := qrsRectangle;
   end;

   DetailBand1.Frame.DrawBottom := (rc = iIdx);
end;

end.
