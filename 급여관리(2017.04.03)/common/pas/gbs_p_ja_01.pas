unit gbs_p_ja_01;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

//const TVAC_BASE_MN = 500000; //* 효도휴가비의 기준금액 = 500,000원  10만원 인상분 반영 - 2006-09-20  */
const TVAC_BASE_MN = 650000; //* 효도휴가비의 기준금액 = 500,000원  15만원 인상분 반영 - 2008-11-06  */
const IYUL = 10; //* 마을금고 대출금의 상환시 이자 => 10% */
const ILGAN = 16; //* 마을금고 대출금 산정용 상수 => 급여지급일 전일 */

var
    mListBox: TListBox;
    Check_UnFree: Integer; //노조공제여부...

const
   NOR_WORKING_TIME   = 8;
   NOR_WORKING_DAYS   = 30;
//   WORKINGTIMEMONTH   = 209;
   WORKINGTIMEMONTH   = 184;
   MAX_FAMILY         = 5;


function gbs_calc01_proc_ja(var oerrmsg: string;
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
function fn_get_BONBONG_ja(): Integer;
function fn_get_tvac_bon(): Integer;
function fn_get_tvac_bon1_ja(): Integer;
function fn_get_stvac_bon1_ja(): Integer;

function fn_get_holi_alw_ja(): Integer;
function fn_get_ot_alw_ja(): Integer;

function fn_get_absent(): Integer;
function fn_get_bogun_first(yyyy: string): Integer;
function fn_get_bns_ago(mon: string): Integer;

function fn_get_ilhal_ja(aDays: Integer): Integer;      // 일할 본봉계산
function fn_get_ilhal_su_duty(aDays: Integer): Integer;               // 결근자 수당 계산
function fn_get_ilhal_su_family(aDays: Integer): Integer;               // 결근자 수당 계산
function fn_get_ilhal_su_oth5(aDays: Integer): Integer;               // 결근자 수당 계산
function fn_get_ilhal_su_bns(aDays: Integer): Integer;


function  fn_get_norsal(): Integer;      // 연봉테이블 조회
function  fn_get_family(): Integer;      // 가족수당

procedure get_guntae_ja();               // 근태와 관련된 수당들
procedure fn_calc_gongje_ja();           // 공제사항 계산

procedure calc_pay_in_all_ja();

procedure calc_except_WorkDays();

procedure calc_retro_days();

procedure calc_d_lazy_days();

procedure get_sagyi();

procedure fn_calc_kita_ja();             // 감봉，대기자　급여처리

procedure fn_calc_kita();

procedure fn_calc_ilhal1_ja();           // 1개월 미만 입사자 일할계산
procedure fn_calc_ilhal3_ja();           // 퇴직자 처리 일할계산

function  fn_calc_bonus_ja(): Integer;   // 상여금 계산

procedure ListBoxAddString(nValue: string);
procedure Proce_calc_kita_ja();

function  fn_InternYn(): String;

implementation

uses comfunc, pay, DateUtils, GBSASOCT,
     //급여 헤더파일
    GBNPENCT, GBCARECT, GBJAEHYT, GBPYNMMT, GBSALBCT, GBSPALHT, GBTAXRAT, GBMAWULT, GBMOSALT,
     //안사 헤더파일
    GAAPOINT;

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 일반직 급여계산
 *----------------------------------------------------------------------------*}

