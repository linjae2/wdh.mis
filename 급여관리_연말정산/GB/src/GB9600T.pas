unit GB9600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Spin, Db,
  DBClient,  DBSumLst, Variants, ADODB;

type
  TGB9600S = class(TForm)
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    Panel1: TPanel;
    DBGridEH1: TDBGridEH;
    Panel3: TPanel;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    bbt_Query: TBitBtn;
    bbt_Insert: TBitBtn;
    lb_Id: TLabel;
    ed_Id: TEdit;
    lb_Nm: TLabel;
    ed_Nm: TEdit;
    lb_PyYm: TLabel;
    bbt_Exit: TBitBtn;
    GroupBox1: TGroupBox;
    rg_Find_Cond1: TRadioGroup;
    rg_Find_Cond2: TRadioGroup;
    bbt_Upload: TBitBtn;
    ed_OpenFile: TEdit;
    Opdlg_File: TOpenDialog;
    lb_List: TListBox;
    Label2: TLabel;
    Label4: TLabel;
    DBSL_Result: TDBSumList;
    lb_Req: TLabel;
    lb_Ded: TLabel;
    Label5: TLabel;
    ed_SaveFile: TEdit;
    Svdlg_File: TSaveDialog;
    lbx_Error: TListBox;
    bbt_Export_mosalt: TBitBtn;
    bbt_Boramae: TBitBtn;
    bbt_9601: TBitBtn;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    DataSource1: TDataSource;
    CDSet1SSN: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1TEACH_NO: TStringField;
    CDSet1MEMBER_NO: TStringField;
    CDSet1REQ_MONY: TBCDField;
    CDSet1BMONEY: TBCDField;
    CDSet1BGAP: TBCDField;
    CDSet1DED_MONY: TBCDField;
    CDSet1DIF_MONY: TBCDField;
    CDSet1MOD_CTNT: TStringField;
    CDSet1REM: TStringField;
    CDSet1LU_JOBTYPE_NAME: TStringField;
    CDSet1LU_JOB_NAME: TStringField;
    CDSet1Lu_TeachNm: TStringField;
    Memo1: TMemo;
    Temp_Table_Query: TADOQuery;
    CDSet1BD_CLS: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1PY_YM: TStringField;
    CDSet1SSN_1: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure CDSet1IDChange(Sender: TField);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure bbt_UploadClick(Sender: TObject);
    procedure bbt_Export_mosaltClick(Sender: TObject);
    procedure CDSet1DED_MONYChange(Sender: TField);
    procedure CDSet1TEACH_NOChange(Sender: TField);
    procedure bbt_BoramaeClick(Sender: TObject);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
    procedure CDSet1BMONEYChange(Sender: TField);
    procedure bbt_9601Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    ipay_ym : String;
    ROW_CNT: String;
    ITEM_LIST: Variant;
    gJobtype : String;
    rv : Double;
    iResult : String;
  public
    { Public declarations }
  end;

var
  GB9600S: TGB9600S;

implementation

uses {GADMCOT,} GBDMT, mUtils,GB9601T,PCLASS1 , GASPLHT, P9600_F, PCLASS2;

const {상수 선언부분 - 교원공제 관련}
  I_Tmax = 300 ;  {교원공제 최대한계 구좌수. 변경시 값을 바꾸면 됨}
  I_Unit_Mony = 600 ;  {교원공제 구좌당 단가. 변경시 값을 바꾸면 됨}

{$R *.DFM}

procedure TGB9600S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     sped_Mon.Value  := GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
     if GBDMS.CDSet_Teach.Active = False then GBDMS.CDSet_Teach.Active := True;
end;

procedure TGB9600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9600S := nil;
  Action := caFree;
end;

procedure TGB9600S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9600S.Close;
end;

procedure TGB9600S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if  key = vk_Return then
  begin
    if Length(ed_Id.Text) = 5  then
      bbt_QueryClick(Sender)
    else if ( Length(ed_Id.Text) > 0 ) and
            ( Length(ed_Id.Text) < 5 ) then
    begin
      ShowMessage('개인번호를 정확히 입력하십시요.');
      ed_ID.SelectAll;
      ed_ID.SetFocus;
    end;
  end;
end;

procedure TGB9600S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = vk_Return then
    bbt_QueryClick(Sender);
