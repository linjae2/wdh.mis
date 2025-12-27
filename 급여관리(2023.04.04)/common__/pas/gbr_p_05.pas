{/*****************************************************************************
|    1. SYSTEM 명      : 급여관리                                            |
|    2. SUB-SYSTEM 명  : 퇴직                                                |
|    3. PROGRAM    명  : 국세청 RECORD 생성                                  |
|    4. PROGRAM    ID  : gbr_p_05.pc                                         |
|    5. 작   성    일  : 1999.10.18              작 성 자 :                  |
|    6. 1 차 수 정 일  :                         수 정 자 :                  |
|    7. 환         경  : DEC, UNIX, Entera, Oracle                           |
|    8. Make File      : Makefile / gbr_p_05.def                             |
*****************************************************************************/}
unit gbr_p_05;

interface


uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    ExtCtrls, StdCtrls,ComCtrls, DB, Variants,DBTables,SERPCOMM,ADODB;


var
     ADJMT_YY       : String;    //*  퇴직금 작업 년도                 */
     SVG_FILENAME   : String;    //*  생성될 파일명                    */
     tem_ZIPCODE    : String;    //*  우편번호                        */
     make_cnt       : Double;    //* 자료건수        */
     fp             : TextFile;
     g_error        : Integer;
     m_Memo         : TMemo;
     m_ListBox      : TListBox;
     sMessageStr    : String;


     Function  gbr_calc05_proc( oerrmsg      ,
                                iadjmt_yy    ,
                                isvg_filename : String ;
                                iMemo : TMemo ;
                                iListBox : TListBox) : Double;
     Function fn_AB_record : Boolean;
     Function fn_C_record : Boolean;

implementation

uses mUtils,GBDMT;


Function  gbr_calc05_proc( oerrmsg      ,
                           iadjmt_yy    ,
                           isvg_filename : String ;
                           iMemo  : TMemo ;
                           iListBox : TListBox) : Double;
begin
     ADJMT_YY   :=  iadjmt_yy;
     SVG_FILENAME := isvg_filename;
     m_Memo   :=  iMemo;
     m_ListBox   :=  iListBox;
     sMessageStr  := '';

     {///* output file create                   */
     if  ( (fp = fopen( SVG_FILENAME.arr, "w" )) ==  NULL )
     begin
          printf("\n 0001. output sam file creation error" );
          sprintf(errormsg, "output sam file creation error!!!" );
          strcat (errormsg, "화일명을 확인하십시요." );

          *oerrmsg = errormsg;

          return ( -1L ) ; /* Error Message를 보여주기 위한 리턴값*/
     end; }

     ///***** A,B Record 생성 *****/
     AssignFile( fp, SVG_FILENAME );
     rewrite(fp);

     if ( fn_AB_record = False ) then
     begin
         sMessageStr := '<A,B Record 생성 오류>';
         m_ListBox.Items.Add(sMessageStr);
         Result := -1;
     end;

     ///***** C Record 생성 *****/
     if ( fn_C_record = False ) then
     begin
         sMessageStr := '<C Record 생성 오류>';
         m_ListBox.Items.Add(sMessageStr);
         Result := -1;
     end;

     CloseFile(fp);

     sMessageStr := '국세청보고자료 ' + FloatToStr(make_cnt) + '건  생성 되었습니다.';
     m_ListBox.Items.Add(sMessageStr);
     Result :=  make_cnt ;
end;


{/*----------------------------------------------------------------------------*
 *  A,B Record 생성                                                           *
 *----------------------------------------------------------------------------*/}
Function fn_AB_record : Boolean;
var
     icnt : Integer;
     lret_mony, lgatax, lres_tax : Double;
     sYMD,Temp_String   : String;
begin
     //int  icnt;       /* 인원수 */
     //long lret_mony,  /* 퇴직금 + 명예퇴직수당 + 퇴직수당 */
     //     lgatax,     /* 갑근세 */
     //     lres_tax;   /* 주민세 */
     //char sYMD[9];    /* 세무보고일 */

     ///* 작업년도 + 1 */
     sYMD := FloatToStr(StrToFloat(ADJMT_YY) + 1);

     ///***** A Record 생성 *****/
     {
     fprintf( fp, "%1s %2s %3s %8s %1s %6s %10s %-40s %13s %-30s %-10s %-70s %-15s %05d %3s %1s %1s %191s\n",
                  "A"                       ,
                  "22"                      ,
                  "208"                     ,
                  sYMD                      ,
                  "2"                       ,
                  ""                        ,
                  "2088201633"              ,
                  "서울대학교병원"          ,
                  "1101330000634"           ,
                  "박용현"                  ,
                  "110460"                  ,
                  "서울  종로구  연건동  ２８번지",
                  "02-760-2716"             ,
                  1                         ,
                  "101"                     ,
                  "2"                       ,
                  ""                        ,
                  ""
              ) ;
     }
     Temp_String := '';
     Temp_String := Temp_String  + 'A';
     Temp_String := Temp_String  + '22';
     Temp_String := Temp_String  + '101';
     Temp_String := Temp_String  + f_SpaceFillString(8,sYMD);
     Temp_String := Temp_String  + '2';
     Temp_String := Temp_String  + '      ';
     Temp_String := Temp_String  + '                    ';
     Temp_String := Temp_String  + '9000';
//     Temp_String := Temp_String  + '2088201633';
     Temp_String := Temp_String  + '1018211655';
     Temp_String := Temp_String  + f_SpaceFillString(40,'서울대학교치과병원');
