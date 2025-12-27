unit GB4000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, Spin, Db, Grids, DBGridEH, ADODB;

type
  TGB4000S = class(TForm)
    bbt_Exit: TBitBtn;
    rg_WorkSel: TRadioGroup;
    Panel1: TPanel;
    gbx_Money: TGroupBox;
    Label1: TLabel;
    gbx_Print: TGroupBox;
    Label4: TLabel;
    sped_Year2: TSpinEdit;
    bbt_Act: TBitBtn;
    gbx_1200B: TGroupBox;
    Label8: TLabel;
    Label9: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_Cost_Unt_CD: TCheckBox;
    cbx_New_Pystep: TCheckBox;
    pn_Seq4: TPanel;
    bbt_Preview: TBitBtn;
    bbt_1200R: TBitBtn;
    bbt_Cancel: TBitBtn;
    DBGEH_CNT: TDBGridEH;
    DS1: TDataSource;
    sped_Year1: TSpinEdit;
    sped_MonFrom: TSpinEdit;
    sped_MonTo: TSpinEdit;
    Label2: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    rg_Jobtype1: TRadioGroup;
    GroupBox1: TGroupBox;
    pn_1: TPanel;
    pn_2: TPanel;
    pn_3: TPanel;
    pn_4: TPanel;
    pn_5: TPanel;
    Label10: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    CDSet1: TADOQuery;
    CDSet1Lu_JobNm: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1CNT_TOT: TIntegerField;
    CDSet1CNT_M: TIntegerField;
    CDSet1CNT_F: TIntegerField;
    ADOQuery1: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure rg_WorkSelClick(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    gJobtype,Index_String : String;
  public
    { Public declarations }
  end;

var
  GB4000S: TGB4000S;

implementation

uses GBDMT,mUtils,PCLASS1, GB4000B, GASPLHT;

{$R *.DFM}

procedure TGB4000S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year1.Value:= StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
     sped_Year2.Value:= StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     Index_String := '';
end;

procedure TGB4000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB4000S := nil;
  Action := caFree;
end;

procedure TGB4000S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB4000S.Close;
end;

procedure TGB4000S.rg_WorkSelClick(Sender: TObject);
begin
  if rg_WorkSel.ItemIndex = 0 then
  begin
    gbx_Money.Visible := True;
    gbx_Print.Visible := False;
  end
  else
  begin
    gbx_Money.Visible := False;
    gbx_Print.Visible := True;
  end;
end;

procedure TGB4000S.bbt_ActClick(Sender: TObject);
var
  arrTot : Array[1..5] of Integer;
  i, job : SmallInt;
  sYMFrom, sYMTo:string;
  gJobtype : String;
  iResult : Integer;
begin
  if MessageDlg('처리직종 : ' + rg_Jobtype1.Items[rg_Jobtype1.itemindex] + #13 +
                '처리기간 : ' + sped_Year1.Text + '년 ' + sped_MonFrom.Text + '월 ~ ' +
                                                          sped_MonTo.Text + '월' + #13 + #13 +
                '누적처리를 하시겠습니까?',mtConfirmation,[mbYes, mbNo],0) = mrNo Then
    exit;



     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 누적 처리중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          DBGEH_CNT.DataSource := nil;

          pn_1.Caption := '0';
          pn_2.Caption := '0';
          pn_3.Caption := '0';
          pn_4.Caption := '0';
          pn_5.Caption := '0';

          sYMFrom := YmToYmm(sped_Year1.Text, sped_MonFrom.Text);
          sYMTo   := YmToYmm(sped_Year1.Text, sped_MonTo.Text);

          {직종판단함수 Call - mUtils}
          gJobtype := JobType1Check(rg_JobType1.ItemIndex);

            {Insert되는 자료의 정보(Count)}
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        : gba_sel_GBYSALTT_insert                             |
          //#|      Description     : 년별급여집계테이블에 추가된 내역 조회               |
          //#|      AUTHOR          : 김대현                                              |
          //#|      Relational Table: GBYSALTT                                            |
          //#+----------------------------------------------------------------------------+
               with CDSet1 do
               begin
                    Try
                         memo1.Text := '';
                         Sql.Clear;
                         Sql.Add('  SELECT    JOBTYPE1_CD                             /*직종구분*/            JOBTYPE1_CD, ');
                         Sql.Add('            JOBTYPE_CD                              /*직종코드*/            JOBTYPE_CD,  ');
                         Sql.Add('            SUM(1)                                  /*직종별인원*/          CNT_TOT,     ');
                         Sql.Add('            SUM(CASE SUBSTRING(SSN,7,1) WHEN ''1'' THEN 1 ELSE 0 END)/*남자인원수*/ CNT_M,   ');
                         Sql.Add('            SUM(CASE SUBSTRING(SSN,7,1) WHEN ''2'' THEN 1 ELSE 0 END)/*여자인원수*/ CNT_F    ');
                         Sql.Add('    FROM                                                                                 ');
                         Sql.Add('          (/*개인 정보 가져오기*/                                                        ');
                         Sql.Add('           SELECT                                                                        ');
                         Sql.Add('                  A.ID                                    ID,             /*개인번호*/   ');
                         Sql.Add('                  A.SSN                                   SSN,            /*주민번호*/   ');
                         Sql.Add('                  MIN(A.JOBTYPE1_CD)                      JOBTYPE1_CD,    /*직종구분*/   ');
                         Sql.Add('                  MIN(A.JOBTYPE_CD)                       JOBTYPE_CD      /*직종코드*/   ');
                         Sql.Add('            FROM GBMOSALT A,                                                             ');
                         Sql.Add('                  (/*조회일자중 최신의 급여 일자 가져오기*/                              ');
                         Sql.Add('                  SELECT                  ID,                                            ');
                         Sql.Add('                          MAX(PY_DT)      PY_DT                                          ');
                         Sql.Add('                    FROM GBMOSALT                                                        ');
                         Sql.Add('                   WHERE PY_DT BETWEEN ' + '''' + sYMFrom + '01' + ''' AND ' + '''' + sYMTo + '31' + '''  ');
                         Sql.Add('                     AND JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + gJobtype + ''')),JOBTYPE1_CD)     ');
                         Sql.Add('                   GROUP BY ID) B                                                        ');
                         Sql.Add('           WHERE A.PY_DT       = B.PY_DT                                                 ');
                         Sql.Add('             AND A.ID          = B.ID                                                    ');
                         Sql.Add('             AND A.JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + gJobtype + ''')),A.JOBTYPE1_CD)         ');
                         Sql.Add('           GROUP BY A.ID, A.SSN ) A                                                      ');
                         Sql.Add('  GROUP BY JOBTYPE1_CD, JOBTYPE_CD                                                       ');
                         memo1.Text := Sql.Text;
                         Open;
                    Finally
                    end;
               end;

               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('처리할 자료가 없습니다.');
                    Exit;
               end;
               Application.ProcessMessages;

               {해당 년도의 기존 자료 삭제}
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        : gba_del_GBYSALTT                                    |
          //#|      Description     : 년별급여집계테이블을 삭제한다.                      |
          //#|      AUTHOR          : 김대현                                              |
          //#|      Relational Table: GBYSALTT                                            |
          //#+----------------------------------------------------------------------------+
               //rv := gba_del_gbysaltt(Copy(sYMFrom,1,4), gJobtype);
               iResult := FGBYSALTT_D1(Copy(sYMFrom,1,4), gJobtype);
               {조건에 해당하는 자료 추가}
          //#+----------------------------------------------------------------------------+
          //#|      RPC Name        :                                     |
          //#|      Description     : 년별급여집계테이블에 추가한다.                      |
          //#|      AUTHOR          : 김대현                                              |
          //#|      Relational Table: GBYSALTT                                            |
          //#+----------------------------------------------------------------------------+
               with ADOQuery1 do
               begin
                    Try
                         memo1.Text := '';
                         Sql.Clear;
                         Sql.Add('  INSERT INTO GBYSALTT       ');
                         Sql.Add('(PY_YR,                      ');
                         Sql.Add('ID,                          ');
                         Sql.Add('JOBTYPE1_CD,                 ');
                         Sql.Add('JOBTYPE_CD,                  ');
                         Sql.Add('POSRK_CD,                    ');
                         Sql.Add('NEW_PYSTEP,                  ');
                         Sql.Add('CU_DUTY_CD,                  ');
                         Sql.Add('COST_UNT_CD,                 ');
                         Sql.Add('IN_HOSPI_DT,                 ');
                         Sql.Add('PYMT_HUND,                   ');
                         Sql.Add('PYMT_BON,                    ');
                         Sql.Add('DUTY_ALW,                    ');
                         Sql.Add('JOB_ALW,                     ');
                         Sql.Add('TRT_ALW,                     ');
                         Sql.Add('PRTRT_ALW,                   ');
                         Sql.Add('TECH_ALW,                    ');
                         Sql.Add('MNTR_ALW,                    ');
                         Sql.Add('SPEC_ALW,                    ');
                         Sql.Add('AUDT_ALW,                    ');
                         Sql.Add('SEC_ALW,                     ');
                         Sql.Add('LDR_ALW,                     ');
                         Sql.Add('FXMN_ALW,                    ');
                         Sql.Add('LTERM_ALW,                   ');
                         Sql.Add('LVSPRT_ALW,                  ');
                         Sql.Add('MEAL_SPRT_M,                 ');
                         Sql.Add('TRAF_SPRT_M,                 ');
                         Sql.Add('FAMLY_ALW,                   ');
                         Sql.Add('DNGR_ALW,                    ');
                         Sql.Add('DWOO_ALW,                    ');
                         Sql.Add('OTH1_ALW,                    ');
                         Sql.Add('OTH2_ALW,                    ');
                         Sql.Add('OTH3_ALW,                    ');
                         Sql.Add('OTHER_PY1,                   ');
                         Sql.Add('OTHER_PY2,                   ');
                         Sql.Add('TEEN_FEE,                    ');
                         Sql.Add('UNIV_SPRT,                   ');
                         Sql.Add('PRMT_ALW,                    ');
                         Sql.Add('HOLI_ALW,                    ');
                         Sql.Add('OT_ALW,                      ');
                         Sql.Add('NGT_ALW,                     ');
                         Sql.Add('NNGT_ALW,                    ');
                         Sql.Add('PTM_PTMPY,                   ');
                         Sql.Add('PTM_OTPY,                    ');
                         Sql.Add('BNS,                         ');
                         Sql.Add('SPC_BNS,                     ');
                         Sql.Add('PTRAIN_MN,                   ');
                         Sql.Add('ATT_ALW,                     ');
                         Sql.Add('INCNTIV,                     ');
                         Sql.Add('NOREST_ALW,                  ');
                         Sql.Add('PY_GATAX,                    ');
                         Sql.Add('PY_TAX_D,                    ');
                         Sql.Add('PY_FUND_MN,                  ');
                         Sql.Add('PY_GATAX_C,                  ');
                         Sql.Add('PY_RES_TAX,                  ');
                         Sql.Add('BNS_GATAX,                   ');
                         Sql.Add('BNS_TAX_D,                   ');
                         Sql.Add('BNS_FUND_MN,                 ');
                         Sql.Add('BNS_GATAX_C,                 ');
                         Sql.Add('BNS_RES_TAX,                 ');
                         Sql.Add('JAEH_SVG,                    ');
                         Sql.Add('WKER_SVG,                    ');
                         Sql.Add('RURAL_TAX,                   ');
                         Sql.Add('EXEMPT,                      ');
                         Sql.Add('TEACH_MN,                    ');
                         Sql.Add('TEACH_LND,                   ');
                         Sql.Add('NPEN_MONY,                   ');
                         Sql.Add('CAREINS_MN,                  ');
                         Sql.Add('VILBNK_RPY,                  ');
                         Sql.Add('UNFEE_DED,                   ');
                         Sql.Add('DON_DED,                     ');
                         Sql.Add('LFUND_DED,                   ');
                         Sql.Add('ASCN_DED,                    ');
                         Sql.Add('HAMSU_DED,                   ');
                         Sql.Add('PARKI_DED,                   ');
                         Sql.Add('BNKLN_DED,                   ');
                         Sql.Add('DONAT_MONY,                  ');
                         Sql.Add('OTH_TENNIS,                  ');
                         Sql.Add('OTH_DR,                      ');
                         Sql.Add('OTH_INLAB,                   ');
                         Sql.Add('OTH_D_MN1,                   ');
                         Sql.Add('OTH_D_MN2,                   ');
                         Sql.Add('DEPOSIT,                     ');
                         Sql.Add('BOOK_MAGA,                   ');
                         Sql.Add('EMP_INS,                     ');
                         Sql.Add('INDI_INS,                    ');
                         Sql.Add('D_MONY_SUM,                  ');
                         Sql.Add('PY_T_SUM,                    ');
                         Sql.Add('NETINCOM,                    ');
                         Sql.Add('CREDIT_FS,                   ');
                         Sql.Add('ONWTCH_MN,                   ');
                         Sql.Add('TVAC_BON,                    ');
                         Sql.Add('RSRCH_ALW,                   ');
                         Sql.Add('NT_TEACH_S,                  ');
                         Sql.Add('FX_EDU_S,                    ');
                         Sql.Add('TEXT_RSRCH,                  ');
                         Sql.Add('PROF_RSRCH,                  ');
                         Sql.Add('PROF_DENBN,                  ');
                         Sql.Add('TVAC_WKALW,                  ');
                         Sql.Add('SP_C_ALW,                    ');
                         Sql.Add('SP_P_ALW,                    ');
                         Sql.Add('SP_E_ALW,                    ');
                         Sql.Add('NORMAL_SAL,                  ');
                         Sql.Add('EDIT_DT,                     ');
                         Sql.Add('EDIT_ID,                     ');
                         Sql.Add('DCNT_MONY,                   ');
                         Sql.Add('LECT_MONY,                   ');
                         Sql.Add('UNFEE_MN,                    ');
                         Sql.Add('COO_TRT_ALW,                 ');
                         Sql.Add('CON_TRT_ALW,                 ');
                         Sql.Add('HEALTH_ALW,     	            ');
                         Sql.Add('EM_DANG_ALW,                 ');
                         Sql.Add('RETCOM_ALW,                  ');
                         Sql.Add('TRT_SPRT_ALW,                ');
                         Sql.Add('RETCOM_D_MN)                  ');
                         Sql.Add('          SELECT                                                                         ');
                         Sql.Add('                  A.PY_YR                         PY_YR,                  /*급여년도*/   ');
                         Sql.Add('                  A.ID                            ID,                     /*개인번호*/   ');
                         Sql.Add('                  A.JOBTYPE1_CD                   JOBTYPE1_CD,            /* 직종구분 */ ');
                         Sql.Add('                  A.JOBTYPE_CD                    JOBTYPE_CD,             /* 직종코드 */ ');
                         Sql.Add('                  A.POSRK_CD                      POSRK_CD,               /* 직급코드 */ ');
                         Sql.Add('                  A.NEW_PYSTEP                    NEW_PYSTEP,             /* 호봉코드 */ ');
                         Sql.Add('                  A.CU_DUTY_CD                    CU_DUTY_CD,             /* 직책코드 */ ');
                         Sql.Add('                  A.COST_UNT_CD                   COST_UNT_CD,            /* 회계단위 */ ');
                         Sql.Add('                  A.IN_HOSPI_DT                   IN_HOSPI_DT,            /* 입사일자 */ ');
                         Sql.Add('                  B.PYMT_HUND                     PYMT_HUND,              /*본봉100%*/   ');
                         Sql.Add('                  B.PYMT_BON                      PYMT_BON,               /*본봉*/       ');
                         Sql.Add('                  B.DUTY_ALW                      DUTY_ALW,               /*직책수당*/   ');
                         Sql.Add('                  B.JOB_ALW                       JOB_ALW,                /*직무수당*/   ');
                         Sql.Add('                  B.TRT_ALW                       TRT_ALW,                /*진료수당*/   ');
                         Sql.Add('                  B.PRTRT_ALW                     PRTRT_ALW,              /*지정진료수당*/');
                         Sql.Add('                  B.TECH_ALW                      TECH_ALW,               /*기술수당*/    ');
                         Sql.Add('                  B.MNTR_ALW                      MNTR_ALW,               /*출납수당*/    ');
                         Sql.Add('                  B.SPEC_ALW                      SPEC_ALW,               /*별정수당*/    ');
                         Sql.Add('                  B.AUDT_ALW                      AUDT_ALW,               /*감사수당*/    ');
                         Sql.Add('                  B.SEC_ALW                       SEC_ALW,                /*비서수당*/    ');
                         Sql.Add('                  B.LDR_ALW                       LDR_ALW,                /*반장수당*/    ');
                         Sql.Add('                  B.FXMN_ALW                      FXMN_ALW,               /*정액수당*/    ');
                         Sql.Add('                  B.LTERM_ALW                     LTERM_ALW,              /*장기근속수당*/');
                         Sql.Add('                  B.LVSPRT_ALW                    LVSPRT_ALW,             /*가계보조수당*/');
                         Sql.Add('                  B.MEAL_SPRT_M                   MEAL_SPRT_M,            /*급식보조비*/  ');
                         Sql.Add('                  B.TRAF_SPRT_M                   TRAF_SPRT_M,            /*교통보조비*/  ');
                         Sql.Add('                  B.FAMLY_ALW                     FAMLY_ALW,              /*가족수당*/    ');
                         Sql.Add('                  B.DNGR_ALW                      DNGR_ALW,               /*위험수당*/    ');
                         Sql.Add('                  B.DWOO_ALW                      DWOO_ALW,               /*대우수당*/    ');
                         Sql.Add('                  B.OTH1_ALW                      OTH1_ALW,               /*기타수당1*/   ');
                         Sql.Add('                  B.OTH2_ALW                      OTH2_ALW,               /*기타수당2*/   ');
                         Sql.Add('                  B.OTH3_ALW                      OTH3_ALW,               /*기타수당3*/   ');
                         Sql.Add('                  B.OTHER_PY1                     OTHER_PY1,              /*기타지급1*/   ');
                         Sql.Add('                  B.OTHER_PY2                     OTHER_PY2,              /*기타지급2*/   ');
                         Sql.Add('                  B.TEEN_FEE                      TEEN_FEE,               /*중고학자금*/  ');
                         Sql.Add('                  B.UNIV_SPRT                     UNIV_SPRT,              /*대학학비보조*/');
                         Sql.Add('                  B.PRMT_ALW                      PRMT_ALW,               /*업무보조비*/  ');
                         Sql.Add('                  B.HOLI_ALW                      HOLI_ALW,               /*휴일근무수당*/');
                         Sql.Add('                  B.OT_ALW                        OT_ALW,                 /*시간외수당*/  ');
                         Sql.Add('                  B.NGT_ALW                       NGT_ALW,                /*야간근무수당*/');
                         Sql.Add('                  B.NNGT_ALW                      NNGT_ALW,               /*통상야근수당*/');
                         Sql.Add('                  B.PTM_PTMPY                     PTM_PTMPY,              /*시간제시간급*/');
                         Sql.Add('                  B.PTM_OTPY                      PTM_OTPY,               /*시간제ＯＴ수당*/');
                         Sql.Add('                  B.BNS                           BNS,                    /*상여금*/       ');
                         Sql.Add('                  B.SPC_BNS                       SPC_BNS,                /*특별상여금*/   ');
                         Sql.Add('                  B.PTRAIN_MN                     PTRAIN_MN,              /*체력단련비*/   ');
                         Sql.Add('                  B.ATT_ALW                       ATT_ALW,                /*정근수당*/     ');
                         Sql.Add('                  B.INCNTIV                       INCNTIV,                /*성과급*/       ');
                         Sql.Add('                  B.NOREST_ALW                    NOREST_ALW,             /*연월차수당*/   ');
                         Sql.Add('                  B.PY_GATAX                      PY_GATAX,               /*급여갑근세*/   ');
                         Sql.Add('                  B.PY_TAX_D                      PY_TAX_D,               /*급여세액공제*/ ');
                         Sql.Add('                  B.PY_FUND_MN                    PY_FUND_MN,             /*급여기금출연금*/ ');
                         Sql.Add('                  B.PY_GATAX_C                    PY_GATAX_C,             /*갑근세징수액*/  ');
                         Sql.Add('                  B.PY_RES_TAX                    PY_RES_TAX,             /*급여주민세*/    ');
                         Sql.Add('                  B.BNS_GATAX                     BNS_GATAX,              /*상여갑근세*/    ');
                         Sql.Add('                  B.BNS_TAX_D                     BNS_TAX_D,              /*상여세액공제*/  ');
                         Sql.Add('                  B.BNS_FUND_MN                   BNS_FUND_MN,            /*상여기금출연*/  ');
                         Sql.Add('                  B.BNS_GATAX_C                   BNS_GATAX_C,            /*상여갑근세징수*/');
                         Sql.Add('                  B.BNS_RES_TAX                   BNS_RES_TAX,            /*상여주민세*/    ');
                         Sql.Add('                  B.JAEH_SVG                      JAEH_SVG,               /*재형저축*/      ');
                         Sql.Add('                  B.WKER_SVG                      WKER_SVG,               /*근로자장기저축*/');
                         Sql.Add('                  B.RURAL_TAX                     RURAL_TAX,              /*농어촌특별세*/  ');
                         Sql.Add('                  B.EXEMPT                        EXEMPT,                 /*비과세*/        ');
                         Sql.Add('                  B.TEACH_MN                      TEACH_MN,               /*교원공제금*/    ');
                         Sql.Add('                  B.TEACH_LND                     TEACH_LND,              /*교원공제대출*/  ');
                         Sql.Add('                  B.NPEN_MONY                     NPEN_MONY,              /*국민연금*/      ');
                         Sql.Add('                  B.CAREINS_MN                    CAREINS_MN,             /*의료보험료*/    ');
                         Sql.Add('                  B.VILBNK_RPY                    VILBNK_RPY,             /*마을금고상환*/  ');
                         Sql.Add('                  B.UNFEE_DED                     UNFEE_DED,              /*노조회비*/      ');
                         Sql.Add('                  B.DON_DED                       DON_DED,                /*기숙사비*/      ');
                         Sql.Add('                  B.LFUND_DED                     LFUND_DED,              /*장기발전기금*/  ');
                         Sql.Add('                  B.ASCN_DED                      ASCN_DED,               /*간호협회비*/    ');
                         Sql.Add('                  B.HAMSU_DED                     HAMSU_DED,              /*함수회비*/      ');
                         Sql.Add('                  B.PARKI_DED                     PARKI_DED,              /*주차요금*/      ');
                         Sql.Add('                  B.BNKLN_DED                     BNKLN_DED,              /*은행대출상환*/  ');
                         Sql.Add('                  B.DONAT_MONY                    DONAT_MONY,             /*기부금*/        ');
                         Sql.Add('                  B.OTH_TENNIS                    OTH_TENNIS,             /*기타테니스*/    ');
                         Sql.Add('                  B.OTH_DR                        OTH_DR,                 /*기타의국*/      ');
                         Sql.Add('                  B.OTH_INLAB                     OTH_INLAB,              /*기타내과임상*/  ');
                         Sql.Add('                  B.OTH_D_MN1                     OTH_D_MN1,              /*기타공제1*/     ');
                         Sql.Add('                  B.OTH_D_MN2                     OTH_D_MN2,              /*기타공제2*/     ');
                         Sql.Add('                  B.DEPOSIT                       DEPOSIT,                /*정산예치금*/    ');
                         Sql.Add('                  B.BOOK_MAGA                     BOOK_MAGA,              /*도서잡지대*/    ');
                         Sql.Add('                  B.EMP_INS                       EMP_INS,                /*고용보험*/      ');
                         Sql.Add('                  B.INDI_INS                      INDI_INS,               /*산재보험*/      ');
                         Sql.Add('                  B.D_MONY_SUM                    D_MONY_SUM,             /*공제액계*/      ');
                         Sql.Add('                  B.PY_T_SUM                      PY_T_SUM,               /*급여총액*/      ');
                         Sql.Add('                  B.NETINCOM                      NETINCOM,               /*실수령액*/      ');
                         Sql.Add('                  B.CREDIT_FS                     CREDIT_FS,              /*채권가압류*/    ');
                         Sql.Add('                  B.ONWTCH_MN                     ONWTCH_MN,              /*당직비*/        ');
                         Sql.Add('                  B.TVAC_BON                      TVAC_BON,               /*명절휴가비*/    ');
                         Sql.Add('                  B.RSRCH_ALW                     RSRCH_ALW,              /*연구보조비*/    ');
                         Sql.Add('                  B.NT_TEACH_S                    NT_TEACH_S,             /*국고교원보조*/  ');
                         Sql.Add('                  B.FX_EDU_S                      FX_EDU_S,               /*정액교육지원비*/');
                         Sql.Add('                  B.TEXT_RSRCH                    TEXT_RSRCH,             /*교재연구비*/    ');
                         Sql.Add('                  B.PROF_RSRCH                    PROF_RSRCH,             /*교수직연구비*/  ');
                         Sql.Add('                  B.PROF_DENBN                    PROF_DENBN,             /*교수직치과성과급*/  ');
                         Sql.Add('                  B.TVAC_WKALW                    TVAC_WKALW,             /*명절근무수당*/      ');
                         Sql.Add('                  B.SP_C_ALW                      SP_C_ALW,               /*별정직책수당*/      ');
                         Sql.Add('                  B.SP_P_ALW                      SP_P_ALW,               /*별정업무보조수당*/  ');
                         Sql.Add('                  B.SP_E_ALW                      SP_E_ALW,               /*별정전문직수당*/    ');
                         Sql.Add('                  B.NORMAL_SAL                    NORMAL_SAL,             /*통상임금*/          ');
                         Sql.Add('                  CONVERT(CHAR(8),GETDATE(),112),                                               ');
                         Sql.Add('                  ' + '''' + s_UserId + ''',                                                    ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0,                                                                            ');
                         Sql.Add('                  0                                                                             ');
                         Sql.Add('            FROM                                                                                ');
                         Sql.Add('                  (/*개인 정보 가져오기*/                                                       ');
                         Sql.Add('                  SELECT                                                                        ');
                         Sql.Add('                          A.ID                            ID,                     /*개인번호*/  ');
                         Sql.Add('                          MAX(SUBSTRING(A.PY_DT,1,4))     PY_YR,                  /*급여년도*/ ');
                         Sql.Add('                          MIN(A.JOBTYPE1_CD)              JOBTYPE1_CD,            /*직종구분*/  ');
                         Sql.Add('                          MIN(A.JOBTYPE_CD)               JOBTYPE_CD,             /*직종코드*/  ');
                         Sql.Add('                          MIN(A.POSRK_CD)                 POSRK_CD,               /*직급코드*/  ');
                         Sql.Add('                          MAX(A.NEW_PYSTEP)               NEW_PYSTEP,             /*호봉코드*/ ');
                         Sql.Add('                          MIN(A.CU_DUTY_CD)               CU_DUTY_CD,             /*직책코드*/  ');
                         Sql.Add('                          MIN(A.COST_UNT_CD)              COST_UNT_CD,            /*회계단위*/  ');
                         Sql.Add('                          MIN(A.IN_HOSPI_DT)              IN_HOSPI_DT             /*입사일자*/  ');
                         Sql.Add('                    FROM GBMOSALT A,                                                            ');
                         ///*조회일자중 최신의 급여 일자 가져오기*/
                         Sql.Add('                          ( SELECT   ID,  MAX(PY_DT)   PY_DT  FROM GBMOSALT                    ');
                         Sql.Add('                            WHERE PY_DT BETWEEN '+ '''' + Trim(sYMFrom) + '01' + ''' AND ' + '''' + Trim(sYMTo) + '31' + ''' ');
                         Sql.Add('                             AND JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + Trim(gJobtype) + ''')),JOBTYPE1_CD)   ');
                         Sql.Add('                           GROUP BY ID) B                                                      ');
                         Sql.Add('                   WHERE A.PY_DT       = B.PY_DT                                               ');
                         Sql.Add('                     AND A.ID          = B.ID                                                  ');
                         Sql.Add('                     AND A.JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + Trim(gJobtype) + ''')),JOBTYPE1_CD)         ');
                         Sql.Add('                   GROUP BY A.ID) A,                                                           ');
                         ///*개인별 금액 합계 가져오기*/
                         if  Trim(sped_Year1.Text) <> '2005' then
                         begin
                             Sql.Add('                    ( SELECT                              ID,                     /*개인번호*/  ');
                             Sql.Add('                          SUM(PYMT_HUND)                  PYMT_HUND,              /*본봉100%*/  ');
                             Sql.Add('                          SUM(PYMT_BON)                   PYMT_BON,               /*본봉*/      ');
                             Sql.Add('                          SUM(DUTY_ALW)                   DUTY_ALW,               /*직책수당*/  ');
                             Sql.Add('                          SUM(JOB_ALW)                    JOB_ALW,                /*직무수당*/  ');
                             Sql.Add('                          SUM(TRT_ALW)                    TRT_ALW,                /*진료수당*/  ');
                             Sql.Add('                          SUM(PRTRT_ALW)                  PRTRT_ALW,              /*지정진료수당*/ ');
                             Sql.Add('                          SUM(TECH_ALW)                   TECH_ALW,               /*기술수당*/     ');
                             Sql.Add('                          SUM(MNTR_ALW)                   MNTR_ALW,               /*출납수당*/     ');
                             Sql.Add('                          SUM(SPEC_ALW)                   SPEC_ALW,               /*별정수당*/     ');
                             Sql.Add('                          SUM(AUDT_ALW)                   AUDT_ALW,               /*감사수당*/     ');
                             Sql.Add('                          SUM(SEC_ALW)                    SEC_ALW,                /*비서수당*/     ');
                             Sql.Add('                          SUM(LDR_ALW)                    LDR_ALW,                /*반장수당*/     ');
                             Sql.Add('                          SUM(FXMN_ALW)                   FXMN_ALW,               /*정액수당*/     ');
                             Sql.Add('                          SUM(LTERM_ALW)                  LTERM_ALW,              /*장기근속수당*/ ');
                             Sql.Add('                          SUM(LVSPRT_ALW)                 LVSPRT_ALW,             /*가계보조수당*/ ');
                             Sql.Add('                          SUM(MEAL_SPRT_M)                MEAL_SPRT_M,            /*급식보조비*/   ');
                             Sql.Add('                          SUM(TRAF_SPRT_M)                TRAF_SPRT_M,            /*교통보조비*/   ');
                             Sql.Add('                          SUM(FAMLY_ALW)                  FAMLY_ALW,              /*가족수당*/     ');
                             Sql.Add('                          SUM(DNGR_ALW)                   DNGR_ALW,               /*위험수당*/     ');
                             Sql.Add('                          SUM(DWOO_ALW)                   DWOO_ALW,               /*대우수당*/     ');
                             Sql.Add('                          SUM(OTH1_ALW)                   OTH1_ALW,               /*기타수당1*/    ');
                             Sql.Add('                          SUM(OTH2_ALW)                   OTH2_ALW,               /*기타수당2*/    ');
                             Sql.Add('                          SUM(OTH3_ALW)                   OTH3_ALW,               /*기타수당3*/    ');
                             Sql.Add('                          SUM(OTHER_PY1)                  OTHER_PY1,              /*기타지급1*/    ');
                             Sql.Add('                          SUM(OTHER_PY2)                  OTHER_PY2,              /*기타지급2*/    ');
                             Sql.Add('                          SUM(TEEN_FEE)                   TEEN_FEE,               /*중고학자금*/   ');
                             Sql.Add('                          SUM(UNIV_SPRT)                  UNIV_SPRT,              /*대학학비보조*/ ');
                             Sql.Add('                          SUM(PRMT_ALW)                   PRMT_ALW,               /*업무보조비*/   ');
                             Sql.Add('                          SUM(HOLI_ALW)                   HOLI_ALW,               /*휴일근무수당*/ ');
                             Sql.Add('                          SUM(OT_ALW)                     OT_ALW,                 /*시간외수당*/   ');
                             Sql.Add('                          SUM(NGT_ALW)                    NGT_ALW,                /*야간근무수당*/ ');
                             Sql.Add('                          SUM(NNGT_ALW)                   NNGT_ALW,               /*통상야근수당*/ ');
                             Sql.Add('                          SUM(PTM_PTMPY)                  PTM_PTMPY,              /*시간제시간급*/ ');
                             Sql.Add('                          SUM(PTM_OTPY)                   PTM_OTPY,               /*시간제ＯＴ수당*/  ');
                             Sql.Add('                          SUM(BNS)                        BNS,                    /*상여금*/          ');
                             Sql.Add('                          SUM(SPC_BNS)                    SPC_BNS,                /*특별상여금*/      ');
                             Sql.Add('                          SUM(PTRAIN_MN)                  PTRAIN_MN,              /*체력단련비*/      ');
                             Sql.Add('                          SUM(ATT_ALW)                    ATT_ALW,                /*정근수당*/        ');
                             Sql.Add('                          SUM(INCNTIV)                    INCNTIV,                /*성과급*/          ');
                             Sql.Add('                          SUM(NOREST_ALW)                 NOREST_ALW,             /*연월차수당*/      ');
                             Sql.Add('                          SUM(PY_GATAX)                   PY_GATAX,               /*급여갑근세*/      ');
                             Sql.Add('                          SUM(PY_TAX_D)                   PY_TAX_D,               /*급여세액공제*/    ');
                             Sql.Add('                          SUM(PY_FUND_MN)                 PY_FUND_MN,             /*급여기금출연금*/  ');
                             Sql.Add('                          SUM(PY_GATAX_C)                 PY_GATAX_C,             /*갑근세징수액*/    ');
                             Sql.Add('                          SUM(PY_RES_TAX)                 PY_RES_TAX,             /*급여주민세*/      ');
                             Sql.Add('                          SUM(BNS_GATAX)                  BNS_GATAX,              /*상여갑근세*/      ');
                             Sql.Add('                          SUM(BNS_TAX_D)                  BNS_TAX_D,              /*상여세액공제*/    ');
                             Sql.Add('                          SUM(BNS_FUND_MN)                BNS_FUND_MN,            /*상여기금출연*/    ');
                             Sql.Add('                          SUM(BNS_GATAX_C)                BNS_GATAX_C,            /*상여갑근세징수*/  ');
                             Sql.Add('                          SUM(BNS_RES_TAX)                BNS_RES_TAX,            /*상여주민세*/      ');
                             Sql.Add('                          SUM(JAEH_SVG)                   JAEH_SVG,               /*재형저축*/        ');
                             Sql.Add('                          SUM(WKER_SVG)                   WKER_SVG,               /*근로자장기저축*/  ');
                             Sql.Add('                          SUM(RURAL_TAX)                  RURAL_TAX,              /*농어촌특별세*/    ');
                             Sql.Add('                          SUM(EXEMPT)                     EXEMPT,                 /*비과세*/          ');
                             Sql.Add('                          SUM(TEACH_MN)                   TEACH_MN,               /*교원공제금*/      ');
                             Sql.Add('                          SUM(TEACH_LND)                  TEACH_LND,              /*교원공제대출*/    ');
                             Sql.Add('                          SUM(NPEN_MONY)                  NPEN_MONY,              /*국민연금*/        ');
                             Sql.Add('                          SUM(CAREINS_MN)                 CAREINS_MN,             /*의료보험료*/      ');
                             Sql.Add('                          SUM(VILBNK_RPY)                 VILBNK_RPY,             /*마을금고상환*/    ');
                             Sql.Add('                          SUM(UNFEE_DED)                  UNFEE_DED,              /*노조회비*/        ');
                             Sql.Add('                          SUM(DON_DED)                    DON_DED,                /*기숙사비*/        ');
                             Sql.Add('                          SUM(LFUND_DED)                  LFUND_DED,              /*장기발전기금*/    ');
                             Sql.Add('                          SUM(ASCN_DED)                   ASCN_DED,               /*간호협회비*/      ');
                             Sql.Add('                          SUM(HAMSU_DED)                  HAMSU_DED,              /*함수회비*/        ');
                             Sql.Add('                          SUM(PARKI_DED)                  PARKI_DED,              /*주차요금*/        ');
                             Sql.Add('                          SUM(BNKLN_DED)                  BNKLN_DED,              /*은행대출상환*/    ');
                             Sql.Add('                          SUM(DONAT_MONY)                 DONAT_MONY,             /*기부금*/          ');
                             Sql.Add('                          SUM(OTH_TENNIS)                 OTH_TENNIS,             /*기타테니스*/      ');
                             Sql.Add('                          SUM(OTH_DR)                     OTH_DR,                 /*기타의국*/        ');
                             Sql.Add('                          SUM(OTH_INLAB)                  OTH_INLAB,              /*기타내과임상*/    ');
                             Sql.Add('                          SUM(OTH_D_MN1)                  OTH_D_MN1,              /*기타공제1*/       ');
                             Sql.Add('                          SUM(OTH_D_MN2)                  OTH_D_MN2,              /*기타공제2*/       ');
                             Sql.Add('                          SUM(DEPOSIT)                    DEPOSIT,                /*정산예치금*/      ');
                             Sql.Add('                          SUM(BOOK_MAGA)                  BOOK_MAGA,              /*도서잡지대*/      ');
                             Sql.Add('                          SUM(EMP_INS)                    EMP_INS,                /*고용보험*/        ');
                             Sql.Add('                          SUM(INDI_INS)                   INDI_INS,               /*산재보험*/        ');
                             Sql.Add('                          SUM(D_MONY_SUM)                 D_MONY_SUM,             /*공제액계*/        ');
                             Sql.Add('                          SUM(PY_T_SUM)                   PY_T_SUM,               /*급여총액*/        ');
                             Sql.Add('                          SUM(NETINCOM)                   NETINCOM,               /*실수령액*/        ');
                             Sql.Add('                          SUM(CREDIT_FS)                  CREDIT_FS,              /*채권가압류*/      ');
                             Sql.Add('                          SUM(ONWTCH_MN)                  ONWTCH_MN,              /*당직비*/          ');
                             Sql.Add('                          SUM(TVAC_BON)                   TVAC_BON,               /*명절휴가비*/      ');
                             Sql.Add('                          SUM(RSRCH_ALW)                  RSRCH_ALW,              /*연구보조비*/      ');
                             Sql.Add('                          SUM(NT_TEACH_S)                 NT_TEACH_S,             /*국고교원보조*/    ');
                             Sql.Add('                          SUM(FX_EDU_S)                   FX_EDU_S,               /*정액교육지원비*/  ');
                             Sql.Add('                          SUM(TEXT_RSRCH)                 TEXT_RSRCH,             /*교재연구비*/      ');
                             Sql.Add('                          SUM(PROF_RSRCH)                 PROF_RSRCH,             /*교수직연구비*/    ');
                             Sql.Add('                          SUM(PROF_DENBN)                 PROF_DENBN,             /*교수직치과성과급*/');
                             Sql.Add('                          SUM(TVAC_WKALW)                 TVAC_WKALW,             /*명절근무수당*/    ');
                             Sql.Add('                          SUM(SP_C_ALW)                   SP_C_ALW,               /*별정직책수당*/    ');
                             Sql.Add('                          SUM(SP_P_ALW)                   SP_P_ALW,               /*별정업무보조수당*/');
                             Sql.Add('                          SUM(SP_E_ALW)                   SP_E_ALW,               /*별정전문직수당*/  ');
                             Sql.Add('                          SUM(NORMAL_SAL)                 NORMAL_SAL              /*통상임금*/        ');
                             Sql.Add('                    FROM GBMOSALT                                                                     ');
                             Sql.Add('                   WHERE PY_DT BETWEEN ' + '''' + Trim(sYMFrom) + '01' + ''' AND ' + '''' + Trim(sYMTo) + '31' + ''' ');
                             Sql.Add('                     AND JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + Trim(gJobtype) + ''')),JOBTYPE1_CD)                  ');
                             Sql.Add('                   GROUP BY ID) B    ');
                         end
                         else
                         begin
                             Sql.Add('                    ( SELECT                              ID,                     /*개인번호*/  ');
                             Sql.Add('                          SUM(PYMT_HUND)                  PYMT_HUND,              /*본봉100%*/  ');
                             Sql.Add('                          SUM(PYMT_BON)                   PYMT_BON,               /*본봉*/      ');
                             Sql.Add('                          SUM(DUTY_ALW)                   DUTY_ALW,               /*직책수당*/  ');
                             Sql.Add('                          SUM(JOB_ALW)                    JOB_ALW,                /*직무수당*/  ');
                             Sql.Add('                          SUM(TRT_ALW)                    TRT_ALW,                /*진료수당*/  ');
                             Sql.Add('                          SUM(PRTRT_ALW)                  PRTRT_ALW,              /*지정진료수당*/ ');
                             Sql.Add('                          SUM(TECH_ALW)                   TECH_ALW,               /*기술수당*/     ');
                             Sql.Add('                          SUM(MNTR_ALW)                   MNTR_ALW,               /*출납수당*/     ');
                             Sql.Add('                          SUM(SPEC_ALW)                   SPEC_ALW,               /*별정수당*/     ');
                             Sql.Add('                          SUM(AUDT_ALW)                   AUDT_ALW,               /*감사수당*/     ');
                             Sql.Add('                          SUM(SEC_ALW)                    SEC_ALW,                /*비서수당*/     ');
                             Sql.Add('                          SUM(LDR_ALW)                    LDR_ALW,                /*반장수당*/     ');
                             Sql.Add('                          SUM(FXMN_ALW)                   FXMN_ALW,               /*정액수당*/     ');
                             Sql.Add('                          SUM(LTERM_ALW)                  LTERM_ALW,              /*장기근속수당*/ ');
                             Sql.Add('                          SUM(LVSPRT_ALW)                 LVSPRT_ALW,             /*가계보조수당*/ ');
                             Sql.Add('                          SUM(MEAL_SPRT_M)                MEAL_SPRT_M,            /*급식보조비*/   ');
                             Sql.Add('                          SUM(TRAF_SPRT_M)                TRAF_SPRT_M,            /*교통보조비*/   ');
                             Sql.Add('                          SUM(FAMLY_ALW)                  FAMLY_ALW,              /*가족수당*/     ');
                             Sql.Add('                          SUM(DNGR_ALW)                   DNGR_ALW,               /*위험수당*/     ');
                             Sql.Add('                          SUM(DWOO_ALW)                   DWOO_ALW,               /*대우수당*/     ');
                             Sql.Add('                          SUM(OTH1_ALW)                   OTH1_ALW,               /*기타수당1*/    ');
                             Sql.Add('                          SUM(OTH2_ALW)                   OTH2_ALW,               /*기타수당2*/    ');
                             Sql.Add('                          SUM(OTH3_ALW)                   OTH3_ALW,               /*기타수당3*/    ');
                             Sql.Add('                          SUM(OTHER_PY1)                  OTHER_PY1,              /*기타지급1*/    ');
                             Sql.Add('                          SUM(OTHER_PY2)                  OTHER_PY2,              /*기타지급2*/    ');
                             Sql.Add('                          SUM(TEEN_FEE)                   TEEN_FEE,               /*중고학자금*/   ');
                             Sql.Add('                          SUM(UNIV_SPRT)                  UNIV_SPRT,              /*대학학비보조*/ ');
                             Sql.Add('                          SUM(PRMT_ALW)                   PRMT_ALW,               /*업무보조비*/   ');
                             Sql.Add('                          SUM(HOLI_ALW)                   HOLI_ALW,               /*휴일근무수당*/ ');
                             Sql.Add('                          SUM(OT_ALW)                     OT_ALW,                 /*시간외수당*/   ');
                             Sql.Add('                          SUM(NGT_ALW)                    NGT_ALW,                /*야간근무수당*/ ');
                             Sql.Add('                          SUM(NNGT_ALW)                   NNGT_ALW,               /*통상야근수당*/ ');
                             Sql.Add('                          SUM(PTM_PTMPY)                  PTM_PTMPY,              /*시간제시간급*/ ');
                             Sql.Add('                          SUM(PTM_OTPY)                   PTM_OTPY,               /*시간제ＯＴ수당*/  ');
                             Sql.Add('                          SUM(BNS)                        BNS,                    /*상여금*/          ');
                             Sql.Add('                          SUM(SPC_BNS)                    SPC_BNS,                /*특별상여금*/      ');
                             Sql.Add('                          SUM(PTRAIN_MN)                  PTRAIN_MN,              /*체력단련비*/      ');
                             Sql.Add('                          SUM(ATT_ALW)                    ATT_ALW,                /*정근수당*/        ');
                             Sql.Add('                          SUM(INCNTIV)                    INCNTIV,                /*성과급*/          ');
                             Sql.Add('                          SUM(NOREST_ALW)                 NOREST_ALW,             /*연월차수당*/      ');
                             Sql.Add('                          SUM(PY_GATAX)                   PY_GATAX,               /*급여갑근세*/      ');
                             Sql.Add('                          SUM(PY_TAX_D)                   PY_TAX_D,               /*급여세액공제*/    ');
                             Sql.Add('                          SUM(PY_FUND_MN)                 PY_FUND_MN,             /*급여기금출연금*/  ');
                             Sql.Add('                          SUM(PY_GATAX_C)                 PY_GATAX_C,             /*갑근세징수액*/    ');
                             Sql.Add('                          SUM(PY_RES_TAX)                 PY_RES_TAX,             /*급여주민세*/      ');
                             Sql.Add('                          SUM(BNS_GATAX)                  BNS_GATAX,              /*상여갑근세*/      ');
                             Sql.Add('                          SUM(BNS_TAX_D)                  BNS_TAX_D,              /*상여세액공제*/    ');
                             Sql.Add('                          SUM(BNS_FUND_MN)                BNS_FUND_MN,            /*상여기금출연*/    ');
                             Sql.Add('                          SUM(BNS_GATAX_C)                BNS_GATAX_C,            /*상여갑근세징수*/  ');
                             Sql.Add('                          SUM(BNS_RES_TAX)                BNS_RES_TAX,            /*상여주민세*/      ');
                             Sql.Add('                          SUM(JAEH_SVG)                   JAEH_SVG,               /*재형저축*/        ');
                             Sql.Add('                          SUM(WKER_SVG)                   WKER_SVG,               /*근로자장기저축*/  ');
                             Sql.Add('                          SUM(RURAL_TAX)                  RURAL_TAX,              /*농어촌특별세*/    ');
                             Sql.Add('                          SUM(EXEMPT)                     EXEMPT,                 /*비과세*/          ');
                             Sql.Add('                          SUM(TEACH_MN)                   TEACH_MN,               /*교원공제금*/      ');
                             Sql.Add('                          SUM(TEACH_LND)                  TEACH_LND,              /*교원공제대출*/    ');
                             Sql.Add('                          SUM(NPEN_MONY)                  NPEN_MONY,              /*국민연금*/        ');
                             Sql.Add('                          SUM(CAREINS_MN)                 CAREINS_MN,             /*의료보험료*/      ');
                             Sql.Add('                          SUM(VILBNK_RPY)                 VILBNK_RPY,             /*마을금고상환*/    ');
                             Sql.Add('                          SUM(UNFEE_DED)                  UNFEE_DED,              /*노조회비*/        ');
                             Sql.Add('                          SUM(DON_DED)                    DON_DED,                /*기숙사비*/        ');
                             Sql.Add('                          SUM(LFUND_DED)                  LFUND_DED,              /*장기발전기금*/    ');
                             Sql.Add('                          SUM(ASCN_DED)                   ASCN_DED,               /*간호협회비*/      ');
                             Sql.Add('                          SUM(HAMSU_DED)                  HAMSU_DED,              /*함수회비*/        ');
                             Sql.Add('                          SUM(PARKI_DED)                  PARKI_DED,              /*주차요금*/        ');
                             Sql.Add('                          SUM(BNKLN_DED)                  BNKLN_DED,              /*은행대출상환*/    ');
                             Sql.Add('                          SUM(DONAT_MONY)                 DONAT_MONY,             /*기부금*/          ');
                             Sql.Add('                          SUM(OTH_TENNIS)                 OTH_TENNIS,             /*기타테니스*/      ');
                             Sql.Add('                          SUM(OTH_DR)                     OTH_DR,                 /*기타의국*/        ');
                             Sql.Add('                          SUM(OTH_INLAB)                  OTH_INLAB,              /*기타내과임상*/    ');
                             Sql.Add('                          SUM(OTH_D_MN1)                  OTH_D_MN1,              /*기타공제1*/       ');
                             Sql.Add('                          SUM(OTH_D_MN2)                  OTH_D_MN2,              /*기타공제2*/       ');
                             Sql.Add('                          SUM(DEPOSIT)                    DEPOSIT,                /*정산예치금*/      ');
                             Sql.Add('                          SUM(BOOK_MAGA)                  BOOK_MAGA,              /*도서잡지대*/      ');
                             Sql.Add('                          SUM(EMP_INS)                    EMP_INS,                /*고용보험*/        ');
                             Sql.Add('                          SUM(INDI_INS)                   INDI_INS,               /*산재보험*/        ');
                             Sql.Add('                          SUM(D_MONY_SUM)                 D_MONY_SUM,             /*공제액계*/        ');
                             Sql.Add('                          SUM(PY_T_SUM)                   PY_T_SUM,               /*급여총액*/        ');
                             Sql.Add('                          SUM(NETINCOM)                   NETINCOM,               /*실수령액*/        ');
                             Sql.Add('                          SUM(CREDIT_FS)                  CREDIT_FS,              /*채권가압류*/      ');
                             Sql.Add('                          SUM(ONWTCH_MN)                  ONWTCH_MN,              /*당직비*/          ');
                             Sql.Add('                          SUM(TVAC_BON)                   TVAC_BON,               /*명절휴가비*/      ');
                             Sql.Add('                          SUM(RSRCH_ALW)                  RSRCH_ALW,              /*연구보조비*/      ');
                             Sql.Add('                          SUM(NT_TEACH_S)                 NT_TEACH_S,             /*국고교원보조*/    ');
                             Sql.Add('                          SUM(FX_EDU_S)                   FX_EDU_S,               /*정액교육지원비*/  ');
                             Sql.Add('                          SUM(TEXT_RSRCH)                 TEXT_RSRCH,             /*교재연구비*/      ');
                             Sql.Add('                          SUM(PROF_RSRCH)                 PROF_RSRCH,             /*교수직연구비*/    ');
                             Sql.Add('                          SUM(PROF_DENBN)                 PROF_DENBN,             /*교수직치과성과급*/');
                             Sql.Add('                          SUM(TVAC_WKALW)                 TVAC_WKALW,             /*명절근무수당*/    ');
                             Sql.Add('                          SUM(SP_C_ALW)                   SP_C_ALW,               /*별정직책수당*/    ');
                             Sql.Add('                          SUM(SP_P_ALW)                   SP_P_ALW,               /*별정업무보조수당*/');
                             Sql.Add('                          SUM(SP_E_ALW)                   SP_E_ALW,               /*별정전문직수당*/  ');
                             Sql.Add('                          SUM(NORMAL_SAL)                 NORMAL_SAL              /*통상임금*/        ');
                             Sql.Add('                    FROM                                                                              ');      
                             Sql.Add('                    ( SELECT                              ID,                     /*개인번호*/  ');
                             Sql.Add('                          SUM(PYMT_HUND)                  PYMT_HUND,              /*본봉100%*/  ');
                             Sql.Add('                          SUM(PYMT_BON)                   PYMT_BON,               /*본봉*/      ');
                             Sql.Add('                          SUM(DUTY_ALW)                   DUTY_ALW,               /*직책수당*/  ');
                             Sql.Add('                          SUM(JOB_ALW)                    JOB_ALW,                /*직무수당*/  ');
                             Sql.Add('                          SUM(TRT_ALW)                    TRT_ALW,                /*진료수당*/  ');
                             Sql.Add('                          SUM(PRTRT_ALW)                  PRTRT_ALW,              /*지정진료수당*/ ');
                             Sql.Add('                          SUM(TECH_ALW)                   TECH_ALW,               /*기술수당*/     ');
                             Sql.Add('                          SUM(MNTR_ALW)                   MNTR_ALW,               /*출납수당*/     ');
                             Sql.Add('                          SUM(SPEC_ALW)                   SPEC_ALW,               /*별정수당*/     ');
                             Sql.Add('                          SUM(AUDT_ALW)                   AUDT_ALW,               /*감사수당*/     ');
                             Sql.Add('                          SUM(SEC_ALW)                    SEC_ALW,                /*비서수당*/     ');
                             Sql.Add('                          SUM(LDR_ALW)                    LDR_ALW,                /*반장수당*/     ');
                             Sql.Add('                          SUM(FXMN_ALW)                   FXMN_ALW,               /*정액수당*/     ');
                             Sql.Add('                          SUM(LTERM_ALW)                  LTERM_ALW,              /*장기근속수당*/ ');
                             Sql.Add('                          SUM(LVSPRT_ALW)                 LVSPRT_ALW,             /*가계보조수당*/ ');
                             Sql.Add('                          SUM(MEAL_SPRT_M)                MEAL_SPRT_M,            /*급식보조비*/   ');
                             Sql.Add('                          SUM(TRAF_SPRT_M)                TRAF_SPRT_M,            /*교통보조비*/   ');
                             Sql.Add('                          SUM(FAMLY_ALW)                  FAMLY_ALW,              /*가족수당*/     ');
                             Sql.Add('                          SUM(DNGR_ALW)                   DNGR_ALW,               /*위험수당*/     ');
                             Sql.Add('                          SUM(DWOO_ALW)                   DWOO_ALW,               /*대우수당*/     ');
                             Sql.Add('                          SUM(OTH1_ALW)                   OTH1_ALW,               /*기타수당1*/    ');
                             Sql.Add('                          SUM(OTH2_ALW)                   OTH2_ALW,               /*기타수당2*/    ');
                             Sql.Add('                          SUM(OTH3_ALW)                   OTH3_ALW,               /*기타수당3*/    ');
                             Sql.Add('                          SUM(OTHER_PY1)                  OTHER_PY1,              /*기타지급1*/    ');
                             Sql.Add('                          SUM(OTHER_PY2)                  OTHER_PY2,              /*기타지급2*/    ');
                             Sql.Add('                          SUM(TEEN_FEE)                   TEEN_FEE,               /*중고학자금*/   ');
                             Sql.Add('                          SUM(UNIV_SPRT)                  UNIV_SPRT,              /*대학학비보조*/ ');
                             Sql.Add('                          SUM(PRMT_ALW)                   PRMT_ALW,               /*업무보조비*/   ');
                             Sql.Add('                          SUM(HOLI_ALW)                   HOLI_ALW,               /*휴일근무수당*/ ');
                             Sql.Add('                          SUM(OT_ALW)                     OT_ALW,                 /*시간외수당*/   ');
                             Sql.Add('                          SUM(NGT_ALW)                    NGT_ALW,                /*야간근무수당*/ ');
                             Sql.Add('                          SUM(NNGT_ALW)                   NNGT_ALW,               /*통상야근수당*/ ');
                             Sql.Add('                          SUM(PTM_PTMPY)                  PTM_PTMPY,              /*시간제시간급*/ ');
                             Sql.Add('                          SUM(PTM_OTPY)                   PTM_OTPY,               /*시간제ＯＴ수당*/  ');
                             Sql.Add('                          SUM(BNS)                        BNS,                    /*상여금*/          ');
                             Sql.Add('                          SUM(SPC_BNS)                    SPC_BNS,                /*특별상여금*/      ');
                             Sql.Add('                          SUM(PTRAIN_MN)                  PTRAIN_MN,              /*체력단련비*/      ');
                             Sql.Add('                          SUM(ATT_ALW)                    ATT_ALW,                /*정근수당*/        ');
                             Sql.Add('                          SUM(INCNTIV)                    INCNTIV,                /*성과급*/          ');
                             Sql.Add('                          SUM(NOREST_ALW)                 NOREST_ALW,             /*연월차수당*/      ');
                             Sql.Add('                          SUM(PY_GATAX)                   PY_GATAX,               /*급여갑근세*/      ');
                             Sql.Add('                          SUM(PY_TAX_D)                   PY_TAX_D,               /*급여세액공제*/    ');
                             Sql.Add('                          SUM(PY_FUND_MN)                 PY_FUND_MN,             /*급여기금출연금*/  ');
                             Sql.Add('                          SUM(PY_GATAX_C)                 PY_GATAX_C,             /*갑근세징수액*/    ');
                             Sql.Add('                          SUM(PY_RES_TAX)                 PY_RES_TAX,             /*급여주민세*/      ');
                             Sql.Add('                          SUM(BNS_GATAX)                  BNS_GATAX,              /*상여갑근세*/      ');
                             Sql.Add('                          SUM(BNS_TAX_D)                  BNS_TAX_D,              /*상여세액공제*/    ');
                             Sql.Add('                          SUM(BNS_FUND_MN)                BNS_FUND_MN,            /*상여기금출연*/    ');
                             Sql.Add('                          SUM(BNS_GATAX_C)                BNS_GATAX_C,            /*상여갑근세징수*/  ');
                             Sql.Add('                          SUM(BNS_RES_TAX)                BNS_RES_TAX,            /*상여주민세*/      ');
                             Sql.Add('                          SUM(JAEH_SVG)                   JAEH_SVG,               /*재형저축*/        ');
                             Sql.Add('                          SUM(WKER_SVG)                   WKER_SVG,               /*근로자장기저축*/  ');
                             Sql.Add('                          SUM(RURAL_TAX)                  RURAL_TAX,              /*농어촌특별세*/    ');
                             Sql.Add('                          SUM(EXEMPT)                     EXEMPT,                 /*비과세*/          ');
                             Sql.Add('                          SUM(TEACH_MN)                   TEACH_MN,               /*교원공제금*/      ');
                             Sql.Add('                          SUM(TEACH_LND)                  TEACH_LND,              /*교원공제대출*/    ');
                             Sql.Add('                          SUM(NPEN_MONY)                  NPEN_MONY,              /*국민연금*/        ');
                             Sql.Add('                          SUM(CAREINS_MN)                 CAREINS_MN,             /*의료보험료*/      ');
                             Sql.Add('                          SUM(VILBNK_RPY)                 VILBNK_RPY,             /*마을금고상환*/    ');
                             Sql.Add('                          SUM(UNFEE_DED)                  UNFEE_DED,              /*노조회비*/        ');
                             Sql.Add('                          SUM(DON_DED)                    DON_DED,                /*기숙사비*/        ');
                             Sql.Add('                          SUM(LFUND_DED)                  LFUND_DED,              /*장기발전기금*/    ');
                             Sql.Add('                          SUM(ASCN_DED)                   ASCN_DED,               /*간호협회비*/      ');
                             Sql.Add('                          SUM(HAMSU_DED)                  HAMSU_DED,              /*함수회비*/        ');
                             Sql.Add('                          SUM(PARKI_DED)                  PARKI_DED,              /*주차요금*/        ');
                             Sql.Add('                          SUM(BNKLN_DED)                  BNKLN_DED,              /*은행대출상환*/    ');
                             Sql.Add('                          SUM(DONAT_MONY)                 DONAT_MONY,             /*기부금*/          ');
                             Sql.Add('                          SUM(OTH_TENNIS)                 OTH_TENNIS,             /*기타테니스*/      ');
                             Sql.Add('                          SUM(OTH_DR)                     OTH_DR,                 /*기타의국*/        ');
                             Sql.Add('                          SUM(OTH_INLAB)                  OTH_INLAB,              /*기타내과임상*/    ');
                             Sql.Add('                          SUM(OTH_D_MN1)                  OTH_D_MN1,              /*기타공제1*/       ');
                             Sql.Add('                          SUM(OTH_D_MN2)                  OTH_D_MN2,              /*기타공제2*/       ');
                             Sql.Add('                          SUM(DEPOSIT)                    DEPOSIT,                /*정산예치금*/      ');
                             Sql.Add('                          SUM(BOOK_MAGA)                  BOOK_MAGA,              /*도서잡지대*/      ');
                             Sql.Add('                          SUM(EMP_INS)                    EMP_INS,                /*고용보험*/        ');
                             Sql.Add('                          SUM(INDI_INS)                   INDI_INS,               /*산재보험*/        ');
                             Sql.Add('                          SUM(D_MONY_SUM)                 D_MONY_SUM,             /*공제액계*/        ');
                             Sql.Add('                          SUM(PY_T_SUM - ABS(OTH_D_MN2))  PY_T_SUM,               /*급여총액*/        ');
                             Sql.Add('                          SUM(NETINCOM)                   NETINCOM,               /*실수령액*/        ');
                             Sql.Add('                          SUM(CREDIT_FS)                  CREDIT_FS,              /*채권가압류*/      ');
                             Sql.Add('                          SUM(ONWTCH_MN)                  ONWTCH_MN,              /*당직비*/          ');
                             Sql.Add('                          SUM(TVAC_BON)                   TVAC_BON,               /*명절휴가비*/      ');
                             Sql.Add('                          SUM(RSRCH_ALW)                  RSRCH_ALW,              /*연구보조비*/      ');
                             Sql.Add('                          SUM(NT_TEACH_S)                 NT_TEACH_S,             /*국고교원보조*/    ');
                             Sql.Add('                          SUM(FX_EDU_S)                   FX_EDU_S,               /*정액교육지원비*/  ');
                             Sql.Add('                          SUM(TEXT_RSRCH)                 TEXT_RSRCH,             /*교재연구비*/      ');
                             Sql.Add('                          SUM(PROF_RSRCH)                 PROF_RSRCH,             /*교수직연구비*/    ');
                             Sql.Add('                          SUM(PROF_DENBN)                 PROF_DENBN,             /*교수직치과성과급*/');
                             Sql.Add('                          SUM(TVAC_WKALW)                 TVAC_WKALW,             /*명절근무수당*/    ');
                             Sql.Add('                          SUM(SP_C_ALW)                   SP_C_ALW,               /*별정직책수당*/    ');
                             Sql.Add('                          SUM(SP_P_ALW)                   SP_P_ALW,               /*별정업무보조수당*/');
                             Sql.Add('                          SUM(SP_E_ALW)                   SP_E_ALW,               /*별정전문직수당*/  ');
                             Sql.Add('                          SUM(NORMAL_SAL)                 NORMAL_SAL              /*통상임금*/        ');
                             Sql.Add('                    FROM GBMOSALT                                                                     ');
                             Sql.Add('                   WHERE PY_DT BETWEEN ''20050101'' AND ''20050131'' ');
                             Sql.Add('                     AND JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + Trim(gJobtype) + ''')),JOBTYPE1_CD)                  ');
                             Sql.Add('                   GROUP BY ID                                        ');
                             Sql.Add('                   UNION ALL                                          '); 
                             Sql.Add('                      SELECT                              ID,                     /*개인번호*/  ');
                             Sql.Add('                          SUM(PYMT_HUND)                  PYMT_HUND,              /*본봉100%*/  ');
                             Sql.Add('                          SUM(PYMT_BON)                   PYMT_BON,               /*본봉*/      ');
                             Sql.Add('                          SUM(DUTY_ALW)                   DUTY_ALW,               /*직책수당*/  ');
                             Sql.Add('                          SUM(JOB_ALW)                    JOB_ALW,                /*직무수당*/  ');
                             Sql.Add('                          SUM(TRT_ALW)                    TRT_ALW,                /*진료수당*/  ');
                             Sql.Add('                          SUM(PRTRT_ALW)                  PRTRT_ALW,              /*지정진료수당*/ ');
                             Sql.Add('                          SUM(TECH_ALW)                   TECH_ALW,               /*기술수당*/     ');
                             Sql.Add('                          SUM(MNTR_ALW)                   MNTR_ALW,               /*출납수당*/     ');
                             Sql.Add('                          SUM(SPEC_ALW)                   SPEC_ALW,               /*별정수당*/     ');
                             Sql.Add('                          SUM(AUDT_ALW)                   AUDT_ALW,               /*감사수당*/     ');
                             Sql.Add('                          SUM(SEC_ALW)                    SEC_ALW,                /*비서수당*/     ');
                             Sql.Add('                          SUM(LDR_ALW)                    LDR_ALW,                /*반장수당*/     ');
                             Sql.Add('                          SUM(FXMN_ALW)                   FXMN_ALW,               /*정액수당*/     ');
                             Sql.Add('                          SUM(LTERM_ALW)                  LTERM_ALW,              /*장기근속수당*/ ');
                             Sql.Add('                          SUM(LVSPRT_ALW)                 LVSPRT_ALW,             /*가계보조수당*/ ');
                             Sql.Add('                          SUM(MEAL_SPRT_M)                MEAL_SPRT_M,            /*급식보조비*/   ');
                             Sql.Add('                          SUM(TRAF_SPRT_M)                TRAF_SPRT_M,            /*교통보조비*/   ');
                             Sql.Add('                          SUM(FAMLY_ALW)                  FAMLY_ALW,              /*가족수당*/     ');
                             Sql.Add('                          SUM(DNGR_ALW)                   DNGR_ALW,               /*위험수당*/     ');
                             Sql.Add('                          SUM(DWOO_ALW)                   DWOO_ALW,               /*대우수당*/     ');
                             Sql.Add('                          SUM(OTH1_ALW)                   OTH1_ALW,               /*기타수당1*/    ');
                             Sql.Add('                          SUM(OTH2_ALW)                   OTH2_ALW,               /*기타수당2*/    ');
                             Sql.Add('                          SUM(OTH3_ALW)                   OTH3_ALW,               /*기타수당3*/    ');
                             Sql.Add('                          SUM(OTHER_PY1)                  OTHER_PY1,              /*기타지급1*/    ');
                             Sql.Add('                          SUM(OTHER_PY2)                  OTHER_PY2,              /*기타지급2*/    ');
                             Sql.Add('                          SUM(TEEN_FEE)                   TEEN_FEE,               /*중고학자금*/   ');
                             Sql.Add('                          SUM(UNIV_SPRT)                  UNIV_SPRT,              /*대학학비보조*/ ');
                             Sql.Add('                          SUM(PRMT_ALW)                   PRMT_ALW,               /*업무보조비*/   ');
                             Sql.Add('                          SUM(HOLI_ALW)                   HOLI_ALW,               /*휴일근무수당*/ ');
                             Sql.Add('                          SUM(OT_ALW)                     OT_ALW,                 /*시간외수당*/   ');
                             Sql.Add('                          SUM(NGT_ALW)                    NGT_ALW,                /*야간근무수당*/ ');
                             Sql.Add('                          SUM(NNGT_ALW)                   NNGT_ALW,               /*통상야근수당*/ ');
                             Sql.Add('                          SUM(PTM_PTMPY)                  PTM_PTMPY,              /*시간제시간급*/ ');
                             Sql.Add('                          SUM(PTM_OTPY)                   PTM_OTPY,               /*시간제ＯＴ수당*/  ');
                             Sql.Add('                          SUM(BNS)                        BNS,                    /*상여금*/          ');
                             Sql.Add('                          SUM(SPC_BNS)                    SPC_BNS,                /*특별상여금*/      ');
                             Sql.Add('                          SUM(PTRAIN_MN)                  PTRAIN_MN,              /*체력단련비*/      ');
                             Sql.Add('                          SUM(ATT_ALW)                    ATT_ALW,                /*정근수당*/        ');
                             Sql.Add('                          SUM(INCNTIV)                    INCNTIV,                /*성과급*/          ');
                             Sql.Add('                          SUM(NOREST_ALW)                 NOREST_ALW,             /*연월차수당*/      ');
                             Sql.Add('                          SUM(PY_GATAX)                   PY_GATAX,               /*급여갑근세*/      ');
                             Sql.Add('                          SUM(PY_TAX_D)                   PY_TAX_D,               /*급여세액공제*/    ');
                             Sql.Add('                          SUM(PY_FUND_MN)                 PY_FUND_MN,             /*급여기금출연금*/  ');
                             Sql.Add('                          SUM(PY_GATAX_C)                 PY_GATAX_C,             /*갑근세징수액*/    ');
                             Sql.Add('                          SUM(PY_RES_TAX)                 PY_RES_TAX,             /*급여주민세*/      ');
                             Sql.Add('                          SUM(BNS_GATAX)                  BNS_GATAX,              /*상여갑근세*/      ');
                             Sql.Add('                          SUM(BNS_TAX_D)                  BNS_TAX_D,              /*상여세액공제*/    ');
                             Sql.Add('                          SUM(BNS_FUND_MN)                BNS_FUND_MN,            /*상여기금출연*/    ');
                             Sql.Add('                          SUM(BNS_GATAX_C)                BNS_GATAX_C,            /*상여갑근세징수*/  ');
                             Sql.Add('                          SUM(BNS_RES_TAX)                BNS_RES_TAX,            /*상여주민세*/      ');
                             Sql.Add('                          SUM(JAEH_SVG)                   JAEH_SVG,               /*재형저축*/        ');
                             Sql.Add('                          SUM(WKER_SVG)                   WKER_SVG,               /*근로자장기저축*/  ');
                             Sql.Add('                          SUM(RURAL_TAX)                  RURAL_TAX,              /*농어촌특별세*/    ');
                             Sql.Add('                          SUM(EXEMPT)                     EXEMPT,                 /*비과세*/          ');
                             Sql.Add('                          SUM(TEACH_MN)                   TEACH_MN,               /*교원공제금*/      ');
                             Sql.Add('                          SUM(TEACH_LND)                  TEACH_LND,              /*교원공제대출*/    ');
                             Sql.Add('                          SUM(NPEN_MONY)                  NPEN_MONY,              /*국민연금*/        ');
                             Sql.Add('                          SUM(CAREINS_MN)                 CAREINS_MN,             /*의료보험료*/      ');
                             Sql.Add('                          SUM(VILBNK_RPY)                 VILBNK_RPY,             /*마을금고상환*/    ');
                             Sql.Add('                          SUM(UNFEE_DED)                  UNFEE_DED,              /*노조회비*/        ');
                             Sql.Add('                          SUM(DON_DED)                    DON_DED,                /*기숙사비*/        ');
                             Sql.Add('                          SUM(LFUND_DED)                  LFUND_DED,              /*장기발전기금*/    ');
                             Sql.Add('                          SUM(ASCN_DED)                   ASCN_DED,               /*간호협회비*/      ');
                             Sql.Add('                          SUM(HAMSU_DED)                  HAMSU_DED,              /*함수회비*/        ');
                             Sql.Add('                          SUM(PARKI_DED)                  PARKI_DED,              /*주차요금*/        ');
                             Sql.Add('                          SUM(BNKLN_DED)                  BNKLN_DED,              /*은행대출상환*/    ');
                             Sql.Add('                          SUM(DONAT_MONY)                 DONAT_MONY,             /*기부금*/          ');
                             Sql.Add('                          SUM(OTH_TENNIS)                 OTH_TENNIS,             /*기타테니스*/      ');
                             Sql.Add('                          SUM(OTH_DR)                     OTH_DR,                 /*기타의국*/        ');
                             Sql.Add('                          SUM(OTH_INLAB)                  OTH_INLAB,              /*기타내과임상*/    ');
                             Sql.Add('                          SUM(OTH_D_MN1)                  OTH_D_MN1,              /*기타공제1*/       ');
                             Sql.Add('                          SUM(OTH_D_MN2)                  OTH_D_MN2,              /*기타공제2*/       ');
                             Sql.Add('                          SUM(DEPOSIT)                    DEPOSIT,                /*정산예치금*/      ');
                             Sql.Add('                          SUM(BOOK_MAGA)                  BOOK_MAGA,              /*도서잡지대*/      ');
                             Sql.Add('                          SUM(EMP_INS)                    EMP_INS,                /*고용보험*/        ');
                             Sql.Add('                          SUM(INDI_INS)                   INDI_INS,               /*산재보험*/        ');
                             Sql.Add('                          SUM(D_MONY_SUM)                 D_MONY_SUM,             /*공제액계*/        ');
                             Sql.Add('                          SUM(PY_T_SUM)                   PY_T_SUM,               /*급여총액*/        ');
                             Sql.Add('                          SUM(NETINCOM)                   NETINCOM,               /*실수령액*/        ');
                             Sql.Add('                          SUM(CREDIT_FS)                  CREDIT_FS,              /*채권가압류*/      ');
                             Sql.Add('                          SUM(ONWTCH_MN)                  ONWTCH_MN,              /*당직비*/          ');
                             Sql.Add('                          SUM(TVAC_BON)                   TVAC_BON,               /*명절휴가비*/      ');
                             Sql.Add('                          SUM(RSRCH_ALW)                  RSRCH_ALW,              /*연구보조비*/      ');
                             Sql.Add('                          SUM(NT_TEACH_S)                 NT_TEACH_S,             /*국고교원보조*/    ');
                             Sql.Add('                          SUM(FX_EDU_S)                   FX_EDU_S,               /*정액교육지원비*/  ');
                             Sql.Add('                          SUM(TEXT_RSRCH)                 TEXT_RSRCH,             /*교재연구비*/      ');
                             Sql.Add('                          SUM(PROF_RSRCH)                 PROF_RSRCH,             /*교수직연구비*/    ');
                             Sql.Add('                          SUM(PROF_DENBN)                 PROF_DENBN,             /*교수직치과성과급*/');
                             Sql.Add('                          SUM(TVAC_WKALW)                 TVAC_WKALW,             /*명절근무수당*/    ');
                             Sql.Add('                          SUM(SP_C_ALW)                   SP_C_ALW,               /*별정직책수당*/    ');
                             Sql.Add('                          SUM(SP_P_ALW)                   SP_P_ALW,               /*별정업무보조수당*/');
                             Sql.Add('                          SUM(SP_E_ALW)                   SP_E_ALW,               /*별정전문직수당*/  ');
                             Sql.Add('                          SUM(NORMAL_SAL)                 NORMAL_SAL              /*통상임금*/        ');
                             Sql.Add('                    FROM GBMOSALT                                                                     ');
                             Sql.Add('                   WHERE PY_DT BETWEEN ''20050201'' AND ' + '''' + Trim(sYMTo) + '31' + ''' ');
                             Sql.Add('                     AND JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + Trim(gJobtype) + ''')),JOBTYPE1_CD) ');
                             Sql.Add('                   GROUP BY ID ) A  GROUP BY ID ) B       ');
                         end;
                         Sql.Add('           WHERE A.ID = B.ID                                                                          ');
                         memo1.Text := Sql.Text;
                         ExecSql;
                    Finally
                    end;
               end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     DBGEH_CNT.DataSource := DS1;

     {처리결과 보여주기}
     CDSet1.First;
     for i := 1 to CDSet1.RecordCount do
     begin
          job := StrToInt(CDSet1JOBTYPE1_CD.Value);
          arrTot[job] := arrTot[job] + CDSet1CNT_TOT.Value; {직종별 인원수}
          arrTot[5]   := arrTot[5]   + CDSet1CNT_TOT.Value; {전체 인원수}
          CDset1.Next;
     end;
     CDSet1.First;

     pn_1.Caption := IntToStr(arrTot[1]);
     pn_2.Caption := IntToStr(arrTot[2]);
     pn_3.Caption := IntToStr(arrTot[3]);
     pn_4.Caption := IntToStr(arrTot[4]);
     pn_5.Caption := IntToStr(arrTot[5]);
