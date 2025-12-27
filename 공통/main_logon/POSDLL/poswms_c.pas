unit poswms_c;

interface

uses SysUtils, Classes {, ODET3020}, Variants, DBTables;

function wms_dta_mailt03(v_recdate: string;
  v_workdate: string;
  v_recid: string): LongInt;

function sql_prepare_poswms(db: string;
  login: string;
  pwd: string): LongInt;
function pos_dta_posfpann_i02(v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string): LongInt;
function wms_dta_pann_del(v_workdate: string;
  v_userid: string): LongInt;
function gamast1t_sel2(empno: string;
  var htel: Variant;
  var ctel: Variant;
  var hpost: Variant;
  var hjuso: Variant;
  var phone: Variant): LongInt;
function wms_dta_pann_up(v_workdate: string;
  v_userid: string): LongInt;
function wms_dta_upmailacct(v_mailacct: string;
  v_userid: string): LongInt;
function gamast1t_up(v_depttelno: string;
  v_bptelno: string;
  v_telno: string;
  v_zipno: string;
  v_address: string;
  v_handtelno: string;
  v_empno: string): LongInt;
function wms_dta_recid02(v_hname: string;
  v_hosptype: string;
  var a_hname: Variant;
  var a_userid: Variant;
  var a_deptcode: Variant;
  var b_deptname: Variant): LongInt;
function cocodemt_sel(var commcode: Variant;
  var codename: Variant): LongInt;
function gazipnot_sel(zipcode: string;
  var zipnm: Variant): LongInt;
function pos_dta_hname(v_userid: string;
  var a_hname: Variant;
  var b_deptname: Variant;
  var c_hospname: Variant): LongInt;

function wms_dta_recid(v_hname: string;
  var a_userid: Variant;
  var b_deptname: Variant;
  var a_hname: Variant): LongInt;

function sql_set_max_rows_poswms(maxrows: Longint): LongInt;
function gamast1t_sel(hosptype: string;
  hname: string;
  var empno: Variant;
  var aname: Variant;
  var htel: Variant;
  var ctel: Variant;
  var hpost: Variant;
  var hjuso: Variant;
  var phone: Variant;
  var hospinm: Variant;
  var job: Variant;
  var buseo: Variant;
  var phoneno2: Variant): LongInt;
