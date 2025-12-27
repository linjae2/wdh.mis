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

unit gbx_p_ja_01;

interface
uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj, ADODB,
    DBClient, DBCtrls, Mask, Clipbrd, Variants, GBDMT;

var
  tmo_BNS_GATAX_C_1: LongInt;
  tmo_BNS_RES_TAX_1: LongInt;
  Check_UnFree: Integer; //노조공제여부...
  MsgListBox: TListBox;
  tmp_p_GTAX, tmp_p_JTAX, tmp_t_PSUM: LongInt;

function GNRO_MAX:  LongInt; //*  근로소득      공제한도액  */
function GNRO_BASE: LongInt; //*  근로소득      공제기준액  */
function BASE_GJ:   LongInt; //*  기초          공제액      */
function WIFE_GJ:   LongInt; //*  배우자        공제액      */
function FMLY_GJ:   LongInt; //*  부양가족      공제액      */
function SOSU_GJ:   LongInt; //*  소수공제자 추가 공제액    */
function SPEC_GJ:   LongInt; //*  표준(특별)    공제액      */

function gbx_calc01_proc_ja(var oerrmsg      : string;
                                ipay_dt      : string;
                                ipay_cd      : string;
                                ijobtype1_cd : string;
                                ioption_cls  : string;
                                ROW_CNT      : Variant;
                                ITEM_LIST    : Variant;
                                iid_wk       : string;
                                ikita2       : string;
                                iBns_Moneh   : string;
                                iid_unfee    : string;
                                iCon_Trt_Alw : LongInt;
                                mListBox     : TListBox): Integer;

function calc_month_tax_ja(): LongInt;
function fn_get_taxrate_ja(amt: Integer): Integer;    // 갑근세 산출액
function fn_get_taxrate_3(amt: Integer): Integer;
function fn_get_gnsogj_ja(amt: Integer): Integer;  // 근로소득 공제액
function fn_get_taxid_ja(): Integer;
function fn_update_tax(): Integer;
function is_bonus_mm(): Integer;
function update_tax_gbmosalt(): Integer;
function fn_paid_sal(ID, PPY_YM: String): Integer;

procedure fn_calc_tax_ja();
procedure get_BNS_TAX();

function fn_get_bns_tax(): Integer;
function get_Sal_Cnt():    Integer;

function fn_calc_tax_201309(): Integer;


implementation

uses comfunc, pay, mUtils, UTEval,
    GBSALBCT, //* 급여기본정보 테이블 */
    GBPYNMMT, //* 급여항목금액 테이블 */
    GBCARECT, //* 의료보험금액 테이블 */
    GBTAXRAT, //* 급여세율 테이블     */
    GBMOSALT, //* 월별 급여 테이블    */
    GBKTEMPT  //* 세금차액 테이블     */
, DebugPrint, uLoggerConst, uLogger;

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
     기존에 지급된 급여가 있나????
 *----------------------------------------------------------------------------*}
function Is_paid_sal(): Integer;
var
  wADOQuery: TADOQuery;
  sSql: string;
begin
   Result := False;

   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      try
         Sql.Clear;
         sSql := 'SELECT /*+ rule */                                       ' +
                 '       COUNT(*) CNT                                      ' +
                 '  FROM GBMOSALT                                          ' +
                 ' WHERE SUBSTRING(PY_DT,1,6) LIKE SUBSTRING(:PAY_DT,1,6)  ' +
                 '   and HOSPI_CLS   = ''1''                               ' +
                 '   and JOBTYPE1_CD = :JOBTYPE1_CD                        ' +
                 '   and ID          = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )';

         Sql.Add(sSql);
         Parameters.ParamByName('PAY_DT').Value  := PAY_DT;
         Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
         Parameters.ParamByName('ID_CALC').Value := ID_CALC;

         Open;

         if FieldByName('CNT').AsInteger > 1 then
            Result := True;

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

end;

{*----------------------------------------------------------------------------*
     MAIN  MODULE - 세금 계산
 *----------------------------------------------------------------------------*}

function gbx_calc01_proc_ja(var oerrmsg: string;
                            ipay_dt: string;
                            ipay_cd: string;
                            ijobtype1_cd: string;
                            ioption_cls: string;
                            ROW_CNT: Variant;
                            ITEM_LIST: Variant;
                            iid_wk: string;
                            ikita2: string;
                            iBns_Moneh: string;
                            iid_unfee: string;
                            iCon_Trt_Alw: LongInt;
                            mListBox: TListBox): Integer;
var
   i, count: Integer;
   wADOQuery: TADOQuery;
   wRc: Integer;
   fail_sum: Integer;
begin
     Result   := 0;
     fail_sum := 0;

     apay_dt      := '';
     apay_cd      := '';
     ajobtype1_cd := '';
     aoption_cls  := '';
     aid_calc := '';
     aid_wk   := '';
     akita2   := '';
     temp_BNS_MONTH := '';
     g_Con_trt_alw := 0;
     g_Con_trt_alw := iCon_Trt_Alw;

     apay_dt := ipay_dt;
     apay_cd := ipay_cd;
     ajobtype1_cd := ijobtype1_cd;
     aoption_cls := ioption_cls;
     aid_wk := iid_wk;
     akita2 := ikita2;
     Check_UnFree := StrToInt(iid_unfee);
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
     if (get_last_pay_working_day() = FAILURE) then begin
        Result := 99;
        oerrmsg := '급여작업/기준일, 근태기준일 구하기 오류입니다.';
        Exit;
     end;


     count := StrToInt(ROW_CNT);

     //**일부 세금계산**/
     if (count > 0) then begin
          //* 개인번호 갯수 만큼 루프를 돌린다 */
          for i := 0 to count - 1 do begin
              ID_CALC := '';                   //*    개인번호 clear      */
              aid_calc := '';
              ID_CALC := Copy(ITEM_LIST[i], 1, 7); //작업할 개인번호*/

              {******************************************************************
              *  세금계산 MAIN 모듈                                             *
              *******************************************************************}
              fail_sum := calc_month_tax_ja();
          end;
     end

     //**전체 세금계산**/
     else begin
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
                 '  FROM GBMOSALT                                          ' +
                 ' WHERE PY_DT       = :PAY_DT                             ' +
                 '   and PY_CD       = :PAY_CD                             ' +
                 '   and HOSPI_CLS   = ''1''                               ' +
                 //'   and JOBTYPE1_CD = :JOBTYPE1_CD                        ' +
                 '   and ID          = ISNULL( LTRIM(RTRIM(:ID_CALC)), ID )';

         Sql.Add(sSql);
         Parameters.ParamByName('PAY_DT').Value := PAY_DT;
         Parameters.ParamByName('PAY_CD').Value := PAY_CD;
         //Parameters.ParamByName('JOBTYPE1_CD').Value := JOBTYPE1_CD;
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


function fn_paid_sal(ID, PPY_YM: String): Integer;
var
  tmADOQuery: TADOQuery;
