unit ge1_t_06_c;

interface

uses SysUtils,Windows,Messages,Classes,Controls,Forms, ADODB, Dialogs, Variants;

//선납 반납불출
function ins_GESOTCMT (TOUT_CLS,DEPT_CD,YR,SEQ,RECE_DEPT_CD,SUB_DOC_NO,
                       TOUT_DTE,MTR_CNT,TOT_MONY,TOUT_CLS_CD,BACK_RSN,ID,USER_DATE,IP_SEQ : String) : Integer;
function ins_GESOTDET (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY : String) : Integer;


(*자산관리부불출공통  테이블 생성 *)
function ins_GEMDPOCT (TOUT_CLS,DEPT_CD,YR,SEQ,RECE_DEPT_CD,SUB_DOC_NO,
                       TOUT_DTE,MTR_CNT,TOUT_CLS_CD, ID,USER_DATE,IP_SEQ : String) : Integer;

(*자산관리부불출공통  테이블 수정 *)
function upd_GEMDPOCT (RECE_DEPT_CD ,SUB_DOC_NO,TOUT_DTE, MTR_CNT, TOUT_CLS_CD,
                       ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;
//선납           
function upd_GESOTCMT (RECE_DEPT_CD ,SUB_DOC_NO,TOUT_DTE, MTR_CNT,TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
                       BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;

(*자산관리부불출공통  테이블 삭제 *)
function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;
//선납
function del_GESOTCMT (TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;

(*자산관리부불출명세  테이블 수정 *)
function upd_GEMDPODT (ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,REAL_QTY, DMD_QTY,TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;
//선납
function upd_GESOTDET (ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY,TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;

(*자산관리부불출명세  테이블 삭제 *)
function del_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;
//선납
function del_GESOTDET (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;

(*자산관리부불출명세  테이블 생성 *)
function ins_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY,REAL_QTY : String) : Integer;
(*신규전표 번호 생성*)
function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR : String) : String;

(*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)
function sel_GEMDPICT(MGT_CLS,		MGT_DEPT_CD,			MGT_YR, MGT_SEQ : String;
                      var IN_CLS : String; var IN_DEPT : String; var IN_YR : String; var IN_SEQ : String) : Integer;

(*사용부서불출공통 수정*)
function upd_GEUSDOCT(BACK_YN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ : String):Integer;

(*입고명세 테이블 Update*)
function upd_GEMDPIDT(QTY, PRC, PUTIN_MONY,PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO : String) : Integer;

(*입고공통 테이블 Update*)
function upd_GEMDPICT(PUTIN_DTE,TOT_MONY,MTR_CNT,PUTIN_CLS_CD,DELAY_DAYS,PLACE,
                       ID,USER_DATE,PUTIN_CLS,DEPT_CD,YR,SEQ : String) : Integer;
(*입고공통 테이블 insert*)
function ins_GEMDPICT(PUTIN_CLS,  DEPT_CD,  YR,  SEQ,  SEND_DEPT_CD,  VENDOR_CD,		SUB_DOC_NO,
                      	PUTIN_DTE,  TOT_MONY,  MTR_CNT,  PUTIN_CLS_CD,  BACK_RSN,  PLACE,  ID,  USER_DATE: String) : Integer;
(*입고명세 테이블 insert*)
function ins_GEMDPIDT(	PUTIN_CLS,	DEPT_CD,	YR,SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                        QTY,	PRC,PUTIN_MONY, MAKER_CD, CONT_POINT_QTY : String) : Integer;
(*입고명세 테이블 삭제*)
function del_GEMDPIDT(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;

(*입고공통 테이블 삭제*)
function del_GEMDPICT(PUTIN_CLS,DEPT_CD,YR,SEQ : String) : Integer;

function ge1_t_06_048(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String): LongInt;
function ge1_t_06_037(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;

function ge1_t_06_041(
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    MTR_CNT: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    LINE_NO: String    ): LongInt;
function ge1_t_06_049(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String): LongInt;
function ge1_t_06_038(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;

function ge1_t_06_042(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    EQUIP_MGTNO: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
function ge1_t_06_035(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    I_SLP_CLS: String;
    I_DEPT_CD: String;
    I_YR: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO_noseq: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    TOUT_MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;

function ge1_t_06_039(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    I_SLP_CLS: String;
    I_DEPT_CD: String;
    I_YR: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    EQUIP_MGTNO: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO_noseq: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    TOUT_MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
function ge1_t_06_050(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String;
    TOUT_CLS_CD: String;
    SUB_NO_MGT_NoSeq: String;
    BACK_RSN: String): LongInt;
function ge1_t_06_047(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    I_SLP_CLS: String;
    I_DEPT_CD: String;
    I_YR: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String;
    BACK_RSN: String): LongInt;
function ge1_t_06_036(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;

function ge1_t_06_051(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String;
    TOUT_CLS_CD: String;
    SUB_NO_MGT_NoSeq: String): LongInt;
function ge1_t_06_040(TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	TOUT_DTE: String;
	TOUT_CLS_CD: String;
	MTR_CNT: Integer;
	ID: String;
	USER_DATE: String;
	MST_SAVE: String;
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
uses DBT0, GECommon, ge1_t_07_c;

function del_GESOTCMT (TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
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
         lsStep := '자산관리부불출공통  테이블[GEMDPOCT] 삭제 ';
         SQL.Text := ' delete from GESOTCMT                                                               '
                   + ' where PRE_TOUT_CD          =  '''              + TOUT_CLS     + ''''
                   + '   and DEPT_CD            =  '''              + DEPT_CD      + ''''
                   + '   and YR                 =  '''              + YR           + ''''
                   + '   and SEQ                =  '                + SEQ          ;


         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;


function del_GESOTDET (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : string;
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
         lsStep := '자산관리부불출명세  테이블[del_GESOTDET] 삭제 ';
         SQL.Text  := ' delete from GESOTDET                        '
                   + '  where PRE_TOUT_CD     = ''' + TOUT_CLS   + ''''
                   + '    and DEPT_CD      = ''' + DEPT_CD    + ''''
                   + '    and YR           = ''' + YR         + ''''
                   + '    and SEQ          = '   + SEQ
                   + '    and LINE_NO      = '   + LINE_NO    ;

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;


function upd_GESOTDET (ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY,TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;
var ADOQuery9 : TADOQuery;
lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if QTY        = '' then QTY     := '0';
         if DMD_QTY  = '' then DMD_QTY := '0';

         Close;
         SQL.Clear;
         lsStep := '자산관리부불출명세  테이블[upd_GESOTDET] 수정 ';
         SQL.Text  := ' update GESOTDET                             '
                   + '   set                                        '
                   + '     ASSET_CLS       = ''' + ASSET_CLS   + ''''
                   + '    ,MTR_CD          = ''' + MTR_CD       + ''''
                   + '    ,MTR_SUBCD       = ''' + MTR_SUBCD   + ''''
                   + '    ,QTY             = '   + QTY
                   + '    ,DMG_QTY         = '   + DMD_QTY
                   + '  where PRE_TOUT_CD     = ''' + TOUT_CLS   + ''''
                   + '    and DEPT_CD      = ''' + DEPT_CD    + ''''
                   + '    and YR           = ''' + YR         + ''''
                   + '    and SEQ          = '   + SEQ
                   + '    and LINE_NO      = '   + LINE_NO    ;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

function upd_GESOTCMT (RECE_DEPT_CD ,SUB_DOC_NO,TOUT_DTE, MTR_CNT,TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
                       BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if MTR_CNT  = '' then MTR_CNT := '0';
         if TOT_MONY = '' then TOT_MONY := '0';
         Close;
         SQL.Clear;
         lsStep := '자산관리부불출공통  테이블[upd_GESOTCMT] 수정 ';
         SQL.Text := ' update GESOTCMT                                                                    '
                   + '   set RECE_DEPT_CD       =  isnull(rtrim(''' + RECE_DEPT_CD + '''), RECE_DEPT_CD ) '
                   + '      ,SUB_DOC_NO         =  isnull(rtrim(''' + SUB_DOC_NO   + '''), SUB_DOC_NO   ) '
                   + '      ,TOUT_DTE           =  isnull(rtrim(''' + TOUT_DTE     + '''), TOUT_DTE     ) '
                   + '      ,MTR_CNT            =  '                + MTR_CNT
                   + '      ,TOT_MONY           =  '                + TOT_MONY
                   + '      ,RSNCD           =  isnull(rtrim(''' + BACK_RSN     + '''), RSNCD     ) '
                   + '      ,ID                 =  isnull(rtrim(''' + ID           + '''), ID           ) '
                   + '      ,USER_DATE          =  isnull(rtrim(''' + USER_DATE    + '''), USER_DATE    ) '
                   + ' where PRE_TOUT_CD           =  '''              + TOUT_CLS     + ''''
                   + '   and DEPT_CD            =  '''              + DEPT_CD      + ''''
                   + '   and YR                 =  '''              + YR           + ''''
                   + '   and SEQ                =  '                + SEQ          ;


         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

function ins_GESOTDET (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if QTY        = '' then QTY     := '0';
         if DMD_QTY  = '' then DMD_QTY := '0';

         Close;
         SQL.Clear;
         lsStep := '자산관리부불출명세  테이블[GEMDPODT] 생성 ';
         SQL.Text := ' insert into GESOTDET(PRE_TOUT_CD,          '
                   + '                        DEPT_CD,           '
                   + '                        YR,                '
                   + '                        SEQ,               '
                   + '                        LINE_NO,           '
                   + '                        ASSET_CLS,         '
                   + '                        MTR_CD,            '
                   + '                        MTR_SUBCD,         '
                   + '                        QTY,               '
                   + '                        DMG_QTY)           '
                   + '      Values( ''' + TOUT_CLS   + ''''
                   + '                   , ''' + DEPT_CD    + ''''
                   + '                   , ''' + YR         + ''''
                   + '                   , '   + SEQ
                   + '                   , '   + LINE_NO
                   + '                   , ''' + ASSET_CLS  + ''''
                   + '                   , ''' + MTR_CD    + ''''
                   + '                   , ''' + MTR_SUBCD  + ''''
                   + '                   , '   + QTY
                   + '                   , '   + DMD_QTY
                   + '                 )  ' ;


         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;



function ins_GESOTCMT (TOUT_CLS,DEPT_CD,YR,SEQ,RECE_DEPT_CD,SUB_DOC_NO,
                       TOUT_DTE,MTR_CNT,TOT_MONY,TOUT_CLS_CD,BACK_RSN,ID,USER_DATE, IP_SEQ  : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if MTR_CNT   = '' then MTR_CNT  := '1';
         if TOT_MONY  = '' then TOT_MONY := '0';
         if IP_SEQ    = '' then IP_SEQ   := 'NULL';

         lsStep := '자산관리부불출공통[ins_GESOTCMT]  테이블 생성';
         Close;
         SQL.Clear;
         SQL.Text := ' insert into GESOTCMT(PRE_TOUT_CD,          				 '
                   + '                        DEPT_CD,                 '
                   + '                        YR,                      '
                   + '                        SEQ,                     '
                   + '                        RECE_DEPT_CD,            '
                   + '                        SUB_DOC_NO,              '
                   + '                        TOUT_DTE,                '
                   + '                        MTR_CNT,                 '
                   + '                        TOT_MONY,                '
//                   + '                        TOUT_CLS_CD,             '
                   + '                        RSNCD,                '
                   + '                        ID,                      '
                   + '                        USER_DATE)               '
                   + '             Values(     rtrim(''' + TOUT_CLS     + ''')'
                   + '                       , rtrim(''' + DEPT_CD      + ''')'
                   + '                       , rtrim(''' + YR           + ''')'
                   + '                       , '   + SEQ
                   + '                       , rtrim(''' + RECE_DEPT_CD + ''')'
                   + '                       , rtrim(''' + SUB_DOC_NO   + ''')'
                   + '                       , rtrim(''' + TOUT_DTE     + ''')'
                   + '                       , '   + MTR_CNT
                   + '                       , '   + TOT_MONY
//                   + '                       , rtrim(''' + TOUT_CLS_CD  + ''')'
                   + '                       , rtrim(''' + BACK_RSN     + ''')'
                   + '                       , rtrim(''' + ID           + ''')'
                   + '                       , rtrim(''' + USER_DATE    + ''')   ) ';

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*자산관리부불출공통  테이블 생성 *)
function ins_GEMDPOCT (TOUT_CLS,DEPT_CD,YR,SEQ,RECE_DEPT_CD,SUB_DOC_NO,
                       TOUT_DTE,MTR_CNT,TOUT_CLS_CD, ID,USER_DATE, IP_SEQ  : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if MTR_CNT   = '' then MTR_CNT  := '1';         
         if IP_SEQ    = '' then IP_SEQ   := 'NULL';

         lsStep := '자산관리부불출공통[GEMDPOCT]  테이블 생성';
         Close;
         SQL.Clear;
         SQL.Text := ' insert into GEMDPOCT(TOUT_CLS,            '
                   + '                        DEPT_CD,                 '
                   + '                        YR,                      '
                   + '                        SEQ,                     '
                   + '                        RECE_DEPT_CD,            '
                   + '                        SUB_DOC_NO,              '
                   + '                        TOUT_DTE,                '
                   + '                        MTR_CNT,                 '                   
                   + '                        TOUT_CLS_CD,             '                   
                   + '                        ID,                      '
                   + '                        USER_DATE,               '
                   + '                        IP_SEQ        )          '
                   + '             Values(     rtrim(''' + TOUT_CLS     + ''')'
                   + '                       , rtrim(''' + DEPT_CD      + ''')'
                   + '                       , rtrim(''' + YR           + ''')'
                   + '                       , '   + SEQ
                   + '                       , rtrim(''' + RECE_DEPT_CD + ''')'
                   + '                       , rtrim(''' + SUB_DOC_NO   + ''')'
                   + '                       , rtrim(''' + TOUT_DTE     + ''')'
                   + '                       , '   + MTR_CNT                   
                   + '                       , rtrim(''' + TOUT_CLS_CD  + ''')'                   
                   + '                       , rtrim(''' + ID           + ''')'
                   + '                       , rtrim(''' + USER_DATE    + ''')'
                   + '                       , '         + IP_SEQ       + '   )';

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*자산관리부불출공통  테이블 수정 *)
function upd_GEMDPOCT (RECE_DEPT_CD ,SUB_DOC_NO,TOUT_DTE, MTR_CNT, TOUT_CLS_CD, 
                       ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if MTR_CNT  = '' then MTR_CNT := '0';
         
         Close;
         SQL.Clear;
         lsStep := '자산관리부불출공통  테이블[GEMDPOCT] 수정 ';
         SQL.Text := ' update GEMDPOCT                                                                    '
                   + '   set RECE_DEPT_CD       =  isnull(rtrim(''' + RECE_DEPT_CD + '''), RECE_DEPT_CD ) '
                   + '      ,SUB_DOC_NO         =  isnull(rtrim(''' + SUB_DOC_NO   + '''), SUB_DOC_NO   ) '
                   + '      ,TOUT_DTE           =  isnull(rtrim(''' + TOUT_DTE     + '''), TOUT_DTE     ) '
                   + '      ,MTR_CNT            =  '                + MTR_CNT                   
                   + '      ,TOUT_CLS_CD        =  isnull(rtrim(''' + TOUT_CLS_CD  + '''), TOUT_CLS_CD  ) '
                   + '      ,ID                 =  isnull(rtrim(''' + ID           + '''), ID           ) '
                   + '      ,USER_DATE          =  isnull(rtrim(''' + USER_DATE    + '''), USER_DATE    ) '
                   + ' where TOUT_CLS           =  '''              + TOUT_CLS     + ''''
                   + '   and DEPT_CD            =  '''              + DEPT_CD      + ''''
                   + '   and YR                 =  '''              + YR           + ''''
                   + '   and SEQ                =  '                + SEQ          ;


         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*자산관리부불출공통  테이블 삭제 *)
function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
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
         lsStep := '자산관리부불출공통  테이블[GEMDPOCT] 삭제 ';
         SQL.Text := ' delete from GEMDPOCT                                                               '
                   + ' where TOUT_CLS           =  '''              + TOUT_CLS     + ''''
                   + '   and DEPT_CD            =  '''              + DEPT_CD      + ''''
                   + '   and YR                 =  '''              + YR           + ''''
                   + '   and SEQ                =  '                + SEQ          ;


         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*자산관리부불출명세  테이블 수정 *)
function upd_GEMDPODT (ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,REAL_QTY, DMD_QTY,TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;
var ADOQuery9 : TADOQuery;
lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if QTY      = '' then QTY     := '0';
         if REAL_QTY = '' then REAL_QTY:= '0';
         if DMD_QTY  = '' then DMD_QTY := '0';

         Close;
         SQL.Clear;
         lsStep := '자산관리부불출명세  테이블[GEMDPODT] 수정 ';
         SQL.Text  := ' update GEMDPODT                             '
                   + '   set                                        '
                   + '     ASSET_CLS       = ''' + ASSET_CLS   + ''''
                   + '    ,MTR_CD          = ''' + MTR_CD       + ''''
                   + '    ,MTR_SUBCD       = ''' + MTR_SUBCD   + ''''
                   + '    ,QTY             = '   + QTY
                   + '    ,REAL_QTY        = '   + REAL_QTY
                   + '    ,DMD_QTY         = '   + DMD_QTY
                   + '  where TOUT_CLS     = ''' + TOUT_CLS   + ''''
                   + '    and DEPT_CD      = ''' + DEPT_CD    + ''''
                   + '    and YR           = ''' + YR         + ''''
                   + '    and SEQ          = '   + SEQ
                   + '    and LINE_NO      = '   + LINE_NO    ;


         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*자산관리부불출명세  테이블 삭제 *)
function del_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : string;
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
         lsStep := '자산관리부불출명세  테이블[GEMDPODT] 삭제 ';
         SQL.Text  := ' delete from GEMDPODT                        '
                   + '  where TOUT_CLS     = ''' + TOUT_CLS   + ''''
                   + '    and DEPT_CD      = ''' + DEPT_CD    + ''''
                   + '    and YR           = ''' + YR         + ''''
                   + '    and SEQ          = '   + SEQ     ;
         if LINE_NO <> '' then
            SQL.Text  := SQL.Text
                   + '    and LINE_NO      = '   + LINE_NO    ;

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;


(*자산관리부불출명세  테이블 생성 *)
function ins_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY,REAL_QTY : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         if QTY        = '' then QTY     := '0';
         if DMD_QTY  = '' then DMD_QTY := '0';
         if REAL_QTY = '' then REAL_QTY := '0';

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
                   + '                        REAL_QTY,          '
                   + '                        DMD_QTY)           '
                   + '      Values( ''' + TOUT_CLS   + ''''
                   + '                   , ''' + DEPT_CD    + ''''
                   + '                   , ''' + YR         + ''''
                   + '                   , '   + SEQ
                   + '                   , '   + LINE_NO
                   + '                   , ''' + ASSET_CLS  + ''''
                   + '                   , ''' + MTR_CD    + ''''
                   + '                   , ''' + MTR_SUBCD  + ''''
                   + '                   , '   + QTY
                   + '                   , '   + REAL_QTY
                   + '                   , '   + DMD_QTY
                   + '                 )  ' ;


         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;






(*새로운 전표번호 생성*)
function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR : String) : String;
var
   ADOQuery9 : TADOQuery;
   lsNextSeq, lsStep : String;

begin
   Result := '0';
   try
      lsNextSeq := '1';
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      ADOquery9.LockType := ltBatchOptimistic;
      with ADOQuery9 do
      begin
         lsStep := ' 전표번호 조회 ';
         Close;
         SQL.Clear;
         SQL.Text := ' Select  isnull(Max(SEQ),0)+1   nextSEQ  '
                   + '   from  GESSSNMT                        '
                   + '  Where  SLP_CLS = ''' + I_SLP_CLS  + ''''
                   + '    And  DEPT_CD = ''' + I_DEPT_CD  + ''''
                   + '    And  YR      = ''' + I_YR       + '''';
         Open;
         if FieldByName('nextSEQ').Value > 1 then
         begin
            lsNextSeq := FieldByName('nextSEQ').Value;

            lsStep := ' 전표번호 테이블 수정 ';
            Close;
            SQL.Clear;
            SQL.Text := ' update GESSSNMT                         '
                      + '    set SEQ      = '   + lsNextSeq
                      + '  where SLP_CLS  = rtrim(''' + I_SLP_CLS  + ''')'
                      + '    and DEPT_CD  = rtrim(''' + I_DEPT_CD  + ''')'
                      + '    and YR       = rtrim(''' + I_YR       + ''')';
         end
         else if FieldByName('nextSEQ').Value = 1 then
         begin
            lsStep := ' 전표번호 테이블 등록 ' ;
            Close;
            SQL.Clear;
            SQL.Text := ' insert into GESSSNMT(SLP_CLS,             '
                      + '                      DEPT_CD,             '
                      + '                      YR     ,             '
                      + '                      SEQ    )             '
                      + '              values ( rtrim(''' + I_SLP_CLS + ''')'
                      + '                      ,rtrim(''' + I_DEPT_CD + ''')'
                      + '                      ,rtrim(''' + I_YR      + ''')'
                      + '                      , 1                  '
                      + '                     )                     ';

         end;


         ExecSQL;

         Close;
      end;
   except
      on E: Exception do
      begin
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10 ;
         ShowMessage(lsStep + E.Message);
         Exit;
      end;
   end;
   Result := lsNextSeq;
end;


(*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)
function sel_GEMDPICT(MGT_CLS,		MGT_DEPT_CD,			MGT_YR, MGT_SEQ : String;
                      var IN_CLS : String; var IN_DEPT : String; var IN_YR : String; var IN_SEQ : String):Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : String;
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
         lsStep := '사용부서 불출번호 조회';
         SQL.Text := ' select substring(SUB_DOC_NO, 1, 1)                 IN_CLS,  '
                   + '        rtrim(substring(SUB_DOC_NO, 2, 5), ''-'')   IN_DEPT, '
                   + '        substring(SUB_DOC_NO, 7, 4)                 IN_YR,   '
                   + '        ltrim(substring(SUB_DOC_NO, 11, 5), ''0'')  IN_SEQ   '
                   + '  from GEMDPICT                                              '
                   + ' Where PUTIN_CLS = :I_PUTIN_CLS                              '
                   + '   And DEPT_CD   = :I_DEPT_CD                                '
                   + '   And YR        = :I_YR                                     '
                   + '   And SEQ       = :I_SEQ                                    ';
         Open;
         if RecordCount < 1 then
         begin
            Showmessage('사용부서 불출번호 조회자료가 없습니다.');
            Exit;
         end;

      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;


(*사용부서불출공통 수정*)
function upd_GEUSDOCT(BACK_YN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ : String) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : String;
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
         lsStep := '사용부서불출공통[GEUSDOCT] 수정';
         SQL.Text := ' update GEUSDOCT                          '
                   + '    set BACK_YN    = ''' + BACK_YN   + ''''
                   + '       ,ID         = ''' + ID        + ''''
                   + '       ,USER_DATE  = ''' + USER_DATE + ''''
                   + '  where                                   '
                   + '        TOUT_CLS   = ''' + TOUT_CLS  + ''''
                   + '    and DEPT_CD    = ''' + DEPT_CD   + ''''
                   + '    and YR         = ''' + YR        + ''''
                   + '    and SEQ        = '   + SEQ        ;

          ExecSQL;

      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*입고명세 테이블 Update*)
function upd_GEMDPIDT(QTY, PRC, PUTIN_MONY,PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         if QTY          ='' then QTY :='0';
         if PRC          ='' then PRC :='0';
         if PUTIN_MONY  ='' then PUTIN_MONY :='0';

         SQL.Clear;
         lsStep := '자산관리부 입고명세 테이블[GEMDPIDT] 수정 ';
         SQL.Text := ' update GEMDPIDT               '
                   + '    set   QTY                = '    + QTY
                   + '        , PRC                = '    + PRC
                   + '        , PUTIN_MONY         = '    + PUTIN_MONY
                   + '  where  PUTIN_CLS           = rtrim('''  + PUTIN_CLS    + ''')'
                   + '    and  DEPT_CD             = rtrim('''  + DEPT_CD      + ''')'
                   + '    and  YR                  = rtrim('''  + YR           + ''')'
                   + '    and  SEQ                 = '    + SEQ
                   + '    and  LINE_NO             = '    + LINE_NO            ;

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;


(*upd_GEMDPICT-자산관리부 입고공통 테이블 Update*)
function upd_GEMDPICT(PUTIN_DTE,TOT_MONY,MTR_CNT,PUTIN_CLS_CD,DELAY_DAYS,PLACE,
                       ID,USER_DATE,PUTIN_CLS,DEPT_CD,YR,SEQ : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         if TOT_MONY    ='' then TOT_MONY    :='0';
         if MTR_CNT     ='' then MTR_CNT     :='0';
         if DELAY_DAYS  ='' then DELAY_DAYS  :='0';
         if PLACE       ='' then PLACE       :='0';
         SQL.Clear ;
         lsStep := '자산관리부 입고공통 테이블[GEMDPICT] 수정 ';
         SQL.Text := ' update GEMDPICT                                          '
                   + '    set  PUTIN_DTE        = rtrim(''' + PUTIN_DTE    + ''')'
                   + '        , TOT_MONY        = '   + TOT_MONY
                   + '        , MTR_CNT         = '   + MTR_CNT
                   + '        , PUTIN_CLS_CD    = rtrim(''' + PUTIN_CLS_CD + ''')'
                   + '        , DELAY_DAYS      = '   + DELAY_DAYS
                   + '        , PLACE           = '   + PLACE
                   + '        , ID              = rtrim(''' + ID           + ''')'
                   + '        , USER_DATE       = rtrim(''' + USER_DATE    + ''')'
                   + '  where PUTIN_CLS         = rtrim(''' + PUTIN_CLS    + ''')'
                   + '    and DEPT_CD           = rtrim(''' + DEPT_CD      + ''')'
                   + '    and YR                = rtrim(''' + YR           + ''')'
                   + '    and SEQ               = '   + SEQ               ;

         EXECSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*자산관리부 입고공통 테이블 등록*)
function ins_GEMDPICT(PUTIN_CLS,  DEPT_CD,  YR,  SEQ,  SEND_DEPT_CD,  VENDOR_CD,		SUB_DOC_NO,
                     	PUTIN_DTE,  TOT_MONY,  MTR_CNT,  PUTIN_CLS_CD,  BACK_RSN,  PLACE,  ID,  USER_DATE: String) : Integer;
var
ADOQuery9 : TADOQuery;
lsStep : String;

begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         if TOT_MONY    ='' then TOT_MONY    :='0';
         if MTR_CNT     ='' then MTR_CNT     :='0';
         if PLACE       ='' then PLACE       :='0';
         SQL.Clear ;
         lsStep := '자산관리부 입고공통 테이블[GEMDPICT] 등록 ';
         SQL.Text := ' insert into GEMDPICT( PUTIN_CLS       ,       '
                  + '                       DEPT_CD         ,       '
                  + '                       YR              ,       '
                  + '                       SEQ             ,       '
                  + '                       SEND_DEPT_CD    ,       '
                  + '                       VENDOR_CD       ,       '
                  + '                       SUB_DOC_NO      ,       '
                  + '                       PUTIN_DTE       ,       '
                  + '                       TOT_MONY        ,       '
                  + '                       MTR_CNT         ,       '
                  + '                       PUTIN_CLS_CD    ,       '
                  + '                       BACK_RSN        ,       '
                  + '                       PLACE           ,       '
                  + '                       ID              ,       '
                  + '                       USER_DATE               '
                  + '                     )                         '
                  + '             values (                          '
                  + '                       rtrim(''' + PUTIN_CLS    + ''')'
                  + '                     , rtrim(''' + DEPT_CD      + ''')'
                  + '                     , rtrim(''' + YR           + ''')'
                  + '                     , '   + SEQ
                  + '                     , rtrim(''' + SEND_DEPT_CD + ''')'
                  + '                     , rtrim(''' + VENDOR_CD    + ''')'
                  + '                     , rtrim(''' + SUB_DOC_NO   + ''')'
                  + '                     , rtrim(''' + PUTIN_DTE    + ''')'
                  + '                     , '   + TOT_MONY
                  + '                     , '   + MTR_CNT
                  + '                     , rtrim(''' + PUTIN_CLS_CD + ''')'
                  + '                     , rtrim(''' + BACK_RSN     + ''')'
                  + '                     , '   + PLACE
                  + '                     , rtrim(''' + ID           + ''')'
                  + '                     , rtrim(''' + USER_DATE    + ''')'
                  + '                   )                           ';

         ExecSQL;

      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;

(*자산관리부 입고명세 테이블 insert*)
function ins_GEMDPIDT(	PUTIN_CLS,	DEPT_CD,	YR,SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                        QTY,	PRC,PUTIN_MONY, MAKER_CD, CONT_POINT_QTY : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : string;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
         Close;
         if QTY            = '' then QTY :='0';
         if PRC            = '' then PRC :='0';
         if PUTIN_MONY     = '' then PUTIN_MONY :='0';
         if CONT_POINT_QTY = '' then CONT_POINT_QTY := '0';

         SQL.Clear;
         lsStep := '자산관리부 입고명세 조회 ';
         SQL.Text := ' select  ''Y''                             '
                   + '  from GEMDPIDT                            '
                   + ' Where PUTIN_CLS = ''' + PUTIN_CLS  + ''''
                   + '   and DEPT_CD   = ''' + DEPT_CD    + ''''
                   + '   and YR        = ''' + YR         + ''''
                   + '   and SEQ       = '   + SEQ
                   + '   and LINE_NO   = '   + LINE_NO
                   + '   and ASSET_CLS = ''' + ASSET_CLS  + ''''
                   + '   and MTR_CD    = ''' + MTR_CD     + ''''
                   + '   and MTR_SUBCD = ''' + MTR_SUBCD  + '''' ;
         Open;
         if RecordCount > 0 then
         begin
            Close;
            SQL.Clear;
            lsStep := '자산관리부 입고명세[GEMDPIDT] 수정 ';
            SQL.Text := ' update GEMDPIDT                                        '
                      + '    set   QTY                = '    + QTY
                      + '        , PRC                = '    + PRC
                      + '        , PUTIN_MONY         = '    + PUTIN_MONY
                      + '  where  PUTIN_CLS           = rtrim('''  + PUTIN_CLS    + ''')'
                      + '    and  DEPT_CD             = rtrim('''  + DEPT_CD      + ''')'
                      + '    and  YR                  = rtrim('''  + YR           + ''')'
                      + '    and  SEQ                 = '    + SEQ
                      + '    and  LINE_NO             = '    + LINE_NO            ;
         end
         else
         begin
            Close;
            SQL.Clear;
            lsStep := '자산관리부 입고명세[GEMDPIDT] 등록 ';
            SQL.Text := ' insert into GEMDPIDT( PUTIN_CLS      , '
                      + '                       DEPT_CD        , '
                      + '                       YR             , '
                      + '                       SEQ            , '
                      + '                       LINE_NO        , '
                      + '                       ASSET_CLS      , '
                      + '                       MTR_CD         , '
                      + '                       MTR_SUBCD      , '
                      + '                       QTY            , '
                      + '                       PRC            , '
                      + '                       PUTIN_MONY     , '
                      + '                       MAKER_CD       , '
                      + '                       CONT_POINT_QTY   '
                      + '                     )                  '
                      + '      values (                          '
                      + '         rtrim(''' + PUTIN_CLS            + ''')'
                      + '       , rtrim(''' + DEPT_CD              + ''')'
                      + '       , rtrim(''' + YR                   + ''')'
                      + '       , '   + SEQ
                      + '       , '   + LINE_NO
                      + '       , rtrim(''' + ASSET_CLS            + ''')'
                      + '       , rtrim(''' + MTR_CD               + ''')'
                      + '       , rtrim(''' + MTR_SUBCD            + ''')'
                      + '       , '   + QTY
                      + '       , '   + PRC
                      + '       , '   + PUTIN_MONY
                      + '       , rtrim(''' + MAKER_CD             + ''')'
                      + '       , '   + CONT_POINT_QTY
                      + '             )                          ';
         end;
         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;


(*입고명세 테이블 삭제*)
function del_GEMDPIDT(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO : String): Integer;
var ADOQuery9 : TADOQuery;
lsStep : String;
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
         lsStep := '자산관리부 입고명세 테이블[GEMDPIDT] 삭제 ';
         SQL.Text := ' delete                                      '
                   + '  from GEMDPIDT                              '
                   + ' where PUTIN_CLS    = ''' + PUTIN_CLS  + ''''
                   + '   and	DEPT_CD      = ''' + DEPT_CD    + ''''
                   + '   and	YR           = ''' + YR         + ''''
                   + '   and	SEQ          = '   + SEQ
                   + '   and	LINE_NO      = '   + LINE_NO   ;

         ExecSQL;

      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;
   Result := 1;
end;


(*입고공통 테이블 삭제(입고번호삭제)*)
function del_GEMDPICT(PUTIN_CLS,DEPT_CD,YR,SEQ : String) : Integer;
var ADOQuery9 : TADOQuery;
   lsStep : String;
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
         lsStep := '입고공통 테이블[GEMDPICT] 삭제 ';
         SQL.Text := ' delete                                      '
                   + '  from GEMDPICT                              '
                   + ' where PUTIN_CLS    = ''' + PUTIN_CLS  + ''''
                   + '   and	DEPT_CD      = ''' + DEPT_CD    + ''''
                   + '   and	YR           = ''' + YR         + ''''
                   + '   and	SEQ          = '   + SEQ         ;

         ExecSQL;
      end;
   except
      on E: Exception do
      begin
         Result := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;

   end;      
   Result := 1;
end;


function ge1_t_06_039(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    I_SLP_CLS: String;
    I_DEPT_CD: String;
    I_YR: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    EQUIP_MGTNO: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO_noseq: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    TOUT_MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
   lsNextSeq : String;
   count : Integer;
   i : Integer;
   row : Integer;
begin
    
end;

function ge1_t_06_040(TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	TOUT_DTE: String;
	TOUT_CLS_CD: String;
	MTR_CNT: Integer;
	ID: String;
	USER_DATE: String;
	MST_SAVE: String;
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
   ADOQuery9 : TADOQuery;
   liInx : Integer;
   lsNextSEQ : String;
   llRc : LongInt;


   
begin
   llRc := 0;

   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);

      with ADOQuery9 do
      begin
         if SEQ = '0' then
		        lsNextSEQ := get_nextSEQ(TOUT_CLS, DEPT_CD, YR)
         else
            lsNextSEQ := SEQ;
		  
		  
         if MST_SAVE = 'I' then
         begin
          
           	llRc :=  ins_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, lsNextSEQ,'','',
                                     TOUT_DTE, IntToStr(MTR_CNT), TOUT_CLS_CD, ID, USER_DATE,'');
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;                                     
         end
         else if MST_SAVE = 'E' then
         begin
           	llRc := upd_GEMDPOCT('','',TOUT_DTE, IntToStr(MTR_CNT), TOUT_CLS_CD,  ID,USER_DATE,
                                     TOUT_CLS, DEPT_CD, YR, lsNextSEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end
         else if MST_SAVE = 'D' then
         begin
            llRc := del_GEMDPODT(TOUT_CLS, DEPT_CD, YR, lsNextSEQ, '');
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
           	llRc := del_GEMDPOCT(TOUT_CLS, DEPT_CD, YR, lsNextSEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;            
         end;

         // 공통처리 끝 ------------------------------------------


         for liInx := 0 to MTR_CNT-1 do
         begin
            if MST_SAVE = 'D' then
               break;
            // 사용부서불출명세(GEUSDODT)처리 (추가, 수정, 삭제)
            if STATE_FLG[liInx] = 'I' then
            begin
               llRc :=  ins_GEMDPODT(TOUT_CLS, DEPT_CD, YR, lsNextSEQ, LINE_NO[liInx], ASSET_CLS[liInx],
                                         MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], DMD_QTY[liInx],REAL_QTY[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end
            else if STATE_FLG[liInx] = 'E' then
            begin
               llRc := upd_GEMDPODT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],QTY[liInx],
                                    REAL_QTY[liInx], DMD_QTY[liInx],TOUT_CLS, DEPT_CD, YR, lsNextSEQ ,LINE_NO[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end;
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
   Result := StrToInt(lsNextSEQ);
  
end;

function ge1_t_06_041(
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    MTR_CNT: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    LINE_NO: String    ): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : string;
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
         llRc := del_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO);
         if llRc <  1  then
         begin
            llRc := rollback_work(ADOQuery9);
            Exit;
         end;

        llRc := upd_GEMDPOCT( '','',TOUT_DTE, MTR_CNT, TOUT_CLS_CD,  ID,USER_DATE,
                                 TOUT_CLS, DEPT_CD, YR, SEQ);
        if llRc < 1 then
        begin
           llRc := rollback_work(ADOQuery9);
           llRc := 0;
           Exit;
        end;


      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_042(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    EQUIP_MGTNO: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
   count : Integer;
   i : Integer;
begin
	 // 삭제일때
	 llRc := 0;
   lsStep := '';
   Result := llRc;
   count := StrToInt(ROW_CNT);
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do begin
        for i:=0 to count-1 do begin
         llRc := del_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[i]);
        end; // for end
        llRc := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ );
      end; // ADOQuery9 end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_047(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    I_SLP_CLS: String;
    I_DEPT_CD: String;
    I_YR: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String;
    BACK_RSN: String): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsNextSeq : String;
   lsStep : string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
      lsNextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
      if lsNextSeq = '0' then
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         Exit;
      end;            
      
      with ADOQuery9 do
      begin
         (*입고공통테이블 insert*)
         llRc := ins_GEMDPICT(MGT_CLS,	MGT_DEPT_CD,	MGT_YR, lsNextSEQ, USE_DEPT_CD ,	'', SUB_DOC_NO_USE,		BDTE,
                	        			  TOT_MONY, MTR_CNT,		'',	BACK_RSN,	'0', ID,	USER_DATE);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*사용부서불출공통 수정*)
         llRc := upd_GEUSDOCT('Y', ID, USER_DATE, USE_CLS, USE_DEPT_CD, USE_YR, USE_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin
            (*자산관리부 입고명세 테이블 insert*)
            llRc := ins_GEMDPIDT(	MGT_CLS,	MGT_DEPT_CD,	MGT_YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                                  QTY[liInx],	AVE_PRC[liInx],MONY[liInx], '', '0');

            if llRc < 1 then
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
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := StrToIntDef(lsNextSeq, 1);
   Result := llRc;
end;

function ge1_t_06_048(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsIN_CLS , lsIN_DEPT, lsIN_YR, lsIN_SEQ : String;
   lsStep : String;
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
         (*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)
         llRc := sel_GEMDPICT(MGT_CLS,		MGT_DEPT_CD,			MGT_YR, MGT_SEQ ,
                              lsIN_CLS , lsIN_DEPT, lsIN_YR, lsIN_SEQ );
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         
         (*사용부서불출공통 수정*)
         llRc := upd_GEUSDOCT('Y', ID, USER_DATE, lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*자산관리부 입고공통 테이블 Update*)
         llRc := upd_GEMDPICT(BDTE, TOT_MONY, MTR_CNT,	'', '0', '0',
                              ID, USER_DATE, MGT_CLS,		MGT_DEPT_CD,	MGT_YR, MGT_SEQ) ;
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin
            if StateFlag[liInx] <> 'I' then
            begin
               (*자산관리부 입고명세 테이블 Update*)
               llRc := upd_GEMDPIDT(QTY[liInx],AVE_PRC[liInx], MONY[liInx], MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ, LINE_NO[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end;   
         end;

      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_049(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc, liInx : Integer;
   lsIN_CLS , lsIN_DEPT, lsIN_YR, lsIN_SEQ : String;
   lsStep : string;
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
         (*사용부서불출번호를 조회 from  자산관리부 입고의 참조장표 *)
         llRc := sel_GEMDPICT(MGT_CLS,		MGT_DEPT_CD,			MGT_YR, MGT_SEQ ,
                              lsIN_CLS , lsIN_DEPT, lsIN_YR, lsIN_SEQ );
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         
         (*사용부서불출공통 수정*)
         llRc := upd_GEUSDOCT('N', ID, USER_DATE, lsIN_CLS, lsIN_DEPT, lsIN_YR, lsIN_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;


         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin
            (*입고명세 테이블 삭제*)
            llRc := del_GEMDPIDT(MGT_CLS,MGT_DEPT_CD,MGT_YR,MGT_SEQ,LINE_NO[liInx]) ;
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;
         (*자산관리부 입고 공통 테이블 삭제*)
         llRc := del_GEMDPICT(MGT_CLS,MGT_DEPT_CD,MGT_YR,MGT_SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_050(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String;
    TOUT_CLS_CD: String;
    SUB_NO_MGT_NoSeq: String;
    BACK_RSN: String): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsSUB_DOC_NO_DMD, lsIN_DEPT, lsIN_YR : String;
   lsDMD_CLS, lsDMD_DEPT, lsDMD_YR, lsDMD_SEQ : String;

   lsStep : String;
   lsGEUSDICT_nextSeq : String;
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
         Close;
         (*자산관리반납입고번호의 참조장표조회(사용부서반납불출번호)해서
           사용부서 불출번호의 참조장표조회(청구번호)를 조회한다. *)
         lsStep := '자산관리부서 입고에 대한 사용부서 불출요청한 청구번호 조회';
         SQL.Clear;
         SQL.Text := ' select A.SUB_DOC_NO     SUB_DOC_NO_DMD  ,                                          '
                   + '        A.DEPT_CD        IN_DEPT         ,                                          '
                   + '        A.YR             IN_YR           ,                                           '
                   + '        substring(A.SUB_DOC_NO, 1, 1)                                 DMD_CLS,      '
                   + '        rtrim(Str_replace(substring(A.SUB_DOC_NO, 2, 5), ''-'','''')) DMD_DEPT,     '
                   + '        substring(A.SUB_DOC_NO, 7, 4)                                 DMD_YR,       '
                   + '        CONVERT(numeric, substring(A.SUB_DOC_NO, 11, 5))              DMD_SEQ       '
                   + '   from GEUSDOCT  A, GEMDPICT  B                                                    '
                   + '  Where A.TOUT_CLS  = substring(B.SUB_DOC_NO, 1, 1)                                 '
                   + '    And A.DEPT_CD   = rtrim(Str_replace(substring(B.SUB_DOC_NO, 2, 5), ''-'','''')) '
                   + '    And A.YR        = substring(B.SUB_DOC_NO, 7, 4)                                 '
                   + '    And A.SEQ       = CONVERT(numeric, substring(B.SUB_DOC_NO, 11, 5))              '
                   + '    and B.PUTIN_CLS = ''' + MGT_CLS     + '''                                       '
                   + '    And B.DEPT_CD   = ''' + MGT_DEPT_CD + '''                                       '
                   + '    And B.YR        = ''' + MGT_YR      + '''                                       '
                   + '    And B.SEQ       = '   + MGT_SEQ                                                   ;

         Open;
         if RecordCount < 1 then
         begin
            Showmessage('자산관리부서 입고에 대한 사용부서 불출요청한 청구번호가 없습니다.');
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
            Exit;
         end;

         lsSUB_DOC_NO_DMD := FieldByName('SUB_DOC_NO_DMD').AsString;
         lsIN_DEPT        := FieldByname('IN_DEPT'       ).AsString;
         lsIN_YR          := FieldByname('IN_YR'         ).AsString;
         lsDMD_CLS        := FieldByName('DMD_CLS'       ).AsString;
         lsDMD_DEPT       := FieldByName('DMD_DEPT'      ).AsString;
         lsDMD_YR         := FieldByName('DMD_YR'        ).AsString;
         lsDMD_SEQ        := FieldByName('DMD_SEQ'       ).AsString;



         (*사용부서 입고 SEQ 생성 및 전표번호테이블 수정/생성*)
         lsGEUSDICT_nextSeq := get_nextSEQ('A', lsIN_DEPT, lsIN_YR);
         
         if lsGEUSDICT_nextSeq = '0' then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;               
         
         (*불출 공통 테이블 생성*)
         llRc := ins_GEMDPOCT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ, lsIN_DEPT, lsSUB_DOC_NO_DMD,
                               BDTE, MTR_CNT, TOUT_CLS_CD,  ID, USER_DATE, lsGEUSDICT_nextSeq );
         if llRc < 1 then
         begin
           llRc := rollback_work(ADOQuery9);
           llRc := 0;
           Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
         begin
            (*청구수량 조회*)
            Close;
            SQL.Clear;
            lsStep := '청구수량 조회';
            SQL.Text := ' select DMD_QTY                                '
                      + '  from GEREQDET                                '
                      + ' Where DMD_CLS   = ''' + lsDMD_CLS        + ''''
                      + '   And DEPT_CD   = ''' + lsDMD_DEPT       + ''''
                      + '   And YR        = ''' + lsDMD_YR         + ''''
                      + '   And SEQ       = '   + lsDMD_SEQ
                      + '   And ASSET_CLS = ''' + ASSET_CLS[liInx] + ''''
                      + '   And MTR_CD    = ''' + MTR_CD   [liInx] + ''''
                      + '   And MTR_SUBCD = ''' + MTR_SUBCD[liInx] + '''';
            Open;

            if RecordCount < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               ShowMessage('사용부서 불출요청한 청구명세자료가 없습니다.');
               Exit;
            end;
            (*불출명세 테이블 생성*)
            llRc := ins_GEMDPODT (MGT_CLS,MGT_DEPT_CD,MGT_YR,MGT_SEQ,LINE_NO[liInx],
                                  ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],QTY[liInx],FieldByName('DMD_QTY').Value,'0');

            if llRc < 1 then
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
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_035(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    I_SLP_CLS: String;
    I_DEPT_CD: String;
    I_YR: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO_noseq: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    TOUT_MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsNextSeq : String;
   lsStep : String;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
//------------- 반납불출 ------------------------------------------   
   if not(TOUT_CLS = 'F') then begin   
       try
          ADOQuery9 := TADOQuery.Create(Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work(ADOQuery9);
          (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
          lsNextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
      
          if lsNextSeq = '0' then
          begin
             llRc := rollback_work(ADOQuery9);
             llRc := 0;
             Exit;
          end;            

          with ADOQuery9 do
          begin
             (*불출 공통 테이블 생성*)
             llRc := ins_GEMDPOCT (TOUT_CLS,DEPT_CD,YR,lsNextSeq,RECE_DEPT_CD,'',
                                   TOUT_DTE,MTR_CNT, TOUT_CLS_CD, ID,USER_DATE, '' );
             if llRc < 1 then
             begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
             end;
             for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
             begin
                (*불출명세 테이블 생성*)
                llRc := ins_GEMDPODT (TOUT_CLS,DEPT_CD,YR,lsNextSeq,LINE_NO[liInx],
                                      ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],QTY[liInx],'0','0');

                if llRc < 1 then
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
             if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
             Showmessage(lsStep + E.Message);
             Exit;
          end;
       end;
       llRc := commit_work(ADOQuery9);
       llRc := StrToIntDef(lsNextSeq,0);
       Result := llRc;
//------------- 선납반납불출 ------------------------------------------
	end else if TOUT_CLS = 'F' then begin
       try
          ADOQuery9 := TADOQuery.Create(Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work(ADOQuery9);
          (*신규전표번호 생성 및 전표번호테이블 수정/생성*)
          lsNextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
      
          if lsNextSeq = '0' then
          begin
             llRc := rollback_work(ADOQuery9);
             llRc := 0;
             Exit;
          end;            

          with ADOQuery9 do
          begin
             (*불출 공통 테이블 생성*)
             llRc := ins_GESOTCMT (TOUT_CLS,DEPT_CD,YR,lsNextSeq,RECE_DEPT_CD,'',
                                   TOUT_DTE,MTR_CNT,TOT_MONY,TOUT_CLS_CD,BACK_RSN,ID,USER_DATE, '' );
             if llRc < 1 then
             begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
             end;
             for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
             begin
                (*불출명세 테이블 생성*)
                llRc := ins_GESOTDET (TOUT_CLS,DEPT_CD,YR,lsNextSeq,LINE_NO[liInx],ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],QTY[liInx],'0');
								set_GESSTMTT(ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],TOUT_DTE);
                if llRc < 1 then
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
             if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
             Showmessage(lsStep + E.Message);
             Exit;
          end;
       end;
       llRc := commit_work(ADOQuery9);
       llRc := StrToIntDef(lsNextSeq,0);
       Result := llRc;
  end;
  
end;

function ge1_t_06_036(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : string;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
//------------- 반납불출 ------------------------------------------   
   if not(TOUT_CLS = 'F') then begin      
       try
          ADOQuery9 := TADOQuery.Create(Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work(ADOQuery9);
          with ADOQuery9 do
          begin
             (*자산관리부불출공통  테이블 수정 *)
             llRc := upd_GEMDPOCT (RECE_DEPT_CD ,'',TOUT_DTE, MTR_CNT,TOUT_CLS_CD,
                                   ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ );
             if llRc < 1 then
             begin
                llRc := rollback_work(ADOQuery9);
                llRc := 0;
                Exit;
             end;
             for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
             begin
                if StateFlag[liInx] <> 'I' then
                begin
                   (*자산관리부불출명세  테이블 수정 *)
                   llRc := upd_GEMDPODT (ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],QTY[liInx],'0','0',TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx]);
                end
                else
                begin
                   (*자산관리부불출명세  테이블 생성 *)
                   llRc := ins_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx],
                                         ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],QTY[liInx],'0','0');
                end;
                if llRc < 1 then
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
             if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
             Showmessage(lsStep + E.Message);
             Exit;
          end;
       end;
       llRc := commit_work(ADOQuery9);
       llRc := 1;
       Result := llRc;
//------------- 선납반납불출 ------------------------------------------
	end else if TOUT_CLS = 'F' then begin
      try
          ADOQuery9 := TADOQuery.Create(Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work(ADOQuery9);
          with ADOQuery9 do
          begin
             (*자산관리부불출공통  테이블 수정 *)
             llRc := upd_GESOTCMT (RECE_DEPT_CD ,'',TOUT_DTE, MTR_CNT,TOT_MONY, TOUT_CLS_CD, '',
                                   BACK_RSN, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ );
             if llRc < 1 then
             begin
                llRc := rollback_work(ADOQuery9);
                llRc := 0;
                Exit;
             end;
             for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
             begin
                if StateFlag[liInx] <> 'I' then
                begin
                   (*자산관리부불출명세  테이블 수정 *)
                   llRc := upd_GESOTDET (ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],QTY[liInx],'0',TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx]);
                end
                else
                begin
                   (*자산관리부불출명세  테이블 생성 *)
                   llRc := ins_GESOTDET (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx],ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],QTY[liInx],'0');
                end;
								set_GESSTMTT(ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],TOUT_DTE);                
                if llRc < 1 then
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
             if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
             Showmessage(lsStep + E.Message);
             Exit;
          end;
       end;
       llRc := commit_work(ADOQuery9);
       llRc := 1;
       Result := llRc;
  end;
  
end;

function ge1_t_06_037(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
begin
   llRc := 0;
   Result := llRc;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*불출명세 삭제*)
         llRc := del_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[0]);
         if llRc < 1 then
         begin
           llRc := rollback_work(ADOQuery9);
           llRc := 0;
           Exit;
         end;

         (*불출공통 수정*)
         MTR_CNT  := IntToStr( StrToIntDef(MTR_CNT,0) -1);
         TOT_MONY := FloatToStr( StrToFloatDef(TOT_MONY,0) - StrToFloatDef(TOUT_MONY[0],0) );
         llRc := upd_GEMDPOCT( '','','',MTR_CNT, '',ID,USER_DATE,TOUT_CLS,DEPT_CD,YR,SEQ);
         if llRc < 1 then
         begin
           llRc := rollback_work(ADOQuery9);
           llRc := 0;
           Exit;
         end;

      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_06_038(ROW_CNT: String;
    TOUT_CLS: String;
    DEPT_CD: String;
    YR: String;
    SEQ: String;
    RECE_DEPT_CD: String;
    TOUT_DTE: String;
    BACK_RSN: String;
    MTR_CNT: String;
    TOT_MONY: String;
    TOUT_CLS_CD: String;
    ID: String;
    USER_DATE: String;
    TOUT_NO: String;
    FIS_DTE: String;
    YR_MON: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    CURR_STCK_QTY: Variant;
    QTY: Variant;
    QTY_MINUS: Variant;
    TOUT_MONY: Variant;
    TOUT_MONY_MINUS: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   if not(TOUT_CLS = 'F') then begin
       try
          ADOQuery9 := TADOQuery.Create(Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work(ADOQuery9);
          with ADOQuery9 do
          begin
             for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
             begin
               (*불출명세 삭제*)
                llRc := del_GEMDPODT (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx]);
                if llRc < 1 then
                begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
                end;
             end;
             (*자산관리부불출공통  테이블 삭제 *)
             llRc := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ );
             if llRc < 1 then
             begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
             end;
          end;
      except
          on E: Exception do
          begin
             llRc := rollback_work(ADOQuery9);
             llRc := 0;
             if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
             Showmessage(lsStep + E.Message);
             Exit;
          end;
       end;
       llRc := commit_work(ADOQuery9);
       llRc := 1;
       Result := llRc;
 	end else if TOUT_CLS = 'F' then begin
       try
          ADOQuery9 := TADOQuery.Create(Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work(ADOQuery9);
          with ADOQuery9 do
          begin
             for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
             begin
               (*불출명세 삭제*)
                llRc := del_GESOTDET (TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx]);
                set_GESSTMTT(ASSET_CLS[liInx],MTR_CD[liInx],MTR_SUBCD[liInx],TOUT_DTE);            
                if llRc < 1 then
                begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
                end;
             end;
             (*자산관리부불출공통  테이블 삭제 *)
             llRc := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ );
             if llRc < 1 then
             begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
             end;
          end;
      except
          on E: Exception do
          begin
             llRc := rollback_work(ADOQuery9);
             llRc := 0;
             if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
             Showmessage(lsStep + E.Message);
             Exit;
          end;
       end;
       llRc := commit_work(ADOQuery9);
       llRc := 1;
       Result := llRc;
  end;
  
end;

function ge1_t_06_051(ROW_CNT: String;
    USE_CLS: String;
    USE_DEPT_CD: String;
    USE_YR: String;
    USE_SEQ: String;
    MGT_CLS: String;
    MGT_DEPT_CD: String;
    MGT_YR: String;
    MGT_SEQ: String;
    LINE_NO: Variant;
    ASSET_CLS: Variant;
    MTR_CD: Variant;
    MTR_SUBCD: Variant;
    QTY: Variant;
    AVE_PRC: Variant;
    MONY: Variant;
    StateFlag: Variant;
    ACCT_CD: Variant;
    SUB_DOC_NO_USE: String;
    SUB_DOC_NO_MGT: String;
    BDTE: String;
    TOT_MONY: String;
    MTR_CNT: String;
    ID: String;
    USER_DATE: String;
    FIS_DTE: String;
    YR_MON: String;
    TOUT_CLS_CD: String;
    SUB_NO_MGT_NoSeq: String): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsStep : String;
begin
   //사용부서청구테이블과..사용부서 재고관련 테이블은 부분은 트리거에서 수행해줌
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for liInx := 0 to StrToIntDef(ROW_CNT, 0)-1 do
         begin
           (*불출명세 삭제*)
            llRc := del_GEMDPODT (MGT_CLS,MGT_DEPT_CD,MGT_YR,MGT_SEQ,LINE_NO[liInx]);
            if llRc < 1 then
            begin
              llRc := rollback_work(ADOQuery9);
              llRc := 0;
              Exit;
            end;
         end;
         (*자산관리부불출공통  테이블 삭제 *)
         llRc := del_GEMDPOCT (MGT_CLS, MGT_DEPT_CD, MGT_YR, MGT_SEQ );
         if llRc < 1 then
         begin
           llRc := rollback_work(ADOQuery9);
           llRc := 0;
           Exit;
         end;
      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;





end.