end;

procedure TGB9600S.bbt_QueryClick(Sender: TObject);
var s_Ym : String;
    s_Bd : String;
    s_Bora : String;
    s_condition1 : String; {성명}
    s_condition2 : String; {직종}
    s_condition3 : String; {부서}
    s_condition4 : String; {장기/대여 구분}
    s_condition5 : String; {개인번호}
begin
  s_Ym := '';
  s_Ym := YmToYmm( sped_Year.Text, sped_Mon.Text );

  if ( rg_Find_Cond1.ItemIndex = 1 ) then
    s_Bd := '01' {부담구분이 장기급여. 코드는 '01'임.}
  else if ( rg_Find_Cond1.ItemIndex = 2 ) then
    s_Bd := '03' {부담구분이 대여. 코드는 '03'임.}
  else {전체}
    s_Bd := '';

  gJobtype := '';
  s_Bora := '';

  if ( rg_Find_Cond2.ItemIndex = 1 ) then {일반직임}
    gJobtype := '1'
  else if ( rg_Find_Cond2.ItemIndex = 2 ) then {교수직}
    gJobtype := '3'
  else if ( rg_Find_Cond2.ItemIndex = 3 ) then
    s_Bora := 'BOH'
  else
    gJobtype := '';

  {성명 입력여부 체크}
  if ( Length( ed_Nm.Text ) > 0 ) then
    s_condition1 := ' AND B.NM LIKE ''' + Trim(ed_Nm.Text) + '%' + ''''
  else
    s_condition1 := '';

  {직종여부 체크}
  if ( Length( gJobtype ) > 0 ) then
    s_condition2 := 'AND B.JOBTYPE1_CD = '''+gJobtype+''''
  else
    s_condition2 := '';

  {보라매 여부 체크}
  if ( Length( s_Bora ) > 0 ) then
    s_condition3 := 'AND B.COST_UNT_CD = '''+s_Bora+''''
  else
    s_condition3 := 'AND B.COST_UNT_CD <> ''BOH''';

  {금액구분(장기/대여) 체크}
  if ( Length( s_Bd ) > 0 ) then
    s_condition4 := 'AND A.BD_CLS = '''+s_Bd+''''
  else
    s_condition4 := '';

  {개인번호 체크}
  if ( Length( ed_Id.Text ) > 0 ) then
    s_condition5 := 'AND A.ID = '''+ Trim(ed_Id.Text) + ''''
  else
    s_condition5 := '';

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBTEADDT9600                                |
//#|      Description     : 교원공제테이블을 조회한다.( GB9600T에서 필요함 )    |
//#|      Relational Table: GBTEADDT                                            |
//#+----------------------------------------------------------------------------+
  with CDSet1 do
  begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          Memo1.Text := '';
          Sql.Clear;
          Sql.Add('  SELECT    A.*    , ');
          Sql.Add('            /* 기본정보와 차액*/    A.REQ_MONY - B.BMONEY   BGAP ,  ');
          Sql.Add('            /*주민번호        */    B.SSN             SSN        ,  ');
          Sql.Add('            /*성명            */    B.NM              NM         ,  ');
          Sql.Add('            /*직종            */    B.JOBTYPE_CD      JOBTYPE_CD ,  ');
          Sql.Add('            /*책임회계단위    */    B.COST_UNT_CD     COST_UNT_CD,  ');
          Sql.Add('            /*퇴직일          */    B.RET_DT          RET_DT     ,  ');
          Sql.Add('            /*교원공제번호    */    B.TEACH_NO        TEACH_NO   ,  ');
          Sql.Add('            /* 기본정보 금액  */    B.BMONEY          BMONEY        ');

{          Sql.Add('  SELECT    /*+ use_merge(a b) */                                   ');
          Sql.Add('            /* Y */ /*지급년월*/    A.PY_YM           PY_YM      ,  ');
          Sql.Add('            /*주민번호        */    B.SSN             SSN        ,  ');
          Sql.Add('            /*개인번호        */    A.ID              ID         ,  ');
          Sql.Add('            /*성명            */    B.NM              NM         ,  ');
          Sql.Add('            /*직종            */    B.JOBTYPE_CD      JOBTYPE_CD ,  ');
          Sql.Add('            /*책임회계단위    */    B.COST_UNT_CD     COST_UNT_CD,  ');
          Sql.Add('            /*퇴직일          */    B.RET_DT          RET_DT     ,  ');
          Sql.Add('            /*교원공제번호    */    B.TEACH_NO        TEACH_NO   ,  ');
          Sql.Add('            /* 회원번호       */    A.MEMBER_NO       MEMBER_NO  ,  ');
          Sql.Add('            /* 부담금액구분   */    A.BD_CLS          BBD_CLS     ,  ');
          Sql.Add('            /* 의뢰금         */    A.REQ_MONY        REQ_MONY   ,  ');
          Sql.Add('            /* 기본정보 금액  */    B.BMONEY          BMONEY     ,  ');
          Sql.Add('            /* 기본정보와 차액*/    A.REQ_MONY - B.BMONEY   BGAP ,  ');
          Sql.Add('            /* 공제금         */    A.DED_MONY        DED_MONY  ,   ');
          Sql.Add('            /* 차액           */    A.DIF_MONY        DIF_MONY  ,   ');
          Sql.Add('            /* 변동내역       */    A.MOD_CTNT        MOD_CTNT  ,   ');
          Sql.Add('            /* 비고           */    A.REM             REM           ');
}
          Sql.Add('    FROM   GBTEADDT A,                                              ');
          Sql.Add('          ( SELECT ID,                                              ');
          Sql.Add('                   SSN,                                             ');
          Sql.Add('                   NM,                                              ');
          Sql.Add('                   JOBTYPE1_CD,                                     ');
          Sql.Add('                   JOBTYPE_CD,                                      ');
          Sql.Add('                   COST_UNT_CD,                                     ');
          Sql.Add('                   RET_DT,                                          ');
          Sql.Add('                   TEACH_NO,                                        ');
          Sql.Add('                   ''01''       BBD_CLS,                            ');
          Sql.Add('                   ISNULL(TEACH_MN,0)   BMONEY                      ');
          Sql.Add('              FROM GBSALBCT                                         ');
          Sql.Add('            UNION ALL                                               ');
          Sql.Add('            SELECT ID,                                              ');
          Sql.Add('                   SSN,                                             ');
          Sql.Add('                   NM,                                              ');
          Sql.Add('                   JOBTYPE1_CD,                                     ');
          Sql.Add('                   JOBTYPE_CD,                                      ');
          Sql.Add('                   COST_UNT_CD,                                     ');
          Sql.Add('                   RET_DT,                                          ');
          Sql.Add('                   TEACH_NO,                                        ');
          Sql.Add('                   ''03''       BBD_CLS,                            ');
          Sql.Add('                   ISNULL(TEACH_LND,0)  BMONEY                      ');
          Sql.Add('              FROM GBSALBCT                                         ');
          Sql.Add('          )  B                                                      ');
          Sql.Add('   WHERE A.PY_YM    = ' + '''' + Trim(s_Ym) + '''   ');
          Sql.Add('     AND A.ID      = B.ID                                          ');
          Sql.Add('     AND A.BD_CLS  = B.BBD_CLS                                     ');
          Sql.Add( s_condition2 );
          Sql.Add( s_condition3 );
          Sql.Add( s_condition4 );
          Sql.Add( s_condition5 );
          Memo1.Text := Sql.Text;
          open;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
  end;
  if CDSet1.RecordCount < 1 then
  begin
    MessageDlg('해당 자료가 없습니다.'+#13+
               '새로 입력하려면 신규버튼을 누르십시요.',
               mtInformation,[mbOK],0);
    DBGridEH1.EditorMode := False;

    bbt_Delete.Enabled := False;
    bbt_Save.Enabled := False;
    Exit;
  end;

  bbt_Save.Enabled := True;
  bbt_Delete.Enabled := True;