begin
   tmADOQuery := TADOQuery.Create(Application);
   tmADOQuery.Connection := GBDMS.ADOConnection1;

   tmp_p_GTAX := 0;
   tmp_p_JTAX := 0;
   tmp_t_PSUM := 0;

   with tmADOQuery do
   begin
      try
          Sql.Clear;
          Sql.BeginUpdate;
       {*-----------------------------------------------------------------------
           월별급여 TABLE을 읽는다.
       -------------------------------------------------------------------------*}
          Sql.ADD('select  /*+ rule */                                     ');
          Sql.ADD('       A.ID                                          ,  '); //*개인번호             */
          Sql.ADD('       SUM(  B.BNS          ) as BNS                 ,  '); //*상여금               */
          Sql.ADD('       SUM(  B.SPC_BNS      ) as SPC_BNS             ,  '); //*특별상여금           */
          Sql.ADD('       SUM(  B.INCNTIV      ) as INCNTIV             ,  '); //*성과급               */
          Sql.ADD('       SUM(  B.PY_GATAX     ) as PY_GATAX            ,  '); //*급여갑근세           */
          Sql.ADD('       SUM(  B.PY_TAX_D     ) as PY_TAX_D            ,  '); //*급여세액공제         */
          Sql.ADD('       SUM(  B.PY_FUND_MN   ) as PY_FUND_MN          ,  '); //*급여기금출연금       */
          Sql.ADD('       SUM(  B.PY_GATAX_C   ) as PY_GATAX_C          ,  '); //*갑근세징수액         */
          Sql.ADD('       SUM(  B.PY_RES_TAX   ) as PY_RES_TAX          ,  '); //*급여주민세           */
          Sql.ADD('       SUM(  B.BNS_GATAX    ) as BNS_GATAX           ,  '); //*상여갑근세           */
          Sql.ADD('       SUM(  B.BNS_TAX_D    ) as BNS_TAX_D           ,  '); //*상여세액공제         */
          Sql.ADD('       SUM(  B.BNS_FUND_MN  ) as BNS_FUND_MN         ,  '); //*상여기금출연         */
          Sql.ADD('       SUM(  B.BNS_GATAX_C  ) as BNS_GATAX_C         ,  '); //*상여갑근세징수       */
          Sql.ADD('       SUM(  B.BNS_RES_TAX  ) as BNS_RES_TAX         ,  '); //*상여주민세           */
          Sql.ADD('       SUM(  B.EXEMPT       ) as EXEMPT              ,  '); //*비과세               */
          Sql.ADD('       SUM(  B.PY_T_SUM     ) as PY_T_SUM            ,  '); //*급여총액             */
          Sql.ADD('       SUM(  B.TVAC_BON     ) as TVAC_BON            ,  '); //*명절휴가비           */
          Sql.ADD('       SUM(  B.STVAC_BON    ) as STVAC_BON              '); //*여름휴가비           */
          Sql.ADD(' from  GBSALBCT A, GBMOSALT B                           ');
          Sql.ADD('where  B.PY_DT    = ''' + Copy(Trim(PPY_YM),1,6) + '''        ');
          Sql.ADD('  and  SUBSTRING(RTRIM(B.PY_DT),7,2) <  ''' + Copy(Trim(PPY_YM),7,2) + '''        ');
          Sql.ADD('  and  B.HOSPI_CLS   = ''1''                            ');
          Sql.ADD('  and  B.JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''          ');
          Sql.ADD('  and  B.ID          = ''' + ID + '''                   ');
       //* 마감처리되지 않은 DATA들만 계산 */
          Sql.ADD('  and  A.ID = B.ID                        ');
          Sql.ADD('group by A.ID, A.JOBTYPE_CD, A.JOBTYPE1_CD ,B.SPSE, B.SPRT ,A.DTAX_SPRT, A.UNFEE_DEDCD');
       //SQLWriter(wADOQuery);
          Sql.EndUpdate;
          Open;
      except
          on E: Exception do
          begin
              tmADOQuery.Destroy;
              ShowMessage('cursor taxmas error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;



      tmp_t_PSUM := FieldByName('PY_T_SUM').AsInteger -
                    ( FieldByName('TVAC_BON').AsInteger  +     // 명절휴가비
                      FieldByName('STVAC_BON').AsInteger +     // 여름휴가비
                      FieldByName('EXEMPT').AsInteger);        // 비과세

      tmp_p_GTAX := FieldByName('PY_GATAX_C').AsInteger;
      tmp_p_JTAX := FieldByName('PY_RES_TAX').AsInteger;

   end;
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

     //*  세금계산 대상자가 없다면  */
     if (i_sum = 0) then begin
        Result := FAILURE;
        Exit;
     end;

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;

     with wADOQuery do begin
          try
             Sql.Clear;
             Sql.BeginUpdate;
             {*-----------------------------------------------------------------------
             월별급여 TABLE을 읽는다.
             -------------------------------------------------------------------------*}
             Sql.ADD('select  /*+ rule */                                     ');
             Sql.ADD('       A.ID                                          ,  '); //*개인번호             */
             Sql.ADD('       A.JOBTYPE_CD                                  ,  '); //*직종코드             */
             Sql.ADD('       A.JOBTYPE1_CD                                 ,  '); //*대분직종-파트        */
             Sql.ADD('       B.SPSE                                        ,  '); //*배우자               */
             Sql.ADD('       A.SPRT                                        ,  '); //*부양가족세금계산용(2013.09부터 사용)           */
             Sql.ADD('       A.ROLD_SPRT                                   ,  '); //*다자녀세금계산용(2013.09부터 사용)             */
             Sql.ADD('       A.DTAX_SPRT                                   ,  '); //*세공제 부양가족      */
             Sql.ADD('       A.UNFEE_DEDCD                                 ,  ');
             Sql.ADD('       SUM(  B.PYMT_HUND    ) as PYMT_HUND           ,  '); //*본봉100%             */
             Sql.ADD('       SUM(  B.PYMT_BON     ) as PYMT_BON            ,  '); //*본봉                 */
             Sql.ADD('       SUM(  B.DUTY_ALW     ) as DUTY_ALW            ,  '); //*직책수당             */
             Sql.ADD('       SUM(  B.JOB_ALW      ) as JOB_ALW             ,  '); //*직무수당             */
             Sql.ADD('       SUM(  B.TRT_ALW      ) as TRT_ALW             ,  '); //*진료수당             */
             Sql.ADD('       SUM(  B.PRTRT_ALW    ) as PRTRT_ALW           ,  '); //*지정진료수당         */
             Sql.ADD('       SUM(  B.TECH_ALW     ) as TECH_ALW            ,  '); //*기술수당             */
             Sql.ADD('       SUM(  B.JD_ALW       ) as JD_ALW              ,  '); //*기술수당             */
             Sql.ADD('       SUM(  B.MNTR_ALW     ) as MNTR_ALW            ,  '); //*출납수당             */
             Sql.ADD('       SUM(  B.SPEC_ALW     ) as SPEC_ALW            ,  '); //*별정수당             */
             Sql.ADD('       SUM(  B.AUDT_ALW     ) as AUDT_ALW            ,  '); //*감사수당             */
             Sql.ADD('       SUM(  B.SEC_ALW      ) as SEC_ALW             ,  '); //*비서수당             */
             Sql.ADD('       SUM(  B.LDR_ALW      ) as LDR_ALW             ,  '); //*반장수당             */
             Sql.ADD('       SUM(  B.FXMN_ALW     ) as FXMN_ALW            ,  '); //*정액수당             */
             Sql.ADD('       SUM(  B.LTERM_ALW    ) as LTERM_ALW           ,  '); //*장기근속수당         */
             Sql.ADD('       SUM(  B.LVSPRT_ALW   ) as LVSPRT_ALW          ,  '); //*가계보조수당         */
             Sql.ADD('       SUM(  B.MEAL_SPRT_M  ) as MEAL_SPRT_M         ,  '); //*급식보조비           */
             Sql.ADD('       SUM(  B.TRAF_SPRT_M  ) as TRAF_SPRT_M         ,  '); //*교통보조비           */
             Sql.ADD('       SUM(  B.FAMLY_ALW    ) as FAMLY_ALW           ,  '); //*가족수당             */
             Sql.ADD('       SUM(  B.DNGR_ALW     ) as DNGR_ALW            ,  '); //*위험수당             */
             Sql.ADD('       SUM(  B.DWOO_ALW     ) as DWOO_ALW            ,  '); //*대우수당             */
             Sql.ADD('       SUM(  B.OTH1_ALW     ) as OTH1_ALW            ,  '); //*기타수당1            */
             Sql.ADD('       SUM(  B.OTH2_ALW     ) as OTH2_ALW            ,  '); //*기타수당2            */
             Sql.ADD('       SUM(  B.OTH3_ALW     ) as OTH3_ALW            ,  '); //*기타수당3            */
             Sql.ADD('       SUM(  B.OTH4_ALW     ) as OTH4_ALW            ,  '); //*기타수당4            */
             Sql.ADD('       SUM(  B.OTH5_ALW     ) as OTH5_ALW            ,  '); //*기타수당5            */
             Sql.ADD('       SUM(  B.BNS_ALW      ) as BNS_ALW             ,  '); //*기타수당5            */          
             Sql.ADD('       SUM(  B.SDAY_ALW     ) as SDAY_ALW            ,  '); //*장애인의날행사지원수당*/
             Sql.ADD('       SUM(  B.OTHER_PY1    ) as OTHER_PY1           ,  '); //*기타지급1            */
             Sql.ADD('       SUM(  B.OTHER_PY2    ) as OTHER_PY2           ,  '); //*기타지급2            */
             Sql.ADD('       SUM(  B.TEEN_FEE     ) as TEEN_FEE            ,  '); //*중고학자금           */
             Sql.ADD('       SUM(  B.UNIV_SPRT    ) as UNIV_SPRT           ,  '); //*대학학비보조         */
             Sql.ADD('       SUM(  B.PRMT_ALW     ) as PRMT_ALW            ,  '); //*업무보조비           */
             Sql.ADD('       SUM(  B.HOLI_ALW     ) as HOLI_ALW            ,  '); //*휴일근무수당         */
             Sql.ADD('       SUM(  B.OT_ALW       ) as OT_ALW              ,  '); //*시간외수당           */
             Sql.ADD('       SUM(  B.NGT_ALW      ) as NGT_ALW             ,  '); //*야간근무수당         */
             Sql.ADD('       SUM(  B.NNGT_ALW     ) as NNGT_ALW            ,  '); //*통상야근수당         */
             Sql.ADD('       SUM(  B.PTM_PTMPY    ) as PTM_PTMPY           ,  '); //*시간제시간급         */
             Sql.ADD('       SUM(  B.PTM_OTPY     ) as PTM_OTPY            ,  '); //*시간제ＯＴ수당       */
             Sql.ADD('       SUM(  B.BNS          ) as BNS                 ,  '); //*상여금               */
             Sql.ADD('       SUM(  B.SPC_BNS      ) as SPC_BNS             ,  '); //*특별상여금           */
             Sql.ADD('       SUM(  B.PTRAIN_MN    ) as PTRAIN_MN           ,  '); //*체력단련비           */
             Sql.ADD('       SUM(  B.ATT_ALW      ) as ATT_ALW             ,  '); //*정근수당             */
             Sql.ADD('       SUM(  B.INCNTIV      ) as INCNTIV             ,  '); //*성과급               */
             Sql.ADD('       SUM(  B.NOREST_ALW   ) as NOREST_ALW          ,  '); //*연월차수당           */
             Sql.ADD('       SUM(  B.PY_GATAX     ) as PY_GATAX            ,  '); //*급여갑근세           */
             Sql.ADD('       SUM(  B.PY_TAX_D     ) as PY_TAX_D            ,  '); //*급여세액공제         */
             Sql.ADD('       SUM(  B.PY_FUND_MN   ) as PY_FUND_MN          ,  '); //*급여기금출연금       */
             Sql.ADD('       SUM(  B.PY_GATAX_C   ) as PY_GATAX_C          ,  '); //*갑근세징수액         */
             Sql.ADD('       SUM(  B.PY_RES_TAX   ) as PY_RES_TAX          ,  '); //*급여주민세           */
             Sql.ADD('       SUM(  B.BNS_GATAX    ) as BNS_GATAX           ,  '); //*상여갑근세           */
             Sql.ADD('       SUM(  B.BNS_TAX_D    ) as BNS_TAX_D           ,  '); //*상여세액공제         */
             Sql.ADD('       SUM(  B.BNS_FUND_MN  ) as BNS_FUND_MN         ,  '); //*상여기금출연         */
             Sql.ADD('       SUM(  B.BNS_GATAX_C  ) as BNS_GATAX_C         ,  '); //*상여갑근세징수       */
             Sql.ADD('       SUM(  B.BNS_RES_TAX  ) as BNS_RES_TAX         ,  '); //*상여주민세           */
             Sql.ADD('       SUM(  B.JAEH_SVG     ) as JAEH_SVG            ,  '); //*재형저축             */
             Sql.ADD('       SUM(  B.WKER_SVG     ) as WKER_SVG            ,  '); //*근로자장기저축       */
             Sql.ADD('       SUM(  B.RURAL_TAX    ) as RURAL_TAX           ,  '); //*농어촌특별세         */
             Sql.ADD('       SUM(  B.EXEMPT       ) as EXEMPT              ,  '); //*비과세               */
             Sql.ADD('       SUM(  B.TEACH_MN     ) as TEACH_MN            ,  '); //*교원공제금           */
             Sql.ADD('       SUM(  B.TEACH_LND    ) as TEACH_LND           ,  '); //*교원공제대출         */
             Sql.ADD('       SUM(  B.NPEN_MONY    ) as NPEN_MONY           ,  '); //*국민연금             */
             Sql.ADD('       SUM(  B.CAREINS_MN   ) as CAREINS_MN          ,  '); //*의료보험료           */
             
             Sql.ADD('       SUM(  B.SPARE_1      ) as SPARE_1             ,  '); //*장기요양보험         */
             Sql.ADD('       SUM(  B.SPARE_2      ) as SPARE_2             ,  '); //*의료보험             */
             
             Sql.ADD('       SUM(  B.WFARE_ALW    ) as WFARE_ALW           ,  '); //*의료보험             */
             
             Sql.ADD('       SUM(  B.VILBNK_RPY   ) as VILBNK_RPY          ,  '); //*마을금고상환         */
             Sql.ADD('       SUM(  B.UNFEE_DED    ) as UNFEE_DED           ,  '); //*노조회비             */
             Sql.ADD('       SUM(  B.DON_DED      ) as DON_DED             ,  '); //*기숙사비             */
             Sql.ADD('       SUM(  B.LFUND_DED    ) as LFUND_DED           ,  '); //*장기발전기금         */
             Sql.ADD('       SUM(  B.ASCN_DED     ) as ASCN_DED            ,  '); //*간호협회비           */
             Sql.ADD('       SUM(  B.HAMSU_DED    ) as HAMSU_DED           ,  '); //*함수회비             */
             Sql.ADD('       SUM(  B.PARKI_DED    ) as PARKI_DED           ,  '); //*주차요금             */
             Sql.ADD('       SUM(  B.BNKLN_DED    ) as BNKLN_DED           ,  '); //*은행대출상환         */
             Sql.ADD('       SUM(  B.DONAT_MONY   ) as DONAT_MONY          ,  '); //*기부금               */
             Sql.ADD('       SUM(  B.OTH_TENNIS   ) as OTH_TENNIS          ,  '); //*기타테니스           */
             Sql.ADD('       SUM(  B.OTH_DR       ) as OTH_DR              ,  '); //*기타의국             */
             Sql.ADD('       SUM(  B.OTH_INLAB    ) as OTH_INLAB           ,  '); //*기타내과임상         */
             Sql.ADD('       SUM(  B.OTH_D_MN1    ) as OTH_D_MN1           ,  '); //*기타공제금액1        */
             Sql.ADD('       SUM(  B.OTH_D_MN2    ) as OTH_D_MN2           ,  '); //*기타공제금액2        */
             Sql.ADD('       SUM(  B.OTH_WFARE    ) as OTH_WFARE           ,  '); //*선택적복지초과금액   */
             Sql.ADD('       SUM(  B.DEPOSIT      ) as DEPOSIT             ,  '); //*정산예치금           */
             Sql.ADD('       SUM(  B.BOOK_MAGA    ) as BOOK_MAGA           ,  '); //*도서잡지대           */
             Sql.ADD('       SUM(  B.EMP_INS      ) as EMP_INS             ,  '); //*고용보험             */
             Sql.ADD('       SUM(  B.INDI_INS     ) as INDI_INS            ,  '); //*산재보험             */
             Sql.ADD('       SUM(  B.D_MONY_SUM   ) as D_MONY_SUM          ,  '); //*공제액계             */
             Sql.ADD('       SUM(  B.PY_T_SUM     ) as PY_T_SUM            ,  '); //*급여총액             */
             Sql.ADD('       SUM(  B.NETINCOM     ) as NETINCOM            ,  '); //*실수령액             */
             Sql.ADD('       SUM(  B.CREDIT_FS    ) as CREDIT_FS           ,  '); //*채권가압류           */
             Sql.ADD('       SUM(  B.ONWTCH_MN    ) as ONWTCH_MN           ,  '); //*당직비               */
             Sql.ADD('       SUM(  B.TVAC_BON     ) as TVAC_BON            ,  '); //*명절휴가비           */
             Sql.ADD('       SUM(  B.STVAC_BON    ) as STVAC_BON           ,  '); //*여름휴가비           */
             Sql.ADD('       SUM(  B.RSRCH_ALW    ) as RSRCH_ALW           ,  '); //*연구보조비           */
             Sql.ADD('       SUM(  B.NT_TEACH_S   ) as NT_TEACH_S          ,  '); //*국고교원보조         */
             Sql.ADD('       SUM(  B.FX_EDU_S     ) as FX_EDU_S            ,  '); //*정액교육지원비       */
             Sql.ADD('       SUM(  B.TEXT_RSRCH   ) as TEXT_RSRCH          ,  '); //*교재연구비           */
             Sql.ADD('       SUM(  B.PROF_RSRCH   ) as PROF_RSRCH          ,  '); //*교수직연구비         */
             Sql.ADD('       SUM(  B.PROF_DENBN   ) as PROF_DENBN          ,  '); //*교수직치과성과급     */
             Sql.ADD('       SUM(  B.TVAC_WKALW   ) as TVAC_WKALW          ,  '); //*명절근무수당         */
             Sql.ADD('       SUM(  B.SP_C_ALW     ) as SP_C_ALW            ,  '); //*별정직책수당         */
             Sql.ADD('       SUM(  B.SP_P_ALW     ) as SP_P_ALW            ,  '); //*별정업무보조수당     */
             Sql.ADD('       SUM(  B.SP_E_ALW     ) as SP_E_ALW            ,  '); //*별정전문직수당       */
             Sql.ADD('       SUM(  B.COO_TRT_ALW  ) as COO_TRT_ALW         ,  '); //*별정전문직수당       */
             Sql.ADD('       SUM(  B.NORMAL_SAL   ) as NORMAL_SAL,            '); //*통상임금             */
             Sql.ADD('       SUM(  B.UNFEE_MN     ) as UNFEE_MN,              '); //*통상임금             */
             Sql.ADD('       SUM(  B.IM_DANG_ALW  ) as IM_DANG_ALW,           '); //*통상임금             */
             Sql.ADD('       SUM(  B.NPEN_DCSN    ) as NPEN_DCSN,             '); //*통상임금             */
             Sql.ADD('       SUM(  B.CON_TRT_ALW  ) as CON_TRT_ALW,           ');
             Sql.ADD('       SUM(  B.HEALTH_ALW   ) as HEALTH_ALW,            '); //*보육수당             */
             Sql.ADD('       SUM(  B.EM_DANG_ALW  ) as EM_DANG_ALW,           '); //*통상임금             */
             Sql.ADD('       SUM(  B.SELF_DEVELOP ) as SELF_DEVELOP           '); //*2023.11. 자기개발비  */
             Sql.ADD(' from  GBSALBCT A, GBMOSALT B                           ');
             Sql.ADD('where  B.PY_DT    LIKE ''' + Trim(PAY_DT) + '''         ');
             Sql.ADD('  and  B.PY_CD       = ''' + PAY_CD + '''               ');
             Sql.ADD('  and  B.HOSPI_CLS   = ''1''                            ');
             Sql.ADD('  and  B.JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''          ');

             if Trim(ID_CALC) <> '' then begin
                 Sql.ADD('  and  B.ID = ISNULL( LTRIM(RTRIM(''' + ID_CALC + ''')), B.ID )       ');
             end;

             Sql.ADD('  and  ISNULL( LTRIM(RTRIM(B.END_CLS)), ''N'' ) != ''Y''       ');
             //* 마감처리되지 않은 DATA들만 계산 */
             Sql.ADD('  and  A.ID = B.ID                        ');
             Sql.ADD('group by                                              ');
             Sql.ADD('       A.ID                                        ,  '); //*개인번호             */
             Sql.ADD('       A.JOBTYPE_CD                                ,  '); //*직종코드             */
             Sql.ADD('       A.JOBTYPE1_CD                               ,  '); //*대분직종-파트        */
             Sql.ADD('       B.SPSE                                      ,  '); //*배우자               */
             Sql.ADD('       A.SPRT                                      ,  '); //*부양가족세금계산용(2013.09부터 사용)           */
             Sql.ADD('       A.ROLD_SPRT                                 ,  '); //*다자녀세금계산용(2013.09부터 사용)             */
             Sql.ADD('       A.DTAX_SPRT                                 ,  '); //*세공제 부양가족      */
             Sql.ADD('       A.UNFEE_DEDCD                                  ');


             //SQLWriter(wADOQuery);
             Sql.EndUpdate;
             Open;
          except on E: Exception do begin
                    wADOQuery.Destroy;
                    ShowMessage('cursor taxmas error' + #13#10 + '[' + E.Message + ']');
                    Exit;
                 end;
          end;

          First;

          while not Eof do begin

                //* 급여계산에 사용되는 변수를 모두지운다. */
                clear_all_variables();

                tsa_ID          := FieldByName('ID').AsString;           //*P     개인번호       */
                tsa_JOBTYPE_CD  := FieldByName('JOBTYPE_CD').AsString;   //*직종코드             */
                tsa_JOBTYPE1_CD := FieldByName('JOBTYPE1_CD').AsString;  //*대분직종-파트        */
                tsa_SPSE        := FieldByName('SPSE').AsString;         //*배우자               */
                tsa_SPRT        := FieldByName('SPRT').AsInteger;        //*부양가족세금계산용(2013.09부터 사용) */
                tsa_ROLD_SPRT   := FieldByName('ROLD_SPRT').AsInteger;   //*다자녀세금계산용(2013.09부터 사용)   */
                tsa_UNFEE_DEDCD := FieldByName('UNFEE_DEDCD').AsString;  //*배우자               */
                tsa_DTAX_SPRT   := FieldByName('DTAX_SPRT').AsInteger;   //*세공제 부양가족      */
                tmo_PYMT_HUND   := FieldByName('PYMT_HUND').AsInteger;   //*본봉100%             */
                tmo_PYMT_BON    := FieldByName('PYMT_BON').AsInteger;    //*본봉                 */
                tmo_DUTY_ALW    := FieldByName('DUTY_ALW').AsInteger;    //*직책수당             */
                tmo_JOB_ALW     := FieldByName('JOB_ALW').AsInteger;     //*직무수당             */
                tmo_TRT_ALW     := FieldByName('TRT_ALW').AsInteger;     //*진료수당             */
                tmo_PRTRT_ALW   := FieldByName('PRTRT_ALW').AsInteger;   //*지정진료수당         */
                tmo_TECH_ALW    := FieldByName('TECH_ALW').AsInteger;    //*기술수당             */
                tmo_JD_ALW      := FieldByName('JD_ALW').AsInteger;      //*기술수당             */
                tmo_MNTR_ALW    := FieldByName('MNTR_ALW').AsInteger;    //*출납수당             */
                tmo_SPEC_ALW    := FieldByName('SPEC_ALW').AsInteger;    //*별정수당             */
                tmo_AUDT_ALW    := FieldByName('AUDT_ALW').AsInteger;    //*감사수당             */
                tmo_SEC_ALW     := FieldByName('SEC_ALW').AsInteger;     //*비서수당             */
                tmo_LDR_ALW     := FieldByName('LDR_ALW').AsInteger;     //*반장수당             */
                tmo_FXMN_ALW    := FieldByName('FXMN_ALW').AsInteger;    //*정액수당             */
                tmo_LTERM_ALW   := FieldByName('LTERM_ALW').AsInteger;   //*장기근속수당         */
                tmo_LVSPRT_ALW  := FieldByName('LVSPRT_ALW').AsInteger;  //*가계보조수당         */
                tmo_MEAL_SPRT_M := FieldByName('MEAL_SPRT_M').AsInteger; //*급식보조비           */
                tmo_TRAF_SPRT_M := FieldByName('TRAF_SPRT_M').AsInteger; //*교통보조비           */
                tmo_FAMLY_ALW   := FieldByName('FAMLY_ALW').AsInteger;   //*가족수당             */
                tmo_DNGR_ALW    := FieldByName('DNGR_ALW').AsInteger;    //*위험수당             */
                tmo_DWOO_ALW    := FieldByName('DWOO_ALW').AsInteger;    //*대우수당             */
                tmo_OTH1_ALW    := FieldByName('OTH1_ALW').AsInteger;    //*기타수당1            */
                tmo_OTH2_ALW    := FieldByName('OTH2_ALW').AsInteger;    //*기타수당2            */
                tmo_OTH3_ALW    := FieldByName('OTH3_ALW').AsInteger;    //*기타수당3            */
                tmo_OTH4_ALW    := FieldByName('OTH4_ALW').AsInteger;    //*기타수당4            */
                tmo_OTH5_ALW    := FieldByName('OTH5_ALW').AsInteger;    //*장애인근로수당       */
                tmo_BNS_ALW     := FieldByName('BNS_ALW').AsInteger;     //*상여수당       */
                tmo_SDAY_ALW    := FieldByName('SDAY_ALW').AsInteger;    //*장애인의날 행사지원수당       */
                tmo_OTHER_PY1   := FieldByName('OTHER_PY1').AsInteger;   //*기타지급1            */
                tmo_OTHER_PY2   := FieldByName('OTHER_PY2').AsInteger;   //*기타지급2            */
                tmo_TEEN_FEE    := FieldByName('TEEN_FEE').AsInteger;    //*중고학자금           */
                tmo_UNIV_SPRT   := FieldByName('UNIV_SPRT').AsInteger;   //*대학학비보조         */
                tmo_PRMT_ALW    := FieldByName('PRMT_ALW').AsInteger;    //*업무보조비           */
                tmo_HOLI_ALW    := FieldByName('HOLI_ALW').AsInteger;    //*휴일근무수당         */
                tmo_OT_ALW      := FieldByName('OT_ALW').AsInteger;      //*시간외수당           */
                tmo_NGT_ALW     := FieldByName('NGT_ALW').AsInteger;     //*야간근무수당         */
                tmo_NNGT_ALW    := FieldByName('NNGT_ALW').AsInteger;    //*통상야근수당         */
                tmo_PTM_PTMPY   := FieldByName('PTM_PTMPY').AsInteger;   //*시간제시간급         */
                tmo_PTM_OTPY    := FieldByName('PTM_OTPY').AsInteger;    //*시간제ＯＴ수당       */
                tmo_BNS         := FieldByName('BNS').AsInteger;         //*상여금               */
                tmo_SPC_BNS     := FieldByName('SPC_BNS').AsInteger;     //*특별상여금           */
                tmo_PTRAIN_MN   := FieldByName('PTRAIN_MN').AsInteger;   //*체력단련비           */
                tmo_ATT_ALW     := FieldByName('ATT_ALW').AsInteger;     //*정근수당             */
                tmo_INCNTIV     := FieldByName('INCNTIV').AsInteger;     //*성과급               */
                tmo_NOREST_ALW  := FieldByName('NOREST_ALW').AsInteger;  //*연월차수당           */
                tmo_PY_GATAX    := FieldByName('PY_GATAX').AsInteger;    //*급여갑근세           */
                tmo_PY_TAX_D    := FieldByName('PY_TAX_D').AsInteger;    //*급여세액공제         */
                tmo_PY_FUND_MN  := FieldByName('PY_FUND_MN').AsInteger;  //*급여기금출연금       */
                tmo_PY_GATAX_C  := FieldByName('PY_GATAX_C').AsInteger;  //*갑근세징수액         */
                tmo_PY_RES_TAX  := FieldByName('PY_RES_TAX').AsInteger;  //*급여주민세           */
                tmo_BNS_GATAX   := FieldByName('BNS_GATAX').AsInteger;   //*상여갑근세           */
                tmo_BNS_TAX_D   := FieldByName('BNS_TAX_D').AsInteger;   //*상여세액공제         */
                tmo_BNS_FUND_MN := FieldByName('BNS_FUND_MN').AsInteger; //*상여기금출연         */
                tmo_BNS_GATAX_C := FieldByName('BNS_GATAX_C').AsInteger; //*상여갑근세징수       */
                tmo_BNS_RES_TAX := FieldByName('BNS_RES_TAX').AsInteger; //*상여주민세           */
                tmo_JAEH_SVG    := FieldByName('JAEH_SVG').AsInteger;    //*재형저축             */
                tmo_WKER_SVG    := FieldByName('WKER_SVG').AsInteger;    //*근로자장기저축       */
                tmo_RURAL_TAX   := FieldByName('RURAL_TAX').AsInteger;   //*농어촌특별세         */
                tmo_EXEMPT      := FieldByName('EXEMPT').AsInteger;      //*비과세               */
                tmo_TEACH_MN    := FieldByName('TEACH_MN').AsInteger;    //*교원공제금           */
                tmo_TEACH_LND   := FieldByName('TEACH_LND').AsInteger;   //*교원공제대출         */
                tmo_NPEN_MONY   := FieldByName('NPEN_MONY').AsInteger;   //*국민연금             */
                tmo_CAREINS_MN  := FieldByName('CAREINS_MN').AsInteger;  //*의료보험료           */
                
                tmo_SPARE_1     := FieldByName('SPARE_1').AsInteger;  //*장기요양보험         */
                tmo_SPARE_2     := FieldByName('SPARE_2').AsInteger;  //*의료보험료           */
                
                tmo_WFARE_ALW   := FieldByName('WFARE_ALW').AsInteger;  //*선택적복지           */
                
                tmo_VILBNK_RPY  := FieldByName('VILBNK_RPY').AsInteger;  //*마을금고상환         */
                tmo_UNFEE_DED   := FieldByName('UNFEE_DED').AsInteger;   //*노조회비             */
                tmo_DON_DED     := FieldByName('DON_DED').AsInteger;     //*기숙사비             */
                tmo_LFUND_DED   := FieldByName('LFUND_DED').AsInteger;   //*장기발전기금         */
                tmo_ASCN_DED    := FieldByName('ASCN_DED').AsInteger;    //*간호협회비           */
                tmo_HAMSU_DED   := FieldByName('HAMSU_DED').AsInteger;   //*함수회비             */
                tmo_PARKI_DED   := FieldByName('PARKI_DED').AsInteger;   //*주차요금             */
                tmo_BNKLN_DED   := FieldByName('BNKLN_DED').AsInteger;   //*은행대출상환         */
                tmo_DONAT_MONY  := FieldByName('DONAT_MONY').AsInteger;  //*기부금               */
                tmo_OTH_TENNIS  := FieldByName('OTH_TENNIS').AsInteger;  //*기타테니스           */
                tmo_OTH_DR      := FieldByName('OTH_DR').AsInteger;      //*기타의국             */
                tmo_OTH_INLAB   := FieldByName('OTH_INLAB').AsInteger;   //*기타내과임상         */
                tmo_OTH_D_MN1   := FieldByName('OTH_D_MN1').AsInteger;   //*기타공제금액1        */
                tmo_OTH_D_MN2   := FieldByName('OTH_D_MN2').AsInteger;   //*기타공제금액2        */
                tmo_OTH_WFARE   := FieldByName('OTH_WFARE').AsInteger;   //*선택적복지초과수당   */
                tmo_DEPOSIT     := FieldByName('DEPOSIT').AsInteger;     //*정산예치금           */
                tmo_BOOK_MAGA   := FieldByName('BOOK_MAGA').AsInteger;   //*도서잡지대           */
                tmo_EMP_INS     := FieldByName('EMP_INS').AsInteger;     //*고용보험             */
                tmo_INDI_INS    := FieldByName('INDI_INS').AsInteger;    //*산재보험             */
                tmo_D_MONY_SUM  := FieldByName('D_MONY_SUM').AsInteger;  //*공제액계             */
                tmo_PY_T_SUM    := FieldByName('PY_T_SUM').AsInteger;    //*급여총액             */
                tmo_NETINCOM    := FieldByName('NETINCOM').AsInteger;    //*실수령액             */
                tmo_CREDIT_FS   := FieldByName('CREDIT_FS').AsInteger;   //*채권가압류           */
                tmo_ONWTCH_MN   := FieldByName('ONWTCH_MN').AsInteger;   //*당직비               */
                tmo_TVAC_BON    := FieldByName('TVAC_BON').AsInteger;    //*명절휴가비           */
                tmo_STVAC_BON   := FieldByName('STVAC_BON').AsInteger;   //*여름휴가비           */
                tmo_RSRCH_ALW   := FieldByName('RSRCH_ALW').AsInteger;   //*연구보조비           */
                tmo_NT_TEACH_S  := FieldByName('NT_TEACH_S').AsInteger;  //*국고교원보조         */
                tmo_FX_EDU_S    := FieldByName('FX_EDU_S').AsInteger;    //*정액교육지원비       */
                tmo_TEXT_RSRCH  := FieldByName('TEXT_RSRCH').AsInteger;  //*교재연구비           */
                tmo_PROF_RSRCH  := FieldByName('PROF_RSRCH').AsInteger;  //*교수직연구비         */
                tmo_PROF_DENBN  := FieldByName('PROF_DENBN').AsInteger;  //*교수직치과성과급     */
                tmo_TVAC_WKALW  := FieldByName('TVAC_WKALW').AsInteger;  //*명절근무수당         */
                tmo_SP_C_ALW    := FieldByName('SP_C_ALW').AsInteger;    //*별정직책수당         */
                tmo_SP_P_ALW    := FieldByName('SP_P_ALW').AsInteger;    //*별정업무보조수당     */
                tmo_SP_E_ALW    := FieldByName('SP_E_ALW').AsInteger;    //*별정전문직수당       */
                tmo_NORMAL_SAL  := FieldByName('NORMAL_SAL').AsInteger;  //*통상임금             */
                tmo_UNFEE_MN    := FieldByName('UNFEE_MN').AsInteger;    //*통상임금             */
                tmo_COO_TRT_ALW := FieldByName('COO_TRT_ALW').AsInteger; //*통상임금             */
                tmo_IM_DANG_ALW := FieldByName('IM_DANG_ALW').AsInteger; //*통상임금             */
                tmo_NPEN_DCSN   := FieldByName('NPEN_DCSN').AsInteger;   //*통상임금             */
                tmo_EM_DANG_ALW := FieldByName('EM_DANG_ALW').AsInteger; //*통상임금             */
                tmo_CON_TRT_ALW := FieldByName('CON_TRT_ALW').AsInteger; //*통상임금             */
                tmo_HEALTH_ALW  := FieldByName('HEALTH_ALW').AsInteger;  //*보육수당             */
                tmo_SELF_DEVELOP:= FieldByName('SELF_DEVELOP').AsInteger;//*자기개발비           */

                //* 마감처리가 되었는지 여부판단 */
                if (find_end_cls(tsa_ID) = TRUE) then begin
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
var
   i_yp,
   i_gn,
   i_gwapyo,
   i_gigum,
   i_bulamt: Integer;
begin
     i_yp     := 0;     // 연봉
     i_gn     := 0;
     i_gwapyo := 0;
     i_gigum  := 0;
     i_bulamt := 0;

     i_NTMP_TOTBONG := 0;
     i_NTMP1        := 0;
     i_NTMP2        := 0;

     i_NTMP_TOTBONG := (tmo_PY_T_SUM) -             // 급여총액 -
                       (tmo_BNS       +             // 상여금
                        tmo_SPC_BNS   +             // 특별상여
                        tmo_TVAC_BON  +             // 명절휴가비
                        tmo_STVAC_BON +             // 여름휴가비
                        tmo_INCNTIV   +             // 성과금

                        //tmo_NOREST_ALW +            // 연월차수당
                        tmo_WFARE_ALW  +            // 선택적복지수당

                        tmo_PTRAIN_MN);             // 체력단련비

     i_NTMP_TOTBONG := (tmo_PY_T_SUM);             // 급여총액

     MsgListBox.Items.Add('( ' + tsa_ID + ' ) 급여총액(상여제외) : ' + FormatFloat('#,###', i_NTMP_TOTBONG));
     MsgListBox.Repaint;

     {**************************************************************************
      ------  급여세금부분 계산  -----------------------------------------------
      **************************************************************************}

     IF PAY_DT  < '20130701' THEN
       BEGIN
       tmo_PY_GATAX   := fn_get_taxrate_ja(i_NTMP_TOTBONG);    //월산출세액
       END
     ELSE
       BEGIN
       tmo_PY_GATAX   := fn_calc_tax_201309();
       END ;

     tmo_PY_GATAX_C := cut_10(tmo_PY_GATAX);

     MsgListBox.Items.Add('( ' + tsa_ID + ' ) 급여 갑근세 징수 : ' + FormatFloat('#,###', tmo_PY_GATAX_C));
     MsgListBox.Repaint;

     //*------- 급여주민세 ----------*/
     tmo_PY_RES_TAX := cut_10(Trunc(tmo_PY_GATAX_C * 0.1)); //버림으로 20050108 신정선

     MsgListBox.Items.Add('( ' + tsa_ID + ' ) 급여 주민세 징수 : ' + FormatFloat('#,###', tmo_PY_RES_TAX));
     MsgListBox.Repaint;


     {*--------------------------------------------------------------------*
      * 상여세금 계산 여부 체크                                            *
      *--------------------------------------------------------------------*}

     tmo_BNS_GATAX_C := 0;
     tmo_BNS_RES_TAX := 0;
     tmo_BNS_TAX_D   := 0;

     //if (is_bonus_mm() = TRUE) then begin
     //   tmo_PY_GATAX   := tmo_PY_GATAX + fn_get_bns_tax();
     //   tmo_PY_GATAX_C := cut_10(tmo_PY_GATAX);
     //   tmo_PY_RES_TAX := cut_10(Trunc(tmo_PY_GATAX_C * 0.1)); //버림으로 20050108 신정선
     //end;


     ///갑근세와 주민세가 마이너스인경우 0으로 처리
     if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) < 0 then begin
        tmo_PY_GATAX_C := 0;
        tmo_BNS_GATAX_C := 0;
     end;

     if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) < 0 then begin
        tmo_PY_RES_TAX := 0;
        tmo_BNS_RES_TAX := 0;
     end;

     ///연말정산의 결정세액을 갑근세에 포함하는 로직을 반영하여야함...
     if akita1 = '5' then begin
        i_NTMP1 := 0;
        tmo_RETCOM_ALW  := Return_YearPay(tsa_ID, IntToStr(StrToInt(Copy(apay_dt, 1, 4)) - 1), 'G');
        tmo_RETCOM_D_MN := Return_YearPay(tsa_ID, IntToStr(StrToInt(Copy(apay_dt, 1, 4)) - 1), 'J');
     end;

    //2014.01.07 세금계산에서도 고용보험이 돌도록 변경 -start
    //  if tmo_EMP_INS  = 0 then
    //     begin


    // 2021.05.07 오성진, 김은성샘 고용보험료 정액으로 넣겠다. 기존 고용보험료 계산 로직 안타게...0원으로 해달라..
    //     tmo_EMP_INS    := fn_get_emp_ja();
    //     tmo_EMP_INS    := 0;
    //
    //     end;

    //2014.01.07 세금계산에서도 고용보험이 돌도록 변경 -end


     //*------- 실수령액＝급여총액－공제액계 ----------*/
     tmo_D_MONY_SUM := (tmo_PY_FUND_MN  +      //*급여기금출연금*/
                        tmo_BNS_FUND_MN +      //*상여기금출연*/
                        tmo_NPEN_MONY +        //*국민연금*/
                        tmo_SPARE_1 +          //장기요양보험
                        tmo_SPARE_2 +          //의료보험
                        tmo_OTH_D_MN1 +        //*기타공제금액1*/
                        tmo_OTH_D_MN2 +        //2014.07.15 생휴공제 포함
                        tmo_EMP_INS +          //*고용보험*/
                        tmo_INDI_INS +         //*산재보험*/
                        tmo_RETCOM_ALW +
                        tmo_CON_TRT_ALW +      // 일괄공제  2006-09-22 추가
                        tmo_RETCOM_D_MN +      //연말정산결정세액
                        tmo_WFARE_ALW +
                        tmo_OTH_WFARE +
                       //2014.10.16 서울대직원들 공제항목 추가 -start
                        tmo_TEACH_MN +
                        tmo_TEACH_LND +
                        tmo_VILBNK_RPY +
                        tmo_UNFEE_DED +
                        tmo_PARKI_DED +
                        tmo_DEPOSIT   +
                        tmo_OTH_INLAB +
                        tmo_OTH_TENNIS +
                        tmo_LFUND_DED +
                        tmo_HAMSU_DED
                       //2014.10.16 서울대직원들 공제항목 추가 -end
                        );

     if (is_debt_yn() = TRUE) then begin              //** 채권압류금 공제 대상자이면 */
        if tmo_CREDIT_FS = 0 then begin
           tmo_CREDIT_FS := (tmo_PY_T_SUM -           //*급여총액            */
                            (tmo_SPARE_1     +        //*의료보험료    */
                             tmo_SPARE_2     +
                             tmo_NPEN_MONY   +        //*국민연금      */
                             tmo_EMP_INS     +        //*고용보험      */
                             tmo_INDI_INS    +        //*산재보험      */
                             tmo_PY_FUND_MN  +        //*급여기금출연금*/
                             tmo_BNS_FUND_MN +
                             tmo_WFARE_ALW   +
                             tmo_OTH_WFARE
                             ));                      //*상여기금출연  */

           ///갑근세와 주민세가 마이너스인경우 0으로 처리
           if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) > 0 then begin
              tmo_CREDIT_FS := tmo_CREDIT_FS - (tmo_PY_GATAX_C + tmo_BNS_GATAX_C);
           end;

           if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) > 0 then begin
              tmo_CREDIT_FS := tmo_CREDIT_FS - (tmo_PY_RES_TAX + tmo_BNS_RES_TAX);
           end;

           tmo_CREDIT_FS := (Trunc(tmo_CREDIT_FS / 2));
        end;
        tmo_D_MONY_SUM := tmo_D_MONY_SUM + tmo_CREDIT_FS;
     end

     else begin
          tmo_CREDIT_FS := 0; //** 채권압류금 공제 대상자가 아니면, 채권압류금을 0 으로 셋팅**/
     end;

     if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) > 0 then begin
        tmo_D_MONY_SUM := tmo_D_MONY_SUM + tmo_PY_GATAX_C + tmo_BNS_GATAX_C;
     end;

     if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) > 0 then begin
        tmo_D_MONY_SUM := tmo_D_MONY_SUM + tmo_PY_RES_TAX + tmo_BNS_RES_TAX;
     end;

     //*실수령액 구하기*/
     tmo_NETINCOM := (tmo_PY_T_SUM - tmo_D_MONY_SUM);
end;

{*-------------------------------------------------------------------*
 * 근로소득 공제 금액을 구하는 함수                                  *
 * 1999년 9월 세법개정으로 인해 변경함.                              *
 *-------------------------------------------------------------------*}

function fn_get_gnsogj_ja(amt: Integer): Integer;
var
  i_accept,
  i_return,
  itsa_SPSE,
  nTemp_Value: Integer;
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

   MsgListBox.Items.Add('( ' + tsa_ID + ' ) 근로소득공제 : ' + FormatFloat('#,###', i_return));
   MsgListBox.Repaint;

   if (tsa_JOBTYPE_CD <> '20') and (tsa_JOBTYPE_CD <> '21') then
     //기초,겸직교수는 제외...///20041023
   begin
     //* 기본공제  */
       nTemp_Value := BASE_GJ;
       i_return := i_return + BASE_GJ; //1,000,000.00

       MsgListBox.Items.Add('( ' + tsa_ID + ' ) 기본공제공제 : ' + FormatFloat('#,###',
           nTemp_Value));
       MsgListBox.Repaint;
       if (Trim(tsa_SPSE) = '') then
           itsa_SPSE := 0
       else
           itsa_SPSE := StrToInt(tsa_SPSE);

     //* 부양가족 공제         */
       nTemp_Value := 0;
       if (tsa_DTAX_SPRT > 0) then
       begin
           i_return := i_return + (tsa_DTAX_SPRT * FMLY_GJ); //1,000,000.00 ;
           nTemp_Value := (tsa_DTAX_SPRT * FMLY_GJ);
       end;

       MsgListBox.Items.Add('( ' + tsa_ID + ' ) 부양가족공제 : ' + FormatFloat('#,###',
           nTemp_Value));
       MsgListBox.Repaint;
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
       MsgListBox.Items.Add('( ' + tsa_ID + ' ) 소수공제 : ' + FormatFloat('#,###', nTemp_Value));
       MsgListBox.Repaint;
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

       MsgListBox.Items.Add('( ' + tsa_ID + ' ) 특별공제 : ' + FormatFloat('#,###', nTemp_Value));
       nTemp_Value := 0;
   end;
   MsgListBox.Items.Add('( ' + tsa_ID + ' ) 국민연금 : ' + FormatFloat('#,###', tmo_NPEN_MONY *
       12));
   MsgListBox.Repaint;
   //국민연금도 포함이 되는갑다... 20040915
   i_return := i_return + (tmo_NPEN_MONY * 12);

   Result := i_return;
end;

{*------------------------------------------------------------------------*
 * 상여 지급월 여부 체크 ( 상여지급월이면 TRUE를 return한다 )             *
 *------------------------------------------------------------------------*}

function is_bonus_mm(): Integer;
begin
   if (tmo_BNS + tmo_WFARE_ALW + tmo_NOREST_ALW) > 0 then
      Result := True
   else
      Result := False;


//   if (tmo_BNS + tmo_SPC_BNS + tmo_PTRAIN_MN + tmo_INCNTIV) > 0 then
//      Result := True
//   else
//      Result := False;
end;

{**************************************************************************
   상여세금부분 계산
 *************************************************************************}
procedure get_BNS_TAX();
var
  i_div_m, Bns_Month: Integer;
begin
   i_div_m   := 0;
   Bns_Month := 0;
   i_NTMP1   := 0;
   //상여성 급액의 합계,...
   i_NTMP1 := tmo_BNS + tmo_OTH1_ALW + tmo_PTRAIN_MN + tmo_INCNTIV + tmo_SPC_BNS;

   if StrToInt(temp_BNS_MONTH) <> 0 then
      Bns_Month := StrToInt(temp_BNS_MONTH);

   if (tmo_SPC_BNS > 0) then //* 특별상여（7월）          */
   begin
       i_TOTAL_SANG := 0;
       i_div_m := 12;
       if Bns_Month = 0 then
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / i_div_m)
       else
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / Bns_Month);
     //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tmo_SPC_BNS / 7 );
   end;

   if (tmo_BNS > 0) then //* 12월 상여금      */
   begin
       i_TOTAL_SANG := 0;
       i_div_m := 12;
       if Bns_Month = 0 then
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / i_div_m)
       else
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / Bns_Month);
     //i_TOTAL_SANG := i_TOTAL_SANG + Trunc( tmo_SPC_BNS / 7 );
   end;

   //* Warning!!! 전공의는 1999.08 성과급과 체단비를 합쳐서 계산했으므로 SKIP처리함. 1999.09부터는 풀어야 한다. */
   if (tmo_PTRAIN_MN > 0) then {** &&
     strncmp( tsa_JOBTYPE1_CD.arr, "2", 1 ) != 0   ) /p 가계지원비（2,4,5,8,10,11월） *}
   begin
       i_TOTAL_SANG := 0;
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
           i_TOTAL_SANG := 0;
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
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / i_div_m)
       else
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / Bns_Month);

   end;
   if (tmo_ATT_ALW > 0) then
   begin
       i_TOTAL_SANG := 0;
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
           i_TOTAL_SANG := 0;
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
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / i_div_m)
       else
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / Bns_Month);
   end;

   if ((tmo_INCNTIV) > 0) then //* 3,6,9,10,12월 일반상여시    */
   begin
       i_TOTAL_SANG := 0;
       case (StrToInt(PAY_MM)) of
           3, 6, 9, 12:
               begin
                   i_div_m := 3;
               end;
       else
           begin
               i_div_m := StrToInt(PAY_MM);
           end;
       end;

       if Bns_Month = 0 then
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / i_div_m)
       else
           i_TOTAL_SANG := i_TOTAL_SANG + i_NTMP_TOTBONG + ROUND(i_NTMP1 / Bns_Month)
   end;

   //     i_yp_sang := i_TOTAL_SANG + i_NTMP_TOTBONG;
   i_yp_sang := i_TOTAL_SANG;
   i_yp_sang := ROUND(i_yp_sang * 12); // 년 상여

   MsgListBox.Items.Add('( ' + tsa_ID + ' ) 년상여금액 : ' + FormatFloat('#,###', i_yp_sang));
   MsgListBox.Repaint;
   //* 근로소득공제액을 구함. */
   i_gn_sang := fn_get_gnsogj_ja(i_yp_sang); //근로소득공제액

   i_gwapyo_sang := (i_yp_sang - i_gn_sang); // 과세표준

   MsgListBox.Items.Add('( ' + tsa_ID + ' ) 상여 과세표준 : ' + FormatFloat('#,###',
       i_gwapyo_sang));
   MsgListBox.Repaint;


// 2008-02-13 2007년도 연말정산시 환급 세액이 너무 많이 발생하여 일반직, 전공의, 단시간II 에 대해서만 낮은 세율로 돌게 해달라.
   if (tsa_JOBTYPE1_CD = '1') or (tsa_JOBTYPE1_CD = '2') or (tsa_JOBTYPE1_CD = '5') then
      tmo_BNS_GATAX := fn_get_taxrate_ja(i_gwapyo_sang) //월산출세액
   else
      tmo_BNS_GATAX := fn_get_taxrate_3(i_gwapyo_sang); //월산출세액


    if Bns_Month = 0 then
        tmo_BNS_GATAX := cut_10((tmo_BNS_GATAX - tmo_PY_GATAX) * i_div_m)
         //월산출세액 = (산출세액 - 급여산출세액) * 개월수
    else
        tmo_BNS_GATAX := cut_10((tmo_BNS_GATAX - tmo_PY_GATAX) * Bns_Month);
   //월산출세액 = (산출세액 - 급여산출세액) * 개월수
    MsgListBox.Items.Add('( ' + tsa_ID + ' ) 상여 월산출세액 : ' + FormatFloat('#,###',
        tmo_BNS_GATAX));
    MsgListBox.Repaint;

   //*------- 월세액공제계산 -----------*/
    if (tmo_BNS_GATAX > (500000 / 12)) then //월세액공제
    begin
        tmo_BNS_TAX_D := cut_10(Trunc((275000 / 12) + (tmo_BNS_GATAX - (500000 / 12)) * 0.3))
    end
    else
        tmo_BNS_TAX_D := cut_10(Trunc(tmo_BNS_GATAX * 0.55));

    tmo_BNS_TAX_D := cut_10(tmo_BNS_TAX_D);

    MsgListBox.Items.Add('( ' + tsa_ID + ' ) 상여 월세액 공제 : ' + FormatFloat('#,###',
        tmo_BNS_TAX_D));

   //세액공제 (50만 한도)
    if tmo_BNS_TAX_D > Trunc(500000 / 12) then
        tmo_BNS_TAX_D := Trunc(500000 / 12) - tmo_PY_TAX_D
    else
        tmo_BNS_TAX_D := tmo_BNS_TAX_D - tmo_PY_TAX_D;

   //    if tmo_BNS_TAX_D < 0 then tmo_BNS_TAX_D := 0;
    MsgListBox.Items.Add('( ' + tsa_ID + ' ) 상여 50 한도세액 공제 : ' + FormatFloat('#,###',
        tmo_BNS_TAX_D));

   //*------- 상여갑근세징수액 ------*/
   //상여갑근세징수 = 상여갑근세  - 세액공제
    tmo_BNS_GATAX_C := tmo_BNS_GATAX - (tmo_BNS_TAX_D + tmo_BNS_FUND_MN);

    tmo_BNS_GATAX_C := cut_10(tmo_BNS_GATAX_C + 5);
    MsgListBox.Items.Add('( ' + tsa_ID + ' ) 상여 갑근세 : ' + FormatFloat('#,###',
        tmo_BNS_GATAX_C));

   //*------- 상여주민세징수액 ------*/
    tmo_BNS_RES_TAX := cut_10(Trunc(tmo_BNS_GATAX_C * 0.1));
   //tmo_BNS_RES_TAX := KRound( Trunc(tmo_BNS_GATAX_C * 0.1 ) );
    MsgListBox.Items.Add('( ' + tsa_ID + ' ) 상여 주민세 : ' + FormatFloat('#,###',
        tmo_BNS_RES_TAX));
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

     if not use_primary_tax then begin
        Result := 0;
        i_NTMP1  := 0;        
        Exit;
     end;

     // 과세 표준이 - 금액일 경우 처리 확인... 현재는 0로 하는데...- 계산도 한다고 하는데...
     // 확인 작업이 필요하다..20041027

     MAX_SAL_AMT := 0;  // 최대 기준금액
     TAX_NUJIN   := 0;
     TAX         := 0;

     i_NTMP1  := amt;

     //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */

     wADOQuery := TADOQuery.Create(Application);
     wADOQuery.Connection := GBDMS.ADOConnection1;

     with wADOQuery do begin
          try
             Sql.Clear;

             Sql.Text := ' SELECT A.FR_MONY,                     '
                       + '        A.REMARK                       '
                       + '   FROM GBGAPTAX A,                    '
                       + '        ( SELECT MAX(FR_MONY) FR_MONY, '
                       + '                 MAX(TO_MONY) TO_MONY, '
                       + '                 MAX(YR)      YR       '
                       + '            FROM GBGAPTAX WHERE NDENF = 0 AND NTYPE = ''T'' ) B          '
                       + '  WHERE A.FR_MONY = B.FR_MONY          '
                       + '    AND A.TO_MONY = B.TO_MONY          '
                       + '    AND A.YR      = B.YR               '
                       + '    AND A.NDENF   = 0                  '
                       + '    AND A.NTYPE   = ''T''              ';
             Open;

             if RecordCount > 0 then
                MAX_SAL_AMT := FieldByName('FR_MONY').AsInteger;

             if MAX_SAL_AMT < amt then begin
                i_NTMP1   := MAX_SAL_AMT;
                TAX_NUJIN := CalcNuJin(Trim(FieldByName('REMARK').AsString), amt);
             end
             else
                 i_NTMP1   := amt;

             DFamCNT := fn_get_buyang_n_tax(tsa_ID, NTYPE);

             Sql.Text := ' SELECT A.*                             '
                       + '   FROM GBGAPTAX A,                     '
                       + '        (                               '
                       + '           SELECT MAX(YR)      YR       '
                       + '             FROM GBGAPTAX              '
                       + '            WHERE FR_MONY <= :FR_MONY and TO_MONY >  :TO_MONY  AND NDENF = :AFNO AND NTYPE = ''G'''
                       + '                 ) B                    '
                       + '  WHERE A.YR      = B.YR                '
                       + '    AND FR_MONY <= :AFR_MONY and TO_MONY >  :ATO_MONY           '
                       + '    AND NDENF = :FNO                    '
                       + '    AND NTYPE = :NTYPE                  ';

             Parameters.ParamByName('FR_MONY' ).Value := i_NTMP1;
             Parameters.ParamByName('TO_MONY' ).Value := i_NTMP1;
             Parameters.ParamByName('AFR_MONY').Value := i_NTMP1;
             Parameters.ParamByName('ATO_MONY').Value := i_NTMP1;
             Parameters.ParamByName('AFNO' ).Value     := DFamCNT;
             Parameters.ParamByName('FNO'  ).Value     := DFamCNT;
             Parameters.ParamByName('NTYPE').Value   := 'G';//NTYPE;//'G';                    //NTYPE;

             Open;

             TAX := FieldByName('GAP_MONY').AsInteger;

             if RecordCount > 0 then begin
                wADOQuery.Destroy;
             end;
          except on E: Exception do begin
                    wADOQuery.Destroy;
                 end;
          end;
     end;


     Result := TAX_NUJIN + TAX;

     MsgListBox.Items.Add('( ' + tsa_ID + ' ) 산출세액 : ' + FormatFloat('#,###', Result));
     MsgListBox.Repaint;
end;

//2013.09.10-start
function fn_calc_tax_201309(): Integer;
var
    i_yp, i_gn, i_gwapyo, i_gigum, i_bulamt, i_EXEMPT: Integer;
    i_GANSO_SUM, i_GANSO_CHOSUM : longint  ;
    i_GANSO_IN  : Integer  ;
    rQuery: TADOQuery;
begin
    i_yp := 0;
    i_gn := 0;
    i_gwapyo := 0;
    i_gigum  := 0;
    i_bulamt := 0;

    i_GANSO_SUM :=0 ;   //*월급여액 */
    i_GANSO_IN  :=0 ;   //*공제인원수 */
    i_GANSO_CHOSUM := 0 ; //*세액계산을 위한 월급여액(천만원이상이면 천만원으로 산정)*/
    i_EXEMPT       := 0 ; //*비과세

    i_NTMP_TOTBONG := 0;
    i_NTMP1 := 0;
    i_NTMP2 := 0;
//2012.09.14 간이세액 테이블(GBTAXGASE)에서 해당 소득세를 갖고오는 로직 -start
     //1.월급여액  =급여총액 -비과세-(중고학비+ 대학학비)
     i_GANSO_SUM := tmo_PY_T_SUM  - tmo_EXEMPT - ( tmo_TEEN_FEE +  tmo_UNIV_SPRT) ;

     //2.월급여액이 천만원 넘는경우 차액 산출
      if i_GANSO_SUM > 10000000 then
       begin
       i_GANSO_CHOSUM := 10000000 ;
       end
      else
       begin
       i_GANSO_CHOSUM := i_GANSO_SUM ;
       end ;


   IF PAY_DT < '20140401' THEN
   BEGIN
     //3.공제대상 인원수 산출  공제대상가족의 수 = 실제 공제대상가족의 수 + (20세 이하 자녀의 수 - 1)
     if (tsa_ROLD_SPRT >= 2 ) then //*다자녀 공제 (20세미만 자녀가 2명 이상이면) */
      begin
                    //전체공제인원수 + (다자녀공제인원수-1)
      i_GANSO_IN := tsa_SPRT +( tsa_ROLD_SPRT-1) ;
      end
     else
      begin
      i_GANSO_IN := tsa_SPRT  ;
      end ;
  END
  ELSE
   //2014.03.19 2014.04부터 바뀐 공제인원수식 적용적용 */
   BEGIN
     //3.공제대상 인원수 산출  공제대상가족의 수 = 실제 공제대상가족의 수 + 20세 이하 자녀의 수
     // i_GANSO_IN := tsa_SPRT + tsa_ROLD_SPRT ;
      i_GANSO_IN := tsa_SPRT ; //2024.04.15 공제대상가족의 수 안에 20세 이하 자녀의 수도 포함되어야함.
   END ;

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
            SQl.Add(' WHERE  FROMDATE <='''+ PAY_DT+'''                                      ');
            Sql.Add('   AND  YR_FMONY <= ' + IntToStr(i_GANSO_CHOSUM) + '                    ');
            Sql.Add('   AND  YR_TMONY >  ' + IntToStr(i_GANSO_CHOSUM) + '                    ');
//2014.03.19 2014년 간이세액 변경으로 인해 추가 -start                                       ');
            SQl.Add('   AND  FROMDATE in (select max(FROMDATE)                               ');
            SQl.Add('                     from  GBTAXGASE                                    ');
            Sql.Add('                     where FROMDATE <='''+ PAY_DT+'''                   ');
            Sql.Add('                     and YR_FMONY <= ' + IntToStr(i_GANSO_CHOSUM) + '   ');
            Sql.Add('                     and YR_TMONY  > ' + IntToStr(i_GANSO_CHOSUM) + ' ) ');


//2014.03.19 2014년 간이세액 변경으로 인해 추가 -end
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

  IF PAY_DT < '20140401' THEN
  BEGIN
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
 END
 ELSE  IF  (PAY_DT >= '20140401' ) AND ( PAY_DT < '20190701' ) THEN
  BEGIN
   //2014.03.19 2014.04부터 바뀐 간이세액 적용 */
   //구간변경 2800->1400 세율변경 95%->98%
   //5.  천만원(10,000,000) 초과 한 경우
   //5-1. 천만원초과 천사백만원 이하  (10,000,000 초과  14,000,000이하)
   //     (10,000,000원인 경우의 해당 세액) + (10,000,000원을 초과하는 금액 중 98%를 곱한 금액의 35% 상당액)
   //5-2. 천사백만원 초과  (14,000,000초과)
   //     (10,000,000원인 경우의 해당세액) + (1,372,000원)+ (14,000,000원을 초과하는 금액 중 98%를 곱한 금액의 38% 상당액)
         //5-1.
      if  (i_GANSO_SUM > 10000000) and (i_GANSO_SUM <= 14000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35)  ;
       end
      else if  (i_GANSO_SUM > 14000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1372000+ Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) ;
       end
      else
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C ;
       end;
  END
  // 2021.01.11, 2020년 3월에 공지된 간이세액표를 2021년 1월에 오성진 샘이 반영 요청
  // 시행일자는 2021년 1월 24일 이후 급여부터 반영해 달라고 함.
  ELSE IF  (PAY_DT >= '20190701' ) AND ( PAY_DT < '20210124' ) THEN
  BEGIN
   //2019.07.11 2019.11부터 바뀐 간이세액 적용 오성진선생님요청 -start */
   //구간변경 2800->1400 세율변경 95%->98%
   //5.  천만원(10,000,000) 초과 한 경우
   //5-1. 천만원초과 천사백만원 이하  (10,000,000 초과  14,000,000이하)
   //     (10,000,000원인 경우의 해당 세액) + (10,000,000원을 초과하는 금액 중 98%를 곱한 금액의 35% 상당액)
   //5-2. 천사백만원 초과  (14,000,000초과)   이천팔백만원이하 (28,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (1,372,000원)+ (14,000,000원을 초과하는 금액 중 98%를 곱한 금액의 38% 상당액)
   //5-3. 이천팔백만원초과 (28,000,000초과) 사천오백만원 이하 (45,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (6,585,600원)+ (28,000,000원을 초과하는 금액 중 98%를 곱한 금액의 40% 상당액)
   //5-4. 사천오백만원 초과 (45,000,000초과)
   //     (10,000,000원인 경우의 해당세액) + ((13,249,600원)+ (45,000,000원을 초과하는 금액 중 98%를 곱한 금액의 42% 상당액)

         //5-1.
      if  (i_GANSO_SUM > 10000000) and (i_GANSO_SUM <= 14000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35)  ;
       end
         //5-2.
      else if  (i_GANSO_SUM > 14000000)  and (i_GANSO_SUM <= 28000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1372000+ Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) ;
       end
         //5-3
      else if  (i_GANSO_SUM > 28000000)  and (i_GANSO_SUM <= 45000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 6585600+ Trunc(((i_GANSO_SUM -28000000) * 0.98) * 0.40) ;
       end
         //5-4.
      else if  (i_GANSO_SUM > 45000000)   then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 13249600+ Trunc(((i_GANSO_SUM -45000000) * 0.98) * 0.42) ;
       end
      else
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C ;
       end;
  END
   //2019.07.11 2019.11부터 바뀐 간이세액 적용 오성진선생님요청 -end */
  ELSE
  //IF  (PAY_DT >= '20210124' ) AND ( PAY_DT < '20230901' ) THEN
  BEGIN
   // 2024.03.12 김수민 선생님 변경 요청
   //5.  천만원(10,000,000) 초과 한 경우
   //5-1. 천만원초과 천사백만원 이하  (10,000,000 초과  14,000,000이하)
   //     (10,000,000원인 경우의 해당 세액) + (10,000,000원을 초과하는 금액 중 98%를 곱한 금액의 35% 상당액) +25,000원
   //5-2. 천사백만원 초과  (14,000,000초과)   이천팔백만원이하 (28,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (1,397,000원)+ (14,000,000원을 초과하는 금액 중 98%를 곱한 금액의 38% 상당액)
   //5-3. 이천팔백만원초과 (28,000,000초과) 삼천만원 이하 (30,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (6,610,600원)+ (28,000,000원을 초과하는 금액 중 98%를 곱한 금액의 40% 상당액)
   //5-4. 삼천만원초과 (30,000,000초과) 사천오백만원 이하 (45,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (7,394,600원)+ (30,000,000원을 초과하는 금액의 40% 상당액)
   //5-5. 사천오백만원 초과 (45,000,000초과)   팔천칠백만원 이하 87,000천원 이하 (87,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (13,394,600원)+ (45,000,000원을 초과하 금액의 42% 상당액)
   //5-6. 팔천칠백만원  초과 (87,000,000초과)
   //     (10,000,000원인 경우의 해당세액) + (31,034,600원)+ (87,000,000원을 초과하 금액의 45% 상당액)

    //5-1.
      if  (i_GANSO_SUM > 10000000) and (i_GANSO_SUM <= 14000000)  then 
       begin
        if(tsa_ROLD_SPRT >= 1) then //위에 먼저 2024.04.15 수정' 검색 후 공제대상 변경 , 8세 이상 20세 이하 자녀가 1명이라도 존재하면
          begin
              if(tsa_ROLD_SPRT = 1) then
                begin
                   tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35) + 25000 - 12500 ;
                end
               else if(tsa_ROLD_SPRT = 2) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35) + 25000 - 29160 ;
                end
                else if(tsa_ROLD_SPRT >= 3) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35) + 25000 - 29160 -((tsa_ROLD_SPRT-2) * 25000);
                end;
          end
        else
        begin
          tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35) + 25000 ;
        end ;
       end
         //5-2.
      else if  (i_GANSO_SUM > 14000000)  and (i_GANSO_SUM <= 28000000)  then
       begin
        if(tsa_ROLD_SPRT >= 1) then //8세 이상 20세 이하 자녀가 1명이라도 존재하면
          begin
               if(tsa_ROLD_SPRT = 1) then
                begin
                   tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1397000+ Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) - 12500 ;
                end
               else if(tsa_ROLD_SPRT = 2) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1397000+ Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) - 29160 ;
                end
                else if(tsa_ROLD_SPRT >= 3) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1397000+ Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) - 29160 - ((tsa_ROLD_SPRT-2) * 25000);
                end;
          end
        else
        begin
         tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1397000+ Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) ;
        end ;
       end
         //5-3
      else if  (i_GANSO_SUM > 28000000)  and (i_GANSO_SUM <= 30000000)  then
       begin
         if(tsa_ROLD_SPRT >= 1) then //8세 이상 20세 이하 자녀가 1명이라도 존재하면
          begin
                if(tsa_ROLD_SPRT = 1) then
                begin
                   tmo_PY_GATAX_C := tmo_PY_GATAX_C + 6610600+ Trunc(((i_GANSO_SUM -28000000) * 0.98) * 0.40) - 12500 ;
                end
               else if(tsa_ROLD_SPRT = 2) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 6610600+ Trunc(((i_GANSO_SUM -28000000) * 0.98) * 0.40) - 29160 ;
                end
                else if(tsa_ROLD_SPRT >= 3) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 6610600+ Trunc(((i_GANSO_SUM -28000000) * 0.98) * 0.40) - 29160 - ((tsa_ROLD_SPRT-2) * 25000);
                end;
          end
         else
         begin
          tmo_PY_GATAX_C := tmo_PY_GATAX_C + 6610600+ Trunc(((i_GANSO_SUM -28000000) * 0.98) * 0.40) ;
         end ;
       end
         //5-4
      else if  (i_GANSO_SUM > 30000000)  and (i_GANSO_SUM <= 45000000)  then
       begin
        if(tsa_ROLD_SPRT >= 1) then //8세 이상 20세 이하 자녀가 1명이라도 존재하면
         begin
             if(tsa_ROLD_SPRT = 1) then
                begin
                   tmo_PY_GATAX_C := tmo_PY_GATAX_C + 7394600+ Trunc((i_GANSO_SUM -30000000) * 0.40) - 12500 ;
                end
               else if(tsa_ROLD_SPRT = 2) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 7394600+ Trunc((i_GANSO_SUM -30000000) * 0.40) - 29160 ;
                end
                else if(tsa_ROLD_SPRT >= 3) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 7394600+ Trunc((i_GANSO_SUM -30000000) * 0.40) - 29160 - ((tsa_ROLD_SPRT-2) * 25000);
                end;
         end
        else
        begin
          tmo_PY_GATAX_C := tmo_PY_GATAX_C + 7394600+ Trunc((i_GANSO_SUM -30000000) * 0.40) ;
        end;
       end
         //5-5.
      else if  (i_GANSO_SUM > 45000000)  and (i_GANSO_SUM <= 87000000) then
       begin
         if(tsa_ROLD_SPRT >= 1) then //8세 이상 20세 이하 자녀가 1명이라도 존재하면
          begin
             if(tsa_ROLD_SPRT = 1) then
                begin
                   tmo_PY_GATAX_C := tmo_PY_GATAX_C + 13394600+ Trunc((i_GANSO_SUM -45000000) * 0.42) - 12500 ;
                end
               else if(tsa_ROLD_SPRT = 2) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 13394600+ Trunc((i_GANSO_SUM -45000000) * 0.42) - 29160 ;
                end
                else if(tsa_ROLD_SPRT >= 3) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 13394600+ Trunc((i_GANSO_SUM -45000000) * 0.42) - 29160 - ((tsa_ROLD_SPRT-2) * 25000);
                end;
          end
         else
         begin
          tmo_PY_GATAX_C := tmo_PY_GATAX_C + 13394600+ Trunc((i_GANSO_SUM -45000000) * 0.42) ;
         end;

       end   //5-6
       else if (i_GANSO_SUM > 87000000) then
       begin
         if(tsa_ROLD_SPRT >= 1) then //8세 이상 20세 이하 자녀가 1명이라도 존재하면
          begin
              if(tsa_ROLD_SPRT = 1) then
                begin
                   tmo_PY_GATAX_C := tmo_PY_GATAX_C + 31034600+ Trunc((i_GANSO_SUM -87000000) * 0.45) - 12500 ;
                end
               else if(tsa_ROLD_SPRT = 2) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 31034600+ Trunc((i_GANSO_SUM -87000000) * 0.45) - 29160 ;
                end
                else if(tsa_ROLD_SPRT >= 3) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C + 31034600+ Trunc((i_GANSO_SUM -87000000) * 0.45) - 29160 - ((tsa_ROLD_SPRT-2) * 25000);
                end;
          end
         else
         begin
          tmo_PY_GATAX_C := tmo_PY_GATAX_C + 31034600+ Trunc((i_GANSO_SUM -87000000) * 0.45) ;
         end;

       end
      else
       begin
        if(tsa_ROLD_SPRT >= 1) then //8세 이상 20세 이하 자녀가 1명이라도 존재하면
         begin
            if(tsa_ROLD_SPRT = 1) then
                begin
                   tmo_PY_GATAX_C := tmo_PY_GATAX_C - 12500 ;
                end
               else if(tsa_ROLD_SPRT = 2) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C  - 29160 ;
                end
                else if(tsa_ROLD_SPRT >= 3) then
                begin
                    tmo_PY_GATAX_C := tmo_PY_GATAX_C - 29160 - ((tsa_ROLD_SPRT-2) * 25000);
                end;
         end
        else
        begin
         tmo_PY_GATAX_C := tmo_PY_GATAX_C ;
        end;

       end;
  END ;
   // 2021.01.11, 2020년 3월에 공지된 간이세액표를 2021년 1월에 오성진 샘이 반영 요청
   // 시행일자는 2021년 1월 24일 이후 급여부터 반영해 달라고 함. ~ End

  {ELSE
  BEGIN
   // 2023.09.01 김수민 선생님 변경 요청
   //5.  천만원(10,000,000) 초과 한 경우
   //5-1. 천만원초과 천사백만원 이하  (10,000,000 초과  14,000,000이하)
   //     (10,000,000원인 경우의 해당 세액) + (10,000,000원을 초과하는 금액 중 98%를 곱한 금액의 35% 상당액) +25,000원
   //5-2. 천사백만원 초과  (14,000,000초과)   이천팔백만원이하 (28,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (1,372,000원)+ (14,000,000원을 초과하는 금액 중 98%를 곱한 금액의 38% 상당액)
   //5-3. 이천팔백만원초과 (28,000,000초과) 삼천만원 이하 (30,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (6,585,600원)+ (28,000,000원을 초과하는 금액 중 98%를 곱한 금액의 40% 상당액)
   //5-4. 삼천만원초과 (30,000,000초과) 사천오백만원 이하 (45,000,000이하)
   //     (10,000,000원인 경우의 해당세액) + (7,385,600원)+ (30,000,000원을 초과하는 금액의 40% 상당액)
   //5-5. 사천오백만원 초과 (45,000,000초과)
   //     (10,000,000원인 경우의 해당세액) + (13,385,600원)+ (45,000,000원을 초과하 금액의 42% 상당액)

         //5-1.
      if  (i_GANSO_SUM > 10000000) and (i_GANSO_SUM <= 14000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + Trunc(((i_GANSO_SUM -10000000) * 0.98) * 0.35) + 25000 ;
       end
         //5-2.
      else if  (i_GANSO_SUM > 14000000)  and (i_GANSO_SUM <= 28000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 1397000+ Trunc(((i_GANSO_SUM -14000000) * 0.98) * 0.38) ;
       end
         //5-3
      else if  (i_GANSO_SUM > 28000000)  and (i_GANSO_SUM <= 30000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 6610600+ Trunc(((i_GANSO_SUM -28000000) * 0.98) * 0.40) ;
       end
         //5-4
      else if  (i_GANSO_SUM > 30000000)  and (i_GANSO_SUM <= 45000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 7394600+ Trunc((i_GANSO_SUM -30000000) * 0.40) ;
       end
         //5-5.
      else if  (i_GANSO_SUM > 45000000)  and (i_GANSO_SUM <= 87000000)  then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 13394600+ Trunc((i_GANSO_SUM -45000000) * 0.42) ;
       end
         //5-5.
      else if  (i_GANSO_SUM > 87000000)   then
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C + 31034600+ Trunc((i_GANSO_SUM -87000000) * 0.45) ;
       end
      else
       begin
       tmo_PY_GATAX_C := tmo_PY_GATAX_C ;
       end;
  END ;
   // 2021.01.11, 2020년 3월에 공지된 간이세액표를 2021년 1월에 오성진 샘이 반영 요청
   // 시행일자는 2021년 1월 24일 이후 급여부터 반영해 달라고 함. ~ End
  }



   //6.주민세를 구한다. 소득세의 10%
    //   tmo_PY_RES_TAX     := cut_10(Trunc(tmo_PY_GATAX_C * 0.1));
   //7.소득세를 원단위 절사해준다.
       tmo_PY_GATAX_C      := cut_10(tmo_PY_GATAX_C);

//2013.09.10 간이세액 테이블(GBTAXGASE)에서 해당 소득세를 갖고오는 로직 -end
//*****************************************************************************//
     Result :=  tmo_PY_GATAX_C;

     MsgListBox.Items.Add('( ' + tsa_ID + ' ) 산출세액 : ' + FormatFloat('#,###', Result));
     MsgListBox.Repaint;


end;

//2013.09.10-end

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
            sSql := 'select YR_FMONY,            ' +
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
                wADOQuery.Destroy;
            end;
        except
            on E: Exception do
            begin
                wADOQuery.Destroy;
            end;
        end;
    end;
    if tax_TAX_RATE <> 0 then
        i_return := cut_10(Trunc(i_NTMP1 * (tax_TAX_RATE / 100)));
    if tax_TAX_NUJIN <> 0 then
        i_return := cut_10(i_return - tax_TAX_NUJIN);

    MsgListBox.Items.Add('( ' + tsa_ID + ' ) 산출세액 : ' + FormatFloat('#,###', i_return));
    MsgListBox.Repaint;
    i_return := Round(i_return / 12);
    Result := i_return;
end;


{*----------------------------------------------------------------------------*
 *                급여계산 실적 저장                                          *
 *----------------------------------------------------------------------------*}

function fn_update_tax(): Integer;
begin
    Result := update_tax_gbmosalt(); //*     월별급여/상여 table              */
end;

{*----------------------------------------------------------------------------*
 *     세금계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*}

function update_tax_gbmosalt(): Integer;
var
    i_return: Integer;
    wADOQuery: TADOQuery;
    sSql: string;
    wRc: Integer;
begin
    Result := 0;

    i_return := 0;
    sSql := 'UPDATE   GBMOSALT  SET                                       ' +
            '    PY_GATAX        =  ' + IntToStr(tmo_PY_GATAX) + '     ,  ' + //*      급여갑근세            */
            '    PY_TAX_D        =  ' + IntToStr(tmo_PY_TAX_D) + '     ,  ' + //*      급여세액공제          */
            '    PY_FUND_MN      =  ' + IntToStr(tmo_PY_FUND_MN) + '   ,  ' + //*      급여기금출연금        */
            '    PY_GATAX_C      =  ' + IntToStr(tmo_PY_GATAX_C) + '   ,  ' + //*      갑근세징수액          */
            '    PY_RES_TAX      =  ' + IntToStr(tmo_PY_RES_TAX) + '   ,  ' + //*      급여주민세            */
            '    BNS_GATAX       =  ' + IntToStr(tmo_BNS_GATAX) + '    ,  ' + //*      상여갑근세            */
            '    BNS_TAX_D       =  ' + IntToStr(tmo_BNS_TAX_D) + '    ,  ' + //*      상여세액공제          */
            '    BNS_FUND_MN     =  ' + IntToStr(tmo_BNS_FUND_MN) + '  ,  ' + //*      상여기금출연          */
            '    BNS_GATAX_C     =  ' + IntToStr(tmo_BNS_GATAX_C) + '  ,  ' + //*      상여갑근세징수        */
            '    BNS_RES_TAX     =  ' + IntToStr(tmo_BNS_RES_TAX) + '  ,  ' + //*      상여주민세            */
            '    RURAL_TAX       =  ' + IntToStr(tmo_RURAL_TAX) + '    ,  ' + //*      농어촌특별세          */
            '    EXEMPT          =  ' + IntToStr(tmo_EXEMPT) + '       ,  ' + //*      비과세                */
            '    NPEN_MONY       =  ' + IntToStr(tmo_NPEN_MONY) + '    ,  ' + //*      국민연금              */

            // 세금계산전에 일괄등록하고 있어 해당 항목 제외
            // 2022.07.12 김은성 요청
            //'    EMP_INS         =  ' + IntToStr(tmo_EMP_INS) + '      ,  ' + //*      고용보험              */

            '    INDI_INS        =  ' + IntToStr(tmo_INDI_INS) + '     ,  ' + //*      산재보험              */
            '    D_MONY_SUM      =  ' + IntToStr(tmo_D_MONY_SUM) + '   ,  ' + //*      공제액계              */
            '    PY_T_SUM        =  ' + IntToStr(tmo_PY_T_SUM) + '     ,  ' + //*      급여총액              */
            '    NETINCOM        =  ' + IntToStr(tmo_NETINCOM) + '     ,  ' + //*      실수령액              */
            '    CREDIT_FS       =  ' + IntToStr(tmo_CREDIT_FS) + '    ,  ' + //*      채권가압류            */
            '    RETCOM_D_MN     =  ' + IntToStr(tmo_RETCOM_D_MN) + '  ,  ' + //*      연말정산결정세액      */
            '    RETCOM_ALW      =  ' + IntToStr(tmo_RETCOM_ALW) + '   ,  ' + //*      연말정산결정세액      */
            '    CON_TRT_ALW     =  ' + IntToStr(tmo_CON_TRT_ALW) + '  ,  ' + //*      연말정산결정세액      */
            '    EM_DANG_ALW     =  ' + IntToStr(tmo_EM_DANG_ALW) + '  ,  ' + //*      연말정산결정세액      */
            '    IM_DANG_ALW     =  ' + IntToStr(tmo_IM_DANG_ALW) + '  ,  ' + //*      연말정산결정세액      */
            '    EDIT_DT         =  CONVERT(CHAR(8),getdate() ,112)  , ' + //*      수정일                  */
            '    EDIT_ID         =  ''' + ID_WK + '''    ' + //*      수정자                  */
            'where PY_DT         =  ''' + PAY_DT + '''    ' +
            '  and PY_CD         =  ''' + PAY_CD + '''    ' +
            '  and HOSPI_CLS     =  ''1''                 ' +
            '  and JOBTYPE1_CD   =  ''' + JOBTYPE1_CD + ''' ' +
            '  and ID            =  ''' + tsa_ID + '''  ';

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

function fn_get_bns_tax(): Integer;
const
  WORKINYEAR = 12;
var
  tmADOQuery        : TADOQuery;
  tmp_GTAX, tmp_PSUM: LongInt;
  tmp_MSal          : LongInt;
  WorkInYear_MM     : Integer;
  tmp_NOREST, tmp_WFARE, tmp_BNS: LongInt;

begin
   Result := 0;
   tmADOQuery := TADOQuery.Create(Application);
   tmADOQuery.Connection := GBDMS.ADOConnection1;

   tmp_GTAX   := 0;
   tmp_PSUM   := 0;
   tmp_NOREST := 0;
   tmp_WFARE  := 0;
   tmp_BNS    := 0;
   tmp_MSal   := 0;
   WorkInYear_MM := 0;

   with tmADOQuery do
   begin
      try
          Sql.Clear;
          Sql.BeginUpdate;
       {*-----------------------------------------------------------------------
           월별급여 TABLE을 읽는다.
       -------------------------------------------------------------------------*}
          Sql.ADD('select  /*+ rule */                                     ');
          Sql.ADD('       A.ID                                          ,  '); //*개인번호             */
          Sql.ADD('       MAX(A.IN_HOSPI_DT) IN_HOSPI_DT                ,  '); //*개인번호             */
          Sql.ADD('       SUM(  B.BNS          ) as BNS                 ,  '); //*상여금               */
          Sql.ADD('       SUM(  B.SPC_BNS      ) as SPC_BNS             ,  '); //*특별상여금           */
          Sql.ADD('       SUM(  B.INCNTIV      ) as INCNTIV             ,  '); //*성과급               */
          Sql.ADD('       SUM(  B.PY_GATAX     ) as PY_GATAX            ,  '); //*급여갑근세           */
          Sql.ADD('       SUM(  B.PY_TAX_D     ) as PY_TAX_D            ,  '); //*급여세액공제         */
          Sql.ADD('       SUM(  B.PY_FUND_MN   ) as PY_FUND_MN          ,  '); //*급여기금출연금       */
          Sql.ADD('       SUM(  B.PY_GATAX_C   ) as PY_GATAX_C          ,  '); //*갑근세징수액         */
          Sql.ADD('       SUM(  B.PY_RES_TAX   ) as PY_RES_TAX          ,  '); //*급여주민세           */
          Sql.ADD('       SUM(  B.BNS_GATAX    ) as BNS_GATAX           ,  '); //*상여갑근세           */
          Sql.ADD('       SUM(  B.BNS_TAX_D    ) as BNS_TAX_D           ,  '); //*상여세액공제         */
          Sql.ADD('       SUM(  B.BNS_FUND_MN  ) as BNS_FUND_MN         ,  '); //*상여기금출연         */
          Sql.ADD('       SUM(  B.BNS_GATAX_C  ) as BNS_GATAX_C         ,  '); //*상여갑근세징수       */
          Sql.ADD('       SUM(  B.BNS_RES_TAX  ) as BNS_RES_TAX         ,  '); //*상여주민세           */
          Sql.ADD('       SUM(  B.EXEMPT       ) as EXEMPT              ,  '); //*비과세               */
          Sql.ADD('       SUM(  B.PY_T_SUM     ) as PY_T_SUM            ,  '); //*급여총액             */
          Sql.ADD('       SUM(  B.NOREST_ALW   ) as NOREST_ALW          ,  '); //*연월차수당           */
          Sql.ADD('       SUM(  B.WFARE_ALW    ) as WFARE_ALW           ,  '); //*선택적복지           */
          Sql.ADD('       SUM(  B.PY_T_SUM     ) as PY_T_SUM2           ,  '); //*급여총액             */
          Sql.ADD('       SUM(  B.TVAC_BON     ) as TVAC_BON            ,  '); //*명절휴가비           */
          Sql.ADD('       SUM(  B.STVAC_BON    ) as STVAC_BON              '); //*여름휴가비           */
          Sql.ADD(' from  GBSALBCT A, GBMOSALT B                           ');
          Sql.ADD('where  SUBSTRING(B.PY_DT,1,4)    = ''' + Copy(Trim(PAY_DT),1,4) + '''        ');
          Sql.ADD('  and  B.HOSPI_CLS   = ''1''                            ');
          Sql.ADD('  and  B.JOBTYPE1_CD = ''' + JOBTYPE1_CD + '''          ');
          Sql.ADD('  and  B.ID          = ''' + tsa_ID + '''                   ');
       //* 마감처리되지 않은 DATA들만 계산 */
          Sql.ADD('  and  A.ID = B.ID                        ');
          Sql.ADD('group by A.ID                             ');
       //SQLWriter(wADOQuery);
          Sql.EndUpdate;
          Open;
      except
          on E: Exception do
          begin
              tmADOQuery.Destroy;
              ShowMessage('cursor taxmas error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;

      if RecordCount < 1 then exit;

      tmp_t_PSUM := FieldByName('PY_T_SUM').AsInteger     -
                    ( FieldByName('SPC_BNS').AsInteger    +     // 특별휴가비
                      FieldByName('TVAC_BON').AsInteger   +     // 명절휴가비
                      FieldByName('STVAC_BON').AsInteger  +     // 여름휴가비
                      FieldByName('INCNTIV').AsInteger    +
                      tmo_WFARE_ALW                       +
                      tmo_NOREST_ALW                      +
                      tmo_BNS);


      MsgListBox.Items.Add('( ' + tsa_ID + ' ) 지급된총급여액 : ' + FormatFloat('#,###', tmp_t_PSUM));
      MsgListBox.Repaint;
      LogWrite(TraceValue, 'gbx_p_ja_01', '( ' + tsa_ID + ' ) 지급된총급여액 : ' + FormatFloat('#,###', tmp_t_PSUM));

      tmp_p_GTAX := tmo_PY_GATAX_C + FieldByName('PY_GATAX_C').AsInteger;

      MsgListBox.Items.Add('( ' + tsa_ID + ' ) 지급된총갑근세액 : ' + FormatFloat('#,###', tmp_p_GTAX));
      MsgListBox.Repaint;
      LogWrite(TraceValue, 'gbx_p_ja_01', '( ' + tsa_ID + ' ) 지급된총갑근세액 : ' + FormatFloat('#,###', tmp_p_GTAX));

      if Copy(FieldByName('IN_HOSPI_DT').AsString,1,4) = Copy(PAY_DT,1,4) then
         WorkInYear_MM := get_Sal_Cnt() //급여나간 갯수로 나눔 //WorkInYear_MM := 12 - StrToIntDef(Copy(IN_HOSPI_DT, 5, 2),1) + 1;
      else
         WorkInYear_MM := 12;

      if tmo_NOREST_ALW > 0 then
         tmp_NOREST := Trunc(tmo_NOREST_ALW / WORKINYEAR);

      if tmo_WFARE_ALW > 0 then
         tmp_WFARE  := Trunc(tmo_WFARE_ALW / WORKINYEAR);

      if tmo_BNS > 0 then
         tmp_BNS    := Trunc(tmo_BNS / WorkInYear_MM);


      tmp_MSal   := Trunc(tmp_t_PSUM / WorkInYear_MM);

      tmp_MSal := tmp_MSal + tmp_NOREST + tmp_WFARE + tmp_BNS;


      MsgListBox.Items.Add('( ' + tsa_ID + ' ) 월평균급여 : ' + FormatFloat('#,###', tmp_MSal));
      MsgListBox.Repaint;
      LogWrite(TraceValue, 'gbx_p_ja_01', '( ' + tsa_ID + ' ) 월평균급여 : ' + FormatFloat('#,###', tmp_MSal));


      tmp_GTAX   := (fn_get_taxrate_ja(tmp_MSal)*WorkInYear_MM) - (tmo_PY_GATAX_C + FieldByName('PY_GATAX_C').AsInteger);

      MsgListBox.Items.Add('( ' + tsa_ID + ' ) 갑근세액 : ' + FormatFloat('#,###', tmp_GTAX));
      MsgListBox.Repaint;
      LogWrite(TraceValue, 'gbx_p_ja_01', '( ' + tsa_ID + ' ) 갑근세액 : ' + FormatFloat('#,###', tmp_GTAX));
      if tmp_GTAX < 0 then
         tmp_GTAX := 0;

      Result := tmp_GTAX;

   end;
end;

function get_Sal_Cnt(): Integer;
const
   SM_SAL_DAY = '10';
   GN_SAL_DAY = '25';

var
  tmADOQuery        : TADOQuery;
begin
   Result := 1;
   tmADOQuery := TADOQuery.Create(Application);
   tmADOQuery.Connection := GBDMS.ADOConnection1;

   with tmADOQuery do
   begin
      try
          Sql.Clear;
          Sql.BeginUpdate;
       {*-----------------------------------------------------------------------
           월별급여 TABLE을 읽는다.
       -------------------------------------------------------------------------*}
          Sql.ADD('select  /*+ rule */                                                                  ');
          Sql.ADD('       COUNT(PY_DT)   SALCNT                                                         '); //*개인번호             */
          Sql.ADD(' from  GBMOSALT                                                                      ');
          Sql.ADD('where  SUBSTRING(PY_DT,1,4)    = ''' + Copy(Trim(PAY_DT),1,4) + '''                  ');
          Sql.ADD('  and  HOSPI_CLS        = ''1''                                                      ');
          Sql.ADD('  and  ((JOBTYPE1_CD    = ''1'' AND SUBSTRING(PY_DT,7,2) = ''' + GN_SAL_DAY + ''')   ');
          Sql.ADD('        OR (JOBTYPE1_CD = ''6'' AND SUBSTRING(PY_DT,7,2) = ''' + SM_SAL_DAY + '''))  ');
          Sql.ADD('  and  ID               = ''' + tsa_ID + '''                                         ');

       //SQLWriter(wADOQuery);
          Sql.EndUpdate;
          Open;

          if RecordCount < 1 then
             exit;

          Result := FieldByName('SALCNT').AsInteger;
      except
          on E: Exception do
          begin
              tmADOQuery.Destroy;
              ShowMessage('select salcnt error' + #13#10 + '[' + E.Message + ']');
              Exit;
          end;
      end;
   end;
end;

end.
{*============================================================================*/
/*-------      세  금  계  산  프  로  그  램    E  N  D  !          ---------*/
/*============================================================================*}

