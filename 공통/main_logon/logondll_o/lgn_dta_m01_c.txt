unit lgn_dta_m01_c;

interface

uses SysUtils, Classes, {ODET3020,} Variants, Dialogs;

function sql_set_max_rows_lgn_dta_m01(maxrows: Longint): LongInt;
function LGN_DTA_COEXUSRT_QRY01(userid: string;
     var a_rtbl: Variant;
     var b_rtblnm: Variant): LongInt;
function adhoc(query: string;
     var outvars: Variant): LongInt;

function LGN_DTA_COUSERMT_QRY01(i_userid: string;
     var a_id: Variant;
     var a_hname: Variant;
     var a_password: Variant;
     var a_hosptype: Variant;
     var a_groupw: Variant;
     var a_groupb: Variant;
     var b_grade: Variant;
     var b_secret: Variant;
     var a_pwupdtt: Variant;
     var a_workdept: Variant): LongInt;

function LGN_DTA_APIMOVET_QRY01(i_hosptype: string;
     var patno: Variant;
     var desctxt: Variant): LongInt;
function sql_rows_lgn_dta_m01(maxrows: Longint): LongInt;
function sql_prepare_lgn_dta_m01(db: string;
     login: string;
     pwd: string): LongInt;

function LGN_DTA_SYSDATE_QRY01(var sysdate: Variant): LongInt;

function LGN_DTA_COLGHIST_INS01(i_userid,
     i_rtbl,
     i_userip,
     i_pcname,
     i_lstlogdt: string): LongInt;

function LGN_DTA_COLGHIST_UPD01(i_userid,
     i_rtbl,
     i_lstlogdt: string): LongInt;

implementation

uses DMUnit;

function sql_prepare_lgn_dta_m01(db: string;
     login: string;
     pwd: string): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
     {
      dce_table := nil;
      dce_checkver(2,0);
      socket := dce_findserver('lgn_dta_m01');
      if (socket > -1) then begin
       dce_push_char_NStr(socket,'db',db);
       dce_push_char_NStr(socket,'login',login);
       dce_push_char_NStr(socket,'pwd',pwd);
       dce_table := dce_submit('lgn_dta_m01','sql_prepare_lgn_dta_m01',socket);
      end;
      sql_prepare_lgn_dta_m01 := dce_pop_long(dce_table,'dce_result');
      dce_table_destroy(dce_table);
     }
end;

