{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 근로소득정산                                        |
|    3. PROGRAM    명  : 국세청보고용 근로소득자료 파일 생성 처리(갑종)      |
|    4. PROGRAM    ID  : gby_p_03.pc                                         |
|    5. 작   성    일  : 1999.10.21              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
*****************************************************************************/}
unit gby_p_03;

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
   ExtCtrls,
   StdCtrls,
   ComCtrls,
   DB,
   Variants,
   DBTables,
   SERPCOMM,
   ADODB;

var
   ADJ_YEAR: string;                              ///*  정산년도                  */
   SUR_DT: string;                                ///*  제출일                    */
   SVG_FILENAME: string;                          ///*  생성될 파일명             */

   ts_id: string;

   t_OFFICE: string;                              ///* 세무서번호                        */
   t_JENAME: string;                              ///* 제출자(대리인구분)                */
   t_ACCOUNT: string;                             ///* 사업자등록번호                    */
   t_GIGAN: string;                               ///* 대상기간                          */
   t_JINGNO: string;                              ///* 징수자번호                        */
   t_JINGNAME: string;                            ///* 징수자성명                        */
   t_JINGZIP: string;                             ///* 징수자 우편번호                   */
   t_JINGADD: string;                             ///* 징수자 주소                       */
   t_JINGTEL: string;                             ///* 징수자 전화번호                   */
   t_ZIPCD: string;                               ///* 우편번호                          */
   t_ADDRESS: string;                             ///* 주소                              */
   t_JINGBUB: string;                             ///* 법인명                            */

   PAGE_CNT: Double;                              ///* PAGE COUNT                        */

   cnt: Double;                                   ///* 일련번호 */

   B_HUN_CNT: Double;                             ///* B레코드 제출내역용 - 현근무처 수           */
   B_JUN_CNT: Double;                             ///* B레코드 제출내역용 - 전근무처 수           */
   B_SODUK_M: Double;                             ///* B레코드 제출내역용 - 소득금액 총계         */
   B_SODUK_T: Double;                             ///* B레코드 제출내역용 - 소득세 결정세액 총계  */
   B_NONGT_T: Double;                             ///* B레코드 제출내역용 - 농특세 결정세액 총계  */
   B_JUMIN_T: Double;                             ///* B레코드 제출내역용 - 주민세 결정세액 총계  */
   B_TAX_SUM: Double;                             ///* B레코드 제출내역용 - 결정세액 총계         */

   ALL_CNT: Integer;                              ///* C,D의 총레코드 갯수- sequence */
   PRECORP_CNT: Integer;                          ///* 전근무지 갯수   */

   i_NTMP1: Integer;                              ///*  interger temp             */
   i_NTMP2: Double;                               ///*  interger temp             */

   make_cnt: Double;                              ///* 자료건수        */

   error_cnt: Double;                             ///* 에러메시지 작성용 변수 */

   fp: TextFile;                                  ///*  out file pointer          */
   returnmsg: string;
   s_ReturnMsg: string;
   m_ListBox: TListBox;
   m_Memo: TMemo;

function gby_calc03_proc(isvg_filename,
   iadj_yr: string;
   iListBox: TListBox;
   is_id: string;
   iMemo: TMemo): Double;
function make_yrtax_samfile: Double;
procedure read_data;
procedure make_sam_file;
function fn_get_PRECORP: Integer;
procedure head_make;
procedure body_make_c;
procedure body_make_d(s_id: string);
procedure body_make_e(s_id: string);
procedure body_make2;

procedure SetBizInfo;

implementation

uses mUtils,
   GBDMT;

function gby_calc03_proc(isvg_filename,
   iadj_yr: string;
   iListBox: TListBox;
   is_id: string;
   iMemo: TMemo): Double;
var
   i_temp: Integer;
   c_temp: string;
begin
   ts_id := is_id;
   i_temp := 0;
   ALL_CNT := 0;
   error_cnt := 0;
   SVG_FILENAME := isvg_filename;
   ADJ_YEAR := iadj_yr;
   m_ListBox := iListBox;
   m_Memo := iMemo;

   ///*제출일자를 계산하기 위해*/
   c_temp := Copy(ADJ_YEAR, 1, 4);
   i_temp := StrToInt(c_temp);
   i_temp := i_temp + 1;

// 2009년 연말정산까지  c_temp := '20070228';
   c_temp := '20100228';
   SUR_DT := c_temp;

   B_HUN_CNT := 0;                                ///* B레코드 제출내역용 - 현근무처 수           */
   B_JUN_CNT := 0;                                ///* B레코드 제출내역용 - 전근무처 수           */
   B_SODUK_M := 0;                                ///* B레코드 제출내역용 - 소득금액 총계         */
   B_SODUK_T := 0;                                ///* B레코드 제출내역용 - 소득세 결정세액 총계  */
   B_NONGT_T := 0;                                ///* B레코드 제출내역용 - 농특세 결정세액 총계  */
   B_JUMIN_T := 0;                                ///* B레코드 제출내역용 - 주민세 결정세액 총계  */
   B_TAX_SUM := 0;                                ///* B레코드 제출내역용 - 결정세액 총계         */

   t_OFFICE   := '101';                               ///*  세무서                   */
   t_JENAME   := '2';                                 ///*  제출자(대리인구분)       */
//   t_ACCOUNT  := '1018211655';                      ///*  사업자번호               */
//   t_JINGBUB  := '서울대학교치과병원';              ///*  법인명(상호)             */
//   t_JINGNO   := '1101710029767';                   ///*  징수자번호(법인등록번호) */
//   t_JINGNAME := '장영일';                          ///*  징수자명(대표자성명)     */
//   t_JINGZIP  := '110460';                          ///*  징수자우편번호           */
//   t_JINGADD  := '서울　종로구　연건동　275-1번지'; ///*  징수자 주소 */
//   t_JINGTEL  := '02-2072-1627';                    ///*  징수자 전화번호          */
   t_GIGAN    := '1';                                 ///*  신고의무자 수            */

   SetBizInfo;

   Query1 := TADOQuery.Create(Application);
   Query1.Connection := GBDMS.ADOConnection1;

   make_cnt := make_yrtax_samfile;

   Query1.Close;
   Query1.Free;

   s_ReturnMsg := '★근로소득자료 파일 자료가 ' + FloatToStr(ALL_CNT) + ' 건 생성되었습니다. ';
   m_ListBox.Items.Add(s_ReturnMsg);

   returnmsg := '자료생성시  에러 발생. → ' + FloatToStr(error_cnt) + ' 건';
   m_ListBox.Items.Add(returnmsg);
   m_ListBox.Refresh;
   Result := make_cnt;
end;

{/*----------------------------------------------------------------------------*
 *    국세청 보고용 근로소득자료 파일 생성                                    *
 *----------------------------------------------------------------------------*/}

function make_yrtax_samfile: Double;
begin
   read_data;                                     //*  연말정산실적자료를 읽는다.        */

   AssignFile(fp, SVG_FILENAME);
   try
     rewrite(fp);
     make_sam_file;                                 ///*  FILE을 생성한다.                  */
   finally
     CloseFile(fp);
   end;

   Result := ALL_CNT + 2;
end;

{/*----------------------------------------------------------------------------*
 *    사업자 정보                                                              *
 *----------------------------------------------------------------------------*/}

procedure SetBizInfo;
var
  AQry: TADOQuery;
begin
   try
      AQry := TADOQuery.Create(Application);
      AQry.Connection := GBDMS.ADOConnection1;

      with AQry do
      begin
         try
            Close;
            Sql.Clear;
            Sql.Add('SELECT BIZSNO,     ');
            Sql.Add('       BIZSNM,     ');
            Sql.Add('       PSSN,       ');
            Sql.Add('       PRESI,      ');
            Sql.Add('       ZIPCODE,    ');
            Sql.Add('       ADDR,       ');
            Sql.Add('       PHONE1      ');
            Sql.Add('  FROM CCSNUDHT    ');

            Open;

            if RecordCount > 0 then
            begin
               t_ACCOUNT  := FieldByName('BIZSNO').AsString;
               t_JINGBUB  := FieldByName('BIZSNM').AsString;
               t_JINGNO   := FieldByName('PSSN').AsString;
               t_JINGNAME := FieldByName('PRESI').AsString;
               t_JINGZIP  := FieldByName('ZIPCODE').AsString;
               t_JINGADD  := FieldByName('ADDR').AsString;
               t_JINGTEL  := FieldByName('PHONE1').AsString;
            end
            else begin
               t_ACCOUNT  := '';
               t_JINGBUB  := '';
               t_JINGNO   := '';
               t_JINGNAME := '';
               t_JINGZIP  := '';
               t_JINGADD  := '';
               t_JINGTEL  := '';
            end;
         except
            on E: Exception do
            begin
               s_ReturnMsg := 'select Error !.  의료정보실로 문의';
               m_ListBox.Items.Add(s_ReturnMsg);
               m_ListBox.Refresh;
               AQry.Destroy;
            end;
         end;
      end;
   finally
      AQry.Close;
      AQry.Destroy;
   end;

end;
{/*-------------------------------------------------------------------------
    연말정산실적자료를 읽는다.
---------------------------------------------------------------------------*/}

procedure read_data;
var
   cnt: Integer;
   i_SODUK_M: Double;
begin
   cnt := 0;
   i_SODUK_M := 0;
   B_HUN_CNT := 0;                                ///* B레코드 제출내역용 - 현근무처 수           */
   B_JUN_CNT := 0;                                ///* B레코드 제출내역용 - 전근무처 수           */
   B_SODUK_M := 0;                                ///* B레코드 제출내역용 - 소득금액 총계         */
   B_SODUK_T := 0;                                ///* B레코드 제출내역용 - 소득세 결정세액 총계  */
   B_NONGT_T := 0;                                ///* B레코드 제출내역용 - 농특세 결정세액 총계  */
   B_JUMIN_T := 0;                                ///* B레코드 제출내역용 - 주민세 결정세액 총계  */
   B_TAX_SUM := 0;                                ///* B레코드 제출내역용 - 결정세액 총계         */

   with Query1 do
   begin
      try
         Sql.Clear;
         Sql.Add('SELECT A.* ,                                                   ');
////2010.01.28 -start
///외국인 근로자의 경우 그냥 이 화면에서만 총급여의 70% 급여로 나머지 30% 외국인소득으로 한다. -2010.01.08 신정선선생님요청
        Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.NOW_P_SUM*0.7) else A.NOW_P_SUM end  FNOW_P_SUM,  ');///실수령액
        Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.NOW_P_SUM*0.3) else 0 end  FOR_P_SUM,  ');          //외국은근로
        Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WK_P_SUM*0.7) else A.WK_P_SUM end  FWK_P_SUM , ');   //총급여
        Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WKINCM_D*0.7) else A.WKINCM_D end  FWKINCM_D , ');   //근로소득공제
        Sql.Add('case when substring(A.SSN,7,1) in (''5'',''6'') then (A.WKINCM*0.7) else A.WKINCM end  FWKINCM , ');   //
////2010.01.28 -end

///2010.01.25종전근무지 비과세를 빼주기 위해서 추가-start
         Sql.Add('case when isnull(D.OTAX_SUM,0)= 0  then (A.OTHER_TAX) else (A.OTHER_TAX -D.OTAX_SUM )  end  FOTHER_TAX '); //종전근무지가 있을경우 현근무지 비과세-종전근무지비과세
///2010.01.25종전근무지 비과세를 빼주기 위해서 추가-end
         Sql.Add('         FROM GBYRADJMT A,GAINSAMT B');
