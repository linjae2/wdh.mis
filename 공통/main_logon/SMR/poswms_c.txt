unit poswms_c;

interface 

uses SysUtils, Classes;

function pos_dta_mdxdongt_s01(v_userid: String;
	var titlename: Variant;
	var idlist: Variant;
	var nmlist: Variant;
	var deptcode: Variant;
	var deptname: Variant): LongInt;
function pos_dta_pann_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
function wms_dta_mailt_u03(v_recdate: String;
	v_workdate: String;
	v_userid: String;
	v_recid: String): LongInt;
function pos_dta_mdxdongt_i01(userid: String;
	titlename: String;
	idlist: String;
	nmlist: String;
	deptcode: String;
	deptname: String): LongInt;
function sql_prepare_poswms(db: String;
	login: String;
	pwd: String): LongInt;
function pos_dta_posfpann_i02(v_workdate: String;
	v_userid: String;
	v_gubun: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String): LongInt;
function pos_dta_pannt(v_gubun: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var enddate: Variant;
	var a_userid: Variant;
	var a_count9: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function gamast1t_sel2(empno: String;
	var htel: Variant;
	var ctel: Variant;
	var hpost: Variant;
	var hjuso: Variant;
	var phone: Variant): LongInt;
function pos_dta_file_sfile(v_workdate: String;
	v_userid: String;
	var filename: Variant;
	var extension: Variant;
	var attachfile_size: Longint;
	var attachfile: Pointer): LongInt;
function wms_dta_mailt_s01(v_recid: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function wms_dta_upmailacct(v_mailacct: String;
	v_userid: String): LongInt;
function gamast1t_up(v_depttelno: String;
	v_bptelno: String;
	v_telno: String;
	v_zipno: String;
	v_address: String;
	v_handtelno: String;
	v_empno: String): LongInt;
function wms_dta_mailt_s02(v_recid: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var recdate: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function pos_pannt_delete: LongInt;
function wms_dta_recid02(v_hname: String;
	v_hosptype: String;
	var a_hname: Variant;
	var a_userid: Variant;
	var a_deptcode: Variant;
	var b_deptname: Variant): LongInt;
function wms_dta_mail_cnt(v_recid: String;
	var outvars_0: Variant): LongInt;
function wms_dta_mail_del01(v_todate: string): LongInt;
function cocodemt_sel(var commcode: Variant;
	var codename: Variant): LongInt;
function pos_dta_pann_del(v_workdate: String;
	v_userid: String): LongInt;
function gazipnot_sel(zipcode: String;
	var zipnm: Variant): LongInt;
function pos_dta_hname(v_userid: String;
	var a_hname: Variant;
	var b_deptname: Variant): LongInt;
function pos_dta_pann_up(v_workdate: String;
	v_userid: String): LongInt;
function wms_dta_file_sfile(v_workdate: String;
	v_userid: String;
	v_recid: String;
	var filename: Variant;
	var extension: Variant;
	var attachfile_size: Longint;
	var attachfile: Pointer): LongInt;
function wms_dta_mail_stext(v_workdate: String;
	v_userid: String;
	v_recid: String;
	var text: Variant): LongInt;
function wms_dta_recid(v_hname: String;
	var a_userid: Variant;
	var b_deptname: Variant): LongInt;
function sql_set_max_rows_poswms(maxrows: Longint): LongInt;
function gamast1t_sel(hosptype: String;
	hname: String;
	var empno: Variant;
	var name: Variant;
	var htel: Variant;
	var ctel: Variant;
	var hpost: Variant;
	var hjuso: Variant;
	var phone: Variant;
	var hospinm: Variant;
	var job: Variant;
	var buseo: Variant;
	var phoneno2: Variant): LongInt;
function wms_dta_mail_i1(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String;
	v_filename: String;
	v_extension: String;
	v_attachfile_size: Longint;
	v_attachfile: Pointer): LongInt;
function pos_dta_mdxdongt_d01(v_userid: String;
	tilename: String): LongInt;
function wms_dta_send(v_userid: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var a_recid: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var recdate: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function wms_dta_mail_i2(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
function sql_rows_poswms(maxrows: Longint): LongInt;
function wms_dta_send_del(v_workdate: String;
	v_userid: String;
	v_recid: String): LongInt;
function wms_dta_selmailacct(v_userid: String;
	var mailacct: Variant): LongInt;
function pos_dta_posfpann_i01(v_workdate: String;
	v_userid: String;
	v_gubun: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String;
	v_filename: String;
	v_extension: String;
	v_attachfile_size: Longint;
	v_attachfile: Pointer): LongInt;
function wms_dta_mail_del(v_workdate: String;
	v_userid: String;
	v_recid: String): LongInt;


implementation

uses DMUnit, ComFunc;

function sql_prepare_poswms(db: String;
	login: String;
	pwd: String): LongInt;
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

function sql_rows_poswms(maxrows: Longint): LongInt;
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
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('poswms','sql_rows_poswms',socket);
	end;
	sql_rows_poswms := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function sql_set_max_rows_poswms(maxrows: Longint): LongInt;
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
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('poswms','sql_set_max_rows_poswms',socket);
	end;
	sql_set_max_rows_poswms := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_posfpann_i01(v_workdate: String;
	v_userid: String;
	v_gubun: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String;
	v_filename: String;
	v_extension: String;
	v_attachfile_size: Longint;
	v_attachfile: Pointer): LongInt;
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

function pos_dta_posfpann_i02(v_workdate: String;
	v_userid: String;
	v_gubun: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String): LongInt;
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

function pos_dta_pann_del(v_workdate: String;
	v_userid: String): LongInt;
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
		dce_table := dce_submit('poswms','pos_dta_pann_del',socket);
	end;
	pos_dta_pann_del := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_pann_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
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
		dce_table := dce_submit('poswms','pos_dta_pann_text',socket);
	end;
	pos_dta_pann_text := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'text',text);
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_pann_up(v_workdate: String;
	v_userid: String): LongInt;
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
		dce_table := dce_submit('poswms','pos_dta_pann_up',socket);
	end;
	pos_dta_pann_up := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function pos_pannt_delete: LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete from   mdxpannt' +
          '  where enddate < getdate()'
      );
      try
        ExecSQL();

        Result := RowsAffected;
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

function pos_dta_pannt(v_gubun: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var enddate: Variant;
	var a_userid: Variant;
	var a_count9: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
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
		dce_push_char_NStr(socket,'v_gubun',v_gubun);
		dce_table := dce_submit('poswms','pos_dta_pannt',socket);
	end;
	pos_dta_pannt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'workdate',workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'enddate',enddate);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_count9',a_count9);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_hname(v_userid: String;
	var a_hname: Variant;
	var b_deptname: Variant): LongInt;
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
		dce_table := dce_submit('poswms','pos_dta_hname',socket);
	end;
	pos_dta_hname := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_hname',a_hname);
	rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_file_sfile(v_workdate: String;
	v_userid: String;
	var filename: Variant;
	var extension: Variant;
	var attachfile_size: Longint;
	var attachfile: Pointer): LongInt;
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
		dce_table := dce_submit('poswms','pos_dta_file_sfile',socket);
	end;
	pos_dta_file_sfile := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'filename',filename);
	rv := dce_pop_Narr(dce_table,'extension',extension);
	attachfile_size := dce_pop_long(dce_table,'attachfile_size');
	attachfile := dce_pop_void_Dstr(dce_table,'attachfile');
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_mailt_s01(v_recid: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_mailt_s01',socket);
	end;
	wms_dta_mailt_s01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'workdate',workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_mailt_s02(v_recid: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var recdate: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_mailt_s02',socket);
	end;
	wms_dta_mailt_s02 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'workdate',workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'recdate',recdate);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_mailt_u03(v_recdate: String;
	v_workdate: String;
	v_userid: String;
	v_recid: String): LongInt;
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
		dce_push_char_NStr(socket,'v_recdate',v_recdate);
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_table := dce_submit('poswms','wms_dta_mailt_u03',socket);
	end;
	wms_dta_mailt_u03 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_mail_del(v_workdate: String;
	v_userid: String;
	v_recid: String): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_mail_del',socket);
	end;
	wms_dta_mail_del := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_mail_stext(v_workdate: String;
	v_userid: String;
	v_recid: String;
	var text: Variant): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_mail_stext',socket);
	end;
	wms_dta_mail_stext := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'text',text);
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_file_sfile(v_workdate: String;
	v_userid: String;
	v_recid: String;
	var filename: Variant;
	var extension: Variant;
	var attachfile_size: Longint;
	var attachfile: Pointer): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_file_sfile',socket);
	end;
	wms_dta_file_sfile := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'filename',filename);
	rv := dce_pop_Narr(dce_table,'extension',extension);
	attachfile_size := dce_pop_long(dce_table,'attachfile_size');
	attachfile := dce_pop_void_Dstr(dce_table,'attachfile');
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_mail_i1(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String;
	v_filename: String;
	v_extension: String;
	v_attachfile_size: Longint;
	v_attachfile: Pointer): LongInt;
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

