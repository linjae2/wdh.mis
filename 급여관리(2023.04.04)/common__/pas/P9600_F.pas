(*/*****************************************************************************
|   SYSTEM 명      : 급여관리                                             |
|   SUB-SYSTEM 명  : 교원공제관리                                         |
|   PROGRAM    ID  : gbt_p_01.pc                                          |
|   작   성    일  : 1999.09.10              작 성 자 :                   |
|   1 차 수 정 일  :                         수 정 자 :                   |
|   환         경  : DEC, UNIX, Entera, Oracle                            |
|   Make File      : Makefile / gbt_p_01.def                              |
*****************************************************************************/ *)
unit P9600_F;

interface
uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables, SERPCOMM,ADODB;


var
     I_JIGUB_ILSU : double;
     fail_cnt  : Integer;
     m_Pay_Ym,m_Work_Id,m_Id : String;
     m_Row_Cnt : integer;
     m_Item_List : Variant;
     m_NM,m_SSN,m_BD_CLS,m_MEMBER_NO : String;
     m_REQ_MONY,m_DED_MONY : Double;
(*/*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 교원공제관리                                         |
|   3. PROGRAM    명  : 교원공제 파일  일괄 Upload                           |
|   4. PROGRAM    ID  : gbt_p_01.pc                                          |
|   5. 작   성    일  : 1999.09.10              작 성 자 :                   |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbt_p_01.def                              |
*****************************************************************************/ *)
     Procedure P9600_9601_CALC01_PROCEDURE( I_PAY_YM : String ;
                                            I_ROW_CNT : Integer ;
                                            I_ITEM_LIST : Variant ;
                                            I_WORK_ID : String );

     Procedure Procedure_Insert_GBTEATMT(nRow : Integer ; n_StringList : Variant ; n_sWorkID : String);
     Procedure Procedure_Calc_GBTEADDT;
                                            
(*/*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 교원공제관리                                         |
|   3. PROGRAM    명  : 월별급여의 교원공제사항을 교원공제테이블로 이관      |
|   4. PROGRAM    ID  : gbt_p_02.pc                                          |
|   5. 작   성    일  : 1999.09.11              작 성 자 :                   |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbt_p_01.def                              |
*****************************************************************************/*)
     Procedure  P9600_9602_CALC01_PROCEDURE( I_PAY_YM ,
                                             I_WORK_ID : String );
     ///*----------------------------------------------------------------------------*
     ///*   월별급여의 해당 data를 읽어서 교원공제관리용 테이블에 insert             *
     ///*----------------------------------------------------------------------------*/
     Procedure  Procedure_Export_GBMOSALT;

(*/*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 교원공제관리                                         |
|   3. PROGRAM    명  : 보라매 공제 파일 일괄 Upload                         |
|   4. PROGRAM    ID  : gbt_p_03.pc                                          |
|   5. 작   성    일  : 1999.09.14              작 성 자 :                   |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbt_p_01.def                              |
*****************************************************************************/*)
     Procedure  P9600_9603_CALC01_PROCEDURE( I_PAY_YM  : String ;
                                             I_ROW_CNT : Integer ;
                                             I_ITEM_LIST : Variant ;
                                             I_WORK_ID : String );

     Procedure Update_GBTEADDT(m_Item_List : Variant);


implementation

uses GBDMT, mUtils;

(*/*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 교원공제관리                                         |
|   3. PROGRAM    명  : 교원공제 파일  일괄 Upload                           |
|   4. PROGRAM    ID  : gbt_p_01.pc                                          |
|   5. 작   성    일  : 1999.09.10              작 성 자 :                   |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbt_p_01.def                              |
*****************************************************************************/ *)
Procedure P9600_9601_CALC01_PROCEDURE( I_PAY_YM : String ;
                                       I_ROW_CNT : Integer ;
                                       I_ITEM_LIST : Variant ;
                                       I_WORK_ID : String );
