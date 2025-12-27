{*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 세금계산처리                                        |
|    3. PROGRAM    명  : 소급 세금계산처리                                 |
|    4. PROGRAM    ID  : gbx_p_01.pc                                         |
|    5. 작   성    일  : 1999.04.21              작 성 자 : 권혁준           |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbx_p_01.def                             |
|    9. 수         정  : 1999.09.02 세법 변경으로 인해 차액분 산출 등..      |
|                        1999.09.05 세금계산 처리시 옵션을 받도록 수정       |
*****************************************************************************}
unit gbs_px_01;

interface
uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
     DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
     tss_BNS_GATAX_C_1: LongInt;
     tss_BNS_RES_TAX_1: LongInt;
     MsgListBox: TListBox;
function GNRO_MAX: LongInt; //*  근로소득      공제한도액  */
function GNRO_BASE: LongInt; //*  근로소득      공제기준액  */
function BASE_GJ: LongInt; //*  기초          공제액      */
function WIFE_GJ: LongInt; //*  배우자        공제액      */
function FMLY_GJ: LongInt; //*  부양가족      공제액      */
function SOSU_GJ: LongInt; //*  소수공제자 추가 공제액    */
function SPEC_GJ: LongInt; //*  표준(특별)    공제액      */

function gbsx_calc01_proc(
 var oerrmsg: string;
     ipay_dt: string;
     ipay_cd: string;
     ijobtype1_cd: string;
     ioption_cls: string;
     ROW_CNT: Variant;
     ITEM_LIST: Variant;
     iid_wk: string;
     ikita2: string;
     iBns_Moneh: string;
     mListBox: TListBox): Integer;

function calc_month_tax(): LongInt;
function fn_get_taxrate(amt: Integer): Integer;
function fn_get_taxrate_3(amt: Integer): Integer;
function fn_get_gigum(): Integer;
function fn_get_gnsogj(amt: Integer): Integer;
function fn_get_taxid(): Integer;
function fn_calc_charaek(): Integer; //* 1999년 9월 세법개정으로 인한 함수 */
function get_fix_dedmn(): Integer;
function fn_update_tax(): Integer;
function is_bonus_mm(): Integer;
function update_tax_gbsacott(): Integer;

procedure fn_calc_tax();
procedure get_BNS_TAX();
procedure get_BNS_TAX_1_Month();

implementation
uses comfunc, pay, mUtils,
     GBSALBCT, //* 급여기본정보 테이블 */
     GBPYNMMT, //* 급여항목금액 테이블 */
     GBCARECT, //* 의료보험금액 테이블 */
     GBTAXRAT, //* 급여세율 테이블     */
     GBSASOCT, //* 월별 급여 테이블    */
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

