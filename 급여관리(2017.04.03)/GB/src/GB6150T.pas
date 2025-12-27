unit GB6150T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ComCtrls, Buttons, ExtCtrls, DBCtrls, Spin, DBCGrids, Db,
  ADODB;

type
  TGB6150S = class(TForm)
    Panel5: TPanel;
    grbx_Basic: TGroupBox;
    Label9: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    dtp_MRet_DT: TDateTimePicker;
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
    dbed_Phone: TDBEdit;
    dbed_Ret_Rsn: TDBEdit;
    StatusBar1: TStatusBar;
    DS1: TDataSource;
    Timer1: TTimer;
    pn_Save: TPanel;
    DS2: TDataSource;
    bbt_Close: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    Panel7: TPanel;
    grbx_Gita: TGroupBox;
    Label50: TLabel;
    Label14: TLabel;
    Bevel2: TBevel;
    dbed_PA: TDBEdit;
    dbed_DB: TDBEdit;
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
    gb_Credit: TGroupBox;
    Label51: TLabel;
    dbed_1: TDBEdit;
    CDSet2: TADOQuery;
    CDSet_PY: TADOQuery;
    CDSet_PYID: TStringField;
    CDSet_PYPY_YM: TStringField;
    CDSet_PYPYMT_BON: TFloatField;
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
    CDSet_PYDWOO_ALW: TFloatField;
    CDSet_PYHOLI_ALW: TFloatField;
    CDSet_PYOT_ALW: TFloatField;
    CDSet_PYNGT_ALW: TFloatField;
    CDSet_PYPTM_OTPY: TFloatField;
    CDSet_PYBNS: TFloatField;
    CDSet_PYSPC_BNS: TFloatField;
    CDSet_PYPTRAIN_MN: TFloatField;
    CDSet_PYATT_ALW: TFloatField;
    CDSet_PYINCNTIV: TFloatField;
    CDSet_PYNOREST_ALW: TFloatField;
    CDSet_PYTVAC_BON: TFloatField;
    CDSet_PYRSRCH_ALW: TFloatField;
    CDSet_PYNT_TEACH_S: TFloatField;
    CDSet_PYFX_EDU_S: TFloatField;
    CDSet_PYTEXT_RSRCH: TFloatField;
    CDSet_PYTVAC_WKALW: TFloatField;
    CDSet22: TADOQuery;
    CDSet_NP: TADOQuery;
    CDSet1: TADOQuery;
    CDSet_Y: TADOQuery;
    CDSet_NPID: TStringField;
    CDSet_NPRET_PMONY: TFloatField;
    CDSet_YID: TStringField;
    CDSet_YADJMT_DT: TStringField;
    CDSet_YJOBTYPE_CD: TStringField;
    CDSet_YNM: TStringField;
    CDSet_YSSN: TStringField;
    CDSet_YJOBTYPE1_CD: TStringField;
    CDSet_YPOSRK_CD: TStringField;
    CDSet_YNEW_PYSTEP: TStringField;
    CDSet_YOLD_PYSTEP: TStringField;
    CDSet_YCU_DUTY_CD: TStringField;
    CDSet_YCOST_UNT_CD: TStringField;
    CDSet_YADDR_ZIP: TStringField;
    CDSet_YADDR2: TStringField;
    CDSet_YADDR: TStringField;
    CDSet_YIN_HOSPI_DT: TStringField;
    CDSet_YSPSE: TStringField;
    CDSet_YDTAX_SPRT: TIntegerField;
    CDSet_YSPRT: TIntegerField;
    CDSet_YROLD_SPRT: TIntegerField;
    CDSet_YCRIPPLE: TIntegerField;
    CDSet_YF_HUSEH: TStringField;
    CDSet_YBRNGUP: TStringField;
    CDSet_YWOMAN_D_CLS: TStringField;
    CDSet_YSPARE_1: TBCDField;
    CDSet_YSPARE_2: TBCDField;
    CDSet_YNOW_PY_SUM: TBCDField;
    CDSet_YNOW_B_SUM: TBCDField;
    CDSet_YPRE_PY_SUM: TBCDField;
    CDSet_YPRE_B_SUM: TBCDField;
    CDSet_YPRE_PY_SUM1: TBCDField;
    CDSet_YPRE_B_SUM2: TBCDField;
    CDSet_YYMVAC_ALW: TBCDField;
    CDSet_YATT_ALW: TBCDField;
    CDSet_YOTH_NTAX: TBCDField;
    CDSet_YWKINCM: TBCDField;
    CDSet_YINSMONY_D: TBCDField;
    CDSet_YMEDMONY_D: TBCDField;
    CDSet_YEDUMONY_D: TBCDField;
    CDSet_YHOUSE_FUND: TBCDField;
    CDSet_YWKINCM_D: TBCDField;
    CDSet_YOUTGO_D: TBCDField;
    CDSet_YSPARE2_D: TBCDField;
    CDSet_YWKINCM_MN: TBCDField;
    CDSet_YSUM_ST_D: TBCDField;
    CDSet_YSPACE: TBCDField;
    CDSet_YBASE_D: TBCDField;
    CDSet_YSPSE_D: TBCDField;
    CDSet_YFAMILY_D: TBCDField;
    CDSet_YHDC_D: TBCDField;
    CDSet_YSPACE2: TBCDField;
    CDSet_YSPACE3: TBCDField;
    CDSet_YROLD_D: TBCDField;
    CDSet_YWOMAN_D: TBCDField;
    CDSet_YBRNGUP_D: TBCDField;
    CDSet_YRARE_D: TBCDField;
    CDSet_YPEN_SVG_D: TBCDField;
    CDSet_YGAP_IC_MN: TBCDField;
    CDSet_YTAXST_MN: TBCDField;
    CDSet_YCOMPUT_TAX: TBCDField;
    CDSet_YFR_PY_TAX: TBCDField;
    CDSet_YWK_TAX_D: TBCDField;
    CDSet_YSVG_TAX_DM: TBCDField;
    CDSet_YHOUSE_LOAN: TBCDField;
    CDSet_YFR_WK_D: TBCDField;
    CDSet_YSTOSVG_D: TBCDField;
    CDSet_YTAX_DCNT: TBCDField;
    CDSet_YTAX_S1: TBCDField;
    CDSet_YTAX_S2: TBCDField;
    CDSet_YOTH_TAX_D: TBCDField;
    CDSet_YTAX_D_SUM: TBCDField;
    CDSet_YINCM_DCSN: TBCDField;
    CDSet_YDC_SPC_TAX: TBCDField;
    CDSet_YDC_R_TAX: TBCDField;
    CDSet_YNOW_JITAX: TBCDField;
    CDSet_YNOW_JSTAX: TBCDField;
    CDSet_YNOW_JRTAX: TBCDField;
    CDSet_YPRE_JITAX: TBCDField;
    CDSet_YPRE_JSTAX: TBCDField;
    CDSet_YPRE_JRTAX: TBCDField;
    CDSet_YGAP_JITAX: TBCDField;
    CDSet_YGAP_JSTAX: TBCDField;
    CDSet_YGAP_JRTAX: TBCDField;
    CDSet_YLST_SAL: TBCDField;
    CDSet_YSPARE1: TBCDField;
    CDSet_YSPARE2: TBCDField;
    CDSet_YEDIT_DT: TStringField;
    CDSet_YEDIT_ID: TStringField;
    CDSet1ID: TStringField;
    CDSet1MID_RET_DT: TStringField;
    CDSet1ADJMT_DT: TStringField;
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
    CDSet1RPT_RET_ALW_APP: TIntegerField;
    CDSet1RPT_BORA_RET_MONY: TBCDField;
    CDSet1RPT_BORA_RET_ALW: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1ID_1: TStringField;
    CDSet1ADDR_1: TStringField;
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
    CDSet1JOBNAME: TStringField;
    CDSet1POSRKNAME: TStringField;
    CDSet1COSTNAME: TStringField;
    Panel1: TPanel;
    DBCtrlGrid1: TDBCtrlGrid;
    dbtx_Py_Dt: TDBText;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    DBEdit20: TDBEdit;
    DBEdit21: TDBEdit;
    DBEdit22: TDBEdit;
    DBEdit23: TDBEdit;
    DBEdit24: TDBEdit;
    GroupBox2: TGroupBox;
    sbt_Py_Dt: TSpeedButton;
    lb_Pymt_Hund: TLabel;
    lb_Sec_Alw: TLabel;
    lb_Oth1_Alw: TLabel;
    lb_Ngt_Alw: TLabel;
    lb_Pymt_Bon: TLabel;
    lb_Ldr_Alw: TLabel;
    lb_Oth2_Alw: TLabel;
    lb_Nngt_Alw: TLabel;
    lb_Duty_Alw: TLabel;
    lb_Fxmn_Alw: TLabel;
    lb_Oth3_Alw: TLabel;
    lb_Ptm_Ptmpy: TLabel;
    lb_Job_Alw: TLabel;
    lb_Lterm_Alw: TLabel;
    lb_Other_Py1: TLabel;
    lb_Ptm_Otpy: TLabel;
    lb_Trt_Alw: TLabel;
    lb_Lvsprt_Alw: TLabel;
    lb_Other_Py2: TLabel;
    lb_Bns: TLabel;
    lb_Prtrt_Alw: TLabel;
    lb_Meal_Sprt_M: TLabel;
    lb_Teen_Fee: TLabel;
    lb_Spc_Bns: TLabel;
    Memo1: TMemo;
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
    procedure DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure dbed_B8KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet2BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure lb_CommonClick(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    Edit_Value : Boolean;
    rv : LongInt;
    procedure prEnabled(bYN:Boolean);
    Procedure CDSetData_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
    Procedure CDSetData_CDSet2_Open_Procedure(ID,ADJMT_DT,RET_DT : String);
    Procedure CDSetData_CDSetY_Open_Procedure(ID,ADJMT_DT : String);
    Procedure CDSetData_CDSetPY_Open_Procedure(ID,PY_DT : String);
    procedure CDSet_Comm_Open_Procedure(ID : String);
  public

    { Public declarations }
  end;

var
  GB6150S: TGB6150S;

implementation

uses GBDMT, mUtils, GASPLHT, PCLASS1, PCLASS2;

{$R *.DFM}

procedure TGB6150S.FormShow(Sender: TObject);
begin
     Edit_Value := False; 
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     dtp_MRet_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active:= False;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
     prEnabled(False);
end;




procedure TGB6150S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6150S := nil;
  Action := caFree;
end;

procedure TGB6150S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
  if Key = vk_Return Then
  begin
    if Not ((ActiveControl.Name = 'ed_ID') and (ActiveControl.Name = 'DBCtrlGrid1')) Then
      SelectNext(ActiveControl as TWinControl, True, True );
  end
//  else if Key = vk_F12 Then
//  begin
//    {저장}
//    if bbt_Save.Enabled = True Then
//       bbt_SaveClick(Sender);
//  end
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

procedure TGB6150S.bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGB6150S.bbt_QueryClick(Sender: TObject);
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
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 처리중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          sDate := DateToStr2(dtp_DT.DateTime);

          {중간퇴직내역 가져오기}
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        :                                     |
          //#|      Description     : 중간정산내역테이블을 조회한다.                      |
          //#|      Relational Table: GBRETMIT, GBYRADJT                                  |
          //#+----------------------------------------------------------------------------+

          CDSetData_CDSet1_Open_Procedure(ed_Id.Text,sDate);

          // 중간퇴직내역이 있을시 작업일자 검사
          if CDSet1.RecordCount > 0 Then
          begin
               if sDate <> CDSet1ADJMT_DT.Value Then
               begin
                    MessageDlg('작업일자 : ' + InsertBar(CDSet1ADJMT_DT.Value) + chr(13) + chr(13)+
                               '이미 정산내역이 입력되어 있습니다!',mtInformation,[mbOK],0);
                    dtp_DT.DateTime := StrToDate2(CDSet1ADJMT_DT.Value);
                    sDate := CDSet1ADJMT_DT.Value;
               end;
          end;
          if CDSet1.RecordCount < 1 Then
          begin
               {인사&급여마스터 데이터 확인}
               CDSet_Comm_Open_Procedure(Trim(ed_ID.Text));

               {퇴직연금 Table에서 퇴직연금가입금 가져오기}
               CDSet_NP.Active := False;
               CDSet_NP.Parameters.ParamByName('ID_IN').Value := Trim(ed_ID.Text) ;
               CDSet_NP.Active := True;

               if GBDMS.CDSet_Comm.RecordCount < 1 then {인사&급여마스터에도 데이터가 없다면}
               begin
                    MessageDlg('개인번호'+ed_Id.Text+'는 인사&급여 기본 정보에도 자료가 없습니다.'
                                + #13 + '확인하십시요!', mtInformation, [mbOK],0);
                    ed_ID.SelectAll;
                    ed_ID.SetFocus;
                    exit;
               end;
               CDSet1.Append;
               CDSet1.FieldByName('ADJMT_DT').AsString     := DateToStr2(dtp_DT.DateTime);      {작업일자}
               CDSet1.FieldByName('ID').AsString           := Trim(ed_ID.Text);                       {개인번호}
               CDSet1.FieldByName('MID_RET_DT').AsString   := DateToStr2(dtp_MRET_DT.DateTime); {중간퇴직일자}
               CDSet1.FieldByName('NM').AsString           := GBDMS.CDSet_Comm.FieldByName('NM').AsString; {성명}
               CDSet1.FieldByName('SSN').AsString          := GBDMS.CDSet_Comm.FieldByName('SSN').AsString; {연말정산 주민번호}
               CDSet1.FieldByName('JOBTYPE_CD').AsString   := GBDMS.CDSet_Comm.FieldByName('JOBTYPE_CD').AsString; {직종}
               CDSet1.FieldByName('JOBTYPE1_CD').AsString  := GBDMS.CDSet_Comm.FieldByName('JOBTYPE1_CD').AsString; {직종구분}
               CDSet1.FieldByName('POSRK_CD').AsString     := GBDMS.CDSet_Comm.FieldByName('POSRK_CD').AsString; {직급}
               CDSet1.FieldByName('PYSTEP').AsString       := GBDMS.CDSet_Comm.FieldByName('NEW_PYSTEP').AsString; {호봉}
               CDSet1.FieldByName('CU_DUTY_CD').AsString   := GBDMS.CDSet_Comm.FieldByName('CU_DUTY_CD').AsString; {직책}
               CDSet1.FieldByName('COST_UNT_CD').AsString  := GBDMS.CDSet_Comm.FieldByName('COST_UNT_CD').AsString; {책임회계}
               CDSet1.FieldByName('ADDR').AsString         := GBDMS.CDSet_Comm.FieldByName('ADDR2').AsString + ' ' + GBDMS.CDSet_Comm.FieldByName('ADDR').AsString; {연말정산 주소}
               CDSet1.FieldByName('IN_HOSPI_DT').AsString  := GBDMS.CDSet_Comm.FieldByName('IN_HOSPI_DT').AsString; {입사일자}
               CDSet1.FieldByName('RINSU_MONY').AsFloat    := CDSet_NP.FieldByName('RET_PMONY').AsFloat; {퇴직연금가입금}
               CDSet1.Post;

               {월별급여에서 작년 12월 이전부터 12(13)개월치 자료를 가져와서 금액 구하기}
               CDSetData_CDSetPY_Open_Procedure(Trim(ed_ID.Text),IntToStr(StrToInt(Copy(sDate,1,4)) - 1) + '1231');

               CDSetData_CDSet2_Open_Procedure(Trim(ed_ID.Text),sDate,'');

               {배열 초기화}
               for i := 1 to Length(arrMoney) do
                    arrMoney[i] := 0;
               for i := 1 to Length(arrAlw) do
                    arrAlw[i]   := 0;


                with CDSet_PY do
                begin
                    i := 1;
                    First;
                    While Not Eof do
                    begin
                        if (CDSet1.FieldByName('JOBTYPE1_CD').AsString <> '3') and (i = 12) Then  Break;

                        CDSet2.Append;
                        CDSet2.FieldByName('PY_YM').AsString       := CDSet_PY.FieldByName('PY_YM').AsString;        {급여 년월}
                        CDSet2.FieldByName('ADJMT_DT').AsString := DateToStr2(dtp_DT.DateTime);      {작업일자}
                        CDSet2.FieldByName('ID').AsString       := Trim(ed_ID.Text);                       {개인번호}
                        CDSet2.FieldByName('RET_DT').AsString   := DateToStr2(dtp_MRET_DT.DateTime); {중간퇴직일자}
                        CDSet2.FieldByName('BASIC_PY').AsFloat    := CDSet_PY.FieldByName('PYMT_BON').AsFloat;     {1,2,3:기본급여4:시간제시간급}
                        // 교수직
                        if CDSet1.FieldByName('JOBTYPE1_CD').AsString = '3' Then
                        begin
                            CDSet2.FieldByName('LTERM_ALW').AsFloat   := CDSet_PY.FieldByName('LTERM_ALW').AsFloat;    {14:장기근속수당}
                            CDSet2.FieldByName('TRAF_SPRT_M').AsFloat := CDSet_PY.FieldByName('TRAF_SPRT_M').AsFloat;  {17:교통보조비}
                            CDSet2.FieldByName('MEAL_SPRT_M').AsFloat := CDSet_PY.FieldByName('MEAL_SPRT_M').AsFloat;  {16:급식보조비}
                            CDSet2.FieldByName('OT_ALW').AsFloat      := CDSet_PY.FieldByName('RSRCH_ALW').AsFloat;    {83:연구보조비}
                            CDSet2.FieldByName('FX_EDU_S').AsFloat    := CDSet_PY.FieldByName('FX_EDU_S').AsFloat;     {85:정액교육지원비}
                        end
                        else
                        begin
                            CDSet2.FieldByName('DUTY_ALW').AsFloat    := CDSet_PY.FieldByName('DUTY_ALW').AsFloat;     { 3:직책수당}
                            CDSet2.FieldByName('JOB_ALW').AsFloat     := CDSet_PY.FieldByName('JOB_ALW').AsFloat
                                                                       + CDSet_PY.FieldByName('DWOO_ALW').AsFloat;     { 4:직무+대우}
                            CDSet2.FieldByName('TECH_ALW').AsFloat    := CDSet_PY.FieldByName('TECH_ALW').AsFloat;     { 7:기술수당}
                            CDSet2.FieldByName('LTERM_ALW').AsFloat   := CDSet_PY.FieldByName('LTERM_ALW').AsFloat;    {14:장기근속수당}
                            CDSet2.FieldByName('SPEC_ALW').AsFloat    := CDSet_PY.FieldByName('SPEC_ALW').AsFloat;     { 9:별정수당(모든별정합)}
                            CDSet2.FieldByName('DNGR_ALW').AsFloat    := CDSet_PY.FieldByName('DNGR_ALW').AsFloat;     {19:위험수당}
                            CDSet2.FieldByName('TRAF_SPRT_M').AsFloat := CDSet_PY.FieldByName('TRAF_SPRT_M').AsFloat;  {17:교통보조비}
                            CDSet2.FieldByName('TRT_ALW').AsFloat     := CDSet_PY.FieldByName('TRT_ALW').AsFloat;      { 5:진료수당}
                            CDSet2.FieldByName('PRTRT_ALW').AsFloat   := CDSet_PY.FieldByName('PRTRT_ALW').AsFloat;    { 6:지정진료수당}
                            CDSet2.FieldByName('MEAL_SPRT_M').AsFloat := CDSet_PY.FieldByName('MEAL_SPRT_M').AsFloat;  {16:급식보조비}
                            CDSet2.FieldByName('LVSPRT_ALW').AsFloat  := CDSet_PY.FieldByName('LVSPRT_ALW').AsFloat;   {15:가계보조수당}
                            CDSet2.FieldByName('FXMN_ALW').AsFloat    := CDSet_PY.FieldByName('FXMN_ALW').AsFloat;     {13:정액수당}
                            // 휴일근무수당, 시간외수당, 야간근무수당은 현재의 금액이
                            // 이전달 금액으로 이동 되어야 한다.(단시간제는 제외)
                            if CDSet1.FieldByName('JOBTYPE1_CD').AsString = '4' Then
                            begin
                                CDSet2.FieldByName('HOLI_ALW').AsFloat  := CDSet_PY.FieldByName('HOLI_ALW').AsFloat;     {29:휴일근무수당}
                                CDSet2.FieldByName('OT_ALW').AsFloat    := CDSet_PY.FieldByName('PTM_OTPY').AsFloat;     {33:시간제OT수당}
                                CDSet2.FieldByName('NGT_ALW').AsFloat   := CDSet_PY.FieldByName('NGT_ALW').AsFloat;      {31:야근+32:통야}
                            end
                            else
                            begin
                                CDSet2.FieldByName('HOLI_ALW').AsFloat  := arrAlw[1];                  {29:휴일근무수당}
                                CDSet2.FieldByName('OT_ALW').AsFloat    := arrAlw[2];                  {30:시간외+89:명절근무}
                                CDSet2.FieldByName('NGT_ALW').AsFloat   := arrAlw[3];                  {31:야근+32:통야}
                                arrAlw[1]             := CDSet_PY.FieldByName('HOLI_ALW').AsFloat;     {29:휴일근무수당}
                                arrAlw[2]             := CDSet_PY.FieldByName('OT_ALW').AsFloat
                                                       + CDSet_PY.FieldByName('TVAC_WKALW').AsFloat;   {30:시간외+89:명절근무}
                                arrAlw[3]             := CDSet_PY.FieldByName('NGT_ALW').AsFloat;      {31:야근+32:통야}
                            end;
                      end;
                      CDSet2.Post;
                      INC(i);
                      Next;
                    end;
                end;

               {12(13)개월치 누적 금액을 첫번째 금액내역으로 옮김}
               if (i = 12) then
               begin
                 CDSet2.First;
                 CDSet2.Edit;
                 CDSet2.FieldByName('BNS').AsFloat        := arrMoney[1];   {상여금}
                 CDSet2.FieldByName('NOREST_ALW').AsFloat := arrMoney[2];   {연월차}
                 CDSet2.FieldByName('SPC_BNS').AsFloat    := arrMoney[3];   {특별상여금}
                 CDSet2.FieldByName('PTRAIN_MN').AsFloat  := arrMoney[4];   {체력단련비+성과급}
                 CDSet2.FieldByName('ATT_ALW').AsFloat    := arrMoney[5];   {정근수당}
                 CDSet2.FieldByName('TVAC_BON').AsFloat   := arrMoney[6];   {명절휴가비}
                 CDSet2.FieldByName('TEXT_RSRCH').AsFloat := arrMoney[7];   {교재연구비}
                 CDSet2.Post;
               end;
          end
          else
          begin
               {중간퇴직일}
               dtp_MRET_DT.DateTime := StrToDate2(CDSet1MID_RET_DT.Value);
               {퇴직세부내역(금액) 가져오기}
               CDSetData_CDSet2_Open_Procedure(Trim(ed_ID.Text),sDate,'');
          end;
      
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     prEnabled(True);
     SelectNext(grbx_Basic as TWinControl, True, True);
end;

procedure TGB6150S.bbt_SaveClick(Sender: TObject);
var
  i : Byte;
begin
  if (CDSet1.State in [DsEdit,DsInsert]) then
  begin
      if MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,[mbYes,mbNo],0) = mrYes Then
      begin
        //Screen.Cursor := crSQLWait;

        {중간정산내역}
        CDSet1.Edit;
        CDSet1ADJMT_DT.Value   := DateToStr2(dtp_DT.DateTime);      {작업일자}
        CDSet1ID.Value         := ed_ID.Text;                       {개인번호}
        CDSet1MID_RET_DT.Value := DateToStr2(dtp_MRET_DT.DateTime); {중간퇴직일자}

        CDSet2.RecNo := 1;
        CDSet1HOLI_PY.Value    := CDSet2HOLI_ALW.Value;  {휴일수당   - 별도지급}
        CDSet1OT_PY.Value      := CDSet2OT_ALW.Value;    {시간외수당 - 별도지급}
        CDSet1NGT_PY.Value     := CDSet2NGT_ALW.Value;   {야근수당   - 별도지급}
        {통상임금}
        CDSet1NORMAL_SAL.Value := CDSet2BASIC_PY.Value    + {기본급여}
                                  CDSet2DUTY_ALW.Value    + {직책수당}
                                  CDSet2JOB_ALW.Value     + {대우/전문수당}
                                  CDSet2SPEC_ALW.Value    + {별정수당}
                                  CDSet2DNGR_ALW.Value    + {위험수당}
                                  CDSet2LTERM_ALW.Value   + {장기근속수당}
                                  CDSet2TRAF_SPRT_M.Value + {교통보조비}
                                  CDSet2TRT_ALW.Value     + {진료수당}
                                  CDSet2PRTRT_ALW.Value   + {지정진료수당}
                                  CDSet2MEAL_SPRT_M.Value + {급식보조비}
                                  CDSet2LVSPRT_ALW.Value  + {가계보조수당}
                                  CDSet2FXMN_ALW.Value;     {정액수당}
        CDSet1.Post;

        ed_ID.SelectAll;
        ed_ID.SetFocus;
        Edit_Value := False;
      end;
  end;
  if (CDSet2.State in [DsEdit,DsInsert]) then
  begin
    CDSet2.Post;
  end;
end;

procedure TGB6150S.bbt_DeleteClick(Sender: TObject);
var iResult : integer;
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    {중간퇴직내역 자료 삭제}
    iResult := FGBRETMIT_D1(Trim(ed_ID.Text),DateToStr2(dtp_DT.DateTime));
    {퇴직금세부내역 자료 삭제}
    iResult := FGBRETDTT_D1(Trim(ed_ID.Text),DateToStr2(dtp_DT.DateTime));

    CDSet2.Active := False;
    DBCtrlGrid1.RowCount := 3;
    ed_ID.Text := '';
    ed_ID.SelectAll;
    ed_ID.SetFocus;
  end;
end;

procedure TGB6150S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_QueryClick(Sender);
end;

procedure TGB6150S.ed_IDChange(Sender: TObject);
begin
  prEnabled(False);
end;

procedure TGB6150S.dbed_B8KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_SaveClick(Sender);
end;

procedure TGB6150S.DBCtrlGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
{
  if key = vk_Return Then
  begin
    if DBCtrlGrid1.EditMode = True Then
    begin
      DBCtrlGrid1.DoKey(gkNull);
      if (ActiveControl.Name = 'dbed_C24') and (DBCtrlGrid1.PanelIndex = 2) Then
        SelectNext(DBCtrlGrid1 as TWinControl,True,True);
      Key := vk_Tab;
    end;
  end;
}  
end;


procedure TGB6150S.Timer1Timer(Sender: TObject);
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

procedure TGB6150S.prEnabled(bYN:Boolean);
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
    bbt_Delete.Enabled := False;
    bbt_Save.Enabled := False;
    dtp_MRet_DT.DateTime := dtp_DT.DateTime;
  end;
end;

Procedure TGB6150S.CDSetData_CDSet1_Open_Procedure(ID,ADJMT_DT : String);
begin
     with CDSet1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT    A.*,B.*   ');
{
          Sql.Add('  SELECT    /*개인번호*/		A.ID	ID,       ');
          Sql.Add('  		/*중간퇴직일자*/	MID_RET_DT,    ');
          Sql.Add('  		/*작업일자*/		ADJMT_DT,      ');
          Sql.Add('  		/*직종코드*/		JOBTYPE_CD,    ');
          Sql.Add('  		/*성명*/			NM,            ');
          Sql.Add('  		/*주민등록번호*/	SSN,           ');
          Sql.Add('  		/*직종구분*/		JOBTYPE1_CD,   ');
          Sql.Add('  		/*직급코드*/		POSRK_CD,      ');
          Sql.Add('  		/*책임회계단위코드*/COST_UNT_CD,   ');
          Sql.Add('  		/*현재직책코드*/	CU_DUTY_CD,    ');
          Sql.Add('  		/*호봉*/			PYSTEP,        ');
          Sql.Add('  		/*입사일자*/		IN_HOSPI_DT,   ');
          Sql.Add('  		/*연락처전화번호*/	TELEPHONE,     ');
          Sql.Add('  		/*주소*/	B.ADDR	ADDR,          ');
          Sql.Add('  		/*퇴직사유*/		RET_RSN,       ');
          Sql.Add('  		/*총근무일수*/		T_WK_DAYS,     ');
          Sql.Add('  		/*퇴직수당*/		RET_ALW,       ');
          Sql.Add('  		/*퇴직소득공제*/	RET_INCM_D,    ');
          Sql.Add('  		/*퇴직소득과세표준*/RET_INCM_T,    ');
          Sql.Add('  		/*평균과세표준*/	AVR_TAXST,     ');
          Sql.Add('  		/*연평균산출세액*/	EXP_WORKAT,    ');
          Sql.Add('  		/*산출세액*/		COMPUT_TAX,    ');
          Sql.Add('  		/*세액공제*/		TAXD,          ');
          Sql.Add('  		/*갑근세*/		GATAX,         ');
          Sql.Add('  		/*주민세*/		RES_TAX,       ');
          Sql.Add('  		/*질병/휴직월수*/	DB_MON_CNT,    ');
          Sql.Add('  		/*파견월수*/		PA_MON_CNT,    ');
          Sql.Add('  		/*누적월수*/		ACCU_MON,      ');
          Sql.Add('  		/*누적년수*/		ACCU_YR,       ');
          Sql.Add('  		/*퇴직금적용율*/	RETMN_APP,     ');
          Sql.Add('  		/*단체퇴직보험금*/	RINSU_MONY,    ');
          Sql.Add('  		/*년월차*/		YMVAC,         ');
          Sql.Add('  		/*평균임금*/		AVR_SALARY,    ');
          Sql.Add('  		/*퇴직금*/		RET_MONY,      ');
          Sql.Add('  		/*상여금별도지급*/	B_OTH_PY,      ');
          Sql.Add('  		/*휴일별도지급*/	HOLI_PY,       ');
          Sql.Add('  		/*시간외별도지급*/	OT_PY,         ');
          Sql.Add('  		/*야간별도지급*/	NGT_PY,        ');
          Sql.Add('  		/*국민연금퇴직전환금본원부담*/	NPEN_BON,  ');
          Sql.Add('  		/*국민연금퇴직전환금파견부담*/	NPEN_PA,   ');
          Sql.Add('  		/*급식비 환입*/	MEAL_SPRT_RET,  ');
          Sql.Add('  		/*교통비 환입*/	TRAF_SPRT_RET,  ');
          Sql.Add('  		/*월차수당 환입*/	NOREST_RET,     ');
          Sql.Add('  		/*의료보험료*/		CAREINS_MN,     ');
          Sql.Add('  		/*급여 환입*/		PY_RET,         ');
          Sql.Add('  		/*세액공제(환입)*/	TAX_RET,        ');
          Sql.Add('  		/*채권압류금*/		CREDIT_ATTMONY, ');
          Sql.Add('  		/*통상임금*/		NORMAL_SAL,     ');
          Sql.Add('  		/*퇴직금실입금액*/                  ');
          Sql.Add('  		REAL_RET_MN - CREDIT_ATTMONY	REAL_RET_MN, ');
          Sql.Add('  		/*수정일*/		EDIT_DT,        ');
          Sql.Add('  						EDIT_ID         ');
}
          Sql.Add('   FROM                                        ');
          Sql.Add('  	( /*중간정산내역*/                       ');
          Sql.Add('  	  SELECT *  FROM  GBRETMIT               ');
          Sql.Add('  	  WHERE  1   =    1  ');
          if Trim(ID) <> '' then
          Sql.Add('  	    AND ID   = ISNULL(' + '''' + Trim(ID) + ''', ID)        ');
          Sql.Add('  	    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + ''' ||''%'',ADJMT_DT)) A, ');
          Sql.Add('  	( /*연말정산 주소*/                                            ');
          Sql.Add('  	  SELECT ID ,RTRIM(ADDR2)||'' ''||RTRIM(ADDR)		ADDR    ');
          Sql.Add('  	   FROM GBYRADJT                                               ');
          Sql.Add('  	  WHERE  1   =    1  ');
          if Trim(ID) <> '' then
          Sql.Add('  	    AND ID   = ISNULL(' + '''' + Trim(ID) + ''', ID)        ');
          Sql.Add('  	    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + ''' ||''%'',ADJMT_DT)) B ');
          Sql.Add('   WHERE A.ID *= B.ID                            ');
          memo1.Text := '';
          memo1.Text := SQL.Text;
          Open;
     end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBRETDTT                                    |
