unit GC5100T3;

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
   Db,
   StdCtrls,
   Buttons,
   Grids,
   DBGrids,
   ExtCtrls,
   ADODB,
   NumEdit;

type
   TGC5100S3 = class(TForm)
      Panel1: TPanel;
      Label2: TLabel;
      Label3: TLabel;
      Label7: TLabel;
      pn_YR: TPanel;
      sttxt_dept: TStaticText;
      sttxt_acct: TStaticText;
      Label1: TLabel;
      Label4: TLabel;
      sttxt_BudSum: TStaticText;
      Panel3: TPanel;
      bbt_New: TBitBtn;
      bbt_save: TBitBtn;
      bbt_delete: TBitBtn;
      bbt_Exit: TBitBtn;
      StaticText1: TStaticText;
      sttxt_Bud: TStaticText;
      Panel2: TPanel;
      CDset1: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      FloatField1: TFloatField;
      StringField7: TStringField;
      IntegerField2: TIntegerField;
      StringField8: TStringField;
      StringField9: TStringField;
      DS1: TDataSource;
      Label8: TLabel;
      CDset1BUD_SEQNO: TIntegerField;
      CDset1COMMENTS_T: TStringField;
      CDset1REQ_MONY_T: TBCDField;
      CDset1CHG_RSN_T: TStringField;
      Panel6: TPanel;
      dbg_Control: TDBGrid;
      Panel8: TPanel;
      dbg_Detail: TDBGrid;
      pl_Calculator: TPanel;
      m_Expression: TMemo;
      Panel5: TPanel;
      BitBtn1: TBitBtn;
      ne_value: TNumEdit;
      Panel4: TPanel;
      Label5: TLabel;
      Label6: TLabel;
      Label9: TLabel;
      BitBtn2: TBitBtn;
      Label10: TLabel;
      Label11: TLabel;
      BitBtn3: TBitBtn;
      procedure bbt_NewClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DS2DataChange(Sender: TObject; Field: TField);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormShow(Sender: TObject);
      procedure CDset1AfterEdit(DataSet: TDataSet);
      procedure CDset1AfterOpen(DataSet: TDataSet);
      procedure CDset1BeforeInsert(DataSet: TDataSet);
      procedure CDset1NewRecord(DataSet: TDataSet);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure dbg_ControlEditButtonClick(Sender: TObject);
      procedure dbg_DetailEditButtonClick(Sender: TObject);
      procedure m_ExpressionKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure BitBtn2Click(Sender: TObject);
      procedure BitBtn3Click(Sender: TObject);
   private
      { Private declarations }
      function fc_Cdset_ChangeCount: Integer;
      procedure pc_Save_pro(CDSet: TADOQuery; st_SlpDept: string);
   public
      { Public declarations }
      procedure pc_Select_pro(CDSet: TADOQuery; st_Yr, st_Hospi, st_CostUnit, st_Acctcd, st_Budcd: string);
   end;

var
   GC5100S3: TGC5100S3;

implementation

uses GCCommon,
   GC7DMT,
   GC5100T;

{$R *.DFM}

function getExpression(inputData: string): string;
var
   idx: integer;
const
   NumericOrOperator = ['0'..'9', '*', '/', '+', '-', '(', ')', ' '];
begin
   Result := EmptyStr;

   inputData := StringReplace(inputData, '%', ' / 100', [rfReplaceAll]);

   for idx := 0 to length(inputData) do
   begin
      if (inputData[idx] in NumericOrOperator) then
         Result := Result + inputData[idx];
   end;
   Result := StringReplace(Result, '  ', ' ', [rfReplaceAll]);
end;

function TGC5100S3.fc_Cdset_ChangeCount: Integer;
begin
   with CDSet1 do
   begin
      if State in [dsEdit, dsInsert] then
         Post;
      DisableControls;
      First;
      while not EOF do
      begin
         if FieldByName('RECORD_TYPE').AsString <> 'Q' then
         begin
            Result := 1;
            exit;
         end;
         Next;
      end;
   end;
   Result := 0;
   CDSet1.EnableControls;
end;

