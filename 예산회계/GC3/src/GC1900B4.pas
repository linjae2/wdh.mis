(*=============================================================================
   시스템  명 : 일반관리-재무회계
   작  성  일 : 1999/04/15
   작  성  자 :
   프로그램명 : GC1900S4 - 보조부 조회
   관련 TABLE : 1. GCSLIPFT (전표)
   개      요 : 1. 계정에 대한 전표내역을 조회
   사용 RPC   : <DA서버 : gca_d_02.sql>
                  1. gca_sel_GCSLIPFT_1 - EP_1.SelectRPC
   특기사항   : 월계, 누계 년도 이월일경우는 대차대조표 항목은 잔액을 이월
                손익계산서 계정은 잔액 0으로 함..
              : ColumnHeader와 GroupHeader에 컬럼 타이틀을
                기술한 것은 Report출력때 GroupHeader에 ReprintOnNewPage속성을
                True로 기술했음에도 다음장에 출력되지 않아서 부득이 Column Header사용..
                ColumnHeader출력되었으면 GroupHeader출력하지 않음
                (Falg 변수 : fColHeaderPrn )

   수  정  일 :
   수  정  자 :
   수정  내용 :
 =============================================================================*)

unit GC1900B4;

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
   MaskUtils,
   ADODB;

type
   TGC1900R4 = class(TForm)
      CDSet1: TADOQuery;
      CDSet1SUP_ACCT_CD: TStringField;
      CDSet1SUP_ACCT_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1CD_YN: TStringField;
      CDSet1BS_PL: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1TITLE: TStringField;
      CDSet1GRP_ACCT_CD: TStringField;
      CDSet1SLPNO: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1C_MONY: TBCDField;
      CDSet1REMAINDER: TBCDField;
      CDSet1MGTNO: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1RP_VENDOR: TStringField;
      QuickRep1: TQuickRep;
      DetailBand1: TQRBand;
      QRDBText1: TQRDBText;
      QRDBText2: TQRDBText;
      QRDBText3: TQRDBText;
      QRDBText4: TQRDBText;
      QRDBText5: TQRDBText;
      QRDBText6: TQRDBText;
      QRDBText7: TQRDBText;
      qrlbl_Remainder: TQRLabel;
      PageFooterBand1: TQRBand;
      QRLabel14: TQRLabel;
      QRExpr4: TQRExpr;
      QRExpr5: TQRExpr;
      QRExpr6: TQRExpr;
      QRGroup1: TQRGroup;
      QRShape1: TQRShape;
      QRLabel6: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel7: TQRLabel;
      qrlbl_pre: TQRLabel;
      qrlbl_curr: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel9: TQRLabel;
      qrdbtxt_acct_cd: TQRDBText;
      QRDBText10: TQRDBText;
      QRDBText11: TQRDBText;
      QRDBText12: TQRDBText;
      QRLabel5: TQRLabel;
      QRSysData1: TQRSysData;
      QRLabel8: TQRLabel;
      qrlbl_page: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      qrlbl_term: TQRLabel;
      QRLabel15: TQRLabel;
      QRExpr7: TQRExpr;
      QRExpr8: TQRExpr;
      QRExpr9: TQRExpr;
      QRLabel34: TQRLabel;
      QRBand2: TQRBand;
      QRGroup2: TQRGroup;
      QRBand1: TQRBand;
      QRLabel10: TQRLabel;
      QRLabel11: TQRLabel;
      qrlbl_MMDSum: TQRLabel;
      qrlbl_MMCSum: TQRLabel;
      qrlbl_DSum: TQRLabel;
      qrlbl_CSum: TQRLabel;
      qrlbl_Rslt: TQRLabel;
      QRBand3: TQRBand;
      qrlbl_title: TQRLabel;
      qrColumnBand: TQRBand;
      QRShape2: TQRShape;
      QRLabel16: TQRLabel;
      QRLabel17: TQRLabel;
      QRLabel18: TQRLabel;
      QRLabel19: TQRLabel;
      QRLabel20: TQRLabel;
      QRLabel21: TQRLabel;
      QRLabel22: TQRLabel;
      QRLabel23: TQRLabel;
      QRDBText9: TQRDBText;
      QRDBText13: TQRDBText;
      QRDBText14: TQRDBText;
      QRDBText15: TQRDBText;
      QRLabel24: TQRLabel;
      QRSysData2: TQRSysData;
      QRLabel26: TQRLabel;
      QRLabel27: TQRLabel;
      QRLabel28: TQRLabel;
      QRLabel29: TQRLabel;
      QRLabel30: TQRLabel;
      QRLabel31: TQRLabel;
      QRLabel32: TQRLabel;
      QRExpr10: TQRExpr;
      QRExpr11: TQRExpr;
      QRExpr12: TQRExpr;
      QRLabel33: TQRLabel;
      QRLabel4: TQRLabel;
      Label2: TLabel;
      qrlbl_hospi: TQRLabel;
      Label1: TLabel;
      QRLabel25: TQRLabel;
      QRLabel35: TQRLabel;
      procedure FormCreate(Sender: TObject);
      procedure QRDBText12Print(sender: TObject; var Value: string);
      procedure qrdbtxt_acct_cdPrint(sender: TObject; var Value: string);
      procedure QRBand2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand2AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure qrlbl_pagePrint(sender: TObject; var Value: string);
      procedure QRDBText1Print(sender: TObject; var Value: string);
      procedure QRGroup2BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRGroup1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure DetailBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
      procedure PageFooterBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure qrColumnBandBeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRBand1BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRExpr4Print(sender: TObject; var Value: string);
      procedure QRExpr5Print(sender: TObject; var Value: string);
      procedure QRLabel31Print(sender: TObject; var Value: string);
      procedure QRLabel32Print(sender: TObject; var Value: string);
      procedure QRExpr6Print(sender: TObject; var Value: string);
      procedure QRExpr10Print(sender: TObject; var Value: string);
      procedure QRExpr11Print(sender: TObject; var Value: string);
      procedure QRExpr12Print(sender: TObject; var Value: string);
      procedure DetailBand1AfterPrint(Sender: TQRCustomBand;
         BandPrinted: Boolean);
      procedure QRBand3BeforePrint(Sender: TQRCustomBand;
         var PrintBand: Boolean);
      procedure QRLabel33Print(sender: TObject; var Value: string);
      procedure QRLabel34Print(sender: TObject; var Value: string);
      procedure QRLabel35Print(sender: TObject; var Value: string);
      procedure QRLabel36Print(sender: TObject; var Value: string);
      procedure QRLabel25Print(sender: TObject; var Value: string);
   private
      { Private declarations }
      f_oldAcct: string;
      f_OldYear: string;
      f_remainder: Double;
      f_Dsum, f_Csum: Double;

      f_FOldYear: string;
      f_Fremainder: Double;
      f_FDsum, f_FCsum: Double;

      f_MMDsum, f_MMCsum: Double;

   public
      { Public declarations }
   end;

