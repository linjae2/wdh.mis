////*            GBYCREDT                   연말정산 신용카드                 */

unit GBYCREDT;

interface

var

    tcr_ADJMT_DT    : String       ;       //* 정산일자                                       */
    tcr_ID          : String       ;       //* 개인번호                                       */
    tcr_CREDIT1     : LongInt      ;       //* 신용카드등 사용액                              */
    tcr_CREDIT2     : LongInt      ;       //* 사용제외액                                     */
    tcr_CREDIT3     : LongInt      ;       //* 신용카드등 공제대상액                          */
    tcr_CREDIT4     : LongInt      ;       //* 연간총급여액                                ④ */
    tcr_CREDIT5     : LongInt      ;       //* 총급여액의 10% ( ④×10％ )                 ⑤ */
    tcr_CREDIT6     : LongInt      ;       //* 총급여액의 10% 초과사용액 ( ③－⑤ )        ⑥ */
    tcr_CREDIT7     : LongInt      ;       //* 공제가능액 ( ⑥×10％ )                     ⑦ */
    tcr_CREDIT8     : LongInt      ;       //* 공제한도액 ( 3백만원과 ⑤중 적은 금액 )     ⑧ */
    tcr_CREDIT9     : LongInt      ;       //* 신용카드소득공제액 ( ⑦과 ⑧중 적은 금액 )  ⑨ */
implementation

end.