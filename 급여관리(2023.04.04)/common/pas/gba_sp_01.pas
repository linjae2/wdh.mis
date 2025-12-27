unit gba_sp_01;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj ,  ADODB,
  DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
  mListBox : TListBox;
  Check_UnFree : Integer;  //노조공제여부...
  IITEM_PAY_LIST : Variant;
  function sp_gba_calc01_proc( ipay_dt   : String;
                               ipay_cd   : String;
                               ijobtype1_cd  : String;
                               ITEM_PAY_LIST   : Variant;
                               ITEM_LIST : Variant;
                               iListBox  : TListBox;
                               bSPARE: Boolean): Integer;

  function calc_month_pay(bSPARE: Boolean) : Integer;
  function fn_get_BONBONG() : Integer;
  function fn_calc_bonus() : Integer;
  function get_lterm() : Integer;
  function get_lvsprt_cd() : Integer;
  function get_traf_sprt() : Integer;
  function fn_get_hobonbong() : Integer;
  function  fn_get_holi_alw() : Integer;
  function fn_get_ot_alw() : Integer;
  function fn_get_ngt_alw() : Integer;
  function fn_get_ngtOT_alw() : Integer;
  function fn_get_nngt_alw() : Integer;
  function fn_get_tvac_wkalw() : Integer;
  function fn_find_maynot( code1:String ) : Integer;
  function get_gILBAN():Integer;
  function fn_get_absent():Integer;
  function fn_get_bns_ago( mon:String ):Integer;
  function fn_get_bns_ago1( mon:String ):Integer;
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
  procedure fn_calc_ilhal1 ();
  procedure fn_calc_ilhal2 ();
  procedure ListBoxAddString(nValue : String);
  procedure Proce_calc_kita();
implementation

uses comfunc, pay,
     //급여 헤더파일
     GBNPENCT,  GBCARECT,  GBJAEHYT,  GBPYNMMT,  GBSALBCT,  GBSPALHT,  GBTAXRAT,  GBMAWULT,  GBMOSALT,
     //안사 헤더파일
     GAAPOINT;

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 일반직 급여계산
 *----------------------------------------------------------------------------*}
function sp_gba_calc01_proc( ipay_dt   : String;
                             ipay_cd   : String;
                             ijobtype1_cd  : String;
                             ITEM_PAY_LIST   : Variant;
                             ITEM_LIST : Variant;
                             iListBox  : TListBox;
                             bSPARE: Boolean): Integer;
var
   i, count : Integer;
   wADOQuery : TADOQuery;
   wRc : Integer;
   fail_sum : Integer;
begin
     Result := 0;
     mListBox := iListBox;
     mListBox.Clear;
     i_CALC_CNT := 0; //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

     PAY_DT := ipay_dt;
     PAY_CD := ipay_cd;

     JOBTYPE1_CD := ijobtype1_cd;
     
     IITEM_PAY_LIST := VarArrayCreate([0,0],VarOleStr);
     IITEM_PAY_LIST := ITEM_PAY_LIST;


     //* 급여계산에 사용되는 변수를 모두 지운다 */
     clear_all_variables();

     // 급여작업/기준일, 근태기준일을 구한다.
     if get_last_pay_working_day() = FAILURE then begin
        Result := 99;
        Exit;
     end;

     if clear_exist_total_data() = 0 then begin
        Exit;
     end;

     fail_sum := calc_month_pay(bSPARE);

     result := g_error;
end;

{*----------------------------------------------------------------------------*
 *    급여계산                                                                *
 *----------------------------------------------------------------------------*}
//function calc_month_pay() : Integer;
function calc_month_pay(bSPARE: Boolean) : Integer;
var
   i_sum, fail_cnt,Item_Cnt,i : Integer;
   wADOQuery : TADOQuery;
   sSql : String;
   wRc : Integer;
