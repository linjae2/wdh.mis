unit GB54401T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, DBCtrls, Db, DBClient,
  ADODB, AdvCombo, ColCombo, Grids, BaseGrid, AdvGrid, NumEdit;

type
  TGB54401S = class(TForm)
    bbt_Query: TBitBtn;
    Panel1: TPanel;
    GroupBox1: TGroupBox;
    dtp_Adj_Dt: TDateTimePicker;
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
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    ne_sTotmon: TNumEdit;
    ne_sTotbon: TNumEdit;
    ne_sAppbon: TNumEdit;
    ne_total1: TNumEdit;
    Panel4: TPanel;
    ne_sNontot: TNumEdit;
    Panel10: TPanel;
    Panel11: TPanel;
    Panel12: TPanel;
    ne_total2: TNumEdit;
    ne_sIncded: TNumEdit;
    ne_sRinamt: TNumEdit;
    Panel13: TPanel;
    Panel14: TPanel;
    Panel15: TPanel;
    Panel16: TPanel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Panel17: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    ne_sBasded: TNumEdit;
    ne_sSpuamt: TNumEdit;
    ne_sFamded: TNumEdit;
    ne_bonins: TNumEdit;
    ne_sSptype: TNumEdit;
    ne_sByang1: TNumEdit;
    Panel18: TPanel;
    Panel19: TPanel;
    Panel20: TPanel;
    Panel21: TPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label7: TLabel;
    ne_sOldded: TNumEdit;
    ne_sHndded: TNumEdit;
    ne_sWomded: TNumEdit;
    ne_sOldnum: TNumEdit;
    ne_sHndnum: TNumEdit;
    ne_sWomtyp: TNumEdit;
    Panel22: TPanel;
    ne_sRchded: TNumEdit;
    ne_sRchild: TNumEdit;
    Panel23: TPanel;
    ne_sSosded: TNumEdit;
    Panel24: TPanel;
    ne_sPerded: TNumEdit;
    Panel25: TPanel;
    Panel26: TPanel;
    Panel27: TPanel;
    Panel28: TPanel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    ne_sInsded: TNumEdit;
    ne_sMedded: TNumEdit;
    ne_sEduded: TNumEdit;
    Panel29: TPanel;
    ne_sHusded: TNumEdit;
    Panel30: TPanel;
    Panel31: TPanel;
    ne_sGided1: TNumEdit;
    ne_total3: TNumEdit;
    Panel32: TPanel;
    ne_sPyjded: TNumEdit;
    Panel33: TPanel;
    Panel34: TPanel;
    Panel35: TPanel;
    Panel36: TPanel;
    Panel37: TPanel;
    Panel38: TPanel;
    Panel39: TPanel;
    Panel40: TPanel;
    Panel41: TPanel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Panel42: TPanel;
    Panel43: TPanel;
    Panel44: TPanel;
    Panel45: TPanel;
    Panel46: TPanel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Panel47: TPanel;
    Panel48: TPanel;
    Panel49: TPanel;
    Panel50: TPanel;
    Panel51: TPanel;
    Panel52: TPanel;
    Panel53: TPanel;
    ne_sRrincs: TNumEdit;
    ne_sJhtaxd: TNumEdit;
    ne_sSectax: TNumEdit;
    ne_sVenamt: TNumEdit;
    ne_sCarded: TNumEdit;
    ne_11: TNumEdit;
    ne_sStdamt: TNumEdit;
    ne_sOuttax: TNumEdit;
    ne_sSodgam: TNumEdit;
    ne_sJoogam: TNumEdit;
    ne_12: TNumEdit;
    ne_sGamtax: TNumEdit;
    ne_sInctax: TNumEdit;
    ne_13: TNumEdit;
    ne_sHustax: TNumEdit;
    ne_14: TNumEdit;
    ne_sForded: TNumEdit;
    ne_15: TNumEdit;
    ne_sTded03: TNumEdit;
    Panel54: TPanel;
    Panel55: TPanel;
    Panel56: TPanel;
    Panel57: TPanel;
    Panel58: TPanel;
    Panel59: TPanel;
    Panel60: TPanel;
    Panel61: TPanel;
    ne_sRedtax: TNumEdit;
    ne_sBrdtax: TNumEdit;
    ne_sPrrtax: TNumEdit;
    ne_sTrdtax: TNumEdit;
    ne_sRestax: TNumEdit;
    ne_sBrstax: TNumEdit;
    ne_sPrstax: TNumEdit;
    ne_sTrstax: TNumEdit;
    ne_sNontax: TNumEdit;
    ne_sBrntax: TNumEdit;
    ne_sPrntax: TNumEdit;
    ne_sTrntax: TNumEdit;
    ne_total4: TNumEdit;
    ne_total5: TNumEdit;
    ne_total6: TNumEdit;
    ne_total7: TNumEdit;
    Panel62: TPanel;
    Panel2: TPanel;
    AdvStringGrid1: TAdvStringGrid;
    cb_deptcd: TColumnComboBox;
    bbt_Treeview: TBitBtn;
    CDSet2: TADOQuery;
    Memo1: TMemo;
    ne_sTotBmon: TNumEdit;
    ne_sTotBbon: TNumEdit;
    NumEdit3: TNumEdit;
    NumEdit4: TNumEdit;
    NumEdit5: TNumEdit;
    Panel3: TPanel;
    Panel5: TPanel;
    Panel63: TPanel;
    Panel64: TPanel;
    Panel65: TPanel;
    NumEdit1: TNumEdit;
    Panel66: TPanel;
    NumEdit2: TNumEdit;
    Panel67: TPanel;
    NumEdit6: TNumEdit;
    Panel68: TPanel;
    NumEdit7: TNumEdit;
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
    CDSet1SPARE_1: TBCDField;
    CDSet1SPARE_2: TBCDField;
    CDSet1NOW_PY_SUM: TBCDField;
    CDSet1NOW_B_SUM: TBCDField;
    CDSet1PRE_PY_SUM: TBCDField;
    CDSet1PRE_B_SUM: TBCDField;
    CDSet1PRE_PY_SUM1: TBCDField;
    CDSet1PRE_B_SUM2: TBCDField;
    CDSet1YMVAC_ALW: TBCDField;
    CDSet1ATT_ALW: TBCDField;
    CDSet1OTH_NTAX: TBCDField;
    CDSet1WKINCM: TBCDField;
    CDSet1INSMONY_D: TBCDField;
    CDSet1MEDMONY_D: TBCDField;
    CDSet1EDUMONY_D: TBCDField;
    CDSet1HOUSE_FUND: TBCDField;
    CDSet1WKINCM_D: TBCDField;
    CDSet1OUTGO_D: TBCDField;
    CDSet1SPARE2_D: TBCDField;
    CDSet1WKINCM_MN: TBCDField;
    CDSet1SUM_ST_D: TBCDField;
    CDSet1SPACE: TBCDField;
    CDSet1BASE_D: TBCDField;
    CDSet1SPSE_D: TBCDField;
    CDSet1FAMILY_D: TBCDField;
    CDSet1HDC_D: TBCDField;
    CDSet1SPACE2: TBCDField;
    CDSet1SPACE3: TBCDField;
    CDSet1ROLD_D: TBCDField;
    CDSet1WOMAN_D: TBCDField;
    CDSet1BRNGUP_D: TBCDField;
    CDSet1RARE_D: TBCDField;
    CDSet1PEN_SVG_D: TBCDField;
    CDSet1GAP_IC_MN: TBCDField;
    CDSet1TAXST_MN: TBCDField;
    CDSet1COMPUT_TAX: TBCDField;
    CDSet1FR_PY_TAX: TBCDField;
    CDSet1WK_TAX_D: TBCDField;
    CDSet1SVG_TAX_DM: TBCDField;
    CDSet1HOUSE_LOAN: TBCDField;
    CDSet1FR_WK_D: TBCDField;
    CDSet1STOSVG_D: TBCDField;
    CDSet1TAX_DCNT: TBCDField;
    CDSet1TAX_S1: TBCDField;
    CDSet1TAX_S2: TBCDField;
    CDSet1OTH_TAX_D: TBCDField;
    CDSet1TAX_D_SUM: TBCDField;
    CDSet1INCM_DCSN: TBCDField;
    CDSet1DC_SPC_TAX: TBCDField;
    CDSet1DC_R_TAX: TBCDField;
    CDSet1NOW_JITAX: TBCDField;
    CDSet1NOW_JSTAX: TBCDField;
    CDSet1NOW_JRTAX: TBCDField;
    CDSet1PRE_JITAX: TBCDField;
    CDSet1PRE_JSTAX: TBCDField;
    CDSet1PRE_JRTAX: TBCDField;
    CDSet1GAP_JITAX: TBCDField;
    CDSet1GAP_JSTAX: TBCDField;
    CDSet1GAP_JRTAX: TBCDField;
    CDSet1LST_SAL: TBCDField;
    CDSet1SPARE1: TBCDField;
    CDSet1SPARE2: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1GUI_FDT: TStringField;
    CDSet1GUI_TDT: TStringField;
    CDSet1CREDIT_D: TBCDField;
    CDSet1EDU_MONY: TBCDField;
    CDSet1EDUMONY2: TBCDField;
    CDSet1SEDAEJU_YN: TStringField;
    CDSet1BAEUJA_YN: TStringField;
    CDSet1STD_D: TBCDField;
    CDSet1LONG_SAVE_D: TBCDField;
    CDSet1NOW_BB_SUM: TBCDField;
    CDSet1PRE_BB_SUM: TBCDField;
    CDSet1PRE_BB_SUM2: TBCDField;
    CDSet1OUTGO2_D: TBCDField;
    CDSet1UNI_CNT: TIntegerField;
    CDSet1MIDDLE_CNT: TIntegerField;
    CDSet1SMALL_CNT: TIntegerField;
    CDSet1HMV_SUM: TBCDField;
    CDSet1ROLD_SPRT2: TIntegerField;
    CDSet1BROTH_CLS: TStringField;
    CDSet1OFC_TEL: TStringField;
    CDSet1HAND_TEL: TStringField;
    CDSet1HOME_TEL: TStringField;
    CDSet1BF_COMP2: TStringField;
    CDSet1BF_COMP1: TStringField;
    CDSet1BB_TEL: TStringField;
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
    procedure bbt_TreeviewClick(Sender: TObject);
    procedure AdvStringGrid1ClickCell(Sender: TObject; ARow,
      ACol: Integer);
    procedure cb_deptcdChange(Sender: TObject);
  private
    { Private declarations }
    procedure CDDataSet_CDSet1_Open_Procedure(ADJMT_DT,ID : String);
    procedure Open_DataSet_DisPlay_Procedure;
    procedure Clear_Value_Edit;
  public
    { Public declarations }
  end;

