unit GB5300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Spin, ComCtrls, ExtCtrls, Buttons, Mask, Grids, DBGridEH,Variants,
  DBGrids, Db, DBClient, DBSumLst, ADODB;

type
  TGB5300S = class(TForm)
    DS_Id: TDataSource;
    DS2: TDataSource;
    gbx_ReAdjmt_Id: TGroupBox;
    pn_PersonAct: TPanel;
    lb_Id: TLabel;
    bbt_Id_Insert: TBitBtn;
    bbt_Id_Delete: TBitBtn;
    ed_Id: TEdit;
    bbt_Clear: TBitBtn;
    DBGrid1: TDBGrid;
    pg1: TPageControl;
    tabs_1: TTabSheet;
    Label3: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    lb_Cnt_1_1: TLabel;
    lb_Cnt_1_2: TLabel;
    lb_Cnt_1_3: TLabel;
    DBGEH_Jik: TDBGridEH;
    tabs_2: TTabSheet;
    Label2: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    lb_Cnt_2_1: TLabel;
    lb_Cnt_2_2: TLabel;
    lb_Cnt_2_3: TLabel;
    DBGEH_Day: TDBGridEH;
    tabs_3: TTabSheet;
    DBGEH_Detail: TDBGridEH;
    DS_List1: TDataSource;
    DBSL_1: TDBSumList;
    DBSL_2: TDBSumList;
    DS_List2: TDataSource;
    bbt_Result: TBitBtn;
    Panel1: TPanel;
    bbt_5310: TBitBtn;
    BitBtn1: TBitBtn;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Label4: TLabel;
    Label1: TLabel;
    rg_Act_Cls: TRadioGroup;
    dtp_Adj_Dt: TDateTimePicker;
    rg_JobType: TRadioGroup;
    bbt_GBY_P_01: TBitBtn;
    rg_Plus_Minus: TRadioGroup;
    dtp_Pay_Dt: TDateTimePicker;
    bbt_GBY_P_02: TBitBtn;
    bbt_Exit: TBitBtn;
    DS_List3: TDataSource;
    Memo1: TMemo;
    CDSet_List1: TADOQuery;
    CDSet_List1Lu_JikJong: TStringField;
    CDSet_List1JOBTYPE_CD: TStringField;
    CDSet_List1IntegerField: TIntegerField;
    CDSet_List1IntegerField2: TIntegerField;
    CDSet_List1IntegerField3: TIntegerField;
    CDSet_List2: TADOQuery;
    CDSet_List2ADJMT_DT: TStringField;
    CDSet_List2TOT_CNT: TIntegerField;
    CDSet_List2M_CNT: TIntegerField;
    CDSet_List2F_CNT: TIntegerField;
    CDSet_List3: TADOQuery;
    CDSet_List3Lu_JikJong: TStringField;
    CDSet_List3ID: TStringField;
    CDSet_List3ADJMT_DT: TStringField;
    CDSet_List3JOBTYPE_CD: TStringField;
    CDSet_List3NM: TStringField;
    CDSet_List3SSN: TStringField;
    CDSet_List3JOBTYPE1_CD: TStringField;
    CDSet_List3POSRK_CD: TStringField;
    CDSet_List3COST_UNT_CD: TStringField;
    CDSet_List3CU_DUTY_CD: TStringField;
    CDSet_List3IN_HOSPI_DT: TStringField;
    CDSet_List3ADDR: TStringField;
    CDSet_Id: TADOQuery;
    CDSet_IdID: TStringField;
    CDSet_IdNM: TStringField;
    CDSet_IdLu_JikJong: TStringField;
    CDSet_IdLu_JikGub: TStringField;
    CDSet_IdNEW_PYSTEP: TStringField;
    CDSet_IdIN_HOSPI_DT: TStringField;
    CDSet_IdLu_CostUntCd: TStringField;
    CDSet_IdLu_Lg_Jobtype: TStringField;
    CDSet_IdJOBTYPE_CD: TStringField;
    CDSet_IdJOBTYPE1_CD: TStringField;
    CDSet_IdPOSRK_CD: TStringField;
    CDSet_IdCOST_UNT_CD: TStringField;
    CDSet_IdSSN: TStringField;
    CDSet2: TADOQuery;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2Lu_JikJong: TStringField;
    CDSet2Lu_JikGub: TStringField;
    CDSet2NEW_PYSTEP: TStringField;
    CDSet2IN_HOSPI_DT: TStringField;
    CDSet2Lu_CostUntCd: TStringField;
    CDSet2Lu_Lg_Jobtype: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2JOBTYPE1_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    CDSet2SSN: TStringField;
    ListBox1: TListBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure bbt_GBY_P_01Click(Sender: TObject);
    procedure ed_IdExit(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_GBY_P_02Click(Sender: TObject);
    procedure DBGEH_JikDblClick(Sender: TObject);
    procedure DBGEH_DayDblClick(Sender: TObject);
    procedure bbt_ResultClick(Sender: TObject);
    procedure DBGEH_DetailDblClick(Sender: TObject);
    procedure DBSL_1SumListChanged(Sender: TObject);
    procedure DBSL_2SumListChanged(Sender: TObject);
    procedure bbt_5310Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    ROW_CNT: String;
    ITEM_LIST: TStringList;
//    oerrorid: Variant;
    gJobtype : String;  {급여지급처리 직종을 위한 변수}
    procedure prCDSetActiveFalse(sWhat:String);
    Procedure CDDataSet_CDSet_List1_Open_Procedure(ADJMT_DT : String);
    Procedure CDDataSet_CDSet_List2_Open_Procedure(ADJMT_DT : String);
    Procedure CDDataSet_CDSet_List3_Open_Procedure(ADJMT_DT,JOBTYPE_CD : String);
    Procedure CDDataSet_CDSet_Id_Open_Procedure(ID,JOBTYPE1_CD,ADJMT_DT : String);
  public
    { Public declarations }
  end;

var
  GB5300S: TGB5300S;

implementation

uses mUtils, GBDMT, GB5440T, GB5310T, GASPLHT, gby_p_01_2004, gby_p_02, comfunc,
  GB54401T;  //gby_p_01,

{$R *.DFM}

procedure TGB5300S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_Adj_Dt.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
     dtp_Pay_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     gJobtype := ''; {급여지급처리 직종을 초기화 시킴}
     if GBDMS.CDSet005.Active = False then GBDMS.CDSet005.Active := True;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
     if GBDMS.CDSet_Lg_Job.Active = False then GBDMS.CDSet_Lg_Job.Active := True;
     ITEM_LIST := TStringList.Create;
end;

procedure TGB5300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5300S := nil;
  Action := caFree;
end;



procedure TGB5300S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5300S.Close;
end;

procedure TGB5300S.ed_IdExit(Sender: TObject);
begin
  if ( Length( ed_Id.Text) > 0 ) and
     ( Length( ed_Id.Text) < 5 ) then
  begin
    MessageDlg( '개인번호 5자리를 정확히 입력하십시요',mtWarning, [mbOK], 0 );
    ed_Id.Clear;
    ed_Id.SetFocus;
  end;
end;

procedure TGB5300S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( key = vk_Return ) and ( Length(ed_Id.Text) = 5 ) then
    bbt_Id_InsertClick(Sender);
end;

procedure TGB5300S.bbt_Id_InsertClick(Sender: TObject);
var
   i, j : Integer;
begin
  if Length(ed_Id.Text) < 5 then
  begin
    ShowMessage('개인번호 5자리를 정확히 입력하십시요');
    Exit;
  end;

  {직종판단}
  gJobtype := JobType1Check(rg_JobType.ItemIndex);

  CDDataSet_CDSet_Id_Open_Procedure(ed_Id.Text,gJobtype,DateToStr2( dtp_Adj_Dt.Date ));

  if CDSet_Id.RecordCount < 1 then
  begin
    ShowMessage('급여기본정보에 해당 직원이 없거나'
                +#13+'해당 정산일자에 기본사항이 없거나' 
                +#13+'선택하신 직종에 없는 개인번호입니다');
    Exit;
  end
  else
  begin
    if CDSet2.Active then  {만약 CDSet2가 열려있다면-즉,CDSet2에 data가 있다면}
    begin
      //ID Check; {Duplication check}
      if CDSet2.Locate('ID',VarArrayOf([CDSet_Id.FieldByName('ID').Value])[0],[]) then
      begin
        ShowMessage('같은 값이 존재합니다.');
        Abort;
      end;

      for j := 0 to CDSet_Id.RecordCount-1 do
      begin
        CDSet2.Append;
        for i:=0 to CDSet_Id.FieldCount-1 do
          CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
        CDSet2.Post;

        if CDSet_Id.RecordCount > 1 then
        begin
          if not CDSet_Id.EOF then
            CDSet_Id.Next;
        end;
      end;
    end
    else  {CDSet2에 처음 data가 들어갈때}
    begin
      CDSet2.Clone(CDSet_Id,ltUnspecified);
      CDSet2.Active := True;
    end;
  end;
  bbt_Id_Delete.Enabled    := True;
  bbt_Clear.Enabled    := True;

  ed_Id.SetFocus;
  ed_Id.SelectAll;
end;

procedure TGB5300S.bbt_Id_DeleteClick(Sender: TObject);
begin
  if CDSet2.RecordCount > 1 then {만약에 CDSet에 있는 data가 1건보다 크다면}
  begin
    CDSet2.Delete;
  end
  else if CDSet2.RecordCount = 1 then {만약에 CDSet에 data가 1건 있다면}
  begin
    CDSet2.delete;
    CDSet2.Active          := False;
    bbt_Id_Delete.Enabled  := False;
    bbt_Clear.Enabled      := False;
  end;
end;

procedure TGB5300S.bbt_ClearClick(Sender: TObject);
begin
  CDSet2.Active            := False;
  bbt_Id_Delete.Enabled    := False;
  bbt_Clear.Enabled        := False;
  ed_Id.SetFocus;
  ed_Id.SelectAll;
end;

procedure TGB5300S.bbt_GBY_P_01Click(Sender: TObject);
var
  rc: Double;
  oerrmsg: String;
  iadj_cls, iadj_dt, iid_wk : String;
  Cnt : Integer;
begin

     if rg_Jobtype.ItemIndex < 0 then
     begin
          MessageDlg('직종을 선택하십시요',mtWarning,[mbOK],0);
          Exit;
     end;

     {처리대상 직종 판단-mUtils.pas}
     gJobtype :=  JobType1Check(rg_JobType.ItemIndex);

     Cnt := 0;

     ITEM_LIST.Clear;
     ListBox1.Items.Clear;
     if ( not CDSet2.IsEmpty ) then {개인별 처리에 값이 있다면}
     begin
          CDSet2.First;
          while not CDSet2.EOF do
          begin
               ITEM_LIST.Add(Trim(CDSet2.FieldByName('ID').AsString));
               Inc(Cnt);
               CDSet2.Next;
          end;
     end ;

     ROW_CNT := IntToStr(Cnt);

     iadj_cls := IntToStr( rg_Act_Cls.ItemIndex + 1 );
     iadj_dt  := DateToStr2( dtp_Adj_Dt.Date );
     iid_wk   := s_UserId;   //작업자 개인번호 등록 요!!!!!

     if ( CDSet2.Active ) then {개인별처리가 Active}
     begin
          if MessageDlg( iadj_dt + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] +
                                   ' 조건으로 '  + #13
                       + ROW_CNT + ' 명의 개인별 근로소득 정산을 하시겠습니까?',
                         mtConfirmation, [mbYes, mbNo], 0) = mrNo then   Exit;
     end
     else    {전체 처리}
     begin
          if MessageDlg( iadj_dt+' '+rg_JobType.Items[rg_JobType.ItemIndex]+
                   '조건으로 '+#13+
                   '전체 근로소득 정산을 계산하시겠습니까?',
                   mtConfirmation, [mbYes, mbNo], 0) = mrNo then   Exit;
     end;

     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 정산 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          ListBox1.Clear;

          rc := gby_calc01_proc_2004(   iadj_cls     ,
                                        iadj_dt      ,
                                        gJobtype     ,
                                        ROW_CNT      ,     // 처리할 개인번호 갯수
                                        ITEM_LIST    ,     // 처리할 개인번호 배열
                                        iid_wk       ,
                                        Memo1        ,
                                        ListBox1     );

     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     if rc <> 0 then
          ShowMessage( '근로소득 정산이 NO 완료되었습니다.' )
     else
          showmessage( '근로소득 정산이 완료되었습니다.');
end;

procedure TGB5300S.BitBtn1Click(Sender: TObject);
begin
  MessageDlg('개발 중입니다.',mtInformation,[mbOK],0);
end;

procedure TGB5300S.bbt_GBY_P_02Click(Sender: TObject);
var
  rc: double;
  oerrmsg: String;
  ipay_dt, iadj_dt, iid_wk : String;
  Cnt : Integer;
  iplus_minus : String;
begin
     if rg_Jobtype.ItemIndex < 0 then
     begin
          MessageDlg('직종을 선택하십시요',mtWarning,[mbOK],0);
          Exit;
     end;

     {처리대상 직종 판단-mUtils.pas}
     gJobtype :=  JobType1Check(rg_JobType.ItemIndex);

     Cnt := 0;

     ITEM_LIST.Clear;
     ListBox1.Items.Clear;
     if ( not CDSet2.IsEmpty ) then {개인별 처리에 값이 있다면}
     begin
          CDSet2.First;
          while not CDSet2.EOF do
          begin
               ITEM_LIST.Add(Trim(CDSet2.FieldByName('ID').AsString));
               Inc(Cnt);
               CDSet2.Next;
          end;
     end ;

     ROW_CNT := IntToStr(Cnt);

     iadj_dt  := DateToStr2( dtp_Adj_Dt.Date );
     ipay_dt  := DateToStr2( dtp_Pay_Dt.Date );
     iplus_minus := IntToStr(rg_Plus_Minus.ItemIndex);
     iid_wk   := s_UserId;   //작업자 개인번호 등록 요!!!!!

     if ( CDSet2.Active ) then {개인별처리가 Active}
     begin
          if MessageDlg( iadj_dt+' '+rg_JobType.Items[rg_JobType.ItemIndex]+
                   ' 조건으로 '+#13
                   +ROW_CNT+'명의 세금징수처리를 하시겠습니까?',
                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then   Exit;
     end
     else    {전체 처리}
     begin
          if MessageDlg( iadj_dt+' '+rg_JobType.Items[rg_JobType.ItemIndex]+
                   '조건으로 '+#13+
                   '전체 세금징수처리를 하시겠습니까?',
                   mtConfirmation, [mbYes, mbNo], 0) = mrNo then     Exit;
     end;


     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 징수 처리 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          ListBox1.Clear;

          rc := gby_calc02_proc(   iadj_dt      ,
                                   ipay_dt      ,
                                   gJobtype     ,
                                   iplus_minus  ,
                                   ROW_CNT      ,     // 처리할 개인번호 갯수
                                   ITEM_LIST    ,     // 처리할 개인번호 배열
                                   iid_wk       ,
                                   Memo1        ,
                                   ListBox1);
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     if rc <> 0 then
     begin
          ShowMessage( '세금징수 처리가 NO 완료되었습니다.' );
     end
     else
          showmessage( '세금징수 처리가 완료되었습니다.');
end;

procedure TGB5300S.bbt_ResultClick(Sender: TObject);
begin

  if pg1.ActivePage.TabIndex = 0 Then
  {직종별 내역}
  begin
    prCDSetActiveFalse('001');

    CDDataSet_CDSet_List1_Open_Procedure(DateToStr2(dtp_Adj_Dt.Date));

    if CDSet_List1.RecordCount < 1 Then
    begin
      ShowMessage('근로소득 정산 내역이 없습니다!');
      CDSet_List1.Active := False;
      exit;
    end;
  end
  else if pg1.ActivePage.TabIndex = 1 Then
  {일자별 내역}
  begin
    prCDSetActiveFalse('101');

    CDDataSet_CDSet_List2_Open_Procedure(DateToStr2(dtp_Adj_Dt.Date));
    if CDSet_List2.RecordCount < 1 Then
    begin
      ShowMessage('근로소득 정산 내역이 없습니다!');
      CDSet_List2.Active := False;
      exit;
    end;
  end
  else if pg1.ActivePage.TabIndex = 2 Then
  {세부 내역}
  begin
     CDDataSet_CDSet_List3_Open_Procedure(DateToStr2(dtp_Adj_Dt.Date),'');

    if CDSet_List3.RecordCount < 1 Then
    begin
      ShowMessage('근로소득 정산 내역이 없습니다!');
      CDSet_List3.Active := False;
      exit;
    end;
  end;
end;

procedure TGB5300S.DBGEH_DayDblClick(Sender: TObject);
begin
(*
  {*** 작업일자 더블클릭하면 '직종별 내역' Tab으로 이동 ***}

  if CDSet_List2.Active = True Then
  begin
    Screen.Cursor := crSqlWait;

    prCDSetActiveFalse('001');

    CDSet_List1.Active := False;
    EP_List1.SelectRPC.Params.ParamByName('ADJMT_DT_i').Value := CDSet_List2ADJMT_DT.Value;
    CDSet_List1.Active := True;

    {직종별 내역으로 이동}
    pg1.SelectNextPage(False);

    {정산일자를 선택한 날짜로 변경한다.}
    dtp_Adj_Dt.Date := StrToDate2(CDSet_List2ADJMT_DT.Value);

    Screen.Cursor := crArrow;
  end;
*)
  {*** 작업일자 더블클릭하면 '세부내역' Tab으로 이동 1999.10.14 박광욱***}
  if CDSet_List2.Active = True Then
  begin
    {정산일자를 선택한 날짜로 변경한다.}
    dtp_Adj_Dt.Date := StrToDate2(CDSet_List2ADJMT_DT.Value);


    prCDSetActiveFalse('001');

    CDDataSet_CDSet_List3_Open_Procedure(DateToStr2(dtp_Adj_Dt.DateTime),'');

    if CDSet_List3.RecordCount < 1 Then
    begin
      ShowMessage('근로소득 정산 내역이 없습니다!');
      CDSet_List3.Active := False;
      exit;
    end;

    {직종별 내역으로 이동}
    pg1.ActivePage := tabs_3 ;

  end;
end;

procedure TGB5300S.DBGEH_JikDblClick(Sender: TObject);
var
  sDate : String;
begin
  {*** 직종 더블클릭하면 '세부 내역' Tab으로 이동 ***}

  if CDSet_List1.Active = True Then
  begin

    if CDSet_List2.Active = True Then
      {일자별이 조회 되어 있다면 선택되어 있는 작업 일자를...}
      sDate := CDSet_List2ADJMT_DT.Value
    else
      {그렇지 않으면 dtp_DT의 날짜...}
      sDate := DateToStr2(dtp_Adj_Dt.Date);

    CDDataSet_CDSet_List3_Open_Procedure(sDate,CDSet_List1JOBTYPE_CD.Value);

    {세부 내역으로 이동}
    pg1.SelectNextPage(False);
  end;
end;

procedure TGB5300S.prCDSetActiveFalse(sWhat:String);
begin
  {직종별 내역}
  if Copy(sWhat,1,1) = '1' Then
    CDSet_List1.Active := False;

  {일자별 내역}
  if Copy(sWhat,2,1) = '1' Then
    CDSet_List2.Active := False;

  {세부 내역}
  if Copy(sWhat,3,1) = '1' Then
    CDSet_List3.Active := False;
end;

procedure TGB5300S.DBGEH_DetailDblClick(Sender: TObject);
begin
  {*** 개인을 더블클릭하면 '연말정산 자료 조회' Form 호출 ***}
(*
  if GB5440S = nil Then
  begin
    GB5440S := TGB5440S.Create(Application);
    GB5440S.Show;
  end
  else
  begin
    GB5440S.WindowState := wsNormal;
    GB5440S.Show;
  end;

  GB5440S.ed_ID.Text := CDSet_list3ID.Value;
  GB5440S.dtp_Adj_Dt.Date := StrToDate2(CDSet_List3ADJMT_DT.Value);
  GB5440S.bbt_QueryClick(Sender);
*)

  if GB54401S = nil Then
  begin
    GB54401S := TGB54401S.Create(Application);
    GB54401S.Show;
  end
  else
  begin
    GB54401S.WindowState := wsNormal;
    GB54401S.Show;
  end;

  GB54401S.ed_ID.Text := CDSet_list3ID.Value;
  GB54401S.dtp_Adj_Dt.Date := StrToDate2(CDSet_List3ADJMT_DT.Value);
  GB54401S.bbt_QueryClick(Sender);
end;

procedure TGB5300S.DBSL_1SumListChanged(Sender: TObject);
begin
  {직종별 내역 인원수}
  lb_Cnt_1_1.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[0].SumValue);
  lb_Cnt_1_2.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[1].SumValue);
  lb_Cnt_1_3.Caption := FormatFloat('#,###',DBSL_1.SumCollection.Items[2].SumValue);
