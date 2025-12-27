unit GC3750B;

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
   MaskUtils,
   ADODB;

type
   TGC3750R = class(TForm)
      QuickRep1: TQuickRep;
      PageHeaderBand1: TQRBand;
      QRShape1: TQRShape;
      QRSysData1: TQRSysData;
      QRSysData2: TQRSysData;
      QRLabel8: TQRLabel;
      QRLabel4: TQRLabel;
      QRLabel5: TQRLabel;
      QRLabel6: TQRLabel;
      QRLabel2: TQRLabel;
      QRLabel12: TQRLabel;
      QRLabel13: TQRLabel;
      QRLabel14: TQRLabel;
      QRLabel21: TQRLabel;
      qrme_term: TQRMemo;
      qrlabel: TQRLabel;
      SummaryBand1: TQRBand;
      QRBand1: TQRBand;
      qrlbl_fund_knd_nm: TQRLabel;
      qrlbl_svg_nm: TQRLabel;
      qrlbl_bnk_nm: TQRLabel;
      qrlbl_accno: TQRLabel;
      qrlbl_remainder: TQRLabel;
      qrlbl_ija_rat: TQRLabel;
      qrlbl_tot_ija: TQRLabel;
      PageFooterBand1: TQRBand;
      qrex_tot: TQRExpr;
      QRLabel11: TQRLabel;
      QRGroup1: TQRGroup;
      QRLabel18: TQRLabel;
      procedure QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
      procedure FormCreate(Sender: TObject);
      procedure qrex_totPrint(sender: TObject; var Value: string);
      procedure QuickRep1BeforePrint(Sender: TCustomQuickRep;
         var PrintReport: Boolean);
   private
      vfunds_knd_nm, vsvg_nm, vbnk_nm,
         vaccno, vremainder, vija_rat, vtot_ija: Variant;
      rc: LongInt;
      iIdx: Integer;                              //배열 출력을 위한 증가변수
      f_old: string;                              //출력 결의일자 변경여부
      f_tot, f_tot1: Double;                      //일자별 소계변수

      { Private declarations }
      function SelectPreIja(i_from_dte: string;
         i_to_dte: string;
         i_hospi: string;
         var funds_knd_nm: Variant;
         var svg_nm: Variant;
         var bnk_nm: Variant;
         var accno: Variant;
         var remainder: Variant;
         var ija_rat: Variant;
         var tot_ija: Variant): Integer;
   public
      function MakeData(AFromDte, AToDate, AHospi: string): LongInt;
      procedure DataMoveExcel;

      { Public declarations }
   end;

var
   GC3750R: TGC3750R;

implementation

uses GCCMNDMT,
   GCCommon,
   gca_p_10,
   mUtils;

{$R *.DFM}

function TGC3750R.MakeData(AFromDte, AToDate, AHospi: string): LongInt;
begin
   //서버위치 : gca_p_10.pas (gca_p_12.pc)
   rc := SelectPreIja(AFromDte, AToDate, AHospi,
      vfunds_knd_nm, vsvg_nm, vbnk_nm,
      vaccno, vremainder, vija_rat, vtot_ija);

   if rc < 0 then
      MessageDlgTimer('수입이자 명세서 자료 처리 중 오류발생');

   Result := rc;
end;

