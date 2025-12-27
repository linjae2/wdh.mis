unit GC5250T;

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
   Db,
   ComCtrls,
   StdCtrls,
   Buttons,
   DBCtrls,
   ExtCtrls,
   Variants,
   ADODB;

type
   TGC5250S = class(TForm)
      pn_job: TPanel;
      bbt_print: TBitBtn;
      bbt_Exit: TBitBtn;
      DataSource1: TDataSource;
      DBGrid1: TDBGrid;
      Label4: TLabel;
      Label1: TLabel;
      Label5: TLabel;
      dblcombx_Acct_cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dtp_Regdte: TDateTimePicker;
      bbt_select: TBitBtn;
      dblcombx_Acct_cd1: TDBLookupComboBox;
      dtp_Regdte1: TDateTimePicker;
      edit1: TEdit;
      edit2: TEdit;
      edit3: TEdit;
      edit4: TEdit;
      edit5: TEdit;
      ed_acct1: TEdit;
      RG1: TRadioGroup;
      DSSLP_CD: TDataSource;
      DBLCBox07: TDBLookupComboBox;
      bbt_Excel: TBitBtn;
      Label3: TLabel;
      RadioGroup1: TRadioGroup;
      Label2: TLabel;
      Edt_Dept: TEdit;
      CDSet1: TADOQuery;
      CDSet1DEPT_CD: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1ACCT_NM: TStringField;
      CDSet1REGDTE: TStringField;
      CDSet1FIS_DTE: TStringField;
      CDSet1HOSPI: TStringField;
      CDSet1D_MONY: TBCDField;
      CDSet1COST_UNT: TStringField;
      CDSet1COST_NM: TStringField;
      CDSet1TITLE: TStringField;
      CDSet1VENDOR: TStringField;
      CDSetSLP_CD: TADOQuery;
      CDSet1LuHOSPI: TStringField;
      CDSet1LuDEPT_NM: TStringField;
      CDSet1LuVENDOR_NM: TStringField;
      CDSet1CaVENDOR_NM: TStringField;
      CDSet1BIL_CD: TStringField;
      CDSetReport: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField6: TStringField;
      StringField7: TStringField;
      BCDField1: TBCDField;
      StringField8: TStringField;
      StringField9: TStringField;
      StringField10: TStringField;
      StringField11: TStringField;
      StringField12: TStringField;
      StringField13: TStringField;
      StringField14: TStringField;
      StringField15: TStringField;
      StringField16: TStringField;
      procedure bbt_selectClick(Sender: TObject);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_Acct_cdClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormShow(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_printClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure RG1Click(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure Edt_DeptChange(Sender: TObject);
      procedure DBLCBoxCUClick(Sender: TObject);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure FormCreate(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
   private
      procedure OpenQuery;
      procedure pc_CDSetSLP_CD_pro;
   public
      { Public declarations }
   end;

var
   GC5250S: TGC5250S;

implementation

uses GCCommon,
   mUtils,
   GC5250T1,
   GC7DMT;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC5250S.pc_CDSetSLP_CD_pro;
begin
   with CDSetSLP_CD do
   begin
      sql.Clear;
      sql.Add(' SELECT CODEGUBN, CCD	, CODNAME, ETC ');
      sql.Add('   FROM CCCODEST ');
      sql.Add(' WHERE CODEGUBN = ''103''  ');
      sql.Add(' ORDER BY CCD   ');
      open;
   end;
end;

//------------------------------------------------------------------------------

procedure TGC5250S.bbt_selectClick(Sender: TObject);
begin
   try
      ShowWait(001);
      Application.ProcessMessages;

      if RG1.ItemIndex = 0 then
      begin
         if (edit1.Text = '') and (edit2.Text = '') and (edit3.Text = '') and (edit4.Text = '') and (edit5.Text = '') then
         begin
            MessageDlgTimer('계정과목을 입력하세요');
            edit1.setfocus;
            exit;
         end;
      end
      else
      begin
         if (ed_acct.Text = '') or (ed_acct1.Text = '') then
         begin
            MessageDlgTimer('계정과목의 범위를 모두 입력하세요');
            ed_acct.setfocus;
            exit;
         end;

         if ed_acct.Text > ed_acct1.text then
         begin
            MessageDlgTimer('계정 From ~ To 선택이 잘못되었습니다!');
            Abort;
            ed_acct.SetFocus;
         end;
      end;

      if (DBLCBox07.KeyValue = '') or (DBLCBox07.KeyValue = null) then
         DBLCBox07.KeyValue := '9';

      with CDSet1 do
      begin
         Close;
         Sql.Clear;
         SQL.Text := ' Select A.DEPT_CD     DEPT_CD     ,			              '
            + '        B.DEPT_NM     DEPT_NM     ,                    '
            + '        A.ACCT_CD     ACCT_CD     ,                    '
            + '        C.ACCT_NM     ACCT_NM     ,                    '
            + '        A.REGDTE      REGDTE      ,                    '
            + '        A.FIS_DTE     FIS_DTE     ,                    '
            + '        A.HOSPI       HOSPI       ,                    '
            + '        A.D_MONY      D_MONY      ,                    '
            + '        A.COST_UNT    COST_UNT    ,                    '
            + '        D.DEPT_NM     COST_NM     ,                    '
            + '        A.TITLE       TITLE       ,                    '
            + '        A.BIL_CD      BIL_CD      ,                    '
            + '        A.VENDOR      VENDOR                           '
            + '   from GCPSLPFT A, CCDEPART B, GCCACCTT C, CCDEPART D ';

         if RG1.ItemIndex = 0 then
            SQL.Text := SQL.Text + ' where A.ACCT_CD IN (''' + edit1.Text + ''',''' + edit2.Text + ''',''' + edit3.Text + ''',''' + edit4.Text + ''',''' + edit5.Text + ''') '
         else
            SQL.Text := SQL.Text + ' where A.ACCT_CD BETWEEN ''' + ed_acct.Text + ''' AND ''' + ed_acct1.Text + ''' ';

         SQL.Text := SQL.Text
            + '    and A.SLP_CD     = ''2''                                '
            + '    and A.FIS_DTE  Between ''' + DateToStr2(dtp_Regdte.Date) + ''' and ''' + DateToStr2(dtp_Regdte1.Date) + ''' '
            + '    and A.SLP_ACT_CD <= ''' + DBLCBox07.KeyValue + '''          '
            + '    and A.DEPT_CD  like rtrim(''' + Edt_Dept.Text + ''') + ''%'''
            + '    and A.DEPT_CD    = B.DEPT_CD                            '
            + '    and A.COST_UNT   = D.DEPT_CD                            '
            + '    and A.ACCT_CD    = C.ACCT_CD                            '
            + '  order by A.ACCT_CD, A.FIS_DTE, A.DEPT_CD                  ';

         SQLWriter(CDset1);

         Open;

         if RecordCount = 0 then
            MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
      end;

   finally
      HideWait;
   end;
end;

procedure TGC5250S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct_cd.KeyValue := ed_Acct.Text;
   dblcombx_Acct_cd1.KeyValue := ed_Acct1.Text;
end;

procedure TGC5250S.dblcombx_Acct_cdClick(Sender: TObject);
begin
   ed_Acct.Text := dblcombx_Acct_cd.KeyValue;
   ed_Acct1.Text := dblcombx_Acct_cd1.KeyValue;
end;

procedure TGC5250S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5250S.FormCreate(Sender: TObject);
begin
   //  GCCmnDMS.CDSetAC.Close;
   //  GCCmnDMS.CDSetAC.Open;
   //  GCCmnDMS.CDSet07.Close;
   //  GCCmnDMS.CDSet07.Open;
   //  CDSetSLP_CD.Close;
   //  CDSetSLP_CD.Open;
end;

procedure TGC5250S.FormShow(Sender: TObject);
begin
   dtp_Regdte.Date := StrToDate(gSysDate_1);
   dtp_Regdte1.Date := StrToDate(gSysDate_1);
   Edt_Dept.text := gUserDept;
   GC7DMS.pc_CDSetAC_pro;
   pc_CDSetSLP_CD_pro;
   //  if (s_DEPT_CD <> 'AC') then begin
   //    Edt_Dept.ReadOnly := True;
   //    Edt_Dept.Color    := $00dadada;
   //    DBLCBoxCU.Enabled := False;
   //    DBLCBoxCU.Color   := $00dadada;
   //  end;

   edit1.Visible := True;
   edit2.Visible := True;
   edit3.Visible := True;
   edit4.Visible := True;
   edit5.Visible := True;
   edit1.setfocus;
end;

procedure TGC5250S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5250S.bbt_printClick(Sender: TObject);
var
   wFisDte: string;
begin
   OpenQuery;

   try
      ShowWait(001);
      Application.ProcessMessages;

      GC5250S1 := TGC5250S1.Create(Application);
      GC5250S1.CDSet1.Clone(CDSet1);

      if RadioGroup1.ItemIndex = 0 then
      begin
         GC5250S1.QRGroup1.Expression := 'CDSet1.ACCT_CD';
         GC5250S1.QRLabel18.Caption := '[계정명기준]';
         GC5250S1.QRL19.Caption := '계정과목';
         GC5250S1.QRD9.DataField := 'ACCT_CD';
      end
      else
      begin
         GC5250S1.QRGroup1.Expression := 'CDSet1.FIS_DTE';
         GC5250S1.QRLabel18.Caption := '[회계일자기준]';
         GC5250S1.QRL19.Caption := '회계일자';
         GC5250S1.QRD9.DataField := 'FIS_DTE';
      end;

      wFisDte := DateToStr2(dtp_Regdte.Date);
      GC5250S1.FROM_DTE.Caption := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-' + Copy(wFisDte, 7, 2);
      wFisDte := DateToStr2(dtp_Regdte1.Date);
      GC5250S1.TO_DTE.Caption := Copy(wFisDte, 1, 4) + '-' + Copy(wFisDte, 5, 2) + '-' + Copy(wFisDte, 7, 2);

      if DBLCBox07.KeyValue = 9 then
         GC5250S1.QRL5.Caption := '전    체'
      else
         if DBLCBox07.KeyValue = 1 then
         GC5250S1.QRL5.Caption := '부서결재'
      else
         if DBLCBox07.KeyValue = 2 then
         GC5250S1.QRL5.Caption := '예산반려'
      else
         if DBLCBox07.KeyValue = 3 then
         GC5250S1.QRL5.Caption := '예산합의'
      else
         if DBLCBox07.KeyValue = 5 then
         GC5250S1.QRL5.Caption := '감사합의'
      else
         if DBLCBox07.KeyValue = 6 then
         GC5250S1.QRL5.Caption := '회계반려'
      else
         if DBLCBox07.KeyValue = 7 then
         GC5250S1.QRL5.Caption := '처    리'
      else
         if DBLCBox07.KeyValue = 8 then
         GC5250S1.QRL5.Caption := '지출완료';

      HideWait;
      GC5250S1.QuickRep1.PreView;

   finally
      GC5250S1.Free;
      HideWait;
   end;
end;

procedure TGC5250S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5250S.RG1Click(Sender: TObject);
begin
   if RG1.ItemIndex = 0 then
   begin
      edit1.Visible := True;
      edit2.Visible := True;
      edit3.Visible := True;
      edit4.Visible := True;
      edit5.Visible := True;
      ed_acct.Visible := False;
      ed_acct1.Visible := False;
      dblcombx_Acct_cd1.Visible := False;
      dblcombx_Acct_cd1.Visible := False;
   end
   else
   begin
      edit1.Visible := False;
      edit2.Visible := False;
      edit3.Visible := False;
      edit4.Visible := False;
      edit5.Visible := False;
      ed_acct.Visible := True;
      ed_acct1.Visible := True;
      dblcombx_Acct_cd1.Visible := True;
      dblcombx_Acct_cd1.Visible := True;
   end;
end;

procedure TGC5250S.bbt_ExcelClick(Sender: TObject);
begin
   CDSToExcel(CDSet1);
end;

procedure TGC5250S.Edt_DeptChange(Sender: TObject);
begin
   //  DBLCBoxCU.KeyValue := Edt_Dept.Text;
end;

procedure TGC5250S.DBLCBoxCUClick(Sender: TObject);
begin
   //  Edt_Dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC5250S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   (*
     if (Key = VK_Back) or (Key = VK_Delete) then begin
       TDBLookupComboBox(Sender).KeyValue := '';
       if TDBLookupComboBox(Sender) = DBLCBoxCU then Edt_Dept.Text := '';
     end;
   *)
end;

procedure TGC5250S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   (*
     if Key = #13 then begin
       if TEdit(Sender) = Edt_Dept then DBLCBoxCU.KeyValue := Edt_Dept.Text;
       PostMessage(TWinControl(Sender).Handle,WM_KeyDown,VK_Tab,VK_Tab);
     end;
    *)
end;

procedure TGC5250S.OpenQuery;
begin
   with CDSetReport do
   begin
      DisableControls;
      Close;
      Sql.Clear;
      SQL.Text := ' Select A.DEPT_CD     DEPT_CD     ,			              '
         + '        B.DEPT_NM     DEPT_NM     ,                    '
         + '        A.ACCT_CD     ACCT_CD     ,                    '
         + '        C.ACCT_NM     ACCT_NM     ,                    '
         + '        A.REGDTE      REGDTE      ,                    '
         + '        A.FIS_DTE     FIS_DTE     ,                    '
         + '        A.HOSPI       HOSPI       ,                    '
         + '        A.D_MONY      D_MONY      ,                    '
         + '        A.COST_UNT    COST_UNT    ,                    '
         + '        D.DEPT_NM     COST_NM     ,                    '
         + '        A.TITLE       TITLE       ,                    '
         + '        A.VENDOR      VENDOR      ,                    '
         + '        A.BIL_CD      BIL_CD                           '
         + '   from GCPSLPFT A, CCDEPART B, GCCACCTT C, CCDEPART D ';

      if RG1.ItemIndex = 0 then
         SQL.Text := SQL.Text + ' where A.ACCT_CD IN (''' + edit1.Text + ''',''' + edit2.Text + ''',''' + edit3.Text + ''',''' + edit4.Text + ''',''' + edit5.Text + ''') '
      else
         SQL.Text := SQL.Text + ' where A.ACCT_CD BETWEEN ''' + ed_acct.Text + ''' AND ''' + ed_acct1.Text + ''' ';

      SQL.Text := SQL.Text
         + '    and A.SLP_CD     = ''2''                                '
         + '    and A.FIS_DTE  Between ''' + DateToStr2(dtp_Regdte.Date) + ''' and ''' + DateToStr2(dtp_Regdte1.Date) + ''' '
         + '    and A.SLP_ACT_CD <= ''' + DBLCBox07.KeyValue + '''          '
         + '    and A.DEPT_CD  like rtrim(''' + Edt_Dept.Text + ''') + ''%'''
         + '    and A.DEPT_CD    = B.DEPT_CD                            '
         + '    and A.COST_UNT   = D.DEPT_CD                            '
         + '    and A.ACCT_CD    = C.ACCT_CD                            ';
      // 출력순서
      if RadioGroup1.ItemIndex = 0 then
         SQL.Text := SQL.Text + '  order by C.ACCT_NM '
      else
         if RadioGroup1.ItemIndex = 1 then
         SQL.Text := SQL.Text + '  order by A.FIS_DTE ';
      Open;
      EnableControls;
   end;
end;

procedure TGC5250S.CDSet1CalcFields(DataSet: TDataSet);
begin
   // 상대처표시 1: 거래처, 2: 부서, 3:기타, 4: 개인
   if DataSet.FieldByName('BIL_CD').AsString = '1' then
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('LuVENDOR_NM').AsString
   else
      if DataSet.FieldByName('BIL_CD').AsString = '2' then
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('LuDEPT_NM').AsString
   else
      DataSet.FieldByName('CaVENDOR_NM').AsString := DataSet.FieldByName('VENDOR').AsString;
end;

end.
