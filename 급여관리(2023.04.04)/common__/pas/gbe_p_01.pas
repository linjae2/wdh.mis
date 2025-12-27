{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 급여 마감 작업                                      |
|    3. PROGRAM    명  : 급여마감처리                                        |
|    4. PROGRAM    ID  : gbe_p_01.pc                                         |
|    5. 작   성    일  : 1999.08.05              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbe_p_01.def                             |
*****************************************************************************}
unit gbe_p_01;

interface
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj ,  ADODB,
  DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

    function  gbe_p_2100_proc( oerrmsg : String;
                               ipay_dt : String;
                               ipay_cd : String;
                                iid_wk : String       ):Integer;

    function fn_insert_gbdebpyt():Integer;
    function fn_setting_y():LongInt;
    function fn_close_setting():LongInt;
    procedure clear_close_variables();

implementation
uses comfunc, pay,
     GBMOSALT,    //* 월별 급여 테이블    */
     GBDEBPYT;    //* 채무자 공제내역  테이블    */

{*----------------------------------------------------------------------------*
     MAIN  MODULE
 *----------------------------------------------------------------------------*}
function  gbe_p_2100_proc( oerrmsg : String;
                       ipay_dt : String;
                       ipay_cd : String;
                       iid_wk : String       ):Integer;
var
  returnmsg : String;
begin
    apay_dt      := '';
    apay_cd      := '';
    aid_wk       := '';

    apay_dt       := ipay_dt      ;
    apay_cd       := ipay_cd      ;
    aid_wk  := iid_wk ;

    PAY_DT      := apay_dt;
    PAY_CD      := apay_cd;
    ID_WK := aid_wk;

    if ( fn_close_setting() = SUCCESS ) then
        returnmsg := Format('"월별급여마감 성공 %d건, 실패 %d건, 재형저축마감처리 %d건 "',
                                           [close_cnt,error_cnt,deb_success] )
    else
        returnmsg := '급여마감 작업시 에러 발생.';

    oerrmsg := returnmsg;

    Result := g_error;
end;

{*----------------------------------------------------------------------------*
 *    급여 마감 처리 작업                                                     *
 *----------------------------------------------------------------------------*}