function gbsx_calc01_proc(
 var oerrmsg: string;
     ipay_dt: string;
     ipay_cd: string;
     ijobtype1_cd: string;
     ioption_cls: string;
     ROW_CNT: Variant;
     ITEM_LIST: Variant;
     iid_wk: string;
     ikita2: string;
     iBns_Moneh: string;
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
     apay_cd := '';
     ajobtype1_cd := '';
     aoption_cls := '';
     aid_calc := '';
     aid_wk := '';
     akita2 := '';
     temp_BNS_MONTH := '';

     apay_dt := ipay_dt;
     apay_cd := ipay_cd;
     ajobtype1_cd := ijobtype1_cd;
     aoption_cls := ioption_cls;
     aid_wk := iid_wk;
     akita2 := ikita2;
     MsgListBox := mListBox;

     PAY_DT := apay_dt;
     PAY_CD := apay_cd;
     JOBTYPE1_CD := ajobtype1_cd;
     OPTION_CLS := aoption_cls;
     ID_WK := aid_wk;
     temp_BNS_MONTH := iBns_Moneh;
     MsgListBox.Clear;

     //* 세금계산에 사용되는 변수를 모두 지운다 */
     clear_all_variables();

     //* 급여작업/기준일, 근태기준일을 구한다. */
     if (get_last_pay_working_day() = FAILURE) then
     begin
          Result := 99;
          oerrmsg := '급여작업/기준일, 근태기준일 구하기 오류입니다.';
          Exit;
     end;

     //* 월급여 공제기준금액들을 구한다.   */
     if (get_fix_dedmn() = FAILURE) then
     begin
          Result := 98;
          oerrmsg := '기준금액 읽기 error';
          Exit;
     end;

     count := StrToInt(ROW_CNT);

     if (count > 0) then //**일부 세금계산**/
     begin
          //* 개인번호 갯수 만큼 루프를 돌린다 */
          for i := 0 to count - 1 do
          begin
               ID_CALC := ''; //*    개인번호 clear      */
               aid_calc := '';
               ID_CALC := Copy(ITEM_LIST[i], 1, 5); //작업할 개인번호*/

               {******************************************************************
               *  세금계산 MAIN 모듈                                             *
               *******************************************************************}
               fail_sum := calc_month_tax();
          end;
     end
     else //**전체 세금계산**/
     begin
          ID_CALC := ''; //*    개인번호 clear      */
          fail_sum := calc_month_tax();
     end;

     oerrmsg := IntToStr(fail_sum) + ' 건 저장 실패';

     //*    exit(0);  어떤 값을 리턴할 지는 더 생각하여야 함.*/
     result := g_error;

end;


{*----------------------------------------------------------------------------*
 *        월급상여 공제기준금액 설정                                          *
 *----------------------------------------------------------------------------*}

function get_fix_dedmn(): Integer;
var
     i: Integer;
     wADOQuery: TADOQuery;
     sSql: string;
     wRc: Integer;
begin
     Result := 0;

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     with wADOQuery do
     begin
          try
               Sql.Clear;
               sSql := 'SELECT  /*+ ALL_ROWS    */  ' +
                    '         ITM_LAR_CD,        ' +
                    '         ITM_SMA_CD,        ' +
                    '         ISNULL(ITM_MN, 0) AS ITM_MN  ' +
                    'FROM   GBSOPYNMMT               ' +
                    'WHERE  ITM_LAR_CD  = ''E1''  ' +
                    'ORDER BY 1,2                 ';

               Sql.Add(sSql);
               Open;
          except
               on E: Exception do
               begin
                    wADOQuery.Destroy;
                    ShowMessage('공제운영,공제기준액 오류' + #13#10 + '[' + E.Message + ']');
                    Exit;
               end;
          end;

          while not Eof do
          begin
               i := 0;

               c_CTMP1 := '';
               c_CTMP2 := '';
               i_NTMP1 := 0;

               c_CTMP1 := FieldByName('ITM_LAR_CD').AsString;
               c_CTMP2 := FieldByName('ITM_SMA_CD').AsString;
               i_NTMP1 := FieldByName('ITM_MN').AsInteger;

               i := StrToInt(c_CTMP2);
               TAX_BASE[i] := i_NTMP1;
               Next;
          end;
     end;
     wADOQuery.Destroy;

     Result := SUCCESS;
end;

{*----------------------------------------------------------------------------*
 *    세금계산 대상자 수를 구한다.                                            *
 *----------------------------------------------------------------------------*}

function fn_get_taxid(): Integer;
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
               sSql := 'select   /*+ rule */                             ' +
                    '          count(*)                               ' +
                    '   from   GBSASOCT                               ' +
                    '  where   PY_DT        = :PAY_DT                 ' +
                    '    and   PY_CD        = :PAY_CD                 ' +
                    '    and   HOSPI_CLS    = ''1''                   ' +
                    '    and   JOBTYPE1_CD  = :JOBTYPE1_CD            ' +
                    '    and   ID           = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )     ' +
                    '    and   PY_T_SUM > 0                           ';
               //**********and   ISNULL(LTRIM(RTRIM(RET_DT)), :PAY_DT ) = :PAY_DT ; ****/

               Sql.Add(sSql);
               Parameters.ParamByName('PAY_DT').Value := PAY_DT;
               Parameters.ParamByName('PAY_CD').Value := PAY_CD;
               Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
               Parameters.ParamByName('ID_CALC').Value := ID_CALC;

               Open;
               i_NTMP1 := Fields[0].AsInteger;
               wADOQuery.Destroy;
          except
               on E: Exception do
               begin
                    wADOQuery.Destroy;
                    ShowMessage('월별급여 실적 읽기 오류' + #13#10 + '[' + E.Message + ']');
                    Exit;
               end;
          end;
     end;
     Result := i_NTMP1;
end;

{*----------------------------------------------------------------------------*
 *    세금계산                                                                *
 *----------------------------------------------------------------------------*}

function calc_month_tax(): LongInt;
var
     i_sum, fail_cnt: Integer;
     wADOQuery: TADOQuery;
     sSql: string;
     wRc: Integer;
begin
     Result := 0;
     i_sum := 0;
     fail_cnt := 0;

     i_sum := fn_get_taxid();

     if (i_sum = 0) then //*  세금계산 대상자가 없다면  */
     begin
          Result := FAILURE;
          Exit;
     end;

     {*-----------------------------------------------------------------------
         월별급여 TABLE을 읽는다.
     -------------------------------------------------------------------------*}
     sSql := 'select  /*+ rule */                       ' +
          '       A.ID                            ,  ' + //*개인번호             */
     '       A.JOBTYPE_CD                    ,  ' + //*직종코드             */
     '       A.JOBTYPE1_CD                   ,  ' + //*대분직종-파트        */
     '       A.SPSE                          ,  ' + //*배우자               */
     '       A.DTAX_SPRT                     ,  ' + //*세공제 부양가족      */
     '       A.UNFEE_DEDCD                   ,   ' +
     '       SUM(  B.PYMT_HUND    ) as PYMT_HUND           ,  ' + //*본봉100%             */
     '       SUM(  B.PYMT_BON     ) as PYMT_BON            ,  ' + //*본봉                 */
     '       SUM(  B.DUTY_ALW     ) as DUTY_ALW            ,  ' + //*직책수당             */
     '       SUM(  B.JOB_ALW      ) as JOB_ALW             ,  ' + //*직무수당             */
     '       SUM(  B.TRT_ALW      ) as TRT_ALW             ,  ' + //*진료수당             */
     '       SUM(  B.PRTRT_ALW    ) as PRTRT_ALW           ,  ' + //*지정진료수당         */
     '       SUM(  B.TECH_ALW     ) as TECH_ALW            ,  ' + //*기술수당             */
     '       SUM(  B.MNTR_ALW     ) as MNTR_ALW            ,  ' + //*출납수당             */
     '       SUM(  B.SPEC_ALW     ) as SPEC_ALW            ,  ' + //*별정수당             */
     '       SUM(  B.AUDT_ALW     ) as AUDT_ALW            ,  ' + //*감사수당             */
     '       SUM(  B.SEC_ALW      ) as SEC_ALW             ,  ' + //*비서수당             */
     '       SUM(  B.LDR_ALW      ) as LDR_ALW             ,  ' + //*반장수당             */
     '       SUM(  B.FXMN_ALW     ) as FXMN_ALW            ,  ' + //*정액수당             */
     '       SUM(  B.LTERM_ALW    ) as LTERM_ALW           ,  ' + //*장기근속수당         */
     '       SUM(  B.LVSPRT_ALW   ) as LVSPRT_ALW          ,  ' + //*가계보조수당         */
     '       SUM(  B.MEAL_SPRT_M  ) as MEAL_SPRT_M         ,  ' + //*급식보조비           */
     '       SUM(  B.TRAF_SPRT_M  ) as TRAF_SPRT_M         ,  ' + //*교통보조비           */
     '       SUM(  B.FAMLY_ALW    ) as FAMLY_ALW           ,  ' + //*가족수당             */
     '       SUM(  B.DNGR_ALW     ) as DNGR_ALW            ,  ' + //*위험수당             */
     '       SUM(  B.DWOO_ALW     ) as DWOO_ALW            ,  ' + //*대우수당             */
     '       SUM(  B.OTH1_ALW     ) as OTH1_ALW            ,  ' + //*기타수당1            */
     '       SUM(  B.OTH2_ALW     ) as OTH2_ALW            ,  ' + //*기타수당2            */
     '       SUM(  B.OTH3_ALW     ) as OTH3_ALW            ,  ' + //*기타수당3            */
     '       SUM(  B.OTHER_PY1    ) as OTHER_PY1           ,  ' + //*기타지급1            */
     '       SUM(  B.OTHER_PY2    ) as OTHER_PY2           ,  ' + //*기타지급2            */
     '       SUM(  B.TEEN_FEE     ) as TEEN_FEE            ,  ' + //*중고학자금           */
     '       SUM(  B.UNIV_SPRT    ) as UNIV_SPRT           ,  ' + //*대학학비보조         */
     '       SUM(  B.PRMT_ALW     ) as PRMT_ALW            ,  ' + //*업무보조비           */
     '       SUM(  B.HOLI_ALW     ) as HOLI_ALW            ,  ' + //*휴일근무수당         */
     '       SUM(  B.OT_ALW       ) as OT_ALW              ,  ' + //*시간외수당           */
     '       SUM(  B.NGT_ALW      ) as NGT_ALW             ,  ' + //*야간근무수당         */
     '       SUM(  B.NNGT_ALW     ) as NNGT_ALW            ,  ' + //*통상야근수당         */
     '       SUM(  B.PTM_PTMPY    ) as PTM_PTMPY           ,  ' + //*시간제시간급         */
     '       SUM(  B.PTM_OTPY     ) as PTM_OTPY            ,  ' + //*시간제ＯＴ수당       */
     '       SUM(  B.BNS          ) as BNS                 ,  ' + //*상여금               */
     '       SUM(  B.SPC_BNS      ) as SPC_BNS             ,  ' + //*특별상여금           */
     '       SUM(  B.PTRAIN_MN    ) as PTRAIN_MN           ,  ' + //*체력단련비           */
     '       SUM(  B.ATT_ALW      ) as ATT_ALW             ,  ' + //*정근수당             */
     '       SUM(  B.INCNTIV      ) as INCNTIV             ,  ' + //*성과급               */
     '       SUM(  B.NOREST_ALW   ) as NOREST_ALW          ,  ' + //*연월차수당           */
     '       SUM(  B.PY_GATAX     ) as PY_GATAX            ,  ' + //*급여갑근세           */
     '       SUM(  B.PY_TAX_D     ) as PY_TAX_D            ,  ' + //*급여세액공제         */
     '       SUM(  B.PY_FUND_MN   ) as PY_FUND_MN          ,  ' + //*급여기금출연금       */
     '       SUM(  B.PY_GATAX_C   ) as PY_GATAX_C          ,  ' + //*갑근세징수액         */
     '       SUM(  B.PY_RES_TAX   ) as PY_RES_TAX          ,  ' + //*급여주민세           */
     '       SUM(  B.BNS_GATAX    ) as BNS_GATAX           ,  ' + //*상여갑근세           */
     '       SUM(  B.BNS_TAX_D    ) as BNS_TAX_D           ,  ' + //*상여세액공제         */
     '       SUM(  B.BNS_FUND_MN  ) as BNS_FUND_MN         ,  ' + //*상여기금출연         */
     '       SUM(  B.BNS_GATAX_C  ) as BNS_GATAX_C         ,  ' + //*상여갑근세징수       */
     '       SUM(  B.BNS_RES_TAX  ) as BNS_RES_TAX         ,  ' + //*상여주민세           */
     '       SUM(  B.JAEH_SVG     ) as JAEH_SVG            ,  ' + //*재형저축             */
     '       SUM(  B.WKER_SVG     ) as WKER_SVG            ,  ' + //*근로자장기저축       */
     '       SUM(  B.RURAL_TAX    ) as RURAL_TAX           ,  ' + //*농어촌특별세         */
     '       SUM(  B.EXEMPT       ) as EXEMPT              ,  ' + //*비과세               */
     '       SUM(  B.TEACH_MN     ) as TEACH_MN            ,  ' + //*교원공제금           */
     '       SUM(  B.TEACH_LND    ) as TEACH_LND           ,  ' + //*교원공제대출         */
     '       SUM(  B.NPEN_MONY    ) as NPEN_MONY           ,  ' + //*국민연금             */
     '       SUM(  B.CAREINS_MN   ) as CAREINS_MN          ,  ' + //*의료보험료           */
     '       SUM(  B.VILBNK_RPY   ) as VILBNK_RPY          ,  ' + //*마을금고상환         */
     '       SUM(  B.UNFEE_DED    ) as UNFEE_DED           ,  ' + //*노조회비             */
     '       SUM(  B.DON_DED      ) as DON_DED             ,  ' + //*기숙사비             */
     '       SUM(  B.LFUND_DED    ) as LFUND_DED           ,  ' + //*장기발전기금         */
     '       SUM(  B.ASCN_DED     ) as ASCN_DED            ,  ' + //*간호협회비           */
     '       SUM(  B.HAMSU_DED    ) as HAMSU_DED           ,  ' + //*함수회비             */
     '       SUM(  B.PARKI_DED    ) as PARKI_DED           ,  ' + //*주차요금             */
     '       SUM(  B.BNKLN_DED    ) as BNKLN_DED           ,  ' + //*은행대출상환         */
     '       SUM(  B.DONAT_MONY   ) as DONAT_MONY          ,  ' + //*기부금               */
     '       SUM(  B.OTH_TENNIS   ) as OTH_TENNIS          ,  ' + //*기타테니스           */
     '       SUM(  B.OTH_DR       ) as OTH_DR              ,  ' + //*기타의국             */
     '       SUM(  B.OTH_INLAB    ) as OTH_INLAB           ,  ' + //*기타내과임상         */
     '       SUM(  B.OTH_D_MN1    ) as OTH_D_MN1           ,  ' + //*기타공제금액1        */
     '       SUM(  B.OTH_D_MN2    ) as OTH_D_MN2           ,  ' + //*기타공제금액2        */
     '       SUM(  B.DEPOSIT      ) as DEPOSIT             ,  ' + //*정산예치금           */
     '       SUM(  B.BOOK_MAGA    ) as BOOK_MAGA           ,  ' + //*도서잡지대           */
     '       SUM(  B.EMP_INS      ) as EMP_INS             ,  ' + //*고용보험             */
     '       SUM(  B.INDI_INS     ) as INDI_INS            ,  ' + //*산재보험             */
     '       SUM(  B.D_MONY_SUM   ) as D_MONY_SUM          ,  ' + //*공제액계             */
     '       SUM(  B.PY_T_SUM     ) as PY_T_SUM            ,  ' + //*급여총액             */
     '       SUM(  B.NETINCOM     ) as NETINCOM            ,  ' + //*실수령액             */
     '       SUM(  B.CREDIT_FS    ) as CREDIT_FS           ,  ' + //*채권가압류           */
     '       SUM(  B.ONWTCH_MN    ) as ONWTCH_MN           ,  ' + //*당직비               */
     '       SUM(  B.TVAC_BON     ) as TVAC_BON            ,  ' + //*명절휴가비           */
     '       SUM(  B.RSRCH_ALW    ) as RSRCH_ALW           ,  ' + //*연구보조비           */
     '       SUM(  B.NT_TEACH_S   ) as NT_TEACH_S          ,  ' + //*국고교원보조         */
     '       SUM(  B.FX_EDU_S     ) as FX_EDU_S            ,  ' + //*정액교육지원비       */
     '       SUM(  B.TEXT_RSRCH   ) as TEXT_RSRCH          ,  ' + //*교재연구비           */
     '       SUM(  B.PROF_RSRCH   ) as PROF_RSRCH          ,  ' + //*교수직연구비         */
     '       SUM(  B.PROF_DENBN   ) as PROF_DENBN          ,  ' + //*교수직치과성과급     */
     '       SUM(  B.TVAC_WKALW   ) as TVAC_WKALW          ,  ' + //*명절근무수당         */
     '       SUM(  B.SP_C_ALW     ) as SP_C_ALW            ,  ' + //*별정직책수당         */
     '       SUM(  B.SP_P_ALW     ) as SP_P_ALW            ,  ' + //*별정업무보조수당     */
     '       SUM(  B.SP_E_ALW     ) as SP_E_ALW            ,  ' + //*별정전문직수당       */
     '       SUM(  B.COO_TRT_ALW  ) as COO_TRT_ALW         ,  ' + //*별정전문직수당       */
     '       SUM(  B.NORMAL_SAL   ) as NORMAL_SAL,             ' + //*통상임금             */
     '       SUM(  B.IM_DANG_ALW  ) as IM_DANG_ALW,             ' + //*통상임금             */
     '       SUM(  B.HEALTH_ALW   ) aS HEALTH_ALW,             ' +
     '       SUM(  B.EM_DANG_ALW  ) as EM_DANG_ALW             ' + //*통상임금             */
     ' from  GBSALBCT A, GBSASOCT B               ' +
          'where  B.PY_DT       = ''' + PAY_DT + '''   ' +
          '  and  B.PY_CD       = ''' + PAY_CD + '''   ' +
          '  and  B.HOSPI_CLS   = ''1''                ' +
          '  and  B.JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''  ' +
          '  and  B.ID = ISNULL( LTRIM(RTRIM(''' + ID_CALC + ''')), B.ID )       ' +
          '  and  ISNULL( LTRIM(RTRIM(B.END_CLS)), ''N'' ) != ''Y''       ' + //* 마감처리되지 않은 DATA들만 계산 */
     '  and  A.ID = B.ID                        ' +
          'group by A.ID          ,                  ' +
          '         A.JOBTYPE_CD  ,                  ' +
          '         A.JOBTYPE1_CD ,                  ' +
          '         A.SPSE        ,                  ' +
          '         A.DTAX_SPRT                      ';


     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     with wADOQuery do
     begin
          try
               Sql.Clear;

               Sql.Add(sSql);

               Open;
          except
               on E: Exception do
               begin
                    wADOQuery.Destroy;
                    ShowMessage('cursor taxmas error' + #13#10 + '[' + E.Message + ']');
                    Exit;
               end;
          end;

          while not Eof do
          begin

               //* 급여계산에 사용되는 변수를 모두지운다. */
               clear_all_variables();

               tss_ID := FieldByName('ID').AsString; //*P     개인번호                */
               tss_JOBTYPE_CD := FieldByName('JOBTYPE_CD').AsString; //*직종코드                      */
               tss_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString; //*대분직종-파트                 */
               tss_SPSE := FieldByName('SPSE').AsString; //*배우자                        */
               tss_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString; //*배우자                        */
               tss_DTAX_SPRT := FieldByName('DTAX_SPRT').AsInteger; //*세공제 부양가족               */
               tss_PYMT_HUND := FieldByName('PYMT_HUND').AsInteger; //*본봉100%             */
               tss_PYMT_BON := FieldByName('PYMT_BON').AsInteger; //*본봉                 */
               tss_DUTY_ALW := FieldByName('DUTY_ALW').AsInteger; //*직책수당             */
               tss_JOB_ALW := FieldByName('JOB_ALW').AsInteger; //*직무수당             */
               tss_TRT_ALW := FieldByName('TRT_ALW').AsInteger; //*진료수당             */
               tss_PRTRT_ALW := FieldByName('PRTRT_ALW').AsInteger; //*지정진료수당         */
               tss_TECH_ALW := FieldByName('TECH_ALW').AsInteger; //*기술수당             */
               tss_MNTR_ALW := FieldByName('MNTR_ALW').AsInteger; //*출납수당             */
               tss_SPEC_ALW := FieldByName('SPEC_ALW').AsInteger; //*별정수당             */
               tss_AUDT_ALW := FieldByName('AUDT_ALW').AsInteger; //*감사수당             */
               tss_SEC_ALW := FieldByName('SEC_ALW').AsInteger; //*비서수당             */
               tss_LDR_ALW := FieldByName('LDR_ALW').AsInteger; //*반장수당             */
               tss_FXMN_ALW := FieldByName('FXMN_ALW').AsInteger; //*정액수당             */
               tss_LTERM_ALW := FieldByName('LTERM_ALW').AsInteger; //*장기근속수당         */
               tss_LVSPRT_ALW := FieldByName('LVSPRT_ALW').AsInteger; //*가계보조수당         */
               tss_MEAL_SPRT_M := FieldByName('MEAL_SPRT_M').AsInteger; //*급식보조비           */
               tss_TRAF_SPRT_M := FieldByName('TRAF_SPRT_M').AsInteger; //*교통보조비           */
               tss_FAMLY_ALW := FieldByName('FAMLY_ALW').AsInteger; //*가족수당             */
               tss_DNGR_ALW := FieldByName('DNGR_ALW').AsInteger; //*위험수당             */
               tss_DWOO_ALW := FieldByName('DWOO_ALW').AsInteger; //*대우수당             */
               tss_OTH1_ALW := FieldByName('OTH1_ALW').AsInteger; //*기타수당1            */
               tss_OTH2_ALW := FieldByName('OTH2_ALW').AsInteger; //*기타수당2            */
               tss_OTH3_ALW := FieldByName('OTH3_ALW').AsInteger; //*기타수당3            */
               tss_OTHER_PY1 := FieldByName('OTHER_PY1').AsInteger; //*기타지급1            */
               tss_OTHER_PY2 := FieldByName('OTHER_PY2').AsInteger; //*기타지급2            */
               tss_TEEN_FEE := FieldByName('TEEN_FEE').AsInteger; //*중고학자금           */
               tss_UNIV_SPRT := FieldByName('UNIV_SPRT').AsInteger; //*대학학비보조         */
               tss_PRMT_ALW := FieldByName('PRMT_ALW').AsInteger; //*업무보조비           */
               tss_HOLI_ALW := FieldByName('HOLI_ALW').AsInteger; //*휴일근무수당         */
               tss_OT_ALW := FieldByName('OT_ALW').AsInteger; //*시간외수당           */
               tss_NGT_ALW := FieldByName('NGT_ALW').AsInteger; //*야간근무수당         */
               tss_NNGT_ALW := FieldByName('NNGT_ALW').AsInteger; //*통상야근수당         */
               tss_PTM_PTMPY := FieldByName('PTM_PTMPY').AsInteger; //*시간제시간급         */
               tss_PTM_OTPY := FieldByName('PTM_OTPY').AsInteger; //*시간제ＯＴ수당       */
               tss_BNS := FieldByName('BNS').AsInteger; //*상여금               */
               tss_SPC_BNS := FieldByName('SPC_BNS').AsInteger; //*특별상여금           */
               tss_PTRAIN_MN := FieldByName('PTRAIN_MN').AsInteger; //*체력단련비           */
               tss_ATT_ALW := FieldByName('ATT_ALW').AsInteger; //*정근수당             */
               tss_INCNTIV := FieldByName('INCNTIV').AsInteger; //*성과급               */
               tss_NOREST_ALW := FieldByName('NOREST_ALW').AsInteger; //*연월차수당           */
               tss_PY_GATAX := FieldByName('PY_GATAX').AsInteger; //*급여갑근세           */
               tss_PY_TAX_D := FieldByName('PY_TAX_D').AsInteger; //*급여세액공제         */
               tss_PY_FUND_MN := FieldByName('PY_FUND_MN').AsInteger; //*급여기금출연금       */
               tss_PY_GATAX_C := FieldByName('PY_GATAX_C').AsInteger; //*갑근세징수액         */
               tss_PY_RES_TAX := FieldByName('PY_RES_TAX').AsInteger; //*급여주민세           */
               tss_BNS_GATAX := FieldByName('BNS_GATAX').AsInteger; //*상여갑근세           */
               tss_BNS_TAX_D := FieldByName('BNS_TAX_D').AsInteger; //*상여세액공제         */
               tss_BNS_FUND_MN := FieldByName('BNS_FUND_MN').AsInteger; //*상여기금출연         */
               tss_BNS_GATAX_C := FieldByName('BNS_GATAX_C').AsInteger; //*상여갑근세징수       */
               tss_BNS_RES_TAX := FieldByName('BNS_RES_TAX').AsInteger; //*상여주민세           */
               tss_JAEH_SVG := FieldByName('JAEH_SVG').AsInteger; //*재형저축             */
               tss_WKER_SVG := FieldByName('WKER_SVG').AsInteger; //*근로자장기저축       */
               tss_RURAL_TAX := FieldByName('RURAL_TAX').AsInteger; //*농어촌특별세         */
               tss_EXEMPT := FieldByName('EXEMPT').AsInteger; //*비과세               */
               tss_TEACH_MN := FieldByName('TEACH_MN').AsInteger; //*교원공제금           */
               tss_TEACH_LND := FieldByName('TEACH_LND').AsInteger; //*교원공제대출         */
               tss_NPEN_MONY := FieldByName('NPEN_MONY').AsInteger; //*국민연금             */
               tss_CAREINS_MN := FieldByName('CAREINS_MN').AsInteger; //*의료보험료           */
               tss_VILBNK_RPY := FieldByName('VILBNK_RPY').AsInteger; //*마을금고상환         */
               tss_UNFEE_DED := FieldByName('UNFEE_DED').AsInteger; //*노조회비             */
               tss_DON_DED := FieldByName('DON_DED').AsInteger; //*기숙사비             */
               tss_LFUND_DED := FieldByName('LFUND_DED').AsInteger; //*장기발전기금         */
               tss_ASCN_DED := FieldByName('ASCN_DED').AsInteger; //*간호협회비           */
               //tss_HAMSU_DED    := 0;        //*함수회비             */
               tss_HAMSU_DED := FieldByName('HAMSU_DED').AsInteger; //*함수회비             */
               tss_PARKI_DED := FieldByName('PARKI_DED').AsInteger; //*주차요금             */
               tss_BNKLN_DED := FieldByName('BNKLN_DED').AsInteger; //*은행대출상환         */
               tss_DONAT_MONY := FieldByName('DONAT_MONY').AsInteger; //*기부금               */
               tss_OTH_TENNIS := FieldByName('OTH_TENNIS').AsInteger; //*기타테니스           */
               tss_OTH_DR := FieldByName('OTH_DR').AsInteger; //*기타의국             */
               tss_OTH_INLAB := FieldByName('OTH_INLAB').AsInteger; //*기타내과임상         */
               tss_OTH_D_MN1 := FieldByName('OTH_D_MN1').AsInteger; //*기타공제금액1        */
               tss_OTH_D_MN2 := FieldByName('OTH_D_MN2').AsInteger; //*기타공제금액2        */
               tss_DEPOSIT := FieldByName('DEPOSIT').AsInteger; //*정산예치금           */
               tss_BOOK_MAGA := FieldByName('BOOK_MAGA').AsInteger; //*도서잡지대           */
               tss_EMP_INS := FieldByName('EMP_INS').AsInteger; //*고용보험             */
               tss_INDI_INS := FieldByName('INDI_INS').AsInteger; //*산재보험             */
               tss_D_MONY_SUM := FieldByName('D_MONY_SUM').AsInteger; //*공제액계             */
               tss_PY_T_SUM := FieldByName('PY_T_SUM').AsInteger; //*급여총액             */
               tss_NETINCOM := FieldByName('NETINCOM').AsInteger; //*실수령액             */
               tss_CREDIT_FS := FieldByName('CREDIT_FS').AsInteger; //*채권가압류           */
               tss_ONWTCH_MN := FieldByName('ONWTCH_MN').AsInteger; //*당직비               */
               tss_TVAC_BON := FieldByName('TVAC_BON').AsInteger; //*명절휴가비           */
               tss_RSRCH_ALW := FieldByName('RSRCH_ALW').AsInteger; //*연구보조비           */
               tss_NT_TEACH_S := FieldByName('NT_TEACH_S').AsInteger; //*국고교원보조         */
               tss_FX_EDU_S := FieldByName('FX_EDU_S').AsInteger; //*정액교육지원비       */
               tss_TEXT_RSRCH := FieldByName('TEXT_RSRCH').AsInteger; //*교재연구비           */
               tss_PROF_RSRCH := FieldByName('PROF_RSRCH').AsInteger; //*교수직연구비         */
               tss_PROF_DENBN := FieldByName('PROF_DENBN').AsInteger; //*교수직치과성과급     */
               tss_TVAC_WKALW := FieldByName('TVAC_WKALW').AsInteger; //*명절근무수당         */
               tss_SP_C_ALW := FieldByName('SP_C_ALW').AsInteger; //*별정직책수당         */
               tss_SP_P_ALW := FieldByName('SP_P_ALW').AsInteger; //*별정업무보조수당     */
               tss_SP_E_ALW := FieldByName('SP_E_ALW').AsInteger; //*별정전문직수당       */
               tss_NORMAL_SAL := FieldByName('NORMAL_SAL').AsInteger; //*통상임금             */
               tss_COO_TRT_ALW := FieldByName('COO_TRT_ALW').AsInteger; //*통상임금             */
               tss_IM_DANG_ALW := FieldByName('IM_DANG_ALW').AsInteger; //*통상임금             */
               tss_HEALTH_ALW := FieldByName('HEALTH_ALW').AsInteger; //*통상임금             */
               tss_EM_DANG_ALW := FieldByName('EM_DANG_ALW').AsInteger; //*통상임금             */

               //* 마감처리가 되었는지 여부판단 */
               if (find_end_cls(tss_ID) = TRUE) then
               begin
                    Next;
                    continue;
               end;

               {/*급여기본정보사항을 읽어온다.
               fn_get_gbsalbct();         만약 세금관련 부양가족 외에 더 필요하다면 풀어준다.****}

               fn_calc_tax(); //* 세금 계산                        */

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

procedure fn_calc_tax();
var
     i_yp, i_gn, i_gwapyo, i_gigum, i_bulamt: Integer;
begin
     i_yp := 0;
     i_gn := 0;
     i_gwapyo := 0;
     i_gigum := 0;
     i_bulamt := 0;

     i_NTMP_TOTBONG := 0;
     i_NTMP1 := 0;
     i_NTMP2 := 0;

     //  i_NTMP_TOTBONG :=  tss_PY_T_SUM;


     i_NTMP_TOTBONG := (tss_PY_T_SUM) - //급여총액
     (tss_BNS +
          tss_ATT_ALW +
          tss_SPC_BNS +
          tss_TVAC_BON +
          tss_INCNTIV +
          tss_PTRAIN_MN);
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 급여총액(상여제외) : ' + FormatFloat('#,###', i_NTMP_TOTBONG));
     MsgListBox.Repaint;


     //*--- 각종 보조비　소득제외 적용 -------------*/
     //*- 직종 13 : 임상교수, 23 : 치과임상교수, 80 : 촉탁의사직 -*/
     if (tss_JOBTYPE_CD = '13') or
          (tss_JOBTYPE_CD = '23') or
          (tss_JOBTYPE_CD = '80') then
     begin
          i_NTMP2 := i_NTMP2 + tss_MEAL_SPRT_M;
          if (i_NTMP2 >= 100000) then ///무조건 100000 결정..20050322 김준열확인..필..
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - 100000
          else
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP2;
          MsgListBox.Items.Add('( ' + tss_ID + ' ) 비과세 : ' + FormatFloat('#,###', 100000));
          MsgListBox.Repaint;
     end
     else
     begin
          //*--- 급식보조비　소득제외 적용 --------------*/
          if (tss_JOBTYPE1_CD = '1') or
               (tss_JOBTYPE1_CD = '2') or
               (tss_JOBTYPE1_CD = '3') then
          begin
               //*  20040914 - 급식보조비　\80,000원까지 비과세 처리  */
               if (tss_MEAL_SPRT_M >= 100000) then
                    i_NTMP_TOTBONG := i_NTMP_TOTBONG - 100000
               else
                    i_NTMP_TOTBONG := i_NTMP_TOTBONG - tss_MEAL_SPRT_M;
               MsgListBox.Items.Add('( ' + tss_ID + ' ) 급식보조 : ' + FormatFloat('#,###', tss_MEAL_SPRT_M));
               MsgListBox.Repaint;
          end;
     end;
     //교수직은 모두 학비를 비과세에서 제외한다...20050322 신정선확인...
     if (tss_JOBTYPE1_CD <> '3') then
     begin
          //*--- 학비보조금　１／３적용 --------------*/
          i_NTMP1 := 0;
          i_NTMP1 := tss_TEEN_FEE + //*중고학자금*/
          tss_UNIV_SPRT; //*대학학비보조*/
          if (i_NTMP1 > 0) then
          begin
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP1;
          end;
          MsgListBox.Items.Add('( ' + tss_ID + ' ) 학비보조 : ' + FormatFloat('#,###', i_NTMP1));
          MsgListBox.Repaint;
     end;

     //2005년02월23일 비과세 항목에 당직비도 포함을 시킨다. 확인해는데..딴소리함 안되지..김준열도 확인 필했음...
     if tss_ONWTCH_MN > 0 then
          i_NTMP_TOTBONG := i_NTMP_TOTBONG - tss_ONWTCH_MN;
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 당직비 : ' + FormatFloat('#,###', tss_ONWTCH_MN));
     MsgListBox.Repaint;

     i_yp := i_NTMP_TOTBONG * 12;

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 연봉금액 : ' + FormatFloat('#,###', i_yp));
     MsgListBox.Repaint;
     //* 근로소득공제액을 구함. */
     i_gn := fn_get_gnsogj(i_yp);

     {**************************************************************************
      ------  급여세금부분 계산  -----------------------------------------------
      **************************************************************************}
     i_gwapyo := (i_yp - i_gn); //과세표준

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 과세표준 : ' + FormatFloat('#,###', i_gwapyo));
     MsgListBox.Repaint;


     if tss_JOBTYPE1_CD <> '3' then
          tss_PY_GATAX := fn_get_taxrate(i_gwapyo) //월산출세액
     else
          tss_PY_GATAX := fn_get_taxrate_3(i_gwapyo); //월산출세액
     //tss_PY_GATAX := fn_get_taxrate(i_NTMP4);


     MsgListBox.Items.Add('( ' + tss_ID + ' ) 월산출세액 : ' + FormatFloat('#,###', tss_PY_GATAX));
     MsgListBox.Repaint;
     tss_PY_GATAX := cut_10(tss_PY_GATAX); //* 급여는 바로 절사처리. 상여는 절사처리 안하는 것에 주의!!!! */


     if (tss_JOBTYPE_CD <> '20') and (tss_JOBTYPE_CD <> '21') then
     begin
          //*------- 월세액공제 -----------*/
          if (tss_PY_GATAX > Trunc(500000 / 12)) then
          begin
               tss_PY_TAX_D := cut_10(Trunc((275000 / 12) + (tss_PY_GATAX - (500000 / 12)) * 0.3));
               //tss_PY_TAX_D := Trunc((275000/12) + (tss_PY_GATAX - (500000/12)) * 0.3)
          end
          else
               tss_PY_TAX_D := cut_10(Trunc(tss_PY_GATAX * 0.55));


          tss_PY_TAX_D := cut_10(tss_PY_TAX_D + 5);
     end
     else
          tss_PY_TAX_D := 0;


     MsgListBox.Items.Add('( ' + tss_ID + ' ) 월세액공제 : ' + FormatFloat('#,###', tss_PY_TAX_D));
     MsgListBox.Repaint;
     //공제한도 (50만)
     if tss_PY_TAX_D > Trunc(500000 / 12) then tss_PY_TAX_D := cut_10(Trunc(500000 / 12)); //버림으로 20050108 신정선
     //tss_PY_TAX_D := Ccut_10(Trunc(500000/12));

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 50만 한도 세액공제 : ' + FormatFloat('#,###', tss_PY_TAX_D));
     MsgListBox.Repaint;
     //*------- 급여갑근세징수액 ------*/
     //갑근세징수  = 갑근세 -   급여세액공제
     tss_PY_GATAX_C := tss_PY_GATAX - tss_PY_TAX_D;
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 급여 갑근세 징수 : ' + FormatFloat('#,###', tss_PY_GATAX_C));
     MsgListBox.Repaint;
     //*------- 급여기금출연금 ------*/
     if (tss_JAEH_SVG > 0) then
     begin
          i_bulamt := fn_get_gigum();

          if (i_bulamt >= 0) then
          begin
               i_gigum := (tss_JAEH_SVG - i_bulamt);
               if (i_gigum > 0) then
               begin
                    tss_PY_FUND_MN := Trunc(tss_JAEH_SVG * 0.15);

                    if (tss_PY_GATAX_C >= tss_PY_FUND_MN) then
                    begin
                         tss_PY_GATAX_C := (tss_PY_GATAX_C - tss_PY_FUND_MN);
                    end
                    else
                    begin
                         tss_PY_FUND_MN := tss_PY_GATAX_C;
                         tss_PY_GATAX_C := 0;
                    end;
               end;
          end;
     end;
     //*------- 급여주민세 ----------*/
     tss_PY_RES_TAX := cut_10(Trunc(tss_PY_GATAX_C * 0.1)); //버림으로 20050108 신정선
     //tss_PY_RES_TAX :=  KRound(Trunc(tss_PY_GATAX_C * 0.1) ) ;
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 급여 주민세 징수 : ' + FormatFloat('#,###', tss_PY_RES_TAX));
     MsgListBox.Repaint;
     {*--------------------------------------------------------------------*
      * 상여세금 계산 여부 체크                                            *
      *--------------------------------------------------------------------*}
     if (is_bonus_mm() = TRUE) then
          get_BNS_TAX()
     else
     begin
          tss_BNS_GATAX_C := 0;
          tss_BNS_RES_TAX := 0;
          tss_BNS_TAX_D := 0;
     end;

     {*88888888888888888888888888888888888888888888888888888888888888888888
       1999.09 세금계산 수정으로 차액부분 반영
       88888888888888888888888888888888888888888888888888888888888888888888*}
     if (Copy(OPTION_CLS, 1, 1) = '1') then //* 옵션에 '1'이 parameter로 넘어오면 */
     begin
          if (fn_calc_charaek() = SUCCESS) then
          begin
               //printf("\n GBKTEMPT 처리 성공 ID = %s", tss_ID.arr );
          end
          else
          begin
               //printf("\n GBKTEMPT 비정상처리 ID = %s", tss_ID.arr );
          end;
     end;

     ///갑근세와 주민세가 마이너스인경우 0으로 처리
     //CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
     //CDSet1.PY_RES_TAX + CDSet1.BNS_RES_TAX
     if (tss_PY_GATAX_C + tss_BNS_GATAX_C) < 0 then
     begin
          tss_PY_GATAX_C := 0;
          tss_BNS_GATAX_C := 0;
     end;
     if (tss_PY_RES_TAX + tss_BNS_RES_TAX) < 0 then
     begin
          tss_PY_RES_TAX := 0;
          tss_BNS_RES_TAX := 0;
     end;


     ///연말정산의 결정세액을 갑근세에 포함하는 로직을 반영하여야함...
     if akita2 = '4' then
     begin
          i_NTMP1 := 0;
          tss_RETCOM_ALW := Return_YearPay(tss_ID, IntToStr(StrToInt(Copy(apay_dt, 1, 4)) - 1), 'G');
          tss_RETCOM_D_MN := Return_YearPay(tss_ID, IntToStr(StrToInt(Copy(apay_dt, 1, 4)) - 1), 'J');
     end;




     // 매년 1월에 교수들은 5가지 항목에 대한 세금이 따로 계산된다. 유념하도록.....
     if ((Copy(apay_dt, 5, 2) = '01') and (tss_JOBTYPE1_CD = '3')) then
     begin
          i_NTMP1 := 0;
          i_NTMP2 := 0;
          i_NTMP3 := 0;
          i_NTMP4 := 0;
          //임상교수는 9가지항목(기본급여,정근수당,가족,급식) 포함 이고 남지기는 5가지
          if tss_JOBTYPE_CD <> '23' then
               i_NTMP1 := tss_DUTY_ALW + tss_TRAF_SPRT_M + tss_PRMT_ALW + tss_OTHER_PY1
          else
               i_NTMP1 := tss_PYMT_BON + tss_ATT_ALW + tss_FAMLY_ALW + tss_MEAL_SPRT_M + tss_DUTY_ALW +
                    tss_TRAF_SPRT_M + tss_PRMT_ALW + tss_OTHER_PY1 + tss_RSRCH_ALW; //+ tss_NT_TEACH_S;



          i_NTMP_TOTBONG := (i_NTMP1 - //급여총액
               (tss_BNS +
               tss_ATT_ALW +
               tss_SPC_BNS +
               tss_TVAC_BON +
               tss_PTRAIN_MN));


          i_NTMP1 := i_NTMP1 - (tss_BNS +
               tss_ATT_ALW +
               tss_SPC_BNS +
               tss_TVAC_BON +
               tss_PTRAIN_MN); ///비과세
          (*
                  i_NTMP_TOTBONG := i_NTMP_TOTBONG - 300000;   ///비과세
          *)
                    //*--- 각종 보조비　소득제외 적용 -------------*/
                    //*- 직종 13 : 임상교수, 23 : 치과임상교수, 80 : 촉탁의사직 -*/
          if (tss_JOBTYPE_CD = '13') or
               (tss_JOBTYPE_CD = '23') or
               (tss_JOBTYPE_CD = '80') then
          begin
               i_NTMP2 := tss_RSRCH_ALW + //*연구보조비    */
               tss_NT_TEACH_S + //*국고교원보조  */
               tss_FX_EDU_S + //*정액교육지원비*/
               tss_TEXT_RSRCH; //*교재연구비    */

               i_NTMP2 := i_NTMP2 + tss_MEAL_SPRT_M;
               //* (각종보조비 + 급식보조비)가 \300,000원 이상자는 30만원까지 소득제외 */
               if (i_NTMP2 >= 300000) then
               begin
                    i_NTMP_TOTBONG := i_NTMP_TOTBONG - 300000;
                    i_NTMP1 := i_NTMP1 - 300000;
               end
                    //* (각종보조비 + 급식보조비)가 \300,000원 이하는 해당 금액까지 소득제외 */
               else
                    i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP2;
               MsgListBox.Items.Add('( ' + tss_ID + ' ) 연구보조 : ' + FormatFloat('#,###', i_NTMP2));
               MsgListBox.Repaint;
          end
          else
          begin
               //*--- 급식보조비　소득제외 적용 --------------*/
               if (tss_JOBTYPE1_CD = '1') or
                    (tss_JOBTYPE1_CD = '2') or
                    (tss_JOBTYPE1_CD = '3') then
               begin
                    //*  20040914 - 급식보조비　\80,000원까지 비과세 처리  */
                    if (tss_MEAL_SPRT_M >= 100000) then
                         i_NTMP_TOTBONG := i_NTMP_TOTBONG - 100000
                              //*  급식보조비가 \80,000원 이하는 해당 금액까지  */
                    else
                         i_NTMP_TOTBONG := i_NTMP_TOTBONG - tss_MEAL_SPRT_M;
                    MsgListBox.Items.Add('( ' + tss_ID + ' ) 급식보조 : ' + FormatFloat('#,###', tss_MEAL_SPRT_M));
                    MsgListBox.Repaint;
               end;
          end;

          i_NTMP1 := i_NTMP1 * 12;
          //1월 5개항목에 대합 갑근세
          i_NTMP3 := fn_get_gnsogj(i_NTMP1);

          {**************************************************************************
           ------  급여세금부분 계산  -----------------------------------------------
           **************************************************************************}
          i_NTMP4 := (i_NTMP1 - i_NTMP3); //과세표준

          MsgListBox.Items.Add('( ' + tss_ID + ' ) 과세표준 : ' + FormatFloat('#,###', i_NTMP4));
          MsgListBox.Repaint;

          if tss_JOBTYPE1_CD <> '3' then
               tss_PY_GATAX := fn_get_taxrate(i_NTMP4) //월산출세액
          else
               tss_PY_GATAX := fn_get_taxrate_3(i_NTMP4); //월산출세액
          //tss_PY_GATAX := fn_get_taxrate(i_NTMP4);

          MsgListBox.Items.Add('( ' + tss_ID + ' ) 월산출세액 : ' + FormatFloat('#,###', tss_PY_GATAX));
          MsgListBox.Repaint;
          tss_PY_GATAX := cut_10(tss_PY_GATAX); //* 급여는 바로 절사처리. 상여는 절사처리 안하는 것에 주의!!!! */


          if (tss_JOBTYPE_CD <> '20') and (tss_JOBTYPE_CD <> '21') then
          begin
               //*------- 월세액공제 -----------*/
               if (tss_PY_GATAX > Trunc(500000 / 12)) then
               begin
                    tss_PY_TAX_D := cut_10(Trunc((275000 / 12) + (tss_PY_GATAX - (500000 / 12)) * 0.3));
                    //tss_PY_TAX_D := Trunc((275000/12) + (tss_PY_GATAX - (500000/12)) * 0.3)
               end
               else
                    tss_PY_TAX_D := cut_10(Trunc(tss_PY_GATAX * 0.55));


               tss_PY_TAX_D := cut_10(tss_PY_TAX_D + 5);
          end
          else
               tss_PY_TAX_D := 0;


          MsgListBox.Items.Add('( ' + tss_ID + ' ) 월세액공제 : ' + FormatFloat('#,###', tss_PY_TAX_D));
          MsgListBox.Repaint;
          //공제한도 (50만)
          if tss_PY_TAX_D > Trunc(500000 / 12) then tss_PY_TAX_D := cut_10(Trunc(500000 / 12)); //버림으로 20050108 신정선
          //tss_PY_TAX_D := KRound(Trunc(500000/12));

          MsgListBox.Items.Add('( ' + tss_ID + ' ) 50만 한도 세액공제 : ' + FormatFloat('#,###', tss_PY_TAX_D));
          MsgListBox.Repaint;

          //*------- 급여갑근세징수액 ------*/
          //갑근세징수  = 갑근세 -   급여세액공제
          //tss_EM_DANG_ALW := tss_PY_GATAX - tss_PY_TAX_D ;



          tss_BNS_GATAX_C_1 := 0;
          tss_BNS_RES_TAX_1 := 0;

          if (is_bonus_mm() = TRUE) then
               get_BNS_TAX_1_Month();



          //tss_IM_DANG_ALW := cut_10(Trunc(tss_EM_DANG_ALW * 0.1 ));
          //if tss_BNS_GATAX_C_1 > 0 then tss_EM_DANG_ALW := tss_EM_DANG_ALW +  tss_BNS_GATAX_C_1;

          //MsgListBox.Items.Add('( ' + tss_ID + ' ) 급여 갑근세 징수1 : ' + FormatFloat('#,###',tss_EM_DANG_ALW));
          //MsgListBox.Repaint;

          //if tss_EM_DANG_ALW < 0 then tss_EM_DANG_ALW := 0;
          //MsgListBox.Items.Add('( ' + tss_ID + ' ) 1월 주민세 : ' + FormatFloat('#,###',tss_EM_DANG_ALW));
          //MsgListBox.Repaint;

          //if tss_BNS_RES_TAX_1 > 0 then tss_IM_DANG_ALW := tss_IM_DANG_ALW +  tss_BNS_RES_TAX_1;

          //MsgListBox.Items.Add('( ' + tss_ID + ' ) 1월 주민세 : ' + FormatFloat('#,###',tss_IM_DANG_ALW));
          //MsgListBox.Repaint;

          //5개 항목에 해당하는 세금이 갑근세,주민세로 전환 (교수들만이당..1월에....)
     end;




     //tss_EMP_INS  := fn_get_emp();
     if tss_JOBTYPE1_CD = '3' then tss_EMP_INS := fn_get_emp_soprof()
     else if tss_JOBTYPE1_CD = '1' then tss_EMP_INS := fn_get_soemp()
     else if tss_JOBTYPE1_CD = '2' then tss_EMP_INS := fn_get_soempinsu4470()
     else if tss_JOBTYPE1_CD = '4' then tss_EMP_INS := fn_get_soemp();

     if (Copy(tss_UNFEE_DEDCD, 1, 1) = 'T') then
          tss_UNFEE_DED := KRound(Trunc(tss_PYMT_BON * 0.015))
     else
          tss_UNFEE_DED := 0;



     //*------- 실수령액＝급여총액－공제액계 ----------*/
     tss_D_MONY_SUM := (tss_PY_FUND_MN + //*급여기금출연금*/
          //tss_PY_GATAX_C +      //*갑근세징수액  */
          //tss_PY_RES_TAX +      //*급여주민세    */
          tss_BNS_FUND_MN + //*상여기금출연*/
          //tss_BNS_GATAX_C+      //*상여갑근세징수*/
          //tss_BNS_RES_TAX+      //*상여주민세*/
          tss_JAEH_SVG + //*재형저축*/
          tss_WKER_SVG + //*근로자장기저축*/
          tss_RURAL_TAX + //*농어촌특별세*/
          tss_EXEMPT + //*비과세*/
          tss_TEACH_MN + //*교원공제금*/
          tss_TEACH_LND + //*교원공제대출*/
          tss_NPEN_MONY + //*국민연금*/
          tss_CAREINS_MN + //*의료보험료*/
          tss_VILBNK_RPY + //*마을금고상환*/
          tss_UNFEE_DED + //*노조회비*/
          tss_DON_DED + //*기숙사비*/
          tss_LFUND_DED + //*장기발전기금*/
          tss_ASCN_DED + //*간호협회비*/
          tss_HAMSU_DED + //*함수회비*/
          tss_PARKI_DED + //*주차요금*/
          tss_BNKLN_DED + //*은행대출상환*/
          tss_DONAT_MONY + //*기부금*/
          tss_OTH_TENNIS + //*기타테니스*/
          //tss_OTH_DR     +      //*기타의국*/
          tss_OTH_INLAB + //*기타내과임상*/
          tss_OTH_D_MN1 + //*기타공제금액1*/
          //tss_OTH_D_MN2  +      //*생휴공제 급여 총액에서 빼는걸로 결정이 났당...20050225..결정..2*/
          tss_DEPOSIT + //*정산예치금*/
          tss_BOOK_MAGA + //*도서잡지대*/
          tss_EMP_INS + //*고용보험*/
          tss_INDI_INS + //*산재보험*/
          tss_RETCOM_ALW +
          tss_RETCOM_D_MN); //연말정산결정세액


     if (is_debt_yn() = TRUE) then //** 채권압류금 공제 대상자이면 */
     begin
          if tss_CREDIT_FS = 0 then
          begin
               tss_CREDIT_FS := (tss_PY_T_SUM - //*급여총액            */
                                  (tss_CAREINS_MN + //*의료보험료    */
                                  tss_NPEN_MONY + //*국민연금      */
                                  tss_EMP_INS + //*고용보험      */
                                  tss_INDI_INS + //*산재보험      */
                                  //tss_PY_GATAX_C    +      //*갑근세징수액  */
                                  //tss_PY_RES_TAX    +      //*급여주민세    */
                                  //tss_BNS_GATAX_C   +      //*상여갑근세징수*/
                                  //tss_BNS_RES_TAX   +      //*상여주민세    */
                                  tss_PY_FUND_MN + //*급여기금출연금*/
                                  tss_BNS_FUND_MN)); //*상여기금출연  */
               ///갑근세와 주민세가 마이너스인경우 0으로 처리
               //CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
               //CDSet1.PY_RES_TAX + CDSet1.BNS_RES_TAX
               if (tss_PY_GATAX_C + tss_BNS_GATAX_C) > 0 then
               begin
                    tss_CREDIT_FS := tss_CREDIT_FS - (tss_PY_GATAX_C + tss_BNS_GATAX_C);
               end;
               if (tss_PY_RES_TAX + tss_BNS_RES_TAX) > 0 then
               begin
                    tss_CREDIT_FS := tss_CREDIT_FS - (tss_PY_RES_TAX + tss_BNS_RES_TAX);
               end;
               tss_CREDIT_FS := (Trunc(tss_CREDIT_FS / 2));
          end;
          //tss_CREDIT_FS := cut_10( Trunc( tss_CREDIT_FS  / 2 )) ;
          tss_D_MONY_SUM := tss_D_MONY_SUM + tss_CREDIT_FS;
     end
     else
     begin
          tss_CREDIT_FS := 0; //** 채권압류금 공제 대상자가 아니면, 채권압류금을 0 으로 셋팅**/
     end;

     //    if tss_PY_GATAX_C  < 0 then tss_PY_GATAX_C := 0;
     //    if tss_BNS_GATAX_C < 0 then tss_BNS_GATAX_C := 0;
     //    if tss_PY_RES_TAX  < 0 then tss_PY_RES_TAX := 0;
     //    if tss_BNS_RES_TAX < 0 then tss_BNS_RES_TAX := 0;

         ///갑근세와 주민세가 마이너스인경우 0으로 처리
         //CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
         //CDSet1.PY_RES_TAX + CDSet1.BNS_RES_TAX

         ///갑근세와 주민세가 마이너스인경우 0으로 처리
         //CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
         //CDSet1.PY_RES_TAX + CDSet1.BNS_RES_TAX
     if ((Copy(apay_dt, 5, 2) = '01') and (tss_JOBTYPE1_CD = '3')) then
     begin
          if (tss_EM_DANG_ALW) > 0 then
          begin
               tss_D_MONY_SUM := tss_D_MONY_SUM + tss_EM_DANG_ALW;
          end;
          if (tss_IM_DANG_ALW) > 0 then
          begin
               tss_D_MONY_SUM := tss_D_MONY_SUM + tss_IM_DANG_ALW;
          end;
     end
     else
     begin
          if (tss_PY_GATAX_C + tss_BNS_GATAX_C) > 0 then
          begin
               tss_D_MONY_SUM := tss_D_MONY_SUM + tss_PY_GATAX_C + tss_BNS_GATAX_C;
          end;
          if (tss_PY_RES_TAX + tss_BNS_RES_TAX) > 0 then
          begin
               tss_D_MONY_SUM := tss_D_MONY_SUM + tss_PY_RES_TAX + tss_BNS_RES_TAX;
          end;
     end;

     //*실수령액 구하기*/
     tss_NETINCOM := (tss_PY_T_SUM - tss_D_MONY_SUM);
end;

{*-------------------------------------------------------------------*
 * 근로소득 공제 금액을 구하는 함수                                  *
 * 1999년 9월 세법개정으로 인해 변경함.                              *
 *-------------------------------------------------------------------*}

function fn_get_gnsogj(amt: Integer): Integer;
var
     i_accept, i_return, itss_SPSE, nTemp_Value: Integer;
begin
     i_accept := 0;
     i_return := 0;

     i_accept := amt;


     if (i_accept <= 5000001) then //* 연 총급여가 근로소득 기준금액(5,000,000)보다 같거나 작으면 */
     begin
          i_return := i_accept;
     end
     else //*연 총급여가 근로소득 기준금액(5,000,000)보다 크다면 */
     begin
          if i_accept < 15000001 then
          begin
               i_return := 5000000 + Trunc((i_accept - 5000000) * 0.5);
          end
          else if i_accept < 30000001 then
          begin
               i_return := 10000000 + Trunc((i_accept - 15000000) * 0.15);
          end
          else if i_accept < 45000001 then
          begin
               i_return := 12250000 + Trunc((i_accept - 30000000) * 0.1);
          end
          else
          begin
               i_return := 13750000 + Trunc((i_accept - 45000000) * 0.05);
          end;
     end;

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 근로소득공제 : ' + FormatFloat('#,###', i_return));
     MsgListBox.Repaint;



     if (tss_JOBTYPE_CD <> '20') and (tss_JOBTYPE_CD <> '21') then //기초,겸직교수는 제외...///20041023
     begin
          //* 기본공제  */
          nTemp_Value := BASE_GJ;
          i_return := i_return + BASE_GJ; //1,000,000.00

          MsgListBox.Items.Add('( ' + tss_ID + ' ) 기본공제공제 : ' + FormatFloat('#,###', nTemp_Value));
          MsgListBox.Repaint;
          if (Trim(tss_SPSE) = '') then
               itss_SPSE := 0
          else
               itss_SPSE := StrToInt(tss_SPSE);


          //* 부양가족 공제         */
          nTemp_Value := 0;
          if (tss_DTAX_SPRT > 0) then
          begin
               i_return := i_return + (tss_DTAX_SPRT * FMLY_GJ); //1,000,000.00 ;
               nTemp_Value := (tss_DTAX_SPRT * FMLY_GJ);
          end;

          MsgListBox.Items.Add('( ' + tss_ID + ' ) 부양가족공제 : ' + FormatFloat('#,###', nTemp_Value));
          MsgListBox.Repaint;
          nTemp_Value := 0;
          //* 추가공제（소수공제자）*/
          if (tss_DTAX_SPRT = 0) then
          begin
               i_return := i_return + (SOSU_GJ * 2);
               nTemp_Value := (SOSU_GJ * 2);
          end
          else if (tss_DTAX_SPRT = 1) then
          begin
               i_return := i_return + SOSU_GJ;
               nTemp_Value := (SOSU_GJ);
          end;
          MsgListBox.Items.Add('( ' + tss_ID + ' ) 소수공제 : ' + FormatFloat('#,###', nTemp_Value));
          MsgListBox.Repaint;
          nTemp_Value := 0;

          //* 표준 (특별) 공제      */
          if (tss_DTAX_SPRT + 1) > 2 then
          begin
               i_return := i_return + (SPEC_GJ * 2);
               nTemp_Value := (SPEC_GJ * 2);
          end
          else
          begin
               i_return := i_return + SPEC_GJ;
               nTemp_Value := (SPEC_GJ);
          end;

          MsgListBox.Items.Add('( ' + tss_ID + ' ) 특별공제 : ' + FormatFloat('#,###', nTemp_Value));
          nTemp_Value := 0;
     end;
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 국민연금 : ' + FormatFloat('#,###', tss_NPEN_MONY * 12));
     MsgListBox.Repaint;
     ///국민연금도 포함이 되는갑다... 20040915
     i_return := i_return + (tss_NPEN_MONY * 12);

     Result := i_return;
end;


{*------------------------------------------------------------------------*
 * 상여 지급월 여부 체크 ( 상여지급월이면 TRUE를 return한다 )             *
 *------------------------------------------------------------------------*}

function is_bonus_mm(): Integer;
begin
     (*
         if ( PAY_MM = '04') or
            ( PAY_MM = '10') then
             Result := FALSE
         else
             Result := TRUE;
     *)
     if (tss_BNS + tss_SPC_BNS + tss_PTRAIN_MN + tss_ATT_ALW + tss_TVAC_BON + tss_INCNTIV) > 0 then
          Result := True
     else
          Result := False;

end;

{**************************************************************************
   상여세금부분 계산
 *************************************************************************}

procedure get_BNS_TAX();
var
     i_div_m, Bns_Month: Integer;
begin
     i_div_m := 0;
     Bns_Month := 0;

     if StrToInt(temp_BNS_MONTH) <> 0 then
     begin
          Bns_Month := StrToInt(temp_BNS_MONTH)
     end;

     if ((tss_BNS + tss_TVAC_BON) > 0) then //* 3,6,9,10,12월 일반상여시    */
     begin
          case (StrToInt(PAY_MM)) of
               3, 6, 9, 10, 12: begin
                         i_div_m := 3;
                    end;
          else begin
                    i_div_m := StrToInt(PAY_MM);
               end;
          end;

          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_BNS + tss_TVAC_BON) / i_div_m)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_BNS + tss_TVAC_BON) / Bns_Month)
                    //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tss_BNS / i_div_m );
     end
     else if (tss_SPC_BNS > 0) then //* 특별상여（7월）          */
     begin
          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_SPC_BNS + tss_TVAC_BON) / 12)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_SPC_BNS + tss_TVAC_BON) / Bns_Month);
          //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tss_SPC_BNS / 7 );
     end;

     //* Warning!!! 전공의는 1999.08 성과급과 체단비를 합쳐서 계산했으므로 SKIP처리함. 1999.09부터는 풀어야 한다. */
     if (tss_PTRAIN_MN > 0) then {** &&
          strncmp( tss_JOBTYPE1_CD.arr, "2", 1 ) != 0   ) /p 가계지원비（2,4,5,8,10,11월） *}
     begin
          if tss_JOBTYPE1_CD <> '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 11: begin
                              i_div_m := 3;
                         end;
                    5: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end
          else if tss_JOBTYPE1_CD = '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 10: begin
                              i_div_m := 3;
                         end;
                    5, 11: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end;
          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_PTRAIN_MN) / i_div_m)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_PTRAIN_MN) / Bns_Month);

     end;
     if (tss_ATT_ALW > 0) then
     begin
          if tss_JOBTYPE1_CD <> '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 11: begin
                              i_div_m := 3;
                         end;
                    5: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end
          else if tss_JOBTYPE1_CD = '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 10: begin
                              i_div_m := 3;
                         end;
                    5, 11: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end;

          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_ATT_ALW) / i_div_m)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_ATT_ALW) / Bns_Month);

          //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tss_PTRAIN_MN + TVAC_BON) / i_div_m );
     end;

     if ((tss_INCNTIV) > 0) then //* 3,6,9,10,12월 일반상여시    */
     begin
          case (StrToInt(PAY_MM)) of
               3, 6, 9, 12: begin
                         i_div_m := 3;
                    end;
          else begin
                    i_div_m := StrToInt(PAY_MM);
               end;
          end;

          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_INCNTIV) / i_div_m)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_INCNTIV) / Bns_Month)
                    //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tss_BNS / i_div_m );
     end;

     i_yp_sang := i_TOTAL_SANG + i_NTMP_TOTBONG;
     i_yp_sang := ROUND(i_yp_sang * 12); // 년 상여

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 년상여금액 : ' + FormatFloat('#,###', i_yp_sang));
     MsgListBox.Repaint;
     //* 근로소득공제액을 구함. */
     i_gn_sang := fn_get_gnsogj(i_yp_sang); //근로소득공제액

     i_gwapyo_sang := (i_yp_sang - i_gn_sang); // 과세표준

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 과세표준 : ' + FormatFloat('#,###', i_gwapyo_sang));
     MsgListBox.Repaint;


     if tss_JOBTYPE1_CD <> '3' then
          tss_BNS_GATAX := fn_get_taxrate(i_gwapyo_sang) //월산출세액
     else
          tss_BNS_GATAX := fn_get_taxrate_3(i_gwapyo_sang); //월산출세액
     //tss_BNS_GATAX := fn_get_taxrate( i_gwapyo_sang );  // 산출세액

     if Bns_Month = 0 then
          tss_BNS_GATAX := cut_10((tss_BNS_GATAX - tss_PY_GATAX) * i_div_m) //월산출세액 = (산출세액 - 급여산출세액) * 개월수
     else
          tss_BNS_GATAX := cut_10((tss_BNS_GATAX - tss_PY_GATAX) * Bns_Month); //월산출세액 = (산출세액 - 급여산출세액) * 개월수
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 월산출세액 : ' + FormatFloat('#,###', tss_BNS_GATAX));
     MsgListBox.Repaint;

     //*------- 월세액공제계산 -----------*/
     if (tss_BNS_GATAX > (500000 / 12)) then //월세액공제
     begin
          tss_BNS_TAX_D := cut_10(Trunc((275000 / 12) + (tss_BNS_GATAX - (500000 / 12)) * 0.3))
     end
     else
          tss_BNS_TAX_D := cut_10(Trunc(tss_BNS_GATAX * 0.55));


     tss_BNS_TAX_D := cut_10(tss_BNS_TAX_D);

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 월세액 공제 : ' + FormatFloat('#,###', tss_BNS_TAX_D));

     //세액공제 (50만 한도)
     if tss_BNS_TAX_D > Trunc(500000 / 12) then
          tss_BNS_TAX_D := Trunc(500000 / 12) - tss_PY_TAX_D
     else
          tss_BNS_TAX_D := tss_BNS_TAX_D - tss_PY_TAX_D;

     //    if tss_BNS_TAX_D < 0 then tss_BNS_TAX_D := 0;
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 50 한도세액 공제 : ' + FormatFloat('#,###', tss_BNS_TAX_D));

     //*------- 상여갑근세징수액 ------*/
     //상여갑근세징수 = 상여갑근세  - 세액공제
     tss_BNS_GATAX_C := tss_BNS_GATAX - (tss_BNS_TAX_D + tss_BNS_FUND_MN);

     tss_BNS_GATAX_C := cut_10(tss_BNS_GATAX_C + 5);
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 갑근세 : ' + FormatFloat('#,###', tss_BNS_GATAX_C));

     //*------- 상여주민세징수액 ------*/
     tss_BNS_RES_TAX := cut_10(Trunc(tss_BNS_GATAX_C * 0.1));
     //tss_BNS_RES_TAX := KRound( Trunc(tss_BNS_GATAX_C * 0.1 ) );
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 주민세 : ' + FormatFloat('#,###', tss_BNS_RES_TAX));
     MsgListBox.Repaint;

end;


{*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*}

function fn_get_taxrate(amt: Integer): Integer;
var
     i_return: Integer;
     wADOQuery: TADOQuery;
     sSql: string;
     wRc: Integer;
begin
     Result := 0;

     i_return := 0;
     i_NTMP1 := 0;

     /// 과세 표준이 - 금액일 경우 처리 확인... 현재는 0로 하는데...- 계산도 한다고 하는데...
     /// 확인 작업이 필요하다..20041027
     i_NTMP1 := amt;

     tax_YR_FMONY := 0; //* 연간보수총액       */
     tax_YR_TMONY := 0; //* 연간보수총액(TO)   */
     tax_TAX_RATE := 0; //* 급여세율           */
     tax_TAX_NUJIN := 0; //* 누진세액           */

     //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     with wADOQuery do
     begin
          try
               Sql.Clear;
               sSql := 'select    YR_FMONY,            ' +
                    '           YR_TMONY,            ' +
                    '           TAX_RATE ,           ' +
                    '           TAX_NUJIN            ' +
                    '    from   GBTAXRAT             ' +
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
                    //ShowMessage('급여세율테이블 읽기 오류(데이타 없음)');
                    //tax_YR_FMONY := 0;
                    //tax_YR_TMONY := 0;
                    //tax_TAX_RATE := 100;
                    //tax_TAX_NUJIN := 0;
                    wADOQuery.Destroy;
                    //Exit;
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
     if tax_TAX_RATE <> 0 then
          i_return := cut_10(Trunc(i_NTMP1 * (tax_TAX_RATE / 100)));
     if tax_TAX_NUJIN <> 0 then
          i_return := cut_10(i_return - tax_TAX_NUJIN);

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 산출세액 : ' + FormatFloat('#,###', i_return));
     MsgListBox.Repaint;
     i_return := Round(i_return / 12);
     Result := i_return;
end;



{*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*}

function fn_get_taxrate_3(amt: Integer): Integer;
var
     i_return: Integer;
     wADOQuery: TADOQuery;
     sSql: string;
     wRc: Integer;
begin
     Result := 0;

     i_return := 0;
     i_NTMP1 := 0;

     /// 과세 표준이 - 금액일 경우 처리 확인... 현재는 0로 하는데...- 계산도 한다고 하는데...
     /// 확인 작업이 필요하다..20041027
     i_NTMP1 := amt;

     tax_YR_FMONY := 0; //* 연간보수총액       */
     tax_YR_TMONY := 0; //* 연간보수총액(TO)   */
     tax_TAX_RATE := 0; //* 급여세율           */
     tax_TAX_NUJIN := 0; //* 누진세액           */

     //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     with wADOQuery do
     begin
          try
               Sql.Clear;
               sSql := 'select    YR_FMONY,            ' +
                    '           YR_TMONY,            ' +
                    '           TAX_RATE ,           ' +
                    '           TAX_NUJIN            ' +
                    '    from   GBTAXRAT_3             ' +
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
                    //ShowMessage('급여세율테이블 읽기 오류(데이타 없음)');
                    //tax_YR_FMONY := 0;
                    //tax_YR_TMONY := 0;
                    //tax_TAX_RATE := 100;
                    //tax_TAX_NUJIN := 0;
                    wADOQuery.Destroy;
                    //Exit;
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
     if tax_TAX_RATE <> 0 then
          i_return := cut_10(Trunc(i_NTMP1 * (tax_TAX_RATE / 100)));
     if tax_TAX_NUJIN <> 0 then
          i_return := cut_10(i_return - tax_TAX_NUJIN);

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 산출세액 : ' + FormatFloat('#,###', i_return));
     MsgListBox.Repaint;
     i_return := Round(i_return / 12);
     Result := i_return;
end;


{*----------------------------------------------------------------------------*
 *  기금출연금을 계산 (GBJAEHYT 로부터 해당 금액을 읽는다.)                   *
 *----------------------------------------------------------------------------*}

function fn_get_gigum(): Integer;
var
     i_return: Integer;
     wADOQuery: TADOQuery;
     sSql: string;
     wRc: Integer;
begin
     Result := 0;

     i_return := 0;
     i_NTMP1 := 0;


     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     with wADOQuery do
     begin
          try
               Sql.Clear;
               //* 재형저축 table에서 불입금액을 찾는다. */
               sSql := 'select   SUM( MN_PY_MONY )                 ' +
                    '    from   GBJAEHYT                        ' +
                    '   where   ID      = ''' + tss_ID + '''               ' +
                    '     and   SVG_CLS = ''3''                   ' +
                    '     and   ISNULL(LTRIM(RTRIM(END_CLS)),''N'') != ''Y''         ';

               Sql.Add(sSql);

               Open;

               i_NTMP1 := Fields[0].AsInteger;
          except
               on E: Exception do
               begin
                    g_error := TRUE;
                    wADOQuery.Destroy;
                    ShowMessage('급여세율테이블 읽기 오류' + #13#10 + '[' + E.Message + ']');
                    Exit;
               end;
          end;
     end;

     i_return := i_NTMP1;

     Result := i_return;
end;


{*----------------------------------------------------------------------------*
 *  신규세금계산시 기존징수세액과의 차액부분을 계산 후
    세금차액테이블(GBKTEMPT)를 수정한다.
 *----------------------------------------------------------------------------*}

function fn_calc_charaek(): Integer;
var
     i_return: Integer;
     wADOQuery: TADOQuery;
     sSql: string;
     wRc: Integer;
begin
     Result := 0;

     i_return := 0;

     i_NTMP1 := 0;
     i_NTMP2 := 0;
     i_NTMP3 := 0;
     i_NTMP4 := 0;

     //* GBKTEMPT의 변수를 CLEAR한다. */
     tke_OLD_PY_GTAX := 0;
     tke_OLD_PY_JTAX := 0;
     tke_OLD_PY_TAX_SUM := 0;
     tke_NEW_PY_GTAX := 0;
     tke_NEW_PY_JTAX := 0;
     tke_NEW_PY_TAX_SUM := 0;
     tke_PY_GTAX_GAP := 0;
     tke_PY_JTAX_GAP := 0;
     tke_PY_GAP_SUM := 0;
     tke_GAP_9 := 0;
     tke_RES_9 := 0;
     tke_GAP_RMAIN := 0;
     tke_RES_RMAIN := 0;



     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;
     with wADOQuery do
     begin
          try
               Sql.Clear;
               //* 세금차액 table에서 금액을 찾는다. */
               sSql := 'select   PY_GTAX_GAP,  ' +
                    '          PY_JTAX_GAP   ' +
                    '    from   GBKTEMPT     ' +
                    '   where   ID      = ''' + tss_ID + '''      ';

               Sql.Add(sSql);

               Open;

               if IsEmpty then
               begin
                    //ShowMessage('세금차액테이블에 없슴');
                    wADOQuery.Destroy;
                    Exit;
               end;

               tke_PY_GTAX_GAP := Fields[0].AsInteger;
               tke_PY_JTAX_GAP := Fields[1].AsInteger;
          except
               on E: Exception do
               begin
                    wADOQuery.Destroy;
                    ShowMessage('세금차액테이블 읽기 오류' + #13#10 + '[' + E.Message + ']');
                    Exit;
               end;
          end;
     end;

     {***갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑****
        세금차액부분( 갑근세 )을 구한다. - BEGIN
      ***갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑****}
     if (tke_PY_GTAX_GAP > 0) and
          ((tss_PY_GATAX_C > 0) or
          (tss_BNS_GATAX_C > 0)) then //*갑근세차액이 현재 남아있고 이번달 급여갑근세나 상여갑근세 징수액이 있다면*/
     begin
          //*먼저 급여갑근세징수액 부분을 뺀다.*/
          i_NTMP1 := (tke_PY_GTAX_GAP - tss_PY_GATAX_C);

          if (i_NTMP1 < 0) then //* 급여갑근세징수액 부분을 cover하지 못하면 */
          begin
               tke_GAP_9 := 0; //* 갑근세 9월잔액을 급여갑근세차액으로 */
               tss_PY_GATAX_C := (tss_PY_GATAX_C - tke_PY_GTAX_GAP);
          end
          else //* 급여갑근세징수액 부분을 빼고도 금액이 남았으면 상여갑근세징수액을 뺀다.*/
          begin
               tss_PY_GATAX_C := 0; //* 급여갑근세차액이 이번월 급여갑근세를 cover할 수 있으므로 */

               //* 급여갑근세징수액을 빼고난 금액으로 상여갑근세징수액을 뺀다. */
               i_NTMP2 := (i_NTMP1 - tss_BNS_GATAX_C);

               if (i_NTMP2 < 0) then //* 상여갑근세징수액 부분을 cover하지 못하면 */
               begin
                    tke_GAP_9 := 0; //* 갑근세 9월잔액을 급여갑근세차액으로 */

                    //* 상여갑근세징수액 - ( 갑근세차액-급여갑근세징수액을 뺀 금액) */
                    tss_BNS_GATAX_C := (tss_BNS_GATAX_C - i_NTMP1);
               end
               else
               begin
                    tke_GAP_9 := i_NTMP2;
                    tss_BNS_GATAX_C := 0; //*상여갑근세징수액까지도 cover할 수 있으므로*/
               end;
          end;
          //* 갑근세 잔액차액은 급여갑근세차액에서 갑근세 9월잔액을 빼면 구해진다. */
          tke_GAP_RMAIN := (tke_PY_GTAX_GAP - tke_GAP_9);
     end
     else
     begin
          tke_GAP_9 := 0;
          tke_GAP_RMAIN := tke_PY_GTAX_GAP;
     end;
     {***갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑*****
        세금차액부분( 갑근세 )을 구한다. - END
      ***갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑갑****}


     {***주    주    주    주    주    주    주    주    주***
        세금차액부분( 주민세 )을 구한다. - BEGIN
      ***주    주    주    주    주    주    주    주    주***}
     if (tke_PY_JTAX_GAP > 0) and
          ((tss_PY_RES_TAX > 0) or
          (tss_BNS_RES_TAX > 0)) then //*주민세차액이 현재 남아있고 이번달 급여주민세나 상여주민세 징수액이 있다면*/
     begin
          //*먼저 급여주민세징수액 부분을 뺀다.*/
          i_NTMP3 := (tke_PY_JTAX_GAP - tss_PY_RES_TAX);

          if (i_NTMP3 < 0) then //* 급여주민세징수액 부분을 cover하지 못하면 */
          begin
               tke_RES_9 := 0; //* 주민세 9월잔액을 급여주민세차액으로 */
               tss_PY_RES_TAX := (tss_PY_RES_TAX - tke_PY_JTAX_GAP);
          end
          else //* 급여주민세징수액 부분을 빼고도 금액이 남았으면 상여주민세징수액을 뺀다.*/
          begin
               tss_PY_RES_TAX := 0; //* 급여주민세차액이 이번월 급여주민세를 cover할 수 있으므로 */

               //* 급여주민세징수액을 빼고난 금액으로 상여주민세징수액을 뺀다. */
               i_NTMP4 := (i_NTMP3 - tss_BNS_RES_TAX);

               if (i_NTMP4 < 0) then //* 상여주민세징수액 부분을 cover하지 못하면 */
               begin
                    tke_RES_9 := 0; //* 주민세 9월잔액을 급여주민세차액으로 */

                    //* 상여주민세징수액 - ( 주민세차액-급여주민세징수액을 뺀 금액) */
                    tss_BNS_RES_TAX := (tss_BNS_RES_TAX - i_NTMP3);
               end
               else
               begin
                    tke_RES_9 := i_NTMP4;
                    tss_BNS_RES_TAX := 0; //*상여주민세징수액까지도 cover할 수 있으므로*/
               end;
          end;
          //* 주민세 잔액차액은 급여주민세차액에서 주민세 9월잔액을 빼면 구해진다. */
          tke_RES_RMAIN := (tke_PY_JTAX_GAP - tke_RES_9);
     end
     else
     begin
          tke_RES_9 := 0;
          tke_RES_RMAIN := tke_PY_JTAX_GAP;
     end;
     {***주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주*****
        세금차액부분( 갑근세 )을 구한다. - END
      ***주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주주****}

     {**************************
       세금차액테이블의 값 수정
     ***************************}
     with wADOQuery do
     begin
          try
               Close;
               wRc := begin_work(wADOQuery);
               Sql.Clear;

               sSql := 'UPDATE  GBKTEMPT                           ' +
                    '  SET    GAP_9     = :tke_GAP_9     ,      ' +
                    '         RES_9     = :tke_RES_9     ,      ' +
                    '         GAP_RMAIN = :tke_GAP_RMAIN ,      ' +
                    '         RES_RMAIN = :tke_RES_RMAIN        ' +
                    '  where  ID = :tss_ID ;                    ';

               Sql.Add(sSql);
               Parameters.ParamByName('tke_GAP_9').Value := tke_GAP_9;
               Parameters.ParamByName('tke_RES_9').Value := tke_RES_9;
               Parameters.ParamByName('tke_GAP_RMAIN').Value := tke_GAP_RMAIN;
               Parameters.ParamByName('tke_RES_RMAIN').Value := tke_RES_RMAIN;
               Parameters.ParamByName('tss_ID').Value := tss_ID;

               ExecSql;
          except
               on E: Exception do
               begin
                    wRc := rollback_work(wADOQuery);
                    wADOQuery.Destroy;
                    Result := FAILURE;
                    ShowMessage('세금차액테이블 수정 실패' + #13#10 + '[' + E.Message + ']');
                    Exit;
               end;
          end;
     end;
     wADOQuery.Destroy;

     Result := SUCCESS;
end;

{*----------------------------------------------------------------------------*
 *                급여계산 실적 저장                                          *
 *----------------------------------------------------------------------------*}

function fn_update_tax(): Integer;
begin
     Result := update_tax_gbsacott(); //*     월별급여/상여 table              */
end;



{*----------------------------------------------------------------------------*
 *     세금계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*}

function update_tax_gbsacott(): Integer;
var
     i_return: Integer;
     wADOQuery: TADOQuery;
     sSql: string;
     wRc: Integer;
begin
     Result := 0;

     i_return := 0;
     sSql := 'UPDATE   GBSASOCT                                      ' +
           'SET                                                      ' +
           '    JOBTYPE_CD      =  ''' + tss_JOBTYPE_CD + '''           ,  ' + //*      직종코드                */
           '    JOBTYPE1_CD     =  ''' + tss_JOBTYPE1_CD + '''           ,  ' + //*      대분직종-파트구분       */
           '    SPSE            =  ''' + tss_SPSE + '''           ,  ' + //*      배우자                  */
           '    DTAX_SPRT       =  ' + IntToStr(tss_DTAX_SPRT) + '           ,  ' + //*      세공제부양가족          */
           '    PYMT_HUND       =  ' + IntToStr(tss_PYMT_HUND) + '           ,  ' + //*      본봉100%              */
           '    PYMT_BON        =  ' + IntToStr(tss_PYMT_BON) + '           ,  ' + //*      본봉                  */
           '    DUTY_ALW        =  ' + IntToStr(tss_DUTY_ALW) + '           ,  ' + //*      직책수당              */
           '    JOB_ALW         =  ' + IntToStr(tss_JOB_ALW) + '           ,  ' + //*      직무수당              */
           '    TRT_ALW         =  ' + IntToStr(tss_TRT_ALW) + '           ,  ' + //*      진료수당              */
           '    PRTRT_ALW       =  ' + IntToStr(tss_PRTRT_ALW) + '           ,  ' + //*      지정진료수당          */
           '    TECH_ALW        =  ' + IntToStr(tss_TECH_ALW) + '           ,  ' + //*      기술수당              */
           '    MNTR_ALW        =  ' + IntToStr(tss_MNTR_ALW) + '           ,  ' + //*      출납수당              */
           '    SPEC_ALW        =  ' + IntToStr(tss_SPEC_ALW) + '           ,  ' + //*      별정수당              */
           '    AUDT_ALW        =  ' + IntToStr(tss_AUDT_ALW) + '           ,  ' + //*      감사수당              */
           '    SEC_ALW         =  ' + IntToStr(tss_SEC_ALW) + '           ,  ' + //*      비서수당              */
           '    LDR_ALW         =  ' + IntToStr(tss_LDR_ALW) + '           ,  ' + //*      반장수당              */
           '    FXMN_ALW        =  ' + IntToStr(tss_FXMN_ALW) + '           ,  ' + //*      정액수당              */
           '    LTERM_ALW       =  ' + IntToStr(tss_LTERM_ALW) + '           ,  ' + //*      장기근속수당          */
           '    LVSPRT_ALW      =  ' + IntToStr(tss_LVSPRT_ALW) + '           ,  ' + //*      가계보조수당          */
           '    MEAL_SPRT_M     =  ' + IntToStr(tss_MEAL_SPRT_M) + '           ,  ' + //*      급식보조비            */
           '    TRAF_SPRT_M     =  ' + IntToStr(tss_TRAF_SPRT_M) + '           ,  ' + //*      교통보조비            */
           '    FAMLY_ALW       =  ' + IntToStr(tss_FAMLY_ALW) + '           ,  ' + //*      가족수당              */
           '    DNGR_ALW        =  ' + IntToStr(tss_DNGR_ALW) + '           ,  ' + //*      위험수당              */
           '    DWOO_ALW        =  ' + IntToStr(tss_DWOO_ALW) + '           ,  ' + //*      대우수당              */
           '    OTH1_ALW        =  ' + IntToStr(tss_OTH1_ALW) + '           ,  ' + //*      기타수당1             */
           '    OTH2_ALW        =  ' + IntToStr(tss_OTH2_ALW) + '           ,  ' + //*      기타수당2             */
           '    OTH3_ALW        =  ' + IntToStr(tss_OTH3_ALW) + '           ,  ' + //*      기타수당3             */
           '    OTHER_PY1       =  ' + IntToStr(tss_OTHER_PY1) + '           ,  ' + //*      기타지급1             */
           '    OTHER_PY2       =  ' + IntToStr(tss_OTHER_PY2) + '           ,  ' + //*      기타지급2             */
           '    TEEN_FEE        =  ' + IntToStr(tss_TEEN_FEE) + '           ,  ' + //*      중고학자금            */
           '    UNIV_SPRT       =  ' + IntToStr(tss_UNIV_SPRT) + '           ,  ' + //*      대학학비보조          */
           '    PRMT_ALW        =  ' + IntToStr(tss_PRMT_ALW) + '           ,  ' + //*      업무보조비            */
           '    HOLI_ALW        =  ' + IntToStr(tss_HOLI_ALW) + '           ,  ' + //*      휴일근무수당          */
           '    OT_ALW          =  ' + IntToStr(tss_OT_ALW) + '           ,  ' + //*      시간외수당            */
           '    NGT_ALW         =  ' + IntToStr(tss_NGT_ALW) + '           ,  ' + //*      야간근무수당          */
           '    NNGT_ALW        =  ' + IntToStr(tss_NNGT_ALW) + '           ,  ' + //*      통상야근수당          */
           '    PTM_PTMPY       =  ' + IntToStr(tss_PTM_PTMPY) + '           ,  ' + //*      시간제시간급          */
           '    PTM_OTPY        =  ' + IntToStr(tss_PTM_OTPY) + '           ,  ' + //*      시간제ＯＴ수당        */
           '    BNS             =  ' + IntToStr(tss_BNS) + '           ,  ' + //*      상여금                */
           '    SPC_BNS         =  ' + IntToStr(tss_SPC_BNS) + '           ,  ' + //*      특별상여금            */
           '    PTRAIN_MN       =  ' + IntToStr(tss_PTRAIN_MN) + '           ,  ' + //*      체력단련비            */
           '    ATT_ALW         =  ' + IntToStr(tss_ATT_ALW) + '           ,  ' + //*      정근수당              */
           '    INCNTIV         =  ' + IntToStr(tss_INCNTIV) + '           ,  ' + //*      성과급                */
           '    NOREST_ALW      =  ' + IntToStr(tss_NOREST_ALW) + '           ,  ' + //*      연월차수당            */
           '    PY_GATAX        =  ' + IntToStr(tss_PY_GATAX) + '           ,  ' + //*      급여갑근세            */
           '    PY_TAX_D        =  ' + IntToStr(tss_PY_TAX_D) + '           ,  ' + //*      급여세액공제          */
           '    PY_FUND_MN      =  ' + IntToStr(tss_PY_FUND_MN) + '           ,  ' + //*      급여기금출연금        */
           '    PY_GATAX_C      =  ' + IntToStr(tss_PY_GATAX_C) + '           ,  ' + //*      갑근세징수액          */
           '    PY_RES_TAX      =  ' + IntToStr(tss_PY_RES_TAX) + '           ,  ' + //*      급여주민세            */
           '    BNS_GATAX       =  ' + IntToStr(tss_BNS_GATAX) + '           ,  ' + //*      상여갑근세            */
           '    BNS_TAX_D       =  ' + IntToStr(tss_BNS_TAX_D) + '           ,  ' + //*      상여세액공제          */
           '    BNS_FUND_MN     =  ' + IntToStr(tss_BNS_FUND_MN) + '           ,  ' + //*      상여기금출연          */
           '    BNS_GATAX_C     =  ' + IntToStr(tss_BNS_GATAX_C) + '           ,  ' + //*      상여갑근세징수        */
           '    BNS_RES_TAX     =  ' + IntToStr(tss_BNS_RES_TAX) + '           ,  ' + //*      상여주민세            */
           '    JAEH_SVG        =  ' + IntToStr(tss_JAEH_SVG) + '           ,  ' + //*      재형저축              */
           '    WKER_SVG        =  ' + IntToStr(tss_WKER_SVG) + '           ,  ' + //*      근로자장기저축        */
           '    RURAL_TAX       =  ' + IntToStr(tss_RURAL_TAX) + '           ,  ' + //*      농어촌특별세          */
           '    EXEMPT          =  ' + IntToStr(tss_EXEMPT) + '           ,  ' + //*      비과세                */
           '    TEACH_MN        =  ' + IntToStr(tss_TEACH_MN) + '           ,  ' + //*      교원공제금            */
           '    TEACH_LND       =  ' + IntToStr(tss_TEACH_LND) + '           ,  ' + //*      교원공제대출          */
           '    NPEN_MONY       =  ' + IntToStr(tss_NPEN_MONY) + '           ,  ' + //*      국민연금              */
           '    CAREINS_MN      =  ' + IntToStr(tss_CAREINS_MN) + '           ,  ' + //*      의료보험료            */
           '    VILBNK_RPY      =  ' + IntToStr(tss_VILBNK_RPY) + '           ,  ' + //*      마을금고상환          */
           '    UNFEE_DED       =  ' + IntToStr(tss_UNFEE_DED) + '           ,  ' + //*      노조회비              */
           '    DON_DED         =  ' + IntToStr(tss_DON_DED) + '           ,  ' + //*      기숙사비              */
           '    LFUND_DED       =  ' + IntToStr(tss_LFUND_DED) + '           ,  ' + //*      장기발전기금          */
           '    ASCN_DED        =  ' + IntToStr(tss_ASCN_DED) + '           ,  ' + //*      간호협회비            */
           '    HAMSU_DED       =  ' + IntToStr(tss_HAMSU_DED) + '           ,  ' + //*      함수회비              */
           '    PARKI_DED       =  ' + IntToStr(tss_PARKI_DED) + '           ,  ' + //*      주차요금              */
           '    BNKLN_DED       =  ' + IntToStr(tss_BNKLN_DED) + '           ,  ' + //*      은행대출상환          */
           '    DONAT_MONY      =  ' + IntToStr(tss_DONAT_MONY) + '           ,  ' + //*      기부금                */
           '    OTH_TENNIS      =  ' + IntToStr(tss_OTH_TENNIS) + '           ,  ' + //*      기타테니스            */
           '    OTH_DR          =  ' + IntToStr(tss_OTH_DR) + '           ,  ' + //*      기타의국              */
           '    OTH_INLAB       =  ' + IntToStr(tss_OTH_INLAB) + '           ,  ' + //*      기타내과임상          */
           '    OTH_D_MN1       =  ' + IntToStr(tss_OTH_D_MN1) + '           ,  ' + //*      기타공제금액1         */
           '    OTH_D_MN2       =  ' + IntToStr(tss_OTH_D_MN2) + '           ,  ' + //*      기타공제금액2         */
           '    DEPOSIT         =  ' + IntToStr(tss_DEPOSIT) + '           ,  ' + //*      정산예치금            */
           '    BOOK_MAGA       =  ' + IntToStr(tss_BOOK_MAGA) + '           ,  ' + //*      도서잡지대            */
           '    EMP_INS         =  ' + IntToStr(tss_EMP_INS) + '           ,  ' + //*      고용보험              */
           '    INDI_INS        =  ' + IntToStr(tss_INDI_INS) + '           ,  ' + //*      산재보험              */
           '    D_MONY_SUM      =  ' + IntToStr(tss_D_MONY_SUM) + '           ,  ' + //*      공제액계              */
           '    PY_T_SUM        =  ' + IntToStr(tss_PY_T_SUM) + '           ,  ' + //*      급여총액              */
           '    NETINCOM        =  ' + IntToStr(tss_NETINCOM) + '           ,  ' + //*      실수령액              */
           '    CREDIT_FS       =  ' + IntToStr(tss_CREDIT_FS) + '           ,  ' + //*      채권가압류            */
           '    ONWTCH_MN       =  ' + IntToStr(tss_ONWTCH_MN) + '           ,  ' + //*      당직비                */
           '    TVAC_BON        =  ' + IntToStr(tss_TVAC_BON) + '           ,  ' + //*      명절휴가비            */
           '    RSRCH_ALW       =  ' + IntToStr(tss_RSRCH_ALW) + '           ,  ' + //*      연구보조비            */
           '    NT_TEACH_S      =  ' + IntToStr(tss_NT_TEACH_S) + '           ,  ' + //*      국고교원보조          */
           '    FX_EDU_S        =  ' + IntToStr(tss_FX_EDU_S) + '           ,  ' + //*      정액교육지원비        */
           '    TEXT_RSRCH      =  ' + IntToStr(tss_TEXT_RSRCH) + '           ,  ' + //*      교재연구비            */
           '    PROF_RSRCH      =  ' + IntToStr(tss_PROF_RSRCH) + '           ,  ' + //*      교수직연구비          */
           '    PROF_DENBN      =  ' + IntToStr(tss_PROF_DENBN) + '           ,  ' + //*      교수직치과성과급      */
           '    TVAC_WKALW      =  ' + IntToStr(tss_TVAC_WKALW) + '           ,  ' + //*      명절근무수당          */
           '    SP_C_ALW        =  ' + IntToStr(tss_SP_C_ALW) + '           ,  ' + //*      별정직책수당          */
           '    HEALTH_ALW      =  ' + IntToStr(tss_HEALTH_ALW) + '           ,  ' + //*      별정직책수당          */
           '    SP_P_ALW        =  ' + IntToStr(tss_SP_P_ALW) + '           ,  ' + //*      별정업무보조수당      */
           '    SP_E_ALW        =  ' + IntToStr(tss_SP_E_ALW) + '           ,  ' + //*      별정전문직수당        */
           '    NORMAL_SAL      =  ' + IntToStr(tss_NORMAL_SAL) + '           ,  ' + //*      통상임금              */
           '    RETCOM_D_MN     =  ' + IntToStr(tss_RETCOM_D_MN) + '           ,  ' + //*      연말정산결정세액      */
           '    RETCOM_ALW      =  ' + IntToStr(tss_RETCOM_ALW) + '           ,  ' + //*      연말정산결정세액      */
           '    EM_DANG_ALW     =  ' + IntToStr(tss_EM_DANG_ALW) + '           ,  ' + //*      연말정산결정세액      */
           '    IM_DANG_ALW     =  ' + IntToStr(tss_IM_DANG_ALW) + '           ,  ' + //*      연말정산결정세액      */
           '    EDIT_DT         =  CONVERT(CHAR(8),getdate() ,112)  ,  ' + //*      수정일                  */
           '    EDIT_ID         =  ''' + ID_WK + '''    ' + //*      수정자                  */
           'where PY_DT         =  ''' + PAY_DT + '''    ' +
           '  and PY_CD         =  ''' + PAY_CD + '''    ' +
           '  and HOSPI_CLS     =  ''1''                 ' +
           '  and JOBTYPE1_CD   =  ''' + JOBTYPE1_CD + ''' ' +
           '  and ID            =  ''' + tss_ID + '''  ';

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



{**************************************************************************
   상여세금부분 계산
 *************************************************************************}

procedure get_BNS_TAX_1_Month();
var
     i_div_m, Bns_Month: Integer;
begin
     i_div_m := 0;
     Bns_Month := 0;
     i_TOTAL_SANG := 0;

     if StrToInt(temp_BNS_MONTH) <> 0 then
     begin
          Bns_Month := StrToInt(temp_BNS_MONTH)
     end;

     if (tss_BNS > 0) then //* 3,6,9,10,12월 일반상여시    */
     begin
          case (StrToInt(PAY_MM)) of
               3, 6, 9, 10, 12: begin
                         i_div_m := 3;
                    end;
          else begin
                    i_div_m := StrToInt(PAY_MM);
               end;
          end;

          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_BNS + tss_TVAC_BON) / i_div_m)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_BNS + tss_TVAC_BON) / Bns_Month)
                    //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tss_BNS / i_div_m );
     end
     else if (tss_SPC_BNS > 0) then //* 특별상여（7월）          */
     begin
          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_SPC_BNS + tss_TVAC_BON) / 12)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_SPC_BNS + tss_TVAC_BON) / Bns_Month);
          //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tss_SPC_BNS / 7 );
     end;

     //* Warning!!! 전공의는 1999.08 성과급과 체단비를 합쳐서 계산했으므로 SKIP처리함. 1999.09부터는 풀어야 한다. */
     if (tss_PTRAIN_MN > 0) then {** &&
          strncmp( tss_JOBTYPE1_CD.arr, "2", 1 ) != 0   ) /p 가계지원비（2,4,5,8,10,11월） *}
     begin
          if tss_JOBTYPE1_CD <> '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 11: begin
                              i_div_m := 3;
                         end;
                    5: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end
          else if tss_JOBTYPE1_CD = '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 10: begin
                              i_div_m := 3;
                         end;
                    5, 11: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end
     end;
     if (tss_ATT_ALW > 0) then
     begin
          if tss_JOBTYPE1_CD <> '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 11: begin
                              i_div_m := 3;
                         end;
                    5: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end
          else if tss_JOBTYPE1_CD = '2' then
          begin
               case (StrToInt(PAY_MM)) of
                    2, 4: begin
                              i_div_m := 2;
                         end;
                    8, 10: begin
                              i_div_m := 3;
                         end;
                    5, 11: begin
                              i_div_m := 1;
                         end;
               else begin
                         i_div_m := StrToInt(PAY_MM);
                    end;
               end;
          end;

          if Bns_Month = 0 then
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_ATT_ALW) / i_div_m)
          else
               i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tss_ATT_ALW) / Bns_Month);

          //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tss_PTRAIN_MN + TVAC_BON) / i_div_m );
     end;

     i_yp_sang := i_TOTAL_SANG + i_NTMP_TOTBONG;
     i_yp_sang := ROUND(i_yp_sang * 12); // 년 상여

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 년상여금액 : ' + FormatFloat('#,###', i_yp_sang));
     MsgListBox.Repaint;
     //* 근로소득공제액을 구함. */
     i_gn_sang := fn_get_gnsogj(i_yp_sang); //근로소득공제액

     i_gwapyo_sang := (i_yp_sang - i_gn_sang); // 과세표준

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 과세표준 : ' + FormatFloat('#,###', i_gwapyo_sang));
     MsgListBox.Repaint;

     if tss_JOBTYPE1_CD <> '3' then
          tss_BNS_GATAX := fn_get_taxrate(i_gwapyo_sang) //월산출세액
     else
          tss_BNS_GATAX := fn_get_taxrate_3(i_gwapyo_sang); //월산출세액
     //tss_BNS_GATAX := fn_get_taxrate( i_gwapyo_sang );  // 산출세액

     if Bns_Month = 0 then
          tss_BNS_GATAX := cut_10((tss_BNS_GATAX - tss_PY_GATAX) * i_div_m) //월산출세액 = (산출세액 - 급여산출세액) * 개월수
     else
          tss_BNS_GATAX := cut_10((tss_BNS_GATAX - tss_PY_GATAX) * Bns_Month); //월산출세액 = (산출세액 - 급여산출세액) * 개월수
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 월산출세액 : ' + FormatFloat('#,###', tss_BNS_GATAX));
     MsgListBox.Repaint;

     //*------- 월세액공제계산 -----------*/
     if (tss_BNS_GATAX > (500000 / 12)) then //월세액공제
     begin
          tss_BNS_TAX_D := cut_10(Trunc((275000 / 12) + (tss_BNS_GATAX - (500000 / 12)) * 0.3))
     end
     else
          tss_BNS_TAX_D := cut_10(Trunc(tss_BNS_GATAX * 0.55));


     tss_BNS_TAX_D := cut_10(tss_BNS_TAX_D);

     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 월세액 공제 : ' + FormatFloat('#,###', tss_BNS_TAX_D));

     //세액공제 (50만 한도)
     if tss_BNS_TAX_D > Trunc(500000 / 12) then
          tss_BNS_TAX_D := Trunc(500000 / 12) - tss_PY_TAX_D
     else
          tss_BNS_TAX_D := tss_BNS_TAX_D - tss_PY_TAX_D;

     //    if tss_BNS_TAX_D < 0 then tss_BNS_TAX_D := 0;
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 50 한도세액 공제 : ' + FormatFloat('#,###', tss_BNS_TAX_D));

     //*------- 상여갑근세징수액 ------*/
     //상여갑근세징수 = 상여갑근세  - 세액공제
     tss_BNS_GATAX_C_1 := tss_BNS_GATAX - (tss_BNS_TAX_D + tss_BNS_FUND_MN);

     tss_BNS_GATAX_C_1 := cut_10(tss_BNS_GATAX_C_1 + 5);
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 갑근세 : ' + FormatFloat('#,###', tss_BNS_GATAX_C_1));

     //*------- 상여주민세징수액 ------*/
     tss_BNS_RES_TAX_1 := cut_10(Trunc(tss_BNS_GATAX_C_1 * 0.1));
     //tss_BNS_RES_TAX := KRound( Trunc(tss_BNS_GATAX_C * 0.1 ) );
     MsgListBox.Items.Add('( ' + tss_ID + ' ) 상여 주민세 : ' + FormatFloat('#,###', tss_BNS_RES_TAX_1));
     MsgListBox.Repaint;

end;

end.
{*============================================================================*/
/*-------      세  금  계  산  프  로  그  램    E  N  D  !          ---------*/
/*============================================================================*}

