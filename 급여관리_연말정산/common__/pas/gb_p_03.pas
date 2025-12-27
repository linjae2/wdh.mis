
{////*----------------------------------------------------------------------*
 *      Program_id :  gb_p_03.pc                                        *
 *                            ( 급여DATA금액변경)                       *
 *      사용기종   :  SUN, UNIX, Entera, Oracle                         *
 *      Make File  :  Makefile / gb_p_1130.def                          *
 *      작성일자   :  '99.04.24  야정호                                 *
 *      Modify     :  1999.08.31 권혁준                                 *
 *                                                                      *
 *----------------------------------------------------------------------*/}
unit gb_p_03;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;

var
     w_id : String;
     w_jobtype1 : String;   ////*직종구분*/
     w_py_cd : String;      ////*지급코드*/
     w_hospi_cls : String;  ////*지급병원*/
     w_py_date : String;    ////*지급일자*/
     w_money : String;     ////*일괄변경금액*/
     w_per_money: String; ////*개인별 변경금액*/
     m_Memo : TMemo;


     PAY_DT  : String         ;    ////*  급여지급일                       */
     PAY_CD  : String         ;    ////*  지급코드                         */
     HOSPITAL_CLS  : String   ;    ////*  병원구분                         */
     ID_CALC  : String        ;    ////*  계산자 개인번호                  */

     sNPEN  : String   ; ////*국민연금 금액 수정 여부를 가리는 변수*/
     sCARE  : String   ; ////*의료보험 금액 수정 여부를 가리는 변수*/
     sEMP  : String    ; ////*고용보험 금액 수정 여부를 가리는 변수*/
     sCREDIT  : String ; ////*의료보험 금액 수정 여부를 가리는 변수*/

     i_NTMP1 : double      ;        ////*  interger temp                    */
     i_NTMP2 : double      ;        ////*  interger temp                    */
     i_NTMP3 : double      ;        ////*  interger temp                    */


     Function   gba_p_2300_proc(   ROW_CNT   , ////*처리 갯수*/
                                   IN_TYPE   , ////*금액변경 FILE 구분*/
                                   IN_FIELD  , ////*급여항목*/
                                   NPEN_YN   , ////*국민연금 변경 여부 */
                                   CARE_YN   , ////*의료보험 변경 여부 */
                                   EMP_YN    , ////*고용보험 변경 여부 */
                                   CREDIT_YN , ////*채권압류금 변경 여부 */
                                   JOB_TYPE1,  ////*직종구분*/
                                   PY_CD,      ////*지급코드*/
                                   HOSPI_CLS,  ////*지급병원*/
                                   PY_DATE,    ////*지급일자*/
                                   MONEY : String;      ////*변경금액*/
                                   ITEM_LIST : TStringList; ////*변경사번*/
                                   ITEM_MONEY : TStringList;
                                   MEMO_BOX : TMemo) : Double; ////*변경사번*/

     Function up_month(m_in_field : String) : double;        ////* 항목별 월별급여DATA금액 변경*/
     Function up_year(m_in_field : String) : double;         ////* 항목별 누적급여DATA금액 변경*/

implementation

uses GBDMT, mutils, comfunc, pay;

////*------------------------------------------------------------------*/
////*      급여DATA금액변경 (항목별금액변경) GB2300T에서 필요      */
////*------------------------------------------------------------------*/
Function   gba_p_2300_proc(   ROW_CNT   , ////*처리 갯수*/
                              IN_TYPE   , ////*금액변경 FILE 구분*/
                              IN_FIELD  , ////*급여항목*/
                              NPEN_YN   , ////*국민연금 변경 여부 */
                              CARE_YN   , ////*의료보험 변경 여부 */
                              EMP_YN    , ////*고용보험 변경 여부 */
                              CREDIT_YN , ////*채권압류금 변경 여부 */
                              JOB_TYPE1,  ////*직종구분*/
                              PY_CD,      ////*지급코드*/
                              HOSPI_CLS,  ////*지급병원*/
                              PY_DATE,    ////*지급일자*/
                              MONEY : String;      ////*변경금액*/
                              ITEM_LIST : TStringList; ////*변경사번*/
                              ITEM_MONEY : TStringList;
                              MEMO_BOX : TMemo) : Double; ////*변경사번*/
var
    rows : double;
    i,count : integer;
    ret, ret_cnt : Double;
begin
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query1.LockType :=  ltBatchOptimistic;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType :=  ltBatchOptimistic;
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType :=  ltBatchOptimistic;

     m_Memo := MEMO_BOX;
    count := StrToInt(ROW_CNT);


    w_jobtype1  :=  JOB_TYPE1 ;////*직종구분*/
    PAY_CD      :=  PY_CD     ;////*지급코드*/
    w_hospi_cls :=  HOSPI_CLS ;////*지급병원*/
    PAY_DT      :=  PY_DATE   ;////*지급일자*/
    w_money     :=  MONEY     ;////*변경금액*/
    sNPEN       :=  NPEN_YN    ; ////*국민연금 금액 수정 여부를 가리는 변수*/
    sCARE       :=  CARE_YN    ; ////*의료보험 금액 수정 여부를 가리는 변수*/
    sEMP        :=  EMP_YN      ; ////*고용보험 금액 수정 여부를 가리는 변수*/
    sCREDIT     :=  CREDIT_YN; ////*의료보험 금액 수정 여부를 가리는 변수*/
    w_py_date   :=  PY_DATE;
    w_py_cd     :=  PY_CD;
    HOSPITAL_CLS  :=  HOSPI_CLS ;////*지급병원*/
    ////* 일괄처리 갯수만큼 루프를 돌린다 */
    for i := 0 to count - 1 do
    begin

        if (IN_TYPE = 'I') then ////*월별 DATA면*/
        begin
            w_id  := Trim(ITEM_LIST.Strings[i]);

            if ( w_money =  '' )  then ////*일괄변경 금액을 변수로 받지 않은 경우 */
                w_per_money :=  ITEM_MONEY.Strings[i] ////*개인별 변경금액*/
            else                           ////*일괄변경 금액을 변수로 받은 경우 */
                w_per_money := w_money ;      ////*일괄  변경금액*/

            ID_CALC := w_id;

            ret := up_month(IN_FIELD);
            if ret < 0  then
                Result := ret
            else
                ret_cnt := ret_cnt + 1;
        end
        else if (IN_TYPE = 'J') then ////*누적 DATA면*/
        begin
            ID_CALC := '';      ////*    개인번호 clear      */

            w_id  :=  Trim(ITEM_LIST.Strings[i]);////*개인번호*/

            if ( Trim(w_money) = '' ) then ////*일괄변경 금액을 변수로 받지 않은 경우 */
                w_per_money :=  ITEM_MONEY.Strings[i] ////*개인별 변경금액*/
            else                           ////*일괄변경 금액을 변수로 받지 않은 경우 */
                w_per_money := w_money ;      ////*일괄  변경금액*/

            ID_CALC := w_id;

            ret := up_year(IN_FIELD);
            if ( ret  = 0 ) then
                Result := ret
            else
                ret_cnt := ret_cnt + 1;
        end;
    end;
    Query3.Close;
    Query3.Free;
    Query2.Close;
    Query2.Free;
    Query1.Close;
    Query1.Free; 
    Result := ret_cnt;
end;


