unit gbb_p_ja_01;

{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 연월차수당 계산처리                                 |
|    3. PROGRAM    명  : 연월차수당 계산                                     |
|    4. PROGRAM    ID  : gbn_p_01.pc                                         |
|    5. 작   성    일  : 1999.11.03              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbn_p_01.def                             |
*****************************************************************************/}

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;

var
     PAY_YYYY  : String     ;     ///*  급여작업년    YYYY               */
     PAY_YM    : String      ;    ///*  급여작업년월  YYYYMM             */
     PAY_MM    : String      ;    ///*  급여작업월    MM                 */

     ID_CALC   : String      ;    ///*  급여계산자 개인번호              */
     ROW_CNT   : String      ;    ///*  급여계산자 해당 인원수           */
     ID_WK     : String      ;    ///*  급여작업자 개인번호              */

     i_NTMP1   : LongInt    ;      ///*  interger temp                    */
     i_NTMP2   : LongInt    ;      ///*  interger temp                    */

     I_ITEM_LIST : Variant;

     i_CALC_CNT  : Integer  ;     ///* 급여계산작업 인원체크 변수 - 전체삭제,부분삭제시 필요 */
     m_Memo    : TMemo;


     Function gbb_calc01_ja_proc( ipay_dt   ,
                                  iROW_CNT  : String;
                                  ITEM_LIST : Variant;
                                  iid_wk    : String;
                                  mMemo     : TMemo ): Double;

     Procedure clear_all_variables_gbb;
     Function  calc_s_welfare : LongInt;

     procedure fn_calc_s_welfare;

     function fn_update_welfare_ja(): Integer;
     function update_gbpywelm_n(): Integer; //* 월별급여/상여 table  */


implementation

uses GBDMT, GBPYWELM, comfunc, mUtils, Math, pay;


Function gbb_calc01_ja_proc( ipay_dt   ,
                             iROW_CNT  : String;
                             ITEM_LIST : Variant;
                             iid_wk    : String;
                             mMemo     : TMemo ): Double;
var
  i, count  : Integer;
  fail_sum  : Double;
begin

   fail_sum := 0;

   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;
   Query1.LockType :=  ltBatchOptimistic;
   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   Query2.LockType :=  ltBatchOptimistic;
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   Query3.LockType :=  ltBatchOptimistic;


   i_CALC_CNT := 0; ///* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

   PAY_DT      := ipay_dt;

   ROW_CNT     := iROW_CNT;
   ID_WK       := iid_wk;
   I_ITEM_LIST := ITEM_LIST;
   m_Memo      := mMemo;


   ///* 급여계산에 사용되는 변수를 모두 지운다 */
   clear_all_variables_gbb;

   count := StrToInt(ROW_CNT);

   if ( count > 0  ) then ///**일부 계산**/
   begin
      ///* 개인번호 갯수 만큼 루프를 돌린다 */
      for i := 0  to count - 1 do
      begin
         ID_CALC := Copy(I_ITEM_LIST[i], 1, 7);  //작업할 개인번호*/
         ///*----------------------------------------------------------------*
         //*  연월차 계산 MAIN 모듈                                          *
         //*----------------------------------------------------------------*/
         i_CALC_CNT := count; ///*부분계산이면 i_CALC_CNT가 0보다 커진다.*/

         fail_sum := fail_sum + calc_s_welfare;
      end;
   end
   else ///**전체 계산**/
   begin
      ID_CALC  := '';   ///*    개인번호 clear      */

      if clear_exist_total_data() = 0 then
         exit;

      fail_sum := calc_s_welfare;
   end;
   Result :=  fail_sum ;
end;

///*----------------------------------------------------------------------------*
// *    연월차 계산                                                             *
// *----------------------------------------------------------------------------*/
Function calc_s_welfare : LongInt;
var
    i_sum    : Integer;
    fail_cnt : LongInt;
