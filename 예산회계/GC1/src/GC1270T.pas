unit GC1270T;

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
   StdCtrls,
   Buttons,
   Spin,
   Grids,
   DBGrids,
   Db,
   DBClient,
   ImgList,
   ADODB,
   ComCtrls;

type
   TGC1270S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label3: TLabel;
      Spe_Mon: TSpinEdit;
      Spe_Year: TSpinEdit;
      BitBtnSel: TBitBtn;
      BitBtnEnd: TBitBtn;
      BitBtnPri: TBitBtn;
      BitBtnAllPri: TBitBtn;
      DBGrid1: TDBGrid;
      DS1: TDataSource;
      bbt_Excel: TBitBtn;
      bbt_ExcelNot: TBitBtn;
      bbt_ExcelMon: TBitBtn;
      DTP_Date: TDateTimePicker;
      Label4: TLabel;
      RadioGroup1: TRadioGroup;
      DS4: TDataSource;
      DBGrid2: TDBGrid;
      CDSet1: TADOQuery;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1IPGO_MONY: TBCDField;
      CDSet1IPGO_CNT: TIntegerField;
      CDSet1RPLC_MONY: TBCDField;
      CDSet1RPLC_CNT: TIntegerField;
      CDSet1FINS_MONY: TBCDField;
      CDSet1FINS_CNT: TIntegerField;
      CDSet1NON_MONY: TBCDField;
      CDSet1NON_CNT: TIntegerField;
      CDSet1CaDEPT_CD: TStringField;
      CDSet1CaDEPT_NM: TStringField;
      CDSet2: TADOQuery;
      CDSet2PUTIN_NO: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2FIS_DTE: TStringField;
      CDSet2ORDER_DTE: TStringField;
      CDSet2ROWNO: TIntegerField;
      CDSet2COST_UNT: TStringField;
      CDSet2ACCT_CD: TStringField;
      CDSet2VENDOR_CD: TStringField;
      CDSet2MONY: TBCDField;
      CDSet2OG_SCHDTE: TStringField;
      CDSet2OG_DTE: TStringField;
      CDSet2CHECK_NO: TStringField;
      CDSet2DELAY_DAYS: TIntegerField;
      CDSet2DELAY_MONY: TBCDField;
      CDSet2TEXT: TStringField;
      CDSet2VENDOR_NM: TStringField;
      CDSet2ACCNO: TStringField;
      CDSet2DEPT_NM: TStringField;
      CDSet2ACCT_NM: TStringField;
      CDSet3: TADOQuery;
      CDSet3PUTIN_NO: TStringField;
      CDSet3DEPT_CD: TStringField;
      CDSet3FIS_DTE: TStringField;
      CDSet3ORDER_DTE: TStringField;
      CDSet3ROWNO: TIntegerField;
      CDSet3COST_UNT: TStringField;
      CDSet3ACCT_CD: TStringField;
      CDSet3VENDOR_CD: TStringField;
      CDSet3MONY: TBCDField;
      CDSet3OG_SCHDTE: TStringField;
      CDSet3OG_DTE: TStringField;
      CDSet3CHECK_NO: TStringField;
      CDSet3DELAY_DAYS: TIntegerField;
      CDSet3DELAY_MONY: TBCDField;
      CDSet3TEXT: TStringField;
      CDSet3VENDOR_NM: TStringField;
      CDSet3ACCNO: TStringField;
      CDSet3DEPT_NM: TStringField;
      CDSet3ACCT_NM: TStringField;
      CDSet4: TADOQuery;
      CDSet4ACCT_CD: TStringField;
      CDSet4ACCT_NM: TStringField;
      CDSet4DEPT_CD: TStringField;
      CDSet4DEPT_NM: TStringField;
      CDSet4IPGO_MONY: TBCDField;
      CDSet4IPGO_CNT: TIntegerField;
      CDSet4RPLC_MONY: TBCDField;
      CDSet4RPLC_CNT: TIntegerField;
      CDSet4FINS_MONY: TBCDField;
      CDSet4FINS_CNT: TIntegerField;
      CDSet4NON_MONY: TBCDField;
      CDSet4NON_CNT: TIntegerField;
      CDSet4CaACCT_CD: TStringField;
      CDSet4CaACCT_NM: TStringField;
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure BitBtnEndClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure BitBtnPriClick(Sender: TObject);
      procedure BitBtnAllPriClick(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure bbt_ExcelNotClick(Sender: TObject);
      procedure bbt_ExcelMonClick(Sender: TObject);
      procedure CDSet4CalcFields(DataSet: TDataSet);
   private
      fDEPT_CD: string;
      fACCT_CD: string;
   public
      { Public declarations }
   end;

var
   GC1270S: TGC1270S;

implementation

uses mUtils,
   GCCommon,
   GCCmnDMT,
   GC1270T1,
   GC1270T2,
   GC1270T3;

{$R *.DFM}

// 조회

procedure TGC1270S.BitBtnSelClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      case RadioGroup1.ItemIndex of
         0:
            begin
               DBGrid1.Visible := False;
               DBGrid2.Visible := True;
               with CDSet4 do
               begin
                  DisableControls;
                  Close;
                  Parameters.ParamByName('iFIS_DTE').Value := Format('%4.4d', [Spe_Year.Value]) +
                     Format('%2.2d', [Spe_Mon.Value]);
                  Open;
                  EnableControls;
               end;
            end;
         1:
            begin
               DBGrid1.Visible := True;
               DBGrid2.Visible := False;
               with CDSet1 do
               begin
                  DisableControls;
                  Close;
                  Parameters.ParamByName('iFIS_DTE').Value := Format('%4.4d', [Spe_Year.Value]) +
                     Format('%2.2d', [Spe_Mon.Value]);
                  Open;
                  EnableControls;
               end;
            end;
      end;

      fDEPT_CD := '';
      fACCT_CD := '';

      // 조회일자의 말일자를 보여준다.
      DTP_Date.Date := StrToDate2(GetLastDate(StrToDate2(Format('%4.4d', [Spe_Year.Value]) +
         Format('%2.2d', [Spe_Mon.Value]) + '01')));

   finally
      HideWait;
   end;
end;

// 화면종료

procedure TGC1270S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
   GC1270S := nil;
end;

// 초기화

procedure TGC1270S.FormShow(Sender: TObject);
var
   yyyy, mm, dd: Word;
begin
   DecodeDate(Now, yyyy, mm, dd);

   DTP_Date.Date := StrToDate(gSysDate_1);
   Spe_Year.Value := yyyy;
   Spe_Mon.Value := mm;
   RadioGroup1.ItemIndex := 1;
end;

// 엔터키

procedure TGC1270S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
end;

// 종료

procedure TGC1270S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

// 부서코드,부서명 Setting

procedure TGC1270S.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 같은 부서코드,코드명은 지운다.
   if fDEPT_CD <> CDSet1.FieldByName('DEPT_CD').AsString then
   begin
      CDSet1.FieldByName('CaDEPT_CD').AsString := CDSet1.FieldByName('DEPT_CD').AsString;
      CDSet1.FieldByName('CaDEPT_NM').AsString := CDSet1.FieldByName('DEPT_NM').AsString;
      fDEPT_CD := CDSet1.FieldByName('DEPT_CD').AsString;
   end
   else
   begin
      CDSet1.FieldByName('CaDEPT_CD').AsString := '';
      CDSet1.FieldByName('CaDEPT_NM').AsString := '';
   end;
end;

// 출력

procedure TGC1270S.BitBtnPriClick(Sender: TObject);
begin
   if CDSet1.RecordCount = 0 then
   begin
      MessageDlgTimer('출력할 자료가 없습니다.');
      Exit;
   end;

   try
      ShowWait(005);
      Application.ProcessMessages;

      Application.CreateForm(TGC1270S1, GC1270S1);
      GC1270S1.CDSet1.Clone(CDSet1);
      GC1270S1.Qrl_Title.Caption := IntToStr(Spe_Year.Value) + '년 ' +
         IntToStr(Spe_Mon.Value) + '월 검수입고내역 계정별 집계표';

      GC1270S1.QuickRep1.ReportTitle := GC1270S1.Qrl_Title.Caption;

      GC1270S1.QuickRep1.Preview;

   finally
      GC1270S1 := nil;
      GC1270S1.Free;
   end;
end;

// 전체출력

procedure TGC1270S.BitBtnAllPriClick(Sender: TObject);
var
   wMonth: string;
begin
   try
      ShowWait(005);
      Application.ProcessMessages;

      wMonth := Format('%4.4d', [Spe_Year.Value]) + Format('%2.2d', [Spe_Mon.Value]);

      Application.CreateForm(TGC1270S2, GC1270S2);
      with GC1270S2.CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := '	select 	a.PUTIN_NO			        PUTIN_NO,            '
            + '   	    SUBSTRING(a.PUTIN_NO,2,5)	DEPT_CD,           '
            + '   	    a.FIS_DTE			          FIS_DTE,             '
            + '   	    a.ORDER_DTE			        ORDER_DTE,           '
            + '   	    a.ROWNO				          ROWNO,               '
            + '   	    a.COST_UNT			        COST_UNT,            '
            + '   	    a.ACCT_CD			          ACCT_CD,             '
            + '   	    a.VENDOR_CD			        VENDOR_CD,           '
            + '   	    a.MONY				          MONY,                '
            + '   	    a.OG_SCHDTE			        OG_SCHDTE,           '
            + '   	    a.OG_DTE			          OG_DTE,              '
            + '   	    a.CHECK_NO			        CHECK_NO,            '
            + '   	    a.DELAY_DAYS			      DELAY_DAYS,          '
            + '   	    a.DELAY_MONY			      DELAY_MONY,          '
            + '   	    a.TEXT				          TEXT,                '
            + '   	    b.VENDOR_NM			        VENDOR_NM,           '
            + '   	    b.ACCNO				          ACCNO,               '
            + '   	    c.DEPT_NM			          DEPT_NM,             '
            + '   	    d.ACCT_NM			          ACCT_NM              '
            + '    from GCSLNPYT a,                                  '
            + '   	   ( select a.VENDOR_CD,                         '
            + '   	            a.VENDOR_NM,                         '
            + '   	            a.BIZSNO,                            '
            + '   	            Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO  ACCNO, '
            + '   	            a.PRESI,                             '
            + '   	            a.PHONE1                             '
            + '   	       from GEVNDIFT a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b '
            + '   	      where ISNULL(a.VALID, ''Y'') <> ''N''      '
            + '   	        and a.BNK_CD *= b.CCD                    '
            + '   	    ) b, CCDEPART c, GCCACCTT d                  '
            + '   where ISNULL(a.OG_DTE,''*'') = ''*''               '
            + '   	and	a.RPLC_SLPNO LIKE ''' + wMonth + ''' + ''%''     '
            + '   	and a.COMP_YN = ''M''                            '
            + '   	and a.MONY <> 0                                  '
            + '   	and a.VENDOR_CD *= b.BIZSNO                      '
            + '   	and rtrim(SUBSTRING(a.PUTIN_NO,2,5)) = c.DEPT_CD '
            + '   	and a.ACCT_CD = d.ACCT_CD                        '
            + '   order by rtrim(SUBSTRING(a.PUTIN_NO,2,5)), a.ACCT_CD, CASE b.ACCNO WHEN NULL THEN ''2'' ELSE ''1'' END, b.VENDOR_NM ';
         Open;
      end;

      GC1270S2.Qrl_Title.Caption := IntToStr(Spe_Year.Value) + '년 ' +
         IntToStr(Spe_Mon.Value) + '월 검수입고내역 미지불내역표';

      GC1270S2.QuickRep1.ReportTitle := GC1270S2.Qrl_Title.Caption;

      GC1270S2.QuickRep1.Preview;

   finally
      GC1270S2 := nil;
      GC1270S2.Free;
   end;
end;

// 계정별집계내역 엑셀저장

procedure TGC1270S.bbt_ExcelClick(Sender: TObject);
begin
   case RadioGroup1.ItemIndex of
      0:
         begin
            if (not CDSet4.Active) or (CDSet4.RecordCount = 0) then
               exit;
            CDSToExcel(CDSet4);
         end;
      1:
         begin
            if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
               exit;
            CDSToExcel(CDSet1);
         end;
   end;
end;

// 미지불내역 엑셀저장

procedure TGC1270S.bbt_ExcelNotClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      CDSet2.Close;
      CDSet2.Parameters.ParamByName('iFIS_DTE').Value := Format('%4.4d', [Spe_Year.Value]) +
         Format('%2.2d', [Spe_Mon.Value]);
      CDSet2.Open;

      if (CDSet2.RecordCount = 0) then
      begin
         MessageDlg('미지불내역이 존재하지 않습니다.', mtInformation, [mbOK], 0);
         Exit;
      end;

      CDSToExcel(CDSet2);

   finally
      Screen.Cursor := crDefault;
   end;
end;

// 월별미지불내역

procedure TGC1270S.bbt_ExcelMonClick(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      CDSet3.Close;
      CDSet3.Parameters.ParamByName('iFIS_DTE').Value := Format('%4.4d', [Spe_Year.Value]) +
         Format('%2.2d', [Spe_Mon.Value]);
      CDSet3.Parameters.ParamByName('iOG_DTE').Value := DateToStr2(DTP_Date.Date);
      CDSet3.Open;

      if (CDSet3.RecordCount = 0) then
      begin
         MessageDlg('당월 미지불내역이 존재하지 않습니다.', mtInformation, [mbOK], 0);
         Exit;
      end;

      // 엑셀저장
      CDSToExcel(CDSet3);

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC1270S.CDSet4CalcFields(DataSet: TDataSet);
begin
   // 같은 계정코드,코드명은 지운다.
   if fACCT_CD <> CDSet4.FieldByName('ACCT_CD').AsString then
   begin
      CDSet4.FieldByName('CaACCT_CD').AsString := CDSet4.FieldByName('ACCT_CD').AsString;
      CDSet4.FieldByName('CaACCT_NM').AsString := CDSet4.FieldByName('ACCT_NM').AsString;
      fACCT_CD := CDSet4.FieldByName('ACCT_CD').AsString;
   end
   else
   begin
      CDSet4.FieldByName('CaACCT_CD').AsString := '';
      CDSet4.FieldByName('CaACCT_NM').AsString := '';
   end;
end;

end.