function gbs_calc01_proc_ja(
    var oerrmsg: string;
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
    i_CALC_CNT := 0; //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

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

        if clear_exist_total_sasodata() = 0 then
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
            Sql.Add('   SELECT  /*+ rule */   ');
            Sql.Add('          A.ID                     ID         ,       /*P     개인번호                */ ');
            Sql.Add('          A.JOBTYPE_CD             JOBTYPE_CD ,       /*      직종코드                */ ');
            Sql.Add('          A.NM                     NM         ,       /*      성명                    */ ');
            Sql.Add('          A.SSN                    SSN        ,       /*      주민등록번호            */ ');
            Sql.Add('          A.JOBTYPE1_CD            JOBTYPE1_CD,       /*      직종구분                */ ');
            Sql.Add('          A.POSRK_CD               POSRK_CD   ,       /*      직급코드                */ ');
            Sql.Add('          A.NEW_PYSTEP               NEW_PYSTEP ,       /*      최신호봉                */ ');
            Sql.Add('          A.OLD_PYSTEP               OLD_PYSTEP ,       /*      구호봉                  */ ');
            Sql.Add('          A.CU_DUTY_CD               CU_DUTY_CD ,       /*      현재직책코드            */ ');
            Sql.Add('          A.COST_UNT_CD            COST_UNT_CD,       /*      책임회계단위코드        */ ');
            Sql.Add('          A.PYSTEP_DT                PYSTEP_DT  ,       /*      현호봉승급기준일자      */ ');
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
            Sql.Add('          BBNS_ALW                 BBNS_ALW   ,       /*      상여수당                */ ');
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
            Sql.Add('          OT_HOL_TM                OT_HOL_TM  ,       /*      특근휴근일수            */ ');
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
            Sql.Add('          UNPAY_DAYS               UNPAY_DAYS ,       /*      기타지급2               */ ');
            Sql.Add('          RETRO_DAYS               RETRO_DAYS ,       /*      기타지급2               */ ');
            Sql.Add('          D_LAZY_DAYS              D_LAZY_DAYS ,       /*      기타지급2               */ ');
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
            Sql.Add('          LTERM_ALW                LTERM_ALW  ,                                          ');
            Sql.Add('          FAMLY_ALW                FAMLY_ALW  ,       /*      가족수당                */ ');
            Sql.Add('          HEALTH_ALW               HEALTH_ALW ,       /*      보육수당                */ ');
            Sql.Add('          AUDT_ALW                 AUDT_ALW   ,       /*      감사수당                */ ');
            Sql.Add('          ONWTCH_MN                ONWTCH_MN  ,       /*      당직비                  */ ');
            Sql.Add('          JD_ALW                   JD_ALW     ,       /*      전담수당                */ ');
            Sql.Add('          JD_ALWCD                 JD_ALWCD   ,       /*      전담수당코드            */ ');

            Sql.Add('          RET_DTE                  RET_DT                                                ');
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

            tsa_ID          := FieldByName('ID').AsString;          //*P     개인번호                */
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
            tsa_WK_ABS_CLS  := FieldByName('WK_ABS_CLS').AsString;  //*      근태예비                */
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
            tsa_OT_HOL_TM   := FieldByName('OT_HOL_TM').AsInteger;  //*      특근휴근일수            */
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
            tsa_UNPAY_DAYS  := FieldByName('UNPAY_DAYS').AsInteger; //*      결근일수                */
            tsa_RETRO_DAYS  := FieldByName('RETRO_DAYS').AsInteger; //*      결근일수                */
            tsa_D_LAZY_DAYS := FieldByName('D_LAZY_DAYS').AsInteger; //*      결근일수                */
            tsa_OTH_PY1     := FieldByName('OTH_PY1').AsInteger;    //*      기타지급1               */
            tsa_OTH_PY2     := FieldByName('OTH_PY2').AsInteger;    //*      기타지급2               */
            tsa_TEEN_FEE    := FieldByName('TEEN_FEE').AsInteger;   //*      중고학자금              */
            //tsa_TEACH_NO := FieldByName('TEACH_NO').AsString; //*      교원공제번호            */
            tsa_TEACH_NUM   := FieldByName('TEACH_NUM').AsInteger;  //*      교원공제구좌수          */
            tsa_TEACH_MN    := FieldByName('TEACH_MN').AsInteger;   //*      교원공제금              */
            tsa_TEACH_LND   := FieldByName('TEACH_LND').AsInteger;  //*      교원공제대출금          */
            tsa_NPEN_MONY   := FieldByName('NPEN_MONY').AsInteger;  //*      국민연금                */
            tsa_NPEN_GRCD   := FieldByName('NPEN_GRCD').AsString;   //*      국민연금등급코드        */
            tsa_NPEN_DCSN   := FieldByName('NPEN_DCSN').AsInteger;  //*      국민연금결정액          */
            tsa_OTH_D_MN1   := FieldByName('OTH_D_MN1').AsInteger;  //*      기타공제금액1           */
            tss_OTH_D_MN2   := FieldByName('OTH_D_MN2').AsInteger;  //*      기타공제금액2           */
            tsa_DEPOSIT     := FieldByName('DEPOSIT').AsInteger;    //*      정산예치금              */
            tsa_CAREINS_NO  := FieldByName('CAREINS_NO').AsString;  //*      의료보험증번호          */
            tsa_PY_BNK_CD1  := FieldByName('PY_BNK_CD1').AsString;  //*      지급은행코드1           */
            tsa_PY_BOOK_1   := FieldByName('PY_BOOK_1').AsString;   //*      급여이체통장번호1       */
            tsa_PY_BNK_CD2  := FieldByName('PY_BNK_CD2').AsString;  //*      지급은행코드2           */
            tsa_PY_BOOK_2   := FieldByName('PY_BOOK_2').AsString;   //*      급여이체통장번호2       */
            tsa_B_RATE      := FieldByName('B_RATE').AsFloat;       //*      상여지급율              */
            tsa_RET_DT      := FieldByName('RET_DT').AsString;      //*      퇴직일자                */
            //tss_LTERM_ALW := FieldByName('LTERM_ALW').AsInteger;  //*      퇴직일자                */
            tss_OTH2_ALW    := FieldByName('OTH2_ALW').AsInteger;   //*      퇴직일자                */
            tss_FAMLY_ALW   := FieldByName('FAMLY_ALW').AsInteger;  //*      가족수당                */
            tss_HEALTH_ALW  := FieldByName('HEALTH_ALW').AsInteger; //*      보육수당                */
            tss_AUDT_ALW    := FieldByName('AUDT_ALW').AsInteger;   //*      감사수당                */
            // 2008년도 소급 (2008.1월 김병갑, 임대섭 감사수당 환수분 수작업 때문에 정상 급여 내역에서 불러오는것으로 처리...)
            tss_ONWTCH_MN   := FieldByName('ONWTCH_MN').AsInteger;  //*      당직비                */
            // 2008년도 소급 (방사선과 박남순, 정우성, 김종환, 민윤경 당직비 강제 조정 수작업 때문에 정상 급여 내역에서 불러오는것으로 처리...)
            tss_JD_ALW      := FieldByName('JD_ALW').AsInteger;     //*      전담수당                */
            tsa_JD_ALWCD    := FieldByName('JD_ALWCD').AsString;    //*      전담수당코드                */



               //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
            if (i_CALC_CNT > 0) then //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
            begin
                clear_exist_personal_sasodata();
            end;

           if (KITA1 = '1') or ((KITA1 <> '1') and (KITA2 = '2')) then
           begin
              calc_pay_in_all_ja();   //* 급여 지급항목 계산               */
              fn_calc_gongje_ja();    //  기부금 및 결근사항 반영, 감봉대상자 , 1개월 미만자
              Proce_calc_kita_ja();   //  보험료 적용
           end;

           if KITA1 = '2' then
              fn_calc_bonus_ja();   // 상여금 계산

           if KITA1 = '3' then
              tss_STVAC_BON := fn_get_stvac_bon1_ja(); // 여름 휴가비

           if KITA1 = '4' then
              tss_TVAC_BON := fn_get_tvac_bon1_ja();   // 명절 휴가비



           //*    급여총액계산  */
           tss_PY_T_SUM := tss_PYMT_BON      + //*본봉                  PY01-AMT(02)*/
                           tss_DUTY_ALW      + //*직책수당              PY01-AMT(03)*/
                           tss_FAMLY_ALW     + //*가족수당              PY01-AMT(18)*/
                           tss_OTH5_ALW      + // 장애인진료수당
                           tss_BNS_ALW       + // 상여수당
                           tss_TEEN_FEE      + //*중고학자금            PY01-AMT(25)*/
                           tss_UNIV_SPRT     + //*대학학비보조          PY01-AMT(26)*/
                           tss_HOLI_ALW      + //*휴일근무수당          PY01-AMT(28)*/
                           tss_OT_ALW        + //*시간외수당            PY01-AMT(29)*/
                           tss_PTM_PTMPY     + //*시간제시간급          PY01-AMT(32)*/
                           tss_PTM_OTPY      + //*시간제ＯＴ수당        PY01-AMT(33)*/
                           tss_BNS           + //*상여금                PY01-AMT(34)*/
                           tss_NOREST_ALW    + //*연월차수당            PY01-AMT(39)*/
                           tss_TVAC_BON      + //*명절휴가비            PY01-AMT(81)*/
                           tss_STVAC_BON     ; //*여름휴가비            PY01-AMT(81)*/

            if (update_gbsasoct_n() <> SUCCESS) then //*계산내역 저장. 실패값은 + 시킨다.*/
            begin
                Inc(fail_cnt);
                mListBox.Refresh;
            end;
            mListBox.Refresh;
            Next;
        end; //* end of while- 모든 해당직원의 급여를 계산한다. */
    end;
    wADOQuery.Destroy;

    Result := fail_cnt;
end;



procedure Proce_calc_kita_ja();
begin
    tss_SPARE_1    := tsa_SPARE_1;          // 장기요양보험
    tss_SPARE_2    := tsa_SPARE_2;          // 의료보험
    tss_NPEN_MONY  := tsa_NPEN_MONY;        // 국민연금
    tss_EMP_INS    := fn_get_emp_ja_s();      // 고용보험료
end;

{*----------------------------------------------------------------------------*
 *    일반직       월급여 계산                                        *
 *----------------------------------------------------------------------------*}

procedure calc_pay_in_all_ja();
var
    sNum: Integer;
    sBaiuja, sBuyang, sBoyoug : Integer;
    sGString: string;
    i_OTH2_ALW: Integer;  // 보건수당 변수(입사년도가 급여계산년도와 같을 시 최초 급여일에 발생한 보건수당을 가져오기 위하여)
begin

   tss_PYMT_HUND := fn_get_BONBONG_ja();
//   tss_PYMT_BON  := tss_PYMT_HUND;        // 본봉
   tss_FAMLY_ALW := fn_get_family();
   tss_BNS_ALW   := tsa_BBNS_ALW;

   if (Length(tsa_OTH5_ALWCD) > 0) then  //*  장애인진료수당  **/
       tss_OTH5_ALW := fn_get_pynmmt_n('SW', tsa_OTH5_ALWCD);

   if AnsiCompareText(fn_InternYn(), 'Y') = 0 then
   begin
       tss_OTH5_ALW  := trunc(tss_OTH5_ALW  * 0.8 * 0.1) * 10;
       tss_PYMT_BON  := trunc(tss_PYMT_HUND * 0.8 * 0.1) * 10;        // 본봉
       tss_BNS_ALW   := trunc(tss_BNS_ALW   * 0.8 * 0.1) * 10;        // 본봉
   end;

   if (Length(tsa_DUTY_ALWCD) > 0) then  //*    직책수당        */
       tss_DUTY_ALW := fn_get_pynmmt_n('SC', tsa_DUTY_ALWCD);

   //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
   tss_NORMAL_SAL := tss_PYMT_BON    + //* 100%본봉           */
                     tss_DUTY_ALW    + //* 직책수당           */
                     tss_FAMLY_ALW   + //* 가족수당           */
                     tss_OTH5_ALW    + //* 장애인진료수당     */
                     tss_BNS_ALW ;     // 상여수당

   get_guntae_ja();  // 시간외 수당

   if ((Trim(tsa_RET_DT) <> '') and (Copy(tsa_RET_DT, 1, 6) = Copy(FWORK_DT, 1, 6))) or
      ((Trim(tsa_WK_SUS_CLS) = '1301') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_FDT, 1, 6) < Copy(PAY_DT, 1, 6))
        and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) or
      ((Trim(tsa_WK_SUS_CLS) = '1311') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) then
   begin
      tss_PYMT_BON  := 0;
      tss_PYMT_HUND := 0;
      tss_FAMLY_ALW := 0;
      tss_OTH5_ALW  := 0;
      tss_DUTY_ALW  := 0;
      tss_BNS_ALW   := 0;

   end
   else begin

      if (Length(tsa_OTH3_ALWCD) > 0) then     //*    기타수당3   */
         tss_OTH3_ALW := fn_get_pynmmt_n('E6', tsa_OTH3_ALWCD);

      if  (StrToIntDef(Trim(PAY_MM),0) in [3,5,8,11]) then   //*    중고학자금        */
         tss_TEEN_FEE := get_SCHFREE('1');

      if (StrToIntDef(Trim(PAY_MM),0) in [3,9]) then    //*    대학학자금        */
         tss_UNIV_SPRT := get_SCHFREE('2');

      tss_OTHER_PY1 := tsa_OTH_PY1;     //** 기타지급금 **/
      tss_OTHER_PY2 := tsa_OTH_PY2;

    end;
end;

procedure calc_except_WorkDays();
begin
   tss_UNPAY_DAYS := tsa_UNPAY_DAYS;
   tss_ABS_DAYS   := tsa_ABS_DAYS;
end;


{*----------------------------------------------------------------------------*
 *    결근일과 무급 휴가 조회함                                                *
 *----------------------------------------------------------------------------*}
procedure calc_retro_days();
begin
   tss_RETRO_DAYS := tsa_RETRO_DAYS;
end;

