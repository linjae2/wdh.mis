unit GC1230T;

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
   Buttons,
   Grids,
   DBGrids,
   ComCtrls,
   ExtCtrls,
   Db,
   DBClient,
   DBCtrls,
   Mask,
   ADODB;

type
   TGC1230S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label1: TLabel;
      Label2: TLabel;
      Label8: TLabel;
      DBGrid1: TDBGrid;
      MEdit1: TMaskEdit;
      DBLCBoxVC: TDBLookupComboBox;
      DTP1: TDateTimePicker;
      DTP2: TDateTimePicker;
      CheckBox1: TCheckBox;
      CheckBox2: TCheckBox;
      Label6: TLabel;
      Label7: TLabel;
      Label3: TLabel;
      StaticText1: TStaticText;
      StaticText2: TStaticText;
      StaticText3: TStaticText;
      Label9: TLabel;
      StaticText4: TStaticText;
      Label11: TLabel;
      StaticText5: TStaticText;
      BitBtn1: TBitBtn;
      btnPrint: TBitBtn;
      BitBtn3: TBitBtn;
      btn_DelPrint: TBitBtn;
      DS1: TDataSource;
      pnlMeasure: TPanel;
      Label4: TLabel;
      cbxBig: TComboBox;
      Label5: TLabel;
      edtSmall: TEdit;
      Bevel1: TBevel;
      bbtOk: TBitBtn;
      bbt_Excel: TBitBtn;
      RadioGroup1: TRadioGroup;
      CDSet1: TADOQuery;
      CDSet1SHEET_NO: TStringField;
      CDSet1CHECK_NO: TStringField;
      CDSet1OG_DTE: TStringField;
      CDSet1OG_SCHDTE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSet1VENDOR_NM: TStringField;
      CDSet1PRESI: TStringField;
      CDSet1ACCNO: TStringField;
      CDSet1ORDER_DTE: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1DELAY_MONY: TBCDField;
      CDSet1MONY: TBCDField;
      CDSet1TITLE: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1DET_REQ_NO: TStringField;
      CDSet1DELAY_DAYS: TIntegerField;
      CDSet1ACCNO_YN: TStringField;
      Bevel2: TBevel;
      CDSet1CaMBRYN: TStringField;
      CDSetTemp: TADOQuery;
      bbtnDateSelector: TBitBtn;
      CDSet1COMMISSION: TBCDField;
      CDSet1SLP_CD: TStringField;
      bbtn_EzCommitionPrint: TBitBtn;
      CDSet1EZTRAN: TStringField;
      Label10: TLabel;
      StaticText6: TStaticText;
    CDSet1ACCNM: TStringField;
      procedure BitBtnEndClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure BitBtnSelClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure DBLCBoxVCClick(Sender: TObject);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure MEdit1Change(Sender: TObject);
      procedure btnPrintClick(Sender: TObject);
      procedure bbtOkClick(Sender: TObject);
      procedure btn_DelPrintClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure bbtnDateSelectorClick(Sender: TObject);
      procedure bbtn_EzCommitionPrintClick(Sender: TObject);
   private
      procedure SumMONY;
      procedure SetFilter;                        // 조회시 조건부여(전표종류와 지불 미지불 여부)
   public
      { Public declarations }
   end;

var
   GC1230S: TGC1230S;

implementation

uses mUtils,
   GCCommon,
   GC1230T1,
   GC1230T2,
   GCCMNDMT,
   GC1230T4;

{$R *.DFM}

procedure TGC1230S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1230S.FormShow(Sender: TObject);
begin
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);
end;

procedure TGC1230S.SumMONY;
var
   wMONY, wDELAY_MONY, wCOMMISSION, wPAY: Double;