#|      Description     : 퇴직금세부내역테이블을 조회한다.                    |
#|      Relational Table: GBRETDTT                                            |
#+----------------------------------------------------------------------------+}
Procedure TGB6150S.CDSetData_CDSet2_Open_Procedure(ID,ADJMT_DT,RET_DT : String);
begin
     with CDSet2 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT   *   ');
{
          Sql.Add('  SELECT   /*개인번호*/		ID,        ');
          Sql.Add('  		/*퇴직일자*/		RET_DT,    ');
          Sql.Add('  		/*작업일자*/		ADJMT_DT,  ');
          Sql.Add('  		/*급여지급년월*/	PY_YM,     ');
          Sql.Add('  		/*기본급여*/		BASIC_PY,  ');
          Sql.Add('  		/*직책수당*/		DUTY_ALW,  ');
          Sql.Add('  		/*대우/전문수당*/	JOB_ALW,   ');
          Sql.Add('  		/*기술수당*/		TECH_ALW,  ');
          Sql.Add('  		/*장기근속수당*/	LTERM_ALW, ');
          Sql.Add('  		/*별정수당*/		SPEC_ALW,  ');
          Sql.Add('  		/*위험수당*/		DNGR_ALW,   ');
          Sql.Add('  		/*교통보조비*/		TRAF_SPRT_M,');
          Sql.Add('  		/*진료수당*/		TRT_ALW,    ');
          Sql.Add('  		/*지정진료수당*/	PRTRT_ALW,  ');
          Sql.Add('  		/*급식보조비*/		MEAL_SPRT_M,');
          Sql.Add('  		/*가계보조수당*/	LVSPRT_ALW, ');
          Sql.Add('  		/*정액수당*/		FXMN_ALW,   ');
          Sql.Add('  		/*휴일근무수당*/	HOLI_ALW,   ');
          Sql.Add('  		/*시간외/연구보조*/	OT_ALW,     ');
          Sql.Add('  		/*야근+통양/국고*/	NGT_ALW,    ');
          Sql.Add('  		/*상여금*/		BNS,        ');
          Sql.Add('  		/*연월차수당*/		NOREST_ALW, ');
          Sql.Add('  		/*특별상여금*/		SPC_BNS,    ');
          Sql.Add('  		/*체력단련비+성과급*/	PTRAIN_MN, ');
          Sql.Add('  		/*정근수당*/		ATT_ALW,     ');
          Sql.Add('  		/*명절휴가비*/		TVAC_BON,    ');
          Sql.Add('  		/*정액교육지원비*/	FX_EDU_S,    ');
          Sql.Add('  		/*교재연구비*/		TEXT_RSRCH,  ');
          Sql.Add('  		/*수정일*/		EDIT_DT,     ');
          Sql.Add('  						EDIT_ID      ');
}
          Sql.Add('  FROM GBRETDTT                             ');
          Sql.Add('  WHERE ID          = ISNULL(' + '''' + Trim(ID) + ''', ID)      ');
          if Trim(RET_DT) <> '' then
          Sql.Add('    AND RET_DT   LIKE ISNULL(' + '''' + Trim(RET_DT) + ''' || ''%'',RET_DT)   ');
          Sql.Add('    AND ADJMT_DT LIKE ISNULL(' + '''' + Trim(ADJMT_DT) + ''' || ''%'',ADJMT_DT)  ');
          Sql.Add('  ORDER BY PY_YM DESC    ');
          //memo1.Text := '';
          //memo1.Text := SQL.Text;
          Open;
     end;