//     Temp_String := Temp_String  + '1101330000634';
     Temp_String := Temp_String  + f_SpaceFillString(30,'서울대학교치과병원총무과');
     Temp_String := Temp_String  + f_SpaceFillString(30,'신정선');
//     Temp_String := Temp_String  + '110460';
//     Temp_String := Temp_String  + f_SpaceFillString(70,'서울  종로구  연건동  ２８번지');
     Temp_String := Temp_String  + f_SpaceFillString(15,'02-2072-1627');
//     Temp_String := Temp_String  + f_SpaceFillString(5,'1');
     Temp_String := Temp_String  + Replace(Format('%5s', ['1']), ' ', '0');
     Temp_String := Temp_String  + '101';
     Temp_String := Temp_String  + '2';
     Temp_String := Temp_String  + f_SpaceFillString(281,'');
     writeln(fp, Temp_String );

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;
     // /* 해당 년도의 퇴직자 정보 */
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add('  SELECT  COUNT(ID)                           icnt,  /* 인원수   */      ');
          Sql.Add('          SUM(RET_MONY + HRET_ALW + RET_ALW)  lret_mony,  /* 총퇴직금 */ ');
          Sql.Add('          SUM(GATAX)                          lgatax,  /* 갑근세   */    ');
          Sql.Add('          SUM(RES_TAX)                        lres_tax  /* 주민세   */   ');
          Sql.Add('   FROM (                        ');
          Sql.Add('        SELECT  ID,              ');
          Sql.Add('                RET_MONY,        ');
          Sql.Add('                HRET_ALW,        ');
          Sql.Add('                RET_ALW,         ');
          Sql.Add('                GATAX,           ');
          Sql.Add('                RES_TAX          ');
          Sql.Add('          FROM GBRETIRT          ');
          Sql.Add('        WHERE ADJMT_DT LIKE ' + '''' + Trim(ADJMT_YY) + '%''  ');
          Sql.Add('        UNION                    ');
          Sql.Add('        SELECT  ID,              ');
          Sql.Add('                RET_MONY,        ');
          Sql.Add('                0,               ');
          Sql.Add('                RET_ALW,         ');
          Sql.Add('                GATAX,           ');
          Sql.Add('                RES_TAX          ');
          Sql.Add('          FROM  GBRETMIT         ');
          Sql.Add('         WHERE  ADJMT_DT LIKE ' + '''' + Trim(ADJMT_YY) + '%'') A  ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
     end;
     if Query1.RecordCount > 0 then
     begin
          {/***** B Record 생성 *****/
          fprintf( fp, "%1s %2s %3s %06d %10s %-40s %-30s %13s %-10s %-70s %07d %07d %014ld %013ld %013ld %013ld %013ld %013ld %1s %131s\n",
                  "B"                       , 1
                  "22"                      , 2
                  "208"                     , 3
                  1                         , 6
                  "2088201633"              , 10
                  "서울대학교병원"          , 40
                  "박용현"                  , 30
                  "1101330000634"           , 13
                  "110460"                  , 10
                  "서울  종로구  연건동  ２８번지", 70
                  icnt                      ,  7
                  0                         ,  7
                  lret_mony                 ,  14
                  lgatax                    ,  13
                  0                         , 13
                  0                         , 13
                  lres_tax                  , 13
                  lgatax + lres_tax         , 13
                  ""                        , 1
                  ""                          13
              ); }

          Temp_String := '';
          Temp_String := Temp_String  + 'B';
          Temp_String := Temp_String  + '22';
          Temp_String := Temp_String  + '101';
          Temp_String := Temp_String  + Replace(Format('%6s', ['1']), ' ', '0');
          Temp_String := Temp_String  + f_SpaceFillString(10,'1018211655');
          Temp_String := Temp_String  + f_SpaceFillString(40,'서울대학교치과병원');
          Temp_String := Temp_String  + f_SpaceFillString(30,'장영일');
          Temp_String := Temp_String  + f_SpaceFillString(13,'1101710029767');
//          Temp_String := Temp_String  + f_SpaceFillString(10,'110460');
//          Temp_String := Temp_String  + f_SpaceFillString(70,'서울  종로구  연건동  ２８번지');
          Temp_String := Temp_String  + f_SpaceFillString(7,FloatToStr(Query1.FieldByName('icnt').AsFloat));
//          Temp_String := Temp_String  + f_SpaceFillString(7,'0');
          Temp_String := Temp_String + Replace(Format('%7s', ['']), ' ', '0');
          Temp_String := Temp_String  + f_SpaceFillString(14,FloatToStr(Query1.FieldByName('lret_mony').AsFloat));
          Temp_String := Temp_String  + f_SpaceFillString(13,FloatToStr(Query1.FieldByName('lgatax').AsFloat));
//          Temp_String := Temp_String  + f_SpaceFillString(13,'0');
          Temp_String := Temp_String + Replace(Format('%13s', ['']), ' ', '0');
          Temp_String := Temp_String  + f_SpaceFillString(13,FloatToStr(Query1.FieldByName('lres_tax').AsFloat));
//          Temp_String := Temp_String  + f_SpaceFillString(13,'0');
//          Temp_String := Temp_String + Format('%10s', ['0']);
          Temp_String := Temp_String + Format('%13s', ['0']);
          Temp_String := Temp_String  + f_SpaceFillString(13,FloatToStr(Query1.FieldByName('lgatax').AsFloat + Query1.FieldByName('lres_tax').AsFloat));
          Temp_String := Temp_String  + f_SpaceFillString(262,'');