function wms_dta_mail_i2(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_mail_i2',socket);
	end;
	wms_dta_mail_i2 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_mail_cnt(v_recid: String;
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
		dce_table := dce_submit('poswms','wms_dta_mail_cnt',socket);
	end;
	wms_dta_mail_cnt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
}
end;

function wms_dta_mail_del01(v_todate: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'DELETE FROM mdxmailt ' +
        '  WHERE recedate IS NOT NULL ' +
        '    AND convert(date, recedate, 111) <= convert(date, :v_todate) '
      );
      ParamByName('v_todate').Value := v_todate;
      try
        ExecSQL();

        Result := RowsAffected;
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

function wms_dta_send(v_userid: String;
	var workdate: Variant;
	var a_rsltname: Variant;
	var a_recid: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var recdate: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_send',socket);
	end;
	wms_dta_send := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'workdate',workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'a_recid',a_recid);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'recdate',recdate);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_send_del(v_workdate: String;
	v_userid: String;
	v_recid: String): LongInt;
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
		dce_table := dce_submit('poswms','wms_dta_send_del',socket);
	end;
	wms_dta_send_del := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_upmailacct(v_mailacct: String;
	v_userid: String): LongInt;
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

function wms_dta_selmailacct(v_userid: String;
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

function wms_dta_recid(v_hname: String;
	var a_userid: Variant;
	var b_deptname: Variant): LongInt;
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
		dce_push_char_NStr(socket,'v_hname',v_hname);
		dce_table := dce_submit('poswms','wms_dta_recid',socket);
	end;
	wms_dta_recid := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
	dce_table_destroy(dce_table);
}	
end;

