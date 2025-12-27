{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 근로소득정산                                        |
|    3. PROGRAM    명  : 연금산정용 연간보수총액 자료 파일 생성 처리         |
|    4. PROGRAM    ID  : gby_p_04.pc                                         |
|    5. 작   성    일  : 1999.10.28              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
*****************************************************************************/}
unit gby_p_04;

interface


uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;


var
     ADJ_YR         : String;      ///*  정산년도                  */
     SVG_FILENAME   : String;      ///*  생성될 파일명             */
     t_ADDRESS      : String;      ///* 주소                        */
     tem_YM         : String;      ///*  임시 년월   YYYYMM               */
     t4_SAUPNO      : String;      ///* 사업장기호                        */
     t4_PAGE        : String;      ///* 사업장　페이지                    */
     t4_DAMDANG     : String;      ///* 공단지부　출장소　담당자          */
     t4_MT          : String;      ///* 전산화Ｍ／Ｔ                      */
     i_NTMP1        : Double;      ///*  interger temp             */
     i_NTMP2        : Double;      ///*  interger temp             */
     i_PY_SUM       : Double;      ///* 지급총액용 변수            */
     i_BOSUAMT      : Double;      ///* 보수총액산정용 변수        */
     i_WK_CNT       : Double;      ///* 근무개월산정용 변수        */
     SEQ            : Double;      ///* 일련번호용 변수 */
     make_cnt       : Double;      ///* 자료건수        */
     error_cnt      : Double;      ///* 에러메시지 작성용 변수 */
     fp             : TextFile;    ///*  out file pointer          */
     returnmsg      : String;
     s_ReturnMsg    : String;
     m_ListBox      : TListBox;
     m_MemoBox      : TMemo;
     
     Function gby_calc04_proc( isvg_filename,
                               iadj_yr  : String ;
                               iListBox : TListBox ;
                               iMemo    : TMemo  ) : Double;
     Function make_yrtax_gold_samfile : Double;
     Procedure make_sam_gold_file;
     Function fn_get_pysum( mon : String ) : Double;
     Procedure fn_get_bosu;
     Procedure body_make;
     Procedure fn_insert_gbynbost;
     Procedure fn_del_exist_gbynbost;

implementation

uses mUtils,GBDMT;


Function gby_calc04_proc( isvg_filename,
                          iadj_yr  : String  ;
                          iListBox : TListBox ;
                          iMemo    : TMemo  ) : Double;
var
     i_temp : Integer;
begin
     i_temp := 0;

     error_cnt   := 0;
     SVG_FILENAME := isvg_filename;
     ADJ_YR  := iadj_yr;
     m_ListBox := iListBox;
     m_MemoBox := iMemo;
     SEQ := 0 ;


    t4_SAUPNO  := '11058523';      ///*  사업장기호               */
    t4_PAGE    := '000';           ///*  사업장　페이지           */
    t4_DAMDANG := '1111';          ///*  공단지부　출장소　담당자 */
    t4_MT      := '03';            ///*  전산화Ｍ／Ｔ             */



{    /* output file create                   */
    if  ( (fp = fopen( SVG_FILENAME.arr, "w" )) ==  NULL )
    begin
         printf("\n 0001. output sam file creation error" );
         sprintf(returnmsg, "output sam file creation error!!!" );
         strcat (returnmsg, "화일명을 확인하십시요." );

         *oerrmsg = returnmsg;

         return ( -1L ) ; /* Error Message를 보여주기 위한 리턴값*/

    end;}

    make_cnt := make_yrtax_gold_samfile;


    s_ReturnMsg := '★연금공단 제출용  파일 자료가 ' + FloatToStr(SEQ) + ' 건 생성되었습니다.';
    m_ListBox.Items.Add(s_ReturnMsg);
    m_ListBox.Refresh;

    returnmsg := '자료생성 실패 → ' + FloatToStr(error_cnt) + ' 건';
    m_ListBox.Items.Add(returnmsg);

    Result :=  make_cnt;

end;


