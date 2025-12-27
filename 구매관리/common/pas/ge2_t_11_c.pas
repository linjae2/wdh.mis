unit ge2_t_11_c;

interface

uses SysUtils,
     Windows,
     Messages,
     Classes,
     Controls,
     Forms,
     ADODB,
     Dialogs;


(*반납불출 부서에 대하여 청구공통, 청구명세 테이블 반영*)
function SetOrder (DMD_CLS: string;
     DEPT_CD: string;
     YR: string;
     SUB_DOC_NO: string;
     RECE_DEPT_CD: string;
     DMD_DTE: string;
     MTR_CNT: Integer;
     COUNT: Integer;
     MstSave: string;
     ID: string;
     USER_DATE: string;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     LINE_NO: Variant;
     DMD_QTY: Variant;
     oldQTY: Variant;
     StateFlg: Variant): Integer;

(*반납불출 부서에 대하여 불출공통, 불출명세 테이블 반영*)
function SetOutMana (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, TOUT_DTE, BACK_RSN, SUB_DOC_NO, BACK_YN: string;
     MTR_CNT: Integer; MstSave, ID, USER_DATE: string; COUNT: Integer;
     LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, oldQTY, StateFlg: Variant;
     IsEM: Integer; IP_SEQ: string): Integer;

(*반납입고 생성*)
function SetInMana (PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, PUTIN_DTE: string;
     MTR_CNT: Integer; BACK_RSN, MstSave, ID, USER_DATE: string; COUNT: Integer;
     LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, oldQTY, StateFlg: Variant;
     IsStck, IsEM: Integer): Integer;

function ge2_t_11_001 (TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     BACK_YN: string;
     MTR_CNT: Integer;
     MstSave: string;
     ID: string;
     USER_DATE: string;
     FromDate: string;
     ToDate: string;
     IsEM: Integer;
     COUNT: Integer;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MGT_DEPT: Variant;
     QTY: Variant;
     oldQTY: Variant;
     StateFlg: Variant): LongInt;

implementation
uses DBT0,
     GECommon,
     GEFunc;


(*반납불출 부서에 대하여 청구공통, 청구명세 테이블 반영
  return : 청구번호*)

function SetOrder (DMD_CLS: string;
     DEPT_CD: string;
     YR: string;
     SUB_DOC_NO: string;
     RECE_DEPT_CD: string;
     DMD_DTE: string;
     MTR_CNT: Integer;
     COUNT: Integer;
     MstSave: string;
     ID: string;
     USER_DATE: string;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     LINE_NO: Variant;
     DMD_QTY: Variant;
     oldQTY: Variant;
     StateFlg: Variant): Integer;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep, lsNextSeq: string;
     liInx: Integer;
     lfTotQty: Integer;
