unit GB9700T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Mask, ComCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Spin,
   Db, DBClient, DBGrids, ADODB, BaseGrid, AdvGrid, DBSumLst;

type
   TGB9700S = class(TForm)
      Panel: TPanel;
      bbt_Query: TBitBtn;
      DS1: TDataSource;
      DBGridEH1: TDBGridEH;
      Panel1: TPanel;
      rg_Find_Condition: TRadioGroup;
      gbx_Id: TGroupBox;
      lb_Id: TLabel;
      ed_Id: TEdit;
      gbx_Nm: TGroupBox;
      Label2: TLabel;
      ed_Nm: TEdit;
      gbx_Week: TGroupBox;
      Label4: TLabel;
      bbt_Preview: TBitBtn;
      bbt_Print: TBitBtn;
      DS_KJO: TDataSource;
      Svdlg_File: TSaveDialog;
      Label1: TLabel;
      sped_Year: TSpinEdit;
      Label3: TLabel;
      StatusBar1: TStatusBar;
      CDSet1: TADOQuery;
      CDSet1Lu_CostUntNm: TStringField;
      CDSet1Lu_KjoNm: TStringField;
      CDSet_KJO: TADOQuery;
      CDSet_KJOITM_LAR_CD: TStringField;
      CDSet_KJOITM_SMA_CD: TStringField;
      CDSet_KJOITM_MN: TFloatField;
      CDSet_KJOITM_OLDMN: TFloatField;
      CDSet_KJOITM_NM: TStringField;
      CDSet_KJOEDIT_DT: TStringField;
      CDSet_KJOEDIT_ID: TStringField;
      Memo1: TMemo;
      CDSet1ID: TStringField;
      CDSet1KJO_WEEK: TStringField;
      CDSet1KJO_CD: TStringField;
      CDSet1KJO_MONY: TBCDField;
      CDSet1GENAFF_CHK: TStringField;
      CDSet1BOKJI_CHK: TStringField;
      CDSet1COST_UNT_CD: TStringField;
      CDSet1PY_BOOK_1: TStringField;
      CDSet1PHONE: TStringField;
      CDSet1REM: TStringField;
      CDSet1EDIT_DT: TStringField;
      CDSet1EDIT_ID: TStringField;
      CDSet1WEEK_SEQ: TIntegerField;
      CDSet1NM: TStringField;
      stgd_Data: TAdvStringGrid;
      DateTimePicker1: TDateTimePicker;
      DateTimePicker2: TDateTimePicker;
      Label5: TLabel;
      SpeedButton1: TSpeedButton;
      CDSet1GW_STEP: TStringField;
      CDSet1GW_DOCID: TStringField;
    CDSet1REMARK: TStringField;
    CDSet1SSN: TStringField;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1KOR_NM: TStringField;
    DBSL_Result: TDBSumList;
    Label6: TLabel;
    lb_Tot_Sum: TLabel;
    bbt_Exit: TBitBtn;
    spbt_SaveFile: TSpeedButton;
    bbt_Insert: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    Bevel1: TBevel;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_QueryClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_IdExit(Sender: TObject);
      procedure bbt_InsertClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure DBGridEH1TitleClick(Column: TColumnEH);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormShow(Sender: TObject);
      procedure CDSet1IDChange(Sender: TField);
      procedure ed_IdChange(Sender: TObject);
      procedure ed_NmChange(Sender: TObject);
      procedure rg_Find_ConditionClick(Sender: TObject);
      procedure CDSet1KJO_CDChange(Sender: TField);
      procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
      procedure CDSet1KJO_WEEKChange(Sender: TField);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure spbt_SaveFileClick(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure SpeedButton1Click(Sender: TObject);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
   private
      { Private declarations }
  //    sEnd_Yn : String; {종료자 포함여부를 묻기위한 변수}
      SeqCaption, SeqName, iResult: string; {출력순서를 받기위한 변수}
      function Insert_GBKJFEET_Data(ID: string;
         KJO_WEEK: string;
         KJO_CD: string;
         KJO_MONY: Double;
         COST_UNT_CD: string;
         PY_BOOK_1: string;
         REM: string;
         WEEK_SEQ: string): Integer;
      function Update_GBKJFEET_Data(ID: string;
         KJO_WEEK: string;
         KJO_CD: string;
         KJO_MONY: Double;
         COST_UNT_CD: string;
         PY_BOOK_1: string;
         REM: string;
         WEEK_SEQ: string): Integer;

      function Insert_Bool_Check_Value(ID, KJO_WEEK: string): Integer;

   public
      { Public declarations }
   end;

var
   GB9700S: TGB9700S;

implementation

uses GBDMT, mUtils, GASPLHT, PCLASS2, GB9700B, GB2570B;

{$R *.DFM}

procedure TGB9700S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   DateTimePicker1.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   DateTimePicker2.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
   GBDMS.CDSet_Sysdate.Active := False;
   if GBDMS.CDSet_Kjo.Active = False then
      GBDMS.CDSet_Kjo.Active := True;
   if GBDMS.Lockup_Query.Active = False then
      GBDMS.Lockup_Query.Active := True;
end;

procedure TGB9700S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes:
               begin
                  Post;
               end;
            mrCancel: CanClose := False;
         end;
end;

procedure TGB9700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9700S := nil;
   Action := caFree;
end;

procedure TGB9700S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   GB9700S.Close;
end;

procedure TGB9700S.rg_Find_ConditionClick(Sender: TObject);
begin
   SpeedButton1.Enabled := False;
   case rg_Find_Condition.ItemIndex of
      0:
         begin {개인번호}
            gbx_Id.Visible := True;
            gbx_Nm.Visible := False;
            gbx_Week.Visible := False;
            ed_Id.SetFocus;
            ed_Id.SelectAll;
         end;
      1:
         begin {성명}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := True;
            gbx_Week.Visible := False;
            ed_Nm.SetFocus;
            ed_Nm.SelectAll;
         end;
      2:
         begin {경조연월주}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := False;
            gbx_Week.Visible := True;
            SpeedButton1.Enabled := True;
         end;
      3:
         begin {경조연월주}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := False;
            gbx_Week.Visible := True;
            SpeedButton1.Enabled := True;
         end;
      4:
         begin {전체선택}
            gbx_Id.Visible := False;
            gbx_Nm.Visible := False;
            gbx_Week.Visible := False;
         end;
   end;
end;

procedure TGB9700S.ed_IdChange(Sender: TObject);
begin
   ed_Nm.Clear;
end;

procedure TGB9700S.ed_IdExit(Sender: TObject);
begin
   if (Length(ed_Id.Text) > 0) and (Length(ed_Id.Text) < 7) then
   begin
      MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      ed_Id.SetFocus;
   end;
end;

procedure TGB9700S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      if Length(ed_Id.Text) = 5 then
         bbt_QueryClick(Sender);
end;

procedure TGB9700S.ed_NmChange(Sender: TObject);
begin
   ed_Id.Clear;
end;

procedure TGB9700S.ed_NmKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      bbt_QueryClick(Sender);
end;

procedure TGB9700S.bbt_QueryClick(Sender: TObject);
var
   s_wf, s_wt: string;
begin
   if (rg_Find_Condition.ItemIndex = 0) and
      (Length(ed_Id.Text) < 5) then
   begin
      ShowMessage('개인번호를 정확히 입력하십시요!');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
      exit;
   end;

   if (rg_Find_Condition.ItemIndex = 1) and (Length(ed_NM.Text) = 0) then
   begin
      ShowMessage('성명을 입력하십시요!');
      ed_NM.SelectAll;
      ed_NM.SetFocus;
      exit;
   end;
   try
      //#+----------------------------------------------------------------------------+
      //#|      RPC Name        : gba_sel_GBKJFEET9700                                |
      //#|      Description     : 경조비테이블을 조회한다.                            |
      //#|      Relational Table: GBKJFEET                                            |
      //#+----------------------------------------------------------------------------+
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      with CDSet1 do
      begin
         Memo1.Lines.Add('');
         Sql.Clear;
         Sql.Add('  SELECT  A.* , ');
         Sql.Add('          /* 성명           */ B.NM              NM,                                             ');
         Sql.Add('                               SUBSTRING(B.SSN,1,6) + ''-'' + SUBSTRING(B.SSN,7,7)   SSN,        ');
         Sql.Add('                               B.PY_BNK_CD1 PY_BNK_CD1,                                          ');
         Sql.Add('                               C.KOR_NM          KOR_NM                                          ');
         (*
                        Sql.Add('  SELECT  /* 개인번호       */ A.ID              ID         ,  ');
                        Sql.Add('          /* 성명           */ B.NM              NM         ,  ');
                        Sql.Add('          /* 경조연월주     */ A.KJO_WEEK        KJO_WEEK   ,  ');
                        Sql.Add('          /* 경조코드       */ A.KJO_CD          KJO_CD     ,  ');
                        Sql.Add('          /* 경조금액       */ A.KJO_MONY        KJO_MONY   ,  ');
                        Sql.Add('          /* 총무과확인여부 */ A.GENAFF_CHK      GENAFF_CHK ,  ');
                        Sql.Add('          /* 복지과확인여부 */ A.BOKJI_CHK       BOKJI_CHK  ,  ');
                        Sql.Add('          /* 부서           */ A.COST_UNT_CD     COST_UNT_CD,  ');
                        Sql.Add('          /* 계좌번호       */ A.PY_BOOK_1       PY_BOOK_1  ,  ');
                        Sql.Add('          /* 전화번호       */ A.PHONE           PHONE      ,  ');
                        Sql.Add('          /* 비고           */ A.REM             REM        ,  ');
                        Sql.Add('          /* 전화번호       */ A.EDIT_DT         EDIT_DT    ,  ');
                        Sql.Add('          /* 비고           */ A.EDIT_ID         EDIT_ID      ');
         *)
         Sql.Add('   FROM GBKJFEET A, GBSALBCT B,                                           ');
         Sql.Add('(SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCCODET     ');
         Sql.Add('         where LARGRP_CD = ''C'') C                                       ');
         Sql.Add('  WHERE  1  =  1                                                          ');
         Sql.Add('  AND B.PY_BNK_CD1 = C.SMAGRP_CD                                          ');
         if rg_Find_Condition.ItemIndex = 0 then
            Sql.Add('    AND B.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID)  ');
         if rg_Find_Condition.ItemIndex = 1 then
            Sql.Add('    AND B.NM LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', B.NM)||''%''  ');
         Sql.Add('    AND A.ID = B.ID  ');
         if rg_Find_Condition.ItemIndex = 2 then
         begin
            //s_wf := YmToYmm( sped_Y_F.Text, sped_M_F.Text );
            s_wf := DateToStr2(DateTimePicker1.Date);
            //s_wf := s_wf + sped_W_F.Text ;
            //s_wt := YmToYmm( sped_Y_T.Text, sped_M_T.Text );
            s_wt := DateToStr2(DateTimePicker2.Date);
            //s_wt := s_wt + sped_W_T.Text ;
            Sql.Add('    AND A.KJO_WEEK >= ISNULL(' + '''' + Trim(s_wf) + ''', A.KJO_WEEK )   ');
            Sql.Add('    AND A.KJO_WEEK <= ISNULL(' + '''' + Trim(s_wt) + ''', A.KJO_WEEK )   ');
         end;
         if rg_Find_Condition.ItemIndex = 3 then
         begin
            //s_wf := YmToYmm( sped_Y_F.Text, sped_M_F.Text );
            s_wf := DateToStr2(DateTimePicker1.Date);
            //s_wf := s_wf + sped_W_F.Text ;
            //s_wt := YmToYmm( sped_Y_T.Text, sped_M_T.Text );
            s_wt := DateToStr2(DateTimePicker2.Date);
            //s_wt := s_wt + sped_W_T.Text ;
            Sql.Add('    AND A.EDIT_DT >= ISNULL(' + '''' + Trim(s_wf) + ''', A.EDIT_DT )   ');
            Sql.Add('    AND A.EDIT_DT <= ISNULL(' + '''' + Trim(s_wt) + ''', A.EDIT_DT )   ');
         end;
         Sql.Add(' ORDER BY  KJO_WEEK DESC,A.ID ');
         Memo1.Lines.Add(Sql.Text);
         Open;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

   if CDSet1.RecordCount < 1 then
   begin
      MessageDlg('해당 자료가 없습니다.' + #13 +
         '새로 입력하려면 신규버튼을 누르십시요.',
         mtInformation, [mbOK], 0);
      DBGridEH1.EditorMode := False;

      bbt_Preview.Enabled := False;
      bbt_Print.Enabled := False;
      bbt_Delete.Enabled := False;
      bbt_Save.Enabled := False;
   end
   else
   begin
      DBGridEH1.EditorMode := True;
      bbt_Preview.Enabled := True;
      bbt_Print.Enabled := True;
      bbt_Delete.Enabled := True;
      bbt_Save.Enabled := True;
   end;
end;

procedure TGB9700S.bbt_InsertClick(Sender: TObject);
begin
   if CDSet1.Active = False then
      Exit;
   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;

   CDSet1.Append;
   DBGridEH1.FrozenCols := 0;
   DBGridEH1.SelectedField := CDSet1ID;
   DBGridEH1.EditorMode := True;
   DBGridEH1.SetFocus;
end;

procedure TGB9700S.bbt_DeleteClick(Sender: TObject);
begin
   if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBKJFEET');
      if iResult = 'OK' then
      begin
         CDSet1.Delete;
         ShowMessage('삭제되었습니다.');
      end;
      if CDSet1.RecordCount < 1 then
      begin
         bbt_Delete.Enabled := False;
         bbt_Save.Enabled := False;
      end
   end;
end;

procedure TGB9700S.bbt_SaveClick(Sender: TObject);
begin
   case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
         begin
            CDSet1.Post;
         end;
      mrNo: CDSet1.Cancel;
   end;
end;

procedure TGB9700S.DBGridEH1TitleClick(Column: TColumnEH);
begin
   {calculated된 column은 정렬이 안된다.}
   if not Column.Field.Calculated then
   begin
      DBGridEH1.ShowHint := False;
      if not Column.Field.Lookup then
         CDSet1.IndexName := Column.Field.FieldName
      else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
         CDSet1.IndexName := Column.Field.KeyFields;
   end
   else
   begin
      DBGridEH1.ShowHint := True;
      DBGridEH1.Hint := '정렬이 안됩니다.';
   end;
end;

procedure TGB9700S.CDSet1IDChange(Sender: TField);
begin
   if Length(CDSet1ID.Value) = 0 then
      Exit;

   Screen.Cursor := crSqlWait;
   GBDMS.CDSet_Comm_Open_Procedure(Trim(CDSet1ID.Value));
   Screen.Cursor := crArrow;

   if GBDMS.CDSet_Comm.RecordCount < 1 then {급여마스터에 해당직원이 없다면}
   begin
      ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
      Abort;
      DBGridEH1.SelectedField := CDSet1ID;
      Exit;
   end
   else {급여마스터에 해당 직원이 있을 경우}
   begin
      CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
      CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
      CDSet1PY_BOOK_1.Value := GBDMS.CDSet_CommPY_BOOK_1.Value;
      CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
      CDSet1KOR_NM.Value := GBDMS.CDSet_CommKOR_NM.Value;
   end;

   GBDMS.CDSet_Comm.Active := False;
   //   DBGridEH1.SelectedField := CDSet1Lu_KjoNm;
   DBGridEH1.EditorMode := True;
   DBGridEH1.Setfocus;
end;

procedure TGB9700S.CDSet1KJO_CDChange(Sender: TField);
begin
   {경조코드를 선택하면 금액을 가져오도록 함.}
 //#+----------------------------------------------------------------------------+
 //#|      RPC Name        : gba_sel_GBPYNMMTcomm                                |
 //#|      Description     : 급여코드테이블을 조회한다.                          |
 //#|      Relational Table: GBPYNMMT                                            |//
 //#+----------------------------------------------------------------------------+
   with CDSet_KJO do
   begin
      Memo1.Lines.Add('');
      Sql.Clear;
      SQL.Add('   SELECT  /* Y */ /*급여항목대분코드*/    ITM_LAR_CD        ITM_LAR_CD,  ');
      SQL.Add('           /* Y */ /*급여항목세분코드*/    ITM_SMA_CD        ITM_SMA_CD,  ');
      SQL.Add('                   /*급여항목금액*/        ISNULL(ITM_MN,0)     ITM_MN,      ');
      SQL.Add('                   /*급여항목금액(OLD)*/   ISNULL(ITM_OLDMN,0)  ITM_OLDMN,   ');
      SQL.Add('                   /*급여항목명*/          ITM_NM            ITM_NM,      ');
      SQL.Add('                   /*수정일*/              EDIT_DT           EDIT_DT,     ');
      SQL.Add('                   /*수정자*/              EDIT_ID           EDIT_ID      ');
      SQL.Add('   FROM GBPYNMMT                                                          ');
      SQL.Add('   WHERE ITM_LAR_CD = ''E3''                               ');
      SQL.Add('     AND ITM_SMA_CD = ' + '''' + CDSet1KJO_CD.Value + '''  ');
      memo1.lines.Add(Sql.Text);
      Open;
   end;
   CDSet1KJO_MONY.Value := CDSet_KJOITM_MN.Value;
end;

procedure TGB9700S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB9700S.CDSet1KJO_WEEKChange(Sender: TField);
begin
   if Length(CDSet1KJO_WEEK.Value) <> 7 then
   begin
      MessageDlg('경조년도(4자리), 월(2자리),주(1자리)' + #13 +
         '형식으로 입력하십시요.', mtWarning, [mbOK], 0);
      DBGridEH1.SelectedField := CDSet1KJO_WEEK;
      Abort;
   end;
end;

procedure TGB9700S.CDSet1NewRecord(DataSet: TDataSet);
begin
   DBGridEH1.SelectedField := CDSet1ID;
   DBGridEH1.EditorMode := True;
   DBGridEH1.Setfocus;
end;

procedure TGB9700S.spbt_SaveFileClick(Sender: TObject);
var
   i_col, i_row: integer;
   outfile: TextFile;
   s_writeln, s_FileName: string;
begin
   if not CDSet1.Active then
   begin
      MessageDlg('조회 후 저장할 수 있습니다.', mtWarning, [mbOK], 0);
      Exit;
   end;
   CDSToExcel(CDSet1);
   exit;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료저장 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      stgd_Data.ColCount := DBGridEH1.Columns.Count + 1;
      stgd_Data.RowCount := DBGridEh1.RowCount;

      for i_Col := 0 to DBGridEH1.Columns.Count - 1 do
      begin
         stgd_Data.Cells[i_Col + 1, 0] := DBGridEH1.Columns.Items[i_Col].Title.Caption;
      end;
      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            stgd_Data.Cells[1, i_Row] := Trim(FieldByName('ID').AsString);
            stgd_Data.Cells[2, i_Row] := Trim(FieldByName('NM').AsString);
            stgd_Data.Cells[3, i_Row] := Trim(FieldByName('Lu_CostUntNm').AsString);
            stgd_Data.Cells[4, i_Row] := Trim(FieldByName('KJO_WEEK').AsString);
            stgd_Data.Cells[5, i_Row] := Trim(FieldByName('KJO_CD').AsString);
            stgd_Data.Cells[6, i_Row] := Trim(FieldByName('Lu_KjoNm').AsString);
            stgd_Data.Cells[7, i_Row] := Trim(FieldByName('KJO_MONY').AsString);
            stgd_Data.Cells[8, i_Row] := Trim(FieldByName('PY_BOOK_1').AsString);
            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
         end;

      end;

      Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
      Svdlg_File.Filter := 'Excel files (*.xls)|*.xls';
      Svdlg_File.FilterIndex := 1;

      if Svdlg_File.Execute then
      begin
         s_FileName := Svdlg_File.FileName;
         stgd_Data.SaveToXLS(s_FileName + '.xls');
         ShowMessage('완료되었습니다.');
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9700S.bbt_PreviewClick(Sender: TObject);
begin
   if CDSet1.Active = False then exit;
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      GB9700R := TGB9700R.Create(Application);
      GB9700R.QuickRep1.PreviewInitialState := wsMaximized;
      {system-date를 가져와서 레포트에 찍는 루틴}
      GBDMS.CDSet_Sysdate.Active := True;
      GB9700R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      //GB2570R.qrlb_Y_M.Caption := fnYYm(sDate);
      GBDMS.CDSet_Sysdate.Active := False;

      if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
         GB9700R.QuickRep1.Preview
      else
         GB9700R.QuickRep1.Print;

      GB9700R.Close;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9700S.CDSet1BeforePost(DataSet: TDataSet);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
   CDSet1.FieldByName('GW_STEP').Value := '0';
   CDSet1.FieldByName('GW_DOCID').Value := '0';
   //CDSet1.FieldByName('WKATTI_SDT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   GBDMS.CDSet_Sysdate.Active := False;
   //CDSet1.FieldByName('VAC_RSN_CD').Value := '1111';
   if CDSet1.State in [DsInsert, DsEdit] then
   begin
      if CDSet1.State in [DSEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GBKJFEET')
      else if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBKJFEET');
   end;
   if iResult <> 'OK' then
      CDSet1.Cancel;
end;

procedure TGB9700S.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TGB9700S.SpeedButton1Click(Sender: TObject);
var
   wADOQuery: TADOQuery;
begin
   if MessageDlg('동일 개인번호에 동일 경조일자 일경우 자료가 변경될 수 있습니다.' + #13#13
      + '그래도 이관처리를 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      exit;
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      Sql.Clear;
      Sql.Add('SELECT A.*,B.ITM_MN KJO_MONY,C.PY_BOOK_1 PY_BOOK_1 FROM GAWRKSAT A, GBSALBCT C,( SELECT * FROM GBPYNMMT WHERE ITM_LAR_CD = ''E3'' ) B ');
      Sql.Add('WHERE A.CLS_CD = ''02'' ');
      Sql.Add('  AND A.RSN_CD = ''02''||B.ITM_SMA_CD ');
      Sql.Add('  AND A.ID *= C.ID ');
      Sql.Add('  AND (A.SDTE >= ' + '''' + Trim(DateToStr2(DateTimePicker1.Date)) + ''' ');
      Sql.Add('   AND A.SDTE <  ' + '''' + Trim(DateToStr2(DateTimePicker2.Date)) + ''') ');
      Sql.Add(' ORDER BY SDTE DESC,A.ID ');
      Memo1.Lines.Add(Sql.Text);
      Open;
      if RecordCount > 0 then
      begin
         First;
         while not Eof do
         begin
            if Insert_Bool_Check_Value(Trim(FieldByName('ID').AsString), Trim(FieldByName('SDTE').AsString)) <> 0 then
            begin
               Update_GBKJFEET_Data(Trim(FieldByName('ID').AsString),
                  Trim(FieldByName('SDTE').AsString),
                  Trim(Copy(FieldByName('RSN_CD').AsString, 3, 2)),
                  FieldByName('KJO_MONY').AsFloat,
                  Trim(FieldByName('COST_UNT_CD').AsString),
                  Trim(FieldByName('PY_BOOK_1').AsString),
                  Trim(FieldByName('REM').AsString),
                  '0');
            end
            else
            begin
               Insert_GBKJFEET_Data(Trim(FieldByName('ID').AsString),
                  Trim(FieldByName('SDTE').AsString),
                  Trim(Copy(FieldByName('RSN_CD').AsString, 3, 2)),
                  FieldByName('KJO_MONY').AsFloat,
                  Trim(FieldByName('COST_UNT_CD').AsString),
                  Trim(FieldByName('PY_BOOK_1').AsString),
                  Trim(FieldByName('REM').AsString),
                  '0');
            end;
            Next;
         end;
      end;
   end;
   wADOQuery.Destroy;
   bbt_QueryClick(nil);
end;

function TGB9700S.Insert_GBKJFEET_Data(ID: string;
   KJO_WEEK: string;
   KJO_CD: string;
   KJO_MONY: Double;
   COST_UNT_CD: string;
   PY_BOOK_1: string;
   REM: string;
   WEEK_SEQ: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GBDMS.ADOConnection1;
   try
      with wADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add('  INSERT INTO GBKJFEET (ID,KJO_WEEK,KJO_CD,KJO_MONY, ');
         Sql.Add('         COST_UNT_CD,PY_BOOK_1,REM,EDIT_DT,EDIT_ID,WEEK_SEQ ) VALUES ( ');
         Sql.Add('  ' + '''' + Trim(ID) + ''', ');
         Sql.Add('  ' + '''' + Trim(KJO_WEEK) + ''', ');
         Sql.Add('  ' + '''' + Trim(KJO_CD) + ''', ');
         Sql.Add('  ' + Trim(FloatToStr(KJO_MONY)) + ', ');
         Sql.Add('  ' + '''' + Trim(COST_UNT_CD) + ''', ');
         Sql.Add('  ' + '''' + Trim(PY_BOOK_1) + ''', ');
         Sql.Add('  ' + '''' + Trim(REM) + ''', ');
         Sql.Add('  CONVERT(CHAR(8),GETDATE(),112), ');
         Sql.Add('  ' + '''' + Trim(s_Userid) + ''', ');
         Sql.Add('  ' + Trim(WEEK_SEQ) + ' )');
         Memo1.Lines.Add(Sql.Text);
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   wADOQuery1.Destroy;
   Result := iResult;
end;

function TGB9700S.Update_GBKJFEET_Data(ID: string;
   KJO_WEEK: string;
   KJO_CD: string;
   KJO_MONY: Double;
   COST_UNT_CD: string;
   PY_BOOK_1: string;
   REM: string;
   WEEK_SEQ: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GBDMS.ADOConnection1;
   try
      with wADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add('UPDATE  GBKJFEET  SET ');
         Sql.Add('   KJO_CD      = ' + '''' + Trim(KJO_CD) + ''', ');
         Sql.Add('   KJO_MONY    = ' + Trim(FloatToStr(KJO_MONY)) + ', ');
         Sql.Add('   COST_UNT_CD = ' + '''' + Trim(COST_UNT_CD) + ''', ');
         Sql.Add('   PY_BOOK_1   = ' + '''' + Trim(PY_BOOK_1) + ''', ');
         Sql.Add('   REM         = ' + '''' + Trim(REM) + ''', ');
         Sql.Add('   EDIT_DT     = CONVERT(CHAR(8),GETDATE(),112), ');
         Sql.Add('   EDIT_ID     = ' + '''' + Trim(s_Userid) + ''', ');
         Sql.Add('   WEEK_SEQ    = ' + Trim(WEEK_SEQ) + ' ');
         Sql.Add('WHERE ID       = ' + '''' + Trim(ID) + ''', ');
         Sql.Add('  AND KJO_WEEK = ' + '''' + Trim(KJO_WEEK) + ''' ');
         Memo1.Lines.Add(wADOQuery1.SQL.Text);
         ExecSql;
      end;
   except
      on E: Exception do
      begin
         iResult := 0;
      end;
   end;
   wADOQuery1.Destroy;
   Result := iResult;
end;

function TGB9700S.Insert_Bool_Check_Value(ID, KJO_WEEK: string): Integer;
var
   iResult: Integer;
   wADOQuery1: TADOQuery;
begin
   iResult := 1;
   wADOQuery1 := TADOQuery.Create(Application);
   wADOQuery1.Connection := GBDMS.ADOConnection1;
   with wADOQuery1 do
   begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GBKJFEET ');
      Sql.Add('WHERE ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('  AND KJO_WEEK = ' + '''' + Trim(KJO_WEEK) + ''' ');
      Open;
      if Trim(Fields[0].AsString) = '' then
         iResult := 0
   end;

   Result := iResult;
end;

procedure TGB9700S.DBSL_ResultSumListChanged(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    // 합계건수
    lb_Tot_Sum.Caption  := format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
  end;
end;

end.