function fn_close_setting():LongInt;
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;

    close_cnt := 0;
    error_cnt := 0;
    deb_success := 0;
    deb_error   := 0;

   //*-- 월별급여 TABLE을 읽는다. ----*/
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    With wADOQuery do
    begin
      try
        Sql.Clear;
        sSql := 'select  /*+ rule */                     '+
                '        ID                    ,         '+    //* 개인번호            */
                '        JOBTYPE_CD            ,         '+    //* 직종코드            */
                '        SSN                   ,         '+    //* 주민번호            */
                '        NM                    ,         '+    //* 성명                */
                '        END_CLS               ,         '+    //* 마감 여부           */
                '        CREDIT_FS                       '+    //* 채권압류금  */
                '  from  GBMOSALT                        '+
                ' where  PY_DT       = '''+PAY_DT+'''           '+
                '   and  PY_CD       = '''+PAY_CD+'''           '+
                '   and  HOSPI_CLS   = ''1''             '+    //*본원*/
                '   and  ISNULL(RTRIM(END_CLS),''N'') = ''N''   '+
                ' order by ID                            ';

        Sql.Add(sSql);

        Open;
      except
          on E: Exception do
          begin
             wADOQuery.Destroy;
             ShowMessage('cursor PAYMAS error' +#13#10+ '[' + E.Message + ']');
             Exit;
          end;
      end;

      while not Eof do
      begin

          //* 급여 마감 작업에 사용되는 변수를 모두 지운다. */
          clear_close_variables();

          tmo_ID         := FieldByName('ID').AsString;           //*P     개인번호                */
          tmo_JOBTYPE_CD := FieldByName('JOBTYPE_CD').AsString ;  //*      직종코드                */
          tmo_SSN        := FieldByName('SSN').AsString;          //*      성명                    */
          tmo_NM         := FieldByName('NM').AsString;           //*      주민등록번호            */
          tmo_END_CLS    := FieldByName('END_CLS').AsString;      //*      직종구분                */
          tmo_CREDIT_FS  := FieldByName('CREDIT_FS').AsInteger;   //*      직급코드                */

          if ( fn_setting_y() = SUCCESS ) then
              Inc(close_cnt)
          else
              Inc(error_cnt);

          //**--  채무자 공제내역 Setting을 한다. --**/
          if ( tmo_CREDIT_FS > 0 ) then //*채권가압류 금액이 있으면 GBDEBPYT 생성*/
          begin
              if ( fn_insert_gbdebpyt() = SUCCESS ) then
                  Inc(deb_success)
              else
                  Inc(deb_error);
          end;

          Next;
      end;  //* end of while- 모든 해당직원의 급여를 계산한다. */

    end;
    wADOQuery.Destroy;

    Result := SUCCESS;
end;
{*----------------------------------------------------------------------------*
 *   월별 급여 테이블에 'Y' setting 작업                                      *
 *----------------------------------------------------------------------------*}
function fn_setting_y():LongInt;
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    With wADOQuery do
    begin
        try
            sSql := ' update GBMOSALT                                '+
                    ' set    END_CLS     = ''Y'' ,                     '+   //* 마감 여부           */
                    '        EDIT_DT = CONVERT(CHAR(8),getdate() ,112),  '+
                    '        EDIT_ID     = :ID_WK                    '+
                    ' where  PY_DT       = :PAY_DT                   '+
                    '   and  PY_CD       = :PAY_CD                   '+
                    '   and  HOSPI_CLS   = ''1''                       '+    //* 본원 */
                    '   and  ID = :tmo_ID                            ';

            Sql.Add(sSql);
            Parameters.ParamByName('ID_WK').Value := ID_WK;
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('PAY_CD').Value := PAY_CD;
            Parameters.ParamByName('tmo_ID').Value := tmo_ID;
            ExecSql;

        except
            on E: Exception do
            begin
               wADOQuery.Destroy;
               Inc(g_error);
               ShowMessage('재형저축 종료구분 UPDATE.시에 에러발생' +#13#10+ '[' + E.Message + ']');
               Result := FAILURE;
               Exit;
            end;
        end;
    end;

    wADOQuery.Destroy;

    Result := SUCCESS;
end;

{*----------------------------------------------------------------------------*
 *   재형저축 테이블에 만기자 'Y' setting 작업                                *
long fn_setting_gbjaehyt()
begin
    i_NTMP1 = 0;

    exec sql select count(*)
               into :i_NTMP1
               from GBJAEHYT
              where ID = :tmo_ID
                and nvl(END_CLS,'N') != 'Y'
                and substr(EDT,1,6) <= substr(:PAY_DT,1,6) ;

    /p 위의 SQL문으로 "이번달을 포함한 이전에 종료되는 저축이 하나라도 있는 자"를 구하여 종료구분에 "Y"로 setting p/
    if ( i_NTMP1 > 0 ) 
    begin
        exec sql update GBJAEHYT
                    set END_CLS = 'Y',
                        EDIT_DT = to_char(sysdate,'YYYYMMDD'),
                        EDIT_ID = :ID_WK
                  where ID = :tmo_ID
                    and nvl(END_CLS,'N') != 'Y'
                    and substr(EDT,1,6) <= substr(:PAY_DT,1,6);

        if ( SQL_ERROR || SQL_WARNING )
        begin
            printf("\n 재형저축 종료구분 UPDATE.시에 에러발생>. ID = %s, id_wk = %s", tmo_ID.arr, ID_WK.arr );
            EXEC SQL ROLLBACK;
            g_error++ ;
            return( FAILURE );
        end;

        EXEC SQL COMMIT;

        return( SUCCESS );
    end;
end;
 *----------------------------------------------------------------------------*}

{*----------------------------------------------------------------------------*
 *     채권가압류 테이블 INSERT                                               *
 *----------------------------------------------------------------------------*}
function fn_insert_gbdebpyt():Integer;
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;

    With wADOQuery do
    begin
        try
            wRc := begin_work(wADOQuery);
            sSql := 'insert into GBDEBPYT      '+
                   '       (  PY_DT     ,     '+       //*급여지급일*/
                   '          ID              '+       //*개인번호  */
                   '       )                  '+
                   'values (  :PAY_DT,        '+
                   '          :tmo_ID   )    ';

            Sql.Add(sSql);
            Parameters.ParamByName('PAY_DT').Value := PAY_DT;
            Parameters.ParamByName('tmo_ID').Value := tmo_ID;
            ExecSql;

        except
            on E: Exception do
            begin
               wRc := rollback_work(wADOQuery);
               wADOQuery.Destroy;
               Inc(g_error);
               ShowMessage('채권 지불내역 DB저장 error' +#13#10+ '[' + E.Message + ']');
               Result := FAILURE;
               Exit;
            end;
        end;
    end;

    wRc := commit_work(wADOQuery);
    wADOQuery.Destroy;

    Result := SUCCESS;
end;

{*********************************************************
  급여 마감 작업시 필요한 변수 Clear
*********************************************************}
procedure clear_close_variables();
begin
    tmo_ID         := '';    //*   개인번호                     */
    tmo_NM         := '';    //*   성명                         */
    tmo_SSN        := '';    //*   주민등록번호                 */
    tmo_JOBTYPE_CD := '';    //*   직종                         */
    tmo_END_CLS    := '';    //*   마감여부                     */
    tmo_CREDIT_FS := 0  ;    //*   채권압류금                   */

end;

end.

{*============================================================================*/
/*-------      여 기 까 지   읽 느 라 고  수 고 하 셨 습 니 다 !     ---------*/
/*============================================================================*}
