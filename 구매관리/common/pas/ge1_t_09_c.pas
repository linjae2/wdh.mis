unit ge1_t_09_c;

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

function ge1_t_09_001 (DATE_F: string;
     DATE_T: string;
     DEPT_CD: string;
     MTR: string;
     Check: string): LongInt;
function ge1_t_09_002 (DEPT_CD: string;
     DATE_F: string;
     DATE_T: string): LongInt;
function ge1_t_09_003 (CODEGUBN: string;
     NOWYR: string;
     NEXTYR: string;
     CODNAME: string): LongInt;
function ge1_t_09_004 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     DTE: string;
     T_STCK: string;
     T_STCK_MONY: string;
     AVE_PRC: string): LongInt;

implementation
uses DBT0,
     GECommon,
     GEgValue;

function ge1_t_09_001 (DATE_F: string;
     DATE_T: string;
     DEPT_CD: string;
     MTR: string;
     Check: string): LongInt;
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
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_09_002 (DEPT_CD: string;
     DATE_F: string;
     DATE_T: string): LongInt;
var
     ADOQuery9, ADOTemp: TADOQuery;
     liInx: Integer;
     lsStep: string;
     lfPROD_STCK, lfSOME_STCK: Double;

begin
     Result := 0;

     lsStep := '';
     lfPROD_STCK := 0;
     lfSOME_STCK := 0;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          ADOTemp := TADOQuery.Create (Application);
          ADOTemp.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);

          with ADOTemp do
          begin
               lsStep := '불출물품별 월평균사용량 조회 (월평균사용량=기간 총불출량/기간개월수)';
               Close;
               SQL.Clear;
               SQL.Text := ' select                                                                                         '
                    + '       isnull(Round(SUM(B.QTY) / count(distinct substring(TOUT_DTE,1,7)) ,0), 0)   MON_AVR_USE, '
                    + '      B.ASSET_CLS                                       ASSET_CLS,   '
                    + '      B.MTR_CD                                          MTR_CD   ,   '
                    + '      B.MTR_SUBCD                                       MTR_SUBCD,   '
                    + '      C.ACCT_CD                                         ACCT_CD      '
                    + ' from GEMDPOCT A, GEMDPODT B, GEMTCDIT C                             '
                    + ' where A.TOUT_CLS  =  B.TOUT_CLS                                     '
                    + '   and A.DEPT_CD   =  B.DEPT_CD                                      '
                    + '   and A.YR        =  B.YR                                           '
                    + '   and A.SEQ       =  B.SEQ                                          '
                    + '   and B.ASSET_CLS =  C.ASSET_CLS                                    '
                    + '   And B.MTR_CD    =  C.MTR_CD                                       '
                    + '   And B.MTR_SUBCD =  C.MTR_SUBCD                                    '
                    + '   and A.DEPT_CD   =  :I_DEPT_CD                                     '
                    + '   And A.TOUT_DTE  >= :TOUT_DTE_F                                    '
                    + '   And A.TOUT_DTE  <= :TOUT_DTE_T                                    '
                    + '   And A.TOUT_CLS  <> ''C''                                          '
                    + ' Group by B.ASSET_CLS, B.MTR_CD, B.MTR_SUBCD, C.ACCT_CD              ';

               Parameters.ParamByName ('I_DEPT_CD').Value := DEPT_CD;
               Parameters.ParamByName ('TOUT_DTE_F').Value := DATE_F;
               Parameters.ParamByName ('TOUT_DTE_T').Value := DATE_T;
               Open;

               if RecordCount < 1 then
               begin
                    Showmessage (' 불출물품조회자료가 없습니다.');
                    Exit;
               end;
               First;
          end;

          while not ADOTemp.Eof do
          begin
               with ADOQuery9 do
               begin
                    (*안전재고량, 적정재고량 계산 수정 -2005-02-21*)
                    lfPROD_STCK := ADOTemp.FieldByName ('MON_AVR_USE').AsFloat;
                    lfSOME_STCK := ADOTemp.FieldByName ('MON_AVR_USE').AsFloat;

                    if DEPT_CD = gsPHM then
                    begin
                         if (ADOTemp.FieldByName ('ACCT_CD').AsString <> '11314') then //마약이 아닐경우
                         begin
                              //안전재고 = (월평균사용량의 2주분 )
                              lfPROD_STCK := round (ADOTemp.FieldByName ('MON_AVR_USE').AsFloat * (14 / 30));
                         end
                         else
                         begin
                              //마약일경우는 적정재고는 두달분
                              lfSOME_STCK := ADOTemp.FieldByName ('MON_AVR_USE').AsFloat * 2;
                         end;

                    end;

                    SQL.Clear;
                    lsStep := '자산관리부재고원장 수정';
                    SQL.Text := ' update GEMDPSRT                     '
                         + '    Set MON_AVR_USE = ' + FloatToStr (ADOTemp.FieldByName ('MON_AVR_USE').AsFloat)
                         + '       ,PROT_STCK   = ' + FloatToStr (lfPROD_STCK)
                         + '       ,SOME_STCK   = ' + FloatToStr (lfSOME_STCK)
                         + ' Where ASSET_CLS    = ''' + ADOTemp.FieldByName ('ASSET_CLS').AsString + ''''
                         + '   And MTR_CD       = ''' + ADOTemp.FieldByName ('MTR_CD').AsString + ''''
                         + '   And MTR_SUBCD    = ''' + ADOTemp.FieldByName ('MTR_SUBCD').AsString + '''';

                    ExecSQL;
               end;
               ADOTemp.Next;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_09_003 (CODEGUBN: string;
     NOWYR: string;
     NEXTYR: string;
     CODNAME: string): LongInt;
var
     ADOQuery9, ADOTemp: TADOQuery;
     liInx: Integer;
     lsCCD, lsStep: string;
begin
     Result := 0;

     lsStep := '';
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          ADOTemp := TADOQuery.Create (Application);
          ADOTemp.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOTemp do
          begin

               Close;
               SQL.Clear;
               lsStep := '관리부서별계정과목 테이블 조회 ';
               SQL.Text := ' select distinct      '
                    + '   	 MGT_DEPT_CD      '
                    + '   from GEMGTACT      ';
               Open;

               if RecordCount < 1 then
               begin
                    Showmessage (' 관리부서별계정과목 테이블 조회자료가 없습니다.');
                    Exit;
               end;
               First;
          end;
          with ADOQuery9 do
          begin
               while not ADOTemp.Eof do
               begin
                    lsCCD := NEXTYR + ADOTEmp.fieldByName ('MGT_DEPT_CD').AsString;
                    Close;
                    lsStep := '일반코드 테이블 조회 ';
                    SQL.Clear;
                    SQL.Text := ' select CCD from CCCODEST                    '
                         + ' Where  CODEGUBN = rtrim(''' + CODEGUBN + ''')'
                         + ' and    CCD      = rtrim(''' + lsCCD + ''')';

                    Open;
                    lsStep := '일반코드 테이블 수정 ';
                    if RecordCount > 0 then
                    begin
                         Close;
                         SQL.Clear;
                         SQL.Text := ' update 	CCCODEST                            '
                              + '   Set  CODNAME  = rtrim(''' + CODNAME + ''')'
                              + '       , YN      =  ''Y''                    '
                              + ' Where  CODEGUBN = rtrim(''' + CODEGUBN + ''')'
                              + ' and    CCD      = rtrim(''' + lsCCD + ''')';
                    end
                    else
                    begin
                         Close;
                         SQL.Clear;
                         SQL.Text := ' insert into CCCODEST(CODEGUBN,                 '
                              + '                     CCD,                       '
                              + '                     CODNAME,                   '
                              + '                     YN)                        '
                              + '              values( rtrim(''' + CODEGUBN + ''')'
                              + '                    , rtrim(''' + lsCCD + ''')'
                              + '                    , rtrim(''' + CODNAME + ''')'
                              + '                    , ''Y''                    )';
                    end;
                    ExecSQL;
                    ADOTemp.Next;
               end;

               (*이동평균단가테이블을 조회해서 물품재고현황월통계 테이블을 insert 한다.*)
               lsStep := '물품재고현황월통계 테이블 생성';
               SQL.Clear;
               SQL.Text := ' insert into GEMTSTDT(ASSET_CLS,                                          '
                    + '                      MTR_CD,                                             '
                    + '                      MTR_SUBCD,                                          '
                    + '                      DTE,                                                '
                    + '                      B_M_STCK_QTY,                                       '
                    + '                      B_M_STCK_MONY)                                      '
                    + '              select    A.ASSET_CLS                                       '
                    + '              	        ,A.MTR_CD                                          '
                    + '              	        ,A.MTR_SUBCD                                       '
                    + '              	        ,''' + NEXTYR + '-01-00''                            '
                    + '              	        ,isnull(A.T_STCK, 0)                               '
                    + '              	        ,isnull(A.T_STCK_MONY, 0)                          '
                    + '                 from 	GEMAVPRT A                                         '
                    + '                Where  A.OCC_DTE    = (select Max(AA.OCC_DTE)             '
                    + '              			               from  GEMAVPRT AA                         '
                    + '              		                  Where  AA.ASSET_CLS  = A.ASSET_CLS      '
                    + '                 			                And  AA.MTR_CD     = A.MTR_CD         '
                    + '                 			                And  AA.MTR_SUBCD  = A.MTR_SUBCD      '
                    + '              			                And  AA.OCC_DTE    >= ''' + NOWYR + '''  '
                    + '              			                And  AA.OCC_DTE    <  ''' + NEXTYR + ''' )';
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_09_004 (ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     DTE: string;
     T_STCK: string;
     T_STCK_MONY: string;
     AVE_PRC: string): LongInt;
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
               (*이동평균단가테이블을 UPDATE*)
               SQL.Clear;
               lsStep := '자산관리부 이동평균단가 테이블[GEMAVPRT] 총재고 수정 ';
               SQL.Text := ' Update GEMAVPRT                            '
                    + '    SET  T_STCK        = ' + T_STCK
                    + '       , T_STCK_MONY   = ' + T_STCK_MONY
                    + '       , AVE_PRC       = ' + AVE_PRC
                    + '  Where  ASSET_CLS = ''' + ASSET_CLS + ''''
                    + '    AND  MTR_CD    = ''' + MTR_CD + ''''
                    + '    AND  MTR_SUBCD = ''' + MTR_SUBCD + ''''
                    + '    AND  OCC_DTE   = ''' + DTE + '''';
               ExecSQL;

               (*일통계테이블을 UPDATE*)
               SQL.Clear;
               lsStep := '자산관리부 일통계 테이블[GEMTSTDT] 이월재고수량 수정 ';
               SQL.Text := ' Update GEMTSTDT                             '
                    + '   Set B_M_STCK_QTY  = ' + T_STCK
                    + ' Where ASSET_CLS     = ''' + ASSET_CLS + ''''
                    + '   AND MTR_CD        = ''' + MTR_CD + ''''
                    + '   AND MTR_SUBCD     = ''' + MTR_SUBCD + ''''
                    + '   AND DTE           = ''' + DTE + '''';
               ExecSQL;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               if lsStep <> '' then
                    lsStep := lsStep + ' 오류입니다' + #13#10;
               ShowMessage (lsStep + E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

end.
