{*----------------------------------------------------------------------------*
     MAIN  MODULE - 특수치료직 급여계산  (gba_pay_ja_06)
     - 성과급제라 입사일과 상관없이 70% 적용 (1,000,000기준)
     - 명절, 상여, 여름휴가비 지급
     - 매달 10일 지급
 *----------------------------------------------------------------------------*}

unit gba_pay_ja_06;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DateUtils,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
    mListBox: TListBox;


function gba_pay_calc06_proc_tmp_ja(var oerrmsg: string;
                                        ipay_dt: string;
                                        ipay_cd: string;
                                        ijobtype1_cd: string;
                                        ROW_CNT: Variant;
                                        ITEM_LIST: Variant;
                                        ikita1: string;
                                        ikita2: string;
                                        iid_wk: string;
                                        iListBox: TListBox;
                                        IsTmp: Boolean;
                                        RCV_LIST: Variant;
                                        RCV_RCNT: Integer;
                                        MEMO1: TMEMO = nil): Integer;

function calc_month_pay_06_tmp_ja(IsTmp:    Boolean;
                                  RCV_LIST: Variant;
                                  RCV_RCNT: Integer;
                                  MEMO1:    TMEMO=nil): Integer;


function gba_pay_calc06_proc_ja(var oerrmsg: string;
                                    ipay_dt: string;
                                    ipay_cd: string;
                                    ijobtype1_cd: string;
                                    ROW_CNT: Variant;
                                    ITEM_LIST: Variant;
                                    ikita1: string;
                                    ikita2: string;
                                    iid_wk: string;
                                    iListBox: TListBox;
                                    MEMO1: TMEMO = nil ): Integer;

function calc_month_pay_06_ja(MEMO1: TMEMO=nil): Integer;

function fn_get_BONBONG_ja(): Integer;   // 본봉 : 기본급

function fn_get_ActualResult(): Integer; // 실적 금액 조회
function fn_get_tmp_ActualResult(RCV_LIST: Variant;
                                 RCV_RCNT: Integer;
                                 ID: String): Integer;

function fn_get_tvac_bon1_ja(): Integer; // 명절휴가비
function fn_get_stvac_bon1_ja(): Integer;// 여름휴가비

function  fn_get_norsal(): Integer;      // 연봉테이블 조회

procedure calc_pay_in_all_ja();          // 급여지급항목계산

procedure Proce_calc_kita_ja();

function  fn_calc_bonus_ja(): Integer;   // 상여금 계산

function fn_get_bns_ago_ja(mon: string): Integer;  // 특정 개월전 상여기초액 구하기 (추후 소급계산 처리 완료시 소급파일 읽는 부분 염두에 두어야 함.*

function  fn_get_wfare_alw(): Integer;   // 선택적복지 수당(실수령에는 포함되지 않음)


implementation

uses comfunc, pay, mUtils, Math,
   //급여 헤더파일
    GBPYNMMT,   // 급여항목금액
    GBSALBCT,   // 급여기본정보
    GBSPALHT,
    GBMOSALT,   // 월별급여
   //안사 헤더파일
    GAAPOINT;   // 발령정보

function gba_pay_calc06_proc_tmp_ja(var oerrmsg: string;
                                        ipay_dt: string;
                                        ipay_cd: string;
                                        ijobtype1_cd: string;
                                        ROW_CNT: Variant;
                                        ITEM_LIST: Variant;
                                        ikita1: string;
                                        ikita2: string;
                                        iid_wk: string;
                                        iListBox: TListBox;
                                        IsTmp: Boolean;
                                        RCV_LIST: Variant;
                                        RCV_RCNT: Integer;
                                        MEMO1: TMEMO = nil): Integer;
var
  i, count: Integer;
  wRc: Integer;
  fail_sum: Integer;
begin
   Result := 0;
   mListBox := iListBox;
   mListBox.Clear;
   i_CALC_CNT := 0;
   //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

   PAY_DT       := ipay_dt;          // 급여일자
   PAY_CD       := ipay_cd;          // 지급코드
   JOBTYPE1_CD  := ijobtype1_cd;     // 급여처리대상
   KITA1        := ikita1;           // 기타처리1
   KITA2        := ikita2;           // 기타처리2
   ID_WK        := iid_wk;           // 작성자

   //* 급여계산에 사용되는 변수를 모두 지운다 */
   clear_all_variables();

   // 급여작업/기준일, 근태기준일을 구한다.
   if (get_last_pay_working_day() = FAILURE) then
   begin
      Result := 99;
      oerrmsg := '급여작업/기준일, 근태기준일 구하기 오류입니다.';
      Exit;
   end;

   count := StrToInt(ROW_CNT);

   if (count > 0) then //*일부 급여계산**/
   begin
     // 개인번호 갯수 만큼 루프를 돌린다 */
      for i := 0 to count - 1 do
      begin
         ID_CALC := ''; //    개인번호 clear      */
         ID_CALC := Copy(ITEM_LIST[i], 1, 7); //작업할 개인번호*/
         Memo1.Lines.Add('=============================');
         Memo1.Lines.Add(Copy(ITEM_LIST[i], 1, 7));

       {*****************************************************************
       *  급여계산 MAIN 모듈                                             *
       *******************************************************************}
          i_CALC_CNT := count; //부분계산이면 i_CALC_CNT가 0보다 커진다.*/

          fail_sum := calc_month_pay_06_tmp_ja(IsTmp, RCV_LIST, RCV_RCNT, MEMO1);
      end;
   end
   else //*전체 급여계산**/
   begin
      ID_CALC := ''; //    개인번호 clear      */

      if clear_exist_total_data() = 0 then
         exit;

      fail_sum := calc_month_pay_06_tmp_ja(IsTmp, RCV_LIST, RCV_RCNT, MEMO1);
   end;

   result := g_error;
end;

function calc_month_pay_06_tmp_ja(IsTmp:    Boolean;
                                  RCV_LIST: Variant;
                                  RCV_RCNT: Integer;
                                  MEMO1:    TMEMO=nil): Integer;
const
  PAY_B_DT = '09';
var
  i_sum, fail_cnt: Integer;
  wADOQuery: TADOQuery;
  sSql: string;
  wRc: Integer;
