unit GB2520T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, Db,
   DBCtrls, DBGrids, Spin, Qrctrls, ADODB, QRExport, sButtonControl,
  sCustomButton; //sButtonControl, sCustomButton,
   //sBitBtn;

type
   TGB2520S = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      ed_Comment: TEdit;
      Label2: TLabel;
      rg_Jobtype1: TRadioGroup;
      cbxMsg: TComboBox;
      CDSet_List: TADOQuery;
      StatusBar1: TStatusBar;
      Panel3: TPanel;
      Label4: TLabel;
      rg_Print_File: TRadioGroup;
      GroupBox1: TGroupBox;
      Label42: TLabel;
      Label45: TLabel;
      dblcbx_Pycd: TDBLookupComboBox;
      dblcbx_Hospi_Cls: TDBLookupComboBox;
      mskYM: TMaskEdit;
      spbt_YM: TSpinButton;
      cbxList: TComboBox;
      rg_Gubn: TRadioGroup;
      rg_PersonPerPage: TRadioGroup;
      rg_PayGB: TRadioGroup;
      Panel4: TPanel;
      gb_Type: TRadioGroup;
      pn_Personal: TPanel;
      lb_Jobtype: TLabel;
      lb_PosrkCd: TLabel;
      lb_NewPystep: TLabel;
      lb_CostUntNm: TLabel;
      lb_Id: TLabel;
      Label81: TLabel;
      lb_Ssn: TLabel;
      Label1: TLabel;
      ed_Id: TEdit;
      bbt_Id: TBitBtn;
      pn_Ssn: TPanel;
      pn_Nm: TPanel;
      pn_JobNm: TPanel;
      pn_PosrkNm: TPanel;
      pn_Pystep: TPanel;
      pn_CostUntNm: TPanel;
      pn_InHospiDt: TPanel;
      Panel5: TPanel;
      pn_Cost: TPanel;
      Label8: TLabel;
      Panel6: TPanel;
      cbx_CostNm: TComboBox;
      Panel7: TPanel;
      gbx_1310B: TGroupBox;
      lb_PrintSort: TLabel;
      lb_Temp1: TLabel;
      lb_Temp2: TLabel;
      cbx_Jobtype_Cd: TCheckBox;
      cbx_Id: TCheckBox;
      pn_Seq1: TPanel;
      pn_Seq2: TPanel;
      pn_Seq3: TPanel;
      cbx_New_Pystep: TCheckBox;
      cbx_Cost_Unt_Cd: TCheckBox;
      cbx_Ssn: TCheckBox;
      bbt_Cancel: TBitBtn;
      bbt_NmEdit: TBitBtn;
      Memo1: TMemo;
      bbt_Preview: TsBitBtn;
      bbt_Print: TsBitBtn;
      bbt_Exit: TsBitBtn;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_PrintClick(Sender: TObject);
      procedure ed_IDExit(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure cbx_Jobtype_CdClick(Sender: TObject);
      procedure bbt_CancelClick(Sender: TObject);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure bbt_IdClick(Sender: TObject);
      procedure ed_IdChange(Sender: TObject);
      procedure bbt_NmEditClick(Sender: TObject);
      procedure cbxListChange(Sender: TObject);
      procedure cbxListEnter(Sender: TObject);
      procedure cbxListKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcbx_Hospi_ClsClick(Sender: TObject);
      procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dblcbx_PycdClick(Sender: TObject);
      procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure mskYMEnter(Sender: TObject);
      procedure mskYMKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure rg_Jobtype1Click(Sender: TObject);
      procedure spbt_YMDownClick(Sender: TObject);
      procedure spbt_YMUpClick(Sender: TObject);
      procedure cbxMsgChange(Sender: TObject);
      procedure gb_TypeClick(Sender: TObject);
      procedure cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
      procedure rg_PayGBClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
   private
      SeqCaption, SeqName, Index_String: string; {출력순서를 받기위한 변수}
      gJobtype: string; {급여지급처리 직종을 위한 변수}
      st_DeptCd: TStringList; // 책임회계단위 CODE List
      procedure prEnabled(); {자료만 출력하기 위한 프로시져}
      procedure prEnabled2(); {연월차 출력시 위한 프로시져}
      { Private declarations }
   public
      { Public declarations }
      sField: string;
   end;

var
   GB2520S: TGB2520S;

implementation

uses mUtils, GBDMT, GB2522B, GB2521B, GB2523B, GB2524B, GB2521T,
   mPayList, PGAMAIN, GASPLHT, GB2521_1B, GB2525B;

{$R *.DFM}

procedure TGB2520S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
      GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
   GBDMS.CDSet_Sysdate.Active := False;

   st_DeptCd := TStringList.Create;
   // 책임회계단위 추가
   if GBDMS.CDSet098.Active = False then
      GBDMS.CDSet098.Active := True;
   if GBDMS.CDSet_Py_Kind.Active = False then
      GBDMS.CDSet_Py_Kind.Active := True;
   if GBDMS.CDSet101.Active = False then
      GBDMS.CDSet101.Active := True;
   with GBDMS.CDSet098 do
   begin
      First;
      while not Eof do
      begin
         cbx_CostNm.Items.Add(FieldByName('CODNAME').AsString);
         st_DeptCd.Add(FieldByName('CCD').AsString);
         Next;
      end;
   end;
   cbx_CostNm.ItemIndex := 0;

   {항목명을 입력하는 폼을 미리 생성시켜 둔다}
   GB2521S := TGB2521S.Create(Application);

   cbxMsg.ItemIndex := 0;
end;

procedure TGB2520S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2520S := nil;
   Action := caFree;
end;

procedure TGB2520S.bbt_ExitClick(Sender: TObject);
begin
   // 폼을 닫는다.
   Close;
end;

procedure TGB2520S.bbt_PrintClick(Sender: TObject);
var
   sDate, sNorestY: string;
   fTmp: TForm;
begin
   {조회 일자 받아오기}
   sDate := fnDateChk(0, mskYM, cbxList, CDSet_List);
   if sDate = '' then
      exit;

   if gb_Type.ItemIndex = 1 then // 부서별 출력
   begin
      if cbx_CostNm.ItemIndex < 0 then
      begin
         ShowMessage('부서를 선택하여 주십시요!');
         Exit;
      end;
   end
   else if gb_Type.ItemIndex = 2 then // 개인별 출력
   begin
      if Length(ed_ID.Text) < 5 then
      begin
         ShowMessage('개인번호를 제대로 입력하여 주십시요!');
         Exit;
      end;
   end;

   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;

      {직종판단함수 Call - mUtils}
      gJobtype := JobType1_3_NCheck(rg_JobType1.ItemIndex);         //JobType1_3Check
      // 연월차 연도
      sNorestY := IntToStr(StrToInt(Copy(sDate, 1, 4)) - 1);

      if rg_PayGB.ItemIndex = 0 then
      begin

         if rg_Print_File.ItemIndex = 0 then {월별급여를 선택했을 시}
         begin
            if (gJobtype = '1') or (gJobtype = '5') then {일반직을 선택했을 시}
            begin
               GB2525R := TGB2525R.Create(Application);
               GB2525R.QuickRep1.PreviewInitialState := wsMaximized;
               GB2525R.QRLabel1.Caption := '월 급여 지급명세서';
               {출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {연월차 출력시 필요 자료만 출력 되도록}
               //if rg_PayGB.ItemIndex = 1 Then
               //  prEnabled2;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2525R.DetailBand1.Height := GB2521R.QuickRep1.Height - GB2521R.DetailBand1.ChildBand.Height;
               end;

               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        : gba_sel_GBMOSALT2520                                |
               //#|      Description     : 급여개인봉투 출력                                   |
               //#|      Relational Table: GBMOSALT                                            |
               //#|      AUTHOR          : 야정호/수정자 김대현                                |
               //#+----------------------------------------------------------------------------+
               with GB2525R do
               begin
                  with CDSet1 do
                  begin
                    Sql.Clear;
                    Sql.BeginUpdate;
                    Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                    Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                    Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                    Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                    Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                    Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                    Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                    Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                    Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                    Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                    Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                    Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                    Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                    Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                    Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                    Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                    Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                    Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                    Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                    Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                    Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
{전담수당:2008-01-14}   Sql.Add('                   /*전담수당*/                    A.JD_ALW                JD_ALW,         ');
                    Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                    Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                    Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                    Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                    Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                    Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                    Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                    Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                    Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                    Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                    Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                    Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                    Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                    Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                    Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                    Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                    Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                    Sql.Add('                   /*기타지급2*/   (A.OTHER_PY2 + A.BOOK_MAGA)             OTHER_PY2,      ');
                    Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                    Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                    Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                    Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                    Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                    Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                    Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                    Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                    Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                    Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                    Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                    Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                    Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                    Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                    Sql.Add('                   /*보전수당*/                    A.NOREST_ALW            NOREST_ALW ,    ');
                    Sql.Add('                   /*보전수당*/                    A.NPEN_DCSN             NPEN_DCSN ,     ');
                    Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                    Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                    Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                    Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                    Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                    Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                    Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                    Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                    Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                    Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                    Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                    Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                    Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                    Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                    Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                    Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                    Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                    Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                    Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                    Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                    Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                    Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                    Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                    Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                    Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                    Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                    Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                    Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                    Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                    Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                    Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                    Sql.Add('                                                                    THEN 5000              ');
                    Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                    Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                    Sql.Add('                                                                    THEN 10000             ');
                    Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                    Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                    Sql.Add('                                                                    THEN 10000             ');
                    Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                    Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                    Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                    Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                    Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                    Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                    Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                    Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                    Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                    Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                    Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                    Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                    Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                    Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                    Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                    Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                    Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                    Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                    Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                    Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                    Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                    Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                    Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                    Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                    Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                    Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                    Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                    Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                    Sql.Add('                   /*보육수당*/                    A.HEALTH_ALW            HEALTH_ALW,     ');
                    Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                    Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                    Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                    Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                    Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,    ');
                    Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,     ');
                    Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,    ');
                    Sql.Add('                   /*토요진료수당(전공의,교수직)*/ A.UNFEE_MN              UNFEE_MN,       ');
                    Sql.Add('                   /*노조기금(2006-09-23 소급때 발생)*/ A.CON_TRT_ALW      CON_TRT_ALW,    ');
                    Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                    Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                    Sql.Add('    WHERE 1    =    1  ');
                    if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                    if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                    if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                    if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                    if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                    if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                            ''', A.COST_UNT_CD)  ');
                    Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
//                    Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                        //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                    if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                    Sql.EndUpdate;
                    Memo1.Text := '';
                    Memo1.Text := Sql.Text;
                    Open;
                  end;
                  //if rg_PayGB.ItemIndex = 1 then // 급여구분(연월차) 출력
                  //  EP1.SelectRPC.Params.ParamByName('iNOREST_YR').Value := sNorestY;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2525R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2525R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then GB2521R.qrlb_M.Enabled := False;
                  GB2525R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2521R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2521R.lbl_T1.Caption := GB2521S.ed_A_T1.Text;
                  //GB2521R.lbl_T2.Caption := GB2521S.ed_A_T2.Text;
                  //GB2521R.lbl_G1.Caption := GB2521S.ed_A_G1.Text;
                  //GB2521R.lbl_G2.Caption := GB2521S.ed_A_G2.Text;

                  {항목 배경색 설정}
                  if rg_Gubn.ItemIndex = 1 then
                  begin
                     //GB2521R.lbl_T1.Color := clWhite;
                     //GB2521R.lbl_T2.Color := clWhite;
                     //GB2521R.lbl_G1.Color := clWhite;
                     //GB2521R.lbl_G2.Color := clWhite;
                  end;

                  {코멘트를 출력시키는 루틴}
                  GB2525R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2525R.QuickRep1.Preview
                  else
                     GB2525R.QuickRep1.Print;
               end;
               GB2525R.Close;
            end
            else if gJobtype = '2' then {전공의를 선택하면}
            begin
               GB2522R := TGB2522R.Create(Application);
               GB2522R.QuickRep1.PreviewInitialState := wsMaximized;
               GB2522R.QRLabel1.Caption := '월 급여 지급명세서';
               //{출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {연월차 출력시 필요 자료만 출력 되도록}
               //if rg_PayGB.ItemIndex = 1 Then
               //  prEnabled2;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2522R.DetailBand1.Height := GB2522R.QuickRep1.Height - GB2522R.DetailBand1.ChildBand.Height;
               end;

               with GB2522R do
               begin
                  with CDSet1 do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                     Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                     Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                     Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                     Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                     Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                     Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                     Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                     Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                     Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                     Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                     Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                     Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                     Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                     Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                     Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                     Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                     Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                     Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                     Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                     Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                     Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                     Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                     Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                     Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                     Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                     Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                     Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                     Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                     Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                     Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                     Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                     Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                     Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                     Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                     Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                     Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                     Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                     Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                     Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                     Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                     Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                     Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                     Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                     Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                     Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                     Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                     Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                     Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                     Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                     Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                     Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                     Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                     Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                     Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                     Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                     Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                     Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                     Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                     Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                     Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                     Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                     Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                     Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                     Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                     Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                     Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                     Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                     Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                     Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                     Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                     Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                     Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                     Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                     Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                     Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                     Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                     Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                     Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                     Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                     Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                     Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                     Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                     Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                     Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 5000              ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                     Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                     Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                     Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                     Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                     Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                     Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                     Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                     Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                     Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                     Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                     Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                     Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                     Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                     Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                     Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                     Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                     Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                     Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                     Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                     Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                     Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                     Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                     Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                     Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                     Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                     Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                     Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                     Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                     Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                     Sql.Add('                   /*보육수당*/                    A.HEALTH_ALW            HEALTH_ALW,     ');                     
                     Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.UNFEE_MN              UNFEE_MN,       ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
                     Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                     Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                     Sql.Add('    WHERE 1    =    1  ');
                     if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                     if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                     if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                     if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                     if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                     if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                           ''', A.COST_UNT_CD)  ');
                     Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                     //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                     Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                     if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                     Sql.EndUpdate;
                     Memo1.Text := '';
                     Memo1.Text := Sql.Text;
                     Open;
                  end;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2522R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2522R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then GB2522R.qrlb_M.Enabled := False;
                  GB2522R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2522R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2522R.lbl_T1.Caption := GB2521S.ed_B_T1.Text;
                  {항목 배경색 설정}
                  //if rg_Gubn.ItemIndex = 1 Then
                  //     GB2522R.lbl_T1.Color := clWhite;

                  {코멘트를 출력시키는 루틴}
                  GB2522R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2522R.QuickRep1.Preview
                  else
                     GB2522R.QuickRep1.Print;
               end;
               GB2522R.Close;
            end
            else if gJobtype = '3' then {교수직을 선택하면}
            begin
               GB2523R := TGB2523R.Create(Application);
               GB2523R.QuickRep1.PreviewInitialState := wsMaximized;
               {출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2523R.DetailBand1.Height := GB2523R.QuickRep1.Height - GB2523R.DetailBand1.ChildBand.Height;
               end;

               with GB2523R do
               begin
                  with CDSet1 do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                     Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                     Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                     Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                     Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                     Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                     Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                     Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                     Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                     Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                     Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                     Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                     Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                     Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                     Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                     Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                     Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                     Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                     Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                     Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                     Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                     Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                     Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                     Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                     Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                     Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                     Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                     Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                     Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                     Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                     Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                     Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                     Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                     Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                     Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                     Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                     Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                     Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                     Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                     Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                     Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                     Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                     Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                     Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                     Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                     Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                     Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                     Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                     Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                     Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                     Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                     Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                     Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                     Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                     Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                     Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                     Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                     Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                     Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                     Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                     Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                     Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                     Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                     Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                     Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                     Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                     Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                     Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                     Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                     Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                     Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                     Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                     Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                     Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                     Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                     Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                     Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                     Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                     Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                     Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                     Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                     Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                     Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                     Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                     Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 5000              ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                     Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                     Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                     Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                     Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                     Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                     Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                     Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                     Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                     Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                     Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                     Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                     Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                     Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                     Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                     Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                     Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                     Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                     Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                     Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                     Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                     Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                     Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                     Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                     Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                     Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                     Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                     Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                     Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                     Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                     Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.UNFEE_MN              UNFEE_MN,       ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.EM_DANG_ALW           EM_DANG_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.IM_DANG_ALW           IM_DANG_ALW,   ');
                     Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                     Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                     Sql.Add('    WHERE 1    =    1  ');
                     if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                     if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                     if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                     if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                     if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                     if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                           ''', A.COST_UNT_CD)  ');
                     Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                     //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                     Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                     if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                     Sql.EndUpdate;
                     Memo1.Text := '';
                     Memo1.Text := Sql.Text;
                     Open;
                  end;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2523R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2523R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  //if StrToInt(Copy(sDate,5,2)) = 12 then GB2523R.qrlb_M.Enabled := False;
                  GB2523R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2523R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2523R.lbl_T1.Caption := GB2521S.ed_C_T1.Text;
                  //GB2523R.lbl_T2.Caption := GB2521S.ed_C_T2.Text;
                  //GB2523R.lbl_G1.Caption := GB2521S.ed_C_G1.Text;
                  {항목 배경색 설정}
                  if rg_Gubn.ItemIndex = 1 then
                  begin
                     //GB2523R.lbl_T1.Color := clWhite;
                     //GB2523R.lbl_T2.Color := clWhite;
                     //GB2523R.lbl_G1.Color := clWhite;
                  end;

                  {코멘트를 출력시키는 루틴}
                  GB2523R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2523R.QuickRep1.Preview
                  else
                     GB2523R.QuickRep1.Print;
               end;
               GB2523R.Close;
            end
            else {시간제를 선택했을 시}
            begin
               GB2524R := TGB2524R.Create(Application);
               GB2524R.QuickRep1.PreviewInitialState := wsMaximized;
               {출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {연월차 출력시 필요 자료만 출력 되도록}
               //if rg_PayGB.ItemIndex = 1 Then
               //  prEnabled2;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2524R.DetailBand1.Height := GB2524R.QuickRep1.Height - GB2524R.DetailBand1.ChildBand.Height;
               end;

               with GB2524R do
               begin
                  with CDSet1 do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                     Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                     Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                     Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                     Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                     Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                     Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                     Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                     Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                     Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                     Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                     Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                     Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                     Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                     Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                     Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                     Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                     Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                     Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                     Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                     Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                     Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                     Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                     Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                     Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                     Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                     Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                     Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                     Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                     Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                     Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                     Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                     Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                     Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                     Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                     Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                     Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                     Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                     Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                     Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                     Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                     Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                     Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                     Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                     Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                     Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                     Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                     Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                     Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                     Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                     Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                     Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                     Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                     Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                     Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                     Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                     Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                     Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                     Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                     Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                     Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                     Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                     Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                     Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                     Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                     Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                     Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                     Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                     Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                     Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                     Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                     Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                     Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                     Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                     Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                     Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                     Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                     Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                     Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                     Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                     Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                     Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                     Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                     Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                     Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 5000              ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                     Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                     Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                     Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                     Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                     Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                     Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                     Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                     Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                     Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                     Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                     Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                     Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                     Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                     Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                     Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                     Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                     Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                     Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                     Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                     Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                     Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                     Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                     Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                     Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                     Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                     Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                     Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                     Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                     Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                     Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.EM_DANG_ALW           EM_DANG_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.IM_DANG_ALW           IM_DANG_ALW,   ');
                     Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                     Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                     Sql.Add('    WHERE 1    =    1  ');
                     if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                     if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                     if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                     if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                     if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                     if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                           ''', A.COST_UNT_CD)  ');
                     Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                     //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                     Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                     if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                     Sql.EndUpdate;
                     Memo1.Text := '';
                     Memo1.Text := Sql.Text;
                     Open;
                  end;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2524R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2524R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  GB2524R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if (StrToInt(Copy(sDate,5,2))) = 12 then GB2524R.qrlb_M.Enabled := False;
                  //GB2524R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate,5,2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2524R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2524R.lbl_T1.Caption := GB2521S.ed_D_T1.Text;
                  //GB2524R.lbl_T2.Caption := GB2521S.ed_D_T2.Text;
                  //GB2524R.lbl_G1.Caption := GB2521S.ed_D_G1.Text;
                  //GB2524R.lbl_G2.Caption := GB2521S.ed_D_G2.Text;
                  {항목 배경색 설정}
                  if rg_Gubn.ItemIndex = 1 then
                  begin
                     //GB2524R.lbl_T1.Color := clWhite;
                     //GB2524R.lbl_T2.Color := clWhite;
                     //GB2524R.lbl_G1.Color := clWhite;
                     //GB2524R.lbl_G2.Color := clWhite;
                  end;

                  {코멘트를 출력시키는 루틴}
                  GB2524R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2524R.QuickRep1.Preview
                  else
                     GB2524R.QuickRep1.Print;
               end;
               GB2524R.Close;
            end;
         end
         else {소급화일을 선택한 경우}
         begin
            if (gJobtype = '1') or (gJobtype = '5') then {일반직을 선택했을 시}
            begin
               GB2521R := TGB2521R.Create(Application);
               GB2521R.QuickRep1.PreviewInitialState := wsMaximized;
               GB2521R.QRLabel1.Caption := '월 소급 지급명세서';
               {출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {연월차 출력시 필요 자료만 출력 되도록}
               //if rg_PayGB.ItemIndex = 1 Then
               //  prEnabled2;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2521R.DetailBand1.Height := GB2521R.QuickRep1.Height - GB2521R.DetailBand1.ChildBand.Height;
               end;

               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        : gba_sel_GBMOSALT2520                                |
               //#|      Description     : 급여개인봉투 출력                                   |
               //#|      Relational Table: GBMOSALT                                            |
               //#|      AUTHOR          : 야정호/수정자 김대현                                |
               //#+----------------------------------------------------------------------------+
               with GB2521R do
               begin
                  with CDSet1 do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                     Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                     Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                     Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                     Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                     Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                     Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                     Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                     Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                     Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                     Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                     Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                     Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                     Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                     Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                     Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                     Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                     Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                     Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                     Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                     Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                     Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                     Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                     Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                     Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                     Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                     Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                     Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                     Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                     Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                     Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                     Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                     Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                     Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                     Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                     Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                     Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                     Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                     Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                     Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                     Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                     Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                     Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                     Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                     Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                     Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                     Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                     Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                     Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                     Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                     Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                     Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                     Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                     Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                     Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                     Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                     Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                     Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                     Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                     Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                     Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                     Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                     Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                     Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                     Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                     Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                     Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                     Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                     Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                     Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                     Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                     Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                     Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                     Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                     Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                     Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                     Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                     Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                     Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                     Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                     Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                     Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                     Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                     Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                     Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 5000              ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                     Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                     Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                     Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                     Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                     Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                     Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                     Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                     Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                     Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                     Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                     Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                     Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                     Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                     Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                     Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                     Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                     Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                     Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                     Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                     Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                     Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                     Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                     Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                     Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                     Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                     Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                     Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                     Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                     Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                     Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
                     Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                     Sql.Add('     FROM GBSASOCT A, CCDEPART B                                                           ');
                     Sql.Add('    WHERE 1    =    1  ');
                     if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                     if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                     if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                     if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                     if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                     if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                           ''', A.COST_UNT_CD)  ');
                     Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                     //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                     Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                     if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                     Sql.EndUpdate;
                     Memo1.Text := '';
                     Memo1.Text := Sql.Text;
                     Open;
                  end;
                  //if rg_PayGB.ItemIndex = 1 then // 급여구분(연월차) 출력
                  //  EP1.SelectRPC.Params.ParamByName('iNOREST_YR').Value := sNorestY;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2521R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2521R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then GB2521R.qrlb_M.Enabled := False;
                  GB2521R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2521R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2521R.lbl_T1.Caption := GB2521S.ed_A_T1.Text;
                  //GB2521R.lbl_T2.Caption := GB2521S.ed_A_T2.Text;
                  //GB2521R.lbl_G1.Caption := GB2521S.ed_A_G1.Text;
                  //GB2521R.lbl_G2.Caption := GB2521S.ed_A_G2.Text;

                  {항목 배경색 설정}
                  if rg_Gubn.ItemIndex = 1 then
                  begin
                     //GB2521R.lbl_T1.Color := clWhite;
                     //GB2521R.lbl_T2.Color := clWhite;
                     //GB2521R.lbl_G1.Color := clWhite;
                     //GB2521R.lbl_G2.Color := clWhite;
                  end;

                  {코멘트를 출력시키는 루틴}
                  GB2521R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2521R.QuickRep1.Preview
                  else
                     GB2521R.QuickRep1.Print;
               end;
               GB2521R.Close;
            end
            else if gJobtype = '2' then {전공의를 선택하면}
            begin
               GB2522R := TGB2522R.Create(Application);
               GB2522R.QuickRep1.PreviewInitialState := wsMaximized;
               GB2522R.QRLabel1.Caption := '월 소급 지급명세서';
               //{출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {연월차 출력시 필요 자료만 출력 되도록}
               //if rg_PayGB.ItemIndex = 1 Then
               //  prEnabled2;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2522R.DetailBand1.Height := GB2522R.QuickRep1.Height - GB2522R.DetailBand1.ChildBand.Height;
               end;

               with GB2522R do
               begin
                  with CDSet1 do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                     Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                     Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                     Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                     Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                     Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                     Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                     Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                     Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                     Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                     Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                     Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                     Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                     Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                     Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                     Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                     Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                     Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                     Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                     Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                     Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                     Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                     Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                     Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                     Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                     Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                     Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                     Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                     Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                     Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                     Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                     Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                     Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                     Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                     Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                     Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                     Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                     Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                     Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                     Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                     Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                     Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                     Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                     Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                     Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                     Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                     Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                     Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                     Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                     Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                     Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                     Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                     Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                     Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                     Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                     Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                     Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                     Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                     Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                     Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                     Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                     Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                     Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                     Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                     Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                     Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                     Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                     Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                     Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                     Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                     Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                     Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                     Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                     Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                     Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                     Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                     Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                     Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                     Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                     Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                     Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                     Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                     Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                     Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                     Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 5000              ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                     Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                     Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                     Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                     Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                     Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                     Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                     Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                     Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                     Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                     Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                     Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                     Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                     Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                     Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                     Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                     Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                     Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                     Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                     Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                     Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                     Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                     Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                     Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                     Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                     Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                     Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                     Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                     Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                     Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                     Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
                     Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                     Sql.Add('     FROM GBSASOCT A, CCDEPART B                                                           ');
                     Sql.Add('    WHERE 1    =    1  ');
                     if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                     if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                     if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                     if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                     if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                     if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                           ''', A.COST_UNT_CD)  ');
                     Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                     //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                     Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                     if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                     Sql.EndUpdate;
                     Memo1.Text := '';
                     Memo1.Text := Sql.Text;
                     Open;
                  end;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2522R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2522R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then GB2522R.qrlb_M.Enabled := False;
                  GB2522R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2522R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2522R.lbl_T1.Caption := GB2521S.ed_B_T1.Text;
                  {항목 배경색 설정}
                  //if rg_Gubn.ItemIndex = 1 Then
                  //     GB2522R.lbl_T1.Color := clWhite;

                  {코멘트를 출력시키는 루틴}
                  GB2522R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2522R.QuickRep1.Preview
                  else
                     GB2522R.QuickRep1.Print;
               end;
               GB2522R.Close;
            end
            else if gJobtype = '3' then {교수직을 선택하면}
            begin
               GB2523R := TGB2523R.Create(Application);
               GB2523R.QuickRep1.PreviewInitialState := wsMaximized;
               {출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2523R.DetailBand1.Height := GB2523R.QuickRep1.Height - GB2523R.DetailBand1.ChildBand.Height;
               end;

               with GB2523R do
               begin
                  with CDSet1 do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                     Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                     Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                     Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                     Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                     Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                     Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                     Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                     Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                     Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                     Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                     Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                     Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                     Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                     Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                     Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                     Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                     Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                     Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                     Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                     Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                     Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                     Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                     Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                     Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                     Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                     Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                     Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                     Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                     Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                     Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                     Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                     Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                     Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                     Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                     Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                     Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                     Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                     Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                     Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                     Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                     Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                     Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                     Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                     Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                     Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                     Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                     Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                     Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                     Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                     Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                     Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                     Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                     Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                     Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                     Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                     Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                     Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                     Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                     Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                     Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                     Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                     Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                     Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                     Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                     Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                     Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                     Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                     Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                     Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                     Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                     Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                     Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                     Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                     Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                     Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                     Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                     Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                     Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                     Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                     Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                     Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                     Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                     Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                     Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 5000              ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                     Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                     Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                     Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                     Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                     Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                     Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                     Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                     Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                     Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                     Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                     Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                     Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                     Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                     Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                     Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                     Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                     Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                     Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                     Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                     Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                     Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                     Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                     Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                     Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                     Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                     Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                     Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                     Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                     Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                     Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.EM_DANG_ALW           EM_DANG_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.IM_DANG_ALW           IM_DANG_ALW,   ');
                     Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                     Sql.Add('     FROM GBSASOCT A, CCDEPART B                                                           ');
                     Sql.Add('    WHERE 1    =    1  ');
                     if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                     if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                     if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                     if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                     if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                     if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                           ''', A.COST_UNT_CD)  ');
                     Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                     //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                     Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                     if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                     Sql.EndUpdate;
                     Memo1.Text := '';
                     Memo1.Text := Sql.Text;
                     Open;
                  end;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2523R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2523R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  //if StrToInt(Copy(sDate,5,2)) = 12 then GB2523R.qrlb_M.Enabled := False;
                  GB2523R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2523R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2523R.lbl_T1.Caption := GB2521S.ed_C_T1.Text;
                  //GB2523R.lbl_T2.Caption := GB2521S.ed_C_T2.Text;
                  //GB2523R.lbl_G1.Caption := GB2521S.ed_C_G1.Text;
                  {항목 배경색 설정}
                  if rg_Gubn.ItemIndex = 1 then
                  begin
                     //GB2523R.lbl_T1.Color := clWhite;
                     //GB2523R.lbl_T2.Color := clWhite;
                     //GB2523R.lbl_G1.Color := clWhite;
                  end;

                  {코멘트를 출력시키는 루틴}
                  GB2523R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2523R.QuickRep1.Preview
                  else
                     GB2523R.QuickRep1.Print;
               end;
               GB2523R.Close;
            end
            else {시간제를 선택했을 시}
            begin
               GB2524R := TGB2524R.Create(Application);
               GB2524R.QuickRep1.PreviewInitialState := wsMaximized;
               {출력구분을 '자료' 선택시 불필요한 Control 사용금지}
               //if rg_Gubn.ItemIndex = 1 Then
               //  prEnabled;

               {연월차 출력시 필요 자료만 출력 되도록}
               //if rg_PayGB.ItemIndex = 1 Then
               //  prEnabled2;

               {쪽인원수가 1명이면 DetailBand의 높이를 레포트 크기만큼 늘림}
               if rg_PersonPerPage.ItemIndex = 0 then
               begin
                  GB2524R.DetailBand1.Height := GB2524R.QuickRep1.Height - GB2524R.DetailBand1.ChildBand.Height;
               end;

               with GB2524R do
               begin
                  with CDSet1 do
                  begin
                     Sql.Clear;
                     Sql.BeginUpdate;
                     Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
                     Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
                     Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
                     Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
                     Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
                     Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
                     Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
                     Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
                     Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
                     Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
                     Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
                     Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
                     Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
                     Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
                     Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
                     Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
                     Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
                     Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
                     Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
                     Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
                     Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
                     Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
                     Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
                     Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
                     Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
                     Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
                     Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
                     Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
                     Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
                     Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
                     Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
                     Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
                     Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
                     Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
                     Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
                     Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
                     Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
                     Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
                     Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
                     Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
                     Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
                     Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
                     Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
                     Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
                     Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
                     Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
                     Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
                     Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
                     Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
                     Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
                     Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
                     Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
                     Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
                     Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
                     Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
                     Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
                     Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
                     Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
                     Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
                     Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
                     Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
                     Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
                     Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
                     Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
                     Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
                     Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
                     Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
                     Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
                     Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
                     Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
                     Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
                     Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
                     Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
                     Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
                     Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
                     Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
                     Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
                     Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
                     Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
                     Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
                     Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
                     Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
                     Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
                     Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
                     Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 5000              ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
                     Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
                     Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
                     Sql.Add('                                                                    THEN 10000             ');
                     Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
                     Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
                     Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
                     Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
                     Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
                     Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
                     Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
                     Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
                     Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
                     Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
                     Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
                     Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
                     Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
                     Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
                     Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
                     Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
                     Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
                     Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
                     Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
                     Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
                     Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
                     Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
                     Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
                     Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
                     Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
                     Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
                     Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
                     Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
                     Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.EM_DANG_ALW           EM_DANG_ALW,   ');
                     Sql.Add('                   /*특근시간제주휴일시간수*/      A.IM_DANG_ALW           IM_DANG_ALW,   ');
                     Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                     Sql.Add('     FROM GBSASOCT A, CCDEPART B                                                           ');
                     Sql.Add('    WHERE 1    =    1  ');
                     if Trim(sDate) <> '' then
                        Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                     if Trim(dblcbx_Pycd.Text) <> '' then
                        Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
                     if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                        Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                     if Trim(gJobtype) <> '' then
                        Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
                     if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                        Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
                     if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                        Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                           ''', A.COST_UNT_CD)  ');
                     Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                     //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
                     Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
                     if Trim(Index_String) <> '' then
                        Sql.Add('    ORDER BY ' + Index_String);
                     Sql.EndUpdate;
                     Memo1.Text := '';
                     Memo1.Text := Sql.Text;
                     Open;
                  end;
                  if CDSet1.RecordCount < 1 then
                  begin
                     ShowMessage('자료가 없습니다.');
                     GB2524R.Close;
                     Exit;
                  end;

                  {급여지급 년월을 레포트에 출력}
                  GB2524R.qrlb_Y.Caption := Copy(sDate, 1, 4);
                  GB2524R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate, 5, 2)));
                  //if (StrToInt(Copy(sDate,5,2))) = 12 then GB2524R.qrlb_M.Enabled := False;
                  //GB2524R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate,5,2)));
                  //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
                  //GB2524R.QRLabel1.Caption := '개원격려금 지급명세서';

                  {항목 이름 설정}
                  //GB2524R.lbl_T1.Caption := GB2521S.ed_D_T1.Text;
                  //GB2524R.lbl_T2.Caption := GB2521S.ed_D_T2.Text;
                  //GB2524R.lbl_G1.Caption := GB2521S.ed_D_G1.Text;
                  //GB2524R.lbl_G2.Caption := GB2521S.ed_D_G2.Text;
                  {항목 배경색 설정}
                  if rg_Gubn.ItemIndex = 1 then
                  begin
                     //GB2524R.lbl_T1.Color := clWhite;
                     //GB2524R.lbl_T2.Color := clWhite;
                     //GB2524R.lbl_G1.Color := clWhite;
                     //GB2524R.lbl_G2.Color := clWhite;
                  end;

                  {코멘트를 출력시키는 루틴}
                  GB2524R.qrlb_Comment.Caption := ed_Comment.Text;

                  if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
                     GB2524R.QuickRep1.Preview
                  else
                     GB2524R.QuickRep1.Print;
               end;
               GB2524R.Close;
            end;
         end;
      end
      else
      begin
         GB2521_1R := TGB2521_1R.Create(Application);
         GB2521_1R.QuickRep1.PreviewInitialState := wsMaximized;
         //#+----------------------------------------------------------------------------+
         //#|      RPC Name        : gba_sel_GBMOSALT2520                                |
         //#|      Description     : 급여개인봉투 출력                                   |
         //#|      Relational Table: GBMOSALT                                            |
         //#|      AUTHOR          : 야정호/수정자 김대현                                |
         //#+----------------------------------------------------------------------------+
         with GB2521_1R do
         begin
            with CDSet1 do
            begin
               Sql.Clear;
               Sql.BeginUpdate;
               Sql.Add('   SELECT          /*급여일자*/                    A.PY_DT                 PY_DT,          ');
               Sql.Add('                   /*개인번호*/                    A.ID                    ID,             ');
               Sql.Add('                   /*직종코드*/                    A.JOBTYPE_CD            JOBTYPE_CD,     ');
               Sql.Add('                   /*성명*/                        A.NM                    NM,             ');
               Sql.Add('                   /*주민등록번호*/                A.SSN                   SSN,            ');
               Sql.Add('                   /*직종구분*/                    A.JOBTYPE1_CD           JOBTYPE1_CD,    ');
               Sql.Add('                   /*직급코드*/                    A.POSRK_CD              POSRK_CD,       ');
               Sql.Add('                   /*최신호봉*/                    A.NEW_PYSTEP            NEW_PYSTEP,     ');
               Sql.Add('                   /*구호봉*/                      A.OLD_PYSTEP            OLD_PYSTEP,     ');
               Sql.Add('                   /*회계단위코드*/                A.COST_UNT_CD           COST_UNT_CD,    ');
               Sql.Add('                   /*지급은행코드1*/               B.DEPT_NM               DEPT_CD   ,     ');
               Sql.Add('                   /*지급은행코드1*/               A.PY_BNK_CD1            PY_BNK_CD1,     ');
               Sql.Add('                   /*급여이체통장번호1*/           A.PY_BOOK_1             PY_BOOK_1,      ');
               Sql.Add('                   /*지급은행코드2*/               A.PY_BNK_CD2            PY_BNK_CD2,     ');
               Sql.Add('                   /*급여이체통장번호2*/           A.PY_BOOK_2             PY_BOOK_2,      ');
               Sql.Add('                   /*본봉*/                        A.PYMT_BON              PYMT_BON,       ');
               Sql.Add('                   /*직책수당*/                    A.DUTY_ALW              DUTY_ALW,       ');
               Sql.Add('                   /*직무수당*/                    A.JOB_ALW               JOB_ALW,        ');
               Sql.Add('                   /*진료수당*/                    A.TRT_ALW               TRT_ALW,        ');
               Sql.Add('                   /*지정진료수당*/                A.PRTRT_ALW             PRTRT_ALW,      ');
               Sql.Add('                   /*기술수당*/                    A.TECH_ALW              TECH_ALW,       ');
               Sql.Add('                   /*출납수당*/                    A.MNTR_ALW              MNTR_ALW,       ');
               Sql.Add('                   /*별정수당*/                    A.SPEC_ALW              SPEC_ALW,       ');
               Sql.Add('                   /*감사수당*/                    A.AUDT_ALW              AUDT_ALW,       ');
               Sql.Add('                   /*비서수당*/                    A.SEC_ALW               SEC_ALW,        ');
               Sql.Add('                   /*반장수당*/                    A.LDR_ALW               LDR_ALW,        ');
               Sql.Add('                   /*정액수당*/                    A.FXMN_ALW              FXMN_ALW,       ');
               Sql.Add('                   /*장기근속수당*/                A.LTERM_ALW             LTERM_ALW,      ');
               Sql.Add('                   /*가계보조수당*/                A.LVSPRT_ALW            LVSPRT_ALW,     ');
               Sql.Add('                   /*급식보조비*/                  A.MEAL_SPRT_M           MEAL_SPRT_M,    ');
               Sql.Add('                   /*교통보조비*/                  A.TRAF_SPRT_M           TRAF_SPRT_M,    ');
               Sql.Add('                   /*가족수당*/                    A.FAMLY_ALW             FAMLY_ALW,      ');
               Sql.Add('                   /*위험수당*/                    A.DNGR_ALW              DNGR_ALW,       ');
               Sql.Add('                   /*대우수당*/                    A.DWOO_ALW              DWOO_ALW,       ');
               Sql.Add('                   /*기타수당1*/                   A.OTH1_ALW              OTH1_ALW,       ');
               Sql.Add('                   /*기타수당2*/                   A.OTH2_ALW              OTH2_ALW,       ');
               Sql.Add('                   /*기타수당3*/                   A.OTH3_ALW              OTH3_ALW,       ');
               Sql.Add('                   /*기타지급1*/                   A.OTHER_PY1             OTHER_PY1,      ');
               Sql.Add('                   /*기타지급2*/                   A.OTHER_PY2             OTHER_PY2,      ');
               Sql.Add('                   /*중고학자금*/                  A.TEEN_FEE              TEEN_FEE,       ');
               Sql.Add('                   /*대학학자금*/                  A.UNIV_SPRT             UNIV_SPRT,      ');
               Sql.Add('                   /*업무보조비*/                  A.PRMT_ALW              PRMT_ALW,       ');
               Sql.Add('                   /*휴일근무수당*/                A.HOLI_ALW              HOLI_ALW,       ');
               Sql.Add('                   /*시간외수당*/                  A.OT_ALW                OT_ALW,         ');
               Sql.Add('                   /*야간근무수당*/                A.NGT_ALW               NGT_ALW,        ');
               Sql.Add('                   /*통상야근수당*/                A.NNGT_ALW              NNGT_ALW,       ');
               Sql.Add('                   /*시간제시간급*/                A.PTM_PTMPY             PTM_PTMPY,      ');
               Sql.Add('                   /*시간제ＯＴ수당*/              A.PTM_OTPY              PTM_OTPY ,      ');
               Sql.Add('                   /*상여금*/                      A.BNS                   BNS,            ');
               Sql.Add('                   /*특별상여금*/                  A.SPC_BNS               SPC_BNS,        ');
               Sql.Add('                   /*체력단련비*/                  A.PTRAIN_MN             PTRAIN_MN,      ');
               Sql.Add('                   /*정근수당*/                    A.ATT_ALW               ATT_ALW,        ');
               Sql.Add('                   /*성과급*/                      A.INCNTIV               INCNTIV,        ');
               Sql.Add('                   /*연월차수당*/                  A.NOREST_ALW            NOREST_ALW ,    ');
               Sql.Add('                   /*급여갑근세*/                  A.PY_GATAX              PY_GATAX,       ');
               Sql.Add('                   /*급여세액공제*/                A.PY_TAX_D              PY_TAX_D,       ');
               Sql.Add('                   /*급여기금출연금*/              A.PY_FUND_MN            PY_FUND_MN,     ');
               Sql.Add('                   /*갑근세징수액*/                A.PY_GATAX_C            PY_GATAX_C,     ');
               Sql.Add('                   /*급여주민세*/                  A.PY_RES_TAX            PY_RES_TAX,     ');
               Sql.Add('                   /*상여갑근세*/                  A.BNS_GATAX             BNS_GATAX,      ');
               Sql.Add('                   /*상여세액공제*/                A.BNS_TAX_D             BNS_TAX_D,      ');
               Sql.Add('                   /*상여기금출연*/                A.BNS_FUND_MN           BNS_FUND_MN,    ');
               Sql.Add('                   /*상여간급세징수*/              A.BNS_GATAX_C           BNS_GATAX_C,    ');
               Sql.Add('                   /*상여주민세*/                  A.BNS_RES_TAX           BNS_RES_TAX,    ');
               Sql.Add('                   /*재형저축*/                    A.JAEH_SVG              JAEH_SVG,       ');
               Sql.Add('                   /*근로자장기저축*/              A.WKER_SVG              WKER_SVG,       ');
               Sql.Add('                   /*농어촌특별세*/                A.RURAL_TAX             RURAL_TAX,      ');
               Sql.Add('                   /*비과세*/                      A.EXEMPT                EXEMPT,         ');
               Sql.Add('                   /*교원공제금*/                  A.TEACH_MN              TEACH_MN ,      ');
               Sql.Add('                   /*교원공제대출*/                A.TEACH_LND             TEACH_LND,      ');
               Sql.Add('                   /*국민연금*/                    A.NPEN_MONY             NPEN_MONY,      ');
               Sql.Add('                   /*연차수당*/                    A.NPEN_DCSN             NPEN_DCSN,      ');
               Sql.Add('                   /*의료보험료*/                  A.CAREINS_MN            CAREINS_MN,     ');
               Sql.Add('                   /*마음금고상환*/                A.VILBNK_RPY            VILBNK_RPY,     ');
               Sql.Add('                   /*노조회비*/                    A.UNFEE_DED             UNFEE_DED,      ');
               Sql.Add('                   /*기숙사비*/                    A.DON_DED               DON_DED,        ');
               Sql.Add('                   /*장기발전기금*/                A.LFUND_DED             LFUND_DED,      ');
               Sql.Add('                   /*간호협회비*/                  A.ASCN_DED              ASCN_DED,       ');
               Sql.Add('                   /*함수회비*/                    A.HAMSU_DED             HAMSU_DED,      ');
               Sql.Add('                   /*주차요금*/                    A.PARKI_DED             PARKI_DED,      ');
               Sql.Add('                   /*은행대출상환*/                A.BNKLN_DED             BNKLN_DED,      ');
               Sql.Add('                   /*기부금*/                      A.DONAT_MONY            DONAT_MONY,     ');
               Sql.Add('                   /*기타테니스*/                  A.OTH_TENNIS            OTH_TENNIS,     ');
               Sql.Add('                   /*기타의국*/                    A.OTH_DR                OTH_DR,         ');
               Sql.Add('                   /*기타내과임상*/                A.OTH_INLAB             OTH_INLAB,      ');
               Sql.Add('                   /*교수협의회비*/                CASE A.OTH_INLAB WHEN 25000             ');
               Sql.Add('                                                                    THEN 5000              ');
               Sql.Add('                                                                    ELSE 0 END   OTH_INLAB1, ');
               Sql.Add('                   /*임상교수회비*/                CASE A.OTH_INLAB WHEN 25000             ');
               Sql.Add('                                                                    THEN 10000             ');
               Sql.Add('                                                                    ELSE 0 END   OTH_INLAB2, ');
               Sql.Add('                   /*교수상조회비*/                CASE A.OTH_INLAB WHEN 25000             ');
               Sql.Add('                                                                    THEN 10000             ');
               Sql.Add('                                                                    ELSE 0 END   OTH_INLAB3, ');
               Sql.Add('                   /*기타공제금액1*/               A.OTH_D_MN1             OTH_D_MN1,      ');
               Sql.Add('                   /*기타공제금액2*/               A.OTH_D_MN2             OTH_D_MN2,      ');
               Sql.Add('                   /*정산예치금*/                  A.DEPOSIT               DEPOSIT,        ');
               Sql.Add('                   /*도서잡지대*/                  A.BOOK_MAGA             BOOK_MAGA,      ');
               Sql.Add('                   /*고용보험*/                    A.EMP_INS               EMP_INS,        ');
               Sql.Add('                   /*산재보험*/                    A.INDI_INS              INDI_INS,       ');
               Sql.Add('                   /*공제액계*/                    A.D_MONY_SUM            D_MONY_SUM,     ');
               Sql.Add('                   /*급여총액*/                    A.PY_T_SUM              PY_T_SUM,       ');
               Sql.Add('                   /*실수령액*/                    A.NETINCOM              NETINCOM,       ');
               Sql.Add('                   /*채권가압류*/                  A.CREDIT_FS             CREDIT_FS,      ');
               Sql.Add('                   /*당직비*/                      A.ONWTCH_MN             ONWTCH_MN,      ');
               Sql.Add('                   /*명절휴가비*/                  A.TVAC_BON              TVAC_BON,       ');
               Sql.Add('                   /*연구보조비*/                  A.RSRCH_ALW             RSRCH_ALW,      ');
               Sql.Add('                   /*국고교원보조*/                A.NT_TEACH_S            NT_TEACH_S,     ');
               Sql.Add('                   /*정액교육지원비*/              A.FX_EDU_S              FX_EDU_S,       ');
               Sql.Add('                   /*교재연구비*/                  A.TEXT_RSRCH            TEXT_RSRCH,     ');
               Sql.Add('                   /*교수직연구비*/                A.PROF_RSRCH            PROF_RSRCH,     ');
               Sql.Add('                   /*교수직치과성과급*/            A.PROF_DENBN            PROF_DENBN,     ');
               Sql.Add('                   /*명절근무수당*/                A.TVAC_WKALW            TVAC_WKALW,     ');
               Sql.Add('                   /*별정직책수당*/                A.SP_C_ALW              SP_C_ALW,       ');
               Sql.Add('                   /*별정업무보조수당*/            A.SP_P_ALW              SP_P_ALW,       ');
               Sql.Add('                   /*별정전문직수당*/              A.SP_E_ALW              SP_E_ALW,       ');
               Sql.Add('                   /*통상임금*/                    A.NORMAL_SAL            NORMAL_SAL,     ');
               Sql.Add('                   /*특근휴일근무일수*/            A.OT_HOL_WK             OT_HOL_WK,      ');
               Sql.Add('                   /*특근시간외근무시간*/          A.OT_OVR_TM             OT_OVR_TM,      ');
               Sql.Add('                   /*특근야간근무시간*/            A.OT_NGT_TM             OT_NGT_TM,      ');
               Sql.Add('                   /*특근통상야근*/                A.OT_NORMAL             OT_NORMAL,      ');
               Sql.Add('                   /*특근명절근무*/                A.OT_TM1                OT_TM1,         ');
               Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM2                OT_TM2,         ');
               Sql.Add('                   /*특근시간제주휴일시간수*/      A.OT_TM3                OT_TM3,         ');
               Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
               Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,   ');
               Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_ALW            RETCOM_ALW,   ');
               Sql.Add('                   /*특근시간제주휴일시간수*/      A.RETCOM_D_MN           RETCOM_D_MN,   ');
               Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
               Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
               Sql.Add('    WHERE 1    =    1  ');
               if Trim(sDate) <> '' then
                  Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
               if Trim(dblcbx_Pycd.Text) <> '' then
                  Sql.Add('      AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''    ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then

                  Sql.Add('      AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
               if Trim(gJobtype) <> '' then
                  Sql.Add('      AND A.JOBTYPE1_CD = ' + '''' + Trim(gJobtype) + '''         ');
               if (gb_Type.ItemIndex = 2) and (Trim(ed_Id.Text) <> '') then // 개인별 출력
                  Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Text) + ''', A.ID)             ');
               if (gb_Type.ItemIndex = 1) and (Trim(st_DeptCd[cbx_CostNm.ItemIndex]) <> '') then // 부서별 출력
                  Sql.Add('      AND A.COST_UNT_CD = ISNULL(' + '''' + Trim(st_DeptCd[cbx_CostNm.ItemIndex]) +
                     ''', A.COST_UNT_CD)  ');
               Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
               //Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0)) > 0   ');
               Sql.Add('      AND (ISNULL(A.PY_T_SUM,0) + ISNULL(A.ONWTCH_MN,0) + ISNULL(A.RETCOM_D_MN,0) + ISNULL(A.RETCOM_ALW,0)) <> 0   ');
               if Trim(Index_String) <> '' then
                  Sql.Add('    ORDER BY ' + Index_String);
               Sql.EndUpdate;
               Memo1.Text := '';
               Memo1.Text := Sql.Text;
               Open;
            end;
            if CDSet1.RecordCount < 1 then
            begin
               ShowMessage('자료가 없습니다.');
               GB2521_1R.Close;
               Exit;
            end;

            {급여지급 년월을 레포트에 출력}
            GB2521_1R.qrlb_Y.Caption := Copy(sDate, 1, 4);
            //GB2521_1R.qrlb_Y.Caption := IntToStr(StrToInt(Copy(sDate,1,4)) - 1);
            //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then GB2521R.qrlb_M.Enabled := False;
            GB2521_1R.qrlb_M.Caption := '';
            //if IntToStr(StrToInt(Copy(sDate,5,2))) = '12' then
            GB2521_1R.QRLabel1.Caption := '연차수당 지급 명세서';
            if gJobtype = '1' then
               GB2521_1R.Caption := 'GB2521_1R-급여개인봉투출력(일반직)'
            else if gJobtype = '2' then
               GB2521_1R.Caption := 'GB2521_1R-급여개인봉투출력(전임의)'
            else if gJobtype = '3' then
               GB2521_1R.Caption := 'GB2521_1R-급여개인봉투출력(교수직)'
            else if gJobtype = '4' then
               GB2521_1R.Caption := 'GB2521_1R-급여개인봉투출력(단시간Ⅰ)'
            else
               GB2521_1R.Caption := 'GB2521_1R-급여개인봉투출력(단시간Ⅱ)';

            {코멘트를 출력시키는 루틴}
            GB2521_1R.qrlb_Comment.Caption := ed_Comment.Text;

            if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
               GB2521_1R.QuickRep1.Preview
            else
               GB2521_1R.QuickRep1.Print;
         end;
         GB2521_1R.Close;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB2520S.ed_IDExit(Sender: TObject);
begin
   if (Length(Trim(ed_Id.Text)) > 0) and
      (Length(Trim(ed_Id.Text)) < 5) then
   begin
      MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      ed_Id.SetFocus;
      ed_Id.SelectAll;
   end;
end;

procedure TGB2520S.bbt_IdClick(Sender: TObject);
begin
   if Length(ed_Id.Text) < 5 then
   begin
      ShowMessage('개인번호 5자리를 정확히 입력하십시요');
      Exit;
   end;

   Screen.Cursor := crSqlWait;
   GBDMS.CDSet_Comm_Open_Procedure(Trim(ed_Id.Text));
   Screen.Cursor := crArrow;

   if GBDMS.CDSet_Comm.RecordCount < 1 then {급여마스터에 해당직원이 없다면}
   begin
      ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
   end
   else {급여마스터에 해당 직원이 있을 경우}
   begin
      rg_JobType1.ItemIndex := GBDMS.CDSet_CommJobtype1_CD.AsInteger - 1;

      pn_Nm.Caption := GBDMS.CDSet_CommNM.Value;
      pn_Ssn.Caption := Copy(GBDMS.CDSet_CommSSN.Text, 1, 6) + '-' + Copy(GBDMS.CDSet_CommSSN.Text, 7, 7);
      pn_JobNm.Caption := GBDMS.CDSet_CommLu_JikJong.Value;
      pn_PosrkNm.Caption := GBDMS.CDSet_CommLu_JikGub.Value;
      pn_InHospiDt.Caption := Copy(GBDMS.CDSet_CommIN_HOSPI_DT.Value, 1, 4) + '-' +
         Copy(GBDMS.CDSet_CommIN_HOSPI_DT.Value, 5, 2) + '-' +
         Copy(GBDMS.CDSet_CommIN_HOSPI_DT.Value, 7, 2);
      pn_Pystep.Caption := GBDMS.CDSet_CommNEW_PYSTEP.Value;
      pn_CostUntNm.Caption := GBDMS.CDSet_CommLu_CostUntNm.Value;
   end;

   ed_Id.SetFocus;
   ed_Id.SelectAll;
end;

procedure TGB2520S.ed_IdChange(Sender: TObject);
begin
   pn_Nm.Caption := '';
   pn_Ssn.Caption := '';
   pn_JobNm.Caption := '';
   pn_PosrkNm.Caption := '';
   pn_InHospiDt.Caption := '';
   pn_Pystep.Caption := '';
   pn_CostUntNm.Caption := '';
end;

procedure TGB2520S.ed_IdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(ed_Id.Text) = 5) then
      bbt_IdClick(Sender);
end;

procedure TGB2520S.cbx_Jobtype_CdClick(Sender: TObject);
var
   i, j: Shortint;
   arr_Pn: array[1..3, 1..2] of string; {출력순서를 저장하는 배열}
begin
   SeqCaption := (Sender as TCheckBox).Caption;
   SeqName := (Sender as TCheckBox).Hint;
   arr_Pn[1, 1] := pn_Seq1.Caption;
   arr_Pn[1, 2] := pn_Seq1.Hint;
   arr_Pn[2, 1] := pn_Seq2.Caption;
   arr_Pn[2, 2] := pn_Seq2.Hint;
   arr_Pn[3, 1] := pn_Seq3.Caption;
   arr_Pn[3, 2] := pn_Seq3.Hint;

   if ((Sender as TCheckBox).Checked) then
   begin
      {선택된 출력순서를 배열에 저장}
      for i := 1 to 3 do
         if arr_Pn[i, 1] = '' then
         begin
            arr_Pn[i, 1] := SeqCaption;
            arr_Pn[i, 2] := SeqName;

            break;
         end;

      if i = 4 then
         (Sender as TCheckBox).Checked := False;
   end
   else
   begin
      {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
      for i := 1 to 3 do
         if arr_Pn[i, 1] = SeqCaption then
         begin
            for j := i to 2 do
            begin
               arr_Pn[j, 1] := arr_Pn[j + 1, 1];
               arr_Pn[j, 2] := arr_Pn[j + 1, 2];
            end;

            arr_Pn[3, 1] := '';
            arr_Pn[3, 2] := '';

            break;
         end;
   end;

   pn_Seq1.Caption := arr_Pn[1, 1];
   pn_Seq1.Hint := arr_Pn[1, 2];
   pn_Seq2.Caption := arr_Pn[2, 1];
   pn_Seq2.Hint := arr_Pn[2, 2];
   pn_Seq3.Caption := arr_Pn[3, 1];
   pn_Seq3.Hint := arr_Pn[3, 2];
   Index_String := '';
   for i := 1 to 3 do
   begin
      if (i < 3) and (arr_Pn[i + 1, 2] <> '') then
         Index_String := Index_String + arr_Pn[i, 2] + ','
      else
         Index_String := Index_String + arr_Pn[i, 2];
   end;
end;

procedure TGB2520S.bbt_CancelClick(Sender: TObject);
begin
   cbx_Jobtype_Cd.Checked := False; {직    종 Clear}
   cbx_Jobtype_Cd.State := cbUnchecked;
   cbx_New_Pystep.Checked := False; {호    봉 Clear}
   cbx_New_Pystep.State := cbUnchecked;
   cbx_Ssn.Checked := False; {주민번호 Clear}
   cbx_Ssn.State := cbUnchecked;
   cbx_Id.Checked := False; {개인번호 Clear}
   cbx_Id.State := cbUnchecked;
   cbx_Cost_Unt_Cd.Checked := False; {회계단위 Clear}
   cbx_Cost_Unt_Cd.State := cbUnchecked;
   pn_Seq1.Caption := '';
   pn_Seq1.Hint := '';
   pn_Seq2.Caption := '';
   pn_Seq2.Hint := '';
   pn_Seq3.Caption := '';
   pn_Seq3.Hint := '';
end;

procedure TGB2520S.bbt_NmEditClick(Sender: TObject);
begin
   //GB2521S := TGB2521S.Create(Application);
   GB2521S.ShowModal;
end;

procedure TGB2520S.prEnabled();
var
   fTmp: TForm;
   cTmp: TControl;
   i: smallint;
begin
   {레포트 선택}
   case rg_JobType1.ItemIndex of
      0: fTmp := (GB2521R as TForm);
      1: fTmp := (GB2522R as TForm);
      2: fTmp := (GB2523R as TForm);
      3: fTmp := (GB2524R as TForm);
      4: fTmp := (GB2521R as TForm); // 단시간근무자 Ⅱ
   end;

   with fTmp do
   begin
      {불필요한 Control 사용 금지}
      for i := 0 to ComponentCount - 1 do
      begin
         if (Components[i] is TControl) then
         begin
            {자료 Control외에는 사용 금지}
            cTmp := (Components[i] as TControl);

            if (cTmp is TQRLabel) then
            begin
               {년, 월, 메시지, 에비항목 Label은 제외}
               if not ((cTmp.Name = 'qrlb_Y') or (cTmp.Name = 'qrlb_M') or
                  (cTmp.Name = 'qrlb_Comment') or
                  (Copy(cTmp.Name, 1, 4) = 'lbl_')) then
                  cTmp.Enabled := False;
            end
            else if (cTmp is TQRShape) or (cTmp is TQRImage) then
               cTmp.Enabled := False;
         end;
      end;
   end;
end;

procedure TGB2520S.prEnabled2();
var
   fTmp: TForm;
   cTmp: TControl;
   i: smallint;
begin
   {레포트 선택}
   case rg_JobType1.ItemIndex of
      0: fTmp := (GB2521R as TForm);
      1: fTmp := (GB2522R as TForm);
      2: fTmp := (GB2523R as TForm);
      3: fTmp := (GB2524R as TForm);
      4: fTmp := (GB2521R as TForm); // 단시간근무자 Ⅱ      
   end;

   with fTmp do
   begin
      {연월차 출력시 필요 자료만 출력 되도록}
      for i := 0 to ComponentCount - 1 do
      begin
         if ((Components[i] is TQRDBText) or (Components[i] is TQRExpr)) then
         begin
            cTmp := (Components[i] as TControl);

            if (Copy(cTmp.Name, 1, 2) = 'G_') or (Copy(cTmp.Name, 1, 2) = 'O_') then
               cTmp.Enabled := False;

            if (Copy(cTmp.Name, 5, 8) = '_Norest_') or (cTmp.Name = 'qrdb_Normal_Sal') then
               cTmp.Enabled := True;
         end
         else if (Components[i] is TQRLabel) then
         begin
            cTmp := (Components[i] as TQRLabel);

            if Copy(cTmp.Name, 5, 8) = '_Norest_' then
               cTmp.Enabled := True;
         end;
      end;
   end;
end;

procedure TGB2520S.cbxListChange(Sender: TObject);
begin
   if cbxList.Text <> '' then
   begin
      CDSet_List.RecNo := cbxList.ItemIndex + 1;

      rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
      dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
      dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
      if (CDSet_List.FieldByName('PY_CD').Value = 1) and (Copy(CDSet_List.FieldByName('PY_DT').Value, 5, 4) >= '0108') and
         (Copy(CDSet_List.FieldByName('PY_DT').Value, 5, 4) <= '0110') then
      begin
          rg_PayGB.ItemIndex := 1;
      end;
   end;
end;

procedure TGB2520S.cbxListEnter(Sender: TObject);
begin
   if rg_Print_File.ItemIndex = 0 then
      prPayList(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
   else
      prSasoList(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TGB2520S.cbxListKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      cbxList.ItemIndex := -1;
end;

procedure TGB2520S.mskYMEnter(Sender: TObject);
begin
   mskYM.SelStart := 7;
end;

procedure TGB2520S.mskYMKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
   begin
      if rg_Print_File.ItemIndex = 0 then
         prPayList(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
      else
         prSasoList(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
   end
   else if key = vk_Up then
      spbt_YMUpClick(Sender)
   else if key = vk_Down then
      spbt_YMDownClick(Sender);
end;

procedure TGB2520S.rg_Jobtype1Click(Sender: TObject);
begin
   // 교수직은 급역 구분(연월차)를 사용하지 않는다
   if rg_Jobtype1.ItemIndex = 2 then
   begin
      rg_PayGB.ItemIndex := 0;
      rg_PayGB.Enabled := False;
   end
   else
      rg_PayGB.Enabled := True;

   {직종이 바뀌면 목록상자 초기화}
   if CDSet_List.Active = True then
      if rg_Jobtype1.ItemIndex <> (StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1) then
         cbxList.ItemIndex := -1;
end;

procedure TGB2520S.spbt_YMDownClick(Sender: TObject);
begin
   if ActiveControl.Name <> mskYM.Name then
      mskYM.SetFocus;
   prDateUpDn(-1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
   if rg_Print_File.ItemIndex = 0 then
      prPayList(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
   else
      prSasoList(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TGB2520S.spbt_YMUpClick(Sender: TObject);
begin
   if ActiveControl.Name <> mskYM.Name then
      mskYM.SetFocus;
   prDateUpDn(1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
   if rg_Print_File.ItemIndex = 0 then
      prPayList(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
   else
      prSasoList(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);

end;

procedure TGB2520S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
   if CDSet_List.Active = True then
      if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value then
         cbxList.ItemIndex := -1;
end;

procedure TGB2520S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2520S.dblcbx_PycdClick(Sender: TObject);
begin
   if CDSet_List.Active = True then
      if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value then
         cbxList.ItemIndex := -1;
end;

procedure TGB2520S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_delete then
      dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2520S.cbxMsgChange(Sender: TObject);
begin
   case cbxMsg.ItemIndex of
      0: sField := ''; {전체}
      1: sField := 'BNS'; {상여금}
      2: sField := 'SPC_BNS'; {특별상여금}
      3: sField := 'PTRAIN_MN'; {체력단련비}
      4: sField := 'ATT_ALW'; {정근수당}
      5: sField := 'INCNTIV'; {성과급}
      6: sField := 'NOREST_ALW'; {연월차수당}
      7: sField := 'TVAC_BON'; {명절휴가비}
   end;
end;

procedure TGB2520S.gb_TypeClick(Sender: TObject);
begin
   if gb_Type.ItemIndex = 0 then // 파트별 출력
   begin
      Panel7.Visible := True;
      Panel7.Align := alClient;
      pn_Cost.Visible := False;
      pn_Personal.Visible := False;
   end
   else if gb_Type.ItemIndex = 1 then // 부서별 출력
   begin
      pn_Personal.Visible := False;
      Panel7.Visible := False;
      pn_Cost.Visible := True;
      pn_Cost.Align := alClient;
      cbx_CostNm.SetFocus;
   end
   else if gb_Type.ItemIndex = 2 then // 개인별 출력
   begin
      pn_Cost.Visible := False;
      Panel7.Visible := False;
      pn_Personal.Visible := True;
      pn_Personal.Align := alClient;
      ed_ID.SetFocus;
   end;
end;

procedure TGB2520S.cbx_CostNmKeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      if Length(Trim(cbx_CostNm.Text)) = 0 then
         Exit;

      if cbx_CostNm.DroppedDown = False then
         cbx_CostNm.DroppedDown := True;
      Key := #0;
   end;
end;

procedure TGB2520S.rg_PayGBClick(Sender: TObject);
begin
   if rg_Jobtype1.ItemIndex = 3 then
   begin
      if rg_PayGB.ItemIndex = 0 then
      begin
         GB2521S.ed_D_T1.Text := '통상 근무 시간';
         GB2521S.ed_D_T2.Text := '주  휴  시  간';
      end
      else
      begin
         GB2521S.ed_D_T1.Text := '';
         GB2521S.ed_D_T2.Text := '연 월 차 시 간';
      end;
   end;
end;

procedure TGB2520S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   if GBDMS.CDSet098.Active = False then
      GBDMS.CDSet098.Active := True;
   if GBDMS.CDSet_Py_Kind.Active = False then
      GBDMS.CDSet_Py_Kind.Active := True;
   if GBDMS.CDSet101.Active = False then
      GBDMS.CDSet101.Active := True;
end;

procedure TGB2520S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

end.


