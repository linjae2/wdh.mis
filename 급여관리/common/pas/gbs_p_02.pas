{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 급여계산처리 전공의                                 |
|    3. PROGRAM    명  : 월급여 계산                                         |
|    4. PROGRAM    ID  : gba_p_02.pc                                         |
|    5. 작   성    일  : 1999.04.27              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gba_p_01.def                             |
*****************************************************************************}

unit gbs_p_02;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;
var
    m_Memo: TMemo;

// const TVAC_BASE_MN = 500000; //* 효도휴가비의 기준금액 = 500,000원  10만원 인상분 적용 2006-09-20  */
const TVAC_BASE_MN = 650000; //* 효도휴가비의 기준금액 = 500,000원  15만원 인상분 반영 - 2008-11-06  */
const IYUL = 10; //* 마을금고 대출금의 상환시 이자 => 10% */
const ILGAN = 24; //* 마을금고 대출금 산정용 상수 => 급여지급일 전일 */
const RSRCH_ALW_MN = 450000; //* 전공의 연구비 명목으로 지급     */
    TEXT_RSRCH_01 = 100000; //전임의 10만원 교육연구자재비 ===> 2006-07-21 신정선 샘 요청 20만원에서 10만원으로 변경
    TEXT_RSRCH_02 = 60000; //전공의 6만원.. ===> 2006-07-21 신정선 샘 요청 12만원에서 6만원으로 변경
    TEXT_RSRCH_03 = 40000; //전공의 6만원..  ===> 2006-07-21 신정선 샘 요청 8만원에서 4만원으로 변경

function gbs_calc02_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    ispc_rate: string;
    ibns_kind: string;
    ikita1: string;
    ikita2: string;
    iid_wk: string;
    iMemo: TMemo): Integer;

function calc_month_jenkong_pay(): Integer;
function fn_get_jen_bonbong(): Integer;
function fn_get_jen_bonbong2: Integer;
function fn_calc_jen_bonus(): Integer;
function fn_calc_feb_ilsan(): Integer;
function fn_get_jen_bns_ago(mon: string): Integer;
function fn_get_jen_bns_ago22(mon: string): Integer;
function fn_get_bogun_first(yyyy: string): Integer;


procedure fn_calc_jen_sudang();
procedure fn_get_empinsu4480();
procedure fn_calc_jen_gongje();
procedure fn_get_jaejec_jun();
procedure get_jen_gETC();
procedure fn_calc_jen_bns_1();
procedure fn_calc_jen_bns_3();
procedure fn_calc_jen_bns_5();
procedure fn_calc_jen_bns_6();
procedure fn_calc_jen_bns_3_1();
procedure fn_calc_jen_kita();
procedure fn_calc_jen_ilhal2();
procedure fn_calc_kita();

function fn_get_tvac_bon1(): Integer;

implementation

uses comfunc, pay, mutils, GBSASOCT,
     //급여 헤더파일
    GBSALBCT, //* 급여기본정보 테이블               */
    GBPYNMMT, //* 급여항목금액 테이블               */
    GBCARECT, //* 의료보험금액 테이블               */
    GBTAXRAT, //* 급여세율 테이블                   */
    GBMAWULT, //* 마을금고 테이블                   */
    GBMOSALT; //* 월별 급여 테이블                  */

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 전공의 급여계산
 *----------------------------------------------------------------------------*}

function gbs_calc02_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    ispc_rate: string;
    ibns_kind: string;
    ikita1: string;
    ikita2: string;
    iid_wk: string;
    iMemo: TMemo): Integer;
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
    aspc_rate := '';
    abns_kind := '';
    akita1 := '';
    akita2 := '';
    aid_wk := '';

    m_Memo := iMemo;
    PAY_DT := ipay_dt;
    PAY_CD := ipay_cd;
    JOBTYPE1_CD := ijobtype1_cd;
    SPC_RATE := ispc_rate;
    BNS_KIND := ibns_kind;
    KITA1 := ikita1;
    KITA2 := ikita2;
    ID_WK := iid_wk;

     //* 급여계산에 사용되는 변수를 모두 지운다 */
    clear_all_variables();

     //* 급여작업/기준일, 근태기준일을 구한다. */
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

               {******************************************************************
               *  전공의 급여계산 MAIN 모듈                                      *
               *******************************************************************}
            i_CALC_CNT := count; //*부분계산이면 i_CALC_CNT가 0보다 커진다.*/

            fail_sum := calc_month_jenkong_pay();
        end;
    end
    else //**전체 급여계산**/
    begin
        ID_CALC := ''; //    개인번호 clear      */

          //clear_exist_total_data();
        clear_exist_total_sasodata();

        fail_sum := calc_month_jenkong_pay();
    end;

    oerrmsg := IntToStr(fail_sum) + ' 건 저장 실패';

     //*    exit(0);  어떤 값을 리턴할 지는 더 생각하여야 함.*/
    result := g_error;

end;

{*----------------------------------------------------------------------------*
 *    급여계산                                                                *
 *----------------------------------------------------------------------------*}

function calc_month_jenkong_pay(): Integer;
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
            Sql.Add('   SELECT  /*+ rule */   ');
            Sql.Add('          A.ID                     ID         ,       /*P     개인번호                */ ');
            Sql.Add('          A.JOBTYPE_CD             JOBTYPE_CD ,       /*      직종코드                */ ');
            Sql.Add('          A.NM                     NM         ,       /*      성명                    */ ');
            Sql.Add('          A.SSN                    SSN        ,       /*      주민등록번호            */ ');
            Sql.Add('          A.JOBTYPE1_CD            JOBTYPE1_CD,       /*      직종구분                */ ');
            Sql.Add('          A.POSRK_CD               POSRK_CD   ,       /*      직급코드                */ ');
            Sql.Add('          NEW_PYSTEP               NEW_PYSTEP ,       /*      최신호봉                */ ');
            Sql.Add('          OLD_PYSTEP               OLD_PYSTEP ,       /*      구호봉                  */ ');
            Sql.Add('          CU_DUTY_CD               CU_DUTY_CD ,       /*      현재직책코드            */ ');
            Sql.Add('          A.COST_UNT_CD            COST_UNT_CD,       /*      책임회계단위코드        */ ');
            Sql.Add('          PYSTEP_DT                PYSTEP_DT  ,       /*      현호봉승급기준일자      */ ');
            Sql.Add('          A.IN_HOSPI_DT            IN_HOSPI_DT,       /*      입사일자                */ ');
            Sql.Add('          SUBSTRING(A.IN_HOSPI_DT,1,6) as IN_HOSPI_YM,'); //      입사년월  YYYYMM   //
            Sql.Add('          SUBSTRING(A.IN_HOSPI_DT,1,4) as IN_HOSPI_YY,'); //      입사년    YYYY     //
            Sql.Add('          SUBSTRING(A.IN_HOSPI_DT,5,2) as IN_HOSPI_MM,'); //      입사월        MM   //
            Sql.Add('          SUBSTRING(A.IN_HOSPI_DT,7,2) as IN_HOSPI_DD,'); //      입사일자        DD //
            Sql.Add('          A.ENTR_CLS_CD            ENTR_CLS_CD,       /*      발령구분코드            */ ');
            Sql.Add('          A.OLD_ID                 OLD_ID     ,       /*      이전개인번호            */ ');
            Sql.Add('          RINSU_CP                 RINSU_CP   ,       /*      단체퇴직보험가입회사    */ ');
            Sql.Add('          RINSU_NO                 RINSU_NO   ,       /*      단체퇴직보험가입번호    */ ');
            Sql.Add('          RET_PEN_CP               RET_PEN_CP ,       /*      퇴직연금가입회사        */ ');
            Sql.Add('          RET_PEN_NO               RET_PEN_NO ,       /*      퇴직연금가입번호        */ ');
            Sql.Add('          PYBON_CLS                PYBON_CLS  ,       /*      급상여처리구분          */ ');
            Sql.Add('          OTH_CLS                  OTH_CLS    ,       /*      기타처리구분            */ ');
            Sql.Add('          SPSE                     SPSE       ,       /*      배우자                  */ ');
            Sql.Add('          DTAX_SPRT                DTAX_SPRT  ,       /*      세공제부양가족          */ ');
            Sql.Add('          SPRT                     SPRT       ,       /*      부양가족                */ ');
            Sql.Add('          ROLD_SPRT                ROLD_SPRT  ,       /*      경로부양                */ ');
            Sql.Add('          CRIPPLE                  CRIPPLE    ,       /*      장애자                  */ ');
            Sql.Add('          F_HUSEH                  F_HUSEH    ,       /*      여자세대주              */ ');
            Sql.Add('          NO_HOUSE                 NO_HOUSE   ,       /*      무주택                  */ ');
            Sql.Add('          DINCM_D                  DINCME_D   ,       /*      맞벌이공제구분          */ ');
            Sql.Add('          SPARE_1                  SPARE_1    ,       /*      예비1                   */ ');
            Sql.Add('          SPARE_2                  SPARE_2    ,       /*      예비2                   */ ');
            Sql.Add('          DUTY_ALWCD               DUTY_ALWCD ,       /*      직책수당코드            */ ');
            Sql.Add('          TECH_ALWCD               TECH_ALWCD ,       /*      기술수당코드            */ ');
            Sql.Add('          MNTR_ALWCD               MNTR_ALWCD ,       /*      출납수당코드            */ ');
            Sql.Add('          SPEC_ALWCD               SPEC_ALWCD ,       /*      별정수당코드            */ ');
            Sql.Add('          SP_C_ALWCD               SP_C_ALWCD ,       /*      별정직책수당코드        */ ');
            Sql.Add('          SP_P_ALWCD               SP_P_ALWCD ,       /*      별정업무보조수당코드    */ ');
            Sql.Add('          SP_E_ALWCD               SP_E_ALWCD ,       /*      별정전문직수당코드      */ ');
            Sql.Add('          AUDT_ALWCD               AUDT_ALWCD ,       /*      감사수당코드            */ ');
            Sql.Add('          SEC_ALWCD                SEC_ALWCD  ,       /*      비서수당코드            */ ');
            Sql.Add('          LDR_ALWCD                LDR_ALWCD  ,       /*      반장수당코드            */ ');
            Sql.Add('          FXMN_ALWCD               FXMN_ALWCD ,       /*      정액수당코드            */ ');
            Sql.Add('          DNGR_ALWCD               DNGR_ALWCD ,       /*      위험수당코드            */ ');
            Sql.Add('          DWOO_ALWCD               DWOO_ALWCD ,       /*      대우수당코드            */ ');
            Sql.Add('          PRMT_ALWCD               PRMT_ALWCD ,       /*      업무보조비코드          */ ');
            Sql.Add('          OTH1_ALWCD               OTH1_ALWCD ,       /*      기타수당코드1           */ ');
            Sql.Add('          OTH2_ALWCD               OTH2_ALWCD ,       /*      기타수당코드2           */ ');
            Sql.Add('          OTH3_ALWCD               OTH3_ALWCD ,       /*      기타수당코드3           */ ');
            Sql.Add('          OTH4_ALWCD               OTH4_ALWCD ,       /*      기타수당코드4           */ ');
            Sql.Add('          OTH5_ALWCD               OTH5_ALWCD ,       /*      기타수당코드5           */ ');
            Sql.Add('          UNFEE_DEDCD              UNFEE_DEDCD,       /*      노조회비코드            */ ');
            Sql.Add('          DON_DEDCD                DON_DEDCD  ,       /*      기숙사비코드            */ ');
            Sql.Add('          LFUND_DEDCD              LFUND_DEDCD,       /*      장기발전기금코드        */ ');
            Sql.Add('          ASCN_DEDCD               ASCN_DEDCD ,       /*      협회비코드              */ ');
            Sql.Add('          HAMSU_DEDCD              HAMSU_DEDCD,       /*      함수회비코드            */ ');
            Sql.Add('          PARKI_DEDCD              PARKI_DEDCD,       /*      주차요금코드            */ ');
            Sql.Add('          BNKLN_DEDCD              BNKLN_DEDCD,       /*      은행대출금코드          */ ');
            Sql.Add('          TENI_DEDCD               TENI_DEDCD ,       /*      테니스회비코드          */ ');
            Sql.Add('          DOCT_DEDCD               DOCT_DEDCD ,       /*      의국회비코드            */ ');
            Sql.Add('          IMMI_DEDCD               IMMI_DEDCD ,       /*      내과임상공제코드        */ ');
            Sql.Add('          OTH1_DEDCD               OTH1_DEDCD ,       /*      기타공제코드1           */ ');
            Sql.Add('          OTH2_DEDCD               OTH2_DEDCD ,       /*      기타공제코드2           */ ');
            Sql.Add('          OTH3_DEDCD               OTH3_DEDCD ,       /*      기타공제코드3           */ ');
            Sql.Add('          OTH4_DEDCD               OTH4_DEDCD ,       /*      기타공제코드4           */ ');
            Sql.Add('          OTH5_DEDCD               OTH5_DEDCD ,       /*      기타공제코드5           */ ');
            Sql.Add('          MIDDLE_CLS               MIDDLE_CLS ,       /*      중학학자금구분          */ ');
            Sql.Add('          HIGH_CLS                 HIGH_CLS   ,       /*      고교학자금구분          */ ');
            Sql.Add('          UNIV_FEE                 UNIV_FEE   ,       /*      대학학자금              */ ');
            Sql.Add('          WK_ABS_CLS               WK_ABS_CLS ,       /*      근태예비                */ ');
            Sql.Add('          RTRIM(LTRIM(WK_CUT_CLS)) WK_CUT_CLS ,       /*      근태감봉구분            */ ');
            Sql.Add('          WK_CUT_FDT               WK_CUT_FDT ,       /*      근태감봉시작일자        */ ');
            Sql.Add('          WK_CUT_TDT               WK_CUT_TDT ,       /*      근태감봉종료일자        */ ');
            Sql.Add('          RTRIM(LTRIM(WK_SIC_CLS)) WK_SIC_CLS ,       /*      근태병가구분            */ ');
            Sql.Add('          WK_SIC_FDT               WK_SIC_FDT ,       /*      근태병가시작일자        */ ');
            Sql.Add('          WK_SIC_TDT               WK_SIC_TDT ,       /*      근태병가종료일자        */ ');
            Sql.Add('          RTRIM(LTRIM(WK_SUS_CLS)) WK_SUS_CLS ,       /*      근태휴직구분            */ ');
            Sql.Add('          WK_SUS_FDT               WK_SUS_FDT ,       /*      근태휴직시작일자        */ ');
            Sql.Add('          WK_SUS_TDT               WK_SUS_TDT ,       /*      근태휴직종료일자        */ ');
            Sql.Add('          RTRIM(LTRIM(WK_EDU_CLS)) WK_EDU_CLS ,       /*      근태연수구분            */ ');
            Sql.Add('          WK_EDU_FDT               WK_EDU_FDT ,       /*      근태연수시작일자        */ ');
            Sql.Add('          WK_EDU_TDT               WK_EDU_TDT ,       /*      근태연수종료일자        */ ');
            Sql.Add('          RTRIM(LTRIM(WK_PA_CLS))  WK_PA_CLS  ,       /*      근태파견구분            */ ');
            Sql.Add('          WK_PA_FDT                WK_PA_FDT  ,       /*      근태파견시작일자        */ ');
            Sql.Add('          WK_PA_TDT                WK_PA_TDT  ,       /*      근태파견종료일자        */ ');
            Sql.Add('          PA_PL_CLS                PA_PL_CLS  ,       /*      파견지구분              */ ');
            Sql.Add('          RTRIM(LTRIM(WK_SSP_CLS)) WK_SSP_CLS ,       /*      근태정직구분            */ ');
            Sql.Add('          WK_SSP_FDT               WK_SSP_FDT ,       /*      근태정직시작일자        */ ');
            Sql.Add('          WK_SSP_TDT               WK_SSP_TDT ,       /*      근태정직종료일자        */ ');
            Sql.Add('          WK_OTH1                  WK_OTH1    ,       /*      근태기타근태코드1       */ ');
            Sql.Add('          WK_OTH1_FDT              WK_OTH1_FDT,       /*      근태기타1시작일자       */ ');
            Sql.Add('          WK_OTH1_TDT              WK_OTH1_TDT,       /*      근태기타1종료일자       */ ');
            Sql.Add('          WK_OTH2                  WK_OTH2    ,       /*      근태기타근태코드2       */ ');
            Sql.Add('          WK_OTH3                  WK_OTH3    ,       /*      근태기타근태코드3       */ ');
            Sql.Add('          OT_HOL_WK                OT_HOL_WK  ,       /*      특근휴근일수            */ ');
            Sql.Add('          OT_OVR_TM                OT_OVR_TM  ,       /*      특근시간외근무시간      */ ');
            Sql.Add('          OT_NGT_TM                OT_NGT_TM  ,       /*      특근야간근무시간        */ ');
            Sql.Add('          OT_NORMAL                OT_NORMAL  ,       /*      특근통상야근            */ ');
            Sql.Add('          OT_PTM_WTM               OT_PTM_WTM ,       /*      특근시간제근무시간      */ ');
            Sql.Add('          OT_PTM_OTM               OT_PTM_OTM ,       /*      특근시간제시간외시간    */ ');
            Sql.Add('          OT_TM1                   OT_TM1     ,       /*      특근명절근무시간        */ ');
            Sql.Add('          OT_TM2                   OT_TM2     ,       /*      특근시간제주휴일시간    */ ');
            Sql.Add('          OT_TM3                   OT_TM3     ,       /*      특근기타시간3           */ ');
            Sql.Add('          OT_TM4                   OT_TM4     ,       /*      특근기타시간4           */ ');
            Sql.Add('          ABS_DAYS                 ABS_DAYS   ,       /*      기타지급2               */ ');
            Sql.Add('          TEEN_FEE                 TEEN_FEE   ,       /*      교원공제번호            */ ');
            Sql.Add('          TEACH_NUM                TEACH_NUM  ,       /*      교원공제구좌수          */ ');
            Sql.Add('          TEACH_MN                 TEACH_MN   ,       /*      교원공제금              */ ');
            Sql.Add('          TEACH_LND                TEACH_LND  ,       /*      교원공제대출금          */ ');
            Sql.Add('          NPEN_MONY                NPEN_MONY  ,       /*      국민연금                */ ');
            Sql.Add('          NPEN_GRCD                NPEN_GRCD  ,       /*      국민연금등급코드        */ ');
            Sql.Add('          NPEN_DCSN                NPEN_DCSN  ,       /*      국민연금결정액          */ ');
            Sql.Add('          OTH_D_MN1                OTH_D_MN1  ,       /*      기타공제금액1           */ ');
            Sql.Add('          OTH_D_MN2                OTH_D_MN2  ,       /*      기타공제금액2           */ ');
            Sql.Add('          DEPOSIT                  DEPOSIT    ,       /*      정산예치금              */ ');
            Sql.Add('          CAREINS_NO               CAREINS_NO ,       /*      의료보험증번호          */ ');
            Sql.Add('          PY_BNK_CD1               PY_BNK_CD1 ,       /*      지급은행코드1           */ ');
            Sql.Add('          PY_BOOK_1                PY_BOOK_1  ,       /*      급여이체통장번호1       */ ');
            Sql.Add('          PY_BNK_CD2               PY_BNK_CD2 ,       /*      지급은행코드2           */ ');
            Sql.Add('          PY_BOOK_2                PY_BOOK_2  ,       /*      급여이체통장번호2       */ ');
            Sql.Add('          B_RATE                   B_RATE     ,                                          ');
            Sql.Add('          OTH2_ALW                 OTH2_ALW   ,                                          ');
            Sql.Add('          OTH1_ALW                 OTH1_ALW   ,                                          ');
            Sql.Add('          OTHER_PY1                OTH_PY1    ,                                          ');
            Sql.Add('          OTHER_PY2                OTH_PY2    ,                                          ');
            Sql.Add('          TEXT_RSRCH               TEXT_RSRCH ,                                          ');
            Sql.Add('          FAMLY_ALW                FAMLY_ALW  ,       /*      가족수당                */ ');
            Sql.Add('          HEALTH_ALW               HEALTH_ALW ,       /*      보육수당                */ ');
            Sql.Add('          ONWTCH_MN                ONWTCH_MN  ,       /*      당직비                  */ ');
            Sql.Add('          RET_DTE                  RET_DT     ,                                          ');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
            Sql.Add('        isnull(A.NEWSTAFF_YN,''N'')  NEWSTAFF_YN  /*    신규직원 기본급 91.2%반영을 */              ');
