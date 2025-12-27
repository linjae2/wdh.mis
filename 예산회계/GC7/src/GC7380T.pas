//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7380S - 사업장별 감가상각현황)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7380T;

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
   DBGridEH,
   StdCtrls,
   ComCtrls,
   ExtCtrls,
   Db,
   Variants,
   Buttons,
   DBCtrls,
   DBGrids,
   ADODB;

type
   TGC7380S = class(TForm)
      Panel2 : TPanel;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      DS1 : TDataSource;
      DBGrid1 : TDBGrid;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Panel1 : TPanel;
      Label1 : TLabel;
      Label3 : TLabel;
      Label26 : TLabel;
      Label4 : TLabel;
      Label5 : TLabel;
      Label6 : TLabel;
      Label8 : TLabel;
      dtp_f : TDateTimePicker;
      dtp_t : TDateTimePicker;
      BitBtnSel : TBitBtn;
      cbo_acct_f : TComboBox;
      cbo_acct_t : TComboBox;
      DBLCBoxCUFA : TDBLookupComboBox;
      DBLCBox101 : TDBLookupComboBox;
      rg1 : TRadioGroup;
      ed_hospi : TEdit;
      UpDown1 : TUpDown;
      ed_acq_yr : TEdit;
      CDSet1 : TADOQuery;
      CDSet1ASSET_USE_DEPT : TStringField;
      CDSet1ACQ_PRC : TFloatField;
      CDSet1ACCT_CD : TStringField;
      CDSet1PRE_DPRC_SUM : TFloatField;
      CDSet1DPRC01 : TFloatField;
      CDSet1DPRC02 : TFloatField;
      CDSet1DPRC03 : TFloatField;
      CDSet1DPRC04 : TFloatField;
      CDSet1DPRC05 : TFloatField;
      CDSet1DPRC06 : TFloatField;
      CDSet1DPRC07 : TFloatField;
      CDSet1DPRC08 : TFloatField;
      CDSet1DPRC09 : TFloatField;
      CDSet1DPRC10 : TFloatField;
      CDSet1DPRC11 : TFloatField;
      CDSet1DPRC12 : TFloatField;
      CDSet1ca_gichodprc : TFloatField;
      CDSet1ca_currdprc : TFloatField;
      CDSet1ca_sum : TFloatField;
      CDSet1ca_remain : TFloatField;
      CDSet1DEPT_NM : TStringField;
      CDSet1HOSPI : TStringField;
      CDSet1MGTNO : TIntegerField;
      CDSet1CODANME : TStringField;
      CDSet1ACCT_NM : TStringField;
      bbtnDateSelector : TBitBtn;
      procedure Button2Click(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure BitBtnEndClick(Sender : TObject);
      procedure CDSet1CalcFields(DataSet : TDataSet);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure cbo_acct_fClick(Sender : TObject);
      procedure ed_hospiKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBox101Click(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBox101KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
      procedure pc_Cdset_pro(sCdset : TADOQuery; st_gb : integer);
   public
      { Public declarations }
   end;

var
   GC7380S : TGC7380S;

implementation

uses
   GC7DMT,
   GCCommon,
   mUtils,
   GC7380T11,
   GC7380T12;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7380S.pc_Cdset_pro(sCdset : TADOQuery; st_gb : integer);
var
   st_dtf, st_dtt : string;
begin
   st_dtf := copy(formatdatetime('yyyymmdd', dtp_f.Date), 1, 6) + '01';
   st_dtt := copy(formatdatetime('yyyymmdd', dtp_t.Date), 1, 6) + '31';

   with sCdset do
   begin
      Close;
      Sql.Clear;
      if st_gb = 1 then
      begin
         Sql.Add(' SELECT                                                                                                                               ');
         Sql.Add('        B.ASSET_USE_DEPT    ASSET_USE_DEPT,                                                                                           ');
         Sql.Add('        D.DEPT_NM           DEPT_NM,                                                                                                  ');
         Sql.Add('        MAX(B.HOSPI)        HOSPI,                                                                                                    ');
         Sql.Add('        MAX(E.CODNAME)      CODANME,                                                                                                  ');
         Sql.Add('        SUM(CASE A.SEQNO WHEN 1 THEN 1 ELSE 0 END) MGTNO,                                                                             ');
         Sql.Add('        SUM(A.ACQ_PRC)      ACQ_PRC,                                                                                                  ');
         Sql.Add('        B.ACCT_CD      ACCT_CD,                                                                                                       ');
         Sql.Add('        F.ACCT_NM      ACCT_NM,                                                                                                       ');
         Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,                                                                                  ');
         Sql.Add('        ISNULL(SUM(C.DPRC01), 0)       DPRC01,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC02), 0)       DPRC02,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC03), 0)       DPRC03,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC04), 0)       DPRC04,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC05), 0)       DPRC05,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC06), 0)       DPRC06,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC07), 0)       DPRC07,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC08), 0)       DPRC08,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC09), 0)       DPRC09,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC10), 0)       DPRC10,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC11), 0)       DPRC11,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC12), 0)       DPRC12                                                                                         ');
         Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C,                                                                                           ');
         Sql.Add('        CCDEPART D, CCCODEST E, GCCACCTT F                                                                                            ');
         Sql.Add('  WHERE                                                                                                                               ');
         Sql.Add('        A.MGTNO = B.MGTNO                                                                                                             ');
         Sql.Add('    AND A.MGTNO = C.MGTNO                                                                                                             ');
         Sql.Add('    AND A.SEQNO = C.SEQNO                                                                                                             ');
         Sql.Add('    AND B.HOSPI = E.CCD                                                                                                               ');
         Sql.Add('    AND B.ACCT_CD = F.ACCT_CD                                                                                                         ');
         Sql.Add('    AND E.CODEGUBN = ''101''                                                                                                          ');
         Sql.Add('    AND B.ASSET_USE_DEPT = D.DEPT_CD                                                                                                  ');
         Sql.Add('    AND C.FIS_YR  = ''' + Copy(DateToStr(dtp_f.Date), 1, 4) + '''                                                                        ');
         Sql.Add('    AND B.ACCT_CD BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''), B.ACCT_CD )                                                      ');
         Sql.Add('                      AND isnull(rtrim(''' + cbo_acct_t.Text + '''), B.ACCT_CD )                                                      ');
         Sql.Add('    AND B.HOSPI   = isnull(rtrim(''' + ed_hospi.Text + '''), B.HOSPI)                                                                 ');
         Sql.Add('    AND A.ACQ_DTE <= ''' + st_dtt + '''                                                                                               ');
         Sql.Add('    AND A.ACQ_DTE like rtrim(''' + ed_acq_yr.Text + ''')||''%''                                                                       ');
         Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_dtt + ''')                                                                       ');
         Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''),COST_UNT))');
         Sql.Add('    AND B.ACCT_CD NOT IN (''12310'', ''12442'', ''12443'', ''11341'', ''11325'')                                                      ');
         Sql.Add('    GROUP BY B.ACCT_CD, F.ACCT_NM, B.ASSET_USE_DEPT, D.DEPT_NM, B.HOSPI                                                               ');
         // Modify .. 2006-11-24 경리계 박현숙 요청 사업장 구분 없을시 데이터가 틀리다. GROUP BY 절에 B.HOSPI 추가 적용.
         Sql.Add('    ORDER BY B.HOSPI,  B.ACCT_CD,  B.ASSET_USE_DEPT                                                                                   ');

         SQLWriter(sCdset);

         Open;
      end
      else
         if st_gb = 2 then
      begin
         Sql.Add(' SELECT                                                                                                                               ');
         Sql.Add('        '' ''                        ASSET_USE_DEPT,                                                                                  ');
         Sql.Add('        '' ''                        DEPT_NM,                                                                                         ');
         Sql.Add('        B.HOSPI                     HOSPI,                                                                                            ');
         Sql.Add('        MAX(D.CODNAME)              CODANME,                                                                                          ');
         Sql.Add('        SUM(CASE A.SEQNO WHEN 1 THEN 1 ELSE 0 END) MGTNO,                                                                             ');
         Sql.Add('        SUM(A.ACQ_PRC)              ACQ_PRC,                                                                                          ');
         Sql.Add('        B.ACCT_CD                   ACCT_CD,                                                                                          ');
         Sql.Add('        MAX(E.ACCT_NM)                   ACCT_NM,                                                                                     ');
         Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,                                                                                  ');
         Sql.Add('        ISNULL(SUM(C.DPRC01), 0)       DPRC01,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC02), 0)       DPRC02,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC03), 0)       DPRC03,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC04), 0)       DPRC04,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC05), 0)       DPRC05,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC06), 0)       DPRC06,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC07), 0)       DPRC07,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC08), 0)       DPRC08,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC09), 0)       DPRC09,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC10), 0)       DPRC10,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC11), 0)       DPRC11,                                                                                        ');
         Sql.Add('        ISNULL(SUM(C.DPRC12), 0)       DPRC12                                                                                         ');
         Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C,                                                                                           ');
         Sql.Add('        CCCODEST D, GCCACCTT E                                                                                                        ');
         Sql.Add('  WHERE                                                                                                                               ');
         Sql.Add('        A.MGTNO = B.MGTNO                                                                                                             ');
         Sql.Add('    AND A.MGTNO = C.MGTNO                                                                                                             ');
         Sql.Add('    AND A.SEQNO = C.SEQNO                                                                                                             ');
         Sql.Add('    AND B.HOSPI = D.CCD                                                                                                               ');
         Sql.Add('    AND B.ACCT_CD = E.ACCT_CD                                                                                                         ');
         Sql.Add('    AND D.CODEGUBN = ''101''                                                                                                          ');
         Sql.Add('    AND C.FIS_YR = ''' + Copy(DateToStr(dtp_f.Date), 1, 4) + '''                                                                        ');
         Sql.Add('    AND B.ACCT_CD BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''), B.ACCT_CD )                                                      ');
         Sql.Add('                      AND isnull(rtrim(''' + cbo_acct_t.Text + '''), B.ACCT_CD )                                                      ');
         Sql.Add('    AND B.HOSPI   = isnull(rtrim(''' + ed_hospi.Text + '''), B.HOSPI)                                                                 ');
         Sql.Add('    AND A.ACQ_DTE <= ''' + st_dtt + '''                                                                                               ');
         Sql.Add('    AND A.ACQ_DTE like rtrim(''' + ed_acq_yr.Text + ''')||''%''                                                                       ');
         Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + st_dtt + ''')                                                                       ');
         Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''),COST_UNT))');
         Sql.Add('    AND B.ACCT_CD NOT IN (''12310'', ''12442'', ''12443'', ''11341'', ''11325'')                                                      ');
         Sql.Add('    GROUP BY B.HOSPI, B.ACCT_CD                                                                                                       ');
         Sql.Add('    ORDER BY B.HOSPI,  B.ACCT_CD,  B.ASSET_USE_DEPT                                                                                   ');

         SQLWriter(sCdset);

         Open;
      end;
   end;
