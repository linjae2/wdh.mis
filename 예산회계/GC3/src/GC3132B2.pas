unit GC3132B2;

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
   ADODB;

type
   TGC3132R2 = class(TForm)
      QuickRep1: TQuickRep;
      PageFooterBand1: TQRBand;
      DetailBand1: TQRBand;
      QRShape1: TQRShape;
      QRShape8: TQRShape;
      QRLabel14: TQRLabel;
      ChildBand1: TQRChildBand;
      QRLabel24: TQRLabel;
      QRSubDetail1: TQRSubDetail;
      QRShape13: TQRShape;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      qrdbtxt_DMony: TQRDBText;
      qrdbtxt_CMony: TQRDBText;
      QRShape19: TQRShape;
      QRShape21: TQRShape;
      QRShape18: TQRShape;
      QRDBText3: TQRDBText;
      QRDBText7: TQRDBText;
      GroupFooterBand1: TQRBand;
      GroupHeaderBand1: TQRBand;
      QRShape11: TQRShape;
      qrlbl_gubun: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel8: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel10: TQRLabel;
      qrlbl_koramt: TQRLabel;
      qrlbl_bank: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel20: TQRLabel;
      QRShape20: TQRShape;
      QRDBText12: TQRDBText;
      QRShape15: TQRShape;
      QRShape16: TQRShape;
      QRDBText13: TQRDBText;
      QRShape14: TQRShape;
      QRShape35: TQRShape;
      QRShape36: TQRShape;
      QRShape37: TQRShape;
      QRExpr6: TQRExpr;
      QRLabel5: TQRLabel;
      QRDBText6: TQRDBText;
      QRShape7: TQRShape;
      QRShape22: TQRShape;
      QRShape24: TQRShape;
      QRShape25: TQRShape;
      QRLabel13: TQRLabel;
      qrex_DSum: TQRExpr;
      qrex_CSum: TQRExpr;
      qrlbl_continue: TQRLabel;
      qrlbl_bil_no: TQRLabel;
      qrlbl_slpno: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel11: TQRLabel;
      QRDBText8: TQRDBText;
      CDSet1: TADOQuery;
      CDSet1FIS_DTE: TStringField;
      CDSet1SLP_CD: TStringField;
      CDSet1SEQNO: TStringField;
      CDSet1ROWNO: TIntegerField;
      CDSet1ACCT_CD: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1FUNDS_CD: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1SLP_ACT_CD: TStringField;
      CDSet1SDTE: TStringField;
      CDSet1EDTE: TStringField;
      CDSet1COMMENTS: TStringField;
      CDSet1SVG_TRS_CD: TStringField;
      CDSet1MGTITEM1: TStringField;
      CDSet1ACC_FUNDS_KND_CD: TStringField;
      CDSet1ACC_ACCT_CD: TStringField;
      CDSet1ACC_SVG_CD: TStringField;
      CDSet1ACC_BANK_CD: TStringField;
      CDSet1ACC_SEQNO: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1acct_cdnm_lk: TStringField;
      CDSet1svg_trs_cdnm_lk: TStringField;
      CDSet1hospi_nm_lk: TStringField;
      CDSet1acc_funds_kndnm_lk: TStringField;
      CDSet1acc_svg_nm_lk: TStringField;
      CDSet1acc_banknm_lk: TStringField;
      CDSet1dept_nm_lk: TStringField;
      procedure qrlbl_continuePrint(sender: TObject; var Value: string);
      procedure qrdbtxt_DMonyPrint(sender: TObject; var Value: string);
      procedure QRDBText9Print(sender: TObject; var Value: string);
      procedure QRDBText10Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure qrex_DSumPrint(sender: TObject; var Value: string);
      procedure QRDBText7Print(sender: TObject; var Value: string);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure GroupHeaderBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRSubDetail1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrlbl_slpnoPrint(sender: TObject; var Value: string);
      procedure QRDBText8Print(sender: TObject; var Value: string);
      procedure QRSysData1Print(sender: TObject; var Value: string);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      fI_idx: Integer;
      fi_DSum, fi_CSum: Double;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC3132R2: TGC3132R2;

implementation

uses GCCMNDMT,
   GCCommon,
   mUtils,
   GC3132B,
   GC3132T;

{$R *.DFM}

procedure TGC3132R2.qrlbl_continuePrint(sender: TObject; var Value: string);
begin
   Value := '끝.';
   {  if CDSet1.Eof then Value := '끝'
     else  Value := '계속'  }
end;

procedure TGC3132R2.qrdbtxt_DMonyPrint(sender: TObject; var Value: string);
begin
   if Value = '' then
      Exit;

   if Sender = qrdbtxt_DMony then
      fi_DSum := fi_DSum + To_Number(Value)
   else
      fi_CSum := fi_CSum + To_Number(Value);

   Value := '\' + FormatFloat('#,##0', To_Number(Value));
end;

procedure TGC3132R2.QRDBText9Print(sender: TObject; var Value: string);
begin
   Value := Value + '-';