var
   GC1900R4: TGC1900R4;

implementation

uses GCCommon,
   GCCMNDMT;

{$R *.DFM}

procedure TGC1900R4.FormCreate(Sender: TObject);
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

procedure TGC1900R4.QRDBText12Print(sender: TObject; var Value: string);
begin
   Value := '(목)  ' + Value;
end;

procedure TGC1900R4.qrdbtxt_acct_cdPrint(sender: TObject; var Value: string);
begin
   Value := '(세목) ' + Value;
end;

procedure TGC1900R4.QRBand2BeforePrint(Sender: TQRCustomBand;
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

procedure TGC1900R4.QRBand2AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   (* 계정과목 그룹 Footer *)
   qrColumnBand.Enabled := False;
   // PageFooterBand1.Enabled := False;
   if not (CDSet1.Eof) then
      QuickRep1.NewPage;
end;

procedure TGC1900R4.qrlbl_pagePrint(sender: TObject; var Value: string);
begin
   (* 페이지는 Group1(계정과목별)에 따라서 증가해야함-계산해서 보여줌*)
   (* To_Number- mUtils.pas에 있는 사용자 정의함수*)
   qrlbl_page.Tag := qrlbl_page.Tag + 1;
   Value := Format('%d', [qrlbl_page.Tag]);
end;

procedure TGC1900R4.QRDBText1Print(sender: TObject; var Value: string);
begin
   (*이월분 표시년월일은 출력안함*)
   if Value = '00' then
      Value := ''
   else
      Value := FormatMaskText('####-##-##;0;', Value); (*날짜 출력 format*)

end;

procedure TGC1900R4.QRGroup2BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* Group2(월계그룹)은 최초 이월계정일경우는 출력하지 않음*)
   QRBand1.Enabled := not (CDSet1.FieldByName('fis_dte').AsString = '00');
   QRGroup2.Height := 0;
   PrintBand := False;
