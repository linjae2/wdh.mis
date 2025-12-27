unit sld000_c;

interface 

uses SysUtils, Classes;

function cc_cmfmfndt_insert(iformid: String;
	icompid: String;
	ifunname: String;
	itrgevnt: String;
	idescrpt: String): LongInt;
function sl_room_code_gubun1(iroomcode: String;
	var a_roomcode: Variant;
	var a_roomname: Variant;
	var outvars_2: Variant;
	var b_name: Variant;
	var a_eqipcd: Variant;
	var a_eqipcd2: Variant;
	var a_telno: Variant;
	var a_editdate: Variant): LongInt;
function cc_cmcldfnt_all_delete(ifunname: String): LongInt;
function cc_cmfmfndt_delete(iformid: String;
	ifunname: String;
	icompid: String): LongInt;
function cc_cmfrmdftall_select(iformid: String;
	var formname: Variant;
	var sysid: Variant;
	var descrpt: Variant;
	var frmhelp: Variant;
	var outvars_4: Variant;
	var creid: Variant;
	var outvars_6: Variant;
	var modid: Variant): LongInt;
function cc_userlist_name_select(usernm: String;
	var empno: Variant;
	var name: Variant): LongInt;
function cc_cmiopdft_select(ifunname: String;
	var iotype: Variant;
	var seqno: Variant;
	var param: Variant;
	var datatype: Variant;
	var datalen: Variant;
	var tablename: Variant;
	var descrpt: Variant): LongInt;
