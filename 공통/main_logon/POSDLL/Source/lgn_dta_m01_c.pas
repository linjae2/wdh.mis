unit lgn_dta_m01_c;

interface

uses SysUtils, Classes, {ODET3020,} Variants, DBTables, Dialogs;

function sql_set_max_rows_lgn_dta_m01(maxrows: Longint): LongInt;
function LGN_DTA_COEXUSRT_QRY01(userid: string;
  var a_rtbl: Variant;
  var b_rtblnm: Variant): LongInt;
function adhoc(query: string;
  var outvars: Variant): LongInt;

function LGN_DTA_COUSERMT_QRY01(i_userid: string;
  var a_hname: Variant;
  var a_password: Variant;
  var a_hosptype: Variant;
  var a_groupw: Variant;
  var a_groupb: Variant;
  var b_grade: Variant;
  var b_secret: Variant;
  var a_pwupdtt: Variant): LongInt;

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
  i_lstlogdt: String): LongInt;

function LGN_DTA_COLGHIST_UPD01(i_userid,
  i_rtbl,
  i_lstlogdt: String): LongInt;

implementation

uses DataModuleUnit;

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
  var a_hname: Variant;
  var a_password: Variant;
  var a_hosptype: Variant;
  var a_groupw: Variant;
  var a_groupb: Variant;
  var b_grade: Variant;
  var b_secret: Variant;
  var a_pwupdtt: Variant): LongInt;
{

var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
var
  i: Integer;
begin
  with DM.Query1 do
  begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select a.hname, ' +
        '       a.password, ' +
        '       a.hosptype, ' +
        '       a.groupw, ' +
        '       a.groupb, ' +
        '       b.grade, ' +
        '       b.secret, ' +
        '       convert(char(10),a.pwupdtt,111) a_pwupdtt ' +
        '  from cousermt a, coexusrt b ' +
        ' where a.userid = :puserid ' +
        '   and b.userid = a.userid '
        );
      ParamByName('puserid').Value := i_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then
        begin
          a_hname := VarArrayCreate([0, Result - 1], varVariant);
          a_password := VarArrayCreate([0, Result - 1], varVariant);
          a_hosptype := VarArrayCreate([0, Result - 1], varVariant);
          a_groupw := VarArrayCreate([0, Result - 1], varVariant);
          a_groupb := VarArrayCreate([0, Result - 1], varVariant);
          b_grade := VarArrayCreate([0, Result - 1], varVariant);
          b_secret := VarArrayCreate([0, Result - 1], varVariant);
          a_pwupdtt := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do
          begin
            a_hname[i] := Fields[0].AsString;
            a_password[i] := Fields[1].AsString;
            a_hosptype[i] := Fields[2].AsString;
            a_groupw[i] := Fields[3].AsString;
            a_groupb[i] := Fields[4].AsString;
            b_grade[i] := Fields[5].AsString;
            b_secret[i] := Fields[6].AsString;
            a_pwupdtt[i] := Fields[7].AsString;
            
            Next();
          end;
        end;
      except
        on E: EDBEngineError do
          Result := E.Errors[0].ErrorCode;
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
  with DM.Query1 do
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
      ParamByName('puserid').Value := userid;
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
  with DM.Query1 do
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
      ParamByName('phosptype').Value := i_hosptype;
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
  with DM.Query1 do begin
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
          sysdate := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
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
  i_lstlogdt: String): LongInt;
begin
  with DM.Query1 do begin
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
      ParamByName('i_userid').Value := i_userid;
      ParamByName('i_lstlogdt').Value := i_lstlogdt;
      ParamByName('i_rtbl').Value := i_rtbl;
      ParamByName('i_userip').Value := i_userip;
      ParamByName('i_pcname').Value := i_pcname;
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
  i_lstlogdt: String): LongInt;
begin
  with DM.Query1 do begin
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
      ParamByName('i_userid').Value := i_userid;
      ParamByName('i_rtbl').Value := i_rtbl;
      ParamByName('i_lstlogdt').Value := i_lstlogdt;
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