end;

procedure TGB9600S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('먼저 조회를 하시기 바랍니다.');
    Exit;
  end;
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGridEH1.FrozenCols := 0;
  DBGridEH1.SelectedField := CDSet1ID;
  //DBGridEH1.SelectedField := CDSet1SSN;
  DBGridEH1.EditorMode := True;
  DBGridEH1.SetFocus;
end;

procedure TGB9600S.bbt_DeleteClick(Sender: TObject);
begin
     if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
     begin
          iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBTEADDT');
          if iResult = 'OK' then
               CDSet1.Delete;
          if CDSet1.RecordCount < 1 then
          begin
               bbt_Delete.Enabled := False;
               bbt_Save.Enabled := False;
          end
     end;
end;

procedure TGB9600S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                  CDSet1.Post;

                  DBGridEH1.FrozenCols := 4;
                  //CDSet1MEMBER_NO.ReadOnly := True;
                  //CDSet1BD_CLS.ReadOnly := True;
                  //CDSet1REQ_MONY.ReadOnly := True;
                end;
    mrNo : CDSet1.Cancel;
  end;
end;

procedure TGB9600S.DBGridEH1TitleClick(Column: TColumnEH);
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

procedure TGB9600S.CDSet1IDChange(Sender: TField);
begin
  if Length( CDSet1ID.Value ) = 0 then
    Exit;

