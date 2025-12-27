unit ge2_t_04_c;

interface

uses SysUtils,
    Windows,
    Messages,
    Classes,
    Controls,
    Forms,
    ADODB,
    Dialogs;

(*새로운 전표번호 생성*)
function set_TOUT_END_CD(DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ: string): Integer;
function ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
    TOUT_DTE, BACK_YN, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE, IP_SEQ: string): Integer;
function upd_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, SEQ,
    TOUT_DTE, MTR_CNT: string): Integer;
function del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

function ins_GEUSDODT(TOUT_CLS,
    DEPT_CD,
    YR,
    SEQ,
    LINE_NO,
    ASSET_CLS,
    MTR_CD,
    MTR_SUBCD,
    QTY,
    DMD_QTY,
    REAL_STCK: string): Integer;

function upd_GEUSDODT(TOUT_CLS,
    DEPT_CD,
    YR,
    SEQ,
    ASSET_CLS,
    MTR_CD,
    MTR_SUBCD,
    QTY,
    DMD_QTY,
    REAL_STCK: string): Integer;

function del_GEUSDODT(TOUT_CLS,
    DEPT_CD,
    YR,
    SEQ,
    ASSET_CLS,
    MTR_CD,
    MTR_SUBCD: string): Integer;

function crt_GEUSDICT(ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD: string): Integer;
function crt_GEEMMICT(ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD: string): Integer;
function crt_GEMDPOCT(ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, SUB_DOC_NO: string): Integer;

function ge2_t_04_019(DMD_CLS: string;
    DMD_DEPT: string;
    DMD_YR: string;
    DMD_SEQ: string;
    TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    SEQ: string;
    EM_CLS_CD: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    SUB_DOC_NO: string;
    BACK_YN: string;

    MTR_CNT: string;
    COUNT: string;
    ID: string;
    USER_DATE: string;
    MST_SAVE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    LINE_NO: Variant;
    MGT_DEPT: Variant;
    QTY: Variant;
    oldQTY: Variant;
    REAL_QTY: Variant;
    DMD_QTY: Variant;
    STATE_FLG: Variant): LongInt;

implementation
uses DBT0,
    GECommon,
    GEFunc,
    ge2_t_03_c,
    GEgValue;




(*사용부서 불출공통테이블을 insert*)

function ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
    TOUT_DTE, BACK_YN, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE, IP_SEQ: string): Integer;

var
    ADOQuery9: TADOQuery;
    lsStep: string;
    aSeq : String;
