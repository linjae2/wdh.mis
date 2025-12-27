(*///*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 퇴직                                                 |
|   3. PROGRAM    명  : 개인별 예상 퇴직금                                   |
|   4. PROGRAM    ID  : gbr_p_04.pc                                          |
|   5. 작   성    일  : 1999.11.07              작 성 자 : 김대현            |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbr_p_01.def                              |
*****************************************************************************/*)
unit gbr_p_04;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;

var
     m_Memo_Box          : TMemo;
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
     tem_RET_M_NY        : String;    ///*  주민등록번호 - 일               */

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

     arrAlw2 : array[0..3] of LongInt = (0,0,0,0);
     arrAlw  : array[0..3] of LongInt = (0,0,0,0);
     PAY_DAT,ID,WOEK_ID,M_HYN : string;
     DD : array[0..12] of integer
         = (0,31,28,31,30,31,30,31,31,30,31,30,31);
     RESULTLIST : TStringList;

     Function gbr_calc04_proc( I_PAY_DATE  : String ;  {일자}
                               I_ID        : String ;  {id}
                               I_WORK_ID   : String ;  {수정자}
                               I_HYN       : String ; {명예퇴직여부}
                               I_Memo      : TMemo  ;
                               I_StringList : TStringList) : Boolean; {명예퇴직여부}
     Procedure Get_In_Ret();
     Procedure Calc_Avg_Salary();
     Procedure Get_ACC();
     Procedure Calc_Ret_3();
     Procedure Get_Days();
     Procedure Calc_Ret_2_1();
     Procedure Calc_Ret_2_2();
     Procedure Calc_Ret_1();
     Procedure Calc_Hret();
     Procedure Calc_Tax();
     Procedure Get_Work_Days_1();
     Procedure Get_Work_Days_2();
     Procedure clear_all_variables();

implementation

uses GBDMT, mutils, GBRETLWT, GBMOSALT;


Function gbr_calc04_proc( I_PAY_DATE  : String ;  {일자}
                          I_ID        : String ;  {id}
                          I_WORK_ID   : String ;  {수정자}
                          I_HYN       : String ;
                          I_Memo      : TMemo  ;
                          I_StringList : TStringList) : Boolean; {명예퇴직여부}
var  M_Month : String;
     Result_String : String;
     Result_Value : Boolean;
begin
     PAY_DAT := I_PAY_DATE; ID := I_ID;WOEK_ID := I_WORK_ID;M_HYN := I_HYN;
     RESULTLIST := I_StringList;
     m_Memo_Box := I_Memo;
     WOK_YEAR := 0;
     Result_String := '';
     Result_Value := False;

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query1.LockType := ltBatchOptimistic;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType := ltBatchOptimistic;
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType := ltBatchOptimistic;

     ///* 급여마스터 TABLE을 읽는다 */
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT    JOBTYPE_CD                  tmo_JOBTYPE_CD  , /*  직종코드           */   ');
          Sql.Add('             NM                          tmo_NM          , /*  성명               */   ');
          Sql.Add('             SSN                         tmo_SSN         ,/*  주민등록번호       */   ');
          Sql.Add('             SUBSTRING(SSN,1,2) SSN_YY   tem_SSN_YY      , /*  주민등록번호 - 년  */   ');
          Sql.Add('             SUBSTRING(SSN,3,2) SSN_MM   tem_SSN_MM      , /*  주민등록번호 - 월  */   ');
          Sql.Add('             SUBSTRING(SSN,5,2) SSN_DD   tem_SSN_DD      , /*  주민등록번호 - 일  */   ');
          Sql.Add('             JOBTYPE1_CD                 tmo_JOBTYPE1_CD , /*  직종구분           */   ');
          Sql.Add('             POSRK_CD                    tmo_POSRK_CD    , /*  직급코드           */   ');
          Sql.Add('             COST_UNT_CD                 tmo_COST_UNT_CD , /*  책임회계단위코드   */   ');
          Sql.Add('             CU_DUTY_CD                  tmo_CU_DUTY_CD  , /*  현재직책코드       */   ');
          Sql.Add('             NEW_PYSTEP                  tmo_NEW_PYSTEP  , /*  최신호봉           */   ');
          Sql.Add('             IN_HOSPI_DT                 tmo_IN_HOSPI_DT , /*  입사일자           */   ');
          Sql.Add('             SUBSTRING(IN_HOSPI_DT,1,6)  tmo_IN_HOSPI_YM , /*  입사년월 YYYYMM    */   ');
          Sql.Add('             SUBSTRING(IN_HOSPI_DT,1,4)  tmo_IN_HOSPI_YY , /*  입사년   YYYY      */   ');
          Sql.Add('             SUBSTRING(IN_HOSPI_DT,5,2)  tmo_IN_HOSPI_MM , /*  입사월       MM    */   ');
          Sql.Add('             SUBSTRING(IN_HOSPI_DT,7,2)  tmo_IN_HOSPI_DD , /*  입사일         DD  */   ');
          Sql.Add('             RET_M_NY                    tem_RET_M_NY     /*  중간정산일자       */   ');
          Sql.Add('     FROM GBSALBCT                                                   ');
          Sql.Add('    WHERE ID = ' + '''' + Trim(ID) + '''    ');
          Sql.Add('      AND ''Y'' = CASE JOBTYPE1_CD WHEN ''3'' THEN                             ');
          Sql.Add('                       (CASE (CASE JOBTYPE_CD WHEN ''13'' THEN ''Y''           ');
          Sql.Add('                                              WHEN ''23'' THEN ''Y''                ');
          Sql.Add('                                              WHEN ''80'' THEN ''Y'' END)           ');
          Sql.Add('                             WHEN ''Y'' THEN           ');
          Sql.Add('                                  (CASE POSRK_CD WHEN ''14'' THEN ''N'' ELSE ''Y'' END) ');
          Sql.Add('                             ELSE  ''N'' END )                            ');
          Sql.Add('                  ELSE    ''Y'' END                                  ');
          Sql.Add('      AND RET_DT IS NULL                                                  ');
          Sql.Add('            AND ''Y'' = CASE JOBTYPE1_CD WHEN ''3'' THEN                      ');
          Sql.Add('                             (CASE (CASE JOBTYPE_CD WHEN ''13'' THEN ''Y''    ');
          Sql.Add('                                               WHEN ''23'' THEN ''Y''         ');
          Sql.Add('                                               WHEN ''80'' THEN ''Y'' END)    ');
          Sql.Add('                                   WHEN ''Y'' THEN                          ');
          Sql.Add('                                    (CASE POSRK_CD WHEN ''14'' THEN ''N'' ELSE ''Y'' END) ');
          Sql.Add('                              ELSE  ''N'' END )                                  ');
          Sql.Add('                        ELSE    ''Y'' END                                        ');
          Sql.Add('            AND RET_DT IS NULL                                                      ');
          Sql.Add('            AND ''Y'' = CASE RET_M_NY WHEN NULL THEN ''Y'' ELSE          ');
          Sql.Add('                            (CASE SUBSTRING(RET_M_NY,1,4) WHEN SUBSTRING(' + '''' + Trim(PAY_DAT) + ''',1,4) THEN  ''N'' ELSE   ');
          Sql.Add('                                  (CASE (CONVERT (CHAR,(CONVERT(INTEGER , SUBSTRING(RET_M_NY,1,4)) + 1)))  ');
          Sql.Add('                                   WHEN SUBSTRING(' + '''' + Trim(PAY_DAT) + ''',1,4) THEN                                   ');
          Sql.Add('                                        (CASE SUBSTRING(' + '''' + Trim(PAY_DAT) + ''',5,4) WHEN ''1231'' THEN ''Y'' ELSE ''N'' END)  ');
          Sql.Add('                                   ELSE ''Y'' END) END)END   ');
          m_Memo_Box.Text := '';
          m_Memo_Box.Text := Sql.Text;
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          clear_all_variables();
          Query1.First;
          While Not Query1.Eof do
          begin
              tmo_JOBTYPE_CD    :=  Query1.FieldByName('tmo_JOBTYPE_CD').AsVariant;
              tmo_NM            :=  Query1.FieldByName('tmo_NM').AsVariant;
              tmo_SSN           :=  Query1.FieldByName('tmo_SSN').AsVariant;
              tem_SSN_YY        :=  Query1.FieldByName('tem_SSN_YY').AsVariant;
              tem_SSN_MM        :=  Query1.FieldByName('tem_SSN_MM'     ).AsVariant;
              tem_SSN_DD        :=  Query1.FieldByName('tem_SSN_DD'     ).AsVariant;
              tmo_JOBTYPE1_CD   :=  Query1.FieldByName('tmo_JOBTYPE1_CD').AsVariant;
              tmo_POSRK_CD      :=  Query1.FieldByName('tmo_POSRK_CD'   ).AsVariant;
              tmo_COST_UNT_CD   :=  Query1.FieldByName('tmo_COST_UNT_CD').AsVariant;
              tmo_CU_DUTY_CD    :=  Query1.FieldByName('tmo_CU_DUTY_CD').AsVariant;
              tmo_NEW_PYSTEP    :=  Query1.FieldByName('tmo_NEW_PYSTEP' ).AsVariant;
              tmo_IN_HOSPI_DT   :=  Query1.FieldByName('tmo_IN_HOSPI_DT').AsVariant;
              tem_IN_HOSPI_YM   :=  Query1.FieldByName('tmo_IN_HOSPI_YM').AsVariant;
              tem_IN_HOSPI_YY   :=  Query1.FieldByName('tmo_IN_HOSPI_YY').AsVariant;
              tem_IN_HOSPI_MM   :=  Query1.FieldByName('tmo_IN_HOSPI_MM').AsVariant;
              tem_IN_HOSPI_DD   :=  Query1.FieldByName('tmo_IN_HOSPI_DD').AsVariant;
              tem_RET_M_NY      :=  Query1.FieldByName('tem_RET_M_NY'   ).AsVariant;


               ///* 입사일 및 퇴직일 변수 할당 */
               Get_In_Ret();
               ///* 평균임금 계산 */
               Calc_Avg_Salary();

               if ( (tmo_JOBTYPE_CD = '13') or
                    (tmo_JOBTYPE_CD = '23') or
                    (tmo_JOBTYPE_CD = '80') ) then
               begin
                    ///* 누적 년수 및 월수 구하기 */
                    Get_ACC();

                    ///* 1995-12-31후 입사자일 경우 */
                    if WK_ENTYMD > 19951231  then
                         Calc_Ret_3() ///* 퇴직금 계산 */
                    else
                    begin
                         Calc_Ret_2_1();  ///* 1995-12-31 이전 퇴직금 계산 */
                         Calc_Ret_2_2();  ///* 1996-01-01 이후 퇴직금 계산 */
                    end
               end
               else
                    Calc_Ret_1(); ///* 임상교수직 외의 직종 퇴직금 계산 */

               ///* 명예퇴직수당 계산 */
               Calc_Hret();

               ///* 세금계산 */
               Calc_Tax();

               Result_Value := True;
               Query1.Next;
          end;
     end
     else
          Result_Value := False;

     RESULTLIST.Add(IntToStr(tem_ACCU_YR));
     RESULTLIST.Add(IntToStr(tem_ACCU_MON));
     RESULTLIST.Add(FloatToStr(tem_RETMN_APP * 10));
     RESULTLIST.Add(FloatToStr(tem_GATAX));
     RESULTLIST.Add(FloatToStr(tem_RES_TAX));
     RESULTLIST.Add(FloatToStr(tem_AVR_SALARY));
     RESULTLIST.Add(FloatToStr(tem_RET_ALW));
     RESULTLIST.Add(FloatToStr(tem_HRET_ALW));
     RESULTLIST.Add(FloatToStr(tem_RET_MONY));
     RESULTLIST.Add(FloatToStr(tem_RET_MONY + tem_RET_ALW + tem_HRET_ALW));
     Query1.Close;
     Query1.Free;
     Query2.Close;
     Query2.Free;
     Query3.Close;
     Query3.Free;

     Result := Result_Value;
end;


///*----------------------------------------------------------------------------*
// *    세금 계산                                                               *
// *----------------------------------------------------------------------------*/
Procedure Calc_Tax();
var
    s_amonth, S, M : double;
    tax_com1, tax_com10, wk_tax : double;
    RET_INCM_D, RET_INCM_T, AVR_TAXST, EXP_WORKAT, COMPUT_TAX, TAXD : double;
begin

    ///* 입사일자 및 퇴직일 변수에 할당 */
    Get_In_Ret();

    ///********** 누적년수 및 월수 계산 **********/
    WOK_YEAR := WK_RTMYY - WK_ENTYY;

    if ( WK_ENTMM < WK_RTMMM ) then
        WOK_MON := WK_RTMMM - WK_ENTMM + 1
    else
    begin
        if ( WK_ENTMM = WK_RTMMM )  then
            WOK_MON := 1
        else
        begin
            WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
            WOK_YEAR :=  WOK_YEAR - 1;
        end;
    end;

    s_amonth := (WOK_YEAR * 12) + WOK_MON;

    if ( (WK_ENTMM = WK_RTMMM) and (WK_ENTDD > WK_RTMDD) ) then
    begin
        s_amonth := s_amonth - 1;
    end;

    ///********** 세금계산 **********/
    ///* 퇴직급여 */
    tax_com1 := tem_RET_MONY + tem_HRET_ALW + tem_RET_ALW;

    ///* 퇴직소득공제 */
    RET_INCM_D := tax_com1 * 0.5;

    S := s_amonth / 12;
    M := s_amonth / 12;

    if ( M > 0 ) then
        S := S +1;

    ///* 퇴직수당공제 */
    if ( S < 5 ) then
        RET_INCM_D := RET_INCM_D + (300000 * S)
    else if ( (S >=  5) and (S < 10) ) then
        RET_INCM_D := RET_INCM_D + ( 1500000 + ( 500000 * (S -  5)))
    else if ( (S >= 10) and (S < 20) ) then
        RET_INCM_D := RET_INCM_D + ( 4000000 + ( 800000 * (S - 10)))
    else if ( S >= 20 ) then
        RET_INCM_D := RET_INCM_D + (12000000 + (1200000 * (S - 20)));

    if ( RET_INCM_D > tax_com1 ) then
        RET_INCM_D := tax_com1;

    ///* 퇴직소득과세표준 */
    RET_INCM_T := tax_com1 - RET_INCM_D;

    ///* 평균과세표준 */
    AVR_TAXST := RET_INCM_T / S;

    ///* 연평균산출세액 */
    EXP_WORKAT := AVR_TAXST * 0.1;

    ///* 산출세액 */
    COMPUT_TAX := EXP_WORKAT * S;

    ///* 세액공제 */
    TAXD := COMPUT_TAX * 0.5;
    wk_tax   := 240000 * S;
    if ( TAXD > wk_tax ) then
        TAXD := wk_tax;

    ///* 결정세액 */
    tax_com10 := COMPUT_TAX - TAXD;

    ///* 갑근세결정세액 */
    tem_GATAX := (tax_com10);

    ///* 주민세결정세액 */
    tem_RES_TAX := tax_com10 * 0.1;
    tem_RES_TAX := (tem_RES_TAX);

    {printf("갑근세 = %ld\n", tem_GATAX);
    printf("주민세 = %ld\n", tem_RES_TAX);}
end;



///*----------------------------------------------------------------------------*
// *    명예퇴직 수당 계산                                                      *
// *----------------------------------------------------------------------------*/
Procedure Calc_Hret();
begin
    ///* 명예퇴직 여부 검사 */
    if ( M_HYN <>  'Y' ) then
    begin
        tem_HRET_ALW := 0;
        exit;
    end;

    ///* 입사일자 및 퇴직일 변수에 할당 */
    Get_In_Ret();

    ///* 주민등록번호의 생년월일을 변수에 할당 */
    WK_SNGYY := StrToIntDef(tem_SSN_YY,0) + 1900;
    WK_SNGMM := StrToIntDef(tem_SSN_MM,0);
    WK_SNGDD := StrToIntDef(tem_SSN_DD,0);

    ///* 직급에 따른 정년 */
    if ( tmo_POSRK_CD = '03' ) then
        WK_ENDYY := WK_SNGYY + 65
    else if ( tmo_POSRK_CD = '31' ) then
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
            WK_FAVPAY := (WK_TOTPAY / 2);
            //WK_COM11  := ((WK_JMONSU - 60) / 2) + 60;
            WK_COM11  := ((120 - 60) / 2) + 60;
            WK_FAVPAY := WK_FAVPAY * WK_COM11;
        end
        else
        begin
            WK_FAVPAY := WK_TOTPAY / 2;
            WK_COM11  := ((WK_JMONSU - 60) / 2) + 60;
            WK_FAVPAY := WK_FAVPAY * WK_COM11;
        end;
    end
    else
        WK_FAVPAY := (WK_TOTPAY / 2) * WK_JMONSU;

    WK_FAVPAY :=  ( WK_FAVPAY + 5 );
    ///* 명예퇴직수당 */
    tem_HRET_ALW := WK_FAVPAY;

    {printf("명예퇴직수당 = %ld\n", tem_HRET_ALW);}
end;


///*----------------------------------------------------------------------------*
// *    임상교수 외       퇴직금 계산                                           *
// *----------------------------------------------------------------------------*/
Procedure Calc_Ret_1();
begin
    ///* 누적년수 */
    WOK_YEAR    := WK_RTMYY - WK_ENTYY;
    tem_ACCU_YR := WOK_YEAR;

    ///* 누적년수 및 월수 계산 */
    if ( WK_ENTMM < WK_RTMMM ) then
    begin
       WOK_MON     := WK_RTMMM    - WK_ENTMM + 1;
       tem_ACCU_YR := tem_ACCU_YR + 1;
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
    tem_ACCU_MON := (WOK_YEAR * 12) + WOK_MON;

    if ( WK_ENTMM = WK_RTMMM ) then
        tem_ACCU_YR := tem_ACCU_YR + 1;

    if ( WOK_MON > 5 ) then
    begin
        WOK_YEAR := WOK_YEAR + 1;
        WOK_MON  := 0;
    end;

    with Query3 do
    begin
          Sql.Clear;
          Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR, /* 근속년수        */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW, /* 요율차이        */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW, /* 퇴직금요율      */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN SERV_YR  ELSE 0 END) trw_SERV_YR2, /* 근속년수   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN DIFF_LAW ELSE 0 END) trw_DIFF_LAW2, /* 요율차이   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN ' + '' + IntToStr(WOK_YEAR + 1) + ' THEN RET_LAW  ELSE 0 END) trw_RET_LAW2  /* 퇴직금요율 Next */  ');
          Sql.Add('   FROM  GBRETLWT                      ');
          Sql.Add(' WHERE  SERV_YR = ' + '' + IntToStr(WOK_YEAR)  + '           ');
          Sql.Add('    OR  SERV_YR = ' + '' + IntToStr(WOK_YEAR + 1)  + '           ');
          //Parameters.ParamByName('WOK_YEAR').Value := WOK_YEAR;
          m_Memo_Box.Text := '';
          m_Memo_Box.Text := Sql.Text;
          Open;
          trw_SERV_YR   := FieldByName('trw_SERV_YR').AsVariant;
          trw_DIFF_LAW  := FieldByName('trw_DIFF_LAW').AsVariant;
          trw_RET_LAW   := FieldByName('trw_RET_LAW').AsVariant;
          trw_SERV_YR2  := FieldByName('trw_SERV_YR2').AsVariant;
          trw_DIFF_LAW2 := FieldByName('trw_DIFF_LAW2').AsVariant;
          trw_RET_LAW2  := FieldByName('trw_RET_LAW2').AsVariant;
    end;


    if ( (tmo_JOBTYPE_CD = '01')  or
         (tmo_JOBTYPE_CD = '02')  or
         (tmo_JOBTYPE_CD = '03')  ) then
    begin
        tem_RETMN_APP := trw_SERV_YR * 3 * 10;
        tem_RET_MONY  := (tem_AVR_SALARY * trw_SERV_YR) * 3;

        if ( WOK_MON > 0 ) then
            WK_COM1 := (tem_AVR_SALARY * WOK_MON / 12) * 3
        else
            WK_COM1 := 0;
    end
    else
    begin
        tem_RETMN_APP := trw_RET_LAW;
        tem_RET_MONY  := tem_AVR_SALARY * trw_RET_LAW;

        if ( WOK_MON > 0 ) then
        begin
            WOK_RATE := trw_DIFF_LAW2;
            WK_COM1  := tem_AVR_SALARY / 12 * WOK_MON * WOK_RATE;
        end
        else
            WK_COM1 := 0;
    end;

    ///* 잔여개월금*/
    tem_RPT_MON_MONY := ( WK_COM1 + 5 );
    ///* 퇴직금 */
    tem_RET_MONY     := ( (tem_RET_MONY + tem_RPT_MON_MONY) + 5 );

    ///***** 퇴직수당 = (평균임금 * 누진년수 * 지급율) * 10% *****/

    ///* 시간제는 퇴직수당을 계산하지 않음 */
    if ( tmo_JOBTYPE1_CD  = '4') then
        tem_RET_ALW := 0
    else
    begin
        WOK_ACYEAR     := tem_ACCU_MON   mod 12;
        WOK_ACYEAR_TMP := tem_ACCU_MON   mod 12 * 100;
        tem_RET_ALW    := tem_AVR_SALARY * WOK_ACYEAR_TMP / 100;

        if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  5 ) then
            tem_RET_ALW    := (tem_RET_ALW * 10) / 100;
        if ( WOK_ACYEAR >= 5) and (WOK_ACYEAR <  10 ) then
            tem_RET_ALW     := (tem_RET_ALW * 35) / 100;
        if ( WOK_ACYEAR >= 10) and (WOK_ACYEAR < 15 ) then
            tem_RET_ALW     := (tem_RET_ALW * 45) / 100;
        if ( WOK_ACYEAR >= 15) and (WOK_ACYEAR < 20 ) then
            tem_RET_ALW     := (tem_RET_ALW * 50) / 100;
        if ( WOK_ACYEAR >= 20 ) then
            tem_RET_ALW     := (tem_RET_ALW * 60) / 100;
