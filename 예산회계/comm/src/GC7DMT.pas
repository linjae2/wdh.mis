//==============================================================================
// 시스템  명 : 일반관리-예산관리 (예산관리/고정자산관리 공통모듈)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7DMT;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Variants,
   Db,
   DBClient,
   DBTables,
   ExtCtrls,
   ADODB;

type
   TGC7DMS = class(TDataModule)
      DS01 : TDataSource;
      DS02 : TDataSource;
      DS03 : TDataSource;
      DS04 : TDataSource;
      DS05 : TDataSource;
      DS06 : TDataSource;
      DS07 : TDataSource;
      DS08 : TDataSource;
      DS09 : TDataSource;
      DS10 : TDataSource;
      DS11 : TDataSource;
      DS12 : TDataSource;
      DS13 : TDataSource;
      DS14 : TDataSource;
      DS15 : TDataSource;
      DS16 : TDataSource;
      DS17 : TDataSource;
      DSAC : TDataSource;
      DSCU : TDataSource;
      DSCUFA : TDataSource;
      DSVC : TDataSource;
      DSACNF : TDataSource;
      DS19 : TDataSource;
      DSMK : TDataSource;
      DS18 : TDataSource;
      DS20 : TDataSource;
      DS21 : TDataSource;
      DSUser : TDataSource;
      DSFXAC : TDataSource;
      DS22 : TDataSource;
      DSRoom : TDataSource;
      DSID : TDataSource;
      DS23 : TDataSource;
      CDSetCDM : TADOQuery;
      ADOConnection1 : TADOConnection;
      CDSetCDD : TADOQuery;
      CDSet01 : TADOQuery;
      CDSet02 : TADOQuery;
      CDSet03 : TADOQuery;
      CDSet04 : TADOQuery;
      CDSet05 : TADOQuery;
      CDSet06 : TADOQuery;
      CDSet07 : TADOQuery;
      CDSet08 : TADOQuery;
      CDSet09 : TADOQuery;
      CDSet10 : TADOQuery;
      CDSet11 : TADOQuery;
      CDSet12 : TADOQuery;
      CDSet13 : TADOQuery;
      CDSet14 : TADOQuery;
      CDSet15 : TADOQuery;
      CDSet16 : TADOQuery;
      CDSet17 : TADOQuery;
      CDSet18 : TADOQuery;
      CDSet19 : TADOQuery;
      CDSet20 : TADOQuery;
      CDSet23 : TADOQuery;
      CDSet22 : TADOQuery;
      CDSet21 : TADOQuery;
      CDSetAC : TADOQuery;
      CDSetACNF : TADOQuery;
      CDSetRoom : TADOQuery;
      CDSetID : TADOQuery;
      CDSetVC : TADOQuery;
      CDSetMK : TADOQuery;
      CDSetCUFA : TADOQuery;
      CDSetCU : TADOQuery;
      CDSetUser : TADOQuery;
      CDSetFXAC : TADOQuery;
      CDSET_DEPT : TADOQuery;
      CDSET_DEPTCOST_UNT : TStringField;
      CDSET_DEPTDEPT_NM : TStringField;
      DS_DEPT : TDataSource;
      CDSET_ACCT : TADOQuery;
      StringField1 : TStringField;
      StringField2 : TStringField;
      DS_ACCT : TDataSource;
      CDSET_ACC : TADOQuery;
      CDSET_ACCACCT_CD : TStringField;
      DS_ACC : TDataSource;
      CDSet_Eqal : TADOQuery;
      DS_Eqal : TDataSource;
      CDSET_HSP : TADOQuery;
      CDSET_FIS : TADOQuery;
      DS_OD : TDataSource;
      CDS_OD : TADOQuery;
      CDS_ODASSET_OPER_DEPT : TStringField;
      CDSET_FISFIS_YR : TStringField;
      DS_FIS : TDataSource;
      DS_HSP : TDataSource;
      DsComm : TDataSource;
      CdComm : TADOQuery;
      CDSET_ACBUD : TADOQuery;
      DSACBUD : TDataSource;
      CDSET_GEdept : TADOQuery;
      DS_GEdept : TDataSource;
      CDSET_GEdeptMGT_DEPT_CD : TStringField;
      CDSET_GEdeptDEPT_NM : TStringField;
      CDSET_GEAcct : TADOQuery;
      DS_GEAcct : TDataSource;
      CDSET_GEAcctACCT_CD : TStringField;
      CDSET_GEAcctACCT_NM : TStringField;
      CDSetIDID : TStringField;
      CDSetIDNM : TStringField;
      CDSetIDDEPT_CD : TStringField;
      CDSetIDHSP_CLS : TStringField;
      CDSetJunkNo : TADOQuery;
      DSJunkNo : TDataSource;
      CDSetCU2 : TADOQuery;
      DSCU2 : TDataSource;
      procedure DataModuleDestroy(Sender : TObject);
      procedure GC7DMSCREATE(Sender : TObject);
   private
      { Private declarations }

   public
      { Public declarations }
      procedure pc_DbConnect_pro;
      procedure pc_DbLoad_Comm;                   // 공통로드(예산, 재무회계)
      procedure pc_DbLoad_Fix;                    // 고정자산 load

      procedure pc_CDSetAC_pro;                   // 계정코드 조회
      procedure pc_CDSetCU_pro(aUserDept : string = ''); // 부서코드 조회
      procedure pc_CDSetCU_pro2(aUserDept : string = '');
      procedure pc_CDSetCDM_pro;
      procedure pc_CDSetACNF_pro;
      procedure pc_CDSetRoom_pro;
      procedure pc_CDSetID_pro(st_wpers : string);
      procedure pc_CDSetVC_pro;
      procedure pc_CDSetMK_pro;
      procedure pc_CDSetFXAC_pro;
      procedure pc_CDSetUser_pro(st_wpers : string);
      procedure pc_CDSet_pro(st_wpers : string; CDset : TADOQuery; st_gb : Integer = 1; st_Cond : string = '');
      procedure pc_CDSet_comm(st_wpers : string; CDset : TADOQuery; DsSet : TDataSource; st_gb : Integer = 1);
      procedure pc_CDSetCUFA_pro;

      procedure pc_CDSET_DEPT_pro;
      procedure pc_CDSET_ACCT_pro(st_icost_unit, st_acct_cd : string);
      procedure pc_CDSET_ACC_pro(st_icost_unit : string);
      procedure pc_CDSet_Eqal_pro(st_deptcd : string);
      procedure pc_CDSET_HSP_pro(st_deptcd : string);
      procedure pc_CDSET_FIS_pro;
      procedure pc_CDS_OD_pro;
      procedure pc_CDSET_ACBUD_pro(aBud_cd : string = '');
      procedure pc_Cdset_GeDept_Pro;              // 자산관리부서     설정(구매)
      procedure pc_Cdset_GeAcct_Pro(st_Deptcd : string); // 자산관리계정코드 설정(구매)

   end;

