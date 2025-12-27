unit GB6201T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ComCtrls, Buttons, ExtCtrls, DBCtrls, Spin, DBCGrids, Db,
  ADODB, Grids, BaseGrid, AdvGrid;

type
  TGB6201S = class(TForm)
    Panel5: TPanel;
    grbx_Basic: TGroupBox;
    Label9: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    dtp_Ret_DT: TDateTimePicker;
    DBText3: TDBText;
    DBText4: TDBText;
    bbt_Query: TBitBtn;
    Label2: TLabel;
    Label38: TLabel;
    dtp_DT: TDateTimePicker;
    ed_ID: TEdit;
    Label81: TLabel;
    Label84: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    dbed_NM: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_Posrk: TDBEdit;
    dbed_Jobtype: TDBEdit;
    dbed_CostUnt: TDBEdit;
    Label5: TLabel;
    dbed_Pystep: TDBEdit;
    Label6: TLabel;
    dbed_ADDR: TDBEdit;
    dbed_Indate: TDBEdit;
    Label7: TLabel;
    Label8: TLabel;
    dbed_Phone: TDBEdit;
    dbed_Ret_Rsn: TDBEdit;
    StatusBar1: TStatusBar;
    DS1: TDataSource;
    DS2: TDataSource;
    Timer1: TTimer;
    pn_Save: TPanel;
    dbed_Mid_Ret: TDBEdit;
    DS_MRET: TDataSource;
    bbt_Close: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    Panel1: TPanel;
    Panel7: TPanel;
    grbx_Take: TGroupBox;
    Label39: TLabel;
    Label40: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    dbed_B3: TDBEdit;
    dbed_B4: TDBEdit;
    dbed_B5: TDBEdit;
    dbed_B6: TDBEdit;
    dbed_B7: TDBEdit;
    dbed_B8: TDBEdit;
    dbed_B1: TDBEdit;
    dbed_B2: TDBEdit;
    grbx_Give: TGroupBox;
    Label42: TLabel;
    Label43: TLabel;
    dbed_A1: TDBEdit;
    dbed_A2: TDBEdit;
    grbx_Gita: TGroupBox;
    Label50: TLabel;
    Label14: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    dbed_PA: TDBEdit;
    chk_HYN: TCheckBox;
    chk_YEAR: TCheckBox;
    dbed_DB: TDBEdit;
    gb_Credit: TGroupBox;
    Label51: TLabel;
    dbed_C1: TDBEdit;
    CDSet2: TADOQuery;
    CDSet_PY: TADOQuery;
    CDSet_PYID: TStringField;
    CDSet_PYPY_YM: TStringField;
    CDSet_PYDUTY_ALW: TFloatField;
    CDSet_PYJOB_ALW: TFloatField;
    CDSet_PYTRT_ALW: TFloatField;
    CDSet_PYPRTRT_ALW: TFloatField;
    CDSet_PYTECH_ALW: TFloatField;
    CDSet_PYSPEC_ALW: TFloatField;
    CDSet_PYFXMN_ALW: TFloatField;
    CDSet_PYLTERM_ALW: TFloatField;
    CDSet_PYLVSPRT_ALW: TFloatField;
    CDSet_PYMEAL_SPRT_M: TFloatField;
    CDSet_PYTRAF_SPRT_M: TFloatField;
    CDSet_PYDNGR_ALW: TFloatField;
    CDSet_PYHOLI_ALW: TFloatField;
    CDSet_PYOT_ALW: TFloatField;
    CDSet_PYNGT_ALW: TFloatField;
    CDSet_PYBNS: TFloatField;
    CDSet_PYPTRAIN_MN: TFloatField;
    CDSet_PYATT_ALW: TFloatField;
    CDSet_PYNOREST_ALW: TFloatField;
    CDSet_PYTVAC_BON: TFloatField;
    CDSet22: TADOQuery;
    CDSet1: TADOQuery;
    CDSet_Y: TADOQuery;
    CDSet_YID: TStringField;
    CDSet_YADJMT_DT: TStringField;
    CDSet_YADDR2: TStringField;
    CDSet_YADDR: TStringField;
    CDSet_YSSN: TStringField;
    CDSet_NP: TADOQuery;
    CDSet_NPID: TStringField;
    CDSet_NPRET_PMONY: TFloatField;
    CDSet_MRET: TADOQuery;
    CDSet_MRETID: TStringField;
    CDSet_MRETMID_RET_DT: TStringField;
    Memo1: TMemo;
    CDSet1ID: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1MID_RET_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1TELEPHONE: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1RET_RSN: TStringField;
    CDSet1T_WK_DAYS: TIntegerField;
    CDSet1RET_ALW: TBCDField;
    CDSet1RET_INCM_D: TBCDField;
    CDSet1RET_INCM_T: TBCDField;
    CDSet1AVR_TAXST: TBCDField;
    CDSet1EXP_WORKAT: TBCDField;
    CDSet1COMPUT_TAX: TBCDField;
    CDSet1TAXD: TBCDField;
    CDSet1GATAX: TBCDField;
    CDSet1RES_TAX: TBCDField;
    CDSet1DB_MON_CNT: TBCDField;
    CDSet1PA_MON_CNT: TIntegerField;
    CDSet1ACCU_MON: TIntegerField;
    CDSet1ACCU_YR: TIntegerField;
    CDSet1RETMN_APP: TBCDField;
    CDSet1YEAR_YN: TStringField;
    CDSet1HRET_YN: TStringField;
    CDSet1HRET_ALW: TBCDField;
    CDSet1RINSU_MONY: TBCDField;
    CDSet1YMVAC: TBCDField;
    CDSet1AVR_SALARY: TBCDField;
    CDSet1RET_MONY: TBCDField;
    CDSet1B_OTH_PY: TBCDField;
    CDSet1HOLI_PY: TBCDField;
    CDSet1OT_PY: TBCDField;
    CDSet1NGT_PY: TBCDField;
    CDSet1NPEN_BON: TBCDField;
    CDSet1NPEN_PA: TBCDField;
    CDSet1MEAL_SPRT_RET: TBCDField;
    CDSet1TRAF_SPRT_RET: TBCDField;
    CDSet1NOREST_RET: TBCDField;
    CDSet1CAREINS_MN: TBCDField;
    CDSet1PY_RET: TBCDField;
    CDSet1TAX_RET: TBCDField;
    CDSet1CREDIT_ATTMONY: TBCDField;
    CDSet1EMP_INS: TBCDField;
    CDSet1NORMAL_SAL: TBCDField;
    CDSet1REAL_RET_MN: TBCDField;
    CDSet1RPT_ACCU_MON: TIntegerField;
    CDSet1RPT_ACCU_YR: TIntegerField;
    CDSet1RPT_MON_MONY: TBCDField;
    CDSet1RPT_MINUS_MONY: TBCDField;
    CDSet1RPT_96_TERM: TIntegerField;
    CDSet1RPT_HRET_RMD_MON: TIntegerField;
    CDSet1RPT_RET_ALW_APP: TIntegerField;
    CDSet1RPT_BORA_RET_MONY: TBCDField;
    CDSet1RPT_BORA_RET_ALW: TBCDField;
    CDSet1RPT_BORA_HRET_ALW: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1SPC_YN: TStringField;
    CDSet1RET_MONY1: TBCDField;
    CDSet1RET_ALW1: TBCDField;
    CDSet1SPC_MONY: TBCDField;
    CDSet1MID_RET_DT2: TStringField;
    CDSet1ACCU_RET_M1_YR: TIntegerField;
    CDSet1ACCU_RET_M1_MON: TBCDField;
    CDSet1ACCU_RET_M2_YR: TBCDField;
    CDSet1ACCU_RET_M2_MON: TBCDField;
    CDSet1ACCU_RET_M3_YR: TBCDField;
    CDSet1ACCU_RET_M3_MON: TBCDField;
    CDSet1RETNOT_ALW: TBCDField;
    CDSet2ID: TStringField;
    CDSet2RET_DT: TStringField;
    CDSet2ADJMT_DT: TStringField;
    CDSet2PY_YM: TStringField;
    CDSet2BASIC_PY: TBCDField;
    CDSet2DUTY_ALW: TBCDField;
    CDSet2JOB_ALW: TBCDField;
    CDSet2TECH_ALW: TBCDField;
    CDSet2LTERM_ALW: TBCDField;
    CDSet2SPEC_ALW: TBCDField;
    CDSet2DNGR_ALW: TBCDField;
    CDSet2TRAF_SPRT_M: TBCDField;
    CDSet2TRT_ALW: TBCDField;
    CDSet2PRTRT_ALW: TBCDField;
    CDSet2MEAL_SPRT_M: TBCDField;
    CDSet2LVSPRT_ALW: TBCDField;
    CDSet2FXMN_ALW: TBCDField;
    CDSet2HOLI_ALW: TBCDField;
    CDSet2OT_ALW: TBCDField;
    CDSet2NGT_ALW: TBCDField;
    CDSet2BNS: TBCDField;
    CDSet2NOREST_ALW: TBCDField;
    CDSet2SPC_BNS: TBCDField;
    CDSet2PTRAIN_MN: TBCDField;
    CDSet2ATT_ALW: TBCDField;
    CDSet2TVAC_BON: TBCDField;
    CDSet2FX_EDU_S: TBCDField;
    CDSet2TEXT_RSRCH: TBCDField;
    CDSet2EDIT_DT: TStringField;
    CDSet2EDIT_ID: TStringField;
    stgd_Data: TAdvStringGrid;
    ADOQuery1: TADOQuery;
    DataSource1: TDataSource;
    CDSet_PYBASIC_PY: TBCDField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_CloseClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_SaveClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure ed_IDChange(Sender: TObject);
    procedure dbed_B8KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure lb_CommonClick(Sender: TObject);
    procedure stgd_DataCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure stgd_DataCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
  private
    { Private declarations }
    rv : LongInt;
    iResult   : String;
    Edit_Value : Boolean;
    procedure prEnabled(bYN:Boolean);
    procedure CDDataSet_CDSet_NP_Open_Procedure(ID : String);
    procedure CDDataSet_CDSet_PY_Open_Procedure(ID,PY_DT : String);
    procedure CDDataSet_CDSet2_Open_Procedure(ID,ADJMT_DT : String);
    procedure CDDataSet_CDSet_MRET_Open_Procedure(ID,ADJMT_DT : String);
    procedure CDDataSet_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
    procedure CDDataSet_CDSet_Y_Open_Procedure(ID,ADJMT_DT : String);
    procedure CDSet_Comm_Open_Procedure(ID : String);
    Procedure DisPlay_GBMOSALT_Data_Procedure(AQuery : TADOQuery);
    Function  Get_Ret_Dt_CheckIng(ID : String) : String;
    Procedure Title_Setting;
    Function  Get_Grid_Check_Count : Integer;
  public
    { Public declarations }
  end;

