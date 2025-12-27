unit gbs_p_ja_11;
{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 소급계산처리 차액계산_급여반영                      |
|    3. PROGRAM    명  : 소급 계산                                           |
|    4. PROGRAM    ID  : gbs_p_02.pc                                         |
|    5. 작   성    일  : 1999.04.27              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gba_p_01.def                             |
*****************************************************************************}

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

function gbs_calc11_proc(ipay_dt: string;
                         iFpay_dt: string;
                         iEpay_dt: string;
                         ipay_cd: string;
                         ijobtype1_cd: string;
                         iCalc_ID: string;
                         iid_wk: string;
                         Memo1: TMemo): Integer;

procedure Field_String_List_Setting;

function Modal_Calc_sasoct(Memo1: TMemo): Integer;

function Delete_Calc_Pro: Integer;

var
    Pay_Field_HName_List: TStringList;
    Pay_Field_GS_Cls_List: TStringList;
    Pay_Field_EName_List: TStringList;

implementation

uses comfunc, pay, GBSASOCT, GBSALBCT, GBMOSALT, GB9970T;

function gbs_calc11_proc(
    ipay_dt: string;
    iFpay_dt: string;
    iEpay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    iCalc_ID: string;
    iid_wk: string;
    Memo1: TMemo): Integer;
var
  i, count: Integer;
  wRc: Integer;
begin
   try
      Result       := 0;
      PAY_DT       := '';
      apay_dt      := '';
      epay_dt      := '';
      apay_cd      := '';
      ajobtype1_cd := '';
      aid_calc     := '';
      aid_wk       := '';

      PAY_DT       := ipay_dt;
      apay_dt      := iFpay_dt;
      epay_dt      := iEpay_dt;
      apay_cd      := ipay_cd;
      ajobtype1_cd := ijobtype1_cd;
      aid_wk       := iid_wk;
      aid_calc     := iCalc_ID;

      Pay_Field_HName_List  := TStringList.Create;
      Pay_Field_GS_Cls_List := TStringList.Create;
      Pay_Field_EName_List  := TStringList.Create;

      Field_String_List_Setting;

      Delete_Calc_Pro;

      wRc := Modal_Calc_sasoct(Memo1);

   finally
      Pay_Field_HName_List.Free;
      Pay_Field_GS_Cls_List.Free;
      Pay_Field_EName_List.Free;
   end;
   Result := wRc;
end;

