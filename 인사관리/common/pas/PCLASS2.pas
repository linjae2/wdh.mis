//#+----------------------------------------------------------------------------+
//#|      Class Name        : PCLASS2
//#|      Description       : 각 테이블에 대한 INSERT, 명령 수행   
//#+----------------------------------------------------------------------------+
unit PCLASS2;

interface
uses
    Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
    Buttons, Grids,    ExtCtrls, StdCtrls,ComCtrls, DB, Variants, DBTables
    {, DBAccess, Ora, OraSmart, MemDS, OraError},    SERPCOMM,ADODB;


var
     Result_Sql_String,Sql_String : String;
     procedure Split(S, Delimiter: string; Strings: TStrings);

     
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBACCTNT_IGB1370
//#|      Description     : 계정과목별지급현황관련 데이타  INSERT
//#|      Relational Table: GBACCTNT
//#+----------------------------------------------------------------------------+
Function FGBACCTNT_IGB1370(m_ACCOUNT,
                           m_PARTN,
                           m_JOBTYPE_CDS,
                           m_COLUMN_NMS,
                           m_GUBUN,
                           m_EDIT_DT,
                           m_EDIT_ID : Variant) : integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBNOREST_IGB9020
//#|      Description     : 연월차관련 데이타  INSERT
//#|      Relational Table: GBNOREST
//#+----------------------------------------------------------------------------+
Function FGBNOREST_IGB9020(m_ID,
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
                           m_EDIT_ID : Variant) : integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBTEADDT_IGB9600
//#|      Description     : 교원공제관련 데이타  INSERT
//#|      Relational Table: GBTEADDT
//#+----------------------------------------------------------------------------+
Function FGBTEADDT_IGB9600(m_PY_YM      ,
                           m_SSN        ,
                           m_BD_CLS     ,
                           m_ID         ,
                           m_MEMBER_NO  ,
                           m_REQ_MONY   ,
                           m_DED_MONY   ,
                           m_DIF_MONY   ,
                           m_MOD_CTNT   ,
                           m_REM        : Variant) : integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBDEBTMT_IGB9200
//#|      Description     : 채무자관련 데이타  INSERT
//#|      Relational Table: GBDEBTMT
//#+----------------------------------------------------------------------------+
Function FGBDEBTMT_IGB9200(m_ID         ,
                           m_DO_NO      ,
                           m_ACPT_DT    ,
                           m_DEBT_CLS   ,
                           m_CREDIT_INST,
                           m_DEBT_CTNT  ,
                           m_DEBT_MONY  ,
                           m_DCSN_SNTC  ,
                           m_RET_CLS    ,
                           m_GJ_CLS     ,
                           m_EDIT_DT    ,
                           m_EDIT_ID    : Variant) : integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBJAEHYT_IGB1120
//#|      Description     : 재형저축테이블을 수정한다.
//#|      Relational Table: GBJAEHYT
//#+----------------------------------------------------------------------------+
Function FGBJAEHYT_IGB1120( m_SEQ_NO,
                            m_SVG_CLS,
                            m_BNK_CD,
                            m_ACCNO  ,
                            m_PY_YR,
                            m_PY_SDT,
                            m_EDT,
                            m_CANCEL_DT,
                            m_YR_PY_MONY,
                            m_MN_PY_MONY,
                            m_BOS_SUPP,
                            m_END_CLS,
                            m_EDIT_DT,
                            m_EDIT_ID,
                            m_SEQ_NO_IN,
                            m_ID_IN,
                            m_SVG_CLS_IN,
                            m_BNK_CD_IN : Variant ) : integer;

                            
Function FGBDNGRMT_I1(m_COST_UNT_CD,
                      m_DNGR1_MN,
                      m_DNGR2_MN,
                      m_DNGR3_MN,
                      m_REMARK,
                      m_EDIT_DT,
                      m_EDIT_ID  :  Variant ) : integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 지정진료누적사항테이블을 INSERT한다.                  |
//#|      Relational Table: GBSPACUT                                            |
//#+----------------------------------------------------------------------------+
Function FGBSPACUT_I1(m_ID,
                      m_ACT_YR_MON,
                      m_ADTRT_MN,
                      m_OTRT_MN,
                      m_ADTRT_TM,
                      m_OTRT_TM,
                      m_EDIT_DT,
                      m_EDIT_ID : Variant): integer;                      

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBONWATT_I1                                |
//#|      Description     : 당직비내역테이블을 INSERT한다.(8030T에서 필요함)      |
//#|      Relational Table: GBONWATT                                            |
//#+----------------------------------------------------------------------------+
Function FGBONWATT_I1(m_ID,
                      m_YR_MON,
                      m_INPUT_DEPT,
                      m_ONWATCH1,
                      m_ONWATCH2,
                      m_EDIT_DT,
                      m_EDIT_ID : Variant): integer;                      

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 마을금고테이블을 추가한다.                          |
//#|      Relational Table: GBMAWULT                                            |
//#+----------------------------------------------------------------------------+
Function FGBMAWULT_I1(m_pID            ,
                      m_pLND_DT        ,
                      m_pJOBTYPE1_CD   ,
                      m_pPROC_DT       ,
                      m_pLND_EDT       ,
                      m_pLND_TERM      ,
                      m_pLND_MONY      ,
                      m_pTMON_MONY     ,
                      m_pTMON_IJA      ,
                      m_pRMAINDR       ,
                      m_pEDIT_DT       ,
                      m_pEDIT_ID       ,
                      m_pID_IN         ,
                      m_pLND_DT_IN      : Variant ) : integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 퇴직내역테이블에 추가한다.                          |
//#|                        전공의 퇴직자 일괄 입력에서 사용                    |
//#|      Relational Table: GBRETIRT                                            |
//#+----------------------------------------------------------------------------+
Function GBRETIRT6170_I1(m_pEDIT_ID   ,
                         m_pID_IN1    ,
                         m_pIADJMT_DT_IN  ,
                         m_pID_IN2    : Variant ) : integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 퇴직금세부내역테이블에 추가한다.                    |
//#|                        전공의 퇴직자 일괄 입력에서 사용                    |
//#|      Relational Table: GBRETDTT                                            |
//#+----------------------------------------------------------------------------+
Function GBRETDTT6170_I1(m_pEDIT_ID   ,
                         m_pID_IN1    ,
                         m_pIADJMT_DT_IN  ,
                         m_pID_IN2    : Variant ) : integer;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_ins_GBMOSALT2300                                |
//#|      Description     : 월별급여테이블에 1RECORD DATA를 추가한다.           |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
Function GBMOSALT2300_I1(m_p_ID,
                         m_pPY_DT,
                         m_pPY_CD,
                         m_pEDIT_ID,
                         m_pHOSPI_CLS : Variant ) : integer;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 테이블에 대한 전체 필드 Insert
//#|      Relational Table: GBRETMIT
//#+----------------------------------------------------------------------------+
Function FAllTableFieldInsertQuery_I(AQuery : TADOQuery; m_sTableName : String ) : String;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 테이블에 대한 전체 필드 Update
//#|      Relational Table: GBRETMIT
//#+----------------------------------------------------------------------------+
Function FAllTableFieldUpdateQuery_I(AQuery : TADOQuery; m_sTableName : String ) : String;

