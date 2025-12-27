{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 근로소득 정산                                       |
|    3. PROGRAM    명  : 재입사자 근로소득정산 자료 전근무지로 이관작업      |
|    4. PROGRAM    ID  : gby_p_07.pc                                         |
|    5. 작   성    일  : 1999.11.10              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
*****************************************************************************}
unit gby_p_07;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj ,  ADODB,
  DBClient, DBCtrls, Mask, Clipbrd, Variants, DateUtils;

var
    aadjmt_dt     : String;
    ajobtype1_cd  : String;
    arow_cnt      : String;
    aid_calc      : String;
    abef_id_calc  : String;
    abef_adjmt_dt : String;
    aid_wk        : String;

    function  gby_calc07_proc( var oerrmsg : String;
                                   iadjmt_dt : String;
                                   ijobtype1_cd : String;
                                   iROW_CNT : String;
                                   ITEM_LIST : Variant;
                                   iid_wk : String):Integer;
    function fn_moveto_before_work():Integer;
    function  fn_get_seq():Integer;
    function fn_update_gbbfwkpt():Integer;

implementation
uses GBDMT, comfunc, pay,
    GBYRADJT,    //* 근로소득정산 실적 테이블               */
    GBBFWKPT;    //* 근로소득정산 전근무지 테이블           */

function  gby_calc07_proc( var oerrmsg : String;
                               iadjmt_dt : String;
                               ijobtype1_cd : String;
                               iROW_CNT : String;
                               ITEM_LIST : Variant;
                               iid_wk : String):Integer;
var
  i, count : Integer;
  wADOQuery : TADOQuery;
  wRc : Integer;
  fail_sum : Integer;
begin
    Result := 0;
    fail_sum := 0;

    i_CALC_CNT := 0; //* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

    aadjmt_dt    := '';
    ajobtype1_cd := '';
    arow_cnt     := '';
    aid_wk       := '';

    aadjmt_dt     := iadjmt_dt    ;    
    ajobtype1_cd  := ijobtype1_cd ;
    arow_cnt      := iROW_CNT     ;
    aid_wk        := iid_wk;

    ADJMT_DT    := aadjmt_dt   ;
    JOBTYPE1_CD := ajobtype1_cd;
    ROW_CNT     := arow_cnt    ;
    ID_WK       := aid_wk      ;

          //* 작업에 사용되는 변수를 모두 지운다 */
    //clear_adj_all_variables();

    count := StrToInt(ROW_CNT);

    //* 개인번호 갯수 만큼 루프를 돌린다 */
    for i := 0 to count - 1 do
    begin
        ID_CALC      := '';      //*    개인번호 clear      */
        BEF_ID_CALC  := '';      //*    이전 개인번호 clear */
        BEF_ADJMT_DT := '';      //*    이전 정산이랒 clear */

        ID_CALC := Copy(ITEM_LIST[i], 14, 5);  //*작업할 개인번호*/
        BEF_ID_CALC := Copy(ITEM_LIST[i], 9, 5 ); //* 이전 개인번호 */
        BEF_ADJMT_DT := Copy(ITEM_LIST[i], 1, 8 ); //* 이전 정산일자 */

//printf("\n ID_CALC = %s, BEF_ID_CALC = %s, BEF_ADJMT_DT = %s", ID_CALC.arr, BEF_ID_CALC.arr, BEF_ADJMT_DT.arr );
        {*----------------------------------------------------------------*
        *  MAIN 모듈                                      *
        *----------------------------------------------------------------*}
        i_CALC_CNT := count; //*부분계산이면 i_CALC_CNT가 0보다 커진다.*/

        fail_sum := fn_moveto_before_work();
    end;

    oerrmsg := IntToStr( fail_sum )+' 건 저장 실패';

//*    exit(0);  어떤 값을 리턴할 지는 더 생각하여야 함.*/
    Result := g_error;
    
end;

