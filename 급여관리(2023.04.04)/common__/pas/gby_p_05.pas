{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 근로소득정산                                        |
|    3. PROGRAM    명  : 교수직 서울대 자료 파일 생성 처리                   |
|    4. PROGRAM    ID  : gby_p_05.pc                                         |
|    5. 작   성    일  : 1999.11.06              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
|                                                                            |
***  교수정산후　DATA 서울대학교로                           ***
***  전산실　박동순　880-5376
***  E-MAIL  DSPARK@PLAZA.SNU.AC.KR
*****************************************************************************/}
unit  gby_p_05;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, Db, ADODB,Variants,  SERPCOMM;


var  
     ADJ_DT         : String ;    ///*  정산일자                  */
     SVG_FILENAME   : String ;    ///*  생성될 파일명             */
     m_ListBox      : TListBox;
     m_Memo         : TMemo;
     i_NTMP1        : Double ;    ///*  interger temp             */
     i_NTMP2        : Double ;    ///*  interger temp             */

     i_PY_SUM       : Double ;    ///* 지급총액용 변수            */
     i_BOSUAMT      : Double ;    ///* 보수총액산정용 변수        */

     i_WK_CNT       : Double ;    ///* 근무개월산정용 변수        */
     SEQ            : Double ;    ///* 일련번호용 변수 */
     make_cnt       : Double ;    ///* 자료건수        */

     error_cnt      : Double ;    ///* 에러메시지 작성용 변수 */
     fp             : TextFile  ;    ///*  out file pointer          */
     s_ReturnMsg    : String;

     Function  gby_calc05_proc( isvg_filename ,
                                iadj_dt   : String ;
                                mListBox  : TListBox ;
                                iMemo     : TMemo) : Double;
     Procedure make_sam_seoul_file;
     function make_yradj_seoul_univ : Double;


implementation

uses mUtils,GBDMT;
{/*----------------------------------------------------------------------------*
   MAIN  MODULE  ( 연말정산 후 교수직 데이터를 서울대학교로 보내기 위한 작업 )
 *----------------------------------------------------------------------------*/}
Function  gby_calc05_proc( isvg_filename ,
                           iadj_dt   : String ;
                           mListBox  : TListBox ;
                           iMemo     : TMemo) : Double;
var
     i_temp : Integer;
begin
     i_temp := 0;
     error_cnt   := 0;
     s_ReturnMsg := '';
     SVG_FILENAME := isvg_filename;
     ADJ_DT  := iadj_dt;
     m_ListBox := mListBox;
     m_Memo    := iMemo;

     make_cnt := make_yradj_seoul_univ;

    s_ReturnMsg :=  '★서울대학교 제출용  파일 자료가 ' + FloatToStr(SEQ) + '건 생성되었습니다.';
    m_ListBox.Items.Add(s_ReturnMsg);
    m_ListBox.Refresh;
    s_ReturnMsg :=  '자료생성 실패 → ' + FloatToStr(error_cnt) + ' 건';
    m_ListBox.Items.Add(s_ReturnMsg);
    m_ListBox.Refresh;
    Result :=  make_cnt ;
end;


{/*----------------------------------------------------------------------------*
 *    서울대학교용 근로소득 파일 생성                                       *
 *----------------------------------------------------------------------------*/}
function make_yradj_seoul_univ : Double;
begin
    make_sam_seoul_file;     ///*  FILE을 생성한다.  */

    Result :=  SEQ;
end;


{/*-------------------------------------------------------------------------
    자료를 생성한다.
---------------------------------------------------------------------------*/}
Procedure make_sam_seoul_file;
var
     Temp_String : String;
     Temp_value : Double;
