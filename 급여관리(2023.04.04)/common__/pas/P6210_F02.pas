(*///*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 퇴직                                                 |
|   3. PROGRAM    명  : 개인별 예상 퇴직금                                   |
|   4. PROGRAM    ID  : gbr_p_02.pc                                          |
|   5. 작   성    일  : 1999.11.07              작 성 자 : 김대현            |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbr_p_02.def                              |
*****************************************************************************/*)
unit P6210_F02;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;

var
     tem_RET_MONY        : double;    ///*  퇴직금                          */
     tem_RET_ALW         : double;    ///*  퇴직수당                        */
     tem_HRET_ALW        : double;    ///*  명예퇴직수당                    */
     tem_AVR_SALARY      : double;    ///*  평균임금                        */
     tem_GATAX           : double;    ///*  갑근세                          */
     tem_RES_TAX         : double;    ///*  주민세                          */
     tem_ACCU_MON        : integer;   ///*  누적월수                        */
     tem_ACCU_YR         : integer;   ///*  누적년수                        */
     tem_RETMN_APP       : double;    ///*  퇴직금적용율                    */
     tem_RPT_MON_MONY    : double;    ///*  잔여개월분 금액                 */

     tem_IN_HOSPI_YM     : String;    ///*  입사년월  YYYYMM                */
     tem_IN_HOSPI_YY     : String;    ///*  입사년      YYYY                */
     tem_IN_HOSPI_MM     : String;    ///*  입사월        MM                */
     tem_IN_HOSPI_DD     : String;    ///*  입사일        DD                */

     tem_MID_RET_DT      : String;    ///*  중간정산일자                    */

     tem_SSN_YY          : String;    ///*  주민등록번호 - 년               */
     tem_SSN_MM          : String;    ///*  주민등록번호 - 월               */
     tem_SSN_DD          : String;    ///*  주민등록번호 - 일               */

     tem_str             : String;    ///*  임시문자 변수                   */

     WOK_YEAR            : integer;   ///*  누적년수 변수                   */
     WOK_ACYEAR          : integer;    ///*  누적월수 / 12 변수              */
     WOK_ACYEAR_TMP      : integer;    ///*  누적월수 임시 변수              */
     WOK_MON             : integer;   ///*  누적월수 변수                   */
     WOK_RATE            : Double;    ///*  임시요율 변수                   */

     WOK1_ACYEAR         : integer;   ///*  누적년수 변수                   */
     WOK1_AMONTH         : integer;   ///*  누적월수 변수                   */
     WOK1_CTRATE         : Double;    ///*  퇴직요율 변수                   */
     WOK1_ETIPAY         : Double;    ///*  퇴직금   변수                   */
     WOK1_TJSUDN         : Double;    ///*  퇴직수당 변수                   */

     WOK2_ACYEAR         : integer;   ///*  누적년수 변수                   */
     WOK2_AMONTH         : integer;   ///*  누적월수 변수                   */
     WOK2_CTRATE         : Double;    ///*  퇴직요율 변수                   */
     WOK2_ETIPAY         : Double;    ///*  퇴직금   변수                   */
     WOK2_TJSUDN         : Double;    ///*  퇴직수당 변수                   */

     WOK_TERM            : integer;   ///*  근무기간 변수                   */

     WK_EVGPAY           : Double;    ///*  급여 합계 변수                  */
     WK_COMP             : Double;    ///*  상여 합계 변수                  */

     WK_COM1             : Double;    ///*  temp                            */

     WK_ENTYMD           : integer;    ///*  입사일자 변수                   */
     WK_ENTYM            : integer;    ///*  입사년월 변수                   */
     WK_ENTYY            : integer;   ///*  입사년도 변수                   */
     WK_ENTMM            : integer;   ///*  입사월   변수                   */
     WK_ENTDD            : integer;   ///*  입사일   변수                   */

     WK_RTMYMD           : integer;    ///*  퇴직일자 변수                   */
     WK_RTMYM            : integer;    ///*  퇴직년월 변수                   */
     WK_RTMYY            : integer;   ///*  퇴직년도 변수                   */
     WK_RTMMM            : integer;   ///*  퇴직월   변수                   */
     WK_RTMDD            : integer;   ///*  퇴직일   변수                   */

     WK_FAVPAY           : Double;    ///*  명예퇴직수당 변수               */
     WK_TOTPAY           : Double;    ///*  기본급여     변수               */
     WK_COM11            : Double;    ///*  temp                            */

     WK_SNGYY            : integer;   ///*  주민등록 - YY                   */
     WK_SNGMM            : integer;   ///*  주민등록 - MM                   */
     WK_SNGDD            : integer;   ///*  주민등록 - DD                   */

     WK_ENDYY            : integer;   ///*  정년일   - YY                   */
     WK_ENDMM            : integer;   ///*  정년일   - MM                   */
     WK_ENDDD            : integer;   ///*  정년일   - DD                   */

     WK_JANYY            : integer;   ///*  잔여년수                        */
     WK_JANMM            : integer;   ///*  잔여월수                        */
     WK_JMONSU           : integer;   ///*  잔여월수                        */
     
     arrAlw2 : array[0..3] of double = (0,0,0,0);
     arrAlw  : array[0..3] of double = (0,0,0,0);

     m_Pay_date,m_id,m_work_id : string;
     m_Row_Cnt : integer;
     m_Item_List : TStringList;
     m_memo   : TMemo;
     DD : array[0..12] of integer
         = (0,31,28,31,30,31,30,31,31,30,31,30,31);
     Procedure P6210_CALC02_PROCEDURE( I_ADMT_DATE  : String ;  {일자}
                                       I_ROW_CNT    : Integer ;  {수정자}
                                       I_WORK_ID    : String ;
                                       I_ITEM_LIST  : TStringList ; {처리할 개인번호 배열}
                                       I_MEMO       : TMemo); {처리할 개인번호 배열}
     Function  Function_Get_WorkID_Count( ID_CALC,ADJMT_DT : String ) : integer;
     Procedure Procedure_Calc01_Ret( ID_CALC,ADJMT_DT : String);
     Procedure Procedure_Get_In_Ret;
     Procedure Procedure_Calc_Ret_1(ID_CALC,ADJMT_DT : String);
     Procedure Procedure_Calc_Bora_Ret(ID_CALC,ADJMT_DT : String);
     Procedure Procedure_Calc_Other(ID_CALC,ADJMT_DT : String);
     Procedure Procedure_Update_Ret(ID_CALC,ADJMT_DT : String);
     procedure Procedure_Calc_Minus_Ret;
     Procedure Procedure_Calc_Tax;
     Procedure Procedure_Get_Days;

implementation

uses GBDMT, mutils;

Procedure P6210_CALC02_PROCEDURE( I_ADMT_DATE  : String ;  {일자}
                                  I_ROW_CNT    : Integer ;
                                  I_WORK_ID    : String ;  {수정자}
                                  I_ITEM_LIST  : TStringList ;
                                  I_MEMO       : TMemo); {처리할 개인번호 배열}
var  i : Integer;
begin
     m_Pay_date := I_ADMT_DATE; m_work_id := I_WORK_ID; m_Row_Cnt := I_ROW_CNT;
     m_Item_List := I_ITEM_LIST;
     m_memo := I_MEMO;

     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType :=  ltBatchOptimistic;
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType :=  ltBatchOptimistic;
     Query4 := TADOQuery.Create(Application);
     Query4.Connection := GBDMS.ADOConnection1;
     Query4.LockType :=  ltBatchOptimistic;
     if m_Row_Cnt > 0 then
     begin
          for i := 0 to  m_Item_List.Count - 1 do
          begin
               Procedure_Calc01_Ret(m_Item_List.Strings[i],m_Pay_date);
          end;
     end
     else
     begin
          Procedure_Calc01_Ret('',m_Pay_date);
     end;

     Query2.Close;
     Query2.Free;
     Query3.Close;
     Query3.Free;
     Query4.Close;
     Query4.Free;
end;

///*----------------------------------------------------------------------------*
// *    임상교수    근무일수 Check - 해당월의 일수 구하기                       *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Get_Days;
begin
    //int dd[] = {0, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};

    if ( (WK_ENTYY mod 4 = 0) and ((WK_ENTYY mod 100 <> 0) or (WK_ENTYY mod 400 = 0)) ) then
        dd[2] := 29;

    WOK_TERM := WOK_TERM + dd[WK_ENTMM];
end;

///*----------------------------------------------------------------------------*
// *    퇴직처리 대상자 수를 구한다.                                            *
// *----------------------------------------------------------------------------*/
Function   Function_Get_WorkID_Count( ID_CALC,ADJMT_DT : String ) : integer;
var
    i_tmp  : Integer;
begin
     with  Query3 do
     begin
          Sql.Clear;
          //Sql.Add(' SELECT COUNT(ID) CONT FROM GBRETIRT ');
          // 중간정산 테이블을 확인해야지..왜 정규정산을 확인하지..
          Sql.Add(' SELECT COUNT(ID) CONT FROM GBRETMIT ');
          Sql.Add(' WHERE 1   =   1   ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('   AND ID = ISNULL(' + '''' + Trim(ID_CALC) + ''',ID)');
          Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
          m_memo.Text := '';
          m_memo.Text := Sql.Text;
          Open;
     end;
     i_tmp := Query3.FieldByName('CONT').AsInteger;
     Result := i_tmp;
end;

///*----------------------------------------------------------------------------*
// *    퇴직금계산                                                              *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc01_Ret( ID_CALC,ADJMT_DT : String);
var
    i_sum : double ;
    fail_cnt : Integer;
begin
     ///* 퇴직금 계산 인원수 or 개인 존재 여부 */
     i_sum := Function_Get_WorkID_Count(ID_CALC,ADJMT_DT);

     ////////
     if  ( i_sum = 0 )  then exit;  /////*  퇴직금계산 대상자가 없다면  */

     with  Query2 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT ID                     ,     /*P 개인번호 */          ');
          Sql.Add('          MID_RET_DT             ,     /*  중간퇴직일자      */ ');
          Sql.Add('          SUBSTRING(MID_RET_DT,1,6) MID_RET_YM,/*  중간퇴직년월  YYYYMM*/  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,1,4) MID_RET_YY,/*  중간퇴직년    YYYY  */  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,5,2) MID_RET_MM,/*  중간퇴직월    MM    */  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,7,2) MID_RET_DD,/*  중간퇴직일    DD    */  ');
          Sql.Add('          ADJMT_DT               ,     /*  작업일자                    */  ');
          Sql.Add('          JOBTYPE_CD             ,     /*  직종코드                    */  ');
          Sql.Add('          NM                     ,     /*  성명                */     ');
          Sql.Add('          SSN                    ,     /*  주민등록번호        */     ');
          Sql.Add('          JOBTYPE1_CD            ,     /*  직종구분            */     ');
          Sql.Add('          POSRK_CD               ,     /*  직급코드            */     ');
          Sql.Add('          COST_UNT_CD            ,     /*  책임회계단위코드    */     ');
          Sql.Add('          CU_DUTY_CD             ,     /*  현재직책코드        */     ');
          Sql.Add('          PYSTEP                 ,     /*  호봉                */     ');
          Sql.Add('          IN_HOSPI_DT            ,     /*  입사일자            */     ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,6) IN_HOSPI_YM,/*  입사년월  YYYYMM  */ ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,4) IN_HOSPI_YY,/*  입사년    YYYY    */ ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,5,2) IN_HOSPI_MM,/*  입사월    MM      */ ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,7,2) IN_HOSPI_DD,/*  입사일    DD      */ ');
          Sql.Add('          TELEPHONE              ,     /*  연락처                 */  ');
          Sql.Add('          ADDR                   ,     /*  주소                   */  ');
          Sql.Add('          RET_RSN                ,     /*  퇴직사유               */  ');
          Sql.Add('          T_WK_DAYS              ,     /*  총근무일수             */  ');
          Sql.Add('          RET_ALW                ,     /*  퇴직수당               */  ');
          Sql.Add('          RET_INCM_D             ,     /*  퇴직소득공제           */  ');
          Sql.Add('          RET_INCM_T             ,     /*  퇴직소득과세표준       */  ');
          Sql.Add('          AVR_TAXST              ,     /*  연평균과세표준         */  ');
          Sql.Add('          EXP_WORKAT             ,     /*  연평균과산출세액       */  ');
          Sql.Add('          COMPUT_TAX             ,     /*  산출세액               */  ');
          Sql.Add('          TAXD                   ,     /*  세액공제               */  ');
          Sql.Add('          GATAX                  ,     /*  갑근세                 */  ');
          Sql.Add('          RES_TAX                ,     /*  주민세                 */  ');
          Sql.Add('          DB_MON_CNT             ,     /*  감액월수               */  ');
          Sql.Add('          PA_MON_CNT             ,     /*  파견월수               */  ');
          Sql.Add('          ACCU_MON               ,     /*  누적월수               */  ');
          Sql.Add('          ACCU_YR                ,     /*  누적년수               */  ');
          Sql.Add('          RETMN_APP              ,     /*  퇴직금적용율           */  ');
          Sql.Add('          RINSU_MONY             ,     /*  단체퇴직보험금         */  ');
          Sql.Add('          YMVAC                  ,     /*  년월차                 */  ');
          Sql.Add('          AVR_SALARY             ,     /*  평균임금               */  ');
          Sql.Add('          RET_MONY               ,     /*  퇴직금                 */  ');
          Sql.Add('          B_OTH_PY               ,     /*  상여금별도지급         */  ');
          Sql.Add('          HOLI_PY                ,     /*  휴일별도지급           */  ');
          Sql.Add('          OT_PY                  ,     /*  시간외별도지급         */  ');
          Sql.Add('          NGT_PY                 ,     /*  야간별도지급           */  ');
          Sql.Add('          NPEN_BON               ,     /*  퇴직전환금본인부담     */  ');
          Sql.Add('          NPEN_PA                ,     /*  퇴직전환금파견부담     */  ');
          Sql.Add('          MEAL_SPRT_RET          ,     /*  급식비 환입            */  ');
          Sql.Add('          TRAF_SPRT_RET          ,     /*  교통비 환입            */  ');
          Sql.Add('          NOREST_RET             ,     /*  월차수당               */  ');
          Sql.Add('          CAREINS_MN             ,     /*  의료보험료             */  ');
          Sql.Add('          PY_RET                 ,     /*  급여환입               */  ');
          Sql.Add('          TAX_RET                ,     /*  세액공제(환입)         */  ');
          Sql.Add('          CREDIT_ATTMONY         ,     /*  채권압류금             */  ');
          Sql.Add('          EMP_INS                ,     /*  고용보험료             */  ');
          Sql.Add('          NORMAL_SAL             ,     /*  통상임금               */  ');
          Sql.Add('          REAL_RET_MN            ,     /*  퇴직금실입금액         */  ');
          Sql.Add('          RPT_ACCU_MON           ,     /*  원천징수용 누적월수    */  ');
          Sql.Add('          RPT_ACCU_YR            ,     /*  원천징수용 누적년수    */  ');
          Sql.Add('          RPT_MON_MONY           ,     /*  잔여개월분 금액        */  ');
          Sql.Add('          RPT_MINUS_MONY         ,     /*  감액금액               */  ');
          Sql.Add('          RPT_RET_ALW_APP        ,     /*  퇴직수당 적용율        */  ');
          Sql.Add('          RPT_BORA_RET_MONY      ,     /*  보라매부담 퇴직금      */  ');
          Sql.Add('          RPT_BORA_RET_ALW             /*  보라매부담 퇴직수당    */  ');
          Sql.Add('   FROM  GBRETMIT                                          ');
          //Sql.Add('   FROM  GBRETIRT                                          ');
          Sql.Add('   WHERE  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('     AND  ID       =  ISNULL(' + '''' + Trim(ID_CALC) + ''', ID)  ');
          Sql.Add('   ORDER BY ID  ');
          m_memo.Text := '';
          m_memo.Text := Sql.Text;
          Open;
     end;
     if Query2.RecordCount > 0 then
     begin
          Query2.First;
          while Not Query2.Eof do
          begin
               Query2.Edit;
               /////* 입사일 및 퇴직일 변수 할당 */
               Procedure_Get_In_Ret;
               /////* 임상교수직 외의 직종 퇴직금 계산 */
               Procedure_Calc_Ret_1(Query2.FieldByName('ID').AsString,Query2.FieldByName('ADJMT_DT').AsString);
               /////* 보라매 부담금 계산 */
               Procedure_Calc_Bora_Ret(Query2.FieldByName('ID').AsString,Query2.FieldByName('ADJMT_DT').AsString);

               /////* 세금계산 (원천징수영수증) */
               Procedure_Calc_Tax;

               /////* 기타 금액 계산 */
               Procedure_Calc_Other(Query2.FieldByName('ID').AsString,Query2.FieldByName('ADJMT_DT').AsString);

               Query2.Post;
               /////* 퇴직내역을 Table에 저장 */
               Procedure_Update_Ret(Query2.FieldByName('ID').AsString,Query2.FieldByName('ADJMT_DT').AsString);

               Query2.next;
          end;  /////* end of while- 모든 해당직원의 퇴직금을 계산한다. */
     end;
end;

///*----------------------------------------------------------------------------*
// *    계산된 자료를 퇴직 내역 Table에 저장                                    *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Update_Ret(ID_CALC,ADJMT_DT : String);
begin
     if ( Query2.FieldByName('RET_MONY').AsFloat = 0 ) then exit;
     {
        dce_dbgwrite (DCE_LOG_ERROR,"<퇴직금이 없어서 퇴직내역을 Update하지 않음 >. RET_MONY = %d, ID = %s \n",
                                                                                    trt_RET_MONY,  trt_ID.arr );
        return( FAILURE );
        g_error = TRUE; /*  sql error */
     }

     with Query3 do
     begin
          Sql.Clear;
          //Sql.Add('  UPDATE GBRETIRT SET  ');
          Sql.Add('  UPDATE GBRETMIT SET  ');
          Sql.Add('    MID_RET_DT        =  ' + '''' + Trim(Query2.FieldByName('MID_RET_DT').AsString) + '''        ,     /* 중간정산일자         */  ');
          Sql.Add('    JOBTYPE_CD        =  ' + '''' + Trim(Query2.FieldByName('JOBTYPE_CD').AsString) + '''        ,     /* 직종코드             */  ');
          Sql.Add('    NM                =  ' + '''' + Trim(Query2.FieldByName('NM').AsString) + '''                ,     /* 성명                 */  ');
          Sql.Add('    SSN               =  ' + '''' + Trim(Query2.FieldByName('SSN').AsString) + '''               ,     /* 주민등록번호         */  ');
          Sql.Add('    JOBTYPE1_CD       =  ' + '''' + Trim(Query2.FieldByName('JOBTYPE1_CD').AsString) + '''       ,     /* 직종구분             */  ');
          Sql.Add('    POSRK_CD          =  ' + '''' + Trim(Query2.FieldByName('POSRK_CD').AsString) + '''          ,     /* 직급코드             */  ');
          Sql.Add('    COST_UNT_CD       =  ' + '''' + Trim(Query2.FieldByName('COST_UNT_CD').AsString) + '''       ,     /* 책임회계단위코드     */  ');
          Sql.Add('    CU_DUTY_CD        =  ' + '''' + Trim(Query2.FieldByName('CU_DUTY_CD').AsString) + '''        ,     /* 현재직책코드         */  ');
          Sql.Add('    PYSTEP            =  ' + '''' + Trim(Query2.FieldByName('PYSTEP').AsString) + '''            ,     /* 호봉                 */  ');
          Sql.Add('    IN_HOSPI_DT       =  ' + '''' + Trim(Query2.FieldByName('IN_HOSPI_DT').AsString) + '''       ,     /* 입사일자             */  ');
          Sql.Add('    TELEPHONE         =  ' + '''' + Trim(Query2.FieldByName('TELEPHONE').AsString) + '''         ,     /* 연락처               */  ');
          Sql.Add('    ADDR              =  ' + '''' + Trim(Query2.FieldByName('ADDR').AsString) + '''              ,     /* 주소                 */  ');
          Sql.Add('    RET_RSN           =  ' + '''' + Trim(Query2.FieldByName('RET_RSN').AsString) + '''           ,     /* 퇴직사유             */  ');
          Sql.Add('    T_WK_DAYS         =  ' + Trim(Query2.FieldByName('T_WK_DAYS').AsString) + '         ,     /* 총근무일수           */  ');
          Sql.Add('    RET_ALW           =  ' + Trim(Query2.FieldByName('RET_ALW').AsString) + '           ,     /* 퇴직수당             */  ');
          Sql.Add('    RET_INCM_D        =  ' + Trim(Query2.FieldByName('RET_INCM_D').AsString) + '        ,     /* 퇴직소득공제         */  ');
          Sql.Add('    RET_INCM_T        =  ' + Trim(Query2.FieldByName('RET_INCM_T').AsString) + '        ,     /* 퇴직소득과세표준     */  ');
          Sql.Add('    AVR_TAXST         =  ' + Trim(Query2.FieldByName('AVR_TAXST').AsString) + '         ,     /* 평균과세표준         */  ');
          Sql.Add('    EXP_WORKAT        =  ' + Trim(Query2.FieldByName('EXP_WORKAT').AsString) + '        ,     /* 연평균산출세액       */  ');
          Sql.Add('    COMPUT_TAX        =  ' + Trim(Query2.FieldByName('COMPUT_TAX').AsString) + '        ,     /* 산출세액             */  ');
          Sql.Add('    TAXD              =  ' + Trim(Query2.FieldByName('TAXD').AsString) + '              ,     /* 세액공제             */  ');
          Sql.Add('    GATAX             =  ' + Trim(Query2.FieldByName('GATAX').AsString) + '             ,     /* 갑근세               */  ');
          Sql.Add('    RES_TAX           =  ' + Trim(Query2.FieldByName('RES_TAX').AsString) + '           ,     /* 주민세               */  ');
          Sql.Add('    DB_MON_CNT        =  ' + Trim(Query2.FieldByName('DB_MON_CNT').AsString) + '        ,     /* 감액월수             */  ');
          Sql.Add('    PA_MON_CNT        =  ' + Trim(Query2.FieldByName('PA_MON_CNT').AsString) + '        ,     /* 파견월수             */  ');
          Sql.Add('    ACCU_MON          =  ' + Trim(Query2.FieldByName('ACCU_MON').AsString) + '          ,     /* 누적월수             */  ');
          Sql.Add('    ACCU_YR           =  ' + Trim(Query2.FieldByName('ACCU_YR').AsString) + '           ,     /* 누적년수             */  ');
          Sql.Add('    RETMN_APP         =  ' + Trim(Query2.FieldByName('RETMN_APP').AsString) + '         ,     /* 퇴직금적용율         */  ');
          Sql.Add('    RINSU_MONY        =  ' + Trim(Query2.FieldByName('RINSU_MONY').AsString) + '        ,     /* 단체퇴직보험금       */  ');
          Sql.Add('    YMVAC             =  ' + Trim(Query2.FieldByName('YMVAC').AsString) + '             ,     /* 년월차               */  ');
          Sql.Add('    AVR_SALARY        =  ' + Trim(Query2.FieldByName('AVR_SALARY').AsString) + '        ,     /* 평균임금             */  ');
          Sql.Add('    RET_MONY          =  ' + Trim(Query2.FieldByName('RET_MONY').AsString) + '          ,     /* 퇴직금               */  ');
          Sql.Add('    B_OTH_PY          =  ' + Trim(Query2.FieldByName('B_OTH_PY').AsString) + '          ,     /* 상여금별도지급       */  ');
          Sql.Add('    HOLI_PY           =  ' + Trim(Query2.FieldByName('HOLI_PY').AsString) + '           ,     /* 휴일별도지급         */  ');
          Sql.Add('    OT_PY             =  ' + Trim(Query2.FieldByName('OT_PY').AsString) + '             ,     /* 시간외별도지급       */  ');
          Sql.Add('    NGT_PY            =  ' + Trim(Query2.FieldByName('NGT_PY').AsString) + '            ,     /* 야간별도지급         */  ');
          Sql.Add('    NPEN_BON          =  ' + Trim(Query2.FieldByName('NPEN_BON').AsString) + '          ,     /* 퇴직전환금본인부담   */  ');
          Sql.Add('    NPEN_PA           =  ' + Trim(Query2.FieldByName('NPEN_PA').AsString) + '           ,     /* 퇴직전환금파견지부담 */  ');
          Sql.Add('    MEAL_SPRT_RET     =  ' + Trim(Query2.FieldByName('MEAL_SPRT_RET').AsString) + '     ,     /* 급식비 환입          */  ');
          Sql.Add('    TRAF_SPRT_RET     =  ' + Trim(Query2.FieldByName('TRAF_SPRT_RET').AsString) + '     ,     /* 교통비 환입          */  ');
          Sql.Add('    NOREST_RET        =  ' + Trim(Query2.FieldByName('NOREST_RET').AsString) + '        ,     /* 월차수당 환입        */  ');
          Sql.Add('    CAREINS_MN        =  ' + Trim(Query2.FieldByName('CAREINS_MN').AsString) + '        ,     /* 의료보험료           */  ');
          Sql.Add('    PY_RET            =  ' + Trim(Query2.FieldByName('PY_RET').AsString) + '            ,     /* 급여 환입            */  ');
          Sql.Add('    TAX_RET           =  ' + Trim(Query2.FieldByName('TAX_RET').AsString) + '           ,     /* 세액공제(환입)       */  ');
          Sql.Add('    CREDIT_ATTMONY    =  ' + Trim(Query2.FieldByName('CREDIT_ATTMONY').AsString) + '    ,     /* 채권압류금           */  ');
          Sql.Add('    EMP_INS           =  ' + Trim(Query2.FieldByName('EMP_INS').AsString) + '           ,     /* 고용보험료           */  ');
          Sql.Add('    NORMAL_SAL        =  ' + Trim(Query2.FieldByName('NORMAL_SAL').AsString) + '        ,     /* 통상임금             */  ');
          Sql.Add('    REAL_RET_MN       =  ' + Trim(Query2.FieldByName('REAL_RET_MN').AsString) + '       ,     /* 퇴직금실입금액       */  ');
          Sql.Add('    RPT_ACCU_MON      =  ' + Trim(Query2.FieldByName('RPT_ACCU_MON').AsString) + '      ,     /* 원천징수용 누적월수  */  ');
          Sql.Add('    RPT_ACCU_YR       =  ' + Trim(Query2.FieldByName('RPT_ACCU_YR').AsString) + '       ,     /* 원천징수용 누적년수  */  ');
          Sql.Add('    RPT_MON_MONY      =  ' + Trim(Query2.FieldByName('RPT_MON_MONY').AsString) + '      ,     /* 잔여개월분 금액      */  ');
          Sql.Add('    RPT_MINUS_MONY    =  ' + Trim(Query2.FieldByName('RPT_MINUS_MONY').AsString) + '    ,     /* 감액금액             */  ');
          Sql.Add('    RPT_RET_ALW_APP   =  ' + Trim(Query2.FieldByName('RPT_RET_ALW_APP').AsString) + '   ,     /* 퇴직수당 적용율      */  ');
          Sql.Add('    RPT_BORA_RET_MONY =  ' + Trim(Query2.FieldByName('RPT_BORA_RET_MONY').AsString) + ' ,     /* 보라매부담 퇴직금    */  ');
          Sql.Add('    RPT_BORA_RET_ALW  =  ' + Trim(Query2.FieldByName('RPT_BORA_RET_ALW').AsString) + '  ,     /* 보라매부담 퇴직수당  */  ');
          Sql.Add('    EDIT_DT           =  CONVERT(CHAR(8),GETDATE(),112),     /* 수정일    */  ');
          Sql.Add('    EDIT_ID           =  ' + '''' + Trim(m_work_id) + '''  /* 수정자       */  ');
          Sql.Add(' WHERE ID = ' + '''' + Trim(ID_CALC) + '''  ');
          Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
(*
          Parameters.ParamByName('MID_RET_DT').Value        := Query2.FieldByName('MID_RET_DT').AsString;
          Parameters.ParamByName('JOBTYPE_CD').Value        := Query2.FieldByName('JOBTYPE_CD').AsString;
          Parameters.ParamByName('NM').Value                := Query2.FieldByName('NM').AsString;
          Parameters.ParamByName('SSN').Value               := Query2.FieldByName('SSN').AsString;
          Parameters.ParamByName('JOBTYPE1_CD').Value       := Query2.FieldByName('JOBTYPE1_CD').AsString;
          Parameters.ParamByName('POSRK_CD').Value          := Query2.FieldByName('POSRK_CD').AsString;
          Parameters.ParamByName('COST_UNT_CD').Value       := Query2.FieldByName('COST_UNT_CD').AsString;
          Parameters.ParamByName('CU_DUTY_CD').Value        := Query2.FieldByName('CU_DUTY_CD').AsString;
          Parameters.ParamByName('PYSTEP').Value            := Query2.FieldByName('PYSTEP').AsString;
          Parameters.ParamByName('IN_HOSPI_DT').Value       := Query2.FieldByName('IN_HOSPI_DT').AsString;
          Parameters.ParamByName('TELEPHONE').Value         := Query2.FieldByName('TELEPHONE').AsString;
          Parameters.ParamByName('ADDR').Value              := Query2.FieldByName('ADDR').AsString;
          Parameters.ParamByName('RET_RSN').Value           := Query2.FieldByName('RET_RSN').AsString;
          Parameters.ParamByName('T_WK_DAYS').Value         := Query2.FieldByName('T_WK_DAYS').AsFloat;
          Parameters.ParamByName('RET_ALW').Value           := Query2.FieldByName('RET_ALW').AsFloat;
          Parameters.ParamByName('RET_INCM_D').Value        := Query2.FieldByName('RET_INCM_D').AsFloat;
          Parameters.ParamByName('RET_INCM_T').Value        := Query2.FieldByName('RET_INCM_T').AsFloat;
          Parameters.ParamByName('AVR_TAXST').Value         := Query2.FieldByName('AVR_TAXST').AsFloat;
          Parameters.ParamByName('EXP_WORKAT').Value        := Query2.FieldByName('EXP_WORKAT').AsFloat;
          Parameters.ParamByName('COMPUT_TAX').Value        := Query2.FieldByName('COMPUT_TAX').AsFloat;
          Parameters.ParamByName('TAXD').Value              := Query2.FieldByName('TAXD').AsFloat;
          Parameters.ParamByName('GATAX').Value             := Query2.FieldByName('GATAX').AsFloat;
          Parameters.ParamByName('RES_TAX').Value           := Query2.FieldByName('RES_TAX').AsFloat;
          Parameters.ParamByName('DB_MON_CNT').Value        := Query2.FieldByName('DB_MON_CNT').AsFloat;
          Parameters.ParamByName('PA_MON_CNT').Value        := Query2.FieldByName('PA_MON_CNT').AsFloat;
          Parameters.ParamByName('ACCU_MON').Value          := Query2.FieldByName('ACCU_MON').AsFloat;
          Parameters.ParamByName('ACCU_YR').Value           := Query2.FieldByName('ACCU_YR').AsFloat;
          Parameters.ParamByName('RETMN_APP').Value         := Query2.FieldByName('RETMN_APP').AsFloat;
          Parameters.ParamByName('RINSU_MONY').Value        := Query2.FieldByName('RINSU_MONY').AsFloat;
          Parameters.ParamByName('YMVAC').Value             := Query2.FieldByName('YMVAC').AsFloat;
          Parameters.ParamByName('AVR_SALARY').Value        := Query2.FieldByName('AVR_SALARY').AsFloat;
          Parameters.ParamByName('RET_MONY').Value          := Query2.FieldByName('RET_MONY').AsFloat;
          Parameters.ParamByName('B_OTH_PY').Value          := Query2.FieldByName('B_OTH_PY').AsFloat;
          Parameters.ParamByName('HOLI_PY').Value           := Query2.FieldByName('HOLI_PY').AsFloat;
          Parameters.ParamByName('OT_PY').Value             := Query2.FieldByName('OT_PY').AsFloat;
          Parameters.ParamByName('NGT_PY').Value            := Query2.FieldByName('NGT_PY').AsFloat;
          Parameters.ParamByName('NPEN_BON').Value          := Query2.FieldByName('NPEN_BON').AsFloat;
          Parameters.ParamByName('NPEN_PA').Value           := Query2.FieldByName('NPEN_PA').AsFloat;
          Parameters.ParamByName('MEAL_SPRT_RET').Value     := Query2.FieldByName('MEAL_SPRT_RET').AsFloat;
          Parameters.ParamByName('TRAF_SPRT_RET').Value     := Query2.FieldByName('TRAF_SPRT_RET').AsFloat;
          Parameters.ParamByName('NOREST_RET').Value        := Query2.FieldByName('NOREST_RET').AsFloat;
          Parameters.ParamByName('CAREINS_MN').Value        := Query2.FieldByName('CAREINS_MN').AsFloat;
          Parameters.ParamByName('PY_RET').Value            := Query2.FieldByName('PY_RET').AsFloat;
          Parameters.ParamByName('TAX_RET').Value           := Query2.FieldByName('TAX_RET').AsFloat;
          Parameters.ParamByName('CREDIT_ATTMONY').Value    := Query2.FieldByName('CREDIT_ATTMONY').AsFloat;
          Parameters.ParamByName('EMP_INS').Value           := Query2.FieldByName('EMP_INS').AsFloat;
          Parameters.ParamByName('NORMAL_SAL').Value        := Query2.FieldByName('NORMAL_SAL').AsFloat;
          Parameters.ParamByName('REAL_RET_MN').Value       := Query2.FieldByName('REAL_RET_MN').AsFloat;
          Parameters.ParamByName('RPT_ACCU_MON').Value      := Query2.FieldByName('RPT_ACCU_MON').AsFloat;
          Parameters.ParamByName('RPT_ACCU_YR').Value       := Query2.FieldByName('RPT_ACCU_YR').AsFloat;
          Parameters.ParamByName('RPT_MON_MONY').Value      := Query2.FieldByName('RPT_MON_MONY').AsFloat;
          Parameters.ParamByName('RPT_MINUS_MONY').Value    := Query2.FieldByName('RPT_MINUS_MONY').AsFloat;
          Parameters.ParamByName('RPT_RET_ALW_APP').Value   := Query2.FieldByName('RPT_RET_ALW_APP').AsFloat;
          Parameters.ParamByName('RPT_BORA_RET_MONY').Value := Query2.FieldByName('RPT_BORA_RET_MONY').AsFloat;
          Parameters.ParamByName('RPT_BORA_RET_ALW').Value  := Query2.FieldByName('RPT_BORA_RET_ALW').AsFloat;
          Parameters.ParamByName('EDIT_ID').Value           := m_work_id;
*)          
          m_memo.Text := '';
          m_memo.Text := Sql.Text;
          ExecSql;
     end;
end;


///*----------------------------------------------------------------------------*
// *    기타 금액 계산                                                          *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Other(ID_CALC,ADJMT_DT : String);
var
    alw, ret,
    ret_tot, tax,
    ret_plus, ret_minus,
    debt_mony : double;
begin
        ///* 월차수당 + 상여금 */
     alw := Query2.FieldByName('YMVAC').AsFloat + Query2.FieldByName('B_OTH_PY').AsFloat;
     ///* 급식비환입 + 교통비환입 + 월차수당환입 + 급여환입 */
     ret := Query2.FieldByName('MEAL_SPRT_RET').AsFloat + Query2.FieldByName('TRAF_SPRT_RET').AsFloat + Query2.FieldByName('NOREST_RET').AsFloat + Query2.FieldByName('PY_RET').AsFloat;

    Query2.FieldByName('EMP_INS').AsFloat := (alw - ret) * 0.0045;
    //Query2.FieldByName('EMP_INS').AsFloat := (alw - ret) * 0.005;
    ///***** 고용보험료 *****/
    if ( Query2.FieldByName('EMP_INS').AsFloat > 0 ) then
      Query2.FieldByName('EMP_INS').AsFloat :=  ( Query2.FieldByName('EMP_INS').AsFloat + 5 )
    else
      Query2.FieldByName('EMP_INS').AsFloat := ( Query2.FieldByName('EMP_INS').AsFloat - 5 );


    //* 채무 Talbe */
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT  ISNULL(SUM(DEBT_MONY),0)  DEBT_MONY /* 채무금액 */ ');
          Sql.Add('   FROM  GBDEBTMT ');
          Sql.Add('   WHERE  ID = ' + '''' + Trim(ID_CALC) + ''' ');
          m_memo.Text := '';
          m_memo.Text := Sql.Text;
          Open;
     end;
     ///* 총퇴직금 */
     ret_tot := Query2.FieldByName('RET_MONY').AsFloat +  Query2.FieldByName('RET_ALW').AsFloat;
     ///* 소득세 + 주민세 + 퇴직전환금 + 의료보험료 + 고용보험료 + 세액공제 */
     tax := Query2.FieldByName('GATAX').AsFloat + Query2.FieldByName('RES_TAX').AsFloat + Query2.FieldByName('NPEN_BON').AsFloat + Query2.FieldByName('NPEN_PA').AsFloat +
            Query2.FieldByName('CAREINS_MN').AsFloat + Query2.FieldByName('EMP_INS').AsFloat + Query2.FieldByName('TAX_RET').AsFloat;

     if ( Query3.Fields[0].AsVariant = 0 ) then
         ///***** 채권압류금 *****/
         Query2.FieldByName('CREDIT_ATTMONY').AsFloat := 0
     else
     begin
         Query2.FieldByName('CREDIT_ATTMONY').AsFloat := ((ret_tot + ret) - tax) / 2;
         ///***** 채권압류금 *****/
         Query2.FieldByName('CREDIT_ATTMONY').AsFloat :=  ( Query2.FieldByName('CREDIT_ATTMONY').AsFloat );
     end;


     ///* 지급금액 = 퇴직금 + 명예퇴직수당 + 퇴직수당 +
     //              월차수당 + 휴일수당 + 시간외수당 + 야근수당 + 상여금 */
     ret_plus  := ret_tot + alw;
     ///* 공제금액 = 소득세 + 주민세 + 퇴직전환금 + 의료보험료 + 고용보험료 + 세액공제 +
     //              급여환입 + 월차환입 + 급식비환입 + 교통비환입 + 퇴직연금보험 */
     ret_minus := tax + Query2.FieldByName('PY_RET').AsFloat + Query2.FieldByName('NOREST_RET').AsFloat +
                        Query2.FieldByName('MEAL_SPRT_RET').AsFloat + Query2.FieldByName('TRAF_SPRT_RET').AsFloat  +
                        Query2.FieldByName('RINSU_MONY').AsFloat;

     ///***** 퇴직금실입금액 *****/
     ///***** 퇴직금실입금액에 채권압류금은 미 계산 되어있다. 그러므로 실입금액을 구하기 위해서는
     //       '퇴직금실입금액 - 채권압류금' 이렇게 되어야 한다. 그 이유는 채권압류금을 나중에 따로
     //       입력 받는 경우가 생기기 때문. *****/
     Query2.FieldByName('REAL_RET_MN').AsFloat := ret_plus - ret_minus;

    {printf("고용보험료 = %ld\n", trt_EMP_INS);
    printf("채권압류금 = %ld\n", trt_CREDIT_ATTMONY);
    printf("실입금금액 = %ld\n", trt_REAL_RET_MN + trt_CREDIT_ATTMONY);}
end;


///*----------------------------------------------------------------------------*
// *    세금 계산(원천징수영수증)                                               *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Tax;
var
     ///* 원천징수영수증용 누적 변수 */
     wk_acyear99 : double;
     wk_acyear9, s_amonth : integer;
     ///* 세금계산용 변수 */
     tax_com1, tax_com10, wk_tax : double;
     S, M : integer;
begin
     ///* 입사일자 및 퇴직일 변수에 할당 */
     Procedure_Get_In_Ret;

     ///********** 누적년수 및 월수 계산 **********/
     WOK_YEAR := WK_RTMYY - WK_ENTYY;

     if ( WK_ENTMM < WK_RTMMM ) then
         WOK_MON := WK_RTMMM - WK_ENTMM + 1
     else
     begin
         if ( WK_ENTMM = WK_RTMMM ) then
             WOK_MON := 1
         else
         begin
             WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
             WOK_YEAR :=  WOK_YEAR - 1;
         end;
     end;

     s_amonth := (WOK_YEAR * 12) + WOK_MON;

     if ( (WK_ENTMM = WK_RTMMM) and (WK_ENTDD > WK_RTMDD) ) then
         s_amonth := s_amonth - 1;

     wk_acyear9  := Round(s_amonth / 12);
     wk_acyear99 := Round(s_amonth / 12);

     if ( wk_acyear9 < wk_acyear99 )  then
         wk_acyear9 := wk_acyear9 + 1;

     ///* 원천징수영수증용 누적년수 및 누적월수 */
     Query2.FieldByName('RPT_ACCU_YR').AsInteger  := wk_acyear9;
     Query2.FieldByName('RPT_ACCU_MON').AsInteger := s_amonth;

     ///********** 세금계산 **********/
     ///* 퇴직급여 */
     //tax_com1 = trm_RET_MONY + trm_RET_ALW;
     tax_com1 := Query2.FieldByName('RET_MONY').AsFloat + Query2.FieldByName('RET_ALW').AsFloat;

     ///* 퇴직소득공제 */
     Query2.FieldByName('RET_INCM_D').AsFloat := tax_com1 * 0.5;

     S := Round(s_amonth / 12);
     M := Round(s_amonth / 12);

     if ( M > 0 ) then
         S := S +1;

     ///* 퇴직수당공제 */
     if ( S < 5 ) then
         Query2.FieldByName('RET_INCM_D').AsFloat := Query2.FieldByName('RET_INCM_D').AsFloat + (300000 * S)
     else if ( (S >=  5) and (S < 10) ) then
         Query2.FieldByName('RET_INCM_D').AsFloat := Query2.FieldByName('RET_INCM_D').AsFloat + ( 1500000 + ( 500000 * (S -  5)))
     else if ( (S >= 10) and (S < 20) ) then
         Query2.FieldByName('RET_INCM_D').AsFloat := Query2.FieldByName('RET_INCM_D').AsFloat + ( 4000000 + ( 800000 * (S - 10)))
     else if ( S >= 20 ) then
         Query2.FieldByName('RET_INCM_D').AsFloat := Query2.FieldByName('RET_INCM_D').AsFloat + (12000000 + (1200000 * (S - 20)));

     if ( Query2.FieldByName('RET_INCM_D').AsFloat > tax_com1 ) then
         Query2.FieldByName('RET_INCM_D').AsFloat := tax_com1;

     ///* 퇴직소득과세표준 */
     Query2.FieldByName('RET_INCM_T').AsFloat := tax_com1 - Query2.FieldByName('RET_INCM_D').AsFloat;

     ///* 평균과세표준 */
     Query2.FieldByName('AVR_TAXST').AsFloat := Query2.FieldByName('RET_INCM_T').AsFloat / S;

     ///* 연평균산출세액 */
     Query2.FieldByName('EXP_WORKAT').AsFloat := Query2.FieldByName('AVR_TAXST').AsFloat * 0.1;

     ///* 산출세액 */
     Query2.FieldByName('COMPUT_TAX').AsFloat := Query2.FieldByName('EXP_WORKAT').AsFloat * S;

     ///* 세액공제 */
     Query2.FieldByName('TAXD').AsFloat := Query2.FieldByName('COMPUT_TAX').AsFloat * 0.5;
     wk_tax   := 240000 * S;
     if ( Query2.FieldByName('TAXD').AsFloat > wk_tax ) then
          Query2.FieldByName('TAXD').AsFloat := wk_tax;

     ///* 결정세액 */
     tax_com10 := Query2.FieldByName('COMPUT_TAX').AsFloat - Query2.FieldByName('TAXD').AsFloat;

     ///* 갑근세결정세액 */
     Query2.FieldByName('GATAX').AsFloat := (tax_com10);

     ///* 주민세결정세액 */
     Query2.FieldByName('RES_TAX').AsFloat := tax_com10 * 0.1;
     Query2.FieldByName('RES_TAX').AsFloat := (Query2.FieldByName('RES_TAX').AsFloat);

    {printf("원천징수근무년수 = %d\n" , trt_RPT_ACCU_YR);
    printf("원천징수근무월수 = %d\n" , trt_RPT_ACCU_MON);
    printf("퇴직급여         = %ld\n", tax_com1);
    printf("퇴직소득공제     = %ld\n", trt_RET_INCM_D);
    printf("퇴직소득과세표준 = %ld\n", trt_RET_INCM_T);
    printf("평균과세표준     = %ld\n", trt_AVR_TAXST);
    printf("연평균산출세액   = %ld\n", trt_EXP_WORKAT);
    printf("산출세액         = %ld\n", trt_COMPUT_TAX);
    printf("세액공제         = %ld\n", trt_TAXD);
    printf("결정세액         = %ld\n", tax_com10);
    printf("갑근세           = %ld\n", trt_GATAX);
    printf("주민세           = %ld\n", trt_RES_TAX); }
end;



///*----------------------------------------------------------------------------*
// *    보라매 부담금 계산                                                      *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Bora_Ret(ID_CALC,ADJMT_DT : String);
begin
    if ( Query2.FieldByName('PA_MON_CNT').AsInteger > 0 ) then
    begin
        ///* 보라매 부담 퇴직금 */
        Query2.FieldByName('RPT_BORA_RET_MONY').AsFloat :=  (((Query2.FieldByName('RET_MONY').AsFloat  * Query2.FieldByName('PA_MON_CNT').AsInteger) / Query2.FieldByName('ACCU_MON').AsInteger) + 5);
        ///* 보라매 부담 퇴직수당 */
        Query2.FieldByName('RPT_BORA_RET_ALW').AsFloat :=  (((Query2.FieldByName('RET_ALW').AsFloat   * Query2.FieldByName('PA_MON_CNT').AsInteger) / Query2.FieldByName('ACCU_MON').AsInteger) + 5);
    end
    else
    begin
        Query2.FieldByName('RPT_BORA_RET_MONY').AsFloat := 0;
        Query2.FieldByName('RPT_BORA_RET_ALW').AsFloat := 0;
    end;
end;


///*----------------------------------------------------------------------------*
// *    임상교수 외       퇴직금 계산                                           *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Ret_1(ID_CALC,ADJMT_DT : String);
begin
     ///* 3개월치 급여 합계 */
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(BASIC_PY    + /* 기본급여     */  ');
          Sql.Add('              DUTY_ALW    + /* 직책수당     */  ');
          Sql.Add('              JOB_ALW     + /* 직무수당     */  ');
          Sql.Add('              TECH_ALW    + /* 기술수당     */  ');
          Sql.Add('              LTERM_ALW   + /* 장기근속수당 */  ');
          Sql.Add('              SPEC_ALW    + /* 별정수당     */  ');
          Sql.Add('              DNGR_ALW    + /* 위험수당     */  ');
          Sql.Add('              TRAF_SPRT_M + /* 교통보조비   */  ');
          Sql.Add('              TRT_ALW     + /* 진료수당     */  ');
          Sql.Add('              PRTRT_ALW   + /* 지정진료수당 */  ');
          Sql.Add('              MEAL_SPRT_M + /* 급식보조비   */  ');
          Sql.Add('              LVSPRT_ALW  + /* 가계보조수당 */  ');
          Sql.Add('              FXMN_ALW    + /* 정액수당     */  ');
          Sql.Add('              HOLI_ALW    + /* 휴일근무수당 */  ');
          Sql.Add('              OT_ALW      + /* 시간외수당   */  ');
          Sql.Add('              NGT_ALW)  WK_EVGPAY    /* 야간근무수당 */ ');
          Sql.Add('   FROM  GBRETDTT                ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID_CALC) + '''         ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add('   GROUP BY ID                   ');
          m_memo.Text := '';
          m_memo.Text := Sql.Text;
          Open;
     end;
     ///* 상여 합계 */
     with Query4 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(BNS         + /* 상여금     */  ');
          Sql.Add('              NOREST_ALW  + /* 연월차수당 */  ');
          Sql.Add('              SPC_BNS     + /* 특별상여금 */  ');
          Sql.Add('              PTRAIN_MN   + /* 체력단련비 */  ');
          Sql.Add('              ATT_ALW     + /* 정근수당   */  ');
          Sql.Add('              TVAC_BON) WK_COMP    /* 명절휴가비 */ ');
          Sql.Add('   FROM  GBRETDTT                ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID_CALC) + '''         ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add('   GROUP BY ID                   ');
          Open;
     end;
     WK_COMP   := Query4.Fields[0].AsVariant   / 4;
     WK_EVGPAY := Query3.Fields[0].AsVariant + WK_COMP;
     WK_EVGPAY := WK_EVGPAY / 3;

     ///* 평균임금 */
     Query2.FieldByName('AVR_SALARY').AsFloat := WK_EVGPAY;

     ///* 누적년수 */
     WOK_YEAR    := WK_RTMYY - WK_ENTYY;
     Query2.FieldByName('ACCU_YR').AsInteger := WOK_YEAR;


     ///* 누적년수 및 월수 계산 */
     if ( WK_ENTMM = WK_RTMMM ) then
     begin
        if ( WK_ENTDD = 1 ) then
            WOK_MON := 1
        else
            WOK_MON := 0;
     end;

     if ( WK_ENTMM < WK_RTMMM ) then
     begin
        WOK_MON := WK_RTMMM - WK_ENTMM;
        if ( WK_ENTDD = 1 ) then
            WOK_MON := WOK_MON + 1;

        Query2.FieldByName('ACCU_YR').AsInteger := Query2.FieldByName('ACCU_YR').AsInteger + 1;
     end;
     ///* 누적 월수 */
     Query2.FieldByName('ACCU_MON').AsInteger := (WOK_YEAR * 12) + WOK_MON;

     if ( WK_ENTMM = WK_RTMMM ) then
         Query2.FieldByName('ACCU_YR').AsInteger := Query2.FieldByName('ACCU_YR').AsInteger + 1;

     with Query4 do
     begin
          ///* 누적년수에 해당하는 퇴직요율 가져오기 */
          Sql.Clear;
          Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR)     + ' THEN SERV_YR  ELSE 0 END) SERV_YR, /* 근속년수        */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR)     + ' THEN DIFF_LAW ELSE 0 END) DIFF_LAW, /* 요율차이        */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR)     + ' THEN RET_LAW  ELSE 0 END) RET_LAW, /* 퇴직금요율      */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN SERV_YR  ELSE 0 END) SERV_YR2, /* 근속년수   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN DIFF_LAW ELSE 0 END) DIFF_LAW2, /* 요율차이   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN RET_LAW  ELSE 0 END) RET_LAW2  /* 퇴직금요율 Next */  ');
          Sql.Add('   FROM  GBRETLWT                      ');
          Sql.Add(' WHERE  SERV_YR = ' + '' + IntToStr(WOK_YEAR)  + '           ');
          Sql.Add('    OR  SERV_YR = ' + '' + IntToStr(WOK_YEAR + 1)  + '           ');
          m_memo.Text := '';
          m_memo.Text := Sql.Text;
          Open;
     end;
     if ( Query2.FieldByName('JOBTYPE_CD').AsString = '01') or
        ( Query2.FieldByName('JOBTYPE_CD').AsString = '02') or
        ( Query2.FieldByName('JOBTYPE_CD').AsString = '03')  then
     begin
         Query2.FieldByName('RETMN_APP').AsFloat := Query4.FieldByName('SERV_YR').AsFloat * 3 * 10;
         Query2.FieldByName('RET_MONY').AsFloat  := (Query2.FieldByName('AVR_SALARY').AsFloat * Query4.FieldByName('SERV_YR').AsFloat) * 3;

         if ( WOK_MON > 0 ) then
         begin
             WK_COM1 := (Query2.FieldByName('AVR_SALARY').AsFloat * WOK_MON / 12) * 3;
         end
         else
             WK_COM1 := 0;
     end
     else
     begin
         Query2.FieldByName('RETMN_APP').AsFloat := Query4.FieldByName('RET_LAW').AsFloat;
         Query2.FieldByName('RET_MONY').AsFloat  := Query2.FieldByName('AVR_SALARY').AsFloat * Query4.FieldByName('RET_LAW').AsFloat;

         if ( WOK_MON > 0 ) then
         begin
             WOK_RATE := Query4.FieldByName('DIFF_LAW2').AsFloat;
             WK_COM1  := Query2.FieldByName('AVR_SALARY').AsFloat / 12 * WOK_MON  * WOK_RATE;
         end
         else
             WK_COM1 := 0;
     end;

     ///* 잔여개월금*/
     Query2.FieldByName('RPT_MON_MONY').AsFloat := ( WK_COM1 + 5 );
     ///* 퇴직금 */
     Query2.FieldByName('RET_MONY').AsFloat     := (Query2.FieldByName('RET_MONY').AsFloat + 5 ) + Query2.FieldByName('RPT_MON_MONY').AsFloat;

     ///***** 퇴직수당 = (평균임금 * 누진년수 * 지급율) * 10% *****/

     ///* 시간제는 퇴직수당을 계산하지 않음 */
     if ( Query2.FieldByName('JOBTYPE1_CD').AsString = '4' ) then
         Query2.FieldByName('RET_ALW').AsFloat := 0
     else
     begin
         WOK_ACYEAR     := Round(Query2.FieldByName('ACCU_MON').AsInteger / 12);
         WOK_ACYEAR_TMP := Round(Query2.FieldByName('ACCU_MON').AsInteger / 12) * 100;
         Query2.FieldByName('RET_ALW').AsFloat    := Query2.FieldByName('AVR_SALARY').AsFloat * WOK_ACYEAR_TMP / 100;

         if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 ) then
         begin
             Query2.FieldByName('RET_ALW').AsFloat  := (Query2.FieldByName('RET_ALW').AsFloat * 10) / 100;
             Query2.FieldByName('RPT_RET_ALW_APP').AsFloat := 10;
         end
         else if ( WOK_ACYEAR >=  5) and (WOK_ACYEAR <  10 ) then
         begin
             Query2.FieldByName('RET_ALW').AsFloat   := (Query2.FieldByName('RET_ALW').AsFloat * 35) / 100;
             Query2.FieldByName('RPT_RET_ALW_APP').AsFloat := 35;
         end
         else if ( WOK_ACYEAR >=  10) and (WOK_ACYEAR < 15 ) then
         begin
             Query2.FieldByName('RET_ALW').AsFloat  := (Query2.FieldByName('RET_ALW').AsFloat * 45) / 100;
             Query2.FieldByName('RPT_RET_ALW_APP').AsFloat := 45;
         end
         else if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 ) then
         begin
             Query2.FieldByName('RET_ALW').AsFloat   := (Query2.FieldByName('RET_ALW').AsFloat * 50) / 100;
             Query2.FieldByName('RPT_RET_ALW_APP').AsFloat := 50;
         end
         else if ( WOK_ACYEAR >= 20 ) then
         begin
             Query2.FieldByName('RET_ALW').AsFloat  := (Query2.FieldByName('RET_ALW').AsFloat * 60) / 100;
             Query2.FieldByName('RPT_RET_ALW_APP').AsFloat := 60;
         end;

         Query2.FieldByName('RET_ALW').AsFloat := Query2.FieldByName('RET_ALW').AsFloat * 0.1;
         Query2.FieldByName('RET_ALW').AsFloat := ( Query2.FieldByName('RET_ALW').AsFloat + 5 );
     end;

     ///* 감액계산(퇴직금 - 감액) */
     procedure_Calc_Minus_Ret;

    {printf("누적년수     = %d\n",Query2.FieldByName('ACCU_YR);
    printf("누적월수     = %d\n",Query2.FieldByName('ACCU_MON);
    printf("퇴직요율     = %2.1f\n",Query2.FieldByName('RETMN_APP);
    printf("퇴직수당요율 = %d\n",Query2.FieldByName('RPT_RET_ALW_APP);
    printf("평균임금     = %ld\n",Query2.FieldByName('AVR_SALARY);
    printf("퇴직수당     = %ld\n",Query2.FieldByName('RET_ALW);
    printf("잔여개월금   = %ld\n",Query2.FieldByName('RPT_MON_MONY);
    printf("감액금액     = %ld\n",Query2.FieldByName('RPT_MINUS_MONY);
    printf("퇴직금       = %ld\n",Query2.FieldByName('RET_MONY);}
end;




///*----------------------------------------------------------------------------*
// *    감액계산(퇴직금 - 감액)                                                 *
// *----------------------------------------------------------------------------*/
procedure Procedure_Calc_Minus_Ret;
begin
    if ( Query2.FieldByName('DB_MON_CNT').AsInteger > 0 ) then
    begin
        ///* 감액금액 */
        Query2.FieldByName('RPT_MINUS_MONY').AsFloat := ( (Query2.FieldByName('RET_MONY').AsFloat * Query2.FieldByName('DB_MON_CNT').AsInteger
                                                                  / Query2.FieldByName('ACCU_MON').AsInteger / 2.0) + 5 );
        ///* 퇴직금 - 감액 */
        Query2.FieldByName('RET_MONY').AsFloat       := Query2.FieldByName('RET_MONY').AsFloat - Query2.FieldByName('RPT_MINUS_MONY').AsFloat;
    end
    else
        ///* 감액금액 */
        Query2.FieldByName('RPT_MINUS_MONY').AsFloat := 0;
end;


///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Get_In_Ret;
begin
      ///* 입사일자 */
     WK_ENTYMD := fnStrToFloatValue(Query2.FieldBYName('IN_HOSPI_DT').AsString);
     WK_ENTYM  := fnStrToFloatValue(Query2.FieldBYName('IN_HOSPI_YM').AsString);
     WK_ENTYY  := fnStrToFloatValue(Query2.FieldBYName('IN_HOSPI_YY').AsString);
     WK_ENTMM  := fnStrToFloatValue(Query2.FieldBYName('IN_HOSPI_MM').AsString);
     WK_ENTDD  := fnStrToFloatValue(Query2.FieldBYName('IN_HOSPI_DD').AsString);
     ///* 퇴직일자 */
     WK_RTMYMD := fnStrToFloatValue(Query2.FieldBYName('MID_RET_DT').AsString);
     WK_RTMYM  := fnStrToFloatValue(Query2.FieldBYName('MID_RET_YM').AsString);
     WK_RTMYY  := fnStrToFloatValue(Query2.FieldBYName('MID_RET_YY').AsString);
     WK_RTMMM  := fnStrToFloatValue(Query2.FieldBYName('MID_RET_MM').AsString);
     WK_RTMDD  := fnStrToFloatValue(Query2.FieldBYName('MID_RET_DD').AsString);
end;


end.