procedure calc_d_lazy_days();
begin
   tss_D_LAZY_DAYS := tsa_D_LAZY_DAYS;
end;

{*----------------------------------------------------------------------------*
 *      본봉 계산 ( 일반직  )                                                 *
 *                                                                            *
 *     직무급에서  직급으로 찾은 금액과                                       *
 *     호봉급에서  호봉으로 찾은 호봉급 금액을 더한다.                        *
 *     수당테이블에서 직급으로 찾은 금액을 더한다.                            *
 *----------------------------------------------------------------------------*}

function fn_get_BONBONG_ja(): Integer;
begin
   Result := fn_get_norsal();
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
               //* 지급월이 1,2월 외이면 */
        else
            i_return := 0;
    end
    else if (Copy(KITA1, 1, 1) = '4') or
        (Copy(KITA1, 1, 1) = '6') then
    begin
          {**        tss_TVAC_BON = (INT) ( (tss_PYMT_HUND / 1.4) * 0.5 );**}
        tss_TVAC_BON := Trunc(tss_PYMT_HUND * 0.5);

          // 지급월이 9월이면 */
        if (Copy(PAY_MM, 1, 2) = '09') then
        begin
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


        if (Copy(tsa_JOBTYPE_CD, 1, 2) = '02') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '03') or
            (Copy(tsa_JOBTYPE_CD, 1, 2) = '04') then
        begin
            i_return := Trunc(tss_PYMT_HUND * 0.5);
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
procedure get_guntae_ja();
begin

//* 휴일근무 수당  */
   tss_HOLI_ALW := fn_get_holi_alw_ja();

//* 시간외근무 수당  */
   tss_OT_ALW := fn_get_ot_alw_ja();

//   if (tss_NORMAL_SAL * 0.5) < (tss_HOLI_ALW + tss_OT_ALW) then
//   begin
//      tss_HOLI_ALW := 0;
//      tss_OT_ALW   := cut_10(trunc(tss_NORMAL_SAL * 0.5));
//   end;
end;

{*----------------------------------------------------------------------------*
 *   휴일근무 수당 계산                                                       *
 *----------------------------------------------------------------------------*}

function fn_get_holi_alw_ja(): Integer;
var
   i_return: Integer;
begin
   i_return := 0;
   i_NTMP1  := 0;
   i_FTMP1  := 0.000;

   if (tsa_OT_HOL_TM > 0) then //* 휴일근무시간이 있다면 */
   begin
       // (본봉 + 직제수당 + 장애인진료수당 + 가족수당) * 1.5 / 209 * 시간
       i_NTMP1 := tss_NORMAL_SAL;

       i_FTMP1 := (i_NTMP1 * 1.5 / WORKINGTIMEMONTH);
       i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_HOL_TM * 0.1) * 10;

//       i_NTMP1 := KRound(i_NTMP1);
   end;

   i_return := i_NTMP1;

   Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   시간외근무 수당 계산                                                     *
 *----------------------------------------------------------------------------*}

function fn_get_ot_alw_ja(): Integer;
var
   i_return: Integer;
begin
   i_return := 0;
   i_NTMP1  := 0;
   i_FTMP1  := 0.000;

   if (tsa_OT_OVR_TM > 0) then //* 시간외근무시간이 있다면 */
   begin
       i_NTMP1 := tss_NORMAL_SAL;

       i_FTMP1 := (i_NTMP1 * 1.5 / WORKINGTIMEMONTH);
       i_NTMP1 := Trunc(i_FTMP1 * tsa_OT_OVR_TM * 0.1) * 10;

//       i_NTMP1 := KRound(i_NTMP1);
   end;

   i_return := i_NTMP1;

   Result := i_return;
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

procedure fn_calc_gongje_ja();
var
  tmp_duty:   Integer;
  tmp_family: Integer;
  tmp_oth5:   Integer;
  tmp_bns:    Integer;
begin
   tss_DONAT_MONY := get_gDONAT_ja(); //*  기부금　１％공제  */

   calc_except_WorkDays(); // 결근 및 무급휴가일수 계산
   calc_retro_days();      // 전달 20일 이후 입사자
   calc_d_lazy_days();

///////// 결근, 무급휴가 계산
   tmp_duty   := 0;
   tmp_family := 0;
   tmp_oth5   := 0;
   tmp_bns    := 0;


   if (tss_ABS_DAYS > 0) then     //*  결근
   begin
      tss_ABS_ALW := fn_get_ilhal_ja(-tss_ABS_DAYS);
      tmp_duty    := tmp_duty   + fn_get_ilhal_su_duty(-tss_ABS_DAYS);
//      tmp_family  := tmp_family + fn_get_ilhal_su_family(-tmo_ABS_DAYS);
      tmp_oth5    := tmp_oth5   + fn_get_ilhal_su_oth5(-tss_ABS_DAYS);
      tmp_bns     := tmp_bns    + fn_get_ilhal_su_bns(-tss_ABS_DAYS);
   end;

   if (tss_UNPAY_DAYS > 0) then  //* 무급휴가
   begin
      tss_UNPAY_ALW := fn_get_ilhal_ja(-tss_UNPAY_DAYS);
      tmp_duty      := tmp_duty   + fn_get_ilhal_su_duty(-tss_UNPAY_DAYS);
//      tmp_family    := tmp_family + fn_get_ilhal_su_family(-tmo_UNPAY_DAYS);
      tmp_oth5      := tmp_oth5   + fn_get_ilhal_su_oth5(-tss_UNPAY_DAYS);
      tmp_bns       := tmp_bns    + fn_get_ilhal_su_bns(-tss_UNPAY_DAYS);
   end;


   if (tss_RETRO_DAYS > 0 ) then  // 소급
   begin
      tss_RETRO_ALW := fn_get_ilhal_ja(tss_RETRO_DAYS);
      tmp_duty      := tmp_duty   + fn_get_ilhal_su_duty(tss_RETRO_DAYS);
//      tmp_family    := tmp_family + fn_get_ilhal_su_family(tmo_RETRO_DAYS);
      tmp_oth5      := tmp_oth5   + fn_get_ilhal_su_oth5(tss_RETRO_DAYS);
      tmp_bns       := tmp_bns    + fn_get_ilhal_su_bns(tss_RETRO_DAYS);
   end;

   if (tss_D_LAZY_DAYS > 0) then
   begin
      tss_D_LAZY_ALW := fn_get_ilhal_ja(-tss_D_LAZY_DAYS);
      tmp_duty      := tmp_duty   + fn_get_ilhal_su_duty(-tss_D_LAZY_DAYS);
//      tmp_family    := tmp_family + fn_get_ilhal_su_family(-tss_D_LAZY_DAYS);
      tmp_oth5      := tmp_oth5   + fn_get_ilhal_su_oth5(-tss_D_LAZY_DAYS);
      tmp_bns       := tmp_bns    + fn_get_ilhal_su_bns(-tss_D_LAZY_DAYS);
   end;


//*  입사1개월 미만자 일할계산 처리 */
   if (tem_IN_HOSPI_YM = PAY_YM) then
   begin
      if (tem_IN_HOSPI_DD <> '01') then
         fn_calc_ilhal1_ja();
   end;

//퇴직자처리 일할 계산
   fn_calc_ilhal3_ja();

   //* 기타계산처리 */
   fn_calc_kita_ja();



   tss_PYMT_BON  := tss_PYMT_HUND + tss_ABS_ALW + tss_UNPAY_ALW + tss_RETRO_ALW + tss_D_LAZY_ALW;
   tss_DUTY_ALW  := tss_DUTY_ALW  + tmp_duty;
   tss_FAMLY_ALW := tss_FAMLY_ALW + tmp_family;
   tss_OTH5_ALW  := tss_OTH5_ALW  + tmp_oth5;
///////////////////////////////////
end;

