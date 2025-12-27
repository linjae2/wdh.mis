If exists (select 1 from sysobjects where name = 'SETUSER_STOCK01')
   Drop procedure SETUSER_STOCK01
GO
--- Exec SETUSER_STOCK01 '14AA', '14AA', '2004-09-01', 'ABM1'
---------------------------------------------------------------------------------------------
CREATE PROCEDURE SETUSER_STOCK01	  @UDept_cd	VarChar(05)
									, @MDept_cd	VarChar(05)
									, @St_Date	VarChar(10) = '2004-09-01'
									, @Mtr_Cd	VarChar(07) = NULL
AS
---------------------------------------------------------------------------------------------
Declare		  @pUDept_cd	VarChar(5),		@pMDept_cd	VarChar(5)
			, @ASSET_CLS	varchar(1),		@pASSET_CLS	VarChar(1)
			, @MTR_CD		varchar(7), 	@pMTR_CD	VarChar(7)
			, @MTR_SUBCD	varchar(2),		@pMTR_SUBCD	VarChar(2)
			, @DTE			varchar(10)
			, @QTY			numeric(12,2)
			, @PUTIN_QTY	numeric(12,2)
			, @TOUT_QTY		numeric(12,2)
			, @BPUTIN_QTY	numeric(12,2)
			, @BPOUT_QTY	numeric(12,2)
			, @ADJ_QTY		numeric(12,2)
			, @BAD_QTY		numeric(12,2)
			, @OCS_QTY		numeric(12,2)

create table #tmpGEUSDLDT (
	  ASSET_CLS			varchar(1)		not null
	, MTR_CD			varchar(7)		not null
	, MTR_SUBCD			varchar(2)		not null
	, DTE				varchar(10)		not null
	, INOUT_CLS			Char(2)			not Null
	, UDEPT_CD		varchar(5)		not null
	, MDEPT_CD		varchar(5)		not null
	, QTY				numeric(12,2)	not null
	, constraint #tmpGEUSDLDT_PK primary key clustered (ASSET_CLS, MTR_CD, MTR_SUBCD, DTE, INOUT_CLS)
)
---------------------------------------------------------------------------------------------
Begin
	Set nocount on
	--SELECT getdate()

