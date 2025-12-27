unit gbs_p_ja_06;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

const
   NOR_WORKING_TIME   = 8;
   NOR_WORKING_DAYS   = 30;
//   WORKINGTIMEMONTH   = 209;
   WORKINGTIMEMONTH   = 184;
   MAX_FAMILY         = 5;


function gbs_calc06_proc_ja(var oerrmsg: string;
                                ipay_dt: string;
                                ipay_cd: string;
                                ijobtype1_cd: string;
                                ROW_CNT: Variant;
                                ITEM_LIST: Variant;
                                ispc_rate: string;
                                ikita1: string;
                                ikita2: string;
                                iid_wk: string): Integer;

function calc_month_pay(): Integer;

function fn_get_BONBONG_ja(): Integer;   // 본봉 : 기본급


function fn_get_tvac_bon1_ja(): Integer;
function fn_get_stvac_bon1_ja(): Integer;

function  fn_get_norsal(): Integer;      // 연봉테이블 조회

procedure calc_pay_in_all_ja();          // 급여지급항목계산

procedure Proce_calc_kita_ja();

function  fn_calc_bonus_ja(): Integer;   // 상여금 계산


implementation

uses comfunc, pay, DateUtils, GBSASOCT,
     //급여 헤더파일
    GBNPENCT, GBCARECT, GBJAEHYT, GBPYNMMT, GBSALBCT, GBSPALHT, GBTAXRAT, GBMAWULT, GBMOSALT,
     //안사 헤더파일
    GAAPOINT;


function gbs_calc06_proc_ja(var oerrmsg: string;
                                ipay_dt: string;
                                ipay_cd: string;
                                ijobtype1_cd: string;
                                ROW_CNT: Variant;
                                ITEM_LIST: Variant;
                                ispc_rate: string;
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
    i_CALC_CNT := 0; //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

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
            Sql.Add('          D_LAZY_DAYS              D_LAZY_DAYS,       /*      기타지급2               */ ');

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
            Sql.Add('          RCV_AMT                  RCV_AMT    ,       /*      실적금액                */ ');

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
            tsa_D_LAZY_DAYS  := FieldByName('D_LAZY_DAYS').AsInteger; //*      결근일수                */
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

            tss_RCV_AMT     := FieldByName('RCV_AMT').AsInteger;


               //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
            if (i_CALC_CNT > 0) then //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
            begin
                clear_exist_personal_sasodata();
            end;

           if (KITA1 = '1') or ((KITA1 <> '1') and (KITA2 = '2')) then
           begin
              calc_pay_in_all_ja();   //* 급여 지급항목 계산               */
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
            end;
            Next;
        end; //* end of while- 모든 해당직원의 급여를 계산한다. */
    end;
    wADOQuery.Destroy;

    Result := fail_cnt;
end;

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

   tss_PYMT_HUND := fn_get_BONBONG_ja();
   tss_PYMT_BON  := tss_PYMT_HUND;        // 본봉

   //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
   tss_NORMAL_SAL := tss_PYMT_BON    ; //* 100%본봉           */

   if ((Trim(tsa_RET_DT) <> '') and (Copy(tsa_RET_DT, 1, 6) = Copy(FWORK_DT, 1, 6))) or
      ((Trim(tsa_WK_SUS_CLS) = '1301') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_FDT, 1, 6) < Copy(PAY_DT, 1, 6))
        and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) or
      ((Trim(tsa_WK_SUS_CLS) = '1311') and (tsa_WK_SUS_TDT > PAY_DT) and (Copy(tsa_WK_SUS_TDT, 1, 8) > Copy(PAY_DT, 1, 6) + '30')) then
   begin
      tss_PYMT_BON  := 0;
      tss_PYMT_HUND := 0;
   end;
end;

function fn_get_BONBONG_ja(): Integer;
begin
   Result := fn_get_norsal();

   tss_RCV_AMT := Trunc((tss_RCV_AMT * 0.7) * 0.1) * 10;

   if Result < tss_RCV_AMT then
      Result := tss_RCV_AMT;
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

procedure Proce_calc_kita_ja();
begin
    tss_SPARE_1    := tsa_SPARE_1;          // 장기요양보험
    tss_SPARE_2    := tsa_SPARE_2;          // 의료보험
    tss_NPEN_MONY  := tsa_NPEN_MONY;        // 국민연금
    tss_EMP_INS    := fn_get_emp_s();         // 고용보험료계산
end;


end.
