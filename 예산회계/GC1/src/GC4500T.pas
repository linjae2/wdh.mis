unit GC4500T;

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
   ComCtrls,
   StdCtrls,
   ExtCtrls,
   Buttons,
   Db,
   DBClient,
   DBCtrls,
   DBGrids,
   Mask,
   ADODB;

type
   TGC4500S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      DS1: TDataSource;
      BitBtnSumPri: TBitBtn;
      BitBtnEnd: TBitBtn;
      Label1: TLabel;
      Label2: TLabel;
      Label5: TLabel;
      UpDown1: TUpDown;
      DBCHospi: TDBLookupComboBox;
      Med_FisYr: TMaskEdit;
      Med_Quarter: TEdit;
      BitBtnSel: TBitBtn;
      Panel4: TPanel;
      Label4: TLabel;
      Label9: TLabel;
      Label10: TLabel;
      Label12: TLabel;
      Label11: TLabel;
      st_TotCnt: TStaticText;
      st_SupMony: TStaticText;
      st_Tax: TStaticText;
      st_Mony: TStaticText;
      st_VendorCnt: TStaticText;
      BitBtnTextPri: TBitBtn;
      bbt_Excel: TBitBtn;
      BB_Printing: TBitBtn;
      CDSet1: TADOQuery;
      CDSet1CaRowNo: TIntegerField;
      CDSetSUM: TADOQuery;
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
      DBGrid1: TDBGrid;
      CDSetSUMOUT_COUNT: TIntegerField;
      CDSetSUMOUT_VENDOR_CNT: TIntegerField;
      CDSetSUMOUT_SUP_MONY: TBCDField;
      CDSetSUMOUT_TAX: TBCDField;
      CDSetSUMIN_COUNT: TIntegerField;
      CDSetSUMIN_VENDOR_CNT: TIntegerField;
      CDSetSUMIN_SUP_MONY: TBCDField;
      CDSetSUMIN_TAX: TBCDField;
      CDSetVendor: TADOQuery;
      SD_FormSave: TSaveDialog;
    Label3: TLabel;
    rgBizType: TRadioGroup;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure BitBtnSumPriClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure UpDown1Changing(Sender: TObject; var AllowChange: Boolean);
      procedure BitBtnTextPriClick(Sender: TObject);
      procedure BB_PrintingClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DBGrid1DrawColumnCell(Sender: TObject; const Rect: TRect;
         DataCol: Integer; Column: TColumn; State: TGridDrawState);
      procedure DBGrid1TitleClick(Column: TColumn);
      procedure EnterKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      IsPersonalSearch: Boolean;
      procedure DisplaySumMony;
   public
      { Public declarations }
   end;

const
  iPIDSIZE   = 13;   // 주민등록번호
  iBIZNOSIZE = 10;   // 사업자등록번호

var
   GC4500S: TGC4500S;

implementation

uses
   GCCmnDMT,
   GCCommon,
   mUtils,
   GC4500T1,
   GC4510T;

{$R *.DFM}

procedure TGC4500S.FormShow(Sender: TObject);
var
   iYear, iMonth, iDay: word;
begin
   DecodeDate(StrToDate(gSysDate_1), iYear, iMonth, iDay);
   Med_FisYr.Text := IntToStr(iYear);
   Med_Quarter.Text := IntToStr((iMonth - 1) div 3 + 1);
   UpDown1.Position := StrToInt(Med_Quarter.Text);
   DBCHospi.KeyValue := DBCHospi.ListSource.DataSet.FieldByName('CCD').Value;
   IsPersonalSearch := False;
end;

procedure TGC4500S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet07.Close;
   GCCmnDMS.CDSet07.Open;
end;

procedure TGC4500S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC4500S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT (CASE A.BUY_YN WHEN ''1'' THEN ''매출'' WHEN ''2'' THEN ''매입'' ELSE NULL END) BUY_YN,  '
                   + '        A.VENDOR_CD                       VENDOR_CD,                                              '
                   + '        B.VENDOR_NM                       VENDOR_NM,                                              '
                   + '        COUNT(1)                          COUNTS,                                                 '
                   + '        MAX(14 - LEN(CONVERT(VARCHAR, A.SUP_MONY)))     SPACE_CNT,                                '
                   + '        ISNULL(SUM(A.SUP_MONY),0)         SUP_MONY,                                               '