////신규직원 기본급 91.2%반영을 위해-end
            Sql.Add('    FROM  GBMOSALT A, GAINSAMT B                       ');
            Sql.Add('   WHERE  PY_DT = ' + '''' + Trim(PAY_DT) + '''   ');
            Sql.Add('     AND  A.ID  =  B.ID ');
            Sql.Add('     AND  PY_CD = ' + '''' + Trim(PAY_CD) + '''    ');
            Sql.Add('     AND  A.JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + '''      ');
            Sql.Add('     AND  A.COST_UNT_CD != ''BOH''          ');
            if Trim(ID_CALC) <> '' then
                Sql.Add('     AND  A.ID  =  ISNULL( ' + '''' + Trim(ID_CALC) + ''', A.ID )   ');
            Sql.Add('     AND  RTRIM(LTRIM(B.RET_DTE)) IS NULL ');
            Sql.Add('   ORDER BY A.ID   ');
            m_Memo.Text := Sql.Text;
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
               //tsa_TEACH_NO := FieldByName('TEACH_NO').AsString; //*      교원공제번호            */
            tsa_TEACH_NUM := FieldByName('TEACH_NUM').AsInteger; //*      교원공제구좌수          */
            tsa_TEACH_MN := FieldByName('TEACH_MN').AsInteger; //*      교원공제금              */
            tsa_TEACH_LND := FieldByName('TEACH_LND').AsInteger; //*      교원공제대출금          */
            tsa_NPEN_MONY := FieldByName('NPEN_MONY').AsInteger; //*      국민연금                */
            tsa_NPEN_GRCD := FieldByName('NPEN_GRCD').AsString; //*      국민연금등급코드        */
            tsa_NPEN_DCSN := FieldByName('NPEN_DCSN').AsInteger; //*      국민연금결정액          */
            tsa_OTH_D_MN1 := FieldByName('OTH_D_MN1').AsInteger; //*      기타공제금액1           */
            tss_OTH_D_MN2 := FieldByName('OTH_D_MN2').AsInteger; //*      기타공제금액2           */
            tsa_DEPOSIT := FieldByName('DEPOSIT').AsInteger; //*      정산예치금              */
            tsa_CAREINS_NO := FieldByName('CAREINS_NO').AsString; //*      의료보험증번호          */
            tsa_PY_BNK_CD1 := FieldByName('PY_BNK_CD1').AsString; //*      지급은행코드1           */
            tsa_PY_BOOK_1 := FieldByName('PY_BOOK_1').AsString; //*      급여이체통장번호1       */
            tsa_PY_BNK_CD2 := FieldByName('PY_BNK_CD2').AsString; //*      지급은행코드2           */
            tsa_PY_BOOK_2 := FieldByName('PY_BOOK_2').AsString; //*      급여이체통장번호2       */
            tsa_B_RATE := FieldByName('B_RATE').AsFloat; //*      상여지급율              */
            tsa_RET_DT := FieldByName('RET_DT').AsString; //*      퇴직일자                */
            tss_OTH2_ALW := FieldByName('OTH2_ALW').AsInteger; //*      기타공제금액2           */
            tss_TEXT_RSRCH := FieldByName('TEXT_RSRCH').AsInteger; //*      기타공제금액2           */
            tss_FAMLY_ALW := FieldByName('FAMLY_ALW').AsInteger; //*      가족수당                */
            tss_HEALTH_ALW := FieldByName('HEALTH_ALW').AsInteger; //*      보육수당                */
            tss_ONWTCH_MN := FieldByName('ONWTCH_MN').AsInteger; //*      당직비                */
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
            tsa_NEWSTAFF_YN  := FieldByName('NEWSTAFF_YN').AsString; //*     신규직원 기본급 91.2%반영을               */
////신규직원 기본급 91.2%반영을 위해-end


               //* 마감처리가 되었는지 여부판단 */
            if (find_end_cls(tsa_ID) = TRUE) then
            begin
                Next;
                continue;
            end;

            i_pay_condition := 0;
               //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
            if (i_CALC_CNT > 0) then //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
            begin
                    //clear_exist_personal_data();
                clear_exist_personal_sasodata();
            end;

               //*  퇴직,휴직,파견 정직여부에 따른 처리  */
            if (Copy(tsa_WK_SUS_CLS, 1, 1) = 'H') or
                (Copy(tsa_WK_SSP_CLS, 1, 1) = 'S') or
                    //*****strncmp( tsa_WK_PA_CLS.arr, "P", 1 ) == 0 ||  필요시 풀어주자****/
            (Trim(tsa_RET_DT) > '') then
                    //( Length(tsa_RET_DT) > 0 ) then
            begin
                i_pay_condition := fn_chk_condition();
            end;

            if tsa_JOBTYPE_CD = '93' then //무급자 skip 전임의
            begin
                Next;
                continue;
            end;
            fn_get_jen_bonbong();

            if (Copy(KITA1, 1, 1) = '5') or
                (Copy(KITA1, 1, 1) = '6') then //* 효도휴가비만 별도 지급시 */
            begin
                tsa_OT_HOL_WK := 0; //*      특근휴근일수            */
                tsa_OT_OVR_TM := 0; //*      특근시간외근무시간      */
                tsa_OT_NGT_TM := 0; //*      특근야간근무시간        */
                tsa_OT_NORMAL := 0; //*      특근통상야근            */
                tsa_OT_PTM_WTM := 0; //*      특근시간제근무시간      */
                tsa_OT_PTM_OTM := 0; //*      특근시간제시간외시간    */

                fn_calc_jen_sudang();
                // fn_get_empinsu4480();
            end
            else
            begin
                fn_calc_jen_sudang();

                fn_calc_kita();  /// 파견의 금액 변경..

                if (tsa_POSRK_CD = '26') or
                    (tsa_POSRK_CD = '27') or
                    (tsa_POSRK_CD = '28') or
                    (tsa_POSRK_CD = '29') then //**-- 군의탁 전공의 --**/
                begin
                    tss_NPEN_MONY := 0;
                    tss_CAREINS_MN := 0;

                         //*주차요금 공제하도록 수정 1999.08.25 */
                         //* 주차요금 공제   */
                    if (Length(tsa_PARKI_DEDCD) > 0) then
                    begin
                        tss_PARKI_DED := fn_get_sopynmmt('T2', tsa_PARKI_DEDCD);
                    end
                end
                else
                begin
                         //fn_calc_jen_gongje();
                    fn_calc_jen_bonus();
                end;

            end;
//            if (tsa_JOBTYPE_CD = '94') then //전공의 무급..
            if (tsa_JOBTYPE_CD = '93') or (tsa_JOBTYPE_CD = '94') or (tsa_JOBTYPE_CD = '96') or ((Trim(tsa_RET_DT) > '') and (Copy(tsa_RET_DT, 1, 6) < PAY_YM)) then
            begin
                tss_PYMT_BON := 0; //*본봉             PY01-AMT(02)*/
                tss_DUTY_ALW := 0; //*직책수당         PY01-AMT(03)*/
                tss_JOB_ALW := 0; //*직무수당         PY01-AMT(04)*/
                tss_TRT_ALW := 0; //*진료수당         PY01-AMT(05)*/
                tss_PRTRT_ALW := 0; //*지정진료수당     PY01-AMT(06)*/
                tss_TECH_ALW := 0; //*기술수당         PY01-AMT(07)*/
                tss_MNTR_ALW := 0; //*출납수당         PY01-AMT(08)*/
                tss_SPEC_ALW := 0; //*별정수당         PY01-AMT(09)*/
                tss_AUDT_ALW := 0; //*감사수당         PY01-AMT(10)*/
                tss_SEC_ALW := 0; //*비서수당         PY01-AMT(11)*/
                tss_LDR_ALW := 0; //*봉급조정수당         PY01-AMT(12)*/
                tss_FXMN_ALW := 0; //*정액수당         PY01-AMT(13)*/
                tss_LTERM_ALW := 0; //*장기근속수당     PY01-AMT(14)*/
                tss_LVSPRT_ALW := 0; //*가계보조수당     PY01-AMT(15)*/
                tss_MEAL_SPRT_M := 0; //*급식보조비       PY01-AMT(16)*/
                tss_TRAF_SPRT_M := 0; //*교통보조비       PY01-AMT(17)*/
                tss_FAMLY_ALW := 0; //*가족수당         PY01-AMT(18)*/
                tss_DNGR_ALW := 0; //*위험수당         PY01-AMT(19)*/
                tss_DWOO_ALW := 0; //*대우수당                     */
                tss_OTH1_ALW := 0; //*대민업무지원비        PY01-AMT(20)*/
                tss_OTH2_ALW := 0; //*기타수당2 =>보건수당        PY01-AMT(21)*/
                tss_OTH3_ALW := 0; //*기타수당3        PY01-AMT(22)*/
                tss_OTHER_PY1 := 0; //*기타지급1        PY01-AMT(23)*/
                tss_OTHER_PY2 := 0; //*기타지급2        PY01-AMT(24)*/
                tss_TEEN_FEE := 0; //*중고학자금       PY01-AMT(25)*/
                tss_UNIV_SPRT := 0; //*대학학비보조     PY01-AMT(26)*/
                tss_PRMT_ALW := 0; //*업무보조비       PY01-AMT(27)*/
                tss_HOLI_ALW := 0; //*휴일근무수당     PY01-AMT(28)*/
                tss_OT_ALW := 0; //*시간외수당       PY01-AMT(29)*/
                tss_NGT_ALW := 0; //*야간근무수당     PY01-AMT(30)*/
                tss_NNGT_ALW := 0; //*통상야근수당     PY01-AMT(31)*/
                tss_PTM_PTMPY := 0; //*시간제시간급     PY01-AMT(32)*/
                tss_PTM_OTPY := 0; //*시간제ＯＴ수당   PY01-AMT(33)*/
                tss_HEALTH_ALW := 0; // 보육수당도 0로 초기화...2008-05-20 신정선....
                if (tsa_JOBTYPE_CD = '94') or (tsa_JOBTYPE_CD = '95') then
                // 2007-06-20 무급전공의 또는 파견전공의일 경우는 상여가 0 이여야 한다.
                begin
                    tss_BNS := 0; //*상여금        PY01-AMT(34)*/
                end;
                tss_BNS := 0; //*상여금        PY01-AMT(34)*/
                tss_SPC_BNS := 0; //*특별상여금    PY01-AMT(35)*/
                tss_PTRAIN_MN := 0; //*체력단련비    PY01-AMT(36)*/
                tss_ATT_ALW := 0; //*정근수당      PY01-AMT(37)*/
                tss_INCNTIV := 0; //*성과급        PY01-AMT(38)*/
                tss_NOREST_ALW := 0; //*연월차수당    PY01-AMT(39)*/
                tss_TVAC_BON := 0; //*명절휴가비       PY01-AMT(81)*/
                tss_RSRCH_ALW := 0; //*연구보조비       PY01-AMT(82)*/
                tss_NT_TEACH_S := 0; //*국고교원보조     PY01-AMT(83)*/
                tss_FX_EDU_S := 0; //*정액교육지원비   PY01-AMT(84)*/
                tss_TEXT_RSRCH := 0; //*교재연구비       PY01-AMT(85)*/
                tss_PROF_RSRCH := 0; //*교수직연구비                 */
                tss_PROF_DENBN := 0; //*교수직치과성과급             */
                tss_TVAC_WKALW := 0; //*명절근무수당                 */
                tss_SP_C_ALW := 0; //*별정직책수당                 */
                tss_SP_P_ALW := 0; //*별정업무보조수당             */
                tss_TRA_SPRT_ALW := 0;
                tss_OTH_DR := 0; //*차액보전금 추가  */
                tss_SP_E_ALW := 0; //*별정전문직수당               */
                tss_OTH_D_MN2 := 0;
            end;


            tss_PY_T_SUM := tss_PYMT_BON + //*본봉             PY01-AMT(02)*/
                tss_DUTY_ALW + //*직책수당         PY01-AMT(03)*/
                tss_JOB_ALW + //*직무수당         PY01-AMT(04)*/
                tss_TRT_ALW + //*진료수당         PY01-AMT(05)*/
                tss_PRTRT_ALW + //*지정진료수당     PY01-AMT(06)*/
                tss_TECH_ALW + //*기술수당         PY01-AMT(07)*/
                tss_MNTR_ALW + //*출납수당         PY01-AMT(08)*/
                tss_SPEC_ALW + //*별정수당         PY01-AMT(09)*/
                tss_AUDT_ALW + //*감사수당         PY01-AMT(10)*/
                tss_SEC_ALW + //*비서수당         PY01-AMT(11)*/
                tss_LDR_ALW + //*봉급조정수당         PY01-AMT(12)*/
                tss_FXMN_ALW + //*정액수당         PY01-AMT(13)*/
                tss_LTERM_ALW + //*장기근속수당     PY01-AMT(14)*/
                tss_LVSPRT_ALW + //*가계보조수당     PY01-AMT(15)*/
                tss_MEAL_SPRT_M + //*급식보조비       PY01-AMT(16)*/
                tss_TRAF_SPRT_M + //*교통보조비       PY01-AMT(17)*/
                tss_FAMLY_ALW + //*가족수당         PY01-AMT(18)*/
                tss_DNGR_ALW + //*위험수당         PY01-AMT(19)*/
                tss_DWOO_ALW + //*대우수당                     */
                tss_OTH1_ALW + //*대민업무지원비        PY01-AMT(20)*/
                tss_OTH2_ALW + //*기타수당2 =>보건수당        PY01-AMT(21)*/
                tss_OTH3_ALW + //*기타수당3        PY01-AMT(22)*/
                tss_OTHER_PY1 + //*기타지급1        PY01-AMT(23)*/
                tss_OTHER_PY2 + //*기타지급2        PY01-AMT(24)*/
                tss_TEEN_FEE + //*중고학자금       PY01-AMT(25)*/
                tss_UNIV_SPRT + //*대학학비보조     PY01-AMT(26)*/
                tss_PRMT_ALW + //*업무보조비       PY01-AMT(27)*/
                tss_HOLI_ALW + //*휴일근무수당     PY01-AMT(28)*/
                tss_OT_ALW + //*시간외수당       PY01-AMT(29)*/
                tss_NGT_ALW + //*야간근무수당     PY01-AMT(30)*/
                tss_NNGT_ALW + //*통상야근수당     PY01-AMT(31)*/
                tss_PTM_PTMPY + //*시간제시간급     PY01-AMT(32)*/
                tss_PTM_OTPY + //*시간제ＯＴ수당   PY01-AMT(33)*/
                tss_BNS + //*상여금        PY01-AMT(34)*/
                tss_SPC_BNS + //*특별상여금    PY01-AMT(35)*/
                tss_PTRAIN_MN + //*체력단련비    PY01-AMT(36)*/
                tss_ATT_ALW + //*정근수당      PY01-AMT(37)*/
                tss_INCNTIV + //*성과급        PY01-AMT(38)*/
                tss_NOREST_ALW + //*연월차수당    PY01-AMT(39)*/
                tss_TVAC_BON + //*명절휴가비       PY01-AMT(81)*/
                tss_RSRCH_ALW + //*연구보조비       PY01-AMT(82)*/
                tss_NT_TEACH_S + //*국고교원보조     PY01-AMT(83)*/
                tss_FX_EDU_S + //*정액교육지원비   PY01-AMT(84)*/
                tss_TEXT_RSRCH + //*교재연구비       PY01-AMT(85)*/
                tss_PROF_RSRCH + //*교수직연구비                 */
                tss_PROF_DENBN + //*교수직치과성과급             */
                tss_TVAC_WKALW + //*명절근무수당                 */
                tss_SP_C_ALW + //*별정직책수당                 */
                tss_SP_P_ALW + //*별정업무보조수당             */
                tss_ONWTCH_MN + //*당직비
                tss_TRA_SPRT_ALW +
                tss_HEALTH_ALW +
                tss_OTH_DR + //*차액보전금 추가  */
                tss_SP_E_ALW - //*별정전문직수당               */
                tss_OTH_D_MN2;


            if (update_gbsasoct() <> SUCCESS) then //*계산내역 저장. 실패값은 + 시킨다.*/
                Inc(fail_cnt);

            Next;
        end; //* end of while- 모든 해당직원의 급여를 계산한다. */
    end;
    wADOQuery.Destroy;

    Result := fail_cnt;
end;

{*----------------------------------------------------------------------------*
 *    전공의 기본급여　산정                                                   *
 *----------------------------------------------------------------------------*}

function fn_get_jen_bonbong(): Integer;
begin
    i_NTMP1 := 0;

    if (Trim(tsa_WK_PA_CLS) <> '') then
    begin
        if (Trim(tsa_WK_PA_FDT) > PAY_DT) and (Trim(tsa_WK_PA_TDT) < PAY_DT) then
        begin
            i_NTMP1 := 0;
            tss_PYMT_HUND := i_NTMP1;
            tss_PYMT_BON := i_NTMP1;
        end
        else
        begin
            if (tsa_POSRK_CD <> '26') and
                (tsa_POSRK_CD <> '27') and
                (tsa_POSRK_CD <> '28') and
                (tsa_POSRK_CD <> '29') then
            begin
                i_NTMP1 := fn_get_sopynmmt('EA', tsa_POSRK_CD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
                if tsa_NEWSTAFF_YN ='Y' then
                   i_NTMP1 := KRound(Trunc(i_NTMP1 * 0.912))
                else
                   i_NTMP1 := i_NTMP1  ;
////신규직원 기본급 91.2%반영을 위해-end
            end;

            tss_PYMT_HUND := i_NTMP1;
            tss_PYMT_BON := i_NTMP1;

        end;
    end
    else if (Trim(tsa_WK_PA_CLS) = '') then
    begin
        if (tsa_POSRK_CD <> '26') and
            (tsa_POSRK_CD <> '27') and
            (tsa_POSRK_CD <> '28') and
            (tsa_POSRK_CD <> '29') then
        begin
            i_NTMP1 := fn_get_sopynmmt('EA', tsa_POSRK_CD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
                if tsa_NEWSTAFF_YN ='Y' then
                   i_NTMP1 := KRound(Trunc(i_NTMP1 * 0.912))
                else
                   i_NTMP1 := i_NTMP1  ;
////신규직원 기본급 91.2%반영을 위해-end

        end;

        tss_PYMT_HUND := i_NTMP1;
        tss_PYMT_BON := i_NTMP1;
    end;
end;



function fn_get_jen_bonbong2: Integer;
begin
    i_NTMP1 := 0;

    if (Trim(tsa_WK_PA_CLS) <> '') then
    begin
        // 전월 급여
        if (Trim(tsa_WK_PA_FDT) > tem_YM) and (Trim(tsa_WK_PA_TDT) < tem_YM) then
        begin
            i_NTMP1 := 0;
        end
        else
        begin
            if (tsa_POSRK_CD2 <> '26') and
                (tsa_POSRK_CD2 <> '27') and
                (tsa_POSRK_CD2 <> '28') and
                (tsa_POSRK_CD2 <> '29') then
            begin
                i_NTMP1 := fn_get_sopynmmt('EA', tsa_POSRK_CD2);
            end;
        end;
    end
    else if (Trim(tsa_WK_PA_CLS) = '') then
    begin
        if (tsa_POSRK_CD <> '26') and
            (tsa_POSRK_CD <> '27') and
            (tsa_POSRK_CD <> '28') and
            (tsa_POSRK_CD <> '29') then
        begin
            i_NTMP1 := fn_get_sopynmmt('EA', tsa_POSRK_CD2);
        end;
    end;
    Result := i_NTMP1;
end;

function OTH1_ALWCD_Return_Pay(): Integer;
begin

end;

{*----------------------------------------------------------------------------*
 *    전공의 수당　산정                                                       *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_sudang();
var
    sNum: Integer;
    sGString: string;
    i_OTH2_ALW: Integer;  // 보건수당 변수(입사년도가 급여계산년도와 같을 시 최초 급여일에 발생한 보건수당을 가져오기 위하여)
   sBaiuja, sBuyang, sBoyoug : Integer;
begin
    if (Copy(tsa_WK_PA_CLS, 1, 1) <> 'P') then //* 파견자가 아닌 경우 BEGIN*/
    begin
        if (Copy(KITA1, 1, 1) <> '5') and
            (Copy(KITA1, 1, 1) <> '6') then //* 지급구분이 효도휴가비만 지급이 아닌 경우 START */
        begin
               //*#######-- 진료수당 산정(정액분) 1999.08.24 --###########*/
            if (Copy(tsa_JOBTYPE_CD, 1, 2) <> '46') and
                ((Copy(tsa_POSRK_CD, 1, 2) = '15') or
                (Copy(tsa_POSRK_CD, 1, 2) = '21') or
                (Copy(tsa_POSRK_CD, 1, 2) = '22') or
                (Copy(tsa_POSRK_CD, 1, 2) = '23') or
                (Copy(tsa_POSRK_CD, 1, 2) = '24') or
                (Copy(tsa_POSRK_CD, 1, 2) = '25') or
                (Copy(tsa_POSRK_CD, 1, 2) = '26') or
                (Copy(tsa_POSRK_CD, 1, 2) = '27') or
                (Copy(tsa_POSRK_CD, 1, 2) = '28') or
                (Copy(tsa_POSRK_CD, 1, 2) = '29') or
                (Copy(tsa_POSRK_CD, 1, 3) = '110') or
                (Copy(tsa_POSRK_CD, 1, 3) = '111') or
                (Copy(tsa_POSRK_CD, 1, 3) = '112') or
                (Copy(tsa_POSRK_CD, 1, 3) = '113') or
                (Copy(tsa_POSRK_CD, 1, 3) = '101') or
                (Copy(tsa_POSRK_CD, 1, 3) = '102') or
                (Copy(tsa_POSRK_CD, 1, 3) = '103') or
                (Copy(tsa_POSRK_CD, 1, 3) = '106') or
                (Copy(tsa_POSRK_CD, 1, 3) = '107') or
                (Copy(tsa_POSRK_CD, 1, 3) = '108') or
                (Copy(tsa_POSRK_CD, 1, 3) = '109')) then //*-- 직종이 14,15,16인 전공의는 모두 지급 --*/
            begin
                tss_TRT_ALW := fn_get_sopynmmt('EJ', tsa_POSRK_CD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///1.진료수당
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_TRT_ALW := KRound(Trunc(tss_TRT_ALW * 0.912))
                else
                   tss_TRT_ALW := tss_TRT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
            end;

               //*########-- 지정진료수당 산정(정액분) 1999.08.24--#########*/
            if ((Copy(tsa_JOBTYPE_CD, 1, 2) = '15') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '92')) and
                ((Copy(tsa_POSRK_CD, 1, 2) = '21') or
                (Copy(tsa_POSRK_CD, 1, 2) = '22') or
                (Copy(tsa_POSRK_CD, 1, 2) = '23') or
                (Copy(tsa_POSRK_CD, 1, 2) = '24') or
                (Copy(tsa_POSRK_CD, 1, 2) = '25') or
                (Copy(tsa_POSRK_CD, 1, 2) = '26') or
                (Copy(tsa_POSRK_CD, 1, 2) = '27') or
                (Copy(tsa_POSRK_CD, 1, 2) = '28') or
                (Copy(tsa_POSRK_CD, 1, 2) = '29') or
                (Copy(tsa_POSRK_CD, 1, 2) = '91') or
                (Copy(tsa_POSRK_CD, 1, 2) = '92') or
                (Copy(tsa_POSRK_CD, 1, 3) = '110') or
                (Copy(tsa_POSRK_CD, 1, 3) = '111') or
                (Copy(tsa_POSRK_CD, 1, 3) = '112') or
                (Copy(tsa_POSRK_CD, 1, 3) = '113') or
                (Copy(tsa_POSRK_CD, 1, 3) = '101') or
                (Copy(tsa_POSRK_CD, 1, 3) = '102') or
                (Copy(tsa_POSRK_CD, 1, 3) = '103') or
                (Copy(tsa_POSRK_CD, 1, 3) = '106') or
                (Copy(tsa_POSRK_CD, 1, 3) = '107') or
                (Copy(tsa_POSRK_CD, 1, 3) = '108') or
                (Copy(tsa_POSRK_CD, 1, 3) = '109')) then
                tss_PRTRT_ALW := fn_get_sopynmmt('EN', tsa_POSRK_CD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///2-1.지정진료수당
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_PRTRT_ALW := KRound(Trunc(tss_PRTRT_ALW * 0.912))
                else
                   tss_PRTRT_ALW := tss_PRTRT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end


            if ((Copy(tsa_JOBTYPE_CD, 1, 2) = '14') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '96')) then
                tss_PRTRT_ALW := fn_get_sopynmmt('EN', tsa_POSRK_CD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///2-2.지정진료수당
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_PRTRT_ALW := KRound(Trunc(tss_PRTRT_ALW * 0.912))
                else
                   tss_PRTRT_ALW := tss_PRTRT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end


               //*-- 기술수당 산정 --*/
            if (Length(tsa_TECH_ALWCD) > 0) then
            begin
                if (Copy(tsa_POSRK_CD, 1, 2) = '95') or
                    (Copy(tsa_POSRK_CD, 1, 2) = '96') then
                begin
                    tss_TECH_ALW := fn_get_sopynmmt('SE', tsa_TECH_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///3.기술수당
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_TECH_ALW := KRound(Trunc(tss_TECH_ALW * 0.912))
                else
                   tss_TECH_ALW := tss_TECH_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
                end;
            end;


               //*-- 가계보조수당　산정(20000원) --*/
            if (Copy(tsa_JOBTYPE_CD, 1, 2) = '15') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '96') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '92') then //*-- 1999.07.01에 연수의사('92') 추가  --*/
            begin
                if (Copy(tsa_POSRK_CD, 1, 2) <> '26') and
                    (Copy(tsa_POSRK_CD, 1, 2) <> '27') and
                    (Copy(tsa_POSRK_CD, 1, 2) <> '28') and
                    (Copy(tsa_POSRK_CD, 1, 2) <> '29') then {/* 직급코드 '26','27','28','29' (군위탁)은
                         가계보조수당 미지급직급임 1999.07.01*}
                begin
                    tss_LVSPRT_ALW := fn_get_sopynmmt('EI', '1');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///4.가계보조
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_LVSPRT_ALW := KRound(Trunc(tss_LVSPRT_ALW * 0.912))
                else
                   tss_LVSPRT_ALW := tss_LVSPRT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
                end;
            end;

               //*-- 급식보조비　　산정 --*/
            if (Copy(tsa_JOBTYPE_CD, 1, 2) = '14') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') or //*추가 1999.08.13*/
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '15') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '96') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '46') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '92') then //*연수의사 추가 1999.07.01*/
            begin
                if (Copy(tsa_POSRK_CD, 1, 2) <> '26') and
                    (Copy(tsa_POSRK_CD, 1, 2) <> '27') and
                    (Copy(tsa_POSRK_CD, 1, 2) <> '28') and
                    (Copy(tsa_POSRK_CD, 1, 2) <> '29') then
                begin
                    tss_MEAL_SPRT_M := fn_get_sopynmmt('EM', '1');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///5.급식보조비
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_MEAL_SPRT_M := KRound(Trunc(tss_MEAL_SPRT_M * 0.912))
                else
                   tss_MEAL_SPRT_M := tss_MEAL_SPRT_M  ;
////신규직원 기본급 91.2%반영을 위해-end
                end;
            end;

               //*-- 교통보조비 　산정(군의탁제외) --*/
            if (Copy(tsa_POSRK_CD, 1, 2) <> '26') and
                (Copy(tsa_POSRK_CD, 1, 2) <> '27') and
                (Copy(tsa_POSRK_CD, 1, 2) <> '28') and
                (Copy(tsa_POSRK_CD, 1, 2) <> '29') then
            begin
                tss_TRAF_SPRT_M := fn_get_sopynmmt('SL', '1');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///6.교통보조비
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_TRAF_SPRT_M := KRound(Trunc(tss_TRAF_SPRT_M * 0.912))
                else
                   tss_TRAF_SPRT_M := tss_TRAF_SPRT_M  ;
////신규직원 기본급 91.2%반영을 위해-end
           end;

         //*    가족수당        */

            sBaiuja := 0;
            sBaiuja := sBaiuja + fn_get_baiuja(tsa_ID, PAY_DT);
            if (sBaiuja > 0) then //*배우자이 1이상이면 */
            begin
                tss_FAMLY_ALW := fn_get_pynmmt('EK', '1');
                tss_FAMLY_ALW := (tss_FAMLY_ALW * sBaiuja);
            end;

            sBuyang := 0;
            sBuyang := sBuyang + fn_get_buyang(tsa_ID, PAY_DT);
            if (sBuyang > 0) then //*만 2세에서 6세 사이의 자녀가 1이상이면 */
            begin
                if ((sBaiuja + sBuyang) > 5) then
                    tss_FAMLY_ALW := (tss_FAMLY_ALW * (20000 * (5 - sBuyang)))
                else
                    tss_FAMLY_ALW := tss_FAMLY_ALW + (20000 * sBuyang);
            end;
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///7.가족수당
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_FAMLY_ALW := KRound(Trunc(tss_FAMLY_ALW * 0.912))
                else
                   tss_FAMLY_ALW := tss_FAMLY_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

 
            sBoyoug := 0;
            sBoyoug := sBoyoug + fn_get_sBoyoug(tsa_ID, PAY_DT);
            if (sBoyoug > 0) then //*만 2세에서 6세 사이의 자녀가 1이상이면 */
            begin
                tss_HEALTH_ALW := fn_get_pynmmt('EG', 'M3');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///8.보육수당
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_HEALTH_ALW := KRound(Trunc(tss_HEALTH_ALW * 0.912))
                else
                   tss_HEALTH_ALW := tss_HEALTH_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

                tss_HEALTH_ALW := (tmo_HEALTH_ALW * sBoyoug);
            end;

{

      // 2008년도 임단협에 의한 보육수당 5,000원을 10월 부터 인상 적용키로 한 로직을 타게하기 위함.(2008-11-14 김준열.)
            if PAY_DT >= '20081001' then
            begin
                sBoyoug := 0;
                sBoyoug := sBoyoug + fn_get_sBoyoug(tsa_ID, PAY_DT);
                if (sBoyoug > 0) then //*만 2세에서 6세 사이의 자녀가 1이상이면 */
                begin
      //              tss_HEALTH_ALW := fn_get_pynmmt('EG', 'M3');
                    tss_HEALTH_ALW := 105000;
                    tss_HEALTH_ALW := (tss_HEALTH_ALW * sBoyoug);
                end;
            end;

 }
{
            sNum := 0;
            if (Trim(tsa_SPSE) <> '') then //*배우자이 1이상이면 */
            begin
                sNum := sNum + StrToInt(tsa_SPSE);
                tss_FAMLY_ALW := fn_get_sopynmmt('EK', '1');
                tss_FAMLY_ALW := (tss_FAMLY_ALW * StrToInt(tsa_SPSE));
            end;
            if (tsa_SPRT > 0) then //*부양가족이 1이상이면 */
            begin
                if ((sNum + tsa_SPRT) > 5) then
                    tss_FAMLY_ALW := (tss_FAMLY_ALW * (20000 * (5 - tsa_SPRT)))
                else
                    tss_FAMLY_ALW := tss_FAMLY_ALW + (20000 * tsa_SPRT);
            end;
}
               //*-- 위험수당 산정  전문약사, 약사인턴 45000원 --*/
            tss_DNGR_ALW := fn_get_sopynmmt('SF', '1');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///8.위험수당 산정  전문약사, 약사인턴
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_DNGR_ALW := KRound(Trunc(tss_DNGR_ALW * 0.912))
                else
                   tss_DNGR_ALW := tss_DNGR_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

               //// 전임의 진료 연구비 지급
            if (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') then
            begin
                tss_PROF_RSRCH := RSRCH_ALW_MN; //선택진료연구비..
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///9.전임의 진료 연구비 지급
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_PROF_RSRCH := KRound(Trunc(tss_PROF_RSRCH * 0.912))
                else
                   tss_PROF_RSRCH := tss_PROF_RSRCH  ;
////신규직원 기본급 91.2%반영을 위해-end
                    //tss_RSRCH_ALW := RSRCH_ALW_MN;
            end;

                           //*-- 기타수당1 산정 --*대민업무지원비 변경/
            if (PAY_MM = '10') then // 전임,전공 모두 포함..
                tss_OTH1_ALW := fn_get_sopynmmt('E6', '02');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///10.대민업무지원비 변경/
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_OTH1_ALW := KRound(Trunc(tss_OTH1_ALW * 0.912))
                else
                   tss_OTH1_ALW := tss_OTH1_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

            //tss_OTH2_ALW := tsa_WOBO_MN;

            if (tem_IN_HOSPI_YY = PAY_YYYY) and (tss_OTH2_ALW > 0) and (tss_OTH_D_MN2 = 0) then
            begin
                if (tem_IN_HOSPI_YM = PAY_YM) then
                begin
                    tss_OTH2_ALW := 0;
                    tss_OTH2_ALW := KRound(Trunc(tss_PYMT_BON / 30));
                end
                else
                begin
                    i_OTH2_ALW := 0;
                    i_OTH2_ALW := fn_get_bogun_first(PAY_YYYY); // 전월   기본 + 직책 + 별정 합계
                    tss_OTH2_ALW := 0;
                    tss_OTH2_ALW := i_OTH2_ALW;
                end;
            end;

               //*-- 기타수당 3 산정 --*/
            if (Length(tsa_OTH3_ALWCD) > 0) then
            begin
                tss_OTH3_ALW := fn_get_sopynmmt('E6', tsa_OTH3_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///11.기타수당 3 산정
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_OTH3_ALW := KRound(Trunc(tss_OTH3_ALW * 0.912))
                else
                   tss_OTH3_ALW := tss_OTH3_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

            end;

            if (PAY_MM = '03') or
                (PAY_MM = '05') or
                (PAY_MM = '08') or
                (PAY_MM = '11') then
            begin
                tss_TEEN_FEE := get_SCHFREE('1');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///12.중고교
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_TEEN_FEE := KRound(Trunc(tss_TEEN_FEE * 0.912))
                else
                   tss_TEEN_FEE := tss_TEEN_FEE  ;
////신규직원 기본급 91.2%반영을 위해-end
            end;

               //*    대학학자금        */
            if ((PAY_MM = '03') or
                (PAY_MM = '09')) then

            begin
                tss_UNIV_SPRT := get_SCHFREE('2');
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///13. 대학학자금
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_UNIV_SPRT := KRound(Trunc(tss_UNIV_SPRT * 0.912))
                else
                   tss_UNIV_SPRT := tss_UNIV_SPRT  ;
////신규직원 기본급 91.2%반영을 위해-end
            end;
        end; //* 지급구분이 효도휴가비만 지급('5','6')가 아닌 경우 END */

        //2006-09-08 수정
        if Trim(SP_C_KIND) = '1' then
            tss_SP_C_ALW := fn_get_pynmmt('EG', 'M1'); //*    업무지원비  */
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///14.  업무지원비
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_SP_C_ALW := KRound(Trunc(tss_SP_C_ALW * 0.912))
                else
                   tss_SP_C_ALW := tss_SP_C_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

        if (tsa_JOBTYPE1_CD = '1') or (tsa_JOBTYPE1_CD = '2') then //일반직,전공의
            tss_SP_P_ALW := fn_get_pynmmt('EG', 'M2'); //*    업무연구수당  */
////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
///15. 업무연구수당
                if tsa_NEWSTAFF_YN ='Y' then
                   tss_SP_P_ALW := KRound(Trunc(tss_SP_P_ALW * 0.912))
                else
                   tss_SP_P_ALW := tss_SP_P_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

//        tmo_HEALTH_ALW := fn_get_pynmmt('EG', 'M3'); //*    보육수당  */

          //* 효도휴가비지급 부분  */
        if (Copy(tsa_POSRK_CD, 1, 2) = '26') or
            (Copy(tsa_POSRK_CD, 1, 2) = '27') or
            (Copy(tsa_POSRK_CD, 1, 2) = '28') or
            (Copy(tsa_POSRK_CD, 1, 2) = '29') then //* 군위탁생은 지급 안한다. */
        begin
            tss_TVAC_BON := 0;
        end
        else
        begin
            if (Copy(KITA1, 1, 1) = '3') or
                (Copy(KITA1, 1, 1) = '5') then //* 효도휴가비 구분이 '3'이나 '5'이면 -> 설날지급 */
            begin
                tss_TVAC_BON := fn_get_tvac_bon1();
                //if (Copy(PAY_MM, 1, 2) = '01') or
                //    (Copy(PAY_MM, 1, 2) = '02') then
                //    tss_TVAC_BON := TVAC_BASE_MN; //* 400,000원 지급. 금액변경시 맨위의 define수정  */
            end
            else if (Copy(KITA1, 1, 1) = '4') or
                (Copy(KITA1, 1, 1) = '6') then //* 효도휴가비 구분이 '5'이나 '6'이면 -> 추석지급 */
            begin
                tss_TVAC_BON := fn_get_tvac_bon1();
                //if (Copy(PAY_MM, 1, 2) = '09') or
                //    (Copy(PAY_MM, 1, 2) = '10') then
                //begin
                //    tss_TVAC_BON := Trunc(tss_PYMT_HUND * 0.5); //* 추석지급시 본봉100%의 절반 지급 */
                //end;
            end;
        end;

    end; //* 파견자가 아닌 경우 END*/


     //* 당직비산정 - 파견자이건 아니건 계산한다.*/
//    tss_ONWTCH_MN := get_DANGJIK2();   // 2008-11-06 당직비는 매월 실 급여에서 끌어오기로 하다.(GBMOSALT -> ONWTCH_MN)

{
    if TEXT_RSRCH = '1' then
    begin
        if (tsa_JOBTYPE_CD = '97') then //전임의
            tss_TEXT_RSRCH := TEXT_RSRCH_01 //10만원..
        else if ((tsa_JOBTYPE_CD = '16') and ((tsa_POSRK_CD = '22') or (tsa_POSRK_CD = '23') or (tsa_POSRK_CD = '24'))) then //전공의
            tss_TEXT_RSRCH := TEXT_RSRCH_02
        else if ((tsa_JOBTYPE_CD = '16') and (tsa_POSRK_CD = '25')) then //전공의
            tss_TEXT_RSRCH := TEXT_RSRCH_03;
    end;
}

    if (Copy(KITA1, 1, 1) = '5') or
        (Copy(KITA1, 1, 1) = '6') then //* 효도휴가비만 별도 지급하는 것이면 당직비 계산 생략 */
    begin
      if ((Trim(tsa_WK_SUS_CLS) = '') or ( (Trim(tsa_WK_SUS_CLS) = '1301') and ((tsa_WK_SUS_FDT > PAY_DT) or (tsa_WK_SUS_TDT < PAY_DT))))
       or ((Trim(tsa_WK_SUS_CLS) = '') or ( (Trim(tsa_WK_SUS_CLS) = '1311') and ((tsa_WK_SUS_FDT > PAY_DT) or (tsa_WK_SUS_TDT < PAY_DT)))) then
       begin
        //tss_TVAC_BON := Trunc(tss_PYMT_HUND * 0.5); //* 추석지급시 본봉100%의 절반 지급 */
        tss_TVAC_BON := fn_get_tvac_bon1();
        tss_ONWTCH_MN := 0;
          //* 효도휴가비만 별도지급시는 본봉100%만 남기고 본봉은 0으로 setting한다.  */
        tss_PYMT_BON := 0;
        tss_SP_P_ALW := 0;
       end;

    end;

     //** 기타지급금 **/
    tss_OTHER_PY1 := tsa_OTH_PY1;
    tss_OTHER_PY2 := tsa_OTH_PY2;


     //*    급여총액계산 - 여기서 구해야지 군위탁전공의들의 월별급여가 구해진다.  */
    tss_PY_T_SUM := tss_PYMT_BON + //*본봉             PY01-AMT(02)*/
        tss_DUTY_ALW + //*직책수당         PY01-AMT(03)*/
        tss_JOB_ALW + //*직무수당         PY01-AMT(04)*/
        tss_TRT_ALW + //*진료수당         PY01-AMT(05)*/
        tss_PRTRT_ALW + //*지정진료수당     PY01-AMT(06)*/
        tss_TECH_ALW + //*기술수당         PY01-AMT(07)*/
        tss_MNTR_ALW + //*출납수당         PY01-AMT(08)*/
        tss_SPEC_ALW + //*별정수당         PY01-AMT(09)*/
        tss_AUDT_ALW + //*감사수당         PY01-AMT(10)*/
        tss_SEC_ALW + //*비서수당         PY01-AMT(11)*/
        tss_LDR_ALW + //*반장수당         PY01-AMT(12)*/
        tss_FXMN_ALW + //*정액수당         PY01-AMT(13)*/
        tss_LTERM_ALW + //*장기근속수당     PY01-AMT(14)*/
        tss_LVSPRT_ALW + //*가계보조수당     PY01-AMT(15)*/
        tss_MEAL_SPRT_M + //*급식보조비       PY01-AMT(16)*/
        tss_TRAF_SPRT_M + //*교통보조비       PY01-AMT(17)*/
        tss_FAMLY_ALW + //*가족수당         PY01-AMT(18)*/
        tss_DNGR_ALW + //*위험수당         PY01-AMT(19)*/
        tss_DWOO_ALW + //*대우수당                     */
        tss_OTH1_ALW + //*대민업무지원비        PY01-AMT(20)*/
        tss_OTH2_ALW + //*기타수당2 =>보건수당        PY01-AMT(21)*/
        tss_OTH3_ALW + //*기타수당3        PY01-AMT(22)*/
        tss_OTHER_PY1 + //*기타지급1        PY01-AMT(23)*/
        tss_OTHER_PY2 + //*기타지급2        PY01-AMT(24)*/
        tss_TEEN_FEE + //*중고학자금       PY01-AMT(25)*/
        tss_UNIV_SPRT + //*대학학비보조     PY01-AMT(26)*/
        tss_PRMT_ALW + //*업무보조비       PY01-AMT(27)*/
        tss_HOLI_ALW + //*휴일근무수당     PY01-AMT(28)*/
        tss_OT_ALW + //*시간외수당       PY01-AMT(29)*/
        tss_NGT_ALW + //*야간근무수당     PY01-AMT(30)*/
        tss_NNGT_ALW + //*통상야근수당     PY01-AMT(31)*/
        tss_PTM_PTMPY + //*시간제시간급     PY01-AMT(32)*/
        tss_PTM_OTPY + //*시간제ＯＴ수당   PY01-AMT(33)*/
        tss_BNS + //*상여금        PY01-AMT(34)*/
        tss_SPC_BNS + //*특별상여금    PY01-AMT(35)*/
        tss_PTRAIN_MN + //*체력단련비    PY01-AMT(36)*/
        tss_ATT_ALW + //*정근수당      PY01-AMT(37)*/
        tss_INCNTIV + //*성과급        PY01-AMT(38)*/
        tss_NOREST_ALW + //*연월차수당    PY01-AMT(39)*/
        tss_TVAC_BON + //*명절휴가비       PY01-AMT(81)*/
        tss_RSRCH_ALW + //*연구보조비       PY01-AMT(82)*/
        tss_NT_TEACH_S + //*국고교원보조     PY01-AMT(83)*/
        tss_FX_EDU_S + //*정액교육지원비   PY01-AMT(84)*/
        tss_TEXT_RSRCH + //*교재연구비       PY01-AMT(85)*/
        tss_PROF_RSRCH + //*교수직연구비                 */
        tss_PROF_DENBN + //*교수직치과성과급             */
        tss_TVAC_WKALW + //*명절근무수당                 */
        tss_SP_C_ALW + //*별정직책수당                 */
        tss_SP_P_ALW + //*별정업무보조수당             */
        tss_ONWTCH_MN + //*당직비
        tss_TRA_SPRT_ALW +
        tss_OTH_DR + //*차액보전금 추가  */
        tss_SP_E_ALW - //*별정전문직수당               */
        tss_OTH_D_MN2;


    tss_NORMAL_SAL := tss_PYMT_BON + //* 100%본봉     */
        tss_DUTY_ALW + //* 직책수당     */
        tss_DWOO_ALW + //대우.... 20050914일 추가
        tss_AUDT_ALW + //감사
        tss_TECH_ALW + //* 기술수당     */
        tss_MNTR_ALW + //* 출납수당     */
        tss_SPEC_ALW + //* 별정수당     */
        tss_LTERM_ALW + //* 장기근속수당 */
        tss_LVSPRT_ALW + //* 가계보조수당 */
        tss_MEAL_SPRT_M + //* 급식보조비   */
        tss_TRAF_SPRT_M + //* 교통보조비   */
        tss_PRTRT_ALW + //* 지정진료수당   -- 20050318 추가요청
        tss_PROF_RSRCH + //* 선택 진료 연구비..
        tss_DNGR_ALW; //* 위험수당     */

    if PAY_MM >= '03' then
        tss_NORMAL_SAL := tss_NORMAL_SAL + tss_PROF_RSRCH;

    if PAY_MM >= '09' then
    begin
        tss_NORMAL_SAL := tss_NORMAL_SAL +
            tss_DWOO_ALW + //대우.... 20050914일 추가
            tss_AUDT_ALW; //감사
    end;
end;

{*----------------------------------------------------------------------------*
 *   각종　공제액　계산처리 SECTION                                           *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_gongje();
var
    i_ILGAN: Integer;
begin
    i_ILGAN := 0;

    if (Copy(tsa_WK_PA_CLS, 1, 1) = 'P') and
        ((Copy(BNS_KIND, 1, 1) = '1') or
        (Copy(BNS_KIND, 1, 1) = '3') or
        (Copy(BNS_KIND, 1, 1) = '6')) then
    begin
        tss_NPEN_MONY := 0; //* AMT(56) 국민연금     */
        tss_OTHER_PY1 := 0; //* AMT(23) 기타지급1    */
        tss_TEEN_FEE := 0; //* AMT(25) 중고학자금   */
        tss_UNIV_SPRT := 0; //* AMT(26) 대학학비보조 */
        tss_TEACH_MN := 0; //* AMT(54) 교원공제금   */
        tss_TEACH_LND := 0; //* AMT(55) 교원공제대출 */
        tss_OTH_D_MN1 := 0; //* AMT(70) 기타공제금액1*/
        tss_OTH_D_MN2 := 0; //* AMT(71) 기타공제금액2*/
        tss_DEPOSIT := 0; //* AMT(72) 정산예치금   */
    end
    else
    begin
          //*  재형저축(근로자장기저축)불입액 공제   */
        fn_get_jaejec_jun();

          //*  교원공제              */
        if (tsa_TEACH_NUM > 0) then
        begin
            tss_TEACH_MN := fn_get_teacher();
        end;

          //*  국민연금              */
          //tss_NPEN_MONY := fn_get_jen_gugmin();
        tss_NPEN_MONY := tsa_NPEN_MONY;

          //*  마을금고 대출이자     */
        i_ILGAN := ILGAN;
        tss_VILBNK_RPY := fn_get_mawul(i_ILGAN);

          //* 기타 공제              */
        get_jen_gETC();

          //tss_OTH_D_MN1 := tsa_OTH_D_MN1;  //*      기타공제금액1            AMT(70) 기타공제금액1*/
        //tss_OTH_D_MN2 := get_BOGUNSUDANG('NPEN'); //*    생휴            국민건강보험 정산대체*/
        //tss_OTH_D_MN1 := tsa_OTH_D_MN1; //*      기타공제금액2            AMT(71) 기타공제금액2*/

    end;

end;

{*----------------------------------------------------------------------------*
 *   재형저축공제금액을  계산 ( 저축 master )                                 *
 *----------------------------------------------------------------------------*}

procedure fn_get_jaejec_jun();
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

            sSql := ' SELECT COUNT(*) FROM GBJAEHYT   ' +
                ' WHERE ID = :tsa_ID                ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP3 := Fields[0].AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('재형저축 공제에 등록 체크 ERROR' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;


    if (i_NTMP3 = 0) then
    begin
        tss_JAEH_SVG := 0;
        tss_WKER_SVG := 0;
    end;

    if (i_NTMP3 > 0) then //*재형저축 사항 있는 자 */
    begin
          {****
                  dce_dbgwrite (DCE_LOG_ERROR,"<재형저축 공제에 등록되었다.>. ID = %s , i_NTMP3 = %d \n", tsa_ID.arr, i_NTMP3);

                  exec sql select count(*)
                             into :i_NTMP4
                             from GBJAEHYT
                            where ID = :tsa_ID
                              and nvl(END_CLS,'N') != 'Y'
                              and substr(EDT,1,6) <= :PAY_YM ;

                  /p 위의 SQL문으로 "이번달을 포함한 이전에 종료되는 저축이 하나라도 있는 자"를 구하여 종료구분에 "Y"로 setting p/
                  if ( i_NTMP4 > 0 )
                  begin
                      exec sql update GBJAEHYT
                                  set END_CLS = 'Y'
                                where ID = :tsa_ID
                                  and nvl(END_CLS,'N') != 'Y'
                                  and substr(EDT,1,6) <= :PAY_YM;

                      EXEC SQL COMMIT;

                      dce_dbgwrite (DCE_LOG_ERROR,"<재형저축 종료구분 UPDATE.>. ID = %s \n", tsa_ID.arr );

                  end;
          재형저축관리화면(GB1120T)에서 만기자 정리하는 것으로 변경함. 1999.10.13 권혁준 *********}

                  //* 종료구분에 'Y'로 셋팅되지 않은 자의 재형저축,장기저축을 읽는다. */
        wADOQuery := TADOQuery.Create(Application);
        wADOQuery.Connection := GBDMS.ADOConnection1;
        wRc := begin_work(wADOQuery);

        with wADOQuery do
        begin
            try
                Sql.Clear;

                sSql := 'SELECT  SUM( CASE  SVG_CLS WHEN ''1'' THEN ISNULL(MN_PY_MONY,0)  ' +
                    '                           WHEN ''3'' THEN ISNULL(MN_PY_MONY,0)  ' +
                    '                           ELSE  0  END),            ' +
                    '        SUM( CASE SVG_CLS WHEN ''2'' THEN ISNULL(MN_PY_MONY,0)   ' +
                    '                           ELSE 0 END)            ' +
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
                    ShowMessage('재형저축 공제금액 읽기 ERROR' + #13#10 + '[' + E.Message + ']');
                    Exit;
                end;
            end;
        end;

        tss_JAEH_SVG := i_NTMP1;
        tss_WKER_SVG := i_NTMP2;


          //*★★★ 재형저축 테이블의 연간불입액(불입총액)을 변경시킴. ★★★*/
          //*★★★  - 개시일과 급여지급일 사이의 개월수 * 월불입액을 연간불입액으로 하되,
          //            개시일을 구할 때는 날짜를 해당월의 '01'일로     ★★★*/
        with wADOQuery do
        begin
            try
                Close;

                Sql.Clear;

                sSql := 'UPDATE  GBJAEHYT           ' +
                    ' SET  YR_PY_MONY = DATEDIFF(DAY, CONVERT(DATE,SUBSTRING( PY_SDT,1,6) || ''01'',112),CONVERT(DATE,SUBSTRING(:PAY_DT,1,6) || ''01'',112))            ' +
                    '                          * ( :tss_JAEH_SVG + :tss_WKER_SVG )            ' +
                    'WHERE  ID = :tsa_ID      ' +
                    '  AND  ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''      ';

                Sql.Add(sSql);
                Parameters.ParamByName('PAY_DT').Value := PAY_DT;
                Parameters.ParamByName('tss_JAEH_SVG').Value := tss_JAEH_SVG;
                Parameters.ParamByName('tss_WKER_SVG').Value := tss_WKER_SVG;
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;

                ExecSql;
            except
                on E: Exception do
                begin
                    wRc := rollback_work(wADOQuery);
                    wADOQuery.Destroy;
                    ShowMessage('재형저축 공제금액 UPDATE ERROR' + #13#10 + '[' + E.Message + ']');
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

procedure get_jen_gETC();
begin
     //*  기부금　１％공제 */
    tss_DONAT_MONY := get_gDONAT();

     //* 치과，의과협회비 산정---------*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '15') then //* 본원전공의 - 본원전공의 기타테닛 공제자임*/
    begin
        begin
            tss_OTH_TENNIS := fn_get_sopynmmt('E5', 'H');
        end;
    end;

    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') then //* 치과전공의 -치과전공의 기타테닛 공제자임 */
    begin
        tss_OTH_TENNIS := fn_get_sopynmmt('E5', 'I');
    end;

     //* 주차요금 공제   */
    if (Length(tsa_PARKI_DEDCD) > 0) then
    begin
        tss_PARKI_DED := fn_get_sopynmmt('T2', tsa_PARKI_DEDCD);
    end;

     //* 기타공제 산정   */
    if (Length(tsa_IMMI_DEDCD) > 0) then
    begin
        tss_OTH_DR := fn_get_sopynmmt('E5', tsa_IMMI_DEDCD);
    end;


     //* 전임의　회비　산정  96.05.30 CODE 삭제*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '14') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') or //*추가 1999.08.13*/
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '46') then
        tss_OTH_INLAB := fn_get_sopynmmt('E5', 'C');

     //* 도서잡지대　산정    96.05.30 CODE 삭제*/
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '15') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '92') then //*추가 1999.08.13*/
        tss_BOOK_MAGA := fn_get_sopynmmt('E5', 'G');

end;

{*----------------------------------------------------------------------------*
 *      상여금 계산                                                           *
 *----------------------------------------------------------------------------*}

function fn_calc_jen_bonus(): Integer;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;



     {
     일반상여는  3,6,9,10,12
     정근수당은  1,7
     가계지원비  2,4,5,8,10,11
     }

    if ((PAY_MM = '03') or (PAY_MM = '06') or
        (PAY_MM = '09') or (PAY_MM = '10') or
        (PAY_MM = '12')) then
    begin
        fn_calc_jen_bns_1();
        if (PAY_MM = '10') then fn_calc_jen_bns_3();
    end
    else
        if ((PAY_MM = '02') or (PAY_MM = '04') or
            (PAY_MM = '05') or (PAY_MM = '08') or
            (PAY_MM = '10') or (PAY_MM = '11')) then
        begin
            fn_calc_jen_bns_3();
        end
        else
            if ((PAY_MM = '01') or (PAY_MM = '07')) then
            begin
                fn_calc_jen_bns_6(); //특별상여,정근수당
            end;


     {
         Case ( StrToInt( BNS_KIND ) ) of
             1 : begin   //*  일반상여 처리          */
                   fn_calc_jen_bns_1();
                   if ( PAY_MM = '10') then fn_calc_jen_bns_3();
                 end;
             3 : begin   //*  가계지원비 처리        */ // 2,4,5,8,10,11
                   fn_calc_jen_bns_3();
                 end;
             5 : begin   //*  비정규상여 처리        */
                   fn_calc_jen_bns_5();
                 end;
             6 : begin   //*  정근수당 처리        */     //1,7월 정근수당
                   fn_calc_jen_bns_6();
                 end;
             8 : begin   //*  XXXX수당 처리        */
                   fn_calc_jen_bns_1();
                   fn_calc_jen_bns_3_1();
                 end;
             9 : begin
                     if ( Copy( tsa_POSRK_CD,1,2) = '26') or
                        ( Copy( tsa_POSRK_CD,1,2) = '27') or
                        ( Copy( tsa_POSRK_CD,1,2) = '28') or
                        ( Copy( tsa_POSRK_CD,1,2) = '29') then
                     begin
                         tss_BNS        := 0 ;
                         tss_SPC_BNS    := 0 ;
                         tss_PTRAIN_MN  := 0 ;
                         tss_ATT_ALW    := 0 ;
                         tss_INCNTIV    := 0 ;
                         tss_NOREST_ALW := 0 ;
                     end;
                 end;
             else
               //
          end;
     }
         //* 기타계산처리 */
    fn_calc_jen_kita();
    Result := 0;
end;

{*----------------------------------------------------------------------------*
 *  전공의 일반상여　　계산처리(3,6,9,10,12월）                                  *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_bns_1();
var
    Work_Month, Total_bns, i_base_0, i_base_1, i_base_2: Integer;
    NPY_MON1, NPY_MON2: string;
begin
    i_base_0 := 0; //* i_base_0 -> 급여지급월 금액       */
    i_base_1 := 0; //* i_base_1 -> 급여 지급 전월 금액   */
    i_base_2 := 0; //* i_bsse_2 -> 급여 지급 전전월 금액 */

    if ((PAY_MM = '03') or (PAY_MM = '06') or
        (PAY_MM = '09') or (PAY_MM = '10') or
        (PAY_MM = '12')) then
    begin

        if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
        begin
            i_base_0 := (tss_PYMT_HUND);
            i_base_0 := (i_base_0 + tss_DUTY_ALW); //* 급여지급월 금액  직책  */
        end
        else
        begin
            i_base_0 := (tss_PYMT_BON);
          //20050315 별정은 빼기로 결정이 났당... 딴말하기 없기..
            i_base_0 := (i_base_0 + tss_DUTY_ALW); //* 급여지급월 금액  직책  */
        end;

        NPY_MON1 := Copy(get_BeForeMonth('1'), 1, 6);
        NPY_MON2 := Copy(get_BeForeMonth('2'), 1, 6);

        i_base_1 := fn_get_jen_bns_ago(NPY_MON1); // 전월   기본 + 직책 + 별정 합계
        i_base_2 := fn_get_jen_bns_ago(NPY_MON2); // 전전월 기본 + 직책 + 별정 합계

        Total_bns := i_base_0 + i_base_1 + i_base_2;

          /// (급여지급월 금액 + 직책 + 별정직책)에 연 250% 상여금지급인데 각 월에 50%씩 지급한다.
        tss_BNS := KRound(Trunc(Total_bns / 6));
    end;

end;



{*----------------------------------------------------------------------------*
 *   전공의 2월용 일반상여기초액 구하기                                   *
 *----------------------------------------------------------------------------*}

function fn_calc_feb_ilsan(): Integer;
var
    i_base_0, i_base_1, i_return: Integer;
begin
    i_base_0 := 0; //* i_base_0 -> 급여지급월 금액       */
    i_base_1 := 0; //* i_base_1 -> 급여 지급 전월 금액   */
    i_return := 0; //* 일반상여 전달용 변수 */

    if (Copy(tsa_WK_PA_CLS, 1, 1) = 'P') then
    begin
        i_base_0 := 0;
    end
    else
        if (Copy(tsa_WK_PA_CLS, 1, 1) = 'T') or
            (Trim(tsa_RET_DT) > '') then
        begin
            if (Copy(tsa_RET_DT, 7, 2) > '15') then
            begin
                i_base_0 := (tss_PYMT_BON + tss_DUTY_ALW + tss_JOB_ALW); //* 급여지급월 금액       */
            end
            else
            begin
                i_base_0 := 0;
            end;
        end
        else
            i_base_0 := (tss_PYMT_BON + tss_DUTY_ALW + tss_JOB_ALW); //* 급여지급월 금액       */

    i_return := cut_10(Trunc(tss_PYMT_BON * 0.5));

    Result := i_return;
end;


{*------------------------------------------------------------------------------------------------    *
 *   입사년도와 소급적용년도가 같을 시 당해년도 최초 급여지급시 산정했던 보건수당을 가져오기 위하여   *
 *   당해년도 중에 호봉이 바뀌고 생휴를 안썼을시 기본급을 가져왔다가는 잘못된 값을 산출 함  2007-10-24*
 *------------------------------------------------------------------------------------------------    *}
function fn_get_bogun_first(yyyy: string): Integer;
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

    tem_YY := ''; //* 년월     */

    tem_YY := yyyy;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
               //* 전월 월별급여에서 상여기초금액을 찾는다. */
            sSql := 'SELECT A.OTH2_ALW FROM GBSASOCT A,                 ' +
                '     (SELECT MIN(PY_DT) MIN_PY_DT FROM GBMOSALT        ' +
                '      WHERE   ID      =    :tsa_ID                     ' +
                '        AND PY_DT LIKE :tem_YY ) B                     ' +
                '    WHERE A.PY_DT = B.MIN_PY_DT                        ' +
                '      AND A.PY_DT  LIKE  :tem_YYY                     ' +
                '      AND A.ID      =    :tsa_IDD                     ';

            Sql.Add(sSql);
            Parameters.ParamByName('tem_YY').Value := tem_YY + '%';
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Parameters.ParamByName('tem_YYY').Value := tem_YY + '%';
            Parameters.ParamByName('tsa_IDD').Value := tsa_ID;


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

    i_return := i_NTMP1;
    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   전공의 특정 개월전 상여기초액 구하기                                     *
 *----------------------------------------------------------------------------*}

function fn_get_jen_bns_ago(mon: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;
    i_return := 0; //* 넘겨줄 금액 = 전월 상여기초액 */

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;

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
            if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
            // 산전후 휴가자들은 본봉 100% 를 가져가서 휴가 때문에 상여가 피해를 봐서는 안된댜...2007-10-26 신정선
              Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_HUND ELSE PYMT_HUND END ),  ')
            else
              Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_BON END ),  ');

            Sql.Add('           SUM( DUTY_ALW),                                                 ');
            Sql.Add('           SUM( JOB_ALW)                                                  ');
            Sql.Add('    from   GBSASOCT                                                        ');
            Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
            Sql.Add('     and   ID      =    :tsa_ID                                            ');
            Sql.Add('     and   PYMT_BON > 0                                              ');
            Sql.Add('     and   JOBTYPE1_CD   =    ''2'' ');
            Sql.EndUpdate;
            Parameters.ParamByName('tem_YM').Value := tem_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;

            if Fields[0].AsInteger <= 0 then
            begin
                Sql.Clear;
                Sql.BeginUpdate;
            if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
            // 산전후 휴가자들은 본봉 100% 를 가져가서 휴가 때문에 상여가 피해를 봐서는 안된댜...2007-10-26 신정선
                Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_HUND ELSE PYMT_HUND END ),  ')
            else
                Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_BON END ),  ');

                Sql.Add('           SUM( DUTY_ALW)                                                 ');
                Sql.Add('    from   GBMOSALT                                                        ');
                Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
                Sql.Add('     and   ID      in   (:tsa_ID, :tsa_OLD_ID )                           ');

                Sql.Add('     and   PYMT_BON > 0                                              ');
                Sql.Add('     and   PY_CD   =    ''1'' ');
                Sql.Add('     and   JOBTYPE1_CD   =    ''2'' ');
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


function fn_get_jen_bns_ago22(mon: string): Integer;
var
    wADOQuery: TADOQuery;
    sSql: string;
    wRc, i_return: Integer;
begin
    Result := 0;
    i_return := 0; //* 넘겨줄 금액 = 전월 상여기초액 */

    i_NTMP1 := 0;
    i_NTMP2 := 0;
    i_NTMP3 := 0;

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
            Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_HUND END ),  ');
            Sql.Add('           SUM( DUTY_ALW),                                                 ');
            Sql.Add('           SUM( JOB_ALW)                                                  ');
            Sql.Add('    from   GBSASOCT                                                        ');
            Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
            Sql.Add('     and   ID      =    :tsa_ID                                            ');
            Sql.EndUpdate;
            Parameters.ParamByName('tem_YM').Value := tem_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;
            Open;
            i_NTMP1 := Fields[0].AsInteger;
            if Fields[0].AsInteger <= 0 then
            begin
                Sql.Clear;
                Sql.BeginUpdate;
                Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_HUND END ),  ');
                Sql.Add('           SUM( DUTY_ALW)                                                 ');
                Sql.Add('    from   GBMOSALT                                                        ');
                Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
                Sql.Add('     and   ID      in   (:tsa_ID, :tsa_OLD_ID )                           ');
                Sql.Add('     and   PY_CD   =    ''1'' ');
                Sql.EndUpdate;
                Parameters.ParamByName('tem_YM').Value := tem_YM;
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                Parameters.ParamByName('tsa_OLD_ID').Value := tsa_OLD_ID;
                Open;

                if RecordCount > 0 then
                begin
                    Sql.Clear;
                    Sql.BeginUpdate;
                    Sql.Add('  SELECT  ');
                    Sql.Add('          POSRK_CD                 POSRK_CD   ,       /*      직급코드                */ ');
                    Sql.Add('          RTRIM(LTRIM(WK_PA_CLS))  WK_PA_CLS  ,       /*      근태파견구분            */ ');
                    Sql.Add('          WK_PA_FDT                WK_PA_FDT  ,       /*      근태파견시작일자        */ ');
                    Sql.Add('          WK_PA_TDT                WK_PA_TDT          /*      근태파견종료일자        */ ');
                    Sql.Add('         FROM GBMOSALT ');
                    Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
                    Sql.Add('     and   ID      in   (:tsa_ID, :tsa_OLD_ID )                           ');
                    Sql.Add('     and   PY_CD   =    ''1'' ');
                    Sql.EndUpdate;
                    Parameters.ParamByName('tem_YM').Value := tem_YM;
                    Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                    Parameters.ParamByName('tsa_OLD_ID').Value := tsa_OLD_ID;
                    Open;
                    tsa_POSRK_CD2 := FieldByName('POSRK_CD').AsString; //*      직급코드                */
                    tsa_WK_PA_CLS2 := FieldByName('WK_PA_CLS').AsString; //*      직급코드                */
                    tsa_WK_PA_FDT2 := FieldByName('WK_PA_FDT').AsString; //*      직급코드                */
                    tsa_WK_PA_TDT2 := FieldByName('WK_PA_TDT').AsString; //*      직급코드                */

                    i_NTMP1 := fn_get_jen_bonbong2;
                end;
            end;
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
 *   가계지원비　계산처리(2,4,5,8,11월)                                         *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_bns_3();
begin
    if (Copy(tsa_WK_PA_CLS, 1, 1) <> 'P') then //* 파견자가 아닌 경우 BEGIN */
    begin
        if ((PAY_MM = '02') or (PAY_MM = '04') or
            (PAY_MM = '05') or (PAY_MM = '08') or
            (PAY_MM = '10') or (PAY_MM = '11')) then
        begin
            if (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or //전공
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or
                (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') then // 전임
            begin
                if (PAY_MM = '02') then
                begin
                    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') then
                        tss_PTRAIN_MN := Trunc(tss_PYMT_BON * 0.5); //* 2월 전임의에 50% 지급...
                end
                else if (PAY_MM = '04') then
                begin
                    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') then
                    begin
                        tss_PTRAIN_MN := KRound(Trunc(tss_PYMT_BON * 0.5)); //* 4월 전임의에 50% 지급...
                        if ((Copy(tem_IN_HOSPI_MM, 1, 2) = '03') and (tem_IN_HOSPI_YY = PAY_YYYY)) then
                            tss_PTRAIN_MN := Trunc(tss_PTRAIN_MN / 3) * 2;
                    end
                end
                else if (PAY_MM = '05') then // 전임,전공 모두 포함..
                begin
                    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or
                        (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') then
                    begin
                        tss_PTRAIN_MN := Trunc(tss_PYMT_BON * 0.5); //* 4월 전임의에 50% 지급...
                        if ((Copy(tem_IN_HOSPI_MM, 1, 2) = '05') and (tem_IN_HOSPI_YY = PAY_YYYY)) then
                            tss_PTRAIN_MN := Trunc(tss_PTRAIN_MN / 3);
                    end
                end
                else if (PAY_MM = '08') then // 전임,전공 모두 포함..
                begin
                    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') then
                        tss_PTRAIN_MN := tss_PYMT_BON //* 8월 전공의에 100% 지급...
                    else if (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') then
                        tss_PTRAIN_MN := Trunc(tss_PYMT_BON * 0.5); //* 8월 전임의에 50% 지급...

                end
                else if (PAY_MM = '10') then // 전임,전공 모두 포함..
                begin
                    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') then
                        tss_PTRAIN_MN := Trunc(tss_PYMT_BON * 0.5); //* 10월 전공의에 50% 지급...
                        if ((Copy(tem_IN_HOSPI_MM, 1, 2) = '09') and (tem_IN_HOSPI_YY = PAY_YYYY)) then
                         tss_PTRAIN_MN := Trunc(tss_PTRAIN_MN / 3) * 2;

                end
                else if (PAY_MM = '11') then // 전임,전공 모두 포함..
                begin
                    tss_PTRAIN_MN := Trunc(tss_PYMT_BON * 0.5) //* 11월 전임,전공,에 50% 지급...
                end
                else
                    tss_PTRAIN_MN := 0;
            end;
        end;
    end; //* 파견자가 아닌 경우 END */

     //if (Trim(tsa_RET_DT) > '') then
     //begin
     //     if (tsa_RET_DT < PAY_DT) then //* 급여월 이전 퇴직자는 0원 */
     //     begin
     //          tss_PTRAIN_MN := 0;
     //     end;
     //end;
    tss_PTRAIN_MN := KRound(tss_PTRAIN_MN);
end;


{*----------------------------------------------------------------------------*
 *   4490-BONUS3-STN                                         *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_bns_3_1();
begin
    if (Copy(tsa_JOBTYPE_CD, 1, 2) = '14') or
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') or //*추가 1999.08.17*/
        (Copy(tsa_JOBTYPE_CD, 1, 2) = '46') then
    begin
        if (Copy(PAY_MM, 1, 2) = '02') then
            tss_PTRAIN_MN := cut_10(Trunc(tss_PYMT_HUND / 2) + 5);
    end;
end;


{*----------------------------------------------------------------------------*
 *     비정규상여금(기본급여의　지급율분）                                    *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_bns_5();
begin
     {*************
         if ( strncmp( tsa_WK_PA_CLS.arr, "P", 1 ) == 0 &&
              strncmp( BNS_KIND.arr, "5", 1 ) == 0 )
         begin
            printf( "\n, 파견자임" );
     *********     continue;    *********
         end
         else /p비정규상여 지급대상p/
         begin
             if ( SPC_RATE.len > 0 )
             begin
                 tss_INCNTIV = ( tss_PYMT_HUND * atoi( SPC_RATE.arr ) ) ;
                 tss_INCNTIV = cut_1000( tss_INCNTIV );
             end;    임시로 막음 1999.08.13*******}

     //printf("\n 비정규상여 ID = %s ", tsa_ID.arr );

    if (Copy(tsa_WK_PA_CLS, 1, 1) <> 'P') then //* 파견자가 아닌 경우 BEGIN */
    begin
        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '14') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') or //*추가 1999.08.13*/
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '46') then
        begin
            tss_INCNTIV := Trunc(tss_PYMT_BON / 2);

            if (Copy(PAY_MM, 1, 2) = '05') then
            begin
                if (Copy(tsa_IN_HOSPI_DT, 1, 6) = Copy(PAY_YM, 1, 6)) then
                begin
                    tss_INCNTIV := Trunc(tss_INCNTIV / 3);
                end;
            end;
            tss_INCNTIV := cut_10(tss_INCNTIV + 5);
        end;

        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '15') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '92') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '96') then
        begin
               //**            if ( strncmp( PAY_MM.arr, "08", 2 ) == 0 ) **/
            if (Copy(PAY_MM, 1, 2) = '11') then
            begin
                tss_INCNTIV := Trunc(tss_PYMT_BON / 2);
                    //**                tss_PTRAIN_MN = ( tss_PYMT_HUND / 2 ) ;**/
                    {*                tss_INCNTIV   = cut_10( tss_INCNTIV   + 5 );
                                    tss_PTRAIN_MN = cut_10( tss_PTRAIN_MN + 5 ); *}
            end;
        end;

    end; //* 파견자가 아닌 경우 END */

    if (Trim(tsa_RET_DT) > '') then
    begin
        if (tsa_RET_DT < PAY_DT) then //* 급여월 이전 퇴직자는 0원 */
        begin
            tss_INCNTIV := 0;
        end;
    end;

end;


{*----------------------------------------------------------------------------*
 *     정근수당　　계산처리                                                   *
 *    １년이상근무자＝１００％                                                *
 *    ３개월－１년　＝５０％                                                  *
 *    ３개월미만　　＝지급안함                                                *
 *----------------------------------------------------------------------------*}
 // 20040830 -- 정근수당은 무조건 본봉의 50%로 계산하는 걸로 합의 필 했음

procedure fn_calc_jen_bns_6();
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0; //* 근속개월수 산정용  */

    i_NTMP1 := fn_calc_work_mon(); //* 근속개월 산정용 함수로 */

    if (Copy(tsa_WK_PA_CLS, 1, 1) = 'P') and
        (Copy(BNS_KIND, 1, 1) = '6') then
    begin
          //printf( "\n, 파견자, BNS_KIND가 '6'임" );
          //*************       continue;*****************/
    end
    else
    begin
          //전임의
        if ((Copy(tsa_JOBTYPE_CD, 1, 2) = '14') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '97') or //*추가 1999.08.13*/
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '46')) and
            (Copy(PAY_MM, 1, 2) = '07') then
        begin
               //* 입사한지 1년이 지났으면 */
            if (i_NTMP1 > 12) then
            begin
                tss_SPC_BNS := tss_PYMT_BON + tss_JOB_ALW;
            end
            else if (i_NTMP1 > 3) then
            begin
                tss_SPC_BNS := Trunc((tss_PYMT_BON + tss_JOB_ALW) * 0.5);
            end
            else
            begin
                tss_SPC_BNS := 0;
            end;

            tss_SPC_BNS := cut_10(tss_SPC_BNS + 5);
        end;


          //전공의 정근수당 1,7월
        if ((Copy(tsa_JOBTYPE_CD, 1, 2) = '14') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '16') or //*추가 1999.08.13*/
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '95') or //*추가 1999.08.13*/ //전공의 파견..
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '46')) and
            ((Copy(PAY_MM, 1, 2) = '01') or (Copy(PAY_MM, 1, 2) = '07')) then
        begin
               //tss_ATT_ALW := 0 ;
            tss_ATT_ALW := cut_10(Trunc(tss_PYMT_BON * 0.5) + 5);
        end;
    end;
