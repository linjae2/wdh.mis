unit GB5240T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGridEH, Spin, Mask,Variants,
  DBCtrls,  Db, DBClient, DBSumLst, ADODB, Excels;

type
  TGB5240S = class(TForm)
    bbt_Query: TBitBtn;
    Label1: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Insert: TBitBtn;
    Label2: TLabel;
    sped_Year: TSpinEdit;
    ed_Id: TEdit;
    bbt_Exit: TBitBtn;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    sped_Mon: TSpinEdit;
    sped_Date: TSpinEdit;
    DBSL_Result: TDBSumList;
    Label6: TLabel;
    lb_Tot_Sum: TLabel;
    Label7: TLabel;
    ed_Nm: TEdit;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    dtp_Accur_Dt: TDateTimePicker;
    Label8: TLabel;
    dblcbx_Yrmn: TDBLookupComboBox;
    Label9: TLabel;
    cbx_All: TCheckBox;
    CDSet2: TADOQuery;
    CDSet1: TADOQuery;
    CDSet1ACCUR_DT: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1ACCUR_CLS: TStringField;
    CDSet1ACCUR_MN: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Ca_Serial: TIntegerField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1Lu_AccurNm: TStringField;
    Memo1: TMemo;
    StatusBar1: TStatusBar;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    AdvExcel1: TAdvExcel;
    rg_Jobtype1: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure CDSet1ReconcileError(DataSet: TClientDataSet;
      E: EReconcileError; UpdateKind: TUpdateKind;
      var Action: TReconcileAction);
    procedure CDSet1IDChange(Sender: TField);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
  private
    { Private declarations }
    Result_Value : String;
  public
    { Public declarations }
  end;

var
  GB5240S: TGB5240S;

implementation

uses GBDMT, mUtils, PCLASS2, GASPLHT, GB5241T;

{$R *.DFM}

procedure TGB5240S.FormShow(Sender: TObject);
begin
  {system time을 지정진료년월에 보여주기 위한 작업임}
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
     sped_Mon.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString);
     sped_Date.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString);
     dtp_Accur_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;

     GBDMS.CDSet_Yrmn.Close;
     GBDMS.CDSet_Yrmn.Open;

     dblcbx_Yrmn.KeyValue := '1';
end;

procedure TGB5240S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5240S := nil;
  Action := caFree;
end;

procedure TGB5240S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  Close;
end;

procedure TGB5240S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGB5240S.DBGridEH1TitleClick(Column: TColumnEH);
begin
{
  if not Column.Field.Calculated then
  begin
    prProgressAct( GB5240S, pn_Progress, ani_Sort, lb_Sort );
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexFieldNames := Column.Field.FieldName
    else
      CDSet1.IndexFieldNames := Column.Field.KeyFields;
    prProgressStop( pn_Progress, ani_Sort, lb_Sort );
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
}
end;

