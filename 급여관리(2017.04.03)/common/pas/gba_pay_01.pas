unit gba_pay_01;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DateUtils,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

const
//    TVAC_BASE_MN = 500000; //* 효도휴가비의 기준금액 = 400,000원    */
    TVAC_BASE_MN = 650000; //* 2008-12-08 2008년도 임단협 설 효도휴가비의 기준금액 = 650,000원    */
const
    IYUL = 10; //* 마을금고 대출금의 상환시 이자 => 10% */
const
    ILGAN = 16; //* 마을금고 대출금 산정용 상수 => 급여지급일 전일 */

var
    mListBox: TListBox;
    Check_UnFree: Integer; //노조공제여부...
function gba_pay_calc01_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    ispc_rate: string;
    ikita1: string;
    ikita2: string;
    iid_wk: string;
    iid_unfee: Integer;
    iListBox: TListBox): Integer;

function calc_month_pay(): Integer;
function fn_get_BONBONG(): Integer;
function fn_get_tvac_bon(): Integer;
function fn_get_tvac_bon1(): Integer;
function fn_calc_bonus(): Integer;
function get_lterm(): Integer;
function get_lvsprt_cd(): Integer;
function get_traf_sprt(): Integer;
function fn_get_hobonbong(): Integer;
function fn_get_holi_alw(): Integer;
function fn_get_ot_alw(): Integer;
function fn_get_ngt_alw(): Integer;
function fn_get_ngtOT_alw(): Integer;
function fn_get_nngt_alw(): Integer;
function fn_get_tvac_wkalw(): Integer;
function fn_find_maynot(code1: string): Integer;
function get_gILBAN(): Integer;
function fn_get_absent(): Integer;
function fn_get_bns_ago(mon: string): Integer;
function fn_get_bns_ago1(mon: string): Integer;
procedure calc_pay_in_all();
procedure fn_calc_gongje();
procedure get_guntae();
procedure get_sagyi();
procedure fn_get_jaejec();
procedure get_gETC();
procedure get_gUNFEE();
procedure fn_calc_bns_1();
procedure fn_calc_bns_2();
procedure fn_calc_bns_3();
procedure fn_calc_bns_5();
procedure fn_calc_kita();
procedure fn_calc_ilhal1();
procedure fn_calc_ilhal2();
procedure fn_calc_ilhal3();
procedure Proce_calc_kita();
implementation

uses comfunc, pay, mUtils,
   //급여 헤더파일
    GBNPENCT, GBCARECT, GBJAEHYT, GBPYNMMT, GBSALBCT, GBSPALHT, GBTAXRAT,
    GBMAWULT, GBMOSALT,
   //안사 헤더파일
    GAAPOINT;

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 일반직 급여계산
 *----------------------------------------------------------------------------*}

function gba_Pay_calc01_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    ispc_rate: string;
    ikita1: string;
    ikita2: string;
    iid_wk: string;
    iid_unfee: Integer;
    iListBox: TListBox): Integer;
var
    i, count: Integer;
    wADOQuery: TADOQuery;
    wRc: Integer;
    fail_sum: Integer;
begin
    Result := 0;
    mListBox := iListBox;
    mListBox.Clear;
    i_CALC_CNT := 0;
   //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

    Check_UnFree := iid_unfee;
    PAY_DT := ipay_dt;
    PAY_CD := ipay_cd;
    JOBTYPE1_CD := ijobtype1_cd;
    SPC_RATE := ispc_rate;
    KITA1 := ikita1;
    KITA2 := ikita2;
    ID_WK := iid_wk;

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
            ID_CALC := Copy(ITEM_LIST[i], 1, 5); //작업할 개인번호*/

         {*****************************************************************
         *  급여계산 MAIN 모듈                                             *
         *******************************************************************}
            i_CALC_CNT := count; //부분계산이면 i_CALC_CNT가 0보다 커진다.*/

            fail_sum := calc_month_pay();
        end;
    end
    else //*전체 급여계산**/
    begin
        ID_CALC := ''; //    개인번호 clear      */

        if clear_exist_total_data() = 0 then
        begin
            Exit;
        end;

        fail_sum := calc_month_pay();
    end;

    result := g_error;

end;

{*----------------------------------------------------------------------------*
 *    급여계산                                                                *
 *----------------------------------------------------------------------------*}

function calc_month_pay(): Integer;
var
    i_sum, fail_cnt: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_sum := 0;
    fail_cnt := 0;

    i_sum := fn_get_workid();

    if (i_sum = 0) then //  급여계산 대상자가 없다면  */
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
            sSql := 'SELECT  /*+ rule */   ' + //
                '   ID              ,  ' + //P     개인번호                //
                '   JOBTYPE_CD      ,   ' + //      직종코드                //
                '   NM              ,   ' + //      성명                    //
                '   SSN             ,   ' + //      주민등록번호            //
                '   JOBTYPE1_CD     ,   ' + //      직종구분                //
                '   POSRK_CD        ,   ' + //      직급코드                //
                '   NEW_PYSTEP      ,   ' + //      최신호봉                //
                '   OLD_PYSTEP      ,   ' + //      구호봉                  //
                '   CU_DUTY_CD      ,   ' + //      현재직책코드            //
                '   COST_UNT_CD     ,  ' + //      책임회계단위코드        //
                '   PYSTEP_DT       ,  ' + //      현호봉승급기준일자      //
                '   IN_HOSPI_DT     ,  ' + //      입사일자                //
                '   SUBSTRING(IN_HOSPI_DT,1,6) as IN_HOSPI_YM,' + //      입사년월  YYYYMM   //
                '   SUBSTRING(IN_HOSPI_DT,1,4) as IN_HOSPI_YY,' + //      입사년    YYYY     //
                '   SUBSTRING(IN_HOSPI_DT,5,2) as IN_HOSPI_MM,' + //      입사월        MM   //
                '   SUBSTRING(IN_HOSPI_DT,7,2) as IN_HOSPI_DD,' + //      입사일자        DD //
                '   ENTR_CLS_CD     ,       ' + //      발령구분코드            //
                '   OLD_ID          ,       ' + //      이전개인번호            //
                '   RINSU_CP        ,       ' + //      단체퇴직보험가입회사    //
                '   RINSU_NO        ,       ' + //      단체퇴직보험가입번호    //
                '   RET_PEN_CP      ,       ' + //      퇴직연금가입회사        //
                '   RET_PEN_NO      ,       ' + //      퇴직연금가입번호        //
                '   PYBON_CLS       ,       ' + //      급상여처리구분          //
                '   OTH_CLS         ,       ' + //      기타처리구분            //
                '   SPSE            ,       ' + //      배우자                  //
                '   DTAX_SPRT       ,       ' + //      세공제부양가족          //
                '   SPRT            ,       ' + //      부양가족                //
                '   ROLD_SPRT       ,       ' + //      경로부양                //
                '   CRIPPLE         ,       ' + //      장애자                  //
                '   F_HUSEH         ,       ' + //      여자세대주              //
                '   NO_HOUSE        ,       ' + //      무주택                  //
                '   DINCME_D        ,       ' + //      맞벌이공제구분          //
                '   SPARE_1         ,       ' + //      예비1                   //
                '   SPARE_2         ,       ' + //      예비2                   //
                '   DUTY_ALWCD      ,       ' + //      직책수당코드            //
                '   TECH_ALWCD      ,       ' + //      기술수당코드            //
                '   JD_ALWCD        ,       ' + //      전담수당코드            // 2008-01-14
                '   MNTR_ALWCD      ,       ' + //      출납수당코드            //
                '   SPEC_ALWCD      ,       ' + //      별정수당코드            //
                '   SP_C_ALWCD      ,       ' + //      별정직책수당코드        //
                '   SP_P_ALWCD      ,       ' + //      별정업무보조수당코드    //
                '   SP_E_ALWCD      ,       ' + //      별정전문직수당코드      //
                '   AUDT_ALWCD      ,       ' + //      감사수당코드            //
                '   SEC_ALWCD       ,       ' + //      비서수당코드            //
                '   LDR_ALWCD       ,       ' + //      반장수당코드            //
                '   FXMN_ALWCD      ,       ' + //      정액수당코드            //
                '   DNGR_ALWCD      ,       ' + //      위험수당코드            //
                '   DWOO_ALWCD      ,       ' + //      대우수당코드            //
                '   PRMT_ALWCD      ,       ' + //      업무보조비코드          //
                '   OTH1_ALWCD      ,       ' + //      기타수당코드1           //
                '   OTH2_ALWCD      ,       ' + //      기타수당코드2           //
                '   OTH3_ALWCD      ,       ' + //      기타수당코드3           //
                '   OTH4_ALWCD      ,       ' + //      기타수당코드4           //
                '   OTH5_ALWCD      ,       ' + //      기타수당코드5           //
                '   UNFEE_DEDCD     ,       ' + //      노조회비코드            //
                '   DON_DEDCD       ,       ' + //      기숙사비코드            //
                '   LFUND_DEDCD     ,       ' + //      장기발전기금코드        //
                '   ASCN_DEDCD      ,       ' + //      협회비코드              //
                '   HAMSU_DEDCD     ,       ' + //      함수회비코드            //
                '   PARKI_DEDCD     ,       ' + //      주차요금코드            //
                '   BNKLN_DEDCD     ,       ' + //      은행대출금코드          //
                '   TENI_DEDCD      ,       ' + //      테니스회비코드          //
                '   DOCT_DEDCD      ,       ' + //      의국회비코드            //
                '   IMMI_DEDCD      ,       ' + //      내과임상공제코드        //
                '   OTH1_DEDCD      ,       ' + //      기타공제코드1           //
                '   OTH2_DEDCD      ,       ' + //      기타공제코드2           //
                '   OTH3_DEDCD      ,       ' + //      기타공제코드3           //
                '   OTH4_DEDCD      ,       ' + //      기타공제코드4           //
                '   OTH5_DEDCD      ,       ' + //      기타공제코드5           //
                '   MIDDLE_CLS      ,       ' + //      중학학자금구분          //
                '   HIGH_CLS        ,       ' + //      고교학자금구분          //
                '   UNIV_FEE        ,       ' + //      대학학자금              //
                '   WK_ABS_CLS      ,       ' + //      근태예비(의료보험등급)                //
                '   RTRIM(LTRIM(WK_CUT_CLS)) as WK_CUT_CLS,' + //      근태감봉구분            //
                '   WK_CUT_FDT      ,       ' + //      근태감봉시작일자        //
                '   WK_CUT_TDT      ,       ' + //      근태감봉종료일자        //
                '   RTRIM(LTRIM(WK_SIC_CLS)) as WK_SIC_CLS,' + //      근태병가구분            //
                '   WK_SIC_FDT      ,       ' + //      근태병가시작일자        //
                '   WK_SIC_TDT      ,       ' + //      근태병가종료일자        //
                '   RTRIM(LTRIM(WK_SUS_CLS)) as WK_SUS_CLS,' + //      근태휴직구분            //
                '   WK_SUS_FDT      ,       ' + //      근태휴직시작일자        //
                '   WK_SUS_TDT      ,       ' + //      근태휴직종료일자        //
                '   RTRIM(LTRIM(WK_EDU_CLS)) as WK_EDU_CLS,' + //      근태연수구분            //
                '   WK_EDU_FDT      ,       ' + //      근태연수시작일자        //
                '   WK_EDU_TDT      ,       ' + //      근태연수종료일자        //
                '   RTRIM(LTRIM(WK_PA_CLS)) as WK_PA_CLS, ' + //      근태파견구분            //
                '   WK_PA_FDT       ,       ' + //      근태파견시작일자        //
                '   WK_PA_TDT       ,       ' + //      근태파견종료일자        //
                '   PA_PL_CLS       ,       ' + //      파견지구분              //
                '   RTRIM(LTRIM(WK_SSP_CLS)) as WK_SSP_CLS,' + //      근태정직구분            //
                '   WK_SSP_FDT      ,       ' + //      근태정직시작일자        //
                '   WK_SSP_TDT      ,       ' + //      근태정직종료일자        //
                '   WK_OTH1         ,       ' + //      근태기타근태코드1       //
                '   WK_OTH1_FDT     ,       ' + //      근태기타1시작일자       //
                '   WK_OTH1_TDT     ,       ' + //      근태기타1종료일자       //
                '   WK_OTH2         ,       ' + //      근태기타근태코드2       //
                '   WK_OTH3         ,       ' + //      근태기타근태코드3       //
                '   OT_HOL_WK       ,       ' + //      특근휴근일수            //
                '   OT_OVR_TM       ,       ' + //      특근시간외근무시간      //
                '   OT_NGT_TM       ,       ' + //      특근야간근무시간        //
                '   OT_NORMAL       ,       ' + //      특근통상야근            //
                '   OT_PTM_WTM      ,       ' + //      특근시간제근무시간      //
                '   OT_PTM_OTM      ,       ' + //      특근시간제시간외시간    //
                '   OT_TM1          ,       ' + //      특근명절근무시간        //
                '   OT_TM2          ,       ' + //      특근시간제주휴일시간    //
                '   OT_TM3          ,       ' + //      특근기타시간3           //
                '   OT_TM4          ,       ' + //      특근기타시간4           //
                '   ABS_DAYS        ,       ' + //      결근일수                //
                '   OTH_PY1         ,       ' + //      기타지급1               //
                '   OTH_PY2         ,       ' + //      기타지급2               //
                '   TEEN_FEE        ,       ' + //      중고학자금              //
                '   TEACH_NO        ,       ' + //      교원공제번호            //
                '   TEACH_NUM       ,       ' + //      교원공제구좌수          //
                '   TEACH_MN        ,       ' + //      교원공제금              //
                '   TEACH_LND       ,       ' + //      교원공제대출금          //
                '   NPEN_MONY       ,       ' + //      국민연금                //
                '   NPEN_GRCD       ,       ' + //      국민연금등급코드        //
                '   NPEN_DCSN       ,       ' + //      국민연금결정액          //
                '   OTH_D_MN1       ,       ' + //      기타공제금액1           //
                '   OTH_D_MN2       ,       ' + //      기타공제금액2           //
                '   DEPOSIT         ,       ' + //      정산예치금              //
                '   CAREINS_NO      ,       ' + //      의료보험증번호          //
                '   PY_BNK_CD1      ,       ' + //      지급은행코드1           //
                '   PY_BOOK_1       ,       ' + //      급여이체통장번호1       //
                '   PY_BNK_CD2      ,       ' + //      지급은행코드2           //
                '   PY_BOOK_2       ,       ' + //      급여이체통장번호2       //
                '   B_RATE          ,       ' + //      상여지급율              //
                '   RET_M_NY        ,       ' + //      퇴직금중간정산일자      //
                '   RET_DT          ,       ' + //      퇴직일자                //
                '   HAMSU_DED       ,       ' + //      함춘회비                //
                '   WOBO_MN         ,        ' + //      퇴직일자                //
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
                '   isnull(NEWSTAFF_YN,''N'')  NEWSTAFF_YN                ' + //      신규직원 기본급 91.2%반영을                //