begin
    Result := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            lsStep := '사용부서 불출공통 [GEUSDOCT] 생성 ';
            SQL.Text := ' insert into GEUSDOCT(TOUT_CLS,                       '
                + '                      DEPT_CD,                        '
                + '                      YR,                             '
                + '                      SEQ,                            '
                + '                      RECE_DEPT_CD,                   '
                + '                      SUB_DOC_NO,                     '
                + '                      TOUT_DTE,                       '
                + '                      BACK_YN,                        '
                + '                      MTR_CNT,                        '
                + '                      TOUT_CLS_CD,                    '
                + '                      ID,                             '
                + '                      USER_DATE,                      '
                + '                      IP_SEQ    )                     '
                + '             values( rtrim(''' + TOUT_CLS + ''') '
                + '                   , rtrim(''' + DEPT_CD + ''') '
                + '                   , rtrim(''' + YR + ''') '
                + '                   ,         ' + SEQ
                + '                   , rtrim(''' + RECE_DEPT_CD + ''') '
                + '                   , rtrim(''' + SUB_DOC_NO + ''') '
                + '                   , rtrim(''' + TOUT_DTE + ''') '
                + '                   , rtrim(''' + BACK_YN + ''') ' //2005-01-13 BACK_YN재정의 (N,null-일반불출, Y-반납, A-일반약품조정, B-통계약품조정,D-일반물품조정
                + '                   ,         ' + MTR_CNT
                + '                   , rtrim(''' + TOUT_CLS_CD + ''') '
                + '                   , rtrim(''' + ID + ''') '
                + '                   , rtrim(''' + USER_DATE + ''') '
                + '                   ,         ' + IP_SEQ + '  ) ';
            ExecSQL;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
        end;

    end;
    Result := 1;
end;

(*사용부서 불출공통테이블을 Update*)

function upd_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, SEQ,
    TOUT_DTE, MTR_CNT: string): Integer;

var
    ADOQuery9: TADOQuery;
    lsStep: string;
begin
    Result := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin

            SQL.Clear;
            lsStep := '사용부서 불출공통 [GEUSDOCT] 수정 ';
            SQL.Text := ' update GEUSDOCT                                     '
                + '   set TOUT_DTE    = rtrim(''' + TOUT_DTE + ''') '
                + '      ,MTR_CNT     =         ' + MTR_CNT
                + ' where TOUT_CLS    = rtrim(''' + TOUT_CLS + ''') '
                + '   and DEPT_CD     = rtrim(''' + DEPT_CD + ''') '
                + '   and YR          = rtrim(''' + YR + ''') '
                + '   and SEQ         =         ' + SEQ;
            EXECSQL;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
        end;

    end;
    Result := 1;
end;

(*사용부서 불출공통테이블을 delete*)

function del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

var
    ADOQuery9: TADOQuery;
    lsStep: string;
begin
    Result := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin

            SQL.Clear;
            lsStep := '사용부서 불출공통 [GEUSDOCT] 삭제 ';
            SQL.Text := ' delete from  GEUSDOCT                               '
                + ' where TOUT_CLS    = rtrim(''' + TOUT_CLS + ''') '
                + '   and DEPT_CD     = rtrim(''' + DEPT_CD + ''') '
                + '   and YR          = rtrim(''' + YR + ''') '
                + '   and SEQ         =         ' + SEQ;
            EXECSQL;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
        end;

    end;
    Result := 1;
end;

(*사용부서 불출명세테이블을 insert*)

function ins_GEUSDODT(TOUT_CLS,
    DEPT_CD,
    YR,
    SEQ,
    LINE_NO,
    ASSET_CLS,
    MTR_CD,
    MTR_SUBCD,
    QTY,
    DMD_QTY,
    REAL_STCK: string): Integer;

var
    ADOQuery9: TADOQuery;
    lsStep: string;
begin
    Result := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin

            SQL.Clear;
            lsStep := '사용부서 불출명세 [GEUSDODT] 생성 ';
            SQL.Text := ' insert into GEUSDODT(TOUT_CLS,                     '
                + '                      DEPT_CD,                      '
                + '                      YR,                           '
                + '                      SEQ,                          '
                + '                      LINE_NO,                      '
                + '                      ASSET_CLS,                    '
                + '                      MTR_CD,                       '
                + '                      MTR_SUBCD,                    '
                + '                      QTY,                          '
                + '                      REAL_STCK,                    '
                + '                      DMD_QTY)                      '
                + '             values(  rtrim(''' + TOUT_CLS + ''') '
                + '                    , rtrim(''' + DEPT_CD + ''') '
                + '                    , rtrim(''' + YR + ''') '
                + '                    ,         ' + SEQ
                + '                    ,         ' + LINE_NO
                + '                    , rtrim(''' + ASSET_CLS + ''') '
                + '                    , rtrim(''' + MTR_CD + ''') '
                + '                    , rtrim(''' + MTR_SUBCD + ''') '
                + '                    ,         ' + QTY
                + '                    ,         ' + REAL_STCK
                + '                    ,         ' + DMD_QTY + '  ) ';

            EXECSQL;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
        end;

    end;
    Result := 1;
end;

(*사용부서 불출명세테이블을 Update*)

function upd_GEUSDODT(TOUT_CLS,
    DEPT_CD,
    YR,
    SEQ,
    ASSET_CLS,
    MTR_CD,
    MTR_SUBCD,
    QTY,
    DMD_QTY,
    REAL_STCK: string): Integer;
var
    ADOQuery9: TADOQuery;
    lsStep: string;
begin
    Result := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            QTY := IntToStr(StrToIntDef(QTY, 0));
            DMD_QTY := IntToStr(StrToIntDef(DMD_QTY, 0));
            REAL_STCK := IntToStr(StrToIntDef(REAL_STCK, 0));

            SQL.Clear;
            lsStep := '사용부서 불출명세 [GEUSDODT] 수정 ';
            SQL.Text := ' update GEUSDODT                    '
                + '   set QTY       = ' + QTY
                + '      ,DMD_QTY   = ' + DMD_QTY
                + '      ,REAL_STCK = ' + REAL_STCK
                + ' where TOUT_CLS  = ''' + TOUT_CLS + ''''
                + '   and DEPT_CD   = ''' + DEPT_CD + ''''
                + '   and YR        = ''' + YR + ''''
                + '   and SEQ       = ' + SEQ
                + '   and ASSET_CLS = ''' + ASSET_CLS + ''''
                + '   and MTR_CD    = ''' + MTR_CD + ''''
                + '   and MTR_SUBCD = ''' + MTR_SUBCD + '''';
            EXECSQL;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
        end;

    end;
    Result := 1;
end;

(*사용부서 불출명세테이블을 delete*)

function del_GEUSDODT(TOUT_CLS,
    DEPT_CD,
    YR,
    SEQ,
    ASSET_CLS,
    MTR_CD,
    MTR_SUBCD: string): Integer;
var
    ADOQuery9: TADOQuery;
    lsStep: string;
begin
    Result := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            SQL.Clear;
            lsStep := '사용부서 불출명세 [GEUSDODT] 수정 ';
            SQL.Text := ' delete from GEUSDODT                    '
                + ' where TOUT_CLS  = ''' + TOUT_CLS + ''''
                + '   and DEPT_CD   = ''' + DEPT_CD + ''''
                + '   and YR        = ''' + YR + ''''
                + '   and SEQ       = ' + SEQ
                + '   and ASSET_CLS = ''' + ASSET_CLS + ''''
                + '   and MTR_CD    = ''' + MTR_CD + ''''
                + '   and MTR_SUBCD = ''' + MTR_SUBCD + '''';
            EXECSQL;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            Exit;
        end;

    end;
    Result := 1;
end;

(****************************************************************************
 청구명세의 물품별로 불출명세와 비교하여
            물품청구량  > 불출총량 이면 불출미완료임.
  ***************************************************************************)

function set_TOUT_END_CD(DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ: string): Integer;
var
    ADOQuery9: TADOQuery;
    lsStep: string;
    lsSUB_DOC_NO: string;

begin
    Result := 0;
    lsStep := '';
    lsSUB_DOC_NO := DMD_CLS + ConCatDept(DMD_DEPT) + DMD_YR + DMD_SEQ;
    try

        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        ADOquery9.LockType := ltBatchOptimistic;
        with ADOQuery9 do
        begin
            SQL.Clear;
            lsStep := '청구명세테이블[GEREQDET] 불출누계수량 수정';
            SQL.Text := ' update GEREQDET                                                                        '
                + '    set TOUT_ACCU_QTY = (select isnull(sum(QTY),0)                                      '
                + '                           from GEUSDODT A                                              '
                + '                          where exists ( select ''Y''                                   '
                + '                                           from GEUSDOCT B                              '
                + '                                          where B.SUB_DOC_NO = ''' + lsSUB_DOC_NO + ''' '
                + '                                            and B.TOUT_CLS   = A.TOUT_CLS               '
                + '                                            and B.DEPT_CD    = A.DEPT_CD                '
                + '                                            and B.YR         = A.YR                     '
                + '                                            and B.SEQ        = A.SEQ )                  '
                + '                           And A.ASSET_CLS = GEREQDET.ASSET_CLS                         '
                + '                           And A.MTR_CD    = GEREQDET.MTR_CD                            '
                + '                           And A.MTR_SUBCD = GEREQDET.MTR_SUBCD )                       '
                + '    where DMD_CLS    = ''' + DMD_CLS + '''                                             '
                + '      and DEPT_CD    = ''' + DMD_DEPT + '''                                             '
                + '      and YR         = ''' + DMD_YR + '''                                             '
                + '      and SEQ        =   ' + DMD_SEQ;
            ExecSQL;

            SQL.Clear;
            lsStep := '청구명세테이블[GEREQDET] 불출완료여부 수정';
            SQL.Text := ' update GEREQDET                                                                        '
                + '    set TOUT_END_CD = (case  isnull(TOUT_ACCU_QTY,0) when DMD_QTY then ''Y''            '
                + '                                                     when 0       then null             '
                + '                                                     else ''N'' end)                    '
                + '    where DMD_CLS    = ''' + DMD_CLS + '''                                             '
                + '      and DEPT_CD    = ''' + DMD_DEPT + '''                                             '
                + '      and YR         = ''' + DMD_YR + '''                                             '
                + '      and SEQ        =   ' + DMD_SEQ;
            ExecSQL;

            SQL.Clear;
            lsStep := '청구공통테이블[GEREQCMT] 불출누계수량 수정';
            SQL.Text := ' update GEREQCMT                                                                        '
                + '    set TOUT_SUM_QTY =(select sum(isnull(TOUT_ACCU_QTY,0))                              '
                + '                         from GEREQDET B                                                '
                + '                        where B.DMD_CLS   = GEREQCMT.DMD_CLS                            '
                + '                          and B.DEPT_CD   = GEREQCMT.DEPT_CD                            '
                + '                          and B.YR        = GEREQCMT.YR                                 '
                + '                          and B.SEQ       = GEREQCMT.SEQ )                              '
                + '    where DMD_CLS    = ''' + DMD_CLS + '''                                             '
                + '      and DEPT_CD    = ''' + DMD_DEPT + '''                                             '
                + '      and YR         = ''' + DMD_YR + '''                                             '
                + '      and SEQ        =   ' + DMD_SEQ;
            ExecSQL;

            SQL.Clear;
            lsStep := '청구공통테이블[GEREQCMT] 불출완료여부 수정';
            SQL.Text := ' update GEREQCMT                                                                        '
                + '    set TOUT_END_CD = (case when isnull(TOUT_SUM_QTY,0) = TOT_DEMND_QTY then ''Y''     '
                + '                            when isnull(TOUT_SUM_QTY,0) > TOT_DEMND_QTY then ''Y''     '
                + '                            when isnull(TOUT_SUM_QTY,0) = 0              then null      '
                + '                            else ''N'' end)                                             '
                + '    where DMD_CLS    = ''' + DMD_CLS + '''                                             '
                + '      and DEPT_CD    = ''' + DMD_DEPT + '''                                             '
                + '      and YR         = ''' + DMD_YR + '''                                             '
                + '      and SEQ        =   ' + DMD_SEQ;
            ExecSQL;

        end;
    except
        on E: Exception do
        begin
            result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
        end;
    end;
    Result := 1;
end;

(****************************************************************************
  불출시 사용부서 입고자동 생성 작업
  ***************************************************************************)

function crt_GEUSDICT(ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD: string): Integer;
var
    lsStep: string;
    lsPUTIN_CLS, lsPUTIN_DEPT, lsPUTIN_YR, lsPUTIN_SEQ: string;
    lsSUB_DOC_NO: string;
begin
    Result := 0;
    lsStep := '';

    lsPUTIN_CLS := 'A';
    if TOUT_CLS = 'C' then
        lsPUTIN_CLS := 'C';
    lsPUTIN_DEPT := RECE_DEPT_CD;
    lsPUTIN_YR := YR;
    lsPUTIN_SEQ := '0';

    lsSUB_DOC_NO := TOUT_CLS + concatDept(DEPT_CD) + YR + SEQ;
    try
        with ADOQuery9 do
        begin
            Close;
            SQL.Clear;
               (*현 불출번호로 사용부서 입고정보 있는지 조회*)
            lsStep := '불출번호로 사용부서 입고정보 있는지 조회';
            SQL.Text := SQL.Text
                + 'select PUTIN_CLS                             '
                + '      ,DEPT_CD                               '
                + '      ,YR                                    '
                + '      ,SEQ                                   '
                + '  from GEUSDICT                              '
                + ' where PUTIN_DTE  = ''' + TOUT_DTE + ''''
                + '   and DEPT_CD    = ''' + lsPUTIN_DEPT + ''''
                + '   and SUB_DOC_NO = ''' + lsSUB_DOC_NO + '''';
            Open;
            if RecordCount > 0 then
            begin
                lsPUTIN_CLS := FieldByName('PUTIN_CLS').AsString;
                lsPUTIN_DEPT := FieldByName('DEPT_CD').AsString;
                lsPUTIN_YR := FieldByName('YR').AsString;
                lsPUTIN_SEQ := IntTostr(FieldByName('SEQ').AsInteger);

                Close;
                SQL.Clear;
                lsStep := '불출번호로 사용부서 입고 명세 삭제';
                SQL.Text := SQL.Text
                    + ' delete                                       '
                    + '   from GEUSDIDT                              '
                    + '  where PUTIN_CLS = ''' + lsPUTIN_CLS + ''''
                    + '    and DEPT_CD   = ''' + lsPUTIN_DEPT + ''''
                    + '    and YR        = ''' + lsPUTIN_YR + ''''
                    + '    and SEQ       = ' + lsPUTIN_SEQ;

                ExecSQL;

                Close;
                SQL.Clear;
                lsStep := '불출번호로 사용부서 입고 공통 삭제';
                SQL.Text := SQL.Text
                    + ' delete                                       '
                    + '   from GEUSDICT                              '
                    + '  where PUTIN_CLS = ''' + lsPUTIN_CLS + ''''
                    + '    and DEPT_CD   = ''' + lsPUTIN_DEPT + ''''
                    + '    and YR        = ''' + lsPUTIN_YR + ''''
                    + '    and SEQ       = ' + lsPUTIN_SEQ;

                ExecSQL;
            end;

               //수신부서 <> 불출부서일경우
            if lsPUTIN_DEPT <> DEPT_CD then
            begin

                Close;
                SQL.Clear;
                    (*불출물품중 사용부서 재고물품이 있는지 조회*)
                lsStep := '불출물품중 사용부서 재고물품이 있는지 조회';
                SQL.Text := SQL.Text
                    + ' select 1                                                       '
                    + '   from GEUSDODT A                                              '
                    + '  where A.TOUT_CLS = ''' + TOUT_CLS + ''''
                    + '    and A.DEPT_CD  = ''' + DEPT_CD + ''''
                    + '    and A.YR       = ''' + YR + ''''
                    + '    and A.SEQ      = ' + SEQ
                    + '    and exists   (select 1                                      '
                    + '                    from GEUSDSTT B                             '
                    + '                   where B.USE_DEPT_CD = ''' + lsPUTIN_DEPT + ''''
                    + '                     and B.ASSET_CLS   = A.ASSET_CLS            '
                    + '                     and B.MTR_CD      = A.MTR_CD               '
                    + '                     and B.MTR_SUBCD   = A.MTR_SUBCD           )';
                Open;
                if RecordCount > 0 then
                begin
                    if StrToIntDef(lsPUTIN_SEQ, 0) = 0 then
                    begin
                        lsPUTIN_SEQ := get_nextSEQ(lsPUTIN_CLS, lsPUTIN_DEPT, lsPUTIN_YR);
                    end;

                    Close;
                    SQL.clear;
                    lsStep := '불출번호로 사용부서 입고 공통 생성';
                    SQL.Text := SQL.Text
                        + ' Insert into GEUSDICT(PUTIN_CLS                        '
                        + '                     ,DEPT_CD                          '
                        + '                     ,YR                               '
                        + '                     ,SEQ                              '
                        + '                     ,SEND_DEPT_CD                     '
                        + '                     ,SUB_DOC_NO                       '
                        + '                     ,PUTIN_DTE                        '
                        + '                     ,MTR_CNT                          '
                        + '                     ,ID                               '
                        + '                     ,USER_DATE)                       '
                        + '           select   rtrim(''' + lsPUTIN_CLS + ''')   '
                        + '                  , rtrim(''' + lsPUTIN_DEPT + ''')   '
                        + '                  , rtrim(''' + lsPUTIN_YR + ''')   '
                        + '                  ,         ' + lsPUTIN_SEQ
                        + '                  , rtrim(''' + DEPT_CD + ''')   '
                        + '                  , rtrim(''' + lsSUB_DOC_NO + ''')   '
                        + '                  , TOUT_DTE                           '
                        + '                  , MTR_CNT                            '
                        + '                  , ID                                 '
                        + '                  , USER_DATE                          '
                        + '              from GEUSDOCT                            '
                        + '             where TOUT_CLS = ''' + TOUT_CLS + '''    '
                        + '               and DEPT_CD  = ''' + DEPT_CD + '''    '
                        + '               and YR       = ''' + YR + '''    '
                        + '               and SEQ      = ' + SEQ;

                    ExecSQL;

                    Close;
                    SQL.clear;
                    lsStep := '불출번호로 사용부서 입고 명세 생성';
                    SQL.Text := SQL.Text
                        + ' Insert Into GEUSDIDT(PUTIN_CLS                                          '
                        + '                     ,DEPT_CD                                            '
                        + '                     ,YR                                                 '
                        + '                     ,SEQ                                                '
                        + '                     ,LINE_NO                                            '
                        + '                     ,ASSET_CLS                                          '
                        + '                     ,MTR_CD                                             '
                        + '                     ,MTR_SUBCD                                          '
                        + '                     ,QTY                                                '
                        + '                     ,DMD_QTY)                                           '
                        + '           select   rtrim(''' + lsPUTIN_CLS + ''')                     '
                        + '                  , rtrim(''' + lsPUTIN_DEPT + ''')                     '
                        + '                  , rtrim(''' + lsPUTIN_YR + ''')                     '
                        + '                  ,         ' + lsPUTIN_SEQ
                        + '                  , A.LINE_NO                                            '
                        + '                  , A.ASSET_CLS                                          '
                        + '                  , A.MTR_CD                                             '
                        + '                  , A.MTR_SUBCD                                          '
                        + '                  , A.QTY                                                '
                        + '                  , A.DMD_QTY                                            '
                        + '             from GEUSDODT  A                                            '
                        + '           where A.TOUT_CLS = ''' + TOUT_CLS + ''''
                        + '             and A.DEPT_CD  = ''' + DEPT_CD + ''''
                        + '             and A.YR       = ''' + YR + ''''
                        + '             and A.SEQ      = ' + SEQ
                        + '             and exists   (select 1                                      '
                        + '                             from GEUSDSTT B                             '
                        + '                            where B.USE_DEPT_CD = ''' + lsPUTIN_DEPT + ''''
                        + '                              and B.ASSET_CLS   = A.ASSET_CLS            '
                        + '                              and B.MTR_CD      = A.MTR_CD               '
                        + '                              and B.MTR_SUBCD   = A.MTR_SUBCD           )';
                    ExecSQL;
                end;
            end;
        end;
    except
        on E: Exception do
        begin
            result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
        end;
    end;
    Result := 1;
end;

(****************************************************************************
  불출시 비상약품 입고자동 생성 작업
  ***************************************************************************)

function crt_GEEMMICT(ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD: string): Integer;
var
    lsStep: string;
    lsPUTIN_CLS, lsPUTIN_DEPT, lsPUTIN_YR, lsPUTIN_SEQ: string;
    lsSUB_DOC_NO: string;
begin
    Result := 0;
    lsStep := '';

    lsPUTIN_CLS := 'A';
    if TOUT_CLS = 'C' then
        lsPUTIN_CLS := 'C';
    lsPUTIN_DEPT := DEPT_CD;
    lsPUTIN_YR := YR;
    lsPUTIN_SEQ := '0';

    lsSUB_DOC_NO := TOUT_CLS + concatDept(DEPT_CD) + YR + SEQ;
    try
        with ADOQuery9 do
        begin
            Close;
            SQL.Clear;
               (*현 불출번호로 비상약품 입고정보 있는지 조회*)
            lsStep := '불출번호로 비상약품 입고정보 있는지 조회';
            SQL.Text := SQL.Text
                + 'select PUTIN_CLS                             '
                + '      ,DEPT_CD                               '
                + '      ,YR                                    '
                + '      ,SEQ                                   '
                + '  from GEEMMICT                              '
                + ' where PUTIN_DTE  = ''' + TOUT_DTE + ''''
                + '   and DEPT_CD    = ''' + lsPUTIN_DEPT + ''''
                + '   and SUB_DOC_NO = ''' + lsSUB_DOC_NO + '''';
            Open;
            if RecordCount > 0 then
            begin
                lsPUTIN_CLS := FieldByName('PUTIN_CLS').AsString;
                lsPUTIN_DEPT := FieldByName('DEPT_CD').AsString;
                lsPUTIN_YR := FieldByName('YR').AsString;
                lsPUTIN_SEQ := IntTostr(FieldByName('SEQ').AsInteger);

                Close;
                SQL.Clear;
                lsStep := '불출번호로 비상약품 입고 명세 삭제';
                SQL.Text := SQL.Text
                    + ' delete                                       '
                    + '   from GEEMMIDT                              '
                    + '  where PUTIN_CLS = ''' + lsPUTIN_CLS + ''''
                    + '    and DEPT_CD   = ''' + lsPUTIN_DEPT + ''''
                    + '    and YR        = ''' + lsPUTIN_YR + ''''
                    + '    and SEQ       = ' + lsPUTIN_SEQ;

                ExecSQL;

                Close;
                SQL.Clear;
                lsStep := '불출번호로 비상약품 입고 공통 삭제';
                SQL.Text := SQL.Text
                    + ' delete                                       '
                    + '   from GEEMMICT                              '
                    + '  where PUTIN_CLS = ''' + lsPUTIN_CLS + ''''
                    + '    and DEPT_CD   = ''' + lsPUTIN_DEPT + ''''
                    + '    and YR        = ''' + lsPUTIN_YR + ''''
                    + '    and SEQ       = ' + lsPUTIN_SEQ;

                ExecSQL;
            end;

            if StrToIntDef(lsPUTIN_SEQ, 0) = 0 then
            begin
                lsPUTIN_SEQ := get_nextSEQ(lsPUTIN_CLS, lsPUTIN_DEPT, YR);
            end;

            Close;
            SQL.clear;
            lsStep := '불출번호로 비상약품 입고 공통 생성';
            SQL.Text := SQL.Text
                + ' Insert into GEEMMICT(PUTIN_CLS                        '
                + '                     ,DEPT_CD                          '
                + '                     ,YR                               '
                + '                     ,SEQ                              '
                + '                     ,REQ_DEPT_CD                      '
                + '                     ,SUB_DOC_NO                       '
                + '                     ,PUTIN_DTE                        '
                + '                     ,MTR_CNT                          '
                + '                     ,ID                               '
                + '                     ,USER_DATE)                       '
                + '           select   rtrim(''' + lsPUTIN_CLS + ''')   '
                + '                  , rtrim(''' + lsPUTIN_DEPT + ''')   '
                + '                  , rtrim(''' + lsPUTIN_YR + ''')   '
                + '                  ,         ' + lsPUTIN_SEQ
                + '                  , rtrim(''' + RECE_DEPT_CD + ''')   '
                + '                  , rtrim(''' + lsSUB_DOC_NO + ''')   '
                + '                  , TOUT_DTE                           '
                + '                  , MTR_CNT                            '
                + '                  , ID                                 '
                + '                  , USER_DATE                          '
                + '              from GEUSDOCT                            '
                + '             where TOUT_CLS = ''' + TOUT_CLS + '''    '
                + '               and DEPT_CD  = ''' + DEPT_CD + '''    '
                + '               and YR       = ''' + YR + '''    '
                + '               and SEQ      = ' + SEQ;

            ExecSQL;

            Close;
            SQL.clear;
            lsStep := '불출번호로 비상약품 입고 명세 생성';
            SQL.Text := SQL.Text
                + ' Insert Into GEEMMIDT(PUTIN_CLS                                          '
                + '                     ,DEPT_CD                                            '
                + '                     ,YR                                                 '
                + '                     ,SEQ                                                '
                + '                     ,LINE_NO                                            '
                + '                     ,ASSET_CLS                                          '
                + '                     ,MTR_CD                                             '
                + '                     ,MTR_SUBCD                                          '
                + '                     ,QTY                                                '
                + '                     ,DMD_QTY)                                           '
                + '           select   rtrim(''' + lsPUTIN_CLS + ''')                     '
                + '                  , rtrim(''' + lsPUTIN_DEPT + ''')                     '
                + '                  , rtrim(''' + lsPUTIN_YR + ''')                     '
                + '                  ,         ' + lsPUTIN_SEQ
                + '                  , A.LINE_NO                                            '
                + '                  , A.ASSET_CLS                                          '
                + '                  , A.MTR_CD                                             '
                + '                  , A.MTR_SUBCD                                          '
                + '                  , A.QTY                                                '
                + '                  , A.DMD_QTY                                            '
                + '             from GEUSDODT  A                                            '
                + '           where A.TOUT_CLS = ''' + TOUT_CLS + ''''
                + '             and A.DEPT_CD  = ''' + DEPT_CD + ''''
                + '             and A.YR       = ''' + YR + ''''
                + '             and A.SEQ      = ' + SEQ;
            ExecSQL;

        end;
    except
        on E: Exception do
        begin
            result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
        end;
    end;
    Result := 1;
end;

(****************************************************************************
  불출시 관리부서 반납승인 불출자동 생성 작업
  ***************************************************************************)

function crt_GEMDPOCT(ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, SUB_DOC_NO: string): Integer;
var
    lsStep: string;
    lsTOUT_CLS, lsTOUT_DEPT, lsTOUT_YR, lsTOUT_SEQ: string;
    llRc: Integer;
begin
    Result := 0;
    lsStep := '';

    lsTOUT_CLS := 'B';
    if TOUT_CLS = 'C' then
        lsTOUT_CLS := 'C';
    lsTOUT_DEPT := gsPHM; //관리부서 설정
    lsTOUT_YR := YR;
    lsTOUT_SEQ := '0';

    try
        with ADOQuery9 do
        begin
            Close;
            SQL.Clear;
               (*현 청구번호로 관리부서 반납승인 불출정보 있는지 조회*)
            lsStep := '청구번호로 관리부서 반납승인 불출정보 있는지 조회';
            SQL.Text := SQL.Text
                + 'select TOUT_CLS                              '
                + '      ,DEPT_CD                               '
                + '      ,YR                                    '
                + '      ,SEQ                                   '
                + '  from GEMDPOCT                              '
                + ' where TOUT_DTE   = ''' + TOUT_DTE + ''''
                + '   and DEPT_CD    = ''' + lsTOUT_DEPT + ''''
                + '   and SUB_DOC_NO = ''' + SUB_DOC_NO + '''';
            Open;
            if RecordCount > 0 then
            begin
                lsTOUT_CLS := FieldByName('TOUT_CLS').AsString;
                lsTOUT_DEPT := FieldByName('DEPT_CD').AsString;
                lsTOUT_YR := FieldByName('YR').AsString;
                lsTOUT_SEQ := IntTostr(FieldByName('SEQ').AsInteger);

                Close;
                SQL.Clear;
                lsStep := '청구번호로 관리부서 반납승인 불출 명세 삭제';
                SQL.Text := SQL.Text
                    + ' delete                                       '
                    + '   from GEMDPODT                              '
                    + '  where TOUT_CLS  = ''' + lsTOUT_CLS + ''''
                    + '    and DEPT_CD   = ''' + lsTOUT_DEPT + ''''
                    + '    and YR        = ''' + lsTOUT_YR + ''''
                    + '    and SEQ       = ' + lsTOUT_SEQ;

                ExecSQL;

                Close;
                SQL.Clear;
                lsStep := '청구번호로 관리부서 반납승인 불출 공통 삭제';
                SQL.Text := SQL.Text
                    + ' delete                                       '
                    + '   from GEMDPOCT                              '
                    + '  where TOUT_CLS  = ''' + lsTOUT_CLS + ''''
                    + '    and DEPT_CD   = ''' + lsTOUT_DEPT + ''''
                    + '    and YR        = ''' + lsTOUT_YR + ''''
                    + '    and SEQ       = ' + lsTOUT_SEQ;

                ExecSQL;
            end;

            if StrToIntDef(lsTOUT_SEQ, 0) = 0 then
            begin
                lsTOUT_SEQ := get_nextSEQ(lsTOUT_CLS, lsTOUT_DEPT, lsTOUT_YR);
            end;

            Close;
            SQL.Clear;
            lsStep := '반납승인내역 관리부서 자동생성 물품조회';
               //관리부서 반납승인내역 자동생성시는 수량은 환산량으로 나누어서 몫이 있는경우만 소숫점 버림
            SQL.Text := SQL.Text
                + '           select 1                                                      '
                + '             from GEUSDODT  A , GEUSDSTT B                               '
                + '           where A.TOUT_CLS    = ''' + TOUT_CLS + ''''
                + '             and A.DEPT_CD     = ''' + DEPT_CD + ''''
                + '             and A.YR          = ''' + YR + ''''
                + '             and A.SEQ         = ' + SEQ
                + '             and B.USE_DEPT_CD = A.DEPT_CD                               '
                + '             and B.ASSET_CLS   = A.ASSET_CLS                             '
                + '             and B.MTR_CD      = A.MTR_CD                                '
                + '             and B.MTR_SUBCD   = A.MTR_SUBCD                             '
                + '             and convert(int,A.QTY / (Case When IsNull(B.CONV_QTY,0) = 0 Then 1 Else B.CONV_QTY End)) > 0 ';

            Open;
            if RecordCount > 0 then
            begin

                Close;
                SQL.clear;
                lsStep := '청구번호로 관리부서 반납승인 불출 공통 생성';
                SQL.Text := SQL.Text
                    + ' Insert into GEMDPOCT(TOUT_CLS                         '
                    + '                     ,DEPT_CD                          '
                    + '                     ,YR                               '
                    + '                     ,SEQ                              '
                    + '                     ,RECE_DEPT_CD                     '
                    + '                     ,SUB_DOC_NO                       '
                    + '                     ,TOUT_DTE                         '
                    + '                     ,MTR_CNT                          '
                    + '                     ,ID                               '
                    + '                     ,USER_DATE)                       '
                    + '           select   rtrim(''' + lsTOUT_CLS + ''')   '
                    + '                  , rtrim(''' + lsTOUT_DEPT + ''')   '
                    + '                  , rtrim(''' + lsTOUT_YR + ''')   '
                    + '                  ,         ' + lsTOUT_SEQ
                    + '                  , rtrim(''' + DEPT_CD + ''')   '
                    + '                  , rtrim(''' + SUB_DOC_NO + ''')   '
                    + '                  , TOUT_DTE                           '
                    + '                  , MTR_CNT                            '
                    + '                  , ID                                 '
                    + '                  , USER_DATE                          '
                    + '              from GEUSDOCT                            '
                    + '             where TOUT_CLS = ''' + TOUT_CLS + '''    '
                    + '               and DEPT_CD  = ''' + DEPT_CD + '''    '
                    + '               and YR       = ''' + YR + '''    '
                    + '               and SEQ      = ' + SEQ;

                ExecSQL;

                Close;
                SQL.clear;
                lsStep := '청구번호로 관리부서 반납승인 불출 명세 생성';
                SQL.Text := SQL.Text
                    + ' Insert Into GEMDPODT(TOUT_CLS                                           '
                    + '                     ,DEPT_CD                                            '
                    + '                     ,YR                                                 '
                    + '                     ,SEQ                                                '
                    + '                     ,LINE_NO                                            '
                    + '                     ,ASSET_CLS                                          '
                    + '                     ,MTR_CD                                             '
                    + '                     ,MTR_SUBCD                                          '
                    + '                     ,QTY                                                '
                    + '                     ,DMD_QTY)                                           '
                    + '           select   rtrim(''' + lsTOUT_CLS + ''')                     '
                    + '                  , rtrim(''' + lsTOUT_DEPT + ''')                     '
                    + '                  , rtrim(''' + lsTOUT_YR + ''')                     '
                    + '                  ,         ' + lsTOUT_SEQ
                    + '                  , A.LINE_NO                                            '
                    + '                  , A.ASSET_CLS                                          '
                    + '                  , A.MTR_CD                                             '
                    + '                  , A.MTR_SUBCD                                          '
                    + '                  , convert(int,A.QTY / (Case When IsNull(B.CONV_QTY,0) = 0 Then 1 Else B.CONV_QTY End)) '
                    + '                  , A.DMD_QTY                                            '
                    + '             from GEUSDODT  A , GEUSDSTT B                               '
                    + '           where A.TOUT_CLS    = ''' + TOUT_CLS + ''''
                    + '             and A.DEPT_CD     = ''' + DEPT_CD + ''''
                    + '             and A.YR          = ''' + YR + ''''
                    + '             and A.SEQ         = ' + SEQ
                    + '             and B.USE_DEPT_CD = A.DEPT_CD                               '
                    + '             and B.ASSET_CLS   = A.ASSET_CLS                             '
                    + '             and B.MTR_CD      = A.MTR_CD                                '
                    + '             and B.MTR_SUBCD   = A.MTR_SUBCD                             '
                    + '             and convert(int,A.QTY / (Case When IsNull(B.CONV_QTY,0) = 0 Then 1 Else B.CONV_QTY End)) > 0 ';
                ExecSQL;

                Close;
                SQL.clear;
                lsStep := '청구번호로 관리부서 반납승인 불출 명세 생성 및 재고 조정';
                SQL.Text := SQL.Text
                    + '           select   rtrim(''' + lsTOUT_CLS + ''')  TOUT_CLS              '
                    + '                  , rtrim(''' + lsTOUT_DEPT + ''') TOUT_DEPT             '
                    + '                  , rtrim(''' + lsTOUT_YR + ''')   TOUT_YR               '
                    + '                  ,         ' + lsTOUT_SEQ + '  TOUT_SEQ              '
                    + '                  , A.LINE_NO                                            '
                    + '                  , A.ASSET_CLS                                          '
                    + '                  , A.MTR_CD                                             '
                    + '                  , A.MTR_SUBCD                                          '
                    + '                  , convert(int,A.QTY / (Case When IsNull(B.CONV_QTY,0) = 0 Then 1 Else B.CONV_QTY End)) '
                    + '                  , A.DMD_QTY                                            '
                    + '             from GEUSDODT  A , GEUSDSTT B                               '
                    + '           where A.TOUT_CLS    = ''' + TOUT_CLS + ''''
                    + '             and A.DEPT_CD     = ''' + DEPT_CD + ''''
                    + '             and A.YR          = ''' + YR + ''''
                    + '             and A.SEQ         = ' + SEQ
                    + '             and B.USE_DEPT_CD = A.DEPT_CD                               '
                    + '             and B.ASSET_CLS   = A.ASSET_CLS                             '
                    + '             and B.MTR_CD      = A.MTR_CD                                '
                    + '             and B.MTR_SUBCD   = A.MTR_SUBCD                             '
                    + '             and convert(int,A.QTY / (Case When IsNull(B.CONV_QTY,0) = 0 Then 1 Else B.CONV_QTY End)) > 0 ';
                Open;

                Close;
                SQL.Clear;
                lsStep := '청구번호로 관리부서 반납승인 불출 공통 수정';
                SQL.Text := SQL.Text
                    + '  update GEMDPOCT                                            '
                    + '     set MTR_CNT = (select count(1)                          '
                    + '                      from GEMDPODT B                        '
                    + '                     where B.TOUT_CLS = GEMDPOCT.TOUT_CLS    '
                    + '                       and B.DEPT_CD  = GEMDPOCT.DEPT_CD     '
                    + '                       and B.YR       = GEMDPOCT.YR          '
                    + '                       and B.SEQ      = GEMDPODT.SEQ         '
                    + '                    )                                        '
                    + '   where TOUT_CLS    = ''' + TOUT_CLS + ''''
                    + '     and DEPT_CD     = ''' + DEPT_CD + ''''
                    + '     and YR          = ''' + YR + ''''
                    + '     and SEQ         = ' + SEQ;

            end;

        end;
    except
        on E: Exception do
        begin
            result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
        end;
    end;
    Result := 1;
end;

function ge2_t_04_019(DMD_CLS: string;
    DMD_DEPT: string;
    DMD_YR: string;
    DMD_SEQ: string;
    TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    SEQ: string;
    EM_CLS_CD: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    SUB_DOC_NO: string;
    BACK_YN: string;

    MTR_CNT: string;
    COUNT: string;
    ID: string;
    USER_DATE: string;
    MST_SAVE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    LINE_NO: Variant;
    MGT_DEPT: Variant;
    QTY: Variant;
    oldQTY: Variant;
    REAL_QTY: Variant;
    DMD_QTY: Variant;
    STATE_FLG: Variant): LongInt;

var
    ADOQuery9: TADOQuery;
    llRc: Integer;
    lsStep: string;
    liInx: Integer;
    lsNextSeq, lsIP_SEQ, lsToutClsCd: string;
    liMtrCnt: Integer;
begin
    llRc := 0;
    lsStep := '';

    Result := llRc;
    lsIP_SEQ := '0';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        llRc := begin_work(ADOQuery9);

        if StrToIntDef(SEQ, 0) = 0 then
        begin
            lsStep := '사용부서 불출전표번호 생성 ';
            lsNextSeq := get_nextSEQ(TOUT_CLS, DEPT_CD, YR); (*새로운 전표번호 생성*)
            if lsNextSeq = '0' then
            begin
                llRc := rollback_work(ADOQuery9);
                llRc := 0;
                Exit;
            end;

        end
        else
            lsNextSeq := SEQ;

        lsToutClsCd := '';
        if TOUT_CLS_CD <> 'X' then
            lsToutClsCd := TOUT_CLS_CD;

        liMtrCnt := StrToIntDef(MTR_CNT, 0);
        with ADOQuery9 do
        begin

            if (liMtrCnt = 0) then
                MST_SAVE := 'D'; //LCN

            SQL.Clear;

            if MST_SAVE = 'I' then
            begin
                llRc := ins_GEUSDOCT(TOUT_CLS
                    , DEPT_CD
                    , YR
                    , lsNextSeq
                    , DMD_DEPT
                    , SUB_DOC_NO
                    , TOUT_DTE
                    , BACK_YN //2005-01-13 BACK_YN재정의 (N,null-일반불출, Y-반납, A-일반약품조정, B-통계약품조정,D-일반물품조정
                    , IntToStr(liMtrCnt)
                    , TOUT_CLS_CD
                    , ID
                    , USER_DATE
                    , lsIP_SEQ);
                if llRc < 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;

            end
            else if MST_SAVE = 'E' then
            begin
                llRc := upd_GEUSDOCT(TOUT_CLS
                    , DEPT_CD
                    , YR
                    , lsNextSeq
                    , TOUT_DTE
                    , IntToStr(liMtrCnt));
                if llRc < 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
            end;

            for liInx := 0 to StrToIntDef(COUNT, 0) - 1 do
            begin
                SQL.Clear;
                if QTY[liInx] = '' then QTY[liInx] := '0';
                if DMD_QTY[liInx] = '' then DMD_QTY[liInx] := '0';

                if STATE_FLG[liInx] = 'I' then
                begin
                    llRc := geu_ins_GEUSDODT(TOUT_CLS,
                        DEPT_CD,
                        YR,
                        lsNextSeq,
                        LINE_NO[liInx],
                        ASSET_CLS[liInx],
                        MTR_CD[liInx],
                        MTR_SUBCD[liInx],
                        QTY[liInx],
                        REAL_QTY[liInx],
                        DMD_QTY[liInx]);

                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                end
                else if STATE_FLG[liInx] = 'E' then
                begin
                    llRc := geu_upd_GEUSDODT(QTY[liInx], REAL_QTY[liInx], DMD_QTY[liInx], TOUT_CLS, DEPT_CD, YR, lsNextSeq,
                        ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);


                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                end
                else if STATE_FLG[liInx] = 'D' then
                begin
                    llRc := geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, lsNextSeq, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);

                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                    liMtrCnt := liMtrCnt - 1;
                end;

            end;

               //삭제는 명세 삭제후 해야함 2004-09-24
            if MST_SAVE = 'D' then
            begin

                llRc := del_GEUSDOCT(TOUT_CLS
                    , DEPT_CD
                    , YR
                    , lsNextSeq);
                if llRc < 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
            end;

            if Trim(DMD_CLS) <> '' then
            begin
                    //청구내역에 불출완료여부 설정 --2005-01-10
                llRc := set_TOUT_END_CD(DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ);
                if llRc <> 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
                Close;
                SQL.Clear;
                SQL.Text := 'select EM_CLS_CD                           '
                    + '  from GEREQCMT                            '
                    + ' where DMD_CLS    = ''' + DMD_CLS + '''   '
                    + '   and DEPT_CD    = ''' + DMD_DEPT + '''   '
                    + '   and YR         = ''' + DMD_YR + '''   '
                    + '   and SEQ        =   ' + DMD_SEQ;
                Open;
                if RecordCount > 0 then
                    EM_CLS_CD := FieldByName('EM_CLS_CD').AsString;
            end;

            if ((EM_CLS_CD = 'A') or (EM_CLS_CD = 'B') or (EM_CLS_CD = '')) then
            begin
                    (*일반청구, 응급청구, 기타 불출에 의한 처리일경우
                      청구부서의 사용부서 입고정보를 생성해야 한다.          *)
                llRc := crt_GEUSDICT(ADOQuery9, TOUT_CLS, DEPT_CD, YR, lsNextSeq, TOUT_DTE, DMD_DEPT);
                if llRc <> 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
            end
            else if ((EM_CLS_CD = 'C') or (EM_CLS_CD = 'D')) then
            begin
                    (*비상약품 청구/ 비상약품반납청구  의한 처리일경우
                      비상약품 입고정보를 생성해야 한다.          *)
                llRc := crt_GEEMMICT(ADOQuery9, TOUT_CLS, DEPT_CD, YR, lsNextSeq, TOUT_DTE, DMD_DEPT);
                if llRc <> 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
            end;

            if ((EM_CLS_CD = 'D') or (EM_CLS_CD = 'E')) then
            begin
                    //비품반납, 잉여반납 승인시는
                    (****************************************************************************
                      불출시 관리부서 반납승인 불출자동 생성 작업
                      ***************************************************************************)
                llRc := crt_GEMDPOCT(ADOQuery9, TOUT_CLS, DEPT_CD, YR, lsNextSeq, TOUT_DTE, SUB_DOC_NO);
                if llRc <> 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
            end;

        end;
    except
        on E: Exception do
        begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Exit;
        end;
    end;
    llRc := commit_work(ADOQuery9);
    llRc := StrToIntDef(lsNextSeq, 0);
    Result := llRc;
end;

end.