end;
//------------------------------------------------------------------------------

procedure TGC7380S.Button2Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7380S.BitBtnSelClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   // 책임회계단위별현황
   if rg1.ItemIndex = 0 then
   begin
      DBGrid1.Columns[0].Width := 45;
      DBGrid1.Columns[2].Width := 70;
      DBGrid1.Columns[3].Width := 125;
      DBGrid1.Columns[5].Width := 105;
      DBGrid1.Columns[6].Width := 105;
      DBGrid1.Columns[7].Width := 105;
      DBGrid1.Columns[8].Width := 105;
      DBGrid1.Columns[9].Width := 105;
      CDSet1.Active := False;
      //-------------------------------------------------------------------------
      pc_Cdset_pro(CDSet1, 1);
   end
      // 계정별집계현황
   else
   begin
      DBGrid1.Columns[0].Width := 100;
      DBGrid1.Columns[2].Width := 0;
      DBGrid1.Columns[3].Width := 0;
      DBGrid1.Columns[5].Width := 130;
      DBGrid1.Columns[6].Width := 130;
      DBGrid1.Columns[7].Width := 130;
      DBGrid1.Columns[8].Width := 130;
      DBGrid1.Columns[9].Width := 130;
      pc_Cdset_pro(CDSet1, 2);
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7380S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7380S.CDSet1CalcFields(DataSet : TDataSet);
var
   i : integer;
   acqprc, asum, bsum : double;
   arrValue : array[1..12] of Double;
   sPeriod : string;
   mon_f, mon_t : integer;
