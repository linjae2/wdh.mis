unit GB2291T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGridEH, Spin, Mask,Variants,
  DBGrids, Db, DBClient, DBSumLst, ADODB, BaseGrid, AdvGrid, DBAdvGrd,
  AdvCGrid;

type
  TGB2291S = class(TForm)
    bbt_Query: TBitBtn;
    Label10: TLabel;
    Label1: TLabel;
    Panel1: TPanel;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    Panel2: TPanel;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    ed_Id: TEdit;
    DS1: TDataSource;
    bbt_Insert: TBitBtn;
    Label2: TLabel;
    ed_Nm: TEdit;
    cbx_CostNm: TComboBox;
    Label3: TLabel;
    DBSL_Result: TDBSumList;
    Panel3: TPanel;
    lb_1: TLabel;
    lb_2: TLabel;
    lb_Tot_Time: TLabel;
    lb_Tot_Out: TLabel;
    lb_3: TLabel;
    lb_Tot_Ipw: TLabel;
    Label4: TLabel;
    lb_Tot_Sum: TLabel;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1Ca_Mn_Sum: TFloatField;
    CDSet1LU_ID_NAME: TStringField;
    CDSet1LU_ID_SSN: TStringField;
    Memo1: TMemo;
    CDSet1ID: TStringField;
    CDSet1ACT_YR_MON: TStringField;
    CDSet1ADTRT_MN: TBCDField;
    CDSet1OTRT_MN: TBCDField;
    CDSet1ADTRT_TM: TIntegerField;
    CDSet1OTRT_TM: TIntegerField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1TMPAMT: TBCDField;
    CDSet1DOC_MN: TBCDField;
    CDSet1NEW_DOC_MN: TBCDField;
    CDSet1HOLY_DOC_MN: TBCDField;
    CDSet1DOC_PM_MN: TBCDField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    StatusBar1: TStatusBar;
    Sgdt_Grid: TAdvStringGrid;
    AdvColumnGrid1: TAdvColumnGrid;
    DBAdvStringGrid1: TDBAdvStringGrid;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_IdExit(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure CDSet1IDChange(Sender: TField);
    procedure ed_IdChange(Sender: TObject);
    procedure ed_NmChange(Sender: TObject);
    procedure ed_IdKeyPress(Sender: TObject; var Key: Char);
    procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
    procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Sgdt_GridKeyPress(Sender: TObject; var Key: Char);
    procedure Sgdt_GridCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure Sgdt_GridCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure Sgdt_GridCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: String; var Valid: Boolean);
  private
    { Private declarations }
    s_YM : String;
    st_DeptCd : TStringList;
    iResult : String;
    procedure Grid_Title_Setting_Procedure;
    procedure Data_Grid_Setting_Procedure;
    procedure ColSum_Compute_Procedure;
  public
    { Public declarations }
  end;

var
  GB2291S: TGB2291S;

implementation

uses GBDMT, mUtils, GB1112T, GASPLHT, PCLASS2, GB2290T;

{$R *.DFM}

