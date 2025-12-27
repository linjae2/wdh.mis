unit GC3730B;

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
   Grids,
   DBGrids,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   ComObj,
   DBClient,
   DBCtrls,
   Mask,
   Clipbrd,
   Qrctrls,
   QuickRpt,
   Variants,
   MaskUtils;

type
   TGC3730R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel8: TQRLabel;
      QRLabel3: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel7: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel9: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel15: TQRLabel;
      QRLabel21: TQRLabel;
      qrme_term: TQRMemo;
      qrlabel: TQRLabel;
      QRLabel1: TQRLabel;
      QRLabel10: TQRLabel;
      SummaryBand1: TQRBand;
      QRBand1: TQRBand;
      qrlbl_fis_dte: TQRLabel;
      qrlbl_fund_knd_nm: TQRLabel;
      qrlbl_svg_nm: TQRLabel;
      qrlbl_bnk_nm: TQRLabel;
      qrlbl_accno: TQRLabel;
      qrlbl_from_dte: TQRLabel;
      qrlbl_remainder: TQRLabel;
      qrlbl_ija_rat: TQRLabel;
      qrlbl_to_dte: TQRLabel;
      qrlbl_tot_ija: TQRLabel;
      qrlbl_cotax: TQRLabel;
      qrlbl_ija_amt: TQRLabel;
      qrlbl_misu_amt: TQRLabel;
      QRShape2: TQRShape;
      QRShape3: TQRShape;
      PageFooterBand1: TQRBand;
      qrex_tot: TQRExpr;
      qrex_ija: TQRExpr;
      qrex_misu: TQRExpr;
      qrex_cotax: TQRExpr;
      QRLabel11: TQRLabel;
      QRLabel16: TQRLabel;
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure qrex_totPrint(sender: TObject; var Value: string);
      procedure qrex_ijaPrint(sender: TObject; var Value: string);
      procedure qrex_misuPrint(sender: TObject; var Value: string);
      procedure qrex_cotaxPrint(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      vhospi, vfis_dte,
         vfunds_knd_nm, vsvg_nm, vbnk_nm,
         vaccno, vremainder, vija_rat,
         vfrom_dte, vto_dte, vtot_ija,
         vcotax, vija_amt, vmisu_ija: Variant;
      rc: LongInt;
      iIdx: Integer;                              //배열 출력을 위한 증가변수
      f_old: string;                              //출력 결의일자 변경여부
      f_tot1, f_ija1, f_misu1, f_cotax1: Double;  //일자별 소계변수
      f_tot, f_ija, f_misu, f_cotax: Double;      //전체  총계변수

      { Private declarations }
   public
      function MakeData(AFromDte, AToDate, AHospi: string): LongInt;
      procedure DataMoveExcel;

      { Public declarations }
   end;

var
   GC3730R: TGC3730R;

implementation

uses GCCMNDMT,
   GCCommon,
   gca_p_10;

{$R *.DFM}

function TGC3730R.MakeData(AFromDte, AToDate, AHospi: string): LongInt;
begin
   //서버위치 : gca_p_10.pas (gca_p_12.pc)
   rc := gca_p_selGCMSVTMT1(AFromDte, AToDate,
      AHospi,
      vhospi, vfis_dte,
      vfunds_knd_nm, vsvg_nm, vbnk_nm,
      vaccno, vremainder, vija_rat,
      vfrom_dte, vto_dte, vtot_ija,
      vcotax, vija_amt, vmisu_ija);

   if rc < 0 then
      MessageDlgTimer('수입이자 명세서 자료 처리 중 오류발생');

   Result := rc;
end;

procedure TGC3730R.DataMoveExcel;
var
   XL, XArr, XTitle: Variant;
   k: Integer;
   oldExist: Boolean;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;

   if VarIsEmpty(XL) then                         {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         XL := CreateOLEObject('Excel.Application');
         oldExist := False;
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;

   try
      //타이틀 처리변수
      XTitle := VarArrayCreate([1, 13], VarVariant);
      //데이타 처리변수
      XArr := VarArrayCreate([1, 13], VarVariant);

      ShowWait(2);                                // 'EXCEL로 데이타를 전송중입니다.';
      Application.ProcessMessages;

      XL.Visible := False;
      //기존 Excel존재시 Sheet Add,없으면 새로운 페이지 생성
      if oldExist then
         XL.WorkSheets.Add
      else
         XL.WorkBooks.Add;

      (* 타이틀 처리 *)
      XTitle[1] := '결의일자';
      XTitle[2] := '자금종류';
      XTitle[3] := '예금종목';
      XTitle[4] := '예치기관';
      XTitle[5] := '계좌번호';
      XTitle[6] := '예치기간From';
      XTitle[7] := '예치기간To';
      XTitle[8] := '예치금액';
      XTitle[9] := '이율';
      XTitle[10] := '총수입이자';
      XTitle[11] := '수입이자';
      XTitle[12] := '미수이자';
      XTitle[13] := '법인세';

      XL.Range['A1', CHR(64 + 13 - 1) + '1'].Value := XTitle;

      (* 데이타 처리 *)
      for k := 0 to (rc - 1) do
      begin
         XArr[1] := FormatMaskText('####-##-##;0;', vfis_dte[k]); //결의일자
         XArr[2] := vfunds_knd_nm[k];             //자금종류
         XArr[3] := vsvg_nm[k];                   //예금종목
         XArr[4] := vbnk_nm[k];                   //은행
         XArr[5] := vaccno[k];                    //계좌번호
         XArr[6] := FormatMaskText('####-##-##;0;', vfrom_dte[k]); //예치기간From
         XArr[7] := FormatMaskText('####-##-##;0;', vto_dte[k]); //예치기간To
         XArr[8] := FormatFloat('\#,##0', To_Number(vremainder[k])); //예치원금
         XArr[9] := FormatFloat('#,##0.00', To_Number(vija_rat[k])); //이자율
         XArr[10] := FormatFloat('\#,##0', To_Number(vtot_ija[k])); //총수입이자
         if vija_rat[k] <> '' then
            XArr[11] := FormatFloat('\#,##0', To_Number(vija_amt[k])) //수입이자
         else
            XArr[11] := 0;
         XArr[12] := FormatFloat('\#,##0', To_Number(vmisu_ija[k])); //미수이자
         XArr[13] := FormatFloat('\#,##0', To_Number(vcotax[k])); //법인세

         //셀에 값을 넣는다.
         try
            XL.Range['A' + IntToStr(k + 2), CHR(64 + 13 - 1) + IntToStr(k + 2)].Value := XArr;
         except
            MessageDlg('Excel이 강제 종료 되었습니다. ', MtWarning, [mbok], 0);
            Exit;
         end;
      end;

   finally
      HideWait;
      try
         //셀 크기 조정
         XL.Range['A1', CHR(64 + 13 - 1) + IntToStr(rc)].Select;
         XL.Selection.Columns.AutoFit;
         XL.Range['A1', 'A1'].Select;
         XL.Visible := True;
      except
      end;
   end;
end;

procedure TGC3730R.QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
begin
   if (iIdx >= rc) and (f_old = '') then
   begin
      MoreData := False;
      iIdx := 0;
      Exit;
   end;

   Inc(iIdx);
   //   QRBand1.Frame.DrawBottom := False;
   MoreData := True;
   qrlbl_fis_dte.caption := '';
   qrlbl_fund_knd_nm.caption := '';
   qrlbl_svg_nm.caption := '';
   qrlbl_bnk_nm.caption := '';
   qrlbl_accno.caption := '';
   qrlbl_from_dte.caption := '';
   qrlbl_remainder.caption := '';
   qrlbl_ija_rat.caption := '';
   qrlbl_to_dte.caption := '';
   qrlbl_tot_ija.caption := '';
   qrlbl_cotax.caption := '';
   qrlbl_ija_amt.caption := '';
   qrlbl_misu_amt.caption := '';
   qrlbl_accno.Color := clWhite;
   qrlbl_tot_ija.Color := clWhite;
   qrlbl_cotax.Color := clWhite;
   qrlbl_ija_amt.Color := clWhite;
   qrlbl_misu_amt.Color := clWhite;

   if (f_old <> vfis_dte[iIdx - 1]) and (f_old <> '') then
   begin
      qrlbl_accno.Color := $00DADADA;
      qrlbl_tot_ija.Color := $00DADADA;
      qrlbl_cotax.Color := $00DADADA;
      qrlbl_ija_amt.Color := $00DADADA;
      qrlbl_misu_amt.Color := $00DADADA;
      // 보기쉽게 수정함 (04-11-30)
      qrlbl_accno.caption := FormatMaskText('####-##-##;0;', f_old) + ' 소계';
      qrlbl_tot_ija.caption := FormatFloat('#,##0', f_tot1);
      qrlbl_cotax.caption := FormatFloat('#,##0', f_cotax1);
      qrlbl_ija_amt.caption := FormatFloat('#,##0', f_ija1);
      qrlbl_misu_amt.caption := FormatFloat('#,##0', f_misu1);

      (*총계금액에 가산함*)
      f_tot := f_tot + f_tot1;
      f_ija := f_ija + f_ija1;
      f_misu := f_misu + f_misu1;
      f_cotax := f_cotax + f_cotax1;

      (* 소계 초기화 *)
      f_tot1 := 0;
      f_ija1 := 0;
      f_misu1 := 0;
      f_cotax1 := 0;

      Dec(iIdx);
      f_old := '';
   end
   else
   begin
      if f_old = '' then
         f_old := vfis_dte[iIdx - 1];

      qrlbl_fis_dte.caption := FormatMaskText('####-##-##;0;', vfis_dte[iIdx - 1]);
      qrlbl_fund_knd_nm.caption := vfunds_knd_nm[iIdx - 1];
      qrlbl_svg_nm.caption := vsvg_nm[iIdx - 1];
      qrlbl_bnk_nm.caption := vbnk_nm[iIdx - 1];
      qrlbl_accno.caption := vaccno[iIdx - 1];
      qrlbl_remainder.caption := FormatFloat('#,##0', To_Number(vremainder[iIdx - 1]));
      if vija_rat[iIdx - 1] <> '' then
         qrlbl_ija_rat.caption := FormatFloat('#,##0.00', vija_rat[iIdx - 1]);
      qrlbl_from_dte.caption := FormatMaskText('####-##-##;0;', vfrom_dte[iIdx - 1]);
      qrlbl_to_dte.caption := FormatMaskText('####-##-##;0;', vto_dte[iIdx - 1]);
      qrlbl_tot_ija.caption := FormatFloat('#,##0', vtot_ija[iIdx - 1]);
      qrlbl_cotax.caption := FormatFloat('#,##0', vcotax[iIdx - 1]);
      qrlbl_ija_amt.caption := FormatFloat('#,##0', vija_amt[iIdx - 1]);
      qrlbl_misu_amt.caption := FormatFloat('#,##0', vmisu_ija[iIdx - 1]);

      (* 소계금액에 가산함 *)
      f_tot1 := f_tot1 + vtot_ija[iIdx - 1];
      f_ija1 := f_ija1 + vija_amt[iIdx - 1];
      f_misu1 := f_misu1 + vmisu_ija[iIdx - 1];
      f_cotax1 := f_cotax1 + vcotax[iIdx - 1];
   end;
end;

procedure TGC3730R.FormCreate(Sender: TObject);
begin
   rc := 0;
   iIdx := 0;
   f_old := '';
   f_tot := 0;
   PageFooterBand1.Height := 1;
end;

procedure TGC3730R.qrex_totPrint(sender: TObject; var Value: string);
begin
   Value := FormatFloat('\#,##0', f_tot);
end;

procedure TGC3730R.qrex_ijaPrint(sender: TObject; var Value: string);
begin
   Value := FormatFloat('\#,##0', f_ija);
end;

procedure TGC3730R.qrex_misuPrint(sender: TObject; var Value: string);
begin
   Value := FormatFloat('\#,##0', f_misu);
end;

procedure TGC3730R.qrex_cotaxPrint(sender: TObject; var Value: string);
begin
   Value := FormatFloat('\#,##0', f_cotax);
end;

procedure TGC3730R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   f_old := '';                                   //출력 결의일자 변경여부
   f_tot1 := 0;
   f_ija1 := 0;
   f_misu1 := 0;
   f_cotax1 := 0;                                 //일자별 소계변수
   f_tot := 0;
   f_ija := 0;
   f_misu := 0;
   f_cotax := 0;                                  //전체  총계변수
end;

end.
