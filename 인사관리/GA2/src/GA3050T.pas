unit GA3050T;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, DB, ADODB, Grids, BaseGrid, AdvGrid, ComCtrls, StdCtrls,
   AdvCombo, ColCombo, Buttons, ExtCtrls, Gauges;

type
   TGA3050S = class(TForm)
      GroupBox1: TGroupBox;
      Label1: TLabel;
      Label2: TLabel;
      DTP1: TDateTimePicker;
      bbt_find: TBitBtn;
      bbt_close: TBitBtn;
      bbt_process: TBitBtn;
      btn_EXCEL: TBitBtn;
      bbt_Delete: TBitBtn;
      cb_jobtype: TColumnComboBox;
      StatusBar1: TStatusBar;
      sg_Grid: TAdvStringGrid;
      SearchQuery: TADOQuery;
      BitBtn1: TBitBtn;
      Panel1: TPanel;
      Gauge1: TGauge;
      Label3: TLabel;
      Edit1: TEdit;
      Label4: TLabel;
      Label5: TLabel;
      Animate1: TAnimate;
      procedure FormShow(Sender: TObject);
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_findClick(Sender: TObject);
      procedure sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure sg_GridCanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure bbt_processClick(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure cb_jobtypeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sg_GridGetEditorType(Sender: TObject; ACol, ARow: Integer;
      var AEditor: TEditorType);
   private
      { Private declarations }
      procedure CDDataSet_CDSetsrch_Open_Procedure(sid: string);
   public
      { Public declarations }
   end;

var
   GA3050S: TGA3050S;

implementation

{$R *.dfm}

uses
   GADMCOT,
   mUtils
   ;

procedure TGA3050S.FormShow(Sender: TObject);
begin
   GADMCOS.CDSet_Sysdate.Active := True;
   DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   GADMCOS.CDSet_Sysdate.Active := False;

   with SearchQuery do
   begin
      Sql.Clear;
      Sql.Add('  SELECT  CCD , CODNAME FROM CCCODEST ');
      Sql.Add('  WHERE CODEGUBN = ''007'' ');
      Sql.Add('  AND YN <> ''N''   ');
      Sql.Add('  AND SUBSTRING(CCD,1,2) IN (''15'',''21'',''22'',''23'',''24'',''25'') ');
      Sql.Add('  ORDER BY CCD, CODNAME  ');
      Open;

      cb_jobtype.ComboItems.Clear;
      First;
      while not Eof do
      begin
         with cb_jobtype.ComboItems.Add do
         begin
            Strings.Add(FieldByName('CODNAME').AsString);
            Strings.Add(FieldByName('CCD').AsString);
         end;
         Next;
      end;
   end;
end;

//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAINSAMT3045					|
//	Description	: 전공의 일괄퇴직자를 조회한다.				|
//	Relational Table: GAINSAMT						|
//------------------------------------------------------------------------------+

procedure TGA3050S.CDDataSet_CDSetsrch_Open_Procedure(sid: string);
var
   nRow, cRow: Integer;
begin
   try
      Screen.Cursor := crHourGlass; //모래시계시작
      cRow := 1;

      if Trim(sid) <> '' then
      begin
         for nRow := 1 to sg_Grid.RowCount - 1 do
         begin
            if Trim(sg_Grid.Cells[1, nRow]) <> '' then
               INC(cRow);
         end;
      end;
      if Trim(sid) = '' then
         AutoClearGrid(sg_Grid);

      with SearchQuery do
      begin
         Sql.Clear;
         Sql.Add('   SELECT   A.ID, A.NM, A.DEPT_CD, B.DEPT_NAME,A.JOBTYPE_CD,B.JOBTYPE_NAME, A.POSRK_CD, B.POSRK_NAME, A.IN_DTE,    ');
         Sql.Add('   		A.COST_UNT_CD,B.COST_UNT_NAME, A.PYSTEP, A.JOB_CD, A.RET_DTE FROM GAINSAMT A,GAINSAMT_VIEW B    ');
         Sql.Add('   WHERE  A.RET_DTE IS NULL ');
         Sql.Add('     AND  A.ID = B.ID ');
         Sql.Add('     AND ( A.IN_DTE < CONVERT(CHAR(8),GETDATE(),112)) ');
         Sql.Add('     AND ((RTRIM(A.JOBTYPE_CD) IN (''15'') AND RTRIM(A.POSRK_CD) = ''21'' )  ');
         Sql.Add('      OR  (RTRIM(A.JOBTYPE_CD) IN (''95'') AND RTRIM(A.POSRK_CD) = ''26'' )  ');
         Sql.Add('      OR  (RTRIM(A.JOBTYPE_CD) IN (''16'') AND RTRIM(A.POSRK_CD) = ''22'' )  ');
         Sql.Add('      OR  (RTRIM(A.JOBTYPE_CD) IN (''16'') AND RTRIM(A.POSRK_CD) = ''25'' )  '); //인턴포함
         Sql.Add('      OR  (RTRIM(A.DEPT_CD) IN (''11DA'',''11CA'',''11AA'') AND RTRIM(A.JOBTYPE_CD) IN (''16'') AND RTRIM(A.POSRK_CD) = ''23'' ) ');
         Sql.Add('      OR  (RTRIM(A.JOBTYPE_CD) IN (''96'') AND RTRIM(A.POSRK_CD) = ''27'' ) ) ');
         Sql.Add('   AND RTRIM(A.ENTR_CLS_CD) NOT IN (''40'',''41'',''42'',''28'',''29'', ');
         Sql.Add('   								         ''30'',''31'',''32'',''33'',''48'', ');
         Sql.Add('   									       ''34'',''35'',''38'',''39'',''44'', ');
         Sql.Add('   									       ''45'',''61'',''62'')           ');
         if Trim(cb_jobtype.Text) <> '' then
            Sql.Add('   AND A.POSRK_CD = ' + QuotedStr(Trim(cb_jobtype.ColumnItems[cb_jobtype.ItemIndex, 1])) + ' ');
         if Trim(sid) <> '' then
            Sql.Add('   AND A.ID = ' + QuotedStr(Trim(sid)) + ' ');
         Sql.Add('   ORDER BY A.ID');
         Open;
         if RecordCount > 0 then
         begin
            nRow := cRow;
            First;
            while not Eof do
            begin
               with sg_Grid do
               begin

                  Cells[0, nRow] := IntToStr(nRow);
                  Cells[1, nRow] := FieldByName('ID').AsString;
                  Cells[2, nRow] := '';
                  Cells[3, nRow] := FieldByName('NM').AsString;
                  Cells[4, nRow] := FieldByName('JOBTYPE_CD').AsString + '/' + FieldByName('JOBTYPE_NAME').AsString;
                  Cells[5, nRow] := FieldByName('POSRK_CD').AsString + '/' + FieldByName('POSRK_NAME').AsString;
                  Cells[6, nRow] := FieldByName('DEPT_CD').AsString + '/' + FieldByName('DEPT_NAME').AsString;
                  Cells[7, nRow] := FieldByName('COST_UNT_CD').AsString + '/' + FieldByName('COST_UNT_NAME').AsString;
                  Cells[8, nRow] := FieldByName('IN_DTE').AsString;
                  Cells[9, nRow] := FieldByName('RET_DTE').AsString;
                  Cells[10, nRow] := FieldByName('PYSTEP').AsString;
                  Cells[11, nRow] := FieldByName('JOB_CD').AsString;
               end;
               Inc(nRow);
               sg_Grid.RowCount := nRow;
               Next;
            end;
         end;
      end;
      for nRow := 1 to sg_Grid.ColCount - 1 do
      begin
         AutoSizeGridColumnSync(sg_Grid, nRow);
      end;
   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA3050S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA3050S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA3050S := nil;
   Action := CaFree;
end;

procedure TGA3050S.bbt_findClick(Sender: TObject);
begin
   CDDataSet_CDSetsrch_Open_Procedure('');
end;

procedure TGA3050S.sg_GridDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   if (ARow >= 0) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGA3050S.sg_GridCanEditCell(Sender: TObject; ARow, ACol: Integer;
   var CanEdit: Boolean);
begin
   if ARow > 0 then
   begin
      Case ACol of
       2,6,7 :  CanEdit := True
      else
         CanEdit := False;
      end;
   end;
end;

procedure TGA3050S.bbt_processClick(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc, nRow: Integer;
begin
   if Trim(sg_Grid.Cells[1, 2]) = '' then
   begin
      ShowMessage('퇴직처리할 내용이 없습니다 !');
      Exit;
   end;

   case MessageDlg('일괄 퇴직 처리하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
      mrNo: Exit;
   end;

   try
      Panel1.Visible := True;
      Gauge1.Progress := 0;
      Gauge1.MaxValue := sg_Grid.RowCount;

      sysDelay(1);
      with sg_Grid do
      begin
         try
            wQuery := TADOQuery.Create(Application);
            wQuery.Connection := GADMCOS.ADOConn;
            wRc := begin_work(wQuery);

            for nRow := 1 to sg_Grid.RowCount - 1 do
            begin
               if Trim(Cells[13, nRow]) <> '' then
               begin
                  ShowMessage('이미 퇴직처리된 사항입니다. 확인하시기 바랍니다.');
                  exit;
               end;

               SearchQuery.SQL.Clear;
               SearchQuery.SQL.Text := ' SELECT MAX(SEQ) SEQ FROM GAAPOINT '
                  + ' WHERE ID = ' + QuotedStr(Trim(Cells[1, nRow])) + ' '
                  + '   AND DTE = ' + QuotedStr(DateToStr2(DTP1.Date)) + ' ';

               SearchQuery.Open;

               wQuery.SQL.Clear;
               wQuery.SQL.Text := ' INSERT INTO GAAPOINT( '
                  + ' ID, SEQ, DTE, CLS_CD, JOBTYPE_CD,  '
                  + ' POSRK_CD, PYSTEP, BLN_CD, '
                  + ' WKAT_CD, JOB_CD, EDIT_DTE, EDIT_ID  ) '
                  + ' VALUES ( '
                  + '  RTRIM(' + QuotedStr(Trim(Cells[1, nRow])) + ') '
                  + '  , ' + IntToStr(SearchQuery.FieldByName('SEQ').AsInteger + 1) + ''
                  + '  , RTRIM(''' + DateToStr2(DTP1.Date) + ''') '
                  + '  , ''44'' '
                  + '  , RTRIM(''' + Copy(Trim(Cells[4, nRow]),1,2) + ''') '
                  + '  , RTRIM(''' + Copy(Trim(Cells[5, nRow]),1,2) + ''') '
                  + '  , RTRIM(''' + Trim(Cells[10, nRow]) + ''') '
                  + '  , RTRIM(''' + Copy(Trim(Cells[6, nRow]),1,4) + ''') '
                  + '  , RTRIM(''' + Copy(Trim(Cells[7, nRow]),1,4) + ''') '
                  + '  , RTRIM(''' + Trim(Cells[11, nRow]) + ''') '
                  + '  , CONVERT(VARCHAR(8), GETDATE(), 112) '
                  + '  , RTRIM(''' + s_UserID + ''')) ';
               wQuery.ExecSQL;

               wQuery.SQL.Clear;
               wQuery.SQL.Text := ' EXEC PRC_GAAPOINT ' + QuotedStr(Trim(Cells[1, nRow])) + ' ';
               wQuery.ExecSQL;

               Next;
               Gauge1.Progress := Gauge1.Progress + 1;
            end;

         except
            on E: Exception do
            begin
               wRc := rollback_work(wQuery);
               Panel1.Visible := False;
               Screen.Cursor := crDefault;
               wQuery.Destroy;
               ShowMessage('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;

      wRc := commit_work(wQuery);

   finally
      SearchQuery.EnableControls;
      Panel1.Visible := False;
      wQuery.Destroy
   end;
end;

procedure TGA3050S.bbt_DeleteClick(Sender: TObject);
begin
   sg_Grid.RemoveRows(sg_Grid.Row, 1);
   AutoCountRowNumDisplayGrid1(sg_Grid);
end;

procedure TGA3050S.BitBtn1Click(Sender: TObject);
var
   wQuery: TADOQuery;
   wRc, nRow: Integer;
begin

   case MessageDlg('일괄 신규개인번호를 생성하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
      mrNo: Exit;
   end;

   try
      Panel1.Visible := True;
      Gauge1.Progress := 0;
      Gauge1.MaxValue := sg_Grid.RowCount;

      sysDelay(1);
      with sg_Grid do
      begin
         try
            wQuery := TADOQuery.Create(Application);
            wQuery.Connection := GADMCOS.ADOConn;
            wRc := begin_work(wQuery);
            Gauge1.Progress := 0;
            Gauge1.MaxValue := sg_Grid.RowCount - 1;
            for nRow := 1 to sg_Grid.RowCount - 1 do
            begin
               if Trim(Cells[2, nRow]) <> '' then
               begin
                  with wQuery do
                  begin
                     Sql.BeginUpdate;
                     Sql.Clear;
                     Sql.Add(' INSERT INTO GAINSAMT  ');
                     Sql.Add('   SELECT :NEW_ID ,NM             ,ENG_NM         ,HANMUN_NM      ,SSN             ');
                     Sql.Add('  ,BRTH           ,BRTH_CLS       ,SEX_CLS        ,JOBTYPE_CD     ,:POSRK_CD       ');
                     Sql.Add('  ,PYSTEP         ,DUTY_CD1       ,POS_DTE1       ,POS_EDTE1      ,DUTY_CD2        ');
                     Sql.Add('  ,POS_DTE2       ,POS_EDTE2      ,DUTY_CD3       ,POS_DTE3       ,POS_EDTE3       ');
                     Sql.Add('  ,DUTY_CD4       ,POS_DTE4       ,POS_EDTE4      ,DUTY_CD5       ,POS_DTE5        ');
                     Sql.Add('  ,POS_EDTE5      ,JOB_CD         ,JIK_CD         ,BRANCH_CD      ,COST_UNT_CD     ');
                     Sql.Add('  ,ENTR_CLS_CD    ,PYSTEP_DTE     ,:IN_DTE        ,BLN_DTE        ,POSRK_DTE       ');
                     Sql.Add('  ,BOHUN_CD       ,BOHUN_NO       ,BOHUN_ORG      ,HDC_CD         ,HDC_TYPE        ');
                     Sql.Add('  ,RET_DTE        ,ADDR1_CD       ,HOUSE_HNM      ,RELA_HCD       ,HOUSEH_NAM      ');
                     Sql.Add('  ,BONKWAN        ,RLIGN_NM       ,HOBBY_CD       ,HOUSING_YN     ,MRY             ');
                     Sql.Add('  ,HGHT           ,BWT            ,ABO            ,ADDR           ,ADDR_ZIP        ');
                     Sql.Add('  ,HOUSE_TEL      ,DEPT_CD        ,PA_DUTY_YN     ,PA_PLACE_CD    ,PA_FROM         ');
                     Sql.Add('  ,PA_TO          ,SUSPN_YN       ,SUSPN_FROM     ,SUSPN_TO       ,PPTIME_FROM     ');
                     Sql.Add('  ,PPTIME_TO      ,INTEL          ,PAGER_NO       ,HPHONE_NO      ,ADDR2           ');
                     Sql.Add('  ,PREV_ID        ,UNION_YN       ,PTM_WKTM       ,LICNO          ,REGIT_NO        ');
                     Sql.Add('  ,EMAIL_ADDR     ,BLN_DP         ,BLN_DP1        ,BLN_DP2        ,BLN_DP3         ');
                     Sql.Add('  ,PTR_ACT_YN     ,CLNC_ACT_YN    ,EDIT_DTE       ,EDIT_ID        ,PWD             ');
                     Sql.Add('  ,INSA_CLS       ,POS_SDTE1      ,POS_SDTE2      ,POS_SDTE3      ,POS_SDTE4       ');
                     Sql.Add('  ,POS_SDTE5      ,GUN_BO         ,JOBTYPE_ENM    ,DUTY_OLDCD1    ,HOBBY           ');
                     Sql.Add('  ,GAUN           ,GIJANG         ,SOMEA  FROM GAINSAMT      WHERE 1 = 1           ');
                     Sql.Add('  AND ID = :OLD_ID ');
                     Sql.EndUpdate;
                     Parameters.ParamByName('NEW_ID').Value := Trim(Cells[2, nRow]);
                     Parameters.ParamByName('OLD_ID').Value := Trim(Cells[1, nRow]);
                     Parameters.ParamByName('POSRK_CD').Value := Trim(cb_jobtype.ColumnItems[cb_jobtype.ItemIndex, 1]);
                     Parameters.ParamByName('IN_DTE').Value := DateToStr2(DTP1.Date);
                     ExecSql;

                     Sql.BeginUpdate;
                     Sql.Clear;
                     Sql.Add(' INSERT INTO GAPHOTOT  ');
                     Sql.Add('   SELECT :NEW_ID ,PHOTO,EDIT_DTE,EDIT_ID  FROM GAPHOTOT      WHERE 1 = 1           ');
                     Sql.Add('  AND ID = :OLD_ID ');
                     Sql.EndUpdate;
                     Parameters.ParamByName('NEW_ID').Value := Trim(Cells[2, nRow]);
                     Parameters.ParamByName('OLD_ID').Value := Trim(Cells[1, nRow]);
                     ExecSql;

                     SearchQuery.SQL.Clear;
                     SearchQuery.SQL.Text := ' SELECT ISNULL(MAX(SEQ),0) SEQ FROM GAAPOINT '
                        + ' WHERE ID = ' + QuotedStr(Trim(Cells[2, nRow])) + ' '
                        + '   AND DTE = ' + QuotedStr(DateToStr2(DTP1.Date)) + ' ';

                     SearchQuery.Open;

                     wQuery.SQL.Clear;
                     wQuery.SQL.Text := ' INSERT INTO GAAPOINT( '
                        + ' ID, SEQ, DTE, CLS_CD, JOBTYPE_CD,  '
                        + ' POSRK_CD, PYSTEP, BLN_CD, '
                        + ' WKAT_CD, JOB_CD, EDIT_DTE, EDIT_ID  ) '
                        + ' VALUES ( '
                        + '  RTRIM(' + QuotedStr(Trim(Cells[2, nRow])) + ') '
                        + '  , ' + IntToStr(SearchQuery.FieldByName('SEQ').AsInteger + 1) + ''
                        + '  , RTRIM(''' + DateToStr2(DTP1.Date) + ''') '
                        + '  , ''13'' '
                        + '  , RTRIM(''' + Trim(Cells[4, nRow]) + ''') '
                        + '  , RTRIM(''' + Trim(cb_jobtype.ColumnItems[cb_jobtype.ItemIndex, 1]) + ''') '
                        + '  , RTRIM(''' + Trim(Cells[10, nRow]) + ''') '
                        + '  , RTRIM(''' + Copy(Trim(Cells[6, nRow]),1,4) + ''') '
                        + '  , RTRIM(''' + Copy(Trim(Cells[7, nRow]),1,4) + ''') '
                        + '  , RTRIM(''' + Trim(Cells[11, nRow]) + ''') '
                        + '  , CONVERT(VARCHAR(8), GETDATE(), 112) '
                        + '  , RTRIM(''' + s_UserID + ''')) ';
                     wQuery.ExecSQL;

                     wQuery.SQL.Clear;
                     wQuery.SQL.Text := ' EXEC PRC_GAAPOINT ' + QuotedStr(Trim(Cells[2, nRow])) + ' ';
                     wQuery.ExecSQL;

                  end;
               end;
               Gauge1.Progress := Gauge1.Progress + 1;
            end;
         except
            on E: Exception do
            begin
               wRc := rollback_work(wQuery);
               Panel1.Visible := False;
               Screen.Cursor := crDefault;
               wQuery.Destroy;
               ShowMessage('저장 중 오류가 발생했습니다.' + #13#10 + '[' + E.Message + ']');
               Exit;
            end;
         end;
      end;
      wRc := commit_work(wQuery);
   finally
      Panel1.Visible := False;
      wQuery.Destroy
   end;
end;

procedure TGA3050S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      CDDataSet_CDSetsrch_Open_Procedure(Edit1.Text);
   end;
end;

procedure TGA3050S.cb_jobtypeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    cb_jobtype.ItemIndex := -1;
    cb_jobtype.Text := '';
  end;
end;

procedure TGA3050S.sg_GridGetEditorType(Sender: TObject; ACol,
  ARow: Integer; var AEditor: TEditorType);
begin
   if ARow > 0 then
   begin
      if (ACol = 6) or (ACol = 7) then
      begin
         with SearchQuery do
         begin
            Sql.Clear;
            Sql.Add(' SELECT DEPT_CD,DEPT_NM FROM CCDEPART ');
            Sql.Add(' WHERE ISNULL(RTRIM(GA_YN),'' '') = ''1'' ');
            Open;
            aEditor := edComboList;
            sg_Grid.ClearComboString;
            First;
            while not Eof do
            begin
               sg_Grid.AddComboString(Trim(FieldByName('DEPT_CD').AsString) + '/' + Trim(FieldByName('DEPT_NM').AsString));
               Next;
            end;
         end;
      end;
   end;
end;

end.