end;

procedure TGB5300S.DBSL_2SumListChanged(Sender: TObject);
begin
  {일자별 내역 인원수}
  lb_Cnt_2_1.Caption := FormatFloat('#,###',DBSL_2.SumCollection.Items[0].SumValue);
  lb_Cnt_2_2.Caption := FormatFloat('#,###',DBSL_2.SumCollection.Items[1].SumValue);
  lb_Cnt_2_3.Caption := FormatFloat('#,###',DBSL_2.SumCollection.Items[2].SumValue);
end;

procedure TGB5300S.bbt_5310Click(Sender: TObject);
begin
  if GB5310S = nil then
  begin
    GB5310S := TGB5310S.Create(Application);
    GB5310S.Show;
  end
  else
  begin
    GB5310S.WindowState := wsNormal;
    GB5310S.Show;
  end;
end;

procedure TGB5300S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
          if ListBox1.Visible = True then ListBox1.Visible := False
          else ListBox1.Visible := True;
     end;
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5300_1                              |
#|      Description     : 연말정산테이블을 조회한다.(GB5300T에서 필요)        |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
Procedure TGB5300S.CDDataSet_CDSet_List1_Open_Procedure(ADJMT_DT : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with CDSet_List1 do
          begin
               Sql.Clear;
               Sql.Add('   SELECT  /*직종*/        JOBTYPE_CD,     ');
               Sql.Add('           /*인원수*/      SUM(1)                                  TOT_CNT,     ');
               Sql.Add('           /*남자인원수*/  SUM(CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END)      M_CNT, ');
               Sql.Add('           /*여자인원수*/  SUM(CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END)      F_CNT  ');
               Sql.Add('     FROM GBYRADJT           ');
               Sql.Add('    WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' ');
               Sql.Add('    GROUP BY JOBTYPE_CD     ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;




{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5300_2                              |
#|      Description     : 연말정산테이블을 조회한다.(GB5300T에서 필요)        |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
Procedure TGB5300S.CDDataSet_CDSet_List2_Open_Procedure(ADJMT_DT : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with CDSet_List2 do
          begin
               Sql.Clear;
               Sql.Add('   SELECT  /*직종*/        ADJMT_DT,     ');
               Sql.Add('           /*인원수*/      SUM(1)                                  TOT_CNT,     ');
               Sql.Add('           /*남자인원수*/  SUM(CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END)      M_CNT, ');
               Sql.Add('           /*여자인원수*/  SUM(CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END)      F_CNT  ');
               Sql.Add('     FROM GBYRADJT           ');
               Sql.Add('    WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' ');
               Sql.Add('    GROUP BY ADJMT_DT     ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;



{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5300_3                              |
#|      Description     : 연말정산테이블을 조회한다.(GB5300T에서 필요)        |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
Procedure TGB5300S.CDDataSet_CDSet_List3_Open_Procedure(ADJMT_DT,JOBTYPE_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with CDSet_List3 do
          begin
               Sql.Clear;
               Sql.Add('   SELECT                                 ');
               Sql.Add('     /*개인번호*/            ID,          ');
               Sql.Add('     /*정산일자*/            ADJMT_DT,    ');
               Sql.Add('     /*직종코드*/            JOBTYPE_CD,  ');
               Sql.Add('     /*성명*/                NM,          ');
               Sql.Add('     /*주민등록번호*/        SSN,         ');
               Sql.Add('     /*직종구분*/            JOBTYPE1_CD, ');
               Sql.Add('     /*직급코드*/            POSRK_CD,    ');
               Sql.Add('     /*책임회계단위코드*/    COST_UNT_CD, ');
               Sql.Add('     /*현재직책코드*/        CU_DUTY_CD,  ');
               Sql.Add('     /*입사일자*/            IN_HOSPI_DT, ');
               Sql.Add('     /*주소*/                ADDR         ');
               Sql.Add('     FROM GBYRADJT           ');
               Sql.Add('    WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' ');
               if Trim(JOBTYPE_CD) <> '' then
               Sql.Add('      AND JOBTYPE_CD = ISNULL(' + '''' + Trim(JOBTYPE_CD) + ''',JOBTYPE_CD) ');
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5300_insert                         |
#|      Description     : 연말정산테이블을 조회한다.(GB5300T에서 필요)        |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
Procedure TGB5300S.CDDataSet_CDSet_Id_Open_Procedure(ID,JOBTYPE1_CD,ADJMT_DT : String);
begin
     with CDSet_Id do
     begin
          Sql.Clear;
          Sql.Add('   SELECT   /*개인번호        */            ID,          ');
          Sql.Add('            /*직종코드        */            JOBTYPE_CD,  ');
          Sql.Add('            /*성명            */            NM,          ');
          Sql.Add('            /*주민등록번호    */            SSN,         ');
          Sql.Add('            /*직종구분        */            JOBTYPE1_CD, ');
          Sql.Add('            /*직급코드        */            POSRK_CD,    ');
          Sql.Add('            /*최신호봉        */            NEW_PYSTEP,  ');
          Sql.Add('            /*책임회계단위코드*/            COST_UNT_CD, ');
          Sql.Add('            /*입사일자        */            IN_HOSPI_DT  ');
          Sql.Add('     FROM GBYRADJT                                       ');
          Sql.Add('    WHERE 1   =        1   ');
          if Trim(ID) <> '' then
          Sql.Add('      AND ID = ' + '''' + Trim(ID) + '''     ');
          if Trim(JOBTYPE1_CD) <> '' then
          Sql.Add('      AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',JOBTYPE1_CD ) ');
          if Trim(ADJMT_DT) <> '' then
          Sql.Add('      AND ADJMT_DT LIKE ' + '''' + Trim(ADJMT_DT) + '%'' ');
          Memo1.Text := '';
          Memo1.Text := Sql.Text;
          Open;
     end;
end;



procedure TGB5300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     ITEM_LIST.Free;
     if GBDMS.CDSet005.Active = True then GBDMS.CDSet005.Active := False;
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
     if GBDMS.CDSet_Lg_Job.Active = True then GBDMS.CDSet_Lg_Job.Active := False;
end;

end.
