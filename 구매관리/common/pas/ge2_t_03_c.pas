unit ge2_t_03_c;

interface

uses SysUtils,
    Classes,
    Windows,
    Messages,
    Controls,
    Forms,
    ADODB,
    Dialogs,
    variants;

function geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
function geu_del_GEUSDODT99(TOUT_DTE, TOUT_CLS, DEPT_CD, YR, NextSEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

function geu_upd_GEUSDODT(QTY, REAL_QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, NextSEQ,
    ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

function geu_upd_GEUSDODT099(TOUT_DTE, QTY, REAL_QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, NextSEQ,
    ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

function geu_Update_GEUSDLDT(TOUT_CLS, DEPT_CD, ASSET_CLS, YR,
    MTR_CD, MTR_SUBCD, TOUT_DTE: string): Integer;


function geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, MaxLineNo, ASSET_CLS,
    MTR_CD, MTR_SUBCD, QTY, REAL_QTY, DMD_QTY: string): Integer;

function geu_ins_GEUSDODT99(TOUT_CLS, DEPT_CD, YR, NextSEQ, MaxLineNo, ASSET_CLS,
    MTR_CD, MTR_SUBCD, QTY, REAL_QTY, DMD_QTY, TOUT_DTE: string): Integer;

function Get_Bf_bmstckqty_return(TOUT_CLS, DEPT_CD, YR, ASSET_CLS,
    MTR_CD, MTR_SUBCD, TOUT_DTE: string): Double;

function Get_Bf_bmstckqty_return99(TOUT_CLS, DEPT_CD, YR, ASSET_CLS,
    MTR_CD, MTR_SUBCD, TOUT_DTE: string): Double;


function geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ: string): Integer;

function geu_upd_GEUSDOCT(TOUT_DTE, MTR_CNT, TOUT_CLS_CD,
    TOUT_CLS, DEPT_CD, YR, NextSEQ: string): Integer;

function geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
    TOUT_DTE, BACK_YN, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE, CALC_YN: string): Integer;


function geu_sel_GEUSDODT_01(TOUT_CLS, DEPT_CD, YR, NextSEQ: string): LongInt;

function geu_sel_GEUSDODT(ASSET_CLS, MTR_CD, MTR_SUBCD, TOUT_CLS, DEPT_CD, YR, TOUT_DTE, fQty: string): Integer;

function Get_ItemMagerDeptCd(mtr_cd, asset_cls, mtr_subcd: string): string;

function geu_ins_GEUSDLDT(USE_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, REAL_QTY, QTY: string): Integer;

function geu_ins_GEUSDICT(PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, PUTIN_DTE, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE: string): Integer;

function ge2_t_03_021(TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    MTR_CNT: Single;
    COUNT: Single;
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
    STATE_FLG: Variant): LongInt;
function ge2_t_03_022(ROW_CNT: string;
    USE_DEPT_CD: string;
    MANA_DEPT_CD: string;
    DTE: string;
    INS_UPD: string;
    ID: string;
    USER_DTE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    IN_QTY: Variant;
    OUT_QTY: Variant;
    BACK_QTY: Variant;
    BACK_QTY_MINUS: Variant;
    EMG_BACK_QTY: Variant;
    OR_QTY: Variant;
    N1: Variant;
    NOR: Variant;
    DAY: Variant;
    EVE: Variant;
    N2: Variant;
    DMG_QTY: Variant;
    DMG_SUM_QTY: Variant;
    DMG_SUM_QTY_MINUS: Variant;
    REAL_STCK: Variant;
    USE_QTY: Variant;
    USE_QTY_MINUS: Variant;
    BEFORE_QTY: Variant;
    CURR_QTY: Variant;
    SNG_QTY: Variant;
    STCK: Variant;
    STCK_MINUS: Variant;
    T: Variant;
    Y: Variant;
    D: Variant;
    STATEFLG: Variant;
    TOUT_CLS_CD: string;
    YR: string): LongInt;
function ge2_t_03_023(ROW_CNT: string;
    USE_DEPT_CD: string;
    MANA_DEPT_CD: string;
    DTE: string;
    INS_UPD: string;
    ID: string;
    USER_DTE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    IN_QTY: Variant;
    OUT_QTY: Variant;
    BACK_QTY: Variant;
    BACK_QTY_MINUS: Variant;
    BACK_O_QTY: Variant;
    BACK_O_QTY_MINUS: Variant;
    EMG_BACK_QTY: Variant;
    N1: Variant;
    NOR: Variant;
    DAY: Variant;
    EVE: Variant;
    N2: Variant;
    DMG_QTY: Variant;
    DMG_SUM_QTY: Variant;
    DMG_SUM_QTY_MINUS: Variant;
    REAL_STCK: Variant;
    USE_QTY: Variant;
    USE_QTY_MINUS: Variant;
    BEFORE_QTY: Variant;
    CURR_QTY: Variant;
    STCK: Variant;
    STCK_MINUS: Variant;
    T: Variant;
    Y: Variant;
    D: Variant;
    STATEFLG: Variant;
    TOUT_CLS_CD: string;
    YR: string): LongInt;
function ge2_t_03_019(TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    SEQ: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    REAL_CALC_YN: string;
    MTR_CNT: Integer;
    COUNT: Single;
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
    STATE_FLG: Variant): string;

function ge2_t_03_999(TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    SEQ: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    REAL_CALC_YN: string;
    MTR_CNT: Integer;
    COUNT: Single;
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
    STATE_FLG: Variant): string;

function ge2_t_03_020(TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    TOUT_DTE: Variant;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    MTR_CNT: Single;
    ID: string;
    USER_DATE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    MGT_DEPT: Variant;
    QTY: Variant;
    STATE_FLG: Variant): LongInt;

implementation

uses DBT0, GeFunc,
    GeCommon;

