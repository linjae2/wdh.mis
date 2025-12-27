unit gba_p_05_ja;
{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 급여계산처리                                        |
|    3. PROGRAM    명  : 월별급여 삭제                                       |
|    4. PROGRAM    ID  : gb_p_05.pc                                          |
|    5. 작   성    일  : 1999.06.03              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gb_p_01.def                              |
*****************************************************************************}

interface
uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
     DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

function gb_p_2100_proc_n(var oerrmsg: string;
     ipay_dt: string;
     ipay_cd: string;
     ijobtype1_cd: string;
     iid_calc: string): Integer;

function gb_p_2110_proc_n(var oerrmsg: string;
     ipay_dt: string;
     ipay_cd: string;
     ijobtype1_cd: string;
     iid_calc: string): Integer;


implementation
uses comfunc, pay;
{*----------------------------------------------------------------------------*
     MAIN  MODULE - 월별 급여 삭제
 *----------------------------------------------------------------------------*}

function gb_p_2100_proc_n(var oerrmsg: string;
     ipay_dt: string;
     ipay_cd: string;
     ijobtype1_cd: string;
     iid_calc: string): Integer;
var
     i, count: Integer;
     wADOQuery: TADOQuery;
     wRc: Integer;
     sSql: string;
begin
     Result := 0;

     apay_dt := '';
     apay_cd := '';
     ajobtype1_cd := '';
     aid_calc := '';

     apay_dt := ipay_dt;
     apay_cd := ipay_cd;
     ajobtype1_cd := ijobtype1_cd;
     aid_calc := iid_calc;

     PAY_DT := apay_dt;
     PAY_CD := apay_cd;
     JOBTYPE1_CD := ajobtype1_cd;
     ID_CALC := aid_calc;

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     wRc := begin_work(wADOQuery);

     with wADOQuery do
     begin
          try
               Sql.Clear;

               Sql.Add('DELETE GBMOSALT      '); //* 월별급여  */
               Sql.Add(' WHERE PY_DT	=  ' + '''' + Trim(PAY_DT) + ''' ');
               Sql.Add('   AND PY_CD	=  ' + '''' + Trim(PAY_CD) + ''' ');
               Sql.Add('   AND HOSPI_CLS = ''1''  ');
               if JOBTYPE1_CD = '1' then
                  Sql.Add('  AND   JOBTYPE1_CD in (''1'', ''2'') ')
               else
                  Sql.Add('  AND   JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
               if Trim(ID_CALC) <> '' then
                    Sql.Add('  AND   ID	=  ISNULL( LTRIM(RTRIM(' + '''' + Trim(ID_CALC) + ''')), ID ) ');
               Sql.Add('  AND   LTRIM(RTRIM(END_CLS))  =  ''N'' ');
               //'  AND   ISNULL(LTRIM(RTRIM(END_CLS)),''N'')  !=  ''Y'' ';
               ExecSql;
          except
               on E: Exception do
               begin
                    wRc := rollback_work(wADOQuery);
                    wADOQuery.Destroy;
                    ShowMessage('월별 급여 삭제 ERROR' + #13#10 + '[' + E.Message + ']');
                    oerrmsg := '월별 급여 삭제 ERROR';
                    Exit;
               end;
          end;
     end;
     wRc := commit_work(wADOQuery);
     wADOQuery.Destroy;

     if wRc > 0 then
     begin
          oerrmsg := '삭제 성공했음';
          Result := SUCCESS;
     end
     else
     begin
          Result := FAILURE;
     end;
end;



function gb_p_2110_proc_n(var oerrmsg: string;
     ipay_dt: string;
     ipay_cd: string;
     ijobtype1_cd: string;
     iid_calc: string): Integer;
var
     i, count: Integer;
     wADOQuery: TADOQuery;
     wRc: Integer;
     sSql: string;
begin
     Result := 0;

     apay_dt := '';
     apay_cd := '';
     ajobtype1_cd := '';
     aid_calc := '';

     apay_dt := ipay_dt;
     apay_cd := ipay_cd;
     ajobtype1_cd := ijobtype1_cd;
     aid_calc := iid_calc;

     PAY_DT := apay_dt;
     PAY_CD := apay_cd;
     JOBTYPE1_CD := ajobtype1_cd;
     ID_CALC := aid_calc;

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     wRc := begin_work(wADOQuery);

     with wADOQuery do
     begin
          try
               Sql.Clear;

               Sql.Add('DELETE GBSASOCT      '); //* 월별급여  */
               Sql.Add(' WHERE PY_DT	=  ' + '''' + Trim(PAY_DT) + ''' ');
               Sql.Add('   AND PY_CD	=  ' + '''' + Trim(PAY_CD) + ''' ');
               Sql.Add('   AND HOSPI_CLS = ''1''  ');
               if JOBTYPE1_CD = '1' then
                  Sql.Add('  AND   JOBTYPE1_CD in (''1'', ''2'') ')
               else
                  Sql.Add('  AND   JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');

               if Trim(ID_CALC) <> '' then
                    Sql.Add('  AND   ID	=  ISNULL( LTRIM(RTRIM(' + '''' + Trim(ID_CALC) + ''')), ID ) ');
               Sql.Add('  AND   LTRIM(RTRIM(END_CLS))  =  ''N'' ');
               //'  AND   ISNULL(LTRIM(RTRIM(END_CLS)),''N'')  !=  ''Y'' ';
               ExecSql;
          except
               on E: Exception do
               begin
                    wRc := rollback_work(wADOQuery);
                    wADOQuery.Destroy;
                    ShowMessage('월별 소급 삭제 ERROR' + #13#10 + '[' + E.Message + ']');
                    oerrmsg := '월별 소급 삭제 ERROR';
                    Exit;
               end;
          end;
     end;
     wRc := commit_work(wADOQuery);
     wADOQuery.Destroy;

     if wRc > 0 then
     begin
          oerrmsg := '삭제 성공했음';
          Result := SUCCESS;
     end
     else
     begin
          Result := FAILURE;
     end;
end;


end.

{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   DELETE GBMOSALT    ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}


interface

implementation

end.
 