end;

procedure TGC1900R4.QRGroup1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 계정과목 그룹헤더 *)
   if (f_OldAcct <> '') or (qrlbl_Page.Tag <= 1) then
      if CDSet1.FieldByName('acct_cd').AsString <> f_OldAcct then
      begin
         f_OldAcct := CDSet1.FieldByName('acct_cd').AsString;
         qrColumnBand.Enabled := True; 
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

procedure TGC1900R4.DetailBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   f_Dsum := f_Dsum + CDSet1.FieldByName('d_mony').AsFloat;
   f_Csum := f_Csum + CDSet1.FieldByName('c_mony').AsFloat;

   if CDSet1.FieldByName('fis_dte').AsString = '00' then
   begin
      if CDSet1.FieldByName('cd_yn').AsString = 'D' then
         f_Remainder := f_DSum - f_Csum
      else
         f_Remainder := f_Csum - f_DSum;
   end
      //f_Remainder := f_Dsum + f_CSum;  <- 원래소스..
   else
   begin
      if (f_OldYear <> Copy(CDSet1.FieldByName('fis_dte').AsString, 1, 4)) then
      begin
         if (f_OldYear <> '') then
         begin
            f_CSum := CDSet1.FieldByName('c_mony').AsFloat;
            f_Dsum := CDSet1.FieldByName('d_mony').AsFloat;

            if (CDSet1.FieldByName('bs_pl').AsString = 'BS') and
               (CDSet1.FieldByName('cd_yn').AsString = 'C') then
               f_CSum := (f_Remainder + f_CSum)
            else
               if (CDSet1.FieldByName('bs_pl').AsString = 'BS') and
               (CDSet1.FieldByName('cd_yn').AsString = 'D') then
               f_DSum := (f_Remainder + f_DSum);
         end;
         f_OldYear := Copy(CDSet1.FieldByName('fis_dte').AsString, 1, 4);
      end;
      if CDSet1.FieldByName('cd_yn').AsString = 'D' then
         f_remainder := f_DSum - f_CSum
      else
         f_remainder := f_CSum - f_DSum;
   end;

   qrlbl_Remainder.Caption := FormatFloat('#,##0', f_Remainder);

   if CDSet1.FieldByName('fis_dte').AsString <> '00' then
   begin
      f_MMDsum := f_MMDsum + CDSet1.FieldByName('d_mony').AsFloat;
      f_MMCsum := f_MMCsum + CDSet1.FieldByName('c_mony').AsFloat;
   end;

end;

procedure TGC1900R4.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   QRBand2.Height := 0;
   qrlbl_page.Tag := 0;
   qrColumnBand.Enabled := True;                  //컬럼헤더 출력함..
end;

procedure TGC1900R4.PageFooterBand1BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin

   (* 대그룹-계정과목 변경시는 전엽이월표시하지 않음.*)
   if (QuickRep1.pagenumber > 1) and
      //(qrlbl_page.Tag <= 1) then //2019.04.03
      (qrlbl_page.Tag < 1) then

      PrintBand := False;
   //  fColHeaderPrn := False;
end;

