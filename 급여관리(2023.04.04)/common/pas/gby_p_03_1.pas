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
unit gby_p_03_1;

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

function gby_calc03_proc_1(isvg_filename,
   iadj_yr: string;
   iListBox: TListBox;
   is_id: string;
   ia_gubn: string;
   iMemo: TMemo): Double;
function make_yrtax_samfile: Double;
procedure read_data1;
procedure read_data2;
procedure clear_all_variables;

procedure SetBizInfo;

implementation

uses mUtils, GBDMT, GBYRMEDI;

function gby_calc03_proc_1(isvg_filename,
   iadj_yr: string;
   iListBox: TListBox;
   is_id: string;
   ia_gubn: string;
   iMemo: TMemo): Double;
var
   i_temp: Integer;
   c_temp: string;
begin
   ts_id := is_id;
   ta_gubn := ia_gubn;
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

   c_temp := '20070228';
   SUR_DT := c_temp;

   B_HUN_CNT := 0; ///* B레코드 제출내역용 - 현근무처 수           */
   B_JUN_CNT := 0; ///* B레코드 제출내역용 - 전근무처 수           */
   B_SODUK_M := 0; ///* B레코드 제출내역용 - 소득금액 총계         */
   B_SODUK_T := 0; ///* B레코드 제출내역용 - 소득세 결정세액 총계  */
   B_NONGT_T := 0; ///* B레코드 제출내역용 - 농특세 결정세액 총계  */
   B_JUMIN_T := 0; ///* B레코드 제출내역용 - 주민세 결정세액 총계  */
   B_TAX_SUM := 0; ///* B레코드 제출내역용 - 결정세액 총계         */

   t_OFFICE   := '101'; ///*  세무서                   */
   t_JENAME   := '2'; ///*  제출자(대리인구분)       */
//   t_ACCOUNT  := '1018211655'; ///*  사업자번호               */
//   t_JINGBUB  := '서울대학교치과병원'; ///*  법인명(상호)             */
//   t_JINGNO   := '1101710029767'; ///*  징수자번호(법인등록번호) */
//   t_JINGNAME := '장영일'; ///*  징수자명(대표자성명)     */
//   t_JINGZIP  := '110460'; ///*  징수자우편번호           */
//   t_JINGADD  := '서울　종로구　연건동　275-1번지'; ///*  징수자 주소 */
//   t_JINGTEL  := '02-2072-2627'; ///*  징수자 전화번호          */
   t_GIGAN    := '2'; ///*  제출대상 기간코드        */

   SetBizInfo;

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
      if ta_gubn = '1' then
         read_data1 //*  연말정산실적자료를 읽는다.
      else
         read_data2;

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

procedure read_data1;
var
   cnt: Integer;
   i_SODUK_M: Double;
   Temp_String: string;
   AQuery: TADOQuery;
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
      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;

      with AQuery do
      begin
         try
            Sql.BeginUpdate;
            Sql.Clear;
            Sql.Add('  SELECT A.ID                         tad_ID , ');
            Sql.Add('         D.SSN                        tad_SSN , ');
            Sql.Add('         D.NM                         tad_NM , ');
            Sql.Add('         C.SSN                        tad_FAMILY_SSN, ');
            Sql.Add('         B.FAMLY_CD                   tad_FAMLY_CD , ');
            Sql.Add('         B.NM                         tad_FAMLY_NM , ');
            Sql.Add('         CASE WHEN ISNULL(SPRT_YN,''N'') = ''Y'' THEN 1 ELSE 0 END tad_SPRT,            ');
            Sql.Add('         CASE WHEN ISNULL(CRIPPLE_YN,''N'') = ''Y'' THEN 1 ELSE 0 END tad_CRIPPLE,      ');
            Sql.Add('         CASE WHEN ISNULL(OLD_SPRT1_YN,''N'') = ''Y'' THEN 1 ELSE 0 END +               ');
            Sql.Add('         CASE WHEN ISNULL(OLD_SPRT2_YN,''N'') = ''Y'' THEN 1 ELSE 0 END tad_OLD_SPRT,   ');
            Sql.Add('         CASE WHEN ISNULL(C.REPORT_YN, ''N'') = ''Y'' THEN 1 ELSE 5 END tad_REPORT_YN,  ');
            Sql.Add('         C.COMP_ID                    tad_COMP_ID, ');
            Sql.Add('         C.COMP_NM                    tad_COMP_NM, ');
            Sql.Add('         C.ADJ_AMT                    tad_ADJ_AMT, ');
            Sql.Add('         C.MED_CNT                    tad_MED_CNT  ');