function wms_dta_recid02(v_hname: String;
	v_hosptype: String;
	var a_hname: Variant;
	var a_userid: Variant;
	var a_deptcode: Variant;
	var b_deptname: Variant): LongInt;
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
		dce_push_char_NStr(socket,'v_hname',v_hname);
		dce_push_char_NStr(socket,'v_hosptype',v_hosptype);
		dce_table := dce_submit('poswms','wms_dta_recid02',socket);
	end;
	wms_dta_recid02 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_hname',a_hname);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_deptcode',a_deptcode);
	rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
	dce_table_destroy(dce_table);
}	
end;

function cocodemt_sel(var commcode: Variant;
	var codename: Variant): LongInt;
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
		dce_table := dce_submit('poswms','cocodemt_sel',socket);
	end;
	cocodemt_sel := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'commcode',commcode);
	rv := dce_pop_Narr(dce_table,'codename',codename);
	dce_table_destroy(dce_table);
}	
end;

function gazipnot_sel(zipcode: String;
	var zipnm: Variant): LongInt;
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
		dce_push_char_NStr(socket,'zipcode',zipcode);
		dce_table := dce_submit('poswms','gazipnot_sel',socket);
	end;
	gazipnot_sel := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'zipnm',zipnm);
	dce_table_destroy(dce_table);
}	
end;

