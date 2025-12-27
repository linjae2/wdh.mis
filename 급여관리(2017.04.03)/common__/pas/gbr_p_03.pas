(*/*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 퇴직                                                 |
|   3. PROGRAM    명  : 퇴직금 산정                                          |
|   4. PROGRAM    ID  : gbr_p_03.pc                                          |
|   5. 작   성    일  : 1999.10.26              작 성 자 : 김대현            |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbr_p_03.def                              |
*****************************************************************************/*)
unit gbr_p_03;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ExtCtrls, StdCtrls, ComCtrls, DB, Variants, DBTables, SERPCOMM, ADODB;

var
   ADJMT_DT1: string; //*  기준년월                        */
   ADJMT_DT2: string; //*  퇴직금 산정 계산일              */
   ADJMT_DT3: string; //*  퇴직금 산정 계산일              */
   ID_WK: string; //*  퇴직금작업자   개인번호         */
   REC_GB: Integer; //*  처리파트                        */
   PRO_GB: Integer; //*  처리구분                        */
   BASIC_RATE: Integer; //*  기본급율                        */
   PLUS_MONY: Double; //*  제수당금                        */

   tem_IN_HOSPI_YM: string; ///*  입사년월  YYYYMM          */
   tem_IN_HOSPI_YY: string; ///*  입사년      YYYY          */
   tem_IN_HOSPI_MM: string; ///*  입사월        MM          */
   tem_IN_HOSPI_DD: string; ///*  입사일        DD          */
   tem_MID_RET_DT: string; ///*  중간정산일자              */
   tem_MID_RET_DT2: string; ///*  중간정산일자              */
   tem_CODE_GB: string; ///*  호봉급 첫번째 코드            */
   tem_str: string; ///*  임시문자 변수                     */

   WOK_YEAR: Integer; ///* 퇴직수당계산 근속연수
   WOK_MON: Integer; ///* 퇴직수당계산 근속월수
   WOK_YEAR1: Integer; ///* 퇴직금누진근속년수
   WOK_MON1: Integer; ///* 퇴직금누진근속월수
   WOK_YEAR2: Integer; ///* 퇴직금단수근속연수
   WOK_MON2: Integer; ///* 퇴직금단수근속월수

   WOK_RATE: double; ///*  임시요율 변수                   */

   WOK1_ETIPAY: Double; ///*  퇴직금   변수                   */
   WOK2_ETIPAY: Double; ///*  퇴직금   변수                   */
   WOK_TERM: Integer; ///*  근무기간 변수                   */
   WK_COM1: Double; ///*  temp                            */
   WK_COM2: Double; ///*  temp                            */
   WK_COM3: Double; ///*  temp                            */
   WK_COM4: Double; ///*  temp                            */
   WK_BNS1: Double; ///*  temp                            */
   WK_BNS2: Double; ///*  temp                            */

   tem_JIK_BON: Double; ///*  직무급 본봉                     */
   tem_HO_BON: Double; ///*  호봉급 본봉                     */

   WK_ENTYMD: Double; ///*  입사일자 변수                   */
   WK_ENTYM: Double; ///*  입사년월 변수                   */
   WK_ENTYY: Integer; ///*  입사년도 변수                   */
   WK_ENTMM: Integer; ///*  입사월   변수                   */
   WK_ENTDD: Integer; ///*  입사일   변수                   */

   WK_RTMYMD: Double; ///*  퇴직일자 변수                   */
   WK_RTMYM: Double; ///*  퇴직년월 변수                   */
   WK_RTMYY: Integer; ///*  퇴직년도 변수                   */
   WK_RTMMM: Integer; ///*  퇴직월   변수                   */
   WK_RTMDD: Integer; ///*  퇴직일   변수                   */

   DD: array[0..12] of integer
   = (0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);

   m_Memo: TMemo;
function gbr_calc03_proc(iadjmt_dt1,
   iadjmt_dt2,
   irec_gb,
   ipro_gb,
   ipystep,
   irate,
   iplusmony,
   iid_wk: string;
   mMemo: TMemo): Double;
function calc_ret: Double; ///* 퇴직금 산정                                                       */
procedure calc_avr_salary; ///* 평균임금 계산                                                     */
procedure calc_ret_1; ///* 임상교수 외의 직종 퇴직금 계산                                    */
procedure calc_ret_2_1; ///* 임상교수 - 1995-12-31 이전 입사자의 1995-12-31 이전 퇴직금 계산   */
procedure calc_ret_2_2; ///* 임상교수 - 1995-12-31 이전 입사자의 1996-01-01 이후 퇴직금 계산   */
procedure calc_ret_3; ///* 임상교수 - 1996-01-01 이후 입사자의 퇴직금 계산                   */
procedure fn_get_jikho; ///* 직무급본봉 및 호봉급본봉 산정 (본봉 및 급여총액 재계산)           */
procedure fn_get_work_days_1; ///* 임상교수 - 1995-12-31 이전 입사자의 1996-01-01 이후 근무일수 산출 */
procedure fn_get_work_days_2; ///* 임상교수 - 1996-01-01 이후 입사자의 근무일수 산출                 */
procedure fn_get_days; ///* 해당 월의 일수 구하기                                             */
procedure fn_get_in_ret; ///* 입사일자 및 퇴직일자를 변수에 할당                                */
function fn_delete_ret(sid, adjmt_dt: string): double;
///* 가상퇴직 Table 자료 삭제                                          */
function fn_update_ret: Double; ///* 계산된 자료를 퇴직 내역 Table에 저장                              */
procedure clear_all_variables;

procedure Calc_Pay_Sum_Compute;

implementation

uses GBDMT, mutils, pay, comfunc, GBMOSALT, GBREMNCT, GBRETLWT;

(*/*----------------------------------------------------------------------------*
     MAIN  MODULE - 퇴직금 산정
 *----------------------------------------------------------------------------*/*)

function gbr_calc03_proc(
   iadjmt_dt1,
   iadjmt_dt2,
   irec_gb,
   ipro_gb,
   ipystep,
   irate,
   iplusmony,
   iid_wk: string;
   mMemo: TMemo): Double;
var
   i, count, ret_y: Integer;
   fail_sum: double;
begin
   ADJMT_DT1 := iadjmt_dt1;
   ADJMT_DT2 := iadjmt_dt2;

   ADJMT_DT3 := getBeForeMonth('-2', iadjmt_dt1);

   ID_WK := iid_wk;
   REC_GB := StrToInt(irec_gb);
   PRO_GB := StrToInt(ipro_gb);
   BASIC_RATE := StrToInt(irate);
   PLUS_MONY := StrToInt(iplusmony);
   m_Memo := mMemo;

   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;
   Query1.LockType := ltBatchOptimistic;
   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   Query2.LockType := ltBatchOptimistic;
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   Query3.LockType := ltBatchOptimistic;

   ///* 작업 년도의 월별 일수 구하기 - 윤년검사 */
   tem_str := Copy(ADJMT_DT2, 1, 4);
   ret_y := StrToInt(tem_str);
   if ((ret_y mod 4) = 0) and ((ret_y mod 100) <> 0) or ((ret_y mod 400) = 0) then
      DD[2] := 29;

   fail_sum := calc_ret;

   Query1.Close;
   Query1.Free;
   Query2.Close;
   Query2.Free;
   Query3.close;
   Query3.Free;

   Result := fail_sum;
end;

///*----------------------------------------------------------------------------*
// *    퇴직금 산정                                                             *
// *----------------------------------------------------------------------------*/

function calc_ret;
var
   i_sum: integer;
   fail_cnt: Double;
