//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7470S - 사업장별 월별 합계)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7470T;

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
   DBGrids,
   DBCtrls,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Db,
   DBGridEH,
   ShellAPI,
   Variants,
   ADODB;

type
   TGC7470S = class(TForm)
      Panel1 : TPanel;
      Label1 : TLabel;
      Label5 : TLabel;
      Label2 : TLabel;
      BitBtnSel : TBitBtn;
      cbo_acct_f : TComboBox;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      DBLCBoxCUFA : TDBLookupComboBox;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      DBGridEH1 : TDBGridEH;
      DS1 : TDataSource;
      BtnExcel : TBitBtn;
      CDSET1 : TADOQuery;
      CDSET1ACCT_CD : TStringField;
      CDSET1ACCT_NM : TStringField;
      CDSET1HOSPI : TStringField;
      CDSET1CODANME : TStringField;
      CDSET1DPRC01 : TFloatField;
      CDSET1DPRC02 : TFloatField;
      CDSET1DPRC03 : TFloatField;
      CDSET1DPRC04 : TFloatField;
      CDSET1DPRC05 : TFloatField;
      CDSET1DPRC06 : TFloatField;
      CDSET1DPRC07 : TFloatField;
      CDSET1DPRC08 : TFloatField;
      CDSET1DPRC09 : TFloatField;
      CDSET1DPRC10 : TFloatField;
      CDSET1DPRC11 : TFloatField;
      CDSET1DPRC12 : TFloatField;
      Memo1 : TMemo;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtnEndClick(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure BtnExcelClick(Sender : TObject);
      procedure DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7470S : TGC7470S;

implementation

uses GC7DMT,
   mUtils,
   GC7470T1,
   GCCommon;

{$R *.DFM}

procedure TGC7470S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7470S := nil;
end;

procedure TGC7470S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7470S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue); //DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7470S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
end;

procedure TGC7470S.BitBtnSelClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT                                ');
      Sql.Add('        B.ACCT_CD            ACCT_CD,  ');
      Sql.Add('        D.ACCT_NM            ACCT_NM,  ');
      Sql.Add('        B.HOSPI              HOSPI,    ');
      Sql.Add('        E.CODNAME            CODANME,  ');
      Sql.Add('        SUM(C.DPRC01)        DPRC01,   ');
      Sql.Add('        SUM(C.DPRC02)        DPRC02,   ');
      Sql.Add('        SUM(C.DPRC03)        DPRC03,   ');
      Sql.Add('        SUM(C.DPRC04)        DPRC04,   ');
      Sql.Add('        SUM(C.DPRC05)        DPRC05,   ');
      Sql.Add('        SUM(C.DPRC06)        DPRC06,   ');
      Sql.Add('        SUM(C.DPRC07)        DPRC07,   ');
      Sql.Add('        SUM(C.DPRC08)        DPRC08,   ');
      Sql.Add('        SUM(C.DPRC09)        DPRC09,   ');
      Sql.Add('        SUM(C.DPRC10)        DPRC10,   ');
      Sql.Add('        SUM(C.DPRC11)        DPRC11,   ');
      Sql.Add('        SUM(C.DPRC12)        DPRC12    ');
      Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D, CCCODEST E ');
      Sql.Add('  WHERE                           ');
      Sql.Add('        A.MGTNO    = B.MGTNO      ');
      Sql.Add('    AND A.MGTNO    = C.MGTNO      ');
      Sql.Add('    AND A.SEQNO    = C.SEQNO      ');
      Sql.Add('    AND B.ACCT_CD  *= D.ACCT_CD   ');
      Sql.Add('    AND B.HOSPI    *= E.CCD       ');
      Sql.Add('    AND E.CODEGUBN = ''101''        ');
      Sql.Add('    AND C.FIS_YR   = ''' + ed_year.Text + '''   ');
      Sql.Add('    AND A.ACQ_DTE <= ''' + ed_year.Text + '''+''1231'' ');
      Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE >= ''' + ed_year.Text + '''+''0101'')'); //당해이전 취득한 자산중 당해년이후에 폐기된것들.
      Sql.Add('    AND A.ACCT_CD = isnull(rtrim(''' + Cbo_Acct_f.Text + '''),A.ACCT_CD)      ');
      Sql.Add('    AND A.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''),COST_UNT)) ');
      Sql.Add('    AND B.ACCT_CD NOT IN (''12310'', ''12442'', ''12443'', ''11341'', ''11325'')      ');
      Sql.Add(' GROUP BY B.ACCT_CD, D.ACCT_NM, B.HOSPI, E.CODNAME                    ');
      Sql.Add(' ORDER BY B.ACCT_CD, B.HOSPI                                          ');
      memo1.Text := sql.Text;
      open;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7470S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;

   GC7470S1 := TGC7470S1.Create(Application);
   GC7470S1.CDSet1.Clone(CDSet1);

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7470S1.QuickRep1.Preview
   else
      GC7470S1.QuickRep1.Print;

   GC7470S1.Close;
end;

procedure TGC7470S.BtnExcelClick(Sender : TObject);
begin
   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      Exit;
   AddTitle(CDSet1);
   PutData(CDSet1, '사업장별 월별 감가상각합계');
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar('사업장별 월별 감가상각합계' + '.xls'), '', '', SW_SHOW);
end;

procedure TGC7470S.DBLCBoxCUFAKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
   end;
end;

end.
