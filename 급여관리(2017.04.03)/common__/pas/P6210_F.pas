(*///*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 퇴직                                                 |
|   3. PROGRAM    명  : 개인별 예상 퇴직금                                   |
|   4. PROGRAM    ID  : gbr_p_01.pc                                          |
|   5. 작   성    일  : 1999.11.07              작 성 자 : 김대현            |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbr_p_01.def                              |
*****************************************************************************/*)
unit P6210_F;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;

var

    tem_RET_YM        : String   ;    //*  퇴직년월  YYYYMM                   */
    tem_RET_YY        : String   ;    //*  퇴직년      YYYY                   */
    tem_RET_MM        : String   ;    //*  퇴직월        MM                   */
    tem_RET_DD        : String   ;    //*  퇴직일자      DD                   */

    tem_MID_RET_YM    : String   ;    //*  중간퇴직년월  YYYYMM               */
    tem_MID_RET_YY    : String   ;    //*  중간퇴직년      YYYY               */
    tem_MID_RET_MM    : String   ;    //*  중간퇴직월        MM               */
    tem_MID_RET_DD    : String   ;    //*  중간퇴직일자      DD               */
                        
    tem_SSN_YY        : String     ;    //*  주민등록번호 - 년                  */
    tem_SSN_MM        : String     ;    //*  주민등록번호 - 월                  */
    tem_SSN_DD        : String     ;    //*  주민등록번호 - 일                  */

     tem_IN_HOSPI_YM     : String;    ///*  입사년월  YYYYMM                */
     tem_IN_HOSPI_YY     : String;    ///*  입사년      YYYY                */
     tem_IN_HOSPI_MM     : String;    ///*  입사월        MM                */
     tem_IN_HOSPI_DD     : String;    ///*  입사일        DD                */

     tem_MID_RET_DT      : String;    ///*  중간정산일자                    */


     tem_str             : String;    ///*  임시문자 변수                   */

     WOK_YEAR            : integer;   ///*  누적년수 변수                   */
     WOK_ACYEAR          : integer;    ///*  누적월수 / 12 변수              */
     WOK_ACYEAR_TMP      : integer;    ///*  누적월수 임시 변수              */
     WOK_MON             : integer;   ///*  누적월수 변수                   */
     WOK_RATE            : Double;    ///*  임시요율 변수                   */

     WOK1_ACYEAR         : integer;   ///*  누적년수 변수                   */
     WOK1_AMONTH         : integer;   ///*  누적월수 변수                   */
     WOK1_CTRATE         : Double;    ///*  퇴직요율 변수                   */
     WOK1_ETIPAY         : LongInt;    ///*  퇴직금   변수                   */
     WOK1_TJSUDN         : LongInt;    ///*  퇴직수당 변수                   */

     WOK2_ACYEAR         : integer;   ///*  누적년수 변수                   */
     WOK2_AMONTH         : integer;   ///*  누적월수 변수                   */
     WOK2_CTRATE         : LongInt;    ///*  퇴직요율 변수                   */
     WOK2_ETIPAY         : LongInt;    ///*  퇴직금   변수                   */
     WOK2_TJSUDN         : LongInt;    ///*  퇴직수당 변수                   */

     WOK_TERM            : integer;   ///*  근무기간 변수                   */

     WK_EVGPAY           : LongInt;    ///*  급여 합계 변수                  */
     WK_COMP             : LongInt;    ///*  상여 합계 변수                  */

     WK_COM1             : LongInt;    ///*  temp                            */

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

     WK_FAVPAY           : LongInt;    ///*  명예퇴직수당 변수               */
     WK_TOTPAY           : LongInt;    ///*  기본급여     변수               */
     WK_COM11            : LongInt;    ///*  temp                            */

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
     m_Memo : TMemo;
     DD : array[0..12] of integer
         = (0,31,28,31,30,31,30,31,31,30,31,30,31);
     Procedure P6210_CALC01_PROCEDURE( I_ADMT_DATE  : String ;  {일자}
                                       I_ROW_CNT    : Integer ;  {수정자}
                                       I_WORK_ID    : String ;
                                       I_ITEM_LIST  : TStringList ;
                                       I_MEMO  : TMemo); {처리할 개인번호 배열}
     Function  Function_Get_WorkID_Count( ID_CALC,ADJMT_DT : String ) : integer;
     Procedure Procedure_Calc01_Ret( ID_CALC,ADJMT_DT : String);
     Procedure Procedure_Get_In_Ret;
     Procedure Procedure_Get_Acc;
     Procedure Procedure_Calc_Ret_1(ID,ADJMT_DT : String);
     Procedure Procedure_Calc_Ret_3(ID,ADJMT_DT : String);
     Procedure Procedure_Calc_Ret_2_1(ID,ADJMT_DT : String);
     Procedure Procedure_Calc_Ret_2_2(ID,ADJMT_DT : String);
     Procedure Procedure_Calc_Hret(ID,ADJMT_DT : String);
     Procedure Procedure_Calc_Bora_Ret(ID,ADJMT_DT : String);
     Procedure Procedure_Calc_Other(ID,ADJMT_DT : String);
     Procedure Procedure_Update_Ret(ID,ADJMT_DT : String);
     procedure Procedure_Get_Work_Days_1;
     procedure Procedure_Get_Work_Days_2;
     procedure Procedure_Calc_Minus_Ret;
     Procedure Procedure_Calc_Tax;
     Procedure Procedure_Get_Days;
     Procedure clear_all_variables;

implementation

uses GBDMT, mutils, Pay, comfunc, GBRETLWT, GBRETIRT;




Procedure P6210_CALC01_PROCEDURE( I_ADMT_DATE  : String ;  {일자}
                                  I_ROW_CNT    : Integer ;
                                  I_WORK_ID    : String ;  {수정자}
                                  I_ITEM_LIST  : TStringList ;
                                  I_MEMO : TMemo ); {처리할 개인번호 배열}
var  i : Integer;
begin
     m_Pay_date := I_ADMT_DATE; m_work_id := I_WORK_ID; m_Row_Cnt := I_ROW_CNT;
     m_Item_List := I_ITEM_LIST;
     m_Memo := I_MEMO;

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
          Procedure_Calc01_Ret('','');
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
          Sql.Add(' SELECT COUNT(ID) CONT FROM GBRETIRT ');
          Sql.Add(' WHERE 1   =   1   ');
          Sql.Add('     AND ID       = ' + '''' + Trim(ID_CALC) + '''         ');
          Sql.Add('     AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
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

     if  ( i_sum = 0 )  then exit;  /////*  퇴직금계산 대상자가 없다면  */

     with  Query2 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT ID                    trt_ID     ,     /*P 개인번호 */          ');
          Sql.Add('          RET_DT                trt_RET_DT ,     /*  퇴직일자 */          ');
          Sql.Add('          SUBSTRING(RET_DT,1,6) tem_RET_YM,/*  퇴직년월  YYYYMM  */ ');
          Sql.Add('          SUBSTRING(RET_DT,1,4) tem_RET_YY,/*  퇴직년    YYYY    */ ');
          Sql.Add('          SUBSTRING(RET_DT,5,2) tem_RET_MM,/*  퇴직월    MM      */ ');
          Sql.Add('          SUBSTRING(RET_DT,7,2) tem_RET_DD,/*  퇴직일    DD      */ ');
          Sql.Add('          ADJMT_DT                  trt_ADJMT_DT   ,     /*  작업일자          */ ');
          Sql.Add('          MID_RET_DT                trt_MID_RET_DT ,     /*  중간퇴직일자      */ ');
          Sql.Add('          SUBSTRING(MID_RET_DT,1,6) tem_MID_RET_YM,/*  중간퇴직년월  YYYYMM*/  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,1,4) tem_MID_RET_YY,/*  중간퇴직년    YYYY  */  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,5,2) tem_MID_RET_MM,/*  중간퇴직월    MM    */  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,7,2) tem_MID_RET_DD,/*  중간퇴직일    DD    */  ');
          Sql.Add('          JOBTYPE_CD                trt_JOBTYPE_CD,     /*  직종코드                    */  ');
          Sql.Add('          NM                        trt_NM,     /*  성명                */     ');
          Sql.Add('          SSN                       trt_SSN,     /*  주민등록번호        */     ');
          Sql.Add('          SUBSTRING(SSN,1,2) tem_SSN_YY,   /*  주민등록번호 - 년   */     ');
          Sql.Add('          SUBSTRING(SSN,3,2) tem_SSN_MM,   /*  주민등록번호 - 월   */     ');
          Sql.Add('          SUBSTRING(SSN,5,2) tem_SSN_DD,   /*  주민등록번호 - 일   */     ');
          Sql.Add('          JOBTYPE1_CD     trt_JOBTYPE1_CD            ,     /*  직종구분            */     ');
          Sql.Add('          POSRK_CD        trt_POSRK_CD               ,     /*  직급코드            */     ');
          Sql.Add('          COST_UNT_CD     trt_COST_UNT_CD            ,     /*  책임회계단위코드    */     ');
          Sql.Add('          CU_DUTY_CD      trt_CU_DUTY_CD             ,     /*  현재직책코드        */     ');
          Sql.Add('          PYSTEP          trt_PYSTEP                 ,     /*  호봉                */     ');
          Sql.Add('          IN_HOSPI_DT     trt_IN_HOSPI_DT            ,     /*  입사일자            */     ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,6) tem_IN_HOSPI_YM,/*  입사년월  YYYYMM  */ ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,4) tem_IN_HOSPI_YY,/*  입사년    YYYY    */ ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,5,2) tem_IN_HOSPI_MM,/*  입사월    MM      */ ');
          Sql.Add('          SUBSTRING(IN_HOSPI_DT,7,2) tem_IN_HOSPI_DD,/*  입사일    DD      */ ');
          Sql.Add('          TELEPHONE             trt_TELEPHONE              ,     /*  연락처             */       ');
          Sql.Add('          ADDR                  trt_ADDR                   ,     /*  주소               */       ');
          Sql.Add('          RET_RSN               trt_RET_RSN                ,     /*  퇴직사유           */       ');
          Sql.Add('          T_WK_DAYS             trt_T_WK_DAYS              ,     /*  총근무일수         */       ');
          Sql.Add('          RET_ALW               trt_RET_ALW                ,     /*  퇴직수당           */       ');
          Sql.Add('          RET_INCM_D            trt_RET_INCM_D             ,     /*  퇴직소득공제       */       ');
          Sql.Add('          RET_INCM_T            trt_RET_INCM_T             ,     /*  퇴직소득과세표준   */       ');
          Sql.Add('          AVR_TAXST             trt_AVR_TAXST              ,     /*  연평균과세표준     */       ');
          Sql.Add('          EXP_WORKAT            trt_EXP_WORKAT             ,     /*  연평균과산출세액   */       ');
          Sql.Add('          COMPUT_TAX            trt_COMPUT_TAX             ,     /*  산출세액           */       ');
          Sql.Add('          TAXD                  trt_TAXD                   ,     /*  세액공제           */       ');
          Sql.Add('          GATAX                 trt_GATAX                  ,     /*  갑근세             */       ');
          Sql.Add('          RES_TAX               trt_RES_TAX                ,     /*  주민세             */       ');
          Sql.Add('          DB_MON_CNT            trt_DB_MON_CNT             ,     /*  감액월수           */       ');
          Sql.Add('          PA_MON_CNT            trt_PA_MON_CNT             ,     /*  파견월수           */       ');
          Sql.Add('          ACCU_MON              trt_ACCU_MON               ,     /*  누적월수           */       ');
          Sql.Add('          ACCU_YR               trt_ACCU_YR                ,     /*  누적년수           */       ');
          Sql.Add('          RETMN_APP             trt_RETMN_APP              ,     /*  퇴직금적용율       */       ');
          Sql.Add('          YEAR_YN               trt_YEAR_YN                ,     /*  잔여개월을 1년으로 */       ');
          Sql.Add('          HRET_YN               trt_HRET_YN                ,     /*  명예퇴직여부       */       ');
          Sql.Add('          HRET_ALW              trt_HRET_ALW               ,     /*  명예퇴직수당       */       ');
          Sql.Add('          RINSU_MONY            trt_RINSU_MONY             ,     /*  단체퇴직보험금     */       ');
          Sql.Add('          YMVAC                 trt_YMVAC                  ,     /*  년월차             */       ');
          Sql.Add('          AVR_SALARY            trt_AVR_SALARY             ,     /*  평균임금           */       ');
          Sql.Add('          RET_MONY              trt_RET_MONY               ,     /*  퇴직금             */       ');
          Sql.Add('          B_OTH_PY              trt_B_OTH_PY               ,     /*  상여금별도지급     */       ');
          Sql.Add('          HOLI_PY               trt_HOLI_PY                ,     /*  휴일별도지급       */       ');
          Sql.Add('          OT_PY                 trt_OT_PY                  ,     /*  시간외별도지급     */       ');
          Sql.Add('          NGT_PY                trt_NGT_PY                 ,     /*  야간별도지급       */       ');
          Sql.Add('          NPEN_BON              trt_NPEN_BON               ,     /*  퇴직전환금본인부담 */       ');
          Sql.Add('          NPEN_PA               trt_NPEN_PA                ,     /*  퇴직전환금파견부담 */       ');
          Sql.Add('          MEAL_SPRT_RET         trt_MEAL_SPRT_RET          ,     /*  급식비 환입        */       ');
          Sql.Add('          TRAF_SPRT_RET         trt_TRAF_SPRT_RET          ,     /*  교통비 환입        */       ');
          Sql.Add('          NOREST_RET            trt_NOREST_RET             ,     /*  월차수당           */       ');
          Sql.Add('          CAREINS_MN            trt_CAREINS_MN             ,     /*  의료보험료         */       ');
          Sql.Add('          PY_RET                trt_PY_RET                 ,     /*  급여환입           */       ');
          Sql.Add('          TAX_RET               trt_TAX_RET                ,     /*  세액공제(환입)     */       ');
          Sql.Add('          CREDIT_ATTMONY        trt_CREDIT_ATTMONY         ,     /*  채권압류금         */       ');
          Sql.Add('          EMP_INS               trt_EMP_INS                ,     /*  고용보험료         */       ');
          Sql.Add('          NORMAL_SAL            trt_NORMAL_SAL             ,     /*  통상임금           */       ');
          Sql.Add('          REAL_RET_MN           trt_REAL_RET_MN            ,     /*  퇴직금실입금액     */       ');
          Sql.Add('          RPT_ACCU_MON          trt_RPT_ACCU_MON           ,     /*  원천징수용 누적월수*/       ');
          Sql.Add('          RPT_ACCU_YR           trt_RPT_ACCU_YR            ,     /*  원천징수용 누적년수*/       ');
          Sql.Add('          RPT_MON_MONY          trt_RPT_MON_MONY           ,     /*  잔여개월분 금액  */         ');
          Sql.Add('          RPT_MINUS_MONY        trt_RPT_MINUS_MONY         ,     /*  감액금액         */         ');
          Sql.Add('          RPT_96_TERM           trt_RPT_96_TERM            ,     /*  임상교수직 96년이후 근무일수 */  ');
          Sql.Add('          RPT_HRET_RMD_MON      trt_RPT_HRET_RMD_MON       ,     /*  명예퇴직시 정년까지의 월수 */    ');
          Sql.Add('          RPT_RET_ALW_APP       trt_RPT_RET_ALW_APP        ,     /*  퇴직수당 적용율    */            ');
          Sql.Add('          RPT_BORA_RET_MONY     trt_RPT_BORA_RET_MONY      ,     /*  보라매부담 퇴직금  */            ');
          Sql.Add('          RPT_BORA_RET_ALW      trt_RPT_BORA_RET_ALW       ,     /*  보라매부담 퇴직수당*/            ');
          Sql.Add('          RPT_BORA_HRET_ALW     trt_RPT_BORA_HRET_ALW            /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('   FROM  GBRETIRT                                          ');
          Sql.Add('   WHERE  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('     AND  ID       =  ISNULL(' + '''' + Trim(ID_CALC) + ''', ID)                 ');
          Sql.Add('   ORDER BY ID                                             ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
     end;
     if Query2.RecordCount > 0 then
     begin
          with Query2 do
          begin
              First;
              while Not Eof do
              begin
                    clear_all_variables;
                    trt_ID                  := FieldByName('trt_ID'               ).AsString;
                    trt_RET_DT              := FieldByName('trt_RET_DT'           ).AsString;
                    tem_RET_YM              := FieldByName('tem_RET_YM'           ).AsString;
                    tem_RET_YY              := FieldByName('tem_RET_YY'           ).AsString;
                    tem_RET_MM              := FieldByName('tem_RET_MM'           ).AsString;
                    tem_RET_DD              := FieldByName('tem_RET_DD'           ).AsString;
                    trt_ADJMT_DT            := FieldByName('trt_ADJMT_DT'         ).AsString;
                    trt_MID_RET_DT          := FieldByName('trt_MID_RET_DT'       ).AsString;
                    tem_MID_RET_YM          := FieldByName('tem_MID_RET_YM'       ).AsString;
                    tem_MID_RET_YY          := FieldByName('tem_MID_RET_YY'       ).AsString;
                    tem_MID_RET_MM          := FieldByName('tem_MID_RET_MM'       ).AsString;
                    tem_MID_RET_DD          := FieldByName('tem_MID_RET_DD'       ).AsString;
                    trt_JOBTYPE_CD          := FieldByName('trt_JOBTYPE_CD'       ).AsString;
                    trt_NM                  := FieldByName('trt_NM'               ).AsString;
                    trt_SSN                 := FieldByName('trt_SSN'              ).AsString;
                    tem_SSN_YY              := FieldByName('tem_SSN_YY'           ).AsString;
                    tem_SSN_MM              := FieldByName('tem_SSN_MM'           ).AsString;
                    tem_SSN_DD              := FieldByName('tem_SSN_DD'           ).AsString;
                    trt_JOBTYPE1_CD         := FieldByName('trt_JOBTYPE1_CD'      ).AsString;
                    trt_POSRK_CD            := FieldByName('trt_POSRK_CD'         ).AsString;
                    trt_COST_UNT_CD         := FieldByName('trt_COST_UNT_CD'      ).AsString;
                    trt_CU_DUTY_CD          := FieldByName('trt_CU_DUTY_CD'       ).AsString;
                    trt_PYSTEP              := FieldByName('trt_PYSTEP'           ).AsString;
                    trt_IN_HOSPI_DT         := FieldByName('trt_IN_HOSPI_DT'      ).AsString;
                    tem_IN_HOSPI_YM         := FieldByName('tem_IN_HOSPI_YM'      ).AsString;
                    tem_IN_HOSPI_YY         := FieldByName('tem_IN_HOSPI_YY'      ).AsString;
                    tem_IN_HOSPI_MM         := FieldByName('tem_IN_HOSPI_MM'      ).AsString;
                    tem_IN_HOSPI_DD         := FieldByName('tem_IN_HOSPI_DD'      ).AsString;
                    trt_TELEPHONE           := FieldByName('trt_TELEPHONE'        ).AsString;
                    trt_ADDR                := FieldByName('trt_ADDR'             ).AsString;
                    trt_RET_RSN             := FieldByName('trt_RET_RSN'          ).AsString;
                    trt_T_WK_DAYS           := FieldByName('trt_T_WK_DAYS'        ).AsInteger;


                    trt_DB_MON_CNT          := FieldByName('trt_DB_MON_CNT'       ).AsInteger;
                    trt_PA_MON_CNT          := FieldByName('trt_PA_MON_CNT'       ).AsInteger;
                    trt_YMVAC               := FieldByName('trt_YMVAC'            ).AsInteger;
                    trt_YEAR_YN             := FieldByName('trt_YEAR_YN'          ).AsString;
                    trt_HRET_YN             := FieldByName('trt_HRET_YN'          ).AsString;
                    trt_NPEN_BON            := FieldByName('trt_NPEN_BON'         ).AsInteger;
                    trt_NPEN_PA             := FieldByName('trt_NPEN_PA'          ).AsInteger;   
                    trt_MEAL_SPRT_RET       := FieldByName('trt_MEAL_SPRT_RET'    ).AsInteger;
                    trt_TRAF_SPRT_RET       := FieldByName('trt_TRAF_SPRT_RET'    ).AsInteger;
                    trt_NOREST_RET          := FieldByName('trt_NOREST_RET'       ).AsInteger;
                    trt_CAREINS_MN          := FieldByName('trt_CAREINS_MN'       ).AsInteger;
                    trt_PY_RET              := FieldByName('trt_PY_RET'           ).AsInteger;   
                    trt_TAX_RET             := FieldByName('trt_TAX_RET'          ).AsInteger;
                    trt_CREDIT_ATTMONY      := FieldByName('trt_CREDIT_ATTMONY'   ).AsInteger;
                    trt_B_OTH_PY            := FieldByName('trt_B_OTH_PY'         ).AsInteger;



(*
                    trt_RET_ALW             := FieldByName('trt_RET_ALW'          ).AsInteger;
                    trt_RET_INCM_D          := FieldByName('trt_RET_INCM_D'       ).AsInteger;
                    trt_RET_INCM_T          := FieldByName('trt_RET_INCM_T'       ).AsInteger;
                    trt_AVR_TAXST           := FieldByName('trt_AVR_TAXST'        ).AsInteger;
                    trt_EXP_WORKAT          := FieldByName('trt_EXP_WORKAT'       ).AsInteger;   
                    trt_COMPUT_TAX          := FieldByName('trt_COMPUT_TAX'       ).AsInteger;
                    trt_TAXD                := FieldByName('trt_TAXD'             ).AsInteger;   
                    trt_GATAX               := FieldByName('trt_GATAX'            ).AsInteger;
                    trt_RES_TAX             := FieldByName('trt_RES_TAX'          ).AsInteger;
                    trt_DB_MON_CNT          := FieldByName('trt_DB_MON_CNT'       ).AsInteger;
                    trt_PA_MON_CNT          := FieldByName('trt_PA_MON_CNT'       ).AsInteger;
                    trt_ACCU_MON            := FieldByName('trt_ACCU_MON'         ).AsInteger;
                    trt_ACCU_YR             := FieldByName('trt_ACCU_YR'          ).AsInteger;
                    trt_RETMN_APP           := FieldByName('trt_RETMN_APP'        ).AsInteger;
                    trt_YEAR_YN             := FieldByName('trt_YEAR_YN'          ).AsString;
                    trt_HRET_YN             := FieldByName('trt_HRET_YN'          ).AsString;
                    trt_HRET_ALW            := FieldByName('trt_HRET_ALW'         ).AsInteger;
                    trt_RINSU_MONY          := FieldByName('trt_RINSU_MONY'       ).AsInteger;   
                    trt_YMVAC               := FieldByName('trt_YMVAC'            ).AsInteger;
                    trt_AVR_SALARY          := FieldByName('trt_AVR_SALARY'       ).AsInteger;
                    trt_RET_MONY            := FieldByName('trt_RET_MONY'         ).AsInteger;   
                    trt_B_OTH_PY            := FieldByName('trt_B_OTH_PY'         ).AsInteger;   
                    trt_HOLI_PY             := FieldByName('trt_HOLI_PY'          ).AsInteger;   
                    trt_OT_PY               := FieldByName('trt_OT_PY'            ).AsInteger;
                    trt_NGT_PY              := FieldByName('trt_NGT_PY'           ).AsInteger;   
                    trt_NPEN_BON            := FieldByName('trt_NPEN_BON'         ).AsInteger;   
                    trt_NPEN_PA             := FieldByName('trt_NPEN_PA'          ).AsInteger;   
                    trt_MEAL_SPRT_RET       := FieldByName('trt_MEAL_SPRT_RET'    ).AsInteger;
                    trt_TRAF_SPRT_RET       := FieldByName('trt_TRAF_SPRT_RET'    ).AsInteger;
                    trt_NOREST_RET          := FieldByName('trt_NOREST_RET'       ).AsInteger;
                    trt_CAREINS_MN          := FieldByName('trt_CAREINS_MN'       ).AsInteger;
                    trt_PY_RET              := FieldByName('trt_PY_RET'           ).AsInteger;   
                    trt_TAX_RET             := FieldByName('trt_TAX_RET'          ).AsInteger;
                    trt_CREDIT_ATTMONY      := FieldByName('trt_CREDIT_ATTMONY'   ).AsInteger;
                    trt_EMP_INS             := FieldByName('trt_EMP_INS'          ).AsInteger;   
                    trt_NORMAL_SAL          := FieldByName('trt_NORMAL_SAL'       ).AsInteger;
                    trt_REAL_RET_MN         := FieldByName('trt_REAL_RET_MN'      ).AsInteger;
                    trt_RPT_ACCU_MON        := FieldByName('trt_RPT_ACCU_MON'     ).AsInteger;
                    trt_RPT_ACCU_YR         := FieldByName('trt_RPT_ACCU_YR'      ).AsInteger;
                    trt_RPT_MON_MONY        := FieldByName('trt_RPT_MON_MONY'     ).AsInteger;
                    trt_RPT_MINUS_MONY      := FieldByName('trt_RPT_MINUS_MONY'   ).AsInteger;
                    trt_RPT_96_TERM         := FieldByName('trt_RPT_96_TERM'      ).AsInteger;   
                    trt_RPT_HRET_RMD_MON    := FieldByName('trt_RPT_HRET_RMD_MON' ).AsInteger;
                    trt_RPT_RET_ALW_APP     := FieldByName('trt_RPT_RET_ALW_APP'  ).AsInteger;
                    trt_RPT_BORA_RET_MONY   := FieldByName('trt_RPT_BORA_RET_MONY').AsInteger;
                    trt_RPT_BORA_RET_ALW    := FieldByName('trt_RPT_BORA_RET_ALW' ).AsInteger;
                    trt_RPT_BORA_HRET_ALW   := FieldByName('trt_RPT_BORA_HRET_ALW').AsInteger;
*)                    
                   /////* 입사일 및 퇴직일 변수 할당 */
                   Procedure_Get_In_Ret;
                   /////* 직종이 임상교수일 경우 */
                   if (trt_JOBTYPE_CD= '13' ) or
                      (trt_JOBTYPE_CD= '23' ) or
                      (trt_JOBTYPE_CD= '80' )  then
                   begin
                        /////* 누적 년수 및 월수 구하기 */
                        Procedure_Get_Acc;
                        /////* 1995-12-31후 입사자일 경우 */
                        if ( WK_ENTYMD > 19951231 ) then
                             Procedure_Calc_Ret_3(trt_ID ,trt_ADJMT_DT) /////* 퇴직금 계산 */
                        else
                        begin
                             Procedure_Calc_Ret_2_1(trt_ID ,trt_ADJMT_DT);  /////* 1995-12-31 이전 퇴직금 계산 */
                             Procedure_Calc_Ret_2_2(trt_ID ,trt_ADJMT_DT);  /////* 1996-01-01 이후 퇴직금 계산 */
                        end;
                   end
                   else
                        Procedure_Calc_Ret_1(trt_ID ,trt_ADJMT_DT); /////* 임상교수직 외의 직종 퇴직금 계산 */

                   /////* 명예퇴직수당 계산 */
                   Procedure_Calc_Hret(trt_ID ,trt_ADJMT_DT);

                   /////* 보라매 부담금 계산 */
                   Procedure_Calc_Bora_Ret(trt_ID ,trt_ADJMT_DT);

                   /////* 세금계산 (원천징수영수증) */
                   //WK_FAVPAY;

                   /////* 기타 금액 계산 */
                   Procedure_Calc_Other(trt_ID ,trt_ADJMT_DT);

                   /////* 퇴직내역을 Table에 저장 */
                   Procedure_Update_Ret(trt_ID ,trt_ADJMT_DT);

                   Query2.next;
              end;  /////* end of while- 모든 해당직원의 퇴직금을 계산한다. */
          end;
     end;
end;

///*----------------------------------------------------------------------------*
// *    퇴직금계산                                                              *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc02_Ret( ID_CALC,ADJMT_DT : String);
var
    i_sum : double ;
    fail_cnt : Integer;
begin
     ///* 퇴직금 계산 인원수 or 개인 존재 여부 */
     i_sum := Function_Get_WorkID_Count(ID_CALC,ADJMT_DT);

     if  ( i_sum = 0 )  then exit;  /////*  퇴직금계산 대상자가 없다면  */

     with  Query2 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT ID                     ,     /*P 개인번호 */          ');
          Sql.Add('          ADJMT_DT               ,     /*  작업일자          */ ');
          Sql.Add('          MID_RET_DT             ,     /*  중간퇴직일자      */ ');
          Sql.Add('          SUBSTRING(MID_RET_DT,1,6) MID_RET_YM,/*  중간퇴직년월  YYYYMM*/  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,1,4) MID_RET_YY,/*  중간퇴직년    YYYY  */  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,5,2) MID_RET_MM,/*  중간퇴직월    MM    */  ');
          Sql.Add('          SUBSTRING(MID_RET_DT,7,2) MID_RET_DD,/*  중간퇴직일    DD    */  ');
          Sql.Add('          JOBTYPE_CD             ,     /*  직종코드                    */  ');
          Sql.Add('          NM                     ,     /*  성명                */     ');
          Sql.Add('          SSN                    ,     /*  주민등록번호        */     ');
          Sql.Add('          SUBSTRING(SSN,1,2) SSN_YY,   /*  주민등록번호 - 년   */     ');
          Sql.Add('          SUBSTRING(SSN,3,2) SSN_MM,   /*  주민등록번호 - 월   */     ');
          Sql.Add('          SUBSTRING(SSN,5,2) SSN_DD,   /*  주민등록번호 - 일   */     ');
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
          Sql.Add('          TELEPHONE              ,     /*  연락처             */       ');
          Sql.Add('          ADDR                   ,     /*  주소               */       ');
          Sql.Add('          RET_RSN                ,     /*  퇴직사유           */       ');
          Sql.Add('          T_WK_DAYS              ,     /*  총근무일수         */       ');
          Sql.Add('          RET_ALW                ,     /*  퇴직수당           */       ');
          Sql.Add('          RET_INCM_D             ,     /*  퇴직소득공제       */       ');
          Sql.Add('          RET_INCM_T             ,     /*  퇴직소득과세표준   */       ');
          Sql.Add('          AVR_TAXST              ,     /*  연평균과세표준     */       ');
          Sql.Add('          EXP_WORKAT             ,     /*  연평균과산출세액   */       ');
          Sql.Add('          COMPUT_TAX             ,     /*  산출세액           */       ');
          Sql.Add('          TAXD                   ,     /*  세액공제           */       ');
          Sql.Add('          GATAX                  ,     /*  갑근세             */       ');
          Sql.Add('          RES_TAX                ,     /*  주민세             */       ');
          Sql.Add('          DB_MON_CNT             ,     /*  감액월수           */       ');
          Sql.Add('          PA_MON_CNT             ,     /*  파견월수           */       ');
          Sql.Add('          ACCU_MON               ,     /*  누적월수           */       ');
          Sql.Add('          ACCU_YR                ,     /*  누적년수           */       ');
          Sql.Add('          RETMN_APP              ,     /*  퇴직금적용율       */       ');
          Sql.Add('          YEAR_YN                ,     /*  잔여개월을 1년으로 */       ');
          Sql.Add('          HRET_YN                ,     /*  명예퇴직여부       */       ');
          Sql.Add('          HRET_ALW               ,     /*  명예퇴직수당       */       ');
          Sql.Add('          RINSU_MONY             ,     /*  단체퇴직보험금     */       ');
          Sql.Add('          YMVAC                  ,     /*  년월차             */       ');
          Sql.Add('          AVR_SALARY             ,     /*  평균임금           */       ');
          Sql.Add('          RET_MONY               ,     /*  퇴직금             */       ');
          Sql.Add('          B_OTH_PY               ,     /*  상여금별도지급     */       ');
          Sql.Add('          HOLI_PY                ,     /*  휴일별도지급       */       ');
          Sql.Add('          OT_PY                  ,     /*  시간외별도지급     */       ');
          Sql.Add('          NGT_PY                 ,     /*  야간별도지급       */       ');
          Sql.Add('          NPEN_BON               ,     /*  퇴직전환금본인부담 */       ');
          Sql.Add('          NPEN_PA                ,     /*  퇴직전환금파견부담 */       ');
          Sql.Add('          MEAL_SPRT_RET          ,     /*  급식비 환입        */       ');
          Sql.Add('          TRAF_SPRT_RET          ,     /*  교통비 환입        */       ');
          Sql.Add('          NOREST_RET             ,     /*  월차수당           */       ');
          Sql.Add('          CAREINS_MN             ,     /*  의료보험료         */       ');
          Sql.Add('          PY_RET                 ,     /*  급여환입           */       ');
          Sql.Add('          TAX_RET                ,     /*  세액공제(환입)     */       ');
          Sql.Add('          CREDIT_ATTMONY         ,     /*  채권압류금         */       ');
          Sql.Add('          EMP_INS                ,     /*  고용보험료         */       ');
          Sql.Add('          NORMAL_SAL             ,     /*  통상임금           */       ');
          Sql.Add('          REAL_RET_MN            ,     /*  퇴직금실입금액     */       ');
          Sql.Add('          RPT_ACCU_MON           ,     /*  원천징수용 누적월수*/       ');
          Sql.Add('          RPT_ACCU_YR            ,     /*  원천징수용 누적년수*/       ');
          Sql.Add('          RPT_MON_MONY           ,     /*  잔여개월분 금액  */         ');
          Sql.Add('          RPT_MINUS_MONY         ,     /*  감액금액         */         ');
          Sql.Add('          RPT_96_TERM            ,     /*  임상교수직 96년이후 근무일수 */  ');
          Sql.Add('          RPT_HRET_RMD_MON       ,     /*  명예퇴직시 정년까지의 월수 */    ');
          Sql.Add('          RPT_RET_ALW_APP        ,     /*  퇴직수당 적용율    */            ');
          Sql.Add('          RPT_BORA_RET_MONY      ,     /*  보라매부담 퇴직금  */            ');
          Sql.Add('          RPT_BORA_RET_ALW       ,     /*  보라매부담 퇴직수당*/            ');
          Sql.Add('          RPT_BORA_HRET_ALW            /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('   FROM  GBRETIRT                                          ');
          Sql.Add('   WHERE  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''       ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('     AND  ID       =  ISNULL(' + '''' + Trim(ID_CALC) + ''', ID)                 ');
          Sql.Add('   ORDER BY ID           ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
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

               Procedure_Calc_Ret_1(trt_ID ,trt_ADJMT_DT); /////* 임상교수직 외의 직종 퇴직금 계산 */
               /////* 보라매 부담금 계산 */
               Procedure_Calc_Bora_Ret(trt_ID ,trt_ADJMT_DT);

               /////* 세금계산 (원천징수영수증) */
               Procedure_Calc_Tax;

               /////* 기타 금액 계산 */
               Procedure_Calc_Other(trt_ID ,trt_ADJMT_DT);

               Query2.Post;
               /////* 퇴직내역을 Table에 저장 */
               Procedure_Update_Ret(trt_ID ,trt_ADJMT_DT);

               Query2.next;
          end;  /////* end of while- 모든 해당직원의 퇴직금을 계산한다. */
     end;
end;


///*----------------------------------------------------------------------------*
// *    계산된 자료를 퇴직 내역 Table에 저장                                    *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Update_Ret(ID,ADJMT_DT : String);
begin
     if ( trt_RET_MONY  = 0 ) then exit;
     {
        dce_dbgwrite (DCE_LOG_ERROR,"<퇴직금이 없어서 퇴직내역을 Update하지 않음 >. RET_MONY = %d, ID = %s \n",
                                                                                    trt_RET_MONY,  trt_ID.arr );
        return( FAILURE );
        g_error = TRUE; /*  sql error */
     }

     with Query3 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  UPDATE GBRETIRT SET  ');
               Sql.Add('    ID                =  ' + '''' + Trim(trt_ID )          + '''      ,     /* 개인번호                     */  ');
               Sql.Add('    RET_DT            =  ' + '''' + Trim(trt_RET_DT )      + '''      ,     /* 퇴직일자                     */  ');
               Sql.Add('    ADJMT_DT          =  ' + '''' + Trim(ADJMT_DT)                                   + '''      ,     /* 작업일자                     */  ');
               Sql.Add('    MID_RET_DT        =  ' + '''' + Trim(trt_MID_RET_DT )  + '''      ,     /* 중간퇴직일자                 */  ');
               Sql.Add('    JOBTYPE_CD        =  ' + '''' + Trim(trt_JOBTYPE_CD )  + '''      ,     /* 직종코드                     */  ');
               Sql.Add('    NM                =  ' + '''' + Trim(trt_NM )          + '''      ,     /* 성명                         */  ');
               Sql.Add('    SSN               =  ' + '''' + Trim(trt_SSN )         + '''      ,     /* 주민등록번호                 */  ');
               Sql.Add('    JOBTYPE1_CD       =  ' + '''' + Trim(trt_JOBTYPE1_CD ) + '''      ,     /* 직종구분                     */  ');
               Sql.Add('    POSRK_CD          =  ' + '''' + Trim(trt_POSRK_CD )    + '''      ,     /* 직급코드                     */  ');
               Sql.Add('    COST_UNT_CD       =  ' + '''' + Trim(trt_COST_UNT_CD ) + '''      ,     /* 책임회계단위코드             */  ');
               Sql.Add('    CU_DUTY_CD        =  ' + '''' + Trim(trt_CU_DUTY_CD )  + '''      ,     /* 현재직책코드                 */  ');
               Sql.Add('    PYSTEP            =  ' + '''' + Trim(trt_PYSTEP )      + '''      ,     /* 호봉                         */  ');
               Sql.Add('    IN_HOSPI_DT       =  ' + '''' + Trim(trt_IN_HOSPI_DT ) + '''      ,     /* 입사일자                     */  ');
               Sql.Add('    TELEPHONE         =  ' + '''' + Trim(trt_TELEPHONE )   + '''      ,     /* 연락처                       */  ');
               Sql.Add('    ADDR              =  ' + '''' + Trim(trt_ADDR )        + '''      ,     /* 주소                         */  ');
               Sql.Add('    RET_RSN           =  ' + '''' + Trim(trt_RET_RSN )     + '''      ,     /* 퇴직사유                     */  ');
               Sql.Add('    T_WK_DAYS         =  ' + fnStrToFloatReturnStrValue(trt_T_WK_DAYS )         + '   ,     /* 총근무일수                   */  ');
               Sql.Add('    RET_ALW           =  ' + fnStrToFloatReturnStrValue(trt_RET_ALW )           + '   ,     /* 퇴직수당                     */  ');
               Sql.Add('    RET_INCM_D        =  ' + fnStrToFloatReturnStrValue(trt_RET_INCM_D )        + '   ,     /* 퇴직소득공제                 */  ');
               Sql.Add('    RET_INCM_T        =  ' + fnStrToFloatReturnStrValue(trt_RET_INCM_T )        + '   ,     /* 퇴직소득과세표준             */  ');
               Sql.Add('    AVR_TAXST         =  ' + fnStrToFloatReturnStrValue(trt_AVR_TAXST )         + '   ,     /* 평균과세표준                 */  ');
               Sql.Add('    EXP_WORKAT        =  ' + fnStrToFloatReturnStrValue(trt_EXP_WORKAT )        + '   ,     /* 연평균산출세액               */  ');
               Sql.Add('    COMPUT_TAX        =  ' + fnStrToFloatReturnStrValue(trt_COMPUT_TAX )        + '   ,     /* 산출세액                     */  ');
               Sql.Add('    TAXD              =  ' + fnStrToFloatReturnStrValue(trt_TAXD )              + '   ,     /* 세액공제                     */  ');
               Sql.Add('    GATAX             =  ' + fnStrToFloatReturnStrValue(trt_GATAX )             + '   ,     /* 갑근세                       */  ');
               Sql.Add('    RES_TAX           =  ' + fnStrToFloatReturnStrValue(trt_RES_TAX )           + '   ,     /* 주민세                       */  ');
               Sql.Add('    DB_MON_CNT        =  ' + fnStrToFloatReturnStrValue(trt_DB_MON_CNT )        + '   ,     /* 감액월수                     */  ');
               Sql.Add('    PA_MON_CNT        =  ' + fnStrToFloatReturnStrValue(trt_PA_MON_CNT )        + '   ,     /* 파견월수                     */  ');
               Sql.Add('    ACCU_MON          =  ' + fnStrToFloatReturnStrValue(trt_ACCU_MON )          + '   ,     /* 누적월수                     */  ');
               Sql.Add('    ACCU_YR           =  ' + fnStrToFloatReturnStrValue(trt_ACCU_YR )           + '   ,     /* 누적년수                     */  ');
               Sql.Add('    RETMN_APP         =  ' + fnStrToFloatReturnStrValue(trt_RETMN_APP )         + '   ,     /* 퇴직금적용율                 */  ');
               Sql.Add('    YEAR_YN           =  ' + '''' + Trim(trt_YEAR_YN )                          + ''' ,     /* 잔여개월을 1년으로           */  ');
               Sql.Add('    HRET_YN           =  ' + '''' + Trim(trt_HRET_YN )                          + ''' ,     /* 명예퇴직여부                 */  ');
               Sql.Add('    HRET_ALW          =  ' + fnStrToFloatReturnStrValue(trt_HRET_ALW )          + '   ,     /* 명예퇴직수당                 */  ');
               Sql.Add('    RINSU_MONY        =  ' + fnStrToFloatReturnStrValue(trt_RINSU_MONY )        + '   ,     /* 단체퇴직보험금               */  ');
               Sql.Add('    YMVAC             =  ' + fnStrToFloatReturnStrValue(trt_YMVAC )             + '   ,     /* 년월차                       */  ');
               Sql.Add('    AVR_SALARY        =  ' + fnStrToFloatReturnStrValue(trt_AVR_SALARY )        + '   ,     /* 평균임금                     */  ');
               Sql.Add('    RET_MONY          =  ' + fnStrToFloatReturnStrValue(trt_RET_MONY )          + '   ,     /* 퇴직금                       */  ');
               Sql.Add('    B_OTH_PY          =  ' + fnStrToFloatReturnStrValue(trt_B_OTH_PY )          + '   ,     /* 상여금별도지급               */  ');
               Sql.Add('    HOLI_PY           =  ' + fnStrToFloatReturnStrValue(trt_HOLI_PY )           + '   ,     /* 휴일별도지급                 */  ');
               Sql.Add('    OT_PY             =  ' + fnStrToFloatReturnStrValue(trt_OT_PY )             + '   ,     /* 시간외별도지급               */  ');
               Sql.Add('    NGT_PY            =  ' + fnStrToFloatReturnStrValue(trt_NGT_PY )            + '   ,     /* 야간별도지급                 */  ');
               Sql.Add('    NPEN_BON          =  ' + fnStrToFloatReturnStrValue(trt_NPEN_BON )          + '   ,     /* 퇴직전환금본인부담           */  ');
               Sql.Add('    NPEN_PA           =  ' + fnStrToFloatReturnStrValue(trt_NPEN_PA )           + '   ,     /* 퇴직전환금파견지부담         */  ');
               Sql.Add('    MEAL_SPRT_RET     =  ' + fnStrToFloatReturnStrValue(trt_MEAL_SPRT_RET )     + '   ,     /* 급식비 환입                  */  ');
               Sql.Add('    TRAF_SPRT_RET     =  ' + fnStrToFloatReturnStrValue(trt_TRAF_SPRT_RET )     + '   ,     /* 교통비 환입                  */  ');
               Sql.Add('    NOREST_RET        =  ' + fnStrToFloatReturnStrValue(trt_NOREST_RET )        + '   ,     /* 월차수당 환입                */  ');
               Sql.Add('    CAREINS_MN        =  ' + fnStrToFloatReturnStrValue(trt_CAREINS_MN )        + '   ,     /* 의료보험료                   */  ');
               Sql.Add('    PY_RET            =  ' + fnStrToFloatReturnStrValue(trt_PY_RET )            + '   ,     /* 급여 환입                    */  ');
               Sql.Add('    TAX_RET           =  ' + fnStrToFloatReturnStrValue(trt_TAX_RET )           + '   ,     /* 세액공제(환입)               */  ');
               Sql.Add('    CREDIT_ATTMONY    =  ' + fnStrToFloatReturnStrValue(trt_CREDIT_ATTMONY )    + '   ,     /* 채권압류금                   */  ');
               Sql.Add('    EMP_INS           =  ' + fnStrToFloatReturnStrValue(trt_EMP_INS )           + '   ,     /* 고용보험료                   */  ');
               Sql.Add('    NORMAL_SAL        =  ' + fnStrToFloatReturnStrValue(trt_NORMAL_SAL )        + '   ,     /* 통상임금                     */  ');
               Sql.Add('    REAL_RET_MN       =  ' + fnStrToFloatReturnStrValue(trt_REAL_RET_MN )       + '   ,     /* 퇴직금실입금액               */  ');
               Sql.Add('    RPT_ACCU_MON      =  ' + fnStrToFloatReturnStrValue(trt_RPT_ACCU_MON )      + '   ,     /* 원천징수용 누적월수          */  ');
               Sql.Add('    RPT_ACCU_YR       =  ' + fnStrToFloatReturnStrValue(trt_RPT_ACCU_YR )       + '   ,     /* 원천징수용 누적년수          */  ');
               Sql.Add('    RPT_MON_MONY      =  ' + fnStrToFloatReturnStrValue(trt_RPT_MON_MONY )      + '   ,     /* 잔여개월분 금액              */  ');
               Sql.Add('    RPT_MINUS_MONY    =  ' + fnStrToFloatReturnStrValue(trt_RPT_MINUS_MONY )    + '   ,     /* 감액금액                     */  ');
               Sql.Add('    RPT_96_TERM       =  ' + fnStrToFloatReturnStrValue(trt_RPT_96_TERM )       + '   ,     /* 임상교수직 96년이후 근무일수 */  ');
               Sql.Add('    RPT_HRET_RMD_MON  =  ' + fnStrToFloatReturnStrValue(trt_RPT_HRET_RMD_MON )  + '   ,     /* 명예퇴직시 정년까지의 월수   */  ');
               Sql.Add('    RPT_RET_ALW_APP   =  ' + fnStrToFloatReturnStrValue(trt_RPT_RET_ALW_APP )   + '   ,     /* 퇴직수당 적용율              */  ');
               Sql.Add('    RPT_BORA_RET_MONY =  ' + fnStrToFloatReturnStrValue(trt_RPT_BORA_RET_MONY ) + '   ,     /* 보라매부담 퇴직금            */  ');
               Sql.Add('    RPT_BORA_RET_ALW  =  ' + fnStrToFloatReturnStrValue(trt_RPT_BORA_RET_ALW )  + '   ,     /* 보라매부담 퇴직수당          */  ');
               Sql.Add('    RPT_BORA_HRET_ALW =  ' + fnStrToFloatReturnStrValue(trt_RPT_BORA_HRET_ALW ) + '   ,     /* 보라매부담 명예퇴직수당      */  ');
               Sql.Add('    EDIT_DT           =  CONVERT(CHAR(8),GETDATE(),112),                                                              /* 수정일                */  ');
               Sql.Add('    EDIT_ID           =  ' + '''' + Trim(m_work_id)                                                       + '''                     /* 수정자                   */  ');
               Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
               Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
{
               Sql.Add('  UPDATE GBRETIRT SET  ');
               Sql.Add('    ID                =  :ID                    ,     /* 개인번호                     */  ');
               Sql.Add('    RET_DT            =  :RET_DT                ,     /* 퇴직일자                     */  ');
               Sql.Add('    ADJMT_DT          =  :ADJMT_DT              ,     /* 작업일자                     */  ');
               Sql.Add('    MID_RET_DT        =  :MID_RET_DT            ,     /* 중간퇴직일자                 */  ');
               Sql.Add('    JOBTYPE_CD        =  :JOBTYPE_CD            ,     /* 직종코드                     */  ');
               Sql.Add('    NM                =  :NM                    ,     /* 성명                         */  ');
               Sql.Add('    SSN               =  :SSN                   ,     /* 주민등록번호                 */  ');
               Sql.Add('    JOBTYPE1_CD       =  :JOBTYPE1_CD           ,     /* 직종구분                     */  ');
               Sql.Add('    POSRK_CD          =  :POSRK_CD              ,     /* 직급코드                     */  ');
               Sql.Add('    COST_UNT_CD       =  :COST_UNT_CD           ,     /* 책임회계단위코드             */  ');
               Sql.Add('    CU_DUTY_CD        =  :CU_DUTY_CD            ,     /* 현재직책코드                 */  ');
               Sql.Add('    PYSTEP            =  :PYSTEP                ,     /* 호봉                         */  ');
               Sql.Add('    IN_HOSPI_DT       =  :IN_HOSPI_DT           ,     /* 입사일자                     */  ');
               Sql.Add('    TELEPHONE         =  :TELEPHONE             ,     /* 연락처                       */  ');
               Sql.Add('    ADDR              =  :ADDR                  ,     /* 주소                         */  ');
               Sql.Add('    RET_RSN           =  :RET_RSN               ,     /* 퇴직사유                     */  ');
               Sql.Add('    T_WK_DAYS         =  :T_WK_DAYS             ,     /* 총근무일수                   */  ');
               Sql.Add('    RET_ALW           =  :RET_ALW               ,     /* 퇴직수당                     */  ');
               Sql.Add('    RET_INCM_D        =  :RET_INCM_D            ,     /* 퇴직소득공제                 */  ');
               Sql.Add('    RET_INCM_T        =  :RET_INCM_T            ,     /* 퇴직소득과세표준             */  ');
               Sql.Add('    AVR_TAXST         =  :AVR_TAXST             ,     /* 평균과세표준                 */  ');
               Sql.Add('    EXP_WORKAT        =  :EXP_WORKAT            ,     /* 연평균산출세액               */  ');
               Sql.Add('    COMPUT_TAX        =  :COMPUT_TAX            ,     /* 산출세액                     */  ');
               Sql.Add('    TAXD              =  :TAXD                  ,     /* 세액공제                     */  ');
               Sql.Add('    GATAX             =  :GATAX                 ,     /* 갑근세                       */  ');
               Sql.Add('    RES_TAX           =  :RES_TAX               ,     /* 주민세                       */  ');
               Sql.Add('    DB_MON_CNT        =  :DB_MON_CNT            ,     /* 감액월수                     */  ');
               Sql.Add('    PA_MON_CNT        =  :PA_MON_CNT            ,     /* 파견월수                     */  ');
               Sql.Add('    ACCU_MON          =  :ACCU_MON              ,     /* 누적월수                     */  ');
               Sql.Add('    ACCU_YR           =  :ACCU_YR               ,     /* 누적년수                     */  ');
               Sql.Add('    RETMN_APP         =  :RETMN_APP             ,     /* 퇴직금적용율                 */  ');
               Sql.Add('    YEAR_YN           =  :YEAR_YN               ,     /* 잔여개월을 1년으로           */  ');
               Sql.Add('    HRET_YN           =  :HRET_YN               ,     /* 명예퇴직여부                 */  ');
               Sql.Add('    HRET_ALW          =  :HRET_ALW              ,     /* 명예퇴직수당                 */  ');
               Sql.Add('    RINSU_MONY        =  :RINSU_MONY            ,     /* 단체퇴직보험금               */  ');
               Sql.Add('    YMVAC             =  :YMVAC                 ,     /* 년월차                       */  ');
               Sql.Add('    AVR_SALARY        =  :AVR_SALARY            ,     /* 평균임금                     */  ');
               Sql.Add('    RET_MONY          =  :RET_MONY              ,     /* 퇴직금                       */  ');
               Sql.Add('    B_OTH_PY          =  :B_OTH_PY              ,     /* 상여금별도지급               */  ');
               Sql.Add('    HOLI_PY           =  :HOLI_PY               ,     /* 휴일별도지급                 */  ');
               Sql.Add('    OT_PY             =  :OT_PY                 ,     /* 시간외별도지급               */  ');
               Sql.Add('    NGT_PY            =  :NGT_PY                ,     /* 야간별도지급                 */  ');
               Sql.Add('    NPEN_BON          =  :NPEN_BON              ,     /* 퇴직전환금본인부담           */  ');
               Sql.Add('    NPEN_PA           =  :NPEN_PA               ,     /* 퇴직전환금파견지부담         */  ');
               Sql.Add('    MEAL_SPRT_RET     =  :MEAL_SPRT_RET         ,     /* 급식비 환입                  */  ');
               Sql.Add('    TRAF_SPRT_RET     =  :TRAF_SPRT_RET         ,     /* 교통비 환입                  */  ');
               Sql.Add('    NOREST_RET        =  :NOREST_RET            ,     /* 월차수당 환입                */  ');
               Sql.Add('    CAREINS_MN        =  :CAREINS_MN            ,     /* 의료보험료                   */  ');
               Sql.Add('    PY_RET            =  :PY_RET                ,     /* 급여 환입                    */  ');
               Sql.Add('    TAX_RET           =  :TAX_RET               ,     /* 세액공제(환입)               */  ');
               Sql.Add('    CREDIT_ATTMONY    =  :CREDIT_ATTMONY        ,     /* 채권압류금                   */  ');
               Sql.Add('    EMP_INS           =  :EMP_INS               ,     /* 고용보험료                   */  ');
               Sql.Add('    NORMAL_SAL        =  :NORMAL_SAL            ,     /* 통상임금                     */  ');
               Sql.Add('    REAL_RET_MN       =  :REAL_RET_MN           ,     /* 퇴직금실입금액               */  ');
               Sql.Add('    RPT_ACCU_MON      =  :RPT_ACCU_MON          ,     /* 원천징수용 누적월수          */  ');
               Sql.Add('    RPT_ACCU_YR       =  :RPT_ACCU_YR           ,     /* 원천징수용 누적년수          */  ');
               Sql.Add('    RPT_MON_MONY      =  :RPT_MON_MONY          ,     /* 잔여개월분 금액              */  ');
               Sql.Add('    RPT_MINUS_MONY    =  :RPT_MINUS_MONY        ,     /* 감액금액                     */  ');
               Sql.Add('    RPT_96_TERM       =  :RPT_96_TERM           ,     /* 임상교수직 96년이후 근무일수 */  ');
               Sql.Add('    RPT_HRET_RMD_MON  =  :RPT_HRET_RMD_MON      ,     /* 명예퇴직시 정년까지의 월수   */  ');
               Sql.Add('    RPT_RET_ALW_APP   =  :RPT_RET_ALW_APP       ,     /* 퇴직수당 적용율              */  ');
               Sql.Add('    RPT_BORA_RET_MONY =  :RPT_BORA_RET_MONY     ,     /* 보라매부담 퇴직금            */  ');
               Sql.Add('    RPT_BORA_RET_ALW  =  :RPT_BORA_RET_ALW      ,     /* 보라매부담 퇴직수당          */  ');
               Sql.Add('    RPT_BORA_HRET_ALW =  :RPT_BORA_HRET_ALW     ,     /* 보라매부담 명예퇴직수당      */  ');
               Sql.Add('    EDIT_DT           =  CONVERT(CHAR(8),GETDATE(),112), /* 수정일                */  ');
               Sql.Add('    EDIT_ID           =  :EDIT_ID                     /* 수정자                   */  ');
               Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
               Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
               Parameters.ParamByName('ID').Value                := trt_ID ;
               Parameters.ParamByName('RET_DT').Value            := trt_RET_DT ;
               Parameters.ParamByName('ADJMT_DT').Value          := Trim(ADJMT_DT);
               Parameters.ParamByName('MID_RET_DT').Value        := trt_MID_RET_DT ;
               Parameters.ParamByName('JOBTYPE_CD').Value        := trt_JOBTYPE_CD ;
               Parameters.ParamByName('NM').Value                := trt_NM ;
               Parameters.ParamByName('SSN').Value               := trt_SSN ;
               Parameters.ParamByName('JOBTYPE1_CD').Value       := trt_JOBTYPE1_CD ;
               Parameters.ParamByName('POSRK_CD').Value          := trt_POSRK_CD ;
               Parameters.ParamByName('COST_UNT_CD').Value       := trt_COST_UNT_CD ;
               Parameters.ParamByName('CU_DUTY_CD').Value        := trt_CU_DUTY_CD ;
               Parameters.ParamByName('PYSTEP').Value            := trt_PYSTEP ;
               Parameters.ParamByName('IN_HOSPI_DT').Value       := trt_IN_HOSPI_DT ;
               Parameters.ParamByName('TELEPHONE').Value         := trt_TELEPHONE ;
               Parameters.ParamByName('ADDR').Value              := trt_ADDR ;
               Parameters.ParamByName('RET_RSN').Value           := fnStrToFloatValue(trt_RET_RSN );
               Parameters.ParamByName('T_WK_DAYS').Value         := fnStrToFloatValue(trt_T_WK_DAYS );
               Parameters.ParamByName('RET_ALW').Value           := fnStrToFloatValue(trt_RET_ALW );
               Parameters.ParamByName('RET_INCM_D').Value        := fnStrToFloatValue(trt_RET_INCM_D );
               Parameters.ParamByName('RET_INCM_T').Value        := fnStrToFloatValue(trt_RET_INCM_T );
               Parameters.ParamByName('AVR_TAXST').Value         := fnStrToFloatValue(trt_AVR_TAXST );
               Parameters.ParamByName('EXP_WORKAT').Value        := fnStrToFloatValue(trt_EXP_WORKAT );
               Parameters.ParamByName('COMPUT_TAX').Value        := fnStrToFloatValue(trt_COMPUT_TAX );
               Parameters.ParamByName('TAXD').Value              := fnStrToFloatValue(trt_TAXD );
               Parameters.ParamByName('GATAX').Value             := fnStrToFloatValue(trt_GATAX );
               Parameters.ParamByName('RES_TAX').Value           := fnStrToFloatValue(trt_RES_TAX );
               Parameters.ParamByName('DB_MON_CNT').Value        := fnStrToFloatValue(trt_DB_MON_CNT );
               Parameters.ParamByName('PA_MON_CNT').Value        := fnStrToFloatValue(trt_PA_MON_CNT );
               Parameters.ParamByName('ACCU_MON').Value          := fnStrToFloatValue(trt_ACCU_MON );
               Parameters.ParamByName('ACCU_YR').Value           := fnStrToFloatValue(trt_ACCU_YR );
               Parameters.ParamByName('RETMN_APP').Value         := fnStrToFloatValue(trt_RETMN_APP );
               Parameters.ParamByName('YEAR_YN').Value           := trt_YEAR_YN ;
               Parameters.ParamByName('HRET_YN').Value           := trt_HRET_YN ;
               Parameters.ParamByName('HRET_ALW').Value          := fnStrToFloatValue(trt_HRET_ALW );
               Parameters.ParamByName('RINSU_MONY').Value        := fnStrToFloatValue(trt_RINSU_MONY );
               Parameters.ParamByName('YMVAC').Value             := fnStrToFloatValue(trt_YMVAC );
               Parameters.ParamByName('AVR_SALARY').Value        := fnStrToFloatValue(trt_AVR_SALARY );
               Parameters.ParamByName('RET_MONY').Value          := fnStrToFloatValue(trt_RET_MONY );
               Parameters.ParamByName('B_OTH_PY').Value          := fnStrToFloatValue(trt_B_OTH_PY );
               Parameters.ParamByName('HOLI_PY').Value           := fnStrToFloatValue(trt_HOLI_PY );
               Parameters.ParamByName('OT_PY').Value             := fnStrToFloatValue(trt_OT_PY );
               Parameters.ParamByName('NGT_PY').Value            := fnStrToFloatValue(trt_NGT_PY );
               Parameters.ParamByName('NPEN_BON').Value          := fnStrToFloatValue(trt_NPEN_BON );
               Parameters.ParamByName('NPEN_PA').Value           := fnStrToFloatValue(trt_NPEN_PA );
               Parameters.ParamByName('MEAL_SPRT_RET').Value     := fnStrToFloatValue(trt_MEAL_SPRT_RET );
               Parameters.ParamByName('TRAF_SPRT_RET').Value     := fnStrToFloatValue(trt_TRAF_SPRT_RET );
               Parameters.ParamByName('NOREST_RET').Value        := fnStrToFloatValue(trt_NOREST_RET );
               Parameters.ParamByName('CAREINS_MN').Value        := fnStrToFloatValue(trt_CAREINS_MN );
               Parameters.ParamByName('PY_RET').Value            := fnStrToFloatValue(trt_PY_RET );
               Parameters.ParamByName('TAX_RET').Value           := fnStrToFloatValue(trt_TAX_RET );
               Parameters.ParamByName('CREDIT_ATTMONY').Value    := fnStrToFloatValue(trt_CREDIT_ATTMONY );
               Parameters.ParamByName('EMP_INS').Value           := fnStrToFloatValue(trt_EMP_INS );
               Parameters.ParamByName('NORMAL_SAL').Value        := fnStrToFloatValue(trt_NORMAL_SAL );
               Parameters.ParamByName('REAL_RET_MN').Value       := fnStrToFloatValue(trt_REAL_RET_MN );
               Parameters.ParamByName('RPT_ACCU_MON').Value      := fnStrToFloatValue(trt_RPT_ACCU_MON );
               Parameters.ParamByName('RPT_ACCU_YR').Value       := fnStrToFloatValue(trt_RPT_ACCU_YR );
               Parameters.ParamByName('RPT_MON_MONY').Value      := fnStrToFloatValue(trt_RPT_MON_MONY );
               Parameters.ParamByName('RPT_MINUS_MONY').Value    := fnStrToFloatValue(trt_RPT_MINUS_MONY );
               Parameters.ParamByName('RPT_96_TERM').Value       := fnStrToFloatValue(trt_RPT_96_TERM );
               Parameters.ParamByName('RPT_HRET_RMD_MON').Value  := fnStrToFloatValue(trt_RPT_HRET_RMD_MON );
               Parameters.ParamByName('RPT_RET_ALW_APP').Value   := fnStrToFloatValue(trt_RPT_RET_ALW_APP );
               Parameters.ParamByName('RPT_BORA_RET_MONY').Value := fnStrToFloatValue(trt_RPT_BORA_RET_MONY );
               Parameters.ParamByName('RPT_BORA_RET_ALW').Value  := fnStrToFloatValue(trt_RPT_BORA_RET_ALW );
               Parameters.ParamByName('RPT_BORA_HRET_ALW').Value := fnStrToFloatValue(trt_RPT_BORA_HRET_ALW );
               Parameters.ParamByName('EDIT_ID').Value           := m_work_id;
}
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               ExecSql;
               m_Memo.Lines.Add(trt_ID  + ' Update 성공');
          Except
           on E: Exception  do begin
               m_Memo.Lines.Add(trt_ID  + ' Update 실패');
           end;
          end;
     end;
end;


///*----------------------------------------------------------------------------*
// *    기타 금액 계산                                                          *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Other(ID,ADJMT_DT : String);
var
    alw, ret,
    ret_tot, tax,
    ret_plus, ret_minus,
    debt_mony : LongInt;
begin
    alw := 0; ret := 0;
    if ( trt_JOBTYPE1_CD  = '3' ) or
       ( trt_JOBTYPE1_CD  = '4' ) then
        ///* 월차수당 + 상여금 */
        alw := trt_YMVAC  + trt_B_OTH_PY 
    else
        ///* 월차수당 + 휴일수당 + 시간외수당 + 야근수당 + 상여금 */
        alw := trt_YMVAC  + trt_HOLI_PY  +
               trt_OT_PY  + trt_NGT_PY   + trt_B_OTH_PY ;
    ///* 급식비환입 + 교통비환입 + 월차수당환입 + 급여환입 */
    ret := trt_MEAL_SPRT_RET  + trt_TRAF_SPRT_RET  + trt_NOREST_RET  + trt_PY_RET ;

    trt_EMP_INS   :=   Trunc((alw - ret) * 0.0045) ;
    trt_EMP_INS  :=   cut_10 ( trt_EMP_INS);

    //* 채무 Talbe */
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT  ISNULL(SUM(DEBT_MONY),0)  DEBT_MONY /* 채무금액 */ ');
          Sql.Add('   FROM  GBDEBTMT ');
          Sql.Add('   WHERE  ID = ' + '''' + Trim(ID) + '''');
          Open;
     end;
     ///* 총퇴직금 */
     ret_tot := trt_RET_MONY  + trt_HRET_ALW  + trt_RET_ALW ;
     ///* 소득세 + 주민세 + 퇴직전환금 + 의료보험료 + 고용보험료 + 세액공제 */
     tax := trt_GATAX  + trt_RES_TAX  + trt_NPEN_BON  + trt_NPEN_PA  +
            trt_CAREINS_MN  + trt_EMP_INS  + trt_TAX_RET ;

     if ( debt_mony = 0 ) then
         ///***** 채권압류금 *****/
         trt_CREDIT_ATTMONY  := 0
     else
     begin
         trt_CREDIT_ATTMONY  := Trunc(((ret_tot + ret) - tax) / 2);
         ///***** 채권압류금 *****/
         trt_CREDIT_ATTMONY  :=  trt_CREDIT_ATTMONY;
     end;


     ///* 지급금액 = 퇴직금 + 명예퇴직수당 + 퇴직수당 +
     //              월차수당 + 휴일수당 + 시간외수당 + 야근수당 + 상여금 */
     ret_plus  := ret_tot + alw;
     ///* 공제금액 = 소득세 + 주민세 + 퇴직전환금 + 의료보험료 + 고용보험료 + 세액공제 +
     //              급여환입 + 월차환입 + 급식비환입 + 교통비환입 + 퇴직연금보험 */
     ret_minus := tax + trt_PY_RET  + trt_NOREST_RET  +
                        trt_MEAL_SPRT_RET  + trt_TRAF_SPRT_RET   +
                        trt_RINSU_MONY ;

     ///***** 퇴직금실입금액 *****/
     ///***** 퇴직금실입금액에 채권압류금은 미 계산 되어있다. 그러므로 실입금액을 구하기 위해서는
     //       '퇴직금실입금액 - 채권압류금' 이렇게 되어야 한다. 그 이유는 채권압류금을 나중에 따로
     //       입력 받는 경우가 생기기 때문. *****/
     trt_REAL_RET_MN  := ret_plus - ret_minus;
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
     tax_com1, tax_com10, wk_tax : LongInt;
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
     trt_RPT_ACCU_YR  := wk_acyear9;
     trt_RPT_ACCU_MON := s_amonth;

     ///********** 세금계산 **********/
     ///* 퇴직급여 */
     tax_com1 := trt_RET_MONY  + trt_HRET_ALW  + trt_RET_ALW ;

     ///* 퇴직소득공제 */
     trt_RET_INCM_D  := Trunc(tax_com1 * 0.5);

     S := Round(s_amonth / 12);
     M := Round(s_amonth / 12);

     if ( M > 0 ) then
         S := S +1;

     ///* 퇴직수당공제 */
     if ( S < 5 ) then
         trt_RET_INCM_D  := trt_RET_INCM_D  + (300000 * S)
     else if ( (S >=  5) and (S < 10) ) then
         trt_RET_INCM_D  := trt_RET_INCM_D  + ( 1500000 + ( 500000 * (S -  5)))
     else if ( (S >= 10) and (S < 20) ) then
         trt_RET_INCM_D  := trt_RET_INCM_D  + ( 4000000 + ( 800000 * (S - 10)))
     else if ( S >= 20 ) then
         trt_RET_INCM_D  := trt_RET_INCM_D  + (12000000 + (1200000 * (S - 20)));

     if ( trt_RET_INCM_D  > tax_com1 ) then
         trt_RET_INCM_D  := tax_com1;

     ///* 퇴직소득과세표준 */
     trt_RET_INCM_T  := tax_com1 - trt_RET_INCM_D ;

     ///* 평균과세표준 */
     trt_AVR_TAXST  := Trunc(trt_RET_INCM_T  / S);

     ///* 연평균산출세액 */
     trt_EXP_WORKAT  := Trunc(trt_AVR_TAXST  * 0.1);

     ///* 산출세액 */
     trt_COMPUT_TAX  := Trunc(trt_EXP_WORKAT  * S);

     ///* 세액공제 */
     trt_TAXD  := Trunc(trt_COMPUT_TAX  * 0.5);
     wk_tax   := 240000 * S;
     if ( trt_TAXD  > wk_tax ) then
         trt_TAXD  := wk_tax;

     ///* 결정세액 */
     tax_com10 := trt_COMPUT_TAX  - trt_TAXD ;

     ///* 갑근세결정세액 */
     trt_GATAX := tax_com10;

     ///* 주민세결정세액 */
     trt_RES_TAX  := Trunc(tax_com10 * 0.1);
     trt_RES_TAX  := KRound(trt_RES_TAX);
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
Procedure Procedure_Calc_Bora_Ret(ID,ADJMT_DT : String);
begin
    if ( trt_PA_MON_CNT  > 0 ) then
    begin
        ///* 보라매 부담 퇴직금 */
        trt_RPT_BORA_RET_MONY  := Trunc((trt_RET_MONY   * trt_PA_MON_CNT ) / trt_ACCU_MON );
        ///* 보라매 부담 명예퇴직수당 */
        trt_RPT_BORA_HRET_ALW  :=  Trunc((trt_HRET_ALW   * trt_PA_MON_CNT ) / trt_ACCU_MON );
        ///* 보라매 부담 퇴직수당 */
        trt_RPT_BORA_RET_ALW  :=  Trunc((trt_RET_ALW    * trt_PA_MON_CNT ) / trt_ACCU_MON );
    end
    else
    begin
        trt_RPT_BORA_RET_MONY  := 0;
        trt_RPT_BORA_HRET_ALW  := 0;
        trt_RPT_BORA_RET_ALW  := 0;
    end;
end;

///*----------------------------------------------------------------------------*
// *    명예퇴직 수당 계산                                                      *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Hret(ID,ADJMT_DT : String);
begin
     ///* 명예퇴직 여부 검사 */
     if ( trt_HRET_YN  <> 'Y' ) then
     begin
        trt_HRET_ALW  := 0;
        exit;
     end;

     ///* 입사일자 및 퇴직일 변수에 할당 */
     Procedure_Get_In_Ret;

     ///* 기본급여 */
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('  SET ROWCOUNT 1 ');
          Sql.Add('  SELECT  BASIC_PY  WK_TOTPAY  /* 기본급여 */ ');
          Sql.Add('  FROM  GBRETDTT        ');
          Sql.Add('  WHERE  ID       = ' + '''' + Trim(ID) + ''' ');
          Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
          Sql.Add('  SET ROWCOUNT 0 ');
          //Sql.Add('    AND  rownum   = 1');
          Open;
     end;
     ///* 주민등록번호의 생년월일을 변수에 할당 */
     WK_SNGYY := StrToIntDef(tem_SSN_YY,0)  + 1900;
     WK_SNGMM := StrToIntDef(tem_SSN_MM,0) ;
     WK_SNGDD := StrToIntDef(tem_SSN_DD,0) ;

     ///* 직급에 따른 정년 */
     if ( trt_POSRK_CD  = '03') then
         WK_ENDYY := WK_SNGYY + 65
     else if ( trt_POSRK_CD  = '31') then
         WK_ENDYY := WK_SNGYY + 61
     else
         WK_ENDYY := WK_SNGYY + 57;

     ///* 정년 퇴임일자 Setting */
     if ( WK_SNGMM * 100 + WK_SNGDD < 701 ) then
     begin
         WK_ENDMM := 6;
         WK_ENDDD := 30;
     end
     else
     begin
         WK_ENDMM := 12;
         WK_ENDDD := 31;
     end;

     ///* 퇴직에서 정년까지의 개월수 구하기 */
     WK_JANYY  := WK_ENDYY  - WK_RTMYY;
     WK_JANMM  := WK_ENDMM  - WK_RTMMM;
     WK_JMONSU := WK_JANYY  * 12      ;
     WK_JMONSU := WK_JMONSU + WK_JANMM;

     if ( WK_JMONSU > 60 ) then
     begin
         if ( WK_JMONSU > 120 ) then
         begin
             WK_FAVPAY := Query3.Fields[0].AsVariant / 2;
             WK_COM11  := Trunc((120 - 60) / 2) + 60;
             WK_FAVPAY := WK_FAVPAY * WK_COM11;
             ///* 퇴직에서 정년까지의 개월수 */
             trt_RPT_HRET_RMD_MON := 120;
         end
         else
         begin
             WK_FAVPAY := Query3.Fields[0].AsVariant / 2;
             WK_COM11  := Trunc((WK_JMONSU - 60) / 2) + 60;
             WK_FAVPAY := WK_FAVPAY * WK_COM11;
             ///* 퇴직에서 정년까지의 개월수 */
             trt_RPT_HRET_RMD_MON := WK_JMONSU;
         end;
     end
     else
     begin
         WK_FAVPAY := Trunc(Query3.Fields[0].AsVariant / 2) * WK_JMONSU;
         ///* 퇴직에서 정년까지의 개월수 */
         trt_RPT_HRET_RMD_MON := WK_JMONSU;
     end;

     WK_FAVPAY := ( WK_FAVPAY + 5 );
     ///* 명예퇴직수당 */
     trt_HRET_ALW  := WK_FAVPAY;

    {printf("명예퇴직수당               = %ld\n", trt_HRET_ALW);
    printf("퇴직에서 정년까지의 개월수 = %ld\n", trt_RPT_HRET_RMD_MON);}
end;


///*----------------------------------------------------------------------------*
// *    임상교수 외       퇴직금 계산                                           *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Ret_1(ID,ADJMT_DT : String);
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
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''        ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add('   GROUP BY ID                   ');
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
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''        ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add('   GROUP BY ID                   ');
          Open;
     end;
     WK_COMP   := Query4.Fields[0].AsVariant   / 4;
     //((3개월급여 + 상여 ) / 4 ) / 3 == > 평균액
     WK_EVGPAY := Trunc((Query3.Fields[0].AsVariant + Query4.Fields[0].AsVariant) / 4 );
     WK_EVGPAY := Trunc(Query3.Fields[0].AsVariant / 3);   //급여 평균,,

     ///* 평균임금 */
     trt_AVR_SALARY  := WK_EVGPAY;

     ///* 누적년수 */
     WOK_YEAR    := WK_RTMYY - WK_ENTYY;
     trt_ACCU_YR := WOK_YEAR;

     ///* 누적년수 및 월수 계산 */
     if ( WK_ENTMM < WK_RTMMM ) then
     begin
        WOK_MON     := WK_RTMMM    - WK_ENTMM + 1;
        trt_ACCU_YR := trt_ACCU_YR + 1;
     end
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

     ///* 누적 월수 */
     trt_ACCU_MON := (WOK_YEAR * 12) + WOK_MON;

     if ( WK_ENTMM = WK_RTMMM ) then
         trt_ACCU_YR := trt_ACCU_YR + 1;

     ///* 1년계산 여부 */
     if ( trt_YEAR_YN  = 'Y') then
     begin
         if ( WOK_MON > 0 )then
         begin
             WOK_YEAR := WOK_YEAR + 1;
             WOK_MON  := 0;
         end;
     end
     else
     begin
         if ( WOK_MON > 5 ) then
         begin
             WOK_YEAR := WOK_YEAR + 1;
             WOK_MON  := 0;
         end;
     end;

     with Query4 do
     begin
          ///* 누적년수에 해당하는 퇴직요율 가져오기 */
          Sql.Clear;
          Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR)     + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR, /* 근속년수        */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR)     + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW, /* 요율차이        */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR)     + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW, /* 퇴직금요율      */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR2, /* 근속년수   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW2, /* 요율차이   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW2  /* 퇴직금요율 Next */  ');
          Sql.Add('   FROM  GBRETLWT                      ');
          Sql.Add(' WHERE  SERV_YR = ' + '' + IntToStr(WOK_YEAR)  + '           ');
          Sql.Add('    OR  SERV_YR = ' + '' + IntToStr(WOK_YEAR + 1)  + '           ');
          Open;
     end;
           trw_SERV_YR       := Query4.FieldByName('trw_SERV_YR'  ).AsVariant;
           trw_DIFF_LAW      := Query4.FieldByName('trw_DIFF_LAW' ).AsVariant;
           trw_RET_LAW       := Query4.FieldByName('trw_RET_LAW'  ).AsVariant;
           trw_SERV_YR2      := Query4.FieldByName('trw_SERV_YR2' ).AsVariant;
           trw_DIFF_LAW2     := Query4.FieldByName('trw_DIFF_LAW2').AsVariant;
           trw_RET_LAW2      := Query4.FieldByName('trw_RET_LAW2' ).AsVariant;


     if ( trt_JOBTYPE_CD  = '01') or
        ( trt_JOBTYPE_CD  = '02') or
        ( trt_JOBTYPE_CD  = '03')  then
     begin
         trt_RETMN_APP  := trw_SERV_YR  * 3 * 10;
         trt_RET_MONY   := (trt_AVR_SALARY  * trw_SERV_YR ) * 3;

         if ( WOK_MON > 0 ) then
         begin
             WK_COM1 := Trunc(trt_AVR_SALARY  * WOK_MON / 12) * 3;
         end
         else
             WK_COM1 := 0;
     end
     else
     begin
         trt_RETMN_APP  := trw_RET_LAW ;
         //퇴직금계산 = 평균임금 * 적용율
         trt_RET_MONY   := Trunc(trt_AVR_SALARY  * trw_RET_LAW) ;

         if ( WOK_MON > 0 ) then
         begin
             WOK_RATE := trw_DIFF_LAW2 ;
             WK_COM1  := Trunc(trt_AVR_SALARY  / 12 * WOK_MON  * WOK_RATE);
         end
         else
             WK_COM1 := 0;
     end;

     ///* 잔여개월금*/
     trt_RPT_MON_MONY  := ( WK_COM1 + 5 );
     ///* 퇴직금 */
     trt_RET_MONY      := (trt_RET_MONY  + 5 ) + trt_RPT_MON_MONY ;

     ///***** 퇴직수당 = (평균임금 * 누진년수 * 지급율) * 10% *****/

     ///* 시간제는 퇴직수당을 계산하지 않음 */
     if ( trt_JOBTYPE1_CD  = '4' ) then
         trt_RET_ALW  := 0
     else
     begin
         WOK_ACYEAR     := Round(trt_ACCU_MON / 12);
         WOK_ACYEAR_TMP := Round(trt_ACCU_MON / 12) * 100;
         trt_RET_ALW     := Trunc(trt_AVR_SALARY  * WOK_ACYEAR_TMP / 100);

         if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 ) then
         begin
             trt_RET_ALW   := Trunc((trt_RET_ALW  * 10) / 100);
             trt_RPT_RET_ALW_APP  := 10;
         end
         else if ( WOK_ACYEAR >=  5) and (WOK_ACYEAR <  10 ) then
         begin
             trt_RET_ALW    := Trunc((trt_RET_ALW  * 35) / 100);
             trt_RPT_RET_ALW_APP  := 35;
         end
         else if ( WOK_ACYEAR >=  10) and (WOK_ACYEAR < 15 ) then
         begin
             trt_RET_ALW   := Trunc((trt_RET_ALW  * 45) / 100);
             trt_RPT_RET_ALW_APP  := 45;
         end
         else if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 ) then
         begin
             trt_RET_ALW    := Trunc((trt_RET_ALW  * 50) / 100);
             trt_RPT_RET_ALW_APP  := 50;
         end
         else if ( WOK_ACYEAR >= 20 ) then
         begin
             trt_RET_ALW   := Trunc((trt_RET_ALW  * 60) / 100);
             trt_RPT_RET_ALW_APP  := 60;
         end;

         trt_RET_ALW  := Trunc(trt_RET_ALW  * 0.1);
         trt_RET_ALW  := ( trt_RET_ALW  + 5 );
     end;

     ///* 감액계산(퇴직금 - 감액) */
     procedure_Calc_Minus_Ret;

    {printf("누적년수     = %d\n",trt_ACCU_YR);
    printf("누적월수     = %d\n",trt_ACCU_MON);
    printf("퇴직요율     = %2.1f\n",trt_RETMN_APP);
    printf("퇴직수당요율 = %d\n",trt_RPT_RET_ALW_APP);
    printf("평균임금     = %ld\n",trt_AVR_SALARY);
    printf("퇴직수당     = %ld\n",trt_RET_ALW);
    printf("잔여개월금   = %ld\n",trt_RPT_MON_MONY);
    printf("감액금액     = %ld\n",trt_RPT_MINUS_MONY);
    printf("퇴직금       = %ld\n",trt_RET_MONY);}
end;


///*----------------------------------------------------------------------------*
// *    임상교수 - 1996-01-01부터       퇴직금 계산                             *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Ret_2_2(ID,ADJMT_DT : String);
begin
     ///* 입사일 및 퇴직일 변수 할당  */
     Procedure_Get_In_Ret;

     ///* 3개월치 급여 합계 */
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT  SUM(BASIC_PY    + /* 기본급여                   */  ');
          Sql.Add('               DUTY_ALW    + /* 직책수당                   */  ');
          Sql.Add('               JOB_ALW     + /* 직무수당                   */  ');
          Sql.Add('               TECH_ALW    + /* 기술수당                   */  ');
          Sql.Add('               LTERM_ALW   + /* 장기근속수당               */  ');
          Sql.Add('               SPEC_ALW    + /* 별정수당                   */  ');
          Sql.Add('               DNGR_ALW    + /* 위험수당                   */  ');
          Sql.Add('               TRAF_SPRT_M + /* 교통보조비                 */  ');
          Sql.Add('               TRT_ALW     + /* 진료수당                   */  ');
          Sql.Add('               PRTRT_ALW   + /* 지정진료수당               */  ');
          Sql.Add('               MEAL_SPRT_M + /* 급식보조비                 */  ');
          Sql.Add('               LVSPRT_ALW  + /* 가계보조수당               */  ');
          Sql.Add('               FXMN_ALW    + /* 정액수당                   */  ');
          Sql.Add('               HOLI_ALW    + /* 휴일근무수당               */  ');
          Sql.Add('               OT_ALW      + /* 시간외수당(연구보조비)     */  ');
          Sql.Add('               NGT_ALW     + /* 야간근무수당(국고교원보조) */  ');
          Sql.Add('               FX_EDU_S)   WK_EVGPAY  /* 정액교육지원비    */  ');
          Sql.Add('   FROM  GBRETDTT               ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''       ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''  ');
          Sql.Add('   GROUP BY ID                  ');
          Open;
     end;

     ///* 상여 합계 */
     with Query4 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT  SUM(BNS         + /* 상여금     */  ');
          Sql.Add('               NOREST_ALW  + /* 연월차수당 */  ');
          Sql.Add('               SPC_BNS     + /* 특별상여금 */  ');
          Sql.Add('               PTRAIN_MN   + /* 체력단련비 */  ');
          Sql.Add('               ATT_ALW     + /* 정근수당   */  ');
          Sql.Add('               TVAC_BON    + /* 명절휴가비 */  ');
          Sql.Add('               TEXT_RSRCH) WK_COMP  /* 교재연구비 */ ');
          Sql.Add('   FROM  GBRETDTT               ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''       ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''  ');
          Sql.Add('   GROUP BY ID                  ');
          Open;
     end;
     WK_COMP   := Query3.Fields[0].AsVariant   / 4;
     WK_EVGPAY := Query4.Fields[0].AsVariant + WK_COMP;
     WK_EVGPAY := Trunc(WK_EVGPAY / 3);

     ///* 평균임금 */
     trt_AVR_SALARY  := WK_EVGPAY;

     WK_RTMDD := WK_RTMDD - 1;

     if ( WK_RTMDD = 0 ) then
     begin
         WK_RTMMM := WK_RTMMM - 1;
         WK_RTMDD := DD[WK_RTMMM];
     end;

     ///* 입사일자를 19960101로 Setting */
     WK_ENTYMD := 19960101;
     WK_ENTYM  := 199601;
     WK_ENTYY  := 1996;
     WK_ENTMM  := 1;
     WK_ENTDD  := 1;

     WOK2_ACYEAR := 0;
     WOK2_AMONTH := 0;

     WOK_YEAR    := WK_RTMYY - WK_ENTYY;
     WOK2_ACYEAR := WOK_YEAR;

     if ( WK_ENTMM < WK_RTMMM ) then
     begin
         WOK_MON     := WK_RTMMM    - WK_ENTMM + 1;
         WOK2_ACYEAR := WOK2_ACYEAR + 1;
     end
     else
     begin
         if ( WK_ENTMM = WK_RTMMM ) then
             WOK_MON := 1
         else
         begin
             WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
             WOK_YEAR := WOK_YEAR - 1;
         end;
     end;

     WOK2_AMONTH := (WOK_YEAR * 12) + WOK_MON;

     if ( WK_ENTMM = WK_RTMMM ) then
         WOK2_ACYEAR := WOK2_ACYEAR + 1;

     ///* 1년계산 여부 */
     if ( trt_YEAR_YN  = 'Y' ) then
     begin
         if ( WOK_MON > 0 ) then
         begin
             WOK_YEAR := WOK_YEAR + 1;
             WOK_MON  := 0;
         end;
     end
     else
     begin
         if ( WOK_MON > 5 ) then
         begin
             WOK_YEAR := WOK_YEAR + 1;
             WOK_MON  := 0;
         end;
     end;

     ///* 근무일수 계산 */
     Procedure_Get_Work_Days_1;

     WOK2_ETIPAY := Trunc(trt_AVR_SALARY  * WOK_TERM / 365);

     WOK2_ETIPAY := WOK2_ETIPAY + WK_COM1;
     WOK2_ETIPAY :=  ( WOK2_ETIPAY + 5 );

     WOK_ACYEAR     := Round(trt_ACCU_MON / 12);
     WOK_ACYEAR_TMP := Round(trt_ACCU_MON / 12) * 100;
     WOK2_TJSUDN    := Round(Trunc(trt_AVR_SALARY  * WOK_ACYEAR_TMP) / 100);

     if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 )  then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 10) / 100);
         trt_RPT_RET_ALW_APP  := 10;
     end
     else if ( WOK_ACYEAR >=  5) and (WOK_ACYEAR <  10 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 35) / 100);
         trt_RPT_RET_ALW_APP  := 35;
     end
     else if ( WOK_ACYEAR >=  10) and (WOK_ACYEAR < 15 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 45) / 100);
         trt_RPT_RET_ALW_APP  := 45;
     end
     else if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 50) / 100);
         trt_RPT_RET_ALW_APP  := 50;
     end
     else if ( WOK_ACYEAR >= 20 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 60) / 100);
         trt_RPT_RET_ALW_APP  := 60;
     end;

     WOK2_TJSUDN := Trunc(WOK2_TJSUDN * 0.1);
     WOK2_TJSUDN := CUT_10( WOK2_TJSUDN + 5 );

     ///* 근무일수 */
     trt_RPT_96_TERM := WOK_TERM;

     ///* 1995-12-31 이전 금액과 1996-01-01이후 금액과의 합계 */
     trt_RET_ALW    := WOK1_TJSUDN + WOK2_TJSUDN;
     trt_RET_MONY   := WOK1_ETIPAY + WOK2_ETIPAY;
     trt_RETMN_APP  := WOK1_CTRATE + WOK2_CTRATE;

     ///* 감액계산(퇴직금 - 감액) */
     Procedure_Calc_Minus_Ret;

     {printf("임상교수 95이전 입사자 누적년수     = %d\n",trt_ACCU_YR);
     printf("임상교수 95이전 입사자 누적월수     = %d\n",trt_ACCU_MON);
     printf("임상교수 95이전 입사자 근무일수     = %d\n",trt_RPT_96_TERM);
     printf("임상교수 95이전 입사자 적용율       = %2.1f\n",trt_RETMN_APP);
     printf("임상교수 95이전 입사자 퇴직수당요율 = %d\n",trt_RPT_RET_ALW_APP);
     printf("임상교수 95이전 입사자 평균임금     = %ld\n",trt_AVR_SALARY);
     printf("임상교수 95이전 입사자 퇴직수당     = %ld\n",trt_RET_ALW);
     printf("임상교수 95이전 입사자 잔여개월금   = %ld\n",trt_RPT_MON_MONY);
     printf("임상교수 95이전 입사자 95이전퇴직금 = %ld\n",WOK1_ETIPAY);
     printf("임상교수 95이전 입사자 96이후퇴직금 = %ld\n",WOK2_ETIPAY);
     printf("임상교수 95이전 입사자 감액금액     = %ld\n",trt_RPT_MINUS_MONY);
     printf("임상교수 95이전 입사자 퇴직금       = %ld\n",trt_RET_MONY); }
END;



///*----------------------------------------------------------------------------*
// *    임상교수 - 1995-12-31까지       퇴직금 계산                             *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Ret_2_1(ID,ADJMT_DT : String);
begin
     ///* 3개월치 급여 합계 */
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(BASIC_PY    + /* 기본급여                   */ ');
          Sql.Add('              DUTY_ALW    + /* 직책수당                   */ ');
          Sql.Add('              JOB_ALW     + /* 직무수당                   */ ');
          Sql.Add('              TECH_ALW    + /* 기술수당                   */ ');
          Sql.Add('              LTERM_ALW   + /* 장기근속수당               */ ');
          Sql.Add('              SPEC_ALW    + /* 별정수당                   */ ');
          Sql.Add('              DNGR_ALW    + /* 위험수당                   */ ');
          Sql.Add('              TRAF_SPRT_M + /* 교통보조비                 */ ');
          Sql.Add('              TRT_ALW     + /* 진료수당                   */ ');
          Sql.Add('              PRTRT_ALW   + /* 지정진료수당               */ ');
          Sql.Add('              MEAL_SPRT_M + /* 급식보조비                 */ ');
          Sql.Add('              LVSPRT_ALW  + /* 가계보조수당               */ ');
          Sql.Add('              FXMN_ALW    + /* 정액수당                   */ ');
          Sql.Add('              HOLI_ALW    + /* 휴일근무수당               */ ');
          Sql.Add('              OT_ALW      + /* 시간외수당(연구보조비)     */ ');
          Sql.Add('              NGT_ALW     + /* 야간근무수당(국고교원보조) */ ');
          Sql.Add('              FX_EDU_S)  WK_EVGPAY   /* 정액교육지원비    */ ');
          Sql.Add('             FROM  GBRETDTT                                  ');
          Sql.Add('            WHERE  1    =   1                                ');
          Sql.Add('              AND  ID       = ' + '''' + Trim(ID) + '''        ');
          Sql.Add('              AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add('            GROUP BY ID                   ');
          Open;
     end;

     with  Query4 do
     begin
          Sql.Clear;
          ///* 상여 합계 */
          Sql.Add(' SELECT  SUM(BNS         + /* 상여금     */   ');
          Sql.Add('             NOREST_ALW  + /* 연월차수당 */   ');
          Sql.Add('             SPC_BNS     + /* 특별상여금 */   ');
          Sql.Add('             PTRAIN_MN   + /* 체력단련비 */   ');
          Sql.Add('             ATT_ALW     + /* 정근수당   */   ');
          Sql.Add('             TVAC_BON    + /* 명절휴가비 */   ');
          Sql.Add('             TEXT_RSRCH) WK_COMP  /* 교재연구비 */ ');
          Sql.Add(' FROM  GBRETDTT                ');
          Sql.Add('   WHERE ID       = ' + '''' + Trim(ID) + '''         ');
          Sql.Add('     AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add(' GROUP BY ID                    ');
          Open;
     end;
     WK_COMP   := Query3.Fields[0].AsVariant   / 4;
     WK_EVGPAY := Query4.Fields[0].AsVariant + WK_COMP;
     WK_EVGPAY := Trunc(WK_EVGPAY / 3);

     ///* 평균임금 */
     trt_AVR_SALARY  := WK_EVGPAY;

     ///* 퇴직일을 19951231로 Setting */
     WK_RTMYMD := 19951231;
     WK_RTMYM  := 199512;
     WK_RTMYY  := 1995;
     WK_RTMMM  := 12;
     WK_RTMDD  := 31;

     WK_RTMDD := WK_RTMDD - 1;

     if ( WK_RTMDD = 0 ) then
     begin
        WK_RTMMM := WK_RTMMM - 1;
        WK_RTMDD := DD[WK_RTMMM];
     end;

     WOK_YEAR    := WK_RTMYY - WK_ENTYY;
     WOK1_ACYEAR := WOK_YEAR;

     if ( WK_ENTMM < WK_RTMMM ) then
     begin
          WOK_MON     := WK_RTMMM    - WK_ENTMM + 1;
          WOK1_ACYEAR := WOK1_ACYEAR + 1;
     end
     else
     begin
          if ( WK_ENTMM = WK_RTMMM ) then
            WOK_MON := 1
          else
          begin
               WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
               WOK_YEAR := WOK_YEAR - 1;
          end;
     end;

     WOK1_AMONTH := (WOK_YEAR * 12) + WOK_MON;

     if ( WK_ENTMM = WK_RTMMM ) then
        WOK1_ACYEAR := WOK1_ACYEAR + 1;

     ///* 1년계산 여부 */
     if ( trt_YEAR_YN  = 'Y' ) then
     begin
        if ( WOK_MON > 0 )  then
        begin
            WOK_YEAR := WOK_YEAR + 1;
            WOK_MON  := 0;
        end;
     end
     else
     begin
          if ( WOK_MON > 5 ) then
          begin
               WOK_YEAR := WOK_YEAR + 1;
               WOK_MON  := 0;
          end;
     end;

     ///* 누적년수에 해당하는 퇴직요율 가져오기 */
     with  Query4 do
     begin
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
          Open;
     end;
           trw_SERV_YR       := Query4.FieldByName('trw_SERV_YR'  ).AsVariant;
           trw_DIFF_LAW      := Query4.FieldByName('trw_DIFF_LAW' ).AsVariant;
           trw_RET_LAW       := Query4.FieldByName('trw_RET_LAW'  ).AsVariant;
           trw_SERV_YR2      := Query4.FieldByName('trw_SERV_YR2' ).AsVariant;
           trw_DIFF_LAW2     := Query4.FieldByName('trw_DIFF_LAW2').AsVariant;
           trw_RET_LAW2      := Query4.FieldByName('trw_RET_LAW2' ).AsVariant;
              

    WOK1_CTRATE := trw_RET_LAW ;

    WOK1_ETIPAY := Trunc(trt_AVR_SALARY  * trw_RET_LAW) ;

    if ( WOK_MON > 0 ) then
        WK_COM1 := Trunc(trt_AVR_SALARY  * WOK_MON / 12.0 * trw_DIFF_LAW2)
    else
        WK_COM1 := 0;

    WOK1_ETIPAY := WOK1_ETIPAY + WK_COM1;
    WOK1_ETIPAY := Cut_10( WOK1_ETIPAY + 5 );

    //* 잔여개월분 금액 */
    trt_RPT_MON_MONY  := Cut_10( WK_COM1 + 5 );

    WOK1_TJSUDN := 0;
end;



///*----------------------------------------------------------------------------*
// *    임상교수 - 1996-01-01이후 입사자     퇴직금 계산                        *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Ret_3(ID,ADJMT_DT : String);
begin
     ///* 3개월치 급여 합계 */
     with  Query3 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT  SUM(BASIC_PY    + /* 기본급여     */  ');
          Sql.Add('               DUTY_ALW    + /* 직책수당     */  ');
          Sql.Add('               JOB_ALW     + /* 직무수당     */  ');
          Sql.Add('               TECH_ALW    + /* 기술수당     */  ');
          Sql.Add('               LTERM_ALW   + /* 장기근속수당 */  ');
          Sql.Add('               SPEC_ALW    + /* 별정수당     */  ');
          Sql.Add('               DNGR_ALW    + /* 위험수당     */  ');
          Sql.Add('               TRAF_SPRT_M + /* 교통보조비   */  ');
          Sql.Add('               TRT_ALW     + /* 진료수당     */  ');
          Sql.Add('               PRTRT_ALW   + /* 지정진료수당 */  ');
          Sql.Add('               MEAL_SPRT_M + /* 급식보조비   */  ');
          Sql.Add('               LVSPRT_ALW  + /* 가계보조수당 */  ');
          Sql.Add('               FXMN_ALW    + /* 정액수당     */  ');
          Sql.Add('               HOLI_ALW    + /* 휴일근무수당 */  ');
          Sql.Add('               OT_ALW      + /* 시간외수당(연구보조비)     */ ');
          Sql.Add('               NGT_ALW     + /* 야간근무수당(국고교원보조) */ ');
          Sql.Add('               FX_EDU_S)  WK_EVGPAY   /* 정액교육지원비 */    ');
          Sql.Add('   FROM  GBRETDTT                    ');
          Sql.Add('   WHERE ID       = ' + '''' + Trim(ID) + '''         ');
          Sql.Add('     AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add('   GROUP BY ID                       ');
          Open;
     end;

     with  Query4 do
     begin
          Sql.Clear;
          ///* 상여 합계 */
          Sql.Add(' SELECT  SUM(BNS         + /* 상여금     */   ');
          Sql.Add('             NOREST_ALW  + /* 연월차수당 */   ');
          Sql.Add('             SPC_BNS     + /* 특별상여금 */   ');
          Sql.Add('             PTRAIN_MN   + /* 체력단련비 */   ');
          Sql.Add('             ATT_ALW     + /* 정근수당   */   ');
          Sql.Add('             TVAC_BON    + /* 명절휴가비 */   ');
          Sql.Add('             TEXT_RSRCH) WK_COMP  /* 교재연구비 */ ');
          Sql.Add(' FROM  GBRETDTT                ');
          Sql.Add('   WHERE ID       = ' + '''' + Trim(ID) + '''         ');
          Sql.Add('     AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          Sql.Add(' GROUP BY ID                    ');
          Open;
     end;
     WK_COMP   := Query4.FieldByName('WK_COMP').AsVariant  / 4;
     WK_EVGPAY := WK_EVGPAY  + WK_COMP;
     WK_EVGPAY := Trunc(WK_EVGPAY / 3);

     ///* 평균임금 */
     trt_AVR_SALARY  := WK_EVGPAY;
    
    WK_RTMDD := WK_RTMDD - 1;

    if ( WK_RTMDD = 0 ) then
    begin
        WK_RTMMM := WK_RTMMM - 1;
        WK_RTMDD := DD[WK_RTMMM];
    end;

    WOK2_ACYEAR := 0;
    WOK2_AMONTH := 0;

    WOK_YEAR    := WK_RTMYY - WK_ENTYY;
    WOK2_ACYEAR := WOK_YEAR;
    
    if ( WK_ENTMM < WK_RTMMM ) then
    begin
        WOK_MON     := WK_RTMMM    - WK_ENTMM + 1;
        WOK2_ACYEAR := WOK2_ACYEAR + 1;
    end
    else
    begin
        if ( WK_ENTMM = WK_RTMMM ) then
            WOK_MON := 1
        else
        begin
            WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
            WOK_YEAR := WOK_YEAR - 1;
        end;
    end;

    WOK2_AMONTH := (WOK_YEAR * 12) + WOK_MON;

    if ( WK_ENTMM = WK_RTMMM ) then
        WOK2_ACYEAR := WOK2_ACYEAR + 1;

    ///* 1년계산 여부 */
    if ( trt_YEAR_YN  = 'Y') then
    begin
        if ( WOK_MON > 0 ) then
        begin
            WOK_YEAR := WOK_YEAR + 1;
            WOK_MON  := 0;
        end;
    end
    else
    begin
        if ( WOK_MON > 5 ) then
        begin
            WOK_YEAR := WOK_YEAR + 1;
            WOK_MON  := 0;
        end;
    end;

    ///* 근무일수 계산 */
    Procedure_Get_Work_Days_2;

    WOK2_ETIPAY := Trunc(trt_AVR_SALARY  * WOK_TERM / 365);

    WOK2_ETIPAY := ( WOK2_ETIPAY + 5 );

    WOK_ACYEAR     := Round(trt_ACCU_MON / 12);
    WOK_ACYEAR_TMP := Round(trt_ACCU_MON / 12) * 100;
    WOK2_TJSUDN    := Round(Trunc(trt_AVR_SALARY  * WOK_ACYEAR_TMP) / 100);

    if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 10) / 100);
        trt_RPT_RET_ALW_APP  := 10;
    end
    else if ( WOK_ACYEAR >=  5) and (WOK_ACYEAR <  10 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 35) / 100);
        trt_RPT_RET_ALW_APP  := 35;
    end
    else if ( WOK_ACYEAR >=  10) and (WOK_ACYEAR < 15 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 45) / 100);
        trt_RPT_RET_ALW_APP  := 45;
    end
    else if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 )  then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 50) / 100);
        trt_RPT_RET_ALW_APP  := 50;
    end
    else if ( WOK_ACYEAR >= 20 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 60) / 100);
        trt_RPT_RET_ALW_APP  := 60;
    end;
    
    WOK2_TJSUDN := Trunc(WOK2_TJSUDN * 0.1);
    WOK2_TJSUDN :=  Cut_10( WOK2_TJSUDN + 5 );

    ///* 근무일수 */
    trt_RPT_96_TERM := WOK_TERM;

    ///* 퇴직수당, 퇴직금 */
    trt_RET_ALW    := WOK1_TJSUDN + WOK2_TJSUDN;
    trt_RET_MONY   := WOK1_ETIPAY + WOK2_ETIPAY;

    ///* 감액계산(퇴직금 - 감액) */
    Procedure_Calc_Minus_Ret;

    {beginprintf("임상교수 96이후 입사자 누적년수     = %d\n",trt_ACCU_YR);
    printf("임상교수 96이후 입사자 누적월수     = %d\n",trt_ACCU_MON);
    printf("임상교수 96이후 입사자 근무일수     = %d\n",trt_RPT_96_TERM);
    printf("임상교수 96이후 입사자 퇴직수당요율 = %d\n",trt_RPT_RET_ALW_APP);
    printf("임상교수 96이후 입사자 평균임금     = %ld\n",trt_AVR_SALARY);
    printf("임상교수 96이후 입사자 퇴직수당     = %ld\n",trt_RET_ALW);
    printf("임상교수 96이후 입사자 감액금액     = %ld\n",trt_RPT_MINUS_MONY);
    printf("임상교수 96이후 입사자 퇴직금       = %ld\n",trt_RET_MONY); }
end;



///*----------------------------------------------------------------------------*
// *    임상교수     근무일수 Check 1 - (96년 전 입사자의 96년 이후의 근무일수) *
// *----------------------------------------------------------------------------*/
procedure Procedure_Get_Work_Days_1;
begin
     ///* 입사일자 및 퇴직일 변수에 할당 */
     procedure_Get_In_Ret;

     ///* 입사일자를 19960101로 Setting */
     WK_ENTYMD := 19960101;
     WK_ENTYM  := 199601;
     WK_ENTYY  := 1996;
     WK_ENTMM  := 1;
     WK_ENTDD  := 1;

     if ( WK_ENTYMD = WK_RTMYMD ) then
     begin
        WOK_TERM := 0;
        exit;
     end;

     WOK_TERM := WK_RTMDD;

     if ( WK_ENTYM = WK_RTMYM ) then
     begin
        WOK_TERM := WOK_TERM - WK_ENTDD + 1;
        exit;
     end;

     ///* 근무일수 구하기 */
     while (WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM) do
     //for ( ; (WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM); WK_ENTMM++ )
     begin
        procedure_Get_Days;

        if ( WK_ENTMM = 12 ) then
        begin
            WK_ENTYY := WK_ENTYY + 1;
            WK_ENTMM := 0;
        end;
        WK_ENTMM := WK_ENTMM + 1;
     end;

     WOK_TERM := WOK_TERM - WK_ENTDD + 1;
end;


///*----------------------------------------------------------------------------*
// *    임상교수     근무일수 Check 2 - (96년 이후 입사자의 근무일수)           *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Get_Work_Days_2;
begin
     ///* 입사일자 및 퇴직일 변수에 할당 */
     Procedure_Get_In_Ret;

     if ( WK_ENTYMD = WK_RTMYMD ) then
     begin
        WOK_TERM := 0;
        Exit;
     end;

     WOK_TERM := WK_RTMDD;

     if ( WK_ENTYM = WK_RTMYM ) then
     begin
        WOK_TERM := WOK_TERM - WK_ENTDD + 1;
        exit;
     end;

     ///* 근무일수 구하기 */
     while (WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM) do
     //for ( ; (WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM); WK_ENTMM++ )
     begin
        Procedure_Get_Days;
        
        if ( WK_ENTMM = 12 ) then
        begin
            WK_ENTYY := WK_ENTYY + 1;
            WK_ENTMM := 0;
        end;
        WK_ENTMM := WK_ENTMM + 1;
    end;

    WOK_TERM := WOK_TERM - WK_ENTDD + 1;
end;



///*----------------------------------------------------------------------------*
// *    감액계산(퇴직금 - 감액)                                                 *
// *----------------------------------------------------------------------------*/
procedure Procedure_Calc_Minus_Ret;
begin
    if ( trt_DB_MON_CNT > 0 ) then
    begin
        ///* 감액금액 */
        trt_RPT_MINUS_MONY  := Cut_10( Trunc(trt_RET_MONY  * trt_DB_MON_CNT  / trt_ACCU_MON / 2) + 5 );
        ///* 퇴직금 - 감액 */
        trt_RET_MONY        := trt_RET_MONY  - trt_RPT_MINUS_MONY ;
    end
    else
        ///* 감액금액 */
        trt_RPT_MINUS_MONY  := 0;
end;

///*----------------------------------------------------------------------------*
// *    임상교수      누적 년수 및 월수 구하기                                  *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Get_Acc;
begin
    WK_RTMDD := WK_RTMDD - 1;

    if ( WK_RTMDD = 0 ) then
    begin
        WK_RTMMM := WK_RTMMM - 1;
        WK_RTMDD := DD[WK_RTMMM];
    end;

    WOK_YEAR    := WK_RTMYY - WK_ENTYY;
    trt_ACCU_YR := WOK_YEAR;

    if ( WK_ENTMM < WK_RTMMM ) then
    begin
        WOK_MON := WK_RTMMM - WK_ENTMM + 1;
        trt_ACCU_YR := trt_ACCU_YR + 1;
    end
    else
    begin
        if ( WK_ENTMM = WK_RTMMM ) then
            WOK_MON := 1
        else
        begin
            WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
            WOK_YEAR := WOK_YEAR - 1;
        end;
    end;
    
    trt_ACCU_MON := (WOK_YEAR * 12) + WOK_MON;
    
    if ( WK_ENTMM = WK_RTMMM ) then trt_ACCU_YR := trt_ACCU_YR + 1;
end;


///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Get_In_Ret;
begin
      ///* 입사일자 */
     if ( Trim(trt_MID_RET_DT ) > '' ) then
     begin
          ///* 중간퇴직이 있으면 입사일자를 중간퇴직일자의 다음해 1월 1일로... */
          WK_ENTYMD := StrToIntDef(tem_MID_RET_YY,0) * 10000 + 10101;
          WK_ENTYM  := StrToIntDef(tem_MID_RET_YY,0) * 100 + 101;
          WK_ENTYY  := StrToIntDef(tem_MID_RET_YY,0) + 1;
          WK_ENTMM  := 1;
          WK_ENTDD  := 1;
     end
     else
     begin
          ///* 중간퇴직이 없으면 입사일자 */
          WK_ENTYMD := StrToIntDef(trt_IN_HOSPI_DT,0);
          WK_ENTYM  := StrToIntDef(tem_IN_HOSPI_YM,0);
          WK_ENTYY  := StrToIntDef(tem_IN_HOSPI_YY,0);
          WK_ENTMM  := StrToIntDef(tem_IN_HOSPI_MM,0);
          WK_ENTDD  := StrToIntDef(tem_IN_HOSPI_DD,0);
     end;

     ///* 퇴직일자 */
     WK_RTMYMD := StrToIntDef(trt_RET_DT,0);
     WK_RTMYM  := StrToIntDef(tem_RET_YM,0);
     WK_RTMYY  := StrToIntDef(tem_RET_YY,0);
     WK_RTMMM  := StrToIntDef(tem_RET_MM,0);
     WK_RTMDD  := StrToIntDef(tem_RET_DD,0);
end;



{/*----------------------------------------------------------------------------*
 *    퇴직금계산에 사용되는 변수를 모두지운다                                 *
 *----------------------------------------------------------------------------*/}
Procedure clear_all_variables;
begin
    g_error     := FALSE         ;    //*  sql error                          */
                                                                           
    tem_IN_HOSPI_YM := ''   ;    //*  입사년월  YYYYMM                   */
    tem_IN_HOSPI_YY := ''   ;    //*  입사년      YYYY                   */
    tem_IN_HOSPI_MM := ''   ;    //*  입사월        MM                   */
    tem_IN_HOSPI_DD := ''   ;    //*  입사일자      DD                   */

    tem_RET_YM := ''       ;    //*  퇴직년월  YYYYMM                   */
    tem_RET_YY := ''       ;    //*  퇴직년      YYYY                   */
    tem_RET_MM := ''       ;    //*  퇴직월        MM                   */
    tem_RET_DD := ''       ;    //*  퇴직일자      DD                   */

    tem_MID_RET_YM := ''   ;    //*  중간퇴직년월  YYYYMM               */
    tem_MID_RET_YY := ''   ;    //*  중간퇴직년      YYYY               */
    tem_MID_RET_MM := ''   ;    //*  중간퇴직월        MM               */
    tem_MID_RET_DD := ''   ;    //*  중간퇴직일자      DD               */

    tem_SSN_YY   := ''     ;    //*  주민등록번호 - 년                  */
    tem_SSN_MM   := ''     ;    //*  주민등록번호 - 월                  */
    tem_SSN_DD   := ''     ;    //*  주민등록번호 - 일                  */

    tem_str := ''          ;    //*  임시문자 변수                      */

    WOK_YEAR     := 0            ;    //* int    누적년수 변수                */
    WOK_ACYEAR   := 0         ;    //* double 누적월수 / 12 변수           */
    WOK_ACYEAR_TMP := 0          ;    //* long   누적월수 임시 변수           */
    WOK_MON      := 0            ;    //* int    누적월수 변수                */
    WOK_RATE     := 0          ;    //* double 임시요율 변수                */

    WOK1_ACYEAR  := 0            ;    //* int    누적년수 변수                */
    WOK1_AMONTH  := 0            ;    //* int    누적월수 변수                */
    WOK1_CTRATE  := 0          ;    //* double 퇴직요율 변수                */
    WOK1_ETIPAY  := 0            ;    //* long   퇴직금   변수                */
    WOK1_TJSUDN  := 0            ;    //* long   퇴직수당 변수                */
                                                                           
    WOK2_ACYEAR  := 0            ;    //* int    누적년수 변수                */
    WOK2_AMONTH  := 0            ;    //* int    누적월수 변수                */
    WOK2_CTRATE  := 0          ;    //* double 퇴직요율 변수                */
    WOK2_ETIPAY  := 0            ;    //* long   퇴직금   변수                */
    WOK2_TJSUDN  := 0            ;    //* long   퇴직수당 변수                */
                                                                           
    WOK_TERM     := 0            ;    //* int    근무기간 변수                */
                                                                           
    WK_EVGPAY    := 0            ;    //* long   급여 합계 변수               */
    WK_COMP      := 0            ;    //* long   상여 합계 변수               */
                                                                           
    WK_COM1      := 0            ;    //* long   temp                         */
                                                                           
    WK_ENTYMD    := 0            ;    //* long   입사일자 변수                */
    WK_ENTYM     := 0            ;    //* long   입사년월 변수                */
    WK_ENTYY     := 0            ;    //* int    입사년도 변수                */
    WK_ENTMM     := 0            ;    //* int    입사월   변수                */
    WK_ENTDD     := 0            ;    //* int    입사일   변수                */
                                                                           
    WK_RTMYMD    := 0            ;    //* long   퇴직일자 변수                */
    WK_RTMYM     := 0            ;    //* long   퇴직년월 변수                */
    WK_RTMYY     := 0            ;    //* int    퇴직년도 변수                */
    WK_RTMMM     := 0            ;    //* int    퇴직월   변수                */
    WK_RTMDD     := 0            ;    //* int    퇴직일   변수                */
                                                                           
    WK_FAVPAY    := 0            ;    //* long   명예퇴직수당 변수            */
    WK_TOTPAY    := 0            ;    //* long   기본급여     변수            */
    WK_COM11     := 0          ;    //* double temp                         */
                                                                           
    WK_SNGYY     := 0            ;    //* int    주민등록 - YY                */
    WK_SNGMM     := 0            ;    //* int    주민등록 - MM                */
    WK_SNGDD     := 0            ;    //* int    주민등록 - DD                */
                                                                           
    WK_ENDYY     := 0            ;    //* int    정년일   - YY                */
    WK_ENDMM     := 0            ;    //* int    정년일   - MM                */
    WK_ENDDD     := 0            ;    //* int    정년일   - DD                */

    WK_JANYY     := 0            ;    //* int    잔여년수                     */
    WK_JANMM     := 0            ;    //* int    잔여월수                     */
    WK_JMONSU    := 0            ;    //* int    잔여월수                     */
                                                                           
                                                                           
    //***** 퇴직 내역 Table *****/                                          
    trt_ID           := ''  ;    //* 개인번호                            */
    trt_RET_DT       := ''  ;    //* 퇴직일자                            */
    trt_ADJMT_DT     := ''  ;    //* 작업일자                            */
    trt_MID_RET_DT   := ''  ;    //* 중간퇴직일자                        */
    trt_JOBTYPE_CD   := ''  ;    //* 직종코드                            */
    trt_NM           := ''  ;    //* 성명                                */
    trt_SSN          := ''  ;    //* 주민등록번호                        */
    trt_JOBTYPE1_CD  := ''  ;    //* 직종구분                            */
    trt_POSRK_CD     := ''  ;    //* 직급코드                            */
    trt_COST_UNT_CD  := ''  ;    //* 책임회계단위코드                    */
    trt_CU_DUTY_CD   := ''  ;    //* 현재직책코드                        */
    trt_PYSTEP       := ''  ;    //* 호봉                                */
    trt_IN_HOSPI_DT  := ''  ;    //* 입사일자                            */
    trt_TELEPHONE    := ''  ;    //* 연락처                              */
    trt_ADDR         := ''  ;    //* 주소                                */
    trt_RET_RSN      := ''  ;    //* 퇴직사유                            */
    trt_T_WK_DAYS          := 0  ;    //* 총근무일수                          */
    trt_RET_ALW            := 0  ;    //* 퇴직수당                            */
    trt_RET_INCM_D         := 0  ;    //* 퇴직소득공제                        */
    trt_RET_INCM_T         := 0  ;    //* 퇴직소득과세표준                    */
    trt_AVR_TAXST          := 0  ;    //* 평균과세표준                        */
    trt_EXP_WORKAT         := 0  ;    //* 연평균산출세액                      */
    trt_COMPUT_TAX         := 0  ;    //* 산출세액                            */
    trt_TAXD               := 0  ;    //* 세액공제                            */
    trt_GATAX              := 0  ;    //* 갑근세                              */
    trt_RES_TAX            := 0  ;    //* 주민세                              */
    trt_DB_MON_CNT         := 0  ;    //* 감액월수                            */
    trt_PA_MON_CNT         := 0  ;    //* 파견월수                            */
    trt_ACCU_MON           := 0  ;    //* 누적월수                            */
    trt_ACCU_YR            := 0  ;    //* 누적년수                            */
    trt_RETMN_APP          := 0;    //* 퇴직금적용율                        */
    trt_YEAR_YN      := ''  ;    //* 잔여개월을 1년으로                  */
    trt_HRET_YN      := ''  ;    //* 명예퇴직여부                        */
    trt_HRET_ALW           := 0  ;    //* 명예퇴직수당                        */
    trt_RINSU_MONY         := 0  ;    //* 단체퇴직보험금                      */
    trt_YMVAC              := 0  ;    //* 년월차                              */
    trt_AVR_SALARY         := 0  ;    //* 평균임금                            */
    trt_RET_MONY           := 0  ;    //* 퇴직금                              */
    trt_B_OTH_PY           := 0  ;    //* 상여금별도지급                      */
    trt_HOLI_PY            := 0  ;    //* 휴일별도지급                        */
    trt_OT_PY              := 0  ;    //* 시간외별도지급                      */
    trt_NGT_PY             := 0  ;    //* 야간별도지급                        */
    trt_NPEN_BON           := 0  ;    //* 퇴직전환금본인부담                  */
    trt_NPEN_PA            := 0  ;    //* 퇴직전환금파견지부담                */
    trt_MEAL_SPRT_RET      := 0  ;    //* 급식비 환입                         */
    trt_TRAF_SPRT_RET      := 0  ;    //* 교통비 환입                         */
    trt_NOREST_RET         := 0  ;    //* 월차수당 환입                       */
    trt_CAREINS_MN         := 0  ;    //* 의료보험료                          */
    trt_PY_RET             := 0  ;    //* 급여 환입                           */
    trt_TAX_RET            := 0  ;    //* 세액공제(환입)                      */
    trt_CREDIT_ATTMONY     := 0  ;    //* 채권압류금                          */
    trt_EMP_INS            := 0  ;    //* 고용보험료                          */
    trt_NORMAL_SAL         := 0  ;    //* 통상임금                            */
    trt_REAL_RET_MN        := 0  ;    //* 퇴직금실입금액                      */
    trt_RPT_ACCU_MON       := 0  ;    //* 원천징수용 누적월수                 */
    trt_RPT_ACCU_YR        := 0  ;    //* 원천징수용 누적년수                 */
    trt_RPT_MON_MONY       := 0  ;    //* 잔여개월분 금액                     */
    trt_RPT_MINUS_MONY     := 0  ;    //* 감액금액                            */
    trt_RPT_96_TERM        := 0  ;    //* 임상교수직 96년이후 근무일수        */
    trt_RPT_HRET_RMD_MON   := 0  ;    //* 명예퇴직시 정년까지의 월수          */
    trt_RPT_RET_ALW_APP    := 0  ;    //* 퇴직수당 적용율                     */
    trt_RPT_BORA_RET_MONY  := 0  ;    //* 보라매부담 퇴직금                   */
    trt_RPT_BORA_RET_ALW   := 0  ;    //* 보라매부담 퇴직수당                 */
    trt_RPT_BORA_HRET_ALW  := 0  ;    //* 보라매부담 명예퇴직수당             */
                           
                           
    //***** 퇴직요율 Table *****/
    trw_SERV_YR        := 0      ;    //* 근속년수                            */
    trw_DIFF_LAW       := 0    ;    //* 요율차이                            */
    trw_RET_LAW        := 0    ;    //* 퇴직금요율                          */
    trw_SERV_YR2       := 0      ;    //* 근속년수   Next                     */
    trw_DIFF_LAW2      := 0    ;    //* 요율차이   Next                     */
    trw_RET_LAW2       := 0    ;    //* 퇴직금요율 Next                     */
end;

end.