begin
     Result := 0;
     i_sum := 0 ;
     fail_cnt := 0;

     i_sum := fn_get_workid();

     //  급여계산 대상자가 없다면  */
     if i_sum = 0 then begin
        Exit;
     end;

     //-----------------------------------------------------------------------
     //급여기본정보 TABLE을 읽는다.
     //-----------------------------------------------------------------------

     sSql := 'SELECT  /*+ rule */   '+
             '   ID              ,  '+     //P     개인번호                //
             '   JOBTYPE_CD      ,   ' +     //      직종코드                //
             '   NM              ,   ' +     //      성명                    //
             '   SSN             ,   ' +     //      주민등록번호            //
             '   JOBTYPE1_CD     ,   ' +     //      직종구분                //
             '   POSRK_CD        ,   ' +     //      직급코드                //
             '   NEW_PYSTEP      ,   ' +     //      최신호봉                //
             '   OLD_PYSTEP      ,   ' +     //      구호봉                  //
             '   CU_DUTY_CD      ,   ' +     //      현재직책코드            //
             '   COST_UNT_CD     ,  ' +      //      책임회계단위코드        //
             '   PYSTEP_DT       ,  ' +      //      현호봉승급기준일자      //
             '   IN_HOSPI_DT     ,  ' +      //      입사일자                //
             '   SUBSTRING(IN_HOSPI_DT,1,6) as IN_HOSPI_YM,' +        //      입사년월  YYYYMM   //
             '   SUBSTRING(IN_HOSPI_DT,1,4) as IN_HOSPI_YY,' +        //      입사년    YYYY     //
             '   SUBSTRING(IN_HOSPI_DT,5,2) as IN_HOSPI_MM,' +        //      입사월        MM   //
             '   SUBSTRING(IN_HOSPI_DT,7,2) as IN_HOSPI_DD,' +        //      입사일자        DD //
             '   ENTR_CLS_CD     ,       '+ //      발령구분코드            //
             '   OLD_ID          ,       '+ //      이전개인번호            //
             '   RINSU_CP        ,       '+ //      단체퇴직보험가입회사    //
             '   RINSU_NO        ,       '+ //      단체퇴직보험가입번호    //
             '   RET_PEN_CP      ,       '+ //      퇴직연금가입회사        //
             '   RET_PEN_NO      ,       '+ //      퇴직연금가입번호        //
             '   PYBON_CLS       ,       '+ //      급상여처리구분          //
             '   OTH_CLS         ,       '+ //      기타처리구분            //
             '   SPSE            ,       '+ //      배우자                  //
             '   DTAX_SPRT       ,       '+ //      세공제부양가족          //
             '   SPRT            ,       '+ //      부양가족                //
             '   ROLD_SPRT       ,       '+ //      경로부양                //
             '   CRIPPLE         ,       '+ //      장애자                  //
             '   F_HUSEH         ,       '+ //      여자세대주              //
             '   NO_HOUSE        ,       '+ //      무주택                  //
             '   DINCME_D        ,       '+ //      맞벌이공제구분          //
             '   SPARE_1         ,       '+ //      예비1                   //
             '   SPARE_2         ,       '+ //      예비2                   //
             '   DUTY_ALWCD      ,       '+ //      직책수당코드            //
             '   TECH_ALWCD      ,       '+ //      기술수당코드            //
             '   MNTR_ALWCD      ,       '+ //      출납수당코드            //
             '   SPEC_ALWCD      ,       '+ //      별정수당코드            //
             '   SP_C_ALWCD      ,       '+ //      별정직책수당코드        //
             '   SP_P_ALWCD      ,       '+ //      별정업무보조수당코드    //
             '   SP_E_ALWCD      ,       '+ //      별정전문직수당코드      //
             '   AUDT_ALWCD      ,       '+ //      감사수당코드            //
             '   SEC_ALWCD       ,       '+ //      비서수당코드            //
             '   LDR_ALWCD       ,       '+ //      반장수당코드            //
             '   FXMN_ALWCD      ,       '+ //      정액수당코드            //
             '   DNGR_ALWCD      ,       '+ //      위험수당코드            //
             '   DWOO_ALWCD      ,       '+ //      대우수당코드            //
             '   PRMT_ALWCD      ,       '+ //      업무보조비코드          //
             '   OTH1_ALWCD      ,       '+ //      기타수당코드1           //
             '   OTH2_ALWCD      ,       '+ //      기타수당코드2           //
             '   OTH3_ALWCD      ,       '+ //      기타수당코드3           //
             '   OTH4_ALWCD      ,       '+ //      기타수당코드4           //
             '   OTH5_ALWCD      ,       '+ //      기타수당코드5           //
             '   UNFEE_DEDCD     ,       '+ //      노조회비코드            //
             '   DON_DEDCD       ,       '+ //      기숙사비코드            //
             '   LFUND_DEDCD     ,       '+ //      장기발전기금코드        //
             '   ASCN_DEDCD      ,       '+ //      협회비코드              //
             '   HAMSU_DEDCD     ,       '+ //      함수회비코드            //
             '   PARKI_DEDCD     ,       '+ //      주차요금코드            //
             '   BNKLN_DEDCD     ,       '+ //      은행대출금코드          //
             '   TENI_DEDCD      ,       '+ //      테니스회비코드          //
             '   DOCT_DEDCD      ,       '+ //      의국회비코드            //
             '   IMMI_DEDCD      ,       '+ //      내과임상공제코드        //
             '   OTH1_DEDCD      ,       '+ //      기타공제코드1           //
             '   OTH2_DEDCD      ,       '+ //      기타공제코드2           //
             '   OTH3_DEDCD      ,       '+ //      기타공제코드3           //
             '   OTH4_DEDCD      ,       '+ //      기타공제코드4           //
             '   OTH5_DEDCD      ,       '+ //      기타공제코드5           //
             '   MIDDLE_CLS      ,       '+ //      중학학자금구분          //
             '   HIGH_CLS        ,       '+ //      고교학자금구분          //
             '   UNIV_FEE        ,       '+ //      대학학자금              //
             '   WK_ABS_CLS      ,       '+ //      근태예비(의료보험등급)                //
             '   RTRIM(LTRIM(WK_CUT_CLS)) as WK_CUT_CLS,'+              //      근태감봉구분            //
             '   WK_CUT_FDT      ,       '+ //      근태감봉시작일자        //
             '   WK_CUT_TDT      ,       '+ //      근태감봉종료일자        //
             '   RTRIM(LTRIM(WK_SIC_CLS)) as WK_SIC_CLS,'+              //      근태병가구분            //
             '   WK_SIC_FDT      ,       '+ //      근태병가시작일자        //
             '   WK_SIC_TDT      ,       '+ //      근태병가종료일자        //
             '   RTRIM(LTRIM(WK_SUS_CLS)) as WK_SUS_CLS,'+              //      근태휴직구분            //
             '   WK_SUS_FDT      ,       '+ //      근태휴직시작일자        //
             '   WK_SUS_TDT      ,       '+ //      근태휴직종료일자        //
             '   RTRIM(LTRIM(WK_EDU_CLS)) as WK_EDU_CLS,'+              //      근태연수구분            //
             '   WK_EDU_FDT      ,       '+ //      근태연수시작일자        //
             '   WK_EDU_TDT      ,       '+ //      근태연수종료일자        //
             '   RTRIM(LTRIM(WK_PA_CLS)) as WK_PA_CLS, '+              //      근태파견구분            //
             '   WK_PA_FDT       ,       '+ //      근태파견시작일자        //
             '   WK_PA_TDT       ,       '+ //      근태파견종료일자        //
             '   PA_PL_CLS       ,       '+ //      파견지구분              //
             '   RTRIM(LTRIM(WK_SSP_CLS)) as WK_SSP_CLS,'+              //      근태정직구분            //
             '   WK_SSP_FDT      ,       '+ //      근태정직시작일자        //
             '   WK_SSP_TDT      ,       '+ //      근태정직종료일자        //
             '   WK_OTH1         ,       '+ //      근태기타근태코드1       //
             '   WK_OTH1_FDT     ,       '+ //      근태기타1시작일자       //
             '   WK_OTH1_TDT     ,       '+ //      근태기타1종료일자       //
             '   WK_OTH2         ,       '+ //      근태기타근태코드2       //
             '   WK_OTH3         ,       '+ //      근태기타근태코드3       //
             '   OT_HOL_WK       ,       '+ //      특근휴근일수            //
             '   OT_OVR_TM       ,       '+ //      특근시간외근무시간      //
             '   OT_NGT_TM       ,       '+ //      특근야간근무시간        //
             '   OT_NORMAL       ,       '+ //      특근통상야근            //
             '   OT_PTM_WTM      ,       '+ //      특근시간제근무시간      //
             '   OT_PTM_OTM      ,       '+ //      특근시간제시간외시간    //
             '   OT_TM1          ,       '+ //      특근명절근무시간        //
             '   OT_TM2          ,       '+ //      특근시간제주휴일시간    //
             '   OT_TM3          ,       '+ //      특근기타시간3           //
             '   OT_TM4          ,       '+ //      특근기타시간4           //
             '   ABS_DAYS        ,       '+ //      결근일수                //
             '   OTH_PY1         ,       '+ //      기타지급1               //
             '   OTH_PY2         ,       '+ //      기타지급2               //
             '   TEEN_FEE        ,       '+ //      중고학자금              //
             '   TEACH_NO        ,       '+ //      교원공제번호            //
             '   TEACH_NUM       ,       '+ //      교원공제구좌수          //
             '   TEACH_MN        ,       '+ //      교원공제금              //
             '   TEACH_LND       ,       '+ //      교원공제대출금          //
             '   NPEN_MONY       ,       '+ //      국민연금                //
             '   NPEN_GRCD       ,       '+ //      국민연금등급코드        //
             '   NPEN_DCSN       ,       '+ //      국민연금결정액          //
             '   OTH_D_MN1       ,       '+ //      기타공제금액1           //
             '   OTH_D_MN2       ,       '+ //      기타공제금액2           //
             '   DEPOSIT         ,       '+ //      정산예치금              //
             '   CAREINS_NO      ,       '+ //      의료보험증번호          //
             '   PY_BNK_CD1      ,       '+ //      지급은행코드1           //
             '   PY_BOOK_1       ,       '+ //      급여이체통장번호1       //
             '   PY_BNK_CD2      ,       '+ //      지급은행코드2           //
             '   PY_BOOK_2       ,       '+ //      급여이체통장번호2       //
             '   B_RATE          ,       '+ //      상여지급율              //
             '   RET_M_NY        ,       '+ //      퇴직금중간정산일자      //
             '   RET_DT          ,       '+ //      퇴직일자                //
             '   WOBO_MN                 '+ //      퇴직일자                //
             '   FROM  GBSALBCT                '+
             '  WHERE  JOBTYPE1_CD = '''+JOBTYPE1_CD+''' '+
             '    AND  COST_UNT_CD != ''BOH''     '+
             '    AND  ID  =  ISNULL(LTRIM(RTRIM( '''+ID_CALC+''')), ID ) '+
             '    AND  ISNULL( LTRIM(RTRIM(RET_DT)), '''+PAY_DT+''' ) > '''+FPAY_DT+''' '+
             '    AND  IN_HOSPI_DT <= ''' + PAY_DT + '''  ' +
             '  ORDER BY ID                               ';

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;

     with wADOQuery do begin
          try
             Sql.Clear;
             Sql.Add(sSql);

             Open;
          except on E: Exception do begin
                    wADOQuery.Destroy;
                    ShowMessage('cursor PAYMAS error' +#13#10+ '[' + E.Message + ']');
                    Exit;
                 end;
          end;

          while not Eof do begin
                //* 급여계산에 사용되는 변수를 모두지운다. */

                clear_all_variables();

                tsa_ID               :=  FieldByName('ID').AsString;         	    //*P     개인번호                */
                tsa_JOBTYPE_CD       :=  FieldByName('JOBTYPE_CD').AsString; 	    //*      직종코드                */
                tsa_NM               :=  FieldByName('NM').AsString;         	    //*      성명                    */
                tsa_SSN              :=  FieldByName('SSN').AsString;        	    //*      주민등록번호            */
                tsa_JOBTYPE1_CD      :=  FieldByName('JOBTYPE1_CD').AsString;	    //*      직종구분                */
                tsa_POSRK_CD         :=  FieldByName('POSRK_CD').AsString;   	    //*      직급코드                */
                tsa_NEW_PYSTEP       :=  FieldByName('NEW_PYSTEP').AsString; 	    //*      최신호봉                */
                tsa_OLD_PYSTEP       :=  FieldByName('OLD_PYSTEP').AsString; 	    //*      구호봉                  */
                tsa_CU_DUTY_CD       :=  FieldByName('CU_DUTY_CD').AsString; 	    //*      현재직책코드            */
                tsa_COST_UNT_CD      :=  FieldByName('COST_UNT_CD').AsString;	    //*      책임회계단위코드        */
                tsa_PYSTEP_DT        :=  FieldByName('PYSTEP_DT').AsString;  	    //*      현호봉승급기준일자      */
                tsa_IN_HOSPI_DT      :=  FieldByName('IN_HOSPI_DT').AsString;	    //*      입사일자                */
                tem_IN_HOSPI_YM      :=  FieldByName('IN_HOSPI_YM').AsString;	    //*      입사년월 YYYYMM         */
                tem_IN_HOSPI_YY      :=  FieldByName('IN_HOSPI_YY').AsString;	    //*      입사년   YYYY           */
                tem_IN_HOSPI_MM      :=  FieldByName('IN_HOSPI_MM').AsString;	    //*      입사월       MM         */
                tem_IN_HOSPI_DD      :=  FieldByName('IN_HOSPI_DD').AsString;	    //*      입사 일자      DD       */
                tsa_ENTR_CLS_CD      :=  FieldByName('ENTR_CLS_CD').AsString;	    //*      발령구분코드            */
                tsa_OLD_ID           :=  FieldByName('OLD_ID').AsString;     	    //*      이전개인번호            */
                tsa_RINSU_CP         :=  FieldByName('RINSU_CP').AsString;   	    //*      단체퇴직보험가입회사    */
                tsa_RINSU_NO         :=  FieldByName('RINSU_NO').AsString;   	    //*      단체퇴직보험가입번호    */
                tsa_RET_PEN_CP       :=  FieldByName('RET_PEN_CP').AsString; 	    //*      퇴직연금가입회사        */
                tsa_RET_PEN_NO       :=  FieldByName('RET_PEN_NO').AsString; 	    //*      퇴직연금가입번호        */
                tsa_PYBON_CLS        :=  FieldByName('PYBON_CLS').AsString;  	    //*      급상여처리구분          */
                tsa_OTH_CLS          :=  FieldByName('OTH_CLS').AsString;    	    //*      기타처리구분            */
                tsa_SPSE             :=  FieldByName('SPSE').AsString;       	    //*      배우자                  */
                tsa_DTAX_SPRT        :=  FieldByName('DTAX_SPRT').AsInteger;  	  //*      세공제부양가족          */
                tsa_SPRT             :=  FieldByName('SPRT').AsInteger;       	  //*      부양가족                */
                tsa_ROLD_SPRT        :=  FieldByName('ROLD_SPRT').AsInteger;  	  //*      경로부양                */
                tsa_CRIPPLE          :=  FieldByName('CRIPPLE').AsInteger;    	  //*      장애자                  */
                tsa_F_HUSEH          :=  FieldByName('F_HUSEH').AsString;    	    //*      여자세대주              */
                tsa_NO_HOUSE         :=  FieldByName('NO_HOUSE').AsString;   	    //*      무주택                  */
                tsa_DINCME_D         :=  FieldByName('DINCME_D').AsString;   	    //*      맞벌이공제구분          */
                tsa_SPARE_1          :=  FieldByName('SPARE_1').AsInteger;    	  //*      예비1                   */
                tsa_SPARE_2          :=  FieldByName('SPARE_2').AsInteger;    	  //*      예비2                   */
                tsa_DUTY_ALWCD       :=  FieldByName('DUTY_ALWCD').AsString; 	    //*      직책수당코드            */
                tsa_TECH_ALWCD       :=  FieldByName('TECH_ALWCD').AsString; 	    //*      기술수당코드            */
                tsa_MNTR_ALWCD       :=  FieldByName('MNTR_ALWCD').AsString; 	    //*      출납수당코드            */
                tsa_SPEC_ALWCD       :=  FieldByName('SPEC_ALWCD').AsString; 	    //*      별정수당코드            */
                tsa_SP_C_ALWCD       :=  FieldByName('SP_C_ALWCD').AsString; 	    //*      별정직책수당코드        */
                tsa_SP_P_ALWCD       :=  FieldByName('SP_P_ALWCD').AsString; 	    //*      별정업무보조수당코드    */
                tsa_SP_E_ALWCD       :=  FieldByName('SP_E_ALWCD').AsString; 	    //*      별정전문직수당코드      */
                tsa_AUDT_ALWCD       :=  FieldByName('AUDT_ALWCD').AsString; 	    //*      감사수당코드            */
                tsa_SEC_ALWCD        :=  FieldByName('SEC_ALWCD').AsString;  	    //*      비서수당코드            */
                tsa_LDR_ALWCD        :=  FieldByName('LDR_ALWCD').AsString;  	    //*      반장수당코드            */
                tsa_FXMN_ALWCD       :=  FieldByName('FXMN_ALWCD').AsString; 	    //*      정액수당코드            */
                tsa_DNGR_ALWCD       :=  FieldByName('DNGR_ALWCD').AsString; 	    //*      위험수당코드            */
                tsa_DWOO_ALWCD       :=  FieldByName('DWOO_ALWCD').AsString; 	    //*      대우수당코드            */
                tsa_PRMT_ALWCD       :=  FieldByName('PRMT_ALWCD').AsString; 	    //*      업무보조비코드          */
                tsa_OTH1_ALWCD       :=  FieldByName('OTH1_ALWCD').AsString; 	    //*      기타수당코드1           */
                tsa_OTH2_ALWCD       :=  FieldByName('OTH2_ALWCD').AsString; 	    //*      기타수당코드2           */
                tsa_OTH3_ALWCD       :=  FieldByName('OTH3_ALWCD').AsString; 	    //*      기타수당코드3           */
                tsa_OTH4_ALWCD       :=  FieldByName('OTH4_ALWCD').AsString; 	    //*      기타수당코드4           */
                tsa_OTH5_ALWCD       :=  FieldByName('OTH5_ALWCD').AsString; 	    //*      기타수당코드5           */
                tsa_UNFEE_DEDCD      :=  FieldByName('UNFEE_DEDCD').AsString;	    //*      노조회비코드            */
                tsa_DON_DEDCD        :=  FieldByName('DON_DEDCD').AsString;  	    //*      기숙사비코드            */
                tsa_LFUND_DEDCD      :=  FieldByName('LFUND_DEDCD').AsString;	    //*      장기발전기금코드        */
                tsa_ASCN_DEDCD       :=  FieldByName('ASCN_DEDCD').AsString; 	    //*      협회비코드              */
                tsa_HAMSU_DEDCD      :=  FieldByName('HAMSU_DEDCD').AsString;	    //*      함수회비코드            */
                tsa_PARKI_DEDCD      :=  FieldByName('PARKI_DEDCD').AsString;	    //*      주차요금코드            */
                tsa_BNKLN_DEDCD      :=  FieldByName('BNKLN_DEDCD').AsString;	    //*      은행대출금코드          */
                tsa_TENI_DEDCD       :=  FieldByName('TENI_DEDCD').AsString; 	    //*      테니스회비코드          */
                tsa_DOCT_DEDCD       :=  FieldByName('DOCT_DEDCD').AsString; 	    //*      의국회비코드            */
                tsa_IMMI_DEDCD       :=  FieldByName('IMMI_DEDCD').AsString; 	    //*      내과임상공제코드        */
                tsa_OTH1_DEDCD       :=  FieldByName('OTH1_DEDCD').AsString; 	    //*      기타공제코드1           */
                tsa_OTH2_DEDCD       :=  FieldByName('OTH2_DEDCD').AsString; 	    //*      기타공제코드2           */
                tsa_OTH3_DEDCD       :=  FieldByName('OTH3_DEDCD').AsString; 	    //*      기타공제코드3           */
                tsa_OTH4_DEDCD       :=  FieldByName('OTH4_DEDCD').AsString; 	    //*      기타공제코드4           */
                tsa_OTH5_DEDCD       :=  FieldByName('OTH5_DEDCD').AsString; 	    //*      기타공제코드5           */
                tsa_MIDDLE_CLS       :=  FieldByName('MIDDLE_CLS').AsString; 	    //*      중학학자금구분          */
                tsa_HIGH_CLS         :=  FieldByName('HIGH_CLS').AsString;   	    //*      고교학자금구분          */
                tsa_UNIV_FEE         :=  FieldByName('UNIV_FEE').AsInteger;   	  //*      대학학자금              */
                tsa_WK_ABS_CLS       :=  FieldByName('WK_ABS_CLS').AsString; 	    //*      근태예비(의료보험등급)  */
                tsa_WK_CUT_CLS       :=  FieldByName('WK_CUT_CLS').AsString; 	    //*      근태감봉구분            */
                tsa_WK_CUT_FDT       :=  FieldByName('WK_CUT_FDT').AsString; 	    //*      근태감봉시작일자        */
                tsa_WK_CUT_TDT       :=  FieldByName('WK_CUT_TDT').AsString; 	    //*      근태감봉종료일자        */
                tsa_WK_SIC_CLS       :=  FieldByName('WK_SIC_CLS').AsString; 	    //*      근태병가구분            */
                tsa_WK_SIC_FDT       :=  FieldByName('WK_SIC_FDT').AsString; 	    //*      근태병가시작일자        */
                tsa_WK_SIC_TDT       :=  FieldByName('WK_SIC_TDT').AsString; 	    //*      근태병가종료일자        */
                tsa_WK_SUS_CLS       :=  FieldByName('WK_SUS_CLS').AsString; 	    //*      근태휴직구분            */
                tsa_WK_SUS_FDT       :=  FieldByName('WK_SUS_FDT').AsString; 	    //*      근태휴직시작일자        */
                tsa_WK_SUS_TDT       :=  FieldByName('WK_SUS_TDT').AsString; 	    //*      근태휴직종료일자        */
                tsa_WK_EDU_CLS       :=  FieldByName('WK_EDU_CLS').AsString; 	    //*      근태연수구분            */
                tsa_WK_EDU_FDT       :=  FieldByName('WK_EDU_FDT').AsString; 	    //*      근태연수시작일자        */
                tsa_WK_EDU_TDT       :=  FieldByName('WK_EDU_TDT').AsString; 	    //*      근태연수종료일자        */
                tsa_WK_PA_CLS        :=  FieldByName('WK_PA_CLS').AsString;  	    //*      근태파견구분            */
                tsa_WK_PA_FDT        :=  FieldByName('WK_PA_FDT').AsString;  	    //*      근태파견시작일자        */
                tsa_WK_PA_TDT        :=  FieldByName('WK_PA_TDT').AsString;  	    //*      근태파견종료일자        */
                tsa_PA_PL_CLS        :=  FieldByName('PA_PL_CLS').AsString;  	    //*      파견지구분              */
                tsa_WK_SSP_CLS       :=  FieldByName('WK_SSP_CLS').AsString; 	    //*      근태정직구분            */
                tsa_WK_SSP_FDT       :=  FieldByName('WK_SSP_FDT').AsString; 	    //*      근태정직시작일자        */
                tsa_WK_SSP_TDT       :=  FieldByName('WK_SSP_TDT').AsString; 	    //*      근태정직종료일자        */
                tsa_WK_OTH1          :=  FieldByName('WK_OTH1').AsString;    	    //*      근태기타근태코드1       */
                tsa_WK_OTH1_FDT      :=  FieldByName('WK_OTH1_FDT').AsString;	    //*      근태기타1시작일자       */
                tsa_WK_OTH1_TDT      :=  FieldByName('WK_OTH1_TDT').AsString;	    //*      근태기타1종료일자       */
                tsa_WK_OTH2          :=  FieldByName('WK_OTH2').AsString;    	    //*      근태기타근태코드2       */
                tsa_WK_OTH3          :=  FieldByName('WK_OTH3').AsString;    	    //*      근태기타근태코드3       */
                //tsa_OT_HOL_WK        :=  FieldByName('OT_HOL_WK').AsInteger;  	    //*      특근휴근일수            */
                //tsa_OT_OVR_TM        :=  FieldByName('OT_OVR_TM').AsInteger;  	    //*      특근시간외근무시간      */
                //tsa_OT_NGT_TM        :=  FieldByName('OT_NGT_TM').AsInteger;  	    //*      특근야간근무시간        */
                //tsa_OT_NORMAL        :=  FieldByName('OT_NORMAL').AsInteger;  	    //*      특근통상야근            */
                //tsa_OT_PTM_WTM       :=  FieldByName('OT_PTM_WTM').AsInteger; 	    //*      특근시간제근무시간      */
                //tsa_OT_PTM_OTM       :=  FieldByName('OT_PTM_OTM').AsInteger; 	    //*      특근시간제시간외시간    */
                //tsa_OT_TM1           :=  FieldByName('OT_TM1').AsInteger;     	    //*      특근명절근무시간        */
                //tsa_OT_TM2           :=  FieldByName('OT_TM2').AsInteger;     	    //*      특근시간제주휴일시간    */
                //tsa_OT_TM3           :=  FieldByName('OT_TM3').AsInteger;     	    //*      특근기타시간3           */
                //tsa_OT_TM4           :=  FieldByName('OT_TM4').AsInteger;     	    //*      특근기타시간4           */
                tsa_ABS_DAYS         :=  FieldByName('ABS_DAYS').AsInteger;   	  //*      결근일수                */
                tsa_OTH_PY1          :=  FieldByName('OTH_PY1').AsInteger;    	  //*      기타지급1               */
                tsa_OTH_PY2          :=  FieldByName('OTH_PY2').AsInteger;    	  //*      기타지급2               */
                tsa_TEEN_FEE         :=  FieldByName('TEEN_FEE').AsInteger;   	  //*      중고학자금              */
                tsa_TEACH_NO         :=  FieldByName('TEACH_NO').AsString;   	    //*      교원공제번호            */
                tsa_TEACH_NUM        :=  FieldByName('TEACH_NUM').AsInteger;  	  //*      교원공제구좌수          */
                tsa_TEACH_MN         :=  FieldByName('TEACH_MN').AsInteger;       //*      교원공제금              */
                tsa_TEACH_LND        :=  FieldByName('TEACH_LND').AsInteger;	    //*      교원공제대출금          */
                tsa_NPEN_MONY        :=  FieldByName('NPEN_MONY').AsInteger;	    //*      국민연금                */
                tsa_NPEN_GRCD        :=  FieldByName('NPEN_GRCD').AsString;  	    //*      국민연금등급코드        */
                tsa_NPEN_DCSN        :=  FieldByName('NPEN_DCSN').AsInteger;	    //*      국민연금결정액          */
                tsa_OTH_D_MN1        :=  FieldByName('OTH_D_MN1').AsInteger;	    //*      기타공제금액1           */
                tsa_OTH_D_MN2        :=  FieldByName('OTH_D_MN2').AsInteger;	    //*      기타공제금액2           */
                tsa_DEPOSIT          :=  FieldByName('DEPOSIT').AsInteger;	      //*      정산예치금              */
                tsa_CAREINS_NO       :=  FieldByName('CAREINS_NO').AsString; 	    //*      의료보험증번호          */
                tsa_PY_BNK_CD1       :=  FieldByName('PY_BNK_CD1').AsString; 	    //*      지급은행코드1           */
                tsa_PY_BOOK_1        :=  FieldByName('PY_BOOK_1').AsString;  	    //*      급여이체통장번호1       */
                tsa_PY_BNK_CD2       :=  FieldByName('PY_BNK_CD2').AsString; 	    //*      지급은행코드2           */
                tsa_PY_BOOK_2        :=  FieldByName('PY_BOOK_2').AsString;  	    //*      급여이체통장번호2       */
                tsa_B_RATE           :=  FieldByName('B_RATE').AsFloat;	          //*      상여지급율              */
                tsa_RET_M_NY         :=  FieldByName('RET_M_NY').AsString;   	    //*      퇴직금중간정산일자      */
                tsa_RET_DT           :=  FieldByName('RET_DT').AsString;     	    //*      퇴직일자                */
                tsa_WOBO_MN          :=  FieldByName('WOBO_MN').AsInteger;     	  //*      퇴직일자                */


                //----------------------------------------
                //건강보험료, 장기요양보험료 사용 여부
                //----------------------------------------
                if not bSPARE then begin
                   tsa_SPARE_1 := 0;
                   tsa_SPARE_2 := 0;
                end;

                //* 마감처리가 되었는지 여부판단 */
                if find_end_cls( tsa_ID ) = TRUE then begin
                   ListBoxAddString('<%04d>. 마감처리가 되었다.');
                   Next;

                   //--------------------------------------------
                   //--------------------------------------------
                   Continue;
                end;

                i := 0;

                tmo_PYMT_HUND      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PYMT_BON       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_DUTY_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_JOB_ALW        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TRT_ALW        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PRTRT_ALW      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TECH_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_MNTR_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_SPEC_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_AUDT_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_SEC_ALW        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_LDR_ALW        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_FXMN_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_LTERM_ALW      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_LVSPRT_ALW     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_MEAL_SPRT_M    := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TRAF_SPRT_M    := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_FAMLY_ALW      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_DNGR_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_DWOO_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH1_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH2_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH3_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTHER_PY1      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTHER_PY2      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TEEN_FEE       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_UNIV_SPRT      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PRMT_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_HOLI_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OT_ALW         := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_NGT_ALW        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_NNGT_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PTM_PTMPY      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PTM_OTPY       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_COO_TRT_ALW    := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_BNS            := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_SPC_BNS        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PTRAIN_MN      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_ATT_ALW        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_INCNTIV        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_NOREST_ALW     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PY_GATAX       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PY_TAX_D       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PY_FUND_MN     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PY_GATAX_C     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PY_RES_TAX     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_BNS_GATAX      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_BNS_TAX_D      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_BNS_FUND_MN    := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_BNS_GATAX_C    := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_BNS_RES_TAX    := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_JAEH_SVG       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_WKER_SVG       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_RURAL_TAX      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_EXEMPT         := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TEACH_MN       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TEACH_LND      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_NPEN_MONY      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_CAREINS_MN     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_VILBNK_RPY     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_UNFEE_DED      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_DON_DED        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_LFUND_DED      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_ASCN_DED       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_HAMSU_DED      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PARKI_DED      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_BNKLN_DED      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_DONAT_MONY     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH_TENNIS     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH_INLAB      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_EMP_INS        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_INDI_INS       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_D_MONY_SUM     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PY_T_SUM       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_NETINCOM       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_CREDIT_FS      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_ONWTCH_MN      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TVAC_BON       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_RSRCH_ALW      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_NT_TEACH_S     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_FX_EDU_S       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TEXT_RSRCH     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PROF_RSRCH     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_PROF_DENBN     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_TVAC_WKALW     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_SP_C_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_SP_P_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_SP_E_ALW       := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_NORMAL_SAL     := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH_D_MN2      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH_D_MN1      := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_DEPOSIT        := StrToInt(IITEM_PAY_LIST[i]);    INC(i);
                tmo_OTH_DR         := StrToInt(IITEM_PAY_LIST[i]);

                //*    급여총액계산  */
                tmo_PY_T_SUM   :=  tmo_PYMT_BON       +      //*본봉             PY01-AMT(02)*/
                                   tmo_DUTY_ALW       +      //*직책수당         PY01-AMT(03)*/
                                   tmo_JOB_ALW        +      //*직무수당         PY01-AMT(04)*/
                                   tmo_TRT_ALW        +      //*진료수당         PY01-AMT(05)*/
                                   tmo_PRTRT_ALW      +      //*지정진료수당     PY01-AMT(06)*/
                                   tmo_TECH_ALW       +      //*기술수당         PY01-AMT(07)*/
                                   tmo_MNTR_ALW       +      //*출납수당         PY01-AMT(08)*/
                                   tmo_SPEC_ALW       +      //*별정수당         PY01-AMT(09)*/
                                   tmo_AUDT_ALW       +      //*감사수당         PY01-AMT(10)*/
                                   tmo_SEC_ALW        +      //*비서수당         PY01-AMT(11)*/
                                   tmo_LDR_ALW        +      //*봉급조정수당         PY01-AMT(12)*/
                                   tmo_FXMN_ALW       +      //*정액수당         PY01-AMT(13)*/
                                   tmo_LTERM_ALW      +      //*장기근속수당     PY01-AMT(14)*/
                                   tmo_LVSPRT_ALW     +      //*가계보조수당     PY01-AMT(15)*/
                                   tmo_MEAL_SPRT_M    +      //*급식보조비       PY01-AMT(16)*/
                                   tmo_TRAF_SPRT_M    +      //*교통보조비       PY01-AMT(17)*/
                                   tmo_FAMLY_ALW      +      //*가족수당         PY01-AMT(18)*/
                                   tmo_DNGR_ALW       +      //*위험수당         PY01-AMT(19)*/
                                   tmo_DWOO_ALW       +      //*대우수당                     */
                                   tmo_OTH1_ALW       +      //*대민업무지원비        PY01-AMT(20)*/
                                   tmo_OTH2_ALW       +      //*기타수당2 =>보건수당        PY01-AMT(21)*/
                                   tmo_OTH3_ALW       +      //*기타수당3        PY01-AMT(22)*/
                                   tmo_OTHER_PY1      +      //*기타지급1        PY01-AMT(23)*/
                                   tmo_OTHER_PY2      +      //*기타지급2        PY01-AMT(24)*/
                                   tmo_TEEN_FEE       +      //*중고학자금       PY01-AMT(25)*/
                                   tmo_UNIV_SPRT      +      //*대학학비보조     PY01-AMT(26)*/
                                   tmo_PRMT_ALW       +      //*업무보조비       PY01-AMT(27)*/
                                   tmo_HOLI_ALW       +      //*휴일근무수당     PY01-AMT(28)*/
                                   tmo_OT_ALW         +      //*시간외수당       PY01-AMT(29)*/
                                   tmo_NGT_ALW        +      //*야간근무수당     PY01-AMT(30)*/
                                   tmo_NNGT_ALW       +      //*통상야근수당     PY01-AMT(31)*/
                                   tmo_PTM_PTMPY      +      //*시간제시간급     PY01-AMT(32)*/
                                   tmo_PTM_OTPY       +      //*시간제ＯＴ수당   PY01-AMT(33)*/
                                   tmo_BNS           +       //*상여금        PY01-AMT(34)*/
                                   tmo_SPC_BNS       +       //*특별상여금    PY01-AMT(35)*/
                                   tmo_PTRAIN_MN     +       //*체력단련비    PY01-AMT(36)*/
                                   tmo_ATT_ALW       +       //*정근수당      PY01-AMT(37)*/
                                   tmo_INCNTIV       +       //*성과급        PY01-AMT(38)*/
                                   tmo_NOREST_ALW    +       //*연월차수당    PY01-AMT(39)*/
                                   tmo_TVAC_BON       +      //*명절휴가비       PY01-AMT(81)*/
                                   tmo_RSRCH_ALW      +      //*연구보조비       PY01-AMT(82)*/
                                   tmo_NT_TEACH_S     +      //*국고교원보조     PY01-AMT(83)*/
                                   tmo_FX_EDU_S       +      //*정액교육지원비   PY01-AMT(84)*/
                                   tmo_TEXT_RSRCH     +      //*교재연구비       PY01-AMT(85)*/
                                   tmo_PROF_RSRCH     +      //*교수직연구비                 */
                                   tmo_PROF_DENBN     +      //*교수직치과성과급             */
                                   tmo_TVAC_WKALW     +      //*명절근무수당                 */
                                   tmo_SP_C_ALW       +      //*별정직책수당                 */
                                   tmo_SP_P_ALW       +      //*별정업무보조수당             */
                                   tmo_ONWTCH_MN      +      //*당직비
                                   tmo_TRA_SPRT_ALW   +
                                   tmo_COO_TRT_ALW    +      //* 야간가산금
                                   tmo_SP_E_ALW       ;      //*별정전문직수당               */


                //*------- 실수령액＝급여총액－공제액계 ----------*/
                tmo_D_MONY_SUM := (tmo_PY_FUND_MN +     //*급여기금출연금*/
                                   //tmo_PY_GATAX_C +      //*갑근세징수액  */
                                   //tmo_PY_RES_TAX +      //*급여주민세    */
                                   tmo_BNS_FUND_MN+      //*상여기금출연*/
                                   //tmo_BNS_GATAX_C+      //*상여갑근세징수*/
                                   //tmo_BNS_RES_TAX+      //*상여주민세*/
                                   tmo_JAEH_SVG   +      //*재형저축*/
                                   tmo_WKER_SVG   +      //*근로자장기저축*/
                                   tmo_RURAL_TAX  +      //*농어촌특별세*/
                                   tmo_EXEMPT     +      //*비과세*/
                                   tmo_TEACH_MN   +      //*교원공제금*/
                                   tmo_TEACH_LND  +      //*교원공제대출*/
                                   tmo_NPEN_MONY  +      //*국민연금*/
                                   tmo_CAREINS_MN +      //*의료보험료*/
                                   tmo_VILBNK_RPY +      //*마을금고상환*/
                                   tmo_UNFEE_DED  +      //*노조회비*/
                                   tmo_DON_DED    +      //*기숙사비*/
                                   tmo_LFUND_DED  +      //*장기발전기금*/
                                   tmo_ASCN_DED   +      //*간호협회비*/
                                   tmo_HAMSU_DED  +      //*함수회비*/
                                   tmo_PARKI_DED  +      //*주차요금*/
                                   tmo_BNKLN_DED  +      //*은행대출상환*/
                                   tmo_DONAT_MONY +      //*기부금*/
                                   tmo_OTH_TENNIS +      //*기타테니스*/
                                   //tmo_OTH_DR     +      //*기타의국*/
                                   tmo_OTH_INLAB  +      //*기타내과임상*/
                                   tmo_OTH_D_MN1  +      //*기타공제금액1*/
                                   tmo_OTH_D_MN2  +      //*기타공제금액2*/
                                   tmo_DEPOSIT    +      //*정산예치금*/
                                   tmo_BOOK_MAGA  +      //*도서잡지대*/
                                   tmo_EMP_INS    +      //*고용보험*/
                                   tmo_INDI_INS   ) ;    //*산재보험*/

                if tmo_PY_GATAX_C + tmo_BNS_GATAX_C > 0 then begin
                   tmo_D_MONY_SUM := tmo_D_MONY_SUM + tmo_PY_GATAX_C  + tmo_BNS_GATAX_C;
                end;

                if tmo_PY_RES_TAX + tmo_BNS_RES_TAX > 0 then begin
                   tmo_D_MONY_SUM := tmo_D_MONY_SUM + tmo_PY_RES_TAX + tmo_BNS_RES_TAX;
                end;

                //실수령액을 계산하지 않았구만...
                tmo_NETINCOM := tmo_PY_T_SUM - tmo_D_MONY_SUM;

                //*계산내역 저장. 실패값은 + 시킨다.*/
                if fn_update_pay() <> SUCCESS then begin
                   Inc(fail_cnt);
                   mListBox.Refresh;
                end;

                mListBox.Refresh;

                Next;
          end;  //* end of while- 모든 해당직원의 급여를 계산한다. */
     end;

     wADOQuery.Destroy;

     Result := fail_cnt;
end;



procedure Proce_calc_kita();
begin

    //* 기타계산처리 */
    fn_calc_kita();

    //*  급여총액에서 의료보험 계산에 포함되지 않는 지급금액을 제하고,
    //                                      의료보험료,등급을 계산한다.  */
    tmo_CAREINS_MN := fn_get_care();

    //*  입사1개월 미만자 일할계산 처리 */
    if ( tem_IN_HOSPI_YM = PAY_YM ) then
    begin
        if ( tem_IN_HOSPI_DD <> '01') then
           fn_calc_ilhal1();
    end;

    //*** 인사발령（파견，휴직，정직）에　따른　일할계산 후　의료보험재계산 **/
    if ( i_pay_condition = 2 ) or
       ( i_pay_condition = 3 ) then
    begin
        fn_calc_ilhal2();
        fn_get_care();
    end;


    tmo_DEPOSIT := tsa_DEPOSIT; //*정산예치금*/

    //*  고용보험 계산에 포함되는 지급금액을 모두 더하고,
    //                             고용보험료,등급을 계산한다.  */
    tmo_EMP_INS  := fn_get_emp();

    //**** tmo_B_RATE = FTMP1 ;    상여지급율      */


end;

{*----------------------------------------------------------------------------*
 *    일반직       월급여 계산                                        *
 *----------------------------------------------------------------------------*}
procedure calc_pay_in_all();
var
  sNum : Integer;
begin
        //*    본봉 = 직무급 본봉 + 호봉급 본봉    */
    tmo_PYMT_HUND   :=   fn_get_BONBONG();
    tmo_PYMT_BON    :=   tmo_PYMT_HUND;

        //*    직책수당        */
    if ( Length(tsa_DUTY_ALWCD) > 0 ) then
    begin
        tmo_DUTY_ALW    :=   fn_get_pynmmt('SC',tsa_DUTY_ALWCD);
    end;

        //*    기술수당        */
    if ( Length(tsa_TECH_ALWCD) > 0 ) then
    begin
        tmo_TECH_ALW    :=   fn_get_pynmmt('SE',tsa_TECH_ALWCD);
    end;
        //*    출납수당        */
    if ( Length(tsa_MNTR_ALWCD) > 0 ) then
    begin
        tmo_MNTR_ALW    :=   fn_get_pynmmt('SU',tsa_MNTR_ALWCD);
    end;
        //*    별정수당        */
    if ( Length(tsa_SPEC_ALWCD) > 0 ) then
    begin
        tmo_SPEC_ALW    :=   fn_get_pynmmt('SD',tsa_SPEC_ALWCD);
    end;
        //*    별정(직책)수당  */
    if ( Length(tsa_SP_C_ALWCD) > 0 ) then
    begin
        tmo_SP_C_ALW    :=   fn_get_pynmmt('S2',tsa_SP_C_ALWCD);
    end;
        //*    별정(업무보조)수당  */
    if ( Length(tsa_SP_P_ALWCD) > 0 ) then
    begin
        tmo_SP_P_ALW    :=   fn_get_pynmmt('S3',tsa_SP_P_ALWCD);
    end;
        //*    별정(전문직)수당  */
    if ( Length(tsa_SP_E_ALWCD) > 0 ) then
    begin
        tmo_SP_E_ALW    :=   fn_get_pynmmt('S4',tsa_SP_E_ALWCD);
    end;
        //*    감사수당        */
    if ( Length(tsa_AUDT_ALWCD) > 0 ) then
    begin
        tmo_AUDT_ALW    :=   fn_get_pynmmt('SO',tsa_AUDT_ALWCD);
    end;
        //*    비서수당        */
    if ( Length(tsa_SEC_ALWCD) > 0 ) then
    begin
        tmo_SEC_ALW     :=   fn_get_pynmmt('SP',tsa_SEC_ALWCD);
    end;
        //*    반장수당        */
    if ( Length(tsa_LDR_ALWCD) > 0 ) then
    begin
        tmo_LDR_ALW     :=   0;
        //tmo_LDR_ALW     :=   fn_get_pynmmt('SQ',tsa_LDR_ALWCD);
    end;
        //*    정액수당        */
    if ( Length(tsa_FXMN_ALWCD) > 0 ) then
    begin
        tmo_FXMN_ALW    :=   fn_get_pynmmt('ST',tsa_FXMN_ALWCD);
    end;
        //*    장기근속수당        */
    get_lterm();
    if ( Length(c_CTMP1) > 0 ) then
    begin
        tmo_LTERM_ALW   :=   fn_get_pynmmt('EH',c_CTMP1);
    end;
        //*    가계보조수당        */
    get_lvsprt_cd();
    if ( Length(c_CTMP1) > 0 ) then
    begin
        tmo_LVSPRT_ALW  :=  fn_get_pynmmt('EI',c_CTMP1);
    end;
        //*    급식보조수당        */
    tmo_MEAL_SPRT_M :=   fn_get_pynmmt('EM','1');

        //*    교통보조수당        */
    get_traf_sprt();
    if ( Length(c_CTMP1) > 0 ) then
    begin
        tmo_TRAF_SPRT_M :=   fn_get_pynmmt('SL',c_CTMP1);
    end;

    //*    가족수당        */
    sNum := 0;
    if ( Trim(tsa_SPSE) <> '' ) then //*배우자이 1이상이면 */
    begin
        sNum := sNum + StrToInt(tsa_SPSE);
        tmo_FAMLY_ALW   :=   fn_get_pynmmt('EK','1');
        tmo_FAMLY_ALW   :=   ( tmo_FAMLY_ALW * StrToInt(tsa_SPSE) ) ;
    end;
    if ( tsa_SPRT > 0 ) then //*부양가족이 1이상이면 */
    begin
        if ( (sNum + tsa_SPRT) > 5 ) then
            tmo_FAMLY_ALW   :=   ( tmo_FAMLY_ALW * (20000 * (5 - tsa_SPRT)) )
        else
          tmo_FAMLY_ALW   :=   tmo_FAMLY_ALW + ( 20000 * tsa_SPRT ) ;
    end;

        //*    위험수당        */
    if ( Length(tsa_DNGR_ALWCD) > 0 ) then
    begin
        tmo_DNGR_ALW    :=   fn_get_pynmmt('SF',tsa_DNGR_ALWCD);
    end;
        //*    명절휴가비        */

        {/*    대우수당 : 인사규정에　의거　대우직원으로　선발된 자에　
                           대하여　지급. 월기본급여의　６％를　지급한다．*}
    if ( tsa_DWOO_ALWCD = 'D' ) then
    begin
      tmo_DWOO_ALW := Trunc( tmo_PYMT_HUND / 1.4 * 0.06 ) ;
      tmo_DWOO_ALW := cut_10( tmo_DWOO_ALW + 5 );
    end;

      //*    업무보조수당        */
    if ( Length(tsa_PRMT_ALWCD) > 0 ) then
    begin
        tmo_PRMT_ALW    :=   fn_get_pynmmt('SR',tsa_PRMT_ALWCD);
    end;

    //*    기타수당2 =>보건수당 -- 보건수당으로로 할당... 20040901 수정 */
    tmo_OTH2_ALW    := tsa_WOBO_MN;
    //*    대민업무지원비 - 대민지원비  */
    if Copy(PAY_DT,5,2) = '10' then
       tmo_OTH1_ALW    :=   fn_get_pynmmt('E6','02');
       //*    기타수당3   */
    if ( Length(tsa_OTH3_ALWCD) > 0 ) then
    begin
        tmo_OTH3_ALW    :=   fn_get_pynmmt('E6',tsa_OTH3_ALWCD);
    end;

(*

    if tsa_TEEN_FEE > 0 then
    begin
        if ( PAY_MM = '03' ) or
           ( PAY_MM = '05' ) or
           ( PAY_MM = '08' ) or
           ( PAY_MM = '11' ) then
        begin
           tmo_TEEN_FEE   :=  tsa_TEEN_FEE;
        end;
    end;

          //*    대학학자금        */
    if ( ( PAY_MM = '03') or
         ( PAY_MM = '09')) and
         ( tsa_UNIV_FEE > 0 ) then
    begin
       tmo_UNIV_SPRT := tsa_UNIV_FEE ;
    end;
*)
    if ( PAY_MM = '03' ) or
       ( PAY_MM = '05' ) or
       ( PAY_MM = '08' ) or
       ( PAY_MM = '11' ) then
    begin
       tmo_TEEN_FEE   :=  get_SCHFREE('1');
    end;

          //*    대학학자금        */
    if ( ( PAY_MM = '03') or
         ( PAY_MM = '09')) then

    begin
       tmo_UNIV_SPRT := get_SCHFREE('2');
    end;

       //***  당직비 ***/
    tmo_ONWTCH_MN := get_DANGJIK();

    //** 기타지급금 **/
    tmo_OTHER_PY1 := tsa_OTH_PY1 ;
    tmo_OTHER_PY2 := tsa_OTH_PY2 ;

       //*    통상임금   구해야 한다...!!!! 반드시!!!!*/
(*
    tmo_NORMAL_SAL   :=     tmo_PYMT_HUND  + //* 100%본봉     */
                            tmo_DUTY_ALW   + //* 직책수당     */
                            tmo_TECH_ALW   + //* 기술수당     */
                            tmo_MNTR_ALW   + //* 출납수당     */
                            tmo_SPEC_ALW   + //* 별정수당     */
                            tmo_SP_C_ALW   + //* 별정(직책)수당       */
                            tmo_SP_E_ALW   + //* 별정(전문직)수당     */
                            tmo_AUDT_ALW   + //* 감사수당     */
                            tmo_LDR_ALW    + //* 반장수당     */
                            tmo_LTERM_ALW  + //* 장기근속수당 */
                            tmo_LVSPRT_ALW + //* 가계보조수당 */
                            tmo_MEAL_SPRT_M+ //* 급식보조비   */
                            tmo_TRAF_SPRT_M+ //* 교통보조비   */
                            tmo_DNGR_ALW   + //* 위험수당     */
                            tmo_DWOO_ALW  ;  //* 대우수당     */
*)
    tmo_NORMAL_SAL   :=     tmo_PYMT_BON  + //* 100%본봉     */
                            tmo_DUTY_ALW   + //* 직책수당     */
                            tmo_TECH_ALW   + //* 기술수당     */
                            tmo_MNTR_ALW   + //* 출납수당     */
                            tmo_SPEC_ALW   + //* 별정수당     */
                            tmo_LTERM_ALW  + //* 장기근속수당 */
                            tmo_LVSPRT_ALW + //* 가계보조수당 */
                            tmo_MEAL_SPRT_M+ //* 급식보조비   */
                            tmo_TRAF_SPRT_M+ //* 교통보조비   */
                            tmo_DNGR_ALW   ; //* 위험수당     */

       //*    근태와 관련된 수당들을 구한다. */
    get_guntae();

end;

{*----------------------------------------------------------------------------*
 *      본봉 계산 ( 일반직  )                                                 *
 *                                                                            *
 *     직무급에서  직급으로 찾은 금액과                                       *
 *     호봉급에서  호봉으로 찾은 호봉급 금액을 더한다.                        *
 *     수당테이블에서 직급으로 찾은 금액을 더한다.                            *
 *----------------------------------------------------------------------------*}
function   fn_get_BONBONG() : Integer;
var
  i_return : Integer;
begin
    Result := 0;
    i_return := 0;

    //* 직무급 본봉 산정 */
    if ( Length(tsa_POSRK_CD) > 0 ) then
    begin
        i_return :=  fn_get_pynmmt('EA',tsa_POSRK_CD);
        //tmo_JOB_ALW := i_return;
        //tmo_HAMSU_DED := i_return;
    end;
    //* 직무급 본봉에 호봉급 본봉을 더하여 본봉 산정 */
    i_return := i_return + fn_get_hobonbong();

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *      호봉급본봉 산정 - 급여항목금액Table(GBPYNMMT) 읽기                    *
 *----------------------------------------------------------------------------*}
function    fn_get_hobonbong() : Integer;
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
  result := 0;
  i_NTMP1 := 0;

  get_sagyi();

  if ( Length(tsa_NEW_PYSTEP) = 0 ) then
  begin
      Result := i_NTMP1 ;
      Exit;
  end;
  if ( Length(tsa_NEW_PYSTEP) = 1 ) then
  begin
   tsa_NEW_PYSTEP := '0' + tsa_NEW_PYSTEP;
  end;
  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;

  With wADOQuery do
  begin
    try
      Sql.Clear;

      sSql := 'SELECT   ITM_MN   FROM  GBPYNMMT     '+
              'WHERE  ITM_LAR_CD = ''EB'' '+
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
           ShowMessage('호봉급본봉 읽기오류' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
  end;

  Result := i_NTMP1;
end;

{*----------------------------------------------------------------------------*
 *  직급코드로 일반직과 운영기능직을 구분하는 함수                            *
 *----------------------------------------------------------------------------*}
procedure get_sagyi();
begin
    c_CTMP_JIK := '';

    if ( ( tsa_JOBTYPE_CD = '01') or
         ( tsa_JOBTYPE_CD = '02') or
         ( tsa_JOBTYPE_CD = '03') or
         ( tsa_JOBTYPE_CD = '04') or
         ( tsa_JOBTYPE_CD = '31') or
         ( tsa_JOBTYPE_CD = '32') or
         ( tsa_JOBTYPE_CD = '33') or
         ( tsa_JOBTYPE_CD = '34') or
         ( tsa_JOBTYPE_CD = '35') or
         ( tsa_JOBTYPE_CD = '36') or
         ( tsa_JOBTYPE_CD = '37') or
         ( tsa_JOBTYPE_CD = '38') or
         ( tsa_JOBTYPE_CD = '47') or
         ( tsa_JOBTYPE_CD = '71') or
         ( tsa_JOBTYPE_CD = '72') or
         ( tsa_JOBTYPE_CD = '73') or
         ( tsa_JOBTYPE_CD = '74') or
         ( tsa_JOBTYPE_CD = '75') or
         ( tsa_JOBTYPE_CD = '76') or
         ( tsa_JOBTYPE_CD = '44') or
         ( tsa_JOBTYPE_CD = '45') or
         ( tsa_JOBTYPE_CD = '77') ) then
    begin
        c_CTMP_JIK := '1' ;  //*일반직종인 경우*/
    end
    else if ( ( tsa_JOBTYPE_CD = '40') or
              ( tsa_JOBTYPE_CD = '43') or
              ( tsa_JOBTYPE_CD = '46') or 
              ( tsa_JOBTYPE_CD = '48') or 
              ( tsa_JOBTYPE_CD = '81')  ) then
    begin
        c_CTMP_JIK := '2' ;  //*운영기능 직종인 경우*/
    end
    else if (tsa_JOBTYPE_CD = '16') then
        c_CTMP_JIK := '3' ;

end;



{*----------------------------------------------------------------------------*
   장기근속기준 구하기 =   5년 이하 : 없음
                           5년 ~  9년 : 4
                          10년 ~ 14년 : 3
                          15년 ~ 19년 : 2
                             20년이상 : 1
 *----------------------------------------------------------------------------*}
function get_lterm() : Integer;
begin
    c_CTMP1 := '' ;         //*넘겨줄 값  */
    i_NTMP1 := 0 ;         //*근속년수   */
    i_NTMP2 := 0 ;         //*근속개월수 */
    i_NTMP3 := 0 ;         //*근속년수 산정용 임시변수 */

    i_NTMP2 :=  ( StrToInt( PAY_YYYY ) - StrToInt( tem_IN_HOSPI_YY ) ) * 12
             + ( StrToInt( PAY_MM   ) + 1 ) - StrToInt( tem_IN_HOSPI_MM ) ;

    i_NTMP1 := Trunc(i_NTMP2 / 12) ;

    i_NTMP3 := i_NTMP2 mod 12 ;

    if ( i_NTMP3 = 0 ) then
        Dec(i_NTMP1);


    if ( i_NTMP1 < 5 ) then
        c_CTMP1 := ''
    else if ( i_NTMP1 >=  5) and (i_NTMP1 < 10 ) then
        c_CTMP1 := '4'
    else if ( i_NTMP1 >= 10) and (i_NTMP1 < 15 ) then
        c_CTMP1 := '3'
    else if ( i_NTMP1 >= 15) and (i_NTMP1 < 20 ) then
        c_CTMP1 := '2'
    else if ( i_NTMP1 >= 20) and (i_NTMP1 < 21 ) then
        c_CTMP1 := '1'
    else if ( i_NTMP1 >= 21) and (i_NTMP1 < 24 ) then
        c_CTMP1 := '5'
    else if (i_NTMP1 >= 25 ) then
        c_CTMP1 := '6';

    Result := 0;
end;

{*----------------------------------------------------------------------------*
   가계보조수당 코드 구하기 =  직급이 '34','35','36' 이거나
                               직종이 운영기능직종(40,43,48,81)이면서
                               직급이 '45','46'          이면 : 1
                                      '47','48','49'     이면 : 2
 *----------------------------------------------------------------------------*}
function get_lvsprt_cd() : Integer;
begin
    c_CTMP1 := '' ;         //* 넘겨줄 값 */

    get_sagyi();

    if ( Copy( c_CTMP_JIK,1,1) = '1' ) then  //일반
    begin
    if ( ( tsa_POSRK_CD = '34') or
         ( tsa_POSRK_CD = '35') or
         ( tsa_POSRK_CD = '36') ) then
        c_CTMP1 := '1' ;
    end
    else if ( Copy( c_CTMP_JIK,1,1) = '2' ) then   //운영기능
    begin
    if ( ( tsa_POSRK_CD = '45') or
         ( tsa_POSRK_CD = '46') ) then
        c_CTMP1 := '1'
    else if ( ( tsa_POSRK_CD = '47') or
              ( tsa_POSRK_CD = '48') or
              ( tsa_POSRK_CD = '49') ) then
        c_CTMP1 := '2' ;

    end
    else if ( Copy( c_CTMP_JIK,1,1) = '3' ) then    //전공의
    begin
      c_CTMP1 := '1' ;
    end
    else
         c_CTMP1 := '';
(*
    if ( ( tsa_POSRK_CD = '34') or
         ( tsa_POSRK_CD = '35') or
         ( tsa_POSRK_CD = '36') ) then
        c_CTMP1 := '1'
    else
    begin
        get_sagyi();

        if ( Copy( c_CTMP_JIK,1,1) = '2' ) then
        begin
            if ( ( tsa_POSRK_CD = '45') or
                 ( tsa_POSRK_CD = '46')) then
                c_CTMP1 := '1';

            if ( ( tsa_POSRK_CD = '47') or
                 ( tsa_POSRK_CD = '48') or
                 ( tsa_POSRK_CD = '49') ) then
                c_CTMP1 := '2';
        end
        else
            c_CTMP1 := '';
    end;
*)    
    Result := 0;
end;

{*----------------------------------------------------------------------------*
   교통보조비 구하기
 *----------------------------------------------------------------------------*}
function get_traf_sprt() : Integer;
begin
    c_CTMP1 := '' ;         //*넘겨줄 값*/

    get_sagyi();

    if Trim(tsa_OTH1_ALWCD) <> '' then
    begin
        c_CTMP1 := '2';
    end
    else
    begin
        //* 직급이 04 -> 행정처장 : 교통보조비 40만원 */
        if ( ( c_CTMP_JIK = '1') and
             ( tsa_POSRK_CD = '04')  ) then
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
 *    근태와 관련이 있는 수당항목들을 구한다.                                 *
 *----------------------------------------------------------------------------*}
procedure get_guntae();
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
  Old_Temp : LongInt;
begin
  i_NTMP1 := 0;
  Old_Temp := 0;

  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;

  With wADOQuery do
  begin
    try
      Sql.Clear;

      {******* 전월급여실적으로 통상임금을 구함 *******}
      sSql := ' SELECT /*+ parallel (gbmosalt,6) */     '+
              '        ISNULL( SUM( PYMT_HUND ), -1 ),   '+
              '        ISNULL( SUM( NORMAL_SAL), -1 )   '+
              '   FROM GBMOSALT                         '+
              '  WHERE PY_DT LIKE :PAY_YM_1 || ''%''      '+
              '    AND ID    =  :tsa_ID                ';

      Sql.Add(sSql);
      Parameters.ParamByName('PAY_YM_1').Value := PAY_YM_1;
      Parameters.ParamByName('tsa_ID').Value := tsa_ID;

      Open;
      i_NTMP1 := Fields[0].AsInteger;
      Old_Temp := Fields[1].AsInteger;
      wADOQuery.Destroy;
    except
        on E: Exception do
        begin
           i_NORMAL_SAL1 := 0 ; //* 전월급여 실적이 없다면 계산하지 않도록 하기 위해 1999.08.16 */
           wADOQuery.Destroy;
           ShowMessage('전월 본봉 ERROR' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
  end;

    //*전월급여 실적이 없다면 계산하지 않도록 하기 위해 1999.08.16 */
    if ( i_NTMP1 < 0 ) then //* 주의!!!!-> 전월급여실적이 없어도 ?SQL_NOT_FOUND로 떨어지지 않음 */
    begin
        i_NORMAL_SAL1 := 0 ; //* 전월급여 실적이 없다면 계산하지 않도록 하기 위해 1999.08.16 */
    end
    else
    begin
        i_NORMAL_SAL1 :=  Old_Temp;

(*
        i_NORMAL_SAL1 := tmo_PYMT_HUND + ( i_NTMP1 - tmo_PYMT_HUND );
        i_NORMAL_SAL1 := i_NORMAL_SAL1   +
                          tmo_DUTY_ALW   +   //* PY01-AMT(3)  직책수당     */
                          tmo_TECH_ALW   +   //* PY01-AMT(7)  기술수당     */
                          tmo_MNTR_ALW   +   //* PY01-AMT(8)  출납수당     */
                          tmo_SPEC_ALW   +   //* PY01-AMT(9)  별정수당     */
                          tmo_SP_C_ALW   +   //*              별정(직책)수당       */
                          tmo_SP_E_ALW   +   //*              별정(전문직)수당     */
                          tmo_AUDT_ALW   +   //* PY01-AMT(10) 감사수당     */
                          tmo_LDR_ALW    +   //* PY01-AMT(12) 반장수당     */
                          tmo_LTERM_ALW  +   //* PY01-AMT(14) 장기근속수당 */
                          tmo_LVSPRT_ALW +   //* PY01-AMT(15) 가계보조수당 */
                          tmo_MEAL_SPRT_M+   //* PY01-AMT(16) 급식보조비   */
                          tmo_TRAF_SPRT_M+   //* PY01-AMT(17) 교통보조비   */
                          tmo_DNGR_ALW   +   //* PY01-AMT(19) 위험수당     */
                          tmo_DWOO_ALW   ;   //*              대우수당     */
*)
    end;

    //* 휴일근무 수당  */
    tmo_HOLI_ALW  :=  fn_get_holi_alw();

    //* 시간외근무 수당  */
    tmo_OT_ALW    :=  fn_get_ot_alw();

    //* 야간근무 수당  */
    tmo_NGT_ALW   :=  fn_get_ngt_alw();

    //* 야간가산수당
    //tmo_OT_TM3   :=   fn_get_ngtOT_alw();
    tmo_COO_TRT_ALW :=   fn_get_ngtOT_alw();

    //* 통산야간근무 수당  */
    tmo_NNGT_ALW  :=  fn_get_nngt_alw();

    //* 명절근무 수당  */
    tmo_TVAC_WKALW :=  fn_get_tvac_wkalw();
end;

{*----------------------------------------------------------------------------*
 *   휴일근무 수당 계산                                                       *
 *----------------------------------------------------------------------------*}
function  fn_get_holi_alw() : Integer;
var
  i_return : Integer;
begin
    i_return := 0;
    i_NTMP1 := 0 ;
    i_FTMP1 := 0.000 ;


    if  ( tsa_OT_HOL_WK > 0 ) then  //* 휴일근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;

        i_FTMP1 := ((i_NTMP1 / 23) * 1.5)  ;
        //i_FTMP1 := Trunc((i_NTMP1 / 23) * 1.5)  ;
        i_NTMP1 := Trunc( i_FTMP1 * tsa_OT_HOL_WK );

        i_NTMP1 := KRound( i_NTMP1);
    end;

    i_return :=  i_NTMP1;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   시간외근무 수당 계산                                                     *
 *----------------------------------------------------------------------------*}
function fn_get_ot_alw() : Integer;
var
  i_return : Integer;
begin
    i_return := 0;
    i_NTMP1 := 0;
    i_FTMP1 := 0.000 ;

    if  ( tsa_OT_OVR_TM > 0 ) then  //* 시간외근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;

        //i_FTMP1 := Trunc((i_NTMP1 / 184) * 1.5) ;
        i_FTMP1 := ((i_NTMP1 / 184) * 1.5) ;
        i_NTMP1 := Trunc( i_FTMP1 * tsa_OT_OVR_TM );

        i_NTMP1 := KRound( i_NTMP1 );
    end;

    i_return :=  i_NTMP1;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   야간근무 수당 계산                                                       *
 *----------------------------------------------------------------------------*}
function fn_get_ngt_alw() : Integer;
var
  i_return : Integer;
begin
    i_return := 0;
    i_NTMP1 := 0 ;
    i_FTMP1 := 0.000 ;

    if  ( tsa_OT_NGT_TM > 0 ) then  //* 야간근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;
        //i_FTMP1 := Trunc((i_NTMP1 / 23) * 1.5)  ;
        i_FTMP1 := ((i_NTMP1 / 23) * 1.5)  ;
        i_NTMP1 := Trunc( i_FTMP1 * tsa_OT_NGT_TM );
        i_NTMP1 := KRound( i_NTMP1);
    end;

    i_return :=  i_NTMP1;

    Result := i_return;
end;


{*----------------------------------------------------------------------------*
 *   야간가산 수당 계산                                                       *
 *----------------------------------------------------------------------------*}
function fn_get_ngtOT_alw() : Integer;
var
  i_return : Integer;
begin
    i_return := 0;
    i_NTMP1 := 0 ;

    if  ( tsa_OT_TM3 > 0 ) then  //* 야간근무시간이 있다면 */
    begin
        i_NTMP1 := ( 6000 * tsa_OT_TM3 );
        //i_NTMP1 := ( 36000 * tsa_OT_TM3 );
        i_NTMP1 := cut_10( i_NTMP1 + 5 );
    end;

    Result := i_NTMP1;
end;


{*----------------------------------------------------------------------------*
 *   통상야간근무 수당 계산                                                   *
 *----------------------------------------------------------------------------*}
function fn_get_nngt_alw() : Integer;
var
  i_return : Integer;
begin
    i_return := 0;
    i_NTMP1 := 0 ;
    i_FTMP1 := 0.000;
    
    if  ( tsa_OT_NORMAL > 0 ) then  //* 통상야간근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;
        i_FTMP1 :=  (i_NTMP1 / 184) * 0.5  ;
        i_NTMP1 := Trunc( i_FTMP1 * tsa_OT_NORMAL);
        i_NTMP1 := KRound( i_NTMP1);
    end;

    i_return :=  i_NTMP1;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *   명절근무 수당 계산                                                       *
 *----------------------------------------------------------------------------*}
function fn_get_tvac_wkalw() : Integer;
var
  i_return : Integer;
begin
    i_return := 0;
    i_NTMP1 := 0 ;
    i_FTMP1 := 0.000;

    if  ( tsa_OT_TM1 > 0 ) then  //* 명절근무시간이 있다면 */
    begin
        i_NTMP1 := i_NORMAL_SAL1;
        //i_FTMP1 := Trunc((i_NTMP1  / 184) * 0.5)  ;
        i_FTMP1 := ((i_NTMP1  / 184) * 0.5)  ;
        i_NTMP1 := Trunc( i_FTMP1 * (tsa_OT_TM1));
        i_NTMP1 := KRound( i_NTMP1 );
    end;


    //*--<휴일수당　일괄지급>---------------*/
    if ( Copy( KITA2,1,1) = '5' ) then
    begin
        if ( Copy( tem_IN_HOSPI_MM,1,6) = Copy(PAY_MM,1,6 ) ) then //*지급월에 입사자*/
        begin
            if ( Copy( tem_IN_HOSPI_DD,1,2) = '01') or
               ( tsa_RET_DT > FPAY_DT ) then
            begin
            //*-- 근로자의날 근무 여부를 읽어서 지급여부 결정함 --*/
                if ( fn_find_maynot( tsa_ID ) = FAILURE ) then
                begin
                    i_return := i_return + cut_10( Trunc( tmo_NORMAL_SAL / 23 * 1.5 ) + 5 ) ;
                end;
            end;
        end
        else
        begin
            //*-- 근로자의날 근무 여부를 읽어서 지급여부 결정함 --*/
            if ( fn_find_maynot( tsa_ID ) = FAILURE ) then
            begin
                i_return := i_return + cut_10( Trunc( tmo_NORMAL_SAL / 23 * 1.5 ) + 5 ) ;
            end;
        end;

        //***-- 직종이 감사(02),행정처장(04)는 근로자의 날에 근무했어도 명절근무수당 지급하지 않는다. --***/
        if ( Copy( tsa_JOBTYPE_CD,1,2) = '02') or
           ( Copy( tsa_JOBTYPE_CD,1,2) = '04') then
            i_return := 0 ;

    end;

    i_return :=  i_NTMP1 + i_return ;

    Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *  근로자의날에 근무했었는지 여부판단                                        *
 *----------------------------------------------------------------------------*}
function fn_find_maynot( code1:String ) : Integer;
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
  Result := 0;
  temp_ID :=  NULL;

  temp_ID := code1;

  i_NTMP1 := 0;

  wADOQuery := TADOQuery.Create(Application);
  wADOQuery.Connection := GBDMS.ADOConnection1;

  With wADOQuery do
  begin
    try
      Sql.Clear;

    sSql := 'SELECT   COUNT(*) FROM   GBMAYNOT                '+
            ' WHERE   YEAR      = :PAY_YYYY   '+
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
           ShowMessage('근로자의날 미근무자 테이블 읽기 ERROR' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
  end;

  if( i_NTMP1 >= 1 ) then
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
  i_ILGAN,i_base_1 : Integer;
  NPY_MON1 : String;
begin
    i_ILGAN := 0;
    i_base_1 := 0;
    NPY_MON1 := '';

    //*  재형저축(근로자장기저축)불입액 공제   */
    fn_get_jaejec();

    //*  교원공제금　산정          */
    if ( tsa_TEACH_NUM > 0 ) then
    begin
        tmo_TEACH_MN := fn_get_teacher();
        tmo_TEACH_LND := tsa_TEACH_LND ;

      if ( Copy( tsa_RET_DT,1,6) = Copy(PAY_DT,1,6 ) ) then //***급여월 퇴직자는 교원공제 안한다.***/
          tmo_TEACH_LND := 0;
    end;


    //*  국민연금              */
    tmo_NPEN_MONY := fn_get_gugmin();

    //*  마을금고 대출이자     */
    //20040914 마을금고 상환금액가져오는 것으로 변경....
    tmo_VILBNK_RPY := fn_get_mawul( i_ILGAN );
    //tmo_VILBNK_RPY := fn_get_mawul( i_ILGAN );

    //* 노조비,기숙사비,장기발전,간호협회비,함수회비 등 개인별 공제코드성 공제 */
    get_gETC();

    //생휴공제
    //tmo_OTH_D_MN1 := tsa_OTH_D_MN1;      //*      기타공제금액1            AMT(70) 기타공제금액1*/
    //if (Copy(tsa_SSN,7,1) = '2') then
    //begin

      if StrToInt(Copy(PAY_YM,5,2)) <= 10 then
      begin
        NPY_MON1 := Copy(PAY_YM,1,4)  + '0' + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1);
      end
      else
      begin
        NPY_MON1 := Copy(PAY_YM,1,4)  + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1);
      end;

      i_base_1 := fn_get_bns_ago1(NPY_MON1); // 전월   기본 + 직책 + 별정 합계

     if Trim(fn_get_PYS_OT(tsa_ID,PAY_DT)) <> '' then
       tmo_OTH_D_MN2 := KRound(Trunc(i_base_1 * 1/30));      //*      기타공제금액1            AMT(70) 기타공제금액1*/
    //end;
    tmo_OTH_D_MN1 := tsa_OTH_D_MN1;      //*      기타공제금액2            AMT(71) 기타공제금액2*/

{    // 공제액계
    tmo_D_MONY_SUM :=     tmo_JAEH_SVG      //재형저축
                        + tmo_WKER_SVG      //근로자장기저축
                        + tmo_TEACH_LND     //교원공제금　
                        + tmo_NPEN_MONY     //국민연금
                        + tmo_VILBNK_RPY    //마을금고 대출이자
                        + tmo_UNFEE_DED     // 노조회비
                        + tmo_DON_DED       //기숙사비 공제
                        + tmo_LFUND_DED     //장기발전기금 공제
                        + tmo_ASCN_DED      //간호협회비 공제
                        + tmo_HAMSU_DED     //함수회비 공제
                        + tmo_PARKI_DED     //주차요금 공제
                        + tmo_BNKLN_DED     //은행대출금 공제
                        + tmo_DONAT_MONY    //기부금　１％공제
                        + tmo_OTH_TENNIS    //기타테니스
                        + tmo_OTH_DR        //기타의국
                        + tmo_OTH_INLAB     //기타내과임상
                        + tmo_OTH_D_MN1     //기타공제금액1
                        + tmo_OTH_D_MN2;    //기타공제금액2
}                        

end;

{*----------------------------------------------------------------------------*
 *   재형저축공제금액을  계산 ( 저축 master )                                 *
 *----------------------------------------------------------------------------*}
procedure fn_get_jaejec();
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    i_NTMP1  := 0 ;
    i_NTMP2  := 0 ;
    i_NTMP3  := 0 ;
    i_NTMP4  := 0 ;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    With wADOQuery do
    begin
      try
        Sql.Clear;

        sSql := 'SELECT COUNT(*)  FROM GBJAEHYT            '+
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
             ShowMessage('재형저축공제금액 읽기 ERROR' +#13#10+ '[' + E.Message + ']');
             Exit;
          end;
      end;
    end;

    if ( i_NTMP3 = 0 ) then
    begin
        tmo_JAEH_SVG := 0;
        tmo_WKER_SVG := 0;
    end;

    if ( i_NTMP3 > 0 ) then //*재형저축 사항 있는 자 */
    begin
        //* 종료구분에 'Y'로 셋팅되지 않은 자의 재형저축,장기저축을 읽는다. */
        wADOQuery := TADOQuery.Create(Application);
        wADOQuery.Connection := GBDMS.ADOConnection1;
        wRc := begin_work(wADOQuery);

        With wADOQuery do
        begin
          try
            Sql.Clear;

            sSql := 'SELECT  SUM( CASE SVG_CLS WHEN ''1'' THEN ISNULL(MN_PY_MONY,0)           '+
                    '                          WHEN ''3'' THEN ISNULL(MN_PY_MONY,0)            '+
                    '                          ELSE 0 END),            '+
                    '        SUM( CASE SVG_CLS WHEN ''2'' THEN ISNULL(MN_PY_MONY,0)            '+
                    '                          ELSE 0 END)            '+
                    '  FROM  GBJAEHYT            '+
                    'WHERE  ID = :tsa_ID      '+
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
                 ShowMessage('재형저축 공제금액 읽기 ERROR' +#13#10+ '[' + E.Message + ']');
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
        With wADOQuery do
        begin
          try
            Close;

            Sql.Clear;

            sSql := 'UPDATE  GBJAEHYT           '+
                    ' SET  YR_PY_MONY = DATEDIFF(DAY, CONVERT(DATE,SUBSTRING( PY_SDT,1,6) || ''01'',112),CONVERT(DATE,SUBSTRING(:PAY_DT,1,6) || ''01'',112))            '+
                    '                          * ( :tmo_JAEH_SVG + :tmo_WKER_SVG )            '+
                    'WHERE  ID = :tsa_ID      '+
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
                 ShowMessage('재형저축 공제금액 UPDATE ERROR' +#13#10+ '[' + E.Message + ']');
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
    get_gUNFEE();    //* 노조회비 공제   */

    //* 기숙사비 공제     */
    if ( Length( tsa_DON_DEDCD) > 0 ) then
    begin
        tmo_DON_DED   := fn_get_pynmmt('TY', tsa_DON_DEDCD );
    end;

    //* 장기발전기금 공제 */
    if ( tsa_LFUND_DEDCD <> '') then
    begin
        tmo_LFUND_DED := fn_get_pynmmt('T1',tsa_LFUND_DEDCD );
    end;

    //* 간호협회비 공제   */
    if ( Length(tsa_ASCN_DEDCD) > 0 ) then
    begin
        tmo_ASCN_DED  := fn_get_pynmmt('TZ',tsa_ASCN_DEDCD );
    end;

    //* 함춘회비 공제   */
    tmo_HAMSU_DED := fn_get_pynmmt('T3',tsa_HAMSU_DEDCD );

    //* 주차요금 공제   */
    tmo_PARKI_DED := fn_get_pynmmt('T2',tsa_PARKI_DEDCD );
 
    //* 은행대출금 공제  -수정요망 */
    tmo_BNKLN_DED := fn_get_pynmmt('',tsa_BNKLN_DEDCD );

    tmo_DONAT_MONY := get_gDONAT();    //*  기부금　１％공제  */

    get_gILBAN();    //*  일반    １％공제  */

    
    if ( tsa_ABS_DAYS <= 0 ) then      //*  결근일이 없다면 */
        tmo_PYMT_BON := tmo_PYMT_HUND  //* 본봉 = 본봉100% */
    else
        tmo_PYMT_BON := fn_get_absent();
end;

{*----------------------------------------------------------------------------*
    노조회비 공제
*-----------------------------------------------------------------------------*}
procedure get_gUNFEE();
begin
    //* 노조비공제코드에 T로 입력되어 있는 직원은 본봉100%의 0.015%를 공제함 */
    if ( Copy( tsa_UNFEE_DEDCD,1,1) = 'T' ) then
    begin
        tmo_UNFEE_DED := KRound( Trunc(tmo_PYMT_HUND * 0.015) ) ;
        //tmo_UNFEE_DED := cut_10( Trunc(tmo_PYMT_HUND * 0.015) ) ;
    end;
end;

{*----------------------------------------------------------------------------*
   일반１％공제　　IF      ACC-KITA1       =    2
*-----------------------------------------------------------------------------*}
function get_gILBAN():Integer;
begin
    //* 기타지급 코드에 2로 입력면 모든 직원은 본봉100%의 0.01%를 공제함 */
    if (  KITA1 = '2') then
    begin
       tmo_OTH_TENNIS := cut_10( Trunc(tmo_PYMT_HUND * 0.01) ) ;
       tmo_OTH_DR     := cut_10( Trunc(tmo_PYMT_HUND * 0.01) ) ;
       tmo_OTH_INLAB  := cut_10( Trunc(tmo_PYMT_HUND * 0.01) ) ;
    end;
    Result := SUCCESS;
end;



{*----------------------------------------------------------------------------*
 *   결근자 본봉계산                                                          *
 *----------------------------------------------------------------------------*}
function fn_get_absent():Integer;
var
  i_return : Integer;
begin
    i_return := 0;
    i_NTMP1  := 0;
    i_NTMP2  := 0;

    i_NTMP1   :=   Trunc( tmo_PYMT_HUND / 60 );
    i_NTMP1   :=   ( i_NTMP1 * tsa_ABS_DAYS );
    i_NTMP1   :=   cut_10(i_NTMP1);

    i_NTMP2   :=   Trunc( tmo_PYMT_HUND * 0.1 );

    if ( i_NTMP1 > i_NTMP2 ) then
        i_return := ( tmo_PYMT_BON - i_NTMP2 )
    else
        i_return := ( tmo_PYMT_BON - i_NTMP1 );
    Result := i_return ;
end;


{*----------------------------------------------------------------------------*
 *      상여금 계산                                                           *
 *----------------------------------------------------------------------------*}
function   fn_calc_bonus():Integer;
begin
    i_NTMP1   :=   0;
    i_NTMP2   :=   0;
    i_NTMP3   :=   0;
    if ( (PAY_MM <> '01') ) then
    //if ( (PAY_MM <> '01') or
    //     (PAY_MM <> '04') or
    //    (PAY_MM <> '10') ) then
    begin
        if ( tsa_ABS_DAYS > 0) then    // 결근일수
        begin
          i_NTMP1 :=  ( tmo_PYMT_BON  );    //본봉
          i_NTMP2 :=  cut_10( tmo_PYMT_BON + 5 );
        end
        else
        begin
          i_NTMP1 :=  ( tmo_PYMT_HUND );   ////*    본봉 = 직무급 본봉 + 호봉급 본봉    */
          i_NTMP2 :=  cut_10( tmo_PYMT_HUND + 5 );
        end;

        i_NTMP1 := i_NTMP1 + ( tmo_DUTY_ALW + tmo_SP_C_ALW ) ; //*직책수당과 별정직책수당을 더해야 함*/

        i_NTMP3 := Trunc(i_NTMP1 * StrToInt(SPC_RATE) / 100) ;

        Case ( StrToInt( BNS_KIND ) ) of
            1 : begin   //*  일반상여 처리          */
                  fn_calc_bns_1();
                end;
            2 : begin   //*  특별상여 처리          */
                  tmo_SPC_BNS   := i_NTMP1 ;
                  fn_calc_bns_2();
                end;
            3 : begin   //*  체력단련비 처리        */
                  tmo_PTRAIN_MN := i_NTMP2 ;
                  //* 직종이 '02','03','04'는 근속과 상관없이 그냥 지급한다. */
                 // if ( Copy(tsa_JOBTYPE_CD,1,2) <> '02') and
                 //    ( Copy(tsa_JOBTYPE_CD,1,2) <> '03') and
                 //    ( Copy(tsa_JOBTYPE_CD,1,2) <> '04') then
                      fn_calc_bns_3();
                end;
            5 : begin   //*  비정규상여 처리        */
  //**                tmo_INCNTIV   := i_NTMP3 ;  임시로 막음 99.08.13 **/
                  tmo_INCNTIV   := i_NTMP2 ; //*체력단련비 지급과 같은 내역으로*/
                  fn_calc_bns_5();
                end;
            else
              //
         end;
    end;

(*
    //* 기타계산처리 */
    fn_calc_kita();

    //*  급여총액에서 의료보험 계산에 포함되지 않는 지급금액을 제하고,
    //                                      의료보험료,등급을 계산한다.  */
    tmo_CAREINS_MN := fn_get_care();

    //*  입사1개월 미만자 일할계산 처리 */
    if ( tem_IN_HOSPI_YM = PAY_YM ) then
    begin
        if ( tem_IN_HOSPI_DD <> '01') then
           fn_calc_ilhal1();
    end;

    //*** 인사발령（파견，휴직，정직）에　따른　일할계산 후　의료보험재계산 **/
    if ( i_pay_condition = 2 ) or
       ( i_pay_condition = 3 ) then
    begin
        fn_calc_ilhal2();
        fn_get_care();
    end;


    tmo_DEPOSIT := tsa_DEPOSIT; //*정산예치금*/

    //*  고용보험 계산에 포함되는 지급금액을 모두 더하고,
    //                             고용보험료,등급을 계산한다.  */
    tmo_EMP_INS  := fn_get_emp();

    //**** tmo_B_RATE = FTMP1 ;    상여지급율      */
*)
    Result := 0 ;
end;

{*----------------------------------------------------------------------------*
 *   일반상여　　계산처리(3,6,9,10,12월）                                        *
 *----------------------------------------------------------------------------*}
procedure fn_calc_bns_1();
var
  Work_Month,Total_bns,i_base_0,i_base_1,i_base_2 : Integer;
  NPY_MON1,NPY_MON2 : String;
begin
    i_base_0  := 0 ;    //* i_base_0 -> 급여지급월 금액       */
    i_base_1  := 0 ;    //* i_base_1 -> 급여 지급 전월 금액   */
    i_base_2  := 0;
    Total_bns := 0;
    NPY_MON1 := '';
    NPY_MON2 := '';
    if (( PAY_MM = '03') or ( PAY_MM = '06') or
        ( PAY_MM = '09') or ( PAY_MM = '10') or
        ( PAY_MM = '12')) then
    begin
      Work_Month   :=   0;   //* 근속개월수 산정용  */
      Work_Month := fn_calc_work_mon(); //* 근속개월 산정용 함수로 */

      //if ( tsa_ABS_DAYS  > 0 ) then
        i_base_0 :=  ( tmo_PYMT_BON  );
      //else
      //  i_base_0 :=  ( tmo_PYMT_HUND );

      i_base_0 := ( i_base_0 + tmo_DUTY_ALW + tmo_SP_C_ALW  ); //* 급여지급월 금액  직책 + 별정직책     */

      // 상여게산 로직 변경
      // KRound(((현월 기본급 + 직책수당 + 별정수당) + (전월 기본급 + 직책수당 + 별정수당) + (전전월 기본급 + 직책수당 + 별정수당)) / 6)
      //i_base_1 := get_OldBnsPay(); // 전월,전전월 기본 + 직책 + 별정 합계

        if StrToInt(Copy(PAY_YM,5,2)) <= 10 then
        begin
          NPY_MON1 := Copy(PAY_YM,1,4)  + '0' + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1);
          NPY_MON2 := Copy(PAY_YM,1,4)  + '0' + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 2);
        end
        else
        begin
          NPY_MON1 := Copy(PAY_YM,1,4)  + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 1);
          NPY_MON2 := Copy(PAY_YM,1,4)  + IntToStr(StrToInt(Copy(PAY_YM,5,2)) - 2);
        end;

      i_base_1 := fn_get_bns_ago(NPY_MON1); // 전월   기본 + 직책 + 별정 합계
      i_base_2 := fn_get_bns_ago(NPY_MON2); // 전전월 기본 + 직책 + 별정 합계

      Total_bns  := i_base_0 + i_base_1 + i_base_2;

      /// (급여지급월 금액 + 직책 + 별정직책)에 연 250% 상여금지급인데 각 월에 50%씩 지급한다.
      tmo_BNS   := KRound(Trunc( Total_bns /  6 ))  ;

      ///20041020 신정선 담당자 확인 근속개월 필요없음..
(*
      if ( Work_Month < 3 ) then  //* 3개월미만 월할 계산  */
        tmo_BNS :=  KRound(Trunc( (tmo_BNS ) * (Work_Month / 3)));
*)

      if ( Trim( tsa_RET_DT ) > '' ) then
      begin
          if ( Copy( tsa_RET_DT,1,8) < '19990915' ) then
          begin
              i_base_0 := KRound(Trunc( tmo_BNS / 5 * 2 )) ;
          end;
      end;
            tmo_BNS   := cut_10( tmo_BNS + 5 )
    end;
end;



function fn_get_bns_ago1( mon:String ):Integer;
var
  i_return : Integer;
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;
    i_return   := 0; //* 넘겨줄 금액 = 전월 상여기초액 */

    i_NTMP1    :=    0;
    i_NTMP2    :=    0;

    tem_YM := ''   ;    //* 년월     */

    tem_YM := mon;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    With wADOQuery do
    begin
      try
        Sql.Clear;

        //* 전월 월별급여에서 상여기초금액을 찾는다. */
       sSql := 'select   /*+ parallel (gbmosalt,6) */                                      '+
               '           SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_HUND END )   '+
               '    from   GBMOSALT                                                        '+
               '   where   PY_DT  LIKE  :tem_YM || ''%''                                   '+
               '     and   ID      =    :tsa_ID                                            ';

        Sql.Add(sSql);
        Parameters.ParamByName('tem_YM').Value := tem_YM;
        Parameters.ParamByName('tsa_ID').Value := tsa_ID;

        Open;
        i_NTMP1 := Fields[0].AsInteger;
        wADOQuery.Destroy;
      except
          on E: Exception do
          begin
             g_error := TRUE;
             wADOQuery.Destroy;
             ShowMessage('전월금액읽기 오류' +#13#10+ '[' + E.Message + ']');
             Exit;
          end;
      end;
    end;

    i_return  := i_NTMP1 + i_NTMP2 ;
    Result := i_return ;
end;

{*------------------------------------------------------------------------------------------------*
 *   특정 개월전 상여기초액 구하기 (추후 소급계산 처리 완료시 소급파일 읽는 부분 염두에 두어야 함.*
 *------------------------------------------------------------------------------------------------*}
function fn_get_bns_ago( mon:String ):Integer;
var
  i_return : Integer;
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;
    i_return   := 0; //* 넘겨줄 금액 = 전월 상여기초액 */

    i_NTMP1    :=    0;
    i_NTMP2    :=    0;

    tem_YM := ''   ;    //* 년월     */

    tem_YM := mon;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    With wADOQuery do
    begin
      try
        Sql.Clear;

        //* 전월 월별급여에서 상여기초금액을 찾는다. */
       sSql := 'select   /*+ parallel (gbmosalt,6) */                                      '+
               '           SUM( CASE ISNULL( ABS_DAYS, 0 ) WHEN 0 THEN PYMT_BON ELSE PYMT_HUND END ),    '+
               '           SUM( DUTY_ALW) + SUM(SPEC_ALW)                                  '+
               '    from   GBMOSALT                                                        '+
               '   where   PY_DT  LIKE  :tem_YM || ''%''                                   '+
               '     and   ID      =    :tsa_ID                                            ';

        Sql.Add(sSql);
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
             ShowMessage('전월금액읽기 오류' +#13#10+ '[' + E.Message + ']');
             Exit;
          end;
      end;
    end;

    i_return  := i_NTMP1 + i_NTMP2 ;
    Result := i_return ;
end;

{*----------------------------------------------------------------------------*
 *   특별상여　　계산처리(7월)                                                *
 *    １년이상근무자＝１００％                                                *
 *    ３개월－１년　＝５０％                                                  *
 *    ３개월미만　　＝지급안함                                                *
 *----------------------------------------------------------------------------*}
procedure fn_calc_bns_2();
begin
    i_NTMP1   :=   0;   //* 근속개월수 산정용  */

    i_NTMP1 := fn_calc_work_mon(); //* 근속개월 산정용 함수로 */

    if ( i_NTMP1 < 3 ) then  //* 3개월미만 근속자이면 지급안함 */
       tmo_SPC_BNS := 0
    else if ( i_NTMP1 >= 3) and (i_NTMP1 < 12 ) then  //* 3개월이상, 1년 미만 근속자이면 50% 지급*/
       tmo_SPC_BNS := Trunc( tmo_SPC_BNS * 0.5 );

    tmo_SPC_BNS  := cut_10( ( tmo_SPC_BNS ) + 5 ); //* 10원 미만 절사처리  */

    //*★ 급여지급일 이전 퇴직자는 특별상여지급 안한다.  ★*/
    if ( Trim ( tsa_RET_DT ) > '') and
         ( PAY_DT > tsa_RET_DT ) then
        tmo_SPC_BNS := 0 ;
end;

{*----------------------------------------------------------------------------*
 *   체력단련비　계산처리(2,4,5,8,11월)                                       *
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
    i_NTMP1   :=   0;   //* 근속개월수 산정용  */

    Case ( StrToInt( PAY_MM ) ) of //* 지급월별로 다른 처리 */
        2 : begin   //*  2월이면          */
//printf("\n 2월이다.");
              if (  tsa_IN_HOSPI_DT > '19990130') then
                  tmo_PTRAIN_MN := 0
              else if ( tsa_IN_HOSPI_DT > '19981231') then
                  tmo_PTRAIN_MN := cut_10( Trunc( tmo_PTRAIN_MN / 3 ) + 5 )
              else if ( tsa_IN_HOSPI_DT > '19981130' ) then
                  tmo_PTRAIN_MN := cut_10( ( Trunc( tmo_PTRAIN_MN / 3 ) * 2 ) + 5 );
            end;
        4,5,8,11 : begin   
                if ( tem_IN_HOSPI_YM = PAY_YM ) then //* 입사년월이 급여지급월과 같을 때*/
                begin
                    if ( tem_IN_HOSPI_DD > '17' ) then   //* 입사일자가 3일 이후인 경우*/
                        tmo_PTRAIN_MN := 0
                    else
                        tmo_PTRAIN_MN := Trunc( tmo_PTRAIN_MN / 3 );
                end
                else if ( tem_IN_HOSPI_YM = PAY_YM_1 ) then //* 전월 입사자     */
                begin
                    if ( tem_IN_HOSPI_DD > '17' ) then        //* 3일 이후 입사자 */
                        tmo_PTRAIN_MN := Trunc( tmo_PTRAIN_MN / 3 )
                    else
                        tmo_PTRAIN_MN := ( Trunc( tmo_PTRAIN_MN  / 3 ) * 2 );
                end
                else if ( tem_IN_HOSPI_YM = PAY_YM_2 ) then //* 전전월 입사자   */
                begin
                    if ( tem_IN_HOSPI_DD > '17' ) then            //* 3일 이후 입사자 */
                        tmo_PTRAIN_MN := ( Trunc( tmo_PTRAIN_MN  / 3 ) * 2 );
                end;

                tmo_PTRAIN_MN := cut_10( Trunc(tmo_PTRAIN_MN / 2) + 5 );
            end;
          else
              tmo_PTRAIN_MN := 0
    end;

    if ( Trim(tsa_RET_DT) <> '' ) then
    begin
        if (  PAY_DT > tsa_RET_DT ) then  //* 급여월 이전 퇴직자는 0원 */
            tmo_PTRAIN_MN := 0;
    end;
end;

{*----------------------------------------------------------------------------*
 *     비정규상여금(기본급여의　지급율분）                                    *
 *----------------------------------------------------------------------------*}
procedure fn_calc_bns_5();
begin
    if ( tem_IN_HOSPI_YM = PAY_YM ) then //* 입사년월이 급여지급월과 같을 때*/
    begin
        if ( tem_IN_HOSPI_DD > '03' ) then  //* 입사일자가 3일 이후인 경우*/
            tmo_INCNTIV := 0
        else
            tmo_INCNTIV := Trunc( tmo_INCNTIV / 3 );
    end
    else if ( tem_IN_HOSPI_YM = PAY_YM_1 ) then //* 전월 입사자     */
    begin
        if ( tem_IN_HOSPI_DD > '03' ) then         //* 3일 이후 입사자 */
            tmo_INCNTIV := Trunc( tmo_INCNTIV / 3 )
        else
            tmo_INCNTIV := ( Trunc( tmo_INCNTIV  / 3 ) * 2 );
    end
    else if ( tem_IN_HOSPI_YM = PAY_YM_2 ) then //* 전전월 입사자   */
    begin
        if ( tem_IN_HOSPI_DD > '03' ) then            //* 3일 이후 입사자 */
            tmo_INCNTIV := ( Trunc( tmo_INCNTIV  / 3 ) * 2 );
    end;

    tmo_INCNTIV := cut_10( Trunc(tmo_INCNTIV / 2) + 5 );

    if ( Trim(tsa_RET_DT) <> '' ) then
    begin
        if ( PAY_DT > tsa_RET_DT ) then  //* 급여월 이전 퇴직자는 0원 */
            tmo_INCNTIV := 0;
    end;
end;


{*----------------------------------------------------------------------------*
 * 기타 계산처리                                                              *
 *----------------------------------------------------------------------------*}
procedure fn_calc_kita();
begin
    {*--------------------------------------------------------------------*
    * 감봉，대기자　급여처리                                              *
    *  １．고정급여，상여금，특별상여금，체력단련비 장기근속수당　９０％．*
    *　２．특근수당，복리후생적급여（급식，교통，학자금）１００％　　　   *
    *---------------------------------------------------------------------*}
    if ( Copy(tsa_WK_CUT_CLS,1,1) = 'D') or
       ( Copy(tsa_WK_CUT_CLS,1,1) = 'A') then
    begin
        tmo_PY_T_SUM  := 0; //* 급여총액을 0으로 SETTING */

        //* 상여,특별상여,체력단련비,정근수당,성과급의 90% */
        tmo_PYMT_BON   := cut_10( Trunc( tmo_PYMT_BON   * 0.9 ) + 5  ); //*02*/
        tmo_DUTY_ALW   := cut_10( Trunc( tmo_DUTY_ALW   * 0.9 ) + 5  ); //*03*/
        tmo_JOB_ALW    := cut_10( Trunc( tmo_JOB_ALW    * 0.9 ) + 5  ); //*04*/
        tmo_TRT_ALW    := cut_10( Trunc( tmo_TRT_ALW    * 0.9 ) + 5  ); //*05*/
        tmo_PRTRT_ALW  := cut_10( Trunc( tmo_PRTRT_ALW  * 0.9 ) + 5  ); //*06*/
        tmo_TECH_ALW   := cut_10( Trunc( tmo_TECH_ALW   * 0.9 ) + 5  ); //*07*/
        tmo_MNTR_ALW   := cut_10( Trunc( tmo_MNTR_ALW   * 0.9 ) + 5  ); //*08*/
        tmo_SPEC_ALW   := cut_10( Trunc( tmo_SPEC_ALW   * 0.9 ) + 5  ); //*09*/
        tmo_SP_C_ALW   := cut_10( Trunc( tmo_SP_C_ALW   * 0.9 ) + 5  ); //**/
        tmo_SP_E_ALW   := cut_10( Trunc( tmo_SP_E_ALW   * 0.9 ) + 5  ); //**/
        tmo_AUDT_ALW   := cut_10( Trunc( tmo_AUDT_ALW   * 0.9 ) + 5  ); //*10*/
        tmo_SEC_ALW    := cut_10( Trunc( tmo_SEC_ALW    * 0.9 ) + 5  ); //*11*/
        //tmo_LDR_ALW    := cut_10( Trunc( tmo_LDR_ALW    * 0.9 ) + 5  ); //*12*/
        tmo_FXMN_ALW   := cut_10( Trunc( tmo_FXMN_ALW   * 0.9 ) + 5  ); //*13*/
        tmo_LTERM_ALW  := cut_10( Trunc( tmo_LTERM_ALW  * 0.9 ) + 5  ); //*14*/
        tmo_LVSPRT_ALW := cut_10( Trunc( tmo_LVSPRT_ALW * 0.9 ) + 5  ); //*15*/


        tmo_FAMLY_ALW  := cut_10( Trunc( tmo_FAMLY_ALW  * 0.9 ) + 5  ); //*18*/
        tmo_DNGR_ALW   := cut_10( Trunc( tmo_DNGR_ALW   * 0.9 ) + 5  ); //*19*/
        tmo_DWOO_ALW   := cut_10( Trunc( tmo_DWOO_ALW   * 0.9 ) + 5  ); //*20*/
        //tmo_OTH1_ALW   := cut_10( Trunc( tmo_OTH1_ALW   * 0.9 ) + 5  ); //**/
        tmo_OTH2_ALW   := cut_10( Trunc( tmo_OTH2_ALW   * 0.9 ) + 5  ); //*21*/
        tmo_OTH3_ALW   := cut_10( Trunc( tmo_OTH3_ALW   * 0.9 ) + 5  ); //*22*/
        tmo_OTHER_PY1  := cut_10( Trunc( tmo_OTHER_PY1  * 0.9 ) + 5  ); //*23*/
        tmo_OTHER_PY2  := cut_10( Trunc( tmo_OTHER_PY2  * 0.9 ) + 5  ); //*24*/

        tmo_BNS       := cut_10( Trunc( tmo_BNS       * 0.9 ) + 5  ); //*34*/
        tmo_SPC_BNS   := cut_10( Trunc( tmo_SPC_BNS   * 0.9 ) + 5  ); //*35*/
        tmo_PTRAIN_MN := cut_10( Trunc( tmo_PTRAIN_MN * 0.9 ) + 5  ); //*36*/
        tmo_ATT_ALW   := cut_10( Trunc( tmo_ATT_ALW   * 0.9 ) + 5  ); //*37*/
        tmo_INCNTIV   := cut_10( Trunc( tmo_INCNTIV   * 0.9 ) + 5  ); //*38*/

        tmo_PY_T_SUM  := (tmo_PYMT_BON  + //*02*/
                         tmo_DUTY_ALW  + //*03*/
                         tmo_JOB_ALW   + //*04*/
                         tmo_TRT_ALW   + //*05*/
                         tmo_PRTRT_ALW + //*06*/
                         tmo_TECH_ALW  + //*07*/
                         tmo_MNTR_ALW  + //*08*/
                         tmo_SPEC_ALW  + //*09*/
                         tmo_SP_C_ALW  + //**/
                         tmo_SP_E_ALW  + //**/
                         tmo_AUDT_ALW  + //*10*/
                         tmo_SEC_ALW   + //*11*/
                         tmo_LDR_ALW   + //*12*/
                         tmo_FXMN_ALW  + //*13*/
                         tmo_LTERM_ALW + //*14*/
                         tmo_LVSPRT_ALW+ //*15*/
                         tmo_MEAL_SPRT_M + //*16*/
                         tmo_TRAF_SPRT_M + //*17*/
                         tmo_FAMLY_ALW + //*18*/
                         tmo_DNGR_ALW  + //*19*/
                         tmo_DWOO_ALW  + //*20*/
                         tmo_OTH1_ALW  + //**/
                         tmo_OTH2_ALW  + //*21*/
                         tmo_OTH3_ALW  + //*22*/
                         tmo_OTHER_PY1 + //*23*/
                         tmo_OTHER_PY2 + //*24*/
                         tmo_TEEN_FEE  + //*25*/
                         tmo_UNIV_SPRT + //*26*/
                         tmo_BNS       + //*34*/
                         tmo_SPC_BNS   + //*35*/
                         tmo_PTRAIN_MN + //*36*/
                         tmo_ATT_ALW   + //*37*/
                         tmo_INCNTIV   + //*38*/
                         tmo_HOLI_ALW  + //*28*/
                         tmo_OT_ALW    + //*29*/
                         tmo_NGT_ALW   + //*30*/
                         tmo_NNGT_ALW  + //*31*/
                         tmo_TVAC_WKALW  );  //*예전32*/

        tmo_PRMT_ALW  := 0;          //*업무보조비    */
        tmo_SP_P_ALW  := 0;          //*별정업무보조비*/
        tmo_PTM_OTPY  := 0;          //*시간제ＯＴ수당*/
        tmo_NOREST_ALW:= 0;          //*연월차수당    */
    end
    
    {*--------------------------------------------------------------------*
    *   업무상병가처리(휴직)                                              *
    *  １．고정급여，상여금，체력단련비，학자금, 장기근속수당　１００％． *
    *  ２．이외　ＺＥＲＯ．                                               *
    *---------------------------------------------------------------------*}
    else if ( Copy(tsa_WK_SIC_CLS,1,1) = 'A' ) then
    begin
        tmo_DUTY_ALW      :=  0    ;      //*직책수당      */
        tmo_JOB_ALW       :=  0    ;      //*직무수당      */
        tmo_TRT_ALW       :=  0    ;      //*진료수당      */            
        tmo_PRTRT_ALW     :=  0    ;      //*지정진료수당  */        
        tmo_TECH_ALW      :=  0    ;      //*기술수당      */            
        tmo_MNTR_ALW      :=  0    ;      //*출납수당      */            
        tmo_SPEC_ALW      :=  0    ;      //*별정수당      */            
        tmo_SP_C_ALW      :=  0    ;      //*별정(직책    )수당    */            
        tmo_SP_P_ALW      :=  0    ;      //*별정(업무보조)수당    */            
        tmo_SP_E_ALW      :=  0    ;      //*별정(전문직  )수당    */
        tmo_AUDT_ALW      :=  0    ;      //*감사수당      */            
        tmo_SEC_ALW       :=  0    ;      //*비서수당      */            
        tmo_LDR_ALW       :=  0    ;      //*반장수당      */            
        tmo_FXMN_ALW      :=  0    ;      //*정액수당      */            
        tmo_LVSPRT_ALW    :=  0    ;      //*가계보조수당  */        
        tmo_MEAL_SPRT_M   :=  0    ;      //*급식보조비    */          
        tmo_TRAF_SPRT_M   :=  0    ;      //*교통보조비    */          
        tmo_FAMLY_ALW     :=  0    ;      //*가족수당      */            
        tmo_DNGR_ALW      :=  0    ;      //*위험수당      */ 
        tmo_DWOO_ALW      :=  0    ;      //*대우수당      */            
        tmo_OTH1_ALW      :=  0    ;      //*대민업무지원비     */
        tmo_OTH2_ALW      :=  0    ;      //*기타수당2 =>보건수당     */           
        tmo_OTH3_ALW      :=  0    ;      //*기타수당3     */
        tmo_OTHER_PY1     :=  0    ;      //*기타지급1     */           
        tmo_OTHER_PY2     :=  0    ;      //*기타지급2     */           
        tmo_PRMT_ALW      :=  0    ;      //*업무보조비    */          
        tmo_PTM_PTMPY     :=  0    ;      //*시간제시간급  */        
        tmo_PTM_OTPY      :=  0    ;      //*시간제ＯＴ수당*/      
        tmo_BNS           :=  0    ;      //*상여금        */
        tmo_SPC_BNS       :=  0    ;      //*특별상여금    */          
        tmo_PTRAIN_MN     :=  0    ;      //*체력단련비    */          
        tmo_ATT_ALW       :=  0    ;      //*정근수당      */            
        tmo_INCNTIV       :=  0    ;      //*성과급        */              
        tmo_NOREST_ALW    :=  0    ;      //*연월차수당    */          
        tmo_TVAC_WKALW    :=  0    ;      //*명절근무수당수당     */

        tmo_PY_T_SUM   :=   ( tmo_PYMT_BON  + //*02*/
                             tmo_LTERM_ALW + //*14*/
                             tmo_TEEN_FEE  + //*25*/
                             tmo_UNIV_SPRT + //*26*/
                             tmo_HOLI_ALW +     //*휴일근무수당  28 */
                             tmo_OT_ALW   +     //*시간외수당    29 */
                             tmo_NGT_ALW  +     //*야간근무수당  30 */
                             tmo_NNGT_ALW );    //*통상야근수당  31 */
    end
    

   {*---------------------------------------------------------------------*
    *   비업무상병가처리(휴직)                                            *
    *   　１．고정급여，상여금，체력단련비，장기근속８０％．              *
    *   　２．학자금　１００％．                                          *
    *   　３．이외　ＺＥＲＯ．                                            *
    *---------------------------------------------------------------------*}
    else if ( Copy(tsa_WK_CUT_CLS,1,1) = 'B' ) then //*왜? 병가인데 감봉구분에 'B'로 넣는지 모르겠음.*/
    begin
        tmo_DUTY_ALW      :=  0    ;      //*직책수당      */
        tmo_JOB_ALW       :=  0    ;      //*직무수당      */
        tmo_TRT_ALW       :=  0    ;      //*진료수당      */            
        tmo_PRTRT_ALW     :=  0    ;      //*지정진료수당  */        
        tmo_TECH_ALW      :=  0    ;      //*기술수당      */            
        tmo_MNTR_ALW      :=  0    ;      //*출납수당      */            
        tmo_SPEC_ALW      :=  0    ;      //*별정수당      */            
        tmo_SP_C_ALW      :=  0    ;      //*별정(직책    )수당    */            
        tmo_SP_P_ALW      :=  0    ;      //*별정(업무보조)수당    */            
        tmo_SP_E_ALW      :=  0    ;      //*별정(전문직  )수당    */            
        tmo_AUDT_ALW      :=  0    ;      //*감사수당      */            
        tmo_SEC_ALW       :=  0    ;      //*비서수당      */
        tmo_LDR_ALW       :=  0    ;      //*반장수당      */            
        tmo_FXMN_ALW      :=  0    ;      //*정액수당      */            
        tmo_LVSPRT_ALW    :=  0    ;      //*가계보조수당  */        
        tmo_MEAL_SPRT_M   :=  0    ;      //*급식보조비    */          
        tmo_TRAF_SPRT_M   :=  0    ;      //*교통보조비    */          
        tmo_FAMLY_ALW     :=  0    ;      //*가족수당      */            
        tmo_DNGR_ALW      :=  0    ;      //*위험수당      */ 
        tmo_DWOO_ALW      :=  0    ;      //*대우수당      */            
        tmo_OTH1_ALW      :=  0    ;      //*대민업무지원비     */           
        tmo_OTH2_ALW      :=  0    ;      //*기타수당2 =>보건수당     */           
        tmo_OTH3_ALW      :=  0    ;      //*기타수당3     */           
        tmo_OTHER_PY1     :=  0    ;      //*기타지급1     */           
        tmo_OTHER_PY2     :=  0    ;      //*기타지급2     */           
        tmo_PRMT_ALW      :=  0    ;      //*업무보조비    */          
        tmo_PTM_PTMPY     :=  0    ;      //*시간제시간급  */
        tmo_PTM_OTPY      :=  0    ;      //*시간제ＯＴ수당*/      
        tmo_SPC_BNS       :=  0    ;      //*특별상여금    */
        tmo_ATT_ALW       :=  0    ;      //*정근수당      */
        tmo_INCNTIV       :=  0    ;      //*성과급        */
        tmo_NOREST_ALW    :=  0    ;      //*연월차수당    */
        tmo_TVAC_WKALW    :=  0    ;      //*명절근무수당수당     */

        //* 체력단련비의 80% 추가*/
        tmo_PYMT_BON   := cut_10( Trunc( tmo_PYMT_BON   * 0.8 ) + 5  ); //*02*/
        tmo_LTERM_ALW  := cut_10( Trunc( tmo_LTERM_ALW  * 0.8 ) + 5  ); //*14*/
//***        tmo_TEEN_FEE   := cut_10( Trunc( tmo_TEEN_FEE   * 0.8 ) + 5  ); //25*/
//***        tmo_UNIV_SPRT  := cut_10( Trunc( tmo_UNIV_SPRT  * 0.8 ) + 5  ); //26*/
        tmo_BNS        := cut_10( Trunc( tmo_BNS        * 0.8 ) + 5  ); //*34*/
        tmo_PTRAIN_MN  := cut_10( Trunc( tmo_PTRAIN_MN  * 0.8 ) + 5  ); //*36*/

        tmo_PY_T_SUM   :=   ( tmo_PYMT_BON  +    //*본봉*/
                             tmo_LTERM_ALW +    //*장기근속수당  */
                             tmo_TEEN_FEE  +    //*중고학자금    */
                             tmo_UNIV_SPRT +    //*대학학비보조  */
                             tmo_BNS       +    //*상여금*/
                             tmo_PTRAIN_MN );   //*체력단련비*/
    end;

end;

{*----------------------------------------------------------------------------*
 *   입사일１개월기준미만자　급여일할계산                                     *
 *----------------------------------------------------------------------------*}
procedure fn_calc_ilhal1 ();
var
  tot_day, wk_day : Integer;
  prate : Real;
  AAA : double;
begin

    //* 급여월 총 일수 */
//***    tot_day = day_between( (char *)TPAY_DT.arr, (char *)FPAY_DT.arr  )+1; ***/
    tot_day := 30;
    //* 일한일수 =  급여월 마지막 일 -  입사일   */
//***    wk_day  = day_between( (char *)TPAY_DT.arr, (char *)tsa_IN_HOSPI_DT.arr ); ***/
    wk_day  := ( 30 - StrToInt(tem_IN_HOSPI_DD) + 1 );

    prate := (wk_day/tot_day);

    tmo_PYMT_BON     := cut_10( Trunc( tmo_PYMT_BON    * prate ) + 5 ) ;  //*본봉                 */
    tmo_DUTY_ALW     := cut_10( Trunc( tmo_DUTY_ALW    * prate ) + 5 ) ;  //*직책수당             */
    tmo_JOB_ALW      := cut_10( Trunc( tmo_JOB_ALW     * prate ) + 5 ) ;  //*직무수당             */
    tmo_TRT_ALW      := cut_10( Trunc( tmo_TRT_ALW     * prate ) + 5 ) ;  //*진료수당             */
    tmo_PRTRT_ALW    := cut_10( Trunc( tmo_PRTRT_ALW   * prate ) + 5 ) ;  //*지정진료수당         */
    tmo_TECH_ALW     := cut_10( Trunc( tmo_TECH_ALW    * prate ) + 5 ) ;  //*기술수당             */
    tmo_MNTR_ALW     := cut_10( Trunc( tmo_MNTR_ALW    * prate ) + 5 ) ;  //*출납수당             */
    tmo_SPEC_ALW     := cut_10( Trunc( tmo_SPEC_ALW    * prate ) + 5 ) ;  //*별정수당             */
    tmo_SP_C_ALW     := cut_10( Trunc( tmo_SP_C_ALW    * prate ) + 5 ) ;  //*별정(직책    )수당   */
    tmo_SP_P_ALW     := cut_10( Trunc( tmo_SP_P_ALW    * prate ) + 5 ) ;  //*별정(업무보조)수당   */
    tmo_SP_E_ALW     := cut_10( Trunc( tmo_SP_E_ALW    * prate ) + 5 ) ;  //*별정(전문직  )수당   */
    tmo_AUDT_ALW     := cut_10( Trunc( tmo_AUDT_ALW    * prate ) + 5 ) ;  //*감사수당             */
    tmo_SEC_ALW      := cut_10( Trunc( tmo_SEC_ALW     * prate ) + 5 ) ;  //*비서수당             */
    //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
    tmo_FXMN_ALW     := cut_10( Trunc( tmo_FXMN_ALW    * prate ) + 5 ) ;  //*정액수당             */
    tmo_LTERM_ALW    := cut_10( Trunc( tmo_LTERM_ALW   * prate ) + 5 ) ;  //*장기근속수당         */
    tmo_LVSPRT_ALW   := cut_10( Trunc( tmo_LVSPRT_ALW  * prate ) + 5 ) ;  //*가계보조수당         */
    tmo_MEAL_SPRT_M  := cut_10( Trunc( tmo_MEAL_SPRT_M * prate ) + 5 ) ;  //*급식보조비           */
    tmo_TRAF_SPRT_M  := cut_10( Trunc( tmo_TRAF_SPRT_M * prate ) + 5 ) ;  //*교통보조비           */
    tmo_FAMLY_ALW    := cut_10( Trunc( tmo_FAMLY_ALW   * prate ) + 5 ) ;  //*가족수당             */
    tmo_DNGR_ALW     := cut_10( Trunc( tmo_DNGR_ALW    * prate ) + 5 ) ;  //*위험수당             */
    tmo_DWOO_ALW     := cut_10( Trunc( tmo_DWOO_ALW    * prate ) + 5 ) ;  //*대우수당             */
    //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비            */
    tmo_OTH2_ALW     := cut_10( Trunc( tmo_OTH2_ALW    * prate ) + 5 ) ;  //*기타수당2 =>보건수당            */
    tmo_OTH3_ALW     := cut_10( Trunc( tmo_OTH3_ALW    * prate ) + 5 ) ;  //*기타수당3            */
    tmo_OTHER_PY1    := cut_10( Trunc( tmo_OTHER_PY1   * prate ) + 5 ) ;  //*기타지급1            */
    tmo_OTHER_PY2    := cut_10( Trunc( tmo_OTHER_PY2   * prate ) + 5 ) ;  //*기타지급2            */
    tmo_TEEN_FEE     := cut_10( Trunc( tmo_TEEN_FEE    * prate ) + 5 ) ;  //*중고학자금           */
    tmo_UNIV_SPRT    := cut_10( Trunc( tmo_UNIV_SPRT   * prate ) + 5 ) ;  //*대학학비보조         */
    tmo_PRMT_ALW     := cut_10( Trunc( tmo_PRMT_ALW    * prate ) + 5 ) ;  //*업무보조비           */
    tmo_HOLI_ALW     := cut_10( Trunc( tmo_HOLI_ALW    * prate ) + 5 ) ;  //*휴일근무수당         */
    tmo_OT_ALW       := cut_10( Trunc( tmo_OT_ALW      * prate ) + 5 ) ;  //*시간외수당           */
    tmo_NGT_ALW      := cut_10( Trunc( tmo_NGT_ALW     * prate ) + 5 ) ;  //*야간근무수당         */
    tmo_NNGT_ALW     := cut_10( Trunc( tmo_NNGT_ALW    * prate ) + 5 ) ;  //*통상야근수당         */
    tmo_PTM_PTMPY    := cut_10( Trunc( tmo_PTM_PTMPY   * prate ) + 5 ) ;  //*시간제시간급         */
    tmo_PTM_OTPY     := cut_10( Trunc( tmo_PTM_OTPY    * prate ) + 5 ) ;  //*시간제ＯＴ수당       */
    tmo_BNS          := cut_10( Trunc( tmo_PYMT_BON         / 6 ) + 5 ) ;  //*상여금               */
    //tmo_BNS          := cut_10( Trunc( tmo_BNS         * prate ) + 5 ) ;  //*상여금               */
    tmo_SPC_BNS      := cut_10( Trunc( tmo_SPC_BNS     * prate ) + 5 ) ;  //*특별상여금           */
    tmo_PTRAIN_MN    := cut_10( Trunc( tmo_PTRAIN_MN   * prate ) + 5 ) ;  //*체력단련비           */
    tmo_ATT_ALW      := cut_10( Trunc( tmo_ATT_ALW     * prate ) + 5 ) ;  //*정근수당             */
    tmo_INCNTIV      := cut_10( Trunc( tmo_INCNTIV     * prate ) + 5 ) ;  //*성과급               */
    tmo_NOREST_ALW   := cut_10( Trunc( tmo_NOREST_ALW  * prate ) + 5 ) ;  //*연월차수당           */
    tmo_TVAC_WKALW   := cut_10( Trunc( tmo_TVAC_WKALW  * prate ) + 5 ) ;  //*명절근무수당         */

end;

{*----------------------------------------------------------------------------*
 *   인사발령（파견，휴직，정직）에　따른　일할계산                           *
 *   2 : 급여월 발령자는 일할계산처리(F)                                      *
 *   3 : 급여월에 종료되는 자 일할계산처리(T)                                 *
 *----------------------------------------------------------------------------*}
procedure fn_calc_ilhal2 ();
var
  tdt : String; //* 발령종료일 저장용 변수 */
  rdt : String; //* 퇴직일 계산용 변수 */
  tot_day, wk_day : Integer ;
  prate : Real;
begin
    tot_day := 0; wk_day := 0 ;
    i_NTMP1 := 0 ;


    //* 급여월 총 일수 */
    tot_day := 30 ;

    if ( Trim(tsa_RET_DT) = '' ) then  //* 퇴직자는 아님 */
    begin
        if ( i_pay_condition = 2 ) then //* 인사발령에 따른 일할계산 - 급여월 발령자는 일할계산처리(F) */
        begin
            if ( Length(tsa_WK_SUS_CLS) > 0 ) then      //* 휴직구분에 값이 있으면 */
                wk_day := day_between( FPAY_DT , tsa_WK_SUS_FDT )
            else if ( Length(tsa_WK_SSP_CLS) > 0 ) then //* 정직구분에 값이 있으면 */
                wk_day := day_between( FPAY_DT, tsa_WK_SSP_FDT )
            else if ( Length(tsa_WK_PA_CLS) > 0 ) then //* 파견구분에 값이 있으면 */
                wk_day := day_between( FPAY_DT, tsa_WK_PA_FDT );

            prate := (wk_day/tot_day);

            //* 2번 방부터 20번 방까지 일할계산 */
            tmo_PYMT_BON     := cut_10( Trunc( tmo_PYMT_BON    * prate ) + 5 ) ;  //*본봉                 */
            tmo_DUTY_ALW     := cut_10( Trunc( tmo_DUTY_ALW    * prate ) + 5 ) ;  //*직책수당             */
            tmo_JOB_ALW      := cut_10( Trunc( tmo_JOB_ALW     * prate ) + 5 ) ;  //*직무수당             */
            tmo_TRT_ALW      := cut_10( Trunc( tmo_TRT_ALW     * prate ) + 5 ) ;  //*진료수당             */
            tmo_PRTRT_ALW    := cut_10( Trunc( tmo_PRTRT_ALW   * prate ) + 5 ) ;  //*지정진료수당         */
            tmo_TECH_ALW     := cut_10( Trunc( tmo_TECH_ALW    * prate ) + 5 ) ;  //*기술수당             */
            tmo_MNTR_ALW     := cut_10( Trunc( tmo_MNTR_ALW    * prate ) + 5 ) ;  //*출납수당             */
            tmo_SPEC_ALW     := cut_10( Trunc( tmo_SPEC_ALW    * prate ) + 5 ) ;  //*별정수당             */
            tmo_SP_C_ALW     := cut_10( Trunc( tmo_SP_C_ALW    * prate ) + 5 ) ;  //*별정(직책    )수당   */
            tmo_SP_E_ALW     := cut_10( Trunc( tmo_SP_E_ALW    * prate ) + 5 ) ;  //*별정(전문직  )수당   */
            tmo_AUDT_ALW     := cut_10( Trunc( tmo_AUDT_ALW    * prate ) + 5 ) ;  //*감사수당             */
            tmo_SEC_ALW      := cut_10( Trunc( tmo_SEC_ALW     * prate ) + 5 ) ;  //*비서수당             */
            //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당             */
            tmo_FXMN_ALW     := cut_10( Trunc( tmo_FXMN_ALW    * prate ) + 5 ) ;  //*정액수당             */
            tmo_LTERM_ALW    := cut_10( Trunc( tmo_LTERM_ALW   * prate ) + 5 ) ;  //*장기근속수당         */
            tmo_LVSPRT_ALW   := cut_10( Trunc( tmo_LVSPRT_ALW  * prate ) + 5 ) ;  //*가계보조수당         */
            tmo_MEAL_SPRT_M  := cut_10( Trunc( tmo_MEAL_SPRT_M * prate ) + 5 ) ;  //*급식보조비           */
            tmo_TRAF_SPRT_M  := cut_10( Trunc( tmo_TRAF_SPRT_M * prate ) + 5 ) ;  //*교통보조비           */
            tmo_FAMLY_ALW    := cut_10( Trunc( tmo_FAMLY_ALW   * prate ) + 5 ) ;  //*가족수당             */
            tmo_DNGR_ALW     := cut_10( Trunc( tmo_DNGR_ALW    * prate ) + 5 ) ;  //*위험수당             */
            tmo_DWOO_ALW     := cut_10( Trunc( tmo_DWOO_ALW    * prate ) + 5 ) ;  //*대우수당             */
        end
        else //* 인사발령에 따른 일할계산 - 급여월에 종료되는 자 일할계산처리(T) */
        begin
            tdt := '';

            if ( Length(tsa_WK_SUS_CLS) > 0 ) then //* 휴직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SUS_TDT,7, 2 )
            else if ( Length(tsa_WK_SSP_CLS) > 0 ) then //* 정직구분에 값이 있으면 */
                tdt := Copy(tsa_WK_SSP_TDT,7, 2 )
            else if ( Length(tsa_WK_PA_CLS) > 0 ) then //* 파견구분에 값이 있으면 */
                tdt := Copy(tsa_WK_PA_TDT,7, 2 );
            if Trim(tdt) = '' then tdt := '0';
            if ( StrToInt( tdt ) = 0 ) then //*휴,정,파견 구분에 코드값이 있으면서,종료일자가 없을 때*/
            begin
                prate := 0.0;
            end
            else
            begin
                wk_day := 30 - StrToInt( tdt );
            
                prate := (wk_day/tot_day); //* 지급율 = 일한일수 / 급여월 총 일 */
            end;

            //* 2번 방부터 27번 방까지 일할계산 */
            tmo_PYMT_BON     := cut_10( Trunc( tmo_PYMT_BON    * prate ) + 5 ) ;  //*본봉           2     */
            tmo_DUTY_ALW     := cut_10( Trunc( tmo_DUTY_ALW    * prate ) + 5 ) ;  //*직책수당       3     */
            tmo_JOB_ALW      := cut_10( Trunc( tmo_JOB_ALW     * prate ) + 5 ) ;  //*직무수당       4     */
            tmo_TRT_ALW      := cut_10( Trunc( tmo_TRT_ALW     * prate ) + 5 ) ;  //*진료수당       5     */
            tmo_PRTRT_ALW    := cut_10( Trunc( tmo_PRTRT_ALW   * prate ) + 5 ) ;  //*지정진료수당   6     */
            tmo_TECH_ALW     := cut_10( Trunc( tmo_TECH_ALW    * prate ) + 5 ) ;  //*기술수당       7     */
            tmo_MNTR_ALW     := cut_10( Trunc( tmo_MNTR_ALW    * prate ) + 5 ) ;  //*출납수당       8     */
            tmo_SPEC_ALW     := cut_10( Trunc( tmo_SPEC_ALW    * prate ) + 5 ) ;  //*별정수당       9     */
            tmo_SP_C_ALW     := cut_10( Trunc( tmo_SP_C_ALW    * prate ) + 5 ) ;  //*별정(직책    )수당   */
            tmo_SP_P_ALW     := cut_10( Trunc( tmo_SP_P_ALW    * prate ) + 5 ) ;  //*별정(업무보조)수당   */
            tmo_SP_E_ALW     := cut_10( Trunc( tmo_SP_E_ALW    * prate ) + 5 ) ;  //*별정(전문직  )수당   */
            tmo_AUDT_ALW     := cut_10( Trunc( tmo_AUDT_ALW    * prate ) + 5 ) ;  //*감사수당       10    */
            tmo_SEC_ALW      := cut_10( Trunc( tmo_SEC_ALW     * prate ) + 5 ) ;  //*비서수당       11    */
            //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
            tmo_FXMN_ALW     := cut_10( Trunc( tmo_FXMN_ALW    * prate ) + 5 ) ;  //*정액수당       13    */
            tmo_LTERM_ALW    := cut_10( Trunc( tmo_LTERM_ALW   * prate ) + 5 ) ;  //*장기근속수당   14    */
            tmo_LVSPRT_ALW   := cut_10( Trunc( tmo_LVSPRT_ALW  * prate ) + 5 ) ;  //*가계보조수당   15    */
            tmo_MEAL_SPRT_M  := cut_10( Trunc( tmo_MEAL_SPRT_M * prate ) + 5 ) ;  //*급식보조비     16    */
            tmo_TRAF_SPRT_M  := cut_10( Trunc( tmo_TRAF_SPRT_M * prate ) + 5 ) ;  //*교통보조비     17    */
            tmo_FAMLY_ALW    := cut_10( Trunc( tmo_FAMLY_ALW   * prate ) + 5 ) ;  //*가족수당       18    */
            tmo_DNGR_ALW     := cut_10( Trunc( tmo_DNGR_ALW    * prate ) + 5 ) ;  //*위험수당       19    */
            tmo_DWOO_ALW     := cut_10( Trunc( tmo_DWOO_ALW    * prate ) + 5 ) ;  //*대우수당             */
            //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
            tmo_OTH2_ALW     := cut_10( Trunc( tmo_OTH2_ALW    * prate ) + 5 ) ;  //*기타수당2 =>보건수당      21    */
            tmo_OTH3_ALW     := cut_10( Trunc( tmo_OTH3_ALW    * prate ) + 5 ) ;  //*기타수당3      22    */
            tmo_OTHER_PY1    := cut_10( Trunc( tmo_OTHER_PY1   * prate ) + 5 ) ;  //*기타지급1      23    */
            tmo_OTHER_PY2    := cut_10( Trunc( tmo_OTHER_PY2   * prate ) + 5 ) ;  //*기타지급2      24    */
            tmo_TEEN_FEE     := cut_10( Trunc( tmo_TEEN_FEE    * prate ) + 5 ) ;  //*중고학자금     25    */
            tmo_UNIV_SPRT    := cut_10( Trunc( tmo_UNIV_SPRT   * prate ) + 5 ) ;  //*대학학비보조   26    */
            tmo_PRMT_ALW     := cut_10( Trunc( tmo_PRMT_ALW    * prate ) + 5 ) ;  //*업무보조비     27    */
            tmo_TVAC_WKALW   := cut_10( Trunc( tmo_TVAC_WKALW  * prate ) + 5 ) ;  //*명절근무수당         */

            //* 34번 방부터 38번 방까지 일할계산 */
            tmo_BNS          := cut_10( Trunc( tmo_BNS         * prate ) + 5 ) ;  //*상여금         34    */
            tmo_SPC_BNS      := cut_10( Trunc( tmo_SPC_BNS     * prate ) + 5 ) ;  //*특별상여금     35    */
            tmo_PTRAIN_MN    := cut_10( Trunc( tmo_PTRAIN_MN   * prate ) + 5 ) ;  //*체력단련비     36    */
            tmo_ATT_ALW      := cut_10( Trunc( tmo_ATT_ALW     * prate ) + 5 ) ;  //*정근수당       37    */
            tmo_INCNTIV      := cut_10( Trunc( tmo_INCNTIV     * prate ) + 5 ) ;  //*성과급         38    */
        end;
    end
    else   //* 이번달 퇴직자 이면 <퇴직자　일할계산> */
    begin
        rdt := '';
        rdt := Copy(tsa_RET_DT,1,4);

        //* 퇴직년에서 1을 뺀다. */
        i_NTMP1 := StrToInt(rdt) ;
        Dec(i_NTMP1);

        //* 퇴직일자에서 1년을 뺀 효과*/
        rdt := IntToStr(i_NTMP1 );
        rdt := rdt + Copy(tsa_RET_DT,5,4); //* 퇴직년에다가 퇴직월일을 붙인다. */

        //*◆ 입사한지１년미만자 　일할계산   ◆*/
        if ( Copy( tsa_IN_HOSPI_DT,1,8) > Copy(rdt,1,8) ) then
        begin
            if ( Copy( PAY_DT,1,8) > Copy(tsa_RET_DT,1,8 ) ) then  //* 급여지급일이전　퇴직　일할계산 */
            begin
                wk_day := day_between( FPAY_DT, tsa_RET_DT );  //* 일한일수 =  급여월 1 일 -  퇴직일 */


                prate := (wk_day/tot_day);

            //* 2번 방부터 26번 방까지 일할계산 */
                tmo_PYMT_BON     := cut_10( Trunc( tmo_PYMT_BON    * prate ) + 5 ) ;  //*본봉           2     */
                tmo_DUTY_ALW     := cut_10( Trunc( tmo_DUTY_ALW    * prate ) + 5 ) ;  //*직책수당       3     */
                tmo_JOB_ALW      := cut_10( Trunc( tmo_JOB_ALW     * prate ) + 5 ) ;  //*직무수당       4     */
                tmo_TRT_ALW      := cut_10( Trunc( tmo_TRT_ALW     * prate ) + 5 ) ;  //*진료수당       5     */
                tmo_PRTRT_ALW    := cut_10( Trunc( tmo_PRTRT_ALW   * prate ) + 5 ) ;  //*지정진료수당   6     */
                tmo_TECH_ALW     := cut_10( Trunc( tmo_TECH_ALW    * prate ) + 5 ) ;  //*기술수당       7     */
                tmo_MNTR_ALW     := cut_10( Trunc( tmo_MNTR_ALW    * prate ) + 5 ) ;  //*출납수당       8     */
                tmo_SPEC_ALW     := cut_10( Trunc( tmo_SPEC_ALW    * prate ) + 5 ) ;  //*별정수당       9     */
                tmo_SP_C_ALW     := cut_10( Trunc( tmo_SP_C_ALW    * prate ) + 5 ) ;  //*별정(직책    )수당   */
                tmo_SP_E_ALW     := cut_10( Trunc( tmo_SP_E_ALW    * prate ) + 5 ) ;  //*별정(전문직  )수당   */
                tmo_AUDT_ALW     := cut_10( Trunc( tmo_AUDT_ALW    * prate ) + 5 ) ;  //*감사수당       10    */
                tmo_SEC_ALW      := cut_10( Trunc( tmo_SEC_ALW     * prate ) + 5 ) ;  //*비서수당       11    */
                //tmo_LDR_ALW      := cut_10( Trunc( tmo_LDR_ALW     * prate ) + 5 ) ;  //*반장수당       12    */
                tmo_FXMN_ALW     := cut_10( Trunc( tmo_FXMN_ALW    * prate ) + 5 ) ;  //*정액수당       13    */
                tmo_LTERM_ALW    := cut_10( Trunc( tmo_LTERM_ALW   * prate ) + 5 ) ;  //*장기근속수당   14    */
                tmo_LVSPRT_ALW   := cut_10( Trunc( tmo_LVSPRT_ALW  * prate ) + 5 ) ;  //*가계보조수당   15    */
                tmo_MEAL_SPRT_M  := cut_10( Trunc( tmo_MEAL_SPRT_M * prate ) + 5 ) ;  //*급식보조비     16    */
                tmo_TRAF_SPRT_M  := cut_10( Trunc( tmo_TRAF_SPRT_M * prate ) + 5 ) ;  //*교통보조비     17    */
                tmo_FAMLY_ALW    := cut_10( Trunc( tmo_FAMLY_ALW   * prate ) + 5 ) ;  //*가족수당       18    */
                tmo_DNGR_ALW     := cut_10( Trunc( tmo_DNGR_ALW    * prate ) + 5 ) ;  //*위험수당       19    */
                tmo_DWOO_ALW     := cut_10( Trunc( tmo_DWOO_ALW    * prate ) + 5 ) ;  //*대우수당             */
                //tmo_OTH1_ALW     := cut_10( Trunc( tmo_OTH1_ALW    * prate ) + 5 ) ;  //*대민업무지원비      20    */
                tmo_OTH2_ALW     := cut_10( Trunc( tmo_OTH2_ALW    * prate ) + 5 ) ;  //*기타수당2 =>보건수당      21    */
                tmo_OTH3_ALW     := cut_10( Trunc( tmo_OTH3_ALW    * prate ) + 5 ) ;  //*기타수당3      22    */
                tmo_OTHER_PY1    := cut_10( Trunc( tmo_OTHER_PY1   * prate ) + 5 ) ;  //*기타지급1      23    */
                tmo_OTHER_PY2    := cut_10( Trunc( tmo_OTHER_PY2   * prate ) + 5 ) ;  //*기타지급2      24    */
                tmo_TEEN_FEE     := cut_10( Trunc( tmo_TEEN_FEE    * prate ) + 5 ) ;  //*중고학자금     25    */
                tmo_UNIV_SPRT    := cut_10( Trunc( tmo_UNIV_SPRT   * prate ) + 5 ) ;  //*대학학비보조   26    */
            end;
        end
        else    //* １년이상　정상처리(식대，교통　일할처리) */
        begin   //* 일한일수 =  급여월 1 일 -  퇴직일 */
            wk_day := day_between( FPAY_DT, tsa_RET_DT );

            prate := (wk_day/tot_day);
            tmo_MEAL_SPRT_M  := cut_10( Trunc( tmo_MEAL_SPRT_M * prate ) + 5 ) ;  //*급식보조비     16    */
            tmo_TRAF_SPRT_M  := cut_10( Trunc( tmo_TRAF_SPRT_M * prate ) + 5 ) ;  //*교통보조비     17    */
        end;
    end;
end;


procedure ListBoxAddString(nValue : String);
begin
  mListBox.Items.Add(nValue);
  mListBox.Refresh;
end;

end.


{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   일반직  급여계산   ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}

