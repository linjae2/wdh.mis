{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 소급계산처리 차액계산                                 |
|    3. PROGRAM    명  : 소급 계산                                         |
|    4. PROGRAM    ID  : gbs_p_02.pc                                         |
|    5. 작   성    일  : 1999.04.27              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gba_p_01.def                             |
*****************************************************************************}

unit gbs_p_ja_10;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
   DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

function gbs_calc10_proc(ipay_dt:  string;
                         ipay_cd:  string;
                         ijobtype1_cd: string;
                         iCalc_ID: string;
                         iid_wk:   string;
                         Memo1: TMemo): Integer;

procedure Field_String_List_Setting;

function Modal_Calc_sasoct(Memo1: TMemo): Integer;

function Delete_Calc_Pro : Integer;

var
   Field_List: TStringList;
   Field_Type_List: TStringList;

implementation

uses comfunc, pay, GBSASOCT, GBSALBCT, GBMOSALT;

function gbs_calc10_proc(ipay_dt:  string;
                         ipay_cd:  string;
                         ijobtype1_cd: string;
                         iCalc_ID: string;
                         iid_wk:   string;
                         Memo1: TMemo): Integer;
var
  i, count: Integer;
  wRc: Integer;
begin
   try
      Result       := 0;
      apay_dt      := '';
      apay_cd      := '';
      ajobtype1_cd := '';
      aid_calc     := '';
      aid_wk       := '';

      apay_dt      := ipay_dt;
      apay_cd      := ipay_cd;
      ajobtype1_cd := ijobtype1_cd;
      aid_wk       := iid_wk;
      aid_calc     := iCalc_ID;

      Field_List      := TStringList.Create;
      Field_Type_List := TStringList.Create;
      Field_String_List_Setting;

      Delete_Calc_Pro;

      wRc := Modal_Calc_sasoct(Memo1);

   finally
      Field_List.Free;
      Field_Type_List.Free;
   end;
   Result := wRc;
end;

procedure Field_String_List_Setting;
begin