procedure fn_calc_kita_ja();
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
            tss_PYMT_BON   := cut_10(Trunc(tss_PYMT_BON * 0.9) + 5); //*02*/
            tss_DUTY_ALW   := cut_10(Trunc(tss_DUTY_ALW * 0.9) + 5); //*03*/
            tss_OTH5_ALW   := cut_10(Trunc(tss_OTH5_ALW * 0.9) + 5); //*장애인진료수당    */
            tss_BNS_ALW    := cut_10(Trunc(tss_BNS_ALW  * 0.9) + 5); //*상여수당   */

            tss_JOB_ALW    := cut_10(Trunc(tss_JOB_ALW * 0.9) + 5); //*04*/
            tss_TRT_ALW    := cut_10(Trunc(tss_TRT_ALW * 0.9) + 5); //*05*/
            tss_PRTRT_ALW  := cut_10(Trunc(tss_PRTRT_ALW * 0.9) + 5); //*06*/
            tss_TECH_ALW   := cut_10(Trunc(tss_TECH_ALW * 0.9) + 5); //*07*/
            tss_MNTR_ALW   := cut_10(Trunc(tss_MNTR_ALW * 0.9) + 5); //*08*/
            tss_SPEC_ALW   := cut_10(Trunc(tss_SPEC_ALW * 0.9) + 5); //*09*/
            tss_SP_C_ALW   := cut_10(Trunc(tss_SP_C_ALW * 0.9) + 5); //**/
            tss_SP_E_ALW   := cut_10(Trunc(tss_SP_E_ALW * 0.9) + 5); //**/
            tss_AUDT_ALW   := cut_10(Trunc(tss_AUDT_ALW * 0.9) + 5); //*10*/
            tss_SEC_ALW    := cut_10(Trunc(tss_SEC_ALW * 0.9) + 5); //*11*/
            tss_FXMN_ALW   := cut_10(Trunc(tss_FXMN_ALW * 0.9) + 5); //*13*/
            tss_LTERM_ALW  := cut_10(Trunc(tss_LTERM_ALW * 0.9) + 5); //*14*/
            tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * 0.9) + 5); //*15*/

            tss_FAMLY_ALW  := cut_10(Trunc(tss_FAMLY_ALW * 0.9) + 5); //*18*/
            tss_DNGR_ALW   := cut_10(Trunc(tss_DNGR_ALW * 0.9) + 5); //*19*/
            tss_DWOO_ALW   := cut_10(Trunc(tss_DWOO_ALW * 0.9) + 5); //*20*/

            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tss_OTH3_ALW   := cut_10(Trunc(tss_OTH3_ALW * 0.9) + 5); //*22*/
            tss_OTHER_PY1  := cut_10(Trunc(tss_OTHER_PY1 * 0.9) + 5); //*23*/
            tss_OTHER_PY2  := cut_10(Trunc(tss_OTHER_PY2 * 0.9) + 5); //*24*/

            tss_BNS        := cut_10(Trunc(tss_BNS * 0.9) + 5); //*34*/
            tss_SPC_BNS    := cut_10(Trunc(tss_SPC_BNS * 0.9) + 5); //*35*/
            tss_PTRAIN_MN  := cut_10(Trunc(tss_PTRAIN_MN * 0.9) + 5); //*36*/
            tss_ATT_ALW    := cut_10(Trunc(tss_ATT_ALW * 0.9) + 5); //*37*/
            tss_INCNTIV    := cut_10(Trunc(tss_INCNTIV * 0.9) + 5); //*38*/

            tss_PRMT_ALW   := 0; //*업무보조비    */
            tss_SP_P_ALW   := 0; //*별정업무보조비*/
            tss_PTM_OTPY   := 0; //*시간제ＯＴ수당*/
            tss_NOREST_ALW := 0; //*연월차수당    */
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
        tot_day := NOR_WORKING_DAYS;
        if (tsa_WK_SUS_FDT < FPAY_DT) and (tsa_WK_SUS_TDT > TPAY_DT) and (PAY_DT > tsa_WK_SUS_FDT) and (PAY_DT < tsa_WK_SUS_TDT) then
        begin
          tss_PYMT_BON   := cut_10(Trunc(tss_PYMT_BON * 0.8)  + 5); //*02*/
          tss_OTH5_ALW   := cut_10(Trunc(tss_OTH5_ALW * 0.9)  + 5); //*장애인진료수당    */
          tss_BNS_ALW    := cut_10(Trunc(tss_BNS_ALW  * 0.9)  + 5); //*상여수당   */

          tss_JOB_ALW    := cut_10(Trunc(tss_JOB_ALW * 0.8)   + 5); //*04*/
          tss_TRT_ALW    := cut_10(Trunc(tss_TRT_ALW * 0.8)   + 5); //*05*/
          tss_PRTRT_ALW  := cut_10(Trunc(tss_PRTRT_ALW * 0.8) + 5); //*06*/
          tss_TECH_ALW   := cut_10(Trunc(tss_TECH_ALW * 0.8)  + 5); //*07*/
          tss_MNTR_ALW   := cut_10(Trunc(tss_MNTR_ALW * 0.8)  + 5); //*08*/
          tss_SPEC_ALW   := cut_10(Trunc(tss_SPEC_ALW * 0.8)  + 5); //*09*/
          tss_SP_C_ALW   := cut_10(Trunc(tss_SP_C_ALW * 0.8)  + 5); //**/
          tss_SP_E_ALW   := cut_10(Trunc(tss_SP_E_ALW * 0.8)  + 5); //**/
          tss_AUDT_ALW   := cut_10(Trunc(tss_AUDT_ALW * 0.8)  + 5); //*10*/
          tss_SEC_ALW    := cut_10(Trunc(tss_SEC_ALW * 0.8)   + 5); //*11*/
          tss_FXMN_ALW   := cut_10(Trunc(tss_FXMN_ALW * 0.8)  + 5); //*13*/
          tss_LTERM_ALW  := cut_10(Trunc(tss_LTERM_ALW * 0.8) + 5); //*14*/
          tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * 0.8)+ 5); //*15*/

          tss_FAMLY_ALW  := cut_10(Trunc(tss_FAMLY_ALW * 0.8) + 5); //*18*/
          tss_DNGR_ALW   := cut_10(Trunc(tss_DNGR_ALW * 0.8)  + 5); //*19*/
          tss_DWOO_ALW   := cut_10(Trunc(tss_DWOO_ALW * 0.8)  + 5); //*20*/
          // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
          tss_OTH3_ALW   := cut_10(Trunc(tss_OTH3_ALW * 0.8)  + 5); //*22*/
          tss_OTHER_PY1  := cut_10(Trunc(tss_OTHER_PY1 * 0.8) + 5); //*23*/
          tss_OTHER_PY2  := cut_10(Trunc(tss_OTHER_PY2 * 0.8) + 5); //*24*/

          tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * 0.8)  + 5); //*36*/
          tss_ATT_ALW   := cut_10(Trunc(tss_ATT_ALW * 0.8)    + 5); //*37*/
          tss_INCNTIV   := cut_10(Trunc(tss_INCNTIV * 0.8)    + 5); //*38*/
          tss_SP_P_ALW  := cut_10(Trunc(tss_SP_P_ALW * 0.8)   + 5); //*업무연구수당 55,000원 */

          tss_MEAL_SPRT_M := 0; //*급식보조비    */
          tss_TRAF_SPRT_M := 0; //*교통보조비    */
          tss_PTRAIN_MN   := 0; //*체력단련비    */
          tss_TVAC_BON    := 0; //*효도휴가    */
          tss_STVAC_BON   := 0; //*여름휴가   */
          tss_OTH1_ALW    := 0; // 대민지원  //
          tss_TEEN_FEE    := 0; //*중고학자금
          tss_UNIV_SPRT   := 0; //*대학학비보조
        end
        else
        begin
          if Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6) then
          begin
            wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
            prate := (wk_day / tot_day);

            i_base_0 := cut_10(Trunc(tss_PYMT_BON * prate)     + 5);
            i_base_1 := cut_10(Trunc(tss_LTERM_ALW * prate)    + 5); //*14*/
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.

            tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5); //*장애인진료수당    */
            tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW  * prate) + 5); //*상여수당   */

            tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate)   + 5); //*04*/
            tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate)   + 5); //*05*/
            tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*06*/
            tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*07*/
            tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*08*/
            tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*09*/
            tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //**/
            tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //**/
            tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*10*/
            tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate)   + 5); //*11*/
          //tss_LDR_ALW    := cut_10( Trunc( tmo_LDR_ALW    * 0.8 ) + 5  ); //*12*/
            tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*13*/
            tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*15*/

            tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*18*/
            tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate)   + 5); //*19*/
            tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate)   + 5); //*20*/
            //tmo_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * 0.8)   + 5); //*21*/
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate)   + 5); //*22*/
            tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*23*/
            tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*24*/

            //tmo_BNS := cut_10(Trunc(tmo_BNS * prate) + 5); //*34*/
            //tmo_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5); //*35*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*36*/
            tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5); //*37*/
            tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5); //*38*/

            tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*38*/
            tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*38*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*38*/
            tss_TVAC_BON  := cut_10(Trunc(tss_TVAC_BON * prate)  + 5); //*38*/
            tss_STVAC_BON := cut_10(Trunc(tss_STVAC_BON * prate) + 5); //*38*/
