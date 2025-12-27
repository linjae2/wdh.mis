//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7321S - 연말고정자산 내용년수별 집계명세)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7321T;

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
   ComCtrls,
   StdCtrls,
   ExtCtrls,
   DBCtrls,
   Buttons,
   Db,
   DBGrids,
   ADODB;

type
   TGC7321S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      BitBtnSel : TBitBtn;
      BitBtnEnd : TBitBtn;
      DS1 : TDataSource;
      Bbt_Preview : TBitBtn;
      Bbt_Print : TBitBtn;
      rg1 : TRadioGroup;
      Panel4 : TPanel;
      Panel5 : TPanel;
      dtp_f : TDateTimePicker;
      dtp_t : TDateTimePicker;
      Label1 : TLabel;
      rg2 : TRadioGroup;
      Label4 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      Label2 : TLabel;
      cbo_acct_f : TComboBox;
      Label3 : TLabel;
      cbo_acct_t : TComboBox;
      Label5 : TLabel;
      ed_year : TEdit;
      UpDown2 : TUpDown;
      DBGrid1 : TDBGrid;
      Panel6 : TPanel;
      Label6 : TLabel;
      ed_endyear : TEdit;
      UpDown1 : TUpDown;
      ed_dept : TEdit;
      Label7 : TLabel;
      CDSet : TADOQuery;
      CDSetENDUYR : TIntegerField;
      CDSetACCT_CD : TStringField;
      CDSetACQ_PRC : TFloatField;
      CDSetPRE_DPRC_SUM : TFloatField;
      CDSetDSUM : TFloatField;
      CDSetCa_Sumdprc : TFloatField;
      CDSetCa_remain : TFloatField;
      CDSetcMGTNO : TIntegerField;
      CDSetACCT_NM : TStringField;
      Memo1 : TMemo;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure CDSetCalcFields(DataSet : TDataSet);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure rg1Click(Sender : TObject);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure rg2Click(Sender : TObject);
      procedure Bbt_PreviewClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure cbo_acct_fChange(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
   private
      procedure pc_select19941231;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7321S : TGC7321S;

implementation

uses GC7321T1,
   GC7DMT,
   mUtils;

{$R *.DFM}

procedure TGC7321S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;
//------------------------------------------------------------------------------

procedure TGC7321S.pc_select19941231;
begin
   case rg2.ItemIndex of
      0 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                                                                          ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)        ENDUYR,                                                       ');
               Sql.Add('        COUNT(DISTINCT A.MGTNO) CMGTNO,                                                          ');
               Sql.Add('        B.ACCT_CD               ACCT_CD,                                                         ');
               Sql.Add('        MAX(D.ACCT_NM)          ACCT_NM,                                                         ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0)  ACQ_PRC,                                                      ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,                                             ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +             ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM     ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D                                           ');
               Sql.Add('  WHERE                                                                                          ');
               Sql.Add('        A.MGTNO = B.MGTNO                                                                        ');
               Sql.Add('    AND A.MGTNO = C.MGTNO                                                                        ');
               Sql.Add('    AND A.SEQNO = C.SEQNO                                                                        ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                                                                   ');
               Sql.Add('    AND C.FIS_YR = ''' + ed_year.Text + '''                                                      ');
               Sql.Add('    AND (C.END_YR = ''0000'' OR C.END_YR = ''' + ed_year.Text + ''')                             ');
               Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + ed_year.Text + '''||''1231'')                  ');
               Sql.Add('    AND A.ACQ_DTE < ''19950101''                                                                 ');
               //          Sql.Add('    AND B.ACCT_CD NOT IN (''13311'', ''1352'', ''2312'', ''2210'', ''2313'')                     ');
               Sql.Add('    AND B.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'', ''12310'', ''12443'')                     ');
               if (Length(cbo_acct_f.Text) > 0) and (Length(cbo_acct_t.Text) > 0) then
                  Sql.Add('    AND B.ACCT_CD BETWEEN ''' + cbo_acct_f.Text + ''' AND ''' + cbo_acct_t.Text + '''  ');
               if Length(ed_dept.Text) > 0 then
                  Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + ed_dept.Text + ''') ');
               Sql.Add('    	  	                                                                          ');
               Sql.Add('    	  	                            ');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR                                                                 ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR DESC                                                            ');
               open;
            end;
         end;
      1 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add('  SELECT                                                                                        ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)        ENDUYR,                                                      ');
               Sql.Add('        COUNT(DISTINCT A.MGTNO) CMGTNO,                                                         ');
               Sql.Add('        B.ACCT_CD               ACCT_CD,                                                        ');
               Sql.Add('        MAX(D.ACCT_NM)          ACCT_NM,                                                        ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0)  ACQ_PRC,                                                     ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,                                            ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +            ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM    ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D                                          ');
               Sql.Add('  WHERE                                                                                         ');
               Sql.Add('        A.MGTNO = B.MGTNO                                                                       ');
               Sql.Add('    AND A.MGTNO = C.MGTNO                                                                       ');
               Sql.Add('    AND A.SEQNO = C.SEQNO                                                                       ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                                                                  ');
               Sql.Add('    AND C.FIS_YR = ''' + ed_year.Text + '''  ');
               Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + ed_year.Text + '''||''1231'')');
               Sql.Add('    AND A.ACQ_DTE < ''19950101''                                                                  ');
               //          Sql.Add('    AND B.ACCT_CD NOT IN (''13311'', ''1352'', ''2312'', ''2210'', ''2313'')                      ');
               Sql.Add('    AND B.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'', ''12310'', ''12443'')                      ');
               if (Length(cbo_acct_f.Text) > 0) and (Length(cbo_acct_t.Text) > 0) then
                  Sql.Add('    AND B.ACCT_CD BETWEEN ''' + cbo_acct_f.Text + ''' AND ''' + cbo_acct_t.Text + ''' ');
               if Length(ed_dept.Text) > 0 then
                  Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT  WHERE COST_UNT = ''' + ed_dept.Text + ''') ');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR                                                                ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR                                                                 ');
               open;
            end;
         end;
      2 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                                                                          ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)        ENDUYR,                                                       ');
               Sql.Add('        SUM(CASE A.SEQNO WHEN  1 THEN 1 ELSE 0 END) CMGTNO,                                      ');
               Sql.Add('        B.ACCT_CD               ACCT_CD,                                                         ');
               Sql.Add('        MAX(D.ACCT_NM)          ACCT_NM,                                                         ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0)  ACQ_PRC,                                                      ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,                                             ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +             ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM      ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D                                           ');
               Sql.Add('  WHERE                                                                                          ');
               Sql.Add('        A.MGTNO = B.MGTNO                                                                        ');
               Sql.Add('    AND A.MGTNO = C.MGTNO                                                                        ');
               Sql.Add('    AND A.SEQNO = C.SEQNO                                                                        ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                                                                   ');
               Sql.Add('    AND C.FIS_YR = ''' + ed_year.Text + '''                                                    ');
               Sql.Add('    AND C.END_YR = ''' + ed_endyear.Text + '''                                                 ');
               Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + ed_year.Text + '''||''1231'')                ');
               Sql.Add('    AND A.ACQ_DTE < ''19950101''                                                                 ');
               //          Sql.Add('    AND B.ACCT_CD NOT IN (''13311'', ''1352'', ''2312'', ''2210'', ''2313'')                     ');
               Sql.Add('    AND B.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'', ''12310'', ''12443'')                     ');
               if (Length(cbo_acct_f.Text) > 0) and (Length(cbo_acct_t.Text) > 0) then
                  Sql.Add('    AND B.ACCT_CD BETWEEN ''' + cbo_acct_f.Text + ''' AND ''' + cbo_acct_t.Text + '''  ');
               if Length(ed_dept.Text) > 0 then
                  Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + ed_dept.Text + ''') ');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR                                                                 ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR DESC                                                            ');
               MEMO1.Text := SQL.Text;
               open;
            end;
         end;
   end;
