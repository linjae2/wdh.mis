unit GC1231T;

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
   ADODB,
   MaskUtils;

type
   TGC1231S = class(TForm)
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
      DS1: TDataSource;
      bbt_Excel: TBitBtn;
      Bevel2: TBevel;
      CDSetTemp: TADOQuery;
      CDSet1: TADOQuery;
      CDSet1SV_DTE: TStringField;
      CDSet1SMALLYN: TStringField;
      CDSet10PUTIN_NO: TStringField;
      CDSet10SHEET_NO: TStringField;
      StringField1: TStringField;
      StringField2: TStringField;
      CDSet10PRESI: TStringField;
      CDSet10ACCNO: TStringField;
      StringField3: TStringField;
      CDSet10ORDER_DTE: TStringField;
      CDSet10MONY: TBCDField;
      CDSet10DELAY_MONY: TBCDField;
      BCDField1: TBCDField;
      CDSet10TEXT: TStringField;
      CDSet10PHONE1: TStringField;
      CDSet10CHECK_NO: TStringField;
      CDSet10ACCNO_YN: TStringField;
      CDSet10MBRYN: TStringField;
      CDSet1SV_CK: TStringField;
      CDSet1CaMBRYN: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1COMMISSION: TBCDField;
      CDSet1EZTRAN: TStringField;
      Label4: TLabel;
      StaticText6: TStaticText;
      bbtnDateSelector: TBitBtn;
      DBGrid2: TDBGrid;
      Splitter1: TSplitter;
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
      procedure FormCreate(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure DBGrid1DblClick(Sender: TObject);
      procedure bbtnDateSelectorClick(Sender: TObject);
   private
      procedure SumMONY;
   public
      { Public declarations }
   end;

var
   GC1231S: TGC1231S;

implementation

uses mUtils,
   GCCommon,
   GCCMNDMT,
   GC1231T1,
   GC1100T;

{$R *.DFM}

procedure TGC1231S.BitBtnEndClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1231S.FormShow(Sender: TObject);
begin
   DTP1.Date := StrToDate(gSysDate_1);
   DTP2.Date := StrToDate(gSysDate_1);
end;

procedure TGC1231S.SumMONY;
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
      wMONY := wMONY + CDSet1.FieldByName('C_MONY').AsFloat;
      //지체상금
      wDELAY_MONY := wDELAY_MONY + CDSet1.FieldByName('DELAY_MONY').AsFloat;
      //이지수수료
      wCOMMISSION := wCOMMISSION + CDSet1.FieldByName('COMMISSION').AsFloat;

      if CDSet1.FieldByName('FIS_DTE').AsString <> '' then
      begin
         wPAY := wPAY + CDSet1.FieldByName('C_MONY').AsFloat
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

// 조회

procedure TGC1231S.BitBtnSelClick(Sender: TObject);
begin

   try

      //쿼리의 조회조건을 세팅한다.
      with CDSetTemp do
      begin
         Close;
         SQl.Clear;
         SQL.Text := ' SELECT COUNT(PUTIN_NO) ' + #13
            + '  FROM GCSLNPYT ' + #13
            + ' WHERE OG_DTE IS NOT NULL ' + #13
            + '   AND OG_DTE BETWEEN ''' + DATETOSTR2(DTP1.DATE) + ''' AND ''' + DATETOSTR2(DTP2.DATE) + '''' + #13
            + '   AND RPLC_YN = ''Y'' ';

         Open;

         if Fields[0].AsInteger = 0 then
         begin
            MessageDlgTimer('해당하는 자료가 존재하지 않습니다.');
            Exit;
         end;
      end;

      with CDSet1 do
      begin
         try
            ShowWait(001);
            Application.ProcessMessages;

            CLose;
            Sql.Clear;
            SQL.Text := ' SELECT SV_DTE, ' + #13
               + '         SV_CK, ' + #13
               + '         SMALLYN, ' + #13
               + '         PUTIN_NO, ' + #13
               + '         SHEET_NO, ' + #13
               + '         VENDOR_CD, ' + #13
               + '         VENDOR_NM, ' + #13
               + '         PRESI, ' + #13
               + '         ACCNO, ' + #13
               + '         FIS_DTE, ' + #13
               + '         ORDER_DTE, ' + #13
               + '         MONY, ' + #13
               + '         DELAY_MONY, ' + #13
               + '         C_MONY, ' + #13
               + '         TEXT, ' + #13
               + '         PHONE1, ' + #13
               + '         CHECK_NO, ' + #13
               + '         ACCT_CD, ' + #13
               + '         COMMISSION, ' + #13
               + '         EZTRAN, ' + #13
               + '         CASE MBRYN WHEN ''Y'' THEN ''3'' ELSE ACCNO_YN END  ACCNO_YN, ' + #13
               + '         MBRYN ' + #13
               + '    FROM(SELECT C.SV_DTE                       SV_DTE, ' + #13
               + '                C.SV_CK                        SV_CK, ' + #13
               + '                D.SMALLYN                      SMALLYN, ' + #13
               + '                A.PUTIN_NO                     PUTIN_NO, ' + #13
               + '                C.SHEET_NO                     SHEET_NO, ' + #13
               + '                C.VENDOR                       VENDOR_CD, ' + #13
               + '                D.VENDOR_NM                    VENDOR_NM, ' + #13
               + '                D.PRESI                        PRESI, ' + #13
               + '                ''367-01-206176''              ACCNO, ' + #13
               + '                A.FIS_DTE                      FIS_DTE, ' + #13
               + '                A.ORDER_DTE                    ORDER_DTE, ' + #13
               + '                ISNULL(C.C_MONY,0) + ISNULL(C.DELAY_MONY,0)  MONY, ' + #13
               + '                C.DELAY_MONY                   DELAY_MONY, ' + #13
               + '                C.C_MONY                       C_MONY, ' + #13
               + '                C.TITLE                        TEXT, ' + #13
               + '                D.PHONE1                       PHONE1, ' + #13
               + '                C.CHECK_NO                     CHECK_NO, ' + #13
               + '                C.ACCT_CD                      ACCT_CD, ' + #13
               + '                A.COMMISSION                   COMMISSION, ' + #13
               + '                A.EZTRAN                       EZTRAN, ' + #13
               + '                CASE ISNULL(D.ACCNO, '''') WHEN '''' THEN ''2'' ELSE ''1'' END ACCNO_YN, ' + #13
               + '                ''Y''                            MBRYN ' + #13
               + '           FROM(SELECT FIS_DTE||''-''||SLP_CD||''-''||BIL_NO  SHEET_NO, ' + #13
               + '                       VENDOR, ' + #13
               + '                       CHECK_NO, ' + #13
               + '                       FIS_DTE, ' + #13
               + '                       ISNULL(DET_REQ_NO, ''0'') DET_REQ_NO, ' + #13
               + '                       TITLE, ' + #13
               + '                       SV_CK, ' + #13
               + '                       SV_DTE, ' + #13
               + '                       ACCT_CD, ' + #13
               + '                       SUM( CASE ACCT_CD WHEN ''' + GSGIACCT_CD + '''  THEN C_MONY ELSE 0 END ) C_MONY, ' + #13
               + '                       SUM( CASE ACCT_CD WHEN ''612992'' THEN C_MONY ELSE 0 END ) DELAY_MONY ' + #13
               + '                  FROM GCSLIPFT ' + #13
               + '                 WHERE FIS_DTE BETWEEN ''' + DATETOSTR2(DTP1.DATE) + ''' AND ''' + DATETOSTR2(DTP2.DATE) + '''' + #13
               + '                   AND ACCT_CD IN (''' + GSGIACCT_CD + ''', ''612992'') ' + #13
               + '                   AND SLP_CD IN (''2'', ''5'') ' + #13
               + '                   AND LEN(VENDOR) >= 10 ' + #13
               + '                   AND ABS(C_MONY) > 0 ' + #13
               + '                 GROUP BY FIS_DTE, SLP_CD, BIL_NO, VENDOR, CHECK_NO, FIS_DTE, DET_REQ_NO, TITLE, SV_CK, SV_DTE, ACCT_CD ' + #13
               + '               ) C, ' + #13
               + '               (SELECT PUTIN_NO, ' + #13
               + '                       TEXT, ' + #13
               + '                       VENDOR_CD, ' + #13
               + '                       OG_DTE, ' + #13
               + '                       CHECK_NO, ' + #13
               + '                       FIS_DTE, ' + #13
               + '                       EZTRAN, ' + #13
               + '                       SUM(COMMISSION) COMMISSION, ' + #13
               + '                       MAX(ORDER_DTE)  ORDER_DTE ' + #13
               + '                  FROM GCSLNPYT ' + #13
               + '                 WHERE OG_DTE IS NOT NULL ' + #13
               + '                   AND OG_DTE BETWEEN ''' + DATETOSTR2(DTP1.DATE) + ''' AND ''' + DATETOSTR2(DTP2.DATE) + '''' + #13
               + '                   AND RPLC_YN = ''Y'' ' + #13
               + '                 GROUP BY PUTIN_NO, TEXT, VENDOR_CD, OG_DTE, CHECK_NO, FIS_DTE, EZTRAN ' + #13
               + '               ) A, ' + #13
               + '               (SELECT A.BIZSNO,    A.SMALLYN, A.STRDTE, A.ENDDTE, C.VENDOR_CD, ' + #13
               + '                       C.VENDOR_NM, C.BIZSNO,  C.ACCNO,  C.PRESI,  C.PHONE1 ' + #13
               + '                  FROM GEMEMBRT A, GEVNDIFT C ' + #13
               + '                 WHERE A.BIZSNO              = C.BIZSNO ' + #13
               + '                   AND ISNULL(C.VALID, ''Y'') != ''N'' ' + #13
               + '               ) D ' + #13
               + '          WHERE A.PUTIN_NO          =* C.DET_REQ_NO ' + #13
               + '            AND A.OG_DTE            =* C.FIS_DTE ' + #13
               + '            AND A.VENDOR_CD         =* C.VENDOR ' + #13
               + '            AND A.TEXT              =* C.TITLE ' + #13
               + '            AND C.VENDOR            =  D.BIZSNO ' + #13
               + '            AND C.FIS_DTE BETWEEN D.STRDTE AND D.ENDDTE ' + #13
               + '         ) A ' + #13
               + '  ORDER BY VENDOR_NM ';

            SQLWriter(CDSet1);

            Open;

            First;
            EnableControls;

            SumMONY;

            HideWait;
         except
            HideWait;
         end;

      end;

   finally
      if Self.CDSet1.Active then
      begin
         btnPrint.Enabled := (Self.CDSet1.RecordCount > 0);
         bbt_Excel.Enabled := (Self.CDSet1.RecordCount > 0);
      end;
   end;
end;

procedure TGC1231S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   CanClose := True;
end;

// 지불, 미지불금액

procedure TGC1231S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC1231S := nil;
end;

procedure TGC1231S.EnterKeyPress(Sender: TObject; var Key: Char);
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

procedure TGC1231S.DBLCBoxVCClick(Sender: TObject);
begin
   MEdit1.Text := DBLCBoxVC.KeyValue;
end;

procedure TGC1231S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      DBLCBoxVC.KeyValue := '';
      MEdit1.Text := '';
   end;
end;

procedure TGC1231S.MEdit1Change(Sender: TObject);
begin
   DBLCBoxVC.KeyValue := MEdit1.Text;
end;

procedure TGC1231S.btnPrintClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;

   try
      ShowWait(005);
      Application.ProcessMessages;

      Application.CreateForm(TGC1231S1, GC1231S1);
      GC1231S1.CDSet1.Clone(CDSet1);
      CDSet1.First;
      GC1231S1.qrl_OgDte.Caption := '지출일자:' + Copy(CDSet1.FieldByName('FIS_DTE').AsString, 1, 4) + '-' +
         Copy(CDSet1.FieldByName('FIS_DTE').AsString, 5, 2) + '-' +
         Copy(CDSet1.FieldByName('FIS_DTE').AsString, 7, 2);
      GC1231S1.QuickRep1.Preview;
   finally
      GC1231S1 := nil;
      GC1231S1.Free;
   end;
end;

// 산출근거를 확인시

procedure TGC1231S.FormCreate(Sender: TObject);
begin
   // 거래처코드
   GCCmnDMS.CDSetVC.Close;
   GCCmnDMS.CDSetVC.Open;
end;

// EXCEL 저장

procedure TGC1231S.bbt_ExcelClick(Sender: TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount = 0) then
      exit;
   CDSToExcel(CDSet1);
end;

procedure TGC1231S.CDSet1CalcFields(DataSet: TDataSet);
begin
   with CDSetTemp do
   begin
      Close;
      Sql.Clear;
      SQL.Text := 'SELECT * FROM GEMEMBRT '
         + ' WHERE BIZSNO  = rtrim(''' + CDSet1.FieldByName('VENDOR_CD').AsString + ''') '
         + '   AND STRDTE <= ''' + CDSet1.FieldByName('FIS_DTE').AsString + '''        '
         + '   AND ENDDTE >= ''' + CDSet1.FieldByName('FIS_DTE').AsString + '''        '
         + '   AND ISNULL(STRDTE,''*'') <> ''*'' AND ISNULL(ENDDTE,''*'') <> ''*''    ';
      Open;
      if RecordCount > 0 then
         CDSet1.FieldByName('CaMBRYN').AsString := 'Y'
      else
         CDSet1.FieldByName('CaMBRYN').AsString := 'N';
   end;
end;

procedure TGC1231S.DBGrid1DblClick(Sender: TObject);
var
   i, li_Hospi: integer;
   ls_Hospi: string;
   ld_FisDate: TDateTime;
begin
   try
      if not TryStrToDateTime(FormatMaskText('####-##-##;0;', Copy(CDSet1.FieldByName('SHEET_NO').AsString, 1, 8)), ld_FisDate) then
      begin
         MessageDlgTimer('회계일자가 정상적인 자료가 아닙니다.');
         Exit;
      end;

      CreateChildForm(TForm(GC1100S), TGC1100S);

      with GC1100S do
      begin
         // 회계일자
         dtp1.Date := StrToDateTime(FormatMaskText('####-##-##;0;', Copy(Self.CDSet1.FieldByName('SHEET_NO').AsString, 1, 8)));
         dtp5.Date := StrToDateTime(FormatMaskText('####-##-##;0;', Copy(Self.CDSet1.FieldByName('SHEET_NO').AsString, 1, 8)));

         // 결의구분
         DBLCBox06.KeyValue := Copy(Self.CDSet1.FieldByName('SHEET_NO').AsString, 10, 1);

         // 일련번호
         MEdit1.Text := Copy(Self.CDSet1.FieldByName('SHEET_NO').AsString, 12, 3);
         MEdit2.Text := MEdit1.Text;

         //작성부서
         Edit1.Text := EmptyStr;

         // 사업장
         {
         ls_Hospi := Self.sgd_data.Rows[Self.sgd_data.Row].Strings[9];
         for i := 0 to Self.combx_hospi.Items.Count - 1 do
         begin
           if SameText(ls_Hospi, Trim(Copy(Self.combx_hospi.Text,1,50))) then
           begin
             ls_Hospi := Trim(Copy(Self.combx_hospi.Text,51,3));
             Break;
           end;
         end;

         if TryStrToint(ls_Hospi, li_Hospi) then DBLCBox07.KeyValue := ls_Hospi;
         }
         DBLCBox07.KeyValue := EmptyStr;

         BitBtnSel.Click;

         Panel1.Enabled := False;
         bbt_Print.Enabled := False;
         BTn_PrintAll.Enabled := False;

      end;

   except
      GC1100S.Close;
   end;

end;

procedure TGC1231S.bbtnDateSelectorClick(Sender: TObject);
begin
   getSearchDateRange(DTP1, DTP2);
end;

end.