////// 2008-07-08 (*)
//                   + '        B.PRESI                           PRESI,                                                  '
                   + '        CASE WHEN LEN(RTRIM(A.VENDOR_CD)) = 13 THEN A.TEXT ELSE B.PRESI END PRESI,                '
////////////////////////
                   + '        ISNULL(SUM(A.TAX),0)              TAX,                                                    '
                   + '        ISNULL(SUM(A.MONY),0)             MONY,                                                   '
                   + '        B.BIZ_CLS                         BIZ_CLS,                                                '
                   + '        B.BIZ_TYPE                        BIZ_TYPE                                                '
                   + '   FROM GCTAXBLT A,                                                                               '
                   + '       (                                                                                          '
                   + '          SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1, BIZ_TYPE, BIZ_CLS            '
                   + '            FROM GEVNDIFT                                                                         '
                   + '           WHERE ISNULL(VALID, ''Y'') != ''N''                                                    '
                   + '       ) B                                                                                        '
                   + '  WHERE A.HOSPI      LIKE rtrim(''' + DBCHospi.KeyValue + ''') + ''%''                                '
                   + '    AND A.FIS_YR     = ''' + Med_FisYr.Text + '''                                               '
                   + '    AND A.QUARTER    = ''' + Med_Quarter.Text + '''                                               '
                   + '    AND A.BOOK_NO    > 0                                                                          '
                   + '    AND A.VENDOR_CD *= B.BIZSNO                                                                   '
/////// 2008-07-08 (+)
                   + '    AND LEN(RTRIM(A.VENDOR_CD)) = :iBizNoSize                                                     '
/////////////
/////// 2008-07-08 (*)
//                   + '  GROUP BY A.BUY_YN, A.VENDOR_CD, B.VENDOR_NM, B.PRESI, B.BIZ_CLS, B.BIZ_TYPE                     ';
                   + '  GROUP BY A.BUY_YN, A.VENDOR_CD, B.VENDOR_NM, CASE WHEN LEN(RTRIM(A.VENDOR_CD)) = 13 THEN A.TEXT ELSE B.PRESI END, B.BIZ_CLS, B.BIZ_TYPE                     ';
/////////////////////////////////////////

         SQLWriter(CDSet1);

/////// 2008-07-08 (+)
         if rgBizType.ItemIndex = 1 then
         begin
            CDSet1.Parameters.ParamByName('iBizNoSize').Value := iPIDSIZE;
            CDSet1VENDOR_CD.EditMask := '999999-9999999;0;_';
            DBGrid1.Columns[2].Title.Caption := '개인주민번호';
         end
         else begin
            CDSet1.Parameters.ParamByName('iBizNoSize').Value := iBIZNOSIZE;
            CDSet1VENDOR_CD.EditMask := '999-99-99999;0;_';
            DBGrid1.Columns[2].Title.Caption := '사업자등록번호'
         end;
///////////////
         Open;

      end;

      DisplaySumMony;
      IsPersonalSearch := rgBizType.ItemIndex = 1;

   finally
      CDSet1.EnableControls;
      CDSet1.Last;
      HideWait;
      DBGrid1.SetFocus;
   end;
end;

// 조회건수, 업체수, 공급가액, 세액, 합계의 합계를 구한다.

procedure TGC4500S.DisplaySumMony;
begin
   // 업체수와 총금액을 구한다.
   with CDSetVendor do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select COUNT(1)                       CNT,                             '
                + '        COUNT(DISTINCT a.VENDOR_CD)    VENDOR_CNT,                      '
                + '        SUM(a.SUP_MONY)                SUP_MONY,                        '
                + '        SUM(a.TAX)                     TAX,                             '
                + '        SUM(a.MONY)                    MONY                             '
                + '   from GCTAXBLT a,                                                     '
                + '       (                                                                '
                + '            select VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1   '
                + '              from GEVNDIFT                                             '
                + '             where ISNULL(VALID, ''Y'') != ''N''                        '
                + '       ) b                                                              '
                + '  WHERE a.HOSPI      LIKE rtrim(''' + DBCHospi.KeyValue + ''') + ''%''      '
                + '    AND a.FIS_YR     = ''' + Med_FisYr.Text + '''                     '
                + '    AND a.QUARTER    = ''' + Med_Quarter.Text + '''                     '
                + '    AND a.VENDOR_CD *= b.BIZSNO                                         '
/////// 2008-07-08 (+)
                + '    AND LEN(RTRIM(a.VENDOR_CD)) = :iBizNoSize                           '
/////////////
                + '    AND a.BOOK_NO > 0                                                   '
                + '    AND a.SEQNO > 0                                                     ';

      SQLWriter(CDSetVendor);

/////// 2008-07-08 (+)
      if rgBizType.ItemIndex = 1 then
         CDSetVendor.Parameters.ParamByName('iBizNoSize').Value := iPIDSIZE
      else
         CDSetVendor.Parameters.ParamByName('iBizNoSize').Value := iBIZNOSIZE;
///////////////

      Open;

      // 총건수, 업체수, 공급가액, 세액, 금액을 Display
      st_TotCnt.Caption := InsertComma(IntToStr(FieldByName('CNT').AsInteger));

      st_VendorCnt.Caption := InsertComma(IntToStr(FieldByName('VENDOR_CNT').AsInteger));

      st_SupMony.Caption := Format('%m', [FieldByName('SUP_MONY').AsFloat]);
      st_Tax.Caption := Format('%m', [FieldByName('TAX').AsFloat]);
      st_Mony.Caption := Format('%m', [FieldByName('MONY').AsFloat]);
   end;
end;

procedure TGC4500S.BitBtnSumPriClick(Sender: TObject);
var
   wYY, wMM, wDD: Word;
begin
   if (not CDSet1.Active) then
      Exit;

   try
      ShowWait(005);
      Application.ProcessMessages;

      CDSet1.DisableControls;

      Application.CreateForm(TGC4500S1, GC4500S1);
      // CDSet Copy
      GC4500S1.CDSet1.Clone(CDSet1);

      with GC4500S1 do
      begin
         Qrl_Hospi.Caption := SNUDH_NM + ' ' + DBCHospi.Text;
         Qrl_Year.Caption := Copy(Med_FisYr.Text, 3, 2) + ' 년 ' + Med_Quarter.Text + ' 분기';
         DecodeDate(Now, wYY, wMM, wDD);
         Qrl_Date.Caption := Copy(IntToStr(wYY), 3, 2) + '/' + Format('%2.2d', [wMM])
            + '/' + Format('%2.2d', [wDD]);

         qrlblBizType.Caption := DBGrid1.Columns[2].Title.Caption;

      end;

      GC4500S1.QuickRep1.Preview;

   finally
      GC4500S1 := nil;
      GC4500S1.Free;
      CDSet1.EnableControls;
      CDSet1.Last;
   end;
end;

procedure TGC4500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC4500S := nil;
end;

procedure TGC4500S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC4500S.UpDown1Changing(Sender: TObject;
   var AllowChange: Boolean);
begin
   AllowChange := True;
end;

procedure TGC4500S.BitBtnTextPriClick(Sender: TObject);
begin
   if (not CDSet1.Active) then
      Exit;
   CreateChildForm(TForm(GC4510S), TGC4510S);
end;

procedure TGC4500S.BB_PrintingClick(Sender: TObject);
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
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

//// 2008-07-08(+)
   if IsPersonalSearch then
   begin
      MessageDlg('사업자구분을 사업자로 선택하시고, 조회 후 저장 하십시오. ', mtInformation, [mbOK], 0);
      exit;
   end;
//////////////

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
         SQL.Text := ' select a.CNT               OUT_COUNT,                            '
                   + '        a.VENDOR_CNT        OUT_VENDOR_CNT,                       '
                   + '        a.SUP_MONY          OUT_SUP_MONY,                         '
                   + '        a.TAX               OUT_TAX,                              '
                   + '        b.CNT               IN_COUNT,                             '
                   + '        b.VENDOR_CNT        IN_VENDOR_CNT,                        '
                   + '        b.SUP_MONY          IN_SUP_MONY,                          '
                   + '        b.TAX               IN_TAX                                '
                   + '  from                                                            '
                   + '      (                                                           '
                   + '        SELECT COUNT(1)                            CNT,           '
                   + '               COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,    '
                   + '               ISNULL(SUM(SUP_MONY),0)             SUP_MONY,      '
                   + '               ISNULL(SUM(TAX),0)                  TAX            '
                   + '          FROM GCTAXBLT                                           '
                   + '         where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''            '
                   + '           and FIS_YR  = ''' + Med_FisYr.Text + '''            '
                   + '           and QUARTER = ''' + Med_Quarter.Text + '''            '
                   + '           and BUY_YN  = ''1''                                    '
                   + '           and BOOK_NO > 0                                        '
                   + '           and MTR_CLS_CD < ''9''                                 '
/////// 2008-07-08 (+)
                   + '           and LEN(RTRIM(VENDOR_CD)) = :iBizNoSize              '
/////////////

                   + '      ) a,                                                        '
                   + '      (                                                           '
                   + '        SELECT COUNT(1)                            CNT,           '
                   + '               COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,    '
                   + '               ISNULL(SUM(SUP_MONY),0)             SUP_MONY,      '
                   + '               ISNULL(SUM(TAX),0)                  TAX            '
                   + '          FROM GCTAXBLT                                           '
                   + '         where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''            '
                   + '           and FIS_YR  = ''' + Med_FisYr.Text + '''            '
                   + '           and QUARTER = ''' + Med_Quarter.Text + '''            '
                   + '           and BOOK_NO > 0                                        '
                   + '           and BUY_YN  = ''2''                                    '
                   + '           and MTR_CLS_CD < ''9''                                 '
/////// 2008-07-08 (+)
                   + '           and LEN(RTRIM(VENDOR_CD)) = :iBizNoSize1               '
/////////////

                   + '      ) b                                                         ';

/////// 2008-07-08 (+)
         if rgBizType.ItemIndex = 1 then
         begin
            CDSetSum.Parameters.ParamByName('iBizNoSize').Value  := iPIDSIZE;
            CDSetSum.Parameters.ParamByName('iBizNoSize1').Value := iPIDSIZE;
         end
         else begin
            CDSetSum.Parameters.ParamByName('iBizNoSize').Value  := iBIZNOSIZE;
            CDSetSum.Parameters.ParamByName('iBizNoSize1').Value := iBIZNOSIZE;
         end;
///////////////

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
         sStartDate := Copy(BeginOfQuarter(StrToInt(Med_FisYr.Text), StrToInt(Med_Quarter.Text)), 3, 6);
         sEndDate := Copy(EndOfQuarter(StrToInt(Med_FisYr.Text), StrToInt(Med_Quarter.Text)), 3, 6);

         // 표지생성
         TextLine := Format('%1s',   ['7']) +
                     Format('%-10s', [Replace(gBIZSNO, '-', '')]) +
                     Format('%-30s', [SNUDH_NM]) +
                     Format('%-15s', [Trim(Copy(gPRESI, 1, 15))]) +
                     Format('%-45s', [Trim(Copy(gADDR, 1, 45))]) +
                     Format('%-17s', [Trim(Copy(gBIZ_CLS, 1, 17))]) +
                     Format('%-25s', [Trim(Copy(gBIZ_TYPE, 1, 25))]) +
                     Format('%-12s', [sStartDate + sEndDate]) +
                     Format('%-6s',  [sEndDate]) +
                     Format('%9s',   ['']);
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
                            Replace(Format('%73.73d', [0]), ' ', '0'); // 주민번호 발생분에 대해서 공란을 모두 0 값으로 처리. Max 170 까지...
               // 주민번호발행분은 데이타 처리 하지 않음 (2005-02-23)
{
               Format('%7.7d',          [OUTVendorCnt])                +
               Format('%7.7d',          [OUTCount])                    +
               Replace(Format('%15.f',  [OUTSupMony]), ' ', '0' )      +
               Replace(Format('%14.f',  [OUTTax]),     ' ', '0' )      +
               Format('%30s',           ['']);
              }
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
            TextLine := Format('%1s',   [BuyYn]) +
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
                        Format('%1s',  ['0']) +
                        Format('%1s',  ['0']) +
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

procedure TGC4500S.CDSet1CalcFields(DataSet: TDataSet);
begin
   {
      // 마우스로 스크롤했을때 순번이 제대로 표시되지 않는 오류때문에
      // drawcell에 코딩함.
      if CDSet1.RecNo > 0 then
         CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecNo
      else
         CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount;
   }

end;

procedure TGC4500S.DBGrid1DrawColumnCell(Sender: TObject;
   const Rect: TRect; DataCol: Integer; Column: TColumn;
   State: TGridDrawState);
begin
   if DataCol = 0 then
      TDbgrid(Sender).Canvas.TextOut(Rect.Left, Rect.Top, intTostr(CDSet1.RecNo));
end;

procedure TGC4500S.DBGrid1TitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC4500S.EnterKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);

   if (Key = vk_Delete) and (Sender = DBCHospi) then
      DBCHospi.KeyValue := EmptyStr;
end;

end.
