unit GC6500T;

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
   TGC6500S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      DS1: TDataSource;
      BitBtnSumPri: TBitBtn;
      BitBtnEnd: TBitBtn;
      Label1: TLabel;
      DBCHospi: TDBLookupComboBox;
      BitBtnSel: TBitBtn;
      Panel4: TPanel;
      Label4: TLabel;
      Label12: TLabel;
      Label11: TLabel;
      st_TotCnt: TStaticText;
      st_Mony: TStaticText;
      st_VendorCnt: TStaticText;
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
      CDSetVendor: TADOQuery;
      SD_FormSave: TSaveDialog;
      Label3: TLabel;
      Label2: TLabel;
      Dtp_FromDte: TDateTimePicker;
      Dtp_ToDte: TDateTimePicker;
      bbtnDateSelector: TBitBtn;
    Label5: TLabel;
    rgBizType: TRadioGroup;
      procedure BitBtnEndClick(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnSumPriClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure UpDown1Changing(Sender: TObject; var AllowChange: Boolean);
      procedure BB_PrintingClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBCHospiKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbtnDateSelectorClick(Sender: TObject);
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
   GC6500S: TGC6500S;

implementation

uses GCCmnDMT,
   GCCommon,
   mUtils,
   GC6500T1;

{$R *.DFM}

procedure TGC6500S.FormShow(Sender: TObject);
begin
   Dtp_FromDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-01-01');
   Dtp_ToDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-12-31');
   DBCHospi.KeyValue := DBCHospi.ListSource.DataSet.FieldByName('CCD').Value;
   IsPersonalSearch := False;
end;

procedure TGC6500S.FormCreate(Sender: TObject);
begin
   GCCmnDMS.CDSet07.Close;
   GCCmnDMS.CDSet07.Open;
end;

procedure TGC6500S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;
///////////// 2008-07-08 (*)
{
procedure TGC6500S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT (CASE A.BUY_YN WHEN ''1'' THEN ''매출'' WHEN ''2'' THEN ''매입'' ELSE NULL END) BUY_YN,  ' + #13#10
            + '        A.VENDOR_CD                       VENDOR_CD,                                              '       + #13#10
            + '        B.VENDOR_NM                       VENDOR_NM,                                              '       + #13#10
            + '        COUNT(1)                          COUNTS,                                                 '       + #13#10
            + '        MAX(14 - LEN(CONVERT(VARCHAR, A.SUP_MONY)))     SPACE_CNT,                                '       + #13#10
            + '        ISNULL(SUM(A.SUP_MONY),0)         SUP_MONY,                                               '       + #13#10
            + '        B.PRESI                           PRESI,                                                  '       + #13#10
            + '        ISNULL(SUM(A.TAX),0)              TAX,                                                    '       + #13#10
            + '        ISNULL(SUM(A.MONY),0)             MONY,                                                   '       + #13#10
            + '        B.BIZ_CLS                         BIZ_CLS,                                                '       + #13#10
            + '        B.BIZ_TYPE                        BIZ_TYPE                                                '       + #13#10
//            + '        A.BOOK_NO                         BOOK_NO                                                 '
//            A.BOOK_NO 때문에 거래처가 같더라도 금액이 나뉘는 현상 발생 ....셀렉트절 및 그룹절에서 제외
            + '   FROM GCTAXBLT A,                                                                               '       + #13#10
            + '       (                                                                                          '       + #13#10
            + '          SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1, BIZ_TYPE, BIZ_CLS            '       + #13#10
            + '            FROM GEVNDIFT                                                                         '       + #13#10
            + '           WHERE ISNULL(VALID, ''Y'') != ''N''                                                    '       + #13#10
            + '       ) B                                                                                        '       + #13#10
            + '  WHERE A.HOSPI      LIKE rtrim(''' + DBCHospi.KeyValue + ''') + ''%''                                '   + #13#10
            + '    and A.ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' ' + #13#10
            + '    AND A.VENDOR_CD *= B.BIZSNO                                                                   '       + #13#10
            // 계산서는 분기를 0로 세팅하므로 0인것만 조회한다. (04-11-15)
         + '    and A.BOOK_NO > 0                                                                             '          + #13#10
            + '    and A.QUARTER = ''0''                                                                         '       + #13#10
//            + '  GROUP BY A.BUY_YN, A.BOOK_NO, A.VENDOR_CD, B.VENDOR_NM, B.PRESI, B.BIZ_CLS, B.BIZ_TYPE          ';
//            A.BOOK_NO 때문에 거래처가 같더라도 금액이 나뉘는 현상 발생 ....셀렉트절 및 그룹절에서 제외
            + '  GROUP BY A.BUY_YN, A.VENDOR_CD, B.VENDOR_NM, B.PRESI, B.BIZ_CLS, B.BIZ_TYPE          ';

         Open;
      end;



      DisplaySumMony;

   finally
      CDSet1.EnableControls;
      CDSet1.Last;
      HideWait;
      DBGrid1.SetFocus;
   end;
end;
}

procedure TGC6500S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' SELECT (CASE A.BUY_YN WHEN ''1'' THEN ''매출'' WHEN ''2'' THEN ''매입'' ELSE NULL END) BUY_YN,  ' + #13#10
            + '        A.VENDOR_CD                       VENDOR_CD,                                              '       + #13#10
            + '        B.VENDOR_NM                       VENDOR_NM,                                              '       + #13#10
            + '        COUNT(1)                          COUNTS,                                                 '       + #13#10
            + '        MAX(14 - LEN(CONVERT(VARCHAR, A.SUP_MONY)))     SPACE_CNT,                                '       + #13#10
            + '        ISNULL(SUM(A.SUP_MONY),0)         SUP_MONY,                                               '       + #13#10
////// 2008-07-08 (*)
//            + '        B.PRESI                           PRESI,                                                  '       + #13#10
            + '        CASE WHEN LEN(RTRIM(A.VENDOR_CD)) = 13 THEN A.TEXT ELSE B.PRESI END PRESI,                '
////////////////////////

            + '        ISNULL(SUM(A.TAX),0)              TAX,                                                    '       + #13#10
            + '        ISNULL(SUM(A.MONY),0)             MONY,                                                   '       + #13#10
            + '        B.BIZ_CLS                         BIZ_CLS,                                                '       + #13#10
            + '        B.BIZ_TYPE                        BIZ_TYPE                                                '       + #13#10
//            + '        A.BOOK_NO                         BOOK_NO                                                 '
//            A.BOOK_NO 때문에 거래처가 같더라도 금액이 나뉘는 현상 발생 ....셀렉트절 및 그룹절에서 제외
            + '   FROM GCTAXBLT A,                                                                               '       + #13#10
            + '       (                                                                                          '       + #13#10
            + '          SELECT VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1, BIZ_TYPE, BIZ_CLS            '       + #13#10
            + '            FROM GEVNDIFT                                                                         '       + #13#10
            + '           WHERE ISNULL(VALID, ''Y'') != ''N''                                                    '       + #13#10
            + '       ) B                                                                                        '       + #13#10
            + '  WHERE A.HOSPI      LIKE rtrim(''' + DBCHospi.KeyValue + ''') + ''%''                                '   + #13#10
            + '    and A.ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' ' + #13#10
            + '    AND A.VENDOR_CD *= B.BIZSNO                                                                   '       + #13#10
            // 계산서는 분기를 0로 세팅하므로 0인것만 조회한다. (04-11-15)
            + '    and A.BOOK_NO > 0                                                                             '       + #13#10
            + '    and A.QUARTER = ''0''                                                                         '       + #13#10
/////// 2008-07-08 (+)
            + '    and LEN(RTRIM(A.VENDOR_CD)) = :iBizNoSize                                                     '       + #13#10
/////////////
//            + '  GROUP BY A.BUY_YN, A.BOOK_NO, A.VENDOR_CD, B.VENDOR_NM, B.PRESI, B.BIZ_CLS, B.BIZ_TYPE          ';
//            A.BOOK_NO 때문에 거래처가 같더라도 금액이 나뉘는 현상 발생 ....셀렉트절 및 그룹절에서 제외
///////// 2008-07-08 (*)
//            + '  GROUP BY A.BUY_YN, A.VENDOR_CD, B.VENDOR_NM, B.PRESI, B.BIZ_CLS, B.BIZ_TYPE          ';
            + '  GROUP BY A.BUY_YN, A.VENDOR_CD, B.VENDOR_NM, CASE WHEN LEN(RTRIM(A.VENDOR_CD)) = 13 THEN A.TEXT ELSE B.PRESI END, B.BIZ_CLS, B.BIZ_TYPE          ';
////////////////////////

/////// 2008-07-08 (+)
            if rgBizType.ItemIndex = 0 then
            begin
               Parameters.ParamByName('iBizNoSize').Value := iBIZNOSIZE;
               CDSet1VENDOR_CD.EditMask := '999-99-99999;0;_';
               DBGrid1.Columns[2].Title.Caption := '사업자등록번호'
            end
            else begin
               Parameters.ParamByName('iBizNoSize').Value := iPIDSIZE;
               CDSet1VENDOR_CD.EditMask := '999999-9999999;0;_';
               DBGrid1.Columns[2].Title.Caption := '개인주민번호';
            end;
////////////////////////

         Open;

      end;

      IsPersonalSearch := rgBizType.ItemIndex = 1;
      DisplaySumMony;

   finally
      CDSet1.EnableControls;
      CDSet1.Last;
      HideWait;
      DBGrid1.SetFocus;
   end;
end;

//////////////////////////

// 조회건수, 업체수, 공급가액, 세액, 합계의 합계를 구한다.

procedure TGC6500S.DisplaySumMony;
begin
   // 업체수와 총금액을 구한다.
   with CDSetVendor do
   begin
      Close;
      Sql.Clear;
      SQL.Text := ' select COUNT(1)                       CNT,                             '
         + '        COUNT(DISTINCT a.VENDOR_CD)    VENDOR_CNT,                      '
         + '        SUM(a.MONY)                    MONY                             '
         + '   from GCTAXBLT a,                                                     '
         + '       (                                                                '
         + '            select VENDOR_CD, VENDOR_NM, BIZSNO, ACCNO, PRESI, PHONE1   '
         + '              from GEVNDIFT                                             '
         + '             where ISNULL(VALID, ''Y'') != ''N''                        '
         + '       ) b                                                              '
         + '  WHERE a.HOSPI      LIKE rtrim(''' + DBCHospi.KeyValue + ''') + ''%''      '
         + '    and a.ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
         // 계산서는 분기를 0로 세팅하므로 0인것만 조회한다. (04-11-15)
         + '    and a.QUARTER = ''0''                                                                         '
         + '    AND a.VENDOR_CD *= b.BIZSNO                                         '
/////// 2008-07-08 (+)
         + '    AND LEN(RTRIM(a.VENDOR_CD)) = :iBizNoSize                           '
/////////////

         + '    AND a.BOOK_NO > 0                                                   '
         + '    AND a.SEQNO > 0                                                     ';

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
      st_Mony.Caption := Format('%m', [FieldByName('MONY').AsFloat]);
   end;
end;

procedure TGC6500S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC6500S.BitBtnSumPriClick(Sender: TObject);
var
   wYY, wMM, wDD: Word;
begin
   if (not CDSet1.Active) then
      Exit;

   try
      ShowWait(005);
      Application.ProcessMessages;

      CDSet1.DisableControls;

      Application.CreateForm(TGC6500S1, GC6500S1);
      // CDSet Copy
      GC6500S1.CDSet1.Clone(CDSet1);

      with GC6500S1 do
      begin
         Qrl_Hospi.Caption := SNUDH_NM + ' ' + DBCHospi.Text;
         Qrl_Year.Caption := DateToStr2(Dtp_FromDte.Date) + ' ~ ' + DateToStr2(Dtp_ToDte.Date);
         DecodeDate(Now, wYY, wMM, wDD);
         Qrl_Date.Caption := Copy(IntToStr(wYY), 1, 4) + '/' + Format('%2.2d', [wMM])
            + '/' + Format('%2.2d', [wDD]);
      end;

      GC6500S1.QuickRep1.Preview;

   finally
      GC6500S1 := nil;
      GC6500S1.Free;
      CDSet1.EnableControls;
      CDSet1.Last;
   end;
end;

procedure TGC6500S.CDSet1CalcFields(DataSet: TDataSet);
begin
   if CDSet1.RecNo > 0 then
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecNo
   else
      CDSet1.FieldByName('CaRowNo').Value := CDSet1.RecordCount;
end;

procedure TGC6500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC6500S := nil;
end;

procedure TGC6500S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC6500S.UpDown1Changing(Sender: TObject;
   var AllowChange: Boolean);
begin
   AllowChange := True;
end;

procedure TGC6500S.BB_PrintingClick(Sender: TObject);
var
   yyyy, mm, dd: Word;
   ATextFile: TextFile;
   TextLine: string;
   TextGubun: string;
   Gubun: string;
   BuyYn: string;
   SeqNo: Integer;
   OutVendorCnt: Integer;
   OutCount: Integer;
   OutMony: Double;
   InVendorCnt: Integer;
   InCount: Integer;
   InMony: Double;
   sStartDate: string;
   sEndDate: string;
   wMony: string;
   wBizNo: string;
   wRegDte: string;
   wSign: string;
   wGbn: string;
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
   OutMony := 0;
   InVendorCnt := 0;
   InCount := 0;
   InMony := 0;
   wMony := '';
   wSign := '';

   try
      // 파일명 수정 H + 사업자등록번호7자리.나머지3자리 (2004-11-15)
      wBizNo := 'H' + Copy(Replace(gBIZSNO, '-', ''), 1, 7) + '.' + Copy(Replace(gBIZSNO, '-', ''), 8, 3);
      // 작성일자는 그 담해의 신고일자로 세팅한다.
      DecodeDate(Dtp_FromDte.Date, yyyy, mm, dd);
      wRegDte := IntToStr(yyyy + 1) + '0125';

      SD_FormSave.FileName := wBizNo;
      if not SD_FormSave.Execute then
         exit;

      System.Assign(ATextFile, wBizNo);
      Rewrite(ATextFile);                         // 택스트파일 생성

      // 매출,매입분 합계자료 조회
      with CDSetSum do
      begin
         Close;
         SQl.Clear;
         SQL.Text := ' select a.CNT               OUT_COUNT,                            '
            + '        a.VENDOR_CNT        OUT_VENDOR_CNT,                       '
            + '        a.MONY              OUT_MONY,                             '
            + '        b.CNT               IN_COUNT,                             '
            + '        b.VENDOR_CNT        IN_VENDOR_CNT,                        '
            + '        b.MONY              IN_MONY                               '
            + '  from                                                            '
            + '      (                                                           '
            + '        SELECT COUNT(1)                            CNT,           '
            + '               COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,    '
            + '               ISNULL(SUM(MONY),0)                 MONY           '
            + '          FROM GCTAXBLT                                           '
            + '         where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''            '
            + '           and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
            + '           and QUARTER = ''0''                                    '
            + '           and BOOK_NO > 0                                        '
            + '           and BUY_YN  = ''1''                                    '
/////// 2008-07-08 (+)
            + '           and LEN(RTRIM(VENDOR_CD)) = :iBizNoSize              '
/////////////
            + '      ) a,                                                        '
            + '      (                                                           '
            + '        SELECT COUNT(1)                            CNT,           '
            + '               COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,    '
            + '               ISNULL(SUM(MONY),0)                 MONY           '
            + '          FROM GCTAXBLT                                           '
            + '         where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''            '
            + '           and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
            + '           and QUARTER = ''0''                                    '
            + '           and BUY_YN  = ''2''                                    '
            + '           and BOOK_NO > 0                                        '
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
      OutMony := CDSetSum.FieldByName('OUT_MONY').AsFloat;
      InVendorCnt := CDSetSum.FieldByName('IN_VENDOR_CNT').AsInteger;
      InCount := CDSetSum.FieldByName('IN_COUNT').AsInteger;
      InMony := CDSetSum.FieldByName('IN_MONY').AsFloat;

      // A레코드<제출자(대리인)레코드>
      TextLine := '';
      TextLine := Format('%1s', ['A']) +              // 레코드구분('A')
      Format('%3s', ['101']) +                        // 세무서코드(101)
      Format('%8s', [wRegDte]) +                      // 작성일자(다음해신고일자)
      Format('%1s', ['2']) +                          // 제출자구분(2:법인)
      Format('%6s', ['']) +                           // 세무대리인
      Format('%-10s', [Replace(gBIZSNO, '-', '')]) +  // 사업자등록번호
      Format('%-40s', [SNUDH_NM]) +                   // 법인명(싱호)
//      Format('%-13s', ['1101710029767']) +            // 주민(상호)등록번호
      Format('%-13s', ['']) +            // 주민(상호)등록번호
      Format('%-30s', [Trim(Copy(gPRESI, 1, 30))]) +  // 대표자(성명)
//      Format('%-10s', ['110768']) +                 // 소재지우편번호
      Format('%-10s', [gZIPCODE]) +                   // 소재지우편번호
      Format('%-70s', [Trim(Copy(gADDR, 1, 70))])  +  // 소재지(주소)
      Format('%-15s', [Trim(Copy(gPHONE, 1, 15))]) +  // 전화번호
      Format('%5.5d', [1]) +                          // 총 제출대상이 되는 사업자수
      Format('%3.3s', ['201']) +                      // 사용한 한글코드종류
      Format('%15s', ['']);                           // 공란
      WriteLn(ATextFile, TextLine);

      // B레코드<매출계산서 제출의무자 인적사항 레코드>
      TextLine := '';
      TextLine := Format('%1s', ['B']) +              // 레코드구분('B')
      Format('%3s',   ['101']) +                      // 세무서코드(101)
      Format('%6.6d', [1]) +                          // 일련번호(1부터부여)
      Format('%-10s', [Replace(gBIZSNO, '-', '')]) +  // 사업자등록번호
      Format('%-40s', [SNUDH_NM]) +   // 법인명(싱호)
      Format('%-30s', [Trim(Copy(gPRESI, 1, 30))]) +  // 대표자(성명)
//      Format('%-10s', ['110768']) +                 // 소재지우편번호
      Format('%-10s', [gZIPCODE]) +                   // 소재지우편번호
      Format('%-70s', [Trim(Copy(gADDR, 1, 70))]) +   // 소재지(주소)
      Format('%60s',  ['']);                          // 공란
      WriteLn(ATextFile, TextLine);

      with CDSet1 do
      begin
         DisableControls;
         First;

         // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
         sStartDate := DateToStr2(Dtp_FromDte.Date);
         sEndDate := DateToStr2(Dtp_ToDte.Date);
         // 계산서구분
         Gubun := '';
         SeqNo := 0;
         while not eof do
         begin
            // 기초자료
            TextGubun := '';
            TextLine := '';

            // 매출합계찍기
            if (Gubun <> FieldByName('BUY_YN').AsString) and (FieldByName('BUY_YN').AsString = '매출') then
            begin
               // 매출합계금액이 양수인 경우 '0' 음수인 경우 '1'로 세팅
               if OUTMony > 0 then
                  wSign := '0'
               else
                  wSign := '1';

               // 매출합계자료 생성
               TextGubun := Format('%1s', ['C']) + // 레코드구분
               Format('%2s',   ['17']) +           // 자료구분(17)
               Format('%1s',   ['2']) +            // 기구분(2기:확정)
               Format('%1s',   ['2']) +            // 신고구분(2기:확정)
               Format('%3s',   ['101']) +          // 세무서코드(101)
               Format('%6.6d', [1]) +              // 일련번호(1부터부여)
               Format('%-10s', [Replace(gBIZSNO, '-', '')]) + // 사업자등록번호
               Format('%4s',   [Copy(sStartDate, 1, 4)]) + // 귀속년도
               Format('%8s',   [sStartDate]) +     // 거래시작일자
               Format('%8s',   [sEndDate]) +       // 거래종료일자
               Format('%8s',   [wRegDte]) +        // 작성일자(다음해신고일자)
               Format('%6.6d', [OUTVendorCnt]) +   // 매출처수 [합계]
               Format('%6.6d', [OUTCount]) +       // 계산서매수
               Format('%1s',   [wSign]) +          // 음수표시
               Replace(Format('%14.f', [OUTMony]), ' ', '0') + // 매출금액
               Format('%6.6d', [OUTVendorCnt]) +   // 매출처수 [사업자등록번호발행분]
               Format('%6.6d', [OUTCount]) +       // 계산서매수
               Format('%1s',   [wSign]) +          // 음수표시
               Replace(Format('%14.f', [OUTMony]), ' ', '0') + // 매출금액
               Replace(Format('%27.27d', [0]), ' ', '0') +           // [주민등록번호발행분]
               Format('%97s',  ['']);              // 공란
               WriteLn(ATextFile, TextGubun);
            end
               // 매입합계찍기
            else
               if (Gubun <> FieldByName('BUY_YN').AsString) and (FieldByName('BUY_YN').AsString = '매입') then
            begin
               // 매입합계금액이 양수인 경우 '0' 양수인 경우 '1'로 세팅
               if INMony > 0 then
                  wSign := '0'
               else
                  wSign := '1';

               // 매입합계자료 생성
               TextGubun := Format('%1s', ['C']) + // 레코드구분
               Format('%2s',   ['18']) +            // 자료구분(18)
               Format('%1s',   ['2']) +             // 기구분(2기:확정)
               Format('%1s',   ['2']) +             // 신고구분(2기:확정)
               Format('%3s',   ['101']) +           // 세무서코드(101)
               Format('%6.6d', [1]) +             // 일련번호(1부터부여)
               Format('%-10s', [Replace(gBIZSNO, '-', '')]) + // 사업자등록번호
               Format('%4s',   [Copy(sStartDate, 1, 4)]) + // 귀속년도
               Format('%8s',   [sStartDate]) +      // 거래시작일자
               Format('%8s',   [sEndDate]) +        // 거래종료일자
               Format('%8s',   [wRegDte]) +         // 작성일자(다음해신고일자)
               Format('%6.6d', [INVendorCnt]) +   // 매입처수 [합계]
               Format('%6.6d', [INCount]) +       // 계산서매수
               Format('%1s',   [wSign]) +           // 음수표시
               Replace(Format('%14.f', [INMony]), ' ', '0') + // 매압금액
               Format('%151s', ['']);             // 공란
               WriteLn(ATextFile, TextGubun);
            end;

            // 금액이 양수인 경우 '0' 음수인 경우 '1'로 세팅
            if FieldByName('MONY').AsFloat > 0 then
               wSign := '0'
            else
               wSign := '1';

            // 매출이면 자료구분을 '17' 매입이면 자료구분을 '18'로 세팅
            if FieldByName('BUY_YN').AsString = '매출' then
            begin
               wGbn := '17';
               BuyYn := '1';
            end
            else
               if (Gubun <> FieldByName('BUY_YN').AsString) and (FieldByName('BUY_YN').AsString = '매입') then
            begin
               wGbn := '18';
               BuyYn := '2';
               SeqNo := 0;
            end;

            // 일련번호증가
            SeqNo := SeqNo + 1;

            // 자릿수만큼 텍스트화일을 생성한다.
            TextLine := Format('%1s', ['D']) +    // 레코드구분
            Format('%2s',   [wGbn]) +               // 자료구분
            Format('%1s',   ['2']) +                // 기구분('2'확정)
            Format('%1s',   ['2']) +                // 기구분('2'확정)
            Format('%3s',   ['101']) +              // 세무서코드(101)
            Format('%6.6d', [SeqNo]) +            // 일련번호
            Format('%-10s', [Replace(gBIZSNO, '-', '')]) + // 사업자등록번호
            Format('%-10s', [FieldByName('VENDOR_CD').AsString]) + // 사업자등록번호(매출처정보)
            Format('%-40s', [Trim(Copy(FieldByName('VENDOR_NM').AsString, 1, 40))]) + // 법인명(상호)
            Format('%5.5d', [FieldByName('COUNTS').AsInteger]) + // 계산서매수
            Format('%1s',   [wSign]) +              // 음수표시
            Replace(Format('%14.f', [FieldByName('MONY').AsFloat]), ' ', '0') + // 금액
            Format('%136s', ['']);                // 공란

            // 조회자료 쓰기
            WriteLn(ATextFile, TextLine);
            Gubun := FieldByName('BUY_YN').AsString;

            Next;
         end;                                     // while
         EnableControls;
         Last;
      end;                                        // with

      System.Close(ATextFile);
      MessageDlg('[' + wBizNo + '] 로 저장이 완료되었습니다.', mtInformation, [mbOK], 0);

   except
      MessageDlg('계산서 파일 저장 중 오류가 발생하였습니다.', mtInformation, [mbOK], 0);
   end;
end;

procedure TGC6500S.DBCHospiKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);

   if (Key = vk_Delete) and (Sender = DBCHospi) then
      DBCHospi.KeyValue := EmptyStr;
end;

procedure TGC6500S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(Dtp_FromDte, Dtp_ToDte);
end;

end.
