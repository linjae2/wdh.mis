unit ge2_t_06_c;

interface
uses SysUtils,
     Windows,
     Messages,
     Classes,
     Controls,
     Forms,
     ADODB,
     Dialogs,
     Variants;

(*사용부서전일재고량 조회*)
function sel_GEUSDLDT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE: string): Double;

(*사용부서 일통계 재계산*)
function setGEUSDLDT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE,
     B_M_STCK_QTY, PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY,
     BACK_POUT_SUM_QTY, ADJ_SUM_QTY, BAD_SUM_QTY, OCS_SUM_QTY: string): Integer;

(*사용부서 재고원장 재계산*)
function setGEUSDSTT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY: string): Integer;

function ge2_t_06_001 (USE_DEPT_CD: string;
     DTE_FROM: string;
     DTE_TO: string;
     CODEGUBN: string;
     CCD: string): LongInt;
function ge2_t_06_002 (CODEGUBN: string;
     CCD: string;
     CODNAME: string;
     ETC: string;
     UPDATE: string): LongInt;
function ge2_t_06_003 (DEPT_CD: string;
     MGT_DEPT: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     DTE_F: string;
     DTE_T: string): LongInt;

function ge2_t_close_month (DEPT_CD: string;
     CLS_YYMM: string;
     ETC: string;
     UPDATE: string): LongInt;

implementation
uses DBT0, DBT1,
     GECommon,
     GEFunc;
(*사용부서전일재고량 조회*)

function sel_GEUSDLDT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE: string): Double;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     liInx: Integer;

