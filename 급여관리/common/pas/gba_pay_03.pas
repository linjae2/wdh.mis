{******************************************************************************/
/*   1. SYSTEM 명      : 급여관리                                             */
/*   2. SUB-SYSTEM 명  : 급상여계산처리                                       */
/*   3. PROGRAM    명  : 교수직 급상여계산                                    */
/*   4. PROGRAM    ID  : gba_p_03.pc                                          */
/*   5. 작   성    일  : 1999.04.30              작 성 자 :                   */
/*   6. 1 차 수 정 일  :                         수 정 자 :                   */
/*   7. 환         경  : DEC, UNIX, Entera, Oracle                            */
/*   8. Make File      : Makefile / gba_p_03.def                              */
/******************************************************************************}
unit gba_pay_03;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

const IYUL = 10; //* 마을금고 대출금의 상환시 이자 => 10% */
const ILGAN = 24; //* 마을금고 대출금 산정용 상수 => 급여지급일 전일 */

function gba_Pay_calc03_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    ibns_kind: string;
    ijiyul: string;
    iid_wk: string): Integer;

function calc_month_pay_prof(): Integer;
function fn_get_hobonbong_prof(): Integer; //* 교수직 호봉 산정용 함수  */
function fn_get_hobonbong_prof_fix(): Integer; //* 촉탁교수직 호봉 산정용 함수 */
function fn_get_hobonbong_prof_fix_bns(): Integer; //* 촉탁교수직 상여 산정용 함수 */
function fn_calc_ilhal_prof(): Integer; //* 교수직 일할계산용 함수   */
function fn_get_trta(): Integer;
function fn_get_prtr(): Integer;
function fn_gbmosalt_1ago(): Integer;
function fn_get_1_jijn(): Integer;
function fn_get_2_jijn(): Integer;
function fn_get_tech(): Integer;
function fn_get_lter(): Integer;
function fn_get_meal(): Integer;
function fn_get_bok_meal(WK_COMP1, BOK_DD: Integer): Integer;
function fn_get_traf(): Integer;
function fn_get_bok_traf(WK_COMP1, BOK_DD: Integer): Integer;
function fn_get_faml(): Integer;
function fn_get_bok_faml(WK_COMP1, BOK_DD: Integer): Integer;
function fn_get_teen(): Integer;
function fn_get_univ(): Integer;
function fn_get_prmt(): Integer;
function fn_get_ptra(): Integer;
function fn_get_atta(): Integer;
function fn_get_tvac(): Integer;
function fn_get_rsrc(): Integer;
function fn_get_bok_rsrc(WK_COMP1, BOK_DD: Integer): Integer;
function fn_get_ntte(): Integer;
function fn_get_bok_ntte(WK_COMP1, BOK_DD: Integer): Integer;
function fn_get_fxed(): Integer;
function fn_get_bok_fxed(WK_COMP1, BOK_DD: Integer): Integer;
function fn_get_text(): Integer;
function fn_get_bok_text(WK_COMP1, BOK_DD: Integer): Integer;
function fn_get_denbn(): Integer; //* 치과성과급 용 */
function fn_get_inlab_prof(): Integer; //* 상조회비 계산 함수       */
function fn_get_bok_ssp(ssp1, ssp2: string): Integer; //* 정직시 복직일수 계산 함수 */
function fn_get_bok_oth1(oth11, oth12: string): Integer; //* 면직시 복직일수 계산 함수 */
function fn_get_bok_edu(edu1, edu2: string): Integer; //* 연수시 복직일수 계산 함수 */
function fn_get_bok_sus(sus1, sus2: string): Integer; //* 휴직시 복직일수 계산 함수 */
function fn_get_bok_cut(cut1, cut2: string): Integer; //* 감봉시 복직일수 계산 함수 */
function fn_get_bns_prof(): Integer;
function fn_get_bns_prof_1(): Integer;
function fn_get_bns_ago_prof(mon: string): Integer;
function fn_get_insabal(): Integer;
function fn_get_bok_lter(WK_COMP1, BOK_DD: Integer): Integer;
function Fn_Get_LDR_ALW(): Integer; /// 봉급 조정 수당


procedure fn_get_jaejec_prof();
procedure fn_get_kuntae();
procedure fn_calc_jigub_prof();
procedure fn_calc_gongje_prof();
procedure fn_get_sudang_prof();
procedure fn_calc_ilhal_less1_prof();
procedure fn_calc_cut_prof();
procedure fn_calc_total_prof();

implementation
uses comfunc, pay,
    GBMAWULT, //* 마을금고 테이블          tmw_필드명    */
    GBMOSALT, //* 월별 급여 테이블         tmo_필드명    */
    GBSALBCT, //* 급여기본정보 테이블      tsa_필드명    */
    GBPYNMMT, //* 급여항목금액 테이블      tpm_필드명    */
    GBCARECT, //* 의료보험금액 테이블      tca_필드명    */
    GBSPACUT, //* 지정진료 테이블          tsp_필드명    */
    GBTAXRAT, //* 급여세율 테이블          tax_필드명    */
    GAAPOINT, //* 발령사항 테이블          taa_필드명    */
    GBSPALHT; //* 지정진료상하한선 테이블  tlh_필드명    */

