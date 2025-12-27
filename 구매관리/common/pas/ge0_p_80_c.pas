unit ge0_p_80_c;

interface

uses SysUtils,Windows,Messages,Classes,Controls,Forms, ADODB, Dialogs;


(*구매결의서 처리*)
function ge0_p_GEOGDCMT(ROW_CNT       : String;
                        US            : String;
                        SLP_CLS       : String;
                        DEPT_CD       : String;
                        YR            : String;
                        SEQ           : String;
                        CONT_NO       : String;
                        BMONY_SLPNO   : String;
                        BMONY_SLI_DTE : String;
                        MAK_DTE       : String;
                        OG_MONY       : String;
                        AMOUNT        : String;
                        EXP_NM        : String;
                        CTNT          : String;
                        ACCT_CD       : String;
                        US_VEN_CD     : String;
                        US_VEN_EXP    : String;
                        US_VEN_NM     : String;
                        LC_DTE        : String;
                        LC_NO         : String;
                        BL_NO         : String;
                        SLP_CLS_CD    : String;
                        PUTIN_DTE     : String;
                        DELAY_DAYS    : String;
                        DELAY_MONY    : String;
                        SLP_SEQ_NO    : String;
                        SLP_BMONY_CD  : String;
                        ID            : String;
                        USER_DATE     : String;
                        SLP_REGDTE    : String;
                        FIS_DTE       : String;
                        SLP_CD        : String;
                        SEQNO         : String;
                        VA_REM_CD     : Variant;
                        VA_OG_MONY    : Variant;
                        REM           : Variant;
                        Stateflag     : Variant) : LongInt;

(*회계 가전표 처리*)
function gca_save_GCPSLPFT() : Integer;

(*회계 가전표 처리*)
function insertGCPSLPFT(Aacct_cd, Acd_yn ,  Amony : String ) : Integer;

function gec_sel_GECDCMNT_03() : String;
function geo_sel_GEOGDCMT_02() : String;
function geo_sel_GEOGDCMT_03() : String;
function geo_sel_GEOGDCMT_05() : String;

implementation
uses DBT0, GECommon, GEFunc;


