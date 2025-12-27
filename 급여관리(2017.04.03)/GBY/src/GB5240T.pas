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
    Label7: TLabel;
    ed_Nm: TEdit;
    Label3: TLabel;
    dtp_Accur_Dt: TDateTimePicker;
    Label8: TLabel;
    dblcbx_Yrmn: TDBLookupComboBox;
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
    ADOQuery1: TADOQuery;
    Panel3: TPanel;
    Label6: TLabel;
    lb_Tot_Sum: TLabel;
    lbl_UnempIns: TLabel;
    Label5: TLabel;
    CDSet1UNEMPINS: TBCDField;
    CDSet1ACCUR_NOTE: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1Lu_DEPTNM: TStringField;
    CDSet1RET_DT: TStringField;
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
    procedure CDSet1BeforeEdit(DataSet: TDataSet);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEH1CellClick(Column: TColumnEH);
  private
    { Private declarations }
   ////////// 2007-07-10(+)
    ID_k, ACCUR_DT_K, ACCUR_CLS_K: String;
   ////////////////////////////

    Result_Value : String;
   ////////// 2007-07-05(+)
    function FAllTableFieldUpdateQuery_I_LOC(AQuery : TADOQuery ; m_sTableName : String ) : String;
    function RtnKeyValue(FieldName: String; FieldValue: String): String;
    function CheckData: Boolean;
    function IsDuplicated: Boolean;
   ////////////////////////////

  public
    { Public declarations }
  end;

var
  GB5240S: TGB5240S;

implementation

uses GBDMT, mUtils, PCLASS2, GASPLHT, GB5241T, SERPCOMM;

{$R *.DFM}

procedure TGB5240S.FormShow(Sender: TObject);
begin
  {system time을 지정진료년월에 보여주기 위한 작업임}
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
//     sped_Mon.Value  := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_M').AsString);
//     sped_Date.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_D').AsString);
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
//////////// 2007-11-07 (*)

//    lb_Tot_Sum.Caption  := format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
    lb_Tot_Sum.Caption  := format('%16.0n ',[DBSL_Result.SumCollection.items[0].SumValue - DBSL_Result.SumCollection.items[1].SumValue]);
    lbl_UnempIns.Caption  := format('%16.0n ',[DBSL_Result.SumCollection.items[1].SumValue]);
////////////////////////
  end;
end;

procedure TGB5240S.bbt_QueryClick(Sender: TObject);
var
  sDate : String;
  sGubun : String;
begin

//2011.03.31 퇴직일자 popup-start
  GBDMS.CDSet_Comm_Open_Procedure(Trim(ed_Id.Text));
 IF  (GBDMS.CDSet_CommRET_DT.Value) <> '' then
    begin
       MessageDlg( '퇴직일자 '+copy(GBDMS.CDSet_CommRET_DT.Value,1,4)+'년'+copy(GBDMS.CDSet_CommRET_DT.Value,5,2)+'월'+copy(GBDMS.CDSet_CommRET_DT.Value,7,2)+'일'+'이 있습니다.', mtWarning,
                  [mbOK],0 );
    end;