end;

procedure TGB4000S.cbx_Jobtype_CdClick(Sender: TObject);
var
  i,j : Shortint;
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption   :=   (Sender as TCheckBox).Caption;
  SeqName      :=   (Sender as TCheckBox).Hint;
  arr_Pn[1,1]  :=   pn_Seq1.Caption;
  arr_Pn[1,2]  :=   pn_Seq1.Hint;
  arr_Pn[2,1]  :=   pn_Seq2.Caption;
  arr_Pn[2,2]  :=   pn_Seq2.Hint;
  arr_Pn[3,1]  :=   pn_Seq3.Caption;
  arr_Pn[3,2]  :=   pn_Seq3.Hint;
  arr_Pn[4,1]  :=   pn_Seq4.Caption;
  arr_Pn[4,2]  :=   pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];
  
  Index_String := '';
  for i :=1 to 4 do
  begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;
end;

procedure TGB4000S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_Id.Checked          := False; {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Nm.Checked          := False; {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False; {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  cbx_Cost_Unt_CD.Checked := False; {회계단위 Clear}
  cbx_Cost_Unt_CD.State   := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

procedure TGB4000S.bbt_PreviewClick(Sender: TObject);
var
  sYear : String;
begin
     sYear := sped_Year2.Text;
     gJobtype := JobType1Check( rg_Jobtype1.ItemIndex );


     GB4000R := TGB4000R.Create(Application);
     GB4000R.QuickRep1.PreviewInitialState := wsMaximized;
     with GB4000R do
     begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBYSALTT4000B                               |
//#|      Description     : 년별급여집계테이블을 조회한다. (GB4000B에서 필요함) |
//#|      AUTHOR          :                                                     |
//#|      Relational Table: GBYSALTT                                            |
//#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               Try
                    GASPLHS := TGASPLHS.Create(Application);
                    GASPLHS.Lbl_Message.Caption := '자료 출력 중입니다...';
                    GASPLHS.Show;
                    GASPLHS.Refresh;

                    Memo1.Text := '';
                    Sql.Clear;
                    Sql.Add('   SELECT    /*급여년도*/            A.PY_YR           PY_YR       ,        ');
                    Sql.Add('             /*개인번호*/            A.ID              ID          ,        ');
                    Sql.Add('             /* 직종구분 */          A.JOBTYPE1_CD     JOBTYPE1_CD ,        ');
                    Sql.Add('             /* 직종코드 */          A.JOBTYPE_CD      JOBTYPE_CD  ,        ');
                    Sql.Add('             /* 직급코드 */          A.POSRK_CD        POSRK_CD    ,        ');
                    Sql.Add('             /* 호봉코드 */          A.NEW_PYSTEP      NEW_PYSTEP  ,        ');
                    Sql.Add('             /* 직책코드 */          A.CU_DUTY_CD      CU_DUTY_CD  ,        ');
                    Sql.Add('             /* 회계단위 */          A.COST_UNT_CD     COST_UNT_CD ,        ');
                    Sql.Add('             /* 입사일자 */          A.IN_HOSPI_DT     IN_HOSPI_DT ,        ');
                    Sql.Add('             /*본봉100%*/            A.PYMT_HUND       PYMT_HUND   ,        ');
                    Sql.Add('             /*본봉*/                A.PYMT_BON        PYMT_BON    ,        ');
                    Sql.Add('             /*직책수당*/            A.DUTY_ALW        DUTY_ALW    ,        ');
                    Sql.Add('             /*직무수당*/            A.JOB_ALW         JOB_ALW     ,        ');
                    Sql.Add('             /*진료수당*/            A.TRT_ALW         TRT_ALW     ,        ');
                    Sql.Add('             /*지정진료수당*/        A.PRTRT_ALW       PRTRT_ALW   ,        ');
                    Sql.Add('             /*기술수당*/            A.TECH_ALW        TECH_ALW    ,        ');
                    Sql.Add('             /*출납수당*/            A.MNTR_ALW        MNTR_ALW    ,        ');
                    Sql.Add('             /*별정수당*/            A.SPEC_ALW        SPEC_ALW    ,        ');
                    Sql.Add('             /*감사수당*/            A.AUDT_ALW        AUDT_ALW    ,        ');
                    Sql.Add('             /*비서수당*/            A.SEC_ALW         SEC_ALW     ,        ');
                    Sql.Add('             /*반장수당*/            A.LDR_ALW         LDR_ALW     ,        ');
                    Sql.Add('             /*정액수당*/            A.FXMN_ALW        FXMN_ALW    ,        ');
                    Sql.Add('             /*장기근속수당*/        A.LTERM_ALW       LTERM_ALW   ,        ');
                    Sql.Add('             /*가계보조수당*/        A.LVSPRT_ALW      LVSPRT_ALW  ,        ');
                    Sql.Add('             /*급식보조비*/          A.MEAL_SPRT_M     MEAL_SPRT_M ,        ');
                    Sql.Add('             /*교통보조비*/          A.TRAF_SPRT_M     TRAF_SPRT_M ,        ');
                    Sql.Add('             /*가족수당*/            A.FAMLY_ALW       FAMLY_ALW   ,        ');
                    Sql.Add('             /*위험수당*/            A.DNGR_ALW        DNGR_ALW    ,        ');
                    Sql.Add('             /*대우수당*/            A.DWOO_ALW        DWOO_ALW    ,        ');
                    Sql.Add('             /*기타수당1*/           A.OTH1_ALW        OTH1_ALW    ,        ');
                    Sql.Add('             /*기타수당2*/           A.OTH2_ALW        OTH2_ALW    ,        ');
                    Sql.Add('             /*기타수당3*/           A.OTH3_ALW        OTH3_ALW    ,        ');
                    Sql.Add('             /*기타지급1*/           A.OTHER_PY1       OTHER_PY1   ,        ');
                    Sql.Add('             /*기타지급2*/           A.OTHER_PY2       OTHER_PY2   ,        ');
                    Sql.Add('             /*중고학자금*/          A.TEEN_FEE        TEEN_FEE    ,        ');
                    Sql.Add('             /*대학학비보조*/        A.UNIV_SPRT       UNIV_SPRT   ,        ');
                    Sql.Add('             /*업무보조비*/          A.PRMT_ALW        PRMT_ALW    ,        ');
                    Sql.Add('             /*휴일근무수당*/        A.HOLI_ALW        HOLI_ALW    ,        ');
                    Sql.Add('             /*시간외수당*/          A.OT_ALW          OT_ALW      ,        ');
                    Sql.Add('             /*야간근무수당*/        A.NGT_ALW         NGT_ALW     ,        ');
                    Sql.Add('             /*통상야근수당*/        A.NNGT_ALW        NNGT_ALW    ,        ');
                    Sql.Add('             /*시간제시간급*/        A.PTM_PTMPY       PTM_PTMPY   ,        ');
                    Sql.Add('             /*시간제ＯＴ수당*/      A.PTM_OTPY        PTM_OTPY    ,        ');
                    Sql.Add('             /*상여금*/              A.BNS             BNS         ,        ');
                    Sql.Add('             /*특별상여금*/          A.SPC_BNS         SPC_BNS     ,        ');
                    Sql.Add('             /*체력단련비*/          A.PTRAIN_MN       PTRAIN_MN   ,        ');
                    Sql.Add('             /*정근수당*/            A.ATT_ALW         ATT_ALW     ,        ');
                    Sql.Add('             /*성과급*/              A.INCNTIV         INCNTIV     ,        ');
                    Sql.Add('             /*연월차수당*/          A.NOREST_ALW      NOREST_ALW  ,        ');
                    Sql.Add('             /*급여갑근세*/          A.PY_GATAX        PY_GATAX    ,        ');
                    Sql.Add('             /*급여세액공제*/        A.PY_TAX_D        PY_TAX_D    ,        ');
                    Sql.Add('             /*급여기금출연금*/      A.PY_FUND_MN      PY_FUND_MN  ,        ');
                    Sql.Add('             /*갑근세징수액*/        A.PY_GATAX_C      PY_GATAX_C  ,        ');
                    Sql.Add('             /*급여주민세*/          A.PY_RES_TAX      PY_RES_TAX  ,        ');
                    Sql.Add('             /*상여갑근세*/          A.BNS_GATAX       BNS_GATAX   ,        ');
                    Sql.Add('             /*상여세액공제*/        A.BNS_TAX_D       BNS_TAX_D   ,        ');
                    Sql.Add('             /*상여기금출연*/        A.BNS_FUND_MN     BNS_FUND_MN ,        ');
                    Sql.Add('             /*상여갑근세징수*/      A.BNS_GATAX_C     BNS_GATAX_C ,        ');
                    Sql.Add('             /*상여주민세*/          A.BNS_RES_TAX     BNS_RES_TAX ,        ');
                    Sql.Add('             /*재형저축*/            A.JAEH_SVG        JAEH_SVG    ,        ');
                    Sql.Add('             /*근로자장기저축*/      A.WKER_SVG        WKER_SVG    ,        ');
                    Sql.Add('             /*농어촌특별세*/        A.RURAL_TAX       RURAL_TAX   ,        ');
                    Sql.Add('             /*비과세*/              A.EXEMPT          EXEMPT      ,        ');
                    Sql.Add('             /*교원공제금*/          A.TEACH_MN        TEACH_MN    ,        ');
                    Sql.Add('             /*교원공제대출*/        A.TEACH_LND       TEACH_LND   ,        ');
                    Sql.Add('             /*국민연금*/            A.NPEN_MONY       NPEN_MONY   ,        ');
                    Sql.Add('             /*의료보험료*/          A.CAREINS_MN      CAREINS_MN  ,        ');
                    Sql.Add('             /*마을금고상환*/        A.VILBNK_RPY      VILBNK_RPY  ,        ');
                    Sql.Add('             /*노조회비*/            A.UNFEE_DED       UNFEE_DED   ,        ');
                    Sql.Add('             /*기숙사비*/            A.DON_DED         DON_DED     ,        ');
                    Sql.Add('             /*장기발전기금*/        A.LFUND_DED       LFUND_DED   ,        ');
                    Sql.Add('             /*간호협회비*/          A.ASCN_DED        ASCN_DED    ,        ');
                    Sql.Add('             /*함수회비*/            A.HAMSU_DED       HAMSU_DED   ,        ');
                    Sql.Add('             /*주차요금*/            A.PARKI_DED       PARKI_DED   ,        ');
                    Sql.Add('             /*은행대출상환*/        A.BNKLN_DED       BNKLN_DED   ,        ');
                    Sql.Add('             /*기부금*/              A.DONAT_MONY      DONAT_MONY  ,        ');
                    Sql.Add('             /*기타테니스*/          A.OTH_TENNIS      OTH_TENNIS  ,        ');
                    Sql.Add('             /*기타의국*/            A.OTH_DR          OTH_DR      ,        ');
                    Sql.Add('             /*기타내과임상*/        A.OTH_INLAB       OTH_INLAB   ,        ');
                    Sql.Add('             /*기타공제1*/           A.OTH_D_MN1       OTH_D_MN1   ,        ');
                    Sql.Add('             /*기타공제2*/           A.OTH_D_MN2       OTH_D_MN2   ,        ');
                    Sql.Add('             /*정산예치금*/          A.DEPOSIT         DEPOSIT     ,        ');
                    Sql.Add('             /*도서잡지대*/          A.BOOK_MAGA       BOOK_MAGA   ,        ');
                    Sql.Add('             /*고용보험*/            A.EMP_INS         EMP_INS     ,        ');
                    Sql.Add('             /*산재보험*/            A.INDI_INS        INDI_INS    ,        ');
                    Sql.Add('             /*공제액계*/            A.D_MONY_SUM      D_MONY_SUM  ,        ');
                    Sql.Add('             /*급여총액*/            A.PY_T_SUM        PY_T_SUM    ,        ');
                    Sql.Add('             /*실수령액*/            A.NETINCOM        NETINCOM    ,        ');
                    Sql.Add('             /*채권가압류*/          A.CREDIT_FS       CREDIT_FS   ,        ');
                    Sql.Add('             /*당직비*/              A.ONWTCH_MN       ONWTCH_MN   ,        ');
                    Sql.Add('             /*명절휴가비*/          A.TVAC_BON        TVAC_BON    ,        ');
                    Sql.Add('             /*연구보조비*/          A.RSRCH_ALW       RSRCH_ALW   ,        ');
                    Sql.Add('             /*국고교원보조*/        A.NT_TEACH_S      NT_TEACH_S  ,        ');
                    Sql.Add('             /*정액교육지원비*/      A.FX_EDU_S        FX_EDU_S    ,        ');
                    Sql.Add('             /*교재연구비*/          A.TEXT_RSRCH      TEXT_RSRCH  ,        ');
                    Sql.Add('             /*교수직연구비*/        A.PROF_RSRCH      PROF_RSRCH  ,        ');
                    Sql.Add('             /*교수직치과성과급*/    A.PROF_DENBN      PROF_DENBN  ,        ');
                    Sql.Add('             /*명절근무수당*/        A.TVAC_WKALW      TVAC_WKALW  ,        ');
                    Sql.Add('             /*별정직책수당*/        A.SP_C_ALW        SP_C_ALW    ,        ');
                    Sql.Add('             /*별정업무보조수당*/    A.SP_P_ALW        SP_P_ALW    ,        ');
                    Sql.Add('             /*별정전문직수당*/      A.SP_E_ALW        SP_E_ALW    ,        ');
                    Sql.Add('             /*통상임금*/            A.NORMAL_SAL      NORMAL_SAL  ,        ');
                    Sql.Add('             /*성명*/                B.NM              NM          ,        ');
                    Sql.Add('             /*주민등록번호*/        B.SSN             SSN                  ');
                    Sql.Add('     FROM GBYSALTT A, GBSALBCT B                                            ');
                    Sql.Add('    WHERE A.PY_YR    = ' + '''' + sYear + ''' ');
                    Sql.Add('      AND A.JOBTYPE1_CD = ISNULL(ltrim(rtrim(' + '''' + gJobtype + ''')), A.JOBTYPE1_CD)  ');
                    Sql.Add('      AND B.ID = A.ID                                                      ');
                    if Trim(Index_String) <> '' then
                    Sql.Add('    ORDER BY ' + Index_String);
                    Memo1.Text := Sql.Text;
                    open;
               Finally
                    GASPLHS.Hide;
                    GASPLHS.Free;
               end;
               {출력순서를 지정함}
               //CDSet1.IndexName := pn_Seq1.Hint + pn_Seq2.Hint;
          end;

          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다.');
               GB4000R.Close;
               GB4000R.Free;
               Screen.Cursor := crArrow;
               Exit;
          end;
     end;

     {  system-date를 가져와서 레포트에 찍는 루틴}
     GBDMS.CDSet_Sysdate.Active := True;
     GB4000R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     GB4000R.qrlb_YYYY.Caption := sYear;

     {출력순서를 레포트에 보여주는 부분}
     GB4000R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
                                    + pn_Seq2.Caption + '  '
                                    + pn_Seq3.Caption;

     if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
          GB4000R.QuickRep1.Preview
     else
          GB4000R.QuickRep1.Print;
     GB4000R.Close;
end;

procedure TGB4000S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