function sql_rows_lgn_dta_m01(maxrows: Longint): LongInt; {
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
     {
      dce_table := nil;
      dce_checkver(2,0);
      socket := dce_findserver('lgn_dta_m01');
      if (socket > -1) then begin
       dce_push_long(socket,'maxrows',maxrows);
       dce_table := dce_submit('lgn_dta_m01','sql_rows_lgn_dta_m01',socket);
      end;
      sql_rows_lgn_dta_m01 := dce_pop_long(dce_table,'dce_result');
      dce_table_destroy(dce_table);
     }
end;

function sql_set_max_rows_lgn_dta_m01(maxrows: Longint): LongInt; {
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
     {
      dce_table := nil;
      dce_checkver(2,0);
      socket := dce_findserver('lgn_dta_m01');
      if (socket > -1) then begin
       dce_push_long(socket,'maxrows',maxrows);
       dce_table := dce_submit('lgn_dta_m01','sql_set_max_rows_lgn_dta_m01',socket);
      end;
      sql_set_max_rows_lgn_dta_m01 := dce_pop_long(dce_table,'dce_result');
      dce_table_destroy(dce_table);
     }
end;

function adhoc(query: string;
     var outvars: Variant): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
     {
      dce_table := nil;
      dce_checkver(2,0);
      socket := dce_findserver('lgn_dta_m01');
      if (socket > -1) then begin
       dce_push_char_NStr(socket,'query',query);
       dce_table := dce_submit('lgn_dta_m01','adhoc',socket);
      end;
      adhoc := dce_pop_long(dce_table,'dce_result');
      rv := dce_pop_Narr(dce_table,'outvars',outvars);
      dce_table_destroy(dce_table);
     }
end;

function LGN_DTA_COUSERMT_QRY01(i_userid: string;
     var a_id: Variant;
     var a_hname: Variant;
     var a_password: Variant;
     var a_hosptype: Variant;
     var a_groupw: Variant;
     var a_groupb: Variant;
     var b_grade: Variant;
     var b_secret: Variant;
     var a_pwupdtt: Variant;
     var a_workdept: Variant): LongInt;
{

var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
var
     i: Integer;
begin
     with DM.ADOQuery1 do
     begin
          DM.ADOQuery1.Close();
          try
               SQL.Clear();
               Sql.Clear;

               Sql.Add('SELECT M.WKPERS,F.NM,M.PASSWD,                                                                                                               ');
               Sql.Add('       M.DEPT_CD,                                                                                                              ');
               Sql.Add('       CONVERT(CHAR(8),GETDATE(),112)||SUBSTRING(CONVERT(CHAR(8),GETDATE(),108),1,2)||                                         ');
               Sql.Add('               SUBSTRING(CONVERT(CHAR(8),GETDATE(),108),4,2)||                                                                 ');
               Sql.Add('               SUBSTRING(CONVERT(CHAR(8),GETDATE(),108),7,2) SYS_DATE,                                                         ');
               Sql.Add('       A.FILENAME,                                                                                                             ');
               Sql.Add('       B.FILEDESC,                                                                                                             ');
               Sql.Add('       CONVERT(CHAR(8),M.LST_UP_DTE,112)||SUBSTRING(CONVERT(CHAR(8),M.LST_UP_DTE,108),1,2)||                                   ');
               Sql.Add('               SUBSTRING(CONVERT(CHAR(8),M.LST_UP_DTE,108),4,2)||                                                              ');
               Sql.Add('               SUBSTRING(CONVERT(CHAR(8),M.LST_UP_DTE,108),7,2) LST_UP_DTE,                                                    ');
               Sql.Add('       case sign(DATEDIFF(DAY,dateadd(day,1,CONVERT(DATE,convert(char(10),getdate(),111))),                                    ');
               Sql.Add('                        dateadd(day,1,CONVERT(DATE,convert(char(10),getdate(),111))))) when 1 then Null                        ');
               Sql.Add('                                                                           else CONVERT(CHAR(8),M.RET_DT,108) end ret_dte,     ');
               Sql.Add('       ISNULL(M.COMMYN, ''N'')   COMMYN,                        ');
               Sql.Add('       ISNULL(A.DEF_YN, ''N'')   DEF_YN,                        ');
               Sql.Add('       C.IP                      IP,                             ');
               Sql.Add('       F.DEPT_NAME               DEPT_NAME,                      ');
               Sql.Add('       D.VER_MOICODE             VER_MOICODE,                    ');
               Sql.Add('       E.VER_MOOCODE             VER_MOOCODE                     ');
               Sql.Add('FROM   CCUSERMT M, CCEXUSRT A, CCEXECUT B, GAINSAMT_VIEW F,   ');
               Sql.Add('       (SELECT CODNAME   IP                                   ');
               Sql.Add('          FROM CCCODEST                                       ');
               Sql.Add('         WHERE CODEGUBN = ''456''                             ');
               Sql.Add('           AND YN       = ''Y''                               ');
               Sql.Add('           /*AND ROWNUM   = 1*/ ) C,                          ');
               Sql.Add('       (SELECT CODNAME  VER_MOICODE                           ');
               Sql.Add('          FROM CCCODEST                                       ');
               Sql.Add('         WHERE CODEGUBN = ''475''                             ');
               Sql.Add('           AND YN       = ''Y''                               ');
               Sql.Add('           AND CCD      = ''MOI''                             ');
               Sql.Add('           /*AND ROWNUM   =  1*/) D,                          ');
               Sql.Add('       (SELECT CODNAME  VER_MOOCODE                           ');
               Sql.Add('          FROM CCCODEST                                       ');
               Sql.Add('         WHERE CODEGUBN = ''475''                             ');
               Sql.Add('           AND YN       = ''Y''                               ');
               Sql.Add('           AND CCD      = ''MOO''                             ');
               Sql.Add('           /*AND ROWNUM   =  1*/) E                           ');
               Sql.Add('WHERE  (M.WKPERS   = ''' + i_userid + ''' or M.NM   = ''' + i_userid + ''') ');
               Sql.Add('AND    A.WKPERS   = M.WKPERS                                  ');
               Sql.Add('AND    A.WKPERS  *= F.ID                                      ');
               Sql.Add('AND    A.FILENAME = B.FILENAME                                ');
               Sql.Add('AND    B.GROUP_L  = ISNULL(LTRIM(RTRIM('''')),B.GROUP_L)      ');
               Sql.Add('ORDER BY ISNULL(A.DEF_YN, ''N'') DESC, A.FILENAME             ');
               try
                    Open();
                    Result := RecordCount;
                    if Result > 0 then
                    begin
                         a_id := VarArrayCreate([0, Result - 1], varVariant);
                         a_hname := VarArrayCreate([0, Result - 1], varVariant);
                         a_password := VarArrayCreate([0, Result - 1], varVariant);
                         a_hosptype := VarArrayCreate([0, Result - 1], varVariant);
                         a_groupw := VarArrayCreate([0, Result - 1], varVariant);
                         a_groupb := VarArrayCreate([0, Result - 1], varVariant);
                         b_grade := VarArrayCreate([0, Result - 1], varVariant);
                         b_secret := VarArrayCreate([0, Result - 1], varVariant);
                         a_pwupdtt := VarArrayCreate([0, Result - 1], varVariant);
                         a_workdept := VarArrayCreate([0, Result - 1], varVariant);
                         for i := 0 to Result - 1 do
                         begin
                              a_id[i]       := Fields[0].AsString;
                              a_hname[i]    := Fields[1].AsString;
                              a_password[i] := Fields[2].AsString;
                              a_hosptype[i] := Fields[3].AsString;
                              a_groupw[i]   := Fields[4].AsString;
                              a_groupb[i]   := Fields[5].AsString;
                              b_grade[i]    := Fields[6].AsString;
                              b_secret[i]   := Fields[7].AsString;
                              a_pwupdtt[i]  := Fields[8].AsString;
                              a_workdept[i] := Fields[9].AsString;

                              Next();
                         end;
                    end;
               except
               end;
          finally
               DM.ADOQuery1.Close();
          end;
     end;
     {
      dce_table := nil;
      dce_checkver(2,0);
      socket := dce_findserver('lgn_dta_m01');
      if (socket > -1) then begin
       dce_push_char_NStr(socket,'i_userid',i_userid);
       dce_table := dce_submit('lgn_dta_m01','LGN_DTA_COUSERMT_QRY01',socket);
      end;
      LGN_DTA_COUSERMT_QRY01 := dce_pop_long(dce_table,'dce_result');
      rv := dce_pop_Narr(dce_table,'a_hname',a_hname);
      rv := dce_pop_Narr(dce_table,'a_password',a_password);
      rv := dce_pop_Narr(dce_table,'a_hosptype',a_hosptype);
      rv := dce_pop_Narr(dce_table,'a_groupw',a_groupw);
      rv := dce_pop_Narr(dce_table,'a_groupb',a_groupb);
      rv := dce_pop_Narr(dce_table,'b_grade',b_grade);
      rv := dce_pop_Narr(dce_table,'b_secret',b_secret);
      rv := dce_pop_Narr(dce_table,'a_pwupdtt',a_pwupdtt);
      dce_table_destroy(dce_table);
     }
end;

function LGN_DTA_COEXUSRT_QRY01(userid: string;
     var a_rtbl: Variant;
     var b_rtblnm: Variant): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
var
     i: Integer;
begin
     with DM.ADOQuery1 do
     begin
          Close();
          try
               SQL.Clear();
               SQL.Add(
                    'select a.rtbl, ' +
                    '       b.rtblnm ' +
                    '  from coexusrt a, coexecut b ' +
                    ' where a.userid = :puserid ' +
                    '   and b.rtbl = a.rtbl '
                    );
               Parameters.ParamByName('puserid').Value := userid;
               try
                    Open();
                    Result := RecordCount;
                    if Result > 0 then
                    begin
                         a_rtbl := VarArrayCreate([0, Result - 1], varVariant);
                         b_rtblnm := VarArrayCreate([0, Result - 1], varVariant);
                         for i := 0 to Result - 1 do
                         begin
                              a_rtbl[i] := Fields[0].AsString;
                              b_rtblnm[i] := Fields[1].AsString;
                              Next();
                         end;
                    end;
               except
                    on E: Exception do
                         Result := -1;
               end;
          finally
               Close();
          end;
     end;
     {
      dce_table := nil;
      dce_checkver(2,0);
      socket := dce_findserver('lgn_dta_m01');
      if (socket > -1) then begin
       dce_push_char_NStr(socket,'userid',userid);
       dce_table := dce_submit('lgn_dta_m01','LGN_DTA_COEXUSRT_QRY01',socket);
      end;
      LGN_DTA_COEXUSRT_QRY01 := dce_pop_long(dce_table,'dce_result');
      rv := dce_pop_Narr(dce_table,'a_rtbl',a_rtbl);
      rv := dce_pop_Narr(dce_table,'b_rtblnm',b_rtblnm);
      dce_table_destroy(dce_table);
     }
end;

function LGN_DTA_APIMOVET_QRY01(i_hosptype: string;
     var patno: Variant;
     var desctxt: Variant): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
var
     i: Integer;
begin
     with DM.ADOQuery1 do
     begin
          Close();
          try
               SQL.Clear();
               SQL.Add(
                    'select patno, ' +
                    '        ''분만실 산모 입원처리요망!'' desctxt ' +
                    '   from apiplist ' +
                    '  where admdate >= dateadd(dd,-1,convert(char(10),getdate(),111)) ' +
                    '    and rejtyn is null ' +
                    '    and arvpath is null ' +
                    '    and hosptype = :phosptype ' +
                    'union ' +
                    ' select a.patno, ' +
                    '        ''전과전실환자 처리요망!'' desctxt ' +
                    '   from apimovet a, apiplist b ' +
                    '  where a.fromdate >= dateadd(dd,-1,convert(char(10),getdate(),111)) ' +
                    '    and a.editid is null ' +
                    '    and b.patno = a.patno ' +
                    '    and b.admdate = a.admdate ' +
                    '    and b.hosptype = :phosptype '
                    );
               Parameters.ParamByName('phosptype').Value := i_hosptype;
               try
                    Open();
                    Result := RecordCount;
                    if REsult > 0 then
                    begin
                         patno := VarArrayCreate([0, Result - 1], varVariant);
                         desctxt := VarArrayCreate([0, Result - 1], varVariant);
                         for i := 0 to Result - 1 do
                         begin
                              patno[i] := Fields[0].AsString;
                              desctxt[i] := Fields[1].AsString;
                              Next();
                         end;
                    end;
               except
                    on E: Exception do
                         Result := -1;
               end;
          finally
               Close();
          end;
     end;

     {
      dce_table := nil;
      dce_checkver(2,0);
      socket := dce_findserver('lgn_dta_m01');
      if (socket > -1) then begin
       dce_push_char_NStr(socket,'i_hosptype',i_hosptype);
       dce_table := dce_submit('lgn_dta_m01','LGN_DTA_APIMOVET_QRY01',socket);
      end;
      LGN_DTA_APIMOVET_QRY01 := dce_pop_long(dce_table,'dce_result');
      rv := dce_pop_Narr(dce_table,'patno',patno);
      rv := dce_pop_Narr(dce_table,'desctxt',desctxt);
      dce_table_destroy(dce_table);
     }
end;

function LGN_DTA_SYSDATE_QRY01(var sysdate: Variant): LongInt;
var
     i: Integer;
begin
     with DM.ADOQuery1 do begin
          Close();
          try
               SQL.Clear();
               SQL.Add(
                    'SELECT convert(char(10), getdate(), 111)+'' ''+convert(char, getdate(), 108) '
                    );
               try
                    Open();
                    Result := RecordCount;
                    if Result > 0 then begin
                         sysdate := VarArrayCreate([0, Result - 1], varVariant);
                         for i := 0 to Result - 1 do begin
                              sysdate[i] := Fields[0].AsString;

                              Next();
                         end;
                    end;
               except
                    on E: Exception do
                         Result := -1;
               end;
          finally
               Close();
          end;
     end;
end;

function LGN_DTA_COLGHIST_INS01(i_userid,
     i_rtbl,
     i_userip,
     i_pcname,
     i_lstlogdt: string): LongInt;
begin
     with DM.ADOQuery1 do begin
          Close();
          try
               SQL.Clear();
               SQL.Add(
                    'INSERT INTO colghist ' +
                    '           (userid, ' +
                    '            lstlogdt, ' +
                    '            rtbl, ' +
                    '            userip, ' +
                    '            pcname) ' +
                    '  VALUES(:i_userid, ' +
                    '         convert(datetime, :i_lstlogdt), ' +
                    '         :i_rtbl, ' +
                    '         :i_userip, ' +
                    '         :i_pcname) '
                    );
               Parameters.ParamByName('i_userid').Value := i_userid;
               Parameters.ParamByName('i_lstlogdt').Value := i_lstlogdt;
               Parameters.ParamByName('i_rtbl').Value := i_rtbl;
               Parameters.ParamByName('i_userip').Value := i_userip;
               Parameters.ParamByName('i_pcname').Value := i_pcname;
               try
                    ExecSQL();

                    Result := 1;
               except
                    on E: Exception do
                         Result := -1;
               end;
          finally
               Close();
          end;
     end;
end;

function LGN_DTA_COLGHIST_UPD01(i_userid,
     i_rtbl,
     i_lstlogdt: string): LongInt;
begin
     with DM.ADOQuery1 do begin
          Close();
          try
               SQL.Clear();
               SQL.Add(
                    'UPDATE colghist ' +
                    '  SET todate = getdate() ' +
                    '  WHERE userid = :i_userid ' +
                    '    AND rtbl = :i_rtbl ' +
                    '    AND lstlogdt = convert(datetime, :i_lstlogdt) '
                    );
               Parameters.ParamByName('i_userid').Value := i_userid;
               Parameters.ParamByName('i_rtbl').Value := i_rtbl;
               Parameters.ParamByName('i_lstlogdt').Value := i_lstlogdt;
               try
                    ExecSQL();

                    Result := 1;
               except
                    on E: Exception do
                         Result := -1;
               end;
          finally
               Close();
          end;
     end;
end;

end.

