{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 연말정산처리                                        |
|    3. PROGRAM    명  : 연말정산 계산처리                                   |
|    4. PROGRAM    ID  : gby_p_01.pc                                         |
|    5. 작   성    일  : 1999.10.01              작 성 자 : 권혁준           |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
|    9. 수         정  :                                                     |
*****************************************************************************/}
unit gby_p_01_2004;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ExtCtrls, StdCtrls, ComCtrls, DB, Variants, DBTables, SERPCOMM, ADODB;

var
   ///*  ACCEPT 변수 */
   ADJ_CLS: string; ///*  정산처리 구분 1: 정산 2:개인? */
   ADJ_YYYY: string; ///*  정산작업년    YYYY        */
   ADJ_YM: string; ///*  정산작업년월  YYYYMM      */
   ADJ_MM: string; ///*  정산작업월    MM          */
   ADJ_DT: string; ///*  연말정산일                */
   JOBTYPE1_CD: string; ///*  대분류 직종코드           */
   ID_CALC: string; ///*  정산계산 개인번호         */
   ID_WK: string; ///*  작업자 개인번호           */
   t_ZIPCD: string; ///* 우편번호                          */
   t_ADDRESS: string; ///* 주소                              */
   c_CTMP1: string; ///* TEMP VARIABLE 1            */
   c_CTMP2: string; ///* TEMP VARIABLE 2            */
   i_NTMP1: LongInt; ///*  interger temp             */
   i_NTMP2: LongInt; ///*  interger temp             */
   i_NTMP3: LongInt; ///*  interger temp             */
   i_NTMP4: LongInt; ///*  interger temp             */
   i_MEAL_SPRT: LongInt; ///*  비과세 (급식보조비) 변수  */
   i_TRAF_SPRT: LongInt; ///*  비과세 (차량유지비) 변수  */
   i_NO_TAX: LongInt; ///*  비과세 계산용 변수        */
   i_OTH_NTAX_1999: LongInt; ///*  비과세 계산용 변수       - 신용카드공제용 */
   i_MEAL_SPRT1999: LongInt; ///*  비과세 (차량유지비) 변수 - 신용카드공제용 */
   i_TRAF_SPRT1999: LongInt; ///*  비과세 (급식보조비) 변수 - 신용카드공제용 */
   i_WKINCM1999: LongInt; ///*  연간총급여액             - 신용카드공제용 */
   i_FTMP1: LongInt; ///*  float temp                */
   TAX_BASE: array[0..6] of LongInt;

   tcr_CREDIT1: LongInt;
   tcr_CREDIT2: LongInt;
   tcr_CREDIT3: LongInt;
   tcr_CREDIT4: LongInt;
   tcr_CREDIT5: LongInt;
   tcr_CREDIT6: LongInt;
   tcr_CREDIT7: LongInt;
   tcr_CREDIT8: LongInt;
   tcr_CREDIT9: LongInt;
   m_Memo: TMemo;
   errormsg: string;
   m_Item_List: TStringList;
   m_List: TListBox;
   m_temp_Value: LongInt;

function gby_calc01_proc_2004(iadj_cls,
   iadj_dt,
   ijobtype1_cd,
   ROW_CNT: string;
   ITEM_LIST: TStringList;
   iid_wk: string;
   iMemo: TMemo;
   iList: TListBox): Double;

function get_adj_fix_dedmn: Integer;
function calc_year_tax: LongInt;
procedure fn_calc_adj;
function fn_update_adj: Integer;
procedure fn_get_adj_sogj;
procedure fn_get_tax_ded;
procedure fn_get_careded;
function fn_get_outgo: LongInt;
procedure fn_get_credit;
procedure fn_create_gbycredt;
function fn_get_adj_taxrate(amt: LongInt): LongInt;
function update_tax_gbyradjt: Integer;
procedure clear_adj_all_variables;
function Return_Gibu_Org1(ID, YEAR: string): LongInt;
function get_Other_Pay(ID, ADJ_DT, KValue: string): Integer; ///추가지급금에 대한  금액 가져온다...
procedure NextYear_1_Month_Calc_Tax(ID: string);
/// 정산년도 다음월의 갑근세,주민세를 계산한다.(교수에 대해서만 적용할꺼얌..)
function NextYear_Month_Calc_Other_Pay(ID: string): LongInt;
procedure NextYear_1_Month_Calc_Pay(ID: string);
{
GNRO_MAX      TAX_BASE[0]     /*  근로소득      공제한도액  */
GNRO_BASE     TAX_BASE[1]     /*  근로소득      공제기준액  */
BASE_GJ       TAX_BASE[2]     /*  기초          공제액      */
WIFE_GJ       TAX_BASE[3]     /*  배우자        공제액      */
FMLY_GJ       TAX_BASE[4]     /*  부양가족      공제액      */
SOSU_GJ       TAX_BASE[5]     /*  소수공제자 추가 공제액    */
SPEC_GJ       TAX_BASE[6]     /*  표준(특별)    공제액      */
}

implementation

uses pay, mUtils, GBDMT, GBYRADJT, GBYCREDT, GBYRGJDT, GBYSALTT, GBMOSALT, GBBFWKPT, comfunc, GBSALBCT;

function gby_calc01_proc_2004(iadj_cls,
   iadj_dt,
   ijobtype1_cd,
   ROW_CNT: string;
   ITEM_LIST: TStringList;
   iid_wk: string;
   iMemo: TMemo;
   iList: TListBox): Double;
var
   i, count: Integer;
   fail_sum: LongInt;
begin
   fail_sum := 0;
   ADJ_CLS := iadj_cls;
   ADJ_DT := iadj_dt;
   JOBTYPE1_CD := ijobtype1_cd;
   ID_WK := iid_wk;
   m_Memo := iMemo;
   m_Item_List := ITEM_LIST;
   m_List := iList;

   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;
   Query1.LockType := ltBatchOptimistic;

   ///* 월급여 공제기준금액들을 구한다.   */
   if (get_adj_fix_dedmn <> 1) then
   begin
      errormsg := '<0001. 기준금액 읽기 error> ';
      m_List.Items.Add(errormsg);
   end;

   clear_adj_all_variables;

   count := StrToIntDef(ROW_CNT, 0);

   if (count > 0) then ///**일부 정산**/
   begin
      ///* 개인번호 갯수 만큼 루프를 돌린다 */
      for i := 0 to m_Item_List.count - 1 do
      begin
         ID_CALC := ''; ///*    개인번호 clear      */
         ID_CALC := Trim(m_Item_List.Strings[i]); ///*작업할 개인번호*/
         fail_sum := calc_year_tax;
      end
   end
   else ///**전체 연말정산**/
   begin
      ID_CALC := ''; ///*    개인번호 clear      */
      fail_sum := calc_year_tax;
   end;

   errormsg := floatToStr(fail_sum) + '건 저장 실패';
   m_List.Items.Add(errormsg);

   Query1.Close;
   Query1.Free;
   Result := fail_sum;
end;

//UPDATE  GBYRADJT  연말정산 저장 테이블....