{*----------------------------------------------------------------------------*/
/*     MAIN  MODULE - 교수직 급여계산                                         */
/*----------------------------------------------------------------------------*}

function gba_Pay_calc03_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    ibns_kind: string;
    ijiyul: string;
    iid_wk: string): Integer;
var
    i, count: Integer;
    wADOQuery: TADOQuery;
    wRc: Integer;
    fail_sum: Integer;
begin
    Result := 0;
    fail_sum := 0;

    i_CALC_CNT := 0; //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

    apay_dt := '';
    apay_cd := '';
    ajobtype1_cd := '';
    aid_calc := '';
    abns_kind := '';
    ajiyul := '';
    aid_wk := '';

    apay_dt := ipay_dt;
    apay_cd := ipay_cd;
    ajobtype1_cd := ijobtype1_cd;

    abns_kind := ibns_kind;
    ajiyul := ijiyul;
    aid_wk := iid_wk;

    PAY_DT := apay_dt;
    PAY_CD := apay_cd;
    JOBTYPE1_CD := ajobtype1_cd;
    BNS_KIND := abns_kind;
    JIYUL := ajiyul;
    ID_WK := aid_wk;

    clear_all_variables(); //* 급여계산에 사용되는 변수를 모두 지운다 */

         //* 급여작업/기준일, 근태기준일을 구한다. */
    if (get_last_pay_working_day() = FAILURE) then
    begin
        Result := 99;
        oerrmsg := '급여작업/기준일, 근태기준일 구하기 오류입니다.';
        Exit;
    end;

{*    if ( atoi(ROW_CNT) == 0 )          /c 최홍석 Logic수정  c/
    {
        EXEC SQL  SELECT  COUNT(ID)      /c 급여대상인원 확인 c/
                    into  :i_NTMP1
                    FROM  GBSALBCT
                   WHERE  JOBTYPE1_CD  = :JOBTYPE1_CD
                     AND  ID           = nvl( :ID_CALC, ID )
                     AND  COST_UNT_CD != 'BOH'
                     AND  nvl(RET_DT, :PAY_DT ) >= :FPAY_DT ;
*}

    count := StrToInt(ROW_CNT);
    //printf("\n 갯수 Count = %d",count);

    if (count > 0) then //**일부 급여계산**/
    begin
        //* 개인번호 갯수 만큼 루프를 돌린다 */
        for i := 0 to count - 1 do
        begin
            ID_CALC := ''; //    개인번호 clear      */
            ID_CALC := Copy(ITEM_LIST[i], 1, 5); //작업할 개인번호*/

            {******************************************************************
            *  교수직급여계산 MAIN 모듈                                       *
            *******************************************************************}
            i_CALC_CNT := count; //*부분계산이면 i_CALC_CNT가 0보다 커진다.*/

            fail_sum := calc_month_pay_prof();
        end;
    end
    else //**전체 급여계산**/
    begin
        ID_CALC := ''; //    개인번호 clear      */

        clear_exist_total_data();

        fail_sum := calc_month_pay_prof();
    end;

    oerrmsg := IntToStr(fail_sum) + ' 건 저장 실패';

//*    exit(0);  어떤 값을 리턴할 지는 더 생각하여야 함.*/
    result := g_error;
end;


{*----------------------------------------------------------------------------*/
/*    교수직급여계산                                                          */
/*----------------------------------------------------------------------------*}

function calc_month_pay_prof(): Integer;
var
    i_sum, fail_cnt: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;
    i_sum := 0;
    fail_cnt := 0;

    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := 'SELECT  /*+ rule */                           ' + //* 급여대상인원 확인 */
                '          COUNT(ID)                           ' +
                '    FROM  GBSALBCT                            ' +
                '   WHERE  JOBTYPE1_CD  = :JOBTYPE1_CD         ' +
                '     AND  ID           = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )  ' +
                '     AND  ISNULL(LTRIM(RTRIM(RET_DT)), :PAY_DT ) >= :FPAY_DT   ';

            Sql.Add(sSql);
            Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
            Parameters.ParamByName('ID_CALC').Value := ID_CALC;
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('FPAY_DT').Value := FPAY_DT;   // 2009.03.23 급여지급월 1일(FPAY_DT 로 변경..)
//            Parameters.ParamByName('FPAY_DT').Value := FWORK_DT;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('급여대상인원 확인 오류' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    if (i_NTMP1 = 0) then
    begin
        Result := FAILURE;
        Exit;
    end;

    with wADOQuery do
    begin
        try
            Close;
            Sql.Clear;
        //* 급여기본정보 TABLE을 읽는다. */
            sSql := 'SELECT  /*+ rule */                          ' +
                '        ID              ,                    ' + //*P     개인번호                */
                '        JOBTYPE_CD      ,                    ' + //*      직종코드                */
                '        NM              ,                    ' + //*      성명                    */
                '        SSN             ,                    ' + //*      주민등록번호            */
                '        JOBTYPE1_CD     ,                    ' + //*      직종구분                */
                '        POSRK_CD        ,                    ' + //*      직급코드                */
                '        NEW_PYSTEP      ,                    ' + //*      최신호봉                */
                '        OLD_PYSTEP      ,                    ' + //*      구호봉                  */
                '        CU_DUTY_CD      ,                    ' + //*      현재직책코드            */
                '        COST_UNT_CD     ,                    ' + //*      책임회계단위코드        */
                '        PYSTEP_DT       ,                    ' + //*      현호봉승급기준일자      */
                '        IN_HOSPI_DT     ,                    ' + //*      입사일자                */
                '        SUBSTRING(IN_HOSPI_DT,1,6) as IN_HOSPI_YM,' + //      입사년월  YYYYMM   //
                '        SUBSTRING(IN_HOSPI_DT,1,4) as IN_HOSPI_YY,' + //      입사년    YYYY     //
                '        SUBSTRING(IN_HOSPI_DT,5,2) as IN_HOSPI_MM,' + //      입사월        MM   //
                '        SUBSTRING(IN_HOSPI_DT,7,2) as IN_HOSPI_DD,' + //      입사일자        DD //
                '        ENTR_CLS_CD     ,                    ' + //*      발령구분코드            */
                '        OLD_ID          ,                    ' + //*      이전개인번호            */
                '        RINSU_CP        ,                    ' + //*      단체퇴직보험가입회사    */
                '        RINSU_NO        ,                    ' + //*      단체퇴직보험가입번호    */
                '        RET_PEN_CP      ,                    ' + //*      퇴직연금가입회사        */
                '        RET_PEN_NO      ,                    ' + //*      퇴직연금가입번호        */
                '        PYBON_CLS       ,                    ' + //*      급상여처리구분          */
                '        OTH_CLS         ,                    ' + //*      기타처리구분            */
                '        SPSE            ,                    ' + //*      배우자                  */
                '        DTAX_SPRT       ,                    ' + //*      세공제부양가족          */
                '        SPRT            ,                    ' + //*      부양가족                */
                '        ROLD_SPRT       ,                    ' + //*      경로부양                */
                '        CRIPPLE         ,                    ' + //*      장애자                  */
                '        F_HUSEH         ,                    ' + //*      여자세대주              */
                '        NO_HOUSE        ,                    ' + //*      무주택                  */
                '        DINCME_D        ,                    ' + //*      맞벌이공제구분          */
                '        SPARE_1         ,                    ' + //*      예비1                   */
                '        SPARE_2         ,                    ' + //*      예비2                   */
                '        DUTY_ALWCD      ,                    ' + //*      직책수당코드            */
                '        TECH_ALWCD      ,                    ' + //*      기술수당코드            */
                '        MNTR_ALWCD      ,                    ' + //*      출납수당코드            */
                '        SPEC_ALWCD      ,                    ' + //*      별정수당코드            */
                '        SP_C_ALWCD      ,                    ' + //*      별정직책수당코드        */
                '        SP_P_ALWCD      ,                    ' + //*      별정업무보조수당코드    */
                '        SP_E_ALWCD      ,                    ' + //*      별정전문직수당코드      */
                '        AUDT_ALWCD      ,                    ' + //*      감사수당코드            */
                '        SEC_ALWCD       ,                    ' + //*      비서수당코드            */
                '        LDR_ALWCD       ,                    ' + //*      반장수당코드            */
                '        FXMN_ALWCD      ,                    ' + //*      정액수당코드            */
                '        DNGR_ALWCD      ,                    ' + //*      위험수당코드            */
                '        DWOO_ALWCD      ,                    ' + //*      대우수당코드            */
                '        PRMT_ALWCD      ,                    ' + //*      업무보조비코드          */
                '        OTH1_ALWCD      ,                    ' + //*      기타수당코드1           */
                '        OTH2_ALWCD      ,                    ' + //*      기타수당코드2           */
                '        OTH3_ALWCD      ,                    ' + //*      기타수당코드3           */
                '        OTH4_ALWCD      ,                    ' + //*      기타수당코드4           */
                '        OTH5_ALWCD      ,                    ' + //*      기타수당코드5           */
                '        UNFEE_DEDCD     ,                    ' + //*      노조회비코드            */
                '        DON_DEDCD       ,                    ' + //*      기숙사비코드            */
                '        LFUND_DEDCD     ,                    ' + //*      장기발전기금코드        */
                '        ASCN_DEDCD      ,                    ' + //*      협회비코드              */
                '        HAMSU_DEDCD     ,                    ' + //*      함수회비코드            */
                '        HAMSU_DED       ,                    ' + //*      함수회비                */
                '        PARKI_DEDCD     ,                    ' + //*      주차요금코드            */
                '        BNKLN_DEDCD     ,                    ' + //*      은행대출금코드          */
                '        TENI_DEDCD      ,                    ' + //*      테니스회비코드          */
                '        DOCT_DEDCD      ,                    ' + //*      의국회비코드            */
                '        IMMI_DEDCD      ,                    ' + //*      내과임상공제코드        */
                '        OTH1_DEDCD      ,                    ' + //*      기타공제코드1           */
                '        OTH2_DEDCD      ,                    ' + //*      기타공제코드2           */
                '        OTH3_DEDCD      ,                    ' + //*      기타공제코드3           */
                '        OTH4_DEDCD      ,                    ' + //*      기타공제코드4           */
                '        OTH5_DEDCD      ,                    ' + //*      기타공제코드5           */
                '        MIDDLE_CLS      ,                    ' + //*      중학학자금구분          */
                '        HIGH_CLS        ,                    ' + //*      고교학자금구분          */
                '        UNIV_FEE        ,                    ' + //*      대학학자금              */
                '        WK_ABS_CLS      ,                    ' + //*      근태예비                */
                '        WK_CUT_CLS      ,                    ' + //*      근태감봉구분            */
                '        WK_CUT_FDT      ,                    ' + //*      근태감봉시작일자        */
                '        WK_CUT_TDT      ,                    ' + //*      근태감봉종료일자        */
                '        WK_SIC_CLS      ,                    ' + //*      근태병가구분            */
                '        WK_SIC_FDT      ,                    ' + //*      근태병가시작일자        */
                '        WK_SIC_TDT      ,                    ' + //*      근태병가종료일자        */
                '        WK_SUS_CLS      ,                    ' + //*      근태휴직구분            */
                '        WK_SUS_FDT      ,                    ' + //*      근태휴직시작일자        */
                '        WK_SUS_TDT      ,                    ' + //*      근태휴직종료일자        */
                '        WK_EDU_CLS      ,                    ' + //*      근태연수구분            */
                '        WK_EDU_FDT      ,                    ' + //*      근태연수시작일자        */
                '        WK_EDU_TDT      ,                    ' + //*      근태연수종료일자        */
                '        WK_PA_CLS       ,                    ' + //*      근태파견구분            */
                '        WK_PA_FDT       ,                    ' + //*      근태파견시작일자        */
                '        WK_PA_TDT       ,                    ' + //*      근태파견종료일자        */
                '        PA_PL_CLS       ,                    ' + //*      파견지구분              */
                '        WK_SSP_CLS      ,                    ' + //*      근태정직구분            */
                '        WK_SSP_FDT      ,                    ' + //*      근태정직시작일자        */
                '        WK_SSP_TDT      ,                    ' + //*      근태정직종료일자        */
                '        WK_OTH1         ,                    ' + //*      근태기타근태코드1-직위해제      */
                '        WK_OTH1_FDT     ,                    ' + //*      근태기타1직위해제시작일자       */
                '        WK_OTH1_TDT     ,                    ' + //*      근태기타1직위해제종료일자       */
                '        WK_OTH2         ,                    ' + //*      근태기타근태코드2       */
                '        WK_OTH3         ,                    ' + //*      근태기타근태코드3       */
                '        OT_HOL_WK       ,                    ' + //*      특근휴근일수            */
                '        OT_OVR_TM       ,                    ' + //*      특근시간외근무시간      */
                '        OT_NGT_TM       ,                    ' + //*      특근야간근무시간        */
                '        OT_NORMAL       ,                    ' + //*      특근통상야근            */
                '        OT_PTM_WTM      ,                    ' + //*      특근시간제근무시간      */
                '        OT_PTM_OTM      ,                    ' + //*      특근시간제시간외시간    */
                '        OT_TM1          ,                    ' + //*      특근명절근무시간        */
                '        OT_TM2          ,                    ' + //*      특근시간제주휴일시간    */
                '        OT_TM3          ,                    ' + //*      특근기타시간3           */
                '        OT_TM4          ,                    ' + //*      특근기타시간4           */
                '        ABS_DAYS        ,                    ' + //*      결근일수                */
                '        OTH_PY1         ,                    ' + //*      기타지급1               */
                '        OTH_PY2         ,                    ' + //*      기타지급2               */
                '        TEEN_FEE        ,                    ' + //*      중고학자금              */
                '        TEACH_NO        ,                    ' + //*      교원공제번호            */
                '        TEACH_NUM       ,                    ' + //*      교원공제구좌수          */
                '        TEACH_MN        ,                    ' + //*      교원공제금              */
                '        TEACH_LND       ,                    ' + //*      교원공제대출금          */
                '        NPEN_MONY       ,                    ' + //*      국민연금                */
                '        NPEN_GRCD       ,                    ' + //*      국민연금등급코드        */
                '        NPEN_DCSN       ,                    ' + //*      국민연금결정액          */
                '        OTH_D_MN1       ,                    ' + //*      기타공제금액1           */
                '        OTH_D_MN2       ,                    ' + //*      기타공제금액2           */
                '        DEPOSIT         ,                    ' + //*      정산예치금              */
                '        CAREINS_NO      ,                    ' + //*      의료보험증번호          */
                '        PY_BNK_CD1      ,                    ' + //*      지급은행코드1           */
                '        PY_BOOK_1       ,                    ' + //*      급여이체통장번호1       */
                '        PY_BNK_CD2      ,                    ' + //*      지급은행코드2           */
                '        PY_BOOK_2       ,                    ' + //*      급여이체통장번호2       */
                '        B_RATE          ,                    ' + //*      상여지급율              */
                '        RET_M_NY        ,                    ' + //*      퇴직금중간정산일자      */
                '        RET_DT          ,                    ' + //      퇴직일자                //
                '        WOBO_MN         ,                    ' + //      퇴직일자                //
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
                '   isnull(NEWSTAFF_YN,''N'')  NEWSTAFF_YN   /*    신규직원 기본급 91.2%반영을 */          ' +
////신규직원 기본급 91.2%반영을 위해-end
                '  FROM  GBSALBCT                             ' +
                ' WHERE  JOBTYPE1_CD  = ''' + JOBTYPE1_CD + '''          ' +
                '   AND  ID           =  ISNULL( LTRIM(RTRIM(''' + ID_CALC + ''')), ID )  ' +
                '   AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) >= ''' + FPAY_DT + '''   ' + //* RET_DT:퇴직일자,PAY_DT:지급일자 */
                // 2009.03.23 급여지급월 1일(FPAY_DT 로 변경..)
//                '   AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT + ''' ) >= ''' + FWORK_DT + '''   ' + //* RET_DT:퇴직일자,PAY_DT:지급일자 */
                '   AND  IN_HOSPI_DT <= ''' + PAY_DT + '''               ' + //*+ 입사일자 */
                ' ORDER BY  ID                               ';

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

            clear_all_variables(); //* 급여계산에 사용되는 변수를 모두지운다. */

            tsa_ID := FieldByName('ID').AsString; //*P     개인번호                */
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
            tem_IN_HOSPI_YY := FieldByName('IN_HOSPI_YY').AsString; //*      입사년월   YYYY         */
            tem_IN_HOSPI_MM := FieldByName('IN_HOSPI_MM').AsString; //*      입사월       MM         */
            tem_IN_HOSPI_DD := FieldByName('IN_HOSPI_DD').AsString; //*      입사 일자    DD         */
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
            tsa_HAMSU_DED := FieldByName('HAMSU_DED').AsInteger; //*      함수회비코드            */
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
            tsa_WK_ABS_CLS := FieldByName('WK_ABS_CLS').AsString; //*      근태예비                */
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
            tsa_B_RATE := FieldByName('B_RATE').AsInteger; //*      상여지급율              */
            tsa_RET_M_NY := FieldByName('RET_M_NY').AsString; //*      퇴직금중간정산일자      */
            tsa_RET_DT := FieldByName('RET_DT').AsString; //*      퇴직일자                */
            tsa_WOBO_MN := FieldByName('WOBO_MN').AsInteger; //*      퇴직일자                */
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
            tsa_NEWSTAFF_YN  := FieldByName('NEWSTAFF_YN').AsString; //*     신규직원 기본급 91.2%반영을               */
////신규직원 기본급 91.2%반영을 위해-end

            if (find_end_cls(tsa_ID) = TRUE) then //* 마감처리가 되었는지 여부판단 */
            begin
                Next;
                continue;
            end;

            if (Copy(tsa_COST_UNT_CD, 1, 3) = 'BOH') and
                (Copy(tsa_WK_PA_CLS, 1, 1) = 'P') then //* 보라매이고 파견이 'P'이면 SKIP */
            begin
                Next;
                continue;
            end;

        //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
            if (i_CALC_CNT > 0) then //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
            begin
                clear_exist_personal_data();
            end;

            if (Length(tsa_WK_CUT_CLS) > 0) or //*감봉구분*/
                (Length(tsa_WK_SIC_CLS) > 0) or //*병가구분*/
                (Length(tsa_WK_SUS_CLS) > 0) or //*휴직구분*/
                (Length(tsa_WK_EDU_CLS) > 0) or //*연수구분*/
                (Length(tsa_WK_PA_CLS) > 0) or //*파견구분*/
                (Length(tsa_WK_SSP_CLS) > 0) or //*정직구분에 하나라도 값이 들어있거나*/
                ((Trim(tsa_RET_DT) > '') and (Copy(tsa_RET_DT, 1, 6) < Copy(FPAY_DT, 1, 6))) then //*퇴직일자가 들어있다면*/
            begin
                if (Length(tsa_WK_SIC_CLS) > 0) and
                    ((Length(tsa_WK_SIC_FDT) = 0) or
                    (Copy(tsa_WK_SIC_FDT, 1, 8) = '19000000')) then
                //*병가구분에 문자가 들어있고, 병가시작일자가 없거나,'19000000'으로 들어가 있으면 SKIP처리*/
                    i_pay_condition := 1
                else if (Length(tsa_WK_SUS_CLS) > 0) and
                    ((Length(tsa_WK_SUS_FDT) = 0) or
                    (Copy(tsa_WK_SUS_FDT, 1, 8) = '19000000')) then
                //*휴직구분에 문자가 들어있고, 휴직시작일자가 없거나,'19000000'으로 들어가 있으면 SKIP처리*/
                    i_pay_condition := 1
                else if (tsa_WK_PA_CLS = 'P') and
                    ((Length(tsa_WK_PA_FDT) = 0) or
                    (tsa_WK_PA_FDT = '19000000')) then
                //*파견구분에 문자가 들어있고, 파견시작일자가 없거나,'19000000'으로 들어가 있으면 SKIP처리*/
                    i_pay_condition := 1
                else if (Length(tsa_WK_SSP_CLS) > 0) and
                    ((Length(tsa_WK_SSP_FDT) = 0) or
                    (tsa_WK_SSP_FDT = '19000000')) then
                //*정직구분에 문자가 들어있고, 정직시작일자가 없거나,'19000000'으로 들어가 있으면 SKIP처리*/
                    i_pay_condition := 1
                else
                begin {/*  퇴직,휴직,파견 정직여부에 따른 처리
                if ( strncmp( tsa_WK_SUS_CLS.arr, "H", 1 ) == 0 ||
                     strncmp( tsa_WK_SSP_CLS.arr, "S", 1 ) == 0 ||
                     strncmp( tsa_WK_PA_CLS.arr,  "P", 1 ) == 0 || /p1999.08.07추가p/
                     strlen( tsa_RET_DT.arr ) > 0 )*********}
                    i_pay_condition := fn_chk_condition();
                end;
            end;

        //* 지급구분의 종류에 따라 계산한다. **/
        //if ( i_pay_condition = 1 ) then
        //begin
            //dce_dbgwrite (DCE_LOG_ERROR,"<0000>. 급여지급 skip. 개인번호 = %s \n", tsa_ID.arr );
        //    Next;
        //    continue;
        //end;


            if (Copy(tsa_WK_SUS_CLS, 1, 1) = 'H') then //* 휴직여부 구분 - 최홍석 */
            begin
                Next;
                continue;
            end;

        //*--근속년월  　CHECK--*/
            WOK_KUN := ((StrToInt(PAY_YYYY) - StrToInt(tem_IN_HOSPI_YY)) * 12);
            WOK_KUN := WOK_KUN + (StrToInt(PAY_MM) - StrToInt(tem_IN_HOSPI_MM));
            WOK_KUNYY := Trunc(WOK_KUN / 12);
            WOK_KUNMM := (WOK_KUN mod 12);

            if (WOK_KUNMM = 0) then
                WOK_KUNYY := WOK_KUNYY - 1;

            fn_get_kuntae(); //* 각종근태일자 근무일，정직일，휴직일，감봉일，직위해제기간，유학일，결근일 */

            fn_get_insabal(); //* 인사발령  정직기간,견책기간,감봉기간,직위해제기간,유학,질병,결핵기간 */

            if (Copy(BNS_KIND, 1, 1) = '5') or (Copy(BNS_KIND, 1, 1) = '6') then
            begin
                if (Copy(tsa_JOBTYPE_CD, 1, 2) = '13') or //* 임상교수     151명 */
                   (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') then //* 치과임상교수   5명 */
                begin
                    tmo_PYMT_HUND := fn_get_hobonbong_prof();
                end;
//                tmo_PYMT_BON := tmo_PYMT_HUND;
//                tmo_TVAC_BON := fn_get_tvac(); //* 명절휴가비  (AMT81) 계산 함수 */
                tmo_TVAC_BON := Trunc(tmo_PYMT_HUND * 0.6);
{
                    tmo_NORMAL_SAL := tmo_PYMT_BON + //* 100%본봉     */
                    tmo_DUTY_ALW + //* 직책수당     */
                    tmo_DWOO_ALW + //대우.... 20050914일 추가
                    tmo_AUDT_ALW + //감사
                    tmo_TECH_ALW + //* 기술수당     */
                    tmo_MNTR_ALW + //* 출납수당     */
                    tmo_SPEC_ALW + //* 별정수당     */
                    tmo_LTERM_ALW + //* 장기근속수당 */
                    tmo_LVSPRT_ALW + //* 가계보조수당 */
                    tmo_PRTRT_ALW + //* 지정진료수당   -- 20050318 추가요청
                    tmo_PROF_RSRCH + //* 선택 진료 연구비..
                    tmo_MEAL_SPRT_M + //* 급식보조비   */
                    tmo_TRAF_SPRT_M + //* 교통보조비   */
                    tmo_DNGR_ALW; //* 위험수당     */
}
                 //*    급여총액계산  */
                 fn_calc_total_prof();
            end
            else
            begin
                fn_calc_jigub_prof(); //* 급여지급항목 계산 */
                fn_calc_gongje_prof(); //* 공제사항 계산     */
            end;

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


            if (fn_update_pay() <> SUCCESS) then //*계산내역 저장. 실패값은 + 시킨다.*/
                Inc(fail_cnt);

            Application.ProcessMessages;

            Next;
        end; //* end of while- 모든 해당직원의 급여를 계산한다. */

    end;
    wADOQuery.Destroy;

    Result := fail_cnt;
end;

{*----------------------------------------------------------------------------*/
/*  각종근태일자 근무일，정직일，휴직일，감봉일，                             */
/*  직위해제기간，유학일，결근일을 구하는 함수                                */
/*----------------------------------------------------------------------------*}

procedure fn_get_kuntae();
begin
    WOK_ENDIL := StrToInt(Copy(TPAY_DT, 7, 2));
    KUN_DD := StrToInt(Copy(TPAY_DT, 7, 2));

    //* 근무일수(당월) */
    if (Trim(tsa_RET_DT) > '') then
    begin
        KUN_DD := (StrToInt(Copy(tsa_RET_DT, 7, 2)) - 1);
    end;
    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then
    begin
        KUN_DD := (StrToInt(Copy(tsa_WK_OTH1_FDT, 7, 2)) - 1);
    end;

    //* 정직기간 Begin */
    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then
    begin
        if (Copy(tsa_WK_SSP_FDT, 1, 6) < Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SSP_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                JUG_DD := StrToInt(Copy(tsa_WK_SSP_TDT, 7, 2))
            else if (Copy(tsa_WK_SSP_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                JUG_DD := StrToInt(Copy(TPAY_DT, 7, 1));
        end;
        if (Copy(tsa_WK_SSP_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SSP_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                JUG_DD := (StrToInt(Copy(tsa_WK_SSP_TDT, 7, 2))
                    - StrToInt(Copy(tsa_WK_SSP_FDT, 7, 2)) + 1)
            else if (Copy(tsa_WK_SSP_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                JUG_DD := (StrToInt(Copy(TPAY_DT, 7, 2))
                    - StrToInt(Copy(tsa_WK_SSP_FDT, 7, 2)) + 1);
        end;
    end; //* 정직기간 End */

    //* 감봉기간 Begin */
    if (Copy(tsa_WK_CUT_CLS, 1, 1) = 'A') then
    begin
        if (Copy(tsa_WK_CUT_FDT, 1, 6) < Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_CUT_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                GAM_DD := StrToInt(Copy(tsa_WK_CUT_TDT, 7, 2))
            else if (Copy(tsa_WK_CUT_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                GAM_DD := StrToInt(Copy(TPAY_DT, 7, 2));
        end;
        if (Copy(tsa_WK_CUT_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_CUT_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                GAM_DD := (StrToInt(Copy(tsa_WK_CUT_TDT, 7, 2))
                    - StrToInt(Copy(tsa_WK_CUT_FDT, 7, 2)) + 1)
            else if (Copy(tsa_WK_CUT_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                GAM_DD := (StrToInt(Copy(TPAY_DT, 7, 2))
                    - StrToInt(Copy(tsa_WK_CUT_FDT, 7, 2)) + 1);
        end;
    end; //* 감봉기간 End */

    //* 직위해제기간 Begin */
    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then
    begin
        i_NTMP1 := 0;

        HAE_MM := Trunc(day_between(tsa_WK_OTH1_TDT, tsa_WK_OTH1_FDT) / 12);

        if (Copy(tsa_WK_OTH1_FDT, 1, 6) < Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                HAE_DD := StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
            end
            else if (Copy(tsa_WK_OTH1_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                HAE_DD := StrToInt(Copy(TPAY_DT, 7, 2));
        end
        else if (Copy(tsa_WK_OTH1_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                HAE_DD := (StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2))
                    - StrToInt(Copy(tsa_WK_OTH1_FDT, 7, 2)) + 1)
            else if (Copy(tsa_WK_CUT_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                HAE_DD := (StrToInt(Copy(TPAY_DT, 7, 2))
                    - StrToInt(Copy(tsa_WK_CUT_FDT, 7, 2)) + 1);
        end;
    end; //* 직위해제 기간 End */

    //* 유학휴직기간 Begin */
    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then
    begin
        if (Copy(tsa_WK_EDU_FDT, 1, 6) < Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_EDU_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                YOU_DD := StrToInt(Copy(tsa_WK_EDU_TDT, 7, 2))
            else if (Copy(tsa_WK_EDU_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                YOU_DD := StrToInt(Copy(TPAY_DT, 7, 2));
        end
        else if (Copy(tsa_WK_EDU_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_EDU_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                YOU_DD := (StrToInt(Copy(tsa_WK_EDU_TDT, 7, 2))
                    - StrToInt(Copy(tsa_WK_EDU_FDT, 7, 2)) + 1)
            else if (Copy(tsa_WK_EDU_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                YOU_DD := (StrToInt(Copy(TPAY_DT, 7, 2))
                    - StrToInt(Copy(tsa_WK_EDU_FDT, 7, 2)) + 1);
        end;
    end; //* 유학 휴직기간 End */

    //* 질병,결핵　휴직일수 Begin */
    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') or
        (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then
    begin
        if (Copy(tsa_WK_SUS_FDT, 1, 6) < Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                HYU_DD := StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))
            else if (Copy(tsa_WK_SUS_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                HYU_DD := StrToInt(Copy(TPAY_DT, 7, 2));
        end
        else if (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                HYU_DD := (StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))
                    - StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) + 1)
            else if (Copy(tsa_WK_SUS_TDT, 1, 6) > Copy(PAY_DT, 1, 6)) then
                HYU_DD := (StrToInt(Copy(TPAY_DT, 7, 2))
                    - StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) + 1);
        end;
    end; //* 질병,결핵 휴직일수 End */
end;



{*----------------------------------------------------------------------------*/
/*  인사발령  정직기간,견책기간,감봉기간,직위해제기간,유학,질병,결핵기간      */
/*  23 : 복직     29 : 질병휴직                                               */
/*  31 : 유학휴직 35 : 정직     37 : 견책                                     */
/*  62 : 결핵휴직                                                             */
/*  71 : 직위해제                                                             */
/*  81 : 감봉1월  82 : 감봉2월  83 : 감봉3월  84 : 감봉4월  86 : 감봉6월      */
/*----------------------------------------------------------------------------*}

function fn_get_insabal(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT  ID            ,        ' + //*  개인번호      */
                '        DTE           ,        ' + //*  발령일자      */
                '        CLS_CD        ,        ' + //*  발령구분코드  */
                '        JOBTYPE_CD    ,        ' + //*  발령직종코드  */
                '        POSRK_CD      ,        ' + //*  발령직급코드  */
                '        DUTY_CD       ,        ' + //*  발령직책코드  */
                '        PYSTEP        ,        ' + //*  발령호봉      */
                '        BLN_CD        ,        ' + //*  발령소속코드  */
                '        WKAT_CD       ,        ' + //*  근무지코드    */
                '        EDTE          ,        ' + //*  발령종료일자  */
                '        JOB_CD                 ' + //*  발령직무코드  */
                'FROM    GAAPOINT               ' +
                'WHERE   ID      = :tsa_ID      ' +
                'AND     CLS_CD in ( ''23'',''29'',''31'',''35'',''37'',''62'',''71'',''81'',''82'',''83'',''84'',''86'' )  ' +
                'order   by  DTE desc   ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('인사발령테이블 읽기오류' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;

        while not Eof do
        begin
            taa_ID := FieldByName('ID').AsString;
            taa_DTE := FieldByName('DTE').AsString;
            taa_CLS_CD := FieldByName('CLS_CD').AsString;
            taa_JOBTYPE_CD := FieldByName('JOBTYPE_CD').AsString;
            taa_POSRK_CD := FieldByName('POSRK_CD').AsString;
            taa_DUTY_CD := FieldByName('DUTY_CD').AsString;
            taa_PYSTEP := FieldByName('PYSTEP').AsString;
            taa_BLN_CD := FieldByName('BLN_CD').AsString;
            taa_WKAT_CD := FieldByName('WKAT_CD').AsString;
            taa_EDTE := FieldByName('EDTE').AsString;
            taa_JOB_CD := FieldByName('JOB_CD').AsString;

            LAST_OFAFLG := StrToInt(taa_CLS_CD);

            if (Copy(taa_CLS_CD, 1, 2) = '23') then
            begin
                aFR_YY := Copy(taa_DTE, 1, 4);
                aFR_MM := Copy(taa_DTE, 5, 2);
                aFR_DD := Copy(taa_DTE, 7, 2);

                FR_YY := StrToInt(aFR_YY);
                FR_MM := StrToInt(aFR_MM);
                FR_DD := StrToInt(aFR_DD);
            end
            else
            begin
                aFR_YY := Copy(taa_DTE, 1, 4);
                aFR_MM := Copy(taa_DTE, 5, 2);
                aFR_DD := Copy(taa_DTE, 7, 2);

                WOK_OFAYY := StrToInt(aFR_YY);
                WOK_OFAMM := StrToInt(aFR_MM);
                WOK_OFADD := StrToInt(aFR_DD);
            end;

            case (StrToInt(taa_CLS_CD)) of //* 최홍석 근태별 기간산정 */
                35: begin //* 정직 */
                        WOK_35 := WOK_35 + (WOK_OFAYY * 12 + WOK_OFAMM) - (FR_YY * 12 + FR_MM);
                    end;
                37: begin //* 견책 */
                          //* WOK_37 = WOK_37 + (WOK_OFAYY*12 + WOK_OFAMM) - (FR_YY*12 + FR_MM);*/
                        WOK_37 := WOK_37 + 3;
                    end;
                81..86: begin //* 감봉 1,2,3,4,5,6월 */
                          //* WOK_81_86 = WOK_81_86 + (WOK_OFAYY*12 + WOK_OFAMM) - (FR_YY*12 + FR_MM); */
                        case (StrToInt(taa_CLS_CD)) of
                            81: WOK_81_86 := WOK_81_86 + 1;
                            82: WOK_81_86 := WOK_81_86 + 2;
                            83: WOK_81_86 := WOK_81_86 + 3;
                            84: WOK_81_86 := WOK_81_86 + 4;
                            85: WOK_81_86 := WOK_81_86 + 5;
                            86: WOK_81_86 := WOK_81_86 + 6;
                        end;
                    end;
                71: //* 직위해제 */
                    WOK_71 := WOK_71 + (WOK_OFAYY * 12 + WOK_OFAMM) - (FR_YY * 12 + FR_MM);
                31: //* 유학휴직 */
                    WOK_31 := WOK_31 + (WOK_OFAYY * 12 + WOK_OFAMM) - (FR_YY * 12 + FR_MM);
                29: //* 질병휴직 */
                    WOK_29 := WOK_29 + (WOK_OFAYY * 12 + WOK_OFAMM) - (FR_YY * 12 + FR_MM);
                62: //* 결핵휴직 */
                    WOK_62 := WOK_62 + (WOK_OFAYY * 12 + WOK_OFAMM) - (FR_YY * 12 + FR_MM);
            end;
            Next;
        end; //* while */
    end;
    wADOQuery.Destroy;
    Result := 0;
end;

{*----------------------------------------------------------------------------*/
/*     교수직　급여계산처리                                                   */
/*----------------------------------------------------------------------------*}

procedure fn_calc_jigub_prof();
begin
    {***********본봉산정 시작 **************************************/
    /*  임상교수요원본봉산정처리 본봉 = 호봉급 본봉  (AMT01) 계산  */
    /*  직종이 13,23,80인 사람들만 호봉급본봉을 산정한다.          *}
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '13') or //* 임상교수     151명 */
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') or //* 치과임상교수   5명 */
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '80') then //* 촉탁의사       1명 */
    begin
        tmo_PYMT_HUND := fn_get_hobonbong_prof();
    end
    else if (Copy(tsa_JOBTYPE_CD, 1, 2) = '24') then
    begin
        tmo_PYMT_HUND := fn_get_hobonbong_prof_fix(); //* 2006-05-23 P6001 서광석 촉탁 교수직 포함(신정선샘 요청) 본봉 */
        tmo_BNS := fn_get_hobonbong_prof_fix_bns(); //* 2006-05-23 P6001 서광석 촉탁 교수직 포함(신정선샘 요청) 일반상여 */
    end;

    tmo_PYMT_BON := tmo_PYMT_HUND;
//     tmo_PYMT_BBNS := tmo_PYMT_BNS;

    //* 근태에의한　본봉일할계산처리                  (AMT02) 계산  */
    if (tmo_PYMT_HUND > 0) then
        tmo_PYMT_BON := fn_calc_ilhal_prof();

    //* 결근１일당　２／３감액 나머지는 정상*/
    if (tsa_ABS_DAYS > 0) then
    begin
        WK_COMP1 := Trunc(tmo_PYMT_BON / WOK_ENDIL);
        WK_COMP2 := Trunc(WK_COMP1 * tsa_ABS_DAYS * 2 / 3);
    end;

    tmo_PYMT_BON := cut_10((tmo_PYMT_BON - WK_COMP2) + 5);

    //***********본봉산정 종료 **************************************/

    //* 제수당 산정  (AMT03) ~ (AMT85) */
    fn_get_sudang_prof();


    //* 상여금 산정 */
    tmo_PTRAIN_MN := fn_get_bns_prof(); //* 기계지원비

    //tmo_BNS  := fn_get_bns_prof_1();  //* 기말수당

    (*
    // tmo_INCNTIV := fn_get_bns_prof_1(); //* 기말수당
    // 2007-03 월 임상교수요원 월별 보수지급항목에 변경에 따라 기말수당 없어짐.(총무과 신정선 요청)
    *)


    //* 일할 계산 → 입사일기준　일개월미만근무자　급여일할계산 */
    fn_calc_ilhal_less1_prof();


   //* 단수처리(반올림 후 cut_10) */
    fn_calc_cut_prof();


    tmo_NORMAL_SAL := tmo_PYMT_BON + //* 100%본봉     */
        tmo_DUTY_ALW + //* 직책수당     */
        tmo_DWOO_ALW + //대우.... 20050914일 추가
        tmo_AUDT_ALW + //감사
        tmo_TECH_ALW + //* 기술수당     */
        tmo_MNTR_ALW + //* 출납수당     */
        tmo_SPEC_ALW + //* 별정수당     */
        tmo_LTERM_ALW + //* 장기근속수당 */
        tmo_LVSPRT_ALW + //* 가계보조수당 */
        tmo_PRTRT_ALW + //* 지정진료수당   -- 20050318 추가요청
        tmo_PROF_RSRCH + //* 선택 진료 연구비..
        tmo_MEAL_SPRT_M + //* 급식보조비   */
        tmo_TRAF_SPRT_M + //* 교통보조비   */
        tmo_DNGR_ALW; //* 위험수당     */

    //*    급여총액계산  */
    fn_calc_total_prof();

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

    

end; //* fn_calc_jigub_prof */

{*----------------------------------------------------------------------------*
 *      교수직 호봉급본봉 산정 - 급여항목금액Table(GBPYNMMT) 읽기             *
 *----------------------------------------------------------------------------*}

function fn_get_hobonbong_prof_fix_bns(): Integer;
//* 2006-05-23 P6001 서광석 촉탁 교수직 포함(신정선샘 요청) 일반상여 */
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;

    i_NTMP1 := 0;

    if (Length(tsa_ID) = 0) then
    begin
        Result := i_NTMP1;
        Exit;
    end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT  BNS                      ' +
                '   FROM  GBMOSALT_FIX                   ' +
                '  WHERE  ID = :tsa_ID          ';
            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('호봉급본봉 읽기오류' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    Result := i_NTMP1;
end;

function fn_get_hobonbong_prof_fix(): Integer;
//* 2006-05-23 P6001 서광석 촉탁 교수직 포함(신정선샘 요청) 본봉 */
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;

    i_NTMP1 := 0;

    if (Length(tsa_ID) = 0) then
    begin
        Result := i_NTMP1;
        Exit;
    end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT  NORMAL_SAL                      ' +
                '   FROM  GBMOSALT_FIX                   ' +
                '  WHERE  ID = :tsa_ID          ';
            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('호봉급본봉 읽기오류' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    Result := i_NTMP1;
end;


function fn_get_hobonbong_prof(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;

    i_NTMP1 := 0;

    if (Length(tsa_NEW_PYSTEP) = 0) then
    begin
        Result := i_NTMP1;
        Exit;
    end;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT  ITM_MN                      ' +
                '   FROM  GBPYNMMT                   ' +
                '  WHERE  ITM_LAR_CD = ''EB''          ' +
                '    AND  ITM_SMA_CD = :tsa_JOBTYPE1_CD || :tsa_NEW_PYSTEP ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_JOBTYPE1_CD').Value := tsa_JOBTYPE1_CD;
            Parameters.ParamByName('tsa_NEW_PYSTEP').Value := tsa_NEW_PYSTEP;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wADOQuery.Destroy;
                ShowMessage('호봉급본봉 읽기오류' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    Result := i_NTMP1;
end;

{*----------------------------------------------------------------------------*
 *     근태에 의한　본봉일할계산처리                                          *
 *----------------------------------------------------------------------------*}

function fn_calc_ilhal_prof(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

    //* 퇴직일이　１일이면　지급불가(면직일제외) */
    if (Copy(tsa_RET_DT, 7, 2) = '01') then
    begin
        i_return := 0;
        Result := i_return;
        Exit;
    end;

    //* ２년미만　일할계산 */
    if (Trim(tsa_RET_DT) > '') then
    begin
        if (WOK_KUNYY < 2) then
        begin
            i_return := Trunc(tmo_PYMT_HUND * KUN_DD / WOK_ENDIL);
            Result := i_return;
            Exit;
        end;
    end;

    //* 파면　일할계산 */
    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then
    begin
        i_return := Trunc(tmo_PYMT_HUND * KUN_DD / WOK_ENDIL);
        Result := i_return;
        Exit;
    end;

    //* 정직기간은　２／３ 감 && 나머지는　정상*/
    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_return := Trunc(tmo_PYMT_HUND * JUG_DD / WOK_ENDIL / 3);
            i_return := (i_return +
                Trunc(tmo_PYMT_HUND * (WOK_ENDIL - JUG_DD) / WOK_ENDIL));
            Result := i_return;
            Exit;
        end;
    end;

    //* 감봉기간은　１／３ 감 && 나머지는　정상*/
    if (Copy(tsa_WK_CUT_CLS, 1, 1) = 'A') then
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_CUT_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_CUT_TDT, 1, 6)) then
        begin
            i_return := Trunc(tmo_PYMT_HUND * GAM_DD / WOK_ENDIL * 2 / 3);
            i_return := (i_return +
                Trunc(tmo_PYMT_HUND * (WOK_ENDIL - GAM_DD) / WOK_ENDIL));
            Result := i_return;
            Exit;
        end;
    end;

    //* 직위해제기간이　３개월이상　５０％ 아니면　８０％(TO가 없으면　８０％)*/
    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            if (HAE_MM >= 3) then
                i_return := Trunc(tmo_PYMT_HUND * 0.5)
            else
                i_return := Trunc(tmo_PYMT_HUND * 0.8);
            Result := i_return;
            Exit;
        end;
    end;

    //* 유학휴직 해당기간의　５０％ 나머지는 정상*/
    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_return := Trunc(tmo_PYMT_HUND * YOU_DD / WOK_ENDIL * 0.5);
            i_return := (i_return +
                Trunc(tmo_PYMT_HUND * (WOK_ENDIL - YOU_DD) / WOK_ENDIL));
            Result := i_return;
            Exit;
        end;
    end;

    //* 질병휴직 해당기간의　７０％ 나머지는 정상*/
    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') then
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            i_return := Trunc(tmo_PYMT_HUND * HYU_DD / WOK_ENDIL * 0.7);
            i_return := (i_return +
                Trunc(tmo_PYMT_HUND * (WOK_ENDIL - HYU_DD) / WOK_ENDIL));
            Result := i_return;
            Exit;
        end;
    end;

    //* 결핵휴직 해당기간의　８０％ 나머지는 정상*/
    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            i_return := Trunc(tmo_PYMT_HUND * HYU_DD / WOK_ENDIL * 0.8);
            i_return := (i_return +
                Trunc(tmo_PYMT_HUND * (WOK_ENDIL - HYU_DD) / WOK_ENDIL));
            Result := i_return;
            Exit;
        end;
    end;

    Result := tmo_PYMT_BON;

end;


{*----------------------------------------------------------------------------*
   제수당 산정 (AMT03) ~ (AMT85)
 *----------------------------------------------------------------------------*}

procedure fn_get_sudang_prof();
var
    PAY_01, PAY_02, PAY_03, PAY_04, PAY_05, PAY_06, PAY_07, PAY_08, PAY_09, PAY_10, PAY_11, PAY_G01: LongInt;
    sSql: string;
    wADOQuery: TADOQuery;
begin

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    PAY_01 := 0;
    PAY_02 := 0;
    PAY_03 := 0;
    PAY_04 := 0;
    PAY_05 := 0;
    PAY_06 := 0;
    PAY_07 := 0;
    PAY_08 := 0;
    PAY_09 := 0;
    PAY_10 := 0;
    PAY_11 := 0;
    PAY_G01 := 0;
    with wADOQuery do
    begin
        try
            Sql.Clear;
          //진료수당,	감정,	대학생,	선택진료수당,	선택진료연구비,	교수치과성과급

            sSql := 'SELECT PAY_01,PAY_02,PAY_03,PAY_04,PAY_05,PAY_06,PAY_07,PAY_08,PAY_09,PAY_10,PAY_11,PAY_G01 FROM GBTEACH_PAY ' +
                '  WHERE PROC_DT LIKE :PAY_YM_1 || ''%''         ' +
                '    AND ID    =  :tsa_ID ';
            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM_1').Value := PAY_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;
            PAY_01 := wADOQuery.Fields[0].AsInteger;
            PAY_02 := wADOQuery.Fields[1].AsInteger;
            PAY_03 := wADOQuery.Fields[2].AsInteger;
            PAY_04 := wADOQuery.Fields[3].AsInteger;
            PAY_05 := wADOQuery.Fields[4].AsInteger;
            PAY_06 := wADOQuery.Fields[5].AsInteger;
            PAY_07 := wADOQuery.Fields[6].AsInteger;
            PAY_08 := wADOQuery.Fields[7].AsInteger;
            PAY_09 := wADOQuery.Fields[8].AsInteger;
            PAY_10 := wADOQuery.Fields[9].AsInteger;
            PAY_11 := wADOQuery.Fields[10].AsInteger;
            PAY_G01 := wADOQuery.Fields[11].AsInteger;
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('교수 수당항목 ERROR' + #13#10 + '[' + E.Message + ']');
               //Exit;
            end;
        end;
    end;


    //*    직책수당      (AMT03)  */
    if (Length(tsa_DUTY_ALWCD) > 0) then
    begin
        tmo_DUTY_ALW := fn_get_pynmmt('SC', tsa_DUTY_ALWCD);
    end;

    //* 연수휴직,해외연수자 SKIP처리 */
    if ((Copy(tsa_WK_EDU_CLS, 1, 1) = '1') or
        (Copy(tsa_WK_EDU_CLS, 1, 1) = '2')) and
        (Copy(tsa_WK_EDU_FDT, 1, 6) < Copy(PAY_DT, 1, 6)) and
        ((Copy(tsa_WK_EDU_FDT, 1, 6) < Copy(FWORK_DT, 1, 6)) or
        (Copy(tsa_WK_EDU_FDT, 1, 8) = Copy(FWORK_DT, 1, 8))) then
    begin
        if (Copy(tsa_WK_EDU_TDT, 1, 6) < Copy(PAY_DT, 1, 6)) then
        begin
            //* 주의! 6번을 먼저 구해야 지정진료시간을 읽을 수 있다.*/
            tmo_PRTRT_ALW := PAY_04; //fn_get_prtr();   //* 지정진료수당(AMT06) 계산 함수 */
            tmo_TRT_ALW := PAY_01; //fn_get_trta();   //* 진료수당    (AMT05) 계산 함수 */
            //tmo_PROF_RSRCH := fn_get_tech();   //* 선택진료연구비    (AMT07) 계산 함수 */
            tmo_PROF_RSRCH := PAY_05; //fn_get_tech();   //* 선택진료연구비    (AMT07) 계산 함수 */
        end;
    end
    else
    begin
        //* 쭈의! 6번을 먼저 구해야 지정진료시간을 읽을 수 있다.*/
        tmo_PRTRT_ALW := PAY_04; //fn_get_prtr();   //* 지정진료수당(AMT06) 계산 함수 */
        tmo_TRT_ALW := PAY_01; //fn_get_trta();   //* 진료수당    (AMT05) 계산 함수 */
        //tmo_PROF_RSRCH := fn_get_tech();   //* 선택진료연구비  (AMT07) 계산 함수 */
        tmo_PROF_RSRCH := PAY_05; //fn_get_tech();   //* 선택진료연구비  (AMT07) 계산 함수 */
    end;

    tmo_UNFEE_MN := PAY_11;
    tmo_LTERM_ALW := fn_get_lter(); //* 장기근속수당(AMT14) 계산 함수 */
    tmo_MEAL_SPRT_M := fn_get_meal(); //* 급식보조비  (AMT16) 계산 함수 */
    tmo_TRAF_SPRT_M := fn_get_traf(); //* 교통보조비  (AMT17) 계산 함수 */
    tmo_FAMLY_ALW := fn_get_faml(); //* 가족수당    (AMT18) 계산 함수 */
    //tmo_PROF_RSRCH  := fn_get_Prof_rsrch();  //* 선택진료연구비  *//
    tmo_UNIV_SPRT := PAY_03;
    if (PAY_MM = '03') or
        (PAY_MM = '05') or
        (PAY_MM = '08') or
        (PAY_MM = '11') then
    begin
        tmo_TEEN_FEE := get_SCHFREE('1');
    end;

          //*    대학학자금        */
    if ((PAY_MM = '03') or
        (PAY_MM = '09')) then

    begin
        tmo_UNIV_SPRT := get_SCHFREE('2');
    end;

    //tmo_TEEN_FEE    := tsa_TEEN_FEE;      //* 중고학자금  (AMT25) 계산 함수 */
    //tmo_UNIV_SPRT   := tsa_UNIV_FEE;      //* 대학학자금  (AMT26) 계산 함수 */
    //tmo_TEEN_FEE    := fn_get_teen();      //* 중고학자금  (AMT25) 계산 함수 */
    //tmo_UNIV_SPRT   := fn_get_univ();      //* 대학학자금  (AMT26) 계산 함수 */
    tmo_PRMT_ALW := fn_get_prmt(); //* 업무보조비  (AMT27) 계산 함수 */
    tmo_PTRAIN_MN := fn_get_ptra(); //* 체력단련비  (AMT36) 계산 함수 */
    tmo_ATT_ALW := fn_get_atta(); //* 정근수당    (AMT37) 계산 함수 */
    tmo_TVAC_BON := fn_get_tvac(); //* 명절휴가비  (AMT81) 계산 함수 */
    tmo_RSRCH_ALW := fn_get_rsrc(); //* 연구보조비  (AMT82) 계산 함수 */
    tmo_NT_TEACH_S := PAY_08; //* 국고교원보조(AMT83) 계산 함수 -> 봉급조정수당*/
    //tmo_NT_TEACH_S  := fn_get_ntte();      //* 국고교원보조(AMT83) 계산 함수 */
    //tmo_FX_EDU_S    := fn_get_fxed();      //* 기타지급2로 변경 */
    tmo_TEXT_RSRCH := fn_get_text(); //* 교재연구비  (AMT85) 계산 함수 */

    tmo_OTH2_ALW := tsa_WOBO_MN; //* 보건수당
{//20040527  치과성과급 GBDENEXT 테이블 없음
    tmo_PROF_DENBN  := fn_get_denbn();     //* 치과성과급 (AMT13) 계산 함수 */
}
    tmo_PROF_DENBN := PAY_06;
    // 감정수당
    tmo_OTHER_PY1 := PAY_02; //* 기타지급1 1999.07.06 추가     */
    tmo_OTHER_PY2 := PAY_09; //* 기타지급1 1999.07.06 추가     */
    tmo_FX_EDU_S := PAY_10; //* 진료관련연구비 2006-12-19 */

    //봉급조정수당 추가....//20041123 - 신정선 추가...
    //tmo_LDR_ALW     :=  Fn_Get_LDR_ALW();
    //tmo_LDR_ALW     :=  PAY_08;   //업로으 변경  20041223 신정선
    tmo_OTH_DR := PAY_07; //*-- 기타의국    -- 차액보전금 --*/
    //tmo_OTH_D_MN1   :=  PAY_G01;      //*      기타공제금액1            AMT(70) 기타공제금액1*/

    if Trim(SP_C_KIND) = '1' then
        tmo_SP_C_ALW := fn_get_pynmmt('EG', 'M1'); //*    업무지원비  */

end; //* fn_get_sudang_prof */




function Fn_Get_LDR_ALW(): Integer;
begin
    i_NTMP1 := 0;
    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;
    if (PAY_MM <> '11') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;


    i_NTMP1 := RRound(Trunc(tmo_PYMT_HUND * 0.25));
    Result := i_NTMP1;

end;

//********* (AMT05) 진료수당 구하기 BEGIN ************/

function fn_get_trta(): Integer;
begin
    i_NTMP1 := 0;

    //*-- 기초，외래교수 SKIP 98년 5월부터 --*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '11') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '12') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '21') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '22') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '80') then //* '80'추가- 1999.10.22 */
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_IN_HOSPI_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;
    i_NTMP1 := fn_get_pynmmt('EJ', 'BG');
{**    if ( tsa_OT_PTM_WTM != 0 )
기본정보의 시간을 읽는 것이 아니라 지정진료테이블의 시간을 읽는 것으로 변경 1999.09.22 **}
    if (tsp_ADTRT_TM = 0) then //* 진료시간이 없으면 진료수당이 없도록 */
    begin
        i_NTMP1 := 0;
    end
    else
    begin
        i_NTMP1 := tsp_ADTRT_TM * 4500;
    end;
    if (fn_gbexcept_cls('1') > 0) then
    begin
        i_NTMP1 := 0;
    end;

    Result := i_NTMP1;

end;
//********* (AMT05) 진료수당 구하기 END ************/


//********* (AMT06) 지정진료수당 구하기 BEGIN ************/

function fn_get_prtr(): Integer;
begin
    c_CTMP1 := '';
    c_POSRK_CD := ''; //* 전월과 직급이 틀린 사람 체크용 */
    i_NTMP1 := 0;

    tsp_ADTRT_MN := 0; //* 입원지정진료비 */
    tsp_OTRT_MN := 0; //* 외래지정진료비 */
    tsp_ADTRT_TM := 0; //* 입원진료시간   */
    tsp_OTRT_TM := 0; //* 외래진료시간   */


    if (Copy(tsa_WK_PA_CLS, 1, 1) = 'P') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;


    //*-- 치과기초교수　SKIP --*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '21') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_IN_HOSPI_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (fn_gbmosalt_1ago() = SUCCESS) then //*-- 전월 급여실적 체크 --*/
    begin
        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '11') or
            (fn_gbexcept_cls('4') > 0) then //*지정진료 기초교수 지급에 있으면*/
        begin
            //* 전월급여와 현재 기본정보의 직급이 틀린경우 */
            if (tmo_POSRK_CD <> tsa_POSRK_CD) then
            begin
                c_POSRK_CD := tmo_POSRK_CD;
            end
            else
            begin
                c_POSRK_CD := tsa_POSRK_CD;
            end;

            case (StrToInt(c_POSRK_CD)) of
                11: begin
                        c_CTMP1 := '801';
                    end;
                12: begin
                        c_CTMP1 := '802';
                    end;
                13: begin
                        c_CTMP1 := '803';
                    end;
                16: begin
                        c_CTMP1 := '804';
                    end;
            end;
            i_NTMP1 := fn_get_pynmmt('EG', c_CTMP1);
        end
        else
        begin
            if (Copy(tsa_JOBTYPE_CD, 1, 2) = '20') then
            begin
                if (tmo_POSRK_CD <> tsa_POSRK_CD) then
                begin
                    c_POSRK_CD := tmo_POSRK_CD;
                end
                else
                begin
                    c_POSRK_CD := tsa_POSRK_CD;
                end;

                i_NTMP1 := fn_get_2_jijn();
            end
            else
            begin
                if (fn_gbexcept_cls('4') = 0) then //*지정진료 기초교수로 등록되어 있지 않으면*/
                begin
                    if (tmo_POSRK_CD <> tsa_POSRK_CD) then
                    begin
                        c_POSRK_CD := tmo_POSRK_CD;
                    end
                    else
                    begin
                        c_POSRK_CD := tsa_POSRK_CD;
                    end;

                    i_NTMP1 := fn_get_1_jijn();
                end;
            end;
        end;
    end
    else
    begin
        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '11') or
            (fn_gbexcept_cls('4') > 0) then //*지정진료 기초교수 지급에 있으면*/
        begin
            case (StrToInt(tsa_POSRK_CD)) of
                11: begin
                        c_CTMP1 := '801';
                    end;
                12: begin
                        c_CTMP1 := '802';
                    end;
                13: begin
                        c_CTMP1 := '803';
                    end;
                16: begin
                        c_CTMP1 := '804';
                    end;
            end;

            i_NTMP1 := fn_get_pynmmt('EG', c_CTMP1);
        end
        else
        begin
            if (Copy(tsa_JOBTYPE_CD, 1, 2) = '20') then
            begin
                i_NTMP1 := fn_get_2_jijn();
            end
            else
            begin
                if (fn_gbexcept_cls('4') = 0) then //*지정진료 기초교수로 등록되어 있지 않으면*/
                begin
                    i_NTMP1 := fn_get_1_jijn();
                end;
            end;
        end;
    end;

    Result := i_NTMP1;
end;
//********* (AMT06) 지정진료수당 구하기 END ************/

{*------------------------------------------------------
   전월 급여실적 체크
 ------------------------------------------------------*}

function fn_gbmosalt_1ago(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT JOBTYPE_CD,                     ' +
                '   POSRK_CD                   ' +
                '   FROM  GBMOSALT                   ' +
                '  WHERE PY_DT LIKE :PAY_YM_1 || ''%''         ' +
//*                AND PY_CD = :PAY_CD*/
            '    AND HOSPI_CLS = ''1'' ' +
                '    AND ID    =  :tsa_ID ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM_1').Value := PAY_YM_1;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            tmo_JOBTYPE_CD := Fields[0].AsString;
            tmo_POSRK_CD := Fields[1].AsString;
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('전월 급여실적이 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    Result := SUCCESS;
end;


{*--------------------------------------------------------
    지정진료　재산정처리
 --------------------------------------------------------*}

function fn_get_1_jijn(): Integer;
var
    i_JIYUL: Real;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;
    i_JIYUL := 0.00000;

    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT  ISNULL(ADTRT_MN, 0 ),   ' + //* 입원지정진료비 */
                '         ISNULL(OTRT_MN , 0 ),  ' + //* 외래지정진료비 */
                '         ISNULL(ADTRT_TM, 0 ),  ' + //* 입원진료시간 - 복지과에서 입력하는 진료시간 */
                '         OTRT_TM      ' + //* 외래진료시간 - 미사용.*/
                '   FROM  GBSPACUT            ' +
                '  WHERE  ACT_YR_MON = :PAY_YM  ' +
                '    AND  ID = :tsa_ID         ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM').Value := PAY_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            tsp_ADTRT_MN := Fields[0].AsInteger;
            tsp_OTRT_MN := Fields[1].AsInteger;
            tmo_POSRK_CD := Fields[2].AsString;
            tsp_OTRT_TM := Fields[3].AsInteger;

        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('전월 급여실적이 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    //*지급율은 소숫점 5자리까지. 지급율 = 실수납액÷조정발생액×100 */
    if JIYUL <> '' then
    begin
        i_JIYUL := StrToFloat(JIYUL);
    end;

    if (tsp_ADTRT_MN > 0) and (i_JIYUL > 0) then
        i_NTMP1 := Trunc(tsp_ADTRT_MN * i_JIYUL);
    i_NTMP1 := Trunc(i_NTMP1 / 100);

    i_NTMP1 := i_NTMP1 + tsp_OTRT_MN;

    //*-- 외래교수는　특진외래에　＊　０．８ --*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '12') then
        i_NTMP1 := Trunc(i_NTMP1 * 0.8);

    i_NTMP1 := cut_10(i_NTMP1 + 5);


    //**-- 지정진료상하한선 테이블 ACCESS --**/

    with wADOQuery do
    begin
        Close;
        try
            Sql.Clear;

            sSql := 'SELECT POSRK_CD,  ' + //* 직급   */
                '        MAX_VALUE,' + //* 상한선 */
                '        MIN_VALUE ' + //* 하한선 */
                '   FROM GBSPALHT  ' + //* 지정진료상하한선 테이블 */
                '  WHERE POSRK_CD = :c_POSRK_CD ';

            Sql.Add(sSql);
            Parameters.ParamByName('c_POSRK_CD').Value := c_POSRK_CD;

            Open;
            tlh_POSRK_CD := Fields[0].AsString;
            tlh_MAX_VALUE := Fields[1].AsInteger;
            tlh_MIN_VALUE := Fields[2].AsInteger;

            if IsEmpty then
            begin
                wADOQuery.Destroy;

                i_NTMP1 := 0;
                Result := i_NTMP1;
                Exit;
            end;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('지정진료상하한선 테이블 읽기 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    //*-- 상한선 판단 --*/
    if (i_NTMP1 > tlh_MAX_VALUE) then
    begin
        i_NTMP1 := tlh_MAX_VALUE; //*계산된 값이 상한선보다 높으면 상한선 까지.*/
    end
    else
    begin
        //*-- 외래교수는　하한선적용안함 --*/
        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '12') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '22') then
        begin
            Result := i_NTMP1;
            Exit;
        end
        else
        begin
            if (i_NTMP1 < tlh_MIN_VALUE) then
                i_NTMP1 := tlh_MIN_VALUE;
        end;

        //*-- 직급의　하한선　지급（미진료의사） --*/
        if (fn_gbexcept_cls('2') > 0) then
            i_NTMP1 := tlh_MIN_VALUE;

        //*-- 직급의　상한선　지급（원장.진료부원장.소아부원장） --*/
        if (fn_gbexcept_cls('3') > 0) then
            i_NTMP1 := tlh_MAX_VALUE;
    end;
    Result := i_NTMP1;

end;

{*--------------------------------------------------------
     치과겸직교수　지정진료　재산정처리
 --------------------------------------------------------*}

function fn_get_2_jijn(): Integer;
var
    wADOQuery: TADOQuery;
    sSql, NPY_MON: string;
    wRc, i_return: Integer;
begin
    Result := 0;
    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    NPY_MON := '';
    if StrToInt(Copy(PAY_YM, 5, 2)) = 12 then
        NPY_MON := IntToStr(StrToInt(Copy(PAY_YM, 1, 4)) - 1) + '01'
    else
    begin
        if StrToInt(Copy(PAY_YM, 5, 2)) < 10 then
            NPY_MON := Copy(PAY_YM, 1, 4) + '0' + IntToStr(StrToInt(Copy(PAY_YM, 5, 2)) - 1)
        else
            NPY_MON := Copy(PAY_YM, 1, 4) + IntToStr(StrToInt(Copy(PAY_YM, 5, 2)) - 1);
    end;

    with wADOQuery do
    begin
        try
            Sql.Clear;

            sSql := 'SELECT  ADTRT_MN,   ' + //* 입원지정진료비 */
                '         OTRT_MN ,  ' + //* 외래지정진료비 */
                '         ADTRT_TM,  ' + //* 입원진료시간 - 복지과에서 입력하는 진료시간 */
                '         OTRT_TM    ' + //* 외래진료시간 - 미사용.*/
                '   FROM  GBSPACUT   ' +
                '  WHERE  ACT_YR_MON = :PAY_YM ' +
                '    AND  ID = :tsa_ID         ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM').Value := NPY_MON;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            tsp_ADTRT_MN := Fields[0].AsInteger;
            tsp_OTRT_MN := Fields[1].AsInteger;
            tsp_ADTRT_TM := Fields[2].AsInteger;
            tsp_OTRT_TM := Fields[3].AsInteger;
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('지정진료 재산정처리 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

{***
    i_NTMP1 = tsp_ADTRT_MN + tsp_OTRT_MN ;

    i_NTMP1 = (INT)( i_NTMP1 * 0.5 );

    i_NTMP1 = cut_10( i_NTMP1 + 5 );
1999.11.23 치과지정진료 계산식 변경. 이동규&김성철 책임짐..
*******}

    if (tsp_OTRT_MN = 0) then //* 외래지정진료비가 없으면 지정진료�. */
    begin
        Result := i_NTMP1;
        Exit;
    end;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    with wADOQuery do
    begin
        try
            Close;
            Sql.Clear;

          //**-- 지정진료상하한선 테이블 ACCESS --**/
            sSql := ' SELECT POSRK_CD,  ' + //* 직급   */
                '         MAX_VALUE, ' + //* 상한선 */
                '         MIN_VALUE  ' + //* 하한선 */
                '    FROM GBSPALHT   ' + //* 지정진료상하한선 테이블 */
                '   WHERE POSRK_CD = :c_POSRK_CD ';

            Sql.Add(sSql);
            Parameters.ParamByName('c_POSRK_CD').Value := c_POSRK_CD;

            Open;
            tlh_POSRK_CD := Fields[0].AsString;
            tlh_MAX_VALUE := Fields[1].AsInteger;
            tlh_MIN_VALUE := Fields[2].AsInteger;

            if IsEmpty then
            begin
                wADOQuery.Destroy;

                Result := i_NTMP1;
                Exit;
            end;

            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('지정진료상하한선 테이블 읽기 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    i_NTMP1 := tsp_OTRT_MN;

    //*-- 상한선 판단 --*/
    if (i_NTMP1 > tlh_MAX_VALUE) then
    begin
        i_NTMP1 := tlh_MAX_VALUE; //*계산된 값이 상한선보다 높으면 상한선 까지.*/
    end
    else if (i_NTMP1 < tlh_MIN_VALUE) then
    begin
        i_NTMP1 := tlh_MIN_VALUE;
    end
    else
        i_NTMP1 := tsp_OTRT_MN;

    {*-- 상한선　적용 (치과　지정진료　자료가　없을경우）
    i_NTMP1 = tlh_MAX_VALUE ;--*}

    Result := i_NTMP1;
end;


//********* (AMT07) 기술수당(지진연구비) 구하기 BEGIN - 교수직연구비로 column이 추가됐슴.************/

function fn_get_tech(): Integer;
begin
    c_POSRK_CD := ''; //* 전월과 직급이 틀린 경우 체크용 */
    i_NTMP1 := 0;

    if (Copy(tsa_WK_PA_CLS, 1, 1) = 'P') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(PAY_YM, 1, 6) < '199904') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_IN_HOSPI_DT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (tmo_POSRK_CD <> tsa_POSRK_CD) then //*현재직급과 전달직급이 틀리면, 전달직급을 넣는다.*/
    begin
        if (Length(tmo_POSRK_CD) > 0) then //*전달직급이 있는 경우임. 전달직급이 없으면 그냥 현재 직급을 사용한다.*/
        begin
            c_POSRK_CD := tmo_POSRK_CD;
        end
        else
        begin
            c_POSRK_CD := tsa_POSRK_CD;
        end;
    end
    else //* 전달직급이 없으면 그냥 현재 직급을 사용한다.*/
    begin
        c_POSRK_CD := tsa_POSRK_CD;
    end;


    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '10') or //* 겸직교수 */
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '13') or //* 임상교수 */
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '80') then //* 촉탁교수 */
    begin
        case (StrToInt(c_POSRK_CD)) of
            11: begin
                    c_CTMP1 := '901';
                end;
            12: begin
                    c_CTMP1 := '902';
                end;
            13: begin
                    c_CTMP1 := '903';
                end;
            16: begin
                    c_CTMP1 := '904';
                end;
        end;
    end;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '11') or
        (fn_gbexcept_cls('4') > 0) then //* 지정진료 기초교수 */
    begin
        case (StrToInt(c_POSRK_CD)) of
            11: begin
                    c_CTMP1 := '905';
                end;
            12: begin
                    c_CTMP1 := '906';
                end;
            13: begin
                    c_CTMP1 := '907';
                end;
            16: begin
                    c_CTMP1 := '908';
                end;
        end;
    end;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '20') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') then
    begin
        case (StrToInt(c_POSRK_CD)) of
            11: begin
                    c_CTMP1 := '909';
                end;
            12: begin
                    c_CTMP1 := '910';
                end;
            13: begin
                    c_CTMP1 := '911';
                end;
            16: begin
                    c_CTMP1 := '912';
                end;
        end;
    end;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '12') then
    begin
        c_CTMP1 := '917';
    end;


    i_NTMP1 := fn_get_pynmmt('EG', c_CTMP1);
    Result := i_NTMP1;

end;
//********* (AMT07) 기술수당(지진연구비) 구하기 END ************/


//********* (AMT14) 장기근속수당 구하기 BEGIN ************/
//********* BOK_DD 대신 i_NTMP2를 사용했음. 확인해야 함.  ***********/

function fn_get_lter(): Integer;
var
    K: Integer;
begin
    K := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    TMP_KUN := 0;
    TMP_YY := 0;
    TMP_MM := 0;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and //* 13:임상교수     */
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and //* 23:치과임상교수 */
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then //* 80:촉탁의사직   */
    begin
        //dce_dbgwrite (DCE_LOG_ERROR,"<장기근속수당 없는 직종> ID = %s, tsa_JOBTYPE_CD = %s,  \n", tsa_ID.arr, tsa_JOBTYPE_CD.arr );
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    TMP_KUN := WOK_KUN;

    if (WOK_35 > 0) then
        TMP_KUN := TMP_KUN - WOK_35 - 18;

    if (WOK_81_86 > 0) then
        TMP_KUN := TMP_KUN - WOK_81_86 - 12;

    if (WOK_37 > 0) then
        TMP_KUN := TMP_KUN - WOK_37 - 6;

    TMP_KUN := TMP_KUN - (WOK_71 - WOK_31 - WOK_29 - WOK_62);

    if (TMP_KUN < 0) then
    begin
        Result := 0;
        Exit;
    end;

    TMP_YY := Trunc(TMP_KUN / 12); //*근속개월을 12로 나눈 몫을 넣는다*/
    TMP_MM := TMP_KUN mod 12; //*근속개월을 12로 나눈 나머지 넣는다*/

    if (TMP_MM = 0) then
        TMP_YY := TMP_YY - 1; //* 근속년수에서 1년을 뺀다. */

    K := Trunc(TMP_YY / 12);

    if (TMP_YY < 5) then //* 근속년수  5 미만 */
    begin
        c_CTMP1 := '007';
    end
    else if ((TMP_YY >= 5) and (TMP_YY < 10)) then //* 근속년수  5 ~  9 */
    begin
        c_CTMP1 := '001';
    end
    else if ((TMP_YY >= 10) and (TMP_YY < 15)) then //* 근속년수 10 ~ 14 */
    begin
        c_CTMP1 := '002';
    end
    else if ((TMP_YY >= 15) and (TMP_YY < 20)) then //* 근속년수 15 ~ 19 */
    begin
        c_CTMP1 := '003';
    end
    else if ((TMP_YY >= 20) and (TMP_YY < 25)) then //* 근속년수 20 ~ 24 */
    begin
        c_CTMP1 := '004';
    end
    else if ((TMP_YY >= 25) and (TMP_YY < 99)) then //* 근속년수 25 ~ 98 */
    begin
        c_CTMP1 := '005';
    end
    else
    begin
        Result := i_NTMP1;
        Exit;
    end;

{*    switch ( K )
        case  1 :
             strcpy( c_CTMP1.arr, "001" );
             c_CTMP1.len = strlen( c_CTMP1.arr );
             break;
        case  2 :
             strcpy( c_CTMP1.arr, "002" );
             c_CTMP1.len = strlen( c_CTMP1.arr );
             break;
        case  3 :
             strcpy( c_CTMP1.arr, "003" );
             c_CTMP1.len = strlen( c_CTMP1.arr );
             break;
        case  4 :
             strcpy( c_CTMP1.arr, "004" );
             c_CTMP1.len = strlen( c_CTMP1.arr );
             break;
    end;

    if ( K > 25 )
         strcpy( c_CTMP1.arr, "005" );
         c_CTMP1.len = strlen( c_CTMP1.arr );
*}
    i_NTMP1 := fn_get_pynmmt('EG', c_CTMP1);

    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') or
        (Copy(tsa_WK_OTH1, 1, 1) = '1') then //* 면직,파면 → 일할계산 */
    begin
        i_NTMP1 := Trunc(i_NTMP1 * KUN_DD / WOK_ENDIL);
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → 3/2 감 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP1 := Trunc(i_NTMP1 / 3);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_CUT_CLS, 1, 1) = 'A') then //* 감봉  → 3/1 감 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_CUT_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_CUT_TDT, 1, 6)) then
        begin
            i_NTMP1 := Trunc((i_NTMP1 * 2) / 3);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* 직위해제 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            //*면직시 복직일수 구하는 함수*/
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);

            if (Copy(tsa_WK_CUT_CLS, 1, 1) = '2') then //* 감봉구분에 '2'로 입력되었으면 */
                i_NTMP1 := Trunc(i_NTMP1 * 0.5 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL)
            else if (Copy(tsa_WK_CUT_CLS, 1, 1) = '3') then
                i_NTMP1 := Trunc(i_NTMP1 * 0.7 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL)
            else if (Copy(tsa_WK_CUT_CLS, 1, 1) = '5') then
                i_NTMP1 := Trunc(i_NTMP1 * 0.8 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);

            i_NTMP1 := fn_get_bok_lter(i_NTMP1, i_NTMP2);

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //*  유학휴직구분에 '2'로 입력되었으면 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            //* 복직일수 구하는 함수*/
            i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

            //* 50 %지급 */
            i_NTMP1 := Trunc(i_NTMP1 * 0.5 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
            i_NTMP1 := fn_get_bok_lter(i_NTMP1, i_NTMP2);

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_CUT_CLS, 1, 1) = '3') then //* 감봉구분에 '3'로 입력되었으면 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_CUT_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_CUT_TDT, 1, 6)) then
        begin
            //*감봉시 복직일수 구하는 함수*/
            i_NTMP2 := fn_get_bok_cut(tsa_WK_CUT_FDT, tsa_WK_CUT_TDT);

            //* 70 %지급 */
            i_NTMP1 := Trunc(i_NTMP1 * 0.7 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
            i_NTMP1 := fn_get_bok_lter(i_NTMP1, i_NTMP2);

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_CUT_CLS, 1, 1) = '5') then //* /* 감봉구분에 '5'로 입력되었으면 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_CUT_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_CUT_TDT, 1, 6)) then
        begin
            //*감봉시 복직일수 구하는 함수*/
            i_NTMP2 := fn_get_bok_cut(tsa_WK_CUT_FDT, tsa_WK_CUT_TDT);

            //* 80 %지급 */
            i_NTMP1 := Trunc(i_NTMP1 * 0.8 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
            i_NTMP1 := fn_get_bok_lter(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    Result := i_NTMP1;

end; //* fn_get_lter */

//*------- 장기근속수당 복직일할계산 함수 -----------------*/

function fn_get_bok_lter(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP3 := 0;

    if (BOK_DD > 0) then
    begin
        i_NTMP3 := Trunc((WK_COMP1 * BOK_DD) / WOK_ENDIL);
        Result := i_NTMP3;
        Exit;
    end
    else
    begin
        WK_COMP1 := 0;
        Result := WK_COMP1;
        Exit;
    end;
end;
//********* (AMT14) 장기근속수당 구하기 END ************/


//********* (AMT16) 급식보조비 구하기 BEGIN ************/

function fn_get_meal(): Integer;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    i_temp := 0;

    //*-- 임상교수 --*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '13') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '80') then
        i_NTMP1 := fn_get_pynmmt('EG', '101')

    //*-- 부교수，조교수，전임강사 --*/
    else if (Copy(tsa_JOBTYPE_CD, 1, 2) = '10') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '11') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '20') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '21') then
        i_NTMP1 := fn_get_pynmmt('EG', '102')
    else
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') or
        (Copy(tsa_WK_OTH1, 1, 1) = '1') then //* 면직,파면 → 일할계산 */
    begin
        i_NTMP1 := Trunc(i_NTMP1 * KUN_DD / WOK_ENDIL);
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_ssp(tsa_WK_SSP_FDT, tsa_WK_SSP_TDT);

            i_NTMP1 := fn_get_bok_meal(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* 직위해제 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);
            i_NTMP1 := fn_get_bok_meal(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '1') then //* 해외연수 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

            i_NTMP1 := fn_get_bok_meal(i_NTMP1, i_NTMP2);

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //* 유학휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_temp := i_NTMP1;

            if (Copy(tsa_WK_EDU_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_EDU_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := 0; //* 유학휴직시작일이 1일이거나, 종료일이 급여월말일이면 무조건 0 */
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

                i_NTMP1 := fn_get_bok_meal(i_temp, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') then //* 질병휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            i_temp := i_NTMP1;

            if (Copy(tsa_WK_SUS_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_SUS_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := 0;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

                i_NTMP1 := fn_get_bok_meal(i_temp, i_NTMP2);

                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then //* 결핵휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            i_temp := i_NTMP1;

            if (Copy(tsa_WK_SUS_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_SUS_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := 0;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

                i_NTMP1 := fn_get_bok_meal(i_temp, i_NTMP2);

                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    Result := i_NTMP1;

end; //* fn_get_meal */

//*------- 급식보조비 복직일할계산 함수 -----------------*/

function fn_get_bok_meal(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP3 := 0;

    if (BOK_DD > 0) then
    begin
        i_NTMP3 := Trunc((WK_COMP1 * BOK_DD) / WOK_ENDIL);
        Result := i_NTMP3;
    end
    else
    begin
        WK_COMP1 := 0;
        Result := WK_COMP1;
    end;
end;
//********* (AMT16) 급식보조비 구하기 END ************/


//********* (AMT17) 교통보조비 구하기 BEGIN ************/

function fn_get_traf(): Integer;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    i_temp := 0;


    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '10') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '20') then
    begin
        if (Copy(tsa_OTH1_ALWCD, 1, 1) = '2') then
        begin
            i_NTMP1 := fn_get_pynmmt('SL', '2');
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end
    else
    begin
        i_NTMP1 := fn_get_pynmmt('EG', '301');
    end;


    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') or
        (Copy(tsa_WK_OTH1, 1, 1) = '1') then //* 면직,파면 → 일할계산 */
    begin
        i_NTMP1 := Trunc(i_NTMP1 * KUN_DD / WOK_ENDIL);
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_ssp(tsa_WK_SSP_FDT, tsa_WK_SSP_TDT);

            i_NTMP1 := fn_get_bok_traf(i_NTMP1, i_NTMP2);

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* 직위해제 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);

            i_NTMP1 := fn_get_bok_traf(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '1') then //* 해외연수 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

            i_NTMP1 := fn_get_bok_traf(i_NTMP1, i_NTMP2);

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //* 유학휴직 → 지급불가 */
    begin

        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_EDU_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_EDU_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := 0;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

                i_NTMP1 := fn_get_bok_traf(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;

            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') then //* 질병휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SUS_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_SUS_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := 0;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

                i_NTMP1 := fn_get_bok_traf(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then //* 결핵휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SUS_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_SUS_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := 0;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

                i_NTMP1 := fn_get_bok_traf(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    Result := i_NTMP1;
end;

//*------- 교통보조비 복직일할계산 함수 ----------------*/

function fn_get_bok_traf(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP3 := 0;

    if (BOK_DD > 0) then
    begin
        i_NTMP3 := Trunc((WK_COMP1 * BOK_DD) / WOK_ENDIL);
        Result := i_NTMP3;
    end
    else
    begin
        WK_COMP1 := 0;
        Result := WK_COMP1;
    end;
end;
//********* (AMT17) 교통보조비 구하기 END ************/


//********* (AMT18) 가족수당   구하기 BEGIN ************/

function fn_get_faml(): Integer;
var
    sNum: Integer;
    sBaiuja, sBuyang, sBoyoug : Integer;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
       (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        // 2007-03 월 임상교수요원 월별 보수지급 항목에 의해 임상교수요원 가족수당이 지급 됨.
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    //*    가족수당        */
    sBaiuja := 0;
    sBaiuja := sBaiuja + fn_get_baiuja(tsa_ID, PAY_DT);
    if (sBaiuja > 0) then //*배우자이 1이상이면 */
    begin
        i_NTMP1 := fn_get_pynmmt('EK', '2');
        // 2008.09.18 배우자 가족수당 변경 30,000 -> 40,000
        i_NTMP1 := (i_NTMP1 * sBaiuja);
    end;

    sBuyang := 0;
    sBuyang := sBuyang + fn_get_buyang(tsa_ID, PAY_DT);
    if (sBuyang > 0) then //*부양가족이 1이상이면 */
    begin
//        if ((sBaiuja + sBuyang) > 5) then
//            i_NTMP1 := (i_NTMP1 * (20000 * (5 - sBuyang)))
        if ((sBuyang) > 2) then
            i_NTMP1 := (i_NTMP1 + ((sBuyang - 2) * 30000) + (20000 * sBuyang))
            // 2008.09.18 부양가족 가족수당 변경 : 셋째 자녀부터는 1인당 가산금 30,000 원씩 더 지급함.(공무원급여기준에 따라 변경)
        else
            i_NTMP1 := i_NTMP1 + (20000 * sBuyang);
    end;

    sBoyoug := 0;
    sBoyoug := sBoyoug + fn_get_sBoyoug(tsa_ID, PAY_DT);
    if (sBoyoug > 0) then //*만 2세에서 6세 사이의 자녀가 1이상이면 */
    begin
        tmo_HEALTH_ALW := fn_get_pynmmt('EG', 'M3');
        tmo_HEALTH_ALW := (tmo_HEALTH_ALW * sBoyoug);
    end;
{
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

    sBoyoug := 0;
    sBoyoug := sBoyoug + fn_get_sBoyoug(tsa_ID, PAY_DT);
    if (sBoyoug > 0) then //*만 2세에서 6세 사이의 자녀가 1이상이면 */
    begin
        tmo_HEALTH_ALW := fn_get_pynmmt('EG', 'M3');
        tmo_HEALTH_ALW := (tmo_HEALTH_ALW * sBoyoug);
    end;
}

{
    sNum := 0;
    if (Trim(tsa_SPSE) <> '') then //*배우자이 1이상이면 */
    begin
        sNum := sNum + StrToInt(tsa_SPSE);
        i_NTMP1 := fn_get_pynmmt('EK', '1');
        i_NTMP1 := (i_NTMP1 * StrToInt(tsa_SPSE));
    end;
    if (tsa_SPRT > 0) then //*부양가족이 1이상이면 */
    begin
        if ((sNum + tsa_SPRT) > 5) then
            i_NTMP1 := (i_NTMP1 * (20000 * (5 - tsa_SPRT)))
        else
            i_NTMP1 := i_NTMP1 + (20000 * tsa_SPRT);
    end;
}

    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') or
        (Copy(tsa_WK_OTH1, 1, 1) = '1') then //* 면직,파면 → 일할계산 */
    begin
        i_NTMP1 := Trunc(i_NTMP1 * KUN_DD / WOK_ENDIL);
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → ２／３감 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_ssp(tsa_WK_SSP_FDT, tsa_WK_SSP_TDT);

            i_NTMP1 := Trunc(i_NTMP1 / 3 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);

            i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_CUT_CLS, 1, 1) = 'A') then //* 감봉 → ２／３감 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_cut(tsa_WK_CUT_FDT, tsa_WK_CUT_TDT);

            i_NTMP1 := Trunc(i_NTMP1 * 2 / 3 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);

            i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;


    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* 직위해제 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);

            if (Copy(tsa_WK_SUS_CLS, 1, 1) = '2') then
            begin
                i_NTMP1 := Trunc(i_NTMP1 * 0.5 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
                i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
            if (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') then
            begin
                i_NTMP1 := Trunc(i_NTMP1 * 0.7 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
                i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
            if (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then
            begin
                i_NTMP1 := Trunc(i_NTMP1 * 0.8 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
                i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;


    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //* 유학휴직 → 50% 지급 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

            i_NTMP1 := Trunc(i_NTMP1 * 0.5 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);

            i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;

        end;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') then //* 질병휴직 → 70% 지급 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_FDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

            i_NTMP1 := Trunc(i_NTMP1 * 0.7 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
            i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then //* 결핵휴직 → 80% 지급 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_FDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

            i_NTMP1 := Trunc(i_NTMP1 * 0.8 * (WOK_ENDIL - i_NTMP2) / WOK_ENDIL);
            i_NTMP1 := fn_get_bok_faml(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    Result := i_NTMP1;
end;

//*------- 가족수당 복직일할계산 함수 ---------------*/

function fn_get_bok_faml(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP3 := 0;

    if (BOK_DD > 0) then
    begin
        i_NTMP3 := Trunc((WK_COMP1 * BOK_DD) / WOK_ENDIL);
        Result := i_NTMP3;
    end
    else
    begin
        Result := WK_COMP1;
    end;
end;
//********* (AMT18) 가족수당   구하기 END ************/


//********* (AMT25) 중고학자금 구하기 BEGIN ************/

function fn_get_teen(): Integer;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    if (Length(tsa_MIDDLE_CLS) > 0) or
        (Length(tsa_HIGH_CLS) > 0) then
    begin
        if (PAY_MM = '03') or
            (PAY_MM = '05') or
            (PAY_MM = '08') or
            (PAY_MM = '11') then
        begin
            //*    중학학자금        */
            if (tsa_MIDDLE_CLS <> 'Z') and
                (Trim(tsa_MIDDLE_CLS) <> '') then
            begin
                i_NTMP1 := fn_get_pynmmt('EG', tsa_MIDDLE_CLS);
            end;
            //*    고교학자금        */
            if (tsa_HIGH_CLS <> 'Z') and
                (Trim(tsa_HIGH_CLS) <> '') then
            begin
                i_NTMP2 := fn_get_pynmmt('EG', tsa_HIGH_CLS);
            end;
        end;
    end;

    i_NTMP1 := i_NTMP1 + i_NTMP2;

    Result := i_NTMP1;
end;
//********* (AMT25) 중고학자금 구하기 END ************/


//********* (AMT26) 대학학자금 구하기 BEGIN ************/

function fn_get_univ(): Integer;
begin
    Result := 0;
    i_NTMP1 := 0;

    //*   임상교원，외래교수요원　ＳＫＩＰ   */
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '12') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '22') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '13') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '80') then
    begin
        Result := i_NTMP1;
    end
    else
    begin
        if ((PAY_MM = '03') or
//****               strcmp( PAY_MM.arr, "10" ) == 0 ||     ***/
            (PAY_MM = '09')) and //* 1999년 10월은 전월(9월)미지급자 추가지급함. */
            (tsa_UNIV_FEE > 0) then
        begin
            i_NTMP1 := tsa_UNIV_FEE;
            //dce_dbgwrite (DCE_LOG_ERROR,"<대학학자금> : tmo_UNIV_FEE = %d \n", tmo_UNIV_FEE );
            Result := i_NTMP1;
        end;
    end;
end;
//********* (AMT26) 대학학자금 구하기 END ************/

//********* (AMT27) 업무보조비 구하기 BEGIN ************/

function fn_get_prmt(): Integer;
begin
    i_NTMP1 := 0;

    if (Length(tsa_PRMT_ALWCD) = 0) then
    begin
        Result := i_NTMP1;
    end
    else
    begin
        i_NTMP1 := fn_get_pynmmt('SR', tsa_PRMT_ALWCD);
        Result := i_NTMP1;
    end;
end;
//********* (AMT27) 업무보조비 구하기 END ************/

//********* (AMT34) 상여금-기말수당 구하기 BEGIN ************/

function fn_get_bns_prof(): Integer;
var
    i_base_0, i_base_1, i_base_2: Integer;
begin
    i_base_0 := 0; //* i_base_0 -> 급여지급월 금액       */
    i_base_1 := 0; //* i_base_1 -> 급여 지급 전월 금액   */
    i_base_2 := 0; //* i_base_2 -> 급여 지급 전전월 금액 */
    i_NTMP1 := 0;

    if (tsa_JOBTYPE_CD = '23') then
    begin
//        i_NTMP1 := KRound(Trunc((tmo_PYMT_BON * 2) / 12));
        i_NTMP1 := KRound(Trunc(tmo_PYMT_BON * 0.167));
        // 2008-12-22 임상교수요원 2008년도 가계지원비 변경..
//        Result := i_NTMP1;
    end;
    Result := i_NTMP1;
    { and
        ((Copy(PAY_DT, 5, 2) = '04') or
        (Copy(PAY_DT, 5, 2) = '05') or
        (Copy(PAY_DT, 5, 2) = '08') or
        (Copy(PAY_DT, 5, 2) = '10') or
        (Copy(PAY_DT, 5, 2) = '11'))  then
    begin
        //i_NTMP1 := KRound(Trunc(tmo_PYMT_BON * 0.5));
        //i_NTMP1 := KRound(Trunc(tmo_PYMT_BON * 0.4));
        // 임상교수 가계지원비 4,5,8,10,11월에 각각 기본급의 40% 지급(2007-02-23 신정선 요청)
        i_NTMP1 := KRound(Trunc((tmo_PYMT_BON * 2) / 12));
        Result := i_NTMP1;
    end;
    }
end;
//********* (AMT34) 상여금기말수당 구하기 END ************/

//********* (AMT34) 상여금-기말수당 구하기 BEGIN ************/

function fn_get_bns_prof_1(): Integer;
var
    i_base_0, i_base_1, i_base_2: Integer;
begin
    i_base_0 := 0; //* i_base_0 -> 급여지급월 금액       */
    i_base_1 := 0; //* i_base_1 -> 급여 지급 전월 금액   */
    i_base_2 := 0; //* i_base_2 -> 급여 지급 전전월 금액 */
    i_NTMP1 := 0;

    if (tsa_JOBTYPE_CD = '23') and
        ((Copy(PAY_DT, 5, 2) = '03') or
        (Copy(PAY_DT, 5, 2) = '06') or
        (Copy(PAY_DT, 5, 2) = '09') or
        (Copy(PAY_DT, 5, 2) = '12')) then
    begin
        i_NTMP1 := KRound(Trunc(tmo_PYMT_BON * 0.5));
    end;
    Result := i_NTMP1;
end;
//********* (AMT34) 상여금기말수당 구하기 END ************/

{*----------------------------------------------------------------------------*
 *   특정 개월전 본봉 구하기                                                  *
 *----------------------------------------------------------------------------*}

function fn_get_bns_ago_prof(mon: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;
    i_return := 0; //* 넘겨줄 금액 = 전월 상여기초액 */
    i_NTMP3 := 0;
    tem_YM := ''; //* 년월     */

    tem_YM := mon;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
      //* 전월 월별급여에서 본봉을 찾는다. */
            sSql := 'SELECT   SUM(PYMT_BON)  ' +
                ' FROM   GBMOSALT        ' +
                'WHERE   PY_DT  LIKE  :tem_YM || ''%'' ' +
                '  AND   ID      =    :tsa_ID     ';

            Sql.Add(sSql);
            Parameters.ParamByName('tem_YM').Value := tem_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP3 := Fields[0].AsInteger;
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
    i_return := i_NTMP3;
    Result := i_NTMP3;
end;


//********* (AMT36) 체력단련비 구하기 BEGIN ************/

function fn_get_ptra(): Integer;
var
    i_base_0, i_base_1, i_base_2, i_return: Integer;
    s_wk_fdt, s_wk_tdt: string;
begin
    i_base_0 := 0; //* i_base_0 -> 급여지급월 금액       */
    i_base_1 := 0; //* i_base_1 -> 급여 지급 전월 금액   */
    i_base_2 := 0; //* i_base_2 -> 급여 지급 전전월 금액 */

    s_wk_fdt := '';
    s_wk_tdt := '';

    i_return := 0;
    i_NTMP1 := 0; i_NTMP2 := 0;


    if (Copy(PAY_MM, 1, 2) <> '08') and
        (Copy(PAY_MM, 1, 2) <> '11') then
    begin
        Result := i_return;
        Exit;
    end;


    //*   임상교수요원　CHECK   */
    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        Result := i_return;
        Exit;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then //*-- 파면은 지급안함 --*/
    begin
        Result := i_return;
        Exit;
    end;

    //* 당월 */
    i_NTMP1 := tmo_PYMT_BON;
    i_return := tmo_PYMT_BON;

    //* 다음월 (당월의 AMT(01))*/
    i_return := i_NTMP1 + tmo_PYMT_HUND;

    //* 전월 */
    i_NTMP2 := fn_get_bns_ago_prof(PAY_YM_1);
    i_return := i_return + i_NTMP2;
    i_NTMP3 := i_return;

    i_return := Trunc(i_return / 3);

    if (Copy(PAY_MM, 1, 2) = '11') then
    begin
        i_return := Trunc(i_return * 0.75);
        i_return := cut_10(i_return + 5);
    end
    else
    begin
        i_return := Trunc(i_return * 0.5);
        i_return := cut_10(i_return + 5);
    end;


    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') then //* 의원면직이면 */
    begin
        i_return := i_NTMP3 - tmo_PYMT_BON;
        i_return := Trunc(i_return / 3);


        if (Copy(PAY_MM, 1, 2) = '11') then
        begin
            i_return := Trunc(i_return * 0.75);
            i_return := cut_10(i_return + 5);
        end
        else
        begin
            i_return := Trunc(i_return * 0.5);
            i_return := cut_10(i_return + 5);
        end;

        Result := i_return;
        Exit;
    end;

    {*--------------------------------------------*
     *  PY01-KUNCD(06) = 'S' 정직 (FROM, TO)      -> 생략*
     *  PY01-KUNCD(07) = '2' 직위해제　（FROM, TO -> 생략*
     *  PY01-KUNCD(04) = '2' 유학휴직　(FROM, TO) *
     *  PY01-KUNCD(04) = '3' 질병휴직　(FROM, TO) *
     *  PY01-KUNCD(04) = '4' 결핵휴직　(FROM, TO) *
     * 해당　기간의　봉급은　감                   *
     *--------------------------------------------*}

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') or
        (Copy(tsa_WK_OTH1, 1, 1) = '2') or
        (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') or
        (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') or
        (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then
    begin
        //*전월*/
        if ((Copy(PAY_YM_1, 1, 6) > Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_YM_1, 1, 6) < Copy(tsa_WK_SSP_TDT, 1, 6))) or
            ((Copy(PAY_YM_1, 1, 6) > Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_YM_1, 1, 6) < Copy(tsa_WK_OTH1_TDT, 1, 6))) or
            ((Copy(PAY_YM_1, 1, 6) > Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_YM_1, 1, 6) < Copy(tsa_WK_SUS_TDT, 1, 6))) or
            ((Copy(PAY_YM_1, 1, 6) > Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_YM_1, 1, 6) < Copy(tsa_WK_EDU_TDT, 1, 6))) then
        begin
            i_NTMP2 := 0;
            i_return := 0;
        end
        else
        begin
            i_return := i_NTMP2;
        end;

        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_SSP_FDT, 1, 6)) then
        begin
            s_wk_fdt := Copy(tsa_WK_SSP_FDT, 1, 8);
        end;
        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_OTH1_FDT, 1, 6)) then
        begin
            s_wk_fdt := Copy(tsa_WK_OTH1_FDT, 1, 8);
        end;
        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_SUS_FDT, 1, 6)) then
        begin
            s_wk_fdt := Copy(tsa_WK_SUS_FDT, 1, 8);
        end;
        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_EDU_FDT, 1, 6)) then
        begin
            s_wk_fdt := Copy(tsa_WK_EDU_FDT, 1, 8);
        end;


        if (s_wk_fdt <> '') then
        begin
            i_return := i_NTMP2 * (StrToInt(Copy(s_wk_fdt, 7, 2)) - 1);
            i_return := Trunc(i_return / StrToInt(Copy(TWORK_DT, 7, 2)));
        end;


        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            s_wk_tdt := Copy(tsa_WK_SSP_TDT, 1, 8);
        end;
        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            s_wk_tdt := Copy(tsa_WK_OTH1_TDT, 1, 8);
        end;
        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            s_wk_tdt := Copy(tsa_WK_SUS_TDT, 1, 8);
        end;
        if (Copy(PAY_YM_1, 1, 6) = Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            s_wk_tdt := Copy(tsa_WK_EDU_TDT, 1, 8);
        end;

        if (s_wk_tdt <> '') then
        begin
            i_return := i_NTMP2 * (StrToInt(Copy(s_wk_tdt, 7, 2)) - 1);
            i_return := Trunc(i_return / StrToInt(Copy(TWORK_DT, 7, 2)));
        end;


        //*당월*/
        if ((Copy(PAY_DT, 1, 6) > Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) < Copy(tsa_WK_SSP_TDT, 1, 6))) or
            ((Copy(PAY_DT, 1, 6) > Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) < Copy(tsa_WK_OTH1_TDT, 1, 6))) or
            ((Copy(PAY_DT, 1, 6) > Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) < Copy(tsa_WK_SUS_TDT, 1, 6))) or
            ((Copy(PAY_DT, 1, 6) > Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) < Copy(tsa_WK_EDU_TDT, 1, 6))) then
        begin
            i_NTMP1 := 0;
            i_return := 0;
        end
        else
        begin
            i_return := i_return + i_NTMP1;
        end;

        if (Copy(PAY_DT, 1, 6) = Copy(s_wk_fdt, 1, 6)) then
        begin
            i_return := i_return + i_NTMP1 * (StrToInt(Copy(s_wk_fdt, 7, 2)) - 1);
            i_return := Trunc(i_return / WOK_ENDIL);
        end;
        if (Copy(PAY_DT, 1, 6) = Copy(s_wk_tdt, 1, 6)) then
        begin
            i_return := i_return + i_NTMP1 * (WOK_ENDIL - StrToInt(Copy(s_wk_tdt, 7, 2)));
            i_return := Trunc(i_return / WOK_ENDIL);
        end;

        //*다음월*/
        if ((Copy(FNEPAY_DT, 1, 6) > Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(FNEPAY_DT, 1, 6) < Copy(tsa_WK_SSP_TDT, 1, 6))) or
            ((Copy(FNEPAY_DT, 1, 6) > Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(FNEPAY_DT, 1, 6) < Copy(tsa_WK_OTH1_TDT, 1, 6))) or
            ((Copy(FNEPAY_DT, 1, 6) > Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(FNEPAY_DT, 1, 6) < Copy(tsa_WK_SUS_TDT, 1, 6))) or
            ((Copy(FNEPAY_DT, 1, 6) > Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(FNEPAY_DT, 1, 6) < Copy(tsa_WK_EDU_TDT, 1, 6))) then
        begin
            i_NTMP1 := 0;
            i_return := 0;
        end
        else
            i_return := i_return + i_NTMP1;

        if (Copy(FNEPAY_DT, 1, 6) = Copy(s_wk_fdt, 1, 6)) then
        begin
            i_return := i_return + i_NTMP1 * (StrToInt(Copy(s_wk_fdt, 7, 2)) - 1);
            i_return := Trunc(i_return / StrToInt(TNEPAY_DT));
        end;
        if (Copy(PAY_DT, 1, 6) = Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            i_return := i_return + i_NTMP1 * (StrToInt(Copy(TNEPAY_DT, 7, 2)) - StrToInt(Copy(s_wk_tdt, 7, 2)));
            i_return := Trunc(i_return / StrToInt(Copy(TNEPAY_DT, 7, 2)));
        end;

        i_return := Trunc(i_return / 3);


        if (Copy(PAY_MM, 1, 2) = '11') then
        begin
            i_return := Trunc(i_return * 0.75);
            i_return := cut_10(i_return + 5);
        end
        else
        begin
            i_return := Trunc(i_return * 0.5);
            i_return := cut_10(i_return + 5);
        end;

        Result := i_return;
        Exit;
    end;

    Result := i_return;
end;
//********* (AMT36) 체력단련비 구하기 END ************/

{*------------------------------------------------------
   전년도 급여실적 읽기 - 정근수당용
 ------------------------------------------------------*}

function fn_gbmosalt_last_ago(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return, i_TMP: Integer;
begin
    Result := 0;
    i_return := 0; //* 넘겨줄 금액 = 전월 상여기초액 */

    i_TMP := 0;

    PAY_LAST_YEAR := ''; //*    전년도 12월        */

    i_TMP := StrToInt(PAY_YYYY) - 1;

    PAY_LAST_YEAR := IntToStr(i_TMP);
    PAY_LAST_YEAR := PAY_LAST_YEAR + '12';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;

      //* 전월 월별급여에서 본봉을 찾는다. */
            sSql := 'SELECT PYMT_HUND,  ' +
                '       PYMT_BON    ' +
                'FROM GBMOSALT      ' +
                'WHERE PY_DT LIKE :PAY_LAST_YEAR || ''%''        ' +
                '  AND PY_CD = :PAY_CD        ' +
                '  AND HOSPI_CLS = ''1''      ' +
                '  AND ID    =  :tsa_ID       ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_LAST_YEAR').Value := PAY_LAST_YEAR;
            Parameters.ParamByName('PAY_CD').Value := PAY_CD;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            tmo_PYMT_HUND := Fields[0].AsInteger;
            tmo_PYMT_BON := Fields[1].AsInteger;

            if IsEmpty then
            begin
                Result := FAILURE;
            end
            else
            begin
                Result := SUCCESS;
            end;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('급여실적이 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
end;


{*----------------------------------------------------------------------------*/
/*  (AMT37) 정근수당   구하기                                                 */
/*  1,7월 13(임상교수),23(치과임상교수),80(촉탁의사)만 지급 - FIND DKLEE     */
/*----------------------------------------------------------------------------*}

function fn_get_atta(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
//20040830 교수들은 정근수당이 없다...난중에 딴말함 죽음이당...확인 필 했음....
    i_NTMP1 := 0;
    i_return := 0;


    if (Copy(PAY_MM, 1, 2) <> '01') and
        (Copy(PAY_MM, 1, 2) <> '07') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    ///1,7월1일을 기준으로 근속연수를 계산한다.

    WOK_KUNYY_1 := StrToInt(Get_Wrok_Year(tsa_IN_HOSPI_DT, Copy(apay_dt, 1, 6) + '01'));
    //WOK_KUNYY_1 := StrToInt(Get_Wrok_Year(tsa_IN_HOSPI_DT,Copy(apay_dt,1,6) + '01')) - 1;

    WOK_KUNYY_1 := tRUNC(WOK_KUNYY_1 / 12);
    // WOK_KUNYY_1 := tRUNC(WOK_KUNYY_1 / 12) + 1;


    if (WOK_KUNYY_1 < 1) then
    begin
       //i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.5) + 5);
        i_NTMP1 := 0;
    end
    else if (WOK_KUNYY_1 >= 1) and (WOK_KUNYY_1 < 2) then
    begin
        //i_NTMP1 := 0.5 + (0.05 * (WOK_KUNYY_1 - 1))
        //i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * (0.5 + (0.05 * (WOK_KUNYY_1 - 1)))) + 5);
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.05) + 5);
    end
    else if (WOK_KUNYY_1 >= 2) and (WOK_KUNYY_1 < 3) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.1) + 5);
    end
    else if (WOK_KUNYY_1 >= 3) and (WOK_KUNYY_1 < 4) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.15) + 5);
    end
    else if (WOK_KUNYY_1 >= 4) and (WOK_KUNYY_1 < 5) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.2) + 5);
    end
    else if (WOK_KUNYY_1 >= 5) and (WOK_KUNYY_1 < 6) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.25) + 5);
    end
    else if (WOK_KUNYY_1 >= 6) and (WOK_KUNYY_1 < 7) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.3) + 5);
    end
    else if (WOK_KUNYY_1 >= 7) and (WOK_KUNYY_1 < 8) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.35) + 5);
    end
    else if (WOK_KUNYY_1 >= 8) and (WOK_KUNYY_1 < 9) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.4) + 5);
    end
    else if (WOK_KUNYY_1 >= 9) and (WOK_KUNYY_1 < 10) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.45) + 5);
    end
    else if (WOK_KUNYY_1 >= 10) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.5) + 5);
    end;

{
    if (WOK_KUNYY_1 <= 1) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 0.5) + 5);
    end
    else if (WOK_KUNYY_1 > 1) and (WOK_KUNYY_1 <= 9) then
    begin
        //i_NTMP1 := 0.5 + (0.05 * (WOK_KUNYY_1 - 1))
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * (0.5 + (0.05 * (WOK_KUNYY_1 - 1)))) + 5);
    end
    else if (WOK_KUNYY_1 >= 10) then
    begin
        i_NTMP1 := cut_10(Trunc(tmo_PYMT_BON * 2) + 5);
    end;
}

(*    if ( fn_gbmosalt_last_ago() != SUCCESS )  /c 전년도 12월의 급여실적 체크해서 없으면 c/
        return( i_NTMP1 );                      /c 정근수당 계산안한다.                   c/
    else
        i_NTMP1 = tmo_PYMT_BON ; /c fn_gbmosalt_last_ago에서 구한 본봉을 정근수당용 변수에 c/


//db function
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    With wADOQuery do
    begin
      try
        Sql.Clear;

        sSql := 'SELECT FC_ATT_ALW( :tsa_ID, :PAY_DT, :tsa_JOBTYPE_CD, '+
                '                    :WOK_29, :WOK_31, :WOK_35, :WOK_37, :WOK_62, :WOK_69, :WOK_71, :WOK_81_86 ) ';

        Sql.Add(sSql);
        Parameters.ParamByName('tsa_ID').Value := tsa_ID;
        Parameters.ParamByName('PAY_DT').Value := PAY_DT;
        Parameters.ParamByName('tsa_JOBTYPE_CD').Value := tsa_JOBTYPE_CD;
        Parameters.ParamByName('WOK_29').Value := WOK_29;
        Parameters.ParamByName('WOK_31').Value := WOK_31;
        Parameters.ParamByName('WOK_35').Value := WOK_35;
        Parameters.ParamByName('WOK_37').Value := WOK_37;
        Parameters.ParamByName('WOK_62').Value := WOK_62;
        Parameters.ParamByName('WOK_69').Value := WOK_69;
        Parameters.ParamByName('WOK_71').Value := WOK_71;
        Parameters.ParamByName('WOK_81_86').Value := WOK_81_86;

        Open;

{*
       WOK_29        : LongInt;        //*  인사발령(질병휴직)   기간   */
       WOK_31        : LongInt;        //*  인사발령(유학휴직)   기간   */
       WOK_35        : LongInt;        //*  인사발령  정직기간          */
       WOK_37        : LongInt;        //*  인사발령(견책)       기간   */
       WOK_62        : LongInt;        //*  인사발령(결핵휴직)   기간   */
       WOK_69        : LongInt;        //*  인사발령             기간   */
       WOK_71        : LongInt;        //*  인사발령(직위해제)   기간   */
       WOK_81_86     : LongInt;        //*  인사발령  감봉기간          */
*}

        i_NTMP1 := Fields[0].AsInteger;
        wADOQuery.Destroy;
      except
          on E: Exception do
          begin
             wADOQuery.Destroy;
             ShowMessage('정근수당 FC_ATTENTION_ALE ERROR' +#13#10+ '[' + E.Message + ']');
             Exit;
          end;
      end;
    end;
*)
    Result := i_NTMP1;
end; //* fn_get_atta */

//********* (AMT37) 정근수당   구하기 END ************/


//********* (AMT81) 명절휴가비  구하기 BEGIN ************/

function fn_get_tvac(): Integer;
begin
    i_NTMP1 := 0;
    if (Copy(BNS_KIND, 1, 1) <> '3') and (Copy(BNS_KIND, 1, 1) <> '4') and
       (Copy(BNS_KIND, 1, 1) <> '5') and (Copy(BNS_KIND, 1, 1) <> '6') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;
    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    //i_NTMP1 := Trunc(tmo_PYMT_BON * 0.75);
    i_NTMP1 := Trunc(tmo_PYMT_BON * 0.6);    
    //임상교수 명절효도휴가비 지급월의 기본급의 60%로 변경(2007-02-23 신정선 요청)

    //dce_dbgwrite (DCE_LOG_ERROR,"<명절휴가비>. i_NTMP1 = %d\n", i_NTMP1 );

    Result := i_NTMP1;
end;
//********* (AMT81) 명절휴가비 구하기 END ************/


//********* (AMT82) 연구보조비 구하기 BEGIN ************/

function fn_get_rsrc(): Integer;
begin
    c_CTMP1 := '';
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    if (Copy(tsa_WK_PA_CLS, 1, 1) = 'P') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;
    //*----<'13' '23' :  임상교수요원 >----*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end
    else
    begin
        case (StrToInt(tsa_POSRK_CD)) of
            11: begin
                    c_CTMP1 := '401';
                end;
            12: begin
                    c_CTMP1 := '402';
                end;
            13: begin
                    c_CTMP1 := '403';
                end;
            16: begin
                    c_CTMP1 := '404';
                end;
        end;

    end;

    i_NTMP1 := fn_get_pynmmt('EG', c_CTMP1);


    //* 퇴직일이　１일이면　지급불가　(FROM) */
    if (Copy(tsa_RET_DT, 1, 8) = Copy(FPAY_DT, 1, 8)) then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    //* 파면이면　지급불가　(FROM) */
    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;


    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_ssp(tsa_WK_SSP_FDT, tsa_WK_SSP_TDT);

            i_NTMP1 := fn_get_bok_rsrc(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* 직위해제 → 지급불가 */
    begin

        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);

            i_NTMP1 := fn_get_bok_rsrc(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '1') then //* 해외연수 → 해당기간중　FROM OR TO의　년월이　
                                               //           지급년월과　같으면 전액지급（TO = SPACE 면　전액지급) */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_TDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_EDU_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) or
                (Copy(tsa_WK_EDU_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) or
                (Length(tsa_WK_EDU_TDT) = 0) then
            begin
            end
            else
            begin
                i_NTMP1 := 0;
                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //* 유학휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
            i_NTMP1 := 0;

        if (Copy(PAY_DT, 1, 6) = Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) = Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin

            if (Copy(tsa_WK_EDU_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_EDU_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                i_NTMP1 := 0;
                Result := i_NTMP1;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

                i_NTMP1 := fn_get_bok_rsrc(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
        end;
        Result := i_NTMP1;
        Exit;
    end;

    Result := i_NTMP1;
end;

//*--------  연구보조비 복직일할계산 함수 ------------*/

function fn_get_bok_rsrc(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP3 := 0;

    if (BOK_DD > 0) then
    begin
        i_NTMP3 := Trunc((WK_COMP1 * BOK_DD) / WOK_ENDIL);
        Result := i_NTMP3;
    end
    else
    begin
        WK_COMP1 := 0;
        Result := WK_COMP1;
    end;
end;
//********* (AMT82) 연구보조비 구하기 END ************/

//********* (AMT83) 국고교원보조비 구하기 BEGIN ************/

function fn_get_ntte(): Integer;
begin
    c_CTMP1 := '';
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    //*----< 2,5,8,11월만 지급 >----*/
    if ((StrToInt(Copy(PAY_YM, 5, 2)) mod 3) <> 2) then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    //*----<'13' '23' :  임상교수요원 >----*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    case (StrToInt(tsa_POSRK_CD)) of
        11: begin
                c_CTMP1 := '701';
            end;
        12: begin
                c_CTMP1 := '702';
            end;
        13: begin
                c_CTMP1 := '703';
            end;
        16: begin
                c_CTMP1 := '704';
            end;
    end;

    i_NTMP1 := fn_get_pynmmt('EG', c_CTMP1);


    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') and
        (Copy(tsa_WK_OTH1_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then //* 의원면직월이　급여지급월이면 */
    begin
        if (KUN_DD > 15) then
            i_NTMP1 := Trunc(i_NTMP1 * 2 / 3)
        else
            i_NTMP1 := Trunc(i_NTMP1 * 3);

        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then //* 파면　(FROM) 지급불가　 */
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP1 := 0;
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* PY01-KUNCD(07) = '2' 직위해제 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);

            i_NTMP1 := fn_get_bok_ntte(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //* 유학휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_NTMP1 := 0;
        end;
        Result := i_NTMP1;
        Exit;
    end;

    Result := i_NTMP1;
end;

{*---- 국고보조비 복직일할계산 함수 ---------------*}

function fn_get_bok_ntte(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP2 := 0;

    if (BOK_DD > 14) then
        i_NTMP2 := Trunc(WK_COMP1 * 2 / 3)
    else
        i_NTMP2 := Trunc(WK_COMP1 * 3);

    Result := i_NTMP2;
end;
//********* (AMT83) 국고교원보조비 구하기 END ************/


//********* (AMT84) 정액교육지원비 구하기 BEGIN ************/

function fn_get_fxed(): Integer;
begin
    c_CTMP1 := '';
    i_NTMP1 := 0;
    i_NTMP2 := 0;

    //*----<'13' '23' :  임상교수요원 >----*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    i_NTMP1 := fn_get_pynmmt('EG', '501');


    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') and
        (Copy(tsa_WK_OTH1_FDT, 7, 2) = '01') then //* 의원면직월이　1일이면 지급불가*/
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then //* 파면　(FROM) 지급불가　 */
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_ssp(tsa_WK_SSP_FDT, tsa_WK_SSP_TDT);

            i_NTMP1 := fn_get_bok_fxed(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* PY01-KUNCD(07) = '2' 직위해제 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);

            i_NTMP1 := fn_get_bok_fxed(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '1') then //* 해외연수 → 해당기간중　FROM OR TO의　년월이　
                                               //           지급년월과　같으면 전액지급（TO = SPACE 면　전액지급) */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_EDU_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) or
                (Copy(tsa_WK_EDU_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) or
                (Length(tsa_WK_EDU_TDT) = 0) then
            begin
            end
            else
            begin
                i_NTMP1 := 0;
                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //* 유학휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_NTMP1 := 0;
        end;

        if (Copy(PAY_DT, 1, 6) = Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) = Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_EDU_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_EDU_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                i_NTMP1 := 0;
                Result := i_NTMP1;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

                i_NTMP1 := fn_get_bok_fxed(i_NTMP1, i_NTMP2);
            end;
        end;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '3') then //* 질병휴직 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SUS_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_SUS_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := i_NTMP1;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

                i_NTMP1 := fn_get_bok_fxed(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    if (Copy(tsa_WK_SUS_CLS, 1, 1) = '4') then //* 결핵휴직 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SUS_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SUS_TDT, 1, 6)) then
        begin
            if (Copy(tsa_WK_SUS_FDT, 7, 2) = '01') or
                (Copy(tsa_WK_SUS_TDT, 7, 2) = Copy(TPAY_DT, 7, 2)) then
            begin
                Result := i_NTMP1;
                Exit;
            end
            else
            begin
                i_NTMP2 := fn_get_bok_sus(tsa_WK_SUS_FDT, tsa_WK_SUS_TDT);

                i_NTMP1 := fn_get_bok_fxed(i_NTMP1, i_NTMP2);
                Result := i_NTMP1;
                Exit;
            end;
        end;
    end;

    Result := i_NTMP1;
end;

//*---- 정액교육지원비 복직일할계산 함수 ---------------*/

function fn_get_bok_fxed(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP3 := 0;

    if (BOK_DD > 0) then
    begin
        i_NTMP3 := Trunc((WK_COMP1 * BOK_DD) / WOK_ENDIL);
        Result := i_NTMP3;
    end
    else
    begin
        WK_COMP1 := 0;
        Result := WK_COMP1;
    end;
end;
//********* (AMT84) 정액교육지원비 구하기 END ************/

//********* (AMT85) 교재연구비 구하기 BEGIN ************/

function fn_get_text(): Integer;
begin
    c_CTMP1 := '';
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    Result := i_NTMP1;
    exit;

    //*----< 2,4,6,8,10,12월만 지급 >----*/
    if ((StrToInt(Copy(PAY_YM, 5, 2)) mod 2) <> 0) then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    //*----<'13' '23' :  임상교수요원 >----*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '13') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '23') and
        (Copy(tsa_JOBTYPE_CD, 1, 2) <> '80') then
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    case (StrToInt(tsa_POSRK_CD)) of
        11: begin
                c_CTMP1 := '601';
            end;
        12: begin
                c_CTMP1 := '602';
            end;
        13: begin
                c_CTMP1 := '603';
            end;
        16: begin
                c_CTMP1 := '604';
            end;
    end;

    i_NTMP1 := fn_get_pynmmt('EG', c_CTMP1);

    if (Copy(PAY_MM, 1, 2) = '10') then
        i_NTMP1 := Trunc(i_NTMP1 * 2);


    if (Copy(tsa_WK_OTH1, 1, 1) = 'T') and
        (Copy(tsa_WK_OTH1_FDT, 7, 2) < '25') then //* 의원면직월이　25일 이상이면 지급불가*/
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '1') then //* 파면　(FROM) 지급불가　 */
    begin
        i_NTMP1 := 0;
        Result := i_NTMP1;
        Exit;
    end;

    if (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') then //* 정직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_SSP_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_SSP_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_ssp(tsa_WK_SSP_FDT, tsa_WK_SSP_TDT);

            i_NTMP1 := fn_get_bok_text(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_OTH1, 1, 1) = '2') then //* PY01-KUNCD(07) = '2' 직위해제 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_OTH1_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_OTH1_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_oth1(tsa_WK_OTH1_FDT, tsa_WK_OTH1_TDT);

            i_NTMP1 := fn_get_bok_text(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    if (Copy(tsa_WK_EDU_CLS, 1, 1) = '2') then //* 유학휴직 → 지급불가 */
    begin
        if (Copy(PAY_DT, 1, 6) >= Copy(tsa_WK_EDU_FDT, 1, 6)) and
            (Copy(PAY_DT, 1, 6) <= Copy(tsa_WK_EDU_TDT, 1, 6)) then
        begin
            i_NTMP2 := fn_get_bok_edu(tsa_WK_EDU_FDT, tsa_WK_EDU_TDT);

            i_NTMP1 := fn_get_bok_text(i_NTMP1, i_NTMP2);
            Result := i_NTMP1;
            Exit;
        end;
    end;

    Result := i_NTMP1;
end;

//*---- 교재연구비 복직 26이상 지급불가 함수 ---------------*/

function fn_get_bok_text(WK_COMP1, BOK_DD: Integer): Integer;
begin
    i_NTMP2 := 0;

    if (BOK_DD < 25) then
    begin
        i_NTMP2 := 0;
        Result := i_NTMP2;
    end
    else
    begin
        WK_COMP1 := 0;
        Result := WK_COMP1;
    end;
end;
//********* (AMT85) 교재연구비 구하기 END ************/


//********* (AMT13) 치과성과급 구하기 BEGIN ************/

function fn_get_denbn(): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;
    i_return := 0;

    c_CTMP1 := '';
    i_NTMP1 := 0;
    i_NTMP2 := 0;


    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
    //* 치과 성과급 테이블의 금액 금액을 구한다. */
            sSql := 'SELECT  PROF_DENBN   ' +
                '   FROM  GBDENEXT    ' +
                '  WHERE  PY_MM LIKE :PAY_YM || ''%'' ' + //* 지급일 */
                '    AND  ID = :tsa_ID           ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_YM').Value := PAY_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE; //*  sql error                  */
                wADOQuery.Destroy;
                ShowMessage('치과성과급 MASTER ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    Result := i_NTMP1;
end;
//********* (AMT13) 치과성과급 구하기 END ************/



{*----------------------------------------------------------------------------*
 *   입사일１개월기준미만자　급여일할계산                                     *
 *----------------------------------------------------------------------------*}

procedure fn_calc_ilhal_less1_prof();
var
    tot_day, wk_day: Integer;
    prate: Real;
begin

    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '13') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '80') then
    begin
        if (Copy(tem_IN_HOSPI_YM, 1, 6) = Copy(PAY_YM, 1, 6)) and
            (Copy(tem_IN_HOSPI_DD, 1, 2) <> '01') then
        begin

            //* 급여월 총 일수 */
            tot_day := day_between(TPAY_DT, FPAY_DT) + 1;
            //* 일한일수 =  급여월 마지막 일 -  입사일   */
        //***    wk_day  = day_between( (char *)TPAY_DT.arr, (char *)tsa_IN_HOSPI_DT.arr ); ***/
            wk_day := (tot_day - StrToInt(tem_IN_HOSPI_DD) + 1);

            prate := (wk_day / tot_day);

            tmo_PYMT_HUND := Trunc(tmo_PYMT_HUND * prate); //*본봉100%       (AMT01)  */
            tmo_PYMT_BON := Trunc(tmo_PYMT_BON * prate); //*본봉           (AMT02)  */
            tmo_DUTY_ALW := Trunc(tmo_DUTY_ALW * prate); //*직책수당       (AMT03)  */
            tmo_JOB_ALW := Trunc(tmo_JOB_ALW * prate); //*직무수당       (AMT04)  */
            tmo_TRT_ALW := Trunc(tmo_TRT_ALW * prate); //*진료수당       (AMT05)  */
            tmo_PRTRT_ALW := Trunc(tmo_PRTRT_ALW * prate); //*지정진료수당   (AMT06)  */
            tmo_TECH_ALW := Trunc(tmo_TECH_ALW * prate); //*기술수당       (AMT07)  */
            tmo_MNTR_ALW := Trunc(tmo_MNTR_ALW * prate); //*출납수당       (AMT08)  */
            tmo_SPEC_ALW := Trunc(tmo_SPEC_ALW * prate); //*별정수당       (AMT09)  */
            tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW * prate); //*별정(직책)수당         */
            tmo_SP_P_ALW := Trunc(tmo_SP_P_ALW * prate); //*별정(업무보조)수당         */
            tmo_SP_E_ALW := Trunc(tmo_SP_E_ALW * prate); //*별정(전문직)수당         */
            tmo_AUDT_ALW := Trunc(tmo_AUDT_ALW * prate); //*감사수당       (AMT10)  */
            tmo_SEC_ALW := Trunc(tmo_SEC_ALW * prate); //*비서수당       (AMT11)  */
            //tmo_LDR_ALW      :=  Trunc( tmo_LDR_ALW     * prate )  ;  //*반장수당       (AMT12)  */
            tmo_FXMN_ALW := Trunc(tmo_FXMN_ALW * prate); //*정액수당       (AMT13)  */
            tmo_LTERM_ALW := Trunc(tmo_LTERM_ALW * prate); //*장기근속수당   (AMT14)  */
            tmo_LVSPRT_ALW := Trunc(tmo_LVSPRT_ALW * prate); //*가계보조수당   (AMT15)  */
            tmo_MEAL_SPRT_M := Trunc(tmo_MEAL_SPRT_M * prate); //*급식보조비     (AMT16)  */
            tmo_TRAF_SPRT_M := Trunc(tmo_TRAF_SPRT_M * prate); //*교통보조비     (AMT17)  */
            tmo_FAMLY_ALW := Trunc(tmo_FAMLY_ALW * prate); //*가족수당       (AMT18)  */
            tmo_DNGR_ALW := Trunc(tmo_DNGR_ALW * prate); //*위험수당       (AMT19)  */
            tmo_DWOO_ALW := Trunc(tmo_DWOO_ALW * prate); //*대우수당                */
            tmo_OTH1_ALW := Trunc(tmo_OTH1_ALW * prate); //*기타수당1      (AMT20)  */
            tmo_OTH2_ALW := Trunc(tmo_OTH2_ALW * prate); //*기타수당2      (AMT21)  */
            tmo_OTH3_ALW := Trunc(tmo_OTH3_ALW * prate); //*기타수당3      (AMT22)  */
            tmo_OTHER_PY1 := Trunc(tmo_OTHER_PY1 * prate); //*기타지급1      (AMT23)  */
            tmo_OTHER_PY2 := Trunc(tmo_OTHER_PY2 * prate); //*기타지급2      (AMT24)  */
            tmo_TEEN_FEE := Trunc(tmo_TEEN_FEE * prate); //*중고학자금     (AMT25)  */
            tmo_UNIV_SPRT := Trunc(tmo_UNIV_SPRT * prate); //*대학학비보조   (AMT26)  */
            tmo_PRMT_ALW := Trunc(tmo_PRMT_ALW * prate); //*업무보조비     (AMT27)  */
            tmo_HOLI_ALW := Trunc(tmo_HOLI_ALW * prate); //*휴일근무수당   (AMT28)  */
            tmo_OT_ALW := Trunc(tmo_OT_ALW * prate); //*시간외수당     (AMT29)  */
            tmo_NGT_ALW := Trunc(tmo_NGT_ALW * prate); //*야간근무수당   (AMT30)  */
            tmo_NNGT_ALW := Trunc(tmo_NNGT_ALW * prate); //*통상야근수당   (AMT31)  */
            tmo_PTM_PTMPY := Trunc(tmo_PTM_PTMPY * prate); //*시간제시간급   (AMT32)  */
            tmo_PTM_OTPY := Trunc(tmo_PTM_OTPY * prate); //*시간제ＯＴ수당 (AMT33)  */
            tmo_BNS := Trunc(tmo_BNS * prate); //*상여금         (AMT34)  */
            tmo_SPC_BNS := Trunc(tmo_SPC_BNS * prate); //*특별상여금     (AMT35)  */
            tmo_PTRAIN_MN := Trunc(tmo_PTRAIN_MN * prate); //*체력단련비     (AMT36)  */
            tmo_ATT_ALW := Trunc(tmo_ATT_ALW * prate); //*정근수당       (AMT37)  */
            tmo_INCNTIV := Trunc(tmo_INCNTIV * prate); //*성과급         (AMT38)  */
            tmo_NOREST_ALW := Trunc(tmo_NOREST_ALW * prate); //*연월차수당     (AMT39)  */
            tmo_ONWTCH_MN := Trunc(tmo_ONWTCH_MN * prate); //*당직비         (AMT80)  */
            tmo_TVAC_BON := Trunc(tmo_TVAC_BON * prate); //*명절휴가비     (AMT81)  */
            tmo_RSRCH_ALW := Trunc(tmo_RSRCH_ALW * prate); //*연구보조비     (AMT82)  */
            tmo_NT_TEACH_S := Trunc(tmo_NT_TEACH_S * prate); //*국고교원보조   (AMT83)  */
            //tmo_FX_EDU_S     :=  Trunc( tmo_FX_EDU_S    * prate )  ;  //*정액교육지원비 (AMT84)  */
            tmo_TEXT_RSRCH := Trunc(tmo_TEXT_RSRCH * prate); //*교재연구비     (AMT85)  */
        end;
    end;
end;

{*----------------------------------------------------------------------------*
 *   단수 처리                                                                *
 *----------------------------------------------------------------------------*}

procedure fn_calc_cut_prof();
begin
    tmo_PYMT_HUND := cut_10((tmo_PYMT_HUND) + 5); //*본봉100%       (AMT01)  */
    tmo_PYMT_BON := cut_10((tmo_PYMT_BON) + 5); //*본봉           (AMT02)  */
    tmo_DUTY_ALW := cut_10((tmo_DUTY_ALW) + 5); //*직책수당       (AMT03)  */
    tmo_JOB_ALW := cut_10((tmo_JOB_ALW) + 5); //*직무수당       (AMT04)  */
    //tmo_TRT_ALW      := cut_10( ( tmo_TRT_ALW     ) + 5 ) ;  //*진료수당       (AMT05)  */
    //tmo_PRTRT_ALW    := cut_10( ( tmo_PRTRT_ALW   ) + 5 ) ;  //*지정진료수당   (AMT06)  */
    tmo_TECH_ALW := cut_10((tmo_TECH_ALW) + 5); //*기술수당       (AMT07)  */
    tmo_MNTR_ALW := cut_10((tmo_MNTR_ALW) + 5); //*출납수당       (AMT08)  */
    tmo_SPEC_ALW := cut_10((tmo_SPEC_ALW) + 5); //*별정수당       (AMT09)  */
    tmo_SP_C_ALW := cut_10((tmo_SP_C_ALW) + 5); //*별정(직책    )수당         */
    tmo_SP_P_ALW := cut_10((tmo_SP_P_ALW) + 5); //*별정(업무보조)수당         */
    tmo_SP_E_ALW := cut_10((tmo_SP_E_ALW) + 5); //*별정(전문직  )수당         */
    tmo_AUDT_ALW := cut_10((tmo_AUDT_ALW) + 5); //*감사수당       (AMT10)  */
    tmo_SEC_ALW := cut_10((tmo_SEC_ALW) + 5); //*비서수당       (AMT11)  */
    //tmo_LDR_ALW      := cut_10( ( tmo_LDR_ALW     ) + 5 ) ;  //*반장수당       (AMT12)  */
    tmo_FXMN_ALW := cut_10((tmo_FXMN_ALW) + 5); //*정액수당       (AMT13)  */
    tmo_LTERM_ALW := cut_10((tmo_LTERM_ALW) + 5); //*장기근속수당   (AMT14)  */
    tmo_LVSPRT_ALW := cut_10((tmo_LVSPRT_ALW) + 5); //*가계보조수당   (AMT15)  */
    tmo_MEAL_SPRT_M := cut_10((tmo_MEAL_SPRT_M) + 5); //*급식보조비     (AMT16)  */
    tmo_TRAF_SPRT_M := cut_10((tmo_TRAF_SPRT_M) + 5); //*교통보조비     (AMT17)  */
    tmo_FAMLY_ALW := cut_10((tmo_FAMLY_ALW) + 5); //*가족수당       (AMT18)  */
    tmo_DNGR_ALW := cut_10((tmo_DNGR_ALW) + 5); //*위험수당       (AMT19)  */
    tmo_DWOO_ALW := cut_10((tmo_DWOO_ALW) + 5); //*대우수당                */
    tmo_OTH1_ALW := cut_10((tmo_OTH1_ALW) + 5); //*기타수당1      (AMT20)  */
    tmo_OTH2_ALW := cut_10((tmo_OTH2_ALW) + 5); //*기타수당2      (AMT21)  */
    tmo_OTH3_ALW := cut_10((tmo_OTH3_ALW) + 5); //*기타수당3      (AMT22)  */
    //tmo_OTHER_PY1    := cut_10( ( tmo_OTHER_PY1   ) + 5 ) ;  //*기타지급1      (AMT23)  */
    tmo_OTHER_PY2 := cut_10((tmo_OTHER_PY2) + 5); //*기타지급2      (AMT24)  */
    tmo_TEEN_FEE := cut_10((tmo_TEEN_FEE) + 5); //*중고학자금     (AMT25)  */
    tmo_UNIV_SPRT := cut_10((tmo_UNIV_SPRT) + 5); //*대학학비보조   (AMT26)  */
    tmo_PRMT_ALW := cut_10((tmo_PRMT_ALW) + 5); //*업무보조비     (AMT27)  */
    tmo_HOLI_ALW := cut_10((tmo_HOLI_ALW) + 5); //*휴일근무수당   (AMT28)  */
    tmo_OT_ALW := cut_10((tmo_OT_ALW) + 5); //*시간외수당     (AMT29)  */
    tmo_NGT_ALW := cut_10((tmo_NGT_ALW) + 5); //*야간근무수당   (AMT30)  */
    tmo_NNGT_ALW := cut_10((tmo_NNGT_ALW) + 5); //*통상야근수당   (AMT31)  */
    tmo_PTM_PTMPY := cut_10((tmo_PTM_PTMPY) + 5); //*시간제시간급   (AMT32)  */
    tmo_PTM_OTPY := cut_10((tmo_PTM_OTPY) + 5); //*시간제ＯＴ수당 (AMT33)  */
    tmo_BNS := cut_10((tmo_BNS) + 5); //*상여금         (AMT34)  */
    tmo_SPC_BNS := cut_10((tmo_SPC_BNS) + 5); //*특별상여금     (AMT35)  */
    tmo_PTRAIN_MN := cut_10((tmo_PTRAIN_MN) + 5); //*체력단련비     (AMT36)  */
    tmo_ATT_ALW := cut_10((tmo_ATT_ALW) + 5); //*정근수당       (AMT37)  */
    tmo_INCNTIV := cut_10((tmo_INCNTIV) + 5); //*성과급         (AMT38)  */
    tmo_NOREST_ALW := cut_10((tmo_NOREST_ALW) + 5); //*연월차수당     (AMT39)  */

    tmo_ONWTCH_MN := cut_10((tmo_ONWTCH_MN) + 5); //*당직비         (AMT80)  */
    tmo_TVAC_BON := cut_10((tmo_TVAC_BON) + 5); //*명절휴가비     (AMT81)  */
    tmo_RSRCH_ALW := cut_10((tmo_RSRCH_ALW) + 5); //*연구보조비     (AMT82)  */
    //tmo_NT_TEACH_S   := cut_10( ( tmo_NT_TEACH_S  ) + 5 ) ;  //*국고교원보조   (AMT83)  */
    //tmo_FX_EDU_S     := cut_10( ( tmo_FX_EDU_S    ) + 5 ) ;  //*정액교육지원비 (AMT84)  */
    tmo_TEXT_RSRCH := cut_10((tmo_TEXT_RSRCH) + 5); //*교재연구비     (AMT85)  */

end;


{*----------------------------------------------------------------------------*
 *   급여총액 계산                                                            *
 *----------------------------------------------------------------------------*}

procedure fn_calc_total_prof();
begin

        //*    급여총액계산  */
    tmo_PY_T_SUM := tmo_PYMT_BON + //*본봉             PY01-AMT(02)*/
        tmo_DUTY_ALW + //*직책수당         PY01-AMT(03)*/
        tmo_JOB_ALW + //*직무수당         PY01-AMT(04)*/
        tmo_TRT_ALW + //*진료수당         PY01-AMT(05)*/
        tmo_PRTRT_ALW + //*지정진료수당     PY01-AMT(06)*/
        tmo_TECH_ALW + //*기술수당         PY01-AMT(07)*/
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
        tmo_PTRAIN_MN + //*체력단련비    PY01-AMT(36)*/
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
        tmo_SP_C_ALW + //*별정직책수당                 */
        tmo_OTH_DR + //*차액보전금 추가  */
        tmo_SP_P_ALW + //*별정업무보조수당             */
        tmo_ONWTCH_MN + //*당직비
        tmo_TRA_SPRT_ALW +
        tmo_HEALTH_ALW + //보육수당
        tmo_COO_TRT_ALW + //* 야간가산금
        tmo_UNFEE_MN + //교수 토요진료 수당
        tmo_SP_E_ALW -
        tmo_OTH_D_MN2; //*별정전문직수당               */
end;


{*----------------------------------------------------------------------------*
 *   각종　공제액　계산처리 SECTION                                           *
 *----------------------------------------------------------------------------*}

procedure fn_calc_gongje_prof();
var
    i_ILGAN: Integer;
begin
    i_ILGAN := 0;

    //*  재형저축(근로자장기저축)불입액 공제 (AMT50) ~ (AMT52)  */
    fn_get_jaejec_prof();

    //*  교원공제금　산정     (AMT54)     */
    if (tsa_TEACH_NUM > 0) then
        tmo_TEACH_MN := tsa_TEACH_NUM * 600; //*교원공제 구좌당 600원임*/
    tmo_TEACH_LND := tsa_TEACH_LND;


    //*  국민연금            (AMT56)     */
    tmo_NPEN_MONY := tsa_NPEN_MONY;

    //*  의료보험료          (AMT57)     */
    tmo_CAREINS_MN := tsa_SPARE_2;
    //tmo_CAREINS_MN := fn_get_care_prof();
//printf("\n <의료보험료>. ID = %s   , CAREINS_MN = %d \n",
//                         tsa_ID.arr, tmo_CAREINS_MN    );

    //*  마을금고 대출이자   (AMT58)    */
    i_ILGAN := ILGAN;
    tmo_VILBNK_RPY := fn_get_mawul_prof(i_ILGAN);

    //*  함수회비            (AMT63)    */
    //* 급여 마스터에서 가져오는걸로 세팅..
    tmo_HAMSU_DED := tsa_HAMSU_DED;
(*
    if ( Length(tsa_HAMSU_DEDCD) > 0 ) then
    begin
        tmo_HAMSU_DED := fn_get_pynmmt('T3',tsa_HAMSU_DEDCD );
        //dce_dbgwrite (DCE_LOG_ERROR,"<함수회비 공제>. tsa_HAMSU_DEDCD = %s, tmo_HAMSU_DED = %d \n",
        //                                              tsa_HAMSU_DEDCD.arr,  tmo_HAMSU_DED  );
    end;
*)
    //*  기타테니스   (AMT67)           */
    if (Length(tsa_TENI_DEDCD) > 0) then
    begin
        tmo_OTH_TENNIS := fn_get_pynmmt('T5', tsa_TENI_DEDCD); //*-- 기타테니스   회비 --*/
        //dce_dbgwrite (DCE_LOG_ERROR,"<기타 테니스  >. tsa_TENI_DEDCD = %s, tmo_OTH_TENNIS = %d \n",
        //                                              tsa_TENI_DEDCD.arr,  tmo_OTH_TENNIS      );
    end;

    //*  기타의국     (AMT68)           */
    //if ( Length(tsa_DOCT_DEDCD) > 0 ) then
    //begin
    //    tmo_OTH_DR     := fn_get_pynmmt('T5',tsa_DOCT_DEDCD ); //*-- 기타의국     회비 --*/
        //dce_dbgwrite (DCE_LOG_ERROR,"<기타 의국    >. tsa_DOCT_DEDCD = %s, tmo_OTH_DR = %d \n",
        //                                              tsa_DOCT_DEDCD.arr,  tmo_OTH_DR      );
    //end;

    //*  기타내과임상 (AMT69)           */
    //if ( Length(tsa_IMMI_DEDCD) > 0 ) then
    //begin
        //tmo_OTH_INLAB  := fn_get_pynmmt('T5',tsa_IMMI_DEDCD ); //*-- 기타내과임상 회비 --*/
        //dce_dbgwrite (DCE_LOG_ERROR,"<기타 내과임상1>. tsa_IMMI_DEDCD = %s, tmo_OTH_INLAB = %d \n",
        //                                               tsa_IMMI_DEDCD.arr,  tmo_OTH_INLAB      );
    //end;

    //*  상조회비 등  */
    tmo_OTH_INLAB := tmo_OTH_INLAB + fn_get_inlab_prof(); //*-- PERFORM     AMT69-STN. --*/
    //dce_dbgwrite (DCE_LOG_ERROR,"<기타 내과임상2>. tmo_OTH_INLAB = %d \n", tmo_OTH_INLAB );
    //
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

    tmo_OTH_D_MN1 := tsa_OTH_D_MN1; //*      기타공제금액1            AMT(70) 기타공제금액1*/
    tmo_OTH_D_MN2 := tsa_OTH_D_MN2; //*      기타공제금액2            AMT(71) 기타공제금액2*/

    tmo_DEPOSIT := tsa_DEPOSIT; //*정산예치금*/

    //*  고용보험료          (AMT74)     */
    tmo_EMP_INS := fn_get_emp_prof();

//printf("\hobong = %d", tmo_PYMT_HUND);
end;

{*----------------------------------------------------------------------------*
 *   재형저축공제금액을  계산 ( 저축 master )                                 *
 *----------------------------------------------------------------------------*}

procedure fn_get_jaejec_prof();
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
        //* 재형저축 월불입액 금액을 구한다. */
            sSql := 'SELECT  SUM( CASE SVG_CLS WHEN ''1'' THEN ISNULL(MN_PY_MONY,0) ELSE 0 END ),     ' +
                '        SUM( CASE SVG_CLS WHEN ''2'' THEN ISNULL(MN_PY_MONY,0) ELSE 0 END ),    ' +
                '        SUM( CASE SVG_CLS WHEN ''3'' THEN ISNULL(MN_PY_MONY,0) ELSE 0 END )     ' +
                '   FROM  GBJAEHYT                                                ' +
                '  WHERE  ID = :tsa_ID                                            ' +
                '    AND  END_CLS != ''Y''                                         ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP1 := Fields[0].AsInteger;
            i_NTMP2 := Fields[1].AsInteger;
            i_NTMP3 := Fields[2].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                g_error := TRUE; //*  sql error                  */
                wADOQuery.Destroy;
                ShowMessage('재형저축 MASTER ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;

    tmo_JAEH_SVG := i_NTMP1; //* 재형저축        */
    tmo_WKER_SVG := i_NTMP2; //* 근로자 장기저축 */
    tmo_RURAL_TAX := i_NTMP3; //* 농어촌 특별세   */

    //dce_dbgwrite (DCE_LOG_ERROR,"<재형저축 공제금액>. tmo_JAEH_SVG = %d, tmo_WKER_SVG = %d, tmo_RURAL_TAX = %d \n",
    //                                                  tmo_JAEH_SVG,      tmo_WKER_SVG,      tmo_RURAL_TAX );
end;


{*----------------------------------------------------------------------------*
 *   교수직 의료보험료  계산                                                  *
 *----------------------------------------------------------------------------*}
{/*******************
 int fn_get_care_prof()
begin
    INT  i_return = 0 ;
    i_NTMP1      = 0 ;
 
    if ( strncmp( tsa_JOBTYPE_CD.arr, "13", 2 ) != 0 ||
         strncmp( tsa_JOBTYPE_CD.arr, "23", 2 ) != 0 ||
         strncmp( tsa_JOBTYPE_CD.arr, "80", 2 ) != 0  )
    begin
        return ( i_return );
        dce_dbgwrite (DCE_LOG_ERROR,"<등급별 의료보험 001>. 예외직종임 tsa_JOBTYPE_CD = %s \n",
                                                                       tsa_JOBTYPE_CD.arr );
    end;

    i_NTMP1   =   ( tmo_TECH_ALW    +   /p 기술수당       PY01-AMT(07)  p/
                    tmo_FXMN_ALW    +   /p 정액수당       PY01-AMT(13)  p/
                    tmo_MEAL_SPRT_M +   /p 급식보조비     PY01-AMT(16)  p/
                    tmo_TRAF_SPRT_M +   /p 교통보조비     PY01-AMT(17)  p/
                    tmo_OTHER_PY1   +   /p 기타지급1      PY01-AMT(23)  p/
                    tmo_TEEN_FEE    +   /p 중고학자금     PY01-AMT(25)  p/
                    tmo_UNIV_SPRT   +   /p 대학학비보조   PY01-AMT(26)  p/
                    tmo_HOLI_ALW    +   /p 휴일근무수당   PY01-AMT(28)  p/
                    tmo_BNS         +   /p 상여금         PY01-AMT(34)  p/
                    tmo_SPC_BNS     +   /p 특별상여금     PY01-AMT(35)  p/
                    tmo_PTRAIN_MN   +   /p 체력단련비     PY01-AMT(36)  p/
                    tmo_ATT_ALW     +   /p 정근수당       PY01-AMT(37)  p/
                    tmo_INCNTIV     +   /p 성과급         PY01-AMT(38)  p/
                    tmo_NOREST_ALW  +   /p 연월차수당     PY01-AMT(39)  p/
                    tmo_TVAC_BON    +   /p 명절휴가비     PY01-AMT(81)  p/
                    tmo_RSRCH_ALW   +   /p 연구보조비     PY01-AMT(82)  p/
                    tmo_NT_TEACH_S  +   /p 국고교원보조   PY01-AMT(83)  p/
                    tmo_FX_EDU_S    +   /p 정액교육지원비 PY01-AMT(84)  p/
                    tmo_TEXT_RSRCH  );  /p 교재연구비     PY01-AMT(85)  p/

        dce_dbgwrite (DCE_LOG_ERROR,"<등급별 의료보험 002>. tmo_PY_T_SUM = %d , i_NTMP1 = %d \n",
                                                            tmo_PY_T_SUM,       i_NTMP1);
     i_NTMP1 = ( tmo_PY_T_SUM - i_NTMP1 ) ;

        dce_dbgwrite (DCE_LOG_ERROR,"<등급별 의료보험 003>. tmo_PY_T_SUM = %d , i_NTMP1 = %d \n",
                                                            tmo_PY_T_SUM,       i_NTMP1);

    /p  등급별 의료보험 table에서 보수월액으로 금액계산 p/
    exec sql SELECT  CARE_GRCD     ,    /p 등급                           p/
                     STD_MONY      ,    /p 표준보수월액                   p/
                     FR_MONY       ,    /p 보수월액 (FROM)                p/
                     TO_MONY       ,    /p 보수월액 (TO)                  p/
                     CARE_MONY          /p 보험료(본인)                   p/
               into
                     :tca_CARE_GRCD,    /p 등급                           p/
                     :tca_STD_MONY ,    /p 표준보수월액                   p/
                     :tca_FR_MONY  ,    /p 보수월액 (FROM)                p/
                     :tca_TO_MONY  ,    /p 보수월액 (TO)                  p/
                     :tca_CARE_MONY     /p 보험료(본인)                   p/
               FROM  GBCARECT
              WHERE  FR_MONY <= :i_NTMP1
                and  TO_MONY >  :i_NTMP1 ;


    /p 의료보험 금액을 리턴한다. p/
    if ( SQL_SUCCESS )
    begin
        i_return = 0 ;
        i_return = tca_CARE_MONY ;
    end
    else if ( SQL_ERROR || SQL_WARNING )
    begin
        printf("\n <등급별 의료보험 table 읽기 error>. ID = %s,    i_NTMP1 = %d \n",
                                                       tsa_ID.arr, i_NTMP1);
        i_return = 0 ;
        return ( i_return );
    end;

    dce_dbgwrite (DCE_LOG_ERROR,"<등급별 의료보험료 산정 SUCCESS >. tmo_CAREINS_MN = %d, i_NTMP1 = %d, i_return \n",
                                                                    tmo_CAREINS_MN,      i_NTMP1,      i_return );
    return ( i_return );
end;
*****************************************}

{*----------------------------------------------------------------------------*
 *   상조회비 공제 （임상교수요원）                                           *
 *----------------------------------------------------------------------------*}

function fn_get_inlab_prof(): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '23') and
        (Copy(tsa_JOBTYPE1_CD, 1, 2) = '3') then
    begin /// 상조회비 = 급여총액의 1%
        i_return := KRound(Trunc(tmo_PYMT_BON * 0.01));
        //i_return := Trunc(tmo_PY_T_SUM * 0.01)
        //i_return := fn_get_pynmmt('T5','D' );
        //dce_dbgwrite (DCE_LOG_ERROR,"<상조회비 공제001>. i_return = %d \n", i_return  );

        //i_return := i_return + fn_get_pynmmt('T5','E' );
        //dce_dbgwrite (DCE_LOG_ERROR,"<교수협의회비 공제>. i_return = %d \n", i_return  );

        //i_return := i_return + fn_get_pynmmt('T5','F' );
        //dce_dbgwrite (DCE_LOG_ERROR,"<모임회비 공제>. i_return = %d \n", i_return  );
    end;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   교수직  고용보험료  계산                                                 *
 *----------------------------------------------------------------------------*
int Fn_Get_Emp_Prof()
begin
    int    i_return = 0;
    i_NTMP1      = 0;
    i_NTMP2      = 0;

    if ( strncmp( tsa_JOBTYPE_CD.arr, "13", 2 ) == 0 ||
         strncmp( tsa_JOBTYPE_CD.arr, "23", 2 ) == 0 ||
         strncmp( tsa_JOBTYPE_CD.arr, "80", 2 ) == 0   )
    begin
        dce_dbgwrite (DCE_LOG_ERROR,"<개인번호%s의 직종이 %s이다.有> \n", tsa_ID.arr, tsa_JOBTYPE_CD.arr );

        i_NTMP2   =   ( tmo_TECH_ALW    +   /p 기술수당       PY01-AMT(07)  p/
                        tmo_PROF_RSRCH  +   /p 교수직 연구비_선택진료연구비  PY01-AMT(07)  p/
                        tmo_FAMLY_ALW   +   /p 가족수당       PY01-AMT(18)  p/
                        tmo_TEEN_FEE    +   /p 중고학자금     PY01-AMT(25)  p/
                        tmo_UNIV_SPRT   +   /p 대학학비보조   PY01-AMT(26)  p/
                        tmo_INCNTIV     +   /p 성과급         PY01-AMT(38)  p/
                        tmo_ONWTCH_MN   +   /p 당직비?????    PY01-AMT(80)  p/
                        tmo_TVAC_BON    +   /p 명절휴가비???  PY01-AMT(81)  p/
                        tmo_RSRCH_ALW   +   /p 연구보조비     PY01-AMT(82)  p/
                        tmo_NT_TEACH_S  +   /p 국고교원보조   PY01-AMT(83)  p/
                        tmo_FX_EDU_S    +   /p 정액교육지원비 PY01-AMT(84)  p/
                        tmo_TEXT_RSRCH  );  /p 교재연구비     PY01-AMT(85)  p/

        i_NTMP1   =   tmo_PY_T_SUM - i_NTMP2 ;  /p 급여총액  PY01-AMT(77) - 비산정 금액p/

        i_NTMP1   =   i_NTMP1 * 0.0045 ;
        //i_NTMP1   =   i_NTMP1 * 0.005 ;

        i_return     =   cut_10 ( (INT) i_NTMP1 + 5 );
    end
    else
    begin
        dce_dbgwrite (DCE_LOG_ERROR,"<개인번호%s의 직종이 %s이다.無> \n", tsa_ID.arr, tsa_JOBTYPE_CD.arr );
    end;

    dce_dbgwrite (DCE_LOG_ERROR,"<고용보험료 산정>. tmo_PY_T_SUM = %d, i_NTMP2 = %d, i_return = %d \n",
                                                    tmo_PY_T_SUM,      i_NTMP2,      i_return );

    return( i_return );
end;
comfunc.pc로 빼농았기 때문에 막았음. 1999.10.23 권혁준***************}

//*** ========== 정직시 복직일수 구하는 함수 ========== ***/

function fn_get_bok_ssp(ssp1, ssp2: string): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

    c_CTMP1 := '';
    c_CTMP2 := '';

    c_CTMP1 := ssp1;
    c_CTMP2 := ssp2;

    if (Copy(c_CTMP2, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP2, 7, 2));
        i_return := WOK_ENDIL - i_return;
    end;
    if (Copy(c_CTMP1, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP1, 7, 2));
        i_return := i_return - 1;
    end;

    Result := i_return;
end;

//*** ========== 면직시 복직일수 구하는 함수 ========== ***/

function fn_get_bok_oth1(oth11, oth12: string): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

    c_CTMP1 := '';
    c_CTMP2 := '';

    c_CTMP1 := oth11;
    c_CTMP2 := oth12;

    if (Copy(c_CTMP2, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP2, 7, 2));

//dce_dbgwrite( DCE_LOG_ERROR," 11 c_CTMP1 = %s, c_CTMP2 = %s, i_return = %d, WOK_ENDIL = %d\n",
//                                 c_CTMP1.arr,  c_CTMP2.arr,  i_return,      WOK_ENDIL );
        i_return := WOK_ENDIL - i_return;
//dce_dbgwrite( DCE_LOG_ERROR," 22 c_CTMP1 = %s, c_CTMP2 = %s, i_return = %d, WOK_ENDIL = %d\n",
//                                 c_CTMP1.arr,  c_CTMP2.arr,  i_return,      WOK_ENDIL );
    end;
    if (Copy(c_CTMP1, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP1, 7, 2));
//dce_dbgwrite( DCE_LOG_ERROR," 33 c_CTMP1 = %s, c_CTMP2 = %s, i_return = %d, WOK_ENDIL = %d\n",
//                                 c_CTMP1.arr,  c_CTMP2.arr,  i_return,      WOK_ENDIL );
        i_return := i_return - 1;
//dce_dbgwrite( DCE_LOG_ERROR," 44 c_CTMP1 = %s, c_CTMP2 = %s, i_return = %d, WOK_ENDIL = %d\n",
//                                 c_CTMP1.arr,  c_CTMP2.arr,  i_return,      WOK_ENDIL );
    end;

    Result := i_return;
end;

//*** ========== 연수시 복직일수 구하는 함수 ========== ***/

function fn_get_bok_edu(edu1, edu2: string): Integer;
var
    i_return: Integer;
begin
    i_return := 0;
    c_CTMP1 := '';
    c_CTMP2 := '';

    c_CTMP1 := edu1;
    c_CTMP2 := edu2;

    if (Copy(c_CTMP2, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP2, 7, 2));
        i_return := WOK_ENDIL - i_return;
    end;
    if (Copy(c_CTMP1, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP1, 7, 2));
        i_return := i_return - 1;
    end;

//dce_dbgwrite( DCE_LOG_ERROR," 연수BOK_DD구하기  c_CTMP1 = %s, c_CTMP2 = %s, i_return = %d, WOK_ENDIL = %d\n",
//                                                c_CTMP1.arr,  c_CTMP2.arr,  i_return,      WOK_ENDIL );
    Result := i_return;
end;

//*** ========== 휴직시 복직일수 구하는 함수 ========== ***/

function fn_get_bok_sus(sus1, sus2: string): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

    c_CTMP1 := '';
    c_CTMP2 := '';

    c_CTMP1 := sus1;
    c_CTMP2 := sus2;

    if (Copy(c_CTMP2, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP2, 7, 2));
        i_return := WOK_ENDIL - i_return;
    end;
    if (Copy(c_CTMP1, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP1, 7, 2));
        i_return := i_return - 1;
    end;

    Result := i_return;
end;

//*** ========== 감봉시 복직일수 구하는 함수 ========== ***/

function fn_get_bok_cut(cut1, cut2: string): Integer;
var
    i_return: Integer;
begin
    i_return := 0;

    c_CTMP1 := '';
    c_CTMP2 := '';

    c_CTMP1 := cut1;
    c_CTMP2 := cut2;

    if (Copy(c_CTMP2, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP2, 7, 2));
        i_return := WOK_ENDIL - i_return;
    end;
    if (Copy(c_CTMP1, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
        i_return := StrToInt(Copy(c_CTMP1, 7, 2));
        i_return := i_return - 1;
    end;

    Result := i_return;
end;

end.

{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   교수직  급여계산   ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}