procedure TGC3750R.DataMoveExcel;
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
      XTitle := VarArrayCreate([1, 7], VarVariant);
      //데이타 처리변수
      XArr := VarArrayCreate([1, 7], VarVariant);

      ShowWait(2);                                // 'EXCEL로 데이타를 전송중입니다.';
      Application.ProcessMessages;

      XL.Visible := False;
      //기존 Excel존재시 Sheet Add,없으면 새로운 페이지 생성
      if oldExist then
         XL.WorkSheets.Add
      else
         XL.WorkBooks.Add;

      (* 타이틀 처리 *)
      XTitle[1] := '자금종류';
      XTitle[2] := '예금종목';
      XTitle[3] := '예치기관';
      XTitle[4] := '계좌번호';
      XTitle[5] := '예치금액';
      XTitle[6] := '이율';
      XTitle[7] := '총수입이자';

      XL.Range['A1', CHR(64 + 13 - 1) + '1'].Value := XTitle;

      (* 데이타 처리 *)
      for k := 0 to (rc - 1) do
      begin
         XArr[1] := vbnk_nm[k];                   //은행
         XArr[2] := vfunds_knd_nm[k];             //자금종류
         XArr[3] := vsvg_nm[k];                   //예금종목
         XArr[4] := vaccno[k];                    //계좌번호
         XArr[5] := FormatFloat('#,##0', To_Number(vremainder[k])); //예치원금
         XArr[6] := FormatFloat('#,##0.00', To_Number(vija_rat[k])); //이자율
         XArr[7] := FormatFloat('#,##0', To_Number(vtot_ija[k])); //총수입이자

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

procedure TGC3750R.QuickRep1NeedData(Sender: TObject; var MoreData: Boolean);
begin
   if (iIdx >= rc) and (f_old = '') then
   begin
      MoreData := False;
      iIdx := 0;
      Exit;
   end;

   Inc(iIdx);
   MoreData := True;
   qrlbl_fund_knd_nm.caption := '';
   qrlbl_svg_nm.caption := '';
   qrlbl_bnk_nm.caption := '';
   qrlbl_accno.caption := '';
   qrlbl_remainder.caption := '';
   qrlbl_ija_rat.caption := '';
   qrlbl_tot_ija.caption := '';

   if (f_old <> vbnk_nm[iIdx - 1]) and (f_old <> '') then
   begin
      qrlbl_ija_rat.caption := '소계';
      qrlbl_ija_rat.Color := $00CDFEFE;
      qrlbl_tot_ija.caption := FormatFloat('#,##0', f_tot1);
      qrlbl_tot_ija.Color := $00CDFEFE;
      (*총계금액에 가산함*)
      f_tot := f_tot + f_tot1;
      (* 소계 초기화 *)
      f_tot1 := 0;
      Dec(iIdx);
      f_old := '';
   end
   else
   begin
      if f_old = '' then
      begin
         f_old := vbnk_nm[iIdx - 1];
         qrlbl_bnk_nm.caption := vbnk_nm[iIdx - 1];
      end;

      qrlbl_ija_rat.Color := clWhite;
      qrlbl_tot_ija.Color := clWhite;
      qrlbl_fund_knd_nm.caption := vfunds_knd_nm[iIdx - 1];
      qrlbl_svg_nm.caption := vsvg_nm[iIdx - 1];
      qrlbl_accno.caption := vaccno[iIdx - 1];
      qrlbl_remainder.caption := FormatFloat('\#,##0', vremainder[iIdx - 1]);
      qrlbl_ija_rat.caption := FormatFloat('#,##0.00', vija_rat[iIdx - 1]);
      qrlbl_tot_ija.caption := FormatFloat('\#,##0', vtot_ija[iIdx - 1]);

      (* 소계금액에 가산함 *)
      f_tot1 := f_tot1 + vtot_ija[iIdx - 1];
   end;
end;

procedure TGC3750R.FormCreate(Sender: TObject);
begin
   rc := 0;
   iIdx := 0;
   f_tot := 0;
   PageFooterBand1.Height := 1;
end;

procedure TGC3750R.qrex_totPrint(sender: TObject; var Value: string);
begin
   Value := FormatFloat('\#,##0', f_tot);
end;

procedure TGC3750R.QuickRep1BeforePrint(Sender: TCustomQuickRep;
   var PrintReport: Boolean);
begin
   f_tot1 := 0;
   f_tot := 0;
end;

// 수입이자 명세서 출력을 위하여 자료 Select(결의일자별)

function TGC3750R.SelectPreIja(i_from_dte: string;
   i_to_dte: string;
   i_hospi: string;
   var funds_knd_nm: Variant;
   var svg_nm: Variant;
   var bnk_nm: Variant;
   var accno: Variant;
   var remainder: Variant;
   var ija_rat: Variant;
   var tot_ija: Variant): Integer;
