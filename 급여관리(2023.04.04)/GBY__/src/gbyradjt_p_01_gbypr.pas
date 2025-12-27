unit gbyradjt_p_01_gbypr;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   Gauges,
   ExtCtrls,
   StdCtrls,
   ComCtrls,
   DB,
   Variants,
   DBTables,
   ADODB,math;

const
   BASE_MOVE_VALUE = 25000000;                    //혼인이사 연봉금액

var
   ///*  ACCEPT 변수 */
   ADJ_CLS: string;                               ///*  정산처리 구분 1: 정산 2:개인? */
   ADJ_YYYY: string;                              ///*  정산작업년    YYYY        */
   ADJ_DT: string;                                ///*  연말정산일                */
   JOBTYPE1_CD: string;                           ///*  대분류 직종코드           */
   ID_CALC: string;                               ///*  정산계산 개인번호         */

   C_TvacBon1: string;                            //효도휴가비 정산 여부 확인..
   C_TvacBon2: string;

   c_CTMP1: string;                               ///* TEMP VARIABLE 1            */
   c_CTMP2: string;                               ///* TEMP VARIABLE 2            */
   i_NTMP1: Double;                               ///*  interger temp             */
   i_NTMP2: Double;                               ///*  interger temp             */
   i_NTMP3: Double;                               ///*  interger temp             */
   i_NTMP4: Double;                               ///*  interger temp             */
   i_NTMP5: Double;                               ///*  interger temp             */
   i_NTMP6: Double;                               ///*  interger temp             */
   i_FTMP1: Double;                               ///*  float temp                */
   iNTMP_TOTBONG: Double;
   m_Tax_Value: double;
   i_TRAF_SPRT, i_MEAL_SPRT : Double;
   TAX_BASE: array[0..10] of Double;
   m_Message_String: TStringList;
   errormsg: string;
   i_TRAF_CARE : Double;

function gby_calc01_proc_gbypr(
   iadj_dt,
   ijobtype1_cd,
   ROW_CNT: string;
   ITEM_LIST: TStringList;
   iid_wk: string;
   icheck1: string;
   icheck2: string;
   iGauge: TGauge): Integer;

function fn_update_adj: Integer;
////----------- 교수님 정산을 위한 함수 시작 -----------
procedure NextYear_1_Month_Calc_Tax(ID: string);
/// 정산년도 다음월의 갑근세,주민세를 계산한다.(교수에 대해서만 적용할꺼얌..)
function NextYear_Month_Calc_Other_Pay(ID: string): Double;
procedure NextYear_1_Month_Calc_Pay(ID: string);
////----------- 교수님 정산을 위한 함수 종료 -----------

function get_adj_fix_dedmn: Integer;              //기본,추가공제 기본값 설정
function calc_year_tax(sid, syear: string): Integer;
procedure Calc_fn_adjmt_start;                    //연말정산 시작
procedure clear_adj_all_variables;
procedure fn_create_gbycredt;                     //신용카드 공제관련  금액들을 TABLE(GBYCREDT) 에 저장하는 함수      *
function get_Other_Pay(ID, ADJ_DT, KValue: string): Integer; ///추가지급금에 대한  금액 가져온다...
function fn_get_adj_taxrate(amt: Double): Double; //산출세액 % 값...
function update_tax_gbyradjt: Integer;
function Calc_Tax_Value_Return(nValue: Double): Double;

procedure fn_get_adj_sogj;                        //소득공제 시작..
procedure Calc_fn_get_tax_ded;

//겸직교수,임상교수에 한해서만. 급여총액 구하는것을 따로 생성
procedure Calc_Professor_PaySum_Return(sid: string);
procedure Calc_Professor_January_PaySum(sid: string); //임상,겸직교수 다음해 1월 급여,세금 계산
procedure Calc_Professor_January_RaxSum(sid: string); //임상,겸직교수 다음해 1월 급여,세금 계산

procedure Calc_PaySum_Return(sid: string);        //근무처별 소득공제 산출...
procedure Calc_Other_Tax(sid: string);            //기타 비과세 산출.
procedure Calc_Insure_Prc(sid, adjmt_dt: string); //보험료 산출....
procedure Calc_Proc_get_medi;                     //의료비 공제
procedure Calc_Proc_get_Education;                // 교육비 공제

procedure Calc_Proc_get_HouseFund;                  //주택임차차입금원리금상환액
procedure Calc_Proc_get_HouseFund_1;                //장기주택저당차입금이자상환액
procedure Calc_Proc_get_HouseFund_2;                //주택마련저축소득공제


procedure Calc_Proc_get_Fund;                //장기적립식펀드 공제....2009.01.21 신설....1명때문에....
procedure Calc_fn_get_Gift;                       //기부금
procedure Calc_fn_get_Marriage;                   // 결혼,이사,장례
procedure Calc_fn_get_gbyradjt_pemp;              //연금저축,투자조합
procedure Calc_fn_get_gbyradjt_card;              // 신용카드 공제...
procedure fn_Calc_Professor_tax(iamt: Double);
function fn_get_taxrate_3(amt: Double): Double;
function fn_get_taxrate_4(amt: Double): Integer;


//////////////// 2007.06.27 (+)
function expected_gby_calc01_proc_gbypr(
   iadj_dt,
   ijobtype1_cd,
   DestID: String;
   iid_wk: string;
   icheck1: string;
   icheck2: string): Integer;

function expected_calc_year_tax(sid, syear: string): Integer;
function month_calc_year_tax(sid, syear: string): Integer;
////////////////////////////////

implementation

uses mUtils,
   GBDMT,
   GBYRADJMT,
   pay,
   gby_px_01_pro,
   GBMOSALT,
   gbyradjt_cls,
   comfunc,
   GBTAXRAT;

function gby_calc01_proc_gbypr(
   iadj_dt,
   ijobtype1_cd,
   ROW_CNT: string;
   ITEM_LIST: TStringList;
   iid_wk: string;
   icheck1: string;
   icheck2: string;
   iGauge: TGauge): Integer;
var
   i, count: Integer;
   fail_sum: Integer;
begin
   fail_sum := 0;
   ADJ_DT := iadj_dt;
   m_Message_String := TStringList.Create;
   JOBTYPE1_CD := ijobtype1_cd;
   C_TvacBon1 := icheck1;
   C_TvacBon2 := icheck2;

   ///* 월급여 공제기준금액들을 구한다.   */
   if (get_adj_fix_dedmn <> 1) then
   begin
   end;

   count := StrToIntDef(ROW_CNT, 0);

   if (count > 0) then                            ///**일부 정산**/
   begin
      iGauge.Progress := 0;
      iGauge.MinValue := 0;
      iGauge.MaxValue := ITEM_LIST.count - 1;
      for i := 0 to ITEM_LIST.count - 1 do
      begin
         ID_CALC := '';                           ///*    개인번호 clear      */
         ID_CALC := Trim(ITEM_LIST.Strings[i]);   ///*작업할 개인번호*/
         fail_sum := calc_year_tax(ID_CALC, Copy(ADJ_DT, 1, 4));
         Application.ProcessMessages;
         iGauge.Progress := iGauge.Progress + 1;
      end
   end;
   m_Message_String.SaveToFile('C:\GBYRADJMT.txt');
   m_Message_String.Destroy;
   Result := fail_sum;
end;

{/*----------------------------------------------------------------------------*
 *        년말정산 공제기준금액 설정                                          *
 *----------------------------------------------------------------------------*/}

function get_adj_fix_dedmn: Integer;
var
   Result_Value: Integer;
   i: integer;
   aQuery: TADOQuery;
begin
   aQuery := TADOQuery.Create(Application);
   aQuery.Connection := GBDMS.ADOConnection1;
   aQuery.LockType := ltBatchOptimistic;

   Result_Value := 1;

   try
      with aQuery do
      begin
         Close;
         Sql.BeginUpdate;
         Sql.Clear;
         Sql.Add(' SELECT  ITM_LAR_CD   c_CTMP1,   ');
         Sql.Add('         ITM_SMA_CD   c_CTMP2,   ');
         Sql.Add('         ISNULL(ITM_MN, 0) i_NTMP1 ');
         Sql.Add(' FROM  GBPYNMMT ');
         Sql.Add(' WHERE  ITM_LAR_CD  = ''E1''  ');
         Sql.Add(' ORDER BY 1,2 ');
         Sql.EndUpdate;
         Open;
      end;
   except
      on E: Exception do
      begin
         aQuery.Close;
         aQuery.Free;
         Result_Value := 0;
      end;
   end;

   if aQuery.RecordCount > 0 then
   begin
      while not aQuery.Eof do
      begin
         i := 0;
         c_CTMP1 := aQuery.Fields[0].AsVariant;
         c_CTMP2 := aQuery.Fields[1].AsVariant;
         i_NTMP1 := aQuery.Fields[2].AsInteger;
         i := StrToInt(c_CTMP2);
         TAX_BASE[i] := i_NTMP1;
         aQuery.Next;
      end;
      Result_Value := 1;
   end;
   aQuery.Close;
   aQuery.Free;
   Result := Result_Value;
end;

{/*----------------------------------------------------------------------------*
 *        추가 지급금 확인                                          *
 *----------------------------------------------------------------------------*/}

function get_Other_Pay(ID, ADJ_DT, KValue: string): Integer;
var
   Result_Value: Integer;
   i: integer;
   aQuery: TADOQuery;