var
   GC7DMS : TGC7DMS;
   sFIS_YR, syy, smm : string;

implementation

uses
   mUtils,
   GCCommon,
   GCCMNDMT;
{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSET_ACBUD_pro(aBud_cd : string = '');
begin
   with CDSET_ACBUD do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT A.ACCT_CD       BUD_ACCT_CD, ');
      Sql.Add('        A.ACCT_CD       ACCT_CD,   ');
      Sql.Add('        B.LEVL          LEVL,   ');
      Sql.Add('        B.BUD_CD        BUD_CD,   ');
      Sql.Add('        B.ACCT_NM       ACCT_NM   ');
      Sql.Add('   FROM GCBGACCT A, GCCACCTT B ');
      Sql.Add('  WHERE A.ACCT_CD = B.ACCT_CD ');
      Sql.Add(' AND B.BUD_YN = ''Y''    ');
      Sql.Add(' AND B.IN_ACCT_YN = ''Y''    ');
      Sql.Add(' AND B.BUD_CD LIKE ' + QuotedStr(aBud_cd + '%'));
      Sql.Add(' ORDER BY B.ACCT_BLN, B.ACCT_CD, LEVL, B.IN_ACCT_YN ');
      Open;
   end;
end;

//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSet_comm(st_wpers : string; CDset : TADOQuery;
   DsSet : TDataSource; st_gb : Integer = 1);