//            tmo_OTH1_ALW := cut_10(Trunc(tss_OTH1_ALW * prate) + 5); //*38*/
// 계속근무자는 휴직을 할경우 월할계산하면 안됨. (복리후생비성..수당들..) 2008-10-09
            tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate)   + 5); //*38*/
            tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*38*/
            tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate)   + 5); //*업무연구수당 55,000원 */

            wk_day := NOR_WORKING_DAYS - wk_day;
            prate := (wk_day / tot_day);

            tss_PYMT_BON := i_base_0 + cut_10(Trunc(tss_PYMT_BON * prate * 0.8) + 5);
            tss_LTERM_ALW := i_base_1 + cut_10(Trunc(tss_LTERM_ALW * prate * 0.8) + 5);
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.
          end
          else if Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6) then
          begin
            wk_day := NOR_WORKING_DAYS - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
            prate := (wk_day / tot_day);

            i_base_0 := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
            i_base_1 := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*14*/
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.

            tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5); //*장애인진료수당    */
            tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW  * prate) + 5); //*상여수당   */


            tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*04*/
            tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*05*/
            tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*06*/
            tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*07*/
            tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*08*/
            tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*09*/
            tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //**/
            tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //**/
            tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*10*/
            tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*11*/
          //tmo_LDR_ALW    := cut_10( Trunc( tmo_LDR_ALW    * 0.8 ) + 5  ); //*12*/
            tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*13*/
            tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*15*/

            tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*18*/
            tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*19*/
            tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*20*/
            //tmo_OTH2_ALW := cut_10(Trunc(tmo_OTH2_ALW * 0.8) + 5); //*21*/
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*22*/
            tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*23*/
            tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*24*/

            //tmo_BNS := cut_10(Trunc(tmo_BNS * prate) + 5); //*34*/
            //tmo_SPC_BNS := cut_10(Trunc(tmo_SPC_BNS * prate) + 5); //*35*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*36*/
            tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5); //*37*/
            tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5); //*38*/

            tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*38*/
            tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*38*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*38*/
            tss_TVAC_BON  := cut_10(Trunc(tss_TVAC_BON * prate) + 5); //*38*/
            tss_STVAC_BON := cut_10(Trunc(tss_STVAC_BON * prate) + 5); //*38*/
//            tmo_OTH1_ALW := cut_10(Trunc(tmo_OTH1_ALW * prate) + 5); //*38*/
// 계속근무자는 휴직을 할경우 월할계산하면 안됨. (복리후생비성..수당들..) 2008-10-09
            tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*38*/
            tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*38*/
            tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */

            wk_day := NOR_WORKING_DAYS - wk_day;
            prate := (wk_day / tot_day);

            tss_PYMT_BON := i_base_0 + cut_10(Trunc(tss_PYMT_BON * prate * 0.8) + 5);
            tss_LTERM_ALW := i_base_1 + cut_10(Trunc(tss_LTERM_ALW * prate * 0.8) + 5);
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.
          end;
        end;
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

                tss_OTH5_ALW := 0;
                tss_BNS_ALW  := 0;

                tss_JOB_ALW  := 0; //*04*/
                tss_TRT_ALW  := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
                tss_SP_E_ALW := 0; //**/
                tss_AUDT_ALW := 0; //*10*/
                tss_SEC_ALW  := 0; //*11*/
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
                tss_TEEN_FEE    := 0; //*중고학자금
                tss_UNIV_SPRT   := 0; //*대학학비보조
            end
            else if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := NOR_WORKING_DAYS;
                    prate   := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);
             // 장애인진료수당
                    tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5);
             // 상여수당
                    tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW * prate) + 5);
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

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);

             //*연월차수당           */
                    tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
                    tss_JD_ALW := cut_10(Trunc(tss_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.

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
                wk_day := NOR_WORKING_DAYS - StrToInt(Copy(tsa_WK_OTH1_TDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                tot_day := NOR_WORKING_DAYS;
                prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
             //*본봉                 */
                tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
             //*직책수당             */
                tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);

                tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5);
                tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW  * prate) + 5);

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

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                if (Trim(tsa_WK_SUS_CLS) = '1301') and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                begin
                    tss_HEALTH_ALW := 0;
                end
                else
                begin
                    tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);
                end;

                tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */
                tss_JD_ALW := cut_10(Trunc(tss_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.
            end
            else
            if (Copy(tsa_WK_OTH1_MDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                    wk_day := StrToInt(Copy(tsa_WK_OTH1_MDT, 7, 2));
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := NOR_WORKING_DAYS;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
                    tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
             //*본봉                 */
                    tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);
             //*직책수당             */
                    tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5);

                    tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5);
                    tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW  * prate) + 5);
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

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);

                tss_JD_ALW := cut_10(Trunc(tss_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.

            end;

            if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
            begin
                if (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                begin
                    tss_PYMT_BON := 0; //*02*/
                    tss_DUTY_ALW := 0; //*03*/

                    tss_BNS_ALW  := 0;
                    tss_OTH5_ALW := 0;

                    tss_JOB_ALW := 0; //*04*/
                    tss_TRT_ALW := 0; //*05*/
                    tss_PRTRT_ALW := 0; //*06*/
                    tss_TECH_ALW := 0; //*07*/
                    tss_MNTR_ALW := 0; //*08*/
                    tss_SPEC_ALW := 0; //*09*/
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
                    tss_HEALTH_ALW := 0;
                    tss_OTH1_ALW := 0; //*대민업무지원비 *//
                end
                else if (Copy(tsa_WK_SUS_FDT, 1, 6) > Copy(tsa_WK_OTH1_TDT, 1, 6)) and (Copy(tsa_WK_SUS_FDT, 7, 2) <> '01') then
                begin
                    wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
                //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                    tot_day := NOR_WORKING_DAYS;
                    prate := (wk_day / tot_day);

             //* 2번 방부터 26번 방까지 일할계산 */
//                    tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
// 기본급은......상여쪽에서 먼저 구해서...상여를 계산한 후 일할계산 부분에서는 따로 계산하지 않기로 한다.
             //*본봉                 */
                    tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5);

                    tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW * prate) + 5);
                    tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5);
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

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);
                tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */

                tss_JD_ALW := cut_10(Trunc(tss_JD_ALW * prate) + 5);   // 전담수당 일할계산 추가. 2009.03.12.
                end;

            end
            else if  (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_SUS_TDT, 7, 2) = '30') then
            begin
                tss_PYMT_BON := 0; //*02*/
                tss_DUTY_ALW := 0; //*03*/
                tss_OTH5_ALW := 0;
                tss_BNS_ALW  := 0;
                tss_JOB_ALW := 0; //*04*/
                tss_TRT_ALW := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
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
                tss_HEALTH_ALW := 0;
                tss_PTRAIN_MN := 0; // 가계지원비
            end
            else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_SUS_TDT, 5, 2) = '02') and (Copy(tsa_WK_SUS_TDT, 7, 2) >= '28') then
            begin
                tss_PYMT_BON := 0; //*02*/
                tss_DUTY_ALW := 0; //*03*/
                tss_OTH5_ALW := 0;
                tss_BNS_ALW  := 0;                
                tss_JOB_ALW := 0; //*04*/
                tss_TRT_ALW := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
    //          tss_SP_C_ALW := 0; //**/
    //          Modify 2006.12.07 업무지원비 350,000원 일할계산 항목이 아니다.(산전후 휴가자에 대해서)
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
                tss_HEALTH_ALW := 0;
                tss_PTRAIN_MN := 0; // 가계지원비
            end;
        end;
    end;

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

    i_NTMP1 := Trunc(tss_PYMT_HUND / 60);
    i_NTMP1 := (i_NTMP1 * tsa_ABS_DAYS);
    i_NTMP1 := cut_10(i_NTMP1);

    i_NTMP2 := Trunc(tss_PYMT_HUND * 0.1);

    if (i_NTMP1 > i_NTMP2) then
        i_return := (tss_PYMT_BON - i_NTMP2)
    else
        i_return := (tss_PYMT_BON - i_NTMP1);
    Result := i_return;
end;


{*----------------------------------------------------------------------------*
 *      상여금 계산                                                           *
 *----------------------------------------------------------------------------*}
function fn_calc_bonus_ja(): Integer;
var
  wADOQuery: TADOQuery;
  DestYr:     String;
  WorkedDays: Integer;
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

   tss_BNS := Result;

   if (Copy(Trim(tsa_IN_HOSPI_DT),1,4) < DestYr) then exit;
   if (Trim(DestYr) = '') or (Trim(tsa_IN_HOSPI_DT) = '') then exit;
   WorkedDays := DaysBetween(StrToDate('01-01'), StrToDate(Copy(Trim(tsa_IN_HOSPI_DT),5,2) + '-' +
                                                           Copy(Trim(tsa_IN_HOSPI_DT),7,2))+1);
   WorkingRateInYear := WorkedDays / DaysInYear(StrToInt(DestYr));

   tss_BNS := cut_10(Trunc(tss_BNS * WorkingRateInYear));

   Result := tss_BNS;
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