//기본급여, 정기상여, 특별상여, 가계지원비, 효도휴가비, 급식보조비, 교통보조비,
//휴일수당, 시간외수당, 야간근무수당, 통상야근수당, 명절근무수당

   Field_List.Add('PYMT_HUND');   Field_Type_List.Add('N'); // 본봉 100%
   Field_List.Add('PYMT_BON');    Field_Type_List.Add('N'); // 본봉
   Field_List.Add('DUTY_ALW');    Field_Type_List.Add('N'); // 직책수당
   Field_List.Add('JOB_ALW');     Field_Type_List.Add('N'); // 직무수당
   Field_List.Add('TRT_ALW');     Field_Type_List.Add('N'); // 진료수당
   Field_List.Add('PRTRT_ALW');   Field_Type_List.Add('N'); // 지정진료수당
   Field_List.Add('TECH_ALW');    Field_Type_List.Add('N'); // 기술수당
   Field_List.Add('JD_ALW');      Field_Type_List.Add('N');
   Field_List.Add('MNTR_ALW');    Field_Type_List.Add('N'); // 출납수당
   Field_List.Add('SPEC_ALW');    Field_Type_List.Add('N'); // 별정수당
   Field_List.Add('AUDT_ALW');    Field_Type_List.Add('N'); // 감사수당
   Field_List.Add('SEC_ALW');     Field_Type_List.Add('N'); // 비서수당
   Field_List.Add('LDR_ALW');     Field_Type_List.Add('N'); // 반장수당
   Field_List.Add('FXMN_ALW');    Field_Type_List.Add('N'); // 정액수당
   Field_List.Add('LTERM_ALW');   Field_Type_List.Add('N'); // 장기근속수당
   Field_List.Add('LVSPRT_ALW');  Field_Type_List.Add('N'); // 가계보조수당
   Field_List.Add('MEAL_SPRT_M'); Field_Type_List.Add('N'); // 급식보조비
   Field_List.Add('TRAF_SPRT_M'); Field_Type_List.Add('N'); // 교통보조비
   Field_List.Add('FAMLY_ALW');   Field_Type_List.Add('N'); // 가족수당
   Field_List.Add('DNGR_ALW');    Field_Type_List.Add('N'); // 위험수당
   Field_List.Add('DWOO_ALW');    Field_Type_List.Add('N'); // 대우수당
   Field_List.Add('OTH1_ALW');    Field_Type_List.Add('N'); // 대민업무지원비
   Field_List.Add('OTH2_ALW');    Field_Type_List.Add('N'); // 보건수당
   Field_List.Add('OTH3_ALW');    Field_Type_List.Add('N'); // 기타수당3
   Field_List.Add('OTH4_ALW');    Field_Type_List.Add('N'); // 기타수당4
   Field_List.Add('OTH5_ALW');    Field_Type_List.Add('N'); // 장애인진료수당
   Field_List.Add('BNS_ALW');     Field_Type_List.Add('N'); // 상여수당
   Field_List.Add('OTHER_PY1');   Field_Type_List.Add('N'); // 감정수당
   Field_List.Add('OTHER_PY2');   Field_Type_List.Add('N'); // 기타지급
   Field_List.Add('TEEN_FEE');    Field_Type_List.Add('N'); // 중고학자금
   Field_List.Add('UNIV_SPRT');   Field_Type_List.Add('N'); // 대학학비보조
   Field_List.Add('PRMT_ALW');    Field_Type_List.Add('N'); // 업무보조비
   Field_List.Add('HOLI_ALW');    Field_Type_List.Add('N'); // 휴일근무수당
   Field_List.Add('OT_ALW');      Field_Type_List.Add('N'); // 시간외수당
   Field_List.Add('NGT_ALW');     Field_Type_List.Add('N'); // 야간근무시당
   Field_List.Add('NNGT_ALW');    Field_Type_List.Add('N'); // 통상야근수당
   Field_List.Add('PTM_PTMPY');   Field_Type_List.Add('N'); // 시간제 시간금
   Field_List.Add('PTM_PMMPY');   Field_Type_List.Add('N'); // 시간제 30분급
   Field_List.Add('PTM_OTPY');    Field_Type_List.Add('N'); // 시간제 OT수당
   Field_List.Add('BNS');         Field_Type_List.Add('N'); // 상여금
   Field_List.Add('SPC_BNS');     Field_Type_List.Add('N'); // 특별상여금
   Field_List.Add('PTRAIN_MN');   Field_Type_List.Add('N'); // 체력단련비
   Field_List.Add('ATT_ALW');     Field_Type_List.Add('N'); // 정근수당
   Field_List.Add('INCNTIV');     Field_Type_List.Add('N'); // 성과급
   Field_List.Add('NOREST_ALW');  Field_Type_List.Add('N'); // 연월차수당
   Field_List.Add('JAEH_SVG');    Field_Type_List.Add('N'); // 재형저축
   Field_List.Add('WKER_SVG');    Field_Type_List.Add('N'); // 근로자장기저축
   Field_List.Add('TEACH_MN');    Field_Type_List.Add('N'); // 교원공제금
   Field_List.Add('TEACH_LND');   Field_Type_List.Add('N'); // 교원공제대출
   Field_List.Add('NPEN_MONY');   Field_Type_List.Add('N'); // 국민연금
   Field_List.Add('CAREINS_MN');  Field_Type_List.Add('N'); // 의료보험료

   Field_List.Add('SPARE_1');     Field_Type_List.Add('N'); // 장기요양보험
   Field_List.Add('SPARE_2');     Field_Type_List.Add('N'); // 의료보험료

   Field_List.Add('UNFEE_DED');   Field_Type_List.Add('N'); // 노조회비코드
   Field_List.Add('LFUND_DED');   Field_Type_List.Add('N'); // 장기발전기금코드
   Field_List.Add('HAMSU_DED');   Field_Type_List.Add('N'); // 함춘회비코드
   Field_List.Add('PARKI_DED');   Field_Type_List.Add('N'); // 주차요금코드
   Field_List.Add('OTH_TENNIS');  Field_Type_List.Add('N'); // 기타테니스
   Field_List.Add('OTH_D_MN1');   Field_Type_List.Add('N'); // 기타공제금액1
   Field_List.Add('OTH_D_MN2');   Field_Type_List.Add('N'); // 생리휴가
   Field_List.Add('PY_T_SUM');    Field_Type_List.Add('N'); // 급여총액
   Field_List.Add('ONWTCH_MN');   Field_Type_List.Add('N'); // 당직비
   Field_List.Add('TVAC_BON');    Field_Type_List.Add('N'); // 명절휴가비

   Field_List.Add('STVAC_BON');    Field_Type_List.Add('N'); // 여름휴가비

   Field_List.Add('RSRCH_ALW');   Field_Type_List.Add('N');  // 연구보조비
   Field_List.Add('NT_TEACH_S');  Field_Type_List.Add('N');  // 국고교원보조
   Field_List.Add('FX_EDU_S');    Field_Type_List.Add('N');  // 정액교육지원비
   Field_List.Add('TEXT_RSRCH');  Field_Type_List.Add('N');  // 교육연구자재비
   Field_List.Add('PROF_RSRCH');  Field_Type_List.Add('N');  // 교수직 연구비
   Field_List.Add('PROF_DENBN');  Field_Type_List.Add('N');  // 교수직 치과성과급
   Field_List.Add('TVAC_WKALW');  Field_Type_List.Add('N');  // 명절근무수당
   Field_List.Add('SP_C_ALW');    Field_Type_List.Add('N');  // 별정직책수당
   Field_List.Add('SP_P_ALW');    Field_Type_List.Add('N');  // 업무지원비
   Field_List.Add('SP_E_ALW');    Field_Type_List.Add('N');  // 별정전문직수당
   Field_List.Add('NORMAL_SAL');  Field_Type_List.Add('N');  // 통상임금
   Field_List.Add('PY_BNK_CD1');  Field_Type_List.Add('C');  // 지급은행코드1
   Field_List.Add('PY_BOOK_1');   Field_Type_List.Add('C');  // 급여이체 통장번호1
   Field_List.Add('PY_BNK_CD2');  Field_Type_List.Add('C');  // 지급은행코드2
   Field_List.Add('PY_BOOK_2');   Field_Type_List.Add('C');  // 급여이체통장번호2
   Field_List.Add('EDIT_DT');     Field_Type_List.Add('C');  // 수정일
   Field_List.Add('EDIT_ID');     Field_Type_List.Add('C');  // 수정자
   Field_List.Add('UNFEE_MN');    Field_Type_List.Add('N');  // 교수토요진료수당
   Field_List.Add('COO_TRT_ALW'); Field_Type_List.Add('N');  // 야간근무가산금
   Field_List.Add('CON_TRT_ALW'); Field_Type_List.Add('N');  // 노조기금
   Field_List.Add('HEALTH_ALW');  Field_Type_List.Add('N');  // 보육수당

   Field_List.Add('ABS_ALW');     Field_Type_List.Add('N');  // 결근
   Field_List.Add('UNPAY_ALW');   Field_Type_List.Add('N');  // 무급휴가
   Field_List.Add('RETRO_ALW');   Field_Type_List.Add('N');  // 소급급여
   Field_List.Add('D_LAZY_ALW');  Field_Type_List.Add('N');
