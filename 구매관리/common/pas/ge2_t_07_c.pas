unit ge2_t_07_c;

interface

uses SysUtils,
     Classes,
     Windows,
     Messages,
     Controls,
     Forms,
     ADODB,
     Dialogs;

(*비상약품품목별월통계*)
function SetGEEMMLDT (DEPT_CD, WARD_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE: string; QTY: Integer): Integer;

function ge2_t_07_001 (TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: Integer;
     USER_ID: string;
     USER_DATE: string;
     Mst_Update: string;
     COUNT: Integer;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     oldQTY: Variant;
     QTY: Variant;
     StateFlg: Variant): LongInt;

implementation
uses DBT0,
     GeCommon,
     GeFunc;



(*비상약품품목별월통계*)

function SetGEEMMLDT (DEPT_CD, WARD_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE: string; QTY: Integer): Integer;
var
     lfStck: Double;
     lsStep: string;
     ADOQuery9: TADOQuery;
begin
     Result := 0;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          ADOquery9.LockType := ltBatchOptimistic;
          with ADOQuery9 do
          begin
               lfStck := 0;

               lsStep := '비상약품품목별월통계(GEEMMLDT) 현재일 이전 재고량 조회 ';
               SQL.Clear;
               SQL.Text := ' select isnull(A.B_M_STCK_QTY, 0)    STCK_QTY  '
                    + '       ,A.DTE                        DTE       '
                    + '   from GEEMMLDT   A                           '
                    + ' where A.USE_DEPT_CD = ''' + DEPT_CD + ''''
                    + '   and A.WARD_CD     = ''' + WARD_CD + ''''
                    + '   and A.ASSET_CLS   = ''' + ASSET_CLS + ''''
                    + '   and A.MTR_CD      = ''' + MTR_CD + ''''
                    + '   and A.MTR_SUBCD   = ''' + MTR_SUBCD + ''''
                    + '   and A.DTE         =                                '
                    + '             (select max(DTE)                         '
                    + '                from GEEMMLDT B                       '
                    + '               where B.USE_DEPT_CD = A.USE_DEPT_CD    '
                    + '                 and B.WARD_CD     = A.WARD_CD        '
                    + '                 and B.ASSET_CLS   = A.ASSET_CLS      '
                    + '                 and B.MTR_CD      = A.MTR_CD         '
                    + '                 and B.MTR_SUBCD   = A.MTR_SUBCD      '
                    + '                 and B.DTE         <= ''' + DTE + ''''
                    + '             )                                        ';

               Open;

               if FieldByName ('DTE').AsString = DTE then (*해당일자 비상약품품목별월통계자료가 있을경우 수량 수정*)
               begin
                    lsStep := '비상약품품목별월통계(GEEMMLDT) 반납일 재고량 수정 ';
                    Close;
                    SQL.Clear;
                    SQL.Text := ' update GEEMMLDT                             '
                         + '   set B_M_STCK_QTY  = B_M_STCK_QTY  + ' + IntToStr (QTY)
                         + '      ,PUTIN_SUM_QTY = PUTIN_SUM_QTY + ' + IntToStr (QTY)
                         + ' where USE_DEPT_CD = ''' + DEPT_CD + ''''
                         + '   and WARD_CD     = ''' + WARD_CD + ''''
                         + '   and ASSET_CLS   = ''' + ASSET_CLS + ''''
                         + '   and MTR_CD      = ''' + MTR_CD + ''''
                         + '   and MTR_SUBCD   = ''' + MTR_SUBCD + ''''
                         + '   and DTE         = ''' + DTE + '''';
                    ExecSQL;

               end
               else
               begin
                    if RecordCount > 0 then
                         lfStck := FieldByName ('STCK_QTY').AsFloat;

                    (*해당일자 비상약품품목별월통계자료가 없을경우 수량 등록*)
                    lfStck := lfStck + QTY;

                    lsStep := '비상약품품목별월통계(GEEMMLDT 반납일 재고량 등록 ';
                    Close;
                    SQL.Clear;
                    SQL.Text := ' insert into GEEMMLDT(USE_DEPT_CD,               '
                         + '                      WARD_CD,                   '
                         + '                      ASSET_CLS,                 '
                         + '                      MTR_CD,                    '
                         + '                      MTR_SUBCD,                 '
                         + '                      DTE,                       '
                         + '                      B_M_STCK_QTY,              '
                         + '                      PUTIN_SUM_QTY)             '
                         + '           values( rtrim(''' + DEPT_CD + ''')'
                         + '                 , rtrim(''' + WARD_CD + ''')'
                         + '                 , rtrim(''' + ASSET_CLS + ''')'
                         + '                 , rtrim(''' + MTR_CD + ''')'
                         + '                 , rtrim(''' + MTR_SUBCD + ''')'
                         + '                 , rtrim(''' + DTE + ''')'
                         + '                 , 0                             '
                         + '                 , ' + FloatToStr (lfStck)
                         + '                 )                               ';
                    ExecSQL;
               end;

               lsStep := '비상약품품목별월통계(GEEMMLDT 반납일이후의 재고량 수정  ';
               Close;
               SQL.Clear;
               SQL.Text := ' update GEEMMLDT                             '
                    + '   set B_M_STCK_QTY  = B_M_STCK_QTY  + ' + IntToStr (QTY)
                    + ' where USE_DEPT_CD = ''' + DEPT_CD + ''''
                    + '   and WARD_CD     = ''' + WARD_CD + ''''
                    + '   and ASSET_CLS   = ''' + ASSET_CLS + ''''
                    + '   and MTR_CD      = ''' + MTR_CD + ''''
                    + '   and MTR_SUBCD   = ''' + MTR_SUBCD + ''''
                    + '   and DTE         > ''' + DTE + '''';
               ExecSQL;

          end
     except
          on E: Exception do
          begin
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;

     Result := 1;
end;

function ge2_t_07_001 (TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     BACK_RSN: string;
     MTR_CNT: Integer;
     USER_ID: string;
     USER_DATE: string;
     Mst_Update: string;
     COUNT: Integer;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     oldQTY: Variant;
     QTY: Variant;
     StateFlg: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     lsStep, lsNextSeq: string;
     liInx, liQty: Integer;
begin
     llRc := 0;
     liQty := 0;
     lsStep := '';
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);
          if StrToIntDef (SEQ, 0) = 0 then
          begin
               lsStep := '사용부서 비품 불출전표번호 생성 ';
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
               SQL.Clear;
               if Mst_Update = 'I' then
               begin
                    lsStep := '사용부서 비품 불출공통 [GEEMMOCT] 생성 ';
                    SQL.Text := ' insert into GEEMMOCT(TOUT_CLS,                      '
                         + '                     DEPT_CD,                        '
                         + '                     YR,                             '
                         + '                     SEQ,                            '
                         + '                     RECE_DEPT_CD,                   '
                         + '                     TOUT_DTE,                       '
                         + '                     BACK_RSN,                       '
                         + '                     MTR_CNT,                        '
                         + '                     ID,                             '
                         + '                     USER_DATE)                      '
                         + '             values( rtrim(''' + TOUT_CLS + ''') '
                         + '                   , rtrim(''' + DEPT_CD + ''') '
                         + '                   , rtrim(''' + YR + ''') '
                         + '                   ,         ' + lsNextSEQ
                         + '                   , rtrim(''' + RECE_DEPT_CD + ''') '
                         + '                   , rtrim(''' + TOUT_DTE + ''') '
                         + '                   , rtrim(''' + BACK_RSN + ''') '
                         + '                   ,         ' + IntToStr (MTR_CNT)
                         + '                   , rtrim(''' + USER_ID + ''') '
                         + '                   , rtrim(''' + USER_DATE + ''') ) ';
                    EXECSQL;
               end
               else if Mst_Update = 'D' then
               begin
                    lsStep := '사용부서 비품 불출공통 [GEEMMOCT] 삭제 ';
                    SQL.Text := ' delete from GEEMMOCT                                 '
                         + ' where TOUT_CLS    =  rtrim(''' + TOUT_CLS + ''') '
                         + '   and DEPT_CD     =  rtrim(''' + DEPT_CD + ''') '
                         + '   and YR          =  rtrim(''' + YR + ''') '
                         + '   and SEQ         =          ' + lsNextSeq;
                    EXECSQL;
               end;

               for liInx := 0 to COUNT - 1 do
               begin
                    SQL.Clear;
                    liQty := 0;
                    if QTY[liInx] = '' then
                         QTY[liInx] := '0';
                    if StateFlg[liInx] = 'I' then
                    begin
                         lsStep := '사용부서 비품 불출명세 [GEEMMODT] 생성 ';
                         SQL.Text := ' insert into GEEMMODT(TOUT_CLS,                     '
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
                              + '                    ,         ' + lsNextSeq //2005-01-04
                         + '                    ,         ' + LINE_NO[liInx]
                              + '                    , rtrim(''' + ASSET_CLS[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_CD[liInx] + ''') '
                              + '                    , rtrim(''' + MTR_SUBCD[liInx] + ''') '
                              + '                    ,         ' + QTY[liInx] + '  ) ';

                         liQty := StrToIntDef (QTY[liInx], 0);
                         EXECSQL;
                    end
                    else if StateFlg[liInx] = 'E' then
                    begin
                         lsStep := '사용부서 비품 불출명세 [GEEMMODT] 수정 ';
                         SQL.Text := ' update GEEMMODT                         '
                              + '   set QTY       = ' + QTY[liInx]
                              + ' where TOUT_CLS  = ''' + TOUT_CLS + ''''
                              + '   and DEPT_CD   = ''' + DEPT_CD + ''''
                              + '   and YR        = ''' + YR + ''''
                              + '   and SEQ       = ' + lsNextSeq
                              + '   and ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                              + '   and MTR_CD    = ''' + MTR_CD[liInx] + ''''
                              + '   and MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
                         liQty := StrToIntDef (QTY[liInx], 0) - StrToIntDef (oldQTY[liInx], 0);
                         EXECSQL;
                    end
                    else if StateFlg[liInx] = 'D' then
                    begin
                         lsStep := '사용부서 비품 불출명세 [GEEMMODT] 삭제 ';
                         SQL.Text := ' delete  from GEEMMODT                    '
                              + ' where  TOUT_CLS  = ''' + TOUT_CLS + ''''
                              + '   and  DEPT_CD   = ''' + DEPT_CD + ''''
                              + '   and  YR        = ''' + YR + ''''
                              + '   and  SEQ       = ' + lsNextSeq
                              + '   and  ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                              + '   and  MTR_CD    = ''' + MTR_CD[liInx] + ''''
                              + '   and  MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';

                         liQty := StrToIntDef (QTY[liInx], 0) * -1;
                         EXECSQL;
                    end;

                    (*비상약품품목별월통계*)
                    llRc := SetGEEMMLDT (DEPT_CD, RECE_DEPT_CD, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE, liQty);
                    if llRc < 1 then
                    begin
                         llRc := rollback_work (ADOQuery9);
                         llRc := 0;
                         Exit;
                    end;

                    lsStep := '비상약품재고물품(GEEMMSTT) 조회 ';
                    Close;
                    SQL.Clear;
                    SQL.Text := ' select CURR_STCK_QTY           '
                         + '   from GEEMMSTT                '
                         + '  where USE_DEPT_CD = ''' + DEPT_CD + ''''
                         + '    and WARD_CD     = ''' + RECE_DEPT_CD + ''''
                         + '    and ASSET_CLS   = ''' + ASSET_CLS[liInx] + ''''
                         + '    and MTR_CD      = ''' + MTR_CD[liInx] + ''''
                         + '    and MTR_SUBCD   = ''' + MTR_SUBCD[liInx] + '''';
                    Open;

                    if RecordCount > 0 then
                    begin
                         Close;
                         SQL.Clear;
                         lsStep := '비상약품재고물품(GEEMMSTT) 현재고량 수정 ';
                         SQL.Text := ' update GEEMMSTT                          '
                              + '   set CURR_STCK_QTY  = CURR_STCK_QTY   + ' + IntToStr (liQty)
                              + ' where USE_DEPT_CD = ''' + DEPT_CD + ''''
                              + '   and WARD_CD     = ''' + RECE_DEPT_CD + ''''
                              + '   and ASSET_CLS   = ''' + ASSET_CLS[liInx] + ''''
                              + '   and MTR_CD      = ''' + MTR_CD[liInx] + ''''
                              + '   and MTR_SUBCD   = ''' + MTR_SUBCD[liInx] + '''';
                         ExecSQL;
                    end
                    else
                    begin
                         Close;
                         SQL.Clear;
                         lsStep := '비상약품재고물품(GEEMMSTT) 등록 ';
                         SQL.Text := ' insert into GEEMMSTT(USE_DEPT_CD,               '
                              + '                      WARD_CD,                   '
                              + '                      ASSET_CLS,                 '
                              + '                      MTR_CD,                    '
                              + '                      MTR_SUBCD,                 '
                              + '                      CURR_STCK_QTY,             '
                              + '                      FST_PUTIN_DTE)             '
                              + '           values( rtrim(''' + DEPT_CD + ''')'
                              + '                 , rtrim(''' + RECE_DEPT_CD + ''')'
                              + '                 , rtrim(''' + ASSET_CLS[liInx] + ''')'
                              + '                 , rtrim(''' + MTR_CD[liInx] + ''')'
                              + '                 , rtrim(''' + MTR_SUBCD[liInx] + ''')'
                              + '                 , ' + IntToStr (liQty)
                              + '                 , rtrim(''' + TOUT_DTE + ''')'
                              + '                 )                               ';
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
     llRc := StrToInt (lsNextSeq);
     Result := llRc;
end;

end.
