unit gba_pay_ja_04;

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 마취과 의사  급여계산  (gba_pay_ja_04)
     - 급여일: 5일(15-말일), 20일(1-15)
 *----------------------------------------------------------------------------*}
interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DateUtils,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
    mListBox: TListBox;

function gba_pay_calc04_proc_ja(var oerrmsg: string;
                                    ipay_dt: string;
                                    ipay_cd: string;
                                    ijobtype1_cd: string;
                                    ROW_CNT: Variant;
                                    ITEM_LIST: Variant;
                                    iid_wk: string;
                                    iListBox: TListBox): Integer;

function calc_month_pay_04_ja(): Integer;

procedure calc_pay_in_all_ja();          // 급여지급항목계산

function  fn_get_BONBONG_ja(): Integer;


implementation

uses comfunc, pay, GBSALBCT, GBMOSALT;

function gba_pay_calc04_proc_ja(var oerrmsg: string;
                                    ipay_dt: string;
                                    ipay_cd: string;
                                    ijobtype1_cd: string;
                                    ROW_CNT: Variant;
                                    ITEM_LIST: Variant;
                                    iid_wk: string;
                                    iListBox: TListBox): Integer;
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

       {*****************************************************************
       *  급여계산 MAIN 모듈                                             *
       *******************************************************************}
          i_CALC_CNT := count; //부분계산이면 i_CALC_CNT가 0보다 커진다.*/

          fail_sum := calc_month_pay_04_ja();
      end;
   end
   else //*전체 급여계산**/
   begin
      ID_CALC := ''; //    개인번호 clear      */

      if clear_exist_total_data() = 0 then
         exit;

      fail_sum := calc_month_pay_04_ja();
   end;

   result := g_error;
end;

function calc_month_pay_04_ja(): Integer;
const
     PAY_B_DT = '20';
var
   i_sum, fail_cnt: Integer;
   wADOQuery: TADOQuery;
   sSql: string;
   wRc: Integer;
   tmpDte: String;