(*
        if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  4.5 ) then
            tem_RET_ALW    := (tem_RET_ALW * 10) / 100;
        if ( WOK_ACYEAR >= 4.5) and (WOK_ACYEAR <  9.5 ) then
            tem_RET_ALW     := (tem_RET_ALW * 35) / 100;
        if ( WOK_ACYEAR >= 9.5) and (WOK_ACYEAR < 14.5 ) then
            tem_RET_ALW     := (tem_RET_ALW * 45) / 100;
        if ( WOK_ACYEAR >= 14.5) and (WOK_ACYEAR < 19.5 ) then
            tem_RET_ALW     := (tem_RET_ALW * 50) / 100;
        if ( WOK_ACYEAR >= 19.5 ) then
            tem_RET_ALW     := (tem_RET_ALW * 60) / 100;
*)
        //tem_RET_ALW := tem_RET_ALW * .1;
        tem_RET_ALW := tem_RET_ALW * 10;
        tem_RET_ALW := ( tem_RET_ALW + 5 );
    end;
(*
    printf("누적년수 = %d\n",tem_ACCU_YR);
    printf("누적월수 = %d\n",tem_ACCU_MON);
    printf("퇴직요율 = %2.1f\n",tem_RETMN_APP);
    printf("평균임금 = %ld\n",tem_AVR_SALARY);
    printf("퇴직수당 = %ld\n",tem_RET_ALW);
    printf("퇴직금   = %ld\n",tem_RET_MONY);  *)