//2011.03.31 퇴직일자 popup-end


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
////////////////// 2007-11-07 (*)
{
          CDset1.Sql.Add('select  A.* ,                                                                ');
          CDset1.Sql.Add('        B.NM             NM          ,                                ');       //* 성명           */
          CDset1.Sql.Add('        B.SSN            SSN         ,                                ');       //* 주민번호       */
          CDset1.Sql.Add('        B.COST_UNT_CD    COST_UNT_CD ,                                ');       //* 소속           */
          CDset1.Sql.Add('        B.JOBTYPE_CD     JOBTYPE_CD                                  ');       //* 직종구분       */
}
{ //2011.03.30까지 사용본-start
          CDset1.Sql.Add('select  A.* ,                                                                ');
          CDset1.Sql.Add('        B.NM             NM          ,                                ');       //* 성명           */
          CDset1.Sql.Add('        B.SSN            SSN         ,                                ');       //* 주민번호       */
          CDset1.Sql.Add('        B.COST_UNT_CD    COST_UNT_CD ,                                ');       //* 소속           */
          CDset1.Sql.Add('        B.JOBTYPE_CD     JOBTYPE_CD  ,                                ');       //* 직종구분       */
          CDset1.Sql.Add('        CASE LTRIM(RTRIM(A.ACCUR_CLS)) WHEN ''18'' THEN A.ACCUR_MN ELSE 0 END UNEMPINS   ');   //* 고용보험       */
          CDset1.Sql.Add('  from GBYREXTT A, GBSALBCT B                                         ');
          CDset1.Sql.Add(' where A.ACCUR_DT like isnull(ltrim(rtrim('''+sDate+''')), A.ACCUR_DT ) || ''%''   ');
          CDset1.Sql.Add('   and A.ID = isnull(ltrim(rtrim('''+ed_Id.Text+''')),A.ID)                                   ');
          CDset1.Sql.Add('   and A.ACCUR_CLS = isnull(ltrim(rtrim('''+sGubun+''')), A.ACCUR_CLS )            ');
          CDset1.Sql.Add('   and B.NM like isnull(ltrim(rtrim('''+ed_Nm.Text+''')),B.NM) || ''%''                           ');
          CDset1.Sql.Add('   and B.ID = A.ID                                                    ');
          if rg_Jobtype1.ItemIndex <> 0 then
          CDset1.Sql.Add('   AND B.JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_Jobtype1.ItemIndex)) + ''' ');
 //2011.03.30까지 사용본-end}
//2011.03.30 시스템개선요청서 총무과-841   -start
          CDset1.Sql.Add('select   A.ACCUR_DT, A.ID, A.ACCUR_CLS,                               ');
{
          CDset1.Sql.Add('       case  when isnull(C.KOR_NM,'''') ='''' then A.ACCUR_NOTE       ');
          CDset1.Sql.Add('             else  C.KOR_NM end ACCUR_NOTE,                           ');
}
          CDset1.Sql.Add('       case  when isnull(A.ACCUR_NOTE,'''') ='''' then C.KOR_NM      ');
          CDset1.Sql.Add('             else A.ACCUR_NOTE end ACCUR_NOTE,                       ');
          CDset1.Sql.Add('        A.ACCUR_MN, A.DEPT_CD,A.EDIT_DT,A.EDIT_ID,B.RET_DT,           ');
          CDset1.Sql.Add('        B.NM             NM          ,                                ');       //* 성명           */
          CDset1.Sql.Add('        B.SSN            SSN         ,                                ');       //* 주민번호       */
          CDset1.Sql.Add('        B.COST_UNT_CD    COST_UNT_CD ,                                ');       //* 소속           */
          CDset1.Sql.Add('        B.JOBTYPE_CD     JOBTYPE_CD  ,                                ');       //* 직종구분       */
          CDset1.Sql.Add('        CASE LTRIM(RTRIM(A.ACCUR_CLS)) WHEN ''18'' THEN A.ACCUR_MN ELSE 0 END UNEMPINS   ');   //* 고용보험       */
          CDset1.Sql.Add('  from GBYREXTT A, GBSALBCT B   ,GBCCODET C                                        ');
          CDset1.Sql.Add(' where A.ACCUR_DT like isnull(ltrim(rtrim('''+sDate+''')), A.ACCUR_DT ) || ''%''   ');
          CDset1.Sql.Add('   and A.ID = isnull(ltrim(rtrim('''+ed_Id.Text+''')),A.ID)                        ');
          CDset1.Sql.Add('   and A.ACCUR_CLS = isnull(ltrim(rtrim('''+sGubun+''')), A.ACCUR_CLS )            ');
          CDset1.Sql.Add('   and B.NM like isnull(ltrim(rtrim('''+ed_Nm.Text+''')),B.NM) || ''%''            ');
          CDset1.Sql.Add('   and B.ID = A.ID                                                                 ');
          CDset1.Sql.Add('   and C.LARGRP_CD = ''J2''                                                        ');
          CDset1.Sql.Add('   and A.ACCUR_CLS	*= C.SMAGRP_CD                                                 ');

          if rg_Jobtype1.ItemIndex <> 0 then
          CDset1.Sql.Add('   AND B.JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_Jobtype1.ItemIndex)) + ''' ');
//2011.03.30 시스템개선요청서 총무과-841   -end

          Memo1.Text := '';
          Memo1.Text := CDSet1.SQL.Text;
          CDSet1.Active := True;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
//2012.01.13 2012이전자료는 손댈수없도록 -start
  IF sDate < '2012' THEN
   begin
    DBGridEH1.Columns[8].ReadOnly :=True;
   end
  ELSE
   begin
    DBGridEH1.Columns[8].ReadOnly :=False;
   end;
//2012.01.13 2012이전자료는 손댈수없도록 -end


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

 if  sped_Year.Text < '2012' then
     begin
     showmessage('발생년도 2012년 이전으로는 신규 등록할 수 없어 현재 년도로 이동합니다.');
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     bbt_QueryClick(sender);
     end
 else
   begin
   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;
   CDSet1.Append;
   end;
end;

procedure TGB5240S.CDSet1NewRecord(DataSet: TDataSet);
var
  s_Accur_Dt : String;
begin
  if Not GBDMS.CDSet_Yrmn.Active then GBDMS.CDSet_Yrmn.Active := true;
  {월의 자릿수가 1이면서 값이 10미만인 경우 월값앞에 '0'을 붙이는 함수-mUtils}
  s_Accur_Dt := DateToStr2(dtp_Accur_Dt.Date);
 //2011.08.16 CDSet1ACCUR_CLS.Value := dblcbx_Yrmn.KeyValue ;
  //20110816 추가지급금코드 픽스 (무조건 급여에 포함되게 간다.신정선쌤확인)
  CDSet1ACCUR_CLS.Value := '14' ;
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
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -start
      if  (Trim(CDSet1.FieldByName('ACCUR_DT').AsString) < '20120101') then
          begin
          showmessage('2012년01월01일 이전 자료는 삭제하실 수 없습니다!');
          CDSet1.Cancel;
          exit;
          end  ;
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -end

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
 ///////// 2007-07-10(+)
                if not CheckData then
                begin
                   if DBGridEH1.CanFocus then
                      DBGridEH1.SetFocus;
                   Exit;
                end;
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -start
                if  (Trim(CDSet1.FieldByName('ACCUR_DT').AsString) < '20120101') then
                    begin
                    showmessage('2012년01월01일 이전 자료는 저장하실 수 없습니다!');
                    CDSet1.Cancel;
                    exit;
                    end  ;
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -end
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -start
                if  (Trim(CDSet1.FieldByName('ACCUR_MN').AsVariant) < '0') or (Trim(CDSet1.FieldByName('ACCUR_MN').AsVariant) = '') then
                    begin
                    showmessage('2012년01월01일 이전 자료는 저장하실 수 없습니다!');
                    CDSet1.Cancel;
                    exit;
                    end  ;
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -end

                if IsDuplicated then
                begin
                   MessageDlg('해당일자에 동일한 발생내역이 존재합니다. 다시 확인해 주세요', mtConfirmation, [mbOk],0);
                   if DBGridEH1.CanFocus then
                       DBGridEH1.SetFocus;
                   DBGridEH1.SelectedIndex:= 6;
                   exit;
                end;
///////////////////////////////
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
    CDSet1RET_DT.Value := GBDMS.CDSet_CommRET_DT.Value;
  end;
end;

procedure TGB5240S.DBGridEH1ColExit(Sender: TObject);
var
  d_tmp,dd_tmp,ss_tmp,jd_tmp,js_tmp : TDate;
  i_tmp,ii_tmp,j_tmp : Integer;
  s_tmp : string;
begin
//1.퇴직일자 체크
  if ( DBGridEH1.SelectedField = CDSet1ID ) and
     ( (CDSet1RET_DT.Value ) <>  '') then
  begin
    ii_tmp := DBGridEH1.SelectedIndex;

    dd_tmp := StrToDate2( CDSet1ACCUR_DT.Value );
    ss_tmp := StrToDate2( CDSet1RET_DT.Value );
    if   dd_tmp > ss_tmp then
      begin
       MessageDlg( '퇴직일자 '+copy(CDSet1RET_DT.Value,1,4)+'년'+copy(CDSet1RET_DT.Value,5,2)+'월'+copy(CDSet1RET_DT.Value,7,2)+'일'+'이 있습니다.', mtWarning,
                  [mbOK],0 );
      end;

    DBGridEH1.SelectedIndex := ii_tmp;
  end; { if end }

//2.퇴직일자 이후엔 날짜 입력하지 못하도록
  if ( DBGridEH1.SelectedField = CDSet1ACCUR_DT ) and
     ( (CDSet1RET_DT.Value ) <>  '') and  ( Length(CDSet1ACCUR_DT.Value ) > 0 ) then
  begin
    j_tmp := DBGridEH1.SelectedIndex;

    jd_tmp := StrToDate2( CDSet1ACCUR_DT.Value );
    js_tmp := StrToDate2( CDSet1RET_DT.Value );
    if   jd_tmp > js_tmp then
      begin
       MessageDlg( '발생일자가 퇴직일자보다 클 수 없습니다. 발생일자를 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
      end;

    DBGridEH1.SelectedIndex := j_tmp;
  end; { if end }

//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -start
  if ( DBGridEH1.SelectedField = CDSet1ACCUR_DT ) and
     ( (CDSet1ACCUR_DT.Value ) < '20120101' ) then
  begin
    j_tmp := DBGridEH1.SelectedIndex;

    MessageDlg( '2012년01월01일 이전 자료는 저장하실 수 없습니다! 발생일자를 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    DBGridEH1.SelectedIndex := j_tmp;
  end;
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -start

//3.발생일자 유효성 검사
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
///// 2007-07-10(*)
     if not CheckData then
     begin
        Abort;
        Exit;
     end;
     if IsDuplicated then
     begin
        MessageDlg('해당일자에 동일한 발생내역이 존재합니다. 다시 확인해 주세요', mtConfirmation, [mbOk],0);
        if DBGridEH1.CanFocus then
        begin
           DBGridEH1.SetFocus;
        end;
        DBGridEH1.SelectedIndex:= 6;
        Abort;
        exit;
     end;
/////////////////////////
     //20110816 추가지급금코드 픽스 (무조건 급여에 포함되게 간다.신정선쌤확인)
     CDSet1.FieldByName('ACCUR_CLS').AsString := '14';
     CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     GBDMS.CDSet_Sysdate.Active := False;
     if CDSet1.State in [DsInsert] then
          Result_Value := FAllTableFieldInsertQuery_I(CDSet1,'GBYREXTT')
     else if CDSet1.State in [DsEdit] then
///// 2007-07-10(*)
//          Result_Value := FAllTableFieldUpdateQuery_I(CDSet1,'GBYREXTT');
          Result_Value := FAllTableFieldUpdateQuery_I_LOC(CDSet1,'GBYREXTT');
////////////////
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
        iRow := 1; Cnt := 2;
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
          Cnt := 2;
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
    AdvExcel1.PutStrAt(1, 1,'ABCDE');
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

////////// 2007-07-05(+)
procedure TGB5240S.CDSet1BeforeEdit(DataSet: TDataSet);
begin
   if (CDSet1.Active) {and (CDSet2.State in [dsEdit])} then
   begin
      ID_k := CDSet1.FieldByName('ID').AsString;
      ACCUR_DT_K   := CDSet1.FieldByName('ACCUR_DT').AsString;
      ACCUR_CLS_K  := CDSet1.FieldByName('ACCUR_CLS').AsString;
   end;
end;

function TGB5240S.RtnKeyValue(FieldName: String; FieldValue: String): String;
begin
   Result := FieldValue;
   if (Trim(ID_K) = '') and (Trim(ACCUR_DT_K) = '') and (Trim(ACCUR_CLS_K) = '') then exit;
   if AnsiCompareText(FieldName, 'ID') = 0 then
      Result := ID_K
   else if  AnsiCompareText(FieldName, 'ACCUR_DT') = 0 then
      Result := ACCUR_DT_K
   else if  AnsiCompareText(FieldName, 'ACCUR_CLS') = 0 then
      Result := ACCUR_CLS_K;
end;

Function TGB5240S.FAllTableFieldUpdateQuery_I_LOC(AQuery : TADOQuery ; m_sTableName : String ) : String;
var
   i,j : integer;
   Sql_Text, nValue, index_String, sTmp : String;
   Index_StringList, FieldString_List, FieldType_List : TStringList;
begin
   Sql_Text := '';
   //// 인덱스필드를 가져온다.
   Index_StringList := TStringList.Create;
   FieldString_List := TStringList.Create;
   FieldType_List := TStringList.Create;
   Table1 := TADOTable.Create(Application);
   Table1.Connection := GBDMS.ADOConnection1;
   Table1.TableName := m_sTableName;
   Table1.Open;
   for i := 0 to Table1.IndexDefs.Count - 1 do
   begin
        index_String := index_String + Table1.IndexDefs.Items[i].Fields + ';';
   end;
   Split(index_String, ';', Index_StringList);

   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;
   with Query1 do
   begin
        Sql.Clear;
        Sql.Add(' SELECT * FROM ' + m_sTableName );
        Memo1.Lines.Add(Query1.SQL.text);
        Open;
        for i := 0 to Query1.FieldCount - 1 do
        begin
             if Query1.Fields.Fields[i].DataType = ftString then
                  FieldType_List.Add('S')
             else  if Query1.Fields.Fields[iCount].DataType = ftFloat then
                  FieldType_List.Add('N')
             else  if Query1.Fields.Fields[iCount].DataType = ftInteger then
                  FieldType_List.Add('I')
             else
                  FieldType_List.Add('I');
             FieldString_List.Add(Query1.FieldList.Fields[i].DisplayName);
        end;
   end;

//// 2007-07-05 (+)
   if IsDuplicated then
   begin
      ShowMessage('해당일자에 동일한 발생내역이 존재합니다. 다시 확인해 주세요');

      Query1.Close; Query1.Free;
      Index_StringList.Free;
      FieldString_List.Free;
      FieldType_List.Free;
      Table1.Free;
      Result := 'OK';
      exit;
   end;
///////////////////////////

   With Query1 do
   begin
        Try
             Sql.Clear;
             j := 0;
             Sql.Add('  UPDATE ' + m_sTableName + ' SET  ');
             for i := 0 to AQuery.FieldCount - 1 do
             begin
                  if FieldString_List.IndexOf(AQuery.Fields.Fields[i].FieldName) <> -1 then
                  begin
                       Sql_Text := '';
//// 2007-07-10 (*)
//                       if Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0 then
               if (Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0) or
                  (( AnsiCompareText(AQuery.Fields.Fields[i].FieldName, 'ACCUR_CLS')   = 0 ) and
                   ( AnsiCompareText(ACCUR_CLS_K, AQuery.FieldByName('ACCUR_CLS').AsString) <> 0 )) then
/////////////////////////////
                       begin
                            if AQuery.Fields.Fields[i].FieldKind = fkData then
                            begin
                                 if AQuery.Fields.Fields[i].DataType = ftString  then
                                 begin
                                      if (i <> 1) and ( j <> 0 ) then
                                           Sql_Text := Sql_Text + ' ,' + AQuery.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + Trim(AQuery.Fields.Fields[i].AsString) + '''' +  ')'
                                      else
                                           Sql_Text := Sql_Text + '  ' + AQuery.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + Trim(AQuery.Fields.Fields[i].AsString)  + '''' +  ') ';
                                      INC(j);
                                 end
                                 else
                                 begin
                                      if Trim(AQuery.Fields.Fields[i].AsString) = '' then
                                           nValue := '0'
                                      else
                                           nValue := Trim(AQuery.Fields.Fields[i].AsString);
                                      if (i <> 1) and ( j <> 0 ) then
                                           Sql_Text := Sql_Text + ' ,' + Trim(AQuery.Fields.Fields[i].FieldName) +  ' =  ' + Trim(nValue)
                                      else
                                           Sql_Text := Sql_Text + '  ' + Trim(AQuery.Fields.Fields[i].FieldName) +  ' =  ' + Trim(nValue);
                                      INC(j);
                                 end;
                                 Sql.Add(Sql_Text);
                            end;
                       end;
                  end;
             end;
             Sql.Add('WHERE 1  =  1');
             Sql_Text := '';
             For i := 0 to   Index_StringList.Count - 1 do
             begin
                  if  FieldType_List.Strings[FieldString_List.IndexOf(Index_StringList.Strings[i])] = 'S' then
////////////////////  2007-07-05 (*)
                  begin
                     sTmp := RtnKeyValue(Index_StringList.Strings[i], Trim(AQuery.FieldByName(Index_StringList.Strings[i]).AsString));
                     Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   '
                               + '''' + sTmp + ''''
//                       Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + '''' + Trim(AQuery.FieldByName(Index_StringList.Strings[i]).AsString) + ''''
                  end
//////////////////////////////
                  else
                       Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + Trim(AQuery.FieldByname(Index_StringList.Strings[i]).AsString);
             end;
             Sql.Add(Sql_Text);
             Memo1.Lines.Add(Query1.SQL.Text);
             ExecSql;
             //MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
             Index_StringList.Free;
             FieldString_List.Free;
             FieldType_List.Free;
             Table1.Free;
             Close; Free;
             Result := 'OK';
        Except
         on E: Exception  do begin
                  pub_ErrMsg := E.Message;
                  //MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
                  Close; Free;
                  Index_StringList.Free;
                  FieldString_List.Free;
                  FieldType_List.Free;
                  Table1.Free;
                  //Result := Sql.Text;
                  Result := 'Faile';
         end;
        end;
   end;
end;

function TGB5240S.CheckData: Boolean;
begin
   Result := False;

   if (Trim(CDSet1.fieldByName('ID').AsString) = '') then
   begin
      MessageDlg( '개인번호를 입력하세요!', mtWarning, [mbOK],0 );
      DBGridEH1.SelectedIndex:= 0;
      exit;
   end;

   if (Trim(CDSet1.fieldByName('ACCUR_DT').AsString) = '') then
   begin
      MessageDlg( '발생일자를 입력하세요!', mtWarning, [mbOK],0 );
      DBGridEH1.SelectedIndex:= 5;
      exit;
   end;


   if (Trim(CDSet1ACCUR_CLS.AsString) = '') then // or
     // (Trim(CDSet1ACCUR_CLS.AsString) = '1') then
   begin
      MessageDlg( '발생명칭을 입력하세요!', mtWarning, [mbOK],0 );
      DBGridEH1.SelectedIndex:= 6;
      exit;
   end;
//   if CDSet1ACCUR_MN.AsInteger = 0 then
//   begin
//      MessageDlg( '발생금액을 입력하세요!', mtWarning, [mbOK],0 );
//      DBGridEH1.SelectedIndex := 7;
//      exit;
//   end;
   Result := True;
end;

function TGB5240S.IsDuplicated: Boolean;
begin
   Result := False;

// if  ((Trim(ACCUR_CLS_K) <> '') and
//     ((AnsiCompareText(ID_K, CDSet1.FieldByName('ID').AsString) <> 0) or
//     (AnsiCompareText(ACCUR_DT_K, CDSet1.FieldByName('ACCUR_DT').AsString) <> 0))) then
//    exit;

   if //(Trim(ACCUR_CLS_K) <> '') and
       (Trim(CDSet1.FieldByName('ACCUR_CLS').AsString) <> '') and
      ((CDSet1.State = dsInsert) or
       ((CDSet1.State = dsEdit) and
        (AnsiCompareText(ID_K, CDSet1.FieldByName('ID').AsString) = 0) and
        (AnsiCompareText(ACCUR_DT_K, CDSet1.FieldByName('ACCUR_DT').AsString) = 0) and
        (AnsiCompareText(ACCUR_CLS_K, CDSet1.FieldByName('ACCUR_CLS').AsString) <> 0))) then
   begin
      ADOQuery1.SQL.Clear;
      ADOQuery1.SQL.Add('select * from GBYREXTT ');
      ADOQuery1.SQL.Add('where ID = ''' + CDSet1.FieldByName('ID').AsString  + '''');
      ADOQuery1.SQL.Add('  and ACCUR_DT = ''' + CDSet1.FieldByName('ACCUR_DT').AsString  + '''');
      ADOQuery1.SQL.Add('  and ACCUR_CLS = ''' + CDSet1.FieldByName('ACCUR_CLS').AsString  + '''');
      Memo1.Lines.Add(ADOQuery1.SQL.Text);
      ADOQuery1.Open;
      if ADOQuery1.RecordCount > 0 then Result := True;
   end;
end;
///////////////////////////////////////////
procedure TGB5240S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (key = vk_Return) then
   begin
      bbt_QueryClick(Sender);                     {5자리이면서 Enter키를 치면 bbt_Query call}
   end;
end;

procedure TGB5240S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (key = vk_Return) then
   begin
      bbt_QueryClick(Sender);                     {5자리이면서 Enter키를 치면 bbt_Query call}
   end;
end;

procedure TGB5240S.DBGridEH1CellClick(Column: TColumnEH);
begin
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -start
    if  (CDSet1.FieldByName('ACCUR_DT').AsString  < '20120101') then
       DBGridEH1.Columns[8].ReadOnly :=true
    else
        DBGridEH1.Columns[8].ReadOnly :=False;
//2012.01.13 2012년 이전 자료는 손댈수 없도록 신정선선생님요청 -end

end;

end.
