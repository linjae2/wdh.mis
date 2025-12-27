unit gbr_p_ja_02;

(*///*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 퇴직                                                 |
|   3. PROGRAM    명  : 개인별 중간정산                                   |
|   4. PROGRAM    ID  : gbr_p_01.pc                                          |
|   5. 작   성    일  : 1999.11.07              작 성 자 : 김대현            |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbr_p_01.def                              |
*****************************************************************************/*)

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
     WOK_ACYEAR          : LongInt;    ///*  누적월수 / 12 변수              */
     WOK_ACYEAR_TMP      : Double;    ///*  누적월수 임시 변수              */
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

     WK_EVGPAY           : Double;    ///*  급여 합계 변수                  */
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

     //////////////////////////////////////////////////////////////////////////
     WP_D_RET_AMT        : LongInt;    //단수퇴직금
     WP_N_RET_AMT        : LongInt;    //누적퇴직금


     WK_SNGYY            : integer;   ///*  주민등록 - YY                   */
     WK_SNGMM            : integer;   ///*  주민등록 - MM                   */
     WK_SNGDD            : integer;   ///*  주민등록 - DD                   */

     WK_ENDYY            : integer;   ///*  정년일   - YY                   */
     WK_ENDMM            : integer;   ///*  정년일   - MM                   */
     WK_ENDDD            : integer;   ///*  정년일   - DD                   */

     WK_JANYY            : integer;   ///*  잔여년수                        */
     WK_JANMM            : integer;   ///*  잔여월수                        */
     WK_JMONSU           : integer;   ///*  잔여월수                        */

     nTemp1              : Double;
     
     arrAlw2 : array[0..3] of double = (0,0,0,0);
     arrAlw  : array[0..3] of double = (0,0,0,0);

     m_Pay_date,m_id,m_work_id : string;
     m_Row_Cnt : integer;
     m_Item_List : TStringList;
     m_Memo : TMemo;
     DD : array[0..12] of integer = (0,31,28,31,30,31,30,31,31,30,31,30,31);
     Procedure gbr_calc02_proc( I_ADMT_DATE  : String ;  {일자}
                                I_WORK_ID    : String ;
                                I_ID         : String;
                                I_MEMO       : TMemo); {처리할 개인번호 배열}
     Function  Function_Get_WorkID_Count( ID_CALC,ADJMT_DT : String ) : integer;
     Procedure Procedure_Calc01_Ret( ID_CALC,ADJMT_DT : String);
     Procedure Procedure_Get_In_Ret;
     Procedure Procedure_Get_Acc;
     Procedure Procedure_Calc_Ret_1(ID,ADJMT_DT : String);
     Procedure Procedure_Calc_Ret_1_N(ID,ADJMT_DT : String);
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
     function  fn_get_taxrate( amt:Integer):Integer;

implementation

uses GBDMT, mutils, Pay, comfunc, GBRETLWT, GBRETMIT, GBTAXRAT, DateUtils;




Procedure gbr_calc02_proc( I_ADMT_DATE  : String ;  {일자}
                           I_WORK_ID    : String ;  {수정자}
                           I_ID         : String;
                           I_MEMO : TMemo ); {처리할 개인번호 배열}
var  i : Integer;
     nID : String;
begin
     m_Pay_date := I_ADMT_DATE; m_work_id := I_WORK_ID;
     nID := I_ID;
     m_Memo := I_MEMO;

     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType :=  ltBatchOptimistic;
     Query2.CursorLocation    := clUseClient;
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType :=  ltBatchOptimistic;
     Query3.CursorLocation    := clUseClient;
     Query4 := TADOQuery.Create(Application);
     Query4.Connection := GBDMS.ADOConnection1;
     Query4.LockType :=  ltBatchOptimistic;

     Procedure_Calc01_Ret(nID, m_Pay_date);

     Query2.Close; Query2.Free;
     Query3.Close; Query3.Free;
     Query4.Close; Query4.Free;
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
Function Function_Get_WorkID_Count( ID_CALC,ADJMT_DT : String ) : integer;
var
    i_tmp  : Integer;
begin
     with  Query3 do
     begin
          Sql.Clear;
          Sql.Add(' SELECT COUNT(ID) CONT FROM GBRETMIT ');
          Sql.Add(' WHERE 1   =   1   ');
          Sql.Add('     AND ID       = ' + '''' + Trim(ID_CALC) + '''         ');
          Sql.Add('     AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          ////m_Memo.Text := '';
          ////m_Memo.Text := Sql.Text;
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

   if (i_sum = 0)  then exit;  /////*  퇴직금계산 대상자가 없다면  */

   with  Query2 do
   begin
      Sql.Clear;
      Sql.Add('   SELECT ID                            trm_ID,                  /*P 개인번호 */             ');
      Sql.Add('          ADJMT_DT                      trm_ADJMT_DT,            /*  작업일자            */  ');
      Sql.Add('          MID_RET_DT                    trm_MID_RET_DT,          /*  중간퇴직일자        */  ');
      Sql.Add('          MID_RET_DT_B                  trm_MID_RET_DT_B,        /*  중간퇴직일자        */  ');
      Sql.Add('          SUBSTRING(MID_RET_DT,1,6)     tem_MID_RET_YM,          /*  중간퇴직년월  YYYYMM*/  ');
      Sql.Add('          SUBSTRING(MID_RET_DT,1,4)     tem_MID_RET_YY,          /*  중간퇴직년    YYYY  */  ');
      Sql.Add('          SUBSTRING(MID_RET_DT,5,2)     tem_MID_RET_MM,          /*  중간퇴직월    MM    */  ');
      Sql.Add('          SUBSTRING(MID_RET_DT,7,2)     tem_MID_RET_DD,          /*  중간퇴직일    DD    */  ');
      Sql.Add('          JOBTYPE_CD                    trm_JOBTYPE_CD,          /*  직종코드            */  ');
      Sql.Add('          NM                            trm_NM,                  /*  성명                */  ');
      Sql.Add('          SSN                           trm_SSN,                 /*  주민등록번호        */  ');
      Sql.Add('          SUBSTRING(SSN,1,2)            tem_SSN_YY,              /*  주민등록번호 - 년   */  ');
      Sql.Add('          SUBSTRING(SSN,3,2)            tem_SSN_MM,              /*  주민등록번호 - 월   */  ');
      Sql.Add('          SUBSTRING(SSN,5,2)            tem_SSN_DD,              /*  주민등록번호 - 일   */  ');
      Sql.Add('          JOBTYPE1_CD                   trm_JOBTYPE1_CD,         /*  직종구분            */  ');
      Sql.Add('          POSRK_CD                      trm_POSRK_CD,            /*  직급코드            */  ');
      Sql.Add('          COST_UNT_CD                   trm_COST_UNT_CD,         /*  책임회계단위코드    */  ');
      Sql.Add('          CU_DUTY_CD                    trm_CU_DUTY_CD,          /*  현재직책코드        */  ');
      Sql.Add('          PYSTEP                        trm_PYSTEP,              /*  호봉                */  ');
      Sql.Add('          IN_HOSPI_DT                   trm_IN_HOSPI_DT,         /*  입사일자            */  ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,6)    tem_IN_HOSPI_YM,         /*  입사년월  YYYYMM    */  ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,1,4)    tem_IN_HOSPI_YY,         /*  입사년    YYYY      */  ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,5,2)    tem_IN_HOSPI_MM,         /*  입사월    MM        */  ');
      Sql.Add('          SUBSTRING(IN_HOSPI_DT,7,2)    tem_IN_HOSPI_DD,         /*  입사일    DD        */  ');
      Sql.Add('          TELEPHONE                     trm_TELEPHONE,           /*  연락처              */  ');
      Sql.Add('          ADDR                          trm_ADDR,                /*  주소                */  ');
      Sql.Add('          RET_RSN                       trm_RET_RSN,             /*  퇴직사유            */  ');
      Sql.Add('          T_WK_DAYS                     trm_T_WK_DAYS,           /*  총근무일수          */  ');
      Sql.Add('          RET_ALW                       trm_RET_ALW,             /*  퇴직수당            */  ');
      Sql.Add('          RET_INCM_D                    trm_RET_INCM_D,          /*  퇴직소득공제        */  ');
      Sql.Add('          RET_INCM_T                    trm_RET_INCM_T,          /*  퇴직소득과세표준    */  ');
      Sql.Add('          AVR_TAXST                     trm_AVR_TAXST,           /*  연평균과세표준      */  ');
      Sql.Add('          EXP_WORKAT                    trm_EXP_WORKAT,          /*  연평균과산출세액    */  ');
      Sql.Add('          COMPUT_TAX                    trm_COMPUT_TAX,          /*  산출세액            */  ');
      Sql.Add('          TAXD                          trm_TAXD,                /*  세액공제            */  ');
      Sql.Add('          GATAX                         trm_GATAX,               /*  갑근세              */  ');
      Sql.Add('          RES_TAX                       trm_RES_TAX,             /*  주민세              */  ');
      Sql.Add('          DB_MON_CNT                    trm_DB_MON_CNT,          /*  감액월수            */  ');
      Sql.Add('          PA_MON_CNT                    trm_PA_MON_CNT,          /*  파견월수            */  ');
      Sql.Add('          ACCU_MON                      trm_ACCU_MON,            /*  누적월수            */  ');
      Sql.Add('          ACCU_YR                       trm_ACCU_YR,             /*  누적년수            */  ');
      Sql.Add('          RETMN_APP                     trm_RETMN_APP,           /*  퇴직금적용율        */  ');
      Sql.Add('          YEAR_YN                       trm_YEAR_YN,             /*  잔여개월을 1년으로  */  ');
      Sql.Add('          HRET_YN                       trm_HRET_YN,             /*  명예퇴직여부        */  ');
      Sql.Add('          HRET_ALW                      trm_HRET_ALW,            /*  명예퇴직수당        */  ');
      Sql.Add('          RINSU_MONY                    trm_RINSU_MONY,          /*  단체퇴직보험금      */  ');
      Sql.Add('          YMVAC                         trm_YMVAC,               /*  년월차              */  ');
      Sql.Add('          AVR_SALARY                    trm_AVR_SALARY,          /*  평균임금            */  ');
      Sql.Add('          RET_MONY                      trm_RET_MONY,            /*  퇴직금              */  ');
      Sql.Add('          B_OTH_PY                      trm_B_OTH_PY,            /*  상여금별도지급      */  ');
      Sql.Add('          HOLI_PY                       trm_HOLI_PY,             /*  휴일별도지급        */  ');
      Sql.Add('          OT_PY                         trm_OT_PY,               /*  시간외별도지급      */  ');
      Sql.Add('          NGT_PY                        trm_NGT_PY,              /*  야간별도지급        */  ');
      Sql.Add('          NPEN_BON                      trm_NPEN_BON,            /*  퇴직전환금본인부담  */  ');
      Sql.Add('          NPEN_PA                       trm_NPEN_PA,             /*  퇴직전환금파견부담  */  ');
      Sql.Add('          MEAL_SPRT_RET                 trm_MEAL_SPRT_RET,       /*  급식비 환입         */  ');
      Sql.Add('          TRAF_SPRT_RET                 trm_TRAF_SPRT_RET,       /*  교통비 환입         */  ');
      Sql.Add('          NOREST_RET                    trm_NOREST_RET,          /*  월차수당            */  ');
      Sql.Add('          CAREINS_MN                    trm_CAREINS_MN,          /*  의료보험료          */  ');
      Sql.Add('          PY_RET                        trm_PY_RET,              /*  급여환입            */  ');
      Sql.Add('          TAX_RET                       trm_TAX_RET,             /*  세액공제(환입)      */  ');
      Sql.Add('          CREDIT_ATTMONY                trm_CREDIT_ATTMONY,      /*  채권압류금          */  ');
      Sql.Add('          EMP_INS                       trm_EMP_INS,             /*  고용보험료          */  ');
      Sql.Add('          NORMAL_SAL                    trm_NORMAL_SAL,          /*  통상임금            */  ');
      Sql.Add('          REAL_RET_MN                   trm_REAL_RET_MN,         /*  퇴직금실입금액      */  ');
      Sql.Add('          RPT_ACCU_MON                  trm_RPT_ACCU_MON,        /*  원천징수용 누적월수 */  ');
      Sql.Add('          RPT_ACCU_YR                   trm_RPT_ACCU_YR,         /*  원천징수용 누적년수 */  ');
      Sql.Add('          RPT_MON_MONY                  trm_RPT_MON_MONY,        /*  잔여개월분 금액     */  ');
      Sql.Add('          RPT_MINUS_MONY                trm_RPT_MINUS_MONY,      /*  감액금액            */  ');
      Sql.Add('          RPT_96_TERM                   trm_RPT_96_TERM,         /*  임상교수직 96년이후 근무일수 */  ');
      Sql.Add('          RPT_HRET_RMD_MON              trm_RPT_HRET_RMD_MON,    /*  명예퇴직시 정년까지의 월수 */    ');
      Sql.Add('          RPT_RET_ALW_APP               trm_RPT_RET_ALW_APP,     /*  퇴직수당 적용율    */            ');
      Sql.Add('          RPT_BORA_RET_MONY             trm_RPT_BORA_RET_MONY,   /*  보라매부담 퇴직금  */            ');
      Sql.Add('          RPT_BORA_RET_ALW              trm_RPT_BORA_RET_ALW,    /*  보라매부담 퇴직수당*/            ');
      Sql.Add('          RPT_BORA_HRET_ALW             trm_RPT_BORA_HRET_ALW,   /*  보라매부담 명예퇴직수당 */       ');
      Sql.Add('          ACCU_RET_M1_YR                trm_ACCU_RET_M1_YR,      /*  단수년수   */                    ');
      Sql.Add('          ACCU_RET_M1_MON               trm_ACCU_RET_M1_MON,     /*  단수 월수  */                    ');
      Sql.Add('          ACCU_RET_M2_YR                trm_ACCU_RET_M2_YR,      /*  누진연수   */                    ');
      Sql.Add('          ACCU_RET_M2_MON               trm_ACCU_RET_M2_MON,     /*  누진월수   */                    ');
      Sql.Add('          ACCU_RET_M3_YR                trm_ACCU_RET_M3_YR,      /*  근속연수   */                    ');
      Sql.Add('          ACCU_RET_M3_MON               trm_ACCU_RET_M3_MON,     /*  근속월수   */                    ');
      Sql.Add('          RET_REL2                      trm_RET_REL2,            /*  단수년수   */                    ');
      Sql.Add('          RET_REL                       trm_RET_REL,             /*  단수 월수  */                    ');
      Sql.Add('          NU_REL                        trm_NU_REL,              /*  누진연수   */                    ');
      Sql.Add('          NU_JAN_REL                    trm_NU_JAN_REL,          /*  누진연수   */                    ');
      Sql.Add('          TBNS_ALW                      trm_TBNS_ALW,            /*  누진월수   */                    ');
      Sql.Add('          TSUDANG_ALW                   trm_TSUDANG_ALW          /*  근속연수   */                    ');
      Sql.Add('   FROM  GBRETMIT                                          ');
      Sql.Add('   WHERE  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''     ');
      if Trim(ID_CALC) <> '' then
      Sql.Add('     AND  ID       =  ISNULL(' + '''' + Trim(ID_CALC) + ''', ID)                 ');
      Sql.Add('   ORDER BY ID                                             ');
      ////m_Memo.Text := '';
      ////m_Memo.Text := Sql.Text;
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
            trm_ID                  := FieldByName('trm_ID'               ).AsString;
            trm_ADJMT_DT            := FieldByName('trm_ADJMT_DT'         ).AsString;
            trm_MID_RET_DT          := FieldByName('trm_MID_RET_DT'       ).AsString;
            trm_MID_RET_DT_B        := FieldByName('trm_MID_RET_DT_B'     ).AsString;
            tem_MID_RET_YM          := FieldByName('tem_MID_RET_YM'       ).AsString;
            tem_MID_RET_YY          := FieldByName('tem_MID_RET_YY'       ).AsString;
            tem_MID_RET_MM          := FieldByName('tem_MID_RET_MM'       ).AsString;
            tem_MID_RET_DD          := FieldByName('tem_MID_RET_DD'       ).AsString;
            trm_JOBTYPE_CD          := FieldByName('trm_JOBTYPE_CD'       ).AsString;
            trm_NM                  := FieldByName('trm_NM'               ).AsString;
            trm_SSN                 := FieldByName('trm_SSN'              ).AsString;
            tem_SSN_YY              := FieldByName('tem_SSN_YY'           ).AsString;
            tem_SSN_MM              := FieldByName('tem_SSN_MM'           ).AsString;
            tem_SSN_DD              := FieldByName('tem_SSN_DD'           ).AsString;
            trm_JOBTYPE1_CD         := FieldByName('trm_JOBTYPE1_CD'      ).AsString;
            trm_POSRK_CD            := FieldByName('trm_POSRK_CD'         ).AsString;
            trm_COST_UNT_CD         := FieldByName('trm_COST_UNT_CD'      ).AsString;
            trm_CU_DUTY_CD          := FieldByName('trm_CU_DUTY_CD'       ).AsString;
            trm_PYSTEP              := FieldByName('trm_PYSTEP'           ).AsString;
            trm_IN_HOSPI_DT         := FieldByName('trm_IN_HOSPI_DT'      ).AsString;
            tem_IN_HOSPI_YM         := FieldByName('tem_IN_HOSPI_YM'      ).AsString;
            tem_IN_HOSPI_YY         := FieldByName('tem_IN_HOSPI_YY'      ).AsString;
            tem_IN_HOSPI_MM         := FieldByName('tem_IN_HOSPI_MM'      ).AsString;
            tem_IN_HOSPI_DD         := FieldByName('tem_IN_HOSPI_DD'      ).AsString;
            trm_TELEPHONE           := FieldByName('trm_TELEPHONE'        ).AsString;
            trm_ADDR                := FieldByName('trm_ADDR'             ).AsString;
            trm_RET_RSN             := FieldByName('trm_RET_RSN'          ).AsString;
            trm_T_WK_DAYS           := FieldByName('trm_T_WK_DAYS'        ).AsInteger;


            trm_DB_MON_CNT          := FieldByName('trm_DB_MON_CNT'       ).AsInteger;
            trm_PA_MON_CNT          := FieldByName('trm_PA_MON_CNT'       ).AsInteger;
            trm_YMVAC               := FieldByName('trm_YMVAC'            ).AsInteger;
            trm_YEAR_YN             := FieldByName('trm_YEAR_YN'          ).AsString;
            trm_HRET_YN             := FieldByName('trm_HRET_YN'          ).AsString;
            trm_NPEN_BON            := FieldByName('trm_NPEN_BON'         ).AsInteger;
            trm_NPEN_PA             := FieldByName('trm_NPEN_PA'          ).AsInteger;
            trm_MEAL_SPRT_RET       := FieldByName('trm_MEAL_SPRT_RET'    ).AsInteger;
            trm_TRAF_SPRT_RET       := FieldByName('trm_TRAF_SPRT_RET'    ).AsInteger;
            trm_NOREST_RET          := FieldByName('trm_NOREST_RET'       ).AsInteger;
            trm_CAREINS_MN          := FieldByName('trm_CAREINS_MN'       ).AsInteger;
            trm_PY_RET              := FieldByName('trm_PY_RET'           ).AsInteger;
            trm_TAX_RET             := FieldByName('trm_TAX_RET'          ).AsInteger;
            trm_CREDIT_ATTMONY      := FieldByName('trm_CREDIT_ATTMONY'   ).AsInteger;
            trm_B_OTH_PY            := FieldByName('trm_B_OTH_PY'         ).AsInteger;

            trm_RET_ALW             := FieldByName('trm_RET_ALW'          ).AsInteger;
            trm_RET_INCM_D          := FieldByName('trm_RET_INCM_D'       ).AsInteger;
            trm_RET_INCM_T          := FieldByName('trm_RET_INCM_T'       ).AsInteger;
            trm_AVR_TAXST           := FieldByName('trm_AVR_TAXST'        ).AsInteger;
            trm_EXP_WORKAT          := FieldByName('trm_EXP_WORKAT'       ).AsInteger;
            trm_COMPUT_TAX          := FieldByName('trm_COMPUT_TAX'       ).AsInteger;
            trm_TAXD                := FieldByName('trm_TAXD'             ).AsInteger;
            trm_GATAX               := FieldByName('trm_GATAX'            ).AsInteger;
            trm_RES_TAX             := FieldByName('trm_RES_TAX'          ).AsInteger;
            trm_DB_MON_CNT          := FieldByName('trm_DB_MON_CNT'       ).AsInteger;
            trm_PA_MON_CNT          := FieldByName('trm_PA_MON_CNT'       ).AsInteger;
            trm_ACCU_MON            := FieldByName('trm_ACCU_MON'         ).AsInteger;
            trm_ACCU_YR             := FieldByName('trm_ACCU_YR'          ).AsInteger;
            trm_RETMN_APP           := FieldByName('trm_RETMN_APP'        ).AsInteger;
            trm_YEAR_YN             := FieldByName('trm_YEAR_YN'          ).AsString;
            trm_HRET_YN             := FieldByName('trm_HRET_YN'          ).AsString;
            trm_HRET_ALW            := FieldByName('trm_HRET_ALW'         ).AsInteger;
            trm_RINSU_MONY          := FieldByName('trm_RINSU_MONY'       ).AsInteger;
            trm_YMVAC               := FieldByName('trm_YMVAC'            ).AsInteger;
            trm_AVR_SALARY          := FieldByName('trm_AVR_SALARY'       ).AsInteger;
            trm_RET_MONY            := FieldByName('trm_RET_MONY'         ).AsInteger;
            trm_B_OTH_PY            := FieldByName('trm_B_OTH_PY'         ).AsInteger;
            trm_HOLI_PY             := FieldByName('trm_HOLI_PY'          ).AsInteger;
            trm_OT_PY               := FieldByName('trm_OT_PY'            ).AsInteger;
            trm_NGT_PY              := FieldByName('trm_NGT_PY'           ).AsInteger;
            trm_NPEN_BON            := FieldByName('trm_NPEN_BON'         ).AsInteger;
            trm_NPEN_PA             := FieldByName('trm_NPEN_PA'          ).AsInteger;
            trm_MEAL_SPRT_RET       := FieldByName('trm_MEAL_SPRT_RET'    ).AsInteger;
            trm_TRAF_SPRT_RET       := FieldByName('trm_TRAF_SPRT_RET'    ).AsInteger;
            trm_NOREST_RET          := FieldByName('trm_NOREST_RET'       ).AsInteger;
            trm_CAREINS_MN          := FieldByName('trm_CAREINS_MN'       ).AsInteger;
            trm_PY_RET              := FieldByName('trm_PY_RET'           ).AsInteger;
            trm_TAX_RET             := FieldByName('trm_TAX_RET'          ).AsInteger;
            trm_CREDIT_ATTMONY      := FieldByName('trm_CREDIT_ATTMONY'   ).AsInteger;
            trm_EMP_INS             := FieldByName('trm_EMP_INS'          ).AsInteger;
            trm_NORMAL_SAL          := FieldByName('trm_NORMAL_SAL'       ).AsInteger;
            trm_REAL_RET_MN         := FieldByName('trm_REAL_RET_MN'      ).AsInteger;
            trm_RPT_ACCU_MON        := FieldByName('trm_RPT_ACCU_MON'     ).AsInteger;
            trm_RPT_ACCU_YR         := FieldByName('trm_RPT_ACCU_YR'      ).AsInteger;
            trm_RPT_MON_MONY        := FieldByName('trm_RPT_MON_MONY'     ).AsInteger;
            trm_RPT_MINUS_MONY      := FieldByName('trm_RPT_MINUS_MONY'   ).AsInteger;
            trm_RPT_96_TERM         := FieldByName('trm_RPT_96_TERM'      ).AsInteger;
            trm_RPT_HRET_RMD_MON    := FieldByName('trm_RPT_HRET_RMD_MON' ).AsInteger;
            trm_RPT_RET_ALW_APP     := FieldByName('trm_RPT_RET_ALW_APP'  ).AsInteger;
            trm_RPT_BORA_RET_MONY   := FieldByName('trm_RPT_BORA_RET_MONY').AsInteger;
            trm_RPT_BORA_RET_ALW    := FieldByName('trm_RPT_BORA_RET_ALW' ).AsInteger;
            trm_RPT_BORA_HRET_ALW   := FieldByName('trm_RPT_BORA_HRET_ALW').AsInteger;

            trm_ACCU_RET_M1_YR    := FieldByName('trm_ACCU_RET_M1_YR'   ).AsInteger;
            trm_ACCU_RET_M1_MON   := FieldByName('trm_ACCU_RET_M1_MON'  ).AsInteger;
            trm_ACCU_RET_M2_YR    := FieldByName('trm_ACCU_RET_M2_YR'   ).AsInteger;
            trm_ACCU_RET_M2_MON   := FieldByName('trm_ACCU_RET_M2_MON'  ).AsInteger;
            trm_ACCU_RET_M3_YR    := FieldByName('trm_ACCU_RET_M3_YR'   ).AsInteger;
            trm_ACCU_RET_M3_MON   := FieldByName('trm_ACCU_RET_M3_MON'  ).AsInteger;

            trm_RET_REL2          := FieldByName('trm_RET_REL2'     ).AsInteger;
            trm_RET_REL           := FieldByName('trm_RET_REL'      ).AsInteger;
            trm_NU_REL            := FieldByName('trm_NU_REL'       ).AsInteger;
            trm_NU_JAN_REL        := FieldByName('trm_NU_JAN_REL'   ).AsInteger;
            trm_TBNS_ALW          := FieldByName('trm_TBNS_ALW'     ).AsInteger;
            trm_TSUDANG_ALW       := FieldByName('trm_TSUDANG_ALW'  ).AsInteger;

           if trm_ADJMT_DT < '20200101' then
           begin
            Procedure_Calc_Ret_1(trm_ID ,trm_ADJMT_DT);
           end
           else
           begin
           Procedure_Calc_Ret_1_N(trm_ID ,trm_ADJMT_DT);
           end;

            /////* 명예퇴직수당 계산 */
            Procedure_Calc_Hret(trm_ID ,trm_ADJMT_DT);

            /////* 보라매 부담금 계산 */
            //Procedure_Calc_Bora_Ret(trm_ID ,trm_ADJMT_DT);

            /////* 세금계산 (원천징수영수증) */
            Procedure_Calc_Tax ;

            /////* 기타 금액 계산 */
            Procedure_Calc_Other(trm_ID ,trm_ADJMT_DT);

            /////* 퇴직내역을 Table에 저장 */
            Procedure_Update_Ret(trm_ID ,trm_ADJMT_DT);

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
          Sql.Add('          RPT_BORA_HRET_ALW      ,     /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('          ACCU_RET_M1_YR         ,     /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('          ACCU_RET_M1_MON        ,     /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('          ACCU_RET_M2_YR         ,     /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('          ACCU_RET_M2_MON        ,     /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('          ACCU_RET_M3_YR         ,     /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('          ACCU_RET_M3_MON              /*  보라매부담 명예퇴직수당 */       ');
          Sql.Add('   FROM  GBRETMIT                                          ');
          Sql.Add('   WHERE  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''       ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('     AND  ID       =  ISNULL(' + '''' + Trim(ID_CALC) + ''', ID)                 ');
          Sql.Add('   ORDER BY ID           ');
          //m_Memo.Text := '';
          //m_Memo.Text := Sql.Text;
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

               Procedure_Calc_Ret_1(trm_ID ,trm_ADJMT_DT); /////* 임상교수직 외의 직종 퇴직금 계산 */
               /////* 보라매 부담금 계산 */
               //Procedure_Calc_Bora_Ret(trm_ID ,trm_ADJMT_DT);

               /////* 세금계산 (원천징수영수증) */
               Procedure_Calc_Tax;

               /////* 기타 금액 계산 */
               Procedure_Calc_Other(trm_ID ,trm_ADJMT_DT);

               Query2.Post;
               /////* 퇴직내역을 Table에 저장 */
               Procedure_Update_Ret(trm_ID ,trm_ADJMT_DT);

               Query2.next;
          end;  /////* end of while- 모든 해당직원의 퇴직금을 계산한다. */
     end;
end;


///*----------------------------------------------------------------------------*
// *    계산된 자료를 퇴직 내역 Table에 저장                                    *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Update_Ret(ID,ADJMT_DT : String);
begin
     if ( trm_RET_MONY  = 0 ) then exit;
     {
        dce_dbgwrite (DCE_LOG_ERROR,"<퇴직금이 없어서 퇴직내역을 Update하지 않음 >. RET_MONY = %d, ID = %s \n",
                                                                                    trm_RET_MONY,  trm_ID.arr );
        return( FAILURE );
        g_error = TRUE; /*  sql error */
     }

     with Query3 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  UPDATE GBRETMIT SET  ');
               Sql.Add('    JOBTYPE_CD        =  ' + '''' + Trim(trm_JOBTYPE_CD )  + '''      ,     /* 직종코드                     */  ');
               Sql.Add('    NM                =  ' + '''' + Trim(trm_NM )          + '''      ,     /* 성명                         */  ');
               Sql.Add('    SSN               =  ' + '''' + Trim(trm_SSN )         + '''      ,     /* 주민등록번호                 */  ');
               Sql.Add('    JOBTYPE1_CD       =  ' + '''' + Trim(trm_JOBTYPE1_CD ) + '''      ,     /* 직종구분                     */  ');
               Sql.Add('    POSRK_CD          =  ' + '''' + Trim(trm_POSRK_CD )    + '''      ,     /* 직급코드                     */  ');
               Sql.Add('    COST_UNT_CD       =  ' + '''' + Trim(trm_COST_UNT_CD ) + '''      ,     /* 책임회계단위코드             */  ');
               Sql.Add('    CU_DUTY_CD        =  ' + '''' + Trim(trm_CU_DUTY_CD )  + '''      ,     /* 현재직책코드                 */  ');
               Sql.Add('    PYSTEP            =  ' + '''' + Trim(trm_PYSTEP )      + '''      ,     /* 호봉                         */  ');
               Sql.Add('    IN_HOSPI_DT       =  ' + '''' + Trim(trm_IN_HOSPI_DT ) + '''      ,     /* 입사일자                     */  ');
               Sql.Add('    TELEPHONE         =  ' + '''' + Trim(trm_TELEPHONE )   + '''      ,     /* 연락처                       */  ');
               Sql.Add('    ADDR              =  ' + '''' + Trim(trm_ADDR )        + '''      ,     /* 주소                         */  ');
               Sql.Add('    RET_RSN           =  ' + '''' + Trim(trm_RET_RSN )     + '''      ,     /* 퇴직사유                     */  ');
               Sql.Add('    T_WK_DAYS         =  ' + fnStrToFloatReturnStrValue(trm_T_WK_DAYS )         + '   ,     /* 총근무일수                   */  ');
               Sql.Add('    RET_ALW           =  ' + fnStrToFloatReturnStrValue(trm_RET_ALW )           + '   ,     /* 퇴직수당                     */  ');
               Sql.Add('    RET_INCM_D        =  ' + fnStrToFloatReturnStrValue(trm_RET_INCM_D )        + '   ,     /* 퇴직소득공제                 */  ');
               Sql.Add('    RET_INCM_T        =  ' + fnStrToFloatReturnStrValue(trm_RET_INCM_T )        + '   ,     /* 퇴직소득과세표준             */  ');
               Sql.Add('    AVR_TAXST         =  ' + fnStrToFloatReturnStrValue(trm_AVR_TAXST )         + '   ,     /* 평균과세표준                 */  ');
               Sql.Add('    EXP_WORKAT        =  ' + fnStrToFloatReturnStrValue(trm_EXP_WORKAT )        + '   ,     /* 연평균산출세액               */  ');
               Sql.Add('    COMPUT_TAX        =  ' + fnStrToFloatReturnStrValue(trm_COMPUT_TAX )        + '   ,     /* 산출세액                     */  ');
               Sql.Add('    TAXD              =  ' + fnStrToFloatReturnStrValue(trm_TAXD )              + '   ,     /* 세액공제                     */  ');
               Sql.Add('    GATAX             =  ' + fnStrToFloatReturnStrValue(trm_GATAX )             + '   ,     /* 갑근세                       */  ');
               Sql.Add('    RES_TAX           =  ' + fnStrToFloatReturnStrValue(trm_RES_TAX )           + '   ,     /* 주민세                       */  ');
               Sql.Add('    DB_MON_CNT        =  ' + fnStrToFloatReturnStrValue(trm_DB_MON_CNT )        + '   ,     /* 감액월수                     */  ');
               Sql.Add('    PA_MON_CNT        =  ' + fnStrToFloatReturnStrValue(trm_PA_MON_CNT )        + '   ,     /* 파견월수                     */  ');
               Sql.Add('    ACCU_MON          =  ' + fnStrToFloatReturnStrValue(trm_ACCU_MON )          + '   ,     /* 누적월수                     */  ');
               Sql.Add('    ACCU_YR           =  ' + fnStrToFloatReturnStrValue(trm_ACCU_YR )           + '   ,     /* 누적년수                     */  ');
               Sql.Add('    RETMN_APP         =  ' + FloatToStr(trm_RETMN_APP )         + '   ,     /* 퇴직금적용율                 */  ');
               //Sql.Add('    RETMN_APP         =  ' + fnStrToFloatReturnStrValue(trm_RETMN_APP )         + '   ,     /* 퇴직금적용율                 */  ');
               Sql.Add('    YEAR_YN           =  ' + '''' + Trim(trm_YEAR_YN )                          + ''' ,     /* 잔여개월을 1년으로           */  ');
               Sql.Add('    HRET_YN           =  ' + '''' + Trim(trm_HRET_YN )                          + ''' ,     /* 명예퇴직여부                 */  ');
               Sql.Add('    HRET_ALW          =  ' + fnStrToFloatReturnStrValue(trm_HRET_ALW )          + '   ,     /* 명예퇴직수당                 */  ');
               Sql.Add('    RINSU_MONY        =  ' + fnStrToFloatReturnStrValue(trm_RINSU_MONY )        + '   ,     /* 단체퇴직보험금               */  ');
               Sql.Add('    YMVAC             =  ' + fnStrToFloatReturnStrValue(trm_YMVAC )             + '   ,     /* 년월차                       */  ');
               Sql.Add('    AVR_SALARY        =  ' + fnStrToFloatReturnStrValue(trm_AVR_SALARY )        + '   ,     /* 평균임금                     */  ');
               Sql.Add('    RET_MONY          =  ' + fnStrToFloatReturnStrValue(trm_RET_MONY )          + '   ,     /* 퇴직금                       */  ');
               Sql.Add('    B_OTH_PY          =  ' + fnStrToFloatReturnStrValue(trm_B_OTH_PY )          + '   ,     /* 상여금별도지급               */  ');
               Sql.Add('    HOLI_PY           =  ' + fnStrToFloatReturnStrValue(trm_HOLI_PY )           + '   ,     /* 휴일별도지급                 */  ');
               Sql.Add('    OT_PY             =  ' + fnStrToFloatReturnStrValue(trm_OT_PY )             + '   ,     /* 시간외별도지급               */  ');
               Sql.Add('    NGT_PY            =  ' + fnStrToFloatReturnStrValue(trm_NGT_PY )            + '   ,     /* 야간별도지급                 */  ');
               Sql.Add('    NPEN_BON          =  ' + fnStrToFloatReturnStrValue(trm_NPEN_BON )          + '   ,     /* 퇴직전환금본인부담           */  ');
               Sql.Add('    NPEN_PA           =  ' + fnStrToFloatReturnStrValue(trm_NPEN_PA )           + '   ,     /* 퇴직전환금파견지부담         */  ');
               Sql.Add('    MEAL_SPRT_RET     =  ' + fnStrToFloatReturnStrValue(trm_MEAL_SPRT_RET )     + '   ,     /* 급식비 환입                  */  ');
               Sql.Add('    TRAF_SPRT_RET     =  ' + fnStrToFloatReturnStrValue(trm_TRAF_SPRT_RET )     + '   ,     /* 교통비 환입                  */  ');
               Sql.Add('    NOREST_RET        =  ' + fnStrToFloatReturnStrValue(trm_NOREST_RET )        + '   ,     /* 월차수당 환입                */  ');
               Sql.Add('    CAREINS_MN        =  ' + fnStrToFloatReturnStrValue(trm_CAREINS_MN )        + '   ,     /* 의료보험료                   */  ');
               Sql.Add('    PY_RET            =  ' + fnStrToFloatReturnStrValue(trm_PY_RET )            + '   ,     /* 급여 환입                    */  ');
               Sql.Add('    TAX_RET           =  ' + fnStrToFloatReturnStrValue(trm_TAX_RET )           + '   ,     /* 세액공제(환입)               */  ');
               Sql.Add('    CREDIT_ATTMONY    =  ' + fnStrToFloatReturnStrValue(trm_CREDIT_ATTMONY )    + '   ,     /* 채권압류금                   */  ');
               Sql.Add('    EMP_INS           =  ' + fnStrToFloatReturnStrValue(trm_EMP_INS )           + '   ,     /* 고용보험료                   */  ');
               Sql.Add('    NORMAL_SAL        =  ' + fnStrToFloatReturnStrValue(trm_NORMAL_SAL )        + '   ,     /* 통상임금                     */  ');
               Sql.Add('    REAL_RET_MN       =  ' + fnStrToFloatReturnStrValue(trm_REAL_RET_MN )       + '   ,     /* 퇴직금실입금액               */  ');
               Sql.Add('    RPT_ACCU_MON      =  ' + fnStrToFloatReturnStrValue(trm_RPT_ACCU_MON )      + '   ,     /* 원천징수용 누적월수          */  ');
               Sql.Add('    RPT_ACCU_YR       =  ' + fnStrToFloatReturnStrValue(trm_RPT_ACCU_YR )       + '   ,     /* 원천징수용 누적년수          */  ');
               Sql.Add('    RPT_MON_MONY      =  ' + fnStrToFloatReturnStrValue(trm_RPT_MON_MONY )      + '   ,     /* 잔여개월분 금액              */  ');
               Sql.Add('    RPT_MINUS_MONY    =  ' + fnStrToFloatReturnStrValue(trm_RPT_MINUS_MONY )    + '   ,     /* 감액금액                     */  ');
               Sql.Add('    RPT_96_TERM       =  ' + fnStrToFloatReturnStrValue(trm_RPT_96_TERM )       + '   ,     /* 임상교수직 96년이후 근무일수 */  ');
               Sql.Add('    RPT_HRET_RMD_MON  =  ' + fnStrToFloatReturnStrValue(trm_RPT_HRET_RMD_MON )  + '   ,     /* 명예퇴직시 정년까지의 월수   */  ');
               Sql.Add('    RPT_RET_ALW_APP   =  ' + fnStrToFloatReturnStrValue(trm_RPT_RET_ALW_APP )   + '   ,     /* 퇴직수당 적용율              */  ');
               Sql.Add('    RPT_BORA_RET_MONY =  ' + fnStrToFloatReturnStrValue(trm_RPT_BORA_RET_MONY ) + '   ,     /* 보라매부담 퇴직금            */  ');

               Sql.Add('    RET_REL2      =  ' + fnStrToFloatReturnStrValue(trm_RET_REL2 )      + '   ,     /* 잔여개월분 금액              */  ');
               Sql.Add('    RET_REL    =  ' + fnStrToFloatReturnStrValue(trm_RET_REL )    + '   ,     /* 감액금액                     */  ');
               Sql.Add('    NU_REL       =  ' + fnStrToFloatReturnStrValue(trm_NU_REL )       + '   ,     /* 임상교수직 96년이후 근무일수 */  ');
               Sql.Add('    NU_JAN_REL  =  ' + FloatToStr(trm_NU_JAN_REL )  + '   ,     /* 명예퇴직시 정년까지의 월수   */  ');
               Sql.Add('    TBNS_ALW   =  ' + fnStrToFloatReturnStrValue(trm_TBNS_ALW )   + '   ,     /* 퇴직수당 적용율              */  ');
               Sql.Add('    TSUDANG_ALW =  ' + fnStrToFloatReturnStrValue(trm_TSUDANG_ALW ) + '   ,     /* 보라매부담 퇴직금            */  ');

               Sql.Add('    RPT_BORA_RET_ALW  =  ' + fnStrToFloatReturnStrValue(trm_RPT_BORA_RET_ALW )  + '   ,     /* 보라매부담 퇴직수당          */  ');
               Sql.Add('    RPT_BORA_HRET_ALW =  ' + fnStrToFloatReturnStrValue(trm_RPT_BORA_HRET_ALW ) + '   ,     /* 보라매부담 명예퇴직수당      */  ');
               Sql.Add('    EDIT_DT           =  CONVERT(CHAR(8),GETDATE(),112),                                                              /* 수정일                */  ');
               Sql.Add('    EDIT_ID           =  ' + '''' + Trim(m_work_id)                                                       + '''                     /* 수정자                   */  ');
               Sql.Add(' WHERE ID = ' + '''' + Trim(ID) + ''' ');
               Sql.Add('   AND ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
               Sql.Add('   AND  MID_RET_DT   =  ' + '''' + Trim(trm_MID_RET_DT )      + '''  ');
               //m_Memo.Text := '';
               //m_Memo.Text := Sql.Text;
               ExecSql;
               m_Memo.Lines.Add(trm_ID  + ' Update 성공');
          Except
           on E: Exception  do begin
               m_Memo.Lines.Add(trm_ID  + ' Update 실패');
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

    if ( trm_JOBTYPE1_CD  = '3' ) or
       ( trm_JOBTYPE1_CD  = '4' ) then
        ///* 월차수당 + 상여금 */
        alw := trm_YMVAC  + trm_B_OTH_PY
    else
        ///* 월차수당 + 휴일수당 + 시간외수당 + 야근수당 + 상여금 */
        alw := trm_YMVAC  + trm_HOLI_PY  +
               trm_OT_PY  + trm_NGT_PY   + trm_B_OTH_PY ;

    ///* 급식비환입 + 교통비환입 + 월차수당환입 + 급여환입 */
    ret := trm_MEAL_SPRT_RET  + trm_TRAF_SPRT_RET  + trm_NOREST_RET  + trm_PY_RET ;

    trm_EMP_INS   :=   Trunc((alw - ret) * 0.0045) ;
    trm_EMP_INS  :=   cut_10 ( trm_EMP_INS);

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
     ret_tot := trm_RET_MONY  + trm_HRET_ALW  + trm_RET_ALW ;
     ///* 소득세 + 주민세 + 퇴직전환금 + 의료보험료 + 고용보험료 + 세액공제 */
     tax := trm_GATAX  + trm_RES_TAX  + trm_NPEN_BON  + trm_NPEN_PA  +
            trm_CAREINS_MN  + trm_EMP_INS  + trm_TAX_RET ;

     if ( debt_mony = 0 ) then
         ///***** 채권압류금 *****/
         trm_CREDIT_ATTMONY  := 0
     else
     begin
         trm_CREDIT_ATTMONY  := Trunc(((ret_tot + ret) - tax) / 2);
         ///***** 채권압류금 *****/
         trm_CREDIT_ATTMONY  :=  trm_CREDIT_ATTMONY;
     end;


     ///* 지급금액 = 퇴직금 + 명예퇴직수당 + 퇴직수당 +
     //              월차수당 + 휴일수당 + 시간외수당 + 야근수당 + 상여금 */
     ret_plus  := ret_tot + alw;
     ///* 공제금액 = 소득세 + 주민세 + 퇴직전환금 + 의료보험료 + 고용보험료 + 세액공제 +
     //              급여환입 + 월차환입 + 급식비환입 + 교통비환입 + 퇴직연금보험 */
     ret_minus := tax + trm_PY_RET  + trm_NOREST_RET  +
                        trm_MEAL_SPRT_RET  + trm_TRAF_SPRT_RET   +
                        trm_RINSU_MONY ;

     ///***** 퇴직금실입금액 *****/
     ///***** 퇴직금실입금액에 채권압류금은 미 계산 되어있다. 그러므로 실입금액을 구하기 위해서는
     //       '퇴직금실입금액 - 채권압류금' 이렇게 되어야 한다. 그 이유는 채권압류금을 나중에 따로
     //       입력 받는 경우가 생기기 때문. *****/
     trm_REAL_RET_MN  := ret_plus - ret_minus;
    {printf("고용보험료 = %ld\n", trm_EMP_INS);
    printf("채권압류금 = %ld\n", trm_CREDIT_ATTMONY);
    printf("실입금금액 = %ld\n", trm_REAL_RET_MN + trm_CREDIT_ATTMONY);}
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
     RetTax_R: Double;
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
     //trm_RPT_ACCU_YR  := wk_acyear9;
     //trm_RPT_ACCU_MON := s_amonth;

     ///********** 세금계산 **********/
     ///* 퇴직급여 */  퇴직금 + 명예퇴직 수당 + 퇴직수당 => 퇴직금만 처ㄹㅣ
//     tax_com1 := trm_RET_MONY  + trm_HRET_ALW  + trm_RET_ALW ;
     tax_com1 := trm_RET_MONY;


     ///* 퇴직소득공제 */

     RetTax_R := fn_get_pynmmt_f('R0', '0');
     nTemp1 := 0;
     nTemp1 := tax_com1 * RetTax_R;
     trm_RET_INCM_D  := DDRound(nTemp1);

     // 근속년수별공제 (근속년수)
     trm_RET_INCM_D := trm_RET_INCM_D;


     S := Round(s_amonth / 12);
     M := Round(s_amonth / 12);

     if ( M > 0 ) then
         S := S +1;

     trm_RPT_ACCU_YR  := trm_ACCU_YR;
     trm_RPT_ACCU_MON := trm_ACCU_MON;
     S := trm_ACCU_YR;
     if (Trim(trm_MID_RET_DT) <> '') and (Trim(trm_MID_RET_DT_B) = '') then
     begin
        if (trm_ACCU_RET_M1_MON mod 12) > 0 then
          S := trm_ACCU_YR + 1;
     end
     else if (Trim(trm_MID_RET_DT) <> '') and (Trim(trm_MID_RET_DT_B) <> '') then
         S := YearsBetween(StrToDate2(trm_MID_RET_DT_B), IncDay(StrToDate2(trm_MID_RET_DT),1));

     ///* 근속년수별 퇴직수당공제 -> 근속년수별 공제 */
     if ( S < 5 ) then
         trm_RET_INCM_D  := trm_RET_INCM_D  + (300000 * S)
     else if ( (S >=  5) and (S < 10) ) then
         trm_RET_INCM_D  := trm_RET_INCM_D  + ( 1500000 + ( 500000 * (S -  5)))
     else if ( (S >= 10) and (S < 20) ) then
         trm_RET_INCM_D  := trm_RET_INCM_D  + ( 4000000 + ( 800000 * (S - 10)))
     else if ( S >= 20 ) then
         trm_RET_INCM_D  := trm_RET_INCM_D  + (12000000 + (1200000 * (S - 20)));

     if ( trm_RET_INCM_D  > tax_com1 ) then
         trm_RET_INCM_D  := tax_com1;

     ///* 퇴직소득과세표준 */
     trm_RET_INCM_T  := tax_com1 - trm_RET_INCM_D ;

     ///* 평균과세표준 */
     nTemp1 := 0;
     nTemp1 := trm_RET_INCM_T  / S;
     trm_AVR_TAXST  := DDRound(nTemp1);
     //trm_AVR_TAXST  := Trunc(trm_RET_INCM_T  / S);

     ///* 연평균산출세액 */

     //trm_EXP_WORKAT  := Trunc(trm_AVR_TAXST  * 0.1);
     trm_EXP_WORKAT  := fn_get_taxrate(trm_AVR_TAXST);

     ///* 산출세액 */
     trm_COMPUT_TAX  := Trunc(trm_EXP_WORKAT  * S);
     //trm_COMPUT_TAX  := Trunc(trm_EXP_WORKAT  * S);
{
     ///* 세액공제 */
     trm_TAXD  := Trunc(trm_COMPUT_TAX  * 0.5);
     wk_tax   := 240000 * S;
     if ( trm_TAXD  > wk_tax ) then
         trm_TAXD  := wk_tax;

     ///* 결정세액 */

     tax_com10 := trm_COMPUT_TAX  - trm_TAXD ;
}
     trm_TAXD  := 0;
     tax_com10 := trm_COMPUT_TAX  - trm_TAXD ;
     ///* 갑근세결정세액 */
     trm_GATAX := Trunc(tax_com10 * 0.1) * 10;

     ///* 주민세결정세액 */
     trm_RES_TAX  := Trunc(tax_com10 * 0.1 * 0.1) * 10;
     trm_RES_TAX  := (trm_RES_TAX);
end;



///*----------------------------------------------------------------------------*
// *    보라매 부담금 계산                                                      *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Bora_Ret(ID,ADJMT_DT : String);
begin
    if ( trm_PA_MON_CNT  > 0 ) then
    begin
        ///* 보라매 부담 퇴직금 */
        trm_RPT_BORA_RET_MONY  := Trunc((trm_RET_MONY   * trm_PA_MON_CNT ) / trm_ACCU_MON );
        ///* 보라매 부담 명예퇴직수당 */
        trm_RPT_BORA_HRET_ALW  :=  Trunc((trm_HRET_ALW   * trm_PA_MON_CNT ) / trm_ACCU_MON );
        ///* 보라매 부담 퇴직수당 */
        trm_RPT_BORA_RET_ALW  :=  Trunc((trm_RET_ALW    * trm_PA_MON_CNT ) / trm_ACCU_MON );
    end
    else
    begin
        trm_RPT_BORA_RET_MONY  := 0;
        trm_RPT_BORA_HRET_ALW  := 0;
        trm_RPT_BORA_RET_ALW  := 0;
    end;
end;

///*----------------------------------------------------------------------------*
// *    명예퇴직 수당 계산                                                      *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Hret(ID,ADJMT_DT : String);
begin
     ///* 명예퇴직 여부 검사 */
     if ( trm_HRET_YN  <> 'Y' ) then
     begin
        trm_HRET_ALW  := 0;
        exit;
     end;

     ///* 입사일자 및 퇴직일 변수에 할당 */
     Procedure_Get_In_Ret;

     ///* 기본급여 */
     with Query3 do
     begin
          Sql.Clear;
          //Sql.Add('  SET ROWCOUNT 1 ');
          Sql.Add('  SELECT  BASIC_PY  WK_TOTPAY  /* 기본급여 */ ');
          Sql.Add('  FROM  GBRETDTT        ');
          Sql.Add('  WHERE  ID       = ' + '''' + Trim(ID) + ''' ');
          Sql.Add('    AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + ''' ');
          //Sql.Add('  SET ROWCOUNT 0 ');
          //Sql.Add('    AND  rownum   = 1');
          Open;
     end;
     ///* 주민등록번호의 생년월일을 변수에 할당 */
     WK_SNGYY := StrToIntDef(tem_SSN_YY,0)  + 1900;
     WK_SNGMM := StrToIntDef(tem_SSN_MM,0) ;
     WK_SNGDD := StrToIntDef(tem_SSN_DD,0) ;

     ///* 직급에 따른 정년 */
     if ( trm_POSRK_CD  = '03') then
         WK_ENDYY := WK_SNGYY + 65
     else if ( trm_POSRK_CD  = '31') then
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
             WK_FAVPAY := Trunc(Query3.Fields[0].AsInteger / 2);
             WK_COM11  := Trunc((120 - 60) / 2) + 60;
             WK_FAVPAY := WK_FAVPAY * WK_COM11;
             ///* 퇴직에서 정년까지의 개월수 */
             trm_RPT_HRET_RMD_MON := 120;
         end
         else
         begin
             WK_FAVPAY := Trunc(Query3.Fields[0].AsInteger / 2);
             WK_COM11  := Trunc((WK_JMONSU - 60) / 2) + 60;
             WK_FAVPAY := WK_FAVPAY * WK_COM11;
             ///* 퇴직에서 정년까지의 개월수 */
             trm_RPT_HRET_RMD_MON := WK_JMONSU;
         end;
     end
     else
     begin
         WK_FAVPAY := Trunc(Query3.Fields[0].AsInteger / 2) * WK_JMONSU;
         ///* 퇴직에서 정년까지의 개월수 */
         trm_RPT_HRET_RMD_MON := WK_JMONSU;
     end;

     WK_FAVPAY := ( WK_FAVPAY + 5 );
     ///* 명예퇴직수당 */
     trm_HRET_ALW  := WK_FAVPAY;

    {printf("명예퇴직수당               = %ld\n", trm_HRET_ALW);
    printf("퇴직에서 정년까지의 개월수 = %ld\n", trm_RPT_HRET_RMD_MON);}
end;


///*----------------------------------------------------------------------------*
// *    임상교수 외       퇴직금 계산                                           *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Calc_Ret_1(ID,ADJMT_DT : String);
const
  AVGWKDAY   = 92;
  WKDAYINMM  = 30;
var
  nTemp2 : Double;
begin
     ///* 3개월치 급여 합계 */
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(ISNULL(BASIC_PY,0)        	+ /* 기본급여     */  ');
          Sql.Add('              ISNULL(DNGR_ALW,0)        	+ /* 직책수당     */  ');
          Sql.Add('              ISNULL(TRT_ALW,0) 	        + /* 직무수당     */  ');
          Sql.Add('              ISNULL(LTERM_ALW,0)       	+ /* 출납수당     */  ');
          Sql.Add('              ISNULL(HOLI_ALW,0)  	      + /* 감사수당     */  ');
          Sql.Add('              ISNULL(NGT_ALW,0)  	      + /* 야간가산     */  ');
          Sql.Add('              ISNULL(NNGT_ALW,0)  	      + /* 보건수당     */  ');
          Sql.Add('              ISNULL(COO_TRT_ALW,0)      + /* 대우수당     */  ');
          Sql.Add('              ISNULL(TECH_ALW,0) 	      + /* 기술수당     */  ');
          Sql.Add('              ISNULL(LVSPRT_ALW,0)      	+ /* 장기근속수당 */  ');
          Sql.Add('              ISNULL(DWOO_ALW,0) 	      + /* 별정수당     */  ');
          Sql.Add('              ISNULL(AUDT_ALW,0) 	      - /* 위험수당     */  ');
          Sql.Add('              ABS(ISNULL(OTH_D_MN2,0)) 	+ /* 진료수당     */  ');
          Sql.Add('              ISNULL(MEAL_SPRT_M,0)     	+ /* 진료연구   */    ');
          Sql.Add('              ISNULL(TRAF_SPRT_M,0)     	+ /* 지정진료수당 */  ');
          Sql.Add('              ISNULL(PRTRT_ALW,0) 	      + /* 급식보조비   */  ');
          //Sql.Add('              ISNULL(PROF_RSRCH,0) 	+ /* 급식보조비   */  ');
          Sql.Add('              ISNULL(OT_ALW,0) 		      + /* 시간외수당               */  ');
          Sql.Add('              ISNULL(DUTY_ALW,0) 	      + /* 직제수당                 */  ');
          Sql.Add('              ISNULL(OTH2_ALW,0) 	      + /* 교통보조비               */  ');
          Sql.Add('              ISNULL(OTH5_ALW,0) 	      + /* 장애인진료수당           */  ');
          Sql.Add('              ISNULL(BNS_ALW,0) 	        + /* 상여수당                 */  ');
          Sql.Add('              ISNULL(FAMLY_ALW,0) 	      + /* 가족수당                 */  ');
          Sql.Add('              ISNULL(SDAY_ALW,0) 	      + /* 장애인의날행사지원수당   */  ');
          Sql.Add('              ISNULL(RSRCH_ALW,0) 	      + /* 교통보조비               */  ');
          Sql.Add('              ISNULL(NT_TEACH_S,0)      	+ /* 가계보조수당             */  ');
          Sql.Add('              ISNULL(LDR_ALW,0) )  WK_EVGPAY    /* 야간근무수당 */ ');
          Sql.Add('   FROM  GBRETDTT                ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''        ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          //Sql.Add('   GROUP BY ID                   ');
          Open;
     end;
     ///* 상여 합계 */ - 명절휴가비와 여름휴가비는 포함하지 않음. (상여와 연차수당만 포함)
     with Query4 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(ISNULL(BNS,0)           + /* 상여금     */  ');
          Sql.Add('              ISNULL(NOREST_ALW,0)    + /* 연월차수당 */  ');
          Sql.Add('              ISNULL(SPC_BNS,0)       + /* 특별상여금 */  ');
          Sql.Add('              ISNULL(PTRAIN_MN,0)     + /* 체력단련비 */  ');
          Sql.Add('              ISNULL(ATT_ALW,0)       + /* 정근수당   */  ');
          Sql.Add('              ISNULL(NPEN_DCSN,0)     + /* 대민지원   */  ');
          Sql.Add('              ISNULL(OTH1_ALW,0)        /* 대민지원   */  ');
          Sql.Add('                              ) WK_COMP                   ');
//          Sql.Add('              ISNULL(TVAC_BON,0)) WK_COMP    /* 명절휴가비 */ ');
          Sql.Add('   FROM  GBRETDTT                ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''        ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''   ');
          //Sql.Add('   GROUP BY ID                   ');
          Open;
     end;
     //((3개월급여 + 상여 ) / 4 ) / 3 == > 평균액
     WK_EVGPAY := Trunc(Query4.Fields[0].AsInteger / 4 ); // 상여평균액
//     WK_EVGPAY := (WK_EVGPAY / 3);   //급여 평균,,
     WK_EVGPAY := Trunc((Query3.Fields[0].AsInteger + WK_EVGPAY) / 3);

     ///* 평균임금 */
     trm_AVR_SALARY  := Trunc(WK_EVGPAY * 0.1) * 10;

     trm_RET_MONY    := trm_AVR_SALARY;

     //급여총액
     trm_TSUDANG_ALW := Query3.Fields[0].AsInteger;
     //상여총액
     trm_TBNS_ALW  :=   Query4.Fields[0].AsInteger;

     //trm_ACCU_RET_M1_YR    := '단수년수';
     //trm_ACCU_RET_M1_MON   := '단수월수';
     //trm_ACCU_RET_M2_YR    := '누진년수';
     //trm_ACCU_RET_M2_MON   := '누진월수';
     //trm_ACCU_RET_M3_YR    := '근속년수';
     //trm_ACCU_RET_M3_MON   := '근속월수';

     //누진년수...
     WOK_YEAR :=  trm_ACCU_RET_M2_YR;



{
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


     //누진퇴직금 = (평균임금 * 퇴직금요율 )
     nTemp1 := 0;
     nTemp1 := (trm_AVR_SALARY * trw_RET_LAW );
     trm_N_RET_ALW :=  Round(nTemp1);
     //trm_N_RET_ALW :=  DDRound(nTemp1);
     //단수퇴직금 = (평균임금 * 단수월수 ) / 12

     trm_RPT_BORA_RET_MONY :=  trm_N_RET_ALW;

     nTemp1 := 0;
     nTemp1 := (trm_AVR_SALARY * trm_ACCU_RET_M1_MON) / 12;
     trm_D_RET_ALW :=  Round(nTemp1);

     trm_RPT_BORA_RET_ALW :=  trm_D_RET_ALW;

     //퇴직금적용율
     trm_RETMN_APP  := trw_RET_LAW ;


     WK_COM1 := 0;
     //누진 월수
     nTemp1 := 0;
     nTemp1 := trm_ACCU_RET_M2_MON mod 12;
     nTemp1 := (trm_AVR_SALARY * nTemp1) / 12 ;
     nTemp1 := nTemp1 * trw_DIFF_LAW2;
     WK_COM1 := Round(nTemp1);
     ///* 잔여개월금*/
     trm_RPT_MON_MONY  := (WK_COM1);

     trm_NU_JAN_REL := trw_DIFF_LAW2;


     ///* 퇴직금 */
     trm_RET_MONY :=  trm_N_RET_ALW + trm_D_RET_ALW;
     trm_RET_MONY      := trm_RET_MONY + trm_RPT_MON_MONY ;



     ///***** 퇴직수당 = (평균임금 * 누진년수 * 지급율) * 10% *****/
     ///* 시간제는 퇴직수당을 계산하지 않음 */
     if ( trm_JOBTYPE1_CD  = '4' ) then
         trm_RET_ALW  := 0
     else
     begin
         WOK_ACYEAR := Trunc((trm_ACCU_MON) / 12);
         WOK_ACYEAR_TMP := Trunc((trm_ACCU_MON) / 12 * 100);
         nTemp1 := 0;
         nTemp1 := (trm_AVR_SALARY  * WOK_ACYEAR_TMP) / 100;
         trm_RET_ALW  := Round(nTemp1);

         nTemp1 := 0;
         if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 ) then
         begin
             nTemp1 := 0;
             nTemp1 := (trm_RET_ALW  * 0.1);
             //nTemp1 := (trm_RET_ALW  * 10) / 100;
             //trm_RET_ALW   := Trunc((trm_RET_ALW  * 10) / 100);
             trm_RPT_RET_ALW_APP  := 10;
         end
         else if ( WOK_ACYEAR >=  5) and (WOK_ACYEAR <  10 ) then
         begin
             //trm_RET_ALW    := Trunc((trm_RET_ALW  * 35) / 100);
             nTemp1 := 0;
             nTemp1    := (trm_RET_ALW  * 0.35);
             //nTemp1    := (trm_RET_ALW  * 35) / 100;
             trm_RPT_RET_ALW_APP  := 35;
         end
         else if ( WOK_ACYEAR >=  10) and (WOK_ACYEAR < 15 ) then
         begin
             //trm_RET_ALW   := Trunc((trm_RET_ALW  * 45) / 100);
             nTemp1 := 0;
             nTemp1   := (trm_RET_ALW  * 0.45);
             //nTemp1   := (trm_RET_ALW  * 45) / 100;
             trm_RPT_RET_ALW_APP  := 45;
         end
         else if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 ) then
         begin
             //trm_RET_ALW    := Trunc((trm_RET_ALW  * 50) / 100);
             nTemp1 := 0;
             nTemp1    := (trm_RET_ALW  * 0.5);
             //nTemp1    := (trm_RET_ALW  * 50) / 100;
             trm_RPT_RET_ALW_APP  := 50;
         end
         else if ( WOK_ACYEAR >= 20 ) then
         begin
             //trm_RET_ALW   := Trunc((trm_RET_ALW  * 60) / 100);
             nTemp1 := 0;
             nTemp1   := (trm_RET_ALW  * 0.6);
             //nTemp1   := (trm_RET_ALW  * 60) / 100;
             trm_RPT_RET_ALW_APP  := 60;
         end;
         trm_RET_ALW := Round(nTemp1);


         if Copy(ADJMT_DT,1,4) <= '2005' then
              nTemp2 := 0.9
         else
              nTemp2 := 1;

         nTemp1 := 0;
         nTemp1 := trm_RET_ALW  * nTemp2;
         trm_RET_ALW  := Trunc(nTemp1);

         //trm_RET_ALW  := cut_10( trm_RET_ALW  + 5 );

     end;
     //중간정산은 퇴직수당이 없음 20050408 확인 필 했음...
     trm_RET_ALW := 0;

     trm_REAL_RET_MN :=  trm_RET_ALW + trm_RET_MONY;
     ///* 감액계산(퇴직금 - 감액) */
     procedure_Calc_Minus_Ret;
}
end;

//2020.01.13 퇴직금 계산로직변경 -start
Procedure Procedure_Calc_Ret_1_N(ID,ADJMT_DT : String);
const
  AVGWKDAY   = 92;
  WKDAYINMM  = 30;
var
  nTemp2 : Double;
begin
     with Query3 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(ISNULL(BASIC_PY,0)        	+ /* 기본급여                 */  ');
          Sql.Add('              ISNULL(DUTY_ALW,0) 	      + /* 직제수당                 */  ');
          Sql.Add('              ISNULL(OTH5_ALW,0) 	      + /* 장애인진료수당           */  ');
          Sql.Add('              ISNULL(OT_ALW,0) 		      + /* 시간외수당               */  ');
          Sql.Add('              ISNULL(HOLI_ALW,0)  	      + /* 휴일수당                 */  ');
          Sql.Add('              ISNULL(FAMLY_ALW,0) 	      + /* 가족수당                 */  ');
          Sql.Add('              ISNULL(MNTR_ALW,0) 	        /* 출납수당                 */  ');  // 2021.07.21 출납수당..김은성샘 요청...급여성(상여 아님)으로 추가해달라....
          Sql.Add('               )  WK_EVGPAY                                                ');
          Sql.Add('   FROM  GBRETDTT                                                          ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''                             ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''                       ');
          //Sql.Add('   GROUP BY ID                   ');
          Open;
     end;

     ///* 상여 합계 */ -
     with Query4 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  SUM(ISNULL(BNS,0)           +               ');
         // Sql.Add('              ISNULL(STVAC_BON ,0)    +               ');
          Sql.Add('              ISNULL(SPC_BNS,0)       +               ');
          Sql.Add('              ISNULL(NPEN_DCSN,0)     +               ');
          Sql.Add('              ISNULL(TVAC_BON,0)      +               ');
          Sql.Add('              ISNULL(INCENTIVE,0)                     ');
          //Sql.Add('              ISNULL(SELF_DEVELOP,0)                  ');
          Sql.Add('                         ) WK_COMP                    ');
          Sql.Add('   FROM  GBRETDTT                                     ');
          Sql.Add('   WHERE  ID       = ' + '''' + Trim(ID) + '''        ');
          Sql.Add('     AND  ADJMT_DT = ' + '''' + Trim(ADJMT_DT) + '''  ');
          Open;
     end;
     //(해당 급여액 /12 )
     WK_EVGPAY := Trunc((Query4.Fields[0].AsInteger + Query3.Fields[0].AsInteger) / 12);

     ///* 평균임금 */
     trm_AVR_SALARY  := Trunc(WK_EVGPAY * 0.1) * 10;

     trm_RET_MONY    := trm_AVR_SALARY;

     //급여총액
     trm_TSUDANG_ALW := Query3.Fields[0].AsInteger;
     //상여총액
     trm_TBNS_ALW  :=   Query4.Fields[0].AsInteger;


     //누진년수...
     WOK_YEAR :=  trm_ACCU_RET_M2_YR;
end;
//2020.01.13 퇴직금 계산로직변경 -end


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
          //Sql.Add('               JOB_ALW     + /* 직무수당                   */  ');
          //Sql.Add('              MNTR_ALW     + /* 출납수당     */  ');
          //Sql.Add('              AUDT_ALW     + /* 감사수당     */  ');
          //Sql.Add('              NNGT_ALW     + /* 통야수당     */  ');
          //Sql.Add('              COO_trm_ALW  + /* 야간가산     */  ');
          //Sql.Add('              OTH2_ALW     + /* 보건수당     */  ');
          //Sql.Add('              DWOO_ALW     + /* 대우수당     */  ');
          Sql.Add('               TECH_ALW    + /* 기술수당                   */  ');
          Sql.Add('               LTERM_ALW   + /* 장기근속수당               */  ');
          Sql.Add('               SPEC_ALW    + /* 별정수당                   */  ');
          Sql.Add('               DNGR_ALW    + /* 위험수당                   */  ');
          Sql.Add('               TRAF_SPRT_M + /* 교통보조비                 */  ');
          Sql.Add('               trm_ALW     + /* 진료수당                   */  ');
          Sql.Add('               PRtrm_ALW   + /* 지정진료수당               */  ');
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
          //Sql.Add('              OTH1_ALW     + /* 대민지원   */  ');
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
     trm_AVR_SALARY  := Trunc(WK_EVGPAY);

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
     if ( trm_YEAR_YN  = 'Y' ) then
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

     WOK2_ETIPAY := Trunc(trm_AVR_SALARY  * WOK_TERM / 365);

     WOK2_ETIPAY := WOK2_ETIPAY + WK_COM1;
     WOK2_ETIPAY :=  ( WOK2_ETIPAY + 5 );

     WOK_ACYEAR     := Round(trm_ACCU_MON / 12);
     WOK_ACYEAR_TMP := Round(trm_ACCU_MON / 12) * 100;
     WOK2_TJSUDN    := Round(Trunc(trm_AVR_SALARY  * WOK_ACYEAR_TMP) / 100);

     if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 )  then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 10) / 100);
         trm_RPT_RET_ALW_APP  := 10;
     end
     else if ( WOK_ACYEAR >=  5) and (WOK_ACYEAR <  10 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 35) / 100);
         trm_RPT_RET_ALW_APP  := 35;
     end
     else if ( WOK_ACYEAR >=  10) and (WOK_ACYEAR < 15 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 45) / 100);
         trm_RPT_RET_ALW_APP  := 45;
     end
     else if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 50) / 100);
         trm_RPT_RET_ALW_APP  := 50;
     end
     else if ( WOK_ACYEAR >= 20 ) then
     begin
         WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 60) / 100);
         trm_RPT_RET_ALW_APP  := 60;
     end;

     WOK2_TJSUDN := Trunc(WOK2_TJSUDN * 0.1);
     WOK2_TJSUDN := CUT_10( WOK2_TJSUDN + 5 );

     ///* 근무일수 */
     trm_RPT_96_TERM := WOK_TERM;

     ///* 1995-12-31 이전 금액과 1996-01-01이후 금액과의 합계 */
     trm_RET_ALW    := WOK1_TJSUDN + WOK2_TJSUDN;
     trm_RET_MONY   := WOK1_ETIPAY + WOK2_ETIPAY;
     trm_RETMN_APP  := WOK1_CTRATE + WOK2_CTRATE;

     ///* 감액계산(퇴직금 - 감액) */
     Procedure_Calc_Minus_Ret;

     {printf("임상교수 95이전 입사자 누적년수     = %d\n",trm_ACCU_YR);
     printf("임상교수 95이전 입사자 누적월수     = %d\n",trm_ACCU_MON);
     printf("임상교수 95이전 입사자 근무일수     = %d\n",trm_RPT_96_TERM);
     printf("임상교수 95이전 입사자 적용율       = %2.1f\n",trm_RETMN_APP);
     printf("임상교수 95이전 입사자 퇴직수당요율 = %d\n",trm_RPT_RET_ALW_APP);
     printf("임상교수 95이전 입사자 평균임금     = %ld\n",trm_AVR_SALARY);
     printf("임상교수 95이전 입사자 퇴직수당     = %ld\n",trm_RET_ALW);
     printf("임상교수 95이전 입사자 잔여개월금   = %ld\n",trm_RPT_MON_MONY);
     printf("임상교수 95이전 입사자 95이전퇴직금 = %ld\n",WOK1_ETIPAY);
     printf("임상교수 95이전 입사자 96이후퇴직금 = %ld\n",WOK2_ETIPAY);
     printf("임상교수 95이전 입사자 감액금액     = %ld\n",trm_RPT_MINUS_MONY);
     printf("임상교수 95이전 입사자 퇴직금       = %ld\n",trm_RET_MONY); }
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
          //Sql.Add('              JOB_ALW     + /* 직무수당                   */ ');
          //Sql.Add('              MNTR_ALW     + /* 출납수당     */  ');
          //Sql.Add('              AUDT_ALW     + /* 감사수당     */  ');
          //Sql.Add('              NNGT_ALW     + /* 통야수당     */  ');
          //Sql.Add('              COO_trm_ALW  + /* 야간가산     */  ');
          //Sql.Add('              OTH2_ALW     + /* 보건수당     */  ');
          //Sql.Add('              DWOO_ALW     + /* 대우수당     */  ');
          Sql.Add('              TECH_ALW    + /* 기술수당                   */ ');
          Sql.Add('              LTERM_ALW   + /* 장기근속수당               */ ');
          Sql.Add('              SPEC_ALW    + /* 별정수당                   */ ');
          Sql.Add('              DNGR_ALW    + /* 위험수당                   */ ');
          Sql.Add('              TRAF_SPRT_M + /* 교통보조비                 */ ');
          Sql.Add('              trm_ALW     + /* 진료수당                   */ ');
          Sql.Add('              PRtrm_ALW   + /* 지정진료수당               */ ');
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
          //Sql.Add('              OTH1_ALW     + /* 대민지원   */  ');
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
     trm_AVR_SALARY  := Trunc(WK_EVGPAY);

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
     if ( trm_YEAR_YN  = 'Y' ) then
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

    WOK1_ETIPAY := Trunc(trm_AVR_SALARY  * trw_RET_LAW) ;

    if ( WOK_MON > 0 ) then
        WK_COM1 := Trunc(trm_AVR_SALARY  * WOK_MON / 12.0 * trw_DIFF_LAW2)
    else
        WK_COM1 := 0;

    WOK1_ETIPAY := WOK1_ETIPAY + WK_COM1;
    WOK1_ETIPAY := Cut_10( WOK1_ETIPAY + 5 );

    //* 잔여개월분 금액 */
    trm_RPT_MON_MONY  := Cut_10( WK_COM1 + 5 );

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
          //Sql.Add('               JOB_ALW     + /* 직무수당     */  ');
          //Sql.Add('              MNTR_ALW     + /* 출납수당     */  ');
          //Sql.Add('              AUDT_ALW     + /* 감사수당     */  ');
          //Sql.Add('              NNGT_ALW     + /* 통야수당     */  ');
          //Sql.Add('              COO_trm_ALW  + /* 야간가산     */  ');
          //Sql.Add('              OTH2_ALW     + /* 보건수당     */  ');
          //Sql.Add('              DWOO_ALW     + /* 대우수당     */  ');
          Sql.Add('               TECH_ALW    + /* 기술수당     */  ');
          Sql.Add('               LTERM_ALW   + /* 장기근속수당 */  ');
          Sql.Add('               SPEC_ALW    + /* 별정수당     */  ');
          Sql.Add('               DNGR_ALW    + /* 위험수당     */  ');
          Sql.Add('               TRAF_SPRT_M + /* 교통보조비   */  ');
          Sql.Add('               trm_ALW     + /* 진료수당     */  ');
          Sql.Add('               PRtrm_ALW   + /* 지정진료수당 */  ');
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
          //Sql.Add('              OTH1_ALW     + /* 대민지원   */  ');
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
     trm_AVR_SALARY  := Trunc(WK_EVGPAY);
    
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
    if ( trm_YEAR_YN  = 'Y') then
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

    WOK2_ETIPAY := Trunc(trm_AVR_SALARY  * WOK_TERM / 365);

    WOK2_ETIPAY := ( WOK2_ETIPAY + 5 );

    WOK_ACYEAR     := Round(trm_ACCU_MON / 12);
    WOK_ACYEAR_TMP := Round(trm_ACCU_MON / 12) * 100;
    WOK2_TJSUDN    := Round(Trunc(trm_AVR_SALARY  * WOK_ACYEAR_TMP) / 100);

    if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 10) / 100);
        trm_RPT_RET_ALW_APP  := 10;
    end
    else if ( WOK_ACYEAR >=  5) and (WOK_ACYEAR <  10 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 35) / 100);
        trm_RPT_RET_ALW_APP  := 35;
    end
    else if ( WOK_ACYEAR >=  10) and (WOK_ACYEAR < 15 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 45) / 100);
        trm_RPT_RET_ALW_APP  := 45;
    end
    else if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 )  then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 50) / 100);
        trm_RPT_RET_ALW_APP  := 50;
    end
    else if ( WOK_ACYEAR >= 20 ) then
    begin
        WOK2_TJSUDN         := Trunc((WOK2_TJSUDN * 60) / 100);
        trm_RPT_RET_ALW_APP  := 60;
    end;
    
    WOK2_TJSUDN := Trunc(WOK2_TJSUDN * 0.1);
    WOK2_TJSUDN :=  Cut_10( WOK2_TJSUDN + 5 );

    ///* 근무일수 */
    trm_RPT_96_TERM := WOK_TERM;

    ///* 퇴직수당, 퇴직금 */
    trm_RET_ALW    := WOK1_TJSUDN + WOK2_TJSUDN;
    trm_RET_MONY   := WOK1_ETIPAY + WOK2_ETIPAY;

    ///* 감액계산(퇴직금 - 감액) */
    Procedure_Calc_Minus_Ret;

    {beginprintf("임상교수 96이후 입사자 누적년수     = %d\n",trm_ACCU_YR);
    printf("임상교수 96이후 입사자 누적월수     = %d\n",trm_ACCU_MON);
    printf("임상교수 96이후 입사자 근무일수     = %d\n",trm_RPT_96_TERM);
    printf("임상교수 96이후 입사자 퇴직수당요율 = %d\n",trm_RPT_RET_ALW_APP);
    printf("임상교수 96이후 입사자 평균임금     = %ld\n",trm_AVR_SALARY);
    printf("임상교수 96이후 입사자 퇴직수당     = %ld\n",trm_RET_ALW);
    printf("임상교수 96이후 입사자 감액금액     = %ld\n",trm_RPT_MINUS_MONY);
    printf("임상교수 96이후 입사자 퇴직금       = %ld\n",trm_RET_MONY); }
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
    if ( trm_DB_MON_CNT > 0 ) then
    begin
        ///* 감액금액 */
        trm_RPT_MINUS_MONY  := Cut_10( Trunc(trm_RET_MONY  * trm_DB_MON_CNT  / trm_ACCU_MON / 2) + 5 );
        ///* 퇴직금 - 감액 */
        trm_RET_MONY        := trm_RET_MONY  - trm_RPT_MINUS_MONY ;
    end
    else
        ///* 감액금액 */
        trm_RPT_MINUS_MONY  := 0;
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
    trm_ACCU_YR := WOK_YEAR;

    if ( WK_ENTMM < WK_RTMMM ) then
    begin
        WOK_MON := WK_RTMMM - WK_ENTMM + 1;
        trm_ACCU_YR := trm_ACCU_YR + 1;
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
    
    trm_ACCU_MON := (WOK_YEAR * 12) + WOK_MON;
    
    if ( WK_ENTMM = WK_RTMMM ) then trm_ACCU_YR := trm_ACCU_YR + 1;
end;


///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/
Procedure Procedure_Get_In_Ret;
begin
      ///* 입사일자 */
     if ( Trim(trm_MID_RET_DT ) > '' ) then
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
          WK_ENTYMD := StrToIntDef(trm_IN_HOSPI_DT,0);
          WK_ENTYM  := StrToIntDef(tem_IN_HOSPI_YM,0);
          WK_ENTYY  := StrToIntDef(tem_IN_HOSPI_YY,0);
          WK_ENTMM  := StrToIntDef(tem_IN_HOSPI_MM,0);
          WK_ENTDD  := StrToIntDef(tem_IN_HOSPI_DD,0);
     end;

     ///* 퇴직일자 */
     WK_RTMYMD := StrToIntDef(trm_MID_RET_DT,0);
     WK_RTMYM  := StrToIntDef(tem_MID_RET_YM,0);
     WK_RTMYY  := StrToIntDef(tem_MID_RET_YY,0);
     WK_RTMMM  := StrToIntDef(tem_MID_RET_MM,0);
     WK_RTMDD  := StrToIntDef(tem_MID_RET_DD,0);
end;



function  fn_get_taxrate( amt:Integer):Integer;
var
  i_return : Integer;
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;

    i_return := 0;
    i_NTMP1 := 0 ;

    /// 과세 표준이 - 금액일 경우 처리 확인... 현재는 0로 하는데...- 계산도 한다고 하는데...
    /// 확인 작업이 필요하다..20041027
    i_NTMP1         := amt ;

    tax_YR_FMONY        := 0     ;     //* 연간보수총액       */
    tax_YR_TMONY        := 0     ;     //* 연간보수총액(TO)   */
    tax_TAX_RATE        := 0     ;     //* 급여세율           */
    tax_TAX_NUJIN       := 0     ;     //* 누진세액           */

      //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    With wADOQuery do
    begin
        try
            Sql.Clear;
            sSql := 'select    YR_FMONY,            '+
                   '           YR_TMONY,            '+
                   '           TAX_RATE ,           '+
                   '           TAX_NUJIN            '+
                   '    from   GBTAXRAT             '+
                   '   where   YR_FMONY <= ' + IntToStr(i_NTMP1) + ' ' +
                   '     and   YR_TMONY >= ' + IntToStr(i_NTMP1) + ' ';

            Sql.Add(sSql);
            Open;

            tax_YR_FMONY := Fields[0].AsInteger;
            tax_YR_TMONY := Fields[1].AsInteger;
            tax_TAX_RATE := Fields[2].AsInteger;
            tax_TAX_NUJIN := Fields[3].AsInteger;

            if IsEmpty then
            begin
                wADOQuery.Destroy;
            end;
        except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               //ShowMessage('급여세율테이블 읽기 오류' +#13#10+ '[' + E.Message + ']');
               //Exit;
            end;
        end;
    end;
    nTemp1 := 0;
    if tax_TAX_RATE <> 0 then
    nTemp1 := i_NTMP1 * (tax_TAX_RATE / 100);
    if tax_TAX_NUJIN <> 0 then
    nTemp1 := nTemp1 - tax_TAX_NUJIN;
    Result := Round(nTemp1);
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
    WP_D_RET_AMT  := 0;
    WP_N_RET_AMT  := 0;
                                                                           
                                                                           
    //***** 퇴직 내역 Table *****/                                          
    trm_ID           := ''  ;    //* 개인번호                            */
    trm_ADJMT_DT     := ''  ;    //* 작업일자                            */
    trm_MID_RET_DT   := ''  ;    //* 중간퇴직일자                        */
    trm_MID_RET_DT_B := ''  ;    //* 이전중간퇴직일자                    */
    trm_JOBTYPE_CD   := ''  ;    //* 직종코드                            */
    trm_NM           := ''  ;    //* 성명                                */
    trm_SSN          := ''  ;    //* 주민등록번호                        */
    trm_JOBTYPE1_CD  := ''  ;    //* 직종구분                            */
    trm_POSRK_CD     := ''  ;    //* 직급코드                            */
    trm_COST_UNT_CD  := ''  ;    //* 책임회계단위코드                    */
    trm_CU_DUTY_CD   := ''  ;    //* 현재직책코드                        */
    trm_PYSTEP       := ''  ;    //* 호봉                                */
    trm_IN_HOSPI_DT  := ''  ;    //* 입사일자                            */
    trm_TELEPHONE    := ''  ;    //* 연락처                              */
    trm_ADDR         := ''  ;    //* 주소                                */
    trm_RET_RSN      := ''  ;    //* 퇴직사유                            */

    trm_D_RET_ALW     := 0;   //단수퇴직금
    trm_N_RET_ALW     := 0;   //누진퇴직금

    trm_T_WK_DAYS          := 0  ;    //* 총근무일수                          */
    trm_RET_ALW            := 0  ;    //* 퇴직수당                            */
    trm_RET_INCM_D         := 0  ;    //* 퇴직소득공제                        */
    trm_RET_INCM_T         := 0  ;    //* 퇴직소득과세표준                    */
    trm_AVR_TAXST          := 0  ;    //* 평균과세표준                        */
    trm_EXP_WORKAT         := 0  ;    //* 연평균산출세액                      */
    trm_COMPUT_TAX         := 0  ;    //* 산출세액                            */
    trm_TAXD               := 0  ;    //* 세액공제                            */
    trm_GATAX              := 0  ;    //* 갑근세                              */
    trm_RES_TAX            := 0  ;    //* 주민세                              */
    trm_DB_MON_CNT         := 0  ;    //* 감액월수                            */
    trm_PA_MON_CNT         := 0  ;    //* 파견월수                            */
    trm_ACCU_MON           := 0  ;    //* 누적월수                            */
    trm_ACCU_YR            := 0  ;    //* 누적년수                            */
    trm_RETMN_APP          := 0;    //* 퇴직금적용율                        */
    trm_YEAR_YN      := ''  ;    //* 잔여개월을 1년으로                  */
    trm_HRET_YN      := ''  ;    //* 명예퇴직여부                        */
    trm_HRET_ALW           := 0  ;    //* 명예퇴직수당                        */
    trm_RINSU_MONY         := 0  ;    //* 단체퇴직보험금                      */
    trm_YMVAC              := 0  ;    //* 년월차                              */
    trm_AVR_SALARY         := 0  ;    //* 평균임금                            */
    trm_RET_MONY           := 0  ;    //* 퇴직금                              */
    trm_B_OTH_PY           := 0  ;    //* 상여금별도지급                      */
    trm_HOLI_PY            := 0  ;    //* 휴일별도지급                        */
    trm_OT_PY              := 0  ;    //* 시간외별도지급                      */
    trm_NGT_PY             := 0  ;    //* 야간별도지급                        */
    trm_NPEN_BON           := 0  ;    //* 퇴직전환금본인부담                  */
    trm_NPEN_PA            := 0  ;    //* 퇴직전환금파견지부담                */
    trm_MEAL_SPRT_RET      := 0  ;    //* 급식비 환입                         */
    trm_TRAF_SPRT_RET      := 0  ;    //* 교통비 환입                         */
    trm_NOREST_RET         := 0  ;    //* 월차수당 환입                       */
    trm_CAREINS_MN         := 0  ;    //* 의료보험료                          */
    trm_PY_RET             := 0  ;    //* 급여 환입                           */
    trm_TAX_RET            := 0  ;    //* 세액공제(환입)                      */
    trm_CREDIT_ATTMONY     := 0  ;    //* 채권압류금                          */
    trm_EMP_INS            := 0  ;    //* 고용보험료                          */
    trm_NORMAL_SAL         := 0  ;    //* 통상임금                            */
    trm_REAL_RET_MN        := 0  ;    //* 퇴직금실입금액                      */
    trm_RPT_ACCU_MON       := 0  ;    //* 원천징수용 누적월수                 */
    trm_RPT_ACCU_YR        := 0  ;    //* 원천징수용 누적년수                 */
    trm_RPT_MON_MONY       := 0  ;    //* 잔여개월분 금액                     */
    trm_RPT_MINUS_MONY     := 0  ;    //* 감액금액                            */
    trm_RPT_96_TERM        := 0  ;    //* 임상교수직 96년이후 근무일수        */
    trm_RPT_HRET_RMD_MON   := 0  ;    //* 명예퇴직시 정년까지의 월수          */
    trm_RPT_RET_ALW_APP    := 0  ;    //* 퇴직수당 적용율                     */
    trm_RPT_BORA_RET_MONY  := 0  ;    //* 보라매부담 퇴직금                   */
    trm_RPT_BORA_RET_ALW   := 0  ;    //* 보라매부담 퇴직수당                 */
    trm_RPT_BORA_HRET_ALW  := 0  ;    //* 보라매부담 명예퇴직수당             */

    trm_ACCU_RET_M1_YR       :=  0;
    trm_ACCU_RET_M1_MON      :=  0;
    trm_ACCU_RET_M2_YR       :=  0;
    trm_ACCU_RET_M2_MON      :=  0;
    trm_ACCU_RET_M3_YR       :=  0;
    trm_ACCU_RET_M3_MON      :=  0;

    trm_RET_REL2              :=  0;
    trm_RET_REL               :=  0;
    trm_NU_REL                :=  0;
    trm_NU_JAN_REL            :=  0;
    trm_TBNS_ALW              :=  0;
    trm_TSUDANG_ALW           :=  0;


                           
    //***** 퇴직요율 Table *****/
    trw_SERV_YR        := 0      ;    //* 근속년수                            */
    trw_DIFF_LAW       := 0    ;    //* 요율차이                            */
    trw_RET_LAW        := 0    ;    //* 퇴직금요율                          */
    trw_SERV_YR2       := 0      ;    //* 근속년수   Next                     */
    trw_DIFF_LAW2      := 0    ;    //* 요율차이   Next                     */
    trw_RET_LAW2       := 0    ;    //* 퇴직금요율 Next                     */
end;

end.



