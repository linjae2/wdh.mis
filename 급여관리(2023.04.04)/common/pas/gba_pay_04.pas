{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 급여계산처리 시간제                                 |
|    3. PROGRAM    명  : 월급여 계산 시간제                                  |
|    4. PROGRAM    ID  : gba_p_04.pc                                         |
|    5. 작   성    일  : 1999.04.29              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gba_p_01.def                             |
*****************************************************************************}
unit gba_pay_04;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB, DateUtils,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

const
//    TVAC_BASE_MN_S = 100000; //* 효도휴가비의 기준금액(小) = 30,000원  */
//    TVAC_BASE_MN_L = 200000; //* 효도휴가비의 기준금액(大) = 50,000원  */
    TVAC_BASE_MN_S = 150000; //* 효도휴가비의 기준금액(小) = 150,000원  */
    TVAC_BASE_MN_L = 250000; //* 효도휴가비의 기준금액(大) = 250,000원  */
    TVAC_BASE_MN = 400000; //* 효도휴가비의 기준금액 = 400,000원    */

function gba_Pay_calc04_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    iROW_CNT: Variant;
    ITEM_LIST: Variant;
    ispc_rate: string;
    ibns_kind: string;
    ikita1: string;
    ikita2: string;
    iid_wk: string): Integer;

function calc_month_sig_pay(): Integer;
function fn_get_sigan_tvac_bon(): Integer;
function fn_get_tvac_bon(): Integer;
procedure fn_get_jaejec_sig();
procedure fn_calc_sig_sudang();
procedure fn_calc_sig_gongje();
function fn_get_nngt_alw(): Integer; //통상야근수당 계산...
function fn_get_nngt_alw2(): Integer;

implementation
uses comfunc, pay, mutils,
    GBSALBCT, //* 급여기본정보 테이블               */
    GBPYNMMT, //* 급여항목금액 테이블               */
    GBCARECT, //* 의료보험금액 테이블               */
    GBTAXRAT, //* 급여세율 테이블                   */
    GBMAWULT, //* 마을금고 테이블                   */
    GBMOSALT; //* 월별 급여 테이블                  */

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 시간제 급여계산
 *----------------------------------------------------------------------------*}