end;


{*----------------------------------------------------------------------------*
 * 기타 계산처리                                                              *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_kita();
var
    wk_day, tot_day: Integer;
    prate: Real;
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
            tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * 0.9) + 5); //*02*/
            tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * 0.9) + 5); //*03*/
            tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * 0.9) + 5); //*04*/
            tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * 0.9) + 5); //*05*/
            tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * 0.9) + 5); //*06*/
            tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * 0.9) + 5); //*07*/
            tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * 0.9) + 5); //*08*/
            tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * 0.9) + 5); //*09*/
          //  tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * 0.9) + 5); //**/
            tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * 0.9) + 5); //**/
            tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * 0.9) + 5); //*10*/
            tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * 0.9) + 5); //*11*/
         //tss_LDR_ALW    := cut_10( Trunc( tss_LDR_ALW    * 0.9 ) + 5  ); //*12*/
            tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * 0.9) + 5); //*13*/
            tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * 0.9) + 5); //*14*/
            tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * 0.9) + 5); //*15*/

            tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * 0.9) + 5); //*18*/
            tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * 0.9) + 5); //*19*/
            tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * 0.9) + 5); //*20*/
            tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * 0.9) + 5); //*21*/
            tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * 0.9) + 5); //*22*/
            tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * 0.9) + 5); //*23*/
            tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * 0.9) + 5); //*24*/

            tss_BNS := cut_10(Trunc(tss_BNS * 0.9) + 5); //*34*/
            tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * 0.9) + 5); //*35*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * 0.9) + 5); //*36*/
            tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * 0.9) + 5); //*37*/
            tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * 0.9) + 5); //*38*/

            tss_PRMT_ALW := 0; //*업무보조비    */
            tss_SP_P_ALW := 0; //*별정업무보조비*/
            tss_PTM_OTPY := 0; //*시간제ＯＴ수당*/
            tss_NOREST_ALW := 0; //*연월차수당    */
        end;
    end;

   {*--------------------------------------------------------------------*
   *   업무상병가처리(휴직) 질병휴직(1302),결핵휴직(1309)
   *  １．기본급,상여급,특수급여만 80% 지급..(복리후생비 지급 안함)      *
   *  ２．이외　ＺＥＲＯ．                                               *
   *---------------------------------------------------------------------*}
    if (Trim(tsa_WK_SIC_CLS) = '1302') or
        (Trim(tsa_WK_SIC_CLS) = '1309') then
    begin
        tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * 0.8) + 5); //*02*/
        tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * 0.8) + 5); //*04*/
        tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * 0.8) + 5); //*05*/
        tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * 0.8) + 5); //*06*/
        tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * 0.8) + 5); //*07*/
        tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * 0.8) + 5); //*08*/
        tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * 0.8) + 5); //*09*/
       // tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * 0.8) + 5); //**/
        tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * 0.8) + 5); //**/
        tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * 0.8) + 5); //*10*/
        tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * 0.8) + 5); //*11*/
      //tss_LDR_ALW    := cut_10( Trunc( tss_LDR_ALW    * 0.8 ) + 5  ); //*12*/
        tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * 0.8) + 5); //*13*/
        tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * 0.8) + 5); //*14*/
        tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * 0.8) + 5); //*15*/

        tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * 0.8) + 5); //*18*/
        tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * 0.8) + 5); //*19*/
        tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * 0.8) + 5); //*20*/
        tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * 0.8) + 5); //*21*/
        tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * 0.8) + 5); //*22*/
        tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * 0.8) + 5); //*23*/
        tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * 0.8) + 5); //*24*/

        tss_BNS := cut_10(Trunc(tss_BNS * 0.8) + 5); //*34*/
        tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * 0.8) + 5); //*35*/
        tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * 0.8) + 5); //*36*/
        tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * 0.8) + 5); //*37*/
        tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * 0.8) + 5); //*38*/

        tss_MEAL_SPRT_M := 0; //*급식보조비    */
        tss_TRAF_SPRT_M := 0; //*교통보조비    */
        tss_PTRAIN_MN := 0; //*체력단련비    */
        tss_TVAC_BON := 0; //*효도휴가    */
        tss_OTH1_ALW := 0; // 대민지원  //
        tss_TEEN_FEE := 0; //*중고학자금
        tss_UNIV_SPRT := 0; //*대학학비보조

    end;
   {*---------------------------------------------------------------------*
   *     공상휴직(1310)                                                  *
   *   　１．기본급,상여금,윽수급여 전액 지급
   *   　２．복리후생비 전액 지급
   *   　３．교통보조금 미지급
   *---------------------------------------------------------------------*}
    if (Trim(tsa_WK_SUS_CLS) = '1310') then //*공상휴직.*/
    begin
        tss_TRAF_SPRT_M := 0; //*교통보조비    */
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
                tss_PYMT_BON := 0; //*02*/
                tss_DUTY_ALW := 0; //*03*/
                tss_JOB_ALW := 0; //*04*/
                tss_TRT_ALW := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
                tss_SP_C_ALW := 0; //**/