////신규직원 기본급 91.2%반영을 위해-end
               '   FROM  GBSALBCT                ' + //
                '  WHERE  JOBTYPE1_CD = ''' + JOBTYPE1_CD + ''' ' + //
                '    AND  COST_UNT_CD != ''BOH''     ' + //
                '    AND  ID  =  ISNULL(LTRIM(RTRIM( ''' + ID_CALC + ''')), ID ) ' + //
//                '    AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) > ''' + Copy(FWORK_DT, 1, 6) + '14' + ''' ' + //
                '    AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) > ''' + FWORK_DT + ''' ' + //
                '    AND  IN_HOSPI_DT <= ''' + PAY_DT + '''  ' + //
                '  ORDER BY ID                               ';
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

            tsa_ID := FieldByName('ID').AsString; // * P 개인번호 * /
            tsa_JOBTYPE_CD := FieldByName('JOBTYPE_CD').AsString; //*      직종코드                */
            tsa_NM := FieldByName('NM').AsString; //*      성명                    */
            tsa_SSN := FieldByName('SSN').AsString; //*      주민등록번호            */
            tsa_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString; //*      직종구분                */
            tsa_POSRK_CD := FieldByName('POSRK_CD').AsString; //*      직급코드                */
            tsa_NEW_PYSTEP := FieldByName('NEW_PYSTEP').AsString; //*      최신호봉                */
            tsa_OLD_PYSTEP := FieldByName('OLD_PYSTEP').AsString; //*      구호봉                  */
            tsa_CU_DUTY_CD := FieldByName('CU_DUTY_CD').AsString; //*      현재직책코드            */
            tsa_COST_UNT_CD := FieldByName('COST_UNT_CD').AsString; //*      책임회계단위코드        */
            tsa_PYSTEP_DT := FieldByName('PYSTEP_DT').AsString; //*      현호봉승급기준일자      */
            tsa_IN_HOSPI_DT := FieldByName('IN_HOSPI_DT').AsString; //*      입사일자                */
            tem_IN_HOSPI_YM := FieldByName('IN_HOSPI_YM').AsString; //*      입사년월 YYYYMM         */
            tem_IN_HOSPI_YY := FieldByName('IN_HOSPI_YY').AsString; //*      입사년   YYYY           */
            tem_IN_HOSPI_MM := FieldByName('IN_HOSPI_MM').AsString; //*      입사월       MM         */
            tem_IN_HOSPI_DD := FieldByName('IN_HOSPI_DD').AsString; //*      입사 일자      DD       */
            tsa_ENTR_CLS_CD := FieldByName('ENTR_CLS_CD').AsString; //*      발령구분코드            */
            tsa_OLD_ID := FieldByName('OLD_ID').AsString; //*      이전개인번호            */
            tsa_RINSU_CP := FieldByName('RINSU_CP').AsString; //*      단체퇴직보험가입회사    */
            tsa_RINSU_NO := FieldByName('RINSU_NO').AsString; //*      단체퇴직보험가입번호    */
            tsa_RET_PEN_CP := FieldByName('RET_PEN_CP').AsString; //*      퇴직연금가입회사        */
            tsa_RET_PEN_NO := FieldByName('RET_PEN_NO').AsString; //*      퇴직연금가입번호        */
            tsa_PYBON_CLS := FieldByName('PYBON_CLS').AsString; //*      급상여처리구분          */
            tsa_OTH_CLS := FieldByName('OTH_CLS').AsString; //*      기타처리구분            */
            tsa_SPSE := FieldByName('SPSE').AsString; //*      배우자                  */
            tsa_DTAX_SPRT := FieldByName('DTAX_SPRT').AsInteger; //*      세공제부양가족          */
            tsa_SPRT := FieldByName('SPRT').AsInteger; //*      부양가족                */
            tsa_ROLD_SPRT := FieldByName('ROLD_SPRT').AsInteger; //*      경로부양                */
            tsa_CRIPPLE := FieldByName('CRIPPLE').AsInteger; //*      장애자                  */
            tsa_F_HUSEH := FieldByName('F_HUSEH').AsString; //*      여자세대주              */
            tsa_NO_HOUSE := FieldByName('NO_HOUSE').AsString; //*      무주택                  */
            tsa_DINCME_D := FieldByName('DINCME_D').AsString; //*      맞벌이공제구분          */
            tsa_SPARE_1 := FieldByName('SPARE_1').AsInteger; //*      예비1                   */
            tsa_SPARE_2 := FieldByName('SPARE_2').AsInteger; //*      예비2                   */
            tsa_DUTY_ALWCD := FieldByName('DUTY_ALWCD').AsString; //*      직책수당코드            */
            tsa_TECH_ALWCD := FieldByName('TECH_ALWCD').AsString; //*      기술수당코드            */
            tsa_JD_ALWCD := FieldByName('JD_ALWCD').AsString; //*      전담수당코드            */ // 2008-01-14
            tsa_MNTR_ALWCD := FieldByName('MNTR_ALWCD').AsString; //*      출납수당코드            */
            tsa_SPEC_ALWCD := FieldByName('SPEC_ALWCD').AsString; //*      별정수당코드            */
            tsa_SP_C_ALWCD := FieldByName('SP_C_ALWCD').AsString; //*      별정직책수당코드        */
            tsa_SP_P_ALWCD := FieldByName('SP_P_ALWCD').AsString; //*      별정업무보조수당코드    */
            tsa_SP_E_ALWCD := FieldByName('SP_E_ALWCD').AsString; //*      별정전문직수당코드      */
            tsa_AUDT_ALWCD := FieldByName('AUDT_ALWCD').AsString; //*      감사수당코드            */
            tsa_SEC_ALWCD := FieldByName('SEC_ALWCD').AsString; //*      비서수당코드            */
            tsa_LDR_ALWCD := FieldByName('LDR_ALWCD').AsString; //*      반장수당코드            */
            tsa_FXMN_ALWCD := FieldByName('FXMN_ALWCD').AsString; //*      정액수당코드            */
            tsa_DNGR_ALWCD := FieldByName('DNGR_ALWCD').AsString; //*      위험수당코드            */
            tsa_DWOO_ALWCD := FieldByName('DWOO_ALWCD').AsString; //*      대우수당코드            */
            tsa_PRMT_ALWCD := FieldByName('PRMT_ALWCD').AsString; //*      업무보조비코드          */
            tsa_OTH1_ALWCD := FieldByName('OTH1_ALWCD').AsString; //*      기타수당코드1           */
            tsa_OTH2_ALWCD := FieldByName('OTH2_ALWCD').AsString; //*      기타수당코드2           */
            tsa_OTH3_ALWCD := FieldByName('OTH3_ALWCD').AsString; //*      기타수당코드3           */
            tsa_OTH4_ALWCD := FieldByName('OTH4_ALWCD').AsString; //*      기타수당코드4           */
            tsa_OTH5_ALWCD := FieldByName('OTH5_ALWCD').AsString; //*      기타수당코드5           */
            tsa_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString; //*      노조회비코드            */
            tsa_DON_DEDCD := FieldByName('DON_DEDCD').AsString; //*      기숙사비코드            */
            tsa_LFUND_DEDCD := FieldByName('LFUND_DEDCD').AsString; //*      장기발전기금코드        */
            tsa_ASCN_DEDCD := FieldByName('ASCN_DEDCD').AsString; //*      협회비코드              */
            tsa_HAMSU_DEDCD := FieldByName('HAMSU_DEDCD').AsString; //*      함수회비코드            */
            tsa_HAMSU_DED := FieldByName('HAMSU_DED').AsInteger; //*      함수회비            */
            tsa_PARKI_DEDCD := FieldByName('PARKI_DEDCD').AsString; //*      주차요금코드            */
            tsa_BNKLN_DEDCD := FieldByName('BNKLN_DEDCD').AsString; //*      은행대출금코드          */
            tsa_TENI_DEDCD := FieldByName('TENI_DEDCD').AsString; //*      테니스회비코드          */
            tsa_DOCT_DEDCD := FieldByName('DOCT_DEDCD').AsString; //*      의국회비코드            */
            tsa_IMMI_DEDCD := FieldByName('IMMI_DEDCD').AsString; //*      내과임상공제코드        */
            tsa_OTH1_DEDCD := FieldByName('OTH1_DEDCD').AsString; //*      기타공제코드1           */
            tsa_OTH2_DEDCD := FieldByName('OTH2_DEDCD').AsString; //*      기타공제코드2           */
            tsa_OTH3_DEDCD := FieldByName('OTH3_DEDCD').AsString; //*      기타공제코드3           */
            tsa_OTH4_DEDCD := FieldByName('OTH4_DEDCD').AsString; //*      기타공제코드4           */
            tsa_OTH5_DEDCD := FieldByName('OTH5_DEDCD').AsString; //*      기타공제코드5           */
            tsa_MIDDLE_CLS := FieldByName('MIDDLE_CLS').AsString; //*      중학학자금구분          */
            tsa_HIGH_CLS := FieldByName('HIGH_CLS').AsString; //*      고교학자금구분          */
            tsa_UNIV_FEE := FieldByName('UNIV_FEE').AsInteger; //*      대학학자금              */
            tsa_WK_ABS_CLS := FieldByName('WK_ABS_CLS').AsString; //*      근태예비(의료보험등급)  */
            tsa_WK_CUT_CLS := FieldByName('WK_CUT_CLS').AsString; //*      근태감봉구분            */
            tsa_WK_CUT_FDT := FieldByName('WK_CUT_FDT').AsString; //*      근태감봉시작일자        */
            tsa_WK_CUT_TDT := FieldByName('WK_CUT_TDT').AsString; //*      근태감봉종료일자        */
            tsa_WK_SIC_CLS := FieldByName('WK_SIC_CLS').AsString; //*      근태병가구분            */
            tsa_WK_SIC_FDT := FieldByName('WK_SIC_FDT').AsString; //*      근태병가시작일자        */
            tsa_WK_SIC_TDT := FieldByName('WK_SIC_TDT').AsString; //*      근태병가종료일자        */
            tsa_WK_SUS_CLS := FieldByName('WK_SUS_CLS').AsString; //*      근태휴직구분            */
            tsa_WK_SUS_FDT := FieldByName('WK_SUS_FDT').AsString; //*      근태휴직시작일자        */
            tsa_WK_SUS_TDT := FieldByName('WK_SUS_TDT').AsString; //*      근태휴직종료일자        */
            tsa_WK_EDU_CLS := FieldByName('WK_EDU_CLS').AsString; //*      근태연수구분            */
            tsa_WK_EDU_FDT := FieldByName('WK_EDU_FDT').AsString; //*      근태연수시작일자        */
            tsa_WK_EDU_TDT := FieldByName('WK_EDU_TDT').AsString; //*      근태연수종료일자        */
            tsa_WK_PA_CLS := FieldByName('WK_PA_CLS').AsString; //*      근태파견구분            */
            tsa_WK_PA_FDT := FieldByName('WK_PA_FDT').AsString; //*      근태파견시작일자        */
            tsa_WK_PA_TDT := FieldByName('WK_PA_TDT').AsString; //*      근태파견종료일자        */
            tsa_PA_PL_CLS := FieldByName('PA_PL_CLS').AsString; //*      파견지구분              */
            tsa_WK_SSP_CLS := FieldByName('WK_SSP_CLS').AsString; //*      근태정직구분            */
            tsa_WK_SSP_FDT := FieldByName('WK_SSP_FDT').AsString; //*      근태정직시작일자        */
            tsa_WK_SSP_TDT := FieldByName('WK_SSP_TDT').AsString; //*      근태정직종료일자        */
            tsa_WK_OTH1 := FieldByName('WK_OTH1').AsString; //*      근태기타근태코드1       */
            tsa_WK_OTH1_FDT := FieldByName('WK_OTH1_FDT').AsString; //*      근태기타1시작일자       */
            tsa_WK_OTH1_TDT := FieldByName('WK_OTH1_TDT').AsString; //*      근태기타1종료일자       */
            tsa_WK_OTH2 := FieldByName('WK_OTH2').AsString; //*      근태기타근태코드2       */
            tsa_WK_OTH3 := FieldByName('WK_OTH3').AsString; //*      근태기타근태코드3       */
            tsa_OT_HOL_WK := FieldByName('OT_HOL_WK').AsInteger; //*      특근휴근일수            */
            tsa_OT_OVR_TM := FieldByName('OT_OVR_TM').AsInteger; //*      특근시간외근무시간      */
            tsa_OT_NGT_TM := FieldByName('OT_NGT_TM').AsInteger; //*      특근야간근무시간        */
            tsa_OT_NORMAL := FieldByName('OT_NORMAL').AsInteger; //*      특근통상야근            */
            tsa_OT_PTM_WTM := FieldByName('OT_PTM_WTM').AsInteger; //*      특근시간제근무시간      */
            tsa_OT_PTM_OTM := FieldByName('OT_PTM_OTM').AsInteger; //*      특근시간제시간외시간    */
            tsa_OT_TM1 := FieldByName('OT_TM1').AsInteger; //*      특근명절근무시간        */
            tsa_OT_TM2 := FieldByName('OT_TM2').AsInteger; //*      특근시간제주휴일시간    */
            tsa_OT_TM3 := FieldByName('OT_TM3').AsInteger; //*      특근기타시간3           */
            tsa_OT_TM4 := FieldByName('OT_TM4').AsInteger; //*      특근기타시간4           */
            tsa_ABS_DAYS := FieldByName('ABS_DAYS').AsInteger; //*      결근일수                */
            tsa_OTH_PY1 := FieldByName('OTH_PY1').AsInteger; //*      기타지급1               */
            tsa_OTH_PY2 := FieldByName('OTH_PY2').AsInteger; //*      기타지급2               */
            tsa_TEEN_FEE := FieldByName('TEEN_FEE').AsInteger; //*      중고학자금              */
            tsa_TEACH_NO := FieldByName('TEACH_NO').AsString; //*      교원공제번호            */
            tsa_TEACH_NUM := FieldByName('TEACH_NUM').AsInteger; //*      교원공제구좌수          */
            tsa_TEACH_MN := FieldByName('TEACH_MN').AsInteger; //*      교원공제금              */
            tsa_TEACH_LND := FieldByName('TEACH_LND').AsInteger; //*      교원공제대출금          */
            tsa_NPEN_MONY := FieldByName('NPEN_MONY').AsInteger; //*      국민연금                */
            tsa_NPEN_GRCD := FieldByName('NPEN_GRCD').AsString; //*      국민연금등급코드        */
            tsa_NPEN_DCSN := FieldByName('NPEN_DCSN').AsInteger; //*      국민연금결정액          */
            tsa_OTH_D_MN1 := FieldByName('OTH_D_MN1').AsInteger; //*      기타공제금액1           */
            tsa_OTH_D_MN2 := FieldByName('OTH_D_MN2').AsInteger; //*      기타공제금액2           */
            tsa_DEPOSIT := FieldByName('DEPOSIT').AsInteger; //*      정산예치금              */
            tsa_CAREINS_NO := FieldByName('CAREINS_NO').AsString; //*      의료보험증번호          */
            tsa_PY_BNK_CD1 := FieldByName('PY_BNK_CD1').AsString; //*      지급은행코드1           */
            tsa_PY_BOOK_1 := FieldByName('PY_BOOK_1').AsString; //*      급여이체통장번호1       */
            tsa_PY_BNK_CD2 := FieldByName('PY_BNK_CD2').AsString; //*      지급은행코드2           */
            tsa_PY_BOOK_2 := FieldByName('PY_BOOK_2').AsString; //*      급여이체통장번호2       */
            tsa_B_RATE := FieldByName('B_RATE').AsFloat; //*      상여지급율              */
            tsa_RET_M_NY := FieldByName('RET_M_NY').AsString; //*      퇴직금중간정산일자      */
            tsa_RET_DT := FieldByName('RET_DT').AsString; //*      퇴직일자                */
            tsa_WOBO_MN := FieldByName('WOBO_MN').AsInteger; //*      퇴직일자                */
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
            tsa_NEWSTAFF_YN  := FieldByName('NEWSTAFF_YN').AsString; //*     신규직원 기본급 91.2%반영을               */
////신규직원 기본급 91.2%반영을 위해-end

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

            if (Trim(tsa_WK_SUS_CLS) = '1301') or
                (Trim(tsa_WK_SUS_CLS) = '1303') or
                (Trim(tsa_WK_SUS_CLS) = '1305') or
                (Trim(tsa_WK_SUS_CLS) = '1311') or
                (Trim(tsa_WK_SUS_CLS) = '1312') then
            begin
            {
                if (tsa_WK_SUS_TDT > PAY_DT) AND (rtrim(tsa_OT_OVR_TM) > 0) then
                begin
                    Next;
                    continue;
                end
                else
            }
//                if (tsa_WK_SUS_TDT > PAY_DT) AND (tsa_OT_OVR_TM = 0) then
                if (((StrToInt(Copy(tsa_WK_SUS_TDT, 1, 4)) * 12) + StrToInt(Copy(tsa_WK_SUS_TDT, 5, 2)) - 1) =
                   ((StrToInt(Copy(PAY_DT, 1, 4)) * 12) + StrToInt(Copy(PAY_DT, 5, 2)))) and (tsa_OT_OVR_TM = 0) then
                begin
                    Next;
                    continue;
                end;
            {
                if tsa_WK_SUS_TDT > PAY_DT then
                begin
                    Next;
                    continue;
                end;
            }
            end;

            if (Copy(KITA1, 1, 1) = '5') or
                (Copy(KITA1, 1, 1) = '6') then //*** 명절휴가비만 지급하는 부분을 떼어냈음.  ***/
            begin
                if ((Trim(tsa_WK_SUS_CLS) = '') or ( (Trim(tsa_WK_SUS_CLS) = '1301') and ((tsa_WK_SUS_FDT > PAY_DT) or (tsa_WK_SUS_TDT < PAY_DT))))
                 or ((Trim(tsa_WK_SUS_CLS) = '') or ( (Trim(tsa_WK_SUS_CLS) = '1311') and ((tsa_WK_SUS_FDT > PAY_DT) or (tsa_WK_SUS_TDT < PAY_DT))))
////2009.09.22 추가
                 or ((Trim(tsa_WK_SUS_CLS) = '') or (Trim(tsa_WK_SUS_CLS) = '1302') and ((tsa_WK_SUS_FDT > PAY_DT) or (tsa_WK_SUS_TDT < PAY_DT)) )    then
////2009.09.22 추가

                begin
                    tsa_OT_HOL_WK := 0;
                    tsa_OT_OVR_TM := 0;
                    tsa_OT_NGT_TM := 0;
                    tsa_OT_NORMAL := 0;
                    tsa_OT_PTM_WTM := 0;
                    tsa_OT_PTM_OTM := 0;
                    //*    본봉 = 직무급 본봉 + 호봉급 본봉    */
                    tmo_PYMT_HUND := fn_get_BONBONG();
                    //*    명절휴가비        */
                    tmo_TVAC_BON := fn_get_tvac_bon1();
                end;
            end
            else
            begin
                calc_pay_in_all(); //* 급여 지급항목 계산               */
{
                if (Trim(tsa_RET_DT) = '') or (Copy(tsa_RET_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                    fn_calc_gongje(); //* 공제 사항  계산                  */
}
                if (Trim(tsa_RET_DT) = '') or (Copy(tsa_RET_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                begin
//                    if (Trim(tsa_WK_SUS_CLS) <> '1301') or ((Trim(tsa_WK_SUS_CLS) = '1301') and (tsa_WK_SUS_TDT < PAY_DT)) then
//                    if ((Trim(tsa_WK_SUS_CLS) <> '1301') or ((Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6))
//                                                                                             and (Copy(tsa_WK_SUS_FDT, 1, 6) <> Copy(PAY_DT, 1, 6))))
                    if ((Trim(tsa_WK_SUS_CLS) <> '1301') or ((Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6))))
                      or ((Trim(tsa_WK_SUS_CLS) <> '1311') or ((Trim(tsa_WK_SUS_CLS) = '1311') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)))) then
                      // 간병휴직도 포함할것 (D3802 발생...2007-06-11 수정)
                      fn_calc_gongje(); //* 공제 사항  계산                  */
                end;


                if (Copy(KITA2, 1, 1) <> '5') then //* '상여처리 SKIP' 이 조건으로 들어오면 상여금계산 안함.*/
                begin
                    //상여는 지급월 퇴직자 및 근무자 포함
//                    if (Trim(tsa_RET_DT) = '') or (Copy(tsa_RET_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
// 2007-10-12 신정선 : 의무기록실 박양호 9월 퇴직 했으나..10월은 기본급의 2/3 상여금이 나가야 하고 시간외 수당성격에 대한 금액 또한 지급 되어야 한다.
//                        fn_calc_bonus(); //* 상여금　계산    　　　　         */
                    if tsa_RET_DT <> '' then
                    begin
                        // 20090812 퇴직월이 급여 전월이고 15일 이상 근무했을경우만 상여금 지급...대상자 선정 로직을 이관함.
                        // 시간외성 수당이 돌지 않을수 있기 때문에......(김준열..)
                        if tsa_RET_DT > (Copy(FWORK_DT, 1, 6) + '14') then
                        begin
                            fn_calc_bonus(); //* 상여금　계산    　　　　         */
                        end;
                    end
                    else
                    begin
                            fn_calc_bonus(); //* 상여금　계산    　　　　         */
                    end;

                        fn_calc_gongje(); //* 생휴공제 포함해야 한다. 2007-12-13 신정선 */
                end;
            end;

            Proce_calc_kita();

            //*    급여총액계산  */
            tmo_PY_T_SUM := tmo_PYMT_BON + //*본봉             PY01-AMT(02)*/
                tmo_DUTY_ALW + //*직책수당         PY01-AMT(03)*/
                tmo_JOB_ALW + //*직무수당         PY01-AMT(04)*/
                tmo_TRT_ALW + //*진료수당         PY01-AMT(05)*/
                tmo_PRTRT_ALW + //*지정진료수당     PY01-AMT(06)*/
                tmo_TECH_ALW + //*기술수당         PY01-AMT(07)*/
                tmo_JD_ALW + //*전담수당         PY01-AMT(07)*/  // 2008-01-14
                tmo_MNTR_ALW + //*출납수당         PY01-AMT(08)*/
                tmo_SPEC_ALW + //*별정수당         PY01-AMT(09)*/
                tmo_AUDT_ALW + //*감사수당         PY01-AMT(10)*/
                tmo_SEC_ALW + //*비서수당         PY01-AMT(11)*/
                tmo_LDR_ALW + //*봉급조정수당         PY01-AMT(12)*/
                tmo_FXMN_ALW + //*정액수당         PY01-AMT(13)*/
                tmo_LTERM_ALW + //*장기근속수당     PY01-AMT(14)*/
                tmo_LVSPRT_ALW + //*가계보조수당     PY01-AMT(15)*/
                tmo_MEAL_SPRT_M + //*급식보조비       PY01-AMT(16)*/
                tmo_TRAF_SPRT_M + //*교통보조비       PY01-AMT(17)*/
                tmo_FAMLY_ALW + //*가족수당         PY01-AMT(18)*/
                tmo_DNGR_ALW + //*위험수당         PY01-AMT(19)*/
                tmo_DWOO_ALW + //*대우수당                     */
                tmo_OTH1_ALW + //*대민업무지원비        PY01-AMT(20)*/
                tmo_OTH2_ALW + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                tmo_OTH3_ALW + //*기타수당3        PY01-AMT(22)*/
                tmo_OTHER_PY1 + //*기타지급1        PY01-AMT(23)*/
                tmo_OTHER_PY2 + //*기타지급2        PY01-AMT(24)*/
                tmo_TEEN_FEE + //*중고학자금       PY01-AMT(25)*/
                tmo_UNIV_SPRT + //*대학학비보조     PY01-AMT(26)*/
                tmo_PRMT_ALW + //*업무보조비       PY01-AMT(27)*/
                tmo_HOLI_ALW + //*휴일근무수당     PY01-AMT(28)*/
                tmo_OT_ALW + //*시간외수당       PY01-AMT(29)*/
                tmo_NGT_ALW + //*야간근무수당     PY01-AMT(30)*/
                tmo_NNGT_ALW + //*통상야근수당     PY01-AMT(31)*/
                tmo_PTM_PTMPY + //*시간제시간급     PY01-AMT(32)*/
                tmo_PTM_OTPY + //*시간제ＯＴ수당   PY01-AMT(33)*/
                tmo_BNS + //*상여금        PY01-AMT(34)*/
                tmo_SPC_BNS + //*특별상여금    PY01-AMT(35)*/
                tmo_PTRAIN_MN + //*가계지원비    PY01-AMT(36)*/
                tmo_ATT_ALW + //*정근수당      PY01-AMT(37)*/
                tmo_INCNTIV + //*성과급        PY01-AMT(38)*/
                tmo_NOREST_ALW + //*연월차수당    PY01-AMT(39)*/
                tmo_TVAC_BON + //*명절휴가비       PY01-AMT(81)*/
                tmo_RSRCH_ALW + //*연구보조비       PY01-AMT(82)*/
                tmo_NT_TEACH_S + //*국고교원보조     PY01-AMT(83)*/
                tmo_FX_EDU_S + //*정액교육지원비   PY01-AMT(84)*/
                tmo_TEXT_RSRCH + //*교재연구비       PY01-AMT(85)*/
                tmo_PROF_RSRCH + //*교수직연구비                 */
                tmo_PROF_DENBN + //*교수직치과성과급             */
                tmo_TVAC_WKALW + //*명절근무수당                 */
                tmo_SP_C_ALW + //*업무지원비 350,000원 2006년도 9월 임단협 결정사항*/
                tmo_SP_P_ALW + //*별정업무보조수당             */
                tmo_ONWTCH_MN + //*당직비
                tmo_TRA_SPRT_ALW +
                tmo_COO_TRT_ALW + //* 야간가산금
                tmo_HEALTH_ALW +
                tmo_SP_E_ALW -
                tmo_OTH_D_MN2; //*별정전문직수당               */

            // 비과세 산출...2009.03.12 추가...과거 자료는 그냥 0 인체로 남겨두기로 함....신정선 확인.
            tmo_EXEMPT := 0;

            // 급식보조비 한도 10만원 적용.
            if tmo_MEAL_SPRT_M > 0 then
            begin
                if tmo_MEAL_SPRT_M > 100000 then
                begin
                    tmo_EXEMPT := tmo_EXEMPT + 100000;
                end
                else
                begin
                    tmo_EXEMPT := tmo_EXEMPT + tmo_MEAL_SPRT_M;
                end;
            end;

            // 보육수당 한도 10만원 적용.
            if tmo_HEALTH_ALW > 0 then
            begin
                if tmo_HEALTH_ALW > 100000 then
                begin
                    tmo_EXEMPT := tmo_EXEMPT + 100000;
                end
                else
                begin
                    tmo_EXEMPT := tmo_EXEMPT + tmo_HEALTH_ALW
                end;
            end;

            // 당직비 한도 적용 없음.(전액 비과세.)
            if tmo_ONWTCH_MN > 0 then
            begin
                tmo_EXEMPT := tmo_EXEMPT + tmo_ONWTCH_MN;
            end;


            if tmo_PY_T_SUM > 0 then
            begin
                if (fn_update_pay() <> SUCCESS) then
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

procedure Proce_calc_kita();
begin
   //* 기타계산처리 */
    fn_calc_kita();

   //*  입사1개월 미만자 일할계산 처리 */
    if (tem_IN_HOSPI_YM = PAY_YM) then
    begin
        if (tem_IN_HOSPI_DD <> '01') then
            fn_calc_ilhal1();
    end;


    fn_calc_ilhal3(); //퇴직자처리 일할 계산

    tmo_DEPOSIT := tsa_DEPOSIT; //*정산예치금*/
   //*  고용보험 계산에 포함되는 지급금액을 모두 더하고,
   //                             고용보험료,등급을 계산한다.  */
    tmo_EMP_INS := fn_get_emp();
end;

{*----------------------------------------------------------------------------*
 *    일반직       월급여 계산                                        *
 *----------------------------------------------------------------------------*}

procedure calc_pay_in_all();
var
    sNum: Integer;
    sBaiuja, sBuyang, sBoyoug : Integer;
    sGString: string;
begin
{
   -- 전월 퇴직자인경우 시간외근무,당직비가 있는경우만..지급하는걸로 하고..
   -- 퇴직원이 지급월인 경우는  일할 계산하는걸로..
}
////2010.01.12
//매달  1일이 아니면 급여는 일할계산되어서 나가야한다.-신정선쌤
    if ((Trim(tsa_RET_DT) <> '') and (Copy(tsa_RET_DT, 1, 6) = Copy(FWORK_DT, 1, 6))) or
       ((Trim(tsa_WK_SUS_CLS) = '1301') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_FDT, 1, 6) < Copy(PAY_DT, 1, 6))
         and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) or
//       ((Trim(tsa_WK_SUS_CLS) = '1301') and (tsa_WK_SUS_TDT > PAY_DT)) or


/// 1.원본2009.09.15이전사용본      ((Trim(tsa_WK_SUS_CLS) = '1311') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) then

/// 2. 2009.09.15 D5009   휴직을 미리 입력했을 경우-start
       ((Trim(tsa_WK_SUS_CLS) = '1311') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')
// 2009.09.15 수정//      and ( Copy(tsa_WK_SUS_FDT, 1, 6) <= Copy(PAY_DT, 1, 6))   ) then

////3.2009.12.11휴직시작일이 급여일이후일때
 //     and ( tsa_WK_SUS_FDT <= PAY_DT  ))  or

//휴직종료월이 급여월보다 크고 휴직시작월이 매달 1일이면서 휴직시작달이 급여월보다 작거나 같으면
         and ((Copy(tsa_WK_SUS_FDT, 1, 6)+ '01') = Copy(tsa_WK_SUS_FDT, 1, 8)) and  (Copy(tsa_WK_SUS_FDT, 1, 6) <= Copy(PAY_DT, 1, 6) )   )  or
///3.2009.12.11휴직시작일이 급여일이후일때

///2010.01.12 D3218 휴직시작이 01.04이므로  4일치 급여를 줘야해서 추가
///해당월이지만 1일이 아닌경우 근무를 한것임으로 급여계산을 해줘야함.
//휴직시작월이 급여월보다 작아야함.(위의것도 조건이 다름 헷갈리지말것)
        ((Trim(tsa_WK_SUS_CLS) = '1311') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')
       and  (Copy(tsa_WK_SUS_FDT, 1, 6) < Copy(PAY_DT, 1, 6) ) )   then

       // 간병휴직도 포함할것 (D3802 발생...2007-06-11 수정)
       //((Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6))) then
       // 2007-05-15 휴직인경우 휴직종료월과 급여지급월 비교....일할계산되어야 함...

    // or (Trim(tsa_WK_SUS_CLS) = '1301') then           서정안, 최옥미 D3210 (2007-03-14) 때문에 다시 제외시킴.
    // if (Trim(tsa_RET_DT) <> '') and (Copy(tsa_RET_DT, 1, 6) = Copy(FWORK_DT, 1, 6)) then
    begin
       //* 근태와 관련된 수당들을 구한다. */
        get_guntae();
       //***  당직비 ***/
        tmo_ONWTCH_MN := get_DANGJIK();
    end
    else
    begin
       //* 근태와 관련된 수당들을 구한다. */
        get_guntae();
       //***  당직비 ***/
        tmo_ONWTCH_MN := get_DANGJIK();

        //*    본봉 = 직무급 본봉 + 호봉급 본봉    */
        tmo_PYMT_HUND := fn_get_BONBONG();
        tmo_PYMT_BON := tmo_PYMT_HUND;

        //*    직책수당        */
        if (Length(tsa_DUTY_ALWCD) > 0) then
        begin
            tmo_DUTY_ALW := fn_get_pynmmt('SC', tsa_DUTY_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///1.  직책수당
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_DUTY_ALW := KRound(Trunc(tmo_DUTY_ALW * 0.912))
          else
             tmo_DUTY_ALW := tmo_DUTY_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    기술수당        */
        if (Length(tsa_TECH_ALWCD) > 0) then
        begin
            tmo_TECH_ALW := fn_get_pynmmt('SE', tsa_TECH_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///2.   기술수당
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_TECH_ALW := KRound(Trunc(tmo_TECH_ALW * 0.912))
          else
             tmo_TECH_ALW := tmo_TECH_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;
        //*    출납수당        */
        if (Length(tsa_MNTR_ALWCD) > 0) then
        begin
            tmo_MNTR_ALW := fn_get_pynmmt('SU', tsa_MNTR_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///3.  출납수당
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_MNTR_ALW := KRound(Trunc(tmo_MNTR_ALW * 0.912))
          else
             tmo_MNTR_ALW := tmo_MNTR_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    별정수당        */
        if (Length(tsa_SPEC_ALWCD) > 0) then
        begin
            tmo_SPEC_ALW := fn_get_pynmmt('SD', tsa_SPEC_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///4.  별정수당
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_SPEC_ALW := KRound(Trunc(tmo_SPEC_ALW * 0.912))
          else
             tmo_SPEC_ALW := tmo_SPEC_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;
        //*    전담수당 2008-01-14 : 의무기록실 안정언 등 전담자에 대해서 매월 30,000 지급  */
        //*             2007-12 월 부터 시행했으나 07년 12월에는 기타지급으로 처리 하였음.  */
        if (Length(tsa_JD_ALWCD) > 0) then
        begin
            tmo_JD_ALW := fn_get_pynmmt('SJ', tsa_JD_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///5.  전담수당
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_JD_ALW := KRound(Trunc(tmo_JD_ALW * 0.912))
          else
             tmo_JD_ALW := tmo_JD_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;
{
   //*    별정(직책)수당  */
    if (Length(tsa_SP_C_ALWCD) > 0) then
    begin
        tmo_SP_C_ALW := fn_get_pynmmt('S2', tsa_SP_C_ALWCD);
    end;
   //*    별정(업무보조)수당  */
    if (Length(tsa_SP_P_ALWCD) > 0) then
    begin
        tmo_SP_P_ALW := fn_get_pynmmt('S3', tsa_SP_P_ALWCD);
    end;
}
//        if Trim(SP_C_KIND) = '1' then
//            tmo_SP_C_ALW := fn_get_pynmmt('EG', 'M1'); //업무지원비 350,000원 2006년도 9월 임단협 결정사항

        if Trim(SP_C_KIND) = '1' then
        begin
            sGString := Get_Wroking_DAY(tsa_IN_HOSPI_DT, PAY_DT); // 재직기간 계산...
            tmo_SP_C_ALW := fn_get_pynmmt('EG', 'M1'); //업무지원비 350,000원 2006년도 9월 임단협 결정사항
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///6.  업무지원비
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_SP_C_ALW := KRound(Trunc(tmo_SP_C_ALW * 0.912))
          else
             tmo_SP_C_ALW := tmo_SP_C_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

//********** 추가로직 2007-08-10 업무지원비의 경우 가계지원비랑 동일한 로직으로 휴직 및 입사자에 대한 제한이 있다.***************//
{
            if (Trim(tsa_WK_SUS_CLS) = '1301') or (Trim(tsa_WK_SUS_CLS) = '1311') then
            // 간병휴직도 포함할것 (D3802 발생...2007-06-11 수정)
            begin
              if (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
              begin
//                if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 8))) < 15 then
                if (StrToInt(Copy(PAY_DT, 7, 2)) - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2)) + 1) < 15 then
                    tmo_SP_C_ALW := 0
                else
                    tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
              end
              else if Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM_1 then //* 전월 입사자     */
              begin
                if (StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) > 16 then
                begin
                    if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                    begin
                       tmo_SP_C_ALW := 0
                    end
                    else
                    begin
                       tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
                    end;
                end
                else
                begin
                    if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                    begin
                       tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
                    end
                    else
                    begin
                       tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
                    end;
                end;
              end
              else if Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM_2 then
             // 전전월 입사자
              begin
//                if (StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) > 16 then
//                begin
//                    tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
//                end;
                if (StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) > 16 then
                begin
                    if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                    begin
                       tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
                    end
                    else
                    begin
                       tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
                    end;
                end
                else
                begin
                    if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                    begin
                       tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
                    end;
                end;
              end;
              //tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW / 2) + 5);
              tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW) + 5);
            end
            else
            begin
            //tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN / 2) + 5);
                if (tem_IN_HOSPI_YM = PAY_YM) then
               // 입사년월이 급여지급월과 같을 때
                begin
                    if StrToInt(sGString) + 1 < 15 then
                        tmo_SP_C_ALW := 0
                    else
                        tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
                end
                else if (tem_IN_HOSPI_YM = PAY_YM_1) then //* 전월 입사자     */
                begin
                    if StrToInt(sGString) + 1 < 45 then
                        tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3)
                    else
                        tmo_SP_C_ALW := Trunc((tmo_SP_C_ALW / 3) * 2);
//                    if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
//                        tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3)
//                    else
//                        tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);

//                    if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
//                    begin
//                        if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
//                        begin
//                           tmo_SP_C_ALW := 0;
//                        end
//                        else
//                        begin
//                           tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
//                        end;
//                    end
//                    else
//                    begin
//                        if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
//                        begin
//                           tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
//                        end
//                        else
//                        begin
//                           tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
//                        end;
//                    end;

                end

                else if (tem_IN_HOSPI_YM = PAY_YM_2) then
               // 전전월 입사자
                begin
                    if StrToInt(sGString) + 1 < 75 then
                        tmo_SP_C_ALW := Trunc((tmo_SP_C_ALW / 3) * 2)
                    else
                        tmo_SP_C_ALW := (tmo_SP_C_ALW);

//                    if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
//                    begin
//                        tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
//                    end;


//                    if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
//                    begin
//                        if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
//                        begin
//                           tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
//                        end
//                        else
//                        begin
//                           tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
//                        end;
//                    end
//                    else
//                    begin
//                        if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
//                        begin
//                           tmo_SP_C_ALW := (Trunc(tmo_SP_C_ALW / 3) * 2);
//                        end;
//                    end;

                end;
                //tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW / 2) + 5);
                tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW) + 5);
            end;
            }
        end;

        if (tsa_JOBTYPE1_CD = '1') or (tsa_JOBTYPE1_CD = '2') then //일반직,전공의
            tmo_SP_P_ALW := fn_get_pynmmt('EG', 'M2');
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///7.
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_SP_P_ALW := KRound(Trunc(tmo_SP_P_ALW * 0.912))
          else
             tmo_SP_P_ALW := tmo_SP_P_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

        //*    별정(전문직)수당  */
        if (Length(tsa_SP_E_ALWCD) > 0) then
        begin
            tmo_SP_E_ALW := fn_get_pynmmt('S4', tsa_SP_E_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///8. 별정(전문직)수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_SP_E_ALW := KRound(Trunc(tmo_SP_E_ALW * 0.912))
          else
             tmo_SP_E_ALW := tmo_SP_E_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    감사수당        */
        if (Length(tsa_AUDT_ALWCD) > 0) then
        begin
            tmo_AUDT_ALW := fn_get_pynmmt('SO', tsa_AUDT_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///9.  감사수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_AUDT_ALW := KRound(Trunc(tmo_AUDT_ALW * 0.912))
          else
             tmo_AUDT_ALW := tmo_AUDT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    비서수당        */
        if (Length(tsa_SEC_ALWCD) > 0) then
        begin
            tmo_SEC_ALW := fn_get_pynmmt('SP', tsa_SEC_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///10.  비서수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_SEC_ALW := KRound(Trunc(tmo_SEC_ALW * 0.912))
          else
             tmo_SEC_ALW := tmo_SEC_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

        end;
        //*    반장수당        */
        if (Length(tsa_LDR_ALWCD) > 0) then
        begin
            tmo_LDR_ALW := 0;
      //tmo_LDR_ALW     :=   fn_get_pynmmt('SQ',tsa_LDR_ALWCD);
        end;
      //*    정액수당        */
        if (Length(tsa_FXMN_ALWCD) > 0) then
        begin
//            if ((Trim(tsa_ID) = 'D6007') or (Trim(tsa_ID) = 'D5004')) then
            if (Trim(tsa_ID) = 'D5004') then
         //정액 1명...(2007년도 부터는 D5004 1명만...)
                tmo_OT_ALW := fn_get_pynmmt('ST', tsa_FXMN_ALWCD)
            else
                tmo_FXMN_ALW := fn_get_pynmmt('ST', tsa_FXMN_ALWCD);
        end;

        //*    장기근속수당        */
        get_lterm();
        if (Length(c_CTMP1) > 0) then
        begin
            tmo_LTERM_ALW := fn_get_pynmmt('EH', c_CTMP1);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///11.  장기근속수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_LTERM_ALW := KRound(Trunc(tmo_LTERM_ALW * 0.912))
          else
             tmo_LTERM_ALW := tmo_LTERM_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    가계보조수당        */
        get_lvsprt_cd();
        if (Length(c_CTMP1) > 0) then
        begin
            tmo_LVSPRT_ALW := fn_get_pynmmt('EI', c_CTMP1);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///12.  가계보조수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_LVSPRT_ALW := KRound(Trunc(tmo_LVSPRT_ALW * 0.912))
          else
             tmo_LVSPRT_ALW := tmo_LVSPRT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    급식보조수당        */
        tmo_MEAL_SPRT_M := fn_get_pynmmt('EM', '1');
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///13. 급식보조수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_MEAL_SPRT_M := KRound(Trunc(tmo_MEAL_SPRT_M * 0.912))
          else
             tmo_MEAL_SPRT_M := tmo_MEAL_SPRT_M  ;
////신규직원 기본급 91.2%반영을 위해-end


        //*    교통보조수당        */
        get_traf_sprt();
        if (Length(c_CTMP1) > 0) then
        begin
            tmo_TRAF_SPRT_M := fn_get_pynmmt('SL', c_CTMP1);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///14. 교통보조수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_TRAF_SPRT_M := KRound(Trunc(tmo_TRAF_SPRT_M * 0.912))
          else
             tmo_TRAF_SPRT_M := tmo_TRAF_SPRT_M  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    가족수당        */

        sBaiuja := 0;
        sBaiuja := sBaiuja + fn_get_baiuja(tsa_ID, PAY_DT);
        if (sBaiuja > 0) then //*배우자이 1이상이면 */
        begin
            tmo_FAMLY_ALW := fn_get_pynmmt('EK', '1');
            tmo_FAMLY_ALW := (tmo_FAMLY_ALW * sBaiuja);
        end;

        sBuyang := 0;
        sBuyang := sBuyang + fn_get_buyang(tsa_ID, PAY_DT);
        if (sBuyang > 0) then //*부양가족이 1이상이면 */
        begin
            if ((sBaiuja + sBuyang) > 5) then
                tmo_FAMLY_ALW := (tmo_FAMLY_ALW * (20000 * (5 - sBuyang)))
            else
                tmo_FAMLY_ALW := tmo_FAMLY_ALW + (20000 * sBuyang);
        end;
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///15. 가족수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_FAMLY_ALW := KRound(Trunc(tmo_FAMLY_ALW * 0.912))
          else
             tmo_FAMLY_ALW := tmo_FAMLY_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

        sBoyoug := 0;
        sBoyoug := sBoyoug + fn_get_sBoyoug(tsa_ID, PAY_DT);
        if (sBoyoug > 0) then //*만 2세에서 6세 사이의 자녀가 1이상이면 */
        begin
            tmo_HEALTH_ALW := fn_get_pynmmt('EG', 'M3');
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///16. 보육수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_HEALTH_ALW := KRound(Trunc(tmo_HEALTH_ALW * 0.912))
          else
             tmo_HEALTH_ALW := tmo_HEALTH_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
            tmo_HEALTH_ALW := (tmo_HEALTH_ALW * sBoyoug);
        end;


{
        sNum := 0;
        if (Trim(tsa_SPSE) <> '') then //*배우자이 1이상이면 */
        begin
            sNum := sNum + StrToInt(tsa_SPSE);
            tmo_FAMLY_ALW := fn_get_pynmmt('EK', '1');
            tmo_FAMLY_ALW := (tmo_FAMLY_ALW * StrToInt(tsa_SPSE));
        end;
        if (tsa_SPRT > 0) then //*부양가족이 1이상이면 */
        begin
            if ((sNum + tsa_SPRT) > 5) then
                tmo_FAMLY_ALW := (tmo_FAMLY_ALW * (20000 * (5 - tsa_SPRT)))
            else
                tmo_FAMLY_ALW := tmo_FAMLY_ALW + (20000 * tsa_SPRT);
        end;
}

        //*    위험수당        */
        if (Length(tsa_DNGR_ALWCD) > 0) then
        begin
            tmo_DNGR_ALW := fn_get_pynmmt('SF', tsa_DNGR_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
///17. 위험수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_DNGR_ALW := KRound(Trunc(tmo_DNGR_ALW * 0.912))
          else
             tmo_DNGR_ALW := tmo_DNGR_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
///2009.12.22 위험수다에 왜 1세~6세자년수를 곱한겨?
///             tmo_DNGR_ALW := (tmo_DNGR_ALW * sBoyoug);
        end;

        //end;
        //*    명절휴가비        */
        if (Copy(KITA1, 1, 1) = '3') or (Copy(KITA1, 1, 1) = '4') or
           (Copy(KITA1,1, 1)= '5') or  (Copy(KITA1, 1, 1) = '6') then
        //*** 명절휴가비만 지급하는 부분을 떼어냈음.  ***/
        begin
            tmo_TVAC_BON := fn_get_tvac_bon1();
        end;

        //tmo_TVAC_BON := fn_get_tvac_bon1();

        {/*    대우수당 : 인사규정에　의거　대우직원으로　선발된 자에　
                     대하여　지급. 월기본급여의　６％를　지급한다．*}
        if (tsa_DWOO_ALWCD = 'D') then
        begin
            tmo_DWOO_ALW := Trunc(tmo_PYMT_HUND / 1.4 * 0.06);
            tmo_DWOO_ALW := cut_10(tmo_DWOO_ALW + 5);
        end;

        //*    업무보조수당        */
        if (Length(tsa_PRMT_ALWCD) > 0) then
        begin
            tmo_PRMT_ALW := fn_get_pynmmt('SR', tsa_PRMT_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///18. 업무보조수당
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_PRMT_ALW := KRound(Trunc(tmo_PRMT_ALW * 0.912))
          else
             tmo_PRMT_ALW := tmo_PRMT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
        end;

        //*    기타수당2 =>보건수당 -- 보건수당으로로 할당... 20040901 수정 */
        tmo_OTH2_ALW := tsa_WOBO_MN;

        //*    대민업무지원비 - 대민지원비  */
        if Copy(PAY_DT, 5, 2) = '10' then
        begin
            tmo_OTH1_ALW := fn_get_pynmmt('E6', '02');

////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///19. 대민지원비
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_OTH1_ALW := KRound(Trunc(tmo_OTH1_ALW * 0.912))
          else
             tmo_OTH1_ALW := tmo_OTH1_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

            sGString := Get_Wroking_DAY(tsa_IN_HOSPI_DT, PAY_DT); // 재직기간 계산...

            if (tem_IN_HOSPI_YM = PAY_YM) then //*당월에 입사 했을경우..*/
            begin
                if StrToInt(sGString) + 1 < 15 then
                    tmo_OTH1_ALW := 0
                else
                    tmo_OTH1_ALW := Trunc(tmo_OTH1_ALW / 3);
            end
            else if (tem_IN_HOSPI_YM = PAY_YM_1) then
             //*지급월 한달 전에 입사했을 때*/
            begin
                if StrToInt(sGString) + 1 < 45 then
                    tmo_OTH1_ALW := Trunc(tmo_OTH1_ALW / 3)
                else
                    tmo_OTH1_ALW := Trunc((tmo_OTH1_ALW / 3) * 2);
            end
            else if (tem_IN_HOSPI_YM = PAY_YM_2) then
             //*지급월 두달 전에 입사했을 때*/
            begin
                if StrToInt(sGString) + 1 < 75 then
                    tmo_OTH1_ALW := Trunc((tmo_OTH1_ALW / 3) * 2)
                else
                    tmo_OTH1_ALW := (tmo_OTH1_ALW);
            end
{///2009.10.13사용본///
            else //*-------------------------------------------------------*그 이전에 입사했을 때*/
            begin
                tmo_OTH1_ALW := (tmo_OTH1_ALW);
            end;
///2009.10.13사용본///}
   //2009.10.13 10월퇴직자 발생하여 대민지원비가 나가지 않도록 로직 추가-신정선쌤 전화
            else if (tsa_RET_DT <>'') and (tsa_RET_DT <PAY_DT) then  //*그전에 입사하고 퇴직일자가 있고 퇴직일자가 급여지급일자보다 작을때 대민지원비 0
            begin
                tmo_OTH1_ALW := 0;
            end
           else   //*-------------------------------------------------------*그 이전에 입사했을 때*/
            begin
                tmo_OTH1_ALW := (tmo_OTH1_ALW);
            end;


{*
            if (Trim(tsa_WK_SUS_CLS) <> '') and (tsa_WK_SUS_FDT < PAY_DT) and (tsa_WK_SUS_TDT > PAY_DT) then
            begin
                sGString := Get_Wroking_DAY(tsa_WK_SUS_FDT, PAY_DT); // 재직기간 계산...
                if (Copy(tsa_WK_SUS_FDT, 1, 6) = PAY_YM) then //*당월에 입사 했을경우..*/
                begin
                    if StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1 >= 15 then
                        tmo_OTH1_ALW := 0
                    else
                        tmo_OTH1_ALW := Trunc(tmo_OTH1_ALW / 3);
                end
                else if (Copy(tsa_WK_SUS_FDT, 1, 6) = PAY_YM_1) then
                 //*지급월 한달 전에 입사했을 때*/
                begin
                    if StrToInt(sGString) + 1 < 45 then
                        tmo_OTH1_ALW := Trunc(tmo_OTH1_ALW / 3)
                    else
                        tmo_OTH1_ALW := Trunc((tmo_OTH1_ALW / 3) * 2);
                end
                else if (Copy(tsa_WK_SUS_FDT, 1, 6) = PAY_YM_2) then
                 //*지급월 두달 전에 입사했을 때*/
                begin
                    if StrToInt(sGString) + 1 < 75 then
                        tmo_OTH1_ALW := Trunc((tmo_OTH1_ALW / 3) * 2)
                    else
                        tmo_OTH1_ALW := (tmo_OTH1_ALW);
                end
                else //*-------------------------------------------------------*그 이전에 입사했을 때*/
                begin
                    tmo_OTH1_ALW := (tmo_OTH1_ALW);
                end;
            end;
*}

        end;

         //*    기타수당3   */
        if (Length(tsa_OTH3_ALWCD) > 0) then
        begin
            tmo_OTH3_ALW := fn_get_pynmmt('E6', tsa_OTH3_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///20.  기타수당3
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_OTH3_ALW := KRound(Trunc(tmo_OTH3_ALW * 0.912))
          else
             tmo_OTH3_ALW := tmo_OTH3_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

        end;

        if (PAY_MM = '03') or
            (PAY_MM = '05') or
            (PAY_MM = '08') or
            (PAY_MM = '11') then
        begin
            tmo_TEEN_FEE := get_SCHFREE('1'); //
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///21.  중고등
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_TEEN_FEE := KRound(Trunc(tmo_TEEN_FEE * 0.912))
          else
             tmo_TEEN_FEE := tmo_TEEN_FEE  ;
////신규직원 기본급 91.2%반영을 위해-end

        end;

        //*    대학학자금        */
        if ((PAY_MM = '03') or
            (PAY_MM = '09')) then

        begin
            tmo_UNIV_SPRT := get_SCHFREE('2');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///22.  대학
         if tsa_NEWSTAFF_YN ='Y' then
             tmo_UNIV_SPRT := KRound(Trunc(tmo_UNIV_SPRT * 0.912))
          else
             tmo_UNIV_SPRT := tmo_UNIV_SPRT  ;
////신규직원 기본급 91.2%반영을 위해-end

        end;


        //** 기타지급금 **/
        tmo_OTHER_PY1 := tsa_OTH_PY1;
        tmo_OTHER_PY2 := tsa_OTH_PY2;
    end;

   //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
    tmo_NORMAL_SAL := tmo_PYMT_BON + //* 100%본봉     */
        tmo_DUTY_ALW + //* 직책수당     */
        tmo_DWOO_ALW + //대우.... 20050914일 추가
        tmo_AUDT_ALW + //감사
        tmo_TECH_ALW + //* 기술수당     */
        tmo_JD_ALW + //* 전담수당     */ // 2008-01-14 : 신정선 요청 전담수당도 통상임금에 포함 되어야 한다.
        tmo_MNTR_ALW + //* 출납수당     */
        tmo_SPEC_ALW + //* 별정수당     */
        tmo_LTERM_ALW + //* 장기근속수당 */
        tmo_LVSPRT_ALW + //* 가계보조수당 */
        tmo_MEAL_SPRT_M + //* 급식보조비   */
        tmo_TRAF_SPRT_M + //* 교통보조비   */
        tmo_PRTRT_ALW + //* 지정진료수당   -- 20050318 추가요청
        tmo_PROF_RSRCH + //* 선택 진료 연구비..
        tmo_DNGR_ALW; //* 위험수당     */
end;

{*----------------------------------------------------------------------------*
 *      본봉 계산 ( 일반직  )                                                 *
 *                                                                            *
 *     직무급에서  직급으로 찾은 금액과                                       *
 *     호봉급에서  호봉으로 찾은 호봉급 금액을 더한다.                        *
 *     수당테이블에서 직급으로 찾은 금액을 더한다.                            *
 *----------------------------------------------------------------------------*}

function fn_get_BONBONG(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;
////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start

   //* 직무급 본봉 산정 */
    if (Length(tsa_POSRK_CD) > 0) then
    begin
        i_return := fn_get_pynmmt('EA', tsa_POSRK_CD);;
       if tsa_NEWSTAFF_YN ='Y' then
             i_return := KRound(Trunc(i_return * 0.912))
       else
            i_return :=i_return;

    end;
   //* 직무급 본봉에 호봉급 본봉을 더하여 본봉 산정 */
    i_return := i_return + fn_get_hobonbong();

    Result := i_return;
////신규직원 기본급 91.2%반영을 위해-end

{///2009.12월까지 사용본
   //* 직무급 본봉 산정 */
    if (Length(tsa_POSRK_CD) > 0) then
    begin
        i_return := fn_get_pynmmt('EA', tsa_POSRK_CD);
      //tmo_JOB_ALW := i_return;
      //tmo_HAMSU_DED := i_return;
    end;
   //* 직무급 본봉에 호봉급 본봉을 더하여 본봉 산정 */
    i_return := i_return + fn_get_hobonbong();

    Result := i_return;
 ///2009.12월까지 사용본   }
end;

{*----------------------------------------------------------------------------*
 *      호봉급본봉 산정 - 급여항목금액Table(GBPYNMMT) 읽기                    *
 *----------------------------------------------------------------------------*}

function fn_get_hobonbong(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    result := 0;
    i_NTMP1 := 0;

    get_sagyi();

    if (Length(tsa_NEW_PYSTEP) = 0) then
    begin
        Result := i_NTMP1;
        Exit;
    end;
    if (Length(tsa_NEW_PYSTEP) = 1) then
    begin
        tsa_NEW_PYSTEP := '0' + tsa_NEW_PYSTEP;
    end;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT   ITM_MN   FROM  GBPYNMMT     ' +
                'WHERE  ITM_LAR_CD = ''EB'' ' +
                '  AND  ITM_SMA_CD = :c_CTMP_JIK || :tsa_NEW_PYSTEP ';

            Sql.Add(sSql);
            Parameters.ParamByName('c_CTMP_JIK').Value := c_CTMP_JIK;
            Parameters.ParamByName('tsa_NEW_PYSTEP').Value := tsa_NEW_PYSTEP;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;

                ShowMessage('호봉급본봉 읽기오류' + #13#10 + '[' + E.Message
                    + ']');
                Exit;
            end;
        end;
    end;
 ////2009 시스템개선요청서-3233 (2009.12.21)
////신규직원 기본급 91.2%반영을 위해-start
          if tsa_NEWSTAFF_YN ='Y' then
              Result := KRound(Trunc(i_NTMP1 * 0.912))
          else
              Result := i_NTMP1;
////신규직원 기본급 91.2%반영을 위해-end



{//2009.12월까지 사용본
//    Result := i_NTMP1;
////2009.12월까지 사용본}
end;

{*----------------------------------------------------------------------------*
 *  직급코드로 일반직과 운영기능직을 구분하는 함수                            *
 *----------------------------------------------------------------------------*}

procedure get_sagyi();
begin
    c_CTMP_JIK := '';

    if ((tsa_JOBTYPE_CD = '01') or
        (tsa_JOBTYPE_CD = '02') or
        (tsa_JOBTYPE_CD = '03') or
        (tsa_JOBTYPE_CD = '04') or
        (tsa_JOBTYPE_CD = '31') or
        (tsa_JOBTYPE_CD = '32') or
        (tsa_JOBTYPE_CD = '33') or
        (tsa_JOBTYPE_CD = '34') or
        (tsa_JOBTYPE_CD = '35') or
        (tsa_JOBTYPE_CD = '36') or
        (tsa_JOBTYPE_CD = '37') or
        (tsa_JOBTYPE_CD = '38') or
        (tsa_JOBTYPE_CD = '47') or
        (tsa_JOBTYPE_CD = '48') or
        (tsa_JOBTYPE_CD = '49') or
        (tsa_JOBTYPE_CD = '50') or // 연구기술직 신규 직종추가.(D4618 김인경)
        (tsa_JOBTYPE_CD = '53') or // 촉탁연구기술직 신규 직종추가.(2007-12-14)
        (tsa_JOBTYPE_CD = '54') or // 연구작 신규 직종추가.(D4604 박신애 2007-12-14)
        (tsa_JOBTYPE_CD = '71') or
        (tsa_JOBTYPE_CD = '72') or
        (tsa_JOBTYPE_CD = '73') or
        (tsa_JOBTYPE_CD = '74') or
        (tsa_JOBTYPE_CD = '75') or
        (tsa_JOBTYPE_CD = '76') or
        (tsa_JOBTYPE_CD = '44') or
        (tsa_JOBTYPE_CD = '45') or
        (tsa_JOBTYPE_CD = '77')) then
    begin
        c_CTMP_JIK := '1'; //*일반직종인 경우*/
    end
    else if ((tsa_JOBTYPE_CD = '40') or
        (tsa_JOBTYPE_CD = '43') or
        (tsa_JOBTYPE_CD = '46') or
        (tsa_JOBTYPE_CD = '81') or
        (tsa_JOBTYPE_CD = '51') or
        (tsa_JOBTYPE_CD = '52') or
        (tsa_JOBTYPE_CD = '55')) then
    begin
        c_CTMP_JIK := '2'; //*운영기능 직종인 경우*/
    end
    else if (tsa_JOBTYPE_CD = '16') then
        c_CTMP_JIK := '3';

end;

{*----------------------------------------------------------------------------*
   장기근속기준 구하기 =   5년 이하 : 없음
                           5년 ~  9년 : 4
                          10년 ~ 14년 : 3
                          15년 ~ 19년 : 2
                             20년이상 : 1
 *----------------------------------------------------------------------------*}

function get_lterm(): Integer;
var
    sTemp: string;
begin
    c_CTMP1 := ''; //*넘겨줄 값  */
    i_NTMP1 := 0; //*근속년수   */
    i_NTMP2 := 0; //*근속개월수 */
    i_NTMP3 := 0; //*근속년수 산정용 임시변수 */


{
   i_NTMP2 := (StrToInt(PAY_YYYY) - StrToInt(tem_IN_HOSPI_YY)) * 12
      + (StrToInt(PAY_MM) + 1) - StrToInt(tem_IN_HOSPI_MM);
   ///급여지급일자를 넘기지 않은 사람에 대해서는 -1 처리
   ///20050114 신정선 처리..
   if tem_IN_HOSPI_DD > Copy(PAY_DT, 7, 2) then
      i_NTMP2 := i_NTMP2 - 1;
   i_NTMP1 := Trunc(i_NTMP2 / 12);
   i_NTMP3 := i_NTMP2 mod 12;

   if (i_NTMP3 = 0) then
      Dec(i_NTMP1);
}
   //무조건 일자를 맞추어서 근속연도를 계산하자...요청에 의해서..
   // 2006-05-12일 딴소리하믄...클나여..
    sTemp := '';
   //sTemp :=  Copy(tsa_IN_HOSPI_DT,1,6) + Copy(PAY_DT,7,2) ;
   //i_NTMP1 := YearsBetween(StrToDate2(sTemp), StrToDate2(PAY_DT));

    sTemp := Copy(tsa_IN_HOSPI_DT, 1, 6) + IntToStr(StrToInt(Copy(PAY_DT, 7, 2)) - 1);

// 2009.05.31 장기근속 일자가 10 보다 작을시에는 에러가 뜰수 있음...일수 앞에 0을 붙여줘야 함.......
// 하지만 일반직 급여의 경우..17일자 지급이기 때문에 이런일은 발생할수가 없음.....
{
    sTemp := Copy(tsa_IN_HOSPI_DT, 1, 6);

    if (StrToInt(Copy(PAY_DT, 7, 2)) - 1) < 10 then
    begin
        sTemp := sTemp + '0' + IntToStr(StrToInt(Copy(PAY_DT, 7, 2)) - 1);
    end
    else
    begin
        sTemp := sTemp + IntToStr(StrToInt(Copy(PAY_DT, 7, 2)) - 1);
    end;
}

    i_NTMP1 := Trunc(Get_Wrok_Month(sTemp, PAY_DT) / 12);

    if (i_NTMP1 < 5) then
        c_CTMP1 := ''
    else if (i_NTMP1 >= 5) and (i_NTMP1 < 10) then
        c_CTMP1 := '4'
    else if (i_NTMP1 >= 10) and (i_NTMP1 < 15) then
        c_CTMP1 := '3'
    else if (i_NTMP1 >= 15) and (i_NTMP1 < 20) then
        c_CTMP1 := '2'
    else if (i_NTMP1 >= 20) and (i_NTMP1 < 21) then
        c_CTMP1 := '1'
    else if (i_NTMP1 >= 21) and (i_NTMP1 <= 24) then
        c_CTMP1 := '5'
    else if (i_NTMP1 >= 25) then
        c_CTMP1 := '6';

    Result := 0;
end;

{*----------------------------------------------------------------------------*
   가계보조수당 코드 구하기 =  직급이 '34','35','36' 이거나
                               직종이 운영기능직종(40,43,48,81)이면서
                               직급이 '45','46'          이면 : 1
                                      '47','48','49'     이면 : 2
 *----------------------------------------------------------------------------*}

function get_lvsprt_cd(): Integer;
begin
    c_CTMP1 := ''; //* 넘겨줄 값 */

    get_sagyi();

    if (Copy(c_CTMP_JIK, 1, 1) = '1') then //일반
    begin
        if ((tsa_POSRK_CD = '34') or
            (tsa_POSRK_CD = '35') or
            (tsa_POSRK_CD = '36')) then
            c_CTMP1 := '1';
    end
    else if (Copy(c_CTMP_JIK, 1, 1) = '2') then //운영기능
    begin
        if ((tsa_POSRK_CD = '45') or
            (tsa_POSRK_CD = '46')) then
            c_CTMP1 := '1'
        else if ((tsa_POSRK_CD = '47') or
            (tsa_POSRK_CD = '48') or
            (tsa_POSRK_CD = '49')) then
            c_CTMP1 := '2';

    end
    else if (Copy(c_CTMP_JIK, 1, 1) = '3') then //전공의
    begin
        c_CTMP1 := '1';
    end
    else
        c_CTMP1 := '';
    Result := 0;
end;

{*----------------------------------------------------------------------------*
   교통보조비 구하기
 *----------------------------------------------------------------------------*}

function get_traf_sprt(): Integer;
begin
    c_CTMP1 := ''; //*넘겨줄 값*/

    get_sagyi();

    if Trim(tsa_OTH1_ALWCD) <> '' then
    begin
        c_CTMP1 := '2';
    end
    else
    begin
      //* 직급이 04 -> 행정처장 : 교통보조비 40만원 */
        if ((c_CTMP_JIK = '1') and
            (tsa_POSRK_CD = '04')) then
        begin
            c_CTMP1 := '2';
        end
        else
        begin
            c_CTMP1 := '1';

         //            if ( tsa_POSRK_CD = '02') then
         //            begin
         //                c_CTMP1 := '1';
         //                tmo_TRA_SPRT_ALW := fn_get_pynmmt('SL','2');
         //            end;
        end;
    end;
    Result := 0;
end;

{*----------------------------------------------------------------------------*
   명절휴가비 구하기 - 일반직

 상근임원(02)및관리부원장(03)과　　
 지급일　현재　3월　이상　재직중인　직원에게　지급하고
 　　　　　　　3월　미만　근무자는　월할계산　지급
<입사３개월미만자　지급안함>
 설날이　속하는　달　400,000원　지급
 추석이　속하는　달　 기본급여의　50%　지급
 *----------------------------------------------------------------------------*}

function fn_get_tvac_bon1(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;
    i_NTMP1 := 0; //* 근속개월수 산정용  */
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
//효도휴가비(설날)정액  -기본급에서 계산되는것이 아님
       if tsa_NEWSTAFF_YN ='Y' then
          tmo_TVAC_BON := KRound(Trunc(TVAC_BASE_MN * 0.912))
       else
          tmo_TVAC_BON := TVAC_BASE_MN  ;
////신규직원 기본급 91.2%반영을 위해-end
   // 지급월이 1월이면
   // 지급월이 2월이면
    if (Copy(PAY_MM, 1, 2) = '01') or (Copy(PAY_MM, 1, 2) = '02') then
    begin
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981104') then
            i_return := tmo_TVAC_BON;

        // 당월 입사자의 경우...
        if (tem_IN_HOSPI_YM = PAY_YM) then
        begin
            if (StrToInt(Copy(PAY_DT, 7, 2)) - StrToInt(tem_IN_HOSPI_DD) < 15) then // 15일 이상 근무 하지 않았을경우.
                i_return := 0
            else
                i_return := Trunc(tmo_TVAC_BON / 3);  // 15일 이상 근무했을경우... 효도휴가비의 지급액의 1/3
        end
        // 전월 입사자의 경우...
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then
        begin
            if (tem_IN_HOSPI_DD < '16') then // 전월에 15일 이상 근무했을경우......(한달을 30일로 본다.)
            begin
                if (Copy(PAY_DT, 7, 2) < '15') then
                begin
                    i_return := Trunc(tmo_TVAC_BON / 3);
                    // 지급일 현재 15일 이상 근무하지 않았을경우...효도휴가비 지급액의 1/3
                end
                else
                begin
                    i_return := Trunc((tmo_TVAC_BON / 3) * 2);
                    // 지급일 현재 15일 이상 근무했을 경우...효도휴가비 지급액의 1/3
                end;
            end
            else  // 전월에 15일 이상 근무하지 않았을경우......(한달을 30일로 본다.)
            begin
                if (31 - StrToInt(tem_IN_HOSPI_DD) + StrToInt(Copy(PAY_DT, 7, 2)) >= 15) then
                begin
                    i_return := Trunc(tmo_TVAC_BON / 3);
                    // 지급일 현재 지난달 근무일수를 포함하여 15일 이상 근무하였을 경우...효도휴가비 지급액의 1/3
                end
                else
                begin
                    i_return := 0;
                    // 지급일 현재 지난달 근무일수를 포함하여 15일 이상 근무하지 않았을경우...효도휴가비 0
                end;
            end;
        end
        // 전전월　3일　이후　입사자　3분의 2
        else if (tem_IN_HOSPI_YM = PAY_YM_2) then // 전전월 입사자
        begin
            if (tem_IN_HOSPI_DD < '16') then // 전전월에 15일 이상 근무했을경우......(한달을 30일로 본다.)
            begin
                if (Copy(PAY_DT, 7, 2) < '15') then
                begin
                    i_return := Trunc((tmo_TVAC_BON / 3) * 2);
                    // 지급일 현재 15일 이상 근무하지 않았을경우...효도휴가비 지급액의 2/3
                end
                else
                begin
                    i_return := tmo_TVAC_BON;
                    // 지급일 현재 15일 이상 근무했을 경우...효도휴가비 전액지급
                end;
            end
            else  // 전전월에 15일 이상 근무하지 않았을경우......(한달을 30일로 본다.)
            begin
//                if (IntToStr(31 - StrToInt(tem_IN_HOSPI_DD) + StrToInt(Copy(PAY_DT, 7, 2))) >= '15') then
                if (31 - StrToInt(tem_IN_HOSPI_DD) + StrToInt(Copy(PAY_DT, 7, 2)) >= 15) then
                begin
                    i_return := Trunc((tmo_TVAC_BON / 3) * 2);
                    // 지급일 현재 지지난달 근무일수를 포함하여 15일 이상 근무하였을 경우...효도휴가비 지급액의 2/3
                end
                else
                begin
                    i_return := Trunc(tmo_TVAC_BON / 3);
                    // 지급일 현재 지지난달 근무일수를 포함하여 15일 이상 근무하지 않았을경우...효도휴가비 지급액의 1/3
                end;
            end;
        end
        else
          i_return := tmo_TVAC_BON;
    end


{////2009.12월까지 사용본 const를 변수로 사용할 수없어서
   // 지급월이 1월이면
   // 지급월이 2월이면
    if (Copy(PAY_MM, 1, 2) = '01') or (Copy(PAY_MM, 1, 2) = '02') then
    begin
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981104') then
            i_return := TVAC_BASE_MN;

        // 당월 입사자의 경우...
        if (tem_IN_HOSPI_YM = PAY_YM) then
        begin
            if (StrToInt(Copy(PAY_DT, 7, 2)) - StrToInt(tem_IN_HOSPI_DD) < 15) then // 15일 이상 근무 하지 않았을경우.
                i_return := 0
            else
                i_return := Trunc(TVAC_BASE_MN / 3);  // 15일 이상 근무했을경우... 효도휴가비의 지급액의 1/3
        end
        // 전월 입사자의 경우...
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then
        begin
            if (tem_IN_HOSPI_DD < '16') then // 전월에 15일 이상 근무했을경우......(한달을 30일로 본다.)
            begin
                if (Copy(PAY_DT, 7, 2) < '15') then
                begin
                    i_return := Trunc(TVAC_BASE_MN / 3);
                    // 지급일 현재 15일 이상 근무하지 않았을경우...효도휴가비 지급액의 1/3
                end
                else
                begin
                    i_return := Trunc((TVAC_BASE_MN / 3) * 2);
                    // 지급일 현재 15일 이상 근무했을 경우...효도휴가비 지급액의 1/3
                end;
            end
            else  // 전월에 15일 이상 근무하지 않았을경우......(한달을 30일로 본다.)
            begin
                if (31 - StrToInt(tem_IN_HOSPI_DD) + StrToInt(Copy(PAY_DT, 7, 2)) >= 15) then
                begin
                    i_return := Trunc(TVAC_BASE_MN / 3);
                    // 지급일 현재 지난달 근무일수를 포함하여 15일 이상 근무하였을 경우...효도휴가비 지급액의 1/3
                end
                else
                begin
                    i_return := 0;
                    // 지급일 현재 지난달 근무일수를 포함하여 15일 이상 근무하지 않았을경우...효도휴가비 0
                end;
            end;
        end
        // 전전월　3일　이후　입사자　3분의 2
        else if (tem_IN_HOSPI_YM = PAY_YM_2) then // 전전월 입사자
        begin
            if (tem_IN_HOSPI_DD < '16') then // 전전월에 15일 이상 근무했을경우......(한달을 30일로 본다.)
            begin
                if (Copy(PAY_DT, 7, 2) < '15') then
                begin
                    i_return := Trunc((TVAC_BASE_MN / 3) * 2);
                    // 지급일 현재 15일 이상 근무하지 않았을경우...효도휴가비 지급액의 2/3
                end
                else
                begin
                    i_return := TVAC_BASE_MN;
                    // 지급일 현재 15일 이상 근무했을 경우...효도휴가비 전액지급
                end;
            end
            else  // 전전월에 15일 이상 근무하지 않았을경우......(한달을 30일로 본다.)
            begin
//                if (IntToStr(31 - StrToInt(tem_IN_HOSPI_DD) + StrToInt(Copy(PAY_DT, 7, 2))) >= '15') then
                if (31 - StrToInt(tem_IN_HOSPI_DD) + StrToInt(Copy(PAY_DT, 7, 2)) >= 15) then
                begin
                    i_return := Trunc((TVAC_BASE_MN / 3) * 2);
                    // 지급일 현재 지지난달 근무일수를 포함하여 15일 이상 근무하였을 경우...효도휴가비 지급액의 2/3
                end
                else
                begin
                    i_return := Trunc(TVAC_BASE_MN / 3);
                    // 지급일 현재 지지난달 근무일수를 포함하여 15일 이상 근무하지 않았을경우...효도휴가비 지급액의 1/3
                end;
            end;
        end
        else
          i_return := TVAC_BASE_MN;
    end
///2009.12까지 사용본 const를 변수로 사용할 수가 없어서}
{
   // 지급월이 1월이면
   // 지급월이 2월이면
    if (Copy(PAY_MM, 1, 2) = '01') or (Copy(PAY_MM, 1, 2) = '02') then
    begin
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981104') then
            i_return := TVAC_BASE_MN;

      // 당월　3일　이후　입사자　ZERO
        if (tem_IN_HOSPI_YM = PAY_YM) then
         // 입사년월이 급여지급월과 같을 때
        begin
            if (tem_IN_HOSPI_DD > '03') then // 입사일자가 3일 이후인 경우
                i_return := 0
            else
                i_return := Trunc(TVAC_BASE_MN / 3);
        end
         // 전월　3일　이후　입사자　3분의 1
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then // 전월 입사자
        begin
            if (tem_IN_HOSPI_DD > '03') then // 3일 이후 입사자
                i_return := Trunc(TVAC_BASE_MN / 3)
            else
                i_return := Trunc((TVAC_BASE_MN / 3) * 2);
        end
        // 전전월　3일　이후　입사자　3분의 2
        else if (tem_IN_HOSPI_YM > PAY_YM_2) then // 전전월 입사자
        begin
            if (tem_IN_HOSPI_DD > '03') then // 3일 이후 입사자
                i_return := Trunc((TVAC_BASE_MN / 3) * 2);
        end
        else
            i_return := TVAC_BASE_MN;
    end
}
      //* 지급월이 2월이면 */
{
      //* 지급월이 2월이면 */
    else if (Copy(PAY_MM, 1, 2) = '02') then
    begin
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981201') then
            i_return := TVAC_BASE_MN;

      //* IF   PY01-ENTYMD  >   19981130 */
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) > '19981130') then
            i_return := Trunc((TVAC_BASE_MN / 3) * 2);

      //* IF   PY01-ENTYMD  >   19981231 */
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) > '19981231') then
            i_return := Trunc(TVAC_BASE_MN / 3);

        if (Copy(tsa_IN_HOSPI_DT, 1, 8) > '19990130') then
            i_return := 0;
    end
}
      // 지급월이 9월이면 */
    else if (Copy(PAY_MM, 1, 2) = '09') then
    begin
        tmo_TVAC_BON := Trunc(tmo_PYMT_HUND * 0.5);
        if (tem_IN_HOSPI_YM = PAY_YM) then //*지급월(9월)에 입사했을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then
            //* 입사일자가 3일기준 1999.09.14 변경 */
                i_return := 0
            else
                i_return := Trunc(tmo_TVAC_BON / 3);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then
         //*지급월 한달 전에 입사했을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then
            //* 입사일자가 3일기준 1999.09.14 변경 */
                i_return := Trunc(tmo_TVAC_BON / 3)
            else
                i_return := Trunc((tmo_TVAC_BON / 3) * 2);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_2) then
         //*지급월 두달 전에 입사했을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then
            //* 입사일자가 3일기준 1999.09.14 변경 */
                i_return := Trunc((tmo_TVAC_BON / 3) * 2)
            else
                i_return := (tmo_TVAC_BON);
        end
        else //*-------------------------------------------------------*그 이전에 입사했을 때*/
        begin
            i_return := (tmo_TVAC_BON);
        end;
    end
      //* 지급월이 10월이면 */
    else if (Copy(PAY_MM, 1, 2) = '10') then
    begin
        tmo_TVAC_BON := Trunc(tmo_PYMT_HUND * 0.5);
        if (tem_IN_HOSPI_YM = PAY_YM) then
        begin
            if (tem_IN_HOSPI_DD > '03') then
                i_return := 0
            else
                i_return := Trunc(tmo_TVAC_BON / 3);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then
        begin
            if (tem_IN_HOSPI_DD > '03') then
                i_return := Trunc(tmo_TVAC_BON / 3)
            else
                i_return := Trunc((tmo_TVAC_BON / 3) * 2);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_2) then
        begin
            if (tem_IN_HOSPI_DD > '03') then
                i_return := Trunc((tmo_TVAC_BON / 3) * 2)
            else
                i_return := (tmo_TVAC_BON);
        end
        else
        begin
            i_return := (tmo_TVAC_BON);
        end;
    end
    else
        i_return := 0;

   (*
        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '02') or
             (Copy(tsa_JOBTYPE_CD, 1, 2) = '03') or
             (Copy(tsa_JOBTYPE_CD, 1, 2) = '04') then
        begin
             i_return := Trunc(tmo_PYMT_HUND * 0.5);
        end;
   *)
{
    if (Trim(tsa_RET_DT) > '') then //* 퇴직일자가 있고 */
    begin
        if (Copy(tsa_RET_DT, 1, 8) < '19990918') then
        begin
            i_return := 0;
        end;
    end;
}
    if (Trim(tsa_RET_DT) > '') and (Trim(tsa_RET_DT) < PAY_DT) then //* 퇴직일자가 있고 */
    begin
        i_return := 0;
    end;

    i_return := cut_10(i_return + 5);

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
   명절휴가비 구하기 - 일반직

 상근임원(02)및관리부원장(03)과　　
 지급일　현재　3월　이상　재직중인　직원에게　지급하고
 　　　　　　　3월　미만　근무자는　월할계산　지급
<입사３개월미만자　지급안함>
 설날이　속하는　달　400,000원　지급
 추석이　속하는　달　 기본급여의　50%　지급
 *----------------------------------------------------------------------------*}

function fn_get_tvac_bon(): Integer;
var
    i_return: Integer;
begin
    Result := 0;
    i_return := 0;
    i_NTMP1 := 0; //* 근속개월수 산정용  */

   {***    i_NTMP1   =  fn_calc_work_mon(); **}

    if (Copy(KITA1, 1, 1) = '3') or
        (Copy(KITA1, 1, 1) = '5') then
    begin
      //* 지급월이 1월이면 */
        if (Copy(PAY_MM, 1, 2) = '01') then
        begin
            if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981104') then
                i_return := TVAC_BASE_MN;

         //* 당월　3일　이후　입사자　ZERO */
            if (tem_IN_HOSPI_YM = PAY_YM) then
            //* 입사년월이 급여지급월과 같을 때*/
            begin
                if (tem_IN_HOSPI_DD > '03') then
               //* 입사일자가 3일 이후인 경우*/
                    i_return := 0
                else
                    i_return := Trunc(TVAC_BASE_MN / 3);
            end
            //* 전월　3일　이후　입사자　3분의 1 */
            else if (tem_IN_HOSPI_YM = PAY_YM_1) then //* 전월 입사자     */
            begin
                if (tem_IN_HOSPI_DD > '03') then //* 3일 이후 입사자 */
                    i_return := Trunc(TVAC_BASE_MN / 3)
                else
                    i_return := Trunc((TVAC_BASE_MN / 3) * 2);
            end
            //* 전전월　3일　이후　입사자　3분의 2 */
            else if (tem_IN_HOSPI_YM > PAY_YM_2) then //* 전전월 입사자   */
            begin
                if (tem_IN_HOSPI_DD > '03') then //* 3일 이후 입사자 */
                    i_return := Trunc((TVAC_BASE_MN / 3) * 2);
            end;
        end
         //* 지급월이 2월이면 */
        else if (Copy(PAY_MM, 1, 2) = '02') then
        begin
            if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981201') then
                i_return := TVAC_BASE_MN;

         //* IF   PY01-ENTYMD  >   19981130 */
            if (Copy(tsa_IN_HOSPI_DT, 1, 8) > '19981130') then
                i_return := Trunc((TVAC_BASE_MN / 3) * 2);

         //* IF   PY01-ENTYMD  >   19981231 */
            if (Copy(tsa_IN_HOSPI_DT, 1, 8) > '19981231') then
                i_return := Trunc(TVAC_BASE_MN / 3);

            if (Copy(tsa_IN_HOSPI_DT, 1, 8) > '19990130') then
                i_return := 0;
        end
         //* 지급월이 1,2월 외이면 */
        else
            i_return := 0;
    end
    else if (Copy(KITA1, 1, 1) = '4') or
        (Copy(KITA1, 1, 1) = '6') then
    begin
      {**        tmo_TVAC_BON = (INT) ( (tmo_PYMT_HUND / 1.4) * 0.5 );**}
        tmo_TVAC_BON := Trunc(tmo_PYMT_HUND * 0.5);

      // 지급월이 9월이면 */
        if (Copy(PAY_MM, 1, 2) = '09') then
        begin
            if (tem_IN_HOSPI_YM = PAY_YM) then //*지급월(9월)에 입사했을 때*/
            begin
                if (tem_IN_HOSPI_DD > '03') then
               //* 입사일자가 3일기준 1999.09.14 변경 */
                    i_return := 0
                else
                    i_return := Trunc(tmo_TVAC_BON / 3);
            end
            else if (tem_IN_HOSPI_YM = PAY_YM_1) then
            //*지급월 한달 전에 입사했을 때*/
            begin
                if (tem_IN_HOSPI_DD > '03') then
               //* 입사일자가 3일기준 1999.09.14 변경 */
                    i_return := Trunc(tmo_TVAC_BON / 3)
                else
                    i_return := Trunc((tmo_TVAC_BON / 3) * 2);
            end
            else if (tem_IN_HOSPI_YM = PAY_YM_2) then
            //*지급월 두달 전에 입사했을 때*/
            begin
                if (tem_IN_HOSPI_DD > '03') then
               //* 입사일자가 3일기준 1999.09.14 변경 */
                    i_return := Trunc((tmo_TVAC_BON / 3) * 2)
                else
                    i_return := (tmo_TVAC_BON);
            end
            else //*-------------------------------------------------------*그 이전에 입사했을 때*/
            begin
                i_return := (tmo_TVAC_BON);
            end;
        end
         //* 지급월이 10월이면 */
        else if (Copy(PAY_MM, 1, 2) = '10') then
        begin
            if (tem_IN_HOSPI_YM = PAY_YM) then
            begin
                if (tem_IN_HOSPI_DD > '03') then
                    i_return := 0
                else
                    i_return := Trunc(tmo_TVAC_BON / 3);
            end
            else if (tem_IN_HOSPI_YM = PAY_YM_1) then
            begin
                if (tem_IN_HOSPI_DD > '03') then
                    i_return := Trunc(tmo_TVAC_BON / 3)
                else
                    i_return := Trunc((tmo_TVAC_BON / 3) * 2);
            end
            else if (tem_IN_HOSPI_YM = PAY_YM_2) then
            begin
                if (tem_IN_HOSPI_DD > '03') then
                    i_return := Trunc((tmo_TVAC_BON / 3) * 2)
                else
                    i_return := (tmo_TVAC_BON);
            end
            else
            begin
                i_return := (tmo_TVAC_BON);
            end;
        end
        else
            i_return := 0;

        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '02') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '03') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '04') then
        begin
            i_return := Trunc(tmo_PYMT_HUND * 0.5);
        end;

        if (Trim(tsa_RET_DT) > '') then //* 퇴직일자가 있고 */
        begin
            if (Copy(tsa_RET_DT, 1, 8) < '19990918') then
            begin
                i_return := 0;
            end;
        end;
    end;

    i_return := cut_10(i_return + 5);

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *    근태와 관련이 있는 수당항목들을 구한다.                                 *
 *----------------------------------------------------------------------------*}

procedure get_guntae();
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
    Old_Temp: LongInt;
begin
    i_NTMP1 := 0;
    Old_Temp := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
         {******* 전월급여실적으로 통상임금을 구함 *******}
            sSql := ' SELECT /*+ parallel (gbmosalt,6) */    ' +
                '        ISNULL( SUM( PYMT_HUND ), 0 ), ' +
                '        ISNULL( SUM( NORMAL_SAL), 0 )  ' +
                '   FROM GBSASOCT                        ' +
                '  WHERE PY_DT LIKE :PAY_YM_1 || ''%''   ' +
                '    AND PYMT_BON > 0                    ' +
                '    AND ID    =  :tsa_ID                ';
            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM_1').Value := PAY_YM_1 + Copy(PAY_DT, 7, 1);
         //년월일의첫자리까지 체크하는걸로 한다..
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;
            if Fields[1].AsInteger <= 0 then
            begin
            {******* 전월급여실적으로 통상임금을 구함 *******}
                Sql.Clear;
                sSql := ' SELECT /*+ parallel (gbmosalt,6) */    ' +
                    '        ISNULL( SUM( PYMT_HUND ), 0 ), ' +
                    '        ISNULL( SUM( NORMAL_SAL), 0 )  ' +
                    '   FROM GBMOSALT                        ' +
                    '  WHERE PY_DT LIKE :PAY_YM_1 || ''%''   ' +
                    '    AND PYMT_BON > 0                    ' +
                    '    AND PY_CD = ''1''                   ' +
                    // 정상 급여에 대해서만 통상임금을 구한다.
                    // 소급분에 대해서는 GBSASOCT 에서 먼저 구하기 때문에..정상급여만 생각하자. (2009.01.12 김준열.)
                    // 2008년도 12월은 급여가 두번 발생하였고, 소급분급여, 정상급여 두개가 모두 발생하였으므로 예외처리 함.                    
                    '    AND ID    =  :tsa_ID                ';

                Sql.Add(sSql);
                Parameters.ParamByName('PAY_YM_1').Value := PAY_YM_1 + Copy(PAY_DT, 7, 1);
            //년월일의첫자리까지 체크하는걸로 한다..
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                Open;
            end;
            i_NTMP1 := Fields[0].AsInteger;
            Old_Temp := Fields[1].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                i_NORMAL_SAL1 := 0;
            //* 전월급여 실적이 없다면 계산하지 않도록 하기 위해 1999.08.16 */
                wADOQuery.Destroy;
                ShowMessage('전월 본봉 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

   //*전월급여 실적이 없다면 계산하지 않도록 하기 위해 1999.08.16 */
    if (i_NTMP1 < 0) then
      //* 주의!!!!-> 전월급여실적이 없어도 ?SQL_NOT_FOUND로 떨어지지 않음 */
        i_NORMAL_SAL1 := 0
         //* 전월급여 실적이 없다면 계산하지 않도록 하기 위해 1999.08.16 */
    else
        i_NORMAL_SAL1 := Old_Temp;

   //* 휴일근무 수당  */
    tmo_HOLI_ALW := fn_get_holi_alw();

   //* 시간외근무 수당  */
   //2명 정액분...
//    if ((Trim(tsa_ID) <> 'D6007') and (Trim(tsa_ID) <> 'D5004')) then
    if (Trim(tsa_ID) <> 'D5004') then
      //정액 1명...(2007년도 부터는 D5004 한명만..)
        tmo_OT_ALW := fn_get_ot_alw();

   //* 야간근무 수당  */
    tmo_NGT_ALW := fn_get_ngt_alw();

   //* 야간가산수당
   //tmo_OT_TM3   :=   fn_get_ngtOT_alw();
    tmo_COO_TRT_ALW := fn_get_ngtOT_alw();

   //* 통산야간근무 수당  */
    tmo_NNGT_ALW := fn_get_nngt_alw();

   //* 명절근무 수당  */
    tmo_TVAC_WKALW := fn_get_tvac_wkalw();
end;

{*----------------------------------------------------------------------------*
 *   휴일근무 수당 계산                                                       *
 *----------------------------------------------------------------------------*}

function fn_get_holi_alw(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000;

    if (tsa_OT_HOL_WK > 0) then //* 휴일근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;

        i_FTMP1 := ((i_NTMP1 / 23) * 1.5);
      //i_FTMP1 := Trunc((i_NTMP1 / 23) * 1.5)  ;
        i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_HOL_WK);

        i_NTMP1 := KRound(i_NTMP1);
    end;

    i_return := i_NTMP1;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   시간외근무 수당 계산                                                     *
 *----------------------------------------------------------------------------*}

function fn_get_ot_alw(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000;

    if (tsa_OT_OVR_TM > 0) then //* 시간외근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;

        i_FTMP1 := ((i_NTMP1 / 184) * 1.5);
        i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_OVR_TM);

        i_NTMP1 := KRound(i_NTMP1);
    end;

    i_return := i_NTMP1;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   야간근무 수당(시간) 계산                                                       *
 *----------------------------------------------------------------------------*}

function fn_get_ngt_alw(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000;

    if (tsa_OT_NGT_TM > 0) then //* 야간근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;
      //i_FTMP1 := Trunc((i_NTMP1 / 23) * 1.5)  ;
//        i_FTMP1 := ((i_NTMP1 / 23) * 1.5);
        i_FTMP1 := ((i_NTMP1 / 184) * 1.5);
        //2008-04 처음발생할것임. 시간이므로 통상임금/184 로 변경되어야 함.
        i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_NGT_TM);
        i_NTMP1 := KRound(i_NTMP1);
    end;

    i_return := i_NTMP1;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   야간가산 수당 계산                                                       *
 *----------------------------------------------------------------------------*}

function fn_get_ngtOT_alw(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;

    if (tsa_OT_TM3 > 0) then //* 야간근무시간이 있다면 */
    begin
        i_NTMP1 := (6000 * tsa_OT_TM3);
      //i_NTMP1 := ( 36000 * tsa_OT_TM3 );
        i_NTMP1 := cut_10(i_NTMP1 + 5);
    end;
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
///정액임으로 91.2%
    if tsa_NEWSTAFF_YN ='Y' then
             i_NTMP1 := KRound(Trunc(i_NTMP1 * 0.912))
       else
            i_NTMP1 :=i_NTMP1;
///신규직원 기본급 91.2%반영을 위해-end
    Result := i_NTMP1;
end;

{*----------------------------------------------------------------------------*
 *   통상야간근무 수당 계산                                                   *
 *----------------------------------------------------------------------------*}

function fn_get_nngt_alw(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000;

    if (tsa_OT_NORMAL > 0) then //* 통상야간근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;
        i_FTMP1 := (i_NTMP1 / 184) * 0.5;
        i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_NORMAL);
        i_NTMP1 := KRound(i_NTMP1);
    end;
    i_return := i_NTMP1;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   명절근무 수당 계산                                                       *
 *----------------------------------------------------------------------------*}

function fn_get_tvac_wkalw(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000;

    if (tsa_OT_TM1 > 0) then //* 명절근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;
      //i_FTMP1 := Trunc((i_NTMP1  / 184) * 0.5)  ;
        i_FTMP1 := ((i_NTMP1 / 184) * 0.5);
        i_NTMP1 := Trunc(i_FTMP1 * (tsa_OT_TM1));
        i_NTMP1 := KRound(i_NTMP1);
    end;

   //*--<휴일수당　일괄지급>---------------*/
    if (Copy(KITA2, 1, 1) = '5') then
    begin
        if (Copy(tem_IN_HOSPI_MM, 1, 6) = Copy(PAY_MM, 1, 6)) then
         //*지급월에 입사자*/
        begin
            if (Copy(tem_IN_HOSPI_DD, 1, 2) = '01') or
                (tsa_RET_DT > FPAY_DT) then
            begin
            //*-- 근로자의날 근무 여부를 읽어서 지급여부 결정함 --*/
                if (fn_find_maynot(tsa_ID) = FAILURE) then
                begin
                    i_return := i_return + cut_10(Trunc(tmo_NORMAL_SAL / 23
                        * 1.5) + 5);
                end;
            end;
        end
        else
        begin
         //*-- 근로자의날 근무 여부를 읽어서 지급여부 결정함 --*/
            if (fn_find_maynot(tsa_ID) = FAILURE) then
            begin
                i_return := i_return + cut_10(Trunc(tmo_NORMAL_SAL / 23 *
                    1.5) + 5);
            end;
        end;

      //***-- 직종이 감사(02),행정처장(04)는 근로자의 날에 근무했어도 명절근무수당 지급하지 않는다. --***/
        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '02') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '04') then
            i_return := 0;

    end;
    i_return := i_NTMP1 + i_return;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *  근로자의날에 근무했었는지 여부판단                                        *
 *----------------------------------------------------------------------------*}

function fn_find_maynot(code1: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    temp_ID := NULL;

    temp_ID := code1;

    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT   COUNT(*) FROM   GBMAYNOT  ' +
                ' WHERE   YEAR      = :PAY_YYYY   ' +
                '   AND   ID        = :temp_ID   ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YYYY').Value := PAY_YYYY;
            Parameters.ParamByName('temp_ID').Value := temp_ID;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('근로자의날 미근무자 테이블 읽기 ERROR' + #13#10
                    + '[' +
                    E.Message + ']');
                Exit;
            end;
        end;
    end;

    if (i_NTMP1 >= 1) then
        Result := TRUE
    else
        Result := FAILURE;
end;

{*----------------------------------------------------------------------------*
 *   각종　공제액　계산처리 SECTION                                           *
 *                                                                            *
 *      재형저축(근로자장기저축)불입액 공제                                   *
 *      교원공제                                                              *
 *      국민연금                                                              *
 *      마을금고대출상환                                                      *
 *      노조，기숙사비，장기발전공제                                          *
 *      기타공제금                                                            *
 *----------------------------------------------------------------------------*}

procedure fn_calc_gongje();
var
    i_ILGAN, i_base_1: Integer;
    NPY_MON1: string;
begin
    i_ILGAN := 0;
    i_base_1 := 0;
    NPY_MON1 := '';

   //*  재형저축(근로자장기저축)불입액 공제   */
    fn_get_jaejec();

   //*  교원공제금　산정          */
    if (tsa_TEACH_NUM > 0) then
    begin
        tmo_TEACH_MN := fn_get_teacher();
        tmo_TEACH_LND := tsa_TEACH_LND;

        if (Copy(tsa_RET_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
         //***급여월 퇴직자는 교원공제 안한다.***/
            tmo_TEACH_LND := 0;
    end;

   //*  국민연금              */
   //tmo_NPEN_MONY := fn_get_gugmin();
   //*  급여총액에서 의료보험 계산에 포함되지 않는 지급금액을 제하고,
   //                                      의료보험료,등급을 계산한다.  */
   //tmo_CAREINS_MN := fn_get_care();
    tmo_CAREINS_MN := tsa_SPARE_2;
    tmo_NPEN_MONY := tsa_NPEN_MONY;

   //*  마을금고 대출이자     */
    i_ILGAN := ILGAN;
   //20040914 마을금고 상환금액가져오는 것으로 변경....
    tmo_VILBNK_RPY := fn_get_mawul(i_ILGAN);
   //tmo_VILBNK_RPY := fn_get_mawul( i_ILGAN );

   //* 노조비,기숙사비,장기발전,간호협회비,함수회비 등 개인별 공제코드성 공제 */
    get_gETC();

   (*
     //생휴공제
     NPY_MON1 := Copy(get_BeForeMonth('1'), 1, 6);
     i_base_1 := fn_get_bns_ago1(NPY_MON1); // 전월   기본 + 직책 + 별정 합계
     if tsa_OTH_D_MN2 = 0 then
     begin
       if Trim(fn_get_PYS_OT(tsa_ID, PAY_DT)) <> '' then
         tmo_OTH_D_MN2 := KRound(Trunc(i_base_1 * 1 / 30));
     end
     else
       tmo_OTH_D_MN2 := tsa_OTH_D_MN2;
   *)

     //*    기타수당2 =>보건수당 -- 보건수당으로로 할당... 20040901 수정 */
     //tmo_OTH2_ALW := tsa_WOBO_MN;
     //*    보건수당 = 생휴공제으로로 할당... 20051114 수정 */
    if Copy(tsa_SSN, 7, 1) = '2' then
    begin
      //tmo_OTH_D_MN2 := tsa_WOBO_MN;
        if Trim(fn_get_PYS_OT(tsa_ID, PAY_DT)) <> '' then
            tmo_OTH_D_MN2 := tsa_WOBO_MN;
    end;

    tmo_OTH_D_MN1 := tsa_OTH_D_MN1;
   //*      기타공제금액2            AMT(71) 기타공제금액2*/
end;

{*----------------------------------------------------------------------------*
 *   재형저축공제금액을  계산 ( 저축 master )                                 *
 *----------------------------------------------------------------------------*}

procedure fn_get_jaejec();
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;
    i_NTMP4 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT COUNT(*)  FROM GBJAEHYT            ' +
                'WHERE ID = :tsa_ID        ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP3 := Fields[0].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('재형저축공제금액 읽기 ERROR' + #13#10 + '[' +
                    E.Message +
                    ']');
                Exit;
            end;
        end;
    end;

    if (i_NTMP3 = 0) then
    begin
        tmo_JAEH_SVG := 0;
        tmo_WKER_SVG := 0;
    end;

    if (i_NTMP3 > 0) then //*재형저축 사항 있는 자 */
    begin
      //* 종료구분에 'Y'로 셋팅되지 않은 자의 재형저축,장기저축을 읽는다. */
        wADOQuery := TADOQuery.Create(Application);
        wADOQuery.Connection := GBDMS.ADOConnection1;
        wRc := begin_work(wADOQuery);

        with wADOQuery do
        begin
            try
                Sql.Clear;

                sSql := 'SELECT  SUM( CASE SVG_CLS WHEN ''1'' THEN ISNULL(MN_PY_MONY,0)           '
                    +
                    '                          WHEN ''3'' THEN ISNULL(MN_PY_MONY,0)            ' +
                    '                          ELSE 0 END),            ' +
                    '        SUM( CASE SVG_CLS WHEN ''2'' THEN ISNULL(MN_PY_MONY,0)            ' +
                    '                          ELSE 0 END)            ' +
                    '  FROM  GBJAEHYT            ' +
                    'WHERE  ID = :tsa_ID      ' +
                    '  AND  ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''      ';

                Sql.Add(sSql);
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;

                Open;
                i_NTMP1 := Fields[0].AsInteger;
                i_NTMP2 := Fields[0].AsInteger;
            except
                on E: Exception do
                begin
                    wRc := rollback_work(wADOQuery);
                    wADOQuery.Destroy;
                    ShowMessage('재형저축 공제금액 읽기 ERROR' + #13#10 +
                        '[' + E.Message
                        +
                        ']');
                    Exit;
                end;
            end;
        end;

        tmo_JAEH_SVG := i_NTMP1;
        tmo_WKER_SVG := i_NTMP2;

      //*★★★ 재형저축 테이블의 연간불입액(불입총액)을 변경시킴. ★★★*/
      //*★★★  - 개시일과 급여지급일 사이의 개월수 * 월불입액을 연간불입액으로 하되,
      //            개시일을 구할 때는 날짜를 해당월의 '01'일로     ★★★*/
        wRc := begin_work(wADOQuery);
        with wADOQuery do
        begin
            try
                Close;

                Sql.Clear;

                sSql := 'UPDATE  GBJAEHYT           ' +
                    ' SET  YR_PY_MONY = DATEDIFF(DAY, CONVERT(DATE,SUBSTRING( PY_SDT,1,6) || ''01'',112),CONVERT(DATE,SUBSTRING(:PAY_DT,1,6) || ''01'',112))            ' +
                    '                          * ( :tmo_JAEH_SVG + :tmo_WKER_SVG )            ' +
                    'WHERE  ID = :tsa_ID      ' +
                    '  AND  ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''      ';

                Sql.Add(sSql);
                Parameters.ParamByName('PAY_DT').Value := PAY_DT;
                Parameters.ParamByName('tmo_JAEH_SVG').Value :=
                    tmo_JAEH_SVG;
                Parameters.ParamByName('tmo_WKER_SVG').Value :=
                    tmo_WKER_SVG;
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;

                ExecSql;
                wRc := commit_work(wADOQuery);
            except
                on E: Exception do
                begin
                    wRc := rollback_work(wADOQuery);
                    wADOQuery.Destroy;
                    ShowMessage('재형저축 공제금액 UPDATE ERROR' + #13#10 +
                        '[' + E.Message
                        + ']');
                    Exit;
                end;
            end;
        end;
        wRc := commit_work(wADOQuery);
        wADOQuery.Destroy;
    end;
end;

{*----------------------------------------------------------------------------*
 *   개인별 공제사항을 공제한다.( 개인별 공제 )                               *
 *----------------------------------------------------------------------------*}

procedure get_gETC();
begin
    if Check_UnFree = 1 then
        get_gUNFEE(); //* 노조회비 공제   */

   //* 기숙사비 공제     */
    if (Length(tsa_DON_DEDCD) > 0) then
    begin
        tmo_DON_DED := fn_get_pynmmt('TY', tsa_DON_DEDCD);
    end;

   //* 장기발전기금 공제 */
    if (tsa_LFUND_DEDCD <> '') then
    begin
        tmo_LFUND_DED := fn_get_pynmmt('T1', tsa_LFUND_DEDCD);
    end;

    // 2006-08-01 후원회비로 전환....
    if GIVEN_KIND = '1' then
        tmo_LFUND_DED := Get_Givenvalue_Return(tsa_ID, PAY_DT)
    else
        tmo_LFUND_DED := 0;

   //* 간호협회비 공제   */
    if (Length(tsa_ASCN_DEDCD) > 0) then
    begin
        tmo_ASCN_DED := fn_get_pynmmt('TZ', tsa_ASCN_DEDCD);
    end;

   //* 함춘회비 공제   */
   //tmo_HAMSU_DED := fn_get_pynmmt('T3',tsa_HAMSU_DEDCD );
    tmo_HAMSU_DED := tsa_HAMSU_DED;

   //* 주차요금 공제   */
    tmo_PARKI_DED := fn_get_pynmmt('T2', tsa_PARKI_DEDCD);

   //* 은행대출금 공제  -수정요망 */
    tmo_BNKLN_DED := fn_get_pynmmt('', tsa_BNKLN_DEDCD);

    tmo_DONAT_MONY := get_gDONAT(); //*  기부금　１％공제  */

    get_gILBAN(); //*  일반    １％공제  */

    if (tsa_ABS_DAYS <= 0) then //*  결근일이 없다면 */
        tmo_PYMT_BON := tmo_PYMT_HUND //* 본봉 = 본봉100% */
    else
        tmo_PYMT_BON := fn_get_absent();
end;

{*----------------------------------------------------------------------------*
    노조회비 공제
*-----------------------------------------------------------------------------*}

procedure get_gUNFEE();
begin
   //* 노조비공제코드에 T로 입력되어 있는 직원은 본봉100%의 0.015%를 공제함 */
    if (Copy(tsa_UNFEE_DEDCD, 1, 1) = 'T') then
    begin
        tmo_UNFEE_DED := KRound(Trunc(tmo_PYMT_BON * 0.015));
      //tmo_UNFEE_DED := cut_10( Trunc(tmo_PYMT_HUND * 0.015) ) ;
    end;
end;

{*----------------------------------------------------------------------------*
   일반１％공제　　IF      ACC-KITA1       =    2
*-----------------------------------------------------------------------------*}

function get_gILBAN(): Integer;
begin
   //* 기타지급 코드에 2로 입력면 모든 직원은 본봉100%의 0.01%를 공제함 */
    if (KITA1 = '2') then
    begin
        tmo_OTH_TENNIS := cut_10(Trunc(tmo_PYMT_HUND * 0.01));
        tmo_OTH_DR := cut_10(Trunc(tmo_PYMT_HUND * 0.01));
        tmo_OTH_INLAB := cut_10(Trunc(tmo_PYMT_HUND * 0.01));
    end;
    Result := SUCCESS;
end;

{*----------------------------------------------------------------------------*
 *   결근자 본봉계산                                                          *
 *----------------------------------------------------------------------------*}

function fn_get_absent(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    i_NTMP1 := Trunc(tmo_PYMT_HUND / 60);
    i_NTMP1 := (i_NTMP1 * tsa_ABS_DAYS);
    i_NTMP1 := cut_10(i_NTMP1);

    i_NTMP2 := Trunc(tmo_PYMT_HUND * 0.1);

    if (i_NTMP1 > i_NTMP2) then
        i_return := (tmo_PYMT_BON - i_NTMP2)
    else
        i_return := (tmo_PYMT_BON - i_NTMP1);
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *      상여금 계산                                                           *
 *----------------------------------------------------------------------------*}

function fn_calc_bonus(): Integer;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;
    if ((PAY_MM <> '01')) then
    begin
        if (tsa_ABS_DAYS > 0) then // 결근일수
        begin
            i_NTMP1 := (tmo_PYMT_BON); //본봉
            i_NTMP2 := cut_10(tmo_PYMT_BON + 5);
        end
        else
        begin
         //i_NTMP1 :=  ( tmo_PYMT_HUND );   ////*    본봉 = 직무급 본봉 + 호봉급 본봉    */
         //i_NTMP2 :=  cut_10( tmo_PYMT_HUND + 5 );
            i_NTMP1 := (tmo_PYMT_BON);
         ////*    본봉 = 직무급 본봉 + 호봉급 본봉    */
            i_NTMP2 := cut_10(tmo_PYMT_BON + 5);
        end;

        i_NTMP1 := i_NTMP1 + (tmo_DUTY_ALW + tmo_SP_C_ALW);
      //*직책수당과 별정직책수당을 더해야 함*/

        i_NTMP3 := Trunc(i_NTMP1 * StrToInt(SPC_RATE) / 100);
      {
      일반상여는  3,6,9,10,12
      특별상여는  7
      가계지원비  2,4,5,8,11
      }

        if ((PAY_MM = '03') or (PAY_MM = '06') or
            (PAY_MM = '09') or (PAY_MM = '10') or
            (PAY_MM = '12')) then
        begin
            fn_calc_bns_1();
        end
        else if ((PAY_MM = '02') or (PAY_MM = '04') or
                (PAY_MM = '05') or (PAY_MM = '08') or
                (PAY_MM = '11')) then
        begin
            tmo_PTRAIN_MN := i_NTMP2;
            fn_calc_bns_3();
        end
        else if (PAY_MM = '07') then
        begin
            tmo_SPC_BNS := i_NTMP1;
            fn_calc_bns_2();
        end;
    end;
    Result := 0;
end;

{*----------------------------------------------------------------------------*
 *   일반상여　　계산처리(3,6,9,10,12월）                                        *
 *----------------------------------------------------------------------------*}

procedure fn_calc_bns_1();
var
    Work_Month, Total_bns, i_base_0, i_base_1, i_base_2: Integer;
    NPY_MON1, NPY_MON2: string;
    wk_day, tot_day: Integer;
    prate: Real;
begin
    i_base_0 := 0; //* i_base_0 -> 급여지급월 금액       */
    i_base_1 := 0; //* i_base_1 -> 급여 지급 전월 금액   */
    i_base_2 := 0;
    Total_bns := 0;
    NPY_MON1 := '';
    NPY_MON2 := '';
    if ((PAY_MM = '03') or (PAY_MM = '06') or
        (PAY_MM = '09') or (PAY_MM = '10') or
        (PAY_MM = '12')) then
    begin
        Work_Month := 0; //* 근속개월수 산정용  */
        Work_Month := fn_calc_work_mon(); //* 근속개월 산정용 함수로 */

        tsa_WK_OTH1_MDT := get_NextDay(tsa_WK_OTH1_FDT, '59');

        if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
        begin
            i_base_0 := (tmo_PYMT_HUND);
            i_base_0 := (i_base_0 + tmo_DUTY_ALW); //* 급여지급월 금액  직책  */
        end
        else if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            i_base_0 := tmo_PYMT_HUND;
        end
        else if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6))
                                             and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
        begin
            wk_day := StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
            tot_day := 30;
            prate := (wk_day / tot_day);
            tmo_PYMT_HUND := cut_10(Trunc(tmo_PYMT_HUND * prate) + 5);
            i_base_0 := tmo_PYMT_HUND;
        end
        else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
            tot_day := 30;
            prate := (wk_day / tot_day);
            tmo_PYMT_HUND := cut_10(Trunc(tmo_PYMT_HUND * prate) + 5);
            i_base_0 := tmo_PYMT_HUND;
        end
        else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
            tot_day := 30;
            prate := (wk_day / tot_day);
            tmo_PYMT_HUND := cut_10(Trunc(tmo_PYMT_HUND * prate) + 5);
            i_base_0 := tmo_PYMT_HUND;
        end

{
        else if (Trim(tsa_WK_SUS_CLS) = '1301') then
        begin
            if (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
            begin
                 if (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                 begin
                      // 산전후휴가 60-90일 사이에 급여가 지급되는 사람에 대해서 상여가 발생할 경우 본봉100% 로 계산한다.
                      // 결국, 산전후 휴가 끝나는 일자와 육아휴직이 같은 달에 있을경우.
                      // 기본급은 0 이지만 상여를 계산하기 위한 기본급은 본봉100% 로 계산한다.  2008-12-10 김준열
                      // tmo_PYMT_BON := 0;
                      // i_base_0 := tmo_PYMT_BON;
                       tmo_PYMT_BON := 0;
                       i_base_0 := tmo_PYMT_HUND;
                 end
                 else if (Copy(tsa_WK_SUS_FDT, 1, 6) > Copy(tsa_WK_OTH1_TDT, 1, 6)) and (Copy(tsa_WK_SUS_FDT, 7, 2) <> '01') then
                 begin
                      wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
                      tot_day := 30;
                      prate := (wk_day / tot_day);
                      tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
                      i_base_0 := tmo_PYMT_BON;
                     // 기본급은......상여쪽에서 먼저 구해서...상여를 계산한 후 일할계산 부분에서는 따로 계산하지 않기로 한다.
                 end;
            end
       end
}

        else if (Trim(tsa_WK_SUS_CLS) = '1302') then
        begin
            tot_day := 30;
            if (tsa_WK_SUS_FDT < FPAY_DT) and (tsa_WK_SUS_TDT > TPAY_DT) and (PAY_DT > tsa_WK_SUS_FDT) and (PAY_DT < tsa_WK_SUS_TDT) then
            begin
//                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * 0.8) + 5);
                i_base_0 := cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * 0.8) + 5);
            end
            else if Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6) then
            begin
                wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
                prate := (wk_day / tot_day);
                i_base_0 := cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
                wk_day := 30 - wk_day;
                prate := (wk_day / tot_day);
                i_base_0 := i_base_0 + cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate * 0.8) + 5);
            end
            else if Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6) then
            begin
                wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
                prate := (wk_day / tot_day);
                i_base_0 := cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
                wk_day := 30 - wk_day;
                prate := (wk_day / tot_day);
                i_base_0 := i_base_0 + cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate * 0.8) + 5);
            end
            else
            begin
                i_base_0 := (tmo_PYMT_BON);
              //20050315 별정은 빼기로 결정이 났당... 딴말하기 없기..
                i_base_0 := (i_base_0 + tmo_DUTY_ALW); //* 급여지급월 금액  직책  */
            end;
        end

/////2009.12.14 -start
////정기상여는 기본적 본봉으로 계산한다.(산전후 휴가,질병휴직 0214,1301제외)
////의원휴직(1311)은 본봉을 기준으로 월할계산한다.
//// D1012김계영 2009.12.21 의원휴직시작  2009.12.17급여일  20일치에 대한 상여발생


     else if (Trim(tsa_WK_SUS_CLS) = '1311') then
        begin
            tot_day := 30;
           if (tsa_WK_SUS_FDT < FPAY_DT) and (tsa_WK_SUS_TDT > TPAY_DT) and (PAY_DT > tsa_WK_SUS_FDT) and (PAY_DT < tsa_WK_SUS_TDT) then
            begin
                i_base_0 := cut_10(Trunc(tmo_PYMT_BON + tmo_DUTY_ALW) + 5);
            end
////2010.01.12 의원휴직이면서 휴직시작일이 급여일하고 같을때  -start

           else if (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
               Begin
                If     (tsa_WK_SUS_FDT  < PAY_DT) then
                  begin
                      wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
                      wk_day := 30 - wk_day;
                      prate := (wk_day / tot_day);
                      i_base_0 :=  cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
                  end
                Else
                  begin
                      wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2))+1 ;
                      wk_day := 30 - wk_day;
                      prate := (wk_day / tot_day);
                      i_base_0 := cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
                  end ;
                End
////2010.01.12 의원휴직이면서 휴직시작일이 급여일하고 같을때  -end


////2010.01.12 의원휴직이면서 휴직종료일일이 급여일하고 같을때  -start
//종료일은 급여월과 비교할 필요없다.어차피 그달에서 일한것 만큼 주니까
           else if (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
               Begin
                  begin
                      wk_day := StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2)) ;
                      wk_day := 30 - wk_day;
                     prate := (wk_day / tot_day);
                      i_base_0 := cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
                  end
              End
////2010.01.12 의원휴직이면서 휴직종료일일이 급여일하고 같을때  end

           else
             begin
                i_base_0 := (tmo_PYMT_BON);
              //20050315 별정은 빼기로 결정이 났당... 딴말하기 없기..
                i_base_0 := (i_base_0 + tmo_DUTY_ALW); //* 급여지급월 금액  직책  */
            end;
        end




{/////2009.12.14 -start
////정기상여는 기본적 본봉으로 계산한다.(산전후 휴가,질병휴직 0214,1301제외)
////의원휴직(1311)은 본봉을 기준으로 월할계산한다.
//// D1012김계영 2009.12.21 의원휴직시작  2009.12.17급여일  20일치에 대한 상여발생

    else if (Trim(tsa_WK_SUS_CLS) = '1311') then
        begin
            tot_day := 30;
            if (tsa_WK_SUS_FDT < FPAY_DT) and (tsa_WK_SUS_TDT > TPAY_DT) and (PAY_DT > tsa_WK_SUS_FDT) and (PAY_DT < tsa_WK_SUS_TDT) then
            begin
                i_base_0 := cut_10(Trunc(tmo_PYMT_BON + tmo_DUTY_ALW) + 5);
            end
            else if (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6))  and (tsa_WK_SUS_FDT  < PAY_DT) then
            begin
                wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
                prate := (wk_day / tot_day);
                i_base_0 := cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
                wk_day := 30 - wk_day;
                prate := (wk_day / tot_day);
                i_base_0 := i_base_0 + cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
            end
            else if Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6) then
            begin
                wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
                prate := (wk_day / tot_day);
                i_base_0 := cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
                wk_day := 30 - wk_day;
                prate := (wk_day / tot_day);
                i_base_0 := i_base_0 + cut_10(Trunc((tmo_PYMT_BON + tmo_DUTY_ALW) * prate) + 5);
            end
            else if  ((tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')
                     and(tsa_WK_SUS_FDT  >= PAY_DT)) then
             begin
               tot_day := 30;
               prate := ((30 -(30 -StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) + 1)) / tot_day);
                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
                i_base_0 := tmo_PYMT_BON;
             end
            else
             begin
                i_base_0 := (tmo_PYMT_BON);
              //20050315 별정은 빼기로 결정이 났당... 딴말하기 없기..
                i_base_0 := (i_base_0 + tmo_DUTY_ALW); //* 급여지급월 금액  직책  */
            end;
        end

/////2009.12.14 -end}


        else
        begin
            i_base_0 := (tmo_PYMT_BON);
          //20050315 별정은 빼기로 결정이 났당... 딴말하기 없기..
            i_base_0 := (i_base_0 + tmo_DUTY_ALW); //* 급여지급월 금액  직책  */
        end;


        i_base_1 := fn_get_bns_ago(get_BeForeMonth('1'));
      // 전월   기본 + 직책 + 별정 합계

        if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_YM_1, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
        begin
            i_base_1 := i_base_1;
        end
        else if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_YM_1, 1, 6)) then
        begin
            i_base_1 := i_base_1;
        end
        else if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_YM_1, 1, 6))
                                             and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
        begin
            wk_day := StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
            tot_day := 30;
            prate := (wk_day / tot_day);
            i_base_1 := cut_10(Trunc(i_base_1 * prate) + 5);
        end
        else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_YM_1, 1, 6)) then
        begin
            wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
            tot_day := 30;
            prate := (wk_day / tot_day);
            i_base_1 := cut_10(Trunc(i_base_1 * prate) + 5);
        end
        else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_YM_1, 1, 6)) then
        begin
            wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
            tot_day := 30;
            prate := (wk_day / tot_day);
            i_base_1 := cut_10(Trunc(i_base_1 * prate) + 5);
        end
        else
        begin
            i_base_1 := i_base_1;
        end;


        i_base_2 := fn_get_bns_ago(get_BeForeMonth('2'));
      // 전전월 기본 + 직책 + 별정 합계


        if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_YM_2, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
        begin
            i_base_2 := i_base_2;
        end
        else if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_YM_2, 1, 6)) then
        begin
            i_base_2 := i_base_2;
        end
        else if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_YM_2, 1, 6))
                                             and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
        begin
            wk_day := StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
            tot_day := 30;
            prate := (wk_day / tot_day);
            i_base_2 := cut_10(Trunc(i_base_2 * prate) + 5);
        end
        else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_YM_2, 1, 6)) then
        begin
            wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
            tot_day := 30;
            prate := (wk_day / tot_day);
            i_base_2 := cut_10(Trunc(i_base_2 * prate) + 5);
        end
        else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_YM_2, 1, 6)) then
        begin
            wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
            tot_day := 30;
            prate := (wk_day / tot_day);
            i_base_2 := cut_10(Trunc(i_base_2 * prate) + 5);
        end
        else
        begin
            i_base_2 := i_base_2;
        end;


        Total_bns := i_base_0 + i_base_1 + i_base_2;

      /// (급여지급월 금액 + 직책 + 별정직책)에 연 250% 상여금지급인데 각 월에 50%씩 지급한다.
        tmo_BNS := KRound(Trunc(Total_bns / 6));


{
        i_base_0 := (tmo_PYMT_BON);
      //20050315 별정은 빼기로 결정이 났당... 딴말하기 없기..
        i_base_0 := (i_base_0 + tmo_DUTY_ALW); //* 급여지급월 금액  직책  */

      // 상여게산 로직 변경
      // KRound(((현월 기본급 + 직책수당 + 별정수당) + (전월 기본급 + 직책수당 + 별정수당) + (전전월 기본급 + 직책수당 + 별정수당)) / 6)
      //NPY_MON1 := Copy(get_BeForeMonth('1'), 1, 6);
      //NPY_MON2 := Copy(get_BeForeMonth('2'), 1, 6);
        i_base_1 := fn_get_bns_ago(get_BeForeMonth('1'));
      // 전월   기본 + 직책 + 별정 합계
        i_base_2 := fn_get_bns_ago(get_BeForeMonth('2'));
      // 전전월 기본 + 직책 + 별정 합계

        Total_bns := i_base_0 + i_base_1 + i_base_2;

      /// (급여지급월 금액 + 직책 + 별정직책)에 연 250% 상여금지급인데 각 월에 50%씩 지급한다.
        tmo_BNS := KRound(Trunc(Total_bns / 6));
}
      ///20041020 신정선 담당자 확인 근속개월 필요없음..
     (*
           if ( Work_Month < 3 ) then  //* 3개월미만 월할 계산  */
             tmo_BNS :=  KRound(Trunc( (tmo_BNS ) * (Work_Month / 3)));
     *)

        if (Trim(tsa_RET_DT) > '') then
        begin
            if (Copy(tsa_RET_DT, 1, 8) < '19990915') then
            begin
                i_base_0 := KRound(Trunc(tmo_BNS / 5 * 2));
            end;
        end;
        tmo_BNS := cut_10(tmo_BNS + 5)
    end;
end;

function fn_get_bns_ago1(mon: string): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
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

         //* 전월 월별급여에서 상여기초금액을 찾는다. */
            sSql := 'select   /*+ parallel (gbmosalt,6) */                                      '
                +
                '           SUM( PYMT_HUND)   ' +
            //'           SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_HUND END )   '+
            '    from   GBMOSALT                                                        ' +
                '   where   PY_DT  LIKE  :tem_YM || ''%''                                   ' +
                '  AND   ID  IN (    :tsa_ID,:tsa_OLD_ID )      ';

            Sql.Add(sSql);
            Parameters.ParamByName('tem_YM').Value := tem_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Parameters.ParamByName('tsa_OLD_ID').Value := tsa_OLD_ID;
            Open;
            i_NTMP1 := Fields[0].AsInteger;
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

{*------------------------------------------------------------------------------------------------*
 *   특정 개월전 상여기초액 구하기 (추후 소급계산 처리 완료시 소급파일 읽는 부분 염두에 두어야 함.*
 *------------------------------------------------------------------------------------------------*}

function fn_get_bns_ago(mon: string): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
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

//2009.09.15 사용 D6024
///   if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
      if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and
           ((Trim(tsa_WK_SUS_CLS) = '') or  ((Trim(tsa_WK_SUS_CLS) <> '') and (Copy(tsa_WK_SUS_TDT, 1, 6) < tem_YM))))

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
//2009.09.15 사용 D6024
//if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
                 if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4))
                 and     ((Trim(tsa_WK_SUS_CLS) = '') or  ((Trim(tsa_WK_SUS_CLS) <> '') and (Copy(tsa_WK_SUS_TDT, 1, 6) < tem_YM))))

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

//2009.09.15 사용 D6024
//if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') )
         if ( (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and
              ((Trim(tsa_WK_SUS_CLS) = '') or  ((Trim(tsa_WK_SUS_CLS) <> '') and (Copy(tsa_WK_SUS_TDT, 1, 6) < tem_YM))))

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

{*----------------------------------------------------------------------------*
 *   특별상여　　계산처리(7월)                                                *
 *    １년이상근무자＝１００％                                                *
 *    ３개월－１년　＝５０％                                                  *
 *    ３개월미만　　＝지급안함                                                *
 *----------------------------------------------------------------------------*}

procedure fn_calc_bns_2();
begin
    i_NTMP1 := 0; //* 근속개월수 산정용  */

    i_NTMP1 := fn_calc_work_mon(); //* 근속개월 산정용 함수로 */

    if Copy(PAY_DT, 1, 6) = Copy(tsa_IN_HOSPI_DT, 1, 6) then
    begin
      i_NTMP1 := 0;
    end
    else
    begin
      if Copy(PAY_DT, 7, 2) < Copy(tsa_IN_HOSPI_DT, 7, 2) then
      begin
         i_NTMP1 := i_NTMP1 - 1;
      end
      else
      begin
         i_NTMP1 := i_NTMP1;
      end;
    end;    

    if (i_NTMP1 < 3) then //* 3개월미만 근속자이면 지급안함 */
        tmo_SPC_BNS := 0
    else if (i_NTMP1 >= 3) and (i_NTMP1 < 12) then
      //* 3개월이상, 1년 미만 근속자이면 50% 지급*/
        tmo_SPC_BNS := Trunc(tmo_SPC_BNS * 0.5);

    tmo_SPC_BNS := cut_10((tmo_SPC_BNS) + 5); //* 10원 미만 절사처리  */

   //*★ 급여지급일 이전 퇴직자는 특별상여지급 안한다.  ★*/
    if (Trim(tsa_RET_DT) > '') and (PAY_DT > tsa_RET_DT) then
        tmo_SPC_BNS := 0;

   //*★ 급여지급일 이전 휴직자는 퇴직과 마찬가지의 형태로 특별상여지급 안한다.  ★*/
   {
    if (Trim(tsa_WK_SUS_CLS) > '') and (PAY_DT > tsa_WK_SUS_FDT) then
        tmo_SPC_BNS := 0;
   }

end;

{*----------------------------------------------------------------------------*
 *   가계지원비　계산처리(2,4,5,8,11월)                                       *
 *----------   96.1.1 이후　--------------------------------------------------*
 *   재직기간이　３월　미만인　자에게는　월할계산                             *
 *   재직기간계산　잔여일수　15일　이상은　1월로 계산                         *
 *                           15일　미만은　계산하지아니함．                   *
 *   당월　3일　이후　입사자　ZERO.                                           *
 *   전월　3일　이후　입사자　１／３．                                        *
 * 전전월　3일　이후　입사자　２／３．                                        *
 * 전전월　4일　이전　입사자　100% 지급．                                     *
 *----------------------------------------------------------------------------*}

procedure fn_calc_bns_3();
begin
    i_NTMP1 := 0; //* 근속개월수 산정용  */

    case (StrToInt(PAY_MM)) of //* 지급월별로 다른 처리 */
        2, 4, 5, 8, 11:
            begin
{
                if (Trim(tsa_WK_SUS_CLS) = '1301') or (Trim(tsa_WK_SUS_CLS) = '1311') then
                // 간병휴직도 포함할것 (D3802 발생...2007-06-11 수정)
                begin
                    if (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                    begin
                        if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) < 15 then
                          tmo_PTRAIN_MN := 0
                        else
                          tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3);
                    end
                    else if Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM_1 then //* 전월 입사자     */
                    begin
               //if (tem_IN_HOSPI_DD > '17') then //* 3일 이후 입사자 */
                        if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) < 15 then
                          tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3)
                        else
                          tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                        end
                    else if Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM_2 then
                   //* 전전월 입사자   */
                    begin
                        if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) < 15 then
                        begin
                      // if (tem_IN_HOSPI_DD < '17') then //* 3일 이후 입사자 */
                          tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                        end;
                    end;
                tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN / 2) + 5);
                end
}
//                else
//                begin
              //tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN / 2) + 5);
                    if (tem_IN_HOSPI_YM = PAY_YM) then
                   //* 입사년월이 급여지급월과 같을 때*/
                    begin
                        if (StrToInt(Copy(PAY_DT, 7, 2)) - StrToInt(tem_IN_HOSPI_DD) + 1) < 15 then
                            tmo_PTRAIN_MN := 0
                        else
                            tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3);
                    end
                    else if (tem_IN_HOSPI_YM = PAY_YM_1) then //* 전월 입사자     */
                    begin
                        if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
                        begin
                            if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                            begin
                               tmo_PTRAIN_MN := 0
                            end
                            else
                            begin
                               tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3);
                            end;
                        end
                        else
                        begin
                            if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                            begin
                               tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3);
                            end
                            else
                            begin
                               tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                            end;
                        end;
                    end
                    else if (tem_IN_HOSPI_YM = PAY_YM_2) then
                   //* 전전월 입사자   */
                    begin
                        if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
                        begin
                            if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                            begin
                               tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3);
                            end
                            else
                            begin
                               tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                            end;
                        end
                        else
                        begin
                            if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                            begin
                               tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                            end;
                        end;
                    end;
                    tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN / 2) + 5);
//                end;
            end;
{
              if (Trim(tsa_WK_SUS_CLS) = '1301') or (Trim(tsa_WK_SUS_CLS) = '1311') then
              // 간병휴직도 포함할것 (D3802 발생...2007-06-11 수정)
              begin
                if (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                begin
                  if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 8))) < 15 then
                      tmo_PTRAIN_MN := 0
                  else
                      tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3);
                end
                else if Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM_1 then //* 전월 입사자     */
                begin
               //if (tem_IN_HOSPI_DD > '17') then //* 3일 이후 입사자 */
                  if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 8))) < 15 then
                      tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3)
                  else
                      tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                end
                else if Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM_2 then
               //* 전전월 입사자   */
                begin
                  if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 8))) < 15 then
                  begin
                  // if (tem_IN_HOSPI_DD < '17') then //* 3일 이후 입사자 */
                      tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                  end;
                end;
                tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN / 2) + 5);
              end
              else
              begin
              //tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN / 2) + 5);
                  if (tem_IN_HOSPI_YM = PAY_YM) then
                 //* 입사년월이 급여지급월과 같을 때*/
                  begin
                 //if (tem_IN_HOSPI_DD > '17') then //* 입사일자가 3일 이후인 경우*/
                      if (17 - StrToInt(tem_IN_HOSPI_DD)) < 15 then
                          tmo_PTRAIN_MN := 0
                      else
                          tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3);
                  end
                  else if (tem_IN_HOSPI_YM = PAY_YM_1) then //* 전월 입사자     */
                  begin
                 //if (tem_IN_HOSPI_DD > '17') then //* 3일 이후 입사자 */
                      if (17 - StrToInt(tem_IN_HOSPI_DD)) < 15 then
                          tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN / 3)
                      else
                          tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                  end
                  else if (tem_IN_HOSPI_YM = PAY_YM_2) then
                 //* 전전월 입사자   */
                  begin
                      if (17 - StrToInt(tem_IN_HOSPI_DD)) < 15 then
                      begin
                    // if (tem_IN_HOSPI_DD < '17') then //* 3일 이후 입사자 */
                          tmo_PTRAIN_MN := (Trunc(tmo_PTRAIN_MN / 3) * 2);
                      end;
                  end;
                  tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN / 2) + 5);
              end;
            end;
}
    else
        tmo_PTRAIN_MN := 0
    end;

    // 가계지원비,효도휴가비,대민지원비는 급여 당일에 재직한 사람에 대해서만.. 지급한다.
    // 2006-08-14 확인...
    if (Trim(tsa_RET_DT) <> '') then
    begin
        if (PAY_DT > tsa_RET_DT) then //* 급여월 이전 퇴직자는 0원 */
            tmo_PTRAIN_MN := 0;
    end;
end;

{*----------------------------------------------------------------------------*
 *     비정규상여금(기본급여의　지급율분）                                    *
 *----------------------------------------------------------------------------*}

procedure fn_calc_bns_5();
begin
    if (tem_IN_HOSPI_YM = PAY_YM) then //* 입사년월이 급여지급월과 같을 때*/
    begin
        if (tem_IN_HOSPI_DD > '03') then //* 입사일자가 3일 이후인 경우*/
            tmo_INCNTIV := 0
        else
            tmo_INCNTIV := Trunc(tmo_INCNTIV / 3);
    end
    else if (tem_IN_HOSPI_YM = PAY_YM_1) then //* 전월 입사자     */
    begin
        if (tem_IN_HOSPI_DD > '03') then //* 3일 이후 입사자 */
            tmo_INCNTIV := Trunc(tmo_INCNTIV / 3)
        else
            tmo_INCNTIV := (Trunc(tmo_INCNTIV / 3) * 2);
    end
    else if (tem_IN_HOSPI_YM = PAY_YM_2) then //* 전전월 입사자   */
    begin
        if (tem_IN_HOSPI_DD > '03') then //* 3일 이후 입사자 */
            tmo_INCNTIV := (Trunc(tmo_INCNTIV / 3) * 2);
    end;

    tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV / 2) + 5);

    if (Trim(tsa_RET_DT) <> '') then
    begin
        if (PAY_DT > tsa_RET_DT) then //* 급여월 이전 퇴직자는 0원 */
            tmo_INCNTIV := 0;
    end;
end;

{*----------------------------------------------------------------------------*
 * 기타 계산처리                                                              *
 *----------------------------------------------------------------------------*}

procedure fn_calc_kita();
var
    wk_day, tot_day: Integer;
    prate: Real;
    i_base_0, i_base_1: Integer;
begin

   {*--------------------------------------------------------------------*
   * 감봉，대기자　급여처리                                              *
   *  １．고정급여，상여금，특별상여금，체력단련비 장기근속수당　９０％．*
   *　２．특근수당，복리후생적급여（급식，교통，학자금）１００％　　　   *
   *---------------------------------------------------------------------*}
    if ((Trim(tsa_WK_CUT_CLS) <> '') or //감봉
        (Trim(tsa_WK_SSP_CLS) <> '')) then //정직
    begin
      //* 상여,특별상여,체력단련비,정근수당,성과급의 90% */
        if ((Trim(tsa_WK_CUT_TDT) > PAY_DT) or
            (Trim(tsa_WK_SSP_TDT) > PAY_DT)) then
        begin
            tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * 0.9) + 5); //*02*/
            tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * 0.9) + 5); //*03*/
            tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * 0.9) + 5); //*04*/
            tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * 0.9) + 5); //*05*/
            tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * 0.9) + 5); //*06*/
            tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * 0.9) + 5); //*07*/
            tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * 0.9) + 5); //*08*/
            tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * 0.9) + 5); //*09*/
            tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * 0.9) + 5); //**/
            tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * 0.9) + 5); //**/
            tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * 0.9) + 5); //*10*/
            tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * 0.9) + 5); //*11*/
         //tmo_LDR_ALW    := cut_10( Trunc( tmo_LDR_ALW    * 0.9 ) + 5  ); //*12*/
            tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * 0.9) + 5); //*13*/
            tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * 0.9) + 5); //*14*/
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * 0.9) + 5); //*15*/

            tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * 0.9) + 5); //*18*/
            tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * 0.9) + 5); //*19*/
            tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * 0.9) + 5); //*20*/
            //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * 0.9) + 5); //*21*/
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * 0.9) + 5); //*22*/
            tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * 0.9) + 5); //*23*/
            tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * 0.9) + 5); //*24*/

            tmo_BNS := cut_10(Trunc(tmo_BNS * 0.9) + 5); //*34*/
            tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * 0.9) + 5); //*35*/
            tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * 0.9) + 5); //*36*/
            tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * 0.9) + 5); //*37*/
            tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * 0.9) + 5); //*38*/

            tmo_PRMT_ALW := 0; //*업무보조비    */
            tmo_SP_P_ALW := 0; //*별정업무보조비*/
            tmo_PTM_OTPY := 0; //*시간제ＯＴ수당*/
            tmo_NOREST_ALW := 0; //*연월차수당    */
        end;
    end;


   {*--------------------------------------------------------------------*
   *   업무상병가처리(휴직) 질병휴직(1302),결핵휴직(1309)
   *  １．기본급,상여급,특수급여만 80% 지급..(복리후생비 지급 안함)      *
   *  ２．이외　ＺＥＲＯ．                                               *
   *---------------------------------------------------------------------*}

    if (Trim(tsa_WK_SUS_CLS) = '1302') then
    begin
        i_base_0 := 0;
        tot_day := 30;
        if (tsa_WK_SUS_FDT < FPAY_DT) and (tsa_WK_SUS_TDT > TPAY_DT) and (PAY_DT > tsa_WK_SUS_FDT) and (PAY_DT < tsa_WK_SUS_TDT) then
        // 2009.08.13 질병휴직자에 대해서는 기본급, 상여, 장기근속 까지만 나간다. 나머지 복리후생성 수당은 모두 나가면 안된다. (김준열..)
        begin
          tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * 0.8) + 5); //*02*/
          tmo_JOB_ALW := 0; //*04*/
          tmo_TRT_ALW := 0; //*05*/
          tmo_PRTRT_ALW := 0; //*06*/
          tmo_TECH_ALW := 0; //*07*/
          tmo_MNTR_ALW := 0; //*08*/
          tmo_SPEC_ALW := 0; //*09*/
          tmo_SP_E_ALW := 0; //**/
          tmo_AUDT_ALW := 0; //*10*/
          tmo_SEC_ALW := 0; //*11*/
          tmo_LDR_ALW := 0; //*12*/
          tmo_FXMN_ALW := 0; //*13*/
          tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * 0.8) + 5); //*14*/
          tmo_LVSPRT_ALW := 0; //*15*/

          tmo_FAMLY_ALW := 0; //*18*/
          tmo_DNGR_ALW := 0; //*19*/
          tmo_DWOO_ALW := 0; //*20*/
          tmo_OTH2_ALW := 0; //*21*/
          // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
          // 보건수당은 0이고 생휴공제는 무조건 공제해야 한다. 기본급과 장기근속수당이 발생햇으므로, 공제할 금액이 존재하므로...2009.8.13 김준열..
          tmo_OTH3_ALW := 0; //*22*/
          tmo_OTHER_PY1 := 0; //*23*/
          tmo_OTHER_PY2 := 0; //*24*/

//2009.09.15 본급여에서 이미 80%했기때문에 또다시 80%할필요 없다고 말씀하심 신정선쌤
//          tmo_BNS := cut_10(Trunc(tmo_BNS * 0.8) + 5); //*34*/

          tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * 0.8) + 5); //*35*/

          tmo_ATT_ALW := 0; //*37*/
          tmo_INCNTIV := 0; //*38*/

          tmo_PTRAIN_MN := 0; //*36*/ // 가계지원비
          tmo_TVAC_BON := 0; //*효도휴가    */
          tmo_OTH1_ALW := 0; // 대민지원  //
          tmo_TEEN_FEE := 0; //*중고학자금
          tmo_UNIV_SPRT := 0; //*대학학비보조
          tmo_MEAL_SPRT_M := 0; //*급식보조비    */
          tmo_TRAF_SPRT_M := 0; //*교통보조비    */
          tmo_PTRAIN_MN := 0; //*체력단련비    */
          tmo_SP_C_ALW := 0; //*업무지원비*/
          tmo_SP_P_ALW := 0; //*업무연구수당 55,000원 */
          tmo_HEALTH_ALW := 0; // 보육수당
        end
        else
        begin
          if Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6) then
          begin
            wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
            prate := (wk_day / tot_day);

            i_base_0 := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
            i_base_1 := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*14*/
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.

            tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*04*/
            tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*05*/
            tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*06*/
            tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*07*/
            tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*08*/
            tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*09*/
            tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5); //**/
            tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //**/
            tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*10*/
            tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*11*/
          //tmo_LDR_ALW    := cut_10( Trunc( tmo_LDR_ALW    * 0.8 ) + 5  ); //*12*/
            tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*13*/
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*15*/

            tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*18*/
            tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*19*/
            tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*20*/
            //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * 0.8) + 5); //*21*/
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*22*/
            tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*23*/
            tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*24*/

            //tmo_BNS := cut_10(Trunc(tmo_BNS * prate) + 5); //*34*/
            //tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5); //*35*/
            tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5); //*36*/
            tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5); //*37*/
            tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5); //*38*/

            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*38*/
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*38*/
            tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5); //*38*/
            tmo_TVAC_BON := cut_10(Trunc(tmo_TVAC_BON * prate) + 5); //*38*/
//            tmo_OTH1_ALW := cut_10(Trunc(tmo_OTH1_ALW * prate) + 5); //*38*/
// 계속근무자는 휴직을 할경우 월할계산하면 안됨. (복리후생비성..수당들..) 2008-10-09
            tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*38*/
            tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*38*/
            tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */

            wk_day := 30 - wk_day;
            prate := (wk_day / tot_day);

            tmo_PYMT_BON := i_base_0 + cut_10(Trunc(tmo_PYMT_BON * prate * 0.8) + 5);
            tmo_LTERM_ALW := i_base_1 + cut_10(Trunc(tmo_LTERM_ALW * prate * 0.8) + 5);
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.
          end
          else if Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6) then
          begin
            wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
            prate := (wk_day / tot_day);

            i_base_0 := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
            i_base_1 := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*14*/
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.

            tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*04*/
            tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*05*/
            tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*06*/
            tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*07*/
            tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*08*/
            tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*09*/
            tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5); //**/
            tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //**/
            tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*10*/
            tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*11*/
          //tmo_LDR_ALW    := cut_10( Trunc( tmo_LDR_ALW    * 0.8 ) + 5  ); //*12*/
            tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*13*/
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*15*/

            tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*18*/
            tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*19*/
            tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*20*/
            //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * 0.8) + 5); //*21*/
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*22*/
            tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*23*/
            tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*24*/

            //tmo_BNS := cut_10(Trunc(tmo_BNS * prate) + 5); //*34*/
            //tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5); //*35*/
            tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5); //*36*/
////2009.11.12 같은변수를 왜 두번이나 선언했냐고..--;;
////            tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5); //*38*/
////2009.11.12 같은변수를 왜 두번이나 선언했냐고..--;;

            tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5); //*37*/
            tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5); //*38*/

            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*38*/
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*38*/
           /// 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2009-09-22) 신정선 요청.
          //  tmo_TVAC_BON := cut_10(Trunc(tmo_TVAC_BON * prate) + 5); //*38*/

//            tmo_OTH1_ALW := cut_10(Trunc(tmo_OTH1_ALW * prate) + 5); //*38*/
// 계속근무자는 휴직을 할경우 월할계산하면 안됨. (복리후생비성..수당들..) 2008-10-09
            tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*38*/
            tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*38*/
            tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */

            wk_day := 30 - wk_day;
            prate := (wk_day / tot_day);

            tmo_PYMT_BON := i_base_0 + cut_10(Trunc(tmo_PYMT_BON * prate * 0.8) + 5);
            tmo_LTERM_ALW := i_base_1 + cut_10(Trunc(tmo_LTERM_ALW * prate * 0.8) + 5);
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.
          end;
        end;
    end;


{*
    if (Trim(tsa_WK_SIC_CLS) = '1302') or
        (Trim(tsa_WK_SIC_CLS) = '1309') then
    begin
        tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * 0.8) + 5); //*02*/
        tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * 0.8) + 5); //*04*/
        tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * 0.8) + 5); //*05*/
        tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * 0.8) + 5); //*06*/
        tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * 0.8) + 5); //*07*/
        tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * 0.8) + 5); //*08*/
        tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * 0.8) + 5); //*09*/
        tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * 0.8) + 5); //**/
        tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * 0.8) + 5); //**/
        tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * 0.8) + 5); //*10*/
        tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * 0.8) + 5); //*11*/
      //tmo_LDR_ALW    := cut_10( Trunc( tmo_LDR_ALW    * 0.8 ) + 5  ); //*12*/
        tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * 0.8) + 5); //*13*/
        tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * 0.8) + 5); //*14*/
        tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * 0.8) + 5); //*15*/

        tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * 0.8) + 5); //*18*/
        tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * 0.8) + 5); //*19*/
        tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * 0.8) + 5); //*20*/
        //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * 0.8) + 5); //*21*/
        // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
        tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * 0.8) + 5); //*22*/
        tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * 0.8) + 5); //*23*/
        tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * 0.8) + 5); //*24*/

        tmo_BNS := cut_10(Trunc(tmo_BNS * 0.8) + 5); //*34*/
        tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * 0.8) + 5); //*35*/
        tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * 0.8) + 5); //*36*/
        tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * 0.8) + 5); //*37*/
        tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * 0.8) + 5); //*38*/

        tmo_MEAL_SPRT_M := 0; //*급식보조비    */
        tmo_TRAF_SPRT_M := 0; //*교통보조비    */
        tmo_PTRAIN_MN := 0; //*체력단련비    */
        tmo_TVAC_BON := 0; //*효도휴가    */
        tmo_OTH1_ALW := 0; // 대민지원  //
        tmo_TEEN_FEE := 0; //*중고학자금
        tmo_UNIV_SPRT := 0; //*대학학비보조

    end;
*}
   {*---------------------------------------------------------------------*
   *     공상휴직(1310)                                                  *
   *   　１．기본급,상여금,윽수급여 전액 지급
   *   　２．복리후생비 전액 지급
   *   　３．교통보조금 미지급
   *---------------------------------------------------------------------*}
    if (Trim(tsa_WK_SUS_CLS) = '1310') then //*공상휴직.*/
    begin
        tmo_TRAF_SPRT_M := 0; //*교통보조비    */
    end;


   {*---------------------------------------------------------------------*
   *     산전후휴가(0214)
   *   　１．기본급,상여금,윽수급여 전액 지급
   *   　２．복리후생비 전액 지급
   *   　３．교통보조금 미지급
   *---------------------------------------------------------------------*}
    if (Trim(tsa_WK_OTH1) = '0214') or (Trim(tsa_WK_OTH1) = '0241') then //*산전휴직.*/
    begin
      //지급일자가 종료월

        tsa_WK_OTH1_MDT := get_NextDay(tsa_WK_OTH1_FDT, '59');

      //if tsa_WK_OTH1_TDT > PAY_DT then
        if tsa_WK_OTH1_MDT > PAY_DT then
        begin
         (*
         /// 60일 이전의 급여는 정상적으로 븍여를 반영한다.
         /// 60일 이후의 급여는 상여금,효도휴가비,정근수당,가계지원비,대민업무지원비을
         ///      제외하고 모두 미지급한다.
         *)
            if PAY_DT > tsa_WK_OTH1_MDT then
            begin
                tmo_PYMT_BON := 0; //*02*/
                tmo_DUTY_ALW := 0; //*03*/
                tmo_JOB_ALW := 0; //*04*/
                tmo_TRT_ALW := 0; //*05*/
                tmo_PRTRT_ALW := 0; //*06*/
                tmo_TECH_ALW := 0; //*07*/
                tmo_MNTR_ALW := 0; //*08*/
                tmo_SPEC_ALW := 0; //*09*/
//              tmo_SP_C_ALW := 0; //**/
//              Modify 2006.12.07 업무지원비 350,000원 일할계산 항목이 아니다.(산전후 휴가자에 대해서)
                tmo_SP_E_ALW := 0; //**/
                tmo_AUDT_ALW := 0; //*10*/
                tmo_SEC_ALW := 0; //*11*/
                tmo_FXMN_ALW := 0; //*13*/
                tmo_LTERM_ALW := 0; //*14*/
                tmo_LVSPRT_ALW := 0; //*15*/

                tmo_FAMLY_ALW := 0; //*18*/
                tmo_DNGR_ALW := 0; //*19*/
                tmo_DWOO_ALW := 0; //*20*/
                tmo_OTH2_ALW := 0; //*21*/
                tmo_OTH3_ALW := 0; //*22*/
                tmo_OTHER_PY1 := 0; //*23*/
                tmo_OTHER_PY2 := 0; //*24*/
                tmo_SP_P_ALW := 0;                

                tmo_INCNTIV := 0; //*38*/

                tmo_MEAL_SPRT_M := 0; //*급식보조비    */
                tmo_TRAF_SPRT_M := 0; //*교통보조비    */
                tmo_TEEN_FEE := 0; //*중고학자금
                tmo_UNIV_SPRT := 0; //*대학학비보조
            end
            else if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));

////2009.12.11   -start
/// D3010이옥실 산전휴가 중간일 12.31 로
///산식이 31/30이되어 본봉이 증가함.그래서 31일땐 30으로 계산하도록 수정
                 if   wk_day = 31 then  begin
                      wk_day := 30 ;
                 end;
////2009.12.11   -end

                    tot_day := 30;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                    tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                    tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                    tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                    tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                    tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                    tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                    tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                    tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                    tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                    tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                    tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                    tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                    tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                    tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                    tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                    tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                    tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                    tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                    tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                    tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                    tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                    tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                    tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                    tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                    tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                    tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                    tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                    tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);
                    
             //*시간제ＯＴ수당       */
             //tmo_BNS := cut_10(Trunc(tmo_PYMT_BON / 6) + 5); //*상여금               */
             //tmo_BNS          := cut_10( Trunc( tmo_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5);
             //*성과급               */
             //tmo_NOREST_ALW := cut_10(Trunc(tmo_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                    tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
                    tmo_JD_ALW := cut_10(Trunc(tmo_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.

            end;
        end
        else
        begin
        //if tsa_WK_OTH1_TDT < PAY_DT then Exit;
         //wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT,7,2));
         // 급여지급일자가 종료일자 보다 크고 지급월 이전일경우만 지급을 한다.  2006-04-11
         //if (tsa_WK_OTH1_TDT > PAY_DT) and (StrToInt(Copy(tsa_WK_OTH1_TDT,1,6)) <= StrToInt(Copy(PAY_DT,1,6))) then
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_OTH1_TDT, 7, 2) <> '31') then
            begin
                wk_day := 30 - StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                tot_day := 30;
                prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
             //*본봉                 */
                tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                if (Trim(tsa_WK_SUS_CLS) = '1301') and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                begin
                    tmo_HEALTH_ALW := 0;
                end
                else
                begin
                    tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);
                end;

             //*시간제ＯＴ수당       */
             //tmo_BNS := cut_10(Trunc(tmo_PYMT_BON / 6) + 5); //*상여금               */
             //tmo_BNS          := cut_10( Trunc( tmo_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5);
             //*성과급               */
             //tmo_NOREST_ALW := cut_10(Trunc(tmo_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
                tmo_JD_ALW := cut_10(Trunc(tmo_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.
            end
            else
            if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := 30;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                    tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                    tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                    tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                    tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                    tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                    tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                    tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                    tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                    tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                    tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                    tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                    tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                    tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                    tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                    tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                    tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                    tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                    tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                    tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                    tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                    tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                    tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                    tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                    tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                    tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                    tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                    tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                    tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);

                tmo_JD_ALW := cut_10(Trunc(tmo_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.

             //*시간제ＯＴ수당       */
             //tmo_BNS := cut_10(Trunc(tmo_PYMT_BON / 6) + 5); //*상여금               */
             //tmo_BNS          := cut_10( Trunc( tmo_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5);
             //*성과급               */
             //tmo_NOREST_ALW := cut_10(Trunc(tmo_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                    tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
            end;

            if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                if (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                begin
                    tmo_PYMT_BON := 0; //*02*/
                    tmo_DUTY_ALW := 0; //*03*/
                    tmo_JOB_ALW := 0; //*04*/
                    tmo_TRT_ALW := 0; //*05*/
                    tmo_PRTRT_ALW := 0; //*06*/
                    tmo_TECH_ALW := 0; //*07*/
                    tmo_MNTR_ALW := 0; //*08*/
                    tmo_SPEC_ALW := 0; //*09*/
    //              tmo_SP_C_ALW := 0; //**/
    //              Modify 2006.12.07 업무지원비 350,000원 일할계산 항목이 아니다.(산전후 휴가자에 대해서)
                    tmo_SP_E_ALW := 0; //**/
                    tmo_AUDT_ALW := 0; //*10*/
                    tmo_SEC_ALW := 0; //*11*/
                    tmo_FXMN_ALW := 0; //*13*/
                    tmo_LTERM_ALW := 0; //*14*/
                    tmo_LVSPRT_ALW := 0; //*15*/

                    tmo_FAMLY_ALW := 0; //*18*/
                    tmo_DNGR_ALW := 0; //*19*/
                    tmo_DWOO_ALW := 0; //*20*/
                    tmo_OTH2_ALW := 0; //*21*/
                    tmo_OTH3_ALW := 0; //*22*/
                    tmo_OTHER_PY1 := 0; //*23*/
                    tmo_OTHER_PY2 := 0; //*24*/
                    tmo_SP_P_ALW := 0;

                    tmo_INCNTIV := 0; //*38*/

                    tmo_MEAL_SPRT_M := 0; //*급식보조비    */
                    tmo_TRAF_SPRT_M := 0; //*교통보조비    */
                    tmo_TEEN_FEE := 0; //*중고학자금
                    tmo_UNIV_SPRT := 0; //*대학학비보조
                    tmo_HEALTH_ALW := 0;
                    tmo_OTH1_ALW := 0; //*대민업무지원비 *//
                end
                else if (Copy(tsa_WK_SUS_FDT, 1, 6) > Copy(tsa_WK_OTH1_TDT, 1, 6)) and (Copy(tsa_WK_SUS_FDT, 7, 2) <> '01') then
                begin
                    wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := 30;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
//                    tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
// 기본급은......상여쪽에서 먼저 구해서...상여를 계산한 후 일할계산 부분에서는 따로 계산하지 않기로 한다.
             //*본봉                 */
                    tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                    tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                    tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                    tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                    tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                    tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                    tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                    tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                    tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                    tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                    tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                    tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                    tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                    tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                    tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                    tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                    tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                    tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                    tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                    tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                    tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                    tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                    tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                    tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                    tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                    tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                    tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                    tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                    tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);
                tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */

                tmo_JD_ALW := cut_10(Trunc(tmo_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.
                end;

            end
            else if  (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_SUS_TDT, 7, 2) = '30') then
//                     or (Trim(tsa_WK_SUS_CLS) = '1311') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_SUS_TDT, 7, 2) = '30') then
            begin
                tmo_PYMT_BON := 0; //*02*/
                tmo_DUTY_ALW := 0; //*03*/
                tmo_JOB_ALW := 0; //*04*/
                tmo_TRT_ALW := 0; //*05*/
                tmo_PRTRT_ALW := 0; //*06*/
                tmo_TECH_ALW := 0; //*07*/
                tmo_MNTR_ALW := 0; //*08*/
                tmo_SPEC_ALW := 0; //*09*/
//              tmo_SP_C_ALW := 0; //**/
//              Modify 2006.12.07 업무지원비 350,000원 일할계산 항목이 아니다.(산전후 휴가자에 대해서)
                tmo_SP_E_ALW := 0; //**/
                tmo_AUDT_ALW := 0; //*10*/
                tmo_SEC_ALW := 0; //*11*/
                tmo_FXMN_ALW := 0; //*13*/
                tmo_LTERM_ALW := 0; //*14*/
                tmo_LVSPRT_ALW := 0; //*15*/

                tmo_FAMLY_ALW := 0; //*18*/
                tmo_DNGR_ALW := 0; //*19*/
                tmo_DWOO_ALW := 0; //*20*/
                tmo_OTH2_ALW := 0; //*21*/
                tmo_OTH3_ALW := 0; //*22*/
                tmo_OTHER_PY1 := 0; //*23*/
                tmo_OTHER_PY2 := 0; //*24*/
                tmo_SP_P_ALW := 0;

                tmo_INCNTIV := 0; //*38*/

                tmo_MEAL_SPRT_M := 0; //*급식보조비    */
                tmo_TRAF_SPRT_M := 0; //*교통보조비    */
                tmo_TEEN_FEE := 0; //*중고학자금
                tmo_UNIV_SPRT := 0; //*대학학비보조
                tmo_HEALTH_ALW := 0;
                tmo_PTRAIN_MN := 0; // 가계지원비                
            end
            else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_SUS_TDT, 5, 2) = '02') and (Copy(tsa_WK_SUS_TDT, 7, 2) >= '28') then
            begin
                tmo_PYMT_BON := 0; //*02*/
                tmo_DUTY_ALW := 0; //*03*/
                tmo_JOB_ALW := 0; //*04*/
                tmo_TRT_ALW := 0; //*05*/
                tmo_PRTRT_ALW := 0; //*06*/
                tmo_TECH_ALW := 0; //*07*/
                tmo_MNTR_ALW := 0; //*08*/
                tmo_SPEC_ALW := 0; //*09*/
    //          tmo_SP_C_ALW := 0; //**/
    //          Modify 2006.12.07 업무지원비 350,000원 일할계산 항목이 아니다.(산전후 휴가자에 대해서)
                tmo_SP_E_ALW := 0; //**/
                tmo_AUDT_ALW := 0; //*10*/
                tmo_SEC_ALW := 0; //*11*/
                tmo_FXMN_ALW := 0; //*13*/
                tmo_LTERM_ALW := 0; //*14*/
                tmo_LVSPRT_ALW := 0; //*15*/

                tmo_FAMLY_ALW := 0; //*18*/
                tmo_DNGR_ALW := 0; //*19*/
                tmo_DWOO_ALW := 0; //*20*/
                tmo_OTH2_ALW := 0; //*21*/
                tmo_OTH3_ALW := 0; //*22*/
                tmo_OTHER_PY1 := 0; //*23*/
                tmo_OTHER_PY2 := 0; //*24*/
                tmo_SP_P_ALW := 0;

                tmo_INCNTIV := 0; //*38*/

                tmo_MEAL_SPRT_M := 0; //*급식보조비    */
                tmo_TRAF_SPRT_M := 0; //*교통보조비    */
                tmo_TEEN_FEE := 0; //*중고학자금
                tmo_UNIV_SPRT := 0; //*대학학비보조
                tmo_HEALTH_ALW := 0;
                tmo_PTRAIN_MN := 0; // 가계지원비
            end;
        end;



{*
        else
        begin
        //if tsa_WK_OTH1_TDT < PAY_DT then Exit;
         //wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT,7,2));
         // 급여지급일자가 종료일자 보다 크고 지급월 이전일경우만 지급을 한다.  2006-04-11
         //if (tsa_WK_OTH1_TDT > PAY_DT) and (StrToInt(Copy(tsa_WK_OTH1_TDT,1,6)) <= StrToInt(Copy(PAY_DT,1,6))) then
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) >= Copy(PAY_DT, 1, 6)) then
            begin
                wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                tot_day := 30;
                prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
             //*본봉                 */
                tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
             //*직책수당             */
                tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
             //*직무수당             */
                tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
             //*진료수당             */
                tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
             //*기술수당             */
                tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
             //*출납수당             */
                tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
             //*별정수당             */
                tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
             //*감사수당             */
                tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
             //*정액수당             */
                tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
             //*위험수당             */
                tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
             //*시간외수당           */
                tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);
             //*시간제ＯＴ수당       */
             //tmo_BNS := cut_10(Trunc(tmo_PYMT_BON / 6) + 5); //*상여금               */
             //tmo_BNS          := cut_10( Trunc( tmo_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5);
             //*성과급               */
             //tmo_NOREST_ALW := cut_10(Trunc(tmo_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
            end;
        end;
*}
    end;

end;

{*----------------------------------------------------------------------------*
 *   입사일１개월기준미만자　급여일할계산                                     *
 *----------------------------------------------------------------------------*}

procedure fn_calc_ilhal1();
var
    tot_day, wk_day: Integer;
    prate: Real;
begin

   //* 급여월 총 일수 */
    tot_day := 30;
   //* 일한일수 =  급여월 마지막 일 -  입사일   */
    wk_day := (30 - StrToInt(tem_IN_HOSPI_DD) + 1);

    prate := (wk_day / tot_day);

    tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5);
   //*본봉                 */
    tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5);
   //*직책수당             */
    tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5);
   //*직무수당             */
    tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5);
   //*진료수당             */
    tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5);
   //*지정진료수당         */
    tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5);
   //*기술수당             */
    tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5);
   //*출납수당             */
    tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5);
   //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//    tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
   //*별정(직책    )수당   */
    tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5);
   //*별정(업무보조)수당   */
    tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5);
   //*별정(전문직  )수당   */
    tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5);
   //*감사수당             */
    tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5);
   //*비서수당             */
 //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
    tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5);
   //*정액수당             */
    tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5);
   //*장기근속수당         */
    tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5);
   //*가계보조수당         */
    tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5);
   //*급식보조비           */
    tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5);
   //*교통보조비           */
    tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5);
   //*가족수당             */
    tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5);
   //*위험수당             */
    tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5);
   //*대우수당             */
 //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
    //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5);
    // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.    
   //*기타수당2 =>보건수당            */
    tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5);
   //*기타수당3            */
    tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5);
   //*기타지급1            */
    tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5);
   //*기타지급2            */
    tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5);
   //*중고학자금           */
    tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5);
   //*대학학비보조         */
    tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5);
   //*업무보조비           */
    tmo_HOLI_ALW := cut_10(Trunc(tmo_HOLI_ALW * prate) + 5);
   //*휴일근무수당         */
    tmo_OT_ALW := cut_10(Trunc(tmo_OT_ALW * prate) + 5);
   //*시간외수당           */
    tmo_NGT_ALW := cut_10(Trunc(tmo_NGT_ALW * prate) + 5);
   //*야간근무수당         */
    tmo_NNGT_ALW := cut_10(Trunc(tmo_NNGT_ALW * prate) + 5);
   //*통상야근수당         */
    tmo_PTM_PTMPY := cut_10(Trunc(tmo_PTM_PTMPY * prate) + 5);
   //*시간제시간급         */
    tmo_PTM_OTPY := cut_10(Trunc(tmo_PTM_OTPY * prate) + 5);
   //*시간제ＯＴ수당       */
    tmo_BNS := cut_10(Trunc(tmo_PYMT_BON / 6) + 5); //*상여금               */
   //tmo_BNS          := cut_10( Trunc( tmo_BNS         * prate ) + 5 ) ;  //*상여금               */
    tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5);
   //*특별상여금           */
    tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5);
   //*가계지원비           */
    tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5);
   //*정근수당             */
    tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5);
   //*성과급               */
    tmo_NOREST_ALW := cut_10(Trunc(tmo_NOREST_ALW * prate) + 5);
   //*연월차수당           */
    tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5);
   //*명절근무수당         */

end;

{*----------------------------------------------------------------------------*
 *   인사발령（파견，휴직，정직）에　따른　일할계산                           *
 *   2 : 급여월 발령자는 일할계산처리(F)                                      *
 *   3 : 급여월에 종료되는 자 일할계산처리(T)                                 *
 *----------------------------------------------------------------------------*}

procedure fn_calc_ilhal2();
var
    tdt: string; //* 발령종료일 저장용 변수 */
    rdt: string; //* 퇴직일 계산용 변수 */
    tot_day, wk_day: Integer;
    prate: Real;
begin
    tot_day := 0;
    wk_day := 0;
    i_NTMP1 := 0;

   //* 급여월 총 일수 */
    tot_day := 30;

    if (Trim(tsa_RET_DT) = '') then //* 퇴직자는 아님 */
    begin
        if ((Trim(tsa_WK_PA_CLS) <> '') or
            (Trim(tsa_WK_SUS_CLS) <> '') or
            (Trim(tsa_WK_SSP_CLS) <> '')) then //*산전휴직.*/
        begin
            if (Trim(tsa_WK_SUS_CLS) <> '') then //*산전휴직.*/
                wk_day := day_between(FPAY_DT, tsa_WK_SUS_FDT)
            else if (Length(tsa_WK_SSP_CLS) > 0) then
            //* 정직구분에 값이 있으면 */
                wk_day := day_between(FPAY_DT, tsa_WK_SSP_FDT)
            else if (Length(tsa_WK_PA_CLS) > 0) then
            //* 파견구분에 값이 있으면 */
                wk_day := day_between(FPAY_DT, tsa_WK_PA_FDT);

            prate := (wk_day / tot_day);

         //* 2번 방부터 20번 방까지 일할계산 */
            tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉                 */
            tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당             */
            tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당             */
            tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당             */
            tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당         */
            tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당             */
            tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당             */
            tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당             */
//            tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
//*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
            tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
            tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당             */
            tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당             */
            //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
            tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당             */
            tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당         */
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당         */
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비           */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비           */
            tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당             */
            tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당             */
            tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
        end
        else //* 인사발령에 따른 일할계산 - 급여월에 종료되는 자 일할계산처리(T) */
        begin
            tdt := '';

            if (Length(tsa_WK_SUS_CLS) > 0) then //* 휴직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SUS_TDT, 7, 2)
            else if (Length(tsa_WK_SSP_CLS) > 0) then
            //* 정직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SSP_TDT, 7, 2)
            else if (Length(tsa_WK_PA_CLS) > 0) then
            //* 파견구분에 값이 있으면 */
                tdt := Copy(tsa_WK_PA_TDT, 7, 2);
            if Trim(tdt) = '' then
                tdt := '0';
            if (StrToInt(tdt) = 0) then
            //*휴,정,파견 구분에 코드값이 있으면서,종료일자가 없을 때*/
            begin
                prate := 0.0;
            end
            else
            begin
                wk_day := 30 - StrToInt(tdt);

                prate := (wk_day / tot_day);
            //* 지급율 = 일한일수 / 급여월 총 일 */
            end;

         //* 2번 방부터 27번 방까지 일할계산 */
            tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
            tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
            tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
            tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
            tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
            tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
            tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
            tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
//            tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
            tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*별정(업무보조)수당   */
            tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
            tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
            tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
            //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
            tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
            tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
            tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
            tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
            tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
            tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
            //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
            //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
            tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
            tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
            tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
            tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
            tmo_PRMT_ALW := cut_10(Trunc(tmo_PRMT_ALW * prate) + 5); //*업무보조비     27    */
            tmo_TVAC_WKALW := cut_10(Trunc(tmo_TVAC_WKALW * prate) + 5); //*명절근무수당         */
            //* 34번 방부터 38번 방까지 일할계산 */
            tmo_BNS := cut_10(Trunc(tmo_BNS * prate) + 5); //*상여금         34    */
            tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5); //*특별상여금     35    */
            tmo_PTRAIN_MN := cut_10(Trunc(tmo_PTRAIN_MN * prate) + 5); //*가계지원비     36    */
            tmo_ATT_ALW := cut_10(Trunc(tmo_ATT_ALW * prate) + 5); //*정근수당       37    */
            tmo_INCNTIV := cut_10(Trunc(tmo_INCNTIV * prate) + 5); //*성과급         38    */
        end;
    end
    else //* 이번달 퇴직자 이면 <퇴직자　일할계산> */
    begin
        rdt := '';
        rdt := Copy(tsa_RET_DT, 1, 4);

      //* 퇴직년에서 1을 뺀다. */
        i_NTMP1 := StrToInt(rdt);
        Dec(i_NTMP1);

      //* 퇴직일자에서 1년을 뺀 효과*/
        rdt := IntToStr(i_NTMP1);
        rdt := rdt + Copy(tsa_RET_DT, 5, 4);
      //* 퇴직년에다가 퇴직월일을 붙인다. */

         //*◆ 입사한지１년미만자 　일할계산   ◆*/
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) > Copy(rdt, 1, 8)) then
        begin
            if (Copy(PAY_DT, 1, 8) > Copy(tsa_RET_DT, 1, 8)) then
            //* 급여지급일이전　퇴직　일할계산 */
            begin
                wk_day := day_between(FPAY_DT, tsa_RET_DT);
                //* 일한일수 =  급여월 1 일 -  퇴직일 */

                prate := (wk_day / tot_day);

                //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
                tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
                tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
                tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
                tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
                tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
                tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
                tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
//                tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
//*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
                tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
                tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
                tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
                //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
                tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
                tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
                tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
                tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
                tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
                tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
                tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
                tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
                //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
               //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
               // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
                tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
                tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
                tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
                tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
                tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
            end;
        end
        else //* １년이상　정상처리(식대，교통　일할처리) */
        begin //* 일한일수 =  급여월 1 일 -  퇴직일 */
            wk_day := day_between(FPAY_DT, tsa_RET_DT) + 1;

            prate := (wk_day / tot_day);
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
        end;
    end;
end;


procedure fn_calc_ilhal3();
var
    tdt: string; //* 발령종료일 저장용 변수 */
    rdt: string; //* 퇴직일 계산용 변수 */
    tot_day, wk_day: Integer;
    prate: Real;
begin
    tot_day := 0;
    wk_day := 0;
    i_NTMP1 := 0;

   //* 급여월 총 일수 */
    tot_day := 30;

    if (Trim(tsa_RET_DT) <> '') then //* 이번달 퇴직자 이면 <퇴직자　일할계산> */
    begin
        rdt := '';
        rdt := Copy(tsa_RET_DT, 1, 4);

        //* 퇴직년에서 1을 뺀다. */
        i_NTMP1 := StrToInt(rdt);
        Dec(i_NTMP1);

        //* 퇴직일자에서 1년을 뺀 효과*/
        rdt := IntToStr(i_NTMP1);
        rdt := rdt + Copy(tsa_RET_DT, 5, 4);
        //* 퇴직년에다가 퇴직월일을 붙인다. */

         //*◆ 입사한지１년미만자 　일할계산   ◆*/
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) > Copy(rdt, 1, 8)) then
        begin
            if (Copy(PAY_DT, 1, 8) > Copy(tsa_RET_DT, 1, 8)) then
            //* 급여지급일이전　퇴직　일할계산 */
            begin
                wk_day := day_between(FPAY_DT, tsa_RET_DT) + 1;
                //* 일한일수 =  급여월 1 일 -  퇴직일 */

                prate := (wk_day / tot_day);

                //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
                tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
                tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
                tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
                tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
                tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
                tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
                tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
//                tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
//*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
                tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
                tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */                
                tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
                tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
                //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
                tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
                tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
                tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
                tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
                tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
                tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
                tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
                tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
                //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
                //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
                // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
                tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
                tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
                tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
                tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
                tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */

                //*보육수당 일할계산 항목으로 분류 2009-04-14 신정선         */
                tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);
            end;
        end
        else //* １년이상　정상처리(식대，교통　일할처리) */
        begin //* 일한일수 =  급여월 1 일 -  퇴직일 */
            wk_day := day_between(FPAY_DT, tsa_RET_DT) + 1;

            prate := (wk_day / tot_day);
            tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
        end;
    end
    else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
           prate := ((30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) / tot_day);

           //* 2번 방부터 26번 방까지 일할계산 */
           tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
           if (Copy(tsa_WK_SUS_TDT, 7, 2) >= '30') then
           begin
              tmo_BNS := 0;
              tmo_OTH2_ALW := 0;
           end;           
           tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
           tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
           tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
           tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
           tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
           tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
           tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
           // tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
           //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
           tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
           tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */
           tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
           tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
           tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
           tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
           tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
           tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
           tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
           tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
           tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
           tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
           //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
           // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
           tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
           tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
           tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
           tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
           tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */

           //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
           tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);

    end
////2010.01.12 의원휴직이면서 휴직시작일이 급여일하고 같을때  -start
    else if (Trim(tsa_WK_SUS_CLS) = '1311') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
           prate := ((30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) / tot_day);

           //* 2번 방부터 26번 방까지 일할계산 */
           tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
           if (Copy(tsa_WK_SUS_TDT, 7, 2) >= '30') then
           begin
              tmo_BNS := 0;
              tmo_OTH2_ALW := 0;
           end;
           tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
           tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
           tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
           tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
           tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
           tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
           tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
           // tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
           //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
           tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
           tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */
           tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
           tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
           tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
           tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
           tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
           tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
           tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
           tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
           tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
           tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
           //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
           // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
           tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
           tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
           tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
           tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
           tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
           tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);
    end
////2010.01.12 의원휴직이면서 휴직시작일이 급여일하고 같을때  -end


/////2010.01.12 의원휴직이면서 휴직종료일일이 급여일하고 같을때  -start

    else if (Trim(tsa_WK_SUS_CLS) = '1311') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6))    then
    begin

      If    (tsa_WK_SUS_FDT  >= PAY_DT) then
       Begin
           prate := ((30 -(30 -StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) + 1)) / tot_day);

           //* 2번 방부터 26번 방까지 일할계산 */
           tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
           if (Copy(tsa_WK_SUS_FDT, 7, 2) >= '30') then
           begin
              tmo_BNS := 0;
              tmo_OTH2_ALW := 0;
           end;
           tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
           tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
           tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
           tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
           tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
           tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
           tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
           // tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
           //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
           tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
           tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */
           tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
           tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
           tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
           tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
           tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
           tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
           tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
           tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
           tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
           tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
           //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
           // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
           tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
           tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
           tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
           tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
           tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
           tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);

       End
////2010.01.12 의원휴직이면서 휴직종료일일이 급여일하고 같을때  -end

     Else
      Begin
           prate := ((StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2))-1) / tot_day);

           //* 2번 방부터 26번 방까지 일할계산 */
           tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
           tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
           tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
           tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
           tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
           tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
           tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
           tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
           // tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
           //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
           tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
           tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */
           tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
           tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
           tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
           tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
           tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
           tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
           tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
           tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
           tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
           tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
           //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
           // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
           tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
           tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
           tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
           tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
           tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
           tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);

    end
 end;
////2010.01.04


{
////2009.12.11
///휴직이 급여일 보다 후일때 (D1012김계영 12.21휴직시작 급여일 12.17일)
///근무한 날짜만큼 일할계산해야된다 (2009.12.11 인사팀 신정선쌤)
///2009.12.11 -start
    else if  ((Trim(tsa_WK_SUS_CLS) = '1311') and   (tsa_WK_SUS_FDT  >= PAY_DT)) then
    begin
           prate := ((30 -(30 -StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) + 1)) / tot_day);

           //* 2번 방부터 26번 방까지 일할계산 */
           tmo_PYMT_BON := cut_10(Trunc(tmo_PYMT_BON * prate) + 5); //*본봉           2     */
           if (Copy(tsa_WK_SUS_FDT, 7, 2) >= '30') then
           begin
              tmo_BNS := 0;
              tmo_OTH2_ALW := 0;
           end;
           tmo_DUTY_ALW := cut_10(Trunc(tmo_DUTY_ALW * prate) + 5); //*직책수당       3     */
           tmo_JOB_ALW := cut_10(Trunc(tmo_JOB_ALW * prate) + 5); //*직무수당       4     */
           tmo_TRT_ALW := cut_10(Trunc(tmo_TRT_ALW * prate) + 5); //*진료수당       5     */
           tmo_PRTRT_ALW := cut_10(Trunc(tmo_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
           tmo_TECH_ALW := cut_10(Trunc(tmo_TECH_ALW * prate) + 5); //*기술수당       7     */
           tmo_MNTR_ALW := cut_10(Trunc(tmo_MNTR_ALW * prate) + 5); //*출납수당       8     */
           tmo_SPEC_ALW := cut_10(Trunc(tmo_SPEC_ALW * prate) + 5); //*별정수당       9     */
           // tmo_SP_C_ALW := cut_10(Trunc(tmo_SP_C_ALW * prate) + 5);
           //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
           tmo_SP_E_ALW := cut_10(Trunc(tmo_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
           tmo_SP_P_ALW := cut_10(Trunc(tmo_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */
           tmo_AUDT_ALW := cut_10(Trunc(tmo_AUDT_ALW * prate) + 5); //*감사수당       10    */
           tmo_SEC_ALW := cut_10(Trunc(tmo_SEC_ALW * prate) + 5); //*비서수당       11    */
           //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
           tmo_FXMN_ALW := cut_10(Trunc(tmo_FXMN_ALW * prate) + 5); //*정액수당       13    */
           tmo_LTERM_ALW := cut_10(Trunc(tmo_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
           tmo_LVSPRT_ALW := cut_10(Trunc(tmo_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
           tmo_MEAL_SPRT_M := cut_10(Trunc(tmo_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
           tmo_TRAF_SPRT_M := cut_10(Trunc(tmo_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
           tmo_FAMLY_ALW := cut_10(Trunc(tmo_FAMLY_ALW * prate) + 5); //*가족수당       18    */
           tmo_DNGR_ALW := cut_10(Trunc(tmo_DNGR_ALW * prate) + 5); //*위험수당       19    */
           tmo_DWOO_ALW := cut_10(Trunc(tmo_DWOO_ALW * prate) + 5); //*대우수당             */
           //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
           //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
           // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
           tmo_OTH3_ALW := cut_10(Trunc(tmo_OTH3_ALW * prate) + 5); //*기타수당3      22    */
           tmo_OTHER_PY1 := cut_10(Trunc(tmo_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
           tmo_OTHER_PY2 := cut_10(Trunc(tmo_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
           tmo_TEEN_FEE := cut_10(Trunc(tmo_TEEN_FEE * prate) + 5); //*중고학자금     25    */
           tmo_UNIV_SPRT := cut_10(Trunc(tmo_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
           tmo_HEALTH_ALW := cut_10(Trunc(tmo_HEALTH_ALW * prate) + 5);

    end;
///2009.12.11 -end    }
end;

end.

{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   일반직  급여계산   ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}

