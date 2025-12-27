///*            GBYRADJT                   연말정산                */
unit GBYRADJT;
interface
var
   tad_ID: string; //* 개인번호                     */
   tad_ADJMT_DT: string; //* 정산일자                     */
   tad_JOBTYPE_CD: string; //* 직종코드                     */
   tad_NM: string; //* 성명                         */
   tad_SSN: string; //* 주민등록번호                 */
   tad_JOBTYPE1_CD: string; //* 직종구분                     */
   tad_POSRK_CD: string; //* 직급코드                     */
   tad_NEW_PYSTEP: string; //* 최신호봉                     */
   tad_OLD_PYSTEP: string; //* 구호봉                       */
   tad_CU_DUTY_CD: string; //* 현재직책코드                 */
   tad_COST_UNT_CD: string; //* 책임회계단위코드             */
   tad_ADDR_ZIP: string; //* 주소우편번호                 */
   tad_ADDR2: string; //* 주소시구동                   */
   tad_ADDR: string; //* 주소번지                     */
   tad_IN_HOSPI_DT: string; //* 입사일자                     */
   tad_HOUSE_CHK: Integer;   //
   tad_WOMAN_CHK: Integer;
   tad_MATE_CHK: Integer;
   tad_OTHER_CHK: Integer;
   tad_TOGETHER: Integer;
   tad_MATE_VAL: Integer;
   tad_SPSE_VAL: Integer;
   tad_OLD60_VAL: Integer;
   tad_OLD70_VAL: Integer;
   tad_SPRT_VAL: Integer;
   tad_CHILD_VAL: Integer;
   tad_CHILD_VAL_ADD: Integer;

   tad_SPSE: string; //* 배우자                       */
   tad_DTAX_SPRT: Integer; //* 세공제부양가족               */
   tad_SPRT: Integer; //* 부양가족                     */
   tad_ROLD_SPRT: Integer; //* 경로부양 70세이하            */
   tad_ROLD_SPRT2: Integer; //* 경로부양 70세이상            */
   tad_CRIPPLE: Integer; //* 장애자                       */
   tad_F_HUSEH: string; //* 여자세대주                   */
   tad_BRNGUP: string; //* 자녀양육                     */
   tad_WOMAN_D_CLS: string; //* 부녀자공제                   */
   tad_SPARE_1: LongInt; //* 예비1                        */
   tad_SPARE_2: LongInt; //* 예비2                        */

   tad_NOW_PY_SUM: LongInt; //* 현근무지급여총액          1  */
   tad_NOW_B_SUM: LongInt; //* 현근무지상여총액          2  */
   tad_PRE_PY_SUM: LongInt; //* 전근무지급여총액          3  */
   tad_PRE_B_SUM: LongInt; //* 전근무지상여총액          4  */
   tad_PRE_PY_SUM1: LongInt; //* 전근무지급여총액          5  */
   tad_PRE_B_SUM2: LongInt; //* 전근무지상여총액          6  */
   tad_YMVAC_ALW: LongInt; //* 년월차및휴일수당          7  */
   tad_ATT_ALW: LongInt; //* 정근수당                  8  */

   tad_OTH_NTAX: LongInt; //* 기타비과세                9  */
   tad_WKINCM: LongInt; //* 근로소득                 10  */
   tad_INSMONY_D: LongInt; //* 보험료공제액             11  */
   tad_MEDMONY_D: LongInt; //* 의료비공제액             12  */
   tad_EDUMONY_D: LongInt; //* 교육비공제액             13  */
   tad_HOUSE_FUND: LongInt; //* 주택자금                 14  */
   tad_WKINCM_D: LongInt; //* 근로소득공제             15  */
   tad_OUTGO_D: LongInt; //* 기부금                   16  */
   tad_OUTGO2_D: LongInt; //* 정치기부금세액공제       16  */
   tad_SPARE2_D: LongInt; //* 경비예비2                17  */
   tad_WKINCM_MN: LongInt; //* 근로소득금액             18  */
   tad_SUM_ST_D: LongInt; //* 계표준공제               19  */
   tad_STD_D: LongInt; //* 계표준공제               19  */
   tad_SPACE: LongInt; //* 공란　                   20  */

   tad_BASE_D: LongInt; //* 기초공제                 21  */
   tad_SPSE_D: LongInt; //* 배우자공제               22  */
   tad_FAMILY_D: LongInt; //* 부양가족공제             23  */
   tad_HDC_D: LongInt; //* 장애자공제               24  */
   tad_SPACE2: LongInt; //* 공란2                    25  */
   tad_SPACE3: LongInt; //* 공란3                    26  */
   tad_ROLD_D: LongInt; //* 경로우대공제             27  */
   tad_WOMAN_D: LongInt; //* 부녀자공제               28  */
   tad_BRNGUP_D: LongInt; //* 자녀양육공제             29  */
   tad_RARE_D: LongInt; //* 소수공제                 30  */
   tad_PEN_SVG_D: LongInt; //* 연금저축소득공제         31  */

   tad_GAP_IC_MN: LongInt; //* 차감소득금액             32  */
   tad_TAXST_MN: LongInt; //* 과세표준금액             33  */
   tad_COMPUT_TAX: LongInt; //* 산출세액                 34  */
   tad_FR_PY_TAX: LongInt; //* 외국납부세액             35  */
   tad_WK_TAX_D: LongInt; //* 근로소득세액공제         36  */
   tad_SVG_TAX_DM: LongInt; //* 저축세액공제기금         37  */
   tad_HOUSE_LOAN: LongInt; //* 주택차입금미분양         38  */
   tad_FR_WK_D: LongInt; //* 국외근로소득공제         39  */
   tad_STOSVG_D: LongInt; //* 주식저축공제             40  */
   tad_TAX_DCNT: LongInt; //* 세액감면                 41  */
   tad_TAX_S1: LongInt; //* 세액공제예비１           42  */
   tad_TAX_S2: LongInt; //* 세액공제예비２           43  */
   tad_OTH_TAX_D: LongInt; //* 기타세액공제             44  */
   tad_TAX_D_SUM: LongInt; //* 세액공제및감면계         45  */
   tad_INCM_DCSN: LongInt; //* 소득결정세액             46  */
   tad_DC_SPC_TAX: LongInt; //* 결정농어촌특별세         47  */
   tad_DC_R_TAX: LongInt; //* 결정주민세               48  */
   tad_NOW_JITAX: LongInt; //* 현근무지징수소득세       49  */
   tad_NOW_JSTAX: LongInt; //* 현근무지징수농어촌특별세 50  */
   tad_NOW_JRTAX: LongInt; //* 현근무지징수주민세       51  */
   tad_PRE_JITAX: LongInt; //* 전근무지징수소득세       52  */
   tad_PRE_JSTAX: LongInt; //* 전근무지징수농어촌특별세 53  */
   tad_PRE_JRTAX: LongInt; //* 전근무지징수주민세       54  */
   tad_GAP_JITAX: LongInt; //* 차감징수소득세           55  */
   tad_GAP_JSTAX: LongInt; //* 차감징수농어촌특별세     56  */
   tad_GAP_JRTAX: LongInt; //* 차감징수주민세           57  */
   tad_LST_SAL: LongInt; //* 최종월정급여　           58  */
   tad_SPARE1: LongInt; //* 예비1                    59  */
   tad_SPARE2: LongInt; //* 예비2                    60  */
   tad_GUI_FDT: string; //* 귀속년도 시작일자            */
   tad_GUI_TDT: string; //* 귀속년도 종료일자            */
   tad_RET_DT: string; //* 귀속년도 종료일자            */
   tad_CREDIT_D: LongInt; //* 신용카드공제액(1999.11.26추가)  */
   tad_SMALL_CNT: LongInt; //* 최종월정급여　           58  */
   tad_MIDDLE_CNT: LongInt; //* 예비1                    59  */
   tad_UNI_CNT: LongInt; //* 예비2                    60  */
   tad_HMV_SUM: LongInt; //* 예비2                    60  */
   tad_NOW_BB_SUM: LongInt; //*
   tad_PRE_BB_SUM: LongInt; //*
implementation
end.

