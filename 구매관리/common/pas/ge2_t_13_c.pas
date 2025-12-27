unit ge2_t_13_c;

interface

uses SysUtils,Windows,Messages,Classes,Controls,Forms, ADODB, Dialogs, Variants;


(*제제 사용부서입고*)
function SetInput(PUTIN_CLS, DEPT_CD, YR, SEQ, PUTIN_DTE, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, ID, USER_DATE ,StateFlg : String) : String;

(*생산재고통계*)
function SetGEPDTSTT(PROD_RAW_FLG, ASSET_CLS, PROD_CD, PROD_MTR_SUBCD, PROD_DTE : String;
                     PROD_SUM, LOSS_SUM, REAL_PROD, QUAN, REAL_USE, GAR_STCK, TOUT_QTY : Double) : Integer;


function ge2_t_13_000(PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	PUTIN_DTE: String;
	SUBJECT_NO: String;
	MstSave: String;
	ID: String;
	USER_DATE: String;
	MSTCNT: single;
	COUNT: single;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	LINE_NO: Variant;
	MGT_DEPT: Variant;
	oldQTY: Variant;
	QTY: Variant;
	StateFlg: Variant): LongInt;
function ge2_t_13_001(
 TRANSACTION : Boolean;
 PROD_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	MAK_DTE: String;
	PROD_ASSET_CLS: String;
	PROD_ODR_CD: String;
	PROD_ODR_SUBCD: String;
	PROD_MGT_DEPT: String;
	PROD_KND_CD: String;
	PROD_MAKE_WAY: String;
	PROD_AVAR: String;
	PROD_MGT_PERS: String;
	PROD_DTE: String;
	RAW_OUT_NO: String;
	PROD_IN_NO: String;
	PLAN_STCK: single;
	LOSS_STCK: single;
	GAR_STCK: single;
	REAL_PROD: single;
	oldPLAN_STCK: single;
	oldLOSS_STCK: single;
	oldGAR_STCK: single;
	oldREAL_PROD: single;
	ID: String;
	USER_DATE: String;
	MST_SAVE: String;
	COUNT: single;
	TOTCNT: single;
	LINE_NO: Variant;
	RAW_ASSET_CLS: Variant;
	RAW_MTR_CD: Variant;
	RAW_MTR_SUBCD: Variant;
	RAW_MGT_DEPT: Variant;
	AVAR_PERS: Variant;
	B_M_STCK: Variant;
	BASIC_USE: Variant;
	REAL_USE: Variant;
	QUAN: Variant;
	S_LOSS_STCK: Variant;
	S_GAR_STCK: Variant;
	oldREAL_USE: Variant;
	oldQUAN: Variant;
	oldS_LOSS_STCK: Variant;
	oldS_GAR_STCK: Variant;
	BOM_SAVE: Variant;
	CNT: single;
	QUAL_CHEC_CD: Variant;
	CHECER_ID: Variant;
	CHEC_YN: Variant;
	CHK_SAVE: Variant;
	WDST_SEQ: String;
	WDST_QTY: String;
	StateFlag: String): LongInt;
function ge2_t_13_002(PROD_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: Variant;
	MAK_DTE: Variant;
	PROD_DTE: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	MGT_DEPT: Variant;
	OUT_NO: Variant;
	IN_NO: Variant;
	PROD_MAKE_WAY: Variant;
	PROD_AVAR: Variant;
	PLAN_STCK: Variant;
	REAL_PROD: Variant;
	LOSS_STCK: Variant;
	old_PLAN: Variant;
	old_REAL: Variant;
	old_LOSS: Variant;
	MST_SAVE: Variant;
	COUNT: single;
	ID: String;
	USER_DATE: String;
	WDST_SEQ: Variant;
	StateFlg: Variant;
	WDST_QTY: Variant): LongInt;


implementation
uses DBT0, GECommon, GEFunc;



(*제제 사용부서입고*)
function SetInput(PUTIN_CLS, DEPT_CD, YR, SEQ, PUTIN_DTE, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT, QTY, ID, USER_DATE, StateFlg : String) : String;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsNextSeq : String;
   lsStep : String;
