unit GB3810T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, ComCtrls, Db, DBClient,
   Spin, ADODB, Excels;

type
   TGB3810S = class(TForm)
      Panel1: TPanel;
      bbt_Preview: TBitBtn;
      bbt_Print: TBitBtn;
      DBGEH_Hak: TDBGridEH;
      Panel2: TPanel;
      gbx_Sup_YM: TGroupBox;
      lb_Lnd_Dt: TLabel;
      gbx_Id: TGroupBox;
      lb_Id: TLabel;
      ed_Id: TEdit;
      bbt_Query: TBitBtn;
      rg_Find_Condition: TRadioGroup;
      DS1: TDataSource;
      sped_Year: TSpinEdit;
      bbt_Insert: TBitBtn;
      bbt_Delete: TBitBtn;
      bbt_Save: TBitBtn;
      bbt_Exit: TBitBtn;
      gbx_Nm: TGroupBox;
      Label1: TLabel;
      ed_Nm: TEdit;
      chk_Year: TCheckBox;
      Memo1: TMemo;
      CDSet1: TADOQuery;
      CDSet1Ca_Sum: TFloatField;
      CDSet1Lu_JobNm: TStringField;
      CDSet1Lu_JikNm: TStringField;
      StatusBar1: TStatusBar;
      CDSet1ID: TStringField;
      CDSet1GB: TStringField;
      CDSet1CH_NM: TStringField;
      CDSet1CH_YM: TStringField;
      CDSet1CH_AMT1: TBCDField;
      CDSet1CH_AMT2: TBCDField;
      CDSet1CH_AMT3: TBCDField;
      CDSet1CH_AMT4: TBCDField;
      CDSet1CH_AMT5: TBCDField;
      CDSet1CH_AMT6: TBCDField;
      CDSet1EDIT_DT: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1NM: TStringField;
      CDSet1JOBTYPE_CD: TStringField;
      CDSet1POSRK_CD: TStringField;
      CDSet1SCHOOL_CD: TStringField;
      CDSet1CH_SSN: TStringField;
      BitBtn1: TBitBtn;
      AdvExcel1: TAdvExcel;
      ADOQuery1: TADOQuery;
      procedure CDSet1CalcFields(DataSet: TDataSet);
      procedure bbt_QueryClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure rg_Find_ConditionClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_InsertClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1IDChange(Sender: TField);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure bbt_ExitClick(Sender: TObject);
      procedure DBGEH_HakKeyPress(Sender: TObject; var Key: Char);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure DBGEH_HakTitleClick(Column: TColumnEH);
      procedure sped_YearKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_PrintClick(Sender: TObject);
      procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGEH_HakColEnter(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure DBGEH_HakColExit(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
   private
      { Private declarations }
      iResult: string;
   public
      { Public declarations }
   end;

var
   GB3810S: TGB3810S;

implementation

uses GBDMT, mUtils, GASPLHT, PCLASS2, GB3810B;

{$R *.DFM}

procedure TGB3810S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value;
   GBDMS.CDSet_Sysdate.Active := False;
   if GBDMS.Lockup_Query.Active = False then
      GBDMS.Lockup_Query.Active := True;
end;

procedure TGB3810S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB3810S := nil;
   Action := caFree;
end;

procedure TGB3810S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
   iResult: string;
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes:
               begin
                  if CDSet1.State in [DsInsert] then
                     iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBHAKMTT')
                  else if CDSet1.State in [DsEdit] then
                     iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GBHAKMTT');
                  if iResult = 'OK' then
                     CDSet1.Post;
               end;
            mrCancel: CanClose := False;
         end;
   if GBDMS.Lockup_Query.Active = True then
      GBDMS.Lockup_Query.Active := False;
end;

procedure TGB3810S.bbt_QueryClick(Sender: TObject);
begin
   if (rg_Find_Condition.ItemIndex = 3) and (Length(ed_id.Text) < 7) then
   begin
      ShowMessage('개인번호를 정확히 입력하여 주십시요!');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
      exit;
   end;

   try
      //#+----------------------------------------------------------------------------+
      //#|      RPC Name        : gba_sel_GBHAKMTT3810                                |
      //#|      Description     : 학비보조 테이블과 급여기본정보 테이블 조인하여 조회 |
      //#|                        (GB2570B에서 필요함)                                |
      //#|      Relational Table: GBHAKMTT, GBMOSALT                                  |
      //#+----------------------------------------------------------------------------+
      with CDSet1 do
      begin
         memo1.Text := '';
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         Sql.Clear;
         Sql.Add('  SELECT         A.*    ,         ');
         Sql.Add('                 /*성명*/                B.NM            NM,         ');
         Sql.Add('                 /*직종코드*/            B.JOBTYPE_CD    JOBTYPE_CD, ');
         Sql.Add('                 /*직급코드*/            B.POSRK_CD      POSRK_CD    ');
         {               Sql.Add('  SELECT         /*개인번호*/            A.ID            ID,         ');
                        Sql.Add('                 /*성명*/                B.NM            NM,         ');
                        Sql.Add('                 /*직종코드*/            B.JOBTYPE_CD    JOBTYPE_CD, ');
                        Sql.Add('                 /*직급코드*/            B.POSRK_CD      POSRK_CD,   ');
                        Sql.Add('                 /*중고대학구분*/        A.GB            GB,         ');
                        Sql.Add('                 /*자녀성명*/            A.CH_NM         CH_NM,      ');
                        Sql.Add('                 /*보조년월*/            A.CH_YM         CH_YM,      ');
                        Sql.Add('                 /*입학금*/              A.CH_AMT1       CH_AMT1,    ');
                        Sql.Add('                 /*수업료*/              A.CH_AMT2       CH_AMT2,    ');
                        Sql.Add('                 /*육성회비*/            A.CH_AMT3       CH_AMT3,    ');
                        Sql.Add('                 /*입학축하금*/          A.CH_AMT4       CH_AMT4,    ');
                        Sql.Add('                 /*기타*/                A.CH_AMT5       CH_AMT5,    ');
                        Sql.Add('                 /*기타*/                A.CH_AMT6       CH_AMT6,    ');
                        Sql.Add('                 /*수정일자*/            A.EDIT_DT       EDIT_DT,    ');
                        Sql.Add('                 /*수정자번호*/          A.EDIT_ID       EDIT_ID     ');
         }
         Sql.Add('    FROM GBHAKMTT A, GBSALBCT B                                      ');
         Sql.Add('   WHERE A.ID = B.ID                                                 ');
         if chk_Year.Checked = True then
            Sql.Add('     AND A.CH_YM LIKE ISNULL(' + '''' + TRIM(sped_Year.Text) + ''',A.CH_YM)||''%''  ');
         if rg_Find_Condition.ItemIndex = 1 then
            Sql.Add('     AND A.GB       = ISNULL(''1'',A.GB)    ')
         else if rg_Find_Condition.ItemIndex = 2 then
            Sql.Add('     AND A.GB       = ISNULL(''2'',A.GB)    ');
         if (rg_Find_Condition.ItemIndex = 3) and (Trim(ed_ID.Text) <> '') then
            Sql.Add('     AND A.ID       = ISNULL(' + '''' + Trim(ed_ID.Text) + ''',A.ID)    ');
         if (rg_Find_Condition.ItemIndex = 4) and (Trim(ed_Nm.Text) <> '') then
            Sql.Add('     AND B.NM       = ISNULL(' + '''' + Trim(ed_Nm.Text) + ''',B.NM)    ');
         Memo1.text := Sql.Text;
         Open;
      end;
      if CDSet1.RecordCount < 1 then
      begin
         ShowMessage('해당 자료가 없습니다');
         DBGEH_HAK.EditorMode := False;

         bbt_Preview.Enabled := False;
         bbt_Print.Enabled := False;
         bbt_Delete.Enabled := False;
         bbt_Save.Enabled := False;
      end
      else
      begin
         DBGEH_HAK.EditorMode := True;
         bbt_Preview.Enabled := True;
         bbt_Print.Enabled := True;
         bbt_Delete.Enabled := True;
         bbt_Save.Enabled := True;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB3810S.bbt_InsertClick(Sender: TObject);
begin
   if CDSet1.Active = False then
   begin
      ShowMessage('먼저 조회를 하시기 바랍니다.');
      Exit;
   end;
   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;

   CDSet1.Append;
   DBGEH_HAK.EditorMode := True;
   DBGEH_HAK.SelectedField := CDSet1ID;
   DBGEH_HAK.SetFocus;
end;

procedure TGB3810S.bbt_SaveClick(Sender: TObject);
begin
   case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
         begin
            if CDSet1.State in [DsEdit, DsInsert] then
               CDSet1.Post;
         end;
      mrNo: CDSet1.Cancel
   end;
end;

procedure TGB3810S.bbt_DeleteClick(Sender: TObject);
var
   iResult: string;
begin
   if (CDSet1.RecordCount = 0) and (Length(CDSet1ID.AsString) = 0) then
   begin
      ShowMessage('삭제할 자료가 없습니다!');
      exit;
   end;

   if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBHAKMTT');
      if iResult = 'OK' then
         CDSet1.Delete;

      if CDSet1.RecordCount < 1 then
      begin
         CDSet1.Active := False;
         bbt_Delete.Enabled := False;
         bbt_Save.Enabled := False;
      end;
   end;
end;

procedure TGB3810S.bbt_ExitClick(Sender: TObject);
begin
   GB3810S.Close;
end;

procedure TGB3810S.rg_Find_ConditionClick(Sender: TObject);
begin
   {개인번호}
   if rg_Find_Condition.ItemIndex = 3 then
   begin
      gbx_Nm.Visible := False;
      gbx_Id.Visible := True;
      ed_Id.SetFocus;
   end
      {성명}
   else if rg_Find_Condition.ItemIndex = 4 then
   begin
      gbx_Id.Visible := False;
      gbx_Nm.Visible := True;
      ed_Nm.SetFocus;
   end
      {그외}
   else
   begin
      gbx_Nm.Visible := False;
      gbx_Id.Visible := False;
   end;
end;

procedure TGB3810S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGB3810S.ed_NmKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGB3810S.sped_YearKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGB3810S.DBGEH_HakKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      DBGEH_HAK.EditorMode := True;
      SendMessage(DBGEH_HAK.Handle, WM_KEYDOWN, VK_TAB, 0);
   end;
end;

procedure TGB3810S.DBGEH_HakTitleClick(Column: TColumnEH);
begin
   {calculated된 column은 정렬이 안된다.}
   if not (Column.Field.Calculated or Column.Field.Lookup) then
   begin
      CDSet1.IndexName := Column.Field.FieldName;
      DBGEH_HAK.ShowHint := False;
   end
   else
   begin
      DBGEH_HAK.ShowHint := True;
      DBGEH_HAK.Hint := '정렬이 안됩니다.';
   end;
end;

procedure TGB3810S.CDSet1IDChange(Sender: TField);
begin
   Screen.Cursor := crSqlWait;
   GBDMS.CDSet_Comm_Open_Procedure(Trim(CDSet1ID.Value));
   Screen.Cursor := crArrow;

   if GBDMS.CDSet_Comm.RecordCount < 1 then {급여마스터에 해당직원이 없다면}
   begin
      ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
      Abort;
      Exit;
   end
   else {급여마스터에 해당 직원이 있을 경우}
   begin
      CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
      CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
      CDSet1POSRK_CD.Value := GBDMS.CDSet_CommPOSRK_CD.Value;
   end;
end;

procedure TGB3810S.CDSet1CalcFields(DataSet: TDataSet);
begin
   //if DataSet.State  In [DsEdit,DsInsert] then
   //begin
   with DataSet do
   begin
      {
           if FieldByName('CH_AMT1').Value = 0 then
                FieldByName('CH_AMT1').Value := 0;
           if FieldByName('CH_AMT2').Value = 0 then
                FieldByName('CH_AMT2').Value := 0;
           if FieldByName('CH_AMT3').Value = 0 then
                FieldByName('CH_AMT3').Value := 0;
           if FieldByName('CH_AMT4').Value = 0 then
                FieldByName('CH_AMT4').Value := 0;
           if FieldByName('CH_AMT5').Value = 0 then
                FieldByName('CH_AMT5').Value := 0;
           if FieldByName('CH_AMT6').Value = 0 then
                FieldByName('CH_AMT6').Value := 0;
      }
      FieldByName('Ca_Sum').Value := ((FieldByName('CH_AMT1').Value +
         FieldByName('CH_AMT2').Value +
         FieldByName('CH_AMT3').Value +
         FieldByName('CH_AMT5').Value) +
         FieldByName('CH_AMT4').Value);
   end;
   //end;
end;

procedure TGB3810S.CDSet1NewRecord(DataSet: TDataSet);
begin
   DBGEH_HAK.SelectedIndex := 0;
end;

procedure TGB3810S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if Length(CDSet1.FieldByName('ID').AsString) < 5 then
   begin
      ShowMessage('개인번호를 정확히 입력하여 주십시요!');
      DBGEH_HAK.SelectedIndex := 1;
      if DBGEH_HAK.EditorMode = False then
      begin
         DBGEH_HAK.EditorMode := True;
      end;
      abort;
      exit;
   end;

   if not ((CDSet1.FieldByName('GB').AsString = '1') or
      (CDSet1.FieldByName('GB').AsString = '2')) then
   begin
      ShowMessage('구분을 ''1''(중고) 또는 ''2''(대학)로 입력하여 주십시요!');
      DBGEH_HAK.SelectedIndex := 5;
      if DBGEH_HAK.EditorMode = False then
      begin
         DBGEH_HAK.EditorMode := True;
      end;
      abort;
      exit;
   end;

   if Length(CDSet1.FieldByName('CH_NM').AsString) = 0 then
   begin
      ShowMessage('자녀성명을 입력하여 주십시요!');
      DBGEH_HAK.SelectedIndex := 6;
      if DBGEH_HAK.EditorMode = False then
      begin
         DBGEH_HAK.EditorMode := True;
      end;
      abort;
      exit;
   end;

   if Length(CDSet1.FieldByName('CH_NM').AsString) > 10 then
   begin
      ShowMessage('자녀성명이 너무 깁니다!(영문10자 이하)');
      DBGEH_HAK.SelectedIndex := 6;
      if DBGEH_HAK.EditorMode = False then
      begin
         DBGEH_HAK.EditorMode := True;
      end;
      abort;
      exit;
   end;

   if Length(CDSet1.FieldByName('CH_YM').AsString) < 6 then
   begin
      ShowMessage('학비조보년월을 제대로 입력하여 주십시요!');
      DBGEH_HAK.SelectedIndex := 7;
      if DBGEH_HAK.EditorMode = False then
      begin
         DBGEH_HAK.EditorMode := True;
      end;
      abort;
      exit;
   end;

   GBDMS.CDSet_Sysdate.Active := True;
   CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
   GBDMS.CDSet_Sysdate.Active := False;
   if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBHAKMTT')
   else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GBHAKMTT');
   if iResult <> 'OK' then
      CDSet1.Cancel;
end;

procedure TGB3810S.bbt_PrintClick(Sender: TObject);
var
   CH_YM, GB, ID, NM: string;
begin
   if (rg_Find_Condition.ItemIndex = 4) and (Length(ed_id.Text) < 7) then
   begin
      ShowMessage('개인번호를 정확히 입력하여 주십시요!');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
      exit;
   end;

   GB3810R := TGB3810R.Create(Application);
   GB3810R.QuickRep1.PreviewInitialState := wsMaximized;
   with GB3810R do
   begin
      CH_YM := '';
      GB := '';
      ID := '';
      NM := '';
      if chk_Year.Checked = True then
         CH_YM := sped_Year.Text;
      case rg_Find_Condition.ItemIndex of
         1: GB := '1'; {중고학비}
         2: GB := '2'; {대학학비}
         3: ID := ed_ID.Text; {개인번호}
         4: NM := ed_Nm.Text; {성명}
      end;
      {#+----------------------------------------------------------------------------+
      #|      RPC Name        : gba_sel_GBHAKMTT3810                                |
      #|      Description     : 학비보조 테이블과 급여기본정보 테이블 조인하여 조회 |
      #|                        (GB2570B에서 필요함)                                |
      #|      Relational Table: GBHAKMTT, GBMOSALT                                  |
      #+----------------------------------------------------------------------------+}
      try
         GASPLHS := TGASPLHS.Create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;

         with CDSet1 do
         begin
            Sql.Clear;
            Sql.Add('  SELECT    /*개인번호*/            A.ID            ID,         ');
            Sql.Add('            /*성명*/                B.NM            NM,         ');
            Sql.Add('            /*직종코드*/            B.JOBTYPE_CD    JOBTYPE_CD, ');
            Sql.Add('            /*직급코드*/            B.POSRK_CD      POSRK_CD,   ');
            Sql.Add('            /*중고대학구분*/        A.GB            GB,         ');
            Sql.Add('            /*자녀성명*/            A.CH_NM         CH_NM,      ');
            Sql.Add('            /*보조년월*/            A.CH_YM         CH_YM,      ');
            Sql.Add('            /*입학금*/              A.CH_AMT1       CH_AMT1,    ');
            Sql.Add('            /*수업료*/              A.CH_AMT2       CH_AMT2,    ');
            Sql.Add('            /*육성회비*/            A.CH_AMT3       CH_AMT3,    ');
            Sql.Add('            /*입학축하금*/          A.CH_AMT4       CH_AMT4,    ');
            Sql.Add('            /*기타*/                A.CH_AMT5       CH_AMT5,    ');
            Sql.Add('            /*수정일자*/            A.EDIT_DT       EDIT_DT,    ');
            Sql.Add('            /*수정자번호*/          A.EDIT_ID       EDIT_ID     ');
            Sql.Add('    FROM GBHAKMTT A, GBSALBCT B                                 ');
            Sql.Add('   WHERE A.ID = B.ID                                            ');
            if Trim(CH_YM) <> '' then
               Sql.Add('     AND A.CH_YM LIKE ISNULL(' + '''' + Trim(CH_YM) + ''',A.CH_YM)||''%''  ');
            if Trim(NM) <> '' then
               Sql.Add('     AND B.NM LIKE ISNULL(' + '''' + Trim(NM) + ''',B.NM)||''%''       ');
            if Trim(GB) <> '' then
               Sql.Add('     AND A.GB       = ISNULL(' + '''' + Trim(GB) + ''',A.GB)           ');
            if Trim(ID) <> '' then
               Sql.Add('     AND A.ID       = ISNULL(' + '''' + Trim(ID) + ''',A.ID)           ');
            Sql.Add('   ORDER BY ID,GB,CH_NM,CH_YM                                   ');
            Open;
         end;
      finally
         GASPLHS.Hide;
         GASPLHS.Free;
      end;
      if CDSet1.RecordCount < 1 then
      begin
         ShowMessage('자료가 없습니다.');
         Exit;
      end;
   end;

   GBDMS.CDSet_Sysdate.Active := True;
   GB3810R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GBDMS.CDSet_Sysdate.Active := False;

   if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
      GB3810R.QuickRep1.Preview
   else
      GB3810R.QuickRep1.Print;

   GB3810R.Close;
end;

procedure TGB3810S.DBGEH_HakColEnter(Sender: TObject);
begin
   if DBGEH_Hak.Col = 4 then
      StatusBar1.Panels[0].Text := '구분을 ''1''(중고) 또는 ''2''(대학)로 입력하여 주십시요!'
   else
      StatusBar1.Panels[0].Text := '';
end;

procedure TGB3810S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB3810S.DBGEH_HakColExit(Sender: TObject);
begin
   if (DBGEH_Hak.Col >= 9) and (DBGEH_Hak.Col <= 13) then
   begin
      if CDSet1.State in [DsInsert, DsEdit] then
      begin
         if Trim(CDSet1.FieldByName('CH_AMT1').AsString) = '' then
            CDSet1.FieldByName('CH_AMT1').Value := 0;
         if Trim(CDSet1.FieldByName('CH_AMT2').AsString) = '' then
            CDSet1.FieldByName('CH_AMT2').Value := 0;
         if Trim(CDSet1.FieldByName('CH_AMT3').AsString) = '' then
            CDSet1.FieldByName('CH_AMT3').Value := 0;
         if Trim(CDSet1.FieldByName('CH_AMT4').AsString) = '' then
            CDSet1.FieldByName('CH_AMT4').Value := 0;
         if Trim(CDSet1.FieldByName('CH_AMT5').AsString) = '' then
            CDSet1.FieldByName('CH_AMT5').Value := 0;
         if Trim(CDSet1.FieldByName('CH_AMT6').AsString) = '' then
            CDSet1.FieldByName('CH_AMT6').Value := 0;
         CDSet1.FieldByName('Ca_Sum').Value := ((CDSet1.FieldByName('CH_AMT1').Value +
            CDSet1.FieldByName('CH_AMT2').Value +
            CDSet1.FieldByName('CH_AMT3').Value +
            CDSet1.FieldByName('CH_AMT5').Value)) +
            CDSet1.FieldByName('CH_AMT4').Value;
      end;
   end
   else if DBGEH_Hak.Col = 6 then
   begin
      if CDSet1.State in [DsInsert, DsEdit] then
      begin
         if Trim(CDSet1.FieldByName('CH_NM').AsString) <> '' then
         begin
            with ADOQuery1 do
            begin
               Sql.Clear;
               Sql.Add('SELECT * FROM GAFAMLYT ');
               Sql.Add('WHERE ID = ' + '''' + Trim(CDSet1.FieldByName('ID').AsString) + ''' ');
               Sql.Add('  AND FAMLY_NM = ' + '''' + Trim(CDSet1.FieldByName('CH_NM').AsString) + ''' ');
               Open;
               if RecordCount > 0 then
                  CDSet1.FieldByName('CH_SSN').AsString := Trim(ADOQuery1.FieldByName('SSN').AsString)
               else
               begin
                  ShowMessage('등록되지 않은 가족입니다. 확인하시기 바랍니다.');
               end;
            end;
         end;
      end;
   end;
end;

procedure TGB3810S.BitBtn1Click(Sender: TObject);
var
   i: LongInt;
   iRow, iCol: integer;
   Cnt: Integer;
   sDate, gJobtype: string;
begin
   with CDSet1 do
   begin
      if Active = False then
      begin
         Showmessage('먼저 조회 후 처리 하시기 바랍니다. ');
         Exit;
      end;
      CDSToExcel(CDSet1);
   end;
   Exit;

   AdvExcel1.Connect;
   if not AdvExcel1.Connected then
   begin
      MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
      Exit;
   end;

   try
      Screen.Cursor := crHourGlass;
      Application.ProcessMessages;

      AdvExcel1.StartTable;
      with CDSet1 do
      begin
         if Active = False then
         begin
            Showmessage('먼저 조회 후 처리 하시기 바랍니다. ');
            Exit;
         end;
         CDSToExcel(CDSet1);
         First;
         DisableControls;
         iRow := 1;
         Cnt := 1;

         for iCol := 0 to FieldCount - 1 do
         begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
            if (Fields[iCol].tag = 1) then
            begin
               // Title
               AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
               Inc(Cnt);
            end;
         end;
         iRow := 2;

         First;
         while not EOF do
         begin
            Cnt := 1;
            for iCol := 0 to FieldCount - 1 do
            begin
               if (Fields[iCol].tag = 0) then
               begin
                  Continue;
               end;

               if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                  AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
               else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                  AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,
                     7, 7))
               else
                  AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

               Inc(Cnt);

            end;
            Next;
            iRow := iRow + 1; //다음 row로 이동
         end;
      end;
   finally
      AdvExcel1.EndTable;
      AdvExcel1.Disconnect;
      Screen.Cursor := crDefault;
   end;
end;

end.

