unit GC1900B3;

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
   Db,
   DBClient,
   Qrctrls,
   StdCtrls,
   ExtCtrls,
   Mask,
   ADODB,
   MaskUtils;

type
   TGC1900R3 = class(TForm)
      CDSet1: TADOQuery;
      CDSet1SUP_ACCT_CD: TStringField;
      CDSet1SUP_ACCT_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1CD_YN: TStringField;
      CDSet1BS_PL: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1REMAINDER: TBCDField;
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      qrlbl_Remainder: TQRLabel;
      PageFooterBand1: TQRBand;
      QRLabel2: TQRLabel;
      qrex_PageFDSum: TQRExpr;
      qrex_PageFCSum: TQRExpr;
      QRExpr6: TQRExpr;
      QRGroup1: TQRGroup;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel5: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel4: TQRLabel;
      QRLabel8: TQRLabel;
      qrlbl_page: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel12: TQRLabel;
      QRDBText12: TQRDBText;
      QRDBText11: TQRDBText;
      qrlbl_term: TQRLabel;
      qrdbtxt_acct_cd: TQRDBText;
      QRDBText10: TQRDBText;
      QRLabel15: TQRLabel;
      qrex_PageHDSum2: TQRExpr;
      qrex_PageHCSum2: TQRExpr;
      QRExpr9: TQRExpr;
      QRLabel27: TQRLabel;
      QRBand2: TQRBand;
      QRGroup2: TQRGroup;
      QRBand1: TQRBand;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      qrlbl_MMDSum: TQRLabel;
      qrlbl_DSum: TQRLabel;
      qrlbl_MMCSum: TQRLabel;
      qrlbl_CSum: TQRLabel;
      qrlbl_Rslt: TQRLabel;
      PageHeaderBand1: TQRBand;
      qrlbl_title: TQRLabel;
      qrColumnBand: TQRBand;
      QRShape2: TQRShape;
      QRLabel7: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRLabel24: TQRLabel;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRLabel25: TQRLabel;
      QRDBText4: TQRDBText;
      QRDBText7: TQRDBText;
      QRLabel26: TQRLabel;
      qrex_PageHDSum1: TQRExpr;
      qrex_PageHCSum1: TQRExpr;
      QRExpr3: TQRExpr;
      QRLabel33: TQRLabel;
      Label2: TLabel;
      qrlbl_hospi: TQRLabel;
      Label1: TLabel;
      QRLabel28: TQRLabel;
      QRLabel19: TQRLabel;
      procedure FormCreate(Sender: TObject);
      procedure QRDBText8Print(sender: TObject; var Value: string);
      procedure QRDBText12Print(sender: TObject; var Value: string);
      procedure qrdbtxt_acct_cdPrint(sender: TObject; var Value: string);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrlbl_pagePrint(sender: TObject; var Value: string);
      procedure QRDBText1Print(sender: TObject; var Value: string);
      procedure QRExpr9Print(sender: TObject; var Value: string);
      procedure qrex_PageHDSum2Print(sender: TObject; var Value: string);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroup2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrex_PageHCSum2Print(sender: TObject; var Value: string);
      procedure QRLabel25Print(sender: TObject; var Value: string);
      procedure qrColumnBandBeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrex_PageFDSumPrint(sender: TObject; var Value: string);
      procedure qrex_PageFCSumPrint(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRLabel15Print(sender: TObject; var Value: string);
      procedure QRLabel28Print(sender: TObject; var Value: string);
   private
      { Private declarations }

      f_OldAcct: string;
      f_MMDsum, f_MMCsum: Double;

      f_OldYear: string;
      f_remainder: Double;
      f_DSum, f_CSum: Double;

      f_FOldYear: string;
      f_Fremainder: Double;
      f_FDsum, f_FCsum: Double;

   public
      { Public declarations }
   end;

var
   GC1900R3: TGC1900R3;

implementation

uses GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC1900R3.FormCreate(Sender: TObject);
begin
   (*잔액을 구하기 위한 누적변수*)
   f_remainder := 0;
   f_MMDsum := 0;
   f_MMCsum := 0;
   f_Dsum := 0;
   f_Csum := 0;
   f_OldAcct := '';
   f_OldYear := '';

   f_FDsum := 0;
   f_FCsum := 0;
   f_FOldYear := '';
end;

procedure TGC1900R3.QRDBText8Print(sender: TObject; var Value: string);
begin
   f_remainder := To_Number(Value) + f_remainder;
   Value := FormatFloat('#,##0', f_remainder);
end;

procedure TGC1900R3.QRDBText12Print(sender: TObject; var Value: string);
begin
   Value := '(목)  ' + Value;
end;

procedure TGC1900R3.qrdbtxt_acct_cdPrint(sender: TObject; var Value: string);
begin
   Value := '(세목) ' + Value;
end;

procedure TGC1900R3.QRBand2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 계정과목 그룹 Footer *)
   QRBand2.Height := 0;
   (* 계정과목GroupFooter 출력후 누적변수 초기화, 페이지 초기화, 페이지소계출력 못함*)
   f_remainder := 0;
   f_MMDsum := 0;
   f_MMCsum := 0;
   f_Dsum := 0;
   f_Csum := 0;
   f_OldYear := '';

   f_FDsum := 0;
   f_FCsum := 0;
   f_FOldYear := '';
   qrlbl_page.Tag := 0;