var
  GB54401S: TGB54401S;

implementation

uses GBDMT, mUtils, comfunc, GB1112T, GASPLHT, GB5440T;

{$R *.DFM}

procedure TGB54401S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자에 현재일을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Adj_Dt.Date := StrToDate2(Return_Year_Larst_Date(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString));
  GBDMS.CDSet_Sysdate.Active := False;
  With CDSet2 do
  begin
    Sql.Clear;
    Sql.Add('  SELECT DEPT_CD, DEPT_NM FROM  CCDEPART  ');
    Sql.Add('  WHERE GA_YN IS NOT NULL ');
    Sql.Add('  ORDER BY CONVERT(INT,GA_YN),SEQ1 ');
    Open;

    cb_deptcd.ComboItems.Clear;
    First;
    While Not Eof do
    begin
      with cb_deptcd.ComboItems.Add do
      begin
           Strings.Add(Fields[1].AsString);
           Strings.Add(Fields[0].AsString);
      end;
      Next;
    end;
  end;

  cb_deptcd.ItemIndex := cb_deptcd.ComboItems.IndexInColumnOf(1,s_UserDept);

end;

procedure TGB54401S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB54401S := nil;
  Action := caFree;
end;

procedure TGB54401S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB54401S.Close;
end;

procedure TGB54401S.bbt_QueryClick(Sender: TObject);
begin
  if length(ed_Id.Text) < 5 then
  begin
    ShowMessage('개인번호 5자리를 정확히 입력하십시요.');
    ed_Id.SetFocus;
    Exit;
  end;

  CDDataSet_CDSet1_Open_Procedure(DateToStr2( dtp_Adj_Dt.Date ),Trim(ed_Id.Text));
  Clear_Value_Edit;
  Open_DataSet_DisPlay_Procedure;
