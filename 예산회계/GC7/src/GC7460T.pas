//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7460S - 년도별 내용년수 집계명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7460T;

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
   Grids,
   DBGrids,
   ComCtrls,
   Buttons,
   DBCtrls,
   Db,
   ADODB;

type
   TGC7460S = class(TForm)
      Panel1 : TPanel;
      Label4 : TLabel;
      Label5 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      bbt_select : TBitBtn;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      Panel2 : TPanel;
      BitBtn1 : TBitBtn;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      DBGrid1 : TDBGrid;
      cbo_acct_f : TComboBox;
      Label1 : TLabel;
      rg1 : TRadioGroup;
      DS : TDataSource;
      cbo_acct_t : TComboBox;
      Label2 : TLabel;
      Label3 : TLabel;
      ed_dept : TEdit;
      CDSET : TADOQuery;
      CDSETCa_Sumdprc : TFloatField;
      CDSETCa_remain : TFloatField;
      CDSETENDUYR : TIntegerField;
      CDSETACCT_CD : TStringField;
      CDSETACQ_PRC : TFloatField;
      CDSETPRE_DPRC_SUM : TFloatField;
      CDSETDSUM : TFloatField;
      CDSETACCT_NM : TStringField;
      CDSETcMGTNO : TIntegerField;
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure CDSETCalcFields(DataSet : TDataSet);
      procedure bbt_selectClick(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure cbo_acct_fChange(Sender : TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7460S : TGC7460S;

implementation

uses GC7DMT,
   GC7460T1,
   mUtils;

{$R *.DFM}

procedure TGC7460S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7460S.DBLCBoxCUFAClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCUFA.KeyValue;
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

procedure TGC7460S.CDSETCalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      {기말상각비 }
      FieldByName('Ca_Sumdprc').Value := FieldByName('PRE_DPRC_SUM').AsFloat
         + FieldByName('DSUM').AsFloat;

      {미상각잔액}
      FieldByName('Ca_remain').Value := FieldByName('ACQ_PRC').Value
         - FieldByName('Ca_Sumdprc').Value;
   end;
end;

procedure TGC7460S.bbt_selectClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;

   case rg1.ItemIndex of
      0 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                                                                      ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)       ENDUYR,                                                    ');
               Sql.Add('        COUNT(DISTINCT A.MGTNO) CMGTNO,                                                      ');
               Sql.Add('        B.ACCT_CD ACCT_CD,                                                                   ');
               Sql.Add('        MAX(D.ACCT_NM) ACCT_NM,                                                              ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0) ACQ_PRC,                                                   ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,                                         ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +         ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D                                       ');
               Sql.Add('  WHERE                                                                                      ');
               Sql.Add('        A.MGTNO = B.MGTNO                                                                    ');
               Sql.Add('    AND A.MGTNO = C.MGTNO                                                                    ');
               Sql.Add('    AND A.SEQNO = C.SEQNO                                                                    ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                                                               ');
               Sql.Add('    AND C.FIS_YR = ''' + ed_year.Text + '''                                                  ');
               Sql.Add('    AND A.DEAL_DTE BETWEEN ''' + ed_year.Text + '''||''0101''                                ');
               Sql.Add('                       AND ''' + ed_year.Text + '''||''1231''                                ');
               Sql.Add('    AND B.ACCT_CD  BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''),B.ACCT_CD )             ');
               Sql.Add('                       AND isnull(rtrim(''' + cbo_acct_t.Text + '''),B.ACCT_CD )             ');
               Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = isnull(rtrim(''' + ed_dept.Text + '''), COST_UNT) )');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR                                                                ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR DESC                                                           ');
               open;
            end;
         end;
      1 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                     ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)       ENDUYR,   ');
               Sql.Add('        COUNT(DISTINCT A.MGTNO) CMGTNO,     ');
               Sql.Add('        B.ACCT_CD ACCT_CD,                  ');
               Sql.Add('        MAX(D.ACCT_NM) ACCT_NM,             ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0) ACQ_PRC,  ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM, ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +         ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D                                       ');
               Sql.Add('  WHERE                                                                                      ');
               Sql.Add('        A.MGTNO = B.MGTNO                                                                    ');
               Sql.Add('    AND A.MGTNO = C.MGTNO                                                                    ');
               Sql.Add('    AND A.SEQNO = C.SEQNO                                                                    ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                                                               ');
               Sql.Add('    AND A.DEAL_DTE IS NULL                                                                   ');
               Sql.Add('    AND C.FIS_YR = ''' + ed_year.Text + ''' ');
               Sql.Add('    AND A.ACQ_DTE BETWEEN ''' + ed_year.Text + '''||''0101'' AND ''' + ed_year.Text + '''||''1231''  ');
               Sql.Add('    AND B.ACCT_CD  BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''),B.ACCT_CD )             ');
               Sql.Add('                       AND isnull(rtrim(''' + cbo_acct_t.Text + '''),B.ACCT_CD )             ');
               Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = isnull(rtrim(''' + ed_dept.Text + '''), COST_UNT) )');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR                                                                ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR DESC                                                           ');
               open;
            end;
         end;
      2 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                                   ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)     ENDUYR,                   ');
               Sql.Add('        COUNT(DISTINCT A.MGTNO) CMGTNO,                   ');
               Sql.Add('        B.ACCT_CD ACCT_CD,                                ');
               Sql.Add('        MAX(D.ACCT_NM) ACCT_NM,                           ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0) ACQ_PRC,                ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,      ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +         ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D                                       ');
               Sql.Add('  WHERE                                                                                      ');
               Sql.Add('        A.MGTNO = B.MGTNO                                                                    ');
               Sql.Add('    AND A.MGTNO = C.MGTNO                                                                    ');
               Sql.Add('    AND A.SEQNO = C.SEQNO                                                                    ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                                                               ');
               Sql.Add('    AND NOT C.END_YR IS NULL                                                                 ');
               Sql.Add('    AND A.DEAL_DTE IS NULL                                                                   ');
               Sql.Add('    AND B.ACCT_CD  BETWEEN isnull(rtrim(''' + cbo_acct_f.Text + '''),B.ACCT_CD )             ');
               Sql.Add('                       AND isnull(rtrim(''' + cbo_acct_t.Text + '''),B.ACCT_CD )             ');
               Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = isnull(rtrim(''' + ed_dept.Text + '''), COST_UNT) )');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR                                                                ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR DESC                                                           ');

               open;
            end;
         end;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7460S.BitBtn1Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7460S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet.Active) or (CDSet.RecordCount < 1) then
      exit;

   GC7460S1 := TGC7460S1.Create(Application);
   GC7460S1.CDSet.Clone(CDSet);
   case rg1.ItemIndex of
      0 :
         begin
            GC7460S1.QRLabel1.Caption := '당해년도 불용처분내용년수별 집계명세';
         end;
      1 :
         begin
            GC7460S1.QRLabel1.Caption := '당해년도 취득분내용년수별 집계명세';
         end;
      2 :
         begin
            GC7460S1.QRLabel1.Caption := '94년도 만료분 내용년수별 집계명세';
         end;
   end;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7460S1.QuickRep1.Preview
   else
      GC7460S1.QuickRep1.Print;

   GC7460S1.Close;
end;

procedure TGC7460S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
end;

procedure TGC7460S.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Ed_dept then
      begin
         DBLCBoxCUFA.KeyValue := Ed_dept.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
      DBLCBoxCUFAClick(Sender);
   end;
end;

procedure TGC7460S.cbo_acct_fChange(Sender : TObject);
begin
   if cbo_acct_t.Text = '' then
      cbo_acct_t.Text := cbo_acct_f.Text;
end;

end.