///2010.01.27 의료증빙코드 추가 -start
            Sql.Add('         ,C.PROOF_CD                    tad_PROOF_CD  ');
///2010.01.27 의료증빙코드 추가 -end

            Sql.Add('  FROM GBYRADJMT A,GBYFAMLLY B,                                              ');
            Sql.Add('  (SELECT ID,ADJMT_YR,SSN,COMP_ID,COMP_NM,REPORT_YN,SUM(ADJ_AMT) ADJ_AMT, COUNT(*) MED_CNT ');
///2010.01.27 의료증빙코드 추가 -start
            Sql.Add('  ,case when ( isnull(PROOF_CD,'''') ='''') or  (PROOF_CD ='''') and (isnull(REPORT_YN,''N'') =''Y'') then ''1'' ');
            Sql.Add('      when ( isnull(PROOF_CD,'''') ='''') or  (PROOF_CD ='''') and (isnull(REPORT_YN,''N'') =''N'') then ''5''  ');
            Sql.Add(' else PROOF_CD end  PROOF_CD                                                                                   ');
///2010.01.27 의료증빙코드 추가 -end
            Sql.Add('             FROM GBYRADJT_MEDI ');
            Sql.Add('  GROUP BY ID,ADJMT_YR,SSN,COMP_ID,COMP_NM,REPORT_YN');
///2010.01.27 의료증빙코드 추가 -start
            Sql.Add('  ,case when ( isnull(PROOF_CD,'''') ='''') or  (PROOF_CD ='''') and (isnull(REPORT_YN,''N'') =''Y'') then ''1'' ');
            Sql.Add('      when ( isnull(PROOF_CD,'''') ='''') or  (PROOF_CD ='''') and (isnull(REPORT_YN,''N'') =''N'') then ''5''  ');
            Sql.Add(' else PROOF_CD end                                                                                     ');
