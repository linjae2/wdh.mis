unit GC4510T;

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
   ExtCtrls,
   Db,
   DBClient,
   StdCtrls,
   Buttons,
   Printers,
   ComCtrls,
   ADODB;

type
   TGC4510S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      BB_Printing: TBitBtn;
      BB_PrintSetUp: TBitBtn;
      BitBtnEnd: TBitBtn;
      PD_Print: TPrintDialog;
      mm_Report: TRichEdit;
      lblCount: TLabel;
      SD_FormSave: TSaveDialog;
      CDSetSUM: TADOQuery;
      CDSetSUMTITLE: TIntegerField;
      CDSetSUMOUT_COUNT: TIntegerField;
      CDSetSUMOUT_VENDOR_CNT: TIntegerField;
      CDSetSUMOUT_SUP_MONY: TBCDField;
      CDSetSUMOUT_TAX: TBCDField;
      CDSetSUMIN_COUNT: TIntegerField;
      CDSetSUMIN_VENDOR_CNT: TIntegerField;
      CDSetSUMIN_SUP_MONY: TBCDField;
      CDSetSUMIN_TAX: TBCDField;
      CDSet1: TADOQuery;
      CDSet1CaRowNo: TIntegerField;
      CDSet1BUY_YN: TStringField;
      CDSet1VENDOR_CD: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1COUNTS: TIntegerField;
      CDSet1SPACE_CNT: TIntegerField;
      CDSet1SUP_MONY: TBCDField;
      CDSet1PRESI: TStringField;
      CDSet1TAX: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1BIZ_CLS: TStringField;
      CDSet1BIZ_TYPE: TStringField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BB_PrintingClick(Sender: TObject);
      procedure BB_PrintSetUpClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
   private
      procedure PrintDisketReport;
      procedure TitlePrint(wBuyYn: string; wPage: string);
   public
      { Public declarations }
   end;

var
   GC4510S: TGC4510S;

implementation

{$R *.DFM}

uses GC4500T,
   GCCommon,
   GCCmnDMT,
   mUtils;

// 화면뜰때

procedure TGC4510S.FormShow(Sender: TObject);
begin
   CDSet1.Clone(GC4500S.CDSet1);

   try
      ShowWait(108);
      Application.ProcessMessages;

      PrintDisketReport;
   finally
      HideWait;
   end;
end;

// 화면 닫기

procedure TGC4510S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC4510S := nil;
end;

// 일련번호 계산

procedure TGC4510S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.RecNo > 0 then
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecNo
   else
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount + 1;
end;

// 종료

procedure TGC4510S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 인쇄

procedure TGC4510S.BB_PrintingClick(Sender: TObject);
var
   yy, mm, dd: Word;
   ATextFile: TextFile;
   TextLine: string;
   TextGubun: string;
   Gubun: string;
   BuyYn: string;
   RegDte: string;
   SeqNo: Integer;
   OutVendorCnt: Integer;
   OutCount: Integer;
   OutSupMony: Double;
   OutTax: Double;
   InVendorCnt: Integer;
   InCount: Integer;
   InSupMony: Double;
   InTax: Double;
   BookNO: string;
   sStartDate: string;
   sEndDate: string;
   wSupMony: string;
   wTax: string;
   wTemp: string;
   wBizNo: string;