///2010.01.25종전근무지 비과세를 빼주기 위해서 추가-start
           Sql.Add('  , ( SELECT ID,COMP_SDTE,COMP_EDTE, SUM(OTAX_SUM) OTAX_SUM FROM GBYRADJT_COMP ');
           Sql.Add('    WHERE 1 = 1   ');
         if Trim(ts_id) <> '' then
            Sql.Add('  AND  ID = ' + '''' + Trim(ts_id) + '''      ');
           Sql.Add('   AND ADJMT_YR = ' + '''' + Copy(Trim(ADJ_YEAR),1,4) + '''     ');
           Sql.Add('    GROUP BY ID,COMP_SDTE,COMP_EDTE )D        ');
///2010.01.25종전근무지 비과세를 빼주기 위해서 추가-end

         Sql.Add('WHERE   A.ADJMT_DT LIKE ' + '''' + Trim(ADJ_YEAR) + '%''      ');
{//2010.01.28종전근무지 비과세를 빼기 위해서는 종전근무지가 있는사람을 제외하면 안된다.
         Sql.Add('  AND   A.ID NOT IN (SELECT DISTINCT ID FROM GBYRADJMT_COMP WHERE ADJMT_YR  = ' + QuotedStr(Trim(ADJ_YEAR)) + ')      ');
//2010.01.28종전근무지 비과세를 빼기 위해서는 종전근무지가 있는사람을 제외하면 안된다.}
         Sql.Add('  AND  A.ID = B.ID  ');
         Sql.Add('  AND  A.ID *= D.ID  ');

         if Trim(ts_id) <> '' then
            Sql.Add('  AND  A.ID = ' + '''' + Trim(ts_id) + '''      ');
         Sql.Add(' ORDER BY A.ID, A.ADJMT_DT ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;

         Open;
      except
         on E: Exception do
         begin
            s_ReturnMsg := 'select Error !.  의료정보실로 문의';
            m_ListBox.Items.Add(s_ReturnMsg);
            m_ListBox.Refresh;
         end;
      end;
   end;
{ ///2010.01.25까지 사용본
   with Query1 do
   begin
      try
         Sql.Clear;
         Sql.Add('SELECT A.* FROM GBYRADJMT A,GAINSAMT B');
         Sql.Add('WHERE   A.ADJMT_DT LIKE ' + '''' + Trim(ADJ_YEAR) + '%''      ');
         Sql.Add('  AND   A.ID NOT IN (SELECT DISTINCT ID FROM GBYRADJMT_COMP WHERE ADJMT_YR  = ' + QuotedStr(Trim(ADJ_YEAR)) + ')      ');
         Sql.Add('  AND  A.ID = B.ID  ');
         if Trim(ts_id) <> '' then
            Sql.Add('  AND  A.ID = ' + '''' + Trim(ts_id) + '''      ');
         Sql.Add(' ORDER BY A.ID, A.ADJMT_DT ');
         Open;
      except
         on E: Exception do
         begin
            s_ReturnMsg := 'select Error !.  의료정보실로 문의';
            m_ListBox.Items.Add(s_ReturnMsg);
            m_ListBox.Refresh;
         end;
      end;
   end;
 ///2010.01.25까지 사용본}
   if Query1.RecordCount > 0 then
   begin
      Query1.First;
      while not Query1.Eof do
      begin
         B_HUN_CNT := B_HUN_CNT + 1;              ///*   현근무처 수 ( C레코드 갯수) */
         B_JUN_CNT := B_JUN_CNT + fn_get_PRECORP; ///*   전근무처 수 ( D레코드 갯수) */
      ///2010.01.28 사용본  B_SODUK_M := B_SODUK_M + Query1.FieldByName('WK_P_SUM').AsFloat;
         B_SODUK_M := B_SODUK_M + Query1.FieldByName('FWK_P_SUM').AsFloat;

         {
                  B_SODUK_M := (Query1.FieldByName('NOW_P_SUM').AsFloat +
                     Query1.FieldByName('NOW_B_SUM').AsFloat +
                     Query1.FieldByName('PRE_P_SUM1').AsFloat +
                     Query1.FieldByName('PRE_B_SUM1').AsFloat +
                     Query1.FieldByName('PRE_P_SUM2').AsFloat +
                     Query1.FieldByName('PRE_B_SUM2').AsFloat) + B_SODUK_M; ///*   소득금액 총계          */
         }

         B_SODUK_T := B_SODUK_T + Query1.FieldByName('CALC_JITAX').AsFloat; ///*   소득세 결정세액 총계   */
         B_NONGT_T := B_NONGT_T + Query1.FieldByName('CALC_JRTAX').AsFloat; ///*   농특세 결정세액 총계   */
         B_JUMIN_T := B_JUMIN_T + Query1.FieldByName('CALC_JSTAX').AsFloat; ///*   주민세 결정세액 총계   */

         B_TAX_SUM := B_TAX_SUM + (Query1.FieldByName('CALC_JITAX').AsFloat +
            Query1.FieldByName('CALC_JRTAX').AsFloat +
            Query1.FieldByName('CALC_JSTAX').AsFloat); ///*  결정세액 총계           */
         Query1.Next;
      end;
   end;
end;

{/*-------------------------------------------------------------------------
    상세자료를 생성한다.
---------------------------------------------------------------------------*/}

procedure make_sam_file;
var
   Temp_String: string;
begin
   ALL_CNT := 0;

   head_make;

   Query1.First;
   while not Query1.Eof do
   begin
      body_make_c;
      body_make_d(Query1.FieldByName('ID').AsString);
      body_make_e(Query1.FieldByName('ID').AsString);
      Application.ProcessMessages;
      Query1.Next;
   end;
end;

{/*---------------------------------------------------------------------------*
    sam file write
 *---------------------------------------------------------------------------*/
/*---------------------------------------------------------------------------*
       heading 내역 ( A레코드, B레코드 )
 *---------------------------------------------------------------------------*/}

procedure head_make;
var
   Temp_String: string;
begin

   Temp_String := '';
   Temp_String := Format('%1s', ['A']) +          ///*   레코드구분                            x(  1) */
   Format('%2s', ['20']) +                        ///*   자료구분                              9(  2) */
   Format('%-3s', [Trim(t_OFFICE)]) +             ///*   세무서구분                            x(  3) */
   Format('%8s', [Trim(SUR_DT)]) +                ///*   제출일                                9(  8) */
   Format('%1s', [Trim(t_JENAME)]) +              ///*   제출자(대리인구분)                    9(  1) */
   Format('%6s', ['']) +                          ///*   세무대리인 관리번호-space             x(  6) */
   Format('%20s', ['']) +                         ///*   홈텍스ID                              x( 20) */
   Format('%4s', ['9000']) +                      ///*   세무프로그램코드                      x(  4) */
   Format('%-10s', [Trim(t_ACCOUNT)]) +           ///*   징수의무자 사업번호                   x( 10) */
   Format('%-40s', [Trim(t_JINGBUB)]) +           ///*   법인명                                x( 40) */
   Format('%-30s', ['서울대학교치과병원총무과']) + ///*  담당자부서                            x( 30) */
   Format('%-30s', ['신정선']) +                  ///*   담당자성명                            x( 30) */
   Format('%-15s', [Trim(t_JINGTEL)]) +           ///*   전화번호                              x( 15) */
   Format('%5s', ['00001']) +                     ///*   신고의무자(B레코드의 일련번호) 수     9(  5) */
   Format('%3s', ['101']) +                       ///*   한글코드종류                          9(  3) */
{///2009년도 위치변경 -B란  2010.01.14-start
   Format('%1s', [Trim(t_GIGAN)]) +               ///*   제출대상기간코드                      9(  1) */
///2009년도 위치변경 -B란  2010.01.14 -end }
///2009년도 공란 %922s' 2010.01.14 -start
   Format('%922s', ['']);                         ///*   공란                                  x(922) */
///2009년도 공란 %922s' 2010.01.14 -end

//   2007 년도 '%581s'
//   Format('%581s', ['']);                         ///*   공란                                  x(581) */
{//   2008 년도 '%641s'
//   Format('%641s', ['']);                         ///*   공란                                  x(581) */
//   2008 년도 '%641s'}


// 표지쓰기
   WriteLn(fp, Temp_String);

   Temp_String := '';
   Temp_String := Format('%1s', ['B']) +                        ///*   레코드구분                x(  1) */
   Format('%2s', ['20']) +                                      ///*   자료구분                  9(  2) */
   Format('%3s', [Trim(t_OFFICE)]) +                            ///*   세무서구분                x(  3) */
   Replace(Format('%6s', ['1']), ' ', '0') +                    ///*   일련번호                  9(  6) */
   Format('%10s', [Trim(t_ACCOUNT)]) +                          ///*   사업자등록번호            x( 10) */
   Format('%-40s', [Trim(t_JINGBUB)]) +                         ///*   법인명(상호)              x( 40) */
   Format('%-30s', [Trim(t_JINGNAME)]) +                        ///*   대표자(성명)              x( 30) */
   Format('%13s', [Trim(t_JINGNO)]) +                           ///*   주민(법인)등록번호        x( 13) */
   Replace(Format('%7s', [FloatToStr(B_HUN_CNT)]), ' ', '0') +  ///*   주(현)제출건수(C레코드수) 9(  7) */
   Replace(Format('%7s', [FloatToStr(B_JUN_CNT)]), ' ', '0') +  ///*   종(전)제출건수(D레코드수) 9(  7) */
   Replace(Format('%14s', [FloatToStr(B_SODUK_M)]), ' ', '0') + ///*   총급여 총계               9( 14) */
   Replace(Format('%13s', [FloatToStr(B_SODUK_T)]), ' ', '0') + ///*   소득세 결정세액 총계      9( 13) */
   Replace(Format('%13s', [FloatToStr(0)]), ' ', '0') +         ///*   법인세 결정세액 총계      9( 13) */
   Replace(Format('%13s', [FloatToStr(B_JUMIN_T)]), ' ', '0') + ///*   주민세 결정세액 총계      9( 13) */
   Replace(Format('%13s', [FloatToStr(B_NONGT_T)]), ' ', '0') + ///*   농특세 결정세액 총계      9( 13) */
   Replace(Format('%13s', [FloatToStr(B_TAX_SUM)]), ' ', '0') + ///*   결정세액 총계             9( 13) */
///2009년도 위치변경 -B란  2010.01.14-start
   Format('%1s', [Trim(t_GIGAN)]) +               ///*   제출대상기간코드                      9(  1) */
///2009년도 위치변경 -B란  2010.01.14 -end
{//   2006 년도 '%562s'
//   Format('%562s', ['']);                                       ///*   공란                      x(562) */
//   2007,2008 년도 '%622s'
//   Format('%622s', ['']);                                       ///*   공란                      x(562) */
//2007,2008 년도 '%622s'}

///2009년도 공란 %901s' 2010.01.14 -start
   Format('%901s', ['']);                                       ///*   공란                      x(562) */
///2009년도 공란 %901s' 2010.01.14 -end

   // 표지쓰기
   WriteLn(fp, Temp_String);
end;

{/*---------------------------------------------------------------------------*
       현근무지 내역
 *---------------------------------------------------------------------------*/}

procedure body_make_d(s_id: string);
var
   nCnt: Integer;
   Temp_String: string;
begin
   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   try
      with Query2 do
      begin
         Sql.Clear;
         SQL.Add('  select RTRIM(B.SSN) SSN,RTRIM(COMP_NM) COMP_NM,str_replace(space(10 - len(RTRIM(COMP_NO))) + RTRIM(COMP_NO),''-'',NULL) COMP_NO ,PY_T_SUM ,BNS_SUM ,S_BNS_SUM ,(PY_T_SUM + BNS_SUM + S_BNS_SUM) BF_T_SUM');
///2010.01.25종전근무지 시작일자와 종료일자 구하기 추가 -start
         SQL.Add('        ,A.OTAX_SUM,A.ITAX_SUM,A.ITAX_D_SUM,A.COMP_SDTE,A.COMP_EDTE ');
///2010.01.25종전근무지 시작일자와 종료일자 구하기 추가 -end
         SQL.Add('  from GBYRADJT_COMP A, GAINSAMT B ');
         SQL.Add('  WHERE A.ID = ' + QuotedStr(s_id) + ' ');
         SQL.Add('    AND   ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' ');
         SQL.Add('    AND A.ID *= B.ID ');
         SQLWriter(Query2);
         Open;
         if RecordCount > 0 then
         begin
            nCnt := 1;
            First;
            while not Eof do
            begin
               Temp_String := '';
         ///1.  레코드구분    ( X (1))
               Temp_String := Format('%1s', ['D']) +
        //2.자료구분 9(2)
                  Format('%2s', ['20']) +
        //3.세무서  X(3) -3에서 -의미 정렬(좌,우 )
                Format('%-3s', [Trim(t_OFFICE)]) +
         //4.일련번호  9(6)
               Replace(Format('%6s', [FloatToStr(ALL_CNT)]), ' ', '0') +
         //5.사업자등록번호  X(10)
               Format('%10s', [t_ACCOUNT]) +
         //6.공란    X(50)
               Format('%50s', ['']) +
         //7.소득자 주민번호  X(13)
               Format('%13s', [FieldByName('SSN').AsString]) +
          //8.법인명(상호) X(40)
               Format('%40s', [Trim(FieldByName('COMP_NM').AsString)]) +
          //9.사업자등록번호 X(10)
               Format('%10s', [Trim(FieldByName('COMP_NO').AsString)]) ;

          //2010.01.25   9(8)10.근무기간 시작연월일 9(8)  없으면 0으로 처리
        if  Trim(FieldByName('COMP_SDTE').AsString) <> '' then
              Temp_String := Temp_String + Format('%8s', [FieldByName('COMP_SDTE').AsString])
        else
              Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(0)]), ' ', '0');

          //2010.01.25  9(8)  11.근무기간 종료연월일 9(8)  없으면 0으로 처리
        if  Trim(FieldByName('COMP_EDTE').AsString) <> '' then
              Temp_String := Temp_String + Format('%8s', [FieldByName('COMP_EDTE').AsString])
        else
              Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(0)]), ' ', '0');
        ////2010.01.25 9(8) 12.감면기간 시작연월일 없으면 0으로 처리
              Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(0)]), ' ', '0');
        ////2010.01.25 9(8) 13.감면기간 종료연월일 없으면 0으로 처리
              Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(0)]), ' ', '0');


         Temp_String := Temp_String +
              /// 14   9(11) 급여총액
               Replace(Format('%11s', [FloatToStr(FieldByName('PY_T_SUM').AsFloat)]), ' ', '0') +
              /// 15   9(11) 상여총액
               Replace(Format('%11s', [FloatToStr(FieldByName('BNS_SUM').AsFloat)]), ' ', '0') +
              /// 16   9(11) 인정상여
               Replace(Format('%11s', [FloatToStr(FieldByName('S_BNS_SUM').AsFloat)]), ' ', '0') +
              /// 17   9(11) 주식매수선택권행사이익
               Replace(Format('%11s', [FloatToStr(0)]), ' ', '0') +   //2008-01-23 주식매수선택권행사이익
              /// 18   9(11) 우리사주소합인출금
               Replace(Format('%11s', [FloatToStr(0)]), ' ', '0');
{
              //  9(2) 2008년 종전근무처 일련번호 2009년 53번으로 이동
               Replace(Format('%2s', [FloatToStr(nCnt)]), ' ', '0') +
}
              // 19.공란 9(22)
              Temp_String := Temp_String + Replace(Format('%22s', [FloatToStr(0)]), ' ', '0');

            // 20.계  9(11)  BF_T_SUM= ( 14.급여총액+ 15.상여총액+ 16.인정상여+ 17.주식매수선택권행사이익 + 18.우리사주소합인출금 )
             Temp_String := Temp_String +  Replace(Format('%11s', [FloatToStr(FieldByName('BF_T_SUM').AsFloat)]), ' ', '0');

{ 2010.01.28  2009년까지 사용본
             // 20.계  9(11) 14.급여총액+ 15.상여총액+ 16.인정상여+ 17.주식매수선택권행사이익 + 18.우리사주소합인출금
             Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(FieldByName('PY_T_SUM').Asfloat
                          + FieldByName('BNS_SUM').AsFloat +FieldByName('S_BNS_SUM').AsFloat+0 +FieldByName('BF_T_SUM').AsFloat))]), ' ', '0');
2010.01.28  2009년까지 사용본}
             ///2010.01.25     2009년신설 시작 (21~46)
/// 21.G01-비과세학자금  2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 22.H01-무보수위원수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 23.H05-경호승선수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 24.H06-유아초중등수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 25.H07-고등교육법 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 26.H08-특별법 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 27.H09-연구기관등 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 28.H10-기업연구소 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 29.H11-취재수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 30.H12-벽지수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 31.H13-재해관련급여 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 32.I01- 외국정부등근무자 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 33.K01- 외국주둔군인등 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 34.M01- 국외근로 100만원 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 35.M02- 국외근로 150만원 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 36.M03- 국외근로 만원   9(10)    2010.01.14
    Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 37.O01-야간근로수당   9(10)     2010.01.14
  Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 38.Q01-츨산보육수당  9(10)     2010.01.14
    Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 39.S01- 주식매수선택권 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 40.T01- 외국인기술자 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

//  41.X01- 외국인기술자 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 42.Y01- 우리사주조합배정 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 43.Y02- 우리사주조합인출금 50% 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 44.Y03- 우리사주조합인출금 75% 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 45.Y20- 주택자금보조금 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 46.Z01- 해저광물자원개발 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

///47.그 밖의 비과세  9(10)
   if Trim(FieldByName('OTAX_SUM').AsString) <> '' then
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(FieldByName('OTAX_SUM').AsFloat))]), ' ', '0')
   else
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

//48. 비과세 계
   if Trim(FieldByName('OTAX_SUM').AsString) <> '' then
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(FieldByName('OTAX_SUM').AsFloat))]), ' ', '0')
   else
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

//49. 소득세     9(10)
   if Trim(FieldByName('ITAX_SUM').AsString) <> '' then
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(FieldByName('ITAX_SUM').AsFloat))]), ' ', '0')
   else
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

//50. 주민세     9(10)
   if Trim(FieldByName('ITAX_D_SUM').AsString) <> '' then
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(FieldByName('ITAX_D_SUM').AsFloat))]), ' ', '0')
   else
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
//51. 농특세     9(10)
       Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

// 52.계  9(10) 49.소득세 + 51.주민세+ 52.농특세

             Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(FieldByName('ITAX_SUM').Asfloat
                          +FieldByName('ITAX_D_SUM').AsFloat))]), ' ', '0');

// 53. 종전근무처 일련번호9(2)
         Temp_String :=Temp_String +  Replace(Format('%2s', [FloatToStr(nCnt)]), ' ', '0') ;

//54.공란  X(523)
              Temp_String := Temp_String +    Format('%523s', ['']) ;


{2009년까지 사용
//24 연구활동비  - > 22 연구활동비
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
2010.01.25 2008년 연말정산까지 사용               Format('%820s', [' ']);
               // 표지쓰기
               WriteLn(fp, Copy(Temp_String, 1, 820));
2010.01.25 2008년 연말정산까지 사용  }
             ///2010.01.25  255
                writeln(fp, Temp_String);
               INC(nCnt);
               Next;
            end;
         end;
      end;
   except
      on E: Exception do
      begin
         s_ReturnMsg := '개인번호 ' + Trim(Query1.FieldByName('ID').AsString) +
            '. 전근무지 읽기 Error  의료정보실로 문의';
         m_ListBox.Items.Add(s_ReturnMsg);
         error_cnt := error_cnt + 1;
      end;
   end;
   Query2.Close;
   Query2.Free;
end;

procedure body_make_e(s_id: string);
// 2005년도 연말정산 소득공제명세 레코드(E 레코드) 처리 로직
{
var
   mFamily_cd, Temp_String: string;
begin
   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   try
      with Query2 do
      begin
         Sql.Clear;
         SQL.Add('  SELECT  A.FAMLY_CD,A.NM,A.SSN F_SSN,B.SSN  ');
         SQL.Add('  ,CASE WHEN  ISNULL(RTRIM(A.SPRT_YN),''N'') = ''Y'' THEN ''1'' ELSE '' '' END SPRT_YN          ');
         SQL.Add('  ,CASE WHEN  ISNULL(RTRIM(A.CRIPPLE_YN),''N'') = ''Y'' THEN ''1'' ELSE '' '' END CRIPPLE_YN   ');
         SQL.Add('  ,CASE WHEN  ISNULL(RTRIM(A.CHILD_YN),''N'') = ''Y'' THEN ''1'' ELSE '' '' END CHILD_YN       ');
         SQL.Add('  ,CASE WHEN  ISNULL(RTRIM(A.VLIFE_YN),''N'') = ''Y'' THEN ''1'' ELSE '' '' END VLIFE_YN       ');
         SQL.Add('  ,CASE WHEN  ISNULL(RTRIM(A.VMEDI_YN),''N'') = ''Y'' THEN ''1'' ELSE '' '' END VMEDI_YN       ');
         SQL.Add('  ,CASE WHEN  ISNULL(RTRIM(A.VSTUD_YN),''N'') = ''Y'' THEN ''1'' ELSE '' '' END VSTUD_YN       ');
         SQL.Add('  ,CASE WHEN  ISNULL(RTRIM(A.VCARD_YN),''N'') = ''Y'' THEN ''1'' ELSE '' '' END VCARD_YN       ');
         SQL.Add('  from GBYFAMLLY A, GAINSAMT B ');
         SQL.Add('  WHERE  A.ID = ' + QuotedStr(s_id) + ' ');
         SQL.Add('    AND  YEAR =' + QuotedStr(ADJ_YEAR) + ' ');
         SQL.Add('    AND  A.ID *= B.ID ');
         Open;
         if RecordCount > 0 then
         begin
            Temp_String := '';
            Temp_String := Format('%1s', ['E'])
               + Format('%2s', ['20'])
               + Format('%-3s', [Trim(t_OFFICE)])
            + Replace(Format('%6s', [FloatToStr(ALL_CNT)]), ' ', '0')
            + Format('%10s', [t_ACCOUNT])
//               + Format('%50s', [''])
               + Format('%13s', [FieldByName('SSN').AsString]);
            First;
            while not Eof do
            begin
               if ((Trim(FieldByName('FAMLY_CD').AsString) <> '01') and
                  (Trim(FieldByName('SPRT_YN').AsString) = '1')) or
                  ((Trim(FieldByName('CHILD_YN').AsString) = '1')) then
               begin
                  mFamily_cd := '';
                  if (Trim(FieldByName('FAMLY_CD').AsString) = '01') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '03') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '04') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '05') then
                     mFamily_cd := '1'
                  else if (Trim(FieldByName('FAMLY_CD').AsString) = '10') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '11') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '12') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '13') then
                     mFamily_cd := '2'
                  else if (Trim(FieldByName('FAMLY_CD').AsString) = '02') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '07') then
                     mFamily_cd := '3'
                  else if (Trim(FieldByName('FAMLY_CD').AsString) = '20') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '30') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '32') or
                     (Trim(FieldByName('FAMLY_CD').AsString) = '22') then
                     mFamily_cd := '5'
                  else if (Trim(FieldByName('FAMLY_CD').AsString) = 'A7') then
                     mFamily_cd := '6'
                  else
                     mFamily_cd := '4';

                  Temp_String := Temp_String +
                     Format('%1s', [mFamily_cd]) +
                     Replace(Format('%30s', [FieldByName('NM').AsString]), ' ', ' ') +
                  Format('%13s', [FieldByName('F_SSN').AsString]) +
                  Format('%1s', ['1']) +
                     Format('%1s', [FieldByName('SPRT_YN').AsString]) +
                  Format('%1s', [FieldByName('CRIPPLE_YN').AsString]) +
                  Format('%1s', [FieldByName('CHILD_YN').AsString]) +
                  Format('%1s', [FieldByName('VLIFE_YN').AsString]) +
                  Format('%1s', [FieldByName('VMEDI_YN').AsString]) +
                  Format('%1s', [FieldByName('VSTUD_YN').AsString]) +
                  Format('%1s', [FieldByName('VCARD_YN').AsString]);
               end;
               Next;
            end;
            Temp_String := Temp_String + Format('%730s', [' ']);
            Temp_String := Copy(Temp_String, 1, 709) + Format('%2s', ['01']) + Format('%19s', [' ']);
            WriteLn(fp, Temp_String);
         end;
      end;
   except
      on E: Exception do
      begin
         s_ReturnMsg := '개인번호 ' + Trim(Query1.FieldByName('ID').AsString) +
            '. 부양가족 읽기 Error  의료정보실로 문의';
         m_ListBox.Items.Add(s_ReturnMsg);
         error_cnt := error_cnt + 1;
      end;
   end;
   Query2.Close;
   Query2.Free;
end;
}