//              Modify 2006.12.07 업무지원비 350,000원 일할계산 항목이 아니다.(산전후 휴가자에 대해서)
                tss_SP_E_ALW := 0; //**/
                tss_AUDT_ALW := 0; //*10*/
                tss_SEC_ALW := 0; //*11*/
                tss_FXMN_ALW := 0; //*13*/
                tss_LTERM_ALW := 0; //*14*/
                tss_LVSPRT_ALW := 0; //*15*/

                tss_FAMLY_ALW := 0; //*18*/
                tss_DNGR_ALW := 0; //*19*/
                tss_DWOO_ALW := 0; //*20*/
                tss_OTH2_ALW := 0; //*21*/
                tss_OTH3_ALW := 0; //*22*/
                tss_OTHER_PY1 := 0; //*23*/
                tss_OTHER_PY2 := 0; //*24*/
                tss_SP_P_ALW := 0;                

                tss_INCNTIV := 0; //*38*/

                tss_MEAL_SPRT_M := 0; //*급식보조비    */
                tss_TRAF_SPRT_M := 0; //*교통보조비    */
                tss_TEEN_FEE := 0; //*중고학자금
                tss_UNIV_SPRT := 0; //*대학학비보조
            end
            else if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := 30;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);
             //*직무수당             */
                    tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5);
             //*진료수당             */
                    tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                    tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5);
             //*기술수당             */
                    tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5);
             //*출납수당             */
                    tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                    tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                    tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                    tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                    tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5);
             //*감사수당             */
                    tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5);
             //*정액수당             */
                    tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                    tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                    tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                    tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                    tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                    tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5);
             //*위험수당             */
                    tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                    tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                    tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                    tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                    tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                    tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                    tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                    tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5);
             //*시간외수당           */
                    tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                    tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                    tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                    tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5);
             //*시간제ＯＴ수당       */
             //tss_BNS := cut_10(Trunc(tss_PYMT_BON / 6) + 5); //*상여금               */
             //tss_BNS          := cut_10( Trunc( tss_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5);
             //*성과급               */
             //tss_NOREST_ALW := cut_10(Trunc(tss_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                    tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
            end;
        end
        else
        begin
        //if tsa_WK_OTH1_TDT < PAY_DT then Exit;
         //wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT,7,2));
         // 급여지급일자가 종료일자 보다 크고 지급월 이전일경우만 지급을 한다.  2006-04-11
         //if (tsa_WK_OTH1_TDT > PAY_DT) and (StrToInt(Copy(tsa_WK_OTH1_TDT,1,6)) <= StrToInt(Copy(PAY_DT,1,6))) then
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                wk_day := 30 - StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                tot_day := 30;
                prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
             //*본봉                 */
                tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
             //*직책수당             */
                tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);
             //*직무수당             */
                tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5);
             //*진료수당             */
                tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5);
             //*기술수당             */
                tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5);
             //*출납수당             */
                tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5);
             //*감사수당             */
                tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5);
             //*정액수당             */
                tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5);
             //*위험수당             */
                tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5);
             //*시간외수당           */
                tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5);
             //*시간제ＯＴ수당       */
             //tss_BNS := cut_10(Trunc(tss_PYMT_BON / 6) + 5); //*상여금               */
             //tss_BNS          := cut_10( Trunc( tss_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5);
             //*성과급               */
             //tss_NOREST_ALW := cut_10(Trunc(tss_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
            end
            else
            if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := 30;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);
             //*직무수당             */
                    tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5);
             //*진료수당             */
                    tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                    tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5);
             //*기술수당             */
                    tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5);
             //*출납수당             */
                    tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5);
             //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
