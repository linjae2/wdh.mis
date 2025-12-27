unit ge2_t_02_c;

interface

uses SysUtils,
   Classes,
   ODET3020,
   Windows,
   Messages,
   Controls,
   Forms,
   ADODB,
   Dialogs,
   myDialogs;

procedure ger_del_GEREQCMT(DMD_CLS, DEPT_CD, YR, NextSeq: string);

procedure ger_del_GEREQDET_01(DMD_CLS, DEPT_CD, YR, NextSeq: string);

procedure ger_del_GEREQDET(DMD_CLS, DEPT_CD, YR, NextSeq, ASSET_CLS,
   MTR_CD, MTR_SUBCD: string);
procedure ger_upd_GEREQCMT_01(DMD_DTE, MTR_CNT, fTotQty, EMR_CLS,
   DMD_CLS, DEPT_CD, YR, NextSeq: string);
procedure ger_ins_GEREQSTT(DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, SET_NM: string);

procedure ger_upd_GEREQSTT(QTY, SET_NM, DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);

procedure ger_upd_GEREQSTT_02(SET_NM, DEPT_CD, DMD_SET_CD: string); // 기존 명을 지우고
procedure ger_upd_GEREQSTT_01(SET_NM, DEPT_CD, DMD_SET_CD: string); // 새로운 명을

procedure geu_upd_GEUSDSTT_05(SOME_STCK, DEPT_CD, MANA_DEPT_CD,
   ASSET_CLS, MTR_CD, MTR_SUBCD: string);
procedure ger_ins_GEREQCMT(DMD_CLS, DEPT_CD, YR, NextSeq,
   RECE_DEPT_CD, DMD_DTE, EM_CLS_CD,
   MTR_CNT, fTotQty, EMR_CLS, ID, USER_DATE: string);
procedure ger_upd_GEREQDET_01(DMD_QTY, DMD_CLS, DEPT_CD, YR, NextSeq,
   ASSET_CLS, MTR_CD, MTR_SUBCD: string);

procedure ger_ins_GEREQDET(DMD_CLS, DEPT_CD, YR, NextSeq, LINE_NO,
   ASSET_CLS, MTR_CD, MTR_SUBCD, DMD_QTY: string);
