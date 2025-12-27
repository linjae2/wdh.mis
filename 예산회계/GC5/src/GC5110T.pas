unit GC5110T;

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
   StdCtrls,
   Buttons,
   ComCtrls,
   ExtCtrls,
   DBCtrls,
   Db,
   Variants,
   DBGridEH,
   ADODB,
   DBSumLst;

type
   TGC5110S = class(TForm)
      Panel1: TPanel;
      Label2: TLabel;
      Panel2: TPanel;
      Panel3: TPanel;
      Label5: TLabel;
      DS1: TDataSource;
      DBGrid1: TDBGrid;
      DS2: TDataSource;
      DBGrid2: TDBGrid;
      CheckBox1: TCheckBox;
      CheckBox2: TCheckBox;
      bbt_Exit: TBitBtn;
      Label4: TLabel;
      Label3: TLabel;
      bbt_print2: TBitBtn;
      StaticText1: TStaticText;
      ed_YR: TEdit;
      ed_Dept: TEdit;
      dblcombx_Dept: TDBLookupComboBox;
      dblcombx_Bud_Cd: TDBLookupComboBox;
      ed_Acct: TEdit;
      dblcombx_Acct_cd: TDBLookupComboBox;
      bbt_select: TBitBtn;
      CDSet2: TADOQuery;
      CDSet1: TADOQuery;
      BitBtn2: TBitBtn;
      BitBtn1: TBitBtn;
      CDSet2FIS_YR: TStringField;
      CDSet2COST_UNT: TStringField;
      CDSet2BUD_CD: TStringField;
      CDSet2ACCT_CD: TStringField;
      CDSet2BUD_SEQNO: TIntegerField;
      CDSet2FIS_MONTH: TStringField;
      CDSet2BASE_BUD: TBCDField;
      CDSet2ADD_BUD: TBCDField;
      CDSet2TRANS_BUD: TBCDField;
      CDSet2StringField: TStringField;
      CDSet2StringField2: TStringField;
      CDSet2StringField3: TStringField;
      CDSet1FIS_YR: TStringField;
      CDSet1COST_UNT: TStringField;
      CDSet1BUD_CD: TStringField;
      CDSet1ACCT_CD: TStringField;
      CDSet1BASE_BUD: TBCDField;
      CDSet1Q1: TBCDField;
      CDSet1Q2: TBCDField;
      CDSet1Q3: TBCDField;
      CDSet1Q4: TBCDField;
      CDSet1LuCOST_UNT: TStringField;
      CDSet1CaBASE_BUD: TFloatField;
      CDSet1LuACCT_LEVL: TIntegerField;
      CDSet1LuBUD_CD: TStringField;
      CDSet1LuACCT_CD: TStringField;
      CDSet2ESTI_MONY: TFloatField;
      up_YR: TUpDown;
      CDSet1Q5: TBCDField;
      bbt_Excel: TBitBtn;
      CDSet2caRemainderMoney: TCurrencyField;
      Panel4: TPanel;
      Splitter1: TSplitter;
      DBSumList1: TDBSumList;
      pl_Remainder: TPanel;
      Panel5: TPanel;
      pl_basemoney: TPanel;
      pl_addmoney: TPanel;
      pl_transmoney: TPanel;
      pl_estimoney: TPanel;
      CDSet2CD_YN: TStringField;
      Panel6: TPanel;
      BitBtn3: TBitBtn;
      ADOQuery1: TADOQuery;
      procedure bbt_selectClick(Sender: TObject);
      procedure bbt_exitClick(Sender: TObject);
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure BackKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1BeforeInsert(DataSet: TDataSet);
      procedure FormCreate(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure EnterKeyPress(Sender: TObject; var Key: Char);
      procedure CDSet2NewRecord(DataSet: TDataSet);
      procedure dblcombx_DeptClick(Sender: TObject);
      procedure DBGrid2Enter(Sender: TObject);
      procedure ed_DeptChange(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_AcctChange(Sender: TObject);
      procedure dblcombx_Acct_cdClick(Sender: TObject);
      procedure bbt_print2Click(Sender: TObject);
      procedure dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet2AfterEdit(DataSet: TDataSet);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbt_ExcelClick(Sender: TObject);
      procedure CDSet2CalcFields(DataSet: TDataSet);
      procedure DBGridTitleClick(Column: TColumn);
      procedure DBSumList1SumListChanged(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
   private
   public
      { Public declarations }
   end;

var
  GC5110S: TGC5110S;

implementation

uses
  GC7DMT, GCCommon, mUtils, GC5110T2, GC5110T1, GC9003T1, GC9002T1
, DebugPrint, uLoggerConst, uLogger;

{$R *.DFM}

procedure TGC5110S.bbt_selectClick(Sender: TObject);
var
  st_Yr, st_Budseqno, st_Dept, st_Quarter, st_Budcd, st_Acct, st_Budcalc: string;
begin
   {실행예산 테이블에서 데이터를 가져온다.
    데이터 생성의 원칙은 두가지의 경우가 있다.
    1.자동설정 항목(계정)
      년간 예산을 나누어 배정하거나, 월의 입력에 따라 해당분기에 자동배정.
    2.수동설정 항목(계정)
      분기별 예산배정을 실시한 후 예산과에서 입력.
   }
   try
      Screen.Cursor := crHourGlass;

      st_Yr := ed_YR.Text; //회계년도
      st_Budseqno := '1%'; //
      st_Dept := Trim(ed_Dept.Text + '%'); //책임회계단위
      st_Budcd := Trim(VarToStr(dblcombx_bud_cd.KeyValue) + '%'); //편성구분
      st_Acct := Trim(ed_Acct.Text + '%'); //계정과목

      //수시배정항목과 분기배정항목에 대한 체크.
      if CheckBox1.Checked then //분기 체크
         if CheckBox2.Checked then //수시 체크
            st_Budcalc := '2'
         else
            st_Budcalc := '1'
      else
         if CheckBox2.Checked then
            st_Budcalc := '3'
         else
            st_Budcalc := '4';

      with CDSet1 do
      begin
         DisableControls;
         Close;
         Sql.Clear;
         Sql.Add(' SELECT A.FIS_YR         FIS_YR,                                                     ');
         Sql.Add('        A.COST_UNT       COST_UNT,                                                   ');
         Sql.Add('        A.BUD_CD         BUD_CD,                                                     ');
         Sql.Add('        A.ACCT_CD        ACCT_CD,                                                    ');
         Sql.Add('        ROUND(ISNULL(SUM(A.BASE_BUD), 0)/1000,0)         BASE_BUD,                     ');
         Sql.Add('        ROUND(ISNULL(SUM(CASE CONVERT(INT,A.FIS_MONTH) WHEN 1 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       WHEN 2 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       WHEN 3 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       ELSE NULL END), 0),0)  Q1,      ');
         Sql.Add('        ROUND(ISNULL(SUM(CASE CONVERT(INT,A.FIS_MONTH) WHEN 4 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       WHEN 5 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       WHEN 6 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       ELSE NULL END), 0),0)  Q2,      ');
         Sql.Add('        ROUND(ISNULL(SUM(CASE CONVERT(INT,A.FIS_MONTH) WHEN 7 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       WHEN 8 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       WHEN 9 THEN A.BASE_BUD/1000   ');
         Sql.Add('                                                       ELSE NULL END), 0),0)  Q3,      ');
         Sql.Add('        ROUND(ISNULL(SUM(CASE CONVERT(INT,A.FIS_MONTH) WHEN 10 THEN A.BASE_BUD/1000  ');
         Sql.Add('                                                       WHEN 11 THEN A.BASE_BUD/1000  ');
         Sql.Add('                                                       WHEN 12 THEN A.BASE_BUD/1000  ');
         Sql.Add('                                                       ELSE NULL END), 0),0)  Q4,      ');
         Sql.Add('        ROUND(ISNULL(SUM(CASE CONVERT(INT,A.FIS_MONTH) WHEN 99 THEN A.BASE_BUD/1000  ');
         Sql.Add('                                                       ELSE NULL END), 0),0)  Q5       ');
         Sql.Add('  FROM GCBGEXTT A, CCDEPART B, GCCACCTT C                                            ');
         Sql.Add(' WHERE A.FIS_YR = ''' + st_Yr + '''                                                   ');
         Sql.Add('   AND CONVERT(VARCHAR(10), A.BUD_SEQNO) LIKE ''' + st_Budseqno + '''                ');
         Sql.Add('   AND	A.COST_UNT  LIKE ''' + st_Dept + '''                                          ');
         Sql.Add('   AND A.BUD_CD    LIKE ''' + st_Budcd + '''                                         ');
         Sql.Add('   AND A.ACCT_CD   LIKE ''' + st_Acct + '''                                         ');
         Sql.Add('   AND A.COST_UNT = B.DEPT_CD                                                        ');
         Sql.Add('   AND C.ACCT_CD  = A.ACCT_CD                                                        ');
         Sql.Add('   GROUP BY A.FIS_YR, A.BUD_CD, A.ACCT_CD, A.COST_UNT                                ');

         SQLWriter(CDSet1);
         LogWrite(TraceValue, 'TGE2201S0', 'bbt_allMtrcdClick' + CRLF + SQLDebug(CDSet1));
         Open;
         if RecordCount = 0 then
            MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
      end;

      bbt_print2.Enabled := not (CDSet1.Eof);

   finally
      CDSet1.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC5110S.bbt_exitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5110S.CDSet1CalcFields(DataSet: TDataSet);
begin
   (* 수시배정액 구하기 *)
   with CDSet1 do
   begin
      if Active = True then
      begin
         FieldByName('CaBASE_BUD').AsFloat := FieldByName('BASE_BUD').AsFloat -
            (FieldByName('Q1').AsFloat +
            FieldByName('Q2').AsFloat +
            FieldByName('Q3').AsFloat +
            FieldByName('Q4').AsFloat);
      end;
   end;
end;

procedure TGC5110S.BackKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_Back) or (Key = VK_Delete) then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      if TDBLookupComboBox(Sender) = dblcombx_Dept then
         ed_Dept.Text := '';
   end;
end;

procedure TGC5110S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGC5110S.FormCreate(Sender: TObject);
begin
   ed_YR.Text := copy(gSysDate_1, 1, 4);
   ed_Dept.Text := '';
   if ((gUserDEPT = gsPL) or (gUserID = gsAdmin)) then
      Exit;

   (* 예산과가 아닐 경우 조건에 부서 수정불가능 *)
   (* 사용자 LogIn 부서 Default 보여줌. *)
   ed_Dept.Text := gUserDept;
   dblcombx_Dept.ReadOnly := True;
   ed_Dept.ReadOnly := True;
   ed_Dept.TabStop := False;
   dblcombx_Dept.TabStop := False;
   ed_Dept.Color := $00DADADA;
   dblcombx_Dept.Color := $00DADADA;
end;

procedure TGC5110S.FormShow(Sender: TObject);
begin
   //CDSetAC에 대해 예산계정만  필터링을 실시해야 한다.
   GC7DMS.pc_CDSet_pro('118', GC7DMS.CDSet05);
   GC7DMS.pc_CDSet_pro('101', GC7DMS.CDSet07); // 예산구분
   GC7DMS.pc_CDSet_pro('111', GC7DMS.CDSet03);
   GC7DMS.pc_CDSetAC_pro; // 계정코드 조회
   GC7DMS.pc_CDSetCU_pro; // 부서코드 조회
   GC7DMS.pc_CDSET_ACBUD_pro; // 예산계정코드


   ed_YR.Text := Copy(gSysDate_1, 1, 4); // 2007-02-02 심민경씨 요구 분기별예산배정조회 화면 현재 연도 표기되도록
   ed_YR.SetFocus;

   DBGrid2.Color := $00DADADA;
   DBGrid2.Options := DBGrid2.Options + [dgRowSelect];
   DBGrid2.ReadOnly := True;

   //if s_Dept_CD = '22CA' then
     //BitBtn3.Visible := true;
end;

procedure TGC5110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GC5110S := nil;
end;

procedure TGC5110S.DS1DataChange(Sender: TObject; Field: TField);
begin
   try
      Screen.Cursor := crHourGlass;

      with CDSet2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('  SELECT A.FIS_YR	                               FIS_YR,                 ');
         Sql.Add('         A.COST_UNT                               COST_UNT,               ');
         Sql.Add('         A.BUD_CD	                               BUD_CD,                 ');
         Sql.Add('         A.ACCT_CD	                               ACCT_CD,                ');
         Sql.Add('         C.CD_YN	                               CD_YN,                ');
         Sql.Add('         A.BUD_SEQNO                              BUD_SEQNO ,             ');
         Sql.Add('         A.FIS_MONTH	                             FIS_MONTH ,             ');
         Sql.Add('         ROUND(ISNULL(SUM(A.BASE_BUD ),0) /1000,0)  BASE_BUD,               ');
         Sql.Add('         ROUND(ISNULL(SUM(A.ADD_BUD  ),0) /1000,0)  ADD_BUD,                ');
         Sql.Add('         ROUND(ISNULL(SUM(A.TRANS_BUD),0) /1000,0)  TRANS_BUD,              ');
         Sql.Add('         ROUND(ISNULL(SUM(A.ESTI_MONY),0) /1000,0)  ESTI_MONY               ');
         Sql.Add('    FROM GCBGEXTT A, GCCACCTT C                                                       ');
         Sql.Add('   WHERE A.ACCT_CD = C.ACCT_CD ');
         Sql.Add('     AND A.FIS_YR = ''' + CDSet1.FieldByName('FIS_YR').AsString + '''');
         Sql.Add('     AND A.COST_UNT LIKE ''' + CDSet1.FieldByName('COST_UNT').AsString + '''');
         Sql.Add('     AND A.BUD_CD   LIKE ''' + CDSet1.FieldByName('BUD_CD').AsString + '''');
         Sql.Add('     AND A.ACCT_CD  LIKE ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''');
         Sql.Add('  GROUP BY A.FIS_YR,A.COST_UNT,A.BUD_CD,A.ACCT_CD, C.CD_YN,A.BUD_SEQNO,A.FIS_MONTH ');
         Sql.Add('  ORDER BY A.FIS_YR,A.COST_UNT,A.BUD_CD,A.ACCT_CD,A.FIS_MONTH             ');

         SQLWriter(CDSet2);

         open;
      end;

   finally
      CDSet2.EnableControls;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGC5110S.EnterKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = ed_Dept then
      begin
         dblcombx_Dept.KeyValue := ed_Dept.Text;
      end;

      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC5110S.CDSet2NewRecord(DataSet: TDataSet);
begin
   CDSet2.FieldByName('FIS_YR').ReadOnly := False;
   CDSet2.FieldByName('COST_UNT').ReadOnly := False;
   CDSet2.FieldByName('BUD_CD').ReadOnly := False;
   CDSet2.FieldByName('ACCT_CD').ReadOnly := False;
   CDSet2.FieldByName('BUD_SEQNO').ReadOnly := False;

   //키값을 체킹.
   //마스터의 정보와 일치.
   with CDSet2 do
   begin
      FieldByName('FIS_YR').AsString := CDSet1.FieldByName('FIS_YR').AsString;
      FieldByName('COST_UNT').AsString := CDSet1.FieldByName('COST_UNT').AsString;
      FieldByName('BUD_CD').AsString := CDSet1.FieldByName('BUD_CD').AsString;
      FieldByName('ACCT_CD').AsString := CDSet1.FieldByName('ACCT_CD').AsString;
      FieldByName('BUD_SEQNO').AsString := '1'; //CDSet1.FieldByName('BUD_SEQNO').AsString;
   end;

   CDSet2.FieldByName('FIS_YR').ReadOnly := True;
   CDSet2.FieldByName('COST_UNT').ReadOnly := True;
   CDSet2.FieldByName('BUD_CD').ReadOnly := True;
   CDSet2.FieldByName('ACCT_CD').ReadOnly := True;
   CDSet2.FieldByName('BUD_SEQNO').ReadOnly := True;

   DBGrid2.SelectedField := CDSet2.FieldByName('FIS_MONTH');
end;

procedure TGC5110S.dblcombx_DeptClick(Sender: TObject);
begin
   ed_Dept.Text := dblcombx_Dept.KeyValue;
end;

procedure TGC5110S.DBGrid2Enter(Sender: TObject);
begin
   DBGrid2.SelectedField := CDSet2.FieldByName('FIS_MONTH');
end;

procedure TGC5110S.ed_DeptChange(Sender: TObject);
begin
   dblcombx_Dept.KeyValue := ed_Dept.Text;
end;

procedure TGC5110S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5110S.ed_AcctChange(Sender: TObject);
begin
   dblcombx_Acct_cd.KeyValue := ed_Acct.Text;
end;

procedure TGC5110S.dblcombx_Acct_cdClick(Sender: TObject);
begin
   ed_Acct.Text := dblcombx_Acct_cd.KeyValue;
end;

procedure TGC5110S.bbt_print2Click(Sender: TObject);
begin
   ShowWait(005); //출력할 자료를 조회중입니다.
   Application.ProcessMessages;
   try
      GC5110S1 := TGC5110S1.Create(Application);
      with GC5110S1 do
      begin
         if GC5110S1.pc_MakeData(ed_YR.text, '1', ed_Dept.text,
            VarToStr(dblcombx_bud_cd.KeyValue), ed_Acct.Text, '', '3') > 0 then
         begin
            HideWait;
            GC5110S1.QuickRep1.ReportTitle := ed_YR.text + '년도 분기별 예산 배정서';
            if ed_Dept.Text = EmptyStr then
               qrlbl_Dept.Caption := '(전체)'
            else
               qrlbl_dept.Caption := dblcombx_Dept.Text;
            QuickRep1.Preview;
         end;
         HideWait;
         Application.ProcessMessages;
         Free;
      end;
   except
      on E: Exception do
      begin
         MessageDlg('조회자료가 존재하지 않습니다', mtInformation, [mbOK], 0);
         HideWait;
         Application.ProcessMessages;
         Screen.Cursor := crDefault;
         GC5110S1.Free;
         GC5110S1 := nil;
         Exit;
      end;
   end;
end;

procedure TGC5110S.dblcombx_Bud_CdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_DELETE) then
      dblcombx_Bud_Cd.KeyValue := '';
end;

procedure TGC5110S.CDSet2AfterEdit(DataSet: TDataSet);
begin
   with CDSet2 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'U'
   end;

end;

procedure TGC5110S.BitBtn2Click(Sender: TObject);
begin
   GC9003S1 := TGC9003S1.Create(Application);
   GC9003S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9003S1.sDeptCd) > 0 then
      ed_Dept.Text := GC9003S1.sDeptCd;
   GC9003S1.Free;

end;

procedure TGC5110S.BitBtn1Click(Sender: TObject);
begin
   GCCommon.st_Gb := '1';
   GC9002S1 := TGC9002S1.Create(Application);
   GC9002S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9002S1.sAcctCd) > 0 then
      ed_Acct.Text := GC9002S1.sAcctCd;

   GC9002S1.Free;