function  fn_get_family(): Integer;      // 가족수당
var
  sBaiuja, sBuyang : Integer;
begin
   sBaiuja := StrToIntDef(Trim(tsa_SPSE),0);
   if sBaiuja > 0 then
   begin
      tss_SPSE := '1';
      tss_FAMLY_ALW := fn_get_pynmmt_n('EK', '2');
      tss_FAMLY_ALW := (tss_FAMLY_ALW * sBaiuja);
   end;

   sBuyang := tsa_SPRT;
   if (sBuyang > 0) then //*부양가족이 1이상이면 */
   begin
      tss_FAMLY_ALW := tss_FAMLY_ALW + (fn_get_pynmmt_n('EK', '1') * (sBuyang));
   end;
   Result := tss_FAMLY_ALW;

   // 2010.01.01 자녀 3인이상 일때 추가수당 30,000
   Result := tss_FAMLY_ALW + fn_get_pynmmt_n('EK', fn_get_buyang_a_n(tsa_ID, PAY_DT));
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

procedure fn_calc_ilhal3_ja();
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
    tot_day := NOR_WORKING_DAYS;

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
                tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5); //*본봉           2     */
                tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5); //*본봉           2     */
                tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW  * prate) + 5); //*본봉           2     */
                tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5); //*직책수당       3     */
                tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*직무수당       4     */
                tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*진료수당       5     */
                tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
                tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*기술수당       7     */
                tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*출납수당       8     */
                tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*별정수당       9     */
//                tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
//*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
                tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
                tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */                
                tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*감사수당       10    */
                tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*비서수당       11    */
                //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
                tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*정액수당       13    */
                tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
                tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
                tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
                tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
                tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*가족수당       18    */
                tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*위험수당       19    */
                tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*대우수당             */
                //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
                //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
                // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
                tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*기타수당3      22    */
                tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
                tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
                tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*중고학자금     25    */
                tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */

                //*보육수당 일할계산 항목으로 분류 2009-04-14 신정선         */
                tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);
            end;
        end
        else //* １년이상　정상처리(식대，교통　일할처리) */
        begin //* 일한일수 =  급여월 1 일 -  퇴직일 */
            wk_day := day_between(FPAY_DT, tsa_RET_DT) + 1;

            prate := (wk_day / tot_day);
            tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
            tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
        end;
    end
    else if (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
           prate := ((NOR_WORKING_DAYS - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) / tot_day);

           //* 2번 방부터 26번 방까지 일할계산 */
           tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5); //*본봉           2     */
           if (Copy(tsa_WK_SUS_TDT, 7, 2) >= '30') then
           begin
              tss_BNS := 0;
              tss_OTH2_ALW := 0;
           end;           
           tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5); //*직책수당       3     */
           tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5); //*본봉           2     */
           tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW  * prate) + 5); //*본봉           2     */

           tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*직무수당       4     */
           tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*진료수당       5     */
           tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
           tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*기술수당       7     */
           tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*출납수당       8     */
           tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*별정수당       9     */
           // tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
           //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
           tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
           tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */
           tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*감사수당       10    */
           tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*비서수당       11    */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
           tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*정액수당       13    */
           tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
           tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
           tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
           tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
           tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*가족수당       18    */
           tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*위험수당       19    */
           tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
           //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
           // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
           tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*기타수당3      22    */
           tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
           tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
           tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*중고학자금     25    */
           tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */

           //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
           tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);

    end
    else if (Trim(tsa_WK_SUS_CLS) = '1311') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
    begin
           prate := ((NOR_WORKING_DAYS - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2))) / tot_day);

           //* 2번 방부터 26번 방까지 일할계산 */
           tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5); //*본봉           2     */
           if (Copy(tsa_WK_SUS_TDT, 7, 2) >= '30') then
           begin
              tss_BNS := 0;
              tss_OTH2_ALW := 0;
           end;
           tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * prate) + 5); //*직책수당       3     */
           tss_OTH5_ALW := cut_10(Trunc(tss_OTH5_ALW * prate) + 5); //*본봉           2     */
           tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW  * prate) + 5); //*본봉           2     */

           tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*직무수당       4     */
           tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*진료수당       5     */
           tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*지정진료수당   6     */
           tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*기술수당       7     */
           tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*출납수당       8     */
           tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*별정수당       9     */
           // tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5);
           //*업무지원비 350,000원 2006년도 9월 임단협 결정사항(2006.12.07 업무지원비 350,000원 일할계산항목이 아니다.)*/
           tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //*별정(전문직  )수당   */
           tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */
           tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*감사수당       10    */
           tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*비서수당       11    */
           //tss_LDR_ALW      := cut_10( Trunc( tss_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
           tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*정액수당       13    */
           tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*장기근속수당   14    */
           tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*가계보조수당   15    */
           tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*급식보조비     16    */
           tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*교통보조비     17    */
           tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*가족수당       18    */
           tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*위험수당       19    */
           tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*대우수당             */
           //tss_OTH1_ALW     := cut_10( Trunc( tss_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
           //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * prate) + 5); //*기타수당2 =>보건수당      21    */
           // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
           tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*기타수당3      22    */
           tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*기타지급1      23    */
           tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*기타지급2      24    */
           tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*중고학자금     25    */
           tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*대학학비보조   26    */
             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
           tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);
           
    end;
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
               //* 전월 월별급여에서 상여기초금액을 찾는다. */
            if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
            // 산전후 휴가자들은 본봉 100% 를 가져가서 휴가 때문에 상여가 피해를 봐서는 안된댜...2007-10-26 신정선
                Sql.Add('select    SUM( PYMT_HUND),  ') // 본봉 100%
            else
                Sql.Add('select    SUM( PYMT_BON),  '); // 2007-09-11 신정선 상여 계산시...본봉100% 가 아니라 본봉으로 해야 한다.
            //Sql.Add('select    SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_BON END ),  ');
            Sql.Add('           SUM( DUTY_ALW)                                                  ');
            ///20050315 별정은 배기로 결정이 남..
            //'           SUM( DUTY_ALW) + SUM(SPEC_ALW)                                  '+
            Sql.Add('    from   GBSASOCT                                                        ');
            Sql.Add('   where   PY_DT  LIKE  :tem_YM || ''%''                                   ');
            Sql.Add('     and   ID      =    :tsa_ID                                            ');
            if (Trim(tsa_WK_OTH1) = '0214') and (Copy(tsa_WK_OTH1_TDT, 1, 4) = Copy(PAY_DT, 1, 4)) and (Trim(tsa_WK_SUS_CLS) = '') then
//                    Sql.Add('     and   SUBSTRING(PY_DT, 7, 2) >= ''11'' AND SUBSTRING(PY_DT, 7, 2) <= ''17''     ');
                 Sql.Add('     and   PYMT_BON > 0                                              ');
                    // 9월 효도휴가비만 지급하는 경우를 제외하기 위하여....
            Sql.EndUpdate;
            Parameters.ParamByName('tem_YM').Value := tem_YM;
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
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


function fn_get_ilhal_ja(aDays: Integer): Integer;
begin
   i_NTMP1  := 0;

   i_NTMP1  := Trunc(tss_PYMT_HUND / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
   i_NTMP1  := (i_NTMP1 * aDays);
   Result   := cut_10(i_NTMP1);
end;

{*----------------------------------------------------------------------------*
 *   결근자 수당계산
 *----------------------------------------------------------------------------*}
function fn_get_ilhal_su_duty(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tss_DUTY_ALW > 0 then
   begin
   // 직책수당
      tmpInt := Trunc(tss_DUTY_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt := (tmpInt * aDays);
      Result := cut_10(tmpInt);
   end;
end;

function fn_get_ilhal_su_family(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tss_FAMLY_ALW > 0 then
   begin
   // 가족수당
      tmpInt  := Trunc(tss_FAMLY_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * aDays);
      Result  := cut_10(tmpInt);
   end;
end;

function fn_get_ilhal_su_oth5(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tss_OTH5_ALW > 0 then
   begin
   // 장애인진료수당
      tmpInt  := Trunc(tss_OTH5_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * aDays);
      Result  := cut_10(tmpInt);
   end;
end;

function fn_get_ilhal_su_bns(aDays: Integer): Integer;
var
  tmpInt: Longint;
begin
   Result := 0;

   if tss_BNS_ALW > 0 then
   begin
   // 상여수당
      tmpInt  := Trunc(tss_BNS_ALW / NOR_WORKING_DAYS);    //본봉/30 * 결근일수
      tmpInt  := (tmpInt * aDays);
      Result  := cut_10(tmpInt);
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
            tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * 0.9) + 5); //*02*/
            tss_DUTY_ALW := cut_10(Trunc(tss_DUTY_ALW * 0.9) + 5); //*03*/
            tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * 0.9) + 5); //*04*/
            tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * 0.9) + 5); //*05*/
            tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * 0.9) + 5); //*06*/
            tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * 0.9) + 5); //*07*/
            tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * 0.9) + 5); //*08*/
            tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * 0.9) + 5); //*09*/
            tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * 0.9) + 5); //**/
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
    if (Trim(tsa_WK_SUS_CLS) = '1302') then