function gba_Pay_calc04_proc(var oerrmsg: string;
    ipay_dt: string;
    ipay_cd: string;
    ijobtype1_cd: string;
    iROW_CNT: Variant;
    ITEM_LIST: Variant;
    ispc_rate: string;
    ibns_kind: string;
    ikita1: string;
    ikita2: string;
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
    arow_cnt := '';
    aid_calc := '';
    aspc_rate := '';
    abns_kind := '';
    akita1 := '';
    akita2 := '';
    aid_wk := '';

    apay_dt := ipay_dt;
    apay_cd := ipay_cd;
    ajobtype1_cd := ijobtype1_cd;
    arow_cnt := iROW_CNT;

    aspc_rate := ispc_rate;
    abns_kind := ibns_kind;
    akita1 := ikita1;
    akita2 := ikita2;
    aid_wk := iid_wk;

    PAY_DT := apay_dt;
    PAY_CD := apay_cd;
    JOBTYPE1_CD := ajobtype1_cd;
    ROW_CNT := arow_cnt;
    SPC_RATE := aspc_rate;
    BNS_KIND := abns_kind;
    KITA1 := akita1;
    KITA2 := akita2;
    ID_WK := aid_wk;

   //* 급여계산에 사용되는 변수를 모두 지운다 */
    clear_all_variables();

   //* 급여작업/기준일, 근태기준일을 구한다. */
    if (get_last_pay_working_day() = FAILURE) then
    begin
        Result := 99;
        oerrmsg := '급여작업/기준일, 근태기준일 구하기 오류입니다.';
        Exit;
    end;

   //printf("\n 갯수1  Count = %d, ROW_CNT = %s",count, ROW_CNT.arr);
    count := StrToInt(ROW_CNT);
   //printf("\n 갯수2  Count = %d, ROW_CNT = %s",count, ROW_CNT.arr);

    if (count > 0) then //**일부 급여계산**/
    begin
      //* 개인번호 갯수 만큼 루프를 돌린다 */
        for i := 0 to count - 1 do
        begin
            ID_CALC := ''; //    개인번호 clear      */
            ID_CALC := Copy(ITEM_LIST[i], 1, 5); //작업할 개인번호*/

         {*----------------------------------------------------------------*
         *  시간제 급여계산 MAIN 모듈                                      *
         *----------------------------------------------------------------*}
            i_CALC_CNT := count; //*부분계산이면 i_CALC_CNT가 0보다 커진다.*/

            fail_sum := calc_month_sig_pay();
        end;
    end
    else //**전체 급여계산**/
    begin
        ID_CALC := ''; //    개인번호 clear      */

        clear_exist_total_data();

        fail_sum := calc_month_sig_pay();
    end;

    oerrmsg := IntToStr(fail_sum) + ' 건 저장 실패';

   //*    exit(0);  어떤 값을 리턴할 지는 더 생각하여야 함.*/
    result := g_error;

end;

{*----------------------------------------------------------------------------*
 *    급여계산                                                                *
 *----------------------------------------------------------------------------*}

function calc_month_sig_pay(): Integer;
var
    i_sum, fail_cnt: Integer;
    wADOQuery: TADOQuery;
    sSql, FDate: string;
    wRc: Integer;
begin
    Result := 0;
    i_sum := 0;

    fail_cnt := 0;

    FDate := Get_Pay_Before_Month(FPAY_DT);

    i_sum := fn_get_workid1();

    if (i_sum = 0) then //*  급여계산 대상자가 없다면  */
    begin
        result := FAILURE;
        Exit;
    end;

   {*-----------------------------------------------------------------------
       급여기본정보 TABLE을 읽는다.
   -------------------------------------------------------------------------*}
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := 'SELECT  /*+ rule */          ' +
                '        ID              ,    ' + //*P     개인번호                */
                '        JOBTYPE_CD      ,    ' + //*      직종코드                */
                '        NM              ,    ' + //*      성명                    */
                '        SSN             ,    ' + //*      주민등록번호            */
                '        JOBTYPE1_CD     ,    ' + //*      직종구분                */
                '        POSRK_CD        ,    ' + //*      직급코드                */
                '        NEW_PYSTEP      ,    ' + //*      최신호봉                */
                '        OLD_PYSTEP      ,    ' + //*      구호봉                  */
                '        CU_DUTY_CD      ,    ' + //*      현재직책코드            */
                '        COST_UNT_CD     ,    ' + //*      책임회계단위코드        */
                '        PYSTEP_DT       ,    ' + //*      현호봉승급기준일자      */
                '        IN_HOSPI_DT     ,    ' + //*      입사일자                */
                '        ENTR_CLS_CD     ,    ' + //*      발령구분코드            */
                '        OLD_ID          ,    ' + //*      이전개인번호            */
                '        RINSU_CP        ,    ' + //*      단체퇴직보험가입회사    */
                '        RINSU_NO        ,    ' + //*      단체퇴직보험가입번호    */
                '        RET_PEN_CP      ,    ' + //*      퇴직연금가입회사        */
                '        RET_PEN_NO      ,    ' + //*      퇴직연금가입번호        */
                '        PYBON_CLS       ,    ' + //*      급상여처리구분          */
                '        OTH_CLS         ,    ' + //*      기타처리구분            */
                '        SPSE            ,    ' + //*      배우자                  */
                '        DTAX_SPRT       ,    ' + //*      세공제부양가족          */
                '        SPRT            ,    ' + //*      부양가족                */
                '        ROLD_SPRT       ,    ' + //*      경로부양                */
                '        CRIPPLE         ,    ' + //*      장애자                  */
                '        F_HUSEH         ,    ' + //*      여자세대주              */
                '        NO_HOUSE        ,    ' + //*      무주택                  */
                '        DINCME_D        ,    ' + //*      맞벌이공제구분          */
                '        SPARE_1         ,    ' + //*      예비1                   */
                '        SPARE_2         ,    ' + //*      예비2                   */
                '        DUTY_ALWCD      ,    ' + //*      직책수당코드            */
                '        TECH_ALWCD      ,    ' + //*      기술수당코드            */
                '        MNTR_ALWCD      ,    ' + //*      출납수당코드            */
                '        SPEC_ALWCD      ,    ' + //*      별정수당코드            */
                '        SP_C_ALWCD      ,    ' + //*      별정직책수당코드        */
                '        SP_P_ALWCD      ,    ' + //*      별정업무보조수당코드    */
                '        SP_E_ALWCD      ,    ' + //*      별정전문직수당코드      */
                '        AUDT_ALWCD      ,    ' + //*      감사수당코드            */
                '        SEC_ALWCD       ,    ' + //*      비서수당코드            */
                '        LDR_ALWCD       ,    ' + //*      반장수당코드            */
                '        FXMN_ALWCD      ,    ' + //*      정액수당코드            */
                '        DNGR_ALWCD      ,    ' + //*      위험수당코드            */
                '        DWOO_ALWCD      ,    ' + //*      대우수당코드            */
                '        PRMT_ALWCD      ,    ' + //*      업무보조비코드          */
                '        OTH1_ALWCD      ,    ' + //*      기타수당코드1           */
                '        OTH2_ALWCD      ,    ' + //*      기타수당코드2           */
                '        OTH3_ALWCD      ,    ' + //*      기타수당코드3           */
                '        OTH4_ALWCD      ,    ' + //*      기타수당코드4           */
                '        OTH5_ALWCD      ,    ' + //*      기타수당코드5           */
                '        UNFEE_DEDCD     ,    ' + //*      노조회비코드            */
                '        DON_DEDCD       ,    ' + //*      기숙사비코드            */
                '        LFUND_DEDCD     ,    ' + //*      장기발전기금코드        */
                '        ASCN_DEDCD      ,    ' + //*      협회비코드              */
                '        HAMSU_DEDCD     ,    ' + //*      함수회비코드            */
                '        PARKI_DEDCD     ,    ' + //*      주차요금코드            */
                '        BNKLN_DEDCD     ,    ' + //*      은행대출금코드          */
                '        TENI_DEDCD      ,    ' + //*      테니스회비코드          */
                '        DOCT_DEDCD      ,    ' + //*      의국회비코드            */
                '        IMMI_DEDCD      ,    ' + //*      내과임상공제코드        */
                '        OTH1_DEDCD      ,    ' + //*      기타공제코드1           */
                '        OTH2_DEDCD      ,    ' + //*      기타공제코드2           */
                '        OTH3_DEDCD      ,    ' + //*      기타공제코드3           */
                '        OTH4_DEDCD      ,    ' + //*      기타공제코드4           */
                '        OTH5_DEDCD      ,    ' + //*      기타공제코드5           */
                '        MIDDLE_CLS      ,    ' + //*      중학학자금구분          */
                '        HIGH_CLS        ,    ' + //*      고교학자금구분          */
                '        UNIV_FEE        ,    ' + //*      대학학자금              */
                '        WK_ABS_CLS      ,    ' + //*      근태예비                */
                '        WK_CUT_CLS      ,    ' + //*      근태감봉구분            */
                '        WK_CUT_FDT      ,    ' + //*      근태감봉시작일자        */
                '        WK_CUT_TDT      ,    ' + //*      근태감봉종료일자        */
                '        WK_SIC_CLS      ,    ' + //*      근태병가구분            */
                '        WK_SIC_FDT      ,    ' + //*      근태병가시작일자        */
                '        WK_SIC_TDT      ,    ' + //*      근태병가종료일자        */
                '        WK_SUS_CLS      ,    ' + //*      근태휴직구분            */
                '        WK_SUS_FDT      ,    ' + //*      근태휴직시작일자        */
                '        WK_SUS_TDT      ,    ' + //*      근태휴직종료일자        */
                '        WK_EDU_CLS      ,    ' + //*      근태연수구분            */
                '        WK_EDU_FDT      ,    ' + //*      근태연수시작일자        */
                '        WK_EDU_TDT      ,    ' + //*      근태연수종료일자        */
                '        WK_PA_CLS       ,    ' + //*      근태파견구분            */
                '        WK_PA_FDT       ,    ' + //*      근태파견시작일자        */
                '        WK_PA_TDT       ,    ' + //*      근태파견종료일자        */
                '        PA_PL_CLS       ,    ' + //*      파견지구분              */
                '        WK_SSP_CLS      ,    ' + //*      근태정직구분            */
                '        WK_SSP_FDT      ,    ' + //*      근태정직시작일자        */
                '        WK_SSP_TDT      ,    ' + //*      근태정직종료일자        */
                '        WK_OTH1         ,    ' + //*      근태기타근태코드1       */
                '        WK_OTH1_FDT     ,    ' + //*      근태기타1시작일자       */
                '        WK_OTH1_TDT     ,    ' + //*      근태기타1종료일자       */
                '        WK_OTH2         ,    ' + //*      근태기타근태코드2       */
                '        WK_OTH3         ,    ' + //*      근태기타근태코드3       */
                '        OT_HOL_WK       ,    ' + //*      특근휴근일수            */
                '        OT_OVR_TM       ,    ' + //*      특근시간외근무시간      */
                '        OT_NGT_TM       ,    ' + //*      특근야간근무시간        */
                '        OT_NORMAL       ,    ' + //*      특근통상야근            */
                '        OT_PTM_WTM      ,    ' + //*      특근시간제근무시간      */
                '        OT_PTM_OTM      ,    ' + //*      특근시간제시간외시간    */
                '        OT_TM1          ,    ' + //*      특근명절근무시간        */
                '        OT_TM2          ,    ' + //*      특근시간제주휴일시간    */
                '        OT_TM3          ,    ' + //*      특근기타시간3           */
                '        OT_TM4          ,    ' + //*      특근기타시간4           */
                '        ABS_DAYS        ,    ' + //*      결근일수                */
                '        OTH_PY1         ,    ' + //*      기타지급1               */
                '        OTH_PY2         ,    ' + //*      기타지급2               */
                '        TEEN_FEE        ,    ' + //*      중고학자금              */
                '        TEACH_NO        ,    ' + //*      교원공제번호            */
                '        TEACH_NUM       ,    ' + //*      교원공제구좌수          */
                '        TEACH_MN        ,    ' + //*      교원공제금              */
                '        TEACH_LND       ,    ' + //*      교원공제대출금          */
                '        NPEN_MONY       ,    ' + //*      국민연금                */
                '        NPEN_GRCD       ,    ' + //*      국민연금등급코드        */
                '        NPEN_DCSN       ,    ' + //*      국민연금결정액          */
                '        OTH_D_MN1       ,    ' + //*      기타공제금액1           */
                '        OTH_D_MN2       ,    ' + //*      기타공제금액2           */
                '        DEPOSIT         ,    ' + //*      정산예치금              */
                '        CAREINS_NO      ,    ' + //*      의료보험증번호          */
                '        PY_BNK_CD1      ,    ' + //*      지급은행코드1           */
                '        PY_BOOK_1       ,    ' + //*      급여이체통장번호1       */
                '        PY_BNK_CD2      ,    ' + //*      지급은행코드2           */
                '        PY_BOOK_2       ,    ' + //*      급여이체통장번호2       */
                '        B_RATE          ,    ' + //*      상여지급율              */
                '        RET_M_NY        ,    ' + //*      퇴직금중간정산일자      */
                '        RET_DT          ,    ' + //      퇴직일자                //
                '        WOBO_MN         ,     ' + //      퇴직일자                //
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
                '   isnull(NEWSTAFF_YN,''N'') NEWSTAFF_YN                    ' + //      신규직원 기본급 91.2%반영을                //
////신규직원 기본급 91.2%반영을 위해-end
                'FROM  GBSALBCT                    ' +
                'WHERE  JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''  ' +
            //             '  and  COST_UNT_CD != ''BOH''        '+
            '  and  ID  =  ISNULL( LTRIM(RTRIM(''' + ID_CALC + ''')), ID )  ' +
            //'  and  ISNULL( LTRIM(RTRIM(RET_DT)), '''+PAY_DT+''' ) <= '''+FPAY_DT+''' '+
            '  and   (RET_DT IS NULL OR (RET_DT >= ' + '''' + Trim(FDate) + ''' and RET_DT <= ' + '''' + Trim(PAY_DT) + ''')) ' +
         // '  and   OT_PTM_WTM <> 0                                                                                             ' +
         //'  and   (RET_DT IS NULL OR (RET_DT >= ' + '''' + Trim(FDate) + ''' and RET_DT <= ' + '''' + Trim(FPAY_DT) +
            'order by ID ';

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

         //* 마감처리가 되었는지 여부판단 */
            if (find_end_cls(tsa_ID) = TRUE) then
            begin
                Next;
                continue;
            end;

         //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
            if (i_CALC_CNT > 0) then //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
            begin
                clear_exist_personal_data();
            end;

            if (Copy(KITA1, 1, 1) = '5') or
                (Copy(KITA1, 1, 1) = '6') then //***---  명절휴가비만 지급할 시  ---***/
            begin
                tmo_TVAC_BON := fn_get_sigan_tvac_bon();
                tsa_OT_NORMAL := 0;
            end

            else
            begin
                fn_calc_sig_sudang();

                fn_calc_sig_gongje();

            //*  고용보험 계산에 포함되는 지급금액을 모두 더하고, 고용보험료,등급을 계산한다.  */
                tmo_EMP_INS := fn_get_emp();

            end;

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
                tmo_SP_P_ALW + //*별정업무보조수당             */
                tmo_ONWTCH_MN + //*당직비
                tmo_TRA_SPRT_ALW +
                tmo_HEALTH_ALW + //보육수당
                tmo_COO_TRT_ALW + //* 야간가산금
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

                

            if (fn_update_pay() <> SUCCESS) then //*계산내역 저장. 실패값은 + 시킨다.*/
                Inc(fail_cnt);

            Application.ProcessMessages;
            Next;
        end; //* end of while- 모든 해당직원의 급여를 계산한다. */

    end;
    wADOQuery.Destroy;

    Result := fail_cnt;
