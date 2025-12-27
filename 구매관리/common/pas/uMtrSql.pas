unit uMtrSql;

interface

uses
  uMtrType;

  function GetDataBaseName(): String;
  function GetDeptName(DeptCode: string): string;
  function GetWorkDept(const userid: string; var dept: String): string;

  function GetCurrentDateTime(): TDateTime;
  function GetNextSEQ(const CLS, DEPT, YR: string): Integer;
  function GetNextTrSEQ(const cls, dept, date: string): Integer;
  function GetHospI(const dept: string): String;
  procedure MgtDeptInitialize();

  function GetBudReminidedMoney(const dept, acct: String; contdte: TDateTime; var budmon: Double): Boolean;
  function GEBRCMST_BUD(const CLS, DEPT_CD, YR: string; const SEQ: Integer): String;
  function GECDCMNT_BUD(const CLS, DEPT_CD, YR: string; const SEQ: Integer): String;

  function gevndift_s00(const vendor_cd: String): String;
  function gemtcdit_s00(const cls, mtrcd, subcd: String; const mtr: PMtrDetail): LongInt;
  function gemtcdit_i00(const mtr: PMtrDetail): LongInt;
  function gemtcdit_u00(const mtr: PMtrDetail): LongInt;


implementation


uses
  SysUtils, Math, StrUtils
, DBT1, uDM
, DebugPrint, uLoggerConst, uLogger;

function GetDataBaseName(): String;
const
  query = 'SELECT @@SERVERNAME';
begin
  Result := '';
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query;
  DM.syb.Open;
  Result := DM.syb.Fields[0].AsString;
  if DM.syb.Active then DM.syb.Close();
end;

function GetDeptName(DeptCode: string): string;
const
  query = 'SELECT DEPT_NM FROM CCDEPART WHERE DEPT_CD = :DEPTCD';
begin
  Result := '';
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query;
  DM.syb.ParamByName('DEPTCD'           ).AsString    := DeptCode;
  DM.syb.Open;
  if (Not (DM.syb.Eof)) then Result := DM.syb.Fields[0].AsString;
  if DM.syb.Active then DM.syb.Close();
end;

function GetWorkDept(const userid: string; var dept: String): string;
const
  query = 'SELECT DEPT_CD, COST_UNT_CD FROM GAINSAMT WHERE ID = :ID';
begin
  Result := '';
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query;
  DM.syb.ParamByName('ID'           ).AsString    := userid;
  DM.syb.Open;
  if (Not (DM.syb.Eof)) then begin
    dept   := DM.syb.Fields[0].AsString;
    Result := DM.syb.Fields[1].AsString;
  end;
  if DM.syb.Active then DM.syb.Close();
end;

function GetCurrentDateTime(): TDateTime;
const
  query =
      'SELECT GetDate() cur';
begin
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query;
  DM.syb.Open;
  Result := DM.syb.Fields[0].AsDateTime;
  if DM.syb.Active then DM.syb.Close();
end;

function GetNextSEQ(const CLS, DEPT, YR: string): Integer;
const
  query_00 =
      'DECLARE @NEXTSEQ INTEGER'                                                + CRLF
    + 'SELECT @NEXTSEQ = ISNULL(MAX(SEQ), 0) + 1'                               + CRLF
    + ' FROM GESSSNMT'                                                          + CRLF
    + ' WHERE SLP_CLS = :SLP_CLS'                                               + CRLF
    + '   AND DEPT_CD = :DEPT_CD'                                               + CRLF
    + '   AND YR      = :YR'                                                    + CRLF
    + 'IF @NEXTSEQ = 1 BEGIN'                                                   + CRLF
    + ' INSERT INTO GESSSNMT('                                                  + CRLF
    + '    SLP_CLS, DEPT_CD, YR, SEQ)'                                          + CRLF
    + ' VALUES(:SLP_CLS, :DEPT_CD, :YR, @NEXTSEQ)'                              + CRLF
    + 'END ELSE BEGIN'                                                          + CRLF
    + ' UPDATE GESSSNMT SET SEQ = @NEXTSEQ'                                     + CRLF
    + ' WHERE SLP_CLS = :SLP_CLS'                                               + CRLF
    + '   AND DEPT_CD = :DEPT_CD'                                               + CRLF
    + '   AND YR      = :YR'                                                    + CRLF
    + 'END'                                                                     + CRLF
    + 'SELECT @NEXTSEQ NEXTSEQ';