Function FAllTableFieldDeleteQuery_I(AQuery : TADOQuery ; m_sTableName : String ) : String;



implementation

uses GADMCOT;

Function FGBACCTNT_IGB1370(m_ACCOUNT,
                           m_PARTN,
                           m_JOBTYPE_CDS,
                           m_COLUMN_NMS,
                           m_GUBUN,
                           m_EDIT_DT,
                           m_EDIT_ID : Variant) : integer;
begin
     Result := 1;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          Try
               Sql.Clear;
               Sql.Add(' INSERT INTO GBACCTNT  ');
               Sql.Add(' VALUES ( :ACCOUNT, :PART, :JOBTYPE_CDS, :COLUMN_NMS, ');
               Sql.Add(' :GUBUN, :EDIT_DT, :EDIT_ID ) ');
               Parameters.ParamByName('ACCOUNT').Value     :=  m_ACCOUNT;
               Parameters.ParamByName('PART').Value        :=  m_PARTN;
               Parameters.ParamByName('JOBTYPE_CDS').Value :=  m_JOBTYPE_CDS;
               Parameters.ParamByName('COLUMN_NMS').Value  :=  m_COLUMN_NMS;
               Parameters.ParamByName('GUBUN').Value       :=  m_GUBUN;
               Parameters.ParamByName('EDIT_DT').Value     :=  m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value     :=  m_EDIT_ID;
               ExecSql;
          Except
           on E: Exception  do
           begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;




//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBNOREST_IGB9020
//#|      Description     : 연월차관련 데이타  INSERT
//#|      Relational Table: GBNOREST
//#+----------------------------------------------------------------------------+
Function FGBNOREST_IGB9020(m_ID,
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
                           m_EDIT_ID : Variant) : integer;
begin
     Result := 1;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          Try
               Sql.Clear;
               Sql.Add(' INSERT INTO GBNOREST  ');
               Sql.Add(' VALUES ( :ID,  :YR, :YMVAC_OCCR, :YRVAC_OCCR, :A_YRV_OCCR, :PRVAC_OCCR, ');
               Sql.Add('          :YMVAC_USE, :YRVAC_USE, :A_YRV_USE, :YMVAC_PYDY, :YMVAC_PYDY2, ');
               Sql.Add('          :A_YRV_PYDY, :TIME, :EDIT_DT, :EDIT_ID ) ');
               Parameters.ParamByName('ID').Value           :=  m_ID;
               Parameters.ParamByName('YR').Value           :=  m_YR;
               Parameters.ParamByName('YMVAC_OCCR').Value   :=  m_YMVAC_OCCR;
               Parameters.ParamByName('YRVAC_OCCR').Value   :=  m_YRVAC_OCCR;
               Parameters.ParamByName('A_YRV_OCCR').Value   :=  m_A_YRV_OCCR;
               Parameters.ParamByName('PRVAC_OCCR').Value   :=  m_PRVAC_OCCR;
               Parameters.ParamByName('YMVAC_USE').Value    :=  m_YMVAC_USE;
               Parameters.ParamByName('YRVAC_USE').Value    :=  m_YRVAC_USE;
               Parameters.ParamByName('A_YRV_USE').Value    :=  m_A_YRV_USE;
               Parameters.ParamByName('YMVAC_PYDY').Value   :=  m_YMVAC_PYDY;
               Parameters.ParamByName('YMVAC_PYDY2').Value  :=  m_YMVAC_PYDY2;
               Parameters.ParamByName('A_YRV_PYDY').Value   :=  m_A_YRV_PYDY;
               Parameters.ParamByName('TIME').Value         :=  m_TIME;
               Parameters.ParamByName('EDIT_DT').Value      :=  m_EDIT_DT;
               Parameters.ParamByName('EDIT_ID').Value      :=  m_EDIT_ID;
               ExecSql;
          Except
           on E: Exception  do
           begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBTEADDT_IGB9600
//#|      Description     : 교원공제관련 데이타  INSERT
//#|      Relational Table: GBTEADDT
//#+----------------------------------------------------------------------------+
Function FGBTEADDT_IGB9600(m_PY_YM      ,
                           m_SSN        ,
                           m_BD_CLS     ,
                           m_ID         ,
                           m_MEMBER_NO  ,
                           m_REQ_MONY   ,
                           m_DED_MONY   ,
                           m_DIF_MONY   ,
                           m_MOD_CTNT   ,
                           m_REM        : Variant) : integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          Try
               Sql.Clear;
               Sql.Add(' INSERT INTO GBTEADDT ');
               Sql.Add(' VALUES ( :PY_YM , :SSN, :BD_CLS, :ID, :MEMBER_NO, :REQ_MONY , ');
               Sql.Add('          :DED_MONY , :DIF_MONY , :MOD_CTNT , :REM      ) ');
               Parameters.ParamByName('PY_YM').Value        :=  m_PY_YM;
               Parameters.ParamByName('SSN').Value          :=  m_SSN;
               Parameters.ParamByName('BD_CLS').Value       :=  m_BD_CLS;
               Parameters.ParamByName('DEBT_CLS ').Value    :=  m_ID       ;
               Parameters.ParamByName('CREDIT_INST').Value  :=  m_MEMBER_NO;
               Parameters.ParamByName('DEBT_CTNT').Value    :=  m_REQ_MONY ;
               Parameters.ParamByName('DEBT_MONY').Value    :=  m_DED_MONY ;
               Parameters.ParamByName('DCSN_SNTC').Value    :=  m_DIF_MONY ;
               Parameters.ParamByName('RET_CLS').Value      :=  m_MOD_CTNT ;
               Parameters.ParamByName('GJ_CLS').Value       :=  m_REM      ;
               ExecSql;
          Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBDEBTMT_IGB9200
//#|      Description     : 채무자관련 데이타  INSERT
//#|      Relational Table: GBDEBTMT                                          
//#+----------------------------------------------------------------------------+
Function FGBDEBTMT_IGB9200(m_ID         ,
                           m_DO_NO      ,
                           m_ACPT_DT    ,
                           m_DEBT_CLS   ,
                           m_CREDIT_INST,
                           m_DEBT_CTNT  ,
                           m_DEBT_MONY  ,
                           m_DCSN_SNTC  ,
                           m_RET_CLS    ,
                           m_GJ_CLS     ,
                           m_EDIT_DT    ,
                           m_EDIT_ID    : Variant) : integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do begin
          Try
               Sql.Clear;
               Sql.Add(' INSERT INTO GBDEBTMT ');
               Sql.Add(' VALUES ( :ID_IN, :DO_NO, :ACPT_DT, :DEBT_CLS, :CREDIT_INST , ');
               Sql.Add('          :DEBT_CTNT , :DEBT_MONY, :DCSN_SNTC ,:RET_CLS     , ');
               Sql.Add('          :GJ_CLS , :EDIT_DT , :EDIT_ID )   ');
               Parameters.ParamByName('ID').Value           :=  m_ID;
               Parameters.ParamByName('DO_NO').Value        :=  m_DO_NO;
               Parameters.ParamByName('ACPT_DT').Value      :=  m_ACPT_DT;
               Parameters.ParamByName('DEBT_CLS ').Value    :=  m_DEBT_CLS;
               Parameters.ParamByName('CREDIT_INST').Value  :=  m_CREDIT_INST;
               Parameters.ParamByName('DEBT_CTNT').Value    :=  m_DEBT_CTNT  ;
               Parameters.ParamByName('DEBT_MONY').Value    :=  m_DEBT_MONY  ;
               Parameters.ParamByName('DCSN_SNTC').Value    :=  m_DCSN_SNTC  ;
               Parameters.ParamByName('RET_CLS').Value      :=  m_RET_CLS    ;
               Parameters.ParamByName('GJ_CLS').Value       :=  m_GJ_CLS     ;
               Parameters.ParamByName('EDIT_DT').Value      :=  m_EDIT_DT    ;
               Parameters.ParamByName('EDIT_ID').Value      :=  m_EDIT_ID;
               ExecSql;
          Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;


