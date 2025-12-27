{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 세금계산처리                                        |
|    3. PROGRAM    명  : 월급여 세금계산처리                                 |
|    4. PROGRAM    ID  : gbx_p_01.pc                                         |
|    5. 작   성    일  : 1999.04.21              작 성 자 : 권혁준           |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbx_p_01.def                             |
|    9. 수         정  : 1999.09.02 세법 변경으로 인해 차액분 산출 등..      |
|                        1999.09.05 세금계산 처리시 옵션을 받도록 수정       |
*****************************************************************************}

unit gbx_p_w_ja_01;

interface
uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
    MsgListBox: TListBox;


function gbx_w_calc01_proc_ja(var oerrmsg: string;
    ipay_dt: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    iid_wk: string;
    mListBox: TListBox): Integer;

function calc_month_tax_ja(): LongInt;
function fn_get_taxrate_ja(amt: Integer): Integer;    // 갑근세 산출액
function fn_get_taxid_ja(): Integer;
function fn_update_tax(): Integer;
function update_tax_gbpywelm(): Integer;

procedure fn_calc_tax_ja();


implementation

uses comfunc, pay, mUtils, UTEval,
    GBTAXRAT, //* 급여세율 테이블     */
    GBPYWELM,
    GBKTEMPT; //* 세금차액 테이블     */


function GNRO_MAX: LongInt;
begin
    Result := TAX_BASE[0];
end;

function GNRO_BASE: LongInt;
begin
    Result := TAX_BASE[1];
end;

function BASE_GJ: LongInt;
begin
    Result := TAX_BASE[2];
end;

function WIFE_GJ: LongInt;
begin
    Result := TAX_BASE[3];
end;

function FMLY_GJ: LongInt;
begin
    Result := TAX_BASE[4];
end;

function SOSU_GJ: LongInt;
begin
    Result := TAX_BASE[5];
end;

function SPEC_GJ: LongInt;
begin
    Result := TAX_BASE[6];
end;

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 세금 계산
 *----------------------------------------------------------------------------*}

function gbx_w_calc01_proc_ja(var oerrmsg: string;
    ipay_dt: string;
    ROW_CNT: Variant;
    ITEM_LIST: Variant;
    iid_wk: string;
    mListBox: TListBox): Integer;
var
    i, count: Integer;
    wADOQuery: TADOQuery;
    wRc: Integer;
    fail_sum: Integer;
begin
    Result := 0;
    fail_sum := 0;

    apay_dt := '';

    aoption_cls := '';
    aid_calc := '';
    aid_wk := '';

    apay_dt := ipay_dt;

    PAY_DT := apay_dt;

    MsgListBox := mListBox;
    MsgListBox.Clear;

    OPTION_CLS := aoption_cls;
    ID_WK := aid_wk;

   //* 세금계산에 사용되는 변수를 모두 지운다 */
    clear_all_variables();

    count := StrToInt(ROW_CNT);

    if (count > 0) then //**일부 세금계산**/
    begin
      //* 개인번호 갯수 만큼 루프를 돌린다 */
        for i := 0 to count - 1 do
        begin
            ID_CALC := ''; //*    개인번호 clear      */
            aid_calc := '';
            ID_CALC := Copy(ITEM_LIST[i], 1, 7); //작업할 개인번호*/

         {******************************************************************
         *  세금계산 MAIN 모듈                                             *
         *******************************************************************}
            fail_sum := calc_month_tax_ja();
        end;
    end
    else //**전체 세금계산**/
    begin
        ID_CALC := ''; //*    개인번호 clear      */
        fail_sum := calc_month_tax_ja();
    end;

    oerrmsg := IntToStr(fail_sum) + ' 건 저장 실패';

   //*    exit(0);  어떤 값을 리턴할 지는 더 생각하여야 함.*/
    result := g_error;

end;


{*----------------------------------------------------------------------------*
 *    세금계산 대상자 수를 구한다.                                            *
 *----------------------------------------------------------------------------*}

function fn_get_taxid_ja(): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
  wRc: Integer;