function wms_dta_mailt01(v_recid: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
function wms_dta_mail(v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string): LongInt;
function pannt_delete: LongInt;
function wms_dta_mail_i1(v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer): LongInt;
function wms_dta_pann(v_workdate: string;
  v_userid: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_gubun: string): LongInt;
function wms_dta_pann_text(v_workdate: string;
  v_userid: string;
  var atext: Variant): LongInt;
function wms_dta_send(v_userid: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var a_recid: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var recdate: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
function wms_dta_pannt(v_gubun: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var enddate: Variant;
  var a_userid: Variant;
  var a_count9: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
function wms_dta_mail_text(v_workdate: string;
  v_userid: string;
  var atext: Variant): LongInt;
function wms_dta_file_s(v_table: string;
  v_workdate: string;
  v_userid: string;
  var filename: Variant;
  var extension: Variant;
  var attachfile_size: Longint;
  var attachfile: Pointer): LongInt;
function wms_dta_mailt02(v_recid: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var recdate: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
function wms_dta_mail_i2(v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string): LongInt;
function smr_dta_mail_cnt(v_recid: string;
  var outvars_0: Variant): LongInt;
function sql_rows_poswms(maxrows: Longint): LongInt;
function wms_dta_send_del(v_workdate: string;
  v_userid: string;
  v_recid: string): LongInt;

function wms_dta_selmailacct(v_userid: string;
  var mailacct: Variant): LongInt;

function pos_dta_posfpann_i01(v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer): LongInt;

function wms_dta_mail_del(v_workdate: string;
  v_userid: string): LongInt;

function wms_dta_codeptmt_qry01(
  var grpgubn: Variant;
  var meddept: Variant;
  var deptname: Variant): LongInt;

function wms_dta_cousermt_qry01(
  i_meddept: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;

function wms_dta_cousermt_qry02(
  i_groupw: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;

function wms_dta_cousermt_qry03(
  i_hname: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;

implementation

uses DataModuleUnit, POSUMAIN;

function sql_prepare_poswms(db: string;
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
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'db',db);
   dce_push_char_NStr(socket,'login',login);
   dce_push_char_NStr(socket,'pwd',pwd);
   dce_table := dce_submit('poswms','sql_prepare_poswms',socket);
  end;
  sql_prepare_poswms := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

function sql_rows_poswms(maxrows: Longint): LongInt; {
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_long(socket,'maxrows',maxrows);
   dce_table := dce_submit('poswms','sql_rows_poswms',socket);
  end;
  sql_rows_poswms := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

function sql_set_max_rows_poswms(maxrows: Longint): LongInt; {
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_long(socket,'maxrows',maxrows);
   dce_table := dce_submit('poswms','sql_set_max_rows_poswms',socket);
  end;
  sql_set_max_rows_poswms := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

{##########################################
###   수신자 이름으로 조회
##########################################}

function wms_dta_recid(v_hname: string;
  var a_userid: Variant;
  var b_deptname: Variant;
  var a_hname: Variant): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select a.userid,' +
        '	    CASE isnull(rtrim(a.meddept), ''*'') WHEN ''*'' THEN c.grpname ELSE b.deptname END deptname, ' +
        '     a.hname ' +
        '  FROM cousermt a, codeptmt b, cogrpwmt c' +
        '  WHERE a.hname LIKE :in_hname + ''%'' ' +
        '    AND b.meddept =* a.meddept ' +
        '    AND c.groupw =* a.groupw '
      );
      ParamByName('in_hname').Value := v_hname;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_userid := VarArrayCreate([0, Result - 1], varVariant);
          b_deptname := VarArrayCreate([0, Result - 1], varVariant);
          a_hname := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            a_userid[i] := Fields[0].AsString;
            b_deptname[i] := Fields[1].AsString;
            a_hname[i] := Fields[2].AsString;

            Next();
          end;
        end;
      except
        on E: EDBEngineError do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_hname',v_hname);
   dce_table := dce_submit('poswms','wms_dta_recid',socket);
  end;
  wms_dta_recid := dce_pop_long(dce_table,'dce_result');
  rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
  rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
  dce_table_destroy(dce_table);
 }
end;

{##########################################
###   수신자 이름으로 조회02(일부로)
##########################################}

function wms_dta_recid02(v_hname: string;
  v_hosptype: string;
  var a_hname: Variant;
  var a_userid: Variant;
  var a_deptcode: Variant;
  var b_deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select a.hname ,' +
        '       a.userid,' +
        //'       a.meddept, ' +
        '       NULL, ' + //a.deptcode,' +
        '       b.deptname' +
        ' from   cousermt a , codeptmt b' +
        ' where  a.hname  like :v_hname + ''%'' ' +
        ' and    a.hosptype = :v_hosptype ' +
        ' and    b.meddept =* a.meddept ' +
        //' and    b.deptcode =* a.workdept' +
        ' order by a.hname'
        );
      ParamByName('v_hname').Value := v_hname;
      ParamByName('v_hosptype').Value := v_hosptype;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_hname := VarArrayCreate([0, Result - 1], varVariant);
          a_userid := VarArrayCreate([0, Result - 1], varVariant);
          a_deptcode := VarArrayCreate([0, Result - 1], varVariant);
          b_deptname := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            a_hname[i] := Fields[0].AsString;
            a_userid[i] := Fields[1].AsString;
            a_deptcode[i] := Fields[2].AsString;
            b_deptname[i] := Fields[3].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function wms_dta_pann(v_workdate: string;
  v_userid: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_gubun: string): LongInt;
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
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_workdate',v_workdate);
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
   dce_push_char_NStr(socket,'v_enddate',v_enddate);
   dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
   dce_push_char_NStr(socket,'v_text',v_text);
   dce_push_char_NStr(socket,'v_gubun',v_gubun);
   dce_table := dce_submit('poswms','wms_dta_pann',socket);
  end;
  wms_dta_pann := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

function pos_dta_posfpann_i01(v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'insert into mdxpannt(' +
        '       workdate,' +
        '       userid,' +
        '       gubun,' +
        '       fromdate,' +
        '       enddate,' +
        '       count1,' +
        '       rsltname,' +
        '       text,' +
        '       filename,' +
        '       extension,' +
        '       attachfile)' +
        ' values( convert(datetime, :v_workdate),' +
        '        :v_userid,' +
        '        :v_gubun, ' +
        '        convert(datetime, :v_fromdate),' +
        '        convert(datetime, :v_enddate),' +
        '        0,' +
        '        :v_rsltname, ' +
        '        :v_text,' +
        '        :v_filename,' +
        '        :v_extension,' +
        '        :v_attachfile)'
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      ParamByName('v_gubun').Value := v_gubun;
      ParamByName('v_fromdate').Value := v_fromdate;
      ParamByName('v_enddate').Value := v_enddate;
      ParamByName('v_rsltname').Value := v_rsltname;
      ParamByName('v_text').Value := v_text;
      ParamByName('v_filename').Value := v_filename;
      ParamByName('v_extension').Value := v_extension;
      ParamByName('v_attachfile').SetBlobData(v_attachfile, v_attachfile_size);
      try
        ExecSQL();

        Result := 1;
      except
        on E: EDBEngineError do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_workdate',v_workdate);
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_push_char_NStr(socket,'v_gubun',v_gubun);
   dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
   dce_push_char_NStr(socket,'v_enddate',v_enddate);
   dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
   dce_push_char_NStr(socket,'v_text',v_text);
   dce_push_char_NStr(socket,'v_filename',v_filename);
   dce_push_char_NStr(socket,'v_extension',v_extension);
   dce_push_long(socket,'v_attachfile_size',v_attachfile_size);
   dce_push_void_Dstr(socket,'v_attachfile',v_attachfile, Longint(v_attachfile_size));
   dce_table := dce_submit('poswms','pos_dta_posfpann_i01',socket);
  end;
  pos_dta_posfpann_i01 := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

function pos_dta_posfpann_i02(v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'insert into mdxpannt(' +
        '        workdate,' +
        '        userid,' +
        '        gubun,' +
        '        fromdate,' +
        '        enddate,' +
        '        count1,' +
        '        rsltname, ' +
        '        text)' +
        '  values( convert(datetime, :v_workdate),' +
        '        :v_userid,' +
        '        :v_gubun, ' +
        '        convert(datetime, :v_fromdate),' +
        '        convert(datetime, :v_enddate),' +
        '        0,' +
        '        :v_rsltname, ' +
        '        :v_text)'
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      ParamByName('v_gubun').Value := v_gubun;
      ParamByName('v_fromdate').Value := v_fromdate;
      ParamByName('v_enddate').Value := v_enddate;
      ParamByName('v_rsltname').Value := v_rsltname;
      ParamByName('v_text').AsMemo := v_text;
      try
        ExecSQL();

        Result := 1;
      except
        on E: EDBEngineError do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_workdate',v_workdate);
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_push_char_NStr(socket,'v_gubun',v_gubun);
   dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
   dce_push_char_NStr(socket,'v_enddate',v_enddate);
   dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
   dce_push_char_NStr(socket,'v_text',v_text);
   dce_table := dce_submit('poswms','pos_dta_posfpann_i02',socket);
  end;
  pos_dta_posfpann_i02 := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

{##########################################
###   게시판 삭제
##########################################}

function wms_dta_pann_del(v_workdate: string;
  v_userid: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'delete from mdxpannt' +
        '  where  workdate = convert(datetime, :v_workdate ) ' +
        '  and    userid   = :v_userid '
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   게시판 내용보기
##########################################}

function wms_dta_pann_text(v_workdate: string;
  v_userid: string;
  var atext: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select text' +
        ' from   mdxpannt' +
        ' where  workdate = convert(datetime, :v_workdate ) ' +
        ' and    userid   = :v_userid '
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          atext := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            atext[i] := Fields[0].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   게시판 조회 건수 증가
##########################################}

function wms_dta_pann_up(v_workdate: string;
  v_userid: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'update mdxpannt' +
        ' set    count9 = count9 + 1' +
        ' where  workdate = convert(datetime, :v_workdate ) ' +
        ' and    userid   = :v_userid '
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function pannt_delete: LongInt; {
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_table := dce_submit('poswms','pannt_delete',socket);
  end;
  pannt_delete := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

{##########################################
###   게시판 초기화면
##########################################}

function wms_dta_pannt(v_gubun: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var enddate: Variant;
  var a_userid: Variant;
  var a_count9: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select convert(char(10), a.workdate, 111)+'' ''+' +
        '       convert(char(8), a.workdate, 108) workdate,' +
        '       a.rsltname,' +
        '       b.hname,' +
        '       c.deptname,' +
        '       convert(char(10), a.enddate, 111) enddate,' +
        '       a.userid,' +
        '       a.count9,' +
        '       a.filename,' +
        '       a.extension' +
        ' from   mdxpannt a , cousermt b, codeptmt c' +
        ' where  a.gubun = :v_gubun and' +
        '        a.enddate >= dateadd(dd, -1, getdate()) and' +
        '        b.userid  = a.userid  and' +
        '        c.meddept = b.meddept ' +
        //'        c.deptcode =* b.workdept' +
        ' order  by a.workdate desc'
        );
      ParamByName('v_gubun').Value := v_gubun;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          workdate := VarArrayCreate([0, Result - 1], varVariant);
          a_rsltname := VarArrayCreate([0, Result - 1], varVariant);
          b_hname := VarArrayCreate([0, Result - 1], varVariant);
          c_deptname := VarArrayCreate([0, Result - 1], varVariant);
          enddate := VarArrayCreate([0, Result - 1], varVariant);
          a_userid := VarArrayCreate([0, Result - 1], varVariant);
          a_count9 := VarArrayCreate([0, Result - 1], varVariant);
          a_filename := VarArrayCreate([0, Result - 1], varVariant);
          a_extension := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            workdate[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            b_hname[i] := Fields[2].AsString;
            c_deptname[i] := Fields[3].AsString;
            enddate[i] := Fields[4].AsString;
            a_userid[i] := Fields[5].AsString;
            a_count9[i] := Fields[6].AsString;
            a_filename[i] := Fields[7].AsString;
            a_extension[i] := Fields[8].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function wms_dta_mail(v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string): LongInt;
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
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_workdate',v_workdate);
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_push_char_NStr(socket,'v_recid',v_recid);
   dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
   dce_push_char_NStr(socket,'v_text',v_text);
   dce_table := dce_submit('poswms','wms_dta_mail',socket);
  end;
  wms_dta_mail := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

{##########################################
###   우편함 초기화면(미수신)
##########################################}

function wms_dta_mailt01(v_recid: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select convert(char(10), a.workdate, 111) + '' '' +' +
        '       convert(char(8), a.workdate, 108) workdate,' +
        '       a.rsltname,' +
        '       b.hname,' +
        '       c.deptname,' +
        '       a.userid,' +
        '       a.filename,' +
        '       a.extension' +
        ' from   mdxmailt a , cousermt b, codeptmt c' +
        ' where  recid     = :v_recid ' +
        ' and    recdate   is null' +
        ' and    b.userid   = a.userid' +
        ' and    c.meddept = b.meddept ' +
        //' and    c.deptcode =* b.workdept' +
        ' order  by a.workdate desc'
        );
      ParamByName('v_recid').Value := v_recid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          workdate := VarArrayCreate([0, Result - 1], varVariant);
          a_rsltname := VarArrayCreate([0, Result - 1], varVariant);
          b_hname := VarArrayCreate([0, Result - 1], varVariant);
          c_deptname := VarArrayCreate([0, Result - 1], varVariant);
          a_userid := VarArrayCreate([0, Result - 1], varVariant);
          a_filename := VarArrayCreate([0, Result - 1], varVariant);
          a_extension := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            workdate[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            b_hname[i] := Fields[2].AsString;
            c_deptname[i] := Fields[3].AsString;
            a_userid[i] := Fields[4].AsString;
            a_filename[i] := Fields[5].AsString;
            a_extension[i] := Fields[6].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   우편함 초기화면(수신)
##########################################}

function wms_dta_mailt02(v_recid: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var recdate: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select convert(char(10), a.workdate, 111) + '' '' + ' +
        '       convert(char(8), a.workdate, 108) workdate,' +
        '       a.rsltname,' +
        '       b.hname,' +
        '       c.deptname,' +
        '       convert(char(10), a.recdate, 111) recdate,' +
        '       a.userid,' +
        '       a.filename,' +
        '       a.extension' +
        ' from   mdxmailt a , cousermt b, codeptmt c' +
        ' where  recid      = :v_recid ' +
        ' and    recdate    is not null  ' +
        ' and    a.userid   = b.userid   ' +
        ' and    c.meddept  = b.meddept ' +
        //' and    c.deptcode =* b.workdept' +
        ' order  by a.workdate desc'
        );
      ParamByName('v_recid').Value := v_recid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          workdate := VarArrayCreate([0, Result - 1], varVariant);
          a_rsltname := VarArrayCreate([0, Result - 1], varVariant);
          b_hname := VarArrayCreate([0, Result - 1], varVariant);
          c_deptname := VarArrayCreate([0, Result - 1], varVariant);
          recdate := VarArrayCreate([0, Result - 1], varVariant);
          a_userid := VarArrayCreate([0, Result - 1], varVariant);
          a_filename := VarArrayCreate([0, Result - 1], varVariant);
          a_extension := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            workdate[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            b_hname[i] := Fields[2].AsString;
            c_deptname[i] := Fields[3].AsString;
            recdate[i] := Fields[4].AsString;
            a_userid[i] := Fields[5].AsString;
            a_filename[i] := Fields[6].AsString;
            a_extension[i] := Fields[7].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   우편함 수신상태 바꾸기
##########################################}

function wms_dta_mailt03(v_recdate: string;
  v_workdate: string;
  v_recid: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'update mdxmailt' +
        ' set    recdate  = convert(datetime, :v_recdate )' +
        ' where  workdate = convert(datetime, :v_workdate ) ' +
        ' and    recid    = :v_recid '
        );
      ParamByName('v_recdate').Value := v_recdate;
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_recid').Value := v_recid;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   우편함 삭제
##########################################}

function wms_dta_mail_del(v_workdate: string;
  v_userid: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'delete from mdxmailt' +
        ' where  workdate = convert(datetime, :v_workdate ) ' +
        ' and    userid   = :v_userid '
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   우편함 내용보기
##########################################}

function wms_dta_mail_text(v_workdate: string;
  v_userid: string;
  var atext: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select text' +
        ' from   mdxmailt' +
        ' where  workdate = convert(datetime, :v_workdate ) ' +
        ' and    userid   = :v_userid '
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      try
        Open();
        FetchAll();
        
        Result := RecordCount;
        if Result > 0 then begin
          atext := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            atext[i] := Fields[0].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   첨부 화일 보기
##########################################}

function wms_dta_file_s(v_table: string;
  v_workdate: string;
  v_userid: string;
  var filename: Variant;
  var extension: Variant;
  var attachfile_size: Longint;
  var attachfile: Pointer): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select filename, ' +
        '       extension ,' +
        '       attachfile' +
        ' from   ' + v_table +
        ' where  workdate = convert(datetime, :v_workdate ) ' +
        ' and    userid   = :v_userid '
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          filename := VarArrayCreate([0, 0], varVariant);
          extension := VarArrayCreate([0, 0], varVariant);

          filename[0] := Fields[0].AsString;
          extension[0] := Fields[1].AsString;

          if Fields[2].GetData(attachfile) then
            attachfile_size := Fields[2].DataSize
          else
            attachfile_size := 0;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   우편함입력 - 첨부 파일 포함1
##########################################}

function wms_dta_mail_i1(v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'insert into mdxmailt(' +
        '        workdate,' +
        '        userid,' +
        '        receid,' +
        '        rsltname,' +
        '        text,' +
        '        filename,' +
        '        extension,' +
        '        attachfile)' +
        ' values( convert(datetime, :in_workdate),' +
        '        :in_userid,' +
        '        :in_recid, ' +
        '        :in_rsltname, ' +
        '        :in_text,' +
        '        :in_filename,' +
        '        :in_extension,' +
        '        :in_attachfile)'
        );
      ParamByName('in_workdate').Value := v_workdate;
      ParamByName('in_userid').Value := v_userid;
      ParamByName('in_recid').Value := v_recid;
      ParamByName('in_rsltname').Value := v_rsltname;
      ParamByName('in_text').Value := v_text;
      ParamByName('in_filename').Value := v_filename;
      ParamByName('in_extension').Value := v_extension;
      ParamByName('in_attachfile').SetBlobData(v_attachfile, v_attachfile_size);
      try
        ExecSQL();

        Result := 1;
      except
        on E: EDBEngineError do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_workdate',v_workdate);
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_push_char_NStr(socket,'v_recid',v_recid);
   dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
   dce_push_char_NStr(socket,'v_text',v_text);
   dce_push_char_NStr(socket,'v_filename',v_filename);
   dce_push_char_NStr(socket,'v_extension',v_extension);
   dce_push_long(socket,'v_attachfile_size',v_attachfile_size);
   dce_push_void_Dstr(socket,'v_attachfile',v_attachfile, Longint(v_attachfile_size));
   dce_table := dce_submit('poswms','wms_dta_mail_i1',socket);
  end;
  wms_dta_mail_i1 := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

{##########################################
###   우편함입력 - 첨부 파일 포함 안함
##########################################}

function wms_dta_mail_i2(v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string): LongInt;
{
var
 dce_table : PTable;
 socket : Integer;
 rv     : Integer;
}
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'insert into mdxmailt(' +
        '        workdate,' +
        '        userid,' +
        '        receid,' +
        '        rsltname,' +
        '        text)' +
        ' values ( convert(datetime, :in_workdate),' +
        '        :in_userid,' +
        '        :in_recid, ' +
        '        :in_rsltname, ' +
        '        :in_text)'
        );
      ParamByName('in_workdate').Value := v_workdate;
      ParamByName('in_userid').Value := v_userid;
      ParamByName('in_recid').Value := v_recid;
      ParamByName('in_rsltname').Value := v_rsltname;
      ParamByName('in_text').Value := v_text;
      try
        ExecSQL();

        Result := 1;
      except
        on E: EDBEngineError do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
  {
  dce_table := nil;
  dce_checkver(2,0);
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_workdate',v_workdate);
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_push_char_NStr(socket,'v_recid',v_recid);
   dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
   dce_push_char_NStr(socket,'v_text',v_text);
   dce_table := dce_submit('poswms','wms_dta_mail_i2',socket);
  end;
  wms_dta_mail_i2 := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

function smr_dta_mail_cnt(v_recid: string;
  var outvars_0: Variant): LongInt;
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
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_recid',v_recid);
   dce_table := dce_submit('poswms','smr_dta_mail_cnt',socket);
  end;
  smr_dta_mail_cnt := dce_pop_long(dce_table,'dce_result');
  rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
  dce_table_destroy(dce_table);
 }
end;

{##########################################
### 발신함 초기화면
##########################################}

function wms_dta_send(v_userid: string;
  var workdate: Variant;
  var a_rsltname: Variant;
  var a_recid: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var recdate: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select convert(char(10), a.workdate, 111) + '' '' + ' +
        '       convert(char(8), a.workdate, 108) workdate,' +
        '       a.rsltname,' +
        '       a.receid,' +
        '       b.hname,' +
        '       c.deptname,' +
        '       convert(char(10), a.recedate, 111) recdate,' +
        '       a.filename,' +
        '       a.extension' +
        ' from   mdxmailt a , cousermt b, codeptmt c' +
        ' where  a.userid  = :v_userid ' +
        ' and    b.userid = a.receid ' +
        ' and    c.meddept =* b.meddept ' +
        //' and    c.deptcode =* b.workdept' +
        ' order  by a.workdate desc'
        );
      ParamByName('v_userid').Value := v_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          workdate := VarArrayCreate([0, Result - 1], varVariant);
          a_rsltname := VarArrayCreate([0, Result - 1], varVariant);
          a_recid := VarArrayCreate([0, Result - 1], varVariant);
          b_hname := VarArrayCreate([0, Result - 1], varVariant);
          c_deptname := VarArrayCreate([0, Result - 1], varVariant);
          recdate := VarArrayCreate([0, Result - 1], varVariant);
          a_filename := VarArrayCreate([0, Result - 1], varVariant);
          a_extension := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            workdate[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            a_recid[i] := Fields[2].AsString;
            b_hname[i] := Fields[3].AsString;
            c_deptname[i] := Fields[4].AsString;
            recdate[i] := Fields[5].AsString;
            a_filename[i] := Fields[6].AsString;
            a_extension[i] := Fields[7].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{##########################################
###   발신함 삭제
##########################################}

function wms_dta_send_del(v_workdate: string;
  v_userid: string;
  v_recid: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'delete from mdxmailt' +
        ' where  workdate = convert(datetime, :v_workdate ) ' +
        ' and    userid   = :v_userid ' +
        ' and    receid    = :v_recid '
        );
      ParamByName('v_workdate').Value := v_workdate;
      ParamByName('v_userid').Value := v_userid;
      ParamByName('v_recid').Value := v_recid;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function wms_dta_upmailacct(v_mailacct: string;
  v_userid: string): LongInt;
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
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_mailacct',v_mailacct);
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_table := dce_submit('poswms','wms_dta_upmailacct',socket);
  end;
  wms_dta_upmailacct := dce_pop_long(dce_table,'dce_result');
  dce_table_destroy(dce_table);
 }
end;

function wms_dta_selmailacct(v_userid: string;
  var mailacct: Variant): LongInt;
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
  socket := dce_findserver('poswms');
  if (socket > -1) then begin
   dce_push_char_NStr(socket,'v_userid',v_userid);
   dce_table := dce_submit('poswms','wms_dta_selmailacct',socket);
  end;
  wms_dta_selmailacct := dce_pop_long(dce_table,'dce_result');
  rv := dce_pop_Narr(dce_table,'mailacct',mailacct);
  dce_table_destroy(dce_table);
 }
end;

{##########################################
###   사용자ID로 이름/부서를 가져온다.
##########################################}

function pos_dta_hname(v_userid: string;
  var a_hname: Variant;
  var b_deptname: Variant;
  var c_hospname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select a.hname,' +
          '       b.deptname,' +
          '       c.hospname' +
          ' from   cousermt a, codeptmt b, aiediift c ' +
          ' where  a.userid   =  :v_userid ' +
          ' and    a.meddept *= b.meddept ' +
          ' and    a.hosptype = c.hosptype '
        //' and    b.deptcode =* a.workdept'
        );
      ParamByName('v_userid').Value := v_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_hname := VarArrayCreate([0, Result - 1], varVariant);
          b_deptname := VarArrayCreate([0, Result - 1], varVariant);
          c_hospname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            a_hname[i] := Fields[0].AsString;
            b_deptname[i] := Fields[1].AsString;
            c_hospname[i] := Fields[2].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function cocodemt_sel(var commcode: Variant;
  var codename: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT hosptype, hospname ' +
        '  FROM aiediift ' +
        '  ORDER BY hosptype '
        {
        'select   commcode,' +
        '          codename' +
        ' from     cocodemt' +
        ' where    codegubn = ''901''' +
        ' order by commcode'
        }
        );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          commcode := VarArrayCreate([0, Result - 1], varVariant);
          codename := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            commcode[i] := Fields[0].AsString;
            codename[i] := Fields[1].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{###########################################################
## 전화번호부
###########################################################}

function gazipnot_sel(zipcode: string;
  var zipnm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select  zipnm' +
        ' from    gazipnot' +
        ' where   zipcode = :zipcode '
        );
      ParamByName('zipcode').Value := zipcode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          zipnm := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            zipnm[i] := Fields[0].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{###########################################################
## 직원정보조회
###########################################################}

function gamast1t_sel(hosptype: string;
  hname: string;
  var empno: Variant;
  var aname: Variant;
  var htel: Variant;
  var ctel: Variant;
  var hpost: Variant;
  var hjuso: Variant;
  var phone: Variant;
  var hospinm: Variant;
  var job: Variant;
  var buseo: Variant;
  var phoneno2: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select a.empno     empno,' +
        '       a.hname     name,' +
        '       a.telno     htel,' +
        '       a.depttelno ctel,' +
        '       a.zipno     hpost,' +
        '       a.address   hjuso,' +
        '       a.bptelno   phone,' +
        '       b.codename  hospinm,' +
        '       c.codename  job,' +
        '       d.deptname  buseo,' +
        '       a.handtelno phoneno2' +
        ' from   gamast1t a, cocodemt b, gacomcdt c, codeptmt d' +
        ' where  a.hosptype  like :hosptype + ''%''' +
        '       and a.hname like :hname + ''%''' +
        '       and b.codegubn = ''901''' +
        '       and b.commcode =* a.hosptype' +
        '       and c.codegubn = ''06''' +
        '       and c.commcode =* a.jobcode' +
        '       and d.meddept  =  a.meddept' +
        //'       and d.deptcode =* a.deptcode ' +
        '     order by a.hname'
        );
      ParamByName('hosptype').Value := hosptype;
      ParamByName('hname').Value := hname;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          empno := VarArrayCreate([0, Result - 1], varVariant);
          aname := VarArrayCreate([0, Result - 1], varVariant);
          htel := VarArrayCreate([0, Result - 1], varVariant);
          ctel := VarArrayCreate([0, Result - 1], varVariant);
          hpost := VarArrayCreate([0, Result - 1], varVariant);
          hjuso := VarArrayCreate([0, Result - 1], varVariant);
          phone := VarArrayCreate([0, Result - 1], varVariant);
          hospinm := VarArrayCreate([0, Result - 1], varVariant);
          job := VarArrayCreate([0, Result - 1], varVariant);
          buseo := VarArrayCreate([0, Result - 1], varVariant);
          phoneno2 := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            empno[i] := Fields[0].AsString;
            aname[i] := Fields[1].AsString;
            htel[i] := Fields[2].AsString;
            ctel[i] := Fields[3].AsString;
            hpost[i] := Fields[4].AsString;
            hjuso[i] := Fields[5].AsString;
            phone[i] := Fields[6].AsString;
            hospinm[i] := Fields[7].AsString;
            job[i] := Fields[8].AsString;
            buseo[i] := Fields[9].AsString;
            phoneno2[i] := Fields[10].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{###########################################################
## 직원정보조회2
###########################################################}

function gamast1t_sel2(empno: string;
  var htel: Variant;
  var ctel: Variant;
  var hpost: Variant;
  var hjuso: Variant;
  var phone: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'select  telno     htel,' +
        '      depttelno ctel,' +
        '      zipno     hpost,' +
        '      address   hjuso,' +
        '      bptelno   phone' +
        ' from    gamast1t' +
        ' where   empno = :empno '
        );
      ParamByName('empno').Value := empno;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          htel := VarArrayCreate([0, Result - 1], varVariant);
          ctel := VarArrayCreate([0, Result - 1], varVariant);
          hpost := VarArrayCreate([0, Result - 1], varVariant);
          hjuso := VarArrayCreate([0, Result - 1], varVariant);
          phone := VarArrayCreate([0, Result - 1], varVariant);
          for i := 0 to Result - 1 do begin
            htel[i] := Fields[0].AsString;
            ctel[i] := Fields[1].AsString;
            hpost[i] := Fields[2].AsString;
            hjuso[i] := Fields[3].AsString;
            phone[i] := Fields[4].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

{#########################################################
###   개인신상변경
#########################################################}

function gamast1t_up(v_depttelno: string;
  v_bptelno: string;
  v_telno: string;
  v_zipno: string;
  v_address: string;
  v_handtelno: string;
  v_empno: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'update gamast1t' +
        ' set    depttelno = :v_depttelno ,' +
        '        bptelno   = :v_bptelno ,' +
        '        telno     = :v_telno ,' +
        '        zipno     = :v_zipno ,' +
        '        address   = :v_address ,' +
        '        handtelno = :v_handtelno ' +
        ' where  empno     = :v_empno '
        );
      ParamByName('v_depttelno').Value := v_depttelno;
      ParamByName('v_bptelno').Value := v_bptelno;
      ParamByName('v_telno').Value := v_telno;
      ParamByName('v_zipno').Value := v_zipno;
      ParamByName('v_address').Value := v_address;
      ParamByName('v_handtelno').Value := v_handtelno;
      ParamByName('v_empno').Value := v_empno;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function wms_dta_codeptmt_qry01(
  var grpgubn: Variant;
  var meddept: Variant;
  var deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT ''M'', meddept, deptname' +  // 진료과
          '  FROM codeptmt' +
          ' UNION ALL' +
          ' SELECT ''W'', groupw, grpname' +   // 사용자그룹
          '  FROM cogrpwmt' +
          ' ORDER BY 1, 2'
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          grpgubn := VarArrayCreate([0, Result-1], varVariant);
          meddept := VarArrayCreate([0, Result-1], varVariant);
          deptname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            grpgubn[i] := Fields[0].AsString;
            meddept[i] := Fields[1].AsString;
            deptname[i] := Fields[2].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function wms_dta_cousermt_qry01(
  i_meddept: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT a.userid, a.hname, b.deptname ' +
        '  FROM cousermt a, codeptmt b ' +
        '  WHERE a.meddept = :i_meddept ' +
        '    AND a.meddept = b.meddept '
      );
      ParamByName('i_meddept').Value := i_meddept;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          userid := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          deptname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            userid[i] := Fields[0].AsString;
            hname[i] := Fields[1].AsString;
            deptname[i] := Fields[2].AsString;
            
            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function wms_dta_cousermt_qry02(
  i_groupw: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT a.userid, a.hname, b.grpname ' +
        '  FROM cousermt a, cogrpwmt b ' +
        '  WHERE a.groupw = :i_groupw ' +
        '    AND a.groupw = b.groupw '
      );
      ParamByName('i_groupw').Value := i_groupw;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          userid := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          deptname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            userid[i] := Fields[0].AsString;
            hname[i] := Fields[1].AsString;
            deptname[i] := Fields[2].AsString;
            
            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function wms_dta_cousermt_qry03(
  i_hname: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT userid, hname, ' +
          //'       CASE isnull(a.meddept, ''*'') WHEN ''*'' THEN ''W'' ELSE ''M'' END grpgubn,' +
          //'       CASE isnull(a.meddept, ''*'') WHEN ''*'' THEN c.groupw ELSE a.meddept END meddept,' +
          '       CASE isnull(a.meddept, ''*'') WHEN ''*'' THEN c.grpname ELSE b.deptname END deptname' +
          '  FROM cousermt a, codeptmt b, cogrpwmt c' +
          '  WHERE a.hname LIKE :i_hname + ''%'' ' +
          '    AND b.meddept =* a.meddept ' +
          '    AND c.groupw =* a.groupw '
      );
      ParamByName('i_hname').Value := i_hname;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          userid := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          deptname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            userid[i] := Fields[0].AsString;
            hname[i] := Fields[1].AsString;
            deptname[i] := Fields[2].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

end.