begin
     llRc := 0;
     lfTotQty := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;

          if StrToIntDef (SUB_DOC_NO, 0) = 0 then
          begin
               lsStep := '사용부서 청구전표번호 생성 ';
               lsNextSeq := get_nextSEQ (DMD_CLS, DEPT_CD, YR); (*새로운 전표번호 생성*)
               if lsNextSeq = '0' then
               begin
                    llRc := rollback_work (ADOQuery9);
                    llRc := 0;
                    Exit;
               end;
          end
          else
               lsNextSeq := SUB_DOC_NO;
          with ADOQuery9 do
          begin

               for liInx := 0 to COUNT - 1 do
               begin
                    SQL.Clear;
                    if DMD_QTY[liInx] = '' then
                         DMD_QTY[liInx] := '0';

                    if StateFlg[liInx] = 'I' then
                    begin
                         lsStep := '사용부서 청구명세 [GEREQDET] 생성 ';
                         SQL.Text := ' insert into GEREQDET(DMD_CLS,                     '
                              + '                      DEPT_CD,                      '
                              + '                      YR,                           '
                              + '                      SEQ,                          '
                              + '                      LINE_NO,                      '
                              + '                      ASSET_CLS,                    '
                              + '                      MTR_CD,                       '
                              + '                      MTR_SUBCD,                    '
                              + '                      DMD_QTY)                      '
                              + '             values(  rtrim(''' + DMD_CLS + ''') '
                              + '                    , rtrim(''' + DEPT_CD + ''') '
                              + '                    , rtrim(''' + YR + ''') '
                              + '                    ,         ' + lsNextSeq
                              + '                    ,         ' + LINE_NO[liInx]
                              + '                    , rtrim(''' + ASSET_CLS[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_CD[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_SUBCD[liInx] + ''') '
                              + '                    ,         ' + DMD_QTY[liInx] + '  ) ';

                         lfTotQty := lfTotQty + StrToIntDef (DMD_QTY[liInx], 0);
                    end
                    else if StateFlg[liInx] = 'E' then
                    begin
                         lsStep := '사용부서 청구명세 [GEREQDET] 수정 ';
                         SQL.Text := ' update GEREQDET                         '
                              + '   set DMD_QTY   = ' + DMD_QTY[liInx]
                              + ' where DMD_CLS   = ''' + DMD_CLS + ''''
                              + '   and DEPT_CD   = ''' + DEPT_CD + ''''
                              + '   and YR        = ''' + YR + ''''
                              + '   and SEQ       = ' + SUB_DOC_NO
                              + '   and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                              + '   and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                              + '   and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                         lfTotQty := lfTotQty + StrToIntDef (DMD_QTY[liInx], 0) - StrToIntDef (oldQty[liInx], 0);

                    end
                    else if StateFlg[liInx] = 'D' then
                    begin
                         lsStep := '사용부서 청구명세 [GEREQDET] 삭제 ';
                         SQL.Text := ' delete  from GEREQDET                    '
                              + ' where  DMD_CLS   = ''' + DMD_CLS + ''''
                              + '   and  DEPT_CD   = ''' + DEPT_CD + ''''
                              + '   and  YR        = ''' + YR + ''''
                              + '   and  SEQ       = ' + SUB_DOC_NO
                              + '   and  ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                              + '   and  MTR_CD    = ''' + MTR_CD[liInx] + ''''
                              + '   and  MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                         lfTotQty := lfTotQty + (StrToIntDef (DMD_QTY[liInx], 0) * -1);
                    end;
                    EXECSQL;
               end;

               SQL.Clear;
               if MstSave = 'I' then
               begin
                    lsStep := '사용부서 청구공통 [GEREQCMT] 생성 ';
                    SQL.Text := ' insert into GEREQCMT(DMD_CLS,                      '
                         + '                     DEPT_CD,                        '
                         + '                     YR,                             '
                         + '                     SEQ,                            '
                         + '                     RECE_DEPT_CD,                   '
                         + '                     DMD_DTE,                        '
                         + '                     EM_CLS_CD,                      '
                         + '                     MTR_CNT,                        '
                         + '                     TOT_DEMND_QTY,                  '
                         + '                     EMR_CLS,                        '
                         + '                     ID,                             '
                         + '                     USER_DATE)                      '
                         + '             values( rtrim(''' + DMD_CLS + ''') '
                         + '                   , rtrim(''' + DEPT_CD + ''') '
                         + '                   , rtrim(''' + YR + ''') '
                         + '                   ,         ' + lsNextSeq
                         + '                   , rtrim(''' + RECE_DEPT_CD + ''') '
                         + '                   , rtrim(''' + DMD_DTE + ''') '
                         + '                   , rtrim(''' + 'N' + ''') '
                         + '                   ,         ' + IntToStr (MTR_CNT)
                         + '                   ,         ' + IntToStr (lfTotQty)
                         + '                   , rtrim(''' + 'N' + ''') '
                         + '                   , rtrim(''' + ID + ''') '
                         + '                   , rtrim(''' + USER_DATE + ''')) '

               end
               else if MstSave = 'E' then
               begin
                    lsStep := '사용부서 청구공통 [GEREQCMT] 수정 ';
                    SQL.Text := ' update GEREQCMT                                     '
                         + '   set TOT_DEMND_QTY = TOT_DEMND_QTY + ' + IntToStr (lfTotQty)
                         + '       MTR_CNT       = ' + IntToStr (MTR_CNT)
                         + ' where DMD_CLS     = rtrim(''' + DMD_CLS + ''') '
                         + '   and DEPT_CD     = rtrim(''' + DEPT_CD + ''') '
                         + '   and YR          = rtrim(''' + YR + ''') '
                         + '   and SEQ         =         ' + SUB_DOC_NO;

               end
               else if MstSave = 'D' then
               begin
                    lsStep := '사용부서 청구공통 [GEREQCMT] 삭제 ';
                    SQL.Text := ' delete from GEREQCMT                                 '
                         + ' where DMD_CLS     =  rtrim(''' + DMD_CLS + ''') '
                         + '   and DEPT_CD     =  rtrim(''' + DEPT_CD + ''') '
                         + '   and YR          =  rtrim(''' + YR + ''') '
                         + '   and SEQ         =          ' + SUB_DOC_NO;

               end;
               EXECSQL;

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
     llRc := StrToIntDef (lsNextSEQ, 0);
     Result := llRc;
end;

(*반납불출 부서에 대하여 불출공통, 불출명세 테이블 반영*)

function SetOutMana (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, TOUT_DTE, BACK_RSN, SUB_DOC_NO, BACK_YN: string;
     MTR_CNT: Integer; MstSave, ID, USER_DATE: string; COUNT: Integer;
     LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, oldQTY, StateFlg: Variant;
     IsEM: Integer; IP_SEQ: string): Integer;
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

               SQL.Clear;
               if IP_SEQ = '' then
                    IP_SEQ := 'NULL';
               if MstSave = 'I' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 생성 ';
                    SQL.Text := ' insert into GEUSDOCT(TOUT_CLS,                      '
                         + '                     DEPT_CD,                        '
                         + '                     YR,                             '
                         + '                     SEQ,                            '
                         + '                     RECE_DEPT_CD,                   '
                         + '                     SUB_DOC_NO,                     '
                         + '                     TOUT_DTE,                       '
                         + '                     BACK_RSN,                       '
                         + '                     BACK_YN,                        '
                         + '                     MTR_CNT,                        '
                         + '                     ID,                             '
                         + '                     USER_DATE,                      '
                         + '                     IP_SEQ    )                     '
                         + '             values( rtrim(''' + TOUT_CLS + ''') '
                         + '                   , rtrim(''' + DEPT_CD + ''') '
                         + '                   , rtrim(''' + YR + ''') '
                         + '                   ,         ' + SEQ
                         + '                   , rtrim(''' + RECE_DEPT_CD + ''') '
                         + '                   , rtrim(''' + SUB_DOC_NO + ''') '
                         + '                   , rtrim(''' + TOUT_DTE + ''') '
                         + '                   , rtrim(''' + BACK_RSN + ''') '
                         + '                   , rtrim(''' + BACK_YN + ''') '
                         + '                   ,         ' + IntToStr (MTR_CNT)
                         + '                   , rtrim(''' + ID + ''') '
                         + '                   , rtrim(''' + USER_DATE + ''') '
                         + '                   ,         ' + IP_SEQ + '  ) '

               end
               else if MstSave = 'E' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 수정 ';
                    SQL.Text := ' update GEUSDOCT                                     '
                         + '   set MTR_CNT     =         ' + IntToStr (MTR_CNT)
                         + ' where TOUT_CLS    = rtrim(''' + TOUT_CLS + ''') '
                         + '   and DEPT_CD     = rtrim(''' + DEPT_CD + ''') '
                         + '   and YR          = rtrim(''' + YR + ''') '
                         + '   and SEQ         =         ' + SEQ;

               end
               else if MstSave = 'D' then
               begin
                    lsStep := '사용부서 불출공통 [GEUSDOCT] 삭제 ';
                    SQL.Text := ' delete from GEUSDOCT                                 '
                         + ' where TOUT_CLS    =  rtrim(''' + TOUT_CLS + ''') '
                         + '   and DEPT_CD     =  rtrim(''' + DEPT_CD + ''') '
                         + '   and YR          =  rtrim(''' + YR + ''') '
                         + '   and SEQ         =          ' + SEQ;

               end;
               EXECSQL;

               for liInx := 0 to COUNT - 1 do
               begin
                    SQL.Clear;
                    if QTY[liInx] = '' then
                         QTY[liInx] := '0';
                    if StateFlg[liInx] = 'I' then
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
                              + '                      QTY    )                      '
                              + '             values(  rtrim(''' + TOUT_CLS + ''') '
                              + '                    , rtrim(''' + DEPT_CD + ''') '
                              + '                    , rtrim(''' + YR + ''') '
                              + '                    ,         ' + SEQ
                              + '                    ,         ' + LINE_NO[liInx]
                              + '                    , rtrim(''' + ASSET_CLS[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_CD[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_SUBCD[liInx] + ''') '
                              + '                    ,         ' + QTY[liInx] + '  ) ';

                    end
                    else if StateFlg[liInx] = 'E' then
                    begin
                         lsStep := '사용부서 불출명세 [GEUSDODT] 수정 ';
                         SQL.Text := ' update GEUSDODT                         '
                              + '   set QTY       = ' + QTY[liInx]
                              + ' where TOUT_CLS  = ''' + TOUT_CLS + ''''
                              + '   and DEPT_CD   = ''' + DEPT_CD + ''''
                              + '   and YR        = ''' + YR + ''''
                              + '   and SEQ       = ' + SEQ
                              + '   and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                              + '   and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                              + '   and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                    end
                    else if StateFlg[liInx] = 'D' then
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
     llRc := StrToIntDef (SEQ, 0);
     Result := llRc;
end;

(*반납입고 생성*)

function SetInMana (PUTIN_CLS, DEPT_CD, YR, SEQ, SEND_DEPT_CD, PUTIN_DTE: string;
     MTR_CNT: Integer; BACK_RSN, MstSave, ID, USER_DATE: string; COUNT: Integer;
     LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, oldQTY, StateFlg: Variant;
     IsStck, IsEM: Integer): Integer;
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
               SQL.Clear;
               if MstSave = 'I' then
               begin
                    lsStep := '사용부서 입고공통 [GEUSDICT] 생성 ';
                    SQL.Text := ' insert into GEUSDICT(PUTIN_CLS,                     '
                         + '                      DEPT_CD,                       '
                         + '                      YR,                            '
                         + '                      SEQ,                           '
                         + '                      SEND_DEPT_CD,                  '
                         + '                      PUTIN_DTE,                     '
                         + '                      MTR_CNT,                       '
                         + '                      BACK_RSN,                      '
                         + '                      ID,                            '
                         + '                      USER_DATE)                     '
                         + '               values( rtrim(''' + PUTIN_CLS + ''') '
                         + '                     , rtrim(''' + DEPT_CD + ''') '
                         + '                     , rtrim(''' + YR + ''') '
                         + '                     , ' + SEQ
                         + '                     , rtrim(''' + SEND_DEPT_CD + ''')'
                         + '                     , rtrim(''' + PUTIN_DTE + ''') '
                         + '                     , ' + IntToStr (MTR_CNT)
                         + '                     , rtrim(''' + BACK_RSN + ''') '
                         + '                     , rtrim(''' + ID + ''') '
                         + '                     , rtrim(''' + USER_DATE + ''') ) '
               end
               else if MstSave = 'E' then
               begin
                    lsStep := '사용부서 입고공통 [GEUSDICT] 수정 ';
                    SQL.Text := ' update  GEUSDICT                               '
                         + '    set  MTR_CNT        = ' + IntToStr (MTR_CNT)
                         + '  where  PUTIN_CLS      = ''' + PUTIN_CLS + ''''
                         + '    and  DEPT_CD        = ''' + DEPT_CD + ''''
                         + '    and  YR             = ''' + YR + ''''
                         + '    and  SEQ            = ' + SEQ;
               end
               else if MstSave = 'D' then
               begin
                    lsStep := '사용부서 입고공통 [GEUSDICT] 삭제 ';
                    SQL.Text := ' delete	                                     '
                         + '  from GEUSDICT                                 '
                         + '  where  PUTIN_CLS      = ''' + PUTIN_CLS + ''''
                         + '    and  DEPT_CD        = ''' + DEPT_CD + ''''
                         + '    and  YR             = ''' + YR + ''''
                         + '    and  SEQ            = ' + SEQ;
               end;
               EXECSQL;

               for liInx := 0 to COUNT - 1 do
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
                              + '                      QTY    )    '
                              + '            values(   rtrim(''' + PUTIN_CLS + ''')'
                              + '                    , rtrim(''' + DEPT_CD + ''')'
                              + '                    , rtrim(''' + YR + ''')'
                              + '                    , ' + SEQ
                              + '                    , ' + LINE_NO[liInx]
                              + '                    , rtrim(''' + ASSET_CLS[liInx] + ''')'
                              + '                    , rtrim(''' + MTR_CD[liInx] + ''')'
                              + '                    , rtrim(''' + MTR_SUBCD[liInx] + ''')'
                              + '                    , ' + QTY[liInx] + '  )';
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
     llRc := StrToIntDef (SEQ, 0);
     Result := llRc;
end;

function ge2_t_11_001 (TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     SUB_DOC_NO: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     BACK_YN: string;
     MTR_CNT: Integer;
     MstSave: string;
     ID: string;
     USER_DATE: string;
     FromDate: string;
     ToDate: string;
     IsEM: Integer;
     COUNT: Integer;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     MGT_DEPT: Variant;
     QTY: Variant;
     oldQTY: Variant;
     StateFlg: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsNextSeq, lsStep, lsSUB_DOC_DMD, lsSUB_DOC_OUT, lsIP_SEQ: string;
     liInx, IiInput: Integer;
begin
     llRc := 0;
     lsStep := '';
     lsIP_SEQ := 'null';
     IiInput := 0;
     Result := llRc;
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

          with ADOQuery9 do
          begin

               case StrToInt (BACK_RSN) of
                    1, 2:
                         begin (* 조제잉여 *)
                              IiInput := 1; (*조제잉여도 병동잉여와 같이 반납입고가 발생해야 함*)

                              if IsEM = 1 then
                              begin
                                   (*청구공통, 청구명세 반영 -return-청구SEQ*)
                                   llRc := SetOrder ('E', DEPT_CD, YR, SUB_DOC_NO, RECE_DEPT_CD, TOUT_DTE,
                                        MTR_CNT, COUNT, MstSave, ID, USER_DATE, ASSET_CLS,
                                        MTR_CD, MTR_SUBCD, LINE_NO, QTY, oldQTY, StateFlg);
                                   if llRc < 1 then
                                   begin
                                        llRc := rollback_work (ADOQuery9);
                                        llRc := 0;
                                        Exit;
                                   end;
                                   lsSUB_DOC_DMD := 'E' + ConCatDept (DEPT_CD) + YR + IntToStr (llRc);

                                   lsSUB_DOC_OUT := TOUT_CLS + ConCatDept (DEPT_CD) + YR + lsNextSeq;

                                   SQL.Clear;
                                   (*병동불출공통 edit한다.-비상약품관리부서*)
                                   if MstSave = 'I' then
                                   begin
                                        lsStep := '사용부서 불출공통 [GEUSDOCT] 수정 ';
                                        SQL.Text := ' update  GEUSDOCT                                    '
                                             + '   set  BACK_YN    = ''Y''                           '
                                             + '       ,SUB_DOC_NO = rtrim(''' + lsSUB_DOC_OUT + ''')'
                                             + ' where  TOUT_DTE between ''' + FromDate + ''' and  ''' + ToDate + ''''
                                             + '   and BACK_YN  = ''N''                              '
                                             + '   and DEPT_CD in                                    '
                                             + '       (select WARD_CD                               '
                                             + '          from GEEMDEPT                              '
                                             + '         where EM_DEPT_CD = ''' + DEPT_CD + '''      '
                                             + '       )                                             ';

                                   end
                                   else if MstSave = 'D' then
                                   begin
                                        lsStep := '사용부서 불출공통 [GEUSDOCT] 삭제 ';
                                        SQL.Text := ' update  GEUSDOCT                                    '
                                             + '   set  BACK_YN    = ''N''                           '
                                             + '      , SUB_DOC_NO = null                            '
                                             + ' where  SUB_DOC_NO = rtrim(''' + lsSUB_DOC_OUT + ''')'
                                             + '   and  TOUT_DTE between ''1800-01-01'' and  ''2500-12-31'''
                                             + '   and  BACK_YN  = ''Y''                           ';

                                   end;
                                   EXECSQL;
                                   if (IiInput = 1) then //트리거에서 입고를 생성하도록 입고번호 설정
                                        lsIP_SEQ := lsNextSEQ;
                              end; //end-if lsEM = 1 then
                              (*불출테이블관리*)
                              llRc := SetOutMana (TOUT_CLS, DEPT_CD, YR, lsNextSEQ, RECE_DEPT_CD, TOUT_DTE,
                                   BACK_RSN, lsSUB_DOC_DMD, BACK_YN, MTR_CNT, MstSave, ID,
                                   USER_DATE, COUNT, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                                   MGT_DEPT, QTY, oldQTY, StateFlg, IsEM, lsIP_SEQ);

                              if llRc < 1 then
                              begin
                                   llRc := rollback_work (ADOQuery9);
                                   llRc := 0;
                                   Exit;
                              end;

                         end;
                    3:
                         begin (*처방전*)
                              llRc := SetInMana (TOUT_CLS, DEPT_CD, YR, lsNextSEQ, RECE_DEPT_CD, TOUT_DTE,
                                   MTR_CNT, BACK_RSN, MstSave, ID, USER_DATE, COUNT, LINE_NO,
                                   ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, oldQTY,
                                   StateFlg, 1, IsEM);
                              if llRc < 1 then
                              begin
                                   llRc := rollback_work (ADOQuery9);
                                   llRc := 0;
                                   Exit;
                              end;

                         end;
               else
                    begin (*누장, 사용중지, 기타*)
                         (*불출테이블관리*)
                         llRc := SetOutMana (TOUT_CLS, DEPT_CD, YR, lsNextSEQ, RECE_DEPT_CD, TOUT_DTE,
                              BACK_RSN, lsSUB_DOC_DMD, BACK_YN, MTR_CNT, MstSave, ID,
                              USER_DATE, COUNT, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                              MGT_DEPT, QTY, oldQTY, StateFlg, IsEM, lsIP_SEQ);

                         if llRc < 1 then
                         begin
                              llRc := rollback_work (ADOQuery9);
                              llRc := 0;
                              Exit;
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
     llRc := StrToInt (lsNextSEQ);
     Result := llRc;
end;

end.
