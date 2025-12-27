unit GBP000T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, ExtCtrls, DBCtrls, dbcgrids, StdCtrls, Buttons, DB,
  ADODB, Spin, Mask, Grids, DBGridEH;

type
  TGBP000S = class(TForm)
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    Label1: TLabel;
    Ed_ID: TStaticText;
    StaticText2: TStaticText;
    Label2: TLabel;
    StaticText3: TStaticText;
    Label3: TLabel;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    Memo1: TMemo;
    stgd_List: TStringGrid;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    Panel2: TPanel;
    Label9: TLabel;
    sped_Year: TSpinEdit;
    bbt_Y_Result: TBitBtn;
    DBGEH_Year: TDBGridEH;
    DataSource1: TDataSource;
    CDSet3: TADOQuery;
    CDSet3PY_DT: TStringField;
    CDSet3PY_CD: TStringField;
    CDSet1PYMT_HUND: TBCDField;
    CDSet1PYMT_BON: TBCDField;
    CDSet1DUTY_ALW: TBCDField;
    CDSet1JOB_ALW: TBCDField;
    CDSet1TRT_ALW: TBCDField;
    CDSet1PRTRT_ALW: TBCDField;
    CDSet1TECH_ALW: TBCDField;
    CDSet1MNTR_ALW: TBCDField;
    CDSet1SPEC_ALW: TBCDField;
    CDSet1AUDT_ALW: TBCDField;
    CDSet1SEC_ALW: TBCDField;
    CDSet1LDR_ALW: TBCDField;
    CDSet1FXMN_ALW: TBCDField;
    CDSet1LTERM_ALW: TBCDField;
    CDSet1LVSPRT_ALW: TBCDField;
    CDSet1MEAL_SPRT_M: TBCDField;
    CDSet1TRAF_SPRT_M: TBCDField;
    CDSet1FAMLY_ALW: TBCDField;
    CDSet1DNGR_ALW: TBCDField;
    CDSet1DWOO_ALW: TBCDField;
    CDSet1OTH1_ALW: TBCDField;
    CDSet1OTH2_ALW: TBCDField;
    CDSet1OTH3_ALW: TBCDField;
    CDSet1OTHER_PY1: TBCDField;
    CDSet1OTHER_PY2: TBCDField;
    CDSet1TEEN_FEE: TBCDField;
    CDSet1UNIV_SPRT: TBCDField;
    CDSet1PRMT_ALW: TBCDField;
    CDSet1HOLI_ALW: TBCDField;
    CDSet1OT_ALW: TBCDField;
    CDSet1NGT_ALW: TBCDField;
    CDSet1NNGT_ALW: TBCDField;
    CDSet1PTM_PTMPY: TBCDField;
    CDSet1PTM_OTPY: TBCDField;
    CDSet1BNS: TBCDField;
    CDSet1SPC_BNS: TBCDField;
    CDSet1PTRAIN_MN: TBCDField;
    CDSet1ATT_ALW: TBCDField;
    CDSet1INCNTIV: TBCDField;
    CDSet1NOREST_ALW: TBCDField;
    CDSet1PY_GATAX: TBCDField;
    CDSet1PY_TAX_D: TBCDField;
    CDSet1PY_FUND_MN: TBCDField;
    CDSet1PY_GATAX_C: TBCDField;
    CDSet1PY_RES_TAX: TBCDField;
    CDSet1BNS_GATAX: TBCDField;
    CDSet1BNS_TAX_D: TBCDField;
    CDSet1BNS_FUND_MN: TBCDField;
    CDSet1BNS_GATAX_C: TBCDField;
    CDSet1BNS_RES_TAX: TBCDField;
    CDSet1JAEH_SVG: TBCDField;
    CDSet1WKER_SVG: TBCDField;
    CDSet1RURAL_TAX: TBCDField;
    CDSet1EXEMPT: TBCDField;
    CDSet1TEACH_MN: TBCDField;
    CDSet1TEACH_LND: TBCDField;
    CDSet1NPEN_MONY: TBCDField;
    CDSet1CAREINS_MN: TBCDField;
    CDSet1VILBNK_RPY: TBCDField;
    CDSet1UNFEE_DED: TBCDField;
    CDSet1DON_DED: TBCDField;
    CDSet1LFUND_DED: TBCDField;
    CDSet1ASCN_DED: TBCDField;
    CDSet1HAMSU_DED: TBCDField;
    CDSet1PARKI_DED: TBCDField;
    CDSet1BNKLN_DED: TBCDField;
    CDSet1DONAT_MONY: TBCDField;
    CDSet1OTH_TENNIS1: TBCDField;
    CDSet1OTH_DR: TBCDField;
    CDSet1OTH_INLAB: TBCDField;
    CDSet1OTH_D_MN1: TBCDField;
    CDSet1OTH_D_MN2: TBCDField;
    CDSet1DEPOSIT: TBCDField;
    CDSet1OTH_TENNIS2: TBCDField;
    CDSet1EMP_INS: TBCDField;
    CDSet1INDI_INS: TBCDField;
    CDSet1D_MONY_SUM: TBCDField;
    CDSet1PY_T_SUM: TBCDField;
    CDSet1NETINCOM: TBCDField;
    CDSet1CREDIT_FS: TBCDField;
    CDSet1ONWTCH_MN: TBCDField;
    CDSet1TVAC_BON: TBCDField;
    CDSet1RSRCH_ALW: TBCDField;
    CDSet1NT_TEACH_S: TBCDField;
    CDSet1FX_EDU_S: TBCDField;
    CDSet1TEXT_RSRCH: TBCDField;
    CDSet1PROF_RSRCH: TBCDField;
    CDSet1PROF_DENBN: TBCDField;
    CDSet1TVAC_WKALW: TBCDField;
    CDSet1SP_C_ALW: TBCDField;
    CDSet1SP_P_ALW: TBCDField;
    CDSet1SP_E_ALW: TBCDField;
    CDSet1NORMAL_SAL: TBCDField;
    CDSet1ONWATCH_TOT: TBCDField;
    Timer1: TTimer;
    CDSet3PY_GBN: TStringField;
    CDSet1TRA_SPRT_ALW: TBCDField;
    CDSet1ID: TStringField;
    CDSet3END_CLS: TStringField;
    CDSet1COO_TRT_ALW: TBCDField;
    CDSet3JOBTYPE1_CD: TStringField;
    procedure stgd_ListDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure FormShow(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure bbt_Y_ResultClick(Sender: TObject);
    procedure DBGEH_YearDblClick(Sender: TObject);
    procedure sped_YearChange(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure CDSet_CommonGata_Open(ID : String);
    Procedure CDSet_Open_Procedure(ID,PY_DT,PY_CD : String);
    Procedure String_Gride_Setting;
    procedure prQueryRet;
    procedure Year_Pay_List(ID,SPAY : String);
  public
    { Public declarations }
  end;

var
  GBP000S: TGBP000S;

implementation

uses GBDMT, GASPLHT, mutils, GB2521B, GB2522B, GB2523B, GB2524B;

{$R *.dfm}


Procedure TGBP000S.CDSet_Open_Procedure(ID,PY_DT,PY_CD : String);
var
  sDate, sYM :string;
  gJobtype : String;
  s_job    : String;
begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 월별급여테이블을 조회한다.                          |
//#|                        급여항목 조회(GB8240)                               |
//#|      AUTHOR          : 야정호/수정자 김대현                                |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
          Try
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('  SELECT                                                                     ');
                    Sql.Add('                                         ID,                                 '); 
                    Sql.Add('                /*본봉100%*/             SUM(A.PYMT_HUND)         PYMT_HUND, ');
                    Sql.Add('                /*본봉*/                 SUM(A.PYMT_BON)          PYMT_BON,  ');
                    Sql.Add('                /*직책수당*/             SUM(A.DUTY_ALW)          DUTY_ALW,  ');
                    Sql.Add('                /*직무수당*/             SUM(A.JOB_ALW)           JOB_ALW,   ');
                    Sql.Add('                /*진료수당*/             SUM(A.TRT_ALW)           TRT_ALW,   ');
                    Sql.Add('                /*지정진료수당*/         SUM(A.PRTRT_ALW)         PRTRT_ALW, ');
                    Sql.Add('                /*기술수당*/             SUM(A.TECH_ALW)          TECH_ALW,  ');
                    Sql.Add('                /*출납수당*/             SUM(A.MNTR_ALW)          MNTR_ALW,  ');
                    Sql.Add('                /*별정수당*/             SUM(A.SPEC_ALW)          SPEC_ALW,  ');
                    Sql.Add('                /*감사수당*/             SUM(A.AUDT_ALW)          AUDT_ALW,  ');
                    Sql.Add('                /*비서수당*/             SUM(A.SEC_ALW)           SEC_ALW,   ');
                    Sql.Add('                /*반장수당*/             SUM(A.LDR_ALW)           LDR_ALW,   ');
                    Sql.Add('                /*정액수당*/             SUM(A.FXMN_ALW)          FXMN_ALW,  ');
                    Sql.Add('                /*장기근속수당*/         SUM(A.LTERM_ALW)         LTERM_ALW, ');
                    Sql.Add('                /*가계보조수당*/         SUM(A.LVSPRT_ALW)        LVSPRT_ALW,  ');
                    Sql.Add('                /*급식보조비*/           SUM(A.MEAL_SPRT_M)       MEAL_SPRT_M, ');
                    Sql.Add('                /*교통보조비*/           SUM(A.TRAF_SPRT_M)       TRAF_SPRT_M, ');
                    Sql.Add('                /*가족수당*/             SUM(A.FAMLY_ALW)         FAMLY_ALW,  ');
                    Sql.Add('                /*위험수당*/             SUM(A.DNGR_ALW)          DNGR_ALW,   ');
                    Sql.Add('                /*대우수당*/             SUM(A.DWOO_ALW)          DWOO_ALW,   ');
                    Sql.Add('                /*기타수당1*/            SUM(A.OTH1_ALW)          OTH1_ALW,   ');
                    Sql.Add('                /*기타수당2*/            SUM(A.OTH2_ALW)          OTH2_ALW,   ');
                    Sql.Add('                /*기타수당3*/            SUM(A.OTH3_ALW)          OTH3_ALW,   ');
                    Sql.Add('                /*기타지급1*/            SUM(A.OTHER_PY1)         OTHER_PY1,  ');
                    Sql.Add('                /*기타지급2*/            SUM(A.OTHER_PY2)         OTHER_PY2,  ');
                    Sql.Add('                /*중고학자금*/           SUM(A.TEEN_FEE)          TEEN_FEE,   ');
                    Sql.Add('                /*대학학비보조*/         SUM(A.UNIV_SPRT)         UNIV_SPRT,  ');
                    Sql.Add('                /*업무보조비*/           SUM(A.PRMT_ALW)          PRMT_ALW,   ');
                    Sql.Add('                /*휴일근무수당*/         SUM(A.HOLI_ALW)          HOLI_ALW,   ');
                    Sql.Add('                /*시간외수당*/           SUM(A.OT_ALW)            OT_ALW,     ');
                    Sql.Add('                /*야간근무수당*/         SUM(A.NGT_ALW)           NGT_ALW,    ');
                    Sql.Add('                /*통상야근수당*/         SUM(A.NNGT_ALW)          NNGT_ALW,   ');
                    Sql.Add('                /*시간제시간급*/         SUM(A.PTM_PTMPY)         PTM_PTMPY,  ');
                    Sql.Add('                /*시간제ＯＴ수당*/       SUM(A.PTM_OTPY)          PTM_OTPY,   ');
                    Sql.Add('                /*상여금*/               SUM(A.BNS)               BNS,        ');
                    Sql.Add('                /*특별상여금*/           SUM(A.SPC_BNS)           SPC_BNS,    ');
                    Sql.Add('                /*체력단련비*/           SUM(A.PTRAIN_MN)         PTRAIN_MN,  ');
                    Sql.Add('                /*정근수당*/             SUM(A.ATT_ALW)           ATT_ALW,    ');
                    Sql.Add('                /*성과급*/               SUM(A.INCNTIV)           INCNTIV,    ');
                    Sql.Add('                /*연월차수당*/           SUM(A.NOREST_ALW)        NOREST_ALW, ');
                    Sql.Add('                /*급여갑근세*/           SUM(A.PY_GATAX)          PY_GATAX,   ');
                    Sql.Add('                /*급여세액공제*/         SUM(A.PY_TAX_D)          PY_TAX_D,   ');
                    Sql.Add('                /*급여기금출연금*/       SUM(A.PY_FUND_MN)        PY_FUND_MN, ');
                    Sql.Add('                /*갑근세징수액*/         SUM(A.PY_GATAX_C)        PY_GATAX_C, ');
                    Sql.Add('                /*급여주민세*/           SUM(A.PY_RES_TAX)        PY_RES_TAX, ');
                    Sql.Add('                /*상여갑근세*/           SUM(A.BNS_GATAX)         BNS_GATAX,  ');
                    Sql.Add('                /*상여세액공제*/         SUM(A.BNS_TAX_D)         BNS_TAX_D,  ');
                    Sql.Add('                /*상여기금출연*/         SUM(A.BNS_FUND_MN)       BNS_FUND_MN,');
                    Sql.Add('                /*상여갑근세징수*/       SUM(A.BNS_GATAX_C)       BNS_GATAX_C,');
                    Sql.Add('                /*상여주민세*/           SUM(A.BNS_RES_TAX)       BNS_RES_TAX,');
                    Sql.Add('                /*재형저축*/             SUM(A.JAEH_SVG)          JAEH_SVG,   ');
                    Sql.Add('                /*근로자장기저축*/       SUM(A.WKER_SVG)          WKER_SVG,   ');
                    Sql.Add('                /*농어촌특별세*/         SUM(A.RURAL_TAX)         RURAL_TAX,  ');
                    Sql.Add('                /*비과세*/               SUM(A.EXEMPT)            EXEMPT,     ');
                    Sql.Add('                /*교원공제금*/           SUM(A.TEACH_MN)          TEACH_MN,   ');
                    Sql.Add('                /*교원공제대출*/         SUM(A.TEACH_LND)         TEACH_LND,  ');
                    Sql.Add('                /*국민연금*/             SUM(A.NPEN_MONY)         NPEN_MONY,  ');
                    Sql.Add('                /*의료보험료*/           SUM(A.CAREINS_MN)        CAREINS_MN, ');
                    Sql.Add('                /*마을금고상환*/         SUM(A.VILBNK_RPY)        VILBNK_RPY, ');
                    Sql.Add('                /*노조회비*/             SUM(A.UNFEE_DED)         UNFEE_DED,  ');
                    Sql.Add('                /*기숙사비*/             SUM(A.DON_DED)           DON_DED,    ');
                    Sql.Add('                /*장기발전기금*/         SUM(A.LFUND_DED)         LFUND_DED,  ');
                    Sql.Add('                /*간호협회비*/           SUM(A.ASCN_DED)          ASCN_DED,   ');
                    Sql.Add('                /*함수회비*/             SUM(A.HAMSU_DED)         HAMSU_DED,  ');
                    Sql.Add('                /*주차요금*/             SUM(A.PARKI_DED)         PARKI_DED,  ');
                    Sql.Add('                /*은행대출상환*/         SUM(A.BNKLN_DED)         BNKLN_DED,  ');
                    Sql.Add('                /*기부금*/               SUM(A.DONAT_MONY)        DONAT_MONY, ');
                    Sql.Add('                /*기타테니스*/           SUM( CASE A.JOBTYPE1_CD WHEN ''3'' THEN A.OTH_TENNIS ELSE 0 END ) OTH_TENNIS1,  ');
                    Sql.Add('                /*기타의국*/             SUM(A.OTH_DR)            OTH_DR,     ');
                    Sql.Add('                /*기타내과임상*/         SUM(A.OTH_INLAB)         OTH_INLAB,  ');
                    Sql.Add('                /*기타공제금액1*/        SUM(A.OTH_D_MN1)         OTH_D_MN1,  ');
                    Sql.Add('                /*기타공제금액2*/        SUM(A.OTH_D_MN2)         OTH_D_MN2,  ');
                    Sql.Add('                /*정산예치금*/           SUM(A.DEPOSIT)           DEPOSIT,    ');
                    Sql.Add('                /*의과치과회비*/         SUM( CASE A.JOBTYPE1_CD WHEN ''2'' THEN A.OTH_TENNIS ELSE 0 END )  OTH_TENNIS2, ');
                    Sql.Add('                /*고용보험*/             SUM(A.EMP_INS)           EMP_INS,     ');
                    Sql.Add('                /*산재보험*/             SUM(A.INDI_INS)          INDI_INS,    ');
                    Sql.Add('                /*공제액계*/             SUM(A.D_MONY_SUM)        D_MONY_SUM,  ');
                    Sql.Add('                /*급여총액*/             SUM(A.PY_T_SUM)          PY_T_SUM,    ');
                    Sql.Add('                /*실수령액*/             SUM(A.NETINCOM)          NETINCOM,    ');
                    Sql.Add('                /*채권가압류*/           SUM(A.CREDIT_FS)         CREDIT_FS,   ');
                    Sql.Add('                /*당직비*/               SUM(A.ONWTCH_MN)         ONWTCH_MN,   ');
                    Sql.Add('                /*명절휴가비*/           SUM(A.TVAC_BON)          TVAC_BON,    ');
                    Sql.Add('                /*연구보조비*/           SUM(A.RSRCH_ALW)         RSRCH_ALW,   ');
                    Sql.Add('                /*국고교원보조*/         SUM(A.NT_TEACH_S)        NT_TEACH_S,  ');
                    Sql.Add('                /*정액교육지원비*/       SUM(A.FX_EDU_S)          FX_EDU_S,    ');
                    Sql.Add('                /*교재연구비*/           SUM(A.TEXT_RSRCH)        TEXT_RSRCH,  ');
                    Sql.Add('                /*교수직연구비*/         SUM(A.PROF_RSRCH)        PROF_RSRCH,  ');
                    Sql.Add('                /*교수직치과성과급*/     SUM(A.PROF_DENBN)        PROF_DENBN,  ');
                    Sql.Add('                /*명절근무수당*/         SUM(A.TVAC_WKALW)        TVAC_WKALW,  ');
                    Sql.Add('                /*별정직책수당*/         SUM(A.SP_C_ALW)          SP_C_ALW,    ');
                    Sql.Add('                /*별정업무보조수당*/     SUM(A.SP_P_ALW)          SP_P_ALW,    ');
                    Sql.Add('                /*별정전문직수당*/       SUM(A.SP_E_ALW)          SP_E_ALW,    ');
                    Sql.Add('                /*통상임금*/             SUM(A.NORMAL_SAL)        NORMAL_SAL,  ');
                    Sql.Add('                                         SUM(A.TRA_SPRT_ALW)      TRA_SPRT_ALW,   ');
                    Sql.Add('                                         SUM(A.COO_TRT_ALW)       COO_TRT_ALW,   ');
                    Sql.Add('                /*당직비계산*/           MAX(B.ONWATCH)           ONWATCH_TOT  ');
                    Sql.Add('     FROM GBMOSALT A,                                                          ');
                    Sql.Add('               (  /*당직비 구하기*/                                            ');
                    Sql.Add('            SELECT                                                    ');
                    Sql.Add('                       SUM(C.ITM_MN * A.ONWATCH1 + D.ITM_MN * A.ONWATCH2)        ONWATCH  ');
                    Sql.Add('            FROM GBONWATT A, GBSALBCT B, GBPYNMMT C, GBPYNMMT D                ');
                    Sql.Add('            WHERE 1   =    1   ');
                    if Trim(PY_DT) <> '' then
                    Sql.Add('              AND A.YR_MON = ' + '''' + PY_DT + '''  ');
                    if Trim(ID) <> '' then
                    Sql.Add('              AND B.ID = ISNULL(' + '''' + Trim(ID) + ''', B.ID )  ');
                    Sql.Add('              AND B.ID = A.ID                                                  ');
                    Sql.Add('              AND C.ITM_LAR_CD = ''EG''    ');  ///* 일직,숙직비 코드가 바뀌면 수정해야 함. */
                    Sql.Add('              AND C.ITM_SMA_CD = ''IL''    ');
                    Sql.Add('              AND D.ITM_LAR_CD = ''EG''    ');
                    Sql.Add('              AND D.ITM_SMA_CD = ''SUK''  ) B ');
                    Sql.Add('   WHERE 1    =   1 ');
                    if Trim(PY_DT) <> '' then
                    Sql.Add('     AND A.PY_DT       LIKE ' + '''' + Trim(PY_DT) + ''' ||''%''   ');
                    if Trim(PY_CD) <> '' then
                    Sql.Add('     AND A.PY_CD       = ' + '''' + Trim(PY_CD) + ''' ');
                    if Trim(iD) <> '' then
                    Sql.Add('     AND A.ID = ISNULL(' + '''' + Trim(ID) + ''', A.ID ) ');
                    Sql.Add('     AND A.END_CLS = ''Y'' ');
                    Sql.Add('     GROUP BY ID  ');
                    Memo1.Text := '';
                    Memo1.Text := Sql.Text;
                    Open;
               end;
          Finally
          end;
end;



procedure TGBP000S.prQueryRet;
begin
     if (Length(Ed_ID.Caption) < 5) then
     begin
          ShowMessage('개인번호를 정확히 입력하여 주십시요!');
          exit;
     end;
     Try
          sysDelay(1);
           GASPLHS := TGASPLHS.create(Application);
           GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
           GASPLHS.Show;
           GASPLHS.Refresh;

          //CDSet_CommonGata_Open(Trim(Ed_ID.Caption));
          CDSet_Open_Procedure(Trim(Ed_ID.Caption),Trim(CDSet3.FieldByName('PY_DT').AsString),Trim(CDSet3.FieldByName('PY_CD').AsString));
          if Trim(CDSet1.FieldByName('ID').AsString) = '' then
          begin
            ShowMessage('현재 급여작업이 진행중입니다. 다음에 다시 조회 부탁드립니다.');
            exit;
          end;
          With stgd_List do
          begin
               Cells[1,0]  := Format('%16.0n',[CDSet1PYMT_HUND.Value]);
               Cells[1,1]  := Format('%16.0n',[CDSet1PYMT_BON.Value]);
               Cells[1,2]  := Format('%16.0n',[CDSet1DUTY_ALW.Value]);
               Cells[1,3]  := Format('%16.0n',[CDSet1JOB_ALW.Value]);
               Cells[1,4]  := Format('%16.0n',[CDSet1TRT_ALW.Value]);
               Cells[1,5]  := Format('%16.0n',[CDSet1PRTRT_ALW.Value]);
               Cells[1,6]  := Format('%16.0n',[CDSet1TECH_ALW.Value]);
               Cells[1,7]  := Format('%16.0n',[CDSet1MNTR_ALW.Value]);
               Cells[1,8]  := Format('%16.0n',[CDSet1SPEC_ALW.Value]);
               Cells[1,9]  := Format('%16.0n',[CDSet1AUDT_ALW.Value]);
               Cells[1,10] := Format('%16.0n',[CDSet1SEC_ALW.Value]);
               Cells[1,11] := Format('%16.0n',[CDSet1LDR_ALW.Value]);
               Cells[1,12] := Format('%16.0n',[CDSet1FXMN_ALW.Value]);
               Cells[1,13] := Format('%16.0n',[CDSet1LTERM_ALW.Value]);
               Cells[1,14] := Format('%16.0n',[CDSet1LVSPRT_ALW.Value]);
               Cells[1,15] := Format('%16.0n',[CDSet1MEAL_SPRT_M.Value]);
               Cells[1,16] := Format('%16.0n',[CDSet1TRAF_SPRT_M.Value]);
               Cells[1,17] := Format('%16.0n',[CDSet1FAMLY_ALW.Value]);
               Cells[1,18] := Format('%16.0n',[CDSet1DNGR_ALW.Value]);
               Cells[1,19] := Format('%16.0n',[CDSet1DWOO_ALW.Value]);
               Cells[1,20] := Format('%16.0n',[CDSet1OTH1_ALW.Value]);
               Cells[1,21] := Format('%16.0n',[CDSet1OTH2_ALW.Value]);
               Cells[1,22] := Format('%16.0n',[CDSet1COO_TRT_ALW.Value]);
               //Cells[1,23] := Format('%16.0n',[CDSet1OTHER_PY1.Value]);    //COO_TRT_ALW
               Cells[1,23] := Format('%16.0n',[CDSet1OTHER_PY1.Value]);
               Cells[1,24] := Format('%16.0n',[CDSet1OTHER_PY2.Value]);
               Cells[1,25] := Format('%16.0n',[CDSet1TEEN_FEE.Value]);
               Cells[3,0]  := Format('%16.0n',[CDSet1UNIV_SPRT.Value]);
               Cells[3,1]  := Format('%16.0n',[CDSet1PRMT_ALW.Value]);
               Cells[3,2]  := Format('%16.0n',[CDSet1HOLI_ALW.Value]);
               Cells[3,3]  := Format('%16.0n',[CDSet1OT_ALW.Value]);
               Cells[3,4]  := Format('%16.0n',[CDSet1NGT_ALW.Value]);
               Cells[3,5]  := Format('%16.0n',[CDSet1NNGT_ALW.Value]);
               Cells[3,6]  := Format('%16.0n',[CDSet1PTM_PTMPY.Value]);
               Cells[3,7]  := Format('%16.0n',[CDSet1PTM_OTPY.Value]);
               Cells[3,8]  := Format('%16.0n',[CDSet1BNS.Value]);
               Cells[3,9]  := Format('%16.0n',[CDSet1SPC_BNS.Value]);
               Cells[3,10] := Format('%16.0n',[CDSet1PTRAIN_MN.Value]);
               Cells[3,11] := Format('%16.0n',[CDSet1ATT_ALW.Value]);
               Cells[3,12] := Format('%16.0n',[CDSet1INCNTIV.Value]);
               Cells[3,13] := Format('%16.0n',[CDSet1NOREST_ALW.Value]);
               Cells[3,14] := Format('%16.0n',[CDSet1TVAC_BON.Value]);
               Cells[3,15] := Format('%16.0n',[CDSet1RSRCH_ALW.Value]);
               Cells[3,16] := Format('%16.0n',[CDSet1NT_TEACH_S.Value]);
               Cells[3,17] := Format('%16.0n',[CDSet1FX_EDU_S.Value]);
               Cells[3,18] := Format('%16.0n',[CDSet1TEXT_RSRCH.Value]);
               Cells[3,19] := Format('%16.0n',[CDSet1PROF_RSRCH.Value]);
               Cells[3,20] := Format('%16.0n',[CDSet1PROF_DENBN.Value]);
               Cells[3,21] := Format('%16.0n',[CDSet1TVAC_WKALW.Value]);
               Cells[3,22] := Format('%16.0n',[CDSet1SP_C_ALW.Value]);
               Cells[3,23] := Format('%16.0n',[CDSet1SP_P_ALW.Value]);
               Cells[3,24] := Format('%16.0n',[CDSet1SP_E_ALW.Value]);
               Cells[3,25] := Format('%16.0n',[CDSet1ONWTCH_MN.Value]);
               Cells[5,0]  := Format('%16.0n',[CDSet1NORMAL_SAL.Value]);
               Cells[5,1]  := Format('%16.0n',[CDSet1PY_GATAX.Value]);
               Cells[5,2]  := Format('%16.0n',[CDSet1PY_TAX_D.Value]);
               Cells[5,3]  := Format('%16.0n',[CDSet1PY_FUND_MN.Value]);
               Cells[5,4]  := Format('%16.0n',[CDSet1PY_GATAX_C.Value]);
               Cells[5,5]  := Format('%16.0n',[CDSet1PY_RES_TAX.Value]);
               Cells[5,6]  := Format('%16.0n',[CDSet1BNS_GATAX.Value]);
               Cells[5,7]  := Format('%16.0n',[CDSet1BNS_TAX_D.Value]);
               Cells[5,8]  := Format('%16.0n',[CDSet1BNS_FUND_MN.Value]);
               Cells[5,9]  := Format('%16.0n',[CDSet1BNS_GATAX_C.Value]);
               Cells[5,10] := Format('%16.0n',[CDSet1BNS_RES_TAX.Value]);
               Cells[5,11] := Format('%16.0n',[CDSet1JAEH_SVG.Value]);
               Cells[5,12] := Format('%16.0n',[CDSet1WKER_SVG.Value]);
               Cells[5,13] := Format('%16.0n',[CDSet1RURAL_TAX .Value]);
               Cells[5,14] := Format('%16.0n',[CDSet1EXEMPT.Value]);
               Cells[5,15] := Format('%16.0n',[CDSet1TEACH_MN.Value]);
               Cells[5,16] := Format('%16.0n',[CDSet1TEACH_LND.Value]);
               Cells[5,17] := Format('%16.0n',[CDSet1NPEN_MONY.Value]);
               Cells[5,18] := Format('%16.0n',[CDSet1CAREINS_MN.Value]);
               Cells[5,19] := Format('%16.0n',[CDSet1VILBNK_RPY.Value]);
               Cells[5,20] := Format('%16.0n',[CDSet1UNFEE_DED.Value]);
               Cells[5,21] := Format('%16.0n',[CDSet1DON_DED.Value]);
               Cells[5,22] := Format('%16.0n',[CDSet1LFUND_DED.Value]);
               Cells[5,23] := Format('%16.0n',[CDSet1ASCN_DED.Value]);
               Cells[5,24] := Format('%16.0n',[CDSet1HAMSU_DED.Value]);
               Cells[5,25] := Format('%16.0n',[CDSet1PARKI_DED.Value]);
               Cells[7,0]  := Format('%16.0n',[CDSet1BNKLN_DED.Value]);
               Cells[7,1]  := Format('%16.0n',[CDSet1DONAT_MONY.Value]);
               Cells[7,2]  := Format('%16.0n',[CDSet1OTH_TENNIS1.Value]);
               Cells[7,3]  := Format('%16.0n',[CDSet1OTH_DR.Value]);
               Cells[7,4]  := Format('%16.0n',[CDSet1OTH_INLAB.Value]);
               Cells[7,5]  := Format('%16.0n',[CDSet1OTH_D_MN1.Value]);
               Cells[7,6]  := Format('%16.0n',[CDSet1OTH_D_MN2.Value]);
               Cells[7,7]  := Format('%16.0n',[CDSet1DEPOSIT.Value]);
               Cells[7,8]  := Format('%16.0n',[CDSet1OTH_TENNIS2.Value]);
               Cells[7,9]  := Format('%16.0n',[CDSet1EMP_INS.Value]);
               Cells[7,10] := Format('%16.0n',[CDSet1INDI_INS.Value]);
               Cells[7,11] := Format('%16.0n',[CDSet1D_MONY_SUM.Value]);
               Cells[7,12] := Format('%16.0n',[CDSet1PY_T_SUM.Value]);
               Cells[7,13] := Format('%16.0n',[CDSet1NETINCOM.Value]);
               Cells[7,14] := Format('%16.0n',[CDSet1CREDIT_FS.Value]);
               Cells[7,25] := Format('%16.0n',[CDSet1ONWATCH_TOT.Value]);
          end;
     Finally
           GASPLHS.Hide;
           GASPLHS.Free;
     end;
end;

procedure TGBP000S.stgd_ListDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
  if ACol mod 2  = 0 then
  begin {항목 출력}
    With (Sender As TStringGrid).Canvas do
    begin
      Brush.Color := clBtnFace;
      FillRect(Rect);
      if ((ARow = 0)  and (ACol = 4)) or ((ARow = 11) and (ACol = 6)) or
         ((ARow = 12) and (ACol = 6)) or ((ARow = 13) and (ACol = 6)) or
         ((ARow = 14) and (ACol = 6)) then
        Font.Color := clRed
      else if (ARow = 25) and (ACol = 6) then
        Font.Color := clBlue
      else if ACol >= 4 then
        Font.Color := clNavy
      else
        Font.Color := clBlack;

      //TextOut(Rect.Right - (Length((Sender As TStringGrid).Cells[ACol,ARow])), Rect.Top+2, (Sender As TStringGrid).Cells[ACol,ARow]);
      TextOut(Rect.Left+10, Rect.Top+2, (Sender As TStringGrid).Cells[ACol,ARow]);
    end;
  end
  else if ACol mod 2  = 1 then
  begin {금액 출력}
    With (Sender As TStringGrid).Canvas do
    begin
      Brush.Color := clWhite;
      FillRect(Rect);
      if  ((ARow = 0)  and (ACol = 5)) or ((ARow = 11) and (ACol = 7)) or
          ((ARow = 12) and (ACol = 7)) or ((ARow = 13) and (ACol = 7)) or
          ((ARow = 14) and (ACol = 7)) then
        Font.Color := clRed
      else if (ARow = 25) and (ACol = 7) then
        Font.Color := clBlue
      else if ACol >= 5 then
        Font.Color := clNavy
      else
        Font.Color := clBlack;

      TextOut(Rect.Left+2, Rect.Top+2, (Sender As TStringGrid).Cells[ACol,ARow]);
      //TextOut(Rect.Left + 5 + (Length((Sender As TStringGrid).Cells[ACol,ARow])), Rect.Top+2, (Sender As TStringGrid).Cells[ACol,ARow]);
    end;
  end;
end;

Procedure TGBP000S.String_Gride_Setting;
var
  i,j : Integer;
begin

  With stgd_List do
  begin
    For i := 0 to ColCount - 1 do
    begin
      For j := 0 to RowCount - 1 do
      begin
        Cells[i,j]  := '';
      end;
    end;
    
    Cells[0,0]  := '본 봉 １００％';
    Cells[0,1]  := '본          봉';
    Cells[0,2]  := '직  책  수  당';
    Cells[0,3]  := '직  무  수  당';
    Cells[0,4]  := '진  료  수  당';
    Cells[0,5]  := '지정 진료 수당';
    Cells[0,6]  := '기  술  수  당';
    Cells[0,7]  := '출  납  수  당';
    Cells[0,8]  := '별  정  수  당';
    Cells[0,9]  := '감  사  수  당';
    Cells[0,10] := '비  서  수  당';
    Cells[0,11] := '반  장  수  당';
    Cells[0,12] := '정  액  수  당';
    Cells[0,13] := '장기 근속 수당';
    Cells[0,14] := '가계 보조 수당';
    Cells[0,15] := '급 식 보 조 비';
    Cells[0,16] := '교 통 보 조 비';
    Cells[0,17] := '가  족  수  당';
    Cells[0,18] := '위  험  수  당';
    Cells[0,19] := '대  우  수  당';
    Cells[0,20] := '대 민 지 원 비';
    Cells[0,21] := '보  건  수  당';
    Cells[0,22] := '기 타 수 당 ３';
    //Cells[0,23] := '야  간  가  산';
    Cells[0,23] := '기 타 지 급 １';
    Cells[0,24] := '기 타 지 급 ２';
    Cells[0,25] := '중 고 학 자 금';
    
    Cells[2,0]  := '대학 학비 보조';
    Cells[2,1]  := '업 무 보 조 비';
    Cells[2,2]  := '휴일 근무 수당';
    Cells[2,3]  := '시 간 외 수 당';
    Cells[2,4]  := '야간 근무 수당';
    Cells[2,5]  := '통상 야근 수당';
    Cells[2,6]  := '단시간  시간급';
    Cells[2,7]  := '단시간ＯＴ수당';
    Cells[2,8]  := '상    여    금';
    Cells[2,9]  := '특 별 상 여 금';
    Cells[2,10] := '체 력 단 련 비';
    Cells[2,11] := '정  근  수  당';
    Cells[2,12] := '성    과    급';
    Cells[2,13] := '연 월 차 수 당';
    Cells[2,14] := '명 절 휴 가 비';
    Cells[2,15] := '연 구 보 조 비';
    Cells[2,16] := '국고 교원 보조';
    Cells[2,17] := '정액교육지원비';
    Cells[2,18] := '교 재 연 구 비';
    Cells[2,19] := '교수직  연구비';
    Cells[2,20] := '교수치과성과급';
    Cells[2,21] := '명절 근무 수당';
    Cells[2,22] := '별정 직책 수당';
    Cells[2,23] := '별정 업무 보조';
    Cells[2,24] := '별정전문직수당';
    Cells[2,25] := '당    직    비';



    Cells[4,0]  := '통  상  임  금';
    Cells[4,1]  := '급 여 갑 근 세';
    Cells[4,2]  := '급여 세액 공제';
    Cells[4,3]  := '급여기금출연금';
    Cells[4,4]  := '갑근세  징수액';
    Cells[4,5]  := '급 여 주 민 세';
    Cells[4,6]  := '상 여 갑 근 세';
    Cells[4,7]  := '상여 세액 공제';
    Cells[4,8]  := '상여 기금 출연';
    Cells[4,9]  := '상여갑근세징수';
    Cells[4,10] := '상 여 주 민 세';
    Cells[4,11] := '재  형  저  축';
    Cells[4,12] := '근로자장기저축';
    Cells[4,13] := '농어촌  특별세';
    Cells[4,14] := '비    과    세';
    Cells[4,15] := '교 원 공 제 금';
    Cells[4,16] := '교원 공제 대출';
    Cells[4,17] := '국  민  연  금';
    Cells[4,18] := '의 료 보 험 료';
    Cells[4,19] := '마을 금고 상환';
    Cells[4,20] := '노  조  회  비';
    Cells[4,21] := '기  숙  사  비';
    Cells[4,22] := '장기 발전 기금';
    Cells[4,23] := '간 호 협 회 비';
    Cells[4,24] := '함  춘  회  비';
    Cells[4,25] := '주  차  요  금';
    Cells[6,0]  := '은행 대출 상환';
    Cells[6,1]  := '기    부    금';
    Cells[6,2]  := '기 타 테 니 스';
    Cells[6,3]  := '기  타  의  국';
    Cells[6,4]  := '기타 내과 임상';
    Cells[6,5]  := '건강보험  정산';
    Cells[6,6]  := '생  휴  공  제';
    Cells[6,7]  := '정 산 예 치 금';
    Cells[6,8]  := '의과 치과 회비';
    Cells[6,9]  := '고  용  보  험';
    Cells[6,10] := '산  재  보  험';
    Cells[6,11] := '공  제  액  계';
    Cells[6,12] := '급  여  총  액';
    Cells[6,13] := '실  수  령  액';
    Cells[6,14] := '채 권 가 압 류';
    Cells[6,25] := '실  당  직  비';
  end;
end;
procedure TGBP000S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     //SpinEdit2.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
     GBDMS.CDSet_Sysdate.Active := False;
     Ed_ID.Caption :=  s_UserId;
     StaticText3.Caption :=  S_Dept_Nm;
     Year_Pay_List(s_UserId,sped_Year.Text);
     CDSet_CommonGata_Open(Trim(Ed_ID.Caption));
     String_Gride_Setting;
end;

procedure TGBP000S.CDSet_CommonGata_Open(ID : String);
begin
  with CDSet2 do
  begin
    Sql.Clear;
    SQl.Add(' SELECT * FROM GAINSAMT');
    Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
    Open;
  end;
  StaticText2.Caption := CDSet2.FieldByName('NM').AsString;
end;

procedure TGBP000S.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGBP000S.bbt_QueryClick(Sender: TObject);
begin
     //String_Gride_Setting;
     prQueryRet;
end;

procedure TGBP000S.bbt_PreviewClick(Sender: TObject);
var
  sDate, sNorestY,PY_CD, JOBTYPE:string;
  sString : String;
begin
    sString := InputBox('비밀번호확인', '비밀번호입력', '');
    if sString = s_PassWord then
    begin
          CDSet_Open_Procedure(Trim(Ed_ID.Caption),Trim(CDSet3.FieldByName('PY_DT').AsString),Trim(CDSet3.FieldByName('PY_CD').AsString));
          if Trim(CDSet1.FieldByName('ID').AsString) = '' then
          begin
            ShowMessage('현재 급여작업이 진행중입니다. 다음에 다시 조회 부탁드립니다.');
            exit;
          end;
           {조회 일자 받아오기}
           sDate := CDSet3.FieldByName('PY_DT').AsString;
           Try
                GASPLHS := TGASPLHS.create(Application);
                GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
                GASPLHS.Show;
                GASPLHS.Refresh;

                {직종판단함수 Call - mUtils}
                PY_CD := CDSet3.FieldByName('PY_CD').AsString;
                JOBTYPE := CDSet3.FieldByName('JOBTYPE1_CD').AsString;
                // 연월차 연도
                sNorestY := IntToStr(StrToInt(Copy(sped_Year.Text,1,4)) - 1);

                  if JOBTYPE = '1' then {일반직을 선택했을 시}
                  begin
                    GB2521R := TGB2521R.Create(Application);
                    GB2521R.QuickRep1.PreviewInitialState :=  wsMaximized;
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
                             Sql.Add('                   /*특근시간제주휴일시간수*/      A.COO_TRT_ALW           COO_TRT_ALW,    ');
                             Sql.Add('                   /*특근시간제주휴일시간수*/      A.TRA_SPRT_ALW          TRA_SPRT_ALW,   ');
                             Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                             Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                             Sql.Add('    WHERE 1    =    1  ');
                             if Trim(sDate) <> '' then
                             Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                             if Trim(PY_CD) <> '' then
                             Sql.Add('      AND A.PY_CD = ' + '''' + Trim(PY_CD) + '''    ');
                             if Trim(ed_Id.Caption) <> '' then // 개인별 출력
                             Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Caption) + ''', A.ID)  ');
                             Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                             Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                             Memo1.Text := '';
                             Memo1.Text := Sql.Text;
                             Open;
                      end;
                    {급여지급 년월을 레포트에 출력}
                    GB2521R.qrlb_Y.Caption := Copy(sDate,1,4);
                    GB2521R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate,5,2)));

                    if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                      GB2521R.QuickRep1.Preview
                    else
                      GB2521R.QuickRep1.Print;
                    end;
                    GB2521R.Close;
                  end
                  else if JOBTYPE = '2' then {전공의를 선택하면}
                  begin
                    GB2522R := TGB2522R.Create(Application);
                    GB2522R.QuickRep1.PreviewInitialState :=  wsMaximized;
                    with GB2522R do
                    begin
                           with CDSet1 do
                           begin
                                  Sql.Clear;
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
                                  Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                                  Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                                  Sql.Add('    WHERE 1    =    1  ');
                                  if Trim(sDate) <> '' then
                                  Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                                  if Trim(PY_CD) <> '' then
                                  Sql.Add('      AND A.PY_CD = ' + '''' + Trim(PY_CD) + '''    ');
                                  if Trim(ed_Id.Caption) <> '' then // 개인별 출력
                                  Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Caption) + ''', A.ID)     ');
                                  Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                                  Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                                  Memo1.Text := '';
                                  Memo1.Text := Sql.Text;
                                  Open;
                           end;
                          {급여지급 년월을 레포트에 출력}
                          GB2522R.qrlb_Y.Caption := Copy(sDate,1,4);
                          GB2522R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate,5,2)));

                          if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                               GB2522R.QuickRep1.Preview
                          else
                               GB2522R.QuickRep1.Print;
                    end;
                    GB2522R.Close;
                  end
                  else if JOBTYPE = '3' then {교수직을 선택하면}
                  begin
                    GB2523R := TGB2523R.Create(Application);
                    GB2523R.QuickRep1.PreviewInitialState :=  wsMaximized;
                    with GB2523R do
                    begin
                           with CDSet1 do
                           begin
                                  Sql.Clear;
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
                                  Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                                  Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                                  Sql.Add('    WHERE 1    =    1  ');
                                  if Trim(sDate) <> '' then
                                  Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                                  if Trim(PY_CD) <> '' then
                                  Sql.Add('      AND A.PY_CD = ' + '''' + Trim(PY_CD) + '''    ');
                                  if Trim(ed_Id.Caption) <> ''  then // 개인별 출력
                                  Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Caption) + ''', A.ID)             ');
                                  Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                                  Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                                  Memo1.Text := '';
                                  Memo1.Text := Sql.Text;
                                  Open;
                           end;
                          {급여지급 년월을 레포트에 출력}
                          GB2523R.qrlb_Y.Caption := Copy(sDate,1,4);
                          GB2523R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate,5,2)));
                          if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                               GB2523R.QuickRep1.Preview
                          else
                               GB2523R.QuickRep1.Print;
                    end;
                    GB2523R.Close;
                  end
                  else {시간제를 선택했을 시}
                  begin
                    GB2524R := TGB2524R.Create(Application);
                    GB2524R.QuickRep1.PreviewInitialState :=  wsMaximized;
                    with GB2524R do
                    begin
                           with CDSet1 do
                           begin
                                  Sql.Clear;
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
                                  Sql.Add('                   /* sort 순서 */                 B.SERIALNO              SERIALNO        ');
                                  Sql.Add('     FROM GBMOSALT A, CCDEPART B                                                           ');
                                  Sql.Add('    WHERE 1    =    1  ');
                                  if Trim(sDate) <> '' then
                                  Sql.Add('      AND A.PY_DT = ' + '''' + Trim(sDate) + '''    ');
                                  if Trim(PY_CD) <> '' then
                                  Sql.Add('      AND A.PY_CD = ' + '''' + Trim(PY_CD) + '''    ');
                                  if Trim(ed_Id.Caption) <> '' then // 개인별 출력
                                  Sql.Add('      AND A.ID = ISNULL(' + '''' + Trim(ed_Id.Caption) + ''', A.ID)             ');
                                  Sql.Add('      AND B.DEPT_CD =* A.COST_UNT_CD       ');
                                  Sql.Add('      AND (A.PY_T_SUM + A.ONWTCH_MN) > 0   ');
                                  Memo1.Text := '';
                                  Memo1.Text := Sql.Text;
                                  Open;
                           end;
                          {급여지급 년월을 레포트에 출력}
                          GB2524R.qrlb_Y.Caption := Copy(sDate,1,4);
                          GB2524R.qrlb_M.Caption := IntToStr(StrToInt(Copy(sDate,5,2)));

                          if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                               GB2524R.QuickRep1.Preview
                          else
                               GB2524R.QuickRep1.Print;
                    end;
                    GB2524R.Close;
                  end;
           Finally
                GASPLHS.Hide;
                GASPLHS.Free;
           End;
     end
     else
     begin
        ShowMessage('비밀번호를 다시 입력하십시오.');
     end;
end;

procedure TGBP000S.Year_Pay_List(ID,SPAY : String);
begin
  with CDSet3 do
  begin
     Sql.Clear;
     Sql.Add('  SELECT /*급여지급일  */    PY_DT    PY_DT,  ');
     Sql.Add('         /*대분직종    */    PY_CD    PY_CD,   ');
     Sql.Add('         /*대분직종    */    JOBTYPE1_CD    JOBTYPE1_CD,   ');
     Sql.Add('         /*대분직종    */    END_CLS  END_CLS   ');
     Sql.Add('   FROM GBMOSALT                           ');
     Sql.Add('   WHERE PY_DT LIKE ISNULL(' + '''' + Trim(SPAY) + '%'',PY_DT)     ');
     Sql.Add('     AND ID = ' + '''' + Trim(ID) + '''  ');
     Sql.Add('   ORDER BY PY_DT DESC ');
     Open;
  end;
end;

procedure TGBP000S.bbt_Y_ResultClick(Sender: TObject);
begin
    Year_Pay_List(Trim(Ed_ID.Caption), sped_Year.Text);
end;

procedure TGBP000S.DBGEH_YearDblClick(Sender: TObject);
var
  sString : String;
begin
    sString := InputBox('비밀번호확인', '비밀번호입력', '');
    if sString = s_PassWord then
    begin
     //String_Gride_Setting;
     //Timer1.Enabled := True;
     if Trim(DBGEH_Year.Fields[0].AsString) <> '' then
      prQueryRet;
    end
    else
      ShowMessage('비밀번호를 다시 입력하십시오.');
end;

procedure TGBP000S.sped_YearChange(Sender: TObject);
begin
  String_Gride_Setting;
end;

procedure TGBP000S.Timer1Timer(Sender: TObject);
begin
  if Timer1.Enabled then
  begin
    String_Gride_Setting;
    Timer1.Enabled := False;
  end;
end;

procedure TGBP000S.CDSet3CalcFields(DataSet: TDataSet);
begin
  if Trim(DataSet.FieldByName('PY_CD').AsString) = '1' then
    DataSet.FieldByName('PY_GBN').AsString := '일반급여'
  else
    DataSet.FieldByName('PY_GBN').AsString := '특별급여'
end;

procedure TGBP000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GBP000S := NIL;
    Action := CaFree;
end;

end.