var
  GB6201S: TGB6201S;

implementation

uses GBDMT, mUtils, comfunc, GASPLHT,  PCLASS1, PCLASS2;

{$R *.DFM}

procedure TGB6201S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
     dtp_Ret_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
     prEnabled(False);
     Title_Setting;
end;


procedure TGB6201S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6201S := nil;
  Action := caFree;
end;

procedure TGB6201S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end
     else if Key = vk_Return Then
     begin
          if Not ((ActiveControl.Name = 'ed_ID') and (ActiveControl.Name = 'DBCtrlGrid1')) Then
               SelectNext(ActiveControl as TWinControl, True, True );
     end
     else if Key = vk_F8 Then
     begin
          {저장}
          if bbt_Save.Enabled = True Then
               bbt_SaveClick(Sender);
     end
     else if Key = vk_F4 Then
     begin
          {화면 Clear}
          prEnabled(False);
          ed_ID.Text := '';
          ed_ID.SetFocus;
     end
     else if Key = vk_F5 Then
     begin
          {ID입력하는 곳으로}
          ed_ID.SelectAll;
          ed_ID.SetFocus;
     end;
end;

procedure TGB6201S.bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGB6201S.bbt_QueryClick(Sender: TObject);
var
  sYM, sDate : String;
  i : Byte;
  arrMoney : Array[1..9] of Double;
  arrAlw   : Array[1..3] of Double;
begin
     if Length(ed_ID.Text) <> 5 then
     begin
          ShowMessage('개인번호를 제대로 입력하여 주십시요!');
          ed_ID.SelectAll;
          ed_ID.SetFocus;
          exit;
     end;


     Try
          Title_Setting;
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          sDate := DateToStr2(dtp_DT.DateTime);

          //#+----------------------------------------------------------------------------+
          // 퇴직자인지를 먼저 체크하는것을 넣은다......
          if Trim(Get_Ret_Dt_CheckIng(ed_Id.Text)) = '' then
          begin
              ShowMessage('현재 재직중인 사람입니다. ');
              Exit;
          end;
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        :
          //#|      Description     : 퇴직내역테이블을 조회한다.
          //#|      Relational Table: GBRETIRT, GBYRADJT
          //#+----------------------------------------------------------------------------+
          CDDataSet_CDSet1_Open_Procedure(ed_Id.Text,sDate);

          // 퇴직내역이 있을시 작업일자 검사
          if CDSet1.RecordCount > 0 Then
          begin
               if sDate <> CDSet1.FieldByName('ADJMT_DT').AsString Then
               begin
                         MessageDlg('작업일자 : ' + InsertBar(CDSet1.FieldByName('ADJMT_DT').AsString) + chr(13) + chr(13)+
                                   '이미 퇴직내역이 입력되어 있습니다!',mtInformation,[mbOK],0);
                         dtp_DT.DateTime := StrToDate2(CDSet1.FieldByName('ADJMT_DT').AsString);
                         sDate := CDSet1.FieldByName('ADJMT_DT').AsString;
               end;
          end
          else
          begin
               CDDataSet_CDSet_MRET_Open_Procedure(ed_Id.Text,sDate);
          end;

          if CDSet1.RecordCount < 1 Then
          begin
               {인사&급여마스터 데이터 확인}
               CDSet_Comm_Open_Procedure(Trim(ed_ID.Text));

               CDDataSet_CDSet_NP_Open_Procedure(ed_Id.Text);

               if GBDMS.CDSet_Comm.RecordCount < 1 then {인사&급여마스터에도 데이터가 없다면}
               begin
                    //Screen.Cursor := crArrow;
                    MessageDlg('개인번호'+ed_Id.Text+'는 인사&급여 기본 정보에도 자료가 없습니다.'
                               + #13 + '확인하십시요!',
                              mtInformation, [mbOK],0);
                    ed_ID.SelectAll;
                    ed_ID.SetFocus;
                    exit;
               end;

               CDSet1.Append;
               CDSet1.FieldByName('ADJMT_DT').AsString     := DateToStr2(dtp_DT.DateTime);      {작업일자}
               CDSet1.FieldByName('ID').AsString           := Trim(ed_ID.Text);                       {개인번호}
               CDSet1.FieldByName('MID_RET_DT').AsString   := DateToStr2(dtp_Ret_DT.DateTime); {중간퇴직일자}
               CDSet1.FieldByName('RET_DT').AsString       := DateToStr2(dtp_Ret_DT.DateTime); {중간퇴직일자}
               CDSet1.FieldByName('NM').AsString           := GBDMS.CDSet_Comm.FieldByName('NM').AsString; {성명}
               CDSet1.FieldByName('SSN').AsString          := GBDMS.CDSet_Comm.FieldByName('SSN').AsString; {연말정산 주민번호}
               CDSet1.FieldByName('JOBTYPE_CD').AsString   := GBDMS.CDSet_Comm.FieldByName('JOBTYPE_CD').AsString; {직종}
               CDSet1.FieldByName('JOBTYPE1_CD').AsString  := GBDMS.CDSet_Comm.FieldByName('JOBTYPE1_CD').AsString; {직종구분}
               CDSet1.FieldByName('POSRK_CD').AsString     := GBDMS.CDSet_Comm.FieldByName('POSRK_CD').AsString; {직급}
               CDSet1.FieldByName('PYSTEP').AsString       := GBDMS.CDSet_Comm.FieldByName('NEW_PYSTEP').AsString; {호봉}
               CDSet1.FieldByName('CU_DUTY_CD').AsString   := GBDMS.CDSet_Comm.FieldByName('CU_DUTY_CD').AsString; {직책}
               CDSet1.FieldByName('COST_UNT_CD').AsString  := GBDMS.CDSet_Comm.FieldByName('COST_UNT_CD').AsString; {책임회계}
               CDSet1.FieldByName('ADDR').AsString         := GBDMS.CDSet_Comm.FieldByName('ADDR2').AsString + ' ' +
                                                              GBDMS.CDSet_Comm.FieldByName('ADDR').AsString; {연말정산 주소}
               CDSet1.FieldByName('IN_HOSPI_DT').AsString  := GBDMS.CDSet_Comm.FieldByName('IN_HOSPI_DT').AsString; {입사일자}
               CDSet1.FieldByName('RINSU_MONY').AsFloat    := CDSet_NP.FieldByName('RET_PMONY').AsFloat; {퇴직연금가입금}
               CDSet1.Post;
               
               {명예퇴직여부}
               chk_HYN.Checked := False;
               chk_HYN.State   := cbUnchecked;

               {1년계산여부}
               chk_YEAR.Checked := False;
               chk_YEAR.State   := cbUnchecked;

               CDDataSet_CDSet_PY_Open_Procedure(ed_Id.Text,sDate);         //급여내역 테이블 조회

               CDDataSet_CDSet2_Open_Procedure(ed_Id.Text,sDate);     // 퇴직 사아세내역 조회
               if CDSet_PY.RecordCount <= 0 then exit;
               DisPlay_GBMOSALT_Data_Procedure(CDSet_PY);
          end
          else
          begin
               {퇴직일}
               dtp_RET_DT.DateTime := StrToDate2(CDSet1.FieldByName('RET_DT').AsString);

               {명예퇴직여부}
               if CDSet1.FieldByName('HRET_YN').AsString = 'Y' Then
               begin
                    chk_HYN.Checked := True;
                    chk_HYN.State   := cbChecked;
               end
               else
               begin
                    chk_HYN.Checked := False;
                    chk_HYN.State   := cbUnchecked;
               end;

               {1년계산여부}
               if CDSet1.FieldByName('YEAR_YN').AsString = 'Y' Then
               begin
                    chk_YEAR.Checked := True;
                    chk_YEAR.State   := cbChecked;
               end
               else
               begin
                    chk_YEAR.Checked := False;
                    chk_YEAR.State   := cbUnchecked;
               end;

               {퇴직세부내역(금액) 가져오기}
               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        :
               //#|      Description     : 퇴직금세부내역테이블을 조회한다.
               //#|      Relational Table: GBRETDTT                                            
               //#+----------------------------------------------------------------------------+
               CDDataSet_CDSet2_Open_Procedure(ed_Id.Text,sDate);
               DisPlay_GBMOSALT_Data_Procedure(CDSet2);
               //CDSetData_CDSetPY_Open_Procedure(Trim(ed_ID.Text),IntToStr(StrToInt(Copy(sDate,1,4)) - 1) + '1231');
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     prEnabled(True);
     SelectNext(grbx_Basic as TWinControl, True, True);