//                    tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                    tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                    tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                    tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5);
             //*감사수당             */
                    tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5);
             //*정액수당             */
                    tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                    tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                    tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                    tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                    tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                    tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5);
             //*위험수당             */
                    tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                    tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                    tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                    tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                    tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                    tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                    tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                    tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5);
             //*시간외수당           */
                    tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                    tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                    tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                    tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5);
             //*시간제ＯＴ수당       */
             //tss_BNS := cut_10(Trunc(tss_PYMT_BON / 6) + 5); //*상여금               */
             //tss_BNS          := cut_10( Trunc( tss_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5);
             //*성과급               */
             //tss_NOREST_ALW := cut_10(Trunc(tss_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                    tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
            end;

            if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                tss_PYMT_BON := 0; //*02*/
                tss_DUTY_ALW := 0; //*03*/
                tss_JOB_ALW := 0; //*04*/
                tss_TRT_ALW := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
//                tss_SP_C_ALW := 0; //**/
//              Modify 2006.12.07 업무지원비 350,000원 일할계산 항목이 아니다.(산전후 휴가자에 대해서)
                tss_SP_E_ALW := 0; //**/
                tss_AUDT_ALW := 0; //*10*/
                tss_SEC_ALW := 0; //*11*/
                tss_FXMN_ALW := 0; //*13*/
                tss_LTERM_ALW := 0; //*14*/
                tss_LVSPRT_ALW := 0; //*15*/

                tss_FAMLY_ALW := 0; //*18*/
                tss_DNGR_ALW := 0; //*19*/
                tss_DWOO_ALW := 0; //*20*/
                tss_OTH2_ALW := 0; //*21*/
                tss_OTH3_ALW := 0; //*22*/
                tss_OTHER_PY1 := 0; //*23*/
                tss_OTHER_PY2 := 0; //*24*/
                tss_SP_P_ALW := 0;

                tss_INCNTIV := 0; //*38*/

                tss_MEAL_SPRT_M := 0; //*급식보조비    */
                tss_TRAF_SPRT_M := 0; //*교통보조비    */
                tss_TEEN_FEE := 0; //*중고학자금
                tss_UNIV_SPRT := 0; //*대학학비보조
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
                tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
             //*본봉                 */
                tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
             //*직책수당             */
                tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);
             //*직무수당             */
                tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5);
             //*진료수당             */
                tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5);
             //*지정진료수당         */
                tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5);
             //*기술수당             */
                tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5);
             //*출납수당             */
                tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5);
             //*별정수당             */
                tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
             //*별정(직책    )수당   */
                tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5);
             //*별정(업무보조)수당   */
                tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5);
             //*별정(전문직  )수당   */
                tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5);
             //*감사수당             */
                tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5);
             //*비서수당             */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5);
             //*정액수당             */
                tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5);
             //*장기근속수당         */
                tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5);
             //*가계보조수당         */
                tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5);
             //*급식보조비           */
                tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5);
             //*교통보조비           */
                tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
             //*가족수당             */
                tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5);
             //*위험수당             */
                tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5);
             //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5);
             //*기타수당3            */
                tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5);
             //*기타지급1            */
                tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5);
             //*기타지급2            */
                tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5);
             //*중고학자금           */
                tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5);
             //*대학학비보조         */
                tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5);
             //*업무보조비           */
                tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5);
             //*휴일근무수당         */
                tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5);
             //*시간외수당           */
                tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5);
             //*야간근무수당         */
                tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5);
             //*통상야근수당         */
                tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5);
             //*시간제시간급         */
                tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5);
             //*시간제ＯＴ수당       */
             //tss_BNS := cut_10(Trunc(tss_PYMT_BON / 6) + 5); //*상여금               */
             //tss_BNS          := cut_10( Trunc( tss_BNS         * prate ) + 5 ) ;  //*상여금               */
             //tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5);
             //*특별상여금           */
             //tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5);
             //*가계지원비           */
             //tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5);
             //*정근수당             */
             //tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5);
             //*성과급               */
             //tss_NOREST_ALW := cut_10(Trunc(tss_NOREST_ALW * prate) + 5);
             //*연월차수당           */
                tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
            end;
        end;