//   Field_List.Add('RCV_AMT');     Field_Type_List.Add('N');  // 실적

   Field_List.Add('PY_GATAX');    Field_Type_List.Add('N');  // 갑근세
   Field_List.Add('PY_GATAX_C');  Field_Type_List.Add('N');  // 갑근세
   Field_List.Add('PY_RES_TAX');  Field_Type_List.Add('N');  // 주민세
   Field_List.Add('EMP_INS');     Field_Type_List.Add('N');  // 고용보험
   Field_List.Add('D_MONY_SUM');  Field_Type_List.Add('N');  //
   Field_List.Add('NETINCOM');    Field_Type_List.Add('N');  // 고용보험

end;


function Delete_Calc_Pro;
var
   wADOQuery: TADOQuery;
   iResult : Integer;
begin
   try
      iResult := 1;
      wADOQuery := TADOQuery.Create(Application);
      wADOQuery.Connection := GBDMS.ADOConnection1;
      with wADOQuery do
      begin
         Sql.Clear;
         Sql.Add('  DELETE FROM GBCAMOSALT                                     ');
         Sql.Add('   WHERE  PY_DT LIKE      ' + '''' + Trim(apay_dt) + '%''    ');
         Sql.Add('     AND  PY_CD =         ' + '''' + Trim(apay_cd) + '''     ');
         Sql.Add('     AND  JOBTYPE1_CD =   ' + '''' + Trim(ajobtype1_cd) + '''');
         Sql.Add('     AND  COST_UNT_CD != ''BOH''                             ');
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
               Sql.Add('  INSERT INTO GBCAMOSALT  ( ');
               Sql.ADD('     PY_DT                  ');
               Sql.ADD('  ,  PY_CD                  ');
               Sql.ADD('  ,  HOSPI_CLS              ');
               Sql.Add('  ,  ID                     ');
               Sql.ADD('  ,  END_CLS                ');
               Sql.ADD('  ,  JOBTYPE_CD             ');
               Sql.ADD('  ,  NM                     ');
               Sql.ADD('  ,  SSN                    ');
               Sql.ADD('  ,  JOBTYPE1_CD            ');
               Sql.ADD('  ,  POSRK_CD               ');
               Sql.ADD('  ,  NEW_PYSTEP             ');
               Sql.ADD('  ,  OLD_PYSTEP             ');
               Sql.ADD('  ,  CU_DUTY_CD             ');
               Sql.ADD('  ,  COST_UNT_CD            ');
               Sql.ADD('  ,  PYSTEP_DT              ');
               Sql.ADD('  ,  IN_HOSPI_DT            ');
               Sql.ADD('  ,  ENTR_CLS_CD            ');
               Sql.ADD('  ,  OLD_ID                 ');
               Sql.ADD('  ,  RINSU_CP               ');
               Sql.ADD('  ,  RINSU_NO               ');
               Sql.ADD('  ,  RET_PEN_CP             ');
               Sql.ADD('  ,  RET_PEN_NO             ');
               Sql.ADD('  ,  PYBON_CLS              ');
               Sql.ADD('  ,  OTH_CLS                ');
               Sql.ADD('  ,  SPSE                   ');
               Sql.ADD('  ,  DTAX_SPRT              ');
               Sql.ADD('  ,  SPRT                   ');
               Sql.ADD('  ,  ROLD_SPRT              ');
               Sql.ADD('  ,  CRIPPLE                ');
               Sql.ADD('  ,  F_HUSEH                ');
               Sql.ADD('  ,  NO_HOUSE               ');
               Sql.ADD('  ,  DINCM_D                ');
//               Sql.ADD('  ,  SPARE_1                ');
//               Sql.ADD('  ,  SPARE_2                ');
               Sql.ADD('  ,  DUTY_ALWCD             ');
               Sql.ADD('  ,  TECH_ALWCD             ');
               Sql.ADD('  ,  JD_ALWCD               ');
               Sql.ADD('  ,  MNTR_ALWCD             ');
               Sql.ADD('  ,  SPEC_ALWCD             ');
               Sql.ADD('  ,  SP_C_ALWCD             ');
               Sql.ADD('  ,  SP_P_ALWCD             ');
               Sql.ADD('  ,  SP_E_ALWCD             ');
               Sql.ADD('  ,  AUDT_ALWCD             ');
               Sql.ADD('  ,  SEC_ALWCD              ');
               Sql.ADD('  ,  LDR_ALWCD              ');
               Sql.ADD('  ,  FXMN_ALWCD             ');
               Sql.ADD('  ,  DNGR_ALWCD             ');
               Sql.ADD('  ,  DWOO_ALWCD             ');
               Sql.ADD('  ,  PRMT_ALWCD             ');
               Sql.ADD('  ,  OTH1_ALWCD             ');
               Sql.ADD('  ,  OTH2_ALWCD             ');
               Sql.ADD('  ,  OTH3_ALWCD             ');
               Sql.ADD('  ,  OTH4_ALWCD             ');
               Sql.ADD('  ,  OTH5_ALWCD             ');
               Sql.ADD('  ,  UNFEE_DEDCD            ');
               Sql.ADD('  ,  DON_DEDCD              ');
               Sql.ADD('  ,  LFUND_DEDCD            ');
               Sql.ADD('  ,  ASCN_DEDCD             ');
               Sql.ADD('  ,  HAMSU_DEDCD            ');
               Sql.ADD('  ,  PARKI_DEDCD            ');
               Sql.ADD('  ,  BNKLN_DEDCD            ');
               Sql.ADD('  ,  TENI_DEDCD             ');
               Sql.ADD('  ,  DOCT_DEDCD             ');
               Sql.ADD('  ,  IMMI_DEDCD             ');
               Sql.ADD('  ,  OTH1_DEDCD             ');
               Sql.ADD('  ,  OTH2_DEDCD             ');
               Sql.ADD('  ,  OTH3_DEDCD             ');
               Sql.ADD('  ,  OTH4_DEDCD             ');
               Sql.ADD('  ,  OTH5_DEDCD             ');
               Sql.ADD('  ,  MIDDLE_CLS             ');
               Sql.ADD('  ,  HIGH_CLS               ');
               Sql.ADD('  ,  UNIV_FEE               ');
               Sql.ADD('  ,  WK_ABS_CLS             ');
               Sql.ADD('  ,  WK_CUT_CLS             ');
               Sql.ADD('  ,  WK_CUT_FDT             ');
               Sql.ADD('  ,  WK_CUT_TDT             ');
               Sql.ADD('  ,  WK_SIC_CLS             ');
               Sql.ADD('  ,  WK_SIC_FDT             ');
               Sql.ADD('  ,  WK_SIC_TDT             ');
               Sql.ADD('  ,  WK_SUS_CLS             ');
               Sql.ADD('  ,  WK_SUS_FDT             ');
               Sql.ADD('  ,  WK_SUS_TDT             ');
               Sql.ADD('  ,  WK_EDU_CLS             ');
               Sql.ADD('  ,  WK_EDU_FDT             ');
               Sql.ADD('  ,  WK_EDU_TDT             ');
               Sql.ADD('  ,  WK_PA_CLS              ');
               Sql.ADD('  ,  WK_PA_FDT              ');
               Sql.ADD('  ,  WK_PA_TDT              ');
               Sql.ADD('  ,  PA_PL_CLS              ');
               Sql.ADD('  ,  WK_SSP_CLS             ');
               Sql.ADD('  ,  WK_SSP_FDT             ');
               Sql.ADD('  ,  WK_SSP_TDT             ');
               Sql.ADD('  ,  WK_OTH1                ');
               Sql.ADD('  ,  WK_OTH1_FDT            ');
               Sql.ADD('  ,  WK_OTH1_TDT            ');
               Sql.ADD('  ,  WK_OTH2                ');
               Sql.ADD('  ,  WK_OTH3                ');
               Sql.ADD('  ,  OT_HOL_WK              ');
               Sql.ADD('  ,  OT_OVR_TM              ');
               Sql.ADD('  ,  OT_NGT_TM              ');
               Sql.ADD('  ,  OT_NORMAL              ');
               Sql.ADD('  ,  OT_PTM_WTM             ');
               Sql.ADD('  ,  OT_PTM_OTM             ');
               Sql.ADD('  ,  OT_TM1                 ');
               Sql.ADD('  ,  OT_TM2                 ');
               Sql.ADD('  ,  OT_TM3                 ');
               Sql.ADD('  ,  OT_TM4                 ');
               Sql.ADD('  ,  ABS_DAYS               ');

               Sql.ADD('  ,  OT_HOL_TM              ');
               Sql.ADD('  ,  UNPAY_DAYS             ');
               Sql.ADD('  ,  RETRO_DAYS             ');
               Sql.ADD('  ,  D_LAZY_DAYS            ');
               Sql.ADD('  ,  RCV_AMT                ');


               for nCnt := 0 to Field_List.Count - 1 do
               begin
                    sString := '';
                    sString := ' ,  ' + Trim(Field_List.Strings[nCnt]);
                    Sql.Add(sString);
               end;
               Sql.ADD('   )  ');
               Sql.Add('  SELECT  /*+ rule */   ');
               Sql.ADD('     A.PY_DT            PY_DT          ');
               Sql.ADD('  ,  A.PY_CD            PY_CD          ');
               Sql.ADD('  ,  A.HOSPI_CLS        HOSPI_CLS      ');
               Sql.Add('  ,  A.ID               ID             ');
               Sql.ADD('  ,  A.END_CLS          END_CLS        ');
               Sql.ADD('  ,  A.JOBTYPE_CD       JOBTYPE_CD     ');
               Sql.ADD('  ,  A.NM               NM             ');
               Sql.ADD('  ,  A.SSN              SSN            ');
               Sql.ADD('  ,  C.JOBTYPE1_CD      JOBTYPE1_CD    ');
               Sql.ADD('  ,  C.POSRK_CD         POSRK_CD       ');
               Sql.ADD('  ,  C.NEW_PYSTEP       NEW_PYSTEP     ');
               Sql.ADD('  ,  C.OLD_PYSTEP       OLD_PYSTEP     ');
               Sql.ADD('  ,  C.CU_DUTY_CD       CU_DUTY_CD     ');
               Sql.ADD('  ,  C.COST_UNT_CD      COST_UNT_CD    ');
               Sql.ADD('  ,  C.PYSTEP_DT        PYSTEP_DT      ');
               Sql.ADD('  ,  C.IN_HOSPI_DT      IN_HOSPI_DT    ');
               Sql.ADD('  ,  C.ENTR_CLS_CD      ENTR_CLS_CD    ');
               Sql.ADD('  ,  C.OLD_ID           OLD_ID         ');
               Sql.ADD('  ,  C.RINSU_CP         RINSU_CP       ');
               Sql.ADD('  ,  C.RINSU_NO         RINSU_NO       ');
               Sql.ADD('  ,  C.RET_PEN_CP       RET_PEN_CP     ');
               Sql.ADD('  ,  C.RET_PEN_NO       RET_PEN_NO     ');
               Sql.ADD('  ,  C.PYBON_CLS        PYBON_CLS      ');
               Sql.ADD('  ,  C.OTH_CLS          OTH_CLS        ');
               Sql.ADD('  ,  C.SPSE             SPSE           ');
               Sql.ADD('  ,  C.DTAX_SPRT        DTAX_SPRT      ');
               Sql.ADD('  ,  C.SPRT             SPRT           ');
               Sql.ADD('  ,  C.ROLD_SPRT        ROLD_SPRT      ');
               Sql.ADD('  ,  C.CRIPPLE          CRIPPLE        ');
               Sql.ADD('  ,  C.F_HUSEH          F_HUSEH        ');
               Sql.ADD('  ,  C.NO_HOUSE         NO_HOUSE       ');
               Sql.ADD('  ,  C.DINCM_D          DINCM_D        ');
//               Sql.ADD('  ,  C.SPARE_1          SPARE_1        ');
//               Sql.ADD('  ,  C.SPARE_2          SPARE_2        ');
               Sql.ADD('  ,  C.DUTY_ALWCD       DUTY_ALWCD     ');
               Sql.ADD('  ,  C.TECH_ALWCD       TECH_ALWCD     ');
               Sql.ADD('  ,  C.JD_ALWCD         JD_ALWCD       ');
               Sql.ADD('  ,  C.MNTR_ALWCD       MNTR_ALWCD     ');
               Sql.ADD('  ,  C.SPEC_ALWCD       SPEC_ALWCD     ');
               Sql.ADD('  ,  C.SP_C_ALWCD       SP_C_ALWCD     ');
               Sql.ADD('  ,  C.SP_P_ALWCD       SP_P_ALWCD     ');
               Sql.ADD('  ,  C.SP_E_ALWCD       SP_E_ALWCD     ');
               Sql.ADD('  ,  C.AUDT_ALWCD       AUDT_ALWCD     ');
               Sql.ADD('  ,  C.SEC_ALWCD        SEC_ALWCD      ');
               Sql.ADD('  ,  C.LDR_ALWCD        LDR_ALWCD      ');
               Sql.ADD('  ,  C.FXMN_ALWCD       FXMN_ALWCD     ');
               Sql.ADD('  ,  C.DNGR_ALWCD       DNGR_ALWCD     ');
               Sql.ADD('  ,  C.DWOO_ALWCD       DWOO_ALWCD     ');
               Sql.ADD('  ,  C.PRMT_ALWCD       PRMT_ALWCD     ');
               Sql.ADD('  ,  C.OTH1_ALWCD       OTH1_ALWCD     ');
               Sql.ADD('  ,  C.OTH2_ALWCD       OTH2_ALWCD     ');
               Sql.ADD('  ,  C.OTH3_ALWCD       OTH3_ALWCD     ');
               Sql.ADD('  ,  C.OTH4_ALWCD       OTH4_ALWCD     ');
               Sql.ADD('  ,  C.OTH5_ALWCD       OTH5_ALWCD     ');
               Sql.ADD('  ,  C.UNFEE_DEDCD      UNFEE_DEDCD    ');
               Sql.ADD('  ,  C.DON_DEDCD        DON_DEDCD      ');
               Sql.ADD('  ,  C.LFUND_DEDCD      LFUND_DEDCD    ');
               Sql.ADD('  ,  C.ASCN_DEDCD       ASCN_DEDCD     ');
               Sql.ADD('  ,  C.HAMSU_DEDCD      HAMSU_DEDCD    ');
               Sql.ADD('  ,  C.PARKI_DEDCD      PARKI_DEDCD    ');
               Sql.ADD('  ,  C.BNKLN_DEDCD      BNKLN_DEDCD    ');
               Sql.ADD('  ,  C.TENI_DEDCD       TENI_DEDCD     ');
               Sql.ADD('  ,  C.DOCT_DEDCD       DOCT_DEDCD     ');
               Sql.ADD('  ,  C.IMMI_DEDCD       IMMI_DEDCD     ');
               Sql.ADD('  ,  C.OTH1_DEDCD       OTH1_DEDCD     ');
               Sql.ADD('  ,  C.OTH2_DEDCD       OTH2_DEDCD     ');
               Sql.ADD('  ,  C.OTH3_DEDCD       OTH3_DEDCD     ');
               Sql.ADD('  ,  C.OTH4_DEDCD       OTH4_DEDCD     ');
               Sql.ADD('  ,  C.OTH5_DEDCD       OTH5_DEDCD     ');
               Sql.ADD('  ,  C.MIDDLE_CLS       MIDDLE_CLS     ');
               Sql.ADD('  ,  C.HIGH_CLS         HIGH_CLS       ');
               Sql.ADD('  ,  C.UNIV_FEE         UNIV_FEE       ');
               Sql.ADD('  ,  C.WK_ABS_CLS       WK_ABS_CLS     ');
               Sql.ADD('  ,  C.WK_CUT_CLS       WK_CUT_CLS     ');
               Sql.ADD('  ,  C.WK_CUT_FDT       WK_CUT_FDT     ');
               Sql.ADD('  ,  C.WK_CUT_TDT       WK_CUT_TDT     ');
               Sql.ADD('  ,  C.WK_SIC_CLS       WK_SIC_CLS     ');
               Sql.ADD('  ,  C.WK_SIC_FDT       WK_SIC_FDT     ');
               Sql.ADD('  ,  C.WK_SIC_TDT       WK_SIC_TDT     ');
               Sql.ADD('  ,  C.WK_SUS_CLS       WK_SUS_CLS     ');
               Sql.ADD('  ,  C.WK_SUS_FDT       WK_SUS_FDT     ');
               Sql.ADD('  ,  C.WK_SUS_TDT       WK_SUS_TDT     ');
               Sql.ADD('  ,  C.WK_EDU_CLS       WK_EDU_CLS     ');
               Sql.ADD('  ,  C.WK_EDU_FDT       WK_EDU_FDT     ');
               Sql.ADD('  ,  C.WK_EDU_TDT       WK_EDU_TDT     ');
               Sql.ADD('  ,  C.WK_PA_CLS        WK_PA_CLS      ');
               Sql.ADD('  ,  C.WK_PA_FDT        WK_PA_FDT      ');
               Sql.ADD('  ,  C.WK_PA_TDT        WK_PA_TDT      ');
               Sql.ADD('  ,  C.PA_PL_CLS        PA_PL_CLS      ');
               Sql.ADD('  ,  C.WK_SSP_CLS       WK_SSP_CLS     ');
               Sql.ADD('  ,  C.WK_SSP_FDT       WK_SSP_FDT     ');
               Sql.ADD('  ,  C.WK_SSP_TDT       WK_SSP_TDT     ');
               Sql.ADD('  ,  C.WK_OTH1          WK_OTH1        ');
               Sql.ADD('  ,  C.WK_OTH1_FDT      WK_OTH1_FDT    ');
               Sql.ADD('  ,  C.WK_OTH1_TDT      WK_OTH1_TDT    ');
               Sql.ADD('  ,  C.WK_OTH2          WK_OTH2        ');
               Sql.ADD('  ,  C.WK_OTH3          WK_OTH3        ');
               Sql.ADD('  ,  C.OT_HOL_WK        OT_HOL_WK      ');
               Sql.ADD('  ,  C.OT_OVR_TM        OT_OVR_TM      ');
               Sql.ADD('  ,  C.OT_NGT_TM        OT_NGT_TM      ');
               Sql.ADD('  ,  C.OT_NORMAL        OT_NORMAL      ');
               Sql.ADD('  ,  C.OT_PTM_WTM       OT_PTM_WTM     ');
               Sql.ADD('  ,  C.OT_PTM_OTM       OT_PTM_OTM     ');
               Sql.ADD('  ,  C.OT_TM1           OT_TM1         ');
               Sql.ADD('  ,  C.OT_TM2           OT_TM2         ');
               Sql.ADD('  ,  C.OT_TM3           OT_TM3         ');
               Sql.ADD('  ,  C.OT_TM4           OT_TM4         ');
               Sql.ADD('  ,  C.ABS_DAYS         ABS_DAYS       ');

               Sql.ADD('  ,  C.OT_HOL_TM        OT_HOL_TM      ');
               Sql.ADD('  ,  C.UNPAY_DAYS       UNPAY_DAYS     ');
               Sql.ADD('  ,  C.RETRO_DAYS       RETRO_DAYS     ');
               Sql.ADD('  ,  C.D_LAZY_DAYS      D_LAZY_DAYS    ');
               Sql.ADD('  ,  C.RCV_AMT          RCV_AMT        ');

               for nCnt := 0 to Field_List.Count - 1 do
               begin
                    sString := '';
                    if Field_Type_List.Strings[nCnt] <> 'C' then
                    begin
                      if Copy(Trim(apay_dt),5,2) <> '01' then
                      begin
                         sString := ' ,  ABS(A.' + Trim(Field_List.Strings[nCnt]) + ' - C.' + Trim(Field_List.Strings[nCnt]) + ')  ' + Trim(Field_List.Strings[nCnt]);
                      end
                      else
                      begin
                        if ((Trim(Field_List.Strings[nCnt]) = 'HOLI_ALW') or
                            (Trim(Field_List.Strings[nCnt]) = 'OT_ALW') or
                            (Trim(Field_List.Strings[nCnt]) = 'NGT_ALW') or
                            (Trim(Field_List.Strings[nCnt]) = 'NNGT_ALW')) then
                            sString := ' ,  0  ' + Trim(Field_List.Strings[nCnt])
                        else
                          sString := ' ,  ABS(A.' + Trim(Field_List.Strings[nCnt]) + ' - C.' + Trim(Field_List.Strings[nCnt]) + ')  ' + Trim(Field_List.Strings[nCnt]);
                      end;
                    end
                    else
                         sString := ' ,  C.' + Trim(Field_List.Strings[nCnt]) + '  ' + Trim(Field_List.Strings[nCnt]);
                    Sql.Add(sString);
               end;
               Sql.Add('    FROM  GBMOSALT A, GAINSAMT B ,GBSASOCT C        ');
               Sql.Add('   WHERE  A.PY_DT LIKE ' + '''' + Trim(apay_dt) + '%''    ');
               Sql.Add('     AND  A.PY_CD = ' + '''' + Trim(apay_cd) + '''    ');
               Sql.Add('     AND  A.JOBTYPE1_CD = ' + '''' + Trim(ajobtype1_cd) + '''      ');
               Sql.Add('     AND  A.COST_UNT_CD != ''BOH''          ');
               if Trim(aid_calc) <> '' then
                    Sql.Add('     AND  A.ID  =  ISNULL( ' + '''' + Trim(aid_calc) + ''', A.ID )   ');
               Sql.Add('     AND  A.ID  =  B.ID ');
               Sql.Add('     AND  A.ID  =  C.ID ');
               Sql.Add('     AND  A.PY_DT  =  C.PY_DT ');
               Sql.Add('   ORDER BY A.ID   ');
               Memo1.Text := Sql.Text;
               ExecSql;
          except
               on E: Exception do
               begin
                    wADOQuery.Destroy;
                    //ShowMessage('cursor PAYMAS error' + #13#10 + '[' + E.Message + ']');
                    iResult := -1;
               end;
          end;
     end;
     wADOQuery.Close;
     wADOQuery.Free;
     Result := iResult;
end;

end.