//*#+----------------------------------------------------------------------------+*/
//*#|      RPC Name        : gba_sel_GBSALBCTCOMM                                |*/
//*#|      Description     : 급여기본정보테이블과 인사기본정보 테이블을 조회한다.|*/
//*#|                        (공통으로 사용)                                     |*/
//*#|      Relational Table: GBSALBCT, GAINSAMT, GAZIPNOT                        |*/
//*#+----------------------------------------------------------------------------+*/
  GBDMS.CDSet_Comm_Open_Procedure(CDSet1ID.Value);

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
    CDSet1NM.ReadOnly := False;
    CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
    CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
    CDSet1NM.ReadOnly := True;
    //CDSet1COST_UNT_CD.ReadOnly := False;
    CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
    //CDSet1COST_UNT_CD.ReadOnly := True;
    //CDSet1JOBTYPE_CD.ReadOnly := False;
    CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
    //CDSet1JOBTYPE_CD.ReadOnly := True;
  end;

  CDSet1MEMBER_NO.ReadOnly := False;
  CDSet1BD_CLS.ReadOnly := False;
  CDSet1REQ_MONY.ReadOnly := False;

  DBGridEH1.EditorMode := True;
  DBGridEH1.Setfocus;
end;

procedure TGB9600S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGB9600S.CDSet1NewRecord(DataSet: TDataSet);
begin
  //CDSet1PY_YM.Value := YmToYmm( sped_Year.Text, sped_Mon.Text );

  DBGridEH1.SelectedField := CDSet1SSN;
end;

procedure TGB9600S.bbt_UploadClick(Sender: TObject);
var
    rc : longint;
    Cnt,i : Integer;
    oerrmsg: String;
    slText : TStringList;
begin
     Opdlg_File.Options := [ofFileMustExist];
     Opdlg_File.Filter := 'All files (*.*)|*.*|'+
                          'Text files (*.txt)|*.TXT|'+
                          'PRN files (*.prn)|*.PRN|';

     if Opdlg_file.Execute then
     begin
          ed_OpenFile.Clear;
          ed_OpenFile.Text := ( Opdlg_File.FileName );
          lb_List.Clear;
          lb_List.Items.LoadFromFile(Opdlg_File.FileName);
     end;


     if Length(Trim(ed_OpenFile.Text)) = 0 then
     begin
          ShowMessage('입력할 파일을 선택하십시요!');
          Exit;
     end;

     if not FileExists(Trim(ed_OpenFile.Text))then
     begin
          ShowMessage('파일이 존재하지 않습니다. 확인하세요!');
          Exit;
     end;

     ipay_ym := YmToYmm( sped_Year.Text, sped_Mon.Text );
     Cnt := 0;

     ITEM_LIST := VarArrayCreate([0,lb_List.Items.Count - 1],VarOleStr);
     
     for i := 1 to lb_List.Items.Count - 1 do
     begin
          if ( Length(Trim(lb_List.Items[i])) <> 0 ) and
             ( StrToInt( copy( lb_List.Items[i], 1, 1 ) ) = 2 ) then
          begin
               ITEM_LIST[Cnt] := lb_List.Items[i];
               Inc(Cnt);
          end;
     end;

     sysDelay(1);

     ROW_CNT := IntToStr(Cnt);

     if MessageDlg(ed_OpenFile.Text + ' 의 ' + #13 +
                            ROW_CNT + ' 건 을(를) ' +
                            ipay_ym + ' 조건으로 일괄 입력하시겠습니까 ?',
                   mtConfirmation,[mbYes,mbNo],0) = mrNo then  Exit;

  /// 저장화일 지정하기 ///
     ShowMessage('작업결과를 저장시킬 파일을 작성 또는 선택하십시요.');
     Svdlg_File.Execute;
     ed_SaveFile.Text := ( Svdlg_File.FileName );

     GB9600S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해

     {만약 저장할 화일명을 선택하지 않았다면}
     if Length(ed_SaveFile.Text) = 0 then
     begin
          ShowMessage('결과값을 저장할 FILE명을 선택하지 않았습니다.'+#13+
                      '교원공제파일 Upload작업을 취소합니다.');
          Exit;
     end;
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 UPLOAD 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          sysDelay(1);

