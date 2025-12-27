unit GC6600T;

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
   StdCtrls,
   ExtCtrls,
   Mask,
   DBCtrls,
   ComCtrls,
   Buttons,
   QuickRpt,
   Db,
   DBClient,
   ADODB;

type
   TGC6600S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Label2: TLabel;
      Label5: TLabel;
      bbt_print: TBitBtn;
      Label4: TLabel;
      DBCHospi: TDBLookupComboBox;
      rg_Report: TRadioGroup;
      bbt_exit: TBitBtn;
      Label1: TLabel;
      Dtp_FromDte: TDateTimePicker;
      Dtp_ToDte: TDateTimePicker;
      CDSet1: TADOQuery;
      procedure bbt_exitClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBCVendorClick(Sender: TObject);
      procedure rg_ReportClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure DBCHospiKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      function InputValueCheck: Boolean;
   public
      { Public declarations }
   end;

var
   GC6600S: TGC6600S;

implementation

uses GCCommon,
   mUtils,
   GCCmnDMT,
   GC6600T1,
   GC6600T2;

{$R *.DFM}

// 종료

procedure TGC6600S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

// Default Value Display

procedure TGC6600S.FormCreate(Sender: TObject);
begin
   Dtp_FromDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-01-01');
   Dtp_ToDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-12-31');
   DBCHospi.KeyValue := DBCHospi.ListSource.DataSet.FieldByName('CCD').Value;
end;

procedure TGC6600S.DBCVendorClick(Sender: TObject);
begin
end;

// 레포트구분 클릭시

procedure TGC6600S.rg_ReportClick(Sender: TObject);
begin
   bbt_Print.SetFocus;
end;

// 출력

//// 2008-07-08 (*)
{
procedure TGC6600S.bbt_printClick(Sender: TObject);
var
   wYY, wMM, wDD: Word;
   sStartDate, sEndDate: string;
begin
   if not InputValueCheck then
      exit;

   // 매출,매입 총건수, 총업체수, 총금액
   with CDSet1 do
   begin
      Close;
      Sql.Clear;

      SQL.Text := ' select a.CNT               OUT_CNT,                              '
                + '        a.VENDOR_CNT        OUT_VENDOR_CNT,                       '
                + '        a.MONY              OUT_MONY,                             '
                + '        b.CNT               IN_CNT,                               '
                + '        b.VENDOR_CNT        IN_VENDOR_CNT,                        '
                + '        b.MONY              IN_MONY                               '
                + '  from                                                            '
                + '      (                                                           '
                + '        SELECT COUNT(1)                            CNT,           '
                + '               COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,    '
                + '               ISNULL(SUM(MONY),0)                 MONY           '
                + '          FROM GCTAXBLT                                           '
                + '         where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''            '
                + '           and BUY_YN  = ''1''                                    '
                + '           and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
                + '           and QUARTER = ''0''                                    '
                + '      ) a,                                                        '
                + '      (                                                           '
                + '        SELECT COUNT(1)                            CNT,           '
                + '               COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,    '
                + '               ISNULL(SUM(MONY),0)                 MONY           '
                + '          FROM GCTAXBLT                                           '
                + '         where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''            '
                + '           and BUY_YN  = ''2''                                    '
                + '           and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
                + '           and QUARTER = ''0''                                    '
                + '      ) b                                                         ';

      Open;
   end;

   // 디스켓제출 집계표 (2004-11-16)
   if rg_Report.ItemIndex = 0 then
   begin
      try
         ShowWait(005);
         Application.ProcessMessages;

         GC6600S1 := TGC6600S1.Create(Application);
         with GC6600S1 do
         begin
            // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
            sStartDate := DateToStr2(Dtp_FromDte.Date);
            sEndDate := DateToStr2(Dtp_ToDte.Date);

            Qrl_BizNo.Caption := gBIZSNO;
            Qrl_Name.Caption := SNUDH_NM;
            Qrl_Phone.Caption := gPHONE;
            Qrl_Year.Caption := '(' + Copy(sStartDate, 1, 4) + ')';
            Qrl_OutVendorCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT').AsInteger);
            Qrl_OutMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_MONY').AsFloat);
            Qrl_InVendorCnt.Caption := IntToStr(CDSet1.FieldByName('IN_VENDOR_CNT').AsInteger);
            Qrl_InMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('IN_MONY').AsFloat);
         end;

         GC6600S1.QuickRep1.Preview;

      finally
         GC6600S1 := nil;
         GC6600S1.Free;
      end;
   end
   else
   begin
      try
         ShowWait(005);
         Application.ProcessMessages;

         GC6600S2 := TGC6600S2.Create(Application);
         with GC6600S2 do
         begin
            // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
            sStartDate := DateToStr2(Dtp_FromDte.Date);
            sEndDate := DateToStr2(Dtp_ToDte.Date);

            Qrl_BizNo.Caption := gBIZSNO;
            Qrl_BizNo1.Caption := gBIZSNO;
            Qrl_Name.Caption := SNUDH_NM;
            Qrl_Name1.Caption := SNUDH_NM;
            Qrl_Phone.Caption := gPHONE;
            Qrl_Phone1.Caption := gPHONE;
            Qrl_Addr.Caption := gADDR;
            Qrl_Addr1.Caption := gADDR;
            Qrl_Presi.Caption := gPRESI;
            Qrl_Presi1.Caption := gPRESI;
            Qrl_OutVendorCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT').AsInteger);
            Qrl_OutCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_CNT').AsInteger);
            Qrl_OutMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_MONY').AsFloat);
            Qrl_OutVendorCnt1.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT').AsInteger);
            Qrl_OutCnt1.Caption := IntToStr(CDSet1.FieldByName('OUT_CNT').AsInteger);
            Qrl_OutMony1.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_MONY').AsFloat);
            Qrl_InVendorCnt.Caption := IntToStr(CDSet1.FieldByName('IN_VENDOR_CNT').AsInteger);
            Qrl_InCnt.Caption := IntToStr(CDSet1.FieldByName('IN_CNT').AsInteger);
            Qrl_InMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('IN_MONY').AsFloat);
            Qrl_TotVendorCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT').AsInteger + CDSet1.FieldByName('IN_VENDOR_CNT').AsInteger);
            Qrl_TotCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_CNT').AsInteger + CDSet1.FieldByName('IN_CNT').AsInteger);
            Qrl_TotMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_MONY').AsFloat + CDSet1.FieldByName('IN_MONY').AsFloat);
         end;

         GC6600S2.QuickRep1.Preview;

      finally
         GC6600S2 := nil;
         GC6600S2.Free;
      end;
   end;
