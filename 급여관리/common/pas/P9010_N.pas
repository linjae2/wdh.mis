(*/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사호봉 이관작업                                   |
|    4. PROGRAM    ID  : gbb_p_03.pc                                         |
|    5. 작   성    일  : 1999.07.20              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, ORacle                           |
|    8. Make File      : Makefile / gbb_p_01.def gbb_p_01                    |
*****************************************************************************/*)
unit P9010_N;

interface

uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,
    SERPCOMM,ADODB;


var
     m_nNTMP1  : Integer;
     M_Month,m_Pay_Ym,m_WORk_Id,m_Id,m_sNTMP1,m_JobType1,m_Id_Calc : String;
     m_ListBox : TListBox;
     m_MemoBox : TMemo;
     m_msgString : String;
     m_Temp_Cnt,m_err_cnt,m_success_Cnt : Integer;
     m_temp_OT, m_temp_HOLI, m_temp_NGT, m_temp_NNGT, m_temp_TVAC, m_temp_CARRYOVER, m_temp_HOLITM : double;
     m_temp_LAZY_DAYS : Integer;

(*/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사호봉 이관작업                                   |
|    4. PROGRAM    ID  : gbb_p_03.pc                                         |
|    5. 작   성    일  : 1999.07.20              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, ORacle                           |
|    8. Make File      : Makefile / gbb_p_01.def gbb_p_01                    |
*****************************************************************************/ *)
     Procedure P9010_CALC01_PROCEDURE( I_PAY_YM  : String ;  {년월}
                                       I_WORK_ID : String ;
                                       I_LISTBOX : TListBox ;
                                       I_MEMO : TMemo);

     Procedure PUpdate_GBSALBCT_Hobong(m_NEW_PYSTEP,m_NP,m_ID,m_Work_ID : String);
     