end;


Procedure TGB6150S.CDSetData_CDSetY_Open_Procedure(ID,ADJMT_DT : String);
begin
     with CDSet_Y do
     begin
          Sql.Clear;
          Sql.Add('  SELECT         /*개인번호*/                    A.ID            ID,          ');
          Sql.Add('                 /*정산일자*/                    A.ADJMT_DT      ADJMT_DT,    ');
          Sql.Add('                 /*직종코드*/                    A.JOBTYPE_CD    JOBTYPE_CD,  ');
          Sql.Add('                 /*성명*/                        A.NM            NM,          ');
          Sql.Add('                 /*주민등록번호*/                A.SSN           SSN,         ');
          Sql.Add('                 /*직종구분*/                    A.JOBTYPE1_CD   JOBTYPE1_CD, ');
          Sql.Add('                 /*직급코드*/                    A.POSRK_CD      POSRK_CD,    ');
          Sql.Add('                 /*최신호봉*/                    A.NEW_PYSTEP    NEW_PYSTEP,  ');
          Sql.Add('                 /*구호봉*/                      A.OLD_PYSTEP    OLD_PYSTEP,  ');
          Sql.Add('                 /*현재직책코드*/                A.CU_DUTY_CD    CU_DUTY_CD,  ');
          Sql.Add('                 /*책임회계단위코드*/            A.COST_UNT_CD   COST_UNT_CD, ');
          Sql.Add('                 /*주소우편번호*/                A.ADDR_ZIP      ADDR_ZIP,    ');
          Sql.Add('                 /*주소시구동*/                  A.ADDR2         ADDR2,       ');
          Sql.Add('                 /*주소번지*/                    A.ADDR          ADDR,        ');
          Sql.Add('                 /*입사일자*/                    A.IN_HOSPI_DT   IN_HOSPI_DT, ');
          Sql.Add('                 /*배우자*/                      A.SPSE          SPSE,        ');
          Sql.Add('                 /*세공제부양가족*/              A.DTAX_SPRT     DTAX_SPRT,   ');
          Sql.Add('                 /*부양가족*/                    A.SPRT          SPRT,        ');
          Sql.Add('                 /*경로부양*/                    A.ROLD_SPRT     ROLD_SPRT,   ');
          Sql.Add('                 /*장애자*/                      A.CRIPPLE       CRIPPLE,     ');
          Sql.Add('                 /*여자세대주*/                  A.F_HUSEH       F_HUSEH,     ');
          Sql.Add('                 /*자녀양육*/                    A.BRNGUP        BRNGUP,      ');
          Sql.Add('                 /*부녀자공제*/                  A.WOMAN_D_CLS   WOMAN_D_CLS, ');
          Sql.Add('                 /*예비1*/                       A.SPARE_1       SPARE_1,     ');
          Sql.Add('                 /*예비2*/                       A.SPARE_2       SPARE_2,     ');
          Sql.Add('                 /*현근무지급여총액*/            A.NOW_PY_SUM    NOW_PY_SUM,  ');
          Sql.Add('                 /*현근무지상여총액*/            A.NOW_B_SUM     NOW_B_SUM,   ');
          Sql.Add('                 /*전근무지급여총액*/            A.PRE_PY_SUM    PRE_PY_SUM,  ');
          Sql.Add('                 /*전근무지상여총액*/            A.PRE_B_SUM     PRE_B_SUM,   ');
          Sql.Add('                 /*전근무지급여총액*/            A.PRE_PY_SUM1   PRE_PY_SUM1, ');
          Sql.Add('                 /*전근무지상여총액*/            A.PRE_B_SUM2    PRE_B_SUM2,  ');
          Sql.Add('                 /*년월차및휴일수당*/            A.YMVAC_ALW     YMVAC_ALW,   ');
          Sql.Add('                 /*정근수당*/                    A.ATT_ALW       ATT_ALW,     ');
          Sql.Add('                 /*기타비과세*/                  A.OTH_NTAX      OTH_NTAX,    ');
          Sql.Add('                 /*근로소득*/                    A.WKINCM        WKINCM,      ');
          Sql.Add('                 /*보험료공제액*/                A.INSMONY_D     INSMONY_D,   ');
          Sql.Add('                 /*의료비공제액*/                A.MEDMONY_D     MEDMONY_D,   ');
          Sql.Add('                 /*교육비공제액*/                A.EDUMONY_D     EDUMONY_D,   ');
          Sql.Add('                 /*주택자금*/                    A.HOUSE_FUND    HOUSE_FUND,  ');
          Sql.Add('                 /*근로소득공제*/                A.WKINCM_D      WKINCM_D,    ');
          Sql.Add('                 /*기부금*/                      A.OUTGO_D       OUTGO_D,     ');
          Sql.Add('                 /*경비예비2*/                   A.SPARE2_D      SPARE2_D,    ');
          Sql.Add('                 /*근로소득금액*/                A.WKINCM_MN     WKINCM_MN,   ');
          Sql.Add('                 /*계표준공제*/                  A.SUM_ST_D      SUM_ST_D,    ');
          Sql.Add('                 /*공란*/                        A.SPACE         SPACE,       ');
          Sql.Add('                 /*기초공제*/                    A.BASE_D        BASE_D,      ');
          Sql.Add('                 /*배우자공제*/                  A.SPSE_D        SPSE_D,      ');
          Sql.Add('                 /*부양가족공제*/                A.FAMILY_D      FAMILY_D,    ');
          Sql.Add('                 /*장애자공제*/                  A.HDC_D         HDC_D,       ');
          Sql.Add('                 /*공란2*/                       A.SPACE2        SPACE2,      ');
          Sql.Add('                 /*공란3*/                       A.SPACE3        SPACE3,      ');
          Sql.Add('                 /*경로우대공제*/                A.ROLD_D        ROLD_D,      ');
          Sql.Add('                 /*부녀자공제*/                  A.WOMAN_D       WOMAN_D,     ');
          Sql.Add('                 /*자녀양육공제*/                A.BRNGUP_D      BRNGUP_D,    ');
          Sql.Add('                 /*소수공제*/                    A.RARE_D        RARE_D,      ');
          Sql.Add('                 /*연금저축소득공제*/            A.PEN_SVG_D     PEN_SVG_D,   ');
          Sql.Add('                 /*차감소득금액*/                A.GAP_IC_MN     GAP_IC_MN,   ');
          Sql.Add('                 /*과세표준금액*/                A.TAXST_MN      TAXST_MN,    ');
          Sql.Add('                 /*산출세액*/                    A.COMPUT_TAX    COMPUT_TAX,  ');
          Sql.Add('                 /*외국납부세액*/                A.FR_PY_TAX     FR_PY_TAX,   ');
          Sql.Add('                 /*근로소득세액공제*/            A.WK_TAX_D      WK_TAX_D,    ');
          Sql.Add('                 /*저축세액공제기금*/            A.SVG_TAX_DM    SVG_TAX_DM,  ');
          Sql.Add('                 /*주택차입금미분양*/            A.HOUSE_LOAN    HOUSE_LOAN,  ');
          Sql.Add('                 /*국외근로소득공제*/            A.FR_WK_D       FR_WK_D,     ');
          Sql.Add('                 /*주식저축공제*/                A.STOSVG_D      STOSVG_D,    ');
          Sql.Add('                 /*세액감면*/                    A.TAX_DCNT      TAX_DCNT,    ');
          Sql.Add('                 /*세액공제예비１*/              A.TAX_S1        TAX_S1,      ');
          Sql.Add('                 /*세액공제예비２*/              A.TAX_S2        TAX_S2,      ');
          Sql.Add('                 /*기타세액공제*/                A.OTH_TAX_D     OTH_TAX_D,   ');
          Sql.Add('                 /*세액공제및감면계*/            A.TAX_D_SUM     TAX_D_SUM,   ');
          Sql.Add('                 /*소득결정세액*/                A.INCM_DCSN     INCM_DCSN,   ');
          Sql.Add('                 /*결정농어촌특별세*/            A.DC_SPC_TAX    DC_SPC_TAX,  ');
          Sql.Add('                 /*결정주민세*/                  A.DC_R_TAX      DC_R_TAX,    ');
          Sql.Add('                 /*현근무지징수소득세*/          A.NOW_JITAX     NOW_JITAX,   ');
          Sql.Add('                 /*현근무지징수농어촌특별세*/    A.NOW_JSTAX     NOW_JSTAX,   ');
          Sql.Add('                 /*현근무지징수주민세*/          A.NOW_JRTAX     NOW_JRTAX,   ');
          Sql.Add('                 /*전근무지징수소득세*/          A.PRE_JITAX     PRE_JITAX,   ');
          Sql.Add('                 /*전근무지징수농어촌특별세*/    A.PRE_JSTAX     PRE_JSTAX,   ');
          Sql.Add('                 /*전근무지징수주민세*/          A.PRE_JRTAX     PRE_JRTAX,   ');
          Sql.Add('                 /*차감징수소득세*/              A.GAP_JITAX     GAP_JITAX,   ');
          Sql.Add('                 /*차감징수농어촌특별세*/        A.GAP_JSTAX     GAP_JSTAX,   ');
          Sql.Add('                 /*차감징수주민세*/              A.GAP_JRTAX     GAP_JRTAX,   ');
          Sql.Add('                 /*최종월정급여*/                A.LST_SAL       LST_SAL,     ');
          Sql.Add('                 /*예비1*/                       A.SPARE1        SPARE1,      ');
          Sql.Add('                 /*예비2*/                       A.SPARE2        SPARE2,      ');
          Sql.Add('                 /*수정일*/                      A.EDIT_DT       EDIT_DT,     ');
          Sql.Add('                                                 A.EDIT_ID       EDIT_ID      ');
          Sql.Add('   FROM GBYRADJT A,                                                           ');
          Sql.Add('          (/*조회일자 이전에서 가장 최신의 정산일자 가져오기*/                ');
          Sql.Add('            SELECT ID, MAX(ADJMT_DT)   ADJMT_DT  FROM GBYRADJT                ');
          Sql.Add('             WHERE 1    =  1  ');
          Sql.Add('               AND ID = ISNULL(' + '''' + Trim(ID) + ''',ID)          ');
          Sql.Add('               AND ADJMT_DT >= CASE ' + '''' + Trim(ADJMT_DT) + ''' WHEN NULL THEN ADJMT_DT ELSE ');
          Sql.Add('                  SUBSTRING(CONVERT(VARCHAR(8), DATEADD(MM, -1, CONVERT(DATETIME,' + '''' + Trim(ADJMT_DT) + ''' )), 112),1,4) || ''0101'' END ');
          Sql.Add('               AND ADJMT_DT <= ISNULL(' + '''' + Trim(ADJMT_DT) + ''',ADJMT_DT)        ');
          Sql.Add('             GROUP BY ID ) B                                                  ');
          Sql.Add('  WHERE A.ID = B.ID                                                           ');
          Sql.Add('    AND A.ADJMT_DT = B.ADJMT_DT                                               ');
          Sql.Add('  ORDER BY A.ADJMT_DT, A.ID                                                   ');
          //memo1.Text := '';
          //memo1.Text := SQL.Text;
          Open;
     end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT6200                                |
