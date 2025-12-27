///*            GBYRGJDT                   연말정산공제액내역             */

unit GBYRGJDT;

interface

var

   tyg_ID               : String      ;      //* 개인번호         */
   tyg_ADJMT_YR         : String      ;      //* 정산년도         */
   tyg_JOBTYPE_CD       : String      ;      //* 직종코드         */
   tyg_NM               : String      ;      //* 성명             */
   tyg_SSN              : String      ;      //* 주민등록번호     */
   tyg_JOBTYPE1_CD      : String      ;      //* 대분직종코드     */
   tyg_POSRK_CD         : String      ;      //* 직급코드         */
   tyg_NEW_PYSTEP       : String      ;      //* 호봉             */
   tyg_OLD_PYSTEP       : String      ;      //* 호봉(OLD)        */
   tyg_CU_DUTY_CD       : String      ;      //* 현재직책코드     */
   tyg_COST_UNT_CD      : String      ;      //* 책임회계단위코드 */
   tyg_IN_HOSPI_DT      : String      ;      //* 입사일자         */
   tyg_INS_MONY         : Longint             ;      //* 보험료        1  */
   tyg_INS_MONY2        : Longint             ;      //* 국민연금        1  */
   tyg_INS_MONY3        : Longint             ;      //* 고용보험        1  */
   tyg_INS_MONY4        : Longint             ;      //* 장애인보험        1  */
   tyg_INS_MONY5        : Longint             ;      //* 보장서        1  */
   tyg_CARE_COST        : Longint             ;      //* 의료비        2  */
   tyg_ROLD_CARE        : Longint             ;      //* 경로의료비    3  */
   tyg_EDU_COST         : Longint             ;      //* 교육비        4  */
   tyg_EDU_COST2        : Longint             ;      //* 교육비        4  */
   tyg_EDU_COST3        : Longint             ;      //* 교육비        4  */
   tyg_EDU_COST4        : Longint             ;      //* 교육비        4  */
   tyg_EDU_COST5        : Longint             ;      //* 교육비        4  */
   tyg_HOUSE_FUND      : Longint             ;      //* 주택자금      5  */
   tyg_HOUSE_FUND2      : Longint             ;      //* 주택자금      5  */
   tyg_HOUSE_FUND3      : Longint             ;      //* 주택자금      5  */
   tyg_HOUSE_FUND4      : Longint             ;      //* 주택자금      5  */
   tyg_HOUSE_FUND5      : Longint             ;      //* 주택자금      5  */
   tyg_HOUSE_FUND6      : Longint             ;      //* 주택자금      5  */
   tyg_HOUSE_FUND7      : Longint             ;      //* 주택자금      5  */
   tyg_DONAT_MONY       : Longint             ;      //* 기부금        6  */
   tyg_PRIVT_DONA       : Longint             ;      //* 사립기부금    7  */
   tyg_GOVE_DONA        : Longint             ;      //* 사립기부금    7  */
   tyg_ALL_DONA         : Longint             ;      //* 전액기부금    8  */
   tyg_PSN_PEN          : Longint             ;      //* 개인연금      9  */
   tyg_PSN_PEN2         : Longint             ;      //* 연금저축불입액      9  */
   tyg_FUND_OUTGO       : Longint             ;      //* 기금출연금   10  */
   tyg_STOCK_SVG        : Longint             ;      //* 주식저축     11  */
   tyg_NOTSLD_HSE       : Longint             ;      //* 미분양주택   12  */
   tyg_CREDITCARD       : Longint             ;      //* 신용카드사용액13 */
   tyg_CREDITCARD2      : Longint            ;      //* 직불카드
   tyg_CREDITCARD3      : Longint            ;      //* 지로
   tyg_CREDITCARD4      : Longint            ;      //* 현금영수증
   tyg_HOME_MOVE        : Longint            ;      //* 이사 및장례
   tyg_NPEN_INS2        : Longint            ;      //* 국민연금
   tyg_CARE_COST2       : Longint            ;      //* 일반의료비
   tyg_CARE_COST3       : Longint            ;      //* 장애의료비
   tyg_CARE_COST4       : Longint            ;      //* 경로의료비
   tyg_CARE_COST5       : Longint            ;      //* 경로의료비
   tyg_MOVE_PSN         : Longint            ;      //* 경로의료비
   tyg_VENTURE_FUND     : LongInt            ;      //투자조합
   tyg_UNI_CNT          : LongInt            ;      //투자조합
   tyg_SMALL_CNT        : LongInt            ;      //투자조합
   tyg_MIDDLE_CNT       : LongInt            ;      //투자조합
   tyg_MARRY_CLS        : LongInt            ;      //투자조합
   tyg_HMMV_CLS         : LongInt            ;      //투자조합
   tyg_DEAD_CLS         : LongInt            ;      //투자조합
implementation

end.