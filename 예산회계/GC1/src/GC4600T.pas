unit GC4600T;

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
   DBClient;

type
   TGC4600S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      UpDown1: TUpDown;
      bbt_print: TBitBtn;
      Label4: TLabel;
      DBCHospi: TDBLookupComboBox;
      Med_FisYr: TMaskEdit;
      rg_Report: TRadioGroup;
      Med_Quarter: TEdit;
      bbt_exit: TBitBtn;
      procedure bbt_exitClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure DBCVendorClick(Sender: TObject);
      procedure rg_ReportClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBCHospiKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      function InputValueCheck: Boolean;
   public
      { Public declarations }
   end;

var
   GC4600S: TGC4600S;

implementation

uses GCCommon,
   mUtils,
   GC4600T4,
   GC4700T;

{$R *.DFM}

// 종료

procedure TGC4600S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

// Default Value Display

procedure TGC4600S.FormCreate(Sender: TObject);
var
   iYear, iMonth, iDay: word;
begin
   DecodeDate(Now, iYear, iMonth, iDay);
   Med_FisYr.Text := IntToStr(iYear);
   Med_Quarter.Text := IntToStr((iMonth - 1) div 3 + 1);
   UpDown1.Position := StrToInt(Med_Quarter.Text);
   DBCHospi.KeyValue := DBCHospi.ListSource.DataSet.FieldByName('CCD').Value;
end;

procedure TGC4600S.DBCVendorClick(Sender: TObject);
begin
end;

// 레포트구분 클릭시

procedure TGC4600S.rg_ReportClick(Sender: TObject);
begin
   bbt_Print.SetFocus;
end;

// 출력

procedure TGC4600S.bbt_printClick(Sender: TObject);
var
   wYY, wMM, wDD: Word;
   sStartDate, sEndDate: string;
begin
   if not InputValueCheck then
      exit;

   // 디스켓제출 집계표 라벨지 출력 (2004-09-23)
   if rg_Report.ItemIndex = 0 then
   begin
      try
         ShowWait(005);
         Application.ProcessMessages;

         GC4600S4 := TGC4600S4.Create(Application);

         GC4600S4.qrlbl_BizNM.Caption := SNUDH_NM;
         GC4600S4.qrlbl_TelNo.Caption := gPHONE;
         GC4600S4.qrlbl_BizNo.Caption := gBIZSNO;

         // 디스켓제출 집계표 라벨지
         with GC4600S4.CDSet1 do
         begin
            Close;
            Sql.Clear;
            SQL.Text := ' select a.CNT               OUT_CNT,                              '
               + '        a.VENDOR_CNT        OUT_VENDOR_CNT,                       '
               + '        a.SUP_MONY          OUT_SUP_MONY,                         '
               + '        a.TAX               OUT_TAX,                              '
               + '        b.CNT               IN_CNT,                               '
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
               + '           and MTR_CLS_CD < ''9''                                 '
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
               + '           and BUY_YN  = ''2''                                    '
               + '           and MTR_CLS_CD < ''9''                                 '
               + '      ) b                                                         ';

            SQLWriter(GC4600S4.CDSet1);
            Open;
         end;

         with GC4600S4 do
         begin
            // 회계년도와 분기에 따른 분기시작일과 분기종료일을 세팅한다.
            sStartDate := BeginOfQuarter(StrToInt(Med_FisYr.Text), StrToInt(Med_Quarter.Text));
            sEndDate := EndOfQuarter(StrToInt(Med_FisYr.Text), StrToInt(Med_Quarter.Text));

            Qrl_Date.Caption := sStartDate + '~' + sEndDate;
            Qrl_OCnt.Caption := IntToStr(CDSet1.FieldByName('OUT_VENDOR_CNT').AsInteger) + '(' + IntToStr(CDSet1.FieldByName('OUT_CNT').AsInteger) + ')';
            Qrl_OMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_SUP_MONY').AsFloat);
            Qrl_OTax.Caption := FormatFloat('#,##0', CDSet1.FieldByName('OUT_TAX').AsFloat);
            Qrl_ICnt.Caption := IntToStr(CDSet1.FieldByName('IN_VENDOR_CNT').AsInteger) + '(' + IntToStr(CDSet1.FieldByName('IN_CNT').AsInteger) + ')';
            Qrl_IMony.Caption := FormatFloat('#,##0', CDSet1.FieldByName('IN_SUP_MONY').AsFloat);
            Qrl_ITax.Caption := FormatFloat('#,##0', CDSet1.FieldByName('IN_TAX').AsFloat);
         end;

         GC4600S4.QuickRep1.Preview;

      finally
         GC4600S4 := nil;
         GC4600S4.Free;
      end;
   end
   else
   begin
      // 부가가치세신고서 입력화면
      CreateChildForm(TForm(GC4700S), TGC4700S);
   end;
end;

// 입력된 값이 들어왔는지를 체크한다.

function TGC4600S.InputValueCheck: Boolean;
begin
   Result := False;
   if DBCHospi.Text = '' then
   begin
      //         MessageDlg('사업장을 선택 입력하십시오.', mtInformation, [mbOK], 0);
      //         DBCHospi.SetFocus;
      //         exit;
   end;
   if Med_FisYr.Text = '' then
   begin
      MessageDlg('회계년도를 입력하십시오.', mtInformation, [mbOK], 0);
      Med_FisYr.SetFocus;
      exit;
   end;
   if Med_Quarter.Text = '' then
   begin
      MessageDlg('분기를 입력하십시오.', mtInformation, [mbOK], 0);
      Med_Quarter.SetFocus;
      exit;
   end;
   Result := True;
end;

procedure TGC4600S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

procedure TGC4600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC4600S := nil;
end;

procedure TGC4600S.DBCHospiKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = vk_Delete) then
      DBCHospi.KeyValue := EmptyStr;
end;

end.