///*------------------------------------------------------------------*/
///*      교원공제데이터저장 table로 Upload                           */
///*------------------------------------------------------------------*/
          P9600_9603_CALC01_PROCEDURE(  ipay_ym,
                                        StrToInt(ROW_CNT),
                                        ITEM_LIST,
                                        s_UserId);
    //rc :=  gbt_p_9601_proc( oerrmsg  ,
    // /                       oerrorid ,
    //                       ipay_ym   ,
    //                       ROW_CNT   ,
    //                       ITEM_LIST );

    // 서버를 점검한다.
    //prCheckConnection;
  Finally
          GASPLHS.Hide;
          GASPLHS.Free;
  end;

  if rc = 0 then
  begin
    rc := 1 ;
    //DisplayToListBox( GB9600S.lbx_Error, ( rc * 1 ), oerrorid);
  end
  else
  begin
    ShowMessage( 'ERROR 갯수 = ' + oerrmsg );
    rc := rc+1;
    //DisplayToListBox( GB9600S.lbx_Error,  ( rc * 1 ), oerrorid);
  end;

  slText :=  TStringList.Create;
  slText.Add(lbx_Error.Items.Text);
  slText.SaveToFile(ed_SaveFile.Text);
  ShowMessage('작업결과를 파일로 저장하였습니다');
  sltext.Clear;
end;

procedure TGB9600S.bbt_Export_mosaltClick(Sender: TObject);
var
    Cnt, i : Integer;
    oerrmsg: String;
    ipay_ym : String;
    iid_wk  : String;
    oerrorid: Variant;