//    if (Trim(tsa_WK_SIC_CLS) = '1302') then
//        (Trim(tsa_WK_SIC_CLS) = '1309') or
    begin
        i_base_0 := 0;
        tot_day := 30;
        if (tsa_WK_SUS_FDT < FPAY_DT) and (tsa_WK_SUS_TDT > TPAY_DT) and (PAY_DT > tsa_WK_SUS_FDT) and (PAY_DT < tsa_WK_SUS_TDT) then
        begin
          tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * 0.8) + 5); //*02*/
          tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * 0.8) + 5); //*04*/
          tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * 0.8) + 5); //*05*/
          tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * 0.8) + 5); //*06*/
          tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * 0.8) + 5); //*07*/
          tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * 0.8) + 5); //*08*/
          tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * 0.8) + 5); //*09*/
          tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * 0.8) + 5); //**/
          tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * 0.8) + 5); //**/
          tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * 0.8) + 5); //*10*/
          tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * 0.8) + 5); //*11*/
        //tss_LDR_ALW    := cut_10( Trunc( tss_LDR_ALW    * 0.8 ) + 5  ); //*12*/
          tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * 0.8) + 5); //*13*/
          tss_LTERM_ALW := cut_10(Trunc(tss_LTERM_ALW * 0.8) + 5); //*14*/
          tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * 0.8) + 5); //*15*/

         //tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * 0.8) + 5); //*18*/
          tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * 0.8) + 5); //*19*/
          tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * 0.8) + 5); //*20*/
          //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * 0.8) + 5); //*21*/
          // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
          tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * 0.8) + 5); //*22*/
          tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * 0.8) + 5); //*23*/
          tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * 0.8) + 5); //*24*/

          //tss_BNS := cut_10(Trunc(tss_BNS * 0.8) + 5); //*34*/
          //tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * 0.8) + 5); //*35*/
          tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * 0.8) + 5); //*36*/
          tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * 0.8) + 5); //*37*/
          tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * 0.8) + 5); //*38*/
          tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * 0.8) + 5); //*업무연구수당 55,000원 */

          tss_MEAL_SPRT_M := 0; //*급식보조비    */
          tss_TRAF_SPRT_M := 0; //*교통보조비    */
          tss_PTRAIN_MN := 0; //*체력단련비    */
          tss_TVAC_BON := 0; //*효도휴가    */
          tss_OTH1_ALW := 0; // 대민지원  //
          tss_TEEN_FEE := 0; //*중고학자금
          tss_UNIV_SPRT := 0; //*대학학비보조
        end
        else
        begin
          if Copy(tsa_WK_SUS_FDT, 1, 6) = Copy(PAY_DT, 1, 6) then
          begin
            wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
            prate := (wk_day / tot_day);

            i_base_0 := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
            i_base_1 := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*14*/
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.

            tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*04*/
            tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*05*/
            tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*06*/
            tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*07*/
            tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*08*/
            tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*09*/
            tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //**/
            tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //**/
            tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*10*/
            tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*11*/
          //tss_LDR_ALW    := cut_10( Trunc( tss_LDR_ALW    * 0.8 ) + 5  ); //*12*/
            tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*13*/
            tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*15*/

            //tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*18*/
            tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*19*/
            tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*20*/
            //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * 0.8) + 5); //*21*/
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*22*/
            tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*23*/
            tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*24*/

            //tss_BNS := cut_10(Trunc(tss_BNS * prate) + 5); //*34*/
            //tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5); //*35*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*36*/
            tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5); //*37*/
            tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5); //*38*/

            tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*38*/
            tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*38*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*38*/
            tss_TVAC_BON := cut_10(Trunc(tss_TVAC_BON * prate) + 5); //*38*/
//            tss_OTH1_ALW := cut_10(Trunc(tss_OTH1_ALW * prate) + 5); //*38*/
// 계속근무자는 휴직을 할경우 월할계산하면 안됨. (복리후생비성..수당들..) 2008-11-17
            tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*38*/
            tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*38*/
            tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */

            wk_day := 30 - wk_day;
            prate := (wk_day / tot_day);

            tss_PYMT_BON := i_base_0 + cut_10(Trunc(tss_PYMT_BON * prate * 0.8) + 5);
            tss_LTERM_ALW := i_base_1 + cut_10(Trunc(tss_LTERM_ALW * prate * 0.8) + 5);
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.
          end
          else if Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6) then
          begin
            wk_day := 30 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2));
            prate := (wk_day / tot_day);

            i_base_0 := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
            i_base_1 := cut_10(Trunc(tss_LTERM_ALW * prate) + 5); //*14*/
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.

            tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * prate) + 5); //*04*/
            tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * prate) + 5); //*05*/
            tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * prate) + 5); //*06*/
            tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * prate) + 5); //*07*/
            tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * prate) + 5); //*08*/
            tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * prate) + 5); //*09*/
            tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * prate) + 5); //**/
            tss_SP_E_ALW := cut_10(Trunc(tss_SP_E_ALW * prate) + 5); //**/
            tss_AUDT_ALW := cut_10(Trunc(tss_AUDT_ALW * prate) + 5); //*10*/
            tss_SEC_ALW := cut_10(Trunc(tss_SEC_ALW * prate) + 5); //*11*/
          //tss_LDR_ALW    := cut_10( Trunc( tss_LDR_ALW    * 0.8 ) + 5  ); //*12*/
            tss_FXMN_ALW := cut_10(Trunc(tss_FXMN_ALW * prate) + 5); //*13*/
            tss_LVSPRT_ALW := cut_10(Trunc(tss_LVSPRT_ALW * prate) + 5); //*15*/

            //tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5); //*18*/
            tss_DNGR_ALW := cut_10(Trunc(tss_DNGR_ALW * prate) + 5); //*19*/
            tss_DWOO_ALW := cut_10(Trunc(tss_DWOO_ALW * prate) + 5); //*20*/
            //tss_OTH2_ALW := cut_10(Trunc(tss_OTH2_ALW * 0.8) + 5); //*21*/
            // 보건수당은 일할계산항목이 아니다. 하루라도 근무 했으면 전액 다 나가야 한다.(2007-06-11) 신정선 요청.
            tss_OTH3_ALW := cut_10(Trunc(tss_OTH3_ALW * prate) + 5); //*22*/
            tss_OTHER_PY1 := cut_10(Trunc(tss_OTHER_PY1 * prate) + 5); //*23*/
            tss_OTHER_PY2 := cut_10(Trunc(tss_OTHER_PY2 * prate) + 5); //*24*/

            //tss_BNS := cut_10(Trunc(tss_BNS * prate) + 5); //*34*/
            //tss_SPC_BNS := cut_10(Trunc(tss_SPC_BNS * prate) + 5); //*35*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*36*/
            tss_ATT_ALW := cut_10(Trunc(tss_ATT_ALW * prate) + 5); //*37*/
            tss_INCNTIV := cut_10(Trunc(tss_INCNTIV * prate) + 5); //*38*/

            tss_MEAL_SPRT_M := cut_10(Trunc(tss_MEAL_SPRT_M * prate) + 5); //*38*/
            tss_TRAF_SPRT_M := cut_10(Trunc(tss_TRAF_SPRT_M * prate) + 5); //*38*/
            tss_PTRAIN_MN := cut_10(Trunc(tss_PTRAIN_MN * prate) + 5); //*38*/
            tss_TVAC_BON := cut_10(Trunc(tss_TVAC_BON * prate) + 5); //*38*/
