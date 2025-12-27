//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7330S - 고정자산변동현황조회(관리부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7330T;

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
   Grids,
   DBGridEH,
   DBCtrls,
   ExtCtrls,
   Buttons,
   Db,
   Variants,
   DBGrids,
   ShellAPI,
   ADODB;

type
   TGC7330S = class(TForm)
      DS1 : TDataSource;
      Panel1 : TPanel;
      Label1 : TLabel;
      Label3 : TLabel;
      Label6 : TLabel;
      DTP1 : TDateTimePicker;
      DTP2 : TDateTimePicker;
      BitBtnSel : TBitBtn;
      DBLCBoxCUFA : TDBLookupComboBox;
      ed_dept1 : TEdit;
      DBLCBoxCU1 : TDBLookupComboBox;
      ed_dept2 : TEdit;
      DBLCBoxCU2 : TDBLookupComboBox;
      Label2 : TLabel;
      Panel3 : TPanel;
      BitBtnEnd : TBitBtn;
      Bbt_Preview : TBitBtn;
      BtnPrint : TBitBtn;
      rg1 : TRadioGroup;
      Label5 : TLabel;
      cbo_acct_f : TComboBox;
      Label7 : TLabel;
      cbo_acct_t : TComboBox;
      Label4 : TLabel;
      Label8 : TLabel;
      ed_frct_f : TEdit;
      ed_frct_t : TEdit;
      Label10 : TLabel;
      DBGridEH1 : TDBGridEH;
      BtnExcel : TBitBtn;
      CDSet1 : TADOQuery;
      CDSet1asset_oper_dept : TStringField;
      CDSet1lu_oper_nm : TStringField;
      CDSet1mgtno : TStringField;
      CDSet1seqno : TIntegerField;
      CDSet1acct_cd : TStringField;
      CDSet1model_nm : TStringField;
      CDSet1sz : TStringField;
      CDSet1enduyr : TIntegerField;
      CDSet1acq_dte : TStringField;
      CDSet1acq_prc : TFloatField;
      CDSet1mv_dte : TStringField;
      CDSet1old_cost_unt : TStringField;
      CDSet1lu_old_cost_nm : TStringField;
      CDSet1new_cost_unt : TStringField;
      CDSet1lu_new_cost_nm : TStringField;
      CDSet1ASSET_FRCT_CD : TStringField;
      CDSet1lu_frct_nm : TStringField;
      bbtnDateSelector : TBitBtn;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure FormShow(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure ed_dept1KeyPress(Sender : TObject; var Key : Char);
      procedure ed_dept2KeyPress(Sender : TObject; var Key : Char);
      procedure DBLCBoxCU1Click(Sender : TObject);
      procedure DBLCBoxCU2Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure BtnExcelClick(Sender : TObject);
      procedure DBLCBoxCUFAKeyPress(Sender : TObject; var Key : Char);
      procedure ed_dept1Exit(Sender : TObject);
      procedure ed_dept2Exit(Sender : TObject);
      procedure bbtnDateSelectorClick(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7330S : TGC7330S;

implementation

uses GC7DMT,
   GC7330T1,
   mUtils,
   GCCommon;

{$R *.DFM}

procedure TGC7330S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7330S.BitBtnSelClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   with CDSet1 do
   begin
      sql.Clear;
      sql.Add(' SELECT A.MGTNO           MGTNO,                   ');
      sql.Add('        B.SEQNO           SEQNO,                   ');
      sql.Add('        B.MODEL_NM        MODEL_NM,                ');
      sql.Add('        B.SZ              SZ,                      ');
      sql.Add('        C.ACCT_CD         ACCT_CD,                 ');
      sql.Add('        C.ENDUYR          ENDUYR,                  ');
      sql.Add('        C.ASSET_OPER_DEPT ASSET_OPER_DEPT,         ');
      sql.Add('        B.ACQ_DTE         ACQ_DTE,                 ');
      sql.Add('        B.ACQ_PRC         ACQ_PRC,                 ');
      sql.Add('        A.MV_DTE          MV_DTE,                  ');
      sql.Add('        A.OLD_COST_UNT    OLD_COST_UNT,            ');
      sql.Add('        A.NEW_COST_UNT    NEW_COST_UNT,            ');
      sql.Add('        C.ASSET_FRCT_CD   ASSET_FRCT_CD            ');
      sql.Add('   FROM GCFXMVDT A, GCFXASDT B, GCFXASTT C         ');
      sql.Add('  WHERE A.MGTNO = B.MGTNO                          ');
      sql.Add('    AND A.MGTNO = C.MGTNO                          ');
      sql.Add('    AND A.MV_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', DTP1.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', DTP2.Date) + '''   ');
      sql.Add('    AND A.CHK_YN = ''Y''                             ');
      sql.Add('    AND A.OLD_COST_UNT = isnull(rtrim(''' + ed_dept1.Text + '''), A.OLD_COST_UNT) ');
      sql.Add('    AND A.NEW_COST_UNT = isnull(rtrim(''' + ed_dept2.Text + '''), A.NEW_COST_UNT) ');
      sql.Add('    AND C.ACCT_CD       BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''),C.ACCT_CD)       ');
      sql.Add('                            AND isnull(rtrim(''' + cbo_acct_t.Text + '''),C.ACCT_CD)       ');
      sql.Add('    AND C.ACCT_CD IN (SELECT ACCT_CD FROM  GCFXMGDT WHERE COST_UNT = isnull(rtrim(''' + VarToStr(DBLCBoxCUFA.KeyValue) + '''),COST_UNT)) ');
      sql.Add('    AND isnull(C.ASSET_FRCT_CD,''%'') BETWEEN isnull(rtrim(''' + ed_frct_f.Text + '''),isnull(C.ASSET_FRCT_CD,''%'')) ');
      sql.Add('                            AND isnull(rtrim(''' + ed_frct_t.Text + '''),isnull(C.ASSET_FRCT_CD,''%'')) ');
      if rg1.ItemIndex = 0 then
         sql.Add(' ORDER BY C.ASSET_OPER_DEPT, A.MGTNO,  A.MV_DTE, B.SEQNO,  A.NEW_COST_UNT, A.OLD_COST_UNT ')
      else
         sql.Add(' ORDER BY A.MGTNO,  A.MV_DTE, B.SEQNO, A.NEW_COST_UNT,  A.OLD_COST_UNT ');

      SQLWriter(CDSet1);

      open;

   end;
   CDSet1.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7330S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7330S := nil;
end;

procedure TGC7330S.FormShow(Sender : TObject);
begin
   // 부서설정
   GC7DMS.pc_CDSetCU_pro;
   // lookup 필드설정
   GC7DMS.pc_CDSet_pro('119', GC7DMS.CDSet19);
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(nil);                         //2004-08-04
   DTP1.Date := Date;
   DTP2.Date := Date;
end;

procedure TGC7330S.Bbt_PreviewClick(Sender : TObject);
begin
   if (CDSet1.Active = False) or (CDSet1.RecordCount < 1) then
   begin
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   GC7330S1 := TGC7330S1.Create(Application);
   GC7330S1.CDSet1.Clone(CDSet1);
   (*
     if rg1.ItemIndex = 0 then
     GC7330S1.CDSet1.IndexFieldnames := 'ASSET_OPER_DEPT;MGTNO;MV_DTE;SEQNO;NEW_COST_UNT;OLD_COST_UNT;'
     else
     GC7330S1.CDSet1.IndexFieldnames := 'MGTNO;MV_DTE;SEQNO;NEW_COST_UNT;OLD_COST_UNT';
   *)
   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7330S1.QuickRep1.Preview
   else
      GC7330S1.QuickRep1.Print;

   GC7330S1.Close;
end;

procedure TGC7330S.ed_dept1KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept1 then
      begin
         ed_Dept1Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7330S.ed_dept2KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept2 then
      begin
         ed_dept2Exit(Sender);
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7330S.DBLCBoxCU1Click(Sender : TObject);
begin
   ed_dept1.Text := DBLCBoxCU1.KeyValue;
end;

procedure TGC7330S.DBLCBoxCU2Click(Sender : TObject);
begin
   ed_dept2.Text := DBLCBoxCU2.KeyValue;
end;

procedure TGC7330S.DBLCBoxCUFAClick(Sender : TObject);
begin
   //  ed_dept.Text := DBLCBoxCUFA.KeyValue;
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue);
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

procedure TGC7330S.BtnExcelClick(Sender : TObject);
begin
   AddTitle(CDSet1);
   PutData(CDSet1, '자산이동');
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar('자산이동.xls'), '', '', SW_SHOW);
end;

procedure TGC7330S.DBLCBoxCUFAKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      //    DBLCBoxCUFA.KeyValue := ed_dept.Text;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;

end;

procedure TGC7330S.ed_dept1Exit(Sender : TObject);
begin
   DBLCBoxCU1.KeyValue := Ed_dept1.Text;
end;

procedure TGC7330S.ed_dept2Exit(Sender : TObject);
begin
   DBLCBoxCU2.KeyValue := Ed_dept2.Text;
end;

procedure TGC7330S.bbtnDateSelectorClick(Sender : TObject);
begin
   getSearchDateRange(dtp1, dtp2);
end;

end.