begin
  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text := query_00;
  DM.syb.ParamByName('SLP_CLS'        ).AsString := CLS;
  DM.syb.ParamByName('DEPT_CD'        ).AsString := DEPT;
  DM.syb.ParamByName('YR'             ).AsString := YR;
  LogWrite(TraceValue, 'SQL', 'GetNextSEQ' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open();
  Result := DM.syb.FieldByName('NEXTSEQ').AsInteger;
  DM.syb.Close;
end;

function GetNextTrSEQ(const cls, dept, date: string): Integer;
const
  query_00 =
      'DECLARE @NEXTSEQ INTEGER'                                                + CRLF
    + 'SELECT @NEXTSEQ = ISNULL(MAX(SEQ), 0) + 1'                               + CRLF
    + ' FROM GEEZTRMT'                                                          + CRLF
    + ' WHERE TR_CLS    = :TR_CLS'                                              + CRLF
    + '   AND DEPT_CD   = :DEPT_CD'                                             + CRLF
    + '   AND USER_DATE = :USER_DATE'                                           + CRLF
    + 'IF @NEXTSEQ = 1 BEGIN'                                                   + CRLF
    + ' INSERT INTO GEEZTRMT('                                                  + CRLF
    + '    TR_CLS, DEPT_CD, USER_DATE, SEQ)'                                    + CRLF
    + ' VALUES(:TR_CLS, :DEPT_CD, :USER_DATE, @NEXTSEQ)'                        + CRLF
    + 'END ELSE BEGIN'                                                          + CRLF
    + ' UPDATE GEEZTRMT SET SEQ = @NEXTSEQ'                                     + CRLF
    + ' WHERE TR_CLS    = :TR_CLS'                                              + CRLF
    + '   AND DEPT_CD   = :DEPT_CD'                                             + CRLF
    + '   AND USER_DATE = :USER_DATE'                                           + CRLF
    + 'END'                                                                     + CRLF
    + 'SELECT @NEXTSEQ NEXTSEQ';
begin
  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text := query_00;
  DM.syb.ParamByName('TR_CLS'         ).AsString := CLS;
  DM.syb.ParamByName('DEPT_CD'        ).AsString := DEPT;
  DM.syb.ParamByName('USER_DATE'      ).AsString := date;
  LogWrite(TraceValue, 'SQL', 'GetNextTrSEQ' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open();
  Result := DM.syb.FieldByName('NEXTSEQ').AsInteger;
  DM.syb.Close;
end;

function GetHospI(const dept: string): String;
const
  query_00 =
      'SELECT HSP_CLS'                                                          + CRLF
    + ' FROM CCDEPART'                                                          + CRLF
    + ' WHERE DEPT_CD = :DEPT_CD';
begin
  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text := query_00;
  DM.syb.ParamByName('DEPT_CD'        ).AsString := dept;
  LogWrite(TraceValue, 'SQL', 'GetHostID' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open();
  if DM.syb.Eof then Result := '1' else
  Result := DM.syb.FieldByName('HSP_CLS').AsString;
  DM.syb.Close;
end;

procedure MgtDeptInitialize();
const
  query =
      'SELECT DISTINCT  A.MGT_DEPT_CD,  B.DEPT_NM'
    + ' FROM GEMGTACT A JOIN CCDEPART B ON A.MGT_DEPT_CD = B.DEPT_CD'
    + ' WHERE A.ASSET_CLS = ''1'''
    + ' ORDER BY B.DEPT_NM';
var
  idx: Integer;
begin
  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text     := query;
  LogWrite(TraceValue, 'SQL', 'MgtDeptInitialize' + CRLF + SQLDebug(DM.syb));

  DM.syb.Open(); DM.syb.FetchAll;
  idx := 0;
  SetLength(MgtDepts, DM.syb.RecordCount);
  while not DM.syb.Eof do begin
    MgtDepts[idx].code  := DM.syb.FieldByName('MGT_DEPT_CD'      ).AsString;
    MgtDepts[idx].name  := DM.syb.FieldByName('DEPT_NM'          ).AsString;
    Inc(idx);
    DM.syb.Next;
  end;
  if DM.syb.Active then DM.syb.Close;
end;

function GetMgtDeptList(var list: ADeptList): LongInt;
const
  query =
      'SELECT DISTINCT  A.MGT_DEPT_CD,  B.DEPT_NM'
    + ' FROM GEMGTACT A JOIN CCDEPART B ON A.MGT_DEPT_CD = B.DEPT_CD'
    + ' WHERE A.ASSET_CLS = ''1'''
    + ' ORDER BY B.DEPT_NM';
begin
  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text     := query;
  LogWrite(TraceValue, 'TGE1101S1', 'InitMgtDepts' + CRLF + SQLDebug(DM.syb));

  DM.syb.Open(); DM.syb.FetchAll;
  Result := 0;
  SetLength(list, DM.syb.RecordCount);
  while not DM.syb.Eof do begin
    list[Result].code  := DM.syb.FieldByName('MGT_DEPT_CD'      ).AsString;
    list[Result].name  := DM.syb.FieldByName('DEPT_NM'          ).AsString;
    DM.syb.Next;
  end;
  if DM.syb.Active then DM.syb.Close;
end;


// 예산 배정잔액을 조회한다.
function GetBudReminidedMoney(const dept, acct: String; contdte: TDateTime; var budmon: Double): Boolean;
const
  query_s00 =
       'SELECT a.COST_UNT, a.ACCT_CD'
     + '     , SUM(ISNULL(a.BASE_BUD, 0) + ISNULL(a.ADD_BUD, 0) + ISNULL(a.TRANS_BUD, 0) - ISNULL(a.ESTI_MONY, 0)) BUD_Money'
     + ' FROM GCBGEXTT a'
     + ' WHERE a.FIS_YR = :FIS_YR AND a.COST_UNT = :COST_UNT'
     + '   AND a.BUD_CD = ''3''   AND a.ACCT_CD = :ACCT_CD'
     + '   AND a.FIS_MONTH >= ''01'' and a.FIS_MONTH < ''13'''
     + '   AND a.BUD_SEQNO = 1'
     + '   AND DATEPART(QUARTER, a.FIS_YR + ''.'' + a.FIS_MONTH + ''.01'') = DATEPART(QUARTER, :CONDTE)'
     + ' GROUP BY a.ACCT_CD, a.COST_UNT';
begin
  Result := False;

  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query_s00;
  DM.syb.ParamByName('FIS_YR'        ).AsString        := FormatDateTime('YYYY', contdte);
  DM.syb.ParamByName('COST_UNT'      ).AsString        := dept;
  DM.syb.ParamByName('ACCT_CD'       ).AsString        := acct;
  DM.syb.ParamByName('CONDTE'        ).AsString        := FormatDateTime('YYYY.MM.DD', contdte);
  LogWrite(TraceValue, 'MtrSql', 'GetBudReminidedMoney' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open; DM.syb.FetchAll();
  if Not (DM.syb.Eof) then begin
    Result      := True;
    budmon      := DM.syb.FieldByName('BUD_Money'     ).AsFloat;
    //Result    := DM.syb.FieldByName('VENDOR_NM'         ).AsString;
  end;
  if DM.syb.Active then DM.syb.Close;
end;

(*------------------------------------------------------------------------------------------------------
  구매요구 공통테이블을 예산합의여부 update---2004-07-14
  구매예산인 계정들만으로 구성된것은 자체 관리부서에서 예산통제를 하므로 예산합의 한것으로 설정해줘야 함.
  --2005-01-05
  단가계약은 예산합의번호 없이 예산합의여부만 한걸로 수정
  일반계약은 예산합의번호를 채번해서 예산합의한걸로 수정
 ------------------------------------------------------------------------------------------------------*)
function GEBRCMST_BUD(const CLS, DEPT_CD, YR: string; const SEQ: Integer): String;
const
  query_s00 =
      'SELECT a.BUY_CLS, a.DEPT_CD, a.YR, a.SEQ'
    + '     , a.BUD_AGRE_NO, a.BUY_REQ_CLS, Convert(DateTime, a.DTE) DTE'
    + '     , sum(CASE c.BUD_CD WHEN ''3'' THEN 0 ELSE 0 END) BUD_YN'
    + ' FROM GEBRCMST a JOIN GEBRDEST b'
    + '   ON a.BUY_CLS = b.BUY_CLS AND a.DEPT_CD = b.DEPT_CD'
    + '  AND a.YR = b.YR AND a.SEQ = b.SEQ      JOIN GCCACCTT c'
    + '   ON b.ACCT_CD = c.ACCT_CD'
    + ' WHERE  a.BUY_CLS = :BUY_CLS And a.DEPT_CD = :DEPT_CD'                                 + CRLF
    + '   And  a.YR = :YR And a.SEQ = :SEQ'
    + ' GROUP BY a.BUY_CLS, a.DEPT_CD, a.YR, a.SEQ'
    + '        , a.BUD_AGRE_NO, a.BUY_REQ_CLS, Convert(DateTime, a.DTE)';

  query_u00 =
      'UPDATE GEBRCMST SET'
    + '     BUD_AGRE_YN = ''Y'' , BUD_AGRE_NO = rTrim(:BUD_AGRE_NO)'            + CRLF
    + ' WHERE  BUY_CLS = :BUY_CLS And DEPT_CD = :DEPT_CD'                       + CRLF
    + '   And  YR = :YR And SEQ = :SEQ';

  query_s10 =
      'SELECT ISNULL(MAX(AGRENO),0)+1 FROM GCBGAGRT'
    + ' WHERE BUD_DTE = :BUD_DTE';
var
  IsSelfBud: Boolean;
  AGRE_NO, REQ_CLS: String;
  DTE: TDateTime;
begin
  Result := '';

  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text := query_s00;
  DM.syb.ParamByName('BUY_CLS'      ).AsString   := CLS;
  DM.syb.ParamByName('DEPT_CD'      ).AsString   := DEPT_CD;
  DM.syb.ParamByName('YR'           ).AsString   := YR;
  DM.syb.ParamByName('SEQ'          ).AsInteger  := SEQ;
  LogWrite(TraceValue, 'SQL', 'GEBRCMST_BUD : query_s00' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open; DM.syb.FetchAll();
  if (DM.syb.Eof) then begin
  end;
  IsSelfBud := DM.syb.FieldByName('BUD_YN'          ).AsInteger = 0;
  AGRE_NO   := DM.syb.FieldByName('BUD_AGRE_NO'     ).AsString;
  REQ_CLS   := DM.syb.FieldByName('BUY_REQ_CLS'     ).AsString;
  DTE       := DM.syb.FieldByName('DTE'             ).AsDateTime;
  DM.syb.Close;

  if (AGRE_NO = '') then begin
    //자체통제예산 집행액 반영 합의번호 채번  
    DM.syb.SQL.Text := query_s10;
    DM.syb.ParamByName('BUD_DTE'      ).AsString   := FormatDateTime('yyyymmdd', DTE);
    LogWrite(TraceValue, 'SQL', 'GEBRCMST_BUD : query_s10' + CRLF + SQLDebug(DM.syb));
    DM.syb.Open; DM.syb.FetchAll();
    AGRE_NO := FormatDateTime('yyyymmdd', DTE) + FormatFloat('0000', DM.syb.Fields[0].AsInteger);
    DM.syb.Close;
  end;
  DM.syb.SQL.Text := query_u00;
  DM.syb.ParamByName('BUY_CLS'      ).AsString   := CLS;
  DM.syb.ParamByName('DEPT_CD'      ).AsString   := DEPT_CD;
  DM.syb.ParamByName('YR'           ).AsString   := YR;
  DM.syb.ParamByName('SEQ'          ).AsInteger  := SEQ;
  DM.syb.ParamByName('BUD_AGRE_NO'  ).AsString   := AGRE_NO;
  DM.syb.ExecSQL();
  Result := AGRE_NO;
end;

function GECDCMNT_BUD(const CLS, DEPT_CD, YR: string; const SEQ: Integer): String;
const
  query_s00 =
      'SELECT a.CONT_SEND_CD, a.DEPT_CD, a.YR, a.SEQ'                                          + CRLF
    + '     , a.BUD_AGRE_NO, Convert(DateTime, a.CONT_SDTE) DTE'                               + CRLF
    + '     , sum(CASE c.BUD_CD WHEN ''3'' THEN 0 ELSE 0 END) BUD_YN'                          + CRLF
    + ' FROM GECDCMNT a JOIN GECDDETT b'                                                       + CRLF
    + '   ON a.CONT_SEND_CD = b.CONT_SEND_CD AND a.DEPT_CD = b.DEPT_CD'                        + CRLF
    + '  AND a.YR = b.YR AND a.SEQ = b.SEQ      JOIN GCCACCTT c'                               + CRLF
    + '   ON b.ACCT_CD = c.ACCT_CD'                                                            + CRLF
    + ' WHERE  a.CONT_SEND_CD = :CLS And a.DEPT_CD = :DEPT_CD'                                 + CRLF
    + '   And  a.YR = :YR And a.SEQ = :SEQ'                                                    + CRLF
    + ' GROUP BY a.CONT_SEND_CD, a.DEPT_CD, a.YR, a.SEQ'                                       + CRLF
    + '        , a.BUD_AGRE_NO, Convert(DateTime, a.CONT_SDTE)';

  query_i00 =
      'INSERT INTO GCBGAGRT(BUD_DTE, BUD_SEQ, FIS_YR, HOSPI, COST_UNT'                         + CRLF
    + '          , BUD_CD, ACCT_CD, BUD_SEQNO, FIS_MONTH, BUY_REQ_NO'                          + CRLF
    + '          , LINE_NO, REGDTE, REG_USR, BUD_REQ_NO'                                       + CRLF
    + '          , ROWNO, ESTI_MONY, USED_MONY, AGRENO'                                        + CRLF
    + '          , TITLE, VENDOR, AGRE_STEP, BUY_CLS)'                                         + CRLF
    + ' SELECT substring(:AGRE_NO, 1, 8), 3, substring(:AGRE_NO, 1, 4), d.HSP_CLS, a.DEPT_CD'  + CRLF
//    + '      , c.BUD_CD, b.ACCT_CD, 1, SubString(:AGRE_NO, 5, 2), rTrim(:AGRE_NO)'             + CRLF
//   + '      , a.LINE_NO, Convert(Varchar(8), GetDate(), 112), :USERID, rTrim(:AGRE_NO)'       + CRLF
    + '      , c.BUD_CD, b.ACCT_CD, 1, SubString(:AGRE_NO, 5, 2), rTrim(:BUD_REQ_NO)'             + CRLF
    + '      , a.LINE_NO, Convert(Varchar(8), GetDate(), 112), :USERID, rTrim(:BUD_REQ_NO)'       + CRLF
    + '      , a.LINE_NO, a.MONY, 0, Convert(int, SubString(:AGRE_NO, 9, 4))'                  + CRLF
    + '      , SubString(b.MTR_NM_KOR, 1, 50), NULL, ''3'', ''2'''                             + CRLF
    + ' FROM GECDDETT a JOIN GEMTCDIT b'                                                       + CRLF
    + '   ON a.ASSET_CLS = b.ASSET_CLS AND a.MTR_CD = b.MTR_CD AND a.MTR_SUBCD = b.MTR_SUBCD'  + CRLF
    + '                     JOIN (SELECT ACCT_CD , BUD_CD, BUD_ACCT_CD'                        + CRLF
    + '                             FROM GCCACCTT'                                             + CRLF
    + '                            WHERE BUD_AGRE_YN = ''Y'' or BUD_CD = ''3'') c'             + CRLF
    + '   ON b.ACCT_CD       = c.ACCT_CD   LEFT JOIN CCDEPART d'                                                   + CRLF
    + '   ON d.DEPT_CD       = a.DEPT_CD'                                                                          + CRLF
    + ' WHERE a.CONT_SEND_CD  = :CLS'                                                                              + CRLF
    + '   AND a.DEPT_CD       = :DEPT_CD'                                                                          + CRLF
    + '   AND a.YR            = :YR'                                                                               + CRLF
    + '   AND a.SEQ           = :SEQ';

  query_s10 =
      'SELECT ISNULL(MAX(AGRENO), 0)+1 FROM GCBGAGRT'
    + ' WHERE BUD_DTE = :BUD_DTE';

  query_u00 =
      'UPDATE GECDCMNT SET'
    + '     BUD_AGRE_YN = ''Y'' , BUD_AGRE_NO = rTrim(:BUD_AGRE_NO)'            + CRLF
    + ' WHERE  CONT_SEND_CD = :CLS And DEPT_CD = :DEPT_CD'                      + CRLF
    + '   And  YR = :YR And SEQ = :SEQ';
var
  IsSelfBud: Boolean;
  AGRE_NO, REQ_CLS,BUD_REQ_NO: String;
  DTE: TDateTime;
begin
  Result := '';

  if DM.syb.Active then DM.syb.Close;
  DM.syb.SQL.Text := query_s00;
  DM.syb.ParamByName('CLS'          ).AsString   := CLS;
  DM.syb.ParamByName('DEPT_CD'      ).AsString   := DEPT_CD;
  DM.syb.ParamByName('YR'           ).AsString   := YR;
  DM.syb.ParamByName('SEQ'          ).AsInteger  := SEQ;

  LogWrite(TraceValue, 'SQL', 'GECDCMNT_BUD : query_s00' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open; DM.syb.FetchAll();
  if (DM.syb.Eof) then begin
  end;
  IsSelfBud := DM.syb.FieldByName('BUD_YN'          ).AsInteger = 0;
  AGRE_NO   := DM.syb.FieldByName('BUD_AGRE_NO'     ).AsString;
  //REQ_CLS   := DM.syb.FieldByName('BUY_REQ_CLS'     ).AsString;
  DTE       := DM.syb.FieldByName('DTE'             ).AsDateTime;

 //2013.12.09 예산합의번호
 BUD_REQ_NO := CLS+ DEPT_CD+' '+ DM.syb.FieldByName('YR').AsString+FormatFloat('00000', DM.syb.FieldByName('SEQ').AsInteger);


  DM.syb.Close;

  if (AGRE_NO = '') then begin
    //자체통제예산 집행액 반영 합의번호 채번
    DM.syb.SQL.Text := query_s10;
    DM.syb.ParamByName('BUD_DTE'      ).AsString   := FormatDateTime('yyyymmdd', DTE);
    LogWrite(TraceValue, 'SQL', 'GEBRCMST_BUD : query_s10' + CRLF + SQLDebug(DM.syb));
    DM.syb.Open; DM.syb.FetchAll();
    AGRE_NO := FormatDateTime('yyyymmdd', DTE) + FormatFloat('0000', DM.syb.Fields[0].AsInteger);
    DM.syb.Close;
  end;
  DM.syb.SQL.Text := query_i00;
  DM.syb.ParamByName('CLS'          ).AsString   := CLS;
  DM.syb.ParamByName('DEPT_CD'      ).AsString   := DEPT_CD;
  DM.syb.ParamByName('YR'           ).AsString   := YR;
  DM.syb.ParamByName('SEQ'          ).AsInteger  := SEQ;
  DM.syb.ParamByName('AGRE_NO'      ).AsString   := AGRE_NO;
  DM.syb.ParamByName('USERID'       ).AsString   := s_UserId;
  //2013.12.09 예산합의번호
  DM.syb.ParamByName('BUD_REQ_NO'   ).AsString   := BUD_REQ_NO;

  LogWrite(TraceValue, 'MtrSql', 'GECDCMNT_BUD : query_i00' + CRLF + SQLDebug(DM.syb));
  DM.syb.ExecSQL();

  DM.syb.SQL.Text := query_u00;
  DM.syb.ParamByName('CLS'          ).AsString   := CLS;
  DM.syb.ParamByName('DEPT_CD'      ).AsString   := DEPT_CD;
  DM.syb.ParamByName('YR'           ).AsString   := YR;
  DM.syb.ParamByName('SEQ'          ).AsInteger  := SEQ;
  DM.syb.ParamByName('BUD_AGRE_NO'  ).AsString   := AGRE_NO;
  LogWrite(TraceValue, 'MtrSql', 'GECDCMNT_BUD : query_u00' + CRLF + SQLDebug(DM.syb));
  DM.syb.ExecSQL();
  Result := AGRE_NO;
end;

function gevndift_s00(const vendor_cd: String): String;
const
  query_s00 =
       'SELECT VENDOR_NM'
     + ' FROM GEVNDIFT'
     + ' WHERE VENDOR_CD = :VENDOR_CD';
begin
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query_s00;
  DM.syb.ParamByName('VENDOR_CD'        ).AsString  := vendor_cd;
  LogWrite(TraceValue, 'MtrSql', 'gevndift_s00' + CRLF + SQLDebug(DM.syb));
  DM.syb.Open; DM.syb.FetchAll();
  Result := '';
  if Not (DM.syb.Eof) then begin
    Result    := DM.syb.FieldByName('VENDOR_NM'         ).AsString;
  end;
  if DM.syb.Active then DM.syb.Close;
end;

function gemtcdit_s00(const cls, mtrcd, subcd: String; const mtr: PMtrDetail): LongInt;
const
  query_s00 =
       'SELECT a.ASSET_CLS, a.MTR_CD, a.MTR_SUBCD, a.ACCT_CD, c.ACCT_NM, MTR_NM_KOR'
     + '     , a.MGT_DEPT, a.ACCT_CD, a.MTR_NM_ENG1, a.MTR_NM_ENG2, a.SZ, a.UNT'
     + '     , a.PRC_CONT_YN, Convert(DateTime, a.LST_CONT_DTE) as LST_CONT_DTE, Convert(DateTime, a.LAST_CONT_EDTE) as LAST_CONT_EDTE'
     + '     , a.LST_PRC, a.VENDOR_CD, a.MAKER_CD'
     + '     , IsNull(rTrim(a.CASE_UNT), UNT) CASE_UNT, IsNull(a.CONV_QTY, 1) CONV_QTY'
     + '     , b.USE_UNT, IsNull(b.USE_CONV_QTY, 1) USE_CONV_QTY'
     + '     , b.PROT_STCK, b.SOME_STCK'
     + '     , a.EDI_NO, a.INS_CLS, a.FEECD, a.SUGA_DTE, a.FRM_CLS, a.DRUG_CLS'
     + '     , a.CMT'
     + ' FROM GEMTCDIT a JOIN GEMDPSRT b'
     + '   ON a.ASSET_CLS = b.ASSET_CLS AND a.MTR_CD = b.MTR_CD AND a.MTR_SUBCD = b.MTR_SUBCD'
     + '                 JOIN GCCACCTT c'
     + '   ON c.ACCT_CD = a.ACCT_CD'
     + ' WHERE a.ASSET_CLS = :ASSET_CLS'
     + '   AND a.MTR_CD    = :MTR_CD'
     + '   AND a.MTR_SUBCD = :MTR_SUBCD';
begin
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text := query_s00;
  DM.syb.ParamByName('ASSET_CLS'        ).AsString  := cls;
  DM.syb.ParamByName('MTR_CD'           ).AsString  := mtrcd;
  DM.syb.ParamByName('MTR_SUBCD'        ).AsString  := subcd;
  LogWrite(TraceValue, 'MtrSql', 'gemtcdit_s00' + CRLF + SQLDebug(DM.syb));

  DM.syb.Open; DM.syb.FetchAll();
  Result := DM.syb.RecordCount;
  if Not (DM.syb.Eof) then begin
    mtr^.ITEM.ASSET_CLS         := DM.syb.FieldByName('ASSET_CLS'         ).AsString;
    mtr^.ITEM.MTR_CD            := DM.syb.FieldByName('MTR_CD'            ).AsString;
    mtr^.ITEM.MTR_SUBCD         := DM.syb.FieldByName('MTR_SUBCD'         ).AsString;
    mtr^.ITEM.ACCT_CD           := DM.syb.FieldByName('ACCT_CD'           ).AsString;
    mtr^.ITEM.MTR_NM_KOR        := DM.syb.FieldByName('MTR_NM_KOR'        ).AsString;
    mtr^.MTR_NM_ENG1            := DM.syb.FieldByName('MTR_NM_ENG1'       ).AsString;
    mtr^.MTR_NM_ENG2            := DM.syb.FieldByName('MTR_NM_ENG2'       ).AsString;
    mtr^.ITEM.MGT_DEPT          := DM.syb.FieldByName('MGT_DEPT'          ).AsString;
    mtr^.ITEM.SZ                := DM.syb.FieldByName('SZ'                ).AsString;
    mtr^.ITEM.UNT               := DM.syb.FieldByName('UNT'               ).AsString;

    mtr^.ACCT_NM                := DM.syb.FieldByName('ACCT_NM'           ).AsString;

    mtr^.VENDOR_CD              := DM.syb.FieldByName('VENDOR_CD'         ).AsString;  // 공급처
    mtr^.MAKER_CD               := DM.syb.FieldByName('MAKER_CD'          ).AsString;  // 제조사.
    mtr^.LST_PRC                := DM.syb.FieldByName('LST_PRC'           ).AsFloat;
    mtr^.PRC_CONT_YN            := DM.syb.FieldByName('PRC_CONT_YN'       ).AsString;
    mtr^.LST_CONT_DTE           := DM.syb.FieldByName('LST_CONT_DTE'      ).AsDateTime;
    mtr^.LAST_CONT_EDTE         := DM.syb.FieldByName('LAST_CONT_EDTE'    ).AsDateTime;

    mtr^.CASE_UNT               := DM.syb.FieldByName('CASE_UNT'          ).AsString;  // 대상 없음.
    mtr^.CONV_QTY               := DM.syb.FieldByName('CONV_QTY'          ).AsInteger; // 대상 없음.
    if ((mtr^.CASE_UNT = '') and (mtr^.CONV_QTY = 1)) then mtr^.CASE_UNT := mtr^.ITEM.UNT;
    mtr^.USE_UNT                := DM.syb.FieldByName('USE_UNT'           ).AsString;  // 대상 없음.
    mtr^.USE_CONV_QTY           := DM.syb.FieldByName('USE_CONV_QTY'      ).AsInteger; // 대상 없음.

    mtr^.SOME_STCK              := DM.syb.FieldByName('SOME_STCK'         ).AsFloat; // 대상 없음.
    mtr^.PROT_STCK              := DM.syb.FieldByName('PROT_STCK'         ).AsFloat; // 대상 없음.

    mtr^.EDI_NO                 := DM.syb.FieldByName('EDI_NO'            ).AsString;  // 대상 없음.
    mtr^.INS_CLS                := DM.syb.FieldByName('INS_CLS'           ).AsString;  // 보험여부
    mtr^.FEECD                  := DM.syb.FieldByName('FEECD'             ).AsString;  // 대상 없음.
    mtr^.SUGA_DTE               := DM.syb.FieldByName('SUGA_DTE'          ).AsString;  // 대상 없음.
    mtr^.FRM_CLS                := DM.syb.FieldByName('FRM_CLS'           ).AsString;  // 대상 없음.
    mtr^.DRUG_CLS               := DM.syb.FieldByName('DRUG_CLS'          ).AsString;  // 대상 없음.

    mtr^.CMT                    := DM.syb.FieldByName('CMT'               ).AsString;
  end;
end;

function gemtcdit_i00(const mtr: PMtrDetail): LongInt;
const
  qry_i00 =
      'INSERT INTO GEMTCDIT'                                  + CRLF
    + '    (ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT'                                                        + CRLF
    + '   , ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO'                                                   + CRLF
    + '   , INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS'                                                   + CRLF
    + '   , VENDOR_CD, MAKER_CD'                                                                           + CRLF
    + '   , MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1'                                                          + CRLF
    + '   , SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN'                                                         + CRLF
    + '   , LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN'                                            + CRLF
    + '   , BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT'                                     + CRLF
    + '   , USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS'                                      + CRLF
    + '   , KIND, SAVE_CLS, GAR_RAT'                                                                       + CRLF
    + '   , REQ_PERS_NO, UPDT_DTE, UPDTPS'                                                                 + CRLF
    + '   , G_CNV, DEL_YN'                                                                                 + CRLF
    + '   , DEL_DTE, PREORDER_YN)'                                                                         + CRLF
    + ' VALUES(:ASSET_CLS, :MTR_CD, :MTR_SUBCD, rTrim(:MGT_DEPT)'                                          + CRLF
    + '      , :ACCT_CD, :MTR_FRCT_CLS, :DRUG_MGT_CLS, rTrim(:EDI_NO)'                                     + CRLF
    + '      , rTrim(:INS_CLS), rTrim(:FEECD), rTrim(:SUGA_DTE), rTrim(:FRM_CLS), rTrim(:DRUG_CLS)'        + CRLF
    + '      , rTrim(:VENDOR_CD), rTrim(:MAKER_CD)'                                                        + CRLF
    + '      , rTrim(:MTR_NM_KOR), rTrim(:MTR_NM_ENG2), rTrim(:MTR_NM_ENG1)'                               + CRLF
    + '      , rTrim(:SZ), rTrim(:UNT), rTrim(:CASE_UNT), :CONV_QTY, rTrim(:DCMAL_YN)'                     + CRLF
    + '      , Convert(numeric(16, 2), :LST_PRC), :LST_CONT_DTE, :LAST_CONT_EDTE, rTrim(:PRC_CONT_YN)'     + CRLF
    + '      , :BUY_REQ_YN, :INP_LIST_CD, :SELF_PROD_CD, :PUBL_EFT, rTrim(:SNUH_EFT)'                      + CRLF
    + '      , :USE_DEPT_STCK_FLG, :EQUIP_MGTNO, :POSI_CD, :CHK_YN, rTrim(:MGT_CLS)'                       + CRLF
    + '      , :KIND, :SAVE_CLS, Convert(numeric(5, 2), :GAR_RAT)'                                         + CRLF
    + '      , rTrim(:REQ_PERS_NO), Convert(Varchar(10), GetDate(), 102), rTrim(:UPDTPS)'                  + CRLF
    + '      , Convert(numeric(12, 2), :G_CNV), :DEL_YN'                                                   + CRLF
    + '      , CASE WHEN rTrim(:DEL_YN) IS NULL THEN NULL ELSE Convert(Varchar(10), GetDate(), 102) END'   + CRLF
    + '      , :PREORDER_YN)';

  qry_i10 =
      'INSERT INTO GEMDPSRT'                                  + CRLF
    + '    (ASSET_CLS, MTR_CD, MTR_SUBCD'                                                        + CRLF
    + '   , CURR_STCK_QTY, PRC'                                                                  + CRLF
    + '   , CURR_STCK_MONY'                                                                      + CRLF
    + '   , FST_PUTIN_DTE, FST_TOUT_DTE, MON_AVR_USE'                                            + CRLF
    + '   , PROT_STCK, SOME_STCK'                                                                + CRLF
    + '   , AVAIL_STCK, FIR_STCK_QTY'                                                            + CRLF
    + '   , USE_UNT, USE_CONV_QTY)'                                                              + CRLF
    + ' VALUES(:ASSET_CLS, :MTR_CD, :MTR_SUBCD'                                                  + CRLF
    + '      , Convert(numeric(12, 2), :CURR_STCK_QTY), Convert(numeric(19, 5), :PRC)'           + CRLF
    + '      , Convert(numeric(12, 2), :CURR_STCK_MONY)'                                         + CRLF
    + '      , :FST_PUTIN_DTE, :FST_TOUT_DTE, Convert(numeric(12, 2), :MON_AVR_USE)'             + CRLF
    + '      , Convert(numeric(12, 2), :PROT_STCK), Convert(numeric(12, 2), :SOME_STCK)'         + CRLF
    + '      , Convert(numeric(12, 2), :AVAIL_STCK), Convert(numeric(12, 2), :FIR_STCK_QTY)'     + CRLF
    + '      , rTrim(:USE_UNT), Convert(numeric(10, 2), :USE_CONV_QTY))';
  qry_i20 =
      'INSERT INTO GEMTINIT'                                  + CRLF
    + '    (INIT_YM, ASSET_CLS, MTR_CD, MTR_SUBCD, MGT_DEPT)' + CRLF
    + ' VALUES(convert(varchar(7), getdate(), 102), :ASSET_CLS, :MTR_CD, :MTR_SUBCD, :MGT_DEPT)';
begin
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text           := qry_i00;
  DM.syb.ParamByName('ASSET_CLS'           ).AsString    := mtr^.ITEM.ASSET_CLS;
  DM.syb.ParamByName('MTR_CD'              ).AsString    := mtr^.ITEM.MTR_CD;
  DM.syb.ParamByName('MTR_SUBCD'           ).AsString    := mtr^.ITEM.MTR_SUBCD;
  DM.syb.ParamByName('MGT_DEPT'            ).AsString    := mtr^.ITEM.MGT_DEPT;
  DM.syb.ParamByName('ACCT_CD'             ).AsString    := mtr^.ITEM.ACCT_CD;
  DM.syb.ParamByName('MTR_FRCT_CLS'        ).AsString    := '';
  DM.syb.ParamByName('DRUG_MGT_CLS'        ).AsString    := '';
  DM.syb.ParamByName('EDI_NO'              ).AsString    := mtr^.EDI_NO;
  DM.syb.ParamByName('INS_CLS'             ).AsString    := mtr^.INS_CLS;
  DM.syb.ParamByName('FEECD'               ).AsString    := mtr^.FEECD;
  DM.syb.ParamByName('SUGA_DTE'            ).AsString    := '';
  DM.syb.ParamByName('FRM_CLS'             ).AsString    := '';
  DM.syb.ParamByName('DRUG_CLS'            ).AsString    := '';
  DM.syb.ParamByName('VENDOR_CD'           ).AsString    := mtr^.VENDOR_CD;
  DM.syb.ParamByName('MAKER_CD'            ).AsString    := mtr^.MAKER_CD;
  DM.syb.ParamByName('MTR_NM_KOR'          ).AsString    := mtr^.ITEM.MTR_NM_KOR;
  DM.syb.ParamByName('MTR_NM_ENG2'         ).AsString    := mtr^.MTR_NM_ENG2;
  DM.syb.ParamByName('MTR_NM_ENG1'         ).AsString    := mtr^.MTR_NM_ENG1;
  DM.syb.ParamByName('SZ'                  ).AsString    := mtr^.ITEM.SZ;
  DM.syb.ParamByName('UNT'                 ).AsString    := mtr^.ITEM.UNT;
  DM.syb.ParamByName('CASE_UNT'            ).AsString    := mtr^.CASE_UNT;
  DM.syb.ParamByName('CONV_QTY'            ).AsInteger   := mtr^.CONV_QTY;
  DM.syb.ParamByName('DCMAL_YN'            ).AsString    := '';
  DM.syb.ParamByName('LST_PRC'             ).AsString    := FormatFloat('##0', mtr^.LST_PRC);
  DM.syb.ParamByName('LST_CONT_DTE'        ).AsString    := FormatDateTime('YYYY-MM-dd', mtr^.LST_CONT_DTE);
  DM.syb.ParamByName('LAST_CONT_EDTE'      ).AsString    := FormatDateTime('YYYY-MM-dd', mtr^.LAST_CONT_EDTE);
  DM.syb.ParamByName('PRC_CONT_YN'         ).AsString    := '';
  DM.syb.ParamByName('BUY_REQ_YN'          ).AsString    := '';
  DM.syb.ParamByName('INP_LIST_CD'         ).AsString    := '';
  DM.syb.ParamByName('SELF_PROD_CD'        ).AsString    := '';
  DM.syb.ParamByName('PUBL_EFT'            ).AsString    := '';
  DM.syb.ParamByName('SNUH_EFT'            ).AsString    := '';
  DM.syb.ParamByName('USE_DEPT_STCK_FLG'   ).AsString    := '';
  DM.syb.ParamByName('EQUIP_MGTNO'         ).AsString    := '';
  DM.syb.ParamByName('POSI_CD'             ).AsString    := '';
  DM.syb.ParamByName('CHK_YN'              ).AsString    := '';
  DM.syb.ParamByName('MGT_CLS'             ).AsString    := '';
  DM.syb.ParamByName('KIND'                ).AsString    := '';
  DM.syb.ParamByName('SAVE_CLS'            ).AsString    := '';
  DM.syb.ParamByName('GAR_RAT'             ).AsString    := '';
  DM.syb.ParamByName('REQ_PERS_NO'         ).AsString    := '';
  DM.syb.ParamByName('UPDTPS'              ).AsString    := s_UserId;
  DM.syb.ParamByName('G_CNV'               ).AsString    := '';
  DM.syb.ParamByName('DEL_YN'              ).AsString    := IfThen(mtr^.DEL_YN = 'Y', 'Y');
  DM.syb.ParamByName('PREORDER_YN'         ).AsString    := '';
  LogWrite(TraceValue, 'MtrSql', 'gemtcdit_i00' + CRLF + SQLDebug(DM.syb));
  DM.syb.ExecSQL;

  DM.syb.SQL.Text           := qry_i10;
  DM.syb.ParamByName('ASSET_CLS'           ).AsString    := mtr^.ITEM.ASSET_CLS;
  DM.syb.ParamByName('MTR_CD'              ).AsString    := mtr^.ITEM.MTR_CD;
  DM.syb.ParamByName('MTR_SUBCD'           ).AsString    := mtr^.ITEM.MTR_SUBCD;
  DM.syb.ParamByName('CURR_STCK_QTY'       ).AsString    := '';
  DM.syb.ParamByName('PRC'                 ).AsString    := '';
  DM.syb.ParamByName('CURR_STCK_MONY'      ).AsString    := '';
  DM.syb.ParamByName('FST_PUTIN_DTE'       ).AsString    := '';
  DM.syb.ParamByName('FST_TOUT_DTE'        ).AsString    := '';
  DM.syb.ParamByName('MON_AVR_USE'         ).AsString    := '';
  DM.syb.ParamByName('PROT_STCK'           ).AsString    := FormatFloat('##0', mtr^.PROT_STCK);
  DM.syb.ParamByName('SOME_STCK'           ).AsString    := FormatFloat('##0', mtr^.SOME_STCK);
  DM.syb.ParamByName('AVAIL_STCK'          ).AsString    := '';
  DM.syb.ParamByName('FIR_STCK_QTY'        ).AsString    := '';
  DM.syb.ParamByName('USE_UNT'             ).AsString    := mtr^.USE_UNT;
  DM.syb.ParamByName('USE_CONV_QTY'        ).AsString    := FormatFloat('##0', mtr^.USE_CONV_QTY);
  LogWrite(TraceValue, 'MtrSql', 'gemtcdit_i00 : qry_i10' + CRLF + SQLDebug(DM.syb));
  DM.syb.ExecSQL;

  DM.syb.SQL.Text           := qry_i20;
  DM.syb.ParamByName('ASSET_CLS'           ).AsString    := mtr^.ITEM.ASSET_CLS;
  DM.syb.ParamByName('MTR_CD'              ).AsString    := mtr^.ITEM.MTR_CD;
  DM.syb.ParamByName('MTR_SUBCD'           ).AsString    := mtr^.ITEM.MTR_SUBCD;
  DM.syb.ParamByName('MGT_DEPT'            ).AsString    := mtr^.ITEM.MGT_DEPT;
  LogWrite(TraceValue, 'MtrSql', 'gemtcdit_i00 : qry_i20' + CRLF + SQLDebug(DM.syb));
  DM.syb.ExecSQL;
end;

function gemtcdit_u00(const mtr: PMtrDetail): LongInt;
const
  qry_si0 =
      'INSERT INTO GEMTRCLT'                                  + CRLF
    + '    (ASSET_CLS, MTR_CD, MTR_SUBCD, CHA_DTETM, MGT_DEPT'                 + CRLF
    + '   , ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO'                       + CRLF
    + '   , INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS'                       + CRLF
    + '   , VENDOR_CD, MAKER_CD'                                               + CRLF
    + '   , MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1'                              + CRLF
    + '   , SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN'                             + CRLF
    + '   , LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN'                + CRLF
    + '   , BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT'         + CRLF
    + '   , USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS'          + CRLF
    + '   , KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS'            + CRLF
    + '   , G_CNV, DEL_YN, DEL_DTE, PREORDER_YN)'                              + CRLF
    + ' SELECT ASSET_CLS, MTR_CD, MTR_SUBCD, GetDate(), MGT_DEPT'              + CRLF
    + '      , ACCT_CD, MTR_FRCT_CLS, DRUG_MGT_CLS, EDI_NO'                    + CRLF
    + '      , INS_CLS, FEECD, SUGA_DTE, FRM_CLS, DRUG_CLS'                    + CRLF
    + '      , VENDOR_CD, MAKER_CD'                                            + CRLF
    + '      , MTR_NM_KOR, MTR_NM_ENG2, MTR_NM_ENG1'                           + CRLF
    + '      , SZ, UNT, CASE_UNT, CONV_QTY, DCMAL_YN'                          + CRLF
    + '      , LST_PRC, LST_CONT_DTE, LAST_CONT_EDTE, PRC_CONT_YN'             + CRLF
    + '      , BUY_REQ_YN, INP_LIST_CD, SELF_PROD_CD, PUBL_EFT, SNUH_EFT'      + CRLF
    + '      , USE_DEPT_STCK_FLG, EQUIP_MGTNO, POSI_CD, CHK_YN, MGT_CLS'       + CRLF
    + '      , KIND, SAVE_CLS, GAR_RAT, REQ_PERS_NO, UPDT_DTE, UPDTPS'         + CRLF
    + '      , G_CNV, DEL_YN, DEL_DTE, PREORDER_YN'                            + CRLF
    + ' FROM GEMTCDIT'                                                         + CRLF
    + ' WHERE ASSET_CLS = :ASSET_CLS AND MTR_CD = :MTR_CD AND MTR_SUBCD = :MTR_SUBCD';

  qry_u00 =
      'UPDATE GEMTCDIT SET'                                                                                         + CRLF
    + '    MGT_DEPT = :MGT_DEPT, ACCT_CD = :ACCT_CD'                                                                + CRLF
    + '  , MTR_FRCT_CLS = rTrim(:MTR_FRCT_CLS), DRUG_MGT_CLS = rTrim(:DRUG_MGT_CLS)'                                + CRLF
    + '  , EDI_NO = rTrim(:EDI_NO), INS_CLS = rTrim(:INS_CLS), FEECD = rTrim(:FEECD), SUGA_DTE = rTrim(:SUGA_DTE)'  + CRLF
    + '  , FRM_CLS = rTrim(:FRM_CLS), DRUG_CLS = rTrim(:DRUG_CLS)'                                                  + CRLF
    + '  , VENDOR_CD = rTrim(:VENDOR_CD), MAKER_CD = rTrim(:MAKER_CD)'                                              + CRLF
    + '  , MTR_NM_KOR = rTrim(:MTR_NM_KOR), MTR_NM_ENG2 = rTrim(:MTR_NM_ENG2), MTR_NM_ENG1 = rTrim(:MTR_NM_ENG1)'   + CRLF
    + '  , SZ = rTrim(:SZ), UNT = rTrim(:UNT)'                                                                      + CRLF
    + '  , CASE_UNT = :CASE_UNT, CONV_QTY = :CONV_QTY, DCMAL_YN = :DCMAL_YN'                                        + CRLF
    + '  , LST_PRC = Convert(numeric(16, 2), :LST_PRC)'                                                             + CRLF
    + '  , LST_CONT_DTE = :LST_CONT_DTE, LAST_CONT_EDTE = :LAST_CONT_EDTE, PRC_CONT_YN = rTrim(:PRC_CONT_YN)'
    + '  , BUY_REQ_YN = :BUY_REQ_YN, INP_LIST_CD = :INP_LIST_CD, SELF_PROD_CD = :SELF_PROD_CD'
    + '  , PUBL_EFT = :PUBL_EFT, SNUH_EFT = :SNUH_EFT, USE_DEPT_STCK_FLG = :USE_DEPT_STCK_FLG'
    + '  , EQUIP_MGTNO = :EQUIP_MGTNO, POSI_CD = rTrim(:POSI_CD), CHK_YN = rTrim(:CHK_YN), MGT_CLS = rTrim(:MGT_CLS), KIND = rTrim(:KIND)'
    + '  , SAVE_CLS = rTrim(:SAVE_CLS), GAR_RAT = Convert(numeric(5, 2), :GAR_RAT), REQ_PERS_NO = rTrim(:REQ_PERS_NO)'
    + '  , UPDT_DTE = Convert(Varchar(10), GetDate(), 102)'                                                        + CRLF
    + '  , UPDTPS = rTrim(:UPDTPS), G_CNV = Convert(numeric(12, 2), :G_CNV)'                                       + CRLF
    + '  , PREORDER_YN = rTrim(:PREORDER_YN), DEL_YN = rTrim(:DEL_YN)'                                             + CRLF
    + '  , DEL_DTE = CASE WHEN rTrim(:DEL_YN) IS NULL THEN NULL ELSE Convert(Varchar(10), GetDate(), 102) END'     + CRLF
    + ' WHERE ASSET_CLS = :ASSET_CLS AND MTR_CD = :MTR_CD AND MTR_SUBCD = :MTR_SUBCD';

  qry_u10 =
      'UPDATE GEMDPSRT SET'                                  + CRLF
    + '    PROT_STCK = :PROT_STCK, SOME_STCK = :SOME_STCK'
    + '  , USE_UNT = :USE_UNT, USE_CONV_QTY = :USE_CONV_QTY'
    + ' WHERE ASSET_CLS = :ASSET_CLS AND MTR_CD = :MTR_CD AND MTR_SUBCD = :MTR_SUBCD';

begin
  if DM.syb.Active then DM.syb.Close();
  DM.syb.SQL.Text           := qry_si0;
  DM.syb.ParamByName('ASSET_CLS'           ).AsString    := mtr^.ITEM.ASSET_CLS;
  DM.syb.ParamByName('MTR_CD'              ).AsString    := mtr^.ITEM.MTR_CD;
  DM.syb.ParamByName('MTR_SUBCD'           ).AsString    := mtr^.ITEM.MTR_SUBCD;
  LogWrite(TraceValue, 'MtrSql', 'gemtcdit_u00 : qry_si0' + CRLF + SQLDebug(DM.syb));
  DM.syb.ExecSQL;
  Result := DM.syb.RowsAffected;
  if (Result <> 1) then raise Exception.Create('??');

  DM.syb.SQL.Text           := qry_u00;
  DM.syb.ParamByName('ASSET_CLS'           ).AsString    := mtr^.ITEM.ASSET_CLS;
  DM.syb.ParamByName('MTR_CD'              ).AsString    := mtr^.ITEM.MTR_CD;
  DM.syb.ParamByName('MTR_SUBCD'           ).AsString    := mtr^.ITEM.MTR_SUBCD;

  DM.syb.ParamByName('MGT_DEPT'          ).AsString   := mtr^.ITEM.MGT_DEPT;
  DM.syb.ParamByName('ACCT_CD'           ).AsString   := mtr^.ITEM.ACCT_CD;
  DM.syb.ParamByName('MTR_FRCT_CLS'      ).AsString   := '';
  DM.syb.ParamByName('DRUG_MGT_CLS'      ).AsString   := '';
  DM.syb.ParamByName('EDI_NO'            ).AsString   := mtr^.EDI_NO;
  DM.syb.ParamByName('INS_CLS'           ).AsString   := mtr^.INS_CLS;
  DM.syb.ParamByName('FEECD'             ).AsString   := mtr^.FEECD;
  DM.syb.ParamByName('SUGA_DTE'          ).AsString   := mtr^.SUGA_DTE;
  DM.syb.ParamByName('FRM_CLS'           ).AsString   := '';
  DM.syb.ParamByName('DRUG_CLS'          ).AsString   := '';
  DM.syb.ParamByName('VENDOR_CD'         ).AsString   := mtr^.VENDOR_CD;
  DM.syb.ParamByName('MAKER_CD'          ).AsString   := mtr^.MAKER_CD;
  DM.syb.ParamByName('MTR_NM_KOR'        ).AsString   := mtr^.ITEM.MTR_NM_KOR;
  DM.syb.ParamByName('MTR_NM_ENG2'       ).AsString   := mtr^.MTR_NM_ENG2;
  DM.syb.ParamByName('MTR_NM_ENG1'       ).AsString   := mtr^.MTR_NM_ENG1;
  DM.syb.ParamByName('SZ'                ).AsString   := mtr^.ITEM.SZ;
  DM.syb.ParamByName('UNT'               ).AsString   := mtr^.ITEM.UNT;
  DM.syb.ParamByName('CASE_UNT'          ).AsString   := mtr^.CASE_UNT;
  DM.syb.ParamByName('CONV_QTY'          ).AsInteger  := mtr^.CONV_QTY;
  DM.syb.ParamByName('DCMAL_YN'          ).AsString   := '';
  DM.syb.ParamByName('LST_PRC'           ).AsString   := FormatFloat('##0', mtr^.LST_PRC);
  DM.syb.ParamByName('LST_CONT_DTE'      ).AsString   := FormatDateTime('YYYY-MM-dd', mtr^.LST_CONT_DTE);
  DM.syb.ParamByName('LAST_CONT_EDTE'    ).AsString   := FormatDateTime('YYYY-MM-dd', mtr^.LAST_CONT_EDTE);
  DM.syb.ParamByName('PRC_CONT_YN'       ).AsString   := mtr^.PRC_CONT_YN;
  DM.syb.ParamByName('BUY_REQ_YN'        ).AsString   := '';
  DM.syb.ParamByName('INP_LIST_CD'       ).AsString   := '';
  DM.syb.ParamByName('SELF_PROD_CD'      ).AsString   := '';
  DM.syb.ParamByName('PUBL_EFT'          ).AsString   := '';
  DM.syb.ParamByName('SNUH_EFT'          ).AsString   := '';
  DM.syb.ParamByName('USE_DEPT_STCK_FLG' ).AsString   := '';
  DM.syb.ParamByName('EQUIP_MGTNO'       ).AsString   := '';
  DM.syb.ParamByName('POSI_CD'           ).AsString   := '';
  DM.syb.ParamByName('CHK_YN'            ).AsString   := '';
  DM.syb.ParamByName('MGT_CLS'           ).AsString   := '';
  DM.syb.ParamByName('KIND'              ).AsString   := '';
  DM.syb.ParamByName('SAVE_CLS'          ).AsString   := '';
  DM.syb.ParamByName('GAR_RAT'           ).AsString   := '';
  DM.syb.ParamByName('REQ_PERS_NO'       ).AsString   := '';

  DM.syb.ParamByName('UPDTPS'            ).AsString   := s_UserId;
  DM.syb.ParamByName('G_CNV'             ).AsString   := '';
  DM.syb.ParamByName('PREORDER_YN'       ).AsString   := '';
  DM.syb.ParamByName('DEL_YN'            ).AsString   := IfThen(mtr^.DEL_YN = 'Y', 'Y');
  LogWrite(TraceValue, 'MtrSql', 'gemtcdit_u00 : qry_u00' + CRLF + SQLDebug(DM.syb));
  DM.syb.ExecSQL;
  Result := DM.syb.RowsAffected;
  if (Result <> 1) then raise Exception.Create('??');

end;

end.