end;

procedure TGC1900R3.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   (* 계정과목 그룹 Footer *)
   qrColumnBand.Enabled := False;
   PageFooterBand1.Enabled := False;
   if CDSet1.RecordCount <> CDSet1.RecNo then
      QuickRep1.NewPage;
end;

procedure TGC1900R3.qrlbl_pagePrint(sender: TObject; var Value: string);
begin
   (* To_Number- mUtils.pas에 있는 사용자 정의함수*)
   qrlbl_page.Tag := qrlbl_page.Tag + 1;
   Value := Format('%d', [qrlbl_page.Tag]);
end;

procedure TGC1900R3.QRDBText1Print(sender: TObject; var Value: string);
begin
   (*이월분 표시년월일은 출력안함*)
   if Value = '00' then
      Value := ''
   else
      Value := FormatMaskText('####-##-##;0;', Value);

end;

procedure TGC1900R3.QRExpr9Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := FormatFloat('#,##0', f_FRemainder)
end;

procedure TGC1900R3.qrex_PageHDSum2Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := FormatFloat('#,##0', f_FDSum)
end;

procedure TGC1900R3.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 계정과목 그룹헤더 *)
   if (f_OldAcct <> '') or (qrlbl_Page.Tag <= 1) then
      if CDSet1.FieldByName('ACCT_CD').AsString <> f_OldAcct then
      begin
         f_OldAcct := CDSet1.FieldByName('ACCT_CD').AsString;
      end;

   if qrlbl_Page.Tag > 1 then                     //컬럼 헤더 출력했으면 그룹헤더 출력하지 않음
   begin
      PrintBand := False;
      Exit;
   end;

   (*첫 페이지일경우는 전엽이월(page이월)표시항목출력하지 않음.
    Height를 줄임으로써 보이지 않게 됨..  *)
   if qrlbl_Page.Tag > 0 then
      QRGroup1.Height := 100
   else
      QRGroup1.Height := 80;
end;

procedure TGC1900R3.QRGroup2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* Group2(월계그룹)은 최초 이월계정일경우는 출력하지 않음*)
   QRBand1.Enabled := not (CDSet1.FieldByName('FIS_DTE').AsString = '00');
   QRGroup2.Height := 0;
   PrintBand := False;
end;

procedure TGC1900R3.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRBand2.Height := 0;
   (* Group 출력후에는 ForceNewPage할수 있도록 *)
 //  QRBand2.ForceNewPage := True;
   PageFooterBand1.Enabled := True;
end;

procedure TGC1900R3.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 대그룹-계정과목 변경시는 전엽이월표시하지 않음.*)
   if (QuickRep1.pagenumber > 1) and
      (qrlbl_page.Tag <= 0) then
      PrintBand := False;
end;

procedure TGC1900R3.QRBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 월별 계출력 *)
   qrlbl_MMDSum.Caption := FormatFloat('#,##0', f_MMDSum);
   qrlbl_MMCSum.Caption := FormatFloat('#,##0', f_MMCSum);
   qrlbl_DSum.Caption := FormatFloat('#,##0', f_DSum);
   qrlbl_CSum.Caption := FormatFloat('#,##0', f_CSum);
   qrlbl_Rslt.Caption := FormatFloat('#,##0', f_Remainder);

   f_MMDSum := 0;
   f_MMCsum := 0;

   qrColumnBand.Enabled := True;
end;

