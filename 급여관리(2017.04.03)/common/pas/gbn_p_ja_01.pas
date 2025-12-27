unit gbn_p_ja_01;

{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 연월차수당 계산처리                                 |
|    3. PROGRAM    명  : 연월차수당 계산                                     |
|    4. PROGRAM    ID  : gbn_p_01.pc                                         |
|    5. 작   성    일  : 1999.11.03              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbn_p_01.def                             |
*****************************************************************************/}

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;

var
     TVAC_BASE_MN_S  : LongInt;    ///* 효도휴가비의 기준금액(小) = 30,000원  */
     TVAC_BASE_MN_L  : LongInt;    ///* 효도휴가비의 기준금액(大) = 50,000원  */
     PAY_YYYY  : String     ;     ///*  급여작업년    YYYY               */
     PAY_YM    : String      ;    ///*  급여작업년월  YYYYMM             */
     PAY_MM    : String      ;    ///*  급여작업월    MM                 */

     TPAY_DT   : String      ;    ///*  급여 계산기준일 TO    금월 말일  */
     FPAY_DT   : String      ;    ///*  급여 계산기준일 FROM  금월 1일   */
     TWORK_DT  : String      ;    ///*  급여 근로기준일 TO    금월 말일  */
     FWORK_DT  : String      ;    ///*  급여 근로기준일 FROM  금월 1일   */
     PAY_YM_1  : String      ;    ///*  급여작업전월  YYYYMM             */
     PAY_YM_2  : String      ;    ///*  급여작업전전월YYYYMM             */
     PPAY_DT   : String      ;    ///*  급여지급 전월일자 YYYYMMDD       */

     //PAY_DT    : String      ;    ///*  급여지급일                       */
     //PAY_CD    : String      ;    ///*  지급코드                         */
//     JOBTYPE1_CD  : String   ;    ///*  대분류 직종코드                  */
     KITA      : String      ;    ///*  지급형태 1:연월차, 2:포상        */
     ID_CALC   : String      ;    ///*  급여계산자 개인번호              */
     ROW_CNT   : String      ;    ///*  급여계산자 해당 인원수           */
     ID_WK     : String      ;    ///*  급여작업자 개인번호              */

     i_NTMP1   : LongInt    ;      ///*  interger temp                    */
     i_NTMP2   : LongInt    ;      ///*  interger temp                    */
     i_NTMP3   : LongInt    ;      ///*  interger temp                    */
     i_NTMP4   : LongInt    ;      ///*  interger temp                    */
     I_ITEM_LIST : Variant;

     i_CALC_CNT  : Integer  ;     ///* 급여계산작업 인원체크 변수 - 전체삭제,부분삭제시 필요 */
     i_JIGUB_ILSU : LongInt ;      ///* 연월차지급일수용 변수             */
     m_Memo    : TMemo;

const
   NOR_WORKING_TIME   = 8;
   NOR_WORKING_DAYS   = 30;
//// 2010.01.01 변경
//   WORKINGTIMEMONTH   = 209;
   WORKINGTIMEMONTH   = 184;
////////////////////////
   MAX_FAMILY         = 5;



     Function gbn_calc01_ja_proc( ipay_dt      ,
                                  ipay_cd      ,
                                  ijobtype1_cd ,
                                  ikita        ,
                                  iROW_CNT : String ;
                                  ITEM_LIST : Variant ;
                                  iid_wk   : String   ;
                                  mMemo  : TMemo ) : Double;

     Procedure clear_all_variables_gbn;
     function fn_get_ilsu: Integer;
     Function calc_year_norest : LongInt;
     Function fn_get_normalsal() : Integer;
     Procedure fn_calc_norest_jigub;  //* 연월차 수당　산정

     function fn_get_norsal(): Integer;   // 본봉 : 기본급 + 직책수당 + 장애인진료수당(?)
     function  fn_get_family(): Integer;      // 가족수당
     function  fn_InternYn(): String;

implementation

uses GBDMT,  GBSALBCT,GBMOSALT, comfunc, pay, mUtils;


Function gbn_calc01_ja_proc( ipay_dt      ,
                             ipay_cd      ,
                             ijobtype1_cd ,
                             ikita        ,
                             iROW_CNT : String ;
                             ITEM_LIST : Variant ;
                             iid_wk   : String  ;
                             mMemo  : TMemo ) : Double;
var
  i, count  : Integer;
  fail_sum  : Double;
begin
   TVAC_BASE_MN_S :=  30000;   ///* 효도휴가비의 기준금액(小) = 30,000원  */
   TVAC_BASE_MN_L :=  50000;   ///* 효도휴가비의 기준금액(大) = 50,000원  */

   fail_sum := 0;

   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;
   Query1.LockType :=  ltBatchOptimistic;
   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   Query2.LockType :=  ltBatchOptimistic;
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   Query3.LockType :=  ltBatchOptimistic;


   i_CALC_CNT := 0; ///* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

   PAY_DT      := ipay_dt;
   PAY_CD      := ipay_cd;
   JOBTYPE1_CD := ijobtype1_cd;
   KITA        := ikita;
   ROW_CNT     := iROW_CNT;
   ID_WK       := iid_wk;
   I_ITEM_LIST := ITEM_LIST;
   m_Memo      := mMemo;
   PAY_YM_1    := Get_Pay_Before_Month(PAY_DT);
   PAY_YM_2    := Get_Pay_Before_Month(PAY_YM_1);
   PAY_YYYY    := Copy(PAY_DT,1,4);

   ///* 급여계산에 사용되는 변수를 모두 지운다 */
   clear_all_variables_gbn;

   ///* 급여작업/기준일, 근태기준일을 구한다. */
   get_last_pay_working_day();

   count := StrToInt(ROW_CNT);

   if ( count > 0  ) then ///**일부 계산**/
   begin
      ///* 개인번호 갯수 만큼 루프를 돌린다 */
      for i := 0  to count - 1 do
      begin
         ID_CALC := Copy(I_ITEM_LIST[i], 1, 7);  //작업할 개인번호*/
         ///*----------------------------------------------------------------*
         //*  연월차 계산 MAIN 모듈                                          *
         //*----------------------------------------------------------------*/
         i_CALC_CNT := count; ///*부분계산이면 i_CALC_CNT가 0보다 커진다.*/

         fail_sum := fail_sum + calc_year_norest;
      end;
   end
   else ///**전체 계산**/
   begin
      ID_CALC  := '';   ///*    개인번호 clear      */

      if clear_exist_total_data() = 0 then
         exit;

      fail_sum := calc_year_norest;
   end;
   Result :=  fail_sum ;
end;

///*----------------------------------------------------------------------------*
// *    연월차 계산                                                             *
// *----------------------------------------------------------------------------*/
Function calc_year_norest : LongInt;
var
    i_sum  : Integer;
    fail_cnt  : LongInt;
