//*            GBREMNCT                   가상퇴직내역              */
unit GBREMNCT;

interface

var
     trv_ID             : String   ;      //* 개인번호                            */
     trv_PSE_RET_DT     : String   ;      //* 퇴직일자                            */
     trv_JOBTYPE_CD     : String   ;      //* 직종코드                            */
     trv_NM             : String   ;      //* 성명                                */
     trv_SSN            : String   ;      //* 주민등록번호                        */
     trv_JOBTYPE1_CD    : String   ;      //* 직종구분                            */
     trv_POSRK_CD       : String   ;      //* 직급코드                            */
     trv_COST_UNT_CD    : String   ;      //* 책임회계단위코드                    */
     trv_CU_DUTY_CD     : String   ;      //* 현재직책코드                        */
     trv_NEW_PYSTEP     : String   ;      //* 호봉                                */
     trv_IN_HOSPI_DT    : String   ;      //* 입사일자                            */
     trv_PA_CLS         : String   ;      //* 파견구분                            */
     trv_PA_DT          : String   ;      //* 파견일자                            */
     trv_T_SALARY       : LongInt  ;      //* 총급여액                            */
     trv_T_PY_MON       : LongInt  ;      //* 총급여월수                          */
     trv_T_B            : LongInt  ;      //* 총상여액                            */
     trv_T_B_MON        : LongInt  ;      //* 총상여월수                          */
     trv_AVR_SALARY     : LongInt  ;      //* 평균임금                            */
     trv_A_YR           : LongInt  ;      //* 누적년수                            */
     trv_A_MON          : LongInt  ;      //* 누적월수                            */
     trv_HRET_ALW       : LongInt  ;      //* 명예퇴직수당                        */
     trv_RET_ALW        : LongInt  ;      //* 퇴직수당                            */
     trv_RET_PY         : LongInt  ;      //* 퇴직급여                            */
     trv_RETMN_APP      : Double   ;      //* 퇴직금적용율                        */
     trv_RET_ALW_APP    : Double   ;      //* 퇴직수당 지급율                     */
     trv_EDIT_DT        : String   ;      //* 수정일                              */
     trt_EDIT_ID        : String   ;      //* 수정자                              */
     trv_GD_YEAR        : LongInt  ;
     trv_GD_MON         : LongInt  ;
     trv_GG_YEAR        : LongInt  ;
     trv_GG_MON         : LongInt  ;
     trv_RG_YEAR        : LongInt  ;
     trv_RG_MON         : LongInt  ;



implementation

end.