begin
   Result := 0;

   i_NTMP1 := 0;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         sSql := 'SELECT /*+ rule */                                       ' +
                 '       COUNT(*)                                          ' +
                 '  FROM GBPYWELM                                          ' +
                 ' WHERE YR          = :YR                                 ' +
                 '   and ID          = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )';

         Sql.Add(sSql);
         Parameters.ParamByName('YR').Value := COPY(PAY_DT,1,4);
         Parameters.ParamByName('ID_CALC').Value := ID_CALC;

         Open;
         i_NTMP1 := Fields[0].AsInteger;
         wADOQuery.Destroy;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
            ShowMessage('선택적복지 데이터 읽기 오류' + #13#10 + '[' + E.Message + ']');
            Exit;
         end;
      end;
   end;
   Result := i_NTMP1;
end;

{*----------------------------------------------------------------------------*
 *    세금계산                                                                *
 *----------------------------------------------------------------------------*}

function calc_month_tax_ja(): LongInt;
var
  i_sum, fail_cnt: Integer;
  wADOQuery: TADOQuery;
  sSql: String;
  wRc:  Integer;
begin
   Result := 0;
   i_sum  := 0;
   fail_cnt := 0;

   i_sum := fn_get_taxid_ja();

   if (i_sum = 0) then //*  세금계산 대상자가 없다면  */
   begin
       Result := FAILURE;
       Exit;
   end;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
          Sql.Clear;
          Sql.BeginUpdate;
       {*-----------------------------------------------------------------------
           월별급여 TABLE을 읽는다.
       -------------------------------------------------------------------------*}
          Sql.ADD('select  /*+ rule */                                     ');
          Sql.ADD('       ID                                            ,  '); //*개인번호             */
          Sql.ADD('       USE_AMT                                       ,  '); //*사용액               */
          Sql.ADD('       E_USE_AMT                                     ,  '); //*초과금액             */
          Sql.ADD('       END_CLS                                          '); //*초과금액             */
          Sql.ADD(' from  GBPYWELM                                         ');
          Sql.ADD('where  YR    = ''' + Copy(Trim(PAY_DT),1,4) + '''       ');

          if Trim(ID_CALC) <> '' then
          begin
              Sql.ADD('  and  ID = ISNULL( LTRIM(RTRIM(''' + ID_CALC + ''')), ID )       ');
          end;
          Sql.ADD('  and  ISNULL(LTRIM(RTRIM(END_CLS)), ''N'' ) != ''Y''       ');
       //* 마감처리되지 않은 DATA들만 계산 */

       //SQLWriter(wADOQuery);
          Sql.EndUpdate;
          Open;
      except
          on E: Exception do
          begin
              wADOQuery.Destroy;
              ShowMessage('cursor taxmas error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
      First;
      while not Eof do
      begin

       //* 급여계산에 사용되는 변수를 모두지운다. */
          clear_all_variables();

          tsb_ID          := FieldByName('ID').AsString;           //*P     개인번호       */
          tsb_USE_AMT     := FieldByName('USE_AMT').AsInteger;   //*직종코드             */
          tsb_E_USE_AMT   := FieldByName('E_USE_AMT').AsInteger;  //*대분직종-파트        */
          tsb_END_CLS     := FieldByName('END_CLS').AsString;  //*대분직종-파트        */


       //* 마감처리가 되었는지 여부판단 */
          if (tsb_END_CLS = 'Y') then
          begin
             Next;
             continue;
          end;


          fn_calc_tax_ja(); //* 세금 계산                        */

          if (fn_update_tax() <> SUCCESS) then //*계산내역 저장. 실패값은 + 시킨다.*/
              Inc(fail_cnt);

          Next;
      end; //* end of while- 모든 해당직원의 급여를 계산한다. */
   end;
   wADOQuery.Destroy;
   Result := fail_cnt;
end;

{*----------------------------------------------------------------------------*
 *    세금계산을 한다.                                                        *
 *----------------------------------------------------------------------------*}

procedure fn_calc_tax_ja();
begin
   i_NTMP_TOTBONG := tsb_USE_AMT - tsb_E_USE_AMT;

   MsgListBox.Items.Add('( ' + tsb_ID + ' ) 급여총액(상여제외) : ' + FormatFloat('#,###', i_NTMP_TOTBONG));
   MsgListBox.Repaint;

   {**************************************************************************
    ------  급여세금부분 계산  -----------------------------------------------
    **************************************************************************}
   //*------- 급여갑근세징수액 ------*/
    tsb_GTAX    := cut_10(fn_get_taxrate_ja(i_NTMP_TOTBONG));    //월산출세액

    MsgListBox.Items.Add('( ' + tsb_ID + ' ) 급여 갑근세 징수 : ' + FormatFloat('#,###', tsb_GTAX));
    MsgListBox.Repaint;

   //*------- 급여주민세 ----------*/
    tsb_JTAX := cut_10(Trunc(tsb_GTAX * 0.1)); //버림으로 20050108 신정선

    MsgListBox.Items.Add('( ' + tsb_ID + ' ) 급여 주민세 징수 : ' + FormatFloat('#,###', tsb_GTAX));
    MsgListBox.Repaint;

end;


{*----------------------------------------------------------------------------*
 *  누진세계산                                                                *
 *----------------------------------------------------------------------------*}
function CalcNuJin(aExp: String; xVal: Integer): Integer;
var
  ExpressionEval : TEval;
  newval         : single;
begin
   Result := 0;
   try
      ExpressionEval := TEval.create;

      with ExpressionEval do
      begin
         clearvariables;
         addvariable('x', xVal);

          if evaluate(aExp, newval) then
             newval := trunc(newval * 0.1) * 10    // 계산과정 verboselist.text
          else
             ShowMessage(getlasterror);
      end;
   finally
      ExpressionEval.Free;
   end;
   Result := trunc(newval);
end;

{*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*}

function fn_get_taxrate_ja(amt: Integer): Integer;
var
  wADOQuery   : TADOQuery;
  MAX_SAL_AMT : Integer;
  TAX_NUJIN   : Integer;
  TAX         : Integer;
  formula     : String;
  NTYPE       : String;
  DFamCNT     : Integer;
begin
   Result := 0;
   i_NTMP1  := 0;

   // 과세 표준이 - 금액일 경우 처리 확인... 현재는 0로 하는데...- 계산도 한다고 하는데...
   // 확인 작업이 필요하다..20041027

   MAX_SAL_AMT := 0;  // 최대 기준금액
   TAX_NUJIN   := 0;
   TAX         := 0;

   i_NTMP1  := amt;

   //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;

         Sql.Text := ' SELECT A.FR_MONY,                     '
                   + '        A.REMARK                       '
                   + '   FROM GBGAPTAX A,                    '
                   + '        ( SELECT MAX(FR_MONY) FR_MONY, '
                   + '                 MAX(TO_MONY) TO_MONY, '
                   + '                 MAX(YR)      YR       '
                   + '            FROM GBGAPTAX ) B          '
                   + '  WHERE A.FR_MONY = B.FR_MONY          '
                   + '    AND A.TO_MONY = B.TO_MONY          '
                   + '    AND A.YR      = B.YR               '
                   + '    AND A.NDENF   = 0                  '
                   + '    AND A.NTYPE   = ''T''              ';
         Open;

         if RecordCount > 0 then
            MAX_SAL_AMT := FieldByName('FR_MONY').AsInteger;

         if MAX_SAL_AMT < amt then
         begin
            i_NTMP1   := MAX_SAL_AMT;
            TAX_NUJIN := CalcNuJin(Trim(FieldByName('FR_MONY').AsString), amt);
         end
         else
            i_NTMP1   := amt;

         DFamCNT := fn_get_buyang_n_tax(tsb_ID, NTYPE);

         Sql.Text := ' SELECT A.*                             '
                   + '   FROM GBGAPTAX A,                     '
                   + '        (                               '
                   + '           SELECT MIN(FR_MONY) FR_MONY, '
                   + '                  MIN(TO_MONY) TO_MONY, '
                   + '                  MAX(YR)      YR       '
                   + '             FROM GBGAPTAX              '
//                   + '            WHERE TO_MONY >= :FR_MONY   '
                   + '            WHERE TO_MONY > :FR_MONY   '
                   + '                 ) B                    '
                   + '  WHERE A.YR      = B.YR                '
                   + '    AND A.FR_MONY = B.FR_MONY           '
                   + '    AND A.TO_MONY = B.TO_MONY           '
                   + '    AND NDENF = :FNO                    '
                   + '    AND NTYPE = :NTYPE                  ';

         Parameters.ParamByName('FR_MONY').Value := i_NTMP1;
         Parameters.ParamByName('FNO').Value     := DFamCNT;
         Parameters.ParamByName('NTYPE').Value   := NTYPE;
         Open;

         TAX := FieldByName('GAP_MONY').AsInteger;

         if RecordCount > 0 then
         begin
            wADOQuery.Destroy;
         end;
      except
         on E: Exception do
         begin
            wADOQuery.Destroy;
         end;
      end;
   end;


   Result := TAX_NUJIN + TAX;

   MsgListBox.Items.Add('( ' + tsb_ID + ' ) 산출세액 : ' + FormatFloat('#,###', Result));
   MsgListBox.Repaint;
end;


{*----------------------------------------------------------------------------*
 *                급여계산 실적 저장                                          *
 *----------------------------------------------------------------------------*}

function fn_update_tax(): Integer;
begin
    Result := update_tax_gbpywelm(); //*     월별급여/상여 table              */
end;

{*----------------------------------------------------------------------------*
 *     세금계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*}

function update_tax_gbpywelm(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;

    i_return := 0;
    sSql := 'UPDATE   GBPYWELM   SET                             ' +
            '    GTAX      =  '   + IntToStr(tsb_GTAX) + '  ,  ' +
            '    JTAX      =  '   + IntToStr(tsb_JTAX) + '  ,  ' +
            '    EDIT_DTE  =  CONVERT(CHAR(8),getdate() ,112) ,  ' + //*      수정일                  */
            '    EDIT_ID   =  ''' + ID_WK              + '''     ' + //*      수정자                  */
            'where YR      =  ''' + Copy(PAY_DT,1,4)   + '''     ' +
            '  and ID      =  ''' + tsb_ID             + '''     ';

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;

    with wADOQuery do
    begin
        try
            Close;
            wRc := begin_work(wADOQuery);
            Sql.Clear;
            Sql.Add(sSql);
            ExecSql;
        except
            on E: Exception do
            begin
                wRc := rollback_work(wADOQuery);
                g_error := TRUE;
                wADOQuery.Destroy;
                Result := FAILURE;
                ShowMessage('세금차액테이블 수정 실패' + #13#10 + '[' + E.Message + ']');
                Exit;
            end;
        end;
    end;
    wRc := commit_work(wADOQuery);
    wADOQuery.Destroy;
    Result := SUCCESS;
end;



end.
{*============================================================================*/
/*-------      세  금  계  산  프  로  그  램    E  N  D  !          ---------*/
/*============================================================================*}