begin
   CDset.Active := False;
   with CDset do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT CODEGUBN, CCD	, CODNAME, ETC');
      Sql.Add('   FROM CCCODEST');
      Sql.Add(' WHERE CODEGUBN = :WKPERS');
      if st_gb <> 1 then
         Sql.Add(' AND (CCD in (''1'', ''2'', ''3'')) ');
      Sql.Add(' ORDER BY CCD');
      Parameters.ParamByName('WKPERS').Value := Trim(st_wpers);
      Close;
      Open;
   end;
   CDset.Active := True;
   DsSet.DataSet := CDset;
end;

//------------------------------------------------------------------------------

procedure TGC7DMS.pc_DbConnect_pro;
var
   wExeName : string;
begin
     // 2-Tier변경작업(04.3.30) JJY
     try
        with ADOConnection1 do begin
             Connected := False;
             ConnectionString := '';
             ConnectionString := OleProvider_Returnn_Value;
             DefaultDatabase  := 'jmis';//DataBaseString_Returnn_Value;
             LoginPrompt := False;
             Connected := True;
        end;

     except on E : exception do begin
               MessageDlgTimer('SYBASE Server에 접속할 수 없습니다. 관리자에게 문의 바랍니다.!!');
               Exit;
            end;
     end;


     wExeName := Copy(Application.ExeName, Length(Application.ExeName) - 6, 3);

     try
        if (wExeName = 'GC1') or (wExeName = 'GC2') or (wExeName = 'GC3') then
           ShowWait(999)
        else if wExeName = 'GC5' then
             ShowWait(998)
        else if (wExeName = 'GC7') or (wExeName = 'GC6') then
             ShowWait(997);

        Application.ProcessMessages;

        // 재무회계, 예산, 사용자
        if (wExeName = 'GC1') or (wExeName = 'GC2') or (wExeName = 'GC5') then
           pc_DbLoad_Comm                           // 공통로드(예산, 재무회계)
        else

        begin
             pc_DbLoad_Comm;                          // 공통로드(예산, 재무회계)
             pc_DbLoad_Fix;                           // 고정자산 load
        end;
     finally
            HideWait;
     end;
end;
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_DbLoad_Comm;                 // 공통로드(예산, 재무회계)
begin
     gUserId := s_UserId;
     gUserDept := s_DEPT_CD;
     pc_CDSetID_pro(s_UserID);                      //2004-08-12 사용자
     gUserHospi := CDSetID.FieldByName('HSP_CLS').AsString; //2004-08-12
     
     //gSysDate := Copy(GetSysDate, 1, 10);
     GetSysDateVar;
end;
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_DbLoad_Fix;                  // 고정자산 load
begin
     try
        pc_CDSET_FIS_pro;
     except
           MessageDlgTimer('고정자산 회계년도 조회중 오류 발생');
           Application.ProcessMessages;
           Application.Terminate;
     end;

     sFIS_YR := CDSET_FIS.FieldByName('FIS_YR').AsString;
     
     syy := copy(datetostr(date), 1, 4);
     smm := inttostr(strtoint(copy(datetostr(date), 6, 2)));
end;

//------------------------------------------------------------------------------
// 고정자산용
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSET_DEPT_pro;
begin
   CDSET_DEPT.Active := False;
   with CDSET_DEPT do
   begin
      Close;
      SQL.Clear;
      SQL.Add('  SELECT '' '' COST_UNT, '' '' DEPT_NM  ');
      SQL.Add('  UNION                                 ');
      SQL.Add('  SELECT DISTINCT A.COST_UNT COST_UNT,	 '); //* Y */
      SQL.Add('         B.DEPT_NM DEPT_NM              ');
      SQL.Add('    FROM GCFXMGDT A, CCDEPART B         ');                                     
      SQL.Add('   WHERE ( VALID IS NULL )              ');
      SQL.Add('     AND ( A.COST_UNT = B.DEPT_CD )     ');
      SQL.Add('ORDER BY COST_UNT                       ');
      Close;
      Open;
   end;
   CDSET_DEPT.Active := True;
