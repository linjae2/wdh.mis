unit GB9200T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
  ExtCtrls, Grids, DBGridEH, Db, DBClient, DBSumLst,DBCtrls, ADODB, Excels;

type
  TGB9200S = class(TForm)
    bbt_Insert: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Save: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    DBGridEH1: TDBGridEH;
    DS1: TDataSource;
    Label3: TLabel;
    ed_Nm: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    ed_Id: TEdit;
    StatusBar1: TStatusBar;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    DS2: TDataSource;
    dbed_COUNT: TDBEdit;
    dbed_Tot_Debt_Mony: TDBEdit;
    med_Ssn: TMaskEdit;
    Svdlg_File: TSaveDialog;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_Jobtype_Cd: TStringField;
    CDSet1Lu_Cost_Unt_Nm: TStringField;
    CDSet1ACPT_DT: TStringField;
    CDSet1DO_NO: TStringField;
    CDSet1DEBT_CLS: TStringField;
    CDSet1Lu_DebtNm: TStringField;
    CDSet1CREDIT_INST: TStringField;
    CDSet1DEBT_CTNT: TStringField;
    CDSet1DEBT_MONY: TFloatField;
    CDSet1DCSN_SNTC: TStringField;
    CDSet1Lu_RetClsNm: TStringField;
    CDSet1RET_CLS: TStringField;
    CDSet1GJ_CLS: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet2: TADOQuery;
    CDSet2CCOUNT: TIntegerField;
    CDSet2TOT_DEBT_MONY: TBCDField;
    Memo1: TMemo;
    CDSet3: TADOQuery;
    CDSet1REMARK: TStringField;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    bbt_Exit: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1IDChange(Sender: TField);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
  public
    { Public declarations }
  end;

var
  GB9200S: TGB9200S;

implementation

uses GBDMT, mUtils, GASPLHT, PCLASS2;

{$R *.DFM}

procedure TGB9200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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
     if GBDMS.CDSet_Code.Active = True then GBDMS.CDSet_Code.Active := False;
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

procedure TGB9200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9200S := nil;
  Action := caFree;
end;

procedure TGB9200S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9200S.Close;
end;

procedure TGB9200S.bbt_SaveClick(Sender: TObject);
begin
  if CDSet1.State in [DsEdit,DsInsert] then
  begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                    CDSet1.Post;
              end;
    mrNo : CDSet1.Cancel;
  end;
  end;
end;

procedure TGB9200S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBDEBTMT');
    if iResult = 'OK' then CDSet1.Delete;

    if CDSet1.RecordCount < 1 then
    begin
      bbt_Delete.Enabled := False;
      bbt_Save.Enabled   := False;
    end
  end;
end;

procedure TGB9200S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('먼저 조회를 하시기 바랍니다.');
    Exit;
  end;
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGridEH1.SelectedField := CDSet1ID;
  DBGridEH1.SetFocus;
end;

procedure TGB9200S.CDSet1NewRecord(DataSet: TDataSet);
begin
  DBGridEH1.SelectedIndex := 1;
  DBGridEH1.EditorMode := True;
  DBGridEH1.Setfocus;
end;

