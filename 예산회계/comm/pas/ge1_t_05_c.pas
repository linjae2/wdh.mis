unit ge1_t_05_c;
interface
uses SysUtils,
   Windows,
   Messages,
   Classes,
   Controls,
   Forms,
   ADODB,
   Dialogs,
   myDialogs;
procedure gem_ins_GEMDPOCT01(TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
   TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE: string); // " " SUB_DOC_NO
procedure gem_upd_GEMDPOCT01(RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
   EQUIP_MGTNO, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //SUB_DOC_NO
procedure gem_upd_GEMDPODT01(ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS,
   DEPT_CD, YR, SEQ, LINE_NO: string);
procedure gem_del_GEMDPODT01(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string);
procedure gem_del_GEMDPOCT01(TOUT_CLS, DEPT_CD, YR, SEQ: string);
procedure gem_upd_GEMDPOCT02(MTR_CNT, TOT_MONY, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //37에서 삭제시 업데이트
procedure gem_ins_GEMDPODT01(TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO, ASSET_CLS, MTR_CD,
   MTR_SUBCD, QTY, DMD_QTY: string);              //atof(DMD_QTY[i])
function geu_sel_GEUSDSTT03(RECE_DEPT_CD, DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
function get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR: string): string;
function ge1_t_05_035(ROW_CNT: string;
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
function ge1_t_05_036(ROW_CNT: string;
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
function ge1_t_05_038(ROW_CNT: string;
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
function ge1_t_05_037(ROW_CNT: string;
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
   GECommon;

procedure gem_upd_GEMDPOCT02(MTR_CNT, TOT_MONY, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //37에서 삭제시 업데이트
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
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
         ADD(' update GEMDPOCT set                                 ');
         ADD('   MTR_CNT = isnull(convert(integer, ''' + MTR_CNT + '''), 0),    ');
         ADD('		TOT_MONY = isnull(convert(float, ''' + TOT_MONY + '''), 0.0),  ');
         ADD('		ID       = ''' + ID + ''',                            ');
         ADD('		USER_DATE  = ''' + USER_DATE + '''                   ');
         ADD('		where                           				    		  ');
         ADD('					(  TOUT_CLS = ''' + TOUT_CLS + '''  )           ');
         ADD('			and (  DEPT_CD  = ''' + DEPT_CD + '''   )           ');
         ADD('     and (  YR       = ''' + YR + ''' 				)           ');
         ADD('     and (  SEQ      = convert(float, ''' + SEQ + ''') )  ');
      end;
      ExecSQL;
   end;
   { update GEMDPOCT
     set
    MTR_CNT            =nvl($MTR_CNT[int],0),
    TOT_MONY           =nvl($TOT_MONY[double],0),
    ID                 =$ID[char],
    USER_DATE          =$USER_DATE[char]
     where
          (  TOUT_CLS           =$TOUT_CLS[char]  )        /*Y*/
      and (  DEPT_CD            =$DEPT_CD[char]  )        /*Y*/
      and (  YR                 =$YR[char]  )        /*Y*/
      and (  SEQ                =$SEQ[float]  )        /*Y*/
      }
end;

procedure gem_ins_GEMDPODT01(TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO, ASSET_CLS, MTR_CD,
   MTR_SUBCD, QTY, DMD_QTY: string);              //atof(DMD_QTY[i])
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Close;
      if QTY = '' then
         QTY := '0';
      if DMD_QTY = '' then
         DMD_QTY := '0';
      SQL.Clear;
      with SQL do
      begin
         ADD('   insert into GEMDPODT(                                 ');
         ADD('        		TOUT_CLS,                        ');
         ADD('			DEPT_CD,                         ');
         ADD('			YR,                              ');
         ADD('			SEQ,                             ');
         ADD('			LINE_NO,                         ');
         ADD('			ASSET_CLS,                       ');
         ADD('			MTR_CD,                          ');
         ADD('			MTR_SUBCD,                       ');
         ADD('			QTY,                             ');
         ADD('			DMD_QTY                          ');
         ADD('			)                                ');
         ADD('        values (                                         ');
         ADD('       			 	''' + TOUT_CLS + ''',                        ');
         ADD('								''' + DEPT_CD + ''',                         ');
         ADD('		''' + YR + ''',                              ');
         ADD('		convert(integer, ''' + NextSeq + '''),             ');
         ADD('		convert(integer, ''' + LINE_NO + '''),       ');
         ADD('		''' + ASSET_CLS + ''', 	                 ');
         ADD('		''' + MTR_CD + ''', 	                 ');
         ADD('		''' + MTR_SUBCD + ''', 	                 ');
         ADD('		convert(float, isnull(''' + QTY + ''',''0'')),   ');
         ADD('		convert(float, isnull(''' + DMD_QTY + ''',''0''))');
         ADD('		)                                        ');
      end;
      ExecSQL;
   end;
end;

procedure gem_del_GEMDPOCT01(TOUT_CLS, DEPT_CD, YR, SEQ: string);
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
         ADD('delete  GEMDPOCT                        		');
         ADD(' where                                 	  ');
         ADD('	(  TOUT_CLS   = ''' + TOUT_CLS + ''' 		 )		');
         ADD('   and	(  DEPT_CD    =''' + DEPT_CD + ''' ) 		');
         ADD('   and	(  YR         =''' + YR + ''' 		 ) 		');
         ADD('   and	(  SEQ        =convert(float, ''' + SEQ + ''')  )    		 ');
      end;
      ExecSQL;
   end;
   {
    delete  GEMDPOCT
     where
    (  TOUT_CLS   =$TOUT_CLS[char]  )     /*Y*/
       and	(  DEPT_CD    =$DEPT_CD[char]  )      /*Y*/
       and	(  YR         =$YR[char]  )           /*Y*/
       and	(  SEQ        =$SEQ[float]  )           /*Y*/
    }
end;

procedure gem_del_GEMDPODT01(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO: string);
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
         ADD('delete  GEMDPODT                        		');
         ADD(' where                                 	  ');
         ADD('	(  TOUT_CLS   = ''' + TOUT_CLS + ''' 		 )		');
         ADD('   and	(  DEPT_CD    =''' + DEPT_CD + ''' ) 		');
         ADD('   and	(  YR         =''' + YR + ''' 		 ) 		');
         ADD('   and	(  SEQ        =convert(float, ''' + SEQ + ''')  )    		 ');
         ADD('   and	(  LINE_NO    =convert(integer, ''' + LINE_NO + ''')  )  ');
      end;
      ExecSQL;
   end;
end;

procedure gem_upd_GEMDPODT01(ASSET_CLS, MTR_CD, MTR_SUBCD, QTY, DMD_QTY, TOUT_CLS,
   DEPT_CD, YR, SEQ, LINE_NO: string);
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
         ADD(' update GEMDPODT                                       ');
         ADD('  set                                                  ');
         ADD('	ASSET_CLS       =''' + ASSET_CLS + ''',	       ');
         ADD('	MTR_CD         =''' + MTR_CD + ''',	       ');
         ADD('	MTR_SUBCD           =''' + MTR_SUBCD + ''',	               ');
         ADD('	QTY            =isnull(convert(integer, ''' + QTY + '''),0),	');
         ADD('	DMD_QTY           =isnull(convert(integer, ''' + DMD_QTY + '''),0)	');
         ADD('  where                                                ');
         ADD('       (  TOUT_CLS           =''' + TOUT_CLS + '''  )             ');
         ADD('   and (  DEPT_CD            =''' + DEPT_CD + '''  )              ');
         ADD('   and (  YR                 =''' + YR + '''  )                   ');
         ADD('   and (  SEQ                =convert(integer, ''' + SEQ + ''')  )           ');
         ADD('   and (  LINE_NO            =convert(integer, ''' + LINE_NO + ''')  )           ');
      end;
      ExecSQL;
   end;
   {
    update GEMDPODT
      set
    ASSET_CLS          =$ASSET_CLS[char],
    MTR_CD             =$MTR_CD[char],
    MTR_SUBCD          =$MTR_SUBCD[char],
    QTY                =nvl($QTY[double],0),
    DMD_QTY            =nvl($DMD_QTY[double],0)
     where
          (  TOUT_CLS           =$TOUT_CLS[char]  )        /*Y*/
      and (  DEPT_CD            =$DEPT_CD[char]  )        /*Y*/
      and (  YR                 =$YR[char]  )        /*Y*/
      and (  SEQ                =$SEQ[float]  )        /*Y*/
      and (  LINE_NO            =$LINE_NO[int]  )        /*Y*/
    }
end;

procedure gem_upd_GEMDPOCT01(RECE_DEPT_CD, SUB_DOC_NO, TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
   EQUIP_MGTNO, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ: string); //SUB_DOC_NO
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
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
         ADD(' update GEMDPOCT                                       ');
         ADD('  set                                                  ');
         ADD('	RECE_DEPT_CD       =''' + RECE_DEPT_CD + ''',	       ');
         ADD('	SUB_DOC_NO         =''' + SUB_DOC_NO + ''',	       ');
         ADD('	TOUT_DTE           =''' + TOUT_DTE + ''',	               ');
         ADD('	MTR_CNT            =isnull(convert(integer, ''' + MTR_CNT + '''),0),	');
         ADD('	TOT_MONY           =isnull(convert(float, ''' + TOT_MONY + '''),0),	');
         ADD('	TOUT_CLS_CD        =''' + TOUT_CLS_CD + ''',	       ');
         ADD('	EQUIP_MGTNO        =''' + EQUIP_MGTNO + ''',	       ');
         ADD('	ID                 =''' + ID + ''',	               ');
         ADD('	USER_DATE          =''' + USER_DATE + '''                 ');
         ADD('  where                                                ');
         ADD('       (  TOUT_CLS           =''' + TOUT_CLS + '''  )             ');
         ADD('   and (  DEPT_CD            =''' + DEPT_CD + '''  )              ');
         ADD('   and (  YR                 =''' + YR + '''  )                   ');
         ADD('   and (  SEQ                =convert(integer, ''' + SEQ + ''')  )           ');
      end;
      ExecSQL;
   end;
end;

procedure gem_ins_GEMDPOCT01(TOUT_CLS, DEPT_CD, YR, SEQ, RECE_DEPT_CD, SUB_DOC_NO,
   TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO, ID, USER_DATE: string); // " " SUB_DOC_NO
var
   ADOQuery9: TADOQuery;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      //        	MessageDlgTimer(TOUT_CLS + ',' + DEPT_CD + ',' + YR + ',' + SEQ);
      Close;
      if TOT_MONY = '' then
         TOT_MONY := '0';
      if MTR_CNT = '' then
         MTR_CNT := '0';
      SQL.Clear;
      with SQL do
      begin
         ADD('   insert into GEMDPOCT(       ');
         ADD('		TOUT_CLS,   					 ');
         ADD('		DEPT_CD,    		 ');
         ADD('		YR,          		');
         ADD('		SEQ,         		');
         ADD('		RECE_DEPT_CD,		');
         ADD('		SUB_DOC_NO,  		');
         ADD('		TOUT_DTE,  		  ');
         ADD('		MTR_CNT,    		');
         ADD('		TOT_MONY,    		');
         ADD('		TOUT_CLS_CD, 		');
         ADD('		EQUIP_MGTNO, 		');
         ADD('		ID,          		');
         ADD('		USER_DATE    		');
         ADD('		)            		');
         ADD('  values (         ');
         ADD('  	''' + TOUT_CLS + ''',        ');
         ADD('	  ''' + DEPT_CD + ''',         ');
         ADD('	  ''' + YR + ''',              ');
         ADD('	  convert(integer, ''' + SEQ + '''),        	 	 ');
         ADD('	  ''' + RECE_DEPT_CD + ''',     ');
         ADD('	  ''' + SUB_DOC_NO + ''', 	    ');
         ADD('	  ''' + TOUT_DTE + ''',	     		');
         ADD('	  convert(integer, ''' + MTR_CNT + '''), 					');
         ADD('	  convert(float, ''' + TOT_MONY + '''), 				');
         ADD('	  ''' + TOUT_CLS_CD + ''',      ');
         ADD('	  ''' + EQUIP_MGTNO + ''',      ');
         ADD('	  ''' + ID + ''', 	            ');
         ADD('	  ''' + USER_DATE + ''')        ');
      end;
      ExecSQL;
   end;
end;

function geu_sel_GEUSDSTT03(RECE_DEPT_CD, DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD: string): Integer;
var
   ADOQuery9: TADOQuery;
   CONT_QTY: Integer;
begin
   ADOQuery9 := TADOQuery.Create(Application);
   ADOQuery9.Connection := DM0.ADOConnection1;
   with ADOQuery9 do
   begin
      Close;
      SQL.Clear;
      with SQL do
      begin
         ADD('select CONV_QTY=(case when isnull(CONV_QTY,1)=0  then 1 else isnull(CONV_QTY,1) end),   ');
         ADD('       isnull(CURR_STCK_QTY,0) CURR_STCK_QTY                                            ');
         ADD('  from                                                                                  ');
         ADD('       GEUSDSTT                                                                         ');
         ADD(' Where USE_DEPT_CD  = ''' + RECE_DEPT_CD + '''                                              ');
         ADD('  And  MANA_DEPT_CD = ''' + DEPT_CD + '''                                                   ');
         ADD('  And  ASSET_CLS    = ''' + ASSET_CLS + '''                                                 ');
         ADD('  And  MTR_CD       = ''' + MTR_CD + '''                                                    ');
         ADD('  And  MTR_SUBCD    = ''' + MTR_SUBCD + '''                                                 ');
      end;
      Open;
      if RecordCount > 0 then
         CONT_QTY := FieldByName('CONV_QTY').AsInteger
      else
         CONT_QTY := -1;
   end;
   Result := CONT_QTY;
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

function ge1_t_05_035(ROW_CNT: string;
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
   llRc: Integer;
   liInx: Integer;
   NextSeq: string;                               //불출부서
   NextSeq1: string;                              //사용부서
   mtrcnt: Integer;
   count: Integer;
   newTOUT_NO: string;
   newrv: Integer;
   CONV_QTY: Integer;
   use_curr_stck_qty: Double;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      NextSeq1 := get_nextSEQ('A', RECE_DEPT_CD, YR);
      NextSeq := get_nextSEQ(I_SLP_CLS, I_DEPT_CD, I_YR);
      with ADOQuery9 do
      begin
         gem_ins_GEMDPOCT01(TOUT_CLS, DEPT_CD, YR, NextSeq, RECE_DEPT_CD,
            '', TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD, EQUIP_MGTNO,
            ID, USER_DATE);                       // " " SUB_DOC_NO
      end;
      mtrcnt := 0;
      count := StrToInt(ROW_CNT);
      newTOUT_NO := NextSeq;
      for liInx := 0 to count - 1 do
      begin
         CONV_QTY := geu_sel_GEUSDSTT03(RECE_DEPT_CD, DEPT_CD, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);
         //        MessageDlgTimer(inttostr(CONV_QTY) + ',' + QTY[liInx]);
         if CONV_QTY > 0 then
         begin
            use_curr_stck_qty := strToFloat(QTY[liInx] * CONV_QTY);
         end;
         gem_ins_GEMDPODT01(TOUT_CLS, DEPT_CD, YR, NextSeq, LINE_NO[liInx], ASSET_CLS[liInx], MTR_CD[liInx],
            MTR_SUBCD[liInx], QTY[liInx], '0');   //atof(DMD_QTY[i])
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

function ge1_t_05_036(ROW_CNT: string;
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
   llRc: Integer;
   useSEQ: string;
   mtrcnt: Integer;
   count: Integer;
   i: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      useSEQ := get_nextSEQ('A', RECE_DEPT_CD, YR);
      mtrcnt := 0;
      count := strToInt(ROW_CNT);
      with ADOQuery9 do
      begin
         for i := 0 to count - 1 do
         begin
            if StateFlag[i] <> 'I' then
            begin
               gem_upd_GEMDPOCT01(RECE_DEPT_CD, '', TOUT_DTE, MTR_CNT, TOT_MONY, TOUT_CLS_CD,
                  EQUIP_MGTNO, ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ); //SUB_DOC_NO
               gem_upd_GEMDPODT01(ASSET_CLS[i], MTR_CD[i], MTR_SUBCD[i], QTY[i], '0', TOUT_CLS,
                  DEPT_CD, YR, SEQ, LINE_NO[i]);  //atof(DMD_QTY[i]),
            end;                                  //if end
         end;                                     // for end
      end;

      {
            for liInx := 0 to count do begin
          CONV_QTY := geu_sel_GEUSDSTT03(RECE_DEPT_CD, DEPT_CD, ASSET_CLS[liInx], MTR_CD[liInx], MTR_SUBCD[liInx]);
              if CONV_QTY > 0 then begin
               use_curr_stck_qty := strToFloat(QTY[liInx])*IntToFloat(CONV_QTY[0]));
              end;
            end;
      }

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

function ge1_t_05_038(ROW_CNT: string;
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
   llRc: Integer;
   count: Integer;
   i: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      count := strToInt(ROW_CNT);
      with ADOQuery9 do
      begin
         for i := 0 to count - 1 do
         begin
            gem_del_GEMDPODT01(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[i]);
         end;
         gem_del_GEMDPOCT01(TOUT_CLS, DEPT_CD, YR, SEQ);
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

function ge1_t_05_037(ROW_CNT: string;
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
   llRc: Integer;
begin
   llRc := 0;
   Result := llRc;
   try
      ADOQuery9 := TADOQuery.Create(Application);
      ADOQuery9.Connection := DM0.ADOConnection1;
      llRc := begin_work(ADOQuery9);
      with ADOQuery9 do
      begin
         gem_del_GEMDPODT01(TOUT_CLS, DEPT_CD, YR, SEQ, LINE_NO[0]);
         gem_upd_GEMDPOCT02(inttostr(strtoint(MTR_CNT) - 1), floattostr(strtofloat(TOT_MONY) - strtofloat(TOUT_MONY[0])),
            ID, USER_DATE, TOUT_CLS, DEPT_CD, YR, SEQ);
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
end.


