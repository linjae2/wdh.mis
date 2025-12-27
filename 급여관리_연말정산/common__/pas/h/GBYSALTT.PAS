///*            GBYSALTT                   년별급여집계                */

unit GBYSALTT;

interface

var

    tys_PY_YR             : String  ;      //* 급여년도                 */
    tys_ID                : String  ;      //* 개인번호                 */
    tys_JOBTYPE1_CD       : String  ;      //* 대분직종코드             */
    tys_JOBTYPE_CD        : String  ;      //* 직종코드                 */
    tys_POSRK_CD          : String  ;      //* 직급코드                 */
    tys_NEW_PYSTEP        : String  ;      //* 호봉                     */
    tys_CU_DUTY_CD        : String  ;      //* 현재직책코드             */
    tys_COST_UNT_CD       : String  ;      //* 책임회계단위코드         */
    tys_IN_HOSPI_DT       : String  ;      //* 입사일자                 */
    tys_PYMT_HUND         : LongInt            ;      //* 본봉100%                 1 */
    tys_PYMT_BON          : LongInt            ;      //* 본봉                     2 */
    tys_DUTY_ALW          : LongInt            ;      //* 직책수당                 3 */
    tys_JOB_ALW           : LongInt            ;      //* 직무수당                 4 */
    tys_TRT_ALW           : LongInt            ;      //* 진료수당                 5 */
    tys_PRTRT_ALW         : LongInt            ;      //* 지정진료수당             6 */
    tys_TECH_ALW          : LongInt            ;      //* 기술수당                 7 */
    tys_MNTR_ALW          : LongInt            ;      //* 출납수당                 8 */
    tys_SPEC_ALW          : LongInt            ;      //* 별정수당                 9 */
    tys_AUDT_ALW          : LongInt            ;      //* 감사수당                10 */
    tys_SEC_ALW           : LongInt            ;      //* 비서수당                11 */
    tys_LDR_ALW           : LongInt            ;      //* 반장수당                12 */
    tys_FXMN_ALW          : LongInt            ;      //* 정액수당                13 */
    tys_LTERM_ALW         : LongInt            ;      //* 장기근속수당            14 */
    tys_LVSPRT_ALW        : LongInt            ;      //* 가계보조수당            15 */
    tys_MEAL_SPRT_M       : LongInt            ;      //* 급식보조비              16 */
    tys_TRAF_SPRT_M       : LongInt            ;      //* 교통보조비              17 */
    tys_FAMLY_ALW         : LongInt            ;      //* 가족수당                18 */
    tys_DNGR_ALW          : LongInt            ;      //* 위험수당                19 */
    tys_DWOO_ALW          : LongInt            ;      //* 대우수당             */
    tys_OTH1_ALW          : LongInt            ;      //* 기타수당1               20 */
    tys_OTH2_ALW          : LongInt            ;      //* 기타수당2               21 */
    tys_OTH3_ALW          : LongInt            ;      //* 기타수당3               22 */
    tys_OTHER_PY1         : LongInt            ;      //* 기타지급1               23 */
    tys_OTHER_PY2         : LongInt            ;      //* 기타지급2               24 */
    tys_TEEN_FEE          : LongInt            ;      //* 중고학자금              25 */
    tys_UNIV_SPRT         : LongInt            ;      //* 대학학비보조            26 */
    tys_PRMT_ALW          : LongInt            ;      //* 업무보조비              27 */
    tys_HOLI_ALW          : LongInt            ;      //* 휴일근무수당            28 */
    tys_OT_ALW            : LongInt            ;      //* 시간외수당              29 */
    tys_NGT_ALW           : LongInt            ;      //* 야간근무수당            30 */
    tys_NNGT_ALW          : LongInt            ;      //* 통상야근수당            31 */
    tys_PTM_PTMPY         : LongInt            ;      //* 시간제시간급            32 */
    tys_PTM_OTPY          : LongInt            ;      //* 시간제ＯＴ수당          33 */
    tys_BNS               : LongInt            ;      //* 상여금                  34 */
    tys_PTRAIN_MN         : LongInt            ;      //* 체력단련비              35 */
    tys_SPC_BNS           : LongInt            ;      //* 특별상여금              36 */
    tys_ATT_ALW           : LongInt            ;      //* 정근수당                37 */
    tys_INCNTIV           : LongInt            ;      //* 성과급                  38 */
    tys_NOREST_ALW        : LongInt            ;      //* 연월차수당              39 */
    tys_NPEN_DCSN         : LongInt            ;      //* 연월차수당              39 */
    tys_PY_GATAX          : LongInt            ;      //* 급여갑근세              40 */
    tys_PY_TAX_D          : LongInt            ;      //* 급여세액공제            41 */
    tys_PY_FUND_MN        : LongInt            ;      //* 급여기금출연금          42 */
    tys_PY_GATAX_C        : LongInt            ;      //* 급여갑근세징수액        43 */
    tys_PY_RES_TAX        : LongInt            ;      //* 급여주민세징수액        44 */
    tys_BNS_GATAX         : LongInt            ;      //* 상여갑근세              45 */
    tys_BNS_TAX_D         : LongInt            ;      //* 상여세액공제            46 */
    tys_BNS_FUND_MN       : LongInt            ;      //* 상여기금출연            47 */
    tys_BNS_GATAX_C       : LongInt            ;      //* 상여갑근세징수액        48 */
    tys_BNS_RES_TAX       : LongInt            ;      //* 상여주민세              49 */
    tys_JAEH_SVG          : LongInt            ;      //* 재형저축                50 */
    tys_WKER_SVG          : LongInt            ;      //* 근로자장기저축          51 */
    tys_RURAL_TAX         : LongInt            ;      //* 농어촌특별세            52 */
    tys_EXEMPT            : LongInt            ;      //* 비과세                  53 */
    tys_TEACH_MN          : LongInt            ;      //* 교원공제장기급여        54 */
    tys_TEACH_LND         : LongInt            ;      //* 교원공제대출            55 */
    tys_NPEN_MONY         : LongInt            ;      //* 국민연금                56 */
    tys_CAREINS_MN        : LongInt            ;      //* 의료보험료              57 */
    tys_VILBNK_RPY        : LongInt            ;      //* 마을금고상환            58 */
    tys_UNFEE_DED         : LongInt            ;      //* 노조회비                59 */
    tys_DON_DED           : LongInt            ;      //* 기숙사비                60 */
    tys_LFUND_DED         : LongInt            ;      //* 장기발전기금            61 */
    tys_ASCN_DED          : LongInt            ;      //* 간호협회비              62 */
    tys_HAMSU_DED         : LongInt            ;      //* 함수회비                63 */
    tys_PARKI_DED         : LongInt            ;      //* 주차요금                64 */
    tys_BNKLN_DED         : LongInt            ;      //* 은행대출상환            65 */
    tys_DONAT_MONY        : LongInt            ;      //* 기부금                  66 */
    tys_OTH_TENNIS        : LongInt            ;      //* 기타테니스              67 */
    tys_OTH_DR            : LongInt            ;      //* 기타의국                68 */
    tys_OTH_INLAB         : LongInt            ;      //* 기타내과임상            69 */
    tys_OTH_D_MN1         : LongInt            ;      //* 기타공제1               70 */
    tys_OTH_D_MN2         : LongInt            ;      //* 기타공제2               71 */
    tys_DEPOSIT           : LongInt            ;      //* 정산예치금              72 */
    tys_BOOK_MAGA         : LongInt            ;      //* 도서잡지대              73 */
    tys_EMP_INS           : LongInt            ;      //* 고용보험                74 */
    tys_INDI_INS          : LongInt            ;      //* 산재보험                75 */
    tys_D_MONY_SUM        : LongInt            ;      //* 공제액계                76 */
    tys_PY_T_SUM          : LongInt            ;      //* 급여총액                77 */
    tys_NETINCOM          : LongInt            ;      //* 실수령액                78 */
    tys_CREDIT_FS         : LongInt            ;      //* 채권가압류              79 */
    tys_ONWTCH_MN         : LongInt            ;      //* 당직비                  80 */
    tys_TVAC_BON          : LongInt            ;      //* 명절휴가비              81 */
    tys_RSRCH_ALW         : LongInt            ;      //* 연구보조비              82 */
    tys_NT_TEACH_S        : LongInt            ;      //* 국고교원보조            83 */
    tys_FX_EDU_S          : LongInt            ;      //* 정액교육지원비          84 */
    tys_TEXT_RSRCH        : LongInt            ;      //* 교재연구비              85 */
    tys_PROF_RSRCH        : LongInt            ;      //* 교수직연구비             */
    tys_PROF_DENBN        : LongInt            ;      //* 교수직치과성과급         */
    tys_TVAC_WKALW        : LongInt            ;      //* 명절근무수당             */
    tys_SP_P_ALW          : LongInt            ;      //* 별정업무보조수당         */
    tys_SP_C_ALW          : LongInt            ;      //* 별정직책수당             */
    tys_SP_E_ALW          : LongInt            ;      //* 별정전문직수당           */
    tys_NORMAL_SAL        : LongInt            ;      //* 통상임금                 */
    tys_DCNT_MONY         : LongInt            ;      //* 진료비감면액(연말정산용) */
    tys_LECT_MONY         : LongInt            ;      //* 강사료(연말정산용)       */

implementation

end.