begin
     SEQ := 0 ;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;

     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT      ID          ,     /* 개인번호                     */ ');
          Sql.Add('               ADJMT_DT    ,     /* 정산일자                     */ ');
          Sql.Add('               JOBTYPE_CD  ,     /* 직종코드                     */ ');
          Sql.Add('               NM          ,     /* 성명                         */ ');
          Sql.Add('               SSN         ,     /* 주민등록번호                 */ ');
          Sql.Add('               JOBTYPE1_CD ,     /* 직종구분                     */ ');
          Sql.Add('               POSRK_CD    ,     /* 직급코드                     */ ');
          Sql.Add('               NOW_P_SUM   ,     /* 현근무지급여총액          1  */ ');
          Sql.Add('               NOW_B_SUM   ,     /* 현근무지상여총액          2  */ ');
          Sql.Add('               PRE_P_SUM1  ,     /* 전근무지급여총액          3  */ ');
          Sql.Add('               PRE_B_SUM1  ,     /* 전근무지상여총액          4  */ ');
          Sql.Add('               PRE_P_SUM2  ,     /* 전근무지급여총액          5  */ ');
          Sql.Add('               PRE_B_SUM2  ,     /* 전근무지상여총액          6  */ ');
          Sql.Add('               OTHER_TAX   ,     /* 기타비과세                9  */ ');
          Sql.Add('               WKINCM      ,     /* 근로소득                 10  */ ');
          Sql.Add('               INSMONY_D   ,     /* 보험료공제액             11  */ ');
          Sql.Add('               MEDMONY_D   ,     /* 의료비공제액             12  */ ');
          Sql.Add('               EDUMONY_D   ,     /* 교육비공제액             13  */ ');
          Sql.Add('               HOUSE_FUND  ,     /* 주택자금                 14  */ ');
          Sql.Add('               WKINCM_D    ,     /* 근로소득공제             15  */ ');
          Sql.Add('               OUTGO_D     ,     /* 기부금                   16  */ ');
          Sql.Add('               SPARE2_D    ,     /* 경비예비2                17  */ ');
          Sql.Add('               WKINCM_MN   ,     /* 근로소득금액             18  */ ');
          Sql.Add('               SUM_ST_D    ,     /* 계표준공제               19  */ ');
          Sql.Add('               SPACE       ,     /* 공란　                   20  */ ');
          Sql.Add('               BASE_D      ,     /* 기초공제                 21  */ ');
          Sql.Add('               SPSE_D      ,     /* 배우자공제               22  */ ');
          Sql.Add('               FAMILY_D    ,     /* 부양가족공제             23  */ ');
          Sql.Add('               HDC_D       ,     /* 장애자공제               24  */ ');
          Sql.Add('               SPACE2      ,     /* 공란2                    25  */ ');
          Sql.Add('               SPACE3      ,     /* 공란3                    26  */ ');
          Sql.Add('               ROLD_D      ,     /* 경로우대공제             27  */ ');
          Sql.Add('               WOMAN_D     ,     /* 부녀자공제               28  */ ');
          Sql.Add('               BRNGUP_D    ,     /* 자녀양육공제             29  */ ');
          Sql.Add('               RARE_D      ,     /* 소수공제                 30  */ ');
          Sql.Add('               PEN_SVG_D   ,     /* 연금저축소득공제         31  */ ');
          Sql.Add('               GAP_IC_MN   ,     /* 차감소득금액             32  */ ');
          Sql.Add('               TAXST_MN    ,     /* 과세표준금액             33  */ ');
          Sql.Add('               COMPUT_TAX  ,     /* 산출세액                 34  */ ');
          Sql.Add('               FR_PY_TAX   ,     /* 외국납부세액             35  */ ');
          Sql.Add('               WK_TAX_D    ,     /* 근로소득세액공제         36  */ ');
          Sql.Add('               SVG_TAX_DM  ,     /* 저축세액공제기금         37  */ ');
          Sql.Add('               HOUSE_LOAN  ,     /* 주택차입금미분양         38  */ ');
          Sql.Add('               FR_WK_D     ,     /* 국외근로소득공제         39  */ ');
          Sql.Add('               STOSVG_D    ,     /* 주식저축공제             40  */ ');
          Sql.Add('               TAX_DCNT    ,     /* 세액감면                 41  */ ');
          Sql.Add('               TAX_S1      ,     /* 세액공제예비１           42  */ ');
          Sql.Add('               TAX_S2      ,     /* 세액공제예비２           43  */ ');
          Sql.Add('               OTH_TAX_D   ,     /* 기타세액공제             44  */ ');
          Sql.Add('               TAX_D_SUM   ,     /* 세액공제및감면계         45  */ ');
          Sql.Add('               INCM_DCSN   ,     /* 소득결정세액             46  */ ');
          Sql.Add('               DC_SPC_TAX  ,     /* 결정농어촌특별세         47  */ ');
          Sql.Add('               DC_R_TAX    ,     /* 결정주민세               48  */ ');
          Sql.Add('               NOW_JITAX   ,     /* 현근무지징수소득세       49  */ ');
          Sql.Add('               NOW_JSTAX   ,     /* 현근무지징수농어촌특별세 50  */ ');
          Sql.Add('               NOW_JRTAX   ,     /* 현근무지징수주민세       51  */ ');
          Sql.Add('               PRE_JITAX   ,     /* 전근무지징수소득세       52  */ ');
          Sql.Add('               PRE_JSTAX   ,     /* 전근무지징수농어촌특별세 53  */ ');
          Sql.Add('               PRE_JRTAX   ,     /* 전근무지징수주민세       54  */ ');
          Sql.Add('               GAP_JITAX   ,     /* 차감징수소득세           55  */ ');
          Sql.Add('               GAP_JSTAX   ,     /* 차감징수농어촌특별세     56  */ ');
          Sql.Add('               GAP_JRTAX         /* 차감징수주민세           57  */ ');
          Sql.Add('        FROM   GBYRADJMT                                             ');
          Sql.Add('       WHERE   ADJMT_DT     = ' + '''' + Trim(ADJ_DT) + '''  /* 정산일자 */ ');
          Sql.Add('         AND   JOBTYPE1_CD  = ''3''                                 ');
          Sql.Add('         AND   JOBTYPE_CD  IN (''01'',''10'',''11'',''20'',''21'' ) ');
          Sql.Add('       ORDER BY 1                                                   ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          with Query1 do
          begin
               AssignFile( fp, SVG_FILENAME );
               rewrite(fp);
               First;
               While Not Eof do
               begin
                    Temp_String := '';
                    Temp_value := 0;
                    if Trim(Query1.FieldByName('SSN').AsString) <> '' then
                         Temp_String := Temp_String  + f_SpaceFillString(6,Copy(Query1.FieldByName('SSN').AsString,1,6)) + '-' + f_SpaceFillString(7,Copy(Query1.FieldByName('SSN').AsString,7,7))
                    else
                         Temp_String := Temp_String  +  f_SpaceFillString(13,'');           ///*   주민등록번호               x(07) */
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL01 */
                    Temp_String := Temp_String  + '28';                                     ///*    */
                    Temp_String := Temp_String  + f_SpaceFillString(40,'서울대학교병원');   ///*    */
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL02 */
                    Temp_String := Temp_String  + '29';                                     ///*    */
                    Temp_String := Temp_String  + f_SpaceFillString(15,'208-82-01633');     ///*    */
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL03 */
                    Temp_value := Query1.FieldByName('NOW_PY_SUM').AsFloat + Query1.FieldByName('PRE_PY_SUM').AsFloat +
                                  Query1.FieldByName('PRE_P_SUM2').AsFloat;                ///* 현근무지급여총액 1,3,5  */
                    Temp_String := Temp_String  + f_SpaceFillString(15,FloatToStr(Temp_value));
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL04 */
                    Temp_value := Query1.FieldByName('NOW_B_SUM').AsFloat + Query1.FieldByName('PRE_B_SUM').AsFloat +
                                  Query1.FieldByName('PRE_B_SUM2').AsFloat;                 ///* 현근무지상여총액 2,4,6  */
                    Temp_String := Temp_String  + f_SpaceFillString(15,FloatToStr(Temp_value));
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL05 */
                    Temp_value := Query1.FieldByName('INCM_DCSN').AsFloat;                  ///* 소득결정세액             46  */
                    Temp_String := Temp_String  + f_SpaceFillString(15,FloatToStr(Temp_value));
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL06 */
                    Temp_value := Query1.FieldByName('DC_R_TAX').AsFloat;                   ///* 결정주민세               48  */
                    Temp_String := Temp_String  + f_SpaceFillString(15,FloatToStr(Temp_value));
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL06 */
                    Temp_value := Query1.FieldByName('OTHER_TAX').AsFloat;                   ///* 기타비과세                9  */
                    Temp_String := Temp_String  + f_SpaceFillString(15,FloatToStr(Temp_value));
                    Temp_String := Temp_String  + '*';                                      ///*   A20-FIL08 */
                    Temp_String := Temp_String  + '28';                                     ///*    */
                    Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('NM').AsString); ///* 성명    */
                    Temp_String := Temp_String  + '29';                                    ///*    */
                    
                    writeln(fp, Temp_String );
                    
                    s_ReturnMsg := '';
                    s_ReturnMsg :=  '★ ' + Query1.FieldByName('NM').AsString + '건 생성되었습니다. ★';
                    m_ListBox.Items.Add(s_ReturnMsg);
                    m_ListBox.Refresh;
                    SEQ := SEQ + 1;
                    Next;
               end;
               CloseFile(fp);
          end;
     end;
     Query1.Close;
     Query1.Free;
end;

end.