begin
   with DataSet do
   begin
      acqprc := FieldByName('ACQ_PRC').AsFloat;
      asum := 0;
      bsum := 0;

      //월별 값 할당
      for i := 1 to 12 do
      begin
         sPeriod := 'DPRC' + FormatFloat('00', i);
         arrValue[i] := FieldByName(sPeriod).AsFloat;
      end;

      //처리기간
      mon_f := StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_f.Date), 5, 2));
      mon_t := StrToInt(Copy(FormatDateTime('YYYYMMDD', dtp_t.Date), 5, 2));

      //기초상각비
      //현재 월까지 값 누적
      for i := 1 to mon_f - 1 do
      begin
         asum := asum + arrValue[i];
      end;

      // 처리기간월 값 누적
      for i := mon_f to mon_t do
      begin
         bsum := bsum + arrValue[i];
      end;

      FieldByName('ca_gichodprc').Value := asum + FieldByName('PRE_DPRC_SUM').Value;
      FieldByName('ca_currdprc').Value := bsum;

      FieldByName('ca_sum').Value := FieldByName('ca_gichodprc').Value + FieldByName('ca_currdprc').Value;
      FieldByName('ca_remain').Value := FieldByName('ACQ_PRC').Value - FieldByName('ca_sum').Value;
   end;