procedure TGC1900R4.qrColumnBandBeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 컬럼헤더  *)
    (*첫 페이지일경우는 전월이월(page이월)표시항목출력하지 않음.
     Height를 줄임으로써 보이지 않게 됨..  *)
   if qrlbl_Page.Tag > 0 then
      qrColumnBand.Height := 100
   else
      qrColumnBand.Height := 80;

   if (f_OldAcct = '') or (qrlbl_page.Tag = 0) then
   begin
      PrintBand := False;
      //    qrColumnBand.Enabled := False;
   end
   else
      PrintBand := True;
end;

procedure TGC1900R4.QRBand1BeforePrint(Sender: TQRCustomBand;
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

procedure TGC1900R4.QRExpr4Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', f_FDSum)

end;

procedure TGC1900R4.QRExpr5Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', f_FCSum)
end;

procedure TGC1900R4.QRLabel31Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_Term.Caption;
end;

procedure TGC1900R4.QRLabel32Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := '전월이월';
end;

procedure TGC1900R4.QRExpr6Print(sender: TObject; var Value: string);
begin
   Value := FormatFloat('#,##0', f_FRemainder)

end;

procedure TGC1900R4.QRExpr10Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := FormatFloat('#,##0', f_FDSum)

end;

procedure TGC1900R4.QRExpr11Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := FormatFloat('#,##0', f_FCSum)

end;

procedure TGC1900R4.QRExpr12Print(sender: TObject; var Value: string);
begin
   Value := '';
   if qrlbl_page.Tag <= 1 then
      Exit;
   Value := FormatFloat('#,##0', f_FRemainder)

end;

procedure TGC1900R4.DetailBand1AfterPrint(Sender: TQRCustomBand;
   BandPrinted: Boolean);
begin
   f_FDsum := f_FDsum + CDSet1.FieldByName('d_mony').AsFloat;
   f_FCsum := f_FCsum + CDSet1.FieldByName('c_mony').AsFloat;

   if CDSet1.FieldByName('fis_dte').AsString = '00' then
      f_FRemainder := f_FDsum + f_FCSum
   else
   begin
      if (f_FOldYear <> Copy(CDSet1.FieldByName('fis_dte').AsString, 1, 4)) then
      begin
         if (f_FOldYear <> '') then
         begin
            f_FCSum := CDSet1.FieldByName('c_mony').AsFloat;
            f_FDsum := CDSet1.FieldByName('d_mony').AsFloat;

            if (CDSet1.FieldByName('bs_pl').AsString = 'BS') and
               (CDSet1.FieldByName('cd_yn').AsString = 'C') then
               f_FCSum := (f_FRemainder + f_FCSum)
            else
               if (CDSet1.FieldByName('bs_pl').AsString = 'BS') and
               (CDSet1.FieldByName('cd_yn').AsString = 'D') then
               f_FDSum := (f_FRemainder + f_FDSum);
         end;
         f_FOldYear := Copy(CDSet1.FieldByName('fis_dte').AsString, 1, 4);
      end;
      if CDSet1.FieldByName('cd_yn').AsString = 'D' then
         f_Fremainder := f_FDSum - f_FCSum
      else
         f_Fremainder := f_FCSum - f_FDSum;
   end;

end;

procedure TGC1900R4.QRBand3BeforePrint(Sender: TQRCustomBand;
   var PrintBand: Boolean);
begin
   (* 페이지헤더 *)
   PageFooterBand1.Enabled := True;
end;

procedure TGC1900R4.QRLabel33Print(sender: TObject; var Value: string);
begin
   Value := '(목)' + CDSet1.FieldByName('sup_acct_cd').AsString;
end;

procedure TGC1900R4.QRLabel34Print(sender: TObject; var Value: string);
begin
   Value := CDSet1.FieldByName('sup_acct_nm').AsString;
end;

procedure TGC1900R4.QRLabel35Print(sender: TObject; var Value: string);
begin
   //  Value := '(세목)' + CDSet1.FieldByName('acct_cd').AsString;
end;

procedure TGC1900R4.QRLabel36Print(sender: TObject; var Value: string);
begin
   Value := CDSet1.FieldByName('acct_nm').AsString;
end;

procedure TGC1900R4.QRLabel25Print(sender: TObject; var Value: string);
begin
   Value := qrlbl_hospi.Caption;
end;

end.