function geu_ins_GEUSDICT(PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, PUTIN_DTE, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE: string): Integer;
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
            Close;

            SQL.Clear;
            lsStep := '사용부서 입고공통 생성';
            SQL.Text := ' insert into GEUSDICT(PUTIN_CLS,                       '
                + '                      DEPT_CD,                         '
                + '                      YR,                              '
                + '                      SEQ,                             '
                + '                      SEND_DEPT_CD,                    '
                + '                      PUTIN_DTE,                       '
                + '                      MTR_CNT,                         '
                + '                      TOUT_CLS_CD,                     '
                + '                      ID,                              '
                + '                      USER_DATE)                       '
                + '               values( rtrim(''' + PUTIN_CLS + ''') '
                + '                     , rtrim(''' + DEPT_CD + ''') '
                + '                     , rtrim(''' + YR + ''') '
                + '                     ,         ' + SEQ
                + '                     , rtrim(''' + SEND_DEPT_CD + ''') '
                + '                     , rtrim(''' + PUTIN_DTE + ''') '
                + '                     ,         ' + MTR_CNT
                + '                     , rtrim(''' + TOUT_CLS_CD + ''') '
                + '                     , rtrim(''' + ID + ''') '
                + '                     , rtrim(''' + USER_DATE + ''') '
                + '                     )                                 ';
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

function geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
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
            with SQL do
            begin
                lsStep := '사용부서불출 명세[GEUSDODT] 삭제';
                ADD('delete	GEUSDODT              ');
                ADD('where                         ');
                ADD('	TOUT_CLS  = ''' + TOUT_CLS + ''' 		');
                ADD('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
                ADD('    and YR        = ''' + YR + '''       ');
                ADD('    and SEQ       = convert(integer, ''' + NextSEQ + ''') ');

                if Trim(ASSET_CLS + MTR_CD + MTR_SUBCD) <> '' then //2004-09-01 조건추가
                begin
                    ADD('    and ASSET_CLS = ''' + ASSET_CLS + '''		');
                    ADD('    and MTR_CD    = ''' + MTR_CD + '''   ');
                    ADD('    and MTR_SUBCD = ''' + MTR_SUBCD + '''		');
                end;
            end;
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


function geu_del_GEUSDODT99(TOUT_DTE, TOUT_CLS, DEPT_CD, YR, NextSEQ, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
var
    ADOQuery9: TADOQuery;
    lsStep: string;
    aInt: integer;
    bm_stck_qty, //전일재고
        real_stck_qty,
        putin_qty, //입고수량
        tout_qyt, //불출수량
        back_putin_qty, //입고수량
        back_tout_qyt, //불출수량
        adj_qty, //조정수량
        bad_qty, //파손수량
        ocs_qty: Double; //사용량.
begin
    Result := 0;
    lsStep := '';
    putin_qty := 0;
    tout_qyt := 0;
    back_putin_qty := 0;
    back_tout_qyt := 0;
    adj_qty := 0;
    bad_qty := 0;
    ocs_qty := 0;
    real_stck_qty := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            SQL.Clear;
            with SQL do
            begin
                lsStep := '사용부서불출 명세[GEUSDODT] 삭제';
                ADD('delete	GEUSDODT              ');
                ADD('where                         ');
                ADD('	TOUT_CLS  = ''' + TOUT_CLS + ''' 		');
                ADD('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
                ADD('    and YR        = ''' + YR + '''       ');
                ADD('    and SEQ       = convert(integer, ''' + NextSEQ + ''') ');

                if Trim(ASSET_CLS + MTR_CD + MTR_SUBCD) <> '' then //2004-09-01 조건추가
                begin
                    ADD('    and ASSET_CLS = ''' + ASSET_CLS + '''		');
                    ADD('    and MTR_CD    = ''' + MTR_CD + '''   ');
                    ADD('    and MTR_SUBCD = ''' + MTR_SUBCD + '''		');
                end;
            end;
            ExecSQL;

            bm_stck_qty := Get_Bf_bmstckqty_return(TOUT_CLS, DEPT_CD, YR, ASSET_CLS, MTR_CD, MTR_SUBCD, TOUT_DTE);

               //일집계 테이블 조회..
            Sql.Clear;
            Sql.Add('SELECT * FROM GEUSDLDT  ');
            Sql.Add(' WHERE MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
            Sql.Add('   AND MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
            Sql.Add('   AND ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
            Sql.Add('   AND USE_DEPT_CD = ' + QuotedStr(DEPT_CD) + ' ');
            Sql.Add('   AND MANA_DEPT_CD = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
            Sql.Add('   And DTE          = ' + QuotedStr(TOUT_DTE) + '  ');
            Open;
            if RecordCount > 0 then
            begin
                putin_qty := FieldByName('PUTIN_SUM_QTY').AsFloat;
                back_putin_qty := FieldByName('BACK_PUTIN_SUM_QTY').AsFloat;
                back_tout_qyt := FieldByName('BACK_POUT_SUM_QTY').AsFloat;
                bad_qty := FieldByName('BAD_SUM_QTY').AsFloat;
                ocs_qty := FieldByName('OCS_SUM_QTY').AsFloat;

                SQL.Clear;
                Sql.Add('  SELECT SUM(B.QTY) OUT_QTY,SUM(B.REAL_STCK) REAL_QTY FROM GEUSDOCT A, GEUSDODT B ');
                Sql.Add('  WHERE TOUT_DTE = ' + QuotedStr(TOUT_DTE) + '  ');
                Sql.Add('  AND A.TOUT_CLS = B.TOUT_CLS            ');
                Sql.Add('  AND A.DEPT_CD = B.DEPT_CD              ');
                Sql.Add('  AND A.SEQ = B.SEQ                      ');
                Sql.Add('  AND MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
                Sql.Add('  AND MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
                Sql.Add('  AND ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
                Open;
                if FieldByName('REAL_QTY').AsFloat <> 0 then
                begin
                    bm_stck_qty := FieldByName('REAL_QTY').AsFloat;
                    adj_qty := FieldByName('OUT_QTY').AsFloat;
                end
                else
                begin
                    tout_qyt := FieldByName('OUT_QTY').AsFloat;
                    bm_stck_qty := bm_stck_qty + putin_qty - tout_qyt - bad_qty - ocs_qty + back_putin_qty - back_tout_qyt;
                end;


                SQL.Clear;
                SQL.ADD('UPDATE  GEUSDLDT  SET    ');
                SQL.ADD('    B_M_STCK_QTY  = ' + FloatToStr(bm_stck_qty) + ' ');
                SQL.ADD('  , PUTIN_SUM_QTY  = ' + FloatToStr(putin_qty) + ' ');
                SQL.ADD('  , TOUT_SUM_QTY  = ' + FloatToStr(tout_qyt) + ' ');
                SQL.ADD('  , BACK_PUTIN_SUM_QTY  = ' + FloatToStr(back_putin_qty) + ' ');
                SQL.ADD('  , BACK_POUT_SUM_QTY  = ' + FloatToStr(back_tout_qyt) + ' ');
                SQL.ADD('  , ADJ_SUM_QTY  = ' + FloatToStr(adj_qty) + ' ');
                SQL.ADD('  , BAD_SUM_QTY  = ' + FloatToStr(bad_qty) + ' ');
                SQL.ADD('  , OCS_SUM_QTY  = ' + FloatToStr(ocs_qty) + ' ');
                SQL.ADD('WHERE USE_DEPT_CD  = ' + QuotedStr(DEPT_CD) + ' ');
                SQL.ADD('  AND MANA_DEPT_CD   = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
                SQL.ADD('  AND ASSET_CLS  = ' + QuotedStr(ASSET_CLS) + ' ');
                SQL.ADD('  AND MTR_CD  = ' + QuotedStr(MTR_CD) + ' ');
                SQL.ADD('  AND MTR_SUBCD  = ' + QuotedStr(MTR_SUBCD) + ' ');
                SQL.ADD('  AND DTE  = ' + QuotedStr(TOUT_DTE) + ' ');
                ExecSQL;
            end
            else
            begin
                SQL.Clear;
                SQL.ADD('INSERT INTO GEUSDLDT(USE_DEPT_CD    ');
                SQL.ADD('                   , MANA_DEPT_CD   ');
                SQL.ADD('                   , ASSET_CLS      ');
                SQL.ADD('                   , MTR_CD         ');
                SQL.ADD('                   , MTR_SUBCD      ');
                SQL.ADD('                   , DTE            ');
                SQL.ADD('                   , B_M_STCK_QTY   ');
                SQL.ADD('                   , PUTIN_SUM_QTY  ');
                SQL.ADD('                   , TOUT_SUM_QTY   ');
                SQL.ADD('                   , BACK_PUTIN_SUM_QTY  ');
                SQL.ADD('                   , BACK_POUT_SUM_QTY   ');
                SQL.ADD('                   , ADJ_SUM_QTY         ');
                SQL.ADD('                   , BAD_SUM_QTY         ');
                SQL.ADD('                   , OCS_SUM_QTY )       ');
                SQL.ADD('          VALUES   (   ' + QuotedStr(DEPT_CD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(ASSET_CLS) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(MTR_CD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(MTR_SUBCD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(TOUT_DTE) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(bm_stck_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(putin_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(tout_qyt) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(back_putin_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(back_tout_qyt) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(adj_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(bad_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(ocs_qty) + ' ) ');
                ExecSQL;
            end;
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


function geu_upd_GEUSDODT(QTY, REAL_QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, NextSEQ,
    ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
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
            with SQL do
            begin
                ADD('UPDATE	GEUSDODT SET              ');
                ADD(' QTY       = convert(float, ''' + QTY + '''),      ');
                ADD('	REAL_STCK = convert(float, ''' + REAL_QTY + '''),  ');
                ADD('	DMD_QTY   = convert(float, ''' + DMD_QTY + ''')   ');
                ADD('WHERE TOUT_CLS  = ''' + TOUT_CLS + '''          ');
                ADD('  AND DEPT_CD   = ''' + DEPT_CD + '''           ');
                ADD('  AND YR        = ''' + YR + '''                ');
                ADD('  AND SEQ       = convert(integer, ''' + NextSEQ + ''')          ');
                ADD('  AND ASSET_CLS = ''' + ASSET_CLS + '''         ');
                ADD('  AND MTR_CD    = ''' + MTR_CD + '''            ');
                ADD('  AND MTR_SUBCD = ''' + MTR_SUBCD + '''         ');
            end;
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


function geu_upd_GEUSDODT099(TOUT_DTE, QTY, REAL_QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, NextSEQ,
    ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
var
    ADOQuery9: TADOQuery;
    lsStep: string;
    bm_stck_qty, //전일재고
        real_stck_qty,
        putin_qty, //입고수량
        tout_qyt, //불출수량
        back_putin_qty, //입고수량
        back_tout_qyt, //불출수량
        adj_qty, //조정수량
        bad_qty, //파손수량
        ocs_qty: Double; //사용량.

begin
    Result := 0;
    lsStep := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            SQL.Clear;
            SQL.ADD('UPDATE	GEUSDODT SET              ');
            SQL.ADD(' QTY       = convert(float, ''' + QTY + '''),      ');
            SQL.ADD('	REAL_STCK = convert(float, ''' + REAL_QTY + '''),  ');
            SQL.ADD('	DMD_QTY   = convert(float, ''' + DMD_QTY + ''')   ');
            SQL.ADD('WHERE TOUT_CLS  = ''' + TOUT_CLS + '''          ');
            SQL.ADD('  AND DEPT_CD   = ''' + DEPT_CD + '''           ');
            SQL.ADD('  AND YR        = ''' + YR + '''                ');
            SQL.ADD('  AND SEQ       = convert(integer, ''' + NextSEQ + ''')          ');
            SQL.ADD('  AND ASSET_CLS = ''' + ASSET_CLS + '''         ');
            SQL.ADD('  AND MTR_CD    = ''' + MTR_CD + '''            ');
            SQL.ADD('  AND MTR_SUBCD = ''' + MTR_SUBCD + '''         ');
            ExecSQL;

            //전일재고..
            bm_stck_qty := Get_Bf_bmstckqty_return(TOUT_CLS, DEPT_CD, YR, ASSET_CLS, MTR_CD, MTR_SUBCD, TOUT_DTE);


            //일집계 테이블 조회..
            Sql.Clear;
            Sql.Add('SELECT * FROM GEUSDLDT  ');
            Sql.Add(' WHERE MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
            Sql.Add('   AND MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
            Sql.Add('   AND ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
            Sql.Add('   AND USE_DEPT_CD = ' + QuotedStr(DEPT_CD) + ' ');
            Sql.Add('   AND MANA_DEPT_CD = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
            Sql.Add('   And DTE          = ' + QuotedStr(TOUT_DTE) + '  ');
            Open;
            if RecordCount > 0 then
            begin
                putin_qty := FieldByName('PUTIN_SUM_QTY').AsFloat;
                back_putin_qty := FieldByName('BACK_PUTIN_SUM_QTY').AsFloat;
                back_tout_qyt := FieldByName('BACK_POUT_SUM_QTY').AsFloat;
                bad_qty := FieldByName('BAD_SUM_QTY').AsFloat;
                ocs_qty := FieldByName('OCS_SUM_QTY').AsFloat;

                SQL.Clear;
                Sql.Add('  SELECT SUM(B.QTY) OUT_QTY,SUM(B.REAL_STCK) REAL_QTY FROM GEUSDOCT A, GEUSDODT B ');
                Sql.Add('  WHERE TOUT_DTE = ' + QuotedStr(TOUT_DTE) + '  ');
                Sql.Add('  AND A.TOUT_CLS = B.TOUT_CLS            ');
                Sql.Add('  AND A.DEPT_CD = B.DEPT_CD              ');
                Sql.Add('  AND A.SEQ = B.SEQ                      ');
                Sql.Add('  AND MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
                Sql.Add('  AND MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
                Sql.Add('  AND ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
                Open;
                if FieldByName('REAL_QTY').AsFloat <> 0 then
                begin
                    bm_stck_qty := FieldByName('REAL_QTY').AsFloat;
                    adj_qty := FieldByName('OUT_QTY').AsFloat;
                end
                else
                begin
                    tout_qyt := FieldByName('OUT_QTY').AsFloat;
                    bm_stck_qty := bm_stck_qty + putin_qty - tout_qyt - bad_qty - ocs_qty + back_putin_qty - back_tout_qyt;
                end;

                SQL.Clear;
                SQL.ADD('UPDATE  GEUSDLDT  SET    ');
                SQL.ADD('    B_M_STCK_QTY  = ' + FloatToStr(bm_stck_qty) + ' ');
                SQL.ADD('  , PUTIN_SUM_QTY  = ' + FloatToStr(putin_qty) + ' ');
                SQL.ADD('  , TOUT_SUM_QTY  = ' + FloatToStr(tout_qyt) + ' ');
                SQL.ADD('  , BACK_PUTIN_SUM_QTY  = ' + FloatToStr(back_putin_qty) + ' ');
                SQL.ADD('  , BACK_POUT_SUM_QTY  = ' + FloatToStr(back_tout_qyt) + ' ');
                SQL.ADD('  , ADJ_SUM_QTY  = ' + FloatToStr(adj_qty) + ' ');
                SQL.ADD('  , BAD_SUM_QTY  = ' + FloatToStr(bad_qty) + ' ');
                SQL.ADD('  , OCS_SUM_QTY  = ' + FloatToStr(ocs_qty) + ' ');
                SQL.ADD('WHERE USE_DEPT_CD  = ' + QuotedStr(DEPT_CD) + ' ');
                SQL.ADD('  AND MANA_DEPT_CD   = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
                SQL.ADD('  AND ASSET_CLS  = ' + QuotedStr(ASSET_CLS) + ' ');
                SQL.ADD('  AND MTR_CD  = ' + QuotedStr(MTR_CD) + ' ');
                SQL.ADD('  AND MTR_SUBCD  = ' + QuotedStr(MTR_SUBCD) + ' ');
                SQL.ADD('  AND DTE  = ' + QuotedStr(TOUT_DTE) + ' ');
                ExecSQL;
                    //집계데이타 조정수량이 있는 날자를 확인해서..
                    //해당일자 조정수량을 변경해야한다...
            end
            else
            begin
                SQL.Clear;
                SQL.ADD('INSERT INTO GEUSDLDT(USE_DEPT_CD    ');
                SQL.ADD('                   , MANA_DEPT_CD   ');
                SQL.ADD('                   , ASSET_CLS      ');
                SQL.ADD('                   , MTR_CD         ');
                SQL.ADD('                   , MTR_SUBCD      ');
                SQL.ADD('                   , DTE            ');
                SQL.ADD('                   , B_M_STCK_QTY   ');
                SQL.ADD('                   , PUTIN_SUM_QTY  ');
                SQL.ADD('                   , TOUT_SUM_QTY   ');
                SQL.ADD('                   , BACK_PUTIN_SUM_QTY  ');
                SQL.ADD('                   , BACK_POUT_SUM_QTY   ');
                SQL.ADD('                   , ADJ_SUM_QTY         ');
                SQL.ADD('                   , BAD_SUM_QTY         ');
                SQL.ADD('                   , OCS_SUM_QTY )       ');
                SQL.ADD('          VALUES   (   ' + QuotedStr(DEPT_CD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(ASSET_CLS) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(MTR_CD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(MTR_SUBCD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(TOUT_DTE) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(bm_stck_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(putin_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(tout_qyt) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(back_putin_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(back_tout_qyt) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(adj_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(bad_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(ocs_qty) + ' ) ');
                ExecSQL;
            end;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            ADOQuery9.Close;
            ADOQuery9.Free;
            Exit;
        end;

    end;
    ADOQuery9.Close;
    ADOQuery9.Free;
    Result := 1;
end;



function geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, MaxLineNo, ASSET_CLS,
    MTR_CD, MTR_SUBCD, QTY, REAL_QTY, DMD_QTY: string): Integer;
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
            with SQL do
            begin
                ADD('insert into GEUSDODT(TOUT_CLS,          ');
                ADD('                     DEPT_CD,           ');
                ADD('                     YR,                ');
                ADD('                     SEQ,               ');
                ADD('                     LINE_NO,           ');
                ADD('                     ASSET_CLS,         ');
                ADD('                     MTR_CD,            ');
                ADD('                     MTR_SUBCD,         ');
                ADD('                     QTY,               ');
                ADD('                     REAL_STCK,         ');
                ADD('                     DMD_QTY)           ');
                ADD('             values(''' + TOUT_CLS + ''',          ');
                ADD('                     ''' + DEPT_CD + ''',          ');
                ADD('                     ''' + YR + ''',               ');
                ADD('                     convert(integer, ''' + NextSEQ + '''),         ');
                ADD('                     convert(integer, ''' + MaxLineNo + '''),     ');
                ADD('                     ''' + ASSET_CLS + ''',        ');
                ADD('                     ''' + MTR_CD + ''',           ');
                ADD('                     ''' + MTR_SUBCD + ''',        ');
                ADD('                     convert(float, ''' + QTY + '''),      ');
                ADD('                     convert(float, ''' + REAL_QTY + '''),        ');
                ADD('                     convert(float, ''' + DMD_QTY + '''))      ');
            end;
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


//트리거 삭제를 조건으로 Client단으로 모든 내용을 옮긴다.

function geu_Update_GEUSDLDT(TOUT_CLS, DEPT_CD, ASSET_CLS, YR,
    MTR_CD, MTR_SUBCD, TOUT_DTE: string): Integer;
var
    ADOQuery9, AQuery: TADOQuery;
    lsStep: string;
    bm_stck_qty, //전일재고
        real_stck_qty,
        putin_qty, //입고수량
        tout_qyt, //불출수량
        back_putin_qty, //입고수량
        back_tout_qyt, //불출수량
        adj_qty, //조정수량
        bad_qty, //파손수량
        ocs_qty: Double; //사용량.
begin
    Result := 0;
    lsStep := '';
    try
        AQuery := TADOQuery.Create(Application);
        AQuery.Connection := DM0.ADOConnection1;
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            SQL.Clear;
            Sql.Add('SELECT * FROM GEUSDLDT  ');
            Sql.Add(' WHERE MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
            Sql.Add('   AND MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
            Sql.Add('   AND ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
            Sql.Add('   AND USE_DEPT_CD = ' + QuotedStr(DEPT_CD) + ' ');
            Sql.Add('   AND MANA_DEPT_CD =  ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
            Sql.Add('   And DTE          > ' + QuotedStr(TOUT_DTE) + '  ');
            Sql.Add('   ORDER BY DTE  ');
            Open;
            if RecordCount > 0 then
            begin
                First;
                while not Eof do
                begin
                    putin_qty := 0;
                    tout_qyt := 0;
                    back_putin_qty := 0;
                    back_tout_qyt := 0;
                    adj_qty := 0;
                    bad_qty := 0;
                    ocs_qty := 0;
                    real_stck_qty := 0;
                    bm_stck_qty := 0;

                    bm_stck_qty := Get_Bf_bmstckqty_return(TOUT_CLS, DEPT_CD, YR, ASSET_CLS, MTR_CD, MTR_SUBCD, FieldByName('DTE').AsString);
                    real_stck_qty := FieldByName('B_M_STCK_QTY').AsFloat;
                    putin_qty := FieldByName('PUTIN_SUM_QTY').AsFloat;
                    tout_qyt := FieldByName('TOUT_SUM_QTY').AsFloat;
                    back_putin_qty := FieldByName('BACK_PUTIN_SUM_QTY').AsFloat;
                    back_tout_qyt := FieldByName('BACK_POUT_SUM_QTY').AsFloat;
                    bad_qty := FieldByName('BAD_SUM_QTY').AsFloat;
                    ocs_qty := FieldByName('OCS_SUM_QTY').AsFloat;
                    adj_qty := FieldByName('ADJ_SUM_QTY').AsFloat;
                    // 조정인지 확인
                    if adj_qty > 0 then
                    begin
                        bm_stck_qty := bm_stck_qty + putin_qty - tout_qyt - bad_qty - ocs_qty + back_putin_qty - back_tout_qyt;
                        if bm_stck_qty <> real_stck_qty then bad_qty := bad_qty + (bm_stck_qty - real_stck_qty);
                    end
                    else
                    begin
                        bm_stck_qty := bm_stck_qty + putin_qty - tout_qyt - bad_qty - ocs_qty + back_putin_qty - back_tout_qyt;
                    end;
                    with AQuery do
                    begin
                        SQL.Clear;
                        SQL.ADD('UPDATE  GEUSDLDT  SET    ');
                        SQL.ADD('    B_M_STCK_QTY  = ' + FloatToStr(bm_stck_qty) + ' ');
                        SQL.ADD('  , PUTIN_SUM_QTY  = ' + FloatToStr(putin_qty) + ' ');
                        SQL.ADD('  , TOUT_SUM_QTY  = ' + FloatToStr(tout_qyt) + ' ');
                        SQL.ADD('  , BACK_PUTIN_SUM_QTY  = ' + FloatToStr(back_putin_qty) + ' ');
                        SQL.ADD('  , BACK_POUT_SUM_QTY  = ' + FloatToStr(back_tout_qyt) + ' ');
                        SQL.ADD('  , ADJ_SUM_QTY  = ' + FloatToStr(adj_qty) + ' ');
                        SQL.ADD('  , BAD_SUM_QTY  = ' + FloatToStr(bad_qty) + ' ');
                        SQL.ADD('  , OCS_SUM_QTY  = ' + FloatToStr(ocs_qty) + ' ');
                        SQL.ADD('WHERE USE_DEPT_CD  = ' + QuotedStr(DEPT_CD) + ' ');
                        SQL.ADD('  AND MANA_DEPT_CD   = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
                        SQL.ADD('  AND ASSET_CLS  = ' + QuotedStr(ASSET_CLS) + ' ');
                        SQL.ADD('  AND MTR_CD  = ' + QuotedStr(MTR_CD) + ' ');
                        SQL.ADD('  AND MTR_SUBCD  = ' + QuotedStr(MTR_SUBCD) + ' ');
                        SQL.ADD('  AND DTE  = ' + QuotedStr(ADOQuery9.FieldByName('DTE').AsString) + ' ');
                        ExecSQL;
                    end;
                    Next;
                end;
            end;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            Showmessage(lsStep + E.Message);
            ADOQuery9.Close;
            ADOQuery9.Free;
            AQuery.Close;
            AQuery.Free;
            Exit;
        end;

    end;
    ADOQuery9.Close;
    ADOQuery9.Free;
    AQuery.Close;
    AQuery.Free;
    Result := 1;
end;


function geu_ins_GEUSDODT99(TOUT_CLS, DEPT_CD, YR, NextSEQ, MaxLineNo, ASSET_CLS,
    MTR_CD, MTR_SUBCD, QTY, REAL_QTY, DMD_QTY, TOUT_DTE: string): Integer;
var
    ADOQuery9: TADOQuery;
    lsStep, aCALC_YN: string;
    bm_stck_qty, nilriri, aInt, //전일재고
        real_stck_qty,
        putin_qty, //입고수량
        tout_qyt, //불출수량
        back_putin_qty, //입고수량
        back_tout_qyt, //불출수량
        adj_qty, //조정수량
        bad_qty, //파손수량
        ocs_qty: Double; //사용량.
begin
    Result := 0;
    lsStep := '';
    putin_qty := 0;
    tout_qyt := 0;
    back_putin_qty := 0;
    back_tout_qyt := 0;
    adj_qty := 0;
    bad_qty := 0;
    ocs_qty := 0;
    bm_stck_qty := 0;
    real_stck_qty := 0;
    real_stck_qty := StrToFloat(REAL_QTY);
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            SQL.Clear;
            SQL.ADD('insert into GEUSDODT(TOUT_CLS,          ');
            SQL.ADD('                     DEPT_CD,           ');
            SQL.ADD('                     YR,                ');
            SQL.ADD('                     SEQ,               ');
            SQL.ADD('                     LINE_NO,           ');
            SQL.ADD('                     ASSET_CLS,         ');
            SQL.ADD('                     MTR_CD,            ');
            SQL.ADD('                     MTR_SUBCD,         ');
            SQL.ADD('                     QTY,               ');
            SQL.ADD('                     REAL_STCK,         ');
            SQL.ADD('                     DMD_QTY)           ');
            SQL.ADD('             values(''' + TOUT_CLS + ''',          ');
            SQL.ADD('                     ''' + DEPT_CD + ''',          ');
            SQL.ADD('                     ''' + YR + ''',               ');
            SQL.ADD('                     convert(integer, ''' + NextSEQ + '''),         ');
            SQL.ADD('                     convert(integer, ''' + MaxLineNo + '''),     ');
            SQL.ADD('                     ''' + ASSET_CLS + ''',        ');
            SQL.ADD('                     ''' + MTR_CD + ''',           ');
            SQL.ADD('                     ''' + MTR_SUBCD + ''',        ');
            SQL.ADD('                     convert(float, ''' + QTY + '''),      ');
            SQL.ADD('                     convert(float, ''' + REAL_QTY + '''),        ');
            SQL.ADD('                     convert(float, ''' + DMD_QTY + '''))      ');
            ExecSQL;

            //조정인지..일반 불출인지 확인...
            SQL.Clear;
            SQL.ADD('SELECT ISNULL(RTRIM(REAL_CALC_YN),''N'') FROM GEUSDOCT ');
            SQL.ADD(' WHERE  TOUT_CLS = :TOUT_CLS    ');
            SQL.ADD('   AND  DEPT_CD = :DEPT_CD      ');
            SQL.ADD('   AND  YR = :YR                ');
            SQL.ADD('   AND  SEQ = :SEQ              ');
            Parameters.ParamByName('TOUT_CLS').Value := Trim(TOUT_CLS);
            Parameters.ParamByName('DEPT_CD').Value := Trim(DEPT_CD);
            Parameters.ParamByName('YR').Value := Trim(YR);
            Parameters.ParamByName('SEQ').Value := StrToInt(NextSEQ);
            Open;
            aCALC_YN := Fields[0].AsString;
            if aCALC_YN = 'Y' then
                adj_qty := StrToFloat(QTY)
            else
                tout_qyt := StrToFloat(QTY);

               //전일재고..

            //bm_stck_qty := Get_Bf_bmstckqty_return(TOUT_CLS, DEPT_CD, YR, ASSET_CLS, MTR_CD, MTR_SUBCD, TOUT_DTE);

            Sql.Clear;
            Sql.Add('SELECT ISNULL(A.B_M_STCK_QTY,0) B_M_STCK_QTY FROM GEUSDLDT A ');
            Sql.Add(' WHERE A.MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
            Sql.Add('   AND A.MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
            Sql.Add('   AND A.ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
            Sql.Add('   AND A.USE_DEPT_CD = ' + QuotedStr(DEPT_CD) + ' ');
            Sql.Add('   AND A.MANA_DEPT_CD = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
            Sql.Add('   And A.DTE          = (SELECT MAX(B.DTE)   FROM GEUSDLDT B          ');
            Sql.Add('                          WHERE B.USE_DEPT_CD   =  A.USE_DEPT_CD      ');
            Sql.Add('                            AND B.ASSET_CLS     =  A.ASSET_CLS        ');
            Sql.Add('                            AND B.MTR_CD        =  A.MTR_CD           ');
            Sql.Add('                            AND B.MTR_SUBCD     =  A.MTR_SUBCD        ');
            Sql.Add('                            AND B.DTE           <  ' + QuotedStr(TOUT_DTE) + '  )  ');
            Open;
            bm_stck_qty := ADOQuery9.Fields[0].AsFloat;


               //일집계 테이블 조회..
            Sql.Clear;
            Sql.Add('SELECT * FROM GEUSDLDT  ');
            Sql.Add(' WHERE MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
            Sql.Add('   AND MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
            Sql.Add('   AND ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
            Sql.Add('   AND USE_DEPT_CD = ' + QuotedStr(DEPT_CD) + ' ');
            Sql.Add('   AND MANA_DEPT_CD = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
            Sql.Add('   And DTE          = ' + QuotedStr(TOUT_DTE) + '  ');
            Open;
            if RecordCount > 0 then
            begin
                putin_qty := putin_qty + FieldByName('PUTIN_SUM_QTY').AsFloat;
                tout_qyt := tout_qyt + FieldByName('TOUT_SUM_QTY').AsFloat;
                back_putin_qty := back_putin_qty + FieldByName('BACK_PUTIN_SUM_QTY').AsFloat;
                back_tout_qyt := back_tout_qyt + FieldByName('BACK_POUT_SUM_QTY').AsFloat;
                bad_qty := bad_qty + FieldByName('BAD_SUM_QTY').AsFloat;
                ocs_qty := ocs_qty + FieldByName('OCS_SUM_QTY').AsFloat;
                    //현재일자 재고 현황..
                bm_stck_qty := bm_stck_qty + putin_qty - tout_qyt - bad_qty - ocs_qty + back_putin_qty - back_tout_qyt;
                //if real_stck_qty <> bm_stck_qty then
                //    adj_qty := bm_stck_qty - real_stck_qty;

                SQL.Clear;
                SQL.ADD('UPDATE  GEUSDLDT  SET    ');
                SQL.ADD('    B_M_STCK_QTY  = ' + FloatToStr(real_stck_qty) + ' ');
                SQL.ADD('  , PUTIN_SUM_QTY  = ' + FloatToStr(putin_qty) + ' ');
                SQL.ADD('  , TOUT_SUM_QTY  = ' + FloatToStr(tout_qyt) + ' ');
                SQL.ADD('  , BACK_PUTIN_SUM_QTY  = ' + FloatToStr(back_putin_qty) + ' ');
                SQL.ADD('  , BACK_POUT_SUM_QTY  = ' + FloatToStr(back_tout_qyt) + ' ');
                SQL.ADD('  , ADJ_SUM_QTY  = ' + FloatToStr(adj_qty) + ' ');
                SQL.ADD('  , BAD_SUM_QTY  = ' + FloatToStr(bad_qty) + ' ');
                SQL.ADD('  , OCS_SUM_QTY  = ' + FloatToStr(ocs_qty) + ' ');
                SQL.ADD('WHERE USE_DEPT_CD  = ' + QuotedStr(DEPT_CD) + ' ');
                SQL.ADD('  AND MANA_DEPT_CD   = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
                SQL.ADD('  AND ASSET_CLS  = ' + QuotedStr(ASSET_CLS) + ' ');
                SQL.ADD('  AND MTR_CD  = ' + QuotedStr(MTR_CD) + ' ');
                SQL.ADD('  AND MTR_SUBCD  = ' + QuotedStr(MTR_SUBCD) + ' ');
                SQL.ADD('  AND DTE  = ' + QuotedStr(TOUT_DTE) + ' ');
                ExecSQL;
            end
            else
            begin
                SQL.Clear;
                SQL.ADD('INSERT INTO GEUSDLDT(USE_DEPT_CD    ');
                SQL.ADD('                   , MANA_DEPT_CD   ');
                SQL.ADD('                   , ASSET_CLS      ');
                SQL.ADD('                   , MTR_CD         ');
                SQL.ADD('                   , MTR_SUBCD      ');
                SQL.ADD('                   , DTE            ');
                SQL.ADD('                   , B_M_STCK_QTY   ');
                SQL.ADD('                   , PUTIN_SUM_QTY  ');
                SQL.ADD('                   , TOUT_SUM_QTY   ');
                SQL.ADD('                   , BACK_PUTIN_SUM_QTY  ');
                SQL.ADD('                   , BACK_POUT_SUM_QTY   ');
                SQL.ADD('                   , ADJ_SUM_QTY         ');
                SQL.ADD('                   , BAD_SUM_QTY         ');
                SQL.ADD('                   , OCS_SUM_QTY )       ');
                SQL.ADD('          VALUES   (   ' + QuotedStr(DEPT_CD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(ASSET_CLS) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(MTR_CD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(MTR_SUBCD) + ' ');
                SQL.ADD('                    ,  ' + QuotedStr(TOUT_DTE) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(real_stck_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(putin_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(tout_qyt) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(back_putin_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(back_tout_qyt) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(adj_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(bad_qty) + ' ');
                SQL.ADD('                    ,  ' + FloatToStr(ocs_qty) + ' ) ');
                ExecSQL;
            end;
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

function Get_Bf_bmstckqty_return(TOUT_CLS, DEPT_CD, YR, ASSET_CLS,
    MTR_CD, MTR_SUBCD, TOUT_DTE: string): Double;
var
    ADOQuery9: TADOQuery;
begin
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
               //전일 재고를 구한다...
            Sql.Clear;
            Sql.Add('SELECT ISNULL(A.B_M_STCK_QTY,0) FROM GEUSDLDT A ');
            Sql.Add(' WHERE A.MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
            Sql.Add('   AND A.MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
            Sql.Add('   AND A.ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
            Sql.Add('   AND A.USE_DEPT_CD = ' + QuotedStr(DEPT_CD) + ' ');
            Sql.Add('   AND A.MANA_DEPT_CD = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
            Sql.Add('   And A.DTE          = (SELECT MAX(B.DTE)   FROM GEUSDLDT B          ');
            Sql.Add('                          WHERE B.USE_DEPT_CD   =  A.USE_DEPT_CD      ');
            Sql.Add('                            AND B.ASSET_CLS     =  A.ASSET_CLS        ');
            Sql.Add('                            AND B.MTR_CD        =  A.MTR_CD           ');
            Sql.Add('                            AND B.MTR_SUBCD     =  A.MTR_SUBCD        ');
            Sql.Add('                            AND B.DTE           <  ' + QuotedStr(TOUT_DTE) + '  )  ');
            Open;

            if RecordCount = 0 then
                Result := 0
            else
               //전일재고..
                Result := Fields[0].AsInteger; //Double;//.AsFloat;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
        end;
    end;
end;


function Get_Bf_bmstckqty_return99(TOUT_CLS, DEPT_CD, YR, ASSET_CLS,
    MTR_CD, MTR_SUBCD, TOUT_DTE: string): Double;
var
    ADOQuery9: TADOQuery;
    iResult: Double;
begin
    try
        iResult := 0;
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
               //전일 재고를 구한다...
            Sql.Clear;
            Sql.Add('SELECT ISNULL(A.B_M_STCK_QTY,0) FROM GEUSDLDT A ');
            Sql.Add(' WHERE A.MTR_CD = ' + QuotedStr(MTR_CD) + ' ');
            Sql.Add('   AND A.MTR_SUBCD = ' + QuotedStr(MTR_SUBCD) + ' ');
            Sql.Add('   AND A.ASSET_CLS = ' + QuotedStr(ASSET_CLS) + ' ');
            Sql.Add('   AND A.USE_DEPT_CD = ' + QuotedStr(DEPT_CD) + ' ');
            Sql.Add('   AND A.MANA_DEPT_CD = ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + ' ');
            Sql.Add('   And A.DTE          = (SELECT MAX(B.DTE)   FROM GEUSDLDT B          ');
            Sql.Add('                          WHERE B.USE_DEPT_CD   =  A.USE_DEPT_CD      ');
            Sql.Add('                            AND B.ASSET_CLS     =  A.ASSET_CLS        ');
            Sql.Add('                            AND B.MTR_CD        =  A.MTR_CD           ');
            Sql.Add('                            AND B.MTR_SUBCD     =  A.MTR_SUBCD        ');
            Sql.Add('                            AND B.DTE           <  ' + QuotedStr(TOUT_DTE) + '  )  ');
            Open;
               //전일재고..
            iResult := Fields[0].AsFloat;
        end;
    except
        on E: Exception do
        begin
            Result := 0;
        end;
    end;
    Result := iResult;
end;


function geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ: string): Integer;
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
            with SQL do
            begin
                ADD('delete	GEUSDOCT            ');
                ADD('where                       ');
                ADD('	TOUT_CLS = ''' + TOUT_CLS + '''  ');
                ADD('    and DEPT_CD  = ''' + DEPT_CD + ''' ');
                ADD('    and YR       = ''' + YR + '''      ');
                ADD('    and SEQ      = convert(integer, ''' + NextSEQ + ''') ');
            end;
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

function geu_upd_GEUSDOCT(TOUT_DTE, MTR_CNT, TOUT_CLS_CD,
    TOUT_CLS, DEPT_CD, YR, NextSEQ: string): Integer;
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
            with SQL do
            begin
                ADD('update	GEUSDOCT                           		               ');
                ADD('set	TOUT_DTE    = ''' + TOUT_DTE + ''',    				             ');
                ADD('	MTR_CNT     = convert(integer, ''' + MTR_CNT + '''),           ');
                ADD('	TOUT_CLS_CD = ''' + TOUT_CLS_CD + '''    			                 ');
                ADD('where                                     		               ');
                ADD('	TOUT_CLS    = ''' + TOUT_CLS + '''         			               ');
                ADD('    and	DEPT_CD     = ''' + DEPT_CD + '''                      ');
                ADD('    and	YR          = ''' + YR + '''                           ');
                ADD('    and	SEQ         = convert(integer, ''' + NextSEQ + ''')    ');
            end;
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

function geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
    TOUT_DTE, BACK_YN, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE, CALC_YN: string): Integer;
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
            with SQL do
            begin
                ADD('insert into GEUSDOCT(TOUT_CLS,        ');
                ADD('                     DEPT_CD,         ');
                ADD('                     YR,              ');
                ADD('                     SEQ,             ');
                ADD('                     TOUT_DTE,        ');
                ADD('                     BACK_YN,         ');
                ADD('                     MTR_CNT,         ');
                ADD('                     TOUT_CLS_CD,     ');
                ADD('                     ID,              ');
                ADD('                     USER_DATE,       ');
                ADD('                     REAL_CALC_YN)       ');
                ADD('              values(''' + TOUT_CLS + ''',       ');
                ADD('                     ''' + DEPT_CD + ''',        ');
                ADD('                     ''' + YR + ''',             ');
                ADD('                     convert(integer, ''' + NextSEQ + '''),       ');
                ADD('                     ''' + TOUT_DTE + ''',       ');
                ADD('                     ''' + BACK_YN + ''',        ');
                ADD('                     convert(float, ''' + MTR_CNT + '''),	');
                ADD('                     ''' + TOUT_CLS_CD + ''',    ');
                ADD('                     ''' + ID + ''',             ');
                ADD('                     ''' + USER_DATE + ''',      ');
                ADD('                     ''' + CALC_YN + ''')      ');
            end;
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

function geu_ins_GEUSDLDT(USE_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, REAL_QTY, QTY: string): Integer;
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
            with SQL do
            begin
                ADD('insert into GEUSDLDT(USE_DEPT_CD,     ');
                ADD('                     MANA_DEPT_CD,    ');
                ADD('                     ASSET_CLS,       ');
                ADD('                     MTR_CD,          ');
                ADD('                     MTR_SUBCD,       ');
                ADD('                     DTE ,            ');
                ADD('                     B_M_STCK_QTY ,   ');
                ADD('                     ADJ_SUM_QTY,     ');
                ADD('                     PUTIN_SUM_QTY,    ');
                ADD('                     TOUT_SUM_QTY,      ');
                ADD('                     BACK_PUTIN_SUM_QTY,');
                ADD('                     BACK_POUT_SUM_QTY, ');
                ADD('                     BAD_SUM_QTY,       ');
                ADD('                     OCS_SUM_QTY )      ');

                ADD('              values(' + QuotedStr(USE_DEPT_CD) + '  , ');
                ADD('                     ' + QuotedStr(Get_ItemMagerDeptCd(MTR_CD, ASSET_CLS, MTR_SUBCD)) + '  , ');
                ADD('                     ' + QuotedStr(ASSET_CLS) + '  , ');
                ADD('                     ' + QuotedStr(MTR_CD) + '  , ');
                ADD('                     ' + QuotedStr(MTR_SUBCD) + '  , ');
                ADD('                     ' + QuotedStr(DTE) + '  , ');
                ADD('                     ' + REAL_QTY + '  , ');
                ADD('                     ' + QTY + '  , ');
                ADD('                     0,0,0,0,0,0)                      ');
            end;
            ExecSQL;
        end;
    except
        on E: Exception do
        begin
            Exit;
        end;

    end;
end;

function geu_sel_GEUSDODT(ASSET_CLS, MTR_CD, MTR_SUBCD, TOUT_CLS,
    DEPT_CD, YR, TOUT_DTE, fQty: string): Integer;
var
    ADOQuery9: TADOQuery;
    ADOQuery8: TADOQuery;
    i: integer;
    lsStep: string;
begin
    lsStep := '';
    Result := 0;
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        ADOQuery8 := TADOQuery.Create(Application);
        ADOQuery8.Connection := DM0.ADOConnection1;
        with ADOQuery9 do

        begin
            SQL.Clear;
            with SQL do
            begin
                ADD('select                          ');
                ADD('	A.SEQ		SEQ          ');
                ADD('from                            ');
                ADD('	GEUSDODT A, GEUSDOCT B  ');
                ADD('where                           ');
                ADD('	A.TOUT_CLS  = B.TOUT_CLS	');
                ADD('    and A.DEPT_CD   = B.DEPT_CD ');
                ADD('    and A.YR        = B.YR      ');
                ADD('    and A.SEQ       = B.SEQ     ');
                ADD('    and A.ASSET_CLS = ''' + ASSET_CLS + '''   	');
                ADD('    and A.MTR_CD    = ''' + MTR_CD + '''   	   ');
                ADD('    and A.MTR_SUBCD = ''' + MTR_SUBCD + '''   	');
                ADD('    and B.TOUT_CLS  = ''' + TOUT_CLS + '''   	 ');
                ADD('    and B.DEPT_CD   = ''' + DEPT_CD + '''   	  ');
                ADD('    and B.YR        = ''' + YR + '''   	       ');
                ADD('    and B.TOUT_DTE  > ''' + TOUT_DTE + '''   	 ');
            end;
            Open;
            if ADOQuery9.RecordCount = 0 then
                Result := 0
            else
            begin
                for i := 0 to ADOQuery9.RecordCount - 1 do
                begin
                    ADOQuery8.Close;
                    with ADOQuery8.SQL do
                    begin
                        Clear;
                        ADD('update	GEUSDODT                               ');
                        ADD('set	QTY  = isnull(QTY, 0) - convert(float, ''' + fQty + ''')		');
                        ADD('where                                         ');
                        ADD('	TOUT_CLS  = ''' + TOUT_CLS + '''                 			');
                        ADD('    and DEPT_CD   = ''' + DEPT_CD + '''                  ');
                        ADD('    and YR        = ''' + YR + '''                       ');
                        ADD('    and SEQ       = convert(integer, ''' + ADOQuery9.FieldByName('SEQ').AsString + ''')              ');
                        ADD('    and ASSET_CLS = ''' + ASSET_CLS + '''                ');
                        ADD('    and MTR_CD    = ''' + MTR_CD + '''                   ');
                        ADD('    and MTR_SUBCD = ''' + MTR_SUBCD + '''                ');
                    end; // ADOQuery8.SQL end
                    ADOQuery8.ExecSQL;
                    ADOQuery9.Next;
                end; // for end
                Result := 1;
            end; // if end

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

function geu_sel_GEUSDODT_01(TOUT_CLS, DEPT_CD, YR, NextSEQ: string): LongInt;
var
    ADOQuery9: TADOQuery;
begin
    ADOQuery9 := TADOQuery.Create(Application);
    ADOQuery9.Connection := DM0.ADOConnection1;
    with ADOQuery9 do
    begin
        SQL.Clear;
        with SQL do
        begin
            ADD('select												');
            ADD('   isnull(MAX(LINE_NO),0)+1  LINE_NO		');
            ADD('from							');
            ADD('  GEUSDODT											');
            ADD('where TOUT_CLS = ''' + TOUT_CLS + '''			');
            ADD('  and DEPT_CD  = ''' + DEPT_CD + '''			');
            ADD('  and YR       = ''' + YR + '''				');
            ADD('  and SEQ      = convert(integer, ''' + NextSEQ + ''')			');
        end;
        Open;
        if ADOQuery9.RecordCount = 0 then
            Result := 0
        else
            Result := ADOQuery9.Fields[0].AsInteger;
    end;
end;


function ge2_t_03_019(
    TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    SEQ: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    REAL_CALC_YN: string;
    MTR_CNT: Integer;
    COUNT: Single;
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
    STATE_FLG: Variant): string;
var
    ADOQuery9: TADOQuery;
    i: Integer;
    rv: LongInt;
    NextSEQ: string;

    llRc: LongInt;
    fQty: Double;
    fQtySum: Double;
    MaxLineNo: LongInt;
    temp: string;
    cnt: Integer;
    temp_asset_cls: string;
    CALC_YN: string;
begin
    fQty := 0;
    fQtySum := 0;
    llRc := 0;

    if REAL_CALC_YN = 'N' then
        CALC_YN := ''
    else
        if (REAL_CALC_YN = 'Y') or (REAL_CALC_YN = 'O') or (REAL_CALC_YN <> '') then
            CALC_YN := REAL_CALC_YN;

    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        llRc := begin_work(ADOQuery9);

        with ADOQuery9 do
        begin
            if SEQ = '0' then
                NextSEQ := get_nextSEQ(TOUT_CLS, DEPT_CD, YR)
            else
                NextSeq := SEQ;
               // 사용부서불출공통(GEUSDOCT)처리 시작 ------------------

            if MST_SAVE = 'I' then
            begin
                llRc := geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                    TOUT_DTE, BACK_YN, Inttostr(MTR_CNT), TOUT_CLS_CD, ID, USER_DATE, CALC_YN);
                if llRc < 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
            end
            else
                if MST_SAVE = 'E' then
                begin
                    llRc := geu_upd_GEUSDOCT(TOUT_DTE, Inttostr(MTR_CNT), TOUT_CLS_CD,
                        TOUT_CLS, DEPT_CD, YR, NextSEQ);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                end
                else
                    if MST_SAVE = 'D' then
                    begin
                        llRc := geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, '', '', '');
                        if llRc < 1 then
                        begin
                            llRc := rollback_work(ADOQuery9);
                            llRc := 0;
                            Exit;
                        end;
                        llRc := geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ);
                        if llRc < 1 then
                        begin
                            llRc := rollback_work(ADOQuery9);
                            llRc := 0;
                            Exit;
                        end;
                    end;

               // 공통처리 끝 ------------------------------------------

            temp := FloatToStr(COUNT);
            cnt := StrToIntDef(temp, 0);
            for i := 0 to cnt - 1 do
            begin
                if MST_SAVE = 'D' then
                    break;
                    // 사용부서불출명세(GEUSDODT)처리 (추가, 수정, 삭제)
                if STATE_FLG[i] = 'I' then
                begin
                    //if REAL_QTY[i] = 0 then
                    //begin
                    //    geu_ins_GEUSDLDT(DEPT_CD, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], TOUT_DTE, REAL_QTY[i], QTY[i]);
                    //end;
                    MaxLineNo := geu_sel_GEUSDODT_01(TOUT_CLS, DEPT_CD, YR, NextSEQ);
                    if MaxLineNo = 0 then
                    begin //Recordcount가  0이면 종료
                        Result := '-1';
                        exit
                    end;
                    llRc := geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, inttostr(MaxLineNo), ASSET_CLS[i],
                        MTR_CD[i], MTR_SUBCD[i], QTY[i], REAL_QTY[i], DMD_QTY[i]);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                    fQty := StrToFloatDef(QTY[i], 0);
                end
                else if STATE_FLG[i] = 'E' then
                begin
                    llRc := geu_upd_GEUSDODT(QTY[i], REAL_QTY[i], DMD_QTY[i], TOUT_CLS, DEPT_CD, YR, NextSEQ,
                        ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                    fQty := QTY[i] - oldQTY[i];
                end
                else if STATE_FLG[i] = 'D' then
                begin
                    llRc := geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                    fQty := QTY[i] * -1;
                end; // if end
{
                llRc := SetStock_GEUSLTDT(MTR_CD[i], TOUT_DTE, DEPT_CD);
                if llRc < 0 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
}
            end; // for end
        end; // ADOQUERY9
    except
        on E: Exception do
        begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            ShowMessage(E.Message);
            Exit;
        end;
    end; // try end
    llRc := commit_work(ADOQuery9);
    llRc := 1;
    Result := NextSEQ;
end;

function ge2_t_03_999(
    TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    SEQ: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    REAL_CALC_YN: string;
    MTR_CNT: Integer;
    COUNT: Single;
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
    STATE_FLG: Variant): string;
var
    ADOQuery9: TADOQuery;
    i: Integer;
    rv: LongInt;
    NextSEQ: string;

    llRc: LongInt;
    fQty: Double;
    fQtySum: Double;
    MaxLineNo: LongInt;
    temp: string;
    cnt: Integer;
    temp_asset_cls: string;
    CALC_YN: string;
begin
    fQty := 0;
    fQtySum := 0;
    llRc := 0;

    if REAL_CALC_YN = 'N' then
        CALC_YN := ''
    else
        if (REAL_CALC_YN = 'Y') or (REAL_CALC_YN = 'O') or (REAL_CALC_YN <> '') then
            CALC_YN := REAL_CALC_YN;

    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        llRc := begin_work(ADOQuery9);
        with ADOQuery9 do
        begin
            if SEQ = '0' then
                NextSEQ := get_nextSEQ(TOUT_CLS, DEPT_CD, YR)
            else
                NextSeq := SEQ;
               // 사용부서불출공통(GEUSDOCT)처리 시작 ------------------
            if MST_SAVE = 'I' then
            begin
                llRc := geu_ins_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ,
                    TOUT_DTE, BACK_YN, Inttostr(MTR_CNT), TOUT_CLS_CD, ID, USER_DATE, CALC_YN);
                if llRc < 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
            end
            else
            begin
                if MST_SAVE = 'E' then
                begin
                    llRc := geu_upd_GEUSDOCT(TOUT_DTE, Inttostr(MTR_CNT), TOUT_CLS_CD,
                        TOUT_CLS, DEPT_CD, YR, NextSEQ);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                end
                else if MST_SAVE = 'D' then
                begin
                    llRc := geu_del_GEUSDOCT(TOUT_CLS, DEPT_CD, YR, NextSEQ);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                end;
            end;
               // 공통처리 끝 ------------------------------------------
            temp := FloatToStr(COUNT);
            cnt := StrToIntDef(temp, 0);
            for i := 0 to cnt - 1 do
            begin
                    //if MST_SAVE = 'D' then break;
                    // 사용부서불출명세(GEUSDODT)처리 (추가, 수정, 삭제)
                if STATE_FLG[i] = 'I' then
                begin
                    //if REAL_QTY[i] = 0 then
                    //begin
                    //    geu_ins_GEUSDLDT(DEPT_CD, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], TOUT_DTE, REAL_QTY[i], QTY[i]);
                    //end;

                    MaxLineNo := geu_sel_GEUSDODT_01(TOUT_CLS, DEPT_CD, YR, NextSEQ);
                    if MaxLineNo = 0 then
                    begin //Recordcount가  0이면 종료
                        Result := '-1';
                        exit
                    end;
                    llRc := geu_ins_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, inttostr(MaxLineNo), ASSET_CLS[i],
                        MTR_CD[i], MTR_SUBCD[i], QTY[i], REAL_QTY[i], DMD_QTY[i]);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                    fQty := StrToFloatDef(QTY[i], 0);
                end
                else if STATE_FLG[i] = 'E' then
                begin
                    llRc := geu_upd_GEUSDODT(QTY[i], REAL_QTY[i], DMD_QTY[i], TOUT_CLS, DEPT_CD, YR, NextSEQ,
                        ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                    fQty := QTY[i] - oldQTY[i];
                end
                else if STATE_FLG[i] = 'D' then
                begin
                    llRc := geu_del_GEUSDODT(TOUT_CLS, DEPT_CD, YR, NextSEQ, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
                    if llRc < 1 then
                    begin
                        llRc := rollback_work(ADOQuery9);
                        llRc := 0;
                        Exit;
                    end;
                    fQty := QTY[i] * -1;
                end; // if end
{
                llRc := SetStock_GEUSLTDT(MTR_CD[i], TOUT_DTE, DEPT_CD);
                if llRc < 0 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                end;
               }
            end; // for end
        end; // ADOQUERY9
    except on E: Exception do
        begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            ShowMessage(E.Message);
            Exit;
        end;
    end; // try end
    llRc := commit_work(ADOQuery9);
    llRc := 1;
    Result := NextSEQ;
end;

function ge2_t_03_020(TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    TOUT_DTE: Variant;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    MTR_CNT: Single;
    ID: string;
    USER_DATE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    MGT_DEPT: Variant;
    QTY: Variant;
    STATE_FLG: Variant): LongInt;
var
    temp: string;
begin

end;

function ge2_t_03_021(TOUT_CLS: string;
    DEPT_CD: string;
    YR: string;
    TOUT_DTE: string;
    TOUT_CLS_CD: string;
    BACK_YN: string;
    MTR_CNT: Single;
    COUNT: Single;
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
    STATE_FLG: Variant): LongInt;
var
    temp: string;
begin

end;

function ge2_t_03_022(ROW_CNT: string;
    USE_DEPT_CD: string;
    MANA_DEPT_CD: string;
    DTE: string;
    INS_UPD: string;
    ID: string;
    USER_DTE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    IN_QTY: Variant;
    OUT_QTY: Variant;
    BACK_QTY: Variant;
    BACK_QTY_MINUS: Variant;
    EMG_BACK_QTY: Variant;
    OR_QTY: Variant;
    N1: Variant;
    NOR: Variant;
    DAY: Variant;
    EVE: Variant;
    N2: Variant;
    DMG_QTY: Variant;
    DMG_SUM_QTY: Variant;
    DMG_SUM_QTY_MINUS: Variant;
    REAL_STCK: Variant;
    USE_QTY: Variant;
    USE_QTY_MINUS: Variant;
    BEFORE_QTY: Variant;
    CURR_QTY: Variant;
    SNG_QTY: Variant;
    STCK: Variant;
    STCK_MINUS: Variant;
    T: Variant;
    Y: Variant;
    D: Variant;
    STATEFLG: Variant;
    TOUT_CLS_CD: string;
    YR: string): LongInt;
var
    ADOQuery9, TmpADOQuery: TADOQuery;
    llRc: Integer;
    lsStep, lsNextSEQ, lsNextSEQC: string;
    liInx, liExist, liExistC: Integer;
    lfUseDiff: Double;
    lsCurrDte, lsNextDte: string;
    liOldT: Integer;
begin
    llRc := 0;
    lsStep := '';
    liExist := 0;
    liExistC := 0;
    lsCurrDte := '';
    lsNextDte := '';
    Result := llRc;
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;

        TmpADOQuery := TADOQuery.Create(Application);
        TmpADOQuery.Connection := DM0.ADOConnection1;

        llRc := begin_work(ADOQuery9);

        with ADOQuery9 do
        begin
            Close;
            SQL.Clear;
            lsStep := '사용부서불출공통 순번 조회';
            SQL.Text := ' SELECT  SEQ   from  GEUSDOCT  '
                + ' WHERE TOUT_DTE    = ''' + DTE + ''''
                + '  AND  TOUT_CLS    = ''S''                  '
                + '  AND  DEPT_CD     = ''' + USE_DEPT_CD + ''''
                + '  AND  TOUT_CLS_CD = ''' + TOUT_CLS_CD + '''';
            Open;
            if RecordCount > 0 then
            begin
                lsNextSEQ := FieldByName('SEQ').AsString;
            end
            else
            begin
                    //lsNextSEQ := get_nextSEQ('B', USE_DEPT_CD, YR);
                lsNextSEQ := get_nextSEQ('S', USE_DEPT_CD, YR); // 'S' 코드를 쓰는것이 없어..
                liExist := 1; (*사용부서 불출공통테이블에 이전자료가 없다 = 1, 있다 = 0*)
                lsSTep := '사용부서 불출공통테이블[GEUSDOCT] 등록';
                    //llRc := geu_ins_GEUSDOCT('B', USE_DEPT_CD, YR, lsNextSEQ, DTE, '', ROW_CNT, TOUT_CLS_CD, ID, USER_DTE, ''); //TOUT_CLS_CD:1-주사,2-산제
                //llRc := geu_ins_GEUSDOCT('S', USE_DEPT_CD, YR, lsNextSEQ, DTE, '', ROW_CNT, TOUT_CLS_CD, ID, USER_DTE, '');
                //실재고 등록이기에...'Y' 세팅으로...
                llRc := geu_ins_GEUSDOCT('S', USE_DEPT_CD, YR, lsNextSEQ, DTE, '', ROW_CNT, TOUT_CLS_CD, ID, USER_DTE, 'Y');
                    //TOUT_CLS_CD:1-주사,2-산제
                if llRc < 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Result := llRc;
                    Exit;
                end;
                    //Showmessage(lsSTep);
            end;

            Close;
            SQL.Clear;
            lsStep := '사용부서반납입고 순번 조회';
            SQL.Text := ' SELECT  SEQ   from  GEUSDICT   '
                + ' WHERE PUTIN_DTE   = ''' + DTE + ''''
                + '  AND  PUTIN_CLS   = ''C''                  '
                + '  AND  DEPT_CD     = ''' + USE_DEPT_CD + ''''
                + '  AND  TOUT_CLS_CD = ''' + TOUT_CLS_CD + ''''
                + '  AND  SEND_DEPT_CD = ''OCS''                ';
            Open;
            if RecordCount > 0 then
            begin
                lsNextSEQC := FieldByName('SEQ').AsString;
            end
            else
            begin
                lsNextSEQC := get_nextSEQ('C', USE_DEPT_CD, YR);
                liExistC := 1; (*사용부서 반납입고공통테이블에 이전자료가 없다 = 1, 있다 = 0*)
                llRc := geu_ins_GEUSDICT('C', USE_DEPT_CD, YR, lsNextSEQC, 'OCS', DTE, ROW_CNT, TOUT_CLS_CD, ID, USER_DTE);
                if llRc < 1 then
                begin
                    llRc := rollback_work(ADOQuery9);
                    Result := 0;
                    Exit;
                end;
                    //Showmessage(lsSTep);
            end;

            for liInx := 0 to StrToIntDef(ROW_CNT, 0) - 1 do
            begin

                if not ((INS_UPD = 'I') or ((INS_UPD = 'U') and (STATEFLG[liInx] = 'E'))) then
                    Continue;

                if IN_QTY[liInx] = '' then IN_QTY[liInx] := '0';
                if OUT_QTY[liInx] = '' then OUT_QTY[liInx] := '0';
                if BACK_QTY[liInx] = '' then BACK_QTY[liInx] := '0';
                if EMG_BACK_QTY[liInx] = '' then EMG_BACK_QTY[liInx] := '0';
                if OR_QTY[liInx] = '' then OR_QTY[liInx] := '0';
                if N1[liInx] = '' then N1[liInx] := '0';
                if NOR[liInx] = '' then NOR[liInx] := '0';
                if DAY[liInx] = '' then DAY[liInx] := '0';
                if EVE[liInx] = '' then EVE[liInx] := '0';
                if N2[liInx] = '' then N2[liInx] := '0';
                if DMG_QTY[liInx] = '' then DMG_QTY[liInx] := '0';
                if SNG_QTY[liInx] = '' then SNG_QTY[liInx] := '0';
                if DMG_SUM_QTY[liInx] = '' then DMG_SUM_QTY[liInx] := '0';
                if REAL_STCK[liInx] = '' then REAL_STCK[liInx] := '0';
                if USE_QTY[liInx] = '' then USE_QTY[liInx] := '0';
                if BEFORE_QTY[liInx] = '' then BEFORE_QTY[liInx] := '0';
                if CURR_QTY[liInx] = '' then CURR_QTY[liInx] := '0';
                if STCK[liInx] = '' then STCK[liInx] := '0';
                if T[liInx] = '' then T[liInx] := '0';
                if Y[liInx] = '' then Y[liInx] := '0';
                if D[liInx] = '' then D[liInx] := '0';

                    (*사용수량을 불출테이블에 설정*)
                Close;
                SQL.Clear;
                SQL.Text := ' select QTY from GEUSDODT                            '
                    + '  where                                           '
                         //+ '        TOUT_CLS  = ''B''                         '
                + '        TOUT_CLS  = ''S''                         '
                    + '    and DEPT_CD   = ''' + USE_DEPT_CD + ''''
                    + '    and YR        = ''' + YR + ''''
                    + '    and SEQ       =   ' + lsNextSEQ
                    + '    and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                    + '    and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                    + '    and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                Open;

                if RecordCount > 0 then
                begin
                    Close;
                    SQL.Clear;
                    lsStep := '사용부서 불출명세테이블[GEUSDODT] 수정';
                    SQL.Text := ' update  GEUSDODT   SET    '
                        + '         QTY         = ' + USE_QTY[liInx]
                        + '       , REAL_STCK   = ' + CURR_QTY[liInx]
                        + '  where                                           ' //+ '        TOUT_CLS  = ''B''                         '
                        + '        TOUT_CLS  = ''S''                         '
                        + '    and DEPT_CD   = ''' + USE_DEPT_CD + ''''
                        + '    and YR        = ''' + YR + ''''
                        + '    and SEQ       =   ' + lsNextSEQ
                        + '    and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                        + '    and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                        + '    and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                    ExecSQL;
                         //Showmessage(lsSTep);
                end
                else
                begin
                    SQL.Clear;
                    lsStep := '사용부서 불출명세테이블[GEUSDODT] 등록';
                    SQL.Text := ' insert into GEUSDODT(TOUT_CLS,                                 '
                        + '                      DEPT_CD,                                  '
                        + '                      YR,                                       '
                        + '                      SEQ,                                      '
                        + '                      LINE_NO,                                  '
                        + '                      ASSET_CLS,                                '
                        + '                      MTR_CD,                                   '
                        + '                      MTR_SUBCD,                                '
                        + '                      QTY,                                      '
                        + '                      REAL_STCK)                                '
                        + '               select  ''S''                                    '
                        + '                     , ''' + USE_DEPT_CD + '''             '
                        + '                     , ''' + YR + '''             '
                        + '                     , ' + lsNextSEQ
                        + '                     , isnull(MAX(LINE_NO),0) + 1               '
                        + '                     , ''' + ASSET_CLS[liInx] + '''             '
                        + '                     , ''' + MTR_CD[liInx] + '''             '
                        + '                     , ''' + MTR_SUBCD[liInx] + '''             '
                        + '                     , ' + USE_QTY[liInx]
                        + '                     , ' + CURR_QTY[liInx]
                        + '                 from GEUSDODT                                  '
                        + '                where                                           ' ////+ '                      TOUT_CLS  = ''B''                         '
                        + '                      TOUT_CLS  = ''S''                         '
                        + '                  and DEPT_CD   = ''' + USE_DEPT_CD + ''''
                        + '                  and YR        = ''' + YR + ''''
                        + '                  and SEQ       =   ' + lsNextSEQ;
                    ExecSQL;
                         //Showmessage(lsSTep);
                end;

                    (*반납수량을 입고테이블에 설정*)
                Close;
                SQL.Clear;
                SQL.Text := ' select QTY from GEUSDIDT                            '
                    + '  where                                           '
                    + '        PUTIN_CLS  = ''C''                        '
                    + '    and DEPT_CD   = ''' + USE_DEPT_CD + ''''
                    + '    and YR        = ''' + YR + ''''
                    + '    and SEQ       =   ' + lsNextSEQC
                    + '    and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                    + '    and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                    + '    and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';

                Open;

                if RecordCount > 0 then
                begin
                    Close;
                    SQL.Clear;
                    lsStep := '사용부서 입고명세테이블[GEUSDIDT] 수정';
                    SQL.Text := ' update  GEUSDIDT                                 '
                        + '    set                                           '
                        + '         QTY         = ' + BACK_QTY[liInx]
                        + '  where                                           '
                        + '        PUTIN_CLS = ''C''                         '
                        + '    and DEPT_CD   = ''' + USE_DEPT_CD + ''''
                        + '    and YR        = ''' + YR + ''''
                        + '    and SEQ       =   ' + lsNextSEQC
                        + '    and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                        + '    and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                        + '    and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                    ExecSQL;
                         //Showmessage(lsSTep);
                end
                else
                begin
                    SQL.Clear;
                    lsStep := '사용부서 입고명세테이블[GEUSDIDT] 등록';
                    SQL.Text := ' insert into GEUSDIDT(PUTIN_CLS,                                 '
                        + '                      DEPT_CD,                                  '
                        + '                      YR,                                       '
                        + '                      SEQ,                                      '
                        + '                      LINE_NO,                                  '
                        + '                      ASSET_CLS,                                '
                        + '                      MTR_CD,                                   '
                        + '                      MTR_SUBCD,                                '
                        + '                      QTY)                                      '
                        + '               select  ''C''                                    '
                        + '                     , ''' + USE_DEPT_CD + '''             '
                        + '                     , ''' + YR + '''             '
                        + '                     , ' + lsNextSEQC
                        + '                     , isnull(MAX(LINE_NO),0) + 1               '
                        + '                     , ''' + ASSET_CLS[liInx] + '''             '
                        + '                     , ''' + MTR_CD[liInx] + '''             '
                        + '                     , ''' + MTR_SUBCD[liInx] + '''             '
                        + '                     , ' + BACK_QTY[liInx]
                        + '                 from GEUSDIDT                                  '
                        + '                where                                           '
                        + '                      PUTIN_CLS = ''C''                         '
                        + '                  and DEPT_CD   = ''' + USE_DEPT_CD + ''''
                        + '                  and YR        = ''' + YR + ''''
                        + '                  and SEQ       =   ' + lsNextSEQC;
                    ExecSQL;
                         //Showmessage(lsSTep);
                end;

                    (*통계약품 정보 설정*)
                Close;
                SQL.Clear;
                SQL.Text := ' select IN_QTY from GEUSSTDT                            '
                    + '  Where                                                 '
                    + '       DTE             =  ''' + DTE + ''''
                    + '  and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                         //2005-01-15                      + '  and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                + '  and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                    + '  and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                    + '  and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + '''';

                Open;

                if Recordcount > 0 then
                begin
                    Close;
                    SQL.Clear;
                    lsStep := '사용부서통계약품정보테이블[GEUSSTDT] 수정';
                    SQL.Text := ' Update GEUSSTDT                                         '
                        + '    set                                                  '
                        + '        IN_QTY         =  ' + IN_QTY[liInx]
                        + '      , OUT_QTY        =  ' + OUT_QTY[liInx]
                        + '      , BACK_QTY       =  ' + BACK_QTY[liInx]
                        + '      , EMG_BACK_QTY   =  ' + EMG_BACK_QTY[liInx]
                        + '      , OR_QTY         =  ' + OR_QTY[liInx]
                        + '      , N1             =  ' + N1[liInx]
                        + '      , NOR            =  ' + NOR[liInx]
                        + '      , DAY            =  ' + DAY[liInx]
                        + '      , EVE            =  ' + EVE[liInx]
                        + '      , N2             =  ' + N2[liInx]
                        + '      , DMG_QTY        =  ' + DMG_QTY[liInx]
                        + '      , DMG_SUM_QTY    =  ' + DMG_SUM_QTY[liInx]
                        + '      , REAL_STCK      =  ' + REAL_STCK[liInx]
                        + '      , USE_QTY        =  ' + USE_QTY[liInx]
                        + '      , BEFORE_QTY     =  ' + BEFORE_QTY[liInx]
                        + '      , CURR_QTY       =  ' + CURR_QTY[liInx]
                        + '      , SNG_QTY        =  ' + SNG_QTY[liInx]
                        + '      , STCK           =  ' + STCK[liInx]
                        + '      , T              =  ' + T[liInx]
                        + '      , Y              =  ' + Y[liInx]
                        + '      , D              =  ' + D[liInx]
                        + '      , ID             =  ''' + ID + ''''
                        + '      , USER_DATE      =  ''' + USER_DTE + ''''
                        + '      , TOUT_CLS_CD    =  ''' + TOUT_CLS_CD + ''''
                        + '  Where                                                 '
                        + '       DTE             =  ''' + DTE + ''''
                        + '  and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                              //2005-01-15                         + '  and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                    + '  and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                        + '  and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                        + '  and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + '''';

                    ExecSQL;
                         //Showmessage(lsSTep);
                end
                else
                begin
                    Close;
                    SQL.Clear;
                    lsStep := '사용부서통계약품정보테이블[GEUSSTDT] 등록';
                    SQL.Text := ' insert into GEUSSTDT(DTE,                             '
                        + '                      USE_DEPT_CD,                     '
                        + '                      MANA_DEPT_CD,                    '
                        + '                      ASSET_CLS,                       '
                        + '                      MTR_CD,                          '
                        + '                      MTR_SUBCD,                       '
                        + '                      IN_QTY,                          '
                        + '                      OUT_QTY,                         '
                        + '                      BACK_QTY,                        '
                        + '                      EMG_BACK_QTY,                    '
                        + '                      OR_QTY,                          '
                        + '                      N1,                              '
                        + '                      NOR,                             '
                        + '                      DAY,                             '
                        + '                      EVE,                             '
                        + '                      N2,                              '
                        + '                      DMG_QTY,                         '
                        + '                      DMG_SUM_QTY,                     '
                        + '                      REAL_STCK,                       '
                        + '                      USE_QTY,                         '
                        + '                      BEFORE_QTY,                      '
                        + '                      CURR_QTY,                        '
                        + '                      SNG_QTY,                         '
                        + '                      STCK,                            '
                        + '                      T,                               '
                        + '                      Y,                               '
                        + '                      D,                               '
                        + '                      ID,                              '
                        + '                      USER_DATE,                       '
                        + '                      TOUT_CLS_CD)                     '
                        + '              Values (  ''' + DTE + ''''
                        + '                      , ''' + USE_DEPT_CD + ''''
                        + '                      , ''' + MANA_DEPT_CD + ''''
                        + '                      , ''' + ASSET_CLS[liInx] + ''''
                        + '                      , ''' + MTR_CD[liInx] + ''''
                        + '                      , ''' + MTR_SUBCD[liInx] + ''''
                        + '                      , ' + IN_QTY[liInx]
                        + '                      , ' + OUT_QTY[liInx]
                        + '                      , ' + BACK_QTY[liInx]
                        + '                      , ' + EMG_BACK_QTY[liInx]
                        + '                      , ' + OR_QTY[liInx]
                        + '                      , ' + N1[liInx]
                        + '                      , ' + NOR[liInx]
                        + '                      , ' + DAY[liInx]
                        + '                      , ' + EVE[liInx]
                        + '                      , ' + N2[liInx]
                        + '                      , ' + DMG_QTY[liInx]
                        + '                      , ' + DMG_SUM_QTY[liInx]
                        + '                      , ' + REAL_STCK[liInx]
                        + '                      , ' + USE_QTY[liInx]
                        + '                      , ' + BEFORE_QTY[liInx]
                        + '                      , ' + CURR_QTY[liInx]
                        + '                      , ' + SNG_QTY[liInx]
                        + '                      , ' + STCK[liInx]
                        + '                      , ' + T[liInx]
                        + '                      , ' + Y[liInx]
                        + '                      , ' + D[liInx]
                        + '                      , ''' + ID + ''''
                        + '                      , ''' + USER_DTE + ''''
                        + '                      , ''' + TOUT_CLS_CD + ''''
                        + '                      )                                ';
                    ExecSQL;
                end;

                Close;
                SQL.Clear;
                lsStep := '사용부서일통계테이블[GEUSDLDT] 현재고 수정';
                SQL.Text := ' update GEUSDLDT                                      '
                    + '    set B_M_STCK_QTY  = ' + CURR_QTY[liInx]
                    + '  where                                               '
                    + '        USE_DEPT_CD   = ''' + USE_DEPT_CD + ''''
                    + '    and ASSET_CLS     = ''' + ASSET_CLS[liInx] + ''''
                    + '    and MTR_CD        = ''' + MTR_CD[liInx] + ''''
                    + '    and MTR_SUBCD     = ''' + MTR_SUBCD[liInx] + ''''
                    + '    and DTE           = ''' + DTE + '''';
                ExecSQL;

                    (*통계약품 정보 테이블 소급 적용 *)
                if INS_UPD = 'I' then
                begin
                    SQL.Clear;
                    lsStep := '사용부서통계약품정보테이블[GEUSSTDT] 파손누계량 소급 적용';
                    SQL.Text := ' Update GEUSSTDT                                         '
                        + '    set                                                  '
                        + '        DMG_SUM_QTY    =  isnull(DMG_SUM_QTY,0) + ' + DMG_SUM_QTY[liInx]
                        + '  Where                                                 '
                        + '       DTE             >  ''' + DTE + ''''
                        + '  and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                              //2005-01-15                         + '  and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                    + '  and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                        + '  and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                        + '  and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + '''';

                    ExecSQL;
                         //Showmessage(lsSTep);

                end
                else
                    if INS_UPD = 'U' then
                    begin
                        lfUseDiff := StrToFloatDef(BACK_QTY_MINUS[liInx], 0) - StrToFloatDef(USE_QTY_MINUS[liInx], 0);
                        SQL.Clear;
                        lsStep := '사용부서통계약품정보테이블[GEUSSTDT] 파손누계량,전일재고량,현재고량 소급 적용';
                        SQL.Text := ' Update GEUSSTDT                                         '
                            + '    set                                                  '
                            + '        DMG_SUM_QTY    =  isnull(DMG_SUM_QTY,0) + ' + DMG_SUM_QTY_MINUS[liInx]
                            + '       ,BEFORE_QTY     =  isnull(BEFORE_QTY,0)  + ' + FloatToStr(lfUseDiff)
                            + '       ,CURR_QTY       =  isnull(CURR_QTY,0)    + ' + FloatToStr(lfUseDiff)
                            + '  Where                                                 '
                            + '       DTE             >  ''' + DTE + ''''
                            + '  and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                                   //2005-01-15                         + '  and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                        + '  and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                            + '  and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                            + '  and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + '''';

                        ExecSQL;
                              //Showmessage(lsSTep);
                    end;

                TmpADOQuery.Close;
                TmpADOQuery.SQL.Clear;
                lsStep := '사용부서통계약품 이후일자 정보 조회';
                TmpADOQuery.SQL.Text := ' select DTE                                             '
                    + '       ,isnull(CURR_QTY,0)   CURR_QTY                   '
                    + '       ,isnull(STCK    ,0)   STCK                       '
                    + '   from GEUSSTDT                                        '
                    + '  Where                                                 '
                    + '       DTE            >=  ''' + DTE + ''''
                    + '  and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                         //2005-01-15                                  + '  and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                + '  and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                    + '  and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                    + '  and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + ''''
                    + ' order by DTE                                           ';
                TmpADOQuery.Open;
                TmpADOQuery.First;
                if TmpADOQUery.RecordCount > 1 then
                begin
                    while not TmpADOQuery.EOF do
                    begin
                        lsNextDte := '';
                        lsCurrDte := TmpADOQuery.FieldByName('DTE').AsString; //현재일
                        tmpADOQuery.Next;

                        if not (tmpADOQuery.Eof) then (*현재일 이후일자가 존재할경우*)
                        begin
                            lsNextDte := TmpADOQuery.FieldByName('DTE').AsString; //다음일
                            tmpADOQuery.Prior;

                            Close;
                            SQL.Clear;
                            lsStep := lsCurrDte + '의 현품을 ' + lsNextDte + ' 의 원부로 셋팅' + #13#10 +
                                lsNextDte + '의 현품을 재계산(현품=원부-사용량+반납+입고) ';

                            SQL.Text := ' Update GEUSSTDT                                         '
                                + '    set BEFORE_QTY      =  (select isnull(CURR_QTY,0)                               '
                                + '                              from GEUSSTDT                                         '
                                + '                             Where DTE             =  ''' + lsCurrDte + ''''
                                + '                              and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                                        //2005-01-15                               + '                              and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                            + '                              and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                                + '                              and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                                + '                              and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + ''')'
                                + '      , CURR_QTY        = isnull(BEFORE_QTY,0) - isnull(USE_QTY,0) + isnull(BACK_QTY,0) + isnull(IN_QTY,0) '
                                + '  Where                                                  '
                                + '        DTE             =  ''' + lsNextDte + ''''
                                + '   and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                                        //2005-01-15                               + '   and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                            + '   and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                                + '   and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                                + '   and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + '''';
                            ExecSQL;

                                   //Showmessage(lsSTep);

                            Close;
                            SQL.Clear;
                            lsStep := lsCurrDte + '의 T 조회';
                            SQL.Text := ' select isnull(T,0) beforeT  from GEUSSTDT               '
                                + '  Where                                                  '
                                + '        DTE             =  ''' + lsCurrDte + ''''
                                + '   and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                                        //2005-01-15                               + '   and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                            + '   and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                                + '   and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                                + '   and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + '''';
                            Open;

                            if RecordCount = 0 then
                                liOldT := 0
                            else
                                liOldT := FieldByName('beforeT').AsInteger;

                            Close;
                            SQL.Clear;
                            lsStep := lsNextDte + '의 T/Y/D 재계산 반영 ';
                            SQL.Text := ' Update GEUSSTDT                                         '
                                + '    set                                                  '
                                + '        D =  isnull(STCK,0) - ' + IntToStr(liOldT) + ' - isnull(CURR_QTY,0) '
                                + '      , Y =  ' + IntToStr(liOldT)
                                + '      , T =  isnull(STCK,0) - isnull(CURR_QTY,0)         ' //D + Y
                                + '  Where                                                  '
                                + '        DTE             =  ''' + lsNextDte + ''''
                                + '   and  USE_DEPT_CD     =  ''' + USE_DEPT_CD + ''''
                                        //2005-01-15                               + '   and  MANA_DEPT_CD    =  ''' + MANA_DEPT_CD       + ''''
                            + '   and  ASSET_CLS       =  ''' + ASSET_CLS[liInx] + ''''
                                + '   and  MTR_CD          =  ''' + MTR_CD[liInx] + ''''
                                + '   and  MTR_SUBCD       =  ''' + MTR_SUBCD[liInx] + '''';
                            ExecSQL;

                                   //Showmessage(lsSTep);

                        end; (*end-if Not(tmpADOQuery.Eof ) then  *)

                        TmpADOQuery.Next;
                    end; (* end-while Not TmpADOQuery.EOF do *)
                end; (*end-if TmpADOQUery.RecordCount > 1 then *)
            end; (*end-for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do *)

            Close;
            SQL.Clear;
            lsStep := '사용부서 입고공통테이블[GEUSDICT] 수정';
            SQL.Text := 'UPDATE  GEUSDICT                                                   '
                + '   SET  MTR_CNT     = (SELECT count(1)                             '
                + '                         FROM GEUSDIDT                             '
                + '                        WHERE PUTIN_CLS   = ''C''                  '
                + '                          AND DEPT_CD     = ''' + USE_DEPT_CD + ''''
                + '                          AND YR          = ''' + YR + ''''
                + '                          AND SEQ         = ' + lsNextSEQC + ') '
                + '       , ID          = ''' + ID + ''''
                + '       , USER_DATE   = ''' + USER_DTE + ''''
                + ' WHERE PUTIN_CLS   = ''C''                  '
                + '  AND  DEPT_CD     = ''' + USE_DEPT_CD + ''''
                + '  AND  YR          = ''' + YR + ''''
                + '  AND  SEQ         = ' + lsNextSEQC
                + '  AND  SEND_DEPT_CD = ''OCS''                ';
            ExecSQL;

               //Showmessage(lsSTep);

        end; (*end-with ADOQuery9 do*)
    except
        on E: Exception do
        begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            if lsStep <> '' then
                lsStep := lsStep + ' 오류입니다' + #13#10;
            ShowMessage(lsStep + E.Message);
            Result := llRc;
            Exit;
        end;
    end;
    llRc := commit_work(ADOQuery9);
    llRc := 1;
    Result := llRc;

end;

function ge2_t_03_023(ROW_CNT: string;
    USE_DEPT_CD: string;
    MANA_DEPT_CD: string;
    DTE: string;
    INS_UPD: string;
    ID: string;
    USER_DTE: string;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    IN_QTY: Variant;
    OUT_QTY: Variant;
    BACK_QTY: Variant;
    BACK_QTY_MINUS: Variant;
    BACK_O_QTY: Variant;
    BACK_O_QTY_MINUS: Variant;
    EMG_BACK_QTY: Variant;
    N1: Variant;
    NOR: Variant;
    DAY: Variant;
    EVE: Variant;
    N2: Variant;
    DMG_QTY: Variant;
    DMG_SUM_QTY: Variant;
    DMG_SUM_QTY_MINUS: Variant;
    REAL_STCK: Variant;
    USE_QTY: Variant;
    USE_QTY_MINUS: Variant;
    BEFORE_QTY: Variant;
    CURR_QTY: Variant;
    STCK: Variant;
    STCK_MINUS: Variant;
    T: Variant;
    Y: Variant;
    D: Variant;
    STATEFLG: Variant;
    TOUT_CLS_CD: string;
    YR: string): LongInt;
var
    temp: string;
begin

end;

function Get_ItemMagerDeptCd(mtr_cd, asset_cls, mtr_subcd: string): string;
var
    ADOQuery9: TADOQuery;
    lsStep: string;
begin
    Result := '';
    try
        ADOQuery9 := TADOQuery.Create(Application);
        ADOQuery9.Connection := DM0.ADOConnection1;
        with ADOQuery9 do
        begin
            SQL.Clear;
            with SQL do
            begin
                ADD('SELECT MGT_DEPT FROM GEMTCDIT    ');
                ADD('WHERE MTR_CD = ' + QuotedStr(mtr_cd) + '   ');
                ADD('  AND ASSET_CLS = ' + QuotedStr(asset_cls) + '   ');
                ADD('  AND MTR_SUBCD = ' + QuotedStr(mtr_subcd) + '   ');
                Open;
                Result := Fields[0].AsString;
            end;
        end;
    except
        on E: Exception do
        begin
            Exit;
        end;
    end;
end;

end.

