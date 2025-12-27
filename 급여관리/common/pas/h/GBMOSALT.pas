//*            GBMOSALT                   월별급여              */
unit GBMOSALT;

interface

var
    tmo_PY_DT: string;                     //*지급일자             */
    tmo_PY_CD: string;                     //*지급코드             */
    tmo_HOSPI_CLS: string;                 //*병원구분             */
    tmo_ID: string;                        //*개인번호             */
    tmo_END_CLS: string;                   //*마감여부             */
    tmo_JOBTYPE_CD: string;                //*직종코드             */
    tmo_NM: string;                        //*성명                 */
    tmo_SSN: string;                       //*주민등록번호         */
    tmo_JOBTYPE1_CD: string;               //*직종구분             */
    tmo_POSRK_CD: string; //*직급코드             */
    tmo_NEW_PYSTEP: string; //*최신호봉             */
    tmo_OLD_PYSTEP: string; //*구호봉               */
    tmo_CU_DUTY_CD: string; //*현재직책코드         */
    tmo_COST_UNT_CD: string; //*책임회계단위코드     */
    tmo_PYSTEP_DT: string; //*현호봉승급기준일자   */
    tmo_IN_HOSPI_DT: string; //*입사일자             */
    tmo_ENTR_CLS_CD: string; //*발령구분코드         */
    tmo_OLD_ID: string; //*이전개인번호         */
    tmo_RINSU_CP: string; //*단체퇴직보험가입회사 */
    tmo_RINSU_NO: string; //*단체퇴직보험가입번호 */
    tmo_RET_PEN_CP: string; //*퇴직연금가입회사     */
    tmo_RET_PEN_NO: string; //*퇴직연금가입번호     */
    tmo_PYBON_CLS: string; //*급상여처리구분       */
    tmo_OTH_CLS: string; //*기타처리구분         */
    tmo_SPSE: string; //*배우자               */
    tmo_DTAX_SPRT: LongInt; //*세공제부양가족       */
    tmo_SPRT: LongInt; //*부양가족             */
    tmo_ROLD_SPRT: LongInt; //*경로부양             */
    tmo_CRIPPLE: LongInt; //*장애자               */
    tmo_F_HUSEH: string; //*여자세대주           */
    tmo_NO_HOUSE: string; //*무주택               */
    tmo_DINCM_D: string; //*맞벌이공제구분       */
    tmo_SPARE_1: LongInt; //*예비1                */
    tmo_SPARE_2: LongInt; //*예비2                */
    tmo_DUTY_ALWCD: string; //*직책수당코드         */
    tmo_TECH_ALWCD: string; //*기술수당코드         */
    tmo_JD_ALWCD: string; //*전담수당코드         */ // 2008-01-14
    tmo_MNTR_ALWCD: string; //*출납수당코드         */
    tmo_SPEC_ALWCD: string; //*별정수당코드         */
    tmo_SP_C_ALWCD: string; //*별정직책수당코드     */
    tmo_SP_P_ALWCD: string; //*별정업무보조수당코드 */
    tmo_SP_E_ALWCD: string; //*별정전문직수당코드   */
    tmo_AUDT_ALWCD: string; //*감사수당코드         */
    tmo_SEC_ALWCD: string; //*비서수당코드         */
    tmo_LDR_ALWCD: string; //*반장수당코드         */
    tmo_FXMN_ALWCD: string; //*정액수당코드         */
    tmo_DNGR_ALWCD: string; //*위험수당코드         */
    tmo_DWOO_ALWCD: string; //*대우수당코드         */
    tmo_PRMT_ALWCD: string; //*업무보조비코드       */
    tmo_OTH1_ALWCD: string; //*기타수당코드1        */
    tmo_OTH2_ALWCD: string; //*기타수당코드2        */
    tmo_OTH3_ALWCD: string; //*기타수당코드3        */
    tmo_OTH4_ALWCD: string; //*기타수당코드4        */
    tmo_OTH5_ALWCD: string; //*기타수당코드5        */
    tmo_SDAY_ALWCD: String; //* 장애인의날 행사지원수당코드*/
    tmo_UNFEE_DEDCD: string; //*노조회비코드         */
    tmo_DON_DEDCD: string; //*기숙사비코드         */
    tmo_LFUND_DEDCD: string; //*장기발전기금코드     */
    tmo_ASCN_DEDCD: string; //*협회비코드           */
    tmo_HAMSU_DEDCD: string; //*함수회비코드         */
    tmo_PARKI_DEDCD: string; //*주차요금코드         */
    tmo_BNKLN_DEDCD: string; //*은행대출금코드       */
    tmo_TENI_DEDCD: string; //*테니스회비코드       */
    tmo_DOCT_DEDCD: string; //*의국회비코드         */
    tmo_IMMI_DEDCD: string; //*내과,임상코드        */
    tmo_OTH1_DEDCD: string; //*기타공제코드1        */
    tmo_OTH2_DEDCD: string; //*기타공제코드2        */
    tmo_OTH3_DEDCD: string; //*기타공제코드3        */
    tmo_OTH4_DEDCD: string; //*기타공제코드4        */
    tmo_OTH5_DEDCD: string; //*기타공제코드5        */
    tmo_MIDDLE_CLS: string; //*중학학자금구분       */
    tmo_HIGH_CLS: string; //*고교학자금구분       */
    tmo_UNIV_FEE: LongInt; //*대학학자금           */
    tmo_WK_ABS_CLS: string; //*근태예비             */
    tmo_WK_CUT_CLS: string; //*근태감봉구분         */
    tmo_WK_CUT_FDT: string; //*근태감봉시작일자     */
    tmo_WK_CUT_TDT: string; //*근태감봉종료일자     */
    tmo_WK_SIC_CLS: string; //*근태병가구분         */
    tmo_WK_SIC_FDT: string; //*근태병가시작일자     */
    tmo_WK_SIC_TDT: string; //*근태병가종료일자     */
    tmo_WK_SUS_CLS: string; //*근태휴직구분         */
    tmo_WK_SUS_FDT: string; //*근태휴직시작일자     */
    tmo_WK_SUS_TDT: string; //*근태휴직종료일자     */
    tmo_WK_EDU_CLS: string; //*근태연수구분         */
    tmo_WK_EDU_FDT: string; //*근태연수시작일자     */
    tmo_WK_EDU_TDT: string; //*근태연수종료일자     */
    tmo_WK_PA_CLS: string; //*근태파견구분         */
    tmo_WK_PA_FDT: string; //*근태파견시작일자     */
    tmo_WK_PA_TDT: string; //*근태파견종료일자     */
    tmo_PA_PL_CLS: string; //*파견지구분           */
    tmo_WK_SSP_CLS: string; //*근태정직구분         */
    tmo_WK_SSP_FDT: string; //*근태정직시작일자     */
    tmo_WK_SSP_TDT: string; //*근태정직종료일자     */
    tmo_WK_OTH1: string; //*근태기타근태코드1    */
    tmo_WK_OTH1_FDT: string; //*근태기타1시작일자    */
    tmo_WK_OTH1_TDT: string; //*근태기타1종료일자    */
    tmo_WK_OTH2: string; //*근태기타근태코드2    */
    tmo_WK_OTH3: string; //*근태기타근태코드3    */
    tmo_OT_HOL_WK: LongInt; //*특근휴근일수         */
    tmo_OT_OVR_TM: LongInt; //*특근시간외근무시간   */
    tmo_OT_NGT_TM: LongInt; //*특근야간근무시간     */
    tmo_OT_NORMAL: LongInt; //*특근통상야근         */
    //tmo_OT_PTM_WTM: LongInt; //*특근시간제근무시간   */
    tmo_OT_PTM_WTM: Real; //*특근시간제근무시간   */
    tmo_OT_PTM_OTM: LongInt; //*특근시간제시간외시간 */
    tmo_OT_TM1: LongInt; //*특근기타시간1        */
    tmo_OT_TM2: LongInt; //*특근기타시간2        */
    tmo_OT_TM3: LongInt; //*특근기타시간3        */
    tmo_OT_TM4: LongInt; //*특근기타시간4        */
    tmo_ABS_DAYS: LongInt; //*결근일수             */
    tmo_UNPAY_DAYS: LongInt; //*무급휴가일수             */
    tmo_RETRO_DAYS: LongInt; //*무급휴가일수             */
    tmo_D_LAZY_DAYS: LongInt; //*무급휴가일수             */

    tmo_ABS_ALW  : LongInt; //*결근일수             */
    tmo_UNPAY_ALW: LongInt; //*무급휴가일수             */
    tmo_RETRO_ALW: LongInt; //*무급휴가일수             */
    tmo_D_LAZY_ALW: LongInt; //*무급휴가일수             */

    tmo_PYMT_TOT:  LongInt;  // 본봉 +  직책수당 + 장애인진료수당 + 가족수당

    tmo_PYMT_HUND: LongInt; //*본봉100%             01 */
    tmo_PYMT_BON: LongInt; //*본봉                 02 */
    tmo_DUTY_ALW: LongInt; //*직책수당             03 */
    tmo_JOB_ALW: LongInt; //*직무수당             04 */
    tmo_TRT_ALW: LongInt; //*진료수당             05 */
    tmo_PRTRT_ALW: LongInt; //*지정진료수당         06 */
    tmo_TECH_ALW: LongInt; //*기술수당             07 */
    tmo_JD_ALW: LongInt; //*전담수당             07 */ // 2008-01-14    
    tmo_MNTR_ALW: LongInt; //*출납수당             08 */
    tmo_SPEC_ALW: LongInt; //*별정수당             09 */
    tmo_AUDT_ALW: LongInt; //*감사수당             10 */
    tmo_SEC_ALW: LongInt; //*비서수당             11 */
    tmo_LDR_ALW: LongInt; //*반장수당             12 */
    tmo_FXMN_ALW: LongInt; //*정액수당             13 */
    tmo_LTERM_ALW: LongInt; //*장기근속수당         14 */
    tmo_LVSPRT_ALW: LongInt; //*가계보조수당         15 */
    tmo_MEAL_SPRT_M: LongInt; //*급식보조비           16 */
    tmo_TRAF_SPRT_M: LongInt; //*교통보조비           17 */
    tmo_FAMLY_ALW: LongInt; //*가족수당             18 */
   //2019.07.11 비과세 가족수당 추가 -start
   tmo_FAMLY_ALW_EM: LongInt;
   //2019.07.11 비과세 가족수당 추가 -end

    tmo_DNGR_ALW: LongInt; //*위험수당             19 */
    tmo_DWOO_ALW: LongInt; //*대우수당                */
    tmo_OTH1_ALW: LongInt; //*기타수당1            20 */
    tmo_OTH2_ALW: LongInt; //*기타수당2            21 */
    tmo_OTH3_ALW: LongInt; //*기타수당3            22 */
    tmo_OTH4_ALW: LongInt; //*기타수당4            
    tmo_OTH5_ALW: LongInt; //*기타수당5
    tmo_BBNS_ALW: LongInt; //*상여수당
    tmo_BNS_ALW:  LongInt; //*상여수당 지급액
    tmo_SDAY_ALW: LongInt; //*장애인의날 행사지원 수당 */

    tmo_OTHER_PY1: LongInt; //*기타지급1            23 */
    tmo_OTHER_PY2: LongInt; //*기타지급2            24 */
    tmo_OTHER_PY3: LongInt; //*기타지급2            24 */
    tmo_TEEN_FEE: LongInt; //*중고학자금           25 */
    tmo_UNIV_SPRT: LongInt; //*대학학비보조         26 */
    tmo_PRMT_ALW: LongInt; //*업무보조비           */
    tmo_HOLI_ALW: LongInt; //*휴일근무수당         28 */
    tmo_OT_ALW: LongInt; //*시간외수당           29 */
    tmo_NGT_ALW: LongInt; //*야간근무수당         30 */
    tmo_NNGT_ALW: LongInt; //*통상야근수당         31 */
    tmo_PTM_PTMPY: LongInt; //*시간제시간급         32 */
    tmo_PTM_PMMPY: LongInt;
    tmo_PTM_OTPY: LongInt; //*시간제ＯＴ수당       */
    tmo_BNS: LongInt; //*상여금               34 */
    tmo_SPC_BNS: LongInt; //*특별상여금           35 */
    tmo_PTRAIN_MN: LongInt; //*체력단련비           36 */
    tmo_ATT_ALW: LongInt; //*정근수당             37 */
    tmo_INCNTIV: LongInt; //*성과급               38 */
    tmo_NOREST_ALW: LongInt; //*연월차수당           39 */
    tmo_WFARE_ALW: LongInt; // *선택적 복지 수당   */
    tmo_PY_GATAX: LongInt; //*급여갑근세           */
    tmo_PY_TAX_D: LongInt; //*급여세액공제         */
    tmo_PY_FUND_MN: LongInt; //*급여기금출연금       */
    tmo_PY_GATAX_C: LongInt; //*갑근세징수액         */
    tmo_PY_RES_TAX: LongInt; //*급여주민세           */
    tmo_BNS_GATAX: LongInt; //*상여갑근세           */
    tmo_BNS_TAX_D: LongInt; //*상여세액공제         */
    tmo_BNS_FUND_MN: LongInt; //*상여기금출연         */
    tmo_BNS_GATAX_C: LongInt; //*상여갑근세징수       */
    tmo_BNS_RES_TAX: LongInt; //*상여주민세           */
    tmo_JAEH_SVG: LongInt; //*재형저축             */
    tmo_WKER_SVG: LongInt; //*근로자장기저축       */
    tmo_RURAL_TAX: LongInt; //*농어촌특별세         */
    tmo_EXEMPT: LongInt; //*비과세               */
    tmo_TEACH_MN: LongInt; //*교원공제금           */
    tmo_TEACH_LND: LongInt; //*교원공제대출         */
    tmo_NPEN_MONY: LongInt; //*국민연금             */
    tmo_CAREINS_MN: LongInt; //*의료보험료           */
    tmo_VILBNK_RPY: LongInt; //*마을금고상환         */
    tmo_UNFEE_DED: LongInt; //*노조회비             */
    tmo_DON_DED: LongInt; //*기숙사비             */
    tmo_LFUND_DED: LongInt; //*장기발전기금         */
    tmo_ASCN_DED: LongInt; //*간호협회비           */
    tmo_HAMSU_DED: LongInt; //*함수회비             */
    tmo_PARKI_DED: LongInt; //*주차요금             */
    tmo_BNKLN_DED: LongInt; //*은행대출상환         */
    tmo_DONAT_MONY: LongInt; //*기부금               */
    tmo_OTH_TENNIS: LongInt; //*기타테니스           */
    tmo_OTH_DR: LongInt; //*기타의국             */
    tmo_OTH_INLAB: LongInt; //*기타내과임상         */
    tmo_OTH_D_MN1: LongInt; //*기타공제금액1        */
    tmo_OTH_D_MN2: LongInt; //*기타공제금액2        */
    tmo_OTH_WFARE: LongInt; //*선택적복지 초과금액  */
    tmo_DEPOSIT: LongInt; //*정산예치금           */
    tmo_BOOK_MAGA: LongInt; //*도서잡지대           */
    tmo_EMP_INS: LongInt; //*고용보험             */
    tmo_INDI_INS: LongInt; //*산재보험             */
    tmo_D_MONY_SUM: LongInt; //*공제액계             */
    tmo_PY_T_SUM: LongInt; //*급여총액             */
    tmo_NETINCOM: LongInt; //*실수령액             */
    tmo_CREDIT_FS: LongInt; //*채권가압류           */
    tmo_ONWTCH_MN: LongInt; //*당직비               */
    tmo_TVAC_BON: LongInt; //*명절휴가비           */
    tmo_STVAC_BON: LongInt;      //*여름휴가비           */
    tmo_RCV_AMT:   LongInt;
    tmo_RSRCH_ALW: LongInt; //*연구보조비           */
    tmo_NT_TEACH_S: LongInt; //*국고교원보조         */
    tmo_FX_EDU_S: LongInt; //*정액교육지원비       */
    tmo_TEXT_RSRCH: LongInt; //*교재연구비           */
    tmo_PROF_RSRCH: LongInt; //*교수직연구비         */
    tmo_PROF_DENBN: LongInt; //*교수직치과성과급     */
    tmo_TVAC_WKALW: LongInt; //*명절근무수당         */
    tmo_SP_C_ALW: LongInt; //*별정직책수당         */
    tmo_SP_P_ALW: LongInt; //*별정업무보조수당     */
    tmo_SP_E_ALW: LongInt; //*별정전문직수당       */
    tmo_NORMAL_SAL: LongInt; //*통상임금             */
    tmo_CAREINS_NO: string; //*의료보험증번호       */
    tmo_NPEN_GRCD: string; //*국민연금등급코드     */
    tmo_NPEN_DCSN: LongInt; //*국민연금결정액       */
    tmo_TEACH_NUM: LongInt; //*교원공제구좌수       */
    tmo_PY_BNK_CD1: string; //*지급은행코드1        */
    tmo_PY_BOOK_1: string; //*급여이체통장번호1    */
    tmo_PY_BNK_CD2: string; //*지급은행코드2        */
    tmo_PY_BOOK_2: string; //*급여이체통장번호2    */
    tmo_B_RATE: Real; //*상여지급율           */
    tmo_EDIT_DT: string;          //*수정일               */
    tmo_EDIT_ID: string;          //*수정자               */
    tmo_UNFEE_MN: LongInt;        //*교수토요진료수당
    tmo_NORMAL_SAL1: LongInt;     //*  통상임금 계산용 변수             */
    tmo_TRA_SPRT_ALW: LongInt;    //교통보조금
    tmo_COO_TRT_ALW: LongInt;     //
    tmo_RETCOM_D_MN: LongInt;     //주민세정산
    tmo_RETCOM_ALW: LongInt;      //갑근세정산
    tmo_HEALTH_ALW: LongInt;      //
    tmo_EM_DANG_ALW: LongInt;     //매년 1월에 5개항목에 대한 갑근세...
    tmo_IM_DANG_ALW: LongInt;     //매년 1월에 5개항목에 대한 주민세...
    tmo_CON_TRT_ALW: LongInt;
    //2015.01.26 비과세금액 생성 -start
    tmo_EMP_CALC: LongInt;
    //2015.01.26 비과세금액 생성 -end

    tmo_COMMENT: String;
    tmo_SELF_DEVELOP: LongInt;  //자기개발비
    
implementation

end.

