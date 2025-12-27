//*            GBBFWKPT                   전근무지 급여 내역           */
unit GBBFWKPT;

interface

var
   tbf_ID                  : String     ;      //* 개인번호         */
   tbf_ADJMT_DT            : String     ;      //* 정산일자         */
   tbf_PRWRK_SEQ           : integer    ;      //* 전근무지순번     */
   tbf_PRWRK_CD            : String     ;      //* 전근무지코드     */
   tbf_BUISNO              : String     ;      //* 사업자등록번호   */
   tbf_CO_NM               : String     ;      //* 사업자명         */
   tbf_JOBTYPE_CD          : String     ;      //* 직종코드         */
   tbf_NM                  : String     ;      //* 성명             */
   tbf_SSN                 : String     ;      //* 주민등록번호     */
   tbf_JOBTYPE1_CD         : String     ;      //* 대분직종코드     */
   tbf_POSRK_CD            : String     ;      //* 직급코드         */
   tbf_NEW_PYSTEP          : String     ;      //* 호봉             */
   tbf_OLD_PYSTEP          : String     ;      //* 호봉(OLD)        */
   tbf_CU_DUTY_CD          : String     ;      //* 현재직책코드     */
   tbf_COST_UNT_CD         : String     ;      //* 책임회계단위코드 */
   tbf_IN_HOSPI_DT         : String     ;      //* 입사일자         */
   tbf_PY_SUM              : LongInt          ;      //* 급여총액     1   */
   tbf_BNS_SUM             : LongInt          ;      //* 상여총액     2   */
   tbf_INSMONY             : LongInt          ;      //* 보험료       3   */
   tbf_CARE_MONY           : LongInt          ;      //* 의료비       4   */
   tbf_EDU_MONY            : LongInt          ;      //* 교육비       5   */
   tbf_NEEDMNY1            : LongInt          ;      //* 필요경비１   6   */
   tbf_NEEDMNY2            : LongInt          ;      //* 필요경비２   7   */
   tbf_WKINCM              : LongInt          ;      //* 근로소득     8   */
   tbf_FND_OUTGO           : LongInt          ;      //* 기금출연     9   */
   tbf_HOUSE_FND           : LongInt          ;      //* 주택자금    10   */
   tbf_SSVING              : LongInt          ;      //* 증권저축    11   */
   tbf_PENS_SVG            : LongInt          ;      //* 연금저축    12   */
   tbf_TAX_D_1             : LongInt          ;      //* 세액공제1   13   */
   tbf_TAX_D_2             : LongInt          ;      //* 세액공제２  14   */
   tbf_INCOM_TAX           : LongInt          ;      //* 소득세      15   */
   tbf_RESID_TAX           : LongInt          ;      //* 주민세      16   */
   tbf_SPARE_1             : LongInt          ;      //* 여분1       17   */
   tbf_SPARE_2             : LongInt          ;      //* 여분2       18   */
   tbf_SPARE_3             : LongInt          ;      //* 여분3       19   */
   tbf_SPARE_4             : LongInt          ;      //* 여분4       20   */
   tbf_CREDITCARD          : LongInt          ;      //* 신용카드사용액   */

implementation

end.