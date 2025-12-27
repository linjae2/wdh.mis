//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC9110S - 부서별 고정자산명세/집계)
// 작  성  일 : 2006.02.09
// 작  성  자 : 김준열
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC9110T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs, myDialogs,
   ComCtrls,
   StdCtrls,
   DBCtrls,
   Buttons,
   ExtCtrls,
   Db,
   ShellAPI,
   ComObj,
   ADODB,
   Variants;

type
   TGC9110S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      BitBtn1: TBitBtn;
      Label4: TLabel;
      Label1: TLabel;
      Bbt_Preview: TBitBtn;
      Bbt_Print: TBitBtn;
      BB_Excel: TBitBtn;
      DBLCBoxCUFA: TDBLookupComboBox;
      cbo_acct: TComboBox;
      CDSET1: TADOQuery;
      CDSET1MGTNO: TStringField;
      CDSET1SEQNO: TIntegerField;
      CDSET1ASSET_FRCT_CD: TStringField;
      CDSET1ASSET_OPER_DEPT: TStringField;
      CDSET1ASSET_USE_DEPT: TStringField;
      CDSET1ENDUYR: TIntegerField;
      CDSET1ACCT_CD: TStringField;
      CDSET1MODEL_NM: TStringField;
      CDSET1SZ: TStringField;
      CDSET1UNT: TStringField;
      CDSET1ACQ_DTE: TStringField;
      CDSET1ACQ_PRC: TFloatField;
      CDSET1POS: TStringField;
      CDSET1ASSET_ACQ_CD: TStringField;
      CDSET1OPER_DEPT_NM: TStringField;
      CDS_Excel: TADOQuery;
      Label5: TLabel;
      DTP_F: TDateTimePicker;
      ed_year: TEdit;
      UpDown2: TUpDown;
      ed_mon: TEdit;
      UpDown1: TUpDown;
      Label6: TLabel;
      CDSET2: TADOQuery;
      CDSET2DEPT_NM: TStringField;
      CDSET2ACCT_CD: TStringField;
      CDSET2USER_DEPT_NM: TStringField;
      CDSET2DPRC: TFloatField;
    CDS_ExcelDEPT_NM: TStringField;
    CDS_ExcelACCT_CD: TStringField;
    CDS_ExcelUSER_DEPT_NM: TStringField;
    CDS_ExcelDPRC: TFloatField;
    Label2: TLabel;
    ed_dept: TEdit;
    DBLCBoxCU: TDBLookupComboBox;
      procedure BitBtn1Click(Sender: TObject);
      procedure DBLCBoxCUFAClick(Sender: TObject);
      procedure ed_deptKeyPress(Sender: TObject; var Key: Char);
      procedure DBLCBoxCUClick(Sender: TObject);
      procedure Bbt_PreviewClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure BB_ExcelClick(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9110S: TGC9110S;

implementation

uses
   GC7DMT,
   GC9110T1,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC9110S.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGC9110S.DBLCBoxCUFAClick(Sender: TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct.Clear;
      while not EOF do
      begin
         cbo_acct.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;


procedure TGC9110S.ed_deptKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin

         DBLCBoxCU.KeyValue := Ed_dept.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC9110S.DBLCBoxCUClick(Sender: TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC9110S.Bbt_PreviewClick(Sender: TObject);
var
   st_Acqf, st_Acqt: string;
begin

   Screen.Cursor := crHourGlass;
   CDSet2.Active := False;

   st_Acqf := ed_year.Text;
   st_Acqt := ed_mon.Text;

   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT                                               ');
      Sql.Add('       D.DEPT_NM         DEPT_NM,                    ');
      Sql.Add('       B.ACCT_CD         ACCT_CD,                    ');
      Sql.Add('       E.DEPT_NM         USER_DEPT_NM,               ');
      if st_Acqt = '1' then
          Sql.Add('   SUM(DPRC01)       DPRC                        ');
      if st_Acqt = '2' then
          Sql.Add('   SUM(DPRC02)       DPRC                        ');
      if st_Acqt = '3' then
          Sql.Add('   SUM(DPRC03)       DPRC                        ');
      if st_Acqt = '4' then
          Sql.Add('   SUM(DPRC04)       DPRC                        ');
      if st_Acqt = '5' then
          Sql.Add('   SUM(DPRC05)       DPRC                        ');
      if st_Acqt = '6' then
          Sql.Add('   SUM(DPRC06)       DPRC                        ');
      if st_Acqt = '7' then
          Sql.Add('   SUM(DPRC07)       DPRC                        ');
      if st_Acqt = '8' then
          Sql.Add('   SUM(DPRC08)       DPRC                        ');
      if st_Acqt = '9' then
          Sql.Add('   SUM(DPRC09)       DPRC                        ');
      if st_Acqt = '10' then
          Sql.Add('   SUM(DPRC10)       DPRC                        ');
      if st_Acqt = '11' then
          Sql.Add('   SUM(DPRC11)       DPRC                        ');
      if st_Acqt = '12' then
          Sql.Add('   SUM(DPRC12)       DPRC                        ');
      Sql.Add('  FROM GCFXASTT A JOIN GCFXASDT B                    ');
      Sql.Add('     ON  A.MGTNO = B.MGTNO                           ');
      Sql.Add('              JOIN GCFADYDT C                        ');
      Sql.Add('    ON  B.MGTNO = C.MGTNO                            ');
      Sql.Add('    AND B.SEQNO = C.SEQNO                            ');
      Sql.Add('                 JOIN CCDEPART D                     ');
      Sql.Add('      ON  A.ASSET_SENTA_DEPT = D.DEPT_CD             ');
      Sql.Add('                 JOIN CCDEPART E                     ');
      Sql.Add('     ON  A.ASSET_USE_DEPT = E.DEPT_CD                ');
      Sql.Add('WHERE  ( FIS_YR = ''' + st_Acqf + ''')               ');

      if Trim(cbo_acct.Text) <> '' then
         Sql.Add('   AND B.ACCT_CD         =  ''' + cbo_acct.Text + '''         ');
      if Trim(DBLCBoxCUFA.Text) <> '' then
         Sql.Add('   AND D.DEPT_NM         =  ''' + DBLCBoxCUFA.Text + '''  ');
      if Length(ed_dept.Text) > 0 then
         Sql.Add('   AND E.DEPT_CD =  ''' + ed_dept.Text + '''            ');

      Sql.Add('GROUP BY    D.DEPT_NM, B.ACCT_CD, E.DEPT_NM          ');
      Sql.Add('ORDER BY D.DEPT_NM                                   ');

      SQLWriter(CDSet2);
      open;
   end;

   if CDSET2.RecordCount < 1 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      Screen.Cursor := crDefault;
      exit;
   end;

   Screen.Cursor := crDefault;
   GC9110S1 := TGC9110S1.Create(Application);
   GC9110S1.CDSet2.Clone(CDSet2);

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC9110S1.QuickRep1.Preview
   else
      GC9110S1.QuickRep1.Print;
   GC9110S1.Close;
end;

procedure TGC9110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC9110S.FormShow(Sender: TObject);
begin

   ed_year.Text := Copy(DateToStr(Date), 1, 4);
   ed_mon.Text := IntToStr(StrToInt(Copy(DateToStr(Date), 6, 2)));
   //  자산관리부서 설정

   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 사업장

   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
end;

procedure TGC9110S.BB_ExcelClick(Sender: TObject);
var
   xlapp, workbook, sheet: variant;
   i, j, p, page, rc, limit: integer;
   name: string;
   st_Acqf, st_Acqt: string;

begin
   Screen.Cursor := crHourGlass;
   CDSet2.Active := False;

   st_Acqf := ed_year.Text;
   st_Acqt := ed_mon.Text;

   with CDSet2 do
   begin
      Sql.Clear;
      Sql.Add('SELECT                                               ');
      Sql.Add('       D.DEPT_NM         DEPT_NM,                    ');
      Sql.Add('       B.ACCT_CD         ACCT_CD,                    ');
      Sql.Add('       E.DEPT_NM         USER_DEPT_NM,               ');
      if st_Acqt = '1' then
          Sql.Add('   SUM(DPRC01)       DPRC                        ');
      if st_Acqt = '2' then
          Sql.Add('   SUM(DPRC02)       DPRC                        ');
      if st_Acqt = '3' then
          Sql.Add('   SUM(DPRC03)       DPRC                        ');
      if st_Acqt = '4' then
          Sql.Add('   SUM(DPRC04)       DPRC                        ');
      if st_Acqt = '5' then
          Sql.Add('   SUM(DPRC05)       DPRC                        ');
      if st_Acqt = '6' then
          Sql.Add('   SUM(DPRC06)       DPRC                        ');
      if st_Acqt = '7' then
          Sql.Add('   SUM(DPRC07)       DPRC                        ');
      if st_Acqt = '8' then
          Sql.Add('   SUM(DPRC08)       DPRC                        ');
      if st_Acqt = '9' then
          Sql.Add('   SUM(DPRC09)       DPRC                        ');
      if st_Acqt = '10' then
          Sql.Add('   SUM(DPRC10)       DPRC                        ');
      if st_Acqt = '11' then
          Sql.Add('   SUM(DPRC11)       DPRC                        ');
      if st_Acqt = '12' then
          Sql.Add('   SUM(DPRC12)       DPRC                        ');
      Sql.Add('  FROM GCFXASTT A JOIN GCFXASDT B                    ');
      Sql.Add('     ON  A.MGTNO = B.MGTNO                           ');
      Sql.Add('              JOIN GCFADYDT C                        ');
      Sql.Add('    ON  B.MGTNO = C.MGTNO                            ');
      Sql.Add('    AND B.SEQNO = C.SEQNO                            ');
      Sql.Add('                 JOIN CCDEPART D                     ');
      Sql.Add('      ON  A.ASSET_SENTA_DEPT = D.DEPT_CD             ');
      Sql.Add('                 JOIN CCDEPART E                     ');
      Sql.Add('     ON  A.ASSET_USE_DEPT = E.DEPT_CD                ');
      Sql.Add('WHERE  ( FIS_YR = ''' + st_Acqf + ''')               ');
      if Trim(cbo_acct.Text) <> '' then
         Sql.Add('   AND B.ACCT_CD         =  ''' + cbo_acct.Text + '''         ');
      if Trim(DBLCBoxCUFA.Text) <> '' then
         Sql.Add('   AND D.DEPT_NM         =  ''' + DBLCBoxCUFA.Text + '''  ');
      if Length(ed_dept.Text) > 0 then
         Sql.Add('   AND E.DEPT_CD =  ''' + ed_dept.Text + '''            ');
      Sql.Add('GROUP BY    D.DEPT_NM, B.ACCT_CD, E.DEPT_NM          ');
      Sql.Add('ORDER BY D.DEPT_NM                                   ');

      SQLWriter(CDSet2);
      open;
   end;

   CDS_Excel.Clone(CDSET2);

   if CDS_Excel.RecordCount < 1 then
   begin
      Screen.Cursor := crDefault;
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   limit := 65535;

   if CDS_Excel.RecordCount / limit - trunc(CDS_Excel.RecordCount / limit) > 0 then
      page := trunc(CDS_Excel.RecordCount / limit) + 1
   else
      page := trunc(CDS_Excel.RecordCount / limit);

   xlapp := CreateOleObject('Excel.Application');
   workbook := xlapp.workbooks.add;
   CDS_Excel.First;
   rc := 0;

   for p := 0 to page - 1 do
   begin
      if (page = 1) and (Trim(DBLCBoxCUFA.Text) <> '') then
          name := DBLCBoxCUFA.KeyValue
      else
        name := DBLCBoxCUFA.KeyValue + IntToStr(p + 1);
        xlapp.workbooks[1].worksheets[p + 1].name := name;
        sheet := xlapp.workbooks[1].worksheets[name];

      sheet.range['A:C'].NumberFormatLocal := '@';

      sheet.cells[1, 1] := '관리부서';
      sheet.cells[1, 2] := '계정코드';
      sheet.cells[1, 3] := '사용부서';
      sheet.cells[1, 4] := '감가상각액';

      i := 0;

      while (rc < CDS_Excel.RecordCount) and (i < limit) do
      begin
         for j := 0 to (CDS_Excel.FieldCount - 1) do
            sheet.cells[i + 2, j + 1] := CDS_Excel.Fields.Fields[j].AsString;
         CDS_Excel.Next;
         inc(rc);
         inc(i);
      end;
   end;

   Screen.Cursor := crDefault;
   xlapp.Visible := True;
end;

end.