begin
   llRc := 0;
   lsStep := '';
   Result := IntToStr(llRc);
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      if StrToIntDef(SEQ, 0) = 0 then
      begin
         lsStep := '사용부서 입고전표번호 생성 ';
         lsNextSeq := get_nextSEQ(PUTIN_CLS, DEPT_CD, YR);  (*새로운 전표번호 생성*)
         if lsNextSeq = '0' then
         begin
            llRc := 0;
            Exit;
         end;
      end
      else
         lsNextSeq := SEQ;

      with ADOQuery9 do
      begin
         SQL.Clear;
         if StateFlg = 'I' then
         begin
            lsStep := '사용부서 입고공통 [GEUSDICT] 생성 ';
            SQL.Text := ' insert into GEUSDICT(PUTIN_CLS,                     '
                      + '                      DEPT_CD,                       '
                      + '                      YR,                            '
                      + '                      SEQ,                           '
                      + '                      PUTIN_DTE,                     '
                      + '                      MTR_CNT,                       '
                      + '                      ID,                            '
                      + '                      USER_DATE)                     '
                      + '               values( rtrim(''' + PUTIN_CLS   +''') '
                      + '                     , rtrim(''' + DEPT_CD     +''') '
                      + '                     , rtrim(''' + YR          +''') '
                      + '                     , '         + lsNextSeq
                      + '                     , rtrim(''' + PUTIN_DTE   +''') '
                      + '                     , 1                             '
                      + '                     , rtrim(''' + ID          +''') '
                      + '                     , rtrim(''' + USER_DATE   +''') ) ';

            lsStep := '사용부서 입고명세 [GEUSDIDT] 생성 ';
            SQL.Text := ' insert into GEUSDIDT(PUTIN_CLS,  '
                      + '                      DEPT_CD,    '
                      + '                      YR,         '
                      + '                      SEQ,        '
                      + '                      LINE_NO,    '
                      + '                      ASSET_CLS,  '
                      + '                      MTR_CD,     '
                      + '                      MTR_SUBCD,  '
                      + '                      QTY)        '
                      + '            values(   rtrim(''' + PUTIN_CLS + ''')'
                      + '                    , rtrim(''' + DEPT_CD   + ''')'
                      + '                    , rtrim(''' + YR        + ''')'
                      + '                    , '         + lsNextSeq
                      + '                    , 1                            '
                      + '                    , rtrim(''' + ASSET_CLS +  ''')'
                      + '                    , rtrim(''' + MTR_CD    +  ''')'
                      + '                    , rtrim(''' + MTR_SUBCD +  ''')'
                      + '                    , '         + QTY
                      + '                     )';
         end
         else if StateFlg = 'E' then
         begin
            lsStep := '사용부서 입고명세 [GEUSDIDT] 수정 ';
            SQL.Text := ' update  GEUSDIDT                                '
                      +  '   set  QTY       = '         + QTY
                      +  ' where  PUTIN_CLS = rtrim(''' + PUTIN_CLS + ''')'
                      +  '   and  DEPT_CD   = rtrim(''' + DEPT_CD   + ''')'
                      +  '   and  YR        = rtrim(''' + YR        + ''')'
                      +  '   and  SEQ       = '         + SEQ
                      +  '   and  ASSET_CLS = rtrim(''' + ASSET_CLS +  ''')'
                      +  '   and  MTR_CD    = rtrim(''' + MTR_CD    +  ''')'
                      +  '   and  MTR_SUBCD = rtrim(''' + MTR_SUBCD +  ''')';
         end
         else if StateFlg = 'D' then
         begin
            lsStep := '사용부서 입고공통 [GEUSDICT] 삭제 ';
            SQL.Text := ' delete	                                     '
                      + '  from GEUSDICT                                 '
                      + '  where  PUTIN_CLS      = ''' + PUTIN_CLS  + ''''
                      + '    and  DEPT_CD        = ''' + DEPT_CD    + ''''
                      + '    and  YR             = ''' + YR         + ''''
                      + '    and  SEQ            = '   + SEQ         ;


            lsStep := '사용부서 입고명세 [GEUSDIDT] 삭제 ';
            SQL.Text :=  ' delete                                         '
                      + '  from GEUSDIDT                                  '
                      +  ' where  PUTIN_CLS = rtrim(''' + PUTIN_CLS + ''')'
                      +  '   and  DEPT_CD   = rtrim(''' + DEPT_CD   + ''')'
                      +  '   and  YR        = rtrim(''' + YR        + ''')'
                      +  '   and  SEQ       = '         + SEQ    ;
         end;
         EXECSQL;
      end;
  except
      on E: Exception do
      begin
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;

   Result := lsNextSeq;
end;

(*생산재고통계*)
function SetGEPDTSTT(PROD_RAW_FLG, ASSET_CLS, PROD_CD, PROD_MTR_SUBCD, PROD_DTE : String;
                     PROD_SUM, LOSS_SUM, REAL_PROD, QUAN, REAL_USE, GAR_STCK, TOUT_QTY : Double) : Integer;
                   //생산량, Loss량, 실생산량=지시량, 사용량, 실사용량, 페기량, 불출량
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
         SQL.Clear;
         lsStep := '생산재고통계 테이블[GEPDTSTT] 조회';
         SQL.Text := ' select PROD_SUM from GEPDTSTT                      '
                   + '  where PROD_RAW_FLG   = ''' + PROD_RAW_FLG    + ''''
                   + '    and ASSET_CLS      = ''' + ASSET_CLS       + ''''
                   + '    and PROD_CD        = ''' + PROD_CD         + ''''
                   + '    and PROD_MTR_SUBCD = ''' + PROD_MTR_SUBCD  + ''''
                   + '    and PROD_DTE       = ''' + PROD_DTE        + '''';
         Open;

         if RecordCount > 0 then
         begin
            SQL.Clear;
            lsStep := '생산재고통계 테이블[GEPDTSTT] 수정';
            SQL.Text := ' update GEPDTSTT                                    '
                      + '    set PROD_SUM       = isnull((PROD_SUM  + ' +  FloatToStr(PROD_SUM)  + ' ), 0), '
                      + '      , LOSS_SUM       = isnull((LOSS_SUM  + ' +  FloatToStr(LOSS_SUM)  + ' ), 0), '
                      + '      , REAL_PROD      = isnull((REAL_PROD + ' +  FloatToStr(REAL_PROD) + ' ), 0), '
                      + '      , QUAN           = isnull((QUAN      + ' +  FloatToStr(QUAN)      + ' ), 0), '
                      + '      , REAL_USE       = isnull((REAL_USE  + ' +  FloatToStr(REAL_USE)  + ' ), 0), '
                      + '      , GAR_STCK       = isnull((GAR_STCK  + ' +  FloatToStr(GAR_STCK)  + ' ), 0), '
                      + '      , TOUT_QTY       = isnull((TOUT_QTY  + ' +  FloatToStr(TOUT_QTY)  + ' ), 0)  '
                      + '  where                                             '
                      + '        PROD_RAW_FLG   = ''' + PROD_RAW_FLG    + ''''
                      + '    and ASSET_CLS      = ''' + ASSET_CLS       + ''''
                      + '    and PROD_CD        = ''' + PROD_CD         + ''''
                      + '    and PROD_MTR_SUBCD = ''' + PROD_MTR_SUBCD  + ''''
                      + '    and PROD_DTE       = ''' + PROD_DTE        + '''';
            ExecSQL;
         end
         else
         begin
            SQL.Clear;
            lsStep := '생산재고통계 테이블[GEPDTSTT] 생성';
            SQL.Text := ' insert into GEPDTSTT(PROD_RAW_FLG,                       '
                      + '                      ASSET_CLS,                          '
                      + '                      PROD_CD,                            '
                      + '                      PROD_MTR_SUBCD,                     '
                      + '                      PROD_DTE,                           '
                      + '                      PROD_SUM,                           '
                      + '                      LOSS_SUM,                           '
                      + '                      REAL_PROD,                          '
                      + '                      QUAN,                               '
                      + '                      REAL_USE,                           '
                      + '                      GAR_STCK,                           '
                      + '                      TOUT_QTY)                           '
                      + '               values( rtrim(''' + PROD_RAW_FLG    + ''') '
                      + '                     , rtrim(''' + ASSET_CLS       + ''') '
                      + '                     , rtrim(''' + PROD_CD         + ''') '
                      + '                     , rtrim(''' + PROD_MTR_SUBCD  + ''') '
                      + '                     , rtrim(''' + PROD_DTE        + ''') '
                      + '                     , '         + FloatToStr(PROD_SUM  )
                      + '                     , '         + FloatToStr(LOSS_SUM  )
                      + '                     , '         + FloatToStr(REAL_PROD )
                      + '                     , '         + FloatToStr(QUAN      )
                      + '                     , '         + FloatToStr(REAL_USE  )
                      + '                     , '         + FloatToStr(GAR_STCK  )
                      + '                     , '         + FloatToStr(TOUT_QTY  )
                      + '                     )                                    ' ;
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



function ge2_t_13_000(PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	PUTIN_DTE: String;
	SUBJECT_NO: String;
	MstSave: String;
	ID: String;
	USER_DATE: String;
	MSTCNT: single;
	COUNT: single;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	LINE_NO: Variant;
	MGT_DEPT: Variant;
	oldQTY: Variant;
	QTY: Variant;
	StateFlg: Variant): LongInt;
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
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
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
   llRc := 1;
   Result := llRc;
end;

function ge2_t_13_001(
 TRANSACTION : Boolean;
 PROD_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	MAK_DTE: String;
	PROD_ASSET_CLS: String;
	PROD_ODR_CD: String;
	PROD_ODR_SUBCD: String;
	PROD_MGT_DEPT: String;
	PROD_KND_CD: String;
	PROD_MAKE_WAY: String;
	PROD_AVAR: String;
	PROD_MGT_PERS: String;
	PROD_DTE: String;
	RAW_OUT_NO: String;
	PROD_IN_NO: String;
	PLAN_STCK: single;
	LOSS_STCK: single;
	GAR_STCK: single;
	REAL_PROD: single;
	oldPLAN_STCK: single;
	oldLOSS_STCK: single;
	oldGAR_STCK: single;
	oldREAL_PROD: single;
	ID: String;
	USER_DATE: String;
	MST_SAVE: String;
	COUNT: single;
	TOTCNT: single;
	LINE_NO: Variant;
	RAW_ASSET_CLS: Variant;
	RAW_MTR_CD: Variant;
	RAW_MTR_SUBCD: Variant;
	RAW_MGT_DEPT: Variant;
	AVAR_PERS: Variant;
	B_M_STCK: Variant;
	BASIC_USE: Variant;
	REAL_USE: Variant;
	QUAN: Variant;
	S_LOSS_STCK: Variant;
	S_GAR_STCK: Variant;
	oldREAL_USE: Variant;
	oldQUAN: Variant;
	oldS_LOSS_STCK: Variant;
	oldS_GAR_STCK: Variant;
	BOM_SAVE: Variant;
	CNT: single;
	QUAL_CHEC_CD: Variant;
	CHECER_ID: Variant;
	CHEC_YN: Variant;
	CHK_SAVE: Variant;
	WDST_SEQ: String;
	WDST_QTY: String;
	StateFlag: String): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   lsStep, lsNextSEQ, lsNextSEQ_OUT, lsIN_NO, lsOUT_NO : String;
   liInx, liCnt: Integer;
   lfLoss, lfQuan, lfReal, lfGar : Double;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      if TRANSACTION then llRc := begin_work(ADOQuery9);    //새로운 TRANSACTION을 시작하는것일경우

       (* 생산지시 순번을 구한다 *)
      if (SEQ = '0') then
         lsNextSEQ := get_nextSEQ(PROD_CLS, DEPT_CD, YR)
      else
         lsNextSEQ := SEQ;
      with ADOQuery9 do
      begin
         (*제재입고*)
         lsIN_NO := SetInput('A',  DEPT_CD,  YR, PROD_IN_NO, PROD_DTE, PROD_ASSET_CLS, PROD_ODR_CD,
                             PROD_ODR_SUBCD, PROD_MGT_DEPT, FloatToStr(REAL_PROD), ID, USER_DATE, MST_SAVE);
         if lsIN_NO = '0' then
         begin
            if TRANSACTION then llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         lsIN_NO  := 'A' + ConCatDept(DEPT_CD)+ YR + lsIN_NO;
         
         (*불출번호 조회*)
         if RAW_OUT_NO = '0' then
            lsNextSEQ_OUT := get_nextSEQ('B', DEPT_CD, YR)
         else
            lsNextSEQ_OUT := RAW_OUT_NO ;   
         if lsNextSEQ_OUT = '0' then
         begin
            if TRANSACTION then llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         lsOUT_NO := 'B' + ConCatDept(DEPT_CD)+ YR + lsNextSEQ_OUT ;

         SQL.Clear;
         if MST_SAVE = 'I' then
         begin
            SQL.Clear;
            lsStep := '생산지시 테이블[GEPDTORT] 생성';
            SQL.Text := ' insert into GEPDTORT(PROD_CLS,                            '
                      + '                      DEPT_CD,                             '
                      + '                      YR,                                  '
                      + '                      SEQ,                                 '
                      + '                      MAK_DTE,                             '
                      + '                      ASSET_CLS,                           '
                      + '                      PROD_ODR_CD,                         '
                      + '                      PROD_ODR_SUBCD,                      '
                      + '                      PROD_KND_CD,                         '
                      + '                      PROD_MAKE_WAY,                       '
                      + '                      PROD_AVAR,                           '
                      + '                      PROD_MGT_PERS,                       '
                      + '                      PROD_DTE,                            '
                      + '                      RAW_OUT_NO,                          '
                      + '                      PROD_IN_NO,                          '
                      + '                      PLAN_STCK,                           '
                      + '                      LOSS_STCK,                           '
                      + '                      GAR_STCK,                            '
                      + '                      REAL_PROD,                           '
                      + '                      ID,                                  '
                      + '                      USER_DATE                            '
                      + '                      )                                    '
                      + '              values ( rtrim(''' + PROD_CLS         + ''') '
                      + '                     , rtrim(''' + DEPT_CD          + ''') '
                      + '                     , rtrim(''' + YR               + ''') '
                      + '                     , '         + lsNextSEQ
                      + '                     , rtrim(''' + MAK_DTE          + ''') '
                      + '                     , rtrim(''' + PROD_ASSET_CLS   + ''') '
                      + '                     , rtrim(''' + PROD_ODR_CD      + ''') '
                      + '                     , rtrim(''' + PROD_ODR_SUBCD   + ''') '
                      + '                     , rtrim(''' + PROD_KND_CD      + ''') '
                      + '                     , rtrim(''' + PROD_MAKE_WAY    + ''') '
                      + '                     , rtrim(''' + PROD_AVAR        + ''') '
                      + '                     , rtrim(''' + PROD_MGT_PERS    + ''') '
                      + '                     , rtrim(''' + PROD_DTE         + ''') '
                      + '                     , rtrim(''' + lsOUT_NO         + ''') '
                      + '                     , rtrim(''' + lsIN_NO          + ''') '
                      + '                     , '         + FloatTostr(PLAN_STCK )
                      + '                     , '         + FloatTostr(LOSS_STCK )
                      + '                     , '         + FloatTostr(GAR_STCK  )
                      + '                     , '         + FloatTostr(REAL_PROD )
                      + '                     , rtrim(''' + ID               + ''') '
                      + '                     , rtrim(''' + USER_DATE        + ''') '
                      + '                      )                                    ';
            ExecSQL;

            SQL.Clear;
            lsStep := '사용부서 불출공통 [GEUSDOCT] 생성 ';
            SQL.Text := ' insert into GEUSDOCT(TOUT_CLS,                       '
                      + '                      DEPT_CD,                        '
                      + '                      YR,                             '
                      + '                      SEQ,                            '
                      + '                      RECE_DEPT_CD,                   '
                      + '                      TOUT_DTE,                       '
                      + '                      BACK_YN,                        '
                      + '                      MTR_CNT,                        '
                      + '                      TOUT_CLS_CD,                    '
                      + '                      ID,                             '
                      + '                      USER_DATE )                     '
                      + '               values( ''B''                          '
                      + '                     , rtrim(''' + DEPT_CD      + ''')'
                      + '                     , rtrim(''' + YR           + ''')'
                      + '                     ,         ' + lsNextSEQ_OUT
                      + '                     , rtrim(''' + DEPT_CD      + ''')'
                      + '                     , rtrim(''' + PROD_DTE     + ''')'
                      + '                     , ''N''                          '
                      + '                     ,         ' + FloatToStr(TOTCNT)
                      + '                     , ''Z''                          '
                      + '                     , rtrim(''' + ID           + ''')'
                      + '                     , rtrim(''' + USER_DATE    + ''')'
                      + '                     )                                ';
            ExecSQL;
            lfLoss := LOSS_STCK;
            lfQuan := PLAN_STCK;
            lfReal := REAL_PROD;
            lfGar  := GAR_STCK;

         end
         else if MST_SAVE = 'E' then
         begin
            SQL.Clear;
            lsStep := '생산지시 테이블 [GEPDTORT] 수정 ';
            SQL.Text := ' update GEPDTORT                                          '
                      + '    set PLAN_STCK     = '         + FloatToStr(PLAN_STCK)
                      + '      , LOSS_STCK     = '         + FloatToStr(LOSS_STCK)
                      + '      , GAR_STCK      = '         + FloatToStr(GAR_STCK )
                      + '      , REAL_PROD     = '         + FloatToStr(REAL_PROD)
                      + '      , PROD_MAKE_WAY = rtrim(''' + PROD_MAKE_WAY  + ''') '
                      + '      , PROD_AVAR     = rtrim(''' + PROD_AVAR      + ''') '
                      + '   where                                                  '
                      + '        PROD_CLS      = ''' + PROD_CLS   + '''            '
                      + '    and DEPT_CD       = ''' + DEPT_CD    + '''            '
                      + '    and YR            = ''' + YR         + '''            '
                      + '    and SEQ           = '   + lsNextSEQ                   ;
            ExecSQL;

            SQL.Clear;
            lsStep := '사용부서 불출공통 [GEUSDOCT] 수정 ';
            SQL.Text := ' update GEUSDOCT                            '
                      + '   set MTR_CNT     =   ' + FloatToStr(TOTCNT)
                      + ' where TOUT_CLS    = ''B''                  '
                      + '   and DEPT_CD     = ''' + DEPT_CD     + ''''
                      + '   and YR          = ''' + YR          + ''''
                      + '   and SEQ         =   ' + lsNextSEQ_OUT          ;

            ExecSQL;
            lfLoss := LOSS_STCK - oldLOSS_STCK;
            lfQuan := PLAN_STCK - oldPLAN_STCK;
            lfReal := REAL_PROD - oldREAL_PROD;
            lfGar  := GAR_STCK  - oldGAR_STCK;
         end
         else if MST_SAVE = 'D' then
         begin
            SQL.Clear;
            lsStep := '생산지시 테이블[GEPDTORT] 삭제';
            SQL.Text := ' delete from GEPDTORT                                     '
                      + '   where                                                  '
                      + '        PROD_CLS      = ''' + PROD_CLS   + '''            '
                      + '    and DEPT_CD       = ''' + DEPT_CD    + '''            '
                      + '    and YR            = ''' + YR         + '''            '
                      + '    and SEQ           = '   + lsNextSEQ                   ;
            ExecSQL;

            SQL.Clear;
            lsStep := '사용부서 불출공통 [GEUSDOCT] 삭제 ';
            SQL.Text := ' delete from GEUSDOCT                       '
                      + ' where TOUT_CLS    = ''B''                  '
                      + '   and DEPT_CD     = ''' + DEPT_CD     + ''''
                      + '   and YR          = ''' + YR          + ''''
                      + '   and SEQ         =   ' + lsNextSEQ_OUT    ;
            ExecSQL;
            lfLoss := LOSS_STCK * -1;
            lfQuan := PLAN_STCK * -1;
            lfReal := REAL_PROD * -1;
            lfGar  := GAR_STCK  * -1;
         end;

         (*생산재고통계*)
         llRc := SetGEPDTSTT('1', PROD_ASSET_CLS, PROD_ODR_CD, PROD_ODR_SUBCD, PROD_DTE,
                             lfReal, lfLoss, lfQuan, 0, 0, lfGar, 0);
                             //생산량, Loss량, 실생산량=지시량, 사용량, 실사용량, 페기량, 불출량
         if llRc < 1 then
         begin
            if TRANSACTION then llRc := rollback_work(ADOQuery9);
            Exit;
         end;
         if (COUNT > CNT) then
            liCnt := StrToInt(FloatToStr(COUNT))
         else
            liCnt := StrToInt(FloatToStr(CNT));

         for liInx := 0 to liCnt do
         begin
             (* 원료 *)
            if liInx < StrToInt(FloatToStr(COUNT)) then
            begin
               if BASIC_USE  [liInx] = '' then BASIC_USE  [liInx] := '0';
               if REAL_USE   [liInx] = '' then REAL_USE   [liInx] := '0';
               if QUAN       [liInx] = '' then QUAN       [liInx] := '0';
               if S_LOSS_STCK[liInx] = '' then S_LOSS_STCK[liInx] := '0';
               if S_GAR_STCK [liInx] = '' then S_GAR_STCK [liInx] := '0';
               if B_M_STCK   [liInx] = '' then B_M_STCK   [liInx] := '0'; 

               if BOM_SAVE[liInx] = 'I' then
               begin
                  SQL.Clear;
                  lsStep := '생산지시명세 테이블[GEPDTODT] 생성';
                  SQL.Text := ' insert into GEPDTODT(PROD_CLS,                           '
                            + '                      DEPT_CD,                            '
                            + '                      YR,                                 '
                            + '                      SEQ,                                '
                            + '                      ASSET_CLS,                          '
                            + '                      RAW_MTR_CD,                         '
                            + '                      RAW_MTR_SUBCD,                      '
                            + '                      AVAR_PERS,                          '
                            + '                      BASIC_USE,                          '
                            + '                      REAL_USE,                           '
                            + '                      QUAN,                               '
                            + '                      LOSS_STCK,                          '
                            + '                      GAR_STCK)                           '
                            + '             values (  rtrim(''' + PROD_CLS        + ''') '
                            + '                     , rtrim(''' + DEPT_CD         + ''') '
                            + '                     , rtrim(''' + YR              + ''') '
                            + '                     , '         + lsNextSEQ
                            + '                     , rtrim(''' + RAW_ASSET_CLS[liInx]   + ''') '
                            + '                     , rtrim(''' + RAW_MTR_CD   [liInx]   + ''') '
                            + '                     , rtrim(''' + RAW_MTR_SUBCD[liInx]   + ''') '
                            + '                     , rtrim(''' + AVAR_PERS    [liInx]   + ''') '
                            + '                     , '         + BASIC_USE  [liInx]
                            + '                     , '         + REAL_USE   [liInx]
                            + '                     , '         + QUAN       [liInx]
                            + '                     , '         + S_LOSS_STCK[liInx]
                            + '                     , '         + S_GAR_STCK [liInx]
                            + '                    )                                     ';
                  ExecSQL;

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
                            + '                      REAL_STCK)                    '
                            + '             values(  ''B''                         '
                            + '                    , rtrim(''' + DEPT_CD    + ''') '
                            + '                    , rtrim(''' + YR         + ''') '
                            + '                    ,         ' + lsNextSeq_OUT
                            + '                    ,         ' + LINE_NO  [liInx]
                            + '                    , rtrim(''' + RAW_ASSET_CLS[liInx]  + ''') '
                            + '                    , rtrim(''' + RAW_MTR_CD   [liInx]  + ''') '
                            + '                    , rtrim(''' + RAW_MTR_SUBCD[liInx]  + ''') '
                            + '                    ,         ' + QUAN         [liInx]
                            + '                    ,         ' + B_M_STCK     [liInx]  + '  ) ';

                  ExecSQL;

                  lfLoss := StrToFloatDef(S_LOSS_STCK[liInx],0);
                  lfQuan := StrToFloatDef(QUAN       [liInx],0);
                  lfReal := StrToFloatDef(REAL_USE   [liInx],0);
                  lfGar  := StrToFloatDef(S_GAR_STCK [liInx],0);
               end
               else if BOM_SAVE[liInx] = 'E' then
               begin
                  SQL.Clear;
                  lsStep := '생산지시명세 테이블[GEPDTODT] 수정';
                  SQL.Text := ' update GEPDTODT                                      '
                            + '    set AVAR_PERS     = ''' + AVAR_PERS  [liInx] + ''''
                            + '      , REAL_USE      = '   + REAL_USE   [liInx]
                            + '      , QUAN          = '   + QUAN       [liInx]
                            + '      , LOSS_STCK     = '   + S_LOSS_STCK[liInx]
                            + '      , GAR_STCK      = '   + S_GAR_STCK [liInx]
                            + '  where PROD_CLS      = ''' + PROD_CLS             + ''''
                            + '    and DEPT_CD       = ''' + DEPT_CD              + ''''
                            + '    and YR            = ''' + YR                   + ''''
                            + '    and SEQ           = '   + lsNextSEQ
                            + '    and ASSET_CLS     = ''' + RAW_ASSET_CLS[liInx] + ''''
                            + '    and RAW_MTR_CD    = ''' + RAW_MTR_CD   [liInx] + ''''
                            + '    and RAW_MTR_SUBCD = ''' + RAW_MTR_SUBCD[liInx] + '''';
                  ExecSQL;

                  SQL.Clear;
                  lsStep := '사용부서 불출명세 [GEUSDODT] 수정 ';
                  SQL.Text := ' update GEUSDODT                         '
                            + '   set QTY       = '   + QUAN     [liInx]
                            + ' where TOUT_CLS  = ''B''                 '
                            + '   and DEPT_CD   = ''' + DEPT_CD    + ''''
                            + '   and YR        = ''' + YR         + ''''
                            + '   and SEQ       = '   + lsNextSEQ_OUT
                            + '   and ASSET_CLS = ''' + RAW_ASSET_CLS[liInx]  + ''''
                            + '   and MTR_CD    = ''' + RAW_MTR_CD   [liInx]  + ''''
                            + '   and MTR_SUBCD = ''' + RAW_MTR_SUBCD[liInx]  + '''' ;

                  ExecSQL;

                  lfLoss := StrToFloatDef(S_LOSS_STCK[liInx], 0) - StrToFloatDef(oldS_LOSS_STCK[liInx], 0);
                  lfQuan := StrToFloatDef(QUAN       [liInx], 0) - StrToFloatDef(oldQUAN       [liInx], 0);
                  lfReal := StrToFloatDef(REAL_USE   [liInx], 0) - StrToFloatDef(oldREAL_USE   [liInx], 0);
                  lfGar  := StrToFloatDef(S_GAR_STCK [liInx], 0) - StrToFloatDef(oldS_GAR_STCK [liInx], 0);

               end
               else if BOM_SAVE[liInx] = 'D' then
               begin
                  SQL.Clear;
                  lsStep := '생산지시명세 테이블[GEPDTODT] 삭제';
                  SQL.Text := ' delete from GEPDTODT                                '
                            + '  where PROD_CLS      = ''' + PROD_CLS             + ''''
                            + '    and DEPT_CD       = ''' + DEPT_CD              + ''''
                            + '    and YR            = ''' + YR                   + ''''
                            + '    and SEQ           = '   + lsNextSEQ
                            + '    and ASSET_CLS     = ''' + RAW_ASSET_CLS[liInx] + ''''
                            + '    and RAW_MTR_CD    = ''' + RAW_MTR_CD   [liInx] + ''''
                            + '    and RAW_MTR_SUBCD = ''' + RAW_MTR_SUBCD[liInx] + '''';
                  ExecSQL;

                  SQL.Clear;
                  lsStep := '사용부서 불출명세 [GEUSDODT] 삭제 ';
                  SQL.Text := ' delete from GEUSDODT                    '
                            + ' where TOUT_CLS  = ''B''                 '
                            + '   and DEPT_CD   = ''' + DEPT_CD    + ''''
                            + '   and YR        = ''' + YR         + ''''
                            + '   and SEQ       = '   + lsNextSEQ_OUT
                            + '   and ASSET_CLS = ''' + RAW_ASSET_CLS[liInx]  + ''''
                            + '   and MTR_CD    = ''' + RAW_MTR_CD   [liInx]  + ''''
                            + '   and MTR_SUBCD = ''' + RAW_MTR_SUBCD[liInx]  + '''' ;

                  ExecSQL;

                  lfLoss := StrToFloatDef(S_LOSS_STCK[liInx], 0) * -1;
                  lfQuan := StrToFloatDef(QUAN       [liInx], 0) * -1;
                  lfReal := StrToFloatDef(REAL_USE   [liInx], 0) * -1;
                  lfGar  := StrToFloatDef(S_GAR_STCK [liInx], 0) * -1;
               end;

               (*생산재고통계*)
               llRc := SetGEPDTSTT('2', RAW_ASSET_CLS[liInx], RAW_MTR_CD[liInx], RAW_MTR_SUBCD[liInx], PROD_DTE,
                                   0, lfLoss, 0, lfQuan, lfReal, lfGar, lfQuan);
                                   //생산량, Loss량, 실생산량=지시량, 사용량, 실사용량, 페기량, 불출량
               if llRc < 1 then
               begin
                  if TRANSACTION then llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end;  (*end- if i < COUNT*)

            if liInx < CNT then
            begin
               if CHK_SAVE[liInx] = 'I' then
               begin
                  SQL.Clear;
                  lsStep := '생산품질관리 테이블[GEPDTQMT] 생성';
                  SQL.Text := ' insert into GEPDTQMT(PROD_CLS,                              '
                            + '                      DEPT_CD,                               '
                            + '                      YR,                                    '
                            + '                      SEQ,                                   '
                            + '                      QUAL_CHEC_CD,                          '
                            + '                      CHECER_ID,                             '
                            + '                      CHEC_YN)                               '
                            + '             values (  rtrim(''' + PROD_CLS           + ''') '
                            + '                     , rtrim(''' + DEPT_CD            + ''') '
                            + '                     , rtrim(''' + YR                 + ''') '
                            + '                     , '         + lsNextSEQ
                            + '                     , rtrim(''' + QUAL_CHEC_CD[liInx] + ''')'
                            + '                     , rtrim(''' + CHECER_ID   [liInx] + ''')'
                            + '                     , rtrim(''' + CHEC_YN     [liInx] + ''')'
                            + '                     )                                       ';
                  ExecSQL;
               end
               else if CHK_SAVE[liInx] = 'E' then
               begin
                  SQL.Clear;
                  lsStep := '생산품질관리 테이블[GEPDTQMT] 수정';                  
                  SQL.Text := ' update  GEPDTQMT                                           ' 
                            + '    set  CHECER_ID    = rtrim(''' + CHECER_ID[liInx] + ''') '
                            + '      ,  CHEC_YN      = rtrim(''' + CHEC_YN  [liInx] + ''') '
                            + '  where PROD_CLS      = ''' + PROD_CLS               + ''''
                            + '    and DEPT_CD       = ''' + DEPT_CD                + ''''
                            + '    and YR            = ''' + YR                     + ''''
                            + '    and SEQ           = '   + lsNextSEQ
                            + '    and QUAL_CHEC_CD  = ''' + QUAL_CHEC_CD[liInx]    + '''';
                  ExecSQL;

               end
               else if CHK_SAVE[liInx] = 'D' then
               begin
                  SQL.Clear;
                  lsStep := '생산품질관리 테이블[GEPDTQMT] 삭제';
                  SQL.Text := ' delete from  GEPDTQMT                                      '
                            + '  where PROD_CLS      = ''' + PROD_CLS               + ''''
                            + '    and DEPT_CD       = ''' + DEPT_CD                + ''''
                            + '    and YR            = ''' + YR                     + ''''
                            + '    and SEQ           = '   + lsNextSEQ
                            + '    and QUAL_CHEC_CD  = ''' + QUAL_CHEC_CD[liInx]    + '''';
                  ExecSQL;
               end;

            end; (*end - if i < CNT*)
         end;
      
      end;
  except
      on E: Exception do
      begin
         if TRANSACTION then llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10 ;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   if TRANSACTION then  llRc := commit_work(ADOQuery9);
   llRc := StrToInt(lsNextSEQ);
   Result := llRc;
end;

function ge2_t_13_002(PROD_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: Variant;
	MAK_DTE: Variant;
	PROD_DTE: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	MGT_DEPT: Variant;
	OUT_NO: Variant;
	IN_NO: Variant;
	PROD_MAKE_WAY: Variant;
	PROD_AVAR: Variant;
	PLAN_STCK: Variant;
	REAL_PROD: Variant;
	LOSS_STCK: Variant;
	old_PLAN: Variant;
	old_REAL: Variant;
	old_LOSS: Variant;
	MST_SAVE: Variant;
	COUNT: single;
	ID: String;
	USER_DATE: String;
	WDST_SEQ: Variant;
	StateFlg: Variant;
	WDST_QTY: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   lsStep : String;
   liInx,lijnx, liRawCnt, liChecCnt : Integer;
   lfQty : Double;
   LINE_NO,   RAW_ASSET_CLS, RAW_MTR_CD, RAW_MTR_SUBCD, RAW_MGT_DEPT,
   AVAR_PERS, B_M_STCK,      BASIC_USE,  QUAN,          RawZero,      QUAL_CHEC_CD,
   StateIns,  StateDel,      ChecIns,    ChecDel,       CHECER_ID,    CHEC_YN,
   StateUpd,  BomState,      ChecState,  oldPlan : Variant;

begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for liInx := 0 to StrToInt(FloatToStr(COUNT))-1 do
         begin
            if MST_SAVE[liInx] = 'I' then
            begin
               lfQty := StrToFloat(PLAN_STCK[liInx]);
            end
            else if MST_SAVE[liInx] = 'I' then
            begin
               lfQty := StrToFloat(old_PLAN[liInx])-StrToFloat(PLAN_STCK[liInx]);
            end
            else if MST_SAVE[liInx] = 'I' then
            begin
               lfQty := 0;
            end ;

            Close;
            SQL.Clear;
            lsStep := ' 생산BOMSUB 테이블[GEPDTBST] 조회';
            SQL.Text := ' select  A.RAW_ASSET_CLS                                  RAW_ASSET_CLS , '   
                      + '         A.RAW_MTR_CD                                     RAW_MTR_CD    , '
                      + '         A.RAW_MTR_SUBCD                                  RAW_MTR_SUBCD , '
                      + '         A.BASIC_USE                                      BASIC_USE     , '
                      + '         B.MGT_DEPT                                       MGT_DEPT      , '
                      + '         C.B_M_STCK_QTY                                   B_M_STCK_QTY  , '
                      + '         (A.BASIC_USE * ' + PLAN_STCK[liInx] + ')         REAL_QTY,       '
                      + '         (A.BASIC_USE * ' + old_PLAN [liInx] + ')         oldQty,         '
                      + '         ''''                                             AA,             '
                      + '         ''0''                                            BB,             '
                      + '         ''I''                                            EE,             '
                      + '         ''E''                                            CC,             '
                      + '         ''D''                                            DD              '
                      + ' from    GEPDTBST A, GEMTCDIT B, GEUSDLDT C                               '
                      + ' where   A.PROD_ASSET_CLS = ''' + ASSET_CLS[liInx] + '''                  '
                      + '   and   A.PROD_CD        = ''' + MTR_CD   [liInx] + '''                  '
                      + '   and   A.PROD_MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''                  '
                      + '   and   B.ASSET_CLS      = A.RAW_ASSET_CLS                               '
                      + '   and   B.MTR_CD         = A.RAW_MTR_CD                                  '
                      + '   and   B.MTR_SUBCD      = A.RAW_MTR_SUBCD                               '
                      + '   and   C.B_M_STCK_QTY  >= (A.BASIC_USE * ' + PLAN_STCK[liInx] + ' )     '
                      + '   and   C.USE_DEPT_CD    = ''' + DEPT_CD          + '''                  '
//2005-01-15                      + '   and   C.MANA_DEPT_CD   = B.MGT_DEPT                                    '
                      + '   and   C.ASSET_CLS      = A.RAW_ASSET_CLS                               '
                      + '   and   C.MTR_CD         = A.RAW_MTR_CD                                  '
                      + '   and   C.MTR_SUBCD      = A.RAW_MTR_SUBCD                               '
                      + '   and   C.DTE            =                                               '
                      + '                 (select max(EE.DTE)                                      '
                      + '                  from   GEUSDLDT EE                                      '
                      + '                  where                                                   '
                      + '                         EE.USE_DEPT_CD    = C.USE_DEPT_CD                '
//2005-01-15                      + '                     and EE.MANA_DEPT_CD   = B.MGT_DEPT                   '
                      + '                     and EE.ASSET_CLS      = A.RAW_ASSET_CLS              '
                      + '                     and EE.MTR_CD         = A.RAW_MTR_CD                 '
                      + '                     and EE.MTR_SUBCD      = A.RAW_MTR_SUBCD              '
                      + '                     and EE.DTE            <= ''' + MAK_DTE[liInx] + '''  '
                      + '                 )                                                        ';
            Open;          

            liRawCNT := RecordCount;
            if liRawCNT = 0 then
            begin
               Showmessage('생산BOMSUB 데이터가 없습니다.');
               llRc := Rollback_Work(ADOQuery9);
               Exit;
            end;

            LINE_NO               := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            RAW_ASSET_CLS         := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            RAW_MTR_CD            := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            RAW_MTR_SUBCD         := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            BASIC_USE             := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            RAW_MGT_DEPT          := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            B_M_STCK              := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            QUAN                  := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            oldPlan               := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            AVAR_PERS             := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            RawZero               := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            StateIns              := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            StateUpd              := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            StateDel              := VarArrayCreate([0, liRawCNT-1], VarOleStr);
            BomState              := VarArrayCreate([0, liRawCNT-1], VarOleStr);


            lijnx := 0;
            First;
            while Not (EOF) do
            begin
   
               LINE_NO      [lijnx]  := IntToStr(lijnx+1);
               RAW_ASSET_CLS[lijnx]  := FieldByName('RAW_ASSET_CLS').AsString;
               RAW_MTR_CD   [lijnx]  := FieldByName('RAW_MTR_CD').AsString;
               RAW_MTR_SUBCD[lijnx]  := FieldByName('RAW_MTR_SUBCD').AsString;
               BASIC_USE    [lijnx]  := FieldByName('BASIC_USE').AsFloat;
               RAW_MGT_DEPT [lijnx]  := FieldByName('MGT_DEPT').AsString;
               B_M_STCK     [lijnx]  := FieldByName('B_M_STCK_QTY').AsFloat;
               QUAN         [lijnx]  := FieldByName('REAL_QTY').AsFloat;
               oldPlan      [lijnx]  := FieldByName('oldQty').AsFloat;
               AVAR_PERS    [lijnx]  := FieldByName('AA').AsString;
               RawZero      [lijnx]  := FieldByName('BB').AsString;
               StateIns     [lijnx]  := FieldByName('EE').AsString;
               StateUpd     [lijnx]  := FieldByName('CC').AsString;
               StateDel     [lijnx]  := FieldByName('DD').AsString;
               Inc(lijnx);
               Next;
            end;


            Close;
            SQL.Clear;
            lsStep := ':생산품질SUB 테이블[GEPDTQTT] 조회';
            SQL.Text := ' select  QUAL_CHEC_CD,                                 '
                      + '         convert(varchar, ''''  )  AA,                 '
                      + '         convert(varchar, ''Y'' )  BB,                 '
                      + '         convert(varchar, ''I'' )  CC,                 '
                      + '         convert(varchar, ''D'' )  DD                  '
                      + '  from   GEPDTQTT                                      '
                      + ' where   ASSET_CLS      =  ''' + ASSET_CLS[liInx] + ''''
                      + '   and   PROD_MTR_CD    =  ''' + MTR_CD[liInx]    + ''''
                      + '   and   PROD_MTR_SUBCD =  ''' + MTR_SUBCD[liInx] + '''';
            Open;
    
            liChecCNT := RecordCount;
            if liChecCNT = 0 then
            begin
               Showmessage(':생산품질SUB 데이터가 없습니다.');
               llRc := Rollback_Work(ADOQuery9);
               Exit;   
            end;

            QUAL_CHEC_CD   := VarArrayCreate([0, liChecCNT -1 ], VarOleStr);
            CHECER_ID      := VarArrayCreate([0, liChecCNT -1 ], VarOleStr);
            CHEC_YN        := VarArrayCreate([0, liChecCNT -1 ], VarOleStr);
            ChecIns        := VarArrayCreate([0, liChecCNT -1 ], VarOleStr);
            ChecDel        := VarArrayCreate([0, liChecCNT -1 ], VarOleStr);
            ChecState      := VarArrayCreate([0, liChecCNT -1 ], VarOleStr);
            lijnx := 0;
            First;
            while Not (EOF) do
            begin
               QUAL_CHEC_CD    [lijnx]  := FieldByName('QUAL_CHEC_CD').AsString;
               CHECER_ID       [lijnx]  := FieldByName('AA').AsString;
               CHEC_YN         [lijnx]  := FieldByName('BB').AsString;
               ChecIns         [lijnx]  := FieldByName('CC').AsString;
               ChecDel         [lijnx]  := FieldByName('DD').AsString;
               Inc(lijnx);
               Next;
            end;

            if MST_SAVE[liInx] = 'I' then
            begin
               BomState  := StateIns;
               ChecState := ChecIns;
            end
            else if MST_SAVE[liInx] = 'I' then
            begin
               if (old_PLAN[liInx] <> PLAN_STCK[liInx] ) then (* 다를경우만 명세 수정 *)
                  BomState := StateUpd
               else
                  BomState := AVAR_PERS;

               ChecState := CHECER_ID;  (* 공백인 데이타 *)
            end
            else if MST_SAVE[liInx] = 'I' then
            begin
               BomState  := StateDel;
               ChecState := ChecDel;
            end ;

            llRc := ge2_t_13_001(   FALSE,
                                    PROD_CLS,
                                    DEPT_CD,
                                    YR,
                                    SEQ [liInx],
                                    MAK_DTE [liInx],
                                    ASSET_CLS [liInx],
                                    MTR_CD [liInx],
                                    MTR_SUBCD [liInx],
                                    MGT_DEPT [liInx],
                                    '1',
                                    PROD_MAKE_WAY [liInx],
                                    PROD_AVAR [liInx],
                                    ID,
                                    PROD_DTE [liInx],
                                    OUT_NO [liInx],
                                    IN_NO [liInx],
                                    StrToFloatDef(PLAN_STCK [liInx],0),
                                    StrToFloatDef(LOSS_STCK [liInx],0),
                                    0,
                                    StrToFloatDef(REAL_PROD [liInx],0),
                                    StrToFloatDef(old_PLAN [liInx] ,0),
                                    StrToFloatDef(old_LOSS [liInx] ,0),
                                    0,
                                    StrToFloatDef(old_REAL [liInx] ,0),
                                    ID,
                                    USER_DATE,
                                    MST_SAVE [liInx],
                                    liRawCNT,
                                    liRawCNT,
                                    LINE_NO,
                                    RAW_ASSET_CLS,
                                    RAW_MTR_CD,
                                    RAW_MTR_SUBCD,
                                    RAW_MGT_DEPT,
                                    AVAR_PERS,
                                    B_M_STCK,
                                    BASIC_USE,
                                    QUAN,
                                    QUAN,
                                    RawZero,
                                    RawZero,
                                    oldPlan,
                                    oldPlan,
                                    RawZero,
                                    RawZero,
                                    BomState,
                                    liChecCNT,
                                    QUAL_CHEC_CD,
                                    CHECER_ID,
                                    CHEC_YN,
                                    ChecState,
                                    WDST_SEQ [liInx],   (* 증류수 순번 *)
                                    WDST_QTY [liInx],   (* 증류수 수량(필요량) *)
                                    StateFlg            (* 증류수 작업구분(I 추가, D 삭제) *)
                                    );
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               Exit;
            end;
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
   llRc := 1;
   Result := llRc;
end;

end.