*}
    end;
   {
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
                tss_PYMT_BON := 0; //*02*/
                tss_DUTY_ALW := 0; //*03*/
                tss_JOB_ALW := 0; //*04*/
                tss_TRT_ALW := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
                tss_SP_C_ALW := 0; //**/
                tss_SP_E_ALW := 0; //**/
                tss_AUDT_ALW := 0; //*10*/
                tss_SEC_ALW := 0; //*11*/
                tss_FXMN_ALW := 0; //*13*/
                tss_LTERM_ALW := 0; //*14*/
                tss_LVSPRT_ALW := 0; //*15*/

                tss_FAMLY_ALW := 0; //*18*/
                tss_DNGR_ALW := 0; //*19*/
                tss_DWOO_ALW := 0; //*20*/
                tss_OTH2_ALW := 0; //*21*/
                tss_OTH3_ALW := 0; //*22*/
                tss_OTHER_PY1 := 0; //*23*/
                tss_OTHER_PY2 := 0; //*24*/

                tss_INCNTIV := 0; //*38*/

                tss_MEAL_SPRT_M := 0; //*급식보조비    */
                tss_TRAF_SPRT_M := 0; //*교통보조비    */
                tss_TEEN_FEE := 0; //*중고학자금
                tss_UNIV_SPRT := 0; //*대학학비보조
            end;
        end
        else
        begin
        //if tsa_WK_OTH1_TDT < PAY_DT then Exit;
         //wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT,7,2));
         // 급여지급일자가 종료일자 보다 크고 지급월 이전일경우만 지급을 한다.  2006-04-11
         //if (tsa_WK_OTH1_TDT > PAY_DT) and (StrToInt(Copy(tsa_WK_OTH1_TDT,1,6)) <= StrToInt(Copy(PAY_DT,1,6))) then
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                wk_day := 30 - StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                tot_day := 30;
                prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5); //*본봉                 */
                tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5); //*직책수당             */
                tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*직무수당             */
                tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*진료수당             */
                tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*지정진료수당         */
                tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*기술수당             */
                tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*출납수당             */
                tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*별정수당             */
                tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //*별정(직책    )수당   */
                tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*별정(업무보조)수당   */
                tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
                tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*감사수당             */
                tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*비서수당             */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*정액수당             */
                tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*장기근속수당         */
                tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*가계보조수당         */
                tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비           */
                tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비           */
                tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*가족수당             */
                tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*위험수당             */
                tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*기타수당3            */
                tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*기타지급1            */
                tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*기타지급2            */
                tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*중고학자금           */
                tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*대학학비보조         */
                tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5); //*업무보조비           */
                tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5); //*휴일근무수당         */
                tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5); //*시간외수당           */
                tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5); //*야간근무수당         */
                tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5); //*통상야근수당         */
                tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5); //*시간제시간급         */
                tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5); //*연월차수당           */
                tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5); //*명절근무수당         */
            end
            else
                if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
                begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := 30;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5); //*본봉                 */
                    tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5); //*직책수당             */
                    tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*직무수당             */
                    tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*진료수당             */
                    tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*지정진료수당         */
                    tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*기술수당             */
                    tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*출납수당             */
                    tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*별정수당             */
                    tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //*별정(직책    )수당   */
                    tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*별정(업무보조)수당   */
                    tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
                    tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*감사수당             */
                    tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*비서수당             */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                    tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*정액수당             */
                    tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*장기근속수당         */
                    tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*가계보조수당         */
                    tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비           */
                    tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비           */
                    tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*가족수당             */
                    tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*위험수당             */
                    tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
             //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5);
             //*기타수당2 =>보건수당            */
                    tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*기타수당3            */
                    tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*기타지급1            */
                    tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*기타지급2            */
                    tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*중고학자금           */
                    tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*대학학비보조         */
                    tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5); //*업무보조비           */
                    tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5); //*휴일근무수당         */
                    tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5); //*시간외수당           */
                    tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5); //*야간근무수당         */
                    tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5); //*통상야근수당         */
                    tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5); //*시간제시간급         */
                    tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5); //*연월차수당           */
                    tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
                end;
        end;
    end;
    }

   {*---------------------------------------------------------------------*
   *     산전후휴가(0214)
   *   　１．기본급,상여금,윽수급여 전액 지급
   *   　２．복리후생비 전액 지급
   *   　３．교통보조금 미지급
   *---------------------------------------------------------------------*}
   {
    if (Trim(tsa_WK_OTH1) = '0214') or (Trim(tsa_WK_OTH1) = '0241') then //*산전휴직.*/
    begin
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
                tss_PYMT_BON := 0; //*02*/
                tss_DUTY_ALW := 0; //*03*/
                tss_JOB_ALW := 0; //*04*/
                tss_TRT_ALW := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
                tss_SP_C_ALW := 0; //**/
                tss_SP_E_ALW := 0; //**/
                tss_AUDT_ALW := 0; //*10*/
                tss_SEC_ALW := 0; //*11*/
                tss_FXMN_ALW := 0; //*13*/
                tss_LTERM_ALW := 0; //*14*/
                tss_LVSPRT_ALW := 0; //*15*/

                tss_FAMLY_ALW := 0; //*18*/
                tss_DNGR_ALW := 0; //*19*/
                tss_DWOO_ALW := 0; //*20*/
                tss_OTH2_ALW := 0; //*21*/
                tss_OTH3_ALW := 0; //*22*/
                tss_OTHER_PY1 := 0; //*23*/
                tss_OTHER_PY2 := 0; //*24*/

                tss_INCNTIV := 0; //*38*/

                tss_MEAL_SPRT_M := 0; //*급식보조비    */
                tss_TRAF_SPRT_M := 0; //*교통보조비    */
                tss_TEEN_FEE := 0; //*중고학자금
                tss_UNIV_SPRT := 0; //*대학학비보조
            end;
        end
        else
        begin
            if Trim(tsa_WK_OTH1_TDT) = '' then Exit;

          // 급여지급일자가 종료일자 보다 크고 지급월 이전일경우만 지급을 한다.  2006-04-11
            if (tsa_WK_OTH1_TDT < PAY_DT) and (StrToInt(Copy(tsa_WK_OTH1_TDT, 1, 6)) <= StrToInt(Copy(PAY_DT, 1, 6))) then
            begin
                wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
               //wk_day := day_between(Copy(PAY_DT, 1, 6) + '30', tsa_WK_OTH1_TDT);
               //* 일한일수 =  급여월 1 일 -  퇴직일 */
                tot_day := 30;
                prate := (wk_day / tot_day);

               //* 2번 방부터 26번 방까지 일할계산 */
                tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
               //*본봉                 */
                tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
               //*직책수당             */
                tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);
               //*직무수당             */
                tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5);
               //*진료수당             */
                tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5);
               //*지정진료수당         */
                tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5);
               //*기술수당             */
                tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5);
               //*출납수당             */
                tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5);
               //*별정수당             */
                tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
               //*별정(직책    )수당   */
                tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5);
               //*별정(업무보조)수당   */
                tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5);
               //*별정(전문직  )수당   */
                tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5);
               //*감사수당             */
                tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5);
               //*비서수당             */
             //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
                tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5);
               //*정액수당             */
                tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5);
               //*장기근속수당         */
                tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5);
               //*가계보조수당         */
                tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5);
               //*급식보조비           */
                tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5);
               //*교통보조비           */
                tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
               //*가족수당             */
                tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5);
               //*위험수당             */
                tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5);
               //*대우수당             */
             //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
               //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5);
               //*기타수당2 =>보건수당            */
                tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5);
               //*기타수당3            */
                tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5);
               //*기타지급1            */
                tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5);
               //*기타지급2            */
                tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5);
               //*중고학자금           */
                tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5);
               //*대학학비보조         */
                tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5);
               //*업무보조비           */
                tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5);
               //*휴일근무수당         */
                tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5);
               //*시간외수당           */
                tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5);
               //*야간근무수당         */
                tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5);
               //*통상야근수당         */
                tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5);
               //*시간제시간급         */
                tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5);
               //*시간제ＯＴ수당       */
                tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5);
               //*성과급               */
               //tss_NOREST_ALW := cut_10(Trunc(tss_NOREST_ALW * prate) + 5);
               //*연월차수당           */
                tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
               //*명절근무수당         */
            end;
        end;
    end;
}
end;