end;


///*----------------------------------------------------------------------------*
// *    임상교수 - 1996-01-01부터       퇴직금 계산                             *
// *----------------------------------------------------------------------------*/
Procedure Calc_Ret_2_2();
begin
    ///* 입사일 및 퇴직일 변수 할당  */
    Get_In_Ret();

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

    if ( WOK_MON > 5 ) then
    begin
        WOK_YEAR := WOK_YEAR + 1;
        WOK_MON  := 0;
    end;

    ///* 근무일수 계산 */
    get_work_days_1();

    WOK2_ETIPAY := tem_AVR_SALARY * WOK_TERM / 365;

    WOK2_ETIPAY := WOK2_ETIPAY + WK_COM1;
    WOK2_ETIPAY :=  ( WOK2_ETIPAY + 5 );

    WOK_ACYEAR     := tem_ACCU_MON   mod 12;
    WOK_ACYEAR_TMP := tem_ACCU_MON   mod 12 * 100;
    WOK2_TJSUDN    := tem_AVR_SALARY * WOK_ACYEAR_TMP / 100;

    if ( WOK_ACYEAR >  0) and (WOK_ACYEAR <  4.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 10) / 100;;
    if ( WOK_ACYEAR >=  4.5) and (WOK_ACYEAR <  9.5 )  then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 35) / 100;
    if ( WOK_ACYEAR >=  9.5) and (WOK_ACYEAR < 14.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 45) / 100;
    if ( WOK_ACYEAR >= 14.5) and (WOK_ACYEAR < 19.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 50) / 100;
    if ( WOK_ACYEAR >= 19.5 )  then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 60) / 100;

    //WOK2_TJSUDN = WOK2_TJSUDN * .1;
    WOK2_TJSUDN := WOK2_TJSUDN * 10;
    WOK2_TJSUDN := ( WOK2_TJSUDN + 5 );

    ///* 1995-12-31 이전 금액과 1996-01-01이후 금액과의 합계 */
    tem_RET_ALW   := WOK1_TJSUDN + WOK2_TJSUDN;
    tem_RET_MONY  := WOK1_ETIPAY + WOK2_ETIPAY;
    tem_RETMN_APP := WOK1_CTRATE + WOK2_CTRATE;