begin
   aQuery := TADOQuery.Create(Application);
   aQuery.Connection := GBDMS.ADOConnection1;
   aQuery.LockType := ltBatchOptimistic;
   Result_Value := 0;
   try
      with aQuery do
      begin
         Close;
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.Add(' SELECT   SUM(ISNULL(ACCUR_MN, 0)) i_NTMP1 FROM  GBYREXTT A,');
         Sql.Add(' (SELECT SMAGRP_CD,SUBSTRING(REM,1,2) REM FROM GBCCODET ');
         Sql.Add('  where LARGRP_CD = ''J2'') B ');
         Sql.Add(' WHERE    ACCUR_DT  LIKE ' + '''' + Trim(Copy(ADJ_DT, 1, 4)) + '%'' ');
         Sql.Add('   AND    ID     = ' + '''' + Trim(ID) + ''' ');
         Sql.Add('   AND   ACCUR_CLS = SMAGRP_CD ');
         Sql.Add('   AND    SUBSTRING(REM,1,2)  =  ' + '''' + Trim(KValue) + ''' ');
         Sql.EndUpdate;
         Open;
         if aQuery.RecordCount > 0 then
         begin
            Result_Value := aQuery.Fields[0].AsInteger;
         end;
      end;
   except
      on E: Exception do
      begin
         Result_Value := 0;
      end;
   end;
   aQuery.Destroy;
   Result := Result_Value;
end;

{/*----------------------------------------------------------------------------*
 *    연말정산 계산                                                                *
 *----------------------------------------------------------------------------*/}

function calc_year_tax(sid, syear: string): Integer;
var
   fail_cnt: Integer;
   bQuery: TADOQuery;
begin
   bQuery := TADOQuery.Create(Application);
   bQuery.Connection := GBDMS.ADOConnection1;
   bQuery.LockType := ltBatchOptimistic;

   clear_adj_all_variables;

   fail_cnt := 0;

 //2012.09.24 교수직 1월 세금분리에 쓰려고 여기서 정산 일자를 넣어준다.-start
     tsa_ADJMT_DT  :='';
     tsa_ADJMT_DT  :=syear;
 //2012.09.24 교수직 1월 세금분리에 쓰려고 여기서 정산 일자를 넣어준다.-end

   {/*-----------------------------------------------------------------------
     A : 연말정산 테이블, B : 년별급여누적 테이블 을 읽는다.
   -------------------------------------------------------------------------*/}
   with bQuery do
   begin
      Close;
      SQL.Clear;
      Sql.BeginUpdate;
      Sql.add(' SELECT * FROM GBYRADJMT ');
      Sql.add(' WHERE ID = :ID ');
      Sql.add('   AND ADJMT_DT LIKE :ADJMT_YEAR');
      Sql.EndUpdate;
      Parameters.ParamByName('ID').Value := sid;
      Parameters.ParamByName('ADJMT_YEAR').Value := copy(syear,1,4) + '%';
      Open;
   end;
   if bQuery.RecordCount > 0 then
   begin
      tad_ID := bQuery.FieldByName('ID').AsString; //* 개인번호  */
      tad_ADJMT_DT := Trim(ADJ_DT);
      tad_JOBTYPE_CD := bQuery.FieldByName('JOBTYPE_CD').AsString;
      tad_NM := bQuery.FieldByName('NM').AsString;
      tad_SSN := bQuery.FieldByName('SSN').AsString;
      tad_JOBTYPE1_CD := bQuery.FieldByName('JOBTYPE1_CD').AsString;
      tad_POSRK_CD := bQuery.FieldByName('POSRK_CD').AsString;
      tad_PYSTEP := bQuery.FieldByName('PYSTEP').AsString;
      tad_COST_UNT_CD := bQuery.FieldByName('COST_UNT_CD').AsString;
      tad_HOUSE_CHK := bQuery.FieldByName('HOUSE_CHK').AsInteger;
      tad_WOMAN_CHK := bQuery.FieldByName('WOMAN_CHK').AsInteger;
      tad_MATE_CHK := bQuery.FieldByName('MATE_CHK').AsInteger;
      tad_OTHER_CHK := bQuery.FieldByName('OTHER_CHK').AsInteger;
      tad_TOGETHER := bQuery.FieldByName('TOGETHER').AsInteger;
      tad_MATE_VAL := bQuery.FieldByName('MATE_VAL').AsInteger;
      tad_SPSE_VAL := bQuery.FieldByName('SPSE_VAL').AsInteger;
      tad_OLD60_VAL := bQuery.FieldByName('OLD60_VAL').AsInteger;
      tad_OLD70_VAL := bQuery.FieldByName('OLD70_VAL').AsInteger;
      tad_SPRT_VAL := bQuery.FieldByName('SPRT_VAL').AsInteger;
      tad_CHILD_VAL := bQuery.FieldByName('CHILD_VAL').AsInteger;
      tad_CHILD_VAL_ADD := bQuery.FieldByName('CHILD_VAL_ADD').AsInteger;
      tad_CHILDBIRTH_VAL := bQuery.FieldByName('CHILDBIRTH_VAL').AsInteger;

      Calc_fn_adjmt_start;                        ///* 연말정산 계산                        */

      if (fn_update_adj <= 0) then                ///*계산내역 저장. 실패값은 + 시킨다.*/
      begin
         fail_cnt := fail_cnt + 1;
      end;
   end;
   bQuery.Close;
   bQuery.Destroy;
   Result := fail_cnt;
end;

procedure Calc_Professor_PaySum_Return(sid: string);
var
   aQuery: TADOQuery;
   nCnt: Integer;
   FDte, TDte: string;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      FDte := '';
      TDte := '';

            //겸직..
      {
            if (tad_JOBTYPE_CD = '20') or (tad_JOBTYPE_CD = '21') then
               FDte := Copy(tad_ADJMT_DT, 1, 4) + '0101'
                  //임상....
            else if (tad_JOBTYPE_CD = '23') then
               FDte := Copy(tad_ADJMT_DT, 1, 4) + '0201';
      }

   {///2009.10.27 2007년도 연말정산 시 서광석 교수 예외상황때문에 잠시 막은것을 풀지않아서
    //// P6005김성민교수 계산사항 문제가 발생하여 신정선쌤 확인후 수정
            // 촉탁교수
            if (tad_JOBTYPE_CD = '24') then
               FDte := Copy(tad_ADJMT_DT, 1, 4) + '0101'
            // 겸직, 임상....
            else
               FDte := Copy(tad_ADJMT_DT, 1, 4) + '0201';
  ///2009.10.27 P6005김성민교수 계산사항 반영  }

  // 2008-01-04   2007년도 연말정산 시 서광석 교수 예외상황때문에 잠시 막음
      FDte := Copy(tad_ADJMT_DT, 1, 4) + '0201';

      TDte := Copy(tad_ADJMT_DT, 1, 4) + '1231';

      // 현근무지 급여 총액을 먼저 구한다...
      //임상교수,겸직교수 2월분부터 다음해 1월까지 정산을 한다 ==> 급여총액에 대해
      //다섯개 항목을 뺀 현년도 1월 급여 총액 에 다음해 5개 항목에 대한 금액 합계금액  = 급여총액

{
         //진료수당,선택진료수당,선택진료연구비,국고연구보조비,성과급
         SQL.Add(' SELECT SUM(PY_T_SUM) PY_T_SUM,SUM(TRT_ALW + PRTRT_ALW + PROF_RSRCH + LDR_ALW + INCNTIV +  PROF_DENBN) PYTSUM FROM GBMOSALT');
         SQL.Add(' WHERE ID = ' + QuotedStr(sid) + '   ');
         SQL.Add('   AND PY_DT LIKE ' + QuotedStr(paymonth) + '   ');
         SQL.Add('   AND (TRT_ALW + PRTRT_ALW + PROF_RSRCH) > 0    ');

}

      with aQuery do
      begin
         // 1) 2월부터 12월까지 먼저 구한다.
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.add(' SELECT ID, PY_DT, PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, ');
         if (tad_JOBTYPE_CD = '23') then
            Sql.add('  (BNS + SPC_BNS + ATT_ALW + INCNTIV + PTRAIN_MN + TVAC_BON + OTH1_ALW) BNS, ')
               // 2006-05-22 15:30 인사계 신정선샘 & 최진호 계장님 협의 후 수정요청
            // 연말정산 상여부분 직원들 불리한점이 많으므로 현 시점으로부터 상여는 정기상여 + 특별상여 + 가계지원비 + 효도휴가비 + 대민업무지원비 로 변경해달라..
         else
            Sql.add('  (BNS + SPC_BNS + PTRAIN_MN + TVAC_BON + OTH1_ALW) BNS, ');
         // 2006-05-22 15:30 인사계 신정선샘 & 최진호 계장님 협의 후 수정요청
         // 연말정산 상여부분 직원들 불리한점이 많으므로 현 시점으로부터 상여는 정기상여 + 특별상여 + 가계지원비 + 효도휴가비 + 대민업무지원비 로 변경해달라..
         Sql.add('  OTH_D_MN1,EMP_INS,CAREINS_MN,NPEN_MONY,(PY_GATAX_C + BNS_GATAX_C) TAX,(PY_RES_TAX + BNS_RES_TAX) REX FROM GBMOSALT   WHERE 1 = 1');
         Sql.Add('   AND (PY_DT >= ' + QuotedStr(FDte) + ' AND  PY_DT <= ' + QuotedStr(TDte) + ' )');
         Sql.Add('   AND ID = ' + QuotedStr(Trim(sid)) + ' ');
         Sql.EndUpdate;
         ;
         SQLWriter(aQuery);
         Open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               tad_NOW_B_SUM := tad_NOW_B_SUM + FieldByName('BNS').AsFloat;
               ///* 현근무지　급여총액 => 누적총지급액 - 현근무지 상여총액 */
               tad_NOW_P_SUM := tad_NOW_P_SUM + FieldByName('PY_T_SUM').AsFloat +
                  FieldByName('NOREST_ALW').AsFloat + FieldByName('NPEN_DCSN').AsFloat;

               // 기납부세액(현근무지) 산출..
               tad_PENSI_AMT := tad_PENSI_AMT + FieldByName('NPEN_MONY').AsFloat;

               if tad_JOBTYPE1_CD = '4' then
//               if (tad_JOBTYPE1_CD = '4') or (tad_JOBTYPE1_CD = '5') then
               // 2007-11-23 단시간근무자 II 포함
               begin
                  if (Copy(aQuery.FieldByName('PY_DT').AsString, 5, 2) = '05') then
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat ;
                     //2013.01.09 신쌤 기타공제(OTH_D_MN1)는 과거 한번인가 사용했으나이제는 사용하지 않는다고 빼달라고하심
                      // + aQuery.FieldByName('OTH_D_MN1').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat ;
                     //2013.01.09 신쌤 기타공제(OTH_D_MN1)는 과거 한번인가 사용했으나이제는 사용하지 않는다고 빼달라고하심
                     //   + aQuery.FieldByName('OTH_D_MN1').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.

                     //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                     tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                     //2011.01.13 _2010 국민연금 추가에 따른 반영-end

                  end
                  else
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.
                     //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                     tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                     //2011.01.13 _2010 국민연금 추가에 따른 반영-end

                  end;

               end
               else
               begin
                  if (Copy(aQuery.FieldByName('PY_DT').AsString, 5, 2) = '04') or
                     (Copy(aQuery.FieldByName('PY_DT').AsString, 5, 2) = '08') then
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat ;
                        //2013.01.09 신쌤 기타공제(OTH_D_MN1)는 과거 한번인가 사용했으나이제는 사용하지 않는다고 빼달라고하심
                        //+ aQuery.FieldByName('OTH_D_MN1').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat   ;
                        //2013.01.09 신쌤 기타공제(OTH_D_MN1)는 과거 한번인가 사용했으나이제는 사용하지 않는다고 빼달라고하심
                        //+ aQuery.FieldByName('OTH_D_MN1').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.
                     //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                     tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                     //2011.01.13 _2010 국민연금 추가에 따른 반영-end

                  end
                  else
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.
                     //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                     tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                     //2011.01.13 _2010 국민연금 추가에 따른 반영-end

                  end;
               end;

{//2012.10.08 세금차액발생에 따라 -금액이 발생하여막음 -start
               //갑근세,주민세
               if FieldByName('TAX').AsFloat > 0 then
                  tad_NOW_JITAX := tad_NOW_JITAX + FieldByName('TAX').AsFloat;
               if FieldByName('REX').AsFloat > 0 then
                  tad_NOW_JSTAX := tad_NOW_JSTAX + FieldByName('REX').AsFloat;
//2012.10.08 세금차액발생에 따라 -금액이 발생하여막음 -end}
//2012.10.08 -start
                  tad_NOW_JITAX := tad_NOW_JITAX + FieldByName('TAX').AsFloat;
                  tad_NOW_JSTAX := tad_NOW_JSTAX + FieldByName('REX').AsFloat;
//2012.10.08 -end

               next;
            end;
            ///*  연근무지에 대한 추가 지급금을 현근무지 급여 총액에 합산.... */
            tad_NOW_P_SUM := tad_NOW_P_SUM - tad_NOW_B_SUM;
         end;
         //추가지급분...
         tad_NOW_P_SUM := tad_NOW_P_SUM + get_Other_Pay(tad_ID, tad_ADJMT_DT, '01');
         tad_NOW_B_SUM := tad_NOW_B_SUM + get_Other_Pay(tad_ID, tad_ADJMT_DT, '02');
         // tad_NOW_PB_SUM := tad_NOW_PB_SUM + get_Other_Pay(tad_ID, tad_ADJMT_DT, '15');
         // 2007년도에는 육아휴직, 산전후휴가 급여를 인정상여로 분류했으나, 2008년도에는 그밖의 비과세 항목으로 분류한다.

         // (33)항목의 보험료 및 하단의 고용보험료 따로 뺀 데이터에 대한 처리
         // 2007-11-02 신정선 : 박양호 선생 퇴직으로 인해 퇴직상여금 및 그에따른 고용보험료를 추가지급 관리 화면에 저장했을시 고용보험료부분에 대해서도
         // 고용보험료 항목에 추가시켜 달라..
         tad_INSURE_AMT := tad_INSURE_AMT + get_Other_Pay(tad_ID, tad_ADJMT_DT, '18');
         tad_EMP_AMT := tad_EMP_AMT + get_Other_Pay(tad_ID, tad_ADJMT_DT, '18');


         //전근무지ㅣ
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.add(' SELECT * FROM GBYRADJT_COMP ');
         Sql.add(' WHERE ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Sql.add('  AND ID  = :SID ');            //* 정산일자                     */
         Sql.EndUpdate;
         Parameters.ParamByName('ADJMT_YR').Value := Copy(tad_ADJMT_DT, 1, 4);
         Parameters.ParamByName('SID').Value := tad_ID;
         Open;
         if RecordCount > 0 then
         begin
            nCnt := 1;
            First;
            while not Eof do
            begin
               if nCnt = 1 then
               begin
                  tad_PRE_COMPNM1 := FieldByName('COMP_NM').AsString; //* 종전근무지명 */
                  tad_PRE_COMPNO1 := FieldByName('COMP_NO').AsString; //* 종전근무지등록번호*/
                  tad_PRE_P_SUM1 := FieldByName('PY_T_SUM').AsFloat; //* 종전근무지 급여 총액 */
                  tad_PRE_B_SUM1 := FieldByName('BNS_SUM').AsFloat; //* 종전근무지 상여 총액 */
                  tad_PRE_PB_SUM1 := FieldByName('S_BNS_SUM').AsFloat; //* 종전근무지 인정상여 총액 */
                  PRO_OTHER_TAX1 := FieldByName('OTAX_SUM').AsFloat; // 비과세
               end
               else
               begin
                  tad_PRE_COMPNM2 := FieldByName('COMP_NM').AsString; //* 종전근무지명 */
                  tad_PRE_COMPNO2 := FieldByName('COMP_NO').AsString; //* 종전근무지등록번호*/
                  tad_PRE_P_SUM2 := tad_PRE_P_SUM2 + FieldByName('PY_T_SUM').AsFloat; //* 종전근무지 급여 총액 */
                  tad_PRE_B_SUM2 := tad_PRE_B_SUM2 + FieldByName('BNS_SUM').AsFloat; //* 종전근무지 상여 총액 */
                  tad_PRE_PB_SUM2 := tad_PRE_PB_SUM2 + FieldByName('S_BNS_SUM').AsFloat;
                  //* 종전근무지 인정상여 총액 */
                  PRO_OTHER_TAX2 := tad_OTHER_TAX + FieldByName('OTAX_SUM').AsFloat; // 비과세
               end;
               ///기납부세액(종전근무지)산출....
               tad_INSURE_AMT := tad_INSURE_AMT + aQuery.FieldByName('HALT_SUM').AsFloat +
                  aQuery.FieldByName('EMPY_SUM').AsFloat;
               tad_PENSI_AMT := tad_PENSI_AMT + aQuery.FieldByName('PENS_SUM').AsFloat;
               tad_PRE_JITAX := tad_PRE_JITAX + aQuery.FieldByName('ITAX_SUM').AsFloat;
               tad_PRE_JSTAX := tad_PRE_JSTAX + aQuery.FieldByName('ITAX_D_SUM').AsFloat;
               INC(nCnt);
               Next;
            end;
         end;

       //*2011.05.13  -start 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년
       //종전근무지에 비과세가 있으면 총급여액에 합산해준다.
           //1.이전년도(2월~12월) 급여
            PRET_NOW_P_SUM  := tad_NOW_P_SUM+  tad_NOW_B_SUM +tad_PRE_P_SUM1+tad_PRE_B_SUM1 +tad_PRE_P_SUM2+tad_PRE_B_SUM2 +
                                PRO_OTHER_TAX1 +PRO_OTHER_TAX2  ;
           //2.이전년도(2월~12월) 소득세
            PRET_NOW_JITAX  := tad_NOW_JITAX;
           //3.이전년도(2월~12월)  주민세
            PRET_NOW_JSTAX  := tad_NOW_JSTAX;
       //*2011.05.13  -end 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년

      end;
   finally
      aQuery.Destroy;
   end;
end;

//당해년도 1월, 다음해 1월 급여 정산 작업...

procedure Calc_Professor_January_PaySum(sid: string); //임상,겸직교수 다음해 1월 급여,세금 계산
var
   cQuery: TADOQuery;
   iNTMP1, iNTMP2: Double;
   FDte, TDte: string;
begin
   i_NTMP1 := 0;                                  // 해당년도의 1월분에서...5개 항목을 뺀금액
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   try
      /// 해당년도 1월의 급여 총액에서 5개 항목의 합계를 뺀금액의 세금(갑근,주민) 계산
      /// 다음년도 1월의 5개 항목에 대한 세금
      ///                        에 대한 합계금액
      FDte := '';
      FDte := Copy(tad_ADJMT_DT, 1, 4) + '01%';
      TDte := '';
      TDte := IntToStr(StrToInt(Copy(tad_ADJMT_DT, 1, 4)) + 1) + '01%';

      cQuery := TADOQuery.Create(Application);
      cQuery.Connection := GBDMS.ADOConnection1;
      cQuery.LockType := ltBatchOptimistic;
      with cQuery do
      begin
         //if (tad_JOBTYPE_CD = '23') then
         // Modify.. 2004년도 연말정산 계산 오류로 2005년도에 임상교수에 대해서만 적용을 하였으나,
         // 2006년도 부터는 모든 교수에 대해 동일하게 계산처리.
     {//2009.10.27 2008년 촉탁교수 누락에 의한 조정 P6005김성민 교수
      //if (tad_JOBTYPE_CD = '21') or (tad_JOBTYPE_CD = '23') or (tad_JOBTYPE_CD = '20') then  }
                                                                                        //2012.01.16 촉탁전문의 추가
         if (tad_JOBTYPE_CD = '21') or (tad_JOBTYPE_CD = '23') or (tad_JOBTYPE_CD = '20') or (tad_JOBTYPE_CD = '24') or (tad_JOBTYPE_CD = '26')then
         // 2007년도 촉탁교수 서광석 오류로 인해 임시로 넣음 2008년도 연말정산시 없애도 무관 (2008-01-04)
         begin
            Sql.Clear;
            Sql.BeginUpdate;
            //8개항목이외의 급여 항목...2006년도 연말정산 6개의 항목에 토요진료수당 추가  2012년 교수진료수당 추가   RROF_ALW
            //*1월에 제외해야하는 항목은 NT_TEACH_S(/국고연구보조금*/), PROF_RSRCH(/*선택연구수당*/),PRTRT_ALW (/*선택진료수당*/),
            //*                          TRT_ALW   (/*진료수당*/),      PROF_DENBN(/*교수성과급*/) , OTH_DR    (/*차액보전금*/),
            //*                          UNFEE_MN  (/*토요진료수당*/,  RROF_ALW (/*교수진료수당*/) 을 포함한다.
            SQL.Add(' SELECT SUM(PY_T_SUM) PY_T_SUM, ');
            SQL.Add('        SUM(NT_TEACH_S  + PROF_RSRCH  + PRTRT_ALW + TRT_ALW  + OTH_DR + PROF_DENBN + ISNULL(UNFEE_MN,0)+ ISNULL(RROF_ALW,0)) PYTSUM, ');
            //SQL.Add('        SUM(TRT_ALW + PRTRT_ALW + PROF_RSRCH + LDR_ALW + INCNTIV +  PROF_DENBN) PYTSUM, ');
            if (tad_JOBTYPE_CD = '23') then
               Sql.add('  SUM(BNS + SPC_BNS + ATT_ALW + INCNTIV + PTRAIN_MN + TVAC_BON + OTH1_ALW) BNS, ')
                  // 2006-05-22 15:30 인사계 신정선샘 & 최진호 계장님 협의 후 수정요청
               // 연말정산 상여부분 직원들 불리한점이 많으므로 현 시점으로부터 상여는 정기상여 + 특별상여 + 가계지원비 + 효도휴가비 + 대민업무지원비 로 변경해달라..
            else
               Sql.add('  SUM(BNS + SPC_BNS + PTRAIN_MN + TVAC_BON + OTH1_ALW) BNS, ');
            // 2006-05-22 15:30 인사계 신정선샘 & 최진호 계장님 협의 후 수정요청
            // 연말정산 상여부분 직원들 불리한점이 많으므로 현 시점으로부터 상여는 정기상여 + 특별상여 + 가계지원비 + 효도휴가비 + 대민업무지원비 로 변경해달라..
{//2012.10.08 세금 차액2012.09 따른 막음-start
            SQL.Add('        SUM(CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END) TAX, ');
            SQL.Add('        SUM(CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END) REX,  ');
//2012.10.08 세금 차액2012.09 따른 막음-end }
//2012.10.08-start
            SQL.Add('        SUM(PY_GATAX_C + BNS_GATAX_C) TAX, ');
            SQL.Add('        SUM(PY_RES_TAX + BNS_RES_TAX) REX,  ');
//2012.10.08-end
            Sql.add('     SUM(EMP_INS) EMP_INS,SUM(CAREINS_MN) CAREINS_MN,SUM(NPEN_MONY) NPEN_MONY FROM GBMOSALT');
            SQL.Add(' WHERE ID = ' + QuotedStr(sid) + '   ');
            SQL.Add('   AND PY_DT LIKE ' + QuotedStr(FDte) + '   ');
//2011.02.14 장주혜교수때문에 추가
//            SQL.Add('   AND (TRT_ALW + PRTRT_ALW + PROF_RSRCH) > 0    ');
            Sql.EndUpdate;
            Open;
            ///해당년도의 1월분에서...5개 항목을 뺀금액
            i_NTMP1 := Fields[0].AsFloat - Fields[1].AsFloat - Fields[2].AsFloat;


      //*2011.05.13  -start 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년
           //1.이전년도1월총급여
             PRO_PREJ_NOW_P_SUM  :=Fields[0].AsFloat ;
           //2.이전년도1월 6항목제외급여
             PRO_PREJ_NOW_P_SUM1  :=  Fields[0].AsFloat - Fields[1].AsFloat ;
           //3.이전년도1월 6항목 급여
              PRO_PREJ_NOW_P_SUM6 := Fields[1].AsFloat ;
      //*2011.05.13  -end 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년


            //연말정산 급여총액에 당해년도 5개 항목
            tad_NOW_P_SUM := tad_NOW_P_SUM + i_NTMP1;
            tad_NOW_B_SUM := tad_NOW_B_SUM + FieldByName('BNS').AsFloat;
            tad_NOW_JITAX := tad_NOW_JITAX + FieldByName('TAX').AsFloat;
            tad_NOW_JSTAX := tad_NOW_JSTAX + FieldByName('REX').AsFloat;
            // 기납부세액(현근무지) 산출..
            tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat + FieldByName('CAREINS_MN').AsFloat;

            tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
            tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat; // 건강보험료
            // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.

            //2011.01.13 _2010 국민연금 추가에 따른 반영-start
            tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat   ;
            //2011.01.13 _2010 국민연금 추가에 따른 반영-end

            tad_PENSI_AMT := tad_PENSI_AMT + FieldByName('NPEN_MONY').AsFloat;  //연금공제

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
         SQL.Add(' SELECT SUM(PY_T_SUM) PY_T_SUM, SUM(NT_TEACH_S  + PROF_RSRCH  + PRTRT_ALW + TRT_ALW  + PROF_DENBN  + OTH_DR + ISNULL(UNFEE_MN,0)+ ISNULL(RROF_ALW,0)) PYTSUM,  ');
{//2012.10.08 세금 차액2012.09 따른 막음-start
         SQL.Add('        SUM(CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END) TAX, ');
         SQL.Add('        SUM(CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END) REX  FROM GBMOSALT');
//2012.10.08 세금 차액2012.09 따른 막음-end}
//2012.10.08-start
         SQL.Add('        SUM(PY_GATAX_C + BNS_GATAX_C) TAX, ');
         SQL.Add('        SUM(PY_RES_TAX + BNS_RES_TAX) REX  FROM GBMOSALT');
//2012.10.08-end
         SQL.Add(' WHERE ID = ' + QuotedStr(sid) + '   ');
         SQL.Add('   AND PY_DT LIKE ' + QuotedStr(TDte) + '   ');

//2011.02.14 장주혜교수때문에 추가
//         SQL.Add('   AND (TRT_ALW + PRTRT_ALW + PROF_RSRCH) > 0    ');
         Sql.EndUpdate;
         Open;

         //연말정산 급여총액에 당해년도 5개 항목
         tad_NOW_P_SUM := tad_NOW_P_SUM + Fields[1].AsFloat;

         i_NTMP1 := Fields[0].AsFloat - Fields[1].AsFloat; ///해당년도의 1월분에서...5개 항목을 뺀금액
      //*2011.05.13  -start 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년
           //1..다음년도1월총급여
             PRO_PASTJ_NOW_P_SUM  :=Fields[0].AsFloat ;
           //2.다음년도1월 6항목제외급여
             PRO_PASTJ_NOW_P_SUM1  :=  Fields[0].AsFloat - Fields[1].AsFloat ;
           //3.다음년도1월 6항목 급여
              PRO_PASTJ_NOW_P_SUM6 := Fields[1].AsFloat ;
      //*2011.05.13  -end 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년

      end;
   finally
      cQuery.Destroy;
   end;
end;

//당해년도 1월, 다음해 1월 급여 정산 작업...

procedure Calc_Professor_January_RaxSum(sid: string); //임상,겸직교수 다음해 1월 급여,세금 계산
var
   cQuery: TADOQuery;
   iNTMP1, iNTMP2: Double;
   FDte, TDte: string;
begin
   i_NTMP1 := 0;                                  // 해당년도의 1월분에서...5개 항목을 뺀금액
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   try
      /// 해당년도 1월의 급여 총액에서 5개 항목의 합계를 뺀금액의 세금(갑근,주민) 계산
      /// 다음년도 1월의 5개 항목에 대한 세금
      ///                        에 대한 합계금액
      FDte := '';
      FDte := Copy(tad_ADJMT_DT, 1, 4) + '01%';
      TDte := '';
      TDte := IntToStr(StrToInt(Copy(tad_ADJMT_DT, 1, 4)) + 1) + '01%';

      cQuery := TADOQuery.Create(Application);
      cQuery.Connection := GBDMS.ADOConnection1;
      cQuery.LockType := ltBatchOptimistic;
      with cQuery do
      begin
         //if (tad_JOBTYPE_CD = '23') then
         // Modify.. 2004년도 연말정산 계산 오류로 2005년도에 임상교수에 대해서만 적용을 하였으나,
         // 2006년도 부터는 모든 교수에 대해 동일하게 계산처리.
       {//2009.10.27 2008년 촉탁교수 누락에 의한 조정 P6005김성민 교수
      //if (tad_JOBTYPE_CD = '21') or (tad_JOBTYPE_CD = '23') or (tad_JOBTYPE_CD = '20') then  }
                                                                                     //2012.01.16 촉탁전문의추가
         if (tad_JOBTYPE_CD = '21') or (tad_JOBTYPE_CD = '23') or (tad_JOBTYPE_CD = '20') or (tad_JOBTYPE_CD = '24')or (tad_JOBTYPE_CD = '26') then
         // 2007년도 촉탁교수 서광석 오류로 인해 임시로 넣음 2008년도 연말정산시 없애도 무관 (2008-01-04)
         begin
            Sql.Clear;
            Sql.BeginUpdate;
            //진료수당,선택진료수당,선택진료연구비,국고연구보조비,차액보전금
{//2012.10.08 세금 차액2012.09 따른 막음-start
            SQL.Add(' SELECT SUM(CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END) TAX , ');
            SQL.Add('        SUM(CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END) REX  FROM GBMOSALT');
//2012.10.08 세금 차액2012.09 따른 막음-end}
//2012.10.08 -start
            SQL.Add(' SELECT SUM(PY_GATAX_C + BNS_GATAX_C) TAX , ');
            SQL.Add('        SUM(PY_RES_TAX + BNS_RES_TAX) REX  FROM GBMOSALT');
//2012.10.08 -end
            SQL.Add(' WHERE ID = ' + QuotedStr(sid) + '   ');
            SQL.Add('   AND PY_DT LIKE ' + QuotedStr(FDte) + '   ');
//2011.02.14 장주혜교수때문에 추가
//            SQL.Add('   AND (TRT_ALW + PRTRT_ALW + PROF_RSRCH) > 0    ');
            Sql.EndUpdate;
            Open;
            /// 연말정산 해당연도 1월 급여에 대한 기납부액 산정처리
            gby_gbx_calc01_proc('2', FDte, tad_ID, '0'); //원본...

            iNTMP2 := tmo_PY_GATAX_C + tmo_BNS_GATAX_C;

      //*2011.05.13  -start 예를들면 2010년연말정산기준이면 이전년이라 함은 2010년
           //1.이전년도
            PRO_PREJ_DT   :=copy(FDte,1,6);
           //2.이전년도 총 소득세*/
            PRO_PRE_NOW_JITAX  := tad_NOW_JITAX ;
           //3.이전년도 총 주민세*/
            PRO_PRE_NOW_JSTAX  := tad_NOW_JSTAX ;
           //4.이전년도 1월 소득세
            PRO_PREJ_NOW_JITAX :=cQuery.FieldByName('TAX').AsFloat ;
           //5.이전년도 1월 주민세
            PRO_PREJ_NOW_JSTAX  :=cQuery.FieldByName('REX').AsFloat ;
           //6.이전년도1월 6항목제외소득세
             PRO_PREJ_NOW_JITAX1  :=(tmo_PY_GATAX_C + tmo_BNS_GATAX_C);
           //7.이전년도1월 6항목제외주민세
            PRO_PREJ_NOW_JSTAX1  := (tmo_PY_RES_TAX + tmo_BNS_RES_TAX);
           //8.이전년도1월 6항목 소득세
             PRO_PREJ_NOW_JITAX6 :=(cQuery.FieldByName('TAX').AsFloat - (tmo_PY_GATAX_C + tmo_BNS_GATAX_C)) ;
           //9.이전년도1월 6항목  주민세
             PRO_PREJ_NOW_JSTAX6 :=(cQuery.FieldByName('REX').AsFloat - (tmo_PY_RES_TAX + tmo_BNS_RES_TAX));
{  Calc_Professor_January_PaySum(tad_ID)에서 밀어넣는다.
        //10.이전년도1월총급여
             PRO_PREJ_NOW_P_SUM  :=tmo_PY_T_SUM ;
           //11.이전년도1월 6항목제외급여
             PRO_PREJ_NOW_P_SUM1  :=  (tmo_PY_T_SUM) -
                                      (tmo_NT_TEACH_S + tmo_PROF_RSRCH + tmo_PRTRT_ALW + tmo_TRT_ALW + tmo_PROF_DENBN + tmo_OTH_DR + tmo_UNFEE_MN) ;
           //12.이전년도1월 6항목 급여
              PRO_PREJ_NOW_P_SUM6 := (tmo_NT_TEACH_S + tmo_PROF_RSRCH + tmo_PRTRT_ALW + tmo_TRT_ALW + tmo_PROF_DENBN + tmo_OTH_DR + tmo_UNFEE_MN);
}
      //*2011.05.13  end

            if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) >= 0 then
            begin
               tad_NOW_JITAX := tad_NOW_JITAX - (cQuery.FieldByName('TAX').AsFloat -
                  (tmo_PY_GATAX_C + tmo_BNS_GATAX_C));
            end;

            if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) >= 0 then
            begin
               tad_NOW_JSTAX := tad_NOW_JSTAX - (cQuery.FieldByName('REX').AsFloat -
                  (tmo_PY_RES_TAX + tmo_BNS_RES_TAX));
            end;
         end;

         Sql.Clear;
         Sql.BeginUpdate;
         //진료수당,선택진료수당,선택진료연구비,국고연구보조비,성과급, 차액보전금
{//2012.10.08 세금 차액2012.09 따른 막음-start
         SQL.Add(' SELECT ISNULL(SUM(CASE WHEN (PY_GATAX_C + BNS_GATAX_C) < 0 THEN 0 ELSE (PY_GATAX_C + BNS_GATAX_C) END),0) TAX , ');
         SQL.Add('        ISNULL(SUM(CASE WHEN (PY_RES_TAX + BNS_RES_TAX) < 0 THEN 0 ELSE (PY_RES_TAX + BNS_RES_TAX) END),0) REX  FROM GBMOSALT');
}
//2012.10.08 -start
            SQL.Add(' SELECT SUM(PY_GATAX_C + BNS_GATAX_C) TAX , ');
            SQL.Add('        SUM(PY_RES_TAX + BNS_RES_TAX) REX  FROM GBMOSALT');
//2012.10.08 -end

         SQL.Add(' WHERE ID = ' + QuotedStr(sid) + '   ');
         SQL.Add('   AND PY_DT LIKE ' + QuotedStr(TDte) + '   ');
//2011.02.14 장주혜교수때문에 추가
//         SQL.Add('   AND (TRT_ALW + PRTRT_ALW + PROF_RSRCH) > 0    ');
         Sql.EndUpdate;
         Open;

         begin
           /// 연말정산 다음연도  1월 급여에 대한 기납부액 산정처리
           gby_gbx_calc01_proc('1', TDte, tad_ID, '0'); //원본...

           iNTMP2 := tmo_PY_GATAX_C + tmo_BNS_GATAX_C;

      //*2011.05.13  -start 예를들면 2010년연말정산기준이면 다음년이라 함은 2011년
           //1.다음년도
            PRO_PASTJ_DT       := copy(TDte,1,6) ;
           //2.다음년도 1월 소득세
            PRO_PASTJ_NOW_JITAX :=cQuery.FieldByName('TAX').AsFloat ;
           //3.다음년도 1월 주민세
            PRO_PASTJ_NOW_JSTAX :=cQuery.FieldByName('REX').AsFloat ;
           //4.다음년도1월 6항목제외소득세
             PRO_PASTJ_NOW_JITAX1  :=(tmo_PY_GATAX_C + tmo_BNS_GATAX_C);
           //5.다음년도1월 6항목제외주민세
            PRO_PASTJ_NOW_JSTAX1  := (tmo_PY_RES_TAX + tmo_BNS_RES_TAX);
           //6.다음년도1월 6항목 소득세
             PRO_PASTJ_NOW_JITAX6 :=(cQuery.FieldByName('TAX').AsFloat - (tmo_PY_GATAX_C + tmo_BNS_GATAX_C)) ;
           //7.다음년도1월 6항목  주민세
             PRO_PASTJ_NOW_JSTAX6 :=(cQuery.FieldByName('REX').AsFloat - (tmo_PY_RES_TAX + tmo_BNS_RES_TAX));
{Calc_Professor_January_PaySum(tad_ID)에서 밀어넣는다.
          //8.다음년도1월총급여
             PRO_PASTJ_NOW_P_SUM  :=tmo_PY_T_SUM ;
           //9.다음년도1월 6항목제외급여
             PRO_PASTJ_NOW_P_SUM1  :=  (tmo_PY_T_SUM) -
                                      (tmo_NT_TEACH_S + tmo_PROF_RSRCH + tmo_PRTRT_ALW + tmo_TRT_ALW + tmo_PROF_DENBN + tmo_OTH_DR + tmo_UNFEE_MN) ;
           //10.다음년도1월 6항목 급여
              PRO_PASTJ_NOW_P_SUM6 := (tmo_NT_TEACH_S + tmo_PROF_RSRCH + tmo_PRTRT_ALW + tmo_TRT_ALW + tmo_PROF_DENBN + tmo_OTH_DR + tmo_UNFEE_MN);
}
      //*2011.05.13  end

      //**급여계 (해당년 연말정산 급여계 금액 ) 2~12월 PRET_NOW_P_SUM  + 2010년 1월급여 6항목제외 PRO_PREJ_NOW_P_SUM1  + 2011년 1월급여 6항목 PRO_PASTJ_NOW_P_SUM6
          T_P_SUM := PRET_NOW_P_SUM +PRO_PREJ_NOW_P_SUM1+PRO_PASTJ_NOW_P_SUM6 -tad_OTHER_TAX ;// 비과세
      //**기납부 소득세 (해당년 연말정산 기납부 소득세 계 금액 )  이전년 총 소득세 - 이전년 6항목 + 다음년 6항목
          T_JITAX :=PRO_PRE_NOW_JITAX -PRO_PREJ_NOW_JITAX6+PRO_PASTJ_NOW_JITAX6 ;
      //**기납부 주민세 (해당년 연말정산 기납부 주민세 계 금액 )
          T_JSTAX :=PRO_PRE_NOW_JSTAX -PRO_PREJ_NOW_JSTAX6+PRO_PASTJ_NOW_JSTAX6 ;

         //2월~12월 급여액에서 비과세를 빼줄려면 여기서 한번 더해줘야 빠진다.이유는 모르겠음..
          PRET_NOW_P_SUM   :=PRET_NOW_P_SUM       -tad_OTHER_TAX ;


           if (tmo_PY_GATAX_C + tmo_BNS_GATAX_C) >= 0 then
           begin
              tad_NOW_JITAX := tad_NOW_JITAX + (cQuery.FieldByName('TAX').AsFloat -
                 (tmo_PY_GATAX_C + tmo_BNS_GATAX_C));
           end;

           if (tmo_PY_RES_TAX + tmo_BNS_RES_TAX) >= 0 then
           begin
              tad_NOW_JSTAX := tad_NOW_JSTAX + (cQuery.FieldByName('REX').AsFloat -
                 (tmo_PY_RES_TAX + tmo_BNS_RES_TAX));
           end;
         end;
      end;
   finally
      cQuery.Destroy;
   end;
end;

/// 근무처별 소득공제 구한다.

procedure Calc_PaySum_Return(sid: string);
var
   aQuery: TADOQuery;
   nCnt: Integer;
   sYear: string;
  ad_HALT_SUM  ,         ad_HALT_SUM2      ,
  ad_EMPY_SUM  ,         ad_EMPY_SUM2      ,
  ad_PENS_SUM  ,         ad_PENS_SUM2      ,
  ad_ITAX_SUM  ,         ad_ITAX_SUM2      ,
  ad_ITAX_D_SUM,         ad_ITAX_D_SUM2    :double ;

begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
   //2011.02.08 종전근무지 1개이상 발생하여 추가 -start
   ad_HALT_SUM    := 0;
   ad_EMPY_SUM    := 0;
   ad_PENS_SUM    := 0;
   ad_ITAX_SUM    := 0;
   ad_ITAX_D_SUM  := 0;

   ad_HALT_SUM2     := 0;
   ad_EMPY_SUM2     := 0;
   ad_PENS_SUM2     := 0;
   ad_ITAX_SUM2     := 0;
   ad_ITAX_D_SUM2  := 0;
 //2011.02.08 종전근무지 1개이상 발생하여 추가 -end

   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      sYear := '';
      sYear := IntToStr(StrToInt(Copy(tad_ADJMT_DT, 1, 4)) + 1) + '0131';
      // 현근무지 급여 총액을 먼저 구한다...
      //단시간은 2월분부터 다음해 1월까지 정산을 한다 ==> 급여총액에 대해
      // 단... 기납부 세액은 1월부터 적용이 된다..올해년도로..
      with aQuery do
      begin
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.add(' SELECT ID, PY_DT, ISNULL(PY_T_SUM, 0) PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, ');
         if (tad_JOBTYPE_CD = '23') then begin
             Sql.add('  (ISNULL(BNS, 0) + ISNULL(SPC_BNS, 0) + ISNULL(ATT_ALW, 0) + ISNULL(INCNTIV, 0) + ISNULL(PTRAIN_MN, 0) + ISNULL(TVAC_BON, 0) + ISNULL(OTH1_ALW, 0)) BNS, ') ;
             Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
             //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
             Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
             //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end

            end
               // 2006-05-22 15:30 인사계 신정선샘 & 최진호 계장님 협의 후 수정요청
            // 연말정산 상여부분 직원들 불리한점이 많으므로 현 시점으로부터 상여는 정기상여 + 특별상여 + 가계지원비 + 효도휴가비 + 대민업무지원비 로 변경해달라..
         else
         begin
         //   Sql.add('  (BNS + SPC_BNS + PTRAIN_MN + TVAC_BON + OTH1_ALW) BNS, ');
         // 2006-05-22 15:30 인사계 신정선샘 & 최진호 계장님 협의 후 수정요청
         // 연말정산 상여부분 직원들 불리한점이 많으므로 현 시점으로부터 상여는 정기상여 + 특별상여 + 가계지원비 + 효도휴가비 + 대민업무지원비 로 변경해달라..
             Sql.add('  (ISNULL(BNS, 0) + ISNULL(SPC_BNS, 0) + ISNULL(ATT_ALW, 0) + ISNULL(INCNTIV, 0) + ISNULL(PTRAIN_MN, 0) + ISNULL(TVAC_BON, 0) + ISNULL(OTH1_ALW, 0) + ISNULL(SP_C_ALW, 0)) BNS, ');
            // 2007-11-26 업무지원비(SP_C_ALW)는 대민지원비(OTH1_ALW) 쪽으로 우선 포함시켜서 중간정산자
            // (목난새 D7016 : 2007-11-11)들 은 계산되도록 할것.

             Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
             //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
             Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
             //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end
         end;




{//2011.04.14  단시간 1의 경우 2010년까지는 아래의 로직 적용
//            (원래 단시간1은 익월에 급여가 지급되었기 때문에 아래와같이 반영했으나 2011년에는 일반직과 동일하게 간다.)
//2011.04.14까지 사용본 -start
         if tad_JOBTYPE1_CD <> '4' then
         // if (tad_JOBTYPE1_CD = '1') or (tad_JOBTYPE1_CD = '2') or (tad_JOBTYPE1_CD = '3') or (tad_JOBTYPE1_CD = '5') then
         // 2008-03-18 단시간근무자 II 포함. (신정선 요청)
         // 2007-11-23 단시간근무자 II 포함시킬것.
         begin
            Sql.add(' AND SUBSTRING(PY_DT,1,4) = ' + QuotedStr(Copy(Trim(tad_ADJMT_DT), 1, 4)) + ' ');
         end
         else
         begin
            Sql.Add('   AND  (PY_DT  BETWEEN SUBSTRING(' + QuotedStr(Trim(tad_ADJMT_DT)) + ',1,4)||''0201'' ');
            Sql.Add('                    AND SUBSTRING(' + QuotedStr(Trim(tad_ADJMT_DT)) + ',1,4)||''1231'') ');
         end;
//2011.04.14  단시간 1의 경우 2010년까지는 아래의 로직 적용
//            (원래 단시간1은 익월에 급여가 지급되었기 때문에 아래와같이 반영했으나 2011년에는 일반직과 동일하게 간다.)
//2011.04.14까지 사용본  -end}

//2011.04.14 2011년부터 일반직과 동일하게 적용한다 -D7086 2011.01.1`2011.03.31 2011년 급여합산 신정선쌤 전화요청  13:50 -start
         if (tad_JOBTYPE1_CD = '4') and (copy(tad_ADJMT_DT,1,4) < '2011')    then
           begin
            Sql.Add('   AND  (PY_DT  BETWEEN SUBSTRING(' + QuotedStr(Trim(tad_ADJMT_DT)) + ',1,4)||''0201'' ');
            Sql.Add('                    AND SUBSTRING(' + QuotedStr(Trim(tad_ADJMT_DT)) + ',1,4)||''1231'') ');
           end
         else
           begin
            Sql.add(' AND SUBSTRING(PY_DT,1,4) = ' + QuotedStr(Copy(Trim(tad_ADJMT_DT), 1, 4)) + ' ');
           end ;
//2011.04.14 2011년부터 일반직과 동일하게 적용한다 -D7086 2011.01.1`2011.03.31 2011년 급여합산 신정선쌤 전화요청  13:50 -end

         Sql.add('  AND ID  = ' + QuotedStr(Trim(tad_ID)) + ' '); //* 정산일자                     */


        IF (Trim(C_TvacBon1) = '0') and (Trim(C_TvacBon2) = '0') THEN
         BEgin
{//2011.04.14  단시간 1의 경우 2010년까지는 아래의 로직 적용
//            (원래 단시간1은 익월에 급여가 지급되었기 때문에 아래와같이 반영했으나 2011년에는 일반직과 동일하게 간다.)
//             if tad_JOBTYPE1_CD = '4' then            2011.04.14까지 사용본   }

//2011.04.14 2011년부터 일반직과 동일하게 적용한다 -D7086 2011.01.1`2011.03.31 2011년 급여합산 신정선쌤 전화요청  13:50 -start
           if (tad_JOBTYPE1_CD = '4') and (copy(tad_ADJMT_DT,1,4) < '2011')    then
//2011.04.14 2011년부터 일반직과 동일하게 적용한다 -D7086 2011.01.1`2011.03.31 2011년 급여합산 신정선쌤 전화요청  13:50 -end

            //if (tad_JOBTYPE1_CD = '4') or (tad_JOBTYPE1_CD = '5') then
            // 2007-11-23 단시간근무자 II 포함시킬것.
            begin
              //Sql.Add('  AND  (ISNULL(NOREST_ALW, 0) + ISNULL(NPEN_DCSN, 0)) = 0 ');
              //2007-12-24  당해년도 2월부터 12월 사이를 먼저 구하되 그 사이 퇴직시 퇴직연차수당이 발생할수 있다. 그러므로 조건에서 제외.
               Sql.add('  UNION ALL ');
               Sql.add(' SELECT ID, PY_DT, 0 PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, 0 BNS, ');
               Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
               Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(tad_ADJMT_DT), 1, 4)) + '||''01'' ');
               Sql.Add('   AND  (ISNULL(NOREST_ALW, 0) + ISNULL(NPEN_DCSN, 0)) <> 0 ');
               Sql.add('   AND ID  = ' + QuotedStr(Trim(tad_ID)) + ' '); //* 정산일자                     */
              //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
               Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
             //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end

               Sql.add('  UNION ALL ');
               Sql.add(' SELECT ID, PY_DT, ISNULL(PY_T_SUM, 0) PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, 0 BNS, ');
               Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
               Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(sYear), 1, 6)) + ' ');
               Sql.Add('   AND  TVAC_BON = 0 ');
               Sql.Add('   AND  (ISNULL(NOREST_ALW, 0) + ISNULL(NPEN_DCSN, 0)) = 0 ');
               Sql.add('   AND  ID  = ' + QuotedStr(Trim(tad_ID)) + ' '); //* 정산일자                     */
              //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
               Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
             //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end
            end;
         ENd
        ELSE
         BEgin
{//2011.04.14  단시간 1의 경우 2010년까지는 아래의 로직 적용
//            (원래 단시간1은 익월에 급여가 지급되었기 때문에 아래와같이 반영했으나 2011년에는 일반직과 동일하게 간다.)
//             if tad_JOBTYPE1_CD = '4' then            2011.04.14까지 사용본   }

//2011.04.14 2011년부터 일반직과 동일하게 적용한다 -D7086 2011.01.1`2011.03.31 2011년 급여합산 신정선쌤 전화요청  13:50 -start
           if (tad_JOBTYPE1_CD = '4') and (copy(tad_ADJMT_DT,1,4) < '2011')    then
//2011.04.14 2011년부터 일반직과 동일하게 적용한다 -D7086 2011.01.1`2011.03.31 2011년 급여합산 신정선쌤 전화요청  13:50 -end
              //if (tad_JOBTYPE1_CD = '4') or (tad_JOBTYPE1_CD = '5') then
               // 2007-11-23 단시간근무자 II 포함
              Begin
               //Sql.Add('  AND  (ISNULL(NOREST_ALW, 0) + ISNULL(NPEN_DCSN, 0)) = 0 ');
               //2007-12-24  당해년도 2월부터 12월 사이를 먼저 구하되 그 사이 퇴직시 퇴직연차수당이 발생할수 있다. 그러므로 조건에서 제외.
               //정산연도의 연월차 내역 포함...
               Sql.add('  UNION ALL ');
               Sql.add(' SELECT ID, PY_DT, ISNULL(PY_T_SUM, 0) PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, 0 BNS, ');
               Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
               Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(tad_ADJMT_DT), 1, 4)) + '||''01'' ');
               Sql.Add('   AND  (ISNULL(NOREST_ALW, 0) + ISNULL(NPEN_DCSN, 0)) <> 0 ');
               Sql.add('   AND ID  = ' + QuotedStr(Trim(tad_ID)) + ' '); //* 정산일자                     */
              //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
               Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
             //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end

               //실제 지급된 급여(효도휴가비를 제외한 급여
               Sql.add('  UNION ALL ');
               Sql.add(' SELECT ID, PY_DT, ISNULL(PY_T_SUM, 0) PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, 0 BNS, ');
               Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
               Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(sYear), 1, 6)) + ' ');
               Sql.Add('   AND  (ISNULL(TVAC_BON, 0) = 0 AND ISNULL(PTM_PTMPY, 0) <> 0)');
               Sql.Add('   AND  (ISNULL(NOREST_ALW, 0) + ISNULL(NPEN_DCSN, 0)) = 0 ');
               Sql.add('   AND  ID  = ' + QuotedStr(Trim(tad_ID)) + ' '); //* 정산일자                     */
              //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
               Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
              //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end

                 if Trim(C_TvacBon1) = '1' then
                 begin
                    Sql.add('  UNION ALL ');
                    Sql.add(' SELECT ID, PY_DT, ISNULL(PY_T_SUM, 0) PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, 0 BNS, ');
                    Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
                 //Sql.Add('   AND  (SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(tad_ADJMT_DT), 1, 4)) + '||''01'' ');
                 //Sql.Add('    OR   SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(tad_ADJMT_DT), 1, 4)) + '||''02'') ');
                    Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(tad_ADJMT_DT), 1, 4)) + '||''01'' ');
                    Sql.Add('   AND  (ISNULL(TVAC_BON, 0) <> 0 AND ISNULL(PTM_PTMPY, 0) = 0)');
                    Sql.add('   AND ID  = ' + QuotedStr(Trim(tad_ID)) + ' '); //* 정산일자                     */
                //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
                 Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
               //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end
                 end;
                 //실제 지급된 급여(효도휴가비가 포함된급여
                 if Trim(C_TvacBon2) = '1' then
                 begin
                    Sql.add('  UNION ALL ');
                    Sql.add(' SELECT ID, PY_DT, ISNULL(PY_T_SUM, 0) PY_T_SUM, ISNULL(NOREST_ALW, 0) NOREST_ALW, ISNULL(NPEN_DCSN, 0) NPEN_DCSN, 0 BNS, ');
                    Sql.add('  ISNULL(OTH_D_MN1, 0) OTH_D_MN1, ISNULL(EMP_INS, 0) EMP_INS, ISNULL(CAREINS_MN, 0) CAREINS_MN, ISNULL(NPEN_MONY, 0) NPEN_MONY FROM GBMOSALT   WHERE 1 = 1');
                   // Sql.Add('   AND  (SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(sYear), 1, 4)) + '||''01'' ');
                   // Sql.Add('    OR   SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(sYear), 1, 4)) + '||''02'') ');
                    Sql.Add('   AND  SUBSTRING(PY_DT,1,6) = ' + QuotedStr(Copy(Trim(sYear), 1, 4)) + '||''01'' ');
                    Sql.Add('   AND  (ISNULL(TVAC_BON, 0) <> 0)');
                    Sql.add('   AND  ID  = ' + QuotedStr(Trim(tad_ID)) + ' '); //* 정산일자                     */
                //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
                 Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
               //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end
                 end;
              End;
         ENd;

         Sql.EndUpdate;
         sql.SaveToFile('c:\111.txt');
         SQLWriter(aQuery);
         Open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               tad_NOW_B_SUM := tad_NOW_B_SUM + FieldByName('BNS').AsFloat;
               ///* 현근무지　급여총액 => 누적총지급액 - 현근무지 상여총액 */
               tad_NOW_P_SUM := tad_NOW_P_SUM + FieldByName('PY_T_SUM').AsFloat;
               {
            if tad_JOBTYPE1_CD <> '4' then
               tad_NOW_P_SUM := tad_NOW_P_SUM + FieldByName('PY_T_SUM').AsFloat
            else
               tad_NOW_P_SUM := tad_NOW_P_SUM + FieldByName('PY_T_SUM').AsFloat +
                  FieldByName('NOREST_ALW').AsFloat + FieldByName('NPEN_DCSN').AsFloat;
            }

            // 기납부세액(현근무지) 산출..
               tad_PENSI_AMT := tad_PENSI_AMT + FieldByName('NPEN_MONY').AsFloat;

               if tad_JOBTYPE1_CD = '4' then