end;

procedure TGC7321S.BitBtnSelClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   case rg1.ItemIndex of
      0 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add(' SELECT     ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)        ENDUYR,');
               Sql.Add('        COUNT(DISTINCT A.MGTNO) CMGTNO,    ');
               Sql.Add('        B.ACCT_CD               ACCT_CD,   ');
               Sql.Add('        MAX(D.ACCT_NM)          ACCT_NM,   ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0)  ACQ_PRC, ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM, ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 + ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D ');
               Sql.Add('  WHERE ');
               Sql.Add('        A.MGTNO = B.MGTNO ');
               Sql.Add('    AND A.MGTNO = C.MGTNO ');
               Sql.Add('    AND A.SEQNO = C.SEQNO ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD ');
               Sql.Add('    AND C.FIS_YR = ''' + ed_year.Text + '''');
               Sql.Add('    AND A.ACQ_DTE <= ''' + ed_year.Text + ''' ||''1231'' ');
               Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + ed_year.Text + ''' ||''1231'') ');
               //          Sql.Add('    AND B.ACCT_CD NOT IN (''13311'', ''1352'', ''2312'', ''2210'', ''2313'')  ');
               Sql.Add('    AND B.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'', ''12310'', ''12443'')  ');
               if (Length(cbo_acct_f.Text) > 0) and (Length(cbo_acct_t.Text) > 0) then
                  Sql.Add('    AND B.ACCT_CD BETWEEN ''' + cbo_acct_f.Text + '''  AND ''' + cbo_acct_t.Text + ''' ');
               if Length(ed_dept.Text) > 0 then
                  Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + ed_dept.Text + ''') ');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR     ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR DESC   ');
               open;
            end;
         end;
      1 :
         begin
            with CDSET do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                                                                           ');
               Sql.Add('        ISNULL(B.ENDUYR, 0)        ENDUYR,                                                        ');
               Sql.Add('        COUNT(DISTINCT A.MGTNO) CMGTNO,                                                           ');
               Sql.Add('        B.ACCT_CD               ACCT_CD,                                                          ');
               Sql.Add('        MAX(D.ACCT_NM)          ACCT_NM,                                                          ');
               Sql.Add('        ISNULL(SUM(A.ACQ_PRC), 0)  ACQ_PRC,                                                       ');
               Sql.Add('        ISNULL(SUM(C.PRE_DPRC_SUM), 0) PRE_DPRC_SUM,                                              ');
               Sql.Add('        ISNULL(SUM(C.DPRC01 + C.DPRC02 + C.DPRC03 + C.DPRC04 + C.DPRC05 + C.DPRC06 +              ');
               Sql.Add('                   C.DPRC07 + C.DPRC08 + C.DPRC09 + C.DPRC10 + C.DPRC11 + C.DPRC12), 0) DSUM      ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, GCFADYDT C, GCCACCTT D                                            ');
               Sql.Add('  WHERE                                                                                           ');
               Sql.Add('        A.MGTNO = B.MGTNO                                                                         ');
               Sql.Add('    AND A.MGTNO = C.MGTNO                                                                         ');
               Sql.Add('    AND A.SEQNO = C.SEQNO                                                                         ');
               Sql.Add('    AND B.ACCT_CD *= D.ACCT_CD                                                                    ');
               Sql.Add('    AND C.FIS_YR  = ''' + ed_year.Text + '''                                                      ');
               Sql.Add('    AND A.ACQ_DTE <= ''' + FormatDateTime('yyyymmdd', dtp_t.Date) + '''           ');
               Sql.Add('    AND (A.DEAL_DTE IS NULL OR A.DEAL_DTE > ''' + FormatDateTime('yyyymmdd', dtp_t.Date) + ''') ');
               Sql.Add('    AND A.ACQ_DTE BETWEEN ''' + FormatDateTime('yyyymmdd', dtp_f.Date) + ''' AND ''' + FormatDateTime('yyyymmdd', dtp_t.Date) + '''   ');
               //          Sql.Add('    AND B.ACCT_CD NOT IN (''13311'', ''1352'', ''2312'', ''2210'', ''2313'')                      ');
               Sql.Add('    AND B.ACCT_CD NOT IN (''11325'', ''11341'', ''12442'', ''12310'', ''12443'')                      ');
               if (Length(cbo_acct_f.Text) > 0) and (Length(cbo_acct_t.Text) > 0) then
                  Sql.Add('    AND B.ACCT_CD BETWEEN ''' + cbo_acct_f.Text + ''' AND ''' + cbo_acct_t.Text + '''   ');
               if Length(ed_dept.Text) > 0 then
                  Sql.Add('    AND B.ACCT_CD IN (SELECT ACCT_CD FROM GCFXMGDT WHERE COST_UNT = ''' + ed_dept.Text + ''')');
               Sql.Add('    GROUP BY B.ACCT_CD, B.ENDUYR                                                                  ');
               Sql.Add('    ORDER BY B.ACCT_CD, B.ENDUYR DESC                                                             ');
               open;
            end;
         end;
      2 :
         begin
            pc_select19941231;
         end;
   end;
   Screen.Cursor := crDefault;
end;

procedure TGC7321S.CDSetCalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      //기말상각비
      FieldByName('Ca_Sumdprc').Value := FieldByName('PRE_DPRC_SUM').Asfloat
         + FieldByName('DSUM').Asfloat;

      //미상각잔액

      FieldByName('Ca_remain').Value := FieldByName('ACQ_PRC').Value
         - FieldByName('Ca_Sumdprc').Value;

   end;
end;

procedure TGC7321S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7321S := nil;
end;

procedure TGC7321S.rg1Click(Sender : TObject);
begin
   case rg1.ItemIndex of
      0 :
         begin
            Panel4.Visible := False;
            Panel5.Visible := False;
         end;
      1 :
         begin
            Panel4.Visible := True;
            Panel5.Visible := False;
         end;
      2 :
         begin
            Panel4.Visible := False;
            Panel5.Visible := True;
         end;
   end;
   if (rg1.ItemIndex = 2) and (rg2.ItemIndex = 2) then
      Panel6.Visible := True
   else
      Panel6.Visible := False;
end;

procedure TGC7321S.DBLCBoxCUFAClick(Sender : TObject);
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

procedure TGC7321S.rg2Click(Sender : TObject);
begin
   Panel6.Visible := (rg2.ItemIndex = 2);
end;

procedure TGC7321S.Bbt_PreviewClick(Sender : TObject);
begin
   if (not CDSet.Active) or (CDSet.RecordCount < 1) then
      exit;

   Screen.Cursor := crHourGlass;
   GC7321S1 := TGC7321S1.Create(Application);
   GC7321S1.CDSet.Clone(CDSet);

   case GC7321S.rg1.ItemIndex of
      0 : GC7321S1.QRLabel1.Caption := '연말 고정자산 내용년수별 집계명세';
      1 : GC7321S1.QRLabel1.Caption := '연말 고정자산 내용년수별 집계명세';
      2 :
         begin
            case GC7321S.rg2.ItemIndex of
               0 : GC7321S1.QRLabel1.Caption := '연말 유형자산 내용년수별 집계명세';
               1 : GC7321S1.QRLabel1.Caption := '연말 유형자산 내용년수별 집계명세';
               2 : GC7321S1.QRLabel1.Caption := GC7321S.ed_endyear.Text + '년도 만료분 내용년수별 집계명세';
            end;
         end;
   end;
   Screen.Cursor := crDefault;

   if TBitBtn(Sender).Name = 'Bbt_Preview' then
      GC7321S1.QuickRep1.Preview
   else
      GC7321S1.QuickRep1.Print;

   GC7321S1.Close;
end;

procedure TGC7321S.FormShow(Sender : TObject);
begin
   ed_year.Text := syy;
   ed_endyear.Text := syy;
   dtp_f.Date := Date;
   dtp_t.Date := Date;
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   DBLCBoxCUFAClick(Sender);
end;

procedure TGC7321S.cbo_acct_fChange(Sender : TObject);
begin
   if cbo_acct_t.Text = '' then
      cbo_acct_t.Text := cbo_acct_f.Text;
end;

procedure TGC7321S.ed_deptKeyPress(Sender : TObject; var Key : Char);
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

end.
