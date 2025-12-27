//*            GBRETIRT                   퇴직내역              */
unit GBRETIRT;

interface

var
     trt_ID            : String   ;      //* 개인번호                            */
     trt_RET_DT        : String   ;      //* 퇴직일자                            */
     trt_ADJMT_DT      : String   ;      //* 작업일자                            */
     trt_MID_RET_DT    : String   ;      //* 중간퇴직일자                        */
     trt_JOBTYPE_CD    : String   ;      //* 직종코드                            */
     trt_NM            : String   ;      //* 성명                                */
     trt_SSN           : String   ;      //* 주민등록번호                        */
     trt_JOBTYPE1_CD   : String   ;      //* 직종구분                            */
     trt_POSRK_CD      : String   ;      //* 직급코드                            */
     trt_COST_UNT_CD   : String   ;      //* 책임회계단위코드                    */
     trt_CU_DUTY_CD    : String   ;      //* 현재직책코드                        */
     trt_PYSTEP        : String   ;      //* 호봉                                */
     trt_IN_HOSPI_DT   : String   ;      //* 입사일자                            */
     trt_TELEPHONE     : String   ;      //* 연락처                              */
     trt_ADDR          : String   ;      //* 주소                                */
     trt_RET_RSN       : String   ;      //* 퇴직사유                            */
     trt_T_WK_DAYS     : LongInt  ;      //* 총근무일수                          */
     trt_RET_ALW       : LongInt  ;      //* 퇴직수당                            */
     trt_RET_INCM_D    : LongInt  ;      //* 퇴직소득공제                        */
     trt_RET_INCM_T    : LongInt  ;      //* 퇴직소득과세표준                    */
     trt_AVR_TAXST     : LongInt  ;      //* 평균과세표준                        */
     trt_EXP_WORKAT    : LongInt  ;      //* 연평균산출세액                      */
     trt_COMPUT_TAX    : LongInt  ;      //* 산출세액                            */
     trt_TAXD          : LongInt  ;      //* 세액공제                            */
     trt_GATAX         : LongInt  ;      //* 갑근세                              */
     trt_RES_TAX       : LongInt  ;      //* 주민세                              */
     trt_DB_MON_CNT    : LongInt  ;      //* 감액월수                            */
     trt_PA_MON_CNT    : LongInt  ;      //* 파견월수                            */
     trt_ACCU_MON      : LongInt  ;      //* 누적월수                            */
     trt_ACCU_YR       : LongInt  ;      //* 누적년수                            */
     trt_RETMN_APP     : Double  ;      //* 퇴직금적용율                        */
     trt_YEAR_YN       : String   ;      //* 잔여개월을 1년으로                  */
     trt_HRET_YN       : String   ;      //* 명예퇴직여부                        */
     trt_HRET_ALW             : LongInt ;      //* 명예퇴직수당                        */
     trt_RINSU_MONY           : LongInt ;      //* 단체퇴직보험금                      */
     trt_YMVAC                : LongInt ;      //* 년월차                              */
     trt_AVR_SALARY           : LongInt ;      //* 평균임금                            */
     trt_RET_MONY             : LongInt ;      //* 퇴직금                              */
     trt_B_OTH_PY             : LongInt ;      //* 상여금별도지급                      */
     trt_HOLI_PY              : LongInt ;      //* 휴일별도지급                        */
     trt_OT_PY                : LongInt ;      //* 시간외별도지급                      */
     trt_NGT_PY               : LongInt ;      //* 야간별도지급                        */
     trt_NPEN_BON             : LongInt ;      //* 퇴직전환금본인부담                  */
     trt_NPEN_PA              : LongInt ;      //* 퇴직전환금파견지부담                */
     trt_MEAL_SPRT_RET        : LongInt ;      //* 급식비 환입                         */
     trt_TRAF_SPRT_RET        : LongInt ;      //* 교통비 환입                         */
     trt_NOREST_RET           : LongInt ;      //* 월차수당 환입                       */
     trt_CAREINS_MN           : LongInt ;      //* 의료보험료                          */
     trt_PY_RET               : LongInt ;      //* 급여 환입                           */
     trt_TAX_RET              : LongInt ;      //* 세액공제(환입)                      */
     trt_CREDIT_ATTMONY       : LongInt ;      //* 채권압류금                          */
     trt_EMP_INS              : LongInt ;      //* 고용보험료                          */
     trt_NORMAL_SAL           : LongInt ;      //* 통상임금                            */
     trt_REAL_RET_MN          : LongInt ;      //* 퇴직금실입금액                      */
     trt_RPT_ACCU_MON         : LongInt ;      //* 원천징수용 누적월수                 */
     trt_RPT_ACCU_YR          : LongInt ;      //* 원천징수용 누적년수                 */
     trt_RPT_MON_MONY         : LongInt ;      //* 잔여개월분 금액                     */
     trt_RPT_MINUS_MONY       : LongInt ;      //* 감액금액                            */
     trt_RPT_96_TERM          : LongInt ;      //* 임상교수직 96년이후 근무일수        */
     trt_RPT_HRET_RMD_MON     : LongInt ;      //* 명예퇴직시 정년까지의 월수          */
     trt_RPT_RET_ALW_APP      : LongInt ;      //* 퇴직수당 적용율                     */
     trt_RPT_BORA_RET_MONY    : LongInt ;      //* 보라매부담 퇴직금                   */
     trt_RPT_BORA_RET_ALW     : LongInt ;      //* 보라매부담 퇴직수당                 */
     trt_RPT_BORA_HRET_ALW    : LongInt ;      //* 보라매부담 명예퇴직수당             */

     trt_ACCU_RET_M1_YR       : Integer;
     trt_ACCU_RET_M1_MON      : Integer;
     trt_ACCU_RET_M2_YR       : Integer;
     trt_ACCU_RET_M2_MON      : Integer;
     trt_ACCU_RET_M3_YR       : Integer;
     trt_ACCU_RET_M3_MON      : Integer;

     trt_RET_REL2             : Integer;
     trt_RET_REL              : Integer;
     trt_NU_REL               : Integer;
     trt_NU_JAN_REL           : Double;
     trt_TBNS_ALW             : Integer;
     trt_TSUDANG_ALW          : Integer;
     trt_N_RET_ALW            : LongInt;
     trt_D_RET_ALW            : LongInt;

     trt_EDIT_DT              : String   ;     //* 수정일                              */
     trt_EDIT_ID              : String   ;     //* 수정자                              */

implementation

end.