procedure TGB2291S.FormShow(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;

  With GBDMS.CDSet098 do
  begin
     if Active = False then Active := True;
     First;
     While Not Eof do
     begin
          cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
          st_DeptCd.Add(FieldByName('CCD').AsString);
          Next;
     end;
  end;

  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
  cbx_CostNm.ItemIndex := 0;

  {system time을 지정진료년월에 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
  sped_Mon.Value  := GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
  GBDMS.CDSet_Sysdate.Active := False;
  Grid_Title_Setting_Procedure;
end;

procedure TGB2291S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    Post;
                end;
        mrCancel : Cancel;
    end;
end;

procedure TGB2291S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2291S := nil;
  Action := caFree;
end;

procedure TGB2291S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  Close;
end;


procedure TGB2291S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if  (key = vk_Return) and ( Length(ed_Id.Text) = 5 ) then begin
     bbt_QueryClick(Sender);  {5자리이면서 Enter키를 치면 bbt_Query call}
  end;
end;

procedure TGB2291S.ed_IdExit(Sender: TObject);
begin
  if ( Length( ed_Id.Text) > 0 ) and
     ( Length( ed_Id.Text) < 5 ) then
    begin
      MessageDlg( '개인번호 5자리를 정확히 입력하십시요',mtWarning, [mbOK], 0 );
      ed_Id.Clear;
      ed_Id.SetFocus;
      Exit;
    end;
end;

procedure TGB2291S.bbt_QueryClick(Sender: TObject);
var
  s_Dept : String;
begin
     Grid_Title_Setting_Procedure;
     {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
     s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSPACUT2290T                               |
//#|      Description     : 지정진료누적사항테이블을 조회한다.(2290T)에서 필요  |
//#|      Relational Table: GBSPACUT                                            |
//#+----------------------------------------------------------------------------+
     with CDSet1 do
     begin
          Try
               memo1.Text := '';
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               if ( Trim(cbx_CostNm.Text) = '' ) then
                   s_Dept := ''
               else
                   s_Dept := st_DeptCD[cbx_CostNm.ItemIndex];

               Sql.Add('  SELECT  A.*,  ');
               Sql.Add('           /*성명*/                    B.NM                NM,               ');
               Sql.Add('           /*주민번호*/                B.SSN               SSN,              ');
               Sql.Add('           /*직종*/                    B.JOBTYPE_CD        JOBTYPE_CD,       ');
               Sql.Add('           /*직급*/                    B.POSRK_CD          POSRK_CD,         ');
               Sql.Add('           /*호봉*/                    B.NEW_PYSTEP        NEW_PYSTEP,       ');
               Sql.Add('           /*부서*/                    B.COST_UNT_CD       COST_UNT_CD       ');
               Sql.Add('    FROM  GBSPACUT A, GBSALBCT B                                             ');
               Sql.Add('   WHERE  A.ACT_YR_MON =' + '''' + Trim(s_YM) + '''   ');
               if Trim(ed_Id.Text) <> '' then
               Sql.Add('     AND  A.ID         = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID )    ');
               if Trim(ed_Nm.Text) <> '' then
               Sql.Add('     AND  B.NM  LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', B.NM )||''%'' ');
               if Trim(s_Dept) <> '' then
               Sql.Add('     AND  B.COST_UNT_CD  = ISNULL(' + '''' + Trim(s_Dept) + ''', B.COST_UNT_CD )   ');
               Sql.Add('     AND  A.ID           = B.ID                                              ');
               Memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('조회된 내용이 없습니다!');
     end
     else
     begin
          bbt_Delete.Enabled := True;
          bbt_Save.Enabled   := True;
     end;
     Data_Grid_Setting_Procedure;
end;

procedure TGB2291S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('먼저 조회를 하시기 바랍니다.');
    Exit;
  end;
     CDSet1.Append;
     bbt_Delete.Enabled := True;
     bbt_Save.Enabled   := True;

     //Sgdt_Grid.Addrow;
     //Sgdt_Grid.AddCheckBox(1, Sgdt_Grid.RowCount,True,True);
     //Sgdt_Grid.SelectRange(2,2,Sgdt_Grid.RowCount,Sgdt_Grid.RowCount);
     //Sgdt_Grid.SetFocus;
end;

procedure TGB2291S.bbt_DeleteClick(Sender: TObject);
var  iResult : String;
begin
     if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
     begin
          iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBSPACUT');;
          if iResult = 'OK' then CDSet1.Delete;

          if CDSet1.RecordCount < 1 then
          begin
               bbt_Delete.Enabled := False;
          end
     end;
end;

procedure TGB2291S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                    CDSet1.Post;
              end;
      mrNo : CDSet1.Cancel;
  end;
end;

procedure TGB2291S.CDSet1IDChange(Sender: TField);
begin
  {Duplication check}
     if CDSet1.State in [DsInsert,DsEdit] then
     begin
     CDSet2.Clone( CDSet1);
     if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0],[loCaseInsensitive]) then
     begin
          ShowMessage('같은 개인번호가 존재합니다.');
          CDSet1.delete;
          //SendMessage(DBGridEH1.Handle,WM_KEYDOWN, VK_HOME, 1);
          Exit;
     end;
     end;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSALBCTJOBTYPE1                            |
//#|      Description     : 급여기본정보테이블을 조회한다. (대분직종으로 조회시 사용)    |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
     if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
     if GBDMS.CDSet008.Active = False then GBDMS.CDSet008.Active := True;
     with GBDMS.CDSet_Job1 do
     begin
          Try
               Screen.Cursor := crSqlWait;
               Close;
               //GBDMS.EP_Job1.SelectRPC.Params.ParamByName('iID').Value := CDSet1ID.Value ;
               {교수직만 선택하려고 '3'을 대입한다.}
               //GBDMS.EP_Job1.SelectRPC.Params.ParamByName('JOBTYPE1_CD_i').Value := '3';
               Parameters.ParamByName('JOBTYPE1_CD_IN').Value := '3';
               Parameters.ParamByName('ID_IN').Value := CDSet1ID.Value ;
               Open;
          Finally
               Screen.Cursor := crArrow;
          end;
     end;

     if GBDMS.CDSet_Job1.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
     begin
          ShowMessage('해당 개인번호의 교수가 급여마스터에 없습니다');
          //    CDSet1.delete;
          Abort;
          Exit;
     end
     else  {급여마스터에 해당 직원이 있을 경우}
     begin
          CDSet1NM.ReadOnly         := False;
          CDSet1NM.Value := GBDMS.CDSet_Job1NM.Value;
          CDSet1NM.ReadOnly         := True;

          CDSet1SSN.ReadOnly         := False;
          CDSet1SSN.Value := GBDMS.CDSet_Job1SSN.Value;
          CDSet1SSN.ReadOnly         := True;

          CDSet1JOBTYPE_CD.ReadOnly := False;
          CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_Job1JOBTYPE_CD.Value;
          CDSet1JOBTYPE_CD.ReadOnly := True;

          CDSet1COST_UNT_CD.ReadOnly:= False;
          CDSet1COST_UNT_CD.Value := GBDMS.CDSet_Job1COST_UNT_CD.Value;
          CDSet1COST_UNT_CD.ReadOnly:= True;

          CDSet1POSRK_CD.ReadOnly   := False;
          CDSet1POSRK_CD.Value := GBDMS.CDSet_Job1POSRK_CD.Value;
          CDSet1POSRK_CD.ReadOnly   := True;
     end;
end;

procedure TGB2291S.CDSet1NewRecord(DataSet: TDataSet);
begin
  {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
  s_YM := YmToYmm(sped_Year.Text, sped_Mon.Text);

  CDSet1ACT_YR_MON.Value := s_YM;
  CDSet1EDIT_ID.Value := s_UserId; {작업자 개인번호}
  bbt_Save.Enabled := True;
end;

procedure TGB2291S.ed_IdChange(Sender: TObject);
begin
  if Length( ed_Nm.Text ) > 0 then
    GB2290S.ed_Nm.Clear;
end;

procedure TGB2291S.ed_NmChange(Sender: TObject);
begin
  if Length( ed_Id.Text ) > 0 then
    GB2290S.ed_Id.Clear;
end;

procedure TGB2291S.ed_IdKeyPress(Sender: TObject; var Key: Char);
begin
  if key = #13 then
    bbt_QueryClick(Sender);
end;

procedure TGB2291S.ed_NmKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) and (Length(Trim(ed_NM.Text)) > 0) then
  begin
    GB1112S := TGB1112S.Create(Self);
    Try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         GB1112S := TGB1112S.Create(Application);
         with GB1112S.CDSetnm do
         begin
               Sql.Clear;
               Sql.Add(' SELECT * FROM GAINSAMT ');
               Sql.Add(' WHERE NM LIKE ' + '''' + Trim(ed_Nm.Text) + '%'' ');
               Open;
         end;
    finally
         GASPLHS.Hide;
         GASPLHS.Free;
    end;

    if GB1112S.CDSetnm.IsEmpty then
    begin
      ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 '+#13+
                  '인사마스터에 없습니다 !');
      GB1112S.Free;
      Exit;
    end;

    if ( GB1112S.CDSetnm.RecordCount = 1 ) then
    begin
      ed_Id.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      if not CDSet1.Active then
      begin
        ShowMessage('먼저 조회 후 입력하십시요.');
      end
      else
      begin
        CDSet1.Append;
        CDSet1.Edit;
        CDSet1ID.Value := GB1112S.CDSetnmID.Value ;
      end;
      GB1112S.Free;
      Exit;
    end;

    //동명이인이 있을 경우 화면을 띄운다
    if GB1112S.ShowModal = mrOk then
    begin
      ed_Id.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      if not CDSet1.Active then
      begin
        ShowMessage('먼저 조회 후 입력하십시요.');
      end
      else
      begin
        CDSet1.Append;
        CDSet1.Edit;
        CDSet1ID.Value := GB1112S.CDSetnmID.Value ;
      end;
    end;
    GB1112S.Free;
  end;
end;

procedure TGB2291S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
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
        Key := #0 ;
      end;
   end;
end;

procedure TGB2291S.CDSet1CalcFields(DataSet: TDataSet);
begin
  {계산된 잔액을 보여주기 위한 식}
  CDSet1Ca_Mn_Sum.Value := ( CDSet1OTRT_MN.Value +
                             CDSet1ADTRT_MN.Value );
end;

procedure TGB2291S.DBSL_ResultSumListChanged(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    // 합계건수
    lb_Tot_Time.Caption := format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
    lb_Tot_Out.Caption  := format('%16.0n',[DBSL_Result.SumCollection.items[1].SumValue]);
    lb_Tot_Ipw.Caption  := format('%16.0n',[DBSL_Result.SumCollection.items[2].SumValue]);
    lb_Tot_Sum.Caption  := format('%16.0n',[DBSL_Result.SumCollection.items[3].SumValue]);
  end;
end;

procedure TGB2291S.CDSet1AfterInsert(DataSet: TDataSet);
begin
     if CDSet1.State  in [DsInsert,DsEdit] then
     begin
          GBDMS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DT').AsString := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
          CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
          GBDMS.CDSet_Sysdate.Active := False;
          CDSet1.FieldByName('ACT_YR_MON').AsString := YmToYmm(sped_Year.Text, sped_Mon.Text);
     end;
end;

procedure TGB2291S.CDSet1BeforePost(DataSet: TDataSet);
begin
     if CDSet1.State in [DsInsert] then
     begin
        iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBSPACUT');
     end
     else if CDSet1.State in [DsEdit] then
     begin
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GBSPACUT');
     end;
     if iResult <> 'OK' then CDSet1.Cancel;
end;

procedure TGB2291S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;


procedure TGB2291S.Grid_Title_Setting_Procedure;
var
  iRow,iCol : integer;
begin
  with  Sgdt_Grid do
  begin
    for iCol := 1 to ColCount - 1 do
    begin
      for iRow := 1 to RowCount - 1 do
      begin
          Cells[iCol,iRow] := '';
      end;
    end;
    //AddCheckBox(1, 1,True,True);
    Cells[ 2, 0] := '사  번';
    Cells[ 3, 0] := '성  명';
    Cells[ 4, 0] := '주민등록번호';
    Cells[ 5, 0] := '소 속 부 서';
    Cells[ 6, 0] := '호봉';
    Cells[ 7, 0] := '진 료 수 당';
    Cells[ 8, 0] := '감 정 수 당';
    Cells[ 9, 0] := '학 비 보 조';
    Cells[10, 0] := '선택진료수당';
    Cells[11, 0] := '선택진료연구보조비';
    Cells[12, 0] := '성 과 급';
    Cells[13, 0] := '합 계 금 액';
    RowCount := 2;
    For iCol := 0 to ColCount - 1 do
    begin
      AutoSizeGridColumnSync(Sgdt_Grid,iCol);
    end;
  end;
end;

procedure TGB2291S.Sgdt_GridKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(Sgdt_Grid.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;


procedure TGB2291S.Data_Grid_Setting_Procedure;
var
  nCol,nRow : Integer;
begin
    with CDSet1 do
    begin
      nRow := 1;
      First;
      While Not Eof do
      begin
        with Sgdt_Grid do
        begin
          AddCheckBox(1, nRow,True,True);
          Cells[ 2,nRow] := Trim(FieldByName('ID').AsString);
          Cells[ 3,nRow] := Trim(FieldByName('NM').AsString);
          Cells[ 4,nRow] := Trim(FieldByName('SSN').AsString);
          Cells[ 5,nRow] := Trim(FieldByName('COST_UNT_CD').AsString);
          Cells[ 6,nRow] := Trim(FieldByName('NEW_PYSTEP').AsString);
          Cells[ 7,nRow] := FormatFloat('###,##0',FieldByName('ADTRT_MN').AsFloat);
          Cells[ 8,nRow] := FormatFloat('###,##0',FieldByName('OTRT_MN').AsFloat);
          Cells[ 9,nRow] := FormatFloat('###,##0',FieldByName('TMPAMT').AsFloat);
          Cells[10,nRow] := FormatFloat('###,##0',FieldByName('DOC_MN').AsFloat);
          Cells[11,nRow] := FormatFloat('###,##0',FieldByName('NEW_DOC_MN').AsFloat);
          Cells[12,nRow] := FormatFloat('###,##0',FieldByName('HOLY_DOC_MN').AsFloat);
          Cells[13,nRow] := FormatFloat('###,##0',FieldByName('ADTRT_MN').AsFloat + FieldByName('OTRT_MN').AsFloat + FieldByName('TMPAMT').AsFloat
                                                + FieldByName('DOC_MN').AsFloat + FieldByName('NEW_DOC_MN').AsFloat + FieldByName('HOLY_DOC_MN').AsFloat);
          Cells[14,nRow] := 'N';
        end;
        INC(nRow);
        Sgdt_Grid.RowCount := nRow;
        Next;
      end;
      INC(nRow);
      Sgdt_Grid.RowCount := nRow;
      //ColSum_Compute_Procedure;
    end;
    For nCol := 2 to Sgdt_Grid.ColCount - 1 do
    begin
      AutoSizeGridColumnSync(Sgdt_Grid,nCol);
    end;
    Sgdt_Grid.ColWidths[14] := 0;
end;


procedure TGB2291S.Sgdt_GridCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then
     begin
        if State = True Then
           Sgdt_Grid.Cells[14,ARow] := 'Y'
        else
           Sgdt_Grid.Cells[14,ARow] := 'N';
     end;
end;

procedure TGB2291S.Sgdt_GridCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and
        ((ACol <> 3) and
         (ACol <> 4) and
         (ACol <> 5) and
         (ACol <> 6)) Then
        CanEdit := True;
end;

procedure TGB2291S.Sgdt_GridCellValidate(Sender: TObject; ACol,
  ARow: Integer; var Value: String; var Valid: Boolean);
begin
 if ((ARow > 0) and (ACol > 6)) then
 begin
  if Valid then
  begin
    if Trim(Sgdt_Grid.Cells[ 7,ARow]) = '' then Sgdt_Grid.Cells[ 7,ARow] := '0';
    if Trim(Sgdt_Grid.Cells[ 8,ARow]) = '' then Sgdt_Grid.Cells[ 8,ARow] := '0';
    if Trim(Sgdt_Grid.Cells[ 9,ARow]) = '' then Sgdt_Grid.Cells[ 9,ARow] := '0';
    if Trim(Sgdt_Grid.Cells[10,ARow]) = '' then Sgdt_Grid.Cells[10,ARow] := '0';
    if Trim(Sgdt_Grid.Cells[11,ARow]) = '' then Sgdt_Grid.Cells[11,ARow] := '0';
    if Trim(Sgdt_Grid.Cells[12,ARow]) = '' then Sgdt_Grid.Cells[12,ARow] := '0';
    Sgdt_Grid.Cells[ACol,ARow] := FormatFloat('###,##0',StrToFloat(Value));
    if StrToFloat(Value) <> 0 then
    begin
       Sgdt_Grid.Cells[14,ARow] := 'Y';
       Sgdt_Grid.SetCheckBoxState(1,ARow,True);
    end
    else
    begin
       Sgdt_Grid.Cells[14,ARow] := 'N';
       Sgdt_Grid.SetCheckBoxState(1,ARow,False);
    end;
    Sgdt_Grid.Cells[13,ARow] := FormatFloat('###,##0',StrToFloat(DeleteComma(Sgdt_Grid.Cells[ 7,ARow])) +
                                                      StrToFloat(DeleteComma(Sgdt_Grid.Cells[ 8,ARow])) +
                                                      StrToFloat(DeleteComma(Sgdt_Grid.Cells[ 9,ARow])) +
                                                      StrToFloat(DeleteComma(Sgdt_Grid.Cells[10,ARow])) +
                                                      StrToFloat(DeleteComma(Sgdt_Grid.Cells[11,ARow])) +
                                                      StrToFloat(DeleteComma(Sgdt_Grid.Cells[12,ARow])));

  end;
  //ColSum_Compute_Procedure;
 end
 else if ((ARow > 0) and (ACol = 2)) then
 begin
 end;
end;

procedure TGB2291S.ColSum_Compute_Procedure;
var
  nRow : Integer;
begin
      nRow := Sgdt_Grid.RowCount;
      Sgdt_Grid.Cells[ 6,nRow] := '합계금액';
      Sgdt_Grid.Cells[ 7,nRow] := FormatFloat('###,##0',Sgdt_Grid.ColumnSum( 7,2,nRow - 1));
      Sgdt_Grid.Cells[ 8,nRow] := FormatFloat('###,##0',Sgdt_Grid.ColumnSum( 8,2,nRow - 1));
      Sgdt_Grid.Cells[ 9,nRow] := FormatFloat('###,##0',Sgdt_Grid.ColumnSum( 9,2,nRow - 1));
      Sgdt_Grid.Cells[10,nRow] := FormatFloat('###,##0',Sgdt_Grid.ColumnSum(10,2,nRow - 1));
      Sgdt_Grid.Cells[11,nRow] := FormatFloat('###,##0',Sgdt_Grid.ColumnSum(11,2,nRow - 1));
      Sgdt_Grid.Cells[12,nRow] := FormatFloat('###,##0',Sgdt_Grid.ColumnSum(12,2,nRow - 1));
      Sgdt_Grid.Cells[13,nRow] := FormatFloat('###,##0',Sgdt_Grid.ColumnSum(13,2,nRow - 1));
      //INC(nRow);
      //Sgdt_Grid.RowCount := nRow;
end;

end.
