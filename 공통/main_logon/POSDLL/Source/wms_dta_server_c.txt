unit wms_dta_server_c;

interface 

uses SysUtils, Classes, ODET3020;

function suga_srxexcdt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_opinion: Variant;
	var b_roomcode: Variant): LongInt;
function coexloct_all(var c_deptname: Variant;
	var a_meddept: Variant;
	var a_seqno: Variant;
	var a_examcode: Variant;
	var a_patgoto: Variant;
	var b_examdesc: Variant): LongInt;
function pannt_delete: LongInt;
function sugr_select(var sugagrp: Variant;
	var sugagrpnm: Variant): LongInt;
function wms_dta_pann(v_workdate: String;
	v_userid: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String;
	v_gubun: String): LongInt;
function ex_select(v_userid: String;
	var a_userid: Variant;
	var a_rtblnm: Variant;
	var b_codename: Variant): LongInt;
function smr_meddept(var meddept: Variant;
	var deptname: Variant): LongInt;
function suga_before(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function exec_all(var codegubn: Variant;
	var codename: Variant): LongInt;
function suga_insert(v_sugacode: String;
	v_suganame: String;
	v_sugagrp: String;
	v_recdtype: String;
	v_inputtyp: String;
	v_slipcode: String;
	v_meddept1: String;
	v_meddept2: String;
	v_ordyn: String;
	v_formgubn1: String;
	v_formgubn2: String;
	v_unitqty: String;
	v_icdtcode: String;
	v_efectcode: String;
	v_checkqty: String;
	v_abcino: String;
	v_dostype: String;
	v_drugtype: String;
	v_drugkind: String;
	v_opinion: String;
	v_prexamyn: String;
	v_spccode1: String;
	v_spccode2: String;
	v_unitpri: String;
	v_rsvyn: String;
	v_fitstyn: String;
	v_secondyn: String;
	v_dentyn: String;
	v_appldate: String): LongInt;
function copatgot_all(var patgoto: Variant;
	var examdesc: Variant;
	var examdetl: Variant): LongInt;
function wms_dta_send(v_userid: String;
	var outvars_0: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var outvars_4: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function smr_ordyn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function copatgot_delete(v_patgoto: String): LongInt;
function wms_dta_pann_up(v_workdate: String;
	v_userid: String): LongInt;
function acsuga_yn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function wms_dta_mailt01(v_recid: String;
	var outvars_0: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function wms_dta_updpass(v_password: String;
	v_pwupdtt: String;
	v_userid: String): LongInt;
function wms_dta_file_s(v_table: String;
	v_workdate: String;
	v_userid: String;
	var filename: Variant;
	var extension: Variant;
	var attachfile_size: Longint;
	var attachfile: Pointer): LongInt;
function sql_rows_wms_dta_server(maxrows: Longint): LongInt;
function smr_dta_smrfpwck_s01(var checkterm: Variant): LongInt;
function suga_after(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function sl_cnt(v_slipcode: String;
	var outvars_0: Variant): LongInt;
function wms_dta_mail_del(v_workdate: String;
	v_userid: String): LongInt;
function ss_delete(v_slipcode: String;
	v_upslipcd: String): LongInt;
function ss_update(v_slipname: String;
	v_slipcode: String;
	v_upslipcd: String): LongInt;
function wms_dta_pannt(v_gubun: String;
	var outvars_0: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var outvars_4: Variant;
	var a_userid: Variant;
	var a_count9: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function sl_delete(v_slipcode: String): LongInt;
function ge_gegrapht_photo_insert(division: String;
	itemcode: String;
	phtotype: String;
	photo_size: Longint;
	photo: Pointer;
	userid: String;
	termid: String): LongInt;
function sl_update(v_slipname: String;
	v_slipcode: String): LongInt;
function suga_select(v_sugacode: String;
	var suganame: Variant;
	var sugagrp: Variant;
	var recdtype: Variant;
	var inputtyp: Variant;
	var slipcode: Variant;
	var meddept1: Variant;
	var meddept2: Variant;
	var ordyn: Variant;
	var formgubn1: Variant;
	var formgubn2: Variant;
	var unitqty: Variant;
	var icdtcode: Variant;
	var efectcode: Variant;
	var checkqty: Variant;
	var abcino: Variant;
	var dostype: Variant;
	var drugtype: Variant;
	var drugkind: Variant;
	var opinion: Variant;
	var prexamyn: Variant;
	var spccode1: Variant;
	var spccode2: Variant;
	var unitpri: Variant;
	var rsvyn: Variant;
	var firstyn: Variant;
	var secondyn: Variant;
	var dentyn: Variant;
	var outvars_27: Variant;
	var emcyn: Variant;
	var ctcode: Variant;
	var seqct: Variant;
	var slpitmyn: Variant;
	var sutkflag: Variant;
	var itemcode: Variant): LongInt;
function ss_insert(v_slipcode: String;
	v_slipname: String;
	v_upslipcd: String): LongInt;
function gamast1t_up(v_depttelno: String;
	v_bptelno: String;
	v_telno: String;
	v_zipno: String;
	v_address: String;
	v_handtelno: String;
	v_empno: String): LongInt;
function sql_prepare_wms_dta_server(db: String;
	login: String;
	pwd: String): LongInt;
function wms_dta_mailt02(v_recid: String;
	var outvars_0: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var outvars_4: Variant;
	var a_userid: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
function wms_dta_send_del(v_workdate: String;
	v_userid: String): LongInt;
function coexloct_insert(v_examcode: String;
	v_meddept: String;
	v_seqno: String;
	v_patgoto: String): LongInt;
function gazipnot_sel(zipcode: String;
	var zipnm: Variant): LongInt;
function wms_dta_mail_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
function suga_sddgcdmt_ij(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_bottunit: Variant;
	var b_tablunit: Variant;
	var b_tablqty: Variant;
	var b_efccode: Variant;
	var b_chkqty: Variant;
	var b_dostype: Variant;
	var b_drugtype: Variant;
	var b_drugkind: Variant;
	var b_abcino: Variant;
	var b_hosp1: Variant;
	var b_hosp2: Variant;
	var b_hosp3: Variant): LongInt;
function sl_insert(v_slipcode: String;
	v_slipname: String): LongInt;
function ex_cnt(v_userid: String;
	v_rtblnm: String;
	var outvars_0: Variant): LongInt;
function wms_dta_selmailacct(v_userid: String;
	var mailacct: Variant): LongInt;
function gamast1t_sel2(empno: String;
	var htel: Variant;
	var ctel: Variant;
	var hpost: Variant;
	var hjuso: Variant;
	var phone: Variant): LongInt;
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
function ex_delete(v_userid: String;
	v_rtblnm: String): LongInt;
function ss_cnt(v_slipcode: String;
	v_upslipcd: String;
	var outvars_0: Variant): LongInt;
function wms_dta_wmsfmain_s01(v_userid: String;
	v_password: String;
	var va_pwupdtt: Variant;
	var va_getdate: Variant): LongInt;
function wms_dta_mail(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
function ex_execd(v_codegubn: String): LongInt;
function wms_dta_pann_del(v_workdate: String;
	v_userid: String): LongInt;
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
function suga_sddgcdmt_dg(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_bottunit: Variant;
	var b_tablunit: Variant;
	var b_tablqty: Variant;
	var b_efccode: Variant;
	var b_chkqty: Variant;
	var b_dostype: Variant;
	var b_drugtype: Variant;
	var b_drugkind: Variant;
	var b_abcino: Variant;
	var b_hosp1: Variant;
	var b_hosp2: Variant;
	var b_hosp3: Variant): LongInt;
function ex_insert(v_userid: String;
	v_rtblnm: String): LongInt;
function suga_cntwj(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function wms_dta_mailt03(v_recdate: String;
	v_workdate: String;
	v_userid: String): LongInt;
function wms_dta_wmsfmain_s02(var checkterm: Variant): LongInt;
function suga_slxitemt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_prexamyn: Variant;
	var b_spccode1: Variant;
	var b_spccode2: Variant;
	var b_rsvexayn: Variant): LongInt;
function suga_mdxdiemt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant): LongInt;
function suga_update(v_suganame: String;
	v_sugagrp: String;
	v_recdtype: String;
	v_inputtyp: String;
	v_slipcode: String;
	v_meddept1: String;
	v_meddept2: String;
	v_ordyn: String;
	v_formgubn1: String;
	v_formgubn2: String;
	v_unitqty: String;
	v_icdtcode: String;
	v_efectcode: String;
	v_checkqty: String;
	v_abcino: String;
	v_dostype: String;
	v_drugtype: String;
	v_drugkind: String;
	v_opinion: String;
	v_prexamyn: String;
	v_spccode1: String;
	v_spccode2: String;
	v_unitpri: String;
	v_rsvyn: String;
	v_firstyn: String;
	v_secondyn: String;
	v_dentyn: String;
	v_appldate: String;
	v_sugacode: String): LongInt;
function suga_slxbcodt(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant): LongInt;
function wms_dta_wmsfmain_i01(v_userid: String;
	v_lstlogdt: String;
	v_execfile: String;
	v_workdate: String;
	v_userip: String;
	v_usergrp: String;
	v_pcname: String): LongInt;
function pos_dta_posfpann_i02(v_workdate: String;
	v_userid: String;
	v_gubun: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String): LongInt;
function ex_execi(v_codegubn: String;
	v_codename: String): LongInt;
function suga_acsugamt(v_sugacode: String;
	var sugagrp: Variant;
	var krname: Variant;
	var recdtype: Variant;
	var inputtyp: Variant): LongInt;
function suga_cnt(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function wms_dta_mail_i1(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String;
	v_filename: String;
	v_extension: String;
	v_attachfile_size: Longint;
	v_attachfile: Pointer): LongInt;
function wms_dta_wmsfmain_s03(v_userid: String;
	var b_rtblnm: Variant;
	var a_rtbl: Variant): LongInt;
function wms_dta_pann_text(v_workdate: String;
	v_userid: String;
	var text: Variant): LongInt;
function coexloct_delete(v_examcode: String;
	v_meddept: String;
	v_seqno: String): LongInt;
function wms_dta_recid(v_hname: String;
	var a_userid: Variant;
	var b_deptname: Variant): LongInt;
function copatgot_insert(v_patgoto: String;
	v_examdesc: String;
	v_examdetl: String): LongInt;
function smr_dta_smrfpwck_u01(v_checkterm: String): LongInt;
function pos_dta_hname(v_userid: String;
	var a_hname: Variant;
	var b_deptname: Variant): LongInt;
function smr_dta_mail_cnt(v_recid: String;
	var outvars_0: Variant): LongInt;
function smr_dta_updpass(v_password: String;
	v_pwupdtt: String;
	v_userid: String): LongInt;
function suga_delete(v_sugacode: String): LongInt;
function ss_select(v_upslipcd: String;
	var slipcode: Variant;
	var slipname: Variant): LongInt;
function cocodemt_sel(var commcode: Variant;
	var codename: Variant): LongInt;
function smr_dta_selmain01(v_userid: String;
	var userid: Variant;
	var workdept: Variant;
	var hname: Variant;
	var password: Variant;
	var hosptype: Variant;
	var groupw: Variant;
	var groupb: Variant;
	var grade: Variant;
	var pwupdtt: Variant;
	var outvars_9: Variant;
	var v_workdate: Variant;
	var update_need: Variant): LongInt;
function wms_dta_upmailacct(v_mailacct: String;
	v_userid: String): LongInt;
function wms_dta_mail_i2(v_workdate: String;
	v_userid: String;
	v_recid: String;
	v_rsltname: String;
	v_text: String): LongInt;
function sl_select(var slipcode: Variant;
	var slipname: Variant): LongInt;
function sql_set_max_rows_wms_dta_server(maxrows: Longint): LongInt;


implementation

function sql_prepare_wms_dta_server(db: String;
	login: String;
	pwd: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'db',db);
		dce_push_char_NStr(socket,'login',login);
		dce_push_char_NStr(socket,'pwd',pwd);
		dce_table := dce_submit('wms_dta_server','sql_prepare_wms_dta_server',socket);
	end;
	sql_prepare_wms_dta_server := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sql_rows_wms_dta_server(maxrows: Longint): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('wms_dta_server','sql_rows_wms_dta_server',socket);
	end;
	sql_rows_wms_dta_server := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sql_set_max_rows_wms_dta_server(maxrows: Longint): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('wms_dta_server','sql_set_max_rows_wms_dta_server',socket);
	end;
	sql_set_max_rows_wms_dta_server := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function ge_gegrapht_photo_insert(division: String;
	itemcode: String;
	phtotype: String;
	photo_size: Longint;
	photo: Pointer;
	userid: String;
	termid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'division',division);
		dce_push_char_NStr(socket,'itemcode',itemcode);
		dce_push_char_NStr(socket,'phtotype',phtotype);
		dce_push_long(socket,'photo_size',photo_size);
		dce_push_void_Dstr(socket,'photo',photo, Longint(photo_size));
		dce_push_char_NStr(socket,'userid',userid);
		dce_push_char_NStr(socket,'termid',termid);
		dce_table := dce_submit('wms_dta_server','ge_gegrapht_photo_insert',socket);
	end;
	ge_gegrapht_photo_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function suga_before(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_before',socket);
	end;
	suga_before := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function suga_after(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_after',socket);
	end;
	suga_after := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function wms_dta_wmsfmain_s01(v_userid: String;
	v_password: String;
	var va_pwupdtt: Variant;
	var va_getdate: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_password',v_password);
		dce_table := dce_submit('wms_dta_server','wms_dta_wmsfmain_s01',socket);
	end;
	wms_dta_wmsfmain_s01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'va_pwupdtt',va_pwupdtt);
	rv := dce_pop_Narr(dce_table,'va_getdate',va_getdate);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','wms_dta_wmsfmain_s02',socket);
	end;
	wms_dta_wmsfmain_s02 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'checkterm',checkterm);
	dce_table_destroy(dce_table);
end;

function wms_dta_wmsfmain_s03(v_userid: String;
	var b_rtblnm: Variant;
	var a_rtbl: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_wmsfmain_s03',socket);
	end;
	wms_dta_wmsfmain_s03 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'b_rtblnm',b_rtblnm);
	rv := dce_pop_Narr(dce_table,'a_rtbl',a_rtbl);
	dce_table_destroy(dce_table);
end;

function wms_dta_wmsfmain_i01(v_userid: String;
	v_lstlogdt: String;
	v_execfile: String;
	v_workdate: String;
	v_userip: String;
	v_usergrp: String;
	v_pcname: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_lstlogdt',v_lstlogdt);
		dce_push_char_NStr(socket,'v_execfile',v_execfile);
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userip',v_userip);
		dce_push_char_NStr(socket,'v_usergrp',v_usergrp);
		dce_push_char_NStr(socket,'v_pcname',v_pcname);
		dce_table := dce_submit('wms_dta_server','wms_dta_wmsfmain_i01',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_password',v_password);
		dce_push_char_NStr(socket,'v_pwupdtt',v_pwupdtt);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_updpass',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
		dce_push_char_NStr(socket,'v_enddate',v_enddate);
		dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
		dce_push_char_NStr(socket,'v_text',v_text);
		dce_push_char_NStr(socket,'v_gubun',v_gubun);
		dce_table := dce_submit('wms_dta_server','wms_dta_pann',socket);
	end;
	wms_dta_pann := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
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
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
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
		dce_table := dce_submit('wms_dta_server','pos_dta_posfpann_i01',socket);
	end;
	pos_dta_posfpann_i01 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function pos_dta_posfpann_i02(v_workdate: String;
	v_userid: String;
	v_gubun: String;
	v_fromdate: String;
	v_enddate: String;
	v_rsltname: String;
	v_text: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_gubun',v_gubun);
		dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
		dce_push_char_NStr(socket,'v_enddate',v_enddate);
		dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
		dce_push_char_NStr(socket,'v_text',v_text);
		dce_table := dce_submit('wms_dta_server','pos_dta_posfpann_i02',socket);
	end;
	pos_dta_posfpann_i02 := dce_pop_long(dce_table,'dce_result');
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
		dce_push_char_NStr(socket,'v_text',v_text);
		dce_table := dce_submit('wms_dta_server','wms_dta_mail',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_hname',v_hname);
		dce_table := dce_submit('wms_dta_server','wms_dta_recid',socket);
	end;
	wms_dta_recid := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
	dce_table_destroy(dce_table);
end;

function wms_dta_pannt(v_gubun: String;
	var outvars_0: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var outvars_4: Variant;
	var a_userid: Variant;
	var a_count9: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_gubun',v_gubun);
		dce_table := dce_submit('wms_dta_server','wms_dta_pannt',socket);
	end;
	wms_dta_pannt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'outvars_4',outvars_4);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_count9',a_count9);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
end;

function wms_dta_mailt01(v_recid: String;
	var outvars_0: Variant;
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_table := dce_submit('wms_dta_server','wms_dta_mailt01',socket);
	end;
	wms_dta_mailt01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
end;

function wms_dta_mailt02(v_recid: String;
	var outvars_0: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var outvars_4: Variant;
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_table := dce_submit('wms_dta_server','wms_dta_mailt02',socket);
	end;
	wms_dta_mailt02 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'outvars_4',outvars_4);
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_filename',a_filename);
	rv := dce_pop_Narr(dce_table,'a_extension',a_extension);
	dce_table_destroy(dce_table);
end;

function wms_dta_send(v_userid: String;
	var outvars_0: Variant;
	var a_rsltname: Variant;
	var b_hname: Variant;
	var c_deptname: Variant;
	var outvars_4: Variant;
	var a_filename: Variant;
	var a_extension: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_send',socket);
	end;
	wms_dta_send := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	rv := dce_pop_Narr(dce_table,'a_rsltname',a_rsltname);
	rv := dce_pop_Narr(dce_table,'b_hname',b_hname);
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'outvars_4',outvars_4);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_send_del',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_recdate',v_recdate);
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_mailt03',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_pann_del',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_mail_del',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_pann_text',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_pann_up',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_mail_text',socket);
	end;
	wms_dta_mail_text := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'text',text);
	dce_table_destroy(dce_table);
end;

function wms_dta_file_s(v_table: String;
	v_workdate: String;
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_table',v_table);
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_file_s',socket);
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
	socket := dce_findserver('wms_dta_server');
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
		dce_table := dce_submit('wms_dta_server','wms_dta_mail_i1',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_workdate',v_workdate);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
		dce_push_char_NStr(socket,'v_text',v_text);
		dce_table := dce_submit('wms_dta_server','wms_dta_mail_i2',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_mailacct',v_mailacct);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_upmailacct',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','wms_dta_selmailacct',socket);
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
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','pos_dta_hname',socket);
	end;
	pos_dta_hname := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_hname',a_hname);
	rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
	dce_table_destroy(dce_table);
end;

function cocodemt_sel(var commcode: Variant;
	var codename: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','cocodemt_sel',socket);
	end;
	cocodemt_sel := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'commcode',commcode);
	rv := dce_pop_Narr(dce_table,'codename',codename);
	dce_table_destroy(dce_table);
end;

function gamast1t_sel2(empno: String;
	var htel: Variant;
	var ctel: Variant;
	var hpost: Variant;
	var hjuso: Variant;
	var phone: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'empno',empno);
		dce_table := dce_submit('wms_dta_server','gamast1t_sel2',socket);
	end;
	gamast1t_sel2 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'htel',htel);
	rv := dce_pop_Narr(dce_table,'ctel',ctel);
	rv := dce_pop_Narr(dce_table,'hpost',hpost);
	rv := dce_pop_Narr(dce_table,'hjuso',hjuso);
	rv := dce_pop_Narr(dce_table,'phone',phone);
	dce_table_destroy(dce_table);
end;

function gazipnot_sel(zipcode: String;
	var zipnm: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'zipcode',zipcode);
		dce_table := dce_submit('wms_dta_server','gazipnot_sel',socket);
	end;
	gazipnot_sel := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'zipnm',zipnm);
	dce_table_destroy(dce_table);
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
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'hosptype',hosptype);
		dce_push_char_NStr(socket,'hname',hname);
		dce_table := dce_submit('wms_dta_server','gamast1t_sel',socket);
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
end;

function gamast1t_up(v_depttelno: String;
	v_bptelno: String;
	v_telno: String;
	v_zipno: String;
	v_address: String;
	v_handtelno: String;
	v_empno: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_depttelno',v_depttelno);
		dce_push_char_NStr(socket,'v_bptelno',v_bptelno);
		dce_push_char_NStr(socket,'v_telno',v_telno);
		dce_push_char_NStr(socket,'v_zipno',v_zipno);
		dce_push_char_NStr(socket,'v_address',v_address);
		dce_push_char_NStr(socket,'v_handtelno',v_handtelno);
		dce_push_char_NStr(socket,'v_empno',v_empno);
		dce_table := dce_submit('wms_dta_server','gamast1t_up',socket);
	end;
	gamast1t_up := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function suga_select(v_sugacode: String;
	var suganame: Variant;
	var sugagrp: Variant;
	var recdtype: Variant;
	var inputtyp: Variant;
	var slipcode: Variant;
	var meddept1: Variant;
	var meddept2: Variant;
	var ordyn: Variant;
	var formgubn1: Variant;
	var formgubn2: Variant;
	var unitqty: Variant;
	var icdtcode: Variant;
	var efectcode: Variant;
	var checkqty: Variant;
	var abcino: Variant;
	var dostype: Variant;
	var drugtype: Variant;
	var drugkind: Variant;
	var opinion: Variant;
	var prexamyn: Variant;
	var spccode1: Variant;
	var spccode2: Variant;
	var unitpri: Variant;
	var rsvyn: Variant;
	var firstyn: Variant;
	var secondyn: Variant;
	var dentyn: Variant;
	var outvars_27: Variant;
	var emcyn: Variant;
	var ctcode: Variant;
	var seqct: Variant;
	var slpitmyn: Variant;
	var sutkflag: Variant;
	var itemcode: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_select',socket);
	end;
	suga_select := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'suganame',suganame);
	rv := dce_pop_Narr(dce_table,'sugagrp',sugagrp);
	rv := dce_pop_Narr(dce_table,'recdtype',recdtype);
	rv := dce_pop_Narr(dce_table,'inputtyp',inputtyp);
	rv := dce_pop_Narr(dce_table,'slipcode',slipcode);
	rv := dce_pop_Narr(dce_table,'meddept1',meddept1);
	rv := dce_pop_Narr(dce_table,'meddept2',meddept2);
	rv := dce_pop_Narr(dce_table,'ordyn',ordyn);
	rv := dce_pop_Narr(dce_table,'formgubn1',formgubn1);
	rv := dce_pop_Narr(dce_table,'formgubn2',formgubn2);
	rv := dce_pop_Narr(dce_table,'unitqty',unitqty);
	rv := dce_pop_Narr(dce_table,'icdtcode',icdtcode);
	rv := dce_pop_Narr(dce_table,'efectcode',efectcode);
	rv := dce_pop_Narr(dce_table,'checkqty',checkqty);
	rv := dce_pop_Narr(dce_table,'abcino',abcino);
	rv := dce_pop_Narr(dce_table,'dostype',dostype);
	rv := dce_pop_Narr(dce_table,'drugtype',drugtype);
	rv := dce_pop_Narr(dce_table,'drugkind',drugkind);
	rv := dce_pop_Narr(dce_table,'opinion',opinion);
	rv := dce_pop_Narr(dce_table,'prexamyn',prexamyn);
	rv := dce_pop_Narr(dce_table,'spccode1',spccode1);
	rv := dce_pop_Narr(dce_table,'spccode2',spccode2);
	rv := dce_pop_Narr(dce_table,'unitpri',unitpri);
	rv := dce_pop_Narr(dce_table,'rsvyn',rsvyn);
	rv := dce_pop_Narr(dce_table,'firstyn',firstyn);
	rv := dce_pop_Narr(dce_table,'secondyn',secondyn);
	rv := dce_pop_Narr(dce_table,'dentyn',dentyn);
	rv := dce_pop_Narr(dce_table,'outvars_27',outvars_27);
	rv := dce_pop_Narr(dce_table,'emcyn',emcyn);
	rv := dce_pop_Narr(dce_table,'ctcode',ctcode);
	rv := dce_pop_Narr(dce_table,'seqct',seqct);
	rv := dce_pop_Narr(dce_table,'slpitmyn',slpitmyn);
	rv := dce_pop_Narr(dce_table,'sutkflag',sutkflag);
	rv := dce_pop_Narr(dce_table,'itemcode',itemcode);
	dce_table_destroy(dce_table);
end;

function suga_cnt(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_cnt',socket);
	end;
	suga_cnt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function suga_cntwj(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_cntwj',socket);
	end;
	suga_cntwj := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function suga_insert(v_sugacode: String;
	v_suganame: String;
	v_sugagrp: String;
	v_recdtype: String;
	v_inputtyp: String;
	v_slipcode: String;
	v_meddept1: String;
	v_meddept2: String;
	v_ordyn: String;
	v_formgubn1: String;
	v_formgubn2: String;
	v_unitqty: String;
	v_icdtcode: String;
	v_efectcode: String;
	v_checkqty: String;
	v_abcino: String;
	v_dostype: String;
	v_drugtype: String;
	v_drugkind: String;
	v_opinion: String;
	v_prexamyn: String;
	v_spccode1: String;
	v_spccode2: String;
	v_unitpri: String;
	v_rsvyn: String;
	v_fitstyn: String;
	v_secondyn: String;
	v_dentyn: String;
	v_appldate: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_push_char_NStr(socket,'v_suganame',v_suganame);
		dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
		dce_push_char_NStr(socket,'v_recdtype',v_recdtype);
		dce_push_char_NStr(socket,'v_inputtyp',v_inputtyp);
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_push_char_NStr(socket,'v_meddept1',v_meddept1);
		dce_push_char_NStr(socket,'v_meddept2',v_meddept2);
		dce_push_char_NStr(socket,'v_ordyn',v_ordyn);
		dce_push_char_NStr(socket,'v_formgubn1',v_formgubn1);
		dce_push_char_NStr(socket,'v_formgubn2',v_formgubn2);
		dce_push_char_NStr(socket,'v_unitqty',v_unitqty);
		dce_push_char_NStr(socket,'v_icdtcode',v_icdtcode);
		dce_push_char_NStr(socket,'v_efectcode',v_efectcode);
		dce_push_char_NStr(socket,'v_checkqty',v_checkqty);
		dce_push_char_NStr(socket,'v_abcino',v_abcino);
		dce_push_char_NStr(socket,'v_dostype',v_dostype);
		dce_push_char_NStr(socket,'v_drugtype',v_drugtype);
		dce_push_char_NStr(socket,'v_drugkind',v_drugkind);
		dce_push_char_NStr(socket,'v_opinion',v_opinion);
		dce_push_char_NStr(socket,'v_prexamyn',v_prexamyn);
		dce_push_char_NStr(socket,'v_spccode1',v_spccode1);
		dce_push_char_NStr(socket,'v_spccode2',v_spccode2);
		dce_push_char_NStr(socket,'v_unitpri',v_unitpri);
		dce_push_char_NStr(socket,'v_rsvyn',v_rsvyn);
		dce_push_char_NStr(socket,'v_fitstyn',v_fitstyn);
		dce_push_char_NStr(socket,'v_secondyn',v_secondyn);
		dce_push_char_NStr(socket,'v_dentyn',v_dentyn);
		dce_push_char_NStr(socket,'v_appldate',v_appldate);
		dce_table := dce_submit('wms_dta_server','suga_insert',socket);
	end;
	suga_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function suga_update(v_suganame: String;
	v_sugagrp: String;
	v_recdtype: String;
	v_inputtyp: String;
	v_slipcode: String;
	v_meddept1: String;
	v_meddept2: String;
	v_ordyn: String;
	v_formgubn1: String;
	v_formgubn2: String;
	v_unitqty: String;
	v_icdtcode: String;
	v_efectcode: String;
	v_checkqty: String;
	v_abcino: String;
	v_dostype: String;
	v_drugtype: String;
	v_drugkind: String;
	v_opinion: String;
	v_prexamyn: String;
	v_spccode1: String;
	v_spccode2: String;
	v_unitpri: String;
	v_rsvyn: String;
	v_firstyn: String;
	v_secondyn: String;
	v_dentyn: String;
	v_appldate: String;
	v_sugacode: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_suganame',v_suganame);
		dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
		dce_push_char_NStr(socket,'v_recdtype',v_recdtype);
		dce_push_char_NStr(socket,'v_inputtyp',v_inputtyp);
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_push_char_NStr(socket,'v_meddept1',v_meddept1);
		dce_push_char_NStr(socket,'v_meddept2',v_meddept2);
		dce_push_char_NStr(socket,'v_ordyn',v_ordyn);
		dce_push_char_NStr(socket,'v_formgubn1',v_formgubn1);
		dce_push_char_NStr(socket,'v_formgubn2',v_formgubn2);
		dce_push_char_NStr(socket,'v_unitqty',v_unitqty);
		dce_push_char_NStr(socket,'v_icdtcode',v_icdtcode);
		dce_push_char_NStr(socket,'v_efectcode',v_efectcode);
		dce_push_char_NStr(socket,'v_checkqty',v_checkqty);
		dce_push_char_NStr(socket,'v_abcino',v_abcino);
		dce_push_char_NStr(socket,'v_dostype',v_dostype);
		dce_push_char_NStr(socket,'v_drugtype',v_drugtype);
		dce_push_char_NStr(socket,'v_drugkind',v_drugkind);
		dce_push_char_NStr(socket,'v_opinion',v_opinion);
		dce_push_char_NStr(socket,'v_prexamyn',v_prexamyn);
		dce_push_char_NStr(socket,'v_spccode1',v_spccode1);
		dce_push_char_NStr(socket,'v_spccode2',v_spccode2);
		dce_push_char_NStr(socket,'v_unitpri',v_unitpri);
		dce_push_char_NStr(socket,'v_rsvyn',v_rsvyn);
		dce_push_char_NStr(socket,'v_firstyn',v_firstyn);
		dce_push_char_NStr(socket,'v_secondyn',v_secondyn);
		dce_push_char_NStr(socket,'v_dentyn',v_dentyn);
		dce_push_char_NStr(socket,'v_appldate',v_appldate);
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_update',socket);
	end;
	suga_update := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function suga_delete(v_sugacode: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_delete',socket);
	end;
	suga_delete := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sugr_select(var sugagrp: Variant;
	var sugagrpnm: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','sugr_select',socket);
	end;
	sugr_select := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'sugagrp',sugagrp);
	rv := dce_pop_Narr(dce_table,'sugagrpnm',sugagrpnm);
	dce_table_destroy(dce_table);
end;

function ex_select(v_userid: String;
	var a_userid: Variant;
	var a_rtblnm: Variant;
	var b_codename: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','ex_select',socket);
	end;
	ex_select := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
	rv := dce_pop_Narr(dce_table,'a_rtblnm',a_rtblnm);
	rv := dce_pop_Narr(dce_table,'b_codename',b_codename);
	dce_table_destroy(dce_table);
end;

function ex_cnt(v_userid: String;
	v_rtblnm: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_rtblnm',v_rtblnm);
		dce_table := dce_submit('wms_dta_server','ex_cnt',socket);
	end;
	ex_cnt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function ex_delete(v_userid: String;
	v_rtblnm: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_rtblnm',v_rtblnm);
		dce_table := dce_submit('wms_dta_server','ex_delete',socket);
	end;
	ex_delete := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function pannt_delete: LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','pannt_delete',socket);
	end;
	pannt_delete := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function ex_insert(v_userid: String;
	v_rtblnm: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_push_char_NStr(socket,'v_rtblnm',v_rtblnm);
		dce_table := dce_submit('wms_dta_server','ex_insert',socket);
	end;
	ex_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sl_select(var slipcode: Variant;
	var slipname: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','sl_select',socket);
	end;
	sl_select := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'slipcode',slipcode);
	rv := dce_pop_Narr(dce_table,'slipname',slipname);
	dce_table_destroy(dce_table);
end;

function sl_cnt(v_slipcode: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_table := dce_submit('wms_dta_server','sl_cnt',socket);
	end;
	sl_cnt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function sl_delete(v_slipcode: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_table := dce_submit('wms_dta_server','sl_delete',socket);
	end;
	sl_delete := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sl_update(v_slipname: String;
	v_slipcode: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipname',v_slipname);
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_table := dce_submit('wms_dta_server','sl_update',socket);
	end;
	sl_update := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function sl_insert(v_slipcode: String;
	v_slipname: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_push_char_NStr(socket,'v_slipname',v_slipname);
		dce_table := dce_submit('wms_dta_server','sl_insert',socket);
	end;
	sl_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function ss_select(v_upslipcd: String;
	var slipcode: Variant;
	var slipname: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
		dce_table := dce_submit('wms_dta_server','ss_select',socket);
	end;
	ss_select := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'slipcode',slipcode);
	rv := dce_pop_Narr(dce_table,'slipname',slipname);
	dce_table_destroy(dce_table);
end;

function ss_cnt(v_slipcode: String;
	v_upslipcd: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
		dce_table := dce_submit('wms_dta_server','ss_cnt',socket);
	end;
	ss_cnt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function ss_delete(v_slipcode: String;
	v_upslipcd: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
		dce_table := dce_submit('wms_dta_server','ss_delete',socket);
	end;
	ss_delete := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function ss_update(v_slipname: String;
	v_slipcode: String;
	v_upslipcd: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipname',v_slipname);
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
		dce_table := dce_submit('wms_dta_server','ss_update',socket);
	end;
	ss_update := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function ss_insert(v_slipcode: String;
	v_slipname: String;
	v_upslipcd: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
		dce_push_char_NStr(socket,'v_slipname',v_slipname);
		dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
		dce_table := dce_submit('wms_dta_server','ss_insert',socket);
	end;
	ss_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function smr_dta_mail_cnt(v_recid: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_recid',v_recid);
		dce_table := dce_submit('wms_dta_server','smr_dta_mail_cnt',socket);
	end;
	smr_dta_mail_cnt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function smr_dta_selmain01(v_userid: String;
	var userid: Variant;
	var workdept: Variant;
	var hname: Variant;
	var password: Variant;
	var hosptype: Variant;
	var groupw: Variant;
	var groupb: Variant;
	var grade: Variant;
	var pwupdtt: Variant;
	var outvars_9: Variant;
	var v_workdate: Variant;
	var update_need: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','smr_dta_selmain01',socket);
	end;
	smr_dta_selmain01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'userid',userid);
	rv := dce_pop_Narr(dce_table,'workdept',workdept);
	rv := dce_pop_Narr(dce_table,'hname',hname);
	rv := dce_pop_Narr(dce_table,'password',password);
	rv := dce_pop_Narr(dce_table,'hosptype',hosptype);
	rv := dce_pop_Narr(dce_table,'groupw',groupw);
	rv := dce_pop_Narr(dce_table,'groupb',groupb);
	rv := dce_pop_Narr(dce_table,'grade',grade);
	rv := dce_pop_Narr(dce_table,'pwupdtt',pwupdtt);
	rv := dce_pop_Narr(dce_table,'outvars_9',outvars_9);
	rv := dce_pop_Narr(dce_table,'v_workdate',v_workdate);
	rv := dce_pop_Narr(dce_table,'update_need',update_need);
	dce_table_destroy(dce_table);
end;

function smr_dta_updpass(v_password: String;
	v_pwupdtt: String;
	v_userid: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_password',v_password);
		dce_push_char_NStr(socket,'v_pwupdtt',v_pwupdtt);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('wms_dta_server','smr_dta_updpass',socket);
	end;
	smr_dta_updpass := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function smr_dta_smrfpwck_s01(var checkterm: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','smr_dta_smrfpwck_s01',socket);
	end;
	smr_dta_smrfpwck_s01 := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'checkterm',checkterm);
	dce_table_destroy(dce_table);
end;

function smr_dta_smrfpwck_u01(v_checkterm: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_checkterm',v_checkterm);
		dce_table := dce_submit('wms_dta_server','smr_dta_smrfpwck_u01',socket);
	end;
	smr_dta_smrfpwck_u01 := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function acsuga_yn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','acsuga_yn',socket);
	end;
	acsuga_yn := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

function suga_acsugamt(v_sugacode: String;
	var sugagrp: Variant;
	var krname: Variant;
	var recdtype: Variant;
	var inputtyp: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_acsugamt',socket);
	end;
	suga_acsugamt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'sugagrp',sugagrp);
	rv := dce_pop_Narr(dce_table,'krname',krname);
	rv := dce_pop_Narr(dce_table,'recdtype',recdtype);
	rv := dce_pop_Narr(dce_table,'inputtyp',inputtyp);
	dce_table_destroy(dce_table);
end;

function suga_slxitemt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_prexamyn: Variant;
	var b_spccode1: Variant;
	var b_spccode2: Variant;
	var b_rsvexayn: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
		dce_table := dce_submit('wms_dta_server','suga_slxitemt',socket);
	end;
	suga_slxitemt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
	rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
	rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
	rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
	rv := dce_pop_Narr(dce_table,'b_prexamyn',b_prexamyn);
	rv := dce_pop_Narr(dce_table,'b_spccode1',b_spccode1);
	rv := dce_pop_Narr(dce_table,'b_spccode2',b_spccode2);
	rv := dce_pop_Narr(dce_table,'b_rsvexayn',b_rsvexayn);
	dce_table_destroy(dce_table);
end;

function suga_srxexcdt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_opinion: Variant;
	var b_roomcode: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
		dce_table := dce_submit('wms_dta_server','suga_srxexcdt',socket);
	end;
	suga_srxexcdt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
	rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
	rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
	rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
	rv := dce_pop_Narr(dce_table,'b_opinion',b_opinion);
	rv := dce_pop_Narr(dce_table,'b_roomcode',b_roomcode);
	dce_table_destroy(dce_table);
end;

function suga_sddgcdmt_dg(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_bottunit: Variant;
	var b_tablunit: Variant;
	var b_tablqty: Variant;
	var b_efccode: Variant;
	var b_chkqty: Variant;
	var b_dostype: Variant;
	var b_drugtype: Variant;
	var b_drugkind: Variant;
	var b_abcino: Variant;
	var b_hosp1: Variant;
	var b_hosp2: Variant;
	var b_hosp3: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_sddgcdmt_dg',socket);
	end;
	suga_sddgcdmt_dg := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
	rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
	rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
	rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
	rv := dce_pop_Narr(dce_table,'b_bottunit',b_bottunit);
	rv := dce_pop_Narr(dce_table,'b_tablunit',b_tablunit);
	rv := dce_pop_Narr(dce_table,'b_tablqty',b_tablqty);
	rv := dce_pop_Narr(dce_table,'b_efccode',b_efccode);
	rv := dce_pop_Narr(dce_table,'b_chkqty',b_chkqty);
	rv := dce_pop_Narr(dce_table,'b_dostype',b_dostype);
	rv := dce_pop_Narr(dce_table,'b_drugtype',b_drugtype);
	rv := dce_pop_Narr(dce_table,'b_drugkind',b_drugkind);
	rv := dce_pop_Narr(dce_table,'b_abcino',b_abcino);
	rv := dce_pop_Narr(dce_table,'b_hosp1',b_hosp1);
	rv := dce_pop_Narr(dce_table,'b_hosp2',b_hosp2);
	rv := dce_pop_Narr(dce_table,'b_hosp3',b_hosp3);
	dce_table_destroy(dce_table);
end;

function suga_sddgcdmt_ij(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_bottunit: Variant;
	var b_tablunit: Variant;
	var b_tablqty: Variant;
	var b_efccode: Variant;
	var b_chkqty: Variant;
	var b_dostype: Variant;
	var b_drugtype: Variant;
	var b_drugkind: Variant;
	var b_abcino: Variant;
	var b_hosp1: Variant;
	var b_hosp2: Variant;
	var b_hosp3: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_sddgcdmt_ij',socket);
	end;
	suga_sddgcdmt_ij := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
	rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
	rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
	rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
	rv := dce_pop_Narr(dce_table,'b_bottunit',b_bottunit);
	rv := dce_pop_Narr(dce_table,'b_tablunit',b_tablunit);
	rv := dce_pop_Narr(dce_table,'b_tablqty',b_tablqty);
	rv := dce_pop_Narr(dce_table,'b_efccode',b_efccode);
	rv := dce_pop_Narr(dce_table,'b_chkqty',b_chkqty);
	rv := dce_pop_Narr(dce_table,'b_dostype',b_dostype);
	rv := dce_pop_Narr(dce_table,'b_drugtype',b_drugtype);
	rv := dce_pop_Narr(dce_table,'b_drugkind',b_drugkind);
	rv := dce_pop_Narr(dce_table,'b_abcino',b_abcino);
	rv := dce_pop_Narr(dce_table,'b_hosp1',b_hosp1);
	rv := dce_pop_Narr(dce_table,'b_hosp2',b_hosp2);
	rv := dce_pop_Narr(dce_table,'b_hosp3',b_hosp3);
	dce_table_destroy(dce_table);
end;

function suga_slxbcodt(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','suga_slxbcodt',socket);
	end;
	suga_slxbcodt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
	rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
	rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
	rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
	dce_table_destroy(dce_table);
end;

function suga_mdxdiemt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
		dce_table := dce_submit('wms_dta_server','suga_mdxdiemt',socket);
	end;
	suga_mdxdiemt := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
	rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
	rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
	rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
	dce_table_destroy(dce_table);
end;

function smr_meddept(var meddept: Variant;
	var deptname: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','smr_meddept',socket);
	end;
	smr_meddept := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'meddept',meddept);
	rv := dce_pop_Narr(dce_table,'deptname',deptname);
	dce_table_destroy(dce_table);
end;

function exec_all(var codegubn: Variant;
	var codename: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','exec_all',socket);
	end;
	exec_all := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'codegubn',codegubn);
	rv := dce_pop_Narr(dce_table,'codename',codename);
	dce_table_destroy(dce_table);
end;

function coexloct_all(var c_deptname: Variant;
	var a_meddept: Variant;
	var a_seqno: Variant;
	var a_examcode: Variant;
	var a_patgoto: Variant;
	var b_examdesc: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','coexloct_all',socket);
	end;
	coexloct_all := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
	rv := dce_pop_Narr(dce_table,'a_meddept',a_meddept);
	rv := dce_pop_Narr(dce_table,'a_seqno',a_seqno);
	rv := dce_pop_Narr(dce_table,'a_examcode',a_examcode);
	rv := dce_pop_Narr(dce_table,'a_patgoto',a_patgoto);
	rv := dce_pop_Narr(dce_table,'b_examdesc',b_examdesc);
	dce_table_destroy(dce_table);
end;

function copatgot_all(var patgoto: Variant;
	var examdesc: Variant;
	var examdetl: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('wms_dta_server','copatgot_all',socket);
	end;
	copatgot_all := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'patgoto',patgoto);
	rv := dce_pop_Narr(dce_table,'examdesc',examdesc);
	rv := dce_pop_Narr(dce_table,'examdetl',examdetl);
	dce_table_destroy(dce_table);
end;

function ex_execi(v_codegubn: String;
	v_codename: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_codegubn',v_codegubn);
		dce_push_char_NStr(socket,'v_codename',v_codename);
		dce_table := dce_submit('wms_dta_server','ex_execi',socket);
	end;
	ex_execi := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function coexloct_insert(v_examcode: String;
	v_meddept: String;
	v_seqno: String;
	v_patgoto: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_examcode',v_examcode);
		dce_push_char_NStr(socket,'v_meddept',v_meddept);
		dce_push_char_NStr(socket,'v_seqno',v_seqno);
		dce_push_char_NStr(socket,'v_patgoto',v_patgoto);
		dce_table := dce_submit('wms_dta_server','coexloct_insert',socket);
	end;
	coexloct_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function copatgot_insert(v_patgoto: String;
	v_examdesc: String;
	v_examdetl: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_patgoto',v_patgoto);
		dce_push_char_NStr(socket,'v_examdesc',v_examdesc);
		dce_push_char_NStr(socket,'v_examdetl',v_examdetl);
		dce_table := dce_submit('wms_dta_server','copatgot_insert',socket);
	end;
	copatgot_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function ex_execd(v_codegubn: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_codegubn',v_codegubn);
		dce_table := dce_submit('wms_dta_server','ex_execd',socket);
	end;
	ex_execd := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function copatgot_delete(v_patgoto: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_patgoto',v_patgoto);
		dce_table := dce_submit('wms_dta_server','copatgot_delete',socket);
	end;
	copatgot_delete := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function coexloct_delete(v_examcode: String;
	v_meddept: String;
	v_seqno: String): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_examcode',v_examcode);
		dce_push_char_NStr(socket,'v_meddept',v_meddept);
		dce_push_char_NStr(socket,'v_seqno',v_seqno);
		dce_table := dce_submit('wms_dta_server','coexloct_delete',socket);
	end;
	coexloct_delete := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
end;

function smr_ordyn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
	dce_table : PTable;
	socket : Integer;
	rv     : Integer;
begin
	dce_table := nil;
	dce_checkver(2,0);
	socket := dce_findserver('wms_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
		dce_table := dce_submit('wms_dta_server','smr_ordyn',socket);
	end;
	smr_ordyn := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
	dce_table_destroy(dce_table);
end;

end.

