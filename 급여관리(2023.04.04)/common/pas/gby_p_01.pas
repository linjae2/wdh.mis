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
unit gby_p_01;

interface


uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;


var
     ///*  ACCEPT 변수 */
     ADJ_CLS        : String;    ///*  정산처리 구분 1: 정산 2:개인? */
     ADJ_YYYY       : String;    ///*  정산작업년    YYYY        */
     ADJ_YM         : String;    ///*  정산작업년월  YYYYMM      */
     ADJ_MM         : String;    ///*  정산작업월    MM          */
     ADJ_DT         : String;    ///*  연말정산일                */
     JOBTYPE1_CD    : String;    ///*  대분류 직종코드           */
     ID_CALC        : String;    ///*  정산계산 개인번호         */
     ID_WK          : String;    ///*  작업자 개인번호           */
     t_ZIPCD        : String;    ///* 우편번호                          */
     t_ADDRESS      : String;    ///* 주소                              */
     c_CTMP1        : String;    ///* TEMP VARIABLE 1            */
     c_CTMP2        : String;    ///* TEMP VARIABLE 2            */
     i_NTMP1        : Double;   ///*  interger temp             */
     i_NTMP2        : Double;   ///*  interger temp             */
     i_NTMP3        : Double;   ///*  interger temp             */
     i_NTMP4        : Double;   ///*  interger temp             */
     i_MEAL_SPRT    : Double;    ///*  비과세 (급식보조비) 변수  */
     i_TRAF_SPRT    : Double;    ///*  비과세 (차량유지비) 변수  */
     i_NO_TAX       : Double;    ///*  비과세 계산용 변수        */
     i_OTH_NTAX_1999 : Double;   ///*  비과세 계산용 변수       - 신용카드공제용 */
     i_MEAL_SPRT1999 : Double;   ///*  비과세 (차량유지비) 변수 - 신용카드공제용 */
     i_TRAF_SPRT1999 : Double;   ///*  비과세 (급식보조비) 변수 - 신용카드공제용 */
     i_WKINCM1999    : Double;   ///*  연간총급여액             - 신용카드공제용 */
     i_FTMP1        : Double;    ///*  float temp                */
     TAX_BASE       : Array[0..6] of Double;

     tcr_CREDIT1    : Double;
     tcr_CREDIT2    : Double;
     tcr_CREDIT3    : Double;
     tcr_CREDIT4    : Double;
     tcr_CREDIT5    : Double;
     tcr_CREDIT6    : Double;
     tcr_CREDIT7    : Double;
     tcr_CREDIT8    : Double;
     tcr_CREDIT9    : Double;
     m_Memo         : TMemo;
     errormsg       : String;
     m_Item_List    : TStringList;
     m_List         : TListBox;

     Function  gby_calc01_proc( iadj_cls    ,
                                iadj_dt     ,
                                ijobtype1_cd,
                                ROW_CNT     : String ;
                                ITEM_LIST   : TStringList;
                                iid_wk      : String;
                                iMemo       : TMemo ;
                                iList       : TListBox ) : Double;

     Function get_adj_fix_dedmn : Boolean;
     Function calc_year_tax : double;
     Procedure fn_calc_adj;
     Function fn_update_adj : Boolean;
     Procedure fn_get_adj_sogj;
     Procedure fn_get_tax_ded;
     Procedure fn_get_careded;
     Function fn_get_outgo : Double;
     Procedure fn_get_credit;
     Procedure fn_create_gbycredt;
     Function fn_get_adj_taxrate( amt : Double ) : Double;
     Function update_tax_gbyradjt : Boolean;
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

uses mUtils,GBDMT;

Function  gby_calc01_proc( iadj_cls    ,
                           iadj_dt     ,
                           ijobtype1_cd,
                           ROW_CNT     : String ;
                           ITEM_LIST   : TStringList;
                           iid_wk      : String;
                           iMemo       : TMemo ;
                           iList       : TListBox ) : Double;
var
     i, count : Integer;
     fail_sum : Double;
begin
     fail_sum := 0;
     ADJ_CLS :=  iadj_cls;
     ADJ_DT :=   iadj_dt;
     JOBTYPE1_CD := ijobtype1_cd;
     ID_WK  :=   iid_wk;
     m_Memo :=  iMemo;
     m_Item_List := ITEM_LIST;
     m_List :=  iList;


     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query1.LockType := ltBatchOptimistic;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType := ltBatchOptimistic;
     Query4 := TADOQuery.Create(Application);
     Query4.Connection := GBDMS.ADOConnection1;
     Query4.LockType := ltBatchOptimistic;

     //GBYRADJT  Update용.... 
     Query0 := TADOQuery.Create(Application);
     Query0.Connection := GBDMS.ADOConnection1;
     Query0.LockType := ltBatchOptimistic;



     ///* 월급여 공제기준금액들을 구한다.   */
     if ( get_adj_fix_dedmn = False ) then
     begin
        errormsg := '<0001. 기준금액 읽기 error> ';
        m_List.Items.Add(errormsg);
     end;

     count := StrToInt(ROW_CNT);

     if ( count > 0  )  then  ///**일부 정산**/
     begin
          ///* 개인번호 갯수 만큼 루프를 돌린다 */
          For i := 0 to m_Item_List.count - 1 do
          begin
               ID_CALC := '';       ///*    개인번호 clear      */
               ID_CALC := Trim(m_Item_List.Strings[i]);  ///*작업할 개인번호*/
               fail_sum := calc_year_tax;
          end
     end
     else ///**전체 연말정산**/
     begin
          ID_CALC := '';   ///*    개인번호 clear      */
          fail_sum := calc_year_tax;
     end;

     errormsg := floatToStr(fail_sum) + '건 저장 실패';
     m_List.Items.Add(errormsg);

     Query1.Close;
     Query1.Free;
     Query2.Close;
     Query2.Free;
     Query4.Close;
     Query4.Free;
     Query0.Close;
     Query0.Free;
     Result :=  fail_sum ;
end;

//UPDATE  GBYRADJT  연말정산 저장 테이블....
Procedure Table_GBYRADJT_Open(ID,ADJ_DT : String);
begin
     with Query0 do
     begin
          Close; Sql.Clear;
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
     end;
end;

{/*----------------------------------------------------------------------------*
 *        년말정산 공제기준금액 설정                                          *
 *----------------------------------------------------------------------------*/}
Function get_adj_fix_dedmn : Boolean;
var
     Result_Value : Boolean;
     i : integer;
begin
     Result_Value := False;
     Try
          with Query1 do
          begin
               Close; Sql.Clear;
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
     Except
           on E: Exception  do begin
               Result_Value := False;
           end;
     end;

     if Query1.RecordCount > 0 then
     begin
          While Not Query1.Eof do
          begin
               i := 0;
               i := StrToInt( Query1.FieldByName('c_CTMP2').AsString );
               TAX_BASE[i] := Query1.FieldByName('i_NTMP1').AsFloat ;
               Query1.Next;
          end;
          Result_Value := True;
     end;
     Result := Result_Value;
end;


{/*----------------------------------------------------------------------------*
 *    연말정산 계산                                                                *
 *----------------------------------------------------------------------------*/}
Function calc_year_tax : double;
var
     fail_cnt : Double;