end;
//------------------------------------------------------------------------------
// 고정자산용
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSET_ACCT_pro(st_icost_unit, st_acct_cd : string);
begin

   st_icost_unit := Trim(st_icost_unit + '%');
   st_acct_cd := Trim(st_acct_cd + '%');

   CDSET_ACCT.Active := False;
   with CDSET_ACCT do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' 	SELECT 	A.COST_UNT	     COST_UNT, ');
      Sql.Add(' 		A.ACCT_CD	     ACCT_CD, ');
      Sql.Add(' 		B.ACCT_NM	     ACCT_NM, ');
      Sql.Add(' 		A.REGDTE	     REGDTE,  ');
      Sql.Add(' 		A.VALID		     VALID, ');
      Sql.Add(' 		A.REG_USR	     REG_USR, ');
      Sql.Add(' 		ISNULL(A.ENDU_YR, 0) ENDU_YR ');
      Sql.Add(' 	   FROM GCFXMGDT A, GCCACCTT B ');
      Sql.Add(' 	  WHERE ( A.VALID IS NULL OR A.VALID = ''Y'') ');
      Sql.Add(' 	    AND	( A.COST_UNT LIKE :ICOST_UNT ) ');
      Sql.Add(' 	    AND	( A.ACCT_CD  LIKE :IACCT_CD ) ');
      Sql.Add(' 	    AND	( A.ACCT_CD = B.ACCT_CD )  ');
      Sql.Add(' 	  ORDER BY A.ACCT_CD ');
      Parameters.ParamByName('ICOST_UNT').Value := Trim(st_icost_unit);
      Parameters.ParamByName('IACCT_CD').Value := Trim(st_acct_cd);
      Close;
      Open;
   end;
   CDSET_ACCT.Active := True;
end;
//------------------------------------------------------------------------------
// 고정자산용
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSET_ACC_pro(st_icost_unit : string);
begin

   st_icost_unit := Trim(st_icost_unit + '%');
   CDSET_ACC.Active := False;
   with CDSET_ACC do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' 	SELECT 	A.ACCT_CD	ACCT_CD ');
      Sql.Add(' 	  FROM  GCFXMGDT A ');
      Sql.Add(' 	 WHERE ( A.VALID IS NULL OR A.VALID = ''Y'')');
      Sql.Add(' 	   AND	( A.COST_UNT LIKE :ICOST_UNT )');
      Sql.Add(' 	ORDER BY A.ACCT_CD');
      Parameters.ParamByName('ICOST_UNT').Value := Trim(st_icost_unit);
      Close;
      Open;
   end;
   CDSET_ACC.Active := True;
end;
//------------------------------------------------------------------------------
// 고정자산용
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSet_Eqal_pro(st_deptcd : string);
begin

   st_deptcd := Trim(st_deptcd + '%');

   CDSet_Eqal.Active := False;
   with CDSet_Eqal do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' 	SELECT 	DEPT_CD, ');
      Sql.Add(' 	    	DEPT_NM  ');
      Sql.Add(' 	  FROM  CCDEPART  ');
      Sql.Add(' 	 WHERE ( DEPT_CD LIKE :I_DEPTCD)');
      Sql.Add(' 	   AND GAR_DTE IS NULL ');
      Parameters.ParamByName('I_DEPTCD').Value := Trim(st_deptcd);
      Close;
      Open;
   end;
   CDSet_Eqal.Active := True;