{*----------------------------------------------------------------------------*
 *   인사발령（파견，휴직，정직）에　따른　일할계산 - 전공의                  *
 *   2 : 급여월 발령자는 일할계산처리(F)                                      *
 *   3 : 급여월에 종료되는 자 일할계산처리(T)                                 *
 *----------------------------------------------------------------------------*}

procedure fn_calc_jen_ilhal2();
var
    tdt: string; //* 발령종료일 저장용 변수 */
    tot_day, wk_day: Integer;
    prate: Real;
begin
    tot_day := 0; wk_day := 0;

     //* 급여월 총 일수 */
    tot_day := 30;

    if (Trim(tsa_RET_DT) = '') then //* 퇴직자는 아님 */
    begin
        if (i_pay_condition = 2) then //* 인사발령에 따른 일할계산 - 급여월 발령자는 일할계산처리(F) */
        begin
               //dce_dbgwrite (DCE_LOG_ERROR,"<인사발령 일할계산자이다(%d)>  tsa_ID = %s \n",
               //                                            i_pay_condition,tsa_ID.arr );
            if (Length(tsa_WK_SUS_CLS) > 0) then //* 휴직구분에 값이 있으면 */
                wk_day := day_between(FPAY_DT, tsa_WK_SUS_FDT)
            else if (Length(tsa_WK_SSP_CLS) > 0) then //* 정직구분에 값이 있으면 */
                wk_day := day_between(FPAY_DT, tsa_WK_SSP_FDT)
            else if (Length(tsa_WK_PA_CLS) > 0) then //* 파견구분에 값이 있으면 */
                wk_day := day_between(FPAY_DT, tsa_WK_PA_FDT);
            prate := (wk_day / tot_day);

        end
        else //* 인사발령에 따른 일할계산 - 급여월에 종료되는 자 일할계산처리(T) */
        begin
            tdt := '';
            if (Length(tsa_WK_SUS_CLS) > 0) then //* 휴직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SUS_TDT, 7, 2)
            else if (Length(tsa_WK_SSP_CLS) > 0) then //* 정직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SSP_TDT, 7, 2)
            else if (Length(tsa_WK_PA_CLS) > 0) then //* 파견구분에 값이 있으면 */
                tdt := Copy(tsa_WK_PA_TDT, 7, 2);

            wk_day := 30 - StrToInt(tdt);

            prate := (wk_day / tot_day); //* 지급율 = 일한일수 / 급여월 총 일 */
        end;

          //* 2번 방부터 39번 방까지 일할계산 */
        tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5); //*본봉           2     */
        tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5); //*직책수당       3     */
        tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*직무수당       4     */
        tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*진료수당       5     */
        tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
        tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*기술수당       7     */
        tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*출납수당       8     */
        tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*별정수당       9     */
        //tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //*별정(직책    )수당            */
        tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*별정(업무보조)수당            */
        tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //*별정(전문직  )수당            */
        tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*감사수당       10    */
        tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*비서수당       11    */
        tss_LDR_ALW := cut_10(Trunc(tss_LDR_ALW * prate) + 5); //*반장수당       12    */
        tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*정액수당       13    */
        tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
        tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
        tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
        tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
        tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*가족수당       18    */
        tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*위험수당       19    */
        tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*대우수당             */
        tss_OTH1_ALW := cut_10(Trunc(tss_OTH1_ALW * prate) + 5); //*기타수당1      20    */
        tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5); //*기타수당2      21    */
        tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*기타수당3      22    */
        tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
        tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
        tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*중고학자금     25    */
        tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
        tss_PRMT_ALW := cut_10(Trunc(tss_PRMT_ALW * prate) + 5); //*업무보조비     27    */
        tss_HOLI_ALW := cut_10(Trunc(tss_HOLI_ALW * prate) + 5); //*휴일근무수당   28    */
        tss_OT_ALW := cut_10(Trunc(tss_OT_ALW * prate) + 5); //*시간외수당     29    */
        tss_NGT_ALW := cut_10(Trunc(tss_NGT_ALW * prate) + 5); //*야간근무수당   30    */
        tss_NNGT_ALW := cut_10(Trunc(tss_NNGT_ALW * prate) + 5); //*통상야근수당   31    */
        tss_PTM_PTMPY := cut_10(Trunc(tss_PTM_PTMPY * prate) + 5); //*시간제시간급   32    */
        tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5); //*시간제시간급   32 - 명절근무수당   */
        tss_PTM_OTPY := cut_10(Trunc(tss_PTM_OTPY * prate) + 5); //*시간제OT수당   33    */
        tss_BNS := cut_10(Trunc(tss_BNS * prate) + 5); //*상여금         34    */
        tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5); //*특별상여금     35    */
        tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*체력단련비     36    */
        tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5); //*정근수당       37    */
        tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5); //*성과급         38    */
        tss_NOREST_ALW := cut_10(Trunc(tss_NOREST_ALW * prate) + 5); //*연월차수당     39    */

    end
    else //* 이번달 퇴직자 이면 <퇴직자　일할계산> */
    begin //기냥 무조건 일할로 계산한다..20050823 신샘 확인...
          //if (day_between(tsa_RET_DT, tsa_IN_HOSPI_DT) < 365) then //* 입사한지１년미만자 　일할계산   */
          //begin
        if (Copy(PAY_DT, 1, 8) > Copy(tsa_RET_DT, 1, 8)) then //* 급여지급일이전　퇴직　일할계산 */
        begin
            wk_day := day_between(FPAY_DT, tsa_RET_DT); //* 일한일수 =  급여월 1 일 -  퇴직일 */
            prate := (wk_day / tot_day);
               //* 2번 방부터 26번 방까지 일할계산 */
            tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5); //*본봉           2     */
            tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5); //*직책수당       3     */
            tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*직무수당       4     */
            tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*진료수당       5     */
            tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
            tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*기술수당       7     */
            tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*출납수당       8     */
            tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*별정수당       9     */
            //tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //*별정(직책    )수당           */
            tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*별정(업무보조)수당           */
            tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //*별정(전문직  )수당           */
            tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*감사수당       10    */
            tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*비서수당       11    */
            tss_LDR_ALW := cut_10(Trunc(tss_LDR_ALW * prate) + 5); //*반장수당       12    */
            tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*정액수당       13    */
            tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
            tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
            tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
            tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*가족수당       18    */
            tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*위험수당       19    */
            tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*대우수당             */
            tss_OTH1_ALW := cut_10(Trunc(tss_OTH1_ALW * prate) + 5); //*기타수당1      20    */
            tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5); //*기타수당2      21    */
            tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*기타수당3      22    */
            tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
            tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
            tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*중고학자금     25    */
            tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*대학학비보조   26    */
            tss_PROF_RSRCH := cut_10(Trunc(tss_PROF_RSRCH * prate) + 5); //*대학학비보조   26    */
               //end;
          //end
          //else //* １년이상　정상처리(식대，교통　일할처리) */
          //begin //* 일한일수 =  급여월 1 일 -  퇴직일 */
               //wk_day := day_between(FPAY_DT, tsa_RET_DT);
               //prate := (wk_day / tot_day);
               //* 16번 방부터 17번 방까지 일할계산 */
               //tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
               //tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
        end;
    end;