{/*----------------------------------------------------------------------------*
 *    연금산정용 연간보수총액 파일 생성                                       *
 *----------------------------------------------------------------------------*/}
Function make_yrtax_gold_samfile : Double;
begin

    make_sam_gold_file;     ///*  FILE을 생성한다.                  */

    Result :=  SEQ;
end;


{/*-------------------------------------------------------------------------
    자료를 생성한다.
---------------------------------------------------------------------------*/}
Procedure make_sam_gold_file;
begin

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;

     Try
          with Query1 do
          begin
               Sql.Clear;
               Sql.Add('   SELECT    A.ID              tad_ID            ,     /* 개인번호                     */ ');
               Sql.Add('             A.ADJMT_DT        tad_ADJMT_DT      ,     /* 정산일자                     */ ');
               Sql.Add('             A.JOBTYPE_CD      tad_JOBTYPE_CD    ,     /* 직종코드                     */ ');
               Sql.Add('             A.NM              tad_NM            ,     /* 성명                         */ ');
               Sql.Add('             A.SSN             tad_SSN           ,     /* 주민등록번호                 */ ');
               Sql.Add('             A.JOBTYPE1_CD     tad_JOBTYPE1_CD   ,     /* 직종구분                     */ ');
               Sql.Add('             A.POSRK_CD        tad_POSRK_CD      ,     /* 직급코드                     */ ');
               Sql.Add('             A.IN_HOSPI_DT     tad_IN_HOSPI_DT   ,     /* 입사일자                     */ ');

               Sql.Add('             A.NOW_P_SUM      tad_NOW_P_SUM    ,     /* 현근무지급여총액          1  */ ');
               Sql.Add('             A.NOW_B_SUM       tad_NOW_B_SUM     ,     /* 현근무지상여총액          2  */ ');
               Sql.Add('             A.PRE_P_SUM1      tad_PRE_P_SUM1    ,     /* 전근무지급여총액          3  */ ');
               Sql.Add('             A.PRE_B_SUM1       tad_PRE_B_SUM1     ,     /* 전근무지상여총액          4  */ ');
               Sql.Add('             A.PRE_P_SUM2     tad_PRE_P_SUM2   ,     /* 전근무지급여총액          5  */ ');
               Sql.Add('             A.PRE_B_SUM2      tad_PRE_B_SUM2    ,     /* 전근무지상여총액          6  */ ');
               Sql.Add('             A.OTHER_TAX        tad_OTHER_TAX      ,     /* 기타비과세                9  */ ');
               Sql.Add('             A.WKINCM          tad_WKINCM        ,     /* 근로소득                 10  */ ');
               Sql.Add('             A.INSMONY_D       tad_INSMONY_D     ,     /* 보험료공제액             11  */ ');
               Sql.Add('             A.MEDMONY_D       tad_MEDMONY_D     ,     /* 의료비공제액             12  */ ');
               Sql.Add('             A.EDUMONY_D       tad_EDUMONY_D     ,     /* 교육비공제액             13  */ ');
               Sql.Add('             A.HOUSE_FUND      tad_HOUSE_FUND    ,     /* 주택자금                 14  */ ');
               Sql.Add('             A.WKINCM_D        tad_WKINCM_D      ,     /* 근로소득공제             15  */ ');
               Sql.Add('             A.OUTGO_D         tad_OUTGO_D       ,     /* 기부금                   16  */ ');
               Sql.Add('             A.SPARE2_D        tad_SPARE2_D      ,     /* 경비예비2                17  */ ');
               Sql.Add('             A.WKINCM_MN       tad_WKINCM_MN     ,     /* 근로소득금액             18  */ ');
               Sql.Add('             A.SUM_ST_D        tad_SUM_ST_D      ,     /* 계표준공제               19  */ ');
               Sql.Add('             A.SPACE           tad_SPACE         ,     /* 공란　                   20  */ ');
               Sql.Add('             A.BASE_D          tad_BASE_D        ,     /* 기초공제                 21  */ ');
               Sql.Add('             A.SPSE_D          tad_SPSE_D        ,     /* 배우자공제               22  */ ');
               Sql.Add('             A.FAMILY_D        tad_FAMILY_D      ,     /* 부양가족공제             23  */ ');
               Sql.Add('             A.HDC_D           tad_HDC_D         ,     /* 장애자공제               24  */ ');
               Sql.Add('             A.SPACE2          tad_SPACE2        ,     /* 공란2                    25  */ ');
               Sql.Add('             A.SPACE3          tad_SPACE3        ,     /* 공란3                    26  */ ');
               Sql.Add('             A.ROLD_D          tad_ROLD_D        ,     /* 경로우대공제             27  */ ');
               Sql.Add('             A.WOMAN_D         tad_WOMAN_D       ,     /* 부녀자공제               28  */ ');
               Sql.Add('             A.BRNGUP_D        tad_BRNGUP_D      ,     /* 자녀양육공제             29  */ ');
               Sql.Add('             A.RARE_D          tad_RARE_D        ,     /* 소수공제                 30  */ ');
               Sql.Add('             A.PEN_SVG_D       tad_PEN_SVG_D     ,     /* 연금저축소득공제         31  */ ');
               Sql.Add('             A.GAP_IC_MN       tad_GAP_IC_MN     ,     /* 차감소득금액             32  */ ');
               Sql.Add('             A.TAXST_MN        tad_TAXST_MN      ,     /* 과세표준금액             33  */ ');
               Sql.Add('             A.COMPUT_TAX      tad_COMPUT_TAX    ,     /* 산출세액                 34  */ ');
               Sql.Add('             A.FR_PY_TAX       tad_FR_PY_TAX     ,     /* 외국납부세액             35  */ ');
               Sql.Add('             A.WK_TAX_D        tad_WK_TAX_D      ,     /* 근로소득세액공제         36  */ ');
               Sql.Add('             A.SVG_TAX_DM      tad_SVG_TAX_DM    ,     /* 저축세액공제기금         37  */ ');
               Sql.Add('             A.HOUSE_LOAN      tad_HOUSE_LOAN    ,     /* 주택차입금미분양         38  */ ');
               Sql.Add('             A.FR_WK_D         tad_FR_WK_D       ,     /* 국외근로소득공제         39  */ ');
               Sql.Add('             A.STOSVG_D        tad_STOSVG_D      ,     /* 주식저축공제             40  */ ');
               Sql.Add('             A.TAX_DCNT        tad_TAX_DCNT      ,     /* 세액감면                 41  */ ');
               Sql.Add('             A.TAX_S1          tad_TAX_S1        ,     /* 세액공제예비１           42  */ ');
               Sql.Add('             A.TAX_S2          tad_TAX_S2        ,     /* 세액공제예비２           43  */ ');
               Sql.Add('             A.OTH_TAX_D       tad_OTH_TAX_D     ,     /* 기타세액공제             44  */ ');
               Sql.Add('             A.TAX_D_SUM       tad_TAX_D_SUM     ,     /* 세액공제및감면계         45  */ ');
               Sql.Add('             A.INCM_DCSN       tad_INCM_DCSN     ,     /* 소득결정세액             46  */ ');
               Sql.Add('             A.DC_SPC_TAX      tad_DC_SPC_TAX    ,     /* 결정농어촌특별세         47  */ ');
               Sql.Add('             A.DC_R_TAX        tad_DC_R_TAX      ,     /* 결정주민세               48  */ ');
               Sql.Add('             A.NOW_JITAX       tad_NOW_JITAX     ,     /* 현근무지징수소득세       49  */ ');
               Sql.Add('             A.NOW_JSTAX       tad_NOW_JSTAX     ,     /* 현근무지징수농어촌특별세 50  */ ');
               Sql.Add('             A.NOW_JRTAX       tad_NOW_JRTAX     ,     /* 현근무지징수주민세       51  */ ');
               Sql.Add('             A.PRE_JITAX       tad_PRE_JITAX     ,     /* 전근무지징수소득세       52  */ ');
               Sql.Add('             A.PRE_JSTAX       tad_PRE_JSTAX     ,     /* 전근무지징수농어촌특별세 53  */ ');
               Sql.Add('             A.PRE_JRTAX       tad_PRE_JRTAX     ,     /* 전근무지징수주민세       54  */ ');
               Sql.Add('             A.GAP_JITAX       tad_GAP_JITAX     ,     /* 차감징수소득세           55  */ ');
               Sql.Add('             A.GAP_JSTAX       tad_GAP_JSTAX     ,     /* 차감징수농어촌특별세     56  */ ');
               Sql.Add('             A.GAP_JRTAX       tad_GAP_JRTAX     ,     /* 차감징수주민세           57  */ ');
               Sql.Add('             B.RET_DT                                               ');
               Sql.Add('      FROM   GBYRADJMT A, GBSALBCT B                                 ');
               Sql.Add('   WHERE   A.ADJMT_DT    <= ' + '''' + Trim(ADJ_YR) + '1231''  /*p 정산일자가 년말임.*/    ');
               //Sql.Add('   WHERE   A.ADJMT_DT     = ' + '''' + Trim(ADJ_YR) + '1231''  /*p 정산일자가 년말임.*/    ');
               //Sql.Add('   WHERE   A.ADJMT_DT     = ' + '''' + Trim(ADJ_YR) + '1005''  /* 정산일자가 년말임. */        ');
               Sql.Add('     AND   A.IN_HOSPI_DT <= ' + '''' + Trim(ADJ_YR) + '1001''  /* 입사일자가 정산녀도 10월 01일보다 이전인 경우만 */  ');
               Sql.Add('     AND   A.JOBTYPE1_CD != ''4''              /* 단시간 근무자는 제외 */                 ');
               Sql.Add('     AND   A.JOBTYPE_CD NOT IN (''25'',''26'',''27'',''28'' ) /* 군위탁 전공의는 제외 */  ');
               Sql.Add('     AND   B.ID = A.ID      ');
               Sql.Add('   ORDER BY 1, 2            ');
               m_MemoBox.Text := '';
               m_MemoBox.Text := Sql.Text;
               Open;
          end;
     Except
           on E: Exception  do begin
                    error_cnt := error_cnt + 1;
                    s_ReturnMsg := 'Cursor Open Error !.  의료정보실로 문의';
                    m_ListBox.Items.Add(s_ReturnMsg);
                    Exit;
           end;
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
                    if ( FieldByName('tad_JOBTYPE1_CD').AsString = '3' ) then
                    begin
                         s_ReturnMsg := '<개인번호 = ' + FieldByName('tad_ID').AsString + '> 파트( ' + FieldByName('tad_JOBTYPE_CD').AsString + ' )가 교수직이다 ';

                         if ( FieldByName('tad_JOBTYPE_CD').AsString <> '13' ) and
                            ( FieldByName('tad_JOBTYPE_CD').AsString <> '23' ) and
                            ( FieldByName('tad_JOBTYPE_CD').AsString <> '80' ) then
                         begin
                              s_ReturnMsg := '세분직종이(' + FieldByName('tad_JOBTYPE_CD').AsString + ')인 교수직이다. SKIP된다. ';
                              m_ListBox.Items.Add(s_ReturnMsg);
                              m_ListBox.Refresh;
                              Next;
                         end;
                    end;
                    fn_get_bosu;
                    body_make ;
                    Next;
               end;
               CloseFile(fp);
          end;
     end;
end;


{/*******************************
  특정월 급여총액 읽어오는 함수
*******************************/}
Function fn_get_pysum( mon : String ) : Double;
begin
     i_NTMP1 := 0;
     tem_YM := mon;

     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;

     with Query2 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  SELECT SUM(PY_T_SUM) i_NTMP1 FROM GBMOSALT ');
               Sql.Add('  WHERE PY_DT LIKE  ' + '''' + Trim(tem_YM) + '%''' );
               Sql.Add('    AND ID = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + ''' ');
               Open;
          Except
                on E: Exception  do begin
                         s_ReturnMsg := '<개인번호 ='  + FieldByName('tad_ID').AsString + ' , 월 = ' +  tem_YM + ' 월별급여 읽기 ERROR ';
                         m_ListBox.Items.Add(s_ReturnMsg);
                         m_ListBox.Refresh;
                end;
          end;
          if RecordCount > 0 then
               i_NTMP1 := FieldByName('i_NTMP1').AsFloat;
     end;
     Query2.Close;
     Query2.Free;
    Result :=  i_NTMP1 ;
end;

{/*---------------------------------------------------------------------------*
    보수액,근무개월수 등을 가져오는 함수
 *---------------------------------------------------------------------------*/}
Procedure fn_get_bosu;
var
     c_InYY, c_InYM, c_InMM, c_InDD : String; ///* 입사년월일을 받기위한 변수 */
begin
     i_PY_SUM  := 0 ;
     i_BOSUAMT := 0 ;
     i_WK_CNT  := 0 ;

     c_InYY := Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,1, 4 );
     c_InYM := Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,1, 6 );
     c_InMM := Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 );
     c_InDD := Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,7, 2 );

     if ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,1,4) <> ADJ_YR )  then  ///* 당해년입사자 */
     begin
          i_BOSUAMT := Query1.FieldByName('tad_NOW_PY_SUM').AsFloat + Query1.FieldByName('tad_NOW_B_SUM').AsFloat  ;

          if ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 ) = '01')  or
             ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 ) = '03')  or
             ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 ) = '05')  or
             ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 ) = '07')  or
             ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 ) = '08')  or
             ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 ) = '10')  or
             ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,5, 2 ) = '12')  then
          begin
               if ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,7, 2 ) > '12' ) then ///* 입사일자가 12일보다 크면 */
               begin
                    i_PY_SUM := fn_get_pysum( c_InYM );

                    i_BOSUAMT := i_BOSUAMT - i_PY_SUM ;
                    i_WK_CNT := 12 - StrToint( c_InMM );
               end
               else
                  i_WK_CNT := 13 - StrtoInt( c_InMM );

               //printf("\n 큰달 ID = %s,IN_HOSPI_DT = %s, i_BOSUAMT = %d, i_WK_CNT = %d",
               //     tad_ID.arr, tad_IN_HOSPI_DT.arr, i_BOSUAMT,   i_WK_CNT );
          end
          else
          begin
               if ( Copy(Query1.FieldByName('tad_IN_HOSPI_DT').AsString,7, 2 ) > '11' ) then ///* 입사일자가 12일보다 크면 */
               begin
                    i_PY_SUM := fn_get_pysum( c_InYM );

                    i_BOSUAMT := i_BOSUAMT - i_PY_SUM ;
                    i_WK_CNT  := 12 - StrToInt( c_InMM );
               end
               else
                    i_WK_CNT := 13 - StrToInt( c_InMM );
               //printf("\n 작달 ID = %s,IN_HOSPI_DT = %s, i_BOSUAMT = %d, i_WK_CNT = %d",
               //     tad_ID.arr, tad_IN_HOSPI_DT.arr, i_BOSUAMT,   i_WK_CNT );
          end;
      end
      else ///* 당해년 입사자가 아니면 */
      begin
          i_BOSUAMT := Query1.FieldByName('tad_WKINCM').AsFloat  ;
          i_WK_CNT  := 12;

          //printf("\n 안달 ID = %s,IN_HOSPI_DT = %s, i_BOSUAMT = %d, i_WK_CNT = %d",
          //   tad_ID.arr, tad_IN_HOSPI_DT.arr, i_BOSUAMT,   i_WK_CNT );
      end;

      fn_del_exist_gbynbost;  ///** 기존에 있던 연말정산 보수총액신고테이블을 삭제함.**/
      fn_insert_gbynbost;     ///** 연말정산 보수총액신고 테이블에 insert함.         **/
