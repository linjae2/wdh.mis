{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 근로소득정산                                        |
|    3. PROGRAM    명  : 국세청보고용 근로소득자료 파일 생성 처리(의료비내역)|
|    4. PROGRAM    ID  : gby_p_03.pc                                         |
|    5. 작   성    일  : 1999.10.21              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gby_p_01.def                             |
*****************************************************************************/}
unit gby_p_03_2;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ExtCtrls, StdCtrls, ComCtrls, DB, Variants, DBTables, ADODB;

var
   ADJ_YEAR: string; ///*  정산년도                  */
   SUR_DT: string; ///*  제출일                    */
   SVG_FILENAME: string; ///*  생성될 파일명             */

   ts_id: string;
   ta_gubn: string;

   t_OFFICE: string; ///* 세무서번호                        */
   t_JENAME: string; ///* 제출자(대리인구분)                */
   t_ACCOUNT: string; ///* 사업자등록번호                    */
   t_GIGAN: string; ///* 대상기간                          */
   t_JINGNO: string; ///* 징수자번호                        */
   t_JINGNAME: string; ///* 징수자성명                        */
   t_JINGZIP: string; ///* 징수자 우편번호                   */
   t_JINGADD: string; ///* 징수자 주소                       */
   t_JINGTEL: string; ///* 징수자 전화번호                   */
   t_ZIPCD: string; ///* 우편번호                          */
   t_ADDRESS: string; ///* 주소                              */
   t_JINGBUB: string; ///* 법인명                            */

   PAGE_CNT: Double; ///* PAGE COUNT                        */

   cnt: Double; ///* 일련번호 */

   nQuery : TADOQuery;

   B_HUN_CNT: Integer; ///* B레코드 제출내역용 - 현근무처 수           */
   B_JUN_CNT: Double; ///* B레코드 제출내역용 - 전근무처 수           */
   B_SODUK_M: Double; ///* B레코드 제출내역용 - 소득금액 총계         */
   B_SODUK_T: Double; ///* B레코드 제출내역용 - 소득세 결정세액 총계  */
   B_NONGT_T: Double; ///* B레코드 제출내역용 - 농특세 결정세액 총계  */
   B_JUMIN_T: Double; ///* B레코드 제출내역용 - 주민세 결정세액 총계  */
   B_TAX_SUM: Double; ///* B레코드 제출내역용 - 결정세액 총계         */

   ALL_CNT: Integer; ///* C,D의 총레코드 갯수- sequence */
   PRECORP_CNT: Integer; ///* 전근무지 갯수   */

   i_NTMP1: Integer; ///*  interger temp             */
   i_NTMP2: Double; ///*  interger temp             */

   make_cnt: Double; ///* 자료건수        */

   error_cnt: Double; ///* 에러메시지 작성용 변수 */

   fp: TextFile; ///*  out file pointer          */
   returnmsg: string;
   s_ReturnMsg: string;
   m_ListBox: TListBox;
   m_Memo: TMemo;

function gby_calc03_proc_2(isvg_filename,
   iadj_yr: string;
   iListBox: TListBox;
   is_id: string;
   iQuery: TADOQuery;
   iMemo: TMemo): Double;
function make_yrtax_samfile: Double;
procedure read_data;

implementation

uses mUtils, GBDMT;