end;
}

procedure TGC6600S.bbt_printClick(Sender: TObject);
var
   wYY, wMM, wDD: Word;
   sStartDate, sEndDate: string;
begin
   if not InputValueCheck then
      exit;

   // 매출,매입 총건수, 총업체수, 총금액
   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      SQL.Text := '               select a.CNT                            OUT_CNT,                                                                   '
                + '                      a.VENDOR_CNT                     OUT_VENDOR_CNT,                                                            '
                + '                      a.MONY                           OUT_MONY,                                                                  '
                + '                      b.CNT                            OUT_CNT_P,                                                                 '
                + '                      b.VENDOR_CNT                     OUT_VENDOR_CNT_P,                                                          '
                + '                      b.MONY                           OUT_MONY_P,                                                                '
                + '                                                                                                                                  '
                + '                      a.CNT + b.CNT                    OUT_TOT_CNT,                                                               '
                + '                      a.VENDOR_CNT + b.VENDOR_CNT      OUT_VENDOR_TOT_CNT,                                                        '
                + '                      a.MONY + b.MONY                  OUT_TOT_MONY,                                                              '
                + '                                                                                                                                  '
                + '                      c.CNT               IN_CNT,                                                                                 '
                + '                      c.VENDOR_CNT        IN_VENDOR_CNT,                                                                          '
                + '                      c.MONY              IN_MONY                                                                                 '
                + '                from                                                                                                              '
                + '                 ( SELECT COUNT(1)                            CNT,                                                                '
                + '                          COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,                                                         '
                + '                          ISNULL(SUM(MONY),0)                 MONY                                                                '
                + '                     FROM GCTAXBLT                                                                                                '
                + '                    where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''                                                             '
                + '                      and BUY_YN  = ''1''                                                                                         '
                + '                      and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
                + '                      and QUARTER = ''0''                                                                                         '
                + '                      and LEN(RTRIM(VENDOR_CD)) = 10                                          ) a,                                '
                + '                 ( SELECT COUNT(1)                            CNT,                                                                '
                + '                          COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,                                                         '
                + '                          ISNULL(SUM(MONY),0)                 MONY                                                                '
                + '                     FROM GCTAXBLT                                                                                                           '
                + '                    where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''                                                                        '
                + '                      and BUY_YN  = ''1''                                                                                                    '
                + '                      and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
                + '                      and QUARTER = ''0''                                                                                                    '
                + '                      and LEN(RTRIM(VENDOR_CD)) = 13                                          ) b,                                           '
                + '                 (                                                                                                                           '
                + '                   SELECT COUNT(1)                            CNT,                                                                           '
                + '                          COUNT(DISTINCT VENDOR_CD)           VENDOR_CNT,                                                                    '
                + '                          ISNULL(SUM(MONY),0)                 MONY                                                                           '
                + '                     FROM GCTAXBLT                                                                                                           '
                + '                    where HOSPI   LIKE ''' + DBCHospi.KeyValue + '%''                                                                        '
                + '                      and BUY_YN  = ''2''                                                                                                    '
                + '                      and ISSUE_DTE between ''' + DateToStr2(Dtp_FromDte.Date) + ''' AND ''' + DateToStr2(Dtp_ToDte.Date) + ''' '
                + '                      and QUARTER = ''0''                                                       ) c                                          ';

      Open;
   end;

   // 디스켓제출 집계표 (2004-11-16)
   if rg_Report.ItemIndex = 0 then
   begin
      try
         ShowWait(005);
         Application.ProcessMessages;

         GC6600S1 := TGC6600S1.Create(Application);
         with GC6600S1 do
         begin
            // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
            sStartDate := DateToStr2(Dtp_FromDte.Date);
            sEndDate := DateToStr2(Dtp_ToDte.Date);

            Qrl_BizNo.Caption := gBIZSNO;
            Qrl_Name.Caption  := SNUDH_NM;
            Qrl_Phone.Caption := gPHONE;
            Qrl_Year.Caption := '(' + Copy(sStartDate, 1, 4) + ')';
            Qrl_OutVendorCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_TOT_CNT').AsInteger);
            Qrl_OutMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_TOT_MONY').AsFloat);
            Qrl_InVendorCnt.Caption := IntToStr(CDSet1.FieldByName('IN_VENDOR_CNT').AsInteger);
            Qrl_InMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('IN_MONY').AsFloat);
         end;

         GC6600S1.QuickRep1.Preview;

      finally
         GC6600S1 := nil;
         GC6600S1.Free;
      end;
   end
   else
   begin
      try
         ShowWait(005);
         Application.ProcessMessages;

         GC6600S2 := TGC6600S2.Create(Application);
         with GC6600S2 do
         begin
            // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
            sStartDate := DateToStr2(Dtp_FromDte.Date);
            sEndDate := DateToStr2(Dtp_ToDte.Date);

            Qrl_BizNo.Caption  := gBIZSNO;
            Qrl_BizNo1.Caption := gBIZSNO;
            Qrl_Name.Caption   := SNUDH_NM;
            Qrl_Name1.Caption  := SNUDH_NM;
            Qrl_Phone.Caption  := gPHONE;
            Qrl_Phone1.Caption := gPHONE;
            Qrl_Addr.Caption   := gADDR;
            Qrl_Addr1.Caption  := gADDR;
            Qrl_Presi.Caption  := gPRESI;
            Qrl_Presi1.Caption := gPRESI;
            Qrl_OutVendorCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT').AsInteger);
            Qrl_OutCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_CNT').AsInteger);
            Qrl_OutMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_MONY').AsFloat);

            Qrl_OutVendorCnt1.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_TOT_CNT').AsInteger);
            Qrl_OutCnt1.Caption := IntToStr(CDSet1.FieldByName('OUT_TOT_CNT').AsInteger);
            Qrl_OutMony1.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_TOT_MONY').AsFloat);

            Qrl_OutVendorCnt_P.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT_P').AsInteger);
            Qrl_OutCnt_P.Caption       := IntToStr(CDSet1.FieldByName('OUT_CNT_P').AsInteger);
            Qrl_OutMony_P.Caption      := FormatFloat('#,##0', CDSet1.FieldByName('OUT_MONY_P').AsFloat);

            Qrl_InVendorCnt.Caption := IntToStr(CDSet1.FieldByName('IN_VENDOR_CNT').AsInteger);
            Qrl_InCnt.Caption := IntToStr(CDSet1.FieldByName('IN_CNT').AsInteger);
            Qrl_InMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('IN_MONY').AsFloat);
            Qrl_TotVendorCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT').AsInteger + CDSet1.FieldByName('IN_VENDOR_CNT').AsInteger
                                        + CDSet1.FieldByName('OUT_VENDOR_CNT_P').AsInteger );
            Qrl_TotCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_CNT').AsInteger + CDSet1.FieldByName('IN_CNT').AsInteger
                                   + CDSet1.FieldByName('OUT_CNT_P').AsInteger);
            Qrl_TotMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_MONY').AsFloat + CDSet1.FieldByName('IN_MONY').AsFloat
                                   + CDSet1.FieldByName('OUT_MONY_P').AsFloat);
         end;

         GC6600S2.QuickRep1.Preview;

      finally
         GC6600S2 := nil;
         GC6600S2.Free;
      end;
   end;
end;


// 입력된 값이 들어왔는지를 체크한다.

function TGC6600S.InputValueCheck: Boolean;
begin
   Result := False;
   if DBCHospi.Text = '' then
   begin
      //      MessageDlg('사업장을 선택 입력하십시오.', mtInformation, [mbOK], 0);
      //      DBCHospi.SetFocus;
      //      exit;
   end;
   Result := True;
end;

procedure TGC6600S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC6600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC6600S := nil;
end;

procedure TGC6600S.FormShow(Sender: TObject);
begin
   Dtp_FromDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-01-01');
   Dtp_ToDte.Date := StrToDate(Copy(gSysDate_1, 1, 4) + '-12-31');
end;

procedure TGC6600S.DBCHospiKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Delete) then
      DBCHospi.KeyValue := EmptyStr;
end;

end.