begin
     fail_cnt := 0;

     Table_GBYRADJT_Open(ID_CALC,ADJ_DT);   /// Update용 테이블을 메모리에 올려놓는다...
{/*-----------------------------------------------------------------------
    A : 연말정산 테이블, B : 년별급여누적 테이블 을 읽는다.
-------------------------------------------------------------------------*/}

     with Query1 do
     begin
          Close; Sql.Clear;
          Sql.Add('   SELECT    A.ID               tad_ID               ,    /*개인번호        */  ');
          Sql.Add('             A.JOBTYPE_CD       tad_JOBTYPE_CD       ,    /*직종코드        */  ');
          Sql.Add('             A.JOBTYPE1_CD      tad_JOBTYPE1_CD      ,    /*대분직종-파트   */  ');
          Sql.Add('             A.SSN              tad_SSN              ,    /*주민번호        */  ');
          Sql.Add('             A.SPSE             tad_SPSE             ,    /* 배우자         */  ');
          Sql.Add('             A.DTAX_SPRT        tad_DTAX_SPRT        ,    /* 세공제부양가족 */  ');
          Sql.Add('             A.SPRT             tad_SPRT             ,    /* 부양가족       */  ');
          Sql.Add('             A.ROLD_SPRT        tad_ROLD_SPRT        ,    /* 경로부양       */  ');
          Sql.Add('             A.CRIPPLE          tad_CRIPPLE          ,    /* 장애자         */  ');
          Sql.Add('             A.F_HUSEH          tad_F_HUSEH          ,    /* 여자세대주     */  ');
          Sql.Add('             A.BRNGUP           tad_BRNGUP           ,    /* 자녀양육       */  ');
          Sql.Add('             A.WOMAN_D_CLS      tad_WOMAN_D_CLS      ,    /* 부녀자공제     */  ');
          Sql.Add('             B.PYMT_HUND        tys_PYMT_HUND        ,    /*본봉100%             */   ');
          Sql.Add('             B.PYMT_BON         tys_PYMT_BON         ,    /*본봉                 */   ');
          Sql.Add('             B.DUTY_ALW         tys_DUTY_ALW         ,    /*직책수당             */   ');
          Sql.Add('             B.JOB_ALW          tys_JOB_ALW          ,    /*직무수당             */   ');
          Sql.Add('             B.TRT_ALW          tys_TRT_ALW          ,    /*진료수당             */   ');
          Sql.Add('             B.PRTRT_ALW        tys_PRTRT_ALW        ,    /*지정진료수당         */   ');
          Sql.Add('             B.TECH_ALW         tys_TECH_ALW         ,    /*기술수당             */   ');
          Sql.Add('             B.MNTR_ALW         tys_MNTR_ALW         ,    /*출납수당             */   ');
          Sql.Add('             B.SPEC_ALW         tys_SPEC_ALW         ,    /*별정수당             */   ');
          Sql.Add('             B.AUDT_ALW         tys_AUDT_ALW         ,    /*감사수당             */   ');
          Sql.Add('             B.SEC_ALW          tys_SEC_ALW          ,    /*비서수당             */   ');
          Sql.Add('             B.LDR_ALW          tys_LDR_ALW          ,    /*반장수당             */   ');
          Sql.Add('             B.FXMN_ALW         tys_FXMN_ALW         ,    /*정액수당             */   ');
          Sql.Add('             B.LTERM_ALW        tys_LTERM_ALW        ,    /*장기근속수당         */   ');
          Sql.Add('             B.LVSPRT_ALW       tys_LVSPRT_ALW       ,    /*가계보조수당         */   ');
          Sql.Add('             B.MEAL_SPRT_M      tys_MEAL_SPRT_M      ,    /*급식보조비           */   ');
          Sql.Add('             B.TRAF_SPRT_M      tys_TRAF_SPRT_M      ,    /*교통보조비           */   ');
          Sql.Add('             B.FAMLY_ALW        tys_FAMLY_ALW        ,    /*가족수당             */   ');
          Sql.Add('             B.DNGR_ALW         tys_DNGR_ALW         ,    /*위험수당             */   ');
          Sql.Add('             B.DWOO_ALW         tys_DWOO_ALW         ,    /*대우수당             */   ');
          Sql.Add('             B.OTH1_ALW         tys_OTH1_ALW         ,    /*기타수당1            */   ');
          Sql.Add('             B.OTH2_ALW         tys_OTH2_ALW         ,    /*기타수당2            */   ');
          Sql.Add('             B.OTH3_ALW         tys_OTH3_ALW         ,    /*기타수당3            */   ');
          Sql.Add('             B.OTHER_PY1        tys_OTHER_PY1        ,    /*기타지급1            */   ');
          Sql.Add('             B.OTHER_PY2        tys_OTHER_PY2        ,    /*기타지급2            */   ');
          Sql.Add('             B.TEEN_FEE         tys_TEEN_FEE         ,    /*중고학자금           */   ');
          Sql.Add('             B.UNIV_SPRT        tys_UNIV_SPRT        ,    /*대학학비보조         */   ');
          Sql.Add('             B.PRMT_ALW         tys_PRMT_ALW         ,    /*업무보조비           */   ');
          Sql.Add('             B.HOLI_ALW         tys_HOLI_ALW         ,    /*휴일근무수당         */   ');
          Sql.Add('             B.OT_ALW           tys_OT_ALW           ,    /*시간외수당           */   ');
          Sql.Add('             B.NGT_ALW          tys_NGT_ALW          ,    /*야간근무수당         */   ');
          Sql.Add('             B.NNGT_ALW         tys_NNGT_ALW         ,    /*통상야근수당         */   ');
          Sql.Add('             B.PTM_PTMPY        tys_PTM_PTMPY        ,    /*시간제시간급         */   ');
          Sql.Add('             B.PTM_OTPY         tys_PTM_OTPY         ,    /*시간제ＯＴ수당       */   ');
          Sql.Add('             B.BNS              tys_BNS              ,    /*상여금               */   ');
          Sql.Add('             B.SPC_BNS          tys_SPC_BNS          ,    /*특별상여금           */   ');
          Sql.Add('             B.PTRAIN_MN        tys_PTRAIN_MN        ,    /*체력단련비           */   ');
          Sql.Add('             B.ATT_ALW          tys_ATT_ALW          ,    /*정근수당             */   ');
          Sql.Add('             B.INCNTIV          tys_INCNTIV          ,    /*성과급               */   ');
          Sql.Add('             B.NOREST_ALW       tys_NOREST_ALW       ,    /*연월차수당           */   ');
          Sql.Add('             B.PY_GATAX         tys_PY_GATAX         ,    /*급여갑근세           */   ');
          Sql.Add('             B.PY_TAX_D         tys_PY_TAX_D         ,    /*급여세액공제         */   ');
          Sql.Add('             B.PY_FUND_MN       tys_PY_FUND_MN       ,    /*급여기금출연금       */   ');
          Sql.Add('             B.PY_GATAX_C       tys_PY_GATAX_C       ,    /*갑근세징수액         */   ');
          Sql.Add('             B.PY_RES_TAX       tys_PY_RES_TAX       ,    /*급여주민세           */   ');
          Sql.Add('             B.BNS_GATAX        tys_BNS_GATAX        ,    /*상여갑근세           */   ');
          Sql.Add('             B.BNS_TAX_D        tys_BNS_TAX_D        ,    /*상여세액공제         */   ');
          Sql.Add('             B.BNS_FUND_MN      tys_BNS_FUND_MN      ,    /*상여기금출연         */   ');
          Sql.Add('             B.BNS_GATAX_C      tys_BNS_GATAX_C      ,    /*상여갑근세징수       */   ');
          Sql.Add('             B.BNS_RES_TAX      tys_BNS_RES_TAX      ,    /*상여주민세           */   ');
          Sql.Add('             B.JAEH_SVG         tys_JAEH_SVG         ,    /*재형저축             */   ');
          Sql.Add('             B.WKER_SVG         tys_WKER_SVG         ,    /*근로자장기저축       */   ');
          Sql.Add('             B.RURAL_TAX        tys_RURAL_TAX        ,    /*농어촌특별세         */   ');
          Sql.Add('             B.EXEMPT           tys_EXEMPT           ,    /*비과세               */   ');
          Sql.Add('             B.TEACH_MN         tys_TEACH_MN         ,    /*교원공제금           */   ');
          Sql.Add('             B.TEACH_LND        tys_TEACH_LND        ,    /*교원공제대출         */   ');
          Sql.Add('             B.NPEN_MONY        tys_NPEN_MONY        ,    /*국민연금             */   ');
          Sql.Add('             B.CAREINS_MN       tys_CAREINS_MN       ,    /*의료보험료           */   ');
          Sql.Add('             B.VILBNK_RPY       tys_VILBNK_RPY       ,    /*마을금고상환         */   ');
          Sql.Add('             B.UNFEE_DED        tys_UNFEE_DED        ,    /*노조회비             */   ');
          Sql.Add('             B.DON_DED          tys_DON_DED          ,    /*기숙사비             */   ');
          Sql.Add('             B.LFUND_DED        tys_LFUND_DED        ,    /*장기발전기금         */   ');
          Sql.Add('             B.ASCN_DED         tys_ASCN_DED         ,    /*간호협회비           */   ');
          Sql.Add('             B.HAMSU_DED        tys_HAMSU_DED        ,    /*함수회비             */   ');
          Sql.Add('             B.PARKI_DED        tys_PARKI_DED        ,    /*주차요금             */   ');
          Sql.Add('             B.BNKLN_DED        tys_BNKLN_DED        ,    /*은행대출상환         */   ');
          Sql.Add('             B.DONAT_MONY       tys_DONAT_MONY       ,    /*기부금               */   ');
          Sql.Add('             B.OTH_TENNIS       tys_OTH_TENNIS       ,    /*기타테니스           */   ');
          Sql.Add('             B.OTH_DR           tys_OTH_DR           ,    /*기타의국             */   ');
          Sql.Add('             B.OTH_INLAB        tys_OTH_INLAB        ,    /*기타내과임상         */   ');
          Sql.Add('             B.OTH_D_MN1        tys_OTH_D_MN1        ,    /*기타공제금액1        */   ');
          Sql.Add('             B.OTH_D_MN2        tys_OTH_D_MN2        ,    /*기타공제금액2        */   ');
          Sql.Add('             B.DEPOSIT          tys_DEPOSIT          ,    /*정산예치금           */   ');
          Sql.Add('             B.BOOK_MAGA        tys_BOOK_MAGA        ,    /*도서잡지대           */   ');
          Sql.Add('             B.EMP_INS          tys_EMP_INS          ,    /*고용보험             */   ');
          Sql.Add('             B.INDI_INS         tys_INDI_INS         ,    /*산재보험             */   ');
          Sql.Add('             B.D_MONY_SUM       tys_D_MONY_SUM       ,    /*공제액계             */   ');
          Sql.Add('             B.PY_T_SUM         tys_PY_T_SUM         ,    /*급여총액             */   ');
          Sql.Add('             B.NETINCOM         tys_NETINCOM         ,    /*실수령액             */   ');
          Sql.Add('             B.CREDIT_FS        tys_CREDIT_FS        ,    /*채권가압류           */   ');
          Sql.Add('             B.ONWTCH_MN        tys_ONWTCH_MN        ,    /*당직비               */   ');
          Sql.Add('             B.TVAC_BON         tys_TVAC_BON         ,    /*명절휴가비           */   ');
          Sql.Add('             B.RSRCH_ALW        tys_RSRCH_ALW        ,    /*연구보조비           */   ');
          Sql.Add('             B.NT_TEACH_S       tys_NT_TEACH_S       ,    /*국고교원보조         */   ');
          Sql.Add('             B.FX_EDU_S         tys_FX_EDU_S         ,    /*정액교육지원비       */   ');
          Sql.Add('             B.TEXT_RSRCH       tys_TEXT_RSRCH       ,    /*교재연구비           */   ');
          Sql.Add('             B.PROF_RSRCH       tys_PROF_RSRCH       ,    /*교수직연구비         */   ');
          Sql.Add('             B.PROF_DENBN       tys_PROF_DENBN       ,    /*교수직치과성과급     */   ');
          Sql.Add('             B.TVAC_WKALW       tys_TVAC_WKALW       ,    /*명절근무수당         */   ');
          Sql.Add('             B.SP_C_ALW         tys_SP_C_ALW         ,    /*별정직책수당         */   ');
          Sql.Add('             B.SP_P_ALW         tys_SP_P_ALW         ,    /*별정업무보조수당     */   ');
          Sql.Add('             B.SP_E_ALW         tys_SP_E_ALW         ,    /*별정전문직수당       */   ');
          Sql.Add('             B.NORMAL_SAL       tys_NORMAL_SAL       ,    /*통상임금             */   ');
          Sql.Add('             B.DCNT_MONY        tys_DCNT_MONY        ,    /*감면진료비(연말정산용) */ ');
          Sql.Add('             B.LECT_MONY        tys_LECT_MONY             /*강사료(연말정산용)     */ ');
          Sql.Add('   FROM  GBYRADJT A, GBYSALTT B                    ');
          Sql.Add('   WHERE  B.PY_YR       = SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)   ');
          if Trim(JOBTYPE1_CD) <> '' then
          Sql.Add('     AND  B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''', B.JOBTYPE1_CD ) ');
          if Trim(ID_CALC) <> '' then
          Sql.Add('     AND  B.ID = ISNULL(' + '''' + Trim(ID_CALC) + ''', B.ID ) ');
          Sql.Add('     AND  A.ADJMT_DT = ' + '''' + Trim(ADJ_DT) + '''    ');
          Sql.Add('     AND  A.ID = B.ID                     ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin

          while Not Query1.Eof do
          begin
               Query0.Edit;
               fn_calc_adj;                   ///* 연말정산 계산                        */
               Query0.Post;
               if ( fn_update_adj = False ) then  ///*계산내역 저장. 실패값은 + 시킨다.*/
                    fail_cnt := fail_cnt + 1;
               Query1.Next;
          end;
     end;
     Result  := fail_cnt;
end;

{/*----------------------------------------------------------------------------*
 *    연말정산 계산을 한다.                                                   *
 *----------------------------------------------------------------------------*/}
Procedure fn_calc_adj;
begin
     i_NTMP1 := 0 ;
     i_NTMP2 := 0 ;
     i_NTMP3 := 0 ;
     i_NTMP4 := 0 ;

     i_MEAL_SPRT := 0 ;
     i_TRAF_SPRT := 0 ;
     i_NO_TAX := 0 ;

     ///** 현근무지　상여총액 **/
     if ( Query1.FieldByName('tad_JOBTYPE_CD').AsString  = '13') then
     begin
          ///* 직종이 13이면 현근무지 상여총액이 34+36+37 이다. */
          Query0.FieldByName('tad_NOW_B_SUM').AsFloat :=
                            Query1.FieldByName('tys_BNS').AsFloat       +     ///*상여금    (AMT34)  */
                            Query1.FieldByName('tys_PTRAIN_MN').AsFloat +     ///*체력단련비(AMT36)  */
                            Query1.FieldByName('tys_ATT_ALW').AsFloat   ;     ///*정근수당  (AMT37)  */
     end
     else
     begin
          Query0.FieldByName('tad_NOW_B_SUM').AsFloat :=
                              Query1.FieldByName('tys_BNS').AsFloat       +     ///*상여금    (AMT34)  */
                              Query1.FieldByName('tys_SPC_BNS').AsFloat   +     ///*특별상여금(AMT35)  */
                              Query1.FieldByName('tys_PTRAIN_MN').AsFloat +     ///*체력단련비(AMT36)  */
                              //Query1.FieldByName('tys_INCNTIV').AsFloat   +     ///*성과급    (AMT38)  */
                              Query1.FieldByName('tys_TVAC_BON').AsFloat  ;     ///*명절휴가비(AMT81)  */
     end;

     ///* 현근무지　급여총액 => 누적총지급액 - 현근무지 상여총액 */
     Query0.FieldByName('tad_NOW_PY_SUM').AsFloat := Query1.FieldByName('tys_PY_T_SUM').AsFloat
                                                   - Query0.FieldByName('tad_NOW_B_SUM').AsFloat ;


     ///* 비과세 (차량유지비40만원중 20만원> PY03-AMT(53)        TO      PY06-AMT(9)*/
     ///* 월별급여의 급식보조비 5만원한도, 교통보조비 20만원 한도 비과세
(*
    exec sql declare tmomas cursor for
         select  /*+ rule */
/**                    JOBTYPE_CD,
                    SUM( decode( SUBSTRING( to_char(  50000 - meal_sprt_m),1,1), '-',  50000, meal_sprt_m ) ),
                    SUM( decode( SUBSTRING( to_char( 200000 - traf_sprt_m),1,1), '-', 200000, traf_sprt_m ) )
               from GBMOSALT
              where PY_DT like SUBSTRING(:ADJ_DT,1,4)||'%'
                and ID = :tad_ID
              group by JOBTYPE_CD ;**************/
*)
     with Query2 do
     begin
          Close; Sql.Clear;
          Sql.Add('   SELECT  /*+ rule */     ');
          Sql.Add('           SUBSTRING(PY_DT,1,6)   tmo_PY_DT        ,  /*급여일          */  ');
          Sql.Add('           JOBTYPE_CD             tmo_JOBTYPE_CD   ,  /*직종코드        */  ');
          Sql.Add('           SUM(MEAL_SPRT_M)       tmo_MEAL_SPRT_M  ,  /*급식보조비      */  ');
          Sql.Add('           SUM(TRAF_SPRT_M)       tmo_TRAF_SPRT_M     /*차량보조비      */  ');
          Sql.Add('   FROM GBMOSALT                               ');
          Sql.Add('   WHERE PY_DT LIKE SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)||''%'' ');
          Sql.Add('     AND ID = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''    ');
          Sql.Add('   GROUP BY SUBSTRING(PY_DT,1,6), JOBTYPE_CD   ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
     end;
     if Query2.RecordCount > 0 then
     begin
          While Not Query2.Eof do
          begin
               ///*  급식보조비 5만원　비과세  */
               if ( Query2.FieldByName('tmo_MEAL_SPRT_M').AsFloat > 80000 ) then
               begin
                    errormsg := '급식보조 8만원 초과 PY_DT = ' + Query2.FieldByName('tmo_PY_DT').AsString  + ', ID = ' + Query1.FieldByName('tad_ID').AsString ;
                    m_List.Items.Add(errormsg);
                    i_MEAL_SPRT := i_MEAL_SPRT + 80000 ;

                    if ( Query2.FieldByName('tmo_PY_DT').AsString = '199909') and
                       ( Query2.FieldByName('tmo_PY_DT').AsString < '199912') then ///* 1999년 9월부터 11월이면 이면(신용카드 공제용) */
                    begin
                         //printf("\n 1999년도 신용카드사용 test. ID = %s", tad_ID.arr );
                         i_MEAL_SPRT1999 := i_MEAL_SPRT1999 + 80000 ;
                    end;
               end
               else
               begin
                    errormsg := '급식보조 8만원 미만 PY_DT = %s, ID = %s, MEAL_SPRT_M = %d, i_MEAL = %d \n';
                    //                     tmo_PY_DT.arr, tad_ID.arr, tmo_MEAL_SPRT_M, i_MEAL_SPRT );
                    m_List.Items.Add(errormsg);
                    i_MEAL_SPRT := i_MEAL_SPRT + Query2.FieldByName('tmo_MEAL_SPRT_M').AsFloat ;

                    if ( Query2.FieldByName('tmo_PY_DT').AsString = '199909') and
                       ( Query2.FieldByName('tmo_PY_DT').AsString < '199912') then ///* 1999년 9월부터 11월이면 이면(신용카드 공제용) */
                         i_MEAL_SPRT1999 := i_MEAL_SPRT1999 + 80000 ;
               end;

(*
               ///*  차량유지비２０만원　비과세  */
               if ( Query2.FieldByName('tmo_JOBTYPE_CD').AsString  = '03') or
                  ( Query2.FieldByName('tmo_JOBTYPE_CD').AsString  = '04') or
                  ( Query2.FieldByName('tmo_JOBTYPE_CD').AsString  = '10') or
                  ( Query2.FieldByName('tmo_JOBTYPE_CD').AsString  = '20') then
               begin
                    if ( Query2.FieldByName('tmo_TRAF_SPRT_M').AsFloat > 200000 ) then
                    begin
                         errormsg := '차량 20만원 초과 PY_DT = %s, ID = %s, TRAF_SPRT_M = %d, i_TRAF = %d \n';
                         //                         tmo_PY_DT.arr, tad_ID.arr, tmo_TRAF_SPRT_M, i_TRAF_SPRT );
                         m_List.Items.Add(errormsg);
                         i_TRAF_SPRT  := i_TRAF_SPRT + 200000 ;

                         if ( Query2.FieldByName('tmo_PY_DT').AsString >= '199909') and
                            ( Query2.FieldByName('tmo_PY_DT').AsString  < '199912')  then  ///* 1999년 9월부터 11월이면 이면(신용카드 공제용) */
                              i_TRAF_SPRT1999 := i_TRAF_SPRT1999 + 200000 ;
                    end
                    else
                    begin
                         //dce_dbgwrite (DCE_LOG_ERROR,"차량 20만원 미만 PY_DT = %s, ID = %s, TRAF_SPRT_M = %d, i_TRAF = %d \n",
                         //                    tmo_PY_DT.arr, tad_ID.arr, tmo_TRAF_SPRT_M, i_TRAF_SPRT );
                         i_TRAF_SPRT := i_TRAF_SPRT + Query2.FieldByName('tmo_TRAF_SPRT_M').AsFloat ;

                         if( Query2.FieldByName('tmo_PY_DT').AsString  >= '199909') and
                           ( Query2.FieldByName('tmo_PY_DT').AsString   < '199912') then ///* 1999년 9월부터 11월이면 이면(신용카드 공제용) */
                              i_TRAF_SPRT1999 := i_TRAF_SPRT1999 +  Query2.FieldByName('tmo_TRAF_SPRT_M').AsFloat ;
                    end;
               end;
*)
               Query2.Next;
          end;  ///* end of while- 모든 해당직원의 연말정산을 계산한다. */

          Query0.FieldByName('tad_OTH_NTAX').AsFloat := i_MEAL_SPRT + i_TRAF_SPRT ;

          i_OTH_NTAX_1999 := i_MEAL_SPRT1999 + i_TRAF_SPRT1999 ;


          {/**--------------------------------*
          *    급여총액　재계산　
          *    （급여총액　－　（년월차수당　＋　기타비과세）
          *    （급여총액　－　기타비과세） 96.1.1이후
          *--------------------------------*/}
          Query0.FieldByName('tad_NOW_PY_SUM').AsFloat := Query0.FieldByName('tad_NOW_PY_SUM').AsFloat
                                                        - Query0.FieldByName('tad_OTH_NTAX').AsFloat ;


          {/**--------------------------------*
          *     근로소득　세액공제
          *--------------------------------*
               COMPUTE     PY06-AMT(36)    =    PY03-AMT(41)   +
                                                PY03-AMT(46). ****/ }
          Query0.FieldByName('tad_WK_TAX_D').AsFloat := Query1.FieldByName('tys_PY_TAX_D').AsFloat
                                                      + Query1.FieldByName('tys_BNS_TAX_D').AsFloat ;


          {/**--------------------------------*
          *    현근무지　징수소득세 ，주민세 ,　농어촌특별세
          *--------------------------------*
               COMPUTE     PY06-AMT(49)    =    PY03-AMT(43)   +
                                                PY03-AMT(48).
               COMPUTE     PY06-AMT(51)    =    PY03-AMT(44)   +
                                                PY03-AMT(49).  ****/}

          Query0.FieldByName('tad_NOW_JITAX').AsFloat := Query1.FieldByName('tys_PY_GATAX_C').AsFloat
                                                       + Query1.FieldByName('tys_BNS_GATAX_C').AsFloat ;
          Query0.FieldByName('tad_NOW_JRTAX').AsFloat := Query1.FieldByName('tys_PY_RES_TAX').AsFloat
                                                       + Query1.FieldByName('tys_BNS_RES_TAX').AsFloat ;


          {/**--------------------------------*
          063300*    공제자료　FILE READ
          063400*--------------------------------*/}

          with Query4 do
          begin
               Close; Sql.Clear;
               Sql.Add('  SELECT INS_MONY           tyg_INS_MONY  ,          /* 보험료        1    */  ');
               Sql.Add('         CARE_COST          tyg_CARE_COST ,          /* 의료비        2    */  ');
               Sql.Add('         ROLD_CARE          tyg_ROLD_CARE ,          /* 경로의료비    3    */  ');
               Sql.Add('         EDU_COST           tyg_EDU_COST  ,          /* 교육비        4    */  ');
               Sql.Add('         HOUSE_FUND         tyg_HOUSE_FUND,          /* 주택자금      5    */  ');
               Sql.Add('         DONAT_MONY         tyg_DONAT_MONY,          /* 기부금        6    */  ');
               Sql.Add('         PRIVT_DONA         tyg_PRIVT_DONA,          /* 사립기부금    7    */  ');
               Sql.Add('         ALL_DONA           tyg_ALL_DONA  ,          /* 전액기부금    8    */  ');
               Sql.Add('         PSN_PEN            tyg_PSN_PEN   ,          /* 개인연금      9    */  ');
               Sql.Add('         FUND_OUTGO         tyg_FUND_OUTGO,          /* 기금출연금   10    */  ');
               Sql.Add('         STOCK_SVG          tyg_STOCK_SVG ,          /* 주식저축     11    */  ');
               Sql.Add('         NOTSLD_HSE         tyg_NOTSLD_HSE,          /* 미분양주택   12    */  ');
               Sql.Add('         CREDITCARD         tyg_CREDITCARD           /* 신용카드사용액 13  */  ');
               Sql.Add('    FROM GBYRGJDT                           ');
               Sql.Add('   WHERE ADJMT_YR = SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4)  ');
               Sql.Add('     AND ID     = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''  ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               Open;
          end;
          ///*--- 교육비 --------------*/
          Query0.FieldByName('tad_EDUMONY_D').AsFloat  :=   Query4.FieldByName('tyg_EDU_COST').AsFloat;

          ///*--- 개인연금 --------------*/
          Query0.FieldByName('tad_PEN_SVG_D').AsFloat  :=   Query4.FieldByName('tyg_PSN_PEN').AsFloat  ;

          ///*--- 기금출연금 --------------*/
          Query0.FieldByName('tad_SVG_TAX_DM').AsFloat :=   Query1.FieldByName('tys_PY_FUND_MN').AsFloat
                                                          + Query4.FieldByName('tyg_FUND_OUTGO').AsFloat ;

          ///*--- 주식저축 --------------*/
          Query0.FieldByName('tad_STOSVG_D').AsFloat  :=   Query4.FieldByName('tyg_STOCK_SVG').AsFloat ;


         ///*--- 현근무지　보험료공제액 50만원에서 70만원으로 변경. 1999.08 ---*/
         if ( Query4.FieldByName('tyg_INS_MONY').AsFloat > 700000 ) then
             Query0.FieldByName('tad_INSMONY_D').AsFloat := Query1.FieldByName('tys_CAREINS_MN').AsFloat +
                                                            Query1.FieldByName('tys_EMP_INS').AsFloat    +
                                                            700000
         else
             Query0.FieldByName('tad_INSMONY_D').AsFloat := Query1.FieldByName('tys_CAREINS_MN').AsFloat +
                                                            Query1.FieldByName('tys_EMP_INS').AsFloat    +
                                                            Query4.FieldByName('tyg_INS_MONY').AsFloat   ;


          {/*--------------------------------------------------*
          *    최종　월정급여
          *          상여금，비과세항목，복리후생적수당　제외
          *---------------------------------------------------*/}
          with Query2 do
          begin
               Close; Sql.Clear;
               Sql.Add('  SELECT CASE JOBTYPE_CD WHEN ''13'' THEN  PY_T_SUM - ( BNS + PTRAIN_MN + ATT_ALW )     ');
               Sql.Add('         ELSE PY_T_SUM - ( BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + INCNTIV + NOREST_ALW ) END tad_LST_SAL,  ');
               Sql.Add('   TRT_ALW          i_NTMP1,          ');
               Sql.Add('   PRTRT_ALW        i_NTMP2,          ');
               Sql.Add('   PROF_RSRCH       i_NTMP3,          ');
               Sql.Add('   PROF_DENBN       i_NTMP4           ');
               Sql.Add('  FROM GBMOSALT                       ');
               Sql.Add('  WHERE PY_DT = ( SELECT MAX(PY_DT)   ');
               Sql.Add('                    FROM GBMOSALT     ');
               Sql.Add('                   WHERE ID     = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''  ');
               Sql.Add('                     AND (CASE JOBTYPE_CD WHEN ''13'' THEN PY_T_SUM - ( BNS + PTRAIN_MN + ATT_ALW ) ');
               Sql.Add('                          ELSE PY_T_SUM - ( BNS + SPC_BNS + PTRAIN_MN + ATT_ALW + INCNTIV + NOREST_ALW ) END) > 0 ');
               Sql.Add('                )     ');
               Sql.Add('     AND ID     = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''  ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               Open;
          end;

         if ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '10') or    ///* 겸직교수 */
            ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '11') or    ///* 기초교수 */
            ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '20') or    ///* 치과겸직교수 */
            ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '21') or    ///* 치과기초교수 */
            ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '13') or    ///* 임상교수 */
            ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '80') then  ///* 촉탁의사직 */
         begin
             Query0.FieldByName('tad_LST_SAL').AsFloat := ( Query2.FieldByName('tad_LST_SAL').AsFloat - ( Query2.FieldByName('i_NTMP1').AsFloat + Query2.FieldByName('i_NTMP2').AsFloat + Query2.FieldByName('i_NTMP3').AsFloat + Query2.FieldByName('i_NTMP4').AsFloat ) );
             //dce_dbgwrite (DCE_LOG_ERROR,"<교수직수당제외>. ID = %s, JOB = %s, i_NTMP1 = %d, i_NTMP2 = %d, i_NTMP3 = %d, i_NTMP4 = %d \n",
             //                                           tad_ID.arr, tad_JOBTYPE_CD.arr, i_NTMP1,i_NTMP2,i_NTMP3,i_NTMP4 );
         end;

         if ( Query0.FieldByName('tad_LST_SAL').AsFloat < 0 ) then
         begin
             //printf("\n최종월정급여 마이너스임.ID = %s",tad_ID.arr );
         end;

         { /*----------------------------------------------------*
           *   전  근무지　급여내역　산정  SECTION  GBBFWKPT    *
           *----------------------------------------------------*/}
         with Query2 do
         begin
               Close; Sql.Clear;
               Sql.Add('        SELECT SUM( B.PY_SUM1   ) tad_PRE_PY_SUM ,  ');
               Sql.Add('               SUM( B.PY_SUM2   ) tad_PRE_PY_SUM1,  ');
               Sql.Add('               SUM( B.BNS_SUM1  ) tad_PRE_B_SUM  ,  ');
               Sql.Add('               SUM( B.BNS_SUM2  ) tad_PRE_B_SUM2 ,  ');
               Sql.Add('               SUM( B.INSMONY   ) tbf_INSMONY    ,  ');
               Sql.Add('               SUM( B.CARE_MONY ) tbf_CARE_MONY  ,  ');
               Sql.Add('               SUM( B.EDU_MONY  ) tbf_EDU_MONY   ,  ');
               Sql.Add('               SUM( B.NEEDMNY1  ) tbf_NEEDMNY1   ,  ');
               Sql.Add('               SUM( B.NEEDMNY2  ) tbf_NEEDMNY2   ,  ');
               Sql.Add('               SUM( B.WKINCM    ) tbf_WKINCM     ,  ');
               Sql.Add('               SUM( B.FND_OUTGO ) tbf_FND_OUTGO  ,  ');
               Sql.Add('               SUM( B.HOUSE_FND ) tbf_HOUSE_FND  ,  ');
               Sql.Add('               SUM( B.SSVING    ) tbf_SSVING     ,  ');
               Sql.Add('               SUM( B.PENS_SVG  ) tbf_PENS_SVG   ,  ');
               Sql.Add('               SUM( B.TAX_D_1   ) tbf_TAX_D_1    ,  ');
               Sql.Add('               SUM( B.TAX_D_2   ) tbf_TAX_D_2    ,  ');
               Sql.Add('               SUM( B.INCOM_TAX ) tbf_INCOM_TAX  ,  ');
               Sql.Add('               SUM( B.RESID_TAX ) tbf_RESID_TAX  ,  ');
               Sql.Add('               SUM( B.SPARE_1   ) tbf_SPARE_1    ,  ');
               Sql.Add('               SUM( B.SPARE_2   ) tbf_SPARE_2    ,  ');
               Sql.Add('               SUM( B.SPARE_3   ) tbf_SPARE_3    ,  ');
               Sql.Add('               SUM( B.SPARE_4   ) tbf_SPARE_4       ');
               Sql.Add('        FROM (                                      ');
               Sql.Add('           SELECT   CASE PRWRK_SEQ WHEN 1 THEN PY_SUM ELSE 0  END PY_SUM1   ,  ');
               Sql.Add('                    CASE PRWRK_SEQ WHEN 1 THEN 0 ELSE PY_SUM  END PY_SUM2   ,  ');
               Sql.Add('                    CASE PRWRK_SEQ WHEN 1 THEN BNS_SUM ELSE 0 END BNS_SUM1  ,  ');
               Sql.Add('                    CASE PRWRK_SEQ WHEN 1 THEN 0 ELSE BNS_SUM END BNS_SUM2  ,  ');
               Sql.Add('                    SUM( INSMONY   )                       INSMONY   , ');
               Sql.Add('                    SUM( CARE_MONY )                       CARE_MONY , ');
               Sql.Add('                    SUM( EDU_MONY  )                       EDU_MONY  , ');
               Sql.Add('                    SUM( NEEDMNY1  )                       NEEDMNY1  , ');
               Sql.Add('                    SUM( NEEDMNY2  )                       NEEDMNY2  , ');
               Sql.Add('                    SUM( WKINCM    )                       WKINCM    , ');
               Sql.Add('                    SUM( FND_OUTGO )                       FND_OUTGO , ');
               Sql.Add('                    SUM( HOUSE_FND )                       HOUSE_FND , ');
               Sql.Add('                    SUM( SSVING    )                       SSVING    , ');
               Sql.Add('                    SUM( PENS_SVG  )                       PENS_SVG  , ');
               Sql.Add('                    SUM( TAX_D_1   )                       TAX_D_1   , ');
               Sql.Add('                    SUM( TAX_D_2   )                       TAX_D_2   , ');
               Sql.Add('                    SUM( INCOM_TAX )                       INCOM_TAX , ');
               Sql.Add('                    SUM( RESID_TAX )                       RESID_TAX , ');
               Sql.Add('                    SUM( SPARE_1   )                       SPARE_1   , ');
               Sql.Add('                    SUM( SPARE_2   )                       SPARE_2   , ');
               Sql.Add('                    SUM( SPARE_3   )                       SPARE_3   , ');
               Sql.Add('                    SUM( SPARE_4   )                       SPARE_4     ');
               Sql.Add('           FROM  GBBFWKPT                    ');
               Sql.Add('           WHERE  ADJMT_DT = ' + '''' + Trim(ADJ_DT) + '''         ');
               Sql.Add('             AND  ID = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''   ');
               Sql.Add('           GROUP BY PRWRK_SEQ,PY_SUM,BNS_SUM ');
               Sql.Add('           ) B                        ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               Open;
         end;
         ///* 전근무지 급여총액 - select문에서 처리했슴. */
         ///* 전근무지 상여총액 - select문에서 처리했슴. */

         ///* 전근무지 보험료 를 연말정산 보험료공제액 에 ADD */
         Query0.FieldByName('tad_INSMONY_D').AsFloat := Query0.FieldByName('tad_INSMONY_D').AsFloat +
                                                        Query2.FieldByName('tbf_INSMONY').AsFloat ;

         ///* 전근무지 의료비공제 를 연말정산 의료비공제액 에 ADD
         {Query0.FieldByName('tad_MEDMONY_D').AsFloat := Query0.FieldByName('tad_MEDMONY_D +
                                                         Query2.FieldByName('tbf_CARE_MONY').AsFloat ; }

         ///* 전근무지 교육비공제 를 연말정산 교육비공제액 에 ADD */
         Query0.FieldByName('tad_EDUMONY_D').AsFloat := Query0.FieldByName('tad_EDUMONY_D').AsFloat +
                                                        Query2.FieldByName('tbf_EDU_MONY').AsFloat ;

         ///* 전근무지 근로소득공제 를 연말정산 근로소득공제액에 ADD */
         Query0.FieldByName('tad_WKINCM_D').AsFloat := Query0.FieldByName('tad_WKINCM_D').AsFloat +
                                                       Query2.FieldByName('tbf_WKINCM').AsFloat ;

         ///* 공제금액테이블의 기금출연금 과 전근무지 저축세액공제(기금출연금) 를 합해서
         //   연말정산 저축세액공제기금 에 ADD */
         Query0.FieldByName('tad_SVG_TAX_DM').AsFloat := Query4.FieldByName('tyg_FUND_OUTGO').AsFloat +
                                                         Query2.FieldByName('tbf_FND_OUTGO').AsFloat ;

         ///* 공제금액테이블의 주택자금 과 전근무지 주택자금 을 합해서 연말정산 주택자금 에 ADD */
         Query0.FieldByName('tad_HOUSE_FUND').AsFloat := Query4.FieldByName('tyg_HOUSE_FUND').AsFloat +
                                                         Query2.FieldByName('tbf_HOUSE_FND').AsFloat ;

         ///* 공제금액테이블의 증권저축 과 전근무지 주식저축 을 합해서 연말정산 주식저축공제 에 ADD */
         Query0.FieldByName('tad_STOSVG_D').AsFloat   := Query4.FieldByName('tyg_STOCK_SVG').AsFloat +
                                                         Query2.FieldByName('tbf_SSVING').AsFloat ;

         ///* 공제금액테이블의 개인연금 과 전근무지 연금저축 을 합해서 연말정산 연금저축소득공제 에 ADD */
         Query0.FieldByName('tad_PEN_SVG_D').AsFloat  := Query4.FieldByName('tyg_PSN_PEN').AsFloat +
                                                         Query2.FieldByName('tbf_PENS_SVG').AsFloat ;

         ///* 전근무지 기타비과세( 필요경비2 ) 를 연말정산 기타비과세 에 ADD */
         Query0.FieldByName('tad_OTH_NTAX').AsFloat := Query0.FieldByName('tad_OTH_NTAX').AsFloat +
                                                       Query2.FieldByName('tbf_NEEDMNY2').AsFloat ;

         ///* 전근무지 소득세,주민세 를 연말정산 전근무지징수소득세, 전근무지징수주민세 로 */
         Query0.FieldByName('tad_PRE_JITAX').AsFloat := Query2.FieldByName('tbf_INCOM_TAX').AsFloat ;
         Query0.FieldByName('tad_PRE_JRTAX').AsFloat := Query2.FieldByName('tbf_RESID_TAX').AsFloat ;

         ///**---*   총급여액(근로소득)　산정 -------------*/
         Query0.FieldByName('tad_WKINCM').AsFloat    := ( Query0.FieldByName('tad_NOW_PY_SUM').AsFloat             +       ///* 현근무지급여총액     1   */
                                                          Query0.FieldByName('tad_NOW_B_SUM').AsFloat              +       ///* 현근무지상여총액     2   */
                                                          Query2.FieldByName('tad_PRE_PY_SUM').AsFloat             +       ///* 전근무지급여총액     3   */
                                                          Query2.FieldByName('tad_PRE_B_SUM').AsFloat              +       ///* 전근무지상여총액     4   */
                                                          Query2.FieldByName('tad_PRE_PY_SUM1').AsFloat            +       ///* 전근무지급여총액     5   */
                                                          Query2.FieldByName('tad_PRE_B_SUM2').AsFloat             );      ///* 전근무지상여총액     6   */


          ///*******************************************
          //---*   소득공제액 산정. -------------------
          //*******************************************/
         fn_get_adj_sogj;

          ///*******************************************************
          //*   세액　공제　계산처리　   SECTION                  *
          //******************************************************/
         fn_get_tax_ded;


          ///*-----------------------------------------------------
          //*   귀속연도 시작,종료일자 구하기                    *
          //-----------------------------------------------------*/
          with Query2 do
          begin
               Close; Sql.Clear;
               Sql.Add('  SELECT SUBSTRING(MIN(PY_DT),1,6)||''01''  tad_GUI_FDT,  ');
               Sql.Add('          MAX( CONVERT(CHAR(8), DATEADD(DD,-1, CONVERT(DATE, CONVERT(CHAR(6), DATEADD(MM,+1,PY_DT),112) +''01'')),112))  tad_GUI_TDT ');
               Sql.Add('     FROM GBMOSALT ');
               Sql.Add('    WHERE SUBSTRING(PY_DT,1,4) = SUBSTRING(' + '''' + Trim(ADJ_DT) + ''',1,4) ');
               Sql.Add('      AND  ID = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''   ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               Open;
          end;
          Query0.FieldByName('tad_GUI_FDT').AsString := Query2.FieldByName('tad_GUI_FDT').AsString;  ///* 귀속년도 시작일자   */
          Query0.FieldByName('tad_GUI_TDT').AsString := Query2.FieldByName('tad_GUI_TDT').AsString;  ///* 귀속년도 시작일자   */
     end;
end;


{/*-------------------------------------------------------------------*
 * 근로소득 공제 금액을 구하는 함수                                  *
 * 1999년 9월 세법개정으로 인해 변경함.                              *
 *-------------------------------------------------------------------*/}
Procedure fn_get_adj_sogj;
begin
{     ///**********   9909월　세법계정으로변경
    if ( tad_WKINCM <= (INT) GNRO_BASE ) then ///p 연 총급여가 근로소득 기준금액(5000000)보다 같거나 작으면 p/
        tad_WKINCM_D := tad_WKINCM
    else ///p연 총급여가 근로소득 기준금액(5000000)보다 크다면 p/
    begin
        if ( tad_WKINCM < 18333333 ) then
            tad_WKINCM_D := (INT) GNRO_BASE + ( tad_WKINCM - (INT) GNRO_BASE) * 0.3
        else
            tad_WKINCM_D := 9000000 ;
    end;


/****
092000*9909월　세법계정으로변경
092100*
092200     IF          PY06-AMT(10) <          5000001
092300     THEN
092400             MOVE    PY06-AMT(10)        TO      PY06-AMT(15)
092500     ELSE
092600       IF        PY06-AMT(10) <         15000001
092700       THEN
092800         COMPUTE     PY06-AMT(15)    =   5000000     +
092900                                        ((PY06-AMT(10)  -
093000                                          5000000)  *   0.4)
093100       ELSE
093200         COMPUTE PY06-AMT(15)    =       5000000
093300                                 +     (10000000 * 0.4)
093400                                 +     ((PY06-AMT(10)
093500                                     -  15000000) * 0.1)
093600       END-IF
093700       IF      PY06-AMT(15) >         12000000
093800       THEN
093900               MOVE   12000000         TO      PY06-AMT(15)
094000       ELSE
094100               CONTINUE
094200       END-IF
094300     END-IF.*************************************/}

{
GNRO_MAX      TAX_BASE[0]     /*  근로소득      공제한도액  */
GNRO_BASE     TAX_BASE[1]     /*  근로소득      공제기준액  */
BASE_GJ       TAX_BASE[2]     /*  기초          공제액      */
WIFE_GJ       TAX_BASE[3]     /*  배우자        공제액      */
FMLY_GJ       TAX_BASE[4]     /*  부양가족      공제액      */
SOSU_GJ       TAX_BASE[5]     /*  소수공제자 추가 공제액    */
SPEC_GJ       TAX_BASE[6]     /*  표준(특별)    공제액      */
}


     if ( Query0.FieldByName('tad_WKINCM').AsFloat <= TAX_BASE[1] )  then ///* 연 총급여가 근로소득 기준금액(5000000)보다 같거나 작으면 */
          Query0.FieldByName('tad_WKINCM_D').AsFloat := Query0.FieldByName('tad_WKINCM').AsFloat  ///* 근로소득공제  15 = 근로소득 10  */
     else ///* 연 총급여가 근로소득 기준금액(5,000,000)보다 크다면 */
     begin
          if ( Query0.FieldByName('tad_WKINCM').AsFloat < 15000001 ) then
               Query0.FieldByName('tad_WKINCM_D').AsFloat := TAX_BASE[1] + ( Query0.FieldByName('tad_WKINCM').AsFloat - TAX_BASE[1]) * 0.4
          else
               Query0.FieldByName('tad_WKINCM_D').AsFloat := TAX_BASE[1] + ( 10000000 * 0.4 )
                               + ( Query0.FieldByName('tad_WKINCM').AsFloat - 15000000) * 0.1 ;
          if ( Query0.FieldByName('tad_WKINCM_D').AsFloat > 12000000 ) then
               Query0.FieldByName('tad_WKINCM_D').AsFloat := 12000000 ;
     end;
     //dce_dbgwrite (DCE_LOG_ERROR,"<근로소득공제액>. ID = %s, WKINCM_D = %d, WKINCM = %d, GNRO_BASE = %d \n",
     //                                          tad_ID.arr,tad_WKINCM_D,tad_WKINCM ,     GNRO_BASE  );

     ///* 근로소득금액 = 근로소득 - 근로소득공제 */
     Query0.FieldByName('tad_WKINCM_MN').AsFloat := ( Query0.FieldByName('tad_WKINCM').AsFloat - Query0.FieldByName('tad_WKINCM_D').AsFloat );

     if ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '10') or
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '11') or
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '20') or
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '21') then
     begin
          ///* 직종이 10,...21이면, 과세표준금액 = 근로소득금액 */
          Query0.FieldByName('tad_TAXST_MN').AsFloat := Query0.FieldByName('tad_WKINCM_MN').AsFloat ;
     end;

     ///***************************
     //   인　적　공　제
     //**************************/
     ///* 본인공제 - 연100만원              */
     Query0.FieldByName('tad_BASE_D').AsFloat := TAX_BASE[6] ;

     ///* 배우자 공제 - 연100만원           */
     if ( Query1.FieldByName('tad_SPSE').AsFloat > 0 ) then
          Query0.FieldByName('tad_SPSE_D').AsFloat := TAX_BASE[3] ;

     ///* 부양가족 공제 - 연100만원         */
     if ( Query1.FieldByName('tad_DTAX_SPRT').AsFloat > 0 ) then
          Query0.FieldByName('tad_FAMILY_D').AsFloat := ( Query1.FieldByName('tad_DTAX_SPRT').AsFloat * TAX_BASE[4] ) ;

     ///***************************
     //   추　가　공　제
     //**************************/
     ///* 경로우대공제 - 연50만원 */
     if ( Query1.FieldByName('tad_ROLD_SPRT').AsFloat > 0 ) then
          Query0.FieldByName('tad_ROLD_D').AsFloat := ( Query1.FieldByName('tad_ROLD_SPRT').AsFloat * 500000 ) ;

     ///* 장애자 부양가족 공제 - 연50만원 */
     if ( Query1.FieldByName('tad_CRIPPLE').AsFloat > 0 ) then
          Query0.FieldByName('tad_HDC_D').AsFloat := ( Query1.FieldByName('tad_CRIPPLE').AsFloat * 500000 ) ;

     ///* 부녀자공제 - 연50만원 (구 부녀자세대주공제) */
     if ( Copy(Query1.FieldByName('tad_SSN').AsString,7,1)  = '1') then
     begin
          if ( Query1.FieldByName('tad_F_HUSEH').AsString = '1') or
             ( Query1.FieldByName('tad_WOMAN_D_CLS').AsString = '1') then
          begin
            //dce_dbgwrite (DCE_LOG_ERROR,"<남자이면서 부녀자세대주?>. ID = %s\n",tad_ID.arr);
          end;
     end
     else
     begin
          if ( Query1.FieldByName('tad_F_HUSEH').AsString = '1') then
          begin
               Query0.FieldByName('tad_WOMAN_D').AsFloat := 500000 ;
               //dce_dbgwrite (DCE_LOG_ERROR,"<부녀자세대주 공제>. ID = %s, tad_WOMAN_D = %d \n",
               //                                           tad_ID.arr,  tad_WOMAN_D );
          end;
     end;

     ///* 부녀자공제 - 연50만원 (구 맞벌이부부특별공제) */
     if ( Query1.FieldByName('tad_WOMAN_D_CLS').AsString = '1') then
     begin
          //dce_dbgwrite (DCE_LOG_ERROR,"<구 맞벌이부부특별공제>. ID = %s, tad_WOMAN_D_CLS = %s \n",
          //                                                tad_ID.arr,  tad_WOMAN_D_CLS.arr );
          Query0.FieldByName('tad_WOMAN_D').AsFloat  := Query0.FieldByName('tad_WOMAN_D').AsFloat + 500000 ;
          //dce_dbgwrite (DCE_LOG_ERROR,"<맞벌이공제액>. ID = %s, tad_WOMAN_D = %d \n",
          //                                       tad_ID.arr,  tad_WOMAN_D );
     end;


     ///* 자녀양육비공제 - 연50만원 */
     if ( Query1.FieldByName('tad_BRNGUP').AsFloat > 0 ) then
     begin
          Query0.FieldByName('tad_BRNGUP_D').AsFloat := Query1.FieldByName('tad_BRNGUP').AsFloat * 500000 ;
          //dce_dbgwrite (DCE_LOG_ERROR,"<자녀양육공제액>. ID = %s, tad_BRNGUP = %s, tad_BRNGUP_D = %d \n",
          //                                         tad_ID.arr,  tad_BRNGUP.arr,  tad_BRNGUP_D );
     end;

     ///* 추가공제（소수공제자）
     //  배우자및부양가족이 없는경우 100만원 추가 공제
     //                     있는경우　50만원 추가 공제 */
     if ( ( Query1.FieldByName('tad_SPSE').AsFloat = 0) and (Query1.FieldByName('tad_DTAX_SPRT').AsFloat = 0  ) ) then ///* 배우자나 부양가족이 없을 때*/
               Query0.FieldByName('tad_RARE_D').AsFloat  := Query0.FieldByName('tad_RARE_D').AsFloat + ( TAX_BASE[5] * 2 )
     else if ( ( Query1.FieldByName('tad_SPSE').AsFloat + Query1.FieldByName('tad_DTAX_SPRT').AsFloat ) = 1 )  then ///* 배우자와 부양가족 합이 1일때 */
               Query0.FieldByName('tad_RARE_D').AsFloat := Query0.FieldByName('tad_RARE_D').AsFloat + TAX_BASE[5] ;

     //dce_dbgwrite (DCE_LOG_ERROR,"<추가공제(소수공제자)>. ID = %s, tad_SPSE = %s, tad_DTAX_SPRT = %d, tad_RARE_D = %d \n",
     //                                                tad_ID.arr,  tad_SPSE.arr,  tad_DTAX_SPRT,      tad_RARE_D );

     ///***************************
     //   특　별　공　제
     //**************************/
     ///* 의료비　　공제액 */
     fn_get_careded;

     ///* 주택자금　공제액 9909 주택자금　공제액 720000 => 1800000*/
     Query0.FieldByName('tad_HOUSE_FUND').AsFloat := Query0.FieldByName('tad_HOUSE_FUND').AsFloat * 0.4 ;
     if ( Query0.FieldByName('tad_HOUSE_FUND').AsFloat > 1800000 ) then
          Query0.FieldByName('tad_HOUSE_FUND').AsFloat := 1800000 ;

     ///* 지정기부금공제 */
     Query0.FieldByName('tad_OUTGO_D').AsFloat := fn_get_outgo;

     ///* 계 또는　표준 (특별) 공제      */
     Query0.FieldByName('tad_SUM_ST_D').AsFloat :=
                                   ( Query0.FieldByName('tad_INSMONY_D').AsFloat  +    //* 보험료공제액        11   */
                                     Query0.FieldByName('tad_MEDMONY_D').AsFloat  +    //* 의료비공제액        12   */
                                     Query0.FieldByName('tad_EDUMONY_D').AsFloat  +    //* 교육비공제액        13   */
                                     Query0.FieldByName('tad_HOUSE_FUND').AsFloat +    //* 주택자금            14   */
                                     Query0.FieldByName('tad_OUTGO_D').AsFloat    );   //* 기부금              16   */

     if ( Query0.FieldByName('tad_SUM_ST_D').AsFloat < 600000 ) then
          Query0.FieldByName('tad_SUM_ST_D').AsFloat := 600000 ;

     ///***************************
     //   신용카드　공　제
     //**************************/
     ///* 신용카드 사용액 공제액 */
     fn_get_credit;
