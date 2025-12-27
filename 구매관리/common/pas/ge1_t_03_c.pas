unit ge1_t_03_c;

interface

uses SysUtils,
     Windows,
     Messages,
     Classes,
     Controls,
     Forms,
     ADODB,
     Dialogs;

function ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT,
     TOUT_CLS_CD, EQUIP_MGTNO, IP_SEQ, ID, USER_DATE, GW_STEP, GW_DOCID: string): Integer;

function upd_GEMDPOCT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOUT_CLS_CD,
     ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ, GW_STEP, GW_DOCID: string): Integer;
function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;

function ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, REAL_QTY: string): Integer;
function upd_GEMDPODT (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, REAL_QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;

function get_GEMDPOCT_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR: string): string;
function set_TOUT_END_CD (DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ: string): Integer;
function crt_GEUSDICT (ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD: string): Integer;

function ge1_t_03_027 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     GW_STEP: string;
     GW_DOCID: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;

function ge1_t_03_028 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     GW_STEP: string;
     GW_DOCID: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;
function ge1_t_03_029 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;
function ge1_t_03_030 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;

function ge1_t_03_040 (TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     TOUT_DTE: string;
     TOUT_CLS_CD: string;
     MTR_CNT: Integer;
     ID: string;
     USER_DATE: string;
     MST_SAVE: string;
     GW_STEP: string;
     GW_DOCID: string;
     CHG_CNT: Integer;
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

function ge1_t_03_041 (
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     LINE_NO: string;
     GW_STEP: string;
     GW_DOCID: string): LongInt;

function MinMax_Dte_GEMTSTDT (MTR_CD,
     MTR_SUBCD,
     ASSET_CLS,
     DTE,
     GUBN: string): string;

implementation

uses DBT0,
     GECommon,
     GEFunc,
     GE4105T1
, uDM
, uMtrType, uMtrSql
, DebugPrint, uLoggerConst, uLogger;



function get_GEMDPOCT_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR: string): string;
var
     ADOQuery9: TADOQuery;
     lsNextSeq: string;