procedure TGC1900R3.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   f_Dsum := f_Dsum + CDSet1.FieldByName('D_MONY').AsFloat;
   f_Csum := f_Csum + CDSet1.FieldByName('C_MONY').AsFloat;

   if CDSet1.FieldByName('FIS_DTE').AsString = '00' then
      f_Remainder := f_Dsum + f_CSum
   else
   begin
      if (f_OldYear <> Copy(CDSet1.FieldByName('FIS_DTE').AsString, 1, 4)) then
      begin
         if (f_OldYear <> '') then
         begin
            f_CSum := CDSet1.FieldByName('C_MONY').AsFloat;
            f_Dsum := CDSet1.FieldByName('D_MONY').AsFloat;

            if (CDSet1.FieldByName('BS_PL').AsString = 'BS') and
               (CDSet1.FieldByName('CD_YN').AsString = 'C') then
               f_CSum := (f_Remainder + f_CSum)
            else
               if (CDSet1.FieldByName('BS_PL').AsString = 'BS') and
               (CDSet1.FieldByName('CD_YN').AsString = 'D') then
               f_DSum := (f_Remainder + f_DSum);
         end;
         f_OldYear := Copy(CDSet1.FieldByName('FIS_DTE').AsString, 1, 4);
      end;
      if CDSet1.FieldByName('CD_YN').AsString = 'D' then
         f_remainder := f_DSum - f_CSum
      else
         f_remainder := f_CSum - f_DSum;

   end;

   qrlbl_Remainder.Caption := FormatFloat('#,##0', f_Remainder);

   f_MMDsum := f_MMDsum + CDSet1.FieldByName('D_MONY').AsFloat;
   f_MMCsum := f_MMCsum + CDSet1.FieldByName('C_MONY').AsFloat;
end;

procedure TGC1900R3.qrex_PageHCSum2Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := FormatFloat('#,##0', f_FCSum)
end;

procedure TGC1900R3.QRLabel25Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_Term.Caption;
end;

procedure TGC1900R3.qrColumnBandBeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 컬럼헤더  *)
  (*첫 페이지일경우는 전엽이월(page이월)표시항목출력하지 않음.
   Height를 줄임으로써 보이지 않게 됨..  *)
   if qrlbl_Page.Tag > 0 then
      qrColumnBand.Height := 100
   else
      qrColumnBand.Height := 80;

   if (f_OldAcct = '') or (qrlbl_page.Tag = 0) then
   begin
      PrintBand := False;
      qrColumnBand.Enabled := False;
   end
   else
      PrintBand := True;

end;

procedure TGC1900R3.DetailBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   f_FDsum := f_FDsum + CDSet1.FieldByName('D_MONY').AsFloat;
   f_FCsum := f_FCsum + CDSet1.FieldByName('C_MONY').AsFloat;

   if CDSet1.FieldByName('FIS_DTE').AsString = '00' then
      f_FRemainder := f_FDsum + f_FCSum
   else
   begin
      if (f_FOldYear <> Copy(CDSet1.FieldByName('FIS_DTE').AsString, 1, 4)) then
      begin
         if (f_FOldYear <> '') then
         begin
            f_FCSum := CDSet1.FieldByName('C_MONY').AsFloat;
            f_FDsum := CDSet1.FieldByName('D_MONY').AsFloat;

            if (CDSet1.FieldByName('BS_PL').AsString = 'BS') and
               (CDSet1.FieldByName('CD_YN').AsString = 'C') then
               f_FCSum := (f_FRemainder + f_FCSum)
            else
               if (CDSet1.FieldByName('BS_PL').AsString = 'BS') and
               (CDSet1.FieldByName('CD_YN').AsString = 'D') then
               f_FDSum := (f_FRemainder + f_FDSum);
         end;
         f_FOldYear := Copy(CDSet1.FieldByName('FIS_DTE').AsString, 1, 4);
      end;
      if CDSet1.FieldByName('CD_YN').AsString = 'D' then
         f_Fremainder := f_FDSum - f_FCSum
      else
         f_Fremainder := f_FCSum - f_FDSum;
   end;

end;

procedure TGC1900R3.qrex_PageFDSumPrint(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', f_FDSum)
end;

procedure TGC1900R3.qrex_PageFCSumPrint(sender: TObject;
   var Value: string);
begin
   Value := FormatFloat('#,##0', f_FCSum)
end;

procedure TGC1900R3.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', f_FRemainder)
end;

procedure TGC1900R3.QRLabel15Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := '전엽이월';
end;

procedure TGC1900R3.QRLabel28Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_hospi.Caption;
end;

end.

