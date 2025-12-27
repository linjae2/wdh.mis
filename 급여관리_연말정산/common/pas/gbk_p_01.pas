{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 기타처리                                            |
|    3. PROGRAM    명  : 월급여 세금계산용 기타처리                          |
|    4. PROGRAM    ID  : gbk_p_01.pc                                         |
|    5. 작   성    일  : 1999.09.03              작 성 자 : 권혁준           |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbk_p_02.def                             |
|    9. 수         정  : 1999.09.03 세법 변경으로 인해 차액분 산출 하여서    |
|                        세금정산차액테이블에 저장한다.                      |
*****************************************************************************/}
unit gbk_p_01;

interface


uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;


var
     ID_WK          : String;    //*  급여작업자 개인번호       */

     PAY_YYYY       : String;    //*  급여작업년    YYYY        */
     PAY_YM         : String;    //*  급여작업년월  YYYYMM      */
     PAY_MM         : String;    //*  급여작업월    MM          */
     PAY_DT         : String;    //*  급여지급일                */
     PAY_CD         : String;    //*  지급코드 '1'로 잠정       */
     m_Item_List    : TStringList;

     JOBTYPE1_CD    : String;    //*  대분류 직종코드           */
     ID_CALC        : String;    //*  세금계산 개인번호         */

     c_CTMP1        : String;    //* TEMP VARIABLE 1            */
     c_CTMP2        : String;    //* TEMP VARIABLE 2            */

     i_NTMP1        : Double;        //*  interger temp             */
     i_NTMP2        : Double;        //*  interger temp             */
     i_NTMP_TOTBONG  : Double;       //*  급여소득 산정용 변수      */
     i_TOTAL_SANG   : Double;        //* 상여 세금계산용 */

     i_yp_sang      : Double;        //* 상여 세금계산용 */
     i_gn_sang      : Double;        //* 상여 세금계산용 */
     i_gwapyo_sang  : Double;        //* 상여 세금계산용 */

     i_CALC_CNT     : Integer;       //* 급여계산작업 인원체크 변수 - 전체삭제,부분삭제시 필요 */

     i_exist_month  : Double;

     tem_PY_GATAX_C : Double;
     tem_PY_RES_TAX : Double;

     tke_OLD_PY_GTAX  : Double;
     tke_OLD_PY_JTAX  : Double;
     tke_OLD_PY_TAX_SUM  : Double;
     tke_NEW_PY_GTAX  : Double;
     tke_NEW_PY_JTAX  : Double;
     tke_NEW_PY_TAX_SUM   : Double;
     tke_PY_GTAX_GAP  : Double;
     tke_PY_JTAX_GAP  : Double;
     tke_PY_GAP_SUM   : Double;

     TAX_BASE  : Array[0..7] of Double;                 ///*  제반공제 한도액           */
     MsgString  : String;
     Function  gbk_calc01_proc( ipay_dt     ,
                                ipay_cd     ,
                                ijobtype1_cd,
                                ROW_CNT     : String;
                                ITEM_LIST   : TStringList;
                                iid_wk      : String ) : Double;

     Function get_fix_dedmn2 : Boolean;
     Function calc_month_tax2 : Double;
     Function clear_total_gbktempt : Boolean;
     Function  fn_get_exist_gbmosalt : double;
     Procedure fn_calc_tax2;
     Function fn_insert_gbktempt : Boolean;
     Function fn_get_gnsogj2( amt : Double ) : Double;
     Function  fn_get_taxrate2( amt : double ) : Double;
     Function  fn_get_gigum2 : double;
     Function get_last_pay_working_day : Boolean;
{#define   GNRO_MAX      TAX_BASE[0]     /*  근로소득      공제한도액  */
#define   GNRO_BASE     TAX_BASE[1]     /*  근로소득      공제기준액  */
#define   BASE_GJ       TAX_BASE[2]     /*  기초          공제액      */
#define   WIFE_GJ       TAX_BASE[3]     /*  배우자        공제액      */
#define   FMLY_GJ       TAX_BASE[4]     /*  부양가족      공제액      */
#define   SOSU_GJ       TAX_BASE[5]     /*  소수공제자 추가 공제액    */
#define   SPEC_GJ       TAX_BASE[6]     /*  표준(특별)    공제액      */}


implementation

uses mUtils, GBDMT;


{/*----------------------------------------------------------------------------*
     MAIN  MODULE - 세금차액 계산
 *----------------------------------------------------------------------------*/}
Function  gbk_calc01_proc( ipay_dt     ,
                           ipay_cd     ,
                           ijobtype1_cd,
                           ROW_CNT     : String;
                           ITEM_LIST   : TStringList;
                           iid_wk      : String ) : Double;
var
     i, count : Integer;
     fail_sum : Double;
     errormsg : String;
begin
     fail_sum := 0;
 
     i_CALC_CNT := 0; ///* 부분계산인지 전체계산인지 건수를 확인하기 위해 초기화 */

     PAY_DT  :=  ipay_dt;
     PAY_CD  :=  ipay_cd;
     JOBTYPE1_CD :=  ijobtype1_cd;
     ID_WK   :=  iid_wk;
     m_Item_List := ITEM_LIST;

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query1.LockType :=  ltBatchOptimistic;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType :=  ltBatchOptimistic;

     ///* 급여작업/기준일, 근태기준일을 구한다. */
     if ( get_last_pay_working_day = False ) then
         errormsg := '<0002. 급여작업/기준일, 근태기준일 읽기 error> ';

     ///* 월급여 공제기준금액들을 구한다.   */
     if ( get_fix_dedmn2() = False ) then
         errormsg := '<0001. 기준금액 읽기 error> ';

     count := StrtoInt(ROW_CNT);


     if ( count > 0  ) then ///**일부 세금계산**/
     begin
          ///* 개인번호 갯수 만큼 루프를 돌린다 */
          for i := 0 to m_Item_List.Count - 1 do
          begin
               ID_CALC  := '';      ///*    개인번호 clear      */
               ID_CALC :=  Trim(m_Item_List.Strings[i]);
               ///******************************************************************
               //*  세금계산 MAIN 모듈                                             *
               //*******************************************************************/
               i_CALC_CNT := count; ///*부분계산이면 i_CALC_CNT가 0보다 커진다.*/

               fail_sum := calc_month_tax2;
          end;
     end
     else ///**전체 세금계산**/
     begin
          ID_CALC := '';      ///*    개인번호 clear      */

          clear_total_gbktempt;

          fail_sum := calc_month_tax2;
     end;

     errormsg :=  Floattostr(fail_sum) + ' 건 저장 실패';
     Query2.Close;
     Query2.Free;
     Query1.Close;
     Query1.Free;
     Result := fail_sum;
end;


{*----------------------------------------------------------------------------*
 *     최종 급여작업일, 급여작업일을 구한다. ( 전역변수에 보관 )              *
 *----------------------------------------------------------------------------*}
Function get_last_pay_working_day : Boolean;
var
  wRc : Integer;
  sSql : String;
begin

  Result := False;

  With Query2 do
  begin
    Sql.Clear;
    sSql := 'SELECT SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, '''+PAY_DT+'''),112),1,4),                 '+   // 급여지급 년           PAY_YYYY
            'SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, '''+PAY_DT+'''),112),1,6),                        '+   // 급여지급 년월         PAY_YM
            'SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, '''+PAY_DT+'''),112),5,2),                        '+   // 급여지급 월           PAY_MM
            'SUBSTRING(CONVERT(CHAR(8),CONVERT(DATE, '''+PAY_DT+'''),112),1,6) ||  ''01'',                '+   // 급여지급월 1일        FPAY_DT
            'CONVERT(CHAR(8),dateadd(day,-1,convert(char(8),dateadd(month,1,                    '+
            '                   convert(char(8),CONVERT(DATE,SUBSTRING(CONVERT(CHAR(8),         '+
            '                    CONVERT(DATE, '''+PAY_DT+'''),112),1,6) ||  ''01''),112)),112)),112),    '+   // 급여지급월 마지막 일  TPAY_DT
            'SUBSTRING(CONVERT(CHAR(8),dateadd(month,-1,                                        '+
            '                    '''+PAY_DT+'''),112),1,6) ||  ''01'',                                    '+      // 급여지급전월 1일      FWORK_DT
            'CONVERT(CHAR(8),DATEADD(DAY,-1,SUBSTRING('''+PAY_DT+''',1,6) ||  ''01''),112),               '+   // 급여지급전월 마지막 일 TWORK_DT
            'SUBSTRING(CONVERT(CHAR(8),dateadd(month,1,                                         '+
            '                    '''+PAY_DT+'''),112),1,6) ||  ''01'',                                    '+      // 급여지급다음월 1일      FNEPAY_DT
            'CONVERT(CHAR(8),dateadd(day,-1,convert(char(8),dateadd(month,2,                    '+
            '                    convert(char(8),CONVERT(DATE,SUBSTRING(CONVERT(CHAR(8),        '+
            '                    CONVERT(DATE, '''+PAY_DT+'''),112),1,6) ||  ''01''),112)),112)),112),    '+   // 급여지급다음월 마지막 일 TNEPAY_DT
            'SUBSTRING(CONVERT(CHAR(8),DATEADD(MONTH,-1,                                        '+
            '                    SUBSTRING('''+PAY_DT+''',1,6) ||  ''01''),112),1,6),                     '+   // 급여 전월             PAY_YM_1
            'SUBSTRING(CONVERT(CHAR(8),DATEADD(MONTH,-2,                                        '+
            '                    SUBSTRING('''+PAY_DT+''',1,6) ||  ''01''),112),1,6)                      ';   // 급여 전전월           PAY_YM_2
    Sql.Add(sSql);
    try
      Open;
    except
        on E: Exception do
        begin
           ShowMessage('최종 급여작업일, 급여작업일구하기 오류입니다.' +#13#10+ '[' + E.Message + ']');
           Exit;
        end;
    end;

    Result := True;
  end;
end;

{/*----------------------------------------------------------------------------*
 *  개인별로 당월 실적이 있으면 db에 있는 자료를 지운다.                      *
 *----------------------------------------------------------------------------*/}
Function clear_person_gbktempt : Boolean;
begin
     Try
          with Query2 do
          begin
               Sql.Clear;
               Sql.Add('  DELETE   GBKTEMPT   ');
               Sql.Add('   WHERE   PY_DT    =  ' + '''' + Trim(PAY_DT) + ''' ');
               Sql.Add('     AND   ID       =  ' + '''' + Trim(Query1.FieldByName('tsa_ID').AsString) + '''');
               ExecSql;
               MsgString :=  'GBKTEMPT DELETE , PAY_DT = ' + PAY_DT + ', PAY_CD = ' + PAY_CD + 'ID = ' + Query1.FieldByName('tsa_ID').AsString;
               Result := True;
          end;
     Except
      on E: Exception  do
      begin
          MsgString :=  'GBKTEMPT DELETE ERROR , PAY_DT = ' + PAY_DT + ', PAY_CD = ' + PAY_CD + 'ID = ' + Query1.FieldByName('tsa_ID').AsString;
          Result := False;
      end;
     end;
end;

{/*----------------------------------------------------------------------------*
 *  해당 지급일 전체의  db 자료를 지운다.                                     *
 *----------------------------------------------------------------------------*/}
Function clear_total_gbktempt : Boolean;
begin
     Try
          with Query1 do
          begin
               Sql.Clear;
               sql.Add('  DELETE   GBKTEMPT ');
               sql.Add('  WHERE   SUBSTRING(PY_DT,1,4)    =  SUBSTRING(' + '''' + Trim(PAY_DT) + ''',1,4) ');
               ExecSql;
               Result := True;
          end;
     Except
          on E: Exception  do
          begin
               MsgString :=  '전체 GBKTEMPT DELETE ERROR ';
               Result := False;
          end;
     end;
end;


{/*----------------------------------------------------------------------------*
 *        월급상여 공제기준금액 설정                                          *
 *----------------------------------------------------------------------------*/}
Function get_fix_dedmn2 : Boolean;
var
     i : integer;
begin
     Try
          with Query1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  /*+ ALL_ROWS    */   ');
               Sql.Add('         ITM_LAR_CD           c_CTMP1, ');
               Sql.Add('         ITM_SMA_CD           c_CTMP2, ');
               Sql.Add('         ISNULL(ITM_MN, 0)    i_NTMP1 ');
               Sql.Add('  FROM  GBPYNMMT               ');
               Sql.Add('  WHERE  ITM_LAR_CD  = ''E1''  ');
               Sql.Add('  ORDER BY 1,2                 ');
               Open;
          end;
     Except
          on E: Exception  do
          begin
               MsgString :=  '공제운영,공제기준액 오류';
               Result := False;
          end;
     end;
      if Query1.RecordCount > 0 then
      begin
          While Not Query1.Eof do
          begin
               i := 0;

               i := StrToInt(Query1.FieldValues['c_CTMP2']);
               TAX_BASE[i] := Query1.FieldValues['i_NTMP1'] ;
               Query1.Next;
          end;
      end;
      Result := True;
end;

{/*----------------------------------------------------------------------------*
 *    계산                                                                *
 *----------------------------------------------------------------------------*/}
Function calc_month_tax2 : Double;
var
     fail_cnt : Double;
begin
     fail_cnt := 0;

     ///*-----------------------------------------------------------------------
     //     년별급여 TABLE을 읽는다.
     //-------------------------------------------------------------------------*/
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  /*+ rule */   ');
          Sql.Add('         B.ID              tsa_ID                     ,      /*개인번호             */ ');
          Sql.Add('         A.JOBTYPE_CD      tsa_JOBTYPE_CD             ,      /*직종코드             */ ');
          Sql.Add('         A.JOBTYPE1_CD     tsa_JOBTYPE1_CD            ,      /*대분직종-파트        */ ');
          Sql.Add('         A.SPSE            tsa_SPSE                   ,      /*배우자               */ ');
          Sql.Add('         A.DTAX_SPRT       tsa_DTAX_SPRT              ,      /*세공제 부양가족      */ ');
          Sql.Add('         B.PYMT_HUND       tmo_PYMT_HUND               ,      /*본봉100%             */');
          Sql.Add('         B.PYMT_BON        tmo_PYMT_BON                ,      /*본봉                 */');
          Sql.Add('         B.DUTY_ALW        tmo_DUTY_ALW                ,      /*직책수당             */');
          Sql.Add('         B.JOB_ALW         tmo_JOB_ALW                 ,      /*직무수당             */');
          Sql.Add('         B.TRT_ALW         tmo_TRT_ALW                 ,      /*진료수당             */');
          Sql.Add('         B.PRTRT_ALW       tmo_PRTRT_ALW               ,      /*지정진료수당         */');
          Sql.Add('         B.TECH_ALW        tmo_TECH_ALW                ,      /*기술수당             */');
          Sql.Add('         B.MNTR_ALW        tmo_MNTR_ALW                ,      /*출납수당             */');
          Sql.Add('         B.SPEC_ALW        tmo_SPEC_ALW                ,      /*별정수당             */');
          Sql.Add('         B.AUDT_ALW        tmo_AUDT_ALW                ,      /*감사수당             */');
          Sql.Add('         B.SEC_ALW         tmo_SEC_ALW                 ,      /*비서수당             */');
          Sql.Add('         B.LDR_ALW         tmo_LDR_ALW                 ,      /*반장수당             */');
          Sql.Add('         B.FXMN_ALW        tmo_FXMN_ALW                ,      /*정액수당             */');
          Sql.Add('         B.LTERM_ALW       tmo_LTERM_ALW               ,      /*장기근속수당         */');
          Sql.Add('         B.LVSPRT_ALW      tmo_LVSPRT_ALW              ,      /*가계보조수당         */');
          Sql.Add('         B.MEAL_SPRT_M     tmo_MEAL_SPRT_M             ,      /*급식보조비           */');
          Sql.Add('         B.TRAF_SPRT_M     tmo_TRAF_SPRT_M             ,      /*교통보조비           */');
          Sql.Add('         B.FAMLY_ALW       tmo_FAMLY_ALW               ,      /*가족수당             */');
          Sql.Add('         B.DNGR_ALW        tmo_DNGR_ALW                ,      /*위험수당             */');
          Sql.Add('         B.DWOO_ALW        tmo_DWOO_ALW                ,      /*대우수당             */');
          Sql.Add('         B.OTH1_ALW        tmo_OTH1_ALW                ,      /*기타수당1            */');
          Sql.Add('         B.OTH2_ALW        tmo_OTH2_ALW                ,      /*기타수당2            */');
          Sql.Add('         B.OTH3_ALW        tmo_OTH3_ALW                ,      /*기타수당3            */');
          Sql.Add('         B.OTHER_PY1       tmo_OTHER_PY1               ,      /*기타지급1            */');
          Sql.Add('         B.OTHER_PY2       tmo_OTHER_PY2               ,      /*기타지급2            */');
          Sql.Add('         B.TEEN_FEE        tmo_TEEN_FEE                ,      /*중고학자금           */');
          Sql.Add('         B.UNIV_SPRT       tmo_UNIV_SPRT               ,      /*대학학비보조         */');
          Sql.Add('         B.PRMT_ALW        tmo_PRMT_ALW                ,      /*업무보조비           */');
          Sql.Add('         B.HOLI_ALW        tmo_HOLI_ALW                ,      /*휴일근무수당         */');
          Sql.Add('         B.OT_ALW          tmo_OT_ALW                  ,      /*시간외수당           */');
          Sql.Add('         B.NGT_ALW         tmo_NGT_ALW                 ,      /*야간근무수당         */');
          Sql.Add('         B.NNGT_ALW        tmo_NNGT_ALW                ,      /*통상야근수당         */');
          Sql.Add('         B.PTM_PTMPY       tmo_PTM_PTMPY               ,      /*시간제시간급         */');
          Sql.Add('         B.PTM_OTPY        tmo_PTM_OTPY                ,      /*시간제ＯＴ수당       */');
          Sql.Add('         B.BNS             tmo_BNS                     ,      /*상여금               */');
          Sql.Add('         B.SPC_BNS         tmo_SPC_BNS                 ,      /*특별상여금           */');
          Sql.Add('         B.PTRAIN_MN       tmo_PTRAIN_MN               ,      /*체력단련비           */');
          Sql.Add('         B.ATT_ALW         tmo_ATT_ALW                 ,      /*정근수당             */');
          Sql.Add('         B.INCNTIV         tmo_INCNTIV                 ,      /*성과급               */');
          Sql.Add('         B.NOREST_ALW      tmo_NOREST_ALW              ,      /*연월차수당           */');
          Sql.Add('         B.PY_GATAX        tmo_PY_GATAX                ,      /*급여갑근세           */');
          Sql.Add('         B.PY_TAX_D        tmo_PY_TAX_D                ,      /*급여세액공제         */');
          Sql.Add('         B.PY_FUND_MN      tmo_PY_FUND_MN              ,      /*급여기금출연금       */');
          Sql.Add('         B.PY_GATAX_C      tmo_PY_GATAX_C              ,      /*갑근세징수액         */');
          Sql.Add('         B.PY_RES_TAX      tmo_PY_RES_TAX              ,      /*급여주민세           */');
          Sql.Add('         B.BNS_GATAX       tmo_BNS_GATAX               ,      /*상여갑근세           */');
          Sql.Add('         B.BNS_TAX_D       tmo_BNS_TAX_D               ,      /*상여세액공제         */');
          Sql.Add('         B.BNS_FUND_MN     tmo_BNS_FUND_MN             ,      /*상여기금출연         */');
          Sql.Add('         B.BNS_GATAX_C     tmo_BNS_GATAX_C             ,      /*상여갑근세징수       */');
          Sql.Add('         B.BNS_RES_TAX     tmo_BNS_RES_TAX             ,      /*상여주민세           */');
          Sql.Add('         B.JAEH_SVG        tmo_JAEH_SVG                ,      /*재형저축             */');
          Sql.Add('         B.WKER_SVG        tmo_WKER_SVG                ,      /*근로자장기저축       */');
          Sql.Add('         B.RURAL_TAX       tmo_RURAL_TAX               ,      /*농어촌특별세         */');
          Sql.Add('         B.EXEMPT          tmo_EXEMPT                  ,      /*비과세               */');
          Sql.Add('         B.TEACH_MN        tmo_TEACH_MN                ,      /*교원공제금           */');
          Sql.Add('         B.TEACH_LND       tmo_TEACH_LND               ,      /*교원공제대출         */');
          Sql.Add('         B.NPEN_MONY       tmo_NPEN_MONY               ,      /*국민연금             */');
          Sql.Add('         B.CAREINS_MN      tmo_CAREINS_MN              ,      /*의료보험료           */');
          Sql.Add('         B.VILBNK_RPY      tmo_VILBNK_RPY              ,      /*마을금고상환         */');
          Sql.Add('         B.UNFEE_DED       tmo_UNFEE_DED               ,      /*노조회비             */');
          Sql.Add('         B.DON_DED         tmo_DON_DED                 ,      /*기숙사비             */');
          Sql.Add('         B.LFUND_DED       tmo_LFUND_DED               ,      /*장기발전기금         */');
          Sql.Add('         B.ASCN_DED        tmo_ASCN_DED                ,      /*간호협회비           */');
          Sql.Add('         B.HAMSU_DED       tmo_HAMSU_DED               ,      /*함수회비             */');
          Sql.Add('         B.PARKI_DED       tmo_PARKI_DED               ,      /*주차요금             */');
          Sql.Add('         B.BNKLN_DED       tmo_BNKLN_DED               ,      /*은행대출상환         */');
          Sql.Add('         B.DONAT_MONY      tmo_DONAT_MONY              ,      /*기부금               */');
          Sql.Add('         B.OTH_TENNIS      tmo_OTH_TENNIS              ,      /*기타테니스           */');
          Sql.Add('         B.OTH_DR          tmo_OTH_DR                  ,      /*기타의국             */');
          Sql.Add('         B.OTH_INLAB       tmo_OTH_INLAB               ,      /*기타내과임상         */');
          Sql.Add('         B.OTH_D_MN1       tmo_OTH_D_MN1               ,      /*기타공제금액1        */');
          Sql.Add('         B.OTH_D_MN2       tmo_OTH_D_MN2               ,      /*기타공제금액2        */');
          Sql.Add('         B.DEPOSIT         tmo_DEPOSIT                 ,      /*정산예치금           */');
          Sql.Add('         B.BOOK_MAGA       tmo_BOOK_MAGA               ,      /*도서잡지대           */');
          Sql.Add('         B.EMP_INS         tmo_EMP_INS                 ,      /*고용보험             */');
          Sql.Add('         B.INDI_INS        tmo_INDI_INS                ,      /*산재보험             */');
          Sql.Add('         B.D_MONY_SUM      tmo_D_MONY_SUM              ,      /*공제액계             */');
          Sql.Add('         B.PY_T_SUM        tmo_PY_T_SUM                ,      /*급여총액             */');
          Sql.Add('         B.NETINCOM        tmo_NETINCOM                ,      /*실수령액             */');
          Sql.Add('         B.CREDIT_FS       tmo_CREDIT_FS               ,      /*채권가압류           */');
          Sql.Add('         B.ONWTCH_MN       tmo_ONWTCH_MN               ,      /*당직비               */');
          Sql.Add('         B.TVAC_BON        tmo_TVAC_BON                ,      /*명절휴가비           */');
          Sql.Add('         B.RSRCH_ALW       tmo_RSRCH_ALW               ,      /*연구보조비           */');
          Sql.Add('         B.NT_TEACH_S      tmo_NT_TEACH_S              ,      /*국고교원보조         */');
          Sql.Add('         B.FX_EDU_S        tmo_FX_EDU_S                ,      /*정액교육지원비       */');
          Sql.Add('         B.TEXT_RSRCH      tmo_TEXT_RSRCH              ,      /*교재연구비           */');
          Sql.Add('         B.PROF_RSRCH      tmo_PROF_RSRCH              ,      /*교수직연구비         */');
          Sql.Add('         B.PROF_DENBN      tmo_PROF_DENBN              ,      /*교수직치과성과급     */');
          Sql.Add('         B.TVAC_WKALW      tmo_TVAC_WKALW              ,      /*명절근무수당         */');
          Sql.Add('         B.SP_C_ALW        tmo_SP_C_ALW                ,      /*별정직책수당         */');
          Sql.Add('         B.SP_P_ALW        tmo_SP_P_ALW                ,      /*별정업무보조수당     */');
          Sql.Add('         B.SP_E_ALW        tmo_SP_E_ALW                ,      /*별정전문직수당       */');
          Sql.Add('         B.NORMAL_SAL      tmo_NORMAL_SAL                     /*통상임금             */');
          Sql.Add('   FROM  GBSALBCT A, GBYSALTT B                               ');
          Sql.Add('  WHERE  B.PY_YR       = SUBSTRING(' + '''' + Trim(PAY_DT) + ''',1,4 )              ');
          Sql.Add('    AND  B.JOBTYPE1_CD = ISNULL( ' + '''' + Trim(JOBTYPE1_CD) + ''', B.JOBTYPE1_CD )');
          Sql.Add('    AND  B.ID = ISNULL( ' + '''' + Trim(ID_CALC) + ''', B.ID )                      ');
          Sql.Add('    AND  A.ID = B.ID                                          ');
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          While Not Query1.Eof do
          begin
               i_exist_month  := 0;
               tem_PY_GATAX_C := 0 ;
               tem_PY_RES_TAX := 0 ;

               tke_OLD_PY_GTAX     := 0  ;
               tke_OLD_PY_JTAX     := 0  ;
               tke_OLD_PY_TAX_SUM  := 0  ;
               tke_NEW_PY_GTAX     := 0  ;
               tke_NEW_PY_JTAX     := 0  ;
               tke_NEW_PY_TAX_SUM  := 0  ;
               tke_PY_GTAX_GAP     := 0  ;
               tke_PY_JTAX_GAP     := 0  ;
               tke_PY_GAP_SUM      := 0  ;

               i_exist_month := fn_get_exist_gbmosalt; ///*개인별로 월별급여갯수를 구한다.*/

               ///* 당월 동일한 급상여실적이 있으면 db에 있는 자료를 지운다.*/
               if ( i_CALC_CNT > 0 ) then ///*부분계산시에만 개인별로 db에 있는 자료를 지운다.*/
               begin
                    clear_person_gbktempt;
               end;

               Query1.Edit;
               fn_calc_tax2;  ///* 세금 계산                        */
               Query1.Post;

               if ( fn_insert_gbktempt = False )  then ////*계산내역 저장. 실패값은 + 시킨다.*/
                   fail_cnt := fail_cnt + 1;

               Query1.Next;
          end;  ///* end of while- 모든 해당직원의 급여를 계산한다. */
     end;
     Result := fail_cnt;
end;


{/*----------------------------------------------------------------------------*
 *    월별 건수를 구한다.                                                     *
*----------------------------------------------------------------------------*/}
Function  fn_get_exist_gbmosalt : double;
begin
     i_NTMP1 := 0;

     with Query2 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT   /*+ rule */        ');
          Sql.Add('           COUNT(ID)  i_NTMP1 ');
          Sql.Add('   FROM   GBMOSALT            ');
          Sql.Add('  WHERE   PY_DT LIKE  SUBSTRING(' + '''' + Trim(PAY_DT) + ''',1,4 )||''%'' ');
          Sql.Add('    AND   ID = ' + '''' + Trim(Query1.FieldByName('tsa_ID').AsString) + ''' ');
          Open;
     end;
     if Trim(Query2.Fields[0].AsString) = '' then
     begin
          MsgString := ' 급여 table 해당자 읽기 오류';
          Result := 0;
     end
     else
     begin
          Result :=  Query2.Fields[0].AsFloat ;
     end;
end;


{/*----------------------------------------------------------------------------*
 *    세금계산을 한다.                                                        *
 *----------------------------------------------------------------------------*/}
Procedure fn_calc_tax2;
var
     i_yp , i_gn , i_gwapyo, i_gigum, i_bulamt : Double;
     i_WK_AMT11 , i_WK_AMT22 , i_WK_AMT33 : Double;
begin
     i_yp := 0;
     i_gn := 0;
     i_gwapyo := 0;
     i_gigum := 0;
     i_bulamt :=  0;

     i_WK_AMT11  := 0;  i_WK_AMT22  := 0; i_WK_AMT33  := 0;

     i_NTMP_TOTBONG := 0; i_NTMP1 := 0; i_NTMP2  := 0;

     ///************ 급여 총액을 계산한다.*************/
     i_NTMP_TOTBONG := Query1.FieldByName('tmo_PYMT_BON').AsFloat       +      //*본봉             PY01-AMT(02)*/
                       Query1.FieldByName('tmo_DUTY_ALW').AsFloat       +      //*직책수당         PY01-AMT(03)*/
                       Query1.FieldByName('tmo_JOB_ALW').AsFloat        +      //*직무수당         PY01-AMT(04)*/
                       Query1.FieldByName('tmo_TRT_ALW').AsFloat        +      //*진료수당         PY01-AMT(05)*/
                       Query1.FieldByName('tmo_PRTRT_ALW').AsFloat      +      //*지정진료수당     PY01-AMT(06)*/
                       Query1.FieldByName('tmo_TECH_ALW').AsFloat       +      //*기술수당         PY01-AMT(07)*/
                       Query1.FieldByName('tmo_MNTR_ALW').AsFloat       +      //*출납수당         PY01-AMT(08)*/
                       Query1.FieldByName('tmo_SPEC_ALW').AsFloat       +      //*별정수당         PY01-AMT(09)*/
                       Query1.FieldByName('tmo_AUDT_ALW').AsFloat       +      //*감사수당         PY01-AMT(10)*/
                       Query1.FieldByName('tmo_SEC_ALW').AsFloat        +      //*비서수당         PY01-AMT(11)*/
                       Query1.FieldByName('tmo_LDR_ALW').AsFloat        +      //*반장수당         PY01-AMT(12)*/
                       Query1.FieldByName('tmo_FXMN_ALW').AsFloat       +      //*정액수당         PY01-AMT(13)*/
                       Query1.FieldByName('tmo_LTERM_ALW').AsFloat      +      //*장기근속수당     PY01-AMT(14)*/
                       Query1.FieldByName('tmo_LVSPRT_ALW').AsFloat     +      //*가계보조수당     PY01-AMT(15)*/
                       Query1.FieldByName('tmo_MEAL_SPRT_M').AsFloat    +      //*급식보조비       PY01-AMT(16)*/
                       Query1.FieldByName('tmo_TRAF_SPRT_M').AsFloat    +      //*교통보조비       PY01-AMT(17)*/
                       Query1.FieldByName('tmo_FAMLY_ALW').AsFloat      +      //*가족수당         PY01-AMT(18)*/
                       Query1.FieldByName('tmo_DNGR_ALW').AsFloat       +      //*위험수당         PY01-AMT(19)*/
                       Query1.FieldByName('tmo_DWOO_ALW').AsFloat       +      //*대우수당                     */
                       Query1.FieldByName('tmo_OTH1_ALW').AsFloat       +      //*기타수당1        PY01-AMT(20)*/
                       Query1.FieldByName('tmo_OTH2_ALW').AsFloat       +      //*기타수당2        PY01-AMT(21)*/
                       Query1.FieldByName('tmo_OTH3_ALW').AsFloat       +      //*기타수당3        PY01-AMT(22)*/
                       Query1.FieldByName('tmo_OTHER_PY1').AsFloat      +      //*기타지급1        PY01-AMT(23)*/
                       Query1.FieldByName('tmo_OTHER_PY2').AsFloat      +      //*기타지급2        PY01-AMT(24)*/
                       Query1.FieldByName('tmo_TEEN_FEE').AsFloat       +      //*중고학자금       PY01-AMT(25)*/
                       Query1.FieldByName('tmo_UNIV_SPRT').AsFloat      +      //*대학학비보조     PY01-AMT(26)*/
                       Query1.FieldByName('tmo_PRMT_ALW').AsFloat       +      //*업무보조비       PY01-AMT(27)*/
                       Query1.FieldByName('tmo_HOLI_ALW').AsFloat       +      //*휴일근무수당     PY01-AMT(28)*/
                       Query1.FieldByName('tmo_OT_ALW').AsFloat         +      //*시간외수당       PY01-AMT(29)*/
                       Query1.FieldByName('tmo_NGT_ALW').AsFloat        +      //*야간근무수당     PY01-AMT(30)*/
                       Query1.FieldByName('tmo_NNGT_ALW').AsFloat       +      //*통상야근수당     PY01-AMT(31)*/
                       Query1.FieldByName('tmo_PTM_PTMPY').AsFloat      +      //*시간제시간급     PY01-AMT(32)*/
                       Query1.FieldByName('tmo_PTM_OTPY').AsFloat       +      //*시간제ＯＴ수당   PY01-AMT(33)*/
                       Query1.FieldByName('tmo_TVAC_BON').AsFloat       +      //*명절휴가비       PY01-AMT(81)*/
                       Query1.FieldByName('tmo_RSRCH_ALW').AsFloat      +      //*연구보조비       PY01-AMT(82)*/
                       Query1.FieldByName('tmo_NT_TEACH_S').AsFloat     +      //*국고교원보조     PY01-AMT(83)*/
                       Query1.FieldByName('tmo_FX_EDU_S').AsFloat       +      //*정액교육지원비   PY01-AMT(84)*/
                       Query1.FieldByName('tmo_TEXT_RSRCH').AsFloat     +      //*교재연구비       PY01-AMT(85)*/
                       Query1.FieldByName('tmo_PROF_RSRCH').AsFloat     +      //*교수직연구비                 */
                       Query1.FieldByName('tmo_PROF_DENBN').AsFloat     +      //*교수직치과성과급             */
                       Query1.FieldByName('tmo_TVAC_WKALW').AsFloat     +      //*명절근무수당                 */
                       Query1.FieldByName('tmo_SP_C_ALW').AsFloat       +      //*별정직책수당                 */
                       Query1.FieldByName('tmo_SP_P_ALW').AsFloat       +      //*별정업무보조수당             */
                       Query1.FieldByName('tmo_SP_E_ALW').AsFloat       +      //*별정전문직수당               */
                       ///* 상여부분도 같이 계산함. 1999.09.03 */
                       Query1.FieldByName('tmo_BNS').AsFloat            +      //*상여금       PY01-AMT(34)*/
                       Query1.FieldByName('tmo_SPC_BNS').AsFloat        +      //*특별상여     PY01-AMT(35)*/
                       Query1.FieldByName('tmo_PTRAIN_MN').AsFloat      +      //*체력단련비   PY01-AMT(36)*/
                       Query1.FieldByName('tmo_ATT_ALW').AsFloat        +      //*정근수당     PY01-AMT(37)*/
                       Query1.FieldByName('tmo_INCNTIV').AsFloat        +      //*성과급       PY01-AMT(38)*/
                       Query1.FieldByName('tmo_NOREST_ALW').AsFloat     ;      //*연월차수당   PY01-AMT(39)*/

     ///*--- 학비보조금　１／３적용 --------------*/
     i_NTMP1  :=    Query1.FieldByName('tmo_TEEN_FEE').AsFloat +  //*중고학자금*/
                    Query1.FieldByName('tmo_UNIV_SPRT').AsFloat ; //*대학학비보조*/
     if ( i_NTMP1 > 0 ) then
     begin
        i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP1;
        i_NTMP_TOTBONG := i_NTMP_TOTBONG + ( i_NTMP1 / 3 );
     end;

     i_WK_AMT11 := 50000 * i_exist_month ; ///*존재하는 월별건수에 50000곱하기*/

     ///*--- 급식보조비　소득제외 적용 --------------*/
     if  ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '1') or
         ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '2') or
         ( Query1.FieldByName('tsa_JOBTYPE1_CD').AsString = '3') or
         ( Query1.FieldByName('tsa_JOBTYPE_CD').AsString = '13') or
         ( Query1.FieldByName('tsa_JOBTYPE_CD').AsString = '23') or
         ( Query1.FieldByName('tsa_JOBTYPE_CD').AsString = '80') then
     begin
          if ( Query1.FieldByName('tmo_MEAL_SPRT_M').AsFloat >= i_WK_AMT11 ) then
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_WK_AMT11 
          else
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - Query1.FieldByName('tmo_MEAL_SPRT_M').AsFloat ;
     end;


     i_WK_AMT22 := 200000 * i_exist_month ; ///*존재하는 월별건수에 200000곱하기*/

     ///*--- 각종 보조비　소득제외 적용 -------------*/
     ///*- 직종 13 : 임상교수, 23 : 치과임상교수, 80 : 촉탁의사직 -*/
     if  ( Query1.FieldByName('tsa_JOBTYPE_CD').AsString = '13') or
         ( Query1.FieldByName('tsa_JOBTYPE_CD').AsString = '23') or
         ( Query1.FieldByName('tsa_JOBTYPE_CD').AsString = '80') then
     begin
          i_NTMP2 := Query1.FieldByName('tmo_RSRCH_ALW').AsFloat      +      //*연구보조비    */
                     Query1.FieldByName('tmo_NT_TEACH_S').AsFloat     +      //*국고교원보조  */
                     Query1.FieldByName('tmo_FX_EDU_S').AsFloat       +      //*정액교육지원비*/
                     Query1.FieldByName('tmo_TEXT_RSRCH').AsFloat     ;      //*교재연구비    */

          if (  i_NTMP2 >= i_WK_AMT22  ) then
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_WK_AMT22 
          else
               i_NTMP_TOTBONG := i_NTMP_TOTBONG - i_NTMP2 ;
     end;

     i_WK_AMT33 := 400000 * i_exist_month ; ///*존재하는 월별건수에 400000곱하기*/

     if ( Query1.FieldByName('tmo_TRAF_SPRT_M').AsFloat >= i_WK_AMT33 ) then
          i_NTMP_TOTBONG := i_NTMP_TOTBONG - ( 200000 * i_exist_month ) ;


     i_NTMP_TOTBONG := ( i_NTMP_TOTBONG / i_exist_month ) ;
     i_yp  := i_NTMP_TOTBONG * 12 ;


     ///* 근로소득공제액을 구함. */
     i_gn := fn_get_gnsogj2( i_yp );

     {/**************************************************************************
      ------  급여세금부분 계산  -----------------------------------------------
      **************************************************************************/}
     ///*------- 급여 갑근세 산출 -------*/
     i_gwapyo := ( i_yp - i_gn );

     Query1.FieldByName('tmo_PY_GATAX').AsFloat := fn_get_taxrate2( i_gwapyo );

     Query1.FieldByName('tmo_PY_GATAX').AsFloat := Cut_10_1( Query1.FieldByName('tmo_PY_GATAX').AsFloat );  ///* 급여는 바로 절사처리. 상여는 절사처리 안하는 것에 주의!!!! */

     ///*------- 급여세액공제 -----------*/
     if ( Query1.FieldByName('tmo_PY_GATAX').AsFloat > 41660 ) then
     begin
          Query1.FieldByName('tmo_PY_TAX_D').AsFloat := Query1.FieldByName('tmo_PY_GATAX').AsFloat - 41660 ;
          Query1.FieldByName('tmo_PY_TAX_D').AsFloat :=  ROUND( ( Query1.FieldByName('tmo_PY_TAX_D').AsFloat * 0.3 ) + 18750 );
     end
     else
          Query1.FieldByName('tmo_PY_TAX_D').AsFloat :=  ROUND( Query1.FieldByName('tmo_PY_GATAX').AsFloat * 0.45 );


     Query1.FieldByName('tmo_PY_TAX_D').AsFloat := cut_10_1( Query1.FieldByName('tmo_PY_TAX_D').AsFloat + 5 );

     if ( Query1.FieldByName('tmo_PY_TAX_D').AsFloat > 50000 ) then
          Query1.FieldByName('tmo_PY_TAX_D').AsFloat :=  50000
     else
          Query1.FieldByName('tmo_PY_TAX_D').AsFloat :=  Query1.FieldByName('tmo_PY_TAX_D').AsFloat;


     ///*------- 급여갑근세징수액 - 임시변수에 저장함.------*/
     tem_PY_GATAX_C := Query1.FieldByName('tmo_PY_GATAX').AsFloat - Query1.FieldByName('tmo_PY_TAX_D').AsFloat ;

     ///*------- 급여기금출연금 ------*/
     if ( Query1.FieldByName('tmo_JAEH_SVG').AsFloat > 0 ) then
     begin
          i_bulamt := fn_get_gigum2 ;

          if ( i_bulamt >= 0 ) then
          begin
               i_gigum := ( Query1.FieldByName('tmo_JAEH_SVG').AsFloat - i_bulamt );
               if ( i_gigum > 0 ) then
               begin
                    Query1.FieldByName('tmo_PY_FUND_MN').AsFloat :=  ROUND(Query1.FieldByName('tmo_JAEH_SVG').AsFloat * 0.15 );

                    if ( tem_PY_GATAX_C >= Query1.FieldByName('tmo_PY_FUND_MN').AsFloat ) then
                         tem_PY_GATAX_C := ( tem_PY_GATAX_C - Query1.FieldByName('tmo_PY_FUND_MN').AsFloat )
                    else
                    begin
                         Query1.FieldByName('tmo_PY_FUND_MN').AsFloat := tem_PY_GATAX_C ;
                         tem_PY_GATAX_C := 0 ;
                    end;
               end;
          end;
     end;

     //*------- 급여주민세 ----------*/
     tem_PY_RES_TAX := Cut_10_1( ROUND(tem_PY_GATAX_C * 0.1 ) ) ;

end;

{/*-------------------------------------------------------------------*
 * 근로소득 공제 금액을 구하는 함수                                  *
 * 1999년 9월 세법개정으로 인해 변경함.                              *
 *-------------------------------------------------------------------*/}
Function fn_get_gnsogj2( amt : Double ) : Double;
var
     i_accept, i_return : Double;
begin
     i_accept := 0; i_return :=  0;

     i_accept := amt;

     ///******1999.09. 세법개정으로 변경함 - 권혁준 ********************************************************/
     if ( i_accept <= TAX_BASE[1] ) then ///* 연 총급여가 근로소득 기준금액(5000000)보다 같거나 작으면 */
          i_return := i_accept
     else   ///*연 총급여가 근로소득 기준금액(5000000)보다 크다면 */
     begin
          if ( i_accept <= 15000000 ) then
               i_return := TAX_BASE[1] + ( ( i_accept - TAX_BASE[1]) * 0.4 )
        else
               i_return := TAX_BASE[1] + ( 10000000 * 0.4 ) + ( ( i_accept - 15000000 ) * 0.1 ) ;

        if ( i_return > TAX_BASE[0] )  then  ///* 연 총급여가 근로소득 한도금액(9000000 →1999/09에 12000000으로 확대 )보다 크면 */
               i_return :=  TAX_BASE[0] ;
     end;

     ///* 기본공제              */
     i_return := i_return + TAX_BASE[2] ;

     ///* 배우자 공제           */
     if ( Query1.FieldByName('tsa_SPSE').AsInteger > 0 ) then
          i_return := i_return +  TAX_BASE[3] ;

     ///* 부양가족 공제         */
     if ( Query1.FieldByName('tsa_DTAX_SPRT').AsFloat > 0 ) then
          i_return := i_return + ( Query1.FieldByName('tsa_DTAX_SPRT').AsFloat * TAX_BASE[4] ) ;

     ///* 추가공제（소수공제자）*/
     if ( ( Query1.FieldByName('tsa_SPSE').AsFloat + Query1.FieldByName('tsa_DTAX_SPRT').AsFloat ) < 1 ) then ///* 배우자나 부양가족이 없을 때*/
          i_return := i_return + ( TAX_BASE[5] * 2 )
     else if ( (Query1.FieldByName('tsa_SPSE').AsFloat + Query1.FieldByName('tsa_DTAX_SPRT').AsFloat ) = 1 ) then ///* 배우자와 부양가족 합이 1일때 */
          i_return := i_return +    TAX_BASE[5] ;


     ///* 표준 (특별) 공제      */
     i_return := i_return +   TAX_BASE[6] ;

     Result :=  i_return ;
end;

{/*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*/}
Function  fn_get_taxrate2( amt : double ) : Double;
var
     i_return : Double;
begin
     i_return := 0;
     i_NTMP1 := 0 ;

     if ( amt  <= 0 ) then    ///* 과세표준금액 == 0  */
         Result := 0;

     i_NTMP1         := amt ;


       ///* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */
     Try
          with Query2 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  YR_FMONY    tax_YR_FMONY,  ');   //* 연간보수총액                */
               Sql.Add('          YR_TMONY    tax_YR_TMONY,   ');  //* 연간보수총액(TO)            */
               Sql.Add('          TAX_RATE    tax_TAX_RATE ,  ');  //* 급여세율                    */
               Sql.Add('          TAX_NUJIN   tax_TAX_NUJIN   ');  //* 누진세액                    */
               Sql.Add('    FROM   GBTAXRAT                   ');
               Sql.Add('  WHERE   YR_FMONY <= :i_NTMP1        ');
               Sql.Add('    AND   YR_TMONY >= :i_NTMP1        ');
               Open;
          end;
     Except
          on E: Exception  do
          begin
               MsgString :=  '<급여세율테이블 읽기 오류>..  ID = ' + Query1.FieldByName('tsa_ID').AsString;
               Result := 0;
          end;
     end;
      i_return  :=  ( ( i_NTMP1 - Query2.FieldByName('tax_YR_FMONY').AsFloat) * Query2.FieldByName('tax_TAX_RATE').AsFloat / 100 );

      i_return  :=  ( i_return + Query2.FieldByName('tax_TAX_NUJIN').AsFloat );

      i_return  :=  ( i_return / 12 ) ;

      Result :=  i_return;
end;


{/*----------------------------------------------------------------------------*
 *  기금출연금을 계산 (GBJAEHYT 로부터 해당 금액을 읽는다.)                   *
 *----------------------------------------------------------------------------*/}
Function  fn_get_gigum2 : double;
var
     i_return : Double;
begin
     i_return := 0;
     i_NTMP1 := 0 ;

     // /* 재형저축 table에서 불입금액을 찾는다. */
     with Query2 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT   SUM( MN_PY_MONY ) i_NTMP1   ');
          Sql.Add('    FROM   GBJAEHYT              ');
          Sql.Add('    WHERE   ID      = ' + '''' + Trim(Query1.FieldByName('tsa_ID').AsString) + '''    ');
          Sql.Add('      AND   SVG_CLS = ''3''      ');
          Sql.Add('      AND   ISNULL(END_CLS,''N'') != ''Y'' ');
          Open;
     end;
     i_return := Query2.FieldByName('i_NTMP1').AsFloat;

     Result := i_return;
end;


{/*----------------------------------------------------------------------------*
 *     차액계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*/}
Function fn_insert_gbktempt : Boolean;
begin
     ///* tke변수 계산 - 급여누적을 가지고 계산함. */
     tke_OLD_PY_GTAX := ( Query1.FieldByName('tmo_PY_GATAX_C').AsFloat +   ///*갑근세징수액    (43)     */
                          Query1.FieldByName('tmo_BNS_GATAX_C').AsFloat ); ///*상여갑근세징수  (48)     */

     tke_OLD_PY_JTAX := ( Query1.FieldByName('tmo_PY_RES_TAX').AsFloat +   ///*급여주민세      (44)     */
                          Query1.FieldByName('tmo_BNS_RES_TAX').AsFloat );  //*상여주민세      (49)     */

     tke_OLD_PY_TAX_SUM := ( tke_OLD_PY_GTAX + tke_OLD_PY_JTAX ) ;


     ///* tke변수 계산 - 신규로 구하는 세금 계산함. */
     tke_NEW_PY_GTAX := ( tem_PY_GATAX_C * i_exist_month );

     tke_NEW_PY_JTAX := ( tem_PY_RES_TAX * i_exist_month );

     tke_NEW_PY_TAX_SUM := ( tke_NEW_PY_GTAX + tke_NEW_PY_JTAX ) ;


     ///* tke변수 계산 - 급여누적의 세금과 신규세금의 차액 계산함. */
     tke_PY_GTAX_GAP := tke_OLD_PY_GTAX - tke_NEW_PY_GTAX ;  ///* 급여갑근세차액 */
     if ( tke_PY_GTAX_GAP < 0 ) then
          tke_PY_GTAX_GAP := 0 ;

     tke_PY_JTAX_GAP := tke_OLD_PY_JTAX - tke_NEW_PY_JTAX ;  ///* 급여주민세차액 */
     if ( tke_PY_JTAX_GAP < 0 ) then
         tke_PY_JTAX_GAP := 0;

     tke_PY_GAP_SUM := tke_PY_GTAX_GAP + tke_PY_JTAX_GAP ;


     Try
          with Query2 do
          begin
               Sql.Clear;
               Sql.Add('INSERT INTO  GBKTEMPT (                     ');
               Sql.Add('      PY_DT,           /* 지급일자   */     ');
               Sql.Add('      ID,              /* 개인번호   */     ');
               Sql.Add('      OLD_PY_GTAX ,    /* OLD 급여갑근세 */ ');
               Sql.Add('      OLD_PY_JTAX ,    /* OLD 급여주민세 */ ');
               Sql.Add('      OLD_PY_TAX_SUM , /* OLD 세금합계   */ ');
               Sql.Add('      NEW_PY_GTAX ,    /* NEW 급여갑근세 */ ');
               Sql.Add('      NEW_PY_JTAX ,    /* NEW 급여주민세 */ ');
               Sql.Add('      NEW_PY_TAX_SUM , /* NEW 세금합계   */ ');
               Sql.Add('      PY_GTAX_GAP ,    /* 급여갑근세차액 */ ');
               Sql.Add('      PY_JTAX_GAP ,    /* 급여주민세차액 */ ');
               Sql.Add('      PY_GAP_SUM ,     /* 차액합계       */ ');
               Sql.Add('      GAP_9      ,     /* 갑근세 9월잔액 */ ');
               Sql.Add('      RES_9      ,     /* 주민세 9월잔액 */ ');
               Sql.Add('      GAP_RMAIN  ,     /* 갑근세 잔액차액*/ ');
               Sql.Add('      RES_RMAIN  ,     /* 주민세 잔액차액*/ ');
               Sql.Add('      EDIT_DT,         /* 수정일         */ ');
               Sql.Add('      EDIT_ID     )    /*  수정자        */ ');
               Sql.Add('VALUES  (                                   ');
               Sql.Add('      ' + '''' + Trim(PAY_DT) + '''          , /*P  급여 지급 년월일 */    ');
               Sql.Add('      ' + '''' + Trim(Query1.FieldByName('tsa_ID').AsString) + '''  , /*P     개인번호      */    ');
               Sql.Add('      ' + FloatToStr(tke_OLD_PY_GTAX) + '    , /*   OLD 급여갑근세     */  ');
               Sql.Add('      ' + FloatToStr(tke_OLD_PY_JTAX) + '    , /*   OLD 급여주민세     */  ');
               Sql.Add('      ' + FloatToStr(tke_OLD_PY_TAX_SUM) + ' , /*   OLD 세금합계       */  ');
               Sql.Add('      ' + FloatToStr(tke_NEW_PY_GTAX) + '    , /*   NEW 급여갑근세     */  ');
               Sql.Add('      ' + FloatToStr(tke_NEW_PY_JTAX) + '    , /*   NEW 급여주민세     */  ');
               Sql.Add('      ' + FloatToStr(tke_NEW_PY_TAX_SUM)+ '  , /*   NEW 세금합계       */  ');
               Sql.Add('      ' + FloatToStr(tke_PY_GTAX_GAP) + '    , /*   급여갑근세차액     */  ');
               Sql.Add('      ' + FloatToStr(tke_PY_JTAX_GAP) + '    , /*   급여주민세차액     */  ');
               Sql.Add('      ' + FloatToStr(tke_PY_GAP_SUM)  + '    , /*   차액합계           */  ');
               Sql.Add('      0 ,                                                ');
               Sql.Add('      0 ,                                                ');
               Sql.Add('      0 ,                                                ');
               Sql.Add('      0 ,                                                ');
               Sql.Add('      CONVERT(CHAR(8),GETDATE(),112), /*  수정일   */    ');
               Sql.Add('      ' + '''' + Trim(ID_WK) + '''   ) /*  수정자   */    ');
               ExecSql;
               MsgString :=  'insert 성공 ID=  ' + Query1.FieldByName('tsa_ID').AsString;
          end;
     Except
          on E: Exception  do
          begin
               MsgString :=  '<GBKTEMPT DB Create error> ID =  ' + Query1.FieldByName('tsa_ID').AsString;
               Result := False;
          end;
     end;
     Result := True;
end;


end.