begin
   with Query1 do
   begin
      ///* 급여마스터 TABLE을 읽는다 */
      Sql.Clear;
      Sql.Add('  SELECT  ID                          trv_ID            ,    /*P 개인번호         */ ');
      Sql.Add('          JOBTYPE_CD                  trv_JOBTYPE_CD    ,    /*  직종코드        */ ');
      Sql.Add('          NM                          trv_NM            ,    /*  성명            */ ');
      Sql.Add('          SSN                         trv_SSN           ,    /*  주민등록번호    */ ');
      Sql.Add('          JOBTYPE1_CD                 trv_JOBTYPE1_CD   ,    /*  직종구분        */ ');
      Sql.Add('          POSRK_CD                    trv_POSRK_CD      ,    /*  직급코드        */ ');
      Sql.Add('          COST_UNT_CD                 trv_COST_UNT_CD   ,    /*  책임회계단위코드*/ ');
      Sql.Add('          CU_DUTY_CD                  trv_CU_DUTY_CD    ,    /*  현재직책코드    */ ');
      Sql.Add('          NEW_PYSTEP                  trv_NEW_PYSTEP    ,    /*  최신호봉        */ ');
      Sql.Add('          IN_HOSPI_DT                 trv_IN_HOSPI_DT   ,    /*  입사일자        */ ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,6)  tem_IN_HOSPI_YM   ,    /*  입사년월 YYYYMM */ ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,4)  tem_IN_HOSPI_YY   ,    /*  입사년   YYYY   */ ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,5,2)  tem_IN_HOSPI_MM   ,    /*  입사월   MM     */ ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,7,2)  tem_IN_HOSPI_DD   ,    /*  입사일   DD     */ ');
      Sql.Add('          RTRIM(LTRIM(WK_PA_CLS))     trv_PA_CLS        ,    /*  파견구분        */ ');
      Sql.Add('          WK_PA_FDT                   trv_PA_DT         ,    /*  파견일자        */ ');
      Sql.Add('          RET_M_NY                    tem_MID_RET_DT    ,    /*  중간정산일자    */ ');
      Sql.Add('          RET_M_NY2                   tem_MID_RET_DT2   ,    /*  중간정산일자    */ ');
      Sql.Add('          0                           trv_T_SALARY      ,    /* 평균급여액      */ ');
      Sql.Add('          0                           trv_T_PY_MON      ,    /* 평균급여월수    */ ');
      Sql.Add('          0                           trv_T_B           ,    /* 평균상여액      */ ');
      Sql.Add('          0                           trv_T_B_MON       ,    /* 평균상여월수    */ ');
      Sql.Add('          0                           trv_AVR_SALARY    ,    /* 평균임금        */ ');
      Sql.Add('          0                           trv_GD_YEAR       ,    /* 누적년수        */ ');
      Sql.Add('          0                           trv_GD_MON        ,    /* 누적월수        */ ');
      Sql.Add('          0                           trv_GG_YEAR       ,    /* 누적년수        */ ');
      Sql.Add('          0                           trv_GG_MON        ,    /* 누적월수        */ ');
      Sql.Add('          0                           trv_RG_YEAR       ,    /* 누적월수        */ ');
      Sql.Add('          0                           trv_RG_MON        ,    /* 누적월수        */ ');
      Sql.Add('          0                           trv_HRET_ALW      ,    /* 명예퇴직수당    */ ');
      Sql.Add('          0                           trv_RET_ALW       ,    /* 퇴직수당        */ ');
      Sql.Add('          0                           trv_RET_PY        ,    /* 퇴직급여        */ ');
      Sql.Add('          0                           trv_RETMN_APP     ,    /* 퇴직금적용율    */ ');
      Sql.Add('          0                           trv_RET_ALW_APP        /* 퇴직수당 지급율 */ ');
      Sql.Add('  FROM GBSALBCT                                                ');
      Sql.Add('  WHERE 1   =  1  ');
      if REC_GB <> 0 then
         Sql.Add('    AND JOBTYPE1_CD = ' + '''' + intToStr(REC_GB) + '''  ');
      //Sql.Add('  WHERE JOBTYPE1_CD = CASE ' + '''' + intToStr(REC_GB) + ''' WHEN ''0'' THEN JOBTYPE1_CD ELSE ' + '''' + intToStr(REC_GB) + '''  END ');
      Sql.Add('  AND ''Y'' = CASE JOBTYPE1_CD WHEN ''3''                                ');
      Sql.Add('              THEN  (CASE (CASE JOBTYPE_CD WHEN ''13'' THEN ''Y''        ');
      Sql.Add('                                           WHEN ''23'' THEN ''Y''        ');
      Sql.Add('                                           WHEN ''80'' THEN ''Y'' END)   ');
      Sql.Add('                     WHEN ''Y'' THEN (CASE POSRK_CD WHEN ''14'' THEN ''N'' ELSE ''Y'' END) ELSE ''N'' END)  ');
      Sql.Add('              ELSE  ''Y'' END                            ');
      Sql.Add('  AND WK_PA_CLS IS NULL                                  ');
      Sql.Add('  AND (WK_PA_FDT IS NULL OR  WK_PA_TDT IS NOT NULL)      ');
      Sql.Add('  AND WK_SUS_CLS IS NULL                                 ');
      Sql.Add('  AND (WK_SUS_FDT IS NULL OR  WK_SUS_TDT IS NOT NULL)    ');
      Sql.Add('  AND RET_DT IS NULL                                     ');
      Sql.Add('  AND ''Y'' = CASE SUBSTRING(IN_HOSPI_DT,1,4) WHEN  SUBSTRING(' + '''' + Trim(ADJMT_DT2) +
         ''' ,1,4)  ');
      Sql.Add('              THEN  (CASE SUBSTRING(' + '''' + Trim(ADJMT_DT2) + ''',5,4) WHEN ''1231''              ');
      Sql.Add('                    THEN (CASE SUBSTRING(IN_HOSPI_DT,5,4) WHEN ''0101'' THEN ''Y'' ELSE ''N'' END) ELSE ''N'' END)      ');
      Sql.Add('              ELSE  (CASE SIGN(DATEDIFF(MM,CONVERT(DATE,IN_HOSPI_DT),CONVERT(DATE,' + '''' +
         Trim(ADJMT_DT2) + ''')) - 12) WHEN -1 THEN ''N'' ELSE ''Y'' END) END ');
      //Sql.Add('              ELSE  (CASE SIGN(DATEDIFF(MM,CONVERT(DATE,' + '''' + Trim(ADJMT_DT2) + '''),CONVERT(DATE,IN_HOSPI_DT)) - 12) WHEN -1 THEN ''N'' ELSE ''Y'' END) END ');
      Sql.Add('  AND ''Y'' = CASE RET_M_NY WHEN  NULL THEN ''Y''                                 ');
      Sql.Add('              ELSE (CASE SUBSTRING(RET_M_NY,1,4) WHEN SUBSTRING(' + '''' + Trim(ADJMT_DT2) +
         ''',1,4)   ');
      Sql.Add('                    THEN ''N''                                                    ');
      Sql.Add('                    ELSE (CASE CONVERT(CHAR,CONVERT(INTEGER,SUBSTRING(RET_M_NY,1,4)) + 1) WHEN SUBSTRING(' + '''' + Trim(ADJMT_DT2) + ''',1,4)  ');
      Sql.Add('                          THEN (CASE SUBSTRING(' + '''' + Trim(ADJMT_DT2) +
         ''',5,4) WHEN ''1231'' THEN ''Y'' ELSE ''N'' END) ELSE ''Y'' END)    ');
      Sql.Add('                    END)                            ');
      Sql.Add('              END                                   ');
      Sql.Add('  AND ID NOT IN (''20'',''21'')                     '); //겸직,기초교수 제외
      //Sql.Add('  AND NOT ID LIKE ''86%''                           ');
      Sql.Add('  AND POSRK_CD NOT IN (''26'',''27'',''28'',''29'') ');
      Sql.Add('  AND IN_HOSPI_DT < ' + '''' + Trim(ADJMT_DT2) + '''  ');
      //Sql.Add('  AND ID IN (''D0006'')               ');
      //Sql.Add('   AND ID = ''02109'' ');
      Sql.Add('  ORDER BY ID                                       ');
      //m_Memo.Text := Sql.Text;
      Open;
   end;

   if Query1.RecordCount > 0 then
   begin
      Query1.First;
      while not Query1.Eof do
      begin

         clear_all_variables;

         trv_ID := Query1.FieldByName('trv_ID').AsString;
         trv_JOBTYPE_CD := Query1.FieldByName('trv_JOBTYPE_CD').AsString;
         trv_NM := Query1.FieldByName('trv_NM').AsString;
         trv_SSN := Query1.FieldByName('trv_SSN').AsString;
         trv_JOBTYPE1_CD := Query1.FieldByName('trv_JOBTYPE1_CD').AsString;
         trv_POSRK_CD := Query1.FieldByName('trv_POSRK_CD').AsString;
         trv_COST_UNT_CD := Query1.FieldByName('trv_COST_UNT_CD').AsString;
         trv_CU_DUTY_CD := Query1.FieldByName('trv_CU_DUTY_CD').AsString;
         trv_NEW_PYSTEP := Query1.FieldByName('trv_NEW_PYSTEP').AsString;
         trv_IN_HOSPI_DT := Query1.FieldByName('trv_IN_HOSPI_DT').AsString;
         tem_IN_HOSPI_YM := Query1.FieldByName('tem_IN_HOSPI_YM').AsString;
         tem_IN_HOSPI_YY := Query1.FieldByName('tem_IN_HOSPI_YY').AsString;
         tem_IN_HOSPI_MM := Query1.FieldByName('tem_IN_HOSPI_MM').AsString;
         tem_IN_HOSPI_DD := Query1.FieldByName('tem_IN_HOSPI_DD').AsString;
         trv_PA_CLS := Query1.FieldByName('trv_PA_CLS').AsString;
         trv_PA_DT := Query1.FieldByName('trv_PA_DT').AsString;
         tem_MID_RET_DT := Query1.FieldByName('tem_MID_RET_DT').AsString;
         tem_MID_RET_DT2 := Query1.FieldByName('tem_MID_RET_DT2').AsString;
         trv_T_SALARY := Query1.FieldByName('trv_T_SALARY').AsInteger;
         trv_T_PY_MON := Query1.FieldByName('trv_T_PY_MON').AsInteger;
         trv_T_B := Query1.FieldByName('trv_T_B').AsInteger;
         trv_T_B_MON := Query1.FieldByName('trv_T_B_MON').AsInteger;
         trv_AVR_SALARY := Query1.FieldByName('trv_AVR_SALARY').AsInteger;
         trv_GD_YEAR := Query1.FieldByName('trv_GD_YEAR').AsInteger;
         trv_GD_MON := Query1.FieldByName('trv_GD_MON').AsInteger;
         trv_GG_YEAR := Query1.FieldByName('trv_GG_YEAR').AsInteger;
         trv_GG_MON := Query1.FieldByName('trv_GG_MON').AsInteger;
         trv_RG_YEAR := Query1.FieldByName('trv_RG_YEAR').AsInteger;
         trv_RG_MON := Query1.FieldByName('trv_RG_MON').AsInteger;
         trv_HRET_ALW := Query1.FieldByName('trv_HRET_ALW').AsInteger;
         trv_RET_ALW := Query1.FieldByName('trv_RET_ALW').AsInteger;
         trv_RET_PY := Query1.FieldByName('trv_RET_PY').AsInteger;
         trv_RETMN_APP := Query1.FieldByName('trv_RETMN_APP').AsInteger;
         trv_RET_ALW_APP := Query1.FieldByName('trv_RET_ALW_APP').AsInteger;

         fn_delete_ret(trv_ID, ADJMT_DT2);

         ///* 입사일 및 퇴직일 변수 할당 */
         fn_get_in_ret;

         ///* 평균임금 계산 */
         calc_avr_salary;

         calc_ret_1;
         (*

                       ///* 직종이 임상교수일 경우 */
                       if (Query1.FieldByName('trv_JOBTYPE_CD').AsString = '13') or
                          (Query1.FieldByName('trv_JOBTYPE_CD').AsString = '23') or
                          (Query1.FieldByName('trv_JOBTYPE_CD').AsString = '80') then
                       begin
                           ///* 1995-12-31후 입사자일 경우 */
                           if ( WK_ENTYMD > 19951231 ) then
                               calc_ret_3   ///* 퇴직금 계산 */
                           else
                           begin
                               calc_ret_2_1;  ///* 1995-12-31 이전 퇴직금 계산 */
                               calc_ret_2_2;  ///* 1996-01-01 이후 퇴직금 계산 */
                           end;
                       end
                       else
                           calc_ret_1;  ///* 임상교수직 외의 직종 퇴직금 계산 */
         *)
                       ///* 가상퇴직 Table에 저장 */
         if (fn_update_ret <> 1) then ///*계산내역 저장. 실패값은 + 시킨다.*/
            fail_cnt := fail_cnt + 1;
         Query1.Next;
      end;
   end;
   Result := fail_cnt;
end;

///*----------------------------------------------------------------------------*
// *    평균임금계산                                                            *
// *----------------------------------------------------------------------------*/

procedure calc_avr_salary;
var
   wk_idn: integer;
begin
   ///*  월별급여 TABLE을 읽는다 */
   with Query2 do
   begin
      Sql.Clear;
      Sql.Add('     SELECT      SUBSTRING(PY_DT,1,6)         tem_str           ,   /*지급년월*/    ');
      Sql.Add('                 SUM(PY_T_SUM)                tmo_PY_T_SUM      ,   /*급여총액*/    ');
      Sql.Add('                 SUM(PYMT_HUND)               tmo_PYMT_HUND     ,   /*본봉100%*/    ');
      Sql.Add('                 SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉*/        ');
      Sql.Add('                            (PTM_PTMPY + PTM_OTPY) ELSE                         ');
      Sql.Add('                            PYMT_BON END)     tmo_PYMT_BON      ,   ');
      Sql.Add('                 SUM(DUTY_ALW + SP_C_ALW)     tmo_DUTY_ALW      ,   /*직책수당+별정직책*/  ');
      Sql.Add('                 SUM(JOB_ALW)                 tmo_JOB_ALW       ,   /*직무수당*/    ');
      Sql.Add('                 SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*진료수당*/    ');
      Sql.Add('                            0 ELSE                                         ');
      Sql.Add('                            TRT_ALW END)      tmo_TRT_ALW       ,                      ');
      Sql.Add('                 SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*지정진료수당*/');
      Sql.Add('                            0 ELSE                                        ');
      Sql.Add('                            PRTRT_ALW END)    tmo_PRTRT_ALW     ,                    ');
      Sql.Add('                 SUM(TECH_ALW + PROF_RSRCH)   tmo_TECH_ALW      ,   /*기술수당(교수직연구비)*/  ');
      Sql.Add('                 SUM(SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW      ,   /*별정수당+별정전문직*/     ');
      Sql.Add('                 SUM(SEC_ALW)                 tmo_SEC_ALW       ,   /*비서수당*/                ');
      Sql.Add('                 SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW      ,   /*정액수당(교수직치과성과급)*/  ');
      Sql.Add('                 SUM(LTERM_ALW)               tmo_LTERM_ALW     ,   /*장기근속수당*/   ');
      Sql.Add('                 SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW    ,   /*가계보조수당*/   ');
      Sql.Add('                 SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M   ,   /*급식보조비*/     ');
      Sql.Add('                 SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M   ,   /*교통보조비*/     ');
      Sql.Add('                 SUM(FAMLY_ALW)               tmo_FAMLY_ALW     ,   /*가족수당*/       ');
      Sql.Add('                 SUM(DNGR_ALW)                tmo_DNGR_ALW      ,   /*위험수당*/       ');
      Sql.Add('                 SUM(OTHER_PY1)               tmo_OTHER_PY1     ,   /*기타지급1*/      ');
      Sql.Add('                 SUM(OTHER_PY2)               tmo_OTHER_PY2     ,   /*기타지급2*/      ');
      Sql.Add('                 SUM(TEEN_FEE)                tmo_TEEN_FEE      ,   /*중고학자금*/     ');
      Sql.Add('                 SUM(UNIV_SPRT)               tmo_UNIV_SPRT     ,   /*대학학비보조*/   ');
      Sql.Add('                 SUM(PRMT_ALW + SP_P_ALW)     tmo_PRMT_ALW      ,   /*업무보조비+별정업무보조*/ ');
      Sql.Add('                 SUM(HOLI_ALW)                tmo_HOLI_ALW      ,   /*휴일근무수당*/   ');
      Sql.Add('                 SUM(OT_ALW)                  tmo_OT_ALW        ,   /*시간외수당*/     ');
      Sql.Add('                 SUM(NGT_ALW)                 tmo_NGT_ALW       ,   /*야근수당*/       ');
      Sql.Add('                 SUM(NNGT_ALW)                tmo_NNGT_ALW      ,   /*통상야근수당*/   ');
      Sql.Add('                 SUM(BNS)                     tmo_BNS           ,   /*상여금*/         ');
      Sql.Add('                 SUM(SPC_BNS)                 tmo_SPC_BNS       ,   /*특별상여금*/     ');
      Sql.Add('                 SUM(PTRAIN_MN)               tmo_PTRAIN_MN     ,   /*체력단련비*/     ');
      Sql.Add('                 SUM(ATT_ALW)                 tmo_ATT_ALW       ,   /*정근수당*/       ');
      Sql.Add('                 SUM(INCNTIV)                 tmo_INCNTIV       ,   /*성과급*/         ');
      Sql.Add('                 SUM(NOREST_ALW)              tmo_NOREST_ALW    ,   /*연월차수당*/     ');
      Sql.Add('                 SUM(TVAC_BON)                tmo_TVAC_BON      ,   /*명절휴가비*/     ');
      Sql.Add('                 SUM(RSRCH_ALW)               tmo_RSRCH_ALW     ,   /*연구보조비*/     ');
      Sql.Add('                 SUM(NT_TEACH_S)              tmo_NT_TEACH_S    ,   /*국고교원보조*/   ');
      Sql.Add('                 SUM(FX_EDU_S)                tmo_FX_EDU_S      ,   /*정액교육지원비*/ ');
      Sql.Add('                 SUM(DWOO_ALW)                tmo_DWOO_ALW      ,   /*대우수당*/ ');
      Sql.Add('                 SUM(TEXT_RSRCH)              tmo_TEXT_RSRCH    ,   /*교재연구비*/     ');
      Sql.Add('                 SUM(MNTR_ALW)                tmo_MNTR_ALW      ,   /*보건*/     ');
      Sql.Add('                 SUM(OTH2_ALW)                tmo_OTH2_ALW      ,   /*보건*/     ');
      Sql.Add('                 SUM(OTH_D_MN1)               tmo_OTH_D_MN1     ,   /*생휴*/     ');
      Sql.Add('                 SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW   ,   /*교재연구비*/     ');
      Sql.Add('                 SUM(TVAC_WKALW)              tmo_TVAC_WKALW        /*명절근무수당*/   ');
      Sql.Add('           FROM GBMOSALT                                                   ');
      Sql.Add('          WHERE 1 = 1 ');
      Sql.Add('            AND PY_DT >= ' + '''' + Trim(ADJMT_DT3) + '01''  AND PY_DT <= ' + '''' + Trim(ADJMT_DT2) +
         '''');
      Sql.Add('            AND ID = ' + '''' + Trim(Query1.FieldByName('trv_ID').AsString) + '''  ');
      Sql.Add('          GROUP BY SUBSTRING(PY_DT,1,6)                                  ');
      Sql.Add('          ORDER BY SUBSTRING(PY_DT,1,6) DESC                             ');
      m_Memo.Text := Sql.Text;
      Open;
   end;
   if Query2.RecordCount > 0 then
   begin
      with Query2 do
      begin
         First;
         while not Eof do
         begin
            tem_str := Query2.FieldByName('tem_str').AsString;
            tmo_PY_T_SUM := tmo_PY_T_SUM + Query2.FieldByName('tmo_PY_T_SUM').AsInteger;
            tmo_PYMT_HUND := tmo_PYMT_HUND + Query2.FieldByName('tmo_PYMT_HUND').AsInteger;
            tmo_PYMT_BON := tmo_PYMT_BON + Query2.FieldByName('tmo_PYMT_BON').AsInteger;
            tmo_DUTY_ALW := tmo_DUTY_ALW + Query2.FieldByName('tmo_DUTY_ALW').AsInteger;
            tmo_JOB_ALW := tmo_JOB_ALW + Query2.FieldByName('tmo_JOB_ALW').AsInteger;
            tmo_TRT_ALW := tmo_TRT_ALW + Query2.FieldByName('tmo_TRT_ALW').AsInteger;
            tmo_PRTRT_ALW := tmo_PRTRT_ALW + Query2.FieldByName('tmo_PRTRT_ALW').AsInteger;
            tmo_TECH_ALW := tmo_TECH_ALW + Query2.FieldByName('tmo_TECH_ALW').AsInteger;
            tmo_SPEC_ALW := tmo_SPEC_ALW + Query2.FieldByName('tmo_SPEC_ALW').AsInteger;
            tmo_SEC_ALW := tmo_SEC_ALW + Query2.FieldByName('tmo_SEC_ALW').AsInteger;
            tmo_FXMN_ALW := tmo_FXMN_ALW + Query2.FieldByName('tmo_FXMN_ALW').AsInteger;
            tmo_DWOO_ALW := tmo_DWOO_ALW + Query2.FieldByName('tmo_DWOO_ALW').AsInteger;
            tmo_LTERM_ALW := tmo_LTERM_ALW + Query2.FieldByName('tmo_LTERM_ALW').AsInteger;
            tmo_LVSPRT_ALW := tmo_LVSPRT_ALW + Query2.FieldByName('tmo_LVSPRT_ALW').AsInteger;
            tmo_MEAL_SPRT_M := tmo_MEAL_SPRT_M + Query2.FieldByName('tmo_MEAL_SPRT_M').AsInteger;
            tmo_TRAF_SPRT_M := tmo_TRAF_SPRT_M + Query2.FieldByName('tmo_TRAF_SPRT_M').AsInteger;
            tmo_FAMLY_ALW := tmo_FAMLY_ALW + Query2.FieldByName('tmo_FAMLY_ALW').AsInteger;
            tmo_DNGR_ALW := tmo_DNGR_ALW + Query2.FieldByName('tmo_DNGR_ALW').AsInteger;
            tmo_OTHER_PY1 := tmo_OTHER_PY1 + Query2.FieldByName('tmo_OTHER_PY1').AsInteger;
            tmo_OTHER_PY2 := tmo_OTHER_PY2 + Query2.FieldByName('tmo_OTHER_PY2').AsInteger;
            tmo_TEEN_FEE := tmo_TEEN_FEE + Query2.FieldByName('tmo_TEEN_FEE').AsInteger;
            tmo_UNIV_SPRT := tmo_UNIV_SPRT + Query2.FieldByName('tmo_UNIV_SPRT').AsInteger;
            tmo_PRMT_ALW := tmo_PRMT_ALW + Query2.FieldByName('tmo_PRMT_ALW').AsInteger;
            tmo_HOLI_ALW := tmo_HOLI_ALW + Query2.FieldByName('tmo_HOLI_ALW').AsInteger;
            tmo_OT_ALW := tmo_OT_ALW + Query2.FieldByName('tmo_OT_ALW').AsInteger;
            tmo_NGT_ALW := tmo_NGT_ALW + Query2.FieldByName('tmo_NGT_ALW').AsInteger;
            tmo_NNGT_ALW := tmo_NNGT_ALW + Query2.FieldByName('tmo_NNGT_ALW').AsInteger;
            tmo_BNS := tmo_BNS + Query2.FieldByName('tmo_BNS').AsInteger;
            tmo_SPC_BNS := tmo_SPC_BNS + Query2.FieldByName('tmo_SPC_BNS').AsInteger;
            tmo_PTRAIN_MN := tmo_PTRAIN_MN + Query2.FieldByName('tmo_PTRAIN_MN').AsInteger;
            tmo_ATT_ALW := tmo_ATT_ALW + Query2.FieldByName('tmo_ATT_ALW').AsInteger;
            tmo_INCNTIV := tmo_INCNTIV + Query2.FieldByName('tmo_INCNTIV').AsInteger;
            tmo_NOREST_ALW := tmo_NOREST_ALW + Query2.FieldByName('tmo_NOREST_ALW').AsInteger;
            tmo_TVAC_BON := tmo_TVAC_BON + Query2.FieldByName('tmo_TVAC_BON').AsInteger;
            tmo_RSRCH_ALW := tmo_RSRCH_ALW + Query2.FieldByName('tmo_RSRCH_ALW').AsInteger;
            tmo_NT_TEACH_S := tmo_NT_TEACH_S + Query2.FieldByName('tmo_NT_TEACH_S').AsInteger;
            tmo_FX_EDU_S := tmo_FX_EDU_S + Query2.FieldByName('tmo_FX_EDU_S').AsInteger;
            tmo_TEXT_RSRCH := tmo_TEXT_RSRCH + Query2.FieldByName('tmo_TEXT_RSRCH').AsInteger;
            tmo_TVAC_WKALW := tmo_TVAC_WKALW + Query2.FieldByName('tmo_TVAC_WKALW').AsInteger;
            tmo_COO_TRT_ALW := tmo_COO_TRT_ALW + Query2.FieldByName('tmo_COO_TRT_ALW').AsInteger;
            tmo_OTH2_ALW := tmo_OTH2_ALW + Query2.FieldByName('tmo_OTH2_ALW').AsInteger;
            tmo_MNTR_ALW := tmo_MNTR_ALW + Query2.FieldByName('tmo_MNTR_ALW').AsInteger;
            tmo_OTH_D_MN1 := tmo_OTH_D_MN1 + Query2.FieldByName('tmo_OTH_D_MN1').AsInteger;
            Next;
         end;
      end;
   end;
   ///***** 임시산정 *****/
   if (PRO_GB = 0) then
   begin
      ///* 본봉 및 급여총액 재계산 */
      ///*fn_get_jikho();*/
      // 평균급여
      // 본봉 + 직책 + 장기근속 + 가계보조 + 기술 + 위험 + 급식 + 교통 + 감사 + 대우 + 휴일 +
      // 시간외 + 통상야근 + 야간가산 + 보건 + 출납 +

      WK_COM1 := tmo_SEC_ALW + tmo_FAMLY_ALW + tmo_OTHER_PY1 + tmo_OTHER_PY2 + tmo_TEEN_FEE +
         tmo_UNIV_SPRT + tmo_PRMT_ALW + tmo_HOLI_ALW + tmo_OT_ALW + tmo_NGT_ALW +
         tmo_NNGT_ALW + tmo_TVAC_WKALW + tmo_BNS + tmo_SPC_BNS + tmo_PTRAIN_MN +
         tmo_ATT_ALW + tmo_INCNTIV + tmo_NOREST_ALW + tmo_TVAC_BON;

      ///* 연월차 */
      if (trv_JOBTYPE1_CD = '1') then
      begin
         wk_idn := (WK_RTMYY - WK_ENTYY - 2) + 10 + 12;

         WK_COM1 := tmo_SEC_ALW + tmo_FAMLY_ALW + tmo_OTHER_PY1 + tmo_OTHER_PY2 + tmo_TEEN_FEE +
            tmo_UNIV_SPRT + tmo_PRMT_ALW + tmo_HOLI_ALW + tmo_OT_ALW + tmo_NGT_ALW +
            tmo_NNGT_ALW + tmo_TVAC_WKALW + tmo_BNS + tmo_SPC_BNS + tmo_PTRAIN_MN +
            tmo_ATT_ALW + tmo_INCNTIV + tmo_NOREST_ALW + tmo_TVAC_BON;

         WK_COM2 := tmo_PY_T_SUM - WK_COM1;
         WK_COM2 := (WK_COM2 / 23.0) * wk_idn;
         WK_COM2 := WK_COM2 * 1.5;

         trv_T_SALARY := tmo_PYMT_BON;
         trv_T_PY_MON := 1;
      end
      else if (trv_JOBTYPE1_CD = '3') then
      begin
         WK_COM1 := tmo_TRT_ALW + tmo_PRTRT_ALW + tmo_TECH_ALW + tmo_FXMN_ALW + tmo_LTERM_ALW +
            tmo_FAMLY_ALW + tmo_OTHER_PY1 + tmo_TEEN_FEE + tmo_UNIV_SPRT + tmo_PRMT_ALW +
            tmo_TVAC_BON + tmo_NT_TEACH_S;
      end
      else if (trv_JOBTYPE1_CD = '4') then
      begin
         ///***** 급여 금액, 월수 누적 *****/
         trv_T_SALARY := tmo_PY_T_SUM;
         trv_T_PY_MON := 1;
      end
      else
      begin
         WK_COM1 := tmo_SEC_ALW + tmo_FXMN_ALW + tmo_FAMLY_ALW + tmo_OTHER_PY1 + tmo_OTHER_PY2 +
            tmo_TEEN_FEE + tmo_UNIV_SPRT + tmo_PRMT_ALW + tmo_BNS + tmo_SPC_BNS +
            tmo_PTRAIN_MN + tmo_ATT_ALW + tmo_INCNTIV + tmo_TVAC_BON;
         ///***** 급여 금액, 월수 누적 *****/
         //trv_T_SALARY := tmo_PY_T_SUM - WK_COM1;
         trv_T_SALARY := tmo_PYMT_BON;
         trv_T_PY_MON := 1;
      end;

      ///***** 급여 : 제수당 금액 더함 *****/
      trv_T_SALARY := trv_T_SALARY + Trunc(PLUS_MONY);

      if (trv_JOBTYPE_CD = '13') then
         WK_BNS1 := tmo_PYMT_BON
      else
      begin
         WK_BNS1 := tmo_PYMT_BON +
            tmo_DUTY_ALW;
         //tmo_JOB_ALW;
      end;

      if (trv_JOBTYPE_CD = '4') or (trv_JOBTYPE_CD = '23') then
      begin
         WK_BNS1 := tmo_PYMT_BON;
         WK_BNS2 := tmo_PYMT_BON * 2.5;

         wk_idn := WK_RTMYY - WK_ENTYY;

         if (wk_idn = 0) then
            WK_COM4 := tmo_PYMT_BON * 0.5
         else
         begin
            if (wk_idn > 10) then
               WK_COM4 := tmo_PYMT_BON
            else
            begin
               wk_idn := (wk_idn * 5) + 50;
               WK_COM4 := tmo_PYMT_BON * wk_idn;
               WK_COM4 := WK_COM4 / 100;
            end;
         end;
         WK_COM4 := WK_COM4 * 2;
      end
      else
      begin
         WK_BNS2 := (tmo_PYMT_BON + tmo_JOB_ALW) * 2;
         //WK_BNS2 := (tmo_PYMT_HUND + tmo_JOB_ALW) * 2;
         if (trv_JOBTYPE1_CD = '4') then
            WK_BNS2 := WK_BNS2 + 100000
         else
            WK_BNS2 := WK_BNS2 + 150000;
         WK_BNS2 := WK_BNS2 + (tmo_PYMT_BON * 0.5);
         //WK_BNS2 := WK_BNS2 + (tmo_PYMT_HUND * 0.5);
      end;

      if (trv_JOBTYPE_CD = '14') or
         (trv_JOBTYPE_CD = '15') or
         (trv_JOBTYPE_CD = '16') then
      begin
         WK_BNS1 := WK_BNS1 * 5;
         WK_BNS1 := (WK_BNS1 + WK_BNS2) / 12;

         ///***** 상여 금액, 월수 누적 *****/
         trv_T_B := (Trunc(WK_BNS1));
         trv_T_B_MON := 1;
      end
      else
      begin
         if (trv_JOBTYPE1_CD = '1') then
            WK_BNS1 := (WK_BNS1 * 5) + WK_COM2
         else
            WK_BNS1 := (WK_BNS1 * 4) + WK_COM4;

         WK_BNS1 := tmo_PYMT_BON;
         WK_BNS2 := Return_NOREST_ALW(trv_ID, IntToStr(StrToInt(Copy(ADJMT_DT1, 1, 4)) + 1))
            + Trunc(tmo_PYMT_BON * 2.5) + tmo_PYMT_BON + Trunc(tmo_PYMT_BON * 2.5) + (Trunc(tmo_PYMT_BON * 0.5) +
            400000) + 300000;
         //   정기상여               //특별상여       //가계지원비                  //효도휴가                         //대민지원
         WK_BNS1 := Trunc((WK_BNS1 + WK_BNS2) / 12);

         ///***** 상여 금액, 월수 누적 *****/
         trv_T_B := (Trunc(WK_BNS1));
         trv_T_B_MON := 1;
      end;
   end
      ///***** 정규산정 *****/
   else if (PRO_GB = 1) then
   begin
      if (trv_JOBTYPE_CD = '13') then
         WK_COM1 := tmo_BNS + tmo_PTRAIN_MN + tmo_ATT_ALW
      else
      begin
         WK_COM1 := tmo_BNS + tmo_SPC_BNS + tmo_PTRAIN_MN + tmo_ATT_ALW +
            tmo_INCNTIV + tmo_TVAC_BON;
      end;
      ///***** 상여 금액, 월수 누적 *****/
      trv_T_B := trv_T_B + Trunc(WK_COM1);
      trv_T_B_MON := trv_T_B_MON + 1;

      ///* 임상교수직 */
      if (trv_JOBTYPE_CD = '13') then
      begin
         if (Copy(tem_str, 5, 2) = '11') or (Copy(tem_str, 5, 2) = '12') then
         begin
            WK_COM1 := tmo_TECH_ALW + tmo_FXMN_ALW + tmo_TRAF_SPRT_M + tmo_FAMLY_ALW +
               tmo_TEEN_FEE + tmo_PRMT_ALW + tmo_BNS + tmo_PTRAIN_MN +
               tmo_ATT_ALW + tmo_TVAC_BON + tmo_NT_TEACH_S + tmo_TEXT_RSRCH;
            WK_COM1 := tmo_PY_T_SUM - WK_COM1;

            if (Copy(tem_str, 5, 2) = '12') then
               WK_COM1 := WK_COM1 - (tmo_TRT_ALW / 2) - (tmo_PRTRT_ALW / 2);

            ///***** 급여 금액, 월수 누적 *****/
            trv_T_SALARY := Trunc(WK_COM1);
            trv_T_PY_MON := 1;
         end;
      end
         ///* 임상교수외 */
      else
      begin
         if (Copy(tem_str, 5, 2) = '10') or
            (Copy(tem_str, 5, 2) = '11') or
            (Copy(tem_str, 5, 2) = '12') then
         begin
            WK_COM1 := tmo_FAMLY_ALW + tmo_TEEN_FEE + tmo_UNIV_SPRT + tmo_PRMT_ALW + tmo_BNS +
               tmo_SPC_BNS + tmo_PTRAIN_MN + tmo_ATT_ALW + tmo_INCNTIV + tmo_TVAC_BON;
            WK_COM1 := tmo_PY_T_SUM - WK_COM1;

            ///***** 급여 금액, 월수 누적 *****/
            trv_T_SALARY := trv_T_SALARY + Trunc(WK_COM1);
            trv_T_PY_MON := trv_T_PY_MON + 1;
         end;
      end;
   end;

   ///***** 정규산정 연월차 *****/
   if (PRO_GB = 1) then
   begin
      with Query3 do
      begin
         Sql.Clear;
         Sql.Add('  SELECT  SUBSTRING(PY_DT,1,6) PY_DT, /*지급년월*/     ');
         Sql.Add('          SUM(NOREST_ALW)   NOREST_ALW  /*연월차수당*/ ');
         Sql.Add('  FROM  GBMOSALT                                       ');
         Sql.Add('  WHERE  PY_DT LIKE CONVERT(CHAR, CONVERT(INTEGER,SUBSTRING(:ADJMT_DT2,1,4)) + 1) ||''01%'' ');
         Sql.Add('    AND  ID = :ID                  ');
         Sql.Add('  GROUP  BY SUBSTRING(PY_DT,1,6)  ');
         Parameters.ParamByName('ID').Value := trv_ID;
         Parameters.ParamByName('ADJMT_DT2').Value := ADJMT_DT2;
         //m_Memo.Text := '';
         //m_Memo.Text := Sql.Text;
         Open;
      end;
      ///***** 상여 : 연월차 더함 *****/
      if Query3.RecordCount > 0 then
         trv_T_B := trv_T_B + Trunc(Query3.FieldByName('NOREST_ALW').AsFloat);
   end;
end;

///*----------------------------------------------------------------------------*
// *    임상교수 외       퇴직금 계산                                           *
// *----------------------------------------------------------------------------*/

procedure calc_ret_1;
var
   i_temp: LongInt;
   n_TempWOK, n_WOK_ACYEAR, n_WOK_ACYEAR_TMP: LongInt;
   nTemp2, nTemp1: Double;
begin
   i_temp := 0;
   if (PRO_GB = 1) then //정규..
   begin
      ///* 평균 급여 & 상여 */
      if (trv_T_PY_MON > 0) then
         trv_T_SALARY := Trunc(trv_T_SALARY / trv_T_PY_MON);
      trv_T_B := Trunc(trv_T_B / 12);
   end;
   trv_T_SALARY := (trv_T_SALARY);
   trv_T_B := (trv_T_B);
   ///* 평균임금 */
   i_temp := tmo_DUTY_ALW + tmo_LVSPRT_ALW + tmo_TECH_ALW + tmo_DNGR_ALW + tmo_MEAL_SPRT_M + tmo_TRAF_SPRT_M +
      tmo_AUDT_ALW +
      tmo_DWOO_ALW + tmo_HOLI_ALW + tmo_OT_ALW + tmo_NNGT_ALW + tmo_COO_TRT_ALW + tmo_OTH2_ALW + tmo_MNTR_ALW;

   //tmo_DUTY_ALW  + tmo_LVSPRT_ALW + tmo_TECH_ALW + tmo_DNGR_ALW +  tmo_MEAL_SPRT_M + tmo_TRAF_SPRT_M +  tmo_AUDT_ALW +
   //tmo_DWOO_ALW  + tmo_HOLI_ALW   + tmo_OT_ALW   + tmo_NNGT_ALW  + tmo_COO_TRT_ALW +  tmo_OTH2_ALW +  tmo_MNTR_ALW;

   trv_AVR_SALARY := trv_T_SALARY + trv_T_B + i_temp;

   ///* 누적 년수 */
   trv_A_YR := WOK_YEAR;
   ///* 누진 월수 */
   trv_A_MON := WOK_MON;

   ///* 누적년수에 해당하는 퇴직요율 가져오기 */
   with Query3 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) +
         ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR     , /* 근속년수        */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) +
         ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW    , /* 요율차이        */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) +
         ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW     , /* 퇴직금요율      */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) +
         ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR2    , /* 근속년수   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) +
         ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW2   , /* 요율차이   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) +
         ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW2      /* 퇴직금요율 Next */  ');
      Sql.Add('   FROM  GBRETLWT                      ');
      Sql.Add(' WHERE  SERV_YR = ' + '' + IntToStr(WOK_YEAR) + '  ');
      Sql.Add('    OR  SERV_YR = ' + '' + IntToStr(WOK_YEAR + 1) + ' ');
      //m_Memo.Text := '';
      //m_Memo.Text := Sql.Text;
      Open;

      trw_SERV_YR := FieldByName('trw_SERV_YR').AsInteger;
      trw_DIFF_LAW := FieldByName('trw_DIFF_LAW').AsFloat;
      trw_RET_LAW := FieldByName('trw_RET_LAW').AsFloat;
      trw_SERV_YR2 := FieldByName('trw_SERV_YR2').AsInteger;
      trw_DIFF_LAW2 := FieldByName('trw_DIFF_LAW2').AsFloat;
      trw_RET_LAW2 := FieldByName('trw_RET_LAW2').AsFloat;

   end;

   if (trv_JOBTYPE_CD = '01') or
      (trv_JOBTYPE_CD = '02') or
      (trv_JOBTYPE_CD = '03') then
   begin
      trv_RET_PY := (trv_AVR_SALARY * trw_SERV_YR) * 3;

      if (WOK_MON > 0) then
         WK_COM1 := (trv_AVR_SALARY * WOK_MON / 12.0) * 3
      else
         WK_COM1 := 0;
   end
   else
   begin
      trv_RET_PY := Trunc(trv_AVR_SALARY * trw_RET_LAW);

      if (WOK_MON > 0) then
      begin
         WOK_RATE := trw_DIFF_LAW2;
         WK_COM1 := trv_AVR_SALARY / 12.0 * WOK_MON * WOK_RATE;
      end
      else
         WK_COM1 := 0;
   end;

   ///* 퇴직요율 */
   trv_RETMN_APP := trw_RET_LAW;
   ///* 퇴직금 */
   trv_RET_PY := Trunc(trv_RET_PY + WK_COM1);

   ///***** 퇴직수당 = 평균임금 * 누진년수 * 10% *****/

   ///* 시간제는 퇴직수당을 계산하지 않음 */
   if (trv_JOBTYPE1_CD = '4') then
      trv_RET_ALW := 0
   else
   begin
      //퇴직 수당 = 평균임금 * 누적연수
      n_TempWOK := 0;
      n_WOK_ACYEAR := 0;
      n_WOK_ACYEAR_TMP := 0;
      nTemp1 := 0;
      n_TempWOK := Trunc(trv_RG_YEAR * 12) + trv_RG_MON;
      n_WOK_ACYEAR := Trunc((n_TempWOK) / 12);
      n_WOK_ACYEAR_TMP := Trunc(n_TempWOK / 12) * 100;
      nTemp1 := Trunc(trv_AVR_SALARY * n_WOK_ACYEAR);
      //nTemp1 := Trunc((trv_AVR_SALARY * n_WOK_ACYEAR_TMP) / 100);
      trv_RET_ALW := Round(nTemp1);

      nTemp1 := 0;
      if (n_WOK_ACYEAR > 0) and (n_WOK_ACYEAR < 5) then
      begin
         nTemp1 := 0;
         nTemp1 := Trunc(trv_RET_ALW * 0.1);
         trv_RET_ALW_APP := 10;
      end
      else if (n_WOK_ACYEAR >= 5) and (n_WOK_ACYEAR < 10) then
      begin
         nTemp1 := 0;
         nTemp1 := Trunc(trv_RET_ALW * 0.35);
         trv_RET_ALW_APP := 35;
      end
      else if (n_WOK_ACYEAR >= 10) and (n_WOK_ACYEAR < 15) then
      begin
         nTemp1 := 0;
         nTemp1 := Trunc(trv_RET_ALW * 0.45);
         trv_RET_ALW_APP := 45;
      end
      else if (n_WOK_ACYEAR >= 15) and (n_WOK_ACYEAR < 20) then
      begin
         nTemp1 := 0;
         nTemp1 := Trunc(trv_RET_ALW * 0.5);
         trv_RET_ALW_APP := 50;
      end
      else if (n_WOK_ACYEAR >= 20) then
      begin
         nTemp1 := 0;
         nTemp1 := Trunc(trv_RET_ALW * 0.6);
         trv_RET_ALW_APP := 60;
      end;
      trv_RET_ALW := Round(nTemp1);

      if Copy(ADJMT_DT, 1, 4) <= '2005' then
         nTemp2 := 0.9
      else
         nTemp2 := 1;

      nTemp1 := 0;
      nTemp1 := Trunc(trv_RET_ALW * nTemp2);
      trv_RET_ALW := Trunc(nTemp1);
   end;

   (*
         if (trv_A_YR > 0) and (trv_A_YR < 5) then
         begin
            trv_RET_ALW := Trunc((trv_RET_ALW * 10) / 100);
            trv_RET_ALW_APP := 10;
         end
         else if (trv_A_YR >= 5) and (trv_A_YR < 10) then
         begin
            trv_RET_ALW := Trunc((trv_RET_ALW * 35) / 100);
            trv_RET_ALW_APP := 35;
         end
         else if (trv_A_YR >= 10) and (trv_A_YR < 15) then
         begin
            trv_RET_ALW := Trunc((trv_RET_ALW * 45) / 100);
            trv_RET_ALW_APP := 45;
         end
         else if (trv_A_YR >= 15) and (trv_A_YR < 20) then
         begin
            trv_RET_ALW := Trunc((trv_RET_ALW * 50) / 100);
            trv_RET_ALW_APP := 50;
         end
         else if (trv_A_YR >= 20) then
         begin
            trv_RET_ALW := Trunc((trv_RET_ALW * 60) / 100);
            trv_RET_ALW_APP := 60;
         end;

         trv_RET_ALW := Trunc(trv_RET_ALW * 0.1);
         trv_RET_ALW := (trv_RET_ALW + 5);
      end;

      { printf("누적년수       = %d\n",trv_A_YR);
       printf("누적월수       = %d\n",trv_A_MON);
       printf("퇴직금적용율   = %3.1f\n",trv_RETMN_APP);
       printf("퇴직수당지급율 = %d\n",trv_RET_ALW_APP);
       printf("평균임금       = %ld\n",trv_AVR_SALARY);
       printf("퇴직수당       = %ld\n",trv_RET_ALW);
       printf("퇴직금         = %ld\n",trv_RET_PY);}
      *)
