//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7420S - 부서별 고정자산명세/집계)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7420T;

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
   TGC7420S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      BitBtn1 : TBitBtn;
      Label2 : TLabel;
      Label4 : TLabel;
      Label1 : TLabel;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      Label3 : TLabel;
      BB_Excel : TBitBtn;
      Label19 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      DBLCBox101 : TDBLookupComboBox;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      cbo_acct : TComboBox;
      rg1 : TRadioGroup;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1ASSET_FRCT_CD : TStringField;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1ENDUYR : TIntegerField;
      CDSET1ACCT_CD : TStringField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1UNT : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1POS : TStringField;
      CDSET1ASSET_ACQ_CD : TStringField;
      CDSET1OPER_DEPT_NM : TStringField;
      CDS_Excel : TADOQuery;
      CDS_ExcelASSET_OPER_DEPT : TStringField;
      CDS_ExcelACCT_CD : TStringField;
      CDS_ExcelMGTNO : TStringField;
      CDS_ExcelSEQNO : TIntegerField;
      CDS_ExcelMODEL_NM : TStringField;
      CDS_ExcelSZ : TStringField;
      CDS_ExcelUNT : TStringField;
      CDS_ExcelACQ_DTE : TStringField;
      CDS_ExcelACQ_PRC : TFloatField;
      Label5 : TLabel;
      DTP_F : TDateTimePicker;
      procedure BitBtn1Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure BB_ExcelClick(Sender : TObject);
      procedure DBLCBox101KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7420S : TGC7420S;

implementation

uses
   GC7DMT,
   GC7420T1,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC7420S.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7420S.DBLCBoxCUFAClick(Sender : TObject);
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

procedure TGC7420S.ed_deptKeyPress(Sender : TObject; var Key : Char);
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

procedure TGC7420S.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7420S.Bbt_PreviewClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT                                      ');
      Sql.Add('       A.MGTNO           MGTNO,             ');
      Sql.Add('       A.SEQNO           SEQNO,             ');
      Sql.Add('       B.ASSET_FRCT_CD   ASSET_FRCT_CD,     ');
      Sql.Add('       B.ASSET_OPER_DEPT ASSET_OPER_DEPT,   ');
      Sql.Add('       B.ASSET_OPER_DEPT ASSET_USE_DEPT,    ');
      Sql.Add('       B.ENDUYR          ENDUYR,            ');
      Sql.Add('       B.ACCT_CD         ACCT_CD,           ');
      Sql.Add('       A.MODEL_NM        MODEL_NM,          ');
      Sql.Add('       A.SZ              SZ,                ');
      Sql.Add('       A.UNT             UNT,               ');
      Sql.Add('       A.ACQ_DTE         ACQ_DTE,           ');
      Sql.Add('       A.ACQ_PRC         ACQ_PRC,           ');
      Sql.Add('       B.POS             POS,               ');
      Sql.Add('       A.ASSET_ACQ_CD    ASSET_ACQ_CD,      ');
      Sql.Add('       C.DEPT_NM         OPER_DEPT_NM       ');
      Sql.Add('  FROM CCDEPART C, GCFXASDT A, GCFXASTT B   ');
      Sql.Add(' WHERE A.MGTNO           =  B.MGTNO         ');
      Sql.Add('   AND A.ACQ_DTE        <=  ' + QuotedStr(FormatDateTime('YYYYMMDD', DTP_F.Date)));

      if Length(cbo_acct.Text) > 0 then
         Sql.Add('   AND B.ACCT_CD         =  ''' + cbo_acct.Text + '''         ');
      if Length(ed_dept.Text) > 0 then
         Sql.Add('   AND B.ASSET_OPER_DEPT =  ''' + ed_dept.Text + '''       ');
      if Length(VarToStr(DBLCBox101.KeyValue)) > 0 then
         Sql.Add('   AND B.HOSPI          = ''' + VarToStr(DBLCBox101.KeyValue) + '''    ');
      //     Sql.Add('   AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > CONVERT(VARCHAR(08), GETDATE(), 112)) ');
      Sql.Add('   AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + FormatDateTime('YYYYMMDD', DTP_F.Date) + ''') ');
      Sql.Add('   AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
      Sql.Add('   AND B.ASSET_OPER_DEPT  = C.DEPT_CD                                            ');
      Sql.Add('   ORDER BY B.ASSET_OPER_DEPT, B.ACCT_CD, A.MGTNO, A.SEQNO     ');

      SQLWriter(CDSet1);

      open;
   end;

   if CDSET1.RecordCount < 1 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      Screen.Cursor := crDefault;
      exit;
   end;

   Screen.Cursor := crDefault;

   GC7420S1 := TGC7420S1.Create(Application);
   GC7420S1.CDSet1.Clone(CDSet1);

   if rg1.ItemIndex = 1 then
      GC7420S1.QRBand3.Enabled := False;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7420S1.QuickRep1.Preview
   else
      GC7420S1.QuickRep1.Print;
   GC7420S1.Close;
end;

procedure TGC7420S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7420S.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07);    // 사업장

   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
   DTP_F.Date := date;