///2010.01.27 의료증빙코드 추가 -end
            Sql.Add('             ) C, GBSALBCT D                   ');
            Sql.Add('  WHERE 1 = 1                                                                ');
            Sql.Add('  AND A.ADJMT_DT LIKE ' + '''' + Trim(ADJ_YEAR) + '%'' ');
            Sql.Add('  AND A.ID NOT IN (SELECT DISTINCT ID FROM GBYRADJMT_COMP WHERE ADJMT_YR  = ' + QuotedStr(Trim(ADJ_YEAR)) + ')      ');
            if Trim(ts_id) <> '' then
               Sql.Add('  AND  A.ID = ' + '''' + Trim(ts_id) + '''      ');
            Sql.Add('  AND A.ID = B.ID                                                            ');
            Sql.Add('  AND SUBSTRING(A.ADJMT_DT,1,4) = B.YEAR                                     ');
            Sql.Add('  AND A.ID = C.ID                                                            ');
            Sql.Add('  AND SUBSTRING(A.ADJMT_DT,1,4) = C.ADJMT_YR                                 ');
            Sql.Add('  AND B.ID = C.ID                                                            ');
            Sql.Add('  AND B.SSN = C.SSN                                                          ');
            Sql.Add('  AND A.MEDI_AMT > 2000000                                                   ');
            Sql.Add('  AND A.ID = D.ID                                                            ');
            Sql.EndUpdate;
            m_Memo.Text := '';
            m_Memo.Text := Sql.Text;
            Open;
         except
            on E: Exception do
            begin
               s_ReturnMsg := 'select Error !.  의료정보실로 문의';
               m_ListBox.Items.Add(s_ReturnMsg);
               m_ListBox.Refresh;
               AQuery.Destroy;
            end;
         end;
      end;
      if AQuery.RecordCount > 0 then
      begin
         AQuery.First;
         while not AQuery.Eof do
         begin
            clear_all_variables;
            tad_FAMLY_CD := AQuery.FieldByName('tad_FAMLY_CD').AsString;

            if tad_FAMLY_CD = '01' then
               tad_FAMLY_CD := '0'
            else if (Trim(tad_FAMLY_CD) = '03') or
               (Trim(tad_FAMLY_CD) = '04') or
               (Trim(tad_FAMLY_CD) = '50') or
               (Trim(tad_FAMLY_CD) = '51') then
               tad_FAMLY_CD := '1'
            else if (Trim(tad_FAMLY_CD) = '10') or
               (Trim(tad_FAMLY_CD) = '11') or
               (Trim(tad_FAMLY_CD) = '12') or
               (Trim(tad_FAMLY_CD) = '13') or
               (Trim(tad_FAMLY_CD) = '52') or
               (Trim(tad_FAMLY_CD) = '53') or
               (Trim(tad_FAMLY_CD) = '58') or
               (Trim(tad_FAMLY_CD) = '59') then
               tad_FAMLY_CD := '2'
            else if (Trim(tad_FAMLY_CD) = '02') or
               (Trim(tad_FAMLY_CD) = '07') then
               tad_FAMLY_CD := '3'
///2010.01.26
            else if (Trim(tad_FAMLY_CD) = '05')or (Trim(tad_FAMLY_CD) = '05-1') then
               tad_FAMLY_CD := '4'
            else if (Trim(tad_FAMLY_CD) = '20') or
               (Trim(tad_FAMLY_CD) = '22') or
               (Trim(tad_FAMLY_CD) = '32') or
               (Trim(tad_FAMLY_CD) = '80') or
               (Trim(tad_FAMLY_CD) = '81') or
               (Trim(tad_FAMLY_CD) = '82') or
               (Trim(tad_FAMLY_CD) = 'B1') then
               tad_FAMLY_CD := '6'
            else
               tad_FAMLY_CD := '7';

{//2010.01.26 가족관계코드 변경 2009년까지 사용본
            else if (Trim(tad_FAMLY_CD) = '05') then
               tad_FAMLY_CD := '4'
            else if (Trim(tad_FAMLY_CD) = '20') or
               (Trim(tad_FAMLY_CD) = '22') or
               (Trim(tad_FAMLY_CD) = '32') or
               (Trim(tad_FAMLY_CD) = '80') or
               (Trim(tad_FAMLY_CD) = '81') or
               (Trim(tad_FAMLY_CD) = '82') or
               (Trim(tad_FAMLY_CD) = 'B1') then
               tad_FAMLY_CD := '5'
            else
               tad_FAMLY_CD := '6';
//2010.01.26 가족관계코드 변경 2009년까지 사용본}
{
            if tad_FAMLY_CD = '01' then
               tad_FAMLY_CD := '0'
            else if (Trim(tad_FAMLY_CD) = '01') or
               (Trim(tad_FAMLY_CD) = '03') or
               (Trim(tad_FAMLY_CD) = '04') or
               (Trim(tad_FAMLY_CD) = '05') then
               tad_FAMLY_CD := '1'
            else if (Trim(tad_FAMLY_CD) = '10') or
               (Trim(tad_FAMLY_CD) = '11') or
               (Trim(tad_FAMLY_CD) = '12') or
               (Trim(tad_FAMLY_CD) = '13') then
               tad_FAMLY_CD := '2'
            else if (Trim(tad_FAMLY_CD) = '02') or
               (Trim(tad_FAMLY_CD) = '07') then
               tad_FAMLY_CD := '3'
            else if (Trim(tad_FAMLY_CD) = '20') or
               (Trim(tad_FAMLY_CD) = '30') or
               (Trim(tad_FAMLY_CD) = '32') or
               (Trim(tad_FAMLY_CD) = '22') or
               (Trim(tad_FAMLY_CD) = '82') then
               tad_FAMLY_CD := '5'
            else if (Trim(tad_FAMLY_CD) = 'A7') then
               tad_FAMLY_CD := '6'
            else
               tad_FAMLY_CD := '4';
}
            if ((AQuery.FieldByName('tad_CRIPPLE').AsString = '1') or
               (tad_FAMLY_CD = '01') or
               (AQuery.FieldByName('tad_OLD_SPRT').AsString = '1')) then
               tad_FAMLY_CD2 := '1'
            else
               tad_FAMLY_CD2 := '2';

            Temp_String := '';
            //1. 레코드구분  X(1)
            Temp_String := Format('%1s', ['A']) + ///*   레코드구분                x(  1) */
            //2. 자료구분  9(2)
            Format('%2s', ['26']) + ///*   자료구분                  9(  2) */
            //3. 세무서  X(3)
            Format('%3s', [Trim(t_OFFICE)]) + ///* 세무서          X(3)*/
            //4. 일련번호  9(6)
            Replace(Format('%6s', [FloatToStr(B_HUN_CNT)]), ' ', '0') + ///*   주(현)제출건수(C레코드수) 9(  7) */
            //5. 제출년월일  9(8)
            Format('%8s', [Trim(SUR_DT)]) + ///*  제출일                     9(  8) */
            //6. 사업자등록번호   9(8)
            Format('%10s', [Trim(t_ACCOUNT)]) + ///* 사업자등록번호       9( 8) */
            //7. 홈텍스ID X(20)
            Format('%20s', ['']) + ///*  홈텍스ID X(20) */
            //8. 세무프로그램코드       x( 4)
            Format('%4s', ['9000']) + ///*   세무프로그램코드       x( 4) */
            //9.징수의무자 사업번호       x( 10) */
            Format('%10s', [Trim(t_ACCOUNT)]) + ///*   징수의무자 사업번호       x( 10) */
             //10.업체명   X(40)
            Format('%40s', [Trim(t_JINGBUB)]) + ///*   업체명   X(40)                x( 30) */
             //11.소득자의 주민등록번호  X(13)
            Format('%13s', [Trim(AQuery.FieldByName('tad_SSN').AsString)]) +
             //12.내외국인코드  9(1)
            Format('%1s', ['1']) +
               //13. 소득자 성명  X(30)                      X(30) */
            Format('%30s', [Trim(AQuery.FieldByName('tad_NM').AsString)]) + ///*   전화번호                  x( 15) */
             //14.지급처사업자등록번호X(10)
            Replace(Format('%10s', [Trim(AQuery.FieldByName('tad_COMP_ID').AsString)]), '-', '') +
            //15.지급처상호 X(40) */
            Format('%40s', [Trim(AQuery.FieldByName('tad_COMP_NM').AsString)]) +

{
            Replace(Format('%5s', ['']), ' ', '0') +
            // 신용카드 등 지급건수(2006년도 까지는 현금 의료비와 카드 의료비 구분이 없음) //
            Replace(Format('%11s', ['']), ' ', '0') +
            // 신용카드 등 지급금액(2006년도 까지는 현금 의료비와 카드 의료비 구분이 없음) //
}
        ///2010.01.27  16.의료증빙코드 2008년도 신설 : 국세청장이 제공하는 의료비 1, 기타 의료비 5 나머지는 신경쓰지 않기로 한다. //
            Replace(Format('%1s', [FloatToStr(AQuery.FieldByName('tad_PROOF_CD').AsFloat)]), ' ', '0') +

{///2010.01.27 2009년도 까지 사용본
            Replace(Format('%1s', [FloatToStr(AQuery.FieldByName('tad_REPORT_YN').AsFloat)]), ' ', '0') +
            // 의료증빙코드 2008년도 신설 : 국세청장이 제공하는 의료비 1, 기타 의료비 5 나머지는 신경쓰지 않기로 한다. //
///2010.01.27 2009년도 까지 사용본}
             //17.건수  9(5)
            Replace(Format('%5s', [FloatToStr(AQuery.FieldByName('tad_MED_CNT').AsFloat)]), ' ', '0') +
            // 현금 등 지급건수 (2006년도 까지는 현금 의료비와 카드 의료비 구분이 없음) 단, 2006년도는 현금에 넣기로 한다. //

             //18.지급금액 9(11)
            Replace(Format('%11s', [FloatToStr(AQuery.FieldByName('tad_ADJ_AMT').AsFloat)]), ' ', '0') +
            // 현금 등 지급금액 (2006년도 까지는 현금 의료비와 카드 의료비 구분이 없음) 단, 2006년도는 현금에 넣기로 한다. //

            ///*   주(현)제출건수(C레코드수) 9(  7) */
            // Format('%1s', [Trim(tad_FAMLY_CD)]) + ///*   자료 수정 코드            x(  1) */

            ///19.주민등록번호 X(13)
            Format('%13s', [Trim(AQuery.FieldByName('tad_FAMILY_SSN').AsString)]) +
            //20.내외국인코드 9(1)
            Format('%1s', ['1']) +
           //21.본인등 해당여부  9(1)
            Format('%1s', [Trim(tad_FAMLY_CD2)]) + ///*  본인등 해당여부  9(1)          x(  1) */
           ///2010.01.27 2009년 추가
           ///22. 제출대상기간코드 9(1)
            Format('%1s', ['1']) +
            ///23.공란  X(19)
            Format('%19s', ['']); ///*   공란            x(  19) */

{///2010.01.27 2009년까지 사용본   22번이었음
            Format('%20s', ['']); ///*   공란            x(  4) */
///2010.01.27 2009년까지 사용본}
            WriteLn(fp, Temp_String);
            s_ReturnMsg := '* 의료비명세 출력 - ' + AQuery.FieldByName('tad_ID').AsString + '  *';
            m_ListBox.Items.Add(s_ReturnMsg);
            m_ListBox.Refresh;

            INC(B_HUN_CNT);
            AQuery.Next;
         end;
      end;
   finally
      AQuery.Close;
      AQuery.Destroy;
   end;
end;

procedure read_data2;
var
   cnt: Integer;
   i_SODUK_M: Double;
   Temp_String: string;
   AQuery: TADOQuery;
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

      AQuery := TADOQuery.Create(Application);
      AQuery.Connection := GBDMS.ADOConnection1;

      with AQuery do
      begin
         try
            //            Sql.BeginUpdate;
            Sql.Clear;
            {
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
                        Sql.Add('    AND A.ADJMT_YR||''1231'' = B.ADJMT_DT             ');
                        Sql.Add('    AND B.GIFT_AMT > 2000000                          ');
            //            Sql.EndUpdate;
            }
            Sql.Add('  SELECT A.ID                         tad_ID , ');
{//2010.01.28  2009년까지 사용본
            Sql.Add('         A.SSN                        tad_SSN , ');
            Sql.Add('         A.NM                         tad_NM , ');
//2010.01.28  2009년까지 사용본}
///2009년부터 가족 기부금 가능 직계비속까지  -start
            Sql.Add('         C.SSN                        tad_SSN , ');
            Sql.Add('         C.FAMLY_NM                   tad_NM, ');
///2009년부터 가족 기부금 가능 직계비속까지  end
            Sql.Add('         C.GIFT_CLS                   tad_GIFT_CLS, ');
            Sql.Add('         LTRIM(C.GIFT_ID)             tad_GIFT_ID,  ');
            Sql.Add('         LTRIM(RTRIM(C.GIFT_NM))      tad_GIFT_NM,  ');
            Sql.Add('         C.ADJ_AMT                    tad_ADJ_AMT,  ');
            Sql.Add('         C.MED_CNT                    tad_GIFT_CNT,  ');
            Sql.Add('         C.RECEIPT_NO                 tad_RECEIPT_NO  ');
///2010.01.27 가족코드추가  -start
            Sql.Add('        , C.FAMLY_CD                  tad_FAMLY_CD   ');
///2010.01.27 가족코드추가  -end
            Sql.Add('  FROM GBYRADJMT A,                                 ');
            Sql.Add('  (SELECT ID,ADJMT_YR,GIFT_CLS,FAMLY_CD,SSN,FAMLY_NM,str_replace(RTRIM(GIFT_ID),''-'',NULL) GIFT_ID,GIFT_NM,RECEIPT_NO,SUM(ADJMT_AMT) ADJ_AMT, COUNT(*) MED_CNT FROM GBYRADJT_MGIFT ');
            Sql.Add('  GROUP BY ID,ADJMT_YR,GIFT_CLS,FAMLY_CD,SSN,FAMLY_NM,GIFT_ID,GIFT_NM,RECEIPT_NO ) C  ');
            Sql.Add('  WHERE 1 = 1                                        ');
            Sql.Add('  AND A.ADJMT_DT LIKE  ' + '''' + Trim(ADJ_YEAR) + '%'' ');
            Sql.Add('  AND A.ID NOT IN (SELECT DISTINCT ID FROM GBYRADJMT_COMP WHERE ADJMT_YR  = ' + QuotedStr(Trim(ADJ_YEAR)) + ')      ');
            if Trim(ts_id) <> '' then
               Sql.Add('  AND  A.ID = ' + '''' + Trim(ts_id) + '''  ');
            Sql.Add('  AND A.ID = C.ID                           ');
            Sql.Add('  AND A.ADJMT_DT   = C.ADJMT_YR||''1231''   ');
            Sql.Add('  AND (A.GIFT_AMT + GOVE_GIFT) > 1000000    ');
            // 2008년도 개정 : 기부금이 100만원 이상인자에 한하여 기부금명세서 제출..(2007년도는 200만원 이상이였음.)

            m_Memo.Text := '';
            m_Memo.Text := Sql.Text;
            SQLWriter(AQuery);
            AQuery.Open;
         except
            on E: Exception do
            begin
               s_ReturnMsg := 'select Error !.  의료정보실로 문의';
               m_ListBox.Items.Add(s_ReturnMsg);
               m_ListBox.Refresh;
               //AQuery.Destroy;
            end;
         end;
      end;
      if AQuery.RecordCount > 0 then
      begin
         AQuery.First;
         while not AQuery.Eof do
         begin
            clear_all_variables;
///2010.01.27 가족코드추가  -start
          tad_FAMLY_CD := AQuery.FieldByName('tad_FAMLY_CD').AsString;

            if tad_FAMLY_CD = '01' then
               tad_FAMLY_CD := '1'      //본인
            else if (Trim(tad_FAMLY_CD) = '02') or
               (Trim(tad_FAMLY_CD) = '07') then
               tad_FAMLY_CD := '2'       //배우자
            else if (Trim(tad_FAMLY_CD) = '05')or (Trim(tad_FAMLY_CD) = '05-1') then
               tad_FAMLY_CD := '3';       //직계비속
///2010.01.27

            Temp_String := '';
            ///1. 레코드구분   X(1)
            Temp_String := Temp_String + Format('%1s', ['A']); ///*   레코드구분                x(  1) */
            ///2. 자료구분   9(2)
            Temp_String := Temp_String + Format('%2s', ['27']); ///*   자료구분                  9(  2) */
            ///3.세무서   X(3)
            Temp_String := Temp_String + Format('%3s', [Trim(t_OFFICE)]); ///*  세무서        X(3) */
            ///4.일년번호   9(7)
            Temp_String := Temp_String + Replace(Format('%7s', [FloatToStr(B_HUN_CNT)]), ' ', '0');
            //5.제출년월일 9(8)
            Temp_String := Temp_String + Format('%8s', [Trim(SUR_DT)]); ///*  제출일                     9(  8) */
            //6.사업자등록번호 X(10)
            Temp_String := Temp_String + Format('%10s', [Trim(t_ACCOUNT)]); ///*  사업자등록번호 X(10)*/
            //7.홈텍스 ID X(20)
            Temp_String := Temp_String + Format('%20s', ['']); ///*  홈텍스 ID X(20) */
            //8.세무프로그램 코드  X(4)
            Temp_String := Temp_String + Format('%4s', ['9000']); ///*   무프로그램 코드  X(4)*/
             //9.사업자등록번호  X(10)
            Temp_String := Temp_String + Format('%10s', [Trim(t_ACCOUNT)]); ///*
            //10.상호 X(40)
               Temp_String := Temp_String + Format('%40s', [Trim(t_JINGBUB)]); ///*
           //11.소득자주민등록번호 X(13)
               Temp_String := Temp_String + Format('%13s', [Trim(AQuery.FieldByName('tad_SSN').AsString)]); ///*
            //12.내외국인 구분코드 9(1)
               Temp_String := Temp_String + Format('%1s', ['1']); ///*
            //13.성명 X(30)  담당자성명                      x( 70) */
               Temp_String := Temp_String + Format('%30s', [Trim(AQuery.FieldByName('tad_NM').AsString)]);
            //14.기부처 사업자 등록번호 혹은 주민등록번호  X(13)
               if Trim(AQuery.FieldByName('tad_GIFT_ID').AsString) <> '' then
                  Temp_String := Temp_String + Format('%13s', [Trim(AQuery.FieldByName('tad_GIFT_ID').AsString)])
               else
                  Temp_String := Temp_String + Format('%13s', [Trim(AQuery.FieldByName('tad_SSN').AsString)]); ///*
//                  Temp_String := Temp_String + Replace(Format('%13s', [Trim(AQuery.FieldByName('tad_SSN').AsString)]), '-', ''); ///*
               //Replace(Format('%13s', [Trim(AQuery.FieldByName('tad_GIFT_ID').AsString)]), '-', ''; ///*
               ///*   신고의무자(B레코드의 일련번호) 수    9(  5) */
             //15.기부처 상호 X(30)
               Temp_String := Temp_String + Format('%30s', [Trim(AQuery.FieldByName('tad_GIFT_NM').AsString)]);
               ///*

               // GIFT_CLS 가 30번과 31번이 2007년에 비해 세분화 되었으나 2008년도에는 발생하지 않았으므로 그냥 간다....2009.02.24
              //16.기부처 코드 X(2)
               Temp_String := Temp_String + Format('%2s', [Trim(AQuery.FieldByName('tad_GIFT_CLS').AsString)]);

              //17.건수 9(5)
               Temp_String := Temp_String + Replace(Format('%5s', [FloatToStr(AQuery.FieldByName('tad_GIFT_CNT').AsFloat)]), ' ', '0');
               ///*   주(현)제출건수(C레코드수) 9(  7) */

              //18.금액   9(13)
               Temp_String := Temp_String + Replace(Format('%13s', [FloatToStr(AQuery.FieldByName('tad_ADJ_AMT').AsFloat)]), ' ', '0');


               // 관계...2008년도도 본인에 대해서 처리 되었기 때문에 본인으로 설정..(본인:1, 배우자:2, 직계비속:3)
               //19.관계  X(1)
               Temp_String := Temp_String + Format('%1s',  [Trim(tad_FAMLY_CD)]); ///*

               // 20.   X(1)  내외국인 구분코드(내국인:1, 외국인:9)
               Temp_String := Temp_String + Format('%1s', ['1']); ///*
               //21. 기부자 성명  X(20)
               Temp_String := Temp_String + Format('%20s', [Trim(AQuery.FieldByName('tad_NM').AsString)]);

               // 주민등록번호(기부자의 주민등록번호기재 : 본인에 대해서만 등록이 가능하므로, 본인 주민번호를 가져온다.)
              //22. 기부자 주민등록번호 X(13)
               Temp_String := Temp_String + Format('%13s', [Trim(AQuery.FieldByName('tad_SSN').AsString)]); ///*


              //23. 과세기간시작일 9(8) 2008년 이월액 명세
               Temp_String := Temp_String + Format('%8s', [' ']); ///*
              //24. 과세기간종료일 9(8) 2008년 이월액 명세
               Temp_String := Temp_String + Format('%8s', [' ']); ///*
              //25. 이월액 9(13) 2008년 이월액 명세
               Temp_String := Temp_String + Replace(Format('%13s', [FloatToStr(0)]), ' ', '0');
              //26. 해당과세기간공제금액9(13) 2008년 이월액 명세
               Temp_String := Temp_String + Replace(Format('%13s', [FloatToStr(0)]), ' ', '0');
              //27. 이월액 잔액9(13) 2008년 이월액 명세
               Temp_String := Temp_String + Replace(Format('%13s', [FloatToStr(0)]), ' ', '0');

              //28. 과세기간시작일 9(8) 2009년 이월액 명세
               Temp_String := Temp_String + Format('%8s', [' ']); ///*
              //29. 과세기간종료일 9(8) 2009년 이월액 명세
               Temp_String := Temp_String + Format('%8s', [' ']); ///*
              //30. 이월액 9(13) 2009년 이월액 명세
               Temp_String := Temp_String + Replace(Format('%13s', [FloatToStr(0)]), ' ', '0');
              //31. 해당과세기간공제금액9(13) 2009년 이월액 명세
               Temp_String := Temp_String + Replace(Format('%13s', [FloatToStr(0)]), ' ', '0');
              //32. 이월액 잔액9(13) 2009년 이월액 명세
               Temp_String := Temp_String + Replace(Format('%13s', [FloatToStr(0)]), ' ', '0');
              //33.제출대상기간코드  9(1)
                Temp_String :=Temp_String + Format('%1s', ['1']) ;
              //34.공란  X(62)  2009년도 X(118)
               Temp_String := Temp_String + Format('%62s', [' ']);
               
               WriteLn(fp, Temp_String);
               s_ReturnMsg := '* 기부금명세 출력 - ' + AQuery.FieldByName('tad_ID').AsString + '  *';
               m_ListBox.Items.Add(s_ReturnMsg);
               m_ListBox.Refresh;

               INC(B_HUN_CNT);
               AQuery.Next;
         end;
      end;
   finally
      AQuery.Close;
      AQuery.Destroy;
   end;
end;

procedure clear_all_variables;
begin
   tad_ID := '';
   tad_YEAR_DT := '';
   tad_FAMLY_NM := '';
   tad_FAMLY_CD := '';
   tad_FAMLY_CD2 := '';
   tad_SSN := '';
   tad_CRIPPLE_KB := '';
   tad_J_NO := '';
   tad_J_NM := '';
   tad_GUNSU := 0;
   tad_J_MONEY := 0;
   tad_CONTENT := '';
end;

end.