end;

///*----------------------------------------------------------------------------*
// *    임상교수 - 1995-12-31까지       퇴직금 계산                             *
// *----------------------------------------------------------------------------*/

procedure calc_ret_2_1;
begin
   if (PRO_GB = 1) then
   begin
      ///* 평균 급여 & 상여 */
      if (trv_T_PY_MON > 0) then
         trv_T_SALARY := Trunc(trv_T_SALARY / trv_T_PY_MON);
      trv_T_B := Trunc(trv_T_B / 12);
   end;
   trv_T_SALARY := (trv_T_SALARY);
   trv_T_B := (trv_T_B);
   ///* 평균임금 */
   trv_AVR_SALARY := trv_T_SALARY + trv_T_B;
   ///* 퇴직일을 19951231로 Setting */
   WK_RTMYMD := 19951231;
   WK_RTMYM := 199512;
   WK_RTMYY := 1995;
   WK_RTMMM := 12;
   WK_RTMDD := 31;

   ///* 누적 년수 */
   WOK_YEAR := WK_RTMYY - WK_ENTYY;
   ///* 누진 월수 */
   WOK_MON := 12 - WK_ENTMM + 1;

   if (WOK_MON > 5) then
   begin
      WOK_YEAR := WOK_YEAR + 1;
      WOK_MON := 0;
   end;

   ///* 누적년수에 해당하는 퇴직요율 가져오기 */
   with Query3 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) +
         ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR, /* 근속년수        */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) +
         ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW, /* 요율차이        */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) +
         ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW, /* 퇴직금요율      */   ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) +
         ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR2, /* 근속년수   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) +
         ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW2, /* 요율차이   Next */  ');
      Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) +
         ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW2  /* 퇴직금요율 Next */  ');
      Sql.Add('   FROM  GBRETLWT                      ');
      Sql.Add(' WHERE  SERV_YR = ' + '' + IntToStr(WOK_YEAR) + '           ');
      Sql.Add('    OR  SERV_YR = ' + '' + IntToStr(WOK_YEAR + 1) + '           ');
      //m_Memo.Text := '';
      //m_Memo.Text := Sql.Text;
      Open;
      trw_SERV_YR := FieldByName('trw_SERV_YR').AsInteger;
      trw_DIFF_LAW := FieldByName('trw_DIFF_LAW').AsFloat;
      trw_RET_LAW := FieldByName('trw_RET_LAW').AsFloat;
      trw_SERV_YR2 := FieldByName('trw_SERV_YR2').AsInteger;
      trw_DIFF_LAW2 := FieldByName('trw_DIFF_LAW2').AsFloat;
      trw_RET_LAW2 := FieldByName('trw_RET_LAW2').AsFloat;

   end;

   WOK1_ETIPAY := trv_AVR_SALARY * trw_RET_LAW;

   if (WOK_MON > 0) then
      WK_COM1 := trv_AVR_SALARY * WOK_MON / 12.0 * trw_DIFF_LAW2
   else
      WK_COM1 := 0;

   WOK1_ETIPAY := (WOK1_ETIPAY + WK_COM1);

   ///* 퇴직요율 */
   trv_RETMN_APP := trw_RET_LAW;