end;

procedure TGC5110S.bbt_ExcelClick(Sender: TObject);
begin
   if not CDSet1.Active or (CDSet1.RecordCount <= 0) then
   begin
      MessageDlg('엑셀로 내보내기할 자료가 없습니다.' + #13 + #10 + '' + #13 + #10 + '자료조회를 먼저 실행하신 후 작업하십시오.', mtInformation, [mbOK], 0);
      exit;
   end;

   CDSToExcel(CDSet1);

end;

procedure TGC5110S.CDSet2CalcFields(DataSet: TDataSet);
var
   SignValue: integer;
begin
   SignValue := 1;
   if SameText(DataSet.FieldByName('CD_YN').AsString, 'D') then
      SignValue := -1;

   DataSet.FieldByName('caRemainderMoney').AsCurrency :=
      DataSet.FieldByName('BASE_BUD').AsCurrency + // 배정액
      DataSet.FieldByName('ADD_BUD').AsCurrency + // 추경액
   //   (DataSet.FieldByName('TRANS_BUD').AsCurrency * SignValue) - // 전용액
   DataSet.FieldByName('TRANS_BUD').AsCurrency - // 전용액
      DataSet.FieldByName('ESTI_MONY').AsCurrency; // 추산액
end;

procedure TGC5110S.DBGridTitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC5110S.DBSumList1SumListChanged(Sender: TObject);
begin
   pl_basemoney.Caption := FormatFloat('#,##0', DBSumList1.SumCollection.Items[0].SumValue);
   pl_addmoney.Caption := FormatFloat('#,##0', DBSumList1.SumCollection.Items[1].SumValue);
   pl_transmoney.Caption := FormatFloat('#,##0', DBSumList1.SumCollection.Items[2].SumValue);
   pl_estimoney.Caption := FormatFloat('#,##0', DBSumList1.SumCollection.Items[3].SumValue);
   pl_Remainder.Caption := FormatFloat('#,##0', DBSumList1.SumCollection.Items[4].SumValue);
end;

procedure TGC5110S.BitBtn3Click(Sender: TObject);
begin
   Screen.Cursor := crSQLWait;
   try
      try
         self.ADOQuery1.SQL.Text := 'EXEC GCBGAGRT_REGEN_PROC ' + QuotedStr(ed_YR.Text + '%');
         self.ADOQuery1.ExecSQL;

         self.ADOQuery1.SQL.Text := 'EXEC GCBGEXTT_RECALC_PROC ' + QuotedStr(ed_YR.Text + '%') + ', '
            + QuotedStr(dblcombx_Bud_Cd.Text + '%') + ', '
            + QuotedStr(ed_Acct.Text + '%');
         self.ADOQuery1.ExecSQL;

         Screen.Cursor := crDefault;
         ShowMessage('재계산 작업이 종료되었습니다.');
      except
         on e: exception do
         begin
            ShowMessage(e.Message);
         end;
      end;
   finally
      Screen.Cursor := crDefault;
      // 조회버튼을 클릭한다.
      bbt_select.Click;
   end;
end;

end.