end;

{/*=================================================================
      의료비공제액 산출 함수
  ================================================================*/}
Procedure fn_get_careded;
begin
     i_NTMP1 := 0 ;
     i_NTMP2 := 0 ;
     i_NTMP3 := 0 ;

     i_NTMP1 := Query0.FieldByName('tad_WKINCM').AsFloat * 0.03 ;              //* 근로소득의 3%금액 */
     i_NTMP2 := Query4.FieldByName('tyg_CARE_COST').AsFloat + Query2.FieldByName('tbf_CARE_MONY').AsFloat ;  //* 공제테이블의 의료비와 전근무지의 의료비액 합계 */

     if ( i_NTMP1 < i_NTMP2 ) then
     begin
          i_NTMP3 := i_NTMP2 - i_NTMP1 ;

          if ( i_NTMP3 > 2000000 ) then
          begin
               if ( Query4.FieldByName('tyg_ROLD_CARE').AsFloat > 0 ) then   ///* 공제사항의 경로의료비가 있다면 */
               begin
                    i_NTMP3 := i_NTMP3 - 2000000;
                    if ( i_NTMP3 > Query4.FieldByName('tyg_ROLD_CARE').AsFloat ) then
                         Query0.FieldByName('tad_MEDMONY_D').AsFloat := ( 2000000 + Query4.FieldByName('tyg_ROLD_CARE').AsFloat )
                    else
                         Query0.FieldByName('tad_MEDMONY_D').AsFloat := ( 2000000 + i_NTMP3 );
               end
               else
                    Query0.FieldByName('tad_MEDMONY_D').AsFloat := 2000000 ;
          end
          else
               Query0.FieldByName('tad_MEDMONY_D').AsFloat := i_NTMP3 ;
     end
     else
          Query0.FieldByName('tad_MEDMONY_D').AsFloat := 0;

     //dce_dbgwrite (DCE_LOG_ERROR,"<의료비공제>. ID = %s, WKINCM = %d, MEDMONY_D = %d, i_NTMP1 = %d, i_NTMP2 = %d, i_NTMP3 = %d \n",
     //                                      tad_ID.arr,  tad_WKINCM,  tad_MEDMONY_D, i_NTMP1,      i_NTMP2,      i_NTMP3 );