////*---------------------------------------------------------------------------*/ 
////*  월별급여 DATA 금액 변경                                                  */ 
////*---------------------------------------------------------------------------*/
function up_month(m_in_field : String) : Double;
begin
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add('  UPDATE GBMOSALT SET ');
               Sql.Add(' ' + m_in_field + ' = ' + w_per_money );
               Sql.Add(' WHERE PY_DT = ' + '''' + Trim(w_py_date) + ''' ');
               Sql.Add('   AND PY_CD  =  ' + '''' + Trim(w_py_cd) + ''' ');
               Sql.Add('   AND HOSPI_CLS = ' + '''' + Trim(w_hospi_cls) + ''' ');
//               Sql.Add('   AND JOBTYPE1_CD = ' + '''' + Trim(w_jobtype1) + ''' ');
               Sql.Add('   AND ID = ' + '''' + Trim(w_id) + ''' ');
               m_Memo.Text := '';
               //m_Memo.Text := Trim(w_id) + 'Update 성공....';
               m_Memo.Text := Sql.Text;
               ExecSql;
               Result := 1;
          Except
           on E: Exception  do
           begin
                    //m_Memo.Text := Trim(w_id) + 'Update 실패....';
                    Result := -1;
           end;
     end;

     ////* tsa*변수에 넣을 수 있도록 gbsalbct에서 읽어오는 것.*/
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  ID                       tsa_ID         ,  ');
          Sql.Add('          JOBTYPE_CD               tsa_JOBTYPE_CD ,  ');
          Sql.Add('          JOBTYPE1_CD              tsa_JOBTYPE1_CD,  ');
          Sql.Add('          POSRK_CD                 tsa_POSRK_CD   ,  ');
          Sql.Add('          RTRIM(LTRIM(WK_SUS_CLS)) tsa_WK_SUS_CLS,   ');
          Sql.Add('          WK_SUS_FDT               tsa_WK_SUS_FDT ,  ');
          Sql.Add('          WK_SUS_TDT               tsa_WK_SUS_TDT ,  ');
          Sql.Add('          RTRIM(LTRIM(WK_SSP_CLS)) tsa_WK_SSP_CLS,   ');
          Sql.Add('          WK_SSP_FDT               tsa_WK_SSP_FDT ,  ');
          Sql.Add('          WK_SSP_TDT               tsa_WK_SSP_TDT ,  ');
          Sql.Add('          NPEN_GRCD                tsa_NPEN_GRCD  ,  ');
          Sql.Add('          NPEN_MONY                tsa_NPEN_MONY     ');
          Sql.Add('    FROM  GBSALBCT              ');
          Sql.Add('   WHERE  ID  =  :ID       ');
          Parameters.ParamByName('ID').Value  := ID_CALC;
          Open;
     end;


     with Query2 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT      JOBTYPE1_CD     tmo_JOBTYPE1_CD,  /*[CHAR]  직종구분                */ ');
          Sql.Add('              WK_PA_CLS       tmo_WK_PA_CLS  ,  /*[CHAR]  근태파견구분            */ ');
          Sql.Add('              PYMT_BON        tmo_PYMT_BON   ,  /*[FLOAT] 본봉                    */ ');
          Sql.Add('              DUTY_ALW        tmo_DUTY_ALW   ,  /*[FLOAT] 직책수당                */ ');
          Sql.Add('              JOB_ALW         tmo_JOB_ALW    ,  /*[FLOAT] 직무수당                */ ');
          Sql.Add('              TRT_ALW         tmo_TRT_ALW    ,  /*[FLOAT] 진료수당                */ ');
          Sql.Add('              PRTRT_ALW       tmo_PRTRT_ALW  ,  /*[FLOAT] 지정진료수당            */ ');
          Sql.Add('              TECH_ALW        tmo_TECH_ALW   ,  /*[FLOAT] 기술수당                */ ');
          Sql.Add('              MNTR_ALW        tmo_MNTR_ALW   ,  /*[FLOAT] 출납수당                */ ');
          Sql.Add('              SPEC_ALW        tmo_SPEC_ALW   ,  /*[FLOAT] 별정수당                */ ');
          Sql.Add('              AUDT_ALW        tmo_AUDT_ALW   ,  /*[FLOAT] 감사수당                */ ');
          Sql.Add('              SEC_ALW         tmo_SEC_ALW    ,  /*[FLOAT] 비서수당                */ ');
          Sql.Add('              LDR_ALW         tmo_LDR_ALW    ,  /*[FLOAT] 반장수당                */ ');
          Sql.Add('              FXMN_ALW        tmo_FXMN_ALW   ,  /*[FLOAT] 정액수당                */ ');
          Sql.Add('              LTERM_ALW       tmo_LTERM_ALW  ,  /*[FLOAT] 장기근속수당            */ ');
          Sql.Add('              LVSPRT_ALW      tmo_LVSPRT_ALW ,  /*[FLOAT] 가계보조수당            */ ');
          Sql.Add('              MEAL_SPRT_M     tmo_MEAL_SPRT_M,  /*[FLOAT] 급식보조비              */ ');
          Sql.Add('              TRAF_SPRT_M     tmo_TRAF_SPRT_M,  /*[FLOAT] 교통보조비              */ ');
          Sql.Add('              FAMLY_ALW       tmo_FAMLY_ALW  ,  /*[FLOAT] 가족수당                */ ');
          Sql.Add('              DNGR_ALW        tmo_DNGR_ALW   ,  /*[FLOAT] 위험수당                */ ');
          Sql.Add('              DWOO_ALW        tmo_DWOO_ALW   ,  /*[FLOAT] 대우수당                */ ');
          Sql.Add('              OTH1_ALW        tmo_OTH1_ALW   ,  /*[FLOAT] 기타수당1               */ ');
          Sql.Add('              OTH2_ALW        tmo_OTH2_ALW   ,  /*[FLOAT] 기타수당2               */ ');
          Sql.Add('              OTH3_ALW        tmo_OTH3_ALW   ,  /*[FLOAT] 기타수당3               */ ');
          Sql.Add('              OTHER_PY1       tmo_OTHER_PY1  ,  /*[FLOAT] 기타지급1               */ ');
          Sql.Add('              OTHER_PY2       tmo_OTHER_PY2  ,  /*[FLOAT] 기타지급2               */ ');
          Sql.Add('              TEEN_FEE        tmo_TEEN_FEE   ,  /*[FLOAT] 중고학자금              */ ');
          Sql.Add('              UNIV_SPRT       tmo_UNIV_SPRT  ,  /*[FLOAT] 대학학비보조            */ ');
          Sql.Add('              PRMT_ALW        tmo_PRMT_ALW   ,  /*[FLOAT] 업무보조비              */ ');
          Sql.Add('              HOLI_ALW        tmo_HOLI_ALW   ,  /*[FLOAT] 휴일근무수당            */ ');
          Sql.Add('              OT_ALW          tmo_OT_ALW     ,  /*[FLOAT] 시간외수당              */ ');
          Sql.Add('              NGT_ALW         tmo_NGT_ALW    ,  /*[FLOAT] 야간근무수당            */ ');
          Sql.Add('              NNGT_ALW        tmo_NNGT_ALW   ,  /*[FLOAT] 통상야근수당            */ ');
          Sql.Add('              PTM_PTMPY       tmo_PTM_PTMPY  ,  /*[FLOAT] 시간제시간급            */ ');
          Sql.Add('              PTM_OTPY        tmo_PTM_OTPY   ,  /*[FLOAT] 시간제ＯＴ수당          */ ');
          Sql.Add('              BNS             tmo_BNS        ,  /*[FLOAT] 상여금                  */ ');
          Sql.Add('              SPC_BNS         tmo_SPC_BNS    ,  /*[FLOAT] 특별상여금              */ ');
          Sql.Add('              PTRAIN_MN       tmo_PTRAIN_MN  ,  /*[FLOAT] 체력단련비              */ ');
          Sql.Add('              ATT_ALW         tmo_ATT_ALW    ,  /*[FLOAT] 정근수당                */ ');
          Sql.Add('              INCNTIV         tmo_INCNTIV    ,  /*[FLOAT] 성과급                  */ ');
          Sql.Add('              NOREST_ALW      tmo_NOREST_ALW ,  /*[FLOAT] 연월차수당 - 총지급액   */ ');
          Sql.Add('              PY_GATAX        tmo_PY_GATAX   ,  /*[FLOAT] 급여갑근세              */ ');
          Sql.Add('              PY_TAX_D        tmo_PY_TAX_D   ,  /*[FLOAT] 급여세액공제            */ ');
          Sql.Add('              PY_FUND_MN      tmo_PY_FUND_MN ,  /*[FLOAT] 급여기금출연금          */ ');
          Sql.Add('              PY_GATAX_C      tmo_PY_GATAX_C ,  /*[FLOAT] 갑근세징수액            */ ');
          Sql.Add('              PY_RES_TAX      tmo_PY_RES_TAX ,  /*[FLOAT] 급여주민세              */ ');
          Sql.Add('              BNS_GATAX       tmo_BNS_GATAX  ,  /*[FLOAT] 상여갑근세              */ ');
          Sql.Add('              BNS_TAX_D       tmo_BNS_TAX_D  ,  /*[FLOAT] 상여세액공제            */ ');
          Sql.Add('              BNS_FUND_MN     tmo_BNS_FUND_MN,  /*[FLOAT] 상여기금출연            */ ');
          Sql.Add('              BNS_GATAX_C     tmo_BNS_GATAX_C,  /*[FLOAT] 상여갑근세징수          */ ');
          Sql.Add('              BNS_RES_TAX     tmo_BNS_RES_TAX,  /*[FLOAT] 상여주민세              */ ');
          Sql.Add('              JAEH_SVG        tmo_JAEH_SVG   ,  /*[FLOAT] 재형저축                */ ');
          Sql.Add('              WKER_SVG        tmo_WKER_SVG   ,  /*[FLOAT] 근로자장기저축          */ ');
          Sql.Add('              RURAL_TAX       tmo_RURAL_TAX  ,  /*[FLOAT] 농어촌특별세            */ ');
          Sql.Add('              EXEMPT          tmo_EXEMPT     ,  /*[FLOAT] 비과세                  */ ');
          Sql.Add('              TEACH_MN        tmo_TEACH_MN   ,  /*[FLOAT] 교원공제금              */ ');
          Sql.Add('              TEACH_LND       tmo_TEACH_LND  ,  /*[FLOAT] 교원공제대출            */ ');
          Sql.Add('              NPEN_MONY       tmo_NPEN_MONY  ,  /*[FLOAT] 국민연금                */ ');
          Sql.Add('              CAREINS_MN      tmo_CAREINS_MN ,  /*[FLOAT] 의료보험료              */ ');
          Sql.Add('              VILBNK_RPY      tmo_VILBNK_RPY ,  /*[FLOAT] 마을금고상환            */ ');
          Sql.Add('              UNFEE_DED       tmo_UNFEE_DED  ,  /*[FLOAT] 노조회비                */ ');
          Sql.Add('              DON_DED         tmo_DON_DED    ,  /*[FLOAT] 기숙사비                */ ');
          Sql.Add('              LFUND_DED       tmo_LFUND_DED  ,  /*[FLOAT] 장기발전기금            */ ');
          Sql.Add('              ASCN_DED        tmo_ASCN_DED   ,  /*[FLOAT] 간호협회비              */ ');
          Sql.Add('              HAMSU_DED       tmo_HAMSU_DED  ,  /*[FLOAT] 함수회비                */ ');
          Sql.Add('              PARKI_DED       tmo_PARKI_DED  ,  /*[FLOAT] 주차요금                */ ');
          Sql.Add('              BNKLN_DED       tmo_BNKLN_DED  ,  /*[FLOAT] 은행대출상환            */ ');
          Sql.Add('              DONAT_MONY      tmo_DONAT_MONY ,  /*[FLOAT] 기부금                  */ ');
          Sql.Add('              OTH_TENNIS      tmo_OTH_TENNIS ,  /*[FLOAT] 기타테니스              */ ');
          Sql.Add('              OTH_DR          tmo_OTH_DR     ,  /*[FLOAT] 기타의국                */ ');
          Sql.Add('              OTH_INLAB       tmo_OTH_INLAB  ,  /*[FLOAT] 기타내과임상            */ ');
          Sql.Add('              OTH_D_MN1       tmo_OTH_D_MN1  ,  /*[FLOAT] 기타공제금액1           */ ');
          Sql.Add('              OTH_D_MN2       tmo_OTH_D_MN2  ,  /*[FLOAT] 기타공제금액2           */ ');
          Sql.Add('              DEPOSIT         tmo_DEPOSIT    ,  /*[FLOAT] 정산예치금              */ ');
          Sql.Add('              BOOK_MAGA       tmo_BOOK_MAGA  ,  /*[FLOAT] 도서잡지대              */ ');
          Sql.Add('              EMP_INS         tmo_EMP_INS    ,  /*[FLOAT] 고용보험                */ ');
          Sql.Add('              INDI_INS        tmo_INDI_INS   ,  /*[FLOAT] 산재보험                */ ');
          Sql.Add('              D_MONY_SUM      tmo_D_MONY_SUM ,  /*[FLOAT] 공제액계                */ ');
          Sql.Add('              PY_T_SUM        tmo_PY_T_SUM   ,  /*[FLOAT] 급여총액                */ ');
          Sql.Add('              NETINCOM        tmo_NETINCOM   ,  /*[FLOAT] 실수령액                */ ');
          Sql.Add('              CREDIT_FS       tmo_CREDIT_FS  ,  /*[FLOAT] 채권가압류              */ ');
          Sql.Add('              ONWTCH_MN       tmo_ONWTCH_MN  ,  /*[FLOAT] 당직비                  */ ');
          Sql.Add('              TVAC_BON        tmo_TVAC_BON   ,  /*[FLOAT] 명절휴가비              */ ');
          Sql.Add('              RSRCH_ALW       tmo_RSRCH_ALW  ,  /*[FLOAT] 연구보조비              */ ');
          Sql.Add('              NT_TEACH_S      tmo_NT_TEACH_S ,  /*[FLOAT] 국고교원보조            */ ');
          Sql.Add('              FX_EDU_S        tmo_FX_EDU_S   ,  /*[FLOAT] 정액교육지원비          */ ');
          Sql.Add('              TEXT_RSRCH      tmo_TEXT_RSRCH ,  /*[FLOAT] 교재연구비              */ ');
          Sql.Add('              PROF_RSRCH      tmo_PROF_RSRCH ,  /*[FLOAT] 교수직연구비            */ ');
          Sql.Add('              PROF_DENBN      tmo_PROF_DENBN ,  /*[FLOAT] 교수직치과성과급        */ ');
          Sql.Add('              TVAC_WKALW      tmo_TVAC_WKALW ,  /*[FLOAT] 명절근무수당            */ ');
          Sql.Add('              SP_C_ALW        tmo_SP_C_ALW   ,  /*[FLOAT] 별정직책수당            */ ');
          Sql.Add('              SP_P_ALW        tmo_SP_P_ALW   ,  /*[FLOAT] 별정업무보조수당        */ ');
          Sql.Add('              SP_E_ALW        tmo_SP_E_ALW   ,  /*[FLOAT] 별정전문직수당          */ ');
          Sql.Add('              NORMAL_SAL      tmo_NORMAL_SAL    /*[FLOAT] 통상임금                */ ');
          Sql.Add('    FROM  GBMOSALT                                                                   ');
          Sql.Add('   WHERE  PY_DT  = ' + '''' + Trim(PAY_DT) + '''          ');
          Sql.Add('     AND  PY_CD  = ' + '''' + Trim(PAY_CD) + '''          ');
          Sql.Add('     AND  HOSPI_CLS = ' + '''' + Trim(HOSPITAL_CLS) + ''' ');
          Sql.Add('     AND  ID  =  ' + '''' + Trim(ID_CALC) + '''           ');
          Open;
     end;

    Query2.Edit;
    if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '2') and
       ( Query2.FieldByName('tmo_WK_PA_CLS').AsString = 'p') then  ////*전공의 이면서 파견자인 경우*/
    begin

        Query2.FieldByName('tmo_PY_T_SUM').AsFloat := ( Query2.FieldByName('tmo_BNS').AsFloat        +
                                                        Query2.FieldByName('tmo_SPC_BNS').AsFloat    +
                                                        Query2.FieldByName('tmo_PTRAIN_MN').AsFloat  +
                                                        Query2.FieldByName('tmo_ATT_ALW').AsFloat    +
                                                        Query2.FieldByName('tmo_INCNTIV').AsFloat    +
                                                        Query2.FieldByName('tmo_NOREST_ALW').AsFloat );
    end
    else
    begin
        Query2.FieldByName('tmo_PY_T_SUM').AsFloat  :=
                        Query2.FieldByName('tmo_PYMT_BON').AsFloat      +   ////*본봉           (AMT02)  */
                        Query2.FieldByName('tmo_DUTY_ALW').AsFloat      +   ////*직책수당       (AMT03)  */
                        Query2.FieldByName('tmo_JOB_ALW').AsFloat       +   ////*직무수당       (AMT04)  */
                        Query2.FieldByName('tmo_TRT_ALW').AsFloat       +   ////*진료수당       (AMT05)  */
                        Query2.FieldByName('tmo_PRTRT_ALW').AsFloat     +   ////*지정진료수당   (AMT06)  */
                        Query2.FieldByName('tmo_TECH_ALW').AsFloat      +   ////*기술수당       (AMT07)  */
                        Query2.FieldByName('tmo_MNTR_ALW').AsFloat      +   ////*출납수당       (AMT08)  */
                        Query2.FieldByName('tmo_SPEC_ALW').AsFloat      +   ////*별정수당       (AMT09)  */
                        Query2.FieldByName('tmo_SP_C_ALW').AsFloat     +   ////*별정(직책    )수당         */
                        Query2.FieldByName('tmo_SP_P_ALW').AsFloat      +   ////*별정(업무보조)수당         */
                        Query2.FieldByName('tmo_SP_E_ALW').AsFloat      +   ////*별정(전문직  )수당         */
                        Query2.FieldByName('tmo_AUDT_ALW').AsFloat      +   ////*감사수당       (AMT10)  */
                        Query2.FieldByName('tmo_SEC_ALW').AsFloat       +   ////*비서수당       (AMT11)  */
                        Query2.FieldByName('tmo_LDR_ALW').AsFloat       +   ////*반장수당       (AMT12)  */
                        Query2.FieldByName('tmo_FXMN_ALW').AsFloat      +   ////*정액수당       (AMT13)  */
                        Query2.FieldByName('tmo_LTERM_ALW').AsFloat     +   ////*장기근속수당   (AMT14)  */
                        Query2.FieldByName('tmo_LVSPRT_ALW').AsFloat    +   ////*가계보조수당   (AMT15)  */
                        Query2.FieldByName('tmo_MEAL_SPRT_M').AsFloat   +   ////*급식보조비     (AMT16)  */
                        Query2.FieldByName('tmo_TRAF_SPRT_M').AsFloat   +   ////*교통보조비     (AMT17)  */
                        Query2.FieldByName('tmo_FAMLY_ALW').AsFloat     +   ////*가족수당       (AMT18)  */
                        Query2.FieldByName('tmo_DNGR_ALW').AsFloat      +   ////*위험수당       (AMT19)  */
                        Query2.FieldByName('tmo_DWOO_ALW').AsFloat      +   ////*대우수당                */
                        Query2.FieldByName('tmo_OTH1_ALW').AsFloat      +   ////*기타수당1      (AMT20)  */
                        Query2.FieldByName('tmo_OTH2_ALW').AsFloat      +   ////*기타수당2      (AMT21)  */
                        Query2.FieldByName('tmo_OTH3_ALW').AsFloat      +   ////*기타수당3      (AMT22)  */
                        Query2.FieldByName('tmo_OTHER_PY1').AsFloat     +   ////*기타지급1      (AMT23)  */
                        Query2.FieldByName('tmo_OTHER_PY2').AsFloat     +   ////*기타지급2      (AMT24)  */
                        Query2.FieldByName('tmo_TEEN_FEE').AsFloat      +   ////*중고학자금     (AMT25)  */
                        Query2.FieldByName('tmo_UNIV_SPRT').AsFloat     +   ////*대학학비보조   (AMT26)  */
                        Query2.FieldByName('tmo_PRMT_ALW').AsFloat      +   ////*업무보조비     (AMT27)  */
                        Query2.FieldByName('tmo_HOLI_ALW').AsFloat      +   ////*휴일근무수당   (AMT28)  */
                        Query2.FieldByName('tmo_OT_ALW').AsFloat        +   ////*시간외수당     (AMT29)  */
                        Query2.FieldByName('tmo_NGT_ALW').AsFloat       +   ////*야간근무수당   (AMT30)  */
                        Query2.FieldByName('tmo_NNGT_ALW').AsFloat      +   ////*통상야근수당   (AMT31)  */
                        Query2.FieldByName('tmo_PTM_PTMPY').AsFloat     +   ////*시간제시간급   (AMT32)  */
                        Query2.FieldByName('tmo_PTM_OTPY').AsFloat      +   ////*시간제ＯＴ수당 (AMT33)  */
                        Query2.FieldByName('tmo_BNS').AsFloat           +   ////*상여금         (AMT34)  */
                        Query2.FieldByName('tmo_SPC_BNS').AsFloat       +   ////*특별상여금     (AMT35)  */
                        Query2.FieldByName('tmo_PTRAIN_MN').AsFloat     +   ////*체력단련비     (AMT36)  */
                        Query2.FieldByName('tmo_ATT_ALW').AsFloat       +   ////*정근수당       (AMT37)  */
                        Query2.FieldByName('tmo_INCNTIV').AsFloat       +   ////*성과급         (AMT38)  */
                        Query2.FieldByName('tmo_NOREST_ALW').AsFloat    +   ////*연월차수당     (AMT39)  */
                        Query2.FieldByName('tmo_ONWTCH_MN').AsFloat     +   ////*당직비         (AMT80)  */
                        Query2.FieldByName('tmo_TVAC_BON').AsFloat      +   ////*명절휴가비     (AMT81)  */
                        Query2.FieldByName('tmo_RSRCH_ALW').AsFloat     +   ////*연구보조비     (AMT82)  */
                        Query2.FieldByName('tmo_NT_TEACH_S').AsFloat    +   ////*국고교원보조   (AMT83)  */
                        Query2.FieldByName('tmo_FX_EDU_S').AsFloat      +   ////*정액교육지원비 (AMT84)  */
                        Query2.FieldByName('tmo_TEXT_RSRCH').AsFloat    +   ////*교재연구비     (AMT85)  */
                        Query2.FieldByName('tmo_PROF_RSRCH').AsFloat    +   ////*교수직연구비 (AMT-7)  */
                        Query2.FieldByName('tmo_PROF_DENBN').AsFloat    +   ////*교수직치과성과급 (AMT13)*/
                        Query2.FieldByName('tmo_TVAC_WKALW').AsFloat    ;   ////*명절근무수당 (AMT32)  */

        if ( sNPEN <>  '1' ) then////* 국민연금금액을 수정안하길 선택했으면  */
        begin
            if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '1' ) then
                Query2.FieldByName('tmo_NPEN_MONY').AsFloat := fn_get_gugmin()     ////* comfunc.o 의 일반직 국민연금을 계산함 */
            else if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '2' ) then
                Query2.FieldByName('tmo_NPEN_MONY').AsFloat := fn_get_jen_gugmin()  ////* comfunc.o 의 전공의 국민연금을 계산함 */
            else if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '3' ) then
                Query2.FieldByName('tmo_NPEN_MONY').AsFloat := fn_get_gugmin_prof() ////* comfunc.o 의 교수직 국민연금을 계산함 */
            else
                Query2.FieldByName('tmo_NPEN_MONY').AsFloat :=  0; ////* 단시간제 국민연금 계산 안함. */
        end;

        if ( sCARE  <> '1' ) then  ////* 의료보험금액을 수정안하길 선택했으면  */
        begin
            if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '1' ) then
                Query2.FieldByName('tmo_CAREINS_MN').AsFloat := fn_get_care()     ////* comfunc.o 의 일반직 의료보험을 계산함 */
            else if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '2' ) then
                Query2.FieldByName('tmo_CAREINS_MN').AsFloat := fn_get_jen_care() ////* comfunc.o 의 전공의 의료보험을 계산함  */
            else if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '3' ) then
                Query2.FieldByName('tmo_CAREINS_MN').AsFloat := fn_get_care_prof() ////* comfunc.o 의 교수직 의료보험을 계산함 */
            else       ////* 시간제 의료보험 없슴 */
                Query2.FieldByName('tmo_CAREINS_MN').AsFloat := 0 ;
        end;

        if ( sEMP  <> '1')  then ////* 고용보험금액을 수정안하길 선택했으면  */
        begin
            if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '1' ) then
                Query2.FieldByName('tmo_EMP_INS').AsFloat := fn_get_emp()     ////* comfunc.o 의 고용보험을 계산함 */
            else if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '2' ) then
                Query2.FieldByName('tmo_EMP_INS').AsFloat := fn_get_empinsu_jen() ////* comfunc.o 의  전공의 고용보험을 계산함  */
            else if ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '3' ) then
                Query2.FieldByName('tmo_EMP_INS').AsFloat := fn_get_emp_prof()    ////* comfunc.o 의  교수직 고용보험을 계산함  */
            else
                Query2.FieldByName('tmo_EMP_INS').AsFloat := fn_get_emp();         ////* gba_p_01의 고용보험을 계산함 */;
        end;


        ////* 공제충액과 실수령액을 구한다. */
        ////*-- 공제총액 구하기 --*/
        Query2.FieldByName('tmo_D_MONY_SUM').AsFloat := ( Query2.FieldByName('tmo_PY_FUND_MN').AsFloat +      ////*급여기금출연금*/
                           Query2.FieldByName('tmo_PY_GATAX_C').AsFloat +      ////*갑근세징수액  */
                           Query2.FieldByName('tmo_PY_RES_TAX').AsFloat +      ////*급여주민세    */
                           Query2.FieldByName('tmo_BNS_FUND_MN').AsFloat+      ////*상여기금출연*/
                           Query2.FieldByName('tmo_BNS_GATAX_C').AsFloat+      ////*상여갑근세징수*/
                           Query2.FieldByName('tmo_BNS_RES_TAX').AsFloat+      ////*상여주민세*/
                           Query2.FieldByName('tmo_JAEH_SVG').AsFloat   +      ////*재형저축*/
                           Query2.FieldByName('tmo_WKER_SVG').AsFloat   +      ////*근로자장기저축*/
                           Query2.FieldByName('tmo_RURAL_TAX').AsFloat  +      ////*농어촌특별세*/
                           Query2.FieldByName('tmo_EXEMPT').AsFloat     +      ////*비과세*/
                           Query2.FieldByName('tmo_TEACH_MN').AsFloat   +      ////*교원공제금*/
                           Query2.FieldByName('tmo_TEACH_LND').AsFloat  +      ////*교원공제대출*/
                           Query2.FieldByName('tmo_NPEN_MONY').AsFloat  +      ////*국민연금*/
                           Query2.FieldByName('tmo_CAREINS_MN').AsFloat +      ////*의료보험료*/
                           Query2.FieldByName('tmo_VILBNK_RPY').AsFloat +      ////*마을금고상환*/
                           Query2.FieldByName('tmo_UNFEE_DED').AsFloat  +      ////*노조회비*/
                           Query2.FieldByName('tmo_DON_DED').AsFloat    +      ////*기숙사비*/
                           Query2.FieldByName('tmo_LFUND_DED').AsFloat  +      ////*장기발전기금*/
                           Query2.FieldByName('tmo_ASCN_DED').AsFloat   +      ////*간호협회비*/
                           Query2.FieldByName('tmo_HAMSU_DED').AsFloat  +      ////*함수회비*/
                           Query2.FieldByName('tmo_PARKI_DED').AsFloat  +      ////*주차요금*/
                           Query2.FieldByName('tmo_BNKLN_DED').AsFloat  +      ////*은행대출상환*/
                           Query2.FieldByName('tmo_DONAT_MONY').AsFloat +      ////*기부금*/
                           Query2.FieldByName('tmo_OTH_TENNIS').AsFloat +      ////*기타테니스*/
                           Query2.FieldByName('tmo_OTH_DR').AsFloat     +      ////*기타의국*/
                           Query2.FieldByName('tmo_OTH_INLAB').AsFloat  +      ////*기타내과임상*/
                           Query2.FieldByName('tmo_OTH_D_MN1').AsFloat  +      ////*기타공제금액1*/
                           Query2.FieldByName('tmo_OTH_D_MN2').AsFloat  +      ////*기타공제금액2*/
                           Query2.FieldByName('tmo_DEPOSIT').AsFloat    +      ////*정산예치금*/
                           Query2.FieldByName('tmo_BOOK_MAGA').AsFloat  +      ////*도서잡지대*/
                           Query2.FieldByName('tmo_EMP_INS').AsFloat    +      ////*고용보험*/
                           Query2.FieldByName('tmo_CREDIT_FS').AsFloat  +      ////*채권압류*/
                           Query2.FieldByName('tmo_INDI_INS').AsFloat   ) ;      ////*산재보험*/

        if ( sCREDIT  <> '1' ) then ////* 채권압류금을 수정하길 선택했으면  */
        begin
            if ( is_debt_yn() <> 0 ) then ////** 채권압류금 공제 대상자이면 */
            begin
                Query2.FieldByName('tmo_CREDIT_FS').AsFloat :=
                                  ( Query2.FieldByName('tmo_PY_T_SUM').AsFloat   -     ////*급여총액            */
                                  ( Query2.FieldByName('tmo_CAREINS_MN').AsFloat    +      ////*의료보험료    */
                                    Query2.FieldByName('tmo_NPEN_MONY').AsFloat     +      ////*국민연금      */
                                    Query2.FieldByName('tmo_EMP_INS').AsFloat       +      ////*고용보험      */
                                    Query2.FieldByName('tmo_INDI_INS').AsFloat      +      ////*산재보험      */
                                    Query2.FieldByName('tmo_PY_GATAX_C').AsFloat    +      ////*갑근세징수액  */
                                    Query2.FieldByName('tmo_PY_RES_TAX').AsFloat    +      ////*급여주민세    */
                                    Query2.FieldByName('tmo_BNS_GATAX_C').AsFloat   +      ////*상여갑근세징수*/
                                    Query2.FieldByName('tmo_BNS_RES_TAX').AsFloat   +      ////*상여주민세    */
                                    Query2.FieldByName('tmo_PY_FUND_MN').AsFloat    +      ////*급여기금출연금*/
                                    Query2.FieldByName('tmo_BNS_FUND_MN').AsFloat )  );    ////*상여기금출연  */

                Query2.FieldByName('tmo_CREDIT_FS').AsFloat := Cut_10( (Query2.FieldByName('tmo_CREDIT_FS').Value ) / 2 ) ;
                Query2.FieldByName('tmo_D_MONY_SUM').AsFloat := Query2.FieldByName('tmo_D_MONY_SUM').AsFloat
                                                              + Query2.FieldByName('tmo_CREDIT_FS').AsFloat ;
            end
            else
               Query2.FieldByName('tmo_CREDIT_FS').AsFloat := 0; ////** 채권압류금 공제 대상자가 아니면, 채권압류금을 0으로 셋팅**/
        end;

        Query2.FieldByName('tmo_NETINCOM').AsFloat := ( Query2.FieldByName('tmo_PY_T_SUM').AsFloat - Query2.FieldByName('tmo_D_MONY_SUM').AsFloat ) ;
        Query2.Post;

        with Query3 do
        begin
               Try
                    Sql.Clear;
                    Sql.Add('  UPDATE GBMOSALT SET                            ');
                    Sql.Add('         PYMT_BON        =  ' + Query2.FieldByName('tmo_PYMT_BON').AsString + '   ,    ');
                    Sql.Add('         DUTY_ALW        =  ' + Query2.FieldByName('tmo_DUTY_ALW').AsString + '   ,    ');
                    Sql.Add('         JOB_ALW         =  ' + Query2.FieldByName('tmo_JOB_ALW').AsString + '    ,    ');
                    Sql.Add('         TRT_ALW         =  ' + Query2.FieldByName('tmo_TRT_ALW').AsString + '    ,    ');
                    Sql.Add('         PRTRT_ALW       =  ' + Query2.FieldByName('tmo_PRTRT_ALW').AsString + '  ,    ');
                    Sql.Add('         TECH_ALW        =  ' + Query2.FieldByName('tmo_TECH_ALW').AsString + '   ,    ');
                    Sql.Add('         MNTR_ALW        =  ' + Query2.FieldByName('tmo_MNTR_ALW').AsString + '   ,    ');
                    Sql.Add('         SPEC_ALW        =  ' + Query2.FieldByName('tmo_SPEC_ALW').AsString + '   ,    ');
                    Sql.Add('         AUDT_ALW        =  ' + Query2.FieldByName('tmo_AUDT_ALW').AsString + '   ,    ');
                    Sql.Add('         SEC_ALW         =  ' + Query2.FieldByName('tmo_SEC_ALW').AsString + '    ,    ');
                    Sql.Add('         LDR_ALW         =  ' + Query2.FieldByName('tmo_LDR_ALW').AsString + '    ,    ');
                    Sql.Add('         FXMN_ALW        =  ' + Query2.FieldByName('tmo_FXMN_ALW').AsString + '   ,    ');
                    Sql.Add('         LTERM_ALW       =  ' + Query2.FieldByName('tmo_LTERM_ALW').AsString + '  ,    ');
                    Sql.Add('         LVSPRT_ALW      =  ' + Query2.FieldByName('tmo_LVSPRT_ALW').AsString + ' ,    ');
                    Sql.Add('         MEAL_SPRT_M     =  ' + Query2.FieldByName('tmo_MEAL_SPRT_M').AsString + ',    ');
                    Sql.Add('         TRAF_SPRT_M     =  ' + Query2.FieldByName('tmo_TRAF_SPRT_M').AsString + ',    ');
                    Sql.Add('         FAMLY_ALW       =  ' + Query2.FieldByName('tmo_FAMLY_ALW').AsString + '  ,    ');
                    Sql.Add('         DNGR_ALW        =  ' + Query2.FieldByName('tmo_DNGR_ALW').AsString + '   ,    ');
                    Sql.Add('         DWOO_ALW        =  ' + Query2.FieldByName('tmo_DWOO_ALW').AsString + '   ,    ');
                    Sql.Add('         OTH1_ALW        =  ' + Query2.FieldByName('tmo_OTH1_ALW').AsString + '   ,    ');
                    Sql.Add('         OTH2_ALW        =  ' + Query2.FieldByName('tmo_OTH2_ALW').AsString + '   ,    ');
                    Sql.Add('         OTH3_ALW        =  ' + Query2.FieldByName('tmo_OTH3_ALW').AsString + '   ,    ');
                    Sql.Add('         OTHER_PY1       =  ' + Query2.FieldByName('tmo_OTHER_PY1').AsString + '  ,    ');
                    Sql.Add('         OTHER_PY2       =  ' + Query2.FieldByName('tmo_OTHER_PY2').AsString + '  ,    ');
                    Sql.Add('         TEEN_FEE        =  ' + Query2.FieldByName('tmo_TEEN_FEE').AsString + '   ,    ');
                    Sql.Add('         UNIV_SPRT       =  ' + Query2.FieldByName('tmo_UNIV_SPRT').AsString + '  ,    ');
                    Sql.Add('         PRMT_ALW        =  ' + Query2.FieldByName('tmo_PRMT_ALW').AsString + '   ,    ');
                    Sql.Add('         HOLI_ALW        =  ' + Query2.FieldByName('tmo_HOLI_ALW').AsString + '   ,    ');
                    Sql.Add('         OT_ALW          =  ' + Query2.FieldByName('tmo_OT_ALW').AsString + '     ,    ');
                    Sql.Add('         NGT_ALW         =  ' + Query2.FieldByName('tmo_NGT_ALW').AsString + '    ,    ');
                    Sql.Add('         NNGT_ALW        =  ' + Query2.FieldByName('tmo_NNGT_ALW').AsString + '   ,    ');
                    Sql.Add('         PTM_PTMPY       =  ' + Query2.FieldByName('tmo_PTM_PTMPY').AsString + '  ,    ');
                    Sql.Add('         PTM_OTPY        =  ' + Query2.FieldByName('tmo_PTM_OTPY').AsString + '   ,    ');
                    Sql.Add('         BNS             =  ' + Query2.FieldByName('tmo_BNS').AsString + '        ,    ');
                    Sql.Add('         SPC_BNS         =  ' + Query2.FieldByName('tmo_SPC_BNS').AsString + '    ,    ');
                    Sql.Add('         PTRAIN_MN       =  ' + Query2.FieldByName('tmo_PTRAIN_MN').AsString + '  ,    ');
                    Sql.Add('         ATT_ALW         =  ' + Query2.FieldByName('tmo_ATT_ALW').AsString + '    ,    ');
                    Sql.Add('         INCNTIV         =  ' + Query2.FieldByName('tmo_INCNTIV').AsString + '    ,    ');
                    Sql.Add('         NOREST_ALW      =  ' + Query2.FieldByName('tmo_NOREST_ALW').AsString + ' ,    ');
                    Sql.Add('         PY_GATAX        =  ' + Query2.FieldByName('tmo_PY_GATAX').AsString + '   ,    ');
                    Sql.Add('         PY_TAX_D        =  ' + Query2.FieldByName('tmo_PY_TAX_D').AsString + '   ,    ');
                    Sql.Add('         PY_FUND_MN      =  ' + Query2.FieldByName('tmo_PY_FUND_MN').AsString + ' ,    ');
                    Sql.Add('         PY_GATAX_C      =  ' + Query2.FieldByName('tmo_PY_GATAX_C').AsString + ' ,    ');
                    Sql.Add('         PY_RES_TAX      =  ' + Query2.FieldByName('tmo_PY_RES_TAX').AsString + ' ,    ');
                    Sql.Add('         BNS_GATAX       =  ' + Query2.FieldByName('tmo_BNS_GATAX').AsString + '  ,    ');
                    Sql.Add('         BNS_TAX_D       =  ' + Query2.FieldByName('tmo_BNS_TAX_D').AsString + '  ,    ');
                    Sql.Add('         BNS_FUND_MN     =  ' + Query2.FieldByName('tmo_BNS_FUND_MN').AsString + ',    ');
                    Sql.Add('         BNS_GATAX_C     =  ' + Query2.FieldByName('tmo_BNS_GATAX_C').AsString + ',    ');
                    Sql.Add('         BNS_RES_TAX     =  ' + Query2.FieldByName('tmo_BNS_RES_TAX').AsString + ',    ');
                    Sql.Add('         JAEH_SVG        =  ' + Query2.FieldByName('tmo_JAEH_SVG').AsString + '   ,    ');
                    Sql.Add('         WKER_SVG        =  ' + Query2.FieldByName('tmo_WKER_SVG').AsString + '   ,    ');
                    Sql.Add('         RURAL_TAX       =  ' + Query2.FieldByName('tmo_RURAL_TAX').AsString + '  ,    ');
                    Sql.Add('         EXEMPT          =  ' + Query2.FieldByName('tmo_EXEMPT').AsString + '     ,    ');
                    Sql.Add('         TEACH_MN        =  ' + Query2.FieldByName('tmo_TEACH_MN').AsString + '   ,    ');
                    Sql.Add('         TEACH_LND       =  ' + Query2.FieldByName('tmo_TEACH_LND').AsString + '  ,    ');
                    Sql.Add('         NPEN_MONY       =  ' + Query2.FieldByName('tmo_NPEN_MONY').AsString + '  ,    ');
                    Sql.Add('         CAREINS_MN      =  ' + Query2.FieldByName('tmo_CAREINS_MN').AsString + ' ,    ');
                    Sql.Add('         VILBNK_RPY      =  ' + Query2.FieldByName('tmo_VILBNK_RPY').AsString + ' ,    ');
                    Sql.Add('         UNFEE_DED       =  ' + Query2.FieldByName('tmo_UNFEE_DED').AsString + '  ,    ');
                    Sql.Add('         DON_DED         =  ' + Query2.FieldByName('tmo_DON_DED').AsString + '    ,    ');
                    Sql.Add('         LFUND_DED       =  ' + Query2.FieldByName('tmo_LFUND_DED').AsString + '  ,    ');
                    Sql.Add('         ASCN_DED        =  ' + Query2.FieldByName('tmo_ASCN_DED').AsString + '   ,    ');
                    Sql.Add('         HAMSU_DED       =  ' + Query2.FieldByName('tmo_HAMSU_DED').AsString + '  ,    ');
                    Sql.Add('         PARKI_DED       =  ' + Query2.FieldByName('tmo_PARKI_DED').AsString + '  ,    ');
                    Sql.Add('         BNKLN_DED       =  ' + Query2.FieldByName('tmo_BNKLN_DED').AsString + '  ,    ');
                    Sql.Add('         DONAT_MONY      =  ' + Query2.FieldByName('tmo_DONAT_MONY').AsString + ' ,    ');
                    Sql.Add('         OTH_TENNIS      =  ' + Query2.FieldByName('tmo_OTH_TENNIS').AsString + ' ,    ');
                    Sql.Add('         OTH_DR          =  ' + Query2.FieldByName('tmo_OTH_DR').AsString + '     ,    ');
                    Sql.Add('         OTH_INLAB       =  ' + Query2.FieldByName('tmo_OTH_INLAB').AsString + '  ,    ');
                    Sql.Add('         OTH_D_MN1       =  ' + Query2.FieldByName('tmo_OTH_D_MN1').AsString + '  ,    ');
                    Sql.Add('         OTH_D_MN2       =  ' + Query2.FieldByName('tmo_OTH_D_MN2').AsString + '  ,    ');
                    Sql.Add('         DEPOSIT         =  ' + Query2.FieldByName('tmo_DEPOSIT').AsString + '    ,    ');
                    Sql.Add('         BOOK_MAGA       =  ' + Query2.FieldByName('tmo_BOOK_MAGA').AsString + '  ,    ');
                    Sql.Add('         EMP_INS         =  ' + Query2.FieldByName('tmo_EMP_INS').AsString + '    ,    ');
                    Sql.Add('         INDI_INS        =  ' + Query2.FieldByName('tmo_INDI_INS').AsString + '   ,    ');
                    Sql.Add('         D_MONY_SUM      =  ' + Query2.FieldByName('tmo_D_MONY_SUM').AsString + ' ,    ');
                    Sql.Add('         PY_T_SUM        =  ' + Query2.FieldByName('tmo_PY_T_SUM').AsString + '   ,    ');
                    Sql.Add('         NETINCOM        =  ' + Query2.FieldByName('tmo_NETINCOM').AsString + '   ,    ');
                    Sql.Add('         CREDIT_FS       =  ' + Query2.FieldByName('tmo_CREDIT_FS').AsString + '  ,    ');
                    Sql.Add('         ONWTCH_MN       =  ' + Query2.FieldByName('tmo_ONWTCH_MN').AsString + '  ,    ');
                    Sql.Add('         TVAC_BON        =  ' + Query2.FieldByName('tmo_TVAC_BON').AsString + '   ,    ');
                    Sql.Add('         RSRCH_ALW       =  ' + Query2.FieldByName('tmo_RSRCH_ALW').AsString + '  ,    ');
                    Sql.Add('         NT_TEACH_S      =  ' + Query2.FieldByName('tmo_NT_TEACH_S').AsString + ' ,    ');
                    Sql.Add('         FX_EDU_S        =  ' + Query2.FieldByName('tmo_FX_EDU_S').AsString + '   ,    ');
                    Sql.Add('         TEXT_RSRCH      =  ' + Query2.FieldByName('tmo_TEXT_RSRCH').AsString + ' ,    ');
                    Sql.Add('         PROF_RSRCH      =  ' + Query2.FieldByName('tmo_PROF_RSRCH').AsString + ' ,    ');
                    Sql.Add('         PROF_DENBN      =  ' + Query2.FieldByName('tmo_PROF_DENBN').AsString + ' ,    ');
                    Sql.Add('         TVAC_WKALW      =  ' + Query2.FieldByName('tmo_TVAC_WKALW').AsString + ' ,    ');
                    Sql.Add('         SP_C_ALW        =  ' + Query2.FieldByName('tmo_SP_C_ALW').AsString + '   ,    ');
                    Sql.Add('         SP_P_ALW        =  ' + Query2.FieldByName('tmo_SP_P_ALW').AsString + '   ,    ');
                    Sql.Add('         SP_E_ALW        =  ' + Query2.FieldByName('tmo_SP_E_ALW').AsString + '   ,    ');
                    Sql.Add('         NORMAL_SAL      =  ' + Query2.FieldByName('tmo_NORMAL_SAL').AsString + '      ');
                    Sql.Add('  WHERE PY_DT  =  ' + '''' +  Trim(PAY_DT) + ''' ');
                    Sql.Add('    AND PY_CD  =  ' + '''' +  Trim(PAY_CD) + ''' ');
                    Sql.Add('    AND HOSPI_CLS = ' + '''' +  Trim(HOSPITAL_CLS) + ''' ');
                    Sql.Add('    AND ID     =  ' + '''' +  Trim(ID_CALC) + ''' ');
                    ExecSql;
                    Result := 1;
               Except
                    on E: Exception  do
                    begin
                         Result := -1;
                    end;
               end;
          end;
        end;
    end;
end;


////*---------------------------------------------------------------------------*/ 
////*  누적급여 DATA 금액 변경                                                  */ 
////*---------------------------------------------------------------------------*/
Function up_year(m_in_field : String) : Double;
begin
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add('  UPDATE GBYSALTT SET ');
               Sql.Add(' ' + m_in_field + ' = ' + w_per_money );
               Sql.Add(' WHERE PY_YR = ' + '''' + Trim(w_py_date) + ''' ');
               Sql.Add('   AND ID = ' + '''' + Trim(w_id) + ''' ');
               ExecSql;
          Except
               on E: Exception  do
               begin
                    Result := -1;
               end;
          end;
     end;

     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT   JOBTYPE1_CD      tys_JOBTYPE1_CD   /*[CHAR]  직종구분                */ ');
          Sql.Add('           PYMT_BON         tys_PYMT_BON      /*[FLOAT] 본봉                    */ ');
          Sql.Add('           DUTY_ALW         tys_DUTY_ALW      /*[FLOAT] 직책수당                */ ');
          Sql.Add('           JOB_ALW          tys_JOB_ALW       /*[FLOAT] 직무수당                */ ');
          Sql.Add('           TRT_ALW          tys_TRT_ALW       /*[FLOAT] 진료수당                */ ');
          Sql.Add('           PRTRT_ALW        tys_PRTRT_ALW     /*[FLOAT] 지정진료수당            */ ');
          Sql.Add('           TECH_ALW         tys_TECH_ALW      /*[FLOAT] 기술수당                */ ');
          Sql.Add('           MNTR_ALW         tys_MNTR_ALW      /*[FLOAT] 출납수당                */ ');
          Sql.Add('           SPEC_ALW         tys_SPEC_ALW      /*[FLOAT] 별정수당                */ ');
          Sql.Add('           AUDT_ALW         tys_AUDT_ALW      /*[FLOAT] 감사수당                */ ');
          Sql.Add('           SEC_ALW          tys_SEC_ALW       /*[FLOAT] 비서수당                */ ');
          Sql.Add('           LDR_ALW          tys_LDR_ALW       /*[FLOAT] 반장수당                */ ');
          Sql.Add('           FXMN_ALW         tys_FXMN_ALW      /*[FLOAT] 정액수당                */ ');
          Sql.Add('           LTERM_ALW        tys_LTERM_ALW     /*[FLOAT] 장기근속수당            */ ');
          Sql.Add('           LVSPRT_ALW       tys_LVSPRT_ALW    /*[FLOAT] 가계보조수당            */ ');
          Sql.Add('           MEAL_SPRT_M      tys_MEAL_SPRT_M   /*[FLOAT] 급식보조비              */ ');
          Sql.Add('           TRAF_SPRT_M      tys_TRAF_SPRT_M   /*[FLOAT] 교통보조비              */ ');
          Sql.Add('           FAMLY_ALW        tys_FAMLY_ALW     /*[FLOAT] 가족수당                */ ');
          Sql.Add('           DNGR_ALW         tys_DNGR_ALW      /*[FLOAT] 위험수당                */ ');
          Sql.Add('           DWOO_ALW         tys_DWOO_ALW      /*[FLOAT] 대우수당                */ ');
          Sql.Add('           OTH1_ALW         tys_OTH1_ALW      /*[FLOAT] 기타수당1               */ ');
          Sql.Add('           OTH2_ALW         tys_OTH2_ALW      /*[FLOAT] 기타수당2               */ ');
          Sql.Add('           OTH3_ALW         tys_OTH3_ALW      /*[FLOAT] 기타수당3               */ ');
          Sql.Add('           OTHER_PY1        tys_OTHER_PY1     /*[FLOAT] 기타지급1               */ ');
          Sql.Add('           OTHER_PY2        tys_OTHER_PY2     /*[FLOAT] 기타지급2               */ ');
          Sql.Add('           TEEN_FEE         tys_TEEN_FEE      /*[FLOAT] 중고학자금              */ ');
          Sql.Add('           UNIV_SPRT        tys_UNIV_SPRT     /*[FLOAT] 대학학비보조            */ ');
          Sql.Add('           PRMT_ALW         tys_PRMT_ALW      /*[FLOAT] 업무보조비              */ ');
          Sql.Add('           HOLI_ALW         tys_HOLI_ALW      /*[FLOAT] 휴일근무수당            */ ');
          Sql.Add('           OT_ALW           tys_OT_ALW        /*[FLOAT] 시간외수당              */ ');
          Sql.Add('           NGT_ALW          tys_NGT_ALW       /*[FLOAT] 야간근무수당            */ ');
          Sql.Add('           NNGT_ALW         tys_NNGT_ALW      /*[FLOAT] 통상야근수당            */ ');
          Sql.Add('           PTM_PTMPY        tys_PTM_PTMPY     /*[FLOAT] 시간제시간급            */ ');
          Sql.Add('           PTM_OTPY         tys_PTM_OTPY      /*[FLOAT] 시간제ＯＴ수당          */ ');
          Sql.Add('           BNS              tys_BNS           /*[FLOAT] 상여금                  */ ');
          Sql.Add('           SPC_BNS          tys_SPC_BNS       /*[FLOAT] 특별상여금              */ ');
          Sql.Add('           PTRAIN_MN        tys_PTRAIN_MN     /*[FLOAT] 체력단련비              */ ');
          Sql.Add('           ATT_ALW          tys_ATT_ALW       /*[FLOAT] 정근수당                */ ');
          Sql.Add('           INCNTIV          tys_INCNTIV       /*[FLOAT] 성과급                  */ ');
          Sql.Add('           NOREST_ALW       tys_NOREST_ALW    /*[FLOAT] 연월차수당 - 총지급액   */ ');
          Sql.Add('           PY_GATAX         tys_PY_GATAX      /*[FLOAT] 급여갑근세              */ ');
          Sql.Add('           PY_TAX_D         tys_PY_TAX_D      /*[FLOAT] 급여세액공제            */ ');
          Sql.Add('           PY_FUND_MN       tys_PY_FUND_MN    /*[FLOAT] 급여기금출연금          */ ');
          Sql.Add('           PY_GATAX_C       tys_PY_GATAX_C    /*[FLOAT] 갑근세징수액            */ ');
          Sql.Add('           PY_RES_TAX       tys_PY_RES_TAX    /*[FLOAT] 급여주민세              */ ');
          Sql.Add('           BNS_GATAX        tys_BNS_GATAX     /*[FLOAT] 상여갑근세              */ ');
          Sql.Add('           BNS_TAX_D        tys_BNS_TAX_D     /*[FLOAT] 상여세액공제            */ ');
          Sql.Add('           BNS_FUND_MN      tys_BNS_FUND_MN   /*[FLOAT] 상여기금출연            */ ');
          Sql.Add('           BNS_GATAX_C      tys_BNS_GATAX_C   /*[FLOAT] 상여갑근세징수          */ ');
          Sql.Add('           BNS_RES_TAX      tys_BNS_RES_TAX   /*[FLOAT] 상여주민세              */ ');
          Sql.Add('           JAEH_SVG         tys_JAEH_SVG      /*[FLOAT] 재형저축                */ ');
          Sql.Add('           WKER_SVG         tys_WKER_SVG      /*[FLOAT] 근로자장기저축          */ ');
          Sql.Add('           RURAL_TAX        tys_RURAL_TAX     /*[FLOAT] 농어촌특별세            */ ');
          Sql.Add('           EXEMPT           tys_EXEMPT        /*[FLOAT] 비과세                  */ ');
          Sql.Add('           TEACH_MN         tys_TEACH_MN      /*[FLOAT] 교원공제금              */ ');
          Sql.Add('           TEACH_LND        tys_TEACH_LND     /*[FLOAT] 교원공제대출            */ ');
          Sql.Add('           NPEN_MONY        tys_NPEN_MONY     /*[FLOAT] 국민연금                */ ');
          Sql.Add('           CAREINS_MN       tys_CAREINS_MN    /*[FLOAT] 의료보험료              */ ');
          Sql.Add('           VILBNK_RPY       tys_VILBNK_RPY    /*[FLOAT] 마을금고상환            */ ');
          Sql.Add('           UNFEE_DED        tys_UNFEE_DED     /*[FLOAT] 노조회비                */ ');
          Sql.Add('           DON_DED          tys_DON_DED       /*[FLOAT] 기숙사비                */ ');
          Sql.Add('           LFUND_DED        tys_LFUND_DED     /*[FLOAT] 장기발전기금            */ ');
          Sql.Add('           ASCN_DED         tys_ASCN_DED      /*[FLOAT] 간호협회비              */ ');
          Sql.Add('           HAMSU_DED        tys_HAMSU_DED     /*[FLOAT] 함수회비                */ ');
          Sql.Add('           PARKI_DED        tys_PARKI_DED     /*[FLOAT] 주차요금                */ ');
          Sql.Add('           BNKLN_DED        tys_BNKLN_DED     /*[FLOAT] 은행대출상환            */ ');
          Sql.Add('           DONAT_MONY       tys_DONAT_MONY    /*[FLOAT] 기부금                  */ ');
          Sql.Add('           OTH_TENNIS       tys_OTH_TENNIS    /*[FLOAT] 기타테니스              */ ');
          Sql.Add('           OTH_DR           tys_OTH_DR        /*[FLOAT] 기타의국                */ ');
          Sql.Add('           OTH_INLAB        tys_OTH_INLAB     /*[FLOAT] 기타내과임상            */ ');
          Sql.Add('           OTH_D_MN1        tys_OTH_D_MN1     /*[FLOAT] 기타공제금액1           */ ');
          Sql.Add('           OTH_D_MN2        tys_OTH_D_MN2     /*[FLOAT] 기타공제금액2           */ ');
          Sql.Add('           DEPOSIT          tys_DEPOSIT       /*[FLOAT] 정산예치금              */ ');
          Sql.Add('           BOOK_MAGA        tys_BOOK_MAGA     /*[FLOAT] 도서잡지대              */ ');
          Sql.Add('           EMP_INS          tys_EMP_INS       /*[FLOAT] 고용보험                */ ');
          Sql.Add('           INDI_INS         tys_INDI_INS      /*[FLOAT] 산재보험                */ ');
          Sql.Add('           D_MONY_SUM       tys_D_MONY_SUM    /*[FLOAT] 공제액계                */ ');
          Sql.Add('           PY_T_SUM         tys_PY_T_SUM      /*[FLOAT] 급여총액                */ ');
          Sql.Add('           NETINCOM         tys_NETINCOM      /*[FLOAT] 실수령액                */ ');
          Sql.Add('           CREDIT_FS        tys_CREDIT_FS     /*[FLOAT] 채권가압류              */ ');
          Sql.Add('           ONWTCH_MN        tys_ONWTCH_MN     /*[FLOAT] 당직비                  */ ');
          Sql.Add('           TVAC_BON         tys_TVAC_BON      /*[FLOAT] 명절휴가비              */ ');
          Sql.Add('           RSRCH_ALW        tys_RSRCH_ALW     /*[FLOAT] 연구보조비              */ ');
          Sql.Add('           NT_TEACH_S       tys_NT_TEACH_S    /*[FLOAT] 국고교원보조            */ ');
          Sql.Add('           FX_EDU_S         tys_FX_EDU_S      /*[FLOAT] 정액교육지원비          */ ');
          Sql.Add('           TEXT_RSRCH       tys_TEXT_RSRCH    /*[FLOAT] 교재연구비              */ ');
          Sql.Add('           PROF_RSRCH       tys_PROF_RSRCH    /*[FLOAT] 교수직연구비            */ ');
          Sql.Add('           PROF_DENBN       tys_PROF_DENBN    /*[FLOAT] 교수직치과성과급        */ ');
          Sql.Add('           TVAC_WKALW       tys_TVAC_WKALW    /*[FLOAT] 명절근무수당            */ ');
          Sql.Add('           SP_C_ALW         tys_SP_C_ALW      /*[FLOAT] 별정직책수당            */ ');
          Sql.Add('           SP_P_ALW         tys_SP_P_ALW      /*[FLOAT] 별정업무보조수당        */ ');
          Sql.Add('           SP_E_ALW         tys_SP_E_ALW      /*[FLOAT] 별정전문직수당          */ ');
          Sql.Add('           NORMAL_SAL       tys_NORMAL_SAL    /*[FLOAT] 통상임금                */ ');
          Sql.Add('  FROM  GBYSALTT                                                                   ');
          Sql.Add('  WHERE  PY_YR  = SUBSTRING(:PAY_DT,1,4)                                           ');
          Sql.Add('    AND  ID  =  :ID_CALC                                                           ');
          Open;
     end;
    Query1.Edit;
    Query1.FieldByName('tys_PY_T_SUM').AsFloat    :=
                        Query1.FieldByName('tys_PYMT_BON').AsFloat      +   ////*본봉           (AMT02)  */
                        Query1.FieldByName('tys_DUTY_ALW').AsFloat      +   ////*직책수당       (AMT03)  */
                        Query1.FieldByName('tys_JOB_ALW').AsFloat       +   ////*직무수당       (AMT04)  */
                        Query1.FieldByName('tys_TRT_ALW').AsFloat       +   ////*진료수당       (AMT05)  */
                        Query1.FieldByName('tys_PRTRT_ALW').AsFloat     +   ////*지정진료수당   (AMT06)  */
                        Query1.FieldByName('tys_TECH_ALW').AsFloat      +   ////*기술수당       (AMT07)  */
                        Query1.FieldByName('tys_MNTR_ALW').AsFloat      +   ////*출납수당       (AMT08)  */
                        Query1.FieldByName('tys_SPEC_ALW').AsFloat      +   ////*별정수당       (AMT09)  */
                        Query1.FieldByName('tys_SP_C_ALW').AsFloat      +   ////*별정(직책    )수당         */
                        Query1.FieldByName('tys_SP_P_ALW').AsFloat      +   ////*별정(업무보조)수당         */
                        Query1.FieldByName('tys_SP_E_ALW').AsFloat      +   ////*별정(전문직  )수당         */
                        Query1.FieldByName('tys_AUDT_ALW').AsFloat      +   ////*감사수당       (AMT10)  */
                        Query1.FieldByName('tys_SEC_ALW').AsFloat       +   ////*비서수당       (AMT11)  */
                        Query1.FieldByName('tys_LDR_ALW').AsFloat       +   ////*반장수당       (AMT12)  */
                        Query1.FieldByName('tys_FXMN_ALW').AsFloat      +   ////*정액수당       (AMT13)  */
                        Query1.FieldByName('tys_LTERM_ALW').AsFloat     +   ////*장기근속수당   (AMT14)  */
                        Query1.FieldByName('tys_LVSPRT_ALW').AsFloat    +   ////*가계보조수당   (AMT15)  */
                        Query1.FieldByName('tys_MEAL_SPRT_M').AsFloat   +   ////*급식보조비     (AMT16)  */
                        Query1.FieldByName('tys_TRAF_SPRT_M').AsFloat   +   ////*교통보조비     (AMT17)  */
                        Query1.FieldByName('tys_FAMLY_ALW').AsFloat     +   ////*가족수당       (AMT18)  */
                        Query1.FieldByName('tys_DNGR_ALW').AsFloat      +   ////*위험수당       (AMT19)  */
                        Query1.FieldByName('tys_DWOO_ALW').AsFloat      +   ////*대우수당                */
                        Query1.FieldByName('tys_OTH1_ALW').AsFloat      +   ////*기타수당1      (AMT20)  */
                        Query1.FieldByName('tys_OTH2_ALW').AsFloat      +   ////*기타수당2      (AMT21)  */
                        Query1.FieldByName('tys_OTH3_ALW').AsFloat      +   ////*기타수당3      (AMT22)  */
                        Query1.FieldByName('tys_OTHER_PY1').AsFloat     +   ////*기타지급1      (AMT23)  */
                        Query1.FieldByName('tys_OTHER_PY2').AsFloat     +   ////*기타지급2      (AMT24)  */
                        Query1.FieldByName('tys_TEEN_FEE').AsFloat      +   ////*중고학자금     (AMT25)  */
                        Query1.FieldByName('tys_UNIV_SPRT').AsFloat     +   ////*대학학비보조   (AMT26)  */
                        Query1.FieldByName('tys_PRMT_ALW').AsFloat      +   ////*업무보조비     (AMT27)  */
                        Query1.FieldByName('tys_HOLI_ALW').AsFloat      +   ////*휴일근무수당   (AMT28)  */
                        Query1.FieldByName('tys_OT_ALW').AsFloat        +   ////*시간외수당     (AMT29)  */
                        Query1.FieldByName('tys_NGT_ALW').AsFloat       +   ////*야간근무수당   (AMT30)  */
                        Query1.FieldByName('tys_NNGT_ALW').AsFloat      +   ////*통상야근수당   (AMT31)  */
                        Query1.FieldByName('tys_PTM_PTMPY').AsFloat     +   ////*시간제시간급   (AMT32)  */
                        Query1.FieldByName('tys_PTM_OTPY').AsFloat      +   ////*시간제ＯＴ수당 (AMT33)  */
                        Query1.FieldByName('tys_BNS').AsFloat           +   ////*상여금         (AMT34)  */
                        Query1.FieldByName('tys_SPC_BNS').AsFloat       +   ////*특별상여금     (AMT35)  */
                        Query1.FieldByName('tys_PTRAIN_MN').AsFloat     +   ////*체력단련비     (AMT36)  */
                        Query1.FieldByName('tys_ATT_ALW').AsFloat       +   ////*정근수당       (AMT37)  */
                        Query1.FieldByName('tys_INCNTIV').AsFloat       +   ////*성과급         (AMT38)  */
                        Query1.FieldByName('tys_NOREST_ALW').AsFloat    +   ////*연월차수당     (AMT39)  */
                        Query1.FieldByName('tys_ONWTCH_MN').AsFloat     +   ////*당직비         (AMT80)  */
                        Query1.FieldByName('tys_TVAC_BON').AsFloat      +   ////*명절휴가비     (AMT81)  */
                        Query1.FieldByName('tys_RSRCH_ALW').AsFloat     +   ////*연구보조비     (AMT82)  */
                        Query1.FieldByName('tys_NT_TEACH_S').AsFloat    +   ////*국고교원보조   (AMT83)  */
                        Query1.FieldByName('tys_FX_EDU_S').AsFloat      +   ////*정액교육지원비 (AMT84)  */
                        Query1.FieldByName('tys_TEXT_RSRCH').AsFloat    +   ////*교재연구비     (AMT85)  */
                        Query1.FieldByName('tys_PROF_RSRCH').AsFloat    +   ////*교수직연구비 (AMT-7)  */
                        Query1.FieldByName('tys_PROF_DENBN').AsFloat    +   ////*교수직치과성과급 (AMT13)*/
                        Query1.FieldByName('tys_TVAC_WKALW').AsFloat    ;   ////*명절근무수당 (AMT32)  */


    ////* 공제충액과 실수령액을 구한다. */
    ////*-- 공제총액 구하기 --*/
    Query1.FieldByName('tys_D_MONY_SUM').AsFloat := ( Query1.FieldByName('tys_PY_FUND_MN').AsFloat +      ////*급여기금출연금*/
                       Query1.FieldByName('tys_PY_GATAX_C').AsFloat +      ////*갑근세징수액  */
                       Query1.FieldByName('tys_PY_RES_TAX').AsFloat +      ////*급여주민세    */
                       Query1.FieldByName('tys_BNS_FUND_MN').AsFloat+      ////*상여기금출연*/
                       Query1.FieldByName('tys_BNS_GATAX_C').AsFloat+      ////*상여갑근세징수*/
                       Query1.FieldByName('tys_BNS_RES_TAX').AsFloat+      ////*상여주민세*/
                       Query1.FieldByName('tys_JAEH_SVG').AsFloat   +      ////*재형저축*/
                       Query1.FieldByName('tys_WKER_SVG').AsFloat   +      ////*근로자장기저축*/
                       Query1.FieldByName('tys_RURAL_TAX').AsFloat  +      ////*농어촌특별세*/
                       Query1.FieldByName('tys_EXEMPT').AsFloat     +      ////*비과세*/
                       Query1.FieldByName('tys_TEACH_MN').AsFloat   +      ////*교원공제금*/
                       Query1.FieldByName('tys_TEACH_LND').AsFloat  +      ////*교원공제대출*/
                       Query1.FieldByName('tys_NPEN_MONY').AsFloat  +      ////*국민연금*/
                       Query1.FieldByName('tys_CAREINS_MN').AsFloat +      ////*의료보험료*/
                       Query1.FieldByName('tys_VILBNK_RPY').AsFloat +      ////*마을금고상환*/
                       Query1.FieldByName('tys_UNFEE_DED').AsFloat  +      ////*노조회비*/
                       Query1.FieldByName('tys_DON_DED').AsFloat    +      ////*기숙사비*/
                       Query1.FieldByName('tys_LFUND_DED').AsFloat  +      ////*장기발전기금*/
                       Query1.FieldByName('tys_ASCN_DED').AsFloat   +      ////*간호협회비*/
                       Query1.FieldByName('tys_HAMSU_DED').AsFloat  +      ////*함수회비*/
                       Query1.FieldByName('tys_PARKI_DED').AsFloat  +      ////*주차요금*/
                       Query1.FieldByName('tys_BNKLN_DED').AsFloat  +      ////*은행대출상환*/
                       Query1.FieldByName('tys_DONAT_MONY').AsFloat +      ////*기부금*/
                       Query1.FieldByName('tys_OTH_TENNIS').AsFloat +      ////*기타테니스*/
                       Query1.FieldByName('tys_OTH_DR').AsFloat     +      ////*기타의국*/
                       Query1.FieldByName('tys_OTH_INLAB').AsFloat  +      ////*기타내과임상*/
                       Query1.FieldByName('tys_OTH_D_MN1').AsFloat  +      ////*기타공제금액1*/
                       Query1.FieldByName('tys_OTH_D_MN2').AsFloat  +      ////*기타공제금액2*/
                       Query1.FieldByName('tys_DEPOSIT').AsFloat    +      ////*정산예치금*/
                       Query1.FieldByName('tys_BOOK_MAGA').AsFloat  +      ////*도서잡지대*/
                       Query1.FieldByName('tys_EMP_INS').AsFloat    +      ////*고용보험*/
                       Query1.FieldByName('tys_INDI_INS').AsFloat   ) ;      ////*산재보험*/

    Query1.FieldByName('tys_NETINCOM').AsFloat := ( Query1.FieldByName('tys_PY_T_SUM').AsFloat - Query1.FieldByName('tys_D_MONY_SUM').AsFloat ) ;
    Query1.Post;

    with Query2 do
    begin
          Try
               Sql.Clear;
               Sql.Add(' UPDATE GBYSALTT  SET ');
               Sql.Add('        PYMT_BON        =  ' + Query1.FieldByName('tys_PYMT_BON').AsString + '   , ');
               Sql.Add('        DUTY_ALW        =  ' + Query1.FieldByName('tys_DUTY_ALW').AsString + '   , ');
               Sql.Add('        JOB_ALW         =  ' + Query1.FieldByName('tys_JOB_ALW').AsString + '    , ');
               Sql.Add('        TRT_ALW         =  ' + Query1.FieldByName('tys_TRT_ALW').AsString + '    , ');
               Sql.Add('        PRTRT_ALW       =  ' + Query1.FieldByName('tys_PRTRT_ALW').AsString + '  , ');
               Sql.Add('        TECH_ALW        =  ' + Query1.FieldByName('tys_TECH_ALW').AsString + '   , ');
               Sql.Add('        MNTR_ALW        =  ' + Query1.FieldByName('tys_MNTR_ALW').AsString + '   , ');
               Sql.Add('        SPEC_ALW        =  ' + Query1.FieldByName('tys_SPEC_ALW').AsString + '   , ');
               Sql.Add('        AUDT_ALW        =  ' + Query1.FieldByName('tys_AUDT_ALW').AsString + '   , ');
               Sql.Add('        SEC_ALW         =  ' + Query1.FieldByName('tys_SEC_ALW').AsString + '    , ');
               Sql.Add('        LDR_ALW         =  ' + Query1.FieldByName('tys_LDR_ALW').AsString + '    , ');
               Sql.Add('        FXMN_ALW        =  ' + Query1.FieldByName('tys_FXMN_ALW').AsString + '   , ');
               Sql.Add('        LTERM_ALW       =  ' + Query1.FieldByName('tys_LTERM_ALW').AsString + '  , ');
               Sql.Add('        LVSPRT_ALW      =  ' + Query1.FieldByName('tys_LVSPRT_ALW').AsString + ' , ');
               Sql.Add('        MEAL_SPRT_M     =  ' + Query1.FieldByName('tys_MEAL_SPRT_M').AsString + ', ');
               Sql.Add('        TRAF_SPRT_M     =  ' + Query1.FieldByName('tys_TRAF_SPRT_M').AsString + ', ');
               Sql.Add('        FAMLY_ALW       =  ' + Query1.FieldByName('tys_FAMLY_ALW').AsString + '  , ');
               Sql.Add('        DNGR_ALW        =  ' + Query1.FieldByName('tys_DNGR_ALW').AsString + '   , ');
               Sql.Add('        DWOO_ALW        =  ' + Query1.FieldByName('tys_DWOO_ALW').AsString + '   , ');
               Sql.Add('        OTH1_ALW        =  ' + Query1.FieldByName('tys_OTH1_ALW').AsString + '   , ');
               Sql.Add('        OTH2_ALW        =  ' + Query1.FieldByName('tys_OTH2_ALW').AsString + '   , ');
               Sql.Add('        OTH3_ALW        =  ' + Query1.FieldByName('tys_OTH3_ALW').AsString + '   , ');
               Sql.Add('        OTHER_PY1       =  ' + Query1.FieldByName('tys_OTHER_PY1').AsString + '  , ');
               Sql.Add('        OTHER_PY2       =  ' + Query1.FieldByName('tys_OTHER_PY2').AsString + '  , ');
               Sql.Add('        TEEN_FEE        =  ' + Query1.FieldByName('tys_TEEN_FEE').AsString + '   , ');
               Sql.Add('        UNIV_SPRT       =  ' + Query1.FieldByName('tys_UNIV_SPRT').AsString + '  , ');
               Sql.Add('        PRMT_ALW        =  ' + Query1.FieldByName('tys_PRMT_ALW').AsString + '   , ');
               Sql.Add('        HOLI_ALW        =  ' + Query1.FieldByName('tys_HOLI_ALW').AsString + '   , ');
               Sql.Add('        OT_ALW          =  ' + Query1.FieldByName('tys_OT_ALW').AsString + '     , ');
               Sql.Add('        NGT_ALW         =  ' + Query1.FieldByName('tys_NGT_ALW').AsString + '    , ');
               Sql.Add('        NNGT_ALW        =  ' + Query1.FieldByName('tys_NNGT_ALW').AsString + '   , ');
               Sql.Add('        PTM_PTMPY       =  ' + Query1.FieldByName('tys_PTM_PTMPY').AsString + '  , ');
               Sql.Add('        PTM_OTPY        =  ' + Query1.FieldByName('tys_PTM_OTPY').AsString + '   , ');
               Sql.Add('        BNS             =  ' + Query1.FieldByName('tys_BNS').AsString + '        , ');
               Sql.Add('        SPC_BNS         =  ' + Query1.FieldByName('tys_SPC_BNS').AsString + '    , ');
               Sql.Add('        PTRAIN_MN       =  ' + Query1.FieldByName('tys_PTRAIN_MN').AsString + '  , ');
               Sql.Add('        ATT_ALW         =  ' + Query1.FieldByName('tys_ATT_ALW').AsString + '    , ');
               Sql.Add('        INCNTIV         =  ' + Query1.FieldByName('tys_INCNTIV').AsString + '    , ');
               Sql.Add('        NOREST_ALW      =  ' + Query1.FieldByName('tys_NOREST_ALW').AsString + ' , ');
               Sql.Add('        PY_GATAX        =  ' + Query1.FieldByName('tys_PY_GATAX').AsString + '   , ');
               Sql.Add('        PY_TAX_D        =  ' + Query1.FieldByName('tys_PY_TAX_D').AsString + '   , ');
               Sql.Add('        PY_FUND_MN      =  ' + Query1.FieldByName('tys_PY_FUND_MN').AsString + ' , ');
               Sql.Add('        PY_GATAX_C      =  ' + Query1.FieldByName('tys_PY_GATAX_C').AsString + ' , ');
               Sql.Add('        PY_RES_TAX      =  ' + Query1.FieldByName('tys_PY_RES_TAX').AsString + ' , ');
               Sql.Add('        BNS_GATAX       =  ' + Query1.FieldByName('tys_BNS_GATAX').AsString + '  , ');
               Sql.Add('        BNS_TAX_D       =  ' + Query1.FieldByName('tys_BNS_TAX_D').AsString + '  , ');
               Sql.Add('        BNS_FUND_MN     =  ' + Query1.FieldByName('tys_BNS_FUND_MN').AsString + ', ');
               Sql.Add('        BNS_GATAX_C     =  ' + Query1.FieldByName('tys_BNS_GATAX_C').AsString + ', ');
               Sql.Add('        BNS_RES_TAX     =  ' + Query1.FieldByName('tys_BNS_RES_TAX').AsString + ', ');
               Sql.Add('        JAEH_SVG        =  ' + Query1.FieldByName('tys_JAEH_SVG').AsString + '   , ');
               Sql.Add('        WKER_SVG        =  ' + Query1.FieldByName('tys_WKER_SVG').AsString + '   , ');
               Sql.Add('        RURAL_TAX       =  ' + Query1.FieldByName('tys_RURAL_TAX').AsString + '  , ');
               Sql.Add('        EXEMPT          =  ' + Query1.FieldByName('tys_EXEMPT').AsString + '     , ');
               Sql.Add('        TEACH_MN        =  ' + Query1.FieldByName('tys_TEACH_MN').AsString + '   , ');
               Sql.Add('        TEACH_LND       =  ' + Query1.FieldByName('tys_TEACH_LND').AsString + '  , ');
               Sql.Add('        NPEN_MONY       =  ' + Query1.FieldByName('tys_NPEN_MONY').AsString + '  , ');
               Sql.Add('        CAREINS_MN      =  ' + Query1.FieldByName('tys_CAREINS_MN').AsString + ' , ');
               Sql.Add('        VILBNK_RPY      =  ' + Query1.FieldByName('tys_VILBNK_RPY').AsString + ' , ');
               Sql.Add('        UNFEE_DED       =  ' + Query1.FieldByName('tys_UNFEE_DED').AsString + '  , ');
               Sql.Add('        DON_DED         =  ' + Query1.FieldByName('tys_DON_DED').AsString + '    , ');
               Sql.Add('        LFUND_DED       =  ' + Query1.FieldByName('tys_LFUND_DED').AsString + '  , ');
               Sql.Add('        ASCN_DED        =  ' + Query1.FieldByName('tys_ASCN_DED').AsString + '   , ');
               Sql.Add('        HAMSU_DED       =  ' + Query1.FieldByName('tys_HAMSU_DED').AsString + '  , ');
               Sql.Add('        PARKI_DED       =  ' + Query1.FieldByName('tys_PARKI_DED').AsString + '  , ');
               Sql.Add('        BNKLN_DED       =  ' + Query1.FieldByName('tys_BNKLN_DED').AsString + '  , ');
               Sql.Add('        DONAT_MONY      =  ' + Query1.FieldByName('tys_DONAT_MONY').AsString + ' , ');
               Sql.Add('        OTH_TENNIS      =  ' + Query1.FieldByName('tys_OTH_TENNIS').AsString + ' , ');
               Sql.Add('        OTH_DR          =  ' + Query1.FieldByName('tys_OTH_DR').AsString + '     , ');
               Sql.Add('        OTH_INLAB       =  ' + Query1.FieldByName('tys_OTH_INLAB').AsString + '  , ');
               Sql.Add('        OTH_D_MN1       =  ' + Query1.FieldByName('tys_OTH_D_MN1').AsString + '  , ');
               Sql.Add('        OTH_D_MN2       =  ' + Query1.FieldByName('tys_OTH_D_MN2').AsString + '  , ');
               Sql.Add('        DEPOSIT         =  ' + Query1.FieldByName('tys_DEPOSIT').AsString + '    , ');
               Sql.Add('        BOOK_MAGA       =  ' + Query1.FieldByName('tys_BOOK_MAGA').AsString + '  , ');
               Sql.Add('        EMP_INS         =  ' + Query1.FieldByName('tys_EMP_INS').AsString + '    , ');
               Sql.Add('        INDI_INS        =  ' + Query1.FieldByName('tys_INDI_INS').AsString + '   , ');
               Sql.Add('        D_MONY_SUM      =  ' + Query1.FieldByName('tys_D_MONY_SUM').AsString + ' , ');
               Sql.Add('        PY_T_SUM        =  ' + Query1.FieldByName('tys_PY_T_SUM').AsString + '   , ');
               Sql.Add('        NETINCOM        =  ' + Query1.FieldByName('tys_NETINCOM').AsString + '   , ');
               Sql.Add('        CREDIT_FS       =  ' + Query1.FieldByName('tys_CREDIT_FS').AsString + '  , ');
               Sql.Add('        ONWTCH_MN       =  ' + Query1.FieldByName('tys_ONWTCH_MN').AsString + '  , ');
               Sql.Add('        TVAC_BON        =  ' + Query1.FieldByName('tys_TVAC_BON').AsString + '   , ');
               Sql.Add('        RSRCH_ALW       =  ' + Query1.FieldByName('tys_RSRCH_ALW').AsString + '  , ');
               Sql.Add('        NT_TEACH_S      =  ' + Query1.FieldByName('tys_NT_TEACH_S').AsString + ' , ');
               Sql.Add('        FX_EDU_S        =  ' + Query1.FieldByName('tys_FX_EDU_S').AsString + '   , ');
               Sql.Add('        TEXT_RSRCH      =  ' + Query1.FieldByName('tys_TEXT_RSRCH').AsString + ' , ');
               Sql.Add('        PROF_RSRCH      =  ' + Query1.FieldByName('tys_PROF_RSRCH').AsString + ' , ');
               Sql.Add('        PROF_DENBN      =  ' + Query1.FieldByName('tys_PROF_DENBN').AsString + ' , ');
               Sql.Add('        TVAC_WKALW      =  ' + Query1.FieldByName('tys_TVAC_WKALW').AsString + ' , ');
               Sql.Add('        SP_C_ALW        =  ' + Query1.FieldByName('tys_SP_C_ALW').AsString + '   , ');
               Sql.Add('        SP_P_ALW        =  ' + Query1.FieldByName('tys_SP_P_ALW').AsString + '   , ');
               Sql.Add('        SP_E_ALW        =  ' + Query1.FieldByName('tys_SP_E_ALW').AsString + '   , ');
               Sql.Add('        NORMAL_SAL      =  ' + Query1.FieldByName('tys_NORMAL_SAL').AsString + '   ');
               Sql.Add(' WHERE PY_YR  =  SUBSTRING(' + '''' + Trim(PAY_DT) + ''',1,4) ');
               Sql.Add('   AND ID     =  ' + '''' + Trim(ID_CALC) + '''  ');
               ExecSql;
               Result := 1;
          Except
               on E: Exception  do
               begin
                    Result := -1;
               end;
          end;
    end;
end;


end.
 