function sl_code_list(icode: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
function sl_system_code_gubun(var a_code: Variant;
	var codename: Variant): LongInt;
function cc_cmcldfnt_select(ifunname: String;
	var cldfun: Variant;
	var descrpt: Variant): LongInt;
function cc_cmfmfndt_update(idescrpt: String;
	itrgevnt: String;
	iformid: String;
	icompid: String;
	ifunname: String): LongInt;
function cc_cmsvrdft_insert(isvrname: String;
	isvrtype: String;
	isysid: String;
	iuserid: String;
	idescrpt: String): LongInt;
function cc_user_empno_select(empno: String;
	var outvars_000: Variant;
	var name: Variant): LongInt;
function sl_code_delete(ieditid: String;
	icode: String): LongInt;
function cc_cmsvrdft_update(isvrtype: String;
	idescrpt: String;
	isvrname: String;
	isysid: String): LongInt;
function cc_cmfmfndt_funall_delete(ifunname: String): LongInt;
function cc_cmiopdft_insert(ifunname: String;
	iiotype: String;
	iseqno: String;
	iparam: String;
	idatatype: String;
	idatalen: String;
	idescrpt: String;
	itablename: String): LongInt;
function cc_cmfrmdft1_select(isysid: String;
	var formid: Variant;
	var formname: Variant;
	var sysid: Variant;
	var outvars_3: Variant;
	var creid: Variant): LongInt;
function sql_rows_sld000(maxrows: Longint): LongInt;
function cc_form_help_insert(iformid: String;
	ifname: String;
	isysid: String;
	ifrmhelp: String;
	imodid: String): LongInt;
function cc_cmiopdft_delete(ifunname: String;
	iiotype: String;
	iseqno: String;
	iparam: String): LongInt;
function sl_groupbycode_list(icode: String;
	var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
function cc_cmcldfnt_insert(ifunname: String;
	icldfun: String;
	idescrpt: String): LongInt;
function sl_codefull_list(icode: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant;
	var enddate: Variant): LongInt;
function sl_system_code_detail(icode: String;
	var a_code: Variant;
	var codename: Variant): LongInt;
function cc_cmcldfnt_delete(ifunname: String;
	icldfun: String): LongInt;
function sl_codecond_list(iadhoc: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
function cc_cmfundft_only_select(ifunname: String;
	var svrname: Variant;
	var funtype: Variant;
	var sysid: Variant;
	var uselevel: Variant;
	var pfmlevel: Variant;
	var onbattype: Variant;
	var seclevel: Variant;
	var usesys: Variant;
	var tabname1: Variant;
	var tabname2: Variant;
	var tabname3: Variant;
	var rtnvalue: Variant;
	var descrpt: Variant;
	var spec: Variant;
	var sqltext: Variant;
	var a_credate: Variant;
	var creid: Variant;
	var a_moddate: Variant;
	var modid: Variant): LongInt;
function sl_part_code_select(icode: String;
	var code: Variant;
	var codename: Variant): LongInt;
function sl_groupfull_list(var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant;
	var enddate: Variant): LongInt;
function cc_system_code_select(var sysid: Variant): LongInt;
function sl_notinroom_code_gubun(var roomcode: Variant;
	var roomname: Variant): LongInt;
function cc_meddept_code_select(icondition: String;
	var meddept: Variant;
	var sdeptnm: Variant): LongInt;
function cc_cmfundft_core_list(isysid: String;
	var a_funname: Variant;
	var funtype: Variant;
	var svrname: Variant;
	var a_descrpt: Variant): LongInt;
function sl_groupcode_list(icode: String;
	var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant;
	var enddate: Variant): LongInt;
function sl_slip_code_select(iroomcode: String;
	var a_ordcode: Variant;
	var a_slipcode: Variant): LongInt;
function cc_sys_tab_select(sysdid: String;
	var a: Variant): LongInt;
function cc_cmiopdft_type_select(ifunname: String;
	iiotype: String;
	var seqno: Variant;
	var param: Variant;
	var datatype: Variant;
	var datalen: Variant;
	var descrpt: Variant;
	var tablename: Variant): LongInt;
function cc_cmfrmdft_select(isysid: String;
	var formid: Variant;
	var formname: Variant;
	var sysid: Variant;
	var descrpt: Variant;
	var frmhelp: Variant): LongInt;
function sl_codefull_select(icode: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
function cc_exever_update(iexever: String;
	iexename: String): LongInt;
function cc_objects_select(var owner: Variant;
	var object_name: Variant;
	var object_type: Variant;
	var status: Variant): LongInt;
function cc_form_help_select(iformid: String;
	var formid: Variant;
	var formname: Variant;
	var sysid: Variant;
	var frmhelp: Variant): LongInt;
function sl_code_insert(icode: String;
	icodename: String;
	ieditid: String): LongInt;
function cc_cmfundft_select(isvrname: String;
	isysid: String;
	var funname: Variant;
	var funtype: Variant;
	var uselevel: Variant;
	var pfmlevel: Variant;
	var onbattype: Variant;
	var seclevel: Variant;
	var tabname1: Variant;
	var tabname2: Variant;
	var tabname3: Variant;
	var rtnvalue: Variant;
	var descrpt: Variant;
	var spec: Variant;
	var sqltext: Variant): LongInt;
function cc_slpatbav_inf_select(ipatno: String;
	var patno: Variant;
	var patname: Variant;
	var outvars_2: Variant;
	var sex: Variant): LongInt;
function cc_su_bank_code_select(icondition: String;
	var bankcode: Variant;
	var bankname: Variant): LongInt;
function cc_current_time_select(var systime: Variant): LongInt;
function cc_cmfmfndt_all_delete(iformid: String): LongInt;
function cc_form_list_select(isysid: String;
	var formid: Variant;
	var formname: Variant;
	var outvars_2: Variant): LongInt;
function cc_cmfrmdft_insert(iformid: String;
	iformname: String;
	isysid: String;
	idescrpt: String;
	iuserid: String): LongInt;
function cc_cmfrmdft_delete(iformid: String;
	isysid: String): LongInt;
function cc_cmfundft_insert(ifunname: String;
	isvrname: String;
	ifuntype: String;
	isysid: String;
	iuselevel: String;
	ipfmlevel: String;
	ionbattype: String;
	iseclevel: String;
	iusesys: String;
	itabname1: String;
	itabname2: String;
	itabname3: String;
	irtnvalue: String;
	idescrpt: String;
	ispec: String;
	isqltext: String;
	icreid: String): LongInt;
function cc_cmiopdft_all_delete(ifunname: String): LongInt;
function cc_cmfundft_delete(ifunname: String): LongInt;
function cc_cmfrmdft_update(idescrpt: String;
	ifromname: String;
	iformid: String;
	isysid: String): LongInt;
function cc_grgmlist_select(isysid: String;
	var a_sysid: Variant;
	var b_pgmid: Variant;
	var b_pname: Variant;
	var a_exever: Variant): LongInt;
function cc_cmfmfndttrim_select(iformid: String;
	var a_compid: Variant;
	var a_funname: Variant;
	var trgevnt: Variant;
	var a_descrpt: Variant): LongInt;
function cc_cmfundft_update(ifuntype: String;
	iuselevel: String;
	ipfmlevel: String;
	ionbat: String;
	iseclevel: String;
	itabname1: String;
	itabname2: String;
	itabname3: String;
	irtnvalue: String;
	idescrpt: String;
	ispec: String;
	isqltext: String;
	ifunname: String;
	isysid: String): LongInt;
function sl_code_update(icodename: String;
	ieditid: String;
	icode: String): LongInt;
function sl_codename_select(icode: String;
	var codename: Variant): LongInt;
function cc_form_help_update(ifrmhelp: String;
	iuserid: String;
	iformid: String): LongInt;
function sql_set_max_rows_sld000(maxrows: Longint): LongInt;
function sl_room_code_detail(iroomcode: String;
	var roomcode: Variant;
	var roomname: Variant): LongInt;
function cc_su_postzip_code_select(icondition: String;
	var zipcd: Variant;
	var zipaddr: Variant): LongInt;
function cc_cmfmfndt_select(iformid: String;
	var compid: Variant;
	var funname: Variant;
	var trgevnt: Variant;
	var descrpt: Variant): LongInt;
function sql_prepare_sld000(db: String;
	login: String;
	pwd: String): LongInt;
function sl_room_code_gubun(iroomcode: String;
	var roomcode: Variant;
	var roomname: Variant): LongInt;
function cc_system_lock_select(var un: Variant;
	var ou: Variant;
	var sid: Variant;
	var ser: Variant;
	var ty: Variant;
	var mh: Variant;
	var ob: Variant;
	var id1: Variant;
	var mr: Variant): LongInt;
function cc_function_list_select(isysid: String;
	var a_svrname: Variant;
	var a_svrtype: Variant;
	var b_funname: Variant;
	var b_funtype: Variant;
	var b_descrpt: Variant;
	var outvars_5: Variant;
	var b_spec: Variant;
	var b_modid: Variant;
	var b_moddate: Variant): LongInt;
function cc_postzip_code_select(icondition: String;
	var zipcd: Variant;
	var zipaddr: Variant): LongInt;
function sl_group_select(var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
function cc_userlist_code_select(empno: String;
	var outvars_000: Variant;
	var name: Variant): LongInt;
function cc_datetime_check_select(instring: String;
	inform: String;
	var outdate: Variant;
	var outrow: Variant): LongInt;
function sl_slip_gubun_select(iroomcode: String;
	var a_slipcode: Variant;
	var b_slipname: Variant): LongInt;
function cc_cmsvrdft_select(isysid: String;
	var svrname: Variant;
	var svrtype: Variant;
	var descrpt: Variant): LongInt;


implementation

function sql_prepare_sld000(db: String;
	login: String;
	pwd: String): LongInt;
var
	rv     : Integer;
begin
end;

function sql_rows_sld000(maxrows: Longint): LongInt;
var
	socket : Integer;
	rv     : Integer;
begin
end;

function sql_set_max_rows_sld000(maxrows: Longint): LongInt;

begin

end;

function sl_code_list(icode: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
begin

end;

function sl_codecond_list(iadhoc: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_codefull_list(icode: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant;
	var enddate: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_codefull_select(icode: String;
	var code: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_groupfull_list(var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant;
	var enddate: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_group_select(var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_groupcode_list(icode: String;
	var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant;
	var enddate: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_groupbycode_list(icode: String;
	var outvars_0: Variant;
	var codename: Variant;
	var editid: Variant;
	var editdate: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_codename_select(icode: String;
	var codename: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_code_insert(icode: String;
	icodename: String;
	ieditid: String): LongInt;
var
	rv     : Integer;
begin

end;

function sl_code_update(icodename: String;
	ieditid: String;
	icode: String): LongInt;
var
	rv     : Integer;
begin

end;

function sl_code_delete(ieditid: String;
	icode: String): LongInt;
var
	rv     : Integer;
begin

end;

function sl_part_code_select(icode: String;
	var code: Variant;
	var codename: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_system_code_gubun(var a_code: Variant;
	var codename: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_system_code_detail(icode: String;
	var a_code: Variant;
	var codename: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_room_code_gubun(iroomcode: String;
	var roomcode: Variant;
	var roomname: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_notinroom_code_gubun(var roomcode: Variant;
	var roomname: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_slip_gubun_select(iroomcode: String;
	var a_slipcode: Variant;
	var b_slipname: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_room_code_detail(iroomcode: String;
	var roomcode: Variant;
	var roomname: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_slip_code_select(iroomcode: String;
	var a_ordcode: Variant;
	var a_slipcode: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function sl_room_code_gubun1(iroomcode: String;
	var a_roomcode: Variant;
	var a_roomname: Variant;
	var outvars_2: Variant;
	var b_name: Variant;
	var a_eqipcd: Variant;
	var a_eqipcd2: Variant;
	var a_telno: Variant;
	var a_editdate: Variant): LongInt;
var
	socket : Integer;
	rv     : Integer;
begin
end;

function cc_user_empno_select(empno: String;
	var outvars_000: Variant;
	var name: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_userlist_code_select(empno: String;
	var outvars_000: Variant;
	var name: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_userlist_name_select(usernm: String;
	var empno: Variant;
	var name: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_datetime_check_select(instring: String;
	inform: String;
	var outdate: Variant;
	var outrow: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_current_time_select(var systime: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_su_postzip_code_select(icondition: String;
	var zipcd: Variant;
	var zipaddr: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_su_bank_code_select(icondition: String;
	var bankcode: Variant;
	var bankname: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_meddept_code_select(icondition: String;
	var meddept: Variant;
	var sdeptnm: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_slpatbav_inf_select(ipatno: String;
	var patno: Variant;
	var patname: Variant;
	var outvars_2: Variant;
	var sex: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_postzip_code_select(icondition: String;
	var zipcd: Variant;
	var zipaddr: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_form_help_select(iformid: String;
	var formid: Variant;
	var formname: Variant;
	var sysid: Variant;
	var frmhelp: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_form_help_update(ifrmhelp: String;
	iuserid: String;
	iformid: String): LongInt;
var
	rv     : Integer;
begin
end;

function cc_form_help_insert(iformid: String;
	ifname: String;
	isysid: String;
	ifrmhelp: String;
	imodid: String): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfrmdft_select(isysid: String;
	var formid: Variant;
	var formname: Variant;
	var sysid: Variant;
	var descrpt: Variant;
	var frmhelp: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfrmdft1_select(isysid: String;
	var formid: Variant;
	var formname: Variant;
	var sysid: Variant;
	var outvars_3: Variant;
	var creid: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfrmdftall_select(iformid: String;
	var formname: Variant;
	var sysid: Variant;
	var descrpt: Variant;
	var frmhelp: Variant;
	var outvars_4: Variant;
	var creid: Variant;
	var outvars_6: Variant;
	var modid: Variant): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfrmdft_update(idescrpt: String;
	ifromname: String;
	iformid: String;
	isysid: String): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfrmdft_insert(iformid: String;
	iformname: String;
	isysid: String;
	idescrpt: String;
	iuserid: String): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfrmdft_delete(iformid: String;
	isysid: String): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfmfndt_all_delete(iformid: String): LongInt;
var
	rv     : Integer;
begin
end;

function cc_cmfmfndt_funall_delete(ifunname: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfmfndt_delete(iformid: String;
	ifunname: String;
	icompid: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfmfndt_select(iformid: String;
	var compid: Variant;
	var funname: Variant;
	var trgevnt: Variant;
	var descrpt: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfmfndttrim_select(iformid: String;
	var a_compid: Variant;
	var a_funname: Variant;
	var trgevnt: Variant;
	var a_descrpt: Variant): LongInt;
var

	rv     : Integer;
begin

end;

function cc_cmfmfndt_update(idescrpt: String;
	itrgevnt: String;
	iformid: String;
	icompid: String;
	ifunname: String): LongInt;
var

	rv     : Integer;
begin

end;

function cc_cmfmfndt_insert(iformid: String;
	icompid: String;
	ifunname: String;
	itrgevnt: String;
	idescrpt: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmsvrdft_select(isysid: String;
	var svrname: Variant;
	var svrtype: Variant;
	var descrpt: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmsvrdft_update(isvrtype: String;
	idescrpt: String;
	isvrname: String;
	isysid: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmsvrdft_insert(isvrname: String;
	isvrtype: String;
	isysid: String;
	iuserid: String;
	idescrpt: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_system_code_select(var sysid: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfundft_select(isvrname: String;
	isysid: String;
	var funname: Variant;
	var funtype: Variant;
	var uselevel: Variant;
	var pfmlevel: Variant;
	var onbattype: Variant;
	var seclevel: Variant;
	var tabname1: Variant;
	var tabname2: Variant;
	var tabname3: Variant;
	var rtnvalue: Variant;
	var descrpt: Variant;
	var spec: Variant;
	var sqltext: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfundft_only_select(ifunname: String;
	var svrname: Variant;
	var funtype: Variant;
	var sysid: Variant;
	var uselevel: Variant;
	var pfmlevel: Variant;
	var onbattype: Variant;
	var seclevel: Variant;
	var usesys: Variant;
	var tabname1: Variant;
	var tabname2: Variant;
	var tabname3: Variant;
	var rtnvalue: Variant;
	var descrpt: Variant;
	var spec: Variant;
	var sqltext: Variant;
	var a_credate: Variant;
	var creid: Variant;
	var a_moddate: Variant;
	var modid: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfundft_core_list(isysid: String;
	var a_funname: Variant;
	var funtype: Variant;
	var svrname: Variant;
	var a_descrpt: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfundft_update(ifuntype: String;
	iuselevel: String;
	ipfmlevel: String;
	ionbat: String;
	iseclevel: String;
	itabname1: String;
	itabname2: String;
	itabname3: String;
	irtnvalue: String;
	idescrpt: String;
	ispec: String;
	isqltext: String;
	ifunname: String;
	isysid: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfundft_insert(ifunname: String;
	isvrname: String;
	ifuntype: String;
	isysid: String;
	iuselevel: String;
	ipfmlevel: String;
	ionbattype: String;
	iseclevel: String;
	iusesys: String;
	itabname1: String;
	itabname2: String;
	itabname3: String;
	irtnvalue: String;
	idescrpt: String;
	ispec: String;
	isqltext: String;
	icreid: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmfundft_delete(ifunname: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmiopdft_all_delete(ifunname: String): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmiopdft_type_select(ifunname: String;
	iiotype: String;
	var seqno: Variant;
	var param: Variant;
	var datatype: Variant;
	var datalen: Variant;
	var descrpt: Variant;
	var tablename: Variant): LongInt;
var
	rv     : Integer;
begin

end;

function cc_cmcldfnt_all_delete(ifunname: String): LongInt;
var
	rv     : Integer;
begin

end;



function cc_cmiopdft_select(ifunname: String;
	var iotype: Variant;
	var seqno: Variant;
	var param: Variant;
	var datatype: Variant;
	var datalen: Variant;
	var tablename: Variant;
	var descrpt: Variant): LongInt;
var
	rv     : Integer;
begin

end;




function cc_cmcldfnt_select(ifunname: String;
	var cldfun: Variant;
	var descrpt: Variant): LongInt;
var
	rv     : Integer;
begin

end;




function cc_cmiopdft_delete(ifunname: String;
	iiotype: String;
	iseqno: String;
	iparam: String): LongInt;
var
	rv     : Integer;
begin

end;




function cc_cmcldfnt_delete(ifunname: String;
	icldfun: String): LongInt;
var
	rv     : Integer;
begin

end;




function cc_cmiopdft_insert(ifunname: String;
	iiotype: String;
	iseqno: String;
	iparam: String;
	idatatype: String;
	idatalen: String;
	idescrpt: String;
	itablename: String): LongInt;
var
	rv     : Integer;
begin

end;




function cc_cmcldfnt_insert(ifunname: String;
	icldfun: String;
	idescrpt: String): LongInt;
var
	rv     : Integer;
begin

end;




function cc_sys_tab_select(sysdid: String;
	var a: Variant): LongInt;
var
	rv     : Integer;
begin

end;




function cc_function_list_select(isysid: String;
	var a_svrname: Variant;
	var a_svrtype: Variant;
	var b_funname: Variant;
	var b_funtype: Variant;
	var b_descrpt: Variant;
	var outvars_5: Variant;
	var b_spec: Variant;
	var b_modid: Variant;
	var b_moddate: Variant): LongInt;
var
	rv     : Integer;
begin

end;




function cc_form_list_select(isysid: String;
	var formid: Variant;
	var formname: Variant;
	var outvars_2: Variant): LongInt;
var
	rv     : Integer;
begin

end;




function cc_objects_select(var owner: Variant;
	var object_name: Variant;
	var object_type: Variant;
	var status: Variant): LongInt;
var
	rv     : Integer;
begin

end;




function cc_grgmlist_select(isysid: String;
	var a_sysid: Variant;
	var b_pgmid: Variant;
	var b_pname: Variant;
	var a_exever: Variant): LongInt;
var
	rv     : Integer;
begin

end;




function cc_exever_update(iexever: String;
	iexename: String): LongInt;
var
	rv     : Integer;
begin

end;




function cc_system_lock_select(var un: Variant;
	var ou: Variant;
	var sid: Variant;
	var ser: Variant;
	var ty: Variant;
	var mh: Variant;
	var ob: Variant;
	var id1: Variant;
	var mr: Variant): LongInt;
var
	rv     : Integer;
begin

end;




end.