// 2006년도 연말정산 소득공제명세 레코드(E 레코드) 처리 로직
var
   aq01, aq00, aq03, aq04: TADOQuery;
   aq21, aq10, aq31, aq20, aq41, aq30, aq51, aq40, aq61, aqGBYRAD, aqGBMO, aqGBYCOMP,aqGIV: TADOQuery;
   aq11: TADOQuery;
   inx: Integer;
   Temp_String: string;
   Temp1_String: string;
   tmp0_Y1, tmp0_N1, tmp1_Y1, tmp1_N1, tmp2_Y1, tmp2_N1, tmp3_Y1, tmp3_N1, tmp4_Y1, tmp4_N1, tmp5_Y1, tmp5_N1 ,tmp44_Y1: string;
   tmp0_Y2, tmp0_N2, tmp1_Y2, tmp1_N2, tmp2_Y2, tmp2_N2, tmp3_Y2, tmp3_N2, tmp4_Y2, tmp4_N2, tmp5_Y2, tmp5_N2 ,tmp44_Y2: string;
   tmp0_Y3, tmp0_N3, tmp1_Y3, tmp1_N3, tmp2_Y3, tmp2_N3, tmp3_Y3, tmp3_N3, tmp4_Y3, tmp4_N3, tmp5_Y3, tmp5_N3 ,tmp44_Y3: string;
   tmp0_Y4, tmp0_N4, tmp1_Y4, tmp1_N4, tmp2_Y4, tmp2_N4, tmp3_Y4, tmp3_N4, tmp4_Y4, tmp4_N4, tmp5_Y4, tmp5_N4 ,tmp44_Y4: string;
   tmp0_Y5, tmp0_N5, tmp1_Y5, tmp1_N5, tmp2_Y5, tmp2_N5, tmp3_Y5, tmp3_N5, tmp4_Y5, tmp4_N5, tmp5_Y5, tmp5_N5 ,tmp44_Y5: string;
   tmp0_Y6, tmp0_N6, tmp1_Y6, tmp1_N6, tmp2_Y6, tmp2_N6, tmp3_Y6, tmp3_N6, tmp4_Y6, tmp4_N6, tmp5_Y6, tmp5_N6 ,tmp44_Y6: string;
   tmp0_Y7, tmp0_N7, tmp1_Y7, tmp1_N7, tmp2_Y7, tmp2_N7, tmp3_Y7, tmp3_N7, tmp4_Y7, tmp4_N7, tmp5_Y7, tmp5_N7 ,tmp44_Y7: string;
   tmp0_Y8, tmp0_N8, tmp1_Y8, tmp1_N8, tmp2_Y8, tmp2_N8, tmp3_Y8, tmp3_N8, tmp4_Y8, tmp4_N8, tmp5_Y8, tmp5_N8 ,tmp44_Y8: string;
   tmp0_Y9, tmp0_N9, tmp1_Y9, tmp1_N9, tmp2_Y9, tmp2_N9, tmp3_Y9, tmp3_N9, tmp4_Y9, tmp4_N9, tmp5_Y9, tmp5_N9 ,tmp44_Y9: string;

begin
   aq01 := TADOQuery.Create(Application);
   aq00 := TADOQuery.Create(Application);
   aq11 := TADOQuery.Create(Application);
   aq21 := TADOQuery.Create(Application);
   aq10 := TADOQuery.Create(Application);
   aq31 := TADOQuery.Create(Application);
   aq20 := TADOQuery.Create(Application);
   aq41 := TADOQuery.Create(Application);
   aq30 := TADOQuery.Create(Application);
   aq51 := TADOQuery.Create(Application);
   aq40 := TADOQuery.Create(Application);
   aq61 := TADOQuery.Create(Application);
   aqGBYRAD := TADOQuery.Create(Application);
   aqGBMO := TADOQuery.Create(Application);
   aqGBYCOMP := TADOQuery.Create(Application);
///2009년 기부total -start  2010.01.14
//   aqGIV:= TADOQuery.Create(Application);
///2009년 기부total -end    2010.01.14

   //  aq03 := TADOQuery.Create(Application);
   //  aq04 := TADOQuery.Create(Application);
   aq01.Connection := GBDMS.ADOConnection1;
   aq00.Connection := GBDMS.ADOConnection1;
   aq11.Connection := GBDMS.ADOConnection1;
   aq21.Connection := GBDMS.ADOConnection1;
   aq10.Connection := GBDMS.ADOConnection1;
   aq31.Connection := GBDMS.ADOConnection1;
   aq20.Connection := GBDMS.ADOConnection1;
   aq41.Connection := GBDMS.ADOConnection1;
   aq30.Connection := GBDMS.ADOConnection1;
   aq51.Connection := GBDMS.ADOConnection1;
   aq40.Connection := GBDMS.ADOConnection1;
   aq61.Connection := GBDMS.ADOConnection1;
   aqGBYRAD.Connection := GBDMS.ADOConnection1;
   aqGBMO.Connection := GBDMS.ADOConnection1;
   aqGBYCOMP.Connection := GBDMS.ADOConnection1;
///2009년 기부total -start  2010.01.14
//   aqGIV.Connection := GBDMS.ADOConnection1;
///2009년 기부total -end    2010.01.14


   // 가족내역
   aq01.SQL.Text := 'SELECT COUNT(*) CNT,*, '
//2010.01.26 가족관계 코드 변경
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''6'''
      + #13 + '              WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6'' WHEN ''82'' THEN ''6'' ELSE ''7'' END CCD,'
//2010.01.26 가족관계 코드 변경
      + #13 + 'CASE ISNULL(RTRIM(SPRT_YN),   ''N'') WHEN ''Y'' THEN ''1'' ELSE '' '' END  G1,'
      + #13 + 'CASE ISNULL(RTRIM(CRIPPLE_YN),''N'') WHEN ''Y'' THEN ''1'' ELSE '' '' END  G2,'
      + #13 + 'CASE ISNULL(RTRIM(CHILD_YN),  ''N'') WHEN ''Y'' THEN ''1'' ELSE '' '' END  G3,'
      + #13 + 'CASE  WHEN ISNULL(RTRIM(OLD_SPRT1_YN),  ''N'') = ''Y'' OR ISNULL(RTRIM(OLD_SPRT2_YN),  ''N'') = ''Y'' THEN ''1'' ELSE '' '' END  G4, '
///2010.01월 녀(05-1)추가 -start
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND (FAMLY_CD in ( ''05'',''05-1'')) THEN ''O'' ELSE '''' END  G5, '
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND ISNULL(RTRIM(CHILDBIRTH_YN),  ''N'') = ''Y'' AND (FAMLY_CD in ( ''05'',''05-1'')) THEN ''O'' ELSE '''' END  G6 '
///2010.12월 녀(05-1)추가 -end

{///2009.12사용본
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND FAMLY_CD = ''05'' THEN ''1'' ELSE '' '' END  G5, '
      + #13 + 'CASE  WHEN ISNULL(RTRIM(SPRT_YN),  ''N'') = ''Y'' AND ISNULL(RTRIM(CHILDBIRTH_YN),  ''N'') = ''Y'' AND FAMLY_CD = ''05'' THEN ''1'' ELSE '' '' END  G6 '
///2009.12사용본}
      + #13 + 'FROM GBYFAMLLY '
      + #13 + 'WHERE YEAR = ' + QuotedStr(ADJ_YEAR) + ' '
      //      + #13 + '  AND ID = ''D4403'' '
      + #13 + '  AND ID = ' + QuotedStr(s_id) + ' '
      + #13 + 'GROUP BY ID, YEAR'
      + #13 + 'ORDER BY CCD, SSN';

   // 보험료 가족별 지급내역
   aq10.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJ_AMT) WHEN ''N'' THEN SUM(A.ADJ_AMT) END GBYRADJT_INSUR,'
//2010.01.26 가족관계 코드 변경
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''6'''
      + #13 + '              WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6'' WHEN ''82'' THEN ''6'' ELSE ''7'' END CCD'
//2010.01.26 가족관계 코드 변경
      + #13 + 'FROM GBYRADJT_INSUR A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(s_id) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
   //      + #13 + 'ORDER BY A.REPORT_YN DESC, CCD';

      // 의료비 가족별 지급내역
   aq00.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJ_AMT) WHEN ''N'' THEN SUM(A.ADJ_AMT) END ADJ_AMT_MEDI,'
//2010.01.26 가족관계 코드 변경
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''6'''
      + #13 + '              WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6'' WHEN ''82'' THEN ''6'' ELSE ''7'' END CCD'
//2010.01.26 가족관계 코드 변경
      + #13 + 'FROM GBYRADJT_MEDI A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(s_id) + ' '
      //      + #13 + '  AND B.ID = ' + QuotedStr(s_id) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
   //      + #13 + 'ORDER BY A.REPORT_YN DESC, CCD';

      // 교육비 가족별 지급내역
   aq20.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJ_AMT) WHEN ''N'' THEN SUM(A.ADJ_AMT) END GBYRADJT_EDUC,'
//2010.01.26 가족관계 코드 변경
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''6'''
      + #13 + '              WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6'' WHEN ''82'' THEN ''6'' ELSE ''7'' END CCD'
//2010.01.26 가족관계 코드 변경
      + #13 + 'FROM GBYRADJT_EDUC A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(s_id) + ' '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';
   //      + #13 + 'ORDER BY A.REPORT_YN DESC, CCD';

      // 카드비 가족별 지급내역
   aq30.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT) END GBYRADJT_CARD,'
   ///2010.01.26추가 공제금액을 빼기위해 -start
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_DAMT) WHEN ''N'' THEN SUM(A.ADJMT_DAMT) END GBYRADJT_CARDDAMT,'
   ///2010.01.26추가 공제금액을 빼기위해 -end
//2010.01.26 가족관계 코드 변경
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''6'''
      + #13 + '              WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6'' WHEN ''82'' THEN ''6'' ELSE ''7'' END CCD'
//2010.01.26 가족관계 코드 변경
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(s_id) + ' '
      + #13 + '  AND A.CARD_CLS <> ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

   // 현금영수증 가족별 지급내역
   aq40.SQL.Text := 'SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN,'
      + #13 + 'CASE A.REPORT_YN WHEN ''Y'' THEN SUM(A.ADJMT_AMT) WHEN ''N'' THEN SUM(A.ADJMT_AMT) END GBYRADJT_CARD,'
//2010.01.26 가족관계 코드 변경
      + #13 + 'CASE FAMLY_CD WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3'' WHEN ''03'' THEN ''1'' WHEN ''04'' THEN ''1'' WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4'''
      + #13 + '              WHEN ''07'' THEN ''3'' WHEN ''10'' THEN ''2'' WHEN ''11'' THEN ''2'' WHEN ''12'' THEN ''2'' WHEN ''13'' THEN ''2'''
      + #13 + '              WHEN ''20'' THEN ''6'' WHEN ''22'' THEN ''6'' WHEN ''32'' THEN ''6'' WHEN ''50'' THEN ''1'' WHEN ''51'' THEN ''1'''
      + #13 + '              WHEN ''52'' THEN ''2'' WHEN ''53'' THEN ''2'' WHEN ''58'' THEN ''2'' WHEN ''59'' THEN ''2'' WHEN ''B1'' THEN ''6'''
      + #13 + '              WHEN ''80'' THEN ''6'' WHEN ''81'' THEN ''6'' WHEN ''82'' THEN ''6'' ELSE ''7'' END CCD'
//2010.01.26 가족관계 코드 변경
      + #13 + 'FROM GBYRADJT_CARD A, GBYFAMLLY B'
      + #13 + 'WHERE A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN'
      + #13 + '  AND B.YEAR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + '  AND B.ID = ' + QuotedStr(s_id) + ' '
      + #13 + '  AND A.CARD_CLS = ''D0'''
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM, A.REPORT_YN, B.FAMLY_CD'
      + #13 + 'ORDER BY CCD, A.SSN, A.REPORT_YN DESC';

{
   // 기부금 Total 금액 (본인것만 등록하므로 가족별 지급내역은 필요 없음)
   aq61.SQL.Text := 'SELECT ID, ADJMT_YR, REPORT_YN, SUM(ADJMT_AMT) GIFT_SUM FROM GBYRADJT_MGIFT'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + '  AND ID = ' + QuotedStr(s_id) + ' '
      + #13 + '  AND GIFT_CLS NOT IN (''20'') '
      // 2008년도 기부금 항목 추가..단, 기부정치자금은 제외함.
      + #13 + 'GROUP BY ID, ADJMT_YR, REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';
}

   // 기부금 내역금액
   // (기부정치자금에 대하여 제외한 나머지 금액을 합산하되, 기부정치자금이 10만원 이상일경우 10만원을 초과하는 금액은 법정전액으로 합산..하기로함.)
   // 2009.02.18 김준열.....국세청 오류검증에 걸림 방지용....!!