(*
    printf("임상교수 95이전 입사자 누적년수     = %d\n",tem_ACCU_YR);
    printf("임상교수 95이전 입사자 누적월수     = %d\n",tem_ACCU_MON);
    printf("임상교수 95이전 입사자 적용율       = %2.1f\n",tem_RETMN_APP);
    printf("임상교수 95이전 입사자 평균임금     = %ld\n",tem_AVR_SALARY);
    printf("임상교수 95이전 입사자 퇴직수당     = %ld\n",tem_RET_ALW);
    printf("임상교수 95이전 입사자 95이전퇴직금 = %ld\n",WOK1_ETIPAY);
    printf("임상교수 95이전 입사자 96이후퇴직금 = %ld\n",WOK2_ETIPAY);
    printf("임상교수 95이전 입사자 퇴직금       = %ld\n",tem_RET_MONY);  *)
end;




///*----------------------------------------------------------------------------*
// *    임상교수     근무일수 Check 1 - (96년 전 입사자의 96년 이후의 근무일수) *
// *----------------------------------------------------------------------------*/
Procedure get_work_days_1();
begin
    ///* 입사일자 및 퇴직일 변수에 할당 */
    Get_In_Ret();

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
    while  ((WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM)) do
    begin
        get_days();

        if ( WK_ENTMM = 12 ) then
        begin
            WK_ENTYY := WK_ENTYY + 1;
            WK_ENTMM := 0;
        end;
    end;

    WOK_TERM := WOK_TERM - WK_ENTDD + 1;
end;

///*----------------------------------------------------------------------------*
// *    임상교수 - 1995-12-31까지       퇴직금 계산                             *
// *----------------------------------------------------------------------------*/
Procedure Calc_Ret_2_1();
begin
    ///* 퇴직일을 19951231로 Setting */
    WK_RTMYMD := 19951231;
    WK_RTMYM  := 199512;
    WK_RTMYY  := 1995;
    WK_RTMMM  := 12;
    WK_RTMDD  := 31;

    WK_RTMDD := WK_RTMDD - 1;

    if ( WK_RTMDD = 0 )  then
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

    if ( WOK_MON > 5 ) then
    begin
        WOK_YEAR := WOK_YEAR + 1;
        WOK_MON  := 0;
    end;

    ///* 누적년수에 해당하는 퇴직요율 가져오기 */
    with Query3 do
    begin
          Sql.Clear;
          Sql.Add(' SELECT  SUM(CASE SERV_YR WHEN :WOK_YEAR     THEN SERV_YR  ELSE 0 END) SERV_YR, /* 근속년수        */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN :WOK_YEAR     THEN DIFF_LAW ELSE 0 END) DIFF_LAW, /* 요율차이        */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN :WOK_YEAR     THEN RET_LAW  ELSE 0 END) RET_LAW, /* 퇴직금요율      */   ');
          Sql.Add('         SUM(CASE SERV_YR WHEN :WOK_YEAR + 1 THEN SERV_YR  ELSE 0 END) SERV_YR2, /* 근속년수   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN :WOK_YEAR + 1 THEN DIFF_LAW ELSE 0 END) DIFF_LAW, /* 요율차이   Next */  ');
          Sql.Add('         SUM(CASE SERV_YR WHEN :WOK_YEAR + 1 THEN RET_LAW  ELSE 0 END) RET_LAW2  /* 퇴직금요율 Next */  ');
          Sql.Add('   FROM  GBRETLWT                      ');
          Sql.Add(' WHERE  SERV_YR = ' + IntToStr(WOK_YEAR) + '   ');
          Sql.Add('    OR  SERV_YR = ' + IntToStr(WOK_YEAR + 1) + '   ');
          //Parameters.ParamByName('WOK_YEAR').Value := WOK_YEAR;
          m_Memo_Box.Text := '';
          m_Memo_Box.Text := Sql.Text;
          Open;
    end;
    WOK1_CTRATE := Query3.FieldByName('RET_LAW').AsInteger;

    WOK1_ETIPAY := Query3.FieldByName('AVR_SALARY').AsInteger * Query3.FieldByName('RET_LAW').AsInteger;

    if ( WOK_MON > 0 ) then
        WK_COM1 := Query3.FieldByName('AVR_SALARY').AsInteger * WOK_MON / 12 * Query3.FieldByName('DIFF_LAW2').AsInteger
    else
        WK_COM1 := 0;

    WOK1_ETIPAY := WOK1_ETIPAY + WK_COM1;
    WOK1_ETIPAY := ( WOK1_ETIPAY + 5 );

    ///* 잔여개월분 금액 */
    tem_RPT_MON_MONY := ( WK_COM1 + 5 );

    WOK1_TJSUDN := 0;
    Query3.Close;
    Query3.free;
end;

