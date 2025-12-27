unit wms_c;

interface 

uses SysUtils, Classes, ODET3020;

function wms_dta_upmailacct(v_mailacct: String;
	v_userid: String): LongInt;
function wms_dta_send(v_userid: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var to_char_a_recdate: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function wms_dta_pann(v_workdate: String;
	v_userid: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String;
	v_gubun: String): LongInt;
function wms_dta_wmsfmain_s01(v_userid: String;
	v_password: String;
	var va_pwupdtt: Variant;
	var va_sysdate: Variant): LongInt;
function wms_dta_wmsfmain_s02(var checkterm: Variant): LongInt;
function wms_dta_mailt02(v_recid: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var to_char_a_recdate: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function wms_dta_updpass(v_password: String;
	v_pwupdtt: String;
	v_userid: String): LongInt;
function wms_dta_wmsfmain_s03(v_userid: String;
	var a_rtblnm: Variant;
	var b_codename: Variant): LongInt;
function wms_dta_file_s(v_workdate: String;
	v_userid: String;
	var filename: Variant;
	var extension: Variant;
	var attachfile_size: Longint;
	var attachfile: Pointer): LongInt;
function wms_dta_mail_del(v_workdate: String;
	v_userid: String): LongInt;
function wms_dta_mail_i1(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String;
	v_filename: String;
	v_extension: String;
	v_attachfile_size: Longint;
	v_attachfile: Pointer): LongInt;
function wms_dta_send_del(v_workdate: String;
	v_userid: String): LongInt;
function sql_set_max_rows_wms(maxrows: Longint): LongInt;
function wms_dta_selmailacct(v_userid: String;
	var mailacct: Variant): LongInt;
function wms_dta_wmsfmain_i01(v_userid: String;
	v_lstlogdt: String;
	v_execfile: String;
	v_workdate: String): LongInt;
function wms_dta_mail(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
function sql_prepare_wms(db: String;
	login: String;
	pwd: String): LongInt;
function wms_dta_pann_up(v_workdate: String;
	v_userid: String): LongInt;
function pos_dta_hname(v_userid: String;
	var a_hname: Variant;
	var b_deptname: Variant): LongInt;
function wms_dta_pannt(v_gubun: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var to_char_a_enddate: Variant;
	var a_userid: Variant;
	var a_count9: Variant): LongInt;
function sql_rows_wms(maxrows: Longint): LongInt;
function wms_dta_mail_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
function wms_dta_mailt03(v_recdate: String;
	v_workdate: String;
	v_userid: String): LongInt;
function wms_dta_mailt01(v_recid: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function wms_dta_pann_del(v_workdate: String;
	v_userid: String): LongInt;
function wms_dta_mail_i2(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
function wms_dta_pann_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
function wms_dta_recid(v_hname: String;
	var a_userid: Variant;
	var b_deptname: Variant): LongInt;


implementation

function sql_prepare_wms(db: String;
	login: String;
	pwd: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'db',db);
		dce_push_char_NStr(socket,'login',login);
		dce_push_char_NStr(socket,'pwd',pwd);
		dce_table := dce_submit('wms','sql_prepare_wms',socket);
	end;
	sql_prepare_wms := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sql_rows_wms(maxrows: Longint): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('wms','sql_rows_wms',socket);
	end;
	sql_rows_wms := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sql_set_max_rows_wms(maxrows: Longint): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('wms','sql_set_max_rows_wms',socket);
	end;
	sql_set_max_rows_wms := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_wmsfmain_s01(v_userid: String;
	v_password: String;
	var va_pwupdtt: Variant;
	var va_sysdate: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_password',v_password);
		dce_table := dce_submit('wms','wms_dta_wmsfmain_s01',socket);
	end;
	wms_dta_wmsfmain_s01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'va_pwupdtt',va_pwupdtt);
	rv := dce_pop_Narr(dce_table,'va_sysdate',va_sysdate);
	dce_table_destroy(dce_table);
end;

function wms_dta_wmsfmain_s02(var checkterm: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_table := dce_submit('wms','wms_dta_wmsfmain_s02',socket);
	end;
	wms_dta_wmsfmain_s02 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'checkterm',checkterm);
	dce_table_destroy(dce_table);
end;

function wms_dta_wmsfmain_s03(v_userid: String;
	var a_rtblnm: Variant;
	var b_codename: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_wmsfmain_s03',socket);
	end;
	wms_dta_wmsfmain_s03 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_rtblnm',a_rtblnm);
	rv := dce_pop_Narr(dce_table,'b_codename',b_codename);
	dce_table_destroy(dce_table);
end;

function wms_dta_wmsfmain_i01(v_userid: String;
	v_lstlogdt: String;
	v_execfile: String;
	v_workdate: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_lstlogdt',v_lstlogdt);
		dce_push_char_NStr(socket,'v_execfile',v_execfile);
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_table := dce_submit('wms','wms_dta_wmsfmain_i01',socket);
	end;
	wms_dta_wmsfmain_i01 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_updpass(v_password: String;
	v_pwupdtt: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_password',v_password);
		dce_push_char_NStr(socket,'v_pwupdtt',v_pwupdtt);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_updpass',socket);
	end;
	wms_dta_updpass := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_pann(v_workdate: String;
	v_userid: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String;
	v_gubun: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
		dce_push_char_NStr(socket,'v_enddate',v_enddate);
		dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
		dce_push_char_NStr(socket,'v_text',v_text);
		dce_push_char_NStr(socket,'v_gubun',v_gubun);
		dce_table := dce_submit('wms','wms_dta_pann',socket);
	end;
	wms_dta_pann := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_mail(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
		dce_push_char_NStr(socket,'v_text',v_text);
		dce_table := dce_submit('wms','wms_dta_mail',socket);
	end;
	wms_dta_mail := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_recid(v_hname: String;
	var a_userid: Variant;
	var b_deptname: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_hname',v_hname);
		dce_table := dce_submit('wms','wms_dta_recid',socket);
	end;
	wms_dta_recid := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
	dce_table_destroy(dce_table);
end;

function wms_dta_pannt(v_gubun: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var to_char_a_enddate: Variant;
	var a_userid: Variant;
	var a_count9: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_gubun',v_gubun);
		dce_table := dce_submit('wms','wms_dta_pannt',socket);
	end;
	wms_dta_pannt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'to_char_a_workdate',to_char_a_workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'to_char_a_enddate',to_char_a_enddate);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_count9',a_count9);
	dce_table_destroy(dce_table);
end;

function wms_dta_mailt01(v_recid: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_table := dce_submit('wms','wms_dta_mailt01',socket);
	end;
	wms_dta_mailt01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'to_char_a_workdate',to_char_a_workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
end;

function wms_dta_mailt02(v_recid: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var to_char_a_recdate: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_table := dce_submit('wms','wms_dta_mailt02',socket);
	end;
	wms_dta_mailt02 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'to_char_a_workdate',to_char_a_workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'to_char_a_recdate',to_char_a_recdate);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
end;

function wms_dta_send(v_userid: String;
	var to_char_a_workdate: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var to_char_a_recdate: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_send',socket);
	end;
	wms_dta_send := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'to_char_a_workdate',to_char_a_workdate);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'to_char_a_recdate',to_char_a_recdate);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
end;

function wms_dta_send_del(v_workdate: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_send_del',socket);
	end;
	wms_dta_send_del := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_mailt03(v_recdate: String;
	v_workdate: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_recdate',v_recdate);
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_mailt03',socket);
	end;
	wms_dta_mailt03 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_pann_del(v_workdate: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_pann_del',socket);
	end;
	wms_dta_pann_del := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_mail_del(v_workdate: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_mail_del',socket);
	end;
	wms_dta_mail_del := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_pann_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_pann_text',socket);
	end;
	wms_dta_pann_text := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'text',text);
	dce_table_destroy(dce_table);
end;

function wms_dta_pann_up(v_workdate: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_pann_up',socket);
	end;
	wms_dta_pann_up := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_mail_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_mail_text',socket);
	end;
	wms_dta_mail_text := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'text',text);
	dce_table_destroy(dce_table);
end;

function wms_dta_file_s(v_workdate: String;
	v_userid: String;
	var filename: Variant;
	var extension: Variant;
	var attachfile_size: Longint;
	var attachfile: Pointer): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_file_s',socket);
	end;
	wms_dta_file_s := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'filename',filename);
	rv := dce_pop_Narr(dce_table,'extension',extension);
	attachfile_size := dce_pop_long(dce_table,'attachfile_size');
	attachfile := dce_pop_void_Dstr(dce_table,'attachfile');
	dce_table_destroy(dce_table);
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
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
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
		dce_table := dce_submit('wms','wms_dta_mail_i1',socket);
	end;
	wms_dta_mail_i1 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_mail_i2(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
		dce_push_char_NStr(socket,'v_text',v_text);
		dce_table := dce_submit('wms','wms_dta_mail_i2',socket);
	end;
	wms_dta_mail_i2 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_upmailacct(v_mailacct: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_mailacct',v_mailacct);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_upmailacct',socket);
	end;
	wms_dta_upmailacct := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function wms_dta_selmailacct(v_userid: String;
	var mailacct: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','wms_dta_selmailacct',socket);
	end;
	wms_dta_selmailacct := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'mailacct',mailacct);
	dce_table_destroy(dce_table);
end;

function pos_dta_hname(v_userid: String;
	var a_hname: Variant;
	var b_deptname: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms','pos_dta_hname',socket);
	end;
	pos_dta_hname := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_hname',a_hname);
	rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
	dce_table_destroy(dce_table);
end;

end.