end;

procedure TGC7380S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      cbo_acct_t.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         cbo_acct_t.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7380S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7380S := nil;
end;

procedure TGC7380S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   ed_acq_yr.Text := '';
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
end;

procedure TGC7380S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      Exit;

   if rg1.ItemIndex = 0 then
   begin
      GC7380S11 := TGC7380S11.Create(Application);
      pc_Cdset_pro(GC7380S11.CDSet1, 1);
      GC7380S11.QRLabel1.Caption := '책임회계단위별 감가상각현황';

      if TBitBtn(Sender).Name = 'Bbt_Preview' then
         GC7380S11.QuickRep1.Preview
      else
         GC7380S11.QuickRep1.Print;

      GC7380S11.Close;
   end
   else
   begin
      GC7380S12 := TGC7380S12.Create(Application);
      pc_Cdset_pro(GC7380S12.CDSet1, 2);
      GC7380S12.QRLabel1.Caption := '사업장별 감가상각현황';
      if TBitBtn(Sender).Name = 'Bbt_Preview' then
         GC7380S12.QuickRep1.Preview
      else
         GC7380S12.QuickRep1.Print;

      GC7380S12.Close;
   end;
end;

procedure TGC7380S.cbo_acct_fClick(Sender : TObject);
begin
   if Cbo_Acct_t.Text = '' then
      Cbo_Acct_t.Text := Cbo_Acct_f.Text;
end;

procedure TGC7380S.ed_hospiKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_hospi then
      begin
         DBLCBox101.KeyValue := ed_hospi.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7380S.DBLCBox101Click(Sender : TObject);
begin
   ed_hospi.Text := DBLCBox101.KeyValue;
end;

procedure TGC7380S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
   end;
end;

procedure TGC7380S.DBLCBox101KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (key = vk_Back) or (key = vk_Delete) then
   begin
      DBLCBox101.KeyValue := '';
   end;
end;

procedure TGC7380S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp_f, dtp_t);
end;

end.