end;

{/*---------------------------------------------------------------------------*
       파일 생성
 *---------------------------------------------------------------------------*/}
Procedure body_make;
var
     Temp_String : String;
begin
     SEQ := SEQ + 1;
     Temp_String := '';

     Temp_String := Temp_String  + f_SpaceFillString(8,t4_SAUPNO);                      ///*   사업장기호                 x(08) */
     Temp_String := Temp_String  + f_SpaceFillString(8,FloatToStr(SEQ));                ///*   seq                        9(05) */
     Temp_String := Temp_String  + Query1.FieldByName('tad_SSN').AsString;              ///*   사업장　페이지             9(03) */
     Temp_String := Temp_String  + '0';                                                 ///*   주민등록번호               x(13) */
     Temp_String := Temp_String  + f_SpaceFillString(2,FloatToStr(i_WK_CNT));           ///*   그냥 '0'                   9(01) */
     Temp_String := Temp_String  + f_SpaceFillString(9,FloatToStr(i_BOSUAMT));          ///*   근무누적월수               9(02) */
     Temp_String := Temp_String  + f_SpaceFillString(9,FloatToStr(i_BOSUAMT));          ///*   보수총액                   9(09) */
     Temp_String := Temp_String  + f_SpaceFillString(4,t4_DAMDANG);                     ///*   공단지부　출장소　담당자   9(04) */
     Temp_String := Temp_String  + f_SpaceFillString(2,t4_MT);                          ///*   전산화Ｍ／Ｔ               9(02) */
     Temp_String := Temp_String  + '   ';                                               ///*   FILLER                     x(03) */
     Temp_String := Temp_String  + Query1.FieldByName('tad_ID').AsString;               ///*   PERNO                      x(05) */
     Temp_String := Temp_String  + Query1.FieldByName('tad_IN_HOSPI_DT').AsString;      ///*   ENTYMD                     x(08) */
     writeln(fp, Temp_String );