procedure TGC5100S3.pc_Save_pro(CDSet: TADOQuery; st_SlpDept: string);
var
   lQuery: TADOQuery;
   llRc: Integer;
   iBudSum, bud_amo: Double;

   iBudSum2, bud_amo2: Double;
begin
   if CDSet.State in [dsInsert, dsEdit] then
      CDSet.Post;

   CDSet.DisableControls;
   CDSet.First;

   iBudSum := 0;
   iBudSum2 := 0;
   while not (CDSet.Eof) do
   begin
      // 기획경영팀이면...
      if s_DEPT_CD = gsPL then
      begin
         // 조정금액
         iBudSum := iBudSum + CDSet.FieldByName('REQ_MONY_T').AsFloat;
         // 관리부서인경우 요구내역도 수정할 수 있으므로 요구금액도 검증한다.
         if pos(s_DEPT_CD, sttxt_dept.Caption) > 0 then
            iBudSum2 := iBudSum2 + CDSet.FieldByName('REQ_MONY').AsFloat
      end
      else
         // 요구금액
         iBudSum := iBudSum + CDSet.FieldByName('REQ_MONY').AsFloat;
      CDSet.Next;
   end;
   CDSet.EnableControls;

   if s_DEPT_CD = gsPL then
   begin
      // 배정액
      bud_amo := To_Number(sttxt_Bud.Caption);

      // 관리부서인경우 요구내역도 수정할 수 있으므로 요구금액도 검증한다.
      if pos(s_DEPT_CD, sttxt_dept.Caption) > 0 then
         bud_amo2 := To_Number(sttxt_BudSum.Caption);
   end
   else
      // 요구금액
      bud_amo := To_Number(sttxt_BudSum.Caption);

   // 금액 검사
   // 관리부서이면..
   if s_DEPT_CD = gsPL then
   begin
      if iBudSum <> bud_amo then
      begin
         MessageDlg('총배정금액과 입력한 금액이 일치하지 않습니다.' + char(13) +
            FormatFloat('#,##0', bud_amo - iBudSum) + '(천원)',
            mtWarning, [mbOK], 0);
         dbg_Control.SetFocus;
         Abort;
      end;

      // 관리부서인경우 요구내역도 수정할 수 있으므로 요구금액도 검증한다.
      if pos(s_DEPT_CD, sttxt_dept.Caption) > 0 then
      begin
         if iBudSum2 <> bud_amo2 then
         begin
            // FloatToStrF(bud_amo2 - iBudSum2, ffCurrency, 16, 0)
            MessageDlg('총요구금액과 입력한 금액이 일치하지 않습니다.' + char(13) +
               FormatFloat('#,##0', bud_amo2 - iBudSum2) + '(천원)',
               mtWarning, [mbOK], 0);
            dbg_Detail.SetFocus;
            Abort;
         end
      end
   end
   else
   begin
      if iBudSum <> bud_amo then
      begin
         MessageDlg('총요구액과 입력한 금액이 일치하지 않습니다.' + char(13) +
            FormatFloat('#,##0', bud_amo - iBudSum) + '(천원)',
            mtWarning, [mbOK], 0);
         dbg_Detail.SetFocus;
         Abort;
      end;
   end;

   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);

   try
      with CDSet do
      begin
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            // 추가일경우

            if FieldByName('RECORD_TYPE').AsString = 'I' then
            begin
               //  기본정보 처리함수 호출
               lQuery.sql.add(' INSERT INTO GCBGBGDT ( FIS_YR,     ');
               lQuery.sql.add('                        SLIP_DEPT,  ');
               lQuery.sql.add('                        HOSPI,      ');
               lQuery.sql.add('                        COST_UNT,   ');
               lQuery.sql.add('                        BUD_CD,     ');
               lQuery.sql.add('                        ACCT_CD,    ');
               lQuery.sql.add('                        BUD_SEQNO,  ');
               lQuery.sql.add('                        SEQNO,      ');
               lQuery.sql.add('                        COMMENTS,   ');
               lQuery.sql.add('                        REQ_MONY,   ');
               lQuery.sql.add('                        CHG_RSN,    ');
               lQuery.sql.add('                        COMMENTS_T, ');
               lQuery.sql.add('                        REQ_MONY_T, ');
               lQuery.sql.add('                        CHG_RSN_T ) ');
               lQuery.sql.add('                SELECT  rtrim(''' + FieldByName('FIS_YR').AsString + '''),');
               lQuery.sql.add('                        rtrim(''' + st_SlpDept + '''),');
               lQuery.sql.add('                        rtrim(''' + FieldByName('HOSPI').AsString + '''),');
               lQuery.sql.add('                        rtrim(''' + FieldByName('COST_UNT').AsString + '''),');
               lQuery.sql.add('                        rtrim(''' + FieldByName('BUD_CD').AsString + '''),');
               lQuery.sql.add('                        rtrim(''' + FieldByName('ACCT_CD').AsString + '''),');
               lQuery.sql.add('                        ' + IntToStr(FieldByName('BUD_SEQNO').AsInteger) + ',');
               lQuery.sql.add('                        ISNULL(MAX(SEQNO),0) +1,  ');
               lQuery.sql.add('                        rtrim(''' + FieldByName('COMMENTS').AsString + '''),');
               lQuery.sql.add('                        CONVERT(NUMERIC(16), ''' + FieldByName('REQ_MONY').AsString + ''') * 1000,');
               lQuery.sql.add('                        rtrim(''' + FieldByName('CHG_RSN').AsString + '''), ');
               lQuery.sql.add('                        rtrim(''' + FieldByName('COMMENTS_T').AsString + '''),');
               lQuery.sql.add('                        CONVERT(NUMERIC(16), ''' + FieldByName('REQ_MONY_T').AsString + ''') * 1000,');
               lQuery.sql.add('                        rtrim(''' + FieldByName('CHG_RSN_T').AsString + ''') ');
               lQuery.sql.add('                   FROM GCBGBGDT   ');
               lQuery.sql.add('                  WHERE FIS_YR      = ''' + FieldByName('FIS_YR').AsString + '''');
               lQuery.sql.add('                    AND HOSPI       = ''' + FieldByName('HOSPI').AsString + '''');
               lQuery.sql.add('                    AND COST_UNT    = ''' + FieldByName('COST_UNT').AsString + '''');
               lQuery.sql.add('                    AND ACCT_CD     = ''' + FieldByName('ACCT_CD').AsString + '''');
               lQuery.sql.add('                    AND BUD_CD      = ''' + FieldByName('BUD_CD').AsString + '''');
               lQuery.sql.add('                    AND BUD_SEQNO   = ' + IntToStr(FieldByName('BUD_SEQNO').AsInteger) + '');
               lQuery.ExecSQL;
            end
            else
               if FieldByName('RECORD_TYPE').AsString = 'E' then
            begin
               lQuery.sql.add('     UPDATE GCBGBGDT ');
               lQuery.sql.add('           	SET COMMENTS   = rtrim(''' + FieldByName('COMMENTS').AsString + ''')');
               lQuery.sql.add('           	   ,CHG_RSN    = rtrim(''' + FieldByName('CHG_RSN').AsString + ''')');
               lQuery.sql.add('           	   ,REQ_MONY   = CONVERT(NUMERIC(16), ''' + FieldByName('REQ_MONY').AsString + ''') * 1000');
               lQuery.sql.add('           	   ,COMMENTS_T = rtrim(''' + FieldByName('COMMENTS_T').AsString + ''')');
               lQuery.sql.add('           	   ,CHG_RSN_T  = rtrim(''' + FieldByName('CHG_RSN_T').AsString + ''')');
               lQuery.sql.add('           	   ,REQ_MONY_T = CONVERT(NUMERIC(16), ''' + FieldByName('REQ_MONY_T').AsString + ''') * 1000');
               lQuery.sql.add('        	WHERE FIS_YR      = ''' + FieldByName('FIS_YR').AsString + '''');
               lQuery.sql.add('            AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
               lQuery.sql.add('            AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
               lQuery.sql.add('            AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''');
               lQuery.sql.add('            AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
               lQuery.sql.add('            AND BUD_SEQNO  = ' + IntToStr(FieldByName('BUD_SEQNO').AsInteger) + '');
               lQuery.sql.add('            AND SEQNO      = ' + IntToStr(FieldByName('SEQNO').AsInteger) + '');
               lQuery.ExecSQL;
            end;
            Next;
         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet.EnableControls;
   llRc := commit_work(lQuery);
   CDSet.Close;
   CDSet.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC5100S3.pc_Select_pro(CDSet: TADOQuery; st_Yr, st_Hospi, st_CostUnit, st_Acctcd, st_Budcd: string);
var
   st_slpDept: string;
begin
   st_Budcd := Trim(st_Budcd) + '%';

   if s_DEPT_CD = gsPL then
      st_slpDept := gsPL
   else
      st_slpDept := GC5100S.CDSet1.FieldByName('COST_UNT').AsString;

   with CDSet do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT  FIS_YR	, ');
      Sql.Add('        HOSPI     ,     ');
      Sql.Add('        COST_UNT  ,     ');
      Sql.Add('        BUD_CD	,        ');
      Sql.Add('        ACCT_CD	,      ');
      Sql.Add('        BUD_SEQNO,      ');
      Sql.Add('        SEQNO        ,  ');
      Sql.Add('        COMMENTS     ,  ');
      Sql.Add('        ISNULL(REQ_MONY/1000, 0) REQ_MONY, ');
      Sql.Add('        CHG_RSN,         ');
      Sql.Add('        COMMENTS_T    ,  ');
      Sql.Add('        ISNULL(REQ_MONY_T/1000, 0) REQ_MONY_T, ');
      Sql.Add('        CHG_RSN_T,       ');
      Sql.Add('        ''Q'' RECORD_TYPE ');
      Sql.Add('   FROM GCBGBGDT        ');
      Sql.Add('  WHERE FIS_YR    = ''' + st_Yr + '''');
      Sql.Add('    AND HOSPI     = ''' + st_Hospi + '''');
      Sql.Add('    AND COST_UNT  = ''' + st_CostUnit + '''');
      Sql.Add('    AND ACCT_CD   = ''' + st_Acctcd + '''');
      Sql.Add('    AND BUD_CD    LIKE ''' + st_Budcd + '''');
      Open;
   end;
end;

procedure TGC5100S3.bbt_NewClick(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;

   with CDSet1 do
   begin
      Append;
      FieldByName('RECORD_TYPE').AsString := 'I';
      FieldByName('FIS_YR').AsString := GC5100S.CDSet1.FieldByName('FIS_YR').AsString;
      FieldByName('HOSPI').AsString := GC5100S.CDSet1.FieldByName('HOSPI').AsString;
      FieldByName('COST_UNT').AsString := GC5100S.CDSet1.FieldByName('COST_UNT').AsString;
      FieldByName('ACCT_CD').AsString := GC5100S.CDSet1.FieldByName('ACCT_CD').AsString;
      FieldByName('BUD_CD').AsString := GC5100S.CDSet1.FieldByName('BUD_CD').AsString;
      FieldByName('BUD_SEQNO').AsInteger := StrToInt(GC5100S.CDSet1.FieldByName('BUD_SEQNO').AsString);
   end;

   dbg_Detail.SelectedIndex := 0;
   dbg_Detail.Setfocus;
end;

procedure TGC5100S3.bbt_saveClick(Sender: TObject);
begin
   if not CDSet1.Active then
      Exit;
   pc_Save_pro(CDSet1, s_DEPT_CD)
end;

procedure TGC5100S3.bbt_deleteClick(Sender: TObject);
var
   lQuery: TADOQuery;
   llRc: Integer;
begin
   if not CDSet1.Active then
      Exit;

   if MessageDlg('배정내역과 산출내역이 모두 삭제 됩니다. ' + #13#13 +
      '삭제하시겠습니까', mtConfirmation, [mbYes] + [mbNo], 0) = mrNo then
      Exit;

   with CDSet1 do
   begin
      if FieldByName('RECORD_TYPE').AsString = 'I' then
      begin
         CDSet1.Delete;
      end
      else
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         try
            lQuery.Sql.Clear;
            lQuery.sql.add('  	DELETE FROM GCBGBGDT ');
            lQuery.sql.add('        	WHERE FIS_YR     = ''' + FieldByName('FIS_YR').AsString + '''');
            lQuery.sql.add('            AND HOSPI      = ''' + FieldByName('HOSPI').AsString + '''');
            lQuery.sql.add('            AND COST_UNT   = ''' + FieldByName('COST_UNT').AsString + '''');
            lQuery.sql.add('            AND BUD_CD     = ''' + FieldByName('BUD_CD').AsString + '''');
            lQuery.sql.add('            AND ACCT_CD    = ''' + FieldByName('ACCT_CD').AsString + '''');
            lQuery.sql.add('            AND BUD_SEQNO  = ' + IntToStr(FieldByName('BUD_SEQNO').AsInteger) + '');
            lQuery.sql.add('            AND SEQNO      = ' + IntToStr(FieldByName('SEQNO').AsInteger) + '');
            lQuery.ExecSQL;

            CDSet1.Delete;

            CDSet1.First;

            MessageDlg('삭제되었습니다', mtInformation, [mbOK], 0);

         except
            on E: Exception do
            begin
               llRc := rollback_work(lQuery);
               MessageDlgTimer('삭제중 에러가 발생했습니다.!!' + #13#10 + E.Message);
               lQuery.Destroy;
               Exit;
            end;
         end;
         llRc := commit_work(lQuery);
         lQuery.Destroy;
      end;
   end;

end;

procedure TGC5100S3.bbt_ExitClick(Sender: TObject);
var
   lQuery: TADOQuery;
   row: Integer;
begin
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;

   try
      CDSet1.First;
      try
         begin_work(lQuery);

         for row := 1 to CDSet1.RecordCount do
         begin
            lQuery.Close;
            lQuery.SQL.Clear;

            lQuery.sql.add('     UPDATE GCBGBGDT ');
            lQuery.sql.add('      	SET SEQNO      = ' + intTostr(row));
            lQuery.sql.add('      WHERE FIS_YR     = ''' + CDSet1.FieldByName('FIS_YR').AsString + '''');
            lQuery.sql.add('        AND HOSPI      = ''' + CDSet1.FieldByName('HOSPI').AsString + '''');
            lQuery.sql.add('        AND COST_UNT   = ''' + CDSet1.FieldByName('COST_UNT').AsString + '''');
            lQuery.sql.add('        AND BUD_CD     = ''' + CDSet1.FieldByName('BUD_CD').AsString + '''');
            lQuery.sql.add('        AND ACCT_CD    = ''' + CDSet1.FieldByName('ACCT_CD').AsString + '''');
            lQuery.sql.add('        AND BUD_SEQNO  = ' + IntToStr(CDSet1.FieldByName('BUD_SEQNO').AsInteger) + '');
            lQuery.sql.add('        AND COMMENTS   = ''' + CDSet1.FieldByName('COMMENTS').AsString + '''');

            lQuery.ExecSQL;
            CDSet1.Next;

         end;

         commit_work(lQuery);
      except
         on E: Exception do
         begin
            rollback_work(lQuery);
            lQuery.Free;
         end;
      end;

   finally
      lQuery.Free;

      Close;
   end;
end;

procedure TGC5100S3.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_RETURN) and (ActiveControl.ClassType = TDBGrid) then
      PostMessage(ActiveControl.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC5100S3.DS2DataChange(Sender: TObject; Field: TField);
begin
   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;
end;

procedure TGC5100S3.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if fc_Cdset_ChangeCount < 1 then
      Exit;

   case MessageDlg('수정된 사항을 저장하시겠습니까?',
      mtConfirmation, [mbYes] + [mbNo] + [mbCancel], 0) of
      mrYes: bbt_SaveClick(Sender);
      mrCancel:
         begin
            dbg_Detail.SetFocus;
            CanClose := False;
            Exit;
         end;
   end;
end;

procedure TGC5100S3.FormShow(Sender: TObject);
begin
   // 기획경영팀으로 로그인했지만 자기 부서자료인 경우 사용가능하도록..
   if s_DEPT_CD = gsPL then
      bbt_New.Visible := True                     //pos(s_DEPT_CD, sttxt_dept.Caption) > 0
   else
      bbt_New.Visible := True;

   pc_Select_pro(CDSet1, GC5100S.ed_YR.Text, GC5100S.CDSet1.FieldByName('HOSPI').AsString, GC5100S.CDSet1.FieldByName('COST_UNT').AsString,
      GC5100S.CDSet1.FieldByName('ACCT_CD').AsString, GC5100S.CDSet1.FieldByName('BUD_CD').AsString);

   if CDset1.RecordCount <= 0 then
      CDset1.Append;

   // 관리부서이고    자기부서 자료이면...
   if (s_DEPT_CD = gsPL) and (pos(s_DEPT_CD, sttxt_dept.Caption) > 0) then
   begin
      dbg_Detail.Color := clWindow;
      dbg_Control.Color := clWindow;
      dbg_Detail.ReadOnly := False;
      dbg_Control.ReadOnly := False;

      dbg_Detail.Options := dbg_Detail.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowSelection] + [dgAlwaysShowEditor];
      dbg_Control.Options := dbg_Control.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowSelection] + [dgAlwaysShowEditor];

      dbg_Control.SelectedIndex := 0;
      dbg_Control.Setfocus;
   end
      // 관리부서 이고 다른 부서 자료를 조회중이라면..
   else
      if (s_DEPT_CD = gsPL) and (pos(s_DEPT_CD, sttxt_dept.Caption) <= 0) then
   begin
      // 산출내역 수정불가
{
      // 치위생팀 산출내역을 직접입력 필요에 의하여 수정할수 있도록 요구함.
      dbg_Detail.Color := $00DADADA;
      dbg_Detail.ReadOnly := True;
      dbg_Detail.Options := dbg_Detail.Options + [dgRowSelect];
}
      // 조정내역 수정가능
      dbg_Detail.Color := clWindow;
      dbg_Detail.ReadOnly := False;
      dbg_Detail.Options := dbg_Detail.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowSelection] + [dgAlwaysShowEditor];
      dbg_Detail.SelectedIndex := 0;

      dbg_Control.Color := clWindow;
      dbg_Control.ReadOnly := False;
      dbg_Control.Options := dbg_Control.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowSelection] + [dgAlwaysShowEditor];

      dbg_Control.SelectedIndex := 0;
      dbg_Control.Setfocus;
   end
   else
   begin
      // 산출내역 수정가능
      dbg_Detail.Color := clWindow;
      dbg_Detail.Options := dbg_Detail.Options - [dgRowSelect] + [dgEditing] + [dgAlwaysShowSelection] + [dgAlwaysShowEditor];
      dbg_Detail.ReadOnly := False;

      // 조정내역 수정불가
      dbg_Control.Color := $00DADADA;
      dbg_Control.ReadOnly := True;
      dbg_Control.Options := dbg_Control.Options + [dgRowSelect];

      dbg_Detail.SelectedIndex := 0;
      dbg_Detail.Setfocus;
   end;

end;

procedure TGC5100S3.CDset1AfterEdit(DataSet: TDataSet);
begin
   with CDSET1 do
   begin
      if FieldByName('RECORD_TYPE').AsString <> 'I' then
         FieldByName('RECORD_TYPE').AsString := 'E';
   end;
end;

procedure TGC5100S3.CDset1AfterOpen(DataSet: TDataSet);
begin
   bbt_Delete.Enabled := not (CDSet1.Eof);
end;

procedure TGC5100S3.CDset1BeforeInsert(DataSet: TDataSet);
begin
   // 예산부서에서는 신규입력은 불가능, 해당내역에 대한 조정내역만 수정할 수 있다.
   if not bbt_New.Visible then
      Abort;
end;

procedure TGC5100S3.CDset1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('SEQNO').AsInteger := CDSet1.RecordCount + 1;
   CDSet1.FieldByName('RECORD_TYPE').AsString := 'I';
   CDSet1.FieldByName('FIS_YR').AsString := GC5100S.CDSet1.FieldByName('FIS_YR').AsString;
   CDSet1.FieldByName('HOSPI').AsString := GC5100S.CDSet1.FieldByName('HOSPI').AsString;
   CDSet1.FieldByName('COST_UNT').AsString := GC5100S.CDSet1.FieldByName('COST_UNT').AsString;
   CDSet1.FieldByName('ACCT_CD').AsString := GC5100S.CDSet1.FieldByName('ACCT_CD').AsString;
   CDSet1.FieldByName('BUD_CD').AsString := GC5100S.CDSet1.FieldByName('BUD_CD').AsString;
   CDSet1.FieldByName('BUD_SEQNO').AsString := GC5100S.CDSet1.FieldByName('BUD_SEQNO').AsString;
end;

procedure TGC5100S3.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5100S3.FormDestroy(Sender: TObject);
begin
   GC5100S3 := nil;
end;

procedure TGC5100S3.BitBtn1Click(Sender: TObject);
var
   Contents: string;
begin
   try
      try
         if ne_Value.Value = 0 then
            BitBtn2.Click;
      except
      end;

      Contents := StringReplace(Trim(m_Expression.Lines.Text), #13#10, ' ', [rfReplaceAll]);
      if not (CDset1.State in [dsEdit, dsInsert]) then
         CDset1.Edit;
      case pl_Calculator.Tag of
         1:
            begin
               CDset1.FieldByName('COMMENTS_T').asString := Contents;
               CDset1.FieldByName('REQ_MONY_T').AsCurrency := ne_Value.Value;
               dbg_Control.SelectedIndex := dbg_Control.SelectedIndex + 1;
               dbg_Control.SetFocus;
            end;
         2:
            begin
               CDset1.FieldByName('COMMENTS').asString := Contents;
               CDset1.FieldByName('REQ_MONY').AsCurrency := ne_Value.Value;
               dbg_Detail.SelectedIndex := dbg_Detail.SelectedIndex + 1;
               dbg_Detail.SetFocus;
            end;
      end;
   finally
      pl_Calculator.Tag := 0;
      pl_Calculator.Visible := False;
   end;
end;

procedure TGC5100S3.dbg_ControlEditButtonClick(Sender: TObject);
begin
   pl_Calculator.Tag := 1;

   pl_Calculator.Visible := True;
   ne_Value.Value := CDset1.FieldByName('REQ_MONY_T').AsFloat;
   m_Expression.Text := CDset1.FieldByName('COMMENTS_T').asString;
   m_Expression.SetFocus;
end;

procedure TGC5100S3.dbg_DetailEditButtonClick(Sender: TObject);
begin
   pl_Calculator.Tag := 2;

   pl_Calculator.Visible := True;
   ne_Value.Value := CDset1.FieldByName('REQ_MONY').AsFloat;
   m_Expression.Text := CDset1.FieldByName('COMMENTS').asString;
   m_Expression.SetFocus;
end;

procedure TGC5100S3.m_ExpressionKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
   begin
      BitBtn2.Click;
   end;
end;

procedure TGC5100S3.BitBtn2Click(Sender: TObject);
var
   ls_expr: string;
   iQuery: TADOQuery;
begin

   ls_expr := m_expression.Lines.Text;

   ls_expr := getExpression(ls_expr);

   iQuery := TADOQuery.Create(Self);
   try
      try
         iQuery.Connection := GC7DMS.ADOConnection1;
         iQuery.Close;
         iQuery.SQL.Clear;
         iQuery.SQL.Text := 'SELECT ' + ls_expr + ' as Value ';
         iQuery.Open;

         ne_Value.Value := Round(iQuery.FieldByName('Value').AsCurrency / 1000);
         BitBtn1.SetFocus;
      except
         MessageDlgTimer('수식 : "' + ls_expr + '"를 자동계산할 수 없습니다.');
         ne_Value.Value := 0;
         ne_Value.SetFocus;
      end;
   finally
      iQuery.Close;
      iQuery.Free;
   end;

end;

procedure TGC5100S3.BitBtn3Click(Sender: TObject);
begin
   if s_DEPT_CD <> gsPL then
   begin
      MessageDlg('조정내역을 수정하실 수 없습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;

   try
      with CDSet1 do
      begin
         First;
         while not EOF do
         begin
            Edit;
            FieldByName('COMMENTS_T').AsString := FieldByName('COMMENTS').AsString;
            FieldByName('CHG_RSN_T').AsString := FieldByName('CHG_RSN').AsString;
            FieldByName('REQ_MONY_T').AsString := FieldByName('REQ_MONY').AsString;
            Next;
         end;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

end.