procedure gen_ins_GEUSDLDT(USE_DEPT_CD,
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
procedure geu_ins_GEUSDSTT_01(USE_DEPT_CD,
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

function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR: string): string;

function ger_sel_GEUSDSTT(DEPT_CD, MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;

function ge2_t_02_020(DMD_CLS: string;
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
//function ge2_t_02_021(DEPT_CD: String;
//	DMD_SET_CD: String): LongInt;
function ge2_t_02_022(DEPT_CD: string;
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
function ge2_t_02_023(USE_DEPT_CD: string;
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

uses DBT0,
   GeCommon;

procedure ger_del_GEREQCMT(DMD_CLS, DEPT_CD, YR, NextSeq: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('delete	GEREQCMT              ');
         ADD('where                         ');
         ADD('	DMD_CLS   = ''' + DMD_CLS + '''  ');
         ADD('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
         ADD('    and YR        = ''' + YR + '''       ');
         ADD('    and SEQ       = convert(integer, ''' + NextSeq + ''') ');
      end;
      ExecSQL;
   end;
end;

procedure ger_del_GEREQDET_01(DMD_CLS, DEPT_CD, YR, NextSeq: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('delete	GEREQDET              ');
         ADD('where                         ');
         ADD('	DMD_CLS   = ''' + DMD_CLS + '''  ');
         ADD('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
         ADD('    and YR        = ''' + YR + '''       ');
         ADD('    and SEQ       = convert(integer, ''' + NextSeq + ''') ');
      end;
      ExecSQL;
   end;
end;

procedure ger_del_GEREQDET(DMD_CLS, DEPT_CD, YR, NextSeq, ASSET_CLS,
   MTR_CD, MTR_SUBCD: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('delete	GEREQDET              ');
         ADD('where                         ');
         ADD('	DMD_CLS   = ''' + DMD_CLS + '''  ');
         ADD('    and DEPT_CD   = ''' + DEPT_CD + '''  ');
         ADD('    and YR        = ''' + YR + '''       ');
         ADD('    and SEQ       = convert(integer, ''' + NextSeq + ''') ');
         ADD('    and ASSET_CLS = ''' + ASSET_CLS + ''' ');
         ADD('    and MTR_CD    = ''' + MTR_CD + '''   ');
         ADD('    and MTR_SUBCD = ''' + MTR_SUBCD + '''  ');
      end;
      ExecSQL;
   end;
end;

procedure ger_upd_GEREQCMT_01(DMD_DTE, MTR_CNT, fTotQty, EMR_CLS,
   DMD_CLS, DEPT_CD, YR, NextSeq: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('update	GEREQCMT                                           ');
         ADD('set	DMD_DTE       = ''' + DMD_DTE + ''',                      ');
         ADD('	MTR_CNT       = convert(integer, ''' + MTR_CNT + '''),                      ');
         ADD('	TOT_DEMND_QTY = TOT_DEMND_QTY + convert(float, ''' + fTotQty + '''), ');
         ADD('	EMR_CLS       = ''' + EMR_CLS + '''                               ');
         ADD('where                                                          ');
         ADD('	DMD_CLS       = ''' + DMD_CLS + '''                               ');
         ADD('    and DEPT_CD       = ''' + DEPT_CD + '''                   ');
         ADD('    and YR            = ''' + YR + '''                          ');
         ADD('    and SEQ           = convert(integer, ''' + NextSeq + ''')         ');
         ADD('');
      end;
      ExecSQL;
   end;
end;

procedure ger_upd_GEREQDET_01(DMD_QTY, DMD_CLS, DEPT_CD, YR, NextSeq,
   ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('update	GEREQDET                         ');
         ADD('set	DMD_QTY       = convert(float, ''' + DMD_QTY + ''')  ');
         ADD('where                                    ');
         ADD('	DMD_CLS       = ''' + DMD_CLS + '''         ');
         ADD('    and DEPT_CD       = ''' + DEPT_CD + '''         ');
         ADD('    and YR            = ''' + YR + '''              ');
         ADD('    and SEQ           = convert(integer, ''' + NextSeq + ''')        ');
         ADD('    and ASSET_CLS     = ''' + ASSET_CLS + '''       ');
         ADD('    and MTR_CD        = ''' + MTR_CD + '''          ');
         ADD('    and MTR_SUBCD     = ''' + MTR_SUBCD + '''       ');
      end;
      ExecSQL;
   end;
end;

procedure ger_ins_GEREQCMT(DMD_CLS, DEPT_CD, YR, NextSeq,
   RECE_DEPT_CD, DMD_DTE, EM_CLS_CD,
   MTR_CNT, fTotQty, EMR_CLS, ID, USER_DATE: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('insert into GEREQCMT(DMD_CLS,                ');
         ADD('		     DEPT_CD,                ');
         ADD('		     YR,                     ');
         ADD('		     SEQ,                    ');
         ADD('		     RECE_DEPT_CD,           ');
         ADD('		     DMD_DTE,                ');
         ADD('		     EM_CLS_CD,              ');
         ADD('		     MTR_CNT,                ');
         ADD('		     TOT_DEMND_QTY,          ');
         ADD('		     EMR_CLS,                ');
         ADD('		     ID,                     ');
         ADD('		     USER_DATE)              ');
         ADD('	      values(''' + DMD_CLS + ''',               ');
         ADD('		     ''' + DEPT_CD + ''',               ');
         ADD('		     ''' + YR + ''',                    ');
         ADD('		     convert(integer, ''' + NextSeq + '''),              ');
         ADD('		     ''' + RECE_DEPT_CD + ''',          ');
         ADD('		     ''' + DMD_DTE + ''',               ');
         ADD('		     ''' + EM_CLS_CD + ''',             ');
         ADD('		     convert(float, ''' + MTR_CNT + '''),       ');
         ADD('		     convert(float, ''' + fTotQty + '''), ');
         ADD('		     ''' + EMR_CLS + ''',               ');
         ADD('		     ''' + ID + ''',                    ');
         ADD('		     ''' + USER_DATE + ''')             ');
      end;
      ExecSQL;
   end;
end;

procedure geu_ins_GEUSDSTT_01(USE_DEPT_CD,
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
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('insert into GEUSDSTT(USE_DEPT_CD,                            ');
         ADD('		     MANA_DEPT_CD,                           ');
         ADD('		     ASSET_CLS,                              ');
         ADD('		     MTR_CD,                                 ');
         ADD('		     MTR_SUBCD,                              ');
         ADD('		     UNT,                                    ');
         ADD('		     CONV_UNT,                               ');
         ADD('		     CONV_QTY,                               ');
         ADD('		     CURR_STCK_QTY,                          ');
         ADD('		     FST_PUTIN_DTE,                          ');
         ADD('		     FST_TOUT_DTE,                           ');
         ADD('		     MON_AVR_USE,                            ');
         ADD('		     PROT_STCK,                              ');
         ADD('		     SOME_STCK,                              ');
         ADD('		     DMD_1,                                  ');
         ADD('		     POSI_CD)                                ');
         ADD('	      values(''' + USE_DEPT_CD + ''',                    ');
         ADD('		     ''' + MANA_DEPT_CD + ''',                          ');
         ADD('		     ''' + ASSET_CLS + ''',                             ');
         ADD('		     ''' + MTR_CD + ''',                                ');
         ADD('		     ''' + MTR_SUBCD + ''',                             ');
         ADD('		     ''' + UNT + ''',                                   ');
         ADD('		     ''' + CONV_UNT + ''',                              ');
         ADD('		     convert(float, ''' + CONV_QTY + '''),                      ');
         ADD('		     convert(float, ''' + CURR_STCK_QTY + '''),                 ');
         ADD('		     ''' + FST_PUTIN_DTE + ''',                         ');
         ADD('		     ''' + FST_TOUT_DTE + ''',                          ');
         ADD('		     convert(float, ''' + MON_AVR_USE + '''),                   ');
         ADD('		     convert(float, ''' + PROT_STCK + '''),                     ');
         ADD('		     convert(float, ''' + SOME_STCK + '''),                     ');
         ADD('		     convert(float, ''' + DMD_1 + '''),                         ');
         if POSI_CD = '' then
            ADD('		     convert(char(8), getdate(), 112))                   ')
         else
            ADD('		     ''' + POSI_CD + ''')                         ');
      end;
      ExecSQL;
   end;
end;

procedure gen_ins_GEUSDLDT(USE_DEPT_CD,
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
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('insert into GEUSDLDT(USE_DEPT_CD,                ');
         ADD('                    MANA_DEPT_CD,                ');
         ADD('                    ASSET_CLS,                   ');
         ADD('                    MTR_CD,                      ');
         ADD('                    MTR_SUBCD,                   ');
         ADD('                    DTE,                         ');
         ADD('                    B_M_STCK_QTY,                ');
         ADD('                    PUTIN_SUM_QTY,               ');
         ADD('                    TOUT_SUM_QTY,                ');
         ADD('                    BACK_PUTIN_SUM_QTY,          ');
         ADD('                    BACK_POUT_SUM_QTY,           ');
         ADD('                    ADJ_SUM_QTY,                 ');
         ADD('                    BAD_SUM_QTY,                 ');
         ADD('                    OCS_SUM_QTY)                 ');
         ADD('             values(''' + USE_DEPT_CD + ''',                ');
         ADD('                    ''' + MANA_DEPT_CD + ''',               ');
         ADD('                    ''' + ASSET_CLS + ''',                  ');
         ADD('                    ''' + MTR_CD + ''',                     ');
         ADD('                    ''' + MTR_SUBCD + ''',                  ');
         ADD('                    ''' + DTE + ''',                        ');
         ADD('                    convert(float, ''' + B_M_STCK_QTY + '''),       ');
         ADD('                    convert(float, ''' + PUTIN_SUM_QTY + '''),      ');
         ADD('                    convert(float, ''' + TOUT_SUM_QTY + '''),       ');
         ADD('                    convert(float, ''' + BACK_PUTIN_SUM_QTY + '''), ');
         ADD('                    convert(float, ''' + BACK_POUT_SUM_QTY + '''),  ');
         ADD('                    convert(float, ''' + ADJ_SUM_QTY + '''),        ');
         ADD('                    convert(float, ''' + BAD_SUM_QTY + '''),        ');
         ADD('                    convert(float, ''' + OCS_SUM_QTY + '''))        ');
      end;
      ExecSQL;
   end;
end;

procedure ger_ins_GEREQDET(DMD_CLS, DEPT_CD, YR, NextSeq, LINE_NO,
   ASSET_CLS, MTR_CD, MTR_SUBCD, DMD_QTY: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   if DMD_QTY = '' then
      DMD_QTY := '0.0';
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('insert into GEREQDET(DMD_CLS,          ');
         ADD('		     DEPT_CD,     	     ');
         ADD('		     YR,         	   	   ');
         ADD('		     SEQ,              ');
         ADD('		     LINE_NO,          ');
         ADD('		     ASSET_CLS,        ');
         ADD('		     MTR_CD,           ');
         ADD('		     MTR_SUBCD,        ');
         ADD('		     DMD_QTY)          ');
         ADD('	    values(''' + DMD_CLS + ''',         ');
         ADD('		     ''' + DEPT_CD + ''',         ');
         ADD('		     ''' + YR + ''',              ');
         ADD('		     convert(integer, ''' + NextSeq + '''),        ');
         ADD('		     convert(integer, rtrim(''' + LINE_NO + ''')),    ');
         ADD('		     ''' + ASSET_CLS + ''',       ');
         ADD('		     ''' + MTR_CD + ''',          ');
         ADD('		     ''' + MTR_SUBCD + ''',       ');
         ADD('		     convert(float, ''' + DMD_QTY + '''))		 ');
      end;
      ExecSQL;
   end;
end;

procedure ger_ins_GEREQSTT(DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, SET_NM: string);
var
   ADOQuery9: TADOQuery;
   rv: Integer;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('insert into GEREQSTT(DEPT_CD,      ');
         ADD('												 DMD_SET_CD,');
         ADD('                     ASSET_CLS,    ');
         ADD('                     MTR_CD,       ');
         ADD('                     MTR_SUBCD,    ');
         ADD('                     QTY,          ');
         ADD('                     SET_NM)       ');
         ADD('              values(''' + DEPT_CD + ''',     ');
         ADD('                     ''' + DMD_SET_CD + ''',  ');
         ADD('                     ''' + ASSET_CLS + ''',   ');
         ADD('                     ''' + MTR_CD + ''',      ');
         ADD('                     ''' + MTR_SUBCD + ''',   ');
         ADD('                     convert(float, ''' + QTY + '''), ');
         ADD('                     rtrim(''' + SET_NM + '''))      ');
      end;
      rv := ExecSQL;
      //          MessageDlgTimer(inttostr(rv));
   end;
end;

procedure ger_upd_GEREQSTT(QTY, SET_NM, DEPT_CD, DMD_SET_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('update 	GEREQSTT      ');
         ADD('set	QTY        = convert(float, ''' + QTY + '''),       ');
         ADD('	SET_NM     = rtrim(''' + SET_NM + ''')     ');
         ADD('where                            ');
         ADD('	DEPT_CD    = ''' + DEPT_CD + '''    ');
         ADD('    and DMD_SET_CD = ''' + DMD_SET_CD + ''' ');
         ADD('    and ASSET_CLS  = ''' + ASSET_CLS + '''  ');
         ADD('    and MTR_CD     = ''' + MTR_CD + '''     ');
         ADD('    and MTR_SUBCD  = ''' + MTR_SUBCD + '''  ');
      end;
      ExecSQL;
   end;
end;

procedure ger_upd_GEREQSTT_02(SET_NM, DEPT_CD, DMD_SET_CD: string); // 기존 명을 지우고
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('update 	GEREQSTT      ');
         ADD('  set	SET_NM     = rtrim(''' + SET_NM + ''')       ');
         ADD('where                            ');
         ADD('	DEPT_CD    = ''' + DEPT_CD + '''    ');
         ADD('    and DMD_SET_CD = ''' + DMD_SET_CD + ''' ');
      end;
      ExecSQL;
   end;
end;

procedure ger_upd_GEREQSTT_01(SET_NM, DEPT_CD, DMD_SET_CD: string); // 새로운 명을
var
   ADOQuery9: TADOQuery;
   rv: Integer;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   ADOQuery9.Close;
   ADOQuery9.SQL.Clear;
   ADOQuery9.SQL.Add('set rowcount 1');
   ADOQuery9.ExecSQL;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('update 	GEREQSTT      ');
         ADD('	set 		SET_NM     = ''' + SET_NM + '''     ');
         ADD('where                            ');
         ADD('	DEPT_CD    = ''' + DEPT_CD + '''    ');
         ADD('    and DMD_SET_CD = ''' + DMD_SET_CD + ''' ');
      end;
      rv := ExecSQL;
      //          MessageDlgTimer(inttostr(rv));
   end;
   ADOQuery9.Close;
   ADOQuery9.SQL.Clear;
   ADOQuery9.SQL.Add('set rowcount 0');
   ADOQuery9.ExecSQL;
end;

procedure geu_upd_GEUSDSTT_05(SOME_STCK, DEPT_CD, MANA_DEPT_CD,
   ASSET_CLS, MTR_CD, MTR_SUBCD: string);
var
   ADOQuery9: TADOQuery;
   rv: Integer;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('update  GEUSDSTT    	                 ');
         ADD('   set  SOME_STCK     = convert(float, ''' + SOME_STCK + ''')   ');
         ADD('where                                ');
         ADD('        USE_DEPT_CD   = ''' + DEPT_CD + ''' ');
         ADD('    and MANA_DEPT_CD  = ''' + MANA_DEPT_CD + ''' ');
         ADD('    and ASSET_CLS     = ''' + ASSET_CLS + '''    ');
         ADD('    and MTR_CD        = ''' + MTR_CD + '''       ');
         ADD('    and MTR_SUBCD     = ''' + MTR_SUBCD + '''    ');
      end;
      rv := ExecSQL;
      //          MessageDlgTimer(inttostr(rv));
   end;
end;

function ger_sel_GEUSDSTT(DEPT_CD, MGT_DEPT, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
var
   ADOQuery9: TADOQuery;
   Count: Integer;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      SQL.Clear;
      with SQL do
      begin
         ADD('select                               ');
         ADD('       isnull(CONV_QTY, 0) Chk   ');
         ADD('from                                 ');
         ADD('       GEUSDSTT                      ');
         ADD('where                                ');
         ADD('	USE_DEPT_CD   = ''' + DEPT_CD + ''' 				');
         ADD('    and MANA_DEPT_CD  = ''' + MGT_DEPT + '''   ');
         ADD('    and ASSET_CLS     = ''' + ASSET_CLS + '''   ');
         ADD('    and MTR_CD        = ''' + MTR_CD + '''      ');
         ADD('    and MTR_SUBCD     = ''' + MTR_SUBCD + '''   ');
      end;
   end;
   ADOQuery9.Open;

   Count := AdoQuery9.RecordCount;
   Result := Count;
end;

function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR: string): string;
var
   ADOQuery9: TADOQuery;
   lsNextSeq: string;
begin

   lsNextSeq := '1';
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Close;
      SQL.Clear;
      SQL.Text := ' Select  isnull(Max(SEQ),0)+1   nextSEQ  '
         + '   from  GESSSNMT                        '
         + '  Where  SLP_CLS = ''' + I_SLP_CLS + ''''
         + '    And  DEPT_CD = ''' + I_DEPT_CD + ''''
         + '    And  YR      = ''' + I_YR + '''';
      Open;
      if FieldByName('nextSEQ').Value > 1 then
      begin
         lsNextSeq := FieldByName('nextSEQ').Value;
         Close;
         SQL.Clear;
         SQL.Text := ' update GESSSNMT                         '
            + '    set SEQ      = ' + lsNextSeq
            + '  where SLP_CLS  = ''' + I_SLP_CLS + ''''
            + '    and DEPT_CD  = ''' + I_DEPT_CD + ''''
            + '    and YR       = ''' + I_YR + '''';
      end
      else
         if FieldByName('nextSEQ').Value = 1 then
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

function ge2_t_02_020(DMD_CLS: string;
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
var
   ADOQuery9: TADOQuery;
   NextSeq: string;
   llRc: Integer;
   i: Integer;
   rv: LongInt;
   fTotQty: double;
   fCnt: double;
   Code_chk: Integer;
   YR_DTE: string;
   var_upd: Boolean;
   var_del: Boolean;
begin
   fTotQty := 0;
   fCnt := 0;
   llRc := 0;
   Result := llRc;
   var_upd := false;
   var_del := false;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      if strtoint(SEQ) > 0 then
         NextSeq := SEQ
      else
         NextSeq := get_nextSEQ(DMD_CLS, DEPT_CD, YR);
      with ADOQuery9 do
      begin
         for i := 0 to COUNT - 1 do
         begin
            if StateFlg[i] = 'I' then
            begin
               ger_ins_GEREQDET(DMD_CLS, DEPT_CD, YR, NextSeq, LINE_NO[i],
                  ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], DMD_QTY[i]);
               fTotQty := fTotQty + StrToFloat(DMD_QTY[i]);
               fCnt := fCnt + 1;
               Code_chk := ger_sel_GEUSDSTT(DEPT_CD, MGT_DEPT[i], ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
               if Code_chk > 0 then
               begin
                  YR_DTE := YR + '-01-00';
                  gen_ins_GEUSDLDT(DEPT_CD, MGT_DEPT[i], ASSET_CLS[i], MTR_CD[i],
                     MTR_SUBCD[i], YR_DTE, '0', '0', '0', '0', '0', '0', '0', '0');
                  geu_ins_GEUSDSTT_01(DEPT_CD, MGT_DEPT[i], ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                     UNT[i], CONV_UNT[i], CONV_QTY[i], '0', '9999-12-31', '9999-12-31', '0', '0', '0', '0', '');
               end;
            end
            else
               if StateFlg[i] = 'E' then
            begin                                 //수정일때
               var_upd := true;                   //장승률 수정표시
               ger_upd_GEREQDET_01(DMD_QTY[i], DMD_CLS, DEPT_CD, YR, NextSeq,
                  ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
               fTotQty := fTotQty + (StrToFloat(DMD_QTY[i]) - StrToFloat(OLD_QTY[i]));
               fCnt := fCnt + 1;
            end
            else
               if StateFlg[i] = 'D' then
            begin
               ;                                  //삭제일때
               var_del := true;
               ger_del_GEREQDET(DMD_CLS, DEPT_CD, YR, NextSeq, ASSET_CLS[i],
                  MTR_CD[i], MTR_SUBCD[i]);
               fTotQty := fTotQty + (strtofloat(OLD_QTY[i]) * -1);
            end
            else
               if StateFlg[i] = 'A' then
            begin
               ;                                  //전체 삭제일때
               ger_del_GEREQDET_01(DMD_CLS, DEPT_CD, YR, NextSeq); // 명세삭제
               ger_del_GEREQCMT(DMD_CLS, DEPT_CD, YR, NextSeq); // 공통삭
            end;                                  // else if end
         end;                                     //for end
         if (fCnt > 0) and (SEQ = '0') then       //인서트 한번이라도 했으면 공통인서트 실행
            ger_ins_GEREQCMT(DMD_CLS, DEPT_CD, YR, NextSeq,
               RECE_DEPT_CD, DMD_DTE, EM_CLS_CD,
               inttostr(MTR_CNT), floattostr(fTotQty), EMR_CLS, ID, USER_DATE);
         if var_upd = true then
            ger_upd_GEREQCMT_01(DMD_DTE, inttostr(MTR_CNT), floattostr(fTotQty), EMR_CLS,
               DMD_CLS, DEPT_CD, YR, NextSeq);
         //        if var_del = true then begin
         //          ger_del_GEREQDET_01(DMD_CLS, DEPT_CD, YR, NextSeq);     // 명세삭제
         //          ger_del_GEREQCMT(DMD_CLS, DEPT_CD, YR, NextSeq);         // 공통삭제
         //        end; // if end

      end;                                        // ADOQuety end
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := strtoint(NextSeq);
   Result := llRc;

end;

//function ge2_t_02_020_d(

// 저장

function ge2_t_02_022(DEPT_CD: string;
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
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         for i := 0 to ROW_CNT - 1 do
         begin
            if StateFlag[i] = 'I' then            //추가일때
               ger_ins_GEREQSTT(DEPT_CD, DMD_SET_CD,
                  ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i],
                  QTY[i], '')
            else
               if StateFlag[i] = 'E' then         //수정일때
               ger_upd_GEREQSTT(QTY[i], '', DEPT_CD, DMD_SET_CD,
                  ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
            ger_upd_GEREQSTT_02('', DEPT_CD, DMD_SET_CD); // 기존 명을 지우고
            ger_upd_GEREQSTT_01(SET_NM, DEPT_CD, DMD_SET_CD); // 새로운 명을 입력
            geu_upd_GEUSDSTT_05(SOME_STCK[i], DEPT_CD, MANA_DEPT_CD,
               ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i]);
            {
                     if (rv == NO_DATA_FOUND)
                        rv =  geu_ins_GEUSDSTT(DEPT_CD, MANA_DEPT_CD,
                                               *(ASSET_CLS + i), *(MTR_CD + i), *(MTR_SUBCD + i),
                                               0, USER_DATE, atof(*(SOME_STCK + i)));
                        }

         end;
      end;
   except
      on E: Exception do
      begin
         llRc := rollback_work(ADOQuery9);
         llRc := 0;
         MessageDlgTimer(E.Message);
         Exit;
      end;
   end;
   llRc := commit_work(ADOQuery9);
   llRc := 1;
   Result := llRc;
end;

function ge2_t_02_023(USE_DEPT_CD: string;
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
   dce_table: PTable;
   socket: Integer;
   rv: Integer;
begin
   dce_table := nil;
   dce_checkver(2, 0);
   socket := dce_findserver('ge2_t_02');
   if (socket > -1) then
   begin
      dce_push_char_NStr(socket, 'USE_DEPT_CD', USE_DEPT_CD);
      dce_push_char_NStr(socket, 'MANA_DEPT_CD', MANA_DEPT_CD);
      dce_push_char_NStr(socket, 'ASSET_CLS', ASSET_CLS);
      dce_push_char_NStr(socket, 'MTR_CD', MTR_CD);
      dce_push_char_NStr(socket, 'MTR_SUBCD', MTR_SUBCD);
      dce_push_char_NStr(socket, 'UNT', UNT);
      dce_push_char_NStr(socket, 'CONV_UNT', CONV_UNT);
      dce_push_double(socket, 'CONV_QTY', CONV_QTY);
      dce_push_double(socket, 'CURR_STCK_QTY', CURR_STCK_QTY);
      dce_push_double(socket, 'PROT_STCK', PROT_STCK);
      dce_push_double(socket, 'SOME_STCK', SOME_STCK);
      dce_push_double(socket, 'DMD_1', DMD_1);
      dce_push_char_NStr(socket, 'POSI_CD', POSI_CD);
      dce_push_char_NStr(socket, 'SaveFlag', SaveFlag);
      dce_push_char_NStr(socket, 'CreateDte', CreateDte);
      dce_table := dce_submit('ge2_t_02', 'ge2_t_02_023', socket);
   end;
   ge2_t_02_023 := dce_pop_long(dce_table, 'dce_result');
   dce_table_destroy(dce_table);
end;

end.