//               if (tad_JOBTYPE1_CD = '4') or (tad_JOBTYPE1_CD = '5') then
               // 2007-11-23 단시간근무자 II 포함
               begin
                  if (Copy(aQuery.FieldByName('PY_DT').AsString, 5, 2) = '05') then
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat
                        + aQuery.FieldByName('OTH_D_MN1').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat
                        + aQuery.FieldByName('OTH_D_MN1').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                   tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-end


                  end
                  else
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                   tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-end

                  end;

               end
               else
               begin
                  if (Copy(aQuery.FieldByName('PY_DT').AsString, 5, 2) = '04') or
                     (Copy(aQuery.FieldByName('PY_DT').AsString, 5, 2) = '08') then
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat
                        + aQuery.FieldByName('OTH_D_MN1').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat
                        + aQuery.FieldByName('OTH_D_MN1').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                   tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-end

                  end
                  else
                  begin
                     tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('EMP_INS').AsFloat +
                        FieldByName('CAREINS_MN').AsFloat;

                     tad_EMP_AMT := tad_EMP_AMT + FieldByName('EMP_INS').AsFloat; // 고용보험료
                     tad_CAREINS_AMT := tad_CAREINS_AMT + FieldByName('CAREINS_MN').AsFloat; // 건강보험료
                     // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-start
                   tad_NPEN_MONY := tad_NPEN_MONY + FieldByName('NPEN_MONY').AsFloat
                   //2011.01.13 _2010 국민연금 추가에 따른 반영-end

                  end;
               end;

               //tad_PENSI_AMT := tad_PENSI_AMT + FieldByName('NPEN_MONY').AsFloat;
               next;
            end;
            ///*  연근무지에 대한 추가 지급금을 현근무지 급여 총액에 합산.... */
            tad_NOW_P_SUM := tad_NOW_P_SUM - tad_NOW_B_SUM;
         end;
         tad_NOW_P_SUM := tad_NOW_P_SUM + get_Other_Pay(tad_ID, tad_ADJMT_DT, '01');
         tad_NOW_B_SUM := tad_NOW_B_SUM + get_Other_Pay(tad_ID, tad_ADJMT_DT, '02');
         // tad_NOW_PB_SUM := tad_NOW_PB_SUM + get_Other_Pay(tad_ID, tad_ADJMT_DT, '15');
         // 2007년도에는 육아휴직, 산전후휴가 급여를 인정상여로 분류했으나, 2008년도에는 그밖의 비과세 항목으로 분류한다.

         // (33)항목의 보험료 및 하단의 고용보험료 따로 뺀 데이터에 대한 처리
         // 2007-11-02 신정선 : 박양호 선생 퇴직으로 인해 퇴직상여금 및 그에따른 고용보험료를 추가지급 관리 화면에 저장했을시 고용보험료부분에 대해서도
         // 고용보험료 항목에 추가시켜 달라..
         tad_INSURE_AMT := tad_INSURE_AMT + get_Other_Pay(tad_ID, tad_ADJMT_DT, '18');
         tad_EMP_AMT := tad_EMP_AMT + get_Other_Pay(tad_ID, tad_ADJMT_DT, '18');

         // 2008-03-18 기납부세액 단시간근무자 II 것 변경처리 위한 함수...
         tad_NOW_JITAX := Calc_Return_Rex(tad_ID, tad_JOBTYPE1_CD, tad_ADJMT_DT, '1');
         tad_NOW_JSTAX := Calc_Return_Rex(tad_ID, tad_JOBTYPE1_CD, tad_ADJMT_DT, '2');

         //전근무지ㅣ
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.add(' SELECT * FROM GBYRADJT_COMP ');
         Sql.add(' WHERE ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
         Sql.add('  AND ID  = :SID ');            //* 정산일자                     */
         Sql.EndUpdate;
         Parameters.ParamByName('ADJMT_YR').Value := Copy(tad_ADJMT_DT, 1, 4);
         Parameters.ParamByName('SID').Value := tad_ID;
         Open;
         if RecordCount > 0 then
         begin
            nCnt := 1;
            First;
            while not Eof do
            begin
               if nCnt = 1 then
               begin
                  tad_PRE_COMPNM1 := FieldByName('COMP_NM').AsString; //* 종전근무지명 */
                  tad_PRE_COMPNO1 := FieldByName('COMP_NO').AsString; //* 종전근무지등록번호*/
                  tad_PRE_P_SUM1  := FieldByName('PY_T_SUM').AsFloat; //* 종전근무지 급여 총액 */
                  tad_PRE_B_SUM1  := FieldByName('BNS_SUM').AsFloat; //* 종전근무지 상여 총액 */
                  tad_PRE_PB_SUM1 := FieldByName('S_BNS_SUM').AsFloat; //* 종전근무지 인정상여 총액 */
                  //tad_OTHER_TAX := FieldByName('OTAX_SUM').AsFloat; // 비과세
//2011.02.08 종전근무지 1개이상때문에 추가 -start
                   ad_HALT_SUM    := FieldByName('HALT_SUM').AsFloat;
                   ad_EMPY_SUM    := FieldByName('EMPY_SUM').AsFloat;
                   ad_PENS_SUM    := FieldByName('PENS_SUM').AsFloat;
                   ad_ITAX_SUM    := FieldByName('ITAX_SUM').AsFloat;
                   ad_ITAX_D_SUM  := FieldByName('ITAX_D_SUM').AsFloat;
//2011.02.08 종전근무지 1개이상때문에 추가 -end
               end
               else
               begin
                  tad_PRE_COMPNM2 := FieldByName('COMP_NM').AsString; //* 종전근무지명 */
                  tad_PRE_COMPNO2 := FieldByName('COMP_NO').AsString; //* 종전근무지등록번호*/
                  tad_PRE_P_SUM2  := tad_PRE_P_SUM2 + FieldByName('PY_T_SUM').AsFloat; //* 종전근무지 급여 총액 */
                  tad_PRE_B_SUM2  := tad_PRE_B_SUM2 + FieldByName('BNS_SUM').AsFloat; //* 종전근무지 상여 총액 */
                  tad_PRE_PB_SUM2 := tad_PRE_PB_SUM2 + FieldByName('S_BNS_SUM').AsFloat; //* 종전근무지 인정상여 총액 */
                  //tad_OTHER_TAX := tad_OTHER_TAX + FieldByName('OTAX_SUM').AsFloat; // 비과세
//2011.02.08 종전근무지 1개이상때문에 추가 -start
                   ad_HALT_SUM2    := ad_HALT_SUM2   + FieldByName('HALT_SUM').AsFloat;
                   ad_EMPY_SUM2    := ad_EMPY_SUM2   + FieldByName('EMPY_SUM').AsFloat;
                   ad_PENS_SUM2    := ad_PENS_SUM2   + FieldByName('PENS_SUM').AsFloat;
                   ad_ITAX_SUM2    := ad_ITAX_SUM2   + FieldByName('ITAX_SUM').AsFloat;
                   ad_ITAX_D_SUM2  := ad_ITAX_D_SUM2 + FieldByName('ITAX_D_SUM').AsFloat;
//2011.02.08 종전근무지 1개이상때문에 추가 -end
               end;
               ///기납부세액(종전근무지)산출....
               INC(nCnt);
               Next;
         end;
         //2011.02.08 종전근무지 1개이상때문에 추가 -start
               tad_INSURE_AMT := tad_INSURE_AMT + ad_HALT_SUM  +ad_EMPY_SUM + ad_HALT_SUM2  +ad_EMPY_SUM2  ;
               tad_PENSI_AMT := tad_PENSI_AMT + ad_PENS_SUM+ad_PENS_SUM2 ;
               tad_PRE_JITAX := tad_PRE_JITAX + ad_ITAX_SUM +ad_ITAX_SUM2 ;
               tad_PRE_JSTAX := tad_PRE_JSTAX + ad_ITAX_D_SUM +ad_ITAX_D_SUM2 ;
//2011.02.08 종전근무지 1개이상때문에 추가 -end

{//2011.02.08 까지 사용본 -start
          while not Eof do
            begin
               if nCnt = 1 then
               begin
                  tad_PRE_COMPNM1 := FieldByName('COMP_NM').AsString; //* 종전근무지명 */
                  tad_PRE_COMPNO1 := FieldByName('COMP_NO').AsString; //* 종전근무지등록번호*/
                  tad_PRE_P_SUM1 := FieldByName('PY_T_SUM').AsFloat; //* 종전근무지 급여 총액 */
                  tad_PRE_B_SUM1 := FieldByName('BNS_SUM').AsFloat; //* 종전근무지 상여 총액 */
                  tad_PRE_PB_SUM1 := FieldByName('S_BNS_SUM').AsFloat; //* 종전근무지 인정상여 총액 */
                  //tad_OTHER_TAX := FieldByName('OTAX_SUM').AsFloat; // 비과세
               end
               else
               begin
                  tad_PRE_COMPNM2 := FieldByName('COMP_NM').AsString; //* 종전근무지명 */
                  tad_PRE_COMPNO2 := FieldByName('COMP_NO').AsString; //* 종전근무지등록번호*/
                  tad_PRE_P_SUM2 := tad_PRE_P_SUM2 + FieldByName('PY_T_SUM').AsFloat; //* 종전근무지 급여 총액 */
                  tad_PRE_B_SUM2 := tad_PRE_B_SUM2 + FieldByName('BNS_SUM').AsFloat; //* 종전근무지 상여 총액 */
                  tad_PRE_PB_SUM2 := tad_PRE_PB_SUM2 + FieldByName('S_BNS_SUM').AsFloat; //* 종전근무지 인정상여 총액 */
                  //tad_OTHER_TAX := tad_OTHER_TAX + FieldByName('OTAX_SUM').AsFloat; // 비과세
               end;
               ///기납부세액(종전근무지)산출....
               tad_INSURE_AMT := tad_INSURE_AMT + FieldByName('HALT_SUM').AsFloat + FieldByName('EMPY_SUM').AsFloat;
               tad_PENSI_AMT := tad_PENSI_AMT + FieldByName('PENS_SUM').AsFloat;
               tad_PRE_JITAX := tad_PRE_JITAX + FieldByName('ITAX_SUM').AsFloat;
               tad_PRE_JSTAX := tad_PRE_JSTAX + FieldByName('ITAX_D_SUM').AsFloat;
               INC(nCnt);
               Next;
            end;
//2011.02.08 까지 사용본 -end}
         end;
      end;
   finally
      aQuery.Destroy;
   end;
end;

//기타 비과세 산출...

procedure Calc_Other_Tax(sid: string);
var
   aQuery: TADOQuery;
   nCnt: Integer;
begin
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      // 현근무지 비과세....
      with aQuery do
      begin
         Close;
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.Add('   SELECT  /*+ rule */     ');
         Sql.Add('           SUBSTRING(PY_DT,1,6)                  tmo_PY_DT        ,  /*급여일          */  ');
         Sql.Add('           JOBTYPE_CD             tmo_JOBTYPE_CD   ,  /*직종코드        */  ');
         Sql.Add('           JOBTYPE1_CD            tmo_JOBTYPE1_CD   ,  /*직종코드        */  ');
         Sql.Add('           SUM(MEAL_SPRT_M)       tmo_MEAL_SPRT_M  ,  /*급식보조비      */  ');
         Sql.Add('           SUM(TRAF_SPRT_M)       tmo_TRAF_SPRT_M  ,   /*차량보조비      */  ');
         Sql.Add('           SUM(RSRCH_ALW)         tmo_RSRCH_ALW    ,  /*급식보조비      */  ');
         Sql.Add('           SUM(NT_TEACH_S)        tmo_NT_TEACH_S   ,     /*차량보조비      */  ');
         Sql.Add('           SUM(FX_EDU_S)          tmo_FX_EDU_S     ,  /*급식보조비      */  ');
         Sql.Add('           SUM(ONWTCH_MN)         tmo_ONWTCH_MN    ,  /*급식보조비      */  ');
         Sql.Add('           SUM(TEXT_RSRCH)        tmo_TEXT_RSRCH   ,     /*차량보조비      */  ');
         Sql.Add('           SUM(HEALTH_ALW)        tmo_HEALTH_ALW         /*보육수당      */  '); //2007-12-21 신설.
         Sql.Add('   FROM GBMOSALT                               ');
         Sql.Add('   WHERE PY_DT LIKE SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)||''%'' ');
         Sql.Add('     AND ID = ' + '''' + Trim(tad_ID) + '''    ');
         //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -start
           Sql.Add('          AND isnull(SEND_GB,''N'') <> ''Y''                                                  ');
         //2011.04.18 장치파견으로 발생한 금액은 연말정산시 사용하는 급여에서 합산되지않는다. -end

         Sql.Add('   GROUP BY SUBSTRING(PY_DT,1,6),JOBTYPE_CD,JOBTYPE1_CD   ');
         // 2009-02-06 정상급여 + 소급분급여에서 해당비과세를 초과하던, 미만이던 간에 그대로 한도금액만큼만 처리 한다.

         Sql.EndUpdate;
         Open;
         if RecordCount > 0 then
         begin
            i_TRAF_SPRT := 0;
            i_MEAL_SPRT := 0;
            i_TRAF_CARE := 0;
            while not Eof do
            begin
               //*  20040914 - 급식보조비　\80,000원까지 비과세 처리  */
               if tad_ID = 'D4610' then
               begin
                  if (FieldByName('tmo_MEAL_SPRT_M').AsInteger >= 150000) then
                  begin
                     if FieldByName('tmo_PY_CD').AsString <> '3' then
                        i_TRAF_SPRT := i_TRAF_SPRT + 100000
                     else
                        i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_MEAL_SPRT_M').AsInteger;
                  end
                  else
                     i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_MEAL_SPRT_M').AsInteger;


               //*  20071221 - 보육수당　월 100,000원까지 비과세 처리 자녀가 두명이라서 월 200,000 만원이 지급되었더라도 100,000 까지만 공제. */
               {
                  if (FieldByName('tmo_HEALTH_ALW').AsInteger >= 100000) then
                  begin
                     if FieldByName('tmo_PY_CD').AsString <> '3' then
                        i_TRAF_SPRT := i_TRAF_SPRT + 100000
                     else
                        i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
                  end
                  else
                     i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
               }
               //******************************************************************************************************************************/
               // 2009-02-05 (18)출산/보육수당 에 대해서는 보육수당금액에 대해서만 넣기로 하고 별도로 분리하자.
                  if (FieldByName('tmo_HEALTH_ALW').AsInteger >= 100000) then
                  begin
                     i_MEAL_SPRT := i_MEAL_SPRT + 100000;
                  {
                     if FieldByName('tmo_PY_CD').AsString <> '3' then
                        i_MEAL_SPRT := i_MEAL_SPRT + 100000
                       i_MEAL_SPRT := i_MEAL_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
                  }
                  end
                  else
                  begin
                     i_MEAL_SPRT := i_MEAL_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
                  end;
               //******************************************************************************************************************************/

                  i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_ONWTCH_MN').AsInteger; ///당직비 포함...
               end
               else
               begin
//                  if tad_JOBTYPE1_CD <> '5' then
//                  begin
                      if (FieldByName('tmo_MEAL_SPRT_M').AsInteger >= 100000) then
                      begin
                          i_TRAF_SPRT := i_TRAF_SPRT + 100000;
                      {
                          if FieldByName('tmo_PY_CD').AsString <> '3' then
                              i_TRAF_SPRT := i_TRAF_SPRT + 100000
                          else
                              i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_MEAL_SPRT_M').AsInteger;
                      }
                      end
                      else
                      begin
                          i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_MEAL_SPRT_M').AsInteger;
                      end;


               //*  20071221 - 보육수당　월 100,000원까지 비과세 처리 자녀가 두명이라서 월 200,000 만원이 지급되었더라도 100,000 까지만 공제. */
               {
                  if (FieldByName('tmo_HEALTH_ALW').AsInteger >= 100000) then
                  begin
                     if FieldByName('tmo_PY_CD').AsString <> '3' then
                        i_TRAF_SPRT := i_TRAF_SPRT + 100000
                     else
                        i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
                  end
                  else
                     i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
                }
               //******************************************************************************************************************************/
               // 2009-02-05 (18)출산/보육수당 에 대해서는 보육수당금액에 대해서만 넣기로 하고 별도로 분리하자.
                      if (FieldByName('tmo_HEALTH_ALW').AsInteger >= 100000) then
                      begin
                          i_MEAL_SPRT := i_MEAL_SPRT + 100000;
                      {
                        if FieldByName('tmo_PY_CD').AsString <> '3' then
                          i_MEAL_SPRT := i_MEAL_SPRT + 100000
                        else
                          i_MEAL_SPRT := i_MEAL_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
                      }
                      end
                      else
                      begin
                          i_MEAL_SPRT := i_MEAL_SPRT + FieldByName('tmo_HEALTH_ALW').AsInteger;
                      end;
               //******************************************************************************************************************************/

//                    i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_ONWTCH_MN').AsInteger; ///당직비 포함...
{
                  end
                  else
                  begin
                    if (FieldByName('tmo_MEAL_SPRT_M').AsInteger >= 100000) then
                    begin
                        i_TRAF_SPRT := i_TRAF_SPRT + 100000;
                    end
                    else
                    begin
                        i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_MEAL_SPRT_M').AsInteger;
                    end;
//                    i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_ONWTCH_MN').AsInteger; ///당직비 포함...
                  end;
}
                  i_TRAF_SPRT := i_TRAF_SPRT + FieldByName('tmo_ONWTCH_MN').AsInteger; ///당직비 포함...
               end;
               Next;
            end;                                  ///* end of while-  */

            tad_OTHER_TAX := tad_OTHER_TAX + i_TRAF_SPRT; // 기타비과세
            tad_OTHER_TAX := tad_OTHER_TAX + get_Other_Pay(tad_ID, tad_ADJMT_DT, '15');
            i_TRAF_CARE := get_Other_Pay(tad_ID, tad_ADJMT_DT, '15');
//            tad_OTHER_TAX := tad_OTHER_TAX + get_Other_Pay(tad_ID, tad_ADJMT_DT, '05');

            tad_NURTURE_TAX := tad_NURTURE_TAX + i_MEAL_SPRT; //출산, 보육수당...

            //현근무지 급여
            tad_NOW_P_SUM := tad_NOW_P_SUM - (tad_OTHER_TAX - i_TRAF_CARE) - tad_NURTURE_TAX;
            // 현근무지급여 = 현근무지 급여총액 - (기타비과세 + 육아휴직,산전후휴가급여 - 육아휴직,산전후휴가급여) - 출산/보육수당;

            Sql.Clear;
            Sql.BeginUpdate;
            Sql.add(' SELECT * FROM GBYRADJT_COMP ');
            Sql.add(' WHERE ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
            Sql.add('  AND ID  = :SID ');         //* 정산일자                     */
            Sql.EndUpdate;
            Parameters.ParamByName('ADJMT_YR').Value := Copy(tad_ADJMT_DT, 1, 4);
            Parameters.ParamByName('SID').Value := tad_ID;
            Open;
            if RecordCount > 0 then
            begin
               First;
               while not Eof do
               begin
                  tad_OTHER_TAX := tad_OTHER_TAX + FieldByName('OTAX_SUM').AsFloat; // 비과세
                  Next;
               end;

            end;

            {/**--------------------------------*
            *    급여총액　재계산　
            *    （급여총액　－　（년월차수당　＋　기타비과세）
            *    （급여총액　－　기타비과세） 96.1.1이후
            *--------------------------------*/}
      {
      tad_NOW_P_SUM: double; //* 현근무지 급여 총액 */
      tad_NOW_B_SUM: double; //* 현근무지 상여 총액 */
      tad_NOW_PB_SUM: double; //* 현근무지 인정상여 총액 */

      tad_PRE_COMPNM1: string; //* 종전근무지명 */
      tad_PRE_COMPNO1: string; //* 종전근무지등록번호*/
      tad_PRE_P_SUM1: double; //* 종전근무지 급여 총액 */
      tad_PRE_B_SUM1: double; //* 종전근무지 상여 총액 */
      tad_PRE_PB_SUM1: double; //* 종전근무지 인정상여 총액 */
      tad_PRE_COMPNM2: string; //* 종전근무지명 */
      tad_PRE_COMPNO2: string; //* 종전근무지등록번호*/
      tad_PRE_P_SUM2: double; //* 종전근무지 급여 총액 */
      tad_PRE_B_SUM2: double; //* 종전근무지 상여 총액 */
      tad_PRE_PB_SUM2: double; //* 종전근무지 인정상여 총액 */}
            tad_WK_P_SUM := tad_NOW_P_SUM + tad_NOW_B_SUM + tad_NOW_PB_SUM +
               tad_PRE_P_SUM1 + tad_PRE_B_SUM1 + tad_PRE_PB_SUM1 +
               tad_PRE_P_SUM2 + tad_PRE_B_SUM2 + tad_PRE_PB_SUM2;

            // tad_WK_P_SUM := tad_WK_P_SUM - tad_OTHER_TAX;
         end

         else if (RecordCount < 1) then
         begin
            i_TRAF_SPRT := 0;
            i_MEAL_SPRT := 0;
            i_TRAF_CARE := 0;

            tad_OTHER_TAX := tad_OTHER_TAX + i_TRAF_SPRT; //기타비과세..
            tad_OTHER_TAX := tad_OTHER_TAX + get_Other_Pay(tad_ID, tad_ADJMT_DT, '15');
            i_TRAF_CARE := get_Other_Pay(tad_ID, tad_ADJMT_DT, '15');
//            tad_OTHER_TAX := tad_OTHER_TAX + get_Other_Pay(tad_ID, tad_ADJMT_DT, '05');

            tad_NURTURE_TAX := tad_NURTURE_TAX + i_MEAL_SPRT; //출산, 보육수당...

            //현근무지 급여
            tad_NOW_P_SUM := tad_NOW_P_SUM - (tad_OTHER_TAX - i_TRAF_CARE) - tad_NURTURE_TAX;
            // 현근무지급여 = 현근무지 급여총액 - (기타비과세 + 육아휴직/산전후휴가급여 - 육아휴직/산전후휴가급여) - 출산/보육수당;            

            Sql.Clear;
            Sql.BeginUpdate;
            Sql.add(' SELECT * FROM GBYRADJT_COMP ');
            Sql.add(' WHERE ADJMT_YR = :ADJMT_YR '); //* 정산일자                     */
            Sql.add('  AND ID  = :SID ');         //* 정산일자                     */
            Sql.EndUpdate;
            Parameters.ParamByName('ADJMT_YR').Value := Copy(tad_ADJMT_DT, 1, 4);
            Parameters.ParamByName('SID').Value := tad_ID;
            Open;
            if RecordCount > 0 then
            begin
               First;
               while not Eof do
               begin
                  tad_OTHER_TAX := tad_OTHER_TAX + FieldByName('OTAX_SUM').AsFloat; // 비과세
                  Next;
               end;

            end;

            tad_WK_P_SUM := tad_NOW_P_SUM + tad_NOW_B_SUM + tad_NOW_PB_SUM +
               tad_PRE_P_SUM1 + tad_PRE_B_SUM1 + tad_PRE_PB_SUM1 +
               tad_PRE_P_SUM2 + tad_PRE_B_SUM2 + tad_PRE_PB_SUM2;
         end;
      end;
   finally
      aQuery.Destroy;
   end;
end;

function Calc_Tax_Value_Return(nValue: Double): Double;
begin
   if m_Tax_Value - nValue < 0 then
      m_Tax_Value := nValue - m_Tax_Value
   else
      m_Tax_Value := m_Tax_Value - nValue;
   Result := m_Tax_Value;
end;

//근로소득공제.근로소득금액 산출...

procedure fn_get_adj_sogj;
begin
   {
   GNRO_MAX      TAX_BASE[0]     /*  근로소득      공제한도액  */
   GNRO_BASE     TAX_BASE[1]     /*  근로소득      공제기준액  */
   BASE_GJ       TAX_BASE[2]     /*  기초          공제액      */
   WIFE_GJ       TAX_BASE[3]     /*  배우자        공제액      */
   FMLY_GJ       TAX_BASE[4]     /*  부양가족      공제액      */
   SOSU_GJ       TAX_BASE[5]     /*  소수공제자 추가 공제액    */
   SPEC_GJ       TAX_BASE[6]     /*  표준(특별)    공제액      */
   }

///2011.05.12 2008년자료를 생성하기 위해 추가함 년도별로 좀 해놓지--;; start
  IF copy(tad_ADJMT_DT,1,4) <= '2008'  THEN
     begin
      TAX_BASE[2]  := 1000000 ;       //*  기초          공제액      */
      TAX_BASE[3]  := 1000000 ;       //*  배우자        공제액      */
      TAX_BASE[4]  := 1000000 ;       //*  부양가족      공제액      */
     end;
///2011.05.12 2008년자료를 생성하기 위해 추가함 년도별로 좀 해놓지--;; end

     IF copy(tad_ADJMT_DT,1,4) <= '2008' then
       BEGIN
       if (tad_WK_P_SUM <= TAX_BASE[1]) then          ///* 연 총급여가 근로소득 기준금액(5000000)보다 같거나 작으면 */
          tad_WKINCM_D := tad_WK_P_SUM
       ///2008년 연말정산시      tad_WKINCM_D := tad_WK_P_SUM                ///* 근로소득공제  15 = 근로소득 100  */
       else
         if (tad_WK_P_SUM < 15000001) then
          tad_WKINCM_D := 5000000 + Trunc((tad_WK_P_SUM - TAX_BASE[1]) * 0.5)
         else
         if (tad_WK_P_SUM < 30000001) then
            tad_WKINCM_D := 10000000 + Trunc((tad_WK_P_SUM - 15000000) * 0.15)
         else
         if (tad_WK_P_SUM < 45000001) then
          tad_WKINCM_D := 12250000 + Trunc((tad_WK_P_SUM - 30000000) * 0.1)
         else
         if (tad_WK_P_SUM > 45000001) then
          tad_WKINCM_D := 13750000 + Trunc((tad_WK_P_SUM - 45000000) * 0.05)
       END
     ELSE
      BEGIN
       if (tad_WK_P_SUM <= TAX_BASE[1]) then          ///* 연 총급여가 근로소득 기준금액(5000000)보다 같거나 작으면 */
          ////2009.12.17 2009 연말정산 근로소득공제 추가
          ///1.500만원이하 공제율 100%->80%로 변경 -start
             tad_WKINCM_D := Trunc(tad_WK_P_SUM * 0.8) 
       else      ///* 연 총급여가 근로소득 기준금액(5,000,000)보다 크다면 */
         if (tad_WK_P_SUM < 15000001) then
             tad_WKINCM_D := 4000000 + Trunc((tad_WK_P_SUM - TAX_BASE[1]) * 0.5)
         else
         if (tad_WK_P_SUM < 30000001) then
            tad_WKINCM_D := 9000000 + Trunc((tad_WK_P_SUM - 15000000) * 0.15)
         else
         if (tad_WK_P_SUM < 45000001) then
           tad_WKINCM_D := 11250000 + Trunc((tad_WK_P_SUM - 30000000) * 0.1)
         else
         if (tad_WK_P_SUM > 45000001) then
           tad_WKINCM_D := 12750000 + Trunc((tad_WK_P_SUM - 45000000) * 0.05)
     END;
   m_Message_String.Add('근로소득공제 : ' + FormatFloat('#,###', tad_WKINCM_D));

   ///* 근로소득금액 = 근로소득 - 근로소득공제 */
   tad_WKINCM := (tad_WK_P_SUM - tad_WKINCM_D);
   m_Message_String.Add('근로소득금액 : ' + FormatFloat('#,###', tad_WKINCM));

   m_Tax_Value := 0;
   m_Tax_Value := tad_WKINCM;                     /// 근로소득금액 저장.

   if (tad_JOBTYPE_CD = '10') or
      (tad_JOBTYPE_CD = '11') or
      (tad_JOBTYPE_CD = '20') or
      (tad_JOBTYPE_CD = '21') then
   begin
      ///* 직종이 10,...21이면, 과세표준금액 = 근로소득금액 */
      tad_TS_INCOM_D := tad_WKINCM;
   end;

   if (tad_WKINCM > 0) then
   begin
      ///***************************
      //   인　적　공　제
      //**************************/
      m_Message_String.Add('============ 기본공제 시작 =============================');
      tad_G_PERSON := TAX_BASE[2];
      Calc_Tax_Value_Return(tad_G_PERSON);
      m_Message_String.Add('본인공제 : ' + FormatFloat('#,###', tad_G_PERSON));

      if (tad_ADJMT_DT <> '20050228') then
      begin
         ///* 배우자 공제 - 연100만원           */
         //if tad_MATE_CHK > 0 then
         if tad_MATE_VAL > 0 then
            tad_G_MATE := TAX_BASE[3];
         Calc_Tax_Value_Return(tad_G_MATE);
         m_Message_String.Add('배우자공제 : ' + FormatFloat('#,###', tad_G_MATE));

         ///* 부양가족 공제 - 연100만원         */   //2009.연150만원으로 증가
         if (tad_SPSE_VAL > 0) then
            tad_G_SPSE_AMT := (tad_SPSE_VAL * TAX_BASE[4]);

         Calc_Tax_Value_Return(tad_G_SPSE_AMT);
         m_Message_String.Add('부양가족 : ' + FormatFloat('#,###', tad_G_SPSE_AMT));
         m_Message_String.Add('============ 기본공제 완료 =============================');
         m_Message_String.Add('============ 추가공제 시작 =============================');

         ///***************************
         //   추　가　공　제
         //**************************/
         ///* 경로우대공제 70세이하 - 연100만원 */
         ///* 경로우대공제 70세이상 - 연150만원 */

 ///2008년까지 사용본   60세(70세 미만) 공제   2008년 연100만원 ,  70세(70세 이상) 공제   2008년 연150만원
     IF  copy(tad_ADJMT_DT,1,4) <= '2008'  THEN
      BEGIN
       if (tad_OLD60_VAL > 0) then
         begin
            tad_A_OLD_SAMT := (tad_OLD60_VAL * 1000000);
         end;
         if (tad_OLD70_VAL > 0) then
         begin
            tad_A_OLD_SAMT := tad_A_OLD_SAMT + (tad_OLD70_VAL * 1500000);
         end;
         Calc_Tax_Value_Return(tad_A_OLD_SAMT);
         m_Message_String.Add('경로 : ' + FormatFloat('#,###', tad_A_OLD_SAMT));
       END
///2008년까지 사용본   60세(70세 미만) 공제   2008년 연100만원 ,  70세(70세 이상) 공제   2008년 연150만원}

////2009.12.17 2009 연말정산 근로소득공제 추가  -start
////  60세(70세 미만) 공제   2008년 연100만원  -> 2009년 공제없음
////  70세(70세 이상) 공제   2008년 연150만원  -> 2009년 연100만원
     ELSE
       BEGIN
         if (tad_OLD70_VAL > 0) then
         begin
            tad_A_OLD_SAMT := (tad_OLD70_VAL * 1000000);
         end;
         Calc_Tax_Value_Return(tad_A_OLD_SAMT);
         m_Message_String.Add('경로 : ' + FormatFloat('#,###', tad_A_OLD_SAMT));
       END;
////2009.12.17 2009 연말정산 근로소득공제 추가  -end


         ///* 장애자 부양가족 공제 - 연200만원 */
         if (tad_SPRT_VAL > 0) then
            tad_A_SPRT_AMT := (tad_SPRT_VAL * 2000000);

         Calc_Tax_Value_Return(tad_A_SPRT_AMT);
         m_Message_String.Add('장애자 : ' + FormatFloat('#,###', tad_A_SPRT_AMT));

         ///* 부녀자공제 - 연50만원 (구 부녀자세대주공제) */
         if (tad_WOMAN_CHK <> 0) then
         begin
            tad_A_HUSEH := 500000;
         end;
         Calc_Tax_Value_Return(tad_A_HUSEH);
         m_Message_String.Add('부녀자 : ' + FormatFloat('#,###', tad_A_HUSEH));

         ///* 자녀양육비공제 - 연100만원 */
         if (tad_CHILD_VAL <> 0) then
         begin
            tad_A_CHILD_AMT := tad_CHILD_VAL * 1000000;
         end;
         Calc_Tax_Value_Return(tad_A_CHILD_AMT);
         m_Message_String.Add('자녀양육 : ' + FormatFloat('#,###', tad_A_CHILD_AMT));

        IF  copy(tad_ADJMT_DT,1,4) >= '2008'  THEN
         BEGIN
          if (tad_CHILDBIRTH_VAL <> 0) then
          begin
            tad_A_CHILDBIRTH_AMT := tad_CHILDBIRTH_VAL * 2000000;
          end;
          Calc_Tax_Value_Return(tad_A_CHILDBIRTH_AMT);
          m_Message_String.Add('출산/입양 : ' + FormatFloat('#,###', tad_A_CHILDBIRTH_AMT));
        END;

      end;
      ///* 추가공제（소수공제자）
      //  배우자및부양가족이 없는경우 100만원 추가 공제
      //                     있는경우　50만원 추가 공제 */
      {
      if ((tad_MATE_VAL = 0) and (tad_SPSE_VAL = 0)) then ///* 배우자나 부양가족이 없을 때*/
         tad_PRIME_AMT := tad_PRIME_AMT + (TAX_BASE[5] * 2)
      else
         if ((tad_MATE_VAL + tad_SPSE_VAL) = 1) then ///* 배우자와 부양가족 합이 1일때 */
         tad_PRIME_AMT := tad_PRIME_AMT + TAX_BASE[5];
      }

      // 다자녀 추가공제 2007년도 신설 세법
      // 기본공제 대상자에 해당하는 자녀가 2인일때는 50만원 공제, 2인을 초과하는 경우는 초과 1인당 100만원 공제.
      // 즉, 공제 대상자에 해당하는 자녀가 3인인 경우 150 만원 공제가 되는 형태이다.
      if (tad_CHILD_VAL_ADD = 0) or (tad_CHILD_VAL_ADD = 1) then
      begin
         tad_PRIME_AMT := 0;
      end
      else if (tad_CHILD_VAL_ADD = 2) then
      begin
         tad_PRIME_AMT := 500000;
      end
      else
      begin
         tad_PRIME_AMT := (500000 + 1000000 * (tad_CHILD_VAL_ADD - 2));
      end;

      Calc_Tax_Value_Return(tad_PRIME_AMT);
      //if m_Tax_Value <= 0 then
      //   tad_PRIME_AMT := 0;
      m_Message_String.Add('추가공제 : ' + FormatFloat('#,###', tad_PRIME_AMT));
      m_Message_String.Add('============ 추가공제 완료 =============================');
      m_Message_String.Add('============ 연금보험료 완료 =============================');
      if tad_PENSI_AMT < 0 then
         tad_PENSI_AMT := 0;
      Calc_Tax_Value_Return(tad_PENSI_AMT);
      m_Message_String.Add('연금보험료 : ' + FormatFloat('#,###', tad_PENSI_AMT));
      m_Message_String.Add('============ 연금보험료 완료 =============================');
      m_Message_String.Add('============ 보험료 시작 =============================');

      Calc_Insure_Prc(tad_ID, Copy(tad_ADJMT_DT, 1, 4));
      //Calc_Tax_Value_Return(tad_INSURE_AMT);
      m_Message_String.Add('보험료 : ' + FormatFloat('#,###', tad_INSURE_AMT));
      m_Message_String.Add('============ 보험료 완료 =============================');
      m_Message_String.Add('============ < 특별공제 시작 > =============================');
      ///***************************
      //   특　별　공　제
      //**************************/
      ///* 의료비　　공제액 */
      m_Message_String.Add('============  의료비공제 시작  =============================');
      Calc_Proc_get_medi;
      Calc_Tax_Value_Return(tad_MEDI_AMT);
      m_Message_String.Add('============  의료비공제 완료  =============================');
      m_Message_String.Add('============  교육비공제 시작  =============================');
      Calc_Proc_get_Education;
      Calc_Tax_Value_Return(tad_EDUCA_AMT);
      m_Message_String.Add('============  교육비공제 완료  =============================');
///2010.02.04 특별공제가 우선함으로 주택임차차입금원리금 상환액이 주택마련저축보다 우선한다. -start
//2011.01.13 760-9447 백종원 조사관님 특별공제가 우선하거나 그렇지는 않다.아무래도 상관없다고하심 그래서 주택자금을 이자상환을 맨끝으로다시 이동
//그래서 주택자금공제(주택임차차입금원리금 상환액 tad_HFUND_AMT_2)-> 주택자금공제(주택마련저축 tad_HFUND_AMT_1)->
///      주택자금공제(장기주택저당차입금이자상환액 tad_HFUND_AMT_3)순으로 진행 안그러면 이자상환액 한계금액 체크가 애매함
//**산출금액에서 공제를 시작할때 공제금액이 0원이 되는시점에 남는 금액자체를 근로원천에 생성하지않는다.
//예를 들어 주택자금 한도 금액이 300만원인데 월세산출 100, 청약저축 150, 장기주택마련이 100이라면
//합계금액이 350으로 한계 금액인 300만원이 넘었으므로 근로원천에 월세산출 100,청약 150, 장기주택 50으로 표기
//(2011.01.13 백종원 조사관님확인 760-9447)
      m_Message_String.Add('============  주택자금공제(주택임차차입금원리금 상환액) 시작  =============================');
      Calc_Proc_get_HouseFund_1;
      Calc_Tax_Value_Return(tad_HFUND_AMT_2);
      m_Message_String.Add('============  주택자금공제(주택임차차입금원리금 상환액 완료  =============================');

      m_Message_String.Add('============  주택자금공제(주택마련저축) 시작  =============================');
      Calc_Proc_get_HouseFund;
      Calc_Tax_Value_Return(tad_HFUND_AMT_1);
      m_Message_String.Add('============  주택자금공제(주택마련저축) 완료  =============================');

      m_Message_String.Add('============  주택자금공제(장기주택저당차입금이자상환액) 시작  =============================');
      Calc_Proc_get_HouseFund_2;
      Calc_Tax_Value_Return(tad_HFUND_AMT_3);
      m_Message_String.Add('============  주택자금공제(장기주택저당차입금이자상환액) 완료  =============================');

///2010.02.04 특별공제가 우선함으로 주택임차차입금원리금 상환액이 주택마련저축보다 우선한다. end


      m_Message_String.Add('============  장기주식형펀드공제 시작  =============================');
      Calc_Proc_get_Fund;
      Calc_Tax_Value_Return(tad_FUND_AMT);
      m_Message_String.Add('============  장기주식형펀드공제 완료  =============================');

      m_Message_String.Add('============  기부금공제 시작  =============================');
      Calc_fn_get_Gift;
      Calc_Tax_Value_Return(tad_GIFT_AMT);
      m_Message_String.Add('============  기부금공제 완료  =============================');

      m_Message_String.Add('============  혼인/이사/장례 공제 시작  =============================');
      Calc_fn_get_Marriage;
      Calc_Tax_Value_Return(tad_MARR_AMT);
      m_Message_String.Add('============  혼인/이사/장례 공제 완료  =============================');
      ///* 계 또는　표준 (특별) 공제      */
      tad_STAND_TAX := (tad_INSURE_AMT +          //* 보험료공제액        11   */
         tad_MEDI_AMT +                           //* 의료비공제액        12   */
         tad_EDUCA_AMT +                          //* 교육비공제액        13   */
//         tad_HFUND_AMT +                          //* 주택자금            14   */
         tad_HFUND_AMT_2 +                          //* 주택자금            14   */
         tad_HFUND_AMT_3 +                          //* 주택자금            14   */
//         tad_FUND_AMT +                           //* 장기주식형펀드공제액      14   */
         tad_MARR_AMT +                           //* 이사,장레,결혼            14   */
         tad_GIFT_AMT);                           //* 기부금              16   */

      if (tad_STAND_TAX < 1000000) then
         tad_STAND_TAX := 1000000;

      if tad_STAND_TAX < 0 then
         tad_STAND_TAX := 0;

      m_Message_String.Add('표준공제 : ' + FormatFloat('#,###', tad_STAND_TAX));

      tad_DED_WKINCM := tad_WKINCM - (
         tad_G_PERSON +                           ///* 본인공제 */
         tad_G_MATE +                             //* 배우자공제 */
         tad_G_SPSE_AMT +                         //* 부양가족공제액 */
         tad_A_OLD_SAMT +                         //* 경로우대금액 */
         tad_A_SPRT_AMT +                         //* 장애금액 */
         tad_A_HUSEH +                            //* 부녀자 */
         tad_A_CHILD_AMT +                        //* 자녀양육 */
         tad_A_CHILDBIRTH_AMT +                   //* 출산/입양 추가공제.. : 2009.01.12 */
         tad_PRIME_AMT +                          //*  소수공제자추가 */
         tad_PENSI_AMT +
         tad_JR_INCOM_D +
         tad_STAND_TAX);

      if tad_DED_WKINCM < 0 then
      begin
         tad_DED_WKINCM := 0;
         tad_GOVE_GIFT := 0;
      end;
      m_Message_String.Add('차감소득금액 : ' + FormatFloat('#,###', tad_DED_WKINCM));

   end;
end;

{///2010.02.04 2008년 연말정산까지 사용본
procedure fn_get_adj_sogj;
begin

   if (tad_WK_P_SUM <= TAX_BASE[1]) then          ///* 연 총급여가 근로소득 기준금액(5000000)보다 같거나 작으면 */
////2009.12.17 2009 연말정산 근로소득공제 추가
///1.500만원이하 공제율 100%->80%로 변경 -start
         tad_WKINCM_D := Trunc(tad_WK_P_SUM * 0.8)
///2008년 연말정산시      tad_WKINCM_D := tad_WK_P_SUM                ///* 근로소득공제  15 = 근로소득 100  */

   else                                           ///* 연 총급여가 근로소득 기준금액(5,000,000)보다 크다면 */
   begin
      if (tad_WK_P_SUM < 15000001) then
//         tad_WKINCM_D := 5000000 + Trunc((tad_WK_P_SUM - TAX_BASE[1]) * 0.5)
         tad_WKINCM_D := 4000000 + Trunc((tad_WK_P_SUM - TAX_BASE[1]) * 0.5)
      else
         if (tad_WK_P_SUM < 30000001) then
//         tad_WKINCM_D := 10000000 + Trunc((tad_WK_P_SUM - 15000000) * 0.15)
         tad_WKINCM_D := 9000000 + Trunc((tad_WK_P_SUM - 15000000) * 0.15)
      else
         if (tad_WK_P_SUM < 45000001) then
//         tad_WKINCM_D := 12250000 + Trunc((tad_WK_P_SUM - 30000000) * 0.1)
         tad_WKINCM_D := 11250000 + Trunc((tad_WK_P_SUM - 30000000) * 0.1)
      else
         if (tad_WK_P_SUM > 45000001) then
//         tad_WKINCM_D := 13750000 + Trunc((tad_WK_P_SUM - 45000000) * 0.05)
         tad_WKINCM_D := 12750000 + Trunc((tad_WK_P_SUM - 45000000) * 0.05)
   end;
   m_Message_String.Add('근로소득공제 : ' + FormatFloat('#,###', tad_WKINCM_D));

   ///* 근로소득금액 = 근로소득 - 근로소득공제 */
   tad_WKINCM := (tad_WK_P_SUM - tad_WKINCM_D);
   m_Message_String.Add('근로소득금액 : ' + FormatFloat('#,###', tad_WKINCM));

   m_Tax_Value := 0;
   m_Tax_Value := tad_WKINCM;                     /// 근로소득금액 저장.

   if (tad_JOBTYPE_CD = '10') or
      (tad_JOBTYPE_CD = '11') or
      (tad_JOBTYPE_CD = '20') or
      (tad_JOBTYPE_CD = '21') then
   begin
      ///* 직종이 10,...21이면, 과세표준금액 = 근로소득금액 */
      tad_TS_INCOM_D := tad_WKINCM;
   end;

   if (tad_WKINCM > 0) then
   begin
      ///***************************
      //   인　적　공　제
      //**************************/
      m_Message_String.Add('============ 기본공제 시작 =============================');
      tad_G_PERSON := TAX_BASE[2];
      Calc_Tax_Value_Return(tad_G_PERSON);
      m_Message_String.Add('본인공제 : ' + FormatFloat('#,###', tad_G_PERSON));

      if (tad_ADJMT_DT <> '20050228') then
      begin
         ///* 배우자 공제 - 연100만원           */
         //if tad_MATE_CHK > 0 then
         if tad_MATE_VAL > 0 then
            tad_G_MATE := TAX_BASE[3];
         Calc_Tax_Value_Return(tad_G_MATE);
         m_Message_String.Add('배우자공제 : ' + FormatFloat('#,###', tad_G_MATE));

         ///* 부양가족 공제 - 연100만원         */   //2009.연150만원으로 증가
         if (tad_SPSE_VAL > 0) then
            tad_G_SPSE_AMT := (tad_SPSE_VAL * TAX_BASE[4]);

         Calc_Tax_Value_Return(tad_G_SPSE_AMT);
         m_Message_String.Add('부양가족 : ' + FormatFloat('#,###', tad_G_SPSE_AMT));
         m_Message_String.Add('============ 기본공제 완료 =============================');
         m_Message_String.Add('============ 추가공제 시작 =============================');

         ///***************************
         //   추　가　공　제
         //**************************/
         ///* 경로우대공제 70세이하 - 연100만원 */
         ///* 경로우대공제 70세이상 - 연150만원 */


////2009.12.17 2009 연말정산 근로소득공제 추가  -start
////  60세(70세 미만) 공제   2008년 연100만원  -> 2009년 공제없음
////  70세(70세 이상) 공제   2008년 연150만원  -> 2009년 연100만원


         if (tad_OLD70_VAL > 0) then
         begin
            tad_A_OLD_SAMT := (tad_OLD70_VAL * 1000000);
         end;
         Calc_Tax_Value_Return(tad_A_OLD_SAMT);
         m_Message_String.Add('경로 : ' + FormatFloat('#,###', tad_A_OLD_SAMT));
////2009.12.17 2009 연말정산 근로소득공제 추가  -end


         ///* 장애자 부양가족 공제 - 연200만원 */
         if (tad_SPRT_VAL > 0) then
            tad_A_SPRT_AMT := (tad_SPRT_VAL * 2000000);

         Calc_Tax_Value_Return(tad_A_SPRT_AMT);
         m_Message_String.Add('장애자 : ' + FormatFloat('#,###', tad_A_SPRT_AMT));

         ///* 부녀자공제 - 연50만원 (구 부녀자세대주공제) */
         if (tad_WOMAN_CHK <> 0) then
         begin
            tad_A_HUSEH := 500000;
         end;
         Calc_Tax_Value_Return(tad_A_HUSEH);
         m_Message_String.Add('부녀자 : ' + FormatFloat('#,###', tad_A_HUSEH));

         ///* 자녀양육비공제 - 연100만원 */
         if (tad_CHILD_VAL <> 0) then
         begin
            tad_A_CHILD_AMT := tad_CHILD_VAL * 1000000;
         end;
         Calc_Tax_Value_Return(tad_A_CHILD_AMT);
         m_Message_String.Add('자녀양육 : ' + FormatFloat('#,###', tad_A_CHILD_AMT));

         // 2009.01.12 출산/입양 추가공제 추가 : 1인당 200만원.
         if (tad_CHILDBIRTH_VAL <> 0) then
         begin
            tad_A_CHILDBIRTH_AMT := tad_CHILDBIRTH_VAL * 2000000;
         end;
         Calc_Tax_Value_Return(tad_A_CHILDBIRTH_AMT);
         m_Message_String.Add('출산/입양 : ' + FormatFloat('#,###', tad_A_CHILDBIRTH_AMT));

      end;
      ///* 추가공제（소수공제자）
      //  배우자및부양가족이 없는경우 100만원 추가 공제
      //                     있는경우　50만원 추가 공제 */

      // 다자녀 추가공제 2007년도 신설 세법
      // 기본공제 대상자에 해당하는 자녀가 2인일때는 50만원 공제, 2인을 초과하는 경우는 초과 1인당 100만원 공제.
      // 즉, 공제 대상자에 해당하는 자녀가 3인인 경우 150 만원 공제가 되는 형태이다.
      if (tad_CHILD_VAL_ADD = 0) or (tad_CHILD_VAL_ADD = 1) then
      begin
         tad_PRIME_AMT := 0;
      end
      else if (tad_CHILD_VAL_ADD = 2) then
      begin
         tad_PRIME_AMT := 500000;
      end
      else
      begin
         tad_PRIME_AMT := (500000 + 1000000 * (tad_CHILD_VAL_ADD - 2));
      end;

      Calc_Tax_Value_Return(tad_PRIME_AMT);
      //if m_Tax_Value <= 0 then
      //   tad_PRIME_AMT := 0;
      m_Message_String.Add('추가공제 : ' + FormatFloat('#,###', tad_PRIME_AMT));
      m_Message_String.Add('============ 추가공제 완료 =============================');
      m_Message_String.Add('============ 연금보험료 완료 =============================');
      if tad_PENSI_AMT < 0 then
         tad_PENSI_AMT := 0;
      Calc_Tax_Value_Return(tad_PENSI_AMT);
      m_Message_String.Add('연금보험료 : ' + FormatFloat('#,###', tad_PENSI_AMT));
      m_Message_String.Add('============ 연금보험료 완료 =============================');
      m_Message_String.Add('============ 보험료 시작 =============================');

      Calc_Insure_Prc(tad_ID, Copy(tad_ADJMT_DT, 1, 4));
      //Calc_Tax_Value_Return(tad_INSURE_AMT);
      m_Message_String.Add('보험료 : ' + FormatFloat('#,###', tad_INSURE_AMT));
      m_Message_String.Add('============ 보험료 완료 =============================');
      m_Message_String.Add('============ < 특별공제 시작 > =============================');
      ///***************************
      //   특　별　공　제
      //**************************/
      ///* 의료비　　공제액 */
      m_Message_String.Add('============  의료비공제 시작  =============================');
      Calc_Proc_get_medi;
      Calc_Tax_Value_Return(tad_MEDI_AMT);
      m_Message_String.Add('============  의료비공제 완료  =============================');
      m_Message_String.Add('============  교육비공제 시작  =============================');
      Calc_Proc_get_Education;
      Calc_Tax_Value_Return(tad_EDUCA_AMT);
      m_Message_String.Add('============  교육비공제 완료  =============================');
      m_Message_String.Add('============  주택자금공제 시작  =============================');
      Calc_Proc_get_HouseFund;
      Calc_Tax_Value_Return(tad_HFUND_AMT_1);
      m_Message_String.Add('============  주택자금공제 완료  =============================');

      m_Message_String.Add('============  주택자금공제 시작  =============================');
      Calc_Proc_get_HouseFund_1;
      Calc_Tax_Value_Return(tad_HFUND_AMT_2);
      m_Message_String.Add('============  주택자금공제 완료  =============================');

      m_Message_String.Add('============  주택자금공제 시작  =============================');
      Calc_Proc_get_HouseFund_2;
      Calc_Tax_Value_Return(tad_HFUND_AMT_3);
      m_Message_String.Add('============  주택자금공제 완료  =============================');

      m_Message_String.Add('============  장기주식형펀드공제 시작  =============================');
      Calc_Proc_get_Fund;
      Calc_Tax_Value_Return(tad_FUND_AMT);
      m_Message_String.Add('============  장기주식형펀드공제 완료  =============================');

      m_Message_String.Add('============  기부금공제 시작  =============================');
      Calc_fn_get_Gift;
      Calc_Tax_Value_Return(tad_GIFT_AMT);
      m_Message_String.Add('============  기부금공제 완료  =============================');

      m_Message_String.Add('============  혼인/이사/장례 공제 시작  =============================');
      Calc_fn_get_Marriage;
      Calc_Tax_Value_Return(tad_MARR_AMT);
      m_Message_String.Add('============  혼인/이사/장례 공제 완료  =============================');
      ///* 계 또는　표준 (특별) 공제      */
      tad_STAND_TAX := (tad_INSURE_AMT +          //* 보험료공제액        11   */
         tad_MEDI_AMT +                           //* 의료비공제액        12   */
         tad_EDUCA_AMT +                          //* 교육비공제액        13   */
//         tad_HFUND_AMT +                          //* 주택자금            14   */
         tad_HFUND_AMT_2 +                          //* 주택자금            14   */
         tad_HFUND_AMT_3 +                          //* 주택자금            14   */
//         tad_FUND_AMT +                           //* 장기주식형펀드공제액      14   */
         tad_MARR_AMT +                           //* 이사,장레,결혼            14   */
         tad_GIFT_AMT);                           //* 기부금              16   */

      if (tad_STAND_TAX < 1000000) then
         tad_STAND_TAX := 1000000;

      if tad_STAND_TAX < 0 then
         tad_STAND_TAX := 0;

      m_Message_String.Add('표준공제 : ' + FormatFloat('#,###', tad_STAND_TAX));

      tad_DED_WKINCM := tad_WKINCM - (
         tad_G_PERSON +                           ///* 본인공제 */
         tad_G_MATE +                             //* 배우자공제 */
         tad_G_SPSE_AMT +                         //* 부양가족공제액 */
         tad_A_OLD_SAMT +                         //* 경로우대금액 */
         tad_A_SPRT_AMT +                         //* 장애금액 */
         tad_A_HUSEH +                            //* 부녀자 */
         tad_A_CHILD_AMT +                        //* 자녀양육 */
         tad_A_CHILDBIRTH_AMT +                   //* 출산/입양 추가공제.. : 2009.01.12 */
         tad_PRIME_AMT +                          //*  소수공제자추가 */
         tad_PENSI_AMT +
         tad_JR_INCOM_D +
         tad_STAND_TAX);

      if tad_DED_WKINCM < 0 then
      begin
         tad_DED_WKINCM := 0;
         tad_GOVE_GIFT := 0;
      end;
      m_Message_String.Add('차감소득금액 : ' + FormatFloat('#,###', tad_DED_WKINCM));

   end;
end;
///2010.02.04 2008년 연말정산까지 사용본}
{/*----------------------------------------------------------------------------*
 *    연말정산 계산을 한다.                                                   *
 *----------------------------------------------------------------------------*/}

procedure Calc_fn_adjmt_start;
var
   cQuery: TADOQuery;
   NextMonth: string;
begin
   cQuery := TADOQuery.Create(Application);
   cQuery.Connection := GBDMS.ADOConnection1;
   cQuery.LockType := ltBatchOptimistic;

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   i_MEAL_SPRT := 0;
   i_TRAF_SPRT := 0;
   i_TRAF_CARE := 0;

   //겸직교슈,임상교수에 대한 급여총액,세금 추가 계산
   //   if (tad_JOBTYPE_CD = '20') or (tad_JOBTYPE_CD = '23') then
   //if (tad_JOBTYPE_CD = '20')  then                            //2012.01.16 26 촉탁전임의추가
   if (tad_JOBTYPE_CD = '21') or (tad_JOBTYPE_CD = '23') or (tad_JOBTYPE_CD = '20') or (tad_JOBTYPE_CD = '24')or (tad_JOBTYPE_CD = '26') then
   // 2008-01-04 촉탁교수직 추가(P6001 : 서광석 2006년도 연말정산시 일반직과 동일한형태로 돌아갔다.)
   // 그러므로 2007년도 연말정산시에는 급여 총액이 2007년도 1월 부터 2008년도 선택진료비분이 합산되어야 한다.
   begin
      //----------------------------------------------------------------------------------------------
      //  2월부터 12월까지 급여 ,상여, 갑근세,주민세 비과세 계산
      //----------------------------------------------------------------------------------------------

      Calc_Professor_PaySum_Return(tad_ID);
      //----------------------------------------------------------------------------------------------
      //  1월 급여 ,상여, 갑근세,주민세 비과세 계산
      //----------------------------------------------------------------------------------------------
      Calc_Other_Tax(tad_ID);

      Calc_Professor_January_PaySum(tad_ID);

      Calc_Professor_January_RaxSum(tad_ID);

   end ;
{
   else
      Calc_PaySum_Return(tad_ID);
   //기타비과세 산출
   Calc_Other_Tax(tad_ID);

   //근로소득공제.근로소득금액 산출...
   fn_get_adj_sogj;
   /// 교수 포함으로 바뀌었음 겸직,임상 모두 포함이다.


   if tad_DED_WKINCM > 0 then
   begin
      ///연금 저축 투자조합 관련
      Calc_fn_get_gbyradjt_pemp;
      //신용카드 공제
      Calc_fn_get_gbyradjt_card;
      ///*******************************************************
      //*   세액　공제　계산처리　   SECTION                  *
      //******************************************************/
      //Calc_fn_get_tax_ded;
   end;
   ///*******************************************************
   //*   세액　공제　계산처리　   SECTION                  *
   //******************************************************/
   Calc_fn_get_tax_ded;
   ///*-----------------------------------------------------
   //*   귀속연도 시작,종료일자 구하기                    *
   //-----------------------------------------------------*/
   with cQuery do
   begin
      Close;
      Sql.Clear;
      Sql.BeginUpdate;
      Sql.Add('  SELECT SUBSTRING(MIN(A.PY_DT),1,6)||''01''  tad_GUI_FDT,  ');
      Sql.Add('          MAX( CONVERT(CHAR(8), DATEADD(DD,-1, CONVERT(DATE, CONVERT(CHAR(6), DATEADD(MM,+1,A.PY_DT),112) +''01'')),112))  tad_GUI_TDT ');
      Sql.Add('     FROM GBMOSALT A');
      Sql.Add('    WHERE SUBSTRING(A.PY_DT,1,4) = SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4) ');
      Sql.Add('      AND A.ID = ' + '''' + Trim(tad_ID) + '''   ');
      Sql.EndUpdate;
      Open;
      tad_GUI_FDT := cQuery.Fields[0].AsString;   ///* 귀속년도 시작일자   */
      tad_GUI_TDT := cQuery.Fields[1].AsString;   ///* 귀속년도 시작일자   */
   end;
   with cQuery do
   begin
      Close;
      Sql.Clear;
      Sql.BeginUpdate;
      Sql.Add('  SELECT  CONVERT(CHAR(8), IN_HOSPI_DT,112)   tad_IN_DT, ');
      Sql.Add('          CONVERT(CHAR(8), RET_DT,112)        tad_RET_DT ');
      Sql.Add('     FROM GBSALBCT ');
      Sql.Add('    WHERE ID = ' + '''' + Trim(tad_ID) + '''   ');
      Sql.EndUpdate;
      Open;
   end;

   // 무급전공의(94) 및 무급전임의(93)용 쿼리 : 무급전공의 및 전임의는 급여 내역이 없으므로 입사일과 퇴직일 연말정산일자 기준으로 귀속년도를 구한다.
   // 2007-01-23
   // 전공의(파견자) 포함 : 95
   if (tad_JOBTYPE_CD = '93') or (tad_JOBTYPE_CD = '94') or (tad_JOBTYPE_CD = '95') then
   begin
       with cQuery do
       begin
          Close;
          Sql.Clear;
          Sql.BeginUpdate;
          Sql.Add('  SELECT                                                  ');
          Sql.Add('  CASE WHEN SUBSTRING(RTRIM(IN_HOSPI_DT),1,4) < ''2006'' THEN ' + Quotedstr(Copy(Trim(ADJ_DT),1,4)) + ' || ''0101'' ELSE RTRIM(IN_HOSPI_DT) END, ');
          Sql.Add('  CASE WHEN RTRIM(RET_DT) > ''0'' THEN RTRIM(RET_DT) ELSE ' + Quotedstr(Trim(ADJ_DT)) + ' END FROM GBSALBCT ');
          Sql.Add('    WHERE ID = ' + '''' + Trim(tad_ID) + '''   ');
          Sql.EndUpdate;
          Open;
       end;
   end;

   if Trim(cQuery.Fields[1].AsString) <> '' then
   begin
      if (Trim(cQuery.Fields[1].AsString) < Trim(tad_GUI_TDT)) then
         tad_GUI_TDT := cQuery.Fields[1].AsString;
      // 무급전공의(94) 및 무급전임의(93)용 쿼리 : 무급전공의 및 전임의는 급여 내역이 없으므로 입사일과 퇴직일 연말정산일자 기준으로 귀속년도를 구한다.
      // 2007-01-23
      // 전공의(파견자) 포함 : 95
      if (tad_JOBTYPE_CD = '93') or (tad_JOBTYPE_CD = '94') or (tad_JOBTYPE_CD = '95') then
      begin
         tad_GUI_TDT := cQuery.Fields[1].AsString;
      end;
   end
   else
   begin
         tad_GUI_TDT := Trim(ADJ_DT);
   end;
   if Copy(Trim(cQuery.Fields[0].AsString), 1, 4) = Copy(Trim(ADJ_DT), 1, 4) then
   begin
      tad_GUI_FDT := cQuery.Fields[0].AsString;
   end
   else if Copy(Trim(cQuery.Fields[0].AsString), 1, 4) < Copy(Trim(ADJ_DT), 1, 4) then
   begin
      tad_GUI_FDT := Copy(Trim(ADJ_DT), 1, 4) + '0101';
   end;
}
   cQuery.Close;
   cQuery.Free;
end;

{/*=================================================================
      의료비공제액 산출 함수
  ================================================================*/}

procedure Calc_Proc_get_medi;
var
   aQuery: TADOQuery;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   //i_NTMP1 := Trunc(tad_WKINCM * 0.03); //* 근로소득(상여포함총금액)의 3%금액 */
   i_NTMP1 := Trunc(tad_WK_P_SUM * 0.03);         //* 근로소득(상여포함총금액)의 3%금액 */

   aQuery := TADOQuery.Create(Application);
   aQuery.Connection := GBDMS.ADOConnection1;
   aQuery.LockType := ltBatchOptimistic;
   with aQuery do
   begin
      Sql.Clear;
      Sql.BeginUpdate;
      {
            Sql.ADD(' SELECT A.ID, CASE WHEN FAMLY_CD = ''01'' THEN 1 ELSE ');
            Sql.ADD('       (CASE WHEN OLD_SPRT1_YN = ''Y'' THEN 1 ELSE ');
            Sql.ADD('       (CASE WHEN OLD_SPRT2_YN = ''Y'' THEN 1 ELSE ');
            Sql.ADD('       (CASE WHEN CRIPPLE_YN = ''Y'' THEN 1 ELSE 0 END) END) END) END VALUE_CD,SUM(ADJ_AMT) ADJ_AMT ');
            Sql.ADD('  FROM GBYRADJT_MEDI A,GBYFAMLLY B ');
            Sql.ADD(' where A.ID = ' + QuotedStr(tad_ID) + '        ');
            Sql.ADD(' AND B.YEAR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
            Sql.ADD(' AND A.SSN = B.SSN            ');
            Sql.ADD(' AND A.ID = B.ID              ');
            Sql.ADD(' GROUP BY A.ID,FAMLY_CD       ');
      }
      Sql.ADD(' SELECT A.ID,FAMLY_CD,ISNULL(RTRIM(OLD_SPRT1_YN),''N'') OLD_SPRT1_YN,ISNULL(RTRIM(OLD_SPRT2_YN),''N'')  OLD_SPRT2_YN, ');
      Sql.ADD(' ISNULL(RTRIM(CRIPPLE_YN),''N'')  CRIPPLE_YN, ADJ_AMT               ');
///2010.01.26 65세이상 의료비  -start
      Sql.ADD('  ,A.SIX                                                            ');
///2010.01.26 65세이상 의료비  -end
      Sql.ADD(' FROM                                                             ');
      Sql.ADD(' (                                                                ');
      Sql.ADD(' SELECT ID,ADJMT_YR,SSN,SUM(ADJ_AMT) ADJ_AMT ');
///2010.01.26 65세이상 의료비  -start
      Sql.ADD('      , case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and     ');
      Sql.ADD('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''   ');
      Sql.ADD('                    else ''N'' end SIX                         ');
///2010.01.26 65세이상 의료비  -end
      Sql.ADD('      FROM GBYRADJT_MEDI   ');
      Sql.ADD(' WHERE ID = ' + QuotedStr(tad_ID) + '        ');
      Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
      Sql.ADD(' GROUP BY ID,ADJMT_YR,SSN ');
///2010.01.26 65세이상 의료비  -start
      Sql.ADD('     ,  case when ((substring(SSN,7,1) in (''1'',''2'',''5'',''6'')) and     ');
      Sql.ADD('                  ( (convert(int,ADJMT_YR)) -(convert(int,''19''+substring(SSN,1,2)))>= 65)) then ''Y''   ');
      Sql.ADD('                    else ''N'' end                          ');
///2010.01.26 65세이상 의료비  -end
      Sql.ADD('      ) A, GBYFAMLLY B                        ');
      Sql.ADD(' WHERE  A.SSN *= B.SSN                                            ');
      Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
      Sql.ADD(' AND A.ADJMT_YR *= B.YEAR                                         ');
      Sql.ADD(' AND A.ID *= B.ID  ');
      Sql.EndUpdate;
      Open;
      if RecordCount > 0 then
      begin
         First;
         while not Eof do
         begin
            if ((FieldByName('FAMLY_CD').AsString = '01') or
               (FieldByName('OLD_SPRT1_YN').AsString = 'Y') or
               (FieldByName('CRIPPLE_YN').AsString = 'Y') or
 ///2010.01.26 65세이상 의료비  -start
                (FieldByName('SIX').AsString = 'Y') or
 ///2010.01.26 65세이상 의료비  -end

               (FieldByName('OLD_SPRT2_YN').AsString = 'Y')) then
               i_NTMP2 := i_NTMP2 + FieldByName('ADJ_AMT').AsFloat //본인,경로,장애
            else
               i_NTMP3 := i_NTMP3 + FieldByName('ADJ_AMT').AsFloat; //일반
            Next;
         end;
      end;
   end;

   tad_MEDI_AMT_SUM := 0; // 본인 및 경로, 장애, 일반의료비의 총액을 저장하기 위하여 필요.
   tad_MEDI_AMT_SUM_TOTAL := 0;
   // 본인 및 경로, 장애, 일반의료비의 총액을 저장하기 위하여 필요.(총액을 보존한다.) 2007-12-26
   tad_MEDI_AMT_SUM_TOTAL := i_NTMP2 + i_NTMP3;
   // 의료비 공제 액이 총급여의 3프로를 초과하지 못할경우 카드비에 대해서는 빠지는 금액 없이 전액 카드 쪽으로 합산 되어야 한다.
   tad_MEDI_AMT_SUM := i_NTMP2 + i_NTMP3;
   //* 본인 및 기타 기본공제대상자 의료비 지출 총액 2007-12-18 의료비 중복공제 배재 원칙에 의하여 추가*/
   //* 카드 사용액 중 의료비 중복공제 배제금액 제외시 필요함.*/
   //*2009.12.17 의료비 중복공제 배제금은 신용카드공제 에서 처리한다. sg_card GBYRADJT_CARD의 ADJMT_OAMT

   if (i_NTMP2 <= 0) and (i_NTMP3 <= 0) then
   begin
      tad_MEDI_AMT := 0;
      tad_MEDI_AMT_SUM := 0;
      exit;
   end;

 IF  (copy(tad_ADJMT_DT,1,4) <=  '2008') THEN
   BEGIN
      if i_NTMP3 - i_NTMP1 > 5000000 then            //나항 의료비, 한도적용
       i_NTMP4 := 5000000
      else
       i_NTMP4 := i_NTMP3 - i_NTMP1;
   END
 ELSE   //2009년 연말정산
  BEGIN
////2009.12.17 2009 연말정산 근로소득공제 추가
////2009년 의료비소득 공제 한도 500만원 -> 700만원으로 상향 조정 -start
   if i_NTMP3 - i_NTMP1 > 7000000 then            //나항 의료비, 한도적용
      i_NTMP4 := 7000000
   else
      i_NTMP4 := i_NTMP3 - i_NTMP1;
////2009년 의료비소득 공제 한도 500만원 -> 700만원으로 상향 조정 -end
 END;


   if (i_NTMP2 + i_NTMP4) > 0 then
   begin
      tad_MEDI_AMT := i_NTMP2 + i_NTMP4;
      tad_MEDI_AMT_SUM := tad_MEDI_AMT_SUM - tad_MEDI_AMT;
      // 의료비 사용 총액 - 의료비 공제액 = 의료비를 공제받지 못한 금액
   end
   else
   begin
      if (i_NTMP2 + i_NTMP4) < 0 then
      begin
         tad_MEDI_AMT := 0;
         tad_MEDI_AMT_SUM := 0;
      end;
   end;

   m_Message_String.Add('의료비 : ' + FormatFloat('#,###', tad_MEDI_AMT));
end;



// 2007년도 주택마련저축 백업..
{
procedure Calc_Proc_get_HouseFund;
var
   aQuery: TADOQuery;
   iNTMP1: Double;                                ///*  interger temp             */
   iNTMP2: Double;                                ///*  interger temp             */
   iNTMP3: Double;                                ///*  interger temp             */
   iNTMP4: Double;                                ///*  interger temp             */
   iNTMP5: Double;                                ///*  interger temp             */
   iNTMP6: Double;                                ///*  interger temp             */
   iNTMP7: Double;                                ///*  interger temp             */
   iNTMP8: Double;                                ///*  interger temp             */
begin
   iNTMP1 := 0;
   iNTMP2 := 0;
   iNTMP3 := 0;
   iNTMP4 := 0;
   iNTMP5 := 0;
   iNTMP6 := 0;
   iNTMP7 := 0;
   iNTMP8 := 0;
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.ADD(' SELECT * FROM GBYRADJT_HFUND ');
         Sql.ADD(' WHERE ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin

               //STOC_INST1   청약부금
               //STOC_INST2   청약저축
               //STOC_INST3   근로자주택마련저축
               //STOC_SAVE1    장기주택마련저축
               //STOC_SAVE2    주택임차차입 원리금 상환
               //STOC_SAVE3    주택취득입금
               //STOC_HSAV1    상환 15년
               //STOC_HSAV2    상환 10년

               //청약부금 2008년도 연말정산시 폐지.....2009.02.06 김준열.....
               // iNTMP1 := iNTMP1 + FieldByName('STOC_INST1').AsFloat;

               //******** 2008년도 연말정산시 아래 세항목은 그밖의소득공제부분의 주택바련저축소득공제로 갈음한다.2009.02.06 김준열********//
               //청약 저축
               iNTMP2 := iNTMP2 + FieldByName('STOC_INST2').AsFloat;
               //근로자주택마련
               iNTMP3 := iNTMP3 + FieldByName('STOC_INST3').AsFloat;
               //장기주택마련
               iNTMP4 := iNTMP4 + FieldByName('STOC_SAVE1').AsFloat;
               //*************************************************************************************************************************//

               //******** 2008년도 연말정산시 아래 항목은 특별공제 부분의 장기주택임차차입금원리금상환액으로 갈음한다.2009.02.06 김준열********//
               //주택임차차입원리금상환만
               iNTMP5 := iNTMP5 + FieldByName('STOC_SAVE2').AsFloat;
               //*************************************************************************************************************************//


               //주택취득입금 2008년도 연말정산시 폐지....2009.02.06 김준열....
               //iNTMP6 := iNTMP6 + FieldByName('STOC_SAVE3').AsFloat;

               //******** 2008년도 연말정산시 아래 두항목은 장기주택저당차입금 이자상환액으로 갈음한다.2009.02.06 김준열********//
               //15년 싱환 이자
               iNTMP7 := iNTMP7 + FieldByName('STOC_HSAV1').AsFloat;
               //10년 상환 이자
               iNTMP8 := iNTMP8 + FieldByName('STOC_HSAV2').AsFloat;
               //***************************************************************************************************************//
               Next;
            end;
         end;
      end;

//       공제한도: 당해연도에 지급한 이자상환금액 연1,000만원(2003년은 600만원, 2002년 이전은 300만원)
//         공제종류 및 공제금액 (법52조) : 1＋2＋3＋4 [종합한도 금액 : 1,000만원(600만원)]
//      공제 종류 	공제 금액(한도금액)
//      1. 주택마련저축공제 	저축 불입액 × 40%
//      2. 주택임차차입금 원리금상환액공제 	원리금 상환액 × 40%
//      3. 주택취득차입금 원리금상환액공제 	원리금 상환액 × 40%
//          ==> 1＋2＋3 : 한도 300만원
//      4. 장기주택저당차입금 이자상환액공제 	이자 상환액 [1,000만원(600만원) 한도]
//        ==> 1＋2＋3 + 4 : 1000만원한도
//      ※ 종전 10년 이상 15년 미만 상환기간의 장기주택저당차입금 이상환액의 공제한도는 600만원임

//       청약 부금
//      공제금액 - 불입금액의 40%(공제 한도: 연96만원, 연간저축불입액 한도: 240만원)
//     불입한도 - 분기별 300만원(월 100만원)

      ///-------------- 저축공제 + 원리금 상환 공제 계산 ----------------------//
      iNTMP1 := Trunc(iNTMP1 * 0.4);              //불입금액의 40%
      if iNTMP1 >= 960000 then
         i_NTMP1 := i_NTMP1 + 960000
      else
         i_NTMP1 := i_NTMP1 + iNTMP1;
//      청약 저축 공제금액 - 불입금액의 40%
      iNTMP2 := Trunc(iNTMP2 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP2;
//      근로자 저축 공제금액 - 불입금액의 40%
      iNTMP3 := Trunc(iNTMP3 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP3;

//       장기주택 마련
//      공제금액 - 불입금액의 40%(한도: 연300만원,불입금액기준 750만원)
//      불입한도 - 분기별 300만원(월 100만원)
      iNTMP4 := Trunc(iNTMP4 * 0.4);              //불입금액의 40%

      //i_NTMP1 := i_NTMP1 + iNTMP2  + iNTMP3  + iNTMP4;
      //if i_NTMP1 >= 3000000 then
      //   i_NTMP1 := 3000000;

      //i_NTMP1 := i_NTMP1 + iNTMP4;

//       주택임차 차입금 원리금 상환
      iNTMP5 := Trunc(iNTMP5 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP5;
//       주택취득 차입금 원리금 상환
      iNTMP6 := Trunc(iNTMP6 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP6;

      i_NTMP1 := i_NTMP1 + iNTMP2 + iNTMP3 + iNTMP4 + iNTMP5 + iNTMP6;
      ///300만 한도 체크.....
      if i_NTMP1 > 3000000 then
         tad_HFUND_AMT := 3000000
      else
         tad_HFUND_AMT := i_NTMP1;

      ///-------------- 저축공제 + 원리금 상환 공제 계산 ----------------------//
      //10년 상환 조건 한도 600만원
      //if iNTMP8 > 6000000 then
      //   iNTMP8 := 6000000;

      if (iNTMP7 + iNTMP8) > 10000000 then
         tad_HFUND_AMT := tad_HFUND_AMT + 10000000
      else
         tad_HFUND_AMT := tad_HFUND_AMT + (iNTMP7 + iNTMP8);

      if tad_HFUND_AMT > 10000000 then
         tad_HFUND_AMT := 10000000;

      m_Message_String.Add('주택자금 : ' + FormatFloat('#,###', tad_HFUND_AMT));

   finally
      aQuery.Destroy;
   end;
end;
}

//2011.01.13 청약-주택청약-장기주택마련-근로자주택마련
procedure Calc_Proc_get_HouseFund;
var
   aQuery: TADOQuery;
   iNTMP1: Double;                                ///*  interger temp             */
   iNTMP2: Double;                                ///*  interger temp             */
   iNTMP3: Double;                                ///*  interger temp             */
   iNTMP4: Double;                                ///*  interger temp             */

begin
   iNTMP1 := 0;
   iNTMP2 := 0;
   iNTMP3 := 0;
   iNTMP4 := 0;

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.ADD(' SELECT * FROM GBYRADJT_HFUND ');
         Sql.ADD(' WHERE ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               //청약부금 2008년도 연말정산시 폐지.....2009.02.06 김준열.....
               // iNTMP1 := iNTMP1 + FieldByName('STOC_INST1').AsFloat;

               //******** 2008년도 연말정산시 아래 세항목은 그밖의소득공제부분의 주택바련저축소득공제로 갈음한다.2009.02.06 김준열********//
               //청약 저축
               iNTMP1 := iNTMP1 + FieldByName('STOC_INST2').AsFloat;
               //근로자주택마련
               iNTMP2 := iNTMP2 + FieldByName('STOC_INST3').AsFloat;

////2011.05.23 1.바뀐 세법 연도별로 반영  -start
            IF (copy(tad_ADJMT_DT,1,4) < '2010') THEN
              BEGIN
               iNTMP3 := iNTMP3 + FieldByName('STOC_SAVE1').AsFloat + FieldByName('STOC_SAVE11').AsFloat;
              END
            ELSE      //2010년 연말정산  사용
             BEGIN
               //2011.02.14 8800만원이 넘으면 장기주택마련을 쓸수없다.
               if   tad_WK_P_SUM >= 88000000 then
                 begin
                    iNTMP3 :=0;
                 end
               else
                  begin
               //장기주택마련
               iNTMP3 := iNTMP3 + FieldByName('STOC_SAVE1').AsFloat + FieldByName('STOC_SAVE11').AsFloat;
                  end;
               //2011.01 주택청약종합저축
             END ;
////2011.05.23 1.바뀐 세법 연도별로 반영  -end
               iNTMP4 := iNTMP4 + FieldByName('STOC_HLSA1').AsFloat;

               //*************************************************************************************************************************//
               Next;
            end;
         end;
      end;
      {
       공제한도: 당해연도에 지급한 이자상환금액 연1,000만원(2003년은 600만원, 2002년 이전은 300만원)
         공제종류 및 공제금액 (법52조) : 1＋2＋3＋4 [종합한도 금액 : 1,000만원(600만원)]
      공제 종류 	공제 금액(한도금액)
      1. 주택마련저축공제 	저축 불입액 × 40%
      2. 주택임차차입금 원리금상환액공제 	원리금 상환액 × 40%
      3. 주택취득차입금 원리금상환액공제 	원리금 상환액 × 40%
          ==> 1＋2＋3 : 한도 300만원
      4. 장기주택저당차입금 이자상환액공제 	이자 상환액 [1,000만원(600만원) 한도]
        ==> 1＋2＋3 + 4 : 1000만원한도
      ※ 종전 10년 이상 15년 미만 상환기간의 장기주택저당차입금 이상환액의 공제한도는 600만원임
      }
      { 청약 부금
      공제금액 - 불입금액의 40%(공제 한도: 연96만원, 연간저축불입액 한도: 240만원)
     불입한도 - 분기별 300만원(월 100만원)
      }

////2011.05.23 2.바뀐 세법 연도별로 반영  -start
 IF  (copy(tad_ADJMT_DT,1,4) <  '2010') THEN
  BEGIN

     //청약 저축 공제금액 - 불입금액의 40%
      iNTMP1 := Trunc(iNTMP1 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP2;

    //  근로자 저축 공제금액 - 불입금액의 40%
      iNTMP2 := Trunc(iNTMP2 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP3;

      // 장기주택 마련 공제금액 - 불입금액의 40%(한도: 연300만원,불입금액기준 750만원)
      //불입한도 - 분기별 300만원(월 100만원)
      iNTMP3 := Trunc(iNTMP3 * 0.4);              //불입금액의 40%

      //2011.01 주택청약종합저축
      iNTMP4 := Trunc(iNTMP4 * 0.4);              //불입금액의 40%


  END
 ELSE    //2010년 연말정산  사용
  BEGIN
      {청약 저축 공제금액 - 불입금액의 40%}
          if  iNTMP1 > 1200000  then
           begin
           iNTMP1 := 1200000 ;
           end
          else
           begin
           iNTMP1 := iNTMP1 ;
           end ;

          iNTMP1 := Trunc(iNTMP1 * 0.4);              //불입금액의 40%
          //i_NTMP1 := i_NTMP1 + iNTMP2;
          {근로자 저축 공제금액 - 불입금액의 40%}
          iNTMP2 := Trunc(iNTMP2 * 0.4);              //불입금액의 40%
          //i_NTMP1 := i_NTMP1 + iNTMP3;

          // 장기주택 마련 공제금액 - 불입금액의 40%(한도: 연300만원,불입금액기준 750만원)
          //불입한도 - 분기별 300만원(월 100만원)}
          iNTMP3 := Trunc(iNTMP3 * 0.4);              //불입금액의 40%

          //2011.01 주택청약종합저축
          if  iNTMP4 > 1200000  then
           begin
           iNTMP4 := 1200000 ;
           end
          else
           begin
           iNTMP4 := iNTMP4 ;
           end ;

          iNTMP4 := Trunc(iNTMP4 * 0.4);              //불입금액의 40%
  END;
////2011.05.23 2.바뀐 세법 연도별로 반영  -end

      i_NTMP1 := i_NTMP1 + iNTMP1 + iNTMP2 + iNTMP3+iNTMP4 ;

//2011.01.13  주택임차차입금원리금상환액,월세액도 근원천에 따로 표기해주기위해 추가-짜증--;;    -start
//힌계금액에서 근로원천에 나열되어있는 순서대로 뺀다.
//연간한계 금액300-주택임차차입금원리금상환액-월세액-장기주택저당차입금이자상환액-청약-주택청약-장기주택마련-근로자주택마련
      ///300만 한도 체크.....

////2011.05.23 2.바뀐 세법 연도별로 반영  -start
 IF  (copy(tad_ADJMT_DT,1,4) <=  '2008') THEN
  BEGIN
      if i_NTMP1 > 3000000 then
         tad_HFUND_AMT_1 := 3000000
      else
         tad_HFUND_AMT_1 := i_NTMP1;
  END
 ELSE IF  (copy(tad_ADJMT_DT,1,4) =  '2009') THEN
  BEGIN
       ///300만 한도 체크.....
      if (i_NTMP1 + tad_HFUND_AMT_2) > 3000000 then
         tad_HFUND_AMT_1 := 3000000 -tad_HFUND_AMT_2
      else
         tad_HFUND_AMT_1 := tad_HFUND_AMT_1 + i_NTMP1;

  END
 ELSE   //2010년 연말정산  사용
  BEGIN
      If (i_NTMP1 + tad_HFUND_AMT_2) > 3000000 Then      //*주택자금과 주택마련의 합계가 300이 넘었다.*//
        Begin
         tad_HFUND_AMT_1 := 3000000 -tad_HFUND_AMT_2 ;  // 주택마련 =연간한계금액 -주택자금합계(장기주택저당차입금이자상환액제외)
           if  (tad_HFUND_AMT_1 -iNTMP1) <= 0 then        //주택마련금액-청약저축이 0 이거나 작으면 다른 값들은 0
              begin
              tad_HOUSE_AMT_1 := tad_HFUND_AMT_1  ;      //   청약저축
              tad_HOUSE_AMT_2 := 0  ;                    //   주택청약저축
              tad_HOUSE_AMT_3 := 0  ;                    //   장기주택마련
              tad_HOUSE_AMT_4 := 0  ;                    //   근로자주택마련
              end
          else if  (tad_HFUND_AMT_1 -iNTMP1-iNTMP4) <= 0 then   //주택마련금액-청약저축-주택청약저축 이 0 이거나 작으면 다른 값들은 0
              begin
              tad_HOUSE_AMT_1 := iNTMP1  ;                      //   청약저축
              tad_HOUSE_AMT_2 := tad_HFUND_AMT_1 -iNTMP1  ;     //   주택청약저축
              tad_HOUSE_AMT_3 := 0  ;                           //   장기주택마련
              tad_HOUSE_AMT_4 := 0  ;                           //   근로자주택마련
              end
          else if  (tad_HFUND_AMT_1 -iNTMP1-iNTMP4-iNTMP3) <= 0 then   //주택마련금액-청약저축-주택청약저축-장기주택마련 이 0 이거나 작으면 다른 값들은 0
              begin
              tad_HOUSE_AMT_1 := iNTMP1  ;                                //   청약저축
              tad_HOUSE_AMT_2 := iNTMP4 ;                                 //   주택청약저축
              tad_HOUSE_AMT_3 := tad_HFUND_AMT_1 -iNTMP1-iNTMP4     ; //   장기주택마련
              tad_HOUSE_AMT_4 := 0  ;                                     //   근로자주택마련
              end
          else if  (tad_HFUND_AMT_1 -iNTMP1-iNTMP4-iNTMP3-iNTMP2) <= 0 then   //주택마련금액-청약저축-주택청약저축-장기주택마련 이 0 이거나 작으면 다른 값들은 0
              begin
              tad_HOUSE_AMT_1 := iNTMP1  ;                                        //   청약저축
              tad_HOUSE_AMT_2 := iNTMP4  ;                                        //   주택청약저축
              tad_HOUSE_AMT_3 := iNTMP3  ;                                        //   장기주택마련
              tad_HOUSE_AMT_4 := tad_HFUND_AMT_1 -iNTMP1-iNTMP4-iNTMP3  ;  //   근로자주택마련
              end ;
        End
      Else                                               //*주택자금과 주택마련의 합계가 300이 안넘었다.*//
        Begin                                            //고로 발생한 금액을 그대로 기입한다.
         tad_HFUND_AMT_1 := tad_HFUND_AMT_1 + i_NTMP1;
         tad_HOUSE_AMT_1 := iNTMP1  ;     //   청약저축
         tad_HOUSE_AMT_2 := iNTMP4  ;     //   주택청약저축
         tad_HOUSE_AMT_3 := iNTMP3  ;     //   장기주택마련
         tad_HOUSE_AMT_4 := iNTMP2   ;    //   근로자주택마련
        End;
  END;

      m_Message_String.Add('주택자금 : ' + FormatFloat('#,###', tad_HFUND_AMT_1));

   finally
      aQuery.Destroy;
   end;
end;

{//2011.01.13 2009연말정산시 사용-start
procedure Calc_Proc_get_HouseFund;
var
   aQuery: TADOQuery;
   iNTMP1: Double;                                ///*  interger temp             */
   iNTMP2: Double;                                ///*  interger temp             */
   iNTMP3: Double;                                ///*  interger temp             */
   iNTMP4: Double;                                ///*  interger temp             */

begin
   iNTMP1 := 0;
   iNTMP2 := 0;
   iNTMP3 := 0;
   iNTMP4 := 0;

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.ADD(' SELECT * FROM GBYRADJT_HFUND ');
         Sql.ADD(' WHERE ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               //청약부금 2008년도 연말정산시 폐지.....2009.02.06 김준열.....
               // iNTMP1 := iNTMP1 + FieldByName('STOC_INST1').AsFloat;

               //******** 2008년도 연말정산시 아래 세항목은 그밖의소득공제부분의 주택바련저축소득공제로 갈음한다.2009.02.06 김준열********//
               //청약 저축
               iNTMP1 := iNTMP1 + FieldByName('STOC_INST2').AsFloat;
               //근로자주택마련
               iNTMP2 := iNTMP2 + FieldByName('STOC_INST3').AsFloat;
               //장기주택마련
               iNTMP3 := iNTMP3 + FieldByName('STOC_SAVE1').AsFloat;
               //2011.01 주택청약종합저축
               iNTMP4 := iNTMP4 + FieldByName('STOC_HLSA1').AsFloat;

               //*************************************************************************************************************************//
               Next;
            end;
         end;
      end;

//       공제한도: 당해연도에 지급한 이자상환금액 연1,000만원(2003년은 600만원, 2002년 이전은 300만원)
//         공제종류 및 공제금액 (법52조) : 1＋2＋3＋4 [종합한도 금액 : 1,000만원(600만원)]
//      공제 종류 	공제 금액(한도금액)
//      1. 주택마련저축공제 	저축 불입액 × 40%
//      2. 주택임차차입금 원리금상환액공제 	원리금 상환액 × 40%
//      3. 주택취득차입금 원리금상환액공제 	원리금 상환액 × 40%
//          ==> 1＋2＋3 : 한도 300만원
//      4. 장기주택저당차입금 이자상환액공제 	이자 상환액 [1,000만원(600만원) 한도]
//        ==> 1＋2＋3 + 4 : 1000만원한도
//      ※ 종전 10년 이상 15년 미만 상환기간의 장기주택저당차입금 이상환액의 공제한도는 600만원임

      // 청약 부금
     // 공제금액 - 불입금액의 40%(공제 한도: 연96만원, 연간저축불입액 한도: 240만원)
    // 불입한도 - 분기별 300만원(월 100만원)


     //청약 저축 공제금액 - 불입금액의 40%
      iNTMP1 := Trunc(iNTMP1 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP2;

    //  근로자 저축 공제금액 - 불입금액의 40%
      iNTMP2 := Trunc(iNTMP2 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP3;

      // 장기주택 마련 공제금액 - 불입금액의 40%(한도: 연300만원,불입금액기준 750만원)
      //불입한도 - 분기별 300만원(월 100만원)
      iNTMP3 := Trunc(iNTMP3 * 0.4);              //불입금액의 40%

      //2011.01 주택청약종합저축
      iNTMP4 := Trunc(iNTMP4 * 0.4);              //불입금액의 40%


      i_NTMP1 := i_NTMP1 + iNTMP1 + iNTMP2 + iNTMP3+iNTMP4 ;
      ///300만 한도 체크.....
      if (i_NTMP1 + tad_HFUND_AMT_2) > 3000000 then
         tad_HFUND_AMT_1 := 3000000 -tad_HFUND_AMT_2
      else
         tad_HFUND_AMT_1 := tad_HFUND_AMT_1 + i_NTMP1;

//2010.02.04 2008년연말정산까지 사용분
//      // 장기주택 마련 공제금액 - 불입금액의 40%(한도: 연300만원,불입금액기준 750만원)
//      불입한도 - 분기별 300만원(월 100만원)
//      iNTMP3 := Trunc(iNTMP3 * 0.4);              //불입금액의 40%
//
//      i_NTMP1 := i_NTMP1 + iNTMP1 + iNTMP2 + iNTMP3;
//      ///300만 한도 체크.....
//      if i_NTMP1 > 3000000 then
//         tad_HFUND_AMT_1 := 3000000
//      else
//         tad_HFUND_AMT_1 := i_NTMP1;
//2010.02.04 2008년연말정산까지 사용분

      m_Message_String.Add('주택자금 : ' + FormatFloat('#,###', tad_HFUND_AMT_1));

   finally
      aQuery.Destroy;
   end;
end;
//2011.01.13 2009연말정산시 사용-end}

procedure Calc_Proc_get_HouseFund_1;
var
   aQuery: TADOQuery;
   iNTMP1,iNTMP2: Double;                                ///*  interger temp             */
begin
   iNTMP1 := 0;
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.ADD(' SELECT * FROM GBYRADJT_HFUND ');
         Sql.ADD(' WHERE ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               //******** 2008년도 연말정산시 아래 항목은 특별공제 부분의 장기주택임차차입금원리금상환액으로 갈음한다.2009.02.06 김준열********//
               //주택임차차입원리금상환만
               iNTMP1 := iNTMP1 + FieldByName('STOC_SAVE2').AsFloat;
               //2010.월세 추가
               iNTMP2 := iNTMP2 + FieldByName('STOC_HSAV3').AsFloat;

               //*************************************************************************************************************************//
               Next;
            end;
         end;
      end;
      {
       공제한도: 당해연도에 지급한 이자상환금액 연1,000만원(2003년은 600만원, 2002년 이전은 300만원)
         공제종류 및 공제금액 (법52조) : 1＋2＋3＋4 [종합한도 금액 : 1,000만원(600만원)]
      공제 종류 	공제 금액(한도금액)
      1. 주택마련저축공제 	저축 불입액 × 40%
      2. 주택임차차입금 원리금상환액공제 	원리금 상환액 × 40%
      3. 주택취득차입금 원리금상환액공제 	원리금 상환액 × 40%
          ==> 1＋2＋3 : 한도 300만원
      4. 장기주택저당차입금 이자상환액공제 	이자 상환액 [1,000만원(600만원) 한도]
        ==> 1＋2＋3 + 4 : 1000만원한도
      ※ 종전 10년 이상 15년 미만 상환기간의 장기주택저당차입금 이상환액의 공제한도는 600만원임
      }
      { 청약 부금
      공제금액 - 불입금액의 40%(공제 한도: 연96만원, 연간저축불입액 한도: 240만원)
     불입한도 - 분기별 300만원(월 100만원)
      }
      ///-------------- 저축공제 + 원리금 상환 공제 계산 ----------------------//

      // 주택임차 차입금 원리금 상환  //
      iNTMP1 := Trunc(iNTMP1 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP5;

      //2010.월세 추가
      iNTMP2 := Trunc(iNTMP2 * 0.4);

      //i_NTMP1 := i_NTMP1 + iNTMP1;

       //2010.월세 추가
        i_NTMP1 := i_NTMP1 + iNTMP1 + iNTMP2;

//2011.01.13  주택임차차입금원리금상환액,월세액도 근원천에 따로 표기해주기위해 추가-짜증--;;    -start
      //힌계금액에서 근로원천에 나열되어있는 순서대로 뺀다.
      //연간한계 금액300-주택임차차입금원리금상환액-월세액-장기주택저당차입금이자상환액-청약-주택청약-장기주택마련-근로자주택마련
      ///300만 한도 체크.....
      If (i_NTMP1 ) > 3000000 Then           //*월세와 주택임차차입금원리금상환액의 합계가 300이 넘었다.*//
        begin
         if iNTMP1 > 3000000 then            //1.주택임차차입금원리금상환액이 300이 넘었으면
            begin
            tad_HFUND_AMT_2 := 3000000 ;      //주택자금합계(장기주택저당차입금이자상환액제외)
            tad_HFUND_AMT_4 := 3000000 ;      //주택임차차입금원리금상환액
            tad_MONTH_MONY  := 0;             //   월세액    한계금액에 걸리니까 월세액은 0으로
            end
         else                                //2.주택임차차입금원리금상환액이 300이 안넘었으면
            begin
            tad_HFUND_AMT_2  :=3000000;           //주택자금합계(장기주택저당차입금이자상환액제외)
            tad_HFUND_AMT_4 := iNTMP1 ;           //주택임차차입금원리금상환액
            tad_MONTH_MONY  := 3000000 -iNTMP1 ;  //  월세액  =한계금액 -주택임차차입금원리금상환액
            end  ;
        end
      Else                                   //*월세와 주택임차차입금원리금상환액의 합계가 300이 안넘었다.*//
        begin                               //고로 발생한 금액을 그대로 기입한다.
         tad_HFUND_AMT_2 := i_NTMP1;
         tad_HFUND_AMT_4 := iNTMP1 ;        //주택임차차입금원리금상환액
         tad_MONTH_MONY  := iNTMP2;         //월세액
       end;

//2011.01.13  주택임차차입금원리금상환액,월세액도 근원천에 따로 표기해주기위해 추가-짜증--;;     -end


{//2011.01.13 2009년연말정산까지 사용본 -start
      ///300만 한도 체크.....
      if (i_NTMP1 ) > 3000000 then
         tad_HFUND_AMT_2 := 3000000
      else
         tad_HFUND_AMT_2 := i_NTMP1;
//2011.01.13 2009년연말정산까지 사용본 -end}

{ //2010.02.04 2008년연말정산까지 사용본
      // 주택임차 차입금 원리금 상환  //
      iNTMP1 := Trunc(iNTMP1 * 0.4);              //불입금액의 40%
      //i_NTMP1 := i_NTMP1 + iNTMP5;

      i_NTMP1 := i_NTMP1 + iNTMP1;
      ///300만 한도 체크.....
      if (i_NTMP1 + tad_HFUND_AMT_1) > 3000000 then
         tad_HFUND_AMT_2 := 3000000 - tad_HFUND_AMT_1
      else
         tad_HFUND_AMT_2 := tad_HFUND_AMT_2 + i_NTMP1;
//2010.02.04 2008년연말정산까지 사용본}

      m_Message_String.Add('주택자금 : ' + FormatFloat('#,###', tad_HFUND_AMT_2));

   finally
      aQuery.Destroy;
   end;
end;



//
procedure Calc_Proc_get_HouseFund_2;
var
   aQuery: TADOQuery;
   iNTMP1: Double;                                ///*  interger temp             */
   iNTMP2: Double;                                ///*  interger temp             */
begin
   iNTMP1 := 0;
   iNTMP2 := 0;
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.ADD(' SELECT * FROM GBYRADJT_HFUND ');
         Sql.ADD(' WHERE ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + ' ');
         open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               //******** 2008년도 연말정산시 아래 두항목은 장기주택저당차입금 이자상환액으로 갈음한다.2009.02.06 김준열********//
               //15년 싱환 이자
               iNTMP1 := iNTMP1 + FieldByName('STOC_HSAV1').AsFloat;
               //10년 상환 이자
               iNTMP2 := iNTMP2 + FieldByName('STOC_HSAV2').AsFloat;
               //***************************************************************************************************************//
               Next;
            end;
         end;
      end;

//       공제한도: 당해연도에 지급한 이자상환금액 연1,000만원(2003년은 600만원, 2002년 이전은 300만원)
//         공제종류 및 공제금액 (법52조) : 1＋2＋3＋4 [종합한도 금액 : 1,000만원(600만원)]
//      공제 종류 	공제 금액(한도금액)
//      1. 주택마련저축공제 	저축 불입액 × 40%
//      2. 주택임차차입금 원리금상환액공제 	원리금 상환액 × 40%
//      3. 주택취득차입금 원리금상환액공제 	원리금 상환액 × 40%
//          ==> 1＋2＋3 : 한도 300만원
//      4. 장기주택저당차입금 이자상환액공제 	이자 상환액 [1,000만원(600만원) 한도]
//        ==> 1＋2＋3 + 4 : 1000만원한도
//      ※ 종전 10년 이상 15년 미만 상환기간의 장기주택저당차입금 이상환액의 공제한도는 600만원임




      if iNTMP2 + tad_HFUND_AMT_1 + tad_HFUND_AMT_2 > 6000000 then
          i_NTMP2 := i_NTMP2 + 6000000 - tad_HFUND_AMT_1 - tad_HFUND_AMT_2
      else
          i_NTMP2 := i_NTMP2 + iNTMP2;

      if iNTMP1 + i_NTMP1 + tad_HFUND_AMT_1 + tad_HFUND_AMT_2 > 10000000 then
          i_NTMP1 := i_NTMP1 + 10000000 - tad_HFUND_AMT_1 - tad_HFUND_AMT_2 - i_NTMP2
      else
          i_NTMP1 := i_NTMP1 + iNTMP1;

      tad_HFUND_AMT_3 := tad_HFUND_AMT_3 + i_NTMP1 + i_NTMP2;

      m_Message_String.Add('주택자금 : ' + FormatFloat('#,###', tad_HFUND_AMT_3));

   finally
      aQuery.Destroy;
   end;
end;


{/*=================================================================
      장기적립식펀드 공제 산출 프로시져..
  ================================================================*/}
procedure Calc_Proc_get_Fund;
var
   aQuery: TADOQuery;
   iNTMP1: Double;                                ///*  interger temp             */
   iNTMP2: Double;                                ///*  interger temp             */
   iNTMP3: Double;                                ///*  interger temp             */
   iNTMP4: Double;                                ///*  interger temp             */
   iNTMP5: Double;                                ///*  interger temp             */
   iNTMP6: Double;                                ///*  interger temp             */
   iNTMP7: Double;                                ///*  interger temp             */
   iNTMP8: Double;                                ///*  interger temp             */
begin
   iNTMP1 := 0;
   iNTMP2 := 0;
   iNTMP3 := 0;
   iNTMP4 := 0;
   iNTMP5 := 0;
   iNTMP6 := 0;
   iNTMP7 := 0;
   iNTMP8 := 0;
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.ADD(' SELECT * FROM GBYRADJT_FUND ');
         Sql.ADD(' WHERE ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               {
               STOC_INST1   청약부금
               STOC_INST2   청약저축
               STOC_INST3   근로자주택마련저축
               STOC_SAVE1    장기주택마련저축
               STOC_SAVE2    주택임차차입 원리금 상환
               STOC_SAVE3    주택취득입금
               STOC_HSAV1    상환 15년
               STOC_HSAV2    상환 10년
               }
               // 2008.10월 가입자 부터 공제하며, 2008년도 연말정산시는 1년차에 해당함.
               // 1년차 납입금액
               iNTMP1 := iNTMP1 + FieldByName('FUND_INST1').AsFloat;
               // 2년차 납입금액
               iNTMP2 := iNTMP2 + FieldByName('FUND_INST2').AsFloat;
               // 3년차 납입금액
               iNTMP3 := iNTMP3 + FieldByName('FUND_INST3').AsFloat;
               Next;
            end;
         end;
      end;
      {
       공제한도: 분기당 300만원 국내 투자형 주식에 대하여....
      1. 1년차 납입금액의 20% 공제..
      2. 2년차 납입금액의 10% 공제..
      3. 3년차 납입금액의 5% 공제...  }

      ///-------------- 장기주식형 펀드 공제 계산 ----------------------//

      // 1년차...납입금액의 20% 한도..
      iNTMP1 := Trunc(iNTMP1 * 0.2);              //불입금액의 20%

      // 2년차...납입금액의 10% 한도..
      iNTMP2 := Trunc(iNTMP2 * 0.1);              //불입금액의 10%

      // 3년차...납입금액의 10% 한도..
      iNTMP3 := Trunc(iNTMP3 * 0.05);              //불입금액의 5%

      tad_FUND_AMT := iNTMP1+iNTMP2+iNTMP3 ;
//2010.02.05      tad_FUND_AMT := iNTMP1;


//      i_NTMP1 := i_NTMP1 + iNTMP2 + iNTMP3 + iNTMP4 + iNTMP5 + iNTMP6;


      ///300만 한도 체크.....
      {
      if i_NTMP1 > 3000000 then
         tad_HFUND_AMT := 3000000
      else
         tad_HFUND_AMT := i_NTMP1;

      ///-------------- 저축공제 + 원리금 상환 공제 계산 ----------------------//
      //10년 상환 조건 한도 600만원
      //if iNTMP8 > 6000000 then
      //   iNTMP8 := 6000000;

      if (iNTMP7 + iNTMP8) > 10000000 then
         tad_HFUND_AMT := tad_HFUND_AMT + 10000000
      else
         tad_HFUND_AMT := tad_HFUND_AMT + (iNTMP7 + iNTMP8);

      if tad_HFUND_AMT > 10000000 then
         tad_HFUND_AMT := 10000000;
      }

      m_Message_String.Add('장기주식형 펀드 : ' + FormatFloat('#,###', tad_FUND_AMT));

   finally
      aQuery.Destroy;
   end;
end;


{/*=================================================================
      교육비공제액 산출 함수
  ================================================================*/}

procedure Calc_Proc_get_Education;
var
   aQuery: TADOQuery;
   D1, D2, D3: Integer;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
   D1 := 0;                                       //영유아,유치원
   D2 := 0;                                       //초,중고
   D3 := 0;                                       // 대학교
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.ADD(' SELECT A.ID, FAMLY_CD,EDU_CLS  FROM GBYRADJT_EDUC A,GBYFAMLLY B ');
         Sql.ADD(' where A.ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND A.ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         Sql.ADD(' AND A.SSN = B.SSN            ');
         Sql.ADD(' AND A.ID = B.ID              ');
         Sql.ADD(' AND A.ADJMT_YR = B.YEAR              ');
         Sql.EndUpdate;
         Open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               if Fields[2].AsString = '06' then
                  INC(D1)
               else
                  if Fields[2].AsString = '02' then
                  INC(D3)
               else
                  if ((Fields[2].AsString = '03') or
                  (Fields[2].AsString = '04') or
                  (Fields[2].AsString = '05')) then
                  INC(D2);
               Next;
            end;
            Sql.Clear;
            Sql.BeginUpdate;
            Sql.ADD(' SELECT A.ID, A.SSN, FAMLY_CD,EDU_CLS VSCHD_CD,SUM(ADJ_AMT) ADJ_AMT ');
            Sql.ADD('  FROM GBYRADJT_EDUC A,GBYFAMLLY B ');
            Sql.ADD(' where A.ID = ' + QuotedStr(tad_ID) + '        ');
            Sql.ADD(' AND A.ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
            //            Sql.ADD(' AND ((FAMLY_CD = ''01'') OR (VSTUD_YN = ''Y'')) ');
            Sql.ADD(' AND A.SSN = B.SSN            ');
            Sql.ADD(' AND A.ID = B.ID              ');
            Sql.ADD(' AND A.ADJMT_YR = B.YEAR              ');
            Sql.ADD(' GROUP BY A.ID, A.SSN, FAMLY_CD,EDU_CLS       ');
            Sql.EndUpdate;
            open;
            if RecordCount > 0 then
            begin
               First;
               while not Eof do
               begin
                  if FieldByName('FAMLY_CD').AsString = '01' then //본인교육비
                  begin
                     tad_EDUCA_AMT := tad_EDUCA_AMT + FieldByName('ADJ_AMT').AsFloat; //본인,경로,장애
                  end
                  else
                  begin
////2009.12.17 2009 연말정산 근로소득공제 추가 -start
///1.교육비 2008년 200만원-> 300만원
////취학전 영유아,초중고등학생 1인당 300만원
///1_1.유아  1인당 300만원
                     if FieldByName('VSCHD_CD').AsString = '06' then //유아
                      begin
                      if FieldByName('ADJ_AMT').AsFloat > 3000000 then
                        begin
                            i_NTMP1 := i_NTMP1 + 3000000;
                        end
                        else
                        begin
                            i_NTMP1 := i_NTMP1 + FieldByName('ADJ_AMT').AsFloat;
                        end;
                      end
///1_2.초중고 1인당 300만원
                     else if (FieldByName('VSCHD_CD').AsString = '03') or
                             (FieldByName('VSCHD_CD').AsString = '04') or
                             (FieldByName('VSCHD_CD').AsString = '05') then //초중고 ...200만원 한도
                     begin
                        if FieldByName('ADJ_AMT').AsFloat > 3000000 then
                        begin
                            i_NTMP2 := i_NTMP2 + 3000000;
                        end
                        else
                        begin
                            i_NTMP2 := i_NTMP2 + FieldByName('ADJ_AMT').AsFloat;
                        end;
                     end
///1_3.대학교  1인당 900만원
                     else if (FieldByName('VSCHD_CD').AsString = '02') then
                      begin
                       if FieldByName('ADJ_AMT').AsFloat > 9000000 then
                        begin
                            i_NTMP3 := i_NTMP3 + 9000000;
                        end
                        else
                        begin
                            i_NTMP3 := i_NTMP3 + FieldByName('ADJ_AMT').AsFloat;
                        end;
                     end
///1_4.대학원
                     else if (FieldByName('VSCHD_CD').AsString = '01') then
                      begin
                        i_NTMP3 := i_NTMP3 + FieldByName('ADJ_AMT').AsFloat; //대학원
                      end

///1_5.장애특수
                     else if FieldByName('VSCHD_CD').AsString = '07' then //장애특수
                      begin
                        tad_EDUCA_AMT := tad_EDUCA_AMT + FieldByName('ADJ_AMT').AsFloat;
                      end;
                  end;
                  Next;
               end;

////2009.12.17 2009 연말정산 근로소득공제 추가 -end

{///2008년까지 사용본
                if FieldByName('VSCHD_CD').AsString = '06' then //유아
                     begin
                        i_NTMP1 := i_NTMP1 + FieldByName('ADJ_AMT').AsFloat; //일반
                     end

                     else if (FieldByName('VSCHD_CD').AsString = '03') or
                             (FieldByName('VSCHD_CD').AsString = '04') or
                             (FieldByName('VSCHD_CD').AsString = '05') then //초중고 ...200만원 한도
                     begin
                        if FieldByName('ADJ_AMT').AsFloat > 2000000 then
                        begin
                            i_NTMP2 := i_NTMP2 + 2000000;
                        end
                        else
                        begin
                            i_NTMP2 := i_NTMP2 + FieldByName('ADJ_AMT').AsFloat; //일반
                        end;
                     end


                     else if (FieldByName('VSCHD_CD').AsString = '01') or
                             (FieldByName('VSCHD_CD').AsString = '02') then
                     begin
                        i_NTMP3 := i_NTMP3 + FieldByName('ADJ_AMT').AsFloat; //대학,대학원
                     end
                     else if FieldByName('VSCHD_CD').AsString = '07' then //장애특수
                     begin
                        tad_EDUCA_AMT := tad_EDUCA_AMT + FieldByName('ADJ_AMT').AsFloat;
                     end;
                  end;
                  Next;
               end;
///2008년까지 사용본}

////2009.12.17 2009 연말정산 근로소득공제 추가 -start
///2.교육비 2008년 200만원-> 300만원
////취학전 영유아,초중고등학생 1인당 300만원 ,대학생 1인당 700만원

               if D1 > 0 then
               begin
                  if i_NTMP1 >= (D1 * 3000000) then
                     tad_EDUCA_AMT := tad_EDUCA_AMT + (D1 * 3000000) //유아
                  else
                     tad_EDUCA_AMT := tad_EDUCA_AMT + i_NTMP1;
               end;
               if D2 > 0 then
               begin
                  if i_NTMP2 >= (D2 * 3000000) then
                     tad_EDUCA_AMT := tad_EDUCA_AMT + (D2 * 3000000) //초,중,고
                  else
                     tad_EDUCA_AMT := tad_EDUCA_AMT + i_NTMP2;
               end;
               if D3 > 0 then
               begin
                  if i_NTMP3 >= (D3 * 9000000) then
                     tad_EDUCA_AMT := tad_EDUCA_AMT + (D3 * 9000000) //대학교,대학원
                  else
                     tad_EDUCA_AMT := tad_EDUCA_AMT + i_NTMP3;
               end;
            end;
         end;
      end;
////2009.12.17 2009 연말정산 근로소득공제 추가 -end

{///2008년까지 사용본
               if D1 > 0 then
               begin
                  if i_NTMP1 >= (D1 * 2000000) then
                     tad_EDUCA_AMT := tad_EDUCA_AMT + (D1 * 2000000) //유아
                  else
                     tad_EDUCA_AMT := tad_EDUCA_AMT + i_NTMP1;
               end;
               if D2 > 0 then
               begin
                  if i_NTMP2 >= (D2 * 2000000) then
                     tad_EDUCA_AMT := tad_EDUCA_AMT + (D2 * 2000000) //초,중,고
                  else
                     tad_EDUCA_AMT := tad_EDUCA_AMT + i_NTMP2;
               end;
               if D3 > 0 then
               begin
                  if i_NTMP3 >= (D3 * 7000000) then
                     tad_EDUCA_AMT := tad_EDUCA_AMT + (D3 * 7000000) //대학교,대학원
                  else
                     tad_EDUCA_AMT := tad_EDUCA_AMT + i_NTMP3;
               end;
            end;
         end;
      end;
///2008년까지 사용본}

      m_Message_String.Add('교육비 : ' + FormatFloat('#,###', tad_EDUCA_AMT));

   finally
      aQuery.Destroy;
   end;
end;

{/*=================================================================
      혼인,이사,장례
  ================================================================*/}

procedure Calc_fn_get_Marriage;
var
   aQuery: TADOQuery;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.ADD(' SELECT A.ID,SUM(ADJMT_MQTY + ADJMT_HQTY + ADJMT_DQTY) ADJMT_QTY ');
         Sql.ADD('  FROM GBYRADJT_HMOV A,GBYFAMLLY B ');
         Sql.ADD(' where A.ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND B.YEAR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         Sql.ADD(' AND A.ADJMT_YR = B.YEAR  ');
         Sql.ADD(' AND A.ID = B.ID        ');
         Sql.ADD(' AND A.SSN = B.SSN      ');
         Sql.ADD(' GROUP BY A.ID  ');
         Sql.EndUpdate;
         open;
         if RecordCount > 0 then
         begin
            i_NTMP1 := tad_WK_P_SUM;
            if i_NTMP1 < BASE_MOVE_VALUE then
            begin
               tad_MARR_AMT := (1000000 * FieldByName('ADJMT_QTY').AsInteger);
            end
            else
               tad_MARR_AMT := 0;
         end;
      end;
      m_Message_String.Add('결혼/이사/장례 : ' + FormatFloat('#,###', tad_MARR_AMT));

   finally
      aQuery.Destroy;
   end;
end;

{/*=================================================================
    지정기부금공제액 산출 함수 /// 잠시 보류
  ================================================================*/}

procedure Calc_fn_get_Gift;
var
   aQuery: TADOQuery;
   nTemp10, nTemp20, nTemp21, nTemp30, nTemp40, nTemp41, nTemp42: Double;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
   i_NTMP5 := 0;
   nTemp10 := 0;
   nTemp20 := 0;
   nTemp21 := 0;
   nTemp30 := 0;
   nTemp40 := 0;
   nTemp41 := 0;
   nTemp42 := 0;

   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
   ///1.  -start
      with aQuery do
      begin
         Sql.Clear;
         Sql.BeginUpdate;
         Sql.ADD(' SELECT ID, GIFT_CLS,SUM(ADJMT_AMT) ADJ_AMT ');
         Sql.ADD('  FROM GBYRADJT_MGIFT ');
         Sql.ADD(' where ID = ' + QuotedStr(tad_ID) + '        ');
         Sql.ADD(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '         ');
         Sql.ADD(' GROUP BY ID,GIFT_CLS       ');
         Sql.EndUpdate;
         open;
         //노동조합비가져온다..
         i_NTMP4 := Calc_Gettradeunion_return(tad_ID, Copy(tad_ADJMT_DT, 1, 4) + '0101', Copy(tad_ADJMT_DT, 1, 4) + '1231');
         i_NTMP1 := tad_WKINCM;                   // 근로소득금액
         if RecordCount > 0  then
         begin
            First;
            while not Eof do
            begin

               {
               10	법정(전액)
               20	정치자금기부
               21	문화예술진흥기금(전액)
               30	특례(50%)
               40	지정(10%)
               41	종교단체(10%)
               42	우리사주(30%)
               else if (FieldByName('GIFT_CLS').AsString = '60') then
               begin
                  i_NTMP2 := i_NTMP2 + FieldByName('ADJ_AMT').AsFloat;
                  if i_NTMP2 > 100000 then
                  begin
                     tad_GOVE_GIFT := tad_GOVE_GIFT + (100000 - i_NTMP2); //정치자금 세액
                  end;
               end

               }
                              //법정.정치자금
               if (FieldByName('GIFT_CLS').AsString = '10') then
                  nTemp10 := nTemp10 + FieldByName('ADJ_AMT').AsFloat
               else if (FieldByName('GIFT_CLS').AsString = '21') then
                  nTemp21 := nTemp21 + FieldByName('ADJ_AMT').AsFloat
               else if (FieldByName('GIFT_CLS').AsString = '20') then
               begin
                  if FieldByName('ADJ_AMT').AsFloat > 100000 then
                  begin
                     nTemp20 := nTemp20 + FieldByName('ADJ_AMT').AsFloat - 100000;
                     tad_GOVE_GIFT := Round((tad_GOVE_GIFT + 100000) * (100 / 110)); //정치자금 세액
                  end
                  else
                  begin
                     tad_GOVE_GIFT := tad_GOVE_GIFT + FieldByName('ADJ_AMT').AsFloat; //정치자금 세액
                     tad_GOVE_GIFT := Round((tad_GOVE_GIFT * (100 / 110))); //정치자금 세액
                  end;
               end
               else if (FieldByName('GIFT_CLS').AsString = '40') then
                  nTemp40 := nTemp40 + FieldByName('ADJ_AMT').AsFloat
               else if (FieldByName('GIFT_CLS').AsString = '41') then
                  nTemp41 := nTemp41 + FieldByName('ADJ_AMT').AsFloat
               else if (FieldByName('GIFT_CLS').AsString = '42') then
                  nTemp42 := nTemp42 + FieldByName('ADJ_AMT').AsFloat
               else if (FieldByName('GIFT_CLS').AsString = '30') then
                  nTemp30 := nTemp30 + FieldByName('ADJ_AMT').AsFloat;
               Next;
            end;

            {
            //------------------------------------------
            //공제 순서 와 한도
             1. 법정기부금 : 종합소득내에서 전액
             2. 특례기부금 : (종합 - 법정기부금) * 50%
             3. 우리사주기부 : ((정합 - 법정) - 특례기부) * 30%
             4. 지정기부금  :  (((정합 - 법정) - 특례기부) - 우리사주) * 10%

               10	법정(전액)
               20	정치자금기부
               21	문화예술진흥기금(전액)
               30	특례(50%)
               40	지정(10%)
               41	종교단체(10%)
               42	우리사주(30%)
            }
            //1.법정기부금 ==> 정치자금먼저
            if nTemp20 > 0 then
            begin
               if i_NTMP1 > nTemp20 then
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + nTemp20; //정치자금
                  i_NTMP1 := i_NTMP1 - nTemp20;
               end;
            end;
            //법정 한도
            if nTemp10 > 0 then
            begin
               if i_NTMP1 > nTemp10 then
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + nTemp10; //법정(전액)
                  i_NTMP1 := i_NTMP1 - nTemp10;
               end;
            end;
            //문화예술진흥 (2006년도 연말정산 기부금한도 - 소득금액의 75%, 2007년도 부터는 50%로 한도 조정)
            if nTemp21 > 0 then
            begin
               i_NTMP2 := Trunc(i_NTMP1 * 1.0);  // 근로소득의 100% 한도
               // 특례기부금 때문에 생성함. 2009.01.20 툭례기부금의 문화예술진흥기금과 그이외의 특례기부금은 동등한 레벨임.
               if i_NTMP1 > nTemp21 then
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + nTemp21; //문화예술진흥
                  i_NTMP1 := i_NTMP1 - nTemp21;
               end
               else                               // 문화예술진흥 기부금액이 근로소득의 75% 보다 크면
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2; // 근로소득 75% 한도까지만 공제...
                  i_NTMP1 := i_NTMP1 - i_NTMP2;
               end;
            end;
            //특례기부금 한도
            if nTemp30 > 0 then
            begin
               i_NTMP2 := 0;
               i_NTMP2 := Trunc(i_NTMP1 * 0.5);
               if i_NTMP2 > nTemp30 then
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + nTemp30; //특례
                  i_NTMP1 := i_NTMP1 - nTemp30;
               end
               else
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                  i_NTMP1 := i_NTMP1 - i_NTMP2;
               end;
            end;
            //우리사주
            if nTemp42 > 0 then
            begin
               i_NTMP2 := 0;
               i_NTMP2 := Trunc(i_NTMP1 * 0.3);
               if i_NTMP2 > nTemp42 then
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + nTemp42; //30%
                  i_NTMP1 := i_NTMP1 - nTemp42;
               end
               else
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                  i_NTMP1 := i_NTMP1 - i_NTMP2;
               end;
            end;
   end;
///1.  -end

//2011.01.11 지정기부금(종교단체기부금있는경우) 10%, 지정기부금(종교단체기부금없는경우) 20% 적용을 위해-start

            //10% 지정기부  + 노동조합비 합계..
////2011.05.20
//2007
  IF (copy(tad_ADJMT_DT,1,4) <= '2007') THEN
        BEGIN
            if (nTemp40 + nTemp41 + i_NTMP4) > 0 then
            begin
               i_NTMP2 := 0;
               i_NTMP2 := Trunc(i_NTMP1 * 0.10);
               if i_NTMP2 > (nTemp40 + nTemp41 + i_NTMP4) then
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + (nTemp40 + nTemp41 + i_NTMP4); //10%
                  i_NTMP1 := i_NTMP1 - (nTemp40 + nTemp41 + i_NTMP4);
               end
               else
               begin
                  tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                  i_NTMP1 := i_NTMP1 - i_NTMP2;
               end;
            end;
        END

 //2008~2009
  ELSE  IF ((copy(tad_ADJMT_DT,1,4) >= '2008') and (copy(tad_ADJMT_DT,1,4) <= '2009')) THEN
     BEGIN
       If (nTemp40 + nTemp41 + i_NTMP4) > 0 then
       Begin
          i_NTMP2 := 0;

                if (nTemp41 > 0) and (nTemp40 + i_NTMP4 = 0) then
                BEgin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.10);

                    if i_NTMP2 > nTemp41 then
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + nTemp41; //30%
                        i_NTMP1 := i_NTMP1 - nTemp41;
                    end
                    else
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2; //30%
                        i_NTMP1 := i_NTMP1 - i_NTMP2;
                    end;
                ENd
                ELse if (nTemp41 > 0) and (nTemp40 + i_NTMP4 > 0) then
                BEgin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.15);

                    if Trunc(i_NTMP1 * 0.10) > nTemp41 then
                    begin
                        if i_NTMP2 > (nTemp40 + i_NTMP4) then
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + nTemp41 + nTemp40 + i_NTMP4;
                            i_NTMP1 := i_NTMP1 - nTemp41 - nTemp40 - i_NTMP4;
                        end
                        else
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                            i_NTMP1 := i_NTMP1 - i_NTMP2;
                        end;
                    end
                    else
                    begin
                        if Trunc(i_NTMP1 * 0.05) > (nTemp40 + i_NTMP4) then
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + Trunc(i_NTMP1 * 0.10) + (nTemp40 + i_NTMP4); //30%
                            i_NTMP1 := i_NTMP1 - Trunc(i_NTMP1 * 0.10) - (nTemp40 + i_NTMP4);
                        end
                        else
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + Trunc(i_NTMP1 * 0.10) + Trunc(i_NTMP1 * 0.05); //30%
                            i_NTMP1 := i_NTMP1 - i_NTMP2 - Trunc(i_NTMP1 * 0.10) - Trunc(i_NTMP1 * 0.05);
                        end;
                    end
                ENd
                ELse if (nTemp41 = 0) and (nTemp40 + i_NTMP4 > 0) then
                BEgin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.15);

                    if i_NTMP2 > (nTemp40 + i_NTMP4) then
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + (nTemp40 + i_NTMP4); //30%
                        i_NTMP1 := i_NTMP1 - (nTemp40 + i_NTMP4);
                    end
                    else
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2; //30%
                        i_NTMP1 := i_NTMP1 - i_NTMP2;
                    end;
                ENd
                ELse
                BEgin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.15);
                    // 노동조합비도 지정기부금에 속하므로 15프로로 적용한다. (2009.01.14..김준열..)
                    if i_NTMP2 > i_NTMP4 then
                    begin
                         tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP4; //30%
                         i_NTMP1 := i_NTMP1 - i_NTMP4;
                    end
                    else
                    begin
                         tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                         i_NTMP1 := i_NTMP1 - i_NTMP2;
                    end;
                ENd  ;
       End
       Else
         Begin
            //노동조합비 합계..
            i_NTMP2 := 0;
            i_NTMP2 := Trunc(i_NTMP1 * 0.15);
            // 노동조합비도 지정기부금에 속하므로 15프로로 적용한다. (2009.01.14..김준열..)
            if i_NTMP2 > i_NTMP4 then
            begin
               tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP4; //30%
               i_NTMP1 := i_NTMP1 - i_NTMP4;
            end
            else
            begin
               tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
               i_NTMP1 := i_NTMP1 - i_NTMP2;
            end;
         End;
     END

//3.2010년
    ELSE IF (copy(tad_ADJMT_DT,1,4) >= '2010') THEN
     BEGIN
       if (nTemp40 + nTemp41 + i_NTMP4) > 0 then
         Begin
                i_NTMP2 := 0;
                 //종교기부금(nTemp41)이 있고 종교외 지정기부금(nTemp40)이 없는경우
                 //(근로소득금액X10%) + min[근로소득금액X10%), 종교외지정기부금]
                 ///  (근로소득금액X10%) + 0 ;
                if (nTemp41 > 0) and (nTemp40 + i_NTMP4 = 0) then
                begin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.10);

                    if i_NTMP2 > nTemp41 then
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + nTemp41;
                        i_NTMP1 := i_NTMP1 - nTemp41;
                    end
                    else
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                        i_NTMP1 := i_NTMP1 - i_NTMP2;
                    end;
                end
                 //종교기부금(nTemp41)이 있고 종교외 지정기부금(nTemp40)이있는경우
                 //(근로소득금액X10%) + min[근로소득금액X10%), 종교외지정기부금]
                 ///  (근로소득금액X10%)  +근로소득금액X10%) 맥시멈값을 구하니까

                else if (nTemp41 > 0) and (nTemp40 + i_NTMP4 > 0) then
                begin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.20);

                    if Trunc(i_NTMP1 * 0.10) > nTemp41 then
                    begin
                        if i_NTMP2 > (nTemp40 + i_NTMP4) then
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + nTemp41 + nTemp40 + i_NTMP4;
                            i_NTMP1 := i_NTMP1 - nTemp41 - nTemp40 - i_NTMP4;
                        end
                        else
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                            i_NTMP1 := i_NTMP1 - i_NTMP2;
                        end;
                    end
                    else
                    begin
                        if Trunc(i_NTMP1 * 0.10) > (nTemp40 + i_NTMP4) then
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + Trunc(i_NTMP1 * 0.10) + (nTemp40 + i_NTMP4);
                            i_NTMP1 := i_NTMP1 - Trunc(i_NTMP1 * 0.10) - (nTemp40 + i_NTMP4);
                        end
                        else
                        begin
                            tad_GIFT_AMT := tad_GIFT_AMT + Trunc(i_NTMP1 * 0.10) + Trunc(i_NTMP1 * 0.10);
                            i_NTMP1 := i_NTMP1 - i_NTMP2 - Trunc(i_NTMP1 * 0.10) - Trunc(i_NTMP1 * 0.10);
                        end;
                    end;
                end
                 //종교기부금(nTemp41)이 없고종교외 지정기부금(nTemp40)이있는경우
                 //(근로소득금액X20%)
                else if (nTemp41 = 0) and (nTemp40 + i_NTMP4 > 0) then
                begin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.20);

                    if i_NTMP2 > (nTemp40 + i_NTMP4) then
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + (nTemp40 + i_NTMP4);
                        i_NTMP1 := i_NTMP1 - (nTemp40 + i_NTMP4);
                    end
                    else
                    begin
                        tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                        i_NTMP1 := i_NTMP1 - i_NTMP2;
                    end;
                end
                else
                begin
                    i_NTMP2 := Trunc(i_NTMP1 * 0.20);
                    // 노동조합비도 지정기부금에 속하므로 15프로로 적용한다. (2009.01.14..김준열..)
                    if i_NTMP2 > i_NTMP4 then
                    begin
                         tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP4;
                         i_NTMP1 := i_NTMP1 - i_NTMP4;
                    end
                    else
                    begin
                         tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
                         i_NTMP1 := i_NTMP1 - i_NTMP2;
                    end;
                end;
              end;
       End

       else
         begin
            //노동조합비 합계..
            i_NTMP2 := 0;
            i_NTMP2 := Trunc(i_NTMP1 * 0.20);
            // 노동조합비도 지정기부금
            if i_NTMP2 > i_NTMP4 then
            begin
               tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP4;
               i_NTMP1 := i_NTMP1 - i_NTMP4;
            end
            else
            begin
               tad_GIFT_AMT := tad_GIFT_AMT + i_NTMP2;
               i_NTMP1 := i_NTMP1 - i_NTMP2;
            end;
         end;

     END ;

         m_Message_String.Add('기부금 : ' + FormatFloat('#,###', tad_GIFT_AMT));
   finally
      aQuery.Destroy;
   end;

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
end;


{/*-------------------------------------------------------------------*
 * 신용카드 공제관련  금액들을 TABLE(GBYCREDT) 에 저장하는 함수      *
 *-------------------------------------------------------------------*/}

procedure fn_create_gbycredt;
var
   aQuery: TADOQuery;
begin
   aQuery := TADOQuery.Create(Application);
   aQuery.Connection := GBDMS.ADOConnection1;
   aQuery.LockType := ltBatchOptimistic;

   with aQuery do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' DELETE GBYCREDT  ');
      Sql.Add(' WHERE ADJMT_DT = ' + '''' + Trim(ADJ_DT) + ''' ');
      Sql.Add('   AND ID       = ' + '''' + Trim(tad_ID) + ''' ');
      ExecSql;
      {
            Close;
            Sql.Clear;
            Sql.Add(' INSERT INTO GBYCREDT ( ');
            Sql.Add('         ADJMT_DT,   /* 정산년도                                       */   ');
            Sql.Add('         ID      ,   /* 정산자 개인번호                                */   ');
            Sql.Add('         CREDIT1 ,   /* 신용카드등 사용액                              */   ');
            Sql.Add('         CREDIT2 ,   /* 사용제외액                                     */   ');
            Sql.Add('         CREDIT3 ,   /* 신용카드등 공제대상액                          */   ');
            Sql.Add('         CREDIT4 ,   /* 연간총급여액                                ④ */   ');
            Sql.Add('         CREDIT5 ,   /* 총급여액의 10% ( ④×10％ )                 ⑤ */   ');
            Sql.Add('         CREDIT6 ,   /* 총급여액의 10% 초과사용액 ( ③－⑤ )        ⑥ */   ');
            Sql.Add('         CREDIT7 ,   /* 공제가능액 ( ⑥×10％ )                     ⑦ */   ');
            Sql.Add('         CREDIT8 ,   /* 공제한도액 ( 3백만원과 ⑤중 적은 금액 )     ⑧ */   ');
            Sql.Add('         CREDIT9 ,   /* 신용카드소득공제액 ( ⑦과 ⑧중 적은 금액 )  ⑨ */   ');
            Sql.Add('         EDIT_DT ,   /* 수정일                                         */   ');
            Sql.Add('         EDIT_ID     /* 수정자  */   ) ');
            Sql.Add('    VALUES (                           ');
            Sql.Add('         ' + '''' + Trim(ADJ_DT) + '''      ,                ');
            Sql.Add('         ' + '''' + Trim(tad_ID) + '''  ,                ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT1)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT2)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT3)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT4)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT5)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT6)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT7)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT8)) + ' ,    ');
            Sql.Add('         ' + floatToStr(ROUND(tcr_CREDIT9)) + ' ,    ');
            Sql.Add('         CONVERT(CHAR(8),GETDATE(),112), ');
            Sql.Add('         ' + '''' + Trim(ID_WK) + '''  ');
            Sql.Add('    )                   ');
            ExecSql;
           }
   end;
   aQuery.Close;
   aQuery.Free;
end;

{/*-------------------------------------------------------------------*
 * 세액 공제 금액들을 구하는 함수                                  *
 *-------------------------------------------------------------------*/}

procedure Calc_fn_get_tax_ded;
begin
   i_NTMP1 := 0;

   ///* 종합소득　과세표준　및　세율 */
   {종합소득　과세표준 := 차감소득공제 - (개인연금저축소득공제  +
                                          연금저축소득공제  +
                                          투자조합출자등소득공제 +
                                          신용카드소득공제 +
                                          우리사주조합소득공제 +
                                          외국인근로자소득공제 }
//   tad_FUND_AMT +                           //* 장기주식형펀드공제액      14   */
   tad_TS_INCOM_D := Trunc((tad_DED_WKINCM - (tad_JP_INCOM_D + tad_JS_INCOM_D + tad_HFUND_AMT_1 + tad_JT_INCOM_D + tad_JP_CARD_D +
      tad_JP_COMP_D + tad_FUND_AMT)));           // JR_INCOM_D(퇴직연금불입액 2006년도 연말정산 컬럼추가)


   if tad_TS_INCOM_D < 0 then
   begin
      tad_TS_INCOM_D := 0;

      tad_TAX_SUM := (tad_WK_INCOM +              //* 근로소득 */
         tad_JNAP_TAX +                           //* 납세조합공제 */
         tad_H_INCOM +                            //* 주택차입금 */
//         tad_STOCK_AMT +                          //* 장기증권 */
         tad_NAP_FORE +                           //* 외국납부 */
         tad_GOVE_GIFT);                          //* 기부정치 */
      // 2006년도 연말정산시 세액공제 계 부분에 기존에 -값으로 떨어졌을 시 0 처리 하였으나, 근로소득오류검증프로그램 실행결과
      // 세액공제 계는 세액공제 항목의 SUM 값을 뿌려주는것으로 해야 오류가 나지 않는다. EX) 장승희(D5015), 서정안
   end;

   if tad_TS_INCOM_D > 0 then
   begin
      ///** 산출세액　계산처리　   SECTION  **/

////2009과세표준
      tad_CALC_INCOM := fn_get_adj_taxrate(tad_TS_INCOM_D);
////2009과세표준

      m_Message_String.Add('산출세액 : ' + FormatFloat('#,###', tad_CALC_INCOM));

      {  -산출세액이 500,000원이하 : 산출세액의 55% (산출세액50만원x55% =275,000원)
         //2009.12월 까지 사용본  -start
        // -산출세액이 500,000원초과 1,250,000원이하 : 275,000원 + 50만원초과금액(75만원×30%) =500,000원(한도액)
         //2009.12월 까지 사용본  -end
          -산출세액이 500,000원초과 1,250,000원이하 : 50만원초과금액(75만원×30%) =500,000원(한도액)-아니라고함

         -산출세액이 1,250,000원초과 : 500,000원(한도초과로 50만원 공제) }
      if (tad_CALC_INCOM < 500000) then
         tad_WK_INCOM := Trunc(tad_CALC_INCOM * 0.55)
      else
      if (tad_CALC_INCOM > 500000) and (tad_CALC_INCOM < 1250000) then ///* 산출세액이 50만원보다 크면 */
        begin
         tad_WK_INCOM := Trunc((tad_CALC_INCOM - 500000) * 0.3);
        ////2009.12까지 사용본
         tad_WK_INCOM := tad_WK_INCOM + 275000;
         ///////2009.12까지 사용본
        end
      else
         if (tad_CALC_INCOM > 1250000) then
            tad_WK_INCOM := 500000;

      //50만 한도
      if (tad_WK_INCOM > 500000) then
          tad_WK_INCOM := 500000;

      { 국외에 있는 외국인(법인포함)으로부터 급여를 받는 근로자가 납세조합에 가입한 경우에는 산출세액의 10％을 공제한다(한도 없음)
         //납세조합공제
         tad_JNAP_TAX :=  tad_CALC_INCOM * 0.1; }

      { 외국에서 근무하여 외국소득세를 납부한 경우에는 납부한 외국소득세를 세액공제함
       [공제한도액= 산출세액 ×(국외원천소득 /근로소득금액)]
        i_NTMP1 :=   tad_CALC_INCOM * ( tad_NAP_FORE / tad_WKINCM ) ;
        if i_NTMP1 > tad_NAP_FORE then tad_NAP_FORE := i_NTMP1; }

      ///** 세액공제계 SECTION  **/
      tad_TAX_SUM := (tad_WK_INCOM +              //* 근로소득 */
         tad_JNAP_TAX +                           //* 납세조합공제 */
         tad_H_INCOM +                            //* 주택차입금 */
         tad_STOCK_AMT +                          //* 장기증권 */
         tad_NAP_FORE +                           //* 외국납부 */
         tad_GOVE_GIFT);                          //* 기부정치 */
      m_Message_String.Add('세액공제계 : ' + FormatFloat('#,###', tad_TAX_SUM));

      //* 감면세액계 := 소득세법  + 조세특례 제한법
      tad_REMIT_TAX := tad_INCOM_TAX + tad_J_INCOM_TAX;

      //결정세액
      tad_CTAX_SUM := tad_CALC_INCOM - tad_REMIT_TAX - tad_TAX_SUM;

      /// 결정세액
      tad_CALC_JITAX := tad_CTAX_SUM;

   end;

   //*--------------------------------*
   //     결정  농어촌　특별세
   //**--------------------------------*/
   if (tad_H_INCOM > 0) then                      ///* 주택차입금미분양    38   */
      ///* 결정농어촌특별세    47   */
      tad_CALC_JRTAX := Trunc(tad_H_INCOM * 0.2);
   m_Message_String.Add('농어촌특별세 : ' + FormatFloat('#,###', tad_CALC_JRTAX));

   i_NTMP3 := 0;
   i_NTMP4 := 0;
   ////*  투자조합출자등소득공제 */
   if (tad_JT_INCOM_D > 0) then
   begin
      //*  투자조합출자등소득공제 * 종합소득과세표준
      i_NTMP3 := fn_get_adj_taxrate(tad_JT_INCOM_D + tad_TS_INCOM_D);
      i_NTMP4 := fn_get_adj_taxrate(tad_TS_INCOM_D);
      tad_CALC_JRTAX := (tad_CALC_JRTAX + Trunc((i_NTMP3 - i_NTMP4) * 0.2));
   end;
   //*--------------------------------*
   //     결정  주민세
   //**--------------------------------*/
   if (tad_CALC_JITAX > 0) then                   ///* 소득결정세액        46   */
      ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
      tad_CALC_JSTAX := (Trunc(tad_CALC_JITAX * 0.1))
   else
   begin
      tad_CALC_JITAX := 0;                        //* 소득결정세액        46   */
      tad_CALC_JRTAX := 0;                        //* 결정농어촌특별세    47   */
      tad_CALC_JSTAX := 0;                        //* 결정주민세          48   */
   end;
   m_Message_String.Add('결정주민세 : ' + FormatFloat('#,###', tad_CALC_JSTAX));

   //*--------------------------------*
   //     차감징수　소득세
   //**--------------------------------*/
   ///* 차감징수소득세   55   */
   tad_GAP_JITAX := tad_CALC_JITAX                ///* 소득결정세액        46   */
   - (tad_NOW_JITAX +                             ///* 현근무지징수소득세  49   */
      tad_PRE_JITAX);                             ///* 전근무지징수소득세  52   */
   m_Message_String.Add('차감징수세액 소득세 : ' + FormatFloat('#,###', tad_GAP_JITAX));

   tad_GAP_JITAX := cut_10d(tad_GAP_JITAX);

   //*--------------------------------*
   //     차감징수　농어촌　특별세
   //**--------------------------------*/
   ///* 차감징수농어촌특별세56   */
   tad_GAP_JRTAX := tad_CALC_JRTAX                //* 결정농어촌특별세    47   */
   - (tad_NOW_JRTAX +                             //* 현근무지징수농어촌특별세 50 */
      tad_PRE_JRTAX);                             //* 전근무지징수농어촌특별세 53 */

   tad_GAP_JRTAX := cut_10d(tad_GAP_JRTAX);

   m_Message_String.Add('차감징수농어촌특별세 : ' + FormatFloat('#,###', tad_GAP_JSTAX));

   //*--------------------------------*
   //     차감징수　주민세
   //**--------------------------------*/
   //* 차감징수주민세      57   */
   tad_GAP_JSTAX := tad_CALC_JSTAX                //* 결정주민세          48 */
   - (tad_NOW_JSTAX +                             //* 현근무지징수주민세  51 */
      tad_PRE_JSTAX);                             //* 전근무지징수주민세  54 */

   tad_GAP_JSTAX := cut_10d(tad_GAP_JSTAX);

   m_Message_String.Add('차감징수주민세 : ' + FormatFloat('#,###', tad_GAP_JRTAX));

end;

{/*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*/}

function fn_get_adj_taxrate(amt: Double): Double;
var
   i_return: Double;
   tax_TAX_RATE, tax_YR_FMONY, tax_TAX_NUJIN: Double;
   Query3: TADOQuery;
begin
   i_return := 0;
   i_NTMP1 := 0;

   if (amt <= 0) then                             ///* 과세표준금액 == 0  */
      Result := 0;

   i_NTMP1 := amt;

   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   Query3.LockType := ltBatchOptimistic;
   //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */
   with Query3 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT   YR_FMONY    tax_YR_FMONY,   '); //* 연간보수총액                */
      Sql.Add('           YR_TMONY    tax_YR_TMONY,   '); //* 연간보수총액(TO)            */
      Sql.Add('           TAX_RATE    tax_TAX_RATE ,  '); //* 급여세율                    */
      Sql.Add('           TAX_NUJIN   tax_TAX_NUJIN   '); //* 누진세액                    */
      IF    copy(tad_ADJMT_DT,1,4) <= '2007' then
      Sql.Add('  FROM   GBYTAXRAT                 ')
      ELSE IF copy(tad_ADJMT_DT,1,4) = '2008' then
      Sql.Add('  FROM   GBYTAXRAT_08                  ')
      ELSE IF copy(tad_ADJMT_DT,1,4)  = '2009' then
      Sql.Add('  FROM   GBYTAXRAT_09                  ')
      ELSE  IF (copy(tad_ADJMT_DT,1,4)  >= '2010') and (copy(tad_ADJMT_DT,1,4)  <= '2011') then
      Sql.Add('  FROM   GBTAXRAT_2010                  ')
      ELSE
      Sql.Add('  FROM   GBTAXRAT_2012                  ');
      //2008.12.16 : 2008년도 변경된 과세구간 적용. (GBYTAXRAT -> GBYTAXRAT_08)
      //2009.03.13 : 2009년도 변경된 과세구간 적용. (GBYTAXRAT_08 -> GBYTAXRAT_09)
      //2010.03.10  :2010년도 변경된 과세구간 적용 ( GBYTAXRAT_09 ->  GBTAXRAT_2010)
      //2012.12.24 :2012년도 변경된 과세구간 적용  ( GBYTAXRAT_2010 ->  GBTAXRAT_2012)
      Sql.Add('  WHERE   YR_FMONY <= ' + FloattoStr(i_NTMP1) + '  ');
      Sql.Add('    AND   YR_TMONY >= ' + FloattoStr(i_NTMP1) + '  ');
      Open;
      if RecordCount > 0 then
      begin
         tax_TAX_RATE := FieldByName('tax_TAX_RATE').AsInteger;
         tax_TAX_NUJIN := FieldByName('tax_TAX_NUJIN').AsInteger;
      end;
   end;

   if tax_TAX_RATE <> 0 then
      i_return := Trunc(i_NTMP1 * (tax_TAX_RATE / 100));
   //i_return  := cut_10(Trunc(i_NTMP1 * (tax_TAX_RATE / 100) ));
   if tax_TAX_NUJIN <> 0 then
      i_return := i_return - tax_TAX_NUJIN;
   Query3.Close;
   Query3.Free;
   Result := i_return;
end;

{/*----------------------------------------------------------------------------*
 *           연말정산 계산 실적 저장                                          *
 *----------------------------------------------------------------------------*/}

function fn_update_adj: Integer;
var
   g_error: Integer;
begin
   g_error := update_tax_gbyradjt;                ///*     연말정산 table              */
   Result := g_error;
end;

{/*----------------------------------------------------------------------------*
 *     세금계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*/}

function update_tax_gbyradjt: Integer;
var
   Query3: TADOQuery;
   iResult: integer;
begin
   iResult := 1;
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   try
      with Query3 do
      begin
         Close;
         Sql.Clear;
         Sql.BeginUpdate;

          Sql.Add('IF NOT EXISTS  (                                                                      ');
          sql.Add('   SELECT  *                                                                          ');
          sql.Add('   FROM  GBYPRO                                                                       ');
          Sql.Add('    WHERE ID          = ' + '''' + Trim(tad_ID) + '''                                 ');
          Sql.Add('     AND ADJMT_DT     = ' + '''' + Trim(ADJ_DT) + '''   )                             ');
          sql.Add('Begin                                                                                 ');
          sql.Add('INSERT INTO GBYPRO  (  ID                ,                                            ');
          sql.Add('                       ADJMT_DT          ,                                            ');
          sql.Add('                       JOBTYPE_CD        ,                                            ');
          sql.Add('                       NM                ,                                            ');
          sql.Add('                       SSN               ,                                            ');
          sql.Add('                       JOBTYPE1_CD       ,                                            ');
          sql.Add('                       POSRK_CD          ,                                            ');
          sql.Add('                       PYSTEP            ,                                            ');
          sql.Add('                       COST_UNT_CD       ,                                            ');
//          sql.Add('                       SPSE              ,      /*배우자*/                            ');
//          sql.Add('                       DTAX_SPRT         ,      /*부양가족*/                          ');
          sql.Add('                       PREJ_DT           ,      /*이전년도*/                          ');
          sql.Add('                       PRET_NOW_P_SUM    ,      /*이전년도(2월~12월) 급여*/           ');
          sql.Add('                       PRET_NOW_JITAX    ,      /*이전년도(2월~12월) 소득세*/         ');
          sql.Add('                       PRET_NOW_JSTAX    ,      /*이전년도(2월~12월)  주민세*/        ');
          sql.Add('                       PREJ_NOW_P_SUM    ,      /*이전년도1월총급여*/                 ');
          sql.Add('                       PREJ_NOW_P_SUM1   ,      /*이전년도1월 6항목제외급여*/         ');
          sql.Add('                       PREJ_NOW_P_SUM6   ,      /*이전년도1월 6항목 급여*/            ');
          sql.Add('                       PRE_NOW_JITAX     ,      /*이전년도 총 소득세*/                ');
          sql.Add('                       PRE_NOW_JSTAX     ,      /*이전년도 총 주민세*/                ');
          sql.Add('                       PREJ_NOW_JITAX    ,      /*이전년도 1월 소득세*/               ');
          sql.Add('                       PREJ_NOW_JSTAX    ,      /*이전년도 1월 주민세*/               ');
          sql.Add('                       PREJ_NOW_JITAX1   ,      /*이전년도1월 6항목제외소득세*/       ');
          sql.Add('                       PREJ_NOW_JSTAX1   ,      /*이전년도1월 6항목제외소득세*/       ');
          sql.Add('                       PREJ_NOW_JITAX6   ,      /*이전년도1월 6항목 소득세*/          ');
          sql.Add('                       PREJ_NOW_JSTAX6   ,      /*이전년도1월 6항목  주민세*/         ');
          sql.Add('                       PASTJ_DT          ,      /*다음년도*/                          ');
          sql.Add('                       PASTJ_NOW_P_SUM   ,      /*다음년도1월총급여*/                 ');
          sql.Add('                       PASTJ_NOW_P_SUM1  ,      /*다음년도1월 6항목제외급여*/         ');
          sql.Add('                       PASTJ_NOW_P_SUM6  ,      /*다음년도1월 6항목 급여*/            ');
          sql.Add('                       PASTJ_NOW_JITAX   ,      /*다음년도 1월 소득세*/               ');
          sql.Add('                       PASTJ_NOW_JSTAX   ,      /*다음년도 1월 주민세*/               ');
          sql.Add('                       PASTJ_NOW_JITAX1  ,      /*다음년도1월 6항목제외소득세*/       ');
          sql.Add('                       PASTJ_NOW_JSTAX1  ,      /*다음년도1월 6항목제외소득세*/       ');
          sql.Add('                       PASTJ_NOW_JITAX6  ,      /*다음년도1월 6항목 소득세*/          ');
          sql.Add('                       PASTJ_NOW_JSTAX6  ,      /*다음년도1월 6항목  주민세*/         ');
          sql.Add('                       T_P_SUM           ,      /*급여계 (해당년 연말정산 급여계 금액 )*/  ');
          sql.Add('                       T_JITAX           ,      /*기납부 소득세 (해당년 연말정산 기납부 소득세 계 금액 )*/     ');
          sql.Add('                       T_JSTAX           )      /*기납부 주민세 (해당년 연말정산 기납부 주민세 계 금액 )*/    ');
          sql.Add('    VALUES (   ' +  QuotedStr(tad_ID                  ) + '  ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_ADJMT_DT            ) + '   ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_JOBTYPE_CD          ) + '   ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_NM                  ) + '   ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_SSN                 ) + '   ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_JOBTYPE1_CD         ) + '   ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_POSRK_CD            ) + '   ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_PYSTEP              ) + '   ,                                            ');
          sql.Add('               ' +  QuotedStr(tad_COST_UNT_CD         ) + '   ,                                            ');
//          sql.Add('               ' +  QuotedStr(PRO_SPSE                ) + '   ,      /*배우자*/                            ');
//          sql.Add('               ' +  StrToInt ( PRO_DTAX_SPRT           ) + '   ,      /*부양가족*/                          ');
          sql.Add('               ' +  QuotedStr( PRO_PREJ_DT            ) + '   ,      /*이전년도*/                          ');
          sql.Add('               ' + FloatToStr( PRET_NOW_P_SUM         ) + '   ,      /*이전년도(2월~12월) 급여*/           ');
          sql.Add('               ' + FloatToStr( PRET_NOW_JITAX         ) + '   ,      /*이전년도(2월~12월) 소득세*/         ');
          sql.Add('               ' + FloatToStr( PRET_NOW_JSTAX         ) + '   ,      /*이전년도(2월~12월)  주민세*/        ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_P_SUM     ) + '   ,      /*이전년도1월총급여*/                 ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_P_SUM1    ) + '   ,      /*이전년도1월 6항목제외급여*/         ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_P_SUM6    ) + '   ,      /*이전년도1월 6항목 급여*/            ');
          sql.Add('               ' + FloatToStr( PRO_PRE_NOW_JITAX      ) + '   ,      /*이전년도 총 소득세*/                ');
          sql.Add('               ' + FloatToStr( PRO_PRE_NOW_JSTAX      ) + '   ,      /*이전년도 총 주민세*/                ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_JITAX     ) + '   ,      /*이전년도 1월 소득세*/               ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_JSTAX     ) + '   ,      /*이전년도 1월 주민세*/               ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_JITAX1    ) + '   ,      /*이전년도1월 6항목제외소득세*/       ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_JSTAX1    ) + '   ,      /*이전년도1월 6항목제외소득세*/       ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_JITAX6    ) + '   ,      /*이전년도1월 6항목 소득세*/          ');
          sql.Add('               ' + FloatToStr( PRO_PREJ_NOW_JSTAX6    ) + '   ,      /*이전년도1월 6항목  주민세*/         ');
          sql.Add('               ' +  QuotedStr( PRO_PASTJ_DT           ) + '   ,      /*다음년도*/                          ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_P_SUM    ) + '   ,      /*다음년도1월총급여*/                 ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_P_SUM1   ) + '   ,      /*다음년도1월 6항목제외급여*/         ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_P_SUM6   ) + '   ,      /*다음년도1월 6항목 급여*/            ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_JITAX    ) + '   ,      /*다음년도 1월 소득세*/               ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_JSTAX    ) + '   ,      /*다음년도 1월 주민세*/               ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_JITAX1   ) + '   ,      /*다음년도1월 6항목제외소득세*/       ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_JSTAX1   ) + '   ,      /*다음년도1월 6항목제외소득세*/       ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_JITAX6   ) + '   ,      /*다음년도1월 6항목 소득세*/          ');
          sql.Add('               ' + FloatToStr( PRO_PASTJ_NOW_JSTAX6   ) + '   ,      /*다음년도1월 6항목  주민세*/         ');
          sql.Add('               ' + FloatToStr( T_P_SUM    ) + '   ,    /*급여계 (해당년 연말정산 급여계 금액 )*/           ');
          sql.Add('               ' + FloatToStr( T_JITAX    ) + '   ,    /*기납부 소득세 (해당년 연말정산 기납부 소득세 계 금액 )*/  ');
          sql.Add('               ' + FloatToStr( T_JSTAX    ) + '    )   /*기납부 주민세 (해당년 연말정산 기납부 주민세 계 금액 )*/  ');
          sql.Add('    RETURN                                                                                                 ');
          sql.Add(' End                                                                                                       ');
          sql.Add(' ELSE BEGIN                                                                                                ');
          sql.Add('  UPDATE  GBYPRO                                                                                           ');
          sql.Add('   SET                 JOBTYPE_CD     =   ' +   QuotedStr(tad_JOBTYPE_CD          ) + '   ,                                           ');
          sql.Add('                       NM             =   ' +   QuotedStr(tad_NM                  ) + '   ,                                           ');
          sql.Add('                       SSN            =   ' +   QuotedStr(tad_SSN                 ) + '   ,                                           ');
          sql.Add('                       JOBTYPE1_CD    =   ' +   QuotedStr(tad_JOBTYPE1_CD         ) + '   ,                                           ');
          sql.Add('                       POSRK_CD       =   ' +   QuotedStr(tad_POSRK_CD            ) + '   ,                                           ');
          sql.Add('                       PYSTEP         =   ' +   QuotedStr(tad_PYSTEP              ) + '   ,                                           ');
          sql.Add('                       COST_UNT_CD    =   ' +   QuotedStr(tad_COST_UNT_CD         ) + '   ,                                           ');
//          sql.Add('                       SPSE           =   ' +   QuotedStr(PRO_SPSE            ) +  '  ,     /*배우자*/                            ');
//          sql.Add('                       DTAX_SPRT      =   ' +   StrToInt( PRO_DTAX_SPRT       ) +  '  ,     /*부양가족*/                          ');
          sql.Add('                       PREJ_DT        =   ' + QuotedStr( PRO_PREJ_DT          ) +  '  ,     /*이전년도*/                          ');
          sql.Add('                       PRET_NOW_P_SUM =   ' + FloatToStr( PRET_NOW_P_SUM     ) + '   ,      /*이전년도(2월~12월) 급여*/           ');
          sql.Add('                       PRET_NOW_JITAX =   ' + FloatToStr( PRET_NOW_JITAX     ) + '   ,      /*이전년도(2월~12월) 소득세*/         ');
          sql.Add('                       PRET_NOW_JSTAX =   ' + FloatToStr( PRET_NOW_JSTAX     ) + '   ,      /*이전년도(2월~12월)  주민세*/        ');
          sql.Add('                       PREJ_NOW_P_SUM =   ' + FloatToStr( PRO_PREJ_NOW_P_SUM  ) +  '  ,     /*이전년도1월총급여*/                 ');
          sql.Add('                       PREJ_NOW_P_SUM1=   ' + FloatToStr( PRO_PREJ_NOW_P_SUM1 ) +  '  ,     /*이전년도1월 6항목제외급여*/         ');
          sql.Add('                       PREJ_NOW_P_SUM6=   ' + FloatToStr( PRO_PREJ_NOW_P_SUM6 ) +  '  ,     /*이전년도1월 6항목 급여*/            ');
          sql.Add('                       PRE_NOW_JITAX  =   ' + FloatToStr( PRO_PRE_NOW_JITAX   ) +  '  ,     /*이전년도 총 소득세*/                ');
          sql.Add('                       PRE_NOW_JSTAX  =   ' + FloatToStr( PRO_PRE_NOW_JSTAX   ) +  '  ,     /*이전년도 총 주민세*/                ');
          sql.Add('                       PREJ_NOW_JITAX =   ' + FloatToStr( PRO_PREJ_NOW_JITAX  ) +  '  ,     /*이전년도 1월 소득세*/               ');
          sql.Add('                       PREJ_NOW_JSTAX =   ' + FloatToStr( PRO_PREJ_NOW_JSTAX  ) +  '  ,     /*이전년도 1월 주민세*/               ');
          sql.Add('                       PREJ_NOW_JITAX1=   ' + FloatToStr( PRO_PREJ_NOW_JITAX1 ) +  '  ,     /*이전년도1월 6항목제외소득세*/       ');
          sql.Add('                       PREJ_NOW_JSTAX1=   ' + FloatToStr( PRO_PREJ_NOW_JSTAX1 ) +  '  ,     /*이전년도1월 6항목제외소득세*/       ');
          sql.Add('                       PREJ_NOW_JITAX6=   ' + FloatToStr( PRO_PREJ_NOW_JITAX6 ) +  '  ,     /*이전년도1월 6항목 소득세*/          ');
          sql.Add('                       PREJ_NOW_JSTAX6=   ' + FloatToStr( PRO_PREJ_NOW_JSTAX6 ) +  '  ,     /*이전년도1월 6항목  주민세*/         ');
          sql.Add('                       PASTJ_DT       =   ' + QuotedStr( PRO_PASTJ_DT         ) +  '  ,     /*다음년도*/                          ');
          sql.Add('                       PASTJ_NOW_P_SUM=   ' + FloatToStr( PRO_PASTJ_NOW_P_SUM ) +  '  ,     /*다음년도1월총급여*/                 ');
          sql.Add('                       PASTJ_NOW_P_SUM1=  ' + FloatToStr( PRO_PASTJ_NOW_P_SUM1) +  '  ,     /*다음년도1월 6항목제외급여*/         ');
          sql.Add('                       PASTJ_NOW_P_SUM6=  ' + FloatToStr( PRO_PASTJ_NOW_P_SUM6) +  '  ,     /*다음년도1월 6항목 급여*/            ');
          sql.Add('                       PASTJ_NOW_JITAX =  ' + FloatToStr( PRO_PASTJ_NOW_JITAX ) +  '  ,     /*다음년도 1월 소득세*/               ');
          sql.Add('                       PASTJ_NOW_JSTAX =  ' + FloatToStr( PRO_PASTJ_NOW_JSTAX ) +  '  ,     /*다음년도 1월 주민세*/               ');
          sql.Add('                       PASTJ_NOW_JITAX1=  ' + FloatToStr( PRO_PASTJ_NOW_JITAX1) +  '  ,     /*다음년도1월 6항목제외소득세*/       ');
          sql.Add('                       PASTJ_NOW_JSTAX1=  ' + FloatToStr( PRO_PASTJ_NOW_JSTAX1) +  '  ,     /*다음년도1월 6항목제외소득세*/       ');
          sql.Add('                       PASTJ_NOW_JITAX6=  ' + FloatToStr( PRO_PASTJ_NOW_JITAX6) +  '  ,     /*다음년도1월 6항목 소득세*/          ');
          sql.Add('                       PASTJ_NOW_JSTAX6=  ' + FloatToStr( PRO_PASTJ_NOW_JSTAX6) +  '  ,      /*다음년도1월 6항목  주민세*/        ');
          sql.Add('                       T_P_SUM         =  ' + FloatToStr( T_P_SUM ) +  '  ,    /*급여계 (해당년 연말정산 급여계 금액 )*/           ');
          sql.Add('                       T_JITAX         =  ' + FloatToStr( T_JITAX ) +  '  ,    /*기납부 소득세 (해당년 연말정산 기납부 소득세 계 금액 )*/  ');
          sql.Add('                       T_JSTAX         =  ' + FloatToStr( T_JSTAX ) +  '       /*기납부 주민세 (해당년 연말정산 기납부 주민세 계 금액 )*/  ');
          Sql.Add('    WHERE ID          = ' + '''' + Trim(tad_ID) + '''                                                                                ');
          Sql.Add('     AND ADJMT_DT     = ' + '''' + Trim(ADJ_DT) + '''                                                                                ');
          sql.Add('  RETURN                                                                                                                             ');
          sql.Add('End                                                                                                                                  ');
         Sql.EndUpdate;
         ExecSql;
         Close;
         Free;
      end;
   except
      on E: Exception do
      begin
         Query3.Close;
         Query3.Free;
         iResult := -1;
      end;
   end;
   Result := iResult;
end;

///*----------------------------------------------------------------------------*
// *    연말정산에 사용되는 변수를 모두지운다                                   *
// *----------------------------------------------------------------------------*/

procedure clear_adj_all_variables;
begin
   g_error := 0;                                  //*  sql error              */

   c_CTMP1 := '';                                 //* 문자변수1         */
   c_CTMP2 := '';                                 //* 문자변수2         */

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   tad_ID := '';                                  //* 개인번호  */
   tad_ADJMT_DT := '';                            //* 정산일자 */
   tad_JOBTYPE_CD := '';                          //* 직종코드 */
   tad_NM := '';                                  //* 성명 */
   tad_SSN := '';                                 //* 주민등록번호 */
   tad_JOBTYPE1_CD := '';                         //* 직종 분류 */
   tad_POSRK_CD := '';                            //* 직급 코드 */
   tad_PYSTEP := '';                              //* 호봉 */
   tad_COST_UNT_CD := '';                         //* 근무부서 */
   tad_ADDR_ZIP := '';                            //* 우편번호 */
   tad_ADDR := '';                                //* 주소 */
   tad_IN_HOSPI_DT := '';                         //* 입사일자 */
   tad_GUI_FDT := '';                             //* 귀속년도 시작일자 */
   tad_GUI_TDT := '';                             //* 쉬속년도 종료일자 */
   tad_GDI_FDT := '';                             //* 감면기간 시작일자 */
   tad_GDI_TDT := '';                             //* 감면기간 종료일자 */
   tad_NOW_P_SUM := 0;                            //* 현근무지 급여 총액 */
   tad_NOW_B_SUM := 0;                            //* 현근무지 상여 총액 */
   tad_NOW_PB_SUM := 0;                           //* 현근무지 인정상여 총액 */
   tad_PRE_COMPNM1 := '';                         //* 종전근무지명 */
   tad_PRE_COMPNO1 := '';                         //* 종전근무지등록번호*/
   tad_PRE_P_SUM1 := 0;                           //* 종전근무지 급여 총액 */
   tad_PRE_B_SUM1 := 0;                           //* 종전근무지 상여 총액 */
   tad_PRE_PB_SUM1 := 0;                          //* 종전근무지 인정상여 총액 */
   tad_PRE_COMPNM2 := '';                         //* 종전근무지명 */
   tad_PRE_COMPNO2 := '';                         //* 종전근무지등록번호*/
   tad_PRE_P_SUM2 := 0;                           //* 종전근무지 급여 총액 */
   tad_PRE_B_SUM2 := 0;                           //* 종전근무지 상여 총액 */
   tad_PRE_PB_SUM2 := 0;                          //* 종전근무지 인정상여 총액 */
   tad_NAP_P_SUM2 := 0;                           //* 납세조합 급여 총액 */
   tad_NAP_B_SUM2 := 0;                           //* 납세조합 상여 총액 */
   tad_NAP_PB_SUM2 := 0;                          //* 납세조합 인정상여 총액 */
   tad_OUT_P_SUM := 0;                            //* 국외근로 */
   tad_NGT_P_SUM := 0;                            //* 야간근로수당 */
   tad_OTHER_TAX := 0;                            //* 기타비과세 */
   tad_NURTURE_TAX := 0;                          //* 출산,보육수당 */
   tad_WK_P_SUM := 0;                             //* 총급여 */
   tad_WKINCM_D := 0;                             //* 근로소득공제 */
   tad_WKINCM := 0;                               //* 근로소득금액 */
   tad_G_PERSON := 0;                             //* 본인공제 */
   tad_G_MATE := 0;                               //* 배우자공제 */
   tad_G_SPSE_AMT := 0;                           //* 부양가족공제액 */
   tad_A_OLD_SAMT := 0;                           //* 경로우대금액 */
   tad_A_SPRT_AMT := 0;                           //* 장애금액 */
   tad_A_HUSEH := 0;                              //* 부녀자 */
   tad_A_CHILD_AMT := 0;                          //* 자녀양육 */
   tad_A_CHILDBIRTH_AMT := 0;                     //* 출산/입양 추가공제...: 2009.01.12 */   
   tad_PRIME_AMT := 0;                            //*  소수공제자추가 */
   tad_PENSI_AMT := 0;                            //*  연금보험료공제 */
   tad_INSURE_AMT := 0;                           //*  보험료공제 */
   tad_INSURE_AMT1 := 0;                          //* 일반 보험료공제 */
   tad_INSURE_AMT2 := 0;                          //장애인보험료공제
   tad_EMP_AMT := 0; // 고용보험료
   tad_CAREINS_AMT := 0; // 건강보험료
   // 2007-05-17 신정선 : 건강보험료와 고용보험료의 분리 출력 요청으로 인한 변수 추가.

   tad_MEDI_AMT := 0;                             //*  의료공제 */
   tad_EDUCA_AMT := 0;                            //*  교육공제 */
   tad_HFUND_AMT := 0;                            //*  주택자금공제 */
   tad_HFUND_AMT_1 := 0;                            //*  주택자금공제 */
   tad_HFUND_AMT_2 := 0;                            //*  주택자금공제 */
   tad_HFUND_AMT_3 := 0;                            //*  주택자금공제 */
   tad_FUND_AMT := 0;                             //*  장기주식형펀드공제 */   
   tad_GIFT_AMT := 0;                             //*  기부금공제 */
   tad_MARR_AMT := 0;                             //*  결혼,이사,공제 */
   tad_A_NFT_AMT1 := 0;                           //*  공제 */
   tad_A_NFT_AMT2 := 0;                           //*  공제 */
   tad_A_NFT_AMT3 := 0;                           //*  공제 */
   tad_STAND_TAX := 0;                            //*  표준공제 */
   tad_DED_WKINCM := 0;                           //*  차감소득공제 */
   tad_JP_INCOM_D := 0;                           //*  개인연금저축소득공제 */
   tad_JS_INCOM_D := 0;                           //*  연금저축소득공제 */
   tad_JT_INCOM_D := 0;                           //*  투자조합출자등소득공제 */
   tad_JR_INCOM_D := 0;                           //*  퇴직연금불입액(2006년도 적용) */
   tad_JP_CARD_D := 0;                            //*  신용카드소득공제 */
   tad_JP_COMP_D := 0;                            //*  우리사주조합소득공제 */
   tad_JP_FORE_D := 0;                            //*  외국인근로자소득공제 */
   tad_TS_INCOM_D := 0;                           //*  종합소득과세표준 */
   tad_CALC_INCOM := 0;                           //* 산출세액 */
   tad_INCOM_TAX := 0;                            //* 소득세법 */
   tad_J_INCOM_TAX := 0;                          //* 조세특례 제한법 */
   tad_INCOM_TAX1 := 0;                           //*  */
   tad_INCOM_TAX2 := 0;                           //*  */
   tad_REMIT_TAX := 0;                            //* 감면세액  */
   tad_WK_INCOM := 0;                             //* 근로소득 */
   tad_JNAP_TAX := 0;                             //* 납세조합공제 */
   tad_H_INCOM := 0;                              //* 주택차입금 */
   tad_STOCK_AMT := 0;                            //* 장기증권 */
   tad_NAP_FORE := 0;                             //* 외국납부 */
   tad_GOVE_GIFT := 0;                            //* 기부정치 */
   tad_TAX_SUM := 0;                              //* 세액공제계 */
   tad_CTAX_SUM := 0;                             //* 세액공제계 */
   tad_TAX_D1 := 0;
   tad_TAX_D2 := 0;
   tad_TAX_D3 := 0;
   tad_TAX_D4 := 0;
   tad_CALC_JITAX := 0;
   tad_CALC_JSTAX := 0;
   tad_CALC_JRTAX := 0;
   tad_NOW_JITAX := 0;
   tad_NOW_JSTAX := 0;
   tad_NOW_JRTAX := 0;
   tad_PRE_JITAX := 0;
   tad_PRE_JSTAX := 0;
   tad_PRE_JRTAX := 0;
   tad_GAP_JITAX := 0;
   tad_GAP_JSTAX := 0;
   tad_GAP_JRTAX := 0;

/////////// 2007-06-29 (+)
   tad_HOUSE_CHK     := 0;  //세대주
   tad_WOMAN_CHK     := 0;  //부녀자공제
   tad_MATE_CHK      := 0;   //배우자공제
   tad_OTHER_CHK     := 0;  //다른소득자
   tad_TOGETHER      := 0;   //맞벌이
   tad_MATE_VAL      := 0;   //배우자공제인원수
   tad_SPSE_VAL      := 0;   //부양가족수
   tad_OLD60_VAL     := 0;  //경로(60)
   tad_OLD70_VAL     := 0;  //경로(70)
   tad_SPRT_VAL      := 0;   //장애
   tad_CHILD_VAL     := 0;  //자녀양육 인원수
   tad_CHILD_VAL_ADD := 0;  //다자녀추가공제 인원수
   tad_GDI_TDT       := ''; //* 감면기간 종료일자 */
/////////////////////////////
//2011.01.13-국민연금,월세액,창약저축,  주택청약저축 ,장기주택마련  ,근로자주택마련 -start
   tad_NPEN_MONY    := 0;    //   국민연금
   tad_MONTH_MONY   := 0;    //   월세액
   tad_HFUND_AMT_4  := 0;    //   주택임차차입금원리금상환액
   tad_HOUSE_AMT_1  := 0;    //   청약저축
   tad_HOUSE_AMT_2  := 0;    //   주택청약저축
   tad_HOUSE_AMT_3  := 0;    //   장기주택마련
   tad_HOUSE_AMT_4  := 0;    //   근로자주택마련
//2011.01.13-국민연금,월세액,창약저축,  주택청약저축 ,장기주택마련  ,근로자주택마련 -end
//2011.12.30 2011년 연말정산 항목추가 -start
   tad_HFUND_AMT_5:= 0;      //   주택임차차입금원리금상환액(거주자 )
   tad_HFUND_AMT_6:= 0;      //   장기 주택마련 저당차입금 15년미만
   tad_HFUND_AMT_7:= 0;      //   장기 주택마련 저당차입금 15년이상
   tad_HFUND_AMT_8:= 0;      //   장기 주택마련 저당차입금 30년이상
//2011.12.30 2011년 연말정산 항목추가 -end
//2012.11.13-start
   tad_HOUSE_AMT_11 := 0;  //(2012년이후차입분)고정금리비거치상환대출
   tad_HOUSE_AMT_22 := 0; //(2012년이후차입분)기타대출
//2012.11.13-end


//2011.05.13 교수직 1월 세금분리건 때문에 추가.-start

     PRO_SPSE              := '';
     PRO_DTAX_SPRT         := 0;
     PRO_PREJ_DT           := '';
     PRET_NOW_P_SUM        := 0;
     PRET_NOW_JITAX        := 0;
     PRET_NOW_JSTAX         := 0;
     PRO_PREJ_NOW_P_SUM     := 0;
     PRO_PREJ_NOW_P_SUM1    := 0;
     PRO_PREJ_NOW_P_SUM6    := 0;
     PRO_PRE_NOW_JITAX      := 0;
     PRO_PRE_NOW_JSTAX      := 0;
     PRO_PREJ_NOW_JITAX     := 0;
     PRO_PREJ_NOW_JSTAX     := 0;
     PRO_PREJ_NOW_JITAX1    := 0;
     PRO_PREJ_NOW_JSTAX1    := 0;
     PRO_PREJ_NOW_JITAX6    := 0;
     PRO_PREJ_NOW_JSTAX6    := 0;
     PRO_PASTJ_DT           := '';
     PRO_PASTJ_NOW_P_SUM    := 0;
     PRO_PASTJ_NOW_P_SUM1   := 0;
     PRO_PASTJ_NOW_P_SUM6   := 0;
     PRO_PAST_NOW_JITAX     := 0;
     PRO_PAST_NOW_JSTAX     := 0;
     PRO_PASTJ_NOW_JITAX    := 0;
     PRO_PASTJ_NOW_JSTAX    := 0;
     PRO_PASTJ_NOW_JITAX1   := 0;
     PRO_PASTJ_NOW_JSTAX1   := 0;
     PRO_PASTJ_NOW_JITAX6   := 0;
     PRO_PASTJ_NOW_JSTAX6   := 0;
     T_P_SUM                := 0;
     T_JITAX                := 0;
     T_JSTAX                := 0;
     PRO_OTHER_TAX1         := 0;
     PRO_OTHER_TAX2         := 0;

//2011.05.13 교수직 1월 세금분리건 때문에 추가.-end

end;

procedure NextYear_1_Month_Calc_Pay(ID: string);
var
   Next_Month: string;
   Query3: TADOQuery;
begin
   Next_Month := Get_Pay_Next_Month(ADJ_DT);
   Next_Month := Copy(Next_Month, 1, 6);
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   try
      with Query3 do
      begin
         Sql.Clear;
         Sql.Add('SELECT SUM(PY_T_SUM) PY_T_SUM,                   ');
         Sql.Add('       SUM(PYMT_BON + ATT_ALW + FAMLY_ALW + MEAL_SPRT_M + '); //OTH_DR +  ');
         Sql.Add('           TRAF_SPRT_M + RSRCH_ALW + DUTY_ALW) FROM GBMOSALT ');
         Sql.Add('WHERE PY_DT LIKE ' + '''' + Trim(Next_Month) + '%'' ');
         Sql.Add('  AND ID    =    ' + '''' + Trim(ID) + ''' ');
         Open;
         if Query3.Fields[0].AsInteger > 0 then
            tad_NOW_P_SUM := tad_NOW_P_SUM + (Query3.Fields[0].AsInteger - Query3.Fields[1].AsInteger);
      end;
   except
      on E: Exception do
      begin
         Query3.Close;
         Query3.Free;
         Exit;
      end;
   end;
   Query3.Close;
   Query3.Free;
end;

procedure NextYear_1_Month_Calc_Tax(ID: string);
var
   Next_Month: string;
   Query3: TADOQuery;
begin
   Next_Month := Get_Pay_Next_Month(ADJ_DT);
   Next_Month := Copy(Next_Month, 1, 6);
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   try
      with Query3 do
      begin
         Sql.Clear;
         Sql.Add('SELECT SUM(PY_GATAX_C + BNS_GATAX_C)  GATAX_C,SUM(PY_RES_TAX + BNS_RES_TAX) REX_TAX FROM GBMOSALT ');
         Sql.Add('WHERE PY_DT LIKE ' + '''' + Trim(Next_Month) + '%'' ');
         Sql.Add('  AND ID    =    ' + '''' + Trim(ID) + ''' ');
         Open;
         if Query3.Fields[0].AsInteger > 0 then
            tad_NOW_JITAX := tad_NOW_JITAX + Query3.Fields[0].AsInteger;
         if Query3.Fields[1].AsInteger > 0 then
            tad_NOW_JRTAX := tad_NOW_JRTAX + Query3.Fields[1].AsInteger;
      end;
   except
      on E: Exception do
      begin
         Query3.Close;
         Query3.Free;
         Exit;
      end;
   end;
   Query3.Close;
   Query3.Free;
end;

function NextYear_Month_Calc_Other_Pay(ID: string): Double;
var
   Next_Month: string;
   IResult: Double;
   Query3: TADOQuery;
begin
   IResult := 0;
   Next_Month := Get_Pay_Next_Month(ADJ_DT);
   Next_Month := Copy(Next_Month, 1, 6);
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   try
      with Query3 do
      begin
         Sql.Clear;
         Sql.Add('SELECT SUM(EM_DANG_ALW)  GATAX_C,SUM(IM_DANG_ALW) REX_TAX  FROM GBMOSALT ');
         Sql.Add('WHERE PY_DT LIKE ' + '''' + Trim(Next_Month) + '%'' ');
         Sql.Add('  AND ID    =    ' + '''' + Trim(ID) + ''' ');
         Open;
         if Query3.Fields[0].AsInteger > 0 then
            tad_NOW_JITAX := tad_NOW_JITAX - Query3.Fields[0].AsInteger;
         if Query3.Fields[1].AsInteger > 0 then
            tad_NOW_JRTAX := tad_NOW_JRTAX - Query3.Fields[1].AsInteger;
      end;
   except
      on E: Exception do
      begin
         Query3.Close;
         Query3.Free;
         Exit;
      end;
   end;
   Query3.Close;
   Query3.Free;
   Result := 1;
end;

//보험료...

procedure Calc_Insure_Prc(sid, adjmt_dt: string);
var
   aQuery: TADOQuery;
begin
   try
      i_NTMP1 := 0;
      i_NTMP2 := 0;

      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         SQL.Add(' SELECT A.ID, ');               //CASE WHEN FAMLY_CD = ''01'' THEN 1 ELSE 0 END FAMLY_CD,');
         SQL.Add(' CASE WHEN DIS_CLS = ''Y'' THEN 1 ELSE 0 END DIS_CLS,SUM(ADJ_AMT) ADJ_AMT ');
//         SQL.Add(' CASE WHEN CRIPPLE_YN = ''Y'' THEN 1 ELSE 0 END DIS_CLS,SUM(ADJ_AMT) ADJ_AMT '); //장애인이라고 다 장애인보험은 아니다.
         SQL.Add('  FROM GBYRADJT_INSUR A,GBYFAMLLY B  ');
         SQL.Add(' where A.ID = ' + QuotedStr(sid) + '   ');
         SQL.Add(' AND B.YEAR = ' + QuotedStr(adjmt_dt) + ' ');
         SQL.Add(' AND A.SSN = B.SSN                   ');
         SQL.Add(' AND A.ADJMT_YR = B.YEAR             ');
         SQL.Add(' AND A.ID = B.ID                     ');
         SQL.Add(' GROUP BY A.ID,DIS_CLS               ');
//         SQL.Add(' GROUP BY A.ID,CRIPPLE_YN               ');
         Open;
         if RecordCount > 0 then
         begin
            {보험료 공제액 = 건강보험료 + 고용보험료 +
                           {보장성 보험료(100만원한도) + 장애인전용 보장성 보험(100만원 한도)}
            //tad_INSURE_AMT
            First;
            while not Eof do
            begin
               //장애
               if FieldByName('DIS_CLS').AsInteger = 1 then
                  i_NTMP1 := i_NTMP1 + FieldByName('ADJ_AMT').AsFloat
               else
                  i_NTMP2 := i_NTMP2 + FieldByName('ADJ_AMT').AsFloat;
               Next;
            end;
            //장애
            if i_NTMP1 > 1000000 then
             begin
               tad_INSURE_AMT := tad_INSURE_AMT + 1000000 ;
               tad_INSURE_AMT2 := 1000000 ;//장애인보험료
             end
            else
               begin
               tad_INSURE_AMT := tad_INSURE_AMT + i_NTMP1;
               tad_INSURE_AMT2 := i_NTMP1;
               end;
            //일반
            if i_NTMP2 > 1000000 then  begin
               tad_INSURE_AMT := tad_INSURE_AMT + 1000000 ;
               tad_INSURE_AMT1 :=1000000 ;//일반보험료
               end
            else
               begin
               tad_INSURE_AMT := tad_INSURE_AMT + i_NTMP2;
               tad_INSURE_AMT1 :=i_NTMP2 ;//일반보험료
               end;
         end;
      end;
   finally
      aQuery.Destroy;
   end;
end;

//연금저축,투자조합,세액공제,지역보험료 공제...

procedure Calc_fn_get_gbyradjt_pemp;
var
   aQuery: TADOQuery;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   //근로소득의 50%
   i_NTMP1 := tad_WKINCM * 0.5;

   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      with aQuery do
      begin
         Sql.Clear;
         SQL.Add(' SELECT *  FROM GBYRADJT_PEMP ');
         SQL.Add(' where ID = ' + QuotedStr(tad_ID) + '   ');
         SQL.Add(' AND ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + ' ');
         Open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               //2001년 1월 1일 이후 연간 저축불입액의 전액 공제(한도 240만원)
               tad_JS_INCOM_D := tad_JS_INCOM_D + FieldByName('EMP_SAV1').AsFloat + FieldByName('EMP_SAV2').AsFloat + FieldByName('EMP_SAV3').AsFloat;
               tad_JP_INCOM_D := tad_JP_INCOM_D + FieldByName('EMP_ESA1').AsFloat + FieldByName('EMP_ESA2').AsFloat + FieldByName('EMP_ESA3').AsFloat;
               tad_JT_INCOM_D := tad_JT_INCOM_D + FieldByName('EMP_INV1').AsFloat + FieldByName('EMP_INV2').AsFloat + FieldByName('EMP_INV3').AsFloat;
               tad_JR_INCOM_D := tad_JR_INCOM_D + FieldByName('EMP_RET1').AsFloat + FieldByName('EMP_RET2').AsFloat + FieldByName('EMP_RET3').AsFloat;
               // 퇴직연금불입액 2006년도 연말정산용

               //주택차입금이자...
               tad_H_INCOM := tad_H_INCOM + FieldByName('EMP_HPAN').AsFloat;
               Next;
            end;
            if tad_JS_INCOM_D > 3000000 then
            begin
               tad_JS_INCOM_D := 3000000;
            end
            else
            begin
               if tad_JS_INCOM_D + tad_JR_INCOM_D > 3000000 then
               begin
                  tad_JS_INCOM_D := tad_JS_INCOM_D;
                  tad_JR_INCOM_D := 3000000 - tad_JS_INCOM_D;
               end
               else
                  tad_JS_INCOM_D := tad_JS_INCOM_D;
               tad_JR_INCOM_D := tad_JR_INCOM_D;
               begin
               end;
            end;

            //2000년 12월 31일 이전 자료는 연간저축불입액의 40% 공제 (한도 72만원)
            tad_JP_INCOM_D := (tad_JP_INCOM_D * 0.4);
            if tad_JP_INCOM_D > 720000 then
               tad_JP_INCOM_D := 720000;
            //2002년 1월1일 이후 투자분에대해 투자액의 15%공제 (소득금액의 50%)한도
            tad_JT_INCOM_D := tad_JT_INCOM_D * 0.15;
            if tad_JT_INCOM_D > i_NTMP1 then
               tad_JT_INCOM_D := i_NTMP1;
         end;
      end;
   finally
      aQuery.Destroy;
   end;
end;

//신용카드 소득공제..

procedure Calc_fn_get_gbyradjt_card;
var
   aQuery,bQuery: TADOQuery;
   i_JP_CAR: Double;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
////2009.12.17  의료비신용카드중복공제를 못하게 되었을때 신용카드에서 의료비를 뺀다.
   try
      aQuery := TADOQuery.Create(Application);
      aQuery.Connection := GBDMS.ADOConnection1;
      aQuery.LockType := ltBatchOptimistic;
      tad_JP_CARD_D := 0;
      tad_JP_CARD_MEDI := 0; //의료비 중복공제 배제금액(카드 사용금액 중 의료비로 사용한 금액)
      tad_JP_CARD_MEDI_D := 0;
      with aQuery do
      begin
         Sql.Clear;
         SQL.Add(' SELECT A.*  FROM GBYRADJT_CARD A,GBYFAMLLY B  ');
         SQL.Add(' where A.ID = ' + QuotedStr(tad_ID) + '   ');
         SQL.Add(' AND A.ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + ' ');
         SQL.Add(' AND A.SSN = B.SSN    ');
         SQL.Add(' AND A.ADJMT_YR = B.YEAR  ');
         SQL.Add(' AND A.ID = B.ID      ');
         Open;
         if RecordCount > 0 then
         begin
            First;
            while not Eof do
            begin
               tad_JP_CARD_D := tad_JP_CARD_D + (FieldByName('ADJMT_AMT').AsFloat - FieldByName('ADJMT_DAMT').AsFloat);
                  // 카드사용금액 = 카드 사용금액 - 법인카드 및 개인카드 병원 경비 처리 금액.
               tad_JP_CARD_MEDI := tad_JP_CARD_MEDI + FieldByName('ADJMT_OAMT').AsFloat;
                  // 의료비 카드사용금액
               Next;
            end;

           IF (copy(tad_ADJMT_DT,1,4) <= '2007') THEN
            BEGIN
             tad_JP_CARD_MEDI_D := tad_JP_CARD_MEDI - tad_MEDI_AMT_SUM;
               if (tad_JP_CARD_MEDI_D <= 0) or (tad_MEDI_AMT_SUM_TOTAL <= Trunc(tad_WK_P_SUM * 0.03)) then
                // 신용카드 사용액 중 의료기관 사용액에서 의료비 사용금액을 뺄경우 0보다 작거나, 의료비 총액이
                 tad_JP_CARD_MEDI_D := 0;
                // 의료비 공제받은 금액 = 신용카드 중 의료기관 사용액 - 의료비 공제받지 못한금액
               //공제금액(총급여액의 15%이상을 사용해야 공제됨)
            i_NTMP1 := Trunc(tad_WK_P_SUM * 0.15);
            END
           ELSE IF (copy(tad_ADJMT_DT,1,4) >= '2008') and (copy(tad_ADJMT_DT,1,4) <= '2009')  THEN
            BEGIN
            i_NTMP1 := Trunc(tad_WK_P_SUM * 0.2);  //2009년까지 총급여액의 20%
             END
           ELSE
            BEGIN
            i_NTMP1 := Trunc(tad_WK_P_SUM * 0.25);  //2010년 총급여액의 25%
            END;

            {  공제금액 = [신용카드 등 사용금액 - (총급여액x15%)] x 20%
                  총 급여액의 15％를 초과하는 신용카드 사용금액에 대하여 20％를 공제 함.
               공제한도액 : 총급여액의 20%와 500만원 중 적은 금액 }
            if tad_JP_CARD_D > i_NTMP1 then
            begin

              IF  (copy(tad_ADJMT_DT,1,4) <= '2007')  THEN  // 2006년도 연말정산 신용카드 소득공제율 인하 15%
               BEGIN
                tad_JP_CARD_D := Trunc(((tad_JP_CARD_D - tad_JP_CARD_MEDI_D) - i_NTMP1) * 0.15);
               END
              ELSE IF (copy(tad_ADJMT_DT,1,4) >= '2008') and (copy(tad_ADJMT_DT,1,4) <= '2009')  THEN
               BEGIN
               tad_JP_CARD_D := Trunc((tad_JP_CARD_D - i_NTMP1) * 0.2);  //2009년까지 사용본
               END
              ELSE
               BEGIN
               //2010년 신용카드와 체크카드의 %가 달라짐 -start
               //ㄱ)신용카드는 공제율 20%적용, ㄴ)직불카드(체크카드)는 25%
               //={ㄱ/(ㄱ+ㄴ) X 20% + ㄴ/(ㄱ+ㄴ) X 25%}
                  bQuery := TADOQuery.Create(Application);
                  bQuery.Connection := GBDMS.ADOConnection1;
                  bQuery.LockType := ltBatchOptimistic;
                  i_JP_CAR := 0;
                  with bQuery do
                  begin
                     Sql.Clear;
                     SQL.Add('SELECT sum(F.CAADJMT) CAADJMT  , sum(F.CRADJMT)  CRADJMT from (                         ');
                     SQL.Add('  SELECT sum(A.ADJMT_AMT) -sum(A.ADJMT_DAMT) CAADJMT  , 0 CRADJMT                       ');
                     SQL.Add('         /*sum(A.ADJMT_AMT) ,sum(A.ADJMT_DAMT) ,*/                                      ');
                     SQL.Add(' FROM GBYRADJT_CARD A,GBYFAMLLY B                                                       ');
                     SQL.Add(' where A.ID = ' + QuotedStr(tad_ID) + '                                                 ');
                     SQL.Add(' AND A.ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '                           ');
                     SQL.Add(' AND A.SSN = B.SSN                                                                      ');
                     SQL.Add(' AND A.ADJMT_YR = B.YEAR                                                                ');
                     SQL.Add(' AND A.ID = B.ID                                                                        ');
                     SQL.Add(' AND A.CARD_CLS in (''A0'',''B0'')                                                      ');
                     SQL.Add('union all                                                                               ');
                     SQL.Add('  SELECT 0 CAADJMT  , sum(A.ADJMT_AMT) -sum(A.ADJMT_DAMT)  CRADJMT                      ');
                     SQL.Add('         /*sum(A.ADJMT_AMT) ,sum(A.ADJMT_DAMT) ,*/                                      ');
                     SQL.Add(' FROM GBYRADJT_CARD A,GBYFAMLLY B                                                       ');
                     SQL.Add(' where A.ID = ' + QuotedStr(tad_ID) + '                                                 ');
                     SQL.Add(' AND A.ADJMT_YR = ' + QuotedStr(Copy(tad_ADJMT_DT, 1, 4)) + '                           ');
                     SQL.Add(' AND A.SSN = B.SSN                                                                      ');
                     SQL.Add(' AND A.ADJMT_YR = B.YEAR                                                                ');
                     SQL.Add(' AND A.ID = B.ID                                                                        ');
                     SQL.Add(' AND A.CARD_CLS not in (''A0'',''B0'')                                                  ');
                     SQL.Add(' ) F                                                                                   ');


                     Open;

                  i_JP_CAR := ((bQuery.FieldByName('CRADJMT').AsFloat/ (bQuery.FieldByName('CRADJMT').AsFloat + bQuery.FieldByName('CAADJMT').AsFloat)) * 0.2 ) +
                              ((bQuery.FieldByName('CAADJMT').AsFloat/ (bQuery.FieldByName('CRADJMT').AsFloat + bQuery.FieldByName('CAADJMT').AsFloat)) * 0.25) ;
                  end;
                  bQuery.Destroy;
                 //2010년 신용카드와 체크카드의 %가 달라짐 -end
                 tad_JP_CARD_D := Trunc( RoundTo(((tad_JP_CARD_D - i_NTMP1) * i_JP_CAR ),-2));
               END;


               //공제한도액 : 총급여액의 20%와 500만원 중 적은 금액(2005년도 연말정산 20%)
               //공제한도액 : 총급여액의 20%와 300만원 중 적은 금액(2010년도 연말정산 20%)
               i_NTMP2 := 0;
               i_NTMP2 := Trunc(tad_WK_P_SUM * 0.2);
               //i_NTMP2 := tad_WK_P_SUM * 0.2;

               IF copy(tad_ADJMT_DT,1,4) <= '2009'  THEN
                 Begin
                   if i_NTMP2 > 5000000 then
                     i_NTMP2 := 5000000;
                 End
               ELSE
                 Begin
                  if i_NTMP2 > 3000000 then   //i_NTMP2 > 5000000
                     i_NTMP2 := 3000000;      // i_NTMP2 := 5000000;
                 End;

               //한도액 계산...
               if tad_JP_CARD_D > i_NTMP2 then
                  tad_JP_CARD_D := i_NTMP2;
            end
            else
            begin
               if (tad_JP_CARD_D - i_NTMP1) < 0 then
               begin
                  tad_JP_CARD_D := 0;
               end;
            end;
         end;
      end;
   finally
      aQuery.Destroy;
   end;
end;

procedure fn_Calc_Professor_tax(iamt: Double);
var
   iNTMP1, iNTMP2, iNTMP3, iNTMP4, iNTMP5: Double;
begin
   iNTMP1 := 0;
   iNTMP2 := 0;
   iNTMP3 := 0;
   iNTMP4 := 0;
   iNTMP5 := 0;

   i_NTMP3 := 0;
   i_NTMP4 := 0;

   iNTMP1 := iamt * 12;

   //MsgListBox.Items.Add('( ' + tsa_ID + ' ) 연봉금액 : ' + FormatFloat('#,###', i_yp));
   //MsgListBox.Repaint;
   {**************************************************************************
    ------  급여세금부분 계산  -----------------------------------------------
    **************************************************************************}

   iNTMP2 := fn_get_taxrate_3(iNTMP1);            //월산출세액

   if (tad_JOBTYPE_CD <> '20') and (tad_JOBTYPE_CD <> '21') then
   begin
      //*------- 월세액공제 -----------*/
      if (iNTMP2 > Trunc(500000 / 12)) then
      begin
         iNTMP3 := Trunc((275000 / 12) + (iNTMP2 - (500000 / 12)) * 0.3);
      end
      else
         iNTMP3 := Trunc(iNTMP2 * 0.55);

   end
   else
      iNTMP3 := 0;

   //MsgListBox.Items.Add('( ' + tsa_ID + ' ) 월세액공제 : ' + FormatFloat('#,###', iNTMP3));
   //MsgListBox.Repaint;
   //공제한도 (50만)
   if iNTMP3 > Trunc(500000 / 12) then
      iNTMP3 := cut_10(Trunc(500000 / 12));       //버림으로 20050108 신정선

   //MsgListBox.Items.Add('( ' + tsa_ID + ' ) 50만 한도 세액공제 : ' + FormatFloat('#,###', iNTMP3));
   //MsgListBox.Repaint;
   //*------- 급여갑근세징수액 ------*/
   //갑근세징수  = 갑근세 -   급여세액공제
   i_NTMP3 := iNTMP2 - iNTMP3;
   //MsgListBox.Items.Add('( ' + tsa_ID + ' ) 급여 갑근세 징수 : ' + FormatFloat('#,###', i_NTMP3));
   //MsgListBox.Repaint;

   //*------- 급여주민세 ----------*/
   i_NTMP4 := Trunc(i_NTMP3 * 0.1);               //버림으로 20050108 신정선
   //MsgListBox.Items.Add('( ' + tsa_ID + ' ) 급여 주민세 징수 : ' + FormatFloat('#,###', i_NTMP4));
   //MsgListBox.Repaint;

   ///갑근세와 주민세가 마이너스인경우 0으로 처리
   if (i_NTMP3) < 0 then
      i_NTMP3 := 0;
   if (i_NTMP4) < 0 then
      i_NTMP4 := 0;
end;

{*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*}

function fn_get_taxrate_3(amt: Double): Double;
var
   i_return: Integer;
   wADOQuery: TADOQuery;
   sSql: string;
   wRc: Integer;
begin
   Result := 0;

   i_return := 0;

   /// 과세 표준이 - 금액일 경우 처리 확인... 현재는 0로 하는데...- 계산도 한다고 하는데...
   /// 확인 작업이 필요하다..20041027

   tax_YR_FMONY := 0;                             //* 연간보수총액       */
   tax_YR_TMONY := 0;                             //* 연간보수총액(TO)   */
   tax_TAX_RATE := 0;                             //* 급여세율           */
   tax_TAX_NUJIN := 0;                            //* 누진세액           */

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
            '   where   YR_FMONY <= ' + FloatToStr(amt) + ' ' +
            '     and   YR_TMONY >= ' + FloatToStr(amt) + ' ';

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
   i_return := Round(i_return / 12);
   Result := i_return;
end;

{*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*}

function fn_get_taxrate_4(amt: Double): Integer;
var
   i_return: Integer;
   wADOQuery: TADOQuery;
   sSql: string;
   wRc: Integer;
begin
   Result := 0;

   i_return := 0;

   /// 과세 표준이 - 금액일 경우 처리 확인... 현재는 0로 하는데...- 계산도 한다고 하는데...
   /// 확인 작업이 필요하다..20041027

   tax_YR_FMONY := 0;                             //* 연간보수총액       */
   tax_YR_TMONY := 0;                             //* 연간보수총액(TO)   */
   tax_TAX_RATE := 0;                             //* 급여세율           */
   tax_TAX_NUJIN := 0;                            //* 누진세액           */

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
            '   where   YR_FMONY <= ' + FloatToStr(amt) + ' ' +
            '     and   YR_TMONY >= ' + FloatToStr(amt) + ' ';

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
   i_return := Round(i_return / 12);
   Result := i_return;
end;

//////////////// 2007.06.27 (+)
function expected_gby_calc01_proc_gbypr(iadj_dt, ijobtype1_cd, DestID, iid_wk,
                                       icheck1, icheck2: string): Integer;
var
   i, fail_sum: Integer;
begin
   ADJ_DT := iadj_dt;
   JOBTYPE1_CD := ijobtype1_cd;
   C_TvacBon1 := icheck1;
   C_TvacBon2 := icheck2;
   m_Message_String := TStringList.Create;

   ///* 월급여 공제기준금액들을 구한다.   */
   if (get_adj_fix_dedmn <> 1) then
   begin
   end;

   ID_CALC  := DestID;   ///*작업할 개인번호*/
   fail_sum := expected_calc_year_tax(ID_CALC, Copy(ADJ_DT, 1, 4));

   m_Message_String.SaveToFile('C:\GBYRADJMT.txt');
   m_Message_String.Destroy;
   Result := fail_sum;
end;


function expected_calc_year_tax(sid, syear: string): Integer;
var
   bQuery: TADOQuery;
   fail_cnt: Integer;
begin
   bQuery := TADOQuery.Create(Application);
   bQuery.Connection := GBDMS.ADOConnection1;
   bQuery.LockType := ltBatchOptimistic;

   clear_adj_all_variables;

   fail_cnt := 0;

   {/*-----------------------------------------------------------------------
     A : 연말정산 테이블, B : 년별급여누적 테이블 을 읽는다.
   -------------------------------------------------------------------------*/}
   with bQuery do
   begin
      Close;
      SQL.Clear;
      Sql.BeginUpdate;
      Sql.add(' SELECT * FROM GBYRADJMT ');
      Sql.add(' WHERE ID = :ID ');
      Sql.add('   AND ADJMT_DT LIKE :ADJMT_YEAR');
      Sql.EndUpdate;
      Parameters.ParamByName('ID').Value := sid;
      Parameters.ParamByName('ADJMT_YEAR').Value := syear + '%';
      Open;
   end;
   if bQuery.RecordCount > 0 then
   begin
      tad_ID := bQuery.FieldByName('ID').AsString; //* 개인번호  */
      tad_ADJMT_DT := Trim(ADJ_DT);
      tad_JOBTYPE_CD := bQuery.FieldByName('JOBTYPE_CD').AsString;
      tad_NM := bQuery.FieldByName('NM').AsString;
      tad_SSN := bQuery.FieldByName('SSN').AsString;
      tad_JOBTYPE1_CD := bQuery.FieldByName('JOBTYPE1_CD').AsString;
      tad_POSRK_CD := bQuery.FieldByName('POSRK_CD').AsString;
      tad_PYSTEP := bQuery.FieldByName('PYSTEP').AsString;
      tad_COST_UNT_CD := bQuery.FieldByName('COST_UNT_CD').AsString;
      tad_HOUSE_CHK := bQuery.FieldByName('HOUSE_CHK').AsInteger;
      tad_WOMAN_CHK := bQuery.FieldByName('WOMAN_CHK').AsInteger;
      tad_MATE_CHK := bQuery.FieldByName('MATE_CHK').AsInteger;
      tad_OTHER_CHK := bQuery.FieldByName('OTHER_CHK').AsInteger;
      tad_TOGETHER := bQuery.FieldByName('TOGETHER').AsInteger;
      tad_MATE_VAL := bQuery.FieldByName('MATE_VAL').AsInteger;
      tad_SPSE_VAL := bQuery.FieldByName('SPSE_VAL').AsInteger;
      tad_OLD60_VAL := bQuery.FieldByName('OLD60_VAL').AsInteger;
      tad_OLD70_VAL := bQuery.FieldByName('OLD70_VAL').AsInteger;
      tad_SPRT_VAL := bQuery.FieldByName('SPRT_VAL').AsInteger;
      tad_CHILD_VAL := bQuery.FieldByName('CHILD_VAL').AsInteger;
      tad_CHILD_VAL_ADD := bQuery.FieldByName('CHILD_VAL_ADD').AsInteger;
      tad_CHILDBIRTH_VAL := bQuery.FieldByName('CHILDBIRTH_VAL').AsInteger;

      Calc_fn_adjmt_start;                        ///* 연말정산 계산                        */

      fail_cnt := 1;

   end;
   bQuery.Close;
   bQuery.Destroy;
   Result := fail_cnt;
end;

////////////////////////////////
function month_calc_year_tax(sid, syear: string): Integer;
var
   bQuery: TADOQuery;
   fail_cnt: Integer;
begin
   bQuery := TADOQuery.Create(Application);
   bQuery.Connection := GBDMS.ADOConnection1;
   bQuery.LockType := ltBatchOptimistic;

   clear_adj_all_variables;

   fail_cnt := 0;

   {/*-----------------------------------------------------------------------
     A : 연말정산 테이블, B : 년별급여누적 테이블 을 읽는다.
   -------------------------------------------------------------------------*/}
   with bQuery do
   begin
      Close;
      SQL.Clear;
      Sql.BeginUpdate;
      Sql.add(' SELECT * FROM GBSALBCT ');
      Sql.add(' WHERE ID = :ID ');
      Sql.EndUpdate;
      Parameters.ParamByName('ID').Value := sid;
      Open;
   end;
   if bQuery.RecordCount > 0 then
   begin
      tad_ID := bQuery.FieldByName('ID').AsString; //* 개인번호  */
      tad_ADJMT_DT := Trim(syear);
      tad_JOBTYPE_CD := bQuery.FieldByName('JOBTYPE_CD').AsString;
      tad_NM := bQuery.FieldByName('NM').AsString;
      tad_SSN := bQuery.FieldByName('SSN').AsString;
      tad_JOBTYPE1_CD := bQuery.FieldByName('JOBTYPE1_CD').AsString;
      tad_POSRK_CD := bQuery.FieldByName('POSRK_CD').AsString;
      tad_PYSTEP := bQuery.FieldByName('NEW_PYSTEP').AsString;
     ADJ_DT :=tad_ADJMT_DT;
        Calc_PaySum_Return(tad_ID);
        Calc_Other_Tax(tad_ID);


      fail_cnt := 1;

   end;
   bQuery.Close;
   bQuery.Destroy;
   Result := fail_cnt;
end;

////////////////////////////////
end.

