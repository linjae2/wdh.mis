unit ge2_t_08_c;

interface

uses SysUtils,
     Windows,
     Messages,
     Classes,
     Controls,
     Forms,
     ADODB,
     Dialogs;


function ge2_t_08_018 (PUTIN_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     PUTIN_DTE: string;
     SUBJECT_NO: string;
     MstSave: string;
     ID: string;
     USER_DATE: string;
     MSTCNT: string;
     COUNT: string;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     LINE_NO: Variant;
     MGT_DEPT: Variant;
     oldQTY: Variant;
     QTY: Variant;
     StateFlg: Variant): LongInt;
function ge2_t_08_019 (TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     TOUT_CLS_CD: string;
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
     STATE_FLG: Variant): LongInt;

implementation
uses DBT0,GeFunc,
     GECommon;


function ge2_t_08_018 (PUTIN_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     PUTIN_DTE: string;
     SUBJECT_NO: string;
     MstSave: string;
     ID: string;
     USER_DATE: string;
     MSTCNT: string;
     COUNT: string;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     LINE_NO: Variant;
     MGT_DEPT: Variant;
     oldQTY: Variant;
     QTY: Variant;
     StateFlg: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     liInx: Integer;
     lsNextSeq: string;
     lsStep: string;

begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          if StrToIntDef (SEQ, 0) = 0 then
          begin
               lsStep := '사용부서 입고전표번호 생성 ';
               lsNextSeq := get_nextSEQ (PUTIN_CLS, DEPT_CD, YR); (*새로운 전표번호 생성*)
               if lsNextSeq = '0' then
               begin
                    llRc := rollback_work (ADOQuery9);
                    llRc := 0;
                    Exit;
               end;
          end
          else
               lsNextSeq := SEQ;

          if (StrToIntDef (MSTCNT, 0) = 1) and (StateFlg[0] = 'D') then
               MstSave := 'D'; //LCN
          with ADOQuery9 do
          begin
               SQL.Clear;
               if MstSave = 'I' then
               begin
                    lsStep := '사용부서 입고공통 [GEUSDICT] 생성 ';
                    SQL.Text := ' insert into GEUSDICT(PUTIN_CLS,                     '
                         + '                      DEPT_CD,                       '
                         + '                      YR,                            '
                         + '                      SEQ,                           '
                         + '                      PUTIN_DTE,                     '
                         + '                      MTR_CNT,                       '
                         + '                      SUBJECT_NO,                    '
                         + '                      ID,                            '
                         + '                      USER_DATE)                     '
                         + '               values( rtrim(''' + PUTIN_CLS + ''') '
                         + '                     , rtrim(''' + DEPT_CD + ''') '
                         + '                     , rtrim(''' + YR + ''') '
                         + '                     , ' + lsNextSeq
                         + '                     , rtrim(''' + PUTIN_DTE + ''') '
                         + '                     , ' + MSTCNT
                         + '                     , rtrim(''' + SUBJECT_NO + ''') '
                         + '                     , rtrim(''' + ID + ''') '
                         + '                     , rtrim(''' + USER_DATE + ''') ) ';
                    EXECSQL;
               end
               else if MstSave = 'E' then
               begin
                    lsStep := '사용부서 입고공통 [GEUSDICT] 수정 ';
                    SQL.Text := ' update  GEUSDICT                               '
                         + '    set  MTR_CNT        = ' + MSTCNT
                         + '        ,SUBJECT_NO     = ''' + SUBJECT_NO + ''''
                         + '  where  PUTIN_CLS      = ''' + PUTIN_CLS + ''''
                         + '    and  DEPT_CD        = ''' + DEPT_CD + ''''
                         + '    and  YR             = ''' + YR + ''''
                         + '    and  SEQ            = ' + SEQ;
                    EXECSQL;
               end;

               for liInx := 0 to StrToIntDef (COUNT, 0) - 1 do
               begin
                    SQL.Clear;
                    if StateFlg[liInx] = 'I' then
                    begin
                         lsStep := '사용부서 입고명세 [GEUSDIDT] 생성 ';
                         SQL.Text := ' insert into GEUSDIDT(PUTIN_CLS,  '
                              + '                      DEPT_CD,    '
                              + '                      YR,         '
                              + '                      SEQ,        '
                              + '                      LINE_NO,    '
                              + '                      ASSET_CLS,  '
                              + '                      MTR_CD,     '
                              + '                      MTR_SUBCD,  '
                              + '                      QTY,        '
                              + '                      DMD_QTY)    '
                              + '            values(   rtrim(''' + PUTIN_CLS + ''')'
                              + '                    , rtrim(''' + DEPT_CD + ''')'
                              + '                    , rtrim(''' + YR + ''')'
                              + '                    , ' + lsNextSeq
                              + '                    , ' + LINE_NO[liInx]
                              + '                    , rtrim(''' + ASSET_CLS[liInx] + ''')'
                              + '                    , rtrim(''' + MTR_CD[liInx] + ''')'
                              + '                    , rtrim(''' + MTR_SUBCD[liInx] + ''')'
                              + '                    , ' + QTY[liInx]
                              + '                    , 0   )';
                    end
                    else if StateFlg[liInx] = 'E' then
                    begin
                         lsStep := '사용부서 입고명세 [GEUSDIDT] 수정 ';
                         SQL.Text := ' update  GEUSDIDT                                '
                              + '   set  QTY       = ' + QTY[liInx]
                              + ' where  PUTIN_CLS = rtrim(''' + PUTIN_CLS + ''')'
                              + '   and  DEPT_CD   = rtrim(''' + DEPT_CD + ''')'
                              + '   and  YR        = rtrim(''' + YR + ''')'
                              + '   and  SEQ       = ' + SEQ
                              + '   and  ASSET_CLS = rtrim(''' + ASSET_CLS[liInx] + ''')'
                              + '   and  MTR_CD    = rtrim(''' + MTR_CD[liInx] + ''')'
                              + '   and  MTR_SUBCD = rtrim(''' + MTR_SUBCD[liInx] + ''')';
                    end
                    else if StateFlg[liInx] = 'D' then
                    begin
                         lsStep := '사용부서 입고명세 [GEUSDIDT] 삭제 ';
                         SQL.Text := ' delete                                         '
                              + '  from GEUSDIDT                                  '
                              + ' where  PUTIN_CLS = rtrim(''' + PUTIN_CLS + ''')'
                              + '   and  DEPT_CD   = rtrim(''' + DEPT_CD + ''')'
                              + '   and  YR        = rtrim(''' + YR + ''')'
                              + '   and  SEQ       = ' + SEQ
                              + '   and  ASSET_CLS = rtrim(''' + ASSET_CLS[liInx] + ''')'
                              + '   and  MTR_CD    = rtrim(''' + MTR_CD[liInx] + ''')'
                              + '   and  MTR_SUBCD = rtrim(''' + MTR_SUBCD[liInx] + ''')';
                    end;
                    EXECSQL;
               end;

               //2004-01-10
               if MstSave = 'D' then
               begin
                    lsStep := '사용부서 입고공통 [GEUSDICT] 삭제 ';
                    SQL.Text := ' delete	                                     '
                         + '  from GEUSDICT                                 '
                         + '  where  PUTIN_CLS      = ''' + PUTIN_CLS + ''''
                         + '    and  DEPT_CD        = ''' + DEPT_CD + ''''
                         + '    and  YR             = ''' + YR + ''''
                         + '    and  SEQ            = ' + SEQ;
                    EXECSQL;
               end;

          end;
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               Showmessage (lsStep + E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := StrToIntDef (lsNextSeq, 0);
     Result := llRc;
end;

function ge2_t_08_019 (TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     TOUT_CLS_CD: string;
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
     STATE_FLG: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep, lsNextSeq: string;
     liInx: Integer;
begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);

          if StrToIntDef (SEQ, 0) = 0 then
          begin
               lsStep := '사용부서 부출전표번호 생성 ';
               lsNextSeq := get_nextSEQ (TOUT_CLS, DEPT_CD, YR); (*새로운 전표번호 생성*)
               if lsNextSeq = '0' then
               begin
                    llRc := rollback_work (ADOQuery9);
                    llRc := 0;
                    Exit;
               end;
          end
          else
               lsNextSeq := SEQ;

          if (StrToIntDef (MTR_CNT, 0) = 1) and (STATE_FLG[0] = 'D') then
               MST_SAVE := 'D'; //LCN

          with ADOQuery9 do
          begin

               SQL.Clear;
               if MST_SAVE = 'I' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 생성 ';

               end
               else if MST_SAVE = 'E' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 수정 ';

               end
               else if MST_SAVE = 'D' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 삭제 ';

               end;
               EXECSQL;

               for liInx := 0 to StrToIntDef (COUNT, 0) - 1 do
               begin
                    SQL.Clear;
                    if STATE_FLG[liInx] = 'I' then
                    begin
                         lsStep := '사용부서 불출명세 [GEUSDODT] 생성 ';

                    end
                    else if STATE_FLG[liInx] = 'E' then
                    begin
                         lsStep := '사용부서 불출명세 [GEUSDODT] 수정 ';

                    end
                    else if STATE_FLG[liInx] = 'D' then
                    begin
                         lsStep := '사용부서 불출명세 [GEUSDODT] 삭제 ';

                    end;
                    EXECSQL;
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
