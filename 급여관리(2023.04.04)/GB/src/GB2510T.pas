unit GB2510T;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, DBCtrls,
    Db, DBClient, Printers, Spin, ADODB, //sButtonControl, sCustomButton,
    BaseGrid, AdvGrid, DBAdvGrd, DBGrids, Excels, RzPanel, RzRadGrp;

type
    TGB2510S = class(TForm)
        Panel1: TPanel;
        Panel2: TPanel;
        Panel3: TPanel;
        CDSet_List: TADOQuery;
        Memo1: TMemo;
        CDSet1: TADOQuery;
        CDSet1Calc_GATAX: TFloatField;
        CDSet1Calc_RES_TAX: TFloatField;
        CDSet1ID: TStringField;
        CDSet1NM: TStringField;
        CDSet1JOBTYPE_CD: TStringField;
        CDSet1JOBTYPE1_CD: TStringField;
        CDSet1POSRK_CD: TStringField;
        CDSet1NEW_PYSTEP: TStringField;
        CDSet1OLD_PYSTEP: TStringField;
        CDSet1CU_DUTY_CD: TStringField;
        CDSet1COST_UNT_CD: TStringField;
        CDSet1Lu_JobNm: TStringField;
        CDSet1Lu_PosrkNm: TStringField;
        CDSet1Lu_CostUntNm: TStringField;
        CDSet1IN_HOSPI_DT: TStringField;
        CDSet1PYBON_CLS: TStringField;
        CDSet1OTH_CLS: TStringField;
        CDSet1SPSE: TStringField;
        CDSet1DTAX_SPRT: TIntegerField;
        CDSet1SPRT: TIntegerField;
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
        CDSet1OTH_TENNIS: TBCDField;
        CDSet1OTH_DR: TBCDField;
        CDSet1OTH_INLAB: TBCDField;
        CDSet1OTH_D_MN1: TBCDField;
        CDSet1OTH_D_MN2: TBCDField;
        CDSet1DEPOSIT: TBCDField;
        CDSet1BOOK_MAGA: TBCDField;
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
        CDSet1COO_TRT_ALW: TBCDField;
        CDSet1SP_C_ALW: TBCDField;
        CDSet1SP_P_ALW: TBCDField;
        CDSet1SP_E_ALW: TBCDField;
        CDSet1NORMAL_SAL: TBCDField;
        CDSet1SSN: TStringField;
        CDSet1NPEN_DCSN: TBCDField;
        CDSet1RETCOM_ALW: TBCDField;
        CDSet1RETCOM_D_MN: TBCDField;
        CDSet1UNFEE_MN: TBCDField;
        DataSource1: TDataSource;
    AdvExcel1: TAdvExcel;
    Panel4: TPanel;
    RzPanel4: TRzPanel;
    rg_Jobtype1: TRzRadioGroup;
    rg_Print_File: TRzRadioGroup;
    RzGroupBox1: TRzGroupBox;
    cbxList: TComboBox;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    Label2: TLabel;
    Label42: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    Label45: TLabel;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    gbx_1310B: TRzGroupBox;
    Label4: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label1: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    cbx_Id: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_PosrkCd: TCheckBox;
    cbx_New_Pystep: TCheckBox;
    cbx_Cost_Unt_Cd: TCheckBox;
    pn_Seq4: TPanel;
    bbt_Cancel: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Exit: TBitBtn;
    spbt_SaveFile: TBitBtn;
    Label3: TLabel;
    CDSet1STVAC_BON: TBCDField;
    CDSet1SPARE_1: TBCDField;
    CDSet1SPARE_2: TBCDField;
        procedure FormClose(Sender: TObject; var Action: TCloseAction);
        procedure bbt_Exit1Click(Sender: TObject);
        procedure bbt_Print1Click(Sender: TObject);
        procedure FormShow(Sender: TObject);
        procedure cbx_Jobtype_CdClick(Sender: TObject);
        procedure bbt_Cancel1Click(Sender: TObject);
        procedure cbxListChange(Sender: TObject);
        procedure cbxListEnter(Sender: TObject);
        procedure cbxListKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure mskYMEnter(Sender: TObject);
        procedure mskYMKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure rg_JobtypeClick(Sender: TObject);
        procedure spbt_YMDownClick(Sender: TObject);
        procedure spbt_YMUpClick(Sender: TObject);
        procedure dblcbx_Hospi_ClsClick(Sender: TObject);
        procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure dblcbx_PycdClick(Sender: TObject);
        procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
        procedure FormKeyDown(Sender: TObject; var Key: Word;
            Shift: TShiftState);
        procedure spbt_SaveFile1Click(Sender: TObject);
    private
      { Private declarations }
        Index_String: string;
    public
      { Public declarations }
    end;

var
    GB2510S: TGB2510S;

const
    SELECT_STRING = '   SELECT          A.ID                    ID,                        ' +
        '                   A.NM                    NM,                        ' +
        '                   A.JOBTYPE_CD            JOBTYPE_CD,                ' +
        '                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ' +
        '                   A.POSRK_CD              POSRK_CD,                  ' +
        '                   A.NEW_PYSTEP            NEW_PYSTEP,                ' +
        '                   A.OLD_PYSTEP            OLD_PYSTEP,                ' +
        '                   A.CU_DUTY_CD            CU_DUTY_CD,                ' +
        '                   A.COST_UNT_CD           COST_UNT_CD,               ' +
        '                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ' +
        '                   A.PYBON_CLS             PYBON_CLS,                 ' +
        '                   A.OTH_CLS               OTH_CLS,                   ' +
        '                   A.SPSE                  SPSE,                      ' +
        '                   A.DTAX_SPRT             DTAX_SPRT,                 ' +
        '                   A.SPRT                  SPRT,                      ' +
        '                   A.RET_DT                RET_DT,                    ' +
        '                   A.SERIALNO              SERIALNO,                  ' +
        '                   B.PYMT_HUND             PYMT_HUND,                 ' +
        '                   B.PYMT_BON              PYMT_BON,                  ' +
        '                   B.DUTY_ALW              DUTY_ALW,                  ' +
        '                   B.JOB_ALW               JOB_ALW,                   ' +
        '                   B.TRT_ALW               TRT_ALW,                   ' +
        '                   B.PRTRT_ALW             PRTRT_ALW,                 ' +
        '                   B.TECH_ALW              TECH_ALW,                  ' +
        '                   B.MNTR_ALW              MNTR_ALW,                  ' +
        '                   B.SPEC_ALW              SPEC_ALW,                  ' +
        '                   B.AUDT_ALW              AUDT_ALW,                  ' +
        '                   B.SEC_ALW               SEC_ALW,                   ' +
        '                   B.LDR_ALW               LDR_ALW,                   ' +
        '                   B.FXMN_ALW              FXMN_ALW,                  ' +
        '                   B.LTERM_ALW             LTERM_ALW,                 ' +
        '                   B.LVSPRT_ALW            LVSPRT_ALW,                ' +
        '                   B.MEAL_SPRT_M           MEAL_SPRT_M,               ' +
        '                   B.TRAF_SPRT_M           TRAF_SPRT_M,               ' +
        '                   B.FAMLY_ALW             FAMLY_ALW,                 ' +
        '                   B.DNGR_ALW              DNGR_ALW,                  ' +
        '                   B.DWOO_ALW              DWOO_ALW,                  ' +
        '                   B.OTH1_ALW              OTH1_ALW,                  ' +
        '                   B.OTH2_ALW              OTH2_ALW,                  ' +
        '                   B.OTH3_ALW              OTH3_ALW,                  ' +
        '                   B.OTH5_ALW              OTH5_ALW,                  ' +
        '                   B.BNS_ALW               BNS_ALW,                  ' +
//        '                   B._ALW              OTH5_ALW,                  ' +
        '                   B.SDAY_ALW              SDAY_ALW,                  ' +                
        '                   B.OTHER_PY1             OTHER_PY1,                 ' +
        '     B.OTHER_PY2 + B.BOOK_MAGA             OTHER_PY2,                 ' +
        '                   B.TEEN_FEE              TEEN_FEE,                  ' +
        '                   B.UNIV_SPRT             UNIV_SPRT,                 ' +
        '                   B.PRMT_ALW              PRMT_ALW,                  ' +
        '                   B.HOLI_ALW              HOLI_ALW,                  ' +
        '                   B.OT_ALW                OT_ALW,                    ' +
        '                   B.NGT_ALW               NGT_ALW,                   ' +
        '                   B.NNGT_ALW              NNGT_ALW,                  ' +
        '                   B.PTM_PTMPY             PTM_PTMPY,                 ' +
        '                   B.PTM_OTPY              PTM_OTPY,                  ' +
        '                   B.BNS                   BNS,                       ' +
        '                   B.SPC_BNS               SPC_BNS,                   ' +
        '                   B.PTRAIN_MN             PTRAIN_MN,                 ' +
        '                   B.ATT_ALW               ATT_ALW,                   ' +
        '                   B.INCNTIV               INCNTIV,                   ' +
        '                   B.NOREST_ALW            NOREST_ALW,                ' +
        '                   B.PY_GATAX              PY_GATAX,                  ' +
        '                   B.PY_TAX_D              PY_TAX_D,                  ' +
        '                   B.PY_FUND_MN            PY_FUND_MN,                ' +
        '                   B.PY_GATAX_C            PY_GATAX_C,                ' +
        '                   B.PY_RES_TAX            PY_RES_TAX,                ' +
        '                   B.BNS_GATAX             BNS_GATAX,                 ' +
        '                   B.BNS_TAX_D             BNS_TAX_D,                 ' +
        '                   B.BNS_FUND_MN           BNS_FUND_MN,               ' +
        '                   B.BNS_GATAX_C           BNS_GATAX_C,               ' +
        '                   B.BNS_RES_TAX           BNS_RES_TAX,               ' +
        '                   B.JAEH_SVG              JAEH_SVG,                  ' +
        '                   B.WKER_SVG              WKER_SVG,                  ' +
        '                   B.RURAL_TAX             RURAL_TAX,                 ' +
        '                   B.EXEMPT                EXEMPT,                    ' +
        '                   B.TEACH_MN              TEACH_MN,                  ' +
        '                   B.TEACH_LND             TEACH_LND,                 ' +
        '                   B.NPEN_MONY             NPEN_MONY,                 ' +
        '                   B.CAREINS_MN            CAREINS_MN,                ' +
        '                   B.VILBNK_RPY            VILBNK_RPY,                ' +
        '                   B.UNFEE_DED             UNFEE_DED,                 ' +
        '                   B.DON_DED               DON_DED,                   ' +
        '                   B.LFUND_DED             LFUND_DED,                 ' +
        '                   B.ASCN_DED              ASCN_DED,                  ' +
        '                   B.HAMSU_DED             HAMSU_DED,                 ' +
        '                   B.PARKI_DED             PARKI_DED,                 ' +
        '                   B.BNKLN_DED             BNKLN_DED,                 ' +
        '                   B.DONAT_MONY            DONAT_MONY,                ' +
        '                   B.OTH_TENNIS            OTH_TENNIS,                ' +
        '                   B.OTH_DR                OTH_DR,                    ' +
        '                   B.OTH_INLAB             OTH_INLAB,                 ' +
        '                   B.OTH_D_MN1             OTH_D_MN1,                 ' +
        '                   B.OTH_D_MN2             OTH_D_MN2,                 ' +
        '                   B.DEPOSIT               DEPOSIT,                   ' +
        '                   B.BOOK_MAGA             BOOK_MAGA,                 ' +
        '                   B.EMP_INS               EMP_INS,                   ' +
        '                   B.INDI_INS              INDI_INS,                  ' +
        '                   B.D_MONY_SUM            D_MONY_SUM,                ' +
        '                   B.PY_T_SUM              PY_T_SUM,                  ' +
        '                   B.NETINCOM              NETINCOM,                  ' +
        '                   B.CREDIT_FS             CREDIT_FS,                 ' +
        '                   B.ONWTCH_MN             ONWTCH_MN,                 ' +
        '                   B.TVAC_BON              TVAC_BON,                  ' +
        '                   B.STVAC_BON             STVAC_BON,                 ' +
        '                   B.RSRCH_ALW             RSRCH_ALW,                 ' +
        '                   B.NT_TEACH_S            NT_TEACH_S,                ' +
        '                   B.FX_EDU_S              FX_EDU_S,                  ' +
        '                   B.TEXT_RSRCH            TEXT_RSRCH,                ' +
        '                   B.PROF_RSRCH            PROF_RSRCH,                ' +
        '                   B.PROF_DENBN            PROF_DENBN,                ' +
        '                   B.TVAC_WKALW            TVAC_WKALW,                ' +
        '                   B.SP_C_ALW              SP_C_ALW,                  ' +
        '                   B.SP_P_ALW              SP_P_ALW,                  ' +
        '                   B.SP_E_ALW              SP_E_ALW,                  ' +
        '                   B.NORMAL_SAL            NORMAL_SAL,                ' +
        '                   B.CON_TRT_ALW           CON_TRT_ALW                ' +
        '   FROM    ( /*급여기본정보 TABLE에서 개인정보 가져오기*/             ' +
        '           SELECT                                                     ' +
        '                   A.ID                    ID,                        ' +
        '                   A.NM                    NM,                        ' +
        '                   A.JOBTYPE_CD            JOBTYPE_CD,                ' +
        '                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ' +
        '                   A.POSRK_CD              POSRK_CD,                  ' +
        '                   A.NEW_PYSTEP            NEW_PYSTEP,                ' +
        '                   A.OLD_PYSTEP            OLD_PYSTEP,                ' +
        '                   A.CU_DUTY_CD            CU_DUTY_CD,                ' +
        '                   A.COST_UNT_CD           COST_UNT_CD,               ' +
        '                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ' +
        '                   A.PYBON_CLS             PYBON_CLS,                 ' +
        '                   A.OTH_CLS               OTH_CLS,                   ' +
        '                   A.SPSE                  SPSE,                      ' +
        '                   A.DTAX_SPRT             DTAX_SPRT,                 ' +
        '                   A.SPRT                  SPRT,                      ' +
        '                   A.RET_DT                RET_DT,                    ' +
        '                   B.SERIALNO              SERIALNO                   ' +
        '           FROM  GBSALBCT A, CCDEPART B                               ' +
        '           WHERE A.JOBTYPE1_CD = ISNULL(:JOBTYPE1_CD_IN,A.JOBTYPE1_CD)' +
        '           AND   B.DEPT_CD(+) = A.COST_UNT_CD ) A,                    ' +
        '           (                                                          ' +
        '           SELECT  /*월별급여 TABLE에서 금액 가져오기*/               ' +
        '                                           ID,                        ' +
        '                   SUM(PYMT_HUND)          PYMT_HUND,                 ' +
        '                   SUM(PYMT_BON)           PYMT_BON,                  ' +
        '                   SUM(DUTY_ALW)           DUTY_ALW,                  ' +
        '                   SUM(JOB_ALW)            JOB_ALW,                   ' +
        '                   SUM(TRT_ALW)            TRT_ALW,                   ' +
        '                   SUM(PRTRT_ALW)          PRTRT_ALW,                 ' +
        '                   SUM(TECH_ALW)           TECH_ALW,                  ' +
        '                   SUM(MNTR_ALW)           MNTR_ALW,                  ' +
        '                   SUM(SPEC_ALW)           SPEC_ALW,                  ' +
        '                   SUM(AUDT_ALW)           AUDT_ALW,                  ' +
        '                   SUM(SEC_ALW)            SEC_ALW,                   ' +
        '                   SUM(LDR_ALW)            LDR_ALW,                   ' +
        '                   SUM(FXMN_ALW)           FXMN_ALW,                  ' +
        '                   SUM(LTERM_ALW)          LTERM_ALW,                 ' +
        '                   SUM(LVSPRT_ALW)         LVSPRT_ALW,                ' +
        '                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,               ' +
        '                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,               ' +
        '                   SUM(FAMLY_ALW)          FAMLY_ALW,                 ' +
        '                   SUM(DNGR_ALW)           DNGR_ALW,                  ' +
        '                   SUM(DWOO_ALW)           DWOO_ALW,                  ' +
        '                   SUM(OTH1_ALW)           OTH1_ALW,                  ' +
        '                   SUM(OTH2_ALW)           OTH2_ALW,                  ' +
        '                   SUM(OTH3_ALW)           OTH3_ALW,                  ' +
        '                   SUM(OTH5_ALW)           OTH3_ALW,                  ' +
        '                   SUM(BNS_ALW)            BNS_ALW,                   ' +
        '                   SUM(SDAY_ALW)           OTH3_ALW,                  ' +
        '                   SUM(OTHER_PY1)          OTHER_PY1,                 ' +
        '       SUM(OTHER_PY2 + BOOK_MAGA)          OTHER_PY2,                 ' +
        '                   SUM(TEEN_FEE)           TEEN_FEE,                  ' +
        '                   SUM(UNIV_SPRT)          UNIV_SPRT,                 ' +
        '                   SUM(PRMT_ALW)           PRMT_ALW,                  ' +
        '                   SUM(HOLI_ALW)           HOLI_ALW,                  ' +
        '                   SUM(OT_ALW)             OT_ALW,                    ' +
        '                   SUM(NGT_ALW)            NGT_ALW,                   ' +
        '                   SUM(NNGT_ALW)           NNGT_ALW,                  ' +
        '                   SUM(PTM_PTMPY)          PTM_PTMPY,                 ' +
        '                   SUM(PTM_OTPY)           PTM_OTPY,                  ' +
        '                   SUM(BNS)                BNS,                       ' +
        '                   SUM(SPC_BNS)            SPC_BNS,                   ' +
        '                   SUM(PTRAIN_MN)          PTRAIN_MN,                 ' +
        '                   SUM(ATT_ALW)            ATT_ALW,                   ' +
        '                   SUM(INCNTIV)            INCNTIV,                   ' +
        '                   SUM(NOREST_ALW)         NOREST_ALW,                ' +
        '                   SUM(PY_GATAX)           PY_GATAX,                  ' +
        '                   SUM(PY_TAX_D)           PY_TAX_D,                  ' +
        '                   SUM(PY_FUND_MN)         PY_FUND_MN,                ' +
        '                   SUM(PY_GATAX_C)         PY_GATAX_C,                ' +
        '                   SUM(PY_RES_TAX)         PY_RES_TAX,                ' +
        '                   SUM(BNS_GATAX)          BNS_GATAX,                 ' +
        '                   SUM(BNS_TAX_D)          BNS_TAX_D,                 ' +
        '                   SUM(BNS_FUND_MN)        BNS_FUND_MN,               ' +
        '                   SUM(BNS_GATAX_C)        BNS_GATAX_C,               ' +
        '                   SUM(BNS_RES_TAX)        BNS_RES_TAX,               ' +
        '                   SUM(JAEH_SVG)           JAEH_SVG,                  ' +
        '                   SUM(WKER_SVG)           WKER_SVG,                  ' +
        '                   SUM(RURAL_TAX)          RURAL_TAX,                 ' +
        '                   SUM(EXEMPT)             EXEMPT,                    ' +
        '                   SUM(TEACH_MN)           TEACH_MN,                  ' +
        '                   SUM(TEACH_LND)          TEACH_LND,                 ' +
        '                   SUM(NPEN_MONY)          NPEN_MONY,                 ' +
        '                   SUM(CAREINS_MN)         CAREINS_MN,                ' +
        '                   SUM(SPARE_1)            SPARE_1,                   ' +
        '                   SUM(SPARE_2)            SPARE_2,                   ' +
        '                   SUM(VILBNK_RPY)         VILBNK_RPY,                ' +
        '                   SUM(UNFEE_DED)          UNFEE_DED,                 ' +
        '                   SUM(DON_DED)            DON_DED,                   ' +
        '                   SUM(LFUND_DED)          LFUND_DED,                 ' +
        '                   SUM(ASCN_DED)           ASCN_DED,                  ' +
        '                   SUM(HAMSU_DED)          HAMSU_DED,                 ' +
        '                   SUM(PARKI_DED)          PARKI_DED,                 ' +
        '                   SUM(BNKLN_DED)          BNKLN_DED,                 ' +
        '                   SUM(DONAT_MONY)         DONAT_MONY,                ' +
        '                   SUM(OTH_TENNIS)         OTH_TENNIS,                ' +
        '                   SUM(OTH_DR)             OTH_DR,                    ' +
        '                   SUM(OTH_INLAB)          OTH_INLAB,                 ' +
        '                   SUM(OTH_D_MN1)          OTH_D_MN1,                 ' +
        '                   SUM(OTH_D_MN2)          OTH_D_MN2,                 ' +
        '                   SUM(DEPOSIT)            DEPOSIT,                   ' +
        '                   SUM(BOOK_MAGA)          BOOK_MAGA,                 ' +
        '                   SUM(EMP_INS)            EMP_INS,                   ' +
        '                   SUM(INDI_INS)           INDI_INS,                  ' +
        '                   SUM(D_MONY_SUM)         D_MONY_SUM,                ' +
        '                   SUM(PY_T_SUM)           PY_T_SUM,                  ' +
        '                   SUM(NETINCOM)           NETINCOM,                  ' +
        '                   SUM(CREDIT_FS)          CREDIT_FS,                 ' +
        '                   SUM(ONWTCH_MN)          ONWTCH_MN,                 ' +
        '                   SUM(TVAC_BON)           TVAC_BON,                  ' +
        '                   SUM(RSRCH_ALW)          RSRCH_ALW,                 ' +
        '                   SUM(NT_TEACH_S)         NT_TEACH_S,                ' +
        '                   SUM(FX_EDU_S)           FX_EDU_S,                  ' +
        '                   SUM(TEXT_RSRCH)         TEXT_RSRCH,                ' +
        '                   SUM(PROF_RSRCH)         PROF_RSRCH,                ' +
        '                   SUM(PROF_DENBN)         PROF_DENBN,                ' +
        '                   SUM(TVAC_WKALW)         TVAC_WKALW,                ' +
        '                   SUM(SP_C_ALW)           SP_C_ALW,                  ' +
        '                   SUM(SP_P_ALW)           SP_P_ALW,                  ' +
        '                   SUM(SP_E_ALW)           SP_E_ALW,                  ' +
        '                   SUM(NORMAL_SAL)         NORMAL_SAL,                ' +
        '                   SUM(CON_TRT_ALW)        CON_TRT_ALW                ' +
        '           FROM GBMOSALT                                              ' +
        '           WHERE PY_DT       LIKE :PY_DT_IN ||''%''                   ' +
        '           AND   PY_CD       = ISNULL(:PY_CD_IN,PY_CD)                ' +
        '           AND   HOSPI_CLS   = ISNULL(:HOSPI_CLS_IN,HOSPI_CLS)        ' +
        '           AND   JOBTYPE1_CD = ISNULL(:JOBTYPE1_CD_IN,JOBTYPE1_CD)    ' +
        '           GROUP BY ID) B                                             ' +
        '   WHERE A.ID = B.ID                                                  ';