begin
    i_sum := 0 ;
    fail_cnt := 0;
    i_sum := fn_get_workid();

    if  ( i_sum = 0 ) then  ///*  급여계산 대상자가 없다면  */
        Result := 0;

     ///*-----------------------------------------------------------------------
      //급여기본정보 TABLE을 읽는다.
     //-------------------------------------------------------------------------*/
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT ID             tsa_ID          ,       /*개인번호                */ ');
          Sql.Add('         JOBTYPE_CD     tsa_JOBTYPE_CD  ,       /*직종코드                */ ');
          Sql.Add('         NM             tsa_NM          ,       /*성명                    */ ');
          Sql.Add('         SSN            tsa_SSN         ,       /*주민등록번호            */ ');
          Sql.Add('         JOBTYPE1_CD    tsa_JOBTYPE1_CD ,       /*직종구분                */ ');
          Sql.Add('         POSRK_CD       tsa_POSRK_CD    ,       /*직급코드                */ ');
          Sql.Add('         NEW_PYSTEP     tsa_NEW_PYSTEP  ,       /*최신호봉                */ ');
          Sql.Add('         OLD_PYSTEP     tsa_OLD_PYSTEP  ,       /*구호봉                  */ ');
          Sql.Add('         CU_DUTY_CD     tsa_CU_DUTY_CD  ,       /*현재직책코드            */ ');
          Sql.Add('         COST_UNT_CD    tsa_COST_UNT_CD ,       /*책임회계단위코드        */ ');
          Sql.Add('         PYSTEP_DT      tsa_PYSTEP_DT   ,       /*현호봉승급기준일자      */ ');
          Sql.Add('         IN_HOSPI_DT    tsa_IN_HOSPI_DT ,       /*입사일자                */ ');
          Sql.Add('         ENTR_CLS_CD    tsa_ENTR_CLS_CD ,       /*발령구분코드            */ ');
          Sql.Add('         OLD_ID         tsa_OLD_ID      ,       /*이전개인번호            */ ');
          Sql.Add('         RINSU_CP       tsa_RINSU_CP    ,       /*단체퇴직보험가입회사    */ ');
          Sql.Add('         RINSU_NO       tsa_RINSU_NO    ,       /*단체퇴직보험가입번호    */ ');
          Sql.Add('         RET_PEN_CP     tsa_RET_PEN_CP  ,       /*퇴직연금가입회사        */ ');
          Sql.Add('         RET_PEN_NO     tsa_RET_PEN_NO  ,       /*퇴직연금가입번호        */ ');
          Sql.Add('         PYBON_CLS      tsa_PYBON_CLS   ,       /*급상여처리구분          */ ');
          Sql.Add('         OTH_CLS        tsa_OTH_CLS     ,       /*기타처리구분            */ ');
          Sql.Add('         SPSE           tsa_SPSE        ,       /*배우자                  */ ');
          Sql.Add('         DTAX_SPRT      tsa_DTAX_SPRT   ,       /*세공제부양가족          */ ');
          Sql.Add('         SPRT           tsa_SPRT        ,       /*부양가족                */ ');
          Sql.Add('         ROLD_SPRT      tsa_ROLD_SPRT   ,       /*경로부양                */ ');
          Sql.Add('         CRIPPLE        tsa_CRIPPLE     ,       /*장애자                  */ ');
          Sql.Add('         F_HUSEH        tsa_F_HUSEH     ,       /*여자세대주              */ ');
          Sql.Add('         NO_HOUSE       tsa_NO_HOUSE    ,       /*무주택                  */ ');
          Sql.Add('         DINCME_D       tsa_DINCME_D    ,       /*맞벌이공제구분          */ ');
          Sql.Add('         SPARE_1        tsa_SPARE_1     ,       /*예비1                   */ ');
          Sql.Add('         SPARE_2        tsa_SPARE_2     ,       /*예비2                   */ ');
          Sql.Add('         DUTY_ALWCD     tsa_DUTY_ALWCD  ,       /*직책수당코드            */ ');
          Sql.Add('         TECH_ALWCD     tsa_TECH_ALWCD  ,       /*기술수당코드            */ ');
          Sql.Add('         MNTR_ALWCD     tsa_MNTR_ALWCD  ,       /*출납수당코드            */ ');
          Sql.Add('         SPEC_ALWCD     tsa_SPEC_ALWCD  ,       /*별정수당코드            */ ');
          Sql.Add('         SP_C_ALWCD     tsa_SP_C_ALWCD  ,       /*별정직책수당코드        */ ');
          Sql.Add('         SP_P_ALWCD     tsa_SP_P_ALWCD  ,       /*별정업무보조수당코드    */ ');
          Sql.Add('         SP_E_ALWCD     tsa_SP_E_ALWCD  ,       /*별정전문직수당코드      */ ');
          Sql.Add('         AUDT_ALWCD     tsa_AUDT_ALWCD  ,       /*감사수당코드            */ ');
          Sql.Add('         SEC_ALWCD      tsa_SEC_ALWCD   ,       /*비서수당코드            */ ');
          Sql.Add('         LDR_ALWCD      tsa_LDR_ALWCD   ,       /*반장수당코드            */ ');
          Sql.Add('         FXMN_ALWCD     tsa_FXMN_ALWCD  ,       /*정액수당코드            */ ');
          Sql.Add('         DNGR_ALWCD     tsa_DNGR_ALWCD  ,       /*위험수당코드            */ ');
          Sql.Add('         DWOO_ALWCD     tsa_DWOO_ALWCD  ,       /*대우수당코드            */ ');
          Sql.Add('         PRMT_ALWCD     tsa_PRMT_ALWCD  ,       /*업무보조비코드          */ ');
          Sql.Add('         OTH1_ALWCD     tsa_OTH1_ALWCD  ,       /*기타수당코드1           */ ');
          Sql.Add('         OTH2_ALWCD     tsa_OTH2_ALWCD  ,       /*기타수당코드2           */ ');
          Sql.Add('         OTH3_ALWCD     tsa_OTH3_ALWCD  ,       /*기타수당코드3           */ ');
          Sql.Add('         OTH4_ALWCD     tsa_OTH4_ALWCD  ,       /*기타수당코드4           */ ');
          Sql.Add('         OTH5_ALWCD     tsa_OTH5_ALWCD  ,       /*기타수당코드5           */ ');
          Sql.Add('         BBNS_ALW       tsa_BBNS_ALW    ,       /*책정상여수당            */ ');
          Sql.Add('         UNFEE_DEDCD    tsa_UNFEE_DEDCD ,       /*노조회비코드            */ ');
          Sql.Add('         DON_DEDCD      tsa_DON_DEDCD   ,       /*기숙사비코드            */ ');
          Sql.Add('         LFUND_DEDCD    tsa_LFUND_DEDCD ,       /*장기발전기금코드        */ ');
          Sql.Add('         ASCN_DEDCD     tsa_ASCN_DEDCD  ,       /*협회비코드              */ ');
          Sql.Add('         HAMSU_DEDCD    tsa_HAMSU_DEDCD ,       /*함수회비코드            */ ');
          Sql.Add('         PARKI_DEDCD    tsa_PARKI_DEDCD ,       /*주차요금코드            */ ');
          Sql.Add('         BNKLN_DEDCD    tsa_BNKLN_DEDCD ,       /*은행대출금코드          */ ');
          Sql.Add('         TENI_DEDCD     tsa_TENI_DEDCD  ,       /*테니스회비코드          */ ');
          Sql.Add('         DOCT_DEDCD     tsa_DOCT_DEDCD  ,       /*의국회비코드            */ ');
          Sql.Add('         IMMI_DEDCD     tsa_IMMI_DEDCD  ,       /*내과임상공제코드        */ ');
          Sql.Add('         OTH1_DEDCD     tsa_OTH1_DEDCD  ,       /*기타공제코드1           */ ');
          Sql.Add('         OTH2_DEDCD     tsa_OTH2_DEDCD  ,       /*기타공제코드2           */ ');
          Sql.Add('         OTH3_DEDCD     tsa_OTH3_DEDCD  ,       /*기타공제코드3           */ ');
          Sql.Add('         OTH4_DEDCD     tsa_OTH4_DEDCD  ,       /*기타공제코드4           */ ');
          Sql.Add('         OTH5_DEDCD     tsa_OTH5_DEDCD  ,       /*기타공제코드5           */ ');
          Sql.Add('         MIDDLE_CLS     tsa_MIDDLE_CLS  ,       /*중학학자금구분          */ ');
          Sql.Add('         HIGH_CLS       tsa_HIGH_CLS    ,       /*고교학자금구분          */ ');
          Sql.Add('         UNIV_FEE       tsa_UNIV_FEE    ,       /*대학학자금              */ ');
          Sql.Add('         WK_ABS_CLS     tsa_WK_ABS_CLS  ,       /*근태예비                */ ');
          Sql.Add('         WK_CUT_CLS     tsa_WK_CUT_CLS  ,       /*근태감봉구분            */ ');
          Sql.Add('         WK_CUT_FDT     tsa_WK_CUT_FDT  ,       /*근태감봉시작일자        */ ');
          Sql.Add('         WK_CUT_TDT     tsa_WK_CUT_TDT  ,       /*근태감봉종료일자        */ ');
          Sql.Add('         WK_SIC_CLS     tsa_WK_SIC_CLS  ,       /*근태병가구분            */ ');
          Sql.Add('         WK_SIC_FDT     tsa_WK_SIC_FDT  ,       /*근태병가시작일자        */ ');
          Sql.Add('         WK_SIC_TDT     tsa_WK_SIC_TDT  ,       /*근태병가종료일자        */ ');
          Sql.Add('         WK_SUS_CLS     tsa_WK_SUS_CLS  ,       /*근태휴직구분            */ ');
          Sql.Add('         WK_SUS_FDT     tsa_WK_SUS_FDT  ,       /*근태휴직시작일자        */ ');
          Sql.Add('         WK_SUS_TDT     tsa_WK_SUS_TDT  ,       /*근태휴직종료일자        */ ');
          Sql.Add('         WK_EDU_CLS     tsa_WK_EDU_CLS  ,       /*근태연수구분            */ ');
          Sql.Add('         WK_EDU_FDT     tsa_WK_EDU_FDT  ,       /*근태연수시작일자        */ ');
          Sql.Add('         WK_EDU_TDT     tsa_WK_EDU_TDT  ,       /*근태연수종료일자        */ ');
          Sql.Add('         WK_PA_CLS      tsa_WK_PA_CLS   ,       /*근태파견구분            */ ');
          Sql.Add('         WK_PA_FDT      tsa_WK_PA_FDT   ,       /*근태파견시작일자        */ ');
          Sql.Add('         WK_PA_TDT      tsa_WK_PA_TDT   ,       /*근태파견종료일자        */ ');
          Sql.Add('         PA_PL_CLS      tsa_PA_PL_CLS   ,       /*파견지구분              */ ');
          Sql.Add('         WK_SSP_CLS     tsa_WK_SSP_CLS  ,       /*근태정직구분            */ ');
          Sql.Add('         WK_SSP_FDT     tsa_WK_SSP_FDT  ,       /*근태정직시작일자        */ ');
          Sql.Add('         WK_SSP_TDT     tsa_WK_SSP_TDT  ,       /*근태정직종료일자        */ ');
          Sql.Add('         WK_OTH1        tsa_WK_OTH1     ,       /*근태기타근태코드1       */ ');
          Sql.Add('         WK_OTH1_FDT    tsa_WK_OTH1_FDT ,       /*근태기타1시작일자       */ ');
          Sql.Add('         WK_OTH1_TDT    tsa_WK_OTH1_TDT ,       /*근태기타1종료일자       */ ');
          Sql.Add('         WK_OTH2        tsa_WK_OTH2     ,       /*근태기타근태코드2       */ ');
          Sql.Add('         WK_OTH3        tsa_WK_OTH3     ,       /*근태기타근태코드3       */ ');
          Sql.Add('         OT_HOL_WK      tsa_OT_HOL_WK   ,       /*특근휴근일수            */ ');
          Sql.Add('         OT_OVR_TM      tsa_OT_OVR_TM   ,       /*특근시간외근무시간      */ ');
          Sql.Add('         OT_NGT_TM      tsa_OT_NGT_TM   ,       /*특근야간근무시간        */ ');
          Sql.Add('         OT_NORMAL      tsa_OT_NORMAL   ,       /*특근통상야근            */ ');
          Sql.Add('         OT_PTM_WTM     tsa_OT_PTM_WTM  ,       /*특근시간제근무시간      */ ');
          Sql.Add('         OT_PTM_OTM     tsa_OT_PTM_OTM  ,       /*특근시간제시간외시간    */ ');
          Sql.Add('         OT_TM1         tsa_OT_TM1      ,       /*특근명절근무시간        */ ');
          Sql.Add('         OT_TM2         tsa_OT_TM2      ,       /*특근시간제주휴일시간    */ ');
          Sql.Add('         OT_TM3         tsa_OT_TM3      ,       /*특근기타시간3           */ ');
          Sql.Add('         OT_TM4         tsa_OT_TM4      ,       /*특근기타시간4           */ ');
          Sql.Add('         ABS_DAYS       tsa_ABS_DAYS    ,       /*결근일수                */ ');
          Sql.Add('         OTH_PY1        tsa_OTH_PY1     ,       /*기타지급1               */ ');
          Sql.Add('         OTH_PY2        tsa_OTH_PY2     ,       /*기타지급2               */ ');
          Sql.Add('         TEEN_FEE       tsa_TEEN_FEE    ,       /*중고학자금              */ ');
          Sql.Add('         TEACH_NO       tsa_TEACH_NO    ,       /*교원공제번호            */ ');
          Sql.Add('         TEACH_NUM      tsa_TEACH_NUM   ,       /*교원공제구좌수          */ ');
          Sql.Add('         TEACH_MN       tsa_TEACH_MN    ,       /*교원공제금              */ ');
          Sql.Add('         TEACH_LND      tsa_TEACH_LND   ,       /*교원공제대출금          */ ');
          Sql.Add('         NPEN_MONY      tsa_NPEN_MONY   ,       /*국민연금                */ ');
          Sql.Add('         NPEN_GRCD      tsa_NPEN_GRCD   ,       /*국민연금등급코드        */ ');
          Sql.Add('         NPEN_DCSN      tsa_NPEN_DCSN   ,       /*국민연금결정액          */ ');
          Sql.Add('         OTH_D_MN1      tsa_OTH_D_MN1   ,       /*기타공제금액1           */ ');
          Sql.Add('         OTH_D_MN2      tsa_OTH_D_MN2   ,       /*기타공제금액2           */ ');
          Sql.Add('         DEPOSIT        tsa_DEPOSIT     ,       /*정산예치금              */ ');
          Sql.Add('         CAREINS_NO     tsa_CAREINS_NO  ,       /*의료보험증번호          */ ');
          Sql.Add('         PY_BNK_CD1     tsa_PY_BNK_CD1  ,       /*지급은행코드1           */ ');
          Sql.Add('         PY_BOOK_1      tsa_PY_BOOK_1   ,       /*급여이체통장번호1       */ ');
          Sql.Add('         PY_BNK_CD2     tsa_PY_BNK_CD2  ,       /*지급은행코드2           */ ');
          Sql.Add('         PY_BOOK_2      tsa_PY_BOOK_2   ,       /*급여이체통장번호2       */ ');
          Sql.Add('         B_RATE         tsa_B_RATE      ,       /*상여지급율              */ ');
          Sql.Add('         RET_M_NY       tsa_RET_M_NY    ,       /*퇴직금중간정산일자      */ ');
          Sql.Add('         RET_DT         tsa_RET_DT              /*퇴직일자                */ ');
          Sql.Add('   FROM GBSALBCT                                                             ');
          Sql.Add('  WHERE 1        =   1                                                       ');
          Sql.Add('    AND LEN(ID)  =   7                                                       ');
          if Trim(JOBTYPE1_CD) <> '' then
          Sql.Add('    AND JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + '''     ');
          Sql.Add('    AND COST_UNT_CD != ''BOH''                                               ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('    AND  ID  =  ISNULL(' + '''' + Trim(ID_CALC) + ''', ID )  ');
          //Sql.Add('    AND  ISNULL( RET_DT, ' + '''' + Trim(PAY_DT) + ''' ) >= :FPAY_DT         ');
          Sql.Add('  ORDER BY ID                                                                ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
     end;

    Query1.First;
    while Not Query1.Eof do
    begin
        ///* 계산에 사용되는 변수를 모두지운다. */
        clear_all_variables_gbn;

        clear_all_variables();

        tsa_ID               :=  Query1.FieldByName('tsa_ID').AsString;         	    //*P     개인번호                */
        tsa_JOBTYPE_CD       :=  Query1.FieldByName('tsa_JOBTYPE_CD').AsString; 	    //*      직종코드                */
        tsa_NM               :=  Query1.FieldByName('tsa_NM').AsString;         	    //*      성명                    */
        tsa_SSN              :=  Query1.FieldByName('tsa_SSN').AsString;        	    //*      주민등록번호            */
        tsa_JOBTYPE1_CD      :=  Query1.FieldByName('tsa_JOBTYPE1_CD').AsString;	    //*      직종구분                */
        tsa_POSRK_CD         :=  Query1.FieldByName('tsa_POSRK_CD').AsString;   	    //*      직급코드                */
        tsa_NEW_PYSTEP       :=  Query1.FieldByName('tsa_NEW_PYSTEP').AsString; 	    //*      최신호봉                */
        tsa_OLD_PYSTEP       :=  Query1.FieldByName('tsa_OLD_PYSTEP').AsString; 	    //*      구호봉                  */
        tsa_CU_DUTY_CD       :=  Query1.FieldByName('tsa_CU_DUTY_CD').AsString; 	    //*      현재직책코드            */
        tsa_COST_UNT_CD      :=  Query1.FieldByName('tsa_COST_UNT_CD').AsString;	    //*      책임회계단위코드        */
        tsa_PYSTEP_DT        :=  Query1.FieldByName('tsa_PYSTEP_DT').AsString;  	    //*      현호봉승급기준일자      */
        tsa_IN_HOSPI_DT      :=  Query1.FieldByName('tsa_IN_HOSPI_DT').AsString;	    //*      입사일자                */
        tsa_ENTR_CLS_CD      :=  Query1.FieldByName('tsa_ENTR_CLS_CD').AsString;	    //*      발령구분코드            */
        tsa_OLD_ID           :=  Query1.FieldByName('tsa_OLD_ID').AsString;     	    //*      이전개인번호            */
        tsa_RINSU_CP         :=  Query1.FieldByName('tsa_RINSU_CP').AsString;   	    //*      단체퇴직보험가입회사    */
        tsa_RINSU_NO         :=  Query1.FieldByName('tsa_RINSU_NO').AsString;   	    //*      단체퇴직보험가입번호    */
        tsa_RET_PEN_CP       :=  Query1.FieldByName('tsa_RET_PEN_CP').AsString; 	    //*      퇴직연금가입회사        */
        tsa_RET_PEN_NO       :=  Query1.FieldByName('tsa_RET_PEN_NO').AsString; 	    //*      퇴직연금가입번호        */
        tsa_PYBON_CLS        :=  Query1.FieldByName('tsa_PYBON_CLS').AsString;  	    //*      급상여처리구분          */
        tsa_OTH_CLS          :=  Query1.FieldByName('tsa_OTH_CLS').AsString;    	    //*      기타처리구분            */
        tsa_SPSE             :=  Query1.FieldByName('tsa_SPSE').AsString;       	    //*      배우자                  */
        tsa_DTAX_SPRT        :=  Query1.FieldByName('tsa_DTAX_SPRT').AsInteger;  	    //*      세공제부양가족          */
        tsa_SPRT             :=  Query1.FieldByName('tsa_SPRT').AsInteger;       	    //*      부양가족                */
        tsa_ROLD_SPRT        :=  Query1.FieldByName('tsa_ROLD_SPRT').AsInteger;  	    //*      경로부양                */
        tsa_CRIPPLE          :=  Query1.FieldByName('tsa_CRIPPLE').AsInteger;    	    //*      장애자                  */
        tsa_F_HUSEH          :=  Query1.FieldByName('tsa_F_HUSEH').AsString;    	    //*      여자세대주              */
        tsa_NO_HOUSE         :=  Query1.FieldByName('tsa_NO_HOUSE').AsString;   	    //*      무주택                  */
        tsa_DINCME_D         :=  Query1.FieldByName('tsa_DINCME_D').AsString;   	    //*      맞벌이공제구분          */
        tsa_SPARE_1          :=  Query1.FieldByName('tsa_SPARE_1').AsInteger;    	    //*      예비1                   */
        tsa_SPARE_2          :=  Query1.FieldByName('tsa_SPARE_2').AsInteger;    	    //*      예비2                   */
        tsa_DUTY_ALWCD       :=  Query1.FieldByName('tsa_DUTY_ALWCD').AsString; 	    //*      직책수당코드            */
        tsa_TECH_ALWCD       :=  Query1.FieldByName('tsa_TECH_ALWCD').AsString; 	    //*      기술수당코드            */
        tsa_MNTR_ALWCD       :=  Query1.FieldByName('tsa_MNTR_ALWCD').AsString; 	    //*      출납수당코드            */
        tsa_SPEC_ALWCD       :=  Query1.FieldByName('tsa_SPEC_ALWCD').AsString; 	    //*      별정수당코드            */
        tsa_SP_C_ALWCD       :=  Query1.FieldByName('tsa_SP_C_ALWCD').AsString; 	    //*      별정직책수당코드        */
        tsa_SP_P_ALWCD       :=  Query1.FieldByName('tsa_SP_P_ALWCD').AsString; 	    //*      별정업무보조수당코드    */
        tsa_SP_E_ALWCD       :=  Query1.FieldByName('tsa_SP_E_ALWCD').AsString; 	    //*      별정전문직수당코드      */
        tsa_AUDT_ALWCD       :=  Query1.FieldByName('tsa_AUDT_ALWCD').AsString; 	    //*      감사수당코드            */
        tsa_SEC_ALWCD        :=  Query1.FieldByName('tsa_SEC_ALWCD').AsString;  	    //*      비서수당코드            */
        tsa_LDR_ALWCD        :=  Query1.FieldByName('tsa_LDR_ALWCD').AsString;  	    //*      반장수당코드            */
        tsa_FXMN_ALWCD       :=  Query1.FieldByName('tsa_FXMN_ALWCD').AsString; 	    //*      정액수당코드            */
        tsa_DNGR_ALWCD       :=  Query1.FieldByName('tsa_DNGR_ALWCD').AsString; 	    //*      위험수당코드            */
        tsa_DWOO_ALWCD       :=  Query1.FieldByName('tsa_DWOO_ALWCD').AsString; 	    //*      대우수당코드            */
        tsa_PRMT_ALWCD       :=  Query1.FieldByName('tsa_PRMT_ALWCD').AsString; 	    //*      업무보조비코드          */
        tsa_OTH1_ALWCD       :=  Query1.FieldByName('tsa_OTH1_ALWCD').AsString; 	    //*      기타수당코드1           */
        tsa_OTH2_ALWCD       :=  Query1.FieldByName('tsa_OTH2_ALWCD').AsString; 	    //*      기타수당코드2           */
        tsa_OTH3_ALWCD       :=  Query1.FieldByName('tsa_OTH3_ALWCD').AsString; 	    //*      기타수당코드3           */
        tsa_OTH4_ALWCD       :=  Query1.FieldByName('tsa_OTH4_ALWCD').AsString; 	    //*      기타수당코드4           */
        tsa_OTH5_ALWCD       :=  Query1.FieldByName('tsa_OTH5_ALWCD').AsString; 	    //*      기타수당코드5           */
        tsa_BBNS_ALW         :=  Query1.FieldByName('tsa_BBNS_ALW').AsInteger;         // 상여수당
        tsa_UNFEE_DEDCD      :=  Query1.FieldByName('tsa_UNFEE_DEDCD').AsString;	    //*      노조회비코드            */
        tsa_DON_DEDCD        :=  Query1.FieldByName('tsa_DON_DEDCD').AsString;  	    //*      기숙사비코드            */
        tsa_LFUND_DEDCD      :=  Query1.FieldByName('tsa_LFUND_DEDCD').AsString;	    //*      장기발전기금코드        */
        tsa_ASCN_DEDCD       :=  Query1.FieldByName('tsa_ASCN_DEDCD').AsString; 	    //*      협회비코드              */
        tsa_HAMSU_DEDCD      :=  Query1.FieldByName('tsa_HAMSU_DEDCD').AsString;	    //*      함수회비코드            */
        tsa_PARKI_DEDCD      :=  Query1.FieldByName('tsa_PARKI_DEDCD').AsString;	    //*      주차요금코드            */
        tsa_BNKLN_DEDCD      :=  Query1.FieldByName('tsa_BNKLN_DEDCD').AsString;	    //*      은행대출금코드          */
        tsa_TENI_DEDCD       :=  Query1.FieldByName('tsa_TENI_DEDCD').AsString; 	    //*      테니스회비코드          */
        tsa_DOCT_DEDCD       :=  Query1.FieldByName('tsa_DOCT_DEDCD').AsString; 	    //*      의국회비코드            */
        tsa_IMMI_DEDCD       :=  Query1.FieldByName('tsa_IMMI_DEDCD').AsString; 	    //*      내과임상공제코드        */
        tsa_OTH1_DEDCD       :=  Query1.FieldByName('tsa_OTH1_DEDCD').AsString; 	    //*      기타공제코드1           */
        tsa_OTH2_DEDCD       :=  Query1.FieldByName('tsa_OTH2_DEDCD').AsString; 	    //*      기타공제코드2           */
        tsa_OTH3_DEDCD       :=  Query1.FieldByName('tsa_OTH3_DEDCD').AsString; 	    //*      기타공제코드3           */
        tsa_OTH4_DEDCD       :=  Query1.FieldByName('tsa_OTH4_DEDCD').AsString; 	    //*      기타공제코드4           */
        tsa_OTH5_DEDCD       :=  Query1.FieldByName('tsa_OTH5_DEDCD').AsString; 	    //*      기타공제코드5           */
        tsa_MIDDLE_CLS       :=  Query1.FieldByName('tsa_MIDDLE_CLS').AsString; 	    //*      중학학자금구분          */
        tsa_HIGH_CLS         :=  Query1.FieldByName('tsa_HIGH_CLS').AsString;   	    //*      고교학자금구분          */
        tsa_UNIV_FEE         :=  Query1.FieldByName('tsa_UNIV_FEE').AsInteger;   	    //*      대학학자금              */
        tsa_WK_ABS_CLS       :=  Query1.FieldByName('tsa_WK_ABS_CLS').AsString; 	    //*      근태예비(의료보험등급)                */
        tsa_WK_CUT_CLS       :=  Query1.FieldByName('tsa_WK_CUT_CLS').AsString; 	    //*      근태감봉구분            */
        tsa_WK_CUT_FDT       :=  Query1.FieldByName('tsa_WK_CUT_FDT').AsString; 	    //*      근태감봉시작일자        */
        tsa_WK_CUT_TDT       :=  Query1.FieldByName('tsa_WK_CUT_TDT').AsString; 	    //*      근태감봉종료일자        */
        tsa_WK_SIC_CLS       :=  Query1.FieldByName('tsa_WK_SIC_CLS').AsString; 	    //*      근태병가구분            */
        tsa_WK_SIC_FDT       :=  Query1.FieldByName('tsa_WK_SIC_FDT').AsString; 	    //*      근태병가시작일자        */
        tsa_WK_SIC_TDT       :=  Query1.FieldByName('tsa_WK_SIC_TDT').AsString; 	    //*      근태병가종료일자        */
        tsa_WK_SUS_CLS       :=  Query1.FieldByName('tsa_WK_SUS_CLS').AsString; 	    //*      근태휴직구분            */
        tsa_WK_SUS_FDT       :=  Query1.FieldByName('tsa_WK_SUS_FDT').AsString; 	    //*      근태휴직시작일자        */
        tsa_WK_SUS_TDT       :=  Query1.FieldByName('tsa_WK_SUS_TDT').AsString; 	    //*      근태휴직종료일자        */
        tsa_WK_EDU_CLS       :=  Query1.FieldByName('tsa_WK_EDU_CLS').AsString; 	    //*      근태연수구분            */
        tsa_WK_EDU_FDT       :=  Query1.FieldByName('tsa_WK_EDU_FDT').AsString; 	    //*      근태연수시작일자        */
        tsa_WK_EDU_TDT       :=  Query1.FieldByName('tsa_WK_EDU_TDT').AsString; 	    //*      근태연수종료일자        */
        tsa_WK_PA_CLS        :=  Query1.FieldByName('tsa_WK_PA_CLS').AsString;  	    //*      근태파견구분            */
        tsa_WK_PA_FDT        :=  Query1.FieldByName('tsa_WK_PA_FDT').AsString;  	    //*      근태파견시작일자        */
        tsa_WK_PA_TDT        :=  Query1.FieldByName('tsa_WK_PA_TDT').AsString;  	    //*      근태파견종료일자        */
        tsa_PA_PL_CLS        :=  Query1.FieldByName('tsa_PA_PL_CLS').AsString;  	    //*      파견지구분              */
        tsa_WK_SSP_CLS       :=  Query1.FieldByName('tsa_WK_SSP_CLS').AsString; 	    //*      근태정직구분            */
        tsa_WK_SSP_FDT       :=  Query1.FieldByName('tsa_WK_SSP_FDT').AsString; 	    //*      근태정직시작일자        */
        tsa_WK_SSP_TDT       :=  Query1.FieldByName('tsa_WK_SSP_TDT').AsString; 	    //*      근태정직종료일자        */
        tsa_WK_OTH1          :=  Query1.FieldByName('tsa_WK_OTH1').AsString;    	    //*      근태기타근태코드1       */
        tsa_WK_OTH1_FDT      :=  Query1.FieldByName('tsa_WK_OTH1_FDT').AsString;	    //*      근태기타1시작일자       */
        tsa_WK_OTH1_TDT      :=  Query1.FieldByName('tsa_WK_OTH1_TDT').AsString;	    //*      근태기타1종료일자       */
        tsa_WK_OTH2          :=  Query1.FieldByName('tsa_WK_OTH2').AsString;    	    //*      근태기타근태코드2       */
        tsa_WK_OTH3          :=  Query1.FieldByName('tsa_WK_OTH3').AsString;    	    //*      근태기타근태코드3       */
        tsa_OT_HOL_WK        :=  Query1.FieldByName('tsa_OT_HOL_WK').AsInteger;  	    //*      특근휴근일수            */
        tsa_OT_OVR_TM        :=  Query1.FieldByName('tsa_OT_OVR_TM').AsInteger;  	    //*      특근시간외근무시간      */
        tsa_OT_NGT_TM        :=  Query1.FieldByName('tsa_OT_NGT_TM').AsInteger;  	    //*      특근야간근무시간        */
        tsa_OT_NORMAL        :=  Query1.FieldByName('tsa_OT_NORMAL').AsInteger;  	    //*      특근통상야근            */
        tsa_OT_PTM_WTM       :=  Query1.FieldByName('tsa_OT_PTM_WTM').AsInteger; 	    //*      특근시간제근무시간      */
        tsa_OT_PTM_OTM       :=  Query1.FieldByName('tsa_OT_PTM_OTM').AsInteger; 	    //*      특근시간제시간외시간    */
        tsa_OT_TM1           :=  Query1.FieldByName('tsa_OT_TM1').AsInteger;     	    //*      특근명절근무시간        */
        tsa_OT_TM2           :=  Query1.FieldByName('tsa_OT_TM2').AsInteger;     	    //*      특근시간제주휴일시간    */
        tsa_OT_TM3           :=  Query1.FieldByName('tsa_OT_TM3').AsInteger;     	    //*      특근기타시간3           */
        tsa_OT_TM4           :=  Query1.FieldByName('tsa_OT_TM4').AsInteger;     	    //*      특근기타시간4           */
        tsa_ABS_DAYS         :=  Query1.FieldByName('tsa_ABS_DAYS').AsInteger;   	    //*      결근일수                */
        tsa_OTH_PY1          :=  Query1.FieldByName('tsa_OTH_PY1').AsInteger;    	    //*      기타지급1               */
        tsa_OTH_PY2          :=  Query1.FieldByName('tsa_OTH_PY2').AsInteger;    	    //*      기타지급2               */
        tsa_TEEN_FEE         :=  Query1.FieldByName('tsa_TEEN_FEE').AsInteger;   	    //*      중고학자금              */
        tsa_TEACH_NO         :=  Query1.FieldByName('tsa_TEACH_NO').AsString;   	    //*      교원공제번호            */
        tsa_TEACH_NUM        :=  Query1.FieldByName('tsa_TEACH_NUM').AsInteger;  	    //*      교원공제구좌수          */
        tsa_TEACH_MN         :=  Query1.FieldByName('tsa_TEACH_MN').AsInteger;       	    //*      교원공제금              */
        tsa_TEACH_LND        :=  Query1.FieldByName('tsa_TEACH_LND').AsInteger;	      //*      교원공제대출금          */
        tsa_NPEN_MONY        :=  Query1.FieldByName('tsa_NPEN_MONY').AsInteger;	      //*      국민연금                */
        tsa_NPEN_GRCD        :=  Query1.FieldByName('tsa_NPEN_GRCD').AsString;  	    //*      국민연금등급코드        */
        tsa_NPEN_DCSN        :=  Query1.FieldByName('tsa_NPEN_DCSN').AsInteger;	      //*      국민연금결정액          */
        tsa_OTH_D_MN1        :=  Query1.FieldByName('tsa_OTH_D_MN1').AsInteger;	      //*      기타공제금액1           */
        tsa_OTH_D_MN2        :=  Query1.FieldByName('tsa_OTH_D_MN2').AsInteger;	      //*      기타공제금액2           */
        tsa_DEPOSIT          :=  Query1.FieldByName('tsa_DEPOSIT').AsInteger;	        //*      정산예치금              */
        tsa_CAREINS_NO       :=  Query1.FieldByName('tsa_CAREINS_NO').AsString; 	    //*      의료보험증번호          */
        tsa_PY_BNK_CD1       :=  Query1.FieldByName('tsa_PY_BNK_CD1').AsString; 	    //*      지급은행코드1           */
        tsa_PY_BOOK_1        :=  Query1.FieldByName('tsa_PY_BOOK_1').AsString;  	    //*      급여이체통장번호1       */
        tsa_PY_BNK_CD2       :=  Query1.FieldByName('tsa_PY_BNK_CD2').AsString; 	    //*      지급은행코드2           */
        tsa_PY_BOOK_2        :=  Query1.FieldByName('tsa_PY_BOOK_2').AsString;  	    //*      급여이체통장번호2       */
        tsa_B_RATE           :=  Query1.FieldByName('tsa_B_RATE').AsFloat;	         //*      상여지급율              */
        tsa_RET_M_NY         :=  Query1.FieldByName('tsa_RET_M_NY').AsString;   	    //*      퇴직금중간정산일자      */
        tsa_RET_DT           :=  Query1.FieldByName('tsa_RET_DT').AsString;     	    //*      퇴직일자                */

        ///* 마감처리가 되었는지 여부판단 */
        if( find_end_cls( tsa_ID) = 1 ) then
        begin
            //dce_dbgwrite (DCE_LOG_ERROR,' <%04d>. 마감처리가 되었다. \n' ,12);
            continue;
        end;

        tsa_ID := tsa_ID;
        ///* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
        if ( i_CALC_CNT > 0 ) then ///*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
            clear_exist_personal_data();

        fn_calc_norest_jigub;

        {/*  고용보험 계산에 포함되는 지급금액을 모두 더하고, 고용보험료,등급을 계산한다.
        tmo_EMP_INS  = fn_get_emp();******/ }

        if ( fn_update_pay_ja() = 1 ) then   ///*계산내역 저장. 성공값은 + 시킨다.*/
            fail_cnt := fail_cnt + 1;
        Application.ProcessMessages;
        Query1.next;
    end;  ///* end of while- 모든 해당직원의 연월차를 계산한다. */

    Result := fail_cnt;
end;


///*----------------------------------------------------------------------------*
// *    연월차 수당　산정                                                       *
// *----------------------------------------------------------------------------*/
Procedure fn_calc_norest_jigub;
var
  i_wk_amt : LongInt;
  ntemp2   : double;
begin
    i_wk_amt := 0;  ///*  */
    i_NTMP1  := 0;   ///*  */
    i_NTMP2  := 0;   ///*  */

    ///*연월차＝１월지급，전년１２월통상임금의　１５０％*/
    i_wk_amt := fn_get_normalsal();

    ///* 연월시　통상임금저장 */
    tmo_PYMT_HUND  := i_wk_amt ;
    tmo_NORMAL_SAL := i_wk_amt ;


    ///* 연월차지급수＝년차일수＋월차일수 */

    i_JIGUB_ILSU  := fn_get_ilsu;

    i_NTMP1  := 0;
    i_NTMP2  := 0;
    i_NTMP3  := 0;
    i_NTMP4  := 0;
//    i_NTMP2  := Trunc(((i_wk_amt / WORKINGTIMEMONTH) * NOR_WORKING_TIME) * 1.5 * 0.1) * 10;
//    i_NTMP3  := Trunc(((i_wk_amt / WORKINGTIMEMONTH) * NOR_WORKING_TIME) * 1.5 * 0.1) * 10;

    i_NTMP2  := Trunc(((i_wk_amt / WORKINGTIMEMONTH) * NOR_WORKING_TIME) * 1.5 );
    i_NTMP3  := Trunc(((i_wk_amt / WORKINGTIMEMONTH) * NOR_WORKING_TIME) * 1.5 );
    //연차보전수당
//    tsa_NPEN_DCSN  := Trunc(i_NTMP3 * tsa_OT_HOL_WK * 0.1) * 10 ;
    i_NTMP4        := Trunc(i_NTMP3 * tsa_OT_HOL_WK * 0.1) * 10 ;
    i_NTMP1        := Trunc(i_NTMP3 * i_JIGUB_ILSU * 0.1) * 10 ;

    i_NTMP2  := 0;
    i_NTMP3  := 0;

    ///* 연월차 수당 */
    tmo_NOREST_ALW := i_NTMP1;
    ///* 급여 총액 */
    tmo_PY_T_SUM   := i_NTMP1 + i_NTMP4;
//    tmo_EMP_INS    := URound(Trunc(tmo_PY_T_SUM * 0.0045));
    tmo_EMP_INS := fn_get_Tax_Rate('04', tmo_PY_T_SUM);
    tmo_EMP_INS := cut_10(tmo_EMP_INS);

    ///* 실지급액 */
    tmo_NETINCOM   := tmo_PY_T_SUM - tmo_EMP_INS;

    tsa_SPARE_1 := 0;
    tsa_SPARE_2 := 0;

end;



function fn_get_norsal(): Integer;   // 본봉 : 기본급 + 직책수당 + 장애인진료수당(?)
var
  wADOQuery: TADOQuery;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         Sql.Text := ' SELECT A.NORMAL_SAL                 ' +
                     '   FROM GBMOSALTJ_FIX A              ' +
                     '  WHERE A.ID = :ID                   ' +
                     '    AND A.YR = (SELECT MAX(YR)       ' +
                     '                  FROM GBMOSALTJ_FIX ' +
                     '                 WHERE ID = A.ID)    ' ;
         Parameters.ParamByName('ID').Value := tsa_ID;
         Open;

         Result := Fields[0].AsInteger;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('연봉조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

function  fn_get_family(): Integer;      // 가족수당
var
  sBaiuja, sBuyang : Integer;
begin
   tmo_SPSE := '';
   tmo_SPRT := 0;

   sBaiuja := 0;
   sBaiuja := fn_get_baiuja(tsa_ID, PAY_DT);
   if (sBaiuja > 0) then //*배우자이 1이상이면 */
   begin
       tmo_SPSE := '1';
       tmo_FAMLY_ALW := fn_get_pynmmt_n('EK', '2');
       tmo_FAMLY_ALW := (tmo_FAMLY_ALW * sBaiuja);
   end;

   sBuyang := 0;
   sBuyang  := sBuyang + fn_get_buyang_n(tsa_ID, PAY_DT);
   tmo_SPRT := sBuyang;
   if (sBuyang > 0) then //*부양가족이 1이상이면 */
   begin
      tmo_FAMLY_ALW := tmo_FAMLY_ALW + (fn_get_pynmmt_n('EK', '1') * sBuyang);
   end;
   Result := tmo_FAMLY_ALW;
   Result := tmo_FAMLY_ALW + fn_get_pynmmt_n('EK', fn_get_buyang_a_n(tsa_ID, PAY_DT));   
end;

{*----------------------------------------------------------------------------*
 *  인턴인지 확인                                                             *
 *----------------------------------------------------------------------------*}
function  fn_InternYn(): String;
var
  wADOQuery: TADOQuery;
begin
   Result := 'N';
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;

   with wADOQuery do
   begin
      try

         Sql.Clear;
         Sql.Text := '  SELECT ID, INTERN_YN    '
                   + '    FROM GAINSAMT         '
                   + '   WHERE ID = :ID         ';

         Parameters.ParamByName('ID').Value   := tsa_ID;
         Open;

         if RecordCount < 1 then
         begin
            wADOQuery.Destroy;
            exit;
         end;

         Result := Trim(FieldByName('INTERN_YN').AsString);

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('인턴여부 조회 Error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

///*----------------------------------------------------------------------------*
// *  통상임금 구하기 본봉 + 장애인 진료수당 + 상여수당
// *----------------------------------------------------------------------------*/
Function fn_get_normalsal() : LongInt;
begin
   tmo_PYMT_HUND := fn_get_norsal();
   tmo_PYMT_BON  := tmo_PYMT_HUND;        // 본봉
   tmo_FAMLY_ALW := fn_get_family();
   tmo_BNS_ALW   := tsa_BBNS_ALW;

   if (Length(tsa_OTH5_ALWCD) > 0) then  //*  장애인진료수당  **/
       tmo_OTH5_ALW := fn_get_pynmmt_n('SW', tsa_OTH5_ALWCD);

   if AnsiCompareText(fn_InternYn(), 'Y') = 0 then
   begin
       tmo_OTH5_ALW := trunc(tmo_OTH5_ALW * 0.8 * 0.1) * 10;
       tmo_PYMT_BON := trunc(tmo_PYMT_BON * 0.8 * 0.1) * 10;
       tmo_BNS_ALW  := trunc(tmo_BNS_ALW  * 0.8 * 0.1) * 10;
   end;

//   if (Length(tsa_DUTY_ALWCD) > 0) then  //*    직책수당        */
//       tmo_DUTY_ALW := fn_get_pynmmt_n('SC', tsa_DUTY_ALWCD);

   //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
   tmo_NORMAL_SAL := tmo_PYMT_BON    +   //* 100%본봉           */
//                     tmo_DUTY_ALW    + //* 직책수당           */
//                     tmo_FAMLY_ALW   + //* 가족수당           */
                     tmo_OTH5_ALW    +   //* 장애인진료수당     */
                     tmo_BNS_ALW    ;    //* 상여수당     */

   Result := tmo_NORMAL_SAL;
end;

///*----------------------------------------------------------------------------*
// *  연월차 테이블 읽기                                                        *
// *----------------------------------------------------------------------------*/
function fn_get_ilsu(): Integer;
begin
   Result := 0;

   with Query2 do
   begin
        Sql.Clear;
        Sql.Add('  SELECT   YMVAC_OCCR  tno_YMVAC_OCCR   ,   /*발생월차          */ ');
        Sql.Add('           YRVAC_OCCR  tno_YRVAC_OCCR   ,   /*발생연차          */ ');
        Sql.Add('           A_YRV_OCCR  tno_A_YRV_OCCR   ,   /*발생누진차        */ ');
        Sql.Add('           PRVAC_OCCR  tno_PRVAC_OCCR   ,   /*포상월차          */ ');
        Sql.Add('           YMVAC_USE   tno_YMVAC_USE    ,   /*사용월차          */ ');
        Sql.Add('           YRVAC_USE   tno_YRVAC_USE    ,   /*사용연차          */ ');
        Sql.Add('           A_YRV_USE   tno_A_YRV_USE    ,   /*사용누진차        */ ');
        Sql.Add('           YMVAC_PYDY  tno_YMVAC_PYDY   ,   /*월차지급일수      */ ');
        Sql.Add('           YRVAC_PYDY  tno_YRVAC_PYDY   ,   /*연차지급일수      */ ');
        Sql.Add('           CMVAC_OCCR  tno_CMVAC_OCCR   ,   /*보전일수    */ ');
        Sql.Add('           CBOAC_OCCR  tno_CBOAC_OCCR       /*보존일수    */ ');
        Sql.Add('  FROM GBNOREST                                ');
        Sql.Add('  WHERE   1  =  1  ');
        if Trim(PAY_YYYY) <> '' then
//        Sql.Add('    AND YR = CONVERT(CHAR,(CONVERT(INTEGER, ' + '''' + Trim(PAY_YYYY) + ''') - 1)) ');
        Sql.Add('    AND YR = CONVERT(CHAR,(CONVERT(INTEGER, ' + '''' + Trim(PAY_YYYY) + '''))) ');
        if Trim(tsa_ID) <> '' then
        Sql.Add('    AND ID = ' + '''' + Trim(tsa_ID) + '''   ');
        m_Memo.Text := '';
        m_Memo.Text := Sql.Text;
        Open;

        if RecordCount < 1 then
           exit;

        tsa_OT_HOL_WK := FieldByName('tno_CMVAC_OCCR').AsInteger;
        tsa_OT_NGT_TM := FieldByName('tno_YRVAC_PYDY').AsInteger;

        Result := tsa_OT_NGT_TM;
   end;
end;

///*----------------------------------------------------------------------------*
// *    사용되는 변수를 모두지운다                                              *
// *----------------------------------------------------------------------------*/
Procedure clear_all_variables_gbn;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    i_JIGUB_ILSU := 0;

end;

end.
