unit GB5440T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, DBClient,
  ADODB;

type
  TGB5440S = class(TForm)
    bbt_Query: TBitBtn;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label3: TLabel;
    Label15: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label40: TLabel;
    Label50: TLabel;
    dtp_Adj_Dt: TDateTimePicker;
    Label51: TLabel;
    Label52: TLabel;
    dbed_Now_Py_Sum: TDBEdit;
    dbed_Now_B_Sum: TDBEdit;
    dbed_Ca_Now_Sum: TDBEdit;
    dbed_Rare_D: TDBEdit;
    dbed_Insmony_D: TDBEdit;
    dbed_Woman_D: TDBEdit;
    dbed_Brngup_D: TDBEdit;
    dbed_House_Fund: TDBEdit;
    dbed_Outgo_D: TDBEdit;
    dbed_Medmony_D: TDBEdit;
    dbed_Edumony_D: TDBEdit;
    dbed_Pre_Py_Sum: TDBEdit;
    dbed_Pre_B_Sum: TDBEdit;
    dbed_Ca_Pre_Sum1: TDBEdit;
    Label53: TLabel;
    dbed_Ca_Py_Sum: TDBEdit;
    dbed_Ca_Bns_Sum: TDBEdit;
    dbed_Ca_Sum_Sum: TDBEdit;
    Label54: TLabel;
    dbed_Wkincm_Mn: TDBEdit;
    dbed_Base_D: TDBEdit;
    dbed_Wkincm: TDBEdit;
    dbed_Wkincm_D: TDBEdit;
    dbed_Rold_D: TDBEdit;
    dbed_Hdc_D: TDBEdit;
    dbed_Spse_D: TDBEdit;
    dbed_Family_D: TDBEdit;
    dbed_Sum_St_D: TDBEdit;
    dbed_Gap_In_Mn: TDBEdit;
    dbed_Pen_Svg_D: TDBEdit;
    dbed_Taxst_Mn: TDBEdit;
    dbed_Comput_Tax: TDBEdit;
    dbed_Wk_Tax_D: TDBEdit;
    dbed_Svg_Tax_Dm: TDBEdit;
    dbed_House_Loan: TDBEdit;
    dbed_Fr_Py_Tax: TDBEdit;
    dbed_Stosvg_D: TDBEdit;
    dbed_Tax_D_Sum: TDBEdit;
    Label41: TLabel;
    dbed_Incm_Dcsn: TDBEdit;
    dbed_Dc_Spc_Tax: TDBEdit;
    dbed_Dc_R_Tax: TDBEdit;
    dbed_Pre_Jitax: TDBEdit;
    dbed_Pre_Jstax: TDBEdit;
    dbed_Pre_Jrtax: TDBEdit;
    Label42: TLabel;
    Label43: TLabel;
    dbed_Now_Jitax: TDBEdit;
    dbed_Now_Jstax: TDBEdit;
    dbed_Now_Jrtax: TDBEdit;
    Label44: TLabel;
    dbed_Gap_Jitax: TDBEdit;
    dbed_Gap_Jstax: TDBEdit;
    dbed_Gap_Jrtax: TDBEdit;
    dbed_Oth_Ntax: TDBEdit;
    dbed_Lst_Sal: TDBEdit;
    ed_Id: TEdit;
    Label5: TLabel;
    lb_Id: TLabel;
    ed_Nm: TEdit;
    Label6: TLabel;
    Label11: TLabel;
    bbt_Exit: TBitBtn;
    dbed_SSN: TDBEdit;
    DS1: TDataSource;
    Label45: TLabel;
    dbed_Nm: TDBEdit;
    Label46: TLabel;
    dbed_Pre_Py_Sum1: TDBEdit;
    dbed_Pre_B_Sum2: TDBEdit;
    dbed_Ca_Pre_Sum2: TDBEdit;
    grbx_Human: TGroupBox;
    dbed_A1: TDBEdit;
    dbed_A2: TDBEdit;
    dbed_A3: TDBEdit;
    dbed_A4: TDBEdit;
    dbed_A5: TDBEdit;
    dbed_A6: TDBEdit;
    dbed_A7: TDBEdit;
    GroupBox2: TGroupBox;
    dbed_Gjins_Mony: TDBEdit;
    dbed_Gjcare_Cost: TDBEdit;
    dbed_Gjedu_Cost: TDBEdit;
    dbed_Gjhouse_Fund: TDBEdit;
    dbed_Gjdonat_Mony: TDBEdit;
    dbed_Gjrold_Care: TDBEdit;
    Label10: TLabel;
    Label16: TLabel;
    Label47: TLabel;
    Label48: TLabel;
    Label49: TLabel;
    Label55: TLabel;
    Label56: TLabel;
    Label57: TLabel;
    Label58: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    dbed_Gjprivt_Dona: TDBEdit;
    dbed_Gjall_Dona: TDBEdit;
    dbed_Gjfund_Outgo: TDBEdit;
    dbed_Gjstock_Svg: TDBEdit;
    dbed_Gjnotsld_Hse: TDBEdit;
    dbed_Gjpsn_Pen: TDBEdit;
    dbed_Ca_Medmony: TDBEdit;
    dbed_Ca_Outgo: TDBEdit;
    StatusBar1: TStatusBar;
    Label62: TLabel;
    dbed_Ca_Dc_Tax: TDBEdit;
    dbed_Ca_Pre_Tax: TDBEdit;
    dbed_Ca_Gap_Tax: TDBEdit;
    dbed_Ca_Now_Tax: TDBEdit;
    Label63: TLabel;
    dbed_Credit_D: TDBEdit;
    Label65: TLabel;
    dbed_CreditCard: TDBEdit;
    Label66: TLabel;
    dbed_Credit5: TDBEdit;
    dbed_Ca_Credit: TDBEdit;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1ADDR_ZIP: TStringField;
    CDSet1ADDR2: TStringField;
    CDSet1ADDR: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1SPSE: TStringField;
    CDSet1DTAX_SPRT: TIntegerField;
    CDSet1SPRT: TIntegerField;
    CDSet1ROLD_SPRT: TIntegerField;
    CDSet1CRIPPLE: TIntegerField;
    CDSet1F_HUSEH: TStringField;
    CDSet1BRNGUP: TStringField;
    CDSet1WOMAN_D_CLS: TStringField;
    CDSet1SPARE_1: TFloatField;
    CDSet1SPARE_2: TFloatField;
    CDSet1NOW_PY_SUM: TFloatField;
    CDSet1NOW_B_SUM: TFloatField;
    CDSet1PRE_PY_SUM: TFloatField;
    CDSet1PRE_B_SUM: TFloatField;
    CDSet1PRE_PY_SUM1: TFloatField;
    CDSet1PRE_B_SUM2: TFloatField;
    CDSet1YMVAC_ALW: TFloatField;
    CDSet1ATT_ALW: TFloatField;
    CDSet1OTH_NTAX: TFloatField;
    CDSet1WKINCM: TFloatField;
    CDSet1INSMONY_D: TFloatField;
    CDSet1MEDMONY_D: TFloatField;
    CDSet1EDUMONY_D: TFloatField;
    CDSet1HOUSE_FUND: TFloatField;
    CDSet1WKINCM_D: TFloatField;
    CDSet1OUTGO_D: TFloatField;
    CDSet1SPARE2_D: TFloatField;
    CDSet1WKINCM_MN: TFloatField;
    CDSet1SUM_ST_D: TFloatField;
    CDSet1SPACE: TFloatField;
    CDSet1BASE_D: TFloatField;
    CDSet1SPSE_D: TFloatField;
    CDSet1FAMILY_D: TFloatField;
    CDSet1HDC_D: TFloatField;
    CDSet1SPACE2: TFloatField;
    CDSet1SPACE3: TFloatField;
    CDSet1ROLD_D: TFloatField;
    CDSet1WOMAN_D: TFloatField;
    CDSet1BRNGUP_D: TFloatField;
    CDSet1RARE_D: TFloatField;
    CDSet1PEN_SVG_D: TFloatField;
    CDSet1GAP_IC_MN: TFloatField;
    CDSet1TAXST_MN: TFloatField;
    CDSet1COMPUT_TAX: TFloatField;
    CDSet1FR_PY_TAX: TFloatField;
    CDSet1WK_TAX_D: TFloatField;
    CDSet1SVG_TAX_DM: TFloatField;
    CDSet1HOUSE_LOAN: TFloatField;
    CDSet1FR_WK_D: TFloatField;
    CDSet1STOSVG_D: TFloatField;
    CDSet1TAX_DCNT: TFloatField;
    CDSet1TAX_S1: TFloatField;
    CDSet1TAX_S2: TFloatField;
    CDSet1OTH_TAX_D: TFloatField;
    CDSet1TAX_D_SUM: TFloatField;
    CDSet1INCM_DCSN: TFloatField;
    CDSet1DC_SPC_TAX: TFloatField;
    CDSet1DC_R_TAX: TFloatField;
    CDSet1NOW_JITAX: TFloatField;
    CDSet1NOW_JSTAX: TFloatField;
    CDSet1NOW_JRTAX: TFloatField;
    CDSet1PRE_JITAX: TFloatField;
    CDSet1PRE_JSTAX: TFloatField;
    CDSet1PRE_JRTAX: TFloatField;
    CDSet1GAP_JITAX: TFloatField;
    CDSet1GAP_JSTAX: TFloatField;
    CDSet1GAP_JRTAX: TFloatField;
    CDSet1LST_SAL: TFloatField;
    CDSet1SPARE1: TFloatField;
    CDSet1SPARE2: TFloatField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1Ca_Py_Sum: TFloatField;
    CDSet1Ca_Bns_Sum: TFloatField;
    CDSet1Ca_Now_Sum: TFloatField;
    CDSet1Ca_Pre_Sum1: TFloatField;
    CDSet1Ca_Pre_Sum2: TFloatField;
    CDSet1Ca_Sum_Sum: TFloatField;
    CDSet1GJINS_MONY: TFloatField;
    CDSet1GJCARE_COST: TFloatField;
    CDSet1GJROLD_CARE: TFloatField;
    CDSet1GJEDU_COST: TFloatField;
    CDSet1GJHOUSE_FUND: TFloatField;
    CDSet1GJDONAT_MONY: TFloatField;
    CDSet1GJPRIVT_DONA: TFloatField;
    CDSet1GJALL_DONA: TFloatField;
    CDSet1GJPSN_PEN: TFloatField;
    CDSet1GJFUND_OUTGO: TFloatField;
    CDSet1GJSTOCK_SVG: TFloatField;
    CDSet1GJNOTSLD_HSE: TFloatField;
    CDSet1CREDITCARD: TFloatField;
    CDSet1Ca_Medmony: TFloatField;
    CDSet1Ca_Outgo: TFloatField;
    CDSet1Ca_Dc_Tax: TFloatField;
    CDSet1Ca_Pre_Tax: TFloatField;
    CDSet1Ca_Now_Tax: TFloatField;
    CDSet1Ca_Gap_Tax: TFloatField;
    CDSet1Ca_Credit: TFloatField;
    Memo1: TMemo;
    Label64: TLabel;
    DBEdit1: TDBEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure ed_IdChange(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure ed_NmKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    procedure CDDataSet_CDSet1_Open_Procedure(ADJMT_DT,ID : String);
  public
    { Public declarations }
  end;

var
  GB5440S: TGB5440S;

implementation

uses GBDMT, mUtils, GB1112T, GASPLHT;

{$R *.DFM}

procedure TGB5440S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Adj_Dt.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5440S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5440S := nil;
  Action := caFree;
end;

procedure TGB5440S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5440S.Close;
end;

procedure TGB5440S.bbt_QueryClick(Sender: TObject);
begin
  if length(ed_Id.Text) < 5 then
  begin
    ShowMessage('개인번호 5자리를 정확히 입력하십시요.');
    ed_Id.SetFocus;
    Exit;
  end;

  CDDataSet_CDSet1_Open_Procedure(DateToStr2( dtp_Adj_Dt.Date ),Trim(ed_Id.Text));

  if CDSet1.RecordCount < 1 then
    ShowMessage('해당 자료가 없습니다.');
end;

procedure TGB5440S.ed_IdChange(Sender: TObject);
begin
  {개인번호를 수정하면 ClientDataSet을 close한다.}
  CDSet1.Active := False;
end;

procedure TGB5440S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if  (key = vk_Return) and ( Length(ed_Id.Text) = 5 ) then begin
     bbt_QueryClick(Sender);  {5자리이면서 Enter키를 치면 bbt_Query call}
  end;
end;

procedure TGB5440S.ed_NmKeyPress(Sender: TObject; var Key: Char);
begin
 if (Key = #13) and (Length(Trim(ed_NM.Text)) > 0) then
  begin
    GB1112S := TGB1112S.Create(Self);
    Try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         GB1112S := TGB1112S.Create(Application);
         with GB1112S.CDSetnm do
         begin
               Sql.Clear;
               Sql.Add(' SELECT * FROM GAINSAMT ');
               Sql.Add(' WHERE NM LIKE ' + '''' + Trim(ed_Nm.Text) + '%'' ');
               Open;
         end;
    finally
         GASPLHS.Hide;
         GASPLHS.Free;
    end;

    if GB1112S.CDSetnm.IsEmpty then
    begin
      ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 '+#13+
                  '인사마스터에 없습니다 !');
      GB1112S.Free;
      Exit;
    end;

    // 동명이인이 없고 한명뿐이라면 바로 화면에 띄운다.
    if ( GB1112S.CDSetnm.RecordCount = 1 ) then
    begin
      ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      bbt_QueryClick(Sender);
      GB1112S.Free;
      Exit;
    end;

    //동명이인이 있을 경우 화면을 띄운다
    if GB1112S.ShowModal = mrOk then
    begin
      ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
      ed_Nm.Text := GB1112S.CDSetnmNM.Value;
      bbt_QueryClick(Sender);
    end;
    GB1112S.Free;
  end;
end;

procedure TGB5440S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if CDSet1.Active then
  begin
    { 급여총액합계 14-114 }
    CDSet1Ca_Py_Sum.Value  := ( CDSet1NOW_PY_SUM.Value +
                                CDSet1PRE_PY_SUM.Value +
                                CDSet1PRE_PY_SUM1.Value );
    { 상여총액합계 15-114 }
    CDSet1Ca_Bns_Sum.Value := ( CDSet1NOW_B_SUM.Value +
                                CDSet1PRE_B_SUM.Value +
                                CDSet1PRE_B_SUM2.Value );
    { 현근무지합계 16-111 }
    CDSet1Ca_Now_Sum.Value := ( CDSet1NOW_PY_SUM.Value +
                                CDSet1NOW_B_SUM.Value  );
    { 전근무지1합계 16-112 }
    CDSet1Ca_Pre_Sum1.Value := ( CDSet1PRE_PY_SUM.Value +
                                 CDSet1PRE_B_SUM.Value  );
    { 전근무지2합계 16-113 }
    CDSet1Ca_Pre_Sum2.Value := ( CDSet1PRE_PY_SUM1.Value +
                                 CDSet1PRE_B_SUM2.Value  );
    { 계 - 합계 16-114 }
    CDSet1Ca_Sum_Sum.Value := ( CDSet1Ca_Py_Sum.Value +
                                CDSet1Ca_Bns_Sum.Value  );
    { 의료비 3% }
    CDSet1Ca_Medmony.Value := ( CDSet1WKINCM.Value * 0.03 );
    { 기부금 5% }
    CDSet1Ca_Outgo.Value   := ( CDSet1WKINCM_MN.Value * 0.05 );

    { 계 - 결정세액 }
    CDSet1Ca_Dc_Tax.Value := ( CDSet1Incm_Dcsn.Value  +
                               CDSet1Dc_Spc_Tax.Value +
                               CDSet1Dc_R_Tax.Value   );
    { 계 - 종(전)근무지 기납부세액 }
    CDSet1Ca_Pre_Tax.Value := ( CDSet1Pre_Jitax.Value +
                                CDSet1Pre_Jstax.Value +
                                CDSet1Pre_Jrtax.Value  );
    { 계 - 주(현)근무지 기납부세액 }
    CDSet1Ca_Now_Tax.Value := ( CDSet1Now_Jitax.Value +
                                CDSet1Now_Jstax.Value +
                                CDSet1Now_Jrtax.Value  );
    { 계 - 차감징수세액 }
    CDSet1Ca_Gap_Tax.Value := ( CDSet1Gap_Jitax.Value +
                                CDSet1Gap_Jstax.Value +
                                CDSet1Gap_Jrtax.Value  );
    { 신용카드 10% }
    { 2000년도부터는 dbed_Credit5의 Visible을 False로,
                     dbed_Ca_Credit의 Visible을 True로 변경해야함.}
    CDSet1Ca_Credit.Value  := ( CDSet1WKINCM_MN.Value * 0.1 );
  end;
end;

procedure TGB5440S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_F4 Then
  begin
    {화면 Clear}
    CDSet1.Active := False ;
    ed_ID.Clear;
    ed_ID.SetFocus;
  end
  else if Key = vk_F5 Then
  begin
    {ID입력하는 곳으로}
    ed_ID.SelectAll;
    ed_ID.SetFocus;
  end
  else if (Key = VK_F12) then
  begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
  end;
end;

{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBYRADJT5440                                |
#|      Description     : 년말정산테이블을 조회한다. (GB5440T에서 필요함)     |
#|      AUTHOR          : 모름/수정자 김대현                                  |
#|      Relational Table: GBYRADJT                                            |
#+----------------------------------------------------------------------------+}
procedure TGB5440S.CDDataSet_CDSet1_Open_Procedure(ADJMT_DT,ID : String);
begin
     with CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.Create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('   SELECT     /*개인번호*/                  A.ID             ID          ,  ');
                    Sql.Add('              /*정산일자*/                  A.ADJMT_DT       ADJMT_DT    ,  ');
                    Sql.Add('              /*직종코드*/                  A.JOBTYPE_CD     JOBTYPE_CD  ,  ');
                    Sql.Add('              /*성명*/                      A.NM             NM          ,  ');
                    Sql.Add('              /*주민등록번호*/              A.SSN            SSN         ,  ');
                    Sql.Add('              /*직종구분*/                  A.JOBTYPE1_CD    JOBTYPE1_CD ,  ');
                    Sql.Add('              /*직급코드*/                  A.POSRK_CD       POSRK_CD    ,  ');
                    Sql.Add('              /*최신호봉*/                  A.NEW_PYSTEP     NEW_PYSTEP  ,  ');
                    Sql.Add('              /*구호봉*/                    A.OLD_PYSTEP     OLD_PYSTEP  ,  ');
                    Sql.Add('              /*현재직책코드*/              A.CU_DUTY_CD     CU_DUTY_CD  ,  ');
                    Sql.Add('              /*책임회계단위코드*/          A.COST_UNT_CD    COST_UNT_CD ,  ');
                    Sql.Add('              /*주소우편번호*/              A.ADDR_ZIP       ADDR_ZIP    ,  ');
                    Sql.Add('              /*주소시구동*/                A.ADDR2          ADDR2       ,  ');
                    Sql.Add('              /*주소번지*/                  A.ADDR           ADDR        ,  ');
                    Sql.Add('              /*입사일자*/                  A.IN_HOSPI_DT    IN_HOSPI_DT ,  ');
                    Sql.Add('              /*배우자*/                    A.SPSE           SPSE        ,  ');
                    Sql.Add('              /*세공제부양가족*/            A.DTAX_SPRT      DTAX_SPRT   ,  ');
                    Sql.Add('              /*부양가족*/                  A.SPRT           SPRT        ,  ');
                    Sql.Add('              /*경로부양*/                  A.ROLD_SPRT      ROLD_SPRT   ,  ');
                    Sql.Add('              /*장애자*/                    A.CRIPPLE        CRIPPLE     ,  ');
                    Sql.Add('              /*여자세대주*/                A.F_HUSEH        F_HUSEH     ,  ');
                    Sql.Add('              /*자녀양육*/                  A.BRNGUP         BRNGUP      ,  ');
                    Sql.Add('              /*부녀자공제*/                A.WOMAN_D_CLS    WOMAN_D_CLS ,  ');
                    Sql.Add('              /*예비1*/                     A.SPARE_1        SPARE_1     ,  ');
                    Sql.Add('              /*예비2*/                     A.SPARE_2        SPARE_2     ,  ');
                    Sql.Add('              /*현근무지급여총액*/          A.NOW_PY_SUM     NOW_PY_SUM  ,  ');
                    Sql.Add('              /*현근무지상여총액*/          A.NOW_B_SUM      NOW_B_SUM   ,  ');
                    Sql.Add('              /*전근무지급여총액*/          A.PRE_PY_SUM     PRE_PY_SUM  ,  ');
                    Sql.Add('              /*전근무지상여총액*/          A.PRE_B_SUM      PRE_B_SUM   ,  ');
                    Sql.Add('              /*전근무지급여총액*/          A.PRE_PY_SUM1    PRE_PY_SUM1 ,  ');
                    Sql.Add('              /*전근무지상여총액*/          A.PRE_B_SUM2     PRE_B_SUM2  ,  ');
                    Sql.Add('              /*년월차및휴일수당*/          A.YMVAC_ALW      YMVAC_ALW   ,  ');
                    Sql.Add('              /*정근수당*/                  A.ATT_ALW        ATT_ALW     ,  ');
                    Sql.Add('              /*기타비과세*/                A.OTH_NTAX       OTH_NTAX    ,  ');
                    Sql.Add('              /*근로소득*/                  A.WKINCM         WKINCM      ,  ');
                    Sql.Add('              /*보험료공제액*/              A.INSMONY_D      INSMONY_D   ,  ');
                    Sql.Add('              /*의료비공제액*/              A.MEDMONY_D      MEDMONY_D   ,  ');
                    Sql.Add('              /*교육비공제액*/              A.EDUMONY_D      EDUMONY_D   ,  ');
                    Sql.Add('              /*주택자금*/                  A.HOUSE_FUND     HOUSE_FUND  ,  ');
                    Sql.Add('              /*근로소득공제*/              A.WKINCM_D       WKINCM_D    ,  ');
                    Sql.Add('              /*기부금*/                    A.OUTGO_D        OUTGO_D     ,  ');
                    Sql.Add('              /*경비예비2*/                 A.SPARE2_D       SPARE2_D    ,  ');
                    Sql.Add('              /*근로소득금액*/              A.WKINCM_MN      WKINCM_MN   ,  ');
                    Sql.Add('              /*계표준공제*/                A.SUM_ST_D       SUM_ST_D    ,  ');
                    Sql.Add('              /*공란*/                      A.SPACE          SPACE       ,  ');
                    Sql.Add('              /*기초공제*/                  A.BASE_D         BASE_D      ,  ');
                    Sql.Add('              /*배우자공제*/                A.SPSE_D         SPSE_D      ,  ');
                    Sql.Add('              /*부양가족공제*/              A.FAMILY_D       FAMILY_D    ,  ');
                    Sql.Add('              /*장애자공제*/                A.HDC_D          HDC_D       ,  ');
                    Sql.Add('              /*공란2*/                     A.SPACE2         SPACE2      ,  ');
                    Sql.Add('              /*공란3*/                     A.SPACE3         SPACE3      ,  ');
                    Sql.Add('              /*경로우대공제*/              A.ROLD_D         ROLD_D      ,  ');
                    Sql.Add('              /*부녀자공제*/                A.WOMAN_D        WOMAN_D     ,  ');
                    Sql.Add('              /*자녀양육공제*/              A.BRNGUP_D       BRNGUP_D    ,  ');
                    Sql.Add('              /*소수공제*/                  A.RARE_D         RARE_D      ,  ');
                    Sql.Add('              /*연금저축소득공제*/          A.PEN_SVG_D      PEN_SVG_D   ,  ');
                    Sql.Add('              /*차감소득금액*/              A.GAP_IC_MN      GAP_IC_MN   ,  ');
                    Sql.Add('              /*과세표준금액*/              A.TAXST_MN       TAXST_MN    ,  ');
                    Sql.Add('              /*산출세액*/                  A.COMPUT_TAX     COMPUT_TAX  ,  ');
                    Sql.Add('              /*외국납부세액*/              A.FR_PY_TAX      FR_PY_TAX   ,  ');
                    Sql.Add('              /*근로소득세액공제*/          A.WK_TAX_D       WK_TAX_D    ,  ');
                    Sql.Add('              /*저축세액공제기금*/          A.SVG_TAX_DM     SVG_TAX_DM  ,  ');
                    Sql.Add('              /*주택차입금미분양*/          A.HOUSE_LOAN     HOUSE_LOAN  ,  ');
                    Sql.Add('              /*국외근로소득공제*/          A.FR_WK_D        FR_WK_D     ,  ');
                    Sql.Add('              /*주식저축공제*/              A.STOSVG_D       STOSVG_D    ,  ');
                    Sql.Add('              /*세액감면*/                  A.TAX_DCNT       TAX_DCNT    ,  ');
                    Sql.Add('              /*세액공제예비１*/            A.TAX_S1         TAX_S1      ,  ');
                    Sql.Add('              /*세액공제예비２*/            A.TAX_S2         TAX_S2      ,  ');
                    Sql.Add('              /*기타세액공제*/              A.OTH_TAX_D      OTH_TAX_D   ,  ');
                    Sql.Add('              /*세액공제및감면계*/          A.TAX_D_SUM      TAX_D_SUM   ,  ');
                    Sql.Add('              /*소득결정세액*/              A.INCM_DCSN      INCM_DCSN   ,  ');
                    Sql.Add('              /*결정농어촌특별세*/          A.DC_SPC_TAX     DC_SPC_TAX  ,  ');
                    Sql.Add('              /*결정주민세*/                A.DC_R_TAX       DC_R_TAX    ,  ');
                    Sql.Add('              /*현근무지징수소득세*/        A.NOW_JITAX      NOW_JITAX   ,  ');
                    Sql.Add('              /*현근무지징수농어촌특별세*/  A.NOW_JSTAX      NOW_JSTAX   ,  ');
                    Sql.Add('              /*현근무지징수주민세*/        A.NOW_JRTAX      NOW_JRTAX   ,  ');
                    Sql.Add('              /*전근무지징수소득세*/        A.PRE_JITAX      PRE_JITAX   ,  ');
                    Sql.Add('              /*전근무지징수농어촌특별세*/  A.PRE_JSTAX      PRE_JSTAX   ,  ');
                    Sql.Add('              /*전근무지징수주민세*/        A.PRE_JRTAX      PRE_JRTAX   ,  ');
                    Sql.Add('              /*차감징수소득세*/            A.GAP_JITAX      GAP_JITAX   ,  ');
                    Sql.Add('              /*차감징수농어촌특별세*/      A.GAP_JSTAX      GAP_JSTAX   ,  ');
                    Sql.Add('              /*차감징수주민세*/            A.GAP_JRTAX      GAP_JRTAX   ,  ');
                    Sql.Add('              /*최종월정급여*/              A.LST_SAL        LST_SAL     ,  ');
                    Sql.Add('              /*예비1*/                     A.SPARE1         SPARE1      ,  ');
                    Sql.Add('              /*예비2*/                     A.SPARE2         SPARE2      ,  ');
                    Sql.Add('              /*수정일*/                    A.EDIT_DT        EDIT_DT     ,  ');
                    Sql.Add('                                            A.EDIT_ID        EDIT_ID     ,  ');
                    Sql.Add('              /* 보험료        1  */        B.INS_MONY       GJINS_MONY    ,');
                    Sql.Add('              /* 의료비        2  */        B.CARE_COST      GJCARE_COST   ,');
                    Sql.Add('              /* 경로의료비    3  */        B.ROLD_CARE      GJROLD_CARE   ,');
                    Sql.Add('              /* 교육비        4  */        B.EDU_COST       GJEDU_COST    ,');
                    Sql.Add('              /* 주택자금      5  */        B.HOUSE_FUND     GJHOUSE_FUND  ,');
                    Sql.Add('              /* 기부금        6  */        B.DONAT_MONY     GJDONAT_MONY  ,');
                    Sql.Add('              /* 사립기부금    7  */        B.PRIVT_DONA     GJPRIVT_DONA  ,');      
                    Sql.Add('              /* 전액기부금    8  */        B.ALL_DONA       GJALL_DONA    ,');
                    Sql.Add('              /* 개인연금      9  */        B.PSN_PEN        GJPSN_PEN     ,');      
                    Sql.Add('              /* 기금출연금   10  */        B.FUND_OUTGO     GJFUND_OUTGO  ,');
                    Sql.Add('              /* 주식저축     11  */        B.STOCK_SVG      GJSTOCK_SVG   ,');
                    Sql.Add('              /* 미분양주택   12  */        B.NOTSLD_HSE     GJNOTSLD_HSE  ,');
                    Sql.Add('              /* 신용카드     13  */        B.CREDITCARD     CREDITCARD     ');
                    Sql.Add('     FROM GBYRADJT A, GBYRGJDT B                                            ');
                    Sql.Add('    WHERE A.ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''                      ');
                    Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ID) + ''',A.ID)                     ');
                    Sql.Add('      AND SUBSTRING( A.ADJMT_DT, 1, 4 ) *= B.ADJMT_YR       ');
                    Sql.Add('      AND A.ID *= B.ID                                                      ');
                    Memo1.Text := '';
                    Memo1.Text := Sql.Text;
                    Open;
               end;

          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;
end;


end.