begin
   i_sum    := 0 ;
   fail_cnt := 0;
   i_sum := fn_get_workid();

   if  ( i_sum = 0 ) then  ///*  급여계산 대상자가 없다면  */
       Result := 0;

    ///*-----------------------------------------------------------------------
     //급여기본정보 TABLE을 읽는다.
    //-------------------------------------------------------------------------*/
    with Query1 do
    begin
         Sql.Clear;
         Sql.Add('  SELECT ID             tsb_ID          ,       /*개인번호                */ ');
         Sql.Add('         YR             tsb_YR          ,       /*작업년도                */ ');
         Sql.Add('         IN_DTE         tsb_IN_DTE      ,       /*입사일                  */ ');
         Sql.Add('         AMT_B          tsb_AMT_B       ,       /*기본금                  */ ');
         Sql.Add('         AMT_A          tsb_AMT_A       ,       /*추가금                  */ ');
         Sql.Add('         USE_AMT        tsb_USE_AMT     ,       /*사용액                  */ ');
         Sql.Add('         END_CLS        tsb_END_CLS             /*마감여부                */ ');
         Sql.Add('   FROM GBPYWELM                                                             ');
         Sql.Add('  WHERE 1        =   1                                                       ');
         Sql.Add('    AND LEN(ID)  =   7                                                       ');
         if Trim(ID_CALC) <> '' then
         Sql.Add('    AND  ID  =  ISNULL(' + '''' + Trim(ID_CALC) + ''', ID )                  ');
         Sql.Add('  ORDER BY ID                                                                ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
    end;

    Query1.First;
    while Not Query1.Eof do
    begin
        ///* 계산에 사용되는 변수를 모두지운다. */
        clear_all_variables_gbb;

        clear_all_variables();

        tsb_ID       := Query1.FieldByName('tsb_ID').AsString;
        tsb_YR       := Query1.FieldByName('tsb_YR').AsString;
        tsb_IN_DTE   := Query1.FieldByName('tsb_IN_DTE').AsString;
        tsb_AMT_B    := Query1.FieldByName('tsb_AMT_B').AsInteger;
        tsb_AMT_A    := Query1.FieldByName('tsb_AMT_A').AsInteger;
        tsb_USE_AMT  := Query1.FieldByName('tsb_USE_AMT').AsInteger;
        tsb_C_DTE    := PAY_DT;
        tsb_END_CLS  := Query1.FieldByName('tsb_END_CLS').AsString;

        ///* 마감처리가 되었는지 여부판단 */
        if( Trim(tsb_END_CLS) = 'Y' ) then
        begin
            continue;
        end;

        fn_calc_s_welfare;

        {/*  고용보험 계산에 포함되는 지급금액을 모두 더하고, 고용보험료,등급을 계산한다.
        tmo_EMP_INS  = fn_get_emp();******/ }
//        tsb_EMP_INS := fn_get_emp_ja_sa(tsb_USE_AMT - tsb_E_USE_AMT);

        if ( fn_update_welfare_ja() = 1 ) then   ///*계산내역 저장. 성공값은 + 시킨다.*/
            fail_cnt := fail_cnt + 1;
        Application.ProcessMessages;
        Query1.next;
    end;  ///* end of while- 모든 해당직원의 연월차를 계산한다. */

    Result := fail_cnt;
end;


procedure fn_calc_s_welfare;
const
  E_MM = '12';
  C_MM = '07';
var
  M_WFARE: Integer;
begin
   tsb_E_USE_AMT := 0;

   if tsb_AMT_B + tsb_AMT_A < tsb_USE_AMT then
      tsb_E_USE_AMT := tsb_USE_AMT - (tsb_AMT_B + tsb_AMT_A);

   if Copy(tsb_C_DTE,5,2) < E_MM then
   begin
      if Copy(tsb_IN_DTE,1,4) = Copy(tsb_C_DTE,1,4) then
      begin
         if Copy(tsb_IN_DTE, 5,2) < C_MM then
         begin
            M_WFARE := tsb_AMT_B + tsb_AMT_A;
            M_WFARE := Ceil(M_WFARE / StrToIntDef(E_MM, 0));
            M_WFARE := M_WFARE * (StrToIntDef(Copy(tsb_IN_DTE,5,2),0) - StrToIntDef(Copy(tsb_C_DTE,5,2),0));

            tsb_E_USE_AMT := tsb_USE_AMT - M_WFARE;
         end;
      end
      else if Copy(tsb_IN_DTE,1,4) < Copy(tsb_C_DTE,1,4) then
      begin
         M_WFARE := tsb_AMT_B + tsb_AMT_A;
         M_WFARE := Ceil(M_WFARE / StrToIntDef(E_MM, 0));
         M_WFARE := M_WFARE * StrToIntDef(Copy(tsb_C_DTE, 5, 2),0);

         if tsb_USE_AMT > M_WFARE then
            tsb_E_USE_AMT := tsb_USE_AMT - M_WFARE;
      end;
   end;

end;

function fn_update_welfare_ja(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    wRc := begin_work(wADOQuery);

    update_gbpywelm_n(); //* 월별급여/상여 table  */


    if (g_error = TRUE) then
    begin
        rollback_work(wADOQuery);
        wADOQuery.Destroy;
        Result := FAILURE;
    end
    else
    begin
        commit_work(wADOQuery);
        wADOQuery.Destroy;
        Result := SUCCESS;
    end;
end;


function update_gbpywelm_n(): Integer; //* 월별급여/상여 table  */
var
  i_return: Integer;
  wADOQuery: TADOQuery;
  sSql: string;
  wRc: Integer;
begin
   Result := 0;
   i_return := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   wRc := begin_work(wADOQuery);
   sSql := 'UPDATE GBPYWELM SET             ' +
           '    E_USE_AMT = '   + IntToStr(tsb_E_USE_AMT)        + ',    ' +
           '    C_DTE     = ''' + PAY_DT                         + ''',  ' +
//           '    EMP_INS   = '   + IntToStr(tsb_EMP_INS)          + ',    ' +
           '    EDIT_DTE  = CONVERT(CHAR(8),GETDATE(),112),              ' +
           '    EDIT_ID   = ''' + ID_WK                          + '''   ' +
           'WHERE ID      = ''' + tsb_ID                         + '''   ' +
           '  AND YR      = ''' + tsb_YR                         + '''   ';

   //GB2100S.Memo2.Lines.Add(ssql);
    with wADOQuery do
    begin
        try
            Sql.Clear;
            Sql.Add(sSql);
            ExecSql;
            commit_work(wADOQuery);
            wADOQuery.Destroy;

        except
            on E: Exception do
            begin
                g_error := TRUE;
                wRc := rollback_work(wADOQuery);
                wADOQuery.Destroy;
                ShowMessage('선택적복지 데이터 DB저장 error' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
end;

///*----------------------------------------------------------------------------*
// *    사용되는 변수를 모두지운다                                              *
// *----------------------------------------------------------------------------*/
Procedure clear_all_variables_gbb;
begin
    i_NTMP1 := 0;
    i_NTMP2 := 0;
end;

end.
