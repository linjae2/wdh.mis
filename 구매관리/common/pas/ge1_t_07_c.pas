unit ge1_t_07_c;

interface

uses SysUtils,Windows,Messages,Classes,Controls,Forms, ADODB, Dialogs, Ora;

function set_GESSTMTT(ASSET_CLS,MTR_CD,MTR_SUBCD,DTE  : String) : Integer;

function upd_GESINCMT(PUTIN_DTE,TOT_MONY,MTR_CNT,PUTIN_CLS_CD,DELAY_DAYS,PLACE,
                       ID,USER_DATE,PUTIN_CLS,DEPT_CD,YR,SEQ : String) : Integer;
function ins_GESINCMT(PUTIN_CLS,  DEPT_CD,  YR,  SEQ,  SEND_DEPT_CD,  VENDOR_CD,		SUB_DOC_NO,
                      	PUTIN_DTE,  TOT_MONY,  MTR_CNT,  PUTIN_CLS_CD,  DELAY_DAYS,  PLACE,  ID,  USER_DATE: String) : Integer;
function del_GESINCMT(PUTIN_CLS,DEPT_CD,YR,SEQ : String) : Integer;

function upd_GESINDET(QTY, PRC, PUTIN_MONY,PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO : String) : Integer;
(*선납입고명세 테이블 수수료율Update*)
function upd_GESINDET02(PUTIN_MONY, ASSET_CLS, MTR_CD, MTR_SUBCD,
                        PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO,
                        CONT_SEND_CD , CONT_SEND_DEPT_CD , CONT_SEND_YR , CONT_SEND_SEQ : String) : Integer;

function ins_GESINDET(	PUTIN_CLS,	DEPT_CD,	YR,SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                        QTY,	PRC,PUTIN_MONY, MAKER_CD, CONT_POINT_QTY : String) : Integer;
function del_GESINDET(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO : String) : Integer;


function sel_GESINCMT(PUTIN_CLS,  DEPT_CD,	 YR, SEQ : String;
                      var SUB_DOC_NO_CLS : String; var SUB_DOC_NO_DEPT : String; var SUB_DOC_NO_YR : String; var SUB_DOC_NO_SEQ : String) : Integer;

function sel_GECDDETT02(CONT_SEND_CD,DEPT_CD,YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_POINT_QTY : String;
                        var old_PUTIN_SUM_QTY : String) : Integer;


function upd_GECDCMNT(SEND_END_CD, PUTIN_NO, ID,  USER_DATE,	CONT_SEND_CD, DEPT_CD,		YR, SEQ : String) : Integer;

function upd_GECDDETT(PUTIN_SUM_QTY, LST_PUTIN_DTE, PUTIN_END_YN, FXASSET_MGTNO,
                       CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD : String) : Integer;


function ins_GESOTCMT(TOUT_CLS, DEPT_CD, YR,	SEQ, RECE_DEPT_CD, SUB_DOC_NO,TOUT_DTE,MTR_CNT, TOT_MONY,
                      TOUT_CLS_CD, EQUIP_MGTNO,IP_SEQ, ID,	USER_DATE :String) : Integer;
function ins_GESOTDET(TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO, ASSET_CLS,MTR_CD,MTR_SUBCD, QTY, DMD_QTY :String) : Integer;

function del_GESOTCMT(TOUT_CLS,DEPT_CD,YR,SEQ :String) : Integer;
function del_GESOTDET(TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO :String): Integer;
function set_GEREQCMT(DMD_CLS, DEPT_CD, YR, SEQ, ID, USER_DATE  : String) : Integer;
function set_GEUSDICT( PRE_TOUT_CD, DEPT_CD, YR , SEQ, JOB_KBN : String) : Integer;

function ge1_t_07_023(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	I_SLP_CLS: String;
	I_DEPT_CD: String;
	I_YR: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	REGDTE: String;
	FIS_YR: String;
	COST_UNT: String;
	FIS_MONTH: String;
	AGRE_STEP: String;
	PUTIN_NO_noseq: String;
	CONV_QTY: Variant): LongInt;
function ge1_t_07_024(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	PUTIN_MONY_MINUS: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	REGDTE: String;
	FIS_YR: String;
	COST_UNT: String;
	FIS_MONTH: String;
	AGRE_STEP: String;
	PUTIN_NO_noseq: String;
	CONV_QTY: Variant): LongInt;
function ge1_t_07_025(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	PUTIN_MONY_MINUS: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	BUY_REQ_NO: String;
	CONV_QTY: Variant): LongInt;
function ge1_t_07_026(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	PUTIN_MONY_MINUS: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	BUY_REQ_NO: String;
	CONV_QTY: Variant): LongInt;