end;

///*----------------------------------------------------------------------------*
// *    임상교수 - 1996-01-01부터       퇴직금 계산                             *
// *----------------------------------------------------------------------------*/

procedure calc_ret_2_2;
begin
   ///* 입사일 및 퇴직일 변수 할당  */
   fn_get_in_ret;

   WOK_YEAR := WK_RTMYY - WK_ENTYY;
   WOK_MON := 12 - WK_ENTMM + 1;

   if (WOK_MON > 5) then
   begin
      WOK_YEAR := WOK_YEAR + 1;
      WOK_MON := 0;
   end;

   ///* 누적 년수 */
   Query1.Edit;
   trv_A_YR := WOK_YEAR;
   ///* 누진 월수 */
   trv_A_MON := WOK_MON;

   ///* 근무일수 계산 */
   fn_get_work_days_1;

   WOK_TERM := WOK_TERM - 1;

   WOK2_ETIPAY := trv_AVR_SALARY * WOK_TERM / 365;
   WOK2_ETIPAY := (WOK2_ETIPAY);

   ///* 퇴직금 */
   trv_RET_PY := Trunc(WOK1_ETIPAY + WOK2_ETIPAY);

   ///***** 퇴직수당 = 평균임금 * 누진년수 * 10% *****/

   trv_RET_ALW := trv_AVR_SALARY * trv_A_YR;

   if (trv_A_YR > 0) and (trv_A_YR < 5) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 10) / 100);
      trv_RET_ALW_APP := 10;
   end
   else if (trv_A_YR >= 5) and (trv_A_YR < 10) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 35) / 100);
      trv_RET_ALW_APP := 35;
   end
   else if (trv_A_YR >= 10) and (trv_A_YR < 15) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 45) / 100);
      trv_RET_ALW_APP := 45;
   end
   else if (trv_A_YR >= 15) and (trv_A_YR < 20) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 50) / 100);
      trv_RET_ALW_APP := 50;
   end
   else if (trv_A_YR >= 20) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 60) / 100);
      trv_RET_ALW_APP := 60;
   end;

   trv_RET_ALW := Trunc(trv_RET_ALW * 0.1);
   trv_RET_ALW := Cut_10(trv_RET_ALW + 5);
   {printf("임상교수 95이전 입사자 누적년수       = %d\n",trv_A_YR);
   printf("임상교수 95이전 입사자 누적월수       = %d\n",trv_A_MON);
   printf("임상교수 95이전 입사자 퇴직금적용율   = %3.1f\n",trv_RETMN_APP);
   printf("임상교수 95이전 입사자 퇴직수당지급율 = %d\n",trv_RET_ALW_APP);
   printf("임상교수 95이전 입사자 평균임금       = %ld\n",trv_AVR_SALARY);
   printf("임상교수 95이전 입사자 퇴직수당       = %ld\n",trv_RET_ALW);
   printf("임상교수 95이전 입사자 95이전퇴직금   = %ld\n",WOK1_ETIPAY);
   printf("임상교수 95이전 입사자 96이후퇴직금   = %ld\n",WOK2_ETIPAY);
   printf("임상교수 95이전 입사자 퇴직금         = %ld\n",trv_RET_PY);}