begin
     lsStep := '';
     Result := -1;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '사용부서전일재고량[GEUSDLDT] 조회 ';
               SQL.Text := ' select  a.B_M_STCK_QTY   B_M_STCK_QTY                                '
                    + '  from   GEUSDLDT a                                                   '
                    + ' where   a.USE_DEPT_CD  = ''' + USE_DEPT_CD + '''               '
                    //2005-01-15                   + '   and   a.MANA_DEPT_CD = ''' + MANA_DEPT_CD      + '''               '
               + '   and   a.ASSET_CLS    = ''' + ASSET_CLS + '''               '
                    + '   and   a.MTR_CD       = ''' + MTR_CD + '''               '
                    + '   and   a.MTR_SUBCD    = ''' + MTR_SUBCD + '''               '
                    + '   and   a.DTE = (select max(aa.DTE)                                  '
                    + '                    from GEUSDLDT aa                                  '
                    + '                   where aa.USE_DEPT_CD  = a.USE_DEPT_CD              '
                    //2005-01-15                   + '                     and aa.MANA_DEPT_CD = a.MANA_DEPT_CD             '
               + '                     and aa.ASSET_CLS    = a.ASSET_CLS                '
                    + '                     and aa.MTR_CD       = a.MTR_CD                   '
                    + '                     and aa.MTR_SUBCD    = a.MTR_SUBCD                '
                    + '                     and aa.DTE          <= ''' + DTE + ''') ';
               Open;
               if RecordCount < 1 then
                    Exit;
               Result := FieldByName ('B_M_STCK_QTY').AsFloat;
          end;
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
end;

(*사용부서 재고원장 재고 재계산*)

function setGEUSDLDT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE,
     B_M_STCK_QTY, PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY,
     BACK_POUT_SUM_QTY, ADJ_SUM_QTY, BAD_SUM_QTY, OCS_SUM_QTY: string): Integer;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep: string;
     liInx: Integer;

begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               if B_M_STCK_QTY = '' then
                    B_M_STCK_QTY := '0';
               if PUTIN_SUM_QTY = '' then
                    PUTIN_SUM_QTY := '0';
               if TOUT_SUM_QTY = '' then
                    TOUT_SUM_QTY := '0';
               if BACK_PUTIN_SUM_QTY = '' then
                    BACK_PUTIN_SUM_QTY := '0';
               if BACK_POUT_SUM_QTY = '' then
                    BACK_POUT_SUM_QTY := '0';
               if ADJ_SUM_QTY = '' then
                    ADJ_SUM_QTY := '0';
               if BAD_SUM_QTY = '' then
                    BAD_SUM_QTY := '0';
               if OCS_SUM_QTY = '' then
                    OCS_SUM_QTY := '0';

               Close;
               SQL.Clear;
               SQL.Text := 'select B_M_STCK_QTY                              '
                    + '  from GEUSDLDT                                  '
                    + ' where   USE_DEPT_CD  = ''' + USE_DEPT_CD + ''''
                    //2005-01-15                   + '   and   MANA_DEPT_CD = ''' + MANA_DEPT_CD  + ''''
               + '   and   ASSET_CLS    = ''' + ASSET_CLS + ''''
                    + '   and   MTR_CD       = ''' + MTR_CD + ''''
                    + '   and   MTR_SUBCD    = ''' + MTR_SUBCD + ''''
                    + '   and   DTE          = ''' + DTE + '''';

               Open;
               if RecordCount > 0 then
               begin
                    Close;
                    SQL.Clear;
                    lsStep := '사용부서 재고원장 수정';
                    SQL.Text := ' update  GEUSDLDT                                '
                         + ' set     B_M_STCK_QTY       = B_M_STCK_QTY       + ' + B_M_STCK_QTY
                         + '        ,PUTIN_SUM_QTY      = PUTIN_SUM_QTY      + ' + PUTIN_SUM_QTY
                         + '        ,TOUT_SUM_QTY       = TOUT_SUM_QTY       + ' + TOUT_SUM_QTY
                         + '        ,BACK_PUTIN_SUM_QTY = BACK_PUTIN_SUM_QTY + ' + BACK_PUTIN_SUM_QTY
                         + '        ,BACK_POUT_SUM_QTY  = BACK_POUT_SUM_QTY  + ' + BACK_POUT_SUM_QTY
                         + '        ,ADJ_SUM_QTY        = ADJ_SUM_QTY        + ' + ADJ_SUM_QTY
                         + ' where   USE_DEPT_CD  = ''' + USE_DEPT_CD + ''''
                         //2005-01-15                      + '   and   MANA_DEPT_CD = ''' + MANA_DEPT_CD       + ''''
                    + '   and   ASSET_CLS    = ''' + ASSET_CLS + ''''
                         + '   and   MTR_CD       = ''' + MTR_CD + ''''
                         + '   and   MTR_SUBCD    = ''' + MTR_SUBCD + ''''
                         + '   and   DTE          = ''' + DTE + '''';
                    ExecSQL;
               end
               else
               begin
                    Close;
                    SQL.Clear;
                    lsStep := '사용부서 재고원장 등록';
                    SQL.Text := ' insert into GEUSDLDT(USE_DEPT_CD        ,           '
                         + '                      MANA_DEPT_CD       ,           '
                         + '                      ASSET_CLS          ,           '
                         + '                      MTR_CD             ,           '
                         + '                      MTR_SUBCD          ,           '
                         + '                      DTE                ,           '
                         + '                      B_M_STCK_QTY       ,           '
                         + '                      PUTIN_SUM_QTY      ,           '
                         + '                      TOUT_SUM_QTY       ,           '
                         + '                      BACK_PUTIN_SUM_QTY ,           '
                         + '                      BACK_POUT_SUM_QTY  ,           '
                         + '                      ADJ_SUM_QTY        ,           '
                         + '                      BAD_SUM_QTY        ,           '
                         + '                      OCS_SUM_QTY        )           '
                         + '               values( rtrim(''' + USE_DEPT_CD + ''')'
                         + '                     , rtrim(''' + MANA_DEPT_CD + ''')'
                         + '                     , rtrim(''' + ASSET_CLS + ''')'
                         + '                     , rtrim(''' + MTR_CD + ''')'
                         + '                     , rtrim(''' + MTR_SUBCD + ''')'
                         + '                     , rtrim(''' + DTE + ''')'
                         + '                     , ' + B_M_STCK_QTY
                         + '                     , ' + PUTIN_SUM_QTY
                         + '                     , ' + TOUT_SUM_QTY
                         + '                     , ' + BACK_PUTIN_SUM_QTY
                         + '                     , ' + BACK_POUT_SUM_QTY
                         + '                     , ' + ADJ_SUM_QTY
                         + '                     , ' + BAD_SUM_QTY
                         + '                     , ' + OCS_SUM_QTY
                         + '                     )                               ';
                    ExecSQL;
               end;

          end;
     except
          on E: Exception do
          begin
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := 1;
     Result := llRc;
end;

(*사용부서 재고원장 재계산*)

function setGEUSDSTT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, CURR_STCK_QTY: string): Integer;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep: string;
     liInx: Integer;

begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               if CURR_STCK_QTY = '' then
                    CURR_STCK_QTY := '0';

               Close;
               SQL.clear;
               lsStep := '사용부서재고원장[GEUSDSTT] 조회 ';
               SQL.Text := ' select CURR_STCK_QTY                           '
                    + '   from GEUSDSTT                                '
                    + ' where   USE_DEPT_CD  = ''' + USE_DEPT_CD + ''''
                    //2005-01-15                   + '   and   MANA_DEPT_CD = ''' + MANA_DEPT_CD + ''''
               + '   and   ASSET_CLS    = ''' + ASSET_CLS + ''''
                    + '   and   MTR_CD       = ''' + MTR_CD + ''''
                    + '   and   MTR_SUBCD    = ''' + MTR_SUBCD + '''';
               Open;

               if RecordCount > 0 then
               begin

                    CLose;
                    SQL.Clear;
                    lsStep := '사용부서재고원장[GEUSDSTT] 수정 ';
                    SQL.Text := ' update  GEUSDSTT                              '
                         + '    set  CURR_STCK_QTY = CURR_STCK_QTY + ' + CURR_STCK_QTY
                         + ' where   USE_DEPT_CD  = ''' + USE_DEPT_CD + ''''
                         //2005-01-15                      + '   and   MANA_DEPT_CD = ''' + MANA_DEPT_CD + ''''
                    + '   and   ASSET_CLS    = ''' + ASSET_CLS + ''''
                         + '   and   MTR_CD       = ''' + MTR_CD + ''''
                         + '   and   MTR_SUBCD    = ''' + MTR_SUBCD + '''';
                    ExecSQL;
               end
               else
               begin

                    Close;
                    SQL.Clear;
                    lsStep := '사용부서재고원장[GEUSDSTT] 등록 ';
                    SQL.Text := ' insert into GEUSDSTT(USE_DEPT_CD,                      '
                         + '                      MANA_DEPT_CD,                     '
                         + '                      ASSET_CLS,                        '
                         + '                      MTR_CD,                           '
                         + '                      MTR_SUBCD,                        '
                         + '                      CURR_STCK_QTY)                    '
                         + '               values( rtrim(''' + USE_DEPT_CD + ''') '
                         + '                     , rtrim(''' + MANA_DEPT_CD + ''') '
                         + '                     , rtrim(''' + ASSET_CLS + ''') '
                         + '                     , rtrim(''' + MTR_CD + ''') '
                         + '                     , rtrim(''' + MTR_SUBCD + ''') '
                         + '                     , ' + CURR_STCK_QTY
                         + '                     )                                  ';
                    ExecSQL;
               end;

          end;
     except
          on E: Exception do
          begin
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := 1;
     Result := llRc;
end;

function ge2_t_06_001 (USE_DEPT_CD: string;
     DTE_FROM: string;
     DTE_TO: string;
     CODEGUBN: string;
     CCD: string): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep: string;
     liInx: Integer;
begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '사용부서 일통계 테이블[GEUSDLDT] 조회 ';
               SQL.Text := ' select DTE  from GEUSDLDT                     '
                    + ' where USE_DEPT_CD like ''' + USE_DEPT_CD + ''''
                    + '   and DTE         =    ''' + DTE_TO + '''';
               Open;

               (* 통계테이블 지우기(To날짜가 있을때)*)
               if RecordCount > 0 then
               begin
                    SQL.Clear;
                    lsStep := '사용부서 일통계 테이블[GEUSDLDT] 삭제 ';
                    SQL.Text := ' delete from GEUSDLDT                          '
                         + ' where USE_DEPT_CD like ''' + USE_DEPT_CD + ''''
                         + '   and DTE         =    ''' + DTE_TO + '''';
                    ExecSQL;
               end;
               Close;

               SQL.Clear;
               lsStep := '사용부서 일통계테이블[GEUSDLDT]' + DTE_TO + '날짜로 생성 ';
               SQL.Text := ' insert into GEUSDLDT(USE_DEPT_CD,                                               '
                    + '                      MANA_DEPT_CD,                                              '
                    + '                      ASSET_CLS,                                                 '
                    + '                      MTR_CD,                                                    '
                    + '                      MTR_SUBCD,                                                 '
                    + '                      DTE,                                                       '
                    + '                      B_M_STCK_QTY,                                              '
                    + '                      PUTIN_SUM_QTY,                                             '
                    + '                      TOUT_SUM_QTY,                                              '
                    + '                      BACK_PUTIN_SUM_QTY,                                        '
                    + '                      BACK_POUT_SUM_QTY,                                         '
                    + '                      ADJ_SUM_QTY,                                               '
                    + '                      BAD_SUM_QTY,                                               '
                    + '                      OCS_SUM_QTY)                                               '
                    + '        select  A.USE_DEPT_CD                                                    '
                    + '              , A.MANA_DEPT_CD                                                   '
                    + '              , A.ASSET_CLS                                                      '
                    + '              , A.MTR_CD                                                         '
                    + '              , A.MTR_SUBCD                                                      '
                    + '              , rtrim(''' + DTE_TO + ''')                                     '
                    + '              , A.B_M_STCK_QTY                                                   '
                    + '              , 0                                                                '
                    + '              , 0                                                                '
                    + '              , 0                                                                '
                    + '              , 0                                                                '
                    + '              , 0                                                                '
                    + '              , 0                                                                '
                    + '              , 0                                                                '
                    + '         from   GEUSDLDT A                                                       '
                    + '        where   A.USE_DEPT_CD like ''' + USE_DEPT_CD + '''                       '
                    + '          and   DTE           = (select  max(AA.DTE)                             '
                    + '                                   from  GEUSDLDT AA                             '
                    + '                                  where  AA.USE_DEPT_CD  = A.USE_DEPT_CD         '
                    //2005-01-15                   + '                                    and  AA.MANA_DEPT_CD = A.MANA_DEPT_CD        '
               + '                                    and  AA.ASSET_CLS    = A.ASSET_CLS           '
                    + '                                    and  AA.MTR_CD       = A.MTR_CD              '
                    + '                                    and  AA.MTR_SUBCD    = A.MTR_SUBCD           '
                    + '                                    and  AA.DTE          like ''' + DTE_FROM + ''''
                    + '                                )                                                ';
               ExecSQL;

               SQL.Clear;
               lsStep := '공통코드테이블[CCCODEST] 삭제 ';
               SQL.Text := ' delete from CCCODEST                    '
                    + '  where CODEGUBN =    ''' + CODEGUBN + ''''
                    + '    and CCD      like ''' + CCD + '''';
               ExecSQL;

               SQL.Clear;
               lsStep := '공통코드테이블[CCCODEST] 추가 ';
               SQL.Text := ' insert into CCCODEST (CODEGUBN,                   '
                    + '                      CCD,                         '
                    + '                      CODNAME,                     '
                    + '                      YN)                          '
                    + '    select distinct                                '
                    + '           ''183'',                                '
                    + '           USE_DEPT_CD || substring(DTE, 1, 4),       '
                    + '           getdate()  ,                            '
                    + '           ''Y''                                   '
                    + '      from GEUSDLDT                                '
                    + '     where DTE          =   ''' + DTE_TO + ''''
                    + '       and USE_DEPT_CD like ''' + USE_DEPT_CD + '''';
               ExecSQL;

          end;
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := 1;
     Result := llRc;
end;

function ge2_t_06_002 (CODEGUBN: string;
     CCD: string;
     CODNAME: string;
     ETC: string;
     UPDATE: string): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep: string;
     liInx: Integer;
begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               if UPDATE = '' then
               begin
                    llRc := rollback_work (ADOQuery9);
                    llRc := 0;
                    Exit;
               end;
               if (UPDATE = 'E') or (UPDATE = 'D') then
               begin
                    SQL.Clear;
                    lsStep := '공통코드테이블[CCCODEST] 삭제 ';
                    SQL.Text := ' delete from CCCODEST                    '
                         + '  where CODEGUBN =    ''' + CODEGUBN + ''''
                         + '    and CCD      like ''' + CCD + '''';
                    ExecSQL;
               end;
               if UPDATE <> 'D' then
               begin
                    if CCD = '%' then
                    begin
                         SQL.clear;
                         lsStep := '사용부서재고원장으로 공통코드테이블[CCCODEST] 등록 ';
                         SQL.text := ' insert into CCCODEST(CODEGUBN,                           '
                              + '                     CCD,                                 '
                              + '                     CODNAME,                             '
                              + '                     ETC)                                 '
                              + '    select distinct                                       '
                              + '           ''182''                                        '
                              + '          , USE_DEPT_CD                                   '
                              + '          , ''' + FormatDateTime ('YYYY-MM-DD', date) + ''''
                              + '          , rtrim(''' + ETC + ''')'
                              + '     from  GEUSDSTT                                       '
                              + '    where  USE_DEPT_CD like ''' + CCD + '''        ';
                         ExecSQL;
                    end
                    else
                    begin
                         SQL.Clear;
                         lsStep := '공통코드테이블[CCCODEST] 등록 ';
                         SQL.Text := ' insert into CCCODEST(CODEGUBN,  '
                              + '                     CCD,        '
                              + '                     CODNAME,    '
                              + '                     ETC)        '
                              + '              values( rtrim(''' + CODEGUBN + ''') '
                              + '                    , rtrim(''' + CCD + ''') '
                              + '                    , rtrim(''' + CODNAME + ''') '
                              + '                    , rtrim(''' + ETC + '''))';
                         ExecSQL;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := 1;
     Result := llRc;
end;

function ge2_t_close_month (DEPT_CD: string;
     CLS_YYMM: string;
     ETC: string;
     UPDATE: string): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep: string;
     liInx: Integer;
begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               if UPDATE = '' then
               begin
                    llRc := rollback_work (ADOQuery9);
                    llRc := 0;
                    Exit;
               end;
               if (UPDATE = 'D') then
               begin
                    SQL.Clear;
                    lsStep := '마감 테이블 정보[GEMONTH_DEPTCLS] 삭제 ';
                    SQL.Text := ' delete from GEMONTH_DEPTCLS    '
                         + '  where DEPT_CD LIKE  ' + QuotedStr (DEPT_CD)
                         + '    and YYYYMM   =    ' + QuotedStr (Copy (CLS_YYMM, 1, 6));
                    ExecSQL;
               end;
               if UPDATE <> 'D' then
               begin
                    if DEPT_CD = '%' then
                    begin
                         SQL.Clear;
                         lsStep := '마감 테이블 정보[GEMONTH_DEPTCLS] 삭제 ';
                         SQL.Text := ' delete from GEMONTH_DEPTCLS    '
                              + '  where DEPT_CD LIKE    ' + QuotedStr (DEPT_CD)
                              + '    and YYYYMM     =    ' + QuotedStr (Copy (CLS_YYMM, 1, 6));
                         ExecSQL;

                         SQL.clear;
                         lsStep := '사용부서재고원장으로 공통코드테이블[CCCODEST] 등록 ';
                         SQL.text := ' insert into GEMONTH_DEPTCLS          '
                              + '  SELECT DISTINCT ' + QuotedStr (Copy (CLS_YYMM, 1, 6)) + ' , USE_DEPT_CD, '
                              + '  ' + QuotedStr (CLS_YYMM) + ', ' + QuotedStr (ETC) + ',' + QuotedStr (s_UserId) + ',' + QuotedStr (s_UserId) + ','
                              + '  ' + QuotedStr (CLS_YYMM) + ' FROM GEUSDSTT '
                              + '   WHERE  USE_DEPT_CD LIKE ''' + DEPT_CD + '''        ';
                         ExecSQL;
                    end
                    else
                    begin
                         SQL.Clear;
                         SQL.Text := ' SELECT * FROM GEMONTH_DEPTCLS    '
                              + '  where DEPT_CD = ' + QuotedStr (DEPT_CD)
                              + '    and YYYYMM  = ' + QuotedStr (Copy (CLS_YYMM, 1, 6));
                         Open;
                         if RecordCount > 0 then
                         begin
                              SQL.clear;
                              SQL.text := ' UPDATE GEMONTH_DEPTCLS SET                      '
                                   + '  CLS_COMM  = ' + QuotedStr (ETC) + ' , '
                                   + '  UPDTE_ID  = ' + QuotedStr (s_UserId) + ' , '
                                   + '  UPDTE_DTE = ' + QuotedStr (CLS_YYMM) + '         '
                                   + '  WHERE YYYYMM =  ' + QuotedStr (Copy (CLS_YYMM, 1, 6))
                                   + '    AND DEPT_CD  =  ' + QuotedStr (DEPT_CD);
                              ExecSQL;
                         end
                         else
                         begin
                              SQL.clear;
                              lsStep := '사용부서재고원장으로 공통코드테이블[CCCODEST] 등록 ';
                              SQL.text := ' insert into GEMONTH_DEPTCLS (                                       '
                                   + '  DEPT_CD,YYYYMM,CLS_DTE,CLS_COMM,EDIT_ID,UPDTE_ID,UPDTE_DTE) VALUES ( '
                                   + '  ' + QuotedStr (DEPT_CD) + ', ' + QuotedStr (Copy (CLS_YYMM, 1, 6)) + ' ,  '
                                   + '  ' + QuotedStr (CLS_YYMM) + ', ' + QuotedStr (ETC) + ' , ' + QuotedStr (s_UserId) + ',   '
                                   + '  ' + QuotedStr (s_UserId) + ' , ' + QuotedStr (CLS_YYMM) + '  )';
                              ExecSQL;
                         end;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               ADOQuery9.Free;
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := 1;
     ADOQuery9.Free;
     Result := llRc;
end;

function ge2_t_06_003 (DEPT_CD: string;
     MGT_DEPT: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     DTE_F: string;
     DTE_T: string): LongInt;
var
     ADOQuery9, ADOTemp: TADOQuery;
     llRc: Integer;
     lsStep: string;
     liInx: Integer;
     lsInNum, lsOutNum: string;
     liInCnt, liInLoop, liOutCnt, liOutLoop: Integer;
     liComp: Integer;
     lfOutQty, lfOutBackQty, lfOutAdjQty: Double;
     lfNowStck: Double;
     lvIn_Dte,
          lvIn_Num,
          lvIn_Asset,
          lvIn_Cd,
          lvIn_Sub,
          lvIn_Mgt,
          lvIn_Aqty,
          lvIn_Cqty,
          lvOut_Dte,
          lvOut_Num,
          lvOut_Asset,
          lvOut_Cd,
          lvOut_Sub,
          lvOut_Mgt,
          lvOut_Bqty,
          lvOut_Cqty,
          lvOut_Dqty,
          lvOut_Tqty: Variant;
begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     liInCnt := 0;
     liInLoop := 0;
     liOutCnt := 0;
     liOutLoop := 0;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          ADOTemp := TADOQuery.Create (Application);
          ADOTemp.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               lsStep := '사용부서재고원장[GEUSDSTT] 현재고량 초기화 ';
               SQL.Clear;
               SQL.Text := ' update  GEUSDSTT                              '
                    + '   set  CURR_STCK_QTY = 0                      '
                    + ' where  USE_DEPT_CD  =    ''' + DEPT_CD + ''''
                    //2005-01-15                   + '   and  MANA_DEPT_CD like ''' + MGT_DEPT  + ''''
               + '   and  ASSET_CLS    =    ''1''                '
                    + '   and  MTR_CD       like ''' + MTR_CD + ''''
                    + '   and  MTR_SUBCD    like ''' + MTR_SUBCD + '''';
               ExecSQL;

               lsStep := '기준일자 사용부서 일통계[GEUSDLDT] 삭제';
               SQL.Clear;
               SQL.Text := ' delete from GEUSDLDT                          '
                    + ' where  USE_DEPT_CD  =    ''' + DEPT_CD + ''''
                    //2005-01-15                   + '   and  MANA_DEPT_CD like ''' + MGT_DEPT  + ''''
               + '   and  ASSET_CLS    =    ''1''                '
                    + '   and  MTR_CD       like ''' + MTR_CD + ''''
                    + '   and  MTR_SUBCD    like ''' + MTR_SUBCD + ''''
                    + '   and  DTE   between  ''' + DTE_F + ''' and ''' + DTE_T + '''';
               ExecSQL;

               lsStep := '기준일자 사용부서 입고/반납입고 수량 조회 ';
               ADOTemp.Close;
               ADOTemp.SQL.Clear;
               ADOTemp.SQL.Text := ' select A.PUTIN_DTE                                 PUTIN_DTE,                 '
                    + '        B.ASSET_CLS || B.MTR_CD || B.MTR_SUBCD       IN_NUM   ,                 '
                    + '        B.ASSET_CLS                                  ASSET_CD ,                 '
                    + '        B.MTR_CD                                     MTR_CD   ,                 '
                    + '        B.MTR_SUBCD                                  MTR_SUB_CD,                '
                    + '        C.MGT_DEPT                                   MGT_DEPT,                  '
                    + '        isnull(sum(case when A.PUTIN_CLS=''A'' then B.QTY else 0 end), 0) AQTY, '
                    + '        isnull(sum(case when A.PUTIN_CLS=''C'' then B.QTY else 0 end), 0) CQTY  '
                    + '   from  GEUSDICT A, GEUSDIDT B, GEMTCDIT C                                     '
                    + '  where  C.ASSET_CLS = B.ASSET_CLS                                              '
                    + '    and  C.MTR_CD    = B.MTR_CD                                                 '
                    + '    and  C.MTR_SUBCD = B.MTR_SUBCD                                              '
                    + '    and  C.MGT_DEPT  = ''' + MGT_DEPT + '''                                     '
                    + '    and  B.PUTIN_CLS = A.PUTIN_CLS                                              '
                    + '    and  B.DEPT_CD   = A.DEPT_CD                                                '
                    + '    and  B.YR        = A.YR                                                     '
                    + '    and  B.SEQ       = A.SEQ                                                    '
                    + '    and  B.ASSET_CLS = ''1''                                                    '
                    + '    and  B.MTR_CD    like ''' + MTR_CD + '''                                 '
                    + '    and  B.MTR_SUBCD like ''' + MTR_SUBCD + '''                                 '
                    + '    and  A.DEPT_CD   =    ''' + DEPT_CD + '''                                 '
                    + '    and  A.PUTIN_DTE between  ''' + DTE_F + ''' and ''' + DTE_T + '''           '
                    + ' group by  A.PUTIN_DTE, B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.MGT_DEPT          '
                    + ' order by  B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, A.PUTIN_DTE                      ';
               ADOTemp.Open;
               liInCnt := AdoTemp.RecordCount;
               lvIn_Dte := VarArrayCreate ([0, liInCnt - 1], VarOleStr);
               lvIn_Num := VarArrayCreate ([0, liInCnt - 1], VarOleStr);
               lvIn_Asset := VarArrayCreate ([0, liInCnt - 1], VarOleStr);
               lvIn_Cd := VarArrayCreate ([0, liInCnt - 1], VarOleStr);
               lvIn_Sub := VarArrayCreate ([0, liInCnt - 1], VarOleStr);
               lvIn_Mgt := VarArrayCreate ([0, liInCnt - 1], VarOleStr);
               lvIn_Aqty := VarArrayCreate ([0, liInCnt - 1], VarOleStr);
               lvIn_Cqty := VarArrayCreate ([0, liInCnt - 1], VarOleStr);

               liInx := 0;
               AdoTemp.First;
               while not (AdoTemp.EOF) do
               begin
                    lvIn_Dte[liInx] := ADOTemp.FieldByName ('PUTIN_DTE').AsString;
                    lvIn_Num[liInx] := ADOTemp.FieldByName ('IN_NUM').AsString;
                    lvIn_Asset[liInx] := ADOTemp.FieldByName ('ASSET_CD').AsString;
                    lvIn_Cd[liInx] := ADOTemp.FieldByName ('MTR_CD').AsString;
                    lvIn_Sub[liInx] := ADOTemp.FieldByName ('MTR_SUB_CD').AsString;
                    lvIn_Mgt[liInx] := ADOTemp.FieldByName ('MGT_DEPT').AsString;
                    lvIn_Aqty[liInx] := ADOTemp.FieldByName ('AQTY').AsInteger;
                    lvIn_Cqty[liInx] := ADOTemp.FieldByName ('CQTY').AsInteger;
                    ADOTemp.Next;
                    Inc (liInx);
               end;

               lsStep := '기준일자 사용부서 출고/반납출고/조정 수량 조회 ';
               ADOTemp.Close;
               ADOTemp.SQL.Clear;
               ADOTemp.SQL.Text := ' select A.TOUT_DTE                                              TOUT_DTE ,     '
                    + '        B.ASSET_CLS || B.MTR_CD || B.MTR_SUBCD                  OUT_NUM  ,     '
                    + '        B.ASSET_CLS                                             ASSET_CD ,     '
                    + '        B.MTR_CD                                                MTR_CD   ,     '
                    + '        B.MTR_SUBCD                                             MTR_SUB_CD,    '
                    + '        C.MGT_DEPT                                              MGT_DEPT,      '
                    + '        isnull(sum(case when A.TOUT_CLS in (''B'',''S'') then B.QTY else 0 end), 0)  BQTY,  '
                    + '        isnull(sum(case when A.TOUT_CLS=''C'' then B.QTY else 0 end), 0)             CQTY,  '
                    + '        isnull(sum(case when A.TOUT_CLS=''D'' then B.QTY else 0 end), 0)             DQTY,  '
                    + '        isnull(sum(case when A.TOUT_CLS=''T'' then B.QTY else 0 end), 0)             TQTY   '
                    + '  from  GEUSDOCT A, GEUSDODT B, GEMTCDIT C                                     '
                    + ' where  C.ASSET_CLS = B.ASSET_CLS                                              '
                    + '   and  C.MTR_CD    = B.MTR_CD                                                 '
                    + '   and  C.MTR_SUBCD = B.MTR_SUBCD                                              '
                    + '   and  C.MGT_DEPT  = ''' + MGT_DEPT + '''                                     '
                    + '   and  B.TOUT_CLS  = A.TOUT_CLS                                               '
                    + '   and  B.DEPT_CD   = A.DEPT_CD                                                '
                    + '   and  B.YR        = A.YR                                                     '
                    + '   and  B.SEQ       = A.SEQ                                                    '
                    + '   and  B.ASSET_CLS = ''1''                                                    '
                    + '   and  B.MTR_CD    like ''' + MTR_CD + '''                                 '
                    + '   and  B.MTR_SUBCD like ''' + MTR_SUBCD + '''                                 '
                    + '   and  A.DEPT_CD   =    ''' + DEPT_CD + '''                                 '
                    + '   and  A.TOUT_DTE between ''' + DTE_F + ''' and ''' + DTE_T + '''             '
                    + ' group by A.TOUT_DTE, B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.MGT_DEPT           '
                    + ' order by B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, A.TOUT_DTE                       ';
               ADOTemp.Open;
               liOutCnt := AdoTemp.RecordCount;
               lvOut_Dte := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Num := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Asset := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Cd := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Sub := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Mgt := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Bqty := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Cqty := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Dqty := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);
               lvOut_Tqty := VarArrayCreate ([0, liOutCnt - 1], VarOleStr);

               liInx := 0;
               AdoTemp.First;
               while not (AdoTemp.EOF) do
               begin
                    lvOut_Dte[liInx] := ADOTemp.FieldByName ('TOUT_DTE').AsString;
                    lvOut_Num[liInx] := ADOTemp.FieldByName ('OUT_NUM').AsString;
                    lvOut_Asset[liInx] := ADOTemp.FieldByName ('ASSET_CD').AsString;
                    lvOut_Cd[liInx] := ADOTemp.FieldByName ('MTR_CD').AsString;
                    lvOut_Sub[liInx] := ADOTemp.FieldByName ('MTR_SUB_CD').AsString;
                    lvOut_Mgt[liInx] := ADOTemp.FieldByName ('MGT_DEPT').AsString;
                    lvOut_Bqty[liInx] := ADOTemp.FieldByName ('BQTY').AsInteger;
                    lvOut_Cqty[liInx] := ADOTemp.FieldByName ('CQTY').AsInteger;
                    lvOut_Dqty[liInx] := ADOTemp.FieldByName ('DQTY').AsInteger;
                    lvOut_Tqty[liInx] := ADOTemp.FieldByName ('TQTY').AsInteger;

                    ADOTemp.Next;
                    Inc (liInx);
               end;

               while True do
               begin
                    if (liInCnt <= liInLoop) and (liOutCnt <= liOutLoop) then
                         break;

                    if (liInCnt > liInLoop) then
                         lsInNum := lvIn_Num[liInLoop]
                    else
                         lsInNum := 'ZZZZZZZZZZ';

                    if (liOutCnt > liOutLoop) then
                         lsOutNum := lvIn_Num[liOutLoop]
                    else
                         lsOutNum := 'ZZZZZZZZZZ';

                    lfOutQty := 0;
                    lfOutBackQty := 0;
                    lfOutAdjQty := 0;

                    liComp := StrComp (PChar (lsInNum), PChar (lsOutNum));

                    if (liComp = 0) then
                    begin
                         if (liInCnt < liInLoop) then
                              liComp := 1
                         else if (liOutCnt < liOutLoop) then
                              liComp := -1
                         else
                         begin
                              lsInNum := lvIn_Dte[liInLoop];
                              lsOutNum := lvOut_Dte[liOutLoop];
                              liComp := StrComp (PChar (lsInNum), PChar (lsOutNum));
                         end;
                    end;

                    if liComp < 0 then
                         liComp := -1
                    else if liComp > 0 then
                         liComp := 1;

                    case liComp of
                         0, -1:
                              begin
                                   if liComp = 0 then
                                   begin
                                        lfOutQty := StrToFloatDef (lvOut_Bqty[liOutLoop], 0);
                                        lfOutBackQty := StrToFloatDef (lvOut_Cqty[liOutLoop], 0);
                                        lfOutAdjQty := StrToFloatDef (lvOut_Dqty[liOutLoop], 0) + StrToFloatDef (lvOut_Tqty[liOutLoop], 0);
                                        Inc (liOutLoop);
                                   end;

                                   (*사용부서전일재고량조회*)
                                   lfNowStck := sel_GEUSDLDT (DEPT_CD, lvIn_Mgt[liInLoop], lvIn_Asset[liInLoop], lvIn_Cd[liInLoop], lvIn_Sub[liInLoop], lvIn_Dte[liInLoop]);

                                   if lfNowStck = -1 then
                                   begin
                                        Inc (liInLoop);
                                   end
                                   else
                                   begin
                                        lfNowStck := lfNowStck + StrToFloatDef (lvIn_Aqty[liInLoop], 0) + StrToFloatDef (lvIn_Cqty[liInLoop], 0) -
                                             (lfOutQty + lfOutBackQty + lfOutAdjQty);

                                        (*사용부서 일통계 재계산*)
                                        llRc := setGEUSDLDT (DEPT_CD, lvIn_Mgt[liInLoop], lvIn_Asset[liInLoop], lvIn_Cd[liInLoop], lvIn_Sub[liInLoop], lvIn_Dte[liInLoop],
                                             FloatToStr (lfNowStck), lvIn_Aqty[liInLoop], FloatToStr (lfOutQty), lvIn_Cqty[liInLoop],
                                             FloatToStr (lfOutBackQty), FloatToStr (lfOutAdjQty), '0', '0');
                                        if llRc < 1 then
                                        begin
                                             llRc := rollback_work (ADOQuery9);
                                             llRc := 0;
                                             Exit;
                                        end;

                                        (*사용부서 재고 원장 재계산 *)
                                        llRc := setGEUSDSTT (DEPT_CD, lvIn_Mgt[liInLoop], lvIn_Asset[liInLoop], lvIn_Cd[liInLoop], lvIn_Sub[liInLoop], FloatToStr (lfNowStck));

                                        if llRc < 1 then
                                        begin
                                             llRc := rollback_work (ADOQuery9);
                                             llRc := 0;
                                             Exit;
                                        end;
                                        Inc (liInLoop);
                                   end;
                              end;

                         1:
                              begin
                                   (*사용부서전일재고량조회*)
                                   lfNowStck := sel_GEUSDLDT (DEPT_CD, lvOut_Mgt[liOutLoop], lvOut_Asset[liOutLoop], lvOut_Cd[liOutLoop], lvOut_Sub[liOutLoop], lvOut_Dte[liOutLoop]);

                                   if lfNowStck = -1 then
                                   begin
                                        Inc (liOutLoop);
                                   end
                                   else
                                   begin
                                        lfNowStck := lfNowStck - (StrToFloatDef (lvOut_Bqty[liOutLoop], 0) + StrToFloatDef (lvOut_Cqty[liOutLoop], 0) +
                                             StrToFloatDef (lvOut_Dqty[liOutLoop], 0) + StrToFloatDef (lvOut_Tqty[liOutLoop], 0));

                                        (*사용부서 일통계 재계산*)
                                        llRc := setGEUSDLDT (DEPT_CD, lvOut_Mgt[liOutLoop], lvOut_Asset[liOutLoop], lvOut_Cd[liOutLoop], lvOut_Sub[liOutLoop], lvOut_Dte[liOutLoop],
                                             FloatToStr (lfNowStck), '0', lvOut_Bqty[liOutLoop], '0',
                                             lvOut_Cqty[liOutLoop], FloatToStr ((StrToFloatDef (lvOut_Dqty[liOutLoop], 0) + StrToFloatDef (lvOut_Tqty[liOutLoop], 0))), '0', '0');
                                        if llRc < 1 then
                                        begin
                                             llRc := rollback_work (ADOQuery9);
                                             llRc := 0;
                                             Exit;
                                        end;

                                        (*사용부서 재고 원장 재계산 *)
                                        llRc := setGEUSDSTT (DEPT_CD, lvOut_Mgt[liOutLoop], lvOut_Asset[liOutLoop], lvOut_Cd[liOutLoop], lvOut_Sub[liOutLoop], FloatToStr (lfNowStck));

                                        if llRc < 1 then
                                        begin
                                             llRc := rollback_work (ADOQuery9);
                                             llRc := 0;
                                             Exit;
                                        end;
                                        Inc (liOutLoop);
                                   end;
                              end;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := 1;
     Result := llRc;
end;

end.