///2010.01.15
   aq61.SQL.Text := '  SELECT AA.ID, AA.ADJMT_YR,  AA.SSN, AA.NM, '
      + #13 + '       AA.CCD ,  AA.REPORT_YN  ,SUM(AA.GIFT_SUM) AS GIFT_SUM FROM'
      + #13 + ' (SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.GIFT_CLS, '
      + #13 + '  case when isnull(A.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '       when A.REPORT_YN ='''' then  ''N'' else  A.REPORT_YN end REPORT_YN ,'
      + #13 + '  CASE B.FAMLY_CD  WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3''  WHEN ''07'' THEN ''3'''
      + #13 + '       WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4''  END CCD,  '
      + #13 + ' CASE WHEN SUM(ADJMT_AMT) > 100000 THEN  SUM(ADJMT_AMT) - 100000 '
      + #13 + '      ELSE SUM(ADJMT_AMT) END GIFT_SUM '
      + #13 + ' FROM GBYRADJT_MGIFT A,GBYFAMLLY B  '
      + #13 + ' WHERE A.ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + ' AND A.ID = ' + QuotedStr(s_id) + ' '
      + #13 + ' AND A.GIFT_CLS = ''20'' '
      + #13 + ' AND A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM,A.GIFT_CLS,'
      + #13 + 'case when isnull(A.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when A.REPORT_YN ='''' then  ''N'' else  A.REPORT_YN end  ,  B.FAMLY_CD'
      + #13 + ' UNION ALL '
      + #13 + ' SELECT A.ADJMT_YR, A.ID, A.SSN, B.NM, A.GIFT_CLS, '
      + #13 + '  case when isnull(A.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '       when A.REPORT_YN ='''' then  ''N'' else  A.REPORT_YN end REPORT_YN ,'
      + #13 + '  CASE B.FAMLY_CD  WHEN ''01'' THEN ''0'' WHEN ''02'' THEN ''3''  WHEN ''07'' THEN ''3'''
      + #13 + '       WHEN ''05'' THEN ''4'' WHEN ''05-1'' THEN ''4''  END CCD,  '
      + #13 + '       SUM(ADJMT_AMT) GIFT_SUM'
      + #13 + ' FROM GBYRADJT_MGIFT A,GBYFAMLLY B  '
      + #13 + ' WHERE A.ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + ' AND A.ID = ' + QuotedStr(s_id) + ' '
      + #13 + ' AND GIFT_CLS NOT IN (''20'') '
      + #13 + ' AND A.ADJMT_YR = B.YEAR AND A.ID = B.ID AND A.SSN = B.SSN '
      + #13 + 'GROUP BY A.ADJMT_YR, A.ID, A.SSN, B.NM,A.GIFT_CLS,'
      + #13 + 'case when isnull(A.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when A.REPORT_YN ='''' then  ''N'' else  A.REPORT_YN end  ,  B.FAMLY_CD) AA '
      + #13 + '      GROUP BY AA.ID, AA.ADJMT_YR,  AA.SSN, AA.NM,  AA.CCD ,  AA.REPORT_YN'
      + #13 + 'ORDER BY REPORT_YN DESC';
{ 필요없넹..
   // 기부금 total금액
   // (기부정치자금에 대하여 제외한 나머지 금액을 합산하되, 기부정치자금이 10만원 이상일경우 10만원을 초과하는 금액은 법정전액으로 합산..하기로함.)
   aqGIV.SQL.Text := 'SELECT AA.ID, AA.ADJMT_YR, '
      + #13 + 'case when isnull(AA.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '     when AA.REPORT_YN ='''' then  ''N'' else  AA.REPORT_YN end REPORT_YN ,'
      + #13 + '   SUM(AA.GIFT_SUM) AS GIFT_SUM FROM '
      + #13 + ' (SELECT ID, ADJMT_YR, REPORT_YN, GIFT_CLS, '
      + #13 + ' CASE WHEN SUM(ADJMT_AMT) > 100000 THEN  SUM(ADJMT_AMT) - 100000 '
      + #13 + '      ELSE SUM(ADJMT_AMT) END GIFT_SUM FROM GBYRADJT_MGIFT '
      + #13 + ' WHERE ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + ' AND ID = ' + QuotedStr(s_id) + ' '
      + #13 + ' AND GIFT_CLS = ''20'' '
      + #13 + ' GROUP BY ID, ADJMT_YR, REPORT_YN, GIFT_CLS '
      + #13 + ' UNION ALL '
      + #13 + ' SELECT ID, ADJMT_YR, REPORT_YN, GIFT_CLS, SUM(ADJMT_AMT) GIFT_SUM FROM GBYRADJT_MGIFT '
      + #13 + ' WHERE ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + ' AND ID = ' + QuotedStr(s_id) + ' '
      + #13 + ' AND GIFT_CLS NOT IN (''20'') '
      + #13 + ' GROUP BY ID, ADJMT_YR, REPORT_YN, GIFT_CLS) AA '
      + #13 + ' GROUP BY AA.ID, AA.ADJMT_YR,'
      + #13 + '    case when isnull(AA.REPORT_YN,''N'')=''N'' then ''N'''
      + #13 + '         when AA.REPORT_YN ='''' then  ''N'' else  AA.REPORT_YN end  '
      + #13 + 'ORDER BY REPORT_YN DESC';
필요없넹..}
{////2009년까지 사용본
   // 기부금 Total 금액
   // (기부정치자금에 대하여 제외한 나머지 금액을 합산하되, 기부정치자금이 10만원 이상일경우 10만원을 초과하는 금액은 법정전액으로 합산..하기로함.)
   // 2009.02.18 김준열.....국세청 오류검증에 걸림 방지용....!!
   aq61.SQL.Text := 'SELECT AA.ID, AA.ADJMT_YR, AA.REPORT_YN, SUM(AA.GIFT_SUM) AS GIFT_SUM FROM '
      + #13 + ' (SELECT ID, ADJMT_YR, REPORT_YN, GIFT_CLS, '
      + #13 + ' CASE WHEN SUM(ADJMT_AMT) > 100000 THEN  SUM(ADJMT_AMT) - 100000 '
      + #13 + '      ELSE SUM(ADJMT_AMT) END GIFT_SUM FROM GBYRADJT_MGIFT '
      + #13 + ' WHERE ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + ' AND ID = ' + QuotedStr(s_id) + ' '
      + #13 + ' AND GIFT_CLS = ''20'' '
      + #13 + ' GROUP BY ID, ADJMT_YR, REPORT_YN, GIFT_CLS '
      + #13 + ' UNION ALL '
      + #13 + ' SELECT ID, ADJMT_YR, REPORT_YN, GIFT_CLS, SUM(ADJMT_AMT) GIFT_SUM FROM GBYRADJT_MGIFT '
      + #13 + ' WHERE ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + ' AND ID = ' + QuotedStr(s_id) + ' '
      + #13 + ' AND GIFT_CLS NOT IN (''20'') '
      + #13 + ' GROUP BY ID, ADJMT_YR, REPORT_YN, GIFT_CLS) AA '
      + #13 + ' GROUP BY AA.ID, AA.ADJMT_YR, AA.REPORT_YN '
      + #13 + 'ORDER BY REPORT_YN DESC';
////2009년까지 사용본}

   // 부녀자공제
     {보험료 공제 추가 : 2008년도 연말정산시 기본내역과 가족별 상세내역의 금액이 맞아떨어져야 오류검증에서 걸리지 않음}
     {본인 보험료 공제 = 보장성보험 + 고용보험료 + 건강보험료}
   aqGBYRAD.SQL.Text := 'SELECT ID, NM, SSN, ISNULL(CAREINS_AMT, 0) CAREINS_AMT, ISNULL(EMP_AMT, 0) EMP_AMT, CASE WHEN CONVERT(CHAR(1),WOMAN_CHK) = ''1'' THEN ''1'' ELSE '' '' END G6 FROM GBYRADJMT'
      + #13 + 'WHERE ADJMT_DT LIKE ' + QuotedStr(Trim(ADJ_YEAR) + '%')  + ' '
      + #13 + '  AND ID = ' + QuotedStr(s_id) + ' ';

   // 지정기부금 15%에 합산할 노동조합비, 노조기금을 가져오기 위함.
   aqGBMO.SQL.Text := 'SELECT ID, SUM(ISNULL(UNFEE_DED,0) + ISNULL(CON_TRT_ALW,0)) AS UNFEE_DED FROM GBMOSALT'
      + #13 + 'WHERE ID = ' + QuotedStr(s_id) + ' '
      + #13 + '  AND PY_DT LIKE ' + QuotedStr(Trim(ADJ_YEAR) + '%')  + ' '
      + #13 + 'GROUP BY ID ';

   // 종전근무지의 건강보험, 고용보험료를 가져오기 위함..
   aqGBYCOMP.SQL.Text := 'SELECT ID, SUM(HALT_SUM + EMPY_SUM) AS HEALTH_ALW  FROM GBYRADJT_COMP'
      + #13 + 'WHERE ADJMT_YR = ' + QuotedStr(ADJ_YEAR) + ' '
      + #13 + '  AND ID = ' + QuotedStr(s_id) + ' '
      + #13 + 'GROUP BY ID ';



   aq01.Open;                                     // 본인 및 가족정보
   aq00.Open;
   aq10.Open;
   aq20.Open;
   aq30.Open;
   aq40.Open;
   aq61.Open;
   aqGBYRAD.Open;
   aqGBMO.Open;
   aqGBYCOMP.Open;
//   aqGIV.Open;

   // 본인
   if not aq01.Eof then
   begin
      tmp0_Y1 := '0'; // 본인보험료에 대하여 중간정사자의 경우는 입력되지 않기때문에 초기화 해준다.
      tmp0_N1 := '0'; // 본인보험료에 대하여 중간정사자의 경우는 입력되지 않기때문에 초기화 해준다.
//2010.01.26-start
      tmp44_Y1:= '0' ;//국세청 등록 기부금
//2010.01.26-end

      tmp4_N1 := '0'; // 기부금 초기화..
      Temp_String := '';
      Temp_String := Format('%1s', ['E'])
         + Format('%2s', ['20'])
         + Format('%-3s', [Trim(t_OFFICE)])
      + Replace(Format('%6s', [FloatToStr(ALL_CNT)]), ' ', '0')
      + Format('%10s', [t_ACCOUNT])
         + Format('%13s', [Query1.FieldByName('SSN').AsString]);
      if not aq10.Eof then
      begin
         // 보험료 본인(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y1 := '';
            tmp0_Y1 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y1 := '0';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 본인(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y1 := '';
            tmp1_Y1 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y1 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 본인(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y1 := '';
            tmp2_Y1 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y1 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 본인(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y1 := '';
            tmp3_Y1 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y1 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 본인(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y1 := '';
            tmp4_Y1 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y1 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금본인-start 기부금 본인이 왜 없지?--??
      if not aq61.Eof then
      begin
         // 기부금 본인(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y1 := '';
            tmp44_Y1 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y1 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금 본인 -end
      if not aq10.Eof then
      begin
         // 보험료 본인(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_N1 := '';
            tmp0_N1 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger);
            aq10.Next;
         end
         else
         begin
            tmp0_N1 := '0';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 본인(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N1 := '';
            tmp1_N1 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N1 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 본인(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N1 := '';
            tmp2_N1 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N1 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 본인(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N1 := '';
            tmp3_N1 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N1 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq61.Eof then
      begin
         // 기부금 본인(국세청자료구분 N)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N1 := '0';
            tmp4_N1 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N1 := '0';                        //Values.fieldby        '100';
         end;
      end;

      //7.관계 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('CCD').AsString]);

     //8.내외국인 구분코드 x(1)
      // R0161(신중호) : 외국인 적용 9번     //2010.01.26 P4014추가
      if (Query1.FieldByName('ID').AsString = 'R0161') or (Query1.FieldByName('ID').AsString = 'P4014') then
      begin
         Temp_String := Temp_String + Format('%1s', ['9']);
      end
      else
      begin
         Temp_String := Temp_String + Format('%1s', ['1']);
      end;

     //9.성명 x(20)
      Temp_String := Temp_String + Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ');
     //10.주민등록번호 x(13)
      Temp_String := Temp_String + Format('%13s', [aq01.FieldByName('SSN').AsString]);
     //11.기본공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G1').AsString]); // 기본공제 1
     //12.장애인공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G2').AsString]); // 장애인공제 1
     //13.자녀양육공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G3').AsString]); // 자녀양육비공제 1
      //14.부녀자공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aqGBYRAD.FieldByName('G6').AsString]); // 부녀자공제 1
      //15.경로우대공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 1

{//2010.01.26 2009년 다자녀추가공제까지 사용 -2010.없어짐
     if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 1
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp_String := Temp_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
//2010.01.26 2009년 다자녀추가공제까지 사용 -2010.없어짐}

      //16.출산입양공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 출산입양공제
      //17.보혐료 본인(국세청자료구분 Y)    9(10)
      Temp_String := Temp_String + Replace(Format('%10s',
                    [IntToStr(StrToInt(tmp0_Y1) + aqGBYRAD.FieldByName('CAREINS_AMT').AsInteger + aqGBYRAD.FieldByName('EMP_AMT').AsInteger
                     + aqGBYCOMP.FieldByName('HEALTH_ALW').AsInteger)]), ' ', '0');  // 보혐료 본인(국세청자료구분 Y)
      //18.의료비 본인(국세청자료구분 Y)  9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp1_Y1]), ' ', '0');  // 의료비 본인(국세청자료구분 Y)
      //19.교육비 본인(국세청자료구분 Y)  9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp2_Y1]), ' ', '0');  // 교육비 본인(국세청자료구분 Y)
      //20.신용카드 본인(국세청자료구분 Y) 9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp3_Y1]), ' ', '0');  // 신용카드 본인(국세청자료구분 Y)
      //21.현금영수증 본인(국세청자료구분 Y) 9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp4_Y1]), ' ', '0');  // 현금영수증 본인(국세청자료구분 Y)
      //22.기부금 본인(국세청자료구분 Y) 9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp44_Y1]), ' ', '0');  //기부금 본인(국세청자료구분 Y)

      //23.보혐료 본인(국세청자료구분 N)    9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp0_N1]), ' ', '0');  // 보혐료 본인(국세청자료구분 N)
      //24.의료비  본인(국세청자료구분 N)    9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp1_N1]), ' ', '0');  // 의료비 본인(국세청자료구분 N
      //25.교육비   본인(국세청자료구분 N)    9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp2_N1]), ' ', '0');  // 교육비 본인(국세청자료구분 N)
      //26.신용카드   본인(국세청자료구분 N)    9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [tmp3_N1]), ' ', '0');  // 신용카드 본인(국세청자료구분 N)
      //26.기부금 본인(국세청자료구분 N)   9(10)
      Temp_String := Temp_String + Replace(Format('%10s',
                    [IntToStr(StrToInt(tmp4_N1) + aqGBMO.FieldByName('UNFEE_DED').AsInteger)]), ' ', '0');  // 기부금 본인(국세청자료구분 N)

      aq01.Next;
   end;

   // 가족 1
   if not aq01.Eof then
   begin
      if not aq10.Eof then
      begin
         // 보험료 가족 1(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y2 := '';
            tmp0_Y2 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y2 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 1(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y2 := '';
            tmp1_Y2 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y2 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 1(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y2 := '';
            tmp2_Y2 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y2 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 1(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y2 := '';
            tmp3_Y2 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y2 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 1(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y2 := '';
            tmp4_Y2 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y2 := '';                        //Values.fieldby        '100';
         end;
      end;

///2010.01.26 기부금가족1-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y2 := '';
            tmp44_Y2 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y2 := '';
         end;
      end;
///2010.01.26 기부금 가족 -end
      if not aq10.Eof then
      begin
         // 보험료 가족 1(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N2 := '';
            tmp0_N2 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N2 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 1(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N2 := '';
            tmp1_N2 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N2 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 1(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N2 := '';
            tmp2_N2 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N2 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 1(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N2 := '';
            tmp3_N2 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N2 := '';                        //Values.fieldby        '100';
         end;
      end;
///2009년 연말정산에 사용 2010.01.14-start
      if not aq61.Eof then
      begin
         // 기부금 가족 1(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N2 := '';
            tmp4_N2 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N2 := '';                        //Values.fieldby        '100';
         end;
      end;
 ///2009년 연말정산에 사용 2010.01.14-end
{///2009년까지 사용본      // 기부금 가족 1(국세청자료구분 N)
      tmp4_N2 := '';
///2009년까지 사용본  }

       //28.관계 x(1)
      Temp_String := Temp_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
       //29.내외국인 구분코드 x(1)
      Format('%1s', ['1']) +
        //30.성명 x(20)
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
        //31.주민등록번호 x(13)
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
        //32.기본공제 x(1)
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
       //33.장애인공제 x(1)
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
       //34.자녀양육공제 x(1)
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
       //35.부녀자공제 x(1)
      Format('%1s', ['']) + // 부녀자공제 2
       //36.경로우대공제 x(1)
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 2
{ ///2010.01.27 다자녀추가공제 2009년 삭제
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 2
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp_String := Temp_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
///2010.01.27 다자녀추가공제 2009년 삭제}

 //37.출산입양공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 출산입양공제 2
      Temp_String := Temp_String +
  //38.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y2]), ' ', '0') + // 보혐료 가족1(국세청자료구분 Y)
  //39.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y2]), ' ', '0') + // 의료비 가족1(국세청자료구분 Y)
 //40.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y2]), ' ', '0') + // 교육비 가족1(국세청자료구분 Y)
 //41.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y2]), ' ', '0') + // 신용카드 가족1(국세청자료구분 Y)
 //42.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y2]), ' ', '0') + // 현금영수증 가족1(국세청자료구분 Y)
  //43.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y2]), ' ', '0') +   // 기부금 가족1(국세청자료구분 Y)
  //44.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N2]), ' ', '0') + // 보혐료 가족1(국세청자료구분 N)
  //45.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N2]), ' ', '0') + // 의료비 가족1(국세청자료구분 N)
  //46.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N2]), ' ', '0') + // 교육비 가족1(국세청자료구분 N)
  //47.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N2]), ' ', '0') + // 신용카드 가족1(국세청자료구분 N)
  //48.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N2]), ' ', '0'); // 기부금 가족1(국세청자료구분 N)
      aq01.Next;
   end
   else
   begin
      tmp0_Y2 := ' ';
      tmp1_Y2 := ' ';
      tmp2_Y2 := ' ';
      tmp3_Y2 := ' ';
      tmp4_Y2 := ' ';
      tmp0_N2 := ' ';
      tmp1_N2 := ' ';
      tmp2_N2 := ' ';
      tmp3_N2 := ' ';
      tmp4_N2 := ' ';
      tmp44_Y2 :=' ';
//2010.01.26-start
      tmp44_Y2 :=' ';
//2010.01.26-end
      Temp_String := Temp_String +
      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
  //38.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y2]), ' ', '0') + // 보혐료 가족1(국세청자료구분 Y)
  //39.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y2]), ' ', '0') + // 의료비 가족1(국세청자료구분 Y)
 //40.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y2]), ' ', '0') + // 교육비 가족1(국세청자료구분 Y)
 //41.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y2]), ' ', '0') + // 신용카드 가족1(국세청자료구분 Y)
 //42.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y2]), ' ', '0') + // 현금영수증 가족1(국세청자료구분 Y)
  //43.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y2]), ' ', '0') +  // 기부금 가족1(국세청자료구분 Y)
  //44.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N2]), ' ', '0') + // 보혐료 가족1(국세청자료구분 N)
  //45.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N2]), ' ', '0') + // 의료비 가족1(국세청자료구분 N)
  //46.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N2]), ' ', '0') + // 교육비 가족1(국세청자료구분 N)
  //47.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N2]), ' ', '0') + // 신용카드 가족1(국세청자료구분 N)
  //48.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N2]), ' ', '0'); // 기부금 가족1(국세청자료구분 N)

{///2010.01.27
      Replace(Format('%10s', [tmp0_Y2]), ' ', '0') + // 보혐료 본인(국세청자료구분 Y)
      Replace(Format('%10s', [tmp1_Y2]), ' ', '0') + // 의료비 본인(국세청자료구분 Y)
      Replace(Format('%10s', [tmp2_Y2]), ' ', '0') + // 교육비 본인(국세청자료구분 Y)
      Replace(Format('%10s', [tmp3_Y2]), ' ', '0') + // 신용카드 본인(국세청자료구분 Y)
      Replace(Format('%10s', [tmp4_Y2]), ' ', '0') + // 현금영수증 본인(국세청자료구분 Y)
      Replace(Format('%10s', [tmp0_N2]), ' ', '0') + // 보혐료 본인(국세청자료구분 N)
      Replace(Format('%10s', [tmp1_N2]), ' ', '0') + // 의료비 본인(국세청자료구분 N)
      Replace(Format('%10s', [tmp2_N2]), ' ', '0') + // 교육비 본인(국세청자료구분 N)
      Replace(Format('%10s', [tmp3_N2]), ' ', '0') + // 신용카드 본인(국세청자료구분 N)
      Replace(Format('%10s', [tmp4_N2]), ' ', '0'); // 기부금 본인(국세청자료구분 N)
///2010.01.27}


      aq01.Next;
   end;


   // 가족 2
   if not aq01.Eof then
   begin
      if not aq10.Eof then
      begin
         // 보험료 가족 2(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y3 := '';
            tmp0_Y3 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y3 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 2(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y3 := '';
            tmp1_Y3 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y3 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 2(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y3 := '';
            tmp2_Y3 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y3 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 2(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y3 := '';
            tmp3_Y3 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y3 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 2(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y3 := '';
            tmp4_Y3 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y3 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금가족2-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y3 := '';
            tmp44_Y3 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y3 := '';
         end;
      end;
///2010.01.26 기부금 가족 2-end

      if not aq10.Eof then
      begin
         // 보험료 가족 2(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N3 := '';
            tmp0_N3 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N3 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 2(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N3 := '';
            tmp1_N3 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N3 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 2(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N3 := '';
            tmp2_N3 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N3 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 2(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N3 := '';
            tmp3_N3 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N3 := '';                        //Values.fieldby        '100';
         end;
      end;

///2009년 연말정산에 사용 2010.01.14-start
      if not aq61.Eof then
      begin
         // 기부금 가족 2(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N3 := '';
            tmp4_N3 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N3 := '';                        //Values.fieldby        '100';
         end;
      end;
///2009년 연말정산에 사용 2010.01.14-end

{///2009년까지 사용본      // 기부금 가족 3(국세청자료구분 N)
      tmp4_N3 := '';
///2009년까지 사용본}
         //49.관계 x(1)
      Temp_String := Temp_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
       //50.내외국인 구분코드 x(1)
      Format('%1s', ['1']) +
        //51.성명 x(20)
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
        //52.주민등록번호 x(13)
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
        //53.기본공제 x(1)
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
       //54.장애인공제 x(1)
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
       //55.자녀양육공제 x(1)
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
       //56.부녀자공제 x(1)
      Format('%1s', ['']) + // 부녀자공제 2
       //57.경로우대공제 x(1)
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 2
{ ///2010.01.27 다자녀추가공제 2009년 삭제
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 2
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp_String := Temp_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
///2010.01.27 다자녀추가공제 2009년 삭제}

 //58.출산입양공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 출산입양공제 2
      Temp_String := Temp_String +

  //59.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y3]), ' ', '0') + // 보혐료 가족2(국세청자료구분 Y)
  //60.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y3]), ' ', '0') + // 의료비 가족2(국세청자료구분 Y)
 //61.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y3]), ' ', '0') + // 교육비 가족2(국세청자료구분 Y)
 //62.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y3]), ' ', '0') + // 신용카드 가족2(국세청자료구분 Y)
 //63.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y3]), ' ', '0') + // 현금영수증 가족2(국세청자료구분 Y)
  //64.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y3]), ' ', '0') +  // 기부금 가족2(국세청자료구분 Y)
  //65.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N3]), ' ', '0') + // 보혐료 가족2(국세청자료구분 N)
  //66.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N3]), ' ', '0') + // 의료비 가족2(국세청자료구분 N)
  //67.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N3]), ' ', '0') + // 교육비 가족2(국세청자료구분 N)
  //68.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N3]), ' ', '0') + // 신용카드 가족2(국세청자료구분 N)
  //69.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N3]), ' ', '0'); // 기부금 가족2(국세청자료구분 N)
      aq01.Next;
   end
   else
   begin
      tmp0_Y3 := ' ';
      tmp1_Y3 := ' ';
      tmp2_Y3 := ' ';
      tmp3_Y3 := ' ';
      tmp4_Y3 := ' ';
      tmp0_N3 := ' ';
      tmp1_N3 := ' ';
      tmp2_N3 := ' ';
      tmp3_N3 := ' ';
      tmp4_N3 := ' ';
      //2010.01.26
      tmp44_Y3 := '';
      //2010.01.26
     Temp_String := Temp_String +
      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
  //59.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y3]), ' ', '0') + // 보혐료 가족2(국세청자료구분 Y)
  //60.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y3]), ' ', '0') + // 의료비 가족2(국세청자료구분 Y)
 //61.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y3]), ' ', '0') + // 교육비 가족2(국세청자료구분 Y)
 //62.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y3]), ' ', '0') + // 신용카드 가족2(국세청자료구분 Y)
 //63.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y3]), ' ', '0') + // 현금영수증 가족2(국세청자료구분 Y)
  //64.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y3]), ' ', '0') +    // 기부금 가족2(국세청자료구분 Y)
  //65.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N3]), ' ', '0') + // 보혐료 가족2(국세청자료구분 N)
  //66.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N3]), ' ', '0') + // 의료비 가족2(국세청자료구분 N)
  //67.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N3]), ' ', '0') + // 교육비 가족2(국세청자료구분 N)
  //68.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N3]), ' ', '0') + // 신용카드 가족2(국세청자료구분 N)
  //69.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N3]), ' ', '0'); // 기부금 가족2(국세청자료구분 N)      aq01.Next;
   end;


   // 가족 3
   if not aq01.Eof then
   begin
      if not aq10.Eof then
      begin
         // 보험료 가족 3(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y4 := '';
            tmp0_Y4 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y4 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 3(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y4 := '';
            tmp1_Y4 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y4 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 3(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y4 := '';
            tmp2_Y4 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y4 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 3(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y4 := '';
            tmp3_Y4 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y4 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 3(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y4 := '';
            tmp4_Y4 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y4 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금가족3-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y4 := '';
            tmp44_Y4 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y4 := '';
         end;
      end;
///2010.01.26 기부금 가족 3-end
      if not aq10.Eof then
      begin
         // 보험료 가족 3(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N4 := '';
            tmp0_N4 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N4 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 3(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N4 := '';
            tmp1_N4 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N4 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 3(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N4 := '';
            tmp2_N4 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N4 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 3(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N4 := '';
            tmp3_N4 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N4 := '';                        //Values.fieldby        '100';
         end;
      end;

///2009년 연말정산에 사용 2010.01.14-start
      if not aq61.Eof then
      begin
         // 기부금 가족 3(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N4 := '';
            tmp4_N4 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N4 := '';                        //Values.fieldby        '100';
         end;
      end;
///2009년 연말정산에 사용 2010.01.14-end

{///2009년까지 사용본      // 기부금 가족 3(국세청자료구분 N)
      tmp4_N4 := '';
///2009년까지 사용본 }
     //49.관계 x(1)
      Temp_String := Temp_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
       //50.내외국인 구분코드 x(1)
      Format('%1s', ['1']) +
        //51.성명 x(20)
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
        //52.주민등록번호 x(13)
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
        //53.기본공제 x(1)
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
       //54.장애인공제 x(1)
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
       //55.자녀양육공제 x(1)
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
       //56.부녀자공제 x(1)
      Format('%1s', ['']) + // 부녀자공제 2
       //57.경로우대공제 x(1)
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 2
{ ///2010.01.27 다자녀추가공제 2009년 삭제
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 2
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp_String := Temp_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
///2010.01.27 다자녀추가공제 2009년 삭제}

 //58.출산입양공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 출산입양공제 2
      Temp_String := Temp_String +

  //59.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y4]), ' ', '0') + // 보혐료 가족3(국세청자료구분 Y)
  //60.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y4]), ' ', '0') + // 의료비 가족3(국세청자료구분 Y)
 //61.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y4]), ' ', '0') + // 교육비 가족3(국세청자료구분 Y)
 //62.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y4]), ' ', '0') + // 신용카드 가족3(국세청자료구분 Y)
 //63.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y4]), ' ', '0') + // 현금영수증 가족3(국세청자료구분 Y)
  //64.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y4]), ' ', '0') +  // 기부금 가족3(국세청자료구분 Y)
  //65.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N4]), ' ', '0') + // 보혐료 가족3(국세청자료구분 N)
  //66.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N4]), ' ', '0') + // 의료비 가족3(국세청자료구분 N)
  //67.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N4]), ' ', '0') + // 교육비 가족3(국세청자료구분 N)
  //68.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N4]), ' ', '0') + // 신용카드 가족3(국세청자료구분 N)
  //69.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N4]), ' ', '0'); // 기부금 가족3(국세청자료구분 N)
    aq01.Next;
   end
   else
   begin
      tmp0_Y4 := ' ';
      tmp1_Y4 := ' ';
      tmp2_Y4 := ' ';
      tmp3_Y4 := ' ';
      tmp4_Y4 := ' ';
      tmp0_N4 := ' ';
      tmp1_N4 := ' ';
      tmp2_N4 := ' ';
      tmp3_N4 := ' ';
      tmp4_N4 := ' ';
///2010.01.26
      tmp44_Y4 := '';
///2010.01.26
     Temp_String := Temp_String +
      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
  //59.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y4]), ' ', '0') + // 보혐료 가족3(국세청자료구분 Y)
  //60.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y4]), ' ', '0') + // 의료비 가족3(국세청자료구분 Y)
 //61.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y4]), ' ', '0') + // 교육비 가족3(국세청자료구분 Y)
 //62.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y4]), ' ', '0') + // 신용카드 가족3(국세청자료구분 Y)
 //63.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y4]), ' ', '0') + // 현금영수증 가족3(국세청자료구분 Y)
  //64.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y4]), ' ', '0') +    // 기부금 가족3(국세청자료구분 Y)
  //65.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N4]), ' ', '0') + // 보혐료 가족3(국세청자료구분 N)
  //66.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N4]), ' ', '0') + // 의료비 가족3(국세청자료구분 N)
  //67.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N4]), ' ', '0') + // 교육비 가족3(국세청자료구분 N)
  //68.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N4]), ' ', '0') + // 신용카드 가족3(국세청자료구분 N)
  //69.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N4]), ' ', '0'); // 기부금 가족3(국세청자료구분 N)      aq01.Next;
      aq01.Next;
   end;


   // 가족 4
   if not aq01.Eof then
   begin
      if not aq10.Eof then
      begin
         // 보험료 가족 4(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y5 := '';
            tmp0_Y5 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y5 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 4(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y5 := '';
            tmp1_Y5 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y5 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 4(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y5 := '';
            tmp2_Y5 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y5 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 4(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y5 := '';
            tmp3_Y5 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y5 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 4(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y5 := '';
            tmp4_Y5 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y5 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금가족4-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y5 := '';
            tmp44_Y5 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y5 := '';
         end;
      end;
///2010.01.26 기부금 가족4 -end
      if not aq10.Eof then
      begin
         // 보험료 가족 4(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N5 := '';
            tmp0_N5 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N5 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 4(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N5 := '';
            tmp1_N5 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N5 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 4(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N5 := '';
            tmp2_N5 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N5 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 4(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N5 := '';
            tmp3_N5 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N5 := '';                        //Values.fieldby        '100';
         end;
      end;

///2009년 연말정산에 사용 2010.01.14-start
      if not aq61.Eof then
      begin
         // 기부금 가족 4(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N5 := '';
            tmp4_N5 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N5 := '';                        //Values.fieldby        '100';
         end;
      end;
///2009년 연말정산에 사용 2010.01.14-end

{///2009년까지 사용본      // 기부금 가족 4(국세청자료구분 N)
      tmp4_N5 := '';
///2009년까지 사용본}

         //70.관계 x(1)
      Temp_String := Temp_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
       //71.내외국인 구분코드 x(1)
      Format('%1s', ['1']) +
        //72.성명 x(20)
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
        //73.주민등록번호 x(13)
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
        //74.기본공제 x(1)
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
       //75.장애인공제 x(1)
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
       //76.자녀양육공제 x(1)
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
       //77.부녀자공제 x(1)
      Format('%1s', ['']) + // 부녀자공제 2
       //78.경로우대공제 x(1)
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 2
{ ///2010.01.27 다자녀추가공제 2009년 삭제
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 2
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp_String := Temp_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
///2010.01.27 다자녀추가공제 2009년 삭제}

 //79.출산입양공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 출산입양공제 2
      Temp_String := Temp_String +

  //80.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y5]), ' ', '0') + // 보혐료 가족4(국세청자료구분 Y)
  //81.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y5]), ' ', '0') + // 의료비 가족4(국세청자료구분 Y)
 //82.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y5]), ' ', '0') + // 교육비 가족4(국세청자료구분 Y)
 //83.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y5]), ' ', '0') + // 신용카드 가족4(국세청자료구분 Y)
 //84.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y5]), ' ', '0') + // 현금영수증 가족4(국세청자료구분 Y)
  //85.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y5]), ' ', '0') +  // 기부금 가족4(국세청자료구분 Y)
  //86.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N5]), ' ', '0') + // 보혐료 가족4(국세청자료구분 N)
  //87.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N5]), ' ', '0') + // 의료비 가족4(국세청자료구분 N)
  //88.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N5]), ' ', '0') + // 교육비 가족4(국세청자료구분 N)
  //89.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N5]), ' ', '0') + // 신용카드 가족4(국세청자료구분 N)
  //90.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N5]), ' ', '0'); // 기부금 가족4(국세청자료구분 N)
      aq01.Next;
   end
   else
   begin
      tmp0_Y5 := ' ';
      tmp1_Y5 := ' ';
      tmp2_Y5 := ' ';
      tmp3_Y5 := ' ';
      tmp4_Y5 := ' ';
      tmp0_N5 := ' ';
      tmp1_N5 := ' ';
      tmp2_N5 := ' ';
      tmp3_N5 := ' ';
      tmp4_N5 := ' ';
///2010.01.26
      tmp44_Y5 := '';
//2010.01.26
     Temp_String := Temp_String +
      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
  //80.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y5]), ' ', '0') + // 보혐료 가족4(국세청자료구분 Y)
  //81.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y5]), ' ', '0') + // 의료비 가족4(국세청자료구분 Y)
 //82.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y5]), ' ', '0') + // 교육비 가족4(국세청자료구분 Y)
 //83.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y5]), ' ', '0') + // 신용카드 가족4(국세청자료구분 Y)
 //84.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y5]), ' ', '0') + // 현금영수증 가족4(국세청자료구분 Y)
  //85.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y5]), ' ', '0') +    // 기부금 가족4(국세청자료구분 Y)
  //86.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N5]), ' ', '0') + // 보혐료 가족4(국세청자료구분 N)
  //87.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N5]), ' ', '0') + // 의료비 가족4(국세청자료구분 N)
  //88.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N5]), ' ', '0') + // 교육비 가족4(국세청자료구분 N)
  //89.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N5]), ' ', '0') + // 신용카드 가족4(국세청자료구분 N)
  //90.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N5]), ' ', '0'); // 기부금 가족4(국세청자료구분 N)
       aq01.Next;
   end;


   // 가족 5
   if not aq01.Eof then
   begin
      Temp1_String := '';
      Temp1_String := Format('%1s', ['E'])
         + Format('%2s', ['20'])
         + Format('%-3s', [Trim(t_OFFICE)])
      + Replace(Format('%6s', [FloatToStr(ALL_CNT)]), ' ', '0')
      + Format('%10s', [t_ACCOUNT])
         + Format('%13s', [Query1.FieldByName('SSN').AsString]);
      if not aq10.Eof then
      begin
         // 보험료 가족 5(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y6 := '';
            tmp0_Y6 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y6 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 5(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y6 := '';
            tmp1_Y6 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y6 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 5(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y6 := '';
            tmp2_Y6 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y6 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 5(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y6 := '';
            tmp3_Y6 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y6 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 5(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y6 := '';
            tmp4_Y6 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y6 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금가족5-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y6 := '';
            tmp44_Y6 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y6 := '';
         end;
      end;
///2010.01.26 기부금 가족5 -end
      if not aq10.Eof then
      begin
         // 보험료 가족 5(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N6 := '';
            tmp0_N6 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N6 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 5(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N6 := '';
            tmp1_N6 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N6 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 5(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N6 := '';
            tmp2_N6 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N6 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 5(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N6 := '';
            tmp3_N6 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N6 := '';                        //Values.fieldby        '100';
         end;
      end;

///2009년 연말정산에 사용 2010.01.14-start
      if not aq61.Eof then
      begin
         // 기부금 가족 5(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N6 := '';
            tmp4_N6 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N6 := '';                        //Values.fieldby        '100';
         end;
      end;
///2009년 연말정산에 사용 2010.01.14-end

{///2009년까지 사용본      // 기부금 가족 5(국세청자료구분 N)
      tmp4_N6 := '';
///2009년까지 사용본}

         //91.관계 x(1)
      Temp_String := Temp_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
       //92.내외국인 구분코드 x(1)
      Format('%1s', ['1']) +
        //93.성명 x(20)
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
        //94.주민등록번호 x(13)
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
        //95.기본공제 x(1)
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
       //96.장애인공제 x(1)
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
       //97.자녀양육공제 x(1)
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
       //98.부녀자공제 x(1)
      Format('%1s', ['']) + // 부녀자공제 2
       //99.경로우대공제 x(1)
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 2
{ ///2010.01.27 다자녀추가공제 2009년 삭제
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 2
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp_String := Temp_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
///2010.01.27 다자녀추가공제 2009년 삭제}

 //100.출산입양공제 x(1)
      Temp_String := Temp_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 출산입양공제 2
      Temp_String := Temp_String +

  //101.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y6]), ' ', '0') + // 보혐료 가족5(국세청자료구분 Y)
  //102.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y6]), ' ', '0') + // 의료비 가족5(국세청자료구분 Y)
 //103.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y6]), ' ', '0') + // 교육비 가족5(국세청자료구분 Y)
 //104.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y6]), ' ', '0') + // 신용카드 가족5(국세청자료구분 Y)
 //105.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y6]), ' ', '0') + // 현금영수증 가족5(국세청자료구분 Y)
  //106.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y6]), ' ', '0') +  // 기부금 가족5(국세청자료구분 Y)
  //107.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N6]), ' ', '0') + // 보혐료 가족5(국세청자료구분 N)
  //108.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N6]), ' ', '0') + // 의료비 가족5(국세청자료구분 N)
  //109.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N6]), ' ', '0') + // 교육비 가족5(국세청자료구분 N)
  //109.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N6]), ' ', '0') + // 신용카드 가족5(국세청자료구분 N)
  //110.기부금 (국세청자료구분 N)   9(10)
      Replace(Format('%10s', [tmp4_N6]), ' ', '0'); // 기부금 가족5(국세청자료구분 N)
      aq01.Next;
      end
   else
   begin
      Temp1_String := '';
      Temp1_String := Format('%1s', ['E'])
         + Format('%2s', ['20'])
         + Format('%-3s', [Trim(t_OFFICE)])
      + Replace(Format('%6s', [FloatToStr(ALL_CNT)]), ' ', '0')
      + Format('%10s', [t_ACCOUNT])
         + Format('%13s', [Query1.FieldByName('SSN').AsString]);
      tmp0_Y6 := ' ';
      tmp1_Y6 := ' ';
      tmp2_Y6 := ' ';
      tmp3_Y6 := ' ';
      tmp4_Y6 := ' ';
      tmp0_N6 := ' ';
      tmp1_N6 := ' ';
      tmp2_N6 := ' ';
      tmp3_N6 := ' ';
      tmp4_N6 := ' ';
////2010.01.26
      tmp44_Y6 := '';
//2010.01.26
      Temp1_String := Temp1_String +

  //101.보혐료 (국세청자료구분 Y)    9(10)
      Replace(Format('%10s', [tmp0_Y6]), ' ', '0') + // 보혐료 가족5(국세청자료구분 Y)
  //102.의료비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp1_Y6]), ' ', '0') + // 의료비 가족5(국세청자료구분 Y)
 //103.교육비(국세청자료구분 Y)  9(10)
      Replace(Format('%10s', [tmp2_Y6]), ' ', '0') + // 교육비 가족5(국세청자료구분 Y)
 //104.신용카드 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp3_Y6]), ' ', '0') + // 신용카드 가족5(국세청자료구분 Y)
 //105.현금영수증 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp4_Y6]), ' ', '0') + // 현금영수증 가족5(국세청자료구분 Y)
  //106.기부금 (국세청자료구분 Y) 9(10)
      Replace(Format('%10s', [tmp44_Y6]), ' ', '0') +  // 기부금 가족5(국세청자료구분 Y)
  //107.보혐료 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp0_N6]), ' ', '0') + // 보혐료 가족5(국세청자료구분 N)
  //108.의료비 (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp1_N6]), ' ', '0') + // 의료비 가족5(국세청자료구분 N)
  //109.교육비   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp2_N6]), ' ', '0') + // 교육비 가족5(국세청자료구분 N)
  //110.신용카드   (국세청자료구분 N)    9(10)
      Replace(Format('%10s', [tmp3_N6]), ' ', '0')+// 신용카드 가족5(국세청자료구분 N)
  //111.기부금 (국세청자료구분 N)   9(10)
       Replace(Format('%10s', [tmp4_N6]), ' ', '0');   // 기부금 가족5(국세청자료구분 N)

      aq01.Next;
   end;


   // 가족 6
   if not aq01.Eof then
   begin
      if not aq10.Eof then
      begin
         // 보험료 가족 6(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y7 := '';
            tmp0_Y7 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y7 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 6(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y7 := '';
            tmp1_Y7 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y7 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 6(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y7 := '';
            tmp2_Y7 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y7 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 6(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y7 := '';
            tmp3_Y7 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y7 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 6(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y7 := '';
            tmp4_Y7 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y7 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금가족6-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y7 := '';
            tmp44_Y7 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y7 := '';
         end;
      end;
///2010.01.26 기부금 가족6 -end
      if not aq10.Eof then
      begin
         // 보험료 가족 6(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N7 := '';
            tmp0_N7 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N7 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 6(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N7 := '';
            tmp1_N7 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N7 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 6(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N7 := '';
            tmp2_N7 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N7 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 6(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N7 := '';
            tmp3_N7 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N7 := '';                        //Values.fieldby        '100';
         end;
      end;

///2009년 연말정산에 사용 2010.01.14-start
      if not aq61.Eof then
      begin
         // 기부금 가족 6(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N7 := '';
            tmp4_N7 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            //               tmp0_Y1.Caption := FormatFloat('#,0', aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N7 := '';                        //Values.fieldby        '100';
         end;
      end;
///2009년 연말정산에 사용 2010.01.14-end

{///2009년까지 사용본      // 기부금 가족 6(국세청자료구분 N)
      tmp4_N7 := '';
///2009년까지 사용본}

      Temp1_String := Temp1_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
      Format('%1s', ['1']) +
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
      Format('%1s', ['']) + // 부녀자공제 7
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 7
 { 2010.01.27 2009년까지 사용본
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp1_String := Temp1_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 1
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp1_String := Temp1_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
2010.01.27 2009년까지 사용본}
      Temp1_String := Temp1_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 다자녀추가공제 1
      Temp1_String := Temp1_String +
      Replace(Format('%10s', [tmp0_Y7]), ' ', '0') + // 보혐료 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp1_Y7]), ' ', '0') + // 의료비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp2_Y7]), ' ', '0') + // 교육비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp3_Y7]), ' ', '0') + // 신용카드 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp4_Y7]), ' ', '0') + // 현금영수증 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp44_Y7]), ' ', '0') +  // 기부금 가족6(국세청자료구분 Y)

      Replace(Format('%10s', [tmp0_N7]), ' ', '0') + // 보혐료 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp1_N7]), ' ', '0') + // 의료비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp2_N7]), ' ', '0') + // 교육비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp3_N7]), ' ', '0') + // 신용카드 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp4_N7]), ' ', '0'); // 기부금 가족5(국세청자료구분 N)

      aq01.Next;
   end
   else
   begin
      tmp0_Y7 := ' ';
      tmp1_Y7 := ' ';
      tmp2_Y7 := ' ';
      tmp3_Y7 := ' ';
      tmp4_Y7 := ' ';
      tmp0_N7 := ' ';
      tmp1_N7 := ' ';
      tmp2_N7 := ' ';
      tmp3_N7 := ' ';
      tmp4_N7 := ' ';
///2010.01.26
      tmp44_Y7 := '';
///2010.01.26
      Temp1_String := Temp1_String +
      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
      Replace(Format('%10s', [tmp0_Y7]), ' ', '0') + // 보혐료 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp1_Y7]), ' ', '0') + // 의료비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp2_Y7]), ' ', '0') + // 교육비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp3_Y7]), ' ', '0') + // 신용카드 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp4_Y7]), ' ', '0') + // 현금영수증 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp44_Y7]), ' ', '0') +  // 기부금 가족6(국세청자료구분 Y)

      Replace(Format('%10s', [tmp0_N7]), ' ', '0') + // 보혐료 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp1_N7]), ' ', '0') + // 의료비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp2_N7]), ' ', '0') + // 교육비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp3_N7]), ' ', '0') + // 신용카드 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp4_N7]), ' ', '0'); // 기부금 가족5(국세청자료구분 N)

      aq01.Next;
   end;


   // 가족 7
   if not aq01.Eof then
   begin
      if not aq10.Eof then
      begin
         // 보험료 가족 7(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y8 := '';
            tmp0_Y8 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y8 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 7(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y8 := '';
            tmp1_Y8 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y8 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 7(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y8 := '';
            tmp2_Y8 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y8 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 7(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y8 := '';
            tmp3_Y8 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y8 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 7(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y8 := '';
            tmp4_Y8 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y8 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금가족7-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y8 := '';
            tmp44_Y8 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y8 := '';
         end;
      end;
///2010.01.26 기부금 가족 7-end
      if not aq10.Eof then
      begin
         // 보험료 가족 7(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N8 := '';
            tmp0_N8 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N8 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 7(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N8 := '';
            tmp1_N8 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N8 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 7(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N8 := '';
            tmp2_N8 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N8 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 7(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N8 := '';
            tmp3_N8 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N8 := '';                        //Values.fieldby        '100';
         end;
      end;

 ///2009년 연말정산에 사용 2010.01.14-start

      if not aq61.Eof then
      begin
         // 기부금 가족 7(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N8 := '';
            tmp4_N8 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N8 := '';                        //Values.fieldby        '100';
         end;
      end;
 ///2009년 연말정산에 사용 2010.01.14-end

{///2009년까지 사용본      // 기부금 가족 7(국세청자료구분 N)
      tmp4_N8 := '';
///2009년까지 사용본}

      Temp1_String := Temp1_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
      Format('%1s', ['1']) +
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
      Format('%1s', ['']) + // 부녀자공제 8
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 8
{2010.01.27 2009년까지 사용본
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp1_String := Temp1_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 1
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp1_String := Temp1_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
2010.01.27 2009년까지 사용본}

      Temp1_String := Temp1_String + Format('%1s', [aq01.FieldByName('G6').AsString]); //출산입양
      Temp1_String := Temp1_String +
      Replace(Format('%10s', [tmp0_Y8]), ' ', '0') + // 보혐료 가족7(국세청자료구분 Y)
      Replace(Format('%10s', [tmp1_Y8]), ' ', '0') + // 의료비 가족7(국세청자료구분 Y)
      Replace(Format('%10s', [tmp2_Y8]), ' ', '0') + // 교육비 가족7(국세청자료구분 Y)
      Replace(Format('%10s', [tmp3_Y8]), ' ', '0') + // 신용카드 가족7(국세청자료구분 Y)
      Replace(Format('%10s', [tmp4_Y8]), ' ', '0') + // 현금영수증 가족7(국세청자료구분 Y)
      Replace(Format('%10s', [tmp44_Y8]), ' ', '0') +  // 기부금 가족7(국세청자료구분 Y)

      Replace(Format('%10s', [tmp0_N8]), ' ', '0') + // 보혐료 가족7(국세청자료구분 N)
      Replace(Format('%10s', [tmp1_N8]), ' ', '0') + // 의료비 가족7(국세청자료구분 N)
      Replace(Format('%10s', [tmp2_N8]), ' ', '0') + // 교육비 가족7(국세청자료구분 N)
      Replace(Format('%10s', [tmp3_N8]), ' ', '0') + // 신용카드 가족7(국세청자료구분 N)
      Replace(Format('%10s', [tmp4_N8]), ' ', '0'); // 기부금 가족7(국세청자료구분 N)
      aq01.Next;
   end
   else
   begin
      tmp0_Y8 := ' ';
      tmp1_Y8 := ' ';
      tmp2_Y8 := ' ';
      tmp3_Y8 := ' ';
      tmp4_Y8 := ' ';
      tmp0_N8 := ' ';
      tmp1_N8 := ' ';
      tmp2_N8 := ' ';
      tmp3_N8 := ' ';
      tmp4_N8 := ' ';
///2010.01.26
      tmp44_Y8 := '';
//2010.01.26
      Temp1_String := Temp1_String +
      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
      Replace(Format('%10s', [tmp0_Y8]), ' ', '0') + // 보혐료 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp1_Y8]), ' ', '0') + // 의료비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp2_Y8]), ' ', '0') + // 교육비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp3_Y8]), ' ', '0') + // 신용카드 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp4_Y8]), ' ', '0') + // 현금영수증 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp44_Y8]), ' ', '0') +  // 기부금 가족6(국세청자료구분 Y)

      Replace(Format('%10s', [tmp0_N8]), ' ', '0') + // 보혐료 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp1_N8]), ' ', '0') + // 의료비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp2_N8]), ' ', '0') + // 교육비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp3_N8]), ' ', '0') + // 신용카드 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp4_N8]), ' ', '0'); // 기부금 가족5(국세청자료구분 N)      aq01.Next;
   end;


   // 가족 8
   if not aq01.Eof then
   begin
      if not aq10.Eof then
      begin
         // 보험료 가족 8(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp0_Y9 := '';
            tmp0_Y9 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_Y9 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 8(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp1_Y9 := '';
            tmp1_Y9 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_Y9 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 8(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp2_Y9 := '';
            tmp2_Y9 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_Y9 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 8(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp3_Y9 := '';
            tmp3_Y9 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_Y9 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq40.Eof then
      begin
         // 현금영수증 가족 8(국세청자료구분 Y)
         if (aq01.FieldByName('SSN').AsString = aq40.FieldByName('SSN').AsString) and (aq40.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp4_Y9 := '';
            tmp4_Y9 := intToStr(aq40.FieldByName('GBYRADJT_CARD').AsInteger); //Values.fieldby        '100';
            aq40.Next;
         end
         else
         begin
            tmp4_Y9 := '';                        //Values.fieldby        '100';
         end;
      end;
///2010.01.26 기부금가족8-start
      if not aq61.Eof then
      begin
         // 기부금 가족(국세청자료구분 Y)
         if (aq01.FieldByName('ID').AsString = aq61.FieldByName('ID').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'Y') then
         begin
            tmp44_Y9 := '';
            tmp44_Y9 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp44_Y9 := '';
         end;
      end;
///2010.01.26 기부금 가족 8-end
      if not aq10.Eof then
      begin
         // 보험료 가족 8(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq10.FieldByName('SSN').AsString) and (aq10.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp0_N9 := '';
            tmp0_N9 := intToStr(aq10.FieldByName('GBYRADJT_INSUR').AsInteger); //Values.fieldby        '100';
            aq10.Next;
         end
         else
         begin
            tmp0_N9 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq00.Eof then
      begin
         // 의료비 가족 8(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq00.FieldByName('SSN').AsString) and (aq00.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp1_N9 := '';
            tmp1_N9 := intToStr(aq00.FieldByName('ADJ_AMT_MEDI').AsInteger); //Values.fieldby        '100';
            aq00.Next;
         end
         else
         begin
            tmp1_N9 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq20.Eof then
      begin
         // 교육비 가족 8(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq20.FieldByName('SSN').AsString) and (aq20.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp2_N9 := '';
            tmp2_N9 := intToStr(aq20.FieldByName('GBYRADJT_EDUC').AsInteger); //Values.fieldby        '100';
            aq20.Next;
         end
         else
         begin
            tmp2_N9 := '';                        //Values.fieldby        '100';
         end;
      end;

      if not aq30.Eof then
      begin
         // 신용카드 가족 8(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq30.FieldByName('SSN').AsString) and (aq30.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp3_N9 := '';
            tmp3_N9 := intToStr(aq30.FieldByName('GBYRADJT_CARD').AsInteger-aq30.FieldByName('GBYRADJT_CARDDAMT').AsInteger); //Values.fieldby        '100';
            aq30.Next;
         end
         else
         begin
            tmp3_N9 := '';                        //Values.fieldby        '100';
         end;
      end;
 ///2009년 연말정산에 사용 2010.01.14-start
      if not aq61.Eof then
      begin
         // 기부금 가족 8(국세청자료구분 N)
         if (aq01.FieldByName('SSN').AsString = aq61.FieldByName('SSN').AsString) and (aq61.FieldByName('REPORT_YN').AsString = 'N') then
         begin
            tmp4_N9 := '';
            tmp4_N9 := intToStr(aq61.FieldByName('GIFT_SUM').AsInteger); //Values.fieldby        '100';
            aq61.Next;
         end
         else
         begin
            tmp4_N9 := '';                        //Values.fieldby        '100';
         end;
      end;
 ///2009년 연말정산에 사용 2010.01.14-end

{///2009년까지 사용본      // 기부금 가족 8(국세청자료구분 N)
      tmp4_N9 := '';
///2009년까지 사용본}

      Temp1_String := Temp1_String +
         Format('%1s', [aq01.FieldByName('CCD').AsString]) +
      Format('%1s', ['1']) +
         Replace(Format('%20s', [aq01.FieldByName('NM').AsString]), ' ', ' ') +
      Format('%13s', [aq01.FieldByName('SSN').AsString]) +
      Format('%1s', [aq01.FieldByName('G1').AsString]) +
      Format('%1s', [aq01.FieldByName('G2').AsString]) +
      Format('%1s', [aq01.FieldByName('G3').AsString]) +
      Format('%1s', ['']) + // 부녀자공제 9
      Format('%1s', [aq01.FieldByName('G4').AsString]); // 경로우대공제 9
{///2010.01.27 2009년도까지 사용본
      if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
      begin
         Temp1_String := Temp1_String + Format('%1s', [aq01.FieldByName('G5').AsString]); // 다자녀추가공제 1
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end
      else begin
         Temp1_String := Temp1_String + Format('%1s', ['']);
         // 2008-02-14 다자녀 추가공제 금액이 존재 할경우(즉 2명 이상일경우)에만 공제 인원에 1을 찍어주고....그렇지 않은경우는 공란
      end;
///2010.01.27 2009년도까지 사용본}
      Temp1_String := Temp1_String + Format('%1s', [aq01.FieldByName('G6').AsString]); // 자녀출산
      Temp1_String := Temp1_String +
      Replace(Format('%10s', [tmp0_Y9]), ' ', '0') + // 보혐료 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp1_Y9]), ' ', '0') + // 의료비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp2_Y9]), ' ', '0') + // 교육비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp3_Y9]), ' ', '0') + // 신용카드 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp4_Y9]), ' ', '0') + // 현금영수증 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp44_Y9]), ' ', '0') +  // 기부금 가족6(국세청자료구분 Y)

      Replace(Format('%10s', [tmp0_N9]), ' ', '0') + // 보혐료 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp1_N9]), ' ', '0') + // 의료비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp2_N9]), ' ', '0') + // 교육비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp3_N9]), ' ', '0') + // 신용카드 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp4_N9]), ' ', '0'); // 기부금 가족5(국세청자료구분 N)      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
      Replace(Format('%100s', [FloatToStr(0)]), ' ', '0');         ///*   법인세 결정세액 총계      9( 13) */
      aq01.Next;
   end
   else
   begin
      tmp0_Y9 := ' ';
      tmp1_Y9 := ' ';
      tmp2_Y9 := ' ';
      tmp3_Y9 := ' ';
      tmp4_Y9 := ' ';
      tmp0_N9 := ' ';
      tmp1_N9 := ' ';
      tmp2_N9 := ' ';
      tmp3_N9 := ' ';
      tmp4_N9 := ' ';
///2010.01.26
      tmp44_Y9 := '';
//2010.01.26
      Temp1_String := Temp1_String +
      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
      Replace(Format('%10s', [tmp0_Y9]), ' ', '0') + // 보혐료 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp1_Y9]), ' ', '0') + // 의료비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp2_Y9]), ' ', '0') + // 교육비 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp3_Y9]), ' ', '0') + // 신용카드 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp4_Y9]), ' ', '0') + // 현금영수증 가족6(국세청자료구분 Y)
      Replace(Format('%10s', [tmp44_Y9]), ' ', '0') +  // 기부금 가족6(국세청자료구분 Y)

      Replace(Format('%10s', [tmp0_N9]), ' ', '0') + // 보혐료 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp1_N9]), ' ', '0') + // 의료비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp2_N9]), ' ', '0') + // 교육비 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp3_N9]), ' ', '0') + // 신용카드 가족6(국세청자료구분 N)
      Replace(Format('%10s', [tmp4_N9]), ' ', '0'); // 기부금 가족5(국세청자료구분 N)      Format('%42s', ['']) +                         ///*   공란                                  x(581) */
      Replace(Format('%100s', [FloatToStr(0)]), ' ', '0');         ///*   법인세 결정세액 총계      9( 13) */
      aq01.Next;
   end;
     //113.공란  X(308)   1100    2009 X(73) 820

   Temp_String := Temp_String + Format('%1100', [' ']);
   Temp_String := Copy(Temp_String, 1, 790) + Format('%2s', ['01']) + Format('%308s', [' ']);
   WriteLn(fp, Temp_String);
{ 2010.01.27
 Temp_String := Temp_String + Format('%110', [' ']);
   Temp_String := Copy(Temp_String, 1, 745) + Format('%2s', ['01']) + Format('%73s', [' ']);
   WriteLn(fp, Temp_String);
2010.01.27}

   if aq01.RecordCount > 5 then
   begin
      Temp1_String := Temp1_String + Format('%820s', [' ']);
      Temp1_String := Copy(Temp1_String, 1, 790) + Format('%2s', ['02']) + Format('%308s', [' ']);
      WriteLn(fp, Temp1_String);
{///2010.01.27
      Temp1_String := Temp1_String + Format('%820s', [' ']);
      Temp1_String := Copy(Temp1_String, 1, 745) + Format('%2s', ['02']) + Format('%73s', [' ']);
      WriteLn(fp, Temp1_String);
///2010.01.27}
   end;

   aq01.Destroy;
   aq00.Destroy;
   aq10.Destroy;
   aq20.Destroy;
   aq30.Destroy;
   aq40.Destroy;
   aq61.Destroy;
   aqGBYRAD.Destroy;
   aqGBMO.Destroy;
   aqGBYCOMP.Destroy;

end;

procedure body_make_c;
var
   Temp_String: string;
   nTemp: Double;
begin
   PRECORP_CNT := 0;

   PRECORP_CNT := fn_get_PRECORP;                 ///*전근무처 갯수를 읽는다. */

   t_ADDRESS := Query1.FieldByName('ADDR1').AsString + ' ' +
      Query1.FieldByName('ADDR2').AsString;

   ALL_CNT := ALL_CNT + 1;

   Temp_String := '';
   //1 레코드구분코드
   Temp_String := Format('%1s', ['C']);
   //2 숫자 '20'
   Temp_String := Temp_String + Format('%2s', ['20']);
   //3 세무서구분
   Temp_String := Temp_String + Format('%3s', [t_OFFICE]);
   //4 일련번호(seq)
   Temp_String := Temp_String + Replace(Format('%6s', [FloatToStr(ALL_CNT)]), ' ', '0');
   //5 징수의무자 사업자등록번호
   Temp_String := Temp_String + Format('%10s', [t_ACCOUNT]);
   //6 종(전)근무처수
   Temp_String := Temp_String + Replace(Format('%2s', [FloatToStr(PRECORP_CNT)]), ' ', '0');

//7 거주자구분 1:거주 2:비거주
///2010.01.14 P4014때문에 추가 -start
   if (Query1.FieldByName('ID').AsString = 'R0161') or (Query1.FieldByName('ID').AsString = 'P4014') then ///2009년 P4014외국인
   begin
       //7 비거주자(R0161 신중호 ,P4014  거주지국 캐나다. : CA)
       Temp_String := Temp_String + Format('%1s', ['2']);
   end
   else
   begin
       //7 거주지(나머지는 전부 한국 : KR)
       Temp_String :=Temp_String + Format('%1s', ['1']);
   end;
{////2009년 연말정산까지 사용분
  //7 거주자구분 1:거주 2:비거주
   Temp_String := Temp_String + Format('%1s', ['1']);
////2009년 연말정산까지 사용분}

////2010.01.14 P4014추가
   if (Query1.FieldByName('ID').AsString = 'R0161') or (Query1.FieldByName('ID').AsString = 'P4014') then ///2009년 P4014외국인
   begin
       //8 거주지국코드(R0161 신중호 거주지국 캐나다. : CA)
       Temp_String := Temp_String + Format('%2s', ['CA']);
   end
   else
   begin
       //8 거주지국코드(나머지는 전부 한국 : KR)
       Temp_String := Temp_String + Format('%2s', ['KR']);
   end;

//9 외국인단일세율적용
///2010.01.14 P4014때문에 추가 -start
   if (Query1.FieldByName('ID').AsString = 'R0161') or (Query1.FieldByName('ID').AsString = 'P4014') then ///2009년 P4014외국인
   begin
       //9 적용(R0161 신중호 ,P4014  거주지국 캐나다. : CA)
       Temp_String := Temp_String + Format('%1s', ['2']);
   end
   else
   begin
       //9 적용안함 2
       Temp_String :=Temp_String + Format('%1s', ['1']);
   end;


{////2009년 연말정산까지 사용분
   //9 외국인단일세율적용
   Temp_String := Temp_String + Format('%1s', ['2']);
////2009년 연말정산까지 사용분}

   //10 귀속년도 시작일자          9(  8)
   Temp_String := Temp_String + Format('%8s', [Query1.FieldByName('GUI_FDT').AsString]);
   //11 귀속년도 종료일자          9(  8)
   Temp_String := Temp_String + Format('%8s', [Query1.FieldByName('GUI_TDT').AsString]);
   //12 소득자 성명                x( 30)
   Temp_String := Temp_String + Format('%30s', [Query1.FieldByName('NM').AsString]);

   if (Query1.FieldByName('ID').AsString = 'R0161') or (Query1.FieldByName('ID').AsString = 'P4014')  then ///2009년 P4014외국인
   begin
       //13 내/외국인 구분코드 9(  1) : (R0161 신중호 내외국인 구분코드 : 9(외국인))
       Temp_String := Temp_String + Format('%1s', ['9']);
   end
   else
   begin
       //13 내/외국인 구분코드 9(  1) : 그밖의 임직원 전부 내국인
       Temp_String := Temp_String + Format('%1s', ['1']);
   end;

   //14 주민등록번호               x( 13)
   Temp_String := Temp_String + Format('%13s', [Query1.FieldByName('SSN').AsString]);
   //15 감면기간 시작일자          9(  8)
   if Trim(Query1.FieldByName('GDI_FDT').AsString) <> '' then
      Temp_String := Temp_String + Format('%8s', [Query1.FieldByName('GDI_FDT').AsString])
   else
      Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(0)]), ' ', '0');
   //16 감면기간 종료일자          9(  8)
   if Trim(Query1.FieldByName('GDI_TDT').AsString) <> '' then
      Temp_String := Temp_String + Format('%8s', [Query1.FieldByName('GDI_TDT').AsString])
   else
      Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(0)]), ' ', '0');

   //17 급여총액    9(11)
///2010.01.20 외국인 처리때문에 추가 -start  원래 (NOW_P_SUM )    외국인 아니면 FNOW_P_SUM  외국인  FOR_P_SUM
//P4014 frank hong --;;
     Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('FWK_P_SUM').AsFloat))]), ' ', '0');
///2010.01.20 외국인 처리때문에 추가 -end

   //18   상여총액  9(11)
   Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('NOW_B_SUM').AsFloat))]), ' ', '0');
   //19 인정상여     9(11)
   Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('NOW_PB_SUM').AsFloat))]), ' ', '0');
   //20 주(현)주식매수선택권 행사이익   9(11)
   Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(0)]), ' ', '0');

///2010.01.14
/// 21.우리사주조합인출금  2009년신설   9(11)
   Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(0)]), ' ', '0');
////22.공란  9(22)  2009년신설  숫자로 반드시 0을 채움
    Temp_String := Temp_String + Replace(Format('%22s', [FloatToStr(0)]), ' ', '0');   ///*   공란

//2010.01.14 2009연말정산
//23 계  9(11) //21  계 OK
///2010.01.28 외국인 처리때문에 추가 -start  원래 (NOW_P_SUM )    외국인 아니면 FNOW_P_SUM  외국인  FOR_P_SUM
//P4014 frank hong --;;
 if (copy(Query1.FieldByName('SSN').AsString,7,1) ='5') or (copy(Query1.FieldByName('SSN').AsString,7,1) ='6') then begin
     Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('FOR_P_SUM').Asfloat
         + Query1.FieldByName('NOW_B_SUM').AsFloat + Query1.FieldByName('NOW_PB_SUM').AsFloat))]), ' ', '0');
  end
 else
  begin
   Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('FNOW_P_SUM').Asfloat
         + Query1.FieldByName('NOW_B_SUM').AsFloat + Query1.FieldByName('NOW_PB_SUM').AsFloat))]), ' ', '0');
   end;

///2010.01.14      2009년신설 시작 (24~38)
/// 24.G01-비과세학자금  2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 25.H01-무보수위원수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 26.H05-경호승선수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 27.H06-유아초중등수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 28.H07-고등교육법 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 29.H08-특별법 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 30.H09-연구기관등 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 31.H10-기업연구소 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 32.H11-취재수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 33.H12-벽지수당 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 34.H13-재해관련급여 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 35.I01- 외국정부등근무자 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 36.K01- 외국주둔군인등 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 37.M01- 국외근로 100만원 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 38.M02- 국외근로 150만원 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 39.M03- 국외근로 만원   9(10)    2010.01.14
///2009년까지   22 국외근로  - > 23 국외근로소득
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('OUT_P_SUM').AsFloat))]), ' ', '0');

/// 40.O01-야간근로수당   9(10)     2010.01.14
///2009년까지   23 야간근로  - > 24 야간근로수당
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NGT_P_SUM').AsFloat))]), ' ', '0');

/// 41.Q01-츨산보육수당  9(10)     2010.01.14
///2009년까지 츨산보육수당 (2008년도 신설)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NURTURE_TAX').AsFloat))]), ' ', '0');

/// 42.S01- 주식매수선택권 2009년신설   9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
/// 43.T01- 외국인기술자 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

///44.X01 외국인근로자  2009 P4014처리할것!!!!
///2009년까지   26 외국인근로자 (2008년도 신설)
///2010.01.20 외국인 처리때문에 추가 -start
//P4014 frank hong --;;
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('FOR_P_SUM').AsFloat))]), ' ', '0');
///2010.01.20 외국인 처리때문에 추가 -end


/// 45.Y01- 우리사주조합배정 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 46.Y02- 우리사주조합인출금 50% 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 47.Y03- 우리사주조합인출금 75% 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 48.Y20- 주택자금보조금 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

/// 49.Z01- 해저광물자원개발 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

///50.그 밖의 비과세
// 2009년까지 25 그 밖의 비과세  - > 27 그밖의 비과세..     OTHER_TAX ->  FOTHER_TAX  (현근무지 비과세 -종전근무지비과세)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('FOTHER_TAX').AsFloat))]), ' ', '0');

//51. 비과세 계
// 2009년까지  26 비과세 계 - > 28 비과세 계..
///외국인 P4014     (NOW_P_SUM)   FNOW_P_SUM ,외국인    FOR_P_SUM
   if (copy(Query1.FieldByName('SSN').AsString,7,1) ='5') or (copy(Query1.FieldByName('SSN').AsString,7,1) ='6') then begin
      Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('OUT_P_SUM').AsFloat
          + Query1.FieldByName('NGT_P_SUM').AsFloat  + Query1.FieldByName('NURTURE_TAX').AsFloat
          +(Round(Query1.FieldByName('FOR_P_SUM').AsFloat)) + Query1.FieldByName('FOTHER_TAX').AsFloat))]), ' ', '0');
    end
   else
    begin
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('OUT_P_SUM').AsFloat
     + Query1.FieldByName('NGT_P_SUM').AsFloat + Query1.FieldByName('NURTURE_TAX').AsFloat + Query1.FieldByName('FOTHER_TAX').AsFloat))]), ' ', '0');
    end;

{2009년까지 사용
//24 연구활동비  - > 22 연구활동비
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
2009년까지 사용}





   //52  (27 총급여(과세대상급여) - > 29 총급여(과세대상급여))
///2010.01.20 외국인 처리때문에 추가 -start
//P4014 frank hong --;;                                  WK_P_SUM ->FWK_P_SUM
    Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('FWK_P_SUM').AsFloat))]), ' ', '0');
///2010.01.20 외국인 처리때문에 추가 -end


   //53      (28 근로소득공제  - > 30 근로소득공제)
///2010.01.20 외국인 처리때문에 추가 -start
//P4014 frank hong --;;     WKINCM_D ->  FWKINCM_D
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('FWKINCM_D').AsFloat))]), ' ', '0');
///2010.01.20 외국인 처리때문에 추가 -end



   //54     (29 근로소득금액  - > 31 근로소득금액)
///2010.01.20 외국인 처리때문에 추가 -start
//P4014 frank hong --;;     WKINCM    ->FWKINCM
     Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('FWKINCM').AsFloat))]), ' ', '0');
///2010.01.20 외국인 처리때문에 추가 -end


   //55     (32 본인공제 금액         9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('G_PERSON').AsFloat))]), ' ', '0');

   //56      (33 배우자공제금액        9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('G_MATE').AsFloat))]), ' ', '0');

   //57       (34 부양가족공제인원      9(  2))
   Temp_String := Temp_String + Replace(Format('%2s', [FloatToStr(Round(Query1.FieldByName('SPSE_VAL').AsFloat))]), ' ', '0');

   //58      (35 부양가족공제금액      9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('G_SPSE_AMT').AsFloat))]), ' ', '0');

   //59      (36 경로우대공제인원      9(  2))
   Temp_String := Temp_String + Replace(Format('%2s', [FloatToStr(Round(Query1.FieldByName('OLD60_VAL').AsFloat
         + Query1.FieldByName('OLD70_VAL').AsFloat))]), ' ', '0');

   //60     (37 경로우대공제금액      9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('A_OLD_SAMT').AsFloat))]), ' ', '0');

   //61     (38 장애자공제인원        9(  2))
   Temp_String := Temp_String + Replace(Format('%2s', [FloatToStr(Round(Query1.FieldByName('SPRT_VAL').AsFloat))]), ' ', '0');

   //62      (39 장애자공제금액        9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('A_SPRT_AMT').AsFloat))]), ' ', '0');

   //63      (40 부녀자공제금액        9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('A_HUSEH').AsFloat))]), ' ', '0');

   //64      (34       (41 자녀양육비공제인원    9(  2)))
   Temp_String := Temp_String + Replace(Format('%2s', [Query1.FieldByName('CHILD_VAL').AsString]), ' ', '0');

   //65       (42   자녀양육비공제금액    9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('A_CHILD_AMT').AsFloat))]), ' ', '0');

   //66       (43 출산/입양자공제인원    9(  2))
   Temp_String := Temp_String + Replace(Format('%2s', [Query1.FieldByName('CHILDBIRTH_VAL').AsString]), ' ', '0');

   //67       (44 출산/입양자공제금액    9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('A_CHILDBIRTH_AMT').AsFloat))]), ' ', '0');

   //68       (45 공란    9(  10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

   //69        (46   다자녀추가공제    9(  2))
   if Round(Query1.FieldByName('PRIME_AMT').AsFloat) > 0 then
   begin
       Temp_String := Temp_String + Replace(Format('%2s', [FloatToStr(Round(Query1.FieldByName('CHILD_VAL_ADD').AsFloat))]), ' ', '0');
   end
   else begin
       Temp_String := Temp_String + Replace(Format('%2s', [FloatToStr(0)]), ' ', '0');
   end;
   //70      (47   다자녀추가공제 공제금액    9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('PRIME_AMT').AsFloat))]), ' ', '0');

   //71     (48   연금보험료공제금액    9(  10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('PENSI_AMT').AsFloat))]), ' ', '0');

{ 2008년부터 안썼음
   //41   소수공제자추가공제    9(  8)
   //Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('PRIME_AMT').AsFloat))]), ' ', '0');
}
   //72       (49   기타연금보험료공제    9(  10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
   
   //73       (50   퇴직연금소득공제      9(  10))
   //Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0'); // 2005 년도 연말정산시 사용 로직
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('JR_INCOM_D').AsFloat))]), ' ', '0');
   // 2006년도 연말정산 연금저축과 합해서 한도 300 만원까지...(퇴직연금)
   //Temp_String := Temp_String +  Replace(Format('%10s', [FloatToStr(30000000 - Query1.FieldByName('JS_INCOM_D').AsFloat)]), ' ', '0');

   //74          (51   보험료공제금액        9(  8))
   if Query1.FieldByName('INSURE_AMT').AsFloat < 0 then
   begin
      //74     (51   보험료공제금액        9(  8))
      Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
   end
   else
   begin
      Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('INSURE_AMT').AsFloat))]), ' ', '0');
   end;
   //75    (52   의료비공제금액        9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('MEDI_AMT').AsFloat))]), ' ', '0');

   //76     (53   교육비공제금액        9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('EDUCA_AMT').AsFloat))]), ' ', '0');

   //77     (54   주택임차차입금원리금상환공제금액      9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('HFUND_AMT_2').AsFloat))]), ' ', '0');

   //78    (55   장기주택저당차입금이자상환공제금액      9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('HFUND_AMT_3').AsFloat))]), ' ', '0');