end;

procedure TGC7420S.BB_ExcelClick(Sender : TObject);
var
   xlapp, workbook, sheet : variant;
   i, j, p, page, rc, limit : integer;
   name : string;
begin
   Screen.Cursor := crHourGlass;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT                                      ');
      Sql.Add('       A.MGTNO           MGTNO,             ');
      Sql.Add('       A.SEQNO           SEQNO,             ');
      Sql.Add('       B.ASSET_FRCT_CD   ASSET_FRCT_CD,     ');
      Sql.Add('       B.ASSET_OPER_DEPT ASSET_OPER_DEPT,   ');
      Sql.Add('       B.ASSET_OPER_DEPT ASSET_USE_DEPT,    ');
      Sql.Add('       B.ENDUYR          ENDUYR,            ');
      Sql.Add('       B.ACCT_CD         ACCT_CD,           ');
      Sql.Add('       A.MODEL_NM        MODEL_NM,          ');
      Sql.Add('       A.SZ              SZ,                ');
      Sql.Add('       A.UNT             UNT,               ');
      Sql.Add('       A.ACQ_DTE         ACQ_DTE,           ');
      Sql.Add('       A.ACQ_PRC         ACQ_PRC,           ');
      Sql.Add('       B.POS             POS,               ');
      Sql.Add('       A.ASSET_ACQ_CD    ASSET_ACQ_CD,      ');
      Sql.Add('       C.DEPT_NM         OPER_DEPT_NM       ');
      Sql.Add('  FROM CCDEPART C, GCFXASDT A, GCFXASTT B   ');
      Sql.Add(' WHERE A.MGTNO           =  B.MGTNO         ');
      if Length(cbo_acct.Text) > 0 then
         Sql.Add('   AND B.ACCT_CD         =  ''' + cbo_acct.Text + '''         ');
      if Length(ed_dept.Text) > 0 then
         Sql.Add('   AND B.ASSET_OPER_DEPT =  ''' + ed_dept.Text + '''       ');
      if Length(VarToStr(DBLCBox101.KeyValue)) > 0 then
         Sql.Add('   AND B.HOSPI          = ''' + VarToStr(DBLCBox101.KeyValue) + '''    ');
      Sql.Add('   AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > CONVERT(VARCHAR(08), GETDATE(), 112)) ');
      Sql.Add('   AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''') ');
      Sql.Add('   AND B.ASSET_OPER_DEPT  = C.DEPT_CD                                            ');
      Sql.Add('   ORDER BY B.ASSET_OPER_DEPT, B.ACCT_CD, A.MGTNO, A.SEQNO     ');

      SQLWriter(CDSet1);

      open;
   end;
   CDS_Excel.Clone(CDSET1);
   // CDS_Excel.Active := False;
  //  EP1.SelectRPC.Params.ParamByName('I_ACCT_CD').Value         := cbo_acct.Text;
  //  EP1.SelectRPC.Params.ParamByName('I_ASSET_OPER_DEPT').Value := ed_dept.Text;
  //  EP1.SelectRPC.Params.ParamByName('I_COST_UNT').Value  := DBLCBoxCUFA.KeyValue;
  //  CDS_Excel.Active := True;

   if CDS_Excel.RecordCount < 1 then
   begin
      Screen.Cursor := crDefault;
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   //  CDS_Excel.IndexFieldNames := 'ASSET_OPER_DEPT;ASSET_USE_DEPT;ACCT_CD;MGTNO;SEQNO';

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
      if page = 1 then
         name := DBLCBoxCUFA.KeyValue
      else
         name := DBLCBoxCUFA.KeyValue + IntToStr(p + 1);
      xlapp.workbooks[1].worksheets[p + 1].name := name;
      sheet := xlapp.workbooks[1].worksheets[name];

      sheet.range['A:H'].NumberFormatLocal := '@';

      sheet.cells[1, 1] := '사용부서';
      sheet.cells[1, 2] := '계정';
      sheet.cells[1, 3] := '관리번호';
      sheet.cells[1, 4] := '일련번호';
      sheet.cells[1, 5] := '물품명';
      sheet.cells[1, 6] := '규격';
      sheet.cells[1, 7] := '단위';
      sheet.cells[1, 8] := '취득일자';
      sheet.cells[1, 9] := '취득금액';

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

procedure TGC7420S.DBLCBox101KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (key = vk_Back) or (key = vk_Delete) then
   begin
      DBLCbox101.KeyValue := '';
   end;
end;

end.
