unit ge2_t_02_c;

interface

uses SysUtils,
     Classes,
     Windows,
     Messages,
     Controls,
     Forms,
     ADODB,
     Dialogs;

procedure geu_upd_GEUSDSTT_06 (UNT, CONV_UNT, CONV_QTY, PROT_STCK,
     SOME_STCK, DMD_1, POSI_CD,
     USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);

procedure gen_del_GEUSDLDT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);
procedure geu_del_GEUSDSTT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);

procedure ger_del_GEREQCMT (DMD_CLS, DEPT_CD, YR, NextSeq: string);

procedure ger_del_GEREQDET_01 (DMD_CLS, DEPT_CD, YR, NextSeq: string);

procedure ger_del_GEREQDET (DMD_CLS, DEPT_CD, YR, NextSeq, ASSET_CLS,
     MTR_CD, MTR_SUBCD: string);
procedure ger_upd_GEREQCMT (DMD_DTE, EMR_CLS,
     DMD_CLS, DEPT_CD, YR, SEQ: string);
procedure ger_ins_GEREQSTT (DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, SET_NM: string);

procedure ger_upd_GEREQSTT (QTY, SET_NM, DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);

procedure ger_upd_GEREQSTT_01 (SET_NM, DEPT_CD, DMD_SET_CD: string); // 새로운 명을

procedure geu_upd_GEUSDSTT_05 (SOME_STCK, DEPT_CD, MANA_DEPT_CD,
     ASSET_CLS, MTR_CD, MTR_SUBCD: string);
procedure ger_ins_GEREQCMT (DMD_CLS, DEPT_CD, YR, NextSeq,
     RECE_DEPT_CD, DMD_DTE, EM_CLS_CD,
     EMR_CLS, ID, USER_DATE, preorder: string);
procedure ger_upd_GEREQDET (DMD_QTY, DMD_CLS, DEPT_CD, YR, NextSeq,
     ASSET_CLS, MTR_CD, MTR_SUBCD: string);

procedure ger_ins_GEREQDET (DMD_CLS, DEPT_CD, YR, NextSeq, LINE_NO,
     ASSET_CLS, MTR_CD, MTR_SUBCD, DMD_QTY: string);
procedure gen_ins_GEUSDLDT (USE_DEPT_CD,
     MANA_DEPT_CD,
     ASSET_CLS,
     MTR_CD,
     MTR_SUBCD,
     DTE,
     B_M_STCK_QTY,
     PUTIN_SUM_QTY,
     TOUT_SUM_QTY,
     BACK_PUTIN_SUM_QTY,
     BACK_POUT_SUM_QTY,
     ADJ_SUM_QTY,
     BAD_SUM_QTY,
     OCS_SUM_QTY: string);

procedure geu_ins_GEUSDSTT_01 (USE_DEPT_CD,
     MANA_DEPT_CD,
     ASSET_CLS,
     MTR_CD,
     MTR_SUBCD,
     UNT,
     CONV_UNT,
     CONV_QTY,
     CURR_STCK_QTY,
     FST_PUTIN_DTE,
     FST_TOUT_DTE,
     MON_AVR_USE,
     PROT_STCK,
     SOME_STCK,
     DMD_1,
     POSI_CD: string);