end;
//------------------------------------------------------------------------------
// 고정자산용
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSET_HSP_pro(st_deptcd : string);
begin

   st_deptcd := Trim(st_deptcd + '%');

   CDSET_HSP.Active := False;
   with CDSET_HSP do
   begin
      Sql.Clear;
      Sql.Add(' 	SELECT HSP_CLS        ');
      Sql.Add(' 	  FROM CCDEPART       ');
      Sql.Add(' 	 WHERE DEPT_CD = ''' + Trim(st_deptcd) + '''  ');
      Open;
   end;
   CDSET_HSP.Active := True;
end;

//------------------------------------------------------------------------------
// 고정자산용
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSET_FIS_pro;
begin

   //  CDSET_FIS.Active := False;
   with CDSET_FIS do
   begin
      Sql.Clear;
      Sql.Add(' 	SELECT MAX(FIS_YR) FIS_YR        ');
      Sql.Add(' 	  FROM GCFADYDT     ');
      Open;
   end;
   //  CDSET_FIS.Active := True;
end;
//------------------------------------------------------------------------------
// 고정자산용
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDS_OD_pro;
begin

   CDS_OD.Active := False;
   with CDS_OD do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' 	SELECT MAX(FIS_YR) FIS_YR        ');
      Sql.Add(' 	  FROM GCFADYDT     ');
      Close;
      Open;
   end;
   CDS_OD.Active := True;
end;

//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetCUFA_pro;
begin
   CDSetCUFA.Active := False;
   with CDSetCUFA do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT DISTINCT a.COST_UNT, a.ACCT_CD, b.DEPT_NM  ');
      Sql.Add('	FROM GCFXMGDT a, CCDEPART b   ');
      Sql.Add('	WHERE  ( VALID is null ) ');
      Sql.Add('	AND  ( a.COST_UNT = b.DEPT_CD ) ');
      Close;
      Open;
   end;
   CDSetCUFA.Active := True;

end;
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetAC_pro;                 // 계정코드 조회
begin
   CDSetAC.Active := False;
   with CDSetAC do
   begin
      Sql.Clear;
      Sql.Add(' SELECT *                                     ');
      Sql.Add('	FROM GCCACCTT                                ');
      Sql.Add('	ORDER BY ACCT_BLN, ACCT_CD, LEVL, IN_ACCT_YN ');
      Open;
   end;
   CDSetAC.Active := True;

end;
//------------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetCU_pro(aUserDept : string = '');
begin
   CDSetCU.Active := False;
   with CDSetCU do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT DEPT_CD, 	DEPT_NM    ,	DEPT_ENGNM,	HSP_CLS    ,	DEPT_RNK, ');
      Sql.Add('	DEPT_PLACE ,	SUP_DEPT_CD,	DEPT_LEVEL ,	ACT_UNT_YN ,	DP_YN      ,');
      Sql.Add('	DPCD       ,	PRSGWCD    ,	TRND_YN    ,	AS_DPCD    ,	AS_DP_SEQ  , ');
      Sql.Add(' AS_FC_CL   ,	PRTH_SEQ   ,	PHONE      ,	CHA_DEPT_CD,	CHA_DTE    ,');
      Sql.Add('	FACOM_CD   ,	GA_YN      ,	GC_YN      ,	GE_YN      ,	REGDTE     ,');
      Sql.Add('	REG_USR    ,	EDIT_DT    ,	EDIT_ID    ,	ARTICLE_YN ,	GAR_DTE, BUD_DEPT_CD ');
      Sql.Add('	FROM CCDEPART                               ');
      Sql.Add('	WHERE DEPT_CD IN ( ');
      Sql.Add('	SELECT DEPT_CD ');
      Sql.Add('	  FROM CCDEPART_CON ');
      Sql.Add('	  where FUL_DEPT_CD LIKE ''%' + aUserDept + '%'') ');
      Sql.Add(' OR DEPT_CD LIKE ''' + aUserDept + '%'' ');
      Sql.Add(' ORDER BY  DEPT_NM ');
      Open;
   end;
   CDSetCU.Active := True;
end;