//          Temp_String := Temp_String  + f_SpaceFillString(13,'');
          writeln(fp, Temp_String );

          Result  := True;
     end;
     Query1.Close;
     Query1.Free;
end;


{/*----------------------------------------------------------------------------*
 *  C Record 생성                                                             *
 *----------------------------------------------------------------------------*/}
Function fn_C_record : Boolean;
var
     lret_mony : Double;
     Temp_String : String;
begin
     make_cnt := 0;

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GBDMS.ADOConnection1;

      ///* 퇴직내역 TABLE을 읽는다 */
      with Query1 do
      begin
          Sql.Clear;
          Sql.Add('SELECT /*+ rule */                                                                              ');
          Sql.Add('       A.ID                 trt_ID                  ,     /*P 개인번호                       */ ');
          Sql.Add('       RET_DT               trt_RET_DT              ,     /*  퇴직일자                       */ ');
          Sql.Add('       MID_RET_DT           trt_MID_RET_DT          ,     /*  중간정산일자                   */ ');
          Sql.Add('       ADJMT_DT             trt_ADJMT_DT            ,     /*  작업일자                       */ ');
          Sql.Add('       JOBTYPE_CD           trt_JOBTYPE_CD          ,     /*  직종코드                       */ ');
          Sql.Add('       NM                   trt_NM                  ,     /*  성명                           */ ');     
          Sql.Add('       SSN                  trt_SSN                 ,     /*  주민등록번호                   */ ');
          Sql.Add('       JOBTYPE1_CD          trt_JOBTYPE1_CD         ,     /*  직종구분                       */ ');
          Sql.Add('       POSRK_CD             trt_POSRK_CD            ,     /*  직급코드                       */ ');
          Sql.Add('       COST_UNT_CD          trt_COST_UNT_CD         ,     /*  책임회계단위코드               */ ');
          Sql.Add('       CU_DUTY_CD           trt_CU_DUTY_CD          ,     /*  현재직책코드                   */ ');
          Sql.Add('       PYSTEP               trt_PYSTEP              ,     /*  호봉                           */ ');
          Sql.Add('       IN_HOSPI_DT          trt_IN_HOSPI_DT         ,     /*  입사일자                       */ ');
          Sql.Add('       TELEPHONE            trt_TELEPHONE           ,     /*  연락처                         */ ');
          Sql.Add('       ADDR_ZIP             tem_ZIPCODE             ,     /*  우편번호                       */ ');
          Sql.Add('       ADDR                 trt_ADDR                ,     /*  주소                           */ ');
          Sql.Add('       RET_RSN              trt_RET_RSN             ,     /*  퇴직사유                       */ ');
          Sql.Add('       T_WK_DAYS            trt_T_WK_DAYS           ,     /*  총근무일수                     */ ');
          Sql.Add('       RET_ALW              trt_RET_ALW             ,     /*  퇴직수당                       */ ');
          Sql.Add('       RET_INCM_D           trt_RET_INCM_D          ,     /*  퇴직소득공제                   */ ');
          Sql.Add('       RET_INCM_T           trt_RET_INCM_T          ,     /*  퇴직소득과세표준               */ ');
          Sql.Add('       AVR_TAXST            trt_AVR_TAXST           ,     /*  연평균과세표준                 */ ');
          Sql.Add('       EXP_WORKAT           trt_EXP_WORKAT          ,     /*  연평균과산출세액               */ ');
          Sql.Add('       COMPUT_TAX           trt_COMPUT_TAX          ,     /*  산출세액                       */ ');
          Sql.Add('       TAXD                 trt_TAXD                ,     /*  세액공제                       */ ');
          Sql.Add('       GATAX                trt_GATAX               ,     /*  갑근세                         */ ');
          Sql.Add('       RES_TAX              trt_RES_TAX             ,     /*  주민세                         */ ');
          Sql.Add('       PA_MON_CNT           trt_PA_MON_CNT          ,     /*  파견월수                       */ ');
          Sql.Add('       ACCU_MON             trt_ACCU_MON            ,     /*  누적월수                       */ ');
          Sql.Add('       ACCU_YR              trt_ACCU_YR             ,     /*  누적년수                       */ ');
          Sql.Add('       RETMN_APP            trt_RETMN_APP           ,     /*  퇴직금적용율                   */ ');
          Sql.Add('       HRET_YN              trt_HRET_YN             ,     /*  명예퇴직여부                   */ ');
          Sql.Add('       HRET_ALW             trt_HRET_ALW            ,     /*  명예퇴직수당                   */ ');
          Sql.Add('       RINSU_MONY           trt_RINSU_MONY          ,     /*  단체퇴직보험금                 */ ');
          Sql.Add('       YMVAC                trt_YMVAC               ,     /*  년월차                         */ ');
          Sql.Add('       AVR_SALARY           trt_AVR_SALARY          ,     /*  평균임금                       */ ');
          Sql.Add('       RET_MONY             trt_RET_MONY            ,     /*  퇴직금                         */ ');
          Sql.Add('       B_OTH_PY             trt_B_OTH_PY            ,     /*  상여금별도지급                 */ ');
          Sql.Add('       HOLI_PY              trt_HOLI_PY             ,     /*  휴일별도지급                   */ ');
          Sql.Add('       OT_PY                trt_OT_PY               ,     /*  시간외별도지급                 */ ');
          Sql.Add('       NGT_PY               trt_NGT_PY              ,     /*  야간별도지급                   */ ');
          Sql.Add('       NPEN_BON             trt_NPEN_BON            ,     /*  퇴직전환금본인부담             */ ');
          Sql.Add('       NPEN_PA              trt_NPEN_PA             ,     /*  퇴직전환금파견부담             */ ');
          Sql.Add('       MEAL_SPRT_RET        trt_MEAL_SPRT_RET       ,     /*  급식비 환입                    */ ');
          Sql.Add('       TRAF_SPRT_RET        trt_TRAF_SPRT_RET       ,     /*  교통비 환입                    */ ');
          Sql.Add('       NOREST_RET           trt_NOREST_RET          ,     /*  월차수당                       */ ');
          Sql.Add('       CAREINS_MN           trt_CAREINS_MN          ,     /*  의료보험료                     */ ');
          Sql.Add('       PY_RET               trt_PY_RET              ,     /*  급여환입                       */ ');
          Sql.Add('       TAX_RET              trt_TAX_RET             ,     /*  세액공제(환입)                 */ ');
          Sql.Add('       CREDIT_ATTMONY       trt_CREDIT_ATTMONY      ,     /*  채권압류금                     */ ');
          Sql.Add('       EMP_INS              trt_EMP_INS             ,     /*  고용보험료                     */ ');
          Sql.Add('       NORMAL_SAL           trt_NORMAL_SAL          ,     /*  통상임금                       */ ');
          Sql.Add('       REAL_RET_MN          trt_REAL_RET_MN         ,     /*  퇴직금실입금액                 */ ');
          Sql.Add('       RPT_ACCU_MON         trt_RPT_ACCU_MON        ,     /*  원천징수용 누적월수            */ ');
          Sql.Add('       RPT_ACCU_YR          trt_RPT_ACCU_YR         ,     /*  원천징수용 누적년수            */ ');
          Sql.Add('       RPT_MON_MONY         trt_RPT_MON_MONY        ,     /*  잔여개월분 금액                */ ');
          Sql.Add('       RPT_96_TERM          trt_RPT_96_TERM         ,     /*  임상교수직 96년이후 근무일수   */ ');
          Sql.Add('       RPT_HRET_RMD_MON     trt_RPT_HRET_RMD_MON    ,     /*  명예퇴직시 정년까지의 월수     */ ');
          Sql.Add('       RPT_RET_ALW_APP      trt_RPT_RET_ALW_APP     ,     /*  퇴직수당 적용율                */ ');
          Sql.Add('       RPT_BORA_RET_MONY    trt_RPT_BORA_RET_MONY   ,     /*  보라매부담 퇴직금              */ ');
          Sql.Add('       RPT_BORA_RET_ALW     trt_RPT_BORA_RET_ALW    ,     /*  보라매부담 퇴직수당            */ ');
          Sql.Add('       RPT_BORA_HRET_ALW    trt_RPT_BORA_HRET_ALW   ,     /*  보라매부담 명예퇴직수당        */ ');
          Sql.Add('       ( RET_MONY + HRET_ALW +  RET_ALW ) lret_mony  /*  퇴직금 + 명예퇴직수당 + 퇴직수당    */ ');
          Sql.Add('  FROM                                              ');
          Sql.Add('     ( /*중간정산 내역*/                            ');
          Sql.Add('       SELECT                  ID,                  ');
          Sql.Add('               MID_RET_DT      RET_DT,              ');
          Sql.Add('                               ADJMT_DT,            ');
          Sql.Add('                               MID_RET_DT,          ');
          Sql.Add('                               JOBTYPE_CD,          ');
          Sql.Add('                               NM,                  ');
          Sql.Add('                               SSN,                 ');
          Sql.Add('                               JOBTYPE1_CD,         ');
          Sql.Add('                               POSRK_CD,            ');
          Sql.Add('                               COST_UNT_CD,         ');
          Sql.Add('                               CU_DUTY_CD,          ');
          Sql.Add('                               PYSTEP,              ');
          Sql.Add('                               IN_HOSPI_DT,         ');
          Sql.Add('                               TELEPHONE,           ');
          Sql.Add('               ADDR            ADDRESS,             ');
          Sql.Add('                               RET_RSN,             ');
          Sql.Add('                               T_WK_DAYS,           ');
          Sql.Add('                               RET_ALW,             ');
          Sql.Add('                               RET_INCM_D,          ');
          Sql.Add('                               RET_INCM_T,          ');
          Sql.Add('                               AVR_TAXST,           ');
          Sql.Add('                               EXP_WORKAT,          ');
          Sql.Add('                               COMPUT_TAX,          ');
          Sql.Add('                               TAXD,                ');
          Sql.Add('                               GATAX,               ');
          Sql.Add('                               RES_TAX,             ');
          Sql.Add('                               DB_MON_CNT,          ');
          Sql.Add('                               PA_MON_CNT,          ');
          Sql.Add('                               ACCU_MON,            ');
          Sql.Add('                               ACCU_YR,             ');
          Sql.Add('                               RETMN_APP,           ');
          Sql.Add('               ''''            YEAR_YN,             ');
          Sql.Add('               ''''            HRET_YN,             ');
          Sql.Add('               0               HRET_ALW,            ');
          Sql.Add('                               RINSU_MONY,          ');
          Sql.Add('                               YMVAC,               ');
          Sql.Add('                               AVR_SALARY,          ');
          Sql.Add('                               RET_MONY,            ');
          Sql.Add('                               B_OTH_PY,            ');
          Sql.Add('                               HOLI_PY,             ');
          Sql.Add('                               OT_PY,               ');
          Sql.Add('                               NGT_PY,              ');
          Sql.Add('                               NPEN_BON,            ');
          Sql.Add('                               NPEN_PA,             ');
          Sql.Add('                               MEAL_SPRT_RET,       ');
          Sql.Add('                               TRAF_SPRT_RET,       ');
          Sql.Add('                               NOREST_RET,          ');
          Sql.Add('                               CAREINS_MN,          ');
          Sql.Add('                               PY_RET,              ');
          Sql.Add('                               TAX_RET,             ');
          Sql.Add('                               CREDIT_ATTMONY,      ');
          Sql.Add('                               EMP_INS,             ');
          Sql.Add('                               NORMAL_SAL,          ');
          Sql.Add('                               REAL_RET_MN,         ');
          Sql.Add('                               RPT_ACCU_MON,        ');
          Sql.Add('                               RPT_ACCU_YR,         ');
          Sql.Add('                               RPT_MON_MONY,        ');
          Sql.Add('                               RPT_MINUS_MONY,      ');
          Sql.Add('               0               RPT_96_TERM,         ');
          Sql.Add('               0               RPT_HRET_RMD_MON,    ');
          Sql.Add('                               RPT_RET_ALW_APP,     ');
          Sql.Add('                               RPT_BORA_RET_MONY,   ');
          Sql.Add('                               RPT_BORA_RET_ALW,    ');
          Sql.Add('               0               RPT_BORA_HRET_ALW,   ');
          Sql.Add('                               EDIT_DT,             ');
          Sql.Add('                               EDIT_ID              ');
          Sql.Add('         FROM  GBRETMIT                             ');
          Sql.Add('        WHERE  ADJMT_DT LIKE ' + '''' + Trim(ADJMT_YY) + '%''  ');
          Sql.Add('       UNION                                        ');
          Sql.Add('       /*퇴직내역*/                                 ');
          Sql.Add('       SELECT  ID,                                  ');
          Sql.Add('               RET_DT,                              ');
          Sql.Add('               ADJMT_DT,                            ');
          Sql.Add('               MID_RET_DT,                          ');
          Sql.Add('               JOBTYPE_CD,                          ');
          Sql.Add('               NM,                                  ');
          Sql.Add('               SSN,                                 ');
          Sql.Add('               JOBTYPE1_CD,                         ');
          Sql.Add('               POSRK_CD,                            ');
          Sql.Add('               COST_UNT_CD,                         ');
          Sql.Add('               CU_DUTY_CD,                          ');
          Sql.Add('               PYSTEP,                              ');
          Sql.Add('               IN_HOSPI_DT,                         ');
          Sql.Add('               TELEPHONE,                           ');
          Sql.Add('        ADDR   ADDRESS,                             ');
          Sql.Add('               RET_RSN,                             ');
          Sql.Add('               T_WK_DAYS,                           ');
          Sql.Add('               RET_ALW,                             ');
          Sql.Add('               RET_INCM_D,                          ');
          Sql.Add('               RET_INCM_T,                          ');
          Sql.Add('               AVR_TAXST,                           ');
          Sql.Add('               EXP_WORKAT,                          ');
          Sql.Add('               COMPUT_TAX,                          ');
          Sql.Add('               TAXD,                                ');
          Sql.Add('               GATAX,                               ');
          Sql.Add('               RES_TAX,                             ');
          Sql.Add('               DB_MON_CNT,                          ');
          Sql.Add('               PA_MON_CNT,                          ');
          Sql.Add('               ACCU_MON,                            ');
          Sql.Add('               ACCU_YR,                             ');
          Sql.Add('               RETMN_APP,                           ');
          Sql.Add('               YEAR_YN,                             ');
          Sql.Add('               HRET_YN,                             ');
          Sql.Add('               HRET_ALW,                            ');
          Sql.Add('               RINSU_MONY,                          ');
          Sql.Add('               YMVAC,                               ');
          Sql.Add('               AVR_SALARY,                          ');
          Sql.Add('               RET_MONY,                            ');
          Sql.Add('               B_OTH_PY,                            ');
          Sql.Add('               HOLI_PY,                             ');
          Sql.Add('               OT_PY,                               ');
          Sql.Add('               NGT_PY,                              ');
          Sql.Add('               NPEN_BON,                            ');
          Sql.Add('               NPEN_PA,                             ');
          Sql.Add('               MEAL_SPRT_RET,                       ');
          Sql.Add('               TRAF_SPRT_RET,                       ');
          Sql.Add('               NOREST_RET,                          ');
          Sql.Add('               CAREINS_MN,                          ');
          Sql.Add('               PY_RET,                              ');
          Sql.Add('               TAX_RET,                             ');
          Sql.Add('               CREDIT_ATTMONY,                      ');
          Sql.Add('               EMP_INS,                             ');
          Sql.Add('               NORMAL_SAL,                          ');
          Sql.Add('               REAL_RET_MN,                         ');
          Sql.Add('               RPT_ACCU_MON,                        ');
          Sql.Add('               RPT_ACCU_YR,                         ');
          Sql.Add('               RPT_MON_MONY,                        ');
          Sql.Add('               RPT_MINUS_MONY,                      ');
          Sql.Add('               RPT_96_TERM,                         ');
          Sql.Add('               RPT_HRET_RMD_MON,                    ');
          Sql.Add('               RPT_RET_ALW_APP,                     ');
          Sql.Add('               RPT_BORA_RET_MONY,                   ');
          Sql.Add('               RPT_BORA_RET_ALW,                    ');
          Sql.Add('               RPT_BORA_HRET_ALW,                   ');
          Sql.Add('               EDIT_DT,                             ');
          Sql.Add('               EDIT_ID                              ');
          Sql.Add('         FROM  GBRETIRT                             ');
          Sql.Add('        WHERE  ADJMT_DT LIKE ' + '''' + Trim(ADJMT_YY) + '%'') A,     ');
          Sql.Add('       ( /*연말정산 주소, 우편번호*/                ');
          Sql.Add('       SELECT  A.ID                           ID,   ');
          Sql.Add('               RTRIM(RTRIM(A.ADDR2))||'' ''||       ');
          Sql.Add('               RTRIM(RTRIM(A.ADDR1))           ADDR, ');
          Sql.Add('               A.ADDR_ZIP                     ADDR_ZIP  ');
          Sql.Add('         FROM  GBYRADJMT A,                           ');
          Sql.Add('               (/*최신정산일자*/                     ');
          Sql.Add('                SELECT ID,                           ');
          Sql.Add('                       MAX(ADJMT_DT)   ADJMT_DT      ');
          Sql.Add('                 FROM  GBYRADJMT                      ');
          Sql.Add('                WHERE  ADJMT_DT LIKE ' + '''' + Trim(ADJMT_YY) + '%''  ');
          Sql.Add('                GROUP  BY ID) B                      ');
          Sql.Add('        WHERE  A.ADJMT_DT LIKE ' + '''' + Trim(ADJMT_YY) + '%'' ');
          Sql.Add('          AND  A.ADJMT_DT = B.ADJMT_DT ');
          Sql.Add('          AND  A.ID = B.ID) B          ');
          Sql.Add('WHERE A.ID = B.ID                      ');
          Sql.Add('ORDER BY A.ID                          ');
          m_Memo.Text := '';
          m_Memo.Text := Sql.Text;
          Open;
      end;
      if Query1.RecordCount > 0 then
      begin
          While Not Query1.Eof do
          begin
               make_cnt := make_cnt + 1;
       
               {fprintf( fp, "%1s%2s%3s%06d%10s%2s%1s%4s%4s%4s%4s%-30s%1s%13s%-10s%-70s%010d%010d%010d%010d%8s%8s%04d%08d%08d%04d%04d%02d
                              %010d%010d%010d%010d%010d%010d%08d%010d%010d%010d%010d%010d%010d%010d%010d%8s%3s\n",
                      "C"                     1 ,
                      "22"                    2 ,
                      "208"                   3 ,
                      make_cnt                4 ,  /* 자료 순서 - seq 9(6)        */
                      "2088201633"            10 ,
                      "00"                    2 ,
                      "1"                     1 ,
                      ADJMT_YY.arr            4 ,
                      "0101"                  4 ,
                      ADJMT_YY.arr            4 ,
                      "1231"                  4 ,
                      trt_NM.arr              30 ,  /* 성명                         */
                      "1"                     1 ,
                      trt_SSN.arr             13 ,  /* 주민등록번호                 */
                      tem_ZIPCODE.arr         10 ,  /* 우편번호                     */
                      trt_ADDR.arr            70 ,  /* 주소                         */
                      lret_mony               10 ,  /* 퇴직금+명예퇴직수당+퇴직수당 */
                      0                       10 ,
                      0                       10 ,
                      lret_mony               10 ,  /* 퇴직금+명예퇴직수당+퇴직수당 */
                      trt_IN_HOSPI_DT.arr     8 ,  /* 입사일자                     */
                      trt_RET_DT.arr          8 ,  /* 퇴직일자                     */
                      trt_RPT_ACCU_MON        4 ,  /* 누적월수                     */
                      0                       8  ,
                      0                       8  ,
                      0                       4 ,
                      0                       4 ,
                      trt_RPT_ACCU_YR         2 ,  /* 누적년수                     */
                      lret_mony               10 ,  /* 퇴직금+명예퇴직수당+퇴직수당 */
                      trt_RET_ALW             10 ,  /* 퇴직수당                     */
                      trt_RET_INCM_T          10 ,  /* 퇴직소득과세표준             */
                      trt_AVR_TAXST           10 ,  /* 평균과세표준                 */
                      trt_EXP_WORKAT          10 ,  /* 연평균산출세액               */
                      trt_COMPUT_TAX          10 ,  /* 산출세액                     */
                      trt_TAXD                8 ,  /* 세액공제                     */
                      trt_GATAX               10 ,  /* 갑근세                       */
                      0                       10 ,
                      trt_RES_TAX             10  ,  /* 주민세                       */
                      trt_GATAX + trt_RES_TAX 10  ,  /* 갑근세 + 주민세              */
                      0                       10 ,
                      0                       10 ,
                      0                       10 ,
                      0                       10 ,
                      trt_ADJMT_DT.arr        8 ,  /* 정산일자                     */
                      ""                      3
                ); }

               Temp_String := '';
//******************************************* [자료관리번호] *******************************************//
               // (1) 레코드 구분
               Temp_String := Temp_String  + f_SpaceFillString(1 ,'C');
               // (2) 자료구분
               Temp_String := Temp_String  + f_SpaceFillString(2 ,'22');
               // (3) 세무서
               Temp_String := Temp_String  + f_SpaceFillString(3 ,'101');
               // (4) 일련번호
               Temp_String := Temp_String  + Replace(Format('%6s', [FloatToStr(make_cnt)]), ' ', '0');

//******************************************* [원천징수의무자] *******************************************//
               // (5) 사업자등록번호
               Temp_String := Temp_String  + f_SpaceFillString(10,'1018211655');

//******************************************* [소득자] *******************************************//
               // (6) 종(전) 근무처수
               Temp_String := Temp_String  + f_SpaceFillString(2 ,'00');

               // (7) 거주자 구분코드(1:거주자, 2:비거주자)
               Temp_String := Temp_String  + f_SpaceFillString(1 ,'1');

               // (8) 거주지국 코드
               Temp_String := Temp_String  + f_SpaceFillString(2 ,'KR');

               // (9) 귀속년도 시작연월일
               Temp_String := Temp_String  + f_SpaceFillString(4 ,ADJMT_YY);
               Temp_String := Temp_String  + f_SpaceFillString(4 ,'0101');

//               Temp_String := Temp_String  + f_SpaceFillString(4 ,ADJMT_YY);
//               Temp_String := Temp_String  + f_SpaceFillString(4 ,'1231');

               // (10) 귀속년도 종료연월일
               Temp_String := Temp_String  + f_SpaceFillString(8,Query1.FieldByName('trt_ADJMT_DT').AsString);

               // (11) 소득자의 성명
               Temp_String := Temp_String  + f_SpaceFillString(30,Query1.FieldByName('trt_NM').AsString);

               // (12) 내외국인 구분코드(1:내국인, 9:외국인)
               Temp_String := Temp_String  + f_SpaceFillString(1 ,'1');

               // (13) 소득자의 주민등록번호
               Temp_String := Temp_String  + f_SpaceFillString(13,Query1.FieldByName('trt_SSN').AsString);

//******************************************* [주(현)소득 지급처별 명세] *****************************************//
               // (14) 퇴직급여
               Temp_String := Temp_String  + Replace(Format('%10s', [FloatToStr(Query1.FieldByName('trt_RET_ALW').AsFloat + Query1.FieldByName('trt_RET_MONY').AsFloat)]), ' ', '0');

               // (15) 명예퇴직수당
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (16) 퇴직연금일시금
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (17) 계(15 + 16 + 17)
//               Temp_String := Temp_String  + f_SpaceFillString(10,FloatToStr(Query1.FieldByName('trt_RET_ALW').AsFloat + Query1.FieldByName('trt_RET_MONY').AsFloat));
               Temp_String := Temp_String  + Replace(Format('%10s', [FloatToStr(Query1.FieldByName('trt_RET_ALW').AsFloat + Query1.FieldByName('trt_RET_MONY').AsFloat)]), ' ', '0');

               // (18) 비과세소득
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

//******************************************* [주(현)근무지 퇴직연금명세] *******************************************//
               // (19) 총수령액
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (20) 원리금합계액
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (21) 소득자불입액
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (22) 퇴직연금소득공제액
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (23) 퇴직연금일시금
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

//******************************************* [세액환산명세] *******************************************//
               // (24) 퇴직연금 일시금 지급예상액
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (25) 총 일시금
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (26) 수령가능 퇴직 급여액
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (27) 환산퇴직 소득공제
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (28) 환산퇴직 소득공제 과세표준
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (29) 환산 연평균 과세표준
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (30) 환산 연평균 산출세액
//               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

//******************************************* [근속연수] *******************************************//
               // (31) 주(현) 근무지 입사연월일
//               Temp_String := Temp_String  + f_SpaceFillString(8 ,Query1.FieldByName('trt_IN_HOSPI_DT').AsString);
               Temp_String := Temp_String + Replace(Format('%8s', [Query1.FieldByName('trt_IN_HOSPI_DT').AsString]), ' ', '0');

               // (32) 주(현) 근무지 퇴사연월일
//               Temp_String := Temp_String  + f_SpaceFillString(8 ,Query1.FieldByName('trt_RET_DT').AsString);
               Temp_String := Temp_String + Replace(Format('%8s', [Query1.FieldByName('trt_RET_DT').AsString]), ' ', '0');

               // (33) 주(현) 근무지 근속월수
//               Temp_String := Temp_String  + f_SpaceFillString(4 ,Query1.FieldByName('trt_RPT_ACCU_MON').AsString);
               Temp_String := Temp_String + Replace(Format('%4s', [Query1.FieldByName('trt_RPT_ACCU_MON').AsString]), ' ', '0');

               // (34) 주(현) 근무지 제외월수
//               Temp_String := Temp_String  + f_SpaceFillString(4 ,'0');
//               Temp_String := Temp_String + Format('%4s', ['0']);
               Temp_String := Temp_String + Replace(Format('%4s', ['']), ' ', '0');

               // (35) 종(전) 근무지 입사연월일
//               Temp_String := Temp_String  + f_SpaceFillString(8 ,'0');
//               Temp_String := Temp_String + Format('%8s', ['0']);
               Temp_String := Temp_String + Replace(Format('%8s', ['']), ' ', '0');

               // (36) 종(전) 근무지 퇴사연월일
//               Temp_String := Temp_String  + f_SpaceFillString(8 ,'0');
//               Temp_String := Temp_String + Format('%8s', ['0']);
               Temp_String := Temp_String + Replace(Format('%8s', ['']), ' ', '0');

               // (37) 종(전) 근무지 근속월수
//               Temp_String := Temp_String  + f_SpaceFillString(4 ,'0');
//               Temp_String := Temp_String + Format('%4s', ['0']);
               Temp_String := Temp_String + Replace(Format('%4s', ['']), ' ', '0');

               // (38) 종(전) 근무지 제외월수
//               Temp_String := Temp_String  + f_SpaceFillString(4 ,'0');
//               Temp_String := Temp_String + Format('%4s', ['0']);
               Temp_String := Temp_String + Replace(Format('%4s', ['']), ' ', '0');

               // (39) 중복월수
//               Temp_String := Temp_String  + f_SpaceFillString(4 ,'0');
//               Temp_String := Temp_String + Format('%4s', ['0']);
               Temp_String := Temp_String + Replace(Format('%4s', ['']), ' ', '0');

               // (40) 근속연수
//               Temp_String := Temp_String  + f_SpaceFillString(2 ,Query1.FieldByName('trt_RPT_ACCU_YR').AsString);
               Temp_String := Temp_String + Replace(Format('%2s', [Query1.FieldByName('trt_RPT_ACCU_YR').AsString]), ' ', '0');

//******************************************* [정산명세] *******************************************//
               // (41) 퇴직급여액
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('lret_mony').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('lret_mony').AsString]), ' ', '0');

               // (42) 퇴직소득공제
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_RET_INCM_D').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('trt_RET_INCM_D').AsString]), ' ', '0');

               // (43) 퇴직소득과세표준
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_RET_INCM_T').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('trt_RET_INCM_T').AsString]), ' ', '0');

               // (44) 연평균과세표준
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_AVR_TAXST').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('trt_AVR_TAXST').AsString]), ' ', '0');

               // (45) 연평균산출세액
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_EXP_WORKAT').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('trt_EXP_WORKAT').AsString]), ' ', '0');

               // (46) 산출세액
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_COMPUT_TAX').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('trt_COMPUT_TAX').AsString]), ' ', '0');