procedure TGB9200S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB9200S.bbt_QueryClick(Sender: TObject);
begin
//*#+----------------------------------------------------------------------------+*/
//*#|      RPC Name        : gba_sel_GBDEBTMT9200                                |*/
//*#|      Description     : 채무자 정보테이블과 급여기본정보테이블을 JOIN하여   |*/
//*#|                        조회한다.     (GB9200T에서 필요함 )                 |*/
//*#|      Relational Table: GBDEBTMT, GBSALBCT                                  |*/
//*#+----------------------------------------------------------------------------+*/
  with CDSet1 do
  begin
     Try
          Memo1.Text := '';
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          Sql.Clear;
          Sql.ADD('  SELECT                                                               ');
          Sql.ADD('          /* Y */ /*개인번호    */      A.ID              ID,          ');
          Sql.ADD('          /*성명                */      B.NM              NM,          ');
          Sql.ADD('          /*주민번호            */      B.SSN             SSN,         ');
          Sql.ADD('          /*소속                */      B.COST_UNT_CD     COST_UNT_CD, ');
          Sql.ADD('          /*직종코드            */      B.JOBTYPE_CD      JOBTYPE_CD,  ');
          Sql.ADD('          /* Y */ /*사건번호    */      A.DO_NO           DO_NO,       ');
          Sql.ADD('          /* Y */ /*접수일자    */      A.ACPT_DT         ACPT_DT,     ');
          Sql.ADD('          /* Y */ /*채무진행구분*/      A.DEBT_CLS        DEBT_CLS,    ');
          Sql.ADD('          /*채권자              */      A.CREDIT_INST     CREDIT_INST, ');
          Sql.ADD('          /*채무내용            */      A.DEBT_CTNT       DEBT_CTNT,   ');
          Sql.ADD('          /*채무금액            */      A.DEBT_MONY       DEBT_MONY,   ');
          Sql.ADD('          /*결정문              */      A.DCSN_SNTC       DCSN_SNTC,   ');
          Sql.ADD('          /*퇴직금압류여부      */      A.RET_CLS         RET_CLS,     ');
          Sql.ADD('          /*공제완료여부        */      A.GJ_CLS          GJ_CLS,      ');
          Sql.ADD('          /*수정일              */      A.EDIT_DT         EDIT_DT,     ');
          Sql.ADD('          /*수정자              */      A.EDIT_ID         EDIT_ID,     ');
          Sql.ADD('          /*수정자              */      REMARK            REMARK      ');
          Sql.ADD('  FROM  GBDEBTMT A, GBSALBCT B                                         ');
          Sql.Add('  WHERE  1  =  1                                                       ');
          if Trim(ed_Nm.Text) <> '' then
               Sql.ADD('  AND    B.NM  LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''',B.NM)||''%'' ');
          if Trim(med_Ssn.Text) <> '' then
               Sql.ADD('  AND    B.SSN LIKE ISNULL(' + '''' + Trim(med_Ssn.Text) + ''', B.SSN)||''%'' ');
          if Trim(ed_Id.Text) <> '' then
               Sql.ADD('  AND    B.ID  LIKE ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID)||''%''  ');
          Sql.ADD('  AND    A.ID  =  B.ID   ');
          Memo1.Text := Sql.Text;
          open;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
  end;
(*
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBDEBTMT9201                                |
//#|      Description     : 채무자 정보테이블에서 개인별 채무건수와 채무금액을  |
//#|                        조회한다.     (GB9200T에서 필요함-건수와 합계금 )   |
//#|                            ★건수와 합계금을 구할 때 진행구분으로 판단함★ |
//#|      진행구분이 'B'-본압류로 전이,'H'-해제,'U'-취하,'P'-포기,'M'-결정경정  |
//#|      Relational Table: GBDEBTMT                                            |
//#+----------------------------------------------------------------------------+
*)
  with  CDSet2 do
  begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          Sql.Clear;
          Sql.Add('  SELECT SUM(CCOUNT) CCOUNT,SUM(TOT_DEBT_MONY) TOT_DEBT_MONY FROM ( ');
          Sql.Add('  SELECT  A.ID,   CASE  A.DEBT_CLS WHEN ''B'' THEN -1                   ');
          Sql.Add('                                   WHEN ''H'' THEN -1                   ');
          Sql.Add('                                   WHEN ''U'' THEN -1                   ');
          Sql.Add('                                   WHEN ''P'' THEN -1                   ');
          Sql.Add('                                   WHEN ''T'' THEN -1                   ');
          Sql.Add('                                   WHEN ''M'' THEN 0 ELSE 1 END  CCOUNT, ');
          Sql.Add('                (CASE  A.DEBT_CLS  WHEN ''B'' THEN -1                     ');
          Sql.Add('                                   WHEN ''H'' THEN -1                     ');
          Sql.Add('                                   WHEN ''U'' THEN -1                     ');
          Sql.Add('                                   WHEN ''P'' THEN -1                     ');
          Sql.Add('                                   WHEN ''T'' THEN -1                     ');
          Sql.Add('                                   WHEN ''M'' THEN  0 ELSE 1 END) * A.DEBT_MONY   TOT_DEBT_MONY');
          Sql.Add('    FROM GBDEBTMT A, GBSALBCT B                                                ');
          Sql.Add('  WHERE  1  =  1                                                       ');
          if Trim(ed_Nm.Text) <> '' then
               Sql.ADD('  AND    B.NM  LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''',B.NM)||''%'' ');
          if Trim(med_Ssn.Text) <> '' then
               Sql.ADD('  AND    B.SSN LIKE ISNULL(' + '''' + Trim(med_Ssn.Text) + ''', B.SSN)||''%'' ');
          if Trim(ed_Id.Text) <> '' then
               Sql.ADD('  AND    B.ID  LIKE ISNULL(' + '''' + Trim(ed_Id.Text) + ''', B.ID)||''%''  ');
          Sql.Add('     AND  A.ID  =  B.ID                                                         ');
          Sql.Add('     AND  A.GJ_CLS <> ''Y'' ');
          Sql.Add('  GROUP BY A.ID   ) A');
          Memo1.Text := '';
          Memo1.Text := Sql.Text;
          open;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
  end;


  if CDSet1.RecordCount < 1 then
  begin
    ShowMessage('해당 자료가 없습니다');
    Screen.Cursor := crArrow;
    ed_Nm.SetFocus;
  end
  else
  begin
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;
  end;