end;

///*----------------------------------------------------------------------------*
// *    임상교수 - 1996-01-01이후 입사자     퇴직금 계산                        *
// *----------------------------------------------------------------------------*/

procedure calc_ret_3;
begin
   if (PRO_GB = 1) then
   begin
      ///* 평균 급여 & 상여 */
      if (trv_T_PY_MON > 0) then
         trv_T_SALARY := Trunc(trv_T_SALARY / trv_T_PY_MON);
      trv_T_B := Trunc(trv_T_B / 12);
   end;
   trv_T_SALARY := (trv_T_SALARY);
   trv_T_B := (trv_T_B);
   ///* 평균임금 */
   trv_AVR_SALARY := trv_T_SALARY + trv_T_B;

   WOK_YEAR := WK_RTMYY - WK_ENTYY;
   WOK_MON := 12 - WK_ENTMM + 1;

   if (WOK_MON > 5) then
   begin
      WOK_YEAR := WOK_YEAR + 1;
      WOK_MON := 0;
   end;

   ///* 누적 년수 */
   trv_A_YR := WOK_YEAR;
   ///* 누진 월수 */
   trv_A_MON := WOK_MON;

   ///* 근무일수 계산 */
   fn_get_work_days_2;

   WOK_TERM := WOK_TERM - 1;

   WOK2_ETIPAY := trv_AVR_SALARY * WOK_TERM / 365;
   WOK2_ETIPAY := (WOK2_ETIPAY);

   ///* 퇴직금 */
   trv_RET_PY := Trunc(WOK2_ETIPAY);

   ///***** 퇴직수당 = 평균임금 * 누진년수 * 10% *****/

   trv_RET_ALW := trv_AVR_SALARY * trv_A_YR;

   if (trv_A_YR > 0) and (trv_A_YR < 5) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 10) / 100);
      trv_RET_ALW_APP := 10;
   end
   else if (trv_A_YR >= 5) and (trv_A_YR < 10) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 35) / 100);
      trv_RET_ALW_APP := 35;
   end
   else if (trv_A_YR >= 10) and (trv_A_YR < 15) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 45) / 100);
      trv_RET_ALW_APP := 45;
   end
   else if (trv_A_YR >= 15) and (trv_A_YR < 20) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 50) / 100);
      trv_RET_ALW_APP := 50;
   end
   else if (trv_A_YR >= 20) then
   begin
      trv_RET_ALW := Trunc((trv_RET_ALW * 60) / 100);
      trv_RET_ALW_APP := 60;
   end;

   trv_RET_ALW := Trunc(trv_RET_ALW * 0.1);
   trv_RET_ALW := Cut_10(trv_RET_ALW + 5);
   {printf("임상교수 96이후 입사자 누적년수       = %d\n",trv_A_YR);
   printf("임상교수 96이후 입사자 누적월수       = %d\n",trv_A_MON);
   printf("임상교수 96이후 입사자 퇴직금적용율   = %3.1f\n",trv_RETMN_APP);
   printf("임상교수 96이후 입사자 퇴직수당지급율 = %d\n",trv_RET_ALW_APP);
   printf("임상교수 96이후 입사자 평균임금       = %ld\n",trv_AVR_SALARY);
   printf("임상교수 96이후 입사자 퇴직수당       = %ld\n",trv_RET_ALW);
   printf("임상교수 96이후 입사자 퇴직금         = %ld\n",trv_RET_PY);}
end;

///*----------------------------------------------------------------------------*
// *     직무급본봉 및 호봉급본봉 산정 (본봉 및 급여총액 재계산)                *
// *----------------------------------------------------------------------------*/

procedure fn_get_jikho;
var
   hund_bon_diff: double;