var
   rowcnt, i: Integer;
   wADOQuery: TADOQuery;
   funds_knd_cd: Variant;
   svg_cd: Variant;
   bnk_cd: Variant;
   seqno: Variant;
   term: Integer;
const
   MAXROWS = 500;
begin
   funds_knd_nm := VarArrayCreate([0, MAXROWS], VarOleStr);
   svg_nm := VarArrayCreate([0, MAXROWS], VarOleStr);
   bnk_nm := VarArrayCreate([0, MAXROWS], VarOleStr);
   accno := VarArrayCreate([0, MAXROWS], VarOleStr);
   remainder := VarArrayCreate([0, MAXROWS], VarOleStr);
   ija_rat := VarArrayCreate([0, MAXROWS], VarOleStr);
   tot_ija := VarArrayCreate([0, MAXROWS], VarOleStr);
   // Key code
   funds_knd_cd := VarArrayCreate([0, MAXROWS], VarOleStr);
   svg_cd := VarArrayCreate([0, MAXROWS], VarOleStr);
   bnk_cd := VarArrayCreate([0, MAXROWS], VarOleStr);
   seqno := VarArrayCreate([0, MAXROWS], VarOleStr);
   i := 0;

   // 조회기간 일수
   term := TRUNC(StrToDate2(i_to_dte) - StrToDate2(i_from_dte)) + 1;

   try
      // ADOQuery Create
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GCCmnDMS.ADOConnection1;

      with wADOQuery do
      begin
         // 계좌기본정보를 가져온다...조회시작일자이전자료
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT A.FUNDS_KND_CD                FUNDS_KND_CD,                                          '
            + '        D.CODNAME                     FUNDS_KND_NM,                                          '
            + '        A.SVG_CD                      SVG_CD      ,                                          '
            + '        E.CODNAME                     SVG_NM      ,                                          '
            + '        A.BNK_CD                      BNK_CD      ,                                          '
            + '        F.CODNAME                     BNK_NM      ,                                          '
            + '        A.ACCNO                       ACCNO       ,                                          '
            + '        A.YR_RAT                      YR_RAT      ,                                          '
            + '        A.SEQNO                       SEQNO                                                  '
            + '  FROM                                                                                       '
            + '      CCCODEST D,  CCCODEST E,  CCCODEST F,                                                  '
            + '    (                                                                                        '
            + '      SELECT  A.FUNDS_KND_CD  FUNDS_KND_CD,                                                  '
            + '              A.BNK_CD        BNK_CD,                                                        '
            + '              A.SVG_CD        SVG_CD,                                                        '
            + '              A.SEQNO         SEQNO ,                                                        '
            + '              A.ACCNO         ACCNO,                                                         '
            + '              A.CONT_DTE      CONT_DTE,                                                      '
            + '              C.NEW_RAT       YR_RAT                                                         '
            + '        FROM  GCMSVMBT  A,                                                                   '
            + '              (                                                                              '
            + '                SELECT FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO, NEW_RAT                          '
            + '                  FROM GCMNIJAT                                                              '
            + '                 WHERE (FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + UPDT_DTE)                   '
            + '                    IN (SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(UPDT_DTE)        '
            + '                          FROM GCMNIJAT                                                      '
            + '                         WHERE UPDT_DTE <= ''' + i_from_dte + '''                                '
            + '                         GROUP BY FUNDS_KND_CD, SVG_CD, BNK_CD, SEQNO)                       '
            + '              ) C                                                                            '
            + '       WHERE A.SVG_CD IN (''D'', ''E'', ''F'', ''G'', ''H'')                                 '
            + '         AND A.CONT_DTE    <= ''' + i_from_dte + '''                                             '
            + '         AND A.HOSPI LIKE rtrim(''' + i_hospi + ''') + ''%''                                     '
            + '         AND C.FUNDS_KND_CD = A.FUNDS_KND_CD                                                 '
            + '         AND C.SVG_CD       = A.SVG_CD                                                       '
            + '         AND C.BNK_CD       = A.BNK_CD                                                       '
            + '         AND C.SEQNO        = A.SEQNO                                                        '
            + '         AND A.CLOSE_DTE IS NULL                                                             '
            + '     ) A                                                                                     '
            + 'WHERE A.FUNDS_KND_CD  = D.CCD                                                                '
            + '  AND A.SVG_CD        = E.CCD                                                                '
            + '  AND A.BNK_CD        = F.CCD                                                                '
            + '  AND D.CODEGUBN      = ''106''                                                              '
            + '  AND E.CODEGUBN      = ''108''                                                              '
            + '  AND F.CODEGUBN      = ''107''                                                              '
            + 'ORDER BY A.BNK_CD,A.FUNDS_KND_CD,  A.SVG_CD, A.ACCNO, A.SEQNO                                ';
         Open;
         while not eof do
         begin
            funds_knd_nm[i] := FieldByName('FUNDS_KND_NM').AsString;
            funds_knd_cd[i] := FieldByName('FUNDS_KND_CD').AsString;
            svg_nm[i] := FieldByName('SVG_NM').AsString;
            svg_cd[i] := FieldByName('SVG_CD').AsString;
            bnk_cd[i] := FieldByName('BNK_CD').AsString;
            bnk_nm[i] := FieldByName('BNK_NM').AsString;
            accno[i] := FieldByName('ACCNO').AsString;
            ija_rat[i] := FieldByName('YR_RAT').AsFloat;
            seqno[i] := FieldByName('SEQNO').AsString;

            Inc(i);
            Next;
         end;

         // RecordCount
         rowcnt := RecordCount;

         for i := 0 to rowcnt - 1 do
         begin
            // 예치원금 구하기 - 해지금액이 없으면 오늘,해당전표 이전모든 거래에 대한 합계 금액
            Close;
            Sql.Clear;
            SQL.Text := 'SELECT SUM(D_MONY - C_MONY) TOTAMT                                     '
               + '  FROM GCMSVTMT                                                        '
               + ' WHERE ( FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + FIS_DTE )            '
               + '    IN ( SELECT FUNDS_KND_CD + SVG_CD + BNK_CD + SEQNO + MAX(FIS_DTE)  '
               + '           FROM GCMSVTMT                                               '
               + '          WHERE FIS_DTE     <= ''' + i_from_dte + '''              '
               + '            AND FUNDS_KND_CD = ''' + funds_knd_cd[i] + '''              '
               + '            AND SVG_CD       = ''' + svg_cd[i] + '''              '
               + '            AND BNK_CD       = ''' + bnk_cd[i] + '''              '
               + '            AND SEQNO        = ''' + seqno[i] + '''              '
               + '          GROUP BY FUNDS_KND_CD,SVG_CD,BNK_CD,SEQNO )                  ';
            Open;
            remainder[i] := Fields[0].AsFloat;
            if RecordCount = 0 then
               remainder[i] := 0;

            // 예치원금이 없으면 해지시 원금인출금액 구하기
            if (remainder[i] = '0') then
            begin
               Close;
               Sql.Clear;
               SQL.Text := 'select GET_MONY                                      '
                  + '  from GCMSVEXT                                      '
                  + ' where FIS_DTE     <= ''' + i_from_dte + '''    '
                  + '   and FUNDS_KND_CD = ''' + funds_knd_cd[i] + '''    '
                  + '   and SVG_CD       = ''' + svg_cd[i] + '''    '
                  + '   and BNK_CD       = ''' + bnk_cd[i] + '''    '
                  + '   and SEQNO        = ''' + seqno[i] + '''    ';
               Open;
               remainder[i] := Fields[0].AsFloat;
               if RecordCount = 0 then
                  remainder[i] := 0;
            end;

            // 예상수입이자 = 예치원금 * 이율 * 일수 / 365
            tot_ija[i] := FormatFloat('#,##0', (remainder[i] * ija_rat[i] * term) / 365);
         end;                                     // end-for
      end;                                        // with

      // 조회건수를 넘긴다..
      Result := rowcnt;
   except
      Result := -1;
   end;
end;

end.