procedure TGB5240S.DBSL_ResultSumListChanged(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    // 합계건수
    lb_Tot_Sum.Caption  := format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
  end;
end;

procedure TGB5240S.bbt_QueryClick(Sender: TObject);
var
  sDate : String;
  sGubun : String;
begin
  {조회 일자 받아오기}
  if ( sped_Mon.Value = 0 ) then
    sDate := sped_Year.Text
  else if ( sped_Date.Value = 0 ) then
    sDate := YmToYmm( sped_Year.Text, sped_Mon.Text )
  else
    sDate := YmdToYmmdd( sped_Year.Text, sped_Mon.Text, sped_Date.Text );

  if cbx_All.Checked then
    sGubun := ''
  else
    sGubun := dblcbx_Yrmn.KeyValue;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          CDSet1.Active := False;
          CDSet1.Sql.Clear;
          {
          CDset1.Sql.Add('select                                                                ');
          CDset1.Sql.Add('        A.ACCUR_DT       ACCUR_DT    ,                                ');       //*발생일자        */
          CDset1.Sql.Add('        A.ID             ID          ,                                ');       //*개인번호        */
          CDset1.Sql.Add('        B.NM             NM          ,                                ');       //* 성명           */
          CDset1.Sql.Add('        B.SSN            SSN         ,                                ');       //* 주민번호       */
          CDset1.Sql.Add('        B.COST_UNT_CD    COST_UNT_CD ,                                ');       //* 소속           */
          CDset1.Sql.Add('        B.JOBTYPE_CD     JOBTYPE_CD  ,                                ');       //* 직종구분       */
          CDset1.Sql.Add('        A.ACCUR_CLS      ACCUR_CLS   ,                                ');       //*발생구분        */
          CDset1.Sql.Add('        A.ACCUR_MN       ACCUR_MN    ,                                ');       //*발생금액        */
          CDset1.Sql.Add('        A.EDIT_DT        EDIT_DT     ,                                ');       //*수정일          */
          CDset1.Sql.Add('        A.EDIT_ID        EDIT_ID                                      ');
          }
          CDset1.Sql.Add('select  A.* ,                                                                ');
          CDset1.Sql.Add('        B.NM             NM          ,                                ');       //* 성명           */
          CDset1.Sql.Add('        B.SSN            SSN         ,                                ');       //* 주민번호       */
          CDset1.Sql.Add('        B.COST_UNT_CD    COST_UNT_CD ,                                ');       //* 소속           */
          CDset1.Sql.Add('        B.JOBTYPE_CD     JOBTYPE_CD                                  ');       //* 직종구분       */
          CDset1.Sql.Add('  from GBYREXTT A, GBSALBCT B                                         ');
          CDset1.Sql.Add(' where A.ACCUR_DT like isnull(ltrim(rtrim('''+sDate+''')), A.ACCUR_DT ) || ''%''   ');
          CDset1.Sql.Add('   and A.ID = isnull(ltrim(rtrim('''+ed_Id.Text+''')),A.ID)                                   ');
          CDset1.Sql.Add('   and A.ACCUR_CLS = isnull(ltrim(rtrim('''+sGubun+''')), A.ACCUR_CLS )            ');
          CDset1.Sql.Add('   and B.NM like isnull(ltrim(rtrim('''+ed_Nm.Text+''')),B.NM) || ''%''                           ');
          CDset1.Sql.Add('   and B.ID = A.ID                                                    ');
          if rg_Jobtype1.ItemIndex <> 0 then
          CDset1.Sql.Add('   AND B.JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_Jobtype1.ItemIndex)) + ''' ');
          Memo1.Text := '';
          Memo1.Text := CDSet1.SQL.Text;
          CDSet1.Active := True;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

     if CDSet1.RecordCount < 1 then
     begin
          if MessageDlg('자료가 없습니다.신규로 입력하시겠습니까?',
                       mtWarning,[mbYES,mbNO],0) = mrYes then
          begin
               bbt_Insert.Click;
               bbt_Delete.Enabled := True;
               bbt_Save.Enabled   := True;
          end
          else
          begin
               bbt_Delete.Enabled := False;
               bbt_Save.Enabled   := False;
          end;
     end
     else
     begin
          bbt_Delete.Enabled := True;
          bbt_Save.Enabled   := True;
     end;
end;

procedure TGB5240S.CDSet1CalcFields(DataSet: TDataSet);
begin
     with DataSet do
     begin
          if RecNo > 0 then
               FieldByName('Ca_Serial').Value := RecNo
          else
               FieldByName('Ca_Serial').Value := RecordCount + 1;
     end;
end;

procedure TGB5240S.bbt_InsertClick(Sender: TObject);
begin
{  if CDSet1.Active = False then
  begin
    //EP1.SelectRPC.Params.ParamByName('ID_i').Value := 'khj';
    CDSet1.Active := True;
  end;
}
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
end;

procedure TGB5240S.CDSet1NewRecord(DataSet: TDataSet);
var
  s_Accur_Dt : String;
begin
  {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
  s_Accur_Dt := DateToStr2(dtp_Accur_Dt.Date);

  CDSet1ACCUR_CLS.Value := dblcbx_Yrmn.KeyValue ;
  CDSet1ACCUR_DT.AsString := s_Accur_Dt;
  CDSet1EDIT_ID.Value := s_UserId; {작업자 개인번호}

  DBGridEH1.SelectedField := CDSet1ID;
  DBGridEH1.EditorMode := True;
  DBGridEH1.SetFocus;

  bbt_Save.Enabled := True;
end;

procedure TGB5240S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
     Result_Value := FAllTableFieldDeleteQuery_I(CDSet1,'GBYREXTT');

     if Result_Value = 'OK' then CDSet1.Delete;

    if CDSet1.RecordCount < 1 then
    begin
          bbt_Delete.Enabled := False;
          bbt_Save.Enabled := False;
    end
  end;
end;

procedure TGB5240S.bbt_SaveClick(Sender: TObject);
begin

  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                Screen.Cursor := crSQLWait;
                //클라이언트 데이터셋의 작업내역을 DB에 반영하기 위한 문장.
                //데이터셋의 상태를 감지하여 Insert, Update, Delete를 반영
                if CDSet1.State in [dsEdit,dsInsert] then
                begin
                  CDSet1.Post;
                end;
                  
                if Result_Value = 'OK' then
                    ShowMessage('저장하였습니다.');
                //자료처리에 대한 메세지 처리,
                //에러에 대한 부분: ClinetData Set의 reconsile error 메세지부분에 있음.
                Screen.Cursor := crArrow;
              end;
    mrNo : CDSet1.Cancel ;
  end;
end;

procedure TGB5240S.CDSet1ReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
var
     a : integer;
     err, rpcname : string;
     RpcKind : TRpcKind;
begin
   // 에러메세지에서 에러번호를 짤라냄.
   a := pos(':', E.message);
   err := copy(E.message, a + 1,
                     length(E.message)- a);
   // 에러처리
   Case UpdateKind of
      ukModify :
         begin
         RpcKind := Upd;
         rpcname := 'gba_upd_gbyrextt';
         end;
      ukInsert :
         begin
         RpcKind := Ins;
         rpcname := 'gba_ins_gbyrextt';
         end;
      ukDelete :
         begin
         RpcKind := Del;
         rpcname := 'gba_del_gbyrextt';
         end
      else
   end;
   Action := raAbort	;
end;

procedure TGB5240S.CDSet1IDChange(Sender: TField);
var
  sDate : String;
begin
  if Length( CDSet1ID.Value ) = 0 then
    Exit;

  if ( sped_Mon.Value = 0 ) then
    sDate := sped_Year.Text
  else if ( sped_Date.Value = 0 ) then
    sDate := YmToYmm( sped_Year.Text, sped_Mon.Text )
  else
    sDate := YmdToYmmdd( sped_Year.Text, sped_Mon.Text, sped_Date.Text );

  {Duplication check}
  CDSet2.Clone(CDSet1);
  if CDSet2.Locate('ID;ACCUR_DT', VarArrayOf([CDSet1.FieldByName('ID').Value,sDate])[0],[loCaseInsensitive]) then
  begin
    ShowMessage('같은 개인번호가 존재합니다.');
    CDSet1.Cancel;
    Exit;
  end;

  Screen.Cursor := crSqlWait;
  GBDMS.CDSet_Comm_Open_Procedure(Trim(CDSet1ID.Value));
  Screen.Cursor := crArrow;

  if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
  begin
    ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
    Abort;
    DBGridEH1.SelectedField := CDSet1ID;
    DBGridEH1.Setfocus;
    Exit;
  end
  else  {급여마스터에 해당 직원이 있을 경우}
  begin
    CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
    CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
    CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
    CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
  end;
end;

procedure TGB5240S.DBGridEH1ColExit(Sender: TObject);
var d_tmp : TDate;
    i_tmp : Integer;
begin
  if ( DBGridEH1.SelectedField = CDSet1ACCUR_DT ) and
     ( Length(CDSet1ACCUR_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1ACCUR_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }
end;

procedure TGB5240S.CDSet1BeforePost(DataSet: TDataSet);
begin
     CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     GBDMS.CDSet_Sysdate.Active := False;
     if CDSet1.State in [DsInsert] then
          Result_Value := FAllTableFieldInsertQuery_I(CDSet1,'GBYREXTT')
     else if CDSet1.State in [DsEdit] then
          Result_Value := FAllTableFieldUpdateQuery_I(CDSet1,'GBYREXTT');
     if Result_Value <> 'OK' then  CDSet1.Cancel;
end;

procedure TGB5240S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB5240S.BitBtn1Click(Sender: TObject);
begin
    GB5241S := TGB5241S.Create(Application);
    GB5241S.ShowModal;
end;

procedure TGB5240S.BitBtn2Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
  sDate,gJobtype : String;
begin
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
        if Active = False then exit;
        iRow := 1;
        for iCol := 0 to FieldCount - 1 do
        begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
          if (Fields[iCol].tag = 1) then
          begin
          // Title
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayLabel);
            Inc(Cnt);
          end;
        end;
        iRow := 2;

        First ;
        while not EOF do
        begin
          Cnt := 1;
          for iCol := 0 to FieldCount - 1 do
          begin
            if (Fields[iCol].tag <> 1)  then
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
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

end.