(*
#+----------------------------------------------------------------------------+
#|      RPC Name        : FGBJAEHYT_IGB1120
#|      Description     : 재형저축테이블을 수정한다.
#|      Relational Table: GBJAEHYT                                            
#+----------------------------------------------------------------------------+
*)
Function FGBJAEHYT_IGB1120( m_SEQ_NO,
                            m_SVG_CLS,
                            m_BNK_CD,
                            m_ACCNO  ,
                            m_PY_YR,
                            m_PY_SDT,
                            m_EDT,
                            m_CANCEL_DT,
                            m_YR_PY_MONY,
                            m_MN_PY_MONY,
                            m_BOS_SUPP,
                            m_END_CLS,
                            m_EDIT_DT,
                            m_EDIT_ID,
                            m_SEQ_NO_IN,
                            m_ID_IN,
                            m_SVG_CLS_IN,
                            m_BNK_CD_IN : Variant ) : integer;
begin
  Result := 0;
  Query1 := TADOQuery.Create(Application);
  Query1.Connection := GADMCOS.ADOConn;
  with Query1 do begin
     Try
                Sql.Clear;
                Sql.Add(' INSERT INTO GBJAEHYT ');
                Sql.Add(' VALUES ( :SEQ_NO, :ID, :SVG_CLS,:BNK_CD , :SEQ_NO,    ');
                Sql.Add('          :SVG_CLS, :BNK_CD, :ACCNO, :PY_YR :EDT, :CANCEL_DT, :YR_PY_MONY,');
                Sql.Add('          :MN_PY_MONY, :BOS_SUPP, :END_CLS, :EDIT_DT, :EDIT_ID )   ');
                Parameters.ParamByName('SEQ_NO').Value    :=  m_SEQ_NO;
                Parameters.ParamByName('SVG_CLS').Value   :=  m_SVG_CLS;
                Parameters.ParamByName('BNK_CD').Value    :=  m_BNK_CD;
                Parameters.ParamByName('ACCNO').Value     :=  m_ACCNO;
                Parameters.ParamByName('PY_YR').Value     :=  m_PY_YR;
                Parameters.ParamByName('PY_SDT').Value    :=  m_PY_SDT;
                Parameters.ParamByName('EDT').Value       :=  m_EDT;
                Parameters.ParamByName('CANCEL_DT').Value :=  m_CANCEL_DT;
                Parameters.ParamByName('YR_PY_MONY').Value:=  m_YR_PY_MONY;
                Parameters.ParamByName('MN_PY_MONY').Value:=  m_MN_PY_MONY;
                Parameters.ParamByName('BOS_SUPP').Value  :=  m_BOS_SUPP;
                Parameters.ParamByName('END_CLS').Value   :=  m_END_CLS;
                Parameters.ParamByName('EDIT_DT').Value   :=  m_EDIT_DT;
                Parameters.ParamByName('EDIT_ID').Value   :=  m_EDIT_ID;
                Parameters.ParamByName('SEQ_NO').Value    :=  m_SEQ_NO_IN;
                Parameters.ParamByName('ID').Value        :=  m_ID_IN;
                Parameters.ParamByName('SVG_CLS').Value   :=  m_SVG_CLS_IN;
                Parameters.ParamByName('BNK_CD').Value    :=  m_BNK_CD_IN;
                ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;



Function FGBDNGRMT_I1(m_COST_UNT_CD,
                      m_DNGR1_MN,
                      m_DNGR2_MN,
                      m_DNGR3_MN,
                      m_REMARK,
                      m_EDIT_DT,
                      m_EDIT_ID     :  Variant ): integer;
begin
     Result := 0;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          Try
                Sql.Clear;
                Sql.Add(' INSERT INTO GBDNGRMT ');
                Sql.Add(' VALUES ( ');
                Sql.Add(' :COST_UNT_CD,:DNGR1_MN,:DNGR2_MN,:DNGR3_MN,:REMARK, ');
                Sql.Add(' :EDIT_DT,:EDIT_ID) ');
                Parameters.ParamByName('COST_UNT_CD').Value :=  m_COST_UNT_CD;
                Parameters.ParamByName('DNGR1_MN').Value    :=  m_DNGR1_MN;
                Parameters.ParamByName('DNGR2_MN').Value    :=  m_DNGR2_MN;
                Parameters.ParamByName('DNGR3_MN').Value    :=  m_DNGR3_MN;
                Parameters.ParamByName('REMARK').Value      :=  m_REMARK;
                Parameters.ParamByName('EDIT_DT').Value     :=  m_EDIT_DT;
                Parameters.ParamByName('EDIT_ID').Value     :=  m_EDIT_ID;
                ExecSql;
          Except
           on E: Exception  do begin
                    //GADMCOS.ADOConn.BeginTrans;
                    //SERPDBMF.ADOConn.RollbackTrans;
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
          end;
     end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 지정진료누적사항테이블을 INSERT한다.                  |
//#|      Relational Table: GBSPACUT                                            |
//#+----------------------------------------------------------------------------+
Function FGBSPACUT_I1(m_ID,
                      m_ACT_YR_MON,
                      m_ADTRT_MN,
                      m_OTRT_MN,
                      m_ADTRT_TM,
                      m_OTRT_TM,
                      m_EDIT_DT,
                      m_EDIT_ID : Variant): integer;
begin
  Result := 0;
  Query1 := TADOQuery.Create(Application);
  Query1.Connection := GADMCOS.ADOConn;
  with Query1 do begin
     Try
                Sql.Clear;
                Sql.Add(' INSERT INTO GBSPACUT  VALUES (');
                Sql.Add('     :ADTRT_MN, :OTRT_MN, :ADTRT_TM,:OTRT_TM,  ');
                Sql.Add('     :EDIT_DT,  :EDIT_ID, :ID,  :ACT_YR_MON ) ');
                Parameters.ParamByName('ID').Value          :=  m_ID;
                Parameters.ParamByName('ACT_YR_MON').Value  :=  m_ACT_YR_MON;
                Parameters.ParamByName('ADTRT_MN').Value    :=  m_ADTRT_MN;
                Parameters.ParamByName('OTRT_MN').Value     :=  m_OTRT_MN;
                Parameters.ParamByName('ADTRT_TM').Value    :=  m_ADTRT_TM;
                Parameters.ParamByName('OTRT_TM').Value     :=  m_OTRT_TM;
                Parameters.ParamByName('EDIT_DT').Value     :=  m_EDIT_DT;
                Parameters.ParamByName('EDIT_ID').Value     :=  m_EDIT_ID;
                ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;



