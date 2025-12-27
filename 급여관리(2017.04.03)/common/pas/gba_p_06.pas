{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 은행입금파일 생성                                   |
|    3. PROGRAM    명  : 월급여 은행입금파일 생성 처리                       |
|    4. PROGRAM    ID  : gba_p_06.pc                                         |
|    5. 작   성    일  : 1999.06.24              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gba_p_01.def                             |
*****************************************************************************/}
unit gba_p_06;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Db, ComObj ,  ADODB,
  DBClient, DBCtrls, Mask, Clipbrd, Variants, SERPCOMM;

var
      PAY_DT        : String;    //*  급여지급일                */
      PAY_CD        : String;    //*  급여지급코드              */
      HOSPI_CLS     : String;    //*  급여지급병원코드          */
      JOBTYPE1_CD   : String;    //*  대분류 직종코드           */
      REALPAY_DT    : String;    //*  실 입금일자               */
      SEND_DT       : String;    //*  전송일자                  */
      SVG_FILENAME  : String;    //*  생성될 파일명             */

      h1_HEADER     : String;    //*    */
      h1_SENDER     : String;    //*    */
      h1_SAUPFG     : String;    //*    */
      h1_INFMFG     : String;    //*    */
      h1_FAXDNG     : String;    //*    */
      h1_RECEVR     : String;    //*    */
      h1_RECVCD     : String;    //*    */
      h1_ENDMARK    : String;    //*    */
      h2_CONFCD     : String;    //*    */
      h2_BANKCD     : String;    //*    */
      h2_SAUPCD     : String;    //*    */
      h2_FLAGCD     : String;    //*    */
      h2_REQTFG     : String;    //*    */
      h2_ACCTID     : String;    //*    */
      h2_USERID     : String;    //*    */
      h2_MSGCLS     : String;    //*    */
      h2_ICHEMO     : String;    //*    */


      i_NTMP1       : Double;    //*  interger temp             */
      i_NTMP2       : Double;    //*  interger temp             */

      make_cnt      : Double;    //* 자료건수        */
      tot_pay       : Double;    //* 총지급액        */

      i_onlydang    : Double;    ///* 당직금 은행입금 생성 수 */

      fp            : TextFile;  ///*  out file pointer          */
      Temp_String   : String;

      Function  gba_calc2530_proc(  isvg_filename,
                                    ipay_dt     ,
                                    ipay_cd     ,
                                    ihospi_cls  ,
                                    ijobtype1_cd,
                                    irealpay_dt ,
                                    isend_dt  : String  ) : Double;
      procedure fn_make_tail_file;
      Procedure make_bnk_samfile;
      Procedure fn_make_header_file;
      Procedure fn_make_samfile;



      
implementation


uses GBDMT, mutils;

{/*----------------------------------------------------------------------------*
     MAIN  MODULE
 *----------------------------------------------------------------------------*/}
Function  gba_calc2530_proc(  isvg_filename,
                              ipay_dt     ,
                              ipay_cd     ,
                              ihospi_cls  ,
                              ijobtype1_cd,
                              irealpay_dt ,
                              isend_dt  : String  ) : Double;
var
     returnmsg : String;
begin
     returnmsg := '';
     SVG_FILENAME := isvg_filename;
     PAY_DT       := ipay_dt;
     PAY_CD       := ipay_cd;
     HOSPI_CLS    := ihospi_cls;
     JOBTYPE1_CD  := ijobtype1_cd;
     REALPAY_DT   := irealpay_dt;
     SEND_DT      := isend_dt;

     h1_HEADER  :=   '<<HEADER>>';    //*  header         */
     h1_SENDER  :=   'D588154';       //*       */
     h1_SAUPFG  :=   'JH';            //*       */
     h1_INFMFG  :=   '200';           //*       */
     h1_FAXDNG  :=   'NN';            //*       */
     h1_RECEVR  :=   '001';           //*       */
     h1_RECVCD  :=   'CHBBANK';       //* 은행명(영문)    */
     h1_ENDMARK :=   '*';             //* 마감자          */
     h2_CONFCD  :=   'S';             //*       */
     h2_BANKCD  :=   '99';            //*       */
     h2_SAUPCD  :=   'D588154';       //*       */
     h2_FLAGCD  :=   '11114446';      //*       */
     h2_REQTFG  :=   '3';             //*       */
     h2_ACCTID  :=   'HJ';            //*       */
     h2_USERID  :=   'D588154';       //*       */
     h2_MSGCLS  :=   '200';           //*       */
     h2_ICHEMO  :=   '36701193881';   //*       */

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     Query1.LockType := ltBatchOptimistic;
     Query2 := TADOQuery.Create(Application);
     Query2.Connection := GBDMS.ADOConnection1;
     Query2.LockType := ltBatchOptimistic;
     Query3 := TADOQuery.Create(Application);
     Query3.Connection := GBDMS.ADOConnection1;
     Query3.LockType := ltBatchOptimistic;