procedure Table_GBYRADJT_Open(ID, ADJ_DT: string);
begin
   Query0 := TADOQuery.Create(Application);
   Query0.Connection := GBDMS.ADOConnection1;
   Query0.LockType := ltBatchOptimistic;

   with Query0 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT  ');
      Sql.Add('     ISNULL(NOW_PY_SUM,0)     tad_NOW_PY_SUM    ,       /* 현근무지급여총액     1   */ ');
      Sql.Add('     ISNULL(NOW_B_SUM,0)      tad_NOW_B_SUM     ,       /* 현근무지상여총액     2   */ ');
      Sql.Add('     ISNULL(PRE_PY_SUM,0)     tad_PRE_PY_SUM    ,       /* 전근무지급여총액     3   */ ');
      Sql.Add('     ISNULL(PRE_B_SUM,0)      tad_PRE_B_SUM     ,       /* 전근무지상여총액     4   */ ');
      Sql.Add('     ISNULL(PRE_PY_SUM1,0)    tad_PRE_PY_SUM1   ,       /* 전근무지급여총액     5   */ ');
      Sql.Add('     ISNULL(PRE_B_SUM2,0)     tad_PRE_B_SUM2    ,       /* 전근무지상여총액     6   */ ');
      Sql.Add('     ISNULL(YMVAC_ALW,0)      tad_YMVAC_ALW     ,       /* 년월차및휴일수당     7   */ ');
      Sql.Add('     ISNULL(ATT_ALW,0)        tad_ATT_ALW       ,       /* 정근수당             8   */ ');
      Sql.Add('     ISNULL(OTH_NTAX,0)       tad_OTH_NTAX      ,       /* 기타비과세           9   */ ');
      Sql.Add('     ISNULL(WKINCM,0)         tad_WKINCM        ,       /* 근로소득            10   */ ');
      Sql.Add('     ISNULL(INSMONY_D,0)      tad_INSMONY_D     ,       /* 보험료공제액        11   */ ');
      Sql.Add('     ISNULL(MEDMONY_D,0)      tad_MEDMONY_D     ,       /* 의료비공제액        12   */ ');
      Sql.Add('     ISNULL(EDUMONY_D,0)      tad_EDUMONY_D     ,       /* 교육비공제액        13   */ ');
      Sql.Add('     ISNULL(HOUSE_FUND,0)     tad_HOUSE_FUND    ,       /* 주택자금            14   */ ');
      Sql.Add('     ISNULL(WKINCM_D,0)       tad_WKINCM_D      ,       /* 근로소득공제        15   */ ');
      Sql.Add('     ISNULL(OUTGO_D,0)        tad_OUTGO_D       ,       /* 기부금              16   */ ');
      Sql.Add('     ISNULL(OUTGO2_D,0)       tad_OUTGO2_D      ,       /* 정치기부금세액공제  16   */ ');
      Sql.Add('     ISNULL(SPARE2_D,0)       tad_SPARE2_D      ,       /* 경비예비2           17   */ ');
      Sql.Add('     ISNULL(WKINCM_MN,0)      tad_WKINCM_MN     ,       /* 근로소득금액        18   */ ');
      Sql.Add('     ISNULL(SUM_ST_D,0)       tad_SUM_ST_D      ,       /* 계표준공제          19   */ ');
      Sql.Add('     ISNULL(SPACE,0)          tad_SPACE         ,       /* 공란　              20   */ ');
      Sql.Add('     ISNULL(BASE_D,0)         tad_BASE_D        ,       /* 기초공제            21   */ ');
      Sql.Add('     ISNULL(SPSE_D,0)         tad_SPSE_D        ,       /* 배우자공제          22   */ ');
      Sql.Add('     ISNULL(FAMILY_D,0)       tad_FAMILY_D      ,       /* 부양가족공제        23   */ ');
      Sql.Add('     ISNULL(HDC_D,0)          tad_HDC_D         ,       /* 장애자공제          24   */ ');
      Sql.Add('     ISNULL(SPACE2,0)         tad_SPACE2        ,       /* 공란2               25   */ ');
      Sql.Add('     ISNULL(SPACE3,0)         tad_SPACE3        ,       /* 공란3               26   */ ');
      Sql.Add('     ISNULL(ROLD_D,0)         tad_ROLD_D        ,       /* 경로우대공제        27   */ ');
      Sql.Add('     ISNULL(WOMAN_D,0)        tad_WOMAN_D       ,       /* 부녀자공제          28   */ ');
      Sql.Add('     ISNULL(BRNGUP_D,0)       tad_BRNGUP_D      ,       /* 자녀양육공제        29   */ ');
      Sql.Add('     ISNULL(RARE_D,0)         tad_RARE_D        ,       /* 소수공제            30   */ ');
      Sql.Add('     ISNULL(PEN_SVG_D,0)      tad_PEN_SVG_D     ,       /* 연금저축소득공제    31   */ ');
      Sql.Add('     ISNULL(GAP_IC_MN,0)      tad_GAP_IC_MN     ,       /* 차감소득금액        32   */ ');
      Sql.Add('     ISNULL(TAXST_MN,0)       tad_TAXST_MN      ,       /* 과세표준금액        33   */ ');
      Sql.Add('     ISNULL(COMPUT_TAX,0)     tad_COMPUT_TAX    ,       /* 산출세액            34   */ ');
      Sql.Add('     ISNULL(FR_PY_TAX,0)      tad_FR_PY_TAX     ,       /* 외국납부세액        35   */ ');
      Sql.Add('     ISNULL(WK_TAX_D,0)       tad_WK_TAX_D      ,       /* 근로소득세액공제    36   */ ');
      Sql.Add('     ISNULL(SVG_TAX_DM,0)     tad_SVG_TAX_DM    ,       /* 저축세액공제기금    37   */ ');
      Sql.Add('     ISNULL(HOUSE_LOAN,0)     tad_HOUSE_LOAN    ,       /* 주택차입금미분양    38   */ ');
      Sql.Add('     ISNULL(FR_WK_D,0)        tad_FR_WK_D       ,       /* 국외근로소득공제    39   */ ');
      Sql.Add('     ISNULL(STOSVG_D,0)       tad_STOSVG_D      ,       /* 주식저축공제        40   */ ');
      Sql.Add('     ISNULL(TAX_DCNT,0)       tad_TAX_DCNT      ,       /* 세액감면            41   */ ');
      Sql.Add('     ISNULL(TAX_S1,0)         tad_TAX_S1        ,       /* 세액공제예비１      42   */ ');
      Sql.Add('     ISNULL(TAX_S2,0)         tad_TAX_S2        ,       /* 세액공제예비２      43   */ ');
      Sql.Add('     ISNULL(OTH_TAX_D,0)      tad_OTH_TAX_D     ,       /* 기타세액공제        44   */ ');
      Sql.Add('     ISNULL(TAX_D_SUM,0)      tad_TAX_D_SUM     ,       /* 세액공제및감면계    45   */ ');
      Sql.Add('     ISNULL(INCM_DCSN,0)      tad_INCM_DCSN     ,       /* 소득결정세액        46   */ ');
      Sql.Add('     ISNULL(DC_SPC_TAX,0)     tad_DC_SPC_TAX    ,       /* 결정농어촌특별세    47   */ ');
      Sql.Add('     ISNULL(DC_R_TAX,0)       tad_DC_R_TAX      ,       /* 결정주민세          48   */ ');
      Sql.Add('     ISNULL(NOW_JITAX,0)      tad_NOW_JITAX     ,       /* 현근무지징수소득세  49   */ ');
      Sql.Add('     ISNULL(NOW_JSTAX,0)      tad_NOW_JSTAX     ,       /* 현근무지징수농어촌특별세 */ ');
      Sql.Add('     ISNULL(NOW_JRTAX,0)      tad_NOW_JRTAX     ,       /* 현근무지징수주민세  51   */ ');
      Sql.Add('     ISNULL(PRE_JITAX,0)      tad_PRE_JITAX     ,       /* 전근무지징수소득세  52   */ ');
      Sql.Add('     ISNULL(PRE_JSTAX,0)      tad_PRE_JSTAX     ,       /* 전근무지징수농어촌특별세 */ ');
      Sql.Add('     ISNULL(PRE_JRTAX,0)      tad_PRE_JRTAX     ,       /* 전근무지징수주민세  54   */ ');
      Sql.Add('     ISNULL(GAP_JITAX,0)      tad_GAP_JITAX     ,       /* 차감징수소득세      55   */ ');
      Sql.Add('     ISNULL(GAP_JSTAX,0)      tad_GAP_JSTAX     ,       /* 차감징수농어촌특별세56   */ ');
      Sql.Add('     ISNULL(GAP_JRTAX,0)      tad_GAP_JRTAX     ,       /* 차감징수주민세      57   */ ');
      Sql.Add('     ISNULL(LST_SAL,0)        tad_LST_SAL       ,       /* 최종월정급여　      58   */ ');
      Sql.Add('     ISNULL(SPARE1,0)         tad_SPARE1        ,       /* 예비1               59   */ ');
      Sql.Add('     ISNULL(SPARE2,0)         tad_SPARE2        ,       /* 예비2               60   */ ');
      Sql.Add('     EDIT_DT        EDIT_DT           ,                                      ');
      Sql.Add('     EDIT_ID        EDIT_ID           ,      /* 수정자                  */   ');
      Sql.Add('     GUI_FDT        tad_GUI_FDT       ,      /* 귀속년도 시작일자*/          ');
      Sql.Add('     GUI_TDT        tad_GUI_TDT       ,      /* 귀속년도 종료일자*/          ');
      Sql.Add('     ISNULL(CREDIT_D,0)       tad_CREDIT_D             /* 신용카드공제액   */          ');
      Sql.Add(' FROM    GBYRADJT  ');
      Sql.Add(' WHERE ID          = ' + '''' + Trim(ID) + '''  ');
      Sql.Add('   AND ADJMT_DT    = ' + '''' + Trim(ADJ_DT) + '''  ');
      m_Memo.Text := '';
      m_Memo.Text := Sql.Text;
      Open;
      if ReCordCount > 0 then
      begin
         tad_NOW_PY_SUM := FieldByName('NOW_PY_SUM').AsInteger;
         tad_NOW_B_SUM := FieldByName('NOW_B_SUM ').AsInteger;
         tad_PRE_PY_SUM := FieldByName('PRE_PY_SUM').AsInteger;
         tad_PRE_B_SUM := FieldByName('PRE_B_SUM ').AsInteger;
         tad_PRE_PY_SUM1 := FieldByName('PRE_PY_SUM').AsInteger;
         tad_PRE_B_SUM2 := FieldByName('PRE_B_SUM2').AsInteger;
         tad_YMVAC_ALW := FieldByName('YMVAC_ALW ').AsInteger;
         tad_ATT_ALW := FieldByName('ATT_ALW').AsInteger;
         tad_OTH_NTAX := FieldByName('OTH_NTAX').AsInteger;
         tad_WKINCM := FieldByName('WKINCM').AsInteger;
         tad_INSMONY_D := FieldByName('INSMONY_D').AsInteger;
         tad_MEDMONY_D := FieldByName('MEDMONY_D').AsInteger;
         tad_EDUMONY_D := FieldByName('EDUMONY_D').AsInteger;
         tad_HOUSE_FUND := FieldByName('HOUSE_FUND').AsInteger;
         tad_WKINCM_D := FieldByName('WKINCM_D').AsInteger;
         tad_OUTGO_D := FieldByName('OUTGO_D').AsInteger;
         tad_OUTGO2_D := FieldByName('OUTGO2_D').AsInteger;
         tad_SPARE2_D := FieldByName('SPARE2_D').AsInteger;
         tad_WKINCM_MN := FieldByName('WKINCM_MN').AsInteger;
         tad_SUM_ST_D := FieldByName('SUM_ST_D').AsInteger;
         tad_SPACE := FieldByName('SPACE').AsInteger;
         tad_BASE_D := FieldByName('BASE_D').AsInteger;

         tad_SPSE_D := FieldByName('SPSE_D').AsInteger;
         tad_FAMILY_D := FieldByName('FAMILY_D').AsInteger;
         tad_HDC_D := FieldByName('HDC_D').AsInteger;
         tad_SPACE2 := FieldByName('SPACE2').AsInteger;
         tad_SPACE3 := FieldByName('SPACE3').AsInteger;
         tad_ROLD_D := FieldByName('ROLD_D').AsInteger;
         tad_WOMAN_D := FieldByName('WOMAN_D').AsInteger;
         tad_BRNGUP_D := FieldByName('BRNGUP_D').AsInteger;
         tad_RARE_D := FieldByName('RARE_D').AsInteger;
         tad_PEN_SVG_D := FieldByName('PEN_SVG_D').AsInteger;
         tad_GAP_IC_MN := FieldByName('GAP_IC_MN').AsInteger;
         tad_TAXST_MN := FieldByName('TAXST_MN').AsInteger;
         tad_COMPUT_TAX := FieldByName('COMPUT_TAX').AsInteger;
         tad_FR_PY_TAX := FieldByName('FR_PY_TAX').AsInteger;
         tad_WK_TAX_D := FieldByName('WK_TAX_D').AsInteger;
         tad_SVG_TAX_DM := FieldByName('SVG_TAX_DM').AsInteger;
         tad_HOUSE_LOAN := FieldByName('HOUSE_LOAN').AsInteger;
         tad_FR_WK_D := FieldByName('FR_WK_D').AsInteger;
         tad_STOSVG_D := FieldByName('STOSVG_D').AsInteger;
         tad_TAX_DCNT := FieldByName('TAX_DCNT').AsInteger;
         tad_TAX_S1 := FieldByName('TAX_S1').AsInteger;
         tad_TAX_S2 := FieldByName('TAX_S2').AsInteger;
         tad_OTH_TAX_D := FieldByName('OTH_TAX_D').AsInteger;
         tad_TAX_D_SUM := FieldByName('TAX_D_SUM').AsInteger;
         tad_INCM_DCSN := FieldByName('INCM_DCSN').AsInteger;
         tad_DC_SPC_TAX := FieldByName('DC_SPC_TAX').AsInteger;
         tad_DC_R_TAX := FieldByName('DC_R_TAX').AsInteger;
         tad_NOW_JITAX := FieldByName('NOW_JITAX').AsInteger;
         tad_NOW_JSTAX := FieldByName('NOW_JSTAX').AsInteger;
         tad_NOW_JRTAX := FieldByName('NOW_JRTAX').AsInteger;
         tad_PRE_JITAX := FieldByName('PRE_JITAX').AsInteger;
         tad_PRE_JSTAX := FieldByName('PRE_JSTAX').AsInteger;
         tad_PRE_JRTAX := FieldByName('PRE_JRTAX').AsInteger;
         tad_GAP_JITAX := FieldByName('GAP_JITAX').AsInteger;
         tad_GAP_JSTAX := FieldByName('GAP_JSTAX').AsInteger;
         tad_GAP_JRTAX := FieldByName('GAP_JRTAX').AsInteger;
         tad_LST_SAL := FieldByName('LST_SAL').AsInteger;
         tad_SPARE1 := FieldByName('SPARE1').AsInteger;
         tad_SPARE2 := FieldByName('SPARE2').AsInteger;
      end;
   end;
   Query0.Close;
   Query0.Free;
end;

{/*----------------------------------------------------------------------------*
 *        년말정산 공제기준금액 설정                                          *
 *----------------------------------------------------------------------------*/}

function get_adj_fix_dedmn: Integer;
var
   Result_Value: Integer;
   i: integer;
begin
   Result_Value := 1;

   try
      with Query1 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT  ITM_LAR_CD   c_CTMP1,   ');
         Sql.Add('         ITM_SMA_CD   c_CTMP2,   ');
         Sql.Add('         ISNULL(ITM_MN, 0) i_NTMP1 ');
         Sql.Add(' FROM  GBPYNMMT ');
         Sql.Add(' WHERE  ITM_LAR_CD  = ''E1''  ');
         Sql.Add(' ORDER BY 1,2 ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
      end;
   except
      on E: Exception do
      begin
         Query1.Close;
         Query1.Free;
         Result_Value := 0;
      end;
   end;

   if Query1.RecordCount > 0 then
   begin
      while not Query1.Eof do
      begin
         i := 0;
         c_CTMP1 := Query1.Fields[0].AsVariant;
         c_CTMP2 := Query1.Fields[1].AsVariant;
         i_NTMP1 := Query1.Fields[2].AsInteger;
         i := StrToInt(c_CTMP2);
         TAX_BASE[i] := i_NTMP1;
         Query1.Next;
      end;
      Result_Value := 1;
   end;
   Result := Result_Value;
end;

{/*----------------------------------------------------------------------------*
 *        추가 지급금 확인                                          *
 *----------------------------------------------------------------------------*/}

function get_Other_Pay(ID, ADJ_DT, KValue: string): Integer;
var
   Result_Value: Integer;
   i: integer;
begin
   Result_Value := 0;
   try
      with Query2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' SELECT   SUM(ISNULL(ACCUR_MN, 0)) i_NTMP1 FROM  GBYREXTT A,');
         Sql.Add(' (SELECT LARGRP_CD,SMAGRP_CD,KOR_NM,REM,EDIT_DT,EDIT_ID  FROM GBCCODET ');
         Sql.Add('   where LARGRP_CD = ''J2'' ) B ');
         Sql.Add(' WHERE    ACCUR_DT  LIKE ' + '''' + Trim(Copy(ADJ_DT, 1, 4)) + '%'' ');
         Sql.Add('   AND    ID     = ' + '''' + Trim(ID) + ''' ');
         Sql.Add('   AND    ACCUR_CLS     =  SMAGRP_CD ');
         Sql.Add('   AND  SUBSTRING(REM,1,2)  =  ' + '''' + Trim(KValue) + ''' ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
         if Query2.RecordCount > 0 then
         begin
            Result_Value := Query2.Fields[0].AsInteger;
         end;
         //               Query2.Close;
         //               Query2.Free;
      end;
   except
      on E: Exception do
      begin
         Result_Value := 0;
         //               Query2.Close;
         //               Query2.Free;
      end;
   end;

   Result := Result_Value;
end;

{/*----------------------------------------------------------------------------*
 *    연말정산 계산                                                                *
 *----------------------------------------------------------------------------*/}

function calc_year_tax: LongInt;
var
   fail_cnt: LongInt;
   Next_year: string;
begin
   fail_cnt := 0;

   //Table_GBYRADJT_Open(ID_CALC,ADJ_DT);   /// Update용 테이블을 메모리에 올려놓는다...
{/*-----------------------------------------------------------------------
  A : 연말정산 테이블, B : 년별급여누적 테이블 을 읽는다.
-------------------------------------------------------------------------*/}
   Next_year := '';
   Next_year := IntToStr(StrToInt(Copy(ADJ_DT, 1, 4)) + 1) + '0131';
   with Query1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('   SELECT    tad_ID               tad_ID               ,    /*개인번호        */  ');
      Sql.Add('             tad_JOBTYPE_CD       tad_JOBTYPE_CD       ,    /*직종코드        */  ');
      Sql.Add('             tad_JOBTYPE1_CD      tad_JOBTYPE1_CD      ,    /*대분직종-파트   */  ');
      Sql.Add('             tad_SSN              tad_SSN              ,    /*주민번호        */  ');
      Sql.Add('             tad_SPSE             tad_SPSE             ,    /* 배우자         */  ');
      Sql.Add('             tad_DTAX_SPRT        tad_DTAX_SPRT        ,    /* 세공제부양가족 */  ');
      Sql.Add('             tad_SPRT             tad_SPRT             ,    /* 부양가족       */  ');
      Sql.Add('             tad_ROLD_SPRT        tad_ROLD_SPRT        ,    /* 경로부양       */  ');
      Sql.Add('             tad_ROLD_SPRT2       tad_ROLD_SPRT2       ,    /* 경로부양       */  ');
      Sql.Add('             tad_CRIPPLE          tad_CRIPPLE          ,    /* 장애자         */  ');
      Sql.Add('             tad_F_HUSEH          tad_F_HUSEH          ,    /* 여자세대주     */  ');
      Sql.Add('             tad_BRNGUP           tad_BRNGUP           ,    /* 자녀양육       */  ');
      Sql.Add('             tad_WOMAN_D_CLS      tad_WOMAN_D_CLS      ,    /* 부녀자공제     */  ');
      Sql.Add('             SUM(tys_PYMT_HUND   )       tys_PYMT_HUND        ,    /*본봉100%             */   ');
      Sql.Add('             SUM(tys_PYMT_BON    )       tys_PYMT_BON         ,    /*본봉                 */   ');
      Sql.Add('             SUM(tys_DUTY_ALW    )       tys_DUTY_ALW         ,    /*직책수당             */   ');
      Sql.Add('             SUM(tys_JOB_ALW     )       tys_JOB_ALW          ,    /*직무수당             */   ');
      Sql.Add('             SUM(tys_TRT_ALW     )       tys_TRT_ALW          ,    /*진료수당             */   ');
      Sql.Add('             SUM(tys_PRTRT_ALW   )       tys_PRTRT_ALW        ,    /*지정진료수당         */   ');
      Sql.Add('             SUM(tys_TECH_ALW    )       tys_TECH_ALW         ,    /*기술수당             */   ');
      Sql.Add('             SUM(tys_MNTR_ALW    )       tys_MNTR_ALW         ,    /*출납수당             */   ');
      Sql.Add('             SUM(tys_SPEC_ALW    )       tys_SPEC_ALW         ,    /*별정수당             */   ');
      Sql.Add('             SUM(tys_AUDT_ALW    )       tys_AUDT_ALW         ,    /*감사수당             */   ');
      Sql.Add('             SUM(tys_SEC_ALW     )       tys_SEC_ALW          ,    /*비서수당             */   ');
      Sql.Add('             SUM(tys_LDR_ALW     )       tys_LDR_ALW          ,    /*반장수당             */   ');
      Sql.Add('             SUM(tys_FXMN_ALW    )       tys_FXMN_ALW         ,    /*정액수당             */   ');
      Sql.Add('             SUM(tys_LTERM_ALW   )       tys_LTERM_ALW        ,    /*장기근속수당         */   ');
      Sql.Add('             SUM(tys_LVSPRT_ALW  )       tys_LVSPRT_ALW       ,    /*가계보조수당         */   ');
      Sql.Add('             SUM(tys_MEAL_SPRT_M )       tys_MEAL_SPRT_M      ,    /*급식보조비           */   ');
      Sql.Add('             SUM(tys_TRAF_SPRT_M )       tys_TRAF_SPRT_M      ,    /*교통보조비           */   ');
      Sql.Add('             SUM(tys_FAMLY_ALW   )       tys_FAMLY_ALW        ,    /*가족수당             */   ');
      Sql.Add('             SUM(tys_DNGR_ALW    )       tys_DNGR_ALW         ,    /*위험수당             */   ');
      Sql.Add('             SUM(tys_DWOO_ALW    )       tys_DWOO_ALW         ,    /*대우수당             */   ');
      Sql.Add('             SUM(tys_OTH1_ALW    )       tys_OTH1_ALW         ,    /*기타수당1            */   ');
      Sql.Add('             SUM(tys_OTH2_ALW    )       tys_OTH2_ALW         ,    /*기타수당2            */   ');
      Sql.Add('             SUM(tys_OTH3_ALW    )       tys_OTH3_ALW         ,    /*기타수당3            */   ');
      Sql.Add('             SUM(tys_OTHER_PY1   )       tys_OTHER_PY1        ,    /*기타지급1            */   ');
      Sql.Add('             SUM(tys_OTHER_PY2   )       tys_OTHER_PY2        ,    /*기타지급2            */   ');
      Sql.Add('             SUM(tys_TEEN_FEE    )       tys_TEEN_FEE         ,    /*중고학자금           */   ');
      Sql.Add('             SUM(tys_UNIV_SPRT   )       tys_UNIV_SPRT        ,    /*대학학비보조         */   ');
      Sql.Add('             SUM(tys_PRMT_ALW    )       tys_PRMT_ALW         ,    /*업무보조비           */   ');
      Sql.Add('             SUM(tys_HOLI_ALW    )       tys_HOLI_ALW         ,    /*휴일근무수당         */   ');
      Sql.Add('             SUM(tys_OT_ALW      )       tys_OT_ALW           ,    /*시간외수당           */   ');
      Sql.Add('             SUM(tys_NGT_ALW     )       tys_NGT_ALW          ,    /*야간근무수당         */   ');
      Sql.Add('             SUM(tys_NNGT_ALW    )       tys_NNGT_ALW         ,    /*통상야근수당         */   ');
      Sql.Add('             SUM(tys_PTM_PTMPY   )       tys_PTM_PTMPY        ,    /*시간제시간급         */   ');
      Sql.Add('             SUM(tys_PTM_OTPY    )       tys_PTM_OTPY         ,    /*시간제ＯＴ수당       */   ');
      Sql.Add('             SUM(tys_BNS         )       tys_BNS              ,    /*상여금               */   ');
      Sql.Add('             SUM(tys_SPC_BNS     )       tys_SPC_BNS          ,    /*특별상여금           */   ');
      Sql.Add('             SUM(tys_PTRAIN_MN   )       tys_PTRAIN_MN        ,    /*체력단련비           */   ');
      Sql.Add('             SUM(tys_ATT_ALW     )       tys_ATT_ALW          ,    /*정근수당             */   ');
      Sql.Add('             SUM(tys_INCNTIV     )       tys_INCNTIV          ,    /*성과급               */   ');
      Sql.Add('             SUM(tys_NOREST_ALW  )       tys_NOREST_ALW       ,    /*연월차수당           */   ');
      Sql.Add('             SUM(tys_PY_GATAX    )       tys_PY_GATAX         ,    /*급여갑근세           */   ');
      Sql.Add('             SUM(tys_PY_TAX_D    )       tys_PY_TAX_D         ,    /*급여세액공제         */   ');
      Sql.Add('             SUM(tys_PY_FUND_MN  )       tys_PY_FUND_MN       ,    /*급여기금출연금       */   ');
      Sql.Add('             SUM(tys_PY_GATAX_C  )       tys_PY_GATAX_C       ,    /*갑근세징수액         */   ');
      Sql.Add('             SUM(tys_PY_RES_TAX  )       tys_PY_RES_TAX       ,    /*급여주민세           */   ');
      Sql.Add('             SUM(tys_BNS_GATAX   )       tys_BNS_GATAX        ,    /*상여갑근세           */   ');
      Sql.Add('             SUM(tys_BNS_TAX_D   )       tys_BNS_TAX_D        ,    /*상여세액공제         */   ');
      Sql.Add('             SUM(tys_BNS_FUND_MN )       tys_BNS_FUND_MN      ,    /*상여기금출연         */   ');
      Sql.Add('             SUM(tys_BNS_GATAX_C )       tys_BNS_GATAX_C      ,    /*상여갑근세징수       */   ');
      Sql.Add('             SUM(tys_BNS_RES_TAX )       tys_BNS_RES_TAX      ,    /*상여주민세           */   ');
      Sql.Add('             SUM(tys_JAEH_SVG    )       tys_JAEH_SVG         ,    /*재형저축             */   ');
      Sql.Add('             SUM(tys_WKER_SVG    )       tys_WKER_SVG         ,    /*근로자장기저축       */   ');
      Sql.Add('             SUM(tys_RURAL_TAX   )       tys_RURAL_TAX        ,    /*농어촌특별세         */   ');
      Sql.Add('             SUM(tys_EXEMPT      )       tys_EXEMPT           ,    /*비과세               */   ');
      Sql.Add('             SUM(tys_TEACH_MN    )       tys_TEACH_MN         ,    /*교원공제금           */   ');
      Sql.Add('             SUM(tys_TEACH_LND   )       tys_TEACH_LND        ,    /*교원공제대출         */   ');
      Sql.Add('             SUM(tys_NPEN_MONY   )       tys_NPEN_MONY        ,    /*국민연금             */   ');
      Sql.Add('             SUM(tys_CAREINS_MN  )       tys_CAREINS_MN       ,    /*의료보험료           */   ');
      Sql.Add('             SUM(tys_VILBNK_RPY  )       tys_VILBNK_RPY       ,    /*마을금고상환         */   ');
      Sql.Add('             SUM(tys_UNFEE_DED   )       tys_UNFEE_DED        ,    /*노조회비             */   ');
      Sql.Add('             SUM(tys_DON_DED     )       tys_DON_DED          ,    /*기숙사비             */   ');
      Sql.Add('             SUM(tys_LFUND_DED   )       tys_LFUND_DED        ,    /*장기발전기금         */   ');
      Sql.Add('             SUM(tys_ASCN_DED    )       tys_ASCN_DED         ,    /*간호협회비           */   ');
      Sql.Add('             SUM(tys_HAMSU_DED   )       tys_HAMSU_DED        ,    /*함수회비             */   ');
      Sql.Add('             SUM(tys_PARKI_DED   )       tys_PARKI_DED        ,    /*주차요금             */   ');
      Sql.Add('             SUM(tys_BNKLN_DED   )       tys_BNKLN_DED        ,    /*은행대출상환         */   ');
      Sql.Add('             SUM(tys_DONAT_MONY  )       tys_DONAT_MONY       ,    /*기부금               */   ');
      Sql.Add('             SUM(tys_OTH_TENNIS  )       tys_OTH_TENNIS       ,    /*기타테니스           */   ');
      Sql.Add('             SUM(tys_OTH_DR      )       tys_OTH_DR           ,    /*기타의국             */   ');
      Sql.Add('             SUM(tys_OTH_INLAB   )       tys_OTH_INLAB        ,    /*기타내과임상         */   ');
      Sql.Add('             SUM(tys_OTH_D_MN1   )       tys_OTH_D_MN1        ,    /*기타공제금액1        */   ');
      Sql.Add('             SUM(tys_OTH_D_MN2   )       tys_OTH_D_MN2        ,    /*기타공제금액2        */   ');
      Sql.Add('             SUM(tys_DEPOSIT     )       tys_DEPOSIT          ,    /*정산예치금           */   ');
      Sql.Add('             SUM(tys_BOOK_MAGA   )       tys_BOOK_MAGA        ,    /*도서잡지대           */   ');
      Sql.Add('             SUM(tys_EMP_INS     )       tys_EMP_INS          ,    /*고용보험             */   ');
      Sql.Add('             SUM(tys_INDI_INS    )       tys_INDI_INS         ,    /*산재보험             */   ');
      Sql.Add('             SUM(tys_D_MONY_SUM  )       tys_D_MONY_SUM       ,    /*공제액계             */   ');
      Sql.Add('             SUM(tys_PY_T_SUM    )       tys_PY_T_SUM         ,    /*급여총액             */   ');
      Sql.Add('             SUM(tys_NETINCOM    )       tys_NETINCOM         ,    /*실수령액             */   ');
      Sql.Add('             SUM(tys_CREDIT_FS   )       tys_CREDIT_FS        ,    /*채권가압류           */   ');
      Sql.Add('             SUM(tys_ONWTCH_MN   )       tys_ONWTCH_MN        ,    /*당직비               */   ');
      Sql.Add('             SUM(tys_TVAC_BON    )       tys_TVAC_BON         ,    /*명절휴가비           */   ');
      Sql.Add('             SUM(tys_RSRCH_ALW   )       tys_RSRCH_ALW        ,    /*연구보조비           */   ');
      Sql.Add('             SUM(tys_NT_TEACH_S  )       tys_NT_TEACH_S       ,    /*국고교원보조         */   ');
      Sql.Add('             SUM(tys_FX_EDU_S    )       tys_FX_EDU_S         ,    /*정액교육지원비       */   ');
      Sql.Add('             SUM(tys_TEXT_RSRCH  )       tys_TEXT_RSRCH       ,    /*교재연구비           */   ');
      Sql.Add('             SUM(tys_PROF_RSRCH  )       tys_PROF_RSRCH       ,    /*교수직연구비         */   ');
      Sql.Add('             SUM(tys_PROF_DENBN  )       tys_PROF_DENBN       ,    /*교수직치과성과급     */   ');
      Sql.Add('             SUM(tys_TVAC_WKALW  )       tys_TVAC_WKALW       ,    /*명절근무수당         */   ');
      Sql.Add('             SUM(tys_SP_C_ALW    )       tys_SP_C_ALW         ,    /*별정직책수당         */   ');
      Sql.Add('             SUM(tys_SP_P_ALW    )       tys_SP_P_ALW         ,    /*별정업무보조수당     */   ');
      Sql.Add('             SUM(tys_SP_E_ALW    )       tys_SP_E_ALW         ,    /*별정전문직수당       */   ');
      Sql.Add('             SUM(tys_NPEN_DCSN    )      tys_NPEN_DCSN         ,    /*별정전문직수당       */   ');
      Sql.Add('             SUM(tys_NORMAL_SAL  )       tys_NORMAL_SAL      FROM (      /*통상임금             */   ');

      Sql.Add('   SELECT    A.ID               tad_ID               ,    /*개인번호        */  ');
      Sql.Add('             A.JOBTYPE_CD       tad_JOBTYPE_CD       ,    /*직종코드        */  ');
      Sql.Add('             A.JOBTYPE1_CD      tad_JOBTYPE1_CD      ,    /*대분직종-파트   */  ');
      Sql.Add('             A.SSN              tad_SSN              ,    /*주민번호        */  ');
      Sql.Add('             A.SPSE             tad_SPSE             ,    /* 배우자         */  ');
      Sql.Add('             A.DTAX_SPRT        tad_DTAX_SPRT        ,    /* 세공제부양가족 */  ');
      Sql.Add('             A.SPRT             tad_SPRT             ,    /* 부양가족       */  ');
      Sql.Add('             A.ROLD_SPRT        tad_ROLD_SPRT        ,    /* 경로부양       */  ');
      Sql.Add('             A.ROLD_SPRT2       tad_ROLD_SPRT2       ,    /* 경로부양       */  ');
      Sql.Add('             A.CRIPPLE          tad_CRIPPLE          ,    /* 장애자         */  ');
      Sql.Add('             A.F_HUSEH          tad_F_HUSEH          ,    /* 여자세대주     */  ');
      Sql.Add('             A.BRNGUP           tad_BRNGUP           ,    /* 자녀양육       */  ');
      Sql.Add('             A.WOMAN_D_CLS      tad_WOMAN_D_CLS      ,    /* 부녀자공제     */  ');
      Sql.Add('             SUM(B.PYMT_HUND   )     tys_PYMT_HUND        ,    /*본봉100%             */   ');
      Sql.Add('             SUM(B.PYMT_BON    )       tys_PYMT_BON         ,    /*본봉                 */   ');
      Sql.Add('             SUM(B.DUTY_ALW    )       tys_DUTY_ALW         ,    /*직책수당             */   ');
      Sql.Add('             SUM(B.JOB_ALW     )       tys_JOB_ALW          ,    /*직무수당             */   ');
      Sql.Add('             SUM(B.TRT_ALW     )       tys_TRT_ALW          ,    /*진료수당             */   ');
      Sql.Add('             SUM(B.PRTRT_ALW   )       tys_PRTRT_ALW        ,    /*지정진료수당         */   ');
      Sql.Add('             SUM(B.TECH_ALW    )       tys_TECH_ALW         ,    /*기술수당             */   ');
      Sql.Add('             SUM(B.MNTR_ALW    )       tys_MNTR_ALW         ,    /*출납수당             */   ');
      Sql.Add('             SUM(B.SPEC_ALW    )       tys_SPEC_ALW         ,    /*별정수당             */   ');
      Sql.Add('             SUM(B.AUDT_ALW    )       tys_AUDT_ALW         ,    /*감사수당             */   ');
      Sql.Add('             SUM(B.SEC_ALW     )       tys_SEC_ALW          ,    /*비서수당             */   ');
      Sql.Add('             SUM(B.LDR_ALW     )       tys_LDR_ALW          ,    /*반장수당             */   ');
      Sql.Add('             SUM(B.FXMN_ALW    )       tys_FXMN_ALW         ,    /*정액수당             */   ');
      Sql.Add('             SUM(B.LTERM_ALW   )       tys_LTERM_ALW        ,    /*장기근속수당         */   ');
      Sql.Add('             SUM(B.LVSPRT_ALW  )       tys_LVSPRT_ALW       ,    /*가계보조수당         */   ');
      Sql.Add('             SUM(B.MEAL_SPRT_M )       tys_MEAL_SPRT_M      ,    /*급식보조비           */   ');
      Sql.Add('             SUM(B.TRAF_SPRT_M )       tys_TRAF_SPRT_M      ,    /*교통보조비           */   ');
      Sql.Add('             SUM(B.FAMLY_ALW   )       tys_FAMLY_ALW        ,    /*가족수당             */   ');
      Sql.Add('             SUM(B.DNGR_ALW    )       tys_DNGR_ALW         ,    /*위험수당             */   ');
      Sql.Add('             SUM(B.DWOO_ALW    )       tys_DWOO_ALW         ,    /*대우수당             */   ');
      Sql.Add('             SUM(B.OTH1_ALW    )       tys_OTH1_ALW         ,    /*기타수당1            */   ');
      Sql.Add('             SUM(B.OTH2_ALW    )       tys_OTH2_ALW         ,    /*기타수당2            */   ');
      Sql.Add('             SUM(B.OTH3_ALW    )       tys_OTH3_ALW         ,    /*기타수당3            */   ');
      Sql.Add('             SUM(B.OTHER_PY1   )       tys_OTHER_PY1        ,    /*기타지급1            */   ');
      Sql.Add('             SUM(B.OTHER_PY2   )       tys_OTHER_PY2        ,    /*기타지급2            */   ');
      Sql.Add('             SUM(B.TEEN_FEE    )       tys_TEEN_FEE         ,    /*중고학자금           */   ');
      Sql.Add('             SUM(B.UNIV_SPRT   )       tys_UNIV_SPRT        ,    /*대학학비보조         */   ');
      Sql.Add('             SUM(B.PRMT_ALW    )       tys_PRMT_ALW         ,    /*업무보조비           */   ');
      Sql.Add('             SUM(B.HOLI_ALW    )       tys_HOLI_ALW         ,    /*휴일근무수당         */   ');
      Sql.Add('             SUM(B.OT_ALW      )       tys_OT_ALW           ,    /*시간외수당           */   ');
      Sql.Add('             SUM(B.NGT_ALW     )       tys_NGT_ALW          ,    /*야간근무수당         */   ');
      Sql.Add('             SUM(B.NNGT_ALW    )       tys_NNGT_ALW         ,    /*통상야근수당         */   ');
      Sql.Add('             SUM(B.PTM_PTMPY   )       tys_PTM_PTMPY        ,    /*시간제시간급         */   ');
      Sql.Add('             SUM(B.PTM_OTPY    )       tys_PTM_OTPY         ,    /*시간제ＯＴ수당       */   ');
      Sql.Add('             SUM(B.BNS         )       tys_BNS              ,    /*상여금               */   ');
      Sql.Add('             SUM(B.SPC_BNS     )       tys_SPC_BNS          ,    /*특별상여금           */   ');
      Sql.Add('             SUM(B.PTRAIN_MN   )       tys_PTRAIN_MN        ,    /*체력단련비           */   ');
      Sql.Add('             SUM(B.ATT_ALW     )       tys_ATT_ALW          ,    /*정근수당             */   ');
      Sql.Add('             SUM(B.INCNTIV     )       tys_INCNTIV          ,    /*성과급               */   ');
      Sql.Add('             SUM(B.NOREST_ALW  )       tys_NOREST_ALW       ,    /*연월차수당           */   ');
      Sql.Add('             SUM(B.PY_GATAX    )       tys_PY_GATAX         ,    /*급여갑근세           */   ');
      Sql.Add('             SUM(B.PY_TAX_D    )       tys_PY_TAX_D         ,    /*급여세액공제         */   ');
      Sql.Add('             SUM(B.PY_FUND_MN  )       tys_PY_FUND_MN       ,    /*급여기금출연금       */   ');
      Sql.Add('             SUM(B.PY_GATAX_C  )       tys_PY_GATAX_C       ,    /*갑근세징수액         */   ');
      Sql.Add('             SUM(B.PY_RES_TAX  )       tys_PY_RES_TAX       ,    /*급여주민세           */   ');
      Sql.Add('             SUM(B.BNS_GATAX   )       tys_BNS_GATAX        ,    /*상여갑근세           */   ');
      Sql.Add('             SUM(B.BNS_TAX_D   )       tys_BNS_TAX_D        ,    /*상여세액공제         */   ');
      Sql.Add('             SUM(B.BNS_FUND_MN )       tys_BNS_FUND_MN      ,    /*상여기금출연         */   ');
      Sql.Add('             SUM(B.BNS_GATAX_C )       tys_BNS_GATAX_C      ,    /*상여갑근세징수       */   ');
      Sql.Add('             SUM(B.BNS_RES_TAX )       tys_BNS_RES_TAX      ,    /*상여주민세           */   ');
      Sql.Add('             SUM(B.JAEH_SVG    )       tys_JAEH_SVG         ,    /*재형저축             */   ');
      Sql.Add('             SUM(B.WKER_SVG    )       tys_WKER_SVG         ,    /*근로자장기저축       */   ');
      Sql.Add('             SUM(B.RURAL_TAX   )       tys_RURAL_TAX        ,    /*농어촌특별세         */   ');
      Sql.Add('             SUM(B.EXEMPT      )       tys_EXEMPT           ,    /*비과세               */   ');
      Sql.Add('             SUM(B.TEACH_MN    )       tys_TEACH_MN         ,    /*교원공제금           */   ');
      Sql.Add('             SUM(B.TEACH_LND   )       tys_TEACH_LND        ,    /*교원공제대출         */   ');
      Sql.Add('             SUM(B.NPEN_MONY   )       tys_NPEN_MONY        ,    /*국민연금             */   ');
      Sql.Add('             SUM(B.CAREINS_MN  )       tys_CAREINS_MN       ,    /*의료보험료           */   ');
      Sql.Add('             SUM(B.VILBNK_RPY  )       tys_VILBNK_RPY       ,    /*마을금고상환         */   ');
      Sql.Add('             SUM(B.UNFEE_DED   )       tys_UNFEE_DED        ,    /*노조회비             */   ');
      Sql.Add('             SUM(B.DON_DED     )       tys_DON_DED          ,    /*기숙사비             */   ');
      Sql.Add('             SUM(B.LFUND_DED   )       tys_LFUND_DED        ,    /*장기발전기금         */   ');
      Sql.Add('             SUM(B.ASCN_DED    )       tys_ASCN_DED         ,    /*간호협회비           */   ');
      Sql.Add('             SUM(B.HAMSU_DED   )       tys_HAMSU_DED        ,    /*함수회비             */   ');
      Sql.Add('             SUM(B.PARKI_DED   )       tys_PARKI_DED        ,    /*주차요금             */   ');
      Sql.Add('             SUM(B.BNKLN_DED   )       tys_BNKLN_DED        ,    /*은행대출상환         */   ');
      Sql.Add('             SUM(B.DONAT_MONY  )       tys_DONAT_MONY       ,    /*기부금               */   ');
      Sql.Add('             SUM(B.OTH_TENNIS  )       tys_OTH_TENNIS       ,    /*기타테니스           */   ');
      Sql.Add('             SUM(B.OTH_DR      )       tys_OTH_DR           ,    /*기타의국             */   ');
      Sql.Add('             SUM(B.OTH_INLAB   )       tys_OTH_INLAB        ,    /*기타내과임상         */   ');
      Sql.Add('             SUM(B.OTH_D_MN1   )       tys_OTH_D_MN1        ,    /*기타공제금액1        */   ');
      Sql.Add('             SUM(B.OTH_D_MN2   )       tys_OTH_D_MN2        ,    /*기타공제금액2        */   ');
      Sql.Add('             SUM(B.DEPOSIT     )       tys_DEPOSIT          ,    /*정산예치금           */   ');
      Sql.Add('             SUM(B.BOOK_MAGA   )       tys_BOOK_MAGA        ,    /*도서잡지대           */   ');
      Sql.Add('             SUM(B.EMP_INS     )       tys_EMP_INS          ,    /*고용보험             */   ');
      Sql.Add('             SUM(B.INDI_INS    )       tys_INDI_INS         ,    /*산재보험             */   ');
      Sql.Add('             SUM(B.D_MONY_SUM  )       tys_D_MONY_SUM       ,    /*공제액계             */   ');
      Sql.Add('             SUM(B.PY_T_SUM    )       tys_PY_T_SUM         ,    /*급여총액             */   ');
      Sql.Add('             SUM(B.NETINCOM    )       tys_NETINCOM         ,    /*실수령액             */   ');
      Sql.Add('             SUM(B.CREDIT_FS   )       tys_CREDIT_FS        ,    /*채권가압류           */   ');
      Sql.Add('             SUM(B.ONWTCH_MN   )       tys_ONWTCH_MN        ,    /*당직비               */   ');
      Sql.Add('             SUM(B.TVAC_BON    )       tys_TVAC_BON         ,    /*명절휴가비           */   ');
      Sql.Add('             SUM(B.RSRCH_ALW   )       tys_RSRCH_ALW        ,    /*연구보조비           */   ');
      Sql.Add('             SUM(B.NT_TEACH_S  )       tys_NT_TEACH_S       ,    /*국고교원보조         */   ');
      Sql.Add('             SUM(B.FX_EDU_S    )       tys_FX_EDU_S         ,    /*정액교육지원비       */   ');
      Sql.Add('             SUM(B.TEXT_RSRCH  )       tys_TEXT_RSRCH       ,    /*교재연구비           */   ');
      Sql.Add('             SUM(B.PROF_RSRCH  )       tys_PROF_RSRCH       ,    /*교수직연구비         */   ');
      Sql.Add('             SUM(B.PROF_DENBN  )       tys_PROF_DENBN       ,    /*교수직치과성과급     */   ');
      Sql.Add('             SUM(B.TVAC_WKALW  )       tys_TVAC_WKALW       ,    /*명절근무수당         */   ');
      Sql.Add('             SUM(B.SP_C_ALW    )       tys_SP_C_ALW         ,    /*별정직책수당         */   ');
      Sql.Add('             SUM(B.SP_P_ALW    )       tys_SP_P_ALW         ,    /*별정업무보조수당     */   ');
      Sql.Add('             SUM(B.SP_E_ALW    )       tys_SP_E_ALW         ,    /*별정전문직수당       */   ');
      Sql.Add('             SUM(B.NPEN_DCSN   )       tys_NPEN_DCSN        ,    /*연차보전      */   ');
      Sql.Add('             SUM(B.NORMAL_SAL  )       tys_NORMAL_SAL            /*통상임금             */   ');
      if Trim(JOBTYPE1_CD) <> '4' then
      begin
         Sql.Add('   FROM  GBYRADJT A, GBMOSALT B                    ');
         Sql.Add('   WHERE  SUBSTRING(B.PY_DT,1,4) = SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)   ');
      end
      else
      begin
         Sql.Add('   FROM  GBYRADJT A, GBMOSALT B                    ');
         Sql.Add('   WHERE  B.PY_DT  BETWEEN SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)||''0201'' AND  ' +
            Quotedstr(Next_year) + '  ');
      end;
      if Trim(JOBTYPE1_CD) <> '' then
         Sql.Add('     AND  B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''', B.JOBTYPE1_CD ) ');
      if Trim(ID_CALC) <> '' then
         Sql.Add('     AND  B.ID = ISNULL(' + '''' + Trim(ID_CALC) + ''', B.ID ) ');
      Sql.Add('     AND  A.ADJMT_DT = ' + '''' + Trim(ADJ_DT) + '''    ');
      Sql.Add('     AND  A.ID = B.ID                     ');
      Sql.Add('  GROUP BY A.ID,A.JOBTYPE_CD,A.JOBTYPE1_CD,A.SSN,A.SPSE,A.DTAX_SPRT,A.SPRT,A.ROLD_SPRT, ');
      Sql.Add('           A.ROLD_SPRT2,A.CRIPPLE,A.F_HUSEH,A.BRNGUP,A.WOMAN_D_CLS ');
      if Trim(JOBTYPE1_CD) = '4' then
      begin
         Sql.Add('   union all  ');
         Sql.Add('   SELECT    A.ID               tad_ID               ,    /*개인번호        */  ');
         Sql.Add('             A.JOBTYPE_CD       tad_JOBTYPE_CD       ,    /*직종코드        */  ');
         Sql.Add('             A.JOBTYPE1_CD      tad_JOBTYPE1_CD      ,    /*대분직종-파트   */  ');
         Sql.Add('             A.SSN              tad_SSN              ,    /*주민번호        */  ');
         Sql.Add('             A.SPSE             tad_SPSE             ,    /* 배우자         */  ');
         Sql.Add('             A.DTAX_SPRT        tad_DTAX_SPRT        ,    /* 세공제부양가족 */  ');
         Sql.Add('             A.SPRT             tad_SPRT             ,    /* 부양가족       */  ');
         Sql.Add('             A.ROLD_SPRT        tad_ROLD_SPRT        ,    /* 경로부양       */  ');
         Sql.Add('             A.ROLD_SPRT2       tad_ROLD_SPRT2       ,    /* 경로부양       */  ');
         Sql.Add('             A.CRIPPLE          tad_CRIPPLE          ,    /* 장애자         */  ');
         Sql.Add('             A.F_HUSEH          tad_F_HUSEH          ,    /* 여자세대주     */  ');
         Sql.Add('             A.BRNGUP           tad_BRNGUP           ,    /* 자녀양육       */  ');
         Sql.Add('             A.WOMAN_D_CLS      tad_WOMAN_D_CLS      ,    /* 부녀자공제     */  ');
         Sql.Add('             0       tys_PYMT_HUND        ,    /*본봉100%             */   ');
         Sql.Add('             0       tys_PYMT_BON         ,    /*본봉                 */   ');
         Sql.Add('             0       tys_DUTY_ALW         ,    /*직책수당             */   ');
         Sql.Add('             0       tys_JOB_ALW          ,    /*직무수당             */   ');
         Sql.Add('             0       tys_TRT_ALW          ,    /*진료수당             */   ');
         Sql.Add('             0       tys_PRTRT_ALW        ,    /*지정진료수당         */   ');
         Sql.Add('             0       tys_TECH_ALW         ,    /*기술수당             */   ');
         Sql.Add('             0       tys_MNTR_ALW         ,    /*출납수당             */   ');
         Sql.Add('             0       tys_SPEC_ALW         ,    /*별정수당             */   ');
         Sql.Add('             0       tys_AUDT_ALW         ,    /*감사수당             */   ');
         Sql.Add('             0       tys_SEC_ALW          ,    /*비서수당             */   ');
         Sql.Add('             0       tys_LDR_ALW          ,    /*반장수당             */   ');
         Sql.Add('             0       tys_FXMN_ALW         ,    /*정액수당             */   ');
         Sql.Add('             0       tys_LTERM_ALW        ,    /*장기근속수당         */   ');
         Sql.Add('             0       tys_LVSPRT_ALW       ,    /*가계보조수당         */   ');
         Sql.Add('             0       tys_MEAL_SPRT_M      ,    /*급식보조비           */   ');
         Sql.Add('             0       tys_TRAF_SPRT_M      ,    /*교통보조비           */   ');
         Sql.Add('             0       tys_FAMLY_ALW        ,    /*가족수당             */   ');
         Sql.Add('             0       tys_DNGR_ALW         ,    /*위험수당             */   ');
         Sql.Add('             0       tys_DWOO_ALW         ,    /*대우수당             */   ');
         Sql.Add('             0       tys_OTH1_ALW         ,    /*기타수당1            */   ');
         Sql.Add('             0       tys_OTH2_ALW         ,    /*기타수당2            */   ');
         Sql.Add('             0       tys_OTH3_ALW         ,    /*기타수당3            */   ');
         Sql.Add('             0       tys_OTHER_PY1        ,    /*기타지급1            */   ');
         Sql.Add('             0       tys_OTHER_PY2        ,    /*기타지급2            */   ');
         Sql.Add('             0       tys_TEEN_FEE         ,    /*중고학자금           */   ');
         Sql.Add('             0       tys_UNIV_SPRT        ,    /*대학학비보조         */   ');
         Sql.Add('             0       tys_PRMT_ALW         ,    /*업무보조비           */   ');
         Sql.Add('             0       tys_HOLI_ALW         ,    /*휴일근무수당         */   ');
         Sql.Add('             0       tys_OT_ALW           ,    /*시간외수당           */   ');
         Sql.Add('             0       tys_NGT_ALW          ,    /*야간근무수당         */   ');
         Sql.Add('             0       tys_NNGT_ALW         ,    /*통상야근수당         */   ');
         Sql.Add('             0       tys_PTM_PTMPY        ,    /*시간제시간급         */   ');
         Sql.Add('             0       tys_PTM_OTPY         ,    /*시간제ＯＴ수당       */   ');
         Sql.Add('             0       tys_BNS              ,    /*상여금               */   ');
         Sql.Add('             0       tys_SPC_BNS          ,    /*특별상여금           */   ');
         Sql.Add('             0       tys_PTRAIN_MN        ,    /*체력단련비           */   ');
         Sql.Add('             0       tys_ATT_ALW          ,    /*정근수당             */   ');
         Sql.Add('             0       tys_INCNTIV          ,    /*성과급               */   ');
         Sql.Add('             SUM(NOREST_ALW)       tys_NOREST_ALW       ,    /*연월차수당           */   ');
         Sql.Add('             0       tys_PY_GATAX         ,    /*급여갑근세           */   ');
         Sql.Add('             0       tys_PY_TAX_D         ,    /*급여세액공제         */   ');
         Sql.Add('             0       tys_PY_FUND_MN       ,    /*급여기금출연금       */   ');
         Sql.Add('             0       tys_PY_GATAX_C       ,    /*갑근세징수액         */   ');
         Sql.Add('             0       tys_PY_RES_TAX       ,    /*급여주민세           */   ');
         Sql.Add('             0       tys_BNS_GATAX        ,    /*상여갑근세           */   ');
         Sql.Add('             0       tys_BNS_TAX_D        ,    /*상여세액공제         */   ');
         Sql.Add('             0       tys_BNS_FUND_MN      ,    /*상여기금출연         */   ');
         Sql.Add('             0       tys_BNS_GATAX_C      ,    /*상여갑근세징수       */   ');
         Sql.Add('             0       tys_BNS_RES_TAX      ,    /*상여주민세           */   ');
         Sql.Add('             0       tys_JAEH_SVG         ,    /*재형저축             */   ');
         Sql.Add('             0       tys_WKER_SVG         ,    /*근로자장기저축       */   ');
         Sql.Add('             0       tys_RURAL_TAX        ,    /*농어촌특별세         */   ');
         Sql.Add('             0       tys_EXEMPT           ,    /*비과세               */   ');
         Sql.Add('             0       tys_TEACH_MN         ,    /*교원공제금           */   ');
         Sql.Add('             0       tys_TEACH_LND        ,    /*교원공제대출         */   ');
         Sql.Add('             0       tys_NPEN_MONY        ,    /*국민연금             */   ');
         Sql.Add('             0       tys_CAREINS_MN       ,    /*의료보험료           */   ');
         Sql.Add('             0       tys_VILBNK_RPY       ,    /*마을금고상환         */   ');
         Sql.Add('             0       tys_UNFEE_DED        ,    /*노조회비             */   ');
         Sql.Add('             0       tys_DON_DED          ,    /*기숙사비             */   ');
         Sql.Add('             0       tys_LFUND_DED        ,    /*장기발전기금         */   ');
         Sql.Add('             0       tys_ASCN_DED         ,    /*간호협회비           */   ');
         Sql.Add('             0       tys_HAMSU_DED        ,    /*함수회비             */   ');
         Sql.Add('             0       tys_PARKI_DED        ,    /*주차요금             */   ');
         Sql.Add('             0       tys_BNKLN_DED        ,    /*은행대출상환         */   ');
         Sql.Add('             0       tys_DONAT_MONY       ,    /*기부금               */   ');
         Sql.Add('             0       tys_OTH_TENNIS       ,    /*기타테니스           */   ');
         Sql.Add('             0       tys_OTH_DR           ,    /*기타의국             */   ');
         Sql.Add('             0       tys_OTH_INLAB        ,    /*기타내과임상         */   ');
         Sql.Add('             0       tys_OTH_D_MN1        ,    /*기타공제금액1        */   ');
         Sql.Add('             0       tys_OTH_D_MN2        ,    /*기타공제금액2        */   ');
         Sql.Add('             0       tys_DEPOSIT          ,    /*정산예치금           */   ');
         Sql.Add('             0       tys_BOOK_MAGA        ,    /*도서잡지대           */   ');
         Sql.Add('             0       tys_EMP_INS          ,    /*고용보험             */   ');
         Sql.Add('             0       tys_INDI_INS         ,    /*산재보험             */   ');
         Sql.Add('             0       tys_D_MONY_SUM       ,    /*공제액계             */   ');
         Sql.Add('             0       tys_PY_T_SUM         ,    /*급여총액             */   ');
         Sql.Add('             0       tys_NETINCOM         ,    /*실수령액             */   ');
         Sql.Add('             0       tys_CREDIT_FS        ,    /*채권가압류           */   ');
         Sql.Add('             0       tys_ONWTCH_MN        ,    /*당직비               */   ');
         Sql.Add('             0       tys_TVAC_BON         ,    /*명절휴가비           */   ');
         Sql.Add('             0       tys_RSRCH_ALW        ,    /*연구보조비           */   ');
         Sql.Add('             0       tys_NT_TEACH_S       ,    /*국고교원보조         */   ');
         Sql.Add('             0       tys_FX_EDU_S         ,    /*정액교육지원비       */   ');
         Sql.Add('             0       tys_TEXT_RSRCH       ,    /*교재연구비           */   ');
         Sql.Add('             0       tys_PROF_RSRCH       ,    /*교수직연구비         */   ');
         Sql.Add('             0       tys_PROF_DENBN       ,    /*교수직치과성과급     */   ');
         Sql.Add('             0       tys_TVAC_WKALW       ,    /*명절근무수당         */   ');
         Sql.Add('             0       tys_SP_C_ALW         ,    /*별정직책수당         */   ');
         Sql.Add('             0       tys_SP_P_ALW         ,    /*별정업무보조수당     */   ');
         Sql.Add('             0       tys_SP_E_ALW         ,    /*별정전문직수당       */   ');
         Sql.Add('             SUM(B.NPEN_DCSN)  tys_NPEN_DCSN        ,    /*연차보전      */   ');
         Sql.Add('             0       tys_NORMAL_SAL             /*통상임금             */   ');
         Sql.Add('   FROM  GBYRADJT A, GBMOSALT B                    ');
         Sql.Add('   WHERE  B.PY_DT  LIKE SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)||''01%'' ');
         if Trim(JOBTYPE1_CD) <> '' then
            Sql.Add('     AND  B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''', B.JOBTYPE1_CD ) ');
         if Trim(ID_CALC) <> '' then
            Sql.Add('     AND  B.ID = ISNULL(' + '''' + Trim(ID_CALC) + ''', B.ID ) ');
         Sql.Add('     AND  A.ADJMT_DT = ' + '''' + Trim(ADJ_DT) + '''    ');
         Sql.Add('     AND  A.ID = B.ID                     ');
         Sql.Add('  GROUP BY A.ID,A.JOBTYPE_CD,A.JOBTYPE1_CD,A.SSN,A.SPSE,A.DTAX_SPRT,A.SPRT,A.ROLD_SPRT, ');
         Sql.Add('           A.ROLD_SPRT2,A.CRIPPLE,A.F_HUSEH,A.BRNGUP,A.WOMAN_D_CLS ');
      end;
      Sql.Add('   ) GG  GROUP BY tad_ID,tad_JOBTYPE_CD,tad_JOBTYPE1_CD,tad_SSN,tad_SPSE,tad_DTAX_SPRT,tad_SPRT,tad_ROLD_SPRT, ');
      Sql.Add('              tad_ROLD_SPRT2,tad_CRIPPLE,tad_F_HUSEH,tad_BRNGUP,tad_WOMAN_D_CLS ');
      SQLWriter(Query1);
      m_Memo.Text := '';
      m_Memo.Text := Sql.Text;
      Open;
   end;
   if Query1.RecordCount > 0 then
   begin
      with Query1 do
      begin
         Query1.First;
         while not Query1.eof do
         begin
            clear_adj_all_variables; /// 모든 변수 초기화.....

            tad_ID := FieldByName('tad_ID').AsString;
            tad_JOBTYPE_CD := FieldByName('tad_JOBTYPE_CD').AsString;
            tad_JOBTYPE1_CD := FieldByName('tad_JOBTYPE1_CD').AsString;
            tad_SSN := FieldByName('tad_SSN').AsString;
            tys_PYMT_HUND := FieldByName('tys_PYMT_HUND').AsInteger;
            tys_PYMT_BON := FieldByName('tys_PYMT_BON').AsInteger;
            tys_DUTY_ALW := FieldByName('tys_DUTY_ALW').AsInteger;
            tys_JOB_ALW := FieldByName('tys_JOB_ALW').AsInteger;
            tys_TRT_ALW := FieldByName('tys_TRT_ALW').AsInteger;
            tys_PRTRT_ALW := FieldByName('tys_PRTRT_ALW').AsInteger;
            tys_TECH_ALW := FieldByName('tys_TECH_ALW').AsInteger;
            tys_MNTR_ALW := FieldByName('tys_MNTR_ALW').AsInteger;
            tys_SPEC_ALW := FieldByName('tys_SPEC_ALW').AsInteger;
            tys_AUDT_ALW := FieldByName('tys_AUDT_ALW').AsInteger;
            tys_SEC_ALW := FieldByName('tys_SEC_ALW').AsInteger;
            tys_LDR_ALW := FieldByName('tys_LDR_ALW').AsInteger;
            tys_FXMN_ALW := FieldByName('tys_FXMN_ALW').AsInteger;
            tys_LTERM_ALW := FieldByName('tys_LTERM_ALW').AsInteger;
            tys_LVSPRT_ALW := FieldByName('tys_LVSPRT_ALW').AsInteger;
            tys_MEAL_SPRT_M := FieldByName('tys_MEAL_SPRT_M').AsInteger;
            tys_TRAF_SPRT_M := FieldByName('tys_TRAF_SPRT_M').AsInteger;
            tys_FAMLY_ALW := FieldByName('tys_FAMLY_ALW').AsInteger;
            tys_DNGR_ALW := FieldByName('tys_DNGR_ALW').AsInteger;
            tys_DWOO_ALW := FieldByName('tys_DWOO_ALW').AsInteger;
            tys_OTH1_ALW := FieldByName('tys_OTH1_ALW').AsInteger;
            tys_OTH2_ALW := FieldByName('tys_OTH2_ALW').AsInteger;
            tys_OTH3_ALW := FieldByName('tys_OTH3_ALW').AsInteger;
            tys_OTHER_PY1 := FieldByName('tys_OTHER_PY1').AsInteger;
            tys_OTHER_PY2 := FieldByName('tys_OTHER_PY2').AsInteger;
            tys_TEEN_FEE := FieldByName('tys_TEEN_FEE').AsInteger;
            tys_UNIV_SPRT := FieldByName('tys_UNIV_SPRT').AsInteger;
            tys_PRMT_ALW := FieldByName('tys_PRMT_ALW').AsInteger;
            tys_HOLI_ALW := FieldByName('tys_HOLI_ALW').AsInteger;
            tys_OT_ALW := FieldByName('tys_OT_ALW').AsInteger;
            tys_NGT_ALW := FieldByName('tys_NGT_ALW').AsInteger;
            tys_NNGT_ALW := FieldByName('tys_NNGT_ALW').AsInteger;
            tys_PTM_PTMPY := FieldByName('tys_PTM_PTMPY').AsInteger;
            tys_PTM_OTPY := FieldByName('tys_PTM_OTPY').AsInteger;
            tys_BNS := FieldByName('tys_BNS').AsInteger;
            tys_SPC_BNS := FieldByName('tys_SPC_BNS').AsInteger;
            tys_PTRAIN_MN := FieldByName('tys_PTRAIN_MN').AsInteger;
            tys_ATT_ALW := FieldByName('tys_ATT_ALW').AsInteger;
            tys_INCNTIV := FieldByName('tys_INCNTIV').AsInteger;
            tys_NOREST_ALW := FieldByName('tys_NOREST_ALW').AsInteger;
            tys_PY_GATAX := FieldByName('tys_PY_GATAX').AsInteger;
            tys_PY_TAX_D := FieldByName('tys_PY_TAX_D').AsInteger;
            tys_PY_FUND_MN := FieldByName('tys_PY_FUND_MN').AsInteger;
            tys_PY_GATAX_C := FieldByName('tys_PY_GATAX_C').AsInteger;
            tys_PY_RES_TAX := FieldByName('tys_PY_RES_TAX').AsInteger;
            tys_BNS_GATAX := FieldByName('tys_BNS_GATAX').AsInteger;
            tys_BNS_TAX_D := FieldByName('tys_BNS_TAX_D').AsInteger;
            tys_BNS_FUND_MN := FieldByName('tys_BNS_FUND_MN').AsInteger;
            tys_BNS_GATAX_C := FieldByName('tys_BNS_GATAX_C').AsInteger;
            tys_BNS_RES_TAX := FieldByName('tys_BNS_RES_TAX').AsInteger;
            tys_JAEH_SVG := FieldByName('tys_JAEH_SVG').AsInteger;
            tys_WKER_SVG := FieldByName('tys_WKER_SVG').AsInteger;
            tys_RURAL_TAX := FieldByName('tys_RURAL_TAX').AsInteger;
            tys_EXEMPT := FieldByName('tys_EXEMPT').AsInteger;
            tys_TEACH_MN := FieldByName('tys_TEACH_MN').AsInteger;
            tys_TEACH_LND := FieldByName('tys_TEACH_LND').AsInteger;
            tys_NPEN_MONY := FieldByName('tys_NPEN_MONY').AsInteger;
            tys_CAREINS_MN := FieldByName('tys_CAREINS_MN').AsInteger;
            tys_VILBNK_RPY := FieldByName('tys_VILBNK_RPY').AsInteger;
            tys_UNFEE_DED := FieldByName('tys_UNFEE_DED').AsInteger;
            tys_DON_DED := FieldByName('tys_DON_DED').AsInteger;
            tys_LFUND_DED := FieldByName('tys_LFUND_DED').AsInteger;
            tys_ASCN_DED := FieldByName('tys_ASCN_DED').AsInteger;
            tys_HAMSU_DED := FieldByName('tys_HAMSU_DED').AsInteger;
            tys_PARKI_DED := FieldByName('tys_PARKI_DED').AsInteger;
            tys_BNKLN_DED := FieldByName('tys_BNKLN_DED').AsInteger;
            tys_DONAT_MONY := FieldByName('tys_DONAT_MONY').AsInteger;
            tys_OTH_TENNIS := FieldByName('tys_OTH_TENNIS').AsInteger;
            tys_OTH_DR := FieldByName('tys_OTH_DR').AsInteger;
            tys_OTH_INLAB := FieldByName('tys_OTH_INLAB').AsInteger;
            tys_OTH_D_MN1 := FieldByName('tys_OTH_D_MN1').AsInteger;
            tys_OTH_D_MN2 := FieldByName('tys_OTH_D_MN2').AsInteger;
            tys_DEPOSIT := FieldByName('tys_DEPOSIT').AsInteger;
            tys_BOOK_MAGA := FieldByName('tys_BOOK_MAGA').AsInteger;
            tys_EMP_INS := FieldByName('tys_EMP_INS').AsInteger;
            tys_INDI_INS := FieldByName('tys_INDI_INS').AsInteger;
            tys_D_MONY_SUM := FieldByName('tys_D_MONY_SUM').AsInteger;
            tys_PY_T_SUM := FieldByName('tys_PY_T_SUM').AsInteger;
            tys_NETINCOM := FieldByName('tys_NETINCOM').AsInteger;
            tys_CREDIT_FS := FieldByName('tys_CREDIT_FS').AsInteger;
            tys_ONWTCH_MN := FieldByName('tys_ONWTCH_MN').AsInteger;
            tys_TVAC_BON := FieldByName('tys_TVAC_BON').AsInteger;
            tys_RSRCH_ALW := FieldByName('tys_RSRCH_ALW').AsInteger;
            tys_NT_TEACH_S := FieldByName('tys_NT_TEACH_S').AsInteger;
            tys_FX_EDU_S := FieldByName('tys_FX_EDU_S').AsInteger;
            tys_TEXT_RSRCH := FieldByName('tys_TEXT_RSRCH').AsInteger;
            tys_PROF_RSRCH := FieldByName('tys_PROF_RSRCH').AsInteger;
            tys_PROF_DENBN := FieldByName('tys_PROF_DENBN').AsInteger;
            tys_TVAC_WKALW := FieldByName('tys_TVAC_WKALW').AsInteger;
            tys_SP_C_ALW := FieldByName('tys_SP_C_ALW').AsInteger;
            tys_SP_P_ALW := FieldByName('tys_SP_P_ALW').AsInteger;
            tys_SP_E_ALW := FieldByName('tys_SP_E_ALW').AsInteger;
            tys_NORMAL_SAL := FieldByName('tys_NORMAL_SAL').AsInteger;
            tys_NPEN_DCSN := FieldByName('tys_NPEN_DCSN').AsInteger;
            //tys_LECT_MONY := FieldByName('tys_LECT_MONY').AsInteger;

            fn_calc_adj; ///* 연말정산 계산                        */

            if (fn_update_adj = False) then ///*계산내역 저장. 실패값은 + 시킨다.*/
            begin
               fail_cnt := fail_cnt + 1;
            end;
            Query1.Next;
         end;
      end; //with
   end;
   Result := fail_cnt;
end;

{/*----------------------------------------------------------------------------*
 *    연말정산 계산을 한다.                                                   *
 *----------------------------------------------------------------------------*/}

procedure fn_calc_adj;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   i_MEAL_SPRT := 0;
   i_TRAF_SPRT := 0;
   i_NO_TAX := 0;

   ///** 현근무지　상여총액 **/
   if (tad_JOBTYPE_CD = '13') then
   begin
      ///* 직종이 13이면 현근무지 상여총액이 34+36+37 이다. */
      //tad_NOW_B_SUM :=  tys_BNS       +     ///*상여금    (AMT34)  */
      //                  tys_PTRAIN_MN +     ///*체력단련비(AMT36)  */
      //                  tys_OTH1_ALW   +     ///*성과급    (AMT38)  */
      //                  tys_ATT_ALW   ;     ///*정근수당  (AMT37)  */
      tad_NOW_B_SUM := tys_BNS + ///*상여금    (AMT34)  */
      tys_SPC_BNS + ///*특별상여금(AMT35)  */
      tys_PTRAIN_MN + ///*가계지원비(AMT36)  */
      tys_OTH1_ALW + ///*대민지원비    (AMT38)  */
      tys_ATT_ALW + /// 전근수당..
      tys_INCNTIV + //성과급..
      tys_TVAC_BON; ///*명절휴가비(AMT81)  */
   end
   else
   begin
      tad_NOW_B_SUM := tys_BNS + ///*상여금    (AMT34)  */
      tys_SPC_BNS + ///*특별상여금(AMT35)  */
      tys_PTRAIN_MN + ///*가계지원비(AMT36)  */
      tys_OTH1_ALW + ///*대민지원비    (AMT38)  */
      tys_ATT_ALW + /// 전근수당..
      tys_INCNTIV + //성과급..
      tys_TVAC_BON; ///*명절휴가비(AMT81)  */
   end;

   ///* 현근무지　급여총액 => 누적총지급액 - 현근무지 상여총액 */
   //tad_NOW_PY_SUM := tys_PY_T_SUM + tys_NOREST_ALW - tad_NOW_B_SUM;
   // 연차,연차보전 추가..
   if tad_JOBTYPE1_CD = '4' then
      tad_NOW_PY_SUM := (tys_PY_T_SUM + tys_NOREST_ALW + tys_NPEN_DCSN) - tad_NOW_B_SUM
   else
   begin
      tad_NOW_PY_SUM := tys_PY_T_SUM - tad_NOW_B_SUM;
      i_NTMP4 := Return_WONMAN_ALW1(tad_ID, '200501');
      tad_NOW_PY_SUM := tad_NOW_PY_SUM - i_NTMP4;
   end;

   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   Query2.LockType := ltBatchOptimistic;

   ///*  연근무지에 대한 추가 지급금을 현근무지 급여 총액에 합산.... */
   //인정상여 현근무지
   tad_NOW_PY_SUM := tad_NOW_PY_SUM + get_Other_Pay(tad_ID, ADJ_DT, '01');

   tad_NOW_BB_SUM := get_Other_Pay(tad_ID, ADJ_DT, '02');
   //tad_PRE_BB_SUM := get_Other_Pay(tad_ID,ADJ_DT,'11');
   /// * 20050111 추가 작업 완료...  */
   tad_NOW_PY_SUM := tad_NOW_PY_SUM + tad_NOW_BB_SUM;
   //tad_NOW_PY_SUM := tad_NOW_PY_SUM + get_Other_Pay(tad_ID,ADJ_DT);

   ///* 비과세 (차량유지비40만원중 20만원> PY03-AMT(53)     TO      PY06-AMT(9)*/
   ///* 월별급여의 급식보조비 5만원한도, 교통보조비 20만원 한도 비과세

   with Query2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('   SELECT  /*+ rule */     ');
      Sql.Add('           SUBSTRING(PY_DT,1,6)   tmo_PY_DT        ,  /*급여일          */  ');
      Sql.Add('           JOBTYPE_CD             tmo_JOBTYPE_CD   ,  /*직종코드        */  ');
      Sql.Add('           JOBTYPE1_CD            tmo_JOBTYPE1_CD   ,  /*직종코드        */  ');
      Sql.Add('           SUM(MEAL_SPRT_M)       tmo_MEAL_SPRT_M  ,  /*급식보조비      */  ');
      Sql.Add('           SUM(TRAF_SPRT_M)       tmo_TRAF_SPRT_M  ,   /*차량보조비      */  ');
      Sql.Add('           SUM(RSRCH_ALW)         tmo_RSRCH_ALW    ,  /*급식보조비      */  ');
      Sql.Add('           SUM(NT_TEACH_S)        tmo_NT_TEACH_S   ,     /*차량보조비      */  ');
      Sql.Add('           SUM(FX_EDU_S)          tmo_FX_EDU_S     ,  /*급식보조비      */  ');
      Sql.Add('           SUM(ONWTCH_MN)         tmo_ONWTCH_MN    ,  /*급식보조비      */  ');
      Sql.Add('           SUM(TEXT_RSRCH)        tmo_TEXT_RSRCH        /*차량보조비      */  ');
      Sql.Add('   FROM GBMOSALT                               ');
      Sql.Add('   WHERE PY_DT LIKE SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)||''%'' ');
      Sql.Add('     AND ID = ' + '''' + Trim(tad_ID) + '''    ');
      Sql.Add('   GROUP BY SUBSTRING(PY_DT,1,6), JOBTYPE_CD,JOBTYPE1_CD   ');
      m_Memo.Text := '';
      m_Memo.Text := Sql.Text;
      Open;
   end;
   if Query2.RecordCount > 0 then
   begin
      i_TRAF_SPRT := 0;
      while not Query2.Eof do
      begin
         i_MEAL_SPRT := 0;
         tmo_PY_DT := Query2.FieldByName('tmo_PY_DT').AsString;
         tad_JOBTYPE_CD := Query2.FieldByName('tmo_JOBTYPE_CD').AsString;
         tad_JOBTYPE1_CD := Query2.FieldByName('tmo_JOBTYPE1_CD').AsString;
         tmo_MEAL_SPRT_M := Query2.FieldByName('tmo_MEAL_SPRT_M').AsInteger;
         tmo_TRAF_SPRT_M := Query2.FieldByName('tmo_TRAF_SPRT_M').AsInteger;
         tmo_RSRCH_ALW := Query2.FieldByName('tmo_RSRCH_ALW').AsInteger;
         tmo_NT_TEACH_S := Query2.FieldByName('tmo_NT_TEACH_S').AsInteger;
         tmo_FX_EDU_S := Query2.FieldByName('tmo_FX_EDU_S').AsInteger;
         tmo_TEXT_RSRCH := Query2.FieldByName('tmo_TEXT_RSRCH').AsInteger;
         tmo_ONWTCH_MN := Query2.FieldByName('tmo_ONWTCH_MN').AsInteger;
         {
                  //*--- 각종 보조비　소득제외 적용 -------------*/
                  //*- 직종 13 : 임상교수, 23 : 치과임상교수, 80 : 촉탁의사직 -*/
                  if (tad_JOBTYPE_CD = '13') or
                     (tad_JOBTYPE_CD = '23') or
                     (tad_JOBTYPE_CD = '80') then
                  begin
                     i_MEAL_SPRT := i_MEAL_SPRT +
                        tmo_RSRCH_ALW + //*연구보조비    */
                     tmo_NT_TEACH_S + //*국고교원보조  */
                     tmo_FX_EDU_S + //*정액교육지원비*/
                     tmo_TEXT_RSRCH; //*교재연구비    */

                     i_MEAL_SPRT := i_MEAL_SPRT + tmo_MEAL_SPRT_M;
                     //* (각종보조비 + 급식보조비)가 \300,000원 이상자는 30만원까지 소득제외 */
                     if (i_MEAL_SPRT >= 300000) then
                        i_TRAF_SPRT := i_TRAF_SPRT + 300000
                     else
                        i_TRAF_SPRT := i_TRAF_SPRT + i_MEAL_SPRT;
                     //i_MEAL_SPRT := i_MEAL_SPRT - 300000;
                 //* (각종보조비 + 급식보조비)가 \300,000원 이하는 해당 금액까지 소득제외 */
                  end
                  else
                  begin
                     //*--- 급식보조비　소득제외 적용 --------------*/
                     if (tad_JOBTYPE1_CD = '1') or
                        (tad_JOBTYPE1_CD = '2') or
                        (tad_JOBTYPE1_CD = '3') then
                     begin
                        //*  20040914 - 급식보조비　\80,000원까지 비과세 처리  */
                        if (tmo_MEAL_SPRT_M >= 100000) then
                           i_TRAF_SPRT := i_TRAF_SPRT + 100000
                              //*  급식보조비가 \80,000원 이하는 해당 금액까지  */
                        else
                           i_TRAF_SPRT := i_TRAF_SPRT + tmo_MEAL_SPRT_M;
                     end;
                  end;
         }
                        //*  20040914 - 급식보조비　\80,000원까지 비과세 처리  */
         if (tmo_MEAL_SPRT_M >= 100000) then
            i_TRAF_SPRT := i_TRAF_SPRT + 100000
               //*  급식보조비가 \80,000원 이하는 해당 금액까지  */
         else
            i_TRAF_SPRT := i_TRAF_SPRT + tmo_MEAL_SPRT_M;
         i_TRAF_SPRT := i_TRAF_SPRT + tmo_ONWTCH_MN; ///당직비 포함...
         Query2.Next;
      end; ///* end of while- 모든 해당직원의 연말정산을 계산한다. */

      tad_OTH_NTAX := i_TRAF_SPRT; //기타비과세..

      //tad_OTH_NTAX := i_NTMP4 + i_TRAF_SPRT ;     //기타비과세..

      i_OTH_NTAX_1999 := i_MEAL_SPRT1999 + i_TRAF_SPRT1999;

      {/**--------------------------------*
      *    급여총액　재계산　
      *    （급여총액　－　（년월차수당　＋　기타비과세）
      *    （급여총액　－　기타비과세） 96.1.1이후
      *--------------------------------*/}
      tad_NOW_PY_SUM := tad_NOW_PY_SUM - tad_OTH_NTAX;

      {/**--------------------------------*
      *     근로소득　세액공제
      *--------------------------------*
           COMPUTE     PY06-AMT(36)    =    PY03-AMT(41)   +

                                           PY03-AMT(46). ****/ }
      if (tys_PY_TAX_D + tys_BNS_TAX_D) > 0 then
         tad_WK_TAX_D := tys_PY_TAX_D + tys_BNS_TAX_D;

      {/**--------------------------------*
      *    현근무지　징수소득세 ，주민세 ,　농어촌특별세
      *--------------------------------*
           COMPUTE     PY06-AMT(49)    =    PY03-AMT(43)   +
                                            PY03-AMT(48).
           COMPUTE     PY06-AMT(51)    =    PY03-AMT(44)   +
                                            PY03-AMT(49).  ****/}

      tad_NOW_JITAX := Calc_Return_Rex(tad_ID, tad_JOBTYPE1_CD, ADJ_DT, '1');
      tad_NOW_JRTAX := Calc_Return_Rex(tad_ID, tad_JOBTYPE1_CD, ADJ_DT, '2');
      {
            if (tys_PY_GATAX_C + tys_BNS_GATAX_C) > 0 then
               tad_NOW_JITAX := tys_PY_GATAX_C + tys_BNS_GATAX_C;
            if (tys_PY_RES_TAX + tys_BNS_RES_TAX) > 0 then
               tad_NOW_JRTAX := tys_PY_RES_TAX + tys_BNS_RES_TAX;
      }
            /// 교수에 해당하는 사람에 대해서는 1월 급여의 대한 세액을 계산하여 추가 기납부세액으로 한다.
            // 정산다음연도의 1월 직책 + 교통 + 업무보조 + 감정 + 연구보조비 ===> 항목5개의합
            /// 기납부세액 = 정산연도의 기납부세액 + (정산다음연도의 1월급여 세액  - (항목5개의합에 대한 새액))
      i_NTMP1 := 0; // 1월의 5개항목에 대한 금액
      i_NTMP2 := 0; // 1월 급여에 대한 갑근세
      i_NTMP3 := 0; // 1월 급여에 대한 주민세

      /// 교수 포함으로 바뀌었음 겸직,임상 모두 포함이다.
{      //
      if (tad_JOBTYPE1_CD = '3') then
      begin
         //정산다음연도에 대한 갑근세,주민세를 기정산소득세에 포함
         // 급여 내역도 가져오는것으로 한다..
         if tad_JOBTYPE_CD = '23' then
            NextYear_1_Month_Calc_Pay(tad_ID);

         NextYear_1_Month_Calc_Tax(tad_ID);
         //5개 항목에 대한 합계금액 계산
//         i_NTMP1 := NextYear_Month_Calc_Other_Pay(tad_ID);
      end;
}
      {/**--------------------------------*
      063300*    공제자료　FILE READ
      063400*--------------------------------*/}

      with Query2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('  SELECT ISNULL(INS_MONY   ,0)        tyg_INS_MONY  ,          /* 보험료        1    */  ');
         Sql.Add('         ISNULL(CARE_COST  ,0)        tyg_CARE_COST ,          /* 의료비        2    */  ');
         Sql.Add('         ISNULL(ROLD_CARE  ,0)        tyg_ROLD_CARE ,          /* 경로의료비    3    */  ');
         Sql.Add('         ISNULL(EDU_COST   ,0)        tyg_EDU_COST  ,          /* 교육비        4    */  ');
         Sql.Add('         ISNULL(EDU_COST2  ,0)        tyg_EDU_COST2 ,          /* 교육비        4    */  ');
         Sql.Add('         ISNULL(EDU_COST3  ,0)        tyg_EDU_COST3 ,          /* 교육비        4    */  ');
         Sql.Add('         ISNULL(EDU_COST4  ,0)        tyg_EDU_COST4 ,          /* 교육비        4    */  ');
         Sql.Add('         ISNULL(EDU_COST5  ,0)        tyg_EDU_COST5 ,          /* 교육비        4    */  ');
         Sql.Add('         ISNULL(HOUSE_FUND ,0)        tyg_HOUSE_FUND,          /* 주택마련저축액  5    */  ');
         Sql.Add('         ISNULL(HOUSE_FUND2 ,0)       tyg_HOUSE_FUND2,         /* 주택취득차입금  5    */  ');
         Sql.Add('         ISNULL(HOUSE_FUND3 ,0)       tyg_HOUSE_FUND3,         /* 장기주택저당이자5    */  ');
         Sql.Add('         ISNULL(HOUSE_FUND4 ,0)       tyg_HOUSE_FUND4,         /* 주택청약부금    5    */  ');
         Sql.Add('         ISNULL(HOUSE_FUND5 ,0)       tyg_HOUSE_FUND5,         /* 주택청약부금    5    */  ');
         Sql.Add('         ISNULL(HOUSE_FUND6 ,0)       tyg_HOUSE_FUND6,         /* 주택청약부금    5    */  ');
         Sql.Add('         ISNULL(HOUSE_FUND7 ,0)       tyg_HOUSE_FUND7,         /* 주택청약부금    5    */  ');
         Sql.Add('         ISNULL(DONAT_MONY ,0)        tyg_DONAT_MONY,          /* 기부금        6    */  ');
         Sql.Add('         ISNULL(PRIVT_DONA ,0)        tyg_PRIVT_DONA,          /* 사립기부금    7    */  ');
         Sql.Add('         ISNULL(ALL_DONA   ,0)        tyg_ALL_DONA  ,          /* 전액기부금    8    */  ');
         Sql.Add('         ISNULL(GOVE_DONA  ,0)        tyg_GOVE_DONA  ,         /* 정치자금      8    */  ');
         Sql.Add('         ISNULL(PSN_PEN    ,0)        tyg_PSN_PEN   ,          /* 개인연금      9    */  ');
         Sql.Add('         ISNULL(PSN_PEN2   ,0)        tyg_PSN_PEN2  ,          /* 연금저축불입액9    */  ');
         Sql.Add('         ISNULL(FUND_OUTGO ,0)        tyg_FUND_OUTGO,          /* 기금출연금   10    */  ');
         Sql.Add('         ISNULL(STOCK_SVG  ,0)        tyg_STOCK_SVG ,          /* 주식저축     11    */  ');
         Sql.Add('         ISNULL(NOTSLD_HSE ,0)        tyg_NOTSLD_HSE,          /* 미분양주택   12    */  ');
         Sql.Add('         ISNULL(CREDITCARD ,0)        tyg_CREDITCARD,          /* 신용카드사용액 13  */  ');
         Sql.Add('         ISNULL(CREDITCARD2,0)        tyg_CREDITCARD2,         /* 직불카드 13        */  ');
         Sql.Add('         ISNULL(CREDITCARD3,0)        tyg_CREDITCARD3,         /* 지로 13            */  ');
         Sql.Add('         ISNULL(CREDITCARD4,0)        tyg_CREDITCARD4,         /* 현금영수증 13      */  ');
         Sql.Add('         ISNULL(INS_MONY2  ,0)        tyg_INS_MONY2,           /*  13                */  ');
         Sql.Add('         ISNULL(INS_MONY3  ,0)        tyg_INS_MONY3,           /*  13                */  ');
         Sql.Add('         ISNULL(INS_MONY4  ,0)        tyg_INS_MONY4,           /*  13                */  ');
         Sql.Add('         ISNULL(INS_MONY5  ,0)        tyg_INS_MONY5,           /*  13                */  ');
         Sql.Add('         ISNULL(NPEN_INS2  ,0)        tyg_NPEN_INS2,           /* 13                 */  ');
         Sql.Add('         ISNULL(CARE_COST2 ,0)        tyg_CARE_COST2 ,         /* 일반의료      2    */  ');
         Sql.Add('         ISNULL(CARE_COST3 ,0)        tyg_CARE_COST3 ,         /* 장애의료      2    */  ');
         Sql.Add('         ISNULL(CARE_COST4 ,0)        tyg_CARE_COST4,          /* 경로의료     2    */  ');
         Sql.Add('         ISNULL(MOVE_PSN  ,0)         tyg_MOVE_PSN  ,           /* 이사 및 장례비용*/  ');
         Sql.Add('         ISNULL(VENTURE_FUND2,0)      tyg_VENTURE_FUND2,                                ');
         Sql.Add('         ISNULL(SMALL_CNT ,0)         tyg_SMALL_CNT     ,       /* 경로의료     2    */  ');
         Sql.Add('         ISNULL(MIDDLE_CNT  ,0)       tyg_MIDDLE_CNT    ,       /* 이사 및 장례비용*/  ');
         Sql.Add('         ISNULL(UNI_CNT,0)            tyg_UNI_CNT       ,                          ');
         Sql.Add('         ISNULL(MARRY_CLS ,0)         tyg_MARRY_CLS     ,       /* 결혼여부    */  ');
         Sql.Add('         ISNULL(HMMV_CLS  ,0)         tyg_HMMV_CLS      ,       /* 이사여부*/  ');
         Sql.Add('         ISNULL(DEAD_CLS,0)           tyg_DEAD_CLS              /* 장례여부*/     ');
         Sql.Add('    FROM GBYRGJDT                           ');
         Sql.Add('   WHERE ADJMT_YR = SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)  ');
         Sql.Add('     AND ID     = ' + '''' + Trim(tad_ID) + '''  ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
         tyg_INS_MONY := FieldByName('tyg_INS_MONY').AsInteger;
         tyg_CARE_COST := FieldByName('tyg_CARE_COST').AsInteger;
         tyg_ROLD_CARE := FieldByName('tyg_ROLD_CARE').AsInteger;
         tyg_EDU_COST := FieldByName('tyg_EDU_COST').AsInteger;
         tyg_EDU_COST2 := FieldByName('tyg_EDU_COST2').AsInteger;
         tyg_EDU_COST3 := FieldByName('tyg_EDU_COST3').AsInteger;
         tyg_EDU_COST4 := FieldByName('tyg_EDU_COST4').AsInteger;
         tyg_EDU_COST5 := FieldByName('tyg_EDU_COST5').AsInteger;
         tyg_HOUSE_FUND := FieldByName('tyg_HOUSE_FUND').AsInteger;
         tyg_HOUSE_FUND2 := FieldByName('tyg_HOUSE_FUND2').AsInteger;
         tyg_HOUSE_FUND3 := FieldByName('tyg_HOUSE_FUND3').AsInteger;
         tyg_HOUSE_FUND4 := FieldByName('tyg_HOUSE_FUND4').AsInteger;
         tyg_HOUSE_FUND5 := FieldByName('tyg_HOUSE_FUND5').AsInteger;
         tyg_HOUSE_FUND6 := FieldByName('tyg_HOUSE_FUND6').AsInteger;
         tyg_HOUSE_FUND7 := FieldByName('tyg_HOUSE_FUND7').AsInteger;
         tyg_DONAT_MONY := FieldByName('tyg_DONAT_MONY').AsInteger;
         tyg_PRIVT_DONA := FieldByName('tyg_PRIVT_DONA').AsInteger;
         tyg_ALL_DONA := FieldByName('tyg_ALL_DONA').AsInteger;
         tyg_GOVE_DONA := FieldByName('tyg_GOVE_DONA').AsInteger;
         tyg_PSN_PEN := FieldByName('tyg_PSN_PEN').AsInteger;
         tyg_PSN_PEN2 := FieldByName('tyg_PSN_PEN2').AsInteger;
         tyg_FUND_OUTGO := FieldByName('tyg_FUND_OUTGO').AsInteger;
         tyg_STOCK_SVG := FieldByName('tyg_STOCK_SVG').AsInteger;
         tyg_NOTSLD_HSE := FieldByName('tyg_NOTSLD_HSE').AsInteger;
         tyg_CREDITCARD := FieldByName('tyg_CREDITCARD').AsInteger;
         tyg_CREDITCARD2 := FieldByName('tyg_CREDITCARD2').AsInteger;
         tyg_CREDITCARD3 := FieldByName('tyg_CREDITCARD3').AsInteger;
         tyg_CREDITCARD3 := FieldByName('tyg_CREDITCARD3').AsInteger;
         tyg_INS_MONY2 := FieldByName('tyg_INS_MONY2').AsInteger; //국민건강
         tyg_INS_MONY3 := FieldByName('tyg_INS_MONY3').AsInteger; //고용보험
         tyg_INS_MONY4 := FieldByName('tyg_INS_MONY4').AsInteger; //장애인
         tyg_INS_MONY5 := FieldByName('tyg_INS_MONY5').AsInteger; //보장성보험료
         tyg_NPEN_INS2 := FieldByName('tyg_NPEN_INS2').AsInteger; //
         tyg_CARE_COST2 := FieldByName('tyg_CARE_COST2').AsInteger; //보장성보험료
         tyg_CARE_COST3 := FieldByName('tyg_CARE_COST3').AsInteger; //국민연금
         tyg_CARE_COST4 := FieldByName('tyg_CARE_COST4').AsInteger; //국민연금
         tyg_MOVE_PSN := FieldByName('tyg_MOVE_PSN').AsInteger; //국민연금
         tyg_VENTURE_FUND := FieldByName('tyg_VENTURE_FUND2').AsInteger; //국민연금
         tyg_SMALL_CNT := FieldByName('tyg_SMALL_CNT').AsInteger; //국민연금
         tyg_MIDDLE_CNT := FieldByName('tyg_MIDDLE_CNT').AsInteger; //국민연금
         tyg_UNI_CNT := FieldByName('tyg_UNI_CNT').AsInteger; //국민연금
         tyg_MARRY_CLS := FieldByName('tyg_MARRY_CLS').AsInteger; //국민연금
         tyg_HMMV_CLS := FieldByName('tyg_HMMV_CLS').AsInteger; //국민연금
         tyg_DEAD_CLS := FieldByName('tyg_DEAD_CLS').AsInteger; //국민연금
      end;

      tad_SMALL_CNT := tyg_SMALL_CNT;
      tad_MIDDLE_CNT := tyg_MIDDLE_CNT;
      tad_UNI_CNT := tyg_UNI_CNT;

      ///*--- 교육비 공제--------------*/
      tad_EDUMONY_D := tyg_EDU_COST; // 본인
      tad_EDUMONY_D := tad_EDUMONY_D + tyg_EDU_COST5; //장애특수

      i_NTMP1 := 0;

      if tad_UNI_CNT > 0 then
      begin
         i_NTMP1 := (7000000 * tad_UNI_CNT);
      end;
      if (tyg_EDU_COST4) > i_NTMP1 then //대학학자금
         tad_EDUMONY_D := tad_EDUMONY_D + i_NTMP1
      else
         tad_EDUMONY_D := tad_EDUMONY_D + tyg_EDU_COST4;
      //end;
      i_NTMP1 := 0;

      i_NTMP1 := 0;
      if tad_SMALL_CNT > 0 then
      begin
         i_NTMP1 := (2000000 * tad_SMALL_CNT);
      end;
      if (tyg_EDU_COST2) > i_NTMP1 then //유아
         tad_EDUMONY_D := tad_EDUMONY_D + i_NTMP1
      else
         tad_EDUMONY_D := tad_EDUMONY_D + tyg_EDU_COST2;
      //end;
      i_NTMP1 := 0;

      if tad_MIDDLE_CNT > 0 then
      begin
         i_NTMP1 := (2000000 * tad_MIDDLE_CNT);
      end;
      if (tyg_EDU_COST3) > i_NTMP1 then //초중고교육비
         tad_EDUMONY_D := tad_EDUMONY_D + i_NTMP1
      else
         tad_EDUMONY_D := tad_EDUMONY_D + tyg_EDU_COST3;
      //end;
      i_NTMP1 := 0;

      m_List.Items.Add('교육비 : ' + FormatFloat('#,###', tad_EDUMONY_D));
      m_List.Repaint;

      ///*--- 개인연금 전액공제 40/100 , 72만원 한도--------------*/
      if Trunc(tyg_PSN_PEN * 0.4) < 720000 then
         tad_PEN_SVG_D := Trunc(tyg_PSN_PEN * 0.4)
      else
         tad_PEN_SVG_D := 720000;

      m_List.Items.Add('개인연금 72만원 : ' + FormatFloat('#,###', tad_PEN_SVG_D));
      m_List.Repaint;

      //*------ 연금저축불입액 240만원 한도
      if Trunc(tyg_PSN_PEN2) < 2400000 then
         tad_SPACE3 := tyg_PSN_PEN2
      else
         tad_SPACE3 := 2400000;

      m_List.Items.Add('연금저축불입액 240만원 한도 : ' + FormatFloat('#,###', tad_SPACE3));
      m_List.Repaint;

      ///*--- 우리사주 주식저축 240만원 한도--------------*/
      if tyg_STOCK_SVG > 2400000 then
         tad_STOSVG_D := 2400000
      else
         tad_STOSVG_D := tyg_STOCK_SVG;

      m_List.Items.Add('우리사주 주식저축 : ' + FormatFloat('#,###', tad_PEN_SVG_D));
      m_List.Repaint;

      ///*--- 현근무지　보험료공제액 100만원으로 변경. 1999.08 ---*/
      //tyg_INS_MONY   := tyg_NPEN_INS2;

      //국민,의료,고용보험 전액 공제
      tyg_INS_MONY := tyg_INS_MONY2 + tyg_INS_MONY3;

      // 의료보험,고용보험을 가져오는것으로 하자,,,,,
      // 정산테이블에서 가져오는것이 아니라 급여 내역에서 해당년도의 보험을 가져오는것으로
      // 임시 변경.... 2005-01-24
      tyg_NPEN_INS2 := Return_Pay_BoPay(tad_ID, ADJ_DT, JOBTYPE1_CD, '2');

      tyg_INS_MONY := Return_Pay_BoPay(tad_ID, ADJ_DT, JOBTYPE1_CD, '1');

      m_List.Items.Add('국민,의료,고용보험 전액 공제 : ' + FormatFloat('#,###', tyg_INS_MONY));
      m_List.Repaint;

      if (tyg_INS_MONY4 > 1000000) then ///기타 보장성보험료
         tad_INSMONY_D := tad_INSMONY_D + 1000000
      else
         tad_INSMONY_D := tad_INSMONY_D + tyg_INS_MONY4;

      if (tyg_INS_MONY5 > 1000000) then ///장애인보험료
         tad_INSMONY_D := tad_INSMONY_D + 1000000
      else
         tad_INSMONY_D := tad_INSMONY_D + tyg_INS_MONY5;

      tad_INSMONY_D := tad_INSMONY_D + tyg_INS_MONY;

      m_List.Items.Add('기타 보장성보험료 : ' + FormatFloat('#,###', tad_INSMONY_D));
      m_List.Repaint;

      {/*--------------------------------------------------*
      *    최종　월정급여
      *          상여금，비과세항목，복리후생적수당　제외
      *---------------------------------------------------*/}
      with Query2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('  SELECT CASE JOBTYPE_CD WHEN ''13'' THEN  PY_T_SUM - ( BNS + PTRAIN_MN + ATT_ALW )     ');
         Sql.Add('         ELSE PY_T_SUM - ( BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + INCNTIV + NOREST_ALW ) END tad_LST_SAL,  ');
         Sql.Add('   TRT_ALW          i_NTMP1,          ');
         Sql.Add('   PRTRT_ALW        i_NTMP2,          ');
         Sql.Add('   PROF_RSRCH       i_NTMP3,          ');
         Sql.Add('   PROF_DENBN       i_NTMP4           ');
         Sql.Add('  FROM GBMOSALT                       ');
         Sql.Add('  WHERE PY_DT = ( SELECT MAX(PY_DT)   ');
         Sql.Add('                    FROM GBMOSALT     ');
         Sql.Add('                   WHERE ID     = ' + '''' + Trim(tad_ID) + '''  ');
         Sql.Add('                     AND (CASE JOBTYPE_CD WHEN ''13'' THEN PY_T_SUM - ( BNS + PTRAIN_MN + ATT_ALW ) ');
         Sql.Add('                          ELSE PY_T_SUM - ( BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + INCNTIV + NOREST_ALW ) END) > 0 ');
         Sql.Add('                )     ');
         Sql.Add('     AND ID     = ' + '''' + Trim(tad_ID) + '''  ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
         tad_LST_SAL := Fields[0].AsInteger;
         i_NTMP1 := Fields[1].AsInteger;
         i_NTMP2 := Fields[2].AsInteger;
         i_NTMP3 := Fields[3].AsInteger;
         i_NTMP4 := Fields[4].AsInteger;

      end;

      if (tad_JOBTYPE_CD = '10') or ///* 겸직교수 */
      (tad_JOBTYPE_CD = '11') or ///* 기초교수 */
      (tad_JOBTYPE_CD = '20') or ///* 치과겸직교수 */
      (tad_JOBTYPE_CD = '21') or ///* 치과기초교수 */
      (tad_JOBTYPE_CD = '13') or ///* 임상교수 */
      (tad_JOBTYPE_CD = '80') then ///* 촉탁의사직 */
      begin
         tad_LST_SAL := (tad_LST_SAL - (i_NTMP1 + i_NTMP2 + i_NTMP3 + i_NTMP4));
         //dce_dbgwrite (DCE_LOG_ERROR,"<교수직수당제외>. ID = %s, JOB = %s, i_NTMP1 = %d, i_NTMP2 = %d, i_NTMP3 = %d, i_NTMP4 = %d \n",
         //                                           tad_ID.arr, tad_JOBTYPE_CD.arr, i_NTMP1,i_NTMP2,i_NTMP3,i_NTMP4 );
      end;

      if (tad_LST_SAL < 0) then
      begin
         //printf("\n최종월정급여 마이너스임.ID = %s",tad_ID.arr );
      end;

      ///-------------------------------------------------------------------------------------------------------------
               { /*----------------------------------------------------*
                 *   전  근무지　급여내역　산정  SECTION  GBBFWKPT    *
                 *----------------------------------------------------*/}
      with Query2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('           SELECT                                             ');
         Sql.Add('               SUM( ISNULL(B.PY_SUM1  ,0 )) tad_PRE_PY_SUM ,  ');
         Sql.Add('               SUM( ISNULL(B.PY_SUM2  ,0 )) tad_PRE_PY_SUM1,  ');
         Sql.Add('               SUM( ISNULL(B.BNS_SUM1 ,0 )) tad_PRE_B_SUM  ,  ');
         Sql.Add('               SUM( ISNULL(B.BNS_SUM2 ,0 )) tad_PRE_B_SUM2 ,  ');
         Sql.Add('               SUM( ISNULL(B.INSMONY  ,0 )) tbf_INSMONY    ,  ');
         Sql.Add('               SUM( ISNULL(B.CARE_MONY,0 )) tbf_CARE_MONY  ,  ');
         Sql.Add('               SUM( ISNULL(B.EDU_MONY ,0 )) tbf_EDU_MONY   ,  ');
         Sql.Add('               SUM( ISNULL(B.NEEDMNY1 ,0 )) tbf_NEEDMNY1   ,  ');
         Sql.Add('               SUM( ISNULL(B.NEEDMNY2 ,0 )) tbf_NEEDMNY2   ,  ');
         Sql.Add('               SUM( ISNULL(B.WKINCM   ,0 )) tbf_WKINCM     ,  ');
         Sql.Add('               SUM( ISNULL(B.FND_OUTGO,0 )) tbf_FND_OUTGO  ,  ');
         Sql.Add('               SUM( ISNULL(B.HOUSE_FND,0 )) tbf_HOUSE_FND  ,  ');
         Sql.Add('               SUM( ISNULL(B.SSVING   ,0 )) tbf_SSVING     ,  ');
         Sql.Add('               SUM( ISNULL(B.PENS_SVG ,0 )) tbf_PENS_SVG   ,  ');
         Sql.Add('               SUM( ISNULL(B.TAX_D_1  ,0 )) tbf_TAX_D_1    ,  ');
         Sql.Add('               SUM( ISNULL(B.TAX_D_2  ,0 )) tbf_TAX_D_2    ,  ');
         Sql.Add('               SUM( ISNULL(B.INCOM_TAX,0 )) tbf_INCOM_TAX  ,  ');
         Sql.Add('               SUM( ISNULL(B.RESID_TAX,0 )) tbf_RESID_TAX  ,  ');
         Sql.Add('               SUM( ISNULL(B.SPARE_1  ,0 )) tbf_SPARE_1    ,  ');
         Sql.Add('               SUM( ISNULL(B.SPARE_2  ,0 )) tbf_SPARE_2    ,  ');
         Sql.Add('               SUM( ISNULL(B.SPARE_3  ,0 )) tbf_SPARE_3    ,  ');
         Sql.Add('               SUM( ISNULL(B.SPARE_4  ,0 )) tbf_SPARE_4       ');
         Sql.Add('        FROM (                                                ');
         Sql.Add('           SELECT                                             ');
         Sql.Add('                    CASE PRWRK_SEQ WHEN 1 THEN PY_SUM ELSE 0  END PY_SUM1   ,  ');
         Sql.Add('                    CASE PRWRK_SEQ WHEN 1 THEN 0 ELSE PY_SUM  END PY_SUM2   ,  ');
         Sql.Add('                    CASE PRWRK_SEQ WHEN 1 THEN BNS_SUM ELSE 0 END BNS_SUM1  ,  ');
         Sql.Add('                    CASE PRWRK_SEQ WHEN 1 THEN 0 ELSE BNS_SUM END BNS_SUM2  ,  ');
         Sql.Add('                    SUM( ISNULL(INSMONY   ,0))                       INSMONY   , ');
         Sql.Add('                    SUM( ISNULL(CARE_MONY ,0))                       CARE_MONY , ');
         Sql.Add('                    SUM( ISNULL(EDU_MONY  ,0))                       EDU_MONY  , ');
         Sql.Add('                    SUM( ISNULL(NEEDMNY1  ,0))                       NEEDMNY1  , ');
         Sql.Add('                    SUM( ISNULL(NEEDMNY2  ,0))                       NEEDMNY2  , ');
         Sql.Add('                    SUM( ISNULL(WKINCM    ,0))                       WKINCM    , ');
         Sql.Add('                    SUM( ISNULL(FND_OUTGO ,0))                       FND_OUTGO , ');
         Sql.Add('                    SUM( ISNULL(HOUSE_FND ,0))                       HOUSE_FND , ');
         Sql.Add('                    SUM( ISNULL(SSVING    ,0))                       SSVING    , ');
         Sql.Add('                    SUM( ISNULL(PENS_SVG  ,0))                       PENS_SVG  , ');
         Sql.Add('                    SUM( ISNULL(TAX_D_1   ,0))                       TAX_D_1   , ');
         Sql.Add('                    SUM( ISNULL(TAX_D_2   ,0))                       TAX_D_2   , ');
         Sql.Add('                    SUM( ISNULL(INCOM_TAX ,0))                       INCOM_TAX , ');
         Sql.Add('                    SUM( ISNULL(RESID_TAX ,0))                       RESID_TAX , ');
         Sql.Add('                    SUM( ISNULL(SPARE_1   ,0))                       SPARE_1   , ');
         Sql.Add('                    SUM( ISNULL(SPARE_2   ,0))                       SPARE_2   , ');
         Sql.Add('                    SUM( ISNULL(SPARE_3   ,0))                       SPARE_3   , ');
         Sql.Add('                    SUM( ISNULL(SPARE_4   ,0))                       SPARE_4     ');
         Sql.Add('           FROM  GBBFWKPT                    ');
         Sql.Add('           WHERE  ADJMT_DT = ' + '''' + Trim(ADJ_DT) + '''         ');
         Sql.Add('             AND  ID = ' + '''' + Trim(tad_ID) + '''   ');
         Sql.Add('           GROUP BY PRWRK_CD,PRWRK_SEQ,PY_SUM,BNS_SUM ');
         Sql.Add('           ) B                        ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
         tad_PRE_PY_SUM := Fields[0].AsInteger;
         tad_PRE_PY_SUM1 := Fields[1].AsInteger;
         tad_PRE_B_SUM := Fields[2].AsInteger;
         tad_PRE_B_SUM2 := Fields[3].AsInteger;
         tbf_INSMONY := Fields[4].AsInteger;
         tbf_CARE_MONY := Fields[5].AsInteger;
         tbf_EDU_MONY := Fields[6].AsInteger;
         tbf_NEEDMNY1 := Fields[7].AsInteger;
         tbf_NEEDMNY2 := Fields[8].AsInteger;
         tbf_WKINCM := Fields[9].AsInteger;
         tbf_FND_OUTGO := Fields[10].AsInteger;
         tbf_HOUSE_FND := Fields[11].AsInteger;
         tbf_SSVING := Fields[12].AsInteger;
         tbf_PENS_SVG := Fields[13].AsInteger;
         tbf_TAX_D_1 := Fields[14].AsInteger;
         tbf_TAX_D_2 := Fields[15].AsInteger;
         tbf_INCOM_TAX := Fields[16].AsInteger;
         tbf_RESID_TAX := Fields[17].AsInteger;
         tbf_SPARE_1 := Fields[18].AsInteger;
         tbf_SPARE_2 := Fields[19].AsInteger;
         tbf_SPARE_3 := Fields[20].AsInteger;
         tbf_SPARE_4 := Fields[21].AsInteger;
      end;
      ///* 전근무지 급여총액 - select문에서 처리했슴. */
      ///* 전근무지 상여총액 - select문에서 처리했슴. */

      ///* 전근무지 연금보험료 를 연말정산 보험료공제액 에 ADD */
      tyg_NPEN_INS2 := tyg_NPEN_INS2 + tbf_SPARE_3;
      if tad_ID = 'C2259' then
         tyg_NPEN_INS2 := tyg_NPEN_INS2 - 648000;

      m_List.Items.Add('전근무지 연금보험료 : ' + FormatFloat('#,###', tbf_SPARE_3));
      m_List.Repaint;

      ///* 전근무지 보험료 를 연말정산 보험료공제액 에 ADD */
      tad_INSMONY_D := tad_INSMONY_D + tbf_INSMONY;

      if tad_ID = 'C2201' then
         tad_INSMONY_D := tad_INSMONY_D - 401320;

      m_List.Items.Add('전근무지 보험료 : ' + FormatFloat('#,###', tbf_INSMONY));
      m_List.Repaint;

      ///* 전근무지 의료비공제 를 연말정산 의료비공제액 에 ADD
      {tad_MEDMONY_D := tad_MEDMONY_D + tbf_CARE_MONY ; }

      ///* 전근무지 교육비공제 를 연말정산 교육비공제액 에 ADD */
      tad_EDUMONY_D := tad_EDUMONY_D + tbf_EDU_MONY;

      ///* 전근무지 근로소득공제 를 연말정산 근로소득공제액에 ADD */
      tad_WKINCM_D := tad_WKINCM_D + tbf_WKINCM;

      m_List.Items.Add('전근무지 근로소득공제 : ' + FormatFloat('#,###', tbf_WKINCM));
      m_List.Repaint;

      ///* 공제금액테이블의 기금출연금 과 전근무지 저축세액공제(기금출연금) 를 합해서
      //   연말정산 저축세액공제기금 에 ADD */
      tad_SVG_TAX_DM := tyg_FUND_OUTGO; //+ tbf_FND_OUTGO ;

      ///* 공제금액테이블의 주택자금 과 전근무지 주택자금 을 합해서 연말정산 주택자금 에 ADD */
      tad_HOUSE_FUND := tyg_HOUSE_FUND + tbf_HOUSE_FND;

      ///* 공제금액테이블의 증권저축 과 전근무지 주식저축 을 합해서 연말정산 주식저축공제 에 ADD */
      tad_STOSVG_D := tyg_STOCK_SVG + tbf_SSVING;

      ///* 공제금액테이블의 개인연금 과 전근무지 연금저축 을 합해서 연말정산 연금저축소득공제 에 ADD */
      tad_PEN_SVG_D := tyg_PSN_PEN + tbf_PENS_SVG;

      ///* 전근무지 기타비과세( 필요경비2 ) 를 연말정산 기타비과세 에 ADD */
      tad_OTH_NTAX := tad_OTH_NTAX + tbf_NEEDMNY2;

      ///* 전근무지 소득세,주민세 를 연말정산 전근무지징수소득세, 전근무지징수주민세 로 */
      tad_PRE_JITAX := tbf_INCOM_TAX;
      tad_PRE_JRTAX := tbf_RESID_TAX;

      m_List.Items.Add('전근무지 소득세 : ' + FormatFloat('#,###', tad_PRE_JITAX));
      m_List.Items.Add('전근무지 주민세 : ' + FormatFloat('#,###', tad_PRE_JRTAX));
      m_List.Repaint;

      ///-------------------------------------------------------------------------------------------------------------
               ///**---*   총급여액(근로소득)　산정 -------------*/
      tad_WKINCM := (tad_NOW_PY_SUM + ///* 현근무지급여총액     1   */
         tad_NOW_B_SUM + ///* 현근무지상여총액     2   */
         tad_PRE_PY_SUM + ///* 전근무지급여총액     3   */
         tad_PRE_B_SUM + ///* 전근무지상여총액     4   */
         tad_PRE_PY_SUM1 + ///* 전근무지급여총액     5   */
         tad_PRE_B_SUM2); ///* 전근무지상여총액     6   */

      //tad_WKINCM    := tad_WKINCM  -  tad_OTH_NTAX;    //총급여액 - 비과세..

      m_List.Items.Add('총급여액 : ' + FormatFloat('#,###', tad_WKINCM));
      m_List.Repaint;

      if tad_WKINCM <= 25000000 then
      begin
         //각항목당 100만원공제.. 항목이 존재할경우만 공제한다.
         if (tyg_MARRY_CLS + tyg_HMMV_CLS + tyg_DEAD_CLS) > 0 then
         begin
            i_NTMP1 := 0;
            i_NTMP1 := (tyg_MARRY_CLS + tyg_HMMV_CLS + tyg_DEAD_CLS) * 1000000;
            if i_NTMP1 < tyg_MOVE_PSN then
               tad_HMV_SUM := i_NTMP1
            else
               tad_HMV_SUM := tyg_MOVE_PSN;
            //tad_HMV_SUM   := Trunc(tyg_MOVE_PSN / (tyg_MARRY_CLS + tyg_HMMV_CLS + tyg_DEAD_CLS ));    //이사,장례
            m_List.Items.Add('혼인/이사 : ' + FormatFloat('#,###', tad_HMV_SUM));
            m_List.Repaint;

         end;
      end;
      i_NTMP1 := 0;

      ///*******************************************
      //---*   소득공제액 산정. -------------------
      //*******************************************/
      fn_get_adj_sogj;

      tad_SUM_ST_D := (tad_INSMONY_D + //* 보험료공제액        11   */
         tad_MEDMONY_D + //* 의료비공제액        12   */
         tad_EDUMONY_D + //* 교육비공제액        13   */
         tad_HOUSE_FUND + //* 주택자금            14   */
         tad_HMV_SUM + //* 이사,장레,결혼            14   */
         tad_OUTGO_D); //* 기부금              16   */

      if (tad_SUM_ST_D < 1000000) or (tad_SUM_ST_D < 0) then
         tad_STD_D := 1000000;

      m_List.Items.Add('표준공제 : ' + FormatFloat('#,###', tad_STD_D));
      m_List.Repaint;

      ///*******************************************************
      //*   세액　공제　계산처리　   SECTION                  *
      //******************************************************/
      fn_get_tax_ded;

      ///*-----------------------------------------------------
      //*   귀속연도 시작,종료일자 구하기                    *
      //-----------------------------------------------------*/
      tad_RET_DT := '';
      with Query2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('  SELECT SUBSTRING(MIN(A.PY_DT),1,6)||''01''  tad_GUI_FDT,  ');
         Sql.Add('          MAX( CONVERT(CHAR(8), DATEADD(DD,-1, CONVERT(DATE, CONVERT(CHAR(6), DATEADD(MM,+1,A.PY_DT),112) +''01'')),112))  tad_GUI_TDT ');
         Sql.Add('     FROM GBMOSALT A');
         Sql.Add('    WHERE SUBSTRING(A.PY_DT,1,4) = SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4) ');
         Sql.Add('      AND A.ID = ' + '''' + Trim(tad_ID) + '''   ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
         tad_GUI_FDT := Query2.Fields[0].AsString; ///* 귀속년도 시작일자   */
         tad_GUI_TDT := Query2.Fields[1].AsString; ///* 귀속년도 시작일자   */
      end;
      with Query2 do
      begin
         Close;
         Sql.Clear;
         Sql.Add('  SELECT  CONVERT(CHAR(8), IN_HOSPI_DT,112)   tad_IN_DT, ');
         Sql.Add('          CONVERT(CHAR(8), RET_DT,112)        tad_RET_DT ');
         Sql.Add('     FROM GBSALBCT ');
         Sql.Add('    WHERE ID = ' + '''' + Trim(tad_ID) + '''   ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
      end;

      if Trim(Query2.Fields[1].AsString) <> '' then
      begin
         if (Trim(Query2.Fields[1].AsString) < Trim(tad_GUI_TDT)) then
            tad_GUI_TDT := Query2.Fields[1].AsString;
      end;
   end;
   Query2.Close;
   Query2.Free;
end;

{/*-------------------------------------------------------------------*
 * 근로소득 공제 금액을 구하는 함수                                  *
 * 1999년 9월 세법개정으로 인해 변경함.                              *
 *-------------------------------------------------------------------*/}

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

   if (tad_WKINCM <= TAX_BASE[1]) then ///* 연 총급여가 근로소득 기준금액(5000000)보다 같거나 작으면 */
      tad_WKINCM_D := tad_WKINCM ///* 근로소득공제  15 = 근로소득 10  */
   else ///* 연 총급여가 근로소득 기준금액(5,000,000)보다 크다면 */
   begin
      if (tad_WKINCM < 15000001) then
         tad_WKINCM_D := 5000000 + Trunc((tad_WKINCM - TAX_BASE[1]) * 0.5)
      else if (tad_WKINCM < 30000001) then
         tad_WKINCM_D := 10000000 + Trunc((tad_WKINCM - 15000000) * 0.15)
      else if (tad_WKINCM < 45000001) then
         tad_WKINCM_D := 12250000 + Trunc((tad_WKINCM - 30000000) * 0.1)
      else if (tad_WKINCM > 45000001) then
         tad_WKINCM_D := 13750000 + Trunc((tad_WKINCM - 45000000) * 0.05)
   end;

   m_List.Items.Add('근로소득공제 : ' + FormatFloat('#,###', tad_WKINCM_D));
   m_List.Repaint;

   ///* 근로소득금액 = 근로소득 - 근로소득공제 */
   tad_WKINCM_MN := (tad_WKINCM - tad_WKINCM_D);

   m_temp_Value := 0;
   m_temp_Value := tad_WKINCM_MN; /// 근로소득금액 저장.

   m_List.Items.Add('근로소득금액 : ' + FormatFloat('#,###', tad_WKINCM_MN));
   m_List.Repaint;

   if (tad_JOBTYPE_CD = '10') or
      (tad_JOBTYPE_CD = '11') or
      (tad_JOBTYPE_CD = '20') or
      (tad_JOBTYPE_CD = '21') then
   begin
      ///* 직종이 10,...21이면, 과세표준금액 = 근로소득금액 */
      tad_TAXST_MN := tad_WKINCM_MN;
   end;

   if (tad_WKINCM_MN > 0) then
   begin
      ///***************************
      //   인　적　공　제
      //**************************/
      ///* 본인공제 - 연100만원              */
      tad_BASE_D := TAX_BASE[2];

      m_List.Items.Add('본인공제 : ' + FormatFloat('#,###', tad_BASE_D));
      m_List.Repaint;

      if (ADJ_DT <> '20050228') then
      begin

         ///* 배우자 공제 - 연100만원           */
         if (Trim(tad_SPSE) <> '') then
         begin
            if (StrToIntDef(tad_SPSE, 0) > 0) then
               tad_SPSE_D := TAX_BASE[3];
         end;

         m_List.Items.Add('배우자공제 : ' + FormatFloat('#,###', tad_SPSE_D));
         m_List.Repaint;

         ///* 부양가족 공제 - 연100만원         */
         if (tad_DTAX_SPRT > 0) then
            tad_FAMILY_D := (tad_DTAX_SPRT * TAX_BASE[4]);

         m_List.Items.Add('부양가족 : ' + FormatFloat('#,###', tad_FAMILY_D));
         m_List.Repaint;

         ///***************************
         //   추　가　공　제
         //**************************/
         ///* 경로우대공제 70세이하 - 연100만원 */
         ///* 경로우대공제 70세이상 - 연150만원 */
         if (tad_ROLD_SPRT > 0) then
         begin
            tad_ROLD_D := (tad_ROLD_SPRT * 1000000);
         end;

         if (tad_ROLD_SPRT2 > 0) then
         begin
            tad_ROLD_D := tad_ROLD_D + (tad_ROLD_SPRT2 * 1500000);
         end;

         m_List.Items.Add('경로 : ' + FormatFloat('#,###', tad_ROLD_D));
         m_List.Repaint;

         ///* 장애자 부양가족 공제 - 연100만원 */
         if (tad_CRIPPLE > 0) then
            tad_HDC_D := (tad_CRIPPLE * 1000000);

         m_List.Items.Add('장애자 : ' + FormatFloat('#,###', tad_HDC_D));
         m_List.Repaint;

         ///* 부녀자공제 - 연50만원 (구 부녀자세대주공제) */
         if (Copy(tad_SSN, 7, 1) = '1') then
         begin
            if (tad_F_HUSEH = '1') or
               (tad_WOMAN_D_CLS = '1') then
            begin
               //dce_dbgwrite (DCE_LOG_ERROR,"<남자이면서 부녀자세대주?>. ID = %s\n",tad_ID.arr);
            end;
         end
         else
         begin
            if (tad_F_HUSEH = '1') then
            begin
               tad_WOMAN_D := 500000;
               //dce_dbgwrite (DCE_LOG_ERROR,"<부녀자세대주 공제>. ID = %s, tad_WOMAN_D = %d \n",
               //                                           tad_ID.arr,  tad_WOMAN_D );
            end;
         end;
         m_List.Items.Add('부녀자 : ' + FormatFloat('#,###', tad_WOMAN_D));
         m_List.Repaint;

         ///* 자녀양육비공제 - 연100만원 */
         if (Trim(tad_BRNGUP) <> '') then
         begin
            if (StrToIntDef(tad_BRNGUP, 0) > 0) then
               tad_BRNGUP_D := StrToIntDef(tad_BRNGUP, 0) * 1000000;
            //dce_dbgwrite (DCE_LOG_ERROR,"<자녀양육공제액>. ID = %s, tad_BRNGUP = %s, tad_BRNGUP_D = %d \n",
            //                                         tad_ID.arr,  tad_BRNGUP.arr,  tad_BRNGUP_D );
         end;

         m_List.Items.Add('자녀양육 : ' + FormatFloat('#,###', tad_BRNGUP_D));
         m_List.Repaint;
      end;

      ///* 추가공제（소수공제자）
      //  배우자및부양가족이 없는경우 100만원 추가 공제
      //                     있는경우　50만원 추가 공제 */

      if ((StrToIntDef(tad_SPSE, 0) = 0) and (tad_DTAX_SPRT = 0)) then ///* 배우자나 부양가족이 없을 때*/
         tad_RARE_D := tad_RARE_D + (TAX_BASE[5] * 2)
      else if ((StrToIntDef(tad_SPSE, 0) + tad_DTAX_SPRT) = 1) then ///* 배우자와 부양가족 합이 1일때 */
         tad_RARE_D := tad_RARE_D + TAX_BASE[5];

      m_List.Items.Add('추가공제 : ' + FormatFloat('#,###', tad_RARE_D));
      m_List.Repaint;

      ///***************************
      //   특　별　공　제
      //**************************/
      ///* 의료비　　공제액 */
      fn_get_careded;

      //주택부금 + 주택청약 + 주택마련저축공제
      i_NTMP1 := Trunc((tyg_HOUSE_FUND + tyg_HOUSE_FUND2 + tyg_HOUSE_FUND3 + tyg_HOUSE_FUND4 + tyg_HOUSE_FUND5 +
         tyg_HOUSE_FUND6) * 0.4);

      if i_NTMP1 > 3000000 then
         i_NTMP1 := 3000000;

      //저당차입금
      if tyg_HOUSE_FUND7 > 6000000 then
         tyg_HOUSE_FUND7 := 6000000;
      i_NTMP1 := i_NTMP1 + tyg_HOUSE_FUND7;
      if i_NTMP1 > 10000000 then
         i_NTMP1 := 10000000;

      tad_HOUSE_FUND := i_NTMP1;

      i_NTMP1 := 0;
      i_NTMP1 := 0;
      i_NTMP2 := 0;
      i_NTMP3 := 0;

      ///* 지정기부금공제 */
      tad_OUTGO_D := fn_get_outgo;

      m_List.Items.Add('기부금 : ' + FormatFloat('#,###', tad_OUTGO_D));
      m_List.Repaint;

      ///* 계 또는　표준 (특별) 공제      */
      tad_SUM_ST_D := (tad_INSMONY_D + //* 보험료공제액        11   */
         tad_MEDMONY_D + //* 의료비공제액        12   */
         tad_EDUMONY_D + //* 교육비공제액        13   */
         tad_HOUSE_FUND + //* 주택자금            14   */
         tad_HMV_SUM + //* 이사,장레,결혼            14   */
         tad_OUTGO_D); //* 기부금              16   */

      if (tad_SUM_ST_D < 1000000) or (tad_SUM_ST_D < 0) then
         tad_STD_D := 1000000;

      m_List.Items.Add('표준공제 : ' + FormatFloat('#,###', tad_STD_D));
      m_List.Repaint;

      ///***************************
      //   신용카드　공　제
      //**************************/
      ///* 신용카드 사용액 공제액 */
      if tad_SUM_ST_D > 0 then
      begin
         fn_get_credit;
         ///투자조합에 관한 공제..
         //근로소득의 50%
         tad_SPACE2 := Trunc(tyg_VENTURE_FUND * 0.15);
         if tad_SPACE2 > Trunc(tad_WKINCM_MN * 0.5) then
            tad_SPACE2 := Trunc(tad_WKINCM_MN * 0.5);
      end
      else
      begin
         tad_SPACE3 := 0;
      end;
      m_List.Items.Add('투자조합 : ' + FormatFloat('#,###', tad_SPACE2));
      m_List.Repaint;
   end
   else
   begin
      //근로소득이 없는경우 종합소득금액을 모드 0로 만든다.
      //tad_INSMONY_D := 0;
      //tyg_NPEN_INS2 := 0;
   end;
   tad_BASE_D := TAX_BASE[2];

   m_List.Items.Add('본인공제 : ' + FormatFloat('#,###', tad_BASE_D));
   m_List.Repaint;

   tad_SPSE := '0';
   tad_DTAX_SPRT := 0;
   tad_SPRT := 0;
   tad_ROLD_SPRT := 0;
   tad_ROLD_SPRT2 := 0;
   tad_CRIPPLE := 0;
   tad_F_HUSEH := '0';
   tad_BRNGUP := '0';
   tad_WOMAN_D_CLS := '0';

   tad_RARE_D := 0;
   if ((StrToIntDef(tad_SPSE, 0) = 0) and (tad_DTAX_SPRT = 0)) then ///* 배우자나 부양가족이 없을 때*/
      tad_RARE_D := tad_RARE_D + (TAX_BASE[5] * 2)
   else if ((StrToIntDef(tad_SPSE, 0) + tad_DTAX_SPRT) = 1) then ///* 배우자와 부양가족 합이 1일때 */
      tad_RARE_D := tad_RARE_D + TAX_BASE[5];
   m_List.Items.Add('추가공제 : ' + FormatFloat('#,###', tad_RARE_D));
   m_List.Repaint;

end;

{/*=================================================================
      의료비공제액 산출 함수
  ================================================================*/}

procedure fn_get_careded;
begin
   (*
        i_NTMP1 := 0 ;
        i_NTMP2 := 0 ;
        i_NTMP3 := 0 ;
        i_NTMP4 := 0;

        i_NTMP1 := Trunc(tad_WKINCM * 0.03) ;              //* 근로소득(상여포함총금액)의 3%금액 */
        //본인,장애자,경로자의료비
        i_NTMP2 := tyg_CARE_COST  + tyg_CARE_COST3 + tyg_CARE_COST4   ;  //* 본인 + 경로 + 장애 의료비
        i_NTMP3 := tyg_CARE_COST2; // 일반의료비

        if i_NTMP2 < 0 then
        begin
           tad_MEDMONY_D := 0;
           exit;
        end;
        if i_NTMP3 < 0 then
        begin
           tad_MEDMONY_D := 0;
           exit;
        end;

        i_NTMP4 := (i_NTMP3 + i_NTMP2) - i_NTMP1 - 5000000;  ///공제대상의료비

        if i_NTMP1 > i_NTMP4 then   ///총의료비가 3%금액보다 작은 경우는 의료비 공제 0
        begin
           tad_MEDMONY_D := 0;
           exit;
        end;

        if ( (i_NTMP4) >= i_NTMP2 ) then   // 총의료비가 본인+장애자+경로자의비보다 큰경우 500만원 + 본인경로장애자
        begin
             tad_MEDMONY_D := 5000000 + i_NTMP2;
        end
        else   //// 총의료비가 본인+장애자+경로자의비보다 작은경우 500만원 + 공제대상의료비
             tad_MEDMONY_D := 5000000 + i_NTMP4;
        //dce_dbgwrite (DCE_LOG_ERROR,"<의료비공제>. ID = %s, WKINCM = %d, MEDMONY_D = %d, i_NTMP1 = %d, i_NTMP2 = %d, i_NTMP3 = %d \n",
        //                                      tad_ID.arr,  tad_WKINCM,  tad_MEDMONY_D, i_NTMP1,      i_NTMP2,      i_NTMP3 );
   *)

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   i_NTMP1 := Trunc(tad_WKINCM * 0.03); //* 근로소득(상여포함총금액)의 3%금액 */
   //본인,장애자,경로자의료비
   i_NTMP2 := tyg_CARE_COST + tyg_CARE_COST3 + tyg_CARE_COST4; //* 본인 + 경로 + 장애 의료비
   i_NTMP3 := tyg_CARE_COST2; // 일반의료비

   if (i_NTMP2 <= 0) and (i_NTMP3 <= 0) then
   begin
      tad_MEDMONY_D := 0;
      exit;
   end;
   if i_NTMP3 - i_NTMP1 > 5000000 then //나항 의료비, 한도적용
      i_NTMP4 := 5000000
   else
      i_NTMP4 := i_NTMP3 - i_NTMP1;

   if i_NTMP2 + i_NTMP4 > 0 then
      tad_MEDMONY_D := i_NTMP2 + i_NTMP4
   else
      tad_MEDMONY_D := 0;

   if m_temp_Value - tad_MEDMONY_D < 0 then
   begin
      tad_MEDMONY_D := m_temp_Value;
      m_temp_Value := m_temp_Value - tad_MEDMONY_D;
   end
   else
      m_temp_Value := m_temp_Value - tad_MEDMONY_D;
   m_List.Items.Add('의료비 : ' + FormatFloat('#,###', tad_MEDMONY_D));
   m_List.Repaint;
end;

{/*=================================================================
    지정기부금공제액 산출 함수 /// 잠시 보류
  ================================================================*/}
  //---

function fn_get_outgo: LongInt;
var
   i_return: LongInt;
   i_nTemp00: LongInt;
   i_nTemp01: LongInt;
begin
   (*

        i_return := 0;
        i_NTMP1 := 0 ;
        i_NTMP2 := 0 ;
        i_NTMP3 := 0 ;
        i_NTMP4 := 0 ;

          //tyg_DONAT_MONY  :  법정기부금
          //tad_WKINCM_MN  : 근로소득
          //tyg_PRIVT_DONA  : 50%
          //tyg_ALL_DONA  : 10%
          //tyg_GOVE_DONA  : 정치자금
          //정치자금 100만원 공제, 이상금액은 근로소득에서 공제..정치하는놈덜 도독놈..지그들 돈은 다 공제할라고..
          // 변수1 : (근로소득 - 법정기부금) * 0.5  ==> 50%기부금에 대한 한도금액
          // 변수2  : 50% 기부금
          // 변수3 : 50%기부금에대한 공제액 == > IF 변수2 > 변수1 THEN  변수1
         i_nTemp00 := Return_Gibu_Org(tad_ID,Copy(ADJ_DT,1,4));

         if i_nTemp00 > 1000000 then
         begin
             tyg_GOVE_DONA := i_nTemp00 - 100000;
             tad_OUTGO2_D := 100000;
         end
         else
             i_NTMP4 := i_nTemp00;

         if (tyg_PRIVT_DONA > 0) then
         begin
           i_NTMP1 := Trunc((tad_WKINCM_MN - tyg_DONAT_MONY) * 0.5);  // 50%
           i_NTMP2 :=  tyg_PRIVT_DONA;
           if i_NTMP2 >  i_NTMP1 then i_NTMP2 := i_NTMP1;
         end;

         //if (tyg_DONAT_MONY = 0) and (tyg_ALL_DONA > 0 ) then
         tyg_ALL_DONA := tyg_ALL_DONA + tbf_FND_OUTGO;  //10%기부금에 전월 기부금 합계
         if  (tyg_ALL_DONA > 0 ) then
         begin
            i_NTMP1 := Trunc((tad_WKINCM_MN - tyg_DONAT_MONY - i_NTMP1) * 0.1);  // 10%
            if tyg_ALL_DONA >  i_NTMP1 then i_NTMP3 := i_NTMP1;
            i_NTMP3 := i_NTMP3 + tyg_ALL_DONA;
         end;
         i_return := i_NTMP4 + tyg_DONAT_MONY + i_NTMP2 + i_NTMP3;

        i_NTMP1 := 0 ;
        i_NTMP2 := 0 ;
        i_NTMP3 := 0 ;
        i_NTMP4 := 0 ;

        //dce_dbgwrite (DCE_LOG_ERROR,"<기부금공제02>. ID = %s, tyg_DONAT_MONY = %d, tyg_PRIVT_DONA = %d, i_NTMP2 = %d, i_NTMP3 = %d \n",
        //                                        tad_ID.arr,  tyg_DONAT_MONY,      tyg_PRIVT_DONA,      i_NTMP2,      i_NTMP3 );
   *)

   i_return := 0;
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
   i_nTemp00 := 0;
   i_nTemp01 := 0;
   //tyg_DONAT_MONY  :  법정기부금
   //tad_WKINCM_MN  : 근로소득
   //tyg_PRIVT_DONA  : 50%
   //tyg_ALL_DONA  : 10%
   //tyg_GOVE_DONA  : 정치자금
   //정치자금 100만원 공제, 이상금액은 근로소득에서 공제..정치하는놈덜 도독놈..지그들 돈은 다 공제할라고..
   // 변수1 : (근로소득 - 법정기부금) * 0.5  ==> 50%기부금에 대한 한도금액
   // 변수2  : 50% 기부금
   // 변수3 : 50%기부금에대한 공제액 == > IF 변수2 > 변수1 THEN  변수1
   if Copy(ADJ_DT, 1, 4) = '2004' then
   begin
      i_nTemp00 := Return_Gibu_Org(tad_ID, Copy(ADJ_DT, 1, 4));
      i_nTemp01 := Return_Gibu_Org1(tad_ID, '20040312');
   end
   else
   begin
      i_nTemp00 := Return_Gibu_Org(tad_ID, Copy(ADJ_DT, 1, 4));
   end;
   i_nTemp00 := i_nTemp00 - i_nTemp01;
   if i_nTemp00 > 100000 then
   begin
      i_NTMP4 := i_nTemp00 - 100000;
      tad_OUTGO2_D := 100000;
   end
   else
   begin
      tad_OUTGO2_D := i_nTemp00;
      i_NTMP4 := 0;
   end;

   tyg_DONAT_MONY := tyg_DONAT_MONY + (i_NTMP4 + i_nTemp01);
   //법정=법정+정치

   if tyg_DONAT_MONY > tad_WKINCM_MN then
      tyg_DONAT_MONY := tad_WKINCM_MN; //한도내 법정기부

   if (tyg_PRIVT_DONA > 0) then
   begin
      i_NTMP1 := Trunc((tad_WKINCM_MN - tyg_DONAT_MONY) * 0.5); // 50% 한도금
      i_NTMP2 := tyg_PRIVT_DONA;
      if i_NTMP2 > i_NTMP1 then
         i_NTMP2 := i_NTMP1;
   end;

   tyg_ALL_DONA := tyg_ALL_DONA + tbf_FND_OUTGO; //10%기부금에 전월 기부금 합계
   ///추가지급금 합계 구함.
   tyg_ALL_DONA := tyg_ALL_DONA + get_Other_Pay(tad_ID, ADJ_DT, '12');
   if (tyg_ALL_DONA > 0) then
   begin
      i_NTMP1 := Trunc((tad_WKINCM_MN - tyg_DONAT_MONY - i_NTMP2) * 0.1); // 10%   한도
      if tyg_ALL_DONA > i_NTMP1 then
         i_NTMP3 := i_NTMP1
      else
         i_NTMP3 := tyg_ALL_DONA;
   end;
   i_return := tyg_DONAT_MONY + i_NTMP2 + i_NTMP3;
   //    법정기부 +  50 + 10

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   Result := i_return;
end;

function Return_Gibu_Org1(ID, YEAR: string): LongInt;
var
   wADOQuery: TADOQuery;
   iResult: LongInt;
begin
   iResult := 0;
   wADOQuery := TADOQuery.Create(Application);
   wADOQuery.Connection := GBDMS.ADOConnection1;
   with wADOQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT SUM(GIBU_MONEY) GIBU_MONEY FROM GBYRGIBU ');
      Sql.Add(' where ID = ' + '''' + Trim(ID) + ''' ');
      Sql.Add('   AND GIBU_DATE  BETWEEN ''20040101'' and  ''' + Trim(YEAR) + ''' ');
      Sql.Add('   AND GIBU_TYPE = ''C'' ');
      Open;
      iResult := Fields[0].AsInteger
   end;
   wADOQuery.Destroy;
   Result := iResult;
end;

{/*=================================================================
      신용카드사용 공제액 산출 함수
  ================================================================*/}

procedure fn_get_credit;
var
   m_TempCred: LongInt;
begin
   ///* 신용카드 등 공제대상액 */
   // 신용카드 + 직불카드 + 지로 + 현금 영수증
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;

   i_NTMP3 := Trunc(tad_WKINCM * 0.2); // 총급여의 20%
   if i_NTMP3 > 5000000 then
      i_NTMP3 := 5000000; //500만원 한도  비교....

   tcr_CREDIT3 := tyg_CREDITCARD + tyg_CREDITCARD2 + tyg_CREDITCARD3 + tyg_CREDITCARD4;

   //기타기부금에서 카드 정보 마이너스 처리
   tcr_CREDIT3 := tcr_CREDIT3 - get_Other_Pay(tad_ID, ADJ_DT, '7');

   i_NTMP1 := (tcr_CREDIT3 - Trunc(tad_WKINCM * 0.1)); //공제대상금액 - (총급여액 * 10%)

   i_NTMP2 := Trunc(i_NTMP1 * 0.2);

   //if i_NTMP3 >  i_NTMP2 then   i_NTMP2 :=  i_NTMP3;
   if i_NTMP3 < i_NTMP2 then
      i_NTMP2 := i_NTMP3;

   if i_NTMP2 < 0 then
      i_NTMP2 := 0;

   tad_CREDIT_D := i_NTMP2;

   m_List.Items.Add('신용카드 : ' + FormatFloat('#,###', tad_CREDIT_D));
   m_List.Repaint;
end;

{/*-------------------------------------------------------------------*
 * 신용카드 공제관련  금액들을 TABLE(GBYCREDT) 에 저장하는 함수      *
 *-------------------------------------------------------------------*/}

procedure fn_create_gbycredt;
begin
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   Query3.LockType := ltBatchOptimistic;

   with Query3 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' DELETE GBYCREDT  ');
      Sql.Add(' WHERE ADJMT_DT = ' + '''' + Trim(ADJ_DT) + ''' ');
      Sql.Add('   AND ID       = ' + '''' + Trim(tad_ID) + ''' ');
      ExecSql;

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
      m_Memo.Text := '';
      m_Memo.Text := Sql.Text;
      ExecSql;
   end;
   Query3.Close;
   Query3.Free;
end;

{/*-------------------------------------------------------------------*
 * 세액 공제 금액들을 구하는 함수                                  *
 *-------------------------------------------------------------------*/}

procedure fn_get_tax_ded;
begin
   i_NTMP1 := 0;

   //     if ( tad_JOBTYPE_CD <> '10')  and
   //        ( tad_JOBTYPE_CD <> '11')  and
   //        ( tad_JOBTYPE_CD <> '20')  and
   //        ( tad_JOBTYPE_CD <> '21')  then
   begin
      ///* 차감소득금액 */
      tad_GAP_IC_MN := tad_WKINCM_MN -
         (tad_BASE_D + //* 기초공제            21   */
         tad_SPSE_D + //* 배우자공제          22   */
         tad_FAMILY_D + //* 부양가족공제        23   */
         tad_HDC_D + //* 장애자공제          24   */
         tad_ROLD_D + //* 경로우대공제        27   */
         tad_WOMAN_D + //* 부녀자공제          28   */
         tad_BRNGUP_D + //* 자녀양육공제        29   */
         tad_RARE_D + //* 소수공제            30   */
         tyg_NPEN_INS2); //개인연금보험료
      if tad_STD_D <> 0 then
         tad_GAP_IC_MN := tad_GAP_IC_MN - tad_STD_D
      else
         tad_GAP_IC_MN := tad_GAP_IC_MN - tad_SUM_ST_D; //* 계표준공제          19   */

      if (tad_GAP_IC_MN < 0) then
      begin
         tad_GAP_IC_MN := 0;
      end;

      m_List.Items.Add('차감소득금액 : ' + FormatFloat('#,###', tad_GAP_IC_MN));
      m_List.Repaint;

      ///* 연금저축　소득공제 72만원 한도 */
      tad_PEN_SVG_D := Trunc(tyg_PSN_PEN * 0.4); ///* 공제테이블의 개인연금의 40% */
      if (tad_PEN_SVG_D > 720000) then
         tad_PEN_SVG_D := 720000;

      m_List.Items.Add('연금저축 : ' + FormatFloat('#,###', tad_PEN_SVG_D));
      m_List.Repaint;

      ///* 종합소득　과세표준　및　세율 */
      tad_TAXST_MN := (tad_GAP_IC_MN - (tad_PEN_SVG_D + tad_SPACE3 + tad_SPACE2 + tad_CREDIT_D + tad_FR_WK_D));

      m_List.Items.Add('종합과세표준 : ' + FormatFloat('#,###', tad_TAXST_MN));
      m_List.Repaint;
   end;

   if (tad_TAXST_MN < 0) then
      tad_TAXST_MN := 0;

   ///** 산출세액　계산처리　   SECTION  **/
   tad_COMPUT_TAX := fn_get_adj_taxrate(tad_TAXST_MN);

   m_List.Items.Add('산출세액 : ' + FormatFloat('#,###', tad_COMPUT_TAX));
   m_List.Repaint;

   ///** 근로소득세액　공제   SECTION  **/
//     if ( tad_JOBTYPE_CD <> '10')  and
//        ( tad_JOBTYPE_CD <> '11')  and
//        ( tad_JOBTYPE_CD <> '20')  and
//        ( tad_JOBTYPE_CD <> '21')  then
   begin
      if (tad_COMPUT_TAX > 500000) then ///* 산출세액이 50만원보다 크면 */
      begin
         tad_WK_TAX_D := Trunc((tad_COMPUT_TAX - 500000) * 0.3);
         tad_WK_TAX_D := tad_WK_TAX_D + 275000;
      end
      else
         tad_WK_TAX_D := Trunc(tad_COMPUT_TAX * 0.55);

      if (tad_WK_TAX_D > 500000) then
         tad_WK_TAX_D := 500000;

      ///** 저축세액 공제(기금출연금) SECTION  **/
      //tad_SVG_TAX_DM := ( tys_PY_FUND_MN +  tyg_FUND_OUTGO +  tbf_FND_OUTGO );

      //dce_dbgwrite (DCE_LOG_ERROR,"<기금출연금>. ID = %s, SVG_TAX_DM = %d, PY_FUND_MN = %d, FUND_OUTGO = %d, FND_OUTGO = %d \n",
      //        tad_ID.arr,  tad_SVG_TAX_DM, tys_PY_FUND_MN,      tyg_FUND_OUTGO,      tbf_FND_OUTGO );

      if (tad_COMPUT_TAX > 0) then
      begin
         if (tad_COMPUT_TAX < tad_WK_TAX_D) then
            tad_SVG_TAX_DM := 0
         else
            i_NTMP1 := (tad_COMPUT_TAX - tad_WK_TAX_D);
      end;

      if (i_NTMP1 < tad_SVG_TAX_DM) then ///* 기금출연금(i_NTMP1)이 저축세액공제기금(tad_SVG_TAX_DM)보다 작으면 */
         tad_SVG_TAX_DM := i_NTMP1;

      ///** 주택차입금 상환공제 SECTION  **/
      //tad_HOUSE_LOAN := Trunc(tyg_NOTSLD_HSE * 0.3) ; ///* 주택차입금미분양 = 미분양주택 * 0.3 */
      //tad_HOUSE_LOAN := Trunc(tyg_HOUSE_FUND2 * 0.3) ;
      //if tad_HOUSE_LOAN < 0 then tad_HOUSE_LOAN := 0;
      // 장기 차입금이자 취득에대한 ㅊ입금
      tad_HOUSE_LOAN := Trunc((tyg_HOUSE_FUND5 + tyg_HOUSE_FUND6) * 0.3);
      if tad_HOUSE_LOAN < 0 then
         tad_HOUSE_LOAN := 0;

      (*
                ///** 근로자주식저축세액공제 SECTION  **/
                if ( tyg_STOCK_SVG >= 20000000 ) then
                     tad_STOSVG_D := Trunc(20000000 * 0.05)
                else
                     tad_STOSVG_D := Trunc(tyg_STOCK_SVG * 0.05) ;
      *)

                ///** 세액공제계 SECTION  **/
      tad_TAX_D_SUM := (tad_FR_PY_TAX + //* 외국납부세액        35   */
         tad_WK_TAX_D + //* 근로소득세액공제    36   */
         tad_SVG_TAX_DM + //* 저축세액공제기금    37   */
         tad_HOUSE_LOAN + //+       //* 주택차입금미분양    38   */
         tad_OUTGO2_D); //* 정기기부금세액공제        40   */

      m_List.Items.Add('세액공제계 : ' + FormatFloat('#,###', tad_TAX_D_SUM));
      m_List.Repaint;

   end;

   //*-----------------------------------------*
   //     소득　결정세액 (산출세액-세액공제계)
   //**------------------------------------------*/
(*
   if ( tad_JOBTYPE_CD = '10')  or
      ( tad_JOBTYPE_CD = '11')  or
      ( tad_JOBTYPE_CD = '20')  or
      ( tad_JOBTYPE_CD = '21')  then
   begin
        ///* 소득결정세액        46  =  산출세액            34   */
        tad_INCM_DCSN  := tad_COMPUT_TAX ;
        tad_FR_PY_TAX  := 0;      //* 외국납부세액        35   */
        tad_WK_TAX_D   := 0;      //* 근로소득세액공제    36   */
        tad_SVG_TAX_DM := 0;      //* 저축세액공제기금    37   */
        tad_HOUSE_LOAN := 0;      //* 주택차입금미분양    38   */
        tad_TAX_D_SUM := ( tad_FR_PY_TAX  +       //* 외국납부세액        35   */
                           tad_WK_TAX_D   +       //* 근로소득세액공제    36   */
                           tad_SVG_TAX_DM +       //* 저축세액공제기금    37   */
                           tad_OUTGO2_D   +
                           tad_HOUSE_LOAN ); //+       //* 주택차입금미분양    38   */
        tad_INCM_DCSN  := ( tad_COMPUT_TAX -  tad_TAX_D_SUM ) ; ///* 산출세액 34 - 세액공제및감면계 45 */
   end
   else
*)
   tad_INCM_DCSN := cut_10(tad_COMPUT_TAX - tad_TAX_D_SUM); ///* 산출세액 34 - 세액공제및감면계 45 */

   m_List.Items.Add('산출세액 : ' + FormatFloat('#,###', tad_INCM_DCSN));
   m_List.Repaint;

   //*--------------------------------*
   //     결정  농어촌　특별세
   //**--------------------------------*/
   if (tad_HOUSE_LOAN > 0) then ///* 주택차입금미분양    38   */
      ///* 결정농어촌특별세    47   */
      tad_DC_SPC_TAX := Trunc(tad_HOUSE_LOAN * 0.2);

   m_List.Items.Add('농어촌특별세 : ' + FormatFloat('#,###', tad_DC_SPC_TAX));
   m_List.Repaint;

   i_NTMP3 := 0;
   i_NTMP4 := 0;
   if (tad_SPACE2 > 0) then
   begin
      i_NTMP3 := fn_get_adj_taxrate(tad_SPACE2 + tad_TAXST_MN);
      i_NTMP4 := fn_get_adj_taxrate(tad_TAXST_MN);
      tad_DC_SPC_TAX := cut_10(tad_DC_SPC_TAX + Trunc((i_NTMP3 - i_NTMP4) * 0.2));
   end;
   //*--------------------------------*
   //     결정  주민세
   //**--------------------------------*/
   if (tad_INCM_DCSN > 1) then ///* 소득결정세액        46   */
      ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
      tad_DC_R_TAX := cut_10(Trunc(tad_INCM_DCSN * 0.1))
   else
   begin
      tad_INCM_DCSN := 0; //* 소득결정세액        46   */
      tad_DC_SPC_TAX := 0; //* 결정농어촌특별세    47   */
      tad_DC_R_TAX := 0; //* 결정주민세          48   */
   end;

   m_List.Items.Add('결정주민세 : ' + FormatFloat('#,###', tad_DC_R_TAX));
   m_List.Repaint;

   //*--------------------------------*
   //     차감징수　소득세
   //**--------------------------------*/
   ///* 차감징수소득세   55   */
   tad_GAP_JITAX := tad_INCM_DCSN ///* 소득결정세액        46   */
   - (tad_NOW_JITAX + ///* 현근무지징수소득세  49   */
      tad_PRE_JITAX); ///* 전근무지징수소득세  52   */

   tad_GAP_JITAX := cut_10(tad_GAP_JITAX);

   m_List.Items.Add('차감징수세액 소득세 : ' + FormatFloat('#,###', tad_GAP_JITAX));
   m_List.Repaint;

   //*--------------------------------*
   //     차감징수　농어촌　특별세
   //**--------------------------------*/
   ///* 차감징수농어촌특별세56   */
   tad_GAP_JSTAX := tad_DC_SPC_TAX //* 결정농어촌특별세    47   */
   - (tad_NOW_JSTAX + //* 현근무지징수농어촌특별세 50 */
      tad_PRE_JSTAX); //* 전근무지징수농어촌특별세 53 */

   tad_GAP_JSTAX := cut_10(tad_GAP_JSTAX);

   m_List.Items.Add('차감징수농어촌특별세 : ' + FormatFloat('#,###', tad_GAP_JSTAX));
   m_List.Repaint;

   //*--------------------------------*
   //     차감징수　주민세
   //**--------------------------------*/
   //* 차감징수주민세      57   */
   tad_GAP_JRTAX := tad_DC_R_TAX //* 결정주민세          48 */
   - (tad_NOW_JRTAX + //* 현근무지징수주민세  51 */
      tad_PRE_JRTAX); //* 전근무지징수주민세  54 */

   tad_GAP_JRTAX := cut_10(tad_GAP_JRTAX);

   m_List.Items.Add('차감징수주민세 : ' + FormatFloat('#,###', tad_GAP_JRTAX));
   m_List.Repaint;

end;

{/*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*/}

function fn_get_adj_taxrate(amt: LongInt): LongInt;
var
   i_return: LongInt;
   tax_TAX_RATE, tax_YR_FMONY, tax_TAX_NUJIN: LongInt;
begin
   i_return := 0;
   i_NTMP1 := 0;

   if (amt <= 0) then ///* 과세표준금액 == 0  */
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
      Sql.Add('  FROM   GBYTAXRAT                      ');
      //Sql.Add('  FROM   GBTAXRAT                      ');
      Sql.Add('  WHERE   YR_FMONY <= ' + FloattoStr(i_NTMP1) + '  ');
      Sql.Add('    AND   YR_TMONY >= ' + FloattoStr(i_NTMP1) + '  ');
      m_Memo.Text := '';
      m_Memo.Text := Sql.Text;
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
   //i_return  := cut_10( i_return - tax_TAX_NUJIN );

    //dce_dbgwrite (DCE_LOG_ERROR,"<급여 산출 세액>. ID = %s, FMONY = %d, TMONY = %d, RATE = %d, NUJIN = %d, i_return = %d \n",
    //                                           tad_ID.arr, tax_YR_FMONY, tax_YR_TMONY, tax_TAX_RATE, tax_TAX_NUJIN,i_return );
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
   g_error := update_tax_gbyradjt; ///*     연말정산 table              */
   Result := g_error;
   (*
       if ( g_error = TRUE ) then
       begin
           //printf( "\n(update 실패),ID = %s, g_error = %d, ERROR", tad_ID.arr, g_error );
           //dce_dbgwrite (DCE_LOG_ERROR,"<%04d>. ROLLBACK. ID = %s, g_error = %d \n",
           //                                           sqlca.sqlcode,  tad_ID.arr, g_error );
           Result := False;
       end
       else
       begin
           //printf( "\n(update 성공),ID = %s, g_error = %d, SUCCESS", tad_ID.arr, g_error );
           //dce_dbgwrite (DCE_LOG_ERROR,"<%04d>. COMMIT. ID = %s, g_error = %d \n",
           //                                       sqlca.sqlcode,  tad_ID.arr, g_error);
           Result  := True;
       end;
   *)
end;

{/*----------------------------------------------------------------------------*
 *     세금계산 실적 저장                                                     *
 *----------------------------------------------------------------------------*/}

function update_tax_gbyradjt: Integer;
begin
   Query3 := TADOQuery.Create(Application);
   Query3.Connection := GBDMS.ADOConnection1;
   try
      with Query3 do
      begin
         Close;
         Sql.Clear;
         Sql.Add(' UPDATE  GBYRADJT SET ');
         Sql.Add('     NOW_PY_SUM     =  ' + FloatToStr(tad_NOW_PY_SUM) + '  ,'); //* 현근무지급여총액     1   */
         Sql.Add('     NOW_B_SUM      =  ' + FloatToStr(tad_NOW_B_SUM) + '   ,'); //* 현근무지상여총액     2   */
         Sql.Add('     PRE_PY_SUM     =  ' + FloatToStr(tad_PRE_PY_SUM) + '  ,'); //* 전근무지급여총액     3   */
         Sql.Add('     PRE_B_SUM      =  ' + FloatToStr(tad_PRE_B_SUM) + '   ,'); //* 전근무지상여총액     4   */
         Sql.Add('     PRE_PY_SUM1    =  ' + FloatToStr(tad_PRE_PY_SUM1) + ' ,'); //* 전근무지급여총액     5   */
         Sql.Add('     PRE_B_SUM2     =  ' + FloatToStr(tad_PRE_B_SUM2) + '  ,'); //* 전근무지상여총액     6   */
         Sql.Add('     YMVAC_ALW      =  ' + FloatToStr(tad_YMVAC_ALW) + '   ,'); //* 년월차및휴일수당     7   */
         Sql.Add('     ATT_ALW        =  ' + FloatToStr(tad_ATT_ALW) + '     ,'); //* 정근수당             8   */
         Sql.Add('     OTH_NTAX       =  ' + FloatToStr(tad_OTH_NTAX) + '    ,'); //* 기타비과세           9   */
         Sql.Add('     WKINCM         =  ' + FloatToStr(tad_WKINCM) + '      ,'); //* 근로소득            10   */
         Sql.Add('     INSMONY_D      =  ' + FloatToStr(tad_INSMONY_D) + '   ,'); //* 보험료공제액        11   */
         Sql.Add('     MEDMONY_D      =  ' + FloatToStr(tad_MEDMONY_D) + '   ,'); //* 의료비공제액        12   */
         Sql.Add('     EDUMONY_D      =  ' + FloatToStr(tad_EDUMONY_D) + '   ,'); //* 교육비공제액        13   */
         Sql.Add('     HOUSE_FUND     =  ' + FloatToStr(tad_HOUSE_FUND) + '  ,'); //* 주택자금            14   */
         Sql.Add('     WKINCM_D       =  ' + FloatToStr(tad_WKINCM_D) + '    ,'); //* 근로소득공제        15   */
         Sql.Add('     OUTGO_D        =  ' + FloatToStr(tad_OUTGO_D) + '     ,'); //* 기부금              16   */
         Sql.Add('     OUTGO2_D       =  ' + FloatToStr(tad_OUTGO2_D) + '     ,'); //* 기부금              16   */
         Sql.Add('     SPARE2_D       =  ' + FloatToStr(tad_SPARE2_D) + '    ,'); //* 경비예비2           17   */
         Sql.Add('     WKINCM_MN      =  ' + FloatToStr(tad_WKINCM_MN) + '   ,'); //* 근로소득금액        18   */
         Sql.Add('     SUM_ST_D       =  ' + FloatToStr(tad_SUM_ST_D) + '    ,'); //* 계표준공제          19   */
         Sql.Add('     STD_D          =  ' + FloatToStr(tad_STD_D) + '    ,'); //* 계표준공제          19   */
         Sql.Add('     SPACE          =  ' + FloatToStr(tyg_NPEN_INS2) + '    ,');
         //* 개인연금보험료              20   */
         Sql.Add('     BASE_D         =  ' + FloatToStr(tad_BASE_D) + '      ,'); //* 기초공제            21   */
         Sql.Add('     SPSE_D         =  ' + FloatToStr(tad_SPSE_D) + '      ,'); //* 배우자공제          22   */
         Sql.Add('     FAMILY_D       =  ' + FloatToStr(tad_FAMILY_D) + '    ,'); //* 부양가족공제        23   */
         Sql.Add('     HDC_D          =  ' + FloatToStr(tad_HDC_D) + '       ,'); //* 장애자공제          24   */
         Sql.Add('     SPACE2         =  ' + FloatToStr(tad_SPACE2) + '      ,'); //* 공란2               25   */
         Sql.Add('     SPACE3         =  ' + FloatToStr(tad_SPACE3) + '      ,'); //* 공란3               26   */
         Sql.Add('     ROLD_D         =  ' + FloatToStr(tad_ROLD_D) + '      ,'); //* 경로우대공제        27   */
         Sql.Add('     WOMAN_D        =  ' + FloatToStr(tad_WOMAN_D) + '     ,'); //* 부녀자공제          28   */
         Sql.Add('     BRNGUP_D       =  ' + FloatToStr(tad_BRNGUP_D) + '    ,'); //* 자녀양육공제        29   */
         Sql.Add('     RARE_D         =  ' + FloatToStr(tad_RARE_D) + '      ,'); //* 소수공제            30   */
         Sql.Add('     PEN_SVG_D      =  ' + FloatToStr(tad_PEN_SVG_D) + '   ,'); //* 연금저축소득공제    31   */
         Sql.Add('     GAP_IC_MN      =  ' + FloatToStr(tad_GAP_IC_MN) + '   ,'); //* 차감소득금액        32   */
         Sql.Add('     TAXST_MN       =  ' + FloatToStr(tad_TAXST_MN) + '    ,'); //* 과세표준금액        33   */
         Sql.Add('     COMPUT_TAX     =  ' + FloatToStr(tad_COMPUT_TAX) + '  ,'); //* 산출세액            34   */
         Sql.Add('     FR_PY_TAX      =  ' + FloatToStr(tad_FR_PY_TAX) + '   ,'); //* 외국납부세액        35   */
         Sql.Add('     WK_TAX_D       =  ' + FloatToStr(tad_WK_TAX_D) + '    ,'); //* 근로소득세액공제    36   */
         Sql.Add('     SVG_TAX_DM     =  ' + FloatToStr(tad_SVG_TAX_DM) + '  ,'); //* 저축세액공제기금    37   */
         Sql.Add('     HOUSE_LOAN     =  ' + FloatToStr(tad_HOUSE_LOAN) + '  ,'); //* 주택차입금미분양    38   */
         Sql.Add('     FR_WK_D        =  ' + FloatToStr(tad_FR_WK_D) + '     ,'); //* 국외근로소득공제    39   */
         Sql.Add('     STOSVG_D       =  ' + FloatToStr(tad_STOSVG_D) + '    ,'); //* 주식저축공제        40   */
         Sql.Add('     TAX_DCNT       =  ' + FloatToStr(tad_TAX_DCNT) + '    ,'); //* 세액감면            41   */
         Sql.Add('     TAX_S1         =  ' + FloatToStr(tad_TAX_S1) + '      ,'); //* 세액공제예비１      42   */
         Sql.Add('     TAX_S2         =  ' + FloatToStr(tad_TAX_S2) + '      ,'); //* 세액공제예비２      43   */
         Sql.Add('     OTH_TAX_D      =  ' + FloatToStr(tad_OTH_TAX_D) + '   ,'); //* 기타세액공제        44   */
         Sql.Add('     TAX_D_SUM      =  ' + FloatToStr(tad_TAX_D_SUM) + '   ,'); //* 세액공제및감면계    45   */
         Sql.Add('     INCM_DCSN      =  ' + FloatToStr(tad_INCM_DCSN) + '   ,'); //* 소득결정세액        46   */
         Sql.Add('     DC_SPC_TAX     =  ' + FloatToStr(tad_DC_SPC_TAX) + '  ,'); //* 결정농어촌특별세    47   */
         Sql.Add('     DC_R_TAX       =  ' + FloatToStr(tad_DC_R_TAX) + '    ,'); //* 결정주민세          48   */
         Sql.Add('     NOW_JITAX      =  ' + FloatToStr(tad_NOW_JITAX) + '   ,'); //* 현근무지징수소득세  49   */
         Sql.Add('     NOW_JSTAX      =  ' + FloatToStr(tad_NOW_JSTAX) + '   ,'); //* 현근무지징수농어촌특별세 */
         Sql.Add('     NOW_JRTAX      =  ' + FloatToStr(tad_NOW_JRTAX) + '   ,'); //* 현근무지징수주민세  51   */
         Sql.Add('     PRE_JITAX      =  ' + FloatToStr(tad_PRE_JITAX) + '   ,'); //* 전근무지징수소득세  52   */
         Sql.Add('     PRE_JSTAX      =  ' + FloatToStr(tad_PRE_JSTAX) + '   ,'); //* 전근무지징수농어촌특별세 */
         Sql.Add('     PRE_JRTAX      =  ' + FloatToStr(tad_PRE_JRTAX) + '   ,'); //* 전근무지징수주민세  54   */
         Sql.Add('     GAP_JITAX      =  ' + FloatToStr(tad_GAP_JITAX) + '   ,'); //* 차감징수소득세      55   */
         Sql.Add('     GAP_JSTAX      =  ' + FloatToStr(tad_GAP_JSTAX) + '   ,'); //* 차감징수농어촌특별세56   */
         Sql.Add('     GAP_JRTAX      =  ' + FloatToStr(tad_GAP_JRTAX) + '   ,'); //* 차감징수주민세      57   */
         Sql.Add('     LST_SAL        =  ' + FloatToStr(tad_LST_SAL) + '     ,'); //* 최종월정급여　      58   */
         Sql.Add('     SPARE1         =  ' + FloatToStr(tad_SPARE1) + '      ,'); //* 예비1               59   */
         Sql.Add('     SPARE2         =  ' + FloatToStr(tad_SPARE2) + '      ,'); //* 예비2               60   */
         Sql.Add('     EDIT_DT        =  CONVERT(CHAR(8),GETDATE(),112)       ,'); //* 수정일                  */
         Sql.Add('     EDIT_ID        =  ' + '''' + Trim(ID_WK) + '''         ,'); //* 수정자                  */
         Sql.Add('     GUI_FDT        =  ' + '''' + Trim(tad_GUI_FDT) + '''   ,'); //* 귀속년도 시작일자*/
         Sql.Add('     GUI_TDT        =  ' + '''' + Trim(tad_GUI_TDT) + '''   ,'); //* 귀속년도 종료일자*/
         Sql.Add('     CREDIT_D       =  ' + FloatToStr(tad_CREDIT_D) + '     ,'); //* 신용카드공제액             */
         Sql.Add('     SMALL_CNT      =  ' + FloatToStr(tad_SMALL_CNT) + '   ,'); //* 최종월정급여　      58   */
         Sql.Add('     MIDDLE_CNT     =  ' + FloatToStr(tad_MIDDLE_CNT) + '  ,'); //* 예비1               59   */
         Sql.Add('     UNI_CNT        =  ' + FloatToStr(tad_UNI_CNT) + '     ,'); //* 예비2               60   */
         Sql.Add('     HMV_SUM        =  ' + FloatToStr(tad_HMV_SUM) + '     ,'); //* 예비2               60   */
         Sql.Add('     NOW_BB_SUM     =  ' + FloatToStr(tad_NOW_BB_SUM) + '  ,'); //* 예비2               60   */
         Sql.Add('     PRE_BB_SUM     =  ' + FloatToStr(tad_PRE_BB_SUM) + '   '); //* 예비2               60   */
         Sql.Add(' WHERE ID          = ' + '''' + Trim(tad_ID) + '''   ');
         Sql.Add('   AND ADJMT_DT    = ' + '''' + Trim(ADJ_DT) + '''   ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         ExecSql;
         Result := 1;
         Close;
         Free;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         //SHOWMESSAGE('AAAA');
         pub_ErrMsg := E.Message;
         Query3.Close;
         Query3.Free;
      end;
   end;
end;

///*----------------------------------------------------------------------------*
// *    연말정산에 사용되는 변수를 모두지운다                                   *
// *----------------------------------------------------------------------------*/

procedure clear_adj_all_variables;
begin
   g_error := 0; //*  sql error              */
   i_NO_TAX := 0;

   c_CTMP1 := ''; //* 문자변수1         */
   c_CTMP2 := ''; //* 문자변수2         */
   t_ZIPCD := ''; //*   우편번호        */
   t_ADDRESS := ''; //*   주소            */

   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;

   //* 전근무지 급여 내역 */
   tbf_ID := ''; //* 개인번호         */
   tbf_ADJMT_DT := ''; //* 정산년도         */
   tbf_PRWRK_SEQ := 0; //* 전근무지순번     */
   tbf_PRWRK_CD := ''; //* 전근무지코드     */
   tbf_BUISNO := ''; //* 사업자등록번호   */
   tbf_CO_NM := ''; //* 사업자명         */
   tbf_JOBTYPE_CD := ''; //* 직종코드         */
   tbf_NM := ''; //* 성명             */
   tbf_SSN := ''; //* 주민등록번호     */
   tbf_JOBTYPE1_CD := ''; //* 대분직종코드     */
   tbf_POSRK_CD := ''; //* 직급코드         */
   tbf_NEW_PYSTEP := ''; //* 호봉             */
   tbf_OLD_PYSTEP := ''; //* 호봉(OLD)        */
   tbf_CU_DUTY_CD := ''; //* 현재직책코드     */
   tbf_COST_UNT_CD := ''; //* 책임회계단위코드 */
   tbf_IN_HOSPI_DT := ''; //* 입사일자         */
   tbf_PY_SUM := 0; //* 급여총액     1   */
   tbf_BNS_SUM := 0; //* 상여총액     2   */
   tbf_INSMONY := 0; //* 보험료       3   */
   tbf_CARE_MONY := 0; //* 의료비       4   */
   tbf_EDU_MONY := 0; //* 교육비       5   */
   tbf_NEEDMNY1 := 0; //* 필요경비１   6   */
   tbf_NEEDMNY2 := 0; //* 필요경비２   7   */
   tbf_WKINCM := 0; //* 근로소득     8   */
   tbf_FND_OUTGO := 0; //* 기금출연     9   */
   tbf_HOUSE_FND := 0; //* 주택자금    10   */
   tbf_SSVING := 0; //* 증권저축    11   */
   tbf_PENS_SVG := 0; //* 연금저축    12   */
   tbf_TAX_D_1 := 0; //* 세액공제1   13   */
   tbf_TAX_D_2 := 0; //* 세액공제２  14   */
   tbf_INCOM_TAX := 0; //* 소득세      15   */
   tbf_RESID_TAX := 0; //* 주민세      16   */
   tbf_SPARE_1 := 0; //* 여분1       17   */
   tbf_SPARE_2 := 0; //* 여분2       18   */
   tbf_SPARE_3 := 0; //* 여분3       19   */
   tbf_SPARE_4 := 0; //* 여분4       20   */

   //* 년별급여집계 */
   tys_PY_YR := ''; //* 급여년도                 */
   tys_ID := ''; //* 개인번호                 */
   tys_JOBTYPE1_CD := ''; //* 대분직종코드             */
   tys_JOBTYPE_CD := ''; //* 직종코드                 */
   tys_POSRK_CD := ''; //* 직급코드                 */
   tys_NEW_PYSTEP := ''; //* 호봉                     */
   tys_CU_DUTY_CD := ''; //* 현재직책코드             */
   tys_COST_UNT_CD := ''; //* 책임회계단위코드         */
   tys_IN_HOSPI_DT := ''; //* 입사일자                 */
   tys_PYMT_HUND := 0; //* 본봉100%                 1 */
   tys_PYMT_BON := 0; //* 본봉                     2 */
   tys_DUTY_ALW := 0; //* 직책수당                 3 */
   tys_JOB_ALW := 0; //* 직무수당                 4 */
   tys_TRT_ALW := 0; //* 진료수당                 5 */
   tys_PRTRT_ALW := 0; //* 지정진료수당             6 */
   tys_TECH_ALW := 0; //* 기술수당                 7 */
   tys_MNTR_ALW := 0; //* 출납수당                 8 */
   tys_SPEC_ALW := 0; //* 별정수당                 9 */
   tys_AUDT_ALW := 0; //* 감사수당                10 */
   tys_SEC_ALW := 0; //* 비서수당                11 */
   tys_LDR_ALW := 0; //* 반장수당                12 */
   tys_FXMN_ALW := 0; //* 정액수당                13 */
   tys_LTERM_ALW := 0; //* 장기근속수당            14 */
   tys_LVSPRT_ALW := 0; //* 가계보조수당            15 */
   tys_MEAL_SPRT_M := 0; //* 급식보조비              16 */
   tys_TRAF_SPRT_M := 0; //* 교통보조비              17 */
   tys_FAMLY_ALW := 0; //* 가족수당                18 */
   tys_DNGR_ALW := 0; //* 위험수당                19 */
   tys_DWOO_ALW := 0; //* 대우수당             */
   tys_OTH1_ALW := 0; //* 기타수당1               20 */
   tys_OTH2_ALW := 0; //* 기타수당2               21 */
   tys_OTH3_ALW := 0; //* 기타수당3               22 */
   tys_OTHER_PY1 := 0; //* 기타지급1               23 */
   tys_OTHER_PY2 := 0; //* 기타지급2               24 */
   tys_TEEN_FEE := 0; //* 중고학자금              25 */
   tys_UNIV_SPRT := 0; //* 대학학비보조            26 */
   tys_PRMT_ALW := 0; //* 업무보조비              27 */
   tys_HOLI_ALW := 0; //* 휴일근무수당            28 */
   tys_OT_ALW := 0; //* 시간외수당              29 */
   tys_NGT_ALW := 0; //* 야간근무수당            30 */
   tys_NNGT_ALW := 0; //* 통상야근수당            31 */
   tys_PTM_PTMPY := 0; //* 시간제시간급            32 */
   tys_PTM_OTPY := 0; //* 시간제ＯＴ수당          33 */
   tys_BNS := 0; //* 상여금                  34 */
   tys_PTRAIN_MN := 0; //* 체력단련비              35 */
   tys_SPC_BNS := 0; //* 특별상여금              36 */
   tys_ATT_ALW := 0; //* 정근수당                37 */
   tys_INCNTIV := 0; //* 성과급                  38 */
   tys_NOREST_ALW := 0; //* 연월차수당              39 */
   tys_PY_GATAX := 0; //* 급여갑근세              40 */
   tys_PY_TAX_D := 0; //* 급여세액공제            41 */
   tys_PY_FUND_MN := 0; //* 급여기금출연금          42 */
   tys_PY_GATAX_C := 0; //* 급여갑근세징수액        43 */
   tys_PY_RES_TAX := 0; //* 급여주민세징수액        44 */
   tys_BNS_GATAX := 0; //* 상여갑근세              45 */
   tys_BNS_TAX_D := 0; //* 상여세액공제            46 */
   tys_BNS_FUND_MN := 0; //* 상여기금출연            47 */
   tys_BNS_GATAX_C := 0; //* 상여갑근세징수액        48 */
   tys_BNS_RES_TAX := 0; //* 상여주민세              49 */
   tys_JAEH_SVG := 0; //* 재형저축                50 */
   tys_WKER_SVG := 0; //* 근로자장기저축          51 */
   tys_RURAL_TAX := 0; //* 농어촌특별세            52 */
   tys_EXEMPT := 0; //* 비과세                  53 */
   tys_TEACH_MN := 0; //* 교원공제장기급여        54 */
   tys_TEACH_LND := 0; //* 교원공제대출            55 */
   tys_NPEN_MONY := 0; //* 국민연금                56 */
   tys_CAREINS_MN := 0; //* 의료보험료              57 */
   tys_VILBNK_RPY := 0; //* 마을금고상환            58 */
   tys_UNFEE_DED := 0; //* 노조회비                59 */
   tys_DON_DED := 0; //* 기숙사비                60 */
   tys_LFUND_DED := 0; //* 장기발전기금            61 */
   tys_ASCN_DED := 0; //* 간호협회비              62 */
   tys_HAMSU_DED := 0; //* 함수회비                63 */
   tys_PARKI_DED := 0; //* 주차요금                64 */
   tys_BNKLN_DED := 0; //* 은행대출상환            65 */
   tys_DONAT_MONY := 0; //* 기부금                  66 */
   tys_OTH_TENNIS := 0; //* 기타테니스              67 */
   tys_OTH_DR := 0; //* 기타의국                68 */
   tys_OTH_INLAB := 0; //* 기타내과임상            69 */
   tys_OTH_D_MN1 := 0; //* 기타공제1               70 */
   tys_OTH_D_MN2 := 0; //* 기타공제2               71 */
   tys_DEPOSIT := 0; //* 정산예치금              72 */
   tys_BOOK_MAGA := 0; //* 도서잡지대              73 */
   tys_EMP_INS := 0; //* 고용보험                74 */
   tys_INDI_INS := 0; //* 산재보험                75 */
   tys_D_MONY_SUM := 0; //* 공제액계                76 */
   tys_PY_T_SUM := 0; //* 급여총액                77 */
   tys_NETINCOM := 0; //* 실수령액                78 */
   tys_CREDIT_FS := 0; //* 채권가압류              79 */
   tys_ONWTCH_MN := 0; //* 당직비                  80 */
   tys_TVAC_BON := 0; //* 명절휴가비              81 */
   tys_RSRCH_ALW := 0; //* 연구보조비              82 */
   tys_NT_TEACH_S := 0; //* 국고교원보조            83 */
   tys_FX_EDU_S := 0; //* 정액교육지원비          84 */
   tys_TEXT_RSRCH := 0; //* 교재연구비              85 */
   tys_PROF_RSRCH := 0; //* 교수직연구비             */
   tys_PROF_DENBN := 0; //* 교수직치과성과급         */
   tys_TVAC_WKALW := 0; //* 명절근무수당             */
   tys_SP_P_ALW := 0; //* 별정업무보조수당         */
   tys_SP_C_ALW := 0; //* 별정직책수당             */
   tys_SP_E_ALW := 0; //* 별정전문직수당           */
   tys_NORMAL_SAL := 0; //* 통상임금                 */
   tys_DCNT_MONY := 0; //* 진료비감면액(연말정산용) */
   tys_LECT_MONY := 0; //* 강사료(연말정산용)       */

   //* 연말정산공제액내역 */
   tyg_ID := ''; //* 개인번호         */
   tyg_ADJMT_YR := ''; //* 정산년도         */
   tyg_JOBTYPE_CD := ''; //* 직종코드         */
   tyg_NM := ''; //* 성명             */
   tyg_SSN := ''; //* 주민등록번호     */
   tyg_JOBTYPE1_CD := ''; //* 대분직종코드     */
   tyg_POSRK_CD := ''; //* 직급코드         */
   tyg_NEW_PYSTEP := ''; //* 호봉             */
   tyg_OLD_PYSTEP := ''; //* 호봉(OLD)        */
   tyg_CU_DUTY_CD := ''; //* 현재직책코드     */
   tyg_COST_UNT_CD := ''; //* 책임회계단위코드 */
   tyg_IN_HOSPI_DT := ''; //* 입사일자         */
   tyg_INS_MONY := 0; //* 보험료        1  */
   tyg_INS_MONY2 := 0; //* 보험료        1  */
   tyg_INS_MONY3 := 0; //* 보험료        1  */
   tyg_INS_MONY4 := 0; //* 보험료        1  */
   tyg_INS_MONY5 := 0; //* 보험료        1  */
   tyg_CARE_COST := 0; //* 의료비        2  */
   tyg_ROLD_CARE := 0; //* 경로의료비    3  */
   tyg_EDU_COST := 0; //* 교육비        4  */
   tyg_EDU_COST2 := 0; //* 교육비        4  */
   tyg_EDU_COST3 := 0; //* 교육비        4  */
   tyg_EDU_COST4 := 0; //* 교육비        4  */
   tyg_EDU_COST5 := 0; //* 교육비        4  */
   tyg_HOUSE_FUND := 0; //* 주택자금      5  */
   tyg_HOUSE_FUND2 := 0; //* 주택자금      5  */
   tyg_HOUSE_FUND3 := 0; //* 주택자금      5  */
   tyg_HOUSE_FUND4 := 0; //* 주택자금      5  */
   tyg_HOUSE_FUND5 := 0; //* 주택자금      5  */
   tyg_HOUSE_FUND6 := 0; //* 주택자금      5  */
   tyg_HOUSE_FUND7 := 0; //* 주택자금      5  */
   tyg_DONAT_MONY := 0; //* 기부금        6  */
   tyg_PRIVT_DONA := 0; //* 사립기부금    7  */
   tyg_GOVE_DONA := 0; //* 사립기부금    7  */
   tyg_ALL_DONA := 0; //* 전액기부금    8  */
   tyg_PSN_PEN := 0; //* 개인연금      9  */
   tyg_PSN_PEN2 := 0; //* 연금저축불입  9  */
   tyg_FUND_OUTGO := 0; //* 기금출연금   10  */
   tyg_STOCK_SVG := 0; //* 주식저축     11  */
   tyg_NOTSLD_HSE := 0; //* 미분양주택   12  */
   tyg_MOVE_PSN := 0; //* 이사 및 장례비용  */
   tyg_VENTURE_FUND := 0;
   tyg_UNI_CNT := 0;
   tyg_SMALL_CNT := 0;
   tyg_MIDDLE_CNT := 0;

   //* 연말정산 실적 */
   tad_ID := ''; //* 개인번호                     */
   tad_ADJMT_DT := ''; //* 정산일자                     */
   tad_JOBTYPE_CD := ''; //* 직종코드                     */
   tad_NM := ''; //* 성명                         */
   tad_SSN := ''; //* 주민등록번호                 */
   tad_JOBTYPE1_CD := ''; //* 직종구분                     */
   tad_POSRK_CD := ''; //* 직급코드                     */
   tad_NEW_PYSTEP := ''; //* 최신호봉                     */
   tad_OLD_PYSTEP := ''; //* 구호봉                       */
   tad_CU_DUTY_CD := ''; //* 현재직책코드                 */
   tad_COST_UNT_CD := ''; //* 책임회계단위코드             */
   tad_ADDR_ZIP := ''; //* 주소우편번호                 */
   tad_ADDR2 := ''; //* 주소시구동                   */
   tad_ADDR := ''; //* 주소번지                     */
   tad_IN_HOSPI_DT := ''; //* 입사일자                     */
   tad_SPSE := ''; //* 배우자                       */
   tad_DTAX_SPRT := 0; //* 세공제부양가족               */
   tad_SPRT := 0; //* 부양가족                     */
   tad_ROLD_SPRT := 0; //* 경로부양                     */
   tad_ROLD_SPRT2 := 0; //* 경로부양                     */
   tad_CRIPPLE := 0; //* 장애자                       */
   tad_F_HUSEH := ''; //* 여자세대주                   */
   tad_BRNGUP := ''; //* 자녀양육                     */
   tad_WOMAN_D_CLS := ''; //* 부녀자공제                   */
   tad_SPARE_1 := 0; //* 예비1                        */
   tad_SPARE_2 := 0; //* 예비2                        */
   tad_NOW_PY_SUM := 0; //* 현근무지급여총액          1  */
   tad_NOW_B_SUM := 0; //* 현근무지상여총액          2  */
   tad_PRE_PY_SUM := 0; //* 전근무지급여총액          3  */
   tad_PRE_B_SUM := 0; //* 전근무지상여총액          4  */
   tad_PRE_PY_SUM1 := 0; //* 전근무지급여총액          5  */
   tad_PRE_B_SUM2 := 0; //* 전근무지상여총액          6  */
   tad_YMVAC_ALW := 0; //* 년월차및휴일수당          7  */
   tad_ATT_ALW := 0; //* 정근수당                  8  */
   tad_OTH_NTAX := 0; //* 기타비과세                9  */
   tad_WKINCM := 0; //* 근로소득                 10  */
   tad_INSMONY_D := 0; //* 보험료공제액             11  */
   tad_MEDMONY_D := 0; //* 의료비공제액             12  */
   tad_EDUMONY_D := 0; //* 교육비공제액             13  */
   tad_HOUSE_FUND := 0; //* 주택자금                 14  */
   tad_WKINCM_D := 0; //* 근로소득공제             15  */
   tad_OUTGO_D := 0; //* 기부금                   16  */
   tad_OUTGO2_D := 0; //* 기부금                   16  */
   tad_SPARE2_D := 0; //* 경비예비2                17  */
   tad_WKINCM_MN := 0; //* 근로소득금액             18  */
   tad_SUM_ST_D := 0; //* 계표준공제               19  */
   tad_STD_D := 0;
   tad_SPACE := 0; //* 공란　                   20  */
   tad_BASE_D := 0; //* 기초공제                 21  */
   tad_SPSE_D := 0; //* 배우자공제               22  */
   tad_FAMILY_D := 0; //* 부양가족공제             23  */
   tad_HDC_D := 0; //* 장애자공제               24  */
   tad_SPACE2 := 0; //* 공란2                    25  */
   tad_SPACE3 := 0; //* 공란3                    26  */
   tad_ROLD_D := 0; //* 경로우대공제             27  */
   tad_WOMAN_D := 0; //* 부녀자공제               28  */
   tad_BRNGUP_D := 0; //* 자녀양육공제             29  */
   tad_RARE_D := 0; //* 소수공제                 30  */
   tad_PEN_SVG_D := 0; //* 연금저축소득공제         31  */
   tad_GAP_IC_MN := 0; //* 차감소득금액             32  */
   tad_TAXST_MN := 0; //* 과세표준금액             33  */
   tad_COMPUT_TAX := 0; //* 산출세액                 34  */
   tad_FR_PY_TAX := 0; //* 외국납부세액             35  */
   tad_WK_TAX_D := 0; //* 근로소득세액공제         36  */
   tad_SVG_TAX_DM := 0; //* 저축세액공제기금         37  */
   tad_HOUSE_LOAN := 0; //* 주택차입금미분양         38  */
   tad_FR_WK_D := 0; //* 국외근로소득공제         39  */
   tad_STOSVG_D := 0; //* 주식저축공제             40  */
   tad_TAX_DCNT := 0; //* 세액감면                 41  */
   tad_TAX_S1 := 0; //* 세액공제예비１           42  */
   tad_TAX_S2 := 0; //* 세액공제예비２           43  */
   tad_OTH_TAX_D := 0; //* 기타세액공제             44  */
   tad_TAX_D_SUM := 0; //* 세액공제및감면계         45  */
   tad_INCM_DCSN := 0; //* 소득결정세액             46  */
   tad_DC_SPC_TAX := 0; //* 결정농어촌특별세         47  */
   tad_DC_R_TAX := 0; //* 결정주민세               48  */
   tad_NOW_JITAX := 0; //* 현근무지징수소득세       49  */
   tad_NOW_JSTAX := 0; //* 현근무지징수농어촌특별세 50  */
   tad_NOW_JRTAX := 0; //* 현근무지징수주민세       51  */
   tad_PRE_JITAX := 0; //* 전근무지징수소득세       52  */
   tad_PRE_JSTAX := 0; //* 전근무지징수농어촌특별세 53  */
   tad_PRE_JRTAX := 0; //* 전근무지징수주민세       54  */
   tad_GAP_JITAX := 0; //* 차감징수소득세           55  */
   tad_GAP_JSTAX := 0; //* 차감징수농어촌특별세     56  */
   tad_GAP_JRTAX := 0; //* 차감징수주민세           57  */
   tad_LST_SAL := 0; //* 최종월정급여　           58  */
   tad_SPARE1 := 0; //* 예비1                    59  */
   tad_SPARE2 := 0; //* 예비2                    60  */
   tad_GUI_FDT := ''; //* 귀속년도 시작일자         */
   tad_GUI_TDT := ''; //* 귀속년도 종료일자         */
   tad_CREDIT_D := 0; //* 신용카드사용액            */
   tad_UNI_CNT := 0;
   tad_SMALL_CNT := 0;
   tad_MIDDLE_CNT := 0;
   tad_HMV_SUM := 0;
   tyg_MARRY_CLS := 0; // 결혼여부
   tyg_HMMV_CLS := 0; // 이사여부
   tyg_DEAD_CLS := 0; // 장례여부
   tad_NOW_BB_SUM := 0;
   tad_PRE_BB_SUM := 0;

   //* 급여기본 */
   tsa_ID := ''; //*개인번호               */
   tsa_RINSU_NO := ''; //*단체퇴직보험가입번호   */

   //* 월별급여 */
   tmo_ID := ''; //*개인번호        */
   tmo_PY_TAX_D := 0; //*급여세액공제         */
   tmo_PY_FUND_MN := 0; //*급여기금출연금       */
   tmo_PY_GATAX_C := 0; //*갑근세징수액         */
   tmo_PY_RES_TAX := 0; //*급여주민세           */
   tmo_RURAL_TAX := 0; //*농어촌특별세         */
   tmo_D_MONY_SUM := 0; //*공제액계             */
   tmo_PY_T_SUM := 0; //*급여총액             */
   tmo_NETINCOM := 0; //*실수령액             */

   //* 연말정산  신용카드공제테이블 */
   tcr_ADJMT_DT := ''; //* 정산일자                                       */
   tcr_ID := ''; //* 개인번호                                       */
   tcr_CREDIT1 := 0; //* 신용카드등 사용액                              */
   tcr_CREDIT2 := 0; //* 사용제외액                                     */
   tcr_CREDIT3 := 0; //* 신용카드등 공제대상액                          */
   tcr_CREDIT4 := 0; //* 연간총급여액                                ④ */
   tcr_CREDIT5 := 0; //* 총급여액의 10% ( ④×10％ )                 ⑤ */
   tcr_CREDIT6 := 0; //* 총급여액의 10% 초과사용액 ( ③－⑤ )        ⑥ */
   tcr_CREDIT7 := 0; //* 공제가능액 ( ⑥×10％ )                     ⑦ */
   tcr_CREDIT8 := 0; //* 공제한도액 ( 3백만원과 ⑤중 적은 금액 )     ⑧ */
   tcr_CREDIT9 := 0; //* 신용카드소득공제액 ( ⑦과 ⑧중 적은 금액 )  ⑨ */

end;

procedure NextYear_1_Month_Calc_Pay(ID: string);
var
   Next_Month: string;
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
            tad_NOW_PY_SUM := tad_NOW_PY_SUM + (Query3.Fields[0].AsInteger - Query3.Fields[1].AsInteger);
      end;
   except
      on E: Exception do
      begin
         pub_ErrMsg := E.Message;
         Query3.Close;
         Query3.Free;
      end;
   end;
   Query3.Close;
   Query3.Free;
end;

procedure NextYear_1_Month_Calc_Tax(ID: string);
var
   Next_Month: string;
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
         pub_ErrMsg := E.Message;
         Query3.Close;
         Query3.Free;
      end;
   end;
   Query3.Close;
   Query3.Free;
end;

function NextYear_Month_Calc_Other_Pay(ID: string): LongInt;
var
   Next_Month: string;
   IResult: LongInt;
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
         pub_ErrMsg := E.Message;
         Query3.Close;
         Query3.Free;
      end;
   end;
   Query3.Close;
   Query3.Free;
   Result := 1;
end;

end.