begin
   with Query3 do
   begin
      Sql.Clear;
      sql.Add('  SELECT  ITM_MN tem_JIK_BON ');
      sql.Add('  FROM  GBPYNMMT             ');
      sql.Add('  WHERE  ITM_LAR_CD = ''EA'' ');
      sql.Add('    AND  ITM_SMA_CD = ' + '''' + Trim(trv_POSRK_CD) + ''' ');
      Open;
   end;
   if (trv_JOBTYPE_CD = '01') or
      (trv_JOBTYPE_CD = '02') or
      (trv_JOBTYPE_CD = '03') or
      (trv_JOBTYPE_CD = '04') or
      (trv_JOBTYPE_CD = '31') or
      (trv_JOBTYPE_CD = '32') or
      (trv_JOBTYPE_CD = '33') or
      (trv_JOBTYPE_CD = '34') or
      (trv_JOBTYPE_CD = '35') or
      (trv_JOBTYPE_CD = '36') or
      (trv_JOBTYPE_CD = '37') or
      (trv_JOBTYPE_CD = '38') or
      (trv_JOBTYPE_CD = '47') or
      (trv_JOBTYPE_CD = '71') or
      (trv_JOBTYPE_CD = '72') or
      (trv_JOBTYPE_CD = '73') or
      (trv_JOBTYPE_CD = '74') or
      (trv_JOBTYPE_CD = '75') or
      (trv_JOBTYPE_CD = '76') or
      (trv_JOBTYPE_CD = '77') then
      tem_CODE_GB := '1' ///*일반직종인 경우*/
   else if (trv_JOBTYPE_CD = '40') or
      (trv_JOBTYPE_CD = '43') or
      (trv_JOBTYPE_CD = '48') or
      (trv_JOBTYPE_CD = '81') then
      tem_CODE_GB := '2' ///*운영기능 직종인 경우*/
   else if (trv_JOBTYPE_CD = '13') or
      (trv_JOBTYPE_CD = '23') or
      (trv_JOBTYPE_CD = '80') then
      tem_CODE_GB := '3'; ///*임상교수 직종인 경우*/

   if (trv_NEW_PYSTEP) = '' then
      Exit;

   with Query4 do
   begin
      Sql.Clear;
      sql.Add(' SELECT  ITM_MN  tem_HO_BON ');
      sql.Add(' FROM  GBPYNMMT             ');
      sql.Add(' WHERE  ITM_LAR_CD = ''EB'' ');
      sql.Add('   AND  ITM_SMA_CD = ' + '''' + Trim(tem_CODE_GB) + ''' ||' + '''' + Trim(trv_NEW_PYSTEP) + ''' ');
      Open;
   end;

   Query2.Edit;
   hund_bon_diff := tmo_PYMT_HUND - tmo_PYMT_BON;
   tmo_PY_T_SUM := tmo_PY_T_SUM -
      (tmo_PYMT_HUND +
      tmo_JOB_ALW);
   tmo_JOB_ALW := 0;

   ///* 본봉 100% */
   tmo_PYMT_HUND := Trunc(Query3.FieldByName('tem_JIK_BON').AsFloat + Query4.FieldByName('tem_HO_BON').AsFloat);
   ///* 본봉 */
   tmo_PYMT_BON := Trunc(tmo_PYMT_HUND - hund_bon_diff);
   ///* 급여 총액 */
   tmo_PY_T_SUM := tmo_PY_T_SUM + tmo_PYMT_HUND;
   Query2.Post;
end;

///*----------------------------------------------------------------------------*
// *    임상교수     근무일수 Check 1 - (96년 전 입사자의 96년 이후의 근무일수) *
// *----------------------------------------------------------------------------*/

procedure fn_get_work_days_1;
begin
   ///* 입사일자 및 퇴직일 변수에 할당 */
   fn_get_in_ret;

   ///* 입사일자를 19960101로 Setting */
   WK_ENTYMD := 19960101;
   WK_ENTYM := 199601;
   WK_ENTYY := 1996;
   WK_ENTMM := 1;
   WK_ENTDD := 1;

   if (WK_ENTYMD = WK_RTMYMD) then
   begin
      WOK_TERM := 0;
      exit;
   end;

   WOK_TERM := WK_RTMDD;

   if (WK_ENTYM = WK_RTMYM) then
   begin
      WOK_TERM := WOK_TERM - WK_ENTDD + 1;
      exit;
   end;

   ///* 근무일수 구하기 */
   //for ( ; WK_ENTYY < WK_RTMYY || WK_ENTMM < WK_RTMMM; WK_ENTMM++ )
   while (WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM) do
   begin
      fn_get_days();

      if (WK_ENTMM = 12) then
      begin
         WK_ENTYY := WK_ENTYY + 1;
         WK_ENTMM := 0;
      end;
      WK_ENTMM := WK_ENTMM + 1;
   end;

   WOK_TERM := WOK_TERM - WK_ENTDD + 1;
end;

///*----------------------------------------------------------------------------*
// *    임상교수     근무일수 Check 2 - (96년 이후 입사자의 근무일수)           *
// *----------------------------------------------------------------------------*/

procedure fn_get_work_days_2;
begin
   ///* 입사일자 및 퇴직일 변수에 할당 */
   fn_get_in_ret;

   if (WK_ENTYMD = WK_RTMYMD) then
   begin
      WOK_TERM := 0;
      exit;
   end;

   WOK_TERM := WK_RTMDD;

   if (WK_ENTYM = WK_RTMYM) then
   begin
      WOK_TERM := WOK_TERM - WK_ENTDD + 1;
      exit;
   end;

   ///* 근무일수 구하기 */
   //for ( ; WK_ENTYY < WK_RTMYY || WK_ENTMM < WK_RTMMM; WK_ENTMM++ )
   while (WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM) do
   begin
      fn_get_days;

      if (WK_ENTMM = 12) then
      begin
         WK_ENTYY := WK_ENTYY + 1;
         WK_ENTMM := 0;
      end;
      WK_ENTMM := WK_ENTMM + 1;
   end;

   WOK_TERM := WOK_TERM - WK_ENTDD + 1;
end;

///*----------------------------------------------------------------------------*
// *    임상교수    근무일수 Check - 해당월의 일수 구하기                       *
// *----------------------------------------------------------------------------*/

procedure fn_get_days;
begin
   //int dd[] = {0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31}

   if ((WK_ENTYY mod 4) = 0) and ((WK_ENTYY mod 100) <> 0) or ((WK_ENTYY mod 400) = 0) then
      dd[2] := 29;

   WOK_TERM := WOK_TERM + dd[WK_ENTMM];
end;

///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/

procedure fn_get_in_ret;
var
   Start_Date: string;
   T_Work_Month, Temp_Month: Integer;
   PG_Date1, PG_Date2: string;
   PG_SDate1, PG_SDate2: string; //정산시작일자
   Half_Date: string;
begin
   PG_Date1 := '';
   PG_Date2 := '';
   PG_SDate1 := ''; {퇴직금정산시작일자}
   PG_SDate2 := ''; {퇴직수당정산시작일자}

   Half_Date := ''; {누진기초일자}
   if (Trim(trv_JOBTYPE1_CD) = '23') then ///임상교수
      Half_Date := '19951231'
   else
      Half_Date := '20010831';

   PG_SDate1 := Trim(trv_IN_HOSPI_DT); //퇴직금정산시작일자 입사일자로
   PG_SDate2 := Trim(trv_IN_HOSPI_DT); //퇴직수당정산일자 입사일자로

   if (Trim(tem_MID_RET_DT) <> '') or (Trim(tem_MID_RET_DT2) <> '') then
   begin
      // 퇴직수당,퇴직금 지급 정산일자 : 98년,99년,00년,01년12월

      // 퇴직금만 지급 정산일자        : 01년8월,02년,03년
      PG_Date1 := Trim(tem_MID_RET_DT); //1차정산
      PG_Date2 := Trim(tem_MID_RET_DT2); //2차정산
      // 퇴직수당,퇴직금 지급 정산일자 : 98년,99년,00년,01,12월 checking
      if ((Copy(PG_Date1, 1, 4) = '1998') or
         (Copy(PG_Date1, 1, 4) = '1999') or
         (Copy(PG_Date1, 1, 4) = '2000') or
         (Copy(PG_Date1, 1, 6) = '200112') or
         (Copy(PG_Date2, 1, 4) = '1998') or
         (Copy(PG_Date2, 1, 4) = '1999') or
         (Copy(PG_Date2, 1, 4) = '2000') or
         (Copy(PG_Date2, 1, 6) = '200112')) then
      begin
         if Trim(tem_MID_RET_DT) > Trim(tem_MID_RET_DT2) then
         begin
            PG_SDate1 := Trim(tem_MID_RET_DT); //퇴직금정산시작
            PG_SDate2 := Trim(tem_MID_RET_DT); //퇴직수당정산시작
         end
         else
         begin
            PG_SDate1 := Trim(tem_MID_RET_DT2);
            PG_SDate2 := Trim(tem_MID_RET_DT2);
         end;
         //
      end;
      // 퇴직금만 지급 정산일자        : 01년8월,02년,03년
      if ((Copy(PG_Date1, 1, 4) = '2003') or
         (Copy(PG_Date1, 1, 4) = '2002') or
         (Copy(PG_Date1, 1, 6) = '200108') or
         (Copy(PG_Date2, 1, 4) = '2003') or
         (Copy(PG_Date2, 1, 4) = '2002') or
         (Copy(PG_Date2, 1, 6) = '200108')) then
      begin
         if Trim(tem_MID_RET_DT) > Trim(tem_MID_RET_DT2) then
         begin
            PG_SDate1 := Trim(tem_MID_RET_DT); //퇴직금시작
         end
         else
         begin
            PG_SDate1 := Trim(tem_MID_RET_DT2); //퇴직금
         end;
      end;

      // 퇴직금정산일자,퇴직수당정산일자가 모두 있는경우
      if (Trim(PG_SDate1) <> '') and (Trim(PG_SDate2) <> '') then
      begin

         {
              WOK_YEAR  : Integer;    ///* 퇴직수당계산 근속연수
              WOK_MON   : Integer;    ///* 퇴직수당계산 근속월수
              WOK_YEAR1 : Integer;    ///* 퇴직금누진근속년수
              WOK_MON1  : Integer;    ///* 퇴직금누진근속월수
              WOK_YEAR2 : Integer;    ///* 퇴직금단수근속연수
              WOK_MON2  : Integer;    ///* 퇴직금단수근속월수
         }
                     //퇴직금에 대한 근속 연월 계산...
                     //누진/단수 개월수 계산
         if PG_SDate1 <= Half_Date then
         begin
            //누진 년월
            T_Work_Month := Get_Wrok_Month(PG_SDate1, Half_Date);
            WOK_MON1 := Trunc((T_Work_Month) mod 12);
            WOK_YEAR1 := Trunc(T_Work_Month / 12);
            //단수 년월
            T_Work_Month := Get_Wrok_Month(Half_Date, ADJMT_DT2);
            WOK_MON2 := Trunc((T_Work_Month) mod 12);
            WOK_YEAR2 := Trunc(T_Work_Month / 12);
         end
         else
         begin
            //단수연월
            T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT2);
            WOK_MON2 := Trunc((T_Work_Month) mod 12);
            WOK_YEAR2 := Trunc(T_Work_Month / 12);
            //누진연월
            WOK_MON1 := 0;
            WOK_YEAR1 := 0;
         end;

         //퇴직수당에 대한 근속 연월 계산...
         T_Work_Month := Get_Wrok_Month(PG_SDate2, ADJMT_DT2);
         WOK_MON := Trunc((T_Work_Month) mod 12);
         WOK_YEAR := Trunc(T_Work_Month / 12);

      end;
   end ///중간정산일자가 있는경우
   else
   begin
      //퇴직금에 대한 근속 연월 계산...
      //누진/단수 개월수 계산
      if PG_SDate1 <= Half_Date then
      begin
         //누진
         T_Work_Month := Get_Wrok_Month(PG_SDate1, Half_Date);
         WOK_MON1 := Trunc((T_Work_Month) mod 12);
         WOK_YEAR1 := Trunc(T_Work_Month / 12);
      end
      else
      begin
         //단수
         T_Work_Month := Get_Wrok_Month(PG_SDate1, ADJMT_DT2);
         WOK_MON2 := Trunc((T_Work_Month) mod 12);
         WOK_YEAR2 := Trunc(T_Work_Month / 12);
      end;

      //퇴직수당에 대한 근속 연월 계산...
      T_Work_Month := Get_Wrok_Month(PG_SDate2, ADJMT_DT2);
      WOK_MON := Trunc((T_Work_Month) mod 12);
      WOK_YEAR := Trunc(T_Work_Month / 12);

   end;

   (*
                  Sql.Add('                  W_YR          ,     /* 누적년수           */  ');  //퇴직금계산용누진년수
                  Sql.Add('                  W_MON         ,     /* 누적월수           */  ');  //퇴직금계산용누진월수
                  Sql.Add('                  A_YR          ,     /* 누적년수           */  ');  //퇴직수당용누진연수
                  Sql.Add('                  A_MON         ,     /* 누적월수           */  ');  //퇴직수당용누진월수
                  Sql.Add('                  D_MON         ,     /* 누적월수           */  ');  //누진제 단수개월수
   *)

   trv_GD_YEAR := WOK_YEAR2; ///단수근속연
   trv_GD_MON := WOK_MON2; // 단수근속월
   trv_GG_YEAR := WOK_YEAR1; //누진근속연
   trv_GG_MON := WOK_MON1; //누진근속월
   trv_RG_YEAR := WOK_YEAR; //퇴직수당근속연
   trv_RG_MON := WOK_MON; //퇴직수당근속월

   (*
       ///* 입사일자 */
       if Trim(tem_MID_RET_DT').AsString) > '' then
       begin
           ///* 중간정산이 있으면 입사일자를 중간정산일자의 다음해 1월 1일로... */
           WK_ENTYMD := StrToint(tem_MID_RET_DT').AsString) div 10000 * 10000 + 10101;
           WK_ENTYM  := StrToint(tem_MID_RET_DT').AsString) div 10000 * 100 + 101;
           WK_ENTYY  := StrToint(tem_MID_RET_DT').AsString) div 10000 + 1;
           WK_ENTMM  := 1;
           WK_ENTDD  := 1;
       end
       else
       begin
           ///* 중간정산이 없으면 입사일자 */
           if Trim(trv_IN_HOSPI_DT').AsString) <> '' then
           WK_ENTYMD := trv_IN_HOSPI_DT').AsInteger;
           if Trim(tem_IN_HOSPI_YM').AsString) <> '' then
           WK_ENTYM  := tem_IN_HOSPI_YM').AsInteger;
           if Trim(tem_IN_HOSPI_YY').AsString) <> '' then
           WK_ENTYY  := tem_IN_HOSPI_YY').AsInteger;
           if Trim(tem_IN_HOSPI_MM').AsString) <> '' then
           WK_ENTMM  := tem_IN_HOSPI_MM').AsInteger;
           if Trim(tem_IN_HOSPI_DD').AsString) <> '' then
           WK_ENTDD  := tem_IN_HOSPI_DD').AsInteger;
       end;

       ///* 퇴직일자 */
       WK_RTMYMD := StrToint(ADJMT_DT2);
       WK_RTMYM  := StrToint(ADJMT_DT2) div 100;
       WK_RTMYY  := StrToint(ADJMT_DT2) div 10000;
       WK_RTMMM  := StrToint(Copy(ADJMT_DT2,1,4)) div 100;
       WK_RTMDD  := StrToint(Copy(ADJMT_DT2,1,6));
   (*
       if trv_JOBTYPE1_CD  = '1' then
       begin
             /// 일반직 2001-08-31까지 누진제 적용
             WK_RTMYMD := StrToint('20010831');
             WK_RTMYM  := StrToint('20010831') div 100;
             WK_RTMYY  := StrToint('20010831') div 10000;
             WK_RTMMM  := StrToint(Copy('20010831',1,4)) div 100;
             WK_RTMDD  := StrToint(Copy('20010831',1,6));
             //누진 연수
             WOK_YEAR := WK_RTMYY - WK_ENTYY;
             // 누진 월수
             WOK_MON  := 12 - WK_ENTMM + 1;

             if ( WOK_MON > 5 ) then
             begin
                 WOK_YEAR := WOK_YEAR + 1;
                 WOK_MON  := 0;
             end;
       end
       else
       begin
            /// 일반직 2001-08-31까지 누진제 적용
       end;
       //누진 연수
       WOK_YEAR := WK_RTMYY - WK_ENTYY;
       // 누진 월수
       WOK_MON  := 12 - WK_ENTMM + 1;

       ///***** 중간정산자는 적용하지 않음 *****/
       if ( Trim(tem_MID_RET_DT').AsString) > '' ) then
       begin
           if ( WOK_MON > 5 ) then
           begin
               WOK_YEAR := WOK_YEAR + 1;
               WOK_MON  := 0;
           end;
       end;
   *)

end;

///*----------------------------------------------------------------------------*
// *    가상퇴직 Table 자료 삭제                                                *
// *----------------------------------------------------------------------------*/

function fn_delete_ret(sid, adjmt_dt: string): double;
begin
   with Query3 do
   begin
      try
         Sql.Clear;
         Sql.Add('  DELETE GBREMNCT ');
         Sql.Add('  WHERE PSE_RET_DT = :PSE_RET_DT ');
         Sql.Add('    AND ID = ' + '''' + Trim(sid) + ''' ');
         Parameters.ParamByName('PSE_RET_DT').Value := adjmt_dt;
         ExecSql;
      except
         on E: Exception do
         begin
            Result := -1;
         end;
      end;
   end;
   Result := 1;
end;

///*----------------------------------------------------------------------------*
// *    계산된 자료를 가상 퇴직 Table에 저장                                    *
// *----------------------------------------------------------------------------*/

function fn_update_ret: Double;
begin
   with Query3 do
   begin
      try
         Sql.Clear;
         Sql.Add('  INSERT INTO  GBREMNCT (                                       ');
         Sql.Add('                  ID            ,     /* 개인번호           */  ');
         Sql.Add('                  PSE_RET_DT    ,     /* 퇴직일자           */  ');
         Sql.Add('                  JOBTYPE_CD    ,     /* 직종코드           */  ');
         Sql.Add('                  NM            ,     /* 성명               */  ');
         Sql.Add('                  SSN           ,     /* 주민등록번호       */  ');
         Sql.Add('                  JOBTYPE1_CD   ,     /* 직종구분           */  ');
         Sql.Add('                  POSRK_CD      ,     /* 직급코드           */  ');
         Sql.Add('                  COST_UNT_CD   ,     /* 책임회계단위코드   */  ');
         Sql.Add('                  CU_DUTY_CD    ,     /* 현재직책코드       */  ');
         Sql.Add('                  NEW_PYSTEP    ,     /* 호봉               */  ');
         Sql.Add('                  IN_HOSPI_DT   ,     /* 입사일자           */  ');
         Sql.Add('                  PA_CLS        ,     /* 파견구분           */  ');
         Sql.Add('                  PA_DT         ,     /* 파견일자           */  ');
         Sql.Add('                  T_SALARY      ,     /* 평균급여액         */  ');
         Sql.Add('                  T_PY_MON      ,     /* 평균급여월수       */  ');
         Sql.Add('                  T_B           ,     /* 평균상여액         */  ');
         Sql.Add('                  T_B_MON       ,     /* 평균상여월수       */  ');
         Sql.Add('                  AVR_SALARY    ,     /* 평균임금           */  ');
         Sql.Add('                  GD_YEAR          ,     /* 누적년수           */  '); //퇴직금계산용누진년수
         Sql.Add('                  GD_MON         ,     /* 누적월수           */  '); //퇴직금계산용누진월수
         Sql.Add('                  GG_YEAR          ,     /* 누적년수           */  '); //퇴직수당용누진연수
         Sql.Add('                  GG_MON         ,     /* 누적월수           */  '); //퇴직수당용누진월수
         Sql.Add('                  RG_YEAR         ,     /* 누적월수           */  '); //누진제 단수개월수
         Sql.Add('                  RG_MON         ,     /* 누적월수           */  '); //누진제 단수개월수
         Sql.Add('                  HRET_ALW      ,     /* 명예퇴직수당       */  ');
         Sql.Add('                  RET_ALW       ,     /* 퇴직수당           */  ');
         Sql.Add('                  RET_PY        ,     /* 퇴직급여           */  ');
         Sql.Add('                  RETMN_APP     ,     /* 퇴직금적용율       */  ');
         Sql.Add('                  RET_ALW_APP   ,     /* 퇴직수당 지급율    */  ');
         Sql.Add('                  EDIT_DT       ,     /* 수정일             */  ');
         Sql.Add('                  EDIT_ID    )        /* 수정자             */  ');
         Sql.Add('           VALUES  (                                            ');
         Sql.Add('                  ' + '''' + Trim(trv_ID) + '''  ,     /* 개인번호          */ ');
         Sql.Add('                  ' + '''' + Trim(ADJMT_DT2) + '''             ,     /* 퇴직일자          */ ');
         Sql.Add('                  ' + '''' + Trim(trv_JOBTYPE_CD) + ''' ,     /* 직종코드          */ ');
         Sql.Add('                  ' + '''' + Trim(trv_NM) + ''' ,     /* 성명              */ ');
         Sql.Add('                  ' + '''' + Trim(trv_SSN) + ''' ,     /* 주민등록번호      */ ');
         Sql.Add('                  ' + '''' + Trim(trv_JOBTYPE1_CD) + ''' ,     /* 직종구분          */ ');
         Sql.Add('                  ' + '''' + Trim(trv_POSRK_CD) + ''' ,     /* 직급코드          */ ');
         Sql.Add('                  ' + '''' + Trim(trv_COST_UNT_CD) + ''' ,     /* 책임회계단위코드  */ ');
         Sql.Add('                  ' + '''' + Trim(trv_CU_DUTY_CD) + ''' ,     /* 현재직책코드      */ ');
         Sql.Add('                  ' + '''' + Trim(trv_NEW_PYSTEP) + ''' ,     /* 호봉              */ ');
         Sql.Add('                  ' + '''' + Trim(trv_IN_HOSPI_DT) + ''' ,     /* 입사일자          */ ');
         Sql.Add('                  ' + '''' + Trim(trv_PA_CLS) + ''' ,     /* 파견구분          */ ');
         Sql.Add('                  ' + '''' + Trim(trv_PA_DT) + ''' ,     /* 파견일자          */ ');
         Sql.Add('                  ' + IntToStr(trv_T_SALARY) + ' ,     /* 평균급여액        */ ');
         Sql.Add('                  ' + IntToStr(trv_T_PY_MON) + ' ,     /* 평균급여월수      */ ');
         Sql.Add('                  ' + IntToStr(trv_T_B) + ' ,     /* 평균상여액        */ ');
         Sql.Add('                  ' + IntToStr(trv_T_B_MON) + ' ,     /* 평균상여월수      */ ');
         Sql.Add('                  ' + IntToStr(trv_AVR_SALARY) + ' ,     /* 평균임금          */ ');
         Sql.Add('                  ' + IntToStr(trv_GD_YEAR) + ' ,     /* 누적년수          */ ');
         Sql.Add('                  ' + IntToStr(trv_GD_MON) + ' ,     /* 누적월수          */ ');
         Sql.Add('                  ' + IntToStr(trv_GG_YEAR) + ' ,     /* 누적년수          */ ');
         Sql.Add('                  ' + IntToStr(trv_GG_MON) + ' ,     /* 누적월수          */ ');
         Sql.Add('                  ' + IntToStr(trv_RG_YEAR) + ' ,     /* 누적월수          */ ');
         Sql.Add('                  ' + IntToStr(trv_RG_MON) + ' ,     /* 누적월수          */ ');
         Sql.Add('                  ' + IntToStr(trv_HRET_ALW) + ' ,     /* 명예퇴직수당      */ ');
         Sql.Add('                  ' + IntToStr(trv_RET_ALW) + ' ,     /* 퇴직수당          */ ');
         Sql.Add('                  ' + IntToStr(trv_RET_PY) + ' ,     /* 퇴직급여          */ ');
         Sql.Add('                  ' + FloatToStr(trv_RETMN_APP) + ' ,     /* 퇴직금적용율      */ ');
         Sql.Add('                  ' + FloatToStr(trv_RET_ALW_APP) + ' ,     /* 퇴직수당 지급율   */ ');
         Sql.Add('                  CONVERT(CHAR(8),GETDATE(),112),     /* 수정일     */ ');
         Sql.Add('                  ' + '''' + Trim(ID_WK) + ''' )                  /* 수정자            */ ');

         m_Memo.Text := Sql.Text;
         ExecSql;
         Result := -1;
      except
         on E: Exception do
         begin
            Result := -1;
         end;
      end;
   end;
end;

///*----------------------------------------------------------------------------*
// *    퇴직금 산정에 사용되는 변수를 모두지운다                                *
// *----------------------------------------------------------------------------*/

procedure clear_all_variables;
begin

   tem_CODE_GB := ''; ///*  호봉급 첫번째 코드                 */
   tem_MID_RET_DT := ''; ///*  중간정산일자                       */
   tem_MID_RET_DT2 := ''; ///*  중간정산일자                       */

   tem_str := ''; ///*  임시문자 변수                      */

   WOK_YEAR := 0; ///* 퇴직수당계산 근속연수
   WOK_MON := 0; ///* 퇴직수당계산 근속월수
   WOK_YEAR1 := 0; ///* 퇴직금누진근속년수
   WOK_MON1 := 0; ///* 퇴직금누진근속월수
   WOK_YEAR2 := 0; ///* 퇴직금단수근속연수
   WOK_MON2 := 0; ///* 퇴직금단수근속월수

   WOK_RATE := 0; ///* double 임시요율 변수                */

   WOK1_ETIPAY := 0; ///* long   퇴직금   변수                */
   WOK2_ETIPAY := 0; ///* long   퇴직금   변수                */
   WOK_TERM := 0; ///* int    근무기간 변수                */
   WK_COM1 := 0; ///* long   temp                         */
   WK_COM2 := 0; ///* long   temp                         */
   WK_COM3 := 0; ///* long   temp                         */
   WK_COM4 := 0; ///* long   temp                         */
   WK_BNS1 := 0; ///* long   temp                         */
   WK_BNS2 := 0; ///* long   temp                         */

   tem_JIK_BON := 0; ///* long   직무급 본봉                  */
   tem_HO_BON := 0; ///* long   호봉급 본봉                  */

   WK_ENTYMD := 0; ///* long   입사일자 변수                */
   WK_ENTYM := 0; ///* long   입사년월 변수                */
   WK_ENTYY := 0; ///* int    입사년도 변수                */
   WK_ENTMM := 0; ///* int    입사월   변수                */
   WK_ENTDD := 0; ///* int    입사일   변수                */

   WK_RTMYMD := 0; ///* long   퇴직일자 변수                */
   WK_RTMYM := 0; ///* long   퇴직년월 변수                */
   WK_RTMYY := 0; ///* int    퇴직년도 변수                */
   WK_RTMMM := 0; ///* int    퇴직월   변수                */
   WK_RTMDD := 0; ///* int    퇴직일   변수                */

   ///***** 가상퇴직 Table *****/
   trv_ID := ''; ///* 개인번호                            */
   trv_PSE_RET_DT := ''; ///* 퇴직일자                            */
   trv_JOBTYPE_CD := ''; ///* 직종코드                            */
   trv_NM := ''; ///* 성명                                */
   trv_SSN := ''; ///* 주민등록번호                        */
   trv_JOBTYPE1_CD := ''; ///* 직종구분                            */
   trv_POSRK_CD := ''; ///* 직급코드                            */
   trv_COST_UNT_CD := ''; ///* 책임회계단위코드                    */
   trv_CU_DUTY_CD := ''; ///* 현재직책코드                        */
   trv_NEW_PYSTEP := ''; ///* 호봉                                */
   trv_IN_HOSPI_DT := ''; ///* 입사일자                            */
   trv_PA_CLS := ''; ///* 파견구분                            */
   trv_PA_DT := ''; ///* 파견일자                            */
   trv_T_SALARY := 0; ///* 평균급여액                          */
   trv_T_PY_MON := 0; ///* 평균급여월수                        */
   trv_T_B := 0; ///* 평균상여액                          */
   trv_T_B_MON := 0; ///* 평균상여월수                        */
   trv_AVR_SALARY := 0; ///* 평균임금                            */
   trv_A_YR := 0; ///* 누적년수                            */
   trv_A_MON := 0; ///* 누적월수                            */
   trv_HRET_ALW := 0; ///* 명예퇴직수당                        */
   trv_RET_ALW := 0; ///* 퇴직수당                            */
   trv_RET_PY := 0; ///* 퇴직급여                            */
   trv_RETMN_APP := 0; ///* 퇴직금적용율                        */
   trv_RET_ALW_APP := 0; ///* 퇴직수당 지급율                     */
   trv_GD_YEAR := 0;
   trv_GD_MON := 0;
   trv_GG_YEAR := 0;
   trv_GG_MON := 0;
   trv_RG_YEAR := 0;
   trv_RG_MON := 0;

   ///***** 퇴직요율 Table *****/
   trw_SERV_YR := 0; ///* 근속년수                            */
   trw_DIFF_LAW := 0; ///* 요율차이                            */
   trw_RET_LAW := 0; ///* 퇴직금요율                          */
   trw_SERV_YR2 := 0; ///* 근속년수   Next                     */
   trw_DIFF_LAW2 := 0; ///* 요율차이   Next                     */
   trw_RET_LAW2 := 0; ///* 퇴직금요율 Next                     */

   ///***** 월별급여 Table *****/
   tmo_PYMT_HUND := 0; ///* 본봉100%                            */
   tmo_PYMT_BON := 0; ///* 본봉                                */
   tmo_DUTY_ALW := 0; ///* 직책수당                            */
   tmo_JOB_ALW := 0; ///* 직무수당                            */
   tmo_TRT_ALW := 0; ///* 진료수당                            */
   tmo_PRTRT_ALW := 0; ///* 지정진료수당                        */
   tmo_TECH_ALW := 0; ///* 기술수당                            */
   tmo_MNTR_ALW := 0; ///* 출납수당                            */
   tmo_SPEC_ALW := 0; ///* 별정수당                            */
   tmo_AUDT_ALW := 0; ///* 감사수당                            */
   tmo_SEC_ALW := 0; ///* 비서수당                            */
   tmo_LDR_ALW := 0; ///* 반장수당                            */
   tmo_FXMN_ALW := 0; ///* 정액수당                            */
   tmo_LTERM_ALW := 0; ///* 장기근속수당                        */
   tmo_LVSPRT_ALW := 0; ///* 가계보조수당                        */
   tmo_MEAL_SPRT_M := 0; ///* 급식보조비                          */
   tmo_TRAF_SPRT_M := 0; ///* 교통보조비                          */
   tmo_FAMLY_ALW := 0; ///* 가족수당                            */
   tmo_DNGR_ALW := 0; ///* 위험수당                            */
   tmo_DWOO_ALW := 0; ///* 대우수당                            */
   tmo_OTH1_ALW := 0; ///* 기타수당1                           */
   tmo_OTH2_ALW := 0; ///* 기타수당2                           */
   tmo_OTH3_ALW := 0; ///* 기타수당3                           */
   tmo_OTHER_PY1 := 0; ///* 기타지급1                           */
   tmo_OTHER_PY2 := 0; ///* 기타지급2                           */
   tmo_TEEN_FEE := 0; ///* 중고학자금                          */
   tmo_UNIV_SPRT := 0; ///* 대학학비보조                        */
   tmo_PRMT_ALW := 0; ///* 업무보조비                          */
   tmo_HOLI_ALW := 0; ///* 휴일근무수당                        */
   tmo_OT_ALW := 0; ///* 시간외수당                          */
   tmo_NGT_ALW := 0; ///* 야간근무수당                        */
   tmo_NNGT_ALW := 0; ///* 통상야근수당                        */
   tmo_PTM_PTMPY := 0; ///* 시간제시간급                        */
   tmo_PTM_OTPY := 0; ///* 시간제ＯＴ수당                      */
   tmo_BNS := 0; ///* 상여금                              */
   tmo_SPC_BNS := 0; ///* 특별상여금                          */
   tmo_PTRAIN_MN := 0; ///* 체력단련비                          */
   tmo_ATT_ALW := 0; ///* 정근수당                            */
   tmo_INCNTIV := 0; ///* 성과급                              */
   tmo_NOREST_ALW := 0; ///* 연월차수당                          */
   tmo_PY_GATAX := 0; ///* 급여갑근세                          */
   tmo_PY_TAX_D := 0; ///* 급여세액공제                        */
   tmo_PY_FUND_MN := 0; ///* 급여기금출연금                      */
   tmo_PY_GATAX_C := 0; ///* 갑근세징수액                        */
   tmo_PY_RES_TAX := 0; ///* 급여주민세                          */
   tmo_BNS_GATAX := 0; ///* 상여갑근세                          */
   tmo_BNS_TAX_D := 0; ///* 상여세액공제                        */
   tmo_BNS_FUND_MN := 0; ///* 상여기금출연                        */
   tmo_BNS_GATAX_C := 0; ///* 상여갑근세징수                      */
   tmo_BNS_RES_TAX := 0; ///* 상여주민세                          */
   tmo_JAEH_SVG := 0; ///* 재형저축                            */
   tmo_WKER_SVG := 0; ///* 근로자장기저축                      */
   tmo_RURAL_TAX := 0; ///* 농어촌특별세                        */
   tmo_EXEMPT := 0; ///* 비과세                              */
   tmo_TEACH_MN := 0; ///* 교원공제금                          */
   tmo_TEACH_LND := 0; ///* 교원공제대출                        */
   tmo_NPEN_MONY := 0; ///* 국민연금                            */
   tmo_CAREINS_MN := 0; ///* 의료보험료                          */
   tmo_VILBNK_RPY := 0; ///* 마을금고상환                        */
   tmo_UNFEE_DED := 0; ///* 노조회비                            */
   tmo_DON_DED := 0; ///* 기숙사비                            */
   tmo_LFUND_DED := 0; ///* 장기발전기금                        */
   tmo_ASCN_DED := 0; ///* 간호협회비                          */
   tmo_HAMSU_DED := 0; ///* 함수회비                            */
   tmo_PARKI_DED := 0; ///* 주차요금                            */
   tmo_BNKLN_DED := 0; ///* 은행대출상환                        */
   tmo_DONAT_MONY := 0; ///* 기부금                              */
   tmo_OTH_TENNIS := 0; ///* 기타테니스                          */
   tmo_OTH_DR := 0; ///* 기타의국                            */
   tmo_OTH_INLAB := 0; ///* 기타내과임상                        */
   tmo_OTH_D_MN1 := 0; ///* 기타공제금액1                       */
   tmo_OTH_D_MN2 := 0; ///* 기타공제금액2                       */
   tmo_DEPOSIT := 0; ///* 정산예치금                          */
   tmo_BOOK_MAGA := 0; ///* 도서잡지대                          */
   tmo_EMP_INS := 0; ///* 고용보험                            */
   tmo_INDI_INS := 0; ///* 산재보험                            */
   tmo_D_MONY_SUM := 0; ///* 공제액계                            */
   tmo_PY_T_SUM := 0; ///* 급여총액                            */
   tmo_NETINCOM := 0; ///* 실수령액                            */
   tmo_CREDIT_FS := 0; ///* 채권가압류                          */
   tmo_ONWTCH_MN := 0; ///* 당직비                              */
   tmo_TVAC_BON := 0; ///* 명절휴가비                          */
   tmo_RSRCH_ALW := 0; ///* 연구보조비                          */
   tmo_NT_TEACH_S := 0; ///* 국고교원보조                        */
   tmo_FX_EDU_S := 0; ///* 정액교육지원비                      */
   tmo_TEXT_RSRCH := 0; ///* 교재연구비                          */
   tmo_PROF_RSRCH := 0; ///* 교수직연구비                        */
   tmo_PROF_DENBN := 0; ///* 교수직치과성과급                    */
   tmo_TVAC_WKALW := 0; ///* 명절근무수당                        */
   tmo_SP_C_ALW := 0; ///* 별정직책수당                        */
   tmo_SP_P_ALW := 0; ///* 별정업무보조수당                    */
   tmo_SP_E_ALW := 0; ///* 별정전문직수당                      */
   tmo_NORMAL_SAL := 0; ///* 통상임금                            */

end;

procedure Calc_Pay_Sum_Compute;
var
   Avg_Pay, Avg_Bns, WK_COM1: LongInt;
begin
   Avg_Pay := 0;
   Avg_Bns := 0;
   WK_COM1 := 0;
   with Query2 do
   begin
      with Query2 do
      begin
         Sql.Clear;
         Sql.Add('     SELECT      ID                           tem_ID           ,   /*지급년월*/    ');
         Sql.Add('                 SUM(PY_T_SUM)                tmo_PY_T_SUM      ,   /*급여총액*/    ');
         Sql.Add('                 SUM(PYMT_HUND)               tmo_PYMT_HUND     ,   /*본봉100%*/    ');
         Sql.Add('                 SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN               /*본봉*/        ');
         Sql.Add('                            (PTM_PTMPY + PTM_OTPY) ELSE                         ');
         Sql.Add('                            PYMT_BON END)     tmo_PYMT_BON      ,   ');
         Sql.Add('                 SUM(DUTY_ALW + SP_C_ALW)     tmo_DUTY_ALW      ,   /*직책수당+별정직책*/  ');
         Sql.Add('                 SUM(JOB_ALW)                 tmo_JOB_ALW       ,   /*직무수당*/    ');
         Sql.Add('                 SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*진료수당*/    ');
         Sql.Add('                            0 ELSE                                         ');
         Sql.Add('                            TRT_ALW END)      tmo_TRT_ALW       ,                      ');
         Sql.Add('                 SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN               /*지정진료수당*/');
         Sql.Add('                            0 ELSE                                        ');
         Sql.Add('                            PRTRT_ALW END)    tmo_PRTRT_ALW     ,                    ');
         Sql.Add('                 SUM(TECH_ALW + PROF_RSRCH)   tmo_TECH_ALW      ,   /*기술수당(교수직연구비)*/  ');
         Sql.Add('                 SUM(SPEC_ALW + SP_E_ALW)     tmo_SPEC_ALW      ,   /*별정수당+별정전문직*/     ');
         Sql.Add('                 SUM(SEC_ALW)                 tmo_SEC_ALW       ,   /*비서수당*/                ');
         Sql.Add('                 SUM(FXMN_ALW + PROF_DENBN)   tmo_FXMN_ALW      ,   /*정액수당(교수직치과성과급)*/  ');
         Sql.Add('                 SUM(LTERM_ALW)               tmo_LTERM_ALW     ,   /*장기근속수당*/   ');
         Sql.Add('                 SUM(LVSPRT_ALW)              tmo_LVSPRT_ALW    ,   /*가계보조수당*/   ');
         Sql.Add('                 SUM(MEAL_SPRT_M)             tmo_MEAL_SPRT_M   ,   /*급식보조비*/     ');
         Sql.Add('                 SUM(TRAF_SPRT_M)             tmo_TRAF_SPRT_M   ,   /*교통보조비*/     ');
         Sql.Add('                 SUM(FAMLY_ALW)               tmo_FAMLY_ALW     ,   /*가족수당*/       ');
         Sql.Add('                 SUM(DNGR_ALW)                tmo_DNGR_ALW      ,   /*위험수당*/       ');
         Sql.Add('                 SUM(OTHER_PY1)               tmo_OTHER_PY1     ,   /*기타지급1*/      ');
         Sql.Add('                 SUM(OTHER_PY2)               tmo_OTHER_PY2     ,   /*기타지급2*/      ');
         Sql.Add('                 SUM(TEEN_FEE)                tmo_TEEN_FEE      ,   /*중고학자금*/     ');
         Sql.Add('                 SUM(UNIV_SPRT)               tmo_UNIV_SPRT     ,   /*대학학비보조*/   ');
         Sql.Add('                 SUM(PRMT_ALW + SP_P_ALW)     tmo_PRMT_ALW      ,   /*업무보조비+별정업무보조*/ ');
         Sql.Add('                 SUM(HOLI_ALW)                tmo_HOLI_ALW      ,   /*휴일근무수당*/   ');
         Sql.Add('                 SUM(OT_ALW)                  tmo_OT_ALW        ,   /*시간외수당*/     ');
         Sql.Add('                 SUM(NGT_ALW)                 tmo_NGT_ALW       ,   /*야근수당*/       ');
         Sql.Add('                 SUM(NNGT_ALW)                tmo_NNGT_ALW      ,   /*통상야근수당*/   ');
         Sql.Add('                 SUM(BNS)                     tmo_BNS           ,   /*상여금*/         ');
         Sql.Add('                 SUM(SPC_BNS)                 tmo_SPC_BNS       ,   /*특별상여금*/     ');
         Sql.Add('                 SUM(PTRAIN_MN)               tmo_PTRAIN_MN     ,   /*체력단련비*/     ');
         Sql.Add('                 SUM(ATT_ALW)                 tmo_ATT_ALW       ,   /*정근수당*/       ');
         Sql.Add('                 SUM(INCNTIV)                 tmo_INCNTIV       ,   /*성과급*/         ');
         Sql.Add('                 SUM(NOREST_ALW)              tmo_NOREST_ALW    ,   /*연월차수당*/     ');
         Sql.Add('                 SUM(TVAC_BON)                tmo_TVAC_BON      ,   /*명절휴가비*/     ');
         Sql.Add('                 SUM(RSRCH_ALW)               tmo_RSRCH_ALW     ,   /*연구보조비*/     ');
         Sql.Add('                 SUM(NT_TEACH_S)              tmo_NT_TEACH_S    ,   /*국고교원보조*/   ');
         Sql.Add('                 SUM(FX_EDU_S)                tmo_FX_EDU_S      ,   /*정액교육지원비*/ ');
         Sql.Add('                 SUM(DWOO_ALW)                tmo_DWOO_ALW      ,   /*대우수당*/ ');
         Sql.Add('                 SUM(TEXT_RSRCH)              tmo_TEXT_RSRCH    ,   /*교재연구비*/     ');
         Sql.Add('                 SUM(MNTR_ALW)                tmo_MNTR_ALW      ,   /*출납*/     ');
         Sql.Add('                 SUM(OTH2_ALW)                tmo_OTH2_ALW    ,   /*보건*/     ');
         Sql.Add('                 SUM(AUDT_ALW)                tmo_AUDT_ALW    ,   /*감사*/     ');
         Sql.Add('                 SUM(OTH_D_MN1)               tmo_OTH_D_MN1    ,   /*생휴*/     ');
         Sql.Add('                 SUM(COO_TRT_ALW)             tmo_COO_TRT_ALW    ,   /*교재연구비*/     ');
         Sql.Add('                 SUM(TVAC_WKALW)              tmo_TVAC_WKALW        /*명절근무수당*/   ');
         Sql.Add('           FROM GBMOSALT                                                   ');
         Sql.Add('          WHERE 1   =  1   ');
         Sql.Add('            AND (PY_DT >= ''200410'' AND PY_DT <= ''200412'' ) ');
         Sql.Add('            AND ID = ' + '''' + Trim(trv_ID) + '''  ');
         Sql.Add('          GROUP BY ID                                  ');
         m_Memo.Text := Sql.Text;
         Open;
         tmo_PY_T_SUM := Query2.FieldByName('tmo_PY_T_SUM').AsInteger;
         tmo_PYMT_HUND := Query2.FieldByName('tmo_PYMT_HUND').AsInteger;
         tmo_PYMT_BON := Query2.FieldByName('tmo_PYMT_BON').AsInteger;
         tmo_DUTY_ALW := Query2.FieldByName('tmo_DUTY_ALW').AsInteger;
         tmo_JOB_ALW := Query2.FieldByName('tmo_JOB_ALW').AsInteger;
         tmo_TRT_ALW := Query2.FieldByName('tmo_TRT_ALW').AsInteger;
         tmo_PRTRT_ALW := Query2.FieldByName('tmo_PRTRT_ALW').AsInteger;
         tmo_TECH_ALW := Query2.FieldByName('tmo_TECH_ALW').AsInteger;
         tmo_SPEC_ALW := Query2.FieldByName('tmo_SPEC_ALW').AsInteger;
         tmo_SEC_ALW := Query2.FieldByName('tmo_SEC_ALW').AsInteger;
         tmo_FXMN_ALW := Query2.FieldByName('tmo_FXMN_ALW').AsInteger;
         tmo_DWOO_ALW := Query2.FieldByName('tmo_DWOO_ALW').AsInteger;
         tmo_LTERM_ALW := Query2.FieldByName('tmo_LTERM_ALW').AsInteger;
         tmo_LVSPRT_ALW := Query2.FieldByName('tmo_LVSPRT_ALW').AsInteger;
         tmo_MEAL_SPRT_M := Query2.FieldByName('tmo_MEAL_SPRT_M').AsInteger;
         tmo_TRAF_SPRT_M := Query2.FieldByName('tmo_TRAF_SPRT_M').AsInteger;
         tmo_FAMLY_ALW := Query2.FieldByName('tmo_FAMLY_ALW').AsInteger;
         tmo_DNGR_ALW := Query2.FieldByName('tmo_DNGR_ALW').AsInteger;
         tmo_OTHER_PY1 := Query2.FieldByName('tmo_OTHER_PY1').AsInteger;
         tmo_OTHER_PY2 := Query2.FieldByName('tmo_OTHER_PY2').AsInteger;
         tmo_TEEN_FEE := Query2.FieldByName('tmo_TEEN_FEE').AsInteger;
         tmo_UNIV_SPRT := Query2.FieldByName('tmo_UNIV_SPRT').AsInteger;
         tmo_PRMT_ALW := Query2.FieldByName('tmo_PRMT_ALW').AsInteger;
         tmo_HOLI_ALW := Query2.FieldByName('tmo_HOLI_ALW').AsInteger;
         tmo_OT_ALW := Query2.FieldByName('tmo_OT_ALW').AsInteger;
         tmo_NGT_ALW := Query2.FieldByName('tmo_NGT_ALW').AsInteger;
         tmo_NNGT_ALW := Query2.FieldByName('tmo_NNGT_ALW').AsInteger;
         tmo_BNS := Query2.FieldByName('tmo_BNS').AsInteger;
         tmo_SPC_BNS := Query2.FieldByName('tmo_SPC_BNS').AsInteger;
         tmo_PTRAIN_MN := Query2.FieldByName('tmo_PTRAIN_MN').AsInteger;
         tmo_ATT_ALW := Query2.FieldByName('tmo_ATT_ALW').AsInteger;
         tmo_INCNTIV := Query2.FieldByName('tmo_INCNTIV').AsInteger;
         tmo_NOREST_ALW := Query2.FieldByName('tmo_NOREST_ALW').AsInteger;
         tmo_TVAC_BON := Query2.FieldByName('tmo_TVAC_BON').AsInteger;
         tmo_RSRCH_ALW := Query2.FieldByName('tmo_RSRCH_ALW').AsInteger;
         tmo_NT_TEACH_S := Query2.FieldByName('tmo_NT_TEACH_S').AsInteger;
         tmo_FX_EDU_S := Query2.FieldByName('tmo_FX_EDU_S').AsInteger;
         tmo_TEXT_RSRCH := Query2.FieldByName('tmo_TEXT_RSRCH').AsInteger;
         tmo_TVAC_WKALW := Query2.FieldByName('tmo_TVAC_WKALW').AsInteger;
         tmo_COO_TRT_ALW := Query2.FieldByName('tmo_COO_TRT_ALW').AsInteger;
         tmo_OTH2_ALW := Query2.FieldByName('tmo_OTH2_ALW').AsInteger;
         tmo_MNTR_ALW := Query2.FieldByName('tmo_MNTR_ALW').AsInteger;
         tmo_OTH_D_MN1 := Query2.FieldByName('tmo_OTH_D_MN1').AsInteger;
      end;
      WK_COM1 := tmo_SEC_ALW + tmo_FAMLY_ALW + tmo_OTHER_PY1 + tmo_OTHER_PY2 + tmo_TEEN_FEE +
         tmo_UNIV_SPRT + tmo_PRMT_ALW + tmo_BNS + tmo_SPC_BNS + tmo_PTRAIN_MN +
         tmo_ATT_ALW + tmo_INCNTIV + tmo_NOREST_ALW + tmo_TVAC_BON;

      //trv_T_SALARY  :=  Trunc((tmo_PY_T_SUM -  WK_COM1) / 3 );////평균임금
      trv_T_SALARY := Return_TPay_ALW1(Trim(trv_ID));
      //평균상여
      Avg_Bns := Return_BNS_ALW(Trim(trv_ID), '2004') + //
      (Return_Basic_ALW(Trim(trv_ID), '200409') * 4) +
         Return_NOREST_ALW(trv_ID, IntToStr(StrToInt(Copy(ADJMT_DT1, 1, 4)) + 1)) +
         Return_BNS_ALW1(Trim(trv_ID), '2004') + +400000;

      trv_T_B := URound(Trunc(Avg_Bns / 12));
      if trv_T_SALARY <= 0 then
         trv_T_B := 0;
      trv_AVR_SALARY := URound(trv_T_SALARY + trv_T_B);
   end;
end;

end.

