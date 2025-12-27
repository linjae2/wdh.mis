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
unit gby_px_01_pro;

interface
uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
   DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
   tmo_BNS_GATAX_C_1: LongInt;
   tmo_BNS_RES_TAX_1: LongInt;
   sKey_Value: string;
   Check_UnFree: Integer; //노조공제여부...


function GNRO_MAX: LongInt; //*  근로소득      공제한도액  */
function GNRO_BASE: LongInt; //*  근로소득      공제기준액  */
function BASE_GJ: LongInt; //*  기초          공제액      */
function WIFE_GJ: LongInt; //*  배우자        공제액      */
function FMLY_GJ: LongInt; //*  부양가족      공제액      */
function SOSU_GJ: LongInt; //*  소수공제자 추가 공제액    */
function SPEC_GJ: LongInt; //*  표준(특별)    공제액      */

function gby_gbx_calc01_proc(py_key_Value, ipay_dt, iid, iBns_Moneh: string): Integer;

function calc_month_tax(): LongInt;
function fn_get_taxrate(amt: Integer): Integer;
function fn_get_taxrate_3(amt: Integer): Integer;
function fn_get_gigum(): Integer;
function fn_get_gnsogj(amt: Integer): Integer;
function fn_get_taxid(): Integer;
function fn_calc_charaek(): Integer; //* 1999년 9월 세법개정으로 인한 함수 */
function get_fix_dedmn(): Integer;
function is_bonus_mm(): Integer;

procedure fn_calc_tax();
procedure get_BNS_TAX();
procedure get_BNS_TAX_1_Month();

//2012.09.24 간이소득세액 적용  -start
procedure fn_calc_tax_201209();
//2012.09.24 간이소득세액 적용  -end

//전년도 부양가족인원수 가져온다..
function Familly_Calc_sprt(sid, Year: string): Integer;

implementation
uses comfunc, pay, mUtils,
   GBSALBCT, //* 급여기본정보 테이블 */
   GBPYNMMT, //* 급여항목금액 테이블 */
   GBCARECT, //* 의료보험금액 테이블 */
   GBTAXRAT, //* 급여세율 테이블     */
   GBMOSALT, //* 월별 급여 테이블    */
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

function gby_gbx_calc01_proc(py_key_Value, ipay_dt, iid, iBns_Moneh: string): Integer;
var
   i, count: Integer;
   wADOQuery: TADOQuery;
   wRc: Integer;
   fail_sum: Integer;
begin
   Result := 0;
   fail_sum := 0;

   apay_dt := '';
   temp_BNS_MONTH := '6';

   sKey_Value := '';

   sKey_Value := py_key_Value;

   apay_dt := ipay_dt;

   PAY_MM := Copy(ipay_dt, 5, 2);

   PAY_DT := apay_dt;
   temp_BNS_MONTH := '6';

   ID_CALC := iid; //작업할 개인번호*/
   //* 월급여 공제기준금액들을 구한다.   */
   if (get_fix_dedmn() = FAILURE) then
   begin
      Result := 98;
      Exit;
   end;
   clear_all_variables();

   fail_sum := calc_month_tax();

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
            'FROM   GBPYNMMT               ' +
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
            '   from   GBMOSALT                               ' +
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
   {*-----------------------------------------------------------------------
       월별급여 TABLE을 읽는다.
   -------------------------------------------------------------------------*}
   sSql := 'select  /*+ rule */                       ' +
//      '       A.ID                            ,  ' + //*개인번호             */
//   '       A.JOBTYPE_CD                    ,  ' + //*직종코드             */
//   '       A.JOBTYPE1_CD                   ,  ' + //*대분직종-파트        */
//   '       A.SPSE                          ,  ' + //*배우자               */
//   '       A.DTAX_SPRT                     ,  ' + //*세공제 부양가족      */
//   ' case when isnull(A.MATE_CHK,0) = 0 then ''N'' else ''Y''  end SPSE   ,  ' +
//   '       case when isnull(A.MATE_CHK,0) = 0 then isnull(A.SPSE_VAL,0)  else isnull(A.SPSE_VAL,0) +1  end DTAX_SPRT   , ' +
   '       B.ID                            ,  ' + //*개인번호             */
   '       B.JOBTYPE_CD                    ,  ' + //*직종코드             */
   '       B.JOBTYPE1_CD                   ,  ' + //*대분직종-파트        */
   '       B.SPSE                          ,  ' + //*배우자               */
   '       B.DTAX_SPRT                     ,  ' + //*세공제 부양가족      */
   '       0  UNFEE_DEDCD                   ,                                          ' +
//2012.09.24 간이세액용 부양가족(본인포함), 다자녀(19세이하자녀) -start
   '       B.BUYA                          ,  ' + //*부양가족(본인포함,배우자,자녀외부양가족,19세이하자녀)*/
   '       B.DAJA                          ,  ' +  //*다자녀(19세이하자녀 연말정산기준)*/
//2012.09.24 간이세액용 부양가족(본인포함), 다자녀(19세이하자녀)-end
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
   '       SUM(  B.EM_DANG_ALW  ) as EM_DANG_ALW,             ' + //*통상임금             */
   '       SUM(  ISNULL(B.UNFEE_MN,0)  ) as UNFEE_MN             ' + //*통상임금             */
