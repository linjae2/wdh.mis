unit ge1_t_05_c;

interface

uses SysUtils,
     Windows,
     Messages,
     Classes,
     Controls,
     Forms,
     ADODB,
     Dialogs;

function ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY,
     TOUT_CLS_CD, EQUIP_MGTNO, IP_SEQ, ID, USER_DATE: string): Integer; // " " SUB_DOC_NO
function ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO, ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY: string): Integer;
procedure upd_GEMDPOCT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
     ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //   SUB_DOC_NO
procedure upd_GEMDPODT (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string);

procedure upd_GEMDPOCT02 (MTR_CNT, TOT_MONY, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //37에서 삭제시 업데이트
function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
function del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
function ge1_t_05_035 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO_noseq: string;
     FIS_DTE: string;
     YR_MON: string;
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

function ge1_t_05_036 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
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

function ge1_t_05_038 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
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

function ge1_t_05_037 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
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

implementation

uses DBT0,
     GECommon,
     GeFunc;

procedure upd_GEMDPOCT02 (MTR_CNT, TOT_MONY, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //37에서 삭제시 업데이트
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          Close;
          if MTR_CNT = '' then
               MTR_CNT := '0';
          if TOT_MONY = '' then
               TOT_MONY := '0.0';

          SQL.Clear;
          with SQL do
          begin
               ADD (' update GEMDPOCT set                                 ');
               ADD ('   MTR_CNT = isnull(convert(integer, ''' + MTR_CNT + '''), 0),    ');
               ADD ('		TOT_MONY = isnull(convert(float, ''' + TOT_MONY + '''), 0.0),  ');
               ADD ('		ID       = ''' + ID + ''',                            ');
               ADD ('		USER_DATE  = ''' + USER_DATE + '''                   ');
               ADD ('		where                           				    		  ');
               ADD ('					(  TOUT_CLS = ''' + TOUT_CLS + '''  )           ');
               ADD ('			and (  DEPT_CD  = ''' + DEPT_CD + '''   )           ');
               ADD ('     and (  YR       = ''' + YR + ''' 				)           ');
               ADD ('     and (  SEQ      = convert(float, ''' + SEQ + ''') )  ');
          end;
          ExecSQL;
     end;
end;

function ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO, ASSET_CLS, MTR_CD,
     MTR_SUBCD, QTY, DMD_QTY: string): Integer;
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          Close;
          if QTY = '' then
               QTY := '0';
          if DMD_QTY = '' then
               DMD_QTY := '0';
          SQL.Clear;
          SQL.Text := ' insert into GEMDPODT(TOUT_CLS,   ' +
               '			DEPT_CD,                     ' +
               '			YR,                          ' +
               '			SEQ,                         ' +
               '			LINE_NO,                     ' +
               '			ASSET_CLS,                   ' +
               '			MTR_CD,                      ' +
               '			MTR_SUBCD,                   ' +
               '			QTY,                         ' +
               '			DMD_QTY )                    ' +
               '   values (                       ' +
               '   	rtrim(''' + TOUT_CLS + '''),     ' +
               '			rtrim(''' + DEPT_CD + '''),      ' +
               '		  rtrim(''' + YR + '''),           ' +
               '	   	convert(integer, ''' + NextSeq + '''),' +
               '	   	convert(integer, ''' + LINE_NO + '''),' +
               '		rtrim(''' + ASSET_CLS + '''), 	      ' +
               '		rtrim(''' + MTR_CD + '''), 	        ' +
               '		rtrim(''' + MTR_SUBCD + '''), 	      ' +
               '		convert(float, isnull(''' + QTY + ''',''0'')),' +
               '		convert(float, isnull(''' + DMD_QTY + ''',''0'')))';
          ExecSQL;
     end;
end;

function del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ: string): Integer;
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
               ADD ('delete  GEMDPOCT                        		');
               ADD (' where                                 	  ');
               ADD ('	(  TOUT_CLS   = ''' + TOUT_CLS + ''' 		 )		');
               ADD ('   and	(  DEPT_CD    =''' + DEPT_CD + ''' ) 		');
               ADD ('   and	(  YR         =''' + YR + ''' 		 ) 		');
               ADD ('   and	(  SEQ        =convert(integer, ''' + SEQ + '''))');
          end;
          ExecSQL;
     end;
     Result := 1;
end;

function del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string): Integer;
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
               ADD ('delete  GEMDPODT                        		');
               ADD (' where                                 	  ');
               ADD ('	(  TOUT_CLS   = ''' + TOUT_CLS + ''' 		 )		');
               ADD ('   and	(  DEPT_CD    =''' + DEPT_CD + ''' ) 		');
               ADD ('   and	(  YR         =''' + YR + ''' 		 ) 		');
               ADD ('   and	(  SEQ        =convert(integer, ''' + SEQ + ''')  )    		 ');
               ADD ('   and	(  LINE_NO    =convert(integer, ''' + LINE_NO + ''')  )  ');
          end;
          ExecSQL;
     end;
     Result := 1;
end;

procedure upd_GEMDPODT (ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS,
     DEPT_CD, YR, SEQ, LINE_NO: string);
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
               ADD (' update GEMDPODT                           ');
               ADD ('  set                                      ');
               ADD ('	ASSET_CLS      =''' + ASSET_CLS + ''',	      ');
               ADD ('	MTR_CD         =''' + MTR_CD + ''',	          ');
               ADD ('	MTR_SUBCD      =''' + MTR_SUBCD + ''',	     ');
               ADD ('	QTY            = isnull(convert(integer, ''' + QTY + '''),0),	');
               ADD ('	DMD_QTY        = isnull(convert(integer, ''' + DMD_QTY + '''),0)	');
               ADD ('  where TOUT_CLS=''' + TOUT_CLS + ''' ');
               ADD ('   and  DEPT_CD =''' + DEPT_CD + '''  ');
               ADD ('   and  YR      =''' + YR + '''       ');
               ADD ('   and  SEQ     =convert(integer, ''' + SEQ + ''')     ');
               ADD ('   and  LINE_NO =convert(integer, ''' + LINE_NO + ''') ');
          end;
          ExecSQL;
     end;
end;

procedure upd_GEMDPOCT (RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
     EQUIP_MGTNO, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //SUB_DOC_NO
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          if MTR_CNT = '' then
               MTR_CNT := '0';
          if TOT_MONY = '' then
               TOT_MONY := '0000.0';
          SQL.Clear;
          with SQL do
          begin
               ADD (' update GEMDPOCT  Set                             ');
               ADD ('	RECE_DEPT_CD       =''' + RECE_DEPT_CD + ''',	       ');
               ADD ('	SUB_DOC_NO         =''' + SUB_DOC_NO + ''',	         ');
               ADD ('	TOUT_DTE           =''' + TOUT_DTE + ''',	           ');
               ADD ('	MTR_CNT            =isnull(convert(integer, ''' + MTR_CNT + '''),0),	');
               ADD ('	TOT_MONY           =isnull(convert(float, ''' + TOT_MONY + '''),0),	');
               ADD ('	TOUT_CLS_CD        =''' + TOUT_CLS_CD + ''',	       ');
               ADD ('	EQUIP_MGTNO        =''' + EQUIP_MGTNO + ''',	       ');
               ADD ('	ID                 =''' + ID + ''',	                 ');
               ADD ('	USER_DATE          =''' + USER_DATE + '''            ');
               ADD (' where TOUT_CLS    =''' + TOUT_CLS + '''             ');
               ADD ('   and DEPT_CD     =''' + DEPT_CD + '''              ');
               ADD ('   and YR          =''' + YR + '''                   ');
               ADD ('   and SEQ         =convert(integer, ''' + SEQ + ''')');
          end;
          ExecSQL;
     end;
end;

function ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT,
     TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, IP_SEQ, ID, USER_DATE: string): Integer;
var
     ADOQuery9: TADOQuery;
begin
     ADOQuery9 := TADOQuery.Create (Application);
     ADOQuery9.Connection := DM0.ADOConnection1;
     with ADOQuery9 do
     begin
          Close;
          if TOT_MONY = '' then
               TOT_MONY := '0';
          if MTR_CNT = '' then
               MTR_CNT := '0';
          SQL.Clear;
          with SQL do
          begin
               ADD ('   insert into GEMDPOCT(       ');
               ADD ('		TOUT_CLS,   					 ');
               ADD ('		DEPT_CD,    		 ');
               ADD ('		YR,          		');
               ADD ('		SEQ,         		');
               ADD ('		RECE_DEPT_CD,		');
               ADD ('		SUB_DOC_NO,  		');
               ADD ('		TOUT_DTE,  		  ');
               ADD ('		MTR_CNT,    		');
               ADD ('		TOT_MONY,    		');
               ADD ('		TOUT_CLS_CD, 		');
               ADD ('		EQUIP_MGTNO, 		');
               ADD ('		IP_SEQ,  		    ');
               ADD ('		ID,          		');
               ADD ('		USER_DATE    		');
               ADD ('		)            		');
               ADD ('  values (         ');
               ADD ('  	rtrim(''' + TOUT_CLS + '''),        ');
               ADD ('	  rtrim(''' + DEPT_CD + '''),         ');
               ADD ('	  rtrim(''' + YR + '''),              ');
               ADD ('	  convert(integer, ''' + SEQ + '''),        	 	 ');
               ADD ('	  rtrim(''' + RECE_DEPT_CD + '''),     ');
               ADD ('	  rtrim(''' + SUB_DOC_NO + '''), 	    ');
               ADD ('	  rtrim(''' + TOUT_DTE + '''),	     		');
               ADD ('	  convert(integer, ''' + MTR_CNT + '''), 					');
               ADD ('	  convert(float, ''' + TOT_MONY + '''), 				');
               ADD ('	  rtrim(''' + TOUT_CLS_CD + '''),      ');
               ADD ('	  rtrim(''' + EQUIP_MGTNO + '''),      ');
               ADD ('	  convert(integer, ''' + IP_SEQ + '''),        	 	 ');
               ADD ('	  ''' + ID + ''', 	            ');
               ADD ('	  ''' + USER_DATE + ''')        ');
          end;
          ExecSQL;
     end;
end;



function ge1_t_05_035 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     I_SLP_CLS: string;
     I_DEPT_CD: string;
     I_YR: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO_noseq: string;
     FIS_DTE: string;
     YR_MON: string;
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
     ADOQuery9: TADOQuery;
     liInx: Integer;
     NextSeq: string; //불출부서
     NextSeq1: string; //사용부서
begin
     Result := 0;

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          NextSeq1 := get_nextSEQ ('A', RECE_DEPT_CD, YR); //사용부서입고번호
          NextSeq := get_nextSEQ (I_SLP_CLS, I_DEPT_CD, I_YR); //전표번호

          with ADOQuery9 do //불출공통
          begin
               Result := Ins_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, NextSeq, RECE_DEPT_CD, '', TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                    EQUIP_MGTNO, NextSeq1, ID, USER_DATE); // " " SUB_DOC_NO
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;

               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do //불출명세
               begin
                    Result := Ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx],
                         MTR_SUBCD[liInx], QTY[liInx], '0'); //atof(DMD_QTY[i])
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;
     Result := StrToInt (NextSeq);
end;

function ge1_t_05_036 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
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
     ADOQuery9: TADOQuery;
     NextSeq1: string;
     mtrcnt: Integer;
     count: Integer;
     liInx: Integer;
begin
     Result := 0;

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    if StateFlag[liInx] = 'I' then
                    begin
                         Result := Ins_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx],
                              MTR_SUBCD[liInx], QTY[liInx], '0'); //atof(DMD_QTY[i])
                         if Result < 1 then
                         begin
                              Result := rollback_work (ADOQuery9);
                              Result := 0;
                              Exit;
                         end;
                    end
                    else
                    begin
                         upd_GEMDPODT (ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx], QTY[liInx], '0', TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]); //atof(DMD_QTY[i]),
                         upd_GEMDPOCT (RECE_DEPT_CD, '', TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ); //SUB_DOC_NO
                    end;
               end; // for end
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_05_038 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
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
     ADOQuery9: TADOQuery;
     count: Integer;
     liInx: Integer;
begin
     Result := 0;

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);
          with ADOQuery9 do
          begin
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
               end;
               Result := del_GEMDPOCT (TOUT_CLS, DEPT_CD, YR, SEQ);
               if Result < 1 then
               begin
                    Result := rollback_work (ADOQuery9);
                    Result := 0;
                    Exit;
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

function ge1_t_05_037 (ROW_CNT: string;
     TOUT_CLS: string;
     DEPT_CD: string;
     YR: string;
     SEQ: string;
     RECE_DEPT_CD: string;
     TOUT_DTE: string;
     EQUIP_MGTNO: string;
     MTR_CNT: string;
     TOT_MONY: string;
     TOUT_CLS_CD: string;
     ID: string;
     USER_DATE: string;
     TOUT_NO: string;
     FIS_DTE: string;
     YR_MON: string;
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
     ADOQuery9: TADOQuery;
     liInx: Integer;
begin
     Result := 0;

     try
          ADOQuery9 := TADOQuery.Create (Application);
          ADOQuery9.Connection := DM0.ADOConnection1;
          Result := begin_work (ADOQuery9);

          with ADOQuery9 do
          begin
               for liInx := 0 to StrToIntDef (ROW_CNT, 0) - 1 do
               begin
                    Result := del_GEMDPODT (TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[liInx]);
                    if Result < 1 then
                    begin
                         Result := rollback_work (ADOQuery9);
                         Result := 0;
                         Exit;
                    end;
                    upd_GEMDPOCT02 (inttostr (strtoint (MTR_CNT) - 1), floattostr (strtofloat (TOT_MONY) - strtofloat (TOUT_MONY[liInx])),
                         ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ);
               end;
          end;
     except
          on E: Exception do
          begin
               Result := rollback_work (ADOQuery9);
               Result := 0;
               ShowMessage (E.Message);
               Exit;
          end;
     end;
     Result := commit_work (ADOQuery9);
     Result := 1;

end;

end.
