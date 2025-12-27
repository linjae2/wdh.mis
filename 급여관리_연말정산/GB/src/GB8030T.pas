unit GB8030T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin, Variants,
     Db, DBClient, DBGrids, DBSumLst, ADODB, Excels;

type
     TGB8030S = class(TForm)
          bbt_Exit: TBitBtn;
          Panel1: TPanel;
          Panel2: TPanel;
          bbt_Query: TBitBtn;
          Label1: TLabel;
          sped_Year: TSpinEdit;
          sped_Mon: TSpinEdit;
          DS1: TDataSource;
          ed_Id: TEdit;
          Label2: TLabel;
          DBGridEH1: TDBGridEH;
          Label3: TLabel;
          ed_Nm: TEdit;
          bbt_Save: TBitBtn;
          bbt_Delete: TBitBtn;
          bbt_Insert: TBitBtn;
          Label4: TLabel;
          cbx_CostNm: TComboBox;
          Panel3: TPanel;
          Label5: TLabel;
          Label6: TLabel;
          st_Onwatch1: TStaticText;
          pn_Minus_Total: TPanel;
          st_Onwatch2: TStaticText;
          DBSumList1: TDBSumList;
          Label7: TLabel;
          st_Cnt: TStaticText;
          DS_ChkDup: TDataSource;
          DBGEH_ChkDup: TDBGridEH;
          rg_Jobtype1: TRadioGroup;
          bbt_Preview: TBitBtn;
          bbt_8030R: TBitBtn;
          CDSet1: TADOQuery;
          CDSet1NM: TStringField;
          CDSet1LuCostUntNm: TStringField;
          CDSet1Lu_Job1Nm: TStringField;
          CDSet1LuJobNm: TStringField;
          CDSet1SSN: TStringField;
          CDSet1LuPosrkNm: TStringField;
          CDSet1PYSTEP: TStringField;
          CDSet1ONWATCH1: TIntegerField;
          CDSet1ONWATCH2: TIntegerField;
          CDSet1YR_MON: TStringField;
          CDSet1INPUT_DEPT: TStringField;
          CDSet1JOBTYPE1_CD: TStringField;
          CDSet1JOBTYPE_CD: TStringField;
          CDSet1COST_UNT_CD: TStringField;
          CDSet1POSRK_CD: TStringField;
          CDSet1EDIT_DT: TStringField;
          CDSet1EDIT_ID: TStringField;
          CDSet1ID: TStringField;
          CDSet_ChkDup: TADOQuery;
          CDSet_ChkDupID: TStringField;
          CDSet_ChkDupNM: TStringField;
          CDSet_ChkDupLuCostUntNm: TStringField;
          CDSet_ChkDupLuJobNm: TStringField;
          CDSet_ChkDupSSN: TStringField;
          CDSet_ChkDupLuPosrkNm: TStringField;
          CDSet_ChkDupONWATCH1: TIntegerField;
          CDSet_ChkDupONWATCH2: TIntegerField;
          CDSet_ChkDupYR_MON: TStringField;
          CDSet_ChkDupINPUT_DEPT: TStringField;
          CDSet_ChkDupJOBTYPE_CD: TStringField;
          CDSet_ChkDupPOSRK_CD: TStringField;
          CDSet_ChkDupCOST_UNT_CD: TStringField;
          CDSet_ChkDupEDIT_DT: TStringField;
          CDSet_ChkDupEDIT_ID: TStringField;
          CDSet_ChkDupJOBTYPE1_CD: TStringField;
          CDSet_ChkDupPYSTEP: TStringField;
          CDSet_ChkDupLu_Job1Nm: TStringField;
          CDSet2: TADOQuery;
          CDSet1INPUT_DEPT_NAME: TStringField;
          Memo1: TMemo;
          StatusBar1: TStatusBar;
          CDSet1DEPT_SEQ: TIntegerField;
          CDSet_ChkDupINPUT_DEPT_NAME: TStringField;
          CDSet1ONWATCH3: TIntegerField;
          Label8: TLabel;
          st_Onwatch3: TStaticText;
          BitBtn1: TBitBtn;
          AdvExcel1: TAdvExcel;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    ADOQuery1: TADOQuery;
    CDSet1APPR_YN: TStringField;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_ExitClick(Sender: TObject);
          procedure bbt_8030RClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure bbt_QueryClick(Sender: TObject);
          procedure bbt_InsertClick(Sender: TObject);
          procedure bbt_DeleteClick(Sender: TObject);
          procedure bbt_SaveClick(Sender: TObject);
          procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
          procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
          procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
          procedure CDSet1NewRecord(DataSet: TDataSet);
          procedure DBSumList1SumListChanged(Sender: TObject);
          procedure DBGridEH1TitleClick(Column: TColumnEH);
          procedure DBGEH_ChkDupDblClick(Sender: TObject);
          procedure ed_IdKeyPress(Sender: TObject; var Key: Char);
          procedure DBGridEH1ColExit(Sender: TObject);
          procedure CDSet1IDChange(Sender: TField);
          procedure DS1StateChange(Sender: TObject);
          procedure CDSet1BeforePost(DataSet: TDataSet);
          procedure FormKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
     private
    { Private declarations }
          st_DeptCd: TStringList;
          s_Year, s_Mon: string; {년,월,일 을 보여주기 위한 변수 }
          s_YM: string;
          gJobtype, Table_State, iResult: string;
          i_tmp: Integer;
     public
    { Public declarations }
     end;

