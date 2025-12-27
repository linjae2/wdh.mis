unit GB2100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,Variants,
  ExtCtrls, Grids, DBGridEH, DBCtrls, Db, DBClient,  DBGrids, DBSumLst,
  Spin, ADODB, NumEdit;

type
  TGB2100S = class(TForm)
    pn_3: TPanel;
    pn_1: TPanel;
    dtp_Pay_Dt: TDateTimePicker;
    dblcbx_Pycd: TDBLookupComboBox;
    DS_Id: TDataSource;
    DS2: TDataSource;
    rg_JobType: TRadioGroup;
    ed_Pay_Dt: TEdit;
    DS_Result: TDataSource;
    pn_2: TPanel;
    bbt_Delete: TBitBtn;
    DBSL_Result: TDBSumList;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    bbt_GBA_P_01: TBitBtn;
    bbt_GBX_P_01: TBitBtn;
    bbt_2310: TBitBtn;
    bbt_End_Cls: TBitBtn;
    DS_Minus: TDataSource;
    bbt_Exit: TBitBtn;
    PageControl2: TPageControl;
    TabSheet3: TTabSheet;
    Label1: TLabel;
    DBGEH_Mon: TDBGridEH;
    bbt_Result: TBitBtn;
    st_Result: TStaticText;
    Label2: TLabel;
    TabSheet4: TTabSheet;
    Label7: TLabel;
    DBGEH_Year: TDBGridEH;
    bbt_Y_Result: TBitBtn;
    st_Y_Result: TStaticText;
    Label8: TLabel;
    DS_Y_Result: TDataSource;
    DBSL_Y_Result: TDBSumList;
    sped_Year: TSpinEdit;
    Label9: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    st_Result_W: TStaticText;
    st_Result_M: TStaticText;
    Label5: TLabel;
    Label6: TLabel;
    st_Y_Result_W: TStaticText;
    st_Y_Result_M: TStaticText;
    DS_End: TDataSource;
    pn_MinusView: TPanel;
    bbt_Result_Minus: TBitBtn;
    DBGridEH2: TDBGridEH;
    pn_PersonAct: TPanel;
    bbt_Id_Insert: TBitBtn;
    bbt_Id_Delete: TBitBtn;
    ed_Id: TEdit;
    Panel4: TPanel;
    bbt_Clear: TBitBtn;
    DBGrid1: TDBGrid;
    lb_Pydt: TLabel;
    lb_Pycd: TLabel;
    pn_JobCls: TPanel;
    pn_Professor: TPanel;
    gbx_Ipwon: TGroupBox;
    Label10: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    pn_Jiyul: TPanel;
    rg_Acc_Bonus: TRadioGroup;
    bbt_Cancel4: TBitBtn;
    pn_Bonus: TPanel;
    rg_Act_Bonus: TRadioGroup;
    pn_Spc_Rate: TPanel;
    ed_Spc_Rate: TEdit;
    rg_Kita1: TRadioGroup;
    rg_Kita2: TRadioGroup;
    bbt_Cancel1: TBitBtn;
    bbt_Cancel2: TBitBtn;
    bbt_Cancel3: TBitBtn;
    Label12: TLabel;
    cbx_Jan: TCheckBox;
    StatusBar1: TStatusBar;
    CDSet_End: TADOQuery;
    CDSet_EndEND_COUNT: TIntegerField;
    CDSet_Result: TADOQuery;
    CDSetY_Result: TADOQuery;
    CDSet_id: TADOQuery;
    CDSet2: TADOQuery;
    CDSet_Minus: TADOQuery;
    CDSet_idID: TStringField;
    CDSet_idNM: TStringField;
    CDSet_idLu_JikJong: TStringField;
    CDSet_idLu_JikGub: TStringField;
    CDSet_idNEW_PYSTEP: TStringField;
    CDSet_idIN_HOSPI_DT: TStringField;
    CDSet_idLu_CostUntCd: TStringField;
    CDSet_idLu_Lg_Jobtype: TStringField;
    CDSet_idJOBTYPE_CD: TStringField;
    CDSet_idJOBTYPE1_CD: TStringField;
    CDSet_idPOSRK_CD: TStringField;
    CDSet_idCOST_UNT_CD: TStringField;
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
    CDSet_MinusID: TStringField;
    CDSet_MinusNM: TStringField;
    CDSet_MinusLu_JikJong: TStringField;
    CDSet_MinusLu_JikGub: TStringField;
    CDSet_MinusNEW_PYSTEP: TStringField;
    CDSet_MinusLu_CostUntCd: TStringField;
    CDSet_MinusPY_T_SUM: TFloatField;
    CDSet_MinusD_MONY_SUM: TFloatField;
    CDSet_MinusCREDIT_FS: TFloatField;
    CDSet_MinusNETINCOM: TFloatField;
    CDSet_MinusJOBTYPE_CD: TStringField;
    CDSet_MinusCOST_UNT_CD: TStringField;
    CDSet_MinusPOSRK_CD: TStringField;
    CDSetY_ResultPY_DT: TStringField;
    CDSetY_ResultJOBTYPE1_CD: TStringField;
    CDSetY_ResultEND_CLS: TStringField;
    CDSetY_ResultMAN: TIntegerField;
    CDSetY_ResultWOMAN: TIntegerField;
    CDSetY_ResultACOUNT: TIntegerField;
    CDSet_ResultJOBTYPE_CD: TStringField;
    CDSet_ResultEND_CLS: TStringField;
    CDSet_ResultMAN: TIntegerField;
    CDSet_ResultWOMAN: TIntegerField;
    CDSet_ResultACOUNT: TIntegerField;
    Memo1: TMemo;
    CDSet_ResultJOBNAME: TStringField;
    CDSetY_ResultJOBNAME: TStringField;
    ListBox1: TListBox;
    ed_Silsu: TNumEdit;
    ed_Jojung: TNumEdit;
    Edit1: TEdit;
    Label11: TLabel;
    CheckBox1: TCheckBox;
    Panel1: TPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_2310Click(Sender: TObject);
    procedure bbt_GBA_P_01Click(Sender: TObject);
    procedure rg_Act_BonusClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_GBX_P_01Click(Sender: TObject);
    procedure ed_Spc_RateKeyPress(Sender: TObject; var Key: Char);
    procedure ed_IdExit(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_Id_DeleteClick(Sender: TObject);
    procedure ed_Pay_DtEnter(Sender: TObject);
    procedure dtp_Pay_DtExit(Sender: TObject);
    procedure DBSL_ResultSumListChanged(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_ResultClick(Sender: TObject);
    procedure bbt_Result_MinusClick(Sender: TObject);
    procedure bbt_End_ClsClick(Sender: TObject);
    procedure bbt_Y_ResultClick(Sender: TObject);
    procedure DBSL_Y_ResultSumListChanged(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure bbt_Cancel1Click(Sender: TObject);
    procedure bbt_Cancel2Click(Sender: TObject);
    procedure bbt_Cancel3Click(Sender: TObject);
    procedure rg_JobTypeClick(Sender: TObject);
    procedure bbt_Cancel4Click(Sender: TObject);
    procedure rg_Acc_BonusClick(Sender: TObject);
    procedure ed_Silsu1Exit(Sender: TObject);
    procedure ed_Jojung1Exit(Sender: TObject);
    procedure ed_Jojung1Change(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure ed_SilsuChange(Sender: TObject);
    procedure ed_JojungChange(Sender: TObject);
    procedure ed_SilsuExit(Sender: TObject);
    procedure ed_JojungExit(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
  private
    { Private declarations }
    ROW_CNT: String;
    ITEM_LIST: Variant;
    oerrorid: Variant;
    gJobtype : String;  {급여지급처리 직종을 위한 변수}
    s_Bns_Kind : String; {교수직 상여구분을 위한 변수}

    f_Jigub : Double; {지정진료수당 지급율 산정용 변수}
  public
    { Public declarations }
  end;

var
  GB2100S: TGB2100S;

implementation

uses PGAMAIN, mUtils, GBDMT, GB2310T, GASPLHT, gba_p_01, comfunc,
      gba_p_02, gbx_p_01, gbe_p_01, gba_p_05,gba_p_03,gba_p_04;

{$R *.DFM}

procedure TGB2100S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Pay_Dt.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
  sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
  GBDMS.CDSet_Sysdate.Active := False;

  {지급코드는 '일반급여'가 기본적으로 나타나게}
  dblcbx_Pycd.KeyValue := '1';

  gJobtype := ''; {급여지급처리 직종을 초기화 시킴}
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet_Lg_Job.Active = False then GBDMS.CDSet_Lg_Job.Active := True;
  if GBDMS.CDSet_JobNm.Active = False then GBDMS.CDSet_JobNm.Active := True;
end;

procedure TGB2100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2100S := nil;
  Action := caFree;
end;

procedure TGB2100S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB2100S.Close;
end;

procedure TGB2100S.bbt_2310Click(Sender: TObject);
begin
  if GB2310S = nil then
  begin
    GB2310S := TGB2310S.Create(Application);
    GB2310S.dtp_Pydt.Date := dtp_Pay_Dt.Date;
    GB2310S.dblcbx_Pycd.KeyValue := dblcbx_Pycd.KeyValue;
    GB2310S.rg_JobType.ItemIndex := rg_Jobtype.ItemIndex;
    GB2310S.ed_Id.Text  := ed_Id.Text;
(*    if Length(GB2310S.ed_Id.Text) > 0 then
      gb2310s.bbt_QueryClick(Sender);*)
    GB2310S.Show;
  end
  else
  begin
    GB2310S.WindowState := wsNormal;
    GB2310S.Show;
  end;
end;

procedure TGB2100S.rg_Act_BonusClick(Sender: TObject);
begin
  if rg_Act_Bonus.ItemIndex = 4 then
  begin
    pn_Spc_Rate.Visible := True;
  end
  else
    pn_Spc_Rate.Visible := False;
end;

procedure TGB2100S.bbt_GBA_P_01Click(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  ipay_dt, ipay_cd, ispc_rate,
  ibns_kind, ikita1, ikita2, iid_wk : String;
  Cnt,i,j,iid_unfee : Integer;
  msg_str1 : string;
  msg_str2 : string;
  msg_str3 : string;
  {교수직용 변수}
  msg_str4 : string;
  ijobtype1_cd, iid_calc, ijiyul : String;
begin
     if MessageDlg(ed_Pay_Dt.Text + '  ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' 급여계산시 ' +  #13 +
                   '  급여기초자료(기타공제2,기타지급2)에  '+ #13 +
                   '  해당하는 금액을 초기화 작업을 하신 후 ' + #13 +
                   '  급여 계산 작업을 진행하시겠습니까? ',
                   mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     begin
          gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
          ijobtype1_cd := gJobtype ;

          Delete_GBSALBCT_Other_JeaSuDang(gJobtype);
     end;


     {급여지급일자에 값이 입력되지 않았으면 급여가 계산되지 않도록}
     if Length(ed_Pay_Dt.Text) = 0 then
     begin
          MessageDlg('급여지급일자를 입력하십시요',mtWarning,[mbOK],0 );
          ed_Pay_DtEnter(Sender);
          Exit;
     end;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                             |
//#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
//#|                        급여 마감처리 확인 작업                             |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '급여계산 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with CDSet_End do
          begin
               Try
                    Memo1.Text := '';
                    Sql.Clear;
                    Sql.Add('  SELECT  COUNT(*)   END_COUNT    FROM GBMOSALT  ');
                    Sql.Add('   WHERE PY_DT =' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + ''' ');
                    Sql.Add('     AND PY_CD =' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                    Sql.Add('     AND ISNULL(END_CLS,''N'') = ''Y''           ');
                    Memo1.Text := Sql.Text;
                    Open;
               Finally
               end;
          end;


          if CDSet_EndEnd_count.Value > 0 then
          begin
               MessageDlg('이미 마감처리된 자료입니다.', mtWarning,[mbOK],0);
               Exit;
          end;

          Cnt := 0;
          ITEM_LIST := VarArrayCreate([0,0],VarOleStr);

          if not CDSet2.IsEmpty then
          begin
               CDSet2.First;
               ITEM_LIST := VarArrayCreate([0,CDSet2.RecordCount - 1],VarOleStr);

               while not CDSet2.EOF do
               begin
                    ITEM_LIST[Cnt] :=  CDSet2ID.Value;
                    Inc(Cnt);
                    CDSet2.Next;
               end;
          end;

          ROW_CNT := IntToStr(Cnt);

          if rg_Jobtype.ItemIndex < 0 then
          begin
               MessageDlg('직종을 선택하십시요',mtWarning,[mbOK],0);
               Exit;
          end;

          {직종판단함수 Call}
          gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
          ijobtype1_cd := gJobtype ;

          ipay_dt      := DateToStr2( dtp_Pay_Dt.Date );
          ipay_cd      := dblcbx_Pycd.KeyValue;
          ispc_rate    := ed_Spc_Rate.Text;
          ibns_kind    := IntToStr(rg_Act_Bonus.ItemIndex + 1 );
          ikita1       := IntToStr(rg_Kita1.ItemIndex + 1 );
          ikita2       := IntToStr(rg_Kita2.ItemIndex + 1 );
          iid_wk       := s_UserId;   //작업자
          if CheckBox1.Checked then
           iid_unfee := 1
          else
           iid_unfee := 0;

          msg_str1 := fnRadioValue( rg_Act_Bonus ); {상여처리 구분 명칭}
          msg_str2 := fnRadioValue( rg_Kita1     ); {기타처리1 구분 명칭}
          msg_str3 := fnRadioValue( rg_Kita2     ); {기타처리2 구분 명칭}
          msg_str4 := fnRadioValue( rg_Acc_Bonus ); {교수직 상여처리 구분 명칭}


          if (CDSet2.Active) and ( gJobtype <> '3' ) then
          begin
               if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                             dblcbx_Pycd.Text + '조건으로 '+ #13 +
                             '상여처리   → ' + msg_str1 + #13 +
                             '기타처리1  → ' + msg_str2 + #13 +
                             '기타처리2  → ' + msg_str3 + #13 +
                             ROW_CNT + '명의 개인별 급여를 계산하시겠습니까?',
                             mtConfirmation, [mbYes, mbNo], 0) = mrNo then   Exit;
          end
          else
          begin
               if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                             dblcbx_Pycd.Text + '조건으로 ' + #13 +
                             '상여처리   → ' + msg_str1 + #13 +
                             '기타처리1  → ' + msg_str2 + #13 +
                             '기타처리2  → ' + msg_str3 + #13 +
                             '전체 급여를 계산하시겠습니까?',
                             mtConfirmation, [mbYes, mbNo], 0) = mrNo then   Exit;
          end;
          if ( gJobtype = '1' ) then {일반직을 선택한 경우}
          begin
               rc := gba_calc01_proc(oerrmsg      ,     //var oerrmsg: String;
                                     ipay_dt      ,
                                     ipay_cd      ,
                                     gJobtype     ,
                                     ROW_CNT      ,     // 처리할 개인번호 갯수
                                     ITEM_LIST    ,     // 처리할 개인번호 배열
                                     ispc_rate    ,
                                     ibns_kind    ,
                                     ikita1       ,
                                     ikita2       ,
                                     iid_wk       ,
                                     iid_unfee    ,
                                     ListBox1);
               if rc <> 0 then
               begin
                    ShowMessage( oerrmsg );
               end
               else
                    showmessage( '일반직 급여계산이 완료되었습니다.');
          end
          else if ( gJobtype = '2' ) then {전공의를 선택한 경우}
          begin
               rc := gba_calc02_proc(oerrmsg      ,     //var oerrmsg: String;
                                    ipay_dt      ,
                                    ipay_cd      ,
                                    gJobtype     ,
                                    ROW_CNT      ,     // 처리할 개인번호 갯수
                                    ITEM_LIST    ,     // 처리할 개인번호 배열
                                    ispc_rate    ,
                                    ibns_kind    ,
                                    ikita1       ,
                                    ikita2       ,
                                    iid_wk  );

               if rc <> 0 then
               begin
                    ShowMessage( oerrmsg );
               end
               else
                    showmessage( '전공의 급여계산이 완료되었습니다.');
          end
          else if ( gJobtype = '3' ) then {교수직인 경우는 }
          begin
               ibns_kind    := s_Bns_Kind;
               ijiyul       := pn_Jiyul.Caption;

               if CDSet2.Active then
               begin
                    if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                                   dblcbx_Pycd.Text + #13 +
                                   '상여처리  → ' + msg_str4 + #13 +
                                   '지급율    → ' + ijiyul + ' 의 조건으로 ' + #13 +
                                   ROW_CNT + ' 명의 개인별 급여를 계산하시겠습니까?',
                                   mtConfirmation, [mbYes, mbNo], 0) = mrNo then  Exit;
               end
               else
               begin
                    if MessageDlg(ed_Pay_Dt.Text + ' ' + rg_JobType.Items[rg_JobType.ItemIndex] + ' ' +
                                   dblcbx_Pycd.Text + #13 +
                                   '상여처리  → ' + msg_str4 + #13 +
                                   '지급율    → ' + ijiyul + ' 의 조건으로 ' + #13 +
                                   '전체 급여를 계산하시겠습니까?',
                                    mtConfirmation, [mbYes, mbNo], 0) = mrNo then    Exit;
               end;
               rc := gba_calc03_proc(oerrmsg      ,     //var oerrmsg: String;
                                    ipay_dt      ,
                                    ipay_cd      ,
                                    ijobtype1_cd ,
                                    ROW_CNT      ,     // 처리할 개인번호 갯수
                                    ITEM_LIST    ,     // 처리할 개인번호 배열
                                    ibns_kind    ,
                                    ijiyul       ,
                                    iid_wk  );
               if rc <> 0 then
               begin
                    ShowMessage( oerrmsg );
               end
               else
                    showmessage( '교수직 급여계산이 완료되었습니다.');
          end
          else  {단시간을 선택한 경우}
          begin
               rc := gba_calc04_proc(oerrmsg      ,     //var oerrmsg: String;
                                    ipay_dt      ,
                                    ipay_cd      ,
                                    gJobtype     ,
                                    ROW_CNT      ,     // 처리할 개인번호 갯수
                                    ITEM_LIST    ,     // 처리할 개인번호 배열
                                    ispc_rate    ,
                                    ibns_kind    ,
                                    ikita1       ,
                                    ikita2       ,
                                    iid_wk  );

               if rc <> 0 then
               begin
                    ShowMessage( oerrmsg );
               end
               else
                    showmessage( '단시간 급여계산이 완료되었습니다.');
          end ;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     { 작업 후 월별급여인원을 확인하기 위해 }
     bbt_ResultClick(Sender);
end;

procedure TGB2100S.bbt_GBX_P_01Click(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  ipay_dt, ipay_cd, iid_wk,ikita2 : String;
  Cnt,iid_unfee : Integer;
  i_option : String;
begin
     {급여지급일자에 값이 입력되지 않았으면 세금이 계산되지 않도록}
     if Length(ed_Pay_Dt.Text) = 0 then
     begin
          MessageDlg('급여지급일자를 입력하십시요',mtWarning,[mbOK],0 );
          ed_Pay_DtEnter(Sender);
          Exit;
     end;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                             |
//#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
//#|                        급여 마감처리 확인 작업                             |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '세금 계산 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with CDSet_End do
          begin
               Try
                    Sql.Clear;
                    Sql.Add('  SELECT  COUNT(*)   END_COUNT    FROM GBMOSALT  ');
                    Sql.Add('   WHERE PY_DT = ' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + '''   ');
                    Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''   ');
                    Sql.Add('     AND ISNULL(END_CLS,''N'') = ''Y''           ');
                    Open;
                    Memo1.Text := '';
                    memo1.Text := Sql.Text;
               Finally
               end;
          end;
          if CDSet_EndEnd_count.Value > 0 then
          begin
               MessageDlg('이미 마감처리된 자료입니다.', mtWarning,[mbOK],0);
               Exit;
          end;

          if rg_Jobtype.ItemIndex < 0 then
          begin
               MessageDlg('직종을 선택하십시요',mtWarning,[mbOK],0);
               Exit;
          end;

          {처리대상 직종 판단-mUtils.pas}
          gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
          ikita2       := IntToStr(rg_Kita2.ItemIndex + 1 );
          if CheckBox1.Checked then
           iid_unfee := 1
          else
           iid_unfee := 0;

          Cnt := 0;
          ITEM_LIST := VarArrayCreate([0,0],VarOleStr);

          if   ( not CDSet2.IsEmpty ) and
               ( PageControl1.ActivePage = TabSheet1 ) then {개인별 처리 page면}
          begin
               CDSet2.First;
               ITEM_LIST := VarArrayCreate([0,CDSet2.RecordCount - 1],VarOleStr);

               while not CDSet2.EOF do
               begin
                    ITEM_LIST[Cnt] :=  CDSet2ID.Value;
                    Inc(Cnt);
                    CDSet2.Next;
               end;
          end
          else   if ( not CDSet_Minus.IsEmpty ) and
                    ( PageControl1.ActivePage = TabSheet2 ) then {마이너스 확인page면}
          begin
               CDSet_Minus.First;
               ITEM_LIST := VarArrayCreate([0,CDSet_Minus.RecordCount - 1],VarOleStr);

               while not CDSet_Minus.EOF do
               begin
                    ITEM_LIST[Cnt] :=  CDSet_MinusID.Value;
                    Inc(Cnt);
                    CDSet_Minus.Next;
               end;
          end;

          ROW_CNT := IntToStr(Cnt);


          ipay_dt      := DateToStr2( dtp_Pay_Dt.Date );
          ipay_cd      := dblcbx_Pycd.KeyValue;
          iid_wk       := s_UserId;   //작업자 개인번호 등록 요!!!!!

          if cbx_Jan.Checked then
               i_option := '1';

          //ShowMessage( 'i_option = '+i_option );

          if ( CDSet2.Active ) and
             ( PageControl1.ActivePage = TabSheet1 ) then {개인별처리가 Active}
          begin
               if MessageDlg(ed_Pay_Dt.Text+' '+rg_JobType.Items[rg_JobType.ItemIndex]+' '+
                            dblcbx_Pycd.Text+'조건으로 '+#13
                            + ROW_CNT+'명의 개인별 세금을 계산하시겠습니까?',
                              mtConfirmation, [mbYes, mbNo], 0) = mrNo then  Exit;
          end
          else if ( CDSet_Minus.Active ) and
                  ( PageControl1.ActivePage = TabSheet2 ) then {마이너스확인 Active}
          begin
               if MessageDlg(ed_Pay_Dt.Text+' '+rg_JobType.Items[rg_JobType.ItemIndex]+' '+
                            dblcbx_Pycd.Text+'조건으로 '+#13
                            + ROW_CNT+'명의 마이너스금액자 세금을 계산하시겠습니까?',
                              mtConfirmation, [mbYes, mbNo], 0) = mrNo then  Exit;
          end
          else
          begin
               if MessageDlg(ed_Pay_Dt.Text+' '+rg_JobType.Items[rg_JobType.ItemIndex]+' '+
                             dblcbx_Pycd.Text+'조건으로 '+#13+
                            '전체 세금을 계산하시겠습니까?',
                             mtConfirmation, [mbYes, mbNo], 0) = mrNo then  Exit;
          end;

          // call rpc
          {작업 중 패널을 보여주고 animate 실행하는 프로시져 실행 - mUtils.pas 참조}
          rc := gbx_calc01_proc(oerrmsg      ,     //var oerrmsg: String;
                                ipay_dt      ,
                                ipay_cd      ,
                                gJobtype     ,
                                i_option     ,     // 잔액계산 여부
                                ROW_CNT      ,     // 처리할 개인번호 갯수
                                ITEM_LIST    ,     // 처리할 개인번호 배열
                                iid_wk       ,
                                ikita2       ,
                                Edit1.Text   ,
                                IntToStr(iid_unfee)    ,
                                10000,
                                ListBox1  );

          if rc <> 0 then
          begin
               ShowMessage( oerrmsg );
          end
          else
               showmessage( '세금계산이 완료되었습니다.');
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     { 작업 후 월별급여인원을 확인하기 위해 }
     bbt_ResultClick(Sender);
end;

procedure TGB2100S.ed_Spc_RateKeyPress(Sender: TObject; var Key: Char);
begin
     if ( Sender = ed_Spc_Rate ) and
        ( not ( key in ['0'..'9',#8] ) ) then key := #0;
end;

procedure TGB2100S.ed_IdExit(Sender: TObject);
begin
  if ( Length( ed_Id.Text) > 0 ) and
     ( Length( ed_Id.Text) < 5 ) then
  begin
    MessageDlg( '개인번호 5자리를 정확히 입력하십시요',mtWarning, [mbOK], 0 );
    ed_Id.Clear;
    ed_Id.SetFocus;
  end;
end;

procedure TGB2100S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( key = vk_Return ) and ( Length(ed_Id.Text) = 5 ) then
    bbt_Id_InsertClick(Sender);
end;

procedure TGB2100S.bbt_Id_InsertClick(Sender: TObject);
var
   i, j : Integer;
begin
     if Length(ed_Id.Text) < 5 then
     begin
          ShowMessage('개인번호 5자리를 정확히 입력하십시요');
          Exit;
     end;

     {직종판단}
     gJobtype := JobType1_3Check(rg_JobType.ItemIndex);

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 급여기본정보테이블을 조회한다.- GB2100T에서 필요    |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
     with CDSet_Id do
     begin
          Try
               Screen.Cursor := crSqlWait;
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT    /*개인번호        */       ID,             ');
               Sql.Add('            /*직종코드        */       JOBTYPE_CD,     ');
               Sql.Add('            /*성명            */       NM,             ');
               Sql.Add('            /*주민등록번호    */       SSN,            ');
               Sql.Add('            /*직종구분        */       JOBTYPE1_CD,    ');
               Sql.Add('            /*직급코드        */       POSRK_CD,       ');
               Sql.Add('            /*최신호봉        */       NEW_PYSTEP,     ');
               Sql.Add('            /*책임회계단위코드*/       COST_UNT_CD,    ');
               Sql.Add('            /*입사일자        */       IN_HOSPI_DT     ');
               Sql.Add('  FROM GBSALBCT                                        ');
               Sql.Add('  WHERE ID = ' + '''' + Trim(Ed_id.Text) + '''   ');
               Sql.Add('    AND JOBTYPE1_CD =' + '''' + Trim(gJobType) + '''  ');
               memo1.Text := Sql.Text;
               Open;
          Finally
               Screen.Cursor := crArrow;
          end;
     end;

     if CDSet_Id.RecordCount < 1 then
     begin
          ShowMessage('급여기본정보에 해당 직원이 없거나'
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
                    begin
                         CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
                    end;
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

procedure TGB2100S.bbt_Id_DeleteClick(Sender: TObject);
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

procedure TGB2100S.bbt_ClearClick(Sender: TObject);
begin
       CDSet2.Active            := False;
       bbt_Id_Delete.Enabled    := False;
       bbt_Clear.Enabled        := False;
     //  ed_Id.Clear; {개인번호도 보여지길 원치 않으면 clear함.}
       ed_Id.SetFocus;
       ed_Id.SelectAll;
end;

procedure TGB2100S.ed_Pay_DtEnter(Sender: TObject);
begin
       dtp_Pay_Dt.Left := ed_Pay_Dt.Left; {왼쪽 위치에 보여준다}
       dtp_Pay_Dt.Top  := ed_Pay_Dt.Top;  {높이를 찾아가도록 함}
       dtp_Pay_Dt.BringToFront;
       dtp_Pay_Dt.Visible := True;

       {SetFocus를 시켜주어야지 dtp_Pay_DtExit procedure가 유효해진다.}
       dtp_Pay_Dt.SetFocus;
end;

procedure TGB2100S.dtp_Pay_DtExit(Sender: TObject);
begin
       dtp_Pay_Dt.Visible := False; {datetimepicker를 빠져나오면 visible을 false로}
       ed_Pay_Dt.Text := DateToStr(dtp_Pay_Dt.Date);
       //if Copy(ed_Pay_Dt.Text,6,2) =
end;

procedure TGB2100S.bbt_DeleteClick(Sender: TObject);
var
  s_Id : String;
  rc: longint;
  oerrmsg: String;
  ipay_dt, ipay_cd, iid_calc : String;
begin
       {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
       if Length(ed_Pay_Dt.Text) = 0 then
         begin
          MessageDlg('삭제하고자 하는 급여지급일자를 입력하십시요',mtWarning,[mbOK],0 );
          ed_Pay_DtEnter(Sender);
          Exit;
       end;

       //if CDSet2.Active = False then Exit;
       {직종판단}
       gJobtype := JobType1_3Check(rg_JobType.ItemIndex);

       if rg_Jobtype.ItemIndex < 0 then
       begin
         MessageDlg('직종을 선택하십시요',mtWarning,[mbOK],0);
         Exit;
       end;

       s_Id := ''; {s_Id의 초기화}
       if length( ed_Id.Text ) > 0 then {개인번호가 입력되어 있으면}
         s_Id := '개인번호 '+ed_Id.Text ;

       if MessageDlg(ed_Pay_Dt.Text+' '+dblcbx_Pycd.Text+' '+
                     rg_JobType.Items[rg_JobType.ItemIndex]+' '
                     + s_Id +'의'+#13+'월별급여 DATA를 정말로 삭제하시겠습니까?',
                     mtWarning,[mbYes,mbNo],0) = mrNo then
         Exit
       else
       begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '급여 삭제 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;

               if CDSet2.Active = True then
               begin
                   CDSet2.First;
                   While not CDSet2.Eof do
                   begin
                       ipay_dt      := DateToStr2( dtp_Pay_Dt.Date );
                       ipay_cd      := dblcbx_Pycd.KeyValue;
                       iid_calc     := Trim(CDSet2.FieldByName('ID').AsString);
                       //iid_calc     := ed_Id.Text;

                       rc := gb_p_2100_proc(oerrmsg      ,     //var oerrmsg: String;
                                            ipay_dt      ,
                                            ipay_cd      ,
                                            gJobtype     ,
                                            iid_calc  );
                       CDSet2.Next;
                   end;
               end
               else
               begin
                   ipay_dt      := DateToStr2( dtp_Pay_Dt.Date );
                   ipay_cd      := dblcbx_Pycd.KeyValue;
                   rc := gb_p_2100_proc(oerrmsg      ,     //var oerrmsg: String;
                                        ipay_dt      ,
                                        ipay_cd      ,
                                        gJobtype     ,
                                        ''  );
               end;
               if rc <> 0 then
                    MessageDlg(oerrmsg,mtInformation,[mbOK],0)
               else
                    ShowMessage('월별급여내역의 해당 자료가 삭제 되었습니다');
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
       end;
       { 작업 후 월별급여인원을 확인하기 위해 }
       bbt_ResultClick(Sender);
end;

procedure TGB2100S.bbt_ResultClick(Sender: TObject);
begin
     {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
     if Length(ed_Pay_Dt.Text) = 0 then
     begin
          MessageDlg('급여지급일자를 입력하십시요',mtWarning,[mbOK],0 );
          ed_Pay_DtEnter(Sender);
          Exit;
     end;

     {직종판단}
     gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
     with CDSet_Result do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT /*대분직종    */    JOBTYPE_CD    JOBTYPE_CD,  ');
               Sql.Add('         /*마감여부     */   END_CLS        END_CLS,      ');
               Sql.Add('         /*남자 인원수*/     SUM(MAN)       MAN,          ');
               Sql.Add('         /*여자 인원수*/     SUM(WOMAN)     WOMAN,        ');
               Sql.Add('         /*인원수     */     SUM(ACOUNT)    ACOUNT  FROM (  ');
               Sql.Add('  SELECT /*대분직종    */    JOBTYPE_CD                      JOBTYPE_CD,  ');
               Sql.Add('         /*마감여부     */   END_CLS                              END_CLS,  ');
               Sql.Add('         /*남자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )   MAN,');
               Sql.Add('         /*여자 인원수*/     0 WOMAN,');
               Sql.Add('         /*인원수     */     COUNT(*)                             ACOUNT   ');
               Sql.Add('   FROM GBMOSALT                           ');
               Sql.Add('  WHERE PY_DT = ' + '''' + Trim(DateToStr2(dtp_pay_Dt.Date)) + '''  ');
               Sql.Add('    AND PY_CD = ' + '''' + Trim(dblcbx_pycd.KeyValue) + '''  ');
               Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''  ');
               Sql.Add('    AND SUBSTRING(SSN,7,1) = ''1''  ');
               Sql.Add('   GROUP BY JOBTYPE_CD, END_CLS    ');
               Sql.Add('  UNION ALL ');
               Sql.Add('  SELECT /*대분직종    */    JOBTYPE_CD                      JOBTYPE_CD,  ');
               Sql.Add('         /*마감여부     */   END_CLS                              END_CLS,  ');
               Sql.Add('         /*남자 인원수*/     0   MAN,');
               Sql.Add('         /*여자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END ) WOMAN,');
               Sql.Add('         /*인원수     */     COUNT(*)                             ACOUNT   ');
               Sql.Add('   FROM GBMOSALT                           ');
               Sql.Add('  WHERE PY_DT = ' + '''' + Trim(DateToStr2(dtp_pay_Dt.Date)) + '''  ');
               Sql.Add('    AND PY_CD = ' + '''' + Trim(dblcbx_pycd.KeyValue) + '''  ');
               Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''  ');
               Sql.Add('    AND SUBSTRING(SSN,7,1) = ''2''  ');
               Sql.Add('   GROUP BY  JOBTYPE_CD, END_CLS  ) A  ');
               Sql.Add('   GROUP BY  JOBTYPE_CD, END_CLS    ');
{
               Sql.Add(' SELECT /*직종코드    */ JOBTYPE_CD                        JOBTYPE_CD, ');
               Sql.Add('        /*마감여부    */ END_CLS                           END_CLS,    ');
               Sql.Add('        /*남자 인원수 */ SUM( CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )   MAN, ');
               Sql.Add('        /*여자 인원수 */ SUM( CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 0 ELSE 1 END ) WOMAN, ');
               Sql.Add('        /*인원수      */ COUNT(*)                          ACOUNT ');
               Sql.Add('  FROM GBMOSALT       ');
               Sql.Add('  WHERE PY_DT = ' + '''' + Trim(DateToStr2(dtp_pay_Dt.Date)) + '''  ');
               Sql.Add('    AND PY_CD = ' + '''' + Trim(dblcbx_pycd.KeyValue) + '''  ');
               Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''  ');
               Sql.Add('  GROUP BY JOBTYPE_CD, END_CLS       ');
}
               Memo1.text := Sql.text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

  if CDSet_Result.RecordCount < 1 then
  begin
    ShowMessage('월별급여내역에 해당 자료가 없습니다');
    Exit;
  end;
end;

procedure TGB2100S.bbt_Result_MinusClick(Sender: TObject);
begin
  {급여지급일자에 값이 입력되지 않았으면 작동되지 않도록}
     if Length(ed_Pay_Dt.Text) = 0 then
     begin
          MessageDlg('급여지급일자를 입력하십시요',mtWarning,[mbOK],0 );
          ed_Pay_DtEnter(Sender);
          Exit;
     end;

     {직종판단}
     gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBMOSALT2100_MINUS                          |
//#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
     with CDSet_Minus do
     begin
          Try
               Screen.Cursor :=   crSQLWait;
               Memo1.text := '';
               Sql.Clear;
               Sql.Add('     SELECT  /*직종  */        JOBTYPE_CD,  ');
               Sql.Add('             /*개인번호*/      ID,          ');
               Sql.Add('             /*성명  */        NM,          ');
               Sql.Add('             /*책임회계단위*/  COST_UNT_CD, ');
               Sql.Add('             /*직급  */        POSRK_CD,    ');
               Sql.Add('             /*최신호봉*/      NEW_PYSTEP,  ');
               Sql.Add('             /*급여총액*/      PY_T_SUM,    ');
               Sql.Add('             /*채권가압류*/    CREDIT_FS,   ');
               Sql.Add('             /*공제액계*/      D_MONY_SUM,  ');
               Sql.Add('             /*실수령액*/      NETINCOM     ');
               Sql.Add('       FROM GBMOSALT                        ');
               Sql.Add('      WHERE PY_DT =  ' + '''' + Trim(DateToStr2(dtp_Pay_Dt.Date)) + '''  ');
               Sql.Add('        AND PY_CD = ' + '''' +  Trim(dblcbx_Pycd.KeyValue) + '''  ');
               Sql.Add('        AND HOSPI_CLS = ISNULL(''1'', HOSPI_CLS ) ');
               Sql.Add('        AND JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''    ');
               Sql.Add('        AND NETINCOM < 0                    ');
               memo1.Text := Sql.Text;
               Open;
          Finally
               Screen.Cursor := crArrow;
          end;
     end;

     if CDSet_Minus.RecordCount < 1 then
     begin
          ShowMessage('월별급여내역에 해당 자료가 없습니다');
          Exit;
     end;
end;

procedure TGB2100S.DBSL_ResultSumListChanged(Sender: TObject);
begin
  if CDSet_Result.Active then
   begin
     // 합계건수
{전체} st_Result.Caption := format('%5.0n',[DBSL_Result.SumCollection.items[0].SumValue]);
{남} st_Result_M.Caption := format('%5.0n',[DBSL_Result.SumCollection.items[1].SumValue]);
{남} st_Result_W.Caption := format('%5.0n',[DBSL_Result.SumCollection.items[2].SumValue]);
   end;
end;

procedure TGB2100S.bbt_End_ClsClick(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  ipay_dt, ipay_cd, iid_wk : String;
begin
     {급여지급일자에 값이 입력되지 않았으면 급여가 계산되지 않도록}
     if Length(ed_Pay_Dt.Text) = 0 then
     begin
          MessageDlg('급여지급일자를 입력하십시요',mtWarning,[mbOK],0 );
          ed_Pay_DtEnter(Sender);
          Exit;
     end;

     Try
          ipay_dt      := DateToStr2( dtp_Pay_Dt.Date );
          ipay_cd      := dblcbx_Pycd.KeyValue;
          iid_wk       := s_UserId;   //작업자 개인번호 등록 요!!!!!

          if MessageDlg('급여일자 '+ed_Pay_Dt.Text+' 의 '+#13+
                          '급여마감작업을 실시하시겠습니까?',
                         mtConfirmation, [mbYes, mbNo], 0) = mrNo then
               Exit;

          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
  // call rpc
          rc := gbe_p_2100_proc(oerrmsg  ,     //var oerrmsg: String;
                        ipay_dt  ,
                        ipay_cd  ,
                        iid_wk    ) ;

          // 서버를 점검한다.
          if rc <> 0 then {g_error를 return받는다.}
          begin
               showmessage( '마감작업시 에러발생 전산실로 문의!.');
          end
          else
               ShowMessage( oerrmsg );
  { 작업 후 월별급여인원을 확인하기 위해 }
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
  bbt_ResultClick(Sender);

end;

procedure TGB2100S.bbt_Y_ResultClick(Sender: TObject);
begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                            |
//#|      Description     : 월별급여테이블을 조회한다.- GB2100T에서 필요        |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
     with CDSetY_Result do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT /*급여지급일  */    PY_DT          PY_DT,        ');
               Sql.Add('         /*대분직종    */    JOBTYPE1_CD    JOBTYPE1_CD,  ');
               Sql.Add('         /*마감여부     */   END_CLS        END_CLS,      ');
               Sql.Add('         /*남자 인원수*/     SUM(MAN)       MAN,          ');
               Sql.Add('         /*여자 인원수*/     SUM(WOMAN)     WOMAN,        ');
               Sql.Add('         /*인원수     */     SUM(ACOUNT)    ACOUNT  FROM (  ');
               Sql.Add('  SELECT /*급여지급일  */    PY_DT                                  PY_DT,  ');
               Sql.Add('         /*대분직종    */    JOBTYPE1_CD                      JOBTYPE1_CD,  ');
               Sql.Add('         /*마감여부     */   END_CLS                              END_CLS,  ');
               Sql.Add('         /*남자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END )   MAN,');
               Sql.Add('         /*여자 인원수*/     0 WOMAN,');
               Sql.Add('         /*인원수     */     COUNT(*)                             ACOUNT   ');
               Sql.Add('   FROM GBMOSALT                           ');
               Sql.Add('   WHERE PY_DT LIKE ISNULL(' + '''' + Trim(IntToStr(sped_Year.Value)) + '%'',PY_DT)     ');
               Sql.Add('     AND PY_CD = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''', PY_CD ) ');
               Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''  ');
               Sql.Add('    AND SUBSTRING(SSN,7,1) = ''1''  ');
               Sql.Add('   GROUP BY PY_DT, JOBTYPE1_CD, END_CLS    ');
               Sql.Add('  UNION ALL ');
               Sql.Add('  SELECT /*급여지급일  */    PY_DT                                  PY_DT,  ');
               Sql.Add('         /*대분직종    */    JOBTYPE1_CD                      JOBTYPE1_CD,  ');
               Sql.Add('         /*마감여부     */   END_CLS                              END_CLS,  ');
               Sql.Add('         /*남자 인원수*/     0   MAN,');
               Sql.Add('         /*여자 인원수*/     SUM( CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END ) WOMAN,');
               Sql.Add('         /*인원수     */     COUNT(*)                             ACOUNT   ');
               Sql.Add('   FROM GBMOSALT                           ');
               Sql.Add('   WHERE PY_DT LIKE ISNULL(' + '''' + Trim(IntToStr(sped_Year.Value)) + '%'',PY_DT)     ');
               Sql.Add('     AND PY_CD = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''', PY_CD ) ');
               Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(gJobType) + '''  ');
               Sql.Add('    AND SUBSTRING(SSN,7,1) = ''2''  ');
               Sql.Add('   GROUP BY PY_DT, JOBTYPE1_CD, END_CLS  ) A  ');
               Sql.Add('   GROUP BY PY_DT, JOBTYPE1_CD, END_CLS    ');
               Memo1.Text := Sql.Text;
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

     if CDSetY_Result.RecordCount < 1 then
     begin
          ShowMessage('월별급여내역에 해당 자료가 없습니다');
          Exit;
     end;
end;

procedure TGB2100S.DBSL_Y_ResultSumListChanged(Sender: TObject);
begin
  if CDSetY_Result.Active then
   begin
     // 합계건수
{전체}st_Y_Result.Caption := format('%7.0n',[DBSL_Y_Result.SumCollection.items[0].SumValue]);
{남}st_Y_Result_M.Caption := format('%7.0n',[DBSL_Y_Result.SumCollection.items[1].SumValue]);
{녀}st_Y_Result_W.Caption := format('%7.0n',[DBSL_Y_Result.SumCollection.items[2].SumValue]);
   end;
end;

procedure TGB2100S.bbt_Cancel1Click(Sender: TObject);
begin
  rg_Act_Bonus.ItemIndex := 0; {선택초기화}
end;

procedure TGB2100S.bbt_Cancel2Click(Sender: TObject);
begin
  rg_Kita1.ItemIndex := -1 ; {선택초기화}
end;

procedure TGB2100S.bbt_Cancel3Click(Sender: TObject);
begin
  rg_Kita2.ItemIndex := -1 ; {선택초기화}
end;

procedure TGB2100S.bbt_Cancel4Click(Sender: TObject);
begin
  rg_Acc_Bonus.ItemIndex := -1 ; {선택초기화}
end;

procedure TGB2100S.rg_JobTypeClick(Sender: TObject);
var
   PAY_MM : String;
begin
  if rg_JobType.ItemIndex = 2 then {교수직을 선택하면}
    pn_Professor.BringToFront
  else
    pn_Professor.SendToBack;

  {직종이 변경되면 개인별 급여처리에 등록된 개인들도 지워져야함.}
  CDSet2.Active            := False;
  bbt_Id_Delete.Enabled    := False;
  bbt_Clear.Enabled        := False;

{
일반상여는  3,6,9,10,12
정근수당은  1,7
가계지원비  2,4,5,8,11
}
  if rg_JobType.ItemIndex = 1 then {교수직을 선택하면}
  begin
      PAY_MM := Copy(DateToStr2( dtp_Pay_Dt.Date ),5,2);
      if (( PAY_MM = '03') or ( PAY_MM = '06') or
          ( PAY_MM = '09') or ( PAY_MM = '10') or
          ( PAY_MM = '12')) then
      begin
        rg_Act_Bonus.ItemIndex := 0;
      end
      else
      if (( PAY_MM = '02') or ( PAY_MM = '04') or
          ( PAY_MM = '05') or ( PAY_MM = '08') or
          ( PAY_MM = '11')) then
      begin
              rg_Act_Bonus.ItemIndex := 2;
      end
      else
      if ( ( PAY_MM = '01') or ( PAY_MM = '07')) then
      begin
        rg_Act_Bonus.ItemIndex := 5;
      end;
  end;

{
일반상여는  3,6,9,10,12
특별상여는  7
가계지원비  2,4,5,8,11
}
  if rg_JobType.ItemIndex = 0 then {교수직을 선택하면}
  begin
      PAY_MM := Copy(DateToStr2( dtp_Pay_Dt.Date ),5,2);
      if (( PAY_MM = '03') or ( PAY_MM = '06') or
          ( PAY_MM = '09') or ( PAY_MM = '10') or
          ( PAY_MM = '12')) then
      begin
        rg_Act_Bonus.ItemIndex := 0;
      end
      else
      if (( PAY_MM = '02') or ( PAY_MM = '04') or
          ( PAY_MM = '05') or ( PAY_MM = '08') or
          ( PAY_MM = '11')) then
      begin
              rg_Act_Bonus.ItemIndex := 2;
      end
      else
      if (  ( PAY_MM = '07')) then
      begin
        rg_Act_Bonus.ItemIndex := 1;
      end;
  end;

{
가계지원비  4,5,8,10,11
}
  if rg_JobType.ItemIndex = 2 then {교수직을 선택하면}
  begin
      PAY_MM := Copy(DateToStr2( dtp_Pay_Dt.Date ),5,2);

      if (( PAY_MM = '10') or ( PAY_MM = '04') or
          ( PAY_MM = '05') or ( PAY_MM = '08') or
          ( PAY_MM = '11')) then
      begin
              rg_Act_Bonus.ItemIndex := 2;
      end
      else
        rg_Act_Bonus.ItemIndex := 0;
  end;

end;

procedure TGB2100S.rg_Acc_BonusClick(Sender: TObject);
begin
  s_Bns_Kind := ''; {초기화 시킴}

  if rg_Acc_Bonus.ItemIndex = 0 then
    s_Bns_Kind := '3'  {명절휴가비 (설날)}
  else if rg_Acc_Bonus.ItemIndex = 1 then
    s_Bns_Kind := '4'  {명절휴가비 (추석)}
end;

procedure TGB2100S.ed_Silsu1Exit(Sender: TObject);
begin
  ed_Silsu.Text := InsertComma( ed_Silsu.Text );
end;

procedure TGB2100S.ed_Jojung1Exit(Sender: TObject);
begin
  ed_Jojung.Text := InsertComma( ed_Jojung.Text );
end;

procedure TGB2100S.ed_Jojung1Change(Sender: TObject);
begin
  if ( Length( ed_Silsu.Text ) <= 0 ) or
     ( Length( ed_Jojung.Text ) <= 0 ) then
    Exit;   {실수납액이나 조정금액이 없으면 계산이 안되므로}

  if ( StrToFloat( DeleteComma( ed_Silsu.Text ) ) = 0.0 ) or
     ( StrToFloat( DeleteComma( ed_Jojung.Text ) ) = 0.0 ) then
  begin
    ShowMessage( '0값으로는 계산할 수 없습니다.' );
    Exit;
  end;

  f_Jigub := ( StrToFloat( DeleteComma(ed_Silsu.Text) ) * 100 );
  f_Jigub := ( f_Jigub /
               StrToFloat( DeleteComma( ed_Jojung.Text) ) );

  pn_Jiyul.Caption := Format('%10.5f',[f_Jigub]);
end;

procedure TGB2100S.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TGB2100S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
  if GBDMS.CDSet_Lg_Job.Active = True then GBDMS.CDSet_Lg_Job.Active := False;
  if GBDMS.CDSet_JobNm.Active = True then GBDMS.CDSet_JobNm.Active := False;
end;

procedure TGB2100S.ed_SilsuChange(Sender: TObject);
begin
  if ( Length( ed_Silsu.Text ) <= 0 ) or
     ( Length( ed_Jojung.Text ) <= 0 ) then
    Exit;   {실수납액이나 조정금액이 없으면 계산이 안되므로}

  if ( StrToFloat( DeleteComma( ed_Silsu.Text ) ) = 0.0 ) or
     ( StrToFloat( DeleteComma( ed_Jojung.Text ) ) = 0.0 ) then
  begin
    ShowMessage( '0값으로는 계산할 수 없습니다.' );
    Exit;
  end;

  f_Jigub := ( StrToFloat( DeleteComma(ed_Silsu.Text) ) * 100 );
  f_Jigub := ( f_Jigub /
               StrToFloat( DeleteComma( ed_Jojung.Text) ) );

  pn_Jiyul.Caption := Format('%10.5f',[f_Jigub]);
end;

procedure TGB2100S.ed_JojungChange(Sender: TObject);
begin
  if ( Length( ed_Silsu.Text ) <= 0 ) or
     ( Length( ed_Jojung.Text ) <= 0 ) then
    Exit;   {실수납액이나 조정금액이 없으면 계산이 안되므로}

  if ( StrToFloat( DeleteComma( ed_Silsu.Text ) ) = 0.0 ) or
     ( StrToFloat( DeleteComma( ed_Jojung.Text ) ) = 0.0 ) then
  begin
    ShowMessage( '0값으로는 계산할 수 없습니다.' );
    Exit;
  end;

  f_Jigub := ( StrToFloat( DeleteComma(ed_Silsu.Text) ) * 100 );
  f_Jigub := ( f_Jigub /
               StrToFloat( DeleteComma( ed_Jojung.Text) ) );

  pn_Jiyul.Caption := Format('%10.5f',[f_Jigub]);
end;

procedure TGB2100S.ed_SilsuExit(Sender: TObject);
begin
  ed_Silsu.Text := InsertComma( ed_Silsu.Text );
end;

procedure TGB2100S.ed_JojungExit(Sender: TObject);
begin
  ed_Jojung.Text := InsertComma( ed_Jojung.Text );
  
end;

procedure TGB2100S.Panel1Click(Sender: TObject);
var
   i,j : Integer;
begin
     gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
     with CDSet_Id do
     begin
          Try
               Screen.Cursor := crSqlWait;
               memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT    /*개인번호        */       ID,             ');
               Sql.Add('            /*직종코드        */       JOBTYPE_CD,     ');
               Sql.Add('            /*성명            */       NM,             ');
               Sql.Add('            /*주민등록번호    */       SSN,            ');
               Sql.Add('            /*직종구분        */       JOBTYPE1_CD,    ');
               Sql.Add('            /*직급코드        */       POSRK_CD,       ');
               Sql.Add('            /*최신호봉        */       NEW_PYSTEP,     ');
               Sql.Add('            /*책임회계단위코드*/       COST_UNT_CD,    ');
               Sql.Add('            /*입사일자        */       IN_HOSPI_DT     ');
               Sql.Add('  FROM GBSALBCT                                        ');
               Sql.Add('  WHERE JOBTYPE1_CD =' + '''' + Trim(gJobType) + '''  ');
               Sql.Add('    AND ID LIKE ''D%'' ');
               Sql.Add('    AND ID <> OLD_ID  AND OLD_ID IS NOT NULL ');
               memo1.Text := Sql.Text;
               Open;
          Finally
               Screen.Cursor := crArrow;
          end;
     end;
     if CDSet_Id.RecordCount < 1 then
     begin
          ShowMessage('급여기본정보에 해당 직원이 없거나'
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
                    for i :=0 to CDSet_Id.FieldCount-1 do
                    begin
                         CDSet2.Fields[i].Value := CDSet_Id.Fields[i].Value;
                    end;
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

end;

end.