{ 2008년부터 안썼음
   //49   주택자금공제금액      9(  8)
//   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('HFUND_AMT').AsFloat))]), ' ', '0');
}
   //79   9(10) (56   기부금공제금액        9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('GIFT_AMT').AsFloat))]), ' ', '0');

{///2009년도에 폐지
   //57   혼인,이사          9(  8)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('MARR_AMT').AsFloat))]), ' ', '0');
}
   //80    2010.공란9( 20))  (52   공란9( 10))
   Temp_String := Temp_String + Replace(Format('%20s', [FloatToStr(0)]), ' ', '0');

   nTemp := 0;
   nTemp := Query1.FieldByName('INSURE_AMT').AsFloat  //74  보험료공제금액
      + Query1.FieldByName('MEDI_AMT').AsFloat        //75  의료비공제금액
      + Query1.FieldByName('EDUCA_AMT').AsFloat       //76 교육비공제금액
//      + Query1.FieldByName('HFUND_AMT').AsFloat
      + Query1.FieldByName('HFUND_AMT_2').AsFloat     //77  주택임차차입금원리금상환공제금액
      + Query1.FieldByName('HFUND_AMT_3').AsFloat     //78  장기주택저당차입금이자상환공제금액
      + Query1.FieldByName('GIFT_AMT').AsFloat ;      //79  기부금공제금액
{ ///2010.혼인이사등 폐지
      + Query1.FieldByName('MARR_AMT').AsFloat;
 ///2010.혼인이사등 폐지}

   if nTemp < 0 then
   begin
      //81    9(10) (59   계                9(  8))
      Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
   end
   else
   begin
      //81    9(10) (59   계                9(  8))
      Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(nTemp))]), ' ', '0');
   end;

   //82          (60   표준공제                9(  8) )
   if nTemp < 1000000 then
   begin
      //82       (60   표준공제                9(  8))
      Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(1000000)]), ' ', '0');
      //83        9(11) (61  차감소득금액          9( 10)  == > 11 자리 )
      Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('DED_WKINCM').AsFloat))]), ' ', '0');
   end
   else
   begin
      //82        (60   표준공제                9(  8))
      Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(0)]), ' ', '0');
      //83        9(11)(61  차감소득금액          9( 10)  == > 11 자리)
      Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('DED_WKINCM').AsFloat))]), ' ', '0');
   end;

   //84          (62   개인연금소득공제          9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('JP_INCOM_D').AsFloat))]), ' ', '0');
   //85          (63   연금저축소득공제          9(  8))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('JS_INCOM_D').AsFloat))]), ' ', '0');

   //86    9(10)       (64   소기업공제부금소득공제         9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

   //87      9(10)      (65   주택마련저축소득공제         9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('HFUND_AMT_1').AsFloat))]), ' ', '0');

   //88          (66   투자조합출자등소득공제9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('JT_INCOM_D').AsFloat))]), ' ', '0');

   //89         9(8)(67   신용카드      9( 10))
   Temp_String := Temp_String + Replace(Format('%8s', [FloatToStr(Round(Query1.FieldByName('JP_CARD_D').AsFloat))]), ' ', '0');


   //90       9(1)  (68 우리사주조합 (음수 양수 구분 : 양수(0), 음수(1)))
   if Query1.FieldByName('JP_COMP_D').AsFloat >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');

   //90        9(10) (68 우리사주조합금액)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('JP_COMP_D').AsFloat))]), ' ', '0');

   //91       (69 장기주식형저축소득공제)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('FUND_AMT').AsFloat))]), ' ', '0');

   ///92- 고용유지중소기업근로자 소득공제 9(10)  뭘의미하는지 모르겠음..@.@
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

   //93    9(10)  (61   공란9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');

   //94     (84+85+86+87+88+89+90+91+92)  86.소기업공제부금소득공제 ,92 고용유지중소기업근로자 소득공제
   // (70 그 밖의 소득공제 (56항목 + 57항목 + 58항목 + 59항목 + 60항목) )
   nTemp := 0;
   nTemp := Query1.FieldByName('JP_INCOM_D').AsFloat    //84 개인연금소득공제
      + Query1.FieldByName('JS_INCOM_D').AsFloat        //85 연금저축소득공제
      + Query1.FieldByName('HFUND_AMT_1').AsFloat       //87 주택마련저축소득공제
      + Query1.FieldByName('JT_INCOM_D').AsFloat        //88  투자조합출자등소득공제
      + Query1.FieldByName('JP_CARD_D').AsFloat         //89  신용카드
      + Query1.FieldByName('JP_COMP_D').AsFloat         //90  우리사주조합
      + Query1.FieldByName('FUND_AMT').AsFloat;         //91  장기주식형저축소득공제