function gamast1t_sel(hosptype: String;
	hname: String;
	var empno: Variant;
	var name: Variant;
	var htel: Variant;
	var ctel: Variant;
	var hpost: Variant;
	var hjuso: Variant;
	var phone: Variant;
	var hospinm: Variant;
	var job: Variant;
	var buseo: Variant;
	var phoneno2: Variant): LongInt;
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
		dce_push_char_NStr(socket,'hosptype',hosptype);
		dce_push_char_NStr(socket,'hname',hname);
		dce_table := dce_submit('poswms','gamast1t_sel',socket);
	end;
	gamast1t_sel := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'empno',empno);
	rv := dce_pop_Narr(dce_table,'name',name);
	rv := dce_pop_Narr(dce_table,'htel',htel);
	rv := dce_pop_Narr(dce_table,'ctel',ctel);
	rv := dce_pop_Narr(dce_table,'hpost',hpost);
	rv := dce_pop_Narr(dce_table,'hjuso',hjuso);
	rv := dce_pop_Narr(dce_table,'phone',phone);
	rv := dce_pop_Narr(dce_table,'hospinm',hospinm);
	rv := dce_pop_Narr(dce_table,'job',job);
	rv := dce_pop_Narr(dce_table,'buseo',buseo);
	rv := dce_pop_Narr(dce_table,'phoneno2',phoneno2);
	dce_table_destroy(dce_table);
}	
end;

function gamast1t_sel2(empno: String;
	var htel: Variant;
	var ctel: Variant;
	var hpost: Variant;
	var hjuso: Variant;
	var phone: Variant): LongInt;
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
		dce_push_char_NStr(socket,'empno',empno);
		dce_table := dce_submit('poswms','gamast1t_sel2',socket);
	end;
	gamast1t_sel2 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'htel',htel);
	rv := dce_pop_Narr(dce_table,'ctel',ctel);
	rv := dce_pop_Narr(dce_table,'hpost',hpost);
	rv := dce_pop_Narr(dce_table,'hjuso',hjuso);
	rv := dce_pop_Narr(dce_table,'phone',phone);
	dce_table_destroy(dce_table);
}	
end;

function gamast1t_up(v_depttelno: String;
	v_bptelno: String;
	v_telno: String;
	v_zipno: String;
	v_address: String;
	v_handtelno: String;
	v_empno: String): LongInt;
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
		dce_push_char_NStr(socket,'v_depttelno',v_depttelno);
		dce_push_char_NStr(socket,'v_bptelno',v_bptelno);
		dce_push_char_NStr(socket,'v_telno',v_telno);
		dce_push_char_NStr(socket,'v_zipno',v_zipno);
		dce_push_char_NStr(socket,'v_address',v_address);
		dce_push_char_NStr(socket,'v_handtelno',v_handtelno);
		dce_push_char_NStr(socket,'v_empno',v_empno);
		dce_table := dce_submit('poswms','gamast1t_up',socket);
	end;
	gamast1t_up := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_mdxdongt_s01(v_userid: String;
	var titlename: Variant;
	var idlist: Variant;
	var nmlist: Variant;
	var deptcode: Variant;
	var deptname: Variant): LongInt;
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
		dce_table := dce_submit('poswms','pos_dta_mdxdongt_s01',socket);
	end;
	pos_dta_mdxdongt_s01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'titlename',titlename);
	rv := dce_pop_Narr(dce_table,'idlist',idlist);
	rv := dce_pop_Narr(dce_table,'nmlist',nmlist);
	rv := dce_pop_Narr(dce_table,'deptcode',deptcode);
	rv := dce_pop_Narr(dce_table,'deptname',deptname);
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_mdxdongt_i01(userid: String;
	titlename: String;
	idlist: String;
	nmlist: String;
	deptcode: String;
	deptname: String): LongInt;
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
		dce_push_char_NStr(socket,'userid',userid);
		dce_push_char_NStr(socket,'titlename',titlename);
		dce_push_char_NStr(socket,'idlist',idlist);
		dce_push_char_NStr(socket,'nmlist',nmlist);
		dce_push_char_NStr(socket,'deptcode',deptcode);
		dce_push_char_NStr(socket,'deptname',deptname);
		dce_table := dce_submit('poswms','pos_dta_mdxdongt_i01',socket);
	end;
	pos_dta_mdxdongt_i01 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function pos_dta_mdxdongt_d01(v_userid: String;
	tilename: String): LongInt;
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
		dce_push_char_NStr(socket,'tilename',tilename);
		dce_table := dce_submit('poswms','pos_dta_mdxdongt_d01',socket);
	end;
	pos_dta_mdxdongt_d01 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

end.