end;

procedure TGC3132R2.QRDBText10Print(sender: TObject; var Value: string);
begin
   Value := Value + '-';
end;

procedure TGC3132R2.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := CDSet1.FieldByName('FIS_DTE').AsString + '-' + CDSet1.FieldByName('SLP_CD').AsString + '-' + CDSet1.FieldByName('SEQNO').AsString;
   qrlbl_slpno.Caption := Value;
end;

procedure TGC3132R2.qrex_DSumPrint(sender: TObject; var Value: string);
begin
   if Sender = qrex_DSum then
      Value := '\' + FormatFloat('#,##0', fi_DSum)
   else
      Value := '\' + FormatFloat('#,##0', fi_CSum);
end;

procedure TGC3132R2.QRDBText7Print(sender: TObject; var Value: string);
begin
   (* 자체자금이 아닐 경우만 출력 *)
   if CDSet1.FieldByName('ACC_FUNDS_KND_CD').AsString = '1' then
      Value := ''
   else
      Value := '(' + Value + ')';
end;

procedure TGC3132R2.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
var
   sBnkNm: string;
   iTrsAmt: Double;
begin
   iTrsAmt := 0;

   CDSet1.Close;
   fi_idx := fi_idx + 1;

   if GC3132S.sgd_Data.Cells[6, fi_idx] = 'N' then
   begin
      PrintBand := False;
      Exit;
   end;

   (* 첫번째 페이지 아니면 찍기전 페이지 넘김 *)
 //  if fi_Idx > 1 then QuickRep1.NewPage;

   qrlbl_bil_no.Caption := GC3132S.sgd_Data.Cells[3, fi_idx];
   qrlbl_Gubun.Caption := GC3132S.ComboBox1.Text + '결의내역';

   with CDSet1 do
   begin
      Close;
      Parameters.ParamByName('i_FIS_DTE').Value := FormatDateTime('YYYYMMDD', GC3132S.dtp_fisdte.Date);
      Parameters.ParamByName('i_SLP_CD').Value := '7';
      Parameters.ParamByName('i_FROM_SEQNO').Value := qrlbl_bil_no.Caption;
      Parameters.ParamByName('i_TO_SEQNO').Value := qrlbl_bil_no.Caption;
      Open;
   end;

   CDSet1.DisableControls;
   qrlbl_bank.Caption := '';
   sBnkNm := '';

   if not CDSet1.EOF then
   begin
      CDSet1.First;

      while not (CDSet1.Eof) do
      begin
         iTrsAmt := iTrsAmt + To_Number(CDSet1.FieldByName('d_mony').Value);

         (* 예치기관 하나이상일때만 XXX은행 외 로 표시 *)
         if (CDSet1.FieldByName('acc_banknm_lk').AsString <> sBnkNm) then
         begin
            if sBnkNm <> '' then
               qrlbl_bank.Caption := sBnkNm + '외 '
            else
            begin
               sBnkNm := CDSet1.FieldByName('acc_banknm_lk').AsString;
               qrlbl_bank.Caption := sBnkNm;
            end;
         end;

         CDSet1.Next;
      end;

      CDSet1.EnableControls;
      qrlbl_KorAmt.Caption := FormatFloat('#,##0', iTrsAmt);
      qrlbl_KorAmt.Caption := '金' + To_KorNumber(To_number(qrlbl_KorAmt.Caption)) + '원정(￦' + qrlbl_KorAmt.Caption + ')';
   end;
end;

procedure TGC3132R2.QuickRep1NeedData(Sender: TObject;
   var MoreData: Boolean);
begin
   MoreData := not (fi_idx >= (GC3132S.sgd_Data.RowCount - 1));

   if MoreData = False then
   begin
      fi_idx := 0;
      fi_DSum := 0;
      fi_CSum := 0;
   end;
end;

procedure TGC3132R2.GroupFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := CDSet1.Active;
end;

procedure TGC3132R2.GroupFooterBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   fi_DSum := 0;
   fi_CSum := 0;
end;

procedure TGC3132R2.GroupHeaderBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := CDSet1.Active;
end;

procedure TGC3132R2.QRSubDetail1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   PrintBand := CDSet1.Active;
end;

procedure TGC3132R2.qrlbl_slpnoPrint(sender: TObject; var Value: string);
begin
   if QuickRep1.pagenumber = 1 then
      Value := GC3132R.gf_slpno;
end;

procedure TGC3132R2.QRDBText8Print(sender: TObject; var Value: string);
begin
   Value := '작성년월일 : ' + FormatMaskText('####-##-##;0;', Value);
end;

procedure TGC3132R2.QRSysData1Print(sender: TObject; var Value: string);
begin
   Value := '-' + Value + '-';
end;

procedure TGC3132R2.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC3132R2.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   fi_idx := 0;
   fi_DSum := 0;
   fi_CSum := 0;
   DetailBand1.Height := 0;
end;

end.