var  i : integer;
begin
     m_Pay_Ym  :=  I_PAY_YM;
     m_Row_Cnt :=  I_ROW_CNT;
     m_Work_Id :=  I_WORK_ID;

    //if ( fn_del_exist_data() = False ) then
    //    return ( fail_code ) ;

    ///* 일괄처리 갯수 만큼 루프를 돌린다 */
    for i := 0  to I_ROW_CNT  do
    begin
        Procedure_Insert_GBTEATMT( i + 1, I_ITEM_LIST, I_WORK_ID );
    end;

    (* /*----------------------------------------------------------------------------*
     *     중복되는 금액 등을 계산하여                                            *
     *     교원공제관리용 테이블에 insert                                         *
     *----------------------------------------------------------------------------*/*)
    Procedure_Calc_GBTEADDT;
end;

Procedure Procedure_Insert_GBTEATMT(nRow : Integer ; n_StringList : Variant ; n_sWorkID : String);
begin
     m_NM         :=   Trim(Copy(n_StringList,1,10 ));
     m_SSN        :=   Trim(Copy(n_StringList,11,13));
     m_BD_CLS     :=   Trim(Copy(n_StringList,42,2));
     m_MEMBER_NO  :=   Trim(Copy(n_StringList,33,6));
     m_REQ_MONY   :=   StrToFloat(Trim(Copy(n_StringList,44,8)));

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
///*-----------------------------------------------------------------------
//    교원공제데이터 저장 테이블 insert
//-------------------------------------------------------------------------*/
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('   INSERT INTO GBTEATMT (                            ');
          Sql.Add('                     PY_YM      ,/* 년월         */  ');
          Sql.Add('                     SEQ        ,/* 일련번호     */  ');
          Sql.Add('                     NM         ,/* 성명         */  ');
          Sql.Add('                     SSN        ,/* 주민번호     */  ');
          Sql.Add('                     BD_CLS     ,/* 부담금액구분 */  ');
          Sql.Add('                     MEMBER_NO  ,/* 회원번호     */  ');
          Sql.Add('                     REQ_MONY   ,/* 의뢰금       */  ');
          Sql.Add('                     EDIT_DT    ,                    ');
          Sql.Add('                     EDIT_ID  )                      ');
          Sql.Add('              VALUES (                               ');
          Sql.Add('                     ' + '''' + m_Pay_Ym      + '''  , ');
          Sql.Add('                     ' + '''' + IntToStr(nRow) + '''  , ');
          Sql.Add('                     ' + '''' + m_NM          + '''  , ');
          Sql.Add('                     ' + '''' + m_SSN         + '''  , ');
          Sql.Add('                     ' + '''' + m_BD_CLS      + '''  , ');
          Sql.Add('                     ' + '''' + m_MEMBER_NO   + '''  , ');
          Sql.Add('                     ' + FloatToStr(m_REQ_MONY) + '   ,   ');
          Sql.Add('                     CONVERT(CHAR(8),GETDATE(),112), ');
          Sql.Add('                     ' + '''' + m_Work_ID + '''  ');
          ExecSql;
     end;
     Query1.Close;
     Query1.Free;
end;


(* /*----------------------------------------------------------------------------*
*     중복되는 금액 등을 계산하여                                            *
*     교원공제관리용 테이블에 insert                                         *
*----------------------------------------------------------------------------*/*)
Procedure Procedure_Calc_GBTEADDT ;
begin
///*-----------------------------------------------------------------------
//    먼저 교원공제data저장용 TABLE을 읽는다.
//-------------------------------------------------------------------------*/
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query4 := TADOQuery.Create(Application);
     Query4.Connection := GBDMS.ADOConnection1;

     with Query1 do
     begin
          Sql.Clear;
          Sql.Add(' SELECT  SSN,  NM, BD_CLS, MEMBER_NO, SUM(REQ_MONY)  REQ_MONY   FROM GBTEATMT ');
          Sql.Add('  WHERE PY_YM = ' + '''' + m_Pay_Ym + '''  ');
          Sql.Add('  GROUP BY SSN, NM, BD_CLS, MEMBER_NO ');
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          m_SSN :=  Query1.FieldByName('SSN').AsString;
          m_NM  :=  Query1.FieldByName('NM').AsString;
          m_BD_CLS := Query1.FieldByName('BD_CLS').AsString;
          m_MEMBER_NO := Query1.FieldByName('MEMBER_NO').AsString;
          m_REQ_MONY := Query1.FieldByName('REQ_MONY').AsFloat;

          While Not Query1.Eof do
          begin
               with Query2 do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT COUNT(ID) NCOUNT FROM GBSALBCT ');
                    Sql.Add(' WHERE SSN = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + ''' ');
                    Sql.Add('   AND JOBTYPE1_CD IN (''1'',''3'') ');
                    Open;
               end;

               ///* 같은 주민번호로 개인번호가 여러개일때 */
               if ( Query2.FieldByName('NCOUNT').AsInteger > 1 )   then //
               begin
                    with Query3 do
                    begin
                         Sql.Clear;
                         Sql.Add(' SELECT ID FROM GBSALBCT ');
                         Sql.Add(' WHERE SSN = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + ''' ');
                         Sql.Add('   AND JOBTYPE1_CD IN (''1'',''3'') ');
                         Sql.Add('   AND ISNULL(RET_DT, CONVERT(8),GETDATE(),112)) ');
                         Sql.Add('       = ( SELECT MAX(ISNULL(RET_DT,CONVERT(CHAR(8),GETDATE(),112))) ');
                         Sql.Add('           FROM GBSALBCT  WHERE SSN = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + ''' )');
                         Open;
                    end;
                    m_Id :=  Query3.FieldByName('ID').AsString;
               end
               else if ( Query2.FieldByName('NCOUNT').AsInteger = 1 )  then ///*개인번호가 1개 있다면*/
               begin
                    with Query3 do
                    begin
                         Sql.Clear;
                         Sql.Add(' SELECT ID FROM GBSALBCT ');
                         Sql.Add(' WHERE SSN = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + ''' ');
                         Sql.Add('   AND JOBTYPE1_CD IN (''1'',''3'') ');
                         Open;
                    end;
                    m_Id :=  Query3.FieldByName('ID').AsString;
               end;

               with Query4 do
               begin
                    Sql.Clear;
                    Sql.Add('  INSERT INTO GBTEADDT ( PY_YM,  SSN, BD_CLS, ID, MEMBER_NO, REQ_MONY,  ');
                    Sql.Add('       EDIT_DT, EDIT_ID  ) ');
                    Sql.Add('  VALUES (                 ');
                    Sql.Add('       ' + '''' + m_Pay_Ym + ''',');
                    Sql.Add('       ' + '''' + m_SSN + ''' ,');
                    Sql.Add('       ' + '''' + m_BD_CLS + ''' ,');
                    Sql.Add('       ' + '''' + m_Id + ''' ,');
                    Sql.Add('       ' + '''' + m_MEMBER_NO + ''' , ');
                    Sql.Add('       ' + FloatToStr(m_REQ_MONY) + ' , ');
                    Sql.Add('       CONVERT(CHAR(8),GETDATE(),112) ');
                    Sql.Add('       ' + '''' + m_Work_Id + '''  )');                         ///*      수정자                  */
                    ExecSql;
               end;
          end; ///* end of while- 모든 직원의 교원공제금 합계내역을 계산한다. */
     end;
     Query1.Close;
     Query2.Close;
     Query3.Close;
     Query4.Close;
     Query1.Free;
     Query2.Free;
     Query3.Free;
     Query4.Free;
end;


(*/*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 교원공제관리                                         |
|   3. PROGRAM    명  : 월별급여의 교원공제사항을 교원공제테이블로 이관      |
|   4. PROGRAM    ID  : gbt_p_02.pc                                          |
|   5. 작   성    일  : 1999.09.11              작 성 자 :                   |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbt_p_01.def                              |
*****************************************************************************/*)
Procedure  P9600_9602_CALC01_PROCEDURE( I_PAY_YM ,
                                        I_WORK_ID : String );
begin
     m_Pay_Ym :=  I_PAY_YM;
     m_Work_Id := I_WORK_ID;

    Procedure_Export_GBMOSALT;


    ///* 월별급여가 없는 등의 이유로 차액이 비정상적인 DATA를 거른다. */
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add(' UPDATE GBTEADDT SET ');
          Sql.Add('    DIF_MONY = REQ_MONY - DED_MONY ');
          Sql.Add(' WHERE DIF_MONY != (REQ_MONY - DED_MONY) ');
          ExecSql;
     end;
     Query1.Close;
     Query1.Free;
end;


///*----------------------------------------------------------------------------*
// *   월별급여의 해당 data를 읽어서 교원공제관리용 테이블에 insert             *
// *----------------------------------------------------------------------------*/
Procedure  Procedure_Export_GBMOSALT;
begin
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;

     with Query1 do
     begin
          Sql.Clear;
          Sql.Add(' SELECT  ID,  SSN, SUM(ISNULL(TEACH_MN,0)) TEACH_MN, SUM(ISNULL(TEACH_LND,0)) TEACH_LND  FROM GBMOSALT ');
          Sql.Add('  WHERE SUBSTRING(PY_DT,1,6) = ' + '''' + m_Pay_Ym + '''  ');
          Sql.Add('    AND ( TEACH_MN  > 0 OR TEACH_LND > 0 ) ');
          Sql.Add('  GROUP BY ID, SSN ');
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          while Not Query1.Eof do
          begin
               //* 교원공제 장기급여 금액이 있다면 */
               if ( Query1.FieldByName('TEACH_MN').AsFloat > 0 ) then
               begin
                    Try
                         with Query2 do
                         begin
                              Sql.Clear;
                              Sql.Add(' UPDATE GBTEADDT  SET ');
                              Sql.Add('    DED_MONY = ' + Query1.FieldByName('TEACH_MN').AsString + ',    ');
                              Sql.Add('    DIF_MONY = REQ_MONY - ' + Query1.FieldByName('TEACH_MN').AsString + '   ');
                              Sql.Add(' WHERE PY_YM = ' + '''' + m_Pay_Ym + '''     ');
                              Sql.Add('   AND SSN   = ' + '''' + Query1.FieldByName('SSN').AsString  + '''    ');
                              Sql.Add('   AND ID    = ' + '''' + Query1.FieldByName('ID').AsString  + '''     ');
                              Sql.Add('   AND BD_CLS = ''01''     ');   ///* 부담구분이 장기급여인 레코드에 UPDATE */
                              ExecSql;
                         end;
                    Except
                         on E: Exception  do
                         begin
                              with Query2 do
                              begin
                                   Sql.Clear;
                                   Sql.Add(' INSERT INTO GBTEADDT ( ');
                                   Sql.Add('  PY_YM, SSN, BD_CLS, ID, REQ_MONY, DED_MONY, DIF_MONY  ) ');
                                   Sql.Add(' VALUES ( ');
                                   Sql.Add(' ' + '''' + m_Pay_Ym + ''' ,   ');
                                   Sql.Add(' ' + '''' + Trim(Query1.FieldByName('SSN').AsString)  + ''' , ');
                                   Sql.Add(' ''01'' ,    ');
                                   Sql.Add(' ' + '''' + Trim(Query1.FieldByName('ID').AsString)  + ''' ,  ');
                                   Sql.Add(' 0 ,    ');
                                   Sql.Add(' ' + Trim(Query1.FieldByName('TEACH_MN').AsString) + '   ,     ');
                                   Sql.Add(' ( 0 - ' + Trim(Query1.FieldByName('TEACH_MN').AsString) + ' ) ) ');
                                   ExecSql;
                              end;
                         end;
                    end;
               end
               else ///*급여에서 공제하지 않았다면 의뢰금액을 차액으로 update한다. */
               begin
                    with Query2 do
                    begin
                         Sql.Clear;
                         Sql.Add(' UPDATE GBTEADDT  SET ');
                         Sql.Add('    DIF_MONY = REQ_MONY  ');
                         Sql.Add(' WHERE PY_YM = ' + '''' + Trim(m_Pay_Ym) + '''     ');
                         Sql.Add('   AND SSN   = ' + '''' + Trim(Query1.FieldByName('SSN').AsString)  + '''    ');
                         Sql.Add('   AND ID    = ' + '''' + Trim(Query1.FieldByName('ID').AsString)  + '''     ');
                         Sql.Add('   AND BD_CLS = ''01''     ');   ///* 부담구분이 장기급여인 레코드에 UPDATE */
                         ExecSql;
                    end;
               end;

               ///* 교원공제 대여( 대출금) 이 있다면 */
               if ( Query1.FieldByName('TEACH_LND').AsFloat > 0 ) then
               begin
                    Try
                         with Query2 do
                         begin
                              Sql.Clear;
                              Sql.Add(' UPDATE GBTEADDT  SET ');
                              Sql.Add('    DED_MONY = ' + Query1.FieldByName('TEACH_MN').AsString + ',    ');
                              Sql.Add('    DIF_MONY = REQ_MONY - ' + Query1.FieldByName('TEACH_MN').AsString + '   ');
                              Sql.Add(' WHERE PY_YM = ' + '''' + Trim(m_Pay_Ym) + '''     ');
                              Sql.Add('   AND SSN   = ' + '''' + Trim(Query1.FieldByName('SSN').AsString)  + '''    ');
                              Sql.Add('   AND ID    = ' + '''' + Trim(Query1.FieldByName('ID').AsString)  + '''     ');
                              Sql.Add('   AND BD_CLS = ''03''     ');   ///* 부담구분이 대여인 레코드에 UPDATE*/
                              ExecSql;
                         end;
                    Except
                          on E: Exception  do
                          begin
                              with Query2 do
                              begin
                                   Sql.Clear;
                                   Sql.Add(' INSERT INTO GBTEADDT ( ');
                                   Sql.Add('  PY_YM, SSN, BD_CLS, ID, REQ_MONY, DED_MONY, DIF_MONY  ) ');
                                   Sql.Add(' VALUES ( ');
                                   Sql.Add(' ' + '''' + Trim(m_Pay_Ym) + ''' ,   ');
                                   Sql.Add(' ' + '''' + Trim(Query1.FieldByName('SSN').AsString)  + ''' , ');
                                   Sql.Add(' ''01'' ,    ');
                                   Sql.Add(' ' + '''' + Trim(Query1.FieldByName('ID').AsString)  + ''' ,  ');
                                   Sql.Add(' 0 ,    ');
                                   Sql.Add(' ' + Trim(Query1.FieldByName('TEACH_MN').AsString) + '   ,     ');
                                   Sql.Add(' ( 0 - ' + Trim(Query1.FieldByName('TEACH_MN').AsString) + ' ) ) ');
                                   ExecSql;
                              end;
                          end;
                    end;
               end
               else ///*급여에서 공제하지 않았다면 의뢰금액을 차액으로 update한다. */
               begin
                    with Query2 do
                    begin
                         Sql.Clear;
                         Sql.Add(' UPDATE GBTEADDT  SET ');
                         Sql.Add('    DIF_MONY = REQ_MONY  ');
                         Sql.Add(' WHERE PY_YM = ' + '''' + Trim(m_Pay_Ym) + '''     ');
                         Sql.Add('   AND SSN   = ' + '''' + Trim(Query1.FieldByName('SSN').AsString)  + '''    ');
                         Sql.Add('   AND ID    = ' + '''' + Trim(Query1.FieldByName('ID').AsString)  + '''     ');
                         Sql.Add('   AND BD_CLS = ''03''     ');   ///* 부담구분이 대여인 레코드에 UPDATE*/
                         ExecSql;
                    end;
               end;
               Query1.Next;
          end;  ///* end of while- 모든 직원의 교원공제금 합계내역을 계산한다. */
     end;
     Query2.Close;
     Query2.Free;
     Query1.Close;
     Query1.Free;
end;



(*/*****************************************************************************
|   1. SYSTEM 명      : 급여관리                                             |
|   2. SUB-SYSTEM 명  : 교원공제관리                                         |
|   3. PROGRAM    명  : 보라매 공제 파일 일괄 Upload                         |
|   4. PROGRAM    ID  : gbt_p_03.pc                                          |
|   5. 작   성    일  : 1999.09.14              작 성 자 :                   |
|   6. 1 차 수 정 일  :                         수 정 자 :                   |
|   7. 환         경  : DEC, UNIX, Entera, Oracle                            |
|   8. Make File      : Makefile / gbt_p_01.def                              |
*****************************************************************************/*)
Procedure  P9600_9603_CALC01_PROCEDURE( I_PAY_YM  : String ;
                                        I_ROW_CNT : Integer ;
                                        I_ITEM_LIST : Variant ;
                                        I_WORK_ID : String );
var  i : integer;
begin
     m_Row_Cnt := I_ROW_CNT;
     m_Work_Id := I_WORK_ID;
     m_Pay_Ym :=  I_PAY_YM;

     For i := 0 to m_Row_Cnt do
     begin
          Update_GBTEADDT( I_ITEM_LIST );
     end;

end;

///*----------------------------------------------------------------------------*
// *     교원공제데이터 저장 테이블 insert                                      *
// *----------------------------------------------------------------------------*/
Procedure Update_GBTEADDT(m_Item_List : Variant);
begin
     m_ID        :=   Trim(Copy(m_Item_List,1,5 ));
     m_SSN       :=   Trim(Copy(m_Item_List,6,13 ));
     m_BD_CLS    :=   Trim(Copy(m_Item_List,19,2 ));
     m_DED_MONY  :=   StrToFloat(Trim(Copy(m_Item_List,21,9 )));
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;

     if ( m_BD_CLS = '01' ) then  ///* 부담금액구분이 장기급여 이라면 */
     begin
          with Query1 do
          begin
               Sql.Clear;
               Sql.Add(' UPDATE GBTEADDT SET  ');
               Sql.Add('   DED_MONY = ' + FloatToStr(m_DED_MONY) + ',  ');
               Sql.Add('   DIF_MONY = REQ_MONY - ' + FloatToStr(m_DED_MONY) + ', ');
               Sql.Add('   EDIT_DT  = CONVERT(CHAR(8),GETDATE(),112),   ');
               Sql.Add('   EDIT_ID  = ' + '''' + Trim(m_Work_Id) + '''   ');
               Sql.Add(' WHERE PY_YM = ' + '''' + Trim(m_Pay_Ym) + '''   ');
               Sql.Add('   AND SSN   = ' + '''' + Trim(m_SSN) + '''  ');
               Sql.Add('   AND ID    = ' + '''' + Trim(m_ID) + '''   ');
               Sql.Add('   AND BD_CLS = ''01''   ');  ///* 부담구분이 장기급여인 레코드에 UPDATE */
               ExecSql;
          end;
     end
     else  ///* 부담구분이 장기급여가 아니라면 = 대여  */
     begin
          with Query1 do
          begin
               Sql.Clear;
               Sql.Add(' UPDATE GBTEADDT SET  ');
               Sql.Add('   DED_MONY = ' + FloatToStr(m_DED_MONY) + ',  ');
               Sql.Add('   DIF_MONY = REQ_MONY - ' + FloatToStr(m_DED_MONY) + ', ');
               Sql.Add('   EDIT_DT  = CONVERT(CHAR(8),GETDATE(),112),   ');
               Sql.Add('   EDIT_ID  = ' + '''' + Trim(m_Work_Id) + '''   ');
               Sql.Add(' WHERE PY_YM = ' + '''' + Trim(m_Pay_Ym) + '''   ');
               Sql.Add('   AND SSN   = ' + '''' + Trim(m_SSN) + '''  ');
               Sql.Add('   AND ID    = ' + '''' + Trim(m_ID) + '''   ');
               Sql.Add('   AND BD_CLS = ''03''   ');  ///* 부담구분이 대여인 레코드에 UPDATE */
               ExecSql;
          end;
     end;
     Query1.Close;
     Query1.Free;
end;


end.
