///*            GBYRADJMT                   연말정산                */

unit GBYRADJMT;
interface
var
   tad_ID: string; //* 개인번호  */
   tad_ADJMT_DT: string; //* 정산일자 */
   tad_JOBTYPE_CD: string; //* 직종코드 */
   tad_NM: string; //* 성명 */
   tad_SSN: string; //* 주민등록번호 */
   tad_JOBTYPE1_CD: string; //* 직종 분류 */
   tad_POSRK_CD: string; //* 직급 코드 */
   tad_PYSTEP: string; //* 호봉 */
   tad_COST_UNT_CD: string; //* 근무부서 */
   tad_ADDR_ZIP: string; //* 우편번호 */
   tad_ADDR: string; //* 주소 */
   tad_IN_HOSPI_DT: string; //* 입사일자 */
   tad_HOUSE_CHK: Integer;  //세대주
   tad_WOMAN_CHK: Integer;  //부녀자공제
   tad_MATE_CHK: Integer;   //배우자공제
   tad_OTHER_CHK: Integer;  //다른소득자
   tad_TOGETHER: Integer;   //맞벌이
   tad_MATE_VAL: Integer;   //배우자공제인원수
   tad_SPSE_VAL: Integer;   //부양가족수
   tad_OLD60_VAL: Integer;  //경로(60)
   tad_OLD70_VAL: Integer;  //경로(70)
   tad_SPRT_VAL: Integer;   //장애
   tad_CHILD_VAL: Integer;  //자녀양육 인원수
   tad_CHILD_VAL_ADD: Integer;  //다자녀추가공제 인원수
   tad_CHILDBIRTH_VAL: Integer;  //출산/입양 추가공제 : 2009.01.12   

   tad_GUI_FDT: string; //* 귀속년도 시작일자 */
   tad_GUI_TDT: string; //* 쉬속년도 종료일자 */
   tad_GDI_FDT: string; //* 감면기간 시작일자 */
   tad_GDI_TDT: string; //* 감면기간 종료일자 */

   tad_NOW_P_SUM: double; //* 현근무지 급여 총액 */
   tad_NOW_B_SUM: double; //* 현근무지 상여 총액 */
   tad_NOW_PB_SUM: double; //* 현근무지 인정상여 총액 */

   tad_PRE_COMPNM1: string; //* 종전근무지명 */
   tad_PRE_COMPNO1: string; //* 종전근무지등록번호*/
   tad_PRE_P_SUM1: double; //* 종전근무지 급여 총액 */
   tad_PRE_B_SUM1: double; //* 종전근무지 상여 총액 */
   tad_PRE_PB_SUM1: double; //* 종전근무지 인정상여 총액 */
   tad_PRE_COMPNM2: string; //* 종전근무지명 */
   tad_PRE_COMPNO2: string; //* 종전근무지등록번호*/
   tad_PRE_P_SUM2: double; //* 종전근무지 급여 총액 */
   tad_PRE_B_SUM2: double; //* 종전근무지 상여 총액 */
   tad_PRE_PB_SUM2: double; //* 종전근무지 인정상여 총액 */

   tad_NAP_P_SUM2: double; //* 납세조합 급여 총액 */
   tad_NAP_B_SUM2: double; //* 납세조합 상여 총액 */
   tad_NAP_PB_SUM2: double; //* 납세조합 인정상여 총액 */
   tad_OUT_P_SUM: double; //* 국외근로 */
   tad_NGT_P_SUM: double; //* 야간근로수당 */
   tad_OTHER_TAX: double; //* 기타비과세 */
   tad_NURTURE_TAX: double; //* 출산,보육수당 */
   tad_WK_P_SUM: double; //* 총급여 */
   tad_WKINCM_D: double; //* 근로소득공제 */
   tad_WKINCM: double; //* 근로소득금액 */
   tad_G_PERSON: double; //* 본인공제 */
   tad_G_MATE: double; //* 배우자공제 */
   tad_G_SPSE_AMT: double; //* 부양가족공제액 */
   tad_A_OLD_SAMT: double; //* 경로우대금액 */
   tad_A_SPRT_AMT: double; //* 장애금액 */
   tad_A_HUSEH: double; //* 부녀자 */
   tad_A_CHILD_AMT: double; //* 자녀양육 */
   tad_A_CHILDBIRTH_AMT: double; //* 출산/입양 : 2009.01.12 추가.. */   
   tad_PRIME_AMT: double; //*  소수공제자추가 */
   tad_PENSI_AMT: double; //*  연금보험료공제 */
   tad_INSURE_AMT: double; //*  보험료공제 */

   tad_EMP_AMT: double; // 고용보험료
   tad_CAREINS_AMT: double; // 건강보험료
   // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.

   tad_MEDI_AMT: double; //*  의료공제 */
   tad_MEDI_AMT_SUM: double; //* 본인 및 기타 기본공제대상자 의료비 지출 총액 2007-12-18 의료비 중복공제 배재 원칙에 의하여 추가*/
   tad_MEDI_AMT_SUM_TOTAL: double; //* 본인 및 기타 기본공제대상자 의료비 지출 총액 2007-12-18 의료비 중복공제 배재 원칙에 의하여 추가*/      
   tad_EDUCA_AMT: double; //*  교육공제 */
   tad_HFUND_AMT: double; //*  주택자금공제 */
   tad_HFUND_AMT_1: double; //*  주택마련저축소득공제*/
   tad_HFUND_AMT_2: double; //*  주택자금(장기주택저당차입금이자상환액제외) */
   tad_HFUND_AMT_3: double; //*  장기주택저당차입금이자상환액 */
   tad_FUND_AMT: double; //*  장기주식형펀드공제 */   
   tad_GIFT_AMT: double; //*  기부금공제 */
   tad_MARR_AMT: double; //*  결혼,이사,공제 */
   tad_A_NFT_AMT1: double; //*  공제 */
   tad_A_NFT_AMT2: double; //*  공제 */
   tad_A_NFT_AMT3: double; //*  공제 */
   tad_STAND_TAX: double; //*  표준공제 */
   tad_DED_WKINCM: double; //*  차감소득공제 */
   tad_JP_INCOM_D: double; //*  개인연금저축소득공제 */
   tad_JS_INCOM_D: double; //*  연금저축소득공제 */
   tad_JT_INCOM_D: double; //*  투자조합출자등소득공제 */
   tad_JR_INCOM_D: double; //*  퇴직연금저축불입액(2006 연말정산 신설) */   
   tad_JP_CARD_D: double; //*  신용카드소득공제 */

   tad_JP_CARD_MEDI: double; //의료비 중복공제 배제금액(카드 사용금액 중 의료비로 사용한 금액) 2007-12-10
   tad_JP_CARD_MEDI_D: double; // 2007-12-10

   tad_JP_COMP_D: double; //*  우리사주조합소득공제 */
   tad_JP_FORE_D: double; //*  외국인근로자소득공제 */
   tad_TS_INCOM_D: double; //*  종합소득과세표준 */
   tad_CALC_INCOM: double; //* 산출세액 */
   tad_INCOM_TAX: double; //* 소득세법 */
   tad_J_INCOM_TAX: double; //* 조세특례 제한법 */
   tad_INCOM_TAX1: double; //*  */
   tad_INCOM_TAX2: double; //*  */
   tad_REMIT_TAX: double; //* 감면세액  */
   tad_WK_INCOM: double; //* 근로소득 */
   tad_JNAP_TAX: double; //* 납세조합공제 */
   tad_H_INCOM: double; //* 주택차입금 */
   tad_STOCK_AMT: double; //* 장기증권 */
   tad_NAP_FORE: double; //* 외국납부 */
   tad_GOVE_GIFT: double; //* 기부정치 */
   tad_TAX_SUM: double; //* 세액공제계 */
   tad_CTAX_SUM: double; //* 결정세약 */
   tad_TAX_D1: double;
   tad_TAX_D2: double;
   tad_TAX_D3: double;
   tad_TAX_D4: double;
   tad_CALC_JITAX: double;  ///* 결정소득세 48 = ( 소득결정세액  46 ) * 0.1  */
   tad_CALC_JSTAX: double;  ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
   tad_CALC_JRTAX: double;  //* 결정농어촌특별세    47   */

   tad_NOW_JITAX: double;  ///* 결정소득세 48 = ( 소득결정세액  46 ) * 0.1  */
   tad_NOW_JSTAX: double;  ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
   tad_NOW_JRTAX: double;  //* 결정농어촌특별세    47   */

   tad_PRE_JITAX: double;
   tad_PRE_JSTAX: double;
   tad_PRE_JRTAX: double;

   tad_GAP_JITAX: double;
   tad_GAP_JSTAX: double;
   tad_GAP_JRTAX: double;

//2011.01.13-국민연금,월세액,창약저축,  주택청약저축 ,장기주택마련  ,근로자주택마련,주택임차차입금원리금상환액 -start
   tad_NPEN_MONY  : double;      //   국민연금
   tad_MONTH_MONY : double;      //   월세액
   tad_HOUSE_AMT_1: double;      //   청약저축
   tad_HOUSE_AMT_2: double;      //   주택청약저축
   tad_HOUSE_AMT_3: double;      //   장기주택마련
   tad_HOUSE_AMT_4: double;      //   근로자주택마련
   tad_HFUND_AMT_4: double;      //   주택임차차입금원리금상환액

//2011.01.13-국민연금,월세액,창약저축,  주택청약저축 ,장기주택마련  ,근로자주택마련,주택임차차입금원리금상환액 -end
implementation

end.

