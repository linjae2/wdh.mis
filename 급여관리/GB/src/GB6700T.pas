unit GB6700T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBClient, Mask, DBCtrls, ComCtrls, ADODB;

type
  TGB6700S = class(TForm)
    grbx_Basic: TGroupBox;
    Label81: TLabel;
    Label84: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    GroupBox1: TGroupBox;
    Label12: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label32: TLabel;
    Panel1: TPanel;
    Label2: TLabel;
    ed_ID: TEdit;
    Label54: TLabel;
    dtp_DT: TDateTimePicker;
    chk_HYN: TCheckBox;
    Label11: TLabel;
    Panel2: TPanel;
    bbt_Close: TBitBtn;
    bbt_Query: TBitBtn;
    bbt_Process: TBitBtn;
    pn_Nm: TPanel;
    pn_Ssn: TPanel;
    pn_JobNm: TPanel;
    pn_PosrkNm: TPanel;
    pn_Pystep: TPanel;
    pn_CostUntNm: TPanel;
    pn_InHospiDt: TPanel;
    dbed_Mid_Ret: TDBEdit;
    DS1: TDataSource;
    pn_Mon: TPanel;
    pn_Year: TPanel;
    pn_Rate: TPanel;
    pn_Gatax: TPanel;
    pn_Res_Tax: TPanel;
    pn_Avr_Salary: TPanel;
    pn_Ret_Alw: TPanel;
    pn_Hret_Alw: TPanel;
    pn_Ret_Mony: TPanel;
    pn_Ret_Tot: TPanel;
    CDSet1: TADOQuery;
    CDSet1MID_RET_DT: TStringField;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_CloseClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ed_IDChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_ProcessClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6700S: TGB6700S;

implementation

uses mUtils, GBDMT, GASPLHT, gbr_p_04;

{$R *.DFM}

procedure TGB6700S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_DT.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB6700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6700S := nil;
  Action := CaFree;
end;

procedure TGB6700S.bbt_CloseClick(Sender: TObject);
begin
  GB6700S.Close;
end;

procedure TGB6700S.bbt_QueryClick(Sender: TObject);
var
  sDate : String;