implementation

uses mUtils, GBDMT, {GB2511B,} mPayList, {GB2512B, GB2513B, GB2514B,}
    GB2511_1B;

{$R *.DFM}

procedure TGB2510S.FormShow(Sender: TObject);
begin
    GBDMS.CDSet_Sysdate.Active := True;
    mskYM.Text := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] + GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
    GBDMS.CDSet_Sysdate.Active := False;
    if GBDMS.CDSet_Py_Kind.Active = False then
        GBDMS.CDSet_Py_Kind.Active := True;
    if GBDMS.CDSet101.Active = False then
        GBDMS.CDSet101.Active := True;

    dblcbx_Pycd.KeyValue := '1';
    dblcbx_Hospi_Cls.KeyValue := '1';
end;

procedure TGB2510S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
    GB2510S := nil;
    Action := caFree;
end;

procedure TGB2510S.bbt_Exit1Click(Sender: TObject);
begin
   // 폼을 닫는다.
    Close;
end;

procedure TGB2510S.bbt_Print1Click(Sender: TObject);
var
    sDate: string;
    s_job_kind: string;
begin
   {조회 일자 받아오기}
//    sDate := fnDateChk(1, mskYM, cbxList, CDSet_List);
    sDate := fnGetDate_n(cbxList);
    if sDate = '' then
        exit;

    s_job_kind := JobType1_3_NCheck(rg_Jobtype1.ItemIndex);
    Screen.Cursor := crSQLWait;
    GB2511_1R := TGB2511_1R.Create(Application);
    GB2511_1R.QuickRep1.PreviewInitialState := wsMaximized;
    with GB2511_1R do
    begin
        with CDSet2 do
        begin
            try
                Sql.Clear;
                Sql.BeginUpdate;
                Sql.Add('           SELECT                                                     ');
                Sql.Add('                   ID                      ID,                        ');
                Sql.Add('                   NM                      NM,                        ');
                Sql.Add('                   SSN                     SSN,                       ');
                Sql.Add('                   JOBTYPE_CD              JOBTYPE_CD,                ');
                Sql.Add('                   JOBTYPE1_CD             JOBTYPE1_CD,               ');
                Sql.Add('                   POSRK_CD                POSRK_CD,                  ');
                Sql.Add('                   NEW_PYSTEP              NEW_PYSTEP,                ');
                Sql.Add('                   OLD_PYSTEP              OLD_PYSTEP,                ');
                Sql.Add('                   CU_DUTY_CD              CU_DUTY_CD,                ');
                Sql.Add('                   COST_UNT_CD             COST_UNT_CD,               ');
                Sql.Add('                   IN_HOSPI_DT             IN_HOSPI_DT,               ');
                Sql.Add('                   PYBON_CLS               PYBON_CLS,                 ');
                Sql.Add('                   OTH_CLS                 OTH_CLS,                   ');
                Sql.Add('                   SPSE                    SPSE,                      ');
                Sql.Add('                   DTAX_SPRT               DTAX_SPRT,                 ');
                Sql.Add('                   SPRT                    SPRT,                      ');
                Sql.Add('                   SUM(PYMT_HUND)          PYMT_HUND,                 ');
                Sql.Add('                   SUM(PYMT_BON)           PYMT_BON,                  ');
                Sql.Add('                   SUM(DUTY_ALW)           DUTY_ALW,                  ');
                Sql.Add('                   SUM(JOB_ALW)            JOB_ALW,                   ');
                Sql.Add('                   SUM(TRT_ALW)            TRT_ALW,                   ');
                Sql.Add('                   SUM(PRTRT_ALW)          PRTRT_ALW,                 ');
                Sql.Add('                   SUM(TECH_ALW)           TECH_ALW,                  ');
                Sql.Add('                   SUM(JD_ALW)             JD_ALW,                    '); //2008-01-14 전담수당 추가                
                Sql.Add('                   SUM(MNTR_ALW)           MNTR_ALW,                  ');
                Sql.Add('                   SUM(SPEC_ALW)           SPEC_ALW,                  ');
                Sql.Add('                   SUM(AUDT_ALW)           AUDT_ALW,                  ');
                Sql.Add('                   SUM(SEC_ALW)            SEC_ALW,                   ');
                Sql.Add('                   SUM(LDR_ALW)            LDR_ALW,                   ');
                Sql.Add('                   SUM(FXMN_ALW)           FXMN_ALW,                  ');
                Sql.Add('                   SUM(LTERM_ALW)          LTERM_ALW,                 ');
                Sql.Add('                   SUM(LVSPRT_ALW)         LVSPRT_ALW,                ');
                Sql.Add('                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,               ');
                Sql.Add('                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,               ');
                Sql.Add('                   SUM(FAMLY_ALW)          FAMLY_ALW,                 ');
                Sql.Add('                   SUM(DNGR_ALW)           DNGR_ALW,                  ');
                Sql.Add('                   SUM(DWOO_ALW)           DWOO_ALW,                  ');
                Sql.Add('                   SUM(OTH1_ALW)           OTH1_ALW,                  ');
                Sql.Add('                   SUM(OTH2_ALW)           OTH2_ALW,                  ');
                Sql.Add('                   SUM(OTH3_ALW)           OTH3_ALW,                  ');
                Sql.Add('                   SUM(OTH5_ALW)           OTH5_ALW,                  ');   // 장애인치과병원
                Sql.Add('                   SUM(BNS_ALW)            BNS_ALW,                   ');   // 상여수당
                Sql.Add('                   SUM(SDAY_ALW)           SDAY_ALW,                  ');   // 장애인의날 행사                                
                Sql.Add('                   SUM(OTHER_PY1)          OTHER_PY1,                 ');
                Sql.Add('       SUM(OTHER_PY2 + BOOK_MAGA)          OTHER_PY2,                 ');
                Sql.Add('                   SUM(TEEN_FEE)           TEEN_FEE,                  ');
                Sql.Add('                   SUM(UNIV_SPRT)          UNIV_SPRT,                 ');
                Sql.Add('                   SUM(PRMT_ALW)           PRMT_ALW,                  ');
                Sql.Add('                   SUM(HOLI_ALW)           HOLI_ALW,                  ');
                Sql.Add('                   SUM(OT_ALW)             OT_ALW,                    ');
                Sql.Add('                   SUM(NGT_ALW)            NGT_ALW,                   ');
                Sql.Add('                   SUM(NNGT_ALW)           NNGT_ALW,                  ');
                Sql.Add('                   SUM(PTM_PTMPY)          PTM_PTMPY,                 ');
                Sql.Add('                   SUM(PTM_OTPY)           PTM_OTPY,                  ');
                Sql.Add('                   SUM(BNS)                BNS,                       ');
                Sql.Add('                   SUM(SPC_BNS)            SPC_BNS,                   ');
                Sql.Add('                   SUM(PTRAIN_MN)          PTRAIN_MN,                 ');
                Sql.Add('                   SUM(ATT_ALW)            ATT_ALW,                   ');
                Sql.Add('                   SUM(INCNTIV)            INCNTIV,                   ');
                Sql.Add('                   SUM(NOREST_ALW)         NOREST_ALW,                ');
                Sql.Add('                   SUM(PY_GATAX)           PY_GATAX,                  ');
                Sql.Add('                   SUM(PY_TAX_D)           PY_TAX_D,                  ');
                Sql.Add('                   SUM(PY_FUND_MN)         PY_FUND_MN,                ');
                Sql.Add('                   SUM(PY_GATAX_C)         PY_GATAX_C,                ');
                Sql.Add('                   SUM(PY_RES_TAX)         PY_RES_TAX,                ');
                Sql.Add('                   SUM(BNS_GATAX)          BNS_GATAX,                 ');
                Sql.Add('                   SUM(BNS_TAX_D)          BNS_TAX_D,                 ');
                Sql.Add('                   SUM(BNS_FUND_MN)        BNS_FUND_MN,               ');
                Sql.Add('                   SUM(BNS_GATAX_C)        BNS_GATAX_C,               ');
                Sql.Add('                   SUM(BNS_RES_TAX)        BNS_RES_TAX,               ');
                Sql.Add('                   SUM(JAEH_SVG)           JAEH_SVG,                  ');
                Sql.Add('                   SUM(WKER_SVG)           WKER_SVG,                  ');
                Sql.Add('                   SUM(RURAL_TAX)          RURAL_TAX,                 ');
                Sql.Add('                   SUM(EXEMPT)             EXEMPT,                    ');
                Sql.Add('                   SUM(TEACH_MN)           TEACH_MN,                  ');
                Sql.Add('                   SUM(TEACH_LND)          TEACH_LND,                 ');
                Sql.Add('                   SUM(NPEN_MONY)          NPEN_MONY,                 ');
                Sql.Add('                   SUM(NPEN_DCSN)          NPEN_DCSN,                 ');
                Sql.Add('                   SUM(CAREINS_MN)         CAREINS_MN,                ');
                Sql.Add('                   SUM(VILBNK_RPY)         VILBNK_RPY,                ');
                Sql.Add('                   SUM(UNFEE_DED)          UNFEE_DED,                 ');
                Sql.Add('                   SUM(DON_DED)            DON_DED,                   ');
                Sql.Add('                   SUM(LFUND_DED)          LFUND_DED,                 ');
                Sql.Add('                   SUM(ASCN_DED)           ASCN_DED,                  ');
                Sql.Add('                   SUM(HAMSU_DED)          HAMSU_DED,                 ');
                Sql.Add('                   SUM(PARKI_DED)          PARKI_DED,                 ');
                Sql.Add('                   SUM(BNKLN_DED)          BNKLN_DED,                 ');
                Sql.Add('                   SUM(DONAT_MONY)         DONAT_MONY,                ');
                Sql.Add('                   SUM(OTH_TENNIS)         OTH_TENNIS,                ');
                Sql.Add('                   SUM(OTH_DR)             OTH_DR,                    ');
                Sql.Add('                   SUM(OTH_INLAB)          OTH_INLAB,                 ');
                Sql.Add('                   SUM(IsNull(OTH_D_MN1, 0))  OTH_D_MN1,                 ');     // 선택적 복지를 기타공제에서 합산한다
                Sql.Add('                   SUM(OTH_D_MN2)          OTH_D_MN2,                 ');
                Sql.Add('                   SUM(DEPOSIT)            DEPOSIT,                   ');
                Sql.Add('                   SUM(BOOK_MAGA)          BOOK_MAGA,                 ');
                Sql.Add('                   SUM(EMP_INS)            EMP_INS,                   ');
                Sql.Add('                   SUM(INDI_INS)           INDI_INS,                  ');
                Sql.Add('                   SUM(IsNull(D_MONY_SUM, 0))         D_MONY_SUM,                '); //공제총액
                Sql.Add('                   SUM(PY_T_SUM)           PY_T_SUM,                  ');
                Sql.Add('                   SUM(NETINCOM)           NETINCOM,                  ');
                Sql.Add('                   SUM(CREDIT_FS)          CREDIT_FS,                 ');
                Sql.Add('                   SUM(ONWTCH_MN)          ONWTCH_MN,                 ');
                Sql.Add('                   SUM(TVAC_BON)           TVAC_BON,                  ');
                Sql.Add('                   SUM(STVAC_BON)          STVAC_BON,                  ');                
                Sql.Add('                   SUM(RSRCH_ALW)          RSRCH_ALW,                 ');
                Sql.Add('                   SUM(NT_TEACH_S)         NT_TEACH_S,                ');
                Sql.Add('                   SUM(FX_EDU_S)           FX_EDU_S,                  ');
                Sql.Add('                   SUM(TEXT_RSRCH)         TEXT_RSRCH,                ');
                Sql.Add('                   SUM(PROF_RSRCH)         PROF_RSRCH,                ');
                Sql.Add('                   SUM(PROF_DENBN)         PROF_DENBN,                ');
                Sql.Add('                   SUM(TVAC_WKALW)         TVAC_WKALW,                ');
                Sql.Add('                   SUM(SP_C_ALW)           SP_C_ALW,                  ');
                Sql.Add('                   SUM(SP_P_ALW)           SP_P_ALW,                  ');
                Sql.Add('                   SUM(SP_E_ALW)           SP_E_ALW,                  ');
                Sql.Add('                   SUM(COO_TRT_ALW)        COO_TRT_ALW,               ');
                Sql.Add('                   SUM(UNFEE_MN)           UNFEE_MN,                  ');
                Sql.Add('                   SUM(RETCOM_ALW)         RETCOM_ALW,                ');
                Sql.Add('                   SUM(RETCOM_D_MN)        RETCOM_D_MN,               ');
                Sql.Add('                   SUM(NORMAL_SAL)         NORMAL_SAL,                ');
                Sql.Add('                   SUM(SPARE_1)            SPARE_1,                   ');
                Sql.Add('                   SUM(SPARE_2)            SPARE_2,                   ');
                Sql.Add('                   SUM(OTHER_PY3)          OTHER_PY3,                 ');
                Sql.Add('                   SUM(WFARE_ALW)          WFARE_ALW,                 ');
                Sql.Add('                   SUM(OTH_WFARE)          OTH_WFARE,                 ');
                Sql.Add('                   SUM(CON_TRT_ALW)        CON_TRT_ALW                ');
                Sql.Add('           FROM GBMOSALT                                              ');
            //Sql.Add('           FROM GBMOSALT                                              ');
                Sql.Add('           WHERE 1   =    1                                           ');
                if Trim(sDate) <> '' then
                    Sql.Add('             AND   PY_DT       LIKE ' + '''' + Trim(sDate) + ''' || ''%''  ');
                if Trim(dblcbx_Pycd.Text) <> '' then
                    Sql.Add('             AND   PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) +
                        ''',PY_CD)                ');
                if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                    Sql.Add('             AND   HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) +
                        ''',HOSPI_CLS)        ');
                if Trim(s_job_kind) <> '' then
                    Sql.Add('             AND   JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)    ');
            //Sql.Add('             AND   PY_T_SUM <> 0 ');
                Sql.Add('             AND (ISNULL(PY_T_SUM,0) + ISNULL(ONWTCH_MN,0) + ISNULL(RETCOM_D_MN,0) + ISNULL(RETCOM_ALW,0)) <> 0   ');
                Sql.Add('           GROUP BY ID,                                                ');
                Sql.Add('                    NM,                        ');
                Sql.Add('                    SSN,                       ');
                Sql.Add('                    JOBTYPE_CD,                ');
                Sql.Add('                    JOBTYPE1_CD,               ');
                Sql.Add('                    POSRK_CD,                  ');
                Sql.Add('                    NEW_PYSTEP,                ');
                Sql.Add('                    OLD_PYSTEP,                ');
                Sql.Add('                    CU_DUTY_CD,                ');
                Sql.Add('                    COST_UNT_CD,               ');
                Sql.Add('                    IN_HOSPI_DT,               ');
                Sql.Add('                    PYBON_CLS,                 ');
                Sql.Add('                    OTH_CLS,                   ');
                Sql.Add('                    SPSE,                      ');
                Sql.Add('                    DTAX_SPRT,                 ');
                Sql.Add('                    SPRT                      ');

                if Index_String <> '' then
                    Sql.Add('   ORDER BY ' + Index_String);
                Sql.EndUpdate;
                Memo1.Text := '';
                Memo1.Text := Sql.Text;
                Open;
            finally
                Screen.Cursor := crArrow;
            end;
        end;
      {출력순서를 지정함}
      //CDSet1.IndexName  := pn_Seq1.Hint+pn_Seq2.Hint
      //                   + pn_Seq3.Hint+pn_Seq4.Hint;

        if CDSet2.RecordCount < 1 then
        begin
            ShowMessage('자료가 없습니다.');
            GB2511_1R.Close;
            Screen.Cursor := crArrow;
            Exit;
        end;
    end;

   {system-date를 가져와서 레포트에 찍는 루틴}
    GBDMS.CDSet_Sysdate.Active := True;
   //GB2511_1R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
    GB2511_1R.qrlb_YM.Caption := fnYYm(mskYM.Text + '01');
    GBDMS.CDSet_Sysdate.Active := False;
    Screen.Cursor := crArrow;

    if GBDMS.Lockup_Query.Active = False then
        GBDMS.Lockup_Query.Active := True;

    if TBitBtn(Sender).Name = 'bbt_Preview' then // 미리보기 버튼 클릭...
        GB2511_1R.QuickRep1.Preview
    else if TBitBtn(Sender).Name = 'bbt_Print' then // 미리보기 버튼 클릭...
        GB2511_1R.QuickRep1.Print;

    GB2511_1R.Close;
    if GBDMS.Lockup_Query.Active = True then
        GBDMS.Lockup_Query.Active := False;

   (*

        if s_job_kind = '1' then {일반직을 선택했으면}
        begin
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        : gba_sel_GBMOSALT2510                                |
   //#|      Description     : 월별급여테이블을 조회한다.(2510B 에서 필요함)       |
   //#|      AUTHOR          : 모름/수정자 김대현                                  |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
             GB2511R := TGB2511R.Create(Application);
             GB2511R.QuickRep1.PreviewInitialState :=  wsMaximized;
             with GB2511R do
             begin
                  with CDSet1 do
                  begin
                       Try
                            Sql.Clear;
                            Sql.Add('   SELECT          A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   A.SERIALNO              SERIALNO,                  ');
                            Sql.Add('                   B.PYMT_HUND             PYMT_HUND,                 ');
                            Sql.Add('                   B.PYMT_BON              PYMT_BON,                  ');
                            Sql.Add('                   B.DUTY_ALW              DUTY_ALW,                  ');
                            Sql.Add('                   B.JOB_ALW               JOB_ALW,                   ');
                            Sql.Add('                   B.TRT_ALW               TRT_ALW,                   ');
                            Sql.Add('                   B.PRTRT_ALW             PRTRT_ALW,                 ');
                            Sql.Add('                   B.TECH_ALW              TECH_ALW,                  ');
                            Sql.Add('                   B.MNTR_ALW              MNTR_ALW,                  ');
                            Sql.Add('                   B.SPEC_ALW              SPEC_ALW,                  ');
                            Sql.Add('                   B.AUDT_ALW              AUDT_ALW,                  ');
                            Sql.Add('                   B.SEC_ALW               SEC_ALW,                   ');
                            Sql.Add('                   B.LDR_ALW               LDR_ALW,                   ');
                            Sql.Add('                   B.FXMN_ALW              FXMN_ALW,                  ');
                            Sql.Add('                   B.LTERM_ALW             LTERM_ALW,                 ');
                            Sql.Add('                   B.LVSPRT_ALW            LVSPRT_ALW,                ');
                            Sql.Add('                   B.MEAL_SPRT_M           MEAL_SPRT_M,               ');
                            Sql.Add('                   B.TRAF_SPRT_M           TRAF_SPRT_M,               ');
                            Sql.Add('                   B.FAMLY_ALW             FAMLY_ALW,                 ');
                            Sql.Add('                   B.DNGR_ALW              DNGR_ALW,                  ');
                            Sql.Add('                   B.DWOO_ALW              DWOO_ALW,                  ');
                            Sql.Add('                   B.OTH1_ALW              OTH1_ALW,                  ');
                            Sql.Add('                   B.OTH2_ALW              OTH2_ALW,                  ');
                            Sql.Add('                   B.OTH3_ALW              OTH3_ALW,                  ');
                            Sql.Add('                   B.OTHER_PY1             OTHER_PY1,                 ');
                            Sql.Add('                   B.OTHER_PY2             OTHER_PY2,                 ');
                            Sql.Add('                   B.TEEN_FEE              TEEN_FEE,                  ');
                            Sql.Add('                   B.UNIV_SPRT             UNIV_SPRT,                 ');
                            Sql.Add('                   B.PRMT_ALW              PRMT_ALW,                  ');
                            Sql.Add('                   B.HOLI_ALW              HOLI_ALW,                  ');
                            Sql.Add('                   B.OT_ALW                OT_ALW,                    ');
                            Sql.Add('                   B.NGT_ALW               NGT_ALW,                   ');
                            Sql.Add('                   B.NNGT_ALW              NNGT_ALW,                  ');
                            Sql.Add('                   B.PTM_PTMPY             PTM_PTMPY,                 ');
                            Sql.Add('                   B.PTM_OTPY              PTM_OTPY,                  ');
                            Sql.Add('                   B.BNS                   BNS,                       ');
                            Sql.Add('                   B.SPC_BNS               SPC_BNS,                   ');
                            Sql.Add('                   B.PTRAIN_MN             PTRAIN_MN,                 ');
                            Sql.Add('                   B.ATT_ALW               ATT_ALW,                   ');
                            Sql.Add('                   B.INCNTIV               INCNTIV,                   ');
                            Sql.Add('                   B.NOREST_ALW            NOREST_ALW,                ');
                            Sql.Add('                   B.PY_GATAX              PY_GATAX,                  ');
                            Sql.Add('                   B.PY_TAX_D              PY_TAX_D,                  ');
                            Sql.Add('                   B.PY_FUND_MN            PY_FUND_MN,                ');
                            Sql.Add('                   B.PY_GATAX_C            PY_GATAX_C,                ');
                            Sql.Add('                   B.PY_RES_TAX            PY_RES_TAX,                ');
                            Sql.Add('                   B.BNS_GATAX             BNS_GATAX,                 ');
                            Sql.Add('                   B.BNS_TAX_D             BNS_TAX_D,                 ');
                            Sql.Add('                   B.BNS_FUND_MN           BNS_FUND_MN,               ');
                            Sql.Add('                   B.BNS_GATAX_C           BNS_GATAX_C,               ');
                            Sql.Add('                   B.BNS_RES_TAX           BNS_RES_TAX,               ');
                            Sql.Add('                   B.JAEH_SVG              JAEH_SVG,                  ');
                            Sql.Add('                   B.WKER_SVG              WKER_SVG,                  ');
                            Sql.Add('                   B.RURAL_TAX             RURAL_TAX,                 ');
                            Sql.Add('                   B.EXEMPT                EXEMPT,                    ');
                            Sql.Add('                   B.TEACH_MN              TEACH_MN,                  ');
                            Sql.Add('                   B.TEACH_LND             TEACH_LND,                 ');
                            Sql.Add('                   B.NPEN_MONY             NPEN_MONY,                 ');
                            Sql.Add('                   B.CAREINS_MN            CAREINS_MN,                ');
                            Sql.Add('                   B.VILBNK_RPY            VILBNK_RPY,                ');
                            Sql.Add('                   B.UNFEE_DED             UNFEE_DED,                 ');
                            Sql.Add('                   B.DON_DED               DON_DED,                   ');
                            Sql.Add('                   B.LFUND_DED             LFUND_DED,                 ');
                            Sql.Add('                   B.ASCN_DED              ASCN_DED,                  ');
                            Sql.Add('                   B.HAMSU_DED             HAMSU_DED,                 ');
                            Sql.Add('                   B.PARKI_DED             PARKI_DED,                 ');
                            Sql.Add('                   B.BNKLN_DED             BNKLN_DED,                 ');
                            Sql.Add('                   B.DONAT_MONY            DONAT_MONY,                ');
                            Sql.Add('                   B.OTH_TENNIS            OTH_TENNIS,                ');
                            Sql.Add('                   B.OTH_DR                OTH_DR,                    ');
                            Sql.Add('                   B.OTH_INLAB             OTH_INLAB,                 ');
                            Sql.Add('                   B.OTH_D_MN1             OTH_D_MN1,                 ');
                            Sql.Add('                   B.OTH_D_MN2             OTH_D_MN2,                 ');
                            Sql.Add('                   B.DEPOSIT               DEPOSIT,                   ');
                            Sql.Add('                   B.BOOK_MAGA             BOOK_MAGA,                 ');
                            Sql.Add('                   B.EMP_INS               EMP_INS,                   ');
                            Sql.Add('                   B.INDI_INS              INDI_INS,                  ');
                            Sql.Add('                   B.D_MONY_SUM            D_MONY_SUM,                ');
                            Sql.Add('                   B.PY_T_SUM              PY_T_SUM,                  ');
                            Sql.Add('                   B.NETINCOM              NETINCOM,                  ');
                            Sql.Add('                   B.CREDIT_FS             CREDIT_FS,                 ');
                            Sql.Add('                   B.ONWTCH_MN             ONWTCH_MN,                 ');
                            Sql.Add('                   B.TVAC_BON              TVAC_BON,                  ');
                            Sql.Add('                   B.RSRCH_ALW             RSRCH_ALW,                 ');
                            Sql.Add('                   B.NT_TEACH_S            NT_TEACH_S,                ');
                            Sql.Add('                   B.FX_EDU_S              FX_EDU_S,                  ');
                            Sql.Add('                   B.TEXT_RSRCH            TEXT_RSRCH,                ');
                            Sql.Add('                   B.PROF_RSRCH            PROF_RSRCH,                ');
                            Sql.Add('                   B.PROF_DENBN            PROF_DENBN,                ');
                            Sql.Add('                   B.TVAC_WKALW            TVAC_WKALW,                ');
                            Sql.Add('                   B.COO_TRT_ALW           COO_TRT_ALW,               ');
                            Sql.Add('                   B.SP_C_ALW              SP_C_ALW,                  ');
                            Sql.Add('                   B.SP_P_ALW              SP_P_ALW,                  ');
                            Sql.Add('                   B.SP_E_ALW              SP_E_ALW,                  ');

                            Sql.Add('                   B.NORMAL_SAL            NORMAL_SAL                 ');
                            Sql.Add('   FROM    ( /*급여기본정보 TABLE에서 개인정보 가져오기*/             ');
                            Sql.Add('           SELECT                                                     ');
                            Sql.Add('                   A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   B.SERIALNO              SERIALNO                   ');
                            Sql.Add('           FROM  GBSALBCT A, CCDEPART B                               ');
                            Sql.Add('           WHERE 1  =   1   ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',A.JOBTYPE1_CD)');
                            Sql.Add('             AND   B.DEPT_CD    =*  A.COST_UNT_CD ) A,                    ');
                            Sql.Add('           (                                                          ');
                            Sql.Add('           SELECT  /*월별급여 TABLE에서 금액 가져오기*/               ');
                            Sql.Add('                                           ID,                        ');
                            Sql.Add('                   SUM(PYMT_HUND)          PYMT_HUND,                 ');
                            Sql.Add('                   SUM(PYMT_BON)           PYMT_BON,                  ');
                            Sql.Add('                   SUM(DUTY_ALW)           DUTY_ALW,                  ');
                            Sql.Add('                   SUM(JOB_ALW)            JOB_ALW,                   ');
                            Sql.Add('                   SUM(TRT_ALW)            TRT_ALW,                   ');
                            Sql.Add('                   SUM(PRTRT_ALW)          PRTRT_ALW,                 ');
                            Sql.Add('                   SUM(TECH_ALW)           TECH_ALW,                  ');
                            Sql.Add('                   SUM(MNTR_ALW)           MNTR_ALW,                  ');
                            Sql.Add('                   SUM(SPEC_ALW)           SPEC_ALW,                  ');
                            Sql.Add('                   SUM(AUDT_ALW)           AUDT_ALW,                  ');
                            Sql.Add('                   SUM(SEC_ALW)            SEC_ALW,                   ');
                            Sql.Add('                   SUM(LDR_ALW)            LDR_ALW,                   ');
                            Sql.Add('                   SUM(FXMN_ALW)           FXMN_ALW,                  ');
                            Sql.Add('                   SUM(LTERM_ALW)          LTERM_ALW,                 ');
                            Sql.Add('                   SUM(LVSPRT_ALW)         LVSPRT_ALW,                ');
                            Sql.Add('                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,               ');
                            Sql.Add('                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,               ');
                            Sql.Add('                   SUM(FAMLY_ALW)          FAMLY_ALW,                 ');
                            Sql.Add('                   SUM(DNGR_ALW)           DNGR_ALW,                  ');
                            Sql.Add('                   SUM(DWOO_ALW)           DWOO_ALW,                  ');
                            Sql.Add('                   SUM(OTH1_ALW)           OTH1_ALW,                  ');
                            Sql.Add('                   SUM(OTH2_ALW)           OTH2_ALW,                  ');
                            Sql.Add('                   SUM(OTH3_ALW)           OTH3_ALW,                  ');
                            Sql.Add('                   SUM(OTHER_PY1)          OTHER_PY1,                 ');
                            Sql.Add('                   SUM(OTHER_PY2)          OTHER_PY2,                 ');
                            Sql.Add('                   SUM(TEEN_FEE)           TEEN_FEE,                  ');
                            Sql.Add('                   SUM(UNIV_SPRT)          UNIV_SPRT,                 ');
                            Sql.Add('                   SUM(PRMT_ALW)           PRMT_ALW,                  ');
                            Sql.Add('                   SUM(HOLI_ALW)           HOLI_ALW,                  ');
                            Sql.Add('                   SUM(OT_ALW)             OT_ALW,                    ');
                            Sql.Add('                   SUM(NGT_ALW)            NGT_ALW,                   ');
                            Sql.Add('                   SUM(NNGT_ALW)           NNGT_ALW,                  ');
                            Sql.Add('                   SUM(PTM_PTMPY)          PTM_PTMPY,                 ');
                            Sql.Add('                   SUM(PTM_OTPY)           PTM_OTPY,                  ');
                            Sql.Add('                   SUM(BNS)                BNS,                       ');
                            Sql.Add('                   SUM(SPC_BNS)            SPC_BNS,                   ');
                            Sql.Add('                   SUM(PTRAIN_MN)          PTRAIN_MN,                 ');
                            Sql.Add('                   SUM(ATT_ALW)            ATT_ALW,                   ');
                            Sql.Add('                   SUM(INCNTIV)            INCNTIV,                   ');
                            Sql.Add('                   SUM(NOREST_ALW)         NOREST_ALW,                ');
                            Sql.Add('                   SUM(PY_GATAX)           PY_GATAX,                  ');
                            Sql.Add('                   SUM(PY_TAX_D)           PY_TAX_D,                  ');
                            Sql.Add('                   SUM(PY_FUND_MN)         PY_FUND_MN,                ');
                            Sql.Add('                   SUM(PY_GATAX_C)         PY_GATAX_C,                ');
                            Sql.Add('                   SUM(PY_RES_TAX)         PY_RES_TAX,                ');
                            Sql.Add('                   SUM(BNS_GATAX)          BNS_GATAX,                 ');
                            Sql.Add('                   SUM(BNS_TAX_D)          BNS_TAX_D,                 ');
                            Sql.Add('                   SUM(BNS_FUND_MN)        BNS_FUND_MN,               ');
                            Sql.Add('                   SUM(BNS_GATAX_C)        BNS_GATAX_C,               ');
                            Sql.Add('                   SUM(BNS_RES_TAX)        BNS_RES_TAX,               ');
                            Sql.Add('                   SUM(JAEH_SVG)           JAEH_SVG,                  ');
                            Sql.Add('                   SUM(WKER_SVG)           WKER_SVG,                  ');
                            Sql.Add('                   SUM(RURAL_TAX)          RURAL_TAX,                 ');
                            Sql.Add('                   SUM(EXEMPT)             EXEMPT,                    ');
                            Sql.Add('                   SUM(TEACH_MN)           TEACH_MN,                  ');
                            Sql.Add('                   SUM(TEACH_LND)          TEACH_LND,                 ');
                            Sql.Add('                   SUM(NPEN_MONY)          NPEN_MONY,                 ');
                            Sql.Add('                   SUM(CAREINS_MN)         CAREINS_MN,                ');
                            Sql.Add('                   SUM(VILBNK_RPY)         VILBNK_RPY,                ');
                            Sql.Add('                   SUM(UNFEE_DED)          UNFEE_DED,                 ');
                            Sql.Add('                   SUM(DON_DED)            DON_DED,                   ');
                            Sql.Add('                   SUM(LFUND_DED)          LFUND_DED,                 ');
                            Sql.Add('                   SUM(ASCN_DED)           ASCN_DED,                  ');
                            Sql.Add('                   SUM(HAMSU_DED)          HAMSU_DED,                 ');
                            Sql.Add('                   SUM(PARKI_DED)          PARKI_DED,                 ');
                            Sql.Add('                   SUM(BNKLN_DED)          BNKLN_DED,                 ');
                            Sql.Add('                   SUM(DONAT_MONY)         DONAT_MONY,                ');
                            Sql.Add('                   SUM(OTH_TENNIS)         OTH_TENNIS,                ');
                            Sql.Add('                   SUM(OTH_DR)             OTH_DR,                    ');
                            Sql.Add('                   SUM(OTH_INLAB)          OTH_INLAB,                 ');
                            Sql.Add('                   SUM(OTH_D_MN1)          OTH_D_MN1,                 ');
                            Sql.Add('                   SUM(OTH_D_MN2)          OTH_D_MN2,                 ');
                            Sql.Add('                   SUM(DEPOSIT)            DEPOSIT,                   ');
                            Sql.Add('                   SUM(BOOK_MAGA)          BOOK_MAGA,                 ');
                            Sql.Add('                   SUM(EMP_INS)            EMP_INS,                   ');
                            Sql.Add('                   SUM(INDI_INS)           INDI_INS,                  ');
                            Sql.Add('                   SUM(D_MONY_SUM)         D_MONY_SUM,                ');
                            Sql.Add('                   SUM(PY_T_SUM)           PY_T_SUM,                  ');
                            Sql.Add('                   SUM(NETINCOM)           NETINCOM,                  ');
                            Sql.Add('                   SUM(CREDIT_FS)          CREDIT_FS,                 ');
                            Sql.Add('                   SUM(ONWTCH_MN)          ONWTCH_MN,                 ');
                            Sql.Add('                   SUM(TVAC_BON)           TVAC_BON,                  ');
                            Sql.Add('                   SUM(RSRCH_ALW)          RSRCH_ALW,                 ');
                            Sql.Add('                   SUM(NT_TEACH_S)         NT_TEACH_S,                ');
                            Sql.Add('                   SUM(FX_EDU_S)           FX_EDU_S,                  ');
                            Sql.Add('                   SUM(TEXT_RSRCH)         TEXT_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_RSRCH)         PROF_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_DENBN)         PROF_DENBN,                ');
                            Sql.Add('                   SUM(TVAC_WKALW)         TVAC_WKALW,                ');
                            Sql.Add('                   SUM(SP_C_ALW)           SP_C_ALW,                  ');
                            Sql.Add('                   SUM(SP_P_ALW)           SP_P_ALW,                  ');
                            Sql.Add('                   SUM(SP_E_ALW)           SP_E_ALW,                  ');
                            Sql.Add('                   SUM(COO_TRT_ALW)        COO_TRT_ALW,               ');
                            Sql.Add('                   SUM(RETCOM_ALW)         RETCOM_ALW,                ');
                            Sql.Add('                   SUM(RETCOM_D_MN)        RETCOM_D_MN,               ');
                            Sql.Add('                   SUM(NORMAL_SAL)         NORMAL_SAL                 ');
                            Sql.Add('           FROM GBMOSALT                                              ');
                            //Sql.Add('           FROM GBMOSALT                                              ');
                            Sql.Add('           WHERE 1   =    1                                           ');
                            if Trim(sDate) <> '' then
                            Sql.Add('             AND   PY_DT       LIKE ' + '''' + Trim(sDate) + ''' || ''%''  ');
                            if Trim(dblcbx_Pycd.Text) <> '' then
                            Sql.Add('             AND   PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)                ');
                            if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                            Sql.Add('             AND   HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)        ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)    ');
                            Sql.Add('           GROUP BY ID) B                                             ');
                            Sql.Add('   WHERE A.ID = B.ID                                                  ');
                            if Index_String <> '' then
                            Sql.Add('   ORDER BY ' + Index_String );
                            Memo1.Text := '';
                            Memo1.Text := Sql.Text;
                            Open;
                       Finally
                            Screen.Cursor := crArrow;
                       end;
                  end;
                  {출력순서를 지정함}
                  //CDSet1.IndexName  := pn_Seq1.Hint+pn_Seq2.Hint
                  //                   + pn_Seq3.Hint+pn_Seq4.Hint;

                  if CDSet1.RecordCount < 1 then
                  begin
                       ShowMessage('자료가 없습니다.');
                       GB2511R.Close;
                       Screen.Cursor := crArrow;
                       Exit;
                  end;
             end;

             {system-date를 가져와서 레포트에 찍는 루틴}
             GBDMS.CDSet_Sysdate.Active := True;
             GB2511R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE'];
             GB2511R.qrlb_YM.Caption := fnYYm(mskYM.Text + '01');
             GBDMS.CDSet_Sysdate.Active := False;
             Screen.Cursor := crArrow;

             {출력순서를 레포트에 보여주는 부분}
             GB2511R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                            + pn_Seq2.Caption+'  '
                                            + pn_Seq3.Caption+'  '
                                            + pn_Seq4.Caption;

             if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                  GB2511R.QuickRep1.Preview
             else
                  GB2511R.QuickRep1.Print;

             GB2511R.Close;
        end
        else if s_job_kind = '2' then {전공의를 선택했으면}
        begin
   //#+----------------------------------------------------------------------------+
   //#|      RPC Name        :                                 |
   //#|      Description     : 월별급여테이블을 조회한다.(2510B 에서 필요함)       |
   //#|      AUTHOR          : 모름/수정자 김대현                                  |
   //#|      Relational Table: GBMOSALT                                            |
   //#+----------------------------------------------------------------------------+
             GB2512R := TGB2512R.Create(Application);
             GB2512R.QuickRep1.PreviewInitialState :=  wsMaximized;
             with GB2512R do
             begin
                  with CDSet1 do
                  begin
                       Try
                            Sql.Clear;
                            Sql.Add('   SELECT          A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   A.SERIALNO              SERIALNO,                  ');
                            Sql.Add('                   B.PYMT_HUND             PYMT_HUND,                 ');
                            Sql.Add('                   B.PYMT_BON              PYMT_BON,                  ');
                            Sql.Add('                   B.DUTY_ALW              DUTY_ALW,                  ');
                            Sql.Add('                   B.JOB_ALW               JOB_ALW,                   ');
                            Sql.Add('                   B.TRT_ALW               TRT_ALW,                   ');
                            Sql.Add('                   B.PRTRT_ALW             PRTRT_ALW,                 ');
                            Sql.Add('                   B.TECH_ALW              TECH_ALW,                  ');
                            Sql.Add('                   B.MNTR_ALW              MNTR_ALW,                  ');
                            Sql.Add('                   B.SPEC_ALW              SPEC_ALW,                  ');
                            Sql.Add('                   B.AUDT_ALW              AUDT_ALW,                  ');
                            Sql.Add('                   B.SEC_ALW               SEC_ALW,                   ');
                            Sql.Add('                   B.LDR_ALW               LDR_ALW,                   ');
                            Sql.Add('                   B.FXMN_ALW              FXMN_ALW,                  ');
                            Sql.Add('                   B.LTERM_ALW             LTERM_ALW,                 ');
                            Sql.Add('                   B.LVSPRT_ALW            LVSPRT_ALW,                ');
                            Sql.Add('                   B.MEAL_SPRT_M           MEAL_SPRT_M,               ');
                            Sql.Add('                   B.TRAF_SPRT_M           TRAF_SPRT_M,               ');
                            Sql.Add('                   B.FAMLY_ALW             FAMLY_ALW,                 ');
                            Sql.Add('                   B.DNGR_ALW              DNGR_ALW,                  ');
                            Sql.Add('                   B.DWOO_ALW              DWOO_ALW,                  ');
                            Sql.Add('                   B.OTH1_ALW              OTH1_ALW,                  ');
                            Sql.Add('                   B.OTH2_ALW              OTH2_ALW,                  ');
                            Sql.Add('                   B.OTH3_ALW              OTH3_ALW,                  ');
                            Sql.Add('                   B.OTHER_PY1             OTHER_PY1,                 ');
                            Sql.Add('                   B.OTHER_PY2             OTHER_PY2,                 ');
                            Sql.Add('                   B.TEEN_FEE              TEEN_FEE,                  ');
                            Sql.Add('                   B.UNIV_SPRT             UNIV_SPRT,                 ');
                            Sql.Add('                   B.PRMT_ALW              PRMT_ALW,                  ');
                            Sql.Add('                   B.HOLI_ALW              HOLI_ALW,                  ');
                            Sql.Add('                   B.OT_ALW                OT_ALW,                    ');
                            Sql.Add('                   B.NGT_ALW               NGT_ALW,                   ');
                            Sql.Add('                   B.NNGT_ALW              NNGT_ALW,                  ');
                            Sql.Add('                   B.PTM_PTMPY             PTM_PTMPY,                 ');
                            Sql.Add('                   B.PTM_OTPY              PTM_OTPY,                  ');
                            Sql.Add('                   B.BNS                   BNS,                       ');
                            Sql.Add('                   B.SPC_BNS               SPC_BNS,                   ');
                            Sql.Add('                   B.PTRAIN_MN             PTRAIN_MN,                 ');
                            Sql.Add('                   B.ATT_ALW               ATT_ALW,                   ');
                            Sql.Add('                   B.INCNTIV               INCNTIV,                   ');
                            Sql.Add('                   B.NOREST_ALW            NOREST_ALW,                ');
                            Sql.Add('                   B.PY_GATAX              PY_GATAX,                  ');
                            Sql.Add('                   B.PY_TAX_D              PY_TAX_D,                  ');
                            Sql.Add('                   B.PY_FUND_MN            PY_FUND_MN,                ');
                            Sql.Add('                   B.PY_GATAX_C            PY_GATAX_C,                ');
                            Sql.Add('                   B.PY_RES_TAX            PY_RES_TAX,                ');
                            Sql.Add('                   B.BNS_GATAX             BNS_GATAX,                 ');
                            Sql.Add('                   B.BNS_TAX_D             BNS_TAX_D,                 ');
                            Sql.Add('                   B.BNS_FUND_MN           BNS_FUND_MN,               ');
                            Sql.Add('                   B.BNS_GATAX_C           BNS_GATAX_C,               ');
                            Sql.Add('                   B.BNS_RES_TAX           BNS_RES_TAX,               ');
                            Sql.Add('                   B.JAEH_SVG              JAEH_SVG,                  ');
                            Sql.Add('                   B.WKER_SVG              WKER_SVG,                  ');
                            Sql.Add('                   B.RURAL_TAX             RURAL_TAX,                 ');
                            Sql.Add('                   B.EXEMPT                EXEMPT,                    ');
                            Sql.Add('                   B.TEACH_MN              TEACH_MN,                  ');
                            Sql.Add('                   B.TEACH_LND             TEACH_LND,                 ');
                            Sql.Add('                   B.NPEN_MONY             NPEN_MONY,                 ');
                            Sql.Add('                   B.CAREINS_MN            CAREINS_MN,                ');
                            Sql.Add('                   B.VILBNK_RPY            VILBNK_RPY,                ');
                            Sql.Add('                   B.UNFEE_DED             UNFEE_DED,                 ');
                            Sql.Add('                   B.DON_DED               DON_DED,                   ');
                            Sql.Add('                   B.LFUND_DED             LFUND_DED,                 ');
                            Sql.Add('                   B.ASCN_DED              ASCN_DED,                  ');
                            Sql.Add('                   B.HAMSU_DED             HAMSU_DED,                 ');
                            Sql.Add('                   B.PARKI_DED             PARKI_DED,                 ');
                            Sql.Add('                   B.BNKLN_DED             BNKLN_DED,                 ');
                            Sql.Add('                   B.DONAT_MONY            DONAT_MONY,                ');
                            Sql.Add('                   B.OTH_TENNIS            OTH_TENNIS,                ');
                            Sql.Add('                   B.OTH_DR                OTH_DR,                    ');
                            Sql.Add('                   B.OTH_INLAB             OTH_INLAB,                 ');
                            Sql.Add('                   B.OTH_D_MN1             OTH_D_MN1,                 ');
                            Sql.Add('                   B.OTH_D_MN2             OTH_D_MN2,                 ');
                            Sql.Add('                   B.DEPOSIT               DEPOSIT,                   ');
                            Sql.Add('                   B.BOOK_MAGA             BOOK_MAGA,                 ');
                            Sql.Add('                   B.EMP_INS               EMP_INS,                   ');
                            Sql.Add('                   B.INDI_INS              INDI_INS,                  ');
                            Sql.Add('                   B.D_MONY_SUM            D_MONY_SUM,                ');
                            Sql.Add('                   B.PY_T_SUM              PY_T_SUM,                  ');
                            Sql.Add('                   B.NETINCOM              NETINCOM,                  ');
                            Sql.Add('                   B.CREDIT_FS             CREDIT_FS,                 ');
                            Sql.Add('                   B.ONWTCH_MN             ONWTCH_MN,                 ');
                            Sql.Add('                   B.TVAC_BON              TVAC_BON,                  ');
                            Sql.Add('                   B.RSRCH_ALW             RSRCH_ALW,                 ');
                            Sql.Add('                   B.NT_TEACH_S            NT_TEACH_S,                ');
                            Sql.Add('                   B.FX_EDU_S              FX_EDU_S,                  ');
                            Sql.Add('                   B.TEXT_RSRCH            TEXT_RSRCH,                ');
                            Sql.Add('                   B.PROF_RSRCH            PROF_RSRCH,                ');
                            Sql.Add('                   B.PROF_DENBN            PROF_DENBN,                ');
                            Sql.Add('                   B.TVAC_WKALW            TVAC_WKALW,                ');
                            Sql.Add('                   B.SP_C_ALW              SP_C_ALW,                  ');
                            Sql.Add('                   B.SP_P_ALW              SP_P_ALW,                  ');
                            Sql.Add('                   B.SP_E_ALW              SP_E_ALW,                  ');
                            //Sql.Add('                   A.RETCOM_ALW            RETCOM_ALW,                ');
                            //Sql.Add('                   A.RETCOM_D_MN           RETCOM_D_MN,                ');

                            Sql.Add('                   B.NORMAL_SAL            NORMAL_SAL                 ');
                            Sql.Add('   FROM    ( /*급여기본정보 TABLE에서 개인정보 가져오기*/             ');
                            Sql.Add('           SELECT                                                     ');
                            Sql.Add('                   A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   B.SERIALNO              SERIALNO                   ');
                            Sql.Add('           FROM  GBSALBCT A, CCDEPART B                               ');
                            Sql.Add('           WHERE 1  =   1   ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',A.JOBTYPE1_CD)');
                            Sql.Add('             AND   B.DEPT_CD    =*  A.COST_UNT_CD ) A,                    ');
                            Sql.Add('           (                                                          ');
                            Sql.Add('           SELECT  /*월별급여 TABLE에서 금액 가져오기*/               ');
                            Sql.Add('                                           ID,                        ');
                            Sql.Add('                   SUM(PYMT_HUND)          PYMT_HUND,                 ');
                            Sql.Add('                   SUM(PYMT_BON)           PYMT_BON,                  ');
                            Sql.Add('                   SUM(DUTY_ALW)           DUTY_ALW,                  ');
                            Sql.Add('                   SUM(JOB_ALW)            JOB_ALW,                   ');
                            Sql.Add('                   SUM(TRT_ALW)            TRT_ALW,                   ');
                            Sql.Add('                   SUM(PRTRT_ALW)          PRTRT_ALW,                 ');
                            Sql.Add('                   SUM(TECH_ALW)           TECH_ALW,                  ');
                            Sql.Add('                   SUM(MNTR_ALW)           MNTR_ALW,                  ');
                            Sql.Add('                   SUM(SPEC_ALW)           SPEC_ALW,                  ');
                            Sql.Add('                   SUM(AUDT_ALW)           AUDT_ALW,                  ');
                            Sql.Add('                   SUM(SEC_ALW)            SEC_ALW,                   ');
                            Sql.Add('                   SUM(LDR_ALW)            LDR_ALW,                   ');
                            Sql.Add('                   SUM(FXMN_ALW)           FXMN_ALW,                  ');
                            Sql.Add('                   SUM(LTERM_ALW)          LTERM_ALW,                 ');
                            Sql.Add('                   SUM(LVSPRT_ALW)         LVSPRT_ALW,                ');
                            Sql.Add('                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,               ');
                            Sql.Add('                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,               ');
                            Sql.Add('                   SUM(FAMLY_ALW)          FAMLY_ALW,                 ');
                            Sql.Add('                   SUM(DNGR_ALW)           DNGR_ALW,                  ');
                            Sql.Add('                   SUM(DWOO_ALW)           DWOO_ALW,                  ');
                            Sql.Add('                   SUM(OTH1_ALW)           OTH1_ALW,                  ');
                            Sql.Add('                   SUM(OTH2_ALW)           OTH2_ALW,                  ');
                            Sql.Add('                   SUM(OTH3_ALW)           OTH3_ALW,                  ');
                            Sql.Add('                   SUM(OTHER_PY1)          OTHER_PY1,                 ');
                            Sql.Add('                   SUM(OTHER_PY2)          OTHER_PY2,                 ');
                            Sql.Add('                   SUM(TEEN_FEE)           TEEN_FEE,                  ');
                            Sql.Add('                   SUM(UNIV_SPRT)          UNIV_SPRT,                 ');
                            Sql.Add('                   SUM(PRMT_ALW)           PRMT_ALW,                  ');
                            Sql.Add('                   SUM(HOLI_ALW)           HOLI_ALW,                  ');
                            Sql.Add('                   SUM(OT_ALW)             OT_ALW,                    ');
                            Sql.Add('                   SUM(NGT_ALW)            NGT_ALW,                   ');
                            Sql.Add('                   SUM(NNGT_ALW)           NNGT_ALW,                  ');
                            Sql.Add('                   SUM(PTM_PTMPY)          PTM_PTMPY,                 ');
                            Sql.Add('                   SUM(PTM_OTPY)           PTM_OTPY,                  ');
                            Sql.Add('                   SUM(BNS)                BNS,                       ');
                            Sql.Add('                   SUM(SPC_BNS)            SPC_BNS,                   ');
                            Sql.Add('                   SUM(PTRAIN_MN)          PTRAIN_MN,                 ');
                            Sql.Add('                   SUM(ATT_ALW)            ATT_ALW,                   ');
                            Sql.Add('                   SUM(INCNTIV)            INCNTIV,                   ');
                            Sql.Add('                   SUM(NOREST_ALW)         NOREST_ALW,                ');
                            Sql.Add('                   SUM(PY_GATAX)           PY_GATAX,                  ');
                            Sql.Add('                   SUM(PY_TAX_D)           PY_TAX_D,                  ');
                            Sql.Add('                   SUM(PY_FUND_MN)         PY_FUND_MN,                ');
                            Sql.Add('                   SUM(PY_GATAX_C)         PY_GATAX_C,                ');
                            Sql.Add('                   SUM(PY_RES_TAX)         PY_RES_TAX,                ');
                            Sql.Add('                   SUM(BNS_GATAX)          BNS_GATAX,                 ');
                            Sql.Add('                   SUM(BNS_TAX_D)          BNS_TAX_D,                 ');
                            Sql.Add('                   SUM(BNS_FUND_MN)        BNS_FUND_MN,               ');
                            Sql.Add('                   SUM(BNS_GATAX_C)        BNS_GATAX_C,               ');
                            Sql.Add('                   SUM(BNS_RES_TAX)        BNS_RES_TAX,               ');
                            Sql.Add('                   SUM(JAEH_SVG)           JAEH_SVG,                  ');
                            Sql.Add('                   SUM(WKER_SVG)           WKER_SVG,                  ');
                            Sql.Add('                   SUM(RURAL_TAX)          RURAL_TAX,                 ');
                            Sql.Add('                   SUM(EXEMPT)             EXEMPT,                    ');
                            Sql.Add('                   SUM(TEACH_MN)           TEACH_MN,                  ');
                            Sql.Add('                   SUM(TEACH_LND)          TEACH_LND,                 ');
                            Sql.Add('                   SUM(NPEN_MONY)          NPEN_MONY,                 ');
                            Sql.Add('                   SUM(CAREINS_MN)         CAREINS_MN,                ');
                            Sql.Add('                   SUM(VILBNK_RPY)         VILBNK_RPY,                ');
                            Sql.Add('                   SUM(UNFEE_DED)          UNFEE_DED,                 ');
                            Sql.Add('                   SUM(DON_DED)            DON_DED,                   ');
                            Sql.Add('                   SUM(LFUND_DED)          LFUND_DED,                 ');
                            Sql.Add('                   SUM(ASCN_DED)           ASCN_DED,                  ');
                            Sql.Add('                   SUM(HAMSU_DED)          HAMSU_DED,                 ');
                            Sql.Add('                   SUM(PARKI_DED)          PARKI_DED,                 ');
                            Sql.Add('                   SUM(BNKLN_DED)          BNKLN_DED,                 ');
                            Sql.Add('                   SUM(DONAT_MONY)         DONAT_MONY,                ');
                            Sql.Add('                   SUM(OTH_TENNIS)         OTH_TENNIS,                ');
                            Sql.Add('                   SUM(OTH_DR)             OTH_DR,                    ');
                            Sql.Add('                   SUM(OTH_INLAB)          OTH_INLAB,                 ');
                            Sql.Add('                   SUM(OTH_D_MN1)          OTH_D_MN1,                 ');
                            Sql.Add('                   SUM(OTH_D_MN2)          OTH_D_MN2,                 ');
                            Sql.Add('                   SUM(DEPOSIT)            DEPOSIT,                   ');
                            Sql.Add('                   SUM(BOOK_MAGA)          BOOK_MAGA,                 ');
                            Sql.Add('                   SUM(EMP_INS)            EMP_INS,                   ');
                            Sql.Add('                   SUM(INDI_INS)           INDI_INS,                  ');
                            Sql.Add('                   SUM(D_MONY_SUM)         D_MONY_SUM,                ');
                            Sql.Add('                   SUM(PY_T_SUM)           PY_T_SUM,                  ');
                            Sql.Add('                   SUM(NETINCOM)           NETINCOM,                  ');
                            Sql.Add('                   SUM(CREDIT_FS)          CREDIT_FS,                 ');
                            Sql.Add('                   SUM(ONWTCH_MN)          ONWTCH_MN,                 ');
                            Sql.Add('                   SUM(TVAC_BON)           TVAC_BON,                  ');
                            Sql.Add('                   SUM(RSRCH_ALW)          RSRCH_ALW,                 ');
                            Sql.Add('                   SUM(NT_TEACH_S)         NT_TEACH_S,                ');
                            Sql.Add('                   SUM(FX_EDU_S)           FX_EDU_S,                  ');
                            Sql.Add('                   SUM(TEXT_RSRCH)         TEXT_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_RSRCH)         PROF_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_DENBN)         PROF_DENBN,                ');
                            Sql.Add('                   SUM(TVAC_WKALW)         TVAC_WKALW,                ');
                            Sql.Add('                   SUM(SP_C_ALW)           SP_C_ALW,                  ');
                            Sql.Add('                   SUM(SP_P_ALW)           SP_P_ALW,                  ');
                            Sql.Add('                   SUM(SP_E_ALW)           SP_E_ALW,                  ');

                            Sql.Add('                   SUM(RETCOM_ALW)         RETCOM_ALW,                ');
                            Sql.Add('                   SUM(RETCOM_D_MN)        RETCOM_D_MN,                ');

                            Sql.Add('                   SUM(NORMAL_SAL)         NORMAL_SAL                 ');
                            Sql.Add('           FROM GBMOSALT                                              ');
                            Sql.Add('           WHERE 1   =    1                                           ');
                            if Trim(sDate) <> '' then
                            Sql.Add('             AND   PY_DT       LIKE ' + '''' + Trim(sDate) + ''' || ''%''  ');
                            if Trim(dblcbx_Pycd.Text) <> '' then
                            Sql.Add('             AND   PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)                ');
                            if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                            Sql.Add('             AND   HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)        ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)    ');
                            Sql.Add('           GROUP BY ID) B                                             ');
                            Sql.Add('   WHERE A.ID = B.ID                                                  ');
                            if Index_String <> '' then
                            Sql.Add('   ORDER BY ' + Index_String );
                            Memo1.Text := '';
                            Memo1.Text := Sql.Text;
                            Open;
                       Finally
                            Screen.Cursor := crArrow;
                       end;
                       //EP1.SelectRPC.Params.ParamByName('PY_DT_IN').value := sDate;
                       //EP1.SelectRPC.Params.ParamByName('PY_CD_IN').value := dblcbx_Pycd.KeyValue;
                       //EP1.SelectRPC.Params.ParamByName('HOSPI_CLS_IN').value := dblcbx_Hospi_Cls.KeyValue;
                       //EP1.SelectRPC.Params.ParamByName('JOBTYPE1_CD_IN').value := s_job_kind;
                       {출력순서를 지정함}
                       //CDSet1.IndexName := pn_Seq1.Hint+pn_Seq2.Hint
                       //                        + pn_Seq3.Hint+pn_Seq4.Hint;
                  end;
                  if CDSet1.RecordCount < 1 then
                  begin
                       ShowMessage('자료가 없습니다.');
                       GB2512R.Close;
                       Screen.Cursor := crArrow;
                       Exit;
                  end;
             end;

             {system-date를 가져와서 레포트에 찍는 루틴}
             GBDMS.CDSet_Sysdate.Active := True;
             GB2512R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
             GB2512R.qrlb_YM.Caption := fnYYm(mskYM.Text + '01');
             //GB2512R.qrlb_YM.Caption := fnYYm(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString); {공통모듈의 함수를 씀}
             GBDMS.CDSet_Sysdate.Active := False;
             Screen.Cursor := crArrow;

             {출력순서를 레포트에 보여주는 부분}
             GB2512R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                            + pn_Seq2.Caption+'  '
                                            + pn_Seq3.Caption+'  '
                                            + pn_Seq4.Caption;

             if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                  GB2512R.QuickRep1.Preview
             else
                  GB2512R.QuickRep1.Print;

             GB2512R.Close;
        end
        else if s_job_kind = '3' then {교수직을 선택했으면}
        begin
             GB2513R := TGB2513R.Create(Application);
             GB2513R.QuickRep1.PreviewInitialState :=  wsMaximized;
             with GB2513R do
             begin
                  with CDSet1 do
                  begin
                       Try
                            Sql.Clear;
                            Sql.Add('   SELECT          A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   A.SERIALNO              SERIALNO,                  ');
                            Sql.Add('                   B.PYMT_HUND             PYMT_HUND,                 ');
                            Sql.Add('                   B.PYMT_BON              PYMT_BON,                  ');
                            Sql.Add('                   B.DUTY_ALW              DUTY_ALW,                  ');
                            Sql.Add('                   B.JOB_ALW               JOB_ALW,                   ');
                            Sql.Add('                   B.TRT_ALW               TRT_ALW,                   ');
                            Sql.Add('                   B.PRTRT_ALW             PRTRT_ALW,                 ');
                            Sql.Add('                   B.TECH_ALW              TECH_ALW,                  ');
                            Sql.Add('                   B.MNTR_ALW              MNTR_ALW,                  ');
                            Sql.Add('                   B.SPEC_ALW              SPEC_ALW,                  ');
                            Sql.Add('                   B.AUDT_ALW              AUDT_ALW,                  ');
                            Sql.Add('                   B.SEC_ALW               SEC_ALW,                   ');
                            Sql.Add('                   B.LDR_ALW               LDR_ALW,                   ');
                            Sql.Add('                   B.FXMN_ALW              FXMN_ALW,                  ');
                            Sql.Add('                   B.LTERM_ALW             LTERM_ALW,                 ');
                            Sql.Add('                   B.LVSPRT_ALW            LVSPRT_ALW,                ');
                            Sql.Add('                   B.MEAL_SPRT_M           MEAL_SPRT_M,               ');
                            Sql.Add('                   B.TRAF_SPRT_M           TRAF_SPRT_M,               ');
                            Sql.Add('                   B.FAMLY_ALW             FAMLY_ALW,                 ');
                            Sql.Add('                   B.DNGR_ALW              DNGR_ALW,                  ');
                            Sql.Add('                   B.DWOO_ALW              DWOO_ALW,                  ');
                            Sql.Add('                   B.OTH1_ALW              OTH1_ALW,                  ');
                            Sql.Add('                   B.OTH2_ALW              OTH2_ALW,                  ');
                            Sql.Add('                   B.OTH3_ALW              OTH3_ALW,                  ');
                            Sql.Add('                   B.OTHER_PY1             OTHER_PY1,                 ');
                            Sql.Add('                   B.OTHER_PY2             OTHER_PY2,                 ');
                            Sql.Add('                   B.TEEN_FEE              TEEN_FEE,                  ');
                            Sql.Add('                   B.UNIV_SPRT             UNIV_SPRT,                 ');
                            Sql.Add('                   B.PRMT_ALW              PRMT_ALW,                  ');
                            Sql.Add('                   B.HOLI_ALW              HOLI_ALW,                  ');
                            Sql.Add('                   B.OT_ALW                OT_ALW,                    ');
                            Sql.Add('                   B.NGT_ALW               NGT_ALW,                   ');
                            Sql.Add('                   B.NNGT_ALW              NNGT_ALW,                  ');
                            Sql.Add('                   B.PTM_PTMPY             PTM_PTMPY,                 ');
                            Sql.Add('                   B.PTM_OTPY              PTM_OTPY,                  ');
                            Sql.Add('                   B.BNS                   BNS,                       ');
                            Sql.Add('                   B.SPC_BNS               SPC_BNS,                   ');
                            Sql.Add('                   B.PTRAIN_MN             PTRAIN_MN,                 ');
                            Sql.Add('                   B.ATT_ALW               ATT_ALW,                   ');
                            Sql.Add('                   B.INCNTIV               INCNTIV,                   ');
                            Sql.Add('                   B.NOREST_ALW            NOREST_ALW,                ');
                            Sql.Add('                   B.PY_GATAX              PY_GATAX,                  ');
                            Sql.Add('                   B.PY_TAX_D              PY_TAX_D,                  ');
                            Sql.Add('                   B.PY_FUND_MN            PY_FUND_MN,                ');
                            Sql.Add('                   B.PY_GATAX_C            PY_GATAX_C,                ');
                            Sql.Add('                   B.PY_RES_TAX            PY_RES_TAX,                ');
                            Sql.Add('                   B.BNS_GATAX             BNS_GATAX,                 ');
                            Sql.Add('                   B.BNS_TAX_D             BNS_TAX_D,                 ');
                            Sql.Add('                   B.BNS_FUND_MN           BNS_FUND_MN,               ');
                            Sql.Add('                   B.BNS_GATAX_C           BNS_GATAX_C,               ');
                            Sql.Add('                   B.BNS_RES_TAX           BNS_RES_TAX,               ');
                            Sql.Add('                   B.JAEH_SVG              JAEH_SVG,                  ');
                            Sql.Add('                   B.WKER_SVG              WKER_SVG,                  ');
                            Sql.Add('                   B.RURAL_TAX             RURAL_TAX,                 ');
                            Sql.Add('                   B.EXEMPT                EXEMPT,                    ');
                            Sql.Add('                   B.TEACH_MN              TEACH_MN,                  ');
                            Sql.Add('                   B.TEACH_LND             TEACH_LND,                 ');
                            Sql.Add('                   B.NPEN_MONY             NPEN_MONY,                 ');
                            Sql.Add('                   B.CAREINS_MN            CAREINS_MN,                ');
                            Sql.Add('                   B.VILBNK_RPY            VILBNK_RPY,                ');
                            Sql.Add('                   B.UNFEE_DED             UNFEE_DED,                 ');
                            Sql.Add('                   B.DON_DED               DON_DED,                   ');
                            Sql.Add('                   B.LFUND_DED             LFUND_DED,                 ');
                            Sql.Add('                   B.ASCN_DED              ASCN_DED,                  ');
                            Sql.Add('                   B.HAMSU_DED             HAMSU_DED,                 ');
                            Sql.Add('                   B.PARKI_DED             PARKI_DED,                 ');
                            Sql.Add('                   B.BNKLN_DED             BNKLN_DED,                 ');
                            Sql.Add('                   B.DONAT_MONY            DONAT_MONY,                ');
                            Sql.Add('                   B.OTH_TENNIS            OTH_TENNIS,                ');
                            Sql.Add('                   B.OTH_DR                OTH_DR,                    ');
                            Sql.Add('                   B.OTH_INLAB             OTH_INLAB,                 ');
                            Sql.Add('                   B.OTH_D_MN1             OTH_D_MN1,                 ');
                            Sql.Add('                   B.OTH_D_MN2             OTH_D_MN2,                 ');
                            Sql.Add('                   B.DEPOSIT               DEPOSIT,                   ');
                            Sql.Add('                   B.BOOK_MAGA             BOOK_MAGA,                 ');
                            Sql.Add('                   B.EMP_INS               EMP_INS,                   ');
                            Sql.Add('                   B.INDI_INS              INDI_INS,                  ');
                            Sql.Add('                   B.D_MONY_SUM            D_MONY_SUM,                ');
                            Sql.Add('                   B.PY_T_SUM              PY_T_SUM,                  ');
                            Sql.Add('                   B.NETINCOM              NETINCOM,                  ');
                            Sql.Add('                   B.CREDIT_FS             CREDIT_FS,                 ');
                            Sql.Add('                   B.ONWTCH_MN             ONWTCH_MN,                 ');
                            Sql.Add('                   B.TVAC_BON              TVAC_BON,                  ');
                            Sql.Add('                   B.RSRCH_ALW             RSRCH_ALW,                 ');
                            Sql.Add('                   B.NT_TEACH_S            NT_TEACH_S,                ');
                            Sql.Add('                   B.FX_EDU_S              FX_EDU_S,                  ');
                            Sql.Add('                   B.TEXT_RSRCH            TEXT_RSRCH,                ');
                            Sql.Add('                   B.PROF_RSRCH            PROF_RSRCH,                ');
                            Sql.Add('                   B.PROF_DENBN            PROF_DENBN,                ');
                            Sql.Add('                   B.TVAC_WKALW            TVAC_WKALW,                ');
                            Sql.Add('                   B.SP_C_ALW              SP_C_ALW,                  ');
                            Sql.Add('                   B.SP_P_ALW              SP_P_ALW,                  ');
                            Sql.Add('                   B.SP_E_ALW              SP_E_ALW,                  ');
                            Sql.Add('                   B.NORMAL_SAL            NORMAL_SAL                 ');
                            Sql.Add('   FROM    ( /*급여기본정보 TABLE에서 개인정보 가져오기*/             ');
                            Sql.Add('           SELECT                                                     ');
                            Sql.Add('                   A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   B.SERIALNO              SERIALNO                   ');
                            Sql.Add('           FROM  GBSALBCT A, CCDEPART B                               ');
                            Sql.Add('           WHERE 1  =   1   ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',A.JOBTYPE1_CD)');
                            Sql.Add('             AND   B.DEPT_CD    =*  A.COST_UNT_CD ) A,                    ');
                            Sql.Add('           (                                                          ');
                            Sql.Add('           SELECT  /*월별급여 TABLE에서 금액 가져오기*/               ');
                            Sql.Add('                                           ID,                        ');
                            Sql.Add('                   SUM(PYMT_HUND)          PYMT_HUND,                 ');
                            Sql.Add('                   SUM(PYMT_BON)           PYMT_BON,                  ');
                            Sql.Add('                   SUM(DUTY_ALW)           DUTY_ALW,                  ');
                            Sql.Add('                   SUM(JOB_ALW)            JOB_ALW,                   ');
                            Sql.Add('                   SUM(TRT_ALW)            TRT_ALW,                   ');
                            Sql.Add('                   SUM(PRTRT_ALW)          PRTRT_ALW,                 ');
                            Sql.Add('                   SUM(TECH_ALW)           TECH_ALW,                  ');
                            Sql.Add('                   SUM(MNTR_ALW)           MNTR_ALW,                  ');
                            Sql.Add('                   SUM(SPEC_ALW)           SPEC_ALW,                  ');
                            Sql.Add('                   SUM(AUDT_ALW)           AUDT_ALW,                  ');
                            Sql.Add('                   SUM(SEC_ALW)            SEC_ALW,                   ');
                            Sql.Add('                   SUM(LDR_ALW)            LDR_ALW,                   ');
                            Sql.Add('                   SUM(FXMN_ALW)           FXMN_ALW,                  ');
                            Sql.Add('                   SUM(LTERM_ALW)          LTERM_ALW,                 ');
                            Sql.Add('                   SUM(LVSPRT_ALW)         LVSPRT_ALW,                ');
                            Sql.Add('                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,               ');
                            Sql.Add('                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,               ');
                            Sql.Add('                   SUM(FAMLY_ALW)          FAMLY_ALW,                 ');
                            Sql.Add('                   SUM(DNGR_ALW)           DNGR_ALW,                  ');
                            Sql.Add('                   SUM(DWOO_ALW)           DWOO_ALW,                  ');
                            Sql.Add('                   SUM(OTH1_ALW)           OTH1_ALW,                  ');
                            Sql.Add('                   SUM(OTH2_ALW)           OTH2_ALW,                  ');
                            Sql.Add('                   SUM(OTH3_ALW)           OTH3_ALW,                  ');
                            Sql.Add('                   SUM(OTHER_PY1)          OTHER_PY1,                 ');
                            Sql.Add('                   SUM(OTHER_PY2)          OTHER_PY2,                 ');
                            Sql.Add('                   SUM(TEEN_FEE)           TEEN_FEE,                  ');
                            Sql.Add('                   SUM(UNIV_SPRT)          UNIV_SPRT,                 ');
                            Sql.Add('                   SUM(PRMT_ALW)           PRMT_ALW,                  ');
                            Sql.Add('                   SUM(HOLI_ALW)           HOLI_ALW,                  ');
                            Sql.Add('                   SUM(OT_ALW)             OT_ALW,                    ');
                            Sql.Add('                   SUM(NGT_ALW)            NGT_ALW,                   ');
                            Sql.Add('                   SUM(NNGT_ALW)           NNGT_ALW,                  ');
                            Sql.Add('                   SUM(PTM_PTMPY)          PTM_PTMPY,                 ');
                            Sql.Add('                   SUM(PTM_OTPY)           PTM_OTPY,                  ');
                            Sql.Add('                   SUM(BNS)                BNS,                       ');
                            Sql.Add('                   SUM(SPC_BNS)            SPC_BNS,                   ');
                            Sql.Add('                   SUM(PTRAIN_MN)          PTRAIN_MN,                 ');
                            Sql.Add('                   SUM(ATT_ALW)            ATT_ALW,                   ');
                            Sql.Add('                   SUM(INCNTIV)            INCNTIV,                   ');
                            Sql.Add('                   SUM(NOREST_ALW)         NOREST_ALW,                ');
                            Sql.Add('                   SUM(PY_GATAX)           PY_GATAX,                  ');
                            Sql.Add('                   SUM(PY_TAX_D)           PY_TAX_D,                  ');
                            Sql.Add('                   SUM(PY_FUND_MN)         PY_FUND_MN,                ');
                            Sql.Add('                   SUM(PY_GATAX_C)         PY_GATAX_C,                ');
                            Sql.Add('                   SUM(PY_RES_TAX)         PY_RES_TAX,                ');
                            Sql.Add('                   SUM(BNS_GATAX)          BNS_GATAX,                 ');
                            Sql.Add('                   SUM(BNS_TAX_D)          BNS_TAX_D,                 ');
                            Sql.Add('                   SUM(BNS_FUND_MN)        BNS_FUND_MN,               ');
                            Sql.Add('                   SUM(BNS_GATAX_C)        BNS_GATAX_C,               ');
                            Sql.Add('                   SUM(BNS_RES_TAX)        BNS_RES_TAX,               ');
                            Sql.Add('                   SUM(JAEH_SVG)           JAEH_SVG,                  ');
                            Sql.Add('                   SUM(WKER_SVG)           WKER_SVG,                  ');
                            Sql.Add('                   SUM(RURAL_TAX)          RURAL_TAX,                 ');
                            Sql.Add('                   SUM(EXEMPT)             EXEMPT,                    ');
                            Sql.Add('                   SUM(TEACH_MN)           TEACH_MN,                  ');
                            Sql.Add('                   SUM(TEACH_LND)          TEACH_LND,                 ');
                            Sql.Add('                   SUM(NPEN_MONY)          NPEN_MONY,                 ');
                            Sql.Add('                   SUM(CAREINS_MN)         CAREINS_MN,                ');
                            Sql.Add('                   SUM(VILBNK_RPY)         VILBNK_RPY,                ');
                            Sql.Add('                   SUM(UNFEE_DED)          UNFEE_DED,                 ');
                            Sql.Add('                   SUM(DON_DED)            DON_DED,                   ');
                            Sql.Add('                   SUM(LFUND_DED)          LFUND_DED,                 ');
                            Sql.Add('                   SUM(ASCN_DED)           ASCN_DED,                  ');
                            Sql.Add('                   SUM(HAMSU_DED)          HAMSU_DED,                 ');
                            Sql.Add('                   SUM(PARKI_DED)          PARKI_DED,                 ');
                            Sql.Add('                   SUM(BNKLN_DED)          BNKLN_DED,                 ');
                            Sql.Add('                   SUM(DONAT_MONY)         DONAT_MONY,                ');
                            Sql.Add('                   SUM(OTH_TENNIS)         OTH_TENNIS,                ');
                            Sql.Add('                   SUM(OTH_DR)             OTH_DR,                    ');
                            Sql.Add('                   SUM(OTH_INLAB)          OTH_INLAB,                 ');
                            Sql.Add('                   SUM(OTH_D_MN1)          OTH_D_MN1,                 ');
                            Sql.Add('                   SUM(OTH_D_MN2)          OTH_D_MN2,                 ');
                            Sql.Add('                   SUM(DEPOSIT)            DEPOSIT,                   ');
                            Sql.Add('                   SUM(BOOK_MAGA)          BOOK_MAGA,                 ');
                            Sql.Add('                   SUM(EMP_INS)            EMP_INS,                   ');
                            Sql.Add('                   SUM(INDI_INS)           INDI_INS,                  ');
                            Sql.Add('                   SUM(D_MONY_SUM)         D_MONY_SUM,                ');
                            Sql.Add('                   SUM(PY_T_SUM)           PY_T_SUM,                  ');
                            Sql.Add('                   SUM(NETINCOM)           NETINCOM,                  ');
                            Sql.Add('                   SUM(CREDIT_FS)          CREDIT_FS,                 ');
                            Sql.Add('                   SUM(ONWTCH_MN)          ONWTCH_MN,                 ');
                            Sql.Add('                   SUM(TVAC_BON)           TVAC_BON,                  ');
                            Sql.Add('                   SUM(RSRCH_ALW)          RSRCH_ALW,                 ');
                            Sql.Add('                   SUM(NT_TEACH_S)         NT_TEACH_S,                ');
                            Sql.Add('                   SUM(FX_EDU_S)           FX_EDU_S,                  ');
                            Sql.Add('                   SUM(TEXT_RSRCH)         TEXT_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_RSRCH)         PROF_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_DENBN)         PROF_DENBN,                ');
                            Sql.Add('                   SUM(TVAC_WKALW)         TVAC_WKALW,                ');
                            Sql.Add('                   SUM(SP_C_ALW)           SP_C_ALW,                  ');
                            Sql.Add('                   SUM(SP_P_ALW)           SP_P_ALW,                  ');
                            Sql.Add('                   SUM(SP_E_ALW)           SP_E_ALW,                  ');

                            Sql.Add('                   SUM(RETCOM_ALW)         RETCOM_ALW,                ');
                            Sql.Add('                   SUM(RETCOM_D_MN)        RETCOM_D_MN,                ');

                            Sql.Add('                   SUM(NORMAL_SAL)         NORMAL_SAL                 ');
                            Sql.Add('           FROM GBMOSALT                                              ');
                            Sql.Add('           WHERE 1   =    1                                           ');
                            if Trim(sDate) <> '' then
                            Sql.Add('             AND   PY_DT       LIKE ' + '''' + Trim(sDate) + ''' || ''%''  ');
                            if Trim(dblcbx_Pycd.Text) <> '' then
                            Sql.Add('             AND   PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)                ');
                            if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                            Sql.Add('             AND   HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)        ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)    ');
                            Sql.Add('           GROUP BY ID) B                                             ');
                            Sql.Add('   WHERE A.ID = B.ID                                                  ');
                            if Index_String <> '' then
                            Sql.Add('   ORDER BY ' + Index_String );
                            Memo1.Text := '';
                            Memo1.Text := Sql.Text;
                            Open;
                       Finally
                            Screen.Cursor := crArrow;
                       end;
                       //EP1.SelectRPC.Params.ParamByName('PY_DT_IN').value := sDate;
                       //EP1.SelectRPC.Params.ParamByName('PY_CD_IN').value := dblcbx_Pycd.KeyValue;
                       //EP1.SelectRPC.Params.ParamByName('HOSPI_CLS_IN').value := dblcbx_Hospi_Cls.KeyValue;
                       //EP1.SelectRPC.Params.ParamByName('JOBTYPE1_CD_IN').value := s_job_kind;
                       {출력순서를 지정함}
                       //CDSet1.IndexName := pn_Seq1.Hint+pn_Seq2.Hint
                       //                        + pn_Seq3.Hint+pn_Seq4.Hint;
                  end;
   {               EP1.SelectRPC.Params.ParamByName('PY_DT_i').value := sDate;
                  EP1.SelectRPC.Params.ParamByName('PY_CD_i').value := dblcbx_Pycd.KeyValue;
                  EP1.SelectRPC.Params.ParamByName('HOSPI_CLS_i').value := dblcbx_Hospi_Cls.KeyValue;
                  EP1.SelectRPC.Params.ParamByName('JOBTYPE1_CD_i').value := s_job_kind;
                  {출력순서를 지정함}
                  CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
                                           + pn_Seq3.Hint+pn_Seq4.Hint;
                  CDSet1.Active := True;
   }
                  if CDSet1.RecordCount < 1 then
                  begin
                       ShowMessage('자료가 없습니다.');
                       GB2513R.Close;
                       Screen.Cursor := crArrow;
                       Exit;
                  end;
             end;

             {system-date를 가져와서 레포트에 찍는 루틴}
             GBDMS.CDSet_Sysdate.Active := True;
             GB2513R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
             //GB2513R.qrlb_YM.Caption := fnYYm(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString); {공통모듈의 함수를 씀}
             GB2513R.qrlb_YM.Caption := fnYYm(mskYM.Text + '01');
             GBDMS.CDSet_Sysdate.Active := False;
             Screen.Cursor := crArrow;

             {출력순서를 레포트에 보여주는 부분}
             GB2513R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                            + pn_Seq2.Caption+'  '
                                            + pn_Seq3.Caption+'  '
                                            + pn_Seq4.Caption;

             if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                  GB2513R.QuickRep1.Preview
             else
                  GB2513R.QuickRep1.Print;

             GB2513R.Close;
        end
        else if s_job_kind = '4' then {단시간제를 선택했으면}
        begin
             GB2514R := TGB2514R.Create(Application);
             GB2514R.QuickRep1.PreviewInitialState :=  wsMaximized;
             with GB2514R do
             begin
                  with CDSet1 do
                  begin
                       Try
                            Sql.Clear;
                            Sql.Add('   SELECT          A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   A.SERIALNO              SERIALNO,                  ');
                            Sql.Add('                   B.PYMT_HUND             PYMT_HUND,                 ');
                            Sql.Add('                   B.PYMT_BON              PYMT_BON,                  ');
                            Sql.Add('                   B.DUTY_ALW              DUTY_ALW,                  ');
                            Sql.Add('                   B.JOB_ALW               JOB_ALW,                   ');
                            Sql.Add('                   B.TRT_ALW               TRT_ALW,                   ');
                            Sql.Add('                   B.PRTRT_ALW             PRTRT_ALW,                 ');
                            Sql.Add('                   B.TECH_ALW              TECH_ALW,                  ');
                            Sql.Add('                   B.MNTR_ALW              MNTR_ALW,                  ');
                            Sql.Add('                   B.SPEC_ALW              SPEC_ALW,                  ');
                            Sql.Add('                   B.AUDT_ALW              AUDT_ALW,                  ');
                            Sql.Add('                   B.SEC_ALW               SEC_ALW,                   ');
                            Sql.Add('                   B.LDR_ALW               LDR_ALW,                   ');
                            Sql.Add('                   B.FXMN_ALW              FXMN_ALW,                  ');
                            Sql.Add('                   B.LTERM_ALW             LTERM_ALW,                 ');
                            Sql.Add('                   B.LVSPRT_ALW            LVSPRT_ALW,                ');
                            Sql.Add('                   B.MEAL_SPRT_M           MEAL_SPRT_M,               ');
                            Sql.Add('                   B.TRAF_SPRT_M           TRAF_SPRT_M,               ');
                            Sql.Add('                   B.FAMLY_ALW             FAMLY_ALW,                 ');
                            Sql.Add('                   B.DNGR_ALW              DNGR_ALW,                  ');
                            Sql.Add('                   B.DWOO_ALW              DWOO_ALW,                  ');
                            Sql.Add('                   B.OTH1_ALW              OTH1_ALW,                  ');
                            Sql.Add('                   B.OTH2_ALW              OTH2_ALW,                  ');
                            Sql.Add('                   B.OTH3_ALW              OTH3_ALW,                  ');
                            Sql.Add('                   B.OTHER_PY1             OTHER_PY1,                 ');
                            Sql.Add('                   B.OTHER_PY2             OTHER_PY2,                 ');
                            Sql.Add('                   B.TEEN_FEE              TEEN_FEE,                  ');
                            Sql.Add('                   B.UNIV_SPRT             UNIV_SPRT,                 ');
                            Sql.Add('                   B.PRMT_ALW              PRMT_ALW,                  ');
                            Sql.Add('                   B.HOLI_ALW              HOLI_ALW,                  ');
                            Sql.Add('                   B.OT_ALW                OT_ALW,                    ');
                            Sql.Add('                   B.NGT_ALW               NGT_ALW,                   ');
                            Sql.Add('                   B.NNGT_ALW              NNGT_ALW,                  ');
                            Sql.Add('                   B.PTM_PTMPY             PTM_PTMPY,                 ');
                            Sql.Add('                   B.PTM_OTPY              PTM_OTPY,                  ');
                            Sql.Add('                   B.BNS                   BNS,                       ');
                            Sql.Add('                   B.SPC_BNS               SPC_BNS,                   ');
                            Sql.Add('                   B.PTRAIN_MN             PTRAIN_MN,                 ');
                            Sql.Add('                   B.ATT_ALW               ATT_ALW,                   ');
                            Sql.Add('                   B.INCNTIV               INCNTIV,                   ');
                            Sql.Add('                   B.NOREST_ALW            NOREST_ALW,                ');
                            Sql.Add('                   B.PY_GATAX              PY_GATAX,                  ');
                            Sql.Add('                   B.PY_TAX_D              PY_TAX_D,                  ');
                            Sql.Add('                   B.PY_FUND_MN            PY_FUND_MN,                ');
                            Sql.Add('                   B.PY_GATAX_C            PY_GATAX_C,                ');
                            Sql.Add('                   B.PY_RES_TAX            PY_RES_TAX,                ');
                            Sql.Add('                   B.BNS_GATAX             BNS_GATAX,                 ');
                            Sql.Add('                   B.BNS_TAX_D             BNS_TAX_D,                 ');
                            Sql.Add('                   B.BNS_FUND_MN           BNS_FUND_MN,               ');
                            Sql.Add('                   B.BNS_GATAX_C           BNS_GATAX_C,               ');
                            Sql.Add('                   B.BNS_RES_TAX           BNS_RES_TAX,               ');
                            Sql.Add('                   B.JAEH_SVG              JAEH_SVG,                  ');
                            Sql.Add('                   B.WKER_SVG              WKER_SVG,                  ');
                            Sql.Add('                   B.RURAL_TAX             RURAL_TAX,                 ');
                            Sql.Add('                   B.EXEMPT                EXEMPT,                    ');
                            Sql.Add('                   B.TEACH_MN              TEACH_MN,                  ');
                            Sql.Add('                   B.TEACH_LND             TEACH_LND,                 ');
                            Sql.Add('                   B.NPEN_MONY             NPEN_MONY,                 ');
                            Sql.Add('                   B.CAREINS_MN            CAREINS_MN,                ');
                            Sql.Add('                   B.VILBNK_RPY            VILBNK_RPY,                ');
                            Sql.Add('                   B.UNFEE_DED             UNFEE_DED,                 ');
                            Sql.Add('                   B.DON_DED               DON_DED,                   ');
                            Sql.Add('                   B.LFUND_DED             LFUND_DED,                 ');
                            Sql.Add('                   B.ASCN_DED              ASCN_DED,                  ');
                            Sql.Add('                   B.HAMSU_DED             HAMSU_DED,                 ');
                            Sql.Add('                   B.PARKI_DED             PARKI_DED,                 ');
                            Sql.Add('                   B.BNKLN_DED             BNKLN_DED,                 ');
                            Sql.Add('                   B.DONAT_MONY            DONAT_MONY,                ');
                            Sql.Add('                   B.OTH_TENNIS            OTH_TENNIS,                ');
                            Sql.Add('                   B.OTH_DR                OTH_DR,                    ');
                            Sql.Add('                   B.OTH_INLAB             OTH_INLAB,                 ');
                            Sql.Add('                   B.OTH_D_MN1             OTH_D_MN1,                 ');
                            Sql.Add('                   B.OTH_D_MN2             OTH_D_MN2,                 ');
                            Sql.Add('                   B.DEPOSIT               DEPOSIT,                   ');
                            Sql.Add('                   B.BOOK_MAGA             BOOK_MAGA,                 ');
                            Sql.Add('                   B.EMP_INS               EMP_INS,                   ');
                            Sql.Add('                   B.INDI_INS              INDI_INS,                  ');
                            Sql.Add('                   B.D_MONY_SUM            D_MONY_SUM,                ');
                            Sql.Add('                   B.PY_T_SUM              PY_T_SUM,                  ');
                            Sql.Add('                   B.NETINCOM              NETINCOM,                  ');
                            Sql.Add('                   B.CREDIT_FS             CREDIT_FS,                 ');
                            Sql.Add('                   B.ONWTCH_MN             ONWTCH_MN,                 ');
                            Sql.Add('                   B.TVAC_BON              TVAC_BON,                  ');
                            Sql.Add('                   B.RSRCH_ALW             RSRCH_ALW,                 ');
                            Sql.Add('                   B.NT_TEACH_S            NT_TEACH_S,                ');
                            Sql.Add('                   B.FX_EDU_S              FX_EDU_S,                  ');
                            Sql.Add('                   B.TEXT_RSRCH            TEXT_RSRCH,                ');
                            Sql.Add('                   B.PROF_RSRCH            PROF_RSRCH,                ');
                            Sql.Add('                   B.PROF_DENBN            PROF_DENBN,                ');
                            Sql.Add('                   B.TVAC_WKALW            TVAC_WKALW,                ');
                            Sql.Add('                   B.SP_C_ALW              SP_C_ALW,                  ');
                            Sql.Add('                   B.SP_P_ALW              SP_P_ALW,                  ');
                            Sql.Add('                   B.SP_E_ALW              SP_E_ALW,                  ');

                            Sql.Add('                   B.NORMAL_SAL            NORMAL_SAL                 ');
                            Sql.Add('   FROM    ( /*급여기본정보 TABLE에서 개인정보 가져오기*/             ');
                            Sql.Add('           SELECT                                                     ');
                            Sql.Add('                   A.ID                    ID,                        ');
                            Sql.Add('                   A.NM                    NM,                        ');
                            Sql.Add('                   A.JOBTYPE_CD            JOBTYPE_CD,                ');
                            Sql.Add('                   A.JOBTYPE1_CD           JOBTYPE1_CD,               ');
                            Sql.Add('                   A.POSRK_CD              POSRK_CD,                  ');
                            Sql.Add('                   A.NEW_PYSTEP            NEW_PYSTEP,                ');
                            Sql.Add('                   A.OLD_PYSTEP            OLD_PYSTEP,                ');
                            Sql.Add('                   A.CU_DUTY_CD            CU_DUTY_CD,                ');
                            Sql.Add('                   A.COST_UNT_CD           COST_UNT_CD,               ');
                            Sql.Add('                   A.IN_HOSPI_DT           IN_HOSPI_DT,               ');
                            Sql.Add('                   A.PYBON_CLS             PYBON_CLS,                 ');
                            Sql.Add('                   A.OTH_CLS               OTH_CLS,                   ');
                            Sql.Add('                   A.SPSE                  SPSE,                      ');
                            Sql.Add('                   A.DTAX_SPRT             DTAX_SPRT,                 ');
                            Sql.Add('                   A.SPRT                  SPRT,                      ');
                            Sql.Add('                   A.RET_DT                RET_DT,                    ');
                            Sql.Add('                   B.SERIALNO              SERIALNO                   ');
                            Sql.Add('           FROM  GBSALBCT A, CCDEPART B                               ');
                            Sql.Add('           WHERE 1  =   1   ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',A.JOBTYPE1_CD)');
                            Sql.Add('             AND   B.DEPT_CD    =*  A.COST_UNT_CD ) A,                    ');
                            Sql.Add('           (                                                          ');
                            Sql.Add('           SELECT  /*월별급여 TABLE에서 금액 가져오기*/               ');
                            Sql.Add('                                           ID,                        ');
                            Sql.Add('                   SUM(PYMT_HUND)          PYMT_HUND,                 ');
                            Sql.Add('                   SUM(PYMT_BON)           PYMT_BON,                  ');
                            Sql.Add('                   SUM(DUTY_ALW)           DUTY_ALW,                  ');
                            Sql.Add('                   SUM(JOB_ALW)            JOB_ALW,                   ');
                            Sql.Add('                   SUM(TRT_ALW)            TRT_ALW,                   ');
                            Sql.Add('                   SUM(PRTRT_ALW)          PRTRT_ALW,                 ');
                            Sql.Add('                   SUM(TECH_ALW)           TECH_ALW,                  ');
                            Sql.Add('                   SUM(MNTR_ALW)           MNTR_ALW,                  ');
                            Sql.Add('                   SUM(SPEC_ALW)           SPEC_ALW,                  ');
                            Sql.Add('                   SUM(AUDT_ALW)           AUDT_ALW,                  ');
                            Sql.Add('                   SUM(SEC_ALW)            SEC_ALW,                   ');
                            Sql.Add('                   SUM(LDR_ALW)            LDR_ALW,                   ');
                            Sql.Add('                   SUM(FXMN_ALW)           FXMN_ALW,                  ');
                            Sql.Add('                   SUM(LTERM_ALW)          LTERM_ALW,                 ');
                            Sql.Add('                   SUM(LVSPRT_ALW)         LVSPRT_ALW,                ');
                            Sql.Add('                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,               ');
                            Sql.Add('                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,               ');
                            Sql.Add('                   SUM(FAMLY_ALW)          FAMLY_ALW,                 ');
                            Sql.Add('                   SUM(DNGR_ALW)           DNGR_ALW,                  ');
                            Sql.Add('                   SUM(DWOO_ALW)           DWOO_ALW,                  ');
                            Sql.Add('                   SUM(OTH1_ALW)           OTH1_ALW,                  ');
                            Sql.Add('                   SUM(OTH2_ALW)           OTH2_ALW,                  ');
                            Sql.Add('                   SUM(OTH3_ALW)           OTH3_ALW,                  ');
                            Sql.Add('                   SUM(OTHER_PY1)          OTHER_PY1,                 ');
                            Sql.Add('                   SUM(OTHER_PY2)          OTHER_PY2,                 ');
                            Sql.Add('                   SUM(TEEN_FEE)           TEEN_FEE,                  ');
                            Sql.Add('                   SUM(UNIV_SPRT)          UNIV_SPRT,                 ');
                            Sql.Add('                   SUM(PRMT_ALW)           PRMT_ALW,                  ');
                            Sql.Add('                   SUM(HOLI_ALW)           HOLI_ALW,                  ');
                            Sql.Add('                   SUM(OT_ALW)             OT_ALW,                    ');
                            Sql.Add('                   SUM(NGT_ALW)            NGT_ALW,                   ');
                            Sql.Add('                   SUM(NNGT_ALW)           NNGT_ALW,                  ');
                            Sql.Add('                   SUM(PTM_PTMPY)          PTM_PTMPY,                 ');
                            Sql.Add('                   SUM(PTM_OTPY)           PTM_OTPY,                  ');
                            Sql.Add('                   SUM(BNS)                BNS,                       ');
                            Sql.Add('                   SUM(SPC_BNS)            SPC_BNS,                   ');
                            Sql.Add('                   SUM(PTRAIN_MN)          PTRAIN_MN,                 ');
                            Sql.Add('                   SUM(ATT_ALW)            ATT_ALW,                   ');
                            Sql.Add('                   SUM(INCNTIV)            INCNTIV,                   ');
                            Sql.Add('                   SUM(NOREST_ALW)         NOREST_ALW,                ');
                            Sql.Add('                   SUM(PY_GATAX)           PY_GATAX,                  ');
                            Sql.Add('                   SUM(PY_TAX_D)           PY_TAX_D,                  ');
                            Sql.Add('                   SUM(PY_FUND_MN)         PY_FUND_MN,                ');
                            Sql.Add('                   SUM(PY_GATAX_C)         PY_GATAX_C,                ');
                            Sql.Add('                   SUM(PY_RES_TAX)         PY_RES_TAX,                ');
                            Sql.Add('                   SUM(BNS_GATAX)          BNS_GATAX,                 ');
                            Sql.Add('                   SUM(BNS_TAX_D)          BNS_TAX_D,                 ');
                            Sql.Add('                   SUM(BNS_FUND_MN)        BNS_FUND_MN,               ');
                            Sql.Add('                   SUM(BNS_GATAX_C)        BNS_GATAX_C,               ');
                            Sql.Add('                   SUM(BNS_RES_TAX)        BNS_RES_TAX,               ');
                            Sql.Add('                   SUM(JAEH_SVG)           JAEH_SVG,                  ');
                            Sql.Add('                   SUM(WKER_SVG)           WKER_SVG,                  ');
                            Sql.Add('                   SUM(RURAL_TAX)          RURAL_TAX,                 ');
                            Sql.Add('                   SUM(EXEMPT)             EXEMPT,                    ');
                            Sql.Add('                   SUM(TEACH_MN)           TEACH_MN,                  ');
                            Sql.Add('                   SUM(TEACH_LND)          TEACH_LND,                 ');
                            Sql.Add('                   SUM(NPEN_MONY)          NPEN_MONY,                 ');
                            Sql.Add('                   SUM(CAREINS_MN)         CAREINS_MN,                ');
                            Sql.Add('                   SUM(VILBNK_RPY)         VILBNK_RPY,                ');
                            Sql.Add('                   SUM(UNFEE_DED)          UNFEE_DED,                 ');
                            Sql.Add('                   SUM(DON_DED)            DON_DED,                   ');
                            Sql.Add('                   SUM(LFUND_DED)          LFUND_DED,                 ');
                            Sql.Add('                   SUM(ASCN_DED)           ASCN_DED,                  ');
                            Sql.Add('                   SUM(HAMSU_DED)          HAMSU_DED,                 ');
                            Sql.Add('                   SUM(PARKI_DED)          PARKI_DED,                 ');
                            Sql.Add('                   SUM(BNKLN_DED)          BNKLN_DED,                 ');
                            Sql.Add('                   SUM(DONAT_MONY)         DONAT_MONY,                ');
                            Sql.Add('                   SUM(OTH_TENNIS)         OTH_TENNIS,                ');
                            Sql.Add('                   SUM(OTH_DR)             OTH_DR,                    ');
                            Sql.Add('                   SUM(OTH_INLAB)          OTH_INLAB,                 ');
                            Sql.Add('                   SUM(OTH_D_MN1)          OTH_D_MN1,                 ');
                            Sql.Add('                   SUM(OTH_D_MN2)          OTH_D_MN2,                 ');
                            Sql.Add('                   SUM(DEPOSIT)            DEPOSIT,                   ');
                            Sql.Add('                   SUM(BOOK_MAGA)          BOOK_MAGA,                 ');
                            Sql.Add('                   SUM(EMP_INS)            EMP_INS,                   ');
                            Sql.Add('                   SUM(INDI_INS)           INDI_INS,                  ');
                            Sql.Add('                   SUM(D_MONY_SUM)         D_MONY_SUM,                ');
                            Sql.Add('                   SUM(PY_T_SUM)           PY_T_SUM,                  ');
                            Sql.Add('                   SUM(NETINCOM)           NETINCOM,                  ');
                            Sql.Add('                   SUM(CREDIT_FS)          CREDIT_FS,                 ');
                            Sql.Add('                   SUM(ONWTCH_MN)          ONWTCH_MN,                 ');
                            Sql.Add('                   SUM(TVAC_BON)           TVAC_BON,                  ');
                            Sql.Add('                   SUM(RSRCH_ALW)          RSRCH_ALW,                 ');
                            Sql.Add('                   SUM(NT_TEACH_S)         NT_TEACH_S,                ');
                            Sql.Add('                   SUM(FX_EDU_S)           FX_EDU_S,                  ');
                            Sql.Add('                   SUM(TEXT_RSRCH)         TEXT_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_RSRCH)         PROF_RSRCH,                ');
                            Sql.Add('                   SUM(PROF_DENBN)         PROF_DENBN,                ');
                            Sql.Add('                   SUM(TVAC_WKALW)         TVAC_WKALW,                ');
                            Sql.Add('                   SUM(SP_C_ALW)           SP_C_ALW,                  ');
                            Sql.Add('                   SUM(SP_P_ALW)           SP_P_ALW,                  ');
                            Sql.Add('                   SUM(SP_E_ALW)           SP_E_ALW,                  ');

                            Sql.Add('                   SUM(NORMAL_SAL)         NORMAL_SAL                 ');
                            Sql.Add('           FROM GBMOSALT                                              ');
                            Sql.Add('           WHERE 1   =    1                                           ');
                            if Trim(sDate) <> '' then
                            Sql.Add('             AND   PY_DT       LIKE ' + '''' + Trim(sDate) + ''' || ''%''  ');
                            if Trim(dblcbx_Pycd.Text) <> '' then
                            Sql.Add('             AND   PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD)                ');
                            if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                            Sql.Add('             AND   HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS)        ');
                            if Trim(s_job_kind) <> '' then
                            Sql.Add('             AND   JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)    ');
                            Sql.Add('           GROUP BY ID) B                                             ');
                            Sql.Add('   WHERE A.ID = B.ID                                                  ');
                            if Index_String <> '' then
                            Sql.Add('   ORDER BY ' + Index_String );
                            Memo1.Text := '';
                            Memo1.Text := Sql.Text;
                            Open;
                       Finally
                            Screen.Cursor := crArrow;
                       end;
                       //EP1.SelectRPC.Params.ParamByName('PY_DT_IN').value := sDate;
                       //EP1.SelectRPC.Params.ParamByName('PY_CD_IN').value := dblcbx_Pycd.KeyValue;
                       //EP1.SelectRPC.Params.ParamByName('HOSPI_CLS_IN').value := dblcbx_Hospi_Cls.KeyValue;
                       //EP1.SelectRPC.Params.ParamByName('JOBTYPE1_CD_IN').value := s_job_kind;
                       {출력순서를 지정함}
                       //CDSet1.IndexName := pn_Seq1.Hint+pn_Seq2.Hint
                       //                        + pn_Seq3.Hint+pn_Seq4.Hint;
                  end;
   {
                  CDSet1.Active := False;
                  EP1.SelectRPC.Params.ParamByName('PY_DT_i').value := sDate;
                  EP1.SelectRPC.Params.ParamByName('PY_CD_i').value := dblcbx_Pycd.KeyValue;
                  EP1.SelectRPC.Params.ParamByName('HOSPI_CLS_i').value := dblcbx_Hospi_Cls.KeyValue;
                  EP1.SelectRPC.Params.ParamByName('JOBTYPE1_CD_i').value := s_job_kind;
                  {출력순서를 지정함}
                  CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
                                           + pn_Seq3.Hint+pn_Seq4.Hint;
                  CDSet1.Active := True;
   }
                  if CDSet1.RecordCount < 1 then
                  begin
                       ShowMessage('자료가 없습니다.');
                       GB2514R.Close;
                       Screen.Cursor := crArrow;
                       Exit;
                  end;
             end;

             {system-date를 가져와서 레포트에 찍는 루틴}
             GBDMS.CDSet_Sysdate.Active := True;
             GB2514R.qrlb_Sysdate.Caption := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
             //GB2514R.qrlb_YM.Caption := fnYYm(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString); {공통모듈의 함수를 씀}
             GB2514R.qrlb_YM.Caption := fnYYm(mskYM.Text + '01');
             GBDMS.CDSet_Sysdate.Active := False;
             Screen.Cursor := crArrow;

             {출력순서를 레포트에 보여주는 부분}
             GB2514R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                            + pn_Seq2.Caption+'  '
                                            + pn_Seq3.Caption+'  '
                                            + pn_Seq4.Caption;

             if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                  GB2514R.QuickRep1.Preview
             else
                  GB2514R.QuickRep1.Print;

             GB2514R.Close;
        end
        else
        begin
             ShowMessage('죄송합니다.');
        end;
   *)
end;

procedure TGB2510S.cbx_Jobtype_CdClick(Sender: TObject);
var
    SeqCaption, SeqName: string; {출력순서를 받기위한 변수}
    i, j: Shortint;
    arr_Pn: array[1..4, 1..2] of string; {출력순서를 저장하는 배열}
begin
    SeqCaption := (Sender as TCheckBox).Caption;
    SeqName := (Sender as TCheckBox).Hint;
    arr_Pn[1, 1] := pn_Seq1.Caption;
    arr_Pn[1, 2] := pn_Seq1.Hint;
    arr_Pn[2, 1] := pn_Seq2.Caption;
    arr_Pn[2, 2] := pn_Seq2.Hint;
    arr_Pn[3, 1] := pn_Seq3.Caption;
    arr_Pn[3, 2] := pn_Seq3.Hint;
    arr_Pn[4, 1] := pn_Seq4.Caption;
    arr_Pn[4, 2] := pn_Seq4.Hint;

    if ((Sender as TCheckBox).Checked) then
    begin
      {선택된 출력순서를 배열에 저장}
        for i := 1 to 4 do
            if arr_Pn[i, 1] = '' then
            begin
                arr_Pn[i, 1] := SeqCaption;
                arr_Pn[i, 2] := SeqName;

                break;
            end;

        if i = 5 then
            (Sender as TCheckBox).Checked := False;
    end
    else
    begin
      {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
        for i := 1 to 4 do
            if arr_Pn[i, 1] = SeqCaption then
            begin
                for j := i to 3 do
                begin
                    arr_Pn[j, 1] := arr_Pn[j + 1, 1];
                    arr_Pn[j, 2] := arr_Pn[j + 1, 2];
                end;

                arr_Pn[4, 1] := '';
                arr_Pn[4, 2] := '';

                break;
            end;
    end;

    pn_Seq1.Caption := arr_Pn[1, 1];
    pn_Seq1.Hint := arr_Pn[1, 2];
    pn_Seq2.Caption := arr_Pn[2, 1];
    pn_Seq2.Hint := arr_Pn[2, 2];
    pn_Seq3.Caption := arr_Pn[3, 1];
    pn_Seq3.Hint := arr_Pn[3, 2];
    pn_Seq4.Caption := arr_Pn[4, 1];
    pn_Seq4.Hint := arr_Pn[4, 2];
    Index_String := '';
    for i := 1 to 4 do
    begin
        if (i < 4) and (arr_Pn[i + 1, 2] <> '') then
            Index_String := Index_String + arr_Pn[i, 2] + ','
        else
            Index_String := Index_String + arr_Pn[i, 2];
    end;
end;

procedure TGB2510S.bbt_Cancel1Click(Sender: TObject);
begin
    cbx_Jobtype_Cd.Checked := False; {대분직종 Clear}
    cbx_Jobtype_Cd.State := cbUnchecked;
    cbx_PosrkCd.Checked := False; {직    급 Clear}
    cbx_PosrkCd.State := cbUnchecked;
    cbx_Id.Checked := False; {개인번호 Clear}
    cbx_Id.State := cbUnchecked;
    cbx_Nm.Checked := False; {성    명 Clear}
    cbx_Nm.State := cbUnchecked;
    cbx_New_Pystep.Checked := False; {호    봉 Clear}
    cbx_New_Pystep.State := cbUnchecked;
    cbx_Cost_Unt_Cd.Checked := False; {회계단위 Clear}
    cbx_Cost_Unt_Cd.State := cbUnchecked;
    pn_Seq1.Caption := '';
    pn_Seq1.Hint := '';
    pn_Seq2.Caption := '';
    pn_Seq2.Hint := '';
    pn_Seq3.Caption := '';
    pn_Seq3.Hint := '';
    pn_Seq4.Caption := '';
    pn_Seq4.Hint := '';
end;

procedure TGB2510S.cbxListChange(Sender: TObject);
begin
    if cbxList.Text <> '' then
    begin
        CDSet_List.RecNo := cbxList.ItemIndex + 1;

//        rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1;
        dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
//        dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
    end;
end;

procedure TGB2510S.cbxListEnter(Sender: TObject);
begin
    prPayList_n(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TGB2510S.cbxListKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_delete then
        cbxList.ItemIndex := -1;
end;

procedure TGB2510S.mskYMEnter(Sender: TObject);
begin
    mskYM.SelStart := 7;
end;

procedure TGB2510S.mskYMKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_Return then
        prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
    else if key = vk_Up then
        spbt_YMUpClick(Sender)
    else if key = vk_Down then
        spbt_YMDownClick(Sender);
end;

procedure TGB2510S.rg_JobtypeClick(Sender: TObject);
begin
   {직종이 바뀌면 목록상자 초기화}
    if CDSet_List.Active = True then
        if rg_Jobtype1.ItemIndex <> (StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) - 1) then
        begin
            prPayList_n(0, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);        
            cbxList.ItemIndex := -1;
        end;

end;

procedure TGB2510S.spbt_YMDownClick(Sender: TObject);
begin
    if ActiveControl.Name <> mskYM.Name then
        mskYM.SetFocus;
    prDateUpDn_n(-1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
end;

procedure TGB2510S.spbt_YMUpClick(Sender: TObject);
begin
    if ActiveControl.Name <> mskYM.Name then
        mskYM.SetFocus;
    prDateUpDn_n(1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
end;

procedure TGB2510S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
    if CDSet_List.Active = True then
        if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value then
            cbxList.ItemIndex := -1;
end;

procedure TGB2510S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_delete then
        dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2510S.dblcbx_PycdClick(Sender: TObject);
begin
    if CDSet_List.Active = True then
        if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value then
            cbxList.ItemIndex := -1;
end;

procedure TGB2510S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
    Shift: TShiftState);
begin
    if Key = vk_delete then
        dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2510S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
    if GBDMS.CDSet_Py_Kind.Active = True then
        GBDMS.CDSet_Py_Kind.Active := False;
    if GBDMS.CDSet101.Active = True then
        GBDMS.CDSet101.Active := False;
end;

procedure TGB2510S.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TGB2510S.spbt_SaveFile1Click(Sender: TObject);
var
    s_job_kind: string;
    i: LongInt;
    iRow, iCol: integer;
    Cnt: Integer;
    sDate, gJobtype: string;
begin
   {조회 일자 받아오기}
//    sDate := fnDateChk(1, mskYM, cbxList, CDSet_List);
    sDate := fnGetDate_n(cbxList);
    if sDate = '' then
        exit;

    s_job_kind := Jobtype1_3Check(rg_Jobtype1.ItemIndex);
    Screen.Cursor := crSQLWait;
    with CDSet1 do
    begin
        try
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.Add('           SELECT                                                     ');
            Sql.Add('                   ID                      ID,                        ');
            Sql.Add('                   NM                      NM,                        ');
            Sql.Add('                   SSN                     SSN,                       ');
            Sql.Add('                   JOBTYPE_CD              JOBTYPE_CD,                ');
            Sql.Add('                   JOBTYPE1_CD             JOBTYPE1_CD,               ');
            Sql.Add('                   POSRK_CD                POSRK_CD,                  ');
            Sql.Add('                   NEW_PYSTEP              NEW_PYSTEP,                ');
            Sql.Add('                   OLD_PYSTEP              OLD_PYSTEP,                ');
            Sql.Add('                   CU_DUTY_CD              CU_DUTY_CD,                ');
            Sql.Add('                   COST_UNT_CD             COST_UNT_CD,               ');
            Sql.Add('                   IN_HOSPI_DT             IN_HOSPI_DT,               ');
            Sql.Add('                   PYBON_CLS               PYBON_CLS,                 ');
            Sql.Add('                   OTH_CLS                 OTH_CLS,                   ');
            Sql.Add('                   SPSE                    SPSE,                      ');
            Sql.Add('                   DTAX_SPRT               DTAX_SPRT,                 ');
            Sql.Add('                   SPRT                    SPRT,                      ');
            Sql.Add('                   SUM(PYMT_HUND)          PYMT_HUND,                 ');
            Sql.Add('                   SUM(PYMT_BON)           PYMT_BON,                  ');
            Sql.Add('                   SUM(DUTY_ALW)           DUTY_ALW,                  ');
            Sql.Add('                   SUM(JOB_ALW)            JOB_ALW,                   ');
            Sql.Add('                   SUM(TRT_ALW)            TRT_ALW,                   ');
            Sql.Add('                   SUM(PRTRT_ALW)          PRTRT_ALW,                 ');
            Sql.Add('                   SUM(TECH_ALW)           TECH_ALW,                  ');
            Sql.Add('                   SUM(MNTR_ALW)           MNTR_ALW,                  ');
            Sql.Add('                   SUM(SPEC_ALW)           SPEC_ALW,                  ');
            Sql.Add('                   SUM(AUDT_ALW)           AUDT_ALW,                  ');
            Sql.Add('                   SUM(SEC_ALW)            SEC_ALW,                   ');
            Sql.Add('                   SUM(LDR_ALW)            LDR_ALW,                   ');
            Sql.Add('                   SUM(FXMN_ALW)           FXMN_ALW,                  ');
            Sql.Add('                   SUM(LTERM_ALW)          LTERM_ALW,                 ');
            Sql.Add('                   SUM(LVSPRT_ALW)         LVSPRT_ALW,                ');
            Sql.Add('                   SUM(MEAL_SPRT_M)        MEAL_SPRT_M,               ');
            Sql.Add('                   SUM(TRAF_SPRT_M)        TRAF_SPRT_M,               ');
            Sql.Add('                   SUM(FAMLY_ALW)          FAMLY_ALW,                 ');
            Sql.Add('                   SUM(DNGR_ALW)           DNGR_ALW,                  ');
            Sql.Add('                   SUM(DWOO_ALW)           DWOO_ALW,                  ');
            Sql.Add('                   SUM(OTH1_ALW)           OTH1_ALW,                  ');
            Sql.Add('                   SUM(OTH2_ALW)           OTH2_ALW,                  ');
            Sql.Add('                   SUM(OTH3_ALW)           OTH3_ALW,                  ');
            Sql.Add('                   SUM(OTH5_ALW)           OTH5_ALW,                  ');
            Sql.Add('                   SUM(BNS_ALW)            BNS_ALW,                   ');
            Sql.Add('                   SUM(SDAY_ALW)           SDAY_ALW,                  ');                        
            Sql.Add('                   SUM(OTHER_PY1)          OTHER_PY1,                 ');
            Sql.Add('       SUM(OTHER_PY2 + BOOK_MAGA)          OTHER_PY2,                 ');
            Sql.Add('                   SUM(TEEN_FEE)           TEEN_FEE,                  ');
            Sql.Add('                   SUM(UNIV_SPRT)          UNIV_SPRT,                 ');
            Sql.Add('                   SUM(PRMT_ALW)           PRMT_ALW,                  ');
            Sql.Add('                   SUM(HOLI_ALW)           HOLI_ALW,                  ');
            Sql.Add('                   SUM(OT_ALW)             OT_ALW,                    ');
            Sql.Add('                   SUM(NGT_ALW)            NGT_ALW,                   ');
            Sql.Add('                   SUM(NNGT_ALW)           NNGT_ALW,                  ');
            Sql.Add('                   SUM(PTM_PTMPY)          PTM_PTMPY,                 ');
            Sql.Add('                   SUM(PTM_OTPY)           PTM_OTPY,                  ');
            Sql.Add('                   SUM(BNS)                BNS,                       ');
            Sql.Add('                   SUM(SPC_BNS)            SPC_BNS,                   ');
            Sql.Add('                   SUM(PTRAIN_MN)          PTRAIN_MN,                 ');
            Sql.Add('                   SUM(ATT_ALW)            ATT_ALW,                   ');
            Sql.Add('                   SUM(INCNTIV)            INCNTIV,                   ');
            Sql.Add('                   SUM(NOREST_ALW)         NOREST_ALW,                ');
            Sql.Add('                   SUM(PY_GATAX)           PY_GATAX,                  ');
            Sql.Add('                   SUM(PY_TAX_D)           PY_TAX_D,                  ');
            Sql.Add('                   SUM(PY_FUND_MN)         PY_FUND_MN,                ');
            Sql.Add('                   SUM(PY_GATAX_C)         PY_GATAX_C,                ');
            Sql.Add('                   SUM(PY_RES_TAX)         PY_RES_TAX,                ');
            Sql.Add('                   SUM(BNS_GATAX)          BNS_GATAX,                 ');
            Sql.Add('                   SUM(BNS_TAX_D)          BNS_TAX_D,                 ');
            Sql.Add('                   SUM(BNS_FUND_MN)        BNS_FUND_MN,               ');
            Sql.Add('                   SUM(BNS_GATAX_C)        BNS_GATAX_C,               ');
            Sql.Add('                   SUM(BNS_RES_TAX)        BNS_RES_TAX,               ');
            Sql.Add('                   SUM(JAEH_SVG)           JAEH_SVG,                  ');
            Sql.Add('                   SUM(WKER_SVG)           WKER_SVG,                  ');
            Sql.Add('                   SUM(RURAL_TAX)          RURAL_TAX,                 ');
            Sql.Add('                   SUM(EXEMPT)             EXEMPT,                    ');
            Sql.Add('                   SUM(TEACH_MN)           TEACH_MN,                  ');
            Sql.Add('                   SUM(TEACH_LND)          TEACH_LND,                 ');
            Sql.Add('                   SUM(NPEN_MONY)          NPEN_MONY,                 ');
            Sql.Add('                   SUM(NPEN_DCSN)          NPEN_DCSN,                 ');
            Sql.Add('                   SUM(CAREINS_MN)         CAREINS_MN,                ');
            Sql.Add('                   SUM(VILBNK_RPY)         VILBNK_RPY,                ');
            Sql.Add('                   SUM(UNFEE_DED)          UNFEE_DED,                 ');
            Sql.Add('                   SUM(DON_DED)            DON_DED,                   ');
            Sql.Add('                   SUM(LFUND_DED)          LFUND_DED,                 ');
            Sql.Add('                   SUM(ASCN_DED)           ASCN_DED,                  ');
            Sql.Add('                   SUM(HAMSU_DED)          HAMSU_DED,                 ');
            Sql.Add('                   SUM(PARKI_DED)          PARKI_DED,                 ');
            Sql.Add('                   SUM(BNKLN_DED)          BNKLN_DED,                 ');
            Sql.Add('                   SUM(DONAT_MONY)         DONAT_MONY,                ');
            Sql.Add('                   SUM(OTH_TENNIS)         OTH_TENNIS,                ');
            Sql.Add('                   SUM(OTH_DR)             OTH_DR,                    ');
            Sql.Add('                   SUM(OTH_INLAB)          OTH_INLAB,                 ');
            Sql.Add('                   SUM(OTH_D_MN1)          OTH_D_MN1,                 ');
            Sql.Add('                   SUM(OTH_D_MN2)          OTH_D_MN2,                 ');
            Sql.Add('                   SUM(DEPOSIT)            DEPOSIT,                   ');
            Sql.Add('                   SUM(BOOK_MAGA)          BOOK_MAGA,                 ');
            Sql.Add('                   SUM(EMP_INS)            EMP_INS,                   ');
            Sql.Add('                   SUM(INDI_INS)           INDI_INS,                  ');
            Sql.Add('                   SUM(D_MONY_SUM)         D_MONY_SUM,                ');
            Sql.Add('                   SUM(PY_T_SUM)           PY_T_SUM,                  ');
            Sql.Add('                   SUM(NETINCOM)           NETINCOM,                  ');
            Sql.Add('                   SUM(CREDIT_FS)          CREDIT_FS,                 ');
            Sql.Add('                   SUM(ONWTCH_MN)          ONWTCH_MN,                 ');
            Sql.Add('                   SUM(TVAC_BON)           TVAC_BON,                  ');
            Sql.Add('                   SUM(STVAC_BON)          STVAC_BON,                 ');
            Sql.Add('                   SUM(RSRCH_ALW)          RSRCH_ALW,                 ');
            Sql.Add('                   SUM(NT_TEACH_S)         NT_TEACH_S,                ');
            Sql.Add('                   SUM(FX_EDU_S)           FX_EDU_S,                  ');
            Sql.Add('                   SUM(TEXT_RSRCH)         TEXT_RSRCH,                ');
            Sql.Add('                   SUM(PROF_RSRCH)         PROF_RSRCH,                ');
            Sql.Add('                   SUM(PROF_DENBN)         PROF_DENBN,                ');
            Sql.Add('                   SUM(TVAC_WKALW)         TVAC_WKALW,                ');
            Sql.Add('                   SUM(SP_C_ALW)           SP_C_ALW,                  ');
            Sql.Add('                   SUM(SP_P_ALW)           SP_P_ALW,                  ');
            Sql.Add('                   SUM(SP_E_ALW)           SP_E_ALW,                  ');
            Sql.Add('                   SUM(COO_TRT_ALW)        COO_TRT_ALW,               ');
            Sql.Add('                   SUM(UNFEE_MN)           UNFEE_MN,                  ');
            Sql.Add('                   SUM(RETCOM_ALW)         RETCOM_ALW,                ');
            Sql.Add('                   SUM(RETCOM_D_MN)        RETCOM_D_MN,               ');
            Sql.Add('                   SUM(SPARE_1)            SPARE_1,                   ');
            Sql.Add('                   SUM(SPARE_2)            SPARE_2,                   ');
            Sql.Add('                   SUM(NORMAL_SAL)         NORMAL_SAL                 ');
            Sql.Add('           FROM GBMOSALT                                              ');
            //Sql.Add('           FROM GBMOSALT                                              ');
            Sql.Add('           WHERE 1   =    1                                           ');
            if Trim(sDate) <> '' then
                Sql.Add('             AND   PY_DT       LIKE ' + '''' + Trim(sDate) + ''' || ''%''  ');
            if Trim(dblcbx_Pycd.Text) <> '' then
                Sql.Add('             AND   PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) +
                    ''',PY_CD)                ');
            if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                Sql.Add('             AND   HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) +
                    ''',HOSPI_CLS)        ');
            if Trim(s_job_kind) <> '' then
                Sql.Add('             AND   JOBTYPE1_CD = ISNULL(' + '''' + Trim(s_job_kind) + ''',JOBTYPE1_CD)    ');
            //Sql.Add('             AND   PY_T_SUM <> 0 ');
            Sql.Add('             AND (ISNULL(PY_T_SUM,0) + ISNULL(ONWTCH_MN,0) + ISNULL(RETCOM_D_MN,0) + ISNULL(RETCOM_ALW,0)) <> 0   ');
            Sql.Add('           GROUP BY ID,                                                ');
            Sql.Add('                    NM,                        ');
            Sql.Add('                    SSN,                       ');
            Sql.Add('                    JOBTYPE_CD,                ');
            Sql.Add('                    JOBTYPE1_CD,               ');
            Sql.Add('                    POSRK_CD,                  ');
            Sql.Add('                    NEW_PYSTEP,                ');
            Sql.Add('                    OLD_PYSTEP,                ');
            Sql.Add('                    CU_DUTY_CD,                ');
            Sql.Add('                    COST_UNT_CD,               ');
            Sql.Add('                    IN_HOSPI_DT,               ');
            Sql.Add('                    PYBON_CLS,                 ');
            Sql.Add('                    OTH_CLS,                   ');
            Sql.Add('                    SPSE,                      ');
            Sql.Add('                    DTAX_SPRT,                 ');
            Sql.Add('                    SPRT                      ');

            if Index_String <> '' then
                Sql.Add('   ORDER BY ' + Index_String);
            Sql.EndUpdate;
            Memo1.Text := '';
            Memo1.Text := Sql.Text;
            Open;
        finally
            Screen.Cursor := crArrow;
        end;
    end;
    if CDSet1.RecordCount < 1 then
    begin
        ShowMessage('자료가 없습니다.');
        Screen.Cursor := crArrow;
        Exit;
    end;

    AdvExcel1.Connect;
    if not AdvExcel1.Connected then
    begin
        MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
        Exit;
    end;

    try
        Screen.Cursor := crHourGlass;
        Application.ProcessMessages;

        AdvExcel1.StartTable;

        with CDSet1 do
        begin
            if Active = False then
                exit;
            iRow := 1;
            for iCol := 0 to FieldCount - 1 do
            begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                if (Fields[iCol].tag = 1) then
                begin
               // Title
                    AdvExcel1.PutStrAt(iRow, Cnt+2, Fields[iCol].DisplayLabel);
                    Inc(Cnt);
                end;
            end;
            iRow := 2;

            First;
            while not EOF do
            begin
                Cnt := 1;
                for iCol := 0 to FieldCount - 1 do
                begin
                    if (Fields[iCol].tag <> 1) then
                    begin
                        Continue;
                    end;

                    if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                        AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                    else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                        AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString,7, 7))
                    else
                        AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                    Inc(Cnt);

                end;
                Next;
                iRow := iRow + 1; //다음 row로 이동
            end;

        end;
    finally
        AdvExcel1.EndTable;
        AdvExcel1.Disconnect;
        Screen.Cursor := crDefault;
    end;
end;

end.

