//#+----------------------------------------------------------------------------+
//#|      Class Name        : PCLASS1                            |
//#|      Description       : 각 테이블에 대한 UPDATE,DELETE 명령 수행   |
//#+----------------------------------------------------------------------------+
unit PCLASS1;

interface
uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     Buttons, Grids, ExtCtrls, StdCtrls, ComCtrls, DB, Variants, DBTables,
     SERPCOMM, ADODB;

function FGCCACCTT_S1(m_ACCTCODE: Variant): integer;
function FGCCACCTT_S2(m_ACCTCODE: Variant): string;
function FGBDNGRMT_D1(LPCode: Variant): integer;

//+----------------------------------------------------------------------------+
//|      RPC Name        : gba_del_GBJAEHYT
//|      Description     : 저축테이블을 삭제한다.
//|      Relational Table: GBJAEHYT
//+----------------------------------------------------------------------------+
function FGBJAEHYT_D1(m_SEQ,
     m_ID,
     m_SVG_CLS,
     m_BNK_CD: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBHSTRYT_D1
//#|      Description     : 급여HISTORY테이블을 삭제한다.
//#|      Relational Table: GBHSTRYT
//#+----------------------------------------------------------------------------+
function FGBHSTRYT_D1(m_pmak, m_pSeq: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBMAWULT_D1
//#|      Description     : 마을금고테이블을 삭제한다.
//#|      Relational Table: GBMAWULT
//#+----------------------------------------------------------------------------+
function FGBMAWULT_D1(m_pid, m_plnd: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBONWATT_D1
//#|      Description     : 당직비내역테이블을 삭제한다.(8030T에서 필요함)
//#|      Relational Table: GBONWATT
//#+----------------------------------------------------------------------------+
function FGBONWATT_D1(m_ID,
     m_YR_MON,
     m_INPUT_DEPT: Variant): integer;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBONWATT_U1                                |
//#|      Description     : 당직비내역테이블을 UPDATE한다.(8030T에서 필요함)      |
//#|      Relational Table: GBONWATT                                            |
//#+----------------------------------------------------------------------------+
function FGBONWATT_U1(m_ID,
     m_YR_MON,
     m_INPUT_DEPT,
     m_ONWATCH1,
     m_ONWATCH2,
     m_EDIT_DT,
     m_EDIT_ID: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGGBSALBCT_D1                                    |
//#|      Description     : 급여기본정보테이블을 삭제한다.                      |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
function FGGBSALBCT_D1(m_pid: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBSPACUT_D1
//#|      Description     : 지정진료누적사항테이블을 삭제한다.
//#|      Relational Table: GBSPACUT
//#+----------------------------------------------------------------------------+
function FGBSPACUT_D1(m_pid, m_pmon: Variant): integer;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_del_GBSPACUT                                    |
//#|      Description     : 지정진료누적사항테이블을 UPDATE한다.                  |
//#|      Relational Table: GBSPACUT                                            |
//#+----------------------------------------------------------------------------+
function FGBSPACUT_U1(m_ID,
     m_ACT_YR_MON,
     m_ADTRT_MN,
     m_OTRT_MN,
     m_ADTRT_TM,
     m_OTRT_TM,
     m_EDIT_DT,
     m_EDIT_ID: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBHSTRYT_U1
//#|      Description     : 급여HISTORY테이블을 수정한다.
//#|      Relational Table: GBHSTRYT
//#+----------------------------------------------------------------------------+
function FGBHSTRYT_U1(m_pMAK_DT,
     m_pSEQ,
     m_pMAK_CTNT,
     m_pEDIT_DT,
     m_pEDIT_ID,
     m_pMAK_DT_IPPUT,
     m_pSEQ_INPUT: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBJAEHYT
//#|      Description     : 재형저축테이블을 수정한다.
//#|      Relational Table: GBJAEHYT
//#+----------------------------------------------------------------------------+
function FGBJAEHYT_U1(m_pSEQ_NO,
     m_pSVG_CLS,
     m_pBNK_CD,
     m_pACCNO,
     m_pPY_YR,
     m_pPY_SDT,
     m_pEDT,
     m_pCANCEL_DT,
     m_pYR_PY_MONY,
     m_pMN_PY_MONY,
     m_pBOS_SUPP,
     m_pEND_CLS,
     m_pEDIT_DT,
     m_pEDIT_ID,
     m_pSEQ_NO_IN,
     m_pID_IN,
     m_pSVG_CLS_IN,
     m_pBNK_CD_IN: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBJAEHYT                                    |
//#|      Description     : 재형저축테이블을 수정한다.                          |
//#|      Relational Table: GBJAEHYT                                            |
//#+----------------------------------------------------------------------------+
function FGBJAEHYT_U2(m_pEDT: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBMAWULT_U1
//#|      Description     : 마을금고테이블을 수정한다.
//#|      Relational Table: GBMAWULT
//#+----------------------------------------------------------------------------+
function FGBMAWULT_U1(m_pID,
     m_pLND_DT,
     m_pJOBTYPE1_CD,
     m_pPROC_DT,
     m_pLND_EDT,
     m_pLND_TERM,
     m_pLND_MONY,
     m_pTMON_MONY,
     m_pTMON_IJA,
     m_pRMAINDR,
     m_pEDIT_DT,
     m_pEDIT_ID,
     m_pID_IN,
     m_pLND_DT_IN: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBEXCEPT_D1
//#|      Description     : 급여예외자 테이블을 삭제한다.
//#|      Relational Table: GBEXCEPT
//#+----------------------------------------------------------------------------+
function FGBEXCEPT_D1(m_YEAR, m_ID, m_CLS: Variant): integer;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBEXCEPT_U1
//#|      Description     : 마을금고테이블을 수정한다.
//#|      Relational Table: GBMAWULT
//#+----------------------------------------------------------------------------+
function FGBEXCEPT_U1(m_YEAR,
     m_ID,
     m_CLS,
     m_REMARK,
     m_EDIT_DT,
     m_EDIT_ID,
     m_YEAR_IN,
     m_ID_IN,
     m_CLS_IN: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachno                            |
//#|      Description     : 급여기본정보 테이블의 교원공제번호를 수정한다.      |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
function FGBSALBCT_U1(m_pID,
     m_TEACH_NO: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachmn                            |
//#|      Description     : 급여기본정보 테이블의 교원공제금 부분을 수정한다.   |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
function FGBSALBCT_U2(m_pID,
     m_TEACH_NUM,
     m_TEACH_MN: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachlnd                           |
//#|      Description     : 급여기본정보 테이블의 교원공제대출금 부분을 수정한다. |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
function FGBSALBCT_U3(m_pID,
     m_TEACH_LND: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                |
//#|      Description     : 급여기본정보 테이블의 단시간제 근무시간 수를 수정한다.|
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
function FGBSALBCT_U4(m_pID,
     m_OT_PTM_OTM,
     m_OT_PTM_WTM,
     m_OT_TM2: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_del_GBYSALTT                                    |
//#|      Description     : 년별급여집계테이블을 삭제한다.                      |
//#|      AUTHOR          : 김대현                                              |
//#|      Relational Table: GBYSALTT                                            |
//#+----------------------------------------------------------------------------+
function FGBYSALTT_D1(m_PY_YR,
     m_JOBTYPE1_CD: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBACCTNT_U1                                        |
//#|      Description     : GBD1370 계정과목별 지급항목 관리
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
function FGBACCTNT_U1(m_ACCOUNT,
     m_PARTN,
     m_JOBTYPE_CDS,
     m_COLUMN_NMS,
     m_GUBUN,
     m_EDIT_DT,
     m_EDIT_ID: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : GBD1370 계정과목별 지급항목 관리                      |
//#|      Relational Table: GBACCTNT                                            |
//#+----------------------------------------------------------------------------+
function FGBACCTNT_D1(m_ACCOUNT,
     m_PARTN,
     m_JOBTYPE_CDS: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 연월차 자료 삭제....                      |
//#|      Relational Table: GBNOREST                                            |
//#+----------------------------------------------------------------------------+
function FGBNOREST_D1(m_ID,
     m_YR: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBNOREST_U1                                        |
//#|      Description     : 연월차 데이타 UPDATE
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+
function FGBNOREST_U1(m_ID,
     m_YR,
     m_YMVAC_OCCR,
     m_YRVAC_OCCR,
     m_A_YRV_OCCR,
     m_PRVAC_OCCR,
     m_YMVAC_USE,
     m_YRVAC_USE,
     m_A_YRV_USE,
     m_YMVAC_PYDY,
     m_YMVAC_PYDY2,
     m_A_YRV_PYDY,
     m_TIME,
     m_EDIT_DT,
     m_EDIT_ID: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :  FGBDEBTMT_D1
//#|      Description     : 재무자관련 자료....
//#|      AUTHOR          :
//#|      Relational Table: GBDEBTMT
//#+----------------------------------------------------------------------------+
function FGBDEBTMT_D1(m_ID,
     m_DO_NO,
     m_ACPT_DT,
     m_DEBT_CLS: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBDEBTMT_U1
//#|      Description     : 채무자관련 데이타  UPDATE
//#|      Relational Table: GBDEBTMT
//#+----------------------------------------------------------------------------+
function FGBDEBTMT_U1(m_ID,
     m_DO_NO,
     m_ACPT_DT,
     m_DEBT_CLS,
     m_CREDIT_INST,
     m_DEBT_CTNT,
     m_DEBT_MONY,
     m_DCSN_SNTC,
     m_RET_CLS,
     m_GJ_CLS,
     m_EDIT_DT,
     m_EDIT_ID: Variant): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBTEADDT_U1
//#|      Description     : 교원공제관련 데이타  UPDATE
//#|      Relational Table: GBTEADDT
//#+----------------------------------------------------------------------------+
function FGBTEADDT_U1(m_PY_YM,
     m_SSN,
     m_BD_CLS,
     m_ID,
     m_MEMBER_NO,
     m_REQ_MONY,
     m_DED_MONY,
     m_DIF_MONY,
     m_MOD_CTNT,
     m_REM: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBTEADDT_D1
//#|      Description     : 교원공제 관련 자료....
//#|      AUTHOR          :
//#|      Relational Table: GBTEADDT
//#+----------------------------------------------------------------------------+
function FGBTEADDT_D1(m_PY_YM,
     m_SSN,
     m_BD_CLS: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 퇴직내역테이블을 삭제한다.
//#|      Relational Table: GBRETIRT
//#+----------------------------------------------------------------------------+
function FGBRETIRT_D1(m_ID,
     m_ADJMT_DT: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 퇴직금세부내역테이블을 삭제한다.
//#|      Relational Table: GBRETDTT
//#+----------------------------------------------------------------------------+
function FGBRETDTT_D1(m_ID,
     m_ADJMT_DT: Variant): integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 중간퇴직내역테이블을 삭제한다.                      |
//#|      Relational Table: GBRETMIT                                            |
//#+----------------------------------------------------------------------------+
function FGBRETMIT_D1(m_ID,
     m_ADJMT_DT: Variant): integer;


function FGBCAREFT_MAXSEQ_S1(ID: string): integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBCAREFT_D1                                    |
//#|      Description     : 의료보험내역테이블을 삭제한다.                      |
//#|      Relational Table: GBCAREFT                                            |
//#+----------------------------------------------------------------------------+
function FGBCAREFT_D1(m_ID,
     m_SSN,
     m_SEQ: Variant): integer;


function FGASPWRKT_I01(ID,
     DTE,
     OT,
     HOLI,
     NGT,
     NNGT,
     TVAC,
     OT_NM,
     OT_WORKAT,
     OT_AMT,
     OT_STM,
     OT_ETM,
     REM,
     N_BB,
     N_CC,
     N_CARRYOVER,
     JOBTYPE_CD,
     POSRK_CD,
     DEPT_CD,
     COST_UNT_CD: string): Integer;


function FGASPWRKT_U01(ID,
     DTE,
     OT,
     HOLI,
     NGT,
     NNGT,
     TVAC,
     OT_NM,
     OT_WORKAT,
     OT_AMT,
     OT_STM,
     OT_ETM,
     REM,
     N_BB,
     N_CC,
     N_CARRYOVER,
     JOBTYPE_CD,
     POSRK_CD,
     DEPT_CD,
     COST_UNT_CD: string): Integer;

function FGASPWRKT_D1(ID, DTE: string): integer;

implementation

uses GADMCOT;

function FGCCACCTT_S1(m_ACCTCODE: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          Sql.Clear;
          Sql.Add(' SELECT  /* 계정과목 코드 */  ACCT_CD , ');
          Sql.Add('         /* 계정과목 명칭 */  ACCT_NM ');
          Sql.Add(' FROM  GCCACCTT  ');
          Sql.Add(' WHERE  IN_ACCT_YN = ''Y'' ');
          Sql.Add(' AND  ACCT_CD ' + '''%' + m_ACCTCODE + '%'' ');
          Sql.Add(' ORDER BY ACCT_CD  ');
          open;
          if RecordCount > 0 then
               Result := 1;
          Close;
          Free;
     end;
end;


function FGCCACCTT_S2(m_ACCTCODE: Variant): string;
begin
     Result := '';
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          Sql.Clear;
          Sql.Add(' SELECT  /* 계정과목 코드 */  ACCT_CD , ');
          Sql.Add('         /* 계정과목 명칭 */  ACCT_NM ');
          Sql.Add(' FROM  GCCACCTT  ');
          Sql.Add(' WHERE  IN_ACCT_YN = ''Y'' ');
          Sql.Add(' AND  ACCT_CD = ' + '''' + m_ACCTCODE + ''' ');
          Sql.Add(' ORDER BY ACCT_CD  ');
          open;
          if RecordCount > 0 then
               Result := FieldByName('ACCT_NM').AsString;
          Close;
          Free;
     end;
end;



function FGBDNGRMT_D1(LPCode: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBDNGRMT ');
               Sql.Add(' WHERE COST_UNT_CD  = :COST_UNT_CD ');
               Parameters.ParamByName('COST_UNT_CD').Value := LPCode;
               ExecSql;
          except
               on E: Exception do begin
                    //SERPDBMF.ADOConn.RollbackTrans;
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;





//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_del_GBHSTRYT                                    |
//#|      Description     : 급여HISTORY테이블을 삭제한다.                       |
//#|      Relational Table: GBHSTRYT                                            |
//#+----------------------------------------------------------------------------+

function FGBHSTRYT_D1(m_pmak, m_pSeq: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBHSTRYT ');
               Sql.Add(' WHERE MAK_DT  = :MAK_DT ');
               Sql.Add(' AND  SEQ  = :SEQ ');
               Parameters.ParamByName('MAK_DT').Value := m_pmak;
               Parameters.ParamByName('SEQ').Value := m_pSeq;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_del_GBMAWULT                                    |
//#|      Description     : 마을금고테이블을 삭제한다.                          |
//#|      Relational Table: GBMAWULT                                            |
//#+----------------------------------------------------------------------------+

function FGBMAWULT_D1(m_pid, m_plnd: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBMAWULT ');
               Sql.Add(' WHERE ID  = :ID ');
               Sql.Add(' AND  LND_DT  = :LND_DT ');
               Parameters.ParamByName('ID').Value := m_pid;
               Parameters.ParamByName('LND_DT').Value := m_plnd;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;




//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBONWATT_D1                                |
//#|      Description     : 당직비내역테이블을 삭제한다.(8030T에서 필요함)      |
//#|      Relational Table: GBONWATT                                            |
//#+----------------------------------------------------------------------------+

function FGBONWATT_D1(m_ID,
     m_YR_MON,
     m_INPUT_DEPT: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBONWATT ');
               Sql.Add(' WHERE ID  = :ID ');
               Sql.Add('   AND YR_MON  = :YR_MON ');
               Sql.Add('   AND INPUT_DEPT  = :INPUT_DEPT ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('YR_MON').Value := m_YR_MON;
               Parameters.ParamByName('INPUT_DEPT').Value := m_INPUT_DEPT;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBONWATT_U1                                |
//#|      Description     : 당직비내역테이블을 UPDATE한다.(8030T에서 필요함)      |
//#|      Relational Table: GBONWATT                                            |
//#+----------------------------------------------------------------------------+

function FGBONWATT_U1(m_ID,
     m_YR_MON,
     m_INPUT_DEPT,
     m_ONWATCH1,
     m_ONWATCH2,
     m_EDIT_DT,
     m_EDIT_ID: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBONWATT ');
               Sql.Add(' SET             ');
               Sql.Add('    ONWATCH1 = :ONWATCH1 ');
               Sql.Add('    ONWATCH2 = :ONWATCH2, ');
               Sql.Add('    EDIT_DT  = CONVERT(CHAR(8),GETDATE(),112) , ');
               Sql.Add('    EDIT_ID  = :EDIT_ID ');
               Sql.Add(' WHERE ID    = : ID ');
               Sql.Add('   AND YR_MON  = :YR_MON ');
               Sql.Add('   AND INPUT_DEPT  = :INPUT_DEPT ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('YR_MON').Value := m_YR_MON;
               Parameters.ParamByName('INPUT_DEPT').Value := m_INPUT_DEPT;
               Parameters.ParamByName('ONWATCH1').Value := m_ONWATCH1;
               Parameters.ParamByName('ONWATCH2').Value := m_ONWATCH2;
               Parameters.ParamByName('EDIT_DT').Value := m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_EDIT_ID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_del_GBSALBCT                                    |
//#|      Description     : 급여기본정보테이블을 삭제한다.                      |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+

function FGGBSALBCT_D1(m_pid: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBSALBCT ');
               Sql.Add(' WHERE ID  = :ID ');
               Parameters.ParamByName('ID').Value := m_pid;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_del_GBSPACUT                                    |
//#|      Description     : 지정진료누적사항테이블을 삭제한다.                  |
//#|      Relational Table: GBSPACUT                                            |
//#+----------------------------------------------------------------------------+

function FGBSPACUT_D1(m_pid, m_pmon: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBSPACUT ');
               Sql.Add('     WHERE ID  = :ID ');
               Sql.Add('       AND ACT_YR_MON  = :ACT_YR_MON ');
               Parameters.ParamByName('ID').Value := m_pid;
               Parameters.ParamByName('ACT_YR_MON').Value := m_pmon;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_del_GBSPACUT                                    |
//#|      Description     : 지정진료누적사항테이블을 UPDATE한다.                  |
//#|      Relational Table: GBSPACUT                                            |
//#+----------------------------------------------------------------------------+

function FGBSPACUT_U1(m_ID,
     m_ACT_YR_MON,
     m_ADTRT_MN,
     m_OTRT_MN,
     m_ADTRT_TM,
     m_OTRT_TM,
     m_EDIT_DT,
     m_EDIT_ID: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBSPACUT ');
               Sql.Add(' SET  ');
               Sql.Add('     ADTRT_MN       = :ADTRT_MN,  ');
               Sql.Add('     OTRT_MN        = :OTRT_MN,   ');
               Sql.Add('     ADTRT_TM       = :ADTRT_TM,  ');
               Sql.Add('     OTRT_TM        = :OTRT_TM,   ');
               Sql.Add('     EDIT_DT        = :EDIT_DT,   ');
               Sql.Add('     EDIT_ID        = :EDIT_ID    ');
               Sql.Add('     WHERE ID  = :ID ');
               Sql.Add('       AND ACT_YR_MON  = :ACT_YR_MON ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('ACT_YR_MON').Value := m_ACT_YR_MON;
               Parameters.ParamByName('ADTRT_MN').Value := m_ADTRT_MN;
               Parameters.ParamByName('OTRT_MN').Value := m_OTRT_MN;
               Parameters.ParamByName('ADTRT_TM').Value := m_ADTRT_TM;
               Parameters.ParamByName('OTRT_TM').Value := m_OTRT_TM;
               Parameters.ParamByName('EDIT_DT').Value := m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_EDIT_ID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBHSTRYT                                    |
//#|      Description     : 급여HISTORY테이블을 수정한다.                       |
//#|      Relational Table: GBHSTRYT                                            |
//#+----------------------------------------------------------------------------+

function FGBHSTRYT_U1(m_pMAK_DT,
     m_pSEQ,
     m_pMAK_CTNT,
     m_pEDIT_DT,
     m_pEDIT_ID,
     m_pMAK_DT_IPPUT,
     m_pSEQ_INPUT: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBHSTRYT ');
               Sql.Add(' SET  ');
               Sql.Add('     MAK_DT       = :MAK_DT,    ');
               Sql.Add('     SEQ          = :SEQ,       ');
               Sql.Add('     MAK_CTNT     = :MAK_CTNT,  ');
               Sql.Add('     EDIT_DT      = :EDIT_DT,   ');
               Sql.Add('     EDIT_ID      = :EDIT_ID    ');
               Sql.Add(' WHERE MAK_DT     = :MAK_DT_IPPUT ');
               Sql.Add('   AND SEQ        = :SEQ_INPUT    ');
               Parameters.ParamByName('MAK_DT').Value := m_pMAK_DT;
               Parameters.ParamByName('SEQ').Value := m_pSEQ;
               Parameters.ParamByName('MAK_CTNT').Value := m_pMAK_CTNT;
               Parameters.ParamByName('EDIT_DT').Value := m_pEDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_pEDIT_ID;
               Parameters.ParamByName('MAK_DT_IPPUT').Value := m_pMAK_DT_IPPUT;
               Parameters.ParamByName('SEQ_INPUT').Value := m_pSEQ_INPUT;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//+----------------------------------------------------------------------------+
//|      RPC Name        : gba_del_GBJAEHYT
//|      Description     : 저축테이블을 삭제한다.
//|      Relational Table: GBJAEHYT
//+----------------------------------------------------------------------------+

function FGBJAEHYT_D1(m_SEQ,
     m_ID,
     m_SVG_CLS,
     m_BNK_CD: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBJAEHYT ');
               Sql.Add(' WHERE SEQ_NO  = :SEQ_NO ');
               Sql.Add(' AND  ID  = :ID ');
               Sql.Add(' AND SVG_CLS  = :SVG_CLS ');
               Sql.Add(' AND BNK_CD  = :BNK_CD ');
               Parameters.ParamByName('SEQ_NO').Value := m_SEQ;
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('SVG_CLS').Value := m_SVG_CLS;
               Parameters.ParamByName('BNK_CD').Value := m_BNK_CD;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBJAEHYT                                    |
//#|      Description     : 재형저축테이블을 수정한다.                          |
//#|      Relational Table: GBJAEHYT                                            |
//#+----------------------------------------------------------------------------+

function FGBJAEHYT_U1(m_pSEQ_NO,
     m_pSVG_CLS,
     m_pBNK_CD,
     m_pACCNO,
     m_pPY_YR,
     m_pPY_SDT,
     m_pEDT,
     m_pCANCEL_DT,
     m_pYR_PY_MONY,
     m_pMN_PY_MONY,
     m_pBOS_SUPP,
     m_pEND_CLS,
     m_pEDIT_DT,
     m_pEDIT_ID,
     m_pSEQ_NO_IN,
     m_pID_IN,
     m_pSVG_CLS_IN,
     m_pBNK_CD_IN: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBJAEHYT ');
               Sql.Add(' SET  ');
               Sql.Add('     SEQ_NO          = :SEQ_NO,    ');
               Sql.Add('     SVG_CLS         = :SVG_CLS,   ');
               Sql.Add('     BNK_CD          = :BNK_CD,    ');
               Sql.Add('     ACCNO           = :ACCNO,     ');
               Sql.Add('     PY_YR           = :PY_YR      ');
               Sql.Add('     EDT             = :EDT,       '); //*만기일자*/
               Sql.Add('     CANCEL_DT       = :CANCEL_DT, '); //      /*해약일자*/
               Sql.Add('     YR_PY_MONY      = :YR_PY_MONY,'); //    /*년간불입액*/
               Sql.Add('     MN_PY_MONY      = :MN_PY_MONY,'); //    /*월불입액*/
               Sql.Add('     BOS_SUPP        = :BOS_SUPP,  '); //     /*장려금지급액*/
               Sql.Add('     END_CLS         = :END_CLS,   '); //*종료구분*/
               Sql.Add('     EDIT_DT         = :EDIT_DT,   ');
               Sql.Add('     EDIT_ID         = :EDIT_ID    ');
               Sql.Add(' WHERE SEQ_NO        = :SEQ_NO_IN  ');
               Sql.Add('   AND ID            = :ID_IN      ');
               Sql.Add('   AND SVG_CLS       = :SVG_CLS_IN ');
               Sql.Add('   AND BNK_CD        = :BNK_CD_IN  ');
               Parameters.ParamByName('SEQ_NO').Value := m_pSEQ_NO;
               Parameters.ParamByName('SVG_CLS').Value := m_pSVG_CLS;
               Parameters.ParamByName('BNK_CD').Value := m_pBNK_CD;
               Parameters.ParamByName('ACCNO').Value := m_pACCNO;
               Parameters.ParamByName('PY_YR').Value := m_pPY_YR;
               Parameters.ParamByName('PY_SDT').Value := m_pPY_SDT;
               Parameters.ParamByName('EDT').Value := m_pEDT;
               Parameters.ParamByName('CANCEL_DT').Value := m_pCANCEL_DT;
               Parameters.ParamByName('YR_PY_MONY').Value := m_pYR_PY_MONY;
               Parameters.ParamByName('MN_PY_MONY').Value := m_pMN_PY_MONY;
               Parameters.ParamByName('BOS_SUPP').Value := m_pBOS_SUPP;
               Parameters.ParamByName('END_CLS').Value := m_pEND_CLS;
               Parameters.ParamByName('EDIT_DT').Value := m_pEDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_pEDIT_ID;
               Parameters.ParamByName('SEQ_NO_IN').Value := m_pSEQ_NO_IN;
               Parameters.ParamByName('ID_IN').Value := m_pID_IN;
               Parameters.ParamByName('SVG_CLS_IN').Value := m_pSVG_CLS_IN;
               Parameters.ParamByName('BNK_CD_IN').Value := m_pBNK_CD_IN;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBJAEHYT                                    |
//#|      Description     : 재형저축테이블을 수정한다.                          |
//#|      Relational Table: GBJAEHYT                                            |
//#+----------------------------------------------------------------------------+

function FGBJAEHYT_U2(m_pEDT: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBJAEHYT ');
               Sql.Add(' SET  ');
               Sql.Add('     END_CLS    = ''Y''   '); //*종료구분*/
               Sql.Add(' WHERE SUBSTRING(EDT,1,6)  = :EDT_IN  ');
               Sql.Add('   AND ISNULL(END_CLS,''N'') <> ''Y'' ');
               Parameters.ParamByName('EDT_IN').Value := m_pEDT;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;








//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBMAWULT                                    |
//#|      Description     : 마을금고테이블을 수정한다.                          |
//#|      Relational Table: GBMAWULT                                            |
//#+----------------------------------------------------------------------------+

function FGBMAWULT_U1(m_pID,
     m_pLND_DT,
     m_pJOBTYPE1_CD,
     m_pPROC_DT,
     m_pLND_EDT,
     m_pLND_TERM,
     m_pLND_MONY,
     m_pTMON_MONY,
     m_pTMON_IJA,
     m_pRMAINDR,
     m_pEDIT_DT,
     m_pEDIT_ID,
     m_pID_IN,
     m_pLND_DT_IN: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBMAWULT ');
               Sql.Add(' SET  ');
               Sql.Add('     ID              = :ID            ,');
               Sql.Add('     LND_DT          = :LND_DT        ,');
               Sql.Add('     JOBTYPE1_CD     = :JOBTYPE1_CD   ,');
               Sql.Add('     PROC_DT         = :PROC_DT       ,');
               Sql.Add('     LND_EDT         = :LND_EDT       ,');
               Sql.Add('     LND_TERM        = :LND_TERM      ,');
               Sql.Add('     LND_MONY        = :LND_MONY      ,');
               Sql.Add('     TMON_MONY       = :TMON_MONY     ,');
               Sql.Add('     TMON_IJA        = :TMON_IJA      ,');
               Sql.Add('     RMAINDR         = :RMAINDR       ,');
               Sql.Add('     EDIT_DT         = :EDIT_DT       ,');
               Sql.Add('     EDIT_ID         = :EDIT_ID        ');
               Sql.Add(' WHERE ID            = :ID_IN          ');
               Sql.Add('   AND LND_DT        = :LND_DT_IN      ');
               Parameters.ParamByName('ID').Value := m_pID;
               Parameters.ParamByName('LND_DT').Value := m_pLND_DT;
               Parameters.ParamByName('JOBTYPE1_CD').Value := m_pJOBTYPE1_CD;
               Parameters.ParamByName('PROC_DT').Value := m_pPROC_DT;
               Parameters.ParamByName('LND_EDT').Value := m_pLND_EDT;
               Parameters.ParamByName('LND_TERM').Value := m_pLND_TERM;
               Parameters.ParamByName('LND_MONY').Value := m_pLND_MONY;
               Parameters.ParamByName('TMON_MONY').Value := m_pTMON_MONY;
               Parameters.ParamByName('TMON_IJA').Value := m_pTMON_IJA;
               Parameters.ParamByName('RMAINDR').Value := m_pRMAINDR;
               Parameters.ParamByName('EDIT_DT').Value := m_pEDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_pEDIT_ID;
               Parameters.ParamByName('ID_IN').Value := m_pID_IN;
               Parameters.ParamByName('LND_DT_IN').Value := m_pLND_DT_IN;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;




(*
#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_del_GBEXCEPT                                    |
#|      Description     : 급여예외자 테이블을 삭제한다.                       |
#|      Relational Table: GBEXCEPT                                            |
#+----------------------------------------------------------------------------+
*)

function FGBEXCEPT_D1(m_YEAR, m_ID, m_CLS: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBEXCEPT ');
               Sql.Add(' WHERE YEAR  =: YEAR ');
               Sql.Add(' AND  ID  =: ID ');
               Sql.Add(' AND  CLS  =: CLS ');
               Parameters.ParamByName('YEAR').Value := m_YEAR;
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('CLS').Value := m_CLS;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



(*
#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_upd_GBMAWULT                                    |
#|      Description     : 마을금고테이블을 수정한다.                          |
#|      Relational Table: GBMAWULT                                            |
#+----------------------------------------------------------------------------+
*)

function FGBEXCEPT_U1(m_YEAR,
     m_ID,
     m_CLS,
     m_REMARK,
     m_EDIT_DT,
     m_EDIT_ID,
     m_YEAR_IN,
     m_ID_IN,
     m_CLS_IN: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBEXCEPT ');
               Sql.Add(' SET  ');
               Sql.Add('     YEAR        = :YEAR    ,');
               Sql.Add('     ID          = :ID      ,');
               Sql.Add('     CLS         = :CLS     ,');
               Sql.Add('     REMARK      = :REMARK  ,');
               Sql.Add('     EDIT_DT     = :EDIT_DT ,');
               Sql.Add('     EDIT_ID     = :EDIT_ID ');
               Sql.Add(' WHERE YEAR      = :YEAR_IN ');
               Sql.Add('   AND ID        = :ID_IN   ');
               Sql.Add('   AND CLS       = :CLS_IN  ');
               Parameters.ParamByName('YEAR').Value := m_YEAR;
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('CLS').Value := m_CLS;
               Parameters.ParamByName('REMARK').Value := m_REMARK;
               Parameters.ParamByName('EDIT_DT').Value := m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_EDIT_ID;
               Parameters.ParamByName('YEAR_IN').Value := m_YEAR_IN;
               Parameters.ParamByName('ID_IN').Value := m_ID_IN;
               Parameters.ParamByName('CLS_IN').Value := m_CLS_IN;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachno                            |
//#|      Description     : 급여기본정보 테이블의 교원공제번호를 수정한다.      |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+

function FGBSALBCT_U1(m_pID,
     m_TEACH_NO: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBSALBCT ');
               Sql.Add(' SET  ');
               Sql.Add('     TEACH_NO    = :TEACH_NO_IN ');
               Sql.Add(' WHERE ID    = :ID_IN ');
               Parameters.ParamByName('TEACH_NO_IN').Value := m_TEACH_NO;
               Parameters.ParamByName('ID_IN').Value := m_pID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachmn                            |
//#|      Description     : 급여기본정보 테이블의 교원공제금 부분을 수정한다.   |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+

function FGBSALBCT_U2(m_pID,
     m_TEACH_NUM,
     m_TEACH_MN: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBSALBCT ');
               Sql.Add(' SET  ');
               Sql.Add('     TEACH_NUM   = :TEACH_NUM_IN, ');
               Sql.Add('     TEACH_MN    = :TEACH_MN_IN ');
               Sql.Add(' WHERE ID    = :ID_IN ');
               Parameters.ParamByName('TEACH_NUM_IN').Value := m_TEACH_NUM;
               Parameters.ParamByName('TEACH_MN_IN').Value := m_TEACH_MN;
               Parameters.ParamByName('ID_IN').Value := m_pID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
          Close; Free;
     end;
end;





//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_upd_GBSALBCT_teachlnd                           |
//#|      Description     : 급여기본정보 테이블의 교원공제대출금 부분을 수정한다. |
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+

function FGBSALBCT_U3(m_pID,
                      m_TEACH_LND: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBSALBCT ');
               Sql.Add(' SET  ');
               Sql.Add('     TEACH_LND   = :TEACH_LND_IN ');
               Sql.Add(' WHERE ID    = :ID_IN ');
               Parameters.ParamByName('TEACH_LND_IN').Value := m_TEACH_LND;
               Parameters.ParamByName('ID_IN').Value := m_pID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                |
//#|      Description     : 급여기본정보 테이블의 단시간제 근무시간 수를 수정한다.|
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+

function FGBSALBCT_U4( m_pID,
                       m_OT_PTM_OTM,
                       m_OT_PTM_WTM,
                       m_OT_TM2: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBSALBCT ');
               Sql.Add(' SET  ');
               Sql.Add('      OT_PTM_WTM   = :OT_PTM_WTM_IN, ');
               Sql.Add('      OT_PTM_OTM   = :OT_PTM_OTM_IN, ');
               Sql.Add('      OT_TM2       = :OT_TM2_IN ');
               Sql.Add(' WHERE ID          = :ID_IN ');
               Sql.Add('   AND JOBTYPE1_CD = ''4'' ');
               Parameters.ParamByName('OT_PTM_WTM_IN').Value := m_OT_PTM_WTM;
               Parameters.ParamByName('OT_PTM_OTM_IN').Value := m_OT_PTM_OTM;
               Parameters.ParamByName('OT_TM2_IN').Value := m_OT_TM2;
               Parameters.ParamByName('ID_IN').Value := m_pID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 년별급여집계테이블을 삭제한다.                      |
//#|      AUTHOR          : 김대현                                              |
//#|      Relational Table: GBYSALTT                                            |
//#+----------------------------------------------------------------------------+

function FGBYSALTT_D1(m_PY_YR,
                      m_JOBTYPE1_CD: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBYSALTT ');
               Sql.Add(' WHERE PY_YR    = :PY_YR_IN ');
               Sql.Add('   AND JOBTYPE1_CD = ISNULL(:JOBTYPE1_CD_IN,JOBTYPE1_CD) ');
               Parameters.ParamByName('PY_YR_IN').Value := m_PY_YR;
               Parameters.ParamByName('JOBTYPE1_CD_IN').Value := m_JOBTYPE1_CD;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBACCTNT_U1                                        |
//#|      Description     : GBD1370 계정과목별 지급항목 관리
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+

function FGBACCTNT_U1( m_ACCOUNT,
                       m_PARTN,
                       m_JOBTYPE_CDS,
                       m_COLUMN_NMS,
                       m_GUBUN,
                       m_EDIT_DT,
                       m_EDIT_ID: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBACCTNT ');
               Sql.Add(' SET  ');
               //Sql.Add(' ACCOUNT           =:ACCOUNT_IN, ');
               //Sql.Add(' PARTN             =:PARTN_IN, ');
               //Sql.Add(' JOBTYPE_CDS       =:JOBTYPE_CDS_IN, ');
               Sql.Add(' COLUMN_NMS     = :COLUMN_NMS_IN, ');
               Sql.Add(' GUBUN          = :GUBUN_IN, ');
               Sql.Add(' EDIT_DT        = :EDIT_DT_IN, ');
               Sql.Add(' EDIT_ID        = :EDIT_ID_IN ');
               Sql.Add(' WHERE ACCOUNT  = :ACCOUNT_IN ');
               Sql.Add('   AND PARTN    = :PARTN_IN ');
               Sql.Add('   AND JOBTYPE_CDS = :JOBTYPE_CDS_IN ');
               Parameters.ParamByName('COLUMN_NMS_IN').Value := m_COLUMN_NMS;
               Parameters.ParamByName('GUBUN_IN').Value := m_GUBUN;
               Parameters.ParamByName('EDIT_DT_IN').Value := m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID_IN').Value := m_EDIT_ID;
               Parameters.ParamByName('ACCOUNT_IN').Value := m_ACCOUNT;
               Parameters.ParamByName('PARTN_IN').Value := m_PARTN;
               Parameters.ParamByName('JOBTYPE_CDS_IN').Value := m_JOBTYPE_CDS;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : GBD1370 계정과목별 지급항목 관리                      |
//#|      AUTHOR          :                                               |
//#|      Relational Table: GBYSALTT                                            |
//#+----------------------------------------------------------------------------+

function FGBACCTNT_D1( m_ACCOUNT,
                       m_PARTN,
                       m_JOBTYPE_CDS: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBACCTNT ');
               Sql.Add(' WHERE ACCOUNT  = :ACCOUNT_IN ');
               Sql.Add('   AND PART     = :PARTN_IN ');
               Sql.Add('   AND JOBTYPE_CDS = :JOBTYPE_CDS_IN ');
               Parameters.ParamByName('ACCOUNT_IN').Value := m_ACCOUNT;
               Parameters.ParamByName('PARTN_IN').Value := m_PARTN;
               Parameters.ParamByName('JOBTYPE_CDS_IN').Value := m_JOBTYPE_CDS;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 연월차 자료 삭제....                      |
//#|      AUTHOR          :                                               |
//#|      Relational Table: GBNOREST                                            |
//#+----------------------------------------------------------------------------+

function FGBNOREST_D1(m_ID,
                      m_YR: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBNOREST ');
               Sql.Add(' WHERE ID   = :ID_IN ');
               Sql.Add('   AND YR   = :YR_IN ');
               Parameters.ParamByName('ID_IN').Value := m_ID;
               Parameters.ParamByName('YR_IN').Value := m_YR;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBNOREST_U1                                        |
//#|      Description     : 연월차 데이타 UPDATE
//#|      Relational Table: GBSALBCT                                            |
//#+----------------------------------------------------------------------------+

function FGBNOREST_U1( m_ID,
                       m_YR,
                       m_YMVAC_OCCR,
                       m_YRVAC_OCCR,
                       m_A_YRV_OCCR,
                       m_PRVAC_OCCR,
                       m_YMVAC_USE,
                       m_YRVAC_USE,
                       m_A_YRV_USE,
                       m_YMVAC_PYDY,
                       m_YMVAC_PYDY2,
                       m_A_YRV_PYDY,
                       m_TIME,
                       m_EDIT_DT,
                       m_EDIT_ID: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBNOREST ');
               Sql.Add(' SET  ');
               Sql.Add('      YMVAC_OCCR  = :YMVAC_OCCR,  ');
               Sql.Add('      YRVAC_OCCR  = :YRVAC_OCCR,  ');
               Sql.Add('      A_YRV_OCCR  = :A_YRV_OCCR,  ');
               Sql.Add('      PRVAC_OCCR  = :PRVAC_OCCR, ');
               Sql.Add('      YMVAC_USE   = :YMVAC_USE,   ');
               Sql.Add('      YRVAC_USE   = :YRVAC_USE,   ');
               Sql.Add('      A_YRV_USE   = :A_YRV_USE,   ');
               Sql.Add('      YMVAC_PYDY  = :YMVAC_PYDY,  ');
               Sql.Add('      YMVAC_PYDY2 = :YMVAC_PYDY2, ');
               Sql.Add('      A_YRV_PYDY  = :A_YRV_PYDY,  ');
               Sql.Add('      TIME        = :TIME,        ');
               Sql.Add('      EDIT_DT     = :EDIT_DT,     ');
               Sql.Add('      EDIT_ID     = :EDIT_ID      ');
               Sql.Add(' WHERE ID     =:ID_IN ');
               Sql.Add('   AND YR     =:YR_IN ');
               Parameters.ParamByName('ID_IN').Value := m_ID;
               Parameters.ParamByName('YR_IN').Value := m_YR;
               Parameters.ParamByName('YMVAC_OCCR').Value := m_YMVAC_OCCR;
               Parameters.ParamByName('YRVAC_OCCR').Value := m_YRVAC_OCCR;
               Parameters.ParamByName('A_YRV_OCCR').Value := m_A_YRV_OCCR;
               Parameters.ParamByName('PRVAC_OCCR').Value := m_PRVAC_OCCR;
               Parameters.ParamByName('YMVAC_USE').Value := m_YMVAC_USE;
               Parameters.ParamByName('YRVAC_USE').Value := m_YRVAC_USE;
               Parameters.ParamByName('A_YRV_USE').Value := m_A_YRV_USE;
               Parameters.ParamByName('YMVAC_PYDY').Value := m_YMVAC_PYDY;
               Parameters.ParamByName('YMVAC_PYDY2').Value := m_YMVAC_PYDY2;
               Parameters.ParamByName('A_YRV_PYDY').Value := m_A_YRV_PYDY;
               Parameters.ParamByName('TIME').Value := m_TIME;
               Parameters.ParamByName('EDIT_DT').Value := m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_EDIT_ID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;





//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 재무자관련 자료....                      |
//#|      AUTHOR          :                                               |
//#|      Relational Table: GBDEBTMT                                            |
//#+----------------------------------------------------------------------------+

function FGBDEBTMT_D1( m_ID,
                       m_DO_NO,
                       m_ACPT_DT,
                       m_DEBT_CLS: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBDEBTMT  ');
               Sql.Add(' WHERE ID        = :ID_IN ');
               Sql.Add('   AND DO_NO     = :YR_IN ');
               Sql.Add('   AND ACPT_DT   = :ACPT_DT ');
               Sql.Add('   AND DEBT_CLS  = :DEBT_CLS ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('DO_NO').Value := m_DO_NO;
               Parameters.ParamByName('ACPT_DT').Value := m_ACPT_DT;
               Parameters.ParamByName('DEBT_CLS ').Value := m_DEBT_CLS;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBDEBTMT_U1                                        |
//#|      Description     : 채무자관련 데이타  UPDATE
//#|      Relational Table: GBDEBTMT                                            |
//#+----------------------------------------------------------------------------+

function FGBDEBTMT_U1( m_ID,
                       m_DO_NO,
                       m_ACPT_DT,
                       m_DEBT_CLS,
                       m_CREDIT_INST,
                       m_DEBT_CTNT,
                       m_DEBT_MONY,
                       m_DCSN_SNTC,
                       m_RET_CLS,
                       m_GJ_CLS,
                       m_EDIT_DT,
                       m_EDIT_ID: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBDEBTMT ');
               Sql.Add(' SET  ');
               Sql.Add('      CREDIT_INST    =:CREDIT_INST , ');
               Sql.Add('      DEBT_CTNT      =:DEBT_CTNT   , ');
               Sql.Add('      DEBT_MONY      =:DEBT_MONY   , ');
               Sql.Add('      DCSN_SNTC      =:DCSN_SNTC   , ');
               Sql.Add('      RET_CLS        =:RET_CLS     , ');
               Sql.Add('      GJ_CLS         =:GJ_CLS      , ');
               Sql.Add('      EDIT_DT        =:EDIT_DT     , ');
               Sql.Add('      EDIT_ID        =:EDIT_ID       ');
               Sql.Add(' WHERE ID            =:ID ');
               Sql.Add('   AND DO_NO         =:DO_NO ');
               Sql.Add('   AND ACPT_DT       =:ACPT_DT ');
               Sql.Add('   AND DEBT_CLS      =:DEBT_CLS ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('DO_NO').Value := m_DO_NO;
               Parameters.ParamByName('ACPT_DT').Value := m_ACPT_DT;
               Parameters.ParamByName('DEBT_CLS ').Value := m_DEBT_CLS;
               Parameters.ParamByName('CREDIT_INST').Value := m_CREDIT_INST;
               Parameters.ParamByName('DEBT_CTNT').Value := m_DEBT_CTNT;
               Parameters.ParamByName('DEBT_MONY').Value := m_DEBT_MONY;
               Parameters.ParamByName('DCSN_SNTC').Value := m_DCSN_SNTC;
               Parameters.ParamByName('RET_CLS').Value := m_RET_CLS;
               Parameters.ParamByName('GJ_CLS').Value := m_GJ_CLS;
               Parameters.ParamByName('EDIT_DT').Value := m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value := m_EDIT_ID;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;




//#+----------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 교원공제 관련 자료....
//#|      AUTHOR          :
//#|      Relational Table: GBTEADDT
//#+----------------------------------------------------------------------------+

function FGBTEADDT_D1( m_PY_YM,
                       m_SSN,
                       m_BD_CLS: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBTEADDT  ');
               Sql.Add(' WHERE PY_YM         =:PY_YM ');
               Sql.Add('   AND SSN           =:SSN ');
               Sql.Add('   AND BD_CLS        =:BD_CLS ');
               Parameters.ParamByName('PY_YM').Value := m_PY_YM;
               Parameters.ParamByName('SSN').Value := m_SSN;
               Parameters.ParamByName('BD_CLS').Value := m_BD_CLS;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBTEADDT_U1                                        |
//#|      Description     : 교원공제관련 데이타  UPDATE
//#|      Relational Table: GBTEADDT                                            |
//#+----------------------------------------------------------------------------+

function FGBTEADDT_U1( m_PY_YM,
                       m_SSN,
                       m_BD_CLS,
                       m_ID,
                       m_MEMBER_NO,
                       m_REQ_MONY,
                       m_DED_MONY,
                       m_DIF_MONY,
                       m_MOD_CTNT,
                       m_REM: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE GBTEADDT ');
               Sql.Add(' SET  ');
               Sql.Add('      ID             =:ID       , ');
               Sql.Add('      MEMBER_NO      =:MEMBER_NO, ');
               Sql.Add('      REQ_MONY       =:REQ_MONY , ');
               Sql.Add('      DED_MONY       =:DED_MONY , ');
               Sql.Add('      DIF_MONY       =:DIF_MONY , ');
               Sql.Add('      MOD_CTNT       =:MOD_CTNT , ');
               Sql.Add('      REM            =:REM        ');
               Sql.Add(' WHERE PY_YM         =:PY_YM ');
               Sql.Add('   AND SSN           =:SSN ');
               Sql.Add('   AND BD_CLS        =:BD_CLS ');
               Parameters.ParamByName('PY_YM').Value := m_PY_YM;
               Parameters.ParamByName('SSN').Value := m_SSN;
               Parameters.ParamByName('BD_CLS').Value := m_BD_CLS;
               Parameters.ParamByName('DEBT_CLS ').Value := m_ID;
               Parameters.ParamByName('CREDIT_INST').Value := m_MEMBER_NO;
               Parameters.ParamByName('DEBT_CTNT').Value := m_REQ_MONY;
               Parameters.ParamByName('DEBT_MONY').Value := m_DED_MONY;
               Parameters.ParamByName('DCSN_SNTC').Value := m_DIF_MONY;
               Parameters.ParamByName('RET_CLS').Value := m_MOD_CTNT;
               Parameters.ParamByName('GJ_CLS').Value := m_REM;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 퇴직내역테이블을 삭제한다.                          |
//#|      Relational Table: GBRETIRT                                            |
//#+----------------------------------------------------------------------------+

function FGBRETIRT_D1(m_ID,
                      m_ADJMT_DT: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBRETIRT  ');
               Sql.Add(' WHERE ID        = :ID ');
               Sql.Add('   AND ADJMT_DT  = :ADJMT_DT ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('ADJMT_DT').Value := m_ADJMT_DT;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 퇴직금세부내역테이블을 삭제한다.                         |
//#|      Relational Table: GBRETDTT                                            |
//#+----------------------------------------------------------------------------+

function FGBRETDTT_D1(m_ID,
                      m_ADJMT_DT: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBRETDTT  ');
               Sql.Add(' WHERE ID        = :ID ');
               Sql.Add('   AND ADJMT_DT  = :ADJMT_DT ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('ADJMT_DT').Value := m_ADJMT_DT;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 중간퇴직내역테이블을 삭제한다.                      |
//#|      Relational Table: GBRETMIT                                            |
//#+----------------------------------------------------------------------------+

function FGBRETMIT_D1(m_ID,
                      m_ADJMT_DT: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBRETMIT  ');
               Sql.Add(' WHERE ID        = :ID ');
               Sql.Add('   AND ADJMT_DT  = :ADJMT_DT ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('ADJMT_DT').Value := m_ADJMT_DT;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;


function FGBCAREFT_MAXSEQ_S1(ID: string): integer;
var
     Result_Value: Integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' SELECT MAX(SEQ) FROM GBCAREFT  ');
               Sql.Add(' WHERE ID   = ' + '''' + Trim(ID) + ''' ');
               Open;
               if Fields[0].AsInteger = 0 then
                    Result_Value := 1
               else
                    Result_Value := Fields[0].AsInteger + 1;
               Close; Free;
               Result := Result_Value;
          except
               on E: Exception do begin
                    Result := 0;
                    Close; Free;
               end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBCAREFT_D1                                    |
//#|      Description     : 의료보험내역테이블을 삭제한다.                      |
//#|      Relational Table: GBCAREFT                                            |
//#+----------------------------------------------------------------------------+

function FGBCAREFT_D1( m_ID,
                       m_SSN,
                       m_SEQ: Variant): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GBCAREFT  ');
               Sql.Add(' WHERE ID        = :ID ');
               Sql.Add('   AND SSN  = :SSN ');
               Sql.Add('   AND SEQ  = :SEQ ');
               Parameters.ParamByName('ID').Value := m_ID;
               Parameters.ParamByName('SSN').Value := m_SSN;
               Parameters.ParamByName('SEQ').Value := m_SEQ;
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGASPWRKT_I01                                    |
//#|      Description     :
//#|      Relational Table: GASPWRKT                                            |
//#+----------------------------------------------------------------------------+

function FGASPWRKT_I01(ID,
                       DTE,
                       OT,
                       HOLI,
                       NGT,
                       NNGT,
                       TVAC,
                       OT_NM,
                       OT_WORKAT,
                       OT_AMT,
                       OT_STM,
                       OT_ETM,
                       REM,
                       N_BB,
                       N_CC,
                       N_CARRYOVER,
                       JOBTYPE_CD,
                       POSRK_CD,
                       DEPT_CD,
                       COST_UNT_CD: string): Integer;
begin
     Result := 1;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' INSERT INTO GASPWRKT (  ');
               Sql.Add(' ID           , ');
               Sql.Add(' DTE          , ');
               Sql.Add(' REAPP_CLS    , ');
               Sql.Add(' OT           , ');
               Sql.Add(' HOLI         , ');
               Sql.Add(' NGT          , ');
               Sql.Add(' NNGT         , ');
               Sql.Add(' TVAC         , ');
               Sql.Add(' OT_NM        , ');
               Sql.Add(' OT_WORKAT    , ');
               Sql.Add(' OT_AMT       , ');
               Sql.Add(' OT_STM       , ');
               Sql.Add(' OT_ETM       , ');
               Sql.Add(' REM          , ');
               Sql.Add(' N_BB         , ');
               Sql.Add(' N_CC         , ');
               Sql.Add(' N_CARRYOVER  , ');
               Sql.Add(' EDIT_DTE     , ');
               Sql.Add(' EDIT_ID      , ');
               Sql.Add(' JOBTYPE_CD   , ');
               Sql.Add(' POSRK_CD     , ');
               Sql.Add(' DEPT_CD      , ');
               Sql.Add(' COST_UNT_CD  ) VALUES (');
               Sql.Add(' ' + '''' + Trim(ID) + '''          , ');
               Sql.Add(' ' + '''' + Trim(DTE) + '''          , ');
               Sql.Add(' ''N''    , ');
               Sql.Add(' ' + Trim(OT) + '         , ');
               Sql.Add(' ' + Trim(HOLI) + '         , ');
               Sql.Add(' ' + Trim(NGT) + '         , ');
               Sql.Add(' ' + Trim(NNGT) + '         , ');
               Sql.Add(' ' + Trim(TVAC) + '         , ');
               Sql.Add(' ' + '''' + Trim(OT_NM) + '''    , ');
               Sql.Add(' ' + '''' + Trim(OT_WORKAT) + '''    , ');
               Sql.Add(' ' + '''' + Trim(OT_AMT) + '''    , ');
               Sql.Add(' ' + '''' + Trim(OT_STM) + '''    , ');
               Sql.Add(' ' + '''' + Trim(OT_ETM) + '''    , ');
               Sql.Add(' ' + '''' + Trim(REM) + '''    , ');
               Sql.Add(' ' + Trim(N_BB) + '  , ');
               Sql.Add(' ' + Trim(N_CC) + '  , ');
               Sql.Add(' ' + Trim(N_CARRYOVER) + '  , ');
               Sql.Add(' CONVERT(CHAR(8),GETDATE(),112)     , ');
               Sql.Add(' ' + '''' + Trim(s_UserId) + '''      , ');
               Sql.Add(' ' + '''' + Trim(JOBTYPE_CD) + '''  , ');
               Sql.Add(' ' + '''' + Trim(POSRK_CD) + '''  , ');
               Sql.Add(' ' + '''' + Trim(DEPT_CD) + '''  , ');
               Sql.Add(' ' + '''' + Trim(COST_UNT_CD) + '''  ) ');
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGASPWRKT_I01                                    |
//#|      Description     :
//#|      Relational Table: GASPWRKT                                            |
//#+----------------------------------------------------------------------------+

function FGASPWRKT_U01(ID,
                       DTE,
                       OT,
                       HOLI,
                       NGT,
                       NNGT,
                       TVAC,
                       OT_NM,
                       OT_WORKAT,
                       OT_AMT,
                       OT_STM,
                       OT_ETM,
                       REM,
                       N_BB,
                       N_CC,
                       N_CARRYOVER,
                       JOBTYPE_CD,
                       POSRK_CD,
                       DEPT_CD,
                       COST_UNT_CD: string): Integer;
begin
     Result := 1;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          try
               Sql.Clear;
               Sql.Add(' UPDATE  GASPWRKT SET  ');
               Sql.Add(' OT           = ' + Trim(OT) + '         ,  ');
               Sql.Add(' HOLI         = ' + Trim(HOLI) + '         ,  ');
               Sql.Add(' NGT          = ' + Trim(NGT) + '         ,  ');
               Sql.Add(' NNGT         = ' + Trim(NNGT) + '         ,  ');
               Sql.Add(' TVAC         = ' + Trim(TVAC) + '         ,  ');
               Sql.Add(' OT_NM        = ' + '''' + Trim(OT_NM) + '''    ,  ');
               Sql.Add(' OT_WORKAT    = ' + '''' + Trim(OT_WORKAT) + '''    ,  ');
               Sql.Add(' OT_AMT       = ' + '''' + Trim(OT_AMT) + '''    ,  ');
               Sql.Add(' OT_STM       = ' + '''' + Trim(OT_STM) + '''    ,  ');
               Sql.Add(' OT_ETM       = ' + '''' + Trim(OT_ETM) + '''    ,  ');
               Sql.Add(' REM          = ' + '''' + Trim(REM) + '''    ,  ');
               Sql.Add(' N_BB         = ' + Trim(N_BB) + '  ,           ');
               Sql.Add(' N_CC         = ' + Trim(N_CC) + '  ,           ');
               Sql.Add(' N_CARRYOVER  = ' + Trim(N_CARRYOVER) + '  ,           ');
               Sql.Add(' EDIT_DTE     =  CONVERT(CHAR(8),GETDATE(),112)     ,   ');
               Sql.Add(' EDIT_ID      = ' + '''' + Trim(s_UserId) + '''      , ');
               Sql.Add(' JOBTYPE_CD   = ' + '''' + Trim(JOBTYPE_CD) + '''  ,  ');
               Sql.Add(' POSRK_CD     = ' + '''' + Trim(POSRK_CD) + '''  ,  ');
               Sql.Add(' DEPT_CD      = ' + '''' + Trim(DEPT_CD) + '''  ,  ');
               Sql.Add(' COST_UNT_CD  = ' + '''' + Trim(COST_UNT_CD) + '''     ');
               Sql.Add(' WHERE ID  = ' + '''' + Trim(ID) + ''' ');
               Sql.Add('   AND DTE = ' + '''' + Trim(DTE) + ''' ');
               Sql.Add('   AND REAPP_CLS  = ''N'' ');
               ExecSql;
          except
               on E: Exception do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;



function FGASPWRKT_D1(ID, DTE: string): integer;
begin
     Result := 1;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          try
               Sql.Clear;
               Sql.Add(' DELETE GASPWRKT ');
               Sql.Add(' WHERE ID   = ' + '''' + Trim(ID) + ''' ');
               Sql.Add('   AND DTE  = ' + '''' + Trim(DTE) + ''' ');
               Sql.Add('   AND REAPP_CLS  = ''N'' ');
               ExecSql;
          except
               on E: Exception do begin
                    //SERPDBMF.ADOConn.RollbackTrans;
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
               end;
          end;
     end;
end;

end.