end;

{/************************************
  기존에 입력되어 있는 자료 삭제
 ***********************************/}
Procedure fn_del_exist_gbynbost;
begin
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;

     with Query2 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  DELETE FROM GBYNBOST ');
               Sql.Add('  WHERE ID = ' + '''' + Trim(Query1.FieldByName('tad_ID').AsString) + ''' ');
               ExecSql;
          Except
                on E: Exception  do begin
                         s_ReturnMsg := '<개인번호 ='  + Query1.FieldByName('tad_ID').AsString + ' 보수총액신고 테이블 delete 실패. ';
                         m_ListBox.Items.Add(s_ReturnMsg);
                         m_ListBox.Refresh;
                         error_cnt := error_cnt + 1;
                end;
          end;
     end;
     Query2.Close;
     Query2.Free;
end;


{/*----------------------------------------------------------------------------*
 *  연말정산 보수총액신고 테이블에 해당 직원의 자료를 insert                  *
 *----------------------------------------------------------------------------*/}
Procedure fn_insert_gbynbost;
begin
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;

     with Query2 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  INSERT INTO GBYNBOST ( ');
               Sql.Add('  ID, WORK_MM, BOSUAMT )');
               Sql.Add('  VALUES ( ');
               Sql.Add('  ' + '''' + Query1.FieldByName('tad_ID').AsString + ''' , ');
               Sql.Add('  ' + FloatToStr(i_WK_CNT) + ' , ');
               Sql.Add('  ' + FloatToStr(i_BOSUAMT) + ' ) ');
               ExecSql;
               s_ReturnMsg := '<개인번호 ='  + Query1.FieldByName('tad_ID').AsString + ' 보수총액신고 테이블 insert 성공. 근무개월 = ' + FloatToStr(i_WK_CNT) + ', 보수총액 = ' + FloatToStr(i_BOSUAMT);
               m_ListBox.Items.Add(s_ReturnMsg);
          Except
                on E: Exception  do begin
                         s_ReturnMsg := '<개인번호 ='  + Query1.FieldByName('tad_ID').AsString + ' 보수총액신고 테이블 insert 실패. ';
                         m_ListBox.Items.Add(s_ReturnMsg);
                         m_ListBox.Refresh;
                         error_cnt := error_cnt + 1;
                end;
          end;
     end;
     Query2.Close;
     Query2.Free;
end;

end.