(*/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사연월차 자료 이관작업                            |
|    4. PROGRAM    ID  : gbb_p_02.pc                                         |
|    5. 작   성    일  : 1999.09.16              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbb_p_01.def                             |
*****************************************************************************/*)
     Procedure P9020_CALC01_PROCEDURE( I_PAY_YM  : String ;  {년월}
                                       I_WORK_ID : String ;
                                       I_LISTBOX : TListBox ;
                                       I_MEMO : TMemo);
     ///************************************
     // 기존에 입력되어 있는 자료 삭제
     //***********************************/
     Function FDelete_Exist_GBNOREST : Boolean;


(*/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사특근자료 이관작업                               |
|    4. PROGRAM    ID  : gbb_p_01.pc                                         |
|    5. 작   성    일  : 1999.05.11              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbb_p_01.def gbb_p_01                    |
/*****************************************************************************/*)
     Procedure P9000_CALC01_PROCEDURE( I_PAY_YM   ,  {년월}
                                       I_PAY_G,
                                       I_JOBTYPE1 ,
                                       I_ID_CALC  ,
                                       I_WORK_ID : String ;
                                       I_LISTBOX : TListBox;
                                       I_MEMO : TMemo );

(*/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사근태자료 이관작업                               |
|    4. PROGRAM    ID  : gbb_p_01.pc                                         |
|    5. 작   성    일  : 1999.05.11              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbb_p_01.def gbb_p_01                    |
/*****************************************************************************/*)
     Procedure P9030_CALC01_PROCEDURE( I_PAY_YM   ,  {년월}
                                       I_JOBTYPE1 ,
                                       I_ID_CALC  ,
                                       I_WORK_ID : String ;
                                       I_LISTBOX : TListBox;
                                       I_MEMO : TMemo );


implementation

uses GBDMT;


Procedure P9010_CALC01_PROCEDURE( I_PAY_YM  : String ;  {년월}
                                  I_WORK_ID : String ;
                                  I_LISTBOX : TListBox ;
                                  I_MEMO : TMemo );
var  M_Month : String;
begin
     m_Temp_Cnt := 0;
     m_err_cnt := 0;
     m_success_Cnt := 0;
     m_Pay_Ym := Trim(I_PAY_YM);
     m_Work_Id  := Trim(I_WORK_ID);
     M_Month := Copy(I_PAY_YM,5,2);
     m_ListBox := I_LISTBOX;
     m_MemoBox := I_MEMO;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;

     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('SELECT ID                      ,       /*개인번호       */   ');
          Sql.Add('       NM                      ,       /*성명           */      ');
          Sql.Add('       DEPT_CD                 ,       /*부서           */      ');
          Sql.Add('       LTRIM(RTRIM(PYSTEP)) PYSTEP,    /*호봉           */      ');
          Sql.Add('       JOBTYPE_CD              ,       /*직종           */      ');
          Sql.Add('       POSRK_CD                ,       /*직급           */      ');
          Sql.Add('       JOB_CD                  ,       /*직무           */      ');
          Sql.Add('       IN_DTE                  ,       /*입사일자       */      ');
          Sql.Add('       PYSTEP_DTE              ,       /*호봉승급기준월 */      ');
          Sql.Add('       COST_UNT_CD                     /*책임회계단위   */      ');
          Sql.Add('  FROM GAINSAMT                                                 ');
          Sql.Add(' WHERE SUBSTRING( PYSTEP_DTE,5,2) = ' + '''' + M_Month + '''    ');
          Sql.Add('   AND PYSTEP_DTE <= ' + '''' + m_Pay_Ym + '''                  ');
          Sql.Add('   AND ( ( RET_DTE IS NULL ) OR                                 ');
          Sql.Add('         ( IN_DTE < ' + '''' + m_Pay_Ym + ''' + ''01'' AND RET_DTE > ' + '''' + m_Pay_Ym + ''' + ''01'') ');
          Sql.Add('       )                                                        ');
          Sql.Add('   AND LTRIM( RTRIM(JOBTYPE_CD)) IN ( ''13'',''17'',''45'',''80'',      ');
          Sql.Add('                        ''31'',''32'',''33'',''34'',''35'',''36'',''37'',''38'', ');
          Sql.Add('                        ''40'',''43'',''47'',''48'',            ');
          Sql.Add('                        ''71'',''72'',''73'',''74'',''75'',''76'',''77'',      ');
          Sql.Add('                        ''81'',''99'')                          ');
          Sql.Add('   AND ( ISNULL(LTRIM(RTRIM(ENTR_CLS_CD)), ''NIL'') NOT IN        ');
          Sql.Add('                          (''40'',''41'',''42'',''28'',''29'',  ');
          Sql.Add('                           ''30'',''31'',''32'',''33'',''48'',  ');
          Sql.Add('                           ''34'',''35'',''38'',''39'',''44'',  ');
          Sql.Add('                           ''45'',''61'',''62'')                ');
          Sql.Add('        OR                                                      ');
          Sql.Add('        ISNULL(LTRIM(RTRIM(ENTR_CLS_CD)), ''NIL'') IN             ');
          Sql.Add('                          (''40'',''41'',''42'',''28'',''29'',  ');
          Sql.Add('                           ''30'',''31'',''32'',''33'',''48'',  ');
          Sql.Add('                           ''34'',''35'',''38'',''39'',''44'',  ');
          Sql.Add('                           ''45'',''61'',''62'')                ');
          Sql.Add('       AND ( RET_DTE > ' + '''' + m_Pay_Ym + ''' + ''01'' )     ');
          Sql.Add('       )                                                        ');
          Sql.Add('ORDER BY JOBTYPE_CD, PYSTEP, ID                                 ');
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          with Query1 do
          begin
               First;
               While Not Eof do
               begin
                    with Query2 do
                    begin
                         Sql.Clear;
                         Sql.Add(' SELECT  JOBTYPE_CD, NEW_PYSTEP FROM  GBSALBCT ');
                         Sql.Add(' WHERE  ID = ' + '''' + Trim(Query1.FieldBYName('ID').AsString) + ''' ');
                         Open;
                    end;

                    if Query2.RecordCount > 0 then
                    begin
                         if   (Query2.FieldByName('JOBTYPE_CD').AsString =  '13')   or
                              (Query2.FieldByName('JOBTYPE_CD').AsString  = '17')  then
                                   m_nNTMP1 := m_nNTMP1 + 1   ///* 호봉을 증가시킨다*/

                         else if  (Query2.FieldByName('JOBTYPE_CD').AsString  = '31')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '32')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '33')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '34')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '35')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '36')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '37')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '38')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '40')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '43')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '47')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '48')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '71')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '72')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '73')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '74')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '75')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '76')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '77')   or
                                  (Query2.FieldByName('JOBTYPE_CD').AsString  = '81')  then
                                   m_nNTMP1 := m_nNTMP1 - 1;  /////* 호봉을 감소시킨다*/

                         //**-- 계산된 호봉이 10보다 작다면 앞에 '0'을 붙여줘야 한다. --**/
                         if ( m_nNTMP1 < 10 )  then
                              m_sNTMP1 := '0' + IntToStr(m_nNTMP1)
                         else
                              m_sNTMP1 := IntToStr(m_nNTMP1);

                         if ( Query1.FieldByName('PYSTEP').AsString =  m_sNTMP1) then
                         begin
                              {/* 일반직 급여기본정보에 저장  */}
                              PUpdate_GBSALBCT_Hobong(Query2.FieldByName('NEW_PYSTEP').AsString,
                                                      m_sNTMP1,
                                                      Query1.FieldByName('ID').AsString,
                                                      m_Work_Id);
                         end
                         else
                         begin
                              m_msgString := '';
                              m_msgString := Query1.FieldByName('ID').AsString + '-' + Query1.FieldByName('NM').AsString +
                                             '인사호봉(' + Query1.FieldByName('PYSTEP').AsString + ') 과 계산된 급여호봉 (' +
                                             m_sNTMP1 +  ' )이 차이가 있습니다.';
                              m_Err_Cnt := m_Err_Cnt + 1;

                              m_ListBox.Items.Add(m_msgString);
                              m_ListBox.Repaint;
                         end;
                    end;
                    m_Temp_Cnt := m_Temp_Cnt + 1;
                    Next;
               end;
          end;
          m_msgString := '';
          m_msgString :=  ' ★인사호봉 읽은 총건수 = ' + IntToStr(m_Temp_Cnt) + ', 저장성공= ' + IntToStr(m_success_Cnt) +
                          ', 저장실패 = ' + IntToStr(m_Err_Cnt) +  ' ★';
          m_ListBox.Items.Add(m_msgString);
          m_msgString :=  '인사호봉과 차이없이 급여기본정보의 호봉 수정 완료. → ' + IntToStr(m_success_Cnt) + ' 건';
          m_ListBox.Items.Add(m_msgString);
          m_ListBox.Repaint;
     end;
     Query1.Close;
     Query1.Free;
     Query2.Close;
     Query2.Free;
end;

