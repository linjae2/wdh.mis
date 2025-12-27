-- drop Trigger GEUSDIDT_trg

Create Trigger GEUSDIDT_trg
    On GEUSDIDT
    For Insert, update, delete
As
-------------------------------------------------------------------------------------------------------------
Declare
	  @UDEPT_CD		VarChar(6)
	, @MDEPT_CD		VarChar(6)
	, @MIN_DT		VarChar(10)
	, @ASSET_CLS	varchar(1)
	, @MTR_CD		varchar(7)
	, @MTR_SUBCD	varchar(2)

declare curGEUSDIDT cursor for
	SELECT	  GEUSDICT.DEPT_CD, GEUSDSTT.MANA_DEPT_CD, MIN(PUTIN_DTE)
			, inserted.ASSET_CLS as ASSET_CLS
			, inserted.MTR_CD as MTR_CD
			, inserted.MTR_SUBCD as MTR_SUBCD
		FROM	inserted JOIN GEUSDICT
			ON	inserted.PUTIN_CLS = GEUSDICT.PUTIN_CLS
			AND	inserted.DEPT_CD = GEUSDICT.DEPT_CD
			AND	inserted.YR = GEUSDICT.YR
			AND	inserted.SEQ = GEUSDICT.SEQ JOIN GEUSDSTT
			ON	GEUSDICT.DEPT_CD = GEUSDSTT.USE_DEPT_CD
			AND	inserted.ASSET_CLS = GEUSDSTT.ASSET_CLS
			AND	inserted.MTR_CD = GEUSDSTT.MTR_CD
			AND	inserted.MTR_SUBCD = GEUSDSTT.MTR_SUBCD
	GROUP BY GEUSDICT.DEPT_CD, GEUSDSTT.MANA_DEPT_CD, inserted.ASSET_CLS, inserted.MTR_CD, inserted.MTR_SUBCD
	UNION
	SELECT	  GEUSDICT.DEPT_CD, GEUSDSTT.MANA_DEPT_CD, MIN(PUTIN_DTE)
			, deleted.ASSET_CLS as ASSET_CLS
			, deleted.MTR_CD as MTR_CD
			, deleted.MTR_SUBCD as MTR_SUBCD
		FROM deleted JOIN GEUSDICT
			ON	deleted.PUTIN_CLS = GEUSDICT.PUTIN_CLS
			AND	deleted.DEPT_CD = GEUSDICT.DEPT_CD
			AND	deleted.YR = GEUSDICT.YR
			AND	deleted.SEQ = GEUSDICT.SEQ	JOIN GEUSDSTT
			ON	GEUSDICT.DEPT_CD = GEUSDSTT.USE_DEPT_CD
			AND	deleted.ASSET_CLS = GEUSDSTT.ASSET_CLS
			AND	deleted.MTR_CD = GEUSDSTT.MTR_CD
			AND	deleted.MTR_SUBCD = GEUSDSTT.MTR_SUBCD
	GROUP BY GEUSDICT.DEPT_CD, GEUSDSTT.MANA_DEPT_CD, deleted.ASSET_CLS, deleted.MTR_CD, deleted.MTR_SUBCD

	Open curGEUSDIDT

	fetch curGEUSDIDT into @UDEPT_CD, @MDEPT_CD, @MIN_DT, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
	while @@sqlstatus = 0
	begin
		Print @MTR_CD
		Exec SETGEUSDLDT01
		fetch curGEUSDIDT into @UDEPT_CD, @MDEPT_CD, @MIN_DT, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
	end
	close curGEUSDIDT
	deallocate cursor curGEUSDIDT