end;


{*----------------------------------------------------------------------------*
 *   고용보험료  계산 - 휴가비만 별도 지급시                                  *
 *----------------------------------------------------------------------------*}

procedure fn_get_empinsu4480();
var
    i_return: Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;
    tss_PY_T_SUM := 0;

     //*----<급여총액>---효도휴가비별도지급시*/
    tss_PY_T_SUM := (tss_TVAC_BON); //*명절휴가비      AMT(81)     */


    i_NTMP2 := (tss_FAMLY_ALW + //* 가족수당       PY01-AMT(18)  */
        tss_TEEN_FEE + //* 중고학자금     PY01-AMT(25)  */
        tss_UNIV_SPRT + //* 대학학비보조   PY01-AMT(26)  */
        tss_PTM_PTMPY + //* 시간제시간급?  PY01-AMT(32)  */
        tss_TVAC_WKALW + //* 명절근무수당  PY01-AMT(32)  */
        tss_OTH_D_MN2 + //생휴   20041115  신정선 확인 딴말하믄 죽음이다.
        tss_INCNTIV); //* 성과급         PY01-AMT(38)  */

    if (Copy(tsa_POSRK_CD, 1, 2) = '26') or
        (Copy(tsa_POSRK_CD, 1, 2) = '27') or
        (Copy(tsa_POSRK_CD, 1, 2) = '28') or
        (Copy(tsa_POSRK_CD, 1, 2) = '29') then
    begin
        i_return := 0;
    end
    else
    begin
        i_NTMP1 := tss_PY_T_SUM - i_NTMP2; //* 급여총액  PY01-AMT(77) - 비산정 금액*/
        i_NTMP1 := Trunc(i_NTMP1 * 0.0045);
          //i_NTMP1   :=   Trunc(i_NTMP1 * 0.005) ;
        i_return := cut_10(i_NTMP1);
          //i_return     :=   cut_10 ( i_NTMP1 + 5 );
    end;
    tss_EMP_INS := i_return;
    tss_D_MONY_SUM := tss_EMP_INS;
    tss_NETINCOM := tss_PY_T_SUM - tss_D_MONY_SUM;

end;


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
     //* 지급월이 1월이면 */
     //* 지급월이 2월이면 */
    if (Copy(PAY_MM, 1, 2) = '01') or (Copy(PAY_MM, 1, 2) = '02') then
    begin
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981104') then
            i_return := tmo_TVAC_BON;

      //* 당월　3일　이후　입사자　ZERO */
        if (tem_IN_HOSPI_YM = PAY_YM) then
         //* 입사년월이 급여지급월과 같을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 입사일자가 3일 이후인 경우*/
                i_return := 0
            else
                i_return := Trunc(tmo_TVAC_BON / 3);
        end
         //* 전월　3일　이후　입사자　3분의 1 */
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then //* 전월 입사자     */
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 3일 이후 입사자 */
                i_return := Trunc(tmo_TVAC_BON / 3)
            else
                i_return := Trunc((tmo_TVAC_BON / 3) * 2);
        end
         //* 전전월　3일　이후　입사자　3분의 2 */
        else if (tem_IN_HOSPI_YM > PAY_YM_2) then //* 전전월 입사자   */
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 3일 이후 입사자 */
                i_return := Trunc((tmo_TVAC_BON / 3) * 2);
        end
        else
            i_return := tmo_TVAC_BON;
    end



{ ////2009.12월까지 사용본 const를 변수로 사용할 수없어서
     //* 지급월이 1월이면 */
     //* 지급월이 2월이면 */
    if (Copy(PAY_MM, 1, 2) = '01') or (Copy(PAY_MM, 1, 2) = '02') then
    begin
        if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981104') then
            i_return := TVAC_BASE_MN;

      //* 당월　3일　이후　입사자　ZERO */
        if (tem_IN_HOSPI_YM = PAY_YM) then
         //* 입사년월이 급여지급월과 같을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 입사일자가 3일 이후인 경우*/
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
        end
        else
            i_return := TVAC_BASE_MN;
    end
////2009.12월까지 사용본 const를 변수로 사용할 수없어서}
{
    if (Copy(PAY_MM, 1, 2) = '01') then
    begin
        //if (Copy(tsa_IN_HOSPI_DT, 1, 8) < '19981104') then
        i_return := TVAC_BASE_MN;

          //* 당월　3일　이후　입사자　ZERO */
        if (tem_IN_HOSPI_YM = PAY_YM) then //* 입사년월이 급여지급월과 같을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 입사일자가 3일 이후인 경우*/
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
}
          // 지급월이 9월이면 */
    else if (Copy(PAY_MM, 1, 2) = '09') then
    begin
        tss_TVAC_BON := Trunc(tss_PYMT_HUND * 0.5);
        if (tem_IN_HOSPI_YM = PAY_YM) then //*지급월(9월)에 입사했을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 입사일자가 3일기준 1999.09.14 변경 */
                i_return := 0
            else
                i_return := Trunc(tss_TVAC_BON / 3);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then //*지급월 한달 전에 입사했을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 입사일자가 3일기준 1999.09.14 변경 */
                i_return := Trunc(tss_TVAC_BON / 3)
            else
                i_return := Trunc((tss_TVAC_BON / 3) * 2);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_2) then //*지급월 두달 전에 입사했을 때*/
        begin
            if (tem_IN_HOSPI_DD > '03') then //* 입사일자가 3일기준 1999.09.14 변경 */
                i_return := Trunc((tss_TVAC_BON / 3) * 2)
            else
                i_return := (tss_TVAC_BON);
        end
        else //*-------------------------------------------------------*그 이전에 입사했을 때*/
        begin
            i_return := (tss_TVAC_BON);
        end;
    end
          //* 지급월이 10월이면 */
    else if (Copy(PAY_MM, 1, 2) = '10') then
    begin
        tss_TVAC_BON := Trunc(tss_PYMT_HUND * 0.5);
        if (tem_IN_HOSPI_YM = PAY_YM) then
        begin
            if (tem_IN_HOSPI_DD > '03') then
                i_return := 0
            else
                i_return := Trunc(tss_TVAC_BON / 3);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_1) then
        begin
            if (tem_IN_HOSPI_DD > '03') then
                i_return := Trunc(tss_TVAC_BON / 3)
            else
                i_return := Trunc((tss_TVAC_BON / 3) * 2);
        end
        else if (tem_IN_HOSPI_YM = PAY_YM_2) then
        begin
            if (tem_IN_HOSPI_DD > '03') then
                i_return := Trunc((tss_TVAC_BON / 3) * 2)
            else
                i_return := (tss_TVAC_BON);
        end
        else
        begin
            i_return := (tss_TVAC_BON);
        end;
    end
    else
        i_return := 0;

     (*
          if (Copy(tsa_JOBTYPE_CD, 1, 2) = '02') or
               (Copy(tsa_JOBTYPE_CD, 1, 2) = '03') or
               (Copy(tsa_JOBTYPE_CD, 1, 2) = '04') then
          begin
               i_return := Trunc(tss_PYMT_HUND * 0.5);
          end;
     *)

    if (Trim(tsa_RET_DT) > '') then //* 퇴직일자가 있고 */
    begin
        if (Copy(tsa_RET_DT, 1, 8) < '19990918') then
        begin
            i_return := 0;
        end;
    end;

    i_return := cut_10(i_return + 5);

    Result := i_return;
end;



procedure fn_calc_kita();
begin

   {*--------------------------------------------------------------------*
   * 감봉，대기자　급여처리                                              *
   *  １．고정급여，상여금，특별상여금，체력단련비 장기근속수당　９０％．*
   *　２．특근수당，복리후생적급여（급식，교통，학자금）１００％　　　   *
   *---------------------------------------------------------------------*}
    if (Trim(tsa_WK_PA_CLS) <> '') then
    begin
        if (Trim(tsa_WK_PA_FDT) < PAY_DT) and (Trim(tsa_WK_PA_TDT) > PAY_DT) then
        begin
                tss_PYMT_BON  := 0;  //*본봉             PY01-AMT(02)*/
                tss_DUTY_ALW  := 0;  //*직책수당         PY01-AMT(03)*/
                tss_JOB_ALW  := 0;  //*직무수당         PY01-AMT(04)*/
                tss_TRT_ALW  := 0;  //*진료수당         PY01-AMT(05)*/
                tss_PRTRT_ALW  := 0;  //*지정진료수당     PY01-AMT(06)*/
                tss_TECH_ALW  := 0;  //*기술수당         PY01-AMT(07)*/
                tss_MNTR_ALW  := 0;  //*출납수당         PY01-AMT(08)*/
                tss_SPEC_ALW  := 0;  //*별정수당         PY01-AMT(09)*/
                tss_AUDT_ALW  := 0;  //*감사수당         PY01-AMT(10)*/
                tss_SEC_ALW  := 0;  //*비서수당         PY01-AMT(11)*/
                tss_LDR_ALW  := 0;  //*봉급조정수당         PY01-AMT(12)*/
                tss_FXMN_ALW  := 0;  //*정액수당         PY01-AMT(13)*/
                tss_LTERM_ALW  := 0;  //*장기근속수당     PY01-AMT(14)*/
                tss_LVSPRT_ALW  := 0;  //*가계보조수당     PY01-AMT(15)*/
                tss_MEAL_SPRT_M  := 0;  //*급식보조비       PY01-AMT(16)*/
                tss_TRAF_SPRT_M  := 0;  //*교통보조비       PY01-AMT(17)*/
                tss_FAMLY_ALW  := 0;  //*가족수당         PY01-AMT(18)*/
                tss_DNGR_ALW  := 0;  //*위험수당         PY01-AMT(19)*/
                tss_DWOO_ALW  := 0;  //*대우수당                     */
                tss_OTH1_ALW  := 0;  //*대민업무지원비        PY01-AMT(20)*/
                tss_OTH2_ALW  := 0;  //*기타수당2 =>보건수당        PY01-AMT(21)*/
                tss_OTH3_ALW  := 0;  //*기타수당3        PY01-AMT(22)*/
                tss_OTHER_PY1  := 0;  //*기타지급1        PY01-AMT(23)*/
                tss_OTHER_PY2  := 0;  //*기타지급2        PY01-AMT(24)*/
                tss_TEEN_FEE  := 0;  //*중고학자금       PY01-AMT(25)*/
                tss_UNIV_SPRT  := 0;  //*대학학비보조     PY01-AMT(26)*/
                tss_PRMT_ALW  := 0;  //*업무보조비       PY01-AMT(27)*/
                //tss_HOLI_ALW  := 0;  //*휴일근무수당     PY01-AMT(28)*/
                //tss_OT_ALW  := 0;  //*시간외수당       PY01-AMT(29)*/
                //tss_NGT_ALW  := 0;  //*야간근무수당     PY01-AMT(30)*/
                //tss_NNGT_ALW  := 0;  //*통상야근수당     PY01-AMT(31)*/
                //tss_PTM_PTMPY  := 0;  //*시간제시간급     PY01-AMT(32)*/
                //tss_PTM_OTPY  := 0;  //*시간제ＯＴ수당   PY01-AMT(33)*/
                //tss_BNS  := 0;  //*상여금        PY01-AMT(34)*/
                tss_SPC_BNS  := 0;  //*특별상여금    PY01-AMT(35)*/
                tss_PTRAIN_MN  := 0;  //*체력단련비    PY01-AMT(36)*/
                tss_ATT_ALW  := 0;  //*정근수당      PY01-AMT(37)*/
                tss_INCNTIV  := 0;  //*성과급        PY01-AMT(38)*/
                tss_NOREST_ALW  := 0;  //*연월차수당    PY01-AMT(39)*/
                tss_TVAC_BON  := 0;  //*명절휴가비       PY01-AMT(81)*/
                tss_RSRCH_ALW  := 0;  //*연구보조비       PY01-AMT(82)*/
                tss_NT_TEACH_S  := 0;  //*국고교원보조     PY01-AMT(83)*/
                tss_FX_EDU_S  := 0;  //*정액교육지원비   PY01-AMT(84)*/
                tss_TEXT_RSRCH  := 0;  //*교재연구비       PY01-AMT(85)*/
                tss_PROF_RSRCH  := 0;  //*교수직연구비                 */
                tss_PROF_DENBN  := 0;  //*교수직치과성과급             */
                tss_TVAC_WKALW  := 0;  //*명절근무수당                 */
                tss_SP_C_ALW  := 0;  //*별정직책수당                 */
                tss_SP_P_ALW  := 0;  //*별정업무보조수당             */
                tss_TRA_SPRT_ALW := 0;
                tss_HEALTH_ALW := 0;
                tss_OTH_DR  := 0;  //*차액보전금 추가  */
                tss_SP_E_ALW := 0; //*별정전문직수당               */
                tss_OTH_D_MN2 := 0;
        end;
    end;
end;



end.
{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   전공의  급여계산   ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}