end;

procedure TGB9200S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.RecNo > 0 then
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecNo
  else
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecordCount + 1;

  if CDSet1.State in [dsInsert,dsEdit] then
  begin
    exit;
  end;
end;

procedure TGB9200S.CDSet1IDChange(Sender: TField);
begin
  Screen.Cursor := crSqlWait;

  GBDMS.CDSet_Comm_Open_Procedure(CDSet1ID.Value);
  Screen.Cursor := crArrow;

  if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
  begin
    ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
    Abort;
    DBGridEH1.SelectedIndex := 1;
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

    CDSet1JOBTYPE_CD.ReadOnly := False;
    CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
    CDSet1JOBTYPE_CD.ReadOnly := True;

    CDSet1COST_UNT_CD.ReadOnly:= False;
    CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
    CDSet1COST_UNT_CD.ReadOnly:= True;
  end;
end;

procedure TGB9200S.DBGridEH1TitleClick(Column: TColumnEH);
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

procedure TGB9200S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
  if key = vk_F4 then
  begin
    ed_Nm.Clear;
    med_Ssn.Clear;
    ed_Id.Clear;
    CDSet1.Active := False;
    ed_Nm.SetFocus;
  end;
  {F5를 누르면 carrot이 ed_Id로 이동}
  if key = VK_F5 then
  begin
    ed_Id.SetFocus;
    ed_Id.SelectAll;
  end;
end;

procedure TGB9200S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGB9200S.DBGridEH1ColExit(Sender: TObject);
var d_tmp : TDate;
    i_tmp : Integer;
begin
     if ( DBGridEH1.SelectedField = CDSet1ACPT_DT ) and
        ( Length(CDSet1ACPT_DT.Value ) > 0 ) then
     begin
          i_tmp := DBGridEH1.SelectedIndex;

          try
               d_tmp := StrToDate2( CDSet1ACPT_DT.Value );
          except
               MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                         [mbOK],0 );
               Abort;
          end; { try end }
          DBGridEH1.SelectedIndex := i_tmp;
     end; { if end }
end;

procedure TGB9200S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Code.Active = False then GBDMS.CDSet_Code.Active := True;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
     CDSet3.Active := True;
end;

procedure TGB9200S.CDSet1BeforePost(DataSet: TDataSet);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
     GBDMS.CDSet_Sysdate.Active := False;
     if CDSet1.State in [DSEdit] then
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GBDEBTMT')
     else if CDSet1.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBDEBTMT');
     if iResult <> 'OK' then CDSet1.Cancel;
end;

procedure TGB9200S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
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

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 0) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

         First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 0)  then
          begin
            Continue;
          end;

          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);

          Inc(Cnt);

        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

end.
