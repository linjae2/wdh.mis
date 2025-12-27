unit GBRETMIT;

interface

var
////*            GBRETMIT                   중간퇴직내역              */

     trm_ID           : String   ;      //* 개인번호                            */
     trm_MID_RET_DT_B : String   ;      //* 이전 중간퇴직일자                   */
     trm_MID_RET_DT   : String   ;      //* 중간퇴직일자                        */
     trm_ADJMT_DT     : String   ;      //* 작업일자                            */
     trm_JOBTYPE_CD   : String   ;      //* 직종코드                            */
     trm_NM           : String   ;      //* 성명                                */
     trm_SSN          : String   ;      //* 주민등록번호                        */
     trm_JOBTYPE1_CD  : String   ;      //* 직종구분                            */
     trm_POSRK_CD     : String   ;      //* 직급코드                            */
     trm_COST_UNT_CD  : String   ;      //* 책임회계단위코드                    */
     trm_CU_DUTY_CD   : String   ;      //* 현재직책코드                        */
     trm_PYSTEP       : String   ;      //* 호봉                                */
     trm_IN_HOSPI_DT  : String   ;      //* 입사일자                            */
     trm_TELEPHONE    : String   ;      //* 연락처                              */
     trm_ADDR         : String   ;      //* 주소                                */
     trm_RET_RSN      : String   ;      //* 퇴직사유                            */
     trm_YEAR_YN       : String   ;      //* 잔여개월을 1년으로                  */
     trm_HRET_YN       : String   ;      //* 명예퇴직여부                        */

     trm_HRET_ALW             : LongInt ;      //* 명예퇴직수당                        */

     trm_T_WK_DAYS          : LongInt     ;      //* 총근무일수                          */
     trm_RET_ALW            : LongInt     ;      //* 퇴직수당                            */
     trm_RET_INCM_D         : LongInt     ;      //* 퇴직소득공제                        */
     trm_RET_INCM_T         : LongInt     ;      //* 퇴직소득과세표준                    */
     trm_AVR_TAXST          : LongInt     ;      //* 평균과세표준                        */
     trm_EXP_WORKAT         : LongInt     ;      //* 연평균산출세액                      */
     trm_COMPUT_TAX         : LongInt     ;      //* 산출세액                            */
     trm_TAXD               : LongInt     ;      //* 세액공제                            */
     trm_GATAX              : LongInt     ;      //* 갑근세                              */
     trm_RES_TAX            : LongInt     ;      //* 주민세                              */
     trm_DB_MON_CNT         : LongInt     ;      //* 감액월수                            */
     trm_PA_MON_CNT         : LongInt     ;      //* 파견월수                            */
     trm_ACCU_MON           : LongInt     ;      //* 누적월수                            */
     trm_ACCU_YR            : LongInt     ;      //* 누적년수                            */
     trm_RETMN_APP          : Double     ;      //* 퇴직금적용율                        */
     trm_RINSU_MONY         : LongInt     ;      //* 단체퇴직보험금                      */
     trm_YMVAC              : LongInt     ;      //* 년월차                              */
     trm_AVR_SALARY         : LongInt     ;      //* 평균임금                            */
     trm_RET_MONY           : LongInt     ;      //* 퇴직금                              */
     trm_B_OTH_PY           : LongInt     ;      //* 상여금별도지급                      */
     trm_HOLI_PY            : LongInt     ;      //* 휴일별도지급                        */
     trm_OT_PY              : LongInt     ;      //* 시간외별도지급                      */
     trm_NGT_PY             : LongInt     ;      //* 야간별도지급                        */
     trm_NPEN_BON           : LongInt     ;      //* 퇴직전환금본인부담                  */
     trm_NPEN_PA            : LongInt     ;      //* 퇴직전환금파견지부담                */
     trm_MEAL_SPRT_RET      : LongInt     ;      //* 급식비 환입                         */
     trm_TRAF_SPRT_RET      : LongInt     ;      //* 교통비 환입                         */
     trm_NOREST_RET         : LongInt     ;      //* 월차수당 환입                       */
     trm_CAREINS_MN         : LongInt     ;      //* 의료보험료                          */
     trm_PY_RET             : LongInt     ;      //* 급여 환입                           */
     trm_TAX_RET            : LongInt     ;      //* 세액공제(환입)                      */
     trm_CREDIT_ATTMONY     : LongInt     ;      //* 채권압류금                          */
     trm_EMP_INS            : LongInt     ;      //* 고용보험료                          */
     trm_NORMAL_SAL         : LongInt     ;      //* 통상임금                            */
     trm_REAL_RET_MN        : LongInt     ;      //* 퇴직금실입금액                      */
     trm_RPT_ACCU_MON       : LongInt     ;      //* 원천징수용 누적월수                 */
     trm_RPT_ACCU_YR        : LongInt     ;      //* 원천징수용 누적년수                 */
     trm_RPT_MON_MONY       : LongInt     ;      //* 잔여개월분 금액                     */
     trm_RPT_MINUS_MONY     : LongInt     ;      //* 감액금액                            */
     trm_RPT_RET_ALW_APP    : LongInt     ;      //* 퇴직수당 적용율                     */
     trm_RPT_BORA_RET_MONY  : LongInt     ;      //* 보라매부담 퇴직금                   */
     trm_RPT_BORA_RET_ALW   : LongInt     ;      //* 보라매부담 퇴직수당                 */

     trm_RPT_96_TERM          : LongInt ;      //* 임상교수직 96년이후 근무일수        */
     trm_RPT_HRET_RMD_MON     : LongInt ;      //* 명예퇴직시 정년까지의 월수          */
     trm_RPT_BORA_HRET_ALW    : LongInt ;      //* 보라매부담 명예퇴직수당             */


     trm_ACCU_RET_M1_YR       : Integer;
     trm_ACCU_RET_M1_MON      : Integer;
     trm_ACCU_RET_M2_YR       : Integer;
     trm_ACCU_RET_M2_MON      : Integer;
     trm_ACCU_RET_M3_YR       : Integer;
     trm_ACCU_RET_M3_MON      : Integer;

     trm_RET_REL2             : Integer;
     trm_RET_REL              : Integer;
     trm_NU_REL               : Integer;
     trm_NU_JAN_REL           : Double;
     trm_TBNS_ALW             : Integer;
     trm_TSUDANG_ALW          : Integer;
     trm_N_RET_ALW            : LongInt;
     trm_D_RET_ALW            : LongInt;

     trm_WFARE_ALW            : LongInt;


     trm_EDIT_DT        : String   ;      //* 수정일                              */
     trm_EDIT_ID        : String   ;      //* 수정자                              */

implementation

end.