function ge1_t_07_027(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	I_SLP_CLS: String;
	I_DEPT_CD: String;
	I_YR: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO_noseq: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	TOUT_MONY: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;
function ge1_t_07_028(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	TOUT_MONY: Variant;
	TOUT_MONY_MINUS: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;
function ge1_t_07_029(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	TOUT_MONY: Variant;
	TOUT_MONY_MINUS: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;
function ge1_t_07_030(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	TOUT_MONY: Variant;
	TOUT_MONY_MINUS: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;



implementation
uses DBT0, GECommon, GEFunc, ge1_ez_module;

(*set_GESSTMTT-자산관리부 선납일통계 설정*)
function set_GESSTMTT(ASSET_CLS,MTR_CD,MTR_SUBCD,DTE : String) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : String;
   lsKBN : String;
   lfPRE_STOCK_QTY : Double;
   lfSumPUTIN_QTY, lfSumTOUT_QTY, lfPrePUTIN_QTY, lfPreTOUT_QTY : Double;
   lfCalPUTIN_QTY, lfCalTOUT_QTY : Double;
begin
   Result := 0;
   lsStep := '';
   lsKBN           := '';
   lfPRE_STOCK_QTY := 0;
   lfSumPUTIN_QTY := 0 ;
   lfSumTOUT_QTY  := 0 ;
   lfPrePUTIN_QTY := 0 ;
   lfPreTOUT_QTY  := 0 ;
   lfCalPUTIN_QTY := 0 ;
   lfCalTOUT_QTY  := 0 ;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin

         Close;
         SQL.Clear;
         lsStep := DTE + ' 일자 선납 입고총량, 선납 불출총량 조회';
         SQL.Text := ' select (select isnull(sum(QTY),0)                       '
                   + '           from GESINDET A, GESINCMT B                   '
                   + '          where A.ASSET_CLS = ''' + ASSET_CLS + '''      '
                   + '            and A.MTR_CD    = ''' + MTR_CD    + '''      '
                   + '            and A.MTR_SUBCD = ''' + MTR_SUBCD + '''      '
                   + '            and B.PUTIN_DTE    = ''' + DTE       + '''   '
                   + '            and A.PRE_PUTIN_CD = B.PRE_PUTIN_CD          '
                   + '            and A.DEPT_CD      = B.DEPT_CD               '
                   + '            and A.YR           = B.YR                    '
                   + '            and A.SEQ          = B.SEQ ) SUM_PUTIN_QTY , '
                   + '        (select isnull(sum(QTY),0)                       '
                   + '           from GESOTDET A, GESOTCMT  B                  '
                   + '          where A.ASSET_CLS = ''' + ASSET_CLS + '''      '
                   + '            and A.MTR_CD    = ''' + MTR_CD    + '''      '
                   + '            and A.MTR_SUBCD = ''' + MTR_SUBCD + '''      '
                   + '            and B.TOUT_DTE     = ''' + DTE    + '''      '
                   + '            and A.PRE_TOUT_CD  = B.PRE_TOUT_CD           '
                   + '            and A.DEPT_CD      = B.DEPT_CD               '
                   + '            and A.YR           = B.YR                    '
                   + '            and A.SEQ          = B.SEQ  ) SUM_TOUT_QTY   ' ;

         Open;


         (*입고/불출에서 일자의 입고수량과 불출수량 합계 조회*)
         lfSumPUTIN_QTY := FieldByName('SUM_PUTIN_QTY').AsFloat;
         lfSumTOUT_QTY  := FieldByName('SUM_TOUT_QTY').AsFloat;


         Close;
         SQL.Clear;
         lsStep := '선납 일통계 테이블 - 재고량,입고량,불출량 조회';
         SQL.Text := ' select (case when max(DTE)=''' + DTE + ''' then ''UPD'' else ''NEW'' end)  KBN, '
                   + '        isnull(max(STOCK_QTY),0)     PRE_STOCK_QTY ,                         '
                   + '        isnull(max(PUTIN_QTY),0)     PRE_PUTIN_QTY ,                         '
                   + '        isnull(max(TOUT_QTY),0)      PRE_TOUT_QTY                            '
                   + '   from GESSTMTT                                                             '
                   + '  where ASSET_CLS = ''' + ASSET_CLS + '''                                    '
                   + '    and MTR_CD    = ''' + MTR_CD    + '''                                    '
                   + '    and MTR_SUBCD = ''' + MTR_SUBCD + '''                                    '
                   + '    and DTE      <= (select max(DTE)                                         '
                   + '                       from GESSTMTT                                         '
                   + '                      where ASSET_CLS = ''' + ASSET_CLS + '''                '
                   + '                        and MTR_CD    = ''' + MTR_CD    + '''                '
                   + '                        and MTR_SUBCD = ''' + MTR_SUBCD + '''                '
                   + '                        and DTE      <= ''' + DTE       + ''')               ' ;

         Open;

         lsKBN           := FieldByName('KBN').AsString;
         lfPRE_STOCK_QTY := FieldByName('PRE_STOCK_QTY').AsFloat;  (*이전재고량*)

         if  lsKBN= 'UPD' then       (*해당일자 존재할경우 - 일자내역 수정*)
         begin
            lfPrePUTIN_QTY := FieldByName('PRE_PUTIN_QTY').AsFloat;    (*일자의 기존 입고총량*)
            lfPreTOUT_QTY  := FieldByName('PRE_TOUT_QTY').AsFloat;     (*일자의 기존 불출총량*)

            lfCalPUTIN_QTY := (lfPrePUTIN_QTY*-1)+ lfSumPUTIN_QTY ;    (*수정입고량 = (기존입고량*-1) + 일자입고량 *)
            lfCalTOUT_QTY  := (lfPreTOUT_QTY*-1) + lfSumTOUT_QTY ;     (*수정불출량 = (기존불출량*-1) + 일자불출량 *)

            SQL.Clear;
            lsStep   := '선납일통계 '+ DTE + ' 일자 재고수정 ';
            SQL.Text := ' update GESSTMTT                               '
                      + '    set STOCK_QTY = STOCK_QTY + ' + FloatToStr(lfCalPUTIN_QTY - lfCalTOUT_QTY )
                      + '       ,PUTIN_QTY = PUTIN_QTY + ' + FloatToStr(lfCalPUTIN_QTY )
                      + '       ,TOUT_QTY  = TOUT_QTY  + ' + FloatToStr(lfCalTOUT_QTY  )
                      + '  where ASSET_CLS = ''' + ASSET_CLS + '''      '
                      + '    and MTR_CD    = ''' + MTR_CD    + '''      '
                      + '    and MTR_SUBCD = ''' + MTR_SUBCD + '''      '
                      + '    and DTE       = ''' + DTE       + '''      ' ;

         end
         else
         begin
            lfCalPUTIN_QTY := (lfPrePUTIN_QTY*-1)+ lfSumPUTIN_QTY ;
            lfCalTOUT_QTY  := (lfPreTOUT_QTY*-1) + lfSumTOUT_QTY ;

            SQL.Clear;
            lsStep   := '선납일통계 '+ DTE + ' 일자 재고 신규등록 ';
            SQL.Text := ' insert into GESSTMTT ( ASSET_CLS                  '
                      + '                      , MTR_CD                     '
                      + '                      , MTR_SUBCD                  '
                      + '                      , DTE                        '
                      + '                      , STOCK_QTY                  '
                      + '                      , PUTIN_QTY                  '
                      + '                      , TOUT_QTY    )              '
                      + '              values (  ''' + ASSET_CLS + '''      '
                      + '                      , ''' + MTR_CD    + '''      '
                      + '                      , ''' + MTR_SUBCD + '''      '
                      + '                      , ''' + DTE       + '''      '
                      + '                      , '   + FloatToStr(lfPRE_STOCK_QTY + lfCalPUTIN_QTY - lfCalTOUT_QTY )
                      + '                      , '   + FloatToStr(lfSumPUTIN_QTY )
                      + '                      , '   + FloatToStr(lfSumTOUT_QTY  )
                      + '                      )                            ';
         end;
         EXECSQL;

         SQL.Clear;
         lsStep := '선납일통계 '+ DTE + ' 일자 이후 재고수정 ';
         SQL.Text := ' update GESSTMTT                               '
                   + '    set STOCK_QTY = STOCK_QTY + ' + FloatToStr(lfCalPUTIN_QTY - lfCalTOUT_QTY )
                   + '  where ASSET_CLS = ''' + ASSET_CLS + '''      '
                   + '    and MTR_CD    = ''' + MTR_CD    + '''      '
                   + '    and MTR_SUBCD = ''' + MTR_SUBCD + '''      '
                   + '    and DTE       > ''' + DTE       + '''      ' ;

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




(*upd_GESINCMT-자산관리부 입고공통 테이블 Update*)
function upd_GESINCMT(PUTIN_DTE,TOT_MONY,MTR_CNT,PUTIN_CLS_CD,DELAY_DAYS,PLACE,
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
         lsStep := '자산관리부 선납 입고공통 테이블 수정';
         SQL.Clear ;
         SQL.Text := ' update GESINCMT                                          '
                   + '    set  PUTIN_DTE        = rtrim(''' + PUTIN_DTE    + ''')'
                   + '        , TOT_MONY        = '   + TOT_MONY
                   + '        , MTR_CNT         = '   + MTR_CNT
                   + '        , PRE_CLS_CD      = rtrim(''' + PUTIN_CLS_CD + ''')'
                   + '        , DELAY_DAYS      = '   + DELAY_DAYS
                   + '        , PLACE           = '   + PLACE
                   + '        , ID              = rtrim(''' + ID           + ''')'
                   + '        , USER_DATE       = rtrim(''' + USER_DATE    + ''')'
                   + '  where PRE_PUTIN_CD      = rtrim(''' + PUTIN_CLS    + ''')'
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
function ins_GESINCMT(PUTIN_CLS,  DEPT_CD,  YR,  SEQ,  SEND_DEPT_CD,  VENDOR_CD,		SUB_DOC_NO,
                     	PUTIN_DTE,  TOT_MONY,  MTR_CNT,  PUTIN_CLS_CD,  DELAY_DAYS,  PLACE,  ID,  USER_DATE: String) : Integer;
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
         if DELAY_DAYS  ='' then DELAY_DAYS  :='0';
         if PLACE       ='' then PLACE       :='0';
         SQL.Clear ;
         lsStep := '선납입고공통[GESINCMT] 테이블 등록';
         SQL.Text := ' insert into GESINCMT                   '
                   + '                     (                  '
                   + '                       PRE_PUTIN_CD     '                      
                   + '                     , DEPT_CD          '                      
                   + '                     , YR               '                      
                   + '                     , SEQ              '                      
                   + '                     , VENDOR_CD        '
                   + '                     , SUB_DOC_NO       '                      
                   + '                     , PUTIN_DTE        '                      
                   + '                     , TOT_MONY         '                      
                   + '                     , MTR_CNT          '                      
                   + '                     , PRE_CLS_CD       '
                   + '                     , DELAY_DAYS       '
                   + '                     , PLACE            '
                   + '                     , ID               '                      
                   + '                     , USER_DATE        '                      
                   + '                     )                  '
                   + ' values( rtrim(''' + PUTIN_CLS    + ''')'               
                   + '       , rtrim(''' + DEPT_CD      + ''')'
                   + '       , rtrim(''' + YR           + ''')'
                   + '       , '   + SEQ                         
                   + '       , rtrim(''' + VENDOR_CD    + ''')'
                   + '       , rtrim(''' + SUB_DOC_NO   + ''')'
                   + '       , rtrim(''' + PUTIN_DTE    + ''')'
                   + '       , '   + TOT_MONY                  
                   + '       , '   + MTR_CNT
                   + '       , rtrim(''' + PUTIN_CLS_CD + ''')'
                   + '       , '   + DELAY_DAYS
                   + '       , '   + PLACE                    
                   + '       , rtrim(''' + ID           + ''')'
                   + '       , rtrim(''' + USER_DATE    + ''')'
                   + '     )                                  ';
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
function del_GESINCMT(PUTIN_CLS,DEPT_CD,YR,SEQ : String) : Integer;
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
         lsStep := '선납 입고공통 테이블 삭제';
         SQL.Text := ' delete                                      '
                   + '  from GESINCMT                              '
                   + ' where PRE_PUTIN_CD = ''' + PUTIN_CLS  + ''''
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

(*입고명세 테이블 Update*)
function upd_GESINDET(QTY, PRC, PUTIN_MONY,PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO : String) : Integer;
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
         lsStep :='선납입고명세 테이블 수정 ';
         SQL.Text := ' update GESINDET               '
                   + '    set   QTY                = '    + QTY
                   + '        , PRC                = '    + PRC
                   + '        , PUTIN_MONY         = '    + PUTIN_MONY
                   + '  where  PRE_PUTIN_CD        = rtrim('''  + PUTIN_CLS    + ''')'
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

(*입고명세 테이블 수수료율Update*)
function upd_GESINDET02(PUTIN_MONY, ASSET_CLS, MTR_CD, MTR_SUBCD,
                        PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO,
                        CONT_SEND_CD , CONT_SEND_DEPT_CD , CONT_SEND_YR , CONT_SEND_SEQ : String) : Integer;
var
   ADOQuery9 : TADOQuery;
   lsStep : String;
   lfSERVICERATE   : Double;
   lfSERVICERATE_H : Double;
   lfSERVICES_MONEY   : Double;
   lfSERVICES_H_MONEY : Double;
begin
   Result := 0;
   lsStep := '';
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin

         if PUTIN_MONY  ='' then PUTIN_MONY :='0';

         lfSERVICERATE     := 0;
         lfSERVICERATE_H   := 0;
         lfSERVICES_MONEY   := 0;
         lfSERVICES_H_MONEY := 0;

         CLose;
         if CONT_SEND_CD = 'K' then   (*일반계약 입고등록일경우 계약의 수수료율을 적용*)
         begin
            SQL.Clear;
            lsStep := '일반계약 수수료정보 조회';            
            SQL.Text := ' select SERVICERATE                                                      '
                      + '       ,SERVICERATE_H                                                    '
                      + '       ,round(SERVICERATE   * ' + PUTIN_MONY + ', 2 )  SERVICES_MONEY     '
                      + '       ,round(SERVICERATE_H * ' + PUTIN_MONY + ', 2 )  SERVICES_H_MONEY   '
                      + '   from GECDCMNT                                                         '
                      + '  where CONT_SEND_CD   = ''' + CONT_SEND_CD                         + ''''
                      + '    and DEPT_CD        = ''' + CONT_SEND_DEPT_CD                    + ''''
                      + '    and YR             = ''' + CONT_SEND_YR                         + ''''
                      + '    and SEQ            = '   + CONT_SEND_SEQ                              ;

            Open;
         end
         else    (*단가계약 입고등록일경우는 물품코드의 수수료율을 적용 *)
            SQL.Clear;
            lsStep := '물품코드  수수료정보 조회';
            SQL.Text := ' select SERVICERATE                                                     '
                      + '       ,SERVICERATE_H                                                   '
                      + '       ,round(SERVICERATE   * ' + PUTIN_MONY + ', 2 )  SERVICES_MONEY    '
                      + '       ,round(SERVICERATE_H * ' + PUTIN_MONY + ', 2 )  SERVICES_H_MONEY  '
                      + '   from GEMTCDIT                                                        '
                      + '  where ASSET_CLS   = ''' + ASSET_CLS                              + ''''
                      + '    and MTR_CD      = ''' + MTR_CD                                 + ''''
                      + '    and MTR_SUBCD   = ''' + MTR_SUBCD                              + '''';
            Open;
         begin
         end;

         if RecordCount > 0 then
         begin
            lfSERVICERATE     := FieldByName('SERVICERATE'    ).AsFloat;
            lfSERVICERATE_H   := FieldByName('SERVICERATE_H'  ).AsFloat;
            lfSERVICES_MONEY   := FieldByName('SERVICES_MONEY'  ).AsFloat;
            lfSERVICES_H_MONEY := FieldByName('SERVICES_H_MONEY').AsFloat;
         end;


         Close;
         SQL.Clear;
         lsStep :='선납 입고명세 테이블 수수료율 수정 ';
         SQL.Text := ' update GESINDET                                               '
                   + '    set   SERVICERATE        = '    + FloatToStr(lfSERVICERATE    )
                   + '        , SERVICERATE_H      = '    + FloatToStr(lfSERVICERATE_H  )
                   + '        , SERVICES_MONEY     = '    + FloatToStr(lfSERVICES_MONEY  )
                   + '        , SERVICES_H_MONEY   = '    + FloatToStr(lfSERVICES_H_MONEY)
                   + '  where  PRE_PUTIN_CD        = rtrim('''  + PUTIN_CLS    + ''')'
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


(*자산관리부 입고명세 테이블 insert*)
function ins_GESINDET(	PUTIN_CLS,	DEPT_CD,	YR,SEQ, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD,
                        QTY,	PRC,PUTIN_MONY, MAKER_CD, CONT_POINT_QTY : String) : Integer;
var
ADOQuery9 : TADOQuery;
lsStep : String;    
llRc : Integer;
begin
   Result := 0;
   llRc := 0;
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
         lsStep := '선납 입고명세 테이블 조회';
         SQL.Text := ' select QTY                                 '
                   + '   from GESINDET                            '
                   + '  Where PRE_PUTIN_CD = ''' + PUTIN_CLS  + ''''
                   + '    and DEPT_CD      = ''' + DEPT_CD    + ''''
                   + '    and YR           = ''' + YR         + ''''
                   + '    and SEQ          = '   + SEQ
                   + '    and LINE_NO      = '   + LINE_NO
                   + '    and ASSET_CLS    = ''' + ASSET_CLS  + ''''
                   + '    and MTR_CD       = ''' + MTR_CD     + ''''
                   + '    and MTR_SUBCD    = ''' + MTR_SUBCD  + '''' ;
         Open;
         if RecordCount > 0 then
         begin

            Close;
            SQL.Clear;
            lsStep := '자산관리부 입고명세 테이블 수정';
            SQL.Text := ' update GESINDET                                        '
                      + '    set   QTY                = '    + QTY
                      + '        , PRC                = '    + PRC
                      + '        , PUTIN_MONY         = '    + PUTIN_MONY
                      + '  where  PRE_PUTIN_CD        = rtrim('''  + PUTIN_CLS    + ''')'
                      + '    and  DEPT_CD             = rtrim('''  + DEPT_CD      + ''')'
                      + '    and  YR                  = rtrim('''  + YR           + ''')'
                      + '    and  SEQ                 = '    + SEQ
                      + '    and  LINE_NO             = '    + LINE_NO            ;
            ExecSQL;             
         end
         else
         begin


            Close;
            SQL.Clear;
            lsStep := '자산관리부 입고명세 테이블 등록';
            SQL.Text := ' insert into GESINDET( PRE_PUTIN_CD   , '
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
                      + '                       REQST_QTY        '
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
            ExecSQL;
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

(*입고명세 테이블 삭제*)
function del_GESINDET(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO : String): Integer;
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
         lsStep := '자산관리부 입고명세 테이블 삭제';
         SQL.Text := ' delete                                      '
                   + '  from GESINDET                              '
                   + ' where PRE_PUTIN_CD = ''' + PUTIN_CLS  + ''''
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


(*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
function sel_GESINCMT(PUTIN_CLS,  DEPT_CD,	 YR, SEQ : String;
                      var SUB_DOC_NO_CLS : String; var SUB_DOC_NO_DEPT : String; var SUB_DOC_NO_YR : String; var SUB_DOC_NO_SEQ : String) : Integer;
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
         lsStep := '계약/납품지시에 대한 선납 입고자료 조회 ';
         SQL.Text := ' select substring(SUB_DOC_NO,1,1)                                   SUB_DOC_NO_CLS, '
                   + '        rtrim(Str_replace(substring(SUB_DOC_NO,2,5),''-'','' ''))   SUB_DOC_NO_DEPT,'
                   + '        substring(SUB_DOC_NO,7,4)                                   SUB_DOC_NO_YR,  '
                   + '        convert(numeric(4), (substring(SUB_DOC_NO,11,5)))           SUB_DOC_NO_SEQ  '
                   + '   from GESINCMT                                                                    '
                   + '  Where PRE_PUTIN_CD = :I_PUTIN_CLS                                                 '
                   + '    And DEPT_CD      = :I_DEPT_CD                                                   '
                   + '    And YR           = :I_YR                                                        '
                   + '    And SEQ          = :I_SEQ                                                       ';
         parameters.ParamByName('I_PUTIN_CLS').Value := PUTIN_CLS         ;
         parameters.ParamByName('I_DEPT_CD'  ).Value := DEPT_CD           ;
         parameters.ParamByName('I_YR'       ).Value := YR                ;
         parameters.ParamByName('I_SEQ'      ).Value := StrToIntDef(SEQ,0);

         Open;
         if  RecordCount < 1 then
         begin
            Showmessage('계약/납품지시에 대한 입고자료가 없습니다.');
            Exit;
         end;

         SUB_DOC_NO_CLS    := FieldByName('SUB_DOC_NO_CLS' ).AsString;
         SUB_DOC_NO_DEPT   := FieldByName('SUB_DOC_NO_DEPT').AsString;
         SUB_DOC_NO_YR     := FieldByName('SUB_DOC_NO_YR'  ).AsString;
         SUB_DOC_NO_SEQ    := IntToStr(FieldByName('SUB_DOC_NO_SEQ' ).AsInteger);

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


(*계약납품지시명세 테이블 => 입고누적수량 조회*)
function sel_GECDDETT02(CONT_SEND_CD,DEPT_CD,YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD, CONT_POINT_QTY : String;
                        var old_PUTIN_SUM_QTY : String) : Integer;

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
         lsStep := '계약/납품지시 명세자료 조회 ';
         SQL.Text := ' select isnull(PUTIN_SUM_QTY,0) PUTIN_SUM_QTY '
                   + '   from GECDDETT                         '
                   + '  Where CONT_SEND_CD   = :CONT_SEND_CD   '
                   + '    and DEPT_CD        = :DEPT_CD        '
                   + '    and YR             = :YR             '
                   + '    and SEQ            = :SEQ            '
                   + '    and ASSET_CLS      = :ASSET_CLS      '
                   + '    and MTR_CD         = :MTR_CD         '
                   + '    and MTR_SUBCD      = :MTR_SUBCD      '
                   + '    aND CONT_POINT_QTY = :CONT_POINT_QTY ';

         Parameters.ParamByName('CONT_SEND_CD'  ).Value := CONT_SEND_CD                    ;
         Parameters.ParamByName('DEPT_CD'       ).Value := DEPT_CD                         ;
         Parameters.ParamByName('YR'            ).Value := YR                              ;
         Parameters.ParamByName('SEQ'           ).Value := StrToIntDef(SEQ, 0)             ;
         Parameters.ParamByName('ASSET_CLS'     ).Value := ASSET_CLS                       ;
         Parameters.ParamByName('MTR_CD'        ).Value := MTR_CD                          ;
         Parameters.ParamByName('MTR_SUBCD'     ).Value := MTR_SUBCD                       ;
         Parameters.ParamByName('CONT_POINT_QTY').Value := StrToFloatDef(CONT_POINT_QTY, 0);

         Open;
         if  RecordCount < 1 then
         begin
            Showmessage('계약/납품지시 명세자료가 없습니다.');
            Exit;
         end;

         old_PUTIN_SUM_QTY    := FloatToStr(FieldByName('PUTIN_SUM_QTY' ).AsFloat);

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

(*계약/납품지시공통테이블 UPDATE*)
function upd_GECDCMNT(SEND_END_CD, PUTIN_NO, ID,  USER_DATE,	CONT_SEND_CD, DEPT_CD,		YR, SEQ : String) : Integer;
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
         lsStep := '계약납품지시 테이블[GECDCMNT] 수정 ';
         SQL.Text := ' update GECDCMNT                                    '
                   + '    set   SEND_END_CD   =  ''' + SEND_END_CD   + ''''
                   + '        , PUTIN_NO      =  ''' + PUTIN_NO      + ''''
                   + '        , ID            =  ''' + ID            + ''''
                   + '        , USER_DATE     =  ''' + USER_DATE     + ''''
                   + '  where  CONT_SEND_CD   =  ''' + CONT_SEND_CD  + ''''
                   + '    and  DEPT_CD        =  ''' + DEPT_CD       + ''''
                   + '    and  YR             =  ''' + YR            + ''''
                   + '    and  SEQ            =  '   + SEQ                 ;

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

(*계약/납품지시명세 테이블 입고누적수량 을 update*)
function upd_GECDDETT(PUTIN_SUM_QTY, LST_PUTIN_DTE, PUTIN_END_YN, FXASSET_MGTNO,
                       CONT_SEND_CD, DEPT_CD, YR, SEQ, ASSET_CLS, MTR_CD, MTR_SUBCD : String) : Integer;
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
         if PUTIN_SUM_QTY  = '' then PUTIN_SUM_QTY := '0';
         lsStep := '계약/납품지시명세 테이블[GECDDETT] 수정';
         SQL.Text := ' update  GECDDETT                           '
                   + '    set  PUTIN_SUM_QTY      = '   + PUTIN_SUM_QTY
                   + '        ,LST_PUTIN_DTE      = ''' + LST_PUTIN_DTE + ''''
                   + '        ,PUTIN_END_YN       = ''' + PUTIN_END_YN  + ''''
                   + '        ,FXASSET_MGTNO      = ''' + FXASSET_MGTNO + ''''
                   + '  where  CONT_SEND_CD       = ''' + CONT_SEND_CD  + ''''
                   + '    and  DEPT_CD            = ''' + DEPT_CD       + ''''
                   + '    and  YR                 = ''' + YR            + ''''
                   + '    and  SEQ                = '   + SEQ
                   + '    and  ASSET_CLS          = ''' + ASSET_CLS     + ''''
                   + '    and  MTR_CD             = ''' + MTR_CD        + ''''
                   + '    and  MTR_SUBCD          = ''' + MTR_SUBCD     + '''';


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


function ins_GESOTDET(TOUT_CLS,DEPT_CD,YR,NextSeq,LINE_NO,ASSET_CLS,MTR_CD,MTR_SUBCD,QTY,DMD_QTY :String): Integer;
var ADOQuery9 : TADOQuery;
begin
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
          Close;
          if QTY = '' then QTY :='0';
          if DMD_QTY ='' then DMD_QTY :='0';
          SQL.Clear;
          SQL.Text := ' insert into GESOTDET(PRE_TOUT_CD,                       '+
                     '                      DEPT_CD,                            '+
                     '                      YR,                                 '+
                     '                      SEQ,                                '+
                     '                      LINE_NO,                            '+
                     '                      ASSET_CLS,                          '+
                     '                      MTR_CD,                             '+
                     '                      MTR_SUBCD,                          '+
                     '                      QTY,                                '+
                     '                      DMG_QTY )                           '+
                     '   values ( rtrim('''+TOUT_CLS+'''),                      '+
                     '            rtrim('''+DEPT_CD+'''),                       '+
                     '            rtrim('''+YR+'''),                            '+
                     '            convert(integer, '''+NextSeq+'''),            '+
                     '            convert(integer, '''+LINE_NO+'''),            '+
                     '            rtrim('''+ASSET_CLS+'''),                     '+
                     '            rtrim('''+MTR_CD+'''),                        '+
                     '            rtrim('''+MTR_SUBCD+'''),                     '+
                     '            convert(float, isnull('''+QTY+''',''0'')),    '+
                     '            convert(float, isnull('''+DMD_QTY+''',''0'')))';
          ExecSQL ;
   		end;
end;

function ins_GESOTCMT(TOUT_CLS, DEPT_CD, YR,	SEQ, RECE_DEPT_CD, SUB_DOC_NO,TOUT_DTE,	MTR_CNT,
                       TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,IP_SEQ, ID,	USER_DATE :String): Integer;
var ADOQuery9 : TADOQuery;
begin
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
          Close;
          if TOT_MONY  = '' then TOT_MONY  :='0';
          if MTR_CNT   = '' then MTR_CNT   :='0';
          SQL.Clear;
          SQL.Text := ' insert into GESOTCMT(                     '+
                      '         PRE_TOUT_CD,                      '+
                      '         DEPT_CD,                          '+
                      '         YR,                               '+
                      '         SEQ,                              '+
                      '         RECE_DEPT_CD,                     '+
                      '         SUB_DOC_NO,                       '+
                      '         TOUT_DTE,                         '+
                      '         MTR_CNT,                          '+
                      '         TOT_MONY,                         '+
                      '         PRE_CLS_CD,                       '+
                      '         IP_SEQ,                           '+
                      '         ID,                               '+
                      '         USER_DATE)                        '+
                      '  values (                                 '+
                      '         rtrim('''+TOUT_CLS+'''),          '+
                      '         rtrim('''+DEPT_CD+'''),           '+
                      '         rtrim('''+YR+'''),                '+
                      '         convert(integer, '''+SEQ+'''),    '+
                      '         rtrim('''+RECE_DEPT_CD+'''),      '+
                      '         rtrim('''+SUB_DOC_NO+'''),        '+
                      '         rtrim('''+TOUT_DTE+'''),          '+
                      '         convert(integer, '''+MTR_CNT+'''),'+
                      '         convert(float, '''+TOT_MONY+'''), '+
                      '         rtrim('''+TOUT_CLS_CD+'''),       '+
                      '         convert(integer, '''+IP_SEQ+'''), '+
                      '         '''+ID+''',                       '+
                      '         '''+USER_DATE+''')                ';
          ExecSQL;
   		end;
end;

function del_GESOTCMT(TOUT_CLS,DEPT_CD,YR,SEQ :String) : Integer;
var ADOQuery9 : TADOQuery;
begin
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
          Close;
          SQL.Clear ;
          SQL.Text := ' delete GESOTCMT 	'+
                      ' WHERE PRE_TOUT_CD = '''+TOUT_CLS+''''+
                      '   and DEPT_CD     ='''+DEPT_CD+''''+
                      '   and YR          ='''+YR+''' '+
                      '   and	SEQ         =convert(integer,'''+SEQ+''')';
          ExecSQL;
      end;
      Result := 1;
end;


function del_GESOTDET(TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO :String): Integer;
var ADOQuery9 : TADOQuery;
begin
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      with ADOQuery9 do
      begin
          Close;
          SQL.Clear ;
          SQL.Text := ' delete GESOTDET 	'+
                      ' WHERE PRE_TOUT_CD = '''+TOUT_CLS+''''+
                      '   and DEPT_CD     = '''+DEPT_CD+''''+
                      '   and YR          = '''+YR+''' '+
                      '   and	SEQ         =convert(integer,'''+SEQ+''')'+
                      '   and	LINE_NO     =convert(integer,'''+LINE_NO+''')';
          ExecSQL;
      end;
     Result := 1;
end;

(*물품청구공통/명세에 불출완료여부, 불출누계수량 설정*)
function set_GEREQCMT(DMD_CLS, DEPT_CD, YR, SEQ, ID, USER_DATE : String) : Integer;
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
         lsStep := '물품청구명세테이블[GEREQDET] 불출누적수량 수정';
         SQL.ADD ( ' UPDATE GEREQDET                                                                                                              ' );
         SQL.ADD ( '    SET TOUT_ACCU_QTY = ISNULL(( SELECT  SUM(C.QTY)                                                                           ' );
         SQL.ADD ( '                             FROM  GESOTDET  C                                                                                ' );
         SQL.ADD ( '                                  ,GESOTCMT  D                                                                                ' );
         SQL.ADD ( '                            WHERE  D.PRE_TOUT_CD     = C.PRE_TOUT_CD                                                          ' );
         SQL.ADD ( '                              AND  D.DEPT_CD         = C.DEPT_CD                                                              ' );
         SQL.ADD ( '                              AND  D.YR              = C.YR                                                                   ' );
         SQL.ADD ( '                              AND  D.SEQ             = C.SEQ                                                                  ' );
         SQL.ADD ( '                              AND  D.SUB_DOC_NO      = GEREQDET.DMD_CLS ||                                                    ' );
         SQL.ADD ( '                                                       GEREQDET.DEPT_CD || REPLICATE(''-'' , 5-LEN(GEREQDET.DEPT_CD)) ||      ' );
         SQL.ADD ( '                                                       GEREQDET.YR ||                                                         ' );
         SQL.ADD ( '                                                       CONVERT(VARCHAR, GEREQDET.SEQ)                                         ' );
         SQL.ADD ( '                              AND  C.ASSET_CLS       = GEREQDET.ASSET_CLS                                                     ' );
         SQL.ADD ( '                              AND  C.MTR_CD          = GEREQDET.MTR_CD                                                        ' );
         SQL.ADD ( '                              AND  C.MTR_SUBCD       = GEREQDET.MTR_SUBCD                                                     ' );
         SQL.ADD ( '                              AND  D.RECE_DEPT_CD    = GEREQDET.DEPT_CD                                                       ' );
         SQL.ADD ( '                         GROUP BY  D.SUB_DOC_NO                                                                               ' );
         SQL.ADD ( '                                  ,D.RECE_DEPT_CD                                                                             ' );
         SQL.ADD ( '                                  ,C.ASSET_CLS                                                                                ' );
         SQL.ADD ( '                                  ,C.MTR_CD                                                                                   ' );
         SQL.ADD ( '                                  ,C.MTR_SUBCD     ), 0)                                                                      ' );
         SQL.ADD ( ' WHERE  DMD_CLS         = ''' + DMD_CLS  + '''                                                                                ' );
         SQL.ADD ( '   AND  DEPT_CD         = ''' + DEPT_CD  + '''                                                                                ' );
         SQL.ADD ( '   AND  YR              = ''' + YR       + '''                                                                                ' );
         SQL.ADD ( '   AND  SEQ             = '   + SEQ                                                                                             );
         ExecSQL;


         SQL.Clear;
         lsStep := '물품청구명세테이블[GEREQDET] 불출완료여부 수정';
         SQL.ADD ( ' UPDATE GEREQDET                                                                                                              ' );
         SQL.ADD ( '    SET TOUT_END_CD = (CASE WHEN ISNULL(TOUT_ACCU_QTY,0) = 0 THEN NULL                                                        ' );
         SQL.ADD ( '                            ELSE (CASE WHEN SIGN(DMD_QTY - ISNULL(TOUT_ACCU_QTY,0)) = 1 THEN ''N'' ELSE ''Y'' END) END)       ' );
         SQL.ADD ( ' WHERE  DMD_CLS         = ''' + DMD_CLS  + '''                                                                                ' );
         SQL.ADD ( '   AND  DEPT_CD         = ''' + DEPT_CD  + '''                                                                                ' );
         SQL.ADD ( '   AND  YR              = ''' + YR       + '''                                                                                ' );
         SQL.ADD ( '   AND  SEQ             = '   + SEQ                                                                                             );
         ExecSQL;

         SQL.Clear;
         lsStep := '물품청구공통테이블[GEREQCMT] 총불출수량 수정';
         SQL.ADD ( ' UPDATE GEREQCMT                                                                                                              ' );
         SQL.ADD ( '    SET TOUT_SUM_QTY = (SELECT ISNULL(SUM(TOUT_ACCU_QTY),0)                                                                   ' );
         SQL.ADD ( '                          FROM GEREQDET B                                                                                     ' );
         SQL.ADD ( '                         WHERE B.DMD_CLS = GEREQCMT.DMD_CLS                                                                   ' );
         SQL.ADD ( '                           AND B.DEPT_CD = GEREQCMT.DEPT_CD                                                                   ' );
         SQL.ADD ( '                           AND B.YR      = GEREQCMT.YR                                                                        ' );
         SQL.ADD ( '                           AND B.SEQ     = GEREQCMT.SEQ)                                                                      ' );
         SQL.ADD ( '      , ID              = ''' + ID          + '''                                                                             ' );
         SQL.ADD ( '      , USER_DATE       = ''' + USER_DATE   + '''                                                                             ' );
         SQL.ADD ( ' WHERE  DMD_CLS         = ''' + DMD_CLS  + '''                                                                                ' );
         SQL.ADD ( '   AND  DEPT_CD         = ''' + DEPT_CD  + '''                                                                                ' );
         SQL.ADD ( '   AND  YR              = ''' + YR       + '''                                                                                ' );
         SQL.ADD ( '   AND  SEQ             = '   + SEQ                                                                                             );
         ExecSQL;

         SQL.Clear;
         lsStep := '물품청구공통테이블[GEREQCMT] 불출완료여부 수정';
         SQL.ADD ( ' UPDATE GEREQCMT                                                                                                              ' );
         SQL.ADD ( '    SET TOUT_END_CD = (CASE WHEN ISNULL(TOUT_SUM_QTY,0) = 0 THEN NULL                                                         ' );
         SQL.ADD ( '                            ELSE (CASE WHEN SIGN(TOT_DEMND_QTY - ISNULL(TOUT_SUM_QTY,0)) = 1 THEN ''N'' ELSE ''Y'' END) END)  ' );
         SQL.ADD ( ' WHERE  DMD_CLS         = ''' + DMD_CLS  + '''                                                                                ' );
         SQL.ADD ( '   AND  DEPT_CD         = ''' + DEPT_CD  + '''                                                                                ' );
         SQL.ADD ( '   AND  YR              = ''' + YR       + '''                                                                                ' );
         SQL.ADD ( '   AND  SEQ             = '   + SEQ                                                                                             );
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


(*사용부서 입고공통자료 생성*)
function set_GEUSDICT( PRE_TOUT_CD, DEPT_CD, YR , SEQ, JOB_KBN : String) : Integer;
var 
   ADOQuery9 : TADOQuery;
   ADOTmp    : TADOQuery;
   lsStep : String;  
   lsPUTIN_CLS : String;
   lsDEPT_CD   : String;
   lsYR        : String;
   lsSEQ       : String;
   
begin
   Result := 0;
   lsStep := '';
   lsPUTIN_CLS := '';
   lsDEPT_CD   := '';
   lsYR        := '';
   lsSEQ       := '';
   
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      
      ADOTmp := TADOQuery.Create(Application);
      ADOTmp.Connection := DM0.ADOConnection1;

      with ADOQuery9 do
      begin

         lsStep := '선납불출후 사용부서 입고생성 대상 데이터 조회'  ;
         ADOTmp.Close;
         ADOTmp.SQL.Clear;
         ADOTmp.SQL.Add( ' select ''A''                          PUTIN_CLS                                ');      
         ADOTmp.SQL.Add( '       ,A.RECE_DEPT_CD                 DEPT_CD                                  ');
         ADOTmp.SQL.Add( '       ,A.YR                           YR                                       ');
         ADOTmp.SQL.Add( '       ,A.IP_SEQ                       SEQ                                      ');
         ADOTmp.SQL.Add( '       ,A.DEPT_CD                      SEND_DEPT_CD                             ');
         ADOTmp.SQL.Add( '       ,A.PRE_TOUT_CD||                                                         ');
         ADOTmp.SQL.Add( '        rtrim(A.DEPT_CD)+replicate(''-'', 5-char_length(rtrim(A.DEPT_CD)))||    ');
         ADOTmp.SQL.Add( '        A.YR||Convert(VarChar,A.SEQ)   SUB_DOC_NO                               ');
         ADOTmp.SQL.Add( '       ,A.TOUT_DTE                     PUTIN_DTE                                ');
         ADOTmp.SQL.Add( '       ,A.MTR_CNT                      MTR_CNT                                  ');
         ADOTmp.SQL.Add( '       ,A.ID                           ID                                       ');
         ADOTmp.SQL.Add( '       ,A.USER_DATE                    USER_DATE                                ');
         ADOTmp.SQL.Add( '       ,B.LINE_NO                      LINE_NO                                  ');
         ADOTmp.SQL.Add( '       ,B.ASSET_CLS                    ASSET_CLS                                ');
         ADOTmp.SQL.Add( '       ,B.MTR_CD                       MTR_CD                                   ');
         ADOTmp.SQL.Add( '       ,B.MTR_SUBCD                    MTR_SUBCD                                ');
         ADOTmp.SQL.Add( '       ,B.QTY * isnull(C.CONV_QTY,1)   QTY                                      ');
         ADOTmp.SQL.Add( '       ,B.DMG_QTY                      DMG_QTY                                  ');
         ADOTmp.SQL.Add( '   from GESOTCMT A,                                                             ');
         ADOTmp.SQL.Add( '        GESOTDET B,                                                             ');
         ADOTmp.SQL.Add( '        GEUSDSTT C                                                              ');
         ADOTmp.SQL.Add( '  where A.PRE_TOUT_CD = ''' + PRE_TOUT_CD + '''                                 ');
         ADOTmp.SQL.Add( '    and A.DEPT_CD     = ''' + DEPT_CD     + '''                                 ');
         ADOTmp.SQL.Add( '    and A.YR          = ''' + YR          + '''                                 ');
         ADOTmp.SQL.Add( '    and A.SEQ         = '   + SEQ                                                );
         ADOTmp.SQL.Add( '    and B.PRE_TOUT_CD = A.PRE_TOUT_CD                                           '); 
         ADOTmp.SQL.Add( '    and B.DEPT_CD     = A.DEPT_CD                                               ');
         ADOTmp.SQL.Add( '    and B.YR          = A.YR                                                    ');
         ADOTmp.SQL.Add( '    and B.SEQ         = A.SEQ                                                   ');
         ADOTmp.SQL.Add( '    and C.USE_DEPT_CD = A.RECE_DEPT_CD                                          ');
         ADOTmp.SQL.Add( '    and C.MANA_DEPT_CD= A.DEPT_CD                                               ');
         ADOTmp.SQL.Add( '    and C.ASSET_CLS   = B.ASSET_CLS                                             ');
         ADOTmp.SQL.Add( '    and C.MTR_CD      = B.MTR_CD                                                ');
         ADOTmp.SQL.Add( '    and C.MTR_SUBCD   = B.MTR_SUBCD                                             ');
         ADOTmp.SQL.Add( ' order by B.LINE_NO                                                             ');
         ADOTmp.Open;   
   
         if ADOTmp.RecordCount < 1 then
         begin
            Result := 1; 
            Exit;
         end;
         
         lsPUTIN_CLS := ADOTmp.FieldByName('PUTIN_CLS').AsString;
         lsDEPT_CD   := ADOTmp.FieldByName('DEPT_CD'  ).AsString;
         lsYR        := ADOTmp.FieldByName('YR'       ).AsString;
         lsSEQ       := IntToStr(ADOTmp.FieldByName('SEQ').AsInteger);
         
        
         
         if (JOB_KBN <> 'I' ) then
         begin
   
            SQL.Clear;
            lsStep := '기존 사용부서 입고명세[GEUSDIDT] 삭제';   
            SQL.Add(' delete                                       ');
            SQL.Add('   from GEUSDIDT                              ');
            SQL.Add('  where PUTIN_CLS = ''' + lsPUTIN_CLS  + '''  ');
            SQL.Add('    and DEPT_CD   = ''' + lsDEPT_CD    + '''  ');
            SQL.Add('    and YR        = ''' + lsYR         + '''  ');
            SQL.Add('    and SEQ       = '   + lsSEQ                );
            ExecSQL;


            SQL.Clear;
            lsStep := '기존 사용부서 입고공통[GEUSDICT] 삭제';   
            SQL.Add(' delete                                       ');
            SQL.Add('   from GEUSDICT                              ');
            SQL.Add('  where PUTIN_CLS = ''' + lsPUTIN_CLS  + '''  ');
            SQL.Add('    and DEPT_CD   = ''' + lsDEPT_CD    + '''  ');
            SQL.Add('    and YR        = ''' + lsYR         + '''  ');
            SQL.Add('    and SEQ       = '   + lsSEQ                );
            ExecSQL;
         end;
         
         if (JOB_KBN = 'D') then    (*선납 불출번호 삭제일경우는 기존입고내역 삭제후 Exit *)
         begin
            Result := 1;
            Exit;
         end;
         
         
         ADOTmp.First;
         
         
         SQL.Clear;
         lsStep := '사용부서 입고공통[GEUSDICT]테이블  등록';
         SQL.Add( ' insert into GEUSDICT ( PUTIN_CLS                                                         ');
         SQL.Add( '                      , DEPT_CD                                                           ');
         SQL.Add( '                      , YR                                                                ');
         SQL.Add( '                      , SEQ                                                               ');
         SQL.Add( '                      , SEND_DEPT_CD                                                      ');
         SQL.Add( '                      , SUB_DOC_NO                                                        ');
         SQL.Add( '                      , PUTIN_DTE                                                         ');
         SQL.Add( '                      , MTR_CNT                                                           ');
         SQL.Add( '                      , ID                                                                ');
         SQL.Add( '                      , USER_DATE  )                                                      ');
         SQL.Add( '              values (  rtrim(''' + ADOTmp.FieldByName('PUTIN_CLS').AsString    + ''')    ');
         SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('DEPT_CD').AsString      + ''')    ');
         SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('YR').AsString           + ''')    ');
         SQL.Add( '                      , '         + IntToStr(ADOTmp.FieldByName('SEQ').AsInteger)          );
         SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('SEND_DEPT_CD').AsString + ''')    ');
         SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('SUB_DOC_NO').AsString   + ''')    ');
         SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('PUTIN_DTE').AsString    + ''')    ');
         SQL.Add( '                      , '         + IntToStr(ADOTmp.FieldByName('MTR_CNT').AsInteger)      );
         SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('ID').AsString           + ''')    ');
         SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('USER_DATE').AsString    + ''')    ');
         SQL.Add( '                     )                                                                    ');
         ExecSQL;


         while Not (ADOTmp.EOF) do
         begin         
            SQL.Clear;
            lsStep := '사용부서 입고명세[GEUSDIDT]테이블  등록';
            SQL.Add( ' insert into GEUSDIDT ( PUTIN_CLS                                                         ');
            SQL.Add( '                      , DEPT_CD                                                           ');
            SQL.Add( '                      , YR                                                                ');
            SQL.Add( '                      , SEQ                                                               ');
            SQL.Add( '                      , LINE_NO                                                           ');
            SQL.Add( '                      , ASSET_CLS                                                         ');
            SQL.Add( '                      , MTR_CD                                                            ');
            SQL.Add( '                      , MTR_SUBCD                                                         ');
            SQL.Add( '                      , QTY                                                               ');
            SQL.Add( '                      , DMD_QTY     )                                                     ');
            SQL.Add( '              values (  rtrim(''' + ADOTmp.FieldByName('PUTIN_CLS').AsString      + ''')  ');
            SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('DEPT_CD').AsString        + ''')  ');
            SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('YR').AsString             + ''')  ');
            SQL.Add( '                      , '         + IntToStr(ADOTmp.FieldByName('SEQ').AsInteger)          );
            SQL.Add( '                      , '         + IntToStr(ADOTmp.FieldByName('LINE_NO').AsInteger)      );
            SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('ASSET_CLS').AsString      + ''')  ');
            SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('MTR_CD').AsString         + ''')  ');
            SQL.Add( '                      , rtrim(''' + ADOTmp.FieldByName('MTR_SUBCD').AsString      + ''')  ');
            SQL.Add( '                      , '         + IntToStr(ADOTmp.FieldByName('QTY').AsInteger)          );
            SQL.Add( '                      , '         + IntToStr(ADOTmp.FieldByName('DMG_QTY').AsInteger)      );
            SQL.Add( '                     )                                                                    ');
            ExecSQL;
            ADOTmp.Next;      
         end;                 
      end         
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


function ge1_t_07_023(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	I_SLP_CLS: String;
	I_DEPT_CD: String;
	I_YR: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	REGDTE: String;
	FIS_YR: String;
	COST_UNT: String;
	FIS_MONTH: String;
	AGRE_STEP: String;
	PUTIN_NO_noseq: String;
	CONV_QTY: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   OraQuery1: TOraQuery;
   tmpQuery  : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   lsNextSeq, lsStep : String;
   lsPUTIN_NO,ls_old_PUTIN_SUM_QTY : String;
   lfPutin_sum_qty : Double;

begin
   llRc := 0;
   Result := llRc;
   lsStep := '';
   try
      OraQuery1 := TOraQuery.Create(Application);
      OraQuery1.Session := DM0.OraSession1;
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      tmpQuery  := TADOQuery.Create(Application);
      tmpQuery.Connection := DM0.ADOConnection1;
      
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

         lsPUTIN_NO := PUTIN_NO_noseq+lsNextSEQ;
         (*입고공통테이블 insert*)
         llRc := ins_GESINCMT(PUTIN_CLS,	DEPT_CD,	YR, lsNextSEQ,SEND_DEPT_CD ,	VENDOR_CD, SUB_DOC_NO,		PUTIN_DTE,
                	        			  TOT_MONY, MTR_CNT,		PUTIN_CLS_CD,	DELAY_DAYS,	PLACE, ID,	USER_DATE);

         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*계약/납품지시공통테이블 UPDATE*)
         llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID,  USER_DATE,
                              CONT_SEND_CD , CONT_SEND_DEPT_CD , CONT_SEND_YR , CONT_SEND_SEQ);

         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         
         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin

            (*자산관리부 입고명세 테이블 insert*)
            llRc := ins_GESINDET(	PUTIN_CLS,	DEPT_CD,	YR, lsNextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                                  QTY[liInx],	PRC[liInx],PUTIN_MONY[liInx], MAKER_CD[liInx], CONT_POINT_QTY[liInx]);

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
            tmpQuery.Close;
            tmpQuery.SQL.Clear;
            lsStep := '계약납품지시명세 테이블의 기존 입고누적수량 조회 ';
            tmpQuery.SQL.Text := ' select isnull(PUTIN_SUM_QTY,0) PUTIN_SUM_QTY '
                               + '   from GECDDETT                         '
                               + '  Where CONT_SEND_CD   = :CONT_SEND_CD   '
                               + '    and DEPT_CD        = :DEPT_CD        '
                               + '    and YR             = :YR             '
                               + '    and SEQ            = :SEQ            '
                               + '    and LINE_NO        = :LINE_NO        ' ;

            tmpQuery.Parameters.ParamByName('CONT_SEND_CD'  ).Value := CONT_SEND_CD                    ;
            tmpQuery.Parameters.ParamByName('DEPT_CD'       ).Value := CONT_SEND_DEPT_CD               ;
            tmpQuery.Parameters.ParamByName('YR'            ).Value := CONT_SEND_YR                    ;
            tmpQuery.Parameters.ParamByName('SEQ'           ).Value := StrToIntDef(CONT_SEND_SEQ ,0)   ;
            tmpQuery.Parameters.ParamByName('LINE_NO'       ).Value := StrToIntDef(LINE_NO[liInx],0)   ;

            tmpQuery.Open;
            if  tmpQuery.RecordCount < 1 then
            begin
               Showmessage('계약/납품지시 명세자료가 없습니다.');
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            ls_old_PUTIN_SUM_QTY    := FloatToStr(tmpQuery.FieldByName('PUTIN_SUM_QTY' ).AsFloat);

            (*계약/납품지시공통테이블 UPDATE*)
            llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                                 CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY,0)+StrToFloatDef(QTY[liInx],0)/StrToFloatDef(CONV_QTY[liInx],0);

            (*계약/납품지시명세 테이블 입고누적수량 을 update   *)
            llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                                 CONT_SEND_CD,CONT_SEND_DEPT_CD,CONT_SEND_YR, CONT_SEND_SEQ,
                                 ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx] );
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;


            (*입고명세 테이블 수수료율Update *)
            llRc := upd_GESINDET02(PUTIN_MONY[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                                   PUTIN_CLS,	DEPT_CD,	YR, lsNextSeq, LINE_NO[liInx],
                                   CONT_SEND_CD , CONT_SEND_DEPT_CD , CONT_SEND_YR , CONT_SEND_SEQ );

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*선납일통계 테이블 설정*)
            llRc := set_GESSTMTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],PUTIN_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;

         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (신규등록)   2004-07-06 선납입고화면에서 처리하도록 수정
         llRc := sendMIS_INVOICE2('I', PUTIN_CLS, DEPT_CD, YR, lsNextSEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            Exit;
         end;
         *)
      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := ora_rollback_work(OraQuery1);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := ora_Commit_work(OraQuery1);
   llRc := StrToIntDef(lsNextSeq,0);
   Result := llRc;
end;

function ge1_t_07_024(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	PUTIN_MONY_MINUS: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	REGDTE: String;
	FIS_YR: String;
	COST_UNT: String;
	FIS_MONTH: String;
	AGRE_STEP: String;
	PUTIN_NO_noseq: String;
	CONV_QTY: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   OraQuery1 : TOraQuery;
   llRc : Integer;
   liInx : Integer;
   lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ : String;
   lsPUTIN_NO, ls_old_PUTIN_SUM_QTY : String;
   lfPutin_sum_qty : Double;
   lfCONT_POINT_QTY : Double;
   lsStep : String;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   lfPutin_sum_qty := 0;
   lfCONT_POINT_QTY := 0;
   try
      OraQuery1 := TOraQuery.Create(Application);
      OraQuery1.Session := DM0.OraSession1;

      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (전송취소)  2004-07-06 선납입고화면에서 처리하도록 수정
         llRc := sendMIS_INVOICE2('D', PUTIN_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            Exit;
         end;
          *)


         (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 선납 입고공통테이블에서 조회해옴*)
         llRc := sel_GESINCMT(PUTIN_CLS,  DEPT_CD,	 YR, SEQ,
                              lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ );
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*자산관리부 선납입고공통 테이블 Update*)
         llRc := upd_GESINCMT(PUTIN_DTE, TOT_MONY, MTR_CNT,	PUTIN_CLS_CD, DELAY_DAYS, PLACE,
                              ID, USER_DATE, PUTIN_CLS,		DEPT_CD,	YR, SEQ) ;
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin
            lsPUTIN_NO := PUTIN_NO_noseq+SEQ;
            (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
            lfCONT_POINT_QTY := StrToFloatDef(CONT_POINT_QTY[liInx],0) / StrToFloatDef(CONV_QTY[liInx],0);

            llRc := sel_GECDDETT02(lsSUB_DOC_NO_CLS,lsSUB_DOC_NO_DEPT,lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                                   ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], FloatToStr(lfCONT_POINT_QTY),
                                   ls_old_PUTIN_SUM_QTY);
            if llRc < 1 then
            begin

               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            if StateFlag[liInx] <> 'I' then
            begin
               (*자산관리부 선납입고명세 테이블 Update*)
               llRc := upd_GESINDET(QTY[liInx],PRC[liInx], PUTIN_MONY[liInx], PUTIN_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               (*계약/납품지시공통테이블 UPDATE*)
               llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID,  USER_DATE,
                                    lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;


               lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY,0)+StrToFloatDef(QTY_MINUS[liInx],0)/StrToFloatDef(CONV_QTY[liInx],0);

               (*계약/납품지시명세 테이블 입고누적수량 을 update*)
               llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                                    lsSUB_DOC_NO_CLS,lsSUB_DOC_NO_DEPT,lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                                    ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx] );
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;


            end
            else if StateFlag[liInx] = 'I' then
            begin

               (*자산관리부 선납 입고명세 테이블 insert*)
               llRc := ins_GESINDET(	PUTIN_CLS,	DEPT_CD,	YR,SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                                     QTY[liInx],	PRC[liInx],PUTIN_MONY[liInx], MAKER_CD[liInx], CONT_POINT_QTY[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               (*계약/납품지시공통테이블 UPDATE*)
               llRc := upd_GECDCMNT(SEND_END_CD, lsPUTIN_NO, ID, USER_DATE,
                                    CONT_SEND_CD, CONT_SEND_DEPT_CD, CONT_SEND_YR, CONT_SEND_SEQ);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;

               lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY,0)+StrToFloatDef(QTY[liInx],0)/StrToFloatDef(CONV_QTY[liInx],0);

               (*계약/납품지시명세 테이블 입고누적수량 을 update*)
               llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                                   lsSUB_DOC_NO_CLS,lsSUB_DOC_NO_DEPT,lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                                   ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx] );
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end;

            (*입고명세 테이블 수수료율Update*)
            llRc := upd_GESINDET02(PUTIN_MONY[liInx], ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],
                                  	PUTIN_CLS,	DEPT_CD,	YR,SEQ,LINE_NO[liInx],  
                                   CONT_SEND_CD , CONT_SEND_DEPT_CD , CONT_SEND_YR , CONT_SEND_SEQ );

            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*선납일통계 테이블 설정*)
            llRc := set_GESSTMTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],PUTIN_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

         end;

         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (전송신규등록) 2004-07-06 선납입고화면에서 처리하도록 수정
         llRc := sendMIS_INVOICE2('I', PUTIN_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            Exit;
         end;
         *)
      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := ora_rollback_work(OraQuery1);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := ora_commit_work(OraQuery1);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_07_025(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	PUTIN_MONY_MINUS: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	BUY_REQ_NO: String;
	CONV_QTY: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   OraQuery1 : TOraQuery;
   llRc : Integer;
   liInx : Integer;
   lsPUTIN_NO : String;
   lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ : String;
   lfCONT_POINT_QTY,  lfPutin_sum_qty : Double;
   ls_old_PUTIN_SUM_QTY : String;
   lsStep : String;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   try
      OraQuery1 := TOraQuery.Create(Application);
      OraQuery1.Session := DM0.OraSession1;

      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin

         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (전송취소)   2004-07-06 선납입고화면에서 처리하도록 수정
         llRc := sendMIS_INVOICE2('D', PUTIN_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            Exit;
         end;
          *)

        (*입고명세 테이블 삭제*)
         llRc := del_GESINDET(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO[0]) ;
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         TOT_MONY := FloatToStr(StrToFloatDef(TOT_MONY,0)-StrToFloatDef(PUTIN_MONY,0));
        (*자산관리부 입고공통 테이블 Update*)
         llRc := upd_GESINCMT(PUTIN_DTE, TOT_MONY, MTR_CNT,	PUTIN_CLS_CD, DELAY_DAYS, PLACE,
                              ID, USER_DATE, PUTIN_CLS,		DEPT_CD,	YR, SEQ) ;
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
         llRc := sel_GESINCMT(PUTIN_CLS,  DEPT_CD,	 YR, SEQ,
                              lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ );
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         lsPUTIN_NO := PUTIN_CLS+ConCatDept(DEPT_CD)+YR+SEQ;
         (*계약/납품지시공통 테이블을 update*)
         llRc := upd_GECDCMNT('', lsPUTIN_NO, ID,  USER_DATE,	lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;
         (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
         lfCONT_POINT_QTY := StrToFloatDef(CONT_POINT_QTY[0],0) / StrToFloatDef(CONV_QTY[0],0);

         llRc := sel_GECDDETT02(lsSUB_DOC_NO_CLS,lsSUB_DOC_NO_DEPT,lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                                ASSET_CLS[0], MTR_CD[0], MTR_SUBCD[0], FloatToStr(lfCONT_POINT_QTY),
                                ls_old_PUTIN_SUM_QTY);
         if llRc < 1 then
         begin
            
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY,0)+StrToFloatDef(QTY[liInx],0)/StrToFloatDef(CONV_QTY[liInx],0);
         (*계약/납품지시명세 테이블 입고누적수량 을 update*)
         llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                              CONT_SEND_CD,CONT_SEND_DEPT_CD,CONT_SEND_YR, CONT_SEND_SEQ,
                              ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx] );
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*선납일통계 테이블 설정*)
         llRc := set_GESSTMTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],PUTIN_DTE);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;


         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (신규등록)    2004-07-06 선납입고화면에서 처리하도록 수정
         llRc := sendMIS_INVOICE2('I', PUTIN_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            Exit;
         end;
          *)
      end;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := ora_rollback_work(OraQuery1);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := ora_commit_work(OraQuery1);
   llRc := 1;
   Result := llRc;

end;

function ge1_t_07_026(ROW_CNT: String;
	CONT_SEND_CD: String;
	CONT_SEND_DEPT_CD: String;
	CONT_SEND_YR: String;
	CONT_SEND_SEQ: String;
	PUTIN_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CONT_POINT_QTY: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	PRC: Variant;
	PUTIN_MONY: Variant;
	PUTIN_MONY_MINUS: Variant;
	MAKER_CD: Variant;
	StateFlag: Variant;
	FXASSET_MGTNO: Variant;
	ACCT_CD: Variant;
	PUTIN_END_YN: Variant;
	SEND_DEPT_CD: String;
	VENDOR_CD: String;
	SUB_DOC_NO: String;
	PUTIN_DTE: String;
	TOT_MONY: String;
	MTR_CNT: String;
	PUTIN_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	SEND_END_CD: String;
	LST_PUTIN_DTE: String;
	YR_MON: String;
	DELAY_DAYS: String;
	PLACE: String;
	BUD_DTE: String;
	BUY_REQ_NO: String;
	CONV_QTY: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   OraQuery1 : TORAQuery;
   llRc : Integer;
   liInx : Integer;
   lsNextSeq : String;
   lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ  : String;
   lsPUTIN_NO : STring;
   ls_old_PUTIN_SUM_QTY : String;
   lfCONT_POINT_QTY, lfPutin_sum_qty : Double;
   lsStep : String;
begin
   llRc := 0;
   lsStep := '';
   Result := llRc;
   lsPUTIN_NO := '';
   try
      OraQuery1 := TOraQuery.Create(Application);
      OraQuery1.Session := DM0.OraSession1;

      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*입고내역 EZ중간서버 MIS_INVOICE테이블에 반영-ge1_ez_module.pas  (전송취소)   2004-07-06 선납입고화면에서 처리하도록 수정
         llRc := sendMIS_INVOICE2('D', PUTIN_CLS, DEPT_CD, YR, SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := ora_rollback_work(OraQuery1);
            llRc := 0;
            Exit;
         end;
         *)
         (*계납/지시공통/명세테이블 수정을 위해 필요한 seq를 입고공통테이블에서 조회해옴*)
         llRc := sel_GESINCMT(PUTIN_CLS,  DEPT_CD,	 YR, SEQ,
                              lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ );
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToInt(ROW_CNT)-1 do
         begin

            (*계약납품지시명세 테이블 => 기존 입고누적수량 조회*)
            lfCONT_POINT_QTY := StrToFloatDef(CONT_POINT_QTY[liInx],0) / StrToFloatDef(CONV_QTY[liInx],0);

            llRc := sel_GECDDETT02(lsSUB_DOC_NO_CLS,lsSUB_DOC_NO_DEPT,lsSUB_DOC_NO_YR, lsSUB_DOC_NO_SEQ,
                                   ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], FloatToStr(lfCONT_POINT_QTY),
                                   ls_old_PUTIN_SUM_QTY);
            if llRc < 1 then
            begin
              
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            lfPutin_sum_qty := StrToFloatDef(ls_old_PUTIN_SUM_QTY,0)-StrToFloatDef(QTY[liInx],0)/StrToFloatDef(CONV_QTY[liInx],0);
            (*계약/납품지시명세 테이블 입고누적수량 을 update*)
            llRc := upd_GECDDETT(FloatToStr(lfPutin_sum_qty), PUTIN_DTE, PUTIN_END_YN[liInx], FXASSET_MGTNO[liInx],
                                 CONT_SEND_CD,CONT_SEND_DEPT_CD,CONT_SEND_YR, CONT_SEND_SEQ,
                                 ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx] );
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*입고명세 테이블 삭제*)
            llRc := del_GESINDET(PUTIN_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx]) ;
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*선납일통계 테이블 설정*)
            llRc := set_GESSTMTT(ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx],PUTIN_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

         end;

         (*계약/납품지시공통 테이블을 update*)
         llRc := upd_GECDCMNT('', '', ID,  USER_DATE,	lsSUB_DOC_NO_CLS , lsSUB_DOC_NO_DEPT , lsSUB_DOC_NO_YR , lsSUB_DOC_NO_SEQ);
         if llRc < 1 then
         begin

            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;





         (*자산관리부 선납입고 공통 테이블 삭제*)
         llRc := del_GESINCMT(PUTIN_CLS,DEPT_CD,YR,SEQ);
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
         llRc := ora_rollback_work(OraQuery1);
         llRc := 0;
         if lsStep <> '' then lsStep := lsStep + ' 오류입니다'+#13#10;
         Showmessage(lsStep + E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := ora_commit_work(OraQuery1);   
   llRc := 1;
   Result := llRc;
end;


function ge1_t_07_027(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	I_SLP_CLS: String;
	I_DEPT_CD: String;
	I_YR: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;              
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO_noseq: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	TOUT_MONY: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;

var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
   NextSeq : String;	//불출부서
   NextSeq1 : String;	//사용부서
   mtrcnt : Integer;
   count : Integer;
   newTOUT_NO : String;
   newrv : Integer;
   CONV_QTY : Integer;
   use_curr_stck_qty : Double;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      NextSeq  := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);  //전표번호
      NextSeq1 := get_nextSEQ('A', RECE_DEPT_CD, YR);       //사용부서입고번호


      with ADOQuery9 do   //불출공통
      begin
				 llRc :=  Ins_GESOTCMT(TOUT_CLS,DEPT_CD,YR,NextSeq,RECE_DEPT_CD,SUB_DOC_NO,TOUT_DTE,MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                               EQUIP_MGTNO,NextSeq1,ID,USER_DATE); // " " SUB_DOC_NO
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do  //불출명세
         begin
            llRc := Ins_GESOTDET(TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO[liInx], ASSET_CLS[liInx],MTR_CD[liInx],
                                    MTR_SUBCD[liInx], QTY[liInx],DMD_QTY[liInx]); //atof(DMD_QTY[i])
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*선납재고원장 설정*)
            llRc := set_GESSTMTT( ASSET_CLS[liInx],MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
         end;

         (*물품청구공통/명세에 불출완료여부, 불출누계수량 설정*)
         llRc := set_GEREQCMT(copy(SUB_DOC_NO,1,1), DeleteBar(copy(SUB_DOC_NO,2,5)), copy(SUB_DOC_NO,7,4), copy(SUB_DOC_NO,11,5), ID, USER_DATE);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*사용부서 입고공통자료 생성*)
         llRc := set_GEUSDICT( TOUT_CLS, DEPT_CD, YR , NextSeq, 'I');
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;


      End;
  except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         ShowMessage(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := StrToInt(NextSeq);
end;

function ge1_t_07_028(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	TOUT_MONY: Variant;
	TOUT_MONY_MINUS: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   NextSeq1 : String;
   mtrcnt : Integer;
   count : Integer;
   liInx : Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin
            if StateFlag[liInx] = 'I' then
            begin
    				   llRc := Ins_GESOTDET(TOUT_CLS, DEPT_CD, YR,SEQ, LINE_NO[liInx], ASSET_CLS[liInx],MTR_CD[liInx],
                                    MTR_SUBCD[liInx], QTY[liInx], DMD_QTY[liInx]);
               if llRc < 1 then
               begin
                  llRc := rollback_work(ADOQuery9);
                  llRc := 0;
                  Exit;
               end;
            end else
            begin
                 SQL.Clear ;
                 SQL.Text := ' update GESOTDET  Set             '+
                             '	  ASSET_CLS  ='''+ASSET_CLS[liInx]+''','+
                             '    MTR_CD     ='''+MTR_CD[liInx]+''',	  '+
                             '    MTR_SUBCD  ='''+MTR_SUBCD[liInx]+''','+
                             '    QTY        = isnull(convert(integer, '''+QTY[liInx]+'''),0),'+
                             '    DMG_QTY    = isnull(convert(integer, '''+DMD_QTY[liInx]+'''),0)'+
                             ' where PRE_TOUT_CD ='''+TOUT_CLS+''''+
                             '   and DEPT_CD ='''+DEPT_CD+''' '+
                             '   and YR      ='''+YR+'''      '+
                             '   and  SEQ    = convert(integer, '''+SEQ+''')'+
                             '   and  LINE_NO =convert(integer, '''+LINE_NO[liInx]+''')';
                 ExecSQL ;

                 if MTR_CNT   = '' then MTR_CNT  :='0';
                 if TOT_MONY  = '' then TOT_MONY :='0000.0';
                 SQL.Clear ;
                 SQL.Text := ' update GESOTCMT  Set   '+
                             '	RECE_DEPT_CD   ='''+RECE_DEPT_CD+''',        '+
                             '	SUB_DOC_NO     ='''+SUB_DOC_NO+''',	         '+
                             '	TOUT_DTE       ='''+TOUT_DTE+''',	           '+
                             '	MTR_CNT        =isnull(convert(integer, '''+MTR_CNT+'''),0),'+
                             '	TOT_MONY       =isnull(convert(float, '''+TOT_MONY+'''),0),	'+
                             '	TOUT_CLS_CD    ='''+TOUT_CLS_CD+''',	       '+
                             '	ID             ='''+ID+''',	                 '+
                             '	USER_DATE      ='''+USER_DATE+'''            '+
                             ' where PRE_TOUT_CD  ='''+TOUT_CLS+'''             '+
                             '   and DEPT_CD   ='''+DEPT_CD+'''              '+
                             '   and YR        ='''+YR+'''                   '+
                             '   and SEQ       =convert(integer, '''+SEQ+''')';
                 ExecSQL ;

                 (*선납재고원장 설정*)
                 llRc := set_GESSTMTT( ASSET_CLS[liInx],MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE);
                 if llRc < 1 then
                 begin
                    llRc := rollback_work(ADOQuery9);
                    llRc := 0;
                    Exit;
                 end;

             end;
          end; // for end
         (*물품청구공통/명세에 불출완료여부, 불출누계수량 설정*)
         llRc := set_GEREQCMT(copy(SUB_DOC_NO,1,1), DeleteBar(copy(SUB_DOC_NO,2,5)), copy(SUB_DOC_NO,7,4), copy(SUB_DOC_NO,11,5), ID, USER_DATE);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*사용부서 입고공통자료 생성*)
         llRc := set_GEUSDICT( TOUT_CLS, DEPT_CD, YR , SEQ, 'U');
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

      end;
  except 
      on  E: Exception do
      begin
          llRc := rollback_work(ADOQuery9);
          llRc := 0;
         ShowMessage(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_07_029(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	TOUT_MONY: Variant;
	TOUT_MONY_MINUS: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc,liInx : Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);

      with ADOQuery9 do
      begin
         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin

    				   	llRc := del_GESOTDET(TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            (*선납재고원장 설정*)
            llRc := set_GESSTMTT( ASSET_CLS[liInx],MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;

            if MTR_CNT  = '' then MTR_CNT   :='0';
            if TOT_MONY = '' then TOT_MONY  :='0.0';
            SQL.Clear ;
            SQL.Text := ' update GESOTCMT set    '+
                        '  MTR_CNT  = isnull(convert(integer, '''+inttostr(strtoint(MTR_CNT)-1)+'''), 0), '+
                        '  TOT_MONY = isnull(convert(float, '''+floattostr(strtofloat(TOT_MONY)-strtofloat(TOUT_MONY[liInx]))+'''),0.0),'+
                        '  ID       = '''+ID+''', '+
                        '	 USER_DATE = '''+USER_DATE+''''+
                        ' where PRE_TOUT_CD = '''+TOUT_CLS+''''+
                        '		and DEPT_CD  = '''+DEPT_CD+''''+
                        '   and YR       = '''+YR+''''+
                        '   and SEQ      = convert(float, '''+SEQ+''')   ';
            ExecSQL ;
         End;
         (*물품청구공통/명세에 불출완료여부, 불출누계수량 설정*)
         llRc := set_GEREQCMT(copy(SUB_DOC_NO,1,1), DeleteBar(copy(SUB_DOC_NO,2,5)), copy(SUB_DOC_NO,7,4), copy(SUB_DOC_NO,11,5), ID, USER_DATE);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*사용부서 입고공통자료 생성*)
         llRc := set_GEUSDICT( TOUT_CLS, DEPT_CD, YR , SEQ, 'U');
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
         ShowMessage(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge1_t_07_030(ROW_CNT: String;
	DMD_CLS: String;
	DMD_CLS_DEPT_CD: String;
	DMD_CLS_YR: String;
	DMD_CLS_SEQ: String;
	TOUT_CLS: String;
	DEPT_CD: String;
	YR: String;
	SEQ: String;
	RECE_DEPT_CD: String;
	SUB_DOC_NO: String;
	TOUT_DTE: String;
	EQUIP_MGTNO: String;
	MTR_CNT: String;
	TOT_MONY: String;
	TOUT_CLS_CD: String;
	ID: String;
	USER_DATE: String;
	TOUT_END_CD_M: String;
	TOUT_NO: String;
	FIS_DTE: String;
	YR_MON: String;
	LINE_NO: Variant;
	ASSET_CLS: Variant;
	MTR_CD: Variant;
	MTR_SUBCD: Variant;
	CURR_STCK_QTY: Variant;
	TOUT_END_CD_D: Variant;
	QTY: Variant;
	QTY_MINUS: Variant;
	TOUT_MONY: Variant;
	TOUT_MONY_MINUS: Variant;
	DMD_QTY: Variant;
	StateFlag: Variant;
	ACCT_CD: Variant;
	AVE_PRC: Variant): LongInt;
var
   ADOQuery9 : TADOQuery;
   llRc : Integer;
   liInx : Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         (*사용부서 입고공통자료 삭제*)
         llRc := set_GEUSDICT( TOUT_CLS, DEPT_CD, YR , SEQ, 'D');
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;


         for liInx := 0 to StrToIntDef(ROW_CNT,0)-1 do
         begin
			    	   	llRc := del_GESOTDET(TOUT_CLS,DEPT_CD,YR,SEQ,LINE_NO[liInx]);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;
            (*선납재고원장 설정*)
            llRc := set_GESSTMTT( ASSET_CLS[liInx],MTR_CD[liInx], MTR_SUBCD[liInx], TOUT_DTE);
            if llRc < 1 then
            begin
               llRc := rollback_work(ADOQuery9);
               llRc := 0;
               Exit;
            end;            
         end;
     			 llRc := del_GESOTCMT(TOUT_CLS,DEPT_CD,YR,SEQ);
         if llRc < 1 then
         begin
            llRc := rollback_work(ADOQuery9);
            llRc := 0;
            Exit;
         end;

         (*물품청구공통/명세에 불출완료여부, 불출누계수량 설정*)
         llRc := set_GEREQCMT(copy(SUB_DOC_NO,1,1), DeleteBar(copy(SUB_DOC_NO,2,5)), copy(SUB_DOC_NO,7,4), copy(SUB_DOC_NO,11,5), ID, USER_DATE);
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
         ShowMessage(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;


end.