//      + Query1.FieldByName('JR_INCOM_D').AsFloat; (추가공제 관련 항목으로 빠졌음 2008-01-23)

   //94        ( 70 그 밖의 소득공제 (56항목 + 57항목 + 58항목 + 59항목 + 60항목) : 음수(1), 양수(0) 구분)
   if nTemp >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');

   //94           (70 그 밖의 소득공제 금액(56항목 + 57항목 + 58항목 + 59항목 + 60항목))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(nTemp))]), ' ', '0');

   //95          9(11) (71   종합소득과세표준      9( 10))
   Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(Round(Query1.FieldByName('TS_INCOM_D').AsFloat))]), ' ', '0');
   //96           (72   산출세액              9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('CALC_INCOM').AsFloat))]), ' ', '0');
   //97        9(10)  (73   소득세법      9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('INCOM_TAX').AsFloat))]), ' ', '0');
   //98   9(10)    (74   조특볍      9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('J_INCOM_TAX').AsFloat))]), ' ', '0');
   //99            (75   공란      9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
   //100            9(10)   (76   감면세액계)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('REMIT_TAX').AsFloat))]), ' ', '0');
   //101         9(10)  (77   근로소득세액공제      9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('WK_INCOM').AsFloat))]), ' ', '0');
   //102          9(10)   (78   납세조합공제      9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('JNAP_TAX').AsFloat))]), ' ', '0');
   //103    9(10)      (79   주택차입금            9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('H_INCOM').AsFloat))]), ' ', '0');
   //104     9(10)     (80   기부정치자금              9(  8) )
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('GOVE_GIFT').AsFloat))]), ' ', '0');
   //105       9(10)   (81   외국납부              9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('JP_FORE_D').AsFloat))]), ' ', '0');
   //106   9(10)    (82   공란      9( 10) )
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0');
   //107    9(10)    (83   세액공제계            9(  8))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('TAX_SUM').AsFloat))]), ' ', '0');

   //108               (84   결정소득세            9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('CALC_JITAX').AsFloat))]), ' ', '0');
   //109                (85   결정주민세            9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('CALC_JSTAX').AsFloat))]), ' ', '0');
   //110                (86   결정농특세            9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('CALC_JRTAX').AsFloat))]), ' ', '0');
   //111   108+109+110             (87   결정세 계             9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('CALC_JITAX').AsFloat
         + Query1.FieldByName('CALC_JRTAX').AsFloat + Query1.FieldByName('CALC_JSTAX').AsFloat))]), ' ', '0');