function gby_calc03_proc_2(isvg_filename,
   iadj_yr: string;
   iListBox: TListBox;
   is_id: string;
   iQuery: TADOQuery;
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
   
   nQuery := iQuery;

   c_temp := '20050228';
   SUR_DT := c_temp;

   B_HUN_CNT := 0; ///* B레코드 제출내역용 - 현근무처 수           */
   B_JUN_CNT := 0; ///* B레코드 제출내역용 - 전근무처 수           */
   B_SODUK_M := 0; ///* B레코드 제출내역용 - 소득금액 총계         */
   B_SODUK_T := 0; ///* B레코드 제출내역용 - 소득세 결정세액 총계  */
   B_NONGT_T := 0; ///* B레코드 제출내역용 - 농특세 결정세액 총계  */
   B_JUMIN_T := 0; ///* B레코드 제출내역용 - 주민세 결정세액 총계  */
   B_TAX_SUM := 0; ///* B레코드 제출내역용 - 결정세액 총계         */

   t_OFFICE := '101'; ///*  세무서                   */
   t_JENAME := '2'; ///*  제출자(대리인구분)       */
   t_ACCOUNT := '1018211655'; ///*  사업자번호               */
   t_JINGBUB := '서울대학교치과병원'; ///*  법인명(상호)             */
   t_JINGNO := '1101710029767'; ///*  징수자번호(법인등록번호) */
   t_JINGNAME := '장영일'; ///*  징수자명(대표자성명)     */
   t_JINGZIP := '110460'; ///*  징수자우편번호           */
   t_JINGADD := '서울　종로구　연건동　275-1번지'; ///*  징수자 주소 */
   t_JINGTEL := '02-2072-2627'; ///*  징수자 전화번호          */
   t_GIGAN := '2'; ///*  제출대상 기간코드        */

   m_ListBox.Clear;

   make_cnt := make_yrtax_samfile;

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
   try
      AssignFile(fp, SVG_FILENAME);
      rewrite(fp);
      read_data;
   finally
      CloseFile(fp);
   end;
   Result := ALL_CNT + 2;
end;

procedure read_data;
var
   cnt: Integer;
   i_SODUK_M: Double;
   Temp_String: string;
   tQuery: TADOQuery;
begin
   cnt := 0;
   i_SODUK_M := 0;
   B_HUN_CNT := 1; ///* B레코드 제출내역용 - 현근무처 수           */
   B_JUN_CNT := 0; ///* B레코드 제출내역용 - 전근무처 수           */
   B_SODUK_M := 0; ///* B레코드 제출내역용 - 소득금액 총계         */
   B_SODUK_T := 0; ///* B레코드 제출내역용 - 소득세 결정세액 총계  */
   B_NONGT_T := 0; ///* B레코드 제출내역용 - 농특세 결정세액 총계  */
   B_JUMIN_T := 0; ///* B레코드 제출내역용 - 주민세 결정세액 총계  */
   B_TAX_SUM := 0; ///* B레코드 제출내역용 - 결정세액 총계         */
   try

      //tQuery := TADOQuery.Create(Application);
      //tQuery.Connection := GBDMS.ADOConnection1;

      try
         with nQuery do
         begin
            Sql.BeginUpdate;
            Sql.Clear;
            Sql.Add('    SELECT A.ID                         tad_ID ,      ');
            Sql.Add('           B.SSN                        tad_SSN ,     ');
            Sql.Add('           B.NM                         tad_NM ,      ');
            Sql.Add('           GIFT_CLS                     tad_GIFT_CLS, ');
            Sql.Add('           A.GIFT_ID                    tad_COMP_ID,  ');
            Sql.Add('           A.GIFT_NM                    tad_COMP_NM,  ');
            Sql.Add('           A.ADJ_AMT                    tad_ADJ_AMT,  ');
            Sql.Add('           A.GIFT_CNT                   tad_GIFT_CNT  ');
            Sql.Add('    FROM (SELECT ID,ADJMT_YR,GIFT_CLS,LTRIM(RTRIM(GIFT_ID)) GIFT_ID ,LTRIM(RTRIM(GIFT_NM)) GIFT_NM,SUM(ADJMT_AMT) ADJ_AMT, COUNT(*) GIFT_CNT FROM GBYRADJT_MGIFT ');
            Sql.Add('    WHERE 1 = 1 ');
            Sql.Add('    AND ADJMT_YR LIKE ' + '''' + Trim(ADJ_YEAR) + '%'' ');
            Sql.Add('    GROUP BY ID,ADJMT_YR,GIFT_CLS,GIFT_ID,GIFT_NM ) A, GBYRADJMT B  ');
            Sql.Add('    WHERE 1 = 1                                                    ');
            Sql.Add('    AND A.ADJMT_YR LIKE ' + '''' + Trim(ADJ_YEAR) + '%'' ');
            if Trim(ts_id) <> '' then
               Sql.Add('     AND  A.ID = ' + '''' + Trim(ts_id) + '''      ');
            Sql.Add('    AND A.ID = B.ID                                   ');
            Sql.Add('    AND GIFT_AMT > 2000000                            ');
            Sql.Add('    AND A.ADJMT_YR||''1231'' = B.ADJMT_DT             ');
            Sql.EndUpdate;

            //m_Memo.Text := '';
            //m_Memo.Text := Sql.Text;
            Open;
            if RecordCount > 0 then
            begin
               First;
               while not Eof do
               begin
                  Temp_String := '';
                  Temp_String := Format('%1s', ['A']) + ///*   레코드구분                x(  1) */
                  Format('%2s', ['27']) + ///*   자료구분                  9(  2) */
                  Format('%3s', [Trim(t_OFFICE)]) + ///*  제출자(대리인구분)         9(  1) */
                  Replace(Format('%6s', [FloatToStr(B_HUN_CNT)]), ' ', '0') + ///*   주(현)제출건수(C레코드수) 9(  7) */
                  Format('%8s', [Trim(SUR_DT)]) + ///*  제출일                     9(  8) */

                  Format('%10s', [Trim(t_ACCOUNT)]) + ///*  제출자(대리인구분)         9(  1) */
                  Format('%20s', ['']) + ///*  세무대리인 관리번호-space  x(  6) */
                  Format('%4s', ['9000']) + ///*   세무프로그램코드       x( 10) */

                  Format('%10s', [Trim(t_ACCOUNT)]) +
                  Format('%40s', [Trim(t_JINGBUB)]) +

                  Format('%13s', [Trim(FieldByName('tad_SSN').AsString)]) +
                  Format('%1s', ['1']) +
                     ///*   담당자성명                      x( 70) */
                  Format('%30s', [Trim(FieldByName('tad_NM').AsString)]) +
                  ///*   전화번호                  x( 15) */

                  Replace(Format('%13s', [Trim(FieldByName('tad_COMP_ID').AsString)]), '-', '') +
                  ///*   신고의무자(B레코드의 일련번호) 수    9(  5) */
                  Format('%30s', [Trim(FieldByName('tad_COMP_NM').AsString)]) +

                  Format('%2s', [Trim(FieldByName('tad_GIFT_CLS').AsString)]) +

                  Replace(Format('%5s', [FloatToStr(FieldByName('tad_GIFT_CNT').AsFloat)]), ' ', '0') +
                  ///*   주(현)제출건수(C레코드수) 9(  7) */
                  Replace(Format('%13s', [FloatToStr(FieldByName('tad_ADJ_AMT').AsFloat)]), ' ', '0') +

                  Format('%9s', [' ']);
                  WriteLn(fp, Temp_String);
                  s_ReturnMsg := '* 기부금명세 출력 - ' + FieldByName('tad_ID').AsString + '  *';
                  m_ListBox.Items.Add(s_ReturnMsg);
                  m_ListBox.Refresh;

                  INC(B_HUN_CNT);
                  nQuery.Next;
               end;
            end;
         end;
      except
         on E: Exception do
         begin
            s_ReturnMsg := 'select Error !.  의료정보실로 문의';
            m_ListBox.Items.Add(s_ReturnMsg);
            m_ListBox.Refresh;
         end;
      end;
   finally
      //nQuery.Destroy;
   end;
end;

end.