procedure TGC7DMS.pc_CDSetCU_pro2(aUserDept : string = '');
begin
   CDSetCU2.Active := False;
   with CDSetCU2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT DEPT_CD, 	DEPT_NM    ,	DEPT_ENGNM,	HSP_CLS    ,	DEPT_RNK, ');
      Sql.Add('	DEPT_PLACE ,	SUP_DEPT_CD,	DEPT_LEVEL ,	ACT_UNT_YN ,	DP_YN      ,');
      Sql.Add('	DPCD       ,	PRSGWCD    ,	TRND_YN    ,	AS_DPCD    ,	AS_DP_SEQ  , ');
      Sql.Add(' AS_FC_CL   ,	PRTH_SEQ   ,	PHONE      ,	CHA_DEPT_CD,	CHA_DTE    ,');
      Sql.Add('	FACOM_CD   ,	GA_YN      ,	GC_YN      ,	GE_YN      ,	REGDTE     ,');
      Sql.Add('	REG_USR    ,	EDIT_DT    ,	EDIT_ID    ,	ARTICLE_YN ,	GAR_DTE, BUD_DEPT_CD ');
      Sql.Add('	FROM CCDEPART                               ');
      Sql.Add('	WHERE DEPT_CD IN ( ');
      Sql.Add('	SELECT DEPT_CD ');
      Sql.Add('	  FROM CCDEPART_CON ');
      Sql.Add('	  where FUL_DEPT_CD LIKE ''%' + aUserDept + '%'') ');
      Sql.Add(' OR DEPT_CD LIKE ''' + aUserDept + '%'' ');
      Sql.Add(' ORDER BY  DEPT_NM ');
      Open;
   end;
   CDSetCU2.Active := True;
end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetCDM_pro;
begin
   CDSetCDM.Active := False;
   with CDSetCDM do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT 	CODEGUBN, CODNAME, CLASS  GUBUN, JOBID  ');
      Sql.Add('	   FROM CCCODELT                                ');
      Open;
   end;
   CDSetCDM.Active := True;
end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetACNF_pro;
begin
   CDSetACNF.Active := False;
   with CDSetACNF do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT CODEGUBN, CCD	, CODNAME, ETC');
      Sql.Add('   FROM CCCODEST');
      Sql.Add(' WHERE CODEGUBN = ''104'' ');
      Sql.Add(' ORDER BY CCD ');
      Open;
   end;
   CDSetACNF.Active := True;
end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetRoom_pro;
begin
   CDSetRoom.Active := False;
   with CDSetRoom do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT CODEGUBN, CCD MST_CD, CODNAME MST_NM ');
      Sql.Add('   FROM CCCODEST');
      Sql.Add(' WHERE CODEGUBN = ''140'' ');
      Sql.Add(' ORDER BY CCD ');
      (*
          Sql.Add(' SELECT MST_CD, MST_NM');
          Sql.Add('    FROM GDCLASST');
          Sql.Add(' WHERE MST_TYPE = ''BLD'' ');
          Sql.Add(' ORDER BY MST_NM');
          Close;
      *)
      Open;
   end;
   CDSetRoom.Active := True;
end;

//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetID_pro(st_wpers : string);
begin
   CDSetID.Active := False;
   with CDSetID do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT a.ID, a.NM, a.DEPT_CD, b.HSP_CLS');
      Sql.Add('   FROM GAINSAMV a, CCDEPART b');
      Sql.Add(' WHERE a.ID = :WKPERS');
      Sql.Add('      AND b.DEPT_CD = a.DEPT_CD');
      Sql.Add('      AND a.RET_DTE IS NULL');
      Sql.Add('      AND a.GUBUN = ''M'' ');
      Parameters.ParamByName('WKPERS').Value := Trim(st_wpers);
      Open;
   end;
   CDSetID.Active := True;
end;

//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetVC_pro;
begin
   CDSetVC.Active := False;
   with CDSetVC do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT VENDOR_CD, VENDOR_NM, BIZSNO,');
      Sql.Add('  	ACCNO, BNK_CD, PRESI');
      Sql.Add('    FROM GEVNDIFT');
      Sql.Add(' WHERE ISNULL(VALID, ''Y'') <> ''N'' ');
      Sql.Add(' ORDER BY VENDOR_NM ');
      Close;
      Open;
   end;
   CDSetVC.Active := True;