{     ///* output file create                   */
     if  ( (fp = fopen( SVG_FILENAME.arr, "w" )) ==  NULL )
     begin
          printf("\n 0001. output sam file creation error" );
          sprintf(returnmsg, "output sam file creation error!!!" );
          strcat (returnmsg, "화일명을 확인하십시요." );

          *oerrmsg = returnmsg;

          return ( -1L ) ; /* Error Message를 보여주기 위한 리턴값*/

     end;
}


     AssignFile( fp, SVG_FILENAME );
     rewrite(fp);

     make_bnk_samfile;

     CloseFile( fp );         ///* output file close  */

     returnmsg := '은행입금 파일 자료가 ' + FloatToStr(make_cnt) + ' 건, 금액은 = ' + FloatToStr(tot_pay) + ', 당직입금 = ' + FloatToStr(i_onlydang) + '건 ';
     returnmsg := returnmsg + ' 으로 생성되었습니다.';

     Result :=   make_cnt ;
end;


{/*----------------------------------------------------------------------------*
 *    입금파일 생성                                                           *
 *----------------------------------------------------------------------------*/}
Procedure make_bnk_samfile;
begin
     tot_pay := 0;
     make_cnt := 0;
     i_onlydang := 0;

     fn_make_header_file;


     ///*-- 월별급여 TABLE을 읽는다. ----*/
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT  /*+ rule */   ');
          Sql.Add('          A.ID                tmo_ID             ,  /* 개인번호            */    ');
          Sql.Add('          A.JOBTYPE_CD        tmo_JOBTYPE_CD     ,  /* 직종코드            */    ');
          Sql.Add('          B.SSN               tmo_SSN            ,  /* 주민번호 - 월별의 주민번호가 아니라 기본의 주민번호로 */ ');
          Sql.Add('          A.NM                tmo_NM             ,  /* 성명                */    ');
          Sql.Add('          CASE B.PY_BNK_CD1 WHEN ''1'' THEN ''04''                               ');
          Sql.Add('                            WHEN ''3'' THEN ''21''                               ');
          Sql.Add('                            WHEN ''0'' THEN ''22'' ELSE ''00'' END  tmo_PY_BNK_CD1,  /* 은행코드            */ ');
          Sql.Add('          B.PY_BOOK_1         tmo_PY_BOOK_1       , /* 은행계좌번호 14자리만 */  ');
          Sql.Add('          A.NETINCOM          tmo_NETINCOM        , /*실수령액             */    ');
          Sql.Add('          A.ONWTCH_MN         tmo_ONWTCH_MN         /*당직비               */    ');
          Sql.Add('    FROM  GBMOSALT A, GBSALBCT B                                                 ');
          Sql.Add('   WHERE  A.PY_DT       = ' + '''' + Trim(PAY_DT) + '''        ');
          Sql.Add('     AND  A.PY_CD       = ' + '''' + Trim(PAY_CD) + '''         ');
          Sql.Add('     AND  A.HOSPI_CLS   = ' + '''' + Trim(HOSPI_CLS) + '''     ');
          Sql.Add('     AND  A.JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + '''   ');
          Sql.Add('     AND  A.ID = B.ID                                                            ');
          Sql.Add('     AND  B.PY_BNK_CD1 IS NOT NULL                                               ');
          Sql.Add('     AND  B.PY_BOOK_1  IS NOT NULL     /**- 은행코드와 은행계좌가 있는 사람들만 -**/ ');
          Sql.Add('   ORDER BY A.ID                                                                 ');
          Open
     end;
     if Query1.RecordCount > 0 then
     begin
          While Not Query1.Eof do
          begin
(*              if ( SQL_ERROR || SQL_WARNING )
              {
                  dce_dbgwrite (DCE_LOG_ERROR,"<%ㅇd>. 은행입금파일 생성 오류. \n", sqlca.sqlcode);
                  break;
              }
              else if (  SQL_NOT_FOUND )
              {
                  dce_dbgwrite (DCE_LOG_ERROR,"<1212>. 은행입금파일 생성이 끝났다. \n");
                  break;
              }
*)
               fn_make_samfile;   ///* 은행입금파일 저장. 저장값을 + 시킨다.*/

               tot_pay := tot_pay + ( Query1.FieldByName('tmo_NETINCOM').AsFloat + Query1.FieldByName('tmo_ONWTCH_MN').AsFloat );

               //dce_dbgwrite (DCE_LOG_ERROR,"\nmake_cnt= %ld, tmo_NETINCOM = %ld, tmo_ONWTCH_MN = %ld, tot_pay = %ld",
               //                 make_cnt,      tmo_NETINCOM,       tmo_ONWTCH_MN,       tot_pay );

               Query1.Next;
          end;  ///* end of while- 모든 해당 직원의 입금파일을 생성한다. */
(*
          ///**--  급여지급실적은 없으나 당직내역이 있는 직원들의 입금파일을 만든다.
          //       일반직과 전공의만 계산되도록 조치함. 1999.07.04
          if ( strncmp( JOBTYPE1_CD.arr, "1", 1 ) == 0 ||
               strncmp( JOBTYPE1_CD.arr, "2", 1 ) == 0  )
          begin
               dce_dbgwrite (DCE_LOG_ERROR,"\n 직종이 %s 이라서 당직비 입금내역 계산함.", JOBTYPE1_CD.arr ); --------------**/
               i_onlydang = fn_make_onlygbonwatt_file();
          end;
*)


          ///**--  은행입금파일의 TAIL을 만든다. --**/
          fn_make_tail_file;
     end;
end;

{/*----------------------------------------------------------------------------*
 *  Header 파일 생성                                                          *
 *----------------------------------------------------------------------------*/}
Procedure fn_make_header_file;
begin
     ///*--- HEADER1 부분 생성 ----*/
     Temp_String := '';

     Temp_String := Temp_String  + f_SpaceFillString(10,h1_HEADER);
     Temp_String := Temp_String  + f_SpaceFillString( 8,h1_SENDER);
     Temp_String := Temp_String  + f_SpaceFillString( 2,h1_SAUPFG);
     Temp_String := Temp_String  + f_SpaceFillString( 3,h1_INFMFG);
     Temp_String := Temp_String  + f_SpaceFillString( 2,h1_FAXDNG);
     Temp_String := Temp_String  + f_SpaceFillString( 3,h1_RECEVR);
     Temp_String := Temp_String  + f_SpaceFillString( 8,h1_RECVCD);
     Temp_String := Temp_String  + f_SpaceFillString(41,' ');
     Temp_String := Temp_String  + f_SpaceFillString( 1,h1_ENDMARK);
     writeln(fp, Temp_String );
{
   fprintf( fp, "%10s %-8s %2s %3s %2s %-3s %-8s %-41s %1s\n",
                h1_HEADER.arr             ,  /*    */
                h1_SENDER.arr             ,  /*    */
                h1_SAUPFG.arr             ,  /*    */
                h1_INFMFG.arr             ,  /*    */
                h1_FAXDNG.arr             ,  /*    */
                h1_RECEVR.arr             ,  /*    */
                h1_RECVCD.arr             ,  /*    */
                " "                       ,  /*    */
                h1_ENDMARK.arr              /*    */
            ) ;
}
     ///*--- HEADER2 부분 생성 ----*/
     Temp_String := '';

     Temp_String := Temp_String  + f_SpaceFillString( 1,h2_CONFCD);
     Temp_String := Temp_String  + f_SpaceFillString( 2,h2_BANKCD);
     Temp_String := Temp_String  + f_SpaceFillString( 7,h2_SAUPCD);
     Temp_String := Temp_String  + f_SpaceFillString( 8,h2_FLAGCD);
     Temp_String := Temp_String  + f_SpaceFillString( 6,SEND_DT);
     Temp_String := Temp_String  + f_SpaceFillString( 6,REALPAY_DT);
     Temp_String := Temp_String  + f_SpaceFillString( 1,h2_REQTFG);
     Temp_String := Temp_String  + f_SpaceFillString( 8,h2_ACCTID);
     Temp_String := Temp_String  + f_SpaceFillString( 8,h2_USERID);
     Temp_String := Temp_String  + f_SpaceFillString( 8,h2_MSGCLS);
     Temp_String := Temp_String  + f_SpaceFillString(11,h2_ICHEMO);
     Temp_String := Temp_String  + f_SpaceFillString(11,' ');
     Temp_String := Temp_String  + f_SpaceFillString( 1,h1_ENDMARK);
     writeln(fp, Temp_String );
{
   fprintf( fp, " %1s %2s %7s %8s %6s %6s %1s %-8s %-8s %-8s %-011s %-011s %1s\n",
                h2_CONFCD.arr             ,  /*    */
                h2_BANKCD.arr             ,  /*    */
                h2_SAUPCD.arr             ,  /*    */
                h2_FLAGCD.arr             ,  /*    */
                SEND_DT.arr+2             ,  /* 전송일자  - 2자리 년도부터. 4자리가 필요하면 +2를 제거 */
                REALPAY_DT.arr+2          ,  /* 실입금일자- 2자리 년도부터. 4자리가 필요하면 +2를 제거 */
                h2_REQTFG.arr             ,  /*    */
                h2_ACCTID.arr             ,  /*    */
                h2_USERID.arr             ,  /*    */
                h2_MSGCLS.arr             ,  /*    */
                h2_ICHEMO.arr             ,  /*    */
                " "                       ,  /*    */
                h1_ENDMARK.arr              /*    */
            ) ;
}            
end;


{/*----------------------------------------------------------------------------*
 *  은행입금파일 생성                                                         *
 *----------------------------------------------------------------------------*/}
Procedure fn_make_samfile;
begin
     make_cnt := make_cnt + 1;

     Temp_String := '';

     Temp_String := Temp_String  + 'D';
     Temp_String := Temp_String  + f_SpaceFillString(2,Query1.FieldByName('tmo_PY_BNK_CD1').AsString);
     Temp_String := Temp_String  + f_SpaceFillString(6,FloatToStr(make_cnt));
     Temp_String := Temp_String  + '1';
     Temp_String := Temp_String  + f_SpaceFillString(14,DeleteBar(Query1.FieldByName('tmo_PY_BOOK_1').AsString));
     Temp_String := Temp_String  + f_SpaceFillString(11,FloatToStr(Query1.FieldByName('tmo_NETINCOM').AsFloat +
                                                                   Query1.FieldByName('tmo_ONWTCH_MN').AsFloat));
     Temp_String := Temp_String  + f_SpaceFillString(13,Query1.FieldByName('tmo_SSN').AsString);
     Temp_String := Temp_String  + '0';
     Temp_String := Temp_String  + '00';
     Temp_String := Temp_String  + f_SpaceFillString(9,'');
     Temp_String := Temp_String  + f_SpaceFillString(2,Query1.FieldByName('tmo_JOBTYPE_CD').AsString);
     Temp_String := Temp_String  + f_SpaceFillString(5,Query1.FieldByName('tmo_ID').AsString);
     Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('tmo_NM').AsString);
     Temp_String := Temp_String  + h1_ENDMARK;
     writeln(fp, Temp_String );
{
   fprintf( fp, "%1s %2s %06d %1s %-14s %011d %13s %1s %2s%9s% 2s% 5s% -10s%1s\n",
                "D"                      ,  /*   CONFCD          x(1)      */
                tmo_PY_BNK_CD1.arr       ,  /*   급여지급은행코드x(2)      */
                make_cnt                 ,  /*   자료 순서 - seq 9(6)      */
                "1"                      ,  /*   1 : 입금        x(1)      */
                tmo_PY_BOOK_1.arr        ,  /*   은행계좌번호    x(14)     */
                tmo_NETINCOM+tmo_ONWTCH_MN, /*   실지급액 + 당직비         */
                tmo_SSN.arr              ,  /*   주민번호        x(13)     */
                "0"                      ,  /*                             */
                "00"                     ,  /*                             */
                " "                      ,  /*   SPACE           x(9)      */
                tmo_JOBTYPE_CD.arr       ,  /*   직종코드        x(2)      */
                tmo_ID.arr               ,  /*   개인번호        x(5)      */
                tmo_NM.arr               ,  /*   성명            x(10)     */
                h1_ENDMARK.arr             /*   마감자          x(1)      */
   ) ;
}
end;


{/*----------------------------------------------------------------------------*
 *  급여지급실적은 없으나 당직내역이 있는 직원들의 파일 생성                  *
 *  일반직과 전공의만 계산되도록 조치함. 1999.07.04                           *
 *----------------------------------------------------------------------------*/}
Function fn_make_onlygbonwatt_file : Double;
var
     i_NTMP1 : Integer;
begin
     i_NTMP1 := 0 ;
     with Query2 do
     begin
          Sql.Clear;
          Sql.Add('   SELECT /*+ rule */       ');
          Sql.Add('          A.ID              tmo_ID    ,     ');
          Sql.Add('          B.JOBTYPE_CD      tmo_JOBTYPE_CD    ,  ');
          Sql.Add('          B.SSN             tmo_SSN    ,    ');
          Sql.Add('          B.NM              tmo_NM     ,    ');
          Sql.Add('          CASE B.PY_BNK_CD1 WHEN ''1'' THEN ''04''    ');
          Sql.Add('                            WHEN ''3'' THEN ''21''    ');
          Sql.Add('                            WHEN ''0'' THEN ''22'' ELSE ''00'' END  tmo_PY_BNK_CD1, ');
          Sql.Add('          B.PY_BOOK_1       tmo_PY_BOOK_1 ,     ');
          Sql.Add('          ( ISNULL(A.ONWATCH1,0) * C.ITM_MN ) +   ');
          Sql.Add('          ( ISNULL(A.ONWATCH2,0) * D.ITM_MN )   tmo_ONWTCH_MN   /*당직비 */  ');
          Sql.Add('    FROM  GBONWATT A, GBSALBCT B, GBPYNMMT C, GBPYNMMT D                   ');
          Sql.Add('   WHERE  A.YR_MON    = SUBSTRING(' + '''' + Trim(PAY_DT) + ''',1,6)  /* 급여지급월에 당직내역*/ ');
          Sql.Add('     AND  NOT EXISTS ( SELECT E.ID                         ');
          Sql.Add('                         FROM GBMOSALT E                   ');
          Sql.Add('                        WHERE E.PY_DT = ' + '''' + Trim(PAY_DT) + '''            ');
          Sql.Add('                          AND E.PY_CD       = ' + '''' + Trim(PAY_CD) + '''       ');
          Sql.Add('                          AND E.HOSPI_CLS   = ' + '''' + Trim(HOSPI_CLS) + '''   ');
          Sql.Add('                          AND E.JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + ''' ');
          Sql.Add('                          AND E.ID = A.ID ) ');
          Sql.Add('     AND  B.ID        = A.ID                ');
          Sql.Add('     AND  B.JOBTYPE1_CD = ' + '''' + Trim(JOBTYPE1_CD) + '''      ');
          Sql.Add('     AND  B.PY_BNK_CD1 IS NOT NULL          ');
          Sql.Add('     AND  B.PY_BOOK_1  IS NOT NULL          ');
          Sql.Add('     AND  C.ITM_LAR_CD = ''EG''             ');
          Sql.Add('     AND  C.ITM_SMA_CD = ''IL''             ');
          Sql.Add('     AND  D.ITM_LAR_CD = C.ITM_LAR_CD       ');
          Sql.Add('     AND  D.ITM_SMA_CD = ''SUK''            ');
          Open;
     end;
     if Query2.RecordCount > 0 then
     begin
          While Not Query2.Eof do
          begin
               fn_make_samfile;   ///* 은행입금파일 저장. 저장값을 + 시킨다.*/

               i_NTMP1 := i_NTMP1 + 1;
               tot_pay := tot_pay + Query2.FieldByName('tmo_ONWTCH_MN').AsFloat ;
               Query2.Next;
          end;  ///* end of while- 모든 해당 직원의 입금파일을 생성한다. */
     end;
    Result :=  i_NTMP1 ;
end;


{/*----------------------------------------------------------------------------*
 *  tail 파일 생성                                                            *
 *----------------------------------------------------------------------------*/}
procedure fn_make_tail_file;
begin
     ///*--- TAIL 부분 생성 ----*/
     Temp_String := '';

     Temp_String := Temp_String  + 'E';
     Temp_String := Temp_String  + f_SpaceFillString(5,FloatToStr(make_cnt + 2));
     Temp_String := Temp_String  + f_SpaceFillString(6,FloatToStr(make_cnt));
     Temp_String := Temp_String  + f_SpaceFillString(11,FloatToStr(tot_pay));
     Temp_String := Temp_String  + f_SpaceFillString(5,'');
     Temp_String := Temp_String  + f_SpaceFillString(11,'');
     Temp_String := Temp_String  + f_SpaceFillString(5,'');
     Temp_String := Temp_String  + f_SpaceFillString(11,'');
     Temp_String := Temp_String  + f_SpaceFillString(23,'');
     Temp_String := Temp_String  + h1_ENDMARK;
     writeln(fp, Temp_String );
{
   fprintf( fp, "%1s%05d%05d%011ld %5s %11s %5s %11s %-23s%1s\n",
                "E"                       ,  /*    */
                make_cnt + 2              ,  /*    */
                make_cnt                  ,  /*    */
                tot_pay                   ,  /*    */
                " "                       ,  /*    */
                " "                       ,  /*    */
                " "                       ,  /*    */
                " "                       ,  /*    */
                " "                       ,  /*    */
                h1_ENDMARK.arr              /*    */
            ) ;
}
end;




end.
