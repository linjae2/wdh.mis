//*            GBSALBCT                   급여기본정보              */
unit GBSALBCT;

interface

var
    tsa_ID: string; //*개인번호*/
    tsa_JOBTYPE_CD: string; //*직종코드*/
    tsa_NM: string; //*성명*/
    tsa_SSN: string; //*주민등록번호*/
    tsa_JOBTYPE1_CD: string; //*직종구분*/
    tsa_POSRK_CD: string; //*직급코드*/
    tsa_NEW_PYSTEP: string; //*최신호봉*/
    tsa_OLD_PYSTEP: string; //*구호봉*/
    tsa_CU_DUTY_CD: string; //*현재직책코드*/
    tsa_COST_UNT_CD: string; //*책임회계단위코드*/
    tsa_PYSTEP_DT: string; //*현호봉승급기준일자*/
    tsa_IN_HOSPI_DT: string; //*입사일자*/
    tsa_ENTR_CLS_CD: string; //*발령구분코드*/
    tsa_OLD_ID: string; //*이전개인번호*/
    tsa_RINSU_CP: string; //*단체퇴직보험가입회사*/
    tsa_RINSU_NO: string; //*단체퇴직보험가입번호*/
    tsa_RET_PEN_CP: string; //*퇴직연금가입회사*/
    tsa_RET_PEN_NO: string; //*퇴직연금가입번호*/
    tsa_PYBON_CLS: string; //*급상여처리구분*/
    tsa_OTH_CLS: string; //*기타처리구분*/
    tsa_SPSE: string; //*배우자 */
    tsa_DTAX_SPRT: LongInt; //*세공제부양가족*/
    tsa_SPRT: LongInt; //*부양가족*/
    tsa_ROLD_SPRT: LongInt; //*경로부양*/
    tsa_CRIPPLE: LongInt; //*장애자*/
    tsa_F_HUSEH: string; //*여자세대주*/
    tsa_NO_HOUSE: string; //*무주택*/
    tsa_DINCME_D: string; //*맞벌이공제구분*/
    tsa_SPARE_1: LongInt; //*예비1*/
    tsa_SPARE_2: LongInt; //*예비2*/
    tsa_DUTY_ALWCD: string; //*직책수당코드*/
    tsa_TECH_ALWCD: string; //*기술수당코드*/
    tsa_JD_ALWCD: string; //*전담수당코드*/    
    tsa_MNTR_ALWCD: string; //*출납수당코드*/
    tsa_SPEC_ALWCD: string; //*별정수당코드*/
    tsa_SP_C_ALWCD: string; //*별정직책수당코드*/
    tsa_SP_P_ALWCD: string; //*별정업무보조수당코드*/
    tsa_SP_E_ALWCD: string; //*별정전문직수당코드*/
    tsa_AUDT_ALWCD: string; //*감사수당코드*/
    tsa_SEC_ALWCD: string; //*비서수당코드*/
    tsa_LDR_ALWCD: string; //*반장수당코드*/
    tsa_FXMN_ALWCD: string; //*정액수당코드*/
    tsa_DNGR_ALWCD: string; //*위험수당코드*/
    tsa_DWOO_ALWCD: string; //*대우수당코드*/
    tsa_PRMT_ALWCD: string; //*업무보조비코드*/
    tsa_OTH1_ALWCD: string; //*기타수당코드1*/
    tsa_OTH2_ALWCD: string; //*기타수당코드2*/
    tsa_OTH3_ALWCD: string; //*기타수당코드3*/
    tsa_OTH4_ALWCD: string; //*기타수당코드4*/
    tsa_OTH5_ALWCD: string; //*기타수당코드5*/
    tsa_BBNS_ALW  : LongInt; //*상여수당*/
    tsa_SDAY_ALWCD: String; //*장애인의날 행사지원수당코드 */     
    tsa_UNFEE_DEDCD: string; //*노조회비코드*/
    tsa_DON_DEDCD: string; //*기숙사비코드*/
    tsa_LFUND_DEDCD: string; //*장기발전기금코드*/
    tsa_ASCN_DEDCD: string; //*협회비코드*/
    tsa_HAMSU_DEDCD: string; //*함수회비코드*/
    tsa_HAMSU_DED: LongInt; //*함수회비코드*/
    tsa_PARKI_DEDCD: string; //*주차요금코드*/
    tsa_BNKLN_DEDCD: string; //*은행대출금코드*/
    tsa_TENI_DEDCD: string; //*테니스회비코드*/
    tsa_DOCT_DEDCD: string; //*의국회비코드*/
    tsa_IMMI_DEDCD: string; //*내과임상공제코드*/
    tsa_OTH1_DEDCD: string; //*기타공제코드1*/
    tsa_OTH2_DEDCD: string; //*기타공제코드2*/
    tsa_OTH3_DEDCD: string; //*기타공제코드3*/
    tsa_OTH4_DEDCD: string; //*기타공제코드4*/
    tsa_OTH5_DEDCD: string; //*기타공제코드5*/
    tsa_MIDDLE_CLS: string; //*중학학자금구분*/
    tsa_HIGH_CLS: string; //*고교학자금구분*/
    tsa_UNIV_FEE: LongInt; //*대학학자금*/
    tsa_WK_ABS_CLS: string; //*근태예비*/
    tsa_WK_CUT_CLS: string; //*근태감봉구분*/
    tsa_WK_CUT_FDT: string; //*근태감봉시작일자*/
    tsa_WK_CUT_TDT: string; //*근태감봉종료일자*/
    tsa_WK_SIC_CLS: string; //*근태병가구분*/
    tsa_WK_SIC_FDT: string; //*근태병가시작일자*/
    tsa_WK_SIC_TDT: string; //*근태병가종료일자*/
    tsa_WK_SUS_CLS: string; //*근태휴직구분*/
    tsa_WK_SUS_FDT: string; //*근태휴직시작일자*/
    tsa_WK_SUS_TDT: string; //*근태휴직종료일자*/
    tsa_WK_EDU_CLS: string; //*근태연수구분*/
    tsa_WK_EDU_FDT: string; //*근태연수시작일자*/
    tsa_WK_EDU_TDT: string; //*근태연수종료일자*/
    tsa_WK_PA_CLS: string; //*근태파견구분*/
    tsa_WK_PA_FDT: string; //*근태파견시작일자*/
    tsa_WK_PA_TDT: string; //*근태파견종료일자*/
    tsa_PA_PL_CLS: string; //*파견지구분*/
    tsa_WK_SSP_CLS: string; //*근태정직구분*/
    tsa_WK_SSP_FDT: string; //*근태정직시작일자*/
    tsa_WK_SSP_TDT: string; //*근태정직종료일자*/
    tsa_WK_OTH1: string; //*산잔후휴가 코드 0214*/
    tsa_WK_OTH1_FDT: string; //*근태기타시작일자*/
    tsa_WK_OTH1_MDT: string; //*근태기타 60일 시점*/
    tsa_WK_OTH1_TDT: string; //*근태기타종료일자*/
    tsa_WK_OTH2: string; //*근태기타근태코드2*/
    tsa_WK_OTH3: string; //*근태기타근태코드3*/
    tsa_OT_HOL_WK: LongInt; //*특근휴근일수*/
    tsa_OT_HOL_TM: LongInt; //*특근휴근시간*/
    tsa_OT_OVR_TM: LongInt; //*특근시간외근무시간*/
    tsa_OT_NGT_TM: LongInt; //*특근야간근무시간*/
    tsa_OT_NORMAL: LongInt; //*특근통상야근*/
    tsa_OT_PTM_WTM: Real; //*특근시간제근무시간*/
    tsa_OT_PTM_OTM: LongInt; //*특근시간제시간외시간*/
    tsa_OT_TM1: LongInt; //*특근명절근무시간*/
    tsa_OT_TM2: LongInt; //*특근시간제주휴일시간*/
    tsa_OT_TM3: LongInt; //*특근기타시간3*/
    tsa_OT_TM4: LongInt; //*특근기타시간4*/
    tsa_ABS_DAYS: LongInt; //*결근일수*/
    tsa_UNPAY_DAYS: LongInt; //*무급휴가일수*/
    tsa_RETRO_DAYS: LongInt; //*무급휴가일수*/
    tsa_D_LAZY_DAYS: LongInt; //*무급휴가일수*/
    tsa_ABS_ALW: LongInt;
    tsa_UNPAY_ALW: LongInt;
    tsa_RETRO_ALW: LongInt;
    tsa_D_LAZY_ALW: LongInt;    
    tsa_RCV_AMT: LongInt;
    tsa_OTH_PY1: LongInt; //*기타지급1*/
    tsa_OTH_PY2: LongInt; //*기타지급2*/
    tsa_OTH1_ALW: LongInt; //*기타지급1*/
    tsa_OTH2_ALW: LongInt; //*기타지급2*/
    tsa_OTH3_ALW: LongInt; //*기타지급1*/
    tsa_OTH4_ALW: LongInt; //*기타지급2*/
    tsa_OTH5_ALW: LongInt; //*기타지급2*/
    tsa_TEEN_FEE: LongInt; //*중고학자금*/
    tsa_TEACH_NO: string; //*교원공제번호*/
    tsa_TEACH_NUM: LongInt; //*교원공제구좌수*/
    tsa_TEACH_MN: LongInt; //*교원공제금*/
    tsa_TEACH_LND: LongInt; //*교원공제대출금*/
    tsa_NPEN_MONY: LongInt; //*국민연금*/
    tsa_NPEN_GRCD: string; //*국민연금등급코드*/
    tsa_NPEN_DCSN: LongInt; //*국민연금결정액*/
    tsa_OTH_D_MN1: LongInt; //*기타공제금액1*/
    tsa_OTH_D_MN2: LongInt; //*기타공제금액2*/
    tsa_DEPOSIT: LongInt; //*정산예치금*/
    tsa_CAREINS_NO: string; //*의료보험증번호*/
    tsa_PY_BNK_CD1: string; //*지급은행코드1*/
    tsa_PY_BOOK_1: string; //*급여이체통장번호1*/
    tsa_PY_BNK_CD2: string; //*지급은행코드2*/
    tsa_PY_BOOK_2: string; //*급여이체통장번호2*/
    tsa_B_RATE: Real; //*상여지급율*/
    tsa_RET_M_NY: string; //*퇴직금중간정산일자*/
    tsa_RET_DT: string; //*퇴직일자*/
    tsa_EDIT_DT: string; //*수정일*/
    tsa_EDIT_ID: string; //*수정자*/
    tsa_WOBO_MN: LongInt; //*수정자*/
    tsa_POSRK_CD2: string; //*수정자*/
    tsa_WK_PA_CLS2: string; //*수정자*/
    tsa_WK_PA_FDT2: string; //*수정자*/
    tsa_WK_PA_TDT2: string; //*수정자*/
    tsa_NEWSTAFF_YN: String;

implementation

end.