end;


{/*=================================================================
    지정기부금공제액 산출 함수
  ================================================================*/}
Function fn_get_outgo : Double;
var
     i_return : Double;
begin
     i_return := 0;
     i_NTMP1 := 0 ;
     i_NTMP2 := 0 ;
     i_NTMP3 := 0 ;

     i_NTMP1 := Query4.FieldByName('tyg_DONAT_MONY').AsFloat + Query4.FieldByName('tyg_PRIVT_DONA').AsFloat ;  ///* 공제테이블의 기부금 + 사립기부금 */

     i_NTMP2 := Query0.FieldByName('tad_WKINCM_MN').AsFloat * 0.05 ;  ///* 근로소득금액의 5%  */

     //dce_dbgwrite (DCE_LOG_ERROR,"<기부금공제01>. ID = %s, tyg_DONAT_MONY = %d, tyg_PRIVT_DONA = %d, i_NTMP2 = %d, i_NTMP3 = %d \n",
     //                                        tad_ID.arr,  tyg_DONAT_MONY,      tyg_PRIVT_DONA,      i_NTMP2,      i_NTMP3 );

     if ( i_NTMP1 > i_NTMP2 ) then   ///* 기부금의 근로소득금액의 5%보다 크면 */
     begin
          i_NTMP3 := i_NTMP1 - i_NTMP2 ;

          if ( i_NTMP3 >= Query4.FieldByName('tyg_PRIVT_DONA').AsFloat ) then   ///*사립기부금보다 크면*/
          begin
               if ( Query4.FieldByName('tyg_PRIVT_DONA').AsFloat >= i_NTMP2  ) then   ///* 사립기부금이 근로소득금액5%보다 크면 */
                    i_return := i_NTMP2 * 2
               else
                    i_return := i_NTMP2 + Query4.FieldByName('tyg_PRIVT_DONA').AsFloat ;
          end
          else
          begin
               if ( i_NTMP3 >= i_NTMP2 ) then
                    i_return := i_NTMP2 * 2
               else
                    i_return := ( i_NTMP3 + i_NTMP2 );
          end;
     end
     else
          i_return := i_NTMP1 ;

     //dce_dbgwrite (DCE_LOG_ERROR,"<기부금공제02>. ID = %s, tyg_DONAT_MONY = %d, tyg_PRIVT_DONA = %d, i_NTMP2 = %d, i_NTMP3 = %d \n",
     //                                        tad_ID.arr,  tyg_DONAT_MONY,      tyg_PRIVT_DONA,      i_NTMP2,      i_NTMP3 );
     Result := i_return;