end;

procedure TGB6201S.bbt_SaveClick(Sender: TObject);
var
  i : Byte;
  nResult,nRow : Integer;
begin
  if (Length(Trim(dbed_MID_RET.Text)) = 8) and (dbed_MID_RET.Text >= DateToStr2(dtp_DT.DateTime)) Then
  begin
    ShowMessage('중간정산일자 보다 큰 일자를 입력하여 주십시요!');
    exit;
  end;

  if MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,[mbYes,mbNo],0) = mrYes Then
  begin
    //Screen.Cursor := crSQLWait;

    {퇴직내역}
    CDSet1.Edit;
    CDSet1ADJMT_DT.Value   := DateToStr2(dtp_DT.DateTime);     {작업일자}
    CDSet1ID.Value         := ed_ID.Text;                      {개인번호}
    CDSet1RET_DT.Value     := DateToStr2(dtp_RET_DT.DateTime); {퇴직일자}
    CDSet1MID_RET_DT.Value := CDSet_MRETMID_RET_DT.Value;      {중간퇴직일자}

    {명예퇴직여부}
    if chk_HYN.Checked = True Then
      CDSet1HRET_YN.Value := 'Y'
    else
      CDSet1HRET_YN.Value := 'N';

    {1년계산여부}
    if chk_YEAR.Checked = True Then
      CDSet1YEAR_YN.Value := 'Y'
    else
      CDSet1YEAR_YN.Value := 'N';


    CDSet1.Post;

    {퇴직내역 삭제}
    nResult := FGBRETIRT_D1(ed_ID.Text,DateToStr2(dtp_DT.DateTime));
    {퇴직금세부내역 자료 삭제}
    nResult := FGBRETDTT_D1(ed_ID.Text,DateToStr2(dtp_DT.DateTime));

    nResult    := FGBRETIRT_INSERT1(    CDSet1.FieldByName('ID').AsString     ,
                                        DateToStr2(dtp_Ret_DT.Date)         ,
                                        DateToStr2(dtp_DT.Date)       ,
                                        CDSet1.FieldByName('MID_RET_DT').AsString     ,
                                        CDSet1.FieldByName('JOBTYPE_CD').AsString     ,
                                        CDSet1.FieldByName('NM').AsString             ,
                                        CDSet1.FieldByName('SSN').AsString            ,
                                        CDSet1.FieldByName('JOBTYPE1_CD').AsString    ,
                                        CDSet1.FieldByName('POSRK_CD').AsString       ,
                                        CDSet1.FieldByName('COST_UNT_CD').AsString    ,
                                        CDSet1.FieldByName('CU_DUTY_CD').AsString     ,
                                        CDSet1.FieldByName('PYSTEP').AsString         ,
                                        CDSet1.FieldByName('IN_HOSPI_DT').AsString    ,
                                        CDSet1.FieldByName('TELEPHONE').AsString      ,
                                        CDSet1.FieldByName('ADDR').AsString           ,
                                        CDSet1.FieldByName('RET_RSN').AsString        ,
                                        CDSet1.FieldByName('RET_ALW').AsInteger        ,
                                        CDSet1.FieldByName('RET_INCM_D').AsInteger     ,
                                        CDSet1.FieldByName('RET_INCM_T').AsInteger     ,
                                        CDSet1.FieldByName('AVR_TAXST').AsInteger      ,
                                        CDSet1.FieldByName('EXP_WORKAT').AsInteger     ,
                                        CDSet1.FieldByName('COMPUT_TAX').AsInteger     ,
                                        CDSet1.FieldByName('TAXD').AsInteger           ,
                                        CDSet1.FieldByName('GATAX').AsInteger          ,
                                        CDSet1.FieldByName('RES_TAX').AsInteger        ,
                                        CDSet1.FieldByName('DB_MON_CNT').AsInteger     ,
                                        CDSet1.FieldByName('PA_MON_CNT').AsInteger     ,
                                        CDSet1.FieldByName('ACCU_MON').AsInteger       ,
                                        CDSet1.FieldByName('ACCU_YR').AsInteger        ,
                                        CDSet1.FieldByName('RETMN_APP').AsInteger      ,
                                        CDSet1.FieldByName('YEAR_YN').AsString        ,
                                        CDSet1.FieldByName('HRET_YN').AsString        ,
                                        CDSet1.FieldByName('HRET_ALW').AsInteger       ,
                                        CDSet1.FieldByName('RINSU_MONY').AsInteger     ,
                                        CDSet1.FieldByName('YMVAC').AsInteger          ,
                                        CDSet1.FieldByName('AVR_SALARY').AsInteger     ,
                                        CDSet1.FieldByName('RET_MONY').AsInteger       ,
                                        CDSet1.FieldByName('B_OTH_PY').AsInteger       ,
                                        CDSet1.FieldByName('HOLI_PY').AsInteger        ,
                                        CDSet1.FieldByName('OT_PY').AsInteger          ,
                                        CDSet1.FieldByName('NGT_PY').AsInteger         ,
                                        CDSet1.FieldByName('NPEN_BON').AsInteger       ,
                                        CDSet1.FieldByName('NPEN_PA').AsInteger        ,
                                        CDSet1.FieldByName('MEAL_SPRT_RET').AsInteger  ,
                                        CDSet1.FieldByName('TRAF_SPRT_RET').AsInteger  ,
                                        CDSet1.FieldByName('NOREST_RET').AsInteger     ,
                                        CDSet1.FieldByName('CAREINS_MN').AsInteger     ,
                                        CDSet1.FieldByName('PY_RET').AsInteger         ,
                                        CDSet1.FieldByName('TAX_RET').AsInteger) ;

    //개인별 퇴직 상세 데이타 저장...
    if Get_Grid_Check_Count <= 0 then
    begin
      ShowMessage('퇴직정산에 필요한 급여내역이 선택되지 않았습니다. 선택하시기 바랍니다.');
      Exit;
    end;
    for nRow := 1 to  stgd_Data.RowCount - 1 do
    begin
        if stgd_Data.Cells[34,nRow] = 'Y' then
        begin
              nResult := FGBRETDTT_INSERT1( CDSet1.FieldByName('ID').AsString   ,
                                            DateToStr2(dtp_Ret_DT.Date)         ,
                                            DateToStr2(dtp_DT.Date)             ,
                                            Trim(Copy(stgd_Data.Cells[2,nRow],1,6)),
                                            StrtoIntDef(Trim(stgd_Data.Cells[3,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[4,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[5,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[6,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[7,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[8,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[9,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[10,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[11,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[12,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[13,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[14,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[15,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[16,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[17,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[18,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[19,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[20,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[21,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[22,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[23,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[24,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[25,nRow]),0) ,
                                            StrtoIntDef(Trim(stgd_Data.Cells[26,nRow]),0) );
        end;
    end;

  end;
end;


Function TGB6201S.Get_Grid_Check_Count : Integer;
var
  nRow,iResult : Integer;
begin
  iResult := 0;
  for nRow := 1 to  stgd_Data.RowCount - 1 do
  begin
      if stgd_Data.Cells[34,nRow] = 'Y' then
        INC(iResult);
  end;
  Result := iResult;
end;


procedure TGB6201S.bbt_DeleteClick(Sender: TObject);
var nResult : integer;
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    {퇴직내역 자료 삭제}
    nResult := FGBRETIRT_D1(ed_ID.Text,DateToStr2(dtp_DT.DateTime));
    {퇴직금세부내역 자료 삭제}
    nResult := FGBRETDTT_D1(ed_ID.Text,DateToStr2(dtp_DT.DateTime));

    CDSet2.Active := False;
    //DBCtrlGrid1.RowCount := 3;
    ed_ID.Text := '';
    ed_ID.SelectAll;
    ed_ID.SetFocus;
  end;
end;

procedure TGB6201S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_QueryClick(Sender);
end;

procedure TGB6201S.ed_IDChange(Sender: TObject);
begin
  prEnabled(False);
end;

procedure TGB6201S.dbed_B8KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_SaveClick(Sender);
end;

procedure TGB6201S.Timer1Timer(Sender: TObject);
begin
  pn_Save.Visible := True;

  if Timer1.Interval = 1000 Then
  begin
    pn_Save.Visible := False;
    Timer1.Enabled := False;
    Timer1.Interval := 1;
  end
  else
    Timer1.Interval := 1000;
end;

procedure TGB6201S.prEnabled(bYN:Boolean);
begin
  if bYN = True Then
  begin
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;
  end
  else
  begin
    CDSet1.Active := False;
    CDSet2.Active := False;
    CDSet_Y.Active := False;
    CDSet_PY.Active := False;
    CDSet_MRET.Active := False;
    bbt_Delete.Enabled := False;
    bbt_Save.Enabled := False;
    dtp_Ret_DT.DateTime := dtp_DT.DateTime;
    chk_HYN.Checked := False;
    chk_HYN.State   := cbUnchecked;
    chk_YEAR.Checked := False;
    chk_YEAR.State   := cbUnchecked;
  end;
end;

procedure TGB6201S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;



procedure TGB6201S.CDDataSet_CDSet_NP_Open_Procedure(ID : String);
begin
{퇴직연금 Table에서 퇴직연금가입금 가져오기}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBRETNPT1500                                |
//#|      Description     : 퇴직연금테이블을 급여기본정보테이블과               |
//#|                        JOIN하여  조회한다.    (GB1500T에서 필요함)         |
//#|      Relational Table: GBRETNPT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
     with CDSet_NP do
     begin
          Sql.Clear;
          Sql.Add('   SELECT      /* 개인번호       */   A.ID              ID         ,  ');
          Sql.Add('               /* 성명           */   B.NM              NM         ,  ');
          Sql.Add('               /* 주민번호       */   B.SSN             SSN        ,  ');
          Sql.Add('               /* 소속           */   B.COST_UNT_CD     COST_UNT_CD,  ');
          Sql.Add('               /* 직종구분       */   B.JOBTYPE_CD      JOBTYPE_CD ,  ');
          Sql.Add('               /* 퇴직연금번호   */   A.RET_PNO         RET_PNO    ,  ');
          Sql.Add('               /* 평균임금       */   A.AVG_PAY         AVG_PAY    ,  ');
          Sql.Add('               /* 추계액         */   A.C_MONY          C_MONY     ,  ');
          Sql.Add('               /* 퇴직연금가입금 */   A.RET_PMONY       RET_PMONY  ,  ');
          Sql.Add('               /* 수정일         */   A.EDIT_DT         EDIT_DT    ,  ');
          Sql.Add('               /* 수정자         */   A.EDIT_ID         EDIT_ID    ,  ');
          Sql.Add('               /* 정산여부       */   A.SKIP_CLS        SKIP_CLS   ,  ');
          Sql.Add('               /* 정산 처리일자  */   A.PROC_DT         PROC_DT    ,  ');
          Sql.Add('               /* 퇴직연금가입회사*/  A.RET_CP          RET_CP        ');
          Sql.Add('     FROM  GBRETNPT A, GBSALBCT B                                     ');
          Sql.Add('    WHERE  B.ID  =     ISNULL(' + '''' + Trim(ID) + ''', B.ID) ');
          Sql.Add('      AND  A.ID = B.ID                                                ');
          Open;
     end;
end;

procedure TGB6201S.CDDataSet_CDSet_PY_Open_Procedure(ID,PY_DT : String);
begin
     {월별급여에서 최신 12(13)개월치 자료를 가져와서 금액 구하기}
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                                 |
     //#|      Description     : 월별급여테이블을 조회한다.6200T에서 필요            |
     //#|                        개인별 퇴직자 입력에서 사용                         |
     //#|      Relational Table: GBMOSALT                                            |
     //#+----------------------------------------------------------------------------+
     with CDSet_PY do
     begin

          Sql.Clear;
          Sql.Add( '  SELECT PY_YM,                             ');
          Sql.Add( '  SUM(ISNULL(BASIC_PY     ,0)  BASIC_PY,    ');
          Sql.Add( '  SUM(ISNULL(DUTY_ALW     ,0)  DUTY_ALW,    ');
          Sql.Add( '  SUM(ISNULL(JOB_ALW      ,0)  JOB_ALW,     ');
          Sql.Add( '  SUM(ISNULL(TRT_ALW      ,0)  TRT_ALW,     ');
          Sql.Add( '  SUM(ISNULL(PRTRT_ALW    ,0)  PRTRT_ALW,   ');
          Sql.Add( '  SUM(ISNULL(TECH_ALW     ,0)  TECH_ALW,    ');
          Sql.Add( '  SUM(ISNULL(SPEC_ALW     ,0)  SPEC_ALW,    ');
          Sql.Add( '  SUM(ISNULL(FXMN_ALW     ,0)  FXMN_ALW,    ');
          Sql.Add( '  SUM(ISNULL(LTERM_ALW    ,0)  LTERM_ALW,   ');
          Sql.Add( '  SUM(ISNULL(LVSPRT_ALW   ,0)  LVSPRT_ALW,  ');
          Sql.Add( '  SUM(ISNULL(MEAL_SPRT_M  ,0)  MEAL_SPRT_M, ');
          Sql.Add( '  SUM(ISNULL(TRAF_SPRT_M  ,0)  TRAF_SPRT_M, ');
          Sql.Add( '  SUM(ISNULL(DNGR_ALW     ,0)  DNGR_ALW,    ');
          //Sql.Add( '  SUM(ISNULL(DWOO_ALW     ,0)  DWOO_ALW,    ');
          Sql.Add( '  SUM(ISNULL(HOLI_ALW     ,0)  HOLI_ALW,    ');
          Sql.Add( '  SUM(ISNULL(OT_ALW       ,0)  OT_ALW,      ');
          Sql.Add( '  SUM(ISNULL(NGT_ALW      ,0)  NGT_ALW,     ');
          //Sql.Add( '  SUM(ISNULL(PTM_OTPY     ,0)  PTM_OTPY,    ');
          Sql.Add( '  SUM(ISNULL(BNS          ,0)  BNS,         ');
          //Sql.Add( '  SUM(ISNULL(SPC_BNS      ,0)  SPC_BNS,     ');
          Sql.Add( '  SUM(ISNULL(PTRAIN_MN    ,0)  PTRAIN_MN,   ');
          Sql.Add( '  SUM(ISNULL(ATT_ALW      ,0)  ATT_ALW,     ');
          //Sql.Add( '  SUM(ISNULL(INCNTIV      ,0)  INCNTIV,     ');
          Sql.Add( '  SUM(ISNULL(NOREST_ALW   ,0)  NOREST_ALW,  ');
          Sql.Add( '  SUM(ISNULL(TVAC_BON     ,0)  TVAC_BON    ');
          //Sql.Add( '  SUM(ISNULL(RSRCH_ALW    ,0)  RSRCH_ALW,   ');
          //Sql.Add( '  SUM(ISNULL(NT_TEACH_S   ,0)  NT_TEACH_S,  ');
          //Sql.Add( '  SUM(ISNULL(FX_EDU_S     ,0)  FX_EDU_S,    ');
          //Sql.Add( '  SUM(ISNULL(TEXT_RSRCH   ,0)  TEXT_RSRCH   ');
          Sql.Add( '  FROM (                                       ');
          Sql.Add('  SELECT     /*개인번호*/						                        ID,               ');                            //'BASIC_PY'
          Sql.Add('  		        /*지급년월*/		    SUBSTRING(PY_DT,1,6)        PY_YM,            ');                            //'DUTY_ALW'
          //Sql.Add('  		        /*지급년월*/		    PY_DT               	      PY_YM,            ');                            //'DUTY_ALW'
          Sql.Add('  		        /*본봉*/		        SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN PTM_PTMPY ');                           //'JOB_ALW'
          Sql.Add('  					                          ELSE   PYMT_BON END )	  BASIC_PY,         ');                           // 'TECH_ALW'
          Sql.Add('  		        /*직책수당*/		    SUM(DUTY_ALW)			          DUTY_ALW,         ');                           // 'LTERM_ALW'
          Sql.Add('  		        /*직무수당*/		    SUM(JOB_ALW)			          JOB_ALW,          ');                            //'SPEC_ALW'
          Sql.Add('  		        /*진료수당*/		    SUM(TRT_ALW)			          TRT_ALW,          ');                            //'DNGR_ALW'
          Sql.Add('  		        /*지정진료수당*/	  SUM(PRTRT_ALW)			        PRTRT_ALW,        ');                            //'TRAF_SPRT_M'
          Sql.Add('  		        /*기술수당*/		    SUM(TECH_ALW + PROF_RSRCH)	TECH_ALW,         ');                            //'TRT_ALW'
          Sql.Add('  		        /*별정수당=별정+출납+감사+비서+반장+별정직책+별정업무보조+별정전문직*/        ');                //'PRTRT_ALW'
          Sql.Add('  		        			              SUM(SPEC_ALW + MNTR_ALW + AUDT_ALW + SEC_ALW + LDR_ALW ');                   //'MEAL_SPRT_M'
          Sql.Add('                                     + SP_C_ALW + SP_P_ALW + SP_E_ALW )	SPEC_ALW, ');                        //'LVSPRT_ALW'
          Sql.Add('  		        /*정액수당*/		    SUM(FXMN_ALW + PROF_DENBN)	FXMN_ALW,      ');                               //'FXMN_ALW'
          Sql.Add('  		        /*장기근속수당*/	  SUM(LTERM_ALW)			        LTERM_ALW,     ');                               //'HOLI_ALW'
          Sql.Add('  		        /*가계보조수당*/	  SUM(LVSPRT_ALW)		          LVSPRT_ALW,    ');                               //'OT_ALW'
          Sql.Add('  		        /*급식보조비*/		  SUM(MEAL_SPRT_M)		        MEAL_SPRT_M,   ');                               //'NGT_ALW'
          Sql.Add('  		        /*교통보조비*/		  SUM(TRAF_SPRT_M)		        TRAF_SPRT_M,   ');                               //'BNS'
          Sql.Add('  		        /*위험수당*/		    SUM(DNGR_ALW)			          DNGR_ALW,      ');                              // 'NOREST_ALW'
          //Sql.Add('  		        /*대우수당*/		    SUM(DWOO_ALW)			          DWOO_ALW,      ');                               'SPC_BNS'
          Sql.Add('  		        /*휴일근무수당*/	  SUM(HOLI_ALW)			          HOLI_ALW,      ');                               //'PTRAIN_MN'
          Sql.Add('  		        /*시간외수당*/		  SUM(OT_ALW)			            OT_ALW,        ');                              // 'ATT_ALW'
          Sql.Add('  		        /*야근+통야*/		    SUM(NGT_ALW + NNGT_ALW)	    NGT_ALW,       ');
          Sql.Add('  		        /*상여금*/		      0			              BNS,           ');                              // 'TVAC_BON'
          Sql.Add('  		        /*체력단련비*/		  0			              PTRAIN_MN,     ');
          Sql.Add('  		        /*정근수당*/		    0			              ATT_ALW,       ');
          Sql.Add('  		        /*연월차수당*/		  0		                NOREST_ALW,    ');
          Sql.Add('  		        /*명절휴가비*/		  0			              TVAC_BON       ');
          //Sql.Add('  		        /*시간제OT수당*/	  SUM(PTM_OTPY)			          PTM_OTPY,      ');
(*
          Sql.Add('  		        /*상여금*/		      SUM(BNS)			              BNS,           ');
          //Sql.Add('  		        /*특별상여금*/		  SUM(SPC_BNS)			          SPC_BNS,       ');
          Sql.Add('  		        /*체력단련비*/		  SUM(PTRAIN_MN)			        PTRAIN_MN,     ');
          Sql.Add('  		        /*정근수당*/		    SUM(ATT_ALW)			          ATT_ALW,       ');
          //Sql.Add('  		        /*성과급*/		      SUM(INCNTIV)			          INCNTIV,       ');
          Sql.Add('  		        /*연월차수당*/		  SUM(NOREST_ALW)		          NOREST_ALW,    ');
          Sql.Add('  		        /*명절휴가비*/		  SUM(TVAC_BON)			          TVAC_BON       ');
          //Sql.Add('  		        /*연구보조비*/		  SUM(RSRCH_ALW)			        RSRCH_ALW,     ');
          //Sql.Add('  		        /*국고교원보조*/	  SUM(NT_TEACH_S)		          NT_TEACH_S,    ');
          //Sql.Add('  		        /*정액교육지원비*/	SUM(FX_EDU_S)			          FX_EDU_S,      ');
          //Sql.Add('  		        /*교재연구비*/		  SUM(TEXT_RSRCH)		          TEXT_RSRCH    ');
*)
          Sql.Add('    FROM GBMOSALT                                                      ');
          Sql.Add('   WHERE PY_DT <= ISNULL(' + '''' + Trim(PY_DT) + ''',PY_DT) ');
          Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''    ');
          Sql.Add('   GROUP BY ID, SUBSTRING(PY_DT,1,6)                   ');
          Sql.Add('   UNION ALL ');
          Sql.Add('  SELECT     /*개인번호*/						                        ID,               ');                            //'BASIC_PY'
          Sql.Add('  		        /*지급년월*/		     '+ '''' + Trim(Copy(PY_DT,1,6)) + ''' PY_YM,            ');                            //'DUTY_ALW'
          Sql.Add('  		        /*본봉*/		        0	  BASIC_PY,         ');                           // 'TECH_ALW'
          Sql.Add('  		        /*직책수당*/		    0		DUTY_ALW,         ');                           // 'LTERM_ALW'
          Sql.Add('  		        /*직무수당*/		    0		JOB_ALW,          ');                            //'SPEC_ALW'
          Sql.Add('  		        /*진료수당*/		    0		TRT_ALW,          ');                            //'DNGR_ALW'
          Sql.Add('  		        /*지정진료수당*/	  0		PRTRT_ALW,        ');                            //'TRAF_SPRT_M'
          Sql.Add('  		        /*기술수당*/		    0	  TECH_ALW,         ');                            //'TRT_ALW'
          Sql.Add('  		        /*별정수당=별정+출납+감사+비서+반장+별정직책+별정업무보조+별정전문직*/        ');                //'PRTRT_ALW'
          Sql.Add('  		        			              0	  SPEC_ALW, ');                        //'LVSPRT_ALW'
          Sql.Add('  		        /*정액수당*/		    0	  FXMN_ALW,      ');                               //'FXMN_ALW'
          Sql.Add('  		        /*장기근속수당*/	  0		LTERM_ALW,     ');                               //'HOLI_ALW'
          Sql.Add('  		        /*가계보조수당*/	  0		LVSPRT_ALW,    ');                               //'OT_ALW'
          Sql.Add('  		        /*급식보조비*/		  0		MEAL_SPRT_M,   ');                               //'NGT_ALW'
          Sql.Add('  		        /*교통보조비*/		  0		TRAF_SPRT_M,   ');                               //'BNS'
          Sql.Add('  		        /*위험수당*/		    0		DNGR_ALW,      ');                              // 'NOREST_ALW'
          //Sql.Add('  		        /*대우수당*/		  0		DWOO_ALW,      ');                               'SPC_BNS'
          Sql.Add('  		        /*휴일근무수당*/	  0		HOLI_ALW,      ');                               //'PTRAIN_MN'
          Sql.Add('  		        /*시간외수당*/		  0		OT_ALW,        ');                              // 'ATT_ALW'
          Sql.Add('  		        /*야근+통야*/		    0	  NGT_ALW,       ');                              // 'TVAC_BON'
          //Sql.Add('  		        /*시간제OT수당*/	0		PTM_OTPY,      ');
          Sql.Add('  		        /*상여금*/		      SUM(BNS)			              BNS,           ');
          //Sql.Add('  		        /*특별상여금*/		SUM(SPC_BNS)			          SPC_BNS,       ');
          Sql.Add('  		        /*체력단련비*/		  SUM(PTRAIN_MN)			        PTRAIN_MN,     ');
          Sql.Add('  		        /*정근수당*/		    SUM(ATT_ALW)			          ATT_ALW,       ');
          //Sql.Add('  		        /*성과급*/		    SUM(INCNTIV)			          INCNTIV,       ');
          Sql.Add('  		        /*연월차수당*/		  SUM(NOREST_ALW)		          NOREST_ALW,    ');
          Sql.Add('  		        /*명절휴가비*/		  SUM(TVAC_BON)			          TVAC_BON       ');
          //Sql.Add('  		        /*연구보조비*/		SUM(RSRCH_ALW)			        RSRCH_ALW,     ');
          //Sql.Add('  		        /*국고교원보조*/	SUM(NT_TEACH_S)		          NT_TEACH_S,    ');
          //Sql.Add('  		        /*정액교육지원비*/SUM(FX_EDU_S)			          FX_EDU_S,      ');
          //Sql.Add('  		        /*교재연구비*/		SUM(TEXT_RSRCH)		          TEXT_RSRCH    ');
          Sql.Add('    FROM GBMOSALT                                                      ');
          Sql.Add('   WHERE PY_DT <= ISNULL(' + '''' + Trim(PY_DT) + ''',PY_DT) ');
          Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''    ');
          Sql.Add('   GROUP BY ID    ) A               ');
          Sql.Add('   GROUP BY ID , PY_YM             ');

          Sql.Add('   ORDER BY PY_YM DESC                  ');
          //Sql.Add('   GROUP BY ID, PY_DT                                   ');
          //Sql.Add('   ORDER BY PY_DT DESC                                  ');
          //memo1.Text := '';
          memo1.Text := Sql.Text;
          Open;
     end;
end;




procedure TGB6201S.CDDataSet_CDSet_MRET_Open_Procedure(ID,ADJMT_DT : String);
begin
     {중간퇴직여부}
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                                     |
     //#|      Description     : 중간정산내역테이블을 조회한다.                      |
     //#|      Relational Table: GBRETMIT, GBYRADJT                                  |
     //#+----------------------------------------------------------------------------+
     with CDSet_MRET do
     begin
          Sql.Clear;
          Sql.Add('  SELECT   /*개인번호*/		  A.ID	ID,   ');
          Sql.Add('  		/*중간퇴직일자*/	  MID_RET_DT,   ');
          Sql.Add('  		/*작업일자*/		  ADJMT_DT,     ');
          Sql.Add('  		/*직종코드*/		  JOBTYPE_CD,   ');
          Sql.Add('  		/*성명*/			  NM,           ');
          Sql.Add('  		/*주민등록번호*/	  SSN,          ');
          Sql.Add('  		/*직종구분*/		  JOBTYPE1_CD,  ');
          Sql.Add('  		/*직급코드*/		  POSRK_CD,     ');
          Sql.Add('  		/*책임회계단위코드*/  COST_UNT_CD,  ');
          Sql.Add('  		/*현재직책코드*/	  CU_DUTY_CD,   ');
          Sql.Add('  		/*호봉*/			  PYSTEP,       ');
          Sql.Add('  		/*입사일자*/		  IN_HOSPI_DT,  ');
          Sql.Add('  		/*연락처전화번호*/	  TELEPHONE,    ');
          Sql.Add('  		/*주소*/		B.ADDR ADDR,         ');
          Sql.Add('  		/*퇴직사유*/		  RET_RSN,      ');
          Sql.Add('  		/*총근무일수*/		  T_WK_DAYS,    ');
          Sql.Add('  		/*퇴직수당*/		  RET_ALW,      ');
          Sql.Add('  		/*퇴직소득공제*/	  RET_INCM_D,   ');
          Sql.Add('  		/*퇴직소득과세표준*/  RET_INCM_T,   ');
          Sql.Add('  		/*평균과세표준*/	  AVR_TAXST,    ');
          Sql.Add('  		/*연평균산출세액*/	  EXP_WORKAT,   ');
          Sql.Add('  		/*산출세액*/		  COMPUT_TAX,   ');
          Sql.Add('  		/*세액공제*/		  TAXD,         ');
          Sql.Add('  		/*갑근세*/		  GATAX,        ');
          Sql.Add('  		/*주민세*/		  RES_TAX,      ');
          Sql.Add('  		/*질병/휴직월수*/	  DB_MON_CNT,   ');
          Sql.Add('  		/*파견월수*/		  PA_MON_CNT,   ');
          Sql.Add('  		/*누적월수*/		  ACCU_MON,     ');
          Sql.Add('  		/*누적년수*/		  ACCU_YR,      ');
          Sql.Add('  		/*퇴직금적용율*/	  RETMN_APP,    ');
          Sql.Add('  		/*단체퇴직보험금*/	  RINSU_MONY,   ');
          Sql.Add('  		/*년월차*/		  YMVAC,        ');
          Sql.Add('  		/*평균임금*/		  AVR_SALARY,   ');
          Sql.Add('  		/*퇴직금*/		  RET_MONY,     ');
          Sql.Add('  		/*상여금별도지급*/	  B_OTH_PY,     ');
          Sql.Add('  		/*휴일별도지급*/	  HOLI_PY,      ');
          Sql.Add('  		/*시간외별도지급*/	  OT_PY,        ');
          Sql.Add('  		/*야간별도지급*/	  NGT_PY,       ');
          Sql.Add('  		/*국민연금퇴직전환금본원부담*/	NPEN_BON, ');
          Sql.Add('  		/*국민연금퇴직전환금파견부담*/	NPEN_PA,  ');
          Sql.Add('  		/*급식비 환입*/	  MEAL_SPRT_RET,  ');
          Sql.Add('  		/*교통비 환입*/	  TRAF_SPRT_RET,  ');
          Sql.Add('  		/*월차수당 환입*/	  NOREST_RET,     ');
          Sql.Add('  		/*의료보험료*/		  CAREINS_MN,     ');
          Sql.Add('  		/*급여 환입*/		  PY_RET,         ');
          Sql.Add('  		/*세액공제(환입)*/	  TAX_RET,        ');
          Sql.Add('  		/*채권압류금*/		  CREDIT_ATTMONY, ');
          Sql.Add('  		/*통상임금*/		  NORMAL_SAL,     ');
          Sql.Add('  		/*퇴직금실입금액*/                    ');
          Sql.Add('  		REAL_RET_MN - CREDIT_ATTMONY	REAL_RET_MN, ');
          Sql.Add('  		/*수정일*/		  EDIT_DT,        ');
          Sql.Add('  						  EDIT_ID         ');
          Sql.Add('   FROM                                          ');
          Sql.Add('  	( /*중간정산내역*/                         ');
          Sql.Add('  	   SELECT * FROM  GBRETMIT                 ');
          Sql.Add('  	     WHERE  ID  = ISNULL(' + '''' + Trim(ID) + ''', ID)       ');
          Sql.Add('  	       AND  ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + '%'',ADJMT_DT) ) A,  ');
          Sql.Add('  	( /*연말정산 주소*/                                                  ');
          Sql.Add('  	   SELECT  ID, RTRIM(ADDR2)||'' ''||RTRIM(ADDR)	ADDR          ');
          Sql.Add('  	    FROM GBYRADJT                                                    ');
          Sql.Add('  	    WHERE ID    = ISNULL(' + '''' + Trim(ID) + ''', ID)  ');
          Sql.Add('  	      AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + '%'',ADJMT_DT) ) B     ');
          Sql.Add('       WHERE A.ID = B.ID      ');
          //memo1.Text := '';
          //memo1.Text := Sql.Text;
          Open;
     end;
end;


procedure TGB6201S.CDDataSet_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 퇴직내역테이블을 조회한다.
//#|      Relational Table: GBRETIRT, GBYRADJT
//#+----------------------------------------------------------------------------+
     with CDSet1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  A.*    ');
          //Sql.Add('  SELECT  A.*,B.*   ');
          Sql.Add('   FROM                                                ');      ///GBRETIRT
          Sql.Add('  	(/*퇴직내역*/                                    ');
          Sql.Add('  	   SELECT * FROM  GBRETIRT                       ');
          if Trim(ADJMT_DT) <> '' then
          begin
          Sql.Add('  	   WHERE ID    = ISNULL(' + '''' + Trim(ID) + ''', ID)        ');
          Sql.Add('  	    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + '%'',ADJMT_DT)) A ')
          end
          else
          begin
          Sql.Add('  	   WHERE ID    = ISNULL(' + '''' + Trim(ID) + ''', ID) ) A        ');
          end;
(*
          Sql.Add('  	(/*연말정산 주소*/                                 ');
          Sql.Add('  	  SELECT 	ID, RTRIM(ADDR2) || '' '' || RTRIM(ADDR) ADDR  ');
          Sql.Add('  	  FROM GBYRADJT                                    ');
          if Trim(ADJMT_DT) <> '' then
          begin
              Sql.Add('  	 WHERE ID     = ISNULL(' + '''' + Trim(ID) + ''', ID)            ');
              Sql.Add('  	   AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + '%'',ADJMT_DT) ) B  ');
          end
          else
          begin
              Sql.Add('  	 WHERE ID     = ISNULL(' + '''' + Trim(ID) + ''', ID) ) B        ');
          end;
          Sql.Add('   WHERE A.ID = B.ID                                     ');
*)
          //memo1.Text := '';
          //memo1.Text := Sql.Text;
          Open;
     end;
end;


procedure TGB6201S.CDDataSet_CDSet_Y_Open_Procedure(ID,ADJMT_DT : String);
begin
     {연말정산 내역이 등록되어 있는지 확인}
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :
     //#|      Description     : 년말정산테이블을 조회한다.
     //#|      AUTHOR          :
     //#|      Relational Table: GBYRADJT
     //#+----------------------------------------------------------------------------+
     with CDSet_Y do
     begin
          Sql.Clear;
          Sql.Add('  SELECT         /*개인번호*/                    A.ID            ID,           ');
          Sql.Add('                 /*정산일자*/                    A.ADJMT_DT      ADJMT_DT,     ');
          Sql.Add('                 /*직종코드*/                    A.JOBTYPE_CD    JOBTYPE_CD,   ');
          Sql.Add('                 /*성명*/                        A.NM            NM,           ');
          Sql.Add('                 /*주민등록번호*/                A.SSN           SSN,          ');
          Sql.Add('                 /*직종구분*/                    A.JOBTYPE1_CD   JOBTYPE1_CD,  ');
          Sql.Add('                 /*직급코드*/                    A.POSRK_CD      POSRK_CD,     ');
          Sql.Add('                 /*최신호봉*/                    A.NEW_PYSTEP    NEW_PYSTEP,   ');
          Sql.Add('                 /*구호봉*/                      A.OLD_PYSTEP    OLD_PYSTEP,   ');
          Sql.Add('                 /*현재직책코드*/                A.CU_DUTY_CD    CU_DUTY_CD,   ');
          Sql.Add('                 /*책임회계단위코드*/            A.COST_UNT_CD   COST_UNT_CD,  ');
          Sql.Add('                 /*주소우편번호*/                A.ADDR_ZIP      ADDR_ZIP,     ');
          Sql.Add('                 /*주소시구동*/                  A.ADDR2         ADDR2,        ');
          Sql.Add('                 /*주소번지*/                    A.ADDR          ADDR,         ');
          Sql.Add('                 /*입사일자*/                    A.IN_HOSPI_DT   IN_HOSPI_DT,  ');
          Sql.Add('                 /*배우자*/                      A.SPSE          SPSE,         ');
          Sql.Add('                 /*세공제부양가족*/              A.DTAX_SPRT     DTAX_SPRT,    ');
          Sql.Add('                 /*부양가족*/                    A.SPRT          SPRT,         ');
          Sql.Add('                 /*경로부양*/                    A.ROLD_SPRT     ROLD_SPRT,    ');
          Sql.Add('                 /*장애자*/                      A.CRIPPLE       CRIPPLE,      ');
          Sql.Add('                 /*여자세대주*/                  A.F_HUSEH       F_HUSEH,      ');
          Sql.Add('                 /*자녀양육*/                    A.BRNGUP        BRNGUP,       ');
          Sql.Add('                 /*부녀자공제*/                  A.WOMAN_D_CLS   WOMAN_D_CLS,  ');
          Sql.Add('                 /*예비1*/                       A.SPARE_1       SPARE_1,      ');
          Sql.Add('                 /*예비2*/                       A.SPARE_2       SPARE_2,      ');
          Sql.Add('                 /*현근무지급여총액*/            A.NOW_PY_SUM    NOW_PY_SUM,   ');
          Sql.Add('                 /*현근무지상여총액*/            A.NOW_B_SUM     NOW_B_SUM,    ');
          Sql.Add('                 /*전근무지급여총액*/            A.PRE_PY_SUM    PRE_PY_SUM,   ');
          Sql.Add('                 /*전근무지상여총액*/            A.PRE_B_SUM     PRE_B_SUM,    ');
          Sql.Add('                 /*전근무지급여총액*/            A.PRE_PY_SUM1   PRE_PY_SUM1,  ');
          Sql.Add('                 /*전근무지상여총액*/            A.PRE_B_SUM2    PRE_B_SUM2,   ');
          Sql.Add('                 /*년월차및휴일수당*/            A.YMVAC_ALW     YMVAC_ALW,    ');
          Sql.Add('                 /*정근수당*/                    A.ATT_ALW       ATT_ALW,      ');
          Sql.Add('                 /*기타비과세*/                  A.OTH_NTAX      OTH_NTAX,     ');
          Sql.Add('                 /*근로소득*/                    A.WKINCM        WKINCM,       ');
          Sql.Add('                 /*보험료공제액*/                A.INSMONY_D     INSMONY_D,    ');
          Sql.Add('                 /*의료비공제액*/                A.MEDMONY_D     MEDMONY_D,    ');
          Sql.Add('                 /*교육비공제액*/                A.EDUMONY_D     EDUMONY_D,    ');
          Sql.Add('                 /*주택자금*/                    A.HOUSE_FUND    HOUSE_FUND,   ');
          Sql.Add('                 /*근로소득공제*/                A.WKINCM_D      WKINCM_D,     ');
          Sql.Add('                 /*기부금*/                      A.OUTGO_D       OUTGO_D,      ');
          Sql.Add('                 /*경비예비2*/                   A.SPARE2_D      SPARE2_D,     ');
          Sql.Add('                 /*근로소득금액*/                A.WKINCM_MN     WKINCM_MN,    ');
          Sql.Add('                 /*계표준공제*/                  A.SUM_ST_D      SUM_ST_D,     ');
          Sql.Add('                 /*공란*/                        A.SPACE         SPACE,        ');
          Sql.Add('                 /*기초공제*/                    A.BASE_D        BASE_D,       ');
          Sql.Add('                 /*배우자공제*/                  A.SPSE_D        SPSE_D,       ');
          Sql.Add('                 /*부양가족공제*/                A.FAMILY_D      FAMILY_D,     ');
          Sql.Add('                 /*장애자공제*/                  A.HDC_D         HDC_D,        ');
          Sql.Add('                 /*공란2*/                       A.SPACE2        SPACE2,       ');
          Sql.Add('                 /*공란3*/                       A.SPACE3        SPACE3,       ');
          Sql.Add('                 /*경로우대공제*/                A.ROLD_D        ROLD_D,       ');
          Sql.Add('                 /*부녀자공제*/                  A.WOMAN_D       WOMAN_D,      ');
          Sql.Add('                 /*자녀양육공제*/                A.BRNGUP_D      BRNGUP_D,     ');
          Sql.Add('                 /*소수공제*/                    A.RARE_D        RARE_D,       ');
          Sql.Add('                 /*연금저축소득공제*/            A.PEN_SVG_D     PEN_SVG_D,    ');
          Sql.Add('                 /*차감소득금액*/                A.GAP_IC_MN     GAP_IC_MN,    ');
          Sql.Add('                 /*과세표준금액*/                A.TAXST_MN      TAXST_MN,     ');
          Sql.Add('                 /*산출세액*/                    A.COMPUT_TAX    COMPUT_TAX,   ');
          Sql.Add('                 /*외국납부세액*/                A.FR_PY_TAX     FR_PY_TAX,    ');
          Sql.Add('                 /*근로소득세액공제*/            A.WK_TAX_D      WK_TAX_D,     ');
          Sql.Add('                 /*저축세액공제기금*/            A.SVG_TAX_DM    SVG_TAX_DM,   ');
          Sql.Add('                 /*주택차입금미분양*/            A.HOUSE_LOAN    HOUSE_LOAN,   ');
          Sql.Add('                 /*국외근로소득공제*/            A.FR_WK_D       FR_WK_D,      ');
          Sql.Add('                 /*주식저축공제*/                A.STOSVG_D      STOSVG_D,     ');
          Sql.Add('                 /*세액감면*/                    A.TAX_DCNT      TAX_DCNT,     ');
          Sql.Add('                 /*세액공제예비１*/              A.TAX_S1        TAX_S1,       ');
          Sql.Add('                 /*세액공제예비２*/              A.TAX_S2        TAX_S2,       ');
          Sql.Add('                 /*기타세액공제*/                A.OTH_TAX_D     OTH_TAX_D,    ');
          Sql.Add('                 /*세액공제및감면계*/            A.TAX_D_SUM     TAX_D_SUM,    ');
          Sql.Add('                 /*소득결정세액*/                A.INCM_DCSN     INCM_DCSN,    ');
          Sql.Add('                 /*결정농어촌특별세*/            A.DC_SPC_TAX    DC_SPC_TAX,   ');
          Sql.Add('                 /*결정주민세*/                  A.DC_R_TAX      DC_R_TAX,     ');
          Sql.Add('                 /*현근무지징수소득세*/          A.NOW_JITAX     NOW_JITAX,    ');
          Sql.Add('                 /*현근무지징수농어촌특별세*/    A.NOW_JSTAX     NOW_JSTAX,    ');
          Sql.Add('                 /*현근무지징수주민세*/          A.NOW_JRTAX     NOW_JRTAX,    ');
          Sql.Add('                 /*전근무지징수소득세*/          A.PRE_JITAX     PRE_JITAX,    ');
          Sql.Add('                 /*전근무지징수농어촌특별세*/    A.PRE_JSTAX     PRE_JSTAX,    ');
          Sql.Add('                 /*전근무지징수주민세*/          A.PRE_JRTAX     PRE_JRTAX,    ');
          Sql.Add('                 /*차감징수소득세*/              A.GAP_JITAX     GAP_JITAX,    ');
          Sql.Add('                 /*차감징수농어촌특별세*/        A.GAP_JSTAX     GAP_JSTAX,    ');
          Sql.Add('                 /*차감징수주민세*/              A.GAP_JRTAX     GAP_JRTAX,    ');
          Sql.Add('                 /*최종월정급여*/                A.LST_SAL       LST_SAL,      ');
          Sql.Add('                 /*예비1*/                       A.SPARE1        SPARE1,       ');
          Sql.Add('                 /*예비2*/                       A.SPARE2        SPARE2,       ');
          Sql.Add('                 /*수정일*/                      A.EDIT_DT       EDIT_DT,      ');
          Sql.Add('                                                 A.EDIT_ID       EDIT_ID       ');
          Sql.Add('   FROM GBYRADJT A,                                                            ');
          Sql.Add('            (/*조회일자 이전에서 가장 최신의 정산일자 가져오기*/               ');
          Sql.Add('               SELECT  ID, MAX(ADJMT_DT)   ADJMT_DT  FROM GBYRADJT             ');
          Sql.Add('               WHERE ID = ISNULL(' + '''' + Trim(ID) + ''',ID)         ');
          Sql.Add('               AND ADJMT_DT >= CASE ' + '''' + Trim(ADJMT_DT) + ''' WHEN NULL THEN ADJMT_DT       ');
          Sql.Add('                               ELSE SUBSTRING(CONVERT(VARCHAR(8), DATEADD(MM, -1, CONVERT(DATETIME,' + '''' + Trim(ADJMT_DT) + ''' )), 112),1,4) || ''0101'' END ');
          Sql.Add('               AND ADJMT_DT <= ISNULL(' + '''' + Trim(ADJMT_DT) + ''',ADJMT_DT)         ');
          Sql.Add('               GROUP BY ID ) B                                                 ');
          Sql.Add('  WHERE A.ID = B.ID                                                            ');
          Sql.Add('    AND A.ADJMT_DT = B.ADJMT_DT                                                ');
          Sql.Add('  ORDER BY A.ADJMT_DT, A.ID                                                    ');
          //memo1.Text := '';
          //memo1.Text := Sql.Text;
          Open;
     end;
end;


procedure TGB6201S.CDDataSet_CDSet2_Open_Procedure(ID,ADJMT_DT : String);
begin
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :
     //#|      Description     : 퇴직금세부내역테이블을 조회한다.
     //#|      Relational Table: GBRETDTT
     //#+----------------------------------------------------------------------------+
     with CDSet2 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT *  FROM GBRETDTT                               ');
          Sql.Add('  WHERE ID          = ISNULL(' + '''' + Trim(ID) + ''', ID)      ');
          if Trim(ADJMT_DT) <> '' then
          Sql.Add('    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + '%'',ADJMT_DT) ');
          Sql.Add('  ORDER BY PY_YM DESC                         ');
          //memo1.Text := '';
          //memo1.Text := Sql.Text;
          Open;
     end;
end;


procedure TGB6201S.CDSet1BeforePost(DataSet: TDataSet);
begin
     CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     GBDMS.CDSet_Sysdate.Active := False;
(*
     if CDSet1.State in [DsInsert] then
     begin
        iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBRETIRT');
     end
     else if CDSet1.State in [DsEdit] then
     begin
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GBRETIRT');
     end;
     if iResult <> 'OK' then CDSet1.Cancel;
*)     
end;

procedure TGB6201S.CDSet2BeforePost(DataSet: TDataSet);
begin
     CDSet2.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet2.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     GBDMS.CDSet_Sysdate.Active := False;
(*
     if CDSet2.State in [DsInsert] then
     begin
        iResult := FAllTableFieldInsertQuery_I(CDSet2,'GBRETDTT');
     end
     else if CDSet2.State in [DsEdit] then
     begin
          iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GBRETDTT');
     end;
     if iResult <> 'OK' then CDSet2.Cancel;
*)     
end;

procedure TGB6201S.CDSet_Comm_Open_Procedure(ID : String);
begin
  with GBDMS.CDSet_Comm do
  begin
    Close;
    Sql.Clear;
    Sql.Add(' SELECT                                               ');
    Sql.Add(' 		/*개인번호        */	A.ID		ID,                ');
    Sql.Add(' 		/*직종코드        */	A.JOBTYPE_CD	JOBTYPE_CD,  ');
    Sql.Add(' 		/*성명            */	B.NM		NM,                ');
    Sql.Add(' 		/*성명(영문)      */	B.ENG_NM	ENG_NM,          ');
    Sql.Add(' 		/*주민등록번호    */	B.SSN		SSN,               ');
    Sql.Add(' 		/*직종구분        */	A.JOBTYPE1_CD	JOBTYPE1_CD, ');
    Sql.Add(' 		/*직급코드        */	A.POSRK_CD	POSRK_CD,      ');
    Sql.Add(' 		/*최신호봉        */	A.NEW_PYSTEP	NEW_PYSTEP,  ');
    Sql.Add(' 		/*구호봉          */	A.OLD_PYSTEP	OLD_PYSTEP,  ');
    Sql.Add(' 		/*현재직책코드    */	A.CU_DUTY_CD	CU_DUTY_CD,  ');
    Sql.Add(' 		/*책임회계단위코드*/	A.COST_UNT_CD	COST_UNT_CD, ');
    Sql.Add(' 		/*입사일자        */	A.IN_HOSPI_DT	IN_HOSPI_DT, ');
    Sql.Add(' 		/*퇴직일자        */	A.RET_DT	RET_DT,          ');
    Sql.Add(' 		/*배우자          */	A.SPSE		SPSE,            ');
    Sql.Add(' 	  /*세공제부양가족  */	A.DTAX_SPRT	DTAX_SPRT,     ');
    Sql.Add(' 	  /*부양가족        */	A.SPRT		SPRT,            ');
    Sql.Add(' 	  /*경로부양        */	A.ROLD_SPRT	ROLD_SPRT,     ');
    Sql.Add(' 	  /*장애자          */	A.CRIPPLE	CRIPPLE,         ');
    Sql.Add(' 		/*여자세대주      */	A.F_HUSEH	F_HUSEH,         ');
    Sql.Add(' 		/*무주택          */	A.NO_HOUSE	NO_HOUSE,      ');
    Sql.Add(' 		/*맞벌이          */	A.DINCME_D	DINCME_D,      ');
    Sql.Add(' 		/*은행코드1       */	A.PY_BNK_CD1	PY_BNK_CD1,  ');
    Sql.Add(' 		/*통장번호1       */	A.PY_BOOK_1	PY_BOOK_1,     ');
    Sql.Add(' 		/*우편번호        */	B.ADDR_ZIP	ADDR_ZIP,      ');
    Sql.Add(' 		/*주소(시구동)    */	C.ZIPNM		ADDR2,           ');
    Sql.Add(' 		/*주소(번지)      */	B.ADDR		ADDR             ');
    Sql.Add('  FROM GBSALBCT A, GAINSAMT B, GAZIPNOT C             ');
    Sql.Add(' WHERE A.ID       = ' + '''' + Trim(ID) + '''     ');
    Sql.Add('   AND A.ID       *= B.ID      ');
    Sql.Add('   AND B.ADDR_ZIP *= C.ZIPCODE ');
    Open;
  end;
end;

procedure TGB6201S.lb_CommonClick(Sender: TObject);
var
  s_MonyNm, s_sbt_Nm : String;
  i : Integer;
begin
  {급여금액항목 label click시마다 해당항목의 바탕색과
     font색깔이 반전되도록 함}
  s_MonyNm := (Sender as TControl).Hint;
  s_MonyNm := s_MonyNm ;
  s_sbt_Nm := (Sender as TControl).Name;

  //DBCtrlGrid1.SetFocus;

  for i := 0 to (ComponentCount - 1) do
  begin
    //if Components[i].GetParentComponent.Name = Panel1.Name then
    //begin
       {SPEEDBUTTON의 FontStyle을 바꿔주는 루틴}
       if (Components[i] is TLabel) then
       begin
          if (Components[i].Name = s_sbt_Nm) then
             TLabel(Components[i]).Font.Style := [fsItalic]
          else
             TLabel(Components[i]).Font.Style := [];
       end
       {DBTEXT의 바탕색과 글자색을 바꿔주는 루틴}
       else if (Components[i] is TDBEdit)  then
       begin
          if (Components[i].Name = s_MonyNm)  and ((Components[i].Tag = 100))then
          begin
             TDBEdit(Components[i]).Color := clYellow;
             TDBEdit(Components[i]).Font.Size := 11;
             TDBEdit(Components[i]).Font.Style := [fsBold,fsUnderline];
          end
          else if (Components[i].Tag = 100) then
          begin
             TDBEdit(Components[i]).Color := clWindow;
             TDBEdit(Components[i]).Font.Size := 10;
             TDBEdit(Components[i]).Font.Style := [];
          end;
       end;
    //end;
  end;
  //DBCtrlGrid1.Refresh;
end;

Procedure TGB6201S.Title_Setting;
begin
    //stgd_Data.Clear;
    with stgd_Data do
    begin
            stgd_Data.Cells[ 2 ,0] :=   '지급년월';
            stgd_Data.Cells[ 3 ,0] :=   '본봉';
            stgd_Data.Cells[ 4 ,0] :=   '직책수당';
            stgd_Data.Cells[ 5 ,0] :=   '직무수당';
            stgd_Data.Cells[ 6 ,0] :=   '진료수당';
            stgd_Data.Cells[ 7 ,0] :=   '지정진료수당';
            stgd_Data.Cells[ 8 ,0] :=   '기술수당';
            stgd_Data.Cells[ 9 ,0] :=   '별정수당';
            stgd_Data.Cells[10 ,0] :=   '정액수당';
            stgd_Data.Cells[11 ,0] :=   '장기근속수당';
            stgd_Data.Cells[12 ,0] :=   '가계보조수당';
            stgd_Data.Cells[13 ,0] :=   '급식보조비';;
            stgd_Data.Cells[14 ,0] :=   '교통보조비';
            stgd_Data.Cells[15 ,0] :=   '위험수당';;
            stgd_Data.Cells[16 ,0] :=   '휴일근무수당';
            stgd_Data.Cells[17 ,0] :=   '시간외수당';
            stgd_Data.Cells[18 ,0] :=   '야근+통야';
            stgd_Data.Cells[19 ,0] :=   '상여금';
            stgd_Data.Cells[20 ,0] :=   '체력단련비';
            stgd_Data.Cells[21 ,0] :=   '정근수당';
            stgd_Data.Cells[22 ,0] :=   '연월차수당';
            stgd_Data.Cells[23 ,0] :=   '명절휴가비';
    end;

end;


Procedure TGB6201S.DisPlay_GBMOSALT_Data_Procedure(AQuery : TADOQuery);
var
  nCol,nRow,i : Integer;
begin
     nRow := 1;
     with AQuery do
     begin
        //stgd_Data.ColCount := AQuery.FieldCount + 2;
        First;
        While Not Eof do
        begin
            with stgd_Data do
            begin
                 stgd_Data.AddCheckBox(1,nRow,True,True);
                 stgd_Data.Cells[32,nRow] := 'N';
                 stgd_Data.Cells[ 2 ,nRow] := FieldByName('PY_YM').AsString;
                 stgd_Data.Cells[ 3 ,nRow] := FieldByName('BASIC_PY').AsString;
                 stgd_Data.Cells[ 4 ,nRow] := FieldByName('DUTY_ALW').AsString;
                 stgd_Data.Cells[ 5 ,nRow] := FieldByName('JOB_ALW').AsString;
                 stgd_Data.Cells[ 6 ,nRow] := FieldByName('TECH_ALW').AsString;
                 stgd_Data.Cells[ 7 ,nRow] := FieldByName('LTERM_ALW').AsString;
                 stgd_Data.Cells[ 8 ,nRow] := FieldByName('SPEC_ALW').AsString;
                 stgd_Data.Cells[ 9 ,nRow] := FieldByName('DNGR_ALW').AsString;
                 stgd_Data.Cells[10 ,nRow] := FieldByName('TRAF_SPRT_M').AsString;
                 stgd_Data.Cells[11 ,nRow] := FieldByName('TRT_ALW').AsString;
                 stgd_Data.Cells[12 ,nRow] := FieldByName('PRTRT_ALW').AsString;
                 stgd_Data.Cells[13 ,nRow] := FieldByName('MEAL_SPRT_M').AsString;
                 stgd_Data.Cells[14 ,nRow] := FieldByName('LVSPRT_ALW').AsString;
                 stgd_Data.Cells[15 ,nRow] := FieldByName('FXMN_ALW').AsString;
                 stgd_Data.Cells[16 ,nRow] := FieldByName('HOLI_ALW').AsString;
                 stgd_Data.Cells[17 ,nRow] := FieldByName('OT_ALW').AsString;
                 stgd_Data.Cells[18 ,nRow] := FieldByName('NGT_ALW').AsString;
                 stgd_Data.Cells[19 ,nRow] := FieldByName('BNS').AsString;
                 stgd_Data.Cells[20 ,nRow] := FieldByName('NOREST_ALW').AsString;
                 stgd_Data.Cells[21 ,nRow] := FieldByName('PTRAIN_MN').AsString;
                 stgd_Data.Cells[22 ,nRow] := FieldByName('ATT_ALW').AsString;
                 stgd_Data.Cells[23 ,nRow] := FieldByName('TVAC_BON').AsString;
            end;
            INC(nRow);
            stgd_Data.RowCount := nRow;
            Next;
        end;
     end;
  For i := 1 to stgd_Data.ColCount - 1 do
  begin
        AutoSizeGridColumnSync(stgd_Data,i);
  end;
  stgd_Data.ColWidths[32] := 0;

end;



procedure TGB6201S.stgd_DataCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and ((ACol = 1)) Then
        CanEdit := True;
end;

procedure TGB6201S.stgd_DataCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then begin
        if State = True Then
           stgd_Data.Cells[34,ARow] := 'Y'
        else
           stgd_Data.Cells[34,ARow] := 'N';
     end;
end;

Function TGB6201S.Get_Ret_Dt_CheckIng(ID : String) : String;
var
  iResult : String;
begin
      iResult := '';
      with ADOQuery1 do
      begin
        Sql.Clear;
        Sql.Add('    SELECT A.*,B.* FROM GBSALBCT A ,GBRETMIT B  ');
        Sql.Add('    WHERE A.ID = ' + '''' + Trim(ID) + '''   ');
        Sql.Add('      AND A.ID *= B.ID  ');
        Open;
        iResult := FieldByName('RET_DT').AsString;
      end;
      Result := iResult;
end;

end.