//            tss_OTH1_ALW := cut_10(Trunc(tss_OTH1_ALW * prate) + 5); //*38*/
// 계속근무자는 휴직을 할경우 월할계산하면 안됨. (복리후생비성..수당들..) 2008-11-17
            tss_TEEN_FEE := cut_10(Trunc(tss_TEEN_FEE * prate) + 5); //*38*/
            tss_UNIV_SPRT := cut_10(Trunc(tss_UNIV_SPRT * prate) + 5); //*38*/
            tss_SP_P_ALW := cut_10(Trunc(tss_SP_P_ALW * prate) + 5); //*업무연구수당 55,000원 */

            wk_day := 30 - wk_day;
            prate := (wk_day / tot_day);

            tss_PYMT_BON := i_base_0 + cut_10(Trunc(tss_PYMT_BON * prate * 0.8) + 5);
            tss_LTERM_ALW := i_base_1 + cut_10(Trunc(tss_LTERM_ALW * prate * 0.8) + 5);
            // 기본급과 장기근속수당은 일할계산 후 근무하지 않은 일수에 대하여 80% 를 다시 적용시킨다. 2008-10-06 신정선 확인.
          end;
        end;
    end;
{*
    begin
        tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * 0.8) + 5); //*02*/
        tss_JOB_ALW := cut_10(Trunc(tss_JOB_ALW * 0.8) + 5); //*04*/
        tss_TRT_ALW := cut_10(Trunc(tss_TRT_ALW * 0.8) + 5); //*05*/
        tss_PRTRT_ALW := cut_10(Trunc(tss_PRTRT_ALW * 0.8) + 5); //*06*/
        tss_TECH_ALW := cut_10(Trunc(tss_TECH_ALW * 0.8) + 5); //*07*/
        tss_MNTR_ALW := cut_10(Trunc(tss_MNTR_ALW * 0.8) + 5); //*08*/
        tss_SPEC_ALW := cut_10(Trunc(tss_SPEC_ALW * 0.8) + 5); //*09*/
        tss_SP_C_ALW := cut_10(Trunc(tss_SP_C_ALW * 0.8) + 5); //**/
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
*}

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
//              tss_SP_C_ALW := 0; //**/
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

//                    tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
// 2008-11-18 : 현제 정상 급여에서 계산된 가족수당에 대해서 이미 산전후 휴가자들에 대하어 일할계산이 된 값을 다시 가져와서
// 다시 일할계산이 들어가면 금액에 차이가 발생하여 가족수당에 대한것은 제외키로 함.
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

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
//                    tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);
// 2008-11-20 보육수당을 정상급여에서 이미 일할계산을 했음에도 불구하고 소급에서 다시 일할계산을 할 필요가 없으므로 제외.(김준열)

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
            if (Copy(tsa_WK_OTH1_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_OTH1_TDT, 7, 2) <> '31') then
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
//                tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
// 2008-11-18 : 현제 정상 급여에서 계산된 가족수당에 대해서 이미 산전후 휴가자들에 대하어 일할계산이 된 값을 다시 가져와서
// 다시 일할계산이 들어가면 금액에 차이가 발생하여 가족수당에 대한것은 제외키로 함.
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

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
                if (Trim(tsa_WK_SUS_CLS) = '1301') and (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                begin
                    tss_HEALTH_ALW := 0;
                end;
{
                else
                begin
//                    tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);
// 2008-11-20 보육수당을 정상급여에서 이미 일할계산을 했음에도 불구하고 소급에서 다시 일할계산을 할 필요가 없으므로 제외.(김준열)
                end;
}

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
//                    tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
// 2008-11-18 : 현제 정상 급여에서 계산된 가족수당에 대해서 이미 산전후 휴가자들에 대하어 일할계산이 된 값을 다시 가져와서
// 다시 일할계산이 들어가면 금액에 차이가 발생하여 가족수당에 대한것은 제외키로 함.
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
                if (Trim(tsa_WK_SUS_FDT) = get_NextDay(tsa_WK_OTH1_TDT, '1')) then
                begin
//                tss_PYMT_BON := 0; //*02*/
                    tss_DUTY_ALW := 0; //*03*/
                    tss_JOB_ALW := 0; //*04*/
                    tss_TRT_ALW := 0; //*05*/
                    tss_PRTRT_ALW := 0; //*06*/
                    tss_TECH_ALW := 0; //*07*/
                    tss_MNTR_ALW := 0; //*08*/
                    tss_SPEC_ALW := 0; //*09*/
//              tss_SP_C_ALW := 0; //**/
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
                    tss_HEALTH_ALW := 0;
                    tss_OTH1_ALW := 0; //*대민업무지원비 *//
                end
                else if (Copy(tsa_WK_SUS_FDT, 1, 6) > Copy(tsa_WK_OTH1_TDT, 1, 6)) and (Copy(tsa_WK_SUS_FDT, 7, 2) <> '01') then
                begin
                     wk_day := StrToInt(Copy(tsa_WK_SUS_FDT, 7, 2)) - 1;
               //wk_day := day_between(DateToStr2(EndOfTheMonth(StrToDate2(PAY_DT))), tsa_WK_OTH1_TDT);

                     tot_day := 30;
                     prate := (wk_day / tot_day);
             //* 2번 방부터 26번 방까지 일할계산 */
//                    tss_PYMT_BON := cut_10(Trunc(tss_PYMT_BON * prate) + 5);
// 기본급은......상여쪽에서 먼저 구해서...상여를 계산한 후 일할계산 부분에서는 따로 계산하지 않기로 한다.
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
//                     tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW * prate) + 5);
// 2008-11-18 : 현제 정상 급여에서 계산된 가족수당에 대해서 이미 산전후 휴가자들에 대하어 일할계산이 된 값을 다시 가져와서
// 다시 일할계산이 들어가면 금액에 차이가 발생하여 가족수당에 대한것은 제외키로 함.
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

             //*보육수당 일할계산 항목으로 분류 2007-10-12 신정선         */
//                     tss_HEALTH_ALW := cut_10(Trunc(tss_HEALTH_ALW * prate) + 5);
// 2008-11-20 보육수당을 정상급여에서 이미 일할계산을 했음에도 불구하고 소급에서 다시 일할계산을 할 필요가 없으므로 제외.(김준열)
                     tss_TVAC_WKALW := cut_10(Trunc(tss_TVAC_WKALW * prate) + 5);
             //*명절근무수당         */

                end;
            end
            else if  (Trim(tsa_WK_SUS_CLS) = '1301') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_SUS_TDT, 7, 2) = '30') then
//                     or (Trim(tsa_WK_SUS_CLS) = '1311') and (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) and (Copy(tsa_WK_SUS_TDT, 7, 2) = '30') then
            begin
                tss_PYMT_BON := 0; //*02*/
                tss_DUTY_ALW := 0; //*03*/
                tss_JOB_ALW := 0; //*04*/
                tss_TRT_ALW := 0; //*05*/
                tss_PRTRT_ALW := 0; //*06*/
                tss_TECH_ALW := 0; //*07*/
                tss_MNTR_ALW := 0; //*08*/
                tss_SPEC_ALW := 0; //*09*/
//              tss_SP_C_ALW := 0; //**/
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
                tss_HEALTH_ALW := 0;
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
end;

procedure fn_calc_ilhal1_ja();
var
  tot_day, wk_day: Integer;
  prate: Real;
begin

   //* 급여월 총 일수 */
   tot_day := DayOf(EndOfTheMonth(StrToDate(Copy(PAY_YM,1,4)+'-'+Copy(PAY_YM,5,2)+'-01')));
   //* 일한일수 =  급여월 마지막 일 -  입사일   */
   wk_day := (tot_day - StrToInt(tem_IN_HOSPI_DD) + 1);

   tss_PYMT_BON  := cut_10(Trunc(tss_PYMT_BON / NOR_WORKING_DAYS  * wk_day));
   //*본봉                 */
   if tss_DUTY_ALW > 0 then
      tss_DUTY_ALW  := cut_10(Trunc(tss_DUTY_ALW / NOR_WORKING_DAYS  * wk_day));
{
   //*가족수당             */
   if tss_FAMLY_ALW > 0 then
      tss_FAMLY_ALW := cut_10(Trunc(tss_FAMLY_ALW / NOR_WORKING_DAYS * wk_day));
}
   //*장애인수당             */
   if tss_OTH5_ALW > 0 then
      tss_OTH5_ALW  := cut_10(Trunc(tss_OTH5_ALW / NOR_WORKING_DAYS  * wk_day));

   //*상여수당             */
   if tss_BNS_ALW > 0 then
      tss_BNS_ALW  := cut_10(Trunc(tss_BNS_ALW / NOR_WORKING_DAYS  * wk_day));

end;



procedure ListBoxAddString(nValue: string);
begin
    mListBox.Items.Add(nValue);
    mListBox.Refresh;
end;



{*----------------------------------------------------------------------------*
 *  인턴인지 확인                                                             *
 *----------------------------------------------------------------------------*}
function  fn_InternYn(): String;
var
  wADOQuery: TADOQuery;
begin
   Result := 'N';
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;

   with wADOQuery do
   begin
      try

         Sql.Clear;
         Sql.Text := '  SELECT ID, INTERN_YN    '
                   + '    FROM GAINSAMT         '
                   + '   WHERE ID = :ID         ';

         Parameters.ParamByName('ID').Value   := tsa_ID;
         Open;

         if RecordCount < 1 then
         begin
            wADOQuery.Destroy;
            exit;
         end;

         Result := Trim(FieldByName('INTERN_YN').AsString);

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('인턴여부 조회 Error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

end.


{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   일반직  급여계산   ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}