begin
   Result   := 0;
   i_sum    := 0;
   fail_cnt := 0;

   i_sum := fn_get_workid_S(); // 급여대상자 선정
   if (i_sum = 0) then       // 급여계산 대상자가 없다면  */
   begin
       Exit;
   end;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       try
           Sql.Clear;
        {*-----------------------------------------------------------------------
            급여기본정보 TABLE을 읽는다.
        -------------------------------------------------------------------------*}
           sSql := 'SELECT  /*+ rule */                                ' + //
                   '        ID              ,                           ' + //P     개인번호                //
                   '        JOBTYPE_CD      ,                           ' + //      직종코드                //
                   '        NM              ,                           ' + //      성명                    //
                   '        SSN             ,                           ' + //      주민등록번호            //
                   '        JOBTYPE1_CD     ,                           ' + //      직종구분                //
                   '        POSRK_CD        ,                           ' + //      직급코드                //
                   '        NEW_PYSTEP      ,                           ' + //      최신호봉                //
                   '        OLD_PYSTEP      ,                           ' + //      구호봉                  //
                   '        CU_DUTY_CD      ,                           ' + //      현재직책코드            //
                   '        COST_UNT_CD     ,                           ' + //      책임회계단위코드        //
                   '        PYSTEP_DT       ,                           ' + //      현호봉승급기준일자      //
                   '        IN_HOSPI_DT     ,                           ' + //      입사일자                //
                   '        SUBSTRING(IN_HOSPI_DT,1,6) as IN_HOSPI_YM , ' + //      입사년월  YYYYMM   //
                   '        SUBSTRING(IN_HOSPI_DT,1,4) as IN_HOSPI_YY , ' + //      입사년    YYYY     //
                   '        SUBSTRING(IN_HOSPI_DT,5,2) as IN_HOSPI_MM , ' + //      입사월        MM   //
                   '        SUBSTRING(IN_HOSPI_DT,7,2) as IN_HOSPI_DD , ' + //      입사일자        DD //
                   '        ENTR_CLS_CD     ,                           ' + //      발령구분코드            //
                   '        OLD_ID          ,                           ' + //      이전개인번호            //
                   '        RINSU_CP        ,                           ' + //      단체퇴직보험가입회사    //
                   '        RINSU_NO        ,                           ' + //      단체퇴직보험가입번호    //
                   '        RET_PEN_CP      ,                           ' + //      퇴직연금가입회사        //
                   '        RET_PEN_NO      ,                           ' + //      퇴직연금가입번호        //
                   '        PYBON_CLS       ,                           ' + //      급상여처리구분          //
                   '        OTH_CLS         ,                           ' + //      기타처리구분            //
                   '        SPSE            ,                           ' + //      배우자                  //
                   '        DTAX_SPRT       ,                           ' + //      세공제부양가족          //
                   '        SPRT            ,                           ' + //      부양가족                //
                   '        ROLD_SPRT       ,                           ' + //      경로부양                //
                   '        CRIPPLE         ,                           ' + //      장애자                  //
                   '        F_HUSEH         ,                           ' + //      여자세대주              //
                   '        NO_HOUSE        ,                           ' + //      무주택                  //
                   '        DINCME_D        ,                           ' + //      맞벌이공제구분          //
                   '        SPARE_1         ,                           ' + //      예비1                   //
                   '        SPARE_2         ,                           ' + //      예비2                   //
                   '        DUTY_ALWCD      ,                           ' + //      직책수당코드            //
                   '        TECH_ALWCD      ,                           ' + //      기술수당코드            //
                   '        JD_ALWCD        ,                           ' + //      전담수당코드            // 2008-01-14
                   '        MNTR_ALWCD      ,                           ' + //      출납수당코드            //
                   '        SPEC_ALWCD      ,                           ' + //      별정수당코드            //
                   '        SP_C_ALWCD      ,                           ' + //      별정직책수당코드        //
                   '        SP_P_ALWCD      ,                           ' + //      별정업무보조수당코드    //
                   '        SP_E_ALWCD      ,                           ' + //      별정전문직수당코드      //
                   '        AUDT_ALWCD      ,                           ' + //      감사수당코드            //
                   '        SEC_ALWCD       ,                           ' + //      비서수당코드            //
                   '        LDR_ALWCD       ,                           ' + //      반장수당코드            //
                   '        FXMN_ALWCD      ,                           ' + //      정액수당코드            //
                   '        DNGR_ALWCD      ,                           ' + //      위험수당코드            //
                   '        DWOO_ALWCD      ,                           ' + //      대우수당코드            //
                   '        PRMT_ALWCD      ,                           ' + //      업무보조비코드          //
                   '        OTH1_ALWCD      ,                           ' + //      기타수당코드1           //
                   '        OTH2_ALWCD      ,                           ' + //      기타수당코드2           //
                   '        OTH3_ALWCD      ,                           ' + //      기타수당코드3           //
                   '        OTH4_ALWCD      ,                           ' + //      기타수당코드4           //
                   '        OTH5_ALWCD      ,                           ' + //      기타수당코드5           //
                   '        UNFEE_DEDCD     ,                           ' + //      노조회비코드            //
                   '        DON_DEDCD       ,                           ' + //      기숙사비코드            //
                   '        LFUND_DEDCD     ,                           ' + //      장기발전기금코드        //
                   '        ASCN_DEDCD      ,                           ' + //      협회비코드              //
                   '        HAMSU_DEDCD     ,                           ' + //      함수회비코드            //
                   '        PARKI_DEDCD     ,                           ' + //      주차요금코드            //
                   '        BNKLN_DEDCD     ,                           ' + //      은행대출금코드          //
                   '        TENI_DEDCD      ,                           ' + //      테니스회비코드          //
                   '        DOCT_DEDCD      ,                           ' + //      의국회비코드            //
                   '        IMMI_DEDCD      ,                           ' + //      내과임상공제코드        //
                   '        OTH1_DEDCD      ,                           ' + //      기타공제코드1           //
                   '        OTH2_DEDCD      ,                           ' + //      기타공제코드2           //
                   '        OTH3_DEDCD      ,                           ' + //      기타공제코드3           //
                   '        OTH4_DEDCD      ,                           ' + //      기타공제코드4           //
                   '        OTH5_DEDCD      ,                           ' + //      기타공제코드5           //
                   '        MIDDLE_CLS      ,                           ' + //      중학학자금구분          //
                   '        HIGH_CLS        ,                           ' + //      고교학자금구분          //
                   '        UNIV_FEE        ,                           ' + //      대학학자금              //
                   '        WK_ABS_CLS      ,                           ' + //      근태예비(의료보험등급)                //
                   '        RTRIM(LTRIM(WK_CUT_CLS)) as WK_CUT_CLS,     ' + //      근태감봉구분            //
                   '        WK_CUT_FDT      ,                           ' + //      근태감봉시작일자        //
                   '        WK_CUT_TDT      ,                           ' + //      근태감봉종료일자        //
                   '        RTRIM(LTRIM(WK_SIC_CLS)) as WK_SIC_CLS,     ' + //      근태병가구분            //
                   '        WK_SIC_FDT      ,                           ' + //      근태병가시작일자        //
                   '        WK_SIC_TDT      ,                           ' + //      근태병가종료일자        //
                   '        RTRIM(LTRIM(WK_SUS_CLS)) as WK_SUS_CLS,     ' + //      근태휴직구분            //
                   '        WK_SUS_FDT      ,                           ' + //      근태휴직시작일자        //
                   '        WK_SUS_TDT      ,                           ' + //      근태휴직종료일자        //
                   '        RTRIM(LTRIM(WK_EDU_CLS)) as WK_EDU_CLS,     ' + //      근태연수구분            //
                   '        WK_EDU_FDT      ,                           ' + //      근태연수시작일자        //
                   '        WK_EDU_TDT      ,                           ' + //      근태연수종료일자        //
                   '        RTRIM(LTRIM(WK_PA_CLS)) as WK_PA_CLS,       ' + //      근태파견구분            //
                   '        WK_PA_FDT       ,                           ' + //      근태파견시작일자        //
                   '        WK_PA_TDT       ,                           ' + //      근태파견종료일자        //
                   '        PA_PL_CLS       ,                           ' + //      파견지구분              //
                   '        RTRIM(LTRIM(WK_SSP_CLS)) as WK_SSP_CLS,     ' + //      근태정직구분            //
                   '        WK_SSP_FDT      ,                           ' + //      근태정직시작일자        //
                   '        WK_SSP_TDT      ,                           ' + //      근태정직종료일자        //
                   '        WK_OTH1         ,                           ' + //      근태기타근태코드1       //
                   '        WK_OTH1_FDT     ,                           ' + //      근태기타1시작일자       //
                   '        WK_OTH1_TDT     ,                           ' + //      근태기타1종료일자       //
                   '        WK_OTH2         ,                           ' + //      근태기타근태코드2       //
                   '        WK_OTH3         ,                           ' + //      근태기타근태코드3       //
                   '        OT_HOL_WK       ,                           ' + //      특근휴근일수            //
                   '        OT_HOL_TM       ,                           ' + //      특근휴근근무시간        //
                   '        OT_OVR_TM       ,                           ' + //      특근시간외근무시간      //
                   '        OT_NGT_TM       ,                           ' + //      특근야간근무시간        //
                   '        OT_NORMAL       ,                           ' + //      특근통상야근            //
                   '        OT_PTM_WTM      ,                           ' + //      특근시간제근무시간      //
                   '        OT_PTM_OTM      ,                           ' + //      특근시간제시간외시간    //
                   '        OT_TM1          ,                           ' + //      특근명절근무시간        //
                   '        OT_TM2          ,                           ' + //      특근시간제주휴일시간    //
                   '        OT_TM3          ,                           ' + //      특근기타시간3           //
                   '        OT_TM4          ,                           ' + //      특근기타시간4           //
                   '        ABS_DAYS        ,                           ' + //      결근일수                //
                   '        UNPAY_DAYS      ,                           ' + //      무급휴가일수            //
                   '        RETRO_DAYS      ,                           ' + //      무급휴가일수            //
                   '        D_LAZY_DAYS      ,                           ' + //      무급휴가일수            //
                   '        OTH_PY1         ,                           ' + //      기타지급1               //
                   '        OTH_PY2         ,                           ' + //      기타지급2               //
                   '        TEEN_FEE        ,                           ' + //      중고학자금              //
                   '        TEACH_NO        ,                           ' + //      교원공제번호            //
                   '        TEACH_NUM       ,                           ' + //      교원공제구좌수          //
                   '        TEACH_MN        ,                           ' + //      교원공제금              //
                   '        TEACH_LND       ,                           ' + //      교원공제대출금          //
                   '        NPEN_MONY       ,                           ' + //      국민연금                //
                   '        NPEN_GRCD       ,                           ' + //      국민연금등급코드        //
                   '        NPEN_DCSN       ,                           ' + //      국민연금결정액          //
                   '        OTH_D_MN1       ,                           ' + //      기타공제금액1           //
                   '        OTH_D_MN2       ,                           ' + //      기타공제금액2           //
                   '        DEPOSIT         ,                           ' + //      정산예치금              //
                   '        CAREINS_NO      ,                           ' + //      의료보험증번호          //
                   '        PY_BNK_CD1      ,                           ' + //      지급은행코드1           //
                   '        PY_BOOK_1       ,                           ' + //      급여이체통장번호1       //
                   '        PY_BNK_CD2      ,                           ' + //      지급은행코드2           //
                   '        PY_BOOK_2       ,                           ' + //      급여이체통장번호2       //
                   '        B_RATE          ,                           ' + //      상여지급율              //
                   '        RET_M_NY        ,                           ' + //      퇴직금중간정산일자      //
                   '        RET_DT          ,                           ' + //      퇴직일자                //
                   '        HAMSU_DED       ,                           ' + //      함춘회비                //
                   '        WOBO_MN                                     ' + //      퇴직일자                //
                   '  FROM  GBSALBCT                                    ' + //
                   ' WHERE  JOBTYPE1_CD  =''' + JOBTYPE1_CD + '''        ' +
//                   '   AND  COST_UNT_CD != ''BOH''                      ' + //
                   '   AND  ID  =  ISNULL(LTRIM(RTRIM( '''    + ID_CALC + ''')), ID ) ' + //
                   '   AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT  + ''' ) >= '''   + FWORK_DT + ''' ' + // 전전달 말일 이후 퇴사자
                   '   AND  IN_HOSPI_DT < ''' + FPAY_DT + '''  ' + // 이달 01일 전까지 입사한자
//// 지우시오!!
                   '   AND  LEN(ID) = 7                        ' + //
////

                   ' ORDER BY ID                               ';
           Sql.Add(sSql);
           Open;
       except
           on E: Exception do
           begin
               wADOQuery.Destroy;
               ShowMessage('cursor PAYMAS error' + #13#10 + '[' + E.Message + ']');
               Exit;
           end;
       end;
       First;
       while not Eof do
       begin
        //* 급여계산에 사용되는 변수를 모두지운다. */
           clear_all_variables();

           tsa_ID          := FieldByName('ID').AsString;          // * P 개인번호 * /
           tsa_JOBTYPE_CD  := FieldByName('JOBTYPE_CD').AsString;  //*      직종코드                */
           tsa_NM          := FieldByName('NM').AsString;          //*      성명                    */
           tsa_SSN         := FieldByName('SSN').AsString;         //*      주민등록번호            */
           tsa_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString; //*      직종구분                */
           tsa_POSRK_CD    := FieldByName('POSRK_CD').AsString;    //*      직급코드                */
           tsa_NEW_PYSTEP  := FieldByName('NEW_PYSTEP').AsString;  //*      최신호봉                */
           tsa_OLD_PYSTEP  := FieldByName('OLD_PYSTEP').AsString;  //*      구호봉                  */
           tsa_CU_DUTY_CD  := FieldByName('CU_DUTY_CD').AsString;  //*      현재직책코드            */
           tsa_COST_UNT_CD := FieldByName('COST_UNT_CD').AsString; //*      책임회계단위코드        */
           tsa_PYSTEP_DT   := FieldByName('PYSTEP_DT').AsString;   //*      현호봉승급기준일자      */
           tsa_IN_HOSPI_DT := FieldByName('IN_HOSPI_DT').AsString; //*      입사일자                */
           tem_IN_HOSPI_YM := FieldByName('IN_HOSPI_YM').AsString; //*      입사년월 YYYYMM         */
           tem_IN_HOSPI_YY := FieldByName('IN_HOSPI_YY').AsString; //*      입사년   YYYY           */
           tem_IN_HOSPI_MM := FieldByName('IN_HOSPI_MM').AsString; //*      입사월       MM         */
           tem_IN_HOSPI_DD := FieldByName('IN_HOSPI_DD').AsString; //*      입사 일자      DD       */
           tsa_ENTR_CLS_CD := FieldByName('ENTR_CLS_CD').AsString; //*      발령구분코드            */
           tsa_OLD_ID      := FieldByName('OLD_ID').AsString;      //*      이전개인번호            */
           tsa_RINSU_CP    := FieldByName('RINSU_CP').AsString;    //*      단체퇴직보험가입회사    */
           tsa_RINSU_NO    := FieldByName('RINSU_NO').AsString;    //*      단체퇴직보험가입번호    */
           tsa_RET_PEN_CP  := FieldByName('RET_PEN_CP').AsString;  //*      퇴직연금가입회사        */
           tsa_RET_PEN_NO  := FieldByName('RET_PEN_NO').AsString;  //*      퇴직연금가입번호        */
           tsa_PYBON_CLS   := FieldByName('PYBON_CLS').AsString;   //*      급상여처리구분          */
           tsa_OTH_CLS     := FieldByName('OTH_CLS').AsString;     //*      기타처리구분            */
           tsa_SPSE        := FieldByName('SPSE').AsString;        //*      배우자                  */
           tsa_DTAX_SPRT   := FieldByName('DTAX_SPRT').AsInteger;  //*      세공제부양가족          */
           tsa_SPRT        := FieldByName('SPRT').AsInteger;       //*      부양가족                */
           tsa_ROLD_SPRT   := FieldByName('ROLD_SPRT').AsInteger;  //*      경로부양                */
           tsa_CRIPPLE     := FieldByName('CRIPPLE').AsInteger;    //*      장애자                  */
           tsa_F_HUSEH     := FieldByName('F_HUSEH').AsString;     //*      여자세대주              */
           tsa_NO_HOUSE    := FieldByName('NO_HOUSE').AsString;    //*      무주택                  */
           tsa_DINCME_D    := FieldByName('DINCME_D').AsString;    //*      맞벌이공제구분          */
           tsa_SPARE_1     := FieldByName('SPARE_1').AsInteger;    //*      예비1                   */
           tsa_SPARE_2     := FieldByName('SPARE_2').AsInteger;    //*      예비2                   */
           tsa_DUTY_ALWCD  := FieldByName('DUTY_ALWCD').AsString;  //*      직책수당코드            */
           tsa_TECH_ALWCD  := FieldByName('TECH_ALWCD').AsString;  //*      기술수당코드            */
           tsa_JD_ALWCD    := FieldByName('JD_ALWCD').AsString;    //*      전담수당코드            */ // 2008-01-14
           tsa_MNTR_ALWCD  := FieldByName('MNTR_ALWCD').AsString;  //*      출납수당코드            */
           tsa_SPEC_ALWCD  := FieldByName('SPEC_ALWCD').AsString;  //*      별정수당코드            */
           tsa_SP_C_ALWCD  := FieldByName('SP_C_ALWCD').AsString;  //*      별정직책수당코드        */
           tsa_SP_P_ALWCD  := FieldByName('SP_P_ALWCD').AsString;  //*      별정업무보조수당코드    */
           tsa_SP_E_ALWCD  := FieldByName('SP_E_ALWCD').AsString;  //*      별정전문직수당코드      */
           tsa_AUDT_ALWCD  := FieldByName('AUDT_ALWCD').AsString;  //*      감사수당코드            */
           tsa_SEC_ALWCD   := FieldByName('SEC_ALWCD').AsString;   //*      비서수당코드            */
           tsa_LDR_ALWCD   := FieldByName('LDR_ALWCD').AsString;   //*      반장수당코드            */
           tsa_FXMN_ALWCD  := FieldByName('FXMN_ALWCD').AsString;  //*      정액수당코드            */
           tsa_DNGR_ALWCD  := FieldByName('DNGR_ALWCD').AsString;  //*      위험수당코드            */
           tsa_DWOO_ALWCD  := FieldByName('DWOO_ALWCD').AsString;  //*      대우수당코드            */
           tsa_PRMT_ALWCD  := FieldByName('PRMT_ALWCD').AsString;  //*      업무보조비코드          */
           tsa_OTH1_ALWCD  := FieldByName('OTH1_ALWCD').AsString;  //*      기타수당코드1           */
           tsa_OTH2_ALWCD  := FieldByName('OTH2_ALWCD').AsString;  //*      기타수당코드2           */
           tsa_OTH3_ALWCD  := FieldByName('OTH3_ALWCD').AsString;  //*      기타수당코드3           */
           tsa_OTH4_ALWCD  := FieldByName('OTH4_ALWCD').AsString;  //*      기타수당코드4           */
           tsa_OTH5_ALWCD  := FieldByName('OTH5_ALWCD').AsString;  //*      기타수당코드5           */
           tsa_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString; //*      노조회비코드            */
           tsa_DON_DEDCD   := FieldByName('DON_DEDCD').AsString;   //*      기숙사비코드            */
           tsa_LFUND_DEDCD := FieldByName('LFUND_DEDCD').AsString; //*      장기발전기금코드        */
           tsa_ASCN_DEDCD  := FieldByName('ASCN_DEDCD').AsString;  //*      협회비코드              */
           tsa_HAMSU_DEDCD := FieldByName('HAMSU_DEDCD').AsString; //*      함수회비코드            */
           tsa_HAMSU_DED   := FieldByName('HAMSU_DED').AsInteger;  //*      함수회비            */
           tsa_PARKI_DEDCD := FieldByName('PARKI_DEDCD').AsString; //*      주차요금코드            */
           tsa_BNKLN_DEDCD := FieldByName('BNKLN_DEDCD').AsString; //*      은행대출금코드          */
           tsa_TENI_DEDCD  := FieldByName('TENI_DEDCD').AsString;  //*      테니스회비코드          */
           tsa_DOCT_DEDCD  := FieldByName('DOCT_DEDCD').AsString;  //*      의국회비코드            */
           tsa_IMMI_DEDCD  := FieldByName('IMMI_DEDCD').AsString;  //*      내과임상공제코드        */
           tsa_OTH1_DEDCD  := FieldByName('OTH1_DEDCD').AsString;  //*      기타공제코드1           */
           tsa_OTH2_DEDCD  := FieldByName('OTH2_DEDCD').AsString;  //*      기타공제코드2           */
           tsa_OTH3_DEDCD  := FieldByName('OTH3_DEDCD').AsString;  //*      기타공제코드3           */
           tsa_OTH4_DEDCD  := FieldByName('OTH4_DEDCD').AsString;  //*      기타공제코드4           */
           tsa_OTH5_DEDCD  := FieldByName('OTH5_DEDCD').AsString;  //*      기타공제코드5           */
           tsa_MIDDLE_CLS  := FieldByName('MIDDLE_CLS').AsString;  //*      중학학자금구분          */
           tsa_HIGH_CLS    := FieldByName('HIGH_CLS').AsString;    //*      고교학자금구분          */
           tsa_UNIV_FEE    := FieldByName('UNIV_FEE').AsInteger;   //*      대학학자금              */
           tsa_WK_ABS_CLS  := FieldByName('WK_ABS_CLS').AsString;  //*      근태예비(의료보험등급)  */
           tsa_WK_CUT_CLS  := FieldByName('WK_CUT_CLS').AsString;  //*      근태감봉구분            */
           tsa_WK_CUT_FDT  := FieldByName('WK_CUT_FDT').AsString;  //*      근태감봉시작일자        */
           tsa_WK_CUT_TDT  := FieldByName('WK_CUT_TDT').AsString;  //*      근태감봉종료일자        */
           tsa_WK_SIC_CLS  := FieldByName('WK_SIC_CLS').AsString;  //*      근태병가구분            */
           tsa_WK_SIC_FDT  := FieldByName('WK_SIC_FDT').AsString;  //*      근태병가시작일자        */
           tsa_WK_SIC_TDT  := FieldByName('WK_SIC_TDT').AsString;  //*      근태병가종료일자        */
           tsa_WK_SUS_CLS  := FieldByName('WK_SUS_CLS').AsString;  //*      근태휴직구분            */
           tsa_WK_SUS_FDT  := FieldByName('WK_SUS_FDT').AsString;  //*      근태휴직시작일자        */
           tsa_WK_SUS_TDT  := FieldByName('WK_SUS_TDT').AsString;  //*      근태휴직종료일자        */
           tsa_WK_EDU_CLS  := FieldByName('WK_EDU_CLS').AsString;  //*      근태연수구분            */
           tsa_WK_EDU_FDT  := FieldByName('WK_EDU_FDT').AsString;  //*      근태연수시작일자        */
           tsa_WK_EDU_TDT  := FieldByName('WK_EDU_TDT').AsString;  //*      근태연수종료일자        */
           tsa_WK_PA_CLS   := FieldByName('WK_PA_CLS').AsString;   //*      근태파견구분            */
           tsa_WK_PA_FDT   := FieldByName('WK_PA_FDT').AsString;   //*      근태파견시작일자        */
           tsa_WK_PA_TDT   := FieldByName('WK_PA_TDT').AsString;   //*      근태파견종료일자        */
           tsa_PA_PL_CLS   := FieldByName('PA_PL_CLS').AsString;   //*      파견지구분              */
           tsa_WK_SSP_CLS  := FieldByName('WK_SSP_CLS').AsString;  //*      근태정직구분            */
           tsa_WK_SSP_FDT  := FieldByName('WK_SSP_FDT').AsString;  //*      근태정직시작일자        */
           tsa_WK_SSP_TDT  := FieldByName('WK_SSP_TDT').AsString;  //*      근태정직종료일자        */
           tsa_WK_OTH1     := FieldByName('WK_OTH1').AsString;     //*      근태기타근태코드1       */
           tsa_WK_OTH1_FDT := FieldByName('WK_OTH1_FDT').AsString; //*      근태기타1시작일자       */
           tsa_WK_OTH1_TDT := FieldByName('WK_OTH1_TDT').AsString; //*      근태기타1종료일자       */
           tsa_WK_OTH2     := FieldByName('WK_OTH2').AsString;     //*      근태기타근태코드2       */
           tsa_WK_OTH3     := FieldByName('WK_OTH3').AsString;     //*      근태기타근태코드3       */
           tsa_OT_HOL_WK   := FieldByName('OT_HOL_WK').AsInteger;  //*      특근휴근일수            */
           tsa_OT_HOL_TM   := FieldByName('OT_HOL_TM').AsInteger;  //*      특근휴근근무시간        */
           tsa_OT_OVR_TM   := FieldByName('OT_OVR_TM').AsInteger;  //*      특근시간외근무시간      */
           tsa_OT_NGT_TM   := FieldByName('OT_NGT_TM').AsInteger;  //*      특근야간근무시간        */
           tsa_OT_NORMAL   := FieldByName('OT_NORMAL').AsInteger;  //*      특근통상야근            */
           tsa_OT_PTM_WTM  := FieldByName('OT_PTM_WTM').AsInteger; //*      특근시간제근무시간      */
           tsa_OT_PTM_OTM  := FieldByName('OT_PTM_OTM').AsInteger; //*      특근시간제시간외시간    */
           tsa_OT_TM1      := FieldByName('OT_TM1').AsInteger;     //*      특근명절근무시간        */
           tsa_OT_TM2      := FieldByName('OT_TM2').AsInteger;     //*      특근시간제주휴일시간    */
           tsa_OT_TM3      := FieldByName('OT_TM3').AsInteger;     //*      특근기타시간3           */
           tsa_OT_TM4      := FieldByName('OT_TM4').AsInteger;     //*      특근기타시간4           */
           tsa_ABS_DAYS    := FieldByName('ABS_DAYS').AsInteger;   //*      결근일수                */
           tsa_UNPAY_DAYS  := FieldByName('UNPAY_DAYS').AsInteger;   //*      결근일수                */
           tsa_RETRO_DAYS  := FieldByName('RETRO_DAYS').AsInteger;   //*      결근일수                */
           tsa_D_LAZY_DAYS  := FieldByName('D_LAZY_DAYS').AsInteger;   //*      근태차감일수                */
           tsa_OTH_PY1     := FieldByName('OTH_PY1').AsInteger;    //*      기타지급1               */
           tsa_OTH_PY2     := FieldByName('OTH_PY2').AsInteger;    //*      기타지급2               */
           tsa_TEEN_FEE    := FieldByName('TEEN_FEE').AsInteger;   //*      중고학자금              */
           tsa_TEACH_NO    := FieldByName('TEACH_NO').AsString;    //*      교원공제번호            */
           tsa_TEACH_NUM   := FieldByName('TEACH_NUM').AsInteger;  //*      교원공제구좌수          */
           tsa_TEACH_MN    := FieldByName('TEACH_MN').AsInteger;   //*      교원공제금              */
           tsa_TEACH_LND   := FieldByName('TEACH_LND').AsInteger;  //*      교원공제대출금          */
           tsa_NPEN_MONY   := FieldByName('NPEN_MONY').AsInteger;  //*      국민연금                */
           tsa_NPEN_GRCD   := FieldByName('NPEN_GRCD').AsString;   //*      국민연금등급코드        */
           tsa_NPEN_DCSN   := FieldByName('NPEN_DCSN').AsInteger;  //*      국민연금결정액          */
           tsa_OTH_D_MN1   := FieldByName('OTH_D_MN1').AsInteger;  //*      기타공제금액1           */
           tsa_OTH_D_MN2   := FieldByName('OTH_D_MN2').AsInteger;  //*      기타공제금액2           */
           tsa_DEPOSIT     := FieldByName('DEPOSIT').AsInteger;    //*      정산예치금              */
           tsa_CAREINS_NO  := FieldByName('CAREINS_NO').AsString;  //*      의료보험증번호          */
           tsa_PY_BNK_CD1  := FieldByName('PY_BNK_CD1').AsString;  //*      지급은행코드1           */
           tsa_PY_BOOK_1   := FieldByName('PY_BOOK_1').AsString;   //*      급여이체통장번호1       */
           tsa_PY_BNK_CD2  := FieldByName('PY_BNK_CD2').AsString;  //*      지급은행코드2           */
           tsa_PY_BOOK_2   := FieldByName('PY_BOOK_2').AsString;   //*      급여이체통장번호2       */
           tsa_B_RATE      := FieldByName('B_RATE').AsFloat;       //*      상여지급율              */
           tsa_RET_M_NY    := FieldByName('RET_M_NY').AsString;    //*      퇴직금중간정산일자      */
           tsa_RET_DT      := FieldByName('RET_DT').AsString;      //*      퇴직일자                */
           tsa_WOBO_MN     := FieldByName('WOBO_MN').AsInteger;    //*      퇴직일자                */

           if IsTmp then
           begin
              tsa_RCV_AMT := fn_get_tmp_ActualResult(RCV_LIST, RCV_RCNT, tsa_ID);
           end;

        //* 마감처리가 되었는지 여부판단 */
           if (find_end_cls(tsa_ID) = TRUE) then
           begin
               Next;
               continue;
           end;

           //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
           if (i_CALC_CNT > 0) then
         //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
           begin
               clear_exist_personal_data();
           end;

           if (KITA1 = '1') or ((KITA1 <> '1') and (KITA2 = '2')) then
           begin
              calc_pay_in_all_ja();   //* 급여 지급항목 계산               */
              Proce_calc_kita_ja();   //  보험료 적용
           end;

           if KITA1 = '2' then
              fn_calc_bonus_ja();   // 상여금 계산

           if KITA1 = '3' then
              tmo_STVAC_BON := fn_get_stvac_bon1_ja(); // 여름 휴가비

           if KITA1 = '4' then
              tmo_TVAC_BON := fn_get_tvac_bon1_ja();   // 명절 휴가비

           //if KITA1 = 5 then   // 연말정산 결정세액

           //*    급여총액계산  */
           tmo_PY_T_SUM := tmo_PYMT_BON      + //*본봉                  PY01-AMT(02)*/
                           tmo_DUTY_ALW      + //*직책수당              PY01-AMT(03)*/
                           tmo_FAMLY_ALW     + //*가족수당              PY01-AMT(18)*/
                           tmo_OTH5_ALW      + // 장애인진료수당
                           tmo_OTHER_PY3     + // 봉급조정액
                           tmo_TEEN_FEE      + //*중고학자금            PY01-AMT(25)*/
                           tmo_UNIV_SPRT     + //*대학학비보조          PY01-AMT(26)*/
                           tmo_HOLI_ALW      + //*휴일근무수당          PY01-AMT(28)*/
                           tmo_OT_ALW        + //*시간외수당            PY01-AMT(29)*/
                           tmo_PTM_PTMPY     + //*시간제시간급          PY01-AMT(32)*/
                           tmo_PTM_OTPY      + //*시간제ＯＴ수당        PY01-AMT(33)*/
                           tmo_BNS           + //*상여금                PY01-AMT(34)*/
                           tmo_NOREST_ALW    + //*연월차수당            PY01-AMT(39)*/
                           tmo_TVAC_BON      + //*명절휴가비            PY01-AMT(81)*/
                           tmo_STVAC_BON     ; //*여름휴가비            PY01-AMT(81)*/

           // 비과세 산출...2009.03.12 추가...과거 자료는 그냥 0 인체로 남겨두기로 함....신정선 확인.
           tmo_EXEMPT := 0;
           MEMO1.Lines.Add('PY_T_SUM: ' + IntToStr(tmo_PY_T_SUM));
           if tmo_PY_T_SUM > 0 then
           begin
               if (fn_update_pay_ja() <> SUCCESS) then
              //*계산내역 저장. 실패값은 + 시킨다.*/
               begin
                   Inc(fail_cnt);
                   mListBox.Refresh;
               end;
           end;
           mListBox.Refresh;
           Application.ProcessMessages;
           Next;
       end; //* end of while- 모든 해당직원의 급여를 계산한다. */
   end;
   wADOQuery.Destroy;

   Result := fail_cnt;

end;

function gba_pay_calc06_proc_ja(var oerrmsg: string;
                                    ipay_dt: string;
                                    ipay_cd: string;
                                    ijobtype1_cd: string;
                                    ROW_CNT: Variant;
                                    ITEM_LIST: Variant;
                                    ikita1: string;
                                    ikita2: string;
                                    iid_wk: string;
                                    iListBox: TListBox;
                                    MEMO1: TMEMO=nil): Integer;
var
  i, count: Integer;
  wRc: Integer;
  fail_sum: Integer;
begin
   Result := 0;
   mListBox := iListBox;
   mListBox.Clear;
   i_CALC_CNT := 0;
   //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

   PAY_DT       := ipay_dt;          // 급여일자
   PAY_CD       := ipay_cd;          // 지급코드
   JOBTYPE1_CD  := ijobtype1_cd;     // 급여처리대상
   KITA1        := ikita1;           // 기타처리1
   KITA2        := ikita2;           // 기타처리2
   ID_WK        := iid_wk;           // 작성자

   //* 급여계산에 사용되는 변수를 모두 지운다 */
   clear_all_variables();

   // 급여작업/기준일, 근태기준일을 구한다.
   if (get_last_pay_working_day() = FAILURE) then
   begin
      Result := 99;
      oerrmsg := '급여작업/기준일, 근태기준일 구하기 오류입니다.';
      Exit;
   end;

   count := StrToInt(ROW_CNT);

   if (count > 0) then //*일부 급여계산**/
   begin
     // 개인번호 갯수 만큼 루프를 돌린다 */
      for i := 0 to count - 1 do
      begin
         ID_CALC := ''; //    개인번호 clear      */
         ID_CALC := Copy(ITEM_LIST[i], 1, 7); //작업할 개인번호*/
         Memo1.Lines.Add('=============================');
         Memo1.Lines.Add(Copy(ITEM_LIST[i], 1, 7));

       {*****************************************************************
       *  급여계산 MAIN 모듈                                             *
       *******************************************************************}
          i_CALC_CNT := count; //부분계산이면 i_CALC_CNT가 0보다 커진다.*/

          fail_sum := calc_month_pay_06_ja(MEMO1);
      end;
   end
   else //*전체 급여계산**/
   begin
      ID_CALC := ''; //    개인번호 clear      */

      if clear_exist_total_data() = 0 then
         exit;

      fail_sum := calc_month_pay_06_ja(MEMO1);
   end;

   result := g_error;
end;

{*----------------------------------------------------------------------------*
 *    급여계산                                                                *
 *----------------------------------------------------------------------------*}
function calc_month_pay_06_ja(MEMO1: TMEMO=nil): Integer;
const
  PAY_B_DT = '09';
var
  i_sum, fail_cnt: Integer;
  wADOQuery: TADOQuery;
  sSql: string;
  wRc: Integer;
begin
   Result   := 0;
   i_sum    := 0;
   fail_cnt := 0;

   i_sum := fn_get_workid_S(); // 급여대상자 선정
   if (i_sum = 0) then       // 급여계산 대상자가 없다면  */
   begin
       Exit;
   end;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
       try
           Sql.Clear;
        {*-----------------------------------------------------------------------
            급여기본정보 TABLE을 읽는다.
        -------------------------------------------------------------------------*}
           sSql := 'SELECT  /*+ rule */                                ' + //
                   '        ID              ,                           ' + //P     개인번호                //
                   '        JOBTYPE_CD      ,                           ' + //      직종코드                //
                   '        NM              ,                           ' + //      성명                    //
                   '        SSN             ,                           ' + //      주민등록번호            //
                   '        JOBTYPE1_CD     ,                           ' + //      직종구분                //
                   '        POSRK_CD        ,                           ' + //      직급코드                //
                   '        NEW_PYSTEP      ,                           ' + //      최신호봉                //
                   '        OLD_PYSTEP      ,                           ' + //      구호봉                  //
                   '        CU_DUTY_CD      ,                           ' + //      현재직책코드            //
                   '        COST_UNT_CD     ,                           ' + //      책임회계단위코드        //
                   '        PYSTEP_DT       ,                           ' + //      현호봉승급기준일자      //
                   '        IN_HOSPI_DT     ,                           ' + //      입사일자                //
                   '        SUBSTRING(IN_HOSPI_DT,1,6) as IN_HOSPI_YM , ' + //      입사년월  YYYYMM   //
                   '        SUBSTRING(IN_HOSPI_DT,1,4) as IN_HOSPI_YY , ' + //      입사년    YYYY     //
                   '        SUBSTRING(IN_HOSPI_DT,5,2) as IN_HOSPI_MM , ' + //      입사월        MM   //
                   '        SUBSTRING(IN_HOSPI_DT,7,2) as IN_HOSPI_DD , ' + //      입사일자        DD //
                   '        ENTR_CLS_CD     ,                           ' + //      발령구분코드            //
                   '        OLD_ID          ,                           ' + //      이전개인번호            //
                   '        RINSU_CP        ,                           ' + //      단체퇴직보험가입회사    //
                   '        RINSU_NO        ,                           ' + //      단체퇴직보험가입번호    //
                   '        RET_PEN_CP      ,                           ' + //      퇴직연금가입회사        //
                   '        RET_PEN_NO      ,                           ' + //      퇴직연금가입번호        //
                   '        PYBON_CLS       ,                           ' + //      급상여처리구분          //
                   '        OTH_CLS         ,                           ' + //      기타처리구분            //
                   '        SPSE            ,                           ' + //      배우자                  //
                   '        DTAX_SPRT       ,                           ' + //      세공제부양가족          //
                   '        SPRT            ,                           ' + //      부양가족                //
                   '        ROLD_SPRT       ,                           ' + //      경로부양                //
                   '        CRIPPLE         ,                           ' + //      장애자                  //
                   '        F_HUSEH         ,                           ' + //      여자세대주              //
                   '        NO_HOUSE        ,                           ' + //      무주택                  //
                   '        DINCME_D        ,                           ' + //      맞벌이공제구분          //
                   '        SPARE_1         ,                           ' + //      예비1                   //
                   '        SPARE_2         ,                           ' + //      예비2                   //
                   '        DUTY_ALWCD      ,                           ' + //      직책수당코드            //
                   '        TECH_ALWCD      ,                           ' + //      기술수당코드            //
                   '        JD_ALWCD        ,                           ' + //      전담수당코드            // 2008-01-14
                   '        MNTR_ALWCD      ,                           ' + //      출납수당코드            //
                   '        SPEC_ALWCD      ,                           ' + //      별정수당코드            //
                   '        SP_C_ALWCD      ,                           ' + //      별정직책수당코드        //
                   '        SP_P_ALWCD      ,                           ' + //      별정업무보조수당코드    //
                   '        SP_E_ALWCD      ,                           ' + //      별정전문직수당코드      //
                   '        AUDT_ALWCD      ,                           ' + //      감사수당코드            //
                   '        SEC_ALWCD       ,                           ' + //      비서수당코드            //
                   '        LDR_ALWCD       ,                           ' + //      반장수당코드            //
                   '        FXMN_ALWCD      ,                           ' + //      정액수당코드            //
                   '        DNGR_ALWCD      ,                           ' + //      위험수당코드            //
                   '        DWOO_ALWCD      ,                           ' + //      대우수당코드            //
                   '        PRMT_ALWCD      ,                           ' + //      업무보조비코드          //
                   '        OTH1_ALWCD      ,                           ' + //      기타수당코드1           //
                   '        OTH2_ALWCD      ,                           ' + //      기타수당코드2           //
                   '        OTH3_ALWCD      ,                           ' + //      기타수당코드3           //
                   '        OTH4_ALWCD      ,                           ' + //      기타수당코드4           //
                   '        OTH5_ALWCD      ,                           ' + //      기타수당코드5           //
                   '        UNFEE_DEDCD     ,                           ' + //      노조회비코드            //
                   '        DON_DEDCD       ,                           ' + //      기숙사비코드            //
                   '        LFUND_DEDCD     ,                           ' + //      장기발전기금코드        //
                   '        ASCN_DEDCD      ,                           ' + //      협회비코드              //
                   '        HAMSU_DEDCD     ,                           ' + //      함수회비코드            //
                   '        PARKI_DEDCD     ,                           ' + //      주차요금코드            //
                   '        BNKLN_DEDCD     ,                           ' + //      은행대출금코드          //
                   '        TENI_DEDCD      ,                           ' + //      테니스회비코드          //
                   '        DOCT_DEDCD      ,                           ' + //      의국회비코드            //
                   '        IMMI_DEDCD      ,                           ' + //      내과임상공제코드        //
                   '        OTH1_DEDCD      ,                           ' + //      기타공제코드1           //
                   '        OTH2_DEDCD      ,                           ' + //      기타공제코드2           //
                   '        OTH3_DEDCD      ,                           ' + //      기타공제코드3           //
                   '        OTH4_DEDCD      ,                           ' + //      기타공제코드4           //
                   '        OTH5_DEDCD      ,                           ' + //      기타공제코드5           //
                   '        MIDDLE_CLS      ,                           ' + //      중학학자금구분          //
                   '        HIGH_CLS        ,                           ' + //      고교학자금구분          //
                   '        UNIV_FEE        ,                           ' + //      대학학자금              //
                   '        WK_ABS_CLS      ,                           ' + //      근태예비(의료보험등급)                //
                   '        RTRIM(LTRIM(WK_CUT_CLS)) as WK_CUT_CLS,     ' + //      근태감봉구분            //
                   '        WK_CUT_FDT      ,                           ' + //      근태감봉시작일자        //
                   '        WK_CUT_TDT      ,                           ' + //      근태감봉종료일자        //
                   '        RTRIM(LTRIM(WK_SIC_CLS)) as WK_SIC_CLS,     ' + //      근태병가구분            //
                   '        WK_SIC_FDT      ,                           ' + //      근태병가시작일자        //
                   '        WK_SIC_TDT      ,                           ' + //      근태병가종료일자        //
                   '        RTRIM(LTRIM(WK_SUS_CLS)) as WK_SUS_CLS,     ' + //      근태휴직구분            //
                   '        WK_SUS_FDT      ,                           ' + //      근태휴직시작일자        //
                   '        WK_SUS_TDT      ,                           ' + //      근태휴직종료일자        //
                   '        RTRIM(LTRIM(WK_EDU_CLS)) as WK_EDU_CLS,     ' + //      근태연수구분            //
                   '        WK_EDU_FDT      ,                           ' + //      근태연수시작일자        //
                   '        WK_EDU_TDT      ,                           ' + //      근태연수종료일자        //
                   '        RTRIM(LTRIM(WK_PA_CLS)) as WK_PA_CLS,       ' + //      근태파견구분            //
                   '        WK_PA_FDT       ,                           ' + //      근태파견시작일자        //
                   '        WK_PA_TDT       ,                           ' + //      근태파견종료일자        //
                   '        PA_PL_CLS       ,                           ' + //      파견지구분              //
                   '        RTRIM(LTRIM(WK_SSP_CLS)) as WK_SSP_CLS,     ' + //      근태정직구분            //
                   '        WK_SSP_FDT      ,                           ' + //      근태정직시작일자        //
                   '        WK_SSP_TDT      ,                           ' + //      근태정직종료일자        //
                   '        WK_OTH1         ,                           ' + //      근태기타근태코드1       //
                   '        WK_OTH1_FDT     ,                           ' + //      근태기타1시작일자       //
                   '        WK_OTH1_TDT     ,                           ' + //      근태기타1종료일자       //
                   '        WK_OTH2         ,                           ' + //      근태기타근태코드2       //
                   '        WK_OTH3         ,                           ' + //      근태기타근태코드3       //
                   '        OT_HOL_WK       ,                           ' + //      특근휴근일수            //
                   '        OT_HOL_TM       ,                           ' + //      특근휴근근무시간        //
                   '        OT_OVR_TM       ,                           ' + //      특근시간외근무시간      //
                   '        OT_NGT_TM       ,                           ' + //      특근야간근무시간        //
                   '        OT_NORMAL       ,                           ' + //      특근통상야근            //
                   '        OT_PTM_WTM      ,                           ' + //      특근시간제근무시간      //
                   '        OT_PTM_OTM      ,                           ' + //      특근시간제시간외시간    //
                   '        OT_TM1          ,                           ' + //      특근명절근무시간        //
                   '        OT_TM2          ,                           ' + //      특근시간제주휴일시간    //
                   '        OT_TM3          ,                           ' + //      특근기타시간3           //
                   '        OT_TM4          ,                           ' + //      특근기타시간4           //
                   '        ABS_DAYS        ,                           ' + //      결근일수                //
                   '        UNPAY_DAYS      ,                           ' + //      무급휴가일수            //
                   '        RETRO_DAYS      ,                           ' + //      무급휴가일수            //
                   '        D_LAZY_DAYS     ,                           ' + //      무급휴가일수            //
                   '        OTH_PY1         ,                           ' + //      기타지급1               //
                   '        OTH_PY2         ,                           ' + //      기타지급2               //
                   '        TEEN_FEE        ,                           ' + //      중고학자금              //
                   '        TEACH_NO        ,                           ' + //      교원공제번호            //
                   '        TEACH_NUM       ,                           ' + //      교원공제구좌수          //
                   '        TEACH_MN        ,                           ' + //      교원공제금              //
                   '        TEACH_LND       ,                           ' + //      교원공제대출금          //
                   '        NPEN_MONY       ,                           ' + //      국민연금                //
                   '        NPEN_GRCD       ,                           ' + //      국민연금등급코드        //
                   '        NPEN_DCSN       ,                           ' + //      국민연금결정액          //
                   '        OTH_D_MN1       ,                           ' + //      기타공제금액1           //
                   '        OTH_D_MN2       ,                           ' + //      기타공제금액2           //
                   '        DEPOSIT         ,                           ' + //      정산예치금              //
                   '        CAREINS_NO      ,                           ' + //      의료보험증번호          //
                   '        PY_BNK_CD1      ,                           ' + //      지급은행코드1           //
                   '        PY_BOOK_1       ,                           ' + //      급여이체통장번호1       //
                   '        PY_BNK_CD2      ,                           ' + //      지급은행코드2           //
                   '        PY_BOOK_2       ,                           ' + //      급여이체통장번호2       //
                   '        B_RATE          ,                           ' + //      상여지급율              //
                   '        RET_M_NY        ,                           ' + //      퇴직금중간정산일자      //
                   '        RET_DT          ,                           ' + //      퇴직일자                //
                   '        HAMSU_DED       ,                           ' + //      함춘회비                //
                   '        WOBO_MN                                     ' + //      퇴직일자                //
                   '  FROM  GBSALBCT                                    ' + //
                   ' WHERE  JOBTYPE1_CD  =''' + JOBTYPE1_CD + '''        ' +
//                   '   AND  COST_UNT_CD != ''BOH''                      ' + //
                   '   AND  ID  =  ISNULL(LTRIM(RTRIM( '''    + ID_CALC + ''')), ID ) ' + //
                   '   AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT  + ''' ) >= '''   + FWORK_DT + ''' ' + // 전전달 말일 이후 퇴사자
                   '   AND  IN_HOSPI_DT < ''' + FPAY_DT + '''  ' + // 이달 01일 전까지 입사한자
//// 지우시오!!
                   '   AND  LEN(ID) = 7                        ' + //
////

                   ' ORDER BY ID                               ';
           Sql.Add(sSql);
           Open;
       except
           on E: Exception do
           begin
               wADOQuery.Destroy;
               ShowMessage('cursor PAYMAS error' + #13#10 + '[' + E.Message + ']');
               Exit;
           end;
       end;
       First;
       while not Eof do
       begin
        //* 급여계산에 사용되는 변수를 모두지운다. */
           clear_all_variables();

           tsa_ID          := FieldByName('ID').AsString;          // * P 개인번호 * /
           tsa_JOBTYPE_CD  := FieldByName('JOBTYPE_CD').AsString;  //*      직종코드                */
           tsa_NM          := FieldByName('NM').AsString;          //*      성명                    */
           tsa_SSN         := FieldByName('SSN').AsString;         //*      주민등록번호            */
           tsa_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString; //*      직종구분                */
           tsa_POSRK_CD    := FieldByName('POSRK_CD').AsString;    //*      직급코드                */
           tsa_NEW_PYSTEP  := FieldByName('NEW_PYSTEP').AsString;  //*      최신호봉                */
           tsa_OLD_PYSTEP  := FieldByName('OLD_PYSTEP').AsString;  //*      구호봉                  */
           tsa_CU_DUTY_CD  := FieldByName('CU_DUTY_CD').AsString;  //*      현재직책코드            */
           tsa_COST_UNT_CD := FieldByName('COST_UNT_CD').AsString; //*      책임회계단위코드        */
           tsa_PYSTEP_DT   := FieldByName('PYSTEP_DT').AsString;   //*      현호봉승급기준일자      */
           tsa_IN_HOSPI_DT := FieldByName('IN_HOSPI_DT').AsString; //*      입사일자                */
           tem_IN_HOSPI_YM := FieldByName('IN_HOSPI_YM').AsString; //*      입사년월 YYYYMM         */
           tem_IN_HOSPI_YY := FieldByName('IN_HOSPI_YY').AsString; //*      입사년   YYYY           */
           tem_IN_HOSPI_MM := FieldByName('IN_HOSPI_MM').AsString; //*      입사월       MM         */
           tem_IN_HOSPI_DD := FieldByName('IN_HOSPI_DD').AsString; //*      입사 일자      DD       */
           tsa_ENTR_CLS_CD := FieldByName('ENTR_CLS_CD').AsString; //*      발령구분코드            */
           tsa_OLD_ID      := FieldByName('OLD_ID').AsString;      //*      이전개인번호            */
           tsa_RINSU_CP    := FieldByName('RINSU_CP').AsString;    //*      단체퇴직보험가입회사    */
           tsa_RINSU_NO    := FieldByName('RINSU_NO').AsString;    //*      단체퇴직보험가입번호    */
           tsa_RET_PEN_CP  := FieldByName('RET_PEN_CP').AsString;  //*      퇴직연금가입회사        */
           tsa_RET_PEN_NO  := FieldByName('RET_PEN_NO').AsString;  //*      퇴직연금가입번호        */
           tsa_PYBON_CLS   := FieldByName('PYBON_CLS').AsString;   //*      급상여처리구분          */
           tsa_OTH_CLS     := FieldByName('OTH_CLS').AsString;     //*      기타처리구분            */
           tsa_SPSE        := FieldByName('SPSE').AsString;        //*      배우자                  */
           tsa_DTAX_SPRT   := FieldByName('DTAX_SPRT').AsInteger;  //*      세공제부양가족          */
           tsa_SPRT        := FieldByName('SPRT').AsInteger;       //*      부양가족                */
           tsa_ROLD_SPRT   := FieldByName('ROLD_SPRT').AsInteger;  //*      경로부양                */
           tsa_CRIPPLE     := FieldByName('CRIPPLE').AsInteger;    //*      장애자                  */
           tsa_F_HUSEH     := FieldByName('F_HUSEH').AsString;     //*      여자세대주              */
           tsa_NO_HOUSE    := FieldByName('NO_HOUSE').AsString;    //*      무주택                  */
           tsa_DINCME_D    := FieldByName('DINCME_D').AsString;    //*      맞벌이공제구분          */
           tsa_SPARE_1     := FieldByName('SPARE_1').AsInteger;    //*      예비1                   */
           tsa_SPARE_2     := FieldByName('SPARE_2').AsInteger;    //*      예비2                   */
           tsa_DUTY_ALWCD  := FieldByName('DUTY_ALWCD').AsString;  //*      직책수당코드            */
           tsa_TECH_ALWCD  := FieldByName('TECH_ALWCD').AsString;  //*      기술수당코드            */
           tsa_JD_ALWCD    := FieldByName('JD_ALWCD').AsString;    //*      전담수당코드            */ // 2008-01-14
           tsa_MNTR_ALWCD  := FieldByName('MNTR_ALWCD').AsString;  //*      출납수당코드            */
           tsa_SPEC_ALWCD  := FieldByName('SPEC_ALWCD').AsString;  //*      별정수당코드            */
           tsa_SP_C_ALWCD  := FieldByName('SP_C_ALWCD').AsString;  //*      별정직책수당코드        */
           tsa_SP_P_ALWCD  := FieldByName('SP_P_ALWCD').AsString;  //*      별정업무보조수당코드    */
           tsa_SP_E_ALWCD  := FieldByName('SP_E_ALWCD').AsString;  //*      별정전문직수당코드      */
           tsa_AUDT_ALWCD  := FieldByName('AUDT_ALWCD').AsString;  //*      감사수당코드            */
           tsa_SEC_ALWCD   := FieldByName('SEC_ALWCD').AsString;   //*      비서수당코드            */
           tsa_LDR_ALWCD   := FieldByName('LDR_ALWCD').AsString;   //*      반장수당코드            */
           tsa_FXMN_ALWCD  := FieldByName('FXMN_ALWCD').AsString;  //*      정액수당코드            */
           tsa_DNGR_ALWCD  := FieldByName('DNGR_ALWCD').AsString;  //*      위험수당코드            */
           tsa_DWOO_ALWCD  := FieldByName('DWOO_ALWCD').AsString;  //*      대우수당코드            */
           tsa_PRMT_ALWCD  := FieldByName('PRMT_ALWCD').AsString;  //*      업무보조비코드          */
           tsa_OTH1_ALWCD  := FieldByName('OTH1_ALWCD').AsString;  //*      기타수당코드1           */
           tsa_OTH2_ALWCD  := FieldByName('OTH2_ALWCD').AsString;  //*      기타수당코드2           */
           tsa_OTH3_ALWCD  := FieldByName('OTH3_ALWCD').AsString;  //*      기타수당코드3           */
           tsa_OTH4_ALWCD  := FieldByName('OTH4_ALWCD').AsString;  //*      기타수당코드4           */
           tsa_OTH5_ALWCD  := FieldByName('OTH5_ALWCD').AsString;  //*      기타수당코드5           */
           tsa_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString; //*      노조회비코드            */
           tsa_DON_DEDCD   := FieldByName('DON_DEDCD').AsString;   //*      기숙사비코드            */
           tsa_LFUND_DEDCD := FieldByName('LFUND_DEDCD').AsString; //*      장기발전기금코드        */
           tsa_ASCN_DEDCD  := FieldByName('ASCN_DEDCD').AsString;  //*      협회비코드              */
           tsa_HAMSU_DEDCD := FieldByName('HAMSU_DEDCD').AsString; //*      함수회비코드            */
           tsa_HAMSU_DED   := FieldByName('HAMSU_DED').AsInteger;  //*      함수회비            */
           tsa_PARKI_DEDCD := FieldByName('PARKI_DEDCD').AsString; //*      주차요금코드            */
           tsa_BNKLN_DEDCD := FieldByName('BNKLN_DEDCD').AsString; //*      은행대출금코드          */
           tsa_TENI_DEDCD  := FieldByName('TENI_DEDCD').AsString;  //*      테니스회비코드          */
           tsa_DOCT_DEDCD  := FieldByName('DOCT_DEDCD').AsString;  //*      의국회비코드            */
           tsa_IMMI_DEDCD  := FieldByName('IMMI_DEDCD').AsString;  //*      내과임상공제코드        */
           tsa_OTH1_DEDCD  := FieldByName('OTH1_DEDCD').AsString;  //*      기타공제코드1           */
           tsa_OTH2_DEDCD  := FieldByName('OTH2_DEDCD').AsString;  //*      기타공제코드2           */
           tsa_OTH3_DEDCD  := FieldByName('OTH3_DEDCD').AsString;  //*      기타공제코드3           */
           tsa_OTH4_DEDCD  := FieldByName('OTH4_DEDCD').AsString;  //*      기타공제코드4           */
           tsa_OTH5_DEDCD  := FieldByName('OTH5_DEDCD').AsString;  //*      기타공제코드5           */
           tsa_MIDDLE_CLS  := FieldByName('MIDDLE_CLS').AsString;  //*      중학학자금구분          */
           tsa_HIGH_CLS    := FieldByName('HIGH_CLS').AsString;    //*      고교학자금구분          */
           tsa_UNIV_FEE    := FieldByName('UNIV_FEE').AsInteger;   //*      대학학자금              */
           tsa_WK_ABS_CLS  := FieldByName('WK_ABS_CLS').AsString;  //*      근태예비(의료보험등급)  */
           tsa_WK_CUT_CLS  := FieldByName('WK_CUT_CLS').AsString;  //*      근태감봉구분            */
           tsa_WK_CUT_FDT  := FieldByName('WK_CUT_FDT').AsString;  //*      근태감봉시작일자        */
           tsa_WK_CUT_TDT  := FieldByName('WK_CUT_TDT').AsString;  //*      근태감봉종료일자        */
           tsa_WK_SIC_CLS  := FieldByName('WK_SIC_CLS').AsString;  //*      근태병가구분            */
           tsa_WK_SIC_FDT  := FieldByName('WK_SIC_FDT').AsString;  //*      근태병가시작일자        */
           tsa_WK_SIC_TDT  := FieldByName('WK_SIC_TDT').AsString;  //*      근태병가종료일자        */
           tsa_WK_SUS_CLS  := FieldByName('WK_SUS_CLS').AsString;  //*      근태휴직구분            */
           tsa_WK_SUS_FDT  := FieldByName('WK_SUS_FDT').AsString;  //*      근태휴직시작일자        */
           tsa_WK_SUS_TDT  := FieldByName('WK_SUS_TDT').AsString;  //*      근태휴직종료일자        */
           tsa_WK_EDU_CLS  := FieldByName('WK_EDU_CLS').AsString;  //*      근태연수구분            */
           tsa_WK_EDU_FDT  := FieldByName('WK_EDU_FDT').AsString;  //*      근태연수시작일자        */
           tsa_WK_EDU_TDT  := FieldByName('WK_EDU_TDT').AsString;  //*      근태연수종료일자        */
           tsa_WK_PA_CLS   := FieldByName('WK_PA_CLS').AsString;   //*      근태파견구분            */
           tsa_WK_PA_FDT   := FieldByName('WK_PA_FDT').AsString;   //*      근태파견시작일자        */
           tsa_WK_PA_TDT   := FieldByName('WK_PA_TDT').AsString;   //*      근태파견종료일자        */
           tsa_PA_PL_CLS   := FieldByName('PA_PL_CLS').AsString;   //*      파견지구분              */
           tsa_WK_SSP_CLS  := FieldByName('WK_SSP_CLS').AsString;  //*      근태정직구분            */
           tsa_WK_SSP_FDT  := FieldByName('WK_SSP_FDT').AsString;  //*      근태정직시작일자        */
           tsa_WK_SSP_TDT  := FieldByName('WK_SSP_TDT').AsString;  //*      근태정직종료일자        */
           tsa_WK_OTH1     := FieldByName('WK_OTH1').AsString;     //*      근태기타근태코드1       */
           tsa_WK_OTH1_FDT := FieldByName('WK_OTH1_FDT').AsString; //*      근태기타1시작일자       */
           tsa_WK_OTH1_TDT := FieldByName('WK_OTH1_TDT').AsString; //*      근태기타1종료일자       */
           tsa_WK_OTH2     := FieldByName('WK_OTH2').AsString;     //*      근태기타근태코드2       */
           tsa_WK_OTH3     := FieldByName('WK_OTH3').AsString;     //*      근태기타근태코드3       */
           tsa_OT_HOL_WK   := FieldByName('OT_HOL_WK').AsInteger;  //*      특근휴근일수            */
           tsa_OT_HOL_TM   := FieldByName('OT_HOL_TM').AsInteger;  //*      특근휴근근무시간        */
           tsa_OT_OVR_TM   := FieldByName('OT_OVR_TM').AsInteger;  //*      특근시간외근무시간      */
           tsa_OT_NGT_TM   := FieldByName('OT_NGT_TM').AsInteger;  //*      특근야간근무시간        */
           tsa_OT_NORMAL   := FieldByName('OT_NORMAL').AsInteger;  //*      특근통상야근            */
           tsa_OT_PTM_WTM  := FieldByName('OT_PTM_WTM').AsInteger; //*      특근시간제근무시간      */
           tsa_OT_PTM_OTM  := FieldByName('OT_PTM_OTM').AsInteger; //*      특근시간제시간외시간    */
           tsa_OT_TM1      := FieldByName('OT_TM1').AsInteger;     //*      특근명절근무시간        */
           tsa_OT_TM2      := FieldByName('OT_TM2').AsInteger;     //*      특근시간제주휴일시간    */
           tsa_OT_TM3      := FieldByName('OT_TM3').AsInteger;     //*      특근기타시간3           */
           tsa_OT_TM4      := FieldByName('OT_TM4').AsInteger;     //*      특근기타시간4           */
           tsa_ABS_DAYS    := FieldByName('ABS_DAYS').AsInteger;   //*      결근일수                */
           tsa_UNPAY_DAYS  := FieldByName('UNPAY_DAYS').AsInteger;   //*      결근일수                */
           tsa_RETRO_DAYS  := FieldByName('RETRO_DAYS').AsInteger;   //*      결근일수                */
           tsa_D_LAZY_DAYS  := FieldByName('D_LAZY_DAYS').AsInteger;   //*      결근일수                */
           tsa_OTH_PY1     := FieldByName('OTH_PY1').AsInteger;    //*      기타지급1               */
           tsa_OTH_PY2     := FieldByName('OTH_PY2').AsInteger;    //*      기타지급2               */
           tsa_TEEN_FEE    := FieldByName('TEEN_FEE').AsInteger;   //*      중고학자금              */
           tsa_TEACH_NO    := FieldByName('TEACH_NO').AsString;    //*      교원공제번호            */
           tsa_TEACH_NUM   := FieldByName('TEACH_NUM').AsInteger;  //*      교원공제구좌수          */
           tsa_TEACH_MN    := FieldByName('TEACH_MN').AsInteger;   //*      교원공제금              */
           tsa_TEACH_LND   := FieldByName('TEACH_LND').AsInteger;  //*      교원공제대출금          */
           tsa_NPEN_MONY   := FieldByName('NPEN_MONY').AsInteger;  //*      국민연금                */
           tsa_NPEN_GRCD   := FieldByName('NPEN_GRCD').AsString;   //*      국민연금등급코드        */
           tsa_NPEN_DCSN   := FieldByName('NPEN_DCSN').AsInteger;  //*      국민연금결정액          */
           tsa_OTH_D_MN1   := FieldByName('OTH_D_MN1').AsInteger;  //*      기타공제금액1           */
           tsa_OTH_D_MN2   := FieldByName('OTH_D_MN2').AsInteger;  //*      기타공제금액2           */
           tsa_DEPOSIT     := FieldByName('DEPOSIT').AsInteger;    //*      정산예치금              */
           tsa_CAREINS_NO  := FieldByName('CAREINS_NO').AsString;  //*      의료보험증번호          */
           tsa_PY_BNK_CD1  := FieldByName('PY_BNK_CD1').AsString;  //*      지급은행코드1           */
           tsa_PY_BOOK_1   := FieldByName('PY_BOOK_1').AsString;   //*      급여이체통장번호1       */
           tsa_PY_BNK_CD2  := FieldByName('PY_BNK_CD2').AsString;  //*      지급은행코드2           */
           tsa_PY_BOOK_2   := FieldByName('PY_BOOK_2').AsString;   //*      급여이체통장번호2       */
           tsa_B_RATE      := FieldByName('B_RATE').AsFloat;       //*      상여지급율              */
           tsa_RET_M_NY    := FieldByName('RET_M_NY').AsString;    //*      퇴직금중간정산일자      */
           tsa_RET_DT      := FieldByName('RET_DT').AsString;      //*      퇴직일자                */
           tsa_WOBO_MN     := FieldByName('WOBO_MN').AsInteger;    //*      퇴직일자                */

        //* 마감처리가 되었는지 여부판단 */
           if (find_end_cls(tsa_ID) = TRUE) then
           begin
               Next;
               continue;
           end;

           //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
           if (i_CALC_CNT > 0) then
         //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
           begin
               clear_exist_personal_data();
           end;

           if (KITA1 = '1') or ((KITA1 <> '1') and (KITA2 = '2')) then
           begin
              calc_pay_in_all_ja();   //* 급여 지급항목 계산               */
              Proce_calc_kita_ja();   //  보험료 적용
           end;

           if KITA1 = '2' then
              fn_calc_bonus_ja();   // 상여금 계산

           if KITA1 = '3' then
              tmo_STVAC_BON := fn_get_stvac_bon1_ja(); // 여름 휴가비

           if KITA1 = '4' then
              tmo_TVAC_BON := fn_get_tvac_bon1_ja();   // 명절 휴가비

           //if KITA1 = 5 then   // 연말정산 결정세액

           if KITA2 = '4' then   // 선택적복지
              tmo_WFARE_ALW := fn_get_wfare_alw()
           else begin
              tmo_WFARE_ALW := 0;
              tmo_OTH_WFARE := 0;
           end;


           //*    급여총액계산  */
           tmo_PY_T_SUM := tmo_PYMT_BON      + //*본봉                  PY01-AMT(02)*/
                           tmo_DUTY_ALW      + //*직책수당              PY01-AMT(03)*/
                           tmo_FAMLY_ALW     + //*가족수당              PY01-AMT(18)*/
                           tmo_OTH5_ALW      + // 장애인진료수당
                           tmo_TEEN_FEE      + //*중고학자금            PY01-AMT(25)*/
                           tmo_UNIV_SPRT     + //*대학학비보조          PY01-AMT(26)*/
                           tmo_HOLI_ALW      + //*휴일근무수당          PY01-AMT(28)*/
                           tmo_OT_ALW        + //*시간외수당            PY01-AMT(29)*/
                           tmo_PTM_PTMPY     + //*시간제시간급          PY01-AMT(32)*/
                           tmo_PTM_OTPY      + //*시간제ＯＴ수당        PY01-AMT(33)*/
                           tmo_BNS           + //*상여금                PY01-AMT(34)*/
                           tmo_NOREST_ALW    + //*연월차수당            PY01-AMT(39)*/
                           tmo_TVAC_BON      + //*명절휴가비            PY01-AMT(81)*/
                           tmo_STVAC_BON     + //*여름휴가비            PY01-AMT(81)*/
                           tmo_WFARE_ALW     ; //*선택적복지 (이미 지급된 내역이므로 나중에 차감함).

           // 비과세 산출...2009.03.12 추가...과거 자료는 그냥 0 인체로 남겨두기로 함....신정선 확인.
           tmo_EXEMPT := 0;
           MEMO1.Lines.Add('PY_T_SUM: ' + IntToStr(tmo_PY_T_SUM));
           if tmo_PY_T_SUM > 0 then
           begin
               if (fn_update_pay_ja() <> SUCCESS) then
              //*계산내역 저장. 실패값은 + 시킨다.*/
               begin
                   Inc(fail_cnt);
                   mListBox.Refresh;
               end;
           end;
           mListBox.Refresh;
           Application.ProcessMessages;
           Next;
       end; //* end of while- 모든 해당직원의 급여를 계산한다. */
   end;
   wADOQuery.Destroy;

   Result := fail_cnt;
end;

{*----------------------------------------------------------------------------*
 *    일반직       월급여 계산                                        *
 *----------------------------------------------------------------------------*}

procedure calc_pay_in_all_ja();
var
  sNum: Integer;
  sBoyoug : Integer;
  sGString: string;
begin

  {
     -- 전월 퇴직자인경우 시간외근무,당직비가 있는경우만..지급하는걸로 하고..
     -- 퇴직원이 지급월인 경우는  일할 계산하는걸로..
   }

   tmo_PYMT_HUND := fn_get_BONBONG_ja();
   tmo_PYMT_BON  := tmo_PYMT_HUND;        // 본봉

   //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
   tmo_NORMAL_SAL := tmo_PYMT_BON    ; //* 100%본봉           */

   if ((Trim(tsa_RET_DT) <> '') and (Copy(tsa_RET_DT, 1, 6) = Copy(FWORK_DT, 1, 6))) or
      ((Trim(tsa_WK_SUS_CLS) = '1301') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_FDT, 1, 6) < Copy(PAY_DT, 1, 6))
        and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) or
      ((Trim(tsa_WK_SUS_CLS) = '1311') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) then
   begin
      tmo_PYMT_BON  := 0;
      tmo_PYMT_HUND := 0;
   end;
end;

function fn_get_BONBONG_ja(): Integer;
var
  tmpSal: Integer;
begin
   Result := fn_get_norsal();

   if tsa_RCV_AMT = 0 then
      tmo_RCV_AMT := fn_get_ActualResult()
   else
      tmo_RCV_AMT := tsa_RCV_AMT;

   tmpSal := Trunc((tmo_RCV_AMT * 0.7) * 0.1) * 10;

   if Result < tmpSal then
      Result := tmpSal;
end;

function fn_get_ActualResult(): Integer; // 실적 금액 조회
var
  wADOQuery: TADOQuery;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         Sql.Add( ' SELECT SUM(rcpamt) rcpamt                                       ' );
         Sql.Add( '   FROM sdh_ocs..acmepayt                                        ' );
         Sql.Add( '  WHERE patno > ''99999999''                                     ' );
         Sql.Add( '    AND CONVERT(CHAR(8), meddate, 112) BETWEEN :SDATE AND :EDATE ' );
         Sql.Add( '    AND meddr = :ID                                              ' );
         Sql.Add( '    AND rejtdate IS NULL                                         ' );

         Parameters.ParamByName('ID').Value    := tsa_ID;
         parameters.ParamByName('SDATE').Value := FWORK_DT;
         Parameters.ParamByName('EDATE').Value := TWORK_DT;
         Open;

         Result := Fields[0].AsInteger;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('실적조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

function fn_get_tmp_ActualResult(RCV_LIST: Variant;
                                 RCV_RCNT: Integer;
                                 ID:       String): Integer;
var
  i: Integer;
begin
   Result := 0;
   if RCV_RCNT = 0 then exit;

   for i:=0 to RCV_RCNT-1 do
   begin
      if AnsiCompareText(Trim(RCV_LIST[i][0]), ID) = 0 then
      begin
         Result := StrToIntDef(Trim(RCV_LIST[i][1]),0);
         exit;
      end;
   end;
end;

function fn_get_norsal(): Integer;
var
  wADOQuery: TADOQuery;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         Sql.Text := ' SELECT A.NORMAL_SAL                 ' +
                     '   FROM GBMOSALTJ_FIX A              ' +
                     '  WHERE A.ID = :ID                   ' +
                     '    AND A.YR = (SELECT MAX(YR)       ' +
                     '                  FROM GBMOSALTJ_FIX ' +
                     '                 WHERE ID = A.ID)    ' ;
         Parameters.ParamByName('ID').Value := tsa_ID;
         Open;

         Result := Fields[0].AsInteger;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('연봉조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

{*----------------------------------------------------------------------------*
   명절휴가비 구하기 - 일반직
   무조건 지급함
 *----------------------------------------------------------------------------*}
function fn_get_tvac_bon1_ja(): Integer;
begin
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if ((Trim(tsa_JOBTYPE_CD) = '01') or
       (Trim(tsa_JOBTYPE_CD) = '03') or
       (Trim(tsa_JOBTYPE_CD) = '07') or
       (Trim(tsa_JOBTYPE_CD) = '16')) then       // 치과의사직
      Result := fn_get_pynmmt_n('E8', 'D')
   else
      Result := fn_get_pynmmt_n('E8', 'G');
end;

{*----------------------------------------------------------------------------*
   여름휴가비 구하기 - 일반직
   무조건 지급함
 *----------------------------------------------------------------------------*}
function fn_get_stvac_bon1_ja(): Integer;
begin
{
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if ((Trim(tsa_JOBTYPE_CD) = '01') or
       (Trim(tsa_JOBTYPE_CD) = '03') or
       (Trim(tsa_JOBTYPE_CD) = '07') or
       (Trim(tsa_JOBTYPE_CD) = '16')) then       // 치과의사직
      Result := fn_get_pynmmt_n('E9', 'D')
   else
      Result := fn_get_pynmmt_n('E9', 'G');
}
   Result := 0;
   // '01', '03', '07','16'   원장, 부원장, 진료부장, 치과의사직
   if (Trim(tsa_JOBTYPE_CD) = '01') then
      Result := fn_get_pynmmt_n('E9', 'P')
   else if ((Trim(tsa_JOBTYPE_CD) = '03') or
            (Trim(tsa_JOBTYPE_CD) = '07') or
            (Trim(tsa_JOBTYPE_CD) = '16') or
                                                   //2100, 3100, 3200, 3300, 3400 (총무과장, 총무팀장, 원무팀장, 보건팀장, 간호팀장)
            (Trim(tsa_CU_DUTY_CD) = '2100') or
            (Trim(tsa_CU_DUTY_CD) = '3100') or
            (Trim(tsa_CU_DUTY_CD) = '3200') or
            (Trim(tsa_CU_DUTY_CD) = '3300') or
            (Trim(tsa_CU_DUTY_CD) = '3400')

           ) then       // 치과의사직, 혹은 팀장급
      Result := fn_get_pynmmt_n('E9', 'D')
   else
      Result := fn_get_pynmmt_n('E9', 'G');      
end;

{*----------------------------------------------------------------------------*
 *      상여금 계산 - 장애인치과 병원에는 1년에 한번 상여 지급
 *----------------------------------------------------------------------------*}

function fn_calc_bonus_ja(): Integer;
const
  MonthInYear = 12;
var
  wADOQuery: TADOQuery;
  DestYr:     String;
  WorkedMonths: Integer;
  WorkingRateInYear: Double;
begin
   Result := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         Sql.Text := ' SELECT A.YR, A.BNS                  ' +
                     '   FROM GBMOSALTJ_FIX A              ' +
                     '  WHERE A.ID = :ID                   ' +
                     '    AND A.YR = (SELECT MAX(YR)       ' +
                     '                  FROM GBMOSALTJ_FIX ' +
                     '                 WHERE ID = A.ID)    ' ;
         Parameters.ParamByName('ID').Value := tsa_ID;
         Open;

         Result := FieldByName('BNS').AsInteger;
         DestYr := Trim(FieldByName('YR').AsString);
         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('상여금조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;

   tmo_BNS := Result;

   if (Copy(Trim(tsa_IN_HOSPI_DT),1,4) < DestYr) then exit;
   if (Trim(DestYr) = '') or (Trim(tsa_IN_HOSPI_DT) = '') then exit;
   WorkedMonths := MonthInYear - StrToIntDef(Copy(Trim(tsa_IN_HOSPI_DT),5,2),0) + 1;

   WorkingRateInYear := Ceil(WorkedMonths / MonthInYear);

   tmo_BNS := cut_10(Trunc(tmo_BNS * WorkingRateInYear));

   Result := tmo_BNS;
end;

procedure Proce_calc_kita_ja();
begin
    tmo_SPARE_1    := tsa_SPARE_1;          // 장기요양보험
    tmo_SPARE_2    := tsa_SPARE_2;          // 의료보험
    tmo_NPEN_MONY  := tsa_NPEN_MONY;        // 국민연금
    tmo_EMP_INS    := fn_get_emp_ja();      // 고용보험료계산
end;



{*------------------------------------------------------------------------------------------------*
 *   특정 개월전 상여기초액 구하기 (추후 소급계산 처리 완료시 소급파일 읽는 부분 염두에 두어야 함.*
 *------------------------------------------------------------------------------------------------*}

function fn_get_bns_ago_ja(mon: string): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
begin
    Result := 0;
    i_return := 0; //* 넘겨줄 금액 = 전월 상여기초액 */

    i_NTMP1 := 0;
    i_NTMP2 := 0;

    tem_YM := ''; //* 년월     */

    tem_YM := mon;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.BeginUpdate;
         //---------------------------------------------------------------------------------------------------//
         //  급여 소급이 지급 된 경우 소급이 적용된 본봉을 기준으로 상여를 계산하도록 한다.                   //
         //  2005-10-12 16:16 분 적용
         //---------------------------------------------------------------------------------------------------//
         // (1) 소급 적용된 내역 체그하여 존재할 경우 적용한다.
         //* 전월 월별급여에서 상여기초금액을 찾는다. */
//            Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_HUND ELSE PYMT_HUND END ),  ');
            if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
                or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = tem_YM) )
                or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = tem_YM) )
                or  ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = tem_YM) ) then
            // 산전후 휴가자들은 본봉 100% 를 가져가서 휴가 때문에 상여가 피해를 봐서는 안된댜...2007-10-26 신정선
            // 연도만 비교한 이유는 상여의 경우 직전 삼개월을 가지고 적용하기 때문. (3, 6, 9, 10, 12 월)
            begin
                Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_HUND ELSE PYMT_HUND END ),  ');
            end
            else
            begin
                Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_BON END ),  ');
            end;

            Sql.Add('           SUM( DUTY_ALW)                                                  ');
            Sql.Add('    from   GBSASOCT                                                        ');
            Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
            Sql.Add('     and   ID      =    :tsa_ID                                            ');
            Sql.EndUpdate;
            Parameters.ParamByName('tem_YM').Value := tem_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;
            if Fields[0].AsInteger = 0 then
            begin
                Sql.Clear;
                Sql.BeginUpdate;
                if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = tem_YM) )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = tem_YM) )
                   or  ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = tem_YM) ) then
                    Sql.Add('select    SUM( PYMT_HUND),  ') // 본봉 100%
                else
                    Sql.Add('select    SUM( PYMT_BON),  '); // 2007-09-11 신정선 상여 계산시...본봉100% 가 아니라 본봉으로 해야 한다.
                //Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_BON END ),  ');
                Sql.Add('           SUM( DUTY_ALW)                                                  ');
                ///20050315 별정은 배기로 결정이 남..
                //'           SUM( DUTY_ALW) + SUM(SPEC_ALW)                                  '+
                Sql.Add('    from   GBMOSALT                                                        ');
                Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
                //Sql.Add('     and   ID      =    :tsa_ID                                            ');
                Sql.Add('     and   ID      in   (:tsa_ID, :tsa_OLD_ID )                           ');
                if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = tem_YM) )
                   or ( (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = tem_YM) )
                   or  ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = tem_YM) ) then                   
//                    Sql.Add('     and   SUBSTRING(PY_DT, 7, 2) >= ''11'' AND SUBSTRING(PY_DT, 7, 2) <= ''17''     ');
                    Sql.Add('     and   PYMT_BON > 0                                              ');
                    // 9월 효도휴가비만 지급하는 경우를 제외하기 위하여.... 
                Sql.Add('     and   PY_CD   =    ''1'' ');
                Sql.EndUpdate;
                Parameters.ParamByName('tem_YM').Value := tem_YM;
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                Parameters.ParamByName('tsa_OLD_ID').Value := tsa_OLD_ID;
                Open;
            end;
            i_NTMP1 := Fields[0].AsInteger;
            i_NTMP2 := Fields[1].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('전월금액읽기 오류' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    i_return := i_NTMP1 + i_NTMP2;
    Result := i_return;
end;

function  fn_get_wfare_alw(): Integer;   // 선택적복지 수당(실수령에는 포함되지 않음)
var
  wADOQuery: TADOQuery;
  YR: String;
begin
   Result := 0;
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;

   with wADOQuery do
   begin
      try

         Sql.Clear;
         Sql.Text := ' SELECT USE_AMT,        '
                   + '        E_USE_AMT       '
                   + '   FROM GBPYWELM        '
                   + '  WHERE YR = :YR        '
                   + '    AND ID = :ID        '
                   + '    AND END_CLS = ''Y'' ';

         Parameters.ParamByName('ID').Value   := tsa_ID;

         if Copy(PAY_DT,5,2) = '01' then
            YR := Copy(PAY_DT,1,4)
         else
            YR := IntToStr(StrToIntDef(Copy(PAY_DT,1,4),0)-1);

         Parameters.ParamByName('YR').Value   := YR;
         Open;

         if RecordCount < 1 then
         begin
            wADOQuery.Destroy;
            exit;
         end;

         Result := FieldByName('USE_AMT').AsInteger;// - FieldByName('E_USE_AMT').AsInteger;
         tmo_OTH_WFARE := 0;//FieldByName('E_USE_AMT').AsInteger;

         Sql.Clear;
         Sql.Text := 'UPDATE GBPYWELM SET  '
                   + '   C_DTE = :C_DTE    '
                   + 'WHERE YR = :YR       '
                   + '  AND ID = :ID       ';

         Parameters.ParamByName('ID').Value    := tsa_ID;
         Parameters.ParamByName('YR').Value    := YR;
         Parameters.ParamByName('C_DTE').Value := PAY_DT;
         ExecSQL;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('선택적 복지 내역 조회 Error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;

end;


end.