Procedure PUpdate_GBSALBCT_Hobong(m_NEW_PYSTEP,m_NP,m_ID,m_Work_ID : String);
begin
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;

     with Query3 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  UPDATE GBSALBCT  SET        ');
               Sql.Add('      OLD_PYSTEP  = ' + '''' + Trim(m_NEW_PYSTEP) + '''  ,     /*구 호봉   */  ');
               Sql.Add('      NEW_PYSTEP  = ' + '''' + Trim(m_NP) + '''          ,     /*신규호봉 */   ');
               Sql.Add('      EDIT_DT     = CONVERT(CHAR(8),GETDATE(),112) ,  /* 수정일자    */  ');
               Sql.Add('      EDIT_ID     = ' + '''' + Trim(m_Work_ID) + '''  ');
               Sql.Add('  WHERE ID     =  ' + '''' + Trim(m_ID) + '''   ');
               ExecSql;
               m_success_Cnt := m_success_Cnt + 1;
               m_msgString := '';
               m_msgString := Query1.FieldByName('ID').AsString + '-' + Query1.FieldByName('NM').AsString + ' UPDATE OK !.';
               m_ListBox.Items.Add(m_msgString);
               m_ListBox.Repaint;
          Except
               on   E: Exception  do
               begin
                    m_Err_Cnt := m_Err_Cnt + 1;
                    m_msgString := '';
                    m_msgString := Query1.FieldByName('ID').AsString + '-' + Query1.FieldByName('NM').AsString + ' UPDATE Error !.';
                    m_ListBox.Items.Add(m_msgString);
                    m_ListBox.Repaint;
               end;
          end;
          Close;
          Free;
     end;
end;



Procedure P9020_CALC01_PROCEDURE( I_PAY_YM  : String ;  {년}
                                  I_WORK_ID : String ;
                                  I_LISTBOX : TListBox ;
                                  I_MEMO : TMemo);
var M_Month : String;                                  
begin
     m_Temp_Cnt := 0;
     m_err_cnt := 0;
     m_success_Cnt := 0;
     m_Pay_Ym := Trim(I_PAY_YM);
     m_Work_Id  := Trim(I_WORK_ID);
     M_Month := Copy(I_PAY_YM,5,2);
     m_ListBox := I_LISTBOX;
     m_MemoBox := I_MEMO;
     if FDelete_Exist_GBNOREST = False then
     begin
          m_msgString := '';
          m_msgString := 'ERROR 연월차테이블 삭제 실패. 전산실로 문의하십시요.';
          m_ListBox.Items.Add(m_msgString);
          m_ListBox.Repaint;
          exit;
     end;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;

     ///*----------------------------------------------------------------------------*
     //*  인사 연월차 자료 읽어오기                                                 *
     //*----------------------------------------------------------------------------*/
     with Query1 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  SELECT A.ID                      ,      /*개인번호          */  ');
               Sql.Add('         B.NM                      ,      /*성명              */  ');
               Sql.Add('         ISNULL( A.YMVAC_OCCR , 0 ) YMVAC_OCCR ,    /*발생월차          */  ');
               Sql.Add('         ISNULL( A.YRVAC_OCCR , 0 ) YRVAC_OCCR ,    /*발생연차          */  ');
               Sql.Add('         ISNULL( A.A_YRV_OCCR , 0 ) A_YRV_OCCR ,    /*발생누진차        */  ');

               Sql.Add('         ISNULL( A.CMVAC_OCCR , 0 ) CMVAC_OCCR ,    /*변경월차          */  ');  // 보존
               Sql.Add('         ISNULL( A.CRVAC_OCCR , 0 ) CRVAC_OCCR ,    /*발생연차          */  ');  // 누진
               Sql.Add('         ISNULL( A.C_YRV_OCCR , 0 ) C_YRV_OCCR ,    /*발생누진차        */  ');
               Sql.Add('         ISNULL(A.YMVAC_OCCR+A.YRVAC_OCCR+A.A_YRV_OCCR,0) - ISNULL(A.CMVAC_OCCR + A.CRVAC_OCCR,0) CBOAC_OCCR, ');

               Sql.Add('         ISNULL( A.PRVAC_OCCR , 0 ) PRVAC_OCCR ,    /*포상월차          */  ');
               Sql.Add('         ISNULL( A.YMVAC_USE  , 0 ) YMVAC_USE ,     /*사용월차          */  ');
               Sql.Add('         ISNULL( A.YRVAC_USE  , 0 ) YRVAC_USE ,     /*사용연차          */  ');
               Sql.Add('         ISNULL( A.A_YRV_USE  , 0 ) A_YRV_USE ,     /*사용누진차        */  ');
               Sql.Add('         ISNULL( A.YMVAC_PYDY , 0 ) YMVAC_PYDY ,    /*월차지급일수      */  ');
               Sql.Add('         ISNULL( A.YRVAC_PYDY , 0 ) YRVAC_PYDY ,    /*연차지급일수      */  ');
               Sql.Add('         ISNULL( A.A_YRV_PYDY , 0 ) A_YRV_PYDY ,    /*누진차지급일수    */  ');
               Sql.Add('         ISNULL( A.TIME       , 0 ) TIME            /*단시간 연월차근무시간  */  ');
               Sql.Add('  FROM GAPWKSTT A, GAINSAMT B                                     ');
               Sql.Add('  WHERE A.YR   = ' + '''' + Trim(m_Pay_Ym) + '''                  ');
               //Sql.Add('  WHERE A.YR   = ' + '''' + Trim(m_Pay_Ym) + '''                  ');
               Sql.Add('    AND A.ID   = B.ID                                             ');
               m_MemoBox.Text := '';
               m_MemoBox.Text := Sql.Text;
               Open;
          Except
               on E: Exception  do
               begin
                    m_msgString := '';
                    m_msgString := '연월차자료 조회 실패 !.';
                    m_ListBox.Items.Add(m_msgString);
                    m_ListBox.Repaint;
               end;
          end;
     end;

     if Query1.RecordCount > 0 then
     begin
          Query1.First;
          While Not Query1.Eof do
          begin
               ///*----------------------------------------------------------------------------*
               // *  급여 연월차테이블에 해당 직원의 연월차 자료를 insert하는 SECTION          *
               // *----------------------------------------------------------------------------*/
               with Query2 do
               begin
                    Try
                         Sql.Clear;
                         Sql.Add('   INSERT INTO GBNOREST (                           ');
                         Sql.Add('           ID             ,   /*개인번호          */');
                         Sql.Add('           YR             ,   /*년도              */');
                         Sql.Add('           YMVAC_OCCR     ,   /*발생월차          */');
                         Sql.Add('           YRVAC_OCCR     ,   /*발생연차          */');
                         Sql.Add('           A_YRV_OCCR     ,   /*발생누진차        */');        // 연차

                         Sql.Add('           CMVAC_OCCR     ,   /*발생월차          */');        // 누진
                         Sql.Add('           CRVAC_OCCR     ,   /*발생연차          */');        // 보존
                         Sql.Add('           C_YRV_OCCR     ,   /*발생누진차        */');
                         Sql.Add('           CBOAC_OCCR     ,   /*보존일수        */');

                         Sql.Add('           PRVAC_OCCR     ,   /*포상월차          */');
                         Sql.Add('           YMVAC_USE      ,   /*사용월차          */');
                         Sql.Add('           YRVAC_USE      ,   /*사용연차          */');        // 사용연차
                         Sql.Add('           A_YRV_USE      ,   /*사용누진차        */');
                         Sql.Add('           YMVAC_PYDY     ,   /*월차지급일수      */');
                         Sql.Add('           YRVAC_PYDY     ,   /*연차지급일수      */');        // 연차지급
                         Sql.Add('           A_YRV_PYDY     ,   /*누진차지급일수    */');
                         Sql.Add('           EDIT_DT        ,   /*누진차지급일수    */');
                         Sql.Add('           EDIT_ID        ,   /*누진차지급일수    */');
                         Sql.Add('           TIME               /*단시간 연월차시간수 */ ) ');
                         Sql.Add('   VALUES (                          ');
                         Sql.Add('           ' + '''' + Trim(Query1.FieldByName('ID').AsString) + ''' , ');
                         Sql.Add('           ' + '''' + Trim(m_Pay_Ym) + '''         , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('YMVAC_OCCR').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('YRVAC_OCCR').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('A_YRV_OCCR').AsInteger) + ' , ');

                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('CMVAC_OCCR').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('CRVAC_OCCR').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('C_YRV_OCCR').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('CBOAC_OCCR').AsInteger) + ' , ');

                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('PRVAC_OCCR').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('YMVAC_USE').AsInteger)  + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('YRVAC_USE').AsInteger)  + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('A_YRV_USE').AsInteger)  + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('YMVAC_PYDY').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('YRVAC_PYDY').AsInteger) + ' , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('A_YRV_PYDY').AsInteger) + ' , ');
                         Sql.Add('           CONVERT(CHAR(8),GETDATE(),112)  ,');
                         Sql.Add('           ' +  '''' + Trim(m_Work_Id) + '''  , ');
                         Sql.Add('           ' +  IntToStr(Query1.FieldByName('TIME').AsInteger) + ' ');
                         Sql.Add('   ) ');
                         m_MemoBox.Text := '';
                         m_MemoBox.Text := Sql.Text;
                         ExecSql;
                         m_msgString := '';
                         m_msgString := '★개인번호 < ' + Query1.FieldByName('ID').AsString + ' > 성명 <' + Query1.FieldByName('NM').AsString + '> - 연월차자료 Insert 성공!.';
                         m_ListBox.Items.Add(m_msgString);
                         m_ListBox.Repaint;
                    Except
                         on E: Exception  do
                         begin
                              m_msgString := '';
                              m_msgString := '★개인번호 < ' + Query1.FieldByName('ID').AsString + ' > 성명 <' + Query1.FieldByName('NM').AsString + '> - 연월차자료 Insert 실패!.';
                              m_ListBox.Items.Add(m_msgString);
                              m_ListBox.Repaint;
                         end;
                    end;
               end;
               Query1.Next;
          end;
     end;
     Query2.Close;
     Query2.Free;
     Query1.Close;
     Query1.Free;
end;



Function FDelete_Exist_GBNOREST : Boolean;
var  m_ResultValue : Boolean;
begin
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     with Query1 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  DELETE FROM GBNOREST ');
               Sql.Add('  WHERE   YR  = ' + '''' + Trim(m_Pay_Ym) + ''' ');
               ExecSql;
               m_ResultValue := True;
          Except
          on E: Exception  do
               begin
                    m_msgString := '';
                    m_msgString := '연월차자료(GBNOREST) 삭제오류';
                    m_ListBox.Items.Add(m_msgString);
                    m_ListBox.Repaint;
                    m_ResultValue := False;
               end;
          end;
     end;
     Query1.Close;
     Query1.Free;
     Result := m_ResultValue;
end;



(*/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사특근자료 이관작업                               |
|    4. PROGRAM    ID  : gbb_p_01.pc                                         |
|    5. 작   성    일  : 1999.05.11              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbb_p_01.def gbb_p_01                    |
/*****************************************************************************/*)
Procedure P9000_CALC01_PROCEDURE( I_PAY_YM   ,  {년월}
                                  I_PAY_G,
                                  I_JOBTYPE1 ,
                                  I_ID_CALC  ,
                                  I_WORK_ID : String ;
                                  I_LISTBOX : TListBox ;
                                  I_MEMO : TMemo );
begin
     m_Temp_Cnt     := 0;
     m_err_cnt      := 0;
     m_success_Cnt  := 0;
     m_Pay_Ym       := Trim(I_PAY_YM);
     m_Work_Id      := Trim(I_WORK_ID);
     M_Month        := Copy(I_PAY_YM,5,2);
     m_JobType1     := I_JOBTYPE1;
     m_Id_Calc      := I_ID_CALC;
     m_ListBox      := I_LISTBOX;
     m_MemoBox      := I_MEMO;
     m_temp_Cnt     := 0;
     m_temp_OT      := 0;
     m_temp_HOLI    := 0;
     m_temp_HOLITM  := 0;
     m_temp_NGT     := 0;
     m_temp_NNGT    := 0;
     m_temp_TVAC    := 0;
     m_temp_CARRYOVER := 0;


     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     with Query2 do
     begin
          Try
               Sql.Clear;
               Sql.Add('   UPDATE GBSALBCT SET              ');
               Sql.Add('       OT_HOL_WK   = 0, /*특근휴근일수         */   ');
               Sql.Add('       OT_OVR_TM   = 0,  /*특근시간외근무시간   */   ');
               Sql.Add('       OT_NGT_TM   = 0,  /*특근야간근무시간     */   ');
               Sql.Add('       OT_NORMAL   = 0, /*특근통상야근         */   ');
               Sql.Add('       OT_TM1      = 0,  /*특근명절근무시간     */   ');
               Sql.Add('       OT_TM3      = 0,  /*특근명절근무시간     */   ');
               Sql.Add('       OT_PTM_WTM  = 0,  ');
               Sql.Add('       OT_PTM_OTM  = 0,  ');
               Sql.Add('       OT_TM2      = 0  ');
               Sql.Add('   WHERE 1 = 1');
               Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(m_JOBTYPE1) + ''' ');
               ExecSql;
               m_msgString := '';
               m_msgString := '< 급여기본정보 특근사항 초기화 성공>';
               m_ListBox.Items.Add(m_msgString);
               m_ListBox.Repaint;
          Except
          on E: Exception  do
               begin
                    m_msgString := '';
                    m_msgString := '< 급여기본정보 특근사항 초기화  실패';
                    m_ListBox.Items.Add(m_msgString);
                    m_ListBox.Repaint;
               end;
          end;
     end;

     if ( m_JOBTYPE1 = '1' ) then // or ( m_JOBTYPE1 = '5' ) then  ///*-- 직종이 일반직 또는 단시간 II 이면 --*/
     begin
          with Query1 do
          begin
               Sql.Clear;
               Sql.Add(' SELECT ID                           ,       /*개인번호 */                                      ');
               Sql.Add('        SUM(CASE WHEN RTRIM(d.DateType) IS NOT NULL AND (d.CNT <> 0) THEN 1 ELSE 0 END) HOLCNT, '); // 휴일근무수
               Sql.Add('        SUM(CASE WHEN RTRIM(d.DateType) IS NOT NULL THEN d.CNT ELSE 0 END) HOLTIME,             '); // 휴일근무시간
               Sql.Add('        SUM(CASE WHEN RTRIM(d.DateType) IS NULL     THEN d.CNT ELSE 0 END) OVERTIME             '); // 시간외근무시간
               Sql.Add('   FROM                                                                                         ');
               Sql.Add('   (                                                                                            ');
               Sql.Add('       SELECT a.ID,                                                                             ');
               Sql.Add('              a.DTE,                                                                            ');
               Sql.Add('              CONVERT(INTEGER, ISNULL(RTRIM(a.OT_AMT), ''0'')) CNT,                             ');
               Sql.Add('              CASE WHEN RTRIM(c.holiday) IS NOT NULL THEN ''HO''                                ');
               Sql.Add('                   WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 1 THEN ''SU''                 ');
               Sql.Add('                   WHEN datepart(weekday, CONVERT(DATE, a.DTE)) = 7 THEN ''ST''                 ');
               Sql.Add('                   ELSE '''' END  DateType                                                      ');
               Sql.Add('         FROM GASPWRKTJ a,                                                                      ');
               Sql.Add('              sdh_ocs..coholymt c                                                               ');
//               Sql.Add('        WHERE SUBSTRING(a.DTE, 1, 6) = ''' + Trim(m_Pay_Ym) + '''                                 ');
               Sql.Add('        WHERE a.DESTMM = ''' + Trim(m_Pay_Ym) + '''                                             ');
               Sql.Add('          AND a.DTE *= CONVERT(VARCHAR(8), c.holiday, 112)                                      ');
               if Trim(m_Id_Calc) <> '' then
               Sql.Add('          AND ID  = ISNULL( ' + '''' + Trim(m_Id_Calc) + ''', ID )                              ');
               Sql.Add('   ) d                                                                                          ');
               Sql.Add(' GROUP BY ID                                                                                    ');
               Sql.Add(' ORDER BY ID                                                                                    ');

               m_MemoBox.Text := '';
               m_MemoBox.Text := Sql.Text;
               Open;

          end;
          if Query1.RecordCount > 0 then
          begin
               Query1.First;
               While Not Query1.Eof do
               begin
                    m_temp_Cnt       := m_temp_Cnt    + 1;                                       ///* 인사특근자료 읽은 갯수를 1씩 증가시킴  */
                    m_temp_OT        := m_temp_OT     + Query1.FieldByName('OVERTIME').AsFloat;  ///* 시간외 근무시간(OT)
                       ///* 인사특근자료의 시간외  시간을 증가시킴 */
                    m_temp_HOLI      := m_temp_HOLI   + Query1.FieldByName('HOLCNT').AsFloat ;   ///* HOLI 휴일근무일수  인사특근자료의 휴일    시간을 증가시킴 */
                    m_temp_HOLITM    := m_temp_HOLITM + Query1.FieldByName('HOLTIME').AsFloat  ; ///* HOLITIME 휴일근무시간 인사특근자료의 휴일    시간을 증가시킴 */
                    m_temp_NGT       := 0 ;
                    m_temp_NNGT      := 0 ;                                                    ///* 인사특근자료의 통상야근시간을 증가시킴 */
                    m_temp_TVAC      := 0 ;                                                    ///* 인사특근자료의 명절근무시간을 증가시킴 */
                    m_temp_CARRYOVER := 0 ;                                                    ///* 인사특근자료의 명절근무시간을 증가시킴 */

                    with Query2 do
                    begin
                         Try
                              Sql.Clear;
                              Sql.Add('   UPDATE GBSALBCT SET              ');
                              Sql.Add('       OT_HOL_WK   = ' + Query1.FieldByName('HOLCNT').AsString   + ', /*특근휴근일수         */   ');
                              Sql.Add('       OT_OVR_TM   = ' + Query1.FieldByName('OVERTIME').AsString + ', /*특근시간외근무시간   */   ');
                              Sql.Add('       OT_HOL_TM   = ' + Query1.FieldByName('HOLTIME').AsString  + ', /*특근휴일근무시간     */   ');
                              Sql.Add('       OT_NGT_TM   = ' + '0'                                     + ', /*특근휴일근무시간     */   ');
                              Sql.Add('       OT_NORMAL   = ' + '0'                                     + ', /*특근통상야근         */   ');
                              Sql.Add('       OT_TM1      = ' + '0'                                     + ', /*특근명절근무시간     */   ');
                              Sql.Add('       OT_TM3      = ' + '0'                                     + '  /*특근명절근무시간     */   ');
                              Sql.Add('   WHERE ID     =  ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''  ');
                              m_MemoBox.Text := '';
                              m_MemoBox.Text := Sql.Text;
                              ExecSql;

                              Sql.Clear;
                              Sql.Add('   UPDATE GASPWRKTJ SET              ');
                              Sql.Add('      IN_FLAG   = ''Y''             ');
                              Sql.Add('   WHERE ID      =  ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''  ');
                              Sql.Add('     AND DESTMM  = ''' + Trim(m_Pay_Ym) + ''' ');
                              m_MemoBox.Text := '';
                              m_MemoBox.Text := Sql.Text;
                              ExecSql;


                              m_msgString := '';
                              m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 일반직의 급여기본정보 update 성공';
                              m_ListBox.Items.Add(m_msgString);
                              m_ListBox.Repaint;
                              m_success_Cnt := m_success_Cnt + 1;
                         Except
                         on E: Exception  do
                              begin
                                   m_msgString := '';
                                   m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 일반직의 급여기본정보 update 실패';
                                   m_ListBox.Items.Add(m_msgString);
                                   m_ListBox.Repaint;
                                   m_err_Cnt := m_err_Cnt + 1;
                              end;
                         end;
                    end;
                    Query1.Next;
               end;
          end;
     end
     else if ( m_JOBTYPE1 = '7' ) then
     begin
          with Query1 do
          begin
               Sql.Clear;

               Sql.Add(' SELECT ID,                                        ');
               Sql.Add('        SAL_B,                                     ');
               Sql.Add('        BOARD_B,                                   ');
               Sql.Add('        MGN_B,                                     ');
               Sql.Add('        NORDAYS,                                   ');
               Sql.Add('        WEEKDAYS,                                  ');
               Sql.Add('        MONDAYS,                                   ');
               Sql.Add('        NORSAL_ALW,                                ');
               Sql.Add('        WKSAL_ALW,                                 ');
               Sql.Add('        MONSAL_ALW,                                ');
               Sql.Add('        BOARD_ALW,                                 ');
               Sql.Add('        MGN_ALW,                                   ');
               Sql.Add('        TSPAY,                                     ');
               Sql.Add('        NPEN_MONY,                                 ');
               Sql.Add('        HEALTH_MONY,                               ');
               Sql.Add('        TOTPAY                                     ');
               Sql.Add('   FROM GAHOWRKT                                   ');
               Sql.Add('  WHERE YR_MON =  ' + '''' + Trim(m_Pay_Ym) + '''  ');
//               Sql.Add('    AND APPR_YN = ''Y''                            ');

               m_MemoBox.Text := '';
               m_MemoBox.Text := Sql.Text;
               Open;
          end;
          if Query1.RecordCount > 0 then
          begin
               Query1.First;
               While Not Query1.Eof do
               begin
                    m_temp_Cnt  := m_temp_Cnt + 1;                                          ///* 인사특근자료 읽은 갯수를 1씩 증가시킴  */
                    m_temp_OT   := m_temp_OT   + Query1.FieldByName('NORDAYS').AsFloat  ;   ///* 인사특근자료의 시간외  시간을 증가시킴 */
                    m_temp_HOLI := m_temp_HOLI + Query1.FieldByName('WEEKDAYS').AsFloat ;   ///* 인사특근자료의 휴일    시간을 증가시킴 */
                    m_temp_NGT  := m_temp_NGT  + 0 ;                                        ///* 인사특근자료의 야근    시간을 증가시킴 */
                    m_temp_NNGT := m_temp_NNGT + 0 ;                                        ///* 인사특근자료의 통상야근시간을 증가시킴 */
                    m_temp_TVAC := m_temp_TVAC + 0 ;                                        ///* 인사특근자료의 명절근무시간을 증가시킴 */

                    with Query2 do
                    begin
                         Try
                              Sql.Clear;
                              Sql.Add('  UPDATE GBSALBCT  SET    ');
                              Sql.Add('     OT_PTM_WTM  = ' + Query1.FieldByName('NORDAYS').AsString + ', ');     ///*특근시간제근무시간   */
                              Sql.Add('     OT_TM2      = ' + Query1.FieldByName('WEEKDAYS').AsString + ' ');    ///*특근시간제주휴일시간 */
                              Sql.Add('  WHERE ID       = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''  ');
                              m_MemoBox.Text := '';
                              m_MemoBox.Text := Sql.Text;
                              ExecSql;

                              Sql.Clear;
                              Sql.Add('  UPDATE GAHOWRKT  SET    ');
                              Sql.Add('     APPR_YN  = ''Y''     ');
                              Sql.Add('  WHERE ID       =  ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''  ');
                              m_MemoBox.Text := '';
                              m_MemoBox.Text := Sql.Text;
                              ExecSql;

                              m_msgString := '';
                              m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 희망근로 급여기본정보 update 성공';
                              m_ListBox.Items.Add(m_msgString);
                              m_ListBox.Repaint;
                              m_success_Cnt := m_success_Cnt + 1;
                         Except
                         on E: Exception  do
                              begin
                                   m_err_cnt := m_err_cnt + 1;
                                   m_msgString := '';
                                   m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 희망근로 급여기본정보 update 실패';
                                   m_ListBox.Items.Add(m_msgString);
                                   m_ListBox.Repaint;
                              end;
                         end;
                    end;
                    Query1.Next;
               end;
          end;

     end
     else  ///*-- 직종이 시간제라면 --*/  마취과(1,2), 아르바이트(0)
     begin
          with Query1 do
          begin
               Sql.Clear;
               Sql.Add('   SELECT ID                      ,                ');
               Sql.Add('          SUM( ISNULL( NORMAL  , 0 ) )  NORMAL ,   ');
               Sql.Add('          SUM( ISNULL( NGT , 0 ) )  NGT,           ');
               Sql.Add('          SUM( ISNULL( HOLI_CNT, 0 ) )  HOLI_CNT   ');
               Sql.Add('     FROM GAHRWRKT                                 ');
               Sql.Add('   WHERE YR_MON = ' + '''' + Trim(m_Pay_Ym) + '''  ');
               if Trim(I_PAY_G) <> ''then
                  Sql.Add('     AND MONGBN = ' + '''' + Trim(I_PAY_G)  + '''  ');
               Sql.Add('     AND APPR_YN = ''Y''     ');
               Sql.Add('   GROUP BY ID   ');
               m_MemoBox.Text := '';
               m_MemoBox.Text := Sql.Text;
               Open;
          end;
          if Query1.RecordCount > 0 then
          begin
               Query1.First;
               While Not Query1.Eof do
               begin
                    m_temp_Cnt  := m_temp_Cnt + 1;                                          ///* 인사특근자료 읽은 갯수를 1씩 증가시킴  */
                    m_temp_OT   := m_temp_OT   + Query1.FieldByName('NORMAL').AsFloat   ;   ///* 인사특근자료의 시간외  시간을 증가시킴 */
                    m_temp_HOLI := m_temp_HOLI + Query1.FieldByName('HOLI_CNT').AsFloat ;   ///* 인사특근자료의 휴일    시간을 증가시킴 */
                    m_temp_NGT  := m_temp_NGT  + Query1.FieldByName('NGT').AsFloat  ;       ///* 인사특근자료의 야근    시간을 증가시킴 */
                    m_temp_NNGT := m_temp_NNGT + 0 ;                                        ///* 인사특근자료의 통상야근시간을 증가시킴 */
                    m_temp_TVAC := m_temp_TVAC + 0 ;                                        ///* 인사특근자료의 명절근무시간을 증가시킴 */

                    with Query2 do
                    begin
                         Try
                              Sql.Clear;
                              Sql.Add('  UPDATE GBSALBCT  SET    ');
                              Sql.Add('     OT_PTM_WTM  = ' + Query1.FieldByName('NORMAL').AsString + ', ');    ///*특근시간제근무시간   */
                              Sql.Add('     OT_NORMAL  = ' + Query1.FieldByName('NGT').AsString + ', ');    ///*특근시간제시간외시간 */
                              Sql.Add('     OT_TM2      = ' + Query1.FieldByName('HOLI_CNT').AsString + ' ');    ///*특근시간제주휴일시간 */
                              Sql.Add('  WHERE ID     =  ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''  ');
                              m_MemoBox.Text := '';
                              m_MemoBox.Text := Sql.Text;
                              ExecSql;
                              m_msgString := '';
                              m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 시간제 급여기본정보 update 성공';
                              m_ListBox.Items.Add(m_msgString);
                              m_ListBox.Repaint;
                              m_success_Cnt := m_success_Cnt + 1;
                         Except
                         on E: Exception  do
                              begin
                                   m_err_cnt := m_err_cnt + 1;
                                   m_msgString := '';
                                   m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 시간제 급여기본정보 update 실패';
                                   m_ListBox.Items.Add(m_msgString);
                                   m_ListBox.Repaint;
                              end;
                         end;
                    end;
                    Query1.Next;
               end;
          end;
     end;
     m_msgString := '';
     m_msgString := '★결과총건수 = ' + IntToStr(m_temp_Cnt) + ', 저장성공 = ' + IntToStr(m_success_Cnt) + ',저장실패 = ' + IntToStr(m_err_Cnt) + ', ' ;
     m_msgString := m_msgString + '시간외 = ' + FloatToStr(m_temp_OT) + ',휴일 = ' + FloatToStr(m_temp_HOLI) + ',야간 = ' + FloatToStr(m_temp_NGT) + ', ';
     m_msgString := m_msgString + '통상야간 = ' + FloatToStr(m_temp_NNGT) + ',명절 = ' + FloatToStr(m_temp_TVAC)+ ',야간가산일자 = ' + FloatToStr(m_temp_CARRYOVER);
     m_ListBox.Items.Add(m_msgString);
     m_ListBox.Repaint;

     m_msgString := '';
     m_msgString := '인사 특근자료 이관작업 성공 → ' + IntToStr(m_success_Cnt) + ' 건, 실패 → ' + IntToStr(m_err_Cnt) + ' 건 ';
     m_ListBox.Items.Add(m_msgString);
     m_ListBox.Repaint;
     Query2.Close;
     Query2.Free;
     Query1.Close;
     Query1.Free;
end;

(*/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
|    3. PROGRAM    명  : 인사특근자료 이관작업                               |
|    4. PROGRAM    ID  : gbb_p_01.pc                                         |
|    5. 작   성    일  : 1999.05.11              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbb_p_01.def gbb_p_01                    |
/*****************************************************************************/*)
Procedure P9030_CALC01_PROCEDURE( I_PAY_YM   ,  {년월}
                                  I_JOBTYPE1 ,
                                  I_ID_CALC  ,
                                  I_WORK_ID : String ;
                                  I_LISTBOX : TListBox;
                                  I_MEMO : TMemo );
const
  C_CNT = 3;
begin

     m_Temp_Cnt       := 0;
     m_err_cnt        := 0;
     m_success_Cnt    := 0;
     m_Pay_Ym         := Trim(I_PAY_YM);
     m_Work_Id        := Trim(I_WORK_ID);
     M_Month          := Copy(I_PAY_YM,5,2);
     m_JobType1       := I_JOBTYPE1;
     m_Id_Calc        := I_ID_CALC;
     m_ListBox        := I_LISTBOX;
     m_MemoBox        := I_MEMO;
     m_temp_Cnt       := 0;
     m_temp_LAZY_DAYS := 0;

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     with Query2 do
     begin
        Try
           Sql.Clear;
           Sql.Add('   UPDATE GBSALBCT SET                                   ');
           Sql.Add('       D_LAZY_DAYS   = 0   /*특근휴근일수         */     ');
           Sql.Add('   WHERE 1 = 1');
           Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(m_JOBTYPE1) + ''' ');
           ExecSql;
           m_msgString := '';
           m_msgString := '< 급여기본정보 근태사항 초기화 성공>';
           m_ListBox.Items.Add(m_msgString);
           m_ListBox.Repaint;
        Except
        on E: Exception  do
           begin
              m_msgString := '';
              m_msgString := '< 급여기본정보 근태사항 초기화  실패';
              m_ListBox.Items.Add(m_msgString);
              m_ListBox.Repaint;
           end;
        end;
     end;

     with Query1 do
     begin
           Sql.Clear;
           Sql.Add(' SELECT SUM(CASE WHEN RTRIM(a.S_LATE_YN)  = ''Y'' THEN 1 ELSE 0 END +            ');
           Sql.Add('            CASE WHEN RTRIM(a.E_EARLY_YN) = ''Y'' THEN 1 ELSE 0 END +            ');
           Sql.Add('            CASE WHEN RTRIM(a.N_LATE_YN)  = ''Y'' THEN 1 ELSE 0 END +            ');
           Sql.Add('            CASE WHEN RTRIM(a.N_EARLY_YN) = ''Y'' THEN 1 ELSE 0 END ) T_LAZY_CNT ');
           Sql.Add('   FROM GASPWRKTD a,                                                             ');
           Sql.Add('        GBSALBCT  b                                                              ');
           Sql.Add('  WHERE a.ID  = b.ID                                                             ');
           Sql.Add('    AND SUBSTRING(a.DTE,1,6) = ''' + I_PAY_YM  + '''                             ');
           Sql.Add('    AND b.JOBTYPE1_CD = ''' + m_JOBTYPE1 + '''                                   ');
           Sql.Add(' GROUP BY a.ID                                                                   ');

           m_MemoBox.Text := '';
           m_MemoBox.Text := Sql.Text;
           Open;

      end;
      if Query1.RecordCount > 0 then
      begin
           Query1.First;
           While Not Query1.Eof do
           begin
              m_temp_Cnt       := m_temp_Cnt       + 1;
              m_temp_LAZY_DAYS := m_temp_LAZY_DAYS + Trunc(Query1.FieldByName('T_LAZY_CNT').AsInteger / C_CNT);

              with Query2 do
              begin
                 Try
                    Sql.Clear;
                    Sql.Add('   UPDATE GBSALBCT SET              ');
                    Sql.Add('       D_LAZY_DAYS = ' + IntToStr(Trunc(Query1.FieldByName('D_LAZY_DAYS').AsInteger / C_CNT))   + ', /*특근휴근일수         */   ');
                    Sql.Add('   WHERE ID        = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''  ');
                    m_MemoBox.Text := '';
                    m_MemoBox.Text := Sql.Text;
                    ExecSql;

                    Sql.Clear;
                    Sql.Add('   UPDATE GASPWRKTD SET                ');
                    Sql.Add('       END_CLS   = ''Y''               ');
                    Sql.Add('   WHERE ID      =  ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''  ');
                    Sql.Add('     AND SUBSTRING(DTE,1,6)  = ''' + Trim(m_Pay_Ym) + ''' ');
                    m_MemoBox.Text := '';
                    m_MemoBox.Text := Sql.Text;
                    ExecSql;


                    m_msgString := '';
                    m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 일반직의 급여기본정보 update 성공';
                    m_ListBox.Items.Add(m_msgString);
                    m_ListBox.Repaint;
                    m_success_Cnt := m_success_Cnt + 1;
                 Except
                 on E: Exception  do
                    begin
                       m_msgString := '';
                       m_msgString := '< ' + Query1.FieldByName('ID').AsString + ' > 일반직의 급여기본정보 update 실패';
                       m_ListBox.Items.Add(m_msgString);
                       m_ListBox.Repaint;
                       m_err_Cnt := m_err_Cnt + 1;
                    end;
                 end;
              end;
              Query1.Next;
           end;
      end;
//   end;
   m_msgString := '';
   m_msgString := '★결과총건수 = ' + IntToStr(m_temp_Cnt) + ', 저장성공 = ' + IntToStr(m_success_Cnt) + ',저장실패 = ' + IntToStr(m_err_Cnt) + ', ' ;
   m_msgString := m_msgString + '근태차감일수 = ' + FloatToStr(m_temp_OT) ;
   m_ListBox.Items.Add(m_msgString);
   m_ListBox.Repaint;

   m_msgString := '';
   m_msgString := '인사 근태자료 이관작업 성공 → ' + IntToStr(m_success_Cnt) + ' 건, 실패 → ' + IntToStr(m_err_Cnt) + ' 건 ';
   m_ListBox.Items.Add(m_msgString);
   m_ListBox.Repaint;
   Query2.Close;
   Query2.Free;
   Query1.Close;
   Query1.Free;

end;

end.