//2011.05.11 급여기본 대신에 연말정산    넣는다.     GBSALBCT
//   ' from  GBYRADJMT A, GBMOSALT B               ' +
     ' from  GBMOSALT B               ' +
      'where  B.PY_DT  LIKE ''' + Trim(PAY_DT) + '''   ' +
   //   '  and  A.ADJMT_DT  LIKE ''' + Trim(PAY_DT) + '''   ' +
      '  and  B.PY_CD       = ''1''   ' +
      '  and  B.HOSPI_CLS   = ''1''                ' +
      '  and  B.JOBTYPE1_CD = ''3''  ' +
      '  and  B.ID = ISNULL( LTRIM(RTRIM(''' + ID_CALC + ''')), B.ID )       ' +
      '  and  ISNULL( LTRIM(RTRIM(B.END_CLS)), ''N'' ) != ''Y''       ' + //* 마감처리되지 않은 DATA들만 계산 */
//   '  and  A.ID = B.ID                        ' +
//      'group by A.ID          ,                  ' +
//      '         A.JOBTYPE_CD  ,                  ' +
//      '         A.JOBTYPE1_CD ,                  ' +
//      '         A.SPSE        ,                  ' +
//      '         A.DTAX_SPRT                      ';
//   ' case when isnull(A.MATE_CHK,0) = 0 then ''N'' else ''Y''  end    ,  ' +
//   '       case when isnull(A.MATE_CHK,0) = 0 then isnull(A.SPSE_VAL,0)  else isnull(A.SPSE_VAL,0) +1  end     ' ;
      'group by B.ID          ,                  ' +
      '         B.JOBTYPE_CD  ,                  ' +
      '         B.JOBTYPE1_CD ,                  ' +
      '         B.SPSE        ,                  ' +
      '         B.DTAX_SPRT   ,                  ' +
      '         B.BUYA        ,                  ' + //*부양가족(본인포함,배우자,자녀외부양가족,19세이하자녀)*/
      '         B.DAJA                           '; //*다자녀(19세이하자녀 연말정산기준)*/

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

         tsa_ID := FieldByName('ID').AsString; //*P     개인번호                */
//         tsa_PY_DT := FieldByName('PY_DT').AsString; //*P     개인번호                */
         tsa_JOBTYPE_CD := FieldByName('JOBTYPE_CD').AsString; //*직종코드                      */
         tsa_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString; //*대분직종-파트                 */
         tsa_SPSE := FieldByName('SPSE').AsString; //*배우자                        */
         tsa_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString; //*배우자                        */
         tsa_DTAX_SPRT := FieldByName('DTAX_SPRT').AsInteger; //*세공제 부양가족               */
//2012.09.14 간이세액용 부양가족(본인포함), 다자녀(19세이하자녀) -start
         tsa_BUYA        := FieldByName('BUYA').AsInteger;         //*부양가족(본인포함,배우자,자녀외부양가족,19세이하자녀)*/
         tsa_DAJA        := FieldByName('DAJA').AsInteger;         //*다자녀(19세이하자녀 연말정산기준)*/
//2012.09.14 간이세액용 부양가족(본인포함), 다자녀(19세이하자녀)-end
         tmo_PYMT_HUND := FieldByName('PYMT_HUND').AsInteger; //*본봉100%             */
         tmo_PYMT_BON := FieldByName('PYMT_BON').AsInteger; //*본봉                 */
         tmo_DUTY_ALW := FieldByName('DUTY_ALW').AsInteger; //*직책수당             */
         tmo_JOB_ALW := FieldByName('JOB_ALW').AsInteger; //*직무수당             */
         tmo_TRT_ALW := FieldByName('TRT_ALW').AsInteger; //*진료수당             */
         tmo_PRTRT_ALW := FieldByName('PRTRT_ALW').AsInteger; //*지정진료수당         */
         tmo_TECH_ALW := FieldByName('TECH_ALW').AsInteger; //*기술수당             */
         tmo_MNTR_ALW := FieldByName('MNTR_ALW').AsInteger; //*출납수당             */
         tmo_SPEC_ALW := FieldByName('SPEC_ALW').AsInteger; //*별정수당             */
         tmo_AUDT_ALW := FieldByName('AUDT_ALW').AsInteger; //*감사수당             */
         tmo_SEC_ALW := FieldByName('SEC_ALW').AsInteger; //*비서수당             */
         tmo_LDR_ALW := FieldByName('LDR_ALW').AsInteger; //*반장수당             */
         tmo_FXMN_ALW := FieldByName('FXMN_ALW').AsInteger; //*정액수당             */
         tmo_LTERM_ALW := FieldByName('LTERM_ALW').AsInteger; //*장기근속수당         */
         tmo_LVSPRT_ALW := FieldByName('LVSPRT_ALW').AsInteger; //*가계보조수당         */
         tmo_MEAL_SPRT_M := FieldByName('MEAL_SPRT_M').AsInteger; //*급식보조비           */
         tmo_TRAF_SPRT_M := FieldByName('TRAF_SPRT_M').AsInteger; //*교통보조비           */
         tmo_FAMLY_ALW := FieldByName('FAMLY_ALW').AsInteger; //*가족수당             */
         tmo_DNGR_ALW := FieldByName('DNGR_ALW').AsInteger; //*위험수당             */
         tmo_DWOO_ALW := FieldByName('DWOO_ALW').AsInteger; //*대우수당             */
         tmo_OTH1_ALW := FieldByName('OTH1_ALW').AsInteger; //*기타수당1            */
         tmo_OTH2_ALW := FieldByName('OTH2_ALW').AsInteger; //*기타수당2            */
         tmo_OTH3_ALW := FieldByName('OTH3_ALW').AsInteger; //*기타수당3            */
         tmo_OTHER_PY1 := FieldByName('OTHER_PY1').AsInteger; //*기타지급1            */
         tmo_OTHER_PY2 := FieldByName('OTHER_PY2').AsInteger; //*기타지급2            */
         tmo_TEEN_FEE := FieldByName('TEEN_FEE').AsInteger; //*중고학자금           */
         tmo_UNIV_SPRT := FieldByName('UNIV_SPRT').AsInteger; //*대학학비보조         */
         tmo_PRMT_ALW := FieldByName('PRMT_ALW').AsInteger; //*업무보조비           */
         tmo_HOLI_ALW := FieldByName('HOLI_ALW').AsInteger; //*휴일근무수당         */
         tmo_OT_ALW := FieldByName('OT_ALW').AsInteger; //*시간외수당           */
         tmo_NGT_ALW := FieldByName('NGT_ALW').AsInteger; //*야간근무수당         */
         tmo_NNGT_ALW := FieldByName('NNGT_ALW').AsInteger; //*통상야근수당         */
         tmo_PTM_PTMPY := FieldByName('PTM_PTMPY').AsInteger; //*시간제시간급         */
         tmo_PTM_OTPY := FieldByName('PTM_OTPY').AsInteger; //*시간제ＯＴ수당       */
         tmo_BNS := FieldByName('BNS').AsInteger; //*상여금               */
         tmo_SPC_BNS := FieldByName('SPC_BNS').AsInteger; //*특별상여금           */
         tmo_PTRAIN_MN := FieldByName('PTRAIN_MN').AsInteger; //*체력단련비           */
         tmo_ATT_ALW := FieldByName('ATT_ALW').AsInteger; //*정근수당             */
         tmo_INCNTIV := FieldByName('INCNTIV').AsInteger; //*성과급               */
         tmo_NOREST_ALW := FieldByName('NOREST_ALW').AsInteger; //*연월차수당           */
         tmo_PY_GATAX := FieldByName('PY_GATAX').AsInteger; //*급여갑근세           */
         tmo_PY_TAX_D := FieldByName('PY_TAX_D').AsInteger; //*급여세액공제         */
         tmo_PY_FUND_MN := FieldByName('PY_FUND_MN').AsInteger; //*급여기금출연금       */
         tmo_PY_GATAX_C := FieldByName('PY_GATAX_C').AsInteger; //*갑근세징수액         */
         tmo_PY_RES_TAX := FieldByName('PY_RES_TAX').AsInteger; //*급여주민세           */
         tmo_BNS_GATAX := FieldByName('BNS_GATAX').AsInteger; //*상여갑근세           */
         tmo_BNS_TAX_D := FieldByName('BNS_TAX_D').AsInteger; //*상여세액공제         */
         tmo_BNS_FUND_MN := FieldByName('BNS_FUND_MN').AsInteger; //*상여기금출연         */
         tmo_BNS_GATAX_C := FieldByName('BNS_GATAX_C').AsInteger; //*상여갑근세징수       */
         tmo_BNS_RES_TAX := FieldByName('BNS_RES_TAX').AsInteger; //*상여주민세           */
         tmo_JAEH_SVG := FieldByName('JAEH_SVG').AsInteger; //*재형저축             */
         tmo_WKER_SVG := FieldByName('WKER_SVG').AsInteger; //*근로자장기저축       */
         tmo_RURAL_TAX := FieldByName('RURAL_TAX').AsInteger; //*농어촌특별세         */
         tmo_EXEMPT := FieldByName('EXEMPT').AsInteger; //*비과세               */
         tmo_TEACH_MN := FieldByName('TEACH_MN').AsInteger; //*교원공제금           */
         tmo_TEACH_LND := FieldByName('TEACH_LND').AsInteger; //*교원공제대출         */
         tmo_NPEN_MONY := FieldByName('NPEN_MONY').AsInteger; //*국민연금             */
         tmo_CAREINS_MN := FieldByName('CAREINS_MN').AsInteger; //*의료보험료           */
         tmo_VILBNK_RPY := FieldByName('VILBNK_RPY').AsInteger; //*마을금고상환         */
         tmo_UNFEE_DED := FieldByName('UNFEE_DED').AsInteger; //*노조회비             */
         tmo_DON_DED := FieldByName('DON_DED').AsInteger; //*기숙사비             */
         tmo_LFUND_DED := FieldByName('LFUND_DED').AsInteger; //*장기발전기금         */
         tmo_ASCN_DED := FieldByName('ASCN_DED').AsInteger; //*간호협회비           */
         //tmo_HAMSU_DED    := 0;        //*함수회비             */
         tmo_HAMSU_DED := FieldByName('HAMSU_DED').AsInteger; //*함수회비             */
         tmo_PARKI_DED := FieldByName('PARKI_DED').AsInteger; //*주차요금             */
         tmo_BNKLN_DED := FieldByName('BNKLN_DED').AsInteger; //*은행대출상환         */
         tmo_DONAT_MONY := FieldByName('DONAT_MONY').AsInteger; //*기부금               */
         tmo_OTH_TENNIS := FieldByName('OTH_TENNIS').AsInteger; //*기타테니스           */
         tmo_OTH_DR := FieldByName('OTH_DR').AsInteger; //*기타의국             */
         tmo_OTH_INLAB := FieldByName('OTH_INLAB').AsInteger; //*기타내과임상         */
         tmo_OTH_D_MN1 := FieldByName('OTH_D_MN1').AsInteger; //*기타공제금액1        */
         tmo_OTH_D_MN2 := FieldByName('OTH_D_MN2').AsInteger; //*기타공제금액2        */
         tmo_DEPOSIT := FieldByName('DEPOSIT').AsInteger; //*정산예치금           */
         tmo_BOOK_MAGA := FieldByName('BOOK_MAGA').AsInteger; //*도서잡지대           */
         tmo_EMP_INS := FieldByName('EMP_INS').AsInteger; //*고용보험             */
         tmo_INDI_INS := FieldByName('INDI_INS').AsInteger; //*산재보험             */
         tmo_D_MONY_SUM := FieldByName('D_MONY_SUM').AsInteger; //*공제액계             */
         tmo_PY_T_SUM := FieldByName('PY_T_SUM').AsInteger; //*급여총액             */
         tmo_NETINCOM := FieldByName('NETINCOM').AsInteger; //*실수령액             */
         tmo_CREDIT_FS := FieldByName('CREDIT_FS').AsInteger; //*채권가압류           */
         tmo_ONWTCH_MN := FieldByName('ONWTCH_MN').AsInteger; //*당직비               */
         tmo_TVAC_BON := FieldByName('TVAC_BON').AsInteger; //*명절휴가비           */
         tmo_RSRCH_ALW := FieldByName('RSRCH_ALW').AsInteger; //*연구보조비           */
         tmo_NT_TEACH_S := FieldByName('NT_TEACH_S').AsInteger; //*국고교원보조         */
         tmo_FX_EDU_S := FieldByName('FX_EDU_S').AsInteger; //*정액교육지원비       */
         tmo_TEXT_RSRCH := FieldByName('TEXT_RSRCH').AsInteger; //*교재연구비           */
         tmo_PROF_RSRCH := FieldByName('PROF_RSRCH').AsInteger; //*교수직연구비         */
         tmo_PROF_DENBN := FieldByName('PROF_DENBN').AsInteger; //*교수직치과성과급     */
         tmo_TVAC_WKALW := FieldByName('TVAC_WKALW').AsInteger; //*명절근무수당         */
         tmo_SP_C_ALW := FieldByName('SP_C_ALW').AsInteger; //*별정직책수당         */
         tmo_SP_P_ALW := FieldByName('SP_P_ALW').AsInteger; //*별정업무보조수당     */
         tmo_SP_E_ALW := FieldByName('SP_E_ALW').AsInteger; //*별정전문직수당       */
         tmo_NORMAL_SAL := FieldByName('NORMAL_SAL').AsInteger; //*통상임금             */
         tmo_COO_TRT_ALW := FieldByName('COO_TRT_ALW').AsInteger; //*통상임금             */
         tmo_IM_DANG_ALW := FieldByName('IM_DANG_ALW').AsInteger; //*통상임금             */
         tmo_EM_DANG_ALW := FieldByName('EM_DANG_ALW').AsInteger; //*통상임금             */
         tmo_UNFEE_MN := FieldByName('UNFEE_MN').AsInteger; //*토요진료수당             */

         {/*급여기본정보사항을 읽어온다.
         fn_get_gbsalbct();         만약 세금관련 부양가족 외에 더 필요하다면 풀어준다.****}
//2012.09.14 간이세액적용에 따른 분리 -start
          IF copy(PAY_DT,1,6)  < '201210' THEN
           BEGIN
            fn_calc_tax(); //* 세금 계산   */
           END
          ELSE
           BEGIN
            fn_calc_tax_201209(); //* 세금 계산   */
           END  ;
//2012.09.14 간이세액적용에 따른 분리 -end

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

   //  i_NTMP_TOTBONG :=  tmo_PY_T_SUM;
   //6개항목이외의 급여 항목....
   // 2006년도 연말정산 6개의 항목에 토요진료수당 추가 : tmo_UNFEE_MN
   i_NTMP_TOTBONG := (tmo_PY_T_SUM) - //급여총액
   (tmo_NT_TEACH_S + tmo_PROF_RSRCH + tmo_PRTRT_ALW + tmo_TRT_ALW + tmo_PROF_DENBN + tmo_OTH_DR + tmo_UNFEE_MN) -
      (tmo_BNS + tmo_ATT_ALW + tmo_SPC_BNS + tmo_TVAC_BON + tmo_OTH1_ALW + tmo_PTRAIN_MN);

   //*--- 각종 보조비　소득제외 적용 -------------*/
   //*- 직종 13 : 임상교수, 23 : 치과임상교수, 80 : 촉탁의사직 -*/
   if (tsa_JOBTYPE_CD = '13') or
      (tsa_JOBTYPE_CD = '23') or
      (tsa_JOBTYPE_CD = '24') or // 2006-05-23 신정선 샘 요청 촉탁 교수직(D6001 서광석) 직종코드 추가
      (tsa_JOBTYPE_CD = '26') or
      (tsa_JOBTYPE_CD = '80') then
   begin

      if sKey_Value <> '1' then
      begin
         i_NTMP2 := i_NTMP2 + tmo_RSRCH_ALW + //*연구보조비    */
         tmo_NT_TEACH_S + //*국고교원보조  */
         tmo_FX_EDU_S + //*정액교육지원비*/
         tmo_TEXT_RSRCH; //*교재연구비    */
      end;

      i_NTMP2 := i_NTMP2 + tmo_MEAL_SPRT_M;

      if sKey_Value <> '1' then
      begin
//         if (i_NTMP2 >= 300000) then ///무조건 100000 결정..20050322 김준열확인..필..
//            i_NTMP_TOTBONG := i_NTMP_TOTBONG - 300000

         if (i_NTMP2 >= 100000) then ///무조건 100000 결정..20050322 김준열확인..필..
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - 100000
         else
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP2;
      end
      else
      begin
         if (i_NTMP2 >= 100000) then ///무조건 100000 결정..20050322 김준열확인..필..
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - 100000
         else
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP2;
      end;
   end
   else
   begin
      //*--- 급식보조비　소득제외 적용 --------------*/
      if (tsa_JOBTYPE1_CD = '1') or
         (tsa_JOBTYPE1_CD = '2') or
         (tsa_JOBTYPE1_CD = '3') or
         (tsa_JOBTYPE1_CD = '5') then
      begin
         //*  20040914 - 급식보조비　\80,000원까지 비과세 처리  */
         if (tmo_MEAL_SPRT_M >= 100000) then
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - 100000
         else
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - tmo_MEAL_SPRT_M;
      end;
   end;

   //2005년02월23일 비과세 항목에 당직비도 포함을 시킨다. 확인해는데..딴소리함 안되지..김준열도 확인 필했음...
   if tmo_ONWTCH_MN > 0 then
      i_NTMP_TOTBONG := i_NTMP_TOTBONG - tmo_ONWTCH_MN;

   i_yp := i_NTMP_TOTBONG * 12;

   //* 근로소득공제액을 구함. */
   i_gn := fn_get_gnsogj(i_yp);

   {**************************************************************************
    ------  급여세금부분 계산  -----------------------------------------------
    **************************************************************************}
   i_gwapyo := (i_yp - i_gn); //과세표준

   // 2008년도 1월은 이전 세율로 돌기 때문에 또다시 세금 작업 해준다....2008-01-03
   // if (tsa_JOBTYPE1_CD = '3') AND (Copy(PAY_DT,1,4) = '2008') then

   // 2008.01 ~ 2009.01 까지는 세율변경없이 무조건 fn_get_taxrate_3 세율로 간다.....2009-01-07
   if (tsa_JOBTYPE1_CD = '3') then
      tmo_PY_GATAX := fn_get_taxrate_3(i_gwapyo) //월산출세액
   else
      tmo_PY_GATAX := fn_get_taxrate(i_gwapyo); //월산출세액

   tmo_PY_GATAX := cut_10(tmo_PY_GATAX);
   //* 급여는 바로 절사처리. 상여는 절사처리 안하는 것에 주의!!!! */

   if (tsa_JOBTYPE_CD <> '20') and (tsa_JOBTYPE_CD <> '21') then
   begin
      //*------- 월세액공제 -----------*/
      if (tmo_PY_GATAX > Trunc(500000 / 12)) then
      begin
         tmo_PY_TAX_D := cut_10(Trunc((275000 / 12) + (tmo_PY_GATAX - (500000 / 12)) * 0.3));
         //tmo_PY_TAX_D := Trunc((275000/12) + (tmo_PY_GATAX - (500000/12)) * 0.3)
      end
      else
         tmo_PY_TAX_D := cut_10(Trunc(tmo_PY_GATAX * 0.55));

      tmo_PY_TAX_D := cut_10(tmo_PY_TAX_D + 5);
   end
   else
      tmo_PY_TAX_D := 0;

   //공제한도 (50만)
   if tmo_PY_TAX_D > Trunc(500000 / 12) then
      tmo_PY_TAX_D := cut_10(Trunc(500000 / 12)); //버림으로 20050108 신정선
   //tmo_PY_TAX_D := Ccut_10(Trunc(500000/12));

   //*------- 급여갑근세징수액 ------*/
   //갑근세징수  = 갑근세 -   급여세액공제
   tmo_PY_GATAX_C := tmo_PY_GATAX - tmo_PY_TAX_D;
   //*------- 급여기금출연금 ------*/
   if (tmo_JAEH_SVG > 0) then
   begin
      i_bulamt := fn_get_gigum();

      if (i_bulamt >= 0) then
      begin
         i_gigum := (tmo_JAEH_SVG - i_bulamt);
         if (i_gigum > 0) then
         begin
            tmo_PY_FUND_MN := Trunc(tmo_JAEH_SVG * 0.15);

            if (tmo_PY_GATAX_C >= tmo_PY_FUND_MN) then
            begin
               tmo_PY_GATAX_C := (tmo_PY_GATAX_C - tmo_PY_FUND_MN);
            end
            else
            begin
               tmo_PY_FUND_MN := tmo_PY_GATAX_C;
               tmo_PY_GATAX_C := 0;
            end;
         end;
      end;
   end;
   //*------- 급여주민세 ----------*/
   tmo_PY_RES_TAX := cut_10(Trunc(tmo_PY_GATAX_C * 0.1)); //버림으로 20050108 신정선
   //tmo_PY_RES_TAX :=  KRound(Trunc(tmo_PY_GATAX_C * 0.1) ) ;

   {*--------------------------------------------------------------------*
    * 상여세금 계산 여부 체크                                            *
    *--------------------------------------------------------------------*}
   if (is_bonus_mm() = TRUE) then
      get_BNS_TAX()
   else
   begin
      tmo_BNS_GATAX_C := 0;
      tmo_BNS_RES_TAX := 0;
      tmo_BNS_TAX_D := 0;
   end;

   {*88888888888888888888888888888888888888888888888888888888888888888888
     1999.09 세금계산 수정으로 차액부분 반영
     88888888888888888888888888888888888888888888888888888888888888888888*}
   if (Copy(OPTION_CLS, 1, 1) = '1') then //* 옵션에 '1'이 parameter로 넘어오면 */
   begin
      if (fn_calc_charaek() = SUCCESS) then
      begin
         //printf("\n GBKTEMPT 처리 성공 ID = %s", tsa_ID.arr );
      end
      else
      begin
         //printf("\n GBKTEMPT 비정상처리 ID = %s", tsa_ID.arr );
      end;
   end;

   ///갑근세와 주민세가 마이너스인경우 0으로 처리
   //CDSet1.PY_GATAX_C + CDSet1.BNS_GATAX_C
   //CDSet1.PY_RES_TAX + CDSet1.BNS_RES_TAX
   if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) < 0 then
   begin
      tmo_PY_GATAX_C := 0;
      tmo_BNS_GATAX_C := 0;
   end;
   if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) < 0 then
   begin
      tmo_PY_RES_TAX := 0;
      tmo_BNS_RES_TAX := 0;
   end;

   ///연말정산의 결정세액을 갑근세에 포함하는 로직을 반영하여야함...
   if akita2 = '4' then
   begin
      i_NTMP1 := 0;
      tmo_RETCOM_ALW := Return_YearPay(tsa_ID, IntToStr(StrToInt(Copy(apay_dt, 1, 4)) - 1), 'G');
      tmo_RETCOM_D_MN := Return_YearPay(tsa_ID, IntToStr(StrToInt(Copy(apay_dt, 1, 4)) - 1), 'J');
   end;

   // 매년 1월에 교수들은 5가지 항목에 대한 세금이 따로 계산된다. 유념하도록.....
   if ((Copy(apay_dt, 5, 2) = '01') and (tsa_JOBTYPE1_CD = '3')) then
   begin
      i_NTMP1 := 0;
      i_NTMP2 := 0;
      i_NTMP3 := 0;
      i_NTMP4 := 0;
      //임상교수는 9가지항목(기본급여,정근수당,가족,급식) 포함 이고 남지기는 5가지
//      if tsa_JOBTYPE_CD <> '23' then
      if (tsa_JOBTYPE_CD <> '23') and (tsa_JOBTYPE_CD <> '24') and  (tsa_JOBTYPE_CD <> '26')  then
      // 2006-05-23 신정선 샘 요청 촉탁 교수직(D6001 서광석) 직종코드 추가
         i_NTMP1 := tmo_DUTY_ALW + tmo_TRAF_SPRT_M + tmo_PRMT_ALW + tmo_OTHER_PY1
      else
         i_NTMP1 := tmo_PYMT_BON + tmo_ATT_ALW + tmo_FAMLY_ALW + tmo_MEAL_SPRT_M + tmo_DUTY_ALW +
            tmo_TRAF_SPRT_M + tmo_PRMT_ALW + tmo_OTHER_PY1 + tmo_RSRCH_ALW; //+ tmo_NT_TEACH_S;

      i_NTMP_TOTBONG := (i_NTMP1 - //급여총액
         (tmo_BNS +
         tmo_ATT_ALW +
         tmo_SPC_BNS +
         tmo_TVAC_BON +
         tmo_OTH1_ALW + /// 대민지원비 추가람다...2005-10-14 난중에 딴 소리 함 소스 지운다...찐짜로..
         tmo_PTRAIN_MN));

      i_NTMP1 := i_NTMP1 - (tmo_BNS +
         tmo_ATT_ALW +
         tmo_SPC_BNS +
         tmo_TVAC_BON +
         tmo_OTH1_ALW + /// 대민지원비 추가람다...2005-10-14 난중에 딴 소리 함 소스 지운다...찐짜로..
         tmo_PTRAIN_MN); ///비과세
      (*
              i_NTMP_TOTBONG := i_NTMP_TOTBONG - 300000;   ///비과세
      *)
                //*--- 각종 보조비　소득제외 적용 -------------*/
                //*- 직종 13 : 임상교수, 23 : 치과임상교수, 80 : 촉탁의사직 -*/
      if (tsa_JOBTYPE_CD = '13') or
         (tsa_JOBTYPE_CD = '23') or
         (tsa_JOBTYPE_CD = '24') or // 2006-05-23 신정선 샘 요청 촉탁 교수직(D6001 서광석) 직종코드 추가
         (tsa_JOBTYPE_CD = '26') or
         (tsa_JOBTYPE_CD = '80') then
      begin
         i_NTMP2 := tmo_RSRCH_ALW + //*연구보조비    */
         tmo_NT_TEACH_S + //*국고교원보조  */
         tmo_FX_EDU_S + //*정액교육지원비*/
         tmo_TEXT_RSRCH; //*교재연구비    */

         i_NTMP2 := i_NTMP2 + tmo_MEAL_SPRT_M;
         //* (각종보조비 + 급식보조비)가 \300,000원 이상자는 30만원까지 소득제외 */
         if (i_NTMP2 >= 300000) then
         begin
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - 300000;
            i_NTMP1 := i_NTMP1 - 300000;
         end
            //* (각종보조비 + 급식보조비)가 \300,000원 이하는 해당 금액까지 소득제외 */
         else
            i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP2;
      end
      else
      begin
         //*--- 급식보조비　소득제외 적용 --------------*/
         if (tsa_JOBTYPE1_CD = '1') or
            (tsa_JOBTYPE1_CD = '2') or
            (tsa_JOBTYPE1_CD = '3') then
         begin
            //*  20040914 - 급식보조비　\80,000원까지 비과세 처리  */
            if (tmo_MEAL_SPRT_M >= 100000) then
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - 100000
                  //*  급식보조비가 \80,000원 이하는 해당 금액까지  */
            else
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - tmo_MEAL_SPRT_M;
         end;
      end;

      i_NTMP1 := i_NTMP1 * 12;
      //1월 5개항목에 대합 갑근세
      i_NTMP3 := fn_get_gnsogj(i_NTMP1);

      {**************************************************************************
       ------  급여세금부분 계산  -----------------------------------------------
       **************************************************************************}
      i_NTMP4 := (i_NTMP1 - i_NTMP3); //과세표준

   // 2008년도 1월은 이전 세율로 돌기 때문에 또다시 세금 작업 해준다....2008-01-03
   // if (tsa_JOBTYPE1_CD = '3') AND (Copy(PAY_DT,1,4) = '2008') then

   // 2008.01 ~ 2009.01 까지는 세율변경없이 무조건 fn_get_taxrate_3 세율로 간다.....2009-01-07
   if (tsa_JOBTYPE1_CD = '3') then
      tmo_PY_GATAX := fn_get_taxrate_3(i_NTMP4) //월산출세액

//      if tsa_JOBTYPE1_CD <> '3' then
//         tmo_PY_GATAX := fn_get_taxrate(i_NTMP4) //월산출세액

      else
         tmo_PY_GATAX := fn_get_taxrate(i_NTMP4); //월산출세액
      //tmo_PY_GATAX := fn_get_taxrate(i_NTMP4);

      tmo_PY_GATAX := cut_10(tmo_PY_GATAX);
      //* 급여는 바로 절사처리. 상여는 절사처리 안하는 것에 주의!!!! */

      if (tsa_JOBTYPE_CD <> '20') and (tsa_JOBTYPE_CD <> '21') then
      begin
         //*------- 월세액공제 -----------*/
         if (tmo_PY_GATAX > Trunc(500000 / 12)) then
         begin
            tmo_PY_TAX_D := cut_10(Trunc((275000 / 12) + (tmo_PY_GATAX - (500000 / 12)) * 0.3));
            //tmo_PY_TAX_D := Trunc((275000/12) + (tmo_PY_GATAX - (500000/12)) * 0.3)
         end
         else
            tmo_PY_TAX_D := cut_10(Trunc(tmo_PY_GATAX * 0.55));

         tmo_PY_TAX_D := cut_10(tmo_PY_TAX_D + 5);
      end
      else
         tmo_PY_TAX_D := 0;

      //공제한도 (50만)
      if tmo_PY_TAX_D > Trunc(500000 / 12) then
         tmo_PY_TAX_D := cut_10(Trunc(500000 / 12)); //버림으로 20050108 신정선
      //tmo_PY_TAX_D := KRound(Trunc(500000/12));

      //*------- 급여갑근세징수액 ------*/
      //갑근세징수  = 갑근세 -   급여세액공제
      //tmo_EM_DANG_ALW := tmo_PY_GATAX - tmo_PY_TAX_D ;

      tmo_BNS_GATAX_C_1 := 0;
      tmo_BNS_RES_TAX_1 := 0;

      if (is_bonus_mm() = TRUE) then
         get_BNS_TAX_1_Month();
   end;

//2011.02.11연말정산 끝나고  fn_get_emp_prof(),fn_get_emp(),  fn_get_empinsu4470()  바꿀것
//tmo_EMP_INS  := fn_get_emp();
//2011.02.23 2011.01월까지는 고용보험 아래와 같이 적용하고 그후부터 바뀐세법 적용-start
  IF  PAY_DT < '201102' THEN
   BEGIN
     if tsa_JOBTYPE1_CD = '3' then
        tmo_EMP_INS := fn_get_emp_prof_1()
     else if tsa_JOBTYPE1_CD = '1' then
        tmo_EMP_INS := fn_get_emp_1()
     else if tsa_JOBTYPE1_CD = '2' then
        tmo_EMP_INS := fn_get_empinsu4470_1()
     else if tsa_JOBTYPE1_CD = '4' then
        tmo_EMP_INS := fn_get_emp_1();
   END
 ELSE
     BEGIN
     if tsa_JOBTYPE1_CD = '3' then
        tmo_EMP_INS := fn_get_emp_prof()
     else if tsa_JOBTYPE1_CD = '1' then
        tmo_EMP_INS := fn_get_emp()
     else if tsa_JOBTYPE1_CD = '2' then
        tmo_EMP_INS := fn_get_empinsu4470()
     else if tsa_JOBTYPE1_CD = '4' then
        tmo_EMP_INS := fn_get_emp();
   END ;
//2011.02.23 2011.01월까지는 고용보험 아래와 같이 적용하고 그후부터 바뀐세법 적용-end


   if ((tmo_UNFEE_DED = 0) and (Check_UnFree = 1)) then
   begin
      if (Copy(tsa_UNFEE_DEDCD, 1, 1) = 'T') then
         tmo_UNFEE_DED := KRound(Trunc(tmo_PYMT_BON * 0.015))
      else
         tmo_UNFEE_DED := 0;
   end;
end;

{*-------------------------------------------------------------------*
 * 근로소득 공제 금액을 구하는 함수                                  *
 * 1999년 9월 세법개정으로 인해 변경함.                              *
 *-------------------------------------------------------------------*}

function fn_get_gnsogj(amt: Integer): Integer;
var
   i_accept, i_return, itsa_SPSE, nTemp_Value: Integer;
   nTemp1 : String;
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

   if (tsa_JOBTYPE_CD <> '20') and (tsa_JOBTYPE_CD <> '21') then
      //기초,겸직교수는 제외...///20041023
   begin
      //* 기본공제  */

//2010.02.23  2009년까지는 기본공제 및 부양가족이 1,000,000이었다가
//2009.3월부터 1,500,000으로 바뀌었음
///-start
      if copy(PAY_DT,1,6) <= '200902' then
        begin
        nTemp_Value := 1000000;
        i_return := i_return + 1000000; //1,000,000.00
        end
      else
        begin
        nTemp_Value := BASE_GJ;
        i_return := i_return + BASE_GJ; //1,000,000.00
        end;
//2010.02.23  2009년까지는 기본공제 및 부양가족이 1,000,000이었다가
//2009.3월부터 1,500,000으로 바뀌었음 -end



      if (Trim(tsa_SPSE) = '') then
         itsa_SPSE := 0
      else
         itsa_SPSE := StrToInt(tsa_SPSE);

      //* 부양가족 공제         */
      nTemp_Value := 0;
      if (tsa_DTAX_SPRT > 0) then
      begin
         nTemp1 := '';
         nTemp1 := Copy(PAY_DT,1,4);
         //전년도 부양가족 정보를 가져온다.
         if sKey_Value <> '1' then
            tsa_DTAX_SPRT := Familly_Calc_sprt(tsa_ID, nTemp1 + '01%');

//2010.02.23  2009년까지는 기본공제 및 부양가족이 1,000,000이었다가
//2009.3월부터 1,500,000으로 바뀌었음
///-start
      if copy(PAY_DT,1,6) <= '200902' then
        begin
         i_return := i_return + (tsa_DTAX_SPRT * 1000000); //1,000,000.00 ;
         nTemp_Value := (tsa_DTAX_SPRT * 1000000);
        end
      else
        begin
         i_return := i_return + (tsa_DTAX_SPRT * FMLY_GJ); //1,000,000.00 ;
         nTemp_Value := (tsa_DTAX_SPRT * FMLY_GJ);
        end;
//2010.02.23  2009년까지는 기본공제 및 부양가족이 1,000,000이었다가
//2009.3월부터 1,500,000으로 바뀌었음 -end

      end;

      nTemp_Value := 0;
      //* 추가공제（소수공제자）*/
      if (tsa_DTAX_SPRT = 0) then
      begin
         i_return := i_return + (SOSU_GJ * 2);
         nTemp_Value := (SOSU_GJ * 2);
      end
      else if (tsa_DTAX_SPRT = 1) then
      begin
         i_return := i_return + SOSU_GJ;
         nTemp_Value := (SOSU_GJ);
      end;
      nTemp_Value := 0;

      //* 표준 (특별) 공제      */
      if (tsa_DTAX_SPRT + 1) > 2 then
      begin
         i_return := i_return + (SPEC_GJ * 2);
         nTemp_Value := (SPEC_GJ * 2);
      end
      else
      begin
         i_return := i_return + SPEC_GJ;
         nTemp_Value := (SPEC_GJ);
      end;

   end;
   ///국민연금도 포함이 되는갑다... 20040915
   i_return := i_return + (tmo_NPEN_MONY * 12);

   Result := i_return;
end;

function Familly_Calc_sprt(sid, Year: string): Integer;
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
   with wADOQuery do
   begin
      sql.Clear;
      Sql.Add('SELECT DTAX_SPRT FROM GBMOSALT');
      Sql.Add('WHERE 1 = 1 ');
      Sql.Add('  AND ID = ' + QuotedStr(sid) + ' ');
      Sql.Add('  AND PY_DT LIKE ' + QuotedStr(Year) + ' ');
{
      sql.Clear;
      Sql.Add('SELECT DTAX_SPRT FROM GBYRADJMT');
      Sql.Add('WHERE 1 = 1 ');
      Sql.Add('  AND ID = ' + QuotedStr(sid) + ' ');
      Sql.Add('  AND ADJMT_DT LIKE ' + QuotedStr(Year) + ' ');

}
      Open;
      if RecordCount > 0 then
      begin
        i_return := Fields[0].AsInteger;
      end;
   end;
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
   if (tmo_BNS + tmo_SPC_BNS + tmo_PTRAIN_MN + tmo_ATT_ALW + tmo_TVAC_BON + tmo_INCNTIV) > 0 then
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
   i_NTMP1 := 0;
   //상여성 급액의 합계,...
  //2011.02.14 i_NTMP1 := tmo_BNS + tmo_TVAC_BON + tmo_OTH1_ALW + tmo_TVAC_BON + tmo_PTRAIN_MN + tmo_INCNTIV + tmo_ATT_ALW;
  //tmo_TVAC_BON를 왜 두번더하냐고
  i_NTMP1 := tmo_BNS + tmo_TVAC_BON + tmo_OTH1_ALW +  + tmo_PTRAIN_MN + tmo_INCNTIV + tmo_ATT_ALW;

   if StrToInt(temp_BNS_MONTH) <> 0 then
   begin
      if (tsa_JOBTYPE_CD = '24') or  (tsa_JOBTYPE_CD = '26')   then
      begin
          Bns_Month := 1;
      end
      else
      begin
          Bns_Month := StrToInt(temp_BNS_MONTH);
      end;
   end;

   i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / Bns_Month);

   //     i_yp_sang := i_TOTAL_SANG + i_NTMP_TOTBONG;
   i_yp_sang := i_TOTAL_SANG;
   i_yp_sang := ROUND(i_yp_sang * 12); // 년 상여

   //* 근로소득공제액을 구함. */
   i_gn_sang := fn_get_gnsogj(i_yp_sang); //근로소득공제액

   i_gwapyo_sang := (i_yp_sang - i_gn_sang); // 과세표준

{
   if tsa_JOBTYPE1_CD <> '3' then
      tmo_BNS_GATAX := fn_get_taxrate(i_gwapyo_sang) //월산출세액
   else
      tmo_BNS_GATAX := fn_get_taxrate_3(i_gwapyo_sang); //월산출세액
   //tmo_BNS_GATAX := fn_get_taxrate( i_gwapyo_sang );  // 산출세액
}

   // 2008년도 1월은 이전 세율로 돌기 때문에 또다시 세금 작업 해준다....2008-01-03
   // if (tsa_JOBTYPE1_CD = '3') AND (Copy(PAY_DT,1,4) = '2008') then

   // 2008.01 ~ 2009.01 까지는 세율변경없이 무조건 fn_get_taxrate_3 세율로 간다.....2009-01-07
   if (tsa_JOBTYPE1_CD = '3') then
      tmo_BNS_GATAX := fn_get_taxrate_3(i_gwapyo_sang) //월산출세액
   else
      tmo_BNS_GATAX := fn_get_taxrate(i_gwapyo_sang); //월산출세액

   tmo_BNS_GATAX := cut_10((tmo_BNS_GATAX - tmo_PY_GATAX) * Bns_Month);
   //월산출세액 = (산출세액 - 급여산출세액) * 개월수

   //*------- 월세액공제계산 -----------*/
   if (tmo_BNS_GATAX > (500000 / 12)) then //월세액공제
   begin
      tmo_BNS_TAX_D := cut_10(Trunc((275000 / 12) + (tmo_BNS_GATAX - (500000 / 12)) * 0.3))
   end
   else
      tmo_BNS_TAX_D := cut_10(Trunc(tmo_BNS_GATAX * 0.55));

   tmo_BNS_TAX_D := cut_10(tmo_BNS_TAX_D);

   //세액공제 (50만 한도)
   if tmo_BNS_TAX_D > Trunc(500000 / 12) then
      tmo_BNS_TAX_D := Trunc(500000 / 12) - tmo_PY_TAX_D
   else
      tmo_BNS_TAX_D := tmo_BNS_TAX_D - tmo_PY_TAX_D;

   //    if tmo_BNS_TAX_D < 0 then tmo_BNS_TAX_D := 0;

   //*------- 상여갑근세징수액 ------*/
   //상여갑근세징수 = 상여갑근세  - 세액공제
   tmo_BNS_GATAX_C := tmo_BNS_GATAX - (tmo_BNS_TAX_D + tmo_BNS_FUND_MN);

   tmo_BNS_GATAX_C := cut_10(tmo_BNS_GATAX_C + 5);

   //*------- 상여주민세징수액 ------*/
   tmo_BNS_RES_TAX := cut_10(Trunc(tmo_BNS_GATAX_C * 0.1));
   //tmo_BNS_RES_TAX := KRound( Trunc(tmo_BNS_GATAX_C * 0.1 ) );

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
            '   where   ID      = ''' + tsa_ID + '''               ' +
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
            '   where   ID      = ''' + tsa_ID + '''      ';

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
      ((tmo_PY_GATAX_C > 0) or
      (tmo_BNS_GATAX_C > 0)) then
      //*갑근세차액이 현재 남아있고 이번달 급여갑근세나 상여갑근세 징수액이 있다면*/
   begin
      //*먼저 급여갑근세징수액 부분을 뺀다.*/
      i_NTMP1 := (tke_PY_GTAX_GAP - tmo_PY_GATAX_C);

      if (i_NTMP1 < 0) then //* 급여갑근세징수액 부분을 cover하지 못하면 */
      begin
         tke_GAP_9 := 0; //* 갑근세 9월잔액을 급여갑근세차액으로 */
         tmo_PY_GATAX_C := (tmo_PY_GATAX_C - tke_PY_GTAX_GAP);
      end
      else //* 급여갑근세징수액 부분을 빼고도 금액이 남았으면 상여갑근세징수액을 뺀다.*/
      begin
         tmo_PY_GATAX_C := 0; //* 급여갑근세차액이 이번월 급여갑근세를 cover할 수 있으므로 */

         //* 급여갑근세징수액을 빼고난 금액으로 상여갑근세징수액을 뺀다. */
         i_NTMP2 := (i_NTMP1 - tmo_BNS_GATAX_C);

         if (i_NTMP2 < 0) then //* 상여갑근세징수액 부분을 cover하지 못하면 */
         begin
            tke_GAP_9 := 0; //* 갑근세 9월잔액을 급여갑근세차액으로 */

            //* 상여갑근세징수액 - ( 갑근세차액-급여갑근세징수액을 뺀 금액) */
            tmo_BNS_GATAX_C := (tmo_BNS_GATAX_C - i_NTMP1);
         end
         else
         begin
            tke_GAP_9 := i_NTMP2;
            tmo_BNS_GATAX_C := 0; //*상여갑근세징수액까지도 cover할 수 있으므로*/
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
      ((tmo_PY_RES_TAX > 0) or
      (tmo_BNS_RES_TAX > 0)) then
      //*주민세차액이 현재 남아있고 이번달 급여주민세나 상여주민세 징수액이 있다면*/
   begin
      //*먼저 급여주민세징수액 부분을 뺀다.*/
      i_NTMP3 := (tke_PY_JTAX_GAP - tmo_PY_RES_TAX);

      if (i_NTMP3 < 0) then //* 급여주민세징수액 부분을 cover하지 못하면 */
      begin
         tke_RES_9 := 0; //* 주민세 9월잔액을 급여주민세차액으로 */
         tmo_PY_RES_TAX := (tmo_PY_RES_TAX - tke_PY_JTAX_GAP);
      end
      else //* 급여주민세징수액 부분을 빼고도 금액이 남았으면 상여주민세징수액을 뺀다.*/
      begin
         tmo_PY_RES_TAX := 0; //* 급여주민세차액이 이번월 급여주민세를 cover할 수 있으므로 */

         //* 급여주민세징수액을 빼고난 금액으로 상여주민세징수액을 뺀다. */
         i_NTMP4 := (i_NTMP3 - tmo_BNS_RES_TAX);

         if (i_NTMP4 < 0) then //* 상여주민세징수액 부분을 cover하지 못하면 */
         begin
            tke_RES_9 := 0; //* 주민세 9월잔액을 급여주민세차액으로 */

            //* 상여주민세징수액 - ( 주민세차액-급여주민세징수액을 뺀 금액) */
            tmo_BNS_RES_TAX := (tmo_BNS_RES_TAX - i_NTMP3);
         end
         else
         begin
            tke_RES_9 := i_NTMP4;
            tmo_BNS_RES_TAX := 0; //*상여주민세징수액까지도 cover할 수 있으므로*/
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
            '  where  ID = :tsa_ID ;                    ';

         Sql.Add(sSql);
         Parameters.ParamByName('tke_GAP_9').Value := tke_GAP_9;
         Parameters.ParamByName('tke_RES_9').Value := tke_RES_9;
         Parameters.ParamByName('tke_GAP_RMAIN').Value := tke_GAP_RMAIN;
         Parameters.ParamByName('tke_RES_RMAIN').Value := tke_RES_RMAIN;
         Parameters.ParamByName('tsa_ID').Value := tsa_ID;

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

   if (tmo_BNS > 0) then //* 3,6,9,10,12월 일반상여시    */
   begin
      case (StrToInt(PAY_MM)) of
         3, 6, 9, 10, 12:
            begin
               i_div_m := 3;
            end;
      else
         begin
            i_div_m := StrToInt(PAY_MM);
         end;
      end;

      if Bns_Month = 0 then
         i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tmo_BNS + tmo_TVAC_BON) / i_div_m)
      else
         i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tmo_BNS + tmo_TVAC_BON) / Bns_Month)
            //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tmo_BNS / i_div_m );
   end
   else if (tmo_SPC_BNS > 0) then //* 특별상여（7월）          */
   begin
      if Bns_Month = 0 then
         i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tmo_SPC_BNS + tmo_TVAC_BON) / 12)
      else
         i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tmo_SPC_BNS + tmo_TVAC_BON) / Bns_Month);
      //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tmo_SPC_BNS / 7 );
   end;

   //* Warning!!! 전공의는 1999.08 성과급과 체단비를 합쳐서 계산했으므로 SKIP처리함. 1999.09부터는 풀어야 한다. */
   if (tmo_PTRAIN_MN > 0) then {** &&
      strncmp( tsa_JOBTYPE1_CD.arr, "2", 1 ) != 0   ) /p 가계지원비（2,4,5,8,10,11월） *}
   begin
      if tsa_JOBTYPE1_CD <> '2' then
      begin
         case (StrToInt(PAY_MM)) of
            2, 4:
               begin
                  i_div_m := 2;
               end;
            8, 11:
               begin
                  i_div_m := 3;
               end;
            5:
               begin
                  i_div_m := 1;
               end;
         else
            begin
               i_div_m := StrToInt(PAY_MM);
            end;
         end;
      end
      else if tsa_JOBTYPE1_CD = '2' then
      begin
         case (StrToInt(PAY_MM)) of
            2, 4:
               begin
                  i_div_m := 2;
               end;
            8, 10:
               begin
                  i_div_m := 3;
               end;
            5, 11:
               begin
                  i_div_m := 1;
               end;
         else
            begin
               i_div_m := StrToInt(PAY_MM);
            end;
         end;
      end
   end;
   if (tmo_ATT_ALW > 0) then
   begin
      if tsa_JOBTYPE1_CD <> '2' then
      begin
         case (StrToInt(PAY_MM)) of
            2, 4:
               begin
                  i_div_m := 2;
               end;
            8, 11:
               begin
                  i_div_m := 3;
               end;
            5:
               begin
                  i_div_m := 1;
               end;
         else
            begin
               i_div_m := StrToInt(PAY_MM);
            end;
         end;
      end
      else if tsa_JOBTYPE1_CD = '2' then
      begin
         case (StrToInt(PAY_MM)) of
            2, 4:
               begin
                  i_div_m := 2;
               end;
            8, 10:
               begin
                  i_div_m := 3;
               end;
            5, 11:
               begin
                  i_div_m := 1;
               end;
         else
            begin
               i_div_m := StrToInt(PAY_MM);
            end;
         end;
      end;

      if Bns_Month = 0 then
         i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tmo_ATT_ALW) / i_div_m)
      else
         i_TOTAL_SANG := i_TOTAL_SANG + ROUND((tmo_ATT_ALW) / Bns_Month);

      //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tmo_PTRAIN_MN + TVAC_BON) / i_div_m );
   end;

   i_yp_sang := i_TOTAL_SANG + i_NTMP_TOTBONG;
   i_yp_sang := ROUND(i_yp_sang * 12); // 년 상여

   //* 근로소득공제액을 구함. */
   i_gn_sang := fn_get_gnsogj(i_yp_sang); //근로소득공제액

   i_gwapyo_sang := (i_yp_sang - i_gn_sang); // 과세표준

{
   if tsa_JOBTYPE1_CD <> '3' then
      tmo_BNS_GATAX := fn_get_taxrate(i_gwapyo_sang) //월산출세액
   else
      tmo_BNS_GATAX := fn_get_taxrate_3(i_gwapyo_sang); //월산출세액
   //tmo_BNS_GATAX := fn_get_taxrate( i_gwapyo_sang );  // 산출세액
}

   // 2008년도 1월은 이전 세율로 돌기 때문에 또다시 세금 작업 해준다....2008-01-03
   // if (tsa_JOBTYPE1_CD = '3') AND (Copy(PAY_DT,1,4) = '2008') then

   // 2008.01 ~ 2009.01 까지는 세율변경없이 무조건 fn_get_taxrate_3 세율로 간다.....2009-01-07
   if (tsa_JOBTYPE1_CD = '3') then
      tmo_BNS_GATAX := fn_get_taxrate_3(i_gwapyo_sang) //월산출세액
   else
      tmo_BNS_GATAX := fn_get_taxrate(i_gwapyo_sang); //월산출세액

   if Bns_Month = 0 then
      tmo_BNS_GATAX := cut_10((tmo_BNS_GATAX - tmo_PY_GATAX) * i_div_m)
         //월산출세액 = (산출세액 - 급여산출세액) * 개월수
   else
      tmo_BNS_GATAX := cut_10((tmo_BNS_GATAX - tmo_PY_GATAX) * Bns_Month);
   //월산출세액 = (산출세액 - 급여산출세액) * 개월수

   //*------- 월세액공제계산 -----------*/
   if (tmo_BNS_GATAX > (500000 / 12)) then //월세액공제
   begin
      tmo_BNS_TAX_D := cut_10(Trunc((275000 / 12) + (tmo_BNS_GATAX - (500000 / 12)) * 0.3))
   end
   else
      tmo_BNS_TAX_D := cut_10(Trunc(tmo_BNS_GATAX * 0.55));

   tmo_BNS_TAX_D := cut_10(tmo_BNS_TAX_D);

   //세액공제 (50만 한도)
   if tmo_BNS_TAX_D > Trunc(500000 / 12) then
      tmo_BNS_TAX_D := Trunc(500000 / 12) - tmo_PY_TAX_D
   else
      tmo_BNS_TAX_D := tmo_BNS_TAX_D - tmo_PY_TAX_D;

   //    if tmo_BNS_TAX_D < 0 then tmo_BNS_TAX_D := 0;

   //*------- 상여갑근세징수액 ------*/
   //상여갑근세징수 = 상여갑근세  - 세액공제
   tmo_BNS_GATAX_C_1 := tmo_BNS_GATAX - (tmo_BNS_TAX_D + tmo_BNS_FUND_MN);

   tmo_BNS_GATAX_C_1 := cut_10(tmo_BNS_GATAX_C_1 + 5);

   //*------- 상여주민세징수액 ------*/
   tmo_BNS_RES_TAX_1 := cut_10(Trunc(tmo_BNS_GATAX_C_1 * 0.1));
   //tmo_BNS_RES_TAX := KRound( Trunc(tmo_BNS_GATAX_C * 0.1 ) );

end;

//2012.09.24 간이소득세액 적용  -start
procedure fn_calc_tax_201209();
var
 cQuery,rQuery: TADOQuery;
 i_yp, i_gn, i_gwapyo, i_gigum, i_bulamt: Integer;
 PRO_PREJ_NOW_P_SUM  ,PRO_PREJ_NOW_P_SUM1 ,PRO_PREJ_NOW_P_SUM6,
 PRO_PASTJ_NOW_P_SUM ,PRO_PASTJ_NOW_P_SUM1,PRO_PASTJ_NOW_P_SUM6 ,i_GANSO_SUM,i_GANSO_CHOSUM : longint;
 i_GANSO_IN  : Integer  ;
 FDte, TDte: string;
begin
   i_yp     := 0;
   i_gn     := 0;
   i_gwapyo := 0;
   i_gigum  := 0;
   i_bulamt := 0;

   i_NTMP_TOTBONG := 0;
   i_NTMP1 := 0;
   i_NTMP2 := 0;

   PRO_PREJ_NOW_P_SUM   := 0;
   PRO_PREJ_NOW_P_SUM1  := 0;
   PRO_PREJ_NOW_P_SUM6  := 0;
   PRO_PASTJ_NOW_P_SUM  := 0;
   PRO_PASTJ_NOW_P_SUM1 := 0;
   PRO_PASTJ_NOW_P_SUM6 := 0;

   if tsa_BUYA = 0 then
   begin
     tsa_BUYA :=1;
   end;

   //* 상여항목          BNS(/*상여금*/)         , ATT_ALW(/*정근수당*/)      ,SPC_BNS(/*특별상여금*/),
   //*                   TVAC_BON(/*명절휴가비*/),OTH1_ALW(/*대민업무지원비*/),PTRAIN_MN(가계지원비)를 포함하게 되어있음

      FDte := '';
      FDte := Copy(  tsa_ADJMT_DT , 1, 4) + '01%';
      TDte := '';
      TDte := IntToStr(StrToInt(Copy(  tsa_ADJMT_DT , 1, 4)) + 1) + '01%';


      cQuery := TADOQuery.Create(Application);
      cQuery.Connection := GBDMS.ADOConnection1;
      cQuery.LockType := ltBatchOptimistic;

     WITH cQuery DO
      BEGIN
           //21 :기초교수 , 23: 임상교수 , 20: 겸직교수, 24 :촉탁교수 ,  26: 촉탁전문의
         if (tsa_JOBTYPE_CD = '21') or (tsa_JOBTYPE_CD = '23') or (tsa_JOBTYPE_CD = '20') or (tsa_JOBTYPE_CD = '24') or (tsa_JOBTYPE_CD = '26')then
          begin
            Sql.Clear;
            Sql.BeginUpdate;
            //8개항목이외의 급여 항목...2006년도 연말정산 6개의 항목에 토요진료수당 추가  2012년 교수진료수당 추가   RROF_ALW
            //*1월에 제외해야하는 항목은 NT_TEACH_S(/국고연구보조금*/), PROF_RSRCH(/*선택연구수당*/),PRTRT_ALW (/*선택진료수당*/),
            //*                          TRT_ALW   (/*진료수당*/),      PROF_DENBN(/*교수성과급*/) , OTH_DR    (/*차액보전금*/),
            //*                          UNFEE_MN  (/*토요진료수당*/,  RROF_ALW (/*교수진료수당*/) 을 포함한다.
            SQL.Add(' SELECT SUM(PY_T_SUM) PY_T_SUM, ');
            SQL.Add('        SUM(NT_TEACH_S  + PROF_RSRCH  + PRTRT_ALW + TRT_ALW + PROF_DENBN  + OTH_DR + ISNULL(UNFEE_MN,0)+ ISNULL(RROF_ALW,0)) PYTSUM, ');
            if (tsa_JOBTYPE_CD = '23') then
               Sql.add('  SUM(BNS + SPC_BNS + ATT_ALW + INCNTIV + PTRAIN_MN + TVAC_BON + OTH1_ALW) BNS, ')
            else
               Sql.add('  SUM(BNS + SPC_BNS + PTRAIN_MN + TVAC_BON + OTH1_ALW) BNS, ');
{//2012.10.08 세금 차액2012.09 따른 막음-start
            SQL.Add('        SUM(CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END) TAX, ');
            SQL.Add('        SUM(CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END) REX,  ');
//2012.10.08 세금 차액2012.09 따른 막음-end}
//2012.10.08-start
            SQL.Add('        SUM(PY_GATAX_C + BNS_GATAX_C) TAX, ');
            SQL.Add('        SUM(PY_RES_TAX + BNS_RES_TAX) REX,  ');
//2012.10.08-end
            Sql.add('     SUM(EMP_INS) EMP_INS,SUM(CAREINS_MN) CAREINS_MN,SUM(NPEN_MONY) NPEN_MONY FROM GBMOSALT');
            SQL.Add(' WHERE ID = ' + QuotedStr(tsa_ID) + '   ');
            SQL.Add('   AND PY_DT LIKE ' + QuotedStr(FDte) + '   ');
            Sql.EndUpdate;
            Open;

              //*2012.09.24  -start 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년
               //1.이전년도1월총급여
                 PRO_PREJ_NOW_P_SUM  :=Fields[0].AsInteger ;
               //2.이전년도1월 6항목제외급여
                 PRO_PREJ_NOW_P_SUM1  :=  Fields[0].AsInteger - Fields[1].AsInteger ;
               //3.이전년도1월 6항목 급여
                  PRO_PREJ_NOW_P_SUM6 := Fields[1].AsInteger ;
              //*2012.09.24  -end 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년
          end;
         i_NTMP1 := 0;
         i_NTMP2 := 0;
         i_NTMP3 := 0;                            //갑근
         i_NTMP4 := 0;                            //주민

         Sql.Clear;
         Sql.BeginUpdate;
            //8개항목이외의 급여 항목...2006년도 연말정산 6개의 항목에 토요진료수당 추가  2012년 교수진료수당 추가   RROF_ALW
            //*1월에 제외해야하는 항목은 NT_TEACH_S(/국고연구보조금*/), PROF_RSRCH(/*선택연구수당*/),PRTRT_ALW (/*선택진료수당*/),
            //*                          TRT_ALW   (/*진료수당*/),      PROF_DENBN(/*교수성과급*/) , OTH_DR    (/*차액보전금*/),
            //*                          UNFEE_MN  (/*토요진료수당*/,  RROF_ALW (/*교수진료수당*/) 을 포함한다.
         SQL.Add(' SELECT SUM(PY_T_SUM) PY_T_SUM,  ');
         SQL.Add('        SUM(NT_TEACH_S  + PROF_RSRCH  + PRTRT_ALW + TRT_ALW  + PROF_DENBN  + OTH_DR + ISNULL(UNFEE_MN,0)+ ISNULL(RROF_ALW,0)) PYTSUM,  ');
{//2012.10.08 세금 차액2012.09 따른 막음-start
         SQL.Add('        SUM(CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END) TAX, ');
         SQL.Add('        SUM(CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END) REX  FROM GBMOSALT');
//2012.10.08 세금 차액2012.09 따른 막음-end}
//2012.10.08-start
         SQL.Add('        SUM(PY_GATAX_C + BNS_GATAX_C) TAX, ');
         SQL.Add('        SUM(PY_RES_TAX + BNS_RES_TAX) REX  FROM GBMOSALT');
//2012.10.08-end
         SQL.Add(' WHERE ID = ' + QuotedStr(tsa_ID) + '   ');
         SQL.Add('   AND PY_DT LIKE ' + QuotedStr(TDte) + '   ');
         Sql.EndUpdate;
         Open;

        //*2012.09.24  -start 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년
           //1..다음년도1월총급여
             PRO_PASTJ_NOW_P_SUM  :=Fields[0].AsInteger ;
           //2.다음년도1월 6항목제외급여
             PRO_PASTJ_NOW_P_SUM1  :=  Fields[0].AsInteger - Fields[1].AsInteger ;
           //3.다음년도1월 6항목 급여
              PRO_PASTJ_NOW_P_SUM6 := Fields[1].AsInteger ;
        //*2012.09.24  -end 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년

     END;

//*****************************************************************************//
//2012.09.14 간이세액 테이블(GBTAXGASE)에서 해당 소득세를 갖고오는 로직 -start
  //1.월급여액
     if sKey_Value  = '2' then
       i_GANSO_SUM :=   PRO_PREJ_NOW_P_SUM1// 6개항목을 제외한 금액 PRO_PREJ_NOW_P_SUM6
     else if sKey_Value  = '1' then
       i_GANSO_SUM :=   PRO_PASTJ_NOW_P_SUM1 ;// 6개항목을 제외한 금액 PRO_PASTJ_NOW_P_SUM6 ;


     //2.월급여액이 천만원 넘는경우 차액 산출
      if i_GANSO_SUM > 10000000 then
       begin
       i_GANSO_CHOSUM := 10000000 ;
       end
      else
       begin
       i_GANSO_CHOSUM := i_GANSO_SUM ;
       end ;

     //3.공제대상 인원수 산출
     if (tsa_DAJA >= 2 ) then //*다자녀 공제 (20세미만 자녀가 2명 이상이면) */
      begin
                    //전체공제인원수 + (다자녀공제인원수-1)
      i_GANSO_IN := tsa_BUYA +( tsa_DAJA-1) ;
      end
     else
      begin
      i_GANSO_IN := tsa_BUYA  ;
      end ;

     //4.간이세액표에 의한 세액 계산
     // 4-1: 공제대상인원이 1명에서 11명까지는 GBTAXGASE에 있는 값을 사용하고
     // 4-2:  11명 이상인경우 = 공제대상 11명 세액 -((공제대상 10명 세액 - 공제대상 11명 세액) X (11명초과하는 가족수) )
        rQuery :=  TADOQuery.Create(Application);
        rQuery.Connection := GBDMS.ADOConnection1;
        With rQuery Do Begin
            Close;
            SQL.Clear;
            SQl.Add(' SELECT CASE WHEN   ' + IntToStr(i_GANSO_IN) + ' = 1 THEN    FM1        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 2 THEN    FM2        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 3 THEN    FM3        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 4 THEN    FM4        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 5 THEN    FM5        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 6 THEN    FM6        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 7 THEN    FM7        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 8 THEN    FM8        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' = 9 THEN    FM9        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' =10 THEN   FM10        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + ' =11 THEN   FM11        ');
            SQl.Add('             WHEN   ' + IntToStr(i_GANSO_IN) + '>=12 THEN               ');
            SQl.Add('     ( FM11 -((FM10 -FM11) * ((' + IntToStr(i_GANSO_IN) + ' -11) ))) END');
            SQl.Add('  FROM GBTAXGASE                                                        ');
//            SQl.Add(' WHERE  FROMDATE <='''+ PAY_DT+'''                                      ');
            Sql.Add('  WHERE  YR_FMONY <= ' + IntToStr(i_GANSO_CHOSUM) + '                    ');
            Sql.Add('   AND  YR_TMONY >  ' + IntToStr(i_GANSO_CHOSUM) + '                    ');
            OPEN ;
             If rQuery.RecordCount > 0 Then
              Begin
              tmo_PY_GATAX_C     :=Fields[0].AsInteger;
              tmo_BNS_GATAX_C    := 0 ;
              tmo_BNS_RES_TAX    := 0 ;
              End
             Else
              begin
              tmo_PY_GATAX_C  := 0;
              tmo_BNS_GATAX_C := 0;
              tmo_PY_RES_TAX  := 0;
              tmo_BNS_RES_TAX := 0;
              end
          End;
        rQuery.Destroy;

   //5.  천만원(10,000,000) 초과 한 경우
   //5-1. 천만원초과 이천팔백만원 이하  (10,000,000 초과  28,000,000이하)
   //     (10,000,000원인 경우의 해당 세액) + (10,000,000원을 초과하는 금액 중 95%를 곱한 금액의 35% 상당액)
   //5-2. 이천팔백만원 초과  (28,000,000초과)
   //     (10,000,000원인 경우의 해당세액) + (5,985,000원)+ (28,000,000원을 초과하는 금액 중 95%를 곱한 금액의 38% 상당액)

         //5-1.
      if  (i_GANSO_SUM > 10000000) and (i_GANSO_SUM <= 28000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.95) * 0.35)  ;
       end
      else if  (i_GANSO_SUM > 28000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 5985000+ Trunc(((i_GANSO_SUM -28000000) * 0.95) * 0.38) ;
       end
      else
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C ;
       end;

   //6.주민세를 구한다. 소득세의 10%
       tmo_PY_RES_TAX     := cut_10(Trunc(tmo_PY_GATAX_C * 0.1));
   //7.소득세를 원단위 절사해준다.
       tmo_PY_GATAX_C      := cut_10(tmo_PY_GATAX_C);

//2012.09.14 간이세액 테이블(GBTAXGASE)에서 해당 소득세를 갖고오는 로직 -end
//*****************************************************************************//




//2011.02.23 2011.01월까지는 고용보험 아래와 같이 적용하고 그후부터 바뀐세법 적용-start
  IF  PAY_DT < '201102' THEN
   BEGIN
     if tsa_JOBTYPE1_CD = '3' then
        tmo_EMP_INS := fn_get_emp_prof_1()
     else if tsa_JOBTYPE1_CD = '1' then
        tmo_EMP_INS := fn_get_emp_1()
     else if tsa_JOBTYPE1_CD = '2' then
        tmo_EMP_INS := fn_get_empinsu4470_1()
     else if tsa_JOBTYPE1_CD = '4' then
        tmo_EMP_INS := fn_get_emp_1();
   END
 ELSE
     BEGIN
     if tsa_JOBTYPE1_CD = '3' then
        tmo_EMP_INS := fn_get_emp_prof()
     else if tsa_JOBTYPE1_CD = '1' then
        tmo_EMP_INS := fn_get_emp()
     else if tsa_JOBTYPE1_CD = '2' then
        tmo_EMP_INS := fn_get_empinsu4470()
     else if tsa_JOBTYPE1_CD = '4' then
        tmo_EMP_INS := fn_get_emp();
   END ;
//2011.02.23 2011.01월까지는 고용보험 아래와 같이 적용하고 그후부터 바뀐세법 적용-end


   if ((tmo_UNFEE_DED = 0) and (Check_UnFree = 1)) then
   begin
      if (Copy(tsa_UNFEE_DEDCD, 1, 1) = 'T') then
         tmo_UNFEE_DED := KRound(Trunc(tmo_PYMT_BON * 0.015))
      else
         tmo_UNFEE_DED := 0;
   end;
end;
//2012.09.24 간이소득세액 적용  -end


end.
{*============================================================================*/
/*-------      세  금  계  산  프  로  그  램    E  N  D  !          ---------*/
/*============================================================================*}