begin
     Result   := 0;
     i_sum    := 0;
     fail_cnt := 0;


     //------------------------------
     // 급여대상자 선정
     //------------------------------     
     i_sum := fn_get_workid_T();


     //------------------------------
     // 급여계산 대상자가 없다면
     //------------------------------
     if i_sum = 0 then begin
        Exit;
     end;


     //(1-15) 20일 지급
     if Copy(PAY_DT, 7,2) = PAY_B_DT then
        tmpDte := FPAY_DT

     //(16-말일) 5일 지급
     else
         tmpDte := PAY_YM_1 + '15';


     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;


     with wADOQuery do begin
          try
             Sql.Clear;
             //-----------------------------------------------------------------------
             //급여기본정보 TABLE을 읽는다.
             //-----------------------------------------------------------------------
             sSql := 'SELECT  /*+ rule */                                 ' + //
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
                     ' WHERE  JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''       ' +
                     '   AND  ID  =  ISNULL(LTRIM(RTRIM( '''    + ID_CALC + ''')), ID ) ' + //
                     '   AND  ISNULL( LTRIM(RTRIM(RET_DT)), ''' + PAY_DT  + ''' ) >= '''   + tmpDte + ''' ' + //
                     '   AND  IN_HOSPI_DT <= ''' + tmpDte + '''  ' + //
                     '   AND  LEN(ID) = 7                        ' + //
                     ' ORDER BY ID                               ';
                     
             Sql.Add(sSql);
             
             Open;
          except on E: Exception do begin
                    wADOQuery.Destroy;
                    ShowMessage('cursor PAYMAS error' + #13#10 + '[' + E.Message + ']');
                    Exit;
                 end;
          end;

          First;

          while not Eof do begin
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
                tsa_SPARE_1     := FieldByName('SPARE_1').AsInteger;    //*      장기요양보험            */
                tsa_SPARE_2     := FieldByName('SPARE_2').AsInteger;    //*      건강보험                */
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
                tsa_OT_PTM_WTM  := FieldByName('OT_PTM_WTM').AsFloat; //*      특근시간제근무시간      */
                tsa_OT_PTM_OTM  := FieldByName('OT_PTM_OTM').AsInteger; //*      특근시간제시간외시간    */
                tsa_OT_TM1      := FieldByName('OT_TM1').AsInteger;     //*      특근명절근무시간        */
                tsa_OT_TM2      := FieldByName('OT_TM2').AsInteger;     //*      특근시간제주휴일시간    */
                tsa_OT_TM3      := FieldByName('OT_TM3').AsInteger;     //*      특근기타시간3           */
                tsa_OT_TM4      := FieldByName('OT_TM4').AsInteger;     //*      특근기타시간4           */
                tsa_ABS_DAYS    := FieldByName('ABS_DAYS').AsInteger;   //*      결근일수                */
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
                if (find_end_cls(tsa_ID) = TRUE) then begin
                   Next;
                   continue;
                end;

                //* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
                //*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
                if (i_CALC_CNT > 0) then begin
                   clear_exist_personal_data();
                end;


                //if KITA1 = 5 then   // 연말정산 결정세액
                calc_pay_in_all_ja();


                //*    급여총액계산  */
                tmo_PY_T_SUM := tmo_PYMT_BON      ; //*본봉                  PY01-AMT(02)*/


                // 비과세 산출...2009.03.12 추가...과거 자료는 그냥 0 인체로 남겨두기로 함....신정선 확인.
                tmo_EXEMPT := 0;

           
                //--------------------------------------------------------------
                //마취과는 금액이 없어도 생성하자.(우선 생성하고 금액 수정)
                //--------------------------------------------------------------
                if (tmo_PY_T_SUM > 0) or (JOBTYPE1_CD = '4') then begin
                   //*계산내역 저장. 실패값은 + 시킨다.*/
                   if (fn_update_pay_ja() <> SUCCESS) then begin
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

procedure calc_pay_in_all_ja();          // 급여지급항목계산
begin
  {
     -- 전월 퇴직자인경우 시간외근무,당직비가 있는경우만..지급하는걸로 하고..
     -- 퇴직원이 지급월인 경우는  일할 계산하는걸로..
   }

   tmo_PYMT_HUND := fn_get_BONBONG_ja();
   tmo_PYMT_BON  := tmo_PYMT_HUND;

   //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
   tmo_NORMAL_SAL := tmo_PYMT_BON;     //* 100%본봉           */

end;

function fn_get_BONBONG_ja(): Integer;
const
  SALDAY_B = 20;   // 1일  - 15일
  SALDAY_A = 5;    // 15일 - 말일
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
         Sql.Add(' SELECT A.ID,                                                 ');
         Sql.Add('        A.HH + CONVERT(NUMERIC(12,1), (A.MM / 60)) WKTIME,    ');
         Sql.Add('        A.AMT,                                                ');
         Sql.Add('        A.GTAX                                                ');
         Sql.Add('   FROM (                                                     ');
         Sql.Add(' 		 SELECT ID,                                               ');
         Sql.Add(' 		        MAX(SUBSTRING(WKDAY,1,6)) WKDAY,                  ');
         Sql.Add('         		SUM(CONVERT(NUMERIC,SUBSTRING(WKTIME,1,2))) HH,   ');
         Sql.Add('    	    		SUM(CONVERT(NUMERIC,SUBSTRING(WKTIME,3,2))) MM, ');
         Sql.Add('   				  SUM(AMT)    AMT,                                  ');
         Sql.Add('   				  SUM(GTAX)   GTAX,                                  ');
         Sql.Add('   				  MAX(YR_MON) YR_MON,                               ');
         Sql.Add('   				  MAX(MONGBN) MONGBN                                ');
         Sql.Add(' 		   FROM GAHRWRKTS                                         ');
//         Sql.Add(' 		  WHERE SUBSTRING(WKDAY,1,6) = :DESTMM                    ');
//         Sql.Add(' 		    AND SUBSTRING(WKDAY,7,2) BETWEEN :SDAY AND :EDAY      ');
         Sql.Add(' 		  WHERE YR_MON = :YR_MON                                  ');
         Sql.Add(' 		    AND MONGBN = :MONGBN                                  ');
         Sql.Add(' 		    AND ID = :ID                                          ');
         Sql.Add(' 		GROUP BY ID                                               ');
         Sql.Add(' 	   ) A,                                                     ');
         Sql.Add('        GAHRWRKT B                                            ');
         Sql.Add('  WHERE A.ID      = B.ID                                      ');
         Sql.Add('    AND A.YR_MON  = B.YR_MON                                  ');
         Sql.Add('    AND A.MONGBN  = B.MONGBN                                  ');
         Sql.Add('    AND B.APPR_YN = ''Y''                                     ');

         Parameters.ParamByName('ID').Value     := tsa_ID;

         if Copy(PAY_DT,7,2) = '20' then
         begin
//            Parameters.ParamByName('SDAY').Value   := '01';
//            Parameters.ParamByName('EDAY').Value   := '15';
            Parameters.ParamByName('MONGBN').Value := '2';
            Parameters.ParamByName('YR_MON').Value := Copy(PAY_DT,1,6);
         end
         else begin
//            Parameters.ParamByName('SDAY').Value   := '16';
//            Parameters.ParamByName('EDAY').Value   := FormatDateTime('DD', EndOfTheMonth(StrToDate(Copy(PAY_DT,1,4)+'-'+Copy(PAY_DT,5,2)+'-01')));
            Parameters.ParamByName('MONGBN').Value := '1';
            Parameters.ParamByName('YR_MON').Value := Copy(PAY_DT,1,6);
         end;

         Open;

         if RecordCount < 1 then
            exit;

         tmo_OT_PTM_WTM := FieldByName('WKTIME').asFloat;
         tmo_PY_GATAX   := FieldByName('GTAX').AsInteger;

         Result         := FieldByName('AMT').AsInteger;

         wADOQuery.Destroy;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('단시간 지급액 조회 ERROR' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

end.