end;

//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetMK_pro;
begin
   CDSetMK.Active := False;
   with CDSetMK do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT MAKER_CD, MAKER_NM, NAT_YN, BIZNO, PHONE1, PHONE2');
      Sql.Add('  	FROM GEMANCOT ');
      Sql.Add(' ORDER BY MAKER_NM ');
      Open;
   end;
   CDSetMK.Active := True;
end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetFXAC_pro;
begin
   CDSetFXAC.Active := False;
   with CDSetFXAC do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT DISTINCT a.COST_UNT,');
      Sql.Add('  	a.ACCT_CD,');
      Sql.Add('  	c.ACCT_NM');
      Sql.Add('   FROM GCFXMGDT a, CCDEPART b, GCCACCTT c');
      Sql.Add(' WHERE a.ACCT_CD = c.ACCT_CD');
      Open;
   end;
   CDSetFXAC.Active := True;
end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSetUser_pro(st_wpers : string);
begin
   CDSetUser.Active := False;
   with CDSetUser do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT WKPERS, DEPT_CD, TRT_DEPT');
      Sql.Add('    FROM CCUSERMT');
      Sql.Add('  WHERE WKPERS = :WKPERS');
      Parameters.ParamByName('WKPERS').Value := Trim(st_wpers);
      Open;
   end;
   CDSetUser.Active := True;
   s_DEPT_CD := CDSetUser.FieldByName('DEPT_CD').AsString; //2004-08-12
end;

//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_CDSet_pro(st_wpers : string; CDset : TADOQuery; st_gb : Integer = 1; st_Cond : string = '');
begin
   CDset.Active := False;
   with CDset do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT CODEGUBN, CCD	, CODNAME, ETC');
      Sql.Add('   FROM CCCODEST');
      Sql.Add(' WHERE CODEGUBN = :WKPERS');

      if st_gb <> 1 then
         Sql.Add(' AND (CCD in (''1'', ''2'', ''3'')) ');

      if Length(Trim(st_Cond)) > 0 then
         Sql.Add('' + st_Cond + '');

      Sql.Add(' ORDER BY CCD');
      Parameters.ParamByName('WKPERS').Value := Trim(st_wpers);
      Open;
   end;
   CDset.Active := True;
end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_Cdset_GeDept_Pro;            // 자산관리부서     설정(구매)
begin
   with CDSET_GEdept do
   begin
      Sql.Clear;
      Sql.Add(' SELECT DISTINCT	A.MGT_DEPT_CD  MGT_DEPT_CD,  ');
      Sql.Add('                 B.DEPT_NM      DEPT_NM        ');
      Sql.Add('   FROM GEMGTACT A,CCDEPART B                  ');
      Sql.Add('  WHERE A.MGT_DEPT_CD = B.DEPT_CD              ');
      Sql.Add('  ORDER BY A.MGT_DEPT_CD                       ');
      Open;
   end;

end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.pc_Cdset_GeAcct_Pro(st_Deptcd : string); // 자산관리계정코드 설정(구매)
begin
   with CDSET_GEAcct do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.ACCT_CD ACCT_CD,  B.ACCT_NM ACCT_NM   ');
      Sql.Add('   FROM GEMGTACT A, GCCACCTT B     ');
      Sql.Add('  WHERE A.MGT_DEPT_CD = ''' + st_Deptcd + '''');
      Sql.Add('    AND A.ACCT_CD = B.ACCT_CD ');
      Sql.Add('  ORDER BY A.ACCT_CD ');
      Open;
   end;

end;
//-----------------------------------------------------------------------------

procedure TGC7DMS.DataModuleDestroy(Sender : TObject);
begin
   ADOConnection1.Connected := False;
end;

procedure TGC7DMS.GC7DMSCREATE(Sender : TObject);
begin
   pc_DbConnect_pro;
end;

end.