begin
   wMONY := 0;
   wDELAY_MONY := 0;
   wCOMMISSION := 0;
   wPAY := 0;

   CDSet1.First;
   while not CDSet1.EOF do
   begin
      //입고금액
      wMONY := wMONY + CDSet1.FieldByName('D_MONY').AsFloat;
      //지체상금
      wDELAY_MONY := wDELAY_MONY + CDSet1.FieldByName('DELAY_MONY').AsFloat;
      //이지수수료
      wCOMMISSION := wCOMMISSION + CDSet1.FieldByName('COMMISSION').AsFloat;

      if CDSet1.FieldByName('OG_SCHDTE').AsString <> '' then
      begin
         wPAY := wPAY + CDSet1.FieldByName('D_MONY').AsFloat
            - CDSet1.FieldByName('DELAY_MONY').AsFloat;
      end;
      CDSet1.Next;
   end;

   //입고금액
   StaticText1.Caption := FloatToStrF(wMONY, ffCurrency, 15, 0);
   //지체상금
   StaticText2.Caption := FloatToStrF(wDELAY_MONY, ffCurrency, 15, 0);
   //이지수수료
   StaticText6.Caption := FloatToStrF(wCOMMISSION, ffCurrency, 15, 0);
   //지불해야할 금액
   StaticText3.Caption := FloatToStrF(wMONY - wDELAY_MONY, ffCurrency, 15, 0);
   //지출예정금액
   StaticText4.Caption := FloatToStrF(wPAY, ffCurrency, 15, 0);
   //미불금액
   StaticText5.Caption := FloatToStrF(wMONY - wDELAY_MONY - wPAY, ffCurrency, 15, 0);

   CDSet1.First;
end;

procedure TGC1230S.SetFilter;
begin
   if (not CDSet1.Active) then
      exit;

   CDSet1.Filtered := False;
   CDSet1.Filter := '';
   CDSet1.Filtered := True;

   CDSet1.Filtered := False;
   CDSet1.Filter := '';

   // 물건비 and 지불
   if (RadioGroup1.ItemIndex = 1) and (CheckBox1.Checked and not CheckBox2.Checked) then
      CDSet1.Filter := '(OG_DTE <> '' '') and (SLP_CD = ''5'')'
         // 물건비 and 미지불
   else
      if (RadioGroup1.ItemIndex = 1) and (CheckBox2.Checked and not CheckBox1.Checked) then
      CDSet1.Filter := '(OG_DTE = '' '') and (SLP_CD = ''5'')'
         // 물건비 and 지불 and 미지불
   else
      if (RadioGroup1.ItemIndex = 1) and (CheckBox2.Checked and CheckBox1.Checked) then
      CDSet1.Filter := '(SLP_CD = ''5'')'
         // 일반지출 and 지불
   else
      if (RadioGroup1.ItemIndex = 2) and (CheckBox1.Checked and not CheckBox2.Checked) then
      CDSet1.Filter := '((SLP_CD = ''2'') and (OG_DTE <> '' '') and (CHECK_NO <> '' ''))'
         // 일반지출 and 미지불
   else
      if (RadioGroup1.ItemIndex = 2) and (CheckBox2.Checked and not CheckBox1.Checked) then
      CDSet1.Filter := '((SLP_CD = ''2'') and (OG_DTE <> '' '') and (CHECK_NO = '' ''))'
         // 일반지출 and 지불 and 미지불
   else
      if (RadioGroup1.ItemIndex = 2) and (CheckBox2.Checked and CheckBox1.Checked) then
   begin
      CDSet1.Filter := '(SLP_CD = ''2'')';
   end;

   CDSet1.Filtered := True;
end;

// 조회