end;


///통상야근 수당 계산.....

function fn_get_nngt_alw(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
    Old_Temp: LongInt;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000;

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


function fn_get_nngt_alw2(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
    Old_Temp: LongInt;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add(' SELECT A.ID,A.NM,A.POSRK_CD,A.JOBTYPE_CD,A.COST_UNT_CD,A.DEPT_CD,B.ITM_MN,A.RET_DTE FROM GAINSAMT A ,GBPYNMMT B ');
            Sql.Add(' WHERE A.ID = ' + QuotedStr(tsa_ID) + ' ');
            Sql.Add('   AND B.ITM_LAR_CD = ''EA''   ');
            Sql.Add('   AND A.POSRK_CD *= B.ITM_SMA_CD ');
            Open;
            i_FTMP1 := FieldByName('ITM_MN').AsInteger;
            wADOQuery.Destroy;
        except
            on E: Exception do
            begin
                i_NTMP1 := 0;
                wADOQuery.Destroy;
                Exit;
            end;
        end;
    end;

    //* 통상야간근무시간이 있다면 */
    if (tsa_OT_NORMAL > 0) then
    begin
        i_NTMP1 := Trunc(tsa_OT_NORMAL * (i_FTMP1 * 0.5));
        i_NTMP1 := KRound(i_NTMP1);
    end;
    i_return := i_NTMP1;

    Result := i_return;
end;




{*----------------------------------------------------------------------------*
 *    시간제 수당　산정                                                       *
 *----------------------------------------------------------------------------*}

procedure fn_calc_sig_sudang();
var
    i_wk_tm: Integer;
begin
    i_wk_tm := 0; //* 시간제의 시간외 시간 합계 */
    i_NTMP1 := 0; //* 직무급본봉 산정용 변수 */
    i_NTMP2 := 0; //* 주휴일시간 계산용 변수 */

   //*-- 별정수당 산정 --*/
    if (Length(tsa_SPEC_ALWCD) > 0) then
    begin
        tmo_SPEC_ALW := fn_get_pynmmt('SD', tsa_SPEC_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
//1.별정수당
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_TECH_ALW := KRound(Trunc(tmo_SPEC_ALW * 0.912))
          else
             tmo_SPEC_ALW := tmo_SPEC_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end
    end;
{
   //*-- 별정(직책)수당 산정 --*/
    if (Length(tsa_SP_C_ALWCD) > 0) then
    begin
        tmo_SP_C_ALW := fn_get_pynmmt('S2', tsa_SP_C_ALWCD);
    end;

   //*-- 별정(업무보조)수당 산정 --*/
    if (Length(tsa_SP_P_ALWCD) > 0) then
    begin
        tmo_SP_P_ALW := fn_get_pynmmt('S3', tsa_SP_P_ALWCD);
    end;
}

        //2006-09-08 수정
    if Trim(SP_C_KIND) = '1' then
    begin
        tmo_SP_C_ALW := fn_get_pynmmt('EG', 'M4'); //*    업무지원비  */
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
//2.업무지원비
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_SP_C_ALW := KRound(Trunc(tmo_SP_C_ALW * 0.912))
          else
             tmo_SP_C_ALW := tmo_SP_C_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

        // 2008-08-08 단시간근무자 I 은 175,000 으로 월할계산형태로 돌아가야 한다.
//********** 추가로직 2007-08-10 업무지원비의 경우 가계지원비랑 동일한 로직으로 휴직 및 입사자에 대한 제한이 있다.***************//
        if (Trim(tsa_WK_SUS_CLS) = '1301') or (Trim(tsa_WK_SUS_CLS) = '1311') then
        // 간병휴직도 포함할것 (D3802 발생...2007-06-11 수정)
        begin
          if (Copy(tsa_WK_SUS_TDT, 1, 6) = Copy(PAY_DT, 1, 6)) then
          begin
//            if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 8))) < 15 then
            if (StrToInt(Copy(PAY_DT, 7, 2)) - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 2)) + 1) < 15 then
                tmo_SP_C_ALW := 0
            else
                tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
          end
          else if Copy(tsa_WK_SUS_TDT, 1, 6) = PAY_YM_1 then //* 전월 입사자     */
          begin
         //if (tem_IN_HOSPI_DD > '17') then //* 3일 이후 입사자 */
//            if (17 - StrToInt(Copy(tsa_WK_SUS_TDT, 7, 8))) < 16 then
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
         //* 전전월 입사자   */
          begin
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
           //* 입사년월이 급여지급월과 같을 때*/
            begin
           //if (tem_IN_HOSPI_DD > '17') then //* 입사일자가 3일 이후인 경우*/
                if (StrToInt(Copy(PAY_DT, 7, 2)) - StrToInt(tem_IN_HOSPI_DD) + 1) < 15 then
                    tmo_SP_C_ALW := 0
                else
                    tmo_SP_C_ALW := Trunc(tmo_SP_C_ALW / 3);
            end
            else if (tem_IN_HOSPI_YM = PAY_YM_1) then //* 전월 입사자     */
            begin
           //if (tem_IN_HOSPI_DD > '17') then //* 3일 이후 입사자 */
                if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
                begin
                    if (StrToInt(Copy(PAY_DT, 7, 2))) < 15 then
                    begin
                       tmo_SP_C_ALW := 0;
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
            else if (tem_IN_HOSPI_YM = PAY_YM_2) then
           //* 전전월 입사자   */
            begin
                if (StrToInt(tem_IN_HOSPI_DD)) > 16 then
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
        end;
    end;


    if (tsa_JOBTYPE1_CD = '1') or (tsa_JOBTYPE1_CD = '2') then //일반직,전공의
        tmo_SP_P_ALW := fn_get_pynmmt('EG', 'M2'); //*    업무연구수당  */
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
//3.일반직,전공의
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_SP_P_ALW := KRound(Trunc(tmo_SP_P_ALW * 0.912))
          else
             tmo_SP_P_ALW := tmo_SP_P_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

    //tmo_HEALTH_ALW := fn_get_pynmmt('EG', 'M3'); //*    보육수당  */

   //*-- 별정(전문직)수당 산정 --*/
    if (Length(tsa_SP_E_ALWCD) > 0) then
    begin
        tmo_SP_E_ALW := fn_get_pynmmt('S4', tsa_SP_E_ALWCD);
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
//4.별정(전문직)수당 산정
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_SP_E_ALW := KRound(Trunc(tmo_SP_E_ALW * 0.912))
          else
             tmo_SP_E_ALW := tmo_SP_E_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

    end;

    if (Copy(tsa_SPEC_ALWCD, 1, 1) = '7') or
        (Copy(tsa_SPEC_ALWCD, 1, 1) = '6') then
    begin

        i_wk_tm := Trunc(tsa_OT_PTM_WTM + tsa_OT_PTM_OTM);

      (*    //20040904 신정선 확인...
              if ( Copy( tsa_SPEC_ALWCD,1,1) = '7') then
              begin
                  if ( i_wk_tm < 150 ) then
                      tmo_SPEC_ALW := ( i_wk_tm * 400 ) ;
              end
              else
              begin
                  if ( i_wk_tm < 150 ) then
                      tmo_SPEC_ALW := ( i_wk_tm * 1660 );
             end;
      *)
    end;

   //*-- 직무급본봉　산정 --*/
    i_NTMP1 := fn_get_pynmmt('EA', tsa_POSRK_CD);
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
//5.직무급본봉　산정
          if tsa_NEWSTAFF_YN ='Y' then
             i_NTMP1 := KRound(Trunc(i_NTMP1 * 0.912))
          else
             i_NTMP1 := i_NTMP1  ;
////신규직원 기본급 91.2%반영을 위해-end


    if (tsa_OT_PTM_WTM > 0) then
    begin
        tmo_PTM_PTMPY := Trunc(i_NTMP1 * tsa_OT_PTM_WTM);
    end;

   //*시간제는 특근시간제주휴일시간으로 계산함 - 시간제시급에 합치지 않고 휴일근무수당에 넣어야 함 99.06.01*/
    if (tsa_OT_TM2 > 0) then
    begin
        tmo_HOLI_ALW := (i_NTMP1 * tsa_OT_TM2);
    end;

   //*-- 시간제 시간외수당　산정 --*/
    if (tsa_OT_PTM_OTM > 0) then
    begin
        tmo_PTM_OTPY := Trunc(i_NTMP1 * tsa_OT_PTM_OTM * 1.5);
        tmo_PTM_OTPY := cut_10(tmo_PTM_OTPY + 5);
    end;
   //보건수당
   //20051003 보건수당 여자에 한해서 무저건 지급한다.  25000
    if (Copy(Trim(tsa_SSN), 7, 1) = '2') then
        tmo_OTH2_ALW := 25000;

    if tsa_OT_PTM_WTM = 0 then
        tmo_OTH2_ALW := 0;    

   //tmo_OTH2_ALW := tsa_WOBO_MN;
    tmo_DNGR_ALW := Trunc(tsa_OT_PTM_WTM * 250);

   //*-- 효도휴가비 BEGIN --*/
    if (Copy(KITA1, 1, 1) = '3') or
        (Copy(KITA1, 1, 1) = '4') then
    begin
        tmo_TVAC_BON := fn_get_sigan_tvac_bon();
    end;
    tmo_NORMAL_SAL := tmo_PYMT_BON + //* 100%본봉     */
        tmo_DUTY_ALW + //* 직책수당     */
        tmo_TECH_ALW + //* 기술수당     */
        tmo_DWOO_ALW + //대우.... 20050914일 추가
        tmo_AUDT_ALW + //감사
        tmo_MNTR_ALW + //* 출납수당     */
        tmo_SPEC_ALW + //* 별정수당     */
        tmo_LTERM_ALW + //* 장기근속수당 */
        tmo_LVSPRT_ALW + //* 가계보조수당 */
        tmo_PRTRT_ALW + //* 지정진료수당   -- 20050318 추가요청
        tmo_PROF_RSRCH + //* 선택 진료 연구비..
        tmo_MEAL_SPRT_M + //* 급식보조비   */
        tmo_TRAF_SPRT_M + //* 교통보조비   */
        tmo_DNGR_ALW; //* 위험수당     */

   /// 통상야근 수당 적용 ....2006-05-04 신샘 확인 ==> 2006-08-03 변경 확인
    tmo_NNGT_ALW := fn_get_nngt_alw2();
////2009 시스템개선요청서-3233 (2009.12.23)
////신규직원 기본급 91.2%반영을 위해-start
//6.통상야근
          if tsa_NEWSTAFF_YN ='Y' then
             tmo_NNGT_ALW := KRound(Trunc(tmo_NNGT_ALW * 0.912))
          else
             tmo_NNGT_ALW := tmo_NNGT_ALW  ;
////신규직원 기본급 91.2%반영을 위해-end

end;

{*----------------------------------------------------------------------------*
 *  단시간제 명절휴가비 계산처리 SECTION                                      *
 *----------------------------------------------------------------------------*}

function fn_get_sigan_tvac_bon(): Integer;
var
    i_return: Integer;
    sGString, slDte: string;
begin
    i_return := 0;

    if (Copy(KITA1, 1, 1) = '3') or
        (Copy(KITA1, 1, 1) = '4') then
    begin
{    
      //* 당월　3일　이후　입사자　ZERO */
        if (Copy(tsa_IN_HOSPI_DT, 1, 6) = PAY_YM) then //* 입사년월이 급여지급월과 같을 때*/
            i_return := 0
            //* 전월　3일　이후　입사자　3분의 1 */
        else if (Copy(tsa_IN_HOSPI_DT, 1, 6) = PAY_YM_1) then //* 전월 입사자     */
            i_return := TVAC_BASE_MN_S
            //* 전전월　3일　이후　입사자　3분의 2 */
        else if (Copy(tsa_IN_HOSPI_DT, 1, 6) > PAY_YM_2) then //* 전전월 입사자   */
        begin
            i_return := TVAC_BASE_MN_S
        end
        else
            i_return := TVAC_BASE_MN_L;
}
        slDte := '';
        if Trim(tsa_RET_DT) <> '' then
            slDte := tsa_RET_DT
        else
            slDte := PAY_DT;

{
        sGString := IntToStr(Trunc(StrToInt(Get_Wrok_Year(tsa_IN_HOSPI_DT, slDte)) / 12)); // 재직기간 계산...
        if StrToInt(sGString) = 0 then
        begin
            sGString := IntToStr(MonthsBetween(StrToDateTime(insertBar(tsa_IN_HOSPI_DT)), StrToDateTime(insertBar(slDte))));
         //Showmessage(sGString);
            if StrToInt(sGString) >= 3 then
                i_return := TVAC_BASE_MN_L
            else
                i_return := TVAC_BASE_MN_S
        end
        else
            i_return := TVAC_BASE_MN_L;
}


        sGString := Get_Wroking_DAY(tsa_IN_HOSPI_DT, slDte); // 재직기간 계산...
        if StrToInt(sGString) >= 90 then
        begin
            i_return := TVAC_BASE_MN_L;
        end
        else
        begin
            i_return := TVAC_BASE_MN_S;
        end;

        if (tsa_RET_DT <> '') AND (tsa_RET_DT < PAY_DT) then
        begin
            i_return := 0;
        end;

    end;
    if (Copy(KITA1, 1, 1) = '5') or
        (Copy(KITA1, 1, 1) = '6') then
    begin
        slDte := '';
        if Trim(tsa_RET_DT) <> '' then
            slDte := tsa_RET_DT
        else
            slDte := PAY_DT;

{
        sGString := IntToStr(Trunc(StrToInt(Get_Wrok_Year(tsa_IN_HOSPI_DT, slDte)) / 12)); // 재직기간 계산...
        if StrToInt(sGString) = 0 then
        begin
            sGString := IntToStr(Get_Wrok_Month(tsa_IN_HOSPI_DT, slDte)); // 재직기간 계산...
         //Showmessage(sGString);
            if Get_Wrok_Month(tsa_IN_HOSPI_DT, slDte) >= 3 then
                i_return := TVAC_BASE_MN_L
            else
                i_return := TVAC_BASE_MN_S
        end
        else
            i_return := TVAC_BASE_MN_L;
}

        sGString := Get_Wroking_DAY(tsa_IN_HOSPI_DT, slDte); // 재직기간 계산...
        if StrToInt(sGString) >= 90 then
        begin
            i_return := TVAC_BASE_MN_L;
        end
        else
        begin
            i_return := TVAC_BASE_MN_S;
        end;

        if (tsa_RET_DT <> '') AND (tsa_RET_DT < PAY_DT) then
        begin
            i_return := 0;
        end;
    end;

////2009 시스템개선요청서-3233 (2009.12.22)
////신규직원 기본급 91.2%반영을 위해-start
          if tsa_NEWSTAFF_YN ='Y' then
             i_return := KRound(Trunc(i_return * 0.912))
          else
             i_return := i_return  ;
////신규직원 기본급 91.2%반영을 위해-end
    Result := i_return;

end;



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
 *  시간제  각종　공제액　계산처리 SECTION                                    *
 *----------------------------------------------------------------------------*}