///*----------------------------------------------------------------------------*
// *    임상교수 - 1996-01-01이후 입사자     퇴직금 계산                        *
// *----------------------------------------------------------------------------*/
Procedure Calc_Ret_3();
begin
    WK_RTMDD := WK_RTMDD - 1;
    if WK_RTMDD = 0  then
    begin
        WK_RTMMM := WK_RTMMM - 1;
        WK_RTMDD := DD[WK_RTMMM];
    end;

    WOK2_ACYEAR := 0;
    WOK2_AMONTH := 0;

    WOK_YEAR    := WK_RTMYY - WK_ENTYY;
    WOK2_ACYEAR := WOK_YEAR;

    if WK_ENTMM < WK_RTMMM  then
    begin
        WOK_MON     := WK_RTMMM    - WK_ENTMM + 1;
        WOK2_ACYEAR := WOK2_ACYEAR + 1;
    end
    else
    begin
        if WK_ENTMM = WK_RTMMM  then
            WOK_MON := 1
        else
        begin
            WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
            WOK_YEAR := WOK_YEAR - 1;
        end;
    end;

    WOK2_AMONTH := (WOK_YEAR * 12) + WOK_MON;

    if WK_ENTMM = WK_RTMMM  then
        WOK2_ACYEAR := WOK2_ACYEAR + 1;

    if WOK_MON > 5  then
    begin
        WOK_YEAR := WOK_YEAR + 1;
        WOK_MON  := 0;
    end;

    ///* 근무일수 계산 */
    Get_Work_Days_2();

    WOK2_ETIPAY := tem_AVR_SALARY * WOK_TERM / 365;

    WOK2_ETIPAY := ( WOK2_ETIPAY + 5 );

    WOK_ACYEAR  := tem_ACCU_MON   mod 12;
    WOK_ACYEAR_TMP := tem_ACCU_MON   mod 12 * 100;
    WOK2_TJSUDN    := tem_AVR_SALARY * WOK_ACYEAR_TMP / 100;

    if (WOK_ACYEAR >  0) and (WOK_ACYEAR <  4.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 10) / 100;;
    if (WOK_ACYEAR >=  4.5) and (WOK_ACYEAR <  9.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 35) / 100;
    if ( WOK_ACYEAR >=  9.5) and (WOK_ACYEAR < 14.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 45) / 100;
    if ( WOK_ACYEAR >= 14.5) and (WOK_ACYEAR < 19.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 50) / 100;
    if ( WOK_ACYEAR >= 19.5 ) then
        WOK2_TJSUDN   := (WOK2_TJSUDN * 60) / 100;

    //WOK2_TJSUDN := WOK2_TJSUDN * .1;
    WOK2_TJSUDN := WOK2_TJSUDN * 10;
    WOK2_TJSUDN :=  ( WOK2_TJSUDN + 5 );

    ///* 퇴직수당, 퇴직금 */
    tem_RET_ALW   := WOK1_TJSUDN + WOK2_TJSUDN;
    tem_RET_MONY  := WOK1_ETIPAY + WOK2_ETIPAY;
(*
    printf("임상교수 96이후 입사자 누적년수     = %d\n",tem_ACCU_YR);
    printf("임상교수 96이후 입사자 누적월수     = %d\n",tem_ACCU_MON);
    printf("임상교수 96이후 입사자 평균임금     = %ld\n",tem_AVR_SALARY);
    printf("임상교수 96이후 입사자 퇴직수당     = %ld\n",tem_RET_ALW);
    printf("임상교수 96이후 입사자 퇴직금       = %ld\n",tem_RET_MONY);  *)
end;



///*----------------------------------------------------------------------------*
// *    임상교수     근무일수 Check 2 - (96년 이후 입사자의 근무일수)           *
// *----------------------------------------------------------------------------*/
Procedure Get_Work_Days_2();
begin
    ///* 입사일자 및 퇴직일 변수에 할당 */
    Get_In_Ret();

    if WK_ENTYMD = WK_RTMYMD  then
    begin
        WOK_TERM := 0;
        exit;
    end;

    WOK_TERM := WK_RTMDD;

    if WK_ENTYM = WK_RTMYM  then
    begin
        WOK_TERM := WOK_TERM - WK_ENTDD + 1;
        exit;
    end;

    ///* 근무일수 구하기 */
    while ((WK_ENTYY < WK_RTMYY) or (WK_ENTMM < WK_RTMMM)) do
    begin
        Get_Days();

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
// *    임상교수    근무일수 Check - 해당월의 일수 구하기                       *
// *----------------------------------------------------------------------------*/
Procedure Get_Days();
begin
    if ( ((WK_ENTYY / 4) = 0) and (((WK_ENTYY / 100) <> 0) or ((WK_ENTYY / 400) = 0)) ) then
        DD[2] := 29;
    WOK_TERM := WOK_TERM + DD[WK_ENTMM];
end;

///*----------------------------------------------------------------------------*
// *    임상교수      누적 년수 및 월수 구하기                                  *
// *----------------------------------------------------------------------------*/
Procedure Get_ACC();
begin
    WK_RTMDD := WK_RTMDD - 1;

    if WK_RTMDD = 0  then
    begin
        WK_RTMMM := WK_RTMMM - 1;
        WK_RTMDD := DD[WK_RTMMM];
    end;

    WOK_YEAR    := WK_RTMYY - WK_ENTYY;
    tem_ACCU_YR := WOK_YEAR;

    if  WK_ENTMM < WK_RTMMM  then
    begin
        WOK_MON := WK_RTMMM - WK_ENTMM + 1;
        tem_ACCU_YR := tem_ACCU_YR + 1;
    end
    else
    begin
        if WK_ENTMM = WK_RTMMM  then
            WOK_MON := 1
        else
        begin
            WOK_MON  := (WK_RTMMM + 13) - WK_ENTMM;
            WOK_YEAR := WOK_YEAR - 1;
        end;
    end;

    tem_ACCU_MON := (WOK_YEAR * 12) + WOK_MON;

    if WK_ENTMM = WK_RTMMM then
        tem_ACCU_YR := tem_ACCU_YR + 1;
end;



///*----------------------------------------------------------------------------*
// *    입사일자 및 퇴직일자를 변수에 할당                                      *
// *----------------------------------------------------------------------------*/
Procedure Get_In_Ret();
begin
    ///* 입사일자 */
    if ( Trim(tem_RET_M_NY) > '' ) then
    begin
        ///* 중간정산이 있으면 입사일자를 중간정산일자의 다음해 1월 1일로... */
        WK_ENTYMD := StrToIntDef(tem_RET_M_NY,0) mod 10000 * 10000 + 10101;
        WK_ENTYM  := StrToIntDef(tem_RET_M_NY,0) mod 10000 * 100 + 101;
        WK_ENTYY  := StrToIntDef(tem_RET_M_NY,0) mod 10000 + 1;
        WK_ENTMM  := 1;
        WK_ENTDD  := 1;
    end
    else
    begin
       ///* 중간정산이 없으면 입사일자 */
        WK_ENTYMD := StrtoIntDef(tmo_IN_HOSPI_DT,0);
        WK_ENTYM  := StrtoIntDef(tem_IN_HOSPI_YM,0);
        WK_ENTYY  := StrtoIntDef(tem_IN_HOSPI_YY,0);
        WK_ENTMM  := StrtoIntDef(tem_IN_HOSPI_MM,0);
        WK_ENTDD  := StrtoIntDef(tem_IN_HOSPI_DD,0);
    end;

    ///* 퇴직일자 */