procedure TGC1230S.BitBtnSelClick(Sender: TObject);
var
   sOG_DTE, eOG_DTE, sFIS_DTE, eFIS_DTE: string;
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      // 지불
      if CheckBox1.Checked and not CheckBox2.Checked then
      begin
         sOG_DTE := DateToStr2(DTP1.Date);
         eOG_DTE := DateToStr2(DTP2.Date);
         sFIS_DTE := '0';
         eFIS_DTE := '0';
      end
         // 미지불
      else
         if CheckBox2.Checked and not CheckBox1.Checked then
      begin
         sOG_DTE := '0';
         eOG_DTE := '0';
         sFIS_DTE := DateToStr2(DTP1.Date);
         eFIS_DTE := DateToStr2(DTP2.Date);
      end
         // 지불.미지불
      else
      begin
         sOG_DTE := DateToStr2(DTP1.Date);
         eOG_DTE := DateToStr2(DTP2.Date);
         sFIS_DTE := DateToStr2(DTP1.Date);
         eFIS_DTE := DateToStr2(DTP2.Date);
      end;

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         SQL.Text := ' select A.FIS_DTE+''-''+A.SLP_CD+''-''+A.BIL_NO	SHEET_NO,           ' + #13
            + '        ISNULL(A.CHECK_NO, '' '')                CHECK_NO,           ' + #13
            + '        ISNULL(A.FIS_DTE, '' '')                 OG_DTE,             ' + #13
            + '        C.OG_SCHDTE				                      OG_SCHDTE,          ' + #13
            + '        case A.BIL_CD WHEN ''3'' THEN ''''     WHEN ''4'' THEN ''''     else A.VENDOR    END VENDOR,     ' + #13
            + '        case A.BIL_CD WHEN ''3'' THEN A.VENDOR WHEN ''4'' THEN A.VENDOR else D.VENDOR_NM END VENDOR_NM,  ' + #13
            + '        D.PRESI						                      PRESI,              ' + #13
            + '        D.ACCNM						                      ACCNM,              ' + #13
            + '        D.ACCNO						                      ACCNO,              ' + #13
            + '        case ISNULL(C.ORDER_DTE,''*'') WHEN ''*'' THEN CONVERT(VARCHAR(8), DATEADD(DD, ISNULL(C.DELAY_DAYS,0), CONVERT(DATE, C.FIS_DTE)), 112) else C.ORDER_DTE END ORDER_DTE, ' + #13
            + '        C.FIS_DTE						                    FIS_DTE,            ' + #13
            + '        ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)		D_MONY,             ' + #13
            + '        ISNULL(B.DELAY_MONY,0)					          DELAY_MONY,         ' + #13
            + '        ISNULL(C.COMMISSION,0)					          COMMISSION,         ' + #13
            + '        ISNULL(A.D_MONY,0)-ISNULL(A.C_MONY,0)- ISNULL(B.DELAY_MONY,0)- ISNULL(C.COMMISSION,0) MONY, ' + #13
            + '        A.TITLE						                      TITLE,              ' + #13
            + '        case A.SLP_CD WHEN ''5'' THEN C.FUNDS_CD else A.ACCT_CD END	ACCT_CD,' + #13
            + '        E.ACCT_NM						                    ACCT_NM,            ' + #13
            + '        ISNULL(A.DET_REQ_NO,'''')                DET_REQ_NO,         ' + #13
            + '        ISNULL(C.DELAY_DAYS,0)                   DELAY_DAYS,         ' + #13
            + '        case ISNULL(D.ACCNO,''*'') WHEN ''*'' THEN ''2'' else ''1'' END ACCNO_YN, ' + #13
            + '        A.SLP_CD 						                    SLP_CD,              ' + #13
            + '        C.EZTRAN 						                    EZTRAN              ' + #13
            + '   from                                                              ' + #13
            + '      (                                                              ' + #13
            + '          select BIL_CD, ACCT_CD, CHECK_NO, TITLE, ISNULL(DET_REQ_NO,'''') DET_REQ_NO,  ' + #13
            + '                 VENDOR, FIS_DTE, SLP_CD, BIL_NO, ISNULL(ROWNO,0) ROWNO, ISNULL(D_MONY,0) D_MONY, ISNULL(C_MONY,0) C_MONY ' + #13
            + '           from GCSLIPFT                                             ' + #13
            + '          where FIS_DTE BETWEEN ''' + sOG_DTE + ''' AND ''' + eOG_DTE + '''  ' + #13
            // 대체전표는 자동분개이므로 제외시킨다. (2005-01-10)
// 수입및 자동수입 전표 금액을 제외시키기위해 1,4 추가 (2005-05-16)
         + '            and SLP_CD not in (''1'',''4'',''3'',''6'')                          ' + #13
            + '            and ACCT_CD NOT IN (case SLP_CD WHEN ''1'' THEN ''*'' else ''612992'' END,''' + gsGIACCT_CD + ''', ''11114'') ' + #13
            + '            and SUBSTRING(VENDOR,1,1) between ''0'' and ''9''        ' + #13
            + '            and LEN(VENDOR) >= 10                                    ' + #13
            + '            and VENDOR LIKE RTRIM(''' + MEdit1.Text + ''') + ''%''       ' + #13
            + '      ) A,                                                           ' + #13
            + '      (                                                              ' + #13
            + '         select aa.TITLE,   ISNULL(aa.DET_REQ_NO,'''')  DET_REQ_NO,  ' + #13
            + '                aa.VENDOR,  aa.FIS_DTE, aa.SLP_CD, aa.BIL_NO,        ' + #13
            + '                ISNULL(bb.C_MONY,0) DELAY_MONY, ISNULL(MAX(aa.ROWNO),0) ROWNO  ' + #13
            + '           from                                                      ' + #13
            + '             (                                                       ' + #13
            + '                select TITLE, DET_REQ_NO, VENDOR, FIS_DTE, SLP_CD, BIL_NO, ROWNO, D_MONY, ACCT_CD    ' + #13
            + '                  from GCSLIPFT                                      ' + #13
            + '                 where FIS_DTE BETWEEN ''' + sOG_DTE + ''' AND ''' + eOG_DTE + '''' + #13
            + '                   and SLP_CD not in (''1'',''4'',''3'',''6'')                   ' + #13
            + '                   and ACCT_CD NOT IN (case SLP_CD WHEN ''1'' THEN ''*'' else ''612992'' END,''' + gsGIACCT_CD + ''', ''11114'') ' + #13
            + '                   and SUBSTRING(VENDOR,1,1) between ''0'' and ''9'' ' + #13
            + '                   and LEN(VENDOR) >= 10                             ' + #13
            + '                   and SLP_ACT_CD >= ''7''                           ' + #13
            + '             )  aa,                                                  ' + #13
            + '             (                                                       ' + #13
            + '                select TITLE, DET_REQ_NO, VENDOR, FIS_DTE, SLP_CD, BIL_NO, ROWNO, C_MONY, ACCT_CD ' + #13
            + '                  from GCSLIPFT                                      ' + #13
            + '                 where FIS_DTE BETWEEN ''' + sOG_DTE + ''' AND ''' + eOG_DTE + '''' + #13
            + '                   and SLP_CD not in (''1'',''4'',''3'',''6'')                   ' + #13
            + '                   and ACCT_CD = ''612992''                          ' + #13
            + '                   and SUBSTRING(VENDOR,1,1) between ''0'' and ''9'' ' + #13
            + '                   and LEN(VENDOR) >= 10                             ' + #13
            + '                   and SLP_ACT_CD >= ''7''                           ' + #13
            + '             )  bb                                                   ' + #13
            + '          where aa.FIS_DTE    = bb.FIS_DTE                           ' + #13
            + '            and aa.BIL_NO     = bb.BIL_NO                            ' + #13
            + '            and aa.SLP_CD     = bb.SLP_CD                            ' + #13
            + '            and ISNULL(aa.DET_REQ_NO,''0'') = ISNULL(bb.DET_REQ_NO,''0'')' + #13
            + '            and aa.TITLE      = bb.TITLE                             ' + #13
            + '            and aa.ROWNO      < bb.ROWNO                             ' + #13
            + '          group by aa.VENDOR, aa.TITLE,  aa.DET_REQ_NO, aa.FIS_DTE,  ' + #13
            + '                   aa.SLP_CD, aa.BIL_NO, bb.C_MONY                   ' + #13
            + '      ) B ,                                                          ' + #13;
         SQL.Text := SQL.Text
            + '      (                                                              ' + #13
            + '         select b.C_ACCT_CD        	           ACCT_CD,              ' + #13
            + '                a.ACCT_CD      		           FUNDS_CD,             ' + #13
            + '                MAX(ISNULL(a.FIS_DTE,''''))	  FIS_DTE,              ' + #13
            + '                a.OG_DTE                       OG_DTE,               ' + #13
            + '                a.OG_SCHDTE                    OG_SCHDTE,            ' + #13
            + '                MAX(ISNULL(a.ORDER_DTE,''''))  ORDER_DTE,            ' + #13
            + '                a.VENDOR_CD  	                 VENDOR_CD,            ' + #13
            + '                a.PUTIN_NO 	                 PUTIN_NO,             ' + #13
            + '                a.EZTRAN 	                 EZTRAN,             ' + #13
            + '                MAX(ISNULL(a.DELAY_DAYS,0))	  DELAY_DAYS,           ' + #13
            + '                SUM(ISNULL(a.COMMISSION,0))    COMMISSION,                  ' + #13
            + '                SUM(ISNULL(a.MONY,0))          MONY                  ' + #13
            + '           from GCSLNPYT a, GCCACCTT b                               ' + #13
            + '          where a.OG_DTE BETWEEN ''' + sOG_DTE + ''' AND ''' + eOG_DTE + ''' ' + #13
            + '            and SUBSTRING(a.VENDOR_CD,1,1) between ''0'' and ''9''   ' + #13
            + '            and a.RPLC_YN = ''Y''                                    ' + #13
            + '            and a.COMP_YN = ''M''                                    ' + #13
            + '            and a.ACCT_CD = b.ACCT_CD                                ' + #13
            + '          group by b.C_ACCT_CD, a.ACCT_CD, a.OG_DTE, a.OG_SCHDTE, a.VENDOR_CD, a.PUTIN_NO, a.EZTRAN ' + #13
            + '      ) C,                                                           ' + #13
            + '      (                                                              ' + #13
//            + '         select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace(b.CODNAME,''은행'','''')+'' ''+a.ACCNO   ACCNO, a.PRESI, a.PHONE1 ' + #13
            + '         select a.VENDOR_CD, a.VENDOR_NM, a.BIZSNO, Str_replace(b.CODNAME,''은행'','''') ACCNM, a.ACCNO  ACCNO, a.PRESI, a.PHONE1 ' + #13
            + '           from GEVNDIFT  a, (SELECT CCD, CODNAME FROM CCCODEST WHERE CODEGUBN = ''107'') b ' + #13
            + '          where ISNULL(a.VALID, ''Y'') <> ''N''                      ' + #13
            + '            and a.BNK_CD *= b.CCD                                    ' + #13
            + '      ) D, GCCACCTT E                                                ' + #13
            + ' where A.FIS_DTE   *= B.FIS_DTE                                      ' + #13
            + '   and A.SLP_CD    *= B.SLP_CD                                       ' + #13
            + '   and A.BIL_NO    *= B.BIL_NO                                       ' + #13
            + '   and A.ROWNO     *= B.ROWNO                                        ' + #13
            + '   and A.VENDOR    *= B.VENDOR                                       ' + #13
            + '   and A.ACCT_CD   = E.ACCT_CD                                       ' + #13
            + '   and C.PUTIN_NO  =* A.DET_REQ_NO                                   ' + #13
            + '   and C.OG_DTE    =* A.FIS_DTE                                      ' + #13
            + '   and C.VENDOR_CD =* A.VENDOR                                       ' + #13
            + '   and C.ACCT_CD   =* A.ACCT_CD                                      ' + #13
            + '   and C.MONY      =* A.D_MONY                                       ' + #13
            + '   and A.VENDOR    *= D.BIZSNO                                       ' + #13
            + ' UNION ALL                                                           ' + #13
            + 'select ''''                     SHEET_NO,                            ' + #13
            + '       ISNULL(a.CHECK_NO, '' '')  CHECK_NO,                          ' + #13
            + '       ISNULL(a.OG_DTE,'' '')   OG_DTE,                              ' + #13
            + '       ISNULL(a.OG_SCHDTE, '' '') OG_SCHDTE,                         ' + #13
            + '       a.VENDOR_CD              VENDOR,                              ' + #13
            + '       b.VENDOR_NM              VENDOR_NM,                           ' + #13
            + '       b.PRESI                  PRESI,                               ' + #13
            + '       ''''                     ACCNM,                               ' + #13
            + '       ''''                     ACCNO,                               ' + #13
            + '       a.ORDER_DTE              ORDER_DTE,                           ' + #13
            + '       a.FIS_DTE                FIS_DTE,                             ' + #13
            + '       ISNULL(a.MONY,0)         D_MONY,                              ' + #13
            + '       ISNULL(a.DELAY_MONY,0)   DELAY_MONY,                          ' + #13
            + '       ISNULL(a.COMMISSION,0)   COMMISSION,                          ' + #13
            + '       ISNULL(a.MONY,0)- ISNULL(a.DELAY_MONY,0)- ISNULL(a.COMMISSION,0)   MONY,              ' + #13
            + '       a.TEXT                   TITLE,                               ' + #13
            + '       a.ACCT_CD                ACCT_CD,                             ' + #13
            + '       c.ACCT_NM                ACCT_NM,                             ' + #13
            + '       a.PUTIN_NO               DET_REQ_NO,                          ' + #13
            + '       ISNULL(a.DELAY_DAYS,0)   DELAY_DAYS,                          ' + #13
            + '       CASE ISNULL(b.ACCNO, ''*'') WHEN ''*'' THEN ''2'' ELSE ''1'' END  ACCNO_YN, ' + #13
            + '       ''5''                    SLP_CD ,                              ' + #13
            + '       a.EZTRAN                    EZTRAN                               ' + #13
            + '  from GCSLNPYT a,                                                   ' + #13
            + '               (select VENDOR_CD,VENDOR_NM,BIZSNO,ACCNO,PRESI,PHONE1 ' + #13
            + '                  from GEVNDIFT                                      ' + #13
            + '                 where ISNULL(VALID, ''Y'') != ''N'') b, GCCACCTT c  ' + #13
            + ' where a.FIS_DTE BETWEEN ''' + sFIS_DTE + ''' and ''' + eFIS_DTE + '''   ' + #13
            + '   and ISNULL(a.OG_DTE,''*'') = ''*''                                ' + #13
            + '   and SUBSTRING(a.VENDOR_CD,1,1) between ''0'' and ''9''            ' + #13
            + '   and a.VENDOR_CD like rtrim(''' + MEdit1.Text + ''') + ''%''           ' + #13
            + '   and a.COMP_YN    = ''M''                                          ' + #13
            + '   and a.RPLC_YN    = ''Y''                                          ' + #13
            + '   and a.VENDOR_CD *= b.BIZSNO                                       ' + #13
            + '   and a.ACCT_CD   *= c.ACCT_CD                                      ' + #13
            + ' order by SHEET_NO, ACCNO_YN, VENDOR_NM, FIS_DTE                     ' + #13;

         SQLWriter(CDSet1);

         Open;
         // Filter 사용자 함수(전표종류 및 지불, 미지불)
         SetFilter;
         if CDSet1.RecordCount = 0 then
         begin
            MessageDlgTimer('조건에 해당하는 자료가 없습니다.');
            //Exit;
         end;

         // 금액 Display
         SumMony;
         EnableControls;
      end;

   finally
      CDSet1.EnableControls;
      HideWait;
   end;
end;

procedure TGC1230S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   CanClose := True;
end;

// 지불, 미지불금액

procedure TGC1230S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1230S := nil;
end;

procedure TGC1230S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TMaskEdit(Sender) = MEdit1 then
      begin
         CDSet1.Filtered := False;
         DBLCBoxVC.KeyValue := MEdit1.Text;
         if MEdit1.Text <> '' then
            CDSet1.Filter := 'VENDOR = ''' + MEdit1.Text + ''''
         else
            CDSet1.Filter := '';
         CDSet1.Filtered := True;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC1230S.DBLCBoxVCClick(Sender: TObject);
begin
   MEdit1.Text := DBLCBoxVC.KeyValue;
end;

procedure TGC1230S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      DBLCBoxVC.KeyValue := '';
      MEdit1.Text := '';
   end;
end;

procedure TGC1230S.MEdit1Change(Sender: TObject);
begin
   DBLCBoxVC.KeyValue := MEdit1.Text;
end;

procedure TGC1230S.btnPrintClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   try
      ShowWait(005);
      Application.ProcessMessages;

      Application.CreateForm(TGC1230S1, GC1230S1);
      GC1230S1.CDSet1.Clone(CDSet1);
//// 2007-07-09 (+)
      GC1230S1.CDSet1.Filtered := CDSet1.Filtered;
      if CDSet1.Filtered then
         GC1230S1.CDSet1.Filter := CDSet1.Filter;

//////////////////
      CDSet1.First;
      GC1230S1.qrl_OgDte.Caption := '지출일자:' + Copy(CDSet1.FieldByName('OG_DTE').AsString, 1, 4) + '-' +
         Copy(CDSet1.FieldByName('OG_DTE').AsString, 5, 2) + '-' +
         Copy(CDSet1.FieldByName('OG_DTE').AsString, 7, 2);
      GC1230S1.QuickRep1.Preview;
   finally
      GC1230S1 := nil;
      GC1230S1.Free;
   end;
end;

// 산출근거를 확인시

procedure TGC1230S.bbtOkClick(Sender: TObject);
var
   sVendor: string;
   sVendorNm: string;
   sMony: Extended;
begin
   try
      Application.CreateForm(TGC1230S2, GC1230S2);

      // 거래처코드, 거래처명
      sVendor := CDSet1.FieldByName('VENDOR').AsString;
      sVendorNm := CDSet1.FieldByName('VENDOR_NM').AsString;

      with CDSet1 do
      begin
         DisableControls;
         sMony := 0;
         Filtered := False;
         Filter := 'VENDOR = ''' + sVendor + ''' AND DELAY_MONY > 0';
         Filtered := True;

         First;
         // 총금액은 지체상금의 합계로 출력한다. 1999.10.30
         while not eof do
         begin
            sMony := sMony + FieldByName('DELAY_MONY').AsFloat;
            Next;
         end;
         First;
      end;

      if CDSet1.RecordCount = 0 then
      begin
         MessageDlg(sVendorNm + '(' + sVendorNm + ')' + '에 해당하는 ' + #13 +
            '지체상금 내역이 존재하지 않습니다.', mtInformation, [mbOK], 0);
         exit;
      end;

      // Data Capy
      GC1230S2.CDSet1.Clone(CDSet1);
      // Value Display
      GC1230S2.qrl_VendorCd.Caption := '사업자번호  ' + GC1230S2.CDSet1.FieldByName('VENDOR').DisplayText;
      GC1230S2.qrl_Vendor.Caption := '상  호      ' + GC1230S2.CDSet1.FieldByName('VENDOR_NM').AsString;
      GC1230S2.qrl_Presi.Caption := '대표자      ' + GC1230S2.CDSet1.FieldByName('PRESI').AsString;
      GC1230S2.Qrl_RegDate.Caption := Copy(gSysDate, 1, 4) + '.' + Copy(gSysDate, 5, 2) + '.' + Copy(gSysDate, 7, 2);
      GC1230S2.Qrl_Name.Caption := gUserNm;
      GC1230S2.qrl_Mony.Caption := '일금 ' + To_KorNumber(sMony) + '원정' + '(' + Format('%m', [sMony]) + ')';
      GC1230S2.qrl_Big.Caption := cbxBig.Text;
      GC1230S2.qrl_Small.Caption := edtSmall.Text;
      // Preview
      GC1230S2.QuickRep1.PreviewModal;

   finally
      CDSet1.EnableControls;
      GC1230S2 := nil;
      GC1230S2.Free;
      CDSet1.Filtered := False;
      CDSet1.Filter := '';
      CDSet1.Filtered := True;
      pnlMeasure.Visible := False;
      Panel1.Enabled := True;
      Panel3.Enabled := True;
   end;
end;

procedure TGC1230S.btn_DelPrintClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   pnlMeasure.Visible := True;
   cbxBig.ItemIndex := 0;
   Panel1.Enabled := False;
   Panel3.Enabled := False;
end;

procedure TGC1230S.FormCreate(Sender: TObject);
begin
   // 거래처코드
   GCCmnDMS.CDSetVC.Close;
   GCCmnDMS.CDSetVC.Open;
   cbxBig.Items.Clear;
   cbxBig.Items.Add('1000');
   cbxBig.Items.Add('2000');
   RadioGroup1.ItemIndex := 0;                    // 전표종류 전체선택
end;

// EXCEL 저장

procedure TGC1230S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC1230S.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSetTemp do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT * FROM GEMEMBRT '
         + ' WHERE BIZSNO  = rtrim(''' + CDSet1.FieldByName('VENDOR').AsString + ''') '
         + '   AND STRDTE <= ''' + CDSet1.FieldByName('OG_DTE').AsString + '''        '
         + '   AND ENDDTE >= ''' + CDSet1.FieldByName('OG_DTE').AsString + '''        '
         + '   AND ISNULL(STRDTE,''*'') <> ''*'' AND ISNULL(ENDDTE,''*'') <> ''*''    ';
      Open;
      if RecordCount > 0 then
         CDSet1.FieldByName('CaMBRYN').AsString := 'Y'
      else
         CDSet1.FieldByName('CaMBRYN').AsString := 'N';
   end;
end;

procedure TGC1230S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

procedure TGC1230S.bbtn_EzCommitionPrintClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   try
      ShowWait(005);
      Application.ProcessMessages;

      Application.CreateForm(TGC1230S4, GC1230S4);
      GC1230S4.CDSet1.Clone(CDSet1);

      GC1230S4.CDSet1.Filter := 'EZTRAN = ''Y''';
      GC1230S4.CDSet1.Filtered := True;

      if GC1230S4.CDSet1.RecordCount > 0 then
      begin
         GC1230S4.CDSet1.First;
         GC1230S4.isPrepare := True;
         GC1230S4.QuickRep1.Prepare;

         GC1230S4.CDSet1.First;
         GC1230S4.isPrepare := False;
         GC1230S4.QuickRep1.Preview;
      end
      else
      begin
         MessageDlg('이지수수료 공제내역 출력 대상 자료가 존재하지 않습니다.', mtInformation, [mbOK], 0);

         HideWait;
      end;
   finally
      GC1230S4.CDSet1.Filtered := False;
      GC1230S4 := nil;
      GC1230S4.Free;

      Screen.Cursor := crDefault;
   end;
end;

end.