procedure fn_calc_sig_gongje();
begin
   //의료보험
   //tmo_CAREINS_MN := fn_get_care();
    tmo_CAREINS_MN := tsa_SPARE_2;
   //국민연금
    tmo_NPEN_MONY := tsa_NPEN_MONY;
   //tmo_NPEN_MONY := fn_get_gugmin();
    tmo_OTH_D_MN1 := tsa_OTH_D_MN1;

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

    if Trim(fn_get_PYS_OT(tsa_ID, PAY_DT)) <> '' then
    begin
        if tsa_WOBO_MN <> 0 then //20050503 - 보건수당 지급된 사람에 대해서만 생유공제를 까는것으로 확인 ... 필
            tmo_OTH_D_MN2 := 25000
        else
            tmo_OTH_D_MN2 := 0;
    end;
   //*  재형저축(근로자장기저축)불입액 공제   */
    fn_get_jaejec_sig();

end;

{*----------------------------------------------------------------------------*
 *   재형저축공제금액을  계산 ( 저축 master )                                 *
 *----------------------------------------------------------------------------*}

procedure fn_get_jaejec_sig();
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
            sSql := 'SELECT COUNT(*)  FROM GBJAEHYT   ' +
                'WHERE ID = :tsa_ID         ';

            Sql.Add(sSql);
            Parameters.ParamByName('tsa_ID').Value := tsa_ID;

            Open;
            i_NTMP3 := Fields[0].AsInteger;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
                ShowMessage('재형저축 공제에 등록 체크 오류' + #13#10 + '[' + E.Message + ']');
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
        with wADOQuery do
        begin
            try
                Close;
                Sql.Clear;
                sSql := ' SELECT COUNT(*) FROM GBJAEHYT ' +
                    ' WHERE ID = :tsa_ID           ' +
                    '   AND ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''  ' +
                    '   AND SUBSTRING(EDT,1,6) <= :PAY_YM                 ';

                Sql.Add(sSql);
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                Parameters.ParamByName('PAY_YM').Value := PAY_YM;

                Open;
                i_NTMP4 := Fields[0].AsInteger;
            except
                on E: Exception do
                begin
                    wADOQuery.Destroy;
                    ShowMessage('이번달을 포함한 이전에 종료되는 저축이 하나라도 있는 자 체크 오류' + #13#10 + '[' +
                        E.Message + ']');
                    Exit;
                end;
            end;
        end;

      //* 위의 SQL문으로 "이번달을 포함한 이전에 종료되는 저축이 하나라도 있는 자"를 구하여 종료구분에 "Y"로 setting */
        if (i_NTMP4 > 0) then
        begin
            with wADOQuery do
            begin
                try
                    Close;
                    wRc := begin_work(wADOQuery);
                    sSql := 'UPDATE GBJAEHYT           ' +
                        ' SET END_CLS = ''Y''      ' +
                        'WHERE ID = :tsa_ID        ' +
                        '  AND ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''    ' +
                        '  AND SUBSTRING(EDT,1,6) <= :PAY_YM ';

                    Sql.Add(sSql);
                    Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                    Parameters.ParamByName('PAY_YM').Value := PAY_YM;
                    ExecSql;

                    wRc := commit_work(wADOQuery);
                except
                    on E: Exception do
                    begin
                        wRc := rollback_work(wADOQuery);
                        wADOQuery.Destroy;
                        ShowMessage('재형저축 종료구분 UPDATE ERROR' + #13#10 + '[' + E.Message + ']');
                        Exit;
                    end;
                end;
            end;
        end;

      //* 종료구분에 'Y'로 셋팅되지 않은 자의 재형저축,장기저축을 읽는다. */
        with wADOQuery do
        begin
            try
                Close;
                Sql.Clear;
                sSql := 'SELECT SUM( CASE SVG_CLS WHEN ''1'' THEN ISNULL(MN_PY_MONY,0)                  ' +
                    '                         WHEN ''3'' THEN ISNULL(MN_PY_MONY,0) ELSE 0 END ),    ' +
                    '       SUM( CASE SVG_CLS WHEN ''2'' THEN ISNULL(MN_PY_MONY,0) ELSE 0 END )     ' +
                    '  FROM  GBJAEHYT                                                               ' +
                    ' WHERE  ID = :tsa_ID                                                           ' +
                    '   AND  ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''    ';

                Sql.Add(sSql);
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;

                Open;
                i_NTMP1 := Fields[0].AsInteger;
                i_NTMP2 := Fields[1].AsInteger;
            except
                on E: Exception do
                begin
                    wADOQuery.Destroy;
                    ShowMessage('종료구분에 ''Y''로 셋팅되지 않은 자의 재형저축,장기저축을 읽는다 오류' + #13#10 + '[' +
                        E.Message + ']');
                    Exit;
                end;
            end;
        end;
        tmo_JAEH_SVG := i_NTMP1;
        tmo_WKER_SVG := i_NTMP2;

      //*★★★ 재형저축 테이블의 연간불입액(불입총액)을 변경시킴. ★★★*/
      //*★★★  - 개시일과 급여지급일 사이의 개월수 * 월불입액을 연간불입액으로 하되,
      //            개시일을 구할 때는 날짜를 해당월의 '01'일로     ★★★*/
        with wADOQuery do
        begin
            try
                Close;
                wRc := begin_work(wADOQuery);
                sSql := 'UPDATE  GBJAEHYT           ' +
                    'SET  YR_PY_MONY = DATEDIFF(DAY, CONVERT(DATE,SUBSTRING( PY_SDT,1,6)||''01'',112),CONVERT(DATE,SUBSTRING(:PAY_DT,1,6)||''01'',112))            ' +
                    '                          * ( :tmo_JAEH_SVG + :tmo_WKER_SVG )            ' +
                    'WHERE  ID = :tsa_ID      ' +
                    '  AND  ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''      ';

                Sql.Add(sSql);
                Parameters.ParamByName('PAY_DT').Value := PAY_DT;
                Parameters.ParamByName('tmo_JAEH_SVG').Value := tmo_JAEH_SVG;
                Parameters.ParamByName('tmo_WKER_SVG').Value := tmo_WKER_SVG;
                Parameters.ParamByName('tsa_ID').Value := tsa_ID;
                ExecSql;
                wRc := commit_work(wADOQuery);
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
    end;
    wADOQuery.Destroy;
end;

{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   시간제  급여계산   ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}
end.