{2010.01.25 2009년 연말정산까지 사용-종전근무지로 이동   D레코드로
   //112                           (88   전근무지결정소득세    9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('PRE_JITAX').AsFloat))]), ' ', '0');
   //113                           (89   전근무지결정주민세    9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('PRE_JRTAX').AsFloat))]), ' ', '0');
   //114                            (90   전근무지결정농특세    9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('PRE_JSTAX').AsFloat))]), ' ', '0');
   //115    112+113+114                       (91   전근무지결정세 계             9( 10))
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('PRE_JITAX').AsFloat
         + Query1.FieldByName('PRE_JSTAX').AsFloat + Query1.FieldByName('PRE_JRTAX').AsFloat))]), ' ', '0');
2010.01.25 2009년 연말정산까지 사용-종전근무지로 이동   D레코드로}

{///2010.01.28  2009년 연말정산까지 사용본
   //112  소득세  9(1)  양수이면 0,음수이면 1, 9(10)
    if (Query1.FieldByName('NOW_JITAX').AsFloat) >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');
///2010.01.28  2009년 연말정산까지 사용본}

      //112  소득세  9(1)  양수이면 0,음수이면 1, 9(10)
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NOW_JITAX').AsFloat))]), ' ', '0');

{///2010.01.28  2009년 연말정산까지 사용본
  //113 현근무지결정주민세  9(1)  양수이면 0,음수이면 1, 9(10)
    if (Query1.FieldByName('NOW_JRTAX').AsFloat) >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');
///2010.01.28  2009년 연말정산까지 사용본}

  //113 현근무지결정주민세  9(1)  양수이면 0,음수이면 1, 9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NOW_JSTAX').AsFloat))]), ' ', '0');

{///2010.01.28  2009년 연말정산까지 사용본
  //114 현근무지농특세  9(1)  양수이면 0,음수이면 1, 9(10)
    if (Query1.FieldByName('NOW_JSTAX').AsFloat) >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');
///2010.01.28  2009년 연말정산까지 사용본}

  //114 현근무지농특세  9(1)  양수이면 0,음수이면 1, 9(10)
      Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NOW_JRTAX').AsFloat))]), ' ', '0');

  //115  현근무지결정세 계             9( 10) (112+113+114)
   nTemp := 0;
   nTemp := Query1.FieldByName('NOW_JITAX').AsFloat    //116  소득세
      + Query1.FieldByName('NOW_JSTAX').AsFloat        //117 현근무지결정주민세
      + Query1.FieldByName('NOW_JRTAX').AsFloat;       //118 현근무지농특세

{///2010.01.28  2009년 연말정산까지 사용본
   if nTemp >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');
///2010.01.28  2009년 연말정산까지 사용본}

  //115  현근무지결정세 계             9( 10) (112+113+114)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(nTemp))]), ' ', '0');

///2010.01.25 2009년 연말정산 추가
   //116  차감소득세  9(1)  양수이면 0,음수이면 1, 9(10)
    if (Query1.FieldByName('GAP_JITAX').AsFloat) >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');
    ///0< 산출액 < 1000미만이면 0으로 기재  음수면 흠..-뺴고 표기!(절대값
    if ((Query1.FieldByName('GAP_JITAX').AsFloat)> 0) and ((Query1.FieldByName('GAP_JITAX').AsFloat)< 1000) then
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0')
    else
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(ABS(Round(Query1.FieldByName('GAP_JITAX').AsFloat)))]), ' ', '0');

  //117 차감주민세  9(1)  양수이면 0,음수이면 1, 9(10)
    if (Query1.FieldByName('GAP_JSTAX').AsFloat) >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');

    ///1000미만이면 0으로 기재
    if ((Query1.FieldByName('GAP_JSTAX').AsFloat)> 0) and ((Query1.FieldByName('GAP_JSTAX').AsFloat)< 1000) then
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0')
    else
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(ABS(Round(Query1.FieldByName('GAP_JSTAX').AsFloat)))]), ' ', '0');

  //118 차감농특세  9(1)  양수이면 0,음수이면 1, 9(10)
    if (Query1.FieldByName('GAP_JRTAX').AsFloat) >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');

    ///1000미만이면 0으로 기재
    if  ((Query1.FieldByName('GAP_JRTAX').AsFloat)> 0) and ((Query1.FieldByName('GAP_JRTAX').AsFloat)< 1000) then
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(0)]), ' ', '0')
    else
     Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(ABS(Round(Query1.FieldByName('GAP_JRTAX').AsFloat)))]), ' ', '0');

  //119  차감 계             9( 10) (116+117+118)
   nTemp := 0;
   nTemp := Query1.FieldByName('GAP_JITAX').AsFloat    //116  차감소득세
      + Query1.FieldByName('GAP_JSTAX').AsFloat        //117 차감주민세
      + Query1.FieldByName('GAP_JRTAX').AsFloat;       //118 차감주민세

   if nTemp >= 0 then
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(0)]), ' ', '0')
   else
      Temp_String := Temp_String + Replace(Format('%1s', [FloatToStr(1)]), ' ', '0');

   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(ABS(Round(nTemp)))]), ' ', '0');


  //120   공란  X(8) 공란(space)
   Temp_String := Temp_String + Format('%8s', ['']); ///