begin

     lsNextSeq := '1';
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          Close;
          SQL.Clear;
          SQL.Text := ' Select  isnull(Max(SEQ),0) + 1   nextSEQ  '
               + '   from  GEMDPOCT                        '
               + '  Where  TOUT_CLS = ''' + I_SLP_CLS + ''''
               + '    And  DEPT_CD = ''' + I_DEPT_CD + ''''
               + '    And  YR      = ''' + I_YR + '''';
          Open;
          if FieldByName ('nextSEQ').Value > 1 then
          begin
               lsNextSeq := FieldByName ('nextSEQ').Value;
               Close;
               SQL.Clear;
               SQL.Text := ' update GESSSNMT                         '
                    + '    set SEQ      = ' + lsNextSeq
                    + '  where SLP_CLS  = ''' + I_SLP_CLS + ''''
                    + '    and DEPT_CD  = ''' + I_DEPT_CD + ''''
                    + '    and YR       = ''' + I_YR + '''';
          end
          else if FieldByName ('nextSEQ').Value = 1 then
          begin
               Close;
               SQL.Clear;
               SQL.Text := ' insert into GESSSNMT(SLP_CLS,             '
                    + '                      DEPT_CD,             '
                    + '                      YR     ,             '
                    + '                      SEQ    )             '
                    + '              values (  ''' + I_SLP_CLS + ''''
                    + '                      , ''' + I_DEPT_CD + ''''
                    + '                      , ''' + I_YR + ''''
                    + '                      , 1                  '
                    + '                     )                     ';

          end;
          ExecSQL;
          Close;
     end;
     Result := lsNextSeq;
end;

function ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, REAL_QTY: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     //     IResult := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               if QTY = '' then
                    QTY := '0';
               if DMD_QTY = '' then
                    DMD_QTY := '0';
               if REAL_QTY = '' then
                    REAL_QTY := '0';

               Close;
               SQL.Clear;
               lsStep := '자산관리부불출명세  테이블[GEMDPODT] 생성 ';
               SQL.Text := ' insert into GEMDPODT(TOUT_CLS,          '
                    + '                        DEPT_CD,           '
                    + '                        YR,                '
                    + '                        SEQ,               '
                    + '                        LINE_NO,           '
                    + '                        ASSET_CLS,         '
                    + '                        MTR_CD,            '
                    + '                        MTR_SUBCD,         '
                    + '                        QTY,               '
                    + '                        REAL_STCK,         '
                    + '                        DMD_QTY)           '
                    + '      Values( ''' + TOUT_CLS + ''''
                    + '            , ''' + DEPT_CD + ''''
                    + '            , ''' + YR + ''''
                    + '            , ' + SEQ
                    + '            , ' + LINE_NO
                    + '            , ''' + ASSET_CLS + ''''
                    + '            , ''' + MTR_CD + ''''
                    + '            , ''' + MTR_SUBCD + ''''
                    + '            , ' + QTY
                    + '            , ' + REAL_QTY
                    + '            , ' + DMD_QTY
                    + '          )   ';
               //ShowMessage(Sql.Text);
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               //IResult := upd_GEMDPODT(ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, REAL_QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO);
               //if IResult <> 0 then
               //begin
               //     Result := 1;
               //end
               //else
               begin
                    Result := 0;
                    if lsStep <> '' then
                         lsStep := lsStep + ' 오류입니다' + #13#10;
                    Showmessage (lsStep + E.Message);
                    Exit;
               end;
          end;

     end;
     Result := 1;
end;

(*자산관리부불출명세  테이블 수정 *)

function upd_GEMDPODT (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, REAL_QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               if QTY = '' then
                    QTY := '0';
               if REAL_QTY = '' then
                    REAL_QTY := '0';
               if DMD_QTY = '' then
                    DMD_QTY := '0';

               Close;
               SQL.Clear;
               lsStep := '자산관리부불출명세  테이블[GEMDPODT] 수정 ';
               SQL.Text := ' update GEMDPODT                             '
                    + '   set                                        '
                    + '     ASSET_CLS       = ''' + ASSET_CLS + ''''
                    + '    ,MTR_CD          = ''' + MTR_CD + ''''
                    + '    ,MTR_SUBCD       = ''' + MTR_SUBCD + ''''
                    + '    ,QTY             = ' + QTY
                    + '    ,REAL_STCK        = ' + REAL_QTY
                    + '    ,DMD_QTY         = ' + DMD_QTY
                    + '  where TOUT_CLS     = ''' + TOUT_CLS + ''''
                    + '    and DEPT_CD      = ''' + DEPT_CD + ''''
                    + '    and YR           = ''' + YR + ''''
                    + '    and SEQ          = ' + SEQ
                    + '    and LINE_NO      = ' + LINE_NO;

               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT,
     TOUT_CLS_CD, EQUIP_MGTNO, IP_SEQ, ID, USER_DATE, GW_STEP, GW_DOCID: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               if MTR_CNT = '' then
                    MTR_CNT := '0';
               SQL.Clear;
               lsStep := '자산관리부 불출공통 테이블 등록';
               SQL.Text := ' insert into GEMDPOCT(  ' +
                    '          TOUT_CLS,                  ' +
                    '          DEPT_CD,                 ' +
                    '          YR,                      ' +
                    '          SEQ,                     ' +
                    '          RECE_DEPT_CD,          ' +
                    '          SUB_DOC_NO,              ' +
                    '          TOUT_DTE,              ' +
                    '          MTR_CNT,                 ' +
                    '          TOUT_CLS_CD,             ' +
                    '          EQUIP_MGTNO,             ' +
                    '          IP_SEQ,                  ' +
                    '          ID,                      ' +
                    '          USER_DATE,               ' +
                    '          GW_STEP,                 ' +
                    '          GW_DOCID)                ' +
                    '  values (              ' +
                    '          rtrim(''' + TOUT_CLS + '''),' +
                    '          rtrim(''' + DEPT_CD + '''),' +
                    '          rtrim(''' + YR + '''),     ' +
                    '          convert(integer, ''' + SEQ + '''),' +
                    '          rtrim(''' + RECE_DEPT_CD + '''),' +
                    '          rtrim(''' + SUB_DOC_NO + '''), ' +
                    '          rtrim(''' + TOUT_DTE + '''),    ' +
                    '          convert(integer, ''' + MTR_CNT + '''),' +
                    '          rtrim(''' + TOUT_CLS_CD + '''),      ' +
                    '          rtrim(''' + EQUIP_MGTNO + '''),' +
                    '          convert(integer, ''' + IP_SEQ + '''),' +
                    '          ''' + ID + ''',               ' +
                    '          ''' + USER_DATE + ''',        ' +
                    '          ''' + GW_STEP + ''',        ' +
                    '          ''' + GW_DOCID + ''')        ';
               //SHOWMESSAGE(SQL.Text);
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               //iResult := upd_GEMDPOCT(RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE,
               //                        TOUT_CLS, DEPT_CD, YR, SEQ);
               //if iResult <> 0 then
               //begin
               //     Result := 1;
               //end
               //else
               begin
                    Result := 0;
                    if lsStep <> '' then
                         lsStep := lsStep + ' 오류입니다' + #13#10;
                    Showmessage (lsStep + E.Message);
                    Exit;
               end;
          end;

     end;
     Result := 1;
end;

(*자산관리부불출공통  테이블 수정 *)

function upd_GEMDPOCT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOUT_CLS_CD,
     ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ, GW_STEP, GW_DOCID: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               if MTR_CNT = '' then
                    MTR_CNT := '0';

               Close;
               SQL.Clear;
               lsStep := '자산관리부불출공통  테이블[GEMDPOCT] 수정 ';
               SQL.Text := ' update GEMDPOCT                                                                    '
                    + '   set RECE_DEPT_CD       =  isnull(rtrim(''' + RECE_DEPT_CD + '''), RECE_DEPT_CD ) '
                    + '      ,SUB_DOC_NO         =  isnull(rtrim(''' + SUB_DOC_NO + '''), SUB_DOC_NO   ) '
                    + '      ,TOUT_DTE           =  isnull(rtrim(''' + TOUT_DTE + '''), TOUT_DTE     ) '
                    + '      ,MTR_CNT            =  ' + MTR_CNT
                    + '      ,TOUT_CLS_CD        =  isnull(rtrim(''' + TOUT_CLS_CD + '''), TOUT_CLS_CD  ) '
                    + '      ,ID                 =  isnull(rtrim(''' + ID + '''), ID           ) '
                    + '      ,USER_DATE          =  isnull(rtrim(''' + USER_DATE + '''), USER_DATE    ) '
                    + '      ,GW_STEP            =  isnull(rtrim(''' + GW_STEP + '''), USER_DATE    ) '
                    + '      ,GW_DOCID           =  isnull(rtrim(''' + GW_DOCID + '''), USER_DATE    ) '
                    + ' where TOUT_CLS           =  ''' + TOUT_CLS + ''''
                    + '   and DEPT_CD            =  ''' + DEPT_CD + ''''
                    + '   and YR                 =  ''' + YR + ''''
                    + '   and SEQ                =  ' + SEQ;
               LogWrite(TraceValue, 'SQL', 'upd_GEMDPOCT' + CRLF + SQLDebug(ADOQuery9));
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               lsStep := '자산관리부 불출공통 테이블 삭제';
               SQL.Text := ' delete GEMDPOCT ' +
                    ' WHERE TOUT_CLS = ''' + TOUT_CLS + '''' +
                    '   and DEPT_CD  =''' + DEPT_CD + '''' +
                    '   and YR       =''' + YR + ''' ' +
                    '   and   SEQ      = convert(integer,''' + SEQ + ''')';
               SQL.SaveToFile ('C:\deleteGEMDPOCT.SQL');
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          with ADOQuery9 do
          begin
               Close;
               SQL.Clear;
               SQL.Text := ' delete GEMDPODT ' +
                    ' WHERE TOUT_CLS = ''' + TOUT_CLS + '''' +
                    '   and DEPT_CD  = ''' + DEPT_CD + '''' +
                    '   and YR       = ''' + YR + ''' ' +
                    '   and   SEQ      = convert(integer,''' + SEQ + ''')';
               if LINE_NO <> '' then
                    SQL.Text := SQL.Text +
                         '   and   LINE_NO  = convert(integer,''' + LINE_NO + ''')';

               SQL.SaveToFile ('C:\deleteGEMDPODT.SQL');
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;

     end;
     Result := 1;
end;

function ge1_t_03_027 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     GW_STEP: string;
     GW_DOCID: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;

var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsNextSeq, lsEM_CLS_CD: string; //불출부서

begin
  Result := 0;

  lsEM_CLS_CD := '';
  try
    ADOQuery9 := TADOQuery.Create (Application);
    ADOQuery9.Connection := DM0.ADOConnection1;
    Result := begin_work (ADOQuery9);

    lsNextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR); //전표번호

    //lsNextSeq := get_GEMDPOCT_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR); //전표번호

    with ADOQuery9 do begin //불출공통
      Result := Ins_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, lsNextSeq
                           , RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE
                           , MTR_CNT, TOUT_CLS_CD, EQUIP_MGTNO, ''
                           , ID, USER_DATE, GW_STEP, GW_DOCID);
      if Result < 1 then begin
        Result := rollback_work (ADOQuery9);
        Result := 0;
        Exit;
      end;

      for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do //불출명세
      begin
        Result := Ins_GEMDPODT(TOUT_CLS, DEPT_CD, YR, lsNextSeq
                             , LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], DMD_QTY[liInx], '0');
        if Result < 1 then begin
          Result := rollback_work (ADOQuery9);
          Result := 0;
          Exit;
        end;
      end;

      if Trim (DMD_CLS) <> '' then begin
        //청구내역에 불출완료여부 설정 --2005-01-10
        Result := set_TOUT_END_CD (DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
                    Close;
                    SQL.Clear;
                    SQL.Text :=
                           'SELECT EM_CLS_CD'
                         + '  FROM GEREQCMT'
                         + ' WHERE DMD_CLS    = ''' + DMD_CLS + ''''
                         + '   and DEPT_CD    = ''' + DMD_DEPT + ''''
                         + '   and YR         = ''' + DMD_YR + ''''
                         + '   and SEQ        =   ' + DMD_SEQ;
                    Open;
                    if RecordCount > 0 then
                         lsEM_CLS_CD := FieldByName ('EM_CLS_CD').AsString;
               end;

               if ((lsEM_CLS_CD = 'A') or (lsEM_CLS_CD = 'B') or (lsEM_CLS_CD = '')) then
               begin
                    (*일반청구, 응급청구, 기타 불출에 의한 처리일경우
                      청구부서의 사용부서 입고정보를 생성해야 한다.      *)
                    Result := crt_GEUSDICT (ADOQuery9, TOUT_CLS, DEPT_CD, YR, lsNextSeq, TOUT_DTE, RECE_DEPT_CD);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);

     Result := 1;
     Result := StrToInt (lsNextSeq);
end;

function ge1_t_03_028 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     GW_STEP: string;
     GW_DOCID: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     lsEM_CLS_CD: string;

     liInx: Integer;
begin
     Result := 0;

     lsEM_CLS_CD := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin

               Result := upd_GEMDPOCT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE,
                    TOUT_CLS, DEPT_CD, YR, SEQ, GW_STEP, GW_DOCID);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    if StateFlag[liInx] = 'I' then
                    begin
                         Result := Ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx],
                              MTR_SUBCD[liInx], QTY[liInx], DMD_QTY[liInx], '0');
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end
                    else
                    begin
                         Result := upd_GEMDPODT (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx],
                              '0', DMD_QTY[liInx], TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end;
               end; // for end

               if Trim (DMD_CLS) <> '' then
               begin
                    //청구내역에 불출완료여부 설정 --2005-01-10
                    Result := set_TOUT_END_CD (DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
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
                         lsEM_CLS_CD := FieldByName ('EM_CLS_CD').AsString;
               end;

               if ((lsEM_CLS_CD = 'A') or (lsEM_CLS_CD = 'B') or (lsEM_CLS_CD = '')) then
               begin
                    (*일반청구, 응급청구, 기타 불출에 의한 처리일경우
                      청구부서의 사용부서 입고정보를 생성해야 한다.          *)
                    Result := crt_GEUSDICT (ADOQuery9, TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_03_029 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsEM_CLS_CD: string;
begin
     Result := 0;

     lsEM_CLS_CD := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);

          with ADOQuery9 do
          begin
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;

                    if MTR_CNT = '' then
                         MTR_CNT := '0';
                    SQL.Clear;
                    SQL.Text := ' update GEMDPOCT set    ' +
                         '  MTR_CNT  = isnull(convert(integer, ''' + inttostr (strtoint (MTR_CNT) - 1) + '''), 0), ' +
                         '  ID       = ''' + ID + ''', ' +
                         '    USER_DATE = ''' + USER_DATE + '''' +
                         ' where TOUT_CLS = ''' + TOUT_CLS + '''' +
                         '       and DEPT_CD  = ''' + DEPT_CD + '''' +
                         '   and YR       = ''' + YR + '''' +
                         '   and SEQ      = convert(float, ''' + SEQ + ''')   ';
                    ExecSQL;
               end;

               if Trim (DMD_CLS) <> '' then
               begin
                    //청구내역에 불출완료여부 설정 --2005-01-10
                    Result := set_TOUT_END_CD (DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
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
                         lsEM_CLS_CD := FieldByName ('EM_CLS_CD').AsString;
               end;

               if ((lsEM_CLS_CD = 'A') or (lsEM_CLS_CD = 'B') or (lsEM_CLS_CD = '')) then
               begin
                    (*일반청구, 응급청구, 기타 불출에 의한 처리일경우
                      청구부서의 사용부서 입고정보를 생성해야 한다.          *)
                    Result := crt_GEUSDICT (ADOQuery9, TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_03_030 (ROW_CNT: string;
     DMD_CLS: string;
     DMD_DEPT: string;
     DMD_YR: string;
     DMD_SEQ: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     QTY: Variant;
     QTY_MINUS: Variant;
     DMD_QTY: Variant;
     StateFlag: Variant;
     ACCT_CD: Variant): LongInt;

var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsEM_CLS_CD: string;
begin
     Result := 0;

     lsEM_CLS_CD := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
               Result := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               if Trim (DMD_CLS) <> '' then
               begin
                    //청구내역에 불출완료여부 설정 --2005-01-10
                    Result := set_TOUT_END_CD (DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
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
                         lsEM_CLS_CD := FieldByName ('EM_CLS_CD').AsString;
               end;

               if ((lsEM_CLS_CD = 'A') or (lsEM_CLS_CD = 'B') or (lsEM_CLS_CD = '')) then
               begin
                    (*일반청구, 응급청구, 기타 불출에 의한 처리일경우
                      청구부서의 사용부서 입고정보를 생성해야 한다.          *)
                    Result := crt_GEUSDICT (ADOQuery9, TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD);
                    if Result <> 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

(****************************************************************************
 청구명세의 물품별로 불출명세와 비교하여
            물품청구량  > 불출총량 이면 불출미완료임.
  ***************************************************************************)

function set_TOUT_END_CD (DMD_CLS, DMD_DEPT, DMD_YR, DMD_SEQ: string): Integer;
var
     ADOQuery9: TADOQuery;
     lsStep: string;
     lsSUB_DOC_NO: string;

begin
     Result := 0;
     lsStep := '';
     lsSUB_DOC_NO := DMD_CLS + ConCatDept (DMD_DEPT) + DMD_YR + DMD_SEQ;
     try

          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          ADOquery9.LockType := ltBatchOptimistic;
          with ADOQuery9 do
          begin
               SQL.Clear;
               lsStep := '청구명세테이블[GEREQDET] 불출누계수량 수정';
               SQL.Text := ' update GEREQDET                                                                        '
                    + '    set TOUT_ACCU_QTY = (select isnull(sum(QTY),0)                                      '
                    + '                           from GEMDPODT A                                              '
                    + '                          where exists ( select ''Y''                                   '
                    + '                                           from GEMDPOCT B                              '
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
                    + '                            when isnull(TOUT_SUM_QTY,0) = 0             then null      '
                    + '                            else ''N'' end)                                             '
                    {
          // 청구데이터에는 영향을 미치지 않는다.
          // 기안부서 결재 완료상태인 기존값을 유지한다..
          // 불출이 삭제되면 다시 불출을 등록해야하기 때문에...
                      // 불출데이터 삭제시 청구데이터에 그룹웨어 진행단계 설정을 변경한다.
                   + '    , GW_STEP = (case when isnull(TOUT_SUM_QTY,0) = TOT_DEMND_QTY then GW_STEP     '
                      + '                            when isnull(TOUT_SUM_QTY,0) > TOT_DEMND_QTY then GW_STEP     '
                      + '                            when isnull(TOUT_SUM_QTY,0) = 0             then ''0''      '
                      + '                            else GW_STEP end)                                             '
                      + '    , GW_DOCID = (case when isnull(TOUT_SUM_QTY,0) = TOT_DEMND_QTY then GW_DOCID     '
                      + '                            when isnull(TOUT_SUM_QTY,0) > TOT_DEMND_QTY then GW_DOCID     '
                      + '                            when isnull(TOUT_SUM_QTY,0) = 0             then NULL      '
                      + '                            else GW_DOCID end)                                             '
          }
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
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := 1;
end;

(****************************************************************************
  불출시 사용부서 입고자동 생성 작업
  ***************************************************************************)

function crt_GEUSDICT (ADOQuery9: TADOQuery; TOUT_CLS, DEPT_CD, YR, SEQ, TOUT_DTE, RECE_DEPT_CD: string): Integer;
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

     lsSUB_DOC_NO := TOUT_CLS + concatDept (DEPT_CD) + YR + SEQ;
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
                    lsPUTIN_CLS := FieldByName ('PUTIN_CLS').AsString;
                    lsPUTIN_DEPT := FieldByName ('DEPT_CD').AsString;
                    lsPUTIN_YR := FieldByName ('YR').AsString;
                    lsPUTIN_SEQ := IntTostr (FieldByName ('SEQ').AsInteger);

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
                         + '   from GEMDPODT A                                              '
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
                         if StrToIntDef (lsPUTIN_SEQ, 0) = 0 then
                         begin
                              lsPUTIN_SEQ := get_nextSEQ (lsPUTIN_CLS, lsPUTIN_DEPT, lsPUTIN_YR);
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
                              + '              from GEMDPOCT                            '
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
                              + '                     ,QTY  )                                           '
                              + '           select   rtrim(''' + lsPUTIN_CLS + ''')                     '
                              + '                  , rtrim(''' + lsPUTIN_DEPT + ''')                     '
                              + '                  , rtrim(''' + lsPUTIN_YR + ''')                     '
                              + '                  ,         ' + lsPUTIN_SEQ
                              + '                  , A.LINE_NO                                            '
                              + '                  , A.ASSET_CLS                                          '
                              + '                  , A.MTR_CD                                             '
                              + '                  , A.MTR_SUBCD                                          '
                              + '                  , A.QTY * isnull(B.USE_CONV_QTY,1)                     '
                              + '             from GEMDPODT  A , GEMDPSRT B                               '
                              + '           where A.TOUT_CLS = ''' + TOUT_CLS + ''''
                              + '             and A.DEPT_CD  = ''' + DEPT_CD + ''''
                              + '             and A.YR       = ''' + YR + ''''
                              + '             and A.SEQ      = ' + SEQ
                              + '             and B.ASSET_CLS = A.ASSET_CLS                               '
                              + '             and B.MTR_CD    = A.MTR_CD                                  '
                              + '             and B.MTR_SUBCD = A.MTR_SUBCD                               '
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
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := 1;
end;

// GUBN <> '' : Max

function MinMax_Dte_GEMTSTDT (MTR_CD,
     MTR_SUBCD,
     ASSET_CLS,
     DTE,
     GUBN: string): string;
var
     ADOQuery00: TADOQuery;
     iResult: string;
begin
     iResult := '';
     ADOQuery00 := TADOQuery.Create (Application);
     ADOQuery00.Connection := DM0.ADOConnection1;
     with ADOQuery00 do
     begin
          Sql.Clear;
          Sql.Add ('SELECT MAX(DTE) DTE FROM GEMTSTDT');
          Sql.Add ('WHERE MTR_CD = ''' + Trim (MTR_CD) + ''' ');
          Sql.Add ('  AND MTR_SUBCD = ''' + Trim (MTR_SUBCD) + ''' ');
          Sql.Add ('  AND ASSET_CLS = ''' + Trim (ASSET_CLS) + ''' ');
          if Trim (GUBN) <> '' then
          begin
               Sql.Add ('  AND DTE < ''' + Trim (DTE) + ''' ');
          end;
          Open;
          if (Fields[0].AsString) = '' then
               iResult := '9999-99-99'
          else
               iResult := Trim (Fields[0].AsString);
     end;
     Result := iResult;
end;

function ge1_t_03_040 (
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     TOUT_DTE: string;
     TOUT_CLS_CD: string;
     MTR_CNT: Integer;
     ID: string;
     USER_DATE: string;
     MST_SAVE: string;
     GW_STEP: string;
     GW_DOCID: string;
     CHG_CNT: Integer;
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
const
    qry_S00 = 'SELECT * FROM gedt';
    qry_IC0 =
          'INSERT INTO GEMDPOCT('
 + CRLF + '          TOUT_CLS, DEPT_CD, YR, SEQ'
 + CRLF + '        , RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE'
 + CRLF + '        , MTR_CNT, TOUT_CLS_CD, EQUIP_MGTNO, IP_SEQ'
 + CRLF + '        , ID, USER_DATE, GW_STEP, GW_DOCID)'
 + CRLF + ' VALUES('
 + CRLF + '        :CLS, :DEPT_CD, :YR, Convert(Integer, :SEQ)'
 + CRLF + '      , rTrim(:RECE_DEPT_CD), rTrim(:SUB_DOC_NO), rTrim(:TOUT_DTE)'
 + CRLF + '      , Convert(Integer, :MTR_CNT), rTrim(:TOUT_CLS_CD), rTrim(:EQUIP_MGTNO), Convert(Integer, :IP_SEQ)'
 + CRLF + '      , :ID, :USER_DATE, :GW_STEP, :GW_DOCID)';

    qry_UC0 =
          'UPDATE GEMDPOCT SET'
 + CRLF + '          RECE_DEPT_CD = IsNull(rTrim(:RECE_DEPT_CD), RECE_DEPT_CD), SUB_DOC_NO = IsNull(rTrim(:SUB_DOC_NO), SUB_DOC_NO), TOUT_DTE = IsNull(rTrim(:TOUT_DTE), TOUT_DTE)'
 + CRLF + '        , MTR_CNT = IsNull(Convert(Integer, rTrim(:MTR_CNT)), MTR_CNT), TOUT_CLS_CD = IsNull(rTrim(:TOUT_CLS_CD), TOUT_CLS_CD), ID = IsNull(rTrim(:ID), ID)'
 + CRLF + '        , USER_DATE = IsNull(rTrim(:USER_DATE), USER_DATE), GW_STEP = IsNull(rTrim(:GW_STEP), GW_STEP), GW_DOCID = IsNull(rTrim(:GW_DOCID), GW_DOCID)'
 + CRLF + '  WHERE TOUT_CLS = :CLS AND DEPT_CD = :DEPT_CD AND YR = :YR AND SEQ = Convert(Integer, :SEQ)';

    qry_DC0 =
          'DELETE FROM GEMDPOCT'
 + CRLF + '  WHERE TOUT_CLS = :CLS AND DEPT_CD = :DEPT_CD AND YR = :YR AND SEQ = Convert(Integer, :SEQ)';

    qry_ID0 =
          'INSERT INTO GEMDPODT('
 + CRLF + '          TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO'
 + CRLF + '        , ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, REAL_STCK, DMD_QTY)'
 + CRLF + ' VALUES('
 + CRLF + '        :CLS, :DEPT_CD, :YR, Convert(Integer, :SEQ), Convert(Integer, :LINE_NO)'
 + CRLF + '      , :ASSET_CLS, :MTR_CD, :MTR_SUBCD, Convert(numeric(12,2), :QTY), Convert(numeric(12,2), :REAL_QTY), Convert(numeric(12,2), :DMD_QTY))';

    qry_UD0 =
          'UPDATE GEMDPODT SET'
 + CRLF + '          ASSET_CLS = IsNull(rTrim(:ASSET_CLS), ASSET_CLS), MTR_CD = IsNull(rTrim(:MTR_CD), MTR_CD), MTR_SUBCD = IsNull(rTrim(:MTR_SUBCD), MTR_SUBCD)'
 + CRLF + '        , QTY = Convert(numeric(12,2), :QTY), REAL_STCK = Convert(numeric(12,2), :REAL_QTY), DMD_QTY = Convert(numeric(12,2), :DMD_QTY)'
 + CRLF + '  WHERE TOUT_CLS = :CLS AND DEPT_CD = :DEPT_CD AND YR = :YR'
 + CRLF + '    AND SEQ = Convert(Integer, :SEQ) AND LINE_NO = Convert(Integer, :LINE_NO)';

    qry_DD0 =
          'DELETE FROM GEMDPODT'
 + CRLF + '  WHERE TOUT_CLS = :CLS AND DEPT_CD = :DEPT_CD AND YR = :YR'
 + CRLF + '    AND SEQ = Convert(Integer, :SEQ) AND LINE_NO = Convert(Integer, IsNull(rTrim(:LINE_NO), Convert(Varchar(10), LINE_NO)))';

var
  liInx: Integer;
  lsNextSEQ: string;
  FROM_DTE, TO_DTE: string;
begin
  Result    := 0;
  FROM_DTE  := '';
  TO_DTE    := '';
  DM.sybdb.StartTransaction();
  try
    if SEQ = '0' then lsNextSEQ := IntToStr(GetNextSEQ(TOUT_CLS, DEPT_CD, YR)) else
                      lsNextSEQ := SEQ;
    if MST_SAVE = 'D' then begin
      DM.syb.SQL.Text := qry_DD0;
      DM.syb.ParamByName('CLS'            ).AsString   := TOUT_CLS;
      DM.syb.ParamByName('DEPT_CD'        ).AsString   := DEPT_CD;
      DM.syb.ParamByName('YR'             ).AsString   := YR;
      DM.syb.ParamByName('SEQ'            ).AsString   := lsNextSEQ;
      DM.syb.ParamByName('LINE_NO'        ).AsString   := '';
      LogWrite(TraceValue, 'SQL', 'ge1_t_03_040 : qry_?D0' + CRLF + SQLDebug(DM.syb));
      DM.syb.ExecSQL();

      DM.syb.SQL.Text := qry_DC0;
      DM.syb.ParamByName('CLS'            ).AsString   := TOUT_CLS;
      DM.syb.ParamByName('DEPT_CD'        ).AsString   := DEPT_CD;
      DM.syb.ParamByName('YR'             ).AsString   := YR;
      DM.syb.ParamByName('SEQ'            ).AsString   := lsNextSEQ;
      LogWrite(TraceValue, 'SQL', 'ge1_t_03_040 : qry_?D0' + CRLF + SQLDebug(DM.syb));
      DM.syb.ExecSQL();
    end else
    if (MST_SAVE = 'I') or (MST_SAVE = 'E') then begin
      if MST_SAVE = 'I' then begin
        DM.syb.SQL.Text := qry_IC0;
        DM.syb.ParamByName('EQUIP_MGTNO'    ).AsString   := '';
        DM.syb.ParamByName('IP_SEQ'         ).AsString   := '';
      end else
      if MST_SAVE = 'E' then begin
        DM.syb.SQL.Text := qry_UC0;
      end;
      DM.syb.ParamByName('CLS'            ).AsString   := TOUT_CLS;
      DM.syb.ParamByName('DEPT_CD'        ).AsString   := DEPT_CD;
      DM.syb.ParamByName('YR'             ).AsString   := YR;
      DM.syb.ParamByName('SEQ'            ).AsString   := lsNextSEQ;
      DM.syb.ParamByName('RECE_DEPT_CD'   ).AsString   := DEPT_CD;
      DM.syb.ParamByName('SUB_DOC_NO'     ).AsString   := '';
      DM.syb.ParamByName('TOUT_DTE'       ).AsString   := TOUT_DTE;
      DM.syb.ParamByName('MTR_CNT'        ).AsString   := IntToStr(MTR_CNT);
      DM.syb.ParamByName('TOUT_CLS_CD'    ).AsString   := TOUT_CLS_CD;
      DM.syb.ParamByName('ID'             ).AsString   := ID;
      DM.syb.ParamByName('USER_DATE'      ).AsString   := USER_DATE;
      DM.syb.ParamByName('GW_STEP'        ).AsString   := GW_STEP;
      DM.syb.ParamByName('GW_DOCID'       ).AsString   := GW_DOCID;
      LogWrite(TraceValue, 'SQL', 'ge1_t_03_040 : qry_?C0' + CRLF + SQLDebug(DM.syb));
      DM.syb.ExecSQL();

      //DM.syb.SQL.Text := qry_DD0;
      //DM.syb.ParamByName('CLS'            ).AsString   := TOUT_CLS;
      //DM.syb.ParamByName('DEPT_CD'        ).AsString   := DEPT_CD;
      //DM.syb.ParamByName('YR'             ).AsString   := YR;
      //DM.syb.ParamByName('SEQ'            ).AsString   := lsNextSEQ;
      //DM.syb.ParamByName('LINE_NO'        ).AsString   := '';
      //LogWrite(TraceValue, 'SQL', 'ge1_t_03_040 : qry_?D0' + CRLF + SQLDebug(DM.syb));
      //DM.syb.ExecSQL();
      //liInx := 1;
      //
      //DM.syb1.SQL.Text := qry_S00;
      //DM.syb1.Open();
      //
      //DM.syb.SQL.Text := qry_ID0;
      //DM.syb.ParamByName('CLS'            ).AsString   := TOUT_CLS;
      //DM.syb.ParamByName('DEPT_CD'        ).AsString   := DEPT_CD;
      //DM.syb.ParamByName('YR'             ).AsString   := YR;
      //DM.syb.ParamByName('SEQ'            ).AsString   := lsNextSEQ;
      //while Not (DM.syb1.Eof) do begin
      //  DM.syb.ParamByName('LINE_NO'        ).AsString   := IntToStr(liInx);
      //  DM.syb.ParamByName('ASSET_CLS'      ).AsString   := DM.syb1.FieldByName('ASSET_CLS'     ).AsString;
      //  DM.syb.ParamByName('MTR_CD'         ).AsString   := DM.syb1.FieldByName('MTR_CD'     ).AsString;
      //  DM.syb.ParamByName('MTR_SUBCD'      ).AsString   := DM.syb1.FieldByName('MTR_SUBCD'     ).AsString;
      //  DM.syb.ParamByName('QTY'            ).AsString   := DM.syb1.FieldByName('QTY'     ).AsString;
      //  DM.syb.ParamByName('REAL_QTY'       ).AsString   := DM.syb1.FieldByName('REAL_STCK'     ).AsString;
      //  DM.syb.ParamByName('DMD_QTY'        ).AsString   := DM.syb1.FieldByName('DMD_QTY'     ).AsString;
      //  LogWrite(TraceValue, 'SQL', 'ge1_t_03_040 : qry_?D0' + CRLF + SQLDebug(DM.syb));
      //  DM.syb.ExecSQL();
      //  Inc(liInx);
      //  DM.syb1.Next();
      //end;
      for liInx := 0 to CHG_CNT - 1 do begin
        if STATE_FLG[liInx] = 'I' then begin
          DM.syb.SQL.Text := qry_ID0;
          DM.syb.ParamByName('CLS'            ).AsString   := TOUT_CLS;
          DM.syb.ParamByName('DEPT_CD'        ).AsString   := DEPT_CD;
          DM.syb.ParamByName('YR'             ).AsString   := YR;
          DM.syb.ParamByName('SEQ'            ).AsString   := lsNextSEQ;
          DM.syb.ParamByName('LINE_NO'        ).AsString   := LINE_NO[liInx];
      
          DM.syb.ParamByName('ASSET_CLS'      ).AsString   := ASSET_CLS[liInx];
          DM.syb.ParamByName('MTR_CD'         ).AsString   := MTR_CD[liInx];
          DM.syb.ParamByName('MTR_SUBCD'      ).AsString   := MTR_SUBCD[liInx];
          DM.syb.ParamByName('QTY'            ).AsString   := QTY[liInx];
          DM.syb.ParamByName('REAL_QTY'       ).AsString   := REAL_QTY[liInx];
          DM.syb.ParamByName('DMD_QTY'        ).AsString   := DMD_QTY[liInx];
      
        LogWrite(TraceValue, 'SQL', 'ge1_t_03_040 : qry_?D0' + CRLF + SQLDebug(DM.syb));
        DM.syb.ExecSQL();
        end else
        if STATE_FLG[liInx] = 'E' then begin
          DM.syb.SQL.Text := qry_UD0;
          DM.syb.ParamByName('CLS'            ).AsString   := TOUT_CLS;
          DM.syb.ParamByName('DEPT_CD'        ).AsString   := DEPT_CD;
          DM.syb.ParamByName('YR'             ).AsString   := YR;
          DM.syb.ParamByName('SEQ'            ).AsString   := lsNextSEQ;
          DM.syb.ParamByName('LINE_NO'        ).AsString   := LINE_NO[liInx];
      
          DM.syb.ParamByName('ASSET_CLS'      ).AsString   := ASSET_CLS[liInx];
          DM.syb.ParamByName('MTR_CD'         ).AsString   := MTR_CD[liInx];
          DM.syb.ParamByName('MTR_SUBCD'      ).AsString   := MTR_SUBCD[liInx];
          DM.syb.ParamByName('QTY'            ).AsString   := QTY[liInx];
          DM.syb.ParamByName('REAL_QTY'       ).AsString   := REAL_QTY[liInx];
          DM.syb.ParamByName('DMD_QTY'        ).AsString   := DMD_QTY[liInx];
      
        LogWrite(TraceValue, 'SQL', 'ge1_t_03_040 : qry_?D0' + CRLF + SQLDebug(DM.syb));
        DM.syb.ExecSQL();
        end;
      
      end;
    end;
    DM.sybdb.Commit();
  except
    on E: Exception do begin
      DM.sybdb.Rollback();
      Result := 0;
      ShowMessage (E.Message);
      Exit;
    end;
  end;
  Result := 1;
  Result := StrToInt (lsNextSEQ);


//  try
//    ADOQuery9 := TADOQuery.Create (Application);
//    ADOQuery9.Connection := DM0.ADOConnection1;
//    Result := begin_work (ADOQuery9);
//
//          with ADOQuery9 do
//          begin
//               if SEQ = '0' then
//                    lsNextSEQ := get_nextSEQ (TOUT_CLS, DEPT_CD, YR)
//               else
//                    lsNextSEQ := SEQ;
//
//               if MST_SAVE = 'I' then
//               begin
//                    //자산관리부 불출공통
//                    Result := ins_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, lsNextSEQ, DEPT_CD, '',
//                         TOUT_DTE, IntToStr (MTR_CNT), TOUT_CLS_CD, '', '', ID, USER_DATE, GW_STEP, GW_DOCID);
//
//                    if Result < 1 then
//                    begin
//                         Result := rollback_work (ADOQuery9);
//                         Result := 0;
//                         Exit;
//                    end;
//               end
//               else if MST_SAVE = 'E' then
//               begin
//                    //자산관리부 불출공통
//                    Result := upd_GEMDPOCT (DEPT_CD, '', TOUT_DTE, IntToStr (MTR_CNT), TOUT_CLS_CD, ID, USER_DATE,
//                         TOUT_CLS, DEPT_CD, YR, lsNextSEQ, GW_STEP, GW_DOCID);
//                    if Result < 1 then
//                    begin
//                         Result := rollback_work (ADOQuery9);
//                         Result := 0;
//                         Exit;
//                    end;
//               end
//               else if MST_SAVE = 'D' then
//               begin
//                    Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, lsNextSEQ, '');
//                    if Result < 1 then
//                    begin
//                         Result := rollback_work (ADOQuery9);
//                         Result := 0;
//                         Exit;
//                    end;
//                    Result := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, lsNextSEQ);
//                    if Result < 1 then
//                    begin
//                         Result := rollback_work (ADOQuery9);
//                         Result := 0;
//                         Exit;
//                    end;
//               end;
//
//               // 공통처리 끝 ------------------------------------------
//
//               for liInx := 0 to CHG_CNT - 1 do
//               begin
//                    if MST_SAVE <> 'D' then
//                    begin
//                         FROM_DTE := Copy (TOUT_DTE, 1, 8) + '01';
//                         TO_DTE := MinMax_Dte_GEMTSTDT (MTR_CD[liInx], MTR_SUBCD[liInx], ASSET_CLS[liInx], TOUT_DTE, '');
//                         //TO_DTE :=  MinMax_Dte_GEMTSTDT(MTR_CD[liInx], MTR_SUBCD[liInx],ASSET_CLS[liInx],TOUT_DTE,'');
//                         if STATE_FLG[liInx] = 'I' then
//                         begin
//                              // 사용부서불출명세(GEUSDODT)처리 (추가, 수정, 삭제)
//                              Result := ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, lsNextSEQ, LINE_NO[liInx], ASSET_CLS[liInx],
//                                   MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], DMD_QTY[liInx], REAL_QTY[liInx]);
//                              if Result < 1 then
//                              begin
//                                   Result := rollback_work (ADOQuery9);
//                                   Result := 0;
//                                   Exit;
//                              end;
//                         end
//                         else if STATE_FLG[liInx] = 'E' then
//                         begin
//                              Result := upd_GEMDPODT (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx],
//                                   REAL_QTY[liInx], DMD_QTY[liInx], TOUT_CLS, DEPT_CD, YR, lsNextSEQ, LINE_NO[liInx]);
//                              if Result < 1 then
//                              begin
//                                   Result := rollback_work (ADOQuery9);
//                                   Result := 0;
//                                   Exit;
//                              end;
//                         end;
//                    end
//                    else
//                    begin
//                         //FROM_DTE := MinMax_Dte_GEMTSTDT(MTR_CD[liInx], MTR_SUBCD[liInx],ASSET_CLS[liInx],TOUT_DTE,'M');
//                         //TO_DTE :=  MinMax_Dte_GEMTSTDT(MTR_CD[liInx], MTR_SUBCD[liInx],ASSET_CLS[liInx],TOUT_DTE,'');
//                         FROM_DTE := Copy (TOUT_DTE, 1, 8) + '01';
//                         TO_DTE := MinMax_Dte_GEMTSTDT (MTR_CD[liInx], MTR_SUBCD[liInx], ASSET_CLS[liInx], TOUT_DTE, '');
//                    end;
//               end; // for end
//          end; // ADOQUERY9
//     except
//          on E: Exception do
//          begin
//               Result := rollback_work (ADOQuery9);
//               Result := 0;
//               ShowMessage (E.Message);
//               Exit;
//          end;
//     end; // try end
//  Result := commit_work (ADOQuery9);
//  Result := 1;
//  Result := StrToInt (lsNextSEQ);
end;

function ge1_t_03_041 (
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     MTR_CNT: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     LINE_NO: string;
     GW_STEP: string;
     GW_DOCID: string): LongInt;
var
     ADOQuery9: TADOQuery;
     liInx: Integer;
     lsStep: string;
begin
     Result := 0;
     lsStep := '';

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Exit;
               end;

               Result := upd_GEMDPOCT ('', '', TOUT_DTE, MTR_CNT, TOUT_CLS_CD, ID, USER_DATE,
                    TOUT_CLS, DEPT_CD, YR, SEQ, GW_STEP, GW_DOCID);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;
end;

end.