begin
  if Length(ed_id.Text) <> 5 then
  begin
    ShowMessage('개인번호를 제대로 입력하여 주십시요!');
    ed_ID.SelectAll;
    ed_ID.SetFocus;
    exit;
  end;

  Try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
       GASPLHS.Show;
       GASPLHS.Refresh;

       sDate := DateToStr2(dtp_DT.DateTime);
       GBDMS.CDSet_Comm_Open_Procedure(Trim(ed_Id.Text));

       if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
       begin
         ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
       end
       else  {급여마스터에 해당 직원이 있을 경우}
       begin
         pn_Nm.Caption        := GBDMS.CDSet_CommNM.Value;
         pn_Ssn.Caption       := Copy(GBDMS.CDSet_CommSSN.Text,1,6) + '-' + Copy(GBDMS.CDSet_CommSSN.Text,7,7);
         pn_JobNm.Caption     := GBDMS.CDSet_CommLu_JikJong.Value;
         pn_PosrkNm.Caption   := GBDMS.CDSet_CommLu_JikGub.Value;
         pn_InHospiDt.Caption := Copy(GBDMS.CDSet_CommIN_HOSPI_DT.Value,1,4) + '-' +
                                 Copy(GBDMS.CDSet_CommIN_HOSPI_DT.Value,5,2) + '-' +
                                 Copy(GBDMS.CDSet_CommIN_HOSPI_DT.Value,7,2);
         pn_Pystep.Caption    := GBDMS.CDSet_CommNEW_PYSTEP.Value;
         pn_CostUntNm.Caption := GBDMS.CDSet_CommLu_CostUntNm.Value;
       end;

       {중간퇴직내역 가져오기}
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                                     |
     //#|      Description     : 중간정산내역테이블을 조회한다.                      |
     //#|      Relational Table: GBRETMIT, GBYRADJT                                  |
     //#+----------------------------------------------------------------------------+
       with CDSet1 do
       begin
          Memo1.text := '';
          Sql.Clear;
          Sql.Add('  SELECT   /*개인번호*/		A.ID	ID,          ');
          Sql.Add('  		/*중간퇴직일자*/	MID_RET_DT,       ');
          Sql.Add('  		/*작업일자*/		ADJMT_DT,         ');
          Sql.Add('  		/*직종코드*/		JOBTYPE_CD,       ');
          Sql.Add('  		/*성명*/			NM,               ');
          Sql.Add('  		/*주민등록번호*/	SSN,              ');
          Sql.Add('  		/*직종구분*/		JOBTYPE1_CD,      ');
          Sql.Add('  		/*직급코드*/		POSRK_CD,         ');
          Sql.Add('  		/*책임회계단위코드*/COST_UNT_CD,      ');
          Sql.Add('  		/*현재직책코드*/	CU_DUTY_CD,       ');
          Sql.Add('  		/*호봉*/			PYSTEP,           ');
          Sql.Add('  		/*입사일자*/		IN_HOSPI_DT,      ');
          Sql.Add('  		/*연락처전화번호*/	TELEPHONE,        ');
          Sql.Add('  		/*주소*/	B.ADDR	ADDR,             ');
          Sql.Add('  		/*퇴직사유*/		RET_RSN,          ');
          Sql.Add('  		/*총근무일수*/		T_WK_DAYS,        ');
          Sql.Add('  		/*퇴직수당*/		RET_ALW,          ');
          Sql.Add('  		/*퇴직소득공제*/	RET_INCM_D,       ');
          Sql.Add('  		/*퇴직소득과세표준*/RET_INCM_T,       ');
          Sql.Add('  		/*평균과세표준*/	AVR_TAXST,        ');
          Sql.Add('  		/*연평균산출세액*/	EXP_WORKAT,       ');
          Sql.Add('  		/*산출세액*/		COMPUT_TAX,       ');
          Sql.Add('  		/*세액공제*/		TAXD,             ');
          Sql.Add('  		/*갑근세*/		GATAX,            ');
          Sql.Add('  		/*주민세*/		RES_TAX,          ');
          Sql.Add('  		/*질병/휴직월수*/	DB_MON_CNT,       ');
          Sql.Add('  		/*파견월수*/		PA_MON_CNT,       ');
          Sql.Add('  		/*누적월수*/		ACCU_MON,         ');
          Sql.Add('  		/*누적년수*/		ACCU_YR,          ');
          Sql.Add('  		/*퇴직금적용율*/	RETMN_APP,        ');
          Sql.Add('  		/*단체퇴직보험금*/	RINSU_MONY,       ');
          Sql.Add('  		/*년월차*/		YMVAC,            ');
          Sql.Add('  		/*평균임금*/		AVR_SALARY,       ');
          Sql.Add('  		/*퇴직금*/		RET_MONY,         ');
          Sql.Add('  		/*상여금별도지급*/	B_OTH_PY,         ');
          Sql.Add('  		/*휴일별도지급*/	HOLI_PY,          ');
          Sql.Add('  		/*시간외별도지급*/	OT_PY,            ');
          Sql.Add('  		/*야간별도지급*/	NGT_PY,           ');
          Sql.Add('  		/*국민연금퇴직전환금본원부담*/	NPEN_BON,  ');
          Sql.Add('  		/*국민연금퇴직전환금파견부담*/	NPEN_PA,   ');
          Sql.Add('  		/*급식비 환입*/	MEAL_SPRT_RET,     ');
          Sql.Add('  		/*교통비 환입*/	TRAF_SPRT_RET,     ');
          Sql.Add('  		/*월차수당 환입*/	NOREST_RET,        ');
          Sql.Add('  		/*의료보험료*/		CAREINS_MN,        ');
          Sql.Add('  		/*급여 환입*/		PY_RET,            ');
          Sql.Add('  		/*세액공제(환입)*/	TAX_RET,           ');
          Sql.Add('  		/*채권압류금*/		CREDIT_ATTMONY,    ');
          Sql.Add('  		/*통상임금*/		NORMAL_SAL,        ');
          Sql.Add('  		/*퇴직금실입금액*/                     ');
          Sql.Add('  		REAL_RET_MN - CREDIT_ATTMONY	REAL_RET_MN, ');
          Sql.Add('  		/*수정일*/		EDIT_DT,               ');
          Sql.Add('  						EDIT_ID                ');
          Sql.Add('   FROM                                               ');
          Sql.Add('  	( /*중간정산내역*/                              ');
          Sql.Add('  	 SELECT * FROM  GBRETMIT                        ');
          Sql.Add('  	  WHERE ID  = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', ID) ) A,          ');
          Sql.Add('  	( /*연말정산 주소*/                             ');
          Sql.Add('  	 SELECT ID,RTRIM(ADDR2)||'' ''|| ');
          Sql.Add('  		RTRIM(ADDR)		ADDR    ');
          Sql.Add('  	  FROM GBYRADJT                                 ');
          Sql.Add('  	  WHERE ID    = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', ID) ) B         ');
          Sql.Add('   WHERE A.ID = B.ID                                  ');
          Memo1.text := Sql.Text;
          Open;
       end;
  finally
          GASPLHS.Hide;
          GASPLHS.Free;
  end;
  ed_Id.SetFocus;
  ed_Id.SelectAll;