procedure Field_String_List_Setting;
begin
    Pay_Field_HName_List.Add('본봉100%');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PYMT_HUND');
    Pay_Field_HName_List.Add('본봉');             Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PYMT_BON');
    Pay_Field_HName_List.Add('상여금');           Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('BNS');
    Pay_Field_HName_List.Add('특별상여금');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('SPC_BNS');
    Pay_Field_HName_List.Add('가계지원비');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PTRAIN_MN');
    Pay_Field_HName_List.Add('효도휴가비');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('TVAC_BON');

    Pay_Field_HName_List.Add('여름휴가비');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('STVAC_BON');

    Pay_Field_HName_List.Add('대민업무지원비');   Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH1_ALW');

    Pay_Field_HName_List.Add('기타');             Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH4_ALW');
    Pay_Field_HName_List.Add('장애인진료수당');   Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH5_ALW');
    Pay_Field_HName_List.Add('상여수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('BNS_ALW');

    Pay_Field_HName_List.Add('업무보조비');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PRMT_ALW');
    Pay_Field_HName_List.Add('직책수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('DUTY_ALW');
    Pay_Field_HName_List.Add('장기근속수당');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('LTERM_ALW');
    Pay_Field_HName_List.Add('가계보조수당');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('LVSPRT_ALW');
    Pay_Field_HName_List.Add('기술수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('TECH_ALW');
    Pay_Field_HName_List.Add('별정수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('SPEC_ALW');
    Pay_Field_HName_List.Add('위험수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('DNGR_ALW');
    Pay_Field_HName_List.Add('가족수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('FAMLY_ALW');
    Pay_Field_HName_List.Add('출납수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('MNTR_ALW');
    Pay_Field_HName_List.Add('급식보조비');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('MEAL_SPRT_M');
    Pay_Field_HName_List.Add('교통보조비');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('TRAF_SPRT_M');
    Pay_Field_HName_List.Add('중고학자금');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('TEEN_FEE');
    Pay_Field_HName_List.Add('대학학비보조');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('UNIV_SPRT');
    Pay_Field_HName_List.Add('비서수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('SEC_ALW');
    Pay_Field_HName_List.Add('대우수당');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('DWOO_ALW');
    Pay_Field_HName_List.Add('감사수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('AUDT_ALW');
    Pay_Field_HName_List.Add('휴일근무수당');     Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('HOLI_ALW');
    Pay_Field_HName_List.Add('시간외수당');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('OT_ALW');
    Pay_Field_HName_List.Add('야간근무수당');     Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('NGT_ALW');
    Pay_Field_HName_List.Add('통상야근수당');     Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('NNGT_ALW');
    Pay_Field_HName_List.Add('야간가산금');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('COO_TRT_ALW');
    Pay_Field_HName_List.Add('명절근무수당');     Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('TVAC_WKALW');
    Pay_Field_HName_List.Add('당직비');           Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('ONWTCH_MN');
    Pay_Field_HName_List.Add('감정수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTHER_PY1');
    Pay_Field_HName_List.Add('직무수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('JOB_ALW');
    Pay_Field_HName_List.Add('진료수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('TRT_ALW');
    Pay_Field_HName_List.Add('선택진료수당');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PRTRT_ALW');
    Pay_Field_HName_List.Add('교수직연구비');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PROF_RSRCH');
    Pay_Field_HName_List.Add('연구보조비');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('RSRCH_ALW');
    Pay_Field_HName_List.Add('국고교원보조');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('NT_TEACH_S');
    Pay_Field_HName_List.Add('교수직치과성과급'); Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PROF_DENBN');
    Pay_Field_HName_List.Add('차액보전금');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH_DR');
    Pay_Field_HName_List.Add('보건수당');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH2_ALW');
    Pay_Field_HName_List.Add('생휴공제');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH_D_MN2');

    Pay_Field_HName_List.Add('단시간시간급');     Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PTM_PTMPY');
    Pay_Field_HName_List.Add('단시간(30분)급');   Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PTM_PMMPY');

    Pay_Field_HName_List.Add('단시간ＯＴ수당');   Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PTM_OTPY');
    Pay_Field_HName_List.Add('기타지급');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTHER_PY2');
    Pay_Field_HName_List.Add('연차보전수당');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('NPEN_DCSN');
    Pay_Field_HName_List.Add('연월차수당');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('NOREST_ALW');
    Pay_Field_HName_List.Add('통상임금');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('NORMAL_SAL');
    Pay_Field_HName_List.Add('급여총액');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PY_T_SUM');
    Pay_Field_HName_List.Add('급여갑근세');       Pay_Field_GS_Cls_List.Add(''); Pay_Field_EName_List.Add('PY_GATAX_C');
    Pay_Field_HName_List.Add('상여갑근세');       Pay_Field_GS_Cls_List.Add(''); Pay_Field_EName_List.Add('BNS_GATAX_C');
    Pay_Field_HName_List.Add('급여주민세');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PY_RES_TAX');
    Pay_Field_HName_List.Add('상여주민세');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('BNS_RES_TAX');
    Pay_Field_HName_List.Add('건강보험료');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('CAREINS_MN');
    Pay_Field_HName_List.Add('국민연금');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('NPEN_MONY');
    Pay_Field_HName_List.Add('고용보험');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('EMP_INS');
    Pay_Field_HName_List.Add('교원공제금');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('TEACH_MN');
    Pay_Field_HName_List.Add('교원공제대출');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('TEACH_LND');
    Pay_Field_HName_List.Add('마을금고상환');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('VILBNK_RPY');
    Pay_Field_HName_List.Add('노조회비');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('UNFEE_DED');
    Pay_Field_HName_List.Add('주차요금');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PARKI_DED');
    Pay_Field_HName_List.Add('정산예치금');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('DEPOSIT');
    Pay_Field_HName_List.Add('채권가압류');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('CREDIT_FS');
    Pay_Field_HName_List.Add('함수회비');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('HAMSU_DED');
    Pay_Field_HName_List.Add('상조회비');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH_INLAB');
    Pay_Field_HName_List.Add('의치과회비');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH_TENNIS');
    Pay_Field_HName_List.Add('기타공제1');        Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('OTH_D_MN1');
    Pay_Field_HName_List.Add('농어촌특별세');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('RURAL_TAX');
    Pay_Field_HName_List.Add('비과세');           Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('EXEMPT');
    Pay_Field_HName_List.Add('공제액계');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('D_MONY_SUM');
    Pay_Field_HName_List.Add('실수령액');         Pay_Field_GS_Cls_List.Add('N'); Pay_Field_EName_List.Add('NETINCOM');
    Pay_Field_HName_List.Add('반장수당');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('LDR_ALW');
    Pay_Field_HName_List.Add('정액수당');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('FXMN_ALW');
    Pay_Field_HName_List.Add('기타수당');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('OTH3_ALW');
    Pay_Field_HName_List.Add('정근수당');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('ATT_ALW');
    Pay_Field_HName_List.Add('성과급');           Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('INCNTIV');
    Pay_Field_HName_List.Add('급여세액공제');     Pay_Field_GS_Cls_List.Add(''); Pay_Field_EName_List.Add('PY_TAX_D');
    Pay_Field_HName_List.Add('급여기금출연금');   Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PY_FUND_MN');
    Pay_Field_HName_List.Add('갑근세징수액');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('PY_GATAX');
    Pay_Field_HName_List.Add('상여세액공제');     Pay_Field_GS_Cls_List.Add(''); Pay_Field_EName_List.Add('BNS_TAX_D');
    Pay_Field_HName_List.Add('상여기금출연');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('BNS_FUND_MN');
    Pay_Field_HName_List.Add('상여갑근세징수');   Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('BNS_GATAX');
    Pay_Field_HName_List.Add('재형저축');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('JAEH_SVG');
    Pay_Field_HName_List.Add('근로자장기저축');   Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('WKER_SVG');
    Pay_Field_HName_List.Add('기숙사비');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('DON_DED');
    Pay_Field_HName_List.Add('장기발전기금');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('LFUND_DED');
    Pay_Field_HName_List.Add('간호협회비');       Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('ASCN_DED');
    Pay_Field_HName_List.Add('은행대출상환');     Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('BNKLN_DED');
    Pay_Field_HName_List.Add('기부금');           Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('DONAT_MONY');
    Pay_Field_HName_List.Add('산재보험');         Pay_Field_GS_Cls_List.Add('G'); Pay_Field_EName_List.Add('INDI_INS');
    Pay_Field_HName_List.Add('별정직책수당');     Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('SP_C_ALW');
    Pay_Field_HName_List.Add('별정업무보조수당'); Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('SP_P_ALW');
    Pay_Field_HName_List.Add('별정전문직수당');   Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('SP_E_ALW');
    Pay_Field_HName_List.Add('보험정산');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('CON_TRT_ALW');
    Pay_Field_HName_List.Add('정액교육지원비');   Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('FX_EDU_S');
    Pay_Field_HName_List.Add('교재연구비');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('TEXT_RSRCH');
    Pay_Field_HName_List.Add('보육수당');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('HEALTH_ALW');

    Pay_Field_HName_List.Add('의료보험');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('SPARE_2');
    Pay_Field_HName_List.Add('장기요양보험');     Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('SPARE_1');

    Pay_Field_HName_List.Add('갑근세');           Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PY_GATAX');
    Pay_Field_HName_List.Add('갑근세');           Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PY_GATAX_C');
    Pay_Field_HName_List.Add('주민세');           Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('PY_RES_TAX');
    Pay_Field_HName_List.Add('고용보험');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('EMP_INS');
    Pay_Field_HName_List.Add('D_MONY_SUM');       Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('D_MONY_SUM');
    Pay_Field_HName_List.Add('NETINCOM');         Pay_Field_GS_Cls_List.Add('S'); Pay_Field_EName_List.Add('NETINCOM');
end;


function Delete_Calc_Pro;
var
  wADOQuery: TADOQuery;
  iResult: Integer;
begin
   try
      iResult := 1;
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GBDMS.ADOConnection1;
      with wADOQuery do
      begin
         Sql.Clear;
         Sql.Add('  DELETE FROM GBMOSALT                                               ');
         Sql.Add('   WHERE PY_DT LIKE ' + '''' + Trim(PAY_DT) + '%''                   ');
         Sql.Add('     AND PY_CD = ''3''                                               '); //소급분
            //Sql.Add('    AND  PY_CD = ' + '''' + Trim(apay_cd) + '''    ');
         Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(ajobtype1_cd) + '''           ');
         Sql.Add('     AND ISNULL(RTRIM(END_CLS),''N'') <> ''Y''                       ');
         Sql.Add('     AND COST_UNT_CD != ''BOH''                                      ');
         if Trim(aid_calc) <> '' then
             Sql.Add('     AND  ID  =  ISNULL( ' + '''' + Trim(aid_calc) + ''', ID )   ');
         ExecSql;
      end;
   finally
      wADOQuery.Close;
      wADOQuery.Free;
   end;
   Result := iResult;
end;

function Modal_Calc_sasoct(Memo1: TMemo): Integer;
var
  wADOQuery: TADOQuery;
  nCnt, iResult: Integer;
  sString: string;
begin
   iResult := 1;
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
          Sql.Clear;
          Sql.Add('  SELECT  /*+ rule */   ');
          Sql.ADD('           ''' + TRIM(PAY_DT) + '''       PY_DT          ');
          Sql.ADD('        ,  ''3''              PY_CD                      ');
          Sql.ADD('        ,  ''1''              HOSPI_CLS                  ');
          Sql.Add('        ,  A.ID               ID                         ');
          Sql.ADD('        ,  ''N''              END_CLS                    ');
          Sql.ADD('        ,  A.JOBTYPE_CD       JOBTYPE_CD                 ');
          Sql.ADD('        ,  A.NM               NM                         ');
          Sql.ADD('        ,  A.SSN              SSN                        ');
          Sql.ADD('        ,  A.JOBTYPE1_CD      JOBTYPE1_CD                ');
          Sql.ADD('        ,  A.POSRK_CD         POSRK_CD                   ');
          Sql.ADD('        ,  A.NEW_PYSTEP       NEW_PYSTEP                 ');
          Sql.ADD('        ,  A.OLD_PYSTEP       OLD_PYSTEP                 ');
          Sql.ADD('        ,  A.CU_DUTY_CD       CU_DUTY_CD                 ');
          Sql.ADD('        ,  A.COST_UNT_CD      COST_UNT_CD                ');
          Sql.ADD('        ,  A.PYSTEP_DT        PYSTEP_DT                  ');
          Sql.ADD('        ,  A.IN_HOSPI_DT      IN_HOSPI_DT                ');
          Sql.ADD('        ,  A.ENTR_CLS_CD      ENTR_CLS_CD                ');
          Sql.ADD('        ,  A.OLD_ID           OLD_ID                     ');
          Sql.ADD('        ,  A.RINSU_CP         RINSU_CP                   ');
          Sql.ADD('        ,  A.RINSU_NO         RINSU_NO                   ');
          Sql.ADD('        ,  A.RET_PEN_CP       RET_PEN_CP                 ');
          Sql.ADD('        ,  A.RET_PEN_NO       RET_PEN_NO                 ');
          Sql.ADD('        ,  A.PYBON_CLS        PYBON_CLS                  ');
          Sql.ADD('        ,  A.OTH_CLS          OTH_CLS                    ');
          Sql.ADD('        ,  A.SPSE             SPSE                       ');
          Sql.ADD('        ,  A.DTAX_SPRT        DTAX_SPRT                  ');
          Sql.ADD('        ,  A.SPRT             SPRT                       ');
          Sql.ADD('        ,  A.ROLD_SPRT        ROLD_SPRT                  ');
          Sql.ADD('        ,  A.CRIPPLE          CRIPPLE                    ');
          Sql.ADD('        ,  A.F_HUSEH          F_HUSEH                    ');
          Sql.ADD('        ,  A.NO_HOUSE         NO_HOUSE                   ');
             //Sql.ADD('  ,  A.DINCM_D          DINCM_D        ');
//          Sql.ADD('        ,  A.SPARE_1          SPARE_1                    ');
//          Sql.ADD('        ,  A.SPARE_2          SPARE_2                    ');
          Sql.ADD('        ,  A.DUTY_ALWCD       DUTY_ALWCD                 ');
          Sql.ADD('        ,  A.TECH_ALWCD       TECH_ALWCD                 ');
          Sql.ADD('        ,  A.MNTR_ALWCD       MNTR_ALWCD                 ');
          Sql.ADD('        ,  A.SPEC_ALWCD       SPEC_ALWCD                 ');
          Sql.ADD('        ,  A.SP_C_ALWCD       SP_C_ALWCD                 ');
          Sql.ADD('        ,  A.SP_P_ALWCD       SP_P_ALWCD                 ');
          Sql.ADD('        ,  A.SP_E_ALWCD       SP_E_ALWCD                 ');
          Sql.ADD('        ,  A.AUDT_ALWCD       AUDT_ALWCD                 ');
          Sql.ADD('        ,  A.SEC_ALWCD        SEC_ALWCD                  ');
          Sql.ADD('        ,  A.LDR_ALWCD        LDR_ALWCD                  ');
          Sql.ADD('        ,  A.FXMN_ALWCD       FXMN_ALWCD                 ');
          Sql.ADD('        ,  A.DNGR_ALWCD       DNGR_ALWCD                 ');
          Sql.ADD('        ,  A.DWOO_ALWCD       DWOO_ALWCD                 ');
          Sql.ADD('        ,  A.PRMT_ALWCD       PRMT_ALWCD                 ');
          Sql.ADD('        ,  A.OTH1_ALWCD       OTH1_ALWCD                 ');
          Sql.ADD('        ,  A.OTH2_ALWCD       OTH2_ALWCD                 ');
          Sql.ADD('        ,  A.OTH3_ALWCD       OTH3_ALWCD                 ');
          Sql.ADD('        ,  A.OTH4_ALWCD       OTH4_ALWCD                 ');
          Sql.ADD('        ,  A.OTH5_ALWCD       OTH5_ALWCD                 ');
          Sql.ADD('        ,  A.UNFEE_DEDCD      UNFEE_DEDCD                ');
          Sql.ADD('        ,  A.DON_DEDCD        DON_DEDCD                  ');
          Sql.ADD('        ,  A.LFUND_DEDCD      LFUND_DEDCD                ');
          Sql.ADD('        ,  A.ASCN_DEDCD       ASCN_DEDCD                 ');
          Sql.ADD('        ,  A.HAMSU_DEDCD      HAMSU_DEDCD                ');
          Sql.ADD('        ,  A.PARKI_DEDCD      PARKI_DEDCD                ');
          Sql.ADD('        ,  A.BNKLN_DEDCD      BNKLN_DEDCD                ');
          Sql.ADD('        ,  A.TENI_DEDCD       TENI_DEDCD                 ');
          Sql.ADD('        ,  A.DOCT_DEDCD       DOCT_DEDCD                 ');
          Sql.ADD('        ,  A.IMMI_DEDCD       IMMI_DEDCD                 ');
          Sql.ADD('        ,  A.OTH1_DEDCD       OTH1_DEDCD                 ');
          Sql.ADD('        ,  A.OTH2_DEDCD       OTH2_DEDCD                 ');
          Sql.ADD('        ,  A.OTH3_DEDCD       OTH3_DEDCD                 ');
          Sql.ADD('        ,  A.OTH4_DEDCD       OTH4_DEDCD                 ');
          Sql.ADD('        ,  A.OTH5_DEDCD       OTH5_DEDCD                 ');
          Sql.ADD('        ,  A.MIDDLE_CLS       MIDDLE_CLS                 ');
          Sql.ADD('        ,  A.HIGH_CLS         HIGH_CLS                   ');
          Sql.ADD('        ,  A.UNIV_FEE         UNIV_FEE                   ');
          Sql.ADD('        ,  A.WK_ABS_CLS       WK_ABS_CLS                 ');
          Sql.ADD('        ,  A.WK_CUT_CLS       WK_CUT_CLS                 ');
          Sql.ADD('        ,  A.WK_CUT_FDT       WK_CUT_FDT                 ');
          Sql.ADD('        ,  A.WK_CUT_TDT       WK_CUT_TDT                 ');
          Sql.ADD('        ,  A.WK_SIC_CLS       WK_SIC_CLS                 ');
          Sql.ADD('        ,  A.WK_SIC_FDT       WK_SIC_FDT                 ');
          Sql.ADD('        ,  A.WK_SIC_TDT       WK_SIC_TDT                 ');
          Sql.ADD('        ,  A.WK_SUS_CLS       WK_SUS_CLS                 ');
          Sql.ADD('        ,  A.WK_SUS_FDT       WK_SUS_FDT                 ');
          Sql.ADD('        ,  A.WK_SUS_TDT       WK_SUS_TDT                 ');
          Sql.ADD('        ,  A.WK_EDU_CLS       WK_EDU_CLS                 ');
          Sql.ADD('        ,  A.WK_EDU_FDT       WK_EDU_FDT                 ');
          Sql.ADD('        ,  A.WK_EDU_TDT       WK_EDU_TDT                 ');
          Sql.ADD('        ,  A.WK_PA_CLS        WK_PA_CLS                  ');
          Sql.ADD('        ,  A.WK_PA_FDT        WK_PA_FDT                  ');
          Sql.ADD('        ,  A.WK_PA_TDT        WK_PA_TDT                  ');
          Sql.ADD('        ,  A.PA_PL_CLS        PA_PL_CLS                  ');
          Sql.ADD('        ,  A.WK_SSP_CLS       WK_SSP_CLS                 ');
          Sql.ADD('        ,  A.WK_SSP_FDT       WK_SSP_FDT                 ');
          Sql.ADD('        ,  A.WK_SSP_TDT       WK_SSP_TDT                 ');
          Sql.ADD('        ,  A.WK_OTH1          WK_OTH1                    ');
          Sql.ADD('        ,  A.WK_OTH1_FDT      WK_OTH1_FDT                ');
          Sql.ADD('        ,  A.WK_OTH1_TDT      WK_OTH1_TDT                ');
          Sql.ADD('        ,  A.WK_OTH2          WK_OTH2                    ');
          Sql.ADD('        ,  A.WK_OTH3          WK_OTH3                    ');
          Sql.ADD('        ,  A.OT_HOL_WK        OT_HOL_WK                  ');

          Sql.ADD('        ,  A.OT_HOL_TM        OT_HOL_TM                  ');

          Sql.ADD('        ,  A.OT_OVR_TM        OT_OVR_TM                  ');
          Sql.ADD('        ,  A.OT_NGT_TM        OT_NGT_TM                  ');
          Sql.ADD('        ,  A.OT_NORMAL        OT_NORMAL                  ');
          Sql.ADD('        ,  A.OT_PTM_WTM       OT_PTM_WTM                 ');
          Sql.ADD('        ,  A.OT_PTM_OTM       OT_PTM_OTM                 ');
          Sql.ADD('        ,  A.OT_TM1           OT_TM1                     ');
          Sql.ADD('        ,  A.OT_TM2           OT_TM2                     ');
          Sql.ADD('        ,  A.OT_TM3           OT_TM3                     ');
          Sql.ADD('        ,  A.OT_TM4           OT_TM4                     ');
          Sql.ADD('        ,  A.ABS_DAYS         ABS_DAYS                   ');

          Sql.ADD('        ,  A.UNPAY_DAYS       UNPAY_DAYS                 ');
          Sql.ADD('        ,  A.RETRO_DAYS       RETRO_DAYS                 ');
          Sql.ADD('        ,  A.D_LZAY_DAYS      D_LZAY_DAYS                 ');

          Sql.ADD('        ,  A.CAREINS_NO       CAREINS_NO                 '); //      의료보험증번호          //
          Sql.ADD('        ,  A.PY_BNK_CD1       PY_BNK_CD1                 '); //      지급은행코드1           //
          Sql.ADD('        ,  A.PY_BOOK_1        PY_BOOK_1                  '); //      급여이체통장번호1       //
          Sql.ADD('        ,  A.PY_BNK_CD2       PY_BNK_CD2                 '); //      지급은행코드2           //
          Sql.ADD('        ,  A.PY_BOOK_2        PY_BOOK_2                  '); //      급여이체통장번호2       //

          for nCnt := 0 to Pay_Field_EName_List.Count - 1 do
          begin
              sString := '';
                  //if Pay_Field_GS_Cls_List.Strings[nCnt] = 'S' then
              begin
                  sString := ' ,  SUM(C.' + Trim(Pay_Field_EName_List.Strings[nCnt]) + ')  AS ' + Trim(Pay_Field_EName_List.Strings[nCnt]) + ' ';
                  Sql.Add(sString);
              end;
          end;
          Sql.Add('    FROM  GBSALBCT A ,GBCAMOSALT C                                       ');
          Sql.Add('   WHERE  A.ID  =  C.ID                                                  ');
          Sql.Add('     AND  A.JOBTYPE1_CD = ' + '''' + Trim(ajobtype1_cd) + '''            ');
          Sql.Add('     AND  A.COST_UNT_CD != ''BOH''                                       ');
          if Trim(aid_calc) <> '' then
              Sql.Add('     AND  A.ID  =  ISNULL( ' + '''' + Trim(aid_calc) + ''', A.ID )   ');
          Sql.Add('     AND  (C.PY_DT > ' + '''' + Trim(apay_dt) + ''' AND C.PY_DT < ' + '''' + Trim(epay_dt) + ''')    ');
          Sql.Add('     AND  A.ID  =  C.ID                                                  ');
          Sql.Add('     AND  RTRIM(LTRIM(RET_DT)) IS NULL                                   ');
          Sql.Add('   GROUP BY A.ID                                                         ');
          Memo1.Text := Sql.Text;
          Open;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
                //ShowMessage('cursor PAYMAS error' + #13#10 + '[' + E.Message + ']');
            iResult := -1;
         end;
      end;
      First;
      while not Eof do
      begin
             //* 급여계산에 사용되는 변수를 모두지운다. */
          clear_all_variables();
          PAY_DT           := FieldByName('PY_DT').AsString;        //*P     개인번호                */
          PAY_CD           := FieldByName('PY_CD').AsString;        //*P     개인번호                */
          tsa_ID           := FieldByName('ID').AsString;           //*P     개인번호                */
          tsa_JOBTYPE_CD   := FieldByName('JOBTYPE_CD').AsString;   //*      직종코드                */
          tsa_NM           := FieldByName('NM').AsString;           //*      성명                    */
          tsa_SSN          := FieldByName('SSN').AsString;          //*      주민등록번호            */
          tsa_JOBTYPE1_CD  := FieldByName('JOBTYPE1_CD').AsString;  //*      직종구분                */
          tsa_POSRK_CD     := FieldByName('POSRK_CD').AsString;     //*      직급코드                */
          tsa_NEW_PYSTEP   := FieldByName('NEW_PYSTEP').AsString;   //*      최신호봉                */
          tsa_OLD_PYSTEP   := FieldByName('OLD_PYSTEP').AsString;   //*      구호봉                  */
          tsa_CU_DUTY_CD   := FieldByName('CU_DUTY_CD').AsString;   //*      현재직책코드            */
          tsa_COST_UNT_CD  := FieldByName('COST_UNT_CD').AsString;  //*      책임회계단위코드        */
          tsa_PYSTEP_DT    := FieldByName('PYSTEP_DT').AsString;    //*      현호봉승급기준일자      */
          tsa_IN_HOSPI_DT  := FieldByName('IN_HOSPI_DT').AsString;  //*      입사일자                */
          tsa_ENTR_CLS_CD  := FieldByName('ENTR_CLS_CD').AsString;  //*      발령구분코드            */
          tsa_OLD_ID       := FieldByName('OLD_ID').AsString;       //*      이전개인번호            */
          tsa_RINSU_CP     := FieldByName('RINSU_CP').AsString;     //*      단체퇴직보험가입회사    */
          tsa_RINSU_NO     := FieldByName('RINSU_NO').AsString;     //*      단체퇴직보험가입번호    */
          tsa_RET_PEN_CP   := FieldByName('RET_PEN_CP').AsString;   //*      퇴직연금가입회사        */
          tsa_RET_PEN_NO   := FieldByName('RET_PEN_NO').AsString;   //*      퇴직연금가입번호        */
          tsa_PYBON_CLS    := FieldByName('PYBON_CLS').AsString;    //*      급상여처리구분          */
          tsa_OTH_CLS      := FieldByName('OTH_CLS').AsString;      //*      기타처리구분            */
          tsa_SPSE         := FieldByName('SPSE').AsString;         //*      배우자                  */
          tsa_DTAX_SPRT    := FieldByName('DTAX_SPRT').AsInteger;   //*      세공제부양가족          */
          tsa_SPRT         := FieldByName('SPRT').AsInteger;        //*      부양가족                */
          tsa_ROLD_SPRT    := FieldByName('ROLD_SPRT').AsInteger;   //*      경로부양                */
          tsa_CRIPPLE      := FieldByName('CRIPPLE').AsInteger;     //*      장애자                  */
          tsa_F_HUSEH      := FieldByName('F_HUSEH').AsString;      //*      여자세대주              */
          tsa_NO_HOUSE     := FieldByName('NO_HOUSE').AsString;     //*      무주택                  */
          tsa_SPARE_1      := FieldByName('SPARE_1').AsInteger;     //*      예비1                   */
          tsa_SPARE_2      := FieldByName('SPARE_2').AsInteger;     //*      예비2                   */
          tsa_DUTY_ALWCD   := FieldByName('DUTY_ALWCD').AsString;   //*      직책수당코드            */
          tsa_TECH_ALWCD   := FieldByName('TECH_ALWCD').AsString;   //*      기술수당코드            */
          tsa_MNTR_ALWCD   := FieldByName('MNTR_ALWCD').AsString;   //*      출납수당코드            */
          tsa_SPEC_ALWCD   := FieldByName('SPEC_ALWCD').AsString;   //*      별정수당코드            */
          tsa_SP_C_ALWCD   := FieldByName('SP_C_ALWCD').AsString;   //*      별정직책수당코드        */
          tsa_SP_P_ALWCD   := FieldByName('SP_P_ALWCD').AsString;   //*      별정업무보조수당코드    */
          tsa_SP_E_ALWCD   := FieldByName('SP_E_ALWCD').AsString;   //*      별정전문직수당코드      */
          tsa_AUDT_ALWCD   := FieldByName('AUDT_ALWCD').AsString;   //*      감사수당코드            */
          tsa_SEC_ALWCD    := FieldByName('SEC_ALWCD').AsString;    //*      비서수당코드            */
          tsa_LDR_ALWCD    := FieldByName('LDR_ALWCD').AsString;    //*      반장수당코드            */
          tsa_FXMN_ALWCD   := FieldByName('FXMN_ALWCD').AsString;   //*      정액수당코드            */
          tsa_DNGR_ALWCD   := FieldByName('DNGR_ALWCD').AsString;   //*      위험수당코드            */
          tsa_DWOO_ALWCD   := FieldByName('DWOO_ALWCD').AsString;   //*      대우수당코드            */
          tsa_PRMT_ALWCD   := FieldByName('PRMT_ALWCD').AsString;   //*      업무보조비코드          */
          tsa_OTH1_ALWCD   := FieldByName('OTH1_ALWCD').AsString;   //*      기타수당코드1           */
          tsa_OTH2_ALWCD   := FieldByName('OTH2_ALWCD').AsString;   //*      기타수당코드2           */
          tsa_OTH3_ALWCD   := FieldByName('OTH3_ALWCD').AsString;   //*      기타수당코드3           */
          tsa_OTH4_ALWCD   := FieldByName('OTH4_ALWCD').AsString;   //*      기타수당코드4           */
          tsa_OTH5_ALWCD   := FieldByName('OTH5_ALWCD').AsString;   //*      기타수당코드5           */
          tsa_UNFEE_DEDCD  := FieldByName('UNFEE_DEDCD').AsString;  //*      노조회비코드            */
          tsa_DON_DEDCD    := FieldByName('DON_DEDCD').AsString;    //*      기숙사비코드            */
          tsa_LFUND_DEDCD  := FieldByName('LFUND_DEDCD').AsString;  //*      장기발전기금코드        */
          tsa_ASCN_DEDCD   := FieldByName('ASCN_DEDCD').AsString;   //*      협회비코드              */
          tsa_HAMSU_DEDCD  := FieldByName('HAMSU_DEDCD').AsString;  //*      함수회비코드            */
          tsa_PARKI_DEDCD  := FieldByName('PARKI_DEDCD').AsString;  //*      주차요금코드            */
          tsa_BNKLN_DEDCD  := FieldByName('BNKLN_DEDCD').AsString;  //*      은행대출금코드          */
          tsa_TENI_DEDCD   := FieldByName('TENI_DEDCD').AsString;   //*      테니스회비코드          */
          tsa_DOCT_DEDCD   := FieldByName('DOCT_DEDCD').AsString;   //*      의국회비코드            */
          tsa_IMMI_DEDCD   := FieldByName('IMMI_DEDCD').AsString;   //*      내과임상공제코드        */
          tsa_OTH1_DEDCD   := FieldByName('OTH1_DEDCD').AsString;   //*      기타공제코드1           */
          tsa_OTH2_DEDCD   := FieldByName('OTH2_DEDCD').AsString;   //*      기타공제코드2           */
          tsa_OTH3_DEDCD   := FieldByName('OTH3_DEDCD').AsString;   //*      기타공제코드3           */
          tsa_OTH4_DEDCD   := FieldByName('OTH4_DEDCD').AsString;   //*      기타공제코드4           */
          tsa_OTH5_DEDCD   := FieldByName('OTH5_DEDCD').AsString;   //*      기타공제코드5           */
          tsa_MIDDLE_CLS   := FieldByName('MIDDLE_CLS').AsString;   //*      중학학자금구분          */
          tsa_HIGH_CLS     := FieldByName('HIGH_CLS').AsString;     //*      고교학자금구분          */
          tsa_UNIV_FEE     := FieldByName('UNIV_FEE').AsInteger;    //*      대학학자금              */
          tsa_WK_ABS_CLS   := FieldByName('WK_ABS_CLS').AsString;   //*      근태예비(의료보험등급)                */
          tsa_WK_CUT_CLS   := FieldByName('WK_CUT_CLS').AsString;   //*      근태감봉구분            */
          tsa_WK_CUT_FDT   := FieldByName('WK_CUT_FDT').AsString;   //*      근태감봉시작일자        */
          tsa_WK_CUT_TDT   := FieldByName('WK_CUT_TDT').AsString;   //*      근태감봉종료일자        */
          tsa_WK_SIC_CLS   := FieldByName('WK_SIC_CLS').AsString;   //*      근태병가구분            */
          tsa_WK_SIC_FDT   := FieldByName('WK_SIC_FDT').AsString;   //*      근태병가시작일자        */
          tsa_WK_SIC_TDT   := FieldByName('WK_SIC_TDT').AsString;   //*      근태병가종료일자        */
          tsa_WK_SUS_CLS   := FieldByName('WK_SUS_CLS').AsString;   //*      근태휴직구분            */
          tsa_WK_SUS_FDT   := FieldByName('WK_SUS_FDT').AsString;   //*      근태휴직시작일자        */
          tsa_WK_SUS_TDT   := FieldByName('WK_SUS_TDT').AsString;   //*      근태휴직종료일자        */
          tsa_WK_EDU_CLS   := FieldByName('WK_EDU_CLS').AsString;   //*      근태연수구분            */
          tsa_WK_EDU_FDT   := FieldByName('WK_EDU_FDT').AsString;   //*      근태연수시작일자        */
          tsa_WK_EDU_TDT   := FieldByName('WK_EDU_TDT').AsString;   //*      근태연수종료일자        */
          tsa_WK_PA_CLS    := FieldByName('WK_PA_CLS').AsString;    //*      근태파견구분            */
          tsa_WK_PA_FDT    := FieldByName('WK_PA_FDT').AsString;    //*      근태파견시작일자        */
          tsa_WK_PA_TDT    := FieldByName('WK_PA_TDT').AsString;    //*      근태파견종료일자        */
          tsa_PA_PL_CLS    := FieldByName('PA_PL_CLS').AsString;    //*      파견지구분              */
          tsa_WK_SSP_CLS   := FieldByName('WK_SSP_CLS').AsString;   //*      근태정직구분            */
          tsa_WK_SSP_FDT   := FieldByName('WK_SSP_FDT').AsString;   //*      근태정직시작일자        */
          tsa_WK_SSP_TDT   := FieldByName('WK_SSP_TDT').AsString;   //*      근태정직종료일자        */
          tsa_WK_OTH1      := FieldByName('WK_OTH1').AsString;      //*      근태기타근태코드1       */
          tsa_WK_OTH1_FDT  := FieldByName('WK_OTH1_FDT').AsString;  //*      근태기타1시작일자       */
          tsa_WK_OTH1_TDT  := FieldByName('WK_OTH1_TDT').AsString;  //*      근태기타1종료일자       */
          tsa_WK_OTH2      := FieldByName('WK_OTH2').AsString;      //*      근태기타근태코드2       */
          tsa_WK_OTH3      := FieldByName('WK_OTH3').AsString;      //*      근태기타근태코드3       */
          tsa_CAREINS_NO   := FieldByName('CAREINS_NO').AsString;   //*      의료보험증번호          */
          tsa_PY_BNK_CD1   := FieldByName('PY_BNK_CD1').AsString;   //*      지급은행코드1           */
          tsa_PY_BOOK_1    := FieldByName('PY_BOOK_1').AsString;    //*      급여이체통장번호1       */
          tsa_PY_BNK_CD2   := FieldByName('PY_BNK_CD2').AsString;   //*      지급은행코드2           */
          tsa_PY_BOOK_2    := FieldByName('PY_BOOK_2').AsString;    //*      급여이체통장번호2       */
          tmo_PYMT_HUND    := FieldByName('PYMT_HUND').AsInteger;
          tmo_PYMT_BON     := FieldByName('PYMT_BON').AsInteger;    //*본봉             PY01-AMT(02)*/
          //tmo_DUTY_ALW := FieldByName('DUTY_ALW').AsInteger;      //*직책수당         PY01-AMT(03)*/
          tmo_JOB_ALW      := FieldByName('JOB_ALW').AsInteger;     //*직무수당         PY01-AMT(04)*/
          tmo_TRT_ALW      := FieldByName('TRT_ALW').AsInteger;     //*진료수당         PY01-AMT(05)*/
          tmo_PRTRT_ALW    := FieldByName('TECH_ALW').AsInteger;    //*지정진료수당     PY01-AMT(06)*/
          tmo_TECH_ALW     := FieldByName('TECH_ALW').AsInteger;    //*기술수당         PY01-AMT(07)*/
          tmo_MNTR_ALW     := FieldByName('MNTR_ALW').AsInteger;    //*출납수당         PY01-AMT(08)*/
          tmo_SPEC_ALW     := FieldByName('SPEC_ALW').AsInteger;    //*별정수당         PY01-AMT(09)*/
          tmo_AUDT_ALW     := FieldByName('AUDT_ALW').AsInteger;    //*감사수당         PY01-AMT(10)*/
          tmo_SEC_ALW      := FieldByName('SEC_ALW').AsInteger;     //*비서수당         PY01-AMT(11)*/
          tmo_LDR_ALW      := FieldByName('LDR_ALW').AsInteger;     //*봉급조정수당         PY01-AMT(12)*/
          tmo_FXMN_ALW     := FieldByName('FXMN_ALW').AsInteger;    //*정액수당         PY01-AMT(13)*/
          tmo_LTERM_ALW    := FieldByName('LTERM_ALW').AsInteger;   //*장기근속수당     PY01-AMT(14)*/
          tmo_LVSPRT_ALW   := FieldByName('LVSPRT_ALW').AsInteger;  //*가계보조수당     PY01-AMT(15)*/
          tmo_MEAL_SPRT_M  := FieldByName('MEAL_SPRT_M').AsInteger; //*급식보조비       PY01-AMT(16)*/
          tmo_TRAF_SPRT_M  := FieldByName('TRAF_SPRT_M').AsInteger; //*교통보조비       PY01-AMT(17)*/
          //tmo_FAMLY_ALW := FieldByName('FAMLY_ALW').AsInteger;    //*가족수당         PY01-AMT(18)*/
          tmo_DNGR_ALW     := FieldByName('DNGR_ALW').AsInteger;    //*위험수당         PY01-AMT(19)*/
          tmo_DWOO_ALW     := FieldByName('DWOO_ALW').AsInteger;    //*대우수당                     */
          tmo_OTH1_ALW     := FieldByName('OTH1_ALW').AsInteger;    //*대민업무지원비        PY01-AMT(20)*/
          tmo_OTH2_ALW     := FieldByName('OTH2_ALW').AsInteger;    //*기타수당2 =>보건수당        PY01-AMT(21)*/
          tmo_OTH3_ALW     := FieldByName('OTH3_ALW').AsInteger;    //*기타수당3        PY01-AMT(22)*/

          tmo_OTH4_ALW     := FieldByName('OTH4_ALW').AsInteger;    //*기타수당3        PY01-AMT(22)*/
          tmo_OTH5_ALW     := FieldByName('OTH5_ALW').AsInteger;    //*장애인진료수당        PY01-AMT(22)*/
          tmo_BNS_ALW      := FieldByName('BNS_ALW').AsInteger;     //*상여수당         PY01-AMT(22)*/
          tmo_OTHER_PY1    := FieldByName('OTHER_PY1').AsInteger;   //*기타지급1        PY01-AMT(23)*/
          tmo_OTHER_PY2    := FieldByName('OTHER_PY2').AsInteger;   //*기타지급2        PY01-AMT(24)*/
          //tmo_TEEN_FEE := FieldByName('TEEN_FEE').AsInteger;      //*중고학자금       PY01-AMT(25)*/
          //tmo_UNIV_SPRT := FieldByName('UNIV_SPRT').AsInteger;    //*대학학비보조     PY01-AMT(26)*/
          tmo_PRMT_ALW     := FieldByName('PRMT_ALW').AsInteger;    //*업무보조비       PY01-AMT(27)*/
          tmo_HOLI_ALW     := FieldByName('HOLI_ALW').AsInteger;    //*휴일근무수당     PY01-AMT(28)*/
          tmo_OT_ALW       := FieldByName('OT_ALW').AsInteger;      //*시간외수당       PY01-AMT(29)*/
          tmo_NGT_ALW      := FieldByName('NGT_ALW').AsInteger;     //*야간근무수당     PY01-AMT(30)*/
          tmo_NNGT_ALW     := FieldByName('NNGT_ALW').AsInteger;    //*통상야근수당     PY01-AMT(31)*/
          tmo_PTM_PTMPY    := FieldByName('PTM_PTMPY').AsInteger;   //*시간제시간급     PY01-AMT(32)*/

          tmo_PTM_PMMPY    := FieldByName('PTM_PMMPY').AsInteger;   //*시간제시간급(30분)     PY01-AMT(32)*/

          tmo_PTM_OTPY     := FieldByName('PTM_OTPY').AsInteger;    //*시간제ＯＴ수당   PY01-AMT(33)*/
          tmo_BNS          := FieldByName('BNS').AsInteger;         //*상여금        PY01-AMT(34)*/
          tmo_SPC_BNS      := FieldByName('SPC_BNS').AsInteger;     //*특별상여금    PY01-AMT(35)*/
          tmo_PTRAIN_MN    := FieldByName('PTRAIN_MN').AsInteger;   //*가계지원비    PY01-AMT(36)*/
          tmo_ATT_ALW      := FieldByName('ATT_ALW').AsInteger;     //*정근수당      PY01-AMT(37)*/
          tmo_INCNTIV      := FieldByName('INCNTIV').AsInteger;     //*성과급        PY01-AMT(38)*/
          tmo_NOREST_ALW   := FieldByName('NOREST_ALW').AsInteger;  //*연월차수당    PY01-AMT(39)*/
          tmo_TVAC_BON     := FieldByName('TVAC_BON').AsInteger;    //*명절휴가비       PY01-AMT(81)*/

          tmo_STVAC_BON    := FieldByName('STVAC_BON').AsInteger;    //*명절휴가비       PY01-AMT(81)*/

          tmo_RSRCH_ALW    := FieldByName('RSRCH_ALW').AsInteger;   //*연구보조비       PY01-AMT(82)*/
          tmo_NT_TEACH_S   := FieldByName('NT_TEACH_S').AsInteger;  //*국고교원보조     PY01-AMT(83)*/
          tmo_FX_EDU_S     := FieldByName('FX_EDU_S').AsInteger;    //*정액교육지원비   PY01-AMT(84)*/
          tmo_TEXT_RSRCH   := FieldByName('TEXT_RSRCH').AsInteger;  //*교재연구비       PY01-AMT(85)*/
          tmo_PROF_RSRCH   := FieldByName('PROF_RSRCH').AsInteger;  //*교수직연구비                 */
          tmo_PROF_DENBN   := FieldByName('PROF_DENBN').AsInteger;  //*교수직치과성과급             */
          tmo_TVAC_WKALW   := FieldByName('TVAC_WKALW').AsInteger;  //*명절근무수당                 */
          tmo_SP_C_ALW     := FieldByName('SP_C_ALW').AsInteger;    //*별정직책수당                 */
          tmo_SP_P_ALW     := FieldByName('SP_P_ALW').AsInteger;    //*별정업무보조수당             */
          tmo_ONWTCH_MN    := FieldByName('ONWTCH_MN').AsInteger;   //*당직비
          tmo_COO_TRT_ALW  := FieldByName('COO_TRT_ALW').AsInteger; //* 야간가산금
          tmo_HEALTH_ALW   := FieldByName('HEALTH_ALW').AsInteger;
          tmo_SP_E_ALW     := FieldByName('SP_E_ALW').AsInteger;
          tmo_OTH_D_MN2    := FieldByName('OTH_D_MN2').AsInteger;   //*별정전문직수당               */
          tmo_PY_GATAX     := FieldByName('PY_GATAX').AsInteger;
          tmo_PY_GATAX_C   := FieldByName('PY_GATAX_C').AsInteger;
          tmo_PY_RES_TAX   := FieldByName('PY_RES_TAX').AsInteger;
          tmo_EMP_INS      := FieldByName('EMP_INS').AsInteger;
          tmo_D_MONY_SUM   := FieldByName('D_MONY_SUM').AsInteger;
          tmo_NETINCOM     := FieldByName('NETINCOM').AsInteger;



           tmo_PY_T_SUM := tmo_PYMT_BON      + //*본봉                  PY01-AMT(02)*/
                           tmo_DUTY_ALW      + //*직책수당              PY01-AMT(03)*/
                           tmo_FAMLY_ALW     + //*가족수당              PY01-AMT(18)*/
                           tmo_OTH5_ALW      + // 장애인진료수당
                           tmo_BNS_ALW       + // 상여수당
                           tmo_TEEN_FEE      + //*중고학자금            PY01-AMT(25)*/
                           tmo_UNIV_SPRT     + //*대학학비보조          PY01-AMT(26)*/
                           tmo_HOLI_ALW      + //*휴일근무수당          PY01-AMT(28)*/
                           tmo_OT_ALW        + //*시간외수당            PY01-AMT(29)*/
                           tmo_PTM_PTMPY     + //*시간제시간급          PY01-AMT(32)*/
                           tmo_PTM_OTPY      + //*시간제ＯＴ수당        PY01-AMT(33)*/
                           tmo_BNS           + //*상여금                PY01-AMT(34)*/
                           tmo_NOREST_ALW    + //*연월차수당            PY01-AMT(39)*/
                           tmo_TVAC_BON      + //*명절휴가비            PY01-AMT(81)*/
                           tmo_STVAC_BON     ; //*여름휴가비            PY01-AMT(81)*/

          tmo_NORMAL_SAL := tmo_PYMT_BON + //* 100%본봉     */
                            tmo_DUTY_ALW + //* 직책수당     */
                            tmo_OTH5_ALW + // 장애인진료수당
                            tmo_BNS_ALW  + // 상여수당
                            tmo_FAMLY_ALW;




{
          tmo_PY_T_SUM := tmo_PYMT_BON     + //*본봉             PY01-AMT(02)*/
                          tmo_DUTY_ALW     + //*직책수당         PY01-AMT(03)*/
                          tmo_JOB_ALW      + //*직무수당         PY01-AMT(04)*/
                          tmo_TRT_ALW      + //*진료수당         PY01-AMT(05)*/
                          tmo_PRTRT_ALW    + //*지정진료수당     PY01-AMT(06)*/
                          tmo_TECH_ALW     + //*기술수당         PY01-AMT(07)*/
                          tmo_MNTR_ALW     + //*출납수당         PY01-AMT(08)*/
                          tmo_SPEC_ALW     + //*별정수당         PY01-AMT(09)*/
                          tmo_AUDT_ALW     + //*감사수당         PY01-AMT(10)*/
                          tmo_SEC_ALW      + //*비서수당         PY01-AMT(11)*/
                          tmo_LDR_ALW      + //*봉급조정수당         PY01-AMT(12)*/
                          tmo_FXMN_ALW     + //*정액수당         PY01-AMT(13)*/
                          tmo_LTERM_ALW    + //*장기근속수당     PY01-AMT(14)*/
                          tmo_LVSPRT_ALW   + //*가계보조수당     PY01-AMT(15)*/
                          tmo_MEAL_SPRT_M  + //*급식보조비       PY01-AMT(16)*/
                          tmo_TRAF_SPRT_M  + //*교통보조비       PY01-AMT(17)*/
                          tmo_FAMLY_ALW    + //*가족수당         PY01-AMT(18)*/
                          tmo_DNGR_ALW     + //*위험수당         PY01-AMT(19)*/
                          tmo_DWOO_ALW     + //*대우수당                     */
                          tmo_OTH1_ALW     + //*대민업무지원비        PY01-AMT(20)*/
                          tmo_OTH2_ALW     + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                          tmo_OTH3_ALW     + //*기타수당3        PY01-AMT(22)*/
                          tmo_OTHER_PY1    + //*기타지급1        PY01-AMT(23)*/
                          tmo_OTHER_PY2    + //*기타지급2        PY01-AMT(24)*/
                          tmo_PRMT_ALW     + //*업무보조비       PY01-AMT(27)*/
                          tmo_HOLI_ALW     + //*휴일근무수당     PY01-AMT(28)*/
                          tmo_OT_ALW       + //*시간외수당       PY01-AMT(29)*/
                          tmo_NGT_ALW      + //*야간근무수당     PY01-AMT(30)*/
                          tmo_NNGT_ALW     + //*통상야근수당     PY01-AMT(31)*/
                          tmo_PTM_PTMPY    + //*시간제시간급     PY01-AMT(32)*/
                          tmo_PTM_OTPY     + //*시간제ＯＴ수당   PY01-AMT(33)*/
                          tmo_BNS          + //*상여금        PY01-AMT(34)*/
                          tmo_SPC_BNS      + //*특별상여금    PY01-AMT(35)*/
                          tmo_PTRAIN_MN    + //*가계지원비    PY01-AMT(36)*/
                          tmo_ATT_ALW      + //*정근수당      PY01-AMT(37)*/
                          tmo_INCNTIV      + //*성과급        PY01-AMT(38)*/
                          tmo_NOREST_ALW   + //*연월차수당    PY01-AMT(39)*/
                          tmo_TVAC_BON     + //*명절휴가비       PY01-AMT(81)*/
                          tmo_RSRCH_ALW    + //*연구보조비       PY01-AMT(82)*/
                          tmo_NT_TEACH_S   + //*국고교원보조     PY01-AMT(83)*/
                          tmo_FX_EDU_S     + //*정액교육지원비   PY01-AMT(84)*/
                          tmo_TEXT_RSRCH   + //*교재연구비       PY01-AMT(85)*/
                          tmo_PROF_RSRCH   + //*교수직연구비                 */
                          tmo_PROF_DENBN   + //*교수직치과성과급             */
                          tmo_TVAC_WKALW   + //*명절근무수당                 */
                          tmo_SP_C_ALW     + //*별정직책수당                 */
                          tmo_SP_P_ALW     + //*별정업무보조수당             */
                          tmo_ONWTCH_MN    + //*당직비
                          tmo_COO_TRT_ALW  + //* 야간가산금
                          tmo_HEALTH_ALW   +
                          tmo_SP_E_ALW     -
                          tmo_OTH_D_MN2; //*별정전문직수당               */       }

{

                            tmo_DWOO_ALW + //대우.... 20050914일 추가
                            tmo_AUDT_ALW + //감사
                            tmo_TECH_ALW + //* 기술수당     */
                            tmo_MNTR_ALW + //* 출납수당     */
                            tmo_SPEC_ALW + //* 별정수당     */
                            tmo_LTERM_ALW + //* 장기근속수당 */
                            tmo_LVSPRT_ALW + //* 가계보조수당 */
                            tmo_MEAL_SPRT_M + //* 급식보조비   */
                            tmo_TRAF_SPRT_M + //* 교통보조비   */
                            tmo_PRTRT_ALW + //* 지정진료수당   -- 20050318 추가요청
                            tmo_PROF_RSRCH + //* 선택 진료 연구비..
                            tmo_DNGR_ALW; //* 위험수당     */
}
          fn_update_pay_ja();

          Next;
      end;
   end;
   wADOQuery.Close;
   wADOQuery.Free;
   Result := iResult;
end;




end.

