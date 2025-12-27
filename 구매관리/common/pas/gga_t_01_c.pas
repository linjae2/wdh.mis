unit gga_t_01_c;

interface 

uses SysUtils,Windows,Messages,Classes,Controls,Forms, ADODB, Dialogs;

function gga_t_01_002(dEQUIP_MGTNO: String;
	dMANL_CLS: String;
	dSEQ: String;
	dROW_CNT: String): LongInt;
function gga_t_01_004(EQUIP_MGTNO: String;
	REQ_NO: String;
	REP_STR_DTE: String;
	REP_END_DTE: String;
	REP_TIM: String;
	DOWN_DTNU: String;
	DSOR_TPCD: String;
	AFTER_RK: String;
	D_REASON: String;
	DETAIL: String;
	OUTREP_NUM: String;
	OUTREP_TIM: String;
	WRK_CTNT: String;
	REP_WKMA_1: String;
	REP_WKMA_2: String;
	REP_WKMA_3: String;
	REP_IN_MONY: String;
	OUT_CST: String;
	EDIT_ID: String;
	REP_FREQ: String;
	REP_TOT_MONY: String;
	StateFlag: String): LongInt;
function gga_t_01_006(ddEQUIP_MGTNO: String;
	ddREQ_NO: String;
	ddSEQ: String;
	ddREP_IN_MONY: String;
	ddREP_TOT_MONY: String): LongInt;
function gga_t_01_008(EQUIP_MGTNO: String;
	REQ_DTE: String;
	REQ_DEPT: String;
	LND_DTE: String;
	RECVID: String;
	LND_USR: String;
	CURR_EQUIP_LND: String): LongInt;
function gga_t_01_001(EQUIP_MGTNO: String;
	MANL_CLS: String;
	ROW_CNT: String;
	SEQ: Variant;
	SUBJECT: Variant;
	VOL: Variant;
	EDIT_ID: Variant;
	StateFlag: Variant): LongInt;
function gga_t_01_003(EQUIP_MGTNO: String;
	CHK_SCHDTE: String;
	CHK_DTE: String;
	REMK: String;
	EDIT_ID: String;
	WKMA_1: String;
	WKMA_2: String;
	WKMA_3: String;
	WKHR_1: String;
	WKHR_2: String;
	WKHR_3: String;
	ROW_CNT: String;
	StateFlag: String;
	PM_CD: Variant;
	CHK_RSLT: Variant): LongInt;
function gga_t_01_005(EQUIP_MGTNO: String;
	REQ_NO: String;
	ROW_CNT: String;
	REP_IN_MONY: String;
	SEQ: Variant;
	PARTS_NM: Variant;
	USE_QTY: Variant;
	UNT: Variant;
	PRC: Variant;
	EDIT_ID: Variant;
	REP_TOT_MONY: String;
	StateFlag: Variant): LongInt;
function gga_t_01_007(dEQUIP_MGTNO: String;
	dREQ_NO: String;
	dREP_FREQ: String;
	dREP_TOT_MONY: String): LongInt;
function gga_t_01_009(EQUIP_MGTNO: String;
	REQ_DTE: String;
	REQ_DEPT: String;
	BACK_DTE: String;
	BACK_EQUIP_STS: String;
	REMK: String;
	BACK_REG_USR: String;
	CURR_EQUIP_LND: String): LongInt;


implementation

uses DBT0, GECommon;

function gga_t_01_001(EQUIP_MGTNO: String;
	MANL_CLS: String;
	ROW_CNT: String;
	SEQ: Variant;
	SUBJECT: Variant;
	VOL: Variant;
	EDIT_ID: Variant;
	StateFlag: Variant): LongInt;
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

function gga_t_01_002(dEQUIP_MGTNO: String;
	dMANL_CLS: String;
	dSEQ: String;
	dROW_CNT: String): LongInt;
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

function gga_t_01_003(EQUIP_MGTNO: String;
	CHK_SCHDTE: String;
	CHK_DTE: String;
	REMK: String;
	EDIT_ID: String;
	WKMA_1: String;
	WKMA_2: String;
	WKMA_3: String;
	WKHR_1: String;
	WKHR_2: String;
	WKHR_3: String;
	ROW_CNT: String;
	StateFlag: String;
	PM_CD: Variant;
	CHK_RSLT: Variant): LongInt;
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

function gga_t_01_004(EQUIP_MGTNO: String;
	REQ_NO: String;
	REP_STR_DTE: String;
	REP_END_DTE: String;
	REP_TIM: String;
	DOWN_DTNU: String;
	DSOR_TPCD: String;
	AFTER_RK: String;
	D_REASON: String;
	DETAIL: String;
	OUTREP_NUM: String;
	OUTREP_TIM: String;
	WRK_CTNT: String;
	REP_WKMA_1: String;
	REP_WKMA_2: String;
	REP_WKMA_3: String;
	REP_IN_MONY: String;
	OUT_CST: String;
	EDIT_ID: String;
	REP_FREQ: String;
	REP_TOT_MONY: String;
	StateFlag: String): LongInt;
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

function gga_t_01_005(EQUIP_MGTNO: String;
	REQ_NO: String;
	ROW_CNT: String;
	REP_IN_MONY: String;
	SEQ: Variant;
	PARTS_NM: Variant;
	USE_QTY: Variant;
	UNT: Variant;
	PRC: Variant;
	EDIT_ID: Variant;
	REP_TOT_MONY: String;
	StateFlag: Variant): LongInt;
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

function gga_t_01_006(ddEQUIP_MGTNO: String;
	ddREQ_NO: String;
	ddSEQ: String;
	ddREP_IN_MONY: String;
	ddREP_TOT_MONY: String): LongInt;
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

function gga_t_01_007(dEQUIP_MGTNO: String;
	dREQ_NO: String;
	dREP_FREQ: String;
	dREP_TOT_MONY: String): LongInt;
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

function gga_t_01_008(EQUIP_MGTNO: String;
	REQ_DTE: String;
	REQ_DEPT: String;
	LND_DTE: String;
	RECVID: String;
	LND_USR: String;
	CURR_EQUIP_LND: String): LongInt;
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

function gga_t_01_009(EQUIP_MGTNO: String;
	REQ_DTE: String;
	REQ_DEPT: String;
	BACK_DTE: String;
	BACK_EQUIP_STS: String;
	REMK: String;
	BACK_REG_USR: String;
	CURR_EQUIP_LND: String): LongInt;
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

end.