var
    (******************************************************************************)
    (* 입력인수 저장 Work host변수                                                *)
    (******************************************************************************)
     fsUS	           : String;         (* 전표상태     *)
     fsSLP_CLS       : String;         (* 구매전표구분 *)
     fsDEPT_CD       : String;         (* 구매부서코드 *)
     fsYR	           : String;         (* 구매년도     *)
     fsSEQ	          : String;         (* 구매순번     *)
     fsCONT_NO       : String;         (* 구매계약번호 *)
     fsBMONY_SLPNO   : String;         (* 전도금금전표번호*)
     fsBMONY_SLI_DTE : String;         (* 전도금수령일자*)
     fsMAK_DTE       : String;         (* 구매작성일자 *)
     fsOG_MONY       : String;         (* 구매지출결의금액 *)
     fsAMOUNT        : String;         (* 구매정산금액     *)
     fsEXP_NM        : String;         (* 구매건명     *)
     fsCTNT          : String;         (* 구매내역     *)
     fsACCT_CD       : String;         (* 구매계정과목     *)
     fsUS_VEN_CD     : String;         (* 구매상대처코드 *)
     fsUS_VEN_EXP    : String;         (* 구매상대처내용 *)
     fsUS_VEN_NM     : String;         (* 구매상대처명 *)
     fsLC_DTE        : String;         (* LC대금불입일 *)
     fsLC_NO         : String;         (* LC NO *)
     fsBL_NO         : String;         (* BL NO *)
     fsSLP_CLS_CD    : String;         (* 구매전표구분코드(1-지출,2-전도지출,3-전도정산,4-수입,5-대체) *)
     fsPUTIN_DTE     : String;         (* 검수입고일   *)
     fsDELAY_DAYS    : String;         (* 지체일수     *)
     fsDELAY_MONY    : String;         (* 지체상금     *)
     fsSLP_SEQ_NO    : String;         (* 전표회차     *)
     fsSLP_BMONY_CD  : String;         (* 자금종류     *)
     fsID            : String;         (* 등록자       *)
     fsUSER_DATE     : String;         (* 등록일자     *)
     fsSLP_REGDTE    : String;         (* 가전표등록일 *)
     fsFIS_DTE       : String;         (*   "   회계일자*)
     fsOLD_SLP_CD    : String;         (*   "   인수전달전표구분*)
     fsNEW_SLP_CD    : String;         (*   "   다시구한전표구분*)
     fsSEQNO         : String;         (*   "   일련번호*)
     fsCOST_UNT      : String;         (*   "   신청부서*)
     fsHOSPI         : String;         (*   "   사업장  *)
     fsSLP_ACCT      : String;         (* 회계처리계정   *)
     fsVA_REM_CD     : String;         (* 적요코드   -구매결의명세   *)
     fsVA_OG_MONY    : String;         (* 지출결의금액-구매결의명세  *)
     fsREM           : String;         (* 비고-구매결의명세  *)
     fsStateflag     : String;         (* 상태-구매결의명세  *)




function ge0_p_GEOGDCMT(ROW_CNT       : String;
                        US            : String;
                        SLP_CLS       : String;
                        DEPT_CD       : String;
                        YR            : String;
                        SEQ           : String;
                        CONT_NO       : String;
                        BMONY_SLPNO   : String;
                        BMONY_SLI_DTE : String;
                        MAK_DTE       : String;
                        OG_MONY       : String;
                        AMOUNT        : String;
                        EXP_NM        : String;
                        CTNT          : String;
                        ACCT_CD       : String;
                        US_VEN_CD     : String;
                        US_VEN_EXP    : String;
                        US_VEN_NM     : String;
                        LC_DTE        : String;
                        LC_NO         : String;
                        BL_NO         : String;
                        SLP_CLS_CD    : String;
                        PUTIN_DTE     : String;
                        DELAY_DAYS    : String;
                        DELAY_MONY    : String;
                        SLP_SEQ_NO    : String;
                        SLP_BMONY_CD  : String;
                        ID            : String;
                        USER_DATE     : String;
                        SLP_REGDTE    : String;
                        FIS_DTE       : String;
                        SLP_CD        : String;
                        SEQNO         : String;
                        VA_REM_CD     : Variant;
                        VA_OG_MONY    : Variant;
                        REM           : Variant;
                        Stateflag     : Variant) : LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   lsStep  : String;
   liInx : Integer;
begin
   llRc := 0;
   lsStep := '';

   Result := llRc;


   if Trim(OG_MONY)        = '' then       OG_MONY                 := '0';
   if Trim(AMOUNT)         = '' then       AMOUNT                  := '0';
   if Trim(DELAY_MONY)     = '' then       DELAY_MONY              := '0';
   if Trim(DELAY_DAYS)     = '' then       DELAY_DAYS              := '0';
   if Trim(SLP_SEQ_NO)     = '' then       SLP_SEQ_NO              := '0';

   fsUS	           := US	           ;
   fsSLP_CLS       := SLP_CLS       ;
   fsDEPT_CD       := DEPT_CD       ;
   fsYR	           := YR	           ;
   fsSEQ	          := SEQ	          ;
   fsCONT_NO       := CONT_NO       ;
   fsBMONY_SLPNO   := BMONY_SLPNO   ;
   fsBMONY_SLI_DTE := BMONY_SLI_DTE ;
   fsMAK_DTE       := MAK_DTE       ;
   fsOG_MONY       := OG_MONY       ;
   fsAMOUNT        := AMOUNT        ;
   fsEXP_NM        := EXP_NM        ;
   fsCTNT          := CTNT          ;
   fsACCT_CD       := ACCT_CD       ;
   fsUS_VEN_CD     := US_VEN_CD     ;
   fsUS_VEN_EXP    := US_VEN_EXP    ;
   fsUS_VEN_NM     := US_VEN_NM     ;
   fsLC_DTE        := LC_DTE        ;
   fsLC_NO         := LC_NO         ;
   fsBL_NO         := BL_NO         ;
   fsSLP_CLS_CD    := SLP_CLS_CD    ;
   fsPUTIN_DTE     := PUTIN_DTE     ;
   fsDELAY_DAYS    := DELAY_DAYS    ;
   fsDELAY_MONY    := DELAY_MONY    ;
   fsSLP_SEQ_NO    := SLP_SEQ_NO    ;
   fsSLP_BMONY_CD  := SLP_BMONY_CD  ;
   fsID            := ID            ;
   fsSLP_REGDTE    := SLP_REGDTE    ;
   fsFIS_DTE       := FIS_DTE       ;
   fsOLD_SLP_CD    := SLP_CD        ;
   fsSEQNO         := SEQNO         ;
   
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do                                                
      begin
         
         if Trim(SEQ) = '' then           (* 구매결의공통 등록일경우 처리 *)
         begin
            (*새로운 구매전표번호 채번*)
            fsSEQ := get_nextSEQ(SLP_CLS,DEPT_CD,YR  );
            if fsSEQ = '0' then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;   
         
            SQL.Clear; 
            lsStep := '구매결의공통[GEOGDCMT] 신규등록';
            SQL.Text := '  insert into GEOGDCMT(                                    '    
                      + '                        SLP_CLS                            '    
                      + '                      , DEPT_CD                            '    
                      + '                      , YR                                 '    
                      + '                      , SEQ                                '    
                      + '                      , CONT_NO                            '    
                      + '                      , BMONY_SLPNO                        '    
                      + '                      , BMONY_SLI_DTE                      '    
                      + '                      , MAK_DTE                            '    
                      + '                      , OG_MONY                            '    
                      + '                      , AMOUNT                             '    
                      + '                      , EXP_NM                             '    
                      + '                      , CTNT                               '     
                      + '                      , ACCT_CD                            '     
                      + '                      , US_VEN_CD                          '     
                      + '                      , US_VEN_EXP                         '     
                      + '                      , US_VEN_NM                          '     
                      + '                      , LC_DTE                             '     
                      + '                      , LC_NO                              '
                      + '                      , BL_NO                              '     
                      + '                      , SLP_CLS_CD                         '     
                      + '                      , PUTIN_DTE                          '     
                      + '                      , DELAY_DAYS                         '     
                      + '                      , DELAY_MONY                         '     
                      + '                      , SLP_SEQ_NO                         '     
                      + '                      , SLP_BMONY_CD                       '
                      + '                      , ID                                 '     
                      + '                      , USER_DATE  )                       '     
                      + '             values (                                      '     
                      + '                        rtrim('''+ SLP_CLS       + ''')    '     
                      + '                      , rtrim('''+ DEPT_CD       + ''')    '     
                      + '                      , rtrim('''+ YR            + ''')    '     
                      + '                      , '        + fsSEQ
                      + '                      , rtrim('''+ CONT_NO       + ''')    '     
                      + '                      , rtrim('''+ BMONY_SLPNO   + ''')    '     
                      + '                      , rtrim('''+ BMONY_SLI_DTE + ''')    '     
                      + '                      , rtrim('''+ MAK_DTE       + ''')    '     
                      + '                      , '        + OG_MONY                       
                      + '                      , '        + AMOUNT                        
                      + '                      , rtrim('''+ EXP_NM        + ''')    '     
                      + '                      , rtrim('''+ CTNT          + ''')    '     
                      + '                      , rtrim('''+ ACCT_CD       + ''')    '     
                      + '                      , rtrim('''+ US_VEN_CD     + ''')    '     
                      + '                      , rtrim('''+ US_VEN_EXP    + ''')    '
                      + '                      , rtrim('''+ US_VEN_NM     + ''')    '     
                      + '                      , rtrim('''+ LC_DTE        + ''')    '     
                      + '                      , rtrim('''+ LC_NO         + ''')    '     
                      + '                      , rtrim('''+ BL_NO         + ''')    '     
                      + '                      , rtrim('''+ SLP_CLS_CD    + ''')    '     
                      + '                      , rtrim('''+ PUTIN_DTE     + ''')    '     
                      + '                      , '        + DELAY_DAYS                    
                      + '                      , '        + DELAY_MONY                    
                      + '                      , '        + SLP_SEQ_NO                    
                      + '                      , rtrim('''+ SLP_BMONY_CD  + ''')    '     
                      + '                      , rtrim('''+ ID            + ''')    '     
                      + '                      , rtrim('''+ USER_DATE     + ''')    '
                      + '                      )                                    ' ;    
            
            ExecSQL; 
            
         end
         else if (Trim(SEQNO) <> '') and (US ='U') then   (* 구매결의공통 수정일경우 처리 *)
         begin
            SQL.Clear;
            lsStep := '구매결의공통[GEOGDCMT] 수정';
            SQL.Text := ' update GEOGDCMT                                              '
                      + '    set                                                       '
                      + '         CONT_NO       = rtrim(''' + CONT_NO          + ''')  '
                      + '       , BMONY_SLPNO   = rtrim(''' + BMONY_SLPNO      + ''')  '
                      + '       , BMONY_SLI_DTE = rtrim(''' + BMONY_SLI_DTE    + ''')  '
                      + '       , MAK_DTE       = rtrim(''' + MAK_DTE          + ''')  '
                      + '       , OG_MONY       =         ' + OG_MONY                    
                      + '       , AMOUNT        =         ' + AMOUNT
                      + '       , EXP_NM        = rtrim(''' + EXP_NM           + ''')  '
                      + '       , CTNT          = rtrim(''' + CTNT             + ''')  '
                      + '       , ACCT_CD       = rtrim(''' + ACCT_CD          + ''')  '
                      + '       , US_VEN_CD     = rtrim(''' + US_VEN_CD        + ''')  '
                      + '       , US_VEN_EXP    = rtrim(''' + US_VEN_EXP       + ''')  '
                      + '       , US_VEN_NM     = rtrim(''' + US_VEN_NM        + ''')  '
                      + '       , LC_DTE        = rtrim(''' + LC_DTE           + ''')  '
                      + '       , LC_NO         = rtrim(''' + LC_NO            + ''')  '
                      + '       , BL_NO         = rtrim(''' + BL_NO            + ''')  '
                      + '       , SLP_CLS_CD    = rtrim(''' + SLP_CLS_CD       + ''')  '
                      + '       , PUTIN_DTE     = rtrim(''' + PUTIN_DTE        + ''')  '
                      + '       , DELAY_DAYS    =         ' + DELAY_DAYS                
                      + '       , DELAY_MONY    =         ' + DELAY_MONY
                      + '       , SLP_SEQ_NO    =         ' + SLP_SEQ_NO                
                      + '       , SLP_BMONY_CD  = rtrim(''' + SLP_BMONY_CD     + ''')  '
                      + '       , ID            = rtrim(''' + ID               + ''')  '
                      + '       , USER_DATE     = rtrim(''' + USER_DATE        + ''')  '
                      + '  where  SLP_CLS       = ''' + SLP_CLS    + '''               '
                      + '    and  DEPT_CD       = ''' + DEPT_CD    + '''               '
                      + '    and  YR            = ''' + YR         + '''               '
                      + '    and  SEQ           =   ' + fsSEQ                          ;
                                           
            ExecSQL; 
         end
         else if (US = 'D') then
         begin

            SQL.Clear;
            lsStep := '구매결의공통[GEOGDCMT] 삭제';
            SQL.Text := ' delete from GEOGDCMT                                         '
                      + '  where  SLP_CLS       = ''' + SLP_CLS    + '''               '
                      + '    and  DEPT_CD       = ''' + DEPT_CD    + '''               '
                      + '    and  YR            = ''' + YR         + '''               '
                      + '    and  SEQ           =   ' + fsSEQ                          ;
                                           
            ExecSQL; 
                     
            SQL.Clear;
            lsStep := '구매결의명세[GEOGDDET] 삭제';
            SQL.Text := ' delete from GEOGDDET                                         '
                      + '  where  SLP_CLS       = ''' + SLP_CLS    + '''               '
                      + '    and  DEPT_CD       = ''' + DEPT_CD    + '''               '
                      + '    and  YR            = ''' + YR         + '''               '
                      + '    and  SEQ           =   ' + fsSEQ                          ;
                                           
            ExecSQL;                      
         end;
         
         
         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin
            if trim(VA_OG_MONY[liInx]) = '' then VA_OG_MONY[liInx] := '0';
             
         
            if Stateflag[liInx] = 'I' then
            begin
               SQL.Clear;
               lsStep := '구매결의명세[GEOGDDET] 신규저장';                   
               SQL.Text := ' insert into GEOGDDET( SLP_CLS                              '
                         + '                     , DEPT_CD                              '
                         + '                     , YR                                   '
                         + '                     , SEQ                                  '
                         + '                     , REM_CD                               '
                         + '                     , OG_MONY                              '
                         + '                     , REM   )                              '
                         + '              values(  rtrim('''+  SLP_CLS           + ''') '
                         + '                     , rtrim('''+  DEPT_CD           + ''') '
                         + '                     , rtrim('''+  YR                + ''') '
                         + '                     ,         '+  fsSEQ
                         + '                     , rtrim('''+  VA_REM_CD [liInx] + ''') '
                         + '                     ,         '+  VA_OG_MONY[liInx]
                         + '                     , rtrim('''+  REM       [liInx] + '''))';
               ExecSQL;            

            end
            else if Stateflag[liInx] = 'E' then
            begin
            
               SQL.Clear;
               lsStep := '구매결의명세[GEOGDDET] 수정';
               SQL.Text := 'update GEOGDDET                                         '      
                         + '   set OG_MONY =         ' + VA_OG_MONY[liInx]       
                         + '      ,REM     = rtrim(''' + REM       [liInx]  + ''')  '                 
                         + ' where SLP_CLS = rtrim(''' + SLP_CLS            + ''')  '          
                         + '   and DEPT_CD = rtrim(''' + DEPT_CD            + ''')  '          
                         + '   and YR      = rtrim(''' + YR                 + ''')  '          
                         + '   and SEQ     =         ' + fsSEQ
                         + '   and REM_CD  = rtrim(''' + VA_REM_CD [liInx]  + ''')  ';     
               ExecSQL;            
            
            end
            else if Stateflag[liInx] = 'D' then
            begin
               SQL.Clear;
               lsStep := '구매결의명세[GEOGDDET] 삭제';
               SQL.Text := 'delete from GEOGDDET                             '      
                         + ' where SLP_CLS = rtrim(''' + SLP_CLS            + ''')  '          
                         + '   and DEPT_CD = rtrim(''' + DEPT_CD            + ''')  '          
                         + '   and YR      = rtrim(''' + YR                 + ''')  '          
                         + '   and SEQ     =         ' + fsSEQ                 
                         + '   and REM_CD  = rtrim(''' + VA_REM_CD [liInx]  + ''')  ';     
               ExecSQL;            
            end;             

         end;   //end-for

         (* 가전표에 반영하기 *)
         llRc := gca_save_GCPSLPFT();
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            Exit;
         end;

      end;                                                             
  except                                                               
      on E: Exception do                                               
      begin                                                            
         llRc := rollback_work(ADOQuery9);                             
         llRc := 0;                                                    
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10 ;
         ShowMessage(lsStep + E.Message);                              
         Exit;                                                         
      end;                                                             
   end;                                                                
   llRc := commit_work(ADOQuery9);                                     
   llRc := StrToIntDef(fsSEQ,0);                                                          
   Result := llRc;    
end;                                                 




function gca_save_GCPSLPFT() : Integer;
var
   ADOQuery9 : TADOQuery;                                                                               
   llRc : Integer;                                                                                          
   lsStep : String;                                                                                         
   liInx : Integer;                                                                                         
begin                                                                                                       
   llRc := 0;                                                                                               
   lsStep := '';                                                                                            
   Result := llRc;                                                                                          
   try                                                                                                      
      ADOQuery9 := TADOQuery.Create(Application);                                                           
      ADOQuery9.Connection := DM0.ADOConnection1;                                                           
      with ADOQuery9 do                                                                                     
      begin        
         Close;
         SQL.Clear;
         lsStep := '구매계약대한 신청부서조회';
         SQL.Text := '   select isnull(A.REQ_DEPT_CD, A.DEPT_CD)  DEPT_CD                                          '
                   + '          ,B.HSP_CLS                        HOSPI                                            '
                   + '     from GECDCMNT  A, CCDEPART B                                                            '
                   + '    where A.CONT_SEND_CD = substring(''' + fsCONT_NO + ''', 1, 1)                            '
                   + '      and A.DEPT_CD      = Str_Replace(substring( ''' + fsCONT_NO + ''', 2, 5), ''-'','''')  '
                   + '      and A.YR           = substring( ''' + fsCONT_NO + ''', 7, 4)                           '
                   + '      and A.SEQ          = convert(int, substring( ''' + fsCONT_NO + ''', 11, 5))            '
                   + '      and B.DEPT_CD      = isnull(A.REQ_DEPT_CD, A.DEPT_CD)                                  ';
      
         Open;
         if RecordCount < 1 then
         begin
            ShowMessage('구매계약번호['+fsCONT_NO+']에 대한 계약정보가 없습니다.');
            Exit;
         end;         
         fsCOST_UNT := FieldByName('DEPT_CD').AsString;
         fsHOSPI    := FieldByName('HOSPI').AsString;

         (* 
            고정자산계정(12300하위계정)-미착고정자산(111913)
            위생재료    (11323        )-미착위생재료(111914)
            수선용품    (11342        )-미착수선용품(111915)
          *)  
         Close; 
         SQL.Clear;
         lsStep := '구매계정['+  fsACCT_CD + ']에대한 회계상대계정조회';
         SQL.Text := ' SELECT ''111913''       SLP_ACCT_CD                         '
                   + '   FROM GCCACCTT_CON AA,(SELECT ACCT_CD, LEVL                '
                   + '                          FROM GCCACCTT                      '
                   + '                         WHERE ACCT_CD = ''12300''           '
                   + '                         ) BB                                '
                   + ' WHERE BB.ACCT_CD = (CASE BB.LEVL WHEN 0 THEN AA.ACCT0       '
                   + '                                  WHEN 1 THEN AA.ACCT1       '
                   + '                                  WHEN 2 THEN AA.ACCT2       '
                   + '                                  WHEN 3 THEN AA.ACCT3       '
                   + '                                  WHEN 4 THEN AA.ACCT4       '
                   + '                                  WHEN 5 THEN AA.ACCT5       '
                   + '                      END)                                   '
                   + ' AND AA.ACCT_CD    = ''' + fsACCT_CD  + '''                    '
                   + ' union                                                       '
                   + ' SELECT (case ACCT_CD when ''11323''  then ''111914''        '
                   + '                      when ''11342''  then ''111915''        '
                   + '                      else ''111913''  end)  fsSLP_ACCT_CD     '
                   + ' FROM GCCACCTT                                               '
                   + ' WHERE ACCT_CD     = ''' + fsACCT_CD  + '''                    ';
         Open;
         
         if RecordCount < 1 then
         begin
            ShowMessage('구매계정['+  fsACCT_CD + ']에대한 회계상대계정이 없습니다.');
            Exit;
         end;
         
         fsSLP_ACCT := FieldByName('SLP_ACCT_CD').AsString;
         
         
         if (  fsUS = 'D') or ( fsUS ='U')  then (* 삭제 or 수정 *)
         begin
            Close;
            SQL.Clear;
            lsStep := '기존 회계전표 내역 삭제';
            SQL.Text := '  delete from GCPSLPFT                     ' 
                      + '   where REGDTE = ''' + fsSLP_REGDTE  + ''''
                      + '     and SLP_CD = ''' + fsOLD_SLP_CD  + ''''
                      + '     and SEQNO  = ''' + fsSEQNO       + '''';
            ExecSQL;             
          
         end;      
         
         Close;
         SQL.Clear;
         lsStep := '신규 전표구분 조회';
         SQL.Text := ' select (case  '''+ fsSLP_CLS_CD + ''' when ''1'' then ''2''                                                                              '
                   + '                                       when ''2'' then ''2''                                                                              '
                   + '                                       when ''3'' then (case sign('+ fsOG_MONY + ' - ' + fsAMOUNT + ') when 1 then ''2'' else ''1'' end)  '
                   + '                                       when ''4'' then ''1''                                                                              '
                   + '                                       when ''5'' then ''3'' end)   NEW_SLP                                                               ';
          
        Open; 
        
        fsNEW_SLP_CD   := FieldByName('NEW_SLP').AsString;



        if ( fsOLD_SLP_CD <> fsNEW_SLP_CD) or ( ( fsSEQNO= '') and (fsUS= 'I')) then
        begin
        
          (* 구매전표코드별로 회계전표코드구하여 max fsSEQNO구하기 *)
        
           Close;
           SQL.Clear;
           lsStep := '회계전표 코드 조회';
           SQL.Text := ' select Replicate(''0'',3-Len(convert(varchar,isnull(max(convert(int,SEQNO)),0) + 1)))+convert(varchar,isnull(max(convert(int,SEQNO)),0) + 1) SEQ_NO '
                     + '   from GCPSLPFT                                                                                                                                     '                                                                                                            
                     + '  where REGDTE  = convert(varchar, getDate(), 112)                                                                                                   '
                     + '    and SLP_CD  = ''' + fsNEW_SLP_CD +'''                                                                                                            ';
           Open;
                     
           fsSEQNO := FieldByName('SEQ_NO').AsString;
        end;
        
        if (fsUS = 'U')  or (fsUS = 'I') then
        begin
        
           if (fsSLP_CLS_CD = '1')  then (* 구매지출전표 *)
           begin
              (* 분개 - 회계상대계정/ 기업자유예금  *)
              llRc :=  insertGCPSLPFT(fsSLP_ACCT, 'D', fsOG_MONY);   (* 회계상대계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;

              llRc :=  insertGCPSLPFT('11114', 'C', fsOG_MONY);   (* 기업자유예금계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;
           end
           else if (fsSLP_CLS_CD= '2') then (* 전도금지출*)
           begin
              (* 분개 - 전도금계정/ 기업자유예금  *)
              llRc :=  insertGCPSLPFT('11291', 'D', fsOG_MONY );   (* 전도금계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;

              llRc :=  insertGCPSLPFT('11114', 'C', fsOG_MONY );   (* 기업자유예금계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;
           end
           else if (fsSLP_CLS_CD = '3') then
           begin (* 전도금정산*)
              (* 분개 -default)  회계상대계정   /   전도금   (상대계정금액=전도금액)
                         case1)  회계상대계정   /   전도금
                                                /   기업자유예금 (상대계정금액>전도금액)
                         case2)  회계상대계정   /   전도금
                                 보통예금       /            (상대계정금액<전도금액)
              *)
              
              (* default분개시작 *)
              if (StrToFloatDef(fsOG_MONY,0) <> 0) then
              begin                
                 llRc :=  insertGCPSLPFT(fsSLP_ACCT, 'D', fsOG_MONY );   (* 회계상대계정 *)
                 if (llRc < 0) then
                 begin
                    Result := llRc;
                    Exit;
                 end;
              end;

              if (StrToFloatDef(fsAMOUNT,0) <> 0) then
              begin
                 llRc :=  insertGCPSLPFT('11291', 'C', fsAMOUNT );        (* 전도금계정(정산금액) *)
                 if (llRc < 0) then
                 begin
                    Result := llRc;
                    Exit;
                 end;
              end;
              (* default분개끝*)

              if ((StrToFloatDef(fsOG_MONY,0) - StrToFloatDef(fsAMOUNT,0)) > 0)  then     (* case1일경우 *)
              begin
                 llRc :=  insertGCPSLPFT('11114', 'C', FloatToStr(StrToFloatDef(fsOG_MONY,0) - StrToFloatDef(fsAMOUNT,0)) );   (* 기업자유예금계정 *)
                 if (llRc < 0) then
                 begin
                    Result := llRc;
                    Exit;
                 end;
              end
              else if ((StrToFloatDef(fsOG_MONY,0) - StrToFloatDef(fsAMOUNT,0)) < 0)then (*case 2일경우*)
              begin
                 llRc :=  insertGCPSLPFT('11113', 'D', FloatToStr(StrToFloatDef(fsAMOUNT,0) - StrToFloatDef(fsOG_MONY,0)) );   (* 보통예금계정 *)
                 if (llRc < 0) then
                 begin
                    Result := llRc;
                    Exit;
                 end;
              end; (* end-if전도금정산일경우 case분개 *)
           end
           else if (fsSLP_CLS_CD = '4') then (* 수입*)
           begin
             (* 분개 - 보통예금계정/ 기업자유예금  *)
              llRc :=  insertGCPSLPFT('11113', 'D', fsOG_MONY );   (* 보통예금계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;

              llRc :=  insertGCPSLPFT(fsSLP_ACCT, 'C', fsOG_MONY );   (* 회계상대계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;
           end
           else if (fsSLP_CLS_CD = '5') then (* 대체*)
           begin
             (* 분개 - 구매계정계정/ 회계상대계정  *)
              llRc :=  insertGCPSLPFT(fsACCT_CD, 'D', fsOG_MONY );   (* 구매계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;

              llRc :=  insertGCPSLPFT(fsSLP_ACCT, 'C', fsOG_MONY );   (* 회계상대계정 *)
              if (llRc < 0) then
              begin
                 Result := llRc;
                 Exit;
              end;
           end;  (*end-if 구매전표구분별처리 *)

           (* 구매지출결의서공통에 전표등록일자, 전표번호 update *)

           Close;
           SQL.Clear;
           lsStep := '구매지출결의서공통에 회계 전표등록일자, 전표번호 수정';
           SQL.Text := ' UPDATE GEOGDCMT                                                                                                        '
                     + '    SET SLP_REGDTE = isnull(rtrim(''' + fsSLP_REGDTE + '''), convert(varchar,getDate(), 112))                           '
                     + '      , SLPNO      = rtrim(''' + StringReplace(fsMAK_DTE,'-','',[rfReplaceAll	]) +  ''') || ''' +  fsNEW_SLP_CD + ''' || + ''' + fsSEQNO +''''
                     + ' WHERE SLP_CLS     = ''' + fsSLP_CLS + '''                                                                              '
                     + '   AND DEPT_CD     = ''' + fsDEPT_CD + '''                                                                              '
                     + '   AND YR	         = ''' + fsYR      + '''                                                                              '
                     + '   AND SEQ         = '   + fsSEQ                                                                                         ;
           ExecSQL;

        end;

      end;
  except
      on E: Exception do
      begin

         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         ShowMessage(lsStep + E.Message);                                                                   
         Exit;                                                                                              
      end;                                                                                                  
   end;                                                                                                     
   llRc := 1;                                                                                               
   Result := llRc;                                                                                          
end;




function insertGCPSLPFT(Aacct_cd, Acd_yn ,  Amony : String ) : Integer;
var
   liRowNo : Integer;
   ADOQuery9 : TADOQuery;                                                                               
   llRc : Integer;                                                                                          
   lsStep : String;                                                                                         
   liInx : Integer; 
   
   ls11114BNK_CD , ls11114ACCNO, ls11114MGTNO : String;
   ls11113BNK_CD , ls11113ACCNO, ls11113MGTNO : String;   
   
begin
  
   ls11114BNK_CD :='A';
   ls11114ACCNO  := '367-03-003922';
   ls11114MGTNO  := '005';
                         
   ls11113BNK_CD :='*';
   ls11113ACCNO  := '367-01-194739';
   ls11113MGTNO  := '00002';    
  
  
  
  
  
   liRowNo := 0;
   llRc    := 0;                                                                                               
   lsStep  := '''';                                                                                            
   Result  := llRc;                                                                                          
   try                                                                                                      
      ADOQuery9 := TADOQuery.Create(Application);                                                           
      ADOQuery9.Connection := DM0.ADOConnection1;                                                           
      with ADOQuery9 do                                                                                     
      begin
         if Amony = '' then Amony := '0';

         Close;
         SQL.Clear;
         SQL.Text := ' select isnull(max(ROWNO), 0) + 1 ROWNO                                                   '
                   + '   from GCPSLPFT                                                                          '
                   + '  where REGDTE = isnull(rtrim(''' + fsSLP_REGDTE + '''), convert(varchar,getDate(), 112)) '
                   + '    and SLP_CD = ''' + fsNEW_SLP_CD  + '''                                                '
                   + '    and SEQNO  = ''' + fsSEQNO       + '''                                                ' ;
         Open;
         liRowNo := FieldByName('ROWNO').AsInteger;

                  
         
         Close;
         SQL.Clear;
         SQL.Text :=     ' insert into GCPSLPFT(FIS_DTE,                                                                                    '
                       + '                      SLP_CD,                                                                                     '
                       + '                      SEQNO,                                                                                      '
                       + '                      ROWNO,                                                                                      '
                       + '                      HOSPI,                                                                                      '
                       + '                      OCC_DTE,                                                                                    '
                       + '                      REGDTE,                                                                                     '
                       + '                      REG_USR,                                                                                    '
                       + '                      DEPT_CD,                                                                                    '
                       + '                      COST_UNT,                                                                                   '
                       + '                      FUNDS_KND_CD,                                                                               '
                       + '                      ACCT_CD,                                                                                    '
                       + '                      D_MONY,                                                                                     '
                       + '                      C_MONY,                                                                                     '
                       + '                      FUNDS_CD,                                                                                   '
                       + '                      BUD_AGRE_NO,                                                                                '
                       + '                      SLP_ACT_CD,                                                                                 '
                       + '                      TITLE,                                                                                      '
                       + '                      VENDOR,                                                                                     '
                       + '                      BNK_CD,                                                                                     '
                       + '                      ACCNO,                                                                                      '
                       + '                      MGTNO,                                                                                      '
                       + '                      BIL_CD,                                                                                     '
                       + '                      COMMENTS,                                                                                   '
                       + '                      SVG_TRS_CD,                                                                                 '
                       + '                      MGTITEM1,                                                                                   '
                       + '                      MGTITEM2,                                                                                   '
                       + '                      MGTITEM3,                                                                                   '
                       + '                      CHECK_NO,                                                                                   '
                       + '                      BUD_SEQNO,                                                                                  '
                       + '                      EXENM)                                                                                      '
(*지출예정일자     *)  + '  values(  rtrim(''' + StringReplace(fsMAK_DTE ,'-','',[rfReplaceAll	]) +  ''')                                    '
(*회계전표구분     *)  + '        ,  ''' + fsNEW_SLP_CD + '''                                                                               '
(*전표SEQNO        *)  + '        ,  ''' + fsSEQNO      + '''                                                                               '
(*ROWNO            *)  + '        ,  '   + IntToStr(liRowNo)
(*사업장           *)  + '        ,  ''' + fsHOSPI + '''                                                                                    '
(*occ_dte등록일자  *)  + '        ,  isnull(rtrim(''' + fsSLP_REGDTE + '''), convert(varchar,getDate(),112))                                '
(*regdte등록일자   *)  + '        ,  isnull(rtrim(''' + fsSLP_REGDTE + '''), convert(varchar,getDate(),112))                                '
(*등록자           *)  + '        ,  ''' + fsID        + '''                                                                                '
(*작성부서         *)  + '        ,  ''' + fsDEPT_CD   + '''                                                                                '
(*신청부서         *)  + '        ,  ''' + fsCOST_UNT  + '''                                                                                '
(*자금종류-자체자금*)  + '        ,  ''1''                                                                                                  '
(*계정과목         *)  + '        ,  ''' + Aacct_cd + '''                                                                                   '
(*차변금액         *)  + '        ,  (case when '''+ Acd_yn + '''=''D'' then ' + Amony + ' else null end)                                   '
(*대변금액         *)  + '        ,  (case when '''+ Acd_yn + '''=''C'' then ' + Amony + ' else null end)                                   '
(*최초계정-계정과목*)  + '        ,  (case when '''+ Aacct_cd + '''=''11291'' then ''' + fsACCT_CD + ''' else ''' + Aacct_cd + ''' end)     '  
(*예산합의번호     *)  + '        ,  ''''                                                                                                   '
(*전표처리단계     *)  + '        ,  ''1''                                                                                                  '
(*품명(건명)       *)  + '        ,  rtrim(''' + fsEXP_NM    + ''')                                                                         '
(*상대처           *)  + '        ,  rtrim(''' + fsUS_VEN_NM + ''')                                                                         '
                       + '        ,  (case ''' + Aacct_cd + ''' when ''11114'' then ''' + ls11114BNK_CD + '''                               '
                       + '                                      when ''11113'' then ''' + ls11113BNK_CD + '''                               '
(*은행코드         *)  + '                                      else null   end )                                                           '
                       + '        ,  (case ''' + Aacct_cd + ''' when ''11114'' then ''' + ls11114ACCNO + '''                                '
                       + '                                      when ''11113'' then ''' + ls11113ACCNO + '''                                '
(*계좌번호         *)  + '                                      else null   end )                                                           '
                       + '        ,  (case ''' + Aacct_cd + ''' when ''11114'' then ''' + ls11114MGTNO + '''                                '
                       + '                                      when ''11113'' then ''' + ls11113MGTNO + '''                                '
(*관리번호         *)  + '                                      else substring(''' + fsCONT_NO + ''',7,9)   end )                           '
(*거래처구분(기타) *)  + '        ,  ''3''                                                                                                  '
(*적요             *)  + '        ,  null                                                                                                   '
                       + '        ,  (case ''' + Aacct_cd + ''' when ''11114'' then ''1''                                                   '
                       + '                                      when ''11113'' then ''0''                                                   '
(*예금처리코드     *)  + '                                      else null   end )                                                           '
(*관리항목1        *)  + '        ,  ''' + fsCONT_NO + '''                                                                                  '
(*관리항목2        *)  + '        ,  null                                                                                                   '
(*관리항목3        *)  + '        ,  null                                                                                                   '
(*수표번호         *)  + '        ,  null                                                                                                   '
(*예산항목코드     *)  + '        ,  0                                                                                                      ' 
(*등록프로그램     *)  + '        , ''GC2'')                                                                                                '     ;
         
         
         ExecSQL;
         
     end;
  except
      on E: Exception do                                                               
      begin                                                                                                 
                                                                                                            
         llRc := 0;                                                                                         
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         ShowMessage(lsStep + E.Message);                                                                   
         Exit;                                                                                              
      end;                                                                                                  
   end;                                                                                                     
   llRc := 1;
   Result := llRc;

end;

function gec_sel_GECDCMNT_03() : String;
var
   lsQuery : String;
begin
   (*외자관리하위의 결의서화면들에서 계약내용 참조시 CDSet1의  쿼리문*) 
   lsQuery := ' Select  A.CONT_SEND_CD||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) CONT_NO,    '
            + '         A.REQ_DEPT_CD           REQ_DEPT_CD,                                                   '
            + '         A.CNSLT_NO              CNSLT_NO,                                                      '
            + '         A.CONT_DTE              CONT_DTE,                                                      '
            + '         A.VENDOR_CD             VENDOR_CD,                                                     '
            + '         A.CONT_WAY_CD           CONT_WAY_CD,                                                   '
            + '         A.CONT_SDTE             CONT_SDTE,                                                     '
            + '         A.CONT_EDTE             CONT_EDTE,                                                     '
            + '         A.CUR_UNT               CUR_UNT,                                                       '
            + '         A.CONT_MONY             CONT_MONY,                                                     '
            + '         A.MTR_CNT               MTR_CNT,                                                       '
            + '         A.EXP_NM                EXP_NM,                                                        '
            + '         A.OCC_CD                OCC_CD,                                                        '
            + '         A.SEND_END_CD           SEND_END_CD,                                                   '
            + '         A.CONT_CLS              CONT_CLS,                                                      '
            + '         A.CHRG                  CHRG,                                                          '
            + '         A.ID                    ID,                                                            '
            + '         A.USER_DATE             USER_DATE,                                                     '
            + '         B.LINE_NO               LINE_NO,                                                       '
            + '         B.CNSLT_GRP_CD          CNSLT_GRP_CD,                                                  '
            + '         B.ASSET_CLS             ASSET_CLS,                                                     '
            + '         B.MTR_CD                MTR_CD,                                                        '
            + '         B.MTR_SUBCD             MTR_SUBCD,                                                     '
            + '         B.CASE_UNT              CASE_UNT,                                                      '
            + '         B.CONV_QTY              CONV_QTY,                                                      '
            + '         B.ACCT_CD               ACCT_CD,                                                       '
            + '         B.REQ_QTY               REQ_QTY,                                                       '
            + '         B.CONT_POINT_QTY        QTY,                                                           '
            + '         B.PRC                   PRC,                                                           '
            + '         B.MONY                  MONY,                                                          '
            + '         B.MAKER_CD              MAKER_CD,                                                      '
            + '         B.PUTIN_SUM_QTY         PUTIN_SUM_QTY,                                                 '
            + '         B.LST_PUTIN_DTE         LST_PUTIN_DTE,                                                 '
            + '         B.PUTIN_END_YN          PUTIN_END_YN,                                                  '
            + '         B.ACPTNO                ACPTNO,                                                        '
            + '         C.MTR_NM_KOR            MTR_NM_KOR,                                                    '
            + '         C.SZ                    SZ,                                                            '
            + '         C.UNT                   UNT,                                                           '
            + '         D.VENDOR_NM             VENDOR_NM,                                                     '
            + '         D.PRESI                 PRESI,                                                         '
            + '         D.ADDR                  ADDR,                                                          '
            + '         D.PHONE1                PHONE1,                                                        '
            + '         E.MAKER_NM              MAKER_NM,                                                      '
            + '         F.DEPT_NM               DEPT_NM,                                                       '
            + '         G.CODNAME               CODNAME                                                        '
            + ' from   GECDCMNT A, GECDDETT B, GEMTCDIT C, GEVNDIFT D, GEMANCOT E, CCDEPART F, CCCODEST G      '
            + ' Where  A.CONT_SEND_CD     = B.CONT_SEND_CD                                                     '
            + ' And    A.DEPT_CD          = B.DEPT_CD                                                          '
            + ' And    A.YR               = B.YR                                                               '
            + ' And    A.SEQ              = B.SEQ                                                              '
            + ' And    B.ASSET_CLS        = C.ASSET_CLS                                                        '
            + ' And    B.MTR_CD           = C.MTR_CD                                                           '
            + ' And    B.MTR_SUBCD        = C.MTR_SUBCD                                                        '
            + ' And    A.VENDOR_CD        = D.VENDOR_CD                                                        '
            + ' and    C.BUY_REQ_YN       = ''Y''                                                              '
            + ' And    B.MAKER_CD         *= E.MAKER_CD                                                        '
            + ' And    A.REQ_DEPT_CD      *= F.DEPT_CD                                                         '
            + ' And    G.CODEGUBN         = ''156''                                                            '
            + ' And    A.CONT_WAY_CD      = G.CCD                                                              '
            + ' And    A.CONT_SEND_CD     = :I_CONT_SEND_CD                                                    '
            + ' And    A.DEPT_CD          = :I_DEPT_CD                                                         '
            + ' And    A.YR               = :I_YR                                                              '
            + ' And    A.SEQ              = convert(integer, :I_SEQ)                                           '
            + ' Order  by B.LINE_NO                                                                            ' ;
   Result := lsQuery;
end;


function geo_sel_GEOGDCMT_02() : String;
var
   lsQuery : String;
begin
   (*외자관리하위의 결의서화면들에서 계약내용 참조시 CDSet2의  쿼리문*) 
   lsQuery := ' select    A.SLP_CLS          A_SLP_CLS,                 '
            + '           A.DEPT_CD          A_DEPT_CD,                 '
            + '           A.YR               A_YR,                      ' 
            + '           A.SEQ              A_SEQ,                     ' 
            + '           A.CONT_NO          A_CONT_NO,                 ' 
            + '           A.BMONY_SLPNO      A_BMONY_SLPNO,             ' 
            + '           A.BMONY_SLI_DTE    A_BMONY_SLI_DTE,           ' 
            + '           A.MAK_DTE          A_MAK_DTE,                 ' 
            + '           A.OG_MONY          A_OG_MONY,                 ' 
            + '           A.AMOUNT           A_AMOUNT,                  ' 
            + '           A.EXP_NM           A_EXP_NM,                  '
            + '           A.CTNT             A_CTNT,                    ' 
            + '           A.ACCT_CD          A_ACCT_CD,                 ' 
            + '           A.US_VEN_CD        A_US_VEN_CD,               ' 
            + '           A.US_VEN_EXP       A_US_VEN_EXP,              ' 
            + '           A.US_VEN_NM        A_US_VEN_NM,               ' 
            + '           A.LC_DTE           A_LC_DTE,                  ' 
            + '           A.LC_NO            A_LC_NO,                   ' 
            + '           A.BL_NO            A_BL_NO,                   '
            + '           A.SLP_CLS_CD       A_SLP_CLS_CD,              ' 
            + '           A.PUTIN_DTE        A_PUTIN_DTE,               ' 
            + '           A.DELAY_DAYS       A_DELAY_DAYS,              ' 
            + '           A.DELAY_MONY       A_DELAY_MONY,              ' 
            + '           A.SLP_SEQ_NO       A_SLP_SEQ_NO,              ' 
            + '           A.SLP_BMONY_CD     A_SLP_BMONY_CD,            ' 
            + '           A.USER_DATE        A_USER_DATE,               ' 
            + '           A.ID               A_ID,                      '
            + '           B.REM_CD           B_REM_CD,                  ' 
            + '           B.OG_MONY          B_OG_MONY,                 ' 
            + '           B.REM              B_REM,                     ' 
            + '          A.SLP_REGDTE       SLP_REGDTE,                 '
            + '          A.SLPNO            SLPNO,                      '
            + '          D.SLP_ACT_CD       D_SLP_ACT_CD                '
            + '   from                                                  '
            + '  GEOGDCMT A, GEOGDDET B, GCPSLPFT D                     ' 
            + '  where                                                  '
            + '        A.CONT_NO      = :I_CONT_NO                      '
            + '    and A.SLP_CLS_CD   = rtrim( :I_SLP_CLS_CD )         '
            + '    and A.SLP_CLS      = B.SLP_CLS                       '
            + '    and A.DEPT_CD      = B.DEPT_CD                       '
            + '    and A.YR           = B.YR                            '
            + '    and A.SEQ          = B.SEQ                           '
            + '    and A.SLP_REGDTE            *= D.REGDTE              '
            + '    and substring(A.SLPNO,1,8)  *= D.FIS_DTE             '
            + '    and substring(A.SLPNO,9,1)  *= D.SLP_CD              '
            + '    and substring(A.SLPNO,10,3) *= D.SEQNO               '
            + '    and ((D.ROWNO = 1) or (D.ROWNO is null))             ';
   Result := lsQuery;
end;

function geo_sel_GEOGDCMT_03() : String;
var
   lsQuery : String;
begin
   (*외자관리하위의 결의서화면들에서 전표번호참조시 CDSet3의  쿼리문*)
   lsQuery :=  ' select  A.SLP_CLS            A_SLP_CLS,                     '
             + '         A.DEPT_CD            A_DEPT_CD,                     '
             + '         A.YR                 A_YR,                          '
             + '         A.SEQ                A_SEQ,                         '
             + '         A.CONT_NO            A_CONT_NO,                     '
             + '         A.BMONY_SLPNO        A_BMONY_SLPNO,                 '
             + '         A.BMONY_SLI_DTE      A_BMONY_SLI_DTE,               '
             + '         A.MAK_DTE            A_MAK_DTE,                     '
             + '         A.OG_MONY            A_OG_MONY,                     '
             + '         A.AMOUNT             A_AMOUNT,                      '
             + '         A.EXP_NM             A_EXP_NM,                      '
             + '         A.CTNT               A_CTNT,                        '
             + '         A.ACCT_CD            A_ACCT_CD,                     '
             + '         A.US_VEN_CD          A_US_VEN_CD,                   '
             + '         A.US_VEN_EXP         A_US_VEN_EXP,                  '
             + '         A.US_VEN_NM          A_US_VEN_NM,                   '
             + '         A.LC_DTE             A_LC_DTE,                      '
             + '         A.LC_NO              A_LC_NO,                       '
             + '         A.BL_NO              A_BL_NO,                       '
             + '         A.SLP_CLS_CD         A_SLP_CLS_CD,                  '
             + '         A.PUTIN_DTE          A_PUTIN_DTE,                   '
             + '         A.DELAY_DAYS         A_DELAY_DAYS,                  '
             + '         A.DELAY_MONY         A_DELAY_MONY,                  '
             + '         A.SLP_SEQ_NO         A_SLP_SEQ_NO,                  '
             + '         A.SLP_BMONY_CD       A_SLP_BMONY_CD,                '
             + '         A.ID                 A_ID,                          '
             + '         A.USER_DATE          A_USER_DATE,                   '
             + '         B.REM_CD             B_REM_CD,                      '
             + '         B.OG_MONY            B_OG_MONY,                     '
             + '         B.REM                B_REM,                         '
             + '         C.VENDOR_NM          C_VENDOR_NM,                   '
             + '         '' ''                Stateflag,                     '                  
             + '         A.SLP_REGDTE         SLP_REGDTE,                    '
             + '         A.SLPNO              SLPNO,                         '
             + '         D.SLP_ACT_CD         D_SLP_ACT_CD                   '
             + '   from                                                      '
             + '         GEOGDCMT A, GEOGDDET B, GEVNDIFT C  , GCPSLPFT D    '
             + '  where                                                      '
             + '        A.SLP_CLS    = B.SLP_CLS                             '
             + '    and A.DEPT_CD    = B.DEPT_CD                             '
             + '    and A.YR         = B.YR                                  '
             + '    and A.SEQ        = B.SEQ                                 '
             + '    and A.US_VEN_CD  *= C.VENDOR_CD                          '
             + '    and A.SLP_CLS    = :I_SLP_CLS                            '       
             + '    and A.DEPT_CD    = :I_DEPT_CD                            '       
             + '    and A.YR         = :I_YR                                 '       
             + '    and A.SEQ        = convert(integer, :I_SEQ)              '
             + '    and A.SLP_CLS_CD = :I_SLP_CLS_CD                         '       
             + '    and A.SLP_REGDTE            *= D.REGDTE                  '
             + '    and substring(A.SLPNO,1,8)  *= D.FIS_DTE                 '
             + '    and substring(A.SLPNO,9,1)  *= D.SLP_CD                  '
             + '    and substring(A.SLPNO,10,3) *= D.SEQNO                   '
             + '    and ((D.ROWNO = 1) or (D.ROWNO is null))                 ';

   Result := lsQuery;
end;


function geo_sel_GEOGDCMT_05() : String;
var
   lsQuery : String;
begin
   lsQuery  := ' select  A.SLP_CLS               A_SLP_CLS         '
             + '      ,  A.DEPT_CD               A_DEPT_CD         '
             + '      ,  A.YR                    A_YR              '
             + '      ,  isnull(A.SEQ, 0)        A_SEQ             '
             + '      ,  A.CONT_NO               A_CONT_NO         '
             + '      ,  A.BMONY_SLPNO           A_BMONY_SLPNO     '
             + '      ,  A.BMONY_SLI_DTE         A_BMONY_SLI_DTE   '
             + '      ,  A.MAK_DTE               A_MAK_DTE         '
             + '      ,  isnull(A.OG_MONY, 0)    A_OG_MONY         '
             + '      ,  isnull(A.AMOUNT , 0)    A_AMOUNT          '
             + '      ,  A.EXP_NM                A_EXP_NM          '
             + '      ,  A.CTNT                  A_CTNT            '
             + '      ,  A.ACCT_CD               A_ACCT_CD         '
             + '      ,  A.US_VEN_CD             A_US_VEN_CD       '
             + '      ,  A.US_VEN_EXP            A_US_VEN_EXP      '
             + '      ,  A.US_VEN_NM             A_US_VEN_NM       '
             + '      ,  A.LC_DTE                A_LC_DTE          '
             + '      ,  A.LC_NO                 A_LC_NO           '
             + '      ,  A.BL_NO                 A_BL_NO           '
             + '      ,  A.SLP_CLS_CD            A_SLP_CLS_CD      '
             + '      ,  A.PUTIN_DTE             A_PUTIN_DTE       '
             + '      ,  isnull(A.DELAY_DAYS, 0) A_DELAY_DAYS      '
             + '      ,  isnull(A.DELAY_MONY, 0) A_DELAY_MONY      '
             + '      ,  isnull(A.SLP_SEQ_NO, 0) A_SLP_SEQ_NO      '
             + '      ,  A.SLP_BMONY_CD          A_SLP_BMONY_CD    '
             + '      ,  A.USER_DATE             A_USER_DATE       '
             + '      ,  A.ID                    A_ID              '
             + '      ,  B.REM_CD                B_REM_CD          '
             + '      ,  isnull(B.OG_MONY, 0)    B_OG_MONY         '
             + '      ,  B.REM                   B_REM             '
             + '      ,  A.SLP_REGDTE            SLP_REGDTE        '
             + '      ,  A.SLPNO                 SLPNO             '
             + '      ,  D.SLP_ACT_CD            D_SLP_ACT_CD      '
             + '   from                                            '
             + '        GEOGDCMT A, GEOGDDET B, GCPSLPFT D         '
             + '  where                                            '
             + '        A.SLP_REGDTE            *= D.REGDTE        '
             + '    and substring(A.SLPNO,1,8)  *= D.FIS_DTE       '
             + '    and substring(A.SLPNO,9,1)  *= D.SLP_CD        '
             + '    and substring(A.SLPNO,10,3) *= D.SEQNO         '
             + '    and ((D.ROWNO = 1) or (D.ROWNO is null))       '
             + '    and A.CONT_NO            = :I_CONT_NO          '
             + '    and A.SLP_CLS_CD         = :I_SLP_CLS_CD       '
             + '    and A.SLP_SEQ_NO         = :I_SLP_SEQ_NO       '
             + '    and A.SLP_CLS            = B.SLP_CLS           '
             + '    and A.DEPT_CD            = B.DEPT_CD           '
             + '    and A.YR                 = B.YR                '
             + '    and A.SEQ                = B.SEQ               ';
   Result := lsQuery;
end;


end.