var
     GB8030S: TGB8030S;

implementation

uses GBDMT, mUtils, GB8030B, PCLASS1, PCLASS2, GASPLHT;

{$R *.DFM}

procedure TGB8030S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
     sped_Mon.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     st_DeptCd := TStringList.Create;

     with GBDMS.CDSet098 do
     begin
          if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
          First;
          while not Eof do
          begin
               cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
               st_DeptCd.Add(FieldByName('CCD').AsString);
               Next;
          end;
     end;
     cbx_CostNm.ItemIndex := 0;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB8030S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     with CDSet1 do
          if (State in [dsEdit, dsInsert]) then
               case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                    [mbYes, mbNo, mbCancel], 0) of
                    mrYes: begin
                              Post;
                         end;
                    mrCancel: Cancel;
               end;
end;

procedure TGB8030S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB8030S := nil;
     Action := caFree;
end;

procedure TGB8030S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
     GB8030S.Close;
end;

procedure TGB8030S.bbt_QueryClick(Sender: TObject);
begin
     {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
     s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

     gJobtype := JobType1Check(rg_Jobtype1.ItemIndex);
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                |
//#|      Description     : 당직비내역테이블을 조회한다.(8030T에서 필요함)      |
//#|      Relational Table: GBONWATT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
     with CDSet1 do
     begin
          try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('   SELECT  A.*,  ');
               Sql.Add('             /*성명*/               B.NM                NM,          ');
               Sql.Add('             /*주민번호*/           B.SSN               SSN,         ');
               Sql.Add('             /*대분직종-파트*/      B.JOBTYPE1_CD       JOBTYPE1_CD, ');
               Sql.Add('             /*직종*/               B.JOBTYPE_CD        JOBTYPE_CD,  ');
               Sql.Add('             /*직급*/               B.POSRK_CD          POSRK_CD,    ');
               Sql.Add('             /*호봉*/               B.NEW_PYSTEP        PYSTEP,      ');
               Sql.Add('             /*책임회계단위*/       B.COST_UNT_CD       COST_UNT_CD  ');
               Sql.Add('   FROM GBONWATT A, GBSALBCT B                                       ');
               Sql.Add('   WHERE 1   =   1   ');
               if Trim(ed_Nm.Text) <> '' then
                    Sql.Add('     AND B.NM LIKE ' + '''' + Trim(ed_Nm.Text) + '%'' ');
               if Trim(ed_Id.Text) <> '' then
                    Sql.Add('     AND B.ID LIKE ' + '''' + Trim(ed_Id.Text) + '%'' ');
               if Trim(gJobtype) <> '' then
                    Sql.Add('     AND B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''', B.JOBTYPE1_CD )     ');
               if Trim(s_YM) <> '' then
                    Sql.Add('     AND A.YR_MON LIKE ' + '''' + s_YM + '%''   ');
               Sql.Add('     AND A.ID     = B.ID                                             ');
               if Length(Trim(cbx_CostNm.Text)) > 0 then {입력부서에 값이 있으면}
                    Sql.Add('     AND A.INPUT_DEPT = ISNULL(' + '''' + Trim(st_DeptCD[cbx_CostNm.ItemIndex]) + ''', A.INPUT_DEPT )        ');
               memo1.Text := Sql.Text;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
     if CDSet1.RecordCount < 1 then
     begin
          if MessageDlg('해당 자료가 없습니다. 신규로 입력하시겠습니까?.',
               mtInformation, [mbYes, mbNo], 0) = mrYes then
          begin
               bbt_InsertClick(nil);
               bbt_Save.Enabled := True;
               DBGridEH1.SelectedField := CDSet1ID;
               DBGridEH1.EditorMode := True;
               DBGridEH1.SetFocus;
          end;
     end
     else
     begin
          bbt_Delete.Enabled := True;
          bbt_Save.Enabled := True;
          DBGridEH1.SetFocus;
     end;
end;

procedure TGB8030S.bbt_InsertClick(Sender: TObject);
begin
     if cbx_CostNm.ItemIndex < 0 then
     begin
//    CDSet1.UndoLastChange(True) ;
          ShowMessage('입력부서를 선택하십시요');
          cbx_CostNm.SetFocus;
          Exit;
     end;
(*
  if CDSet1.Active = False then
  begin
    {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
    s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

    gJobtype := JobType1Check(rg_JOBTYPE1.ItemIndex );

    EP1.SelectRPC.Params.ParamByName('YR_MON_i').Value := s_YM;
    EP1.SelectRPC.Params.ParamByName('iID').value := ed_Id.Text;
    EP1.SelectRPC.Params.ParamByName('JOBTYPE1_CD_i').value := gJobtype;
    EP1.SelectRPC.Params.ParamByName('NM_i').value:= ed_Nm.Text;
    EP1.SelectRPC.Params.ParamByName('INPUT_DEPT_i').Value
                    := st_DeptCD[cbx_CostNm.ItemIndex];
    CDSet1.Active := True;
  end;
*)
     if CDSet1.Active = False then
     begin
          ShowMessage('먼저 조회를 하시기 바랍니다.');
          Exit;
     end;

     bbt_Delete.Enabled := True;
     bbt_Save.Enabled := True;
     CDSet1.Append;
     DBGridEH1.SelectedField := CDSet1ID;
     DBGridEH1.EditorMode := True;
     DBGridEH1.SetFocus;
end;

procedure TGB8030S.bbt_DeleteClick(Sender: TObject);
begin
     if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
     begin
          iResult := '';
          if not (CDSet1.State in [DsEdit, DsInsert]) then
          begin
               iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBONWATT');
               if iResult = 'OK' then
                    CDSet1.Delete;
               if CDSet1.RecordCount < 1 then
               begin
                    bbt_Delete.Enabled := False;
               end;
               bbt_QueryClick(nil);
          end
          else
          begin
               if MessageDlg('현재 작업이 입력및수정상태입니다. 그래도 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
                    CDSet1.Cancel;
          end;
     end;
end;

procedure TGB8030S.bbt_SaveClick(Sender: TObject);
begin
     if CDSet1.State in [DsEdit, DsInsert] then
     begin
          case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
               [mbYes, mbNo], 0) of
               mrYes: begin
                         CDSet1.Post;
                    end;
               mrNo: CDSet1.Cancel;
          end;
          cbx_CostNm.SetFocus;
     end;
end;

procedure TGB8030S.bbt_8030RClick(Sender: TObject);
begin
  {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
     try
          s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

          gJobtype := JobType1Check(rg_Jobtype1.ItemIndex);

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                |
//#|      Description     : 당직비내역테이블을 조회한다.(8030B에서 필요함)      |
//#|      Relational Table: GBONWATT, GBSALBCT, GBPYNMMT                        |
//#+----------------------------------------------------------------------------+
          GB8030R := TGB8030R.Create(Application);
          GB8030R.QuickRep1.PreviewInitialState := wsMaximized;
          with GB8030R do
          begin
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.ADD('  SELECT                                                             ');
                    Sql.ADD('           /* Y */ /*개인번호*/   A.ID                ID,            ');
                    Sql.ADD('           /*년월*/               A.YR_MON            YR_MON,        ');
                    Sql.ADD('           /*입력부서*/           A.INPUT_DEPT        INPUT_DEPT,    ');
                    Sql.ADD('           /*성명*/               B.NM                NM,            ');
                    Sql.ADD('           /*주민번호*/           B.SSN               SSN,           ');
                    Sql.ADD('           /*직종*/               B.JOBTYPE_CD        JOBTYPE_CD,    ');
                    Sql.ADD('           /*직급*/               B.POSRK_CD          POSRK_CD,      ');
                    Sql.ADD('           /*호봉*/               B.NEW_PYSTEP        NEW_PYSTEP,    ');
                    Sql.ADD('           /*은행구좌번호*/       B.PY_BOOK_1         PY_BOOK_1,     ');
                    Sql.ADD('           /*지급은행1*/          B.PY_BNK_CD1        PY_BNK_CD1,    ');
                    Sql.ADD('           /*책임회계단위*/       B.COST_UNT_CD       COST_UNT_CD,   ');
                    Sql.ADD('           /*일직비*/             C.ITM_MN            IL_ITM_MN,     ');
                    Sql.ADD('           /*일직*/               A.ONWATCH1          ONWATCH1,      ');
                    Sql.ADD('           /*숙직비*/             D.ITM_MN            SUK_ITM_MN,    ');
                    Sql.ADD('           /*숙직*/               A.ONWATCH2          ONWATCH2,      ');
                    Sql.ADD('                                  E.ITM_MN            SUK_ITM_MN2,   ');
                    Sql.ADD('                                  A.ONWATCH3          ONWATCH3       ');
                    Sql.ADD('  FROM GBONWATT A, GBSALBCT B, GBPYNMMT C, GBPYNMMT D,GBPYNMMT E     ');
                    Sql.ADD('  WHERE A.YR_MON LIKE ''' + Trim(s_YM) + '%''                            ');
                    if Trim(cbx_CostNm.Text) <> '' then
                         Sql.ADD('    AND A.INPUT_DEPT = ''' + Trim(st_DeptCD[cbx_CostNm.ItemIndex]) + '''         ');
                    Sql.ADD('    AND B.ID     = A.ID                                              ');
                    if Trim(gJobtype) <> '' then
                         Sql.ADD('    AND B.JOBTYPE1_CD = ''' + Trim(gJobtype) + '''      ');
                    Sql.ADD('    AND C.ITM_LAR_CD = ''EG''                                        ');
                    Sql.ADD('    AND C.ITM_SMA_CD = ''IL''                                         ');
                    Sql.ADD('    AND D.ITM_LAR_CD = ''EG''                                         ');
                    Sql.ADD('    AND D.ITM_SMA_CD = ''SUK''                                        ');
                    Sql.ADD('    AND E.ITM_LAR_CD = ''EG''                                         ');
                    Sql.ADD('    AND E.ITM_SMA_CD = ''SAIL''                                       ');
                    Sql.ADD('    ORDER BY A.INPUT_DEPT, A.ID   ');
                    Open;
                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         GB8030R.Close;
                         GB8030R.Free;
                         Exit;
                    end;
               end;
          end;

     {system-date를 가져와서 레포트에 찍는 루틴}

          GBDMS.CDSet_Sysdate.Active := True;
          GB8030R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
          s_Year := IntToStr(sped_Year.Value);
          s_Mon := IntToStr(sped_Mon.Value);
          GB8030R.qrlb_Y_M.Caption := s_Year + '년 ' + s_Mon + '월 ';
          GBDMS.CDSet_Sysdate.Active := False;
          if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
               GB8030R.QuickRep1.Preview
          else
               GB8030R.QuickRep1.Print;

          GB8030R.Close;
     finally
     end;
end;

procedure TGB8030S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then
     begin
          if Length(Trim(cbx_CostNm.Text)) = 0 then
               Exit;

          if cbx_CostNm.DroppedDown then
          begin
               cbx_CostNm.DroppedDown := False;
               bbt_QueryClick(Sender);
          end
          else
          begin
               cbx_CostNm.DroppedDown := True;
               Key := #0;
          end;
     end;
end;

procedure TGB8030S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then
          SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0);
(*
  if Key = #13 then
  begin
    if ( DBGridEH1.SelectedField = CDSet1ID ) and
       ( CDSet1.State in [dsInsert, dsEdit] ) then
    begin
      {Duplication check}
      CDSet2.CloneCursor( CDSet1, False );
      if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0],[loCaseInsensitive]) then
      begin
        ShowMessage('같은 개인번호가 존재합니다.');
        CDSet1.delete;
        Exit;
      end;

      Screen.Cursor := crSqlWait;
      GBDMS.CDSet_Comm.Active := False;
      GBDMS.EP_Comm.SelectRPC.Params.ParamByName('iID').Value := CDSet1ID.Value ;
      GBDMS.CDSet_Comm.Active := True;
      Screen.Cursor := crArrow;

      if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
      begin
        ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
        DBGridEH1.SelectedIndex := 0;
        DBGridEH1.EditorMode := True;
        DBGridEH1.Setfocus;
        Exit;
      end
      else  {급여마스터에 해당 직원이 있을 경우}
      begin
        CDSet1NM.ReadOnly         := False;
        CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
        CDSet1NM.ReadOnly         := True;

        CDSet1SSN.ReadOnly         := False;
        CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
        CDSet1SSN.ReadOnly         := True;

        CDSet1JOBTYPE1_CD.Value := GBDMS.CDSet_CommJOBTYPE1_CD.Value;
        CDSet1JOBTYPE_CD.Value  := GBDMS.CDSet_CommJOBTYPE_CD.Value;
        CDSet1POSRK_CD.Value    := GBDMS.CDSet_CommPOSRK_CD.Value;
        CDSet1PYSTEP.Value      := GBDMS.CDSet_CommNEW_PYSTEP.Value;
        CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
      end;

      {기 입력된 당직비 데이터 확인}

      DBGridEH1.SelectedField := CDSet1ONWATCH1;
    end
    else if ( DBGridEH1.SelectedField = CDSet1ONWATCH1 ) then
    begin
      DBGridEH1.SelectedField := CDSet1ONWATCH2 ;
    end
    else if DBGridEH1.SelectedField = CDSet1ONWATCH2 then
    begin
      CDSet1.Append;
      DBGridEH1.SelectedField := CDSet1ID ;
    end
    else {그외의 자리에서 ENTER를 누르면}
    begin
      DBGridEH1.SelectedField := CDSet1ID ;
    end;

    DBGridEH1.EditorMode := True;
    DBGridEH1.SetFocus;

  end;
*)
end;

procedure TGB8030S.CDSet1NewRecord(DataSet: TDataSet);
begin
     if cbx_CostNm.ItemIndex < 0 then
     begin
          ShowMessage('부서를 선택하십시요');
          cbx_CostNm.SetFocus;
          Exit;
     end;

     CDSet1INPUT_DEPT_NAME.ReadOnly := False;
  //CDSet1INPUT_DEPT_NAME.Value := st_DeptCD[cbx_CostNm.ItemIndex];
     CDSet1INPUT_DEPT_NAME.ReadOnly := True;

  {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
     s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

     CDSet1YR_MON.Value := s_YM;
     CDSet1INPUT_DEPT.Value := st_DeptCD[cbx_CostNm.ItemIndex];
     CDSet1EDIT_ID.Value := s_UserId; {추후 수정해야 함}


     DBGridEH1.SelectedField := CDSet1ID;
     DBGridEH1.EditorMode := True;
     DBGridEH1.SetFocus;

     bbt_Save.Enabled := True;
end;

procedure TGB8030S.DBSumList1SumListChanged(Sender: TObject);
begin
     if CDSet1.Active then
     begin
     // 합계건수
          st_Cnt.Caption := IntToStr(CDSet1.RecordCount);
          st_Onwatch1.Caption := format('%10.0n', [DBSumList1.SumCollection.items[0].SumValue]);
          st_Onwatch2.Caption := format('%10.0n', [DBSumList1.SumCollection.items[1].SumValue]);
          st_Onwatch3.Caption := format('%10.0n', [DBSumList1.SumCollection.items[2].SumValue]);
     end;
end;

procedure TGB8030S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated 또는 Lookup된 column은 정렬이 안된다.}
     if not (Column.Field.Calculated or Column.Field.Lookup) then
     begin
          CDSet1.IndexName := Column.Field.FieldName;
          DBGridEH1.ShowHint := False;
     end
     else
     begin
          DBGridEH1.ShowHint := True;
          DBGridEH1.Hint := '정렬이 안됩니다.';
     end;
end;


procedure TGB8030S.DBGEH_ChkDupDblClick(Sender: TObject);
begin
     DBGEH_ChkDup.Visible := False;
     CDSet_ChkDup.Active := False;
end;

procedure TGB8030S.ed_IdKeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then {Enter키를 누르면}
          bbt_QueryClick(Sender);
end;

procedure TGB8030S.DBGridEH1ColExit(Sender: TObject);
begin
     i_tmp := DBGridEH1.SelectedIndex;
end;

procedure TGB8030S.CDSet1IDChange(Sender: TField);
begin
     if Length(CDSet1ID.Value) = 0 then
          Exit;

  {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
     s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

     {기 입력된 당직비 데이터 확인}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBONWATT8031                                |
//#|      Description     : 당직비내역테이블을 조회한다.                        |
//#|                        (8030T에서 필요함 - 개인번호 중복 체크용            |
//#|      Relational Table: GBONWATT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
     with CDSet_ChkDup do
     begin
          try
               Sql.Clear;
               Sql.Add('  SELECT    /* Y */ /*개인번호*/   A.ID                ID,          ');
               Sql.Add('            /*년월*/               A.YR_MON            YR_MON,      ');
               Sql.Add('            /*입력부서*/           A.INPUT_DEPT        INPUT_DEPT,  ');
               Sql.Add('            /*성명*/               B.NM                NM,          ');
               Sql.Add('            /*주민번호*/           B.SSN               SSN,         ');
               Sql.Add('            /*대분직종*/           B.JOBTYPE1_CD       JOBTYPE1_CD, ');
               Sql.Add('            /*직종*/               B.JOBTYPE_CD        JOBTYPE_CD,  ');
               Sql.Add('            /*직급*/               B.POSRK_CD          POSRK_CD,    ');
               Sql.Add('            /*호봉*/               B.NEW_PYSTEP        PYSTEP,      ');
               Sql.Add('            /*책임회계단위*/       B.COST_UNT_CD       COST_UNT_CD, ');
               Sql.Add('            /*일직*/               A.ONWATCH1          ONWATCH1,    ');
               Sql.Add('            /*숙직*/               A.ONWATCH2          ONWATCH2,    ');
               Sql.Add('            /*확인*/               A.APPR_YN           APPR_YN,     ');               
               Sql.Add('            /*수정일자*/           A.EDIT_DT           EDIT_DT,     ');
               Sql.Add('            /*수정자*/             A.EDIT_ID           EDIT_ID      ');
               Sql.Add('  FROM GBONWATT A, GBSALBCT B                                       ');
               Sql.Add('  WHERE A.YR_MON = ' + '''' + s_YM + ''' ');
               Sql.Add('    AND A.ID     = ' + '''' + CDSet1ID.Value + '''   ');
               Sql.Add('    AND A.INPUT_DEPT != ' + '''' + CDSet1INPUT_DEPT.Value + ''' ');
               Sql.Add('    AND B.ID     = A.ID                                             ');
               Open;
          finally
          end;
     end;
     if CDSet_ChkDup.RecordCount > 0 then {기 입력된 당직비 데이터 있다면}
     begin
          DBGEH_ChkDup.Visible := True;
          MessageDlg('개인번호' + CDSet1ID.Text + '의 당직비가 이미 존재합니다.'
               + #13 + '확인하십시요!',
               mtInformation, [mbOK], 0);
          Exit;
     end;


     if (CDSet1.State in [dsInsert, dsEdit]) then
     begin
          {Duplication check}
          CDSet2.Clone(CDSet1);
          if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0], [loCaseInsensitive]) then
          begin
               ShowMessage('같은 개인번호가 존재합니다.');
               CDSet1.delete;
               Exit;
          end;

          GBDMS.CDSet_Comm_Open_Procedure(Trim(CDSet1ID.Value));

          if GBDMS.CDSet_Comm.RecordCount < 1 then {급여마스터에 해당직원이 없다면}
          begin
               ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
               CDSet1ID.Clear;
               Abort;
(*             DBGridEH1.SelectedIndex := i_tmp ;
               DBGridEH1.EditorMode := True;
               DBGridEH1.Setfocus;*)
               Exit;
          end
          else {급여마스터에 해당 직원이 있을 경우}
          begin
               if (Length(GBDMS.CDSet_CommRET_DT.Value) > 0) then
               begin
                    if MessageDlg('퇴직자입니다. 계속하시겠습니까?', mtWarning, [mbYes, mbNo], 0) = mrNo then
                    begin
                         CDSet1ID.Clear;
                         Abort;
                         Exit;
                    end;
               end;

               CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
               CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
               CDSet1JOBTYPE1_CD.Value := GBDMS.CDSet_CommJOBTYPE1_CD.Value;
               CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
               CDSet1POSRK_CD.Value := GBDMS.CDSet_CommPOSRK_CD.Value;
               CDSet1PYSTEP.Value := GBDMS.CDSet_CommNEW_PYSTEP.Value;
               CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
          end;
          DBGridEH1.EditorMode := True;
          DBGridEH1.SetFocus;
     end;
end;

procedure TGB8030S.DS1StateChange(Sender: TObject);
begin
     if CDSet1.State in [DsEdit] then
          Table_State := 'E'
     else if CDSet1.State in [DsInsert] then
          Table_State := 'I'
     else
          Table_State := 'A';
end;

procedure TGB8030S.CDSet1BeforePost(DataSet: TDataSet);
begin
     CDSet1.FieldByName('YR_MON').AsString := YmToYmm(sped_Year.Text, sped_Mon.Text);
     CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet1.FieldByName('DEPT_SEQ').Value := 0;
     GBDMS.CDSet_Sysdate.Active := False;

     if DBGEH_ChkDup.Visible then DBGEH_ChkDup.Visible := False;

     if CDSet1.State in [DsEdit] then
          iResult := FAllTableFieldUpdateQuery_I(CDSet1, 'GBONWATT')
     else if CDSet1.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBONWATT');
     Memo1.Text := iResult;
     if iResult <> 'OK' then CDSet1.Cancel;
end;

procedure TGB8030S.FormKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB8030S.BitBtn1Click(Sender: TObject);
var
     i: LongInt;
     iRow, iCol: integer;
     Cnt: Integer;
begin
     if CDSet1.IsEmpty then
          exit;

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
               First;
               DisableControls;
               iRow := 1;
               Cnt := 1;

               for iCol := 0 to FieldCount - 1 do
               begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                    if (Fields[iCol].tag = 0) then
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
                         if (Fields[iCol].tag <> 0) then
                         begin
                              Continue;
                         end;

                         if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                         else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString, 7, 7))
                         else
                              AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                         Inc(Cnt);

                    end;
                    Next;
                    iRow := iRow + 1; //다음 row로 이동
               end;
          end;

     finally
          CDSet1.EnableControls;
          AdvExcel1.EndTable;
          AdvExcel1.Disconnect;
          Screen.Cursor := crDefault;
     end;
end;

procedure TGB8030S.BitBtn2Click(Sender: TObject);
var
   m_JOBTYPE1_CD, m_YM, m_ID, m_CLS_CD: string;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_JOBTYPE1_CD := '';
   m_YM := '';
   m_ID := '';
   m_CLS_CD := '';

   m_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);
//   m_SDTE := sped_Year.Text + sped_Mon.Text;
//   m_EDTE := DateToStr2(DTP2.Date);

   m_JOBTYPE1_CD := JobType1Check(rg_Jobtype1.ItemIndex);


{
   // 조회조건 소속부서
   if (rg_Jobtype1.ItemIndex = 0) then
      m_JOBTYPE1_CD := ''
   else if (rg_Jobtype1.ItemIndex = 1) or
      m_DEPT_CD := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
}
   //개인별조회
   if (Trim(ed_ID.Text) = '') then
      m_ID := ''
   else
      m_ID := Trim(ed_ID.Text);

   try
      Screen.Cursor := crHourGlass;

      with ADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add(' UPDATE GBONWATT SET ');
         Sql.Add('  APPR_YN = ''Y'' ');
         Sql.Add(' WHERE 1 = 1 ');
         if Length(Trim(cbx_CostNm.Text)) > 0 then {입력부서에 값이 있으면}
            Sql.Add('     AND INPUT_DEPT = ISNULL(' + '''' + Trim(st_DeptCD[cbx_CostNm.ItemIndex]) + ''', INPUT_DEPT )        ');
         if (Trim(s_YM) <> '') then
            Sql.Add(' AND YR_MON LIKE ' + '''' + Trim(m_YM) + '%'' ');
         if Trim(m_ID) <> '' then
            Sql.Add(' AND ID = ''' + m_ID + ''' ');
         if Trim(m_JOBTYPE1_CD) <> '' then
            Sql.Add(' AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(m_JOBTYPE1_CD) + ''', JOBTYPE1_CD )     ');
         ExecSql;
      end;
      bbt_QueryClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGB8030S.BitBtn3Click(Sender: TObject);
var
   m_JOBTYPE1_CD, m_YM, m_ID, m_CLS_CD: string;
begin
   if CDSet1.IsEmpty then
      Exit;
   m_JOBTYPE1_CD := '';
   m_YM := '';
   m_ID := '';
   m_CLS_CD := '';

   m_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);
//   m_SDTE := sped_Year.Text + sped_Mon.Text;
//   m_EDTE := DateToStr2(DTP2.Date);

   m_JOBTYPE1_CD := JobType1Check(rg_Jobtype1.ItemIndex);


{
   // 조회조건 소속부서
   if (rg_Jobtype1.ItemIndex = 0) then
      m_JOBTYPE1_CD := ''
   else if (rg_Jobtype1.ItemIndex = 1) or
      m_DEPT_CD := Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex, 1]);
}
   //개인별조회
   if (Trim(ed_ID.Text) = '') then
      m_ID := ''
   else
      m_ID := Trim(ed_ID.Text);

   try
      Screen.Cursor := crHourGlass;

      with ADOQuery1 do
      begin
         Sql.Clear;
         Sql.Add(' UPDATE GBONWATT SET ');
         Sql.Add('  APPR_YN = ''N'' ');
         Sql.Add(' WHERE 1 = 1 ');
         if Length(Trim(cbx_CostNm.Text)) > 0 then {입력부서에 값이 있으면}
            Sql.Add('     AND INPUT_DEPT = ISNULL(' + '''' + Trim(st_DeptCD[cbx_CostNm.ItemIndex]) + ''', INPUT_DEPT )        ');
         if (Trim(s_YM) <> '') then
            Sql.Add(' AND YR_MON LIKE ' + '''' + Trim(m_YM) + '%'' ');
         if Trim(m_ID) <> '' then
            Sql.Add(' AND ID = ''' + m_ID + ''' ');
         if Trim(m_JOBTYPE1_CD) <> '' then
            Sql.Add(' AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(m_JOBTYPE1_CD) + ''', JOBTYPE1_CD )     ');
         ExecSql;
      end;
      bbt_QueryClick(nil);
   finally
      Screen.Cursor := crDefault;
   end;
end;

end.

