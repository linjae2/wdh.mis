unit ge2_t_09_c;

interface

uses SysUtils, Windows, Messages, Classes, Controls, Forms, ADODB, Dialogs;


function ge2_t_09_019 (DMD_DEPT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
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
     STATE_FLG: Variant;
     YR1: string;
     SEQ1: string): LongInt;

implementation
uses DBT0, GECommon, GEFunc;

(*새로운 전표번호 생성*)


function ge2_t_09_019 (DMD_DEPT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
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
     STATE_FLG: Variant;
     YR1: string;
     SEQ1: string): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep: string;
     liInx: Integer;
     lsNextSeq, lsIP_SEQ, lsToutClsCd: string;
begin
     llRc := 0;
     lsStep := '';
     Result := llRc;
     lsIP_SEQ := 'null';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);

          if StrToIntDef (SEQ, 0) = 0 then
          begin
               lsStep := '사용부서 불출전표번호 생성 ';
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

          lsToutClsCd := '';
          if TOUT_CLS_CD <> 'X' then
               lsToutClsCd := TOUT_CLS_CD;

          with ADOQuery9 do
          begin

               lsIP_SEQ := 'null';
               if DMD_DEPT <> DEPT_CD then
               begin
                    lsStep := '사용부서 입고전표번호 생성 ';
                    lsIP_SEQ := get_nextSEQ ('A', DMD_DEPT, YR);
                    if lsIP_SEQ = '0' then
                    begin
                         llRc := rollback_work (ADOQuery9);
                         llRc := 0;
                         Exit;
                    end;
               end;

               SQL.Clear;
               if MST_SAVE = 'I' then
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
                         + '               values( rtrim(''' + TOUT_CLS + ''')'
                         + '                     , rtrim(''' + DEPT_CD + ''')'
                         + '                     , rtrim(''' + YR + ''')'
                         + '                     ,         ' + lsNextSeq
                         + '                     , rtrim(''' + DMD_DEPT + ''')'
                         + '                     , rtrim(''' + SUB_DOC_NO + ''')'
                         + '                     , rtrim(''' + TOUT_DTE + ''')'
                         + '                     , rtrim(''' + BACK_YN + ''')'
                         + '                     ,         ' + MTR_CNT
                         + '                     , rtrim(''' + lsToutClsCd + ''')'
                         + '                     , rtrim(''' + ID + ''')'
                         + '                     , rtrim(''' + USER_DATE + ''')'
                         + '                   ,           ' + lsIP_SEQ
                         + '                     )                                ';
                    EXECSQL;
               end
               else if MST_SAVE = 'E' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 수정 ';
                    SQL.Text := ' update GEUSDOCT                            '
                         + '   set TOUT_DTE    = ''' + TOUT_DTE + ''''
                         + '      ,MTR_CNT     =   ' + MTR_CNT
                         + '      ,TOUT_CLS_CD = ''' + lsToutClsCd + ''''
                         + ' where TOUT_CLS    = ''' + TOUT_CLS + ''''
                         + '   and DEPT_CD     = ''' + DEPT_CD + ''''
                         + '   and YR          = ''' + YR + ''''
                         + '   and SEQ         =   ' + SEQ;
                    EXECSQL;
               end;

               for liInx := 0 to StrToIntDef (COUNT, 0) - 1 do
               begin
                    SQL.Clear;
                    if QTY[liInx] = '' then
                         QTY[liInx] := '0';
                    if DMD_QTY[liInx] = '' then
                         DMD_QTY[liInx] := '0';

                    if STATE_FLG[liInx] = 'I' then
                    begin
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
                              + '                    ,         ' + lsNextSeq
                              + '                    ,         ' + LINE_NO[liInx]
                              + '                    , rtrim(''' + ASSET_CLS[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_CD[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_SUBCD[liInx] + ''') '
                              + '                    ,         ' + QTY[liInx]
                              + '                    ,         ' + REAL_QTY[liInx]
                              + '                    ,         ' + DMD_QTY[liInx] + '  ) ';

                    end
                    else if STATE_FLG[liInx] = 'E' then
                    begin
                         lsStep := '사용부서 불출명세 [GEUSDODT] 수정 ';
                         SQL.Text := ' update GEUSDODT                         '
                              + '   set QTY       = ' + QTY[liInx]
                              + '      ,REAL_STCK = ' + REAL_QTY[liInx]
                              + '      ,DMD_QTY   = ' + DMD_QTY[liInx]
                              + ' where TOUT_CLS  = ''' + TOUT_CLS + ''''
                              + '   and DEPT_CD   = ''' + DEPT_CD + ''''
                              + '   and YR        = ''' + YR + ''''
                              + '   and SEQ       = ' + SEQ
                              + '   and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                              + '   and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                              + '   and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                    end
                    else if STATE_FLG[liInx] = 'D' then
                    begin
                         lsStep := '사용부서 불출명세 [GEUSDODT] 삭제 ';
                         SQL.Text := ' delete  from GEUSDODT                    '
                              + ' where  TOUT_CLS  = ''' + TOUT_CLS + ''''
                              + '   and  DEPT_CD   = ''' + DEPT_CD + ''''
                              + '   and  YR        = ''' + YR + ''''
                              + '   and  SEQ       = ' + SEQ
                              + '   and  ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                              + '   and  MTR_CD    = ''' + MTR_CD[liInx] + ''''
                              + '   and  MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';

                    end;
                    EXECSQL;
               end;

               if MST_SAVE = 'D' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 삭제 ';
                    SQL.Text := ' delete from GEUSDOCT                       '
                         + ' where TOUT_CLS    = ''' + TOUT_CLS + ''''
                         + '   and DEPT_CD     = ''' + DEPT_CD + ''''
                         + '   and YR          = ''' + YR + ''''
                         + '   and SEQ         =   ' + SEQ;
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
     llRc := StrToIntDef (lsNextSeq, 0);
     Result := llRc;
end;

end.