end;

procedure TGB6700S.ed_IDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_QueryClick(Sender);
end;

procedure TGB6700S.ed_IDChange(Sender: TObject);
var
  i : SmallInt;
begin
  with GB6700S do
  begin
    for i := 0 to ComponentCount - 1 do
    begin
      if (Components[i] is TPanel) Then
        (Components[i] as TPanel).Caption := '';
    end;
  end;

  CDSet1.Active := False;
end;

procedure TGB6700S.bbt_ProcessClick(Sender: TObject);
var
  arrTot : Array[1..7] of Double;
  i, job : SmallInt;
  rc : Boolean;
  oerrmsg, iadjmt_dt, iid, ihret_yn : String;
  Result_StringList : TStringList;
begin
     Result_StringList := TStringList.Create;
     rc := False;
     Result_StringList.Clear;
     if Length(ed_id.Text) <> 5 then
     begin
          ShowMessage('개인번호를 제대로 입력하여 주십시요!');
          ed_ID.SelectAll;
          ed_ID.SetFocus;
          exit;
     end;

     iadjmt_dt := DateToStr2(dtp_DT.DateTime);  // 계산일자
     iid := ed_ID.Text;
     // 명예퇴직 여부
     if chk_HYN.Checked = True Then
          ihret_yn := 'Y'
     else
          ihret_yn := 'N';
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '퇴직 계산 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          rc := gbr_calc04_proc(   iadjmt_dt    ,     // 계산일자
                                   iid          ,     // 개인번호
                                   s_UserId     ,
                                   ihret_yn     ,
                                   Memo1        ,
                                   Result_StringList );

          {처리결과 보여주기}
          if rc = False then
          begin
               ShowMessage( '퇴직금 계산 Error' );
          end
          else 
          begin
(*             pn_Year.Caption       := FormatFloat('# ',StrToInt(Copy(rc,1,2)));
               pn_Mon.Caption        := FormatFloat('# ',StrToInt(Copy(rc,3,3)));
               pn_Rate.Caption       := FormatFloat('#.0 ',StrToFloat(Copy(rc,6,3)) / 10);
               pn_Gatax.Caption      := FormatFloat('#,### ',StrToFloat(Copy(rc, 9,10)));
               pn_Res_Tax.Caption    := FormatFloat('#,### ',StrToFloat(Copy(rc,19,10)));
               pn_Avr_Salary.Caption := FormatFloat('#,### ',StrToFloat(Copy(rc,29,10)));
               pn_Ret_Alw.Caption    := FormatFloat('#,### ',StrToFloat(Copy(rc,39,10)));
               pn_Hret_Alw.Caption   := FormatFloat('#,### ',StrToFloat(Copy(rc,49,10)));
               pn_Ret_Mony.Caption   := FormatFloat('#,### ',StrToFloat(Copy(rc,59,10)));
               pn_Ret_Tot.Caption    := FormatFloat('#,### ',StrToFloat(Copy(rc,69,10)));   *)
               pn_Year.Caption       := FormatFloat('#',StrToInt(Result_StringList.Strings[0]));
               pn_Mon.Caption        := FormatFloat('#',StrToInt(Result_StringList.Strings[1]));
               pn_Rate.Caption       := FormatFloat('#.0 ',StrToFloat(Result_StringList.Strings[2]));
               pn_Gatax.Caption      := FormatFloat('#,### ',StrToFloat(Result_StringList.Strings[3]));
               pn_Res_Tax.Caption    := FormatFloat('#,### ',StrToFloat(Result_StringList.Strings[4]));
               pn_Avr_Salary.Caption := FormatFloat('#,### ',StrToFloat(Result_StringList.Strings[5]));
               pn_Ret_Alw.Caption    := FormatFloat('#,### ',StrToFloat(Result_StringList.Strings[6]));
               pn_Hret_Alw.Caption   := FormatFloat('#,### ',StrToFloat(Result_StringList.Strings[7]));
               pn_Ret_Mony.Caption   := FormatFloat('#,### ',StrToFloat(Result_StringList.Strings[8]));
               pn_Ret_Tot.Caption    := FormatFloat('#,### ',StrToFloat(Result_StringList.Strings[9]));
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
          Result_StringList.Free;
     end;
end;

procedure TGB6700S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