end;

procedure TGB54401S.ed_IdChange(Sender: TObject);
begin
  {개인번호를 수정하면 ClientDataSet을 close한다.}
  CDSet1.Active := False;
end;

procedure TGB54401S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if  (key = vk_Return) and ( Length(ed_Id.Text) = 5 ) then begin
     bbt_QueryClick(Sender);  {5자리이면서 Enter키를 치면 bbt_Query call}
  end;
end;

procedure TGB54401S.ed_NmKeyPress(Sender: TObject; var Key: Char);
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

procedure TGB54401S.CDSet1CalcFields(DataSet: TDataSet);
begin
(*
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
*)  
end;

procedure TGB54401S.FormKeyDown(Sender: TObject; var Key: Word;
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
procedure TGB54401S.CDDataSet_CDSet1_Open_Procedure(ADJMT_DT,ID : String);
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
(*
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
                    Sql.Add('    SELECT     A.*,B.* FROM GBYRADJT A, GBYRGJDT B                          ');
                    Sql.Add('    WHERE A.ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''                      ');
                    Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ID) + ''',A.ID)                     ');
                    Sql.Add('      AND SUBSTRING( A.ADJMT_DT, 1, 4 ) *= B.ADJMT_YR                       ');
                    Sql.Add('      AND A.ID *= B.ID                                                      ');
*)
                    Sql.Add('    SELECT   *  FROM GBYRADJT    ');
                    Sql.Add('    WHERE ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
                    Sql.Add('      AND ID = ' + '''' + Trim(ID) + '''       ');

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


procedure TGB54401S.bbt_TreeviewClick(Sender: TObject);
var
  nCol,nRow : Integer;
begin
  with CDSet2 do
  begin
    Sql.Clear;
    Sql.Add('SELECT ID,NM FROM GBSALBCT ');
    Sql.Add(' WHERE RET_DT IS  NULL ');
    Sql.Add('  AND COST_UNT_CD = ' + '''' + Trim(cb_deptcd.ColumnItems[cb_deptcd.ItemIndex,1]) + ''' ');
    Open;
    if RecordCount > 0 then
    begin
        For nCol := 0 to AdvStringGrid1.ColCount - 1 do
        begin
          For nRow := 1 TO AdvStringGrid1.RowCount - 1 DO
          begin
            AdvStringGrid1.Cells[nCol,nRow] := '';
          end;
        end;
        First;
        nRow := 1;
        While Not Eof do
        begin
          with AdvStringGrid1 do
          begin
               Cells[0,nRow] := IntToStr(nRow);
               Cells[1,nRow] := Trim(Fields[0].AsString);
               Cells[2,nRow] := Trim(Fields[1].AsString);
          end;
          Inc(nRow);
          AdvStringGrid1.RowCount := nRow;
          Next;
        end;

    end;
  end;
end;



procedure TGB54401S.AdvStringGrid1ClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
  if Trim(AdvStringGrid1.Cells[1,ARow]) <> '' then
  begin
      CDDataSet_CDSet1_Open_Procedure(DateToStr2( dtp_Adj_Dt.Date ),Trim(AdvStringGrid1.Cells[1,ARow]));
      Clear_Value_Edit;
      Open_DataSet_DisPlay_Procedure;
  end;
end;

procedure TGB54401S.Clear_Value_Edit;
begin
      ne_sTotmon.Value := 0;
      ne_sTotbon.Value := 0;
      ne_sTotBmon.Value:= 0;
      ne_sTotBbon.Value:= 0;
      ne_sNontot.Value := 0;
      ne_total2.Value  := 0;
      ne_sIncded.Value := 0;
      ne_sRinamt.Value := 0;
      ne_sBasded.Value := 0;
      ne_sSptype.Value := 0;
      ne_sSpuamt.Value := 0;
      ne_sByang1.Value := 0;
      ne_sFamded.Value := 0;
      ne_sHndnum.Value := 0;
      ne_sWomtyp.Value := 0;
      ne_sOldnum.Value := 0;
      ne_sOldded.Value := 0;
      ne_sRchild.Value := 0;
      ne_sRchded.Value := 0;
      ne_sSosded.Value := 0;
      ne_sPerded.Value := 0;
      ne_sInsded.Value := 0;
      ne_sMedded.Value := 0;
      ne_sEduded.Value := 0;
      ne_sHusded.Value := 0;
      ne_sGided1.Value := 0;
      ne_total3.Value  := 0;
      ne_sPyjded.Value := 0;
      ne_sRrincs.Value := 0;
      ne_sJhtaxd.Value := 0;
      ne_sSectax.Value := 0;
      ne_sVenamt.Value := 0;
      ne_sCarded.Value := 0;
      ne_11.Value      := 0;
      ne_sStdamt.Value := 0;
      ne_sOuttax.Value := 0;
      ne_sGamtax.Value := 0;
      ne_sInctax.Value := 0;
      ne_13.Value      := 0;
      ne_sHustax.Value := 0;
      ne_14.Value      := 0;
      ne_sForded.Value := 0;
      ne_sRedtax.Value := 0;
      ne_sRestax.Value := 0;
      ne_sNontax.Value := 0;
      ne_sRedtax.Value := 0;
      ne_sBrstax.Value := 0;
      ne_sBrntax.Value := 0;
      ne_sRedtax.Value := 0;
      ne_sBrstax.Value := 0;
      ne_sBrntax.Value := 0;
      ne_sTrdtax.Value := 0;
      ne_sTrstax.Value := 0;
      ne_sTrntax.Value := 0;
      ne_sHndded.Value := 0;
      ne_sWomded.Value := 0;
      ne_total1.Value := 0;
      NumEdit4.Value := 0;
      NumEdit2.Value := 0;
end;


procedure TGB54401S.Open_DataSet_DisPlay_Procedure;
begin
    With CDSet1 do
    begin
      if Trim(Fields[0].AsString) = '' then exit;
      ed_Id.Text := FieldByName('ID').AsString;
      ne_bonins.Value := 1;
      ne_sTotmon.Value := FieldByName('NOW_PY_SUM').AsFloat;
      ne_sTotbon.Value := FieldByName('NOW_B_SUM').AsFloat;

      ne_sTotBmon.Value := FieldByName('PRE_PY_SUM').AsFloat +
                           FieldByName('PRE_PY_SUM1').AsFloat;  //종전
      ne_sTotBbon.Value := FieldByName('PRE_B_SUM').AsFloat +
                           FieldByName('PRE_B_SUM2').AsFloat;   //종전
      //NumEdit5.Value    := FieldByName('NEEDMNY2').AsFloat;   //종전  비과세
      ne_sAppbon.Value := FieldByName('NOW_BB_SUM').AsFloat;   //종전
      NumEdit3.Value   := FieldByName('PRE_BB_SUM').AsFloat;   //종전
      ne_sNontot.Value := FieldByName('OTH_NTAX').AsFloat;

      NumEdit2.Value   :=  NumEdit1.Value +  NumEdit5.Value +  ne_sNontot.Value;

      ne_total2.Value  := FieldByName('WKINCM').AsFloat;  //총급여
      ne_sIncded.Value := FieldByName('WKINCM_D').AsFloat;
      ne_sRinamt.Value := FieldByName('WKINCM_MN').AsFloat;
      ne_sBasded.Value := FieldByName('BASE_D').AsFloat;
      ne_sSptype.Value := StrToIntDef(FieldByName('SPSE').AsString,0);
      ne_sSpuamt.Value := FieldByName('SPSE_D').AsFloat;
      //ne_sByang1.Value := FieldByName('SPRT').AsFloat;
      ne_sByang1.Value := FieldByName('DTAX_SPRT').AsFloat;
      ne_sFamded.Value := FieldByName('FAMILY_D').AsFloat;
      ne_sHndded.Value := FieldByName('HDC_D').AsFloat;     //장애자
      ne_sHndnum.Value := FieldByName('CRIPPLE').AsFloat;     //장애자
      ne_sWomtyp.Value := StrToIntDef(FieldByName('F_HUSEH').AsString,0); //부녀자
      ne_sWomded.Value := FieldByName('WOMAN_D').AsFloat; //부녀자
      ne_sOldnum.Value := (FieldByName('ROLD_SPRT').AsFloat + FieldByName('ROLD_SPRT2').AsFloat);  //경로우대
      ne_sOldded.Value := FieldByName('ROLD_D').AsFloat;     //경로우대
      ne_sRchild.Value := StrToIntDef(FieldByName('BRNGUP').AsString,0);     //자녀양육
      ne_sRchded.Value := FieldByName('BRNGUP_D').AsFloat;
      ne_sSosded.Value := FieldByName('RARE_D').AsFloat;   //소수
      ne_sPerded.Value := FieldByName('SPACE').AsFloat;   //연금보험료
      ne_sInsded.Value := FieldByName('INSMONY_D').AsFloat;   //보험료
      ne_sMedded.Value := FieldByName('MEDMONY_D').AsFloat;  //의료비
      ne_sEduded.Value := FieldByName('EDUMONY_D').AsFloat;  //교육비
      ne_sHusded.Value := FieldByName('HOUSE_FUND').AsFloat;  //주택자금
      ne_sGided1.Value := FieldByName('OUTGO_D').AsFloat;  //기부금
      ne_total3.Value  := FieldByName('SUM_ST_D').AsFloat;    //계
      ne_sPyjded.Value := FieldByName('STD_D').AsFloat;  //표준
      ne_sRrincs.Value := FieldByName('GAP_IC_MN').AsFloat;  //차감소득
      ne_sJhtaxd.Value := FieldByName('PEN_SVG_D').AsFloat;  //개인연금
      ne_sSectax.Value := FieldByName('SPACE3').AsFloat;  //연금저축
      ne_sVenamt.Value := FieldByName('SPACE2').AsFloat;  //투자조합
      ne_sCarded.Value := FieldByName('CREDIT_D').AsFloat;  //신용카드
      ne_11.Value      := FieldByName('STOSVG_D').AsFloat;  //우리사주
      ne_sStdamt.Value := FieldByName('TAXST_MN').AsFloat;  //종합소득과세
      ne_sOuttax.Value := FieldByName('COMPUT_TAX').AsFloat;  //산출세액
      ne_sGamtax.Value := FieldByName('TAX_DCNT').AsFloat;  //감면세액
      ne_sInctax.Value := FieldByName('WK_TAX_D').AsFloat;  //근로소득세액
      ne_13.Value      := FieldByName('SVG_TAX_DM').AsFloat;  //납세조합세액
      ne_sHustax.Value := FieldByName('HOUSE_LOAN').AsFloat;  //주택차입금세액
      NumEdit7.Value   := FieldByName('OUTGO2_D').AsFloat;  //정치자금세액공제
      //ne_14.Value := FieldByName('HOUSE_LOAN').AsFloat;  //장기증권
      ne_14.Value := 0;
      ne_sForded.Value := FieldByName('FR_WK_D').AsFloat;  //외국인납부세액
      ne_sRedtax.Value := FieldByName('INCM_DCSN').AsFloat;  //결정세액 소득세
      ne_sRestax.Value := FieldByName('DC_R_TAX').AsFloat;  //결정세액 주민세
      ne_sNontax.Value := FieldByName('DC_SPC_TAX').AsFloat;  //결정세액 농특세
      ne_sBrdtax.Value := FieldByName('PRE_JITAX').AsFloat;  //종전세액 소득세
      ne_sBrstax.Value := FieldByName('PRE_JRTAX').AsFloat;  //종전세액 주민세
      ne_sBrntax.Value := FieldByName('PRE_JSTAX').AsFloat;  //종전세액 농특세
      ne_sPrrtax.Value := FieldByName('NOW_JITAX').AsFloat;  //현세액 소득세
      ne_sPrstax.Value := FieldByName('NOW_JRTAX').AsFloat;  //현세액 주민세
      ne_sPrntax.Value := FieldByName('NOW_JSTAX').AsFloat;  //현세액 농특세
      ne_sTrdtax.Value := FieldByName('GAP_JITAX').AsFloat;  //차감징수세액 소득세
      ne_sTrstax.Value := FieldByName('GAP_JRTAX').AsFloat;  //차감징수세액 주민세
      ne_sTrntax.Value := FieldByName('GAP_JSTAX').AsFloat;  //차감징수세액 농특세
      NumEdit6.Value   := FieldByName('HMV_SUM').AsFloat;    //혼인,이사,...
      ne_total1.Value  := ( FieldByName('NOW_PY_SUM').AsInteger +
                            FieldByName('TAX_S2').AsInteger +
                            FieldByName('NOW_B_SUM').AsInteger);
      NumEdit4.Value   := ( FieldByName('PRE_PY_SUM').AsInteger +
                            FieldByName('TAX_S1').AsInteger +
                            FieldByName('PRE_B_SUM').AsInteger);

      ne_sTded03.Value   := FieldByName('TAX_D_SUM').AsInteger ;   //세액공제계
      ne_total4.Value  :=  FieldByName('INCM_DCSN').AsFloat  +
                           FieldByName('DC_R_TAX').AsFloat   +
                           FieldByName('DC_SPC_TAX').AsFloat ;

      ne_total5.Value  :=  FieldByName('PRE_JITAX').AsFloat  +
                           FieldByName('PRE_JRTAX').AsFloat  +
                           FieldByName('PRE_JSTAX').AsFloat  ;

      ne_total6.Value  :=  FieldByName('NOW_JITAX').AsFloat  +
                           FieldByName('NOW_JRTAX').AsFloat  +
                           FieldByName('NOW_JSTAX').AsFloat  ;

      ne_total7.Value  :=  FieldByName('GAP_JITAX').AsFloat  +
                           FieldByName('GAP_JRTAX').AsFloat  +
                           FieldByName('GAP_JSTAX').AsFloat  ;
    end;

end;



procedure TGB54401S.cb_deptcdChange(Sender: TObject);
begin
  bbt_TreeviewClick(NIL);
end;

end.