(*    WK_RTMYMD := StrToInt(PAY_DAT);
    WK_RTMYM  := ROUND(StrToInt(PAY_DAT) / 100);
    WK_RTMYY  := ROUND(StrToInt(PAY_DAT) / 10000);
    WK_RTMMM  := ROUND((StrToInt(PAY_DAT) + 4) / 100);
    WK_RTMDD  := StrToInt(PAY_DAT) + 6;
*)
    WK_RTMYMD := StrToInt(PAY_DAT);
    WK_RTMYM  := StrtoInt(Copy(PAY_DAT,1,6));
    WK_RTMYY  := StrtoInt(Copy(PAY_DAT,1,4));
    WK_RTMMM  := StrtoInt(Copy(PAY_DAT,5,2));
    WK_RTMDD  := StrtoInt(Copy(PAY_DAT,7,2));
end;



///*----------------------------------------------------------------------------*
// *    평균임금계산                                                            *
// *----------------------------------------------------------------------------*/
Procedure Calc_Avg_Salary();
var  i : integer;
begin
     with Query2 do
     begin
          ///*  월별급여 TABLE을 읽는다 */
          Sql.Clear;
          Sql.Add('  SELECT SUBSTRING(PY_DT,1,6)          PY_DT,        /*지급년월*/   ');
          Sql.Add('         SUM(CASE JOBTYPE1_CD WHEN ''4'' THEN        /*본봉*/       ');
          Sql.Add('                  (PTM_PTMPY + PTM_OTPY) ELSE                       ');
          Sql.Add('                    PYMT_BON END)      tmo_PYMT_BON,                    ');
          Sql.Add('         SUM(DUTY_ALW)                 tmo_DUTY_ALW,     /*직책수당*/   ');
          Sql.Add('         SUM(JOB_ALW)                  tmo_JOB_ALW,      /*직무수당*/   ');
          Sql.Add('         SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN        /*진료수당*/   ');
          Sql.Add('                  0 ELSE TRT_ALW END)  tmo_TRT_ALW,                     ');
          Sql.Add('         SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN        /*지정진료수당*/   ');
          Sql.Add('                  0 ELSE PRTRT_ALW END) tmo_PRTRT_ALW,                      ');
          Sql.Add('         SUM(TECH_ALW + PROF_RSRCH)     tmo_TECH_ALW,    /*기술수당(교수직연구비)*/      ');
          Sql.Add('         SUM(SPEC_ALW + MNTR_ALW + AUDT_ALW +        /*별정수당=별정+출납+감사+  */  ');
          Sql.Add('             SEC_ALW  + LDR_ALW  +                   /* 비서+반장+  */               ');
          Sql.Add('             SP_C_ALW + SP_P_ALW + SP_E_ALW)  tmo_SPEC_ALW, /* 별정직책+별정업무보조+별정전문직*/ ');
          Sql.Add('         SUM(FXMN_ALW + PROF_DENBN)     tmo_FXMN_ALW,    /*정액수당(교수직치과성과급)*/ ');
          Sql.Add('         SUM(LTERM_ALW)                 tmo_LTERM_ALW,   /*장기근속수당*/               ');
          Sql.Add('         SUM(LVSPRT_ALW)                tmo_LVSPRT_ALW,  /*가계보조수당*/               ');
          Sql.Add('         SUM(MEAL_SPRT_M)               tmo_MEAL_SPRT_M, /*급식보조비*/                 ');
          Sql.Add('         SUM(TRAF_SPRT_M)               tmo_TRAF_SPRT_M, /*교통보조비*/                 ');
          Sql.Add('         SUM(DNGR_ALW)                  tmo_DNGR_ALW,    /*위험수당*/                   ');
          Sql.Add('         SUM(HOLI_ALW)                  tmo_HOLI_ALW,    /*휴일근무수당*/               ');
          Sql.Add('         SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN        /*시간외+명절근무/연구보조*/   ');
          Sql.Add('                  RSRCH_ALW ELSE                                        ');
          Sql.Add('                  (OT_ALW + TVAC_WKALW) END)  tmo_OT_ALW,                   ');
          Sql.Add('         SUM(CASE JOBTYPE1_CD WHEN ''3'' THEN        /*야근+통야/국고*/ ');
          Sql.Add('                    NT_TEACH_S ELSE                                     ');
          Sql.Add('                   (NGT_ALW + NNGT_ALW) END) tmo_NGT_ALW,                   ');
          Sql.Add('         SUM(BNS)                       tmo_BNS,         /*상여금*/         ');
          Sql.Add('         SUM(SPC_BNS)                   tmo_SPC_BNS,     /*특별상여금*/     ');
          Sql.Add('         SUM(PTRAIN_MN+INCNTIV)         tmo_PTRAIN_MN,   /*체력단련+성과급*/');
          Sql.Add('         SUM(ATT_ALW)                   tmo_ATT_ALW,     /*정근수당*/       ');
          Sql.Add('         SUM(NOREST_ALW)                tmo_NOREST_ALW,  /*연월차수당*/     ');
          Sql.Add('         SUM(TVAC_BON)                  tmo_TVAC_BON,    /*명절휴가비*/     ');
          Sql.Add('         SUM(FX_EDU_S)                  tmo_FX_EDU_S,    /*정액교육지원비*/ ');
          Sql.Add('         SUM(TEXT_RSRCH)                tmo_TEXT_RSRCH   /*교재연구비*/     ');
          Sql.Add('   FROM GBMOSALT                         ');
          Sql.Add('   WHERE ID = ' + '''' + Trim(ID) + '''  ');
          Sql.Add('   GROUP BY SUBSTRING(PY_DT,1,6)         ');
          Sql.Add('   ORDER BY SUBSTRING(PY_DT,1,6) DESC    ');
          m_Memo_Box.Text := '';
          m_Memo_Box.Text := Sql.Text;
          Open;
     end;
     Query2.First;
     i := 1;
     with Query2 do
     begin
           While Not Eof do
           begin
                 tmo_PYMT_BON   := Query2.FieldByName('tmo_PYMT_BON'    ).AsInteger;
                 tmo_DUTY_ALW   := Query2.FieldByName('tmo_DUTY_ALW'    ).AsInteger;
                 tmo_JOB_ALW    := Query2.FieldByName('tmo_JOB_ALW'     ).AsInteger;
                 tmo_TRT_ALW    := Query2.FieldByName('tmo_TRT_ALW'     ).AsInteger;
                 tmo_PRTRT_ALW  := Query2.FieldByName('tmo_PRTRT_ALW'   ).AsInteger;
                 tmo_TECH_ALW   := Query2.FieldByName('tmo_TECH_ALW'    ).AsInteger;
                 tmo_SPEC_ALW   := Query2.FieldByName('tmo_SPEC_ALW'    ).AsInteger;
                 tmo_FXMN_ALW   := Query2.FieldByName('tmo_FXMN_ALW'    ).AsInteger;
                 tmo_LTERM_ALW  := Query2.FieldByName('tmo_LTERM_ALW'   ).AsInteger;
                 tmo_LVSPRT_ALW := Query2.FieldByName('tmo_LVSPRT_ALW'  ).AsInteger;
                 tmo_MEAL_SPRT_M := Query2.FieldByName('tmo_MEAL_SPRT_M' ).AsInteger;
                 tmo_TRAF_SPRT_M := Query2.FieldByName('tmo_TRAF_SPRT_M' ).AsInteger;
                 tmo_DNGR_ALW   := Query2.FieldByName('tmo_DNGR_ALW'    ).AsInteger;
                 tmo_OT_ALW     := Query2.FieldByName('tmo_OT_ALW'      ).AsInteger;
                 tmo_NGT_ALW    := Query2.FieldByName('tmo_NGT_ALW'     ).AsInteger;
                 tmo_BNS        := Query2.FieldByName('tmo_BNS'         ).AsInteger;
                 tmo_SPC_BNS    := Query2.FieldByName('tmo_SPC_BNS'     ).AsInteger;
                 tmo_PTRAIN_MN  := Query2.FieldByName('tmo_PTRAIN_MN'   ).AsInteger;
                 tmo_ATT_ALW    := Query2.FieldByName('tmo_ATT_ALW'     ).AsInteger;
                 tmo_NOREST_ALW := Query2.FieldByName('tmo_NOREST_ALW'  ).AsInteger;
                 tmo_TVAC_BON   := Query2.FieldByName('tmo_TVAC_BON'    ).AsInteger;
                 tmo_FX_EDU_S   := Query2.FieldByName('tmo_FX_EDU_S'    ).AsInteger;
                 tmo_TEXT_RSRCH := Query2.FieldByName('tmo_TEXT_RSRCH'  ).AsInteger;
                 ///* 최신 기본급 */
                if ( i = 1 ) then
                begin
                     WK_TOTPAY := tmo_PYMT_BON;
                end;

                ///* 휴일수당 */
                arrAlw2[0]   := tmo_HOLI_ALW;
                tmo_HOLI_ALW := arrAlw[0];
                arrAlw[0]    := arrAlw2[0];
                if ( tmo_JOBTYPE1_CD <>  '3') then
                begin
                  ///* 시간외 */
                  arrAlw2[1]   := tmo_HOLI_ALW;
                  Query2.FieldByName('HOLI_ALW').AsFloat := arrAlw[1];
                  arrAlw[1]    := arrAlw2[1];
                  ///* 야근&통상야근 */
                  arrAlw2[2]   := tmo_HOLI_ALW;
                  tmo_HOLI_ALW := arrAlw[2];
                  arrAlw[2]    := arrAlw2[2];
                end;

                ///* 명절휴가비 */
                if ( tmo_JOBTYPE1_CD = '3') then
                begin
                     tmo_TVAC_BON := 0;
                end;

                ///* 임상교수일 경우 */
                if   (tmo_JOBTYPE_CD =  '13') or
                     (tmo_JOBTYPE_CD =  '23') or
                     (tmo_JOBTYPE_CD =  '80') then
                begin
                     if ( i <= 3 ) then
                     begin
                          ///* 급여 */
                          WK_EVGPAY := WK_EVGPAY     +
                                      tmo_PYMT_BON  + tmo_DUTY_ALW  + tmo_JOB_ALW     + tmo_TECH_ALW    +
                                      tmo_LTERM_ALW + tmo_SPEC_ALW  + tmo_DNGR_ALW    + tmo_TRAF_SPRT_M +
                                      tmo_TRT_ALW   + tmo_PRTRT_ALW + tmo_MEAL_SPRT_M + tmo_LVSPRT_ALW  +
                                      tmo_FXMN_ALW  + tmo_HOLI_ALW  + tmo_OT_ALW      + tmo_NGT_ALW     +
                                      tmo_FX_EDU_S;
                     end;

                     ///* 상여 */
                     WK_COMP := WK_COMP     +
                               tmo_BNS     + tmo_SPC_BNS  + tmo_NOREST_ALW + tmo_PTRAIN_MN +
                               tmo_ATT_ALW + tmo_TVAC_BON + tmo_TEXT_RSRCH;
                end
                ///* 임상교수외 */
                else
                begin
                     if ( i <= 3 ) then
                     begin
                          ///* 급여 */
                          WK_EVGPAY := WK_EVGPAY     +
                                      tmo_PYMT_BON  + tmo_DUTY_ALW  + tmo_JOB_ALW     + tmo_TECH_ALW    +
                                      tmo_LTERM_ALW + tmo_SPEC_ALW  + tmo_DNGR_ALW    + tmo_TRAF_SPRT_M +
                                      tmo_TRT_ALW   + tmo_PRTRT_ALW + tmo_MEAL_SPRT_M + tmo_LVSPRT_ALW  +
                                      tmo_FXMN_ALW  + tmo_HOLI_ALW  + tmo_OT_ALW      + tmo_NGT_ALW;
                     end;

                     ///* 상여 */
                     WK_COMP := WK_COMP + tmo_BNS + tmo_SPC_BNS + tmo_NOREST_ALW + tmo_PTRAIN_MN +
                               tmo_ATT_ALW + tmo_TVAC_BON;
                end;

                if ( tmo_JOBTYPE1_CD <> '3')  and (i = 12 ) then            break;
               INC(i);
               Next;
           end;
     end;
     WK_COMP   := WK_COMP   / 4;
     WK_EVGPAY := WK_EVGPAY + WK_COMP;
     WK_EVGPAY := WK_EVGPAY / 3;

     ///* 평균임금 */
     tem_AVR_SALARY := WK_EVGPAY;
end;



///*----------------------------------------------------------------------------*
// *    퇴직금계산에 사용되는 변수를 모두지운다                                 *
// *----------------------------------------------------------------------------*/
Procedure clear_all_variables();
begin
    tem_RET_MONY       := 0      ;    ///* long   퇴직금                       */
    tem_RET_ALW        := 0      ;    ///* long   퇴직수당                     */
    tem_HRET_ALW       := 0      ;    ///* long   명예퇴직수당                 */
    tem_AVR_SALARY     := 0      ;    ///* long   평균임금                     */
    tem_GATAX          := 0      ;    ///* long   갑근세                       */
    tem_RES_TAX        := 0      ;    ///* long   주민세                       */
    tem_ACCU_MON       := 0      ;    ///* int    누적월수                     */
    tem_ACCU_YR        := 0      ;    ///* int    누적년수                     */
    tem_RETMN_APP      := 0.0    ;    ///* double 퇴직금적용율                 */
    tem_RPT_MON_MONY   := 0      ;    ///* 잔여개월분 금액                     */

    tem_IN_HOSPI_YM := ''  ;    ///*  입사년월  YYYYMM                   */
    tem_IN_HOSPI_YY := ''  ;    ///*  입사년      YYYY                   */
    tem_IN_HOSPI_MM := ''  ;    ///*  입사월        MM                   */
    tem_IN_HOSPI_DD := ''  ;    ///*  입사일자      DD                   */

    tem_MID_RET_DT  := ''  ;    ///*  중간정산일자                       */

    tem_SSN_YY      := ''  ;    ///*  주민등록번호 - 년                  */
    tem_SSN_MM      := ''  ;    ///*  주민등록번호 - 월                  */
    tem_SSN_DD      := ''  ;    ///*  주민등록번호 - 일                  */
    tem_RET_M_NY    := ''  ;

    tem_str         := ''  ;    ///*  임시문자 변수                      */

    WOK_YEAR     := 0            ;    ///* int    누적년수 변수                */
    WOK_ACYEAR   := 0         ;    ///* double 누적월수 / 12 변수           */
    WOK_ACYEAR_TMP := 0          ;    ///* long   누적월수 임시 변수           */
    WOK_MON      := 0            ;    ///* int    누적월수 변수                */
    WOK_RATE     := 0          ;    ///* double 임시요율 변수                */

    WOK1_ACYEAR  := 0            ;    ///* int    누적년수 변수                */
    WOK1_AMONTH  := 0            ;    ///* int    누적월수 변수                */
    WOK1_CTRATE  := 0          ;    ///* double 퇴직요율 변수                */
    WOK1_ETIPAY  := 0            ;    ///* long   퇴직금   변수                */
    WOK1_TJSUDN  := 0            ;    ///* long   퇴직수당 변수                */

    WOK2_ACYEAR  := 0            ;    ///* int    누적년수 변수                */
    WOK2_AMONTH  := 0            ;    ///* int    누적월수 변수                */
    WOK2_CTRATE  := 0          ;    ///* double 퇴직요율 변수                */
    WOK2_ETIPAY  := 0            ;    ///* long   퇴직금   변수                */
    WOK2_TJSUDN  := 0            ;    ///* long   퇴직수당 변수                */

    WOK_TERM     := 0            ;    ///* int    근무기간 변수                */

    WK_EVGPAY    := 0            ;    ///* long   급여 합계 변수               */
    WK_COMP      := 0            ;    ///* long   상여 합계 변수               */

    WK_COM1      := 0            ;    ///* long   temp                         */

    WK_ENTYMD    := 0            ;    ///* long   입사일자 변수                */
    WK_ENTYM     := 0            ;    ///* long   입사년월 변수                */
    WK_ENTYY     := 0            ;    ///* int    입사년도 변수                */
    WK_ENTMM     := 0            ;    ///* int    입사월   변수                */
    WK_ENTDD     := 0            ;    ///* int    입사일   변수                */

    WK_RTMYMD    := 0            ;    ///* long   퇴직일자 변수                */
    WK_RTMYM     := 0            ;    ///* long   퇴직년월 변수                */
    WK_RTMYY     := 0            ;    ///* int    퇴직년도 변수                */
    WK_RTMMM     := 0            ;    ///* int    퇴직월   변수                */
    WK_RTMDD     := 0            ;    ///* int    퇴직일   변수                */

    WK_FAVPAY    := 0            ;    ///* long   명예퇴직수당 변수            */
    WK_TOTPAY    := 0            ;    ///* long   기본급여     변수            */
    WK_COM11     := 0          ;    ///* double temp                         */

    WK_SNGYY     := 0            ;    ///* int    주민등록 - YY                */
    WK_SNGMM     := 0            ;    ///* int    주민등록 - MM                */
    WK_SNGDD     := 0            ;    ///* int    주민등록 - DD                */

    WK_ENDYY     := 0            ;    ///* int    정년일   - YY                */
    WK_ENDMM     := 0            ;    ///* int    정년일   - MM                */
    WK_ENDDD     := 0            ;    ///* int    정년일   - DD                */

    WK_JANYY     := 0            ;    ///* int    잔여년수                     */
    WK_JANMM     := 0            ;    ///* int    잔여월수                     */
    WK_JMONSU    := 0            ;    ///* int    잔여월수                     */

    {/***** 퇴직요율 Table *****/}
    trw_SERV_YR        := 0      ;    ///* 근속년수                            */
    trw_DIFF_LAW       := 0.0    ;    ///* 요율차이                            */
    trw_RET_LAW        := 0.0    ;    ///* 퇴직금요율                          */
    trw_SERV_YR2       := 0      ;    //* 근속년수   Next                     */
    trw_DIFF_LAW2      := 0.0    ;    //* 요율차이   Next                     */
    trw_RET_LAW2       := 0.0    ;    //* 퇴직금요율 Next                     */


    ///***** 월별급여 Table *****/
    tmo_JOBTYPE_CD     := '';    //* 직종코드                            */
    tmo_NM             := '';    //* 성명                                */
    tmo_SSN            := '';    //* 주민등록번호                        */
    tmo_JOBTYPE1_CD    := '';    //* 직종구분                            */
    tmo_POSRK_CD       := '';    //* 직급코드                            */
    tmo_COST_UNT_CD    := '';    //* 책임회계단위코드                    */
    tmo_CU_DUTY_CD     := '';    //* 현재직책코드                        */
    tmo_NEW_PYSTEP     := '';    //* 호봉                                */
    tmo_IN_HOSPI_DT    := '';    //* 입사일자                            */
    tmo_PYMT_HUND          := 0  ;    //* 본봉100%                            */
    tmo_PYMT_BON           := 0  ;    //* 본봉                                */
    tmo_DUTY_ALW           := 0  ;    //* 직책수당                            */
    tmo_JOB_ALW            := 0  ;    //* 직무수당                            */
    tmo_TRT_ALW            := 0  ;    //* 진료수당                            */
    tmo_PRTRT_ALW          := 0  ;    //* 지정진료수당                        */
    tmo_TECH_ALW           := 0  ;    //* 기술수당                            */
    tmo_MNTR_ALW           := 0  ;    //* 출납수당                            */
    tmo_SPEC_ALW           := 0  ;    //* 별정수당                            */
    tmo_AUDT_ALW           := 0  ;    //* 감사수당                            */
    tmo_SEC_ALW            := 0  ;    //* 비서수당                            */
    tmo_LDR_ALW            := 0  ;    //* 반장수당                            */
    tmo_FXMN_ALW           := 0  ;    //* 정액수당                            */
    tmo_LTERM_ALW          := 0  ;    //* 장기근속수당                        */
    tmo_LVSPRT_ALW         := 0  ;    //* 가계보조수당                        */
    tmo_MEAL_SPRT_M        := 0  ;    //* 급식보조비                          */
    tmo_TRAF_SPRT_M        := 0  ;    //* 교통보조비                          */
    tmo_FAMLY_ALW          := 0  ;    //* 가족수당                            */
    tmo_DNGR_ALW           := 0  ;    //* 위험수당                            */
    tmo_DWOO_ALW           := 0  ;    //* 대우수당                            */
    tmo_OTH1_ALW           := 0  ;    //* 기타수당1                           */
    tmo_OTH2_ALW           := 0  ;    //* 기타수당2                           */
    tmo_OTH3_ALW           := 0  ;    //* 기타수당3                           */
    tmo_OTHER_PY1          := 0  ;    //* 기타지급1                           */
    tmo_OTHER_PY2          := 0  ;    //* 기타지급2                           */
    tmo_TEEN_FEE           := 0  ;    //* 중고학자금                          */
    tmo_UNIV_SPRT          := 0  ;    //* 대학학비보조                        */
    tmo_PRMT_ALW           := 0  ;    //* 업무보조비                          */
    tmo_HOLI_ALW           := 0  ;    //* 휴일근무수당                        */
    tmo_OT_ALW             := 0  ;    //* 시간외수당                          */
    tmo_NGT_ALW            := 0  ;    //* 야간근무수당                        */
    tmo_NNGT_ALW           := 0  ;    //* 통상야근수당                        */
    tmo_PTM_PTMPY          := 0  ;    //* 시간제시간급                        */
    tmo_PTM_OTPY           := 0  ;    //* 시간제ＯＴ수당                      */
    tmo_BNS                := 0  ;    //* 상여금                              */
    tmo_SPC_BNS            := 0  ;    //* 특별상여금                          */
    tmo_PTRAIN_MN          := 0  ;    //* 체력단련비                          */
    tmo_ATT_ALW            := 0  ;    //* 정근수당                            */
    tmo_INCNTIV            := 0  ;    //* 성과급                              */
    tmo_NOREST_ALW         := 0  ;    //* 연월차수당                          */
    tmo_ONWTCH_MN          := 0  ;    //* 당직비                              */
    tmo_TVAC_BON           := 0  ;    //* 명절휴가비                          */
    tmo_RSRCH_ALW          := 0  ;    //* 연구보조비                          */
    tmo_NT_TEACH_S         := 0  ;    //* 국고교원보조                        */
    tmo_FX_EDU_S           := 0  ;    //* 정액교육지원비                      */
    tmo_TEXT_RSRCH         := 0  ;    //* 교재연구비                          */
    tmo_PROF_RSRCH         := 0  ;    //* 교수직연구비                        */
    tmo_PROF_DENBN         := 0  ;    //* 교수직치과성과급                    */
    tmo_TVAC_WKALW         := 0  ;    //* 명절근무수당                        */
    tmo_SP_C_ALW           := 0  ;    //* 별정직책수당                        */
    tmo_SP_P_ALW           := 0  ;    //* 별정업무보조수당                    */
    tmo_SP_E_ALW           := 0  ;    //* 별정전문직수당                      */
    tmo_NORMAL_SAL         := 0  ;    //* 통상임금                            */
end;


end.