begin
  ipay_ym := YmToYmm( sped_Year.Text, sped_Mon.Text );

  if MessageDlg( sped_Year.Text+'년'+ sped_Mon.Text+'월 '+
                 '월별급여의 교원공제금 관련 DATA 을(를)'+#13+
                 '교원공제 테이블로 저장하시겠습니까 ?',
                mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 LOAD 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
///*------------------------------------------------------------------*/
///*   월별급여의 교원공제사항을 교원공제테이블로 이관                */
///*------------------------------------------------------------------*/
          P9600_9602_CALC01_PROCEDURE (ipay_ym  ,
                                       iid_wk    );
 (*
    rc :=  gbt_p_9602_proc( oerrmsg  ,
                            ipay_ym  ,
                            iid_wk    );

    // 서버를 점검한다.
    RpcCallNoError(Prc, rc, 'gbt_p_9602_proc', RpcErrorMsg);
//    prCheckConnection;

    if rc <> 0 then
       ShowMessage( oerrmsg )
    else
       ShowMessage('DB처리를 완료하였습니다.');
*)       
  finally
          GASPLHS.Hide;
          GASPLHS.Free;
  end;
end;

procedure TGB9600S.CDSet1DED_MONYChange(Sender: TField);
begin
  {금액증감액은 의뢰금액에서 공제금액을 뺀 것}
  CDSet1DIF_MONY.ReadOnly := False;
  CDSet1DIF_MONY.Value := ( CDSet1REQ_MONY.Value
                         - CDSet1DED_MONY.Value ) ;
  CDSet1DIF_MONY.ReadOnly := True;
end;

procedure TGB9600S.CDSet1TEACH_NOChange(Sender: TField);
var   iResult : integer;
begin
  if MessageDlg('급여기본정보의 교원공제번호를 수정하시겠습니까?',
                mtWarning,[mbYes,mbNo],0)= mrNo then
     Exit;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachno                            |
//#|      Description     : 급여기본정보 테이블의 교원공제번호를 수정한다.      |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
     iResult := -1;
     iResult := FGBSALBCT_U1(CDSet1ID.Value,
                             CDSet1TEACH_NO.NewValue);
     if iResult < 0 then
     begin
          ShowMessage('급여기본정보의 교원번호 수정에 실패하였습니다.'+#13+
                      '확인하십시요.');
     end;
end;

procedure TGB9600S.bbt_BoramaeClick(Sender: TObject);
var
    Cnt, i,j : Integer;
    oerrmsg: String;
    oerrorid: Variant;
begin
  Opdlg_File.Options := [ofFileMustExist];
  Opdlg_File.Filter := 'PRN files (*.prn)|*.PRN|'+'Text files (*.txt)|*.TXT|'+
                       'All files (*.*)|*.*|';

  if Opdlg_file.Execute then
  begin
    ed_OpenFile.Clear;
    ed_OpenFile.Text := ( Opdlg_File.FileName );
    lb_List.Clear;
    lb_List.Items.LoadFromFile(Opdlg_File.FileName);
  end;


  if Length(Trim(ed_OpenFile.Text)) = 0 then
  begin
    ShowMessage('입력할 파일을 선택하십시요!');
    Exit;
  end;

  if not FileExists(Trim(ed_OpenFile.Text))then
  begin
    ShowMessage('파일이 존재하지 않습니다. 확인하세요!');
    Exit;
  end;

  ipay_ym := YmToYmm( sped_Year.Text, sped_Mon.Text );


  try
     GASPLHS := TGASPLHS.create(Application);
     GASPLHS.Lbl_Message.Caption := '자료 UPLOAD 중입니다...';
     GASPLHS.Show;
     GASPLHS.Refresh;
     Cnt := 0;
     ITEM_LIST := VarArrayCreate([0,lb_List.Items.Count-1],VarOleStr);

    for i := 0 to lb_List.Items.Count - 1 do
    begin
      if Length(Trim(lb_List.Items[i])) <> 0 then
      begin
        ITEM_LIST[Cnt] := lb_List.Items[i];
        Inc(Cnt);
      end;
    end;

    ROW_CNT := IntToStr(Cnt);

    if MessageDlg('보라매 자료 '+ed_OpenFile.Text+'의 '+#13+
                ROW_CNT+'건 을(를)'+
                ipay_ym+'조건으로 일괄 입력하시겠습니까 ?',
                mtConfirmation,[mbYes,mbNo],0) = mrNo then  Exit;


    //oerrorid := VarArrayCreate([0,0],VarOleStr);

    sysDelay(1);

///*------------------------------------------------------------------*/
///*      교원공제데이터저장 table로 Upload                           */
///*------------------------------------------------------------------*/
     P9600_9601_CALC01_PROCEDURE(ipay_ym,
                                 StrtoInt(ROW_CNT),
                                 ITEM_LIST,
                                 s_UserId);
(*    rc :=  gbt_p_9603_proc( oerrmsg  ,
                           ipay_ym   ,
                           ROW_CNT   ,
                           ITEM_LIST );

    // 서버를 점검한다.
    prCheckConnection;

    if rc <> 0 then
       ShowMessage( oerrmsg )
    else
       ShowMessage('DB처리를 완료하였습니다.');
*)
  finally
          GASPLHS.Hide;
          GASPLHS.Free;
  end;

end;

procedure TGB9600S.DBSL_ResultSumListChanged(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    // 합계건수
    lb_Req.Caption := format('%16.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
    lb_Ded.Caption := format('%16.0n',[DBSL_Result.SumCollection.items[1].SumValue]);
  end;
end;

procedure TGB9600S.CDSet1BMONEYChange(Sender: TField);
var
   i_num : Integer;
   iResult : integer;
begin
  if MessageDlg('급여기본정보의 금액을 수정하시겠습니까?',
                mtWarning,[mbYes,mbNo],0)= mrNo then
     Exit;

  if CDSet1BD_CLS.Value = '01' then
  begin
  { 소숫점을 저장하지 않기 위해서 }
    if int(CDSet1BMONEY.Value/I_Unit_Mony ) <>
          (CDSet1BMONEY.Value/I_Unit_Mony ) then
    begin
       MessageDlg( '변경하신 금액이'+IntToStr(I_Unit_Mony)+
                   '로 나누어지지 않습니다.'+#13+
                   '금액을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }

    {조건에 해당하는 자료 추가}
    i_Num := StrToInt(FloatToStr(CDSet1BMONEY.Value/I_Unit_Mony ));
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachmn                            |
//#|      Description     : 급여기본정보 테이블의 교원공제금 부분을 수정한다.   |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
     iResult := FGBSALBCT_U2(  i_Num,
                              CDSet1BMONEY.Value,
                              CDSet1ID.Value);

    if iResult < 0 then
    begin
      ShowMessage('급여기본정보의 교원공제금 수정에 실패하였습니다.'+#13+
                  '확인하십시요.');
    end;
  end
  else
  begin
        {조건에 해당하는 자료 추가}
        iResult := FGBSALBCT_U3(CDSet1BMONEY.Value   ,
                                CDSet1ID.Value);
        if iResult < 0 then
        begin
               ShowMessage('급여기본정보의 교원공제대출금 수정에 실패하였습니다.'+#13+
                           '확인하십시요.');
        end;
  end;
end;

procedure TGB9600S.bbt_9601Click(Sender: TObject);
var
  s_Ym : String;
begin
  s_Ym := YmToYmm( sped_Year.Text, sped_Mon.Text );


  GB9601S := TGB9601S.Create(Self);
  GB9601S.sped_Year.Value := sped_Year.Value;
  GB9601S.sped_Mon.Value  := sped_Mon.Value;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBSALBCT9601                                |
//#|      Description     : 급여기본정보테이블과 교원공제테이블을 조회한다.     |
//#|                        (GB9040B 에서 필요함)                               |
//#|      AUTHOR          :                                                     |
//#|      Relational Table: GBSALBCT, GBTEADDT                                  |
//#+----------------------------------------------------------------------------+
     GB9601S.bbt_QueryClick(NIL);
{
  with GB9601S.CDSet1 do
  begin
     Parameters.ParamByName('PY_YM_IN').Value :=  s_Ym;
     open;
  end;
}

  if GB9601S.CDSet1.IsEmpty then
  begin
    ShowMessage('급여기본에는 금액이 있고, 교원공제에 금액이 없는'+#13+
                '직원이 없습니다 !');
    GB9601S.Free;
    Exit;
  end;

  if GB9601S.ShowModal = mrOk then
  begin
//    ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
//    ed_Nm.Text := GB1112S.CDSetnmNM.Value;
//    bbt_QueryClick(Sender);
//    ShowMessage('test');
  end;

  GB9601S.Free;
end;

procedure TGB9600S.CDSet1BeforePost(DataSet: TDataSet);
var
  s_Bd,s_Ym : String;
begin
  s_Ym := '';
  s_Ym := YmToYmm( sped_Year.Text, sped_Mon.Text );
  if ( rg_Find_Cond1.ItemIndex = 1 ) then
    s_Bd := '01' {부담구분이 장기급여. 코드는 '01'임.}
  else if ( rg_Find_Cond1.ItemIndex = 2 ) then
    s_Bd := '03' {부담구분이 대여. 코드는 '03'임.}
  else {전체}
  begin
    s_Bd := '';
    ShowMessage('부담금액구분을 선택하시기 바랍니다.');
    CDSet1.Cancel;
    Exit;
  end;

  if CDSet1.State in [dsEdit,dsInsert] then
  begin
          CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
          GBDMS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          GBDMS.CDSet_Sysdate.Active := False;
          CDSet1.FieldByName('BD_CLS').Value := s_Bd;
          CDSet1.FieldByName('PY_YM').Value := s_Ym;
          if CDSet1.State in [dsInsert] then
               iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBTEADDT')
          else if CDSet1.State in [dsEdit] then
               iResult := FAllTableFieldUpDateQuery_I(CDSet1,'GBTEADDT');
          if iResult <> 'OK' then
          begin
            Showmessage(iResult);
            CDSet1.Cancel;
          end;
  end;
end;

procedure TGB9600S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
  if GBDMS.CDSet_Teach.Active = True then GBDMS.CDSet_Teach.Active := False;
end;

procedure TGB9600S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