end;


{/*=================================================================
      신용카드사용 공제액 산출 함수
  ================================================================*/}
Procedure fn_get_credit;
begin
     ///* 신용카드 등 공제대상액 */
     tcr_CREDIT3 := Query4.FieldByName('tyg_CREDITCARD').AsFloat ;

     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType := ltBatchOptimistic;

     if ( Copy(ADJ_DT,1,4) = '1999' ) then
     begin
          //printf("\n 1999년도 정산년도 =  %s", ADJ_DT.arr );

          ///* 연간총급여액 : 9월1일부터 11월 30일까지의 총급여액에서 비과세소득을 제외한 금액 구하기*/
          with Query3 do
          begin
               Close; Sql.Clear;
               Sql.Add('  SELECT SUM(PY_T_SUM)  tcr_CREDIT4 ');
               Sql.Add('  FROM GBMOSALT                     ');
               Sql.Add('  WHERE PY_DT BETWEEN ''19990901''  AND ''19991130'' ');
               Sql.Add('    AND ID = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''  ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               Open;
          end;

          ///* 1999년도 연간총급여액 = 1999년9월1일부터 1999년11월30일까지 급여액(A)에서 비과세액(B)을 뺀 금액 */
          ///*******tcr_CREDIT4 = ( i_WKINCM1999 - i_OTH_NTAX_1999 );  (A)를 어떻게 구하지? *******/
          tcr_CREDIT4 := ( Query3.FieldByName('tcr_CREDIT4').AsFloat - i_OTH_NTAX_1999 );

          ///* 총급여액의 10% ( ④×10％ )*/
          tcr_CREDIT5 := ( tcr_CREDIT4 * 0.1 ) ;
          tcr_CREDIT5 := cut_10( tcr_CREDIT5 + 5 );

          ///* 총급여액의 10% 초과사용액 ( ③－⑤ )*/
          tcr_CREDIT6 := ( tcr_CREDIT3 - tcr_CREDIT5 ) ;

          ///* 공제가능액 ( ⑥×10％ )*/
          tcr_CREDIT7 := ( tcr_CREDIT3 - tcr_CREDIT5 ) ;

          ///* 공제한도액 ( 3백만원과 ⑤중 적은 금액 ) - 1999년은 100만원.*/
          if ( tcr_CREDIT5 > 1000000 ) then
               tcr_CREDIT8 := 1000000
          else
               tcr_CREDIT8 := tcr_CREDIT5  ;

          ///* 신용카드소득공제액 ( ⑦과 ⑧중 적은 금액 ) */
          if ( tcr_CREDIT7 > tcr_CREDIT8 ) then
               tcr_CREDIT9 := tcr_CREDIT7
          else
               tcr_CREDIT9 := tcr_CREDIT8  ;

     end
     else
     begin
          //printf("\n 2000년 이후 정산년도 =  %s", ADJ_DT.arr );

          ///* 연간총급여액 = 전년도 12월 1일부터 당해년도 11월30일까지 급여액 */
          with Query3 do
          begin
               Close; Sql.Clear;
               Sql.Add('  SELECT SUM(PY_T_SUM)  tcr_CREDIT4 ');
               Sql.Add('  FROM GBMOSALT                     ');
               Sql.Add('  WHERE PY_DT LIKE SUBSTRING(' + '''' + Trim(ADJ_DT) + ''', 1, 4 )||''%'' ');
               Sql.Add('    AND ID = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''  ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               Open;
          end;

          tcr_CREDIT4 := ( Query3.FieldByName('tcr_CREDIT4').AsFloat - Query0.FieldByName('tad_OTH_NTAX').AsFloat );


          ///* 총급여액의 10% ( ④×10％ )*/
          tcr_CREDIT5 :=  ( tcr_CREDIT4 * 0.1 ) ;
          tcr_CREDIT5 := cut_10( tcr_CREDIT5 + 5 );

          ///* 총급여액의 10% 초과사용액 ( ③－⑤ )*/
          tcr_CREDIT6 := ( tcr_CREDIT3 - tcr_CREDIT5 ) ;

          ///* 공제가능액 ( ⑥×10％ )*/
          tcr_CREDIT7 := ( tcr_CREDIT3 - tcr_CREDIT5 ) ;

          ///* 공제한도액 ( 3백만원과 ⑤중 적은 금액 ) */
          if ( tcr_CREDIT5 > 3000000 ) then
               tcr_CREDIT8 := 3000000
          else
               tcr_CREDIT8 := tcr_CREDIT5  ;

          ///* 신용카드소득공제액 ( ⑦과 ⑧중 적은 금액 ) */
          if ( tcr_CREDIT7 > tcr_CREDIT8 ) then
               tcr_CREDIT9 := tcr_CREDIT7
          else
               tcr_CREDIT9 := tcr_CREDIT8  ;
     end;

     //dce_dbgwrite (DCE_LOG_ERROR,"<신용카드공제>. ID = %s, 3 = %d, 4 = %d, 5 = %d, 6 = %d, 7 = %d, 8 = %d, 9 = %d \n",
     //         tad_ID.arr, tcr_CREDIT3, tcr_CREDIT4, tcr_CREDIT5, tcr_CREDIT6, tcr_CREDIT7, tcr_CREDIT8, tcr_CREDIT9 );
     Query3.Close;
     Query3.Free;

     if ( Query4.FieldByName('tyg_CREDITCARD').AsFloat  > 0 ) then
         fn_create_gbycredt;
end;

{/*-------------------------------------------------------------------*
 * 신용카드 공제관련  금액들을 TABLE(GBYCREDT) 에 저장하는 함수      *
 *-------------------------------------------------------------------*/}
Procedure fn_create_gbycredt;
begin
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType := ltBatchOptimistic;

     with Query3 do
     begin
          Close; Sql.Clear;
          Sql.Add(' DELETE GBYCREDT  ');
          Sql.Add(' WHERE ADJMT_DT = ' + '''' + Trim(ADJ_DT) + ''' ');
          Sql.Add('   AND ID       = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + ''' ');
          ExecSql;

          Close; Sql.Clear;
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
          Sql.Add('         ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''  ,                ');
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
Procedure fn_get_tax_ded;
begin
     i_NTMP1 := 0 ;

     if ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '10')  and
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '11')  and
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '20')  and
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '21')  then
     begin
          ///* 차감소득금액 */
          Query0.FieldByName('tad_GAP_IC_MN').AsFloat := Query0.FieldByName('tad_WKINCM_MN').AsFloat -
                           ( Query0.FieldByName('tad_SUM_ST_D').AsFloat   +       //* 계표준공제          19   */
                             Query0.FieldByName('tad_BASE_D').AsFloat     +       //* 기초공제            21   */
                             Query0.FieldByName('tad_SPSE_D').AsFloat     +       //* 배우자공제          22   */
                             Query0.FieldByName('tad_FAMILY_D').AsFloat   +       //* 부양가족공제        23   */
                             Query0.FieldByName('tad_HDC_D').AsFloat      +       //* 장애자공제          24   */
                             Query0.FieldByName('tad_ROLD_D').AsFloat     +       //* 경로우대공제        27   */
                             Query0.FieldByName('tad_WOMAN_D').AsFloat    +       //* 부녀자공제          28   */
                             Query0.FieldByName('tad_BRNGUP_D').AsFloat   +       //* 자녀양육공제        29   */
                             Query0.FieldByName('tad_RARE_D').AsFloat     ) ;     //* 소수공제            30   */

          if ( Query0.FieldByName('tad_GAP_IC_MN').AsFloat < 0 ) then
               Query0.FieldByName('tad_GAP_IC_MN').AsFloat := 0;

          ///* 연금저축　소득공제 72만원 한도 */
          Query0.FieldByName('tad_PEN_SVG_D').AsFloat := Query4.FieldByName('tyg_PSN_PEN').AsFloat * 0.4 ; ///* 공제테이블의 개인연금의 40% */
          if ( Query0.FieldByName('tad_PEN_SVG_D').AsFloat > 720000 ) then
               Query0.FieldByName('tad_PEN_SVG_D').AsFloat := 720000 ;

          ///* 종합소득　과세표준　및　세율 */
          Query0.FieldByName('tad_TAXST_MN').AsFloat := ( Query0.FieldByName('tad_GAP_IC_MN').AsFloat - Query0.FieldByName('tad_PEN_SVG_D').AsFloat ) ;

          //dce_dbgwrite (DCE_LOG_ERROR,"<세액공제01>. ID = %s, 직종 =%s, tad_GAP_IC_MN = %d, tad_PEN_SVG_D = %d, tad_TAXST_MN = %d\n",
          //                        tad_ID.arr,  tad_JOBTYPE_CD.arr, tad_GAP_IC_MN,      tad_PEN_SVG_D,      tad_TAXST_MN);
     end;

     if ( Query0.FieldByName('tad_TAXST_MN').AsFloat < 0 ) then
          Query0.FieldByName('tad_TAXST_MN').AsFloat := 0 ;

     ///** 산출세액　계산처리　   SECTION  **/
     Query0.FieldByName('tad_COMPUT_TAX').AsFloat := fn_get_adj_taxrate( Query0.FieldByName('tad_TAXST_MN').AsFloat );

     ///** 근로소득세액　공제   SECTION  **/
     if ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '10')  and
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '11')  and
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '20')  and
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString <> '21')  then
     begin
          if ( Query0.FieldByName('tad_COMPUT_TAX').AsFloat > 500000 ) then   ///* 산출세액이 50만원보다 크면 */
          begin
               Query0.FieldByName('tad_WK_TAX_D').AsFloat := ( Query0.FieldByName('tad_COMPUT_TAX').AsFloat - 500000 ) * 0.3 ;
               Query0.FieldByName('tad_WK_TAX_D').AsFloat := Query0.FieldByName('tad_WK_TAX_D').AsFloat + 225000 ;
          end
          else
               Query0.FieldByName('tad_WK_TAX_D').AsFloat := Query0.FieldByName('tad_COMPUT_TAX').AsFloat * 0.45 ;

          if ( Query0.FieldByName('tad_WK_TAX_D').AsFloat > 600000 ) then
               Query0.FieldByName('tad_WK_TAX_D').AsFloat := 600000 ;


          ///** 저축세액 공제(기금출연금) SECTION  **/
          Query0.FieldByName('tad_SVG_TAX_DM').AsFloat := ( Query1.FieldByName('tys_PY_FUND_MN').AsFloat +
                                                            Query4.FieldByName('tyg_FUND_OUTGO').AsFloat +
                                                            Query2.FieldByName('tbf_FND_OUTGO').AsFloat );

          //dce_dbgwrite (DCE_LOG_ERROR,"<기금출연금>. ID = %s, SVG_TAX_DM = %d, PY_FUND_MN = %d, FUND_OUTGO = %d, FND_OUTGO = %d \n",
          //        tad_ID.arr,  tad_SVG_TAX_DM, tys_PY_FUND_MN,      tyg_FUND_OUTGO,      tbf_FND_OUTGO );

          if ( Query0.FieldByName('tad_COMPUT_TAX').AsFloat > 0 ) then
          begin
               if ( Query0.FieldByName('tad_COMPUT_TAX').AsFloat < Query0.FieldByName('tad_WK_TAX_D').AsFloat ) then
                    Query0.FieldByName('tad_SVG_TAX_DM').AsFloat := 0
             else
                    i_NTMP1 := ( Query0.FieldByName('tad_COMPUT_TAX').AsFloat - Query0.FieldByName('tad_WK_TAX_D').AsFloat );
          end;

          if ( i_NTMP1 < Query0.FieldByName('tad_SVG_TAX_DM').AsFloat ) then   ///* 기금출연금(i_NTMP1)이 저축세액공제기금(tad_SVG_TAX_DM)보다 작으면 */
               Query0.FieldByName('tad_SVG_TAX_DM').AsFloat := i_NTMP1;


          ///** 주택차입금 상환공제 SECTION  **/
          Query0.FieldByName('tad_HOUSE_LOAN').AsFloat := Query4.FieldByName('tyg_NOTSLD_HSE').AsFloat * 0.3 ; ///* 주택차입금미분양 = 미분양주택 * 0.3 */

          ///** 근로자주식저축세액공제 SECTION  **/
          if ( Query4.FieldByName('tyg_STOCK_SVG').AsFloat >= 20000000 ) then
               Query0.FieldByName('tad_STOSVG_D').AsFloat := 20000000 * 0.05
          else
               Query0.FieldByName('tad_STOSVG_D').AsFloat := Query4.FieldByName('tyg_STOCK_SVG').AsFloat * 0.05 ;


          ///** 세액공제계 SECTION  **/
          Query0.FieldByName('tad_TAX_D_SUM').AsFloat := ( Query0.FieldByName('tad_FR_PY_TAX').AsFloat  +       //* 외국납부세액        35   */
                                                           Query0.FieldByName('tad_WK_TAX_D').AsFloat   +       //* 근로소득세액공제    36   */
                                                           Query0.FieldByName('tad_SVG_TAX_DM').AsFloat +       //* 저축세액공제기금    37   */
                                                           Query0.FieldByName('tad_HOUSE_LOAN').AsFloat +       //* 주택차입금미분양    38   */
                                                           Query0.FieldByName('tad_STOSVG_D').AsFloat   ) ;     //* 주식저축공제        40   */
     end;

     //*-----------------------------------------*
     //     소득　결정세액 (산출세액-세액공제계)
     //**------------------------------------------*/

     if ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '10')  or
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '11')  or
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '20')  or
        ( Query1.FieldByName('tad_JOBTYPE_CD').AsString = '21')  then
     begin
          ///* 소득결정세액        46  =  산출세액            34   */
          Query0.FieldByName('tad_INCM_DCSN').AsFloat  := Query0.FieldByName('tad_COMPUT_TAX').AsFloat ;
          Query0.FieldByName('tad_FR_PY_TAX').AsFloat  := 0;      //* 외국납부세액        35   */
          Query0.FieldByName('tad_WK_TAX_D').AsFloat   := 0;      //* 근로소득세액공제    36   */
          Query0.FieldByName('tad_SVG_TAX_DM').AsFloat := 0;      //* 저축세액공제기금    37   */
          Query0.FieldByName('tad_HOUSE_LOAN').AsFloat := 0;      //* 주택차입금미분양    38   */
          Query0.FieldByName('tad_STOSVG_D').AsFloat   := 0;      //* 주식저축공제        40   */
     end
     else
          Query0.FieldByName('tad_INCM_DCSN').AsFloat  := ( Query0.FieldByName('tad_COMPUT_TAX').AsFloat -
                                                            Query0.FieldByName('tad_TAX_D_SUM').AsFloat ) ; ///* 산출세액 34 - 세액공제및감면계 45 */

     //*--------------------------------*
     //     결정  농어촌　특별세
     //**--------------------------------*/
     if ( Query0.FieldByName('tad_HOUSE_LOAN').AsFloat > 1 ) then   ///* 주택차입금미분양    38   */
          ///* 결정농어촌특별세    47   */
          Query0.FieldByName('tad_DC_SPC_TAX').AsFloat :=  ( Query0.FieldByName('tad_HOUSE_LOAN').AsFloat * 0.2 ) ;

     //*--------------------------------*
     //     결정  주민세
     //**--------------------------------*/
     if ( Query0.FieldByName('tad_INCM_DCSN').AsFloat  > 1 )  then  ///* 소득결정세액        46   */
          ///* 결정주민세 48 = ( 소득결정세액  46 ) * 0.1  */
          Query0.FieldByName('tad_DC_R_TAX').AsFloat :=  ( Query0.FieldByName('tad_INCM_DCSN').AsFloat * 0.1 )
     else
     begin
          Query0.FieldByName('tad_INCM_DCSN').AsFloat   :=  0;     //* 소득결정세액        46   */
          Query0.FieldByName('tad_DC_SPC_TAX').AsFloat  :=  0;     //* 결정농어촌특별세    47   */
          Query0.FieldByName('tad_DC_R_TAX').AsFloat    :=  0;     //* 결정주민세          48   */
     end;

     //*--------------------------------*
     //     차감징수　소득세
     //**--------------------------------*/
     ///* 차감징수소득세   55   */
     Query0.FieldByName('tad_GAP_JITAX').AsFloat  :=  Query0.FieldByName('tad_INCM_DCSN').AsFloat       ///* 소득결정세액        46   */
                    - ( Query0.FieldByName('tad_NOW_JITAX').AsFloat +     ///* 현근무지징수소득세  49   */
                        Query0.FieldByName('tad_PRE_JITAX').AsFloat ) ;   ///* 전근무지징수소득세  52   */

     Query0.FieldByName('tad_GAP_JITAX').AsFloat := cut_10( Query0.FieldByName('tad_GAP_JITAX').AsFloat );


     //*--------------------------------*
     //     차감징수　농어촌　특별세
     //**--------------------------------*/
     ///* 차감징수농어촌특별세56   */
     Query0.FieldByName('tad_GAP_JSTAX').AsFloat  :=  Query0.FieldByName('tad_DC_SPC_TAX').AsFloat      //* 결정농어촌특별세    47   */
                    - ( Query0.FieldByName('tad_NOW_JSTAX').AsFloat +     //* 현근무지징수농어촌특별세 50 */
                        Query0.FieldByName('tad_PRE_JSTAX').AsFloat );    //* 전근무지징수농어촌특별세 53 */

     Query0.FieldByName('tad_GAP_JSTAX').AsFloat := cut_10 ( Query0.FieldByName('tad_GAP_JSTAX').AsFloat );

     //*--------------------------------*
     //     차감징수　주민세
     //**--------------------------------*/
     //* 차감징수주민세      57   */
     Query0.FieldByName('tad_GAP_JRTAX').AsFloat := Query0.FieldByName('tad_DC_R_TAX').AsFloat        //* 결정주민세          48 */
                  - ( Query0.FieldByName('tad_NOW_JRTAX').AsFloat +     //* 현근무지징수주민세  51 */
                      Query0.FieldByName('tad_PRE_JRTAX').AsFloat );    //* 전근무지징수주민세  54 */

     Query0.FieldByName('tad_GAP_JRTAX').AsFloat := cut_10 ( Query0.FieldByName('tad_GAP_JRTAX').AsFloat );