#|      Description     : 월별급여테이블을 조회한다.6200T에서 필요            |
#|                        개인별 퇴직자 입력에서 사용                         |
#|      Relational Table: GBMOSALT                                            |
#+----------------------------------------------------------------------------+}
Procedure TGB6150S.CDSetData_CDSetPY_Open_Procedure(ID,PY_DT : String);
begin
     with CDSet_PY do
     begin
          Sql.Clear;
          Sql.Add('  SELECT   /*개인번호*/		ID,                 ');
          Sql.Add('  		/*지급년월*/	        SUBSTRING(PY_DT,1,6)		PY_YM,    ');
          Sql.Add('  		/*본봉*/		          SUM(CASE JOBTYPE1_CD WHEN ''4''   ');
          Sql.Add('  					                THEN   PTM_PTMPY ELSE             ');
          Sql.Add('  					                PYMT_BON END)		  PYMT_BON,         ');
          Sql.Add('  		/*직책수당*/		      SUM(DUTY_ALW)			DUTY_ALW,       ');
          Sql.Add('  		/*직무수당*/		      SUM(JOB_ALW)			JOB_ALW,        ');
          Sql.Add('  		/*진료수당*/		      SUM(TRT_ALW)			TRT_ALW,        ');
          Sql.Add('  		/*지정진료수당*/	    SUM(PRTRT_ALW)		PRTRT_ALW,      ');
          Sql.Add('  		/*기술수당*/		      SUM(TECH_ALW + PROF_RSRCH)	TECH_ALW, ');
          Sql.Add('  		/*별정수당=별정+출납+감사                               ');
          Sql.Add('  		          +비서+반장                                    ');
          Sql.Add('  		          +별정직책+별정업무보조+별정전문직*/           ');
          Sql.Add('  					                SUM(SPEC_ALW+MNTR_ALW+AUDT_ALW+   ');
          Sql.Add('  					                    SEC_ALW+LDR_ALW+              ');
          Sql.Add('  					                SP_C_ALW+SP_P_ALW+SP_E_ALW)	SPEC_ALW, ');
          Sql.Add('  		/*정액수당*/		      SUM(FXMN_ALW + PROF_DENBN)	FXMN_ALW, ');
          Sql.Add('  		/*장기근속수당*/	    SUM(LTERM_ALW)		LTERM_ALW,      ');
          Sql.Add('  		/*가계보조수당*/	    SUM(LVSPRT_ALW)		LVSPRT_ALW,     ');
          Sql.Add('  		/*급식보조비*/		    SUM(MEAL_SPRT_M)	MEAL_SPRT_M,    ');
          Sql.Add('  		/*교통보조비*/		    SUM(TRAF_SPRT_M)	TRAF_SPRT_M,    ');
          Sql.Add('  		/*위험수당*/		      SUM(DNGR_ALW)			DNGR_ALW,       ');
          Sql.Add('  		/*대우수당*/		      SUM(DWOO_ALW)			DWOO_ALW,       ');
          Sql.Add('  		/*휴일근무수당*/	    SUM(HOLI_ALW)			HOLI_ALW,       ');
          Sql.Add('  		/*시간외수당*/		    SUM(OT_ALW)			  OT_ALW,         ');
          Sql.Add('  		/*야근+통야*/		      SUM(NGT_ALW + NNGT_ALW)	NGT_ALW,  ');
          Sql.Add('  		/*시간제OT수당*/	    SUM(PTM_OTPY)			PTM_OTPY,       ');
          Sql.Add('  		/*상여금*/		        SUM(BNS)			    BNS,            ');
          Sql.Add('  		/*특별상여금*/		    SUM(SPC_BNS)			SPC_BNS,        ');
          Sql.Add('  		/*체력단련비*/		    SUM(PTRAIN_MN)		PTRAIN_MN,      ');
          Sql.Add('  		/*정근수당*/		      SUM(ATT_ALW)			ATT_ALW,        ');
          Sql.Add('  		/*성과급*/		        SUM(INCNTIV)			INCNTIV,        ');
          Sql.Add('  		/*연월차수당*/		    SUM(NOREST_ALW)		NOREST_ALW,     ');
          Sql.Add('  		/*명절휴가비*/		    SUM(TVAC_BON)			TVAC_BON,       ');
          Sql.Add('  		/*연구보조비*/		    SUM(RSRCH_ALW)		RSRCH_ALW,     ');
          Sql.Add('  		/*국고교원보조*/	    SUM(NT_TEACH_S)		NT_TEACH_S,    ');
          Sql.Add('  		/*정액교육지원비*/	  SUM(FX_EDU_S)			FX_EDU_S,      ');
          Sql.Add('  		/*교재연구비*/		    SUM(TEXT_RSRCH)		TEXT_RSRCH,    ');
          Sql.Add('  		/*명절근무수당*/	    SUM(TVAC_WKALW)		TVAC_WKALW     ');
          Sql.Add('    FROM GBMOSALT                                  ');
          //Sql.Add('   WHERE PY_DT <= ISNULL(' + '''' + Trim(PY_DT) + ''',PY_DT)     ');
          Sql.Add('   WHERE PY_DT >= ISNULL(' + '''' + Trim(PY_DT) + ''',PY_DT)     ');
          Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''                       ');
          Sql.Add('   GROUP BY ID, SUBSTRING(PY_DT,1,6)               ');
          Sql.Add('   ORDER BY SUBSTRING(PY_DT,1,6) DESC              ');
          //memo1.Text := '';
          //memo1.Text := SQL.Text;
          Open;
     end;