//******************************************* [결정세액] *******************************************//
               // (47) 소득세
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_GATAX').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('trt_GATAX').AsString]), ' ', '0');

               // (48) 주민세
//               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_RES_TAX').AsString);
               Temp_String := Temp_String + Replace(Format('%10s', [Query1.FieldByName('trt_RES_TAX').AsString]), ' ', '0');

               // (49) 농특세
//               Temp_String := Temp_String  + f_SpaceFillString(10 ,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (50) 계
//               Temp_String := Temp_String  + f_SpaceFillString(10,FloatToStr(Query1.FieldByName('trt_GATAX').AsFloat + Query1.FieldByName('trt_RES_TAX').AsFloat));
               Temp_String := Temp_String + Replace(Format('%10s', [FloatToStr(Query1.FieldByName('trt_GATAX').AsFloat + Query1.FieldByName('trt_RES_TAX').AsFloat)]), ' ', '0');



//******************************************* [기납부세액] *******************************************//
               // (51) 종(전) 근무지 소득세
//               Temp_String := Temp_String  + f_SpaceFillString(10 ,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (52) 종(전) 근무지 주민세
//               Temp_String := Temp_String  + f_SpaceFillString(10 ,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (53) 종(전) 근무지 농특세
//               Temp_String := Temp_String  + f_SpaceFillString(10 ,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (54) 계
//               Temp_String := Temp_String  + f_SpaceFillString(10 ,'0');
//               Temp_String := Temp_String + Format('%10s', ['0']);
               Temp_String := Temp_String + Replace(Format('%10s', ['']), ' ', '0');

               // (55) 공란
               Temp_String := Temp_String  + f_SpaceFillString(9 ,'');

               {
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('tem_ZIPCODE').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(70,Query1.FieldByName('trt_ADDR').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('lret_mony').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('lret_mony').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(8 ,Query1.FieldByName('trt_IN_HOSPI_DT').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(8 ,Query1.FieldByName('trt_RET_DT').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(4 ,Query1.FieldByName('trt_RPT_ACCU_MON').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(8 ,'0');
               Temp_String := Temp_String  + f_SpaceFillString(8 ,'0');
               Temp_String := Temp_String  + f_SpaceFillString(4 ,'0');
               Temp_String := Temp_String  + f_SpaceFillString(4 ,'0');
               Temp_String := Temp_String  + f_SpaceFillString(2 ,Query1.FieldByName('trt_RPT_ACCU_YR').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('lret_mony').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_RET_ALW').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_RET_INCM_T').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_AVR_TAXST').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_EXP_WORKAT').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_COMPUT_TAX').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(8 ,Query1.FieldByName('trt_TAXD').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_GATAX').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
               Temp_String := Temp_String  + f_SpaceFillString(10,Query1.FieldByName('trt_RES_TAX').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(10,FloatToStr(Query1.FieldByName('trt_GATAX').AsFloat + Query1.FieldByName('trt_RES_TAX').AsFloat));
               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
               Temp_String := Temp_String  + f_SpaceFillString(10,'0');
               Temp_String := Temp_String  + f_SpaceFillString(8 ,Query1.FieldByName('trt_ADJMT_DT').AsString);
               Temp_String := Temp_String  + f_SpaceFillString(3,'');
               }
               writeln(fp, Temp_String );

               sMessageStr := 'ID = ' + Query1.FieldValues['trt_ID'] + ', NM = ' + Query1.FieldValues['trt_NM'] + ', ADJMT_DT = ' + Query1.FieldValues['trt_ADJMT_DT'] ;
               m_ListBox.Items.Add(sMessageStr);
               Query1.Next;
          end;  ///* end of while */
      end;
      Query1.Close;
      Query1.Free;
      Result := True;
end;



end.
 