{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 근로소득정산                                        |
|    3. PROGRAM    명  : 단체퇴직보험 전송용 자료 파일 생성 처리             |
|    4. PROGRAM    ID  : gby_p_06.pc                                         |
|    5. 작   성    일  : 1999.11.08              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
|                                                                            |
****************************************************************
***  퇴직단퇴보험 ）                                         ***
***  PCDATA         생성　 PROGRAM                           ***
****************************************************************
*****************************************************************************/}
unit gbr_p_06;

interface


uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;


var
     ADJ_DT         : String;    //*  정산일자                  */
     SVG_FILENAME   : String;    //*  생성될 파일명                    */
     tem_ZIPCODE    : String;    //*  우편번호                        */
     make_cnt       : Double;    //* 자료건수        */
     fp             : TextFile;
     g_error        : Integer;
     m_Memo         : TMemo;
     m_ListBox      : TListBox;
     s_ReturnMsg    : String;
     i_NTMP1        : Double;    //*  interger temp             */
     i_NTMP2        : Double;    //*  interger temp             */
     SEQ            : Double;    //* 일련번호용 변수 */
     error_cnt      : Double;    //* 에러메시지 작성용 변수 */

     Function  gby_calc06_proc( isvg_filename ,
                                iadj_dt       : String ;
                                iListBox : TListBox) : Double;
     Function make_ret_dantoi : Double;

implementation

uses mUtils,GBDMT;


Function  gby_calc06_proc( isvg_filename ,
                           iadj_dt       : String ;
                           iListBox : TListBox) : Double;
begin
     SVG_FILENAME := isvg_filename;
     ADJ_DT  := iadj_dt;
     m_ListBox :=  iListBox;

     AssignFile( fp, SVG_FILENAME );
     rewrite(fp);

     make_cnt := make_ret_dantoi;

     CloseFile(fp);        ///* output file close  */


     s_ReturnMsg := '★단체퇴직보험 전송용  파일 자료가 ' + FloatToStr(SEQ) + ' 건 생성되었습니다';
     m_ListBox.Items.Add(s_ReturnMsg);

     s_ReturnMsg := '자료생성 실패 → ' + floatToStr(error_cnt) + ' 건';
     m_ListBox.Items.Add(s_ReturnMsg);


     Result :=  make_cnt ;

end;


{/*-------------------------------------------------------------------------
    자료를 생성한다.
---------------------------------------------------------------------------*/}
Function make_ret_dantoi : Double;
var
     Temp_String : String;
begin
     SEQ := 0 ;

     ///* 퇴직내역 TABLE을 읽는다 */
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  /*+ rule */   ');
          Sql.Add('        A.ID              trt_ID         , /*P 개인번호                     */ ');
          Sql.Add('        B.RINSU_NO        tsa_RINSU_NO   , /*  단체퇴직보험 가입 번호       */ ');
          Sql.Add('        A.NM              trt_NM         , /*  성명                         */ ');
          Sql.Add('        A.SSN             trt_SSN        , /*  주민등록번호                 */ ');
          Sql.Add('        A.IN_HOSPI_DT     trt_IN_HOSPI_DT, /*  입사일자                     */ ');
          Sql.Add('        A.RET_DT          trt_RET_DT     , /*  퇴직일자                     */ ');
          Sql.Add('        A.AVR_SALARY      trt_AVR_SALARY , /*  평균임금                     */ ');
          Sql.Add('        A.RET_MONY        trt_RET_MONY   , /*  퇴직금         PY07-ETIPAY + */ ');
          Sql.Add('        A.RET_ALW         trt_RET_ALW    , /*  퇴직수당       PY07-TJSUDN + */ ');
          Sql.Add('        A.HRET_ALW        trt_HRET_ALW     /*  명예퇴직수당   PY07-FAVPAY   */ ');
          Sql.Add('  FROM  GBRETIRT A, GBSALBCT B    ');
          Sql.Add('  WHERE  A.ADJMT_DT LIKE ' + '''' + Trim(ADJ_DT) + '''  ');
          Sql.Add('    AND  A.ID = B.ID              ');
          Sql.Add('  ORDER BY A.ID                   ');
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          While Not Query1.Eof do
          begin
               SEQ := SEQ + 1;

               {fprintf( fp, "%4s%1s%2s%10s%2s%1s%13s%1s%6s%1s%6s%1s%09d%1s%011d\n",
                     tsa_RINSU_NO.arr         ,  /*   단체퇴직보험 가입번호      x(04) */
                     "*"                      ,  /*   A20-FIL01                  x(01) */
                     "28"                     ,  /*                              x(02) */
                     trt_NM.arr               ,  /*   성명                       x(10) */
                     "29"                     ,  /*                              x(02) */
                     "*"                      ,  /*   A20-FIL02                  x(01) */
                     trt_SSN.arr              ,  /*   주민등록번호               x(13) */
                     "*"                      ,  /*   A20-FIL03                  x(01) */
                     trt_IN_HOSPI_DT.arr+2    ,  /*   입사일            Y2K      x(06) */
                     "*"                      ,  /*   A20-FIL04                  x(01) */
                     trt_RET_DT.arr+2         ,  /*   퇴직일            Y2K      x(06) */
                     "*"                      ,  /*   A20-FIL05                  x(01) */
                     trt_RET_MONY             ,  /*   평균임금                   9(09) */
                     "*"                      ,  /*   A20-FIL06                  x(01) */
                     trt_RET_MONY +
                     trt_RET_ALW  +
                     trt_HRET_ALW                /*   청구액　　　               9(11) */
               ) ; }
               Temp_String := '';
               Temp_String := Temp_String  + f_SpaceFillString(04,Query1.FieldByName('tsa_RINSU_NO').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(01,'*');
               Temp_String := Temp_String  + f_SpaceFillString(02,'28');
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_NM').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(02,'29');
               Temp_String := Temp_String  + f_SpaceFillString(01,'*');
               Temp_String := Temp_String  + f_SpaceFillString(13,Query1.FieldByName('trt_SSN').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(01,'*');
               Temp_String := Temp_String  + f_SpaceFillString(06,Query1.FieldByName('trt_IN_HOSPI_DT').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(01,'*');
               Temp_String := Temp_String  + f_SpaceFillString(06,Query1.FieldByName('trt_RET_DT').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(01,'*');
               Temp_String := Temp_String  + f_SpaceFillString(09,FloatToStr(Query1.FieldByName('trt_RET_MONY').AsFloat));
               Temp_String := Temp_String  + f_SpaceFillString(01,'*');
               Temp_String := Temp_String  + f_SpaceFillString(11,FloatToStr(Query1.FieldByName('trt_RET_MONY').AsFloat + Query1.FieldByName('trt_RET_ALW').AsFloat + Query1.FieldByName('trt_HRET_ALW').AsFloat));
               writeln(fp, Temp_String );

               Query1.Next;
          end;  ///* end while */
     end;
     Query1.Close;
     Query1.Free;
     Result  :=  SEQ ;
end;


end.
 