end;

procedure TGB6150S.CDSet2BeforePost(DataSet: TDataSet);
begin
     CDSet2.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet2.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     GBDMS.CDSet_Sysdate.Active := False;
     if CDSet2.State in [DsInsert] then
     begin
        iResult := FAllTableFieldInsertQuery_I(CDSet2,'GBRETDTT');
     end
     else if CDSet2.State in [DsEdit] then
     begin
          iResult := FAllTableFieldUpdateQuery_I(CDSet2,'GBRETDTT');
     end;
     if iResult <> 'OK' then CDSet2.Cancel;
end;

procedure TGB6150S.CDSet1BeforePost(DataSet: TDataSet);
begin
     CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     GBDMS.CDSet_Sysdate.Active := False;
     if CDSet1.State in [DsInsert] then
     begin
        iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBRETMIT');
     end
     else if CDSet1.State in [DsEdit] then
     begin
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GBRETMIT');
     end;
     if iResult <> 'OK' then CDSet1.Cancel;
end;

procedure TGB6150S.CDSet_Comm_Open_Procedure(ID : String);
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

procedure TGB6150S.lb_CommonClick(Sender: TObject);
var
  s_MonyNm, s_sbt_Nm : String;
  i : Integer;
begin
  {급여금액항목 label click시마다 해당항목의 바탕색과
     font색깔이 반전되도록 함}
  s_MonyNm := (Sender as TControl).Hint;
  s_MonyNm := s_MonyNm ;
  s_sbt_Nm := (Sender as TControl).Name;

  DBCtrlGrid1.SetFocus;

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
             TDBEdit(Components[i]).Color := $00CFFEB6;
             TDBEdit(Components[i]).Font.Size := 11;
             TDBEdit(Components[i]).Font.Style := [fsBold,fsUnderline];
          end
          else if (Components[i].Tag = 100) then
          begin
             TDBEdit(Components[i]).Color := $00D3FEF5;
             TDBEdit(Components[i]).Font.Size := 10;
             TDBEdit(Components[i]).Font.Style := [];
          end;
       end;
    //end;
  end;
  DBCtrlGrid1.Refresh;
end;

end.