{*----------------------------------------------------------------------------*
 *    이관 작업                                                               *
 *----------------------------------------------------------------------------*}
function fn_moveto_before_work():Integer;
var
  fail_cnt : Integer;
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;
    fail_cnt := 0;

    i_SEQ := 0;

//printf("\n bef_adjmt_dt = %s, ID_CALC = %s", BEF_ADJMT_DT.arr, ID_CALC.arr );


{*-----------------------------------------------------------------------
    근로소득정산 TABLE을 읽는다.
-------------------------------------------------------------------------*}
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    wRc := begin_work(wADOQuery);
    With wADOQuery do
    begin
      try
        Sql.Clear;
        Sql.Add('select  /*+ rule */              ');
        Sql.Add('        ID               ,       ');  //*P  개인번호                       */
        Sql.Add('        JOBTYPE_CD       ,       ');  //*   직종코드                       */ 
        Sql.Add('        NM               ,       ');  //*   성명                           */ 
        Sql.Add('        SSN              ,       ');  //*   주민등록번호                   */ 
        Sql.Add('        JOBTYPE1_CD      ,       ');  //*   직종구분                       */ 
        Sql.Add('        POSRK_CD         ,       ');  //*   직급코드                       */ 
        Sql.Add('        NEW_PYSTEP       ,       ');  //*   최신호봉                       */ 
        Sql.Add('        OLD_PYSTEP       ,       ');  //*   구호봉                         */ 
        Sql.Add('        CU_DUTY_CD       ,       ');  //*   현재직책코드                   */ 
        Sql.Add('        COST_UNT_CD      ,       ');  //*   책임회계단위코드               */ 
        Sql.Add('        IN_HOSPI_DT      ,       ');  //*   입사일자                       */ 
        Sql.Add('        NOW_PY_SUM       ,       ');  //*   현근무지급여총액          1    */ 
        Sql.Add('        NOW_B_SUM        ,       ');  //*   현근무지상여총액          2    */ 
        Sql.Add('        PRE_PY_SUM       ,       ');  //*   전근무지급여총액          3    */ 
        Sql.Add('        PRE_B_SUM        ,       ');  //*   전근무지상여총액          4    */ 
        Sql.Add('        PRE_PY_SUM1      ,       ');  //*   전근무지급여총액          5    */ 
        Sql.Add('        PRE_B_SUM2       ,       ');  //*   전근무지상여총액          6    */ 
        Sql.Add('        OTH_NTAX         ,       ');  //*   기타비과세                9    */ 
        Sql.Add('        INSMONY_D        ,       ');  //*   보험료공제액             11    */ 
        Sql.Add('        INCM_DCSN        ,       ');  //*   소득결정세액             46    */ 
        Sql.Add('        DC_R_TAX                 ');  //*   결정주민세               48    */ 
        Sql.Add(' from  GBYRADJT                  ');  
        Sql.Add('where  ADJMT_DT = '''+BEF_ADJMT_DT+'''  ');  
        Sql.Add('  and  ID       = '''+BEF_ID_CALC+'''   ');  

        Open;
      except
          on E: Exception do
          begin
             wRc := rollback_work(wADOQuery);
             wADOQuery.Destroy;
             ShowMessage('cursor ADJMAS error' +#13#10+ '[' + E.Message + ']');
             Exit;
          end;
      end;

      while not Eof do
      begin
        //* 작업에 사용되는 변수를 모두지운다. */
        //clear_adj_all_variables();

        tad_ID          := FieldByName('ID').AsString;                //*P  개인번호                     */
        tad_JOBTYPE_CD  := FieldByName('JOBTYPE_CD').AsString;        //*   직종코드                     */
        tad_NM          := FieldByName('NM').AsString;                //*   성명                         */
        tad_SSN         := FieldByName('SSN').AsString;               //*   주민등록번호                 */
        tad_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString;       //*   직종구분                     */
        tad_POSRK_CD    := FieldByName('POSRK_CD').AsString;          //*   직급코드                     */
        tad_NEW_PYSTEP  := FieldByName('NEW_PYSTEP').AsString;        //*   최신호봉                     */
        tad_OLD_PYSTEP  := FieldByName('OLD_PYSTEP').AsString;        //*   구호봉                       */
        tad_CU_DUTY_CD  := FieldByName('CU_DUTY_CD').AsString;        //*   현재직책코드                 */
        tad_COST_UNT_CD := FieldByName('COST_UNT_CD').AsString;       //*   책임회계단위코드             */
        tad_IN_HOSPI_DT := FieldByName('IN_HOSPI_DT').AsString;       //*   입사일자                     */
        tad_NOW_PY_SUM  := FieldByName('NOW_PY_SUM').AsInteger ;      //*   현근무지급여총액          1  */
        tad_NOW_B_SUM   := FieldByName('NOW_B_SUM').AsInteger  ;       //*   현근무지상여총액          2  */
        tad_PRE_PY_SUM  := FieldByName('PRE_PY_SUM').AsInteger ;       //*   전근무지급여총액          3  */
        tad_PRE_B_SUM   := FieldByName('PRE_B_SUM').AsInteger  ;       //*   전근무지상여총액          4  */
        tad_PRE_PY_SUM1 := FieldByName('PRE_PY_SUM1').AsInteger;       //*   전근무지급여총액          5  */
        tad_PRE_B_SUM2  := FieldByName('PRE_B_SUM2').AsInteger ;       //*   전근무지상여총액          6  */
        tad_OTH_NTAX    := FieldByName('OTH_NTAX').AsInteger   ;       //*   기타비과세                9  */
        tad_INSMONY_D   := FieldByName('INSMONY_D').AsInteger  ;       //*   보험료공제액             11  */
        tad_INCM_DCSN   := FieldByName('INCM_DCSN').AsInteger  ;       //*   소득결정세액             46  */
        tad_DC_R_TAX    := FieldByName('DC_R_TAX').AsInteger   ;       //*   결정주민세               48  */

        //* 급여액 */
        tbf_PY_SUM   :=  tad_NOW_PY_SUM     +      //*   현근무지급여총액          1  */
                         tad_PRE_PY_SUM     +      //*   전근무지급여총액          3  */
                         tad_PRE_PY_SUM1    ;      //*   전근무지급여총액          5  */

        //* 상여액 */
        tbf_BNS_SUM  :=  tad_NOW_B_SUM      +      //*   현근무지상여총액          2  */
                         tad_PRE_B_SUM      +      //*   전근무지상여총액          4  */
                         tad_PRE_B_SUM2     ;      //*   전근무지상여총액          6  */

        //* 비과세 - 필요경비 2에 들어간다.*/
        tbf_NEEDMNY2 :=  tad_OTH_NTAX       ;      //*   기타비과세                9  */

        //* 보험료(의료보험+고용보험)      */
        tbf_INSMONY   :=  tad_INSMONY_D      ;      //*   보험료공제액             11  */

        //* 결정소득세       */
        tbf_INCOM_TAX :=  tad_INCM_DCSN      ;      //*   소득결정세액             46  */

        //* 결정주민세       */
        tbf_RESID_TAX :=  tad_DC_R_TAX       ;      //*   결정주민세               48  */


        //* 전근무지순번  - 입력되어있는 전근무지의 맨 마지막 순번으로   */
        i_SEQ := fn_get_seq();


        //dce_dbgwrite (DCE_LOG_ERROR,"<update 직전1>. PY_SUM = %d, BNS_SUM = %d, NEEDMNY2 = %d, INSMONY = %d \n",
        //                                         tbf_PY_SUM,  tbf_BNS_SUM,  tbf_NEEDMNY2,  tbf_NEEDMNY2 );

        //dce_dbgwrite (DCE_LOG_ERROR,"<update 직전2>. tbf_INCOM_TAX = %d, tbf_RESID_TAX = %d \n",
        //                                             tbf_INCOM_TAX,      tbf_RESID_TAX );

        if ( fn_update_gbbfwkpt() <> SUCCESS ) then    //* 저장. 실패값은 + 시킨다.*/
            Inc(fail_cnt);

        Next;
      end;
    end;  //* end of while- 모든 해당직원의 급여를 계산한다. */

    if ( fail_cnt > 1 ) then
    begin
        wRc := rollback_work(wADOQuery);
    end
    else
    begin
        wRc := commit_work(wADOQuery);
    end;

//printf("\n fail_cnt = %d", fail_cnt );
    wADOQuery.Destroy;

    Result := fail_cnt;
end;

{*********************************************
  전근무지 순번 구하는 함수
**********************************************}
function  fn_get_seq():Integer;
var
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    Result := 0;
    i_NTMP1 := 0;

    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    With wADOQuery do
    begin
      try
        Close;
        Sql.Clear;

        Sql.Add('SELECT MAX( PRWRK_SEQ )  FROM GBBFWKPT     ');
        Sql.Add('WHERE ADJMT_DT = ''' + ADJMT_DT + '''   ');
        Sql.Add('  AND ID       = ''' + tad_ID   + '''    ');

        Open;
        i_NTMP1 := Fields[0].AsInteger;
    except
        on E: Exception do
        begin
           wADOQuery.Destroy;
           ShowMessage('전근무지 순번구하기 오류이다' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;
  end;

  wADOQuery.Destroy;

  Inc(i_NTMP1);

  Result := i_NTMP1;

end;

{**************************************
  전근무지 급여 내역 테이블로 저장
**************************************}
function fn_update_gbbfwkpt():Integer;
var
  fail_cnt : Integer;
  wADOQuery : TADOQuery;
  sSql : String;
  wRc : Integer;
begin
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GBDMS.ADOConnection1;
    With wADOQuery do
    begin
      try
        Sql.Clear;
        Sql.Add('      insert into  GBBFWKPT                ');
        Sql.Add('      (                                    ');
        Sql.Add('          ID          ,                    '); //* 개인번호         */
        Sql.Add('          ADJMT_DT    ,                    '); //* 정산년도         */
        Sql.Add('          PRWRK_SEQ   ,                    '); //* 전근무지순번     */
        Sql.Add('          PRWRK_CD    ,                    '); //* 전근무지코드     */
        Sql.Add('          BUISNO      ,                    '); //* 사업자등록번호   */
        Sql.Add('          CO_NM       ,                    '); //* 사업자명         */
        Sql.Add('          JOBTYPE_CD  ,                    '); //* 직종코드         */
        Sql.Add('          NM          ,                    '); //* 성명             */
        Sql.Add('          SSN         ,                    '); //* 주민등록번호     */
        Sql.Add('          JOBTYPE1_CD ,                    '); //* 대분직종코드     */
        Sql.Add('          POSRK_CD    ,                    '); //* 직급코드         */
        Sql.Add('          NEW_PYSTEP  ,                    '); //* 호봉             */
        Sql.Add('          OLD_PYSTEP  ,                    '); //* 호봉(OLD)        */
        Sql.Add('          CU_DUTY_CD  ,                    '); //* 현재직책코드     */
        Sql.Add('          COST_UNT_CD ,                    '); //* 책임회계단위코드 */
        Sql.Add('          IN_HOSPI_DT ,                    '); //* 입사일자         */
        Sql.Add('          PY_SUM      ,                    '); //* 급여총액     1   */
        Sql.Add('          BNS_SUM     ,                    '); //* 상여총액     2   */
        Sql.Add('          INSMONY     ,                    '); //* 보험료       3   */
        Sql.Add('          NEEDMNY2    ,                    '); //* 필요경비２   7 - 비과세금액  */
        Sql.Add('          INCOM_TAX   ,                    '); //* 결정소득세       */
        Sql.Add('          RESID_TAX   ,                    '); //* 결정주민세       */
        Sql.Add('          EDIT_DT     ,                    '); //* 수정일           */
        Sql.Add('          EDIT_ID                          '); //* 수정자           */
        Sql.Add('      )                                    ');
        Sql.Add('values                                     ');
        Sql.Add('     (    '''+ID_CALC+'''       ,          '); //* 작업자 개인번호  */
        Sql.Add('          '''+ADJMT_DT+'''      ,          '); //* 정산년도         */
        Sql.Add('          '+IntToStr(i_SEQ)+'   ,          '); //* 전근무지순번     */
        Sql.Add('          ''33''                ,          '); //* 전근무지코드   - 서울대병원은 '33'으로 고정  */
        Sql.Add('          ''2088201633''        ,          '); //* 사업자등록번호   */
        Sql.Add('          ''서울대학교병원''    ,          '); //* 사업자명         */
        Sql.Add('          ltrim(rtrim('''+tad_JOBTYPE_CD +''')) ,            '); //* 직종코드         */
        Sql.Add('          ltrim(rtrim('''+tad_NM+'''))          ,            '); //* 성명             */
        Sql.Add('          ltrim(rtrim('''+tad_SSN+'''))         ,            '); //* 주민등록번호     */
        Sql.Add('          ltrim(rtrim('''+tad_JOBTYPE1_CD+''')) ,            '); //* 대분직종코드     */
        Sql.Add('          ltrim(rtrim('''+tad_POSRK_CD+'''))    ,            '); //* 직급코드         */
        Sql.Add('          ltrim(rtrim('''+tad_NEW_PYSTEP+'''))  ,            '); //* 호봉             */
        Sql.Add('          ltrim(rtrim('''+tad_OLD_PYSTEP+'''))  ,            '); //* 호봉(OLD)        */
        Sql.Add('          ltrim(rtrim('''+tad_CU_DUTY_CD +''')) ,            '); //* 현재직책코드     */
        Sql.Add('          ltrim(rtrim('''+tad_COST_UNT_CD+''')) ,            '); //* 책임회계단위코드 */
        Sql.Add('          ltrim(rtrim('''+tad_IN_HOSPI_DT+''')) ,            '); //* 입사일자         */
        Sql.Add('          '+IntToStr(tbf_PY_SUM)+'           ,          '); //* 급여총액     1   */
        Sql.Add('          '+IntToStr(tbf_BNS_SUM)+'        ,            '); //* 상여총액     2   */
        Sql.Add('          '+IntToStr(tbf_INSMONY)+'        ,            '); //* 보험료       3   */
        Sql.Add('          '+IntToStr(tbf_NEEDMNY2)+'       ,            '); //* 필요경비２   7 - 비과세금액  */
        Sql.Add('          '+IntToStr(tbf_INCOM_TAX)+'      ,            '); //* 결정소득세       */
        Sql.Add('          '+IntToStr(tbf_RESID_TAX)+'      ,            '); //* 결정주민세       */
        Sql.Add('          convert(char(8),getdate(),112), '); //*      수정일                  */
        Sql.Add('          '''+ID_WK+'''                           '); //*      수정자                  */
        Sql.Add('     )                                     ');
        ExecSql;
        wADOQuery.Destroy;
    except
        on E: Exception do
        begin
           g_error := TRUE;         //*  sql error                  */
           wADOQuery.Destroy;
           ShowMessage('전근무지  DB저장 error' +#13#10+ '[' + E.Message + ']');
           Result := FAILURE;
        end;
    end;
  end;
  Result := SUCCESS;
end;

{*============================================================================*/
/*-----  ＴＨＥ   ＥＮＤ   ＯＦ   시간제  급여계산   ＰＲＯＧＲＡＭ  ---------*/
/*============================================================================*}
end.
