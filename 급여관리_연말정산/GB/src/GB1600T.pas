unit GB1600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, Spin,Variants,
  Db, DBClient, DBGrids, DBSumLst, ADODB, Excels;

type
  TGB1600S = class(TForm)
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    DS1: TDataSource;
    ed_Id: TEdit;
    Label2: TLabel;
    DBGridEH1: TDBGridEH;
    Label3: TLabel;
    ed_Nm: TEdit;
    Label4: TLabel;
    cbx_CostNm: TComboBox;
    Panel3: TPanel;
    st_WTM: TStaticText;
    st_OTM: TStaticText;
    DBSumList1: TDBSumList;
    Label7: TLabel;
    st_Cnt: TStaticText;
    bbt_Preview: TBitBtn;
    bbt_Exit: TBitBtn;
    st_TM2: TStaticText;
    Label11: TLabel;
    Label8: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    st_SpecAlw: TStaticText;
    Label9: TLabel;
    Label10: TLabel;
    st_Py_Sum: TStaticText;
    Label12: TLabel;
    st_Goyong: TStaticText;
    Label1: TLabel;
    st_Time_Sum: TStaticText;
    pn_Save: TPanel;
    Timer_Save: TTimer;
    Svdlg_File: TSaveDialog;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1Lu_PosrkNm: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1SPEC_ALWCD: TStringField;
    CDSet1SPEC_CD: TStringField;
    CDSet1OT_PTM_WTM: TIntegerField;
    CDSet1OT_PTM_OTM: TIntegerField;
    CDSet1OT_TM2: TIntegerField;
    CDSet1Ca_Time_Sum: TIntegerField;
    CDSet1Ca_SpecAlw: TIntegerField;
    CDSet1Ca_Py_Sum: TIntegerField;
    CDSet1Ca_Goyong: TIntegerField;
    CDSet1BASE_MN: TBCDField;
    Memo1: TMemo;
    StatusBar1: TStatusBar;
    BitBtn1: TBitBtn;
    AdvExcel1: TAdvExcel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure DBSumList1SumListChanged(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure CDSet1IDChange(Sender: TField);
    procedure ed_IdKeyPress(Sender: TObject; var Key: Char);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure CDSet1OT_PTM_WTMChange(Sender: TField);
    procedure Timer_SaveTimer(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    st_DeptCd : TStringList;
    i_tmp : Integer;
  public
    { Public declarations }
  end;

var
  GB1600S: TGB1600S;

implementation

uses GBDMT, mUtils, PCLASS1, GB1600B, GASPLHT;

{$R *.DFM}

procedure TGB1600S.FormShow(Sender: TObject);
begin
  st_DeptCd := TStringList.Create;

  With GBDMS.CDSet098 do
  begin
     if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
     First;
     While Not Eof do
     begin
          cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
          st_DeptCd.Add(FieldByName('CCD').AsString);
          Next;
     end;
  end;
  cbx_CostNm.ItemIndex := 0;
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB1600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1600S := nil;
  Action := caFree;
end;

procedure TGB1600S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1600S.Close;
end;

procedure TGB1600S.bbt_QueryClick(Sender: TObject);
var
  s_CostCd : String;
begin
     if Length(cbx_CostNm.Text) > 0 then {입력부서에 값이 있으면}
     begin
          if cbx_CostNm.ItemIndex < 0 then
          begin
               ShowMessage('Enter Key로 부서를 선택하십시요.');
               cbx_CostNm.SetFocus;
               Exit;
          end;
          s_CostCd := st_DeptCD[cbx_CostNm.ItemIndex];
     end
     else
          s_CostCd := '';

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                |
//#|      Description     : 급여기본정보테이블을 조회한다.(1600T에서 필요함)    |
//#|                        단시간 근무자의 근무시간 관리프로그램               |
//#|                        시간 수,별정코드 등에 따라 급여를 계산한다.         |
//#|      Relational Table: GBSALBCT                                            |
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
               Sql.Add('   SELECT   /* Y */ /*개인번호*/   A.ID                ID,            ');
               Sql.Add('            /*성명*/               A.NM                NM,            ');
               Sql.Add('            /*직종*/               A.JOBTYPE_CD        JOBTYPE_CD,    ');
               Sql.Add('            /*직급*/               A.POSRK_CD          POSRK_CD,      ');
               Sql.Add('            /*호봉*/               A.NEW_PYSTEP        NEW_PYSTEP,    ');
               Sql.Add('            /*책임회계단위*/       A.COST_UNT_CD       COST_UNT_CD,   ');
               Sql.Add('            /*입사일*/             A.IN_HOSPI_DT       IN_HOSPI_DT,   ');
               Sql.Add('            /*퇴직일*/             A.RET_DT            RET_DT,        ');
               Sql.Add('            /*별정(코드)*/         A.SPEC_ALWCD        SPEC_ALWCD,    ');
               Sql.Add('            /*별정(단가)*/  CASE   A.SPEC_ALWCD WHEN ''7'' THEN ''시간당 400원'' ');
               Sql.Add('                                                WHEN ''6'' THEN ''시간당 1660원'' ELSE '' '' END   SPEC_CD, ');
               Sql.Add('            /*통상시간*/           ISNULL(B.OT_PTM_WTM,0) OT_PTM_WTM,    ');
               Sql.Add('            /*야간시간*/           ISNULL(B.OT_PTM_OTM,0) OT_PTM_OTM,    ');
               Sql.Add('            /*주휴일시간*/         ISNULL(B.OT_TM2,0)     OT_TM2,        ');
               Sql.Add('            /*호봉급본봉단가*/     ISNULL(B.BASE_MN,0)    BASE_MN        ');
               Sql.Add('     FROM  GBSALBCT A,                                                ');
               Sql.Add('           ( SELECT  ID                           ID,                 ');
               Sql.Add('                     ISNULL(D.ITM_MN,0)           BASE_MN,            ');
               Sql.Add('                     ISNULL(C.OT_PTM_WTM,0)       OT_PTM_WTM,         ');
               Sql.Add('                     ISNULL(C.OT_PTM_OTM,0)       OT_PTM_OTM,         ');
               Sql.Add('                     ISNULL(C.OT_TM2,0)           OT_TM2,             ');
               Sql.Add('                     ISNULL(C.OT_PTM_WTM,0) + ISNULL(C.OT_PTM_OTM,0)   BASE_TIME  ');
               Sql.Add('               FROM  GBSALBCT C, GBPYNMMT D                           ');
               Sql.Add('              WHERE  1   =   1                                        ');
               if Trim(ed_Nm.Text) <> '' then
               Sql.Add('                AND  C.NM LIKE ISNULL(' + '''' + Trim(ed_Nm.Text) + ''', C.NM )||''%''  ');
               if Trim(ed_Id.Text) <> '' then
               Sql.Add('                AND  C.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', C.ID )                     ');
               Sql.Add('                AND  C.COST_UNT_CD != ''BOH''                         ');
               if Trim(s_CostCd) <> '' then
               Sql.Add('                AND  C.COST_UNT_CD = ISNULL(' + '''' + Trim(s_CostCd) + ''', C.COST_UNT_CD ) ');
               Sql.Add('                AND  C.JOBTYPE1_CD = ''4''                            ');
               Sql.Add('                AND  ISNULL(C.RET_DT,CONVERT(CHAR(8),GETDATE(),112)) >=  ');
               Sql.Add('                                  CONVERT(CHAR(4),DATEADD(DD,-1,GETDATE()),112)||''01''  ');
               Sql.Add('                AND  D.ITM_LAR_CD  = ''EA''                           ');
               Sql.Add('                AND  D.ITM_SMA_CD  =  C.POSRK_CD                      ');
               Sql.Add('           ) B                                                        ');
               Sql.Add('    WHERE A.ID = B.ID                                                 ');
               Sql.Add('    ORDER BY  COST_UNT_CD,POSRK_CD,ID                                 ');
               //{최초 조회시는 무조건 책임회계단위,직급,부서순으로 정렬한다.}
               //CDSet1.IndexName := 'COST_UNT_CD;' +
               //                    'POSRK_CD;' +
               //                    'ID;';
               memo1.text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

     if CDSet1.RecordCount < 1 then
          MessageDlg('해당 자료가 없습니다. 확인하십시요.',
                mtWarning, [mbOK],0 )
     else
     begin
          DBGridEH1.SetFocus;
     end;
end;

procedure TGB1600S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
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

procedure TGB1600S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGB1600S.DBSumList1SumListChanged(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    // 합계건수
    st_Cnt.Caption := IntToStr(CDSet1.RecordCount);
    st_WTM.Caption := format('%10.0n',[DBSumList1.SumCollection.items[0].SumValue]);
    st_OTM.Caption := format('%10.0n',[DBSumList1.SumCollection.items[1].SumValue]);
    st_TM2.Caption := format('%10.0n',[DBSumList1.SumCollection.items[2].SumValue]);
    st_Time_Sum.Caption := format('%10.0n',[DBSumList1.SumCollection.items[3].SumValue]);
    st_SpecAlw.Caption := format('%12.0n',[DBSumList1.SumCollection.items[4].SumValue]);
    st_Py_Sum.Caption  := format('%12.0n',[DBSumList1.SumCollection.items[5].SumValue]);
    st_Goyong.Caption  := format('%12.0n',[DBSumList1.SumCollection.items[6].SumValue]);
  end;
end;

procedure TGB1600S.DBGridEH1TitleClick(Column: TColumnEH);
begin
{직급별 개인번호 순이어야 확인이 쉽다고 하여 수정함. 1999.11.03 권혁준}
  if not Column.Field.Calculated then
  begin
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexName := Column.Field.FieldName+';'+CDSet1ID.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet1.IndexName := Column.Field.KeyFields+';'+CDSet1ID.FieldName;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB1600S.CDSet1IDChange(Sender: TField);
begin
     if Length( CDSet1ID.Value ) = 0 then
          Exit;

     if ( CDSet1.State in [dsInsert, dsEdit] ) then
     begin
          {Duplication check}
          //CDSet2.CloneCursor( CDSet1, False );
          if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0],[loCaseInsensitive]) then
          begin
               ShowMessage('같은 개인번호가 존재합니다.');
               CDSet1.delete;
               Exit;
          end;

          Screen.Cursor := crSqlWait;
          GBDMS.CDSet_Comm_Open_Procedure(Trim(CDSet1ID.Value));
          Screen.Cursor := crArrow;

          if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
          begin
               ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
               CDSet1ID.Clear;
               Abort;
               Exit;
          end
          else  {급여마스터에 해당 직원이 있을 경우}
          begin
               if ( Length(GBDMS.CDSet_CommRET_DT.Value) > 0 ) then
               begin
                    if MessageDlg('퇴직자입니다. 계속하시겠습니까?',mtWarning,[mbYes,mbNo],0) = mrNo then
                    begin
                         CDSet1ID.Clear;
                         Abort;
                         Exit;
                    end;
               end;

               CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
               CDSet1JOBTYPE_CD.Value  := GBDMS.CDSet_CommJOBTYPE_CD.Value;
               CDSet1POSRK_CD.Value    := GBDMS.CDSet_CommPOSRK_CD.Value;
               CDSet1NEW_PYSTEP.Value  := GBDMS.CDSet_CommNEW_PYSTEP.Value;
               CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
          end;

          DBGridEH1.EditorMode := True;
          DBGridEH1.SetFocus;
     end;
end;

procedure TGB1600S.ed_IdKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then {Enter키를 누르면}
    bbt_QueryClick(Sender);
end;

procedure TGB1600S.DBGridEH1ColExit(Sender: TObject);
begin
    i_tmp := DBGridEH1.SelectedIndex;
end;

procedure TGB1600S.bbt_PreviewClick(Sender: TObject);
begin
//  ShowMessage('개발 중입니다. -_-; ');

    // if CDSet1.IsEmpty then
    // begin
    //      ShowMessage('조회 후 출력하십시요!');
    //      Exit;
    // end;

     Try
          Screen.Cursor := crSQLWait;
          GB1600R := TGB1600R.Create(Self);
          Screen.Cursor := crArrow;

          with GB1600R do
          begin
               qrlb_Wtm_Sum.Caption := GB1600S.st_WTM.Caption;
               qrlb_Otm_Sum.Caption := GB1600S.st_OTM.Caption;
               qrlb_Tm2_Sum.Caption := GB1600S.st_TM2.Caption;
               qrlb_Py_Sum.Caption := GB1600S.st_Py_Sum.Caption;
               qrlb_Go_Sum.Caption := GB1600S.st_Goyong.Caption;
          end;
          GB1600R.QuickRep1.Preview;
          GB1600R.Close;
     Finally
          Screen.Cursor := crArrow;
     end;
end;

procedure TGB1600S.CDSet1CalcFields(DataSet: TDataSet);
var
  i_Base : Integer;  {기준 시간}
  i_Std  : Integer;  {시간당 단가}
  f_Spec , f_Tong , f_Over , f_Holi, f_PyTot, f_Goyo : Integer;
begin
     with DataSet do
     begin
          FieldByName('Ca_Time_Sum').Value := (FieldByName('OT_PTM_WTM').Value +
                                               FieldByName('OT_PTM_OTM').Value +
                                               FieldByName('OT_TM2').Value ) ;
     end;

     {별정수당 구하기 Begin}

     {통상시간과 야간시간의 합계가 150이상일땐 150시간까지만 인정}
     i_Base :=( CDSet1OT_PTM_WTM.Value + CDSet1OT_PTM_OTM.Value );

     {별정코드에 '6'은 시간당 단가가 1660원임}
     if ( CDSet1SPEC_ALWCD.Value = '6' ) then
     begin
          i_Std := 1660 ;
          {150시간보다 작으면 시간당 단가와 시간합계로 계산한 별정수당}
          if ( i_Base < 150 ) then
               f_Spec := (i_Base * i_Std )
          {150시간이상이면 25만원}
          else
               f_Spec := 250000 ;
     end
     {별정코드에 '7'은 시간당 단가가 400원임}
     else if ( CDSet1SPEC_ALWCD.Value = '7' ) then
     begin
          i_Std := 400 ;
          {150시간보다 작으면 시간당 단가와 시간합계로 계산한 별정수당}
          if ( i_Base < 150 ) then
               f_Spec := (i_Base * i_Std )
          {150시간이상이면 6만원}
          else
               f_Spec := 60000 ;
     end
     else
          f_Spec := 0;

     CDSet1Ca_SpecAlw.Value := f_Spec ;
     {별정수당 구하기 End}

     {급여총액,고용보험 구하기 Begin}
     {단시간 통상근무수당}
     f_Tong := ( CDSet1BASE_MN.AsInteger * CDSet1OT_PTM_WTM.Value );
     //f_Tong := ( CDSet1BASE_MN.Value * CDSet1OT_PTM_WTM.Value );
     {단시간 시간외근무수당}
     f_Over := StrToInt(FloatToStr( CDSet1BASE_MN.Value * CDSet1OT_PTM_OTM.Value * 1.5));
     f_Over := Round( f_Over / 10 );
     f_Over := f_Over * 10 ;
     {단시간 주휴일근무수당}
     f_Holi := ( CDSet1BASE_MN.AsInteger * CDSet1OT_TM2.Value );
     //f_Holi := ( CDSet1BASE_MN.Value * CDSet1OT_TM2.Value );

     f_PyTot := ( f_Tong + f_Over + f_Holi + CDSet1Ca_SpecAlw.Value );

     f_Goyo  := Trunc( f_PyTot * 0.0045 ) ;
     //f_Goyo  := Trunc( f_PyTot * 0.005 ) ;
     f_Goyo  := Trunc( ( f_Goyo + 5) /10 );
     f_Goyo  := f_Goyo * 10 ;

     CDSet1Ca_Py_Sum.Value := f_PyTot;
     CDSet1Ca_Goyong.Value := f_Goyo;
     {급여총액,고용보험 구하기 End}
end;

procedure TGB1600S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
  {추가할 수 없슴.}
  Abort;
end;

procedure TGB1600S.CDSet1OT_PTM_WTMChange(Sender: TField);
var
   iResult : integer;
   RpcErrorMsg: TPchar;
begin
(*
  if MessageDlg('단시간근무자의 급여기본정보 근무시간을 수정하시겠습니까?',
                mtWarning,[mbYes,mbNo],0)= mrNo then
     Exit;
수정을 확인받으려면 remark를 뺀다. *)

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                |
//#|      Description     : 급여기본정보 테이블의 단시간제 근무시간 수를 수정한다.|
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
     {조건에 해당하는 자료 추가}
    iResult :=  FGBSALBCT_U4(CDSet1ID.Value,
                             CDSet1OT_PTM_OTM.NewValue,
                             CDSet1OT_PTM_WTM.NewValue,
                             CDSet1OT_TM2.NewValue );
    if iResult < 0 then
        ShowMessage('급여기본정보의 근무시간 수정에 실패하였습니다.'+#13+
                '확인하십시요.')
     else
          Timer_save.Enabled := True;   
end;


procedure TGB1600S.Timer_SaveTimer(Sender: TObject);
begin
  pn_Save.Left := (GB1600S.Width  - pn_Save.Width) div 2 ;
  pn_Save.Top  := (GB1600S.Height - pn_Save.Height) div 2 ;
  pn_Save.Visible := True;

  if Timer_Save.Interval = 500 Then
  begin
    pn_Save.Visible := False;
    Timer_Save.Enabled := False;
    Timer_Save.Interval := 1;
  end
  else
    Timer_Save.Interval := 500;
end;

procedure TGB1600S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB1600S.BitBtn1Click(Sender: TObject);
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