end;



{/*----------------------------------------------------------------------------*
 *  과세표준금액 으로 세율 및 세액 계산                                       *
 *     과세표준 금액이 인수로 오고                                            *
 *     retrun 값은  과세표준금액으로 계산된 세액 이다.                        *
 *----------------------------------------------------------------------------*/}
Function fn_get_adj_taxrate( amt : Double ) : Double;
var
     i_return : Double;
begin
     i_return := 0;
     i_NTMP1 := 0 ;

     if ( amt  <= 0 ) then   ///* 과세표준금액 == 0  */
         Result := 0;

     i_NTMP1         := amt ;

     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType := ltBatchOptimistic;
     //* 급여세율금액 table에서 세율과 누진공제액을 찾는다. */
     with Query3 do
     begin
          Close; Sql.Clear;
          Sql.Add('  SELECT   YR_FMONY    tax_YR_FMONY,   ');                    //* 연간보수총액                */
          Sql.Add('           YR_TMONY    tax_YR_TMONY,   ');                    //* 연간보수총액(TO)            */
          Sql.Add('           TAX_RATE    tax_TAX_RATE ,  ');                    //* 급여세율                    */
          Sql.Add('           TAX_NUJIN   tax_TAX_NUJIN   ');                    //* 누진세액                    */
          Sql.Add('  FROM   GBTAXRAT                      ');
          Sql.Add('  WHERE   YR_FMONY <= ' + FloattoStr(i_NTMP1) + '  ');
          Sql.Add('    AND   YR_TMONY >= ' + FloattoStr(i_NTMP1) + '  ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
     end;
     i_return  := ( ( i_NTMP1 - Query3.FieldByName('tax_YR_FMONY').AsFloat) * Query3.FieldByName('tax_TAX_RATE').AsFloat / 100 );

     i_return  := ( i_return + Query3.FieldByName('tax_TAX_NUJIN').AsFloat );

     //dce_dbgwrite (DCE_LOG_ERROR,"<급여 산출 세액>. ID = %s, FMONY = %d, TMONY = %d, RATE = %d, NUJIN = %d, i_return = %d \n",
     //                                           tad_ID.arr, tax_YR_FMONY, tax_YR_TMONY, tax_TAX_RATE, tax_TAX_NUJIN,i_return );
     Query3.Close;
     Query3.Free;
     Result :=  i_return;
end;



{/*----------------------------------------------------------------------------*
 *           연말정산 계산 실적 저장                                          *
 *----------------------------------------------------------------------------*/}
Function fn_update_adj : Boolean;
var
     g_error : Boolean;
begin
     g_error := update_tax_gbyradjt;  ///*     연말정산 table              */
     Result  := g_error;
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
Function update_tax_gbyradjt : Boolean;
begin
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Try
          with Query3 do
          begin
               Close; Sql.Clear;
               Sql.Add(' UPDATE  GBYRADJT SET ');
               Sql.Add('     NOW_PY_SUM     =  ' + Query0.FieldByName('tad_NOW_PY_SUM').AsString + '  ,');       //* 현근무지급여총액     1   */
               Sql.Add('     NOW_B_SUM      =  ' + Query0.FieldByName('tad_NOW_B_SUM').AsString + '   ,');       //* 현근무지상여총액     2   */
               Sql.Add('     PRE_PY_SUM     =  ' + Query0.FieldByName('tad_PRE_PY_SUM').AsString + '  ,');       //* 전근무지급여총액     3   */
               Sql.Add('     PRE_B_SUM      =  ' + Query0.FieldByName('tad_PRE_B_SUM').AsString + '   ,');       //* 전근무지상여총액     4   */
               Sql.Add('     PRE_PY_SUM1    =  ' + Query0.FieldByName('tad_PRE_PY_SUM1').AsString + ' ,');       //* 전근무지급여총액     5   */
               Sql.Add('     PRE_B_SUM2     =  ' + Query0.FieldByName('tad_PRE_B_SUM2').AsString + '  ,');       //* 전근무지상여총액     6   */
               Sql.Add('     YMVAC_ALW      =  ' + Query0.FieldByName('tad_YMVAC_ALW').AsString + '   ,');       //* 년월차및휴일수당     7   */
               Sql.Add('     ATT_ALW        =  ' + Query0.FieldByName('tad_ATT_ALW').AsString + '     ,');       //* 정근수당             8   */
               Sql.Add('     OTH_NTAX       =  ' + Query0.FieldByName('tad_OTH_NTAX').AsString + '    ,');       //* 기타비과세           9   */
               Sql.Add('     WKINCM         =  ' + Query0.FieldByName('tad_WKINCM').AsString + '      ,');       //* 근로소득            10   */
               Sql.Add('     INSMONY_D      =  ' + Query0.FieldByName('tad_INSMONY_D').AsString + '   ,');       //* 보험료공제액        11   */
               Sql.Add('     MEDMONY_D      =  ' + Query0.FieldByName('tad_MEDMONY_D').AsString + '   ,');       //* 의료비공제액        12   */
               Sql.Add('     EDUMONY_D      =  ' + Query0.FieldByName('tad_EDUMONY_D').AsString + '   ,');       //* 교육비공제액        13   */
               Sql.Add('     HOUSE_FUND     =  ' + Query0.FieldByName('tad_HOUSE_FUND').AsString + '  ,');       //* 주택자금            14   */
               Sql.Add('     WKINCM_D       =  ' + Query0.FieldByName('tad_WKINCM_D').AsString + '    ,');       //* 근로소득공제        15   */
               Sql.Add('     OUTGO_D        =  ' + Query0.FieldByName('tad_OUTGO_D').AsString + '     ,');       //* 기부금              16   */
               Sql.Add('     SPARE2_D       =  ' + Query0.FieldByName('tad_SPARE2_D').AsString + '    ,');       //* 경비예비2           17   */
               Sql.Add('     WKINCM_MN      =  ' + Query0.FieldByName('tad_WKINCM_MN').AsString + '   ,');       //* 근로소득금액        18   */
               Sql.Add('     SUM_ST_D       =  ' + Query0.FieldByName('tad_SUM_ST_D').AsString + '    ,');       //* 계표준공제          19   */
               Sql.Add('     SPACE          =  ' + Query0.FieldByName('tad_SPACE').AsString + '       ,');       //* 공란　              20   */
               Sql.Add('     BASE_D         =  ' + Query0.FieldByName('tad_BASE_D').AsString + '      ,');       //* 기초공제            21   */
               Sql.Add('     SPSE_D         =  ' + Query0.FieldByName('tad_SPSE_D').AsString + '      ,');       //* 배우자공제          22   */
               Sql.Add('     FAMILY_D       =  ' + Query0.FieldByName('tad_FAMILY_D').AsString + '    ,');       //* 부양가족공제        23   */
               Sql.Add('     HDC_D          =  ' + Query0.FieldByName('tad_HDC_D').AsString + '       ,');       //* 장애자공제          24   */
               Sql.Add('     SPACE2         =  ' + Query0.FieldByName('tad_SPACE2').AsString + '      ,');       //* 공란2               25   */
               Sql.Add('     SPACE3         =  ' + Query0.FieldByName('tad_SPACE3').AsString + '      ,');       //* 공란3               26   */
               Sql.Add('     ROLD_D         =  ' + Query0.FieldByName('tad_ROLD_D').AsString + '      ,');       //* 경로우대공제        27   */
               Sql.Add('     WOMAN_D        =  ' + Query0.FieldByName('tad_WOMAN_D').AsString + '     ,');       //* 부녀자공제          28   */
               Sql.Add('     BRNGUP_D       =  ' + Query0.FieldByName('tad_BRNGUP_D').AsString + '    ,');       //* 자녀양육공제        29   */
               Sql.Add('     RARE_D         =  ' + Query0.FieldByName('tad_RARE_D').AsString + '      ,');       //* 소수공제            30   */
               Sql.Add('     PEN_SVG_D      =  ' + Query0.FieldByName('tad_PEN_SVG_D').AsString + '   ,');       //* 연금저축소득공제    31   */
               Sql.Add('     GAP_IC_MN      =  ' + Query0.FieldByName('tad_GAP_IC_MN').AsString + '   ,');       //* 차감소득금액        32   */
               Sql.Add('     TAXST_MN       =  ' + Query0.FieldByName('tad_TAXST_MN').AsString + '    ,');       //* 과세표준금액        33   */
               Sql.Add('     COMPUT_TAX     =  ' + Query0.FieldByName('tad_COMPUT_TAX').AsString + '  ,');       //* 산출세액            34   */
               Sql.Add('     FR_PY_TAX      =  ' + Query0.FieldByName('tad_FR_PY_TAX').AsString + '   ,');       //* 외국납부세액        35   */
               Sql.Add('     WK_TAX_D       =  ' + Query0.FieldByName('tad_WK_TAX_D').AsString + '    ,');       //* 근로소득세액공제    36   */
               Sql.Add('     SVG_TAX_DM     =  ' + Query0.FieldByName('tad_SVG_TAX_DM').AsString + '  ,');       //* 저축세액공제기금    37   */
               Sql.Add('     HOUSE_LOAN     =  ' + Query0.FieldByName('tad_HOUSE_LOAN').AsString + '  ,');       //* 주택차입금미분양    38   */
               Sql.Add('     FR_WK_D        =  ' + Query0.FieldByName('tad_FR_WK_D').AsString + '     ,');       //* 국외근로소득공제    39   */
               Sql.Add('     STOSVG_D       =  ' + Query0.FieldByName('tad_STOSVG_D').AsString + '    ,');       //* 주식저축공제        40   */
               Sql.Add('     TAX_DCNT       =  ' + Query0.FieldByName('tad_TAX_DCNT').AsString + '    ,');       //* 세액감면            41   */
               Sql.Add('     TAX_S1         =  ' + Query0.FieldByName('tad_TAX_S1').AsString + '      ,');       //* 세액공제예비１      42   */
               Sql.Add('     TAX_S2         =  ' + Query0.FieldByName('tad_TAX_S2').AsString + '      ,');       //* 세액공제예비２      43   */
               Sql.Add('     OTH_TAX_D      =  ' + Query0.FieldByName('tad_OTH_TAX_D').AsString + '   ,');       //* 기타세액공제        44   */
               Sql.Add('     TAX_D_SUM      =  ' + Query0.FieldByName('tad_TAX_D_SUM').AsString + '   ,');       //* 세액공제및감면계    45   */
               Sql.Add('     INCM_DCSN      =  ' + Query0.FieldByName('tad_INCM_DCSN').AsString + '   ,');       //* 소득결정세액        46   */
               Sql.Add('     DC_SPC_TAX     =  ' + Query0.FieldByName('tad_DC_SPC_TAX').AsString + '  ,');       //* 결정농어촌특별세    47   */
               Sql.Add('     DC_R_TAX       =  ' + Query0.FieldByName('tad_DC_R_TAX').AsString + '    ,');       //* 결정주민세          48   */
               Sql.Add('     NOW_JITAX      =  ' + Query0.FieldByName('tad_NOW_JITAX').AsString + '   ,');       //* 현근무지징수소득세  49   */
               Sql.Add('     NOW_JSTAX      =  ' + Query0.FieldByName('tad_NOW_JSTAX').AsString + '   ,');       //* 현근무지징수농어촌특별세 */
               Sql.Add('     NOW_JRTAX      =  ' + Query0.FieldByName('tad_NOW_JRTAX').AsString + '   ,');       //* 현근무지징수주민세  51   */
               Sql.Add('     PRE_JITAX      =  ' + Query0.FieldByName('tad_PRE_JITAX').AsString + '   ,');       //* 전근무지징수소득세  52   */
               Sql.Add('     PRE_JSTAX      =  ' + Query0.FieldByName('tad_PRE_JSTAX').AsString + '   ,');       //* 전근무지징수농어촌특별세 */
               Sql.Add('     PRE_JRTAX      =  ' + Query0.FieldByName('tad_PRE_JRTAX').AsString + '   ,');       //* 전근무지징수주민세  54   */
               Sql.Add('     GAP_JITAX      =  ' + Query0.FieldByName('tad_GAP_JITAX').AsString + '   ,');       //* 차감징수소득세      55   */
               Sql.Add('     GAP_JSTAX      =  ' + Query0.FieldByName('tad_GAP_JSTAX').AsString + '   ,');       //* 차감징수농어촌특별세56   */
               Sql.Add('     GAP_JRTAX      =  ' + Query0.FieldByName('tad_GAP_JRTAX').AsString + '   ,');       //* 차감징수주민세      57   */
               Sql.Add('     LST_SAL        =  ' + Query0.FieldByName('tad_LST_SAL').AsString + '     ,');       //* 최종월정급여　      58   */
               Sql.Add('     SPARE1         =  ' + Query0.FieldByName('tad_SPARE1').AsString + '      ,');       //* 예비1               59   */
               Sql.Add('     SPARE2         =  ' + Query0.FieldByName('tad_SPARE2').AsString + '      ,');       //* 예비2               60   */
               Sql.Add('     EDIT_DT        =  CONVERT(CHAR(8),GETDATE(),112) ,');    //* 수정일                  */
               Sql.Add('     EDIT_ID        =  ' + '''' + Trim(ID_WK) + '''                       ,');      //* 수정자                  */
               Sql.Add('     GUI_FDT        =  ' + '''' + Trim(Query0.FieldByName('tad_GUI_FDT').AsString) + '''   ,');      //* 귀속년도 시작일자*/
               Sql.Add('     GUI_TDT        =  ' + '''' + Trim(Query0.FieldByName('tad_GUI_TDT').AsString) + '''   ,');      //* 귀속년도 종료일자*/
               Sql.Add('     CREDIT_D       =  ' + Query0.FieldByName('tad_CREDIT_D').AsString + '                 ');      //* 신용카드공제액             */
               Sql.Add(' WHERE ID          = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + '''   ');
               Sql.Add('   AND ADJMT_DT    = ' + '''' + Trim(ADJ_DT) + '''   ');
               m_Memo.Text := '';
               m_Memo.Text := Sql.Text;
               ExecSql;
               Result := True;
               Close; Free;
          end;
     Except
           on E: Exception  do begin
                    Result := False;
                    //SHOWMESSAGE('AAAA');
                    pub_ErrMsg := E.Message;
                    Query3.Close; Query3.Free;
           end;
     end;
end;


end.
 