{///2009.12월까지 사용본
   //        92   현근무지결정소득세            9( 10)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NOW_JITAX').AsFloat))]), ' ', '0');
   //93   현근무지결정주민세            9( 10)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NOW_JRTAX').AsFloat))]), ' ', '0');
   //94   현근무지결정농특세            9( 10)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NOW_JSTAX').AsFloat))]), ' ', '0');
   //95   현근무지결정세 계             9( 10)
   Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Round(Query1.FieldByName('NOW_JITAX').AsFloat
         + Query1.FieldByName('NOW_JSTAX').AsFloat + Query1.FieldByName('NOW_JRTAX').AsFloat))]), ' ', '0');
   //96   공란                          9( 9)
   Temp_String := Temp_String + Format('%7s', ['']); ///*   공백 9(  8) */
}
   ///*   현금영수증
//   Temp_String := Temp_String + Replace(Format('%11s', [FloatToStr(0)]), ' ', '0'); // ) +

   writeln(fp, Temp_String);

   s_ReturnMsg := '* 현근무지 쓰기 - ' + Query1.FieldByName('NM').AsString + '  *';
   m_ListBox.Items.Add(s_ReturnMsg);
   m_ListBox.Refresh;

   //   if (PRECORP_CNT > 0) then
   //      body_make2;

end;

{/*------------------------------------------------------------------------*
   전근무지 갯수 COUNT
 *------------------------------------------------------------------------*/}

function fn_get_PRECORP: Integer;
begin
   i_NTMP1 := 0;
   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   try
      with Query2 do
      begin
         Sql.Clear;
         Sql.Add(' SELECT COUNT(*) i_NTMP1 FROM GBYRADJT_COMP ');
         Sql.Add(' WHERE ADJMT_YR = ' + '''' + Trim(ADJ_YEAR) + ''' ');
         Sql.Add('   AND ID = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + ''' ');
//         m_Memo.Text := '';
//         m_Memo.Text := Sql.Text;
         Open;
         i_NTMP1 := Query2.Fields[0].AsInteger;
      end;
   except
      on E: Exception do
      begin
         s_ReturnMsg := '개인번호 ' + Trim(Query1.FieldByName('ID').AsString) +
            '. 전근무지 읽기 Error  의료정보실로 문의';
         m_ListBox.Items.Add(s_ReturnMsg);
         error_cnt := error_cnt + 1;
      end;
   end;
   Query2.Close;
   Query2.Free;
   Result := i_NTMP1;
end;

{/*------------------------------------------------------------------------*
   전근무지 내역
 *------------------------------------------------------------------------*/}

procedure body_make2;
var
   Temp_String: string;
begin
   Query2 := TADOQuery.Create(Application);
   Query2.Connection := GBDMS.ADOConnection1;
   try
      with Query2 do
      begin
         Sql.Clear;
         Sql.Add('   SELECT  A.ID             tbf_ID                ,      /* 개인번호        [ 6] */ ');
         Sql.Add('           A.ADJMT_DT       tbf_ADJMT_DT          ,      /* 정산일자        [ 9] */ ');
         Sql.Add('           PRWRK_SEQ        tbf_PRWRK_SEQ         ,      /* 전근무지순번         */ ');
         Sql.Add('           PRWRK_CD         tbf_PRWRK_CD          ,      /* 전근무지코드    [ 5] */ ');
         Sql.Add('           BUISNO           tbf_BUISNO            ,      /* 사업자등록번호  [11] */ ');
         Sql.Add('           CO_NM            tbf_CO_NM             ,      /* 사업자명        [41] */ ');
         Sql.Add('           JOBTYPE_CD       tbf_JOBTYPE_CD        ,      /* 직종코드        [ 5] */ ');
         Sql.Add('           NM               tbf_NM                ,      /* 성명            [21] */ ');
         Sql.Add('           SSN              tbf_SSN               ,      /* 주민등록번호    [14] */ ');
         Sql.Add('           JOBTYPE1_CD      tbf_JOBTYPE1_CD       ,      /* 대분직종코드    [ 6] */ ');
         Sql.Add('           POSRK_CD         tbf_POSRK_CD          ,      /* 직급코드        [ 5] */ ');
         Sql.Add('           NEW_PYSTEP       tbf_NEW_PYSTEP        ,      /* 호봉            [ 3] */ ');
         Sql.Add('           OLD_PYSTEP       tbf_OLD_PYSTEP        ,      /* 호봉(OLD)       [ 3] */ ');
         Sql.Add('           CU_DUTY_CD       tbf_CU_DUTY_CD        ,      /* 현재직책코드    [ 5] */ ');
         Sql.Add('           COST_UNT_CD      tbf_COST_UNT_CD       ,      /* 책임회계단위코드[ 6] */ ');
         Sql.Add('           IN_HOSPI_DT      tbf_IN_HOSPI_DT       ,      /* 입사일자        [ 9] */ ');
         Sql.Add('           PY_SUM           tbf_PY_SUM            ,      /* 급여총액     1       */ ');
         Sql.Add('           BNS_SUM          tbf_BNS_SUM           ,      /* 상여총액     2       */ ');
         Sql.Add('           INSMONY          tbf_INSMONY           ,      /* 보험료       3       */ ');
         Sql.Add('           CARE_MONY        tbf_CARE_MONY         ,      /* 의료비       4       */ ');
         Sql.Add('           EDU_MONY         tbf_EDU_MONY          ,      /* 교육비       5       */ ');
         Sql.Add('           NEEDMNY1         tbf_NEEDMNY1          ,      /* 필요경비１   6       */ ');
         Sql.Add('           NEEDMNY2         tbf_NEEDMNY2          ,      /* 필요경비２   7       */ ');
         Sql.Add('           WKINCM           tbf_WKINCM            ,      /* 근로소득     8       */ ');
         Sql.Add('           FND_OUTGO        tbf_FND_OUTGO         ,      /* 기금출연     9       */ ');
         Sql.Add('           HOUSE_FND        tbf_HOUSE_FND         ,      /* 주택자금    10       */ ');
         Sql.Add('           SSVING           tbf_SSVING            ,      /* 증권저축    11       */ ');
         Sql.Add('           PENS_SVG         tbf_PENS_SVG          ,      /* 연금저축    12       */ ');
         Sql.Add('           TAX_D_1          tbf_TAX_D_1           ,      /* 세액공제1   13       */ ');
         Sql.Add('           TAX_D_2          tbf_TAX_D_2           ,      /* 세액공제２  14       */ ');
         Sql.Add('           INCOM_TAX        tbf_INCOM_TAX         ,      /* 소득세      15       */ ');
         Sql.Add('           RESID_TAX        tbf_RESID_TAX         ,      /* 주민세      16       */ ');
         Sql.Add('           SPARE_1          tbf_SPARE_1           ,      /* 여분1       17       */ ');
         Sql.Add('           SPARE_2          tbf_SPARE_2           ,      /* 여분2       18       */ ');
         Sql.Add('           SPARE_3          tbf_SPARE_3           ,      /* 여분3       19       */ ');
         Sql.Add('           SPARE_4          tbf_SPARE_4                  /* 여분4       20       */ ');
         Sql.Add('    FROM  GBBFWKPT A,                                                               ');
         Sql.Add('     (  SELECT G.ID,ADJMT_DT FROM GAINSAMT G, ');
         Sql.Add('        ( SELECT SSN ,MAX(ADJMT_DT) ADJMT_DT FROM GBYRADJMT  ');
         Sql.Add('           WHERE SUBSTRING(ADJMT_DT,1,4) LIKE ' + '''' + Trim(ADJ_YEAR) + '%''      ');
         Sql.Add('            GROUP BY SSN ) H ');
         Sql.Add('       WHERE G.SSN = H.SSN) B ');
         Sql.Add('   WHERE  SUBSTRING(A.ADJMT_DT,1,4) = ' + '''' + Trim(ADJ_YEAR) + '''                 ');
         Sql.Add('     AND  A.ID = ' + '''' + Trim(Query1.FieldByName('ID').AsString) + '''         ');
         Sql.Add('     AND  A.ID = B.ID  ');
         Sql.Add('     AND  A.ADJMT_DT = B.ADJMT_DT  ');
         Sql.Add('   ORDER BY PRWRK_SEQ                                                               ');
         m_Memo.Text := '';
         m_Memo.Text := Sql.Text;
         Open;
      end;
   except
      on E: Exception do
      begin
         s_ReturnMsg := ' 전근무지 읽기 Error  의료정보실로 문의';
         m_ListBox.Items.Add(s_ReturnMsg);
         error_cnt := error_cnt + 1;
      end;
   end;
   if Query2.RecordCount > 0 then
   begin
      Query2.First;
      while not Query2.Eof do
      begin
         {ALL_CNT := ALL_CNT + 1 ;}

         Temp_String := '';
         Temp_String := Format('%1s', ['D']) +    ///*   레코드구분                x(  1) */
         Format('%2s', ['20']) +                  ///*   자료구분                  9(  2) */
         Format('%3s', [Trim(t_OFFICE)]) +        ///*   세무서구분                x(  3) */
         Replace(Format('%6s', [FloatToStr(ALL_CNT)]), ' ', '0') + ///*  제출일                     9(  8) */
         Format('%10s', [Trim(t_ACCOUNT)]) +      ///*   징수의무자 사업번호       x( 10) */
         Format('%50s', ['']) +                   ///*   법인명                    x( 40) */
         Format('%13s', [Trim(Query2.FieldByName('tbf_SSN').AsString)]) + ///*   대표자명                  x( 30) */
         Format('%40s', [Trim(Query2.FieldByName('tbf_CO_NM').AsString)]) + //*   법인명(상호)            x( 40)  */
         Format('%10s', [Trim(Query2.FieldByName('tbf_BUISNO').AsString)]) + //*   사업자등록번호          x( 10)  */
         Replace(Format('%11s', [FloatToStr(Query2.FieldByName('tbf_PY_SUM').AsFloat)]), ' ', '0') +
         //*   급여총액                9( 10)  */
         Replace(Format('%11s', [FloatToStr(Query2.FieldByName('tbf_BNS_SUM').AsFloat)]), ' ', '0') +
         //*   상여총액                9( 10)  */
         Replace(Format('%11s', [FloatToStr(0)]), ' ', '0') + //*   인정상여                9( 10)  */
         Replace(Format('%11s', [FloatToStr(Query2.FieldByName('tbf_PY_SUM').AsFloat +
               Query2.FieldByName('tbf_BNS_SUM').AsFloat)]), ' ', '0') + //*   계                      9( 10)  */
         Replace(Format('%2s', [FloatToStr(Query2.FieldByName('tbf_PRWRK_SEQ').AsFloat)]), ' ', '0') +
         //*   종(전)근무처 일련번호   9(  2)  */
         Format('%549s', ['']);                   ///*   법인명                    x( 40) */

         // 표지쓰기
         WriteLn(fp, Temp_String);

         s_ReturnMsg := '* 전근무지 쓰기 - ' + Query1.FieldByName('NM').AsString + '  *';
         m_ListBox.Items.Add(s_ReturnMsg);
         m_ListBox.Refresh;

         Query2.Next;
      end;                                        ///* end while */
   end;
end;

end.