function ger_sel_GEUSDSTT (DEPT_CD, MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

function ge2_t_02_020 (DMD_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     DMD_DTE: string;
     EM_CLS_CD: string;
     EMR_CLS: string;
     ID: string;
     USER_DATE: string;
     MstSave: string;
     MTR_CNT: Integer;
     COUNT: Integer;
     LINE_NO: Variant;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     DMD_QTY: Variant;
     OLD_QTY: Variant;
     StateFlg: Variant;
     MGT_DEPT: Variant;
     UNT: Variant;
     CONV_UNT: Variant;
     CONV_QTY: Variant): LongInt;
function ge2_t_02_021 (DEPT_CD: string;
     DMD_SET_CD: string): LongInt;
function ge2_t_02_022 (DEPT_CD: string;
     DMD_SET_CD: string;
     SET_NM: string;
     MANA_DEPT_CD: string;
     USER_DATE: string;
     ROW_CNT: Integer;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     SOME_STCK: Variant;
     QTY: Variant;
     StateFlag: Variant): LongInt;
function ge2_t_02_023 (USE_DEPT_CD: string;
     MANA_DEPT_CD: string;
     ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     UNT: string;
     CONV_UNT: string;
     CONV_QTY: Double;
     CURR_STCK_QTY: Double;
     PROT_STCK: Double;
     SOME_STCK: Double;
     DMD_1: Double;
     POSI_CD: string;
     SaveFlag: string;
     CreateDte: string): LongInt;

implementation

uses DBT0,GeFunc,
     GeCommon;

procedure geu_upd_GEUSDSTT_06 (UNT, CONV_UNT, CONV_QTY, PROT_STCK,
     SOME_STCK, DMD_1, POSI_CD,
     USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('update	GEUSDSTT                                        ');
               ADD ('set	UNT           = ''' + UNT + ''',                    ');
               ADD ('	CONV_UNT      = ''' + CONV_UNT + ''',               ');
               ADD ('	CONV_QTY      = convert(float, ''' + CONV_QTY + '''),   ');
               ADD ('	PROT_STCK     = convert(float, ''' + PROT_STCK + '''),  ');
               ADD ('	SOME_STCK     = convert(float, ''' + SOME_STCK + '''),  ');
               ADD ('	DMD_1         = convert(float, ''' + DMD_1 + '''),      ');
               ADD ('	POSI_CD       = ''' + POSI_CD + '''                 ');
               ADD ('where                                                   ');
               ADD ('	USE_DEPT_CD   = ''' + USE_DEPT_CD + '''             ');
               //2005-01-15               ADD('    and MANA_DEPT_CD  = '''+MANA_DEPT_CD+'''            ');
               ADD ('    and ASSET_CLS     = ''' + ASSET_CLS + '''               ');
               ADD ('    and MTR_CD        = ''' + MTR_CD + '''                  ');
               ADD ('    and MTR_SUBCD     = ''' + MTR_SUBCD + '''               ');
          end;
          ExecSQL;
     end;
end;

procedure gen_del_GEUSDLDT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('delete 	GEUSDLDT                      ');
               ADD ('where                               ');
               ADD ('	USE_DEPT_CD  = ''' + USE_DEPT_CD + ''' ');
               //2005-01-15            ADD('    and MANA_DEPT_CD = '''+MANA_DEPT_CD+''' ');
               ADD ('    and ASSET_CLS    = ''' + ASSET_CLS + '''   ');
               ADD ('    and MTR_CD       = ''' + MTR_CD + '''      ');
               ADD ('    and MTR_SUBCD    = ''' + MTR_SUBCD + '''   ');
          end;
          ExecSQL;
     end;
end;

procedure geu_del_GEUSDSTT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('delete 	GEUSDSTT                      ');
               ADD ('where                               ');
               ADD ('	USE_DEPT_CD  = ''' + USE_DEPT_CD + ''' ');
               //2005-01-15            ADD('    and MANA_DEPT_CD = '''+MANA_DEPT_CD+''' ');
               ADD ('    and ASSET_CLS    = ''' + ASSET_CLS + '''   ');
               ADD ('    and MTR_CD       = ''' + MTR_CD + '''      ');
               ADD ('    and MTR_SUBCD    = ''' + MTR_SUBCD + '''   ');
          end;
          ExecSQL;
     end;
end;

procedure ger_del_GEREQCMT (DMD_CLS, DEPT_CD, YR, NextSeq: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('delete	GEREQCMT               ');
               ADD ('where                         ');
               ADD ('	DMD_CLS   = ''' + DMD_CLS + '''  ');
               ADD ('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
               ADD ('    and YR        = ''' + YR + '''       ');
               ADD ('    and SEQ       = convert(integer, ''' + NextSeq + ''') ');
          end;
          ExecSQL;
     end;
end;

procedure ger_del_GEREQDET_01 (DMD_CLS, DEPT_CD, YR, NextSeq: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('delete	GEREQDET               ');
               ADD ('where                         ');
               ADD ('	DMD_CLS   = ''' + DMD_CLS + '''  ');
               ADD ('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
               ADD ('    and YR        = ''' + YR + '''       ');
               ADD ('    and SEQ       = convert(integer, ''' + NextSeq + ''') ');
          end;
          ExecSQL;
     end;
end;

procedure ger_del_GEREQDET (DMD_CLS, DEPT_CD, YR, NextSeq, ASSET_CLS,
     MTR_CD, MTR_SUBCD: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('delete	GEREQDET                          ');
               ADD ('where                                    ');
               ADD ('	DMD_CLS          = ''' + DMD_CLS + '''  ');
               ADD ('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
               ADD ('    and YR        = ''' + YR + '''       ');
               ADD ('    and SEQ       = convert(integer, ''' + NextSeq + ''') ');
               ADD ('    and ASSET_CLS = ''' + ASSET_CLS + '''');
               ADD ('    and MTR_CD    = ''' + MTR_CD + '''   ');
               ADD ('    and MTR_SUBCD = ''' + MTR_SUBCD + '''');
          end;
          ExecSQL;
     end;
end;

procedure ger_upd_GEREQCMT (DMD_DTE, EMR_CLS, DMD_CLS, DEPT_CD, YR, SEQ: string);
var
     ADOQuery9: TADOQuery;
     liMTR_CNT: Integer;
     ldTOT_DEMND_QTY: Double;

begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          SQL.Text := ' select sum(isnull(DMD_QTY,0))   TOT_DEMND_QTY  '
               + '       ,count(1)                 MTR_CNT             '
               + '   from GEREQDET                                     '
               + '    where DMD_CLS    = ''' + DMD_CLS + '''           '
               + '      and DEPT_CD    = ''' + DEPT_CD + '''           '
               + '      and YR         = ''' + YR + '''                '
               + '      and SEQ        =   ' + SEQ;
          Open;

          if RecordCount = 0 then
          begin
               Close;
               SQL.Clear;
               SQL.Text := ' delete from GEREQCMT                       '
                    + '    where DMD_CLS    = ''' + DMD_CLS + '''       '
                    + '      and DEPT_CD    = ''' + DEPT_CD + '''       '
                    + '      and YR         = ''' + YR + '''            '
                    + '      and SEQ        =   ' + SEQ;

               ExecSQL;
          end
          else
          begin
               liMTR_CNT       := FieldByName ('MTR_CNT').AsInteger;
               ldTOT_DEMND_QTY := FieldByName ('TOT_DEMND_QTY').AsFloat;

               Close;
               SQL.Clear;
               SQL.Text := ' update GEREQCMT                                      '
                    + '    set DMD_DTE       = ''' + DMD_DTE + '''                '
                    + '       ,MTR_CNT       = ' + IntToStr (liMTR_CNT)
                    + '       ,TOT_DEMND_QTY = ' + FloatToStr (ldTOT_DEMND_QTY)
                    + '       ,EMR_CLS       = ''' + EMR_CLS + '''                '
                    + '    where DMD_CLS    = ''' + DMD_CLS + '''                 '
                    + '      and DEPT_CD    = ''' + DEPT_CD + '''                 '
                    + '      and YR         = ''' + YR + '''                      '
                    + '      and SEQ        =   ' + SEQ;

               ExecSQL;
          end;

     end;
end;

procedure ger_upd_GEREQDET (DMD_QTY, DMD_CLS, DEPT_CD, YR, NextSeq,
     ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('update	GEREQDET                                           ');
               ADD ('set	DMD_QTY       = convert(float, ''' + DMD_QTY + ''')  ');
               ADD ('where                                                     ');
               ADD ('	DMD_CLS       = ''' + DMD_CLS + '''                      ');
               ADD ('    and DEPT_CD   = ''' + DEPT_CD + '''                   ');
               ADD ('    and YR        = ''' + YR + '''                        ');
               ADD ('    and SEQ       = convert(integer, ''' + NextSeq + ''') ');
               ADD ('    and ASSET_CLS = ''' + ASSET_CLS + '''                 ');
               ADD ('    and MTR_CD    = ''' + MTR_CD + '''                    ');
               ADD ('    and MTR_SUBCD = ''' + MTR_SUBCD + '''                 ');
          end;
          ExecSQL;
     end;
end;

procedure ger_ins_GEREQCMT (DMD_CLS, DEPT_CD, YR, NextSeq,
     RECE_DEPT_CD, DMD_DTE, EM_CLS_CD,
     EMR_CLS, ID, USER_DATE, preorder: string);
var
     ADOQuery9: TADOQuery;
begin
     if preorder = '1' then
          preorder := 'Y'
     else
          preorder := 'N';

     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          //2005-01-10 신규등록시는 mtr_cnt등록하지 않음.
          with SQL do
          begin
               ADD ('insert into GEREQCMT(DMD_CLS,   ');
               ADD ('		     DEPT_CD,                ');
               ADD ('		     YR,                     ');
               ADD ('		     SEQ,                    ');
               ADD ('		     RECE_DEPT_CD,           ');
               ADD ('		     DMD_DTE,                ');
               ADD ('		     EM_CLS_CD,              ');
               ADD ('		     EMR_CLS,                ');
               ADD ('		     ID,                     ');
               ADD ('		     USER_DATE,              ');
               ADD ('		     PREORDER_YN)            ');
               ADD ('	      values(''' + DMD_CLS + ''',              ');
               ADD ('		     ''' + DEPT_CD + ''',                    ');
               ADD ('		     ''' + YR + ''',                         ');
               ADD ('		     convert(integer, ''' + NextSeq + '''),  ');
               ADD ('		     ''' + RECE_DEPT_CD + ''',               ');
               ADD ('		     ''' + DMD_DTE + ''',                    ');
               ADD ('		     ''' + EM_CLS_CD + ''',                  ');
               ADD ('		     ''' + EMR_CLS + ''',                    ');
               ADD ('		     ''' + ID + ''',                         ');
               ADD ('		     ''' + USER_DATE + ''',                  ');
               ADD ('		     ''' + preorder + ''')                   ');
          end;
          ExecSQL;
     end;

end;

procedure geu_ins_GEUSDSTT_01 (USE_DEPT_CD,
     MANA_DEPT_CD,
     ASSET_CLS,
     MTR_CD,
     MTR_SUBCD,
     UNT,
     CONV_UNT,
     CONV_QTY,
     CURR_STCK_QTY,
     FST_PUTIN_DTE,
     FST_TOUT_DTE,
     MON_AVR_USE,
     PROT_STCK,
     SOME_STCK,
     DMD_1,
     POSI_CD: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('insert into GEUSDSTT(USE_DEPT_CD,                            ');
               ADD ('		     MANA_DEPT_CD,                           ');
               ADD ('		     ASSET_CLS,                              ');
               ADD ('		     MTR_CD,                                 ');
               ADD ('		     MTR_SUBCD,                              ');
               ADD ('		     UNT,                                    ');
               ADD ('		     CONV_UNT,                               ');
               ADD ('		     CONV_QTY,                               ');
               //2005-02-14            ADD('		     CURR_STCK_QTY,                          ');
               ADD ('		     FST_PUTIN_DTE,                          ');
               ADD ('		     FST_TOUT_DTE,                           ');
               ADD ('		     MON_AVR_USE,                            ');
               ADD ('		     PROT_STCK,                              ');
               ADD ('		     SOME_STCK,                              ');
               ADD ('		     DMD_1,                                  ');
               ADD ('		     POSI_CD)                                ');
               ADD ('	      values(rtrim(''' + USE_DEPT_CD + '''),                    ');
               ADD ('		     rtrim(''' + MANA_DEPT_CD + '''),                          ');
               ADD ('		     rtrim(''' + ASSET_CLS + '''),                             ');
               ADD ('		     rtrim(''' + MTR_CD + '''),                                ');
               ADD ('		     rtrim(''' + MTR_SUBCD + '''),                             ');
               ADD ('		     rtrim(''' + UNT + '''),                                   ');
               ADD ('		     rtrim(''' + CONV_UNT + '''),                              ');
               ADD ('		     convert(float, ''' + CONV_QTY + '''),                      ');
               //2005-02-14            ADD('		     convert(float, '''+CURR_STCK_QTY+'''),                 ');
               ADD ('		     ''' + FST_PUTIN_DTE + ''',                         ');
               ADD ('		     ''' + FST_TOUT_DTE + ''',                          ');
               ADD ('		     convert(float, ''' + MON_AVR_USE + '''),                   ');
               ADD ('		     convert(float, ''' + PROT_STCK + '''),                     ');
               ADD ('		     convert(float, ''' + SOME_STCK + '''),                     ');
               ADD ('		     convert(float, ''' + DMD_1 + '''),                         ');
               if trim (POSI_CD) = '' then
                    ADD ('		     convert(char(6), getdate(), 12))                   ')
               else
                    ADD ('		     ''' + POSI_CD + ''')                         ');
          end;
          ExecSQL;
     end;
end;

procedure gen_ins_GEUSDLDT (USE_DEPT_CD,
     MANA_DEPT_CD,
     ASSET_CLS,
     MTR_CD,
     MTR_SUBCD,
     DTE,
     B_M_STCK_QTY,
     PUTIN_SUM_QTY,
     TOUT_SUM_QTY,
     BACK_PUTIN_SUM_QTY,
     BACK_POUT_SUM_QTY,
     ADJ_SUM_QTY,
     BAD_SUM_QTY,
     OCS_SUM_QTY: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('insert into GEUSDLDT(USE_DEPT_CD,                ');
               ADD ('                    MANA_DEPT_CD,                ');
               ADD ('                    ASSET_CLS,                   ');
               ADD ('                    MTR_CD,                      ');
               ADD ('                    MTR_SUBCD,                   ');
               ADD ('                    DTE,                         ');
               ADD ('                    B_M_STCK_QTY,                ');
               ADD ('                    PUTIN_SUM_QTY,               ');
               ADD ('                    TOUT_SUM_QTY,                ');
               ADD ('                    BACK_PUTIN_SUM_QTY,          ');
               ADD ('                    BACK_POUT_SUM_QTY,           ');
               ADD ('                    ADJ_SUM_QTY,                 ');
               ADD ('                    BAD_SUM_QTY,                 ');
               ADD ('                    OCS_SUM_QTY)                 ');
               ADD ('             values(''' + USE_DEPT_CD + ''',                ');
               ADD ('                    ''' + MANA_DEPT_CD + ''',               ');
               ADD ('                    ''' + ASSET_CLS + ''',                  ');
               ADD ('                    ''' + MTR_CD + ''',                     ');
               ADD ('                    ''' + MTR_SUBCD + ''',                  ');
               ADD ('                    ''' + DTE + ''',                        ');
               ADD ('                    convert(float, ''' + B_M_STCK_QTY + '''),       ');
               ADD ('                    convert(float, ''' + PUTIN_SUM_QTY + '''),      ');
               ADD ('                    convert(float, ''' + TOUT_SUM_QTY + '''),       ');
               ADD ('                    convert(float, ''' + BACK_PUTIN_SUM_QTY + '''), ');
               ADD ('                    convert(float, ''' + BACK_POUT_SUM_QTY + '''),  ');
               ADD ('                    convert(float, ''' + ADJ_SUM_QTY + '''),        ');
               ADD ('                    convert(float, ''' + BAD_SUM_QTY + '''),        ');
               ADD ('                    convert(float, ''' + OCS_SUM_QTY + '''))        ');
          end;
          SQL.SaveToFile ('c:\aa.sql');
          ExecSQL;
     end;
end;

procedure ger_ins_GEREQDET (DMD_CLS, DEPT_CD, YR, NextSeq, LINE_NO,
     ASSET_CLS, MTR_CD, MTR_SUBCD, DMD_QTY: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     if DMD_QTY = '' then
          DMD_QTY := '0.0';
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('insert into GEREQDET(DMD_CLS,                        ');
               ADD ('		     DEPT_CD,     	                              ');
               ADD ('		     YR,         	   	                            ');
               ADD ('		     SEQ,                                         ');
               ADD ('		     LINE_NO,                                     ');
               ADD ('		     ASSET_CLS,                                   ');
               ADD ('		     MTR_CD,                                      ');
               ADD ('		     MTR_SUBCD,                                   ');
               ADD ('		     DMD_QTY)                                     ');
               ADD ('	    values(''' + DMD_CLS + ''',                     ');
               ADD ('		     ''' + DEPT_CD + ''',                         ');
               ADD ('		     ''' + YR + ''',                              ');
               ADD ('		     convert(integer, ''' + NextSeq + '''),       ');
               ADD ('		     convert(integer, rtrim(''' + LINE_NO + ''')),');
               ADD ('		     ''' + ASSET_CLS + ''',                       ');
               ADD ('		     ''' + MTR_CD + ''',                          ');
               ADD ('		     ''' + MTR_SUBCD + ''',                       ');
               ADD ('		     convert(float, ''' + DMD_QTY + '''))		      ');
          end;
          ExecSQL;
     end;
end;

// 청구인서트

procedure ger_ins_GEREQSTT (DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, SET_NM: string);
var
     ADOQuery9: TADOQuery;
     rv: Integer;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('insert into GEREQSTT(DEPT_CD,      ');
               ADD ('												 DMD_SET_CD,');
               ADD ('                     ASSET_CLS,    ');
               ADD ('                     MTR_CD,       ');
               ADD ('                     MTR_SUBCD,    ');
               ADD ('                     QTY,          ');
               ADD ('                     SET_NM)       ');
               ADD ('              values(''' + DEPT_CD + ''',     ');
               ADD ('                     ''' + DMD_SET_CD + ''',  ');
               ADD ('                     ''' + ASSET_CLS + ''',   ');
               ADD ('                     ''' + MTR_CD + ''',      ');
               ADD ('                     ''' + MTR_SUBCD + ''',   ');
               ADD ('                     convert(float, ''' + QTY + '''), ');
               ADD ('                     rtrim(''' + SET_NM + '''))      ');
          end;
          rv := ExecSQL;
          //          showmessage(inttostr(rv));
     end;
end;

procedure ger_upd_GEREQSTT (QTY, SET_NM, DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('update 	GEREQSTT      ');
               ADD ('set	QTY        = convert(float, ''' + QTY + '''),       ');
               ADD ('	SET_NM     = rtrim(''' + SET_NM + ''')     ');
               ADD ('where                            ');
               ADD ('	DEPT_CD    = ''' + DEPT_CD + '''    ');
               ADD ('    and DMD_SET_CD = ''' + DMD_SET_CD + ''' ');
               ADD ('    and ASSET_CLS  = ''' + ASSET_CLS + '''  ');
               ADD ('    and MTR_CD     = ''' + MTR_CD + '''     ');
               ADD ('    and MTR_SUBCD  = ''' + MTR_SUBCD + '''  ');
          end;
          ExecSQL;
     end;
end;

procedure ger_upd_GEREQSTT_02 (SET_NM, DEPT_CD, DMD_SET_CD: string); // 기존 명을 지우고
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('update 	GEREQSTT      ');
               ADD ('  set	SET_NM     = rtrim(''' + SET_NM + ''')       ');
               ADD ('where                            ');
               ADD ('	DEPT_CD    = ''' + DEPT_CD + '''    ');
               ADD ('    and DMD_SET_CD = ''' + DMD_SET_CD + ''' ');
          end;
          ExecSQL;
     end;
end;

procedure ger_upd_GEREQSTT_01 (SET_NM, DEPT_CD, DMD_SET_CD: string); // 새로운 명을
var
     ADOQuery9: TADOQuery;
     rv: Integer;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('update 	GEREQSTT      ');
               ADD ('	set 		SET_NM     = ''' + StringReplace (SET_NM, '''', '''''', [rfReplaceAll]) + '''     ');
               ADD ('where                            ');
               ADD ('	DEPT_CD    = ''' + DEPT_CD + '''    ');
               ADD ('    and DMD_SET_CD = ''' + DMD_SET_CD + ''' ');
          end;
          rv := ExecSQL;
     end;
     ADOQuery9.Close;

end;

procedure geu_upd_GEUSDSTT_05 (SOME_STCK, DEPT_CD, MANA_DEPT_CD,
     ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
     ADOQuery9: TADOQuery;
     rv: Integer;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('update  GEUSDSTT    	                 ');
               ADD ('   set  SOME_STCK     = convert(float, ''' + SOME_STCK + ''')   ');
               ADD ('where                                ');
               ADD ('        USE_DEPT_CD   = ''' + DEPT_CD + ''' ');
               //2005-01-15            ADD('    and MANA_DEPT_CD  = '''+MANA_DEPT_CD+''' ');
               ADD ('    and ASSET_CLS     = ''' + ASSET_CLS + '''    ');
               ADD ('    and MTR_CD        = ''' + MTR_CD + '''       ');
               ADD ('    and MTR_SUBCD     = ''' + MTR_SUBCD + '''    ');
          end;
          rv := ExecSQL;
          //          showmessage(inttostr(rv));
     end;
end;

function ger_sel_GEUSDSTT (DEPT_CD, MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
var
     ADOQuery9: TADOQuery;
     Count: Integer;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          SQL.Clear;
          with SQL do
          begin
               ADD ('select                               ');
               ADD ('       isnull(CONV_QTY, 0) Chk   ');
               ADD ('from                                 ');
               ADD ('       GEUSDSTT                      ');
               ADD ('where                                ');
               ADD ('	USE_DEPT_CD   = ''' + DEPT_CD + ''' 				');
               //2005-01-15            ADD('    and MANA_DEPT_CD  = '''+MGT_DEPT+'''   ');
               ADD ('    and ASSET_CLS     = ''' + ASSET_CLS + '''   ');
               ADD ('    and MTR_CD        = ''' + MTR_CD + '''      ');
               ADD ('    and MTR_SUBCD     = ''' + MTR_SUBCD + '''   ');
          end;
     end;
     ADOQuery9.Open;

     Count := AdoQuery9.RecordCount;
     Result := Count;
end;


function ge2_t_02_020 (DMD_CLS: string;
     DEPT_CD      : string;
     YR           : string;
     SEQ          : string;
     RECE_DEPT_CD : string;
     DMD_DTE      : string;
     EM_CLS_CD    : string;
     EMR_CLS      : string;
     ID           : string;
     USER_DATE    : string;
     MstSave      : string;
     MTR_CNT      : Integer;
     COUNT        : Integer;
     LINE_NO      : Variant;
     ASSET_CLS    : Variant;
     MTR_CD       : Variant;
     MTR_SUBCD    : Variant;
     DMD_QTY      : Variant;
     OLD_QTY      : Variant;
     StateFlg     : Variant;
     MGT_DEPT     : Variant;
     UNT          : Variant;
     CONV_UNT     : Variant;
     CONV_QTY     : Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     NextSeq  : string;
     llRc     : Integer;
     i        : Integer;
     rv       : LongInt;
     fTotQty  : double;
     fCnt     : double;
     Code_chk : Integer;
     YR_DTE   : string;
     var_upd  : Boolean;
     var_del  : Boolean;
     preorder : Integer;
begin

     llRc    := 0;
     Result  := llRc;
     var_upd := false;
     var_del := false;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);

          if Trim (SEQ) <> '' then
               NextSeq := SEQ
          else begin
               NextSeq := get_nextSEQ (DMD_CLS, DEPT_CD, YR);

               if NextSeq = '0' then
               begin
                  Result := rollback_work (ADOQuery9);
                  Result := 0;
                  Exit;
               end;

          end;

          with ADOQuery9 do
          begin
               for i := 0 to COUNT - 1 do
               begin
                    if StateFlg[i] = 'I' then
                    begin
                         ger_ins_GEREQDET (DMD_CLS, DEPT_CD, YR, NextSeq, LINE_NO[i],
                                           ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], DMD_QTY[i]);
                    end
                    else if StateFlg[i] = 'E' then
                    begin //수정일때
                         var_upd := true;
                         ger_upd_GEREQDET (DMD_QTY[i], DMD_CLS, DEPT_CD, YR, NextSeq,
                                           ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);

                    end
                    else if StateFlg[i] = 'D' then
                    begin
                          //삭제일때
                         ger_del_GEREQDET (DMD_CLS, DEPT_CD, YR, NextSeq, ASSET_CLS[i],
                                           MTR_CD[i], MTR_SUBCD[i]);

                    end
                    else if StateFlg[i] = 'A' then
                    begin
                         //전체 삭제일때
                         var_del := true;
                         ger_del_GEREQDET_01 (DMD_CLS, DEPT_CD, YR, NextSeq); // 명세삭제
                         ger_del_GEREQCMT (DMD_CLS, DEPT_CD, YR, NextSeq);    // 공통삭
                    end; // else if end
               end; //for end

               ADOQuery9.Close;
               ADOQuery9.SQL.Clear;
               ADOQuery9.SQL.ADD (' select PREORDER_YN from GEMTCDIT where MTR_CD = ''' + MTR_CD[0] + '''  ');
               ADOQuery9.Open;
               if ADOQuery9.FieldByName ('PREORDER_YN').AsString = 'Y' then
                    preorder := 1;

               if (Trim (SEQ) = '') then //인서트 한번이라도 했으면 공통인서트 실행
                    ger_ins_GEREQCMT (DMD_CLS, DEPT_CD, YR, NextSeq,
                                      RECE_DEPT_CD, DMD_DTE, EM_CLS_CD,
                                      EMR_CLS, ID, USER_DATE, IntToStr (preorder));

               if var_del = False then //전체삭제가 아닐경우 청구공통 수정
                   ger_upd_GEREQCMT (DMD_DTE, EMR_CLS, DMD_CLS, DEPT_CD, YR, NextSeq);

          end;

     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := strtoint (NextSeq);
     ADOQuery9.Close;
     ADOQuery9.Free;
     Result := llRc;

end;

//function ge2_t_02_020_d(

// 저장

function ge2_t_02_022 (DEPT_CD: string;
     DMD_SET_CD: string;
     SET_NM: string;
     MANA_DEPT_CD: string;
     USER_DATE: string;
     ROW_CNT: Integer;
     ASSET_CLS: Variant;
     MTR_CD: Variant;
     MTR_SUBCD: Variant;
     SOME_STCK: Variant;
     QTY: Variant;
     StateFlag: Variant): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     i: Integer;
     rv: LongInt;
begin
     llRc := 0;
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);

          with ADOQuery9 do
          begin
               for i := 0 to ROW_CNT - 1 do
               begin
                    if StateFlag[i] = 'I' then //추가일때
                         ger_ins_GEREQSTT (DEPT_CD, DMD_SET_CD, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], QTY[i], '')
                    else if StateFlag[i] = 'E' then //수정일때
                         ger_upd_GEREQSTT (QTY[i], '', DEPT_CD, DMD_SET_CD, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i])
                    else if StateFlag[i] = 'D' then //삭제일때
                    begin
                         SQL.Clear;
                         SQL.Text := ' delete from GEREQSTT                          '
                              + '  where DEPT_CD    = ''' + DEPT_CD + ''''
                              + '    and DMD_SET_CD = ''' + DMD_SET_CD + ''''
                              + '    and ASSET_CLS  = ''' + ASSET_CLS[i] + ''''
                              + '    and MTR_CD     = ''' + MTR_CD[i] + ''''
                              + '    and MTR_SUBCD  = ''' + MTR_SUBCD[i] + '''';
                         ExecSQL;

                    end;
                    geu_upd_GEUSDSTT_05 (SOME_STCK[i], DEPT_CD, MANA_DEPT_CD, ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
               end;

               ger_upd_GEREQSTT_01 (SET_NM, DEPT_CD, DMD_SET_CD); // 새로운 명을 입력

          end;

     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := 1;
     Result := llRc;
end;

function ge2_t_02_023 (USE_DEPT_CD: string;
     MANA_DEPT_CD: string;
     ASSET_CLS: string;
     MTR_CD: string;
     MTR_SUBCD: string;
     UNT: string;
     CONV_UNT: string;
     CONV_QTY: Double;
     CURR_STCK_QTY: Double;
     PROT_STCK: Double;
     SOME_STCK: Double;
     DMD_1: Double;
     POSI_CD: string;
     SaveFlag: string;
     CreateDte: string): LongInt;
var
     ADOQuery9: TADOQuery;
     llRc: Integer;
     i: Integer;
     rv: LongInt;
begin
     llRc := 0;
     Result := llRc;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          llRc := begin_work (ADOQuery9);

          with ADOQuery9 do
          begin
               if SaveFlag = 'I' then
               begin
                    (* 2005-02-14 신규등록시에. 일통계정보 생성하지 않음. 신규등록후 이전일자의 재고변동등록을 하는경우 데이터 불일치 발생.
                            gen_ins_GEUSDLDT(USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD,
                                                  CreateDte, floattostr(CURR_STCK_QTY), '0', '0', '0', '0', '0', '0', '0');
                    *)
                    geu_ins_GEUSDSTT_01 (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD,
                         UNT, CONV_UNT, floattostr (CONV_QTY), floattostr (CURR_STCK_QTY), '9999-12-31', '9999-12-31',
                         '0', floattostr (PROT_STCK), floattostr (SOME_STCK), floattostr (DMD_1), POSI_CD);
               end
               else if SaveFlag = 'E' then
               begin
                    geu_upd_GEUSDSTT_06 (UNT, CONV_UNT, floattostr (CONV_QTY), floattostr (PROT_STCK),
                         floattostr (SOME_STCK), floattostr (DMD_1), POSI_CD,
                         USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD);

               end
               else if SaveFlag = 'D' then
               begin
                    gen_del_GEUSDLDT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD);
                    geu_del_GEUSDSTT (USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD);
               end;
          end; // ADOQUERY9
     except
          on E: Exception do
          begin
               llRc := rollback_work (ADOQuery9);
               llRc := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     llRc := commit_work (ADOQuery9);
     llRc := 1;
     Result := llRc;
end;

function ge2_t_02_021 (DEPT_CD: string;
     DMD_SET_CD: string): LongInt;
var
     ADOQuery9: TADOQuery;
     i: Integer;
     rv: LongInt;
begin
     Result := 0;
     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;

          with ADOQuery9 do
          begin
               with SQL do
               begin
                    Clear;
                    Add ('         delete  GEREQSTT		 ');
                    Add ('where                         ');
                    Add ('	DEPT_CD    = ''' + DEPT_CD + '''        ');
                    Add ('    and	DMD_SET_CD = ''' + DMD_SET_CD + '''  ');
               end;
               rv := EXECSQL;
          end; // ADOQUERY9
     except
          on E: Exception do
          begin
               ShowMessage (E.Message);
               Result := -1;
               Exit;
          end;
     end;
     Result := rv;
end;

end.