const
   Mark: array[0..9] of string = ('}', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R');
begin
   SeqNo := 0;
   OutVendorCnt := 0;
   OutCount := 0;
   OutSupMony := 0;
   OutTax := 0;
   InVendorCnt := 0;
   InCount := 0;
   InSupMony := 0;
   InTax := 0;
   wSupMony := '';
   wTax := '';

   try
      // 파일명 수정 K + 사업자등록번호7자리.나머지3자리 (2004-09-20)
      wBizNo := 'K' + Copy(Replace(gBIZSNO, '-', ''), 1, 7) + '.' + Copy(Replace(gBIZSNO, '-', ''), 8, 3);

      SD_FormSave.FileName := wBizNo;
      if not SD_FormSave.Execute then
         exit;

      System.Assign(ATextFile, wBizNo);

      Rewrite(ATextFile);                         // 택스트파일 생성

      Gubun := '';
      DecodeDate(Date, yy, mm, dd);
      RegDte := DateToStr2(Date);
      RegDte := Copy(RegDte, 3, 6);

      // 매출,매입분 합계자료 조회
      with CDSetSum do
      begin
         Close;
         SQl.Clear;
         SQL.Text := ' select SUM(a.OUT_COUNT)               OUT_COUNT,			                  	'
            + '        SUM(a.OUT_VENDOR_CNT)          OUT_VENDOR_CNT,                     '
            + '        SUM(a.OUT_SUP_MONY)            OUT_SUP_MONY,                       '
            + '        SUM(a.OUT_TAX)                 OUT_TAX,                            '
            + '        SUM(a.IN_COUNT)                IN_COUNT,                           '
            + '        SUM(a.IN_VENDOR_CNT)           IN_VENDOR_CNT,                      '
            + '        SUM(a.IN_SUP_MONY)             IN_SUP_MONY,                        '
            + '        SUM(a.IN_TAX)                  IN_TAX                              '
            + '   from (                                                                  '
            + '         select 1                           TITLE,                         '
            + '                COUNT(1)                    OUT_COUNT,                     '
            + '                COUNT(distinct VENDOR_CD)   OUT_VENDOR_CNT,                '
            + '                SUM(SUP_MONY)               OUT_SUP_MONY,                  '
            + '                SUM(TAX)                    OUT_TAX,                       '
            + '                0                           IN_COUNT,                      '
            + '                0                           IN_VENDOR_CNT,                 '
            + '                0                           IN_SUP_MONY,                   '
            + '                0                           IN_TAX                         '
            + '           from GCTAXBLT                                                   '
            + '          where HOSPI     LIKE ''' + GC4500S.DBCHospi.KeyValue + '%''          '
            + '            and FIS_YR    = ''' + GC4500S.Med_FisYr.Text + '''          '
            + '            and QUARTER   = ''' + GC4500S.Med_Quarter.Text + '''          '
            + '            and BUY_YN    = ''1''                                          '
            + '            and MTR_CLS_CD IS NOT NULL                                     '
            + '            and BOOK_NO > 0                                                '
            + '            and SEQNO > 0                                                  '
            + '            and MTR_CLS_CD < ''4''                                         '
            + '          union                                                            '
            + '         select 1                           TITLE,                         '
            + '                0                           OUT_COUNT,                     '
            + '                0                           OUT_VENDOR_CNT,                '
            + '                0                           OUT_SUP_MONY,                  '
            + '                0                           OUT_TAX,                       '
            + '                COUNT(1)                    IN_COUNT,                      '
            + '                COUNT(distinct VENDOR_CD)   IN_VENDOR_CNT,                 '
            + '                SUM(SUP_MONY)               IN_SUP_MONY,                   '
            + '                SUM(TAX)                    IN_TAX                         '
            + '           from GCTAXBLT                                                   '
            + '          where HOSPI     LIKE ''' + GC4500S.DBCHospi.KeyValue + '%''          '
            + '            and FIS_YR    = ''' + GC4500S.Med_FisYr.Text + '''          '
            + '            and QUARTER   = ''' + GC4500S.Med_Quarter.Text + '''          '
            + '            and BUY_YN    = ''2''                                          '
            + '            and MTR_CLS_CD IS NOT NULL                                     '
            + '            and MTR_CLS_CD < ''4''                                         '
            + '            and BOOK_NO > 0                                                '
            + '            and SEQNO > 0                                                  '
            + '          union                                                            '
            + '         select 2                            TITLE,                        '
            + '                COUNT(1)                     OUT_COUNT,                    '
            + '                COUNT(distinct VENDOR_CD)    OUT_VENDOR_CNT,               '
            + '                SUM(SUP_MONY)                OUT_SUP_MONY,                 '
            + '                SUM(TAX)                     OUT_TAX,                      '
            + '                0                            IN_COUNT,                     '
            + '                0                            IN_VENDOR_CNT,                '
            + '                0                            IN_SUP_MONY,                  '
            + '                0                            IN_TAX                        '
            + '           from GCTAXBLT                                                   '
            + '          where HOSPI     LIKE ''' + GC4500S.DBCHospi.KeyValue + '%''          '
            + '            and FIS_YR    = ''' + GC4500S.Med_FisYr.Text + '''          '
            + '            and QUARTER   = ''' + GC4500S.Med_Quarter.Text + '''          '
            + '            and BUY_YN    = ''1''                                          '
            + '            and MTR_CLS_CD IS NOT NULL                                     '
            + '            and MTR_CLS_CD = ''7''                                         '
            + '            and BOOK_NO > 0                                                '
            + '            and SEQNO > 0                                                  '
            + '          union                                                            '
            + '         select 2                           TITLE,                         '
            + '                0                           OUT_COUNT,                     '
            + '                0                           OUT_VENDOR_CNT,                '
            + '                0                           OUT_SUP_MONY,                  '
            + '                0                           OUT_TAX,                       '
            + '                COUNT(1)                    IN_COUNT,                      '
            + '                COUNT(distinct VENDOR_CD)   IN_VENDOR_CNT,                 '
            + '                SUM(SUP_MONY)               IN_SUP_MONY,                   '
            + '                SUM(TAX)                    IN_TAX                         '
            + '           from GCTAXBLT                                                   '
            + '          where HOSPI     LIKE ''' + GC4500S.DBCHospi.KeyValue + '%''          '
            + '            and FIS_YR    = ''' + GC4500S.Med_FisYr.Text + '''          '
            + '            and QUARTER   = ''' + GC4500S.Med_Quarter.Text + '''          '
            + '            and BUY_YN    = ''2''                                          '
            + '            and MTR_CLS_CD IS NOT NULL                                     '
            + '            and MTR_CLS_CD = ''7''                                         '
            + '            and BOOK_NO > 0                                                '
            + '            and SEQNO > 0                                                  '
            + '        ) a                                                                ';
         Open;
      end;

      OutVendorCnt := CDSetSum.FieldByName('OUT_VENDOR_CNT').AsInteger;
      OutCount := CDSetSum.FieldByName('OUT_COUNT').AsInteger;
      OutSupMony := CDSetSum.FieldByName('OUT_SUP_MONY').AsFloat;
      OutTax := CDSetSum.FieldByName('OUT_TAX').AsFloat;
      InVendorCnt := CDSetSum.FieldByName('IN_VENDOR_CNT').AsInteger;
      InCount := CDSetSum.FieldByName('IN_COUNT').AsInteger;
      InSupMony := CDSetSum.FieldByName('IN_SUP_MONY').AsFloat;
      InTax := CDSetSum.FieldByName('IN_TAX').AsFloat;

      with CDSet1 do
      begin
         DisableControls;
         First;

         // 계산서구분
         Gubun := FieldByName('BUY_YN').AsString;
         // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
         sStartDate := Copy(BeginOfQuarter(StrToInt(GC4500S.Med_FisYr.Text), StrToInt(GC4500S.Med_Quarter.Text)), 3, 6);
         sEndDate := Copy(EndOfQuarter(StrToInt(GC4500S.Med_FisYr.Text), StrToInt(GC4500S.Med_Quarter.Text)), 3, 6);

         // 표지생성
         TextLine := Format('%1s', ['7']) +
            Format('%-10s', [Replace(gBIZSNO, '-', '')]) +
         Format('%-30s', [SNUDH_NM]) +
            Format('%-15s', [Trim(Copy(gPRESI, 1, 15))]) +
         Format('%-45s', [Trim(Copy(gADDR, 1, 45))]) +
         Format('%-17s', [Trim(Copy(gBIZ_CLS, 1, 17))]) +
         Format('%-25s', [Trim(Copy(gBIZ_TYPE, 1, 25))]) +
         Format('%-12s', [sStartDate + sEndDate]) +
            Format('%-6s', [sEndDate]) +
            Format('%9s', ['']);
         // 표지쓰기
         WriteLn(ATextFile, TextLine);

         while not eof do
         begin
            // 기초자료
            TextGubun := '';
            TextLine := '';

            if FieldByName('BUY_YN').AsString = '매출' then
            begin
               BuyYn := '1';
               BookNo := '9001';
            end
            else
               if FieldByName('BUY_YN').AsString = '매입' then
            begin
               BuyYn := '2';
               BookNo := '9501';
            end;

            if Gubun <> FieldByName('BUY_YN').AsString then
            begin
               SeqNo := 0;

               // 매출합계자료 생성
               TextGubun := Format('%1s', ['3']) +
                  Format('%-10s', [Replace(gBIZSNO, '-', '')]) +
               Format('%7.7d', [OUTVendorCnt]) +
                  Format('%7.7d', [OUTCount]) +
                  Replace(Format('%15.f', [OUTSupMony]), ' ', '0') +
                  Replace(Format('%14.f', [OUTTax]), ' ', '0') +
                  Format('%7.7d', [OUTVendorCnt]) +
                  Format('%7.7d', [OUTCount]) +
                  Replace(Format('%15.f', [OUTSupMony]), ' ', '0') +
                  Replace(Format('%14.f', [OUTTax]), ' ', '0') +
                  Format('%7.7d', [OUTVendorCnt]) +
                  Format('%7.7d', [OUTCount]) +
                  Replace(Format('%15.f', [OUTSupMony]), ' ', '0') +
                  Replace(Format('%14.f', [OUTTax]), ' ', '0') +
                  Format('%30s', ['']);
            end;

            SeqNo := SeqNo + 1;

            // 마이너스금액일 경우 처리 (2004-09-21)
            if FieldByName('SUP_MONY').AsFloat >= 0 then
               wSupMony := Replace(Format('%14.f', [FieldByName('SUP_MONY').AsFloat]), ' ', '0')
            else
            begin
               wTemp := FloatToStr(ABS(FieldByName('SUP_MONY').AsFloat));
               wSupMony := Copy(wTemp, 1, Length(wTemp) - 1);
               wSupMony := wSupMony + Mark[StrToInt(Copy(wTemp, Length(wTemp), 1))];
            end;

            // 마이너스금액일 경우 처리 (2004-09-21)
            if FieldByName('TAX').AsFloat >= 0 then
               wTax := Replace(Format('%13.f', [FieldByName('TAX').AsFloat]), ' ', '0')
            else
            begin
               wTemp := FloatToStr(ABS(FieldByName('TAX').AsFloat));
               wTax := Copy(wTemp, 1, Length(wTemp) - 1);
               wTax := wTax + Mark[StrToInt(Copy(wTemp, Length(wTemp), 1))];
            end;

            // 자릿수만큼 텍스트화일을 생성한다.
            TextLine := Format('%1s', [BuyYn]) +
               Format('%-10s', [Replace(gBIZSNO, '-', '')]) +
            Format('%4.4d', [SeqNo]) +
               Format('%-10s', [FieldByName('VENDOR_CD').AsString]) +
            Format('%-30s', [Trim(Copy(FieldByName('VENDOR_NM').AsString, 1, 30))]) +
            Format('%-17s', [Trim(Copy(FieldByName('BIZ_CLS').AsString, 1, 17))]) +
            Format('%-25s', [Trim(Copy(FieldByName('BIZ_TYPE').AsString, 1, 25))]) +
            Format('%7.7d', [FieldByName('COUNTS').AsInteger]) +
            Format('%2.2d', [14 - Length(FloatToStr(FieldByName('SUP_MONY').AsFloat))]) +
            Replace(Format('%14s', [wSupMony]), ' ', '0') +
               Replace(Format('%13s', [wTax]), ' ', '0') +
               Format('%1s', ['0']) +
               Format('%1s', ['0']) +
               Format('%-4s', [BookNo]) +
               Format('%-3s', ['101']) +
               Format('%28s', ['']);

            // 계산서구분 쓰기
            if TextGubun <> '' then
               WriteLn(ATextFile, TextGubun);
            // 조회자료 쓰기
            WriteLn(ATextFile, TextLine);

            Gubun := FieldByName('BUY_YN').AsString;
            Next;
         end;                                     // while
         EnableControls;
         Last;
      end;                                        // with

      // 매입에 대한 구분 라인 쓰기
      if BuyYn = '2' then
      begin
         // 매입합계자료 생성
         TextGubun := Format('%1s', ['4']) +
            Format('%-10s', [Replace(gBIZSNO, '-', '')]) +
         Format('%7.7d', [INVendorCnt]) +
            Format('%7.7d', [INCount]) +
            Replace(Format('%15.f', [INSupMony]), ' ', '0') +
            Replace(Format('%14.f', [INTax]), ' ', '0') +
            Format('%116s', ['']);
         WriteLn(ATextFile, TextGubun);
      end;

      System.Close(ATextFile);
      MessageDlg('[' + wBizNo + '] 로 저장이 완료되었습니다.', mtInformation, [mbOK], 0);

   except
      MessageDlg('세금계산서 파일 저장 중 오류가 발생하였습니다.', mtInformation, [mbOK], 0);
   end;
end;

// 프린터설정

procedure TGC4510S.BB_PrintSetUpClick(Sender: TObject);
var
   i, j, k, LineLen: Integer;
   wLineStr: string;
begin
   try
      Screen.Cursor := crHourGlass;
      LineLen := 0;

      Printer.Orientation := poLandScape;

      if not PD_Print.Execute then
         System.Exit;

      // 인쇄매수만큼 작성한다.
      for k := 1 to PD_Print.Copies do
      begin
         // Memo Content Print
         j := 0;
         Printer.BeginDoc;
         Printer.Canvas.Font.Name := '굴림체';
         Printer.Canvas.Font.Size := 8;

         for i := 0 to mm_Report.Lines.Count - 1 do
         begin
            wLineStr := mm_Report.Lines[i];
            LineLen := length(wLineStr);
            if (LineLen > 0) and (mm_Report.Lines[i][1] = #$C) then
            begin
               // New Page
               Printer.NewPage;
               if mm_Report.Lines[i][1] = #$C then
                  wLineStr := '';
               if LineLen > 1 then
                  wLineStr := Copy(wLineStr, 2, LineLen);
               j := 0;
            end;
            Printer.Canvas.TextOut(20, 100 * j + 10, wLineStr);
            j := j + 1;
         end;
         Printer.EndDoc;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 디스켓 제출 집계표 1

procedure TGC4510S.PrintDisketReport;
var
   wSeqNo: Integer;
   nCnt, wCnt, wPage: Integer;
   wSupMony, wTax: Extended;
   sData, sData1: string;
   wBuyYn: string;
   wVendor: string;
begin
   wCnt := 0;
   wSupMony := 0;
   wTax := 0;
   nCnt := 0;
   wPage := 0;
   wSeqNo := 0;
   sData := '';
   sData1 := '';
   wBuyYn := '';

   with CDSet1 do
   begin
      Open;
      DisableControls;
      First;
      wBuyYn := FieldByName('BUY_YN').AsString;

      while not eof do
      begin
         // 자료구분이 변경될 떄 페이지를 바꾼다.
         if (wBuyYn <> FieldByName('BUY_YN').AsString) then
         begin
            mm_Report.Lines.Add(#$C);
            wSeqNo := 0;
            nCnt := 0;
         end;

         // 12건이 되면 페이지를 바꾼다.
         if nCnt = 0 then
         begin
            wBuyYn := FieldByName('BUY_YN').AsString;
            wPage := wPage + 1;
            TitlePrint(wBuyYn, IntToStr(wPage));
         end;

         // 일련버호, 건수, 공급가액, 세액
         wSeqNo := wSeqNo + 1;
         wCnt := FieldByName('COUNTS').AsInteger;
         wSupMony := FieldByName('SUP_MONY').AsFloat;
         wTax := FieldByName('TAX').AsFloat;
         wVendor := Copy(FieldByName('VENDOR_CD').AsString, 1, 3) + '-' +
            Copy(FieldByName('VENDOR_CD').AsString, 4, 2) + '-' +
            Copy(FieldByName('VENDOR_CD').AsString, 6, 5);

         // 윗 데이타
         sData := '                                     ' +
            Format('%-54s', [FieldByName('VENDOR_NM').AsString]) +
         Format('%-10s', [FieldByName('PRESI').AsString]) +
         '                      ' +
            Format('%-27s', [FieldByName('BIZ_TYPE').AsString]) +
         Format('%-10s', [FieldByName('BIZ_CLS').AsString]);

         // 아래라인 데이타
         sData1 := Format('%9d', [wSeqNo]) +
            '            ' +
            Format('%-15s', [wVendor]) +
            '  ' +
            Format('%7d', [FieldByName('COUNTS').AsInteger]) +
         '           ' +
            Format('%27s', [InsertComma(FloatToStr(wSupMony))]) +
         '       ' +
            Format('%25s', [InsertComma(FloatToStr(wTax))]);

         nCnt := nCnt + 1;

         // Data Print
         mm_Report.Lines.Add('  ' + sData);
         mm_Report.Lines.Add('  ' + sData1);
         mm_Report.Lines.Add('       ' +
            '----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------');
         // 페이지 구분
         if nCnt > 11 then
         begin
            mm_Report.Lines.Add(#$C);
            nCnt := 0;
         end;

         wBuyYn := FieldByName('BUY_YN').AsString;
         Next;
      end;
   end;

   CDSet1.EnableControls;
   LblCount.Caption := '총 PAGE : ' + IntToStr(wPage);
end;

// Page Title Print

procedure TGC4510S.TitlePrint(wBuyYn: string; wPage: string);
var
   wYY, wMM, wDD: Word;
   wQuarter, wDate: string;
   wSpace: string;
begin
   DecodeDate(Now, wYY, wMM, wDD);
   wQuarter := Copy(GC4500S.Med_FisYr.Text, 3, 2) + ' 년 ' + GC4500S.Med_Quarter.Text + ' 분 기';
   wDate := Copy(IntToStr(wYY), 3, 2) + '/' + Format('%2.2d', [wMM])
      + '/' + Format('%2.2d', [wDD]);
   wSpace := Format('%7s', ['']);

   with mm_Report do
   begin
      Lines.Add(wSpace + '<SAV520R>                                                              ====================================================');
      Lines.Add(wSpace + '                                                                        세    금    계    산    서          합    계    표 ');
      Lines.Add(wSpace + '                                                                       ====================================================');
      Lines.Add(wSpace + SNUDH_NM
         + Format('%150s', [''])
         + 'DATE : ' + Format('%8s', [wDate]));

      Lines.Add(wSpace + '년  도 : ' + Format('%12s', [wQuarter])
         + '    '
         + '구 분 : ' + Format('%-4s', [wBuyYn])
         + Format('%130s', [''])
         + 'PAGE : ' + Format('%8s', [wPage]));

      Lines.Add(wSpace + '========================================================================================================================================================================================');
      Lines.Add(wSpace + '                                         상       호                                  성  명                          업    태                       종         목                      ');
      Lines.Add(wSpace + '일 련   자 료   거래자          --------------------------------------------------------------------------------------------------------------------------------------------------------');
      Lines.Add(wSpace + '번 호   구 분   등록번호        세 금 계 산 서 매 수         공   급   가   액                     세       액     권 번 호    페 이 지          주 류 코 드 도 매      소  매          ');
      Lines.Add(wSpace + '========================================================================================================================================================================================');
   end;
end;

end.