-- 입고이력 등록
	INSERT INTO #tmpGEUSDLDT(
					  INOUT_CLS, UDEPT_CD, MDEPT_CD
					, ASSET_CLS, MTR_CD, MTR_SUBCD
					, DTE, QTY								)
	SELECT	  '1' + a.PUTIN_CLS, a.DEPT_CD, c.MANA_DEPT_CD
			, b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD
			, PUTIN_DTE, SUM(IsNULL(QTY, 0))
		FROM	GEUSDICT a JOIN GEUSDIDT b
			ON	a.DEPT_CD = @UDept_cd
			AND	a.PUTIN_CLS = b.PUTIN_CLS
			AND	a.DEPT_CD = b.DEPT_CD
			AND	a.YR = b.YR
			AND	a.SEQ = b.SEQ JOIN GEUSDSTT c
			ON	a.DEPT_CD = USE_DEPT_CD
			AND	MANA_DEPT_CD = IsNull(RTRIM(@MDept_cd), MANA_DEPT_CD)
			AND	b.ASSET_CLS = c.ASSET_CLS
			AND	b.MTR_CD = c.MTR_CD
			AND	b.MTR_SUBCD = c.MTR_SUBCD
		WHERE	b.MTR_CD    = IsNull(RTRIM(@Mtr_Cd), b.MTR_CD)
			AND	PUTIN_DTE >= @St_Date
			AND	b.QTY <> 0
	GROUP BY	a.PUTIN_CLS, a.DEPT_CD, PUTIN_DTE, b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD, c.MANA_DEPT_CD

	-- 불출이력 등록
	INSERT INTO #tmpGEUSDLDT(
					  INOUT_CLS, UDEPT_CD, MDEPT_CD
					, ASSET_CLS, MTR_CD, MTR_SUBCD
					, DTE, QTY								)
	SELECT	  '2' + a.TOUT_CLS, a.DEPT_CD, c.MANA_DEPT_CD
			, b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD
			, TOUT_DTE, SUM(IsNULL(QTY, 0))
		FROM	GEUSDOCT a JOIN GEUSDODT b
			ON	a.DEPT_CD = @UDept_cd
			AND	a.TOUT_CLS = b.TOUT_CLS
			AND	a.DEPT_CD = b.DEPT_CD
			AND	a.YR = b.YR
			AND	a.SEQ = b.SEQ JOIN GEUSDSTT c
			ON	a.DEPT_CD = USE_DEPT_CD
			AND	MANA_DEPT_CD = IsNull(RTRIM(@MDept_cd), MANA_DEPT_CD)
			AND	b.ASSET_CLS = c.ASSET_CLS
			AND	b.MTR_CD = c.MTR_CD
			AND	b.MTR_SUBCD = c.MTR_SUBCD
		WHERE	b.MTR_CD    = IsNull(RTRIM(@Mtr_Cd), b.MTR_CD)
			AND	a.TOUT_DTE >= @St_Date
			AND	b.QTY <> 0
	GROUP BY	a.TOUT_CLS, a.DEPT_CD, TOUT_DTE, b.ASSET_CLS, b.MTR_CD, b.MTR_SUBCD, c.MANA_DEPT_CD

	Declare cur_USER_STOCK cursor     -- cursor 선언
    For
		SELECT	  UDEPT_CD, MDEPT_CD, DTE
				, ASSET_CLS, MTR_CD, MTR_SUBCD
				, SUM(							-- 입고
					Case INOUT_CLS When '1A' Then QTY Else 0 End)
				, SUM(							-- 출고
					Case INOUT_CLS When '2B' Then QTY Else 0 End)
				, SUM(							-- 반입
					Case INOUT_CLS When '1C' Then QTY Else 0 End)
				, SUM(							-- 반출
					Case INOUT_CLS When '00' Then 0 Else 0 End)
				, SUM(							-- 조정
					Case INOUT_CLS When '2D' Then QTY Else 0 End)
				, SUM(							-- 불량
					Case INOUT_CLS When '00' Then 0 Else 0 End)
				, SUM(							-- 처방
					Case INOUT_CLS When '2S' Then QTY Else 0 End)
			FROM #tmpGEUSDLDT
			GROUP BY UDEPT_CD, MDEPT_CD, DTE, ASSET_CLS, MTR_CD, MTR_SUBCD
			ORDER BY UDEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE

	Open cur_USER_STOCK
	Fetch cur_USER_STOCK Into @UDept_cd, @MDept_cd, @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
							, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY

	While @@Sqlstatus != 2
	Begin
		If @@Sqlstatus = 1
		Begin
			Rollback transaction
			raiserror 99999 'SETUSER_STOCK프로시져) cursor GEUSDODT Error 발생.'
			Close cur_USER_STOCK
			deallocate cursor cur_USER_STOCK
			return -1
		End

		-- 사용부서, 관리부서가 변경되었을때...
		IF Not(@UDept_cd = @pUDept_cd AND @MDept_cd = @pMDept_cd)
		BEGIN
			PRINT 'DELETE'
			DELETE FROM GEUSDLDT
				WHERE	USE_DEPT_CD = @UDept_cd
					AND MANA_DEPT_CD = @MDept_cd
					AND	MTR_CD    = IsNull(RTRIM(@Mtr_Cd), MTR_CD)
					AND	DTE NOT like '%-01-00'
					AND	DTE >= @DTE
			PRINT	  'USE_DEPT_CD %1!, MANA_DEPT_CD %2!, MTR_CD %3!, DTE %4!'
					, @UDept_cd, @MDept_cd, @Mtr_cd, @DTE
		END

		IF Not(		@UDept_cd = @pUDept_cd
				AND	@MDept_cd = @pMDept_cd
				AND	@ASSET_CLS = @pASSET_CLS
				AND @MTR_CD = @pMTR_CD
				AND @MTR_SUBCD = @pMTR_SUBCD)
		BEGIN
			SELECT	  @pUDept_cd = @UDept_cd, @pMDept_cd = @MDept_cd, @QTY = 0
					, @pASSET_CLS = @ASSET_CLS, @pMTR_CD = @MTR_CD, @pMTR_SUBCD = @MTR_SUBCD

			SELECT @QTY = B_M_STCK_QTY FROM GEUSDLDT
				WHERE	USE_DEPT_CD = @UDept_cd
					AND	MANA_DEPT_CD = @MDept_cd
					AND	ASSET_CLS = @ASSET_CLS
					AND	MTR_CD = @MTR_CD
					AND	MTR_SUBCD = @MTR_SUBCD
					AND DTE = (
							SELECT MAX(DTE) FROM GEUSDLDT
								WHERE	USE_DEPT_CD = @UDept_cd
									AND	MANA_DEPT_CD = @MDept_cd
									AND	ASSET_CLS = @ASSET_CLS
									AND	MTR_CD = @MTR_CD
									AND	MTR_SUBCD = @MTR_SUBCD
									AND	DTE < @St_Date
							GROUP BY ASSET_CLS, MTR_CD, MTR_SUBCD)
		END

		SELECT @QTY = @QTY + @PUTIN_QTY - @TOUT_QTY + @BPUTIN_QTY - @BPOUT_QTY - @ADJ_QTY - @BAD_QTY - @OCS_QTY
		--SELECT @DTE, @QTY, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY
		INSERT INTO GEUSDLDT( USE_DEPT_CD, MANA_DEPT_CD, ASSET_CLS, MTR_CD, MTR_SUBCD, DTE
							, B_M_STCK_QTY, PUTIN_SUM_QTY, TOUT_SUM_QTY, BACK_PUTIN_SUM_QTY, BACK_POUT_SUM_QTY
							, ADJ_SUM_QTY, BAD_SUM_QTY, OCS_SUM_QTY)
				VALUES(   @UDept_cd, @MDept_cd, @ASSET_CLS, @MTR_CD, @MTR_SUBCD, @DTE
						, @QTY, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY)

		Fetch cur_USER_STOCK Into @UDept_cd, @MDept_cd, @DTE, @ASSET_CLS, @MTR_CD, @MTR_SUBCD
   								, @PUTIN_QTY, @TOUT_QTY, @BPUTIN_QTY, @BPOUT_QTY, @ADJ_QTY, @BAD_QTY, @OCS_QTY
	End  -- while
/*	SELECT * FROM GEUSDLDT
	WHERE	USE_DEPT_CD = @UDept_cd
		AND	MANA_DEPT_CD = @MDept_cd
		AND	MTR_CD    = IsNull(RTRIM(@Mtr_Cd), MTR_CD)*/
	--SELECT getdate()
End
Go