//#+----------------------------------------------------------------------------+
//#|      RPC Name        : FGBONWATT_I1                                |
//#|      Description     : 당직비내역테이블을 INSERT한다.(8030T에서 필요함)      |
//#|      Relational Table: GBONWATT                                            |
//#+----------------------------------------------------------------------------+
Function FGBONWATT_I1(m_ID,
                      m_YR_MON,
                      m_INPUT_DEPT,
                      m_ONWATCH1,
                      m_ONWATCH2,
                      m_EDIT_DT,
                      m_EDIT_ID : Variant): integer;
begin
  Result := 0;
  Query1 := TADOQuery.Create(Application);
  Query1.Connection := GADMCOS.ADOConn;
  with Query1 do begin
     Try
                Sql.Clear;
                Sql.Add(' INSERT INTO GBONWATT  VALUES (');
                Sql.Add('    :ID, :YR_MON, :INPUT_DEPT ');
                Sql.Add('    :ONWATCH1,:ONWATCH2, CONVERT(CHAR(8),GETDATE(),112), :EDIT_ID )');
                Parameters.ParamByName('ID').Value :=  m_ID;
                Parameters.ParamByName('YR_MON').Value :=  m_YR_MON;
                Parameters.ParamByName('INPUT_DEPT').Value :=  m_INPUT_DEPT;
                Parameters.ParamByName('ONWATCH1').Value :=  m_ONWATCH1;
                Parameters.ParamByName('ONWATCH2').Value :=  m_ONWATCH2;
                Parameters.ParamByName('EDIT_ID').Value :=  m_EDIT_ID;
                ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                     |
//#|      Description     : 마을금고테이블을 추가한다.                          |
//#|      Relational Table: GBMAWULT                                            |
//#+----------------------------------------------------------------------------+
Function FGBMAWULT_I1(m_pID            ,
                      m_pLND_DT        ,
                      m_pJOBTYPE1_CD   ,
                      m_pPROC_DT       ,
                      m_pLND_EDT       ,
                      m_pLND_TERM      ,
                      m_pLND_MONY      ,
                      m_pTMON_MONY     ,
                      m_pTMON_IJA      ,
                      m_pRMAINDR       ,
                      m_pEDIT_DT       ,
                      m_pEDIT_ID       ,
                      m_pID_IN         ,
                      m_pLND_DT_IN      : Variant ) : integer;
begin
  Result := 0;
  Query1 := TADOQuery.Create(Application);
  Query1.Connection := GADMCOS.ADOConn;
  with Query1 do begin
     Try
                Sql.Clear;
                Sql.Add(' INSERT INTO GBMAWULT ');
                Sql.Add(' VALUES (   :ID , :LND_DT,  :JOBTYPE1_CD, :PROC_DT , :LND_EDT,');
                Sql.Add('            :LND_TERM , :LND_MONY, :TMON_MONY, :TMON_IJA, :RMAINDR,');
                Sql.Add('            :EDIT_DT, :EDIT_ID )       ');
                Parameters.ParamByName('ID').Value    :=  m_pID;
                Parameters.ParamByName('LND_DT').Value   :=  m_pLND_DT;
                Parameters.ParamByName('JOBTYPE1_CD').Value    :=  m_pJOBTYPE1_CD;
                Parameters.ParamByName('PROC_DT').Value     :=  m_pPROC_DT;
                Parameters.ParamByName('LND_EDT').Value     :=  m_pLND_EDT;
                Parameters.ParamByName('LND_TERM').Value    :=  m_pLND_TERM;
                Parameters.ParamByName('LND_MONY').Value       :=  m_pLND_MONY;
                Parameters.ParamByName('TMON_MONY').Value :=  m_pTMON_MONY;
                Parameters.ParamByName('TMON_IJA').Value:=  m_pTMON_IJA;
                Parameters.ParamByName('RMAINDR').Value:=  m_pRMAINDR;
                Parameters.ParamByName('EDIT_DT').Value  :=  m_pEDIT_DT;
                Parameters.ParamByName('EDIT_ID').Value   :=  m_pEDIT_ID;
                Parameters.ParamByName('ID_IN').Value   :=  m_pID_IN;
                Parameters.ParamByName('LND_DT_IN').Value   :=  m_pLND_DT_IN;
                ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 퇴직내역테이블에 추가한다.                          |
//#|                        전공의 퇴직자 일괄 입력에서 사용                    |
//#|      Relational Table: GBRETIRT                                            |
//#+----------------------------------------------------------------------------+
Function GBRETIRT6170_I1(m_pEDIT_ID   ,
                         m_pID_IN1    ,
                         m_pIADJMT_DT_IN  ,
                         m_pID_IN2    : Variant ) : integer;
begin
  Result := 0;
  Query1 := TADOQuery.Create(Application);
  Query1.Connection := GADMCOS.ADOConn;
  with Query1 do begin
     Try
               Sql.Clear;
               Sql.Add('  INSERT INTO GBRETIRT (    ');
               Sql.Add('  		ID, RET_DT, ADJMT_DT, JOBTYPE_CD, NM, SSN, JOBTYPE1_CD, POSRK_CD, COST_UNT_CD,     ');
               Sql.Add('  		CU_DUTY_CD, PYSTEP, IN_HOSPI_DT, TELEPHONE, RET_RSN, YEAR_YN, HRET_YN, DB_MON_CNT, ');
               Sql.Add('  		PA_MON_CNT, RINSU_MONY, YMVAC, B_OTH_PY, NPEN_BON, NPEN_PA, MEAL_SPRT_RET, TRAF_SPRT_RET, ');
               Sql.Add('  		NOREST_RET, CAREINS_MN, PY_RET, TAX_RET, CREDIT_ATTMONY, HOLI_PY, OT_PY, NGT_PY, NORMAL_SAL, ');
               Sql.Add('  		EDIT_DT, EDIT_ID)                         ');
               Sql.Add('  	SELECT                                         ');
               Sql.Add('  		B.ID			,	/*개인번호*/          ');
               Sql.Add('  		A.RET_DT		,	/*퇴직일자*/          ');
               Sql.Add('  		A.ADJMT_DT	,	/*작업일자*/          ');
               Sql.Add('  		B.JOBTYPE_CD	,	/*직종코드*/          ');
               Sql.Add('  		B.NM			,	/*성명*/              ');
               Sql.Add('  		B.SSN		,	/*주민등록번호*/      ');
               Sql.Add('  		B.JOBTYPE1_CD	,	/*직종구분*/          ');
               Sql.Add('  		B.POSRK_CD	,	/*직급코드*/          ');
               Sql.Add('  		B.COST_UNT_CD	,	/*책임회계단위코드*/  ');
               Sql.Add('  		B.CU_DUTY_CD	,	/*현재직책코드*/      ');
               Sql.Add('  		B.NEW_PYSTEP	,	/*호봉*/              ');
               Sql.Add('  		B.IN_HOSPI_DT	,	/*입사일자*/          ');
               Sql.Add('  		A.TELEPHONE	,	/*연락처전화번호*/    ');
               Sql.Add('  		A.RET_RSN		,	/*퇴직사유*/          ');
               Sql.Add('  		A.YEAR_YN		,	/*잔여개월을 1년으로*/');
               Sql.Add('  		A.HRET_YN		,	/*명예퇴직여부*/      ');
               Sql.Add('  		A.DB_MON_CNT	,	/*질병/휴직월수*/     ');
               Sql.Add('  		A.PA_MON_CNT	,	/*파견월수*/          ');
               Sql.Add('  		A.RINSU_MONY	,	/*퇴직연금보험금*/    ');
               Sql.Add('  		A.YMVAC		,	/*년월차*/            ');
               Sql.Add('  		A.B_OTH_PY	,	/*상여금*/            ');
               Sql.Add('  		A.NPEN_BON	,	/*국민연금퇴직전환금본원부담*/    ');
               Sql.Add('  		A.NPEN_PA		,    /*국민연금퇴직전환금파견지부담*/  ');
               Sql.Add('  		A.MEAL_SPRT_RET,	/*급식비환입*/         ');
               Sql.Add('  		A.TRAF_SPRT_RET,	/*교통비환입*/         ');
               Sql.Add('  		A.NOREST_RET	,	/*월차수당환입*/       ');
               Sql.Add('  		A.CAREINS_MN	,	/*의료보험료*/         ');
               Sql.Add('  		A.PY_RET		,	/*급여환입*/           ');
               Sql.Add('  		A.TAX_RET		,	/*세액공제(환입)*/     ');
               Sql.Add('  		A.CREDIT_ATTMONY,	/*채권압류금*/         ');
               Sql.Add('  		A.HOLI_PY		,	/*휴일수당-별도지급*/  ');
               Sql.Add('  		A.OT_PY		,	/*시간외수당-별도지급*/');
               Sql.Add('  		A.NGT_PY		,	/*야근수당-별도지급*/  ');
               Sql.Add('  		A.NORMAL_SAL	,	/*통상임금*/           ');
               Sql.Add('  		CONVERT(CHAR(8),GETDATE(),112),            ');
               Sql.Add('  		:EDIT_ID                                ');
               Sql.Add('  	  FROM                                          ');
               Sql.Add('  	  	( /* 대표개인번호의 퇴직내역 읽어오기 */   ');
               Sql.Add('  	  	  SELECT *  FROM GBRETIRT                  ');
               Sql.Add('  		  WHERE ID   = :ID_IN1                     ');
               Sql.Add('  		    AND ADJMT_DT = :ADJMT_DT_IN ) A,       ');
               Sql.Add('  		(/* 기본정보 읽어오기 */                   ');
               Sql.Add('  		  SELECT * FROM   GBSALBCT                 ');
               Sql.Add('  		   WHERE ID  = :ID_IN2 ) B                 ');
               Parameters.ParamByName('EDIT_ID').Value      :=  m_pEDIT_ID;
               Parameters.ParamByName('ID_IN1').Value       :=  m_pID_IN1;
               Parameters.ParamByName('ADJMT_DT_IN').Value  :=  m_pIADJMT_DT_IN;
               Parameters.ParamByName('ID_IN2').Value       :=  m_pID_IN2;
               ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;


//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 퇴직금세부내역테이블에 추가한다.                    |
//#|                        전공의 퇴직자 일괄 입력에서 사용                    |
//#|      Relational Table: GBRETDTT                                            |
//#+----------------------------------------------------------------------------+
Function GBRETDTT6170_I1(m_pEDIT_ID   ,
                         m_pID_IN1    ,
                         m_pIADJMT_DT_IN  ,
                         m_pID_IN2    : Variant ) : integer;
begin
  Result := 0;
  Query1 := TADOQuery.Create(Application);
  Query1.Connection := GADMCOS.ADOConn;
  with Query1 do begin
     Try
               Sql.Clear;
               Sql.Add('  INSERT INTO GBRETDTT    ');
               Sql.Add('  SELECT                                      ');
               Sql.Add('  		B.ID		,	/*개인번호*/        ');
               Sql.Add('  		A.RET_DT	,	/*퇴직일자*/        ');
               Sql.Add('  		A.ADJMT_DT,	/*작업일자*/        ');
               Sql.Add('  		A.PY_YM	,	/*급여지급년월*/    ');
               Sql.Add('  		A.BASIC_PY,	/*기본급여*/        ');
               Sql.Add('  		A.DUTY_ALW,	/*직책수당*/        ');
               Sql.Add('  		A.JOB_ALW	,	/*대우/전문수당*/   ');
               Sql.Add('  		A.TECH_ALW,	/*기술수당*/        ');
               Sql.Add('  		A.LTERM_ALW,	/*장기근속수당*/    ');
               Sql.Add('  		A.SPEC_ALW,	/*별정수당*/        ');
               Sql.Add('  		A.DNGR_ALW,	/*위험수당*/        ');
               Sql.Add('  		A.TRAF_SPRT_M,	/*교통보조비*/      ');
               Sql.Add('  		A.TRT_ALW	,	/*진료수당*/        ');
               Sql.Add('  		A.PRTRT_ALW,	/*지정진료수당*/    ');
               Sql.Add('  		A.MEAL_SPRT_M,	/*급식보조비*/      ');
               Sql.Add('  		A.LVSPRT_ALW,	/*가계보조수당*/    ');
               Sql.Add('  		A.FXMN_ALW,	/*정액수당*/        ');
               Sql.Add('  		A.HOLI_ALW,	/*휴일근무수당*/    ');
               Sql.Add('  		A.OT_ALW,	/*시간외/연구보조*/      ');
               Sql.Add('  		A.NGT_ALW,	/*야근+통양/국고*/  ');
               Sql.Add('  		A.BNS,	/*상여금*/               ');
               Sql.Add('  		A.NOREST_ALW,	/*연월차수당*/      ');
               Sql.Add('  		A.SPC_BNS	,	/*특별상여금*/      ');
               Sql.Add('  		A.PTRAIN_MN,	/*체력단련비+성과급*/  ');
               Sql.Add('  		A.ATT_ALW	,	/*정근수당*/         ');
               Sql.Add('  		A.TVAC_BON,	/*명절휴가비*/       ');
               Sql.Add('  		A.FX_EDU_S,	/*정액교육지원비*/   ');
               Sql.Add('  		A.TEXT_RSRCH,	/*교재연구비*/       ');
               Sql.Add('  		CONVERT(CHAR(8),GETDATE(),112) ,    ');
               Sql.Add('  		:EDIT_ID                            ');
               Sql.Add('  	  FROM  GBRETDTT A, GBSALBCT B           ');
               Sql.Add('  	 WHERE A.ID       = :ID_IN1              ');
               Sql.Add('  	   AND A.ADJMT_DT = :ADJMT_DT_IN         ');
               Sql.Add('  	   AND B.ID       = :ID_IN2 );           ');
               Parameters.ParamByName('EDIT_ID').Value      :=  m_pEDIT_ID;
               Parameters.ParamByName('ID_IN1').Value       :=  m_pID_IN1;
               Parameters.ParamByName('ADJMT_DT_IN').Value  :=  m_pIADJMT_DT_IN;
               Parameters.ParamByName('ID_IN2').Value       :=  m_pID_IN2;
               ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;




//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_ins_GBMOSALT2300                                |
//#|      Description     : 월별급여테이블에 1RECORD DATA를 추가한다.           |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
Function GBMOSALT2300_I1(m_p_ID,
                         m_pPY_DT,
                         m_pPY_CD,
                         m_pEDIT_ID,
                         m_pHOSPI_CLS : Variant ) : integer;
begin
  Result := 0;
  Query1 := TADOQuery.Create(Application);
  Query1.Connection := GADMCOS.ADOConn;
  with Query1 do begin
     Try
               Sql.Clear;
               Sql.Add('  INSERT INTO GBMOSALT  (  ');
               Sql.Add('  PY_DT ,PY_CD , HOSPI_CLS ,ID ,END_CLS ,JOBTYPE_CD , NM, SSN, JOBTYPE1_CD, POSRK_CD, NEW_PYSTEP,                ');
               Sql.Add('  OLD_PYSTEP, CU_DUTY_CD, COST_UNT_CD, PYSTEP_DT, IN_HOSPI_DT, ENTR_CLS_CD, OLD_ID, RINSU_CP, RINSU_NO,          ');
               Sql.Add('  RET_PEN_CP, RET_PEN_NO, PYBON_CLS, OTH_CLS, SPSE, DTAX_SPRT, SPRT, ROLD_SPRT, CRIPPLE, F_HUSEH, NO_HOUSE,      ');
               Sql.Add('  DINCM_D, SPARE_1, SPARE_2, DUTY_ALWCD, TECH_ALWCD, MNTR_ALWCD,  SPEC_ALWCD, SP_C_ALWCD, SP_P_ALWCD,            ');
               Sql.Add('  SP_E_ALWCD, AUDT_ALWCD, SEC_ALWCD, LDR_ALWCD, FXMN_ALWCD,  DNGR_ALWCD, DWOO_ALWCD, PRMT_ALWCD, OTH1_ALWCD,     ');
               Sql.Add('  OTH2_ALWCD, OTH3_ALWCD, OTH4_ALWCD, OTH5_ALWCD, UNFEE_DEDCD, DON_DEDCD, LFUND_DEDCD, ASCN_DEDCD, HAMSU_DEDCD,  ');
               Sql.Add('  PARKI_DEDCD, BNKLN_DEDCD, TENI_DEDCD, DOCT_DEDCD, IMMI_DEDCD, OTH1_DEDCD, OTH2_DEDCD, OTH3_DEDCD, OTH4_DEDCD,  ');
               Sql.Add('  OTH5_DEDCD, MIDDLE_CLS, HIGH_CLS, UNIV_FEE, WK_ABS_CLS, WK_CUT_CLS, WK_CUT_FDT, WK_CUT_TDT, WK_SIC_CLS,        ');
               Sql.Add('  WK_SIC_FDT,WK_SIC_TDT,WK_SUS_CLS,WK_SUS_FDT,WK_SUS_TDT,WK_EDU_CLS,WK_EDU_FDT,WK_EDU_TDT,WK_PA_CLS,WK_PA_FDT,   ');
               Sql.Add('  WK_PA_TDT,PA_PL_CLS,WK_SSP_CLS,WK_SSP_FDT,WK_SSP_TDT,WK_OTH1,WK_OTH1_FDT,WK_OTH1_TDT,WK_OTH2,WK_OTH3,OT_HOL_WK,OT_OVR_TM,OT_NGT_TM,            ');
               Sql.Add('  OT_NORMAL,OT_PTM_WTM,OT_PTM_OTM,OT_TM1,OT_TM2,OT_TM3,OT_TM4,ABS_DAYS,PYMT_HUND,PYMT_BON,DUTY_ALW,JOB_ALW,TRT_ALW,PRTRT_ALW,TECH_ALW,           ');
               Sql.Add('  MNTR_ALW,SPEC_ALW,AUDT_ALW,SEC_ALW,LDR_ALW,FXMN_ALW,LTERM_ALW,LVSPRT_ALW,MEAL_SPRT_M,TRAF_SPRT_M,FAMLY_ALW,DNGR_ALW,DWOO_ALW,OTH1_ALW,         ');
               Sql.Add('  OTH2_ALW,OTH3_ALW,OTHER_PY1,OTHER_PY2,TEEN_FEE,UNIV_SPRT,PRMT_ALW,HOLI_ALW,OT_ALW,NGT_ALW,NNGT_ALW,PTM_PTMPY,PTM_OTPY,BNS,SPC_BNS,PTRAIN_MN,   ');
               Sql.Add('  ATT_ALW,INCNTIV,NOREST_ALW,PY_GATAX,PY_TAX_D,PY_FUND_MN,PY_GATAX_C,PY_RES_TAX,BNS_GATAX,BNS_TAX_D,BNS_FUND_MN,BNS_GATAX_C,BNS_RES_TAX,JAEH_SVG,');
               Sql.Add('  WKER_SVG,RURAL_TAX,EXEMPT,TEACH_MN,TEACH_LND,NPEN_MONY,CAREINS_MN,VILBNK_RPY,UNFEE_DED,DON_DED,LFUND_DED,ASCN_DED,HAMSU_DED,PARKI_DED,         ');
               Sql.Add('  BNKLN_DED,DONAT_MONY,OTH_TENNIS,OTH_DR,OTH_INLAB,OTH_D_MN1,OTH_D_MN2,DEPOSIT,BOOK_MAGA,EMP_INS,INDI_INS,D_MONY_SUM,PY_T_SUM,NETINCOM,          ');
               Sql.Add('  CREDIT_FS,ONWTCH_MN,TVAC_BON,RSRCH_ALW,NT_TEACH_S,FX_EDU_S,TEXT_RSRCH,PROF_RSRCH,PROF_DENBN,TVAC_WKALW,SP_C_ALW,SP_P_ALW,SP_E_ALW,NORMAL_SAL,  ');
               Sql.Add('  CAREINS_NO,NPEN_GRCD,NPEN_DCSN,TEACH_NUM,PY_BNK_CD1,PY_BOOK_1,PY_BNK_CD2,PY_BOOK_2,B_RATE,EDIT_DT,EDIT_ID     )                                ');
               Sql.Add('  ( SELECT  :PY_DT,:PY_CD,:HOSPI_CLS,ID,''N'',JOBTYPE_CD,NM,SSN,JOBTYPE1_CD,POSRK_CD,NEW_PYSTEP,OLD_PYSTEP,CU_DUTY_CD,                  ');
               Sql.Add('  COST_UNT_CD,PYSTEP_DT,IN_HOSPI_DT,ENTR_CLS_CD,OLD_ID,RINSU_CP,RINSU_NO,RET_PEN_CP,RET_PEN_NO,PYBON_CLS,OTH_CLS,SPSE,DTAX_SPRT,SPRT,            ');
               Sql.Add('  ROLD_SPRT,CRIPPLE,F_HUSEH,NO_HOUSE,DINCME_D,SPARE_1,SPARE_2,DUTY_ALWCD,TECH_ALWCD,MNTR_ALWCD,SPEC_ALWCD,SP_C_ALWCD,SP_P_ALWCD,SP_E_ALWCD,      ');
               Sql.Add('  AUDT_ALWCD,SEC_ALWCD,LDR_ALWCD,FXMN_ALWCD,DNGR_ALWCD,DWOO_ALWCD,PRMT_ALWCD,OTH1_ALWCD,OTH2_ALWCD,OTH3_ALWCD,OTH4_ALWCD,OTH5_ALWCD,UNFEE_DEDCD, ');
               Sql.Add('  DON_DEDCD,LFUND_DEDCD,ASCN_DEDCD,HAMSU_DEDCD,PARKI_DEDCD,BNKLN_DEDCD,TENI_DEDCD,DOCT_DEDCD,IMMI_DEDCD,OTH1_DEDCD,OTH2_DEDCD,OTH3_DEDCD,        ');
               Sql.Add('  OTH4_DEDCD,OTH5_DEDCD,MIDDLE_CLS,HIGH_CLS,UNIV_FEE,WK_ABS_CLS,WK_CUT_CLS,WK_CUT_FDT,WK_CUT_TDT,WK_SIC_CLS,WK_SIC_FDT,WK_SIC_TDT,WK_SUS_CLS,    ');
               Sql.Add('  WK_SUS_FDT,WK_SUS_TDT,WK_EDU_CLS,WK_EDU_FDT,WK_EDU_TDT,WK_PA_CLS,WK_PA_FDT,WK_PA_TDT,PA_PL_CLS,WK_SSP_CLS,WK_SSP_FDT,WK_SSP_TDT,WK_OTH1,       ');
               Sql.Add('  WK_OTH1_FDT,WK_OTH1_TDT,WK_OTH2,WK_OTH3,OT_HOL_WK,OT_OVR_TM,OT_NGT_TM,OT_NORMAL,OT_PTM_WTM,OT_PTM_OTM,OT_TM1,OT_TM2,OT_TM3,OT_TM4,ABS_DAYS,    ');
               Sql.Add('  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,             ');
               Sql.Add('  0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,CAREINS_NO,NPEN_GRCD,NPEN_DCSN,TEACH_NUM,PY_BNK_CD1,PY_BOOK_1,PY_BNK_CD2,              ');
               Sql.Add('  PY_BOOK_2,B_RATE,CONVERT(CHAR(8),GETDATE(),112),:EDIT_ID, 0,0,0,0,0,0,0,0,0,0  FROM GBSALBCT  ');
               Sql.Add('  WHERE ID = :ID   )   ');
               Parameters.ParamByName('ID').Value           :=  m_p_ID;
               Parameters.ParamByName('PY_DT').Value        :=  m_pPY_DT;
               Parameters.ParamByName('PY_CD').Value        :=  m_pPY_CD;
               Parameters.ParamByName('EDIT_ID').Value      :=  m_pEDIT_ID;
               Parameters.ParamByName('HOSPI_CLS').Value    :=  m_pHOSPI_CLS;
               ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    pub_ErrMsg := E.Message;
                    Close; Free;
           end;
     end;
  end;
end;


Function FAllTableFieldInsertQuery_I(AQuery : TADOQuery ; m_sTableName : String ) : String;
var  iCount : integer;
     Sql_String,nValue : String;
     FildName: String;
     FieldString_List,FieldType_List : TStringList;
begin
     Sql_String := '';
     FieldString_List := TStringList.Create;
     FieldType_List := TStringList.Create;
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add(' SELECT * FROM ' + m_sTableName );
          Open;
          for iCount := 0 to Query1.FieldCount - 1 do begin
            FildName := Query1.FieldList.Fields[iCount].DisplayName;
            if (AQuery.Fields.FindField(FildName) <> Nil) then begin
               if Query1.Fields.Fields[iCount].DataType = ftString then
                    FieldType_List.Add('S')
               else  if Query1.Fields.Fields[iCount].DataType = ftFloat then
                    FieldType_List.Add('N')
               else  if Query1.Fields.Fields[iCount].DataType = ftInteger then
                    FieldType_List.Add('I')
               else
                    FieldType_List.Add('I');
               FieldString_List.Add(Query1.FieldList.Fields[iCount].DisplayName);
            end;
          end;
     end;
     with Query1 do
     begin
          Try
               Sql.Clear;
               Sql.Add(' INSERT INTO ' + m_sTableName + ' ( ');
               for iCount := 0 to FieldString_List.Count - 1 do
               begin
                         Sql_String := '';
                         if iCount <> 0 then
                              Sql_String := SQl_String + ' , ' + FieldString_List.Strings[iCount]
                         else
                              Sql_String := SQl_String + '   ' + FieldString_List.Strings[iCount];
                         Sql.Add(Sql_String);
               end;
               Sql.Add(' )  VALUES  (  ');
               for iCount := 0 to FieldString_List.Count - 1 do
               begin
                         Sql_String := '';
                         if FieldType_List.Strings[iCount] = 'S' then
                         begin
                              if iCount <> 0 then
                                   Sql_String := SQl_String + ', RTRIM(' + '''' + Trim(AQuery.Fields.FieldByName(FieldString_List.Strings[iCount]).AsString) + '''' + ')'
                              else
                                   Sql_String := SQl_String + 'RTRIM(' + '''' + Trim(AQuery.Fields.FieldByName(FieldString_List.Strings[iCount]).AsString) + '''' + ')';
                         end
                         else //if AQuery.Fields.Fields[iCount].DataType = ftFloat then
                         begin
                              if Trim(AQuery.FieldByName(FieldString_List.Strings[iCount]).AsString) <> '' then
                                   nValue := Trim(AQuery.FieldByName(FieldString_List.Strings[iCount]).AsString)
                              else
                                   nValue := '0';
                              if iCount <> 0 then
                                   Sql_String := SQl_String  + ', ' + nValue
                              else
                                   Sql_String := SQl_String  + ' ' + nValue
                         end;
                         Sql.Add(Sql_String);
               end;
               Sql.Add(' ) ' );
               //showmessage(Sql.Text);
               ExecSql;
               //MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
               FieldString_List.Free;
               FieldType_List.Free;
               Sql_String := Sql.Text;
               Close; Free;
               //Result := Sql_String;
               Result := 'OK';
          Except
           on E: Exception  do begin
                    pub_ErrMsg := E.Message;
                    //MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
                    Sql_String := Sql.Text;
                    Close; Free;
                    FieldString_List.Free;
                    FieldType_List.Free;
                    Result := Sql_String;
                    //Result := 'Faile';
           end;
          end;
     end;
end;




Function FAllTableFieldUpdateQuery_I(AQuery : TADOQuery ; m_sTableName : String ) : String;
var  i,j : integer;
     Sql_Text,nValue,index_String : String;
     Index_StringList,FieldString_List,FieldType_List : TStringList;
begin
     Sql_Text := '';
     //// 인덱스필드를 가져온다.
     Index_StringList := TStringList.Create;
     FieldString_List := TStringList.Create;
     FieldType_List := TStringList.Create;
     Table1 := TADOTable.Create(Application);
     Table1.Connection := GADMCOS.ADOConn;
     Table1.TableName := m_sTableName;
     Table1.Open;
     for i := 0 to Table1.IndexDefs.Count - 1 do
     begin
          index_String := index_String + Table1.IndexDefs.Items[i].Fields + ';';
     end;
     Split(index_String, ';', Index_StringList);

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add(' SELECT * FROM ' + m_sTableName );
          Open;
          for i := 0 to Query1.FieldCount - 1 do
          begin
               if Query1.Fields.Fields[i].DataType = ftString then
                    FieldType_List.Add('S')
               else  if Query1.Fields.Fields[iCount].DataType = ftFloat then
                    FieldType_List.Add('N')
               else  if Query1.Fields.Fields[iCount].DataType = ftInteger then
                    FieldType_List.Add('I')
               else  
                    FieldType_List.Add('I');
               FieldString_List.Add(Query1.FieldList.Fields[i].DisplayName);
          end;
     end;

     With Query1 do
     begin
          Try
               Sql.Clear;
               j := 0;
               Sql.Add('  UPDATE ' + m_sTableName + ' SET  ');
               for i := 0 to AQuery.FieldCount - 1 do
               begin
                    if FieldString_List.IndexOf(AQuery.Fields.Fields[i].FieldName) <> -1 then
                    begin
                         Sql_Text := '';
                         if Index_StringList.IndexOf(AQuery.Fields.Fields[i].FieldName) < 0 then
                         begin
                              if AQuery.Fields.Fields[i].FieldKind = fkData then
                              begin
                                   if AQuery.Fields.Fields[i].DataType = ftString  then
                                   begin
                                        if (i <> 1) and ( j <> 0 ) then
                                             Sql_Text := Sql_Text + ' ,' + AQuery.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + Trim(AQuery.Fields.Fields[i].AsString) + '''' +  ')'
                                        else
                                             Sql_Text := Sql_Text + '  ' + AQuery.Fields.Fields[i].FieldName +  ' =  RTRIM(' + '''' + Trim(AQuery.Fields.Fields[i].AsString)  + '''' +  ') ';
                                        INC(j);
                                   end
                                   else
                                   begin
                                        if Trim(AQuery.Fields.Fields[i].AsString) = '' then
                                             nValue := '0'
                                        else
                                             nValue := Trim(AQuery.Fields.Fields[i].AsString);
                                        if (i <> 1) and ( j <> 0 ) then
                                             Sql_Text := Sql_Text + ' ,' + Trim(AQuery.Fields.Fields[i].FieldName) +  ' =  ' + Trim(nValue)
                                        else
                                             Sql_Text := Sql_Text + '  ' + Trim(AQuery.Fields.Fields[i].FieldName) +  ' =  ' + Trim(nValue);
                                        INC(j);
                                   end;
                                   Sql.Add(Sql_Text);
                              end;
                         end;
                    end;
               end;
               Sql.Add('WHERE 1  =  1');
               Sql_Text := '';
               For i := 0 to   Index_StringList.Count - 1 do
               begin
                    if  FieldType_List.Strings[FieldString_List.IndexOf(Index_StringList.Strings[i])] = 'S' then
                         Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + '''' + Trim(AQuery.FieldByName(Index_StringList.Strings[i]).AsString) + ''''
                    else
                         Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + Trim(AQuery.FieldByname(Index_StringList.Strings[i]).AsString);
               end;
               Sql.Add(Sql_Text);
               ExecSql;
               //MessageDlg('저장되었습니다 !', mtInformation, [mbOk], 0);
               Index_StringList.Free;
               FieldString_List.Free;
               FieldType_List.Free;
               Table1.Free;
               Close; Free;
               Result := 'OK';
          Except
           on E: Exception  do begin
                    pub_ErrMsg := E.Message;
                    //MessageDlg('저장되지않았습니다. !', mtInformation, [mbOk], 0);
                    Close; Free;
                    Index_StringList.Free;
                    FieldString_List.Free;
                    FieldType_List.Free;
                    Table1.Free;
                    //Result := Sql.Text;
                    Result := 'Faile';
           end;
          end;
     end;
end;





Function FAllTableFieldDeleteQuery_I(AQuery : TADOQuery ; m_sTableName : String ) : String;
var  i : integer;
     Sql_Text,index_String : String;
     Index_StringList,FieldString_List,FieldType_List : TStringList;
begin
     Sql_Text := '';
     //// 인덱스필드를 가져온다.
     Index_StringList := TStringList.Create;
     FieldString_List := TStringList.Create;
     FieldType_List := TStringList.Create;
     Table1 := TADOTable.Create(Application);
     Table1.Connection := GADMCOS.ADOConn;
     Table1.TableName := m_sTableName;
     Table1.Open;
     for i := 0 to Table1.IndexDefs.Count - 1 do
     begin
          index_String := index_String + Table1.IndexDefs.Items[i].Fields + ';';
     end;
     Split(index_String, ';', Index_StringList);

     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     with Query1 do
     begin
          Sql.Clear;
          Sql.Add(' SELECT * FROM ' + m_sTableName );
          Open;
          for i := 0 to Query1.FieldCount - 1 do
          begin
               if Query1.Fields.Fields[i].DataType = ftString then
                    FieldType_List.Add('S')
               else
                    FieldType_List.Add('N');
               FieldString_List.Add(Query1.FieldList.Fields[i].DisplayName);
          end;
     end;
     

     With Query1 do
     begin
          Try
               Sql.Clear;
               Sql.Add('  DELETE FROM ' + m_sTableName + ' ');
               Sql.Add('WHERE 1  =  1');
               Sql_Text := '';
               For i := 0 to   Index_StringList.Count - 1 do
               begin
                    if  FieldType_List.Strings[FieldString_List.IndexOf(Index_StringList.Strings[i])] = 'S' then
                         Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + '''' + Trim(AQuery.FieldByName(Index_StringList.Strings[i]).AsString) + ''''
                    else
                         Sql_Text := Sql_Text + ' AND ' + Index_StringList.Strings[i] + '  =   ' + Trim(AQuery.FieldByname(Index_StringList.Strings[i]).AsString);
               end;
               Sql.Add(Sql_Text);
               ExecSql;
               //MessageDlg('삭제되었습니다 !', mtInformation, [mbOk], 0);
               Index_StringList.Free;
               FieldString_List.Free;
               FieldType_List.Free;
               Table1.Free;
               Close; Free;
               Result := 'OK';
          Except
           on E: Exception  do begin
                    pub_ErrMsg := E.Message;
                    //MessageDlg('삭제되지않았습니다. !', mtInformation, [mbOk], 0);
                    Close; Free;
                    Index_StringList.Free;
                    FieldString_List.Free;
                    FieldType_List.Free;
                    Table1.Free;
                    Result := 'Faile';
           end;
          end;
     end;
end;



procedure Split(S, Delimiter: string; Strings: TStrings);
var
  Token: string;
  iPos: integer;
begin
  iPos := Pos(Delimiter, S);
  while iPos > 0 do
  begin
    Token := Copy(S, 1, iPos-1);
    Strings.Add(Token);
    Delete(S, 1, iPos);
    iPos := Pos(Delimiter, S);
  end;
  if Trim(S) <> '' then
    Strings.Add(S);
end;





end.

