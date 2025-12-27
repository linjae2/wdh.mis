unit smrposwms_c;

interface

uses SysUtils, Classes, Variants;

function wms_dta_wmsfmain_s01( v_userid: string;
  v_password: string;
  var va_pwupdtt: Variant;
  var va_getdate: Variant ): LongInt;
function wms_dta_file_s( v_table: string;
  v_workdate: string;
  v_userid: string;
  var filename: Variant;
  var extension: Variant;
  var attachfile_size: Longint;
  var attachfile: Pointer ): LongInt;
function wms_dta_updpass( v_password: string;
  v_pwupdtt: string;
  v_userid: string ): LongInt;
function pannt_delete: LongInt;
function coexloct_all( var c_deptname: Variant;
  var a_meddept: Variant;
  var a_seqno: Variant;
  var a_examcode: Variant;
  var a_patgoto: Variant;
  var b_examdesc: Variant ): LongInt;
function wms_dta_mail( v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string ): LongInt;
function wms_dta_mail_text( v_workdate: string;
  v_userid: string;
  var atext: Variant ): LongInt;
function sl_select( var slipcode: Variant;
  var slipname: Variant ): LongInt;
function wms_dta_mail_del( v_workdate: string;
  v_userid: string ): LongInt;
function pos_dta_posfpann_i01( v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer ): LongInt;
function sql_prepare_smrposwms( db: string;
  login: string;
  pwd: string ): LongInt;
function coexloct_insert( v_examcode: string;
  v_meddept: string;
  v_seqno: string;
  v_patgoto: string ): LongInt;
function coexloct_delete( v_examcode: string;
  v_meddept: string;
  v_seqno: string ): LongInt;
function suga_insert( v_sugacode: string;
  v_suganame: string;
  v_sugagrp: string;
  v_recdtype: string;
  v_inputtyp: string;
  v_slipcode: string;
  v_meddept1: string;
  v_meddept2: string;
  v_ordyn: string;
  v_formgubn1: string;
  v_formgubn2: string;
  v_unitqty: string;
  v_icdtcode: string;
  v_efectcode: string;
  v_checkqty: string;
  v_abcino: string;
  v_dostype: string;
  v_drugtype: string;
  v_drugkind: string;
  v_opinion: string;
  v_prexamyn: string;
  v_spccode1: string;
  v_spccode2: string;
  v_unitpri: string;
  v_rsvyn: string;
  v_fitstyn: string;
  v_secondyn: string;
  v_dentyn: string;
  v_appldate: string ): LongInt;
function wms_dta_send_del( v_workdate: string;
  v_userid: string ): LongInt;
function wms_dta_wmsfmain_s02( var checkterm: Variant ): LongInt;
function suga_after( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
function sql_set_max_rows_smrposwms( maxrows: Longint ): LongInt;
function sl_update( v_slipname: string;
  v_slipcode: string ): LongInt;
function smr_dta_smrfpwck_u01( v_checkterm: string ): LongInt;
function gamast1t_up( v_depttelno: string;
  v_bptelno: string;
  v_telno: string;
  v_zipno: string;
  v_address: string;
  v_handtelno: string;
  v_empno: string ): LongInt;
function wms_dta_pannt( v_gubun: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var outvars_4: Variant;
  var a_userid: Variant;
  var a_count9: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;

function wms_dta_pannt_s01( i_searchtext: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var outvars_4: Variant;
  var a_userid: Variant;
  var a_count9: Variant;
  var a_filename: Variant;
  var a_extension: Variant): LongInt;

function ex_delete( v_userid: string;
  v_rtblnm: string ): LongInt;
function smr_dta_smrfpwck_s01( var checkterm: Variant ): LongInt;
function wms_dta_wmsfmain_i01( v_userid: string;
  v_lstlogdt: string;
  v_execfile: string;
  v_workdate: string;
  v_userip: string;
  v_usergrp: string;
  v_pcname: string ): LongInt;
function pos_dta_posfpann_i02( v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string ): LongInt;
function suga_select( v_sugacode: string;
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
  var itemcode: Variant ): LongInt;
function ss_select( v_upslipcd: string;
  var slipcode: Variant;
  var slipname: Variant ): LongInt;
function acsuga_yn( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
function ex_insert( v_userid: string;
  v_rtblnm: string ): LongInt;
function gamast1t_sel( hosptype: string;
  hname: string;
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
  var phoneno2: Variant ): LongInt;
function smr_dta_mail_cnt( v_recid: string;
  var outvars_0: Variant ): LongInt;
function suga_update( v_suganame: string;
  v_sugagrp: string;
  v_recdtype: string;
  v_inputtyp: string;
  v_slipcode: string;
  v_meddept1: string;
  v_meddept2: string;
  v_ordyn: string;
  v_formgubn1: string;
  v_formgubn2: string;
  v_unitqty: string;
  v_icdtcode: string;
  v_efectcode: string;
  v_checkqty: string;
  v_abcino: string;
  v_dostype: string;
  v_drugtype: string;
  v_drugkind: string;
  v_opinion: string;
  v_prexamyn: string;
  v_spccode1: string;
  v_spccode2: string;
  v_unitpri: string;
  v_rsvyn: string;
  v_firstyn: string;
  v_secondyn: string;
  v_dentyn: string;
  v_appldate: string;
  v_sugacode: string ): LongInt;
function wms_dta_wmsfmain_s03( v_userid: string;
  var a_rtbl: Variant;
  var b_rtblnm: Variant ): LongInt;
function suga_sddgcdmt_dg( v_sugacode: string;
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
  var b_hosp3: Variant ): LongInt;
function smr_dta_updpass( v_password: string;
  v_pwupdtt: string;
  v_userid: string ): LongInt;
function suga_sddgcdmt_ij( v_sugacode: string;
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
  var b_hosp3: Variant ): LongInt;
function wms_dta_upmailacct( v_mailacct: string;
  v_userid: string ): LongInt;
function wms_dta_mailt01( v_recid: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;
function wms_dta_pann_del( v_workdate: string;
  v_userid: string ): LongInt;
function wms_dta_mailt02( v_recid: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var outvars_4: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;
function wms_dta_mailt03( v_recdate: string;
  v_workdate: string;
  v_userid: string ): LongInt;
function suga_cnt( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
function ss_update( v_slipname: string;
  v_slipcode: string;
  v_upslipcd: string ): LongInt;
function sl_delete( v_slipcode: string ): LongInt;
function ex_execi( v_codegubn: string;
  v_codename: string ): LongInt;
function sl_insert( v_slipcode: string;
  v_slipname: string ): LongInt;
function suga_acsugamt( v_sugacode: string;
  var sugagrp: Variant;
  var krname: Variant;
  var recdtype: Variant;
  var inputtyp: Variant ): LongInt;
function suga_slxbcodt( v_sugacode: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant ): LongInt;
function suga_mdxdiemt( v_sugacode: string;
  v_sugagrp: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant ): LongInt;
function sl_cnt( v_slipcode: string;
  var outvars_0: Variant ): LongInt;
function exec_all( var codegubn: Variant;
  var codename: Variant ): LongInt;
function wms_dta_mail_i1( v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer ): LongInt;
function wms_dta_mail_i2( v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string ): LongInt;
function suga_before( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
function sugr_select( var sugagrp: Variant;
  var sugagrpnm: Variant ): LongInt;
function gamast1t_sel2( empno: string;
  var htel: Variant;
  var ctel: Variant;
  var hpost: Variant;
  var hjuso: Variant;
  var phone: Variant ): LongInt;
function wms_dta_send( v_userid: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var outvars_4: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;
function smr_ordyn( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
function suga_srxexcdt( v_sugacode: string;
  v_sugagrp: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant;
  var b_opinion: Variant;
  var b_roomcode: Variant ): LongInt;
function pos_dta_hname( v_userid: string;
  var a_hname: Variant;
  var b_deptname: Variant ): LongInt;
function gazipnot_sel( zipcode: string;
  var zipnm: Variant ): LongInt;
function ss_delete( v_slipcode: string;
  v_upslipcd: string ): LongInt;
function cocodemt_sel( var commcode: Variant;
  var codename: Variant ): LongInt;
function copatgot_all( var patgoto: Variant;
  var examdesc: Variant;
  var examdetl: Variant ): LongInt;
function wms_dta_recid( v_hname: string;
  var a_userid: Variant;
  var b_deptname: Variant ): LongInt;
function suga_delete( v_sugacode: string ): LongInt;
function ex_cnt( v_userid: string;
  v_rtblnm: string;
  var outvars_0: Variant ): LongInt;
function wms_dta_selmailacct( v_userid: string;
  var mailacct: Variant ): LongInt;
function suga_cntwj( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
function ex_select( v_userid: string;
  var a_userid: Variant;
  var a_rtblnm: Variant;
  var b_codename: Variant ): LongInt;
function wms_dta_pann( v_workdate: string;
  v_userid: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_gubun: string ): LongInt;
function ss_insert( v_slipcode: string;
  v_slipname: string;
  v_upslipcd: string ): LongInt;
function ss_cnt( v_slipcode: string;
  v_upslipcd: string;
  var outvars_0: Variant ): LongInt;
function copatgot_insert( v_patgoto: string;
  v_examdesc: string;
  v_examdetl: string ): LongInt;
function ex_execd( v_codegubn: string ): LongInt;
function copatgot_delete( v_patgoto: string ): LongInt;
function suga_slxitemt( v_sugacode: string;
  v_sugagrp: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant;
  var b_prexamyn: Variant;
  var b_spccode1: Variant;
  var b_spccode2: Variant;
  var b_rsvexayn: Variant ): LongInt;
function wms_dta_pann_text( v_workdate: string;
  v_userid: string;
  var atext: Variant ): LongInt;
function smr_meddept( var meddept: Variant;
  var deptname: Variant ): LongInt;
function sql_rows_smrposwms( maxrows: Longint ): LongInt;
function wms_dta_pann_up( v_workdate: string;
  v_userid: string ): LongInt;
function smr_dta_selmain01( v_userid: string;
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
  var update_need: Variant ): LongInt;

function POS_DTA_COCODEMT_QRY01( i_codegubn: string;
  var v_commcode: Variant;
  var v_codename: Variant): LongInt;

implementation

uses DataModuleUnit, DB, ComFunc, Dialogs;

function sql_prepare_smrposwms( db: string;
  login: string;
  pwd: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'db',db);
    dce_push_char_NStr(socket,'login',login);
    dce_push_char_NStr(socket,'pwd',pwd);
    dce_table := dce_submit('smrposwms','sql_prepare_smrposwms',socket);
   end;
   sql_prepare_smrposwms := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function sql_rows_smrposwms( maxrows: Longint ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_long(socket,'maxrows',maxrows);
    dce_table := dce_submit('smrposwms','sql_rows_smrposwms',socket);
   end;
   sql_rows_smrposwms := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function sql_set_max_rows_smrposwms( maxrows: Longint ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_long(socket,'maxrows',maxrows);
    dce_table := dce_submit('smrposwms','sql_set_max_rows_smrposwms',socket);
   end;
   sql_set_max_rows_smrposwms := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function suga_before( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_before',socket);
   end;
   suga_before := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function suga_after( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_after',socket);
   end;
   suga_after := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_wmsfmain_s01( v_userid: string;
  v_password: string;
  var va_pwupdtt: Variant;
  var va_getdate: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_password',v_password);
    dce_table := dce_submit('smrposwms','wms_dta_wmsfmain_s01',socket);
   end;
   wms_dta_wmsfmain_s01 := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'va_pwupdtt',va_pwupdtt);
   rv := dce_pop_Narr(dce_table,'va_getdate',va_getdate);
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_wmsfmain_s02( var checkterm: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','wms_dta_wmsfmain_s02',socket);
   end;
   wms_dta_wmsfmain_s02 := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'checkterm',checkterm);
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_wmsfmain_s03( v_userid: string;
  var a_rtbl: Variant;
  var b_rtblnm: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','wms_dta_wmsfmain_s03',socket);
   end;
   wms_dta_wmsfmain_s03 := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'a_rtbl',a_rtbl);
   rv := dce_pop_Narr(dce_table,'b_rtblnm',b_rtblnm);
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_wmsfmain_i01( v_userid: string;
  v_lstlogdt: string;
  v_execfile: string;
  v_workdate: string;
  v_userip: string;
  v_usergrp: string;
  v_pcname: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_lstlogdt',v_lstlogdt);
    dce_push_char_NStr(socket,'v_execfile',v_execfile);
    dce_push_char_NStr(socket,'v_workdate',v_workdate);
    dce_push_char_NStr(socket,'v_userip',v_userip);
    dce_push_char_NStr(socket,'v_usergrp',v_usergrp);
    dce_push_char_NStr(socket,'v_pcname',v_pcname);
    dce_table := dce_submit('smrposwms','wms_dta_wmsfmain_i01',socket);
   end;
   wms_dta_wmsfmain_i01 := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_updpass( v_password: string;
  v_pwupdtt: string;
  v_userid: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_password',v_password);
    dce_push_char_NStr(socket,'v_pwupdtt',v_pwupdtt);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','wms_dta_updpass',socket);
   end;
   wms_dta_updpass := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_pann( v_workdate: string;
  v_userid: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_gubun: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_workdate',v_workdate);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
    dce_push_char_NStr(socket,'v_enddate',v_enddate);
    dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
    dce_push_char_NStr(socket,'v_text',v_text);
    dce_push_char_NStr(socket,'v_gubun',v_gubun);
    dce_table := dce_submit('smrposwms','wms_dta_pann',socket);
   end;
   wms_dta_pann := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function pos_dta_posfpann_i01( v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer ): LongInt;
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
   socket := dce_findserver('smrposwms');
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
    dce_table := dce_submit('smrposwms','pos_dta_posfpann_i01',socket);
   end;
   pos_dta_posfpann_i01 := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function pos_dta_posfpann_i02( v_workdate: string;
  v_userid: string;
  v_gubun: string;
  v_fromdate: string;
  v_enddate: string;
  v_rsltname: string;
  v_text: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_workdate',v_workdate);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_gubun',v_gubun);
    dce_push_char_NStr(socket,'v_fromdate',v_fromdate);
    dce_push_char_NStr(socket,'v_enddate',v_enddate);
    dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
    dce_push_char_NStr(socket,'v_text',v_text);
    dce_table := dce_submit('smrposwms','pos_dta_posfpann_i02',socket);
   end;
   pos_dta_posfpann_i02 := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_mail( v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_workdate',v_workdate);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_recid',v_recid);
    dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
    dce_push_char_NStr(socket,'v_text',v_text);
    dce_table := dce_submit('smrposwms','wms_dta_mail',socket);
   end;
   wms_dta_mail := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_recid( v_hname: string;
  var a_userid: Variant;
  var b_deptname: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_hname',v_hname);
    dce_table := dce_submit('smrposwms','wms_dta_recid',socket);
   end;
   wms_dta_recid := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
   rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_pannt( v_gubun: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var outvars_4: Variant;
  var a_userid: Variant;
  var a_count9: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
          'select convert(char(10), a.workdate, 111)+'' ''+' +
          '   convert(char(8), a.workdate, 108) workdate,' +
          '   a.rsltname,' +
          '   b.hname,' +
          '   CASE isnull(b.meddept, ''*'') '+
          '     WHEN ''*'' THEN d.grpname ' +
          '     ELSE c.deptname ' +
          '   END deptname,' +
          '   convert(char(10), a.enddate, 111) enddate,' +
          '   a.userid,' +
          '   a.count1,' +
          '   a.filename,' +
          '   a.extension,' +
          '   b.meddept' +
          ' from   mdxpannt a , cousermt b, codeptmt c, cogrpwmt d'
      );
      if v_gubun <> '-1' then
        SQL.Add(
          ' where  a.gubun = :v_gubun AND '
        )
      else
        SQL.Add(
          ' WHERE  a.gubun != ''X'' AND '          // X 는 자료실로 이용한다.
        );
      SQL.Add(
          '   b.groupw = d.groupw ' +
          '   and a.enddate >= dateadd(dd, -1, getdate()) ' +
          '   and  a.userid = b.userid ' +
          '   and  b.meddept *= c.meddept ' +  // 진료과가 없는경우 대비
          ' order  by a.workdate desc '
        );
      if v_gubun <> '-1' then
        ParamByName( 'v_gubun' ).Value := v_gubun;
      try
        Open( );
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate( [0, Result - 1], varVariant );
          a_rsltname := VarArrayCreate( [0, Result - 1], varVariant );
          b_hname := VarArrayCreate( [0, Result - 1], varVariant );
          c_deptname := VarArrayCreate( [0, Result - 1], varVariant );
          outvars_4 := VarArrayCreate( [0, Result - 1], varVariant );
          a_userid := VarArrayCreate( [0, Result - 1], varVariant );
          a_count9 := VarArrayCreate( [0, Result - 1], varVariant );
          a_filename := VarArrayCreate( [0, Result - 1], varVariant );
          a_extension := VarArrayCreate( [0, Result - 1], varVariant );
          for i := 0 to Result - 1 do begin
            outvars_0[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            b_hname[i] := Fields[2].AsString;
            c_deptname[i] := Fields[3].AsString;
            outvars_4[i] := Fields[4].AsString;
            a_userid[i] := Fields[5].AsString;
            a_count9[i] := Fields[6].AsString;
            a_filename[i] := Fields[7].AsString;
            a_extension[i] := Fields[8].AsString;

            Next( );
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

function wms_dta_pannt_s01( i_searchtext: string;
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
  i: Integer;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
          'select convert(char(10), a.workdate, 111)+'' ''+' +
          '   convert(char(8), a.workdate, 108) workdate,' +
          '   a.rsltname,' +
          '   b.hname,' +
          '   c.deptname,' +
          '   convert(char(10), a.enddate, 111) enddate,' +
          '   a.userid,' +
          '   a.count1,' +
          '   a.filename,' +
          '   a.extension,' +
          '   b.meddept' +
          ' from   mdxpannt a , cousermt b, codeptmt c' +
          ' where a.gubun = ''X'' ' +  // 자료실에서만 찾기
          '   and a.userid = b.userid ' +
          '   and c.meddept =* b.meddept '
      );
      if i_searchtext <> '' then
        SQL.Add(
          '   and (a.rsltname LIKE ''%'' + :i_searchtext + ''%'' ' +
          '      OR b.hname = :i_searchtext) '
        );
      SQL.Add(
          ' order by a.workdate desc '
      );
      if i_searchText <> '' then
        ParamByName('i_searchtext').Value := i_searchtext;
      try
        Open( );
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate( [0, Result - 1], varVariant );
          a_rsltname := VarArrayCreate( [0, Result - 1], varVariant );
          b_hname := VarArrayCreate( [0, Result - 1], varVariant );
          c_deptname := VarArrayCreate( [0, Result - 1], varVariant );
          outvars_4 := VarArrayCreate( [0, Result - 1], varVariant );
          a_userid := VarArrayCreate( [0, Result - 1], varVariant );
          a_count9 := VarArrayCreate( [0, Result - 1], varVariant );
          a_filename := VarArrayCreate( [0, Result - 1], varVariant );
          a_extension := VarArrayCreate( [0, Result - 1], varVariant );
          for i := 0 to Result - 1 do begin
            outvars_0[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            b_hname[i] := Fields[2].AsString;
            c_deptname[i] := Fields[3].AsString;
            outvars_4[i] := Fields[4].AsString;
            a_userid[i] := Fields[5].AsString;
            a_count9[i] := Fields[6].AsString;
            a_filename[i] := Fields[7].AsString;
            a_extension[i] := Fields[8].AsString;

            Next( );
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

function wms_dta_mailt01( v_recid: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
          'select convert(char(10), a.workdate, 111) + '' '' +' +
          '   convert(char(8), a.workdate, 108) workdate,' +
          '   a.rsltname,' +
          '   b.hname,' +
          '   CASE isnull(b.meddept, ''*'')' +
          '     WHEN ''*'' THEN d.grpname' +
          '     ELSE c.deptname' +
          '   END deptname,' +
          '   a.userid,' +
          '   a.filename,' +
          '   a.extension' +
          ' from   mdxmailt a , cousermt b, codeptmt c, cogrpwmt d' +
          ' where  a.receid     = :v_recid ' +
          ' and    a.recedate   is null' +
          ' and    b.userid   = a.userid' +
          ' and    c.meddept =* b.meddept ' +
          ' and    b.groupw = d.groupw' +
          //' and    c.deptcode =* b.workdept' +
          ' order  by a.workdate desc'
        );
      ParamByName( 'v_recid' ).Value := v_recid;
      try
        Open( );
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate( [0, Result - 1], varVariant );
          a_rsltname := VarArrayCreate( [0, Result - 1], varVariant );
          b_hname := VarArrayCreate( [0, Result - 1], varVariant );
          c_deptname := VarArrayCreate( [0, Result - 1], varVariant );
          a_userid := VarArrayCreate( [0, Result - 1], varVariant );
          a_filename := VarArrayCreate( [0, Result - 1], varVariant );
          a_extension := VarArrayCreate( [0, Result - 1], varVariant );
          for i := 0 to Result - 1 do begin
            outvars_0[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            b_hname[i] := Fields[2].AsString;
            c_deptname[i] := Fields[3].AsString;
            a_userid[i] := Fields[4].AsString;
            a_filename[i] := Fields[5].AsString;
            a_extension[i] := Fields[6].AsString;

            Next( );
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

function wms_dta_mailt02( v_recid: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var outvars_4: Variant;
  var a_userid: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'select convert(char(10), a.workdate, 111) + '' '' +' +
        '   convert(char(8), a.workdate, 108) workdate,' +
        '   a.rsltname,' +
        '   b.hname,' +
        '   CASE isnull(b.meddept, ''*'') ' +
        '     WHEN ''*'' THEN d.grpname ' +
        '     ELSE c.deptname ' +
        '   END deptname,' +
        '   convert(char(10), a.recedate, 111) recdate,' +
        '   a.userid,' +
        '   a.filename,' +
        '   a.extension' +
        ' from   mdxmailt a , cousermt b, codeptmt c, cogrpwmt d' +
        ' where  a.receid      = :v_recid ' +
        ' and    a.recedate    is not null' +
        ' and    a.userid   = b.userid' +
        ' and    b.groupw = d.groupw ' +
        ' and    c.meddept =* b.meddept ' +
        //' and    c.deptcode =* b.workdept' +
        ' order  by a.workdate desc'
        );
      ParamByName( 'v_recid' ).Value := v_recid;
      try
        Open( );
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate( [0, Result - 1], varVariant );
          a_rsltname := VarArrayCreate( [0, Result - 1], varVariant );
          b_hname := VarArrayCreate( [0, Result - 1], varVariant );
          c_deptname := VarArrayCreate( [0, Result - 1], varVariant );
          outvars_4 := VarArrayCreate( [0, Result - 1], varVariant );
          a_userid := VarArrayCreate( [0, Result - 1], varVariant );
          a_filename := VarArrayCreate( [0, Result - 1], varVariant );
          a_extension := VarArrayCreate( [0, Result - 1], varVariant );
          for i := 0 to Result - 1 do begin
            outvars_0[i] := Fields[0].AsString;
            a_rsltname[i] := Fields[1].AsString;
            b_hname[i] := Fields[2].AsString;
            c_deptname[i] := Fields[3].AsString;
            outvars_4[i] := Fields[4].AsString;
            a_userid[i] := Fields[5].AsString;
            a_filename[i] := Fields[6].AsString;
            a_extension[i] := Fields[7].AsString;

            Next( );
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

function wms_dta_send( v_userid: string;
  var outvars_0: Variant;
  var a_rsltname: Variant;
  var b_hname: Variant;
  var c_deptname: Variant;
  var outvars_4: Variant;
  var a_filename: Variant;
  var a_extension: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','wms_dta_send',socket);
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
  }
end;

function wms_dta_send_del( v_workdate: string;
  v_userid: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_workdate',v_workdate);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','wms_dta_send_del',socket);
   end;
   wms_dta_send_del := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

{##########################################
###   우편함 수신상태 바꾸기
##########################################}

function wms_dta_mailt03( v_recdate: string;
  v_workdate: string;
  v_userid: string ): LongInt;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'update mdxmailt' +
        ' set    recedate  = convert(datetime, :v_recedate )' +
        ' where  workdate = convert(datetime, :v_workdate )' +
        ' and    receid    = :v_receid '
        );
      ParamByName( 'v_recedate' ).Value := v_recdate;
      ParamByName( 'v_workdate' ).Value := v_workdate;
      ParamByName( 'v_receid' ).Value := v_userid;
      try
        ExecSQL( );

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

{##########################################
###   게시판 삭제
##########################################}

function wms_dta_pann_del( v_workdate: string;
  v_userid: string ): LongInt;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'delete from mdxpannt' +
        ' where  workdate = convert(datetime, :v_workdate )' +
        ' and    userid   = :v_userid '
        );
      ParamByName( 'v_workdate' ).Value := v_workdate;
      ParamByName( 'v_userid' ).Value := v_userid;
      try
        ExecSQL( );

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

{##########################################
###   우편함 삭제
##########################################}

function wms_dta_mail_del( v_workdate: string;
  v_userid: string ): LongInt;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'delete from mdxmailt' +
        ' where  workdate = convert(datetime, :v_workdate )' +
        ' and    userid   = :v_userid '
        );
      ParamByName( 'v_workdate' ).Value := v_workdate;
      ParamByName( 'v_userid' ).Value := v_userid;
      try
        ExecSQL( );

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

{##########################################
###   게시판 내용보기
##########################################}

function wms_dta_pann_text( v_workdate: string;
  v_userid: string;
  var atext: Variant ): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'select text' +
        ' from   mdxpannt ' +
        ' where  workdate = convert(datetime, :v_workdate )' +
        ' and    userid   = :v_userid '
        );
      ParamByName( 'v_workdate' ).Value := v_workdate;
      ParamByName( 'v_userid' ).Value := v_userid;
      try
        Open( );
        FetchAll();
        
        Result := RecordCount;
        if Result > 0 then begin
          atext := VarArrayCreate( [0, Result - 1], varVariant );
          for i := 0 to Result - 1 do begin
            atext[i] := Fields[0].AsString;

            Next( );
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

{##########################################
###   게시판 조회 건수 증가
##########################################}

function wms_dta_pann_up( v_workdate: string;
  v_userid: string ): LongInt;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'update mdxpannt' +
        ' set    count1 = count1 + 1' +
        ' where  workdate = convert(datetime, :v_workdate )' +
        ' and    userid   = :v_userid '
        );
      ParamByName( 'v_workdate' ).Value := v_workdate;
      ParamByName( 'v_userid' ).Value := v_userid;
      try
        ExecSQL( );

        Result := 1;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

{##########################################
###   우편함 내용보기
##########################################}

function wms_dta_mail_text( v_workdate: string;
  v_userid: string;
  var atext: Variant ): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'select text' +
        ' from   mdxmailt' +
        ' where  workdate = convert(datetime, :v_workdate )' +
        ' and    userid   = :v_userid '
        );
      ParamByName( 'v_workdate' ).Value := v_workdate;
      ParamByName( 'v_userid' ).Value := v_userid;
      try
        Open( );
        FetchAll();
        
        Result := RecordCount;
        if Result > 0 then begin
          atext := VarArrayCreate( [0, Result - 1], varVariant );
          for i := 0 to Result - 1 do begin
            atext[i] := Fields[0].AsString;

            Next( );
          end;
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

{##########################################
###   첨부 화일 보기
##########################################}

function wms_dta_file_s( v_table: string;
  v_workdate: string;
  v_userid: string;
  var filename: Variant;
  var extension: Variant;
  var attachfile_size: Longint;
  var attachfile: Pointer ): LongInt;
var
  i: Integer;
  //Stream: TStream;
  BlobField: TBlobField;
  Stream: TMemoryStream;
begin
  with DM.Query1 do begin
    Close( );
    try
      SQL.Clear( );
      SQL.Add(
        'select filename,' +
        '       extension ,' +
        '       attachfile' +
        ' from   ' + v_table +
        ' where  workdate = convert(datetime, :v_workdate )' +
        ' and    userid   = :v_userid '
        );
      ParamByName( 'v_workdate' ).Value := v_workdate;
      ParamByName( 'v_userid' ).Value := v_userid;
      try
        Open( );
        FetchAll();

        Result := RecordCount;
        if Result > 0 then begin
          filename := VarArrayCreate( [0, 0], varVariant );
          extension := VarArrayCreate( [0, 0], varVariant );

          filename[0] := Fields[0].AsString;
          extension[0] := Fields[1].AsString;
          BlobField := (Fields[2] as TBlobField);

          if (BlobField = nil) or (BlobField.IsNull) then
            attachfile_size := 0
          else begin
            Stream := TMemoryStream.Create();
            try
              BlobField.SaveToStream(Stream);
              Stream.Position := 0;
              attachfile_size := Stream.Size;

              attachfile := AllocMem(attachfile_size);
              Stream.Read(attachfile^, attachfile_size);
            finally
              Stream.Free;
            end;
          end;

          {
          Stream := CreateBlobStream(Fields[2], bmRead);
          try
            attachfile_size := Stream.Size;
            Inc(attachfile_size);

            attachfile := AllocMem(attachfile_size);
            Stream.Position := soFromBeginning;
            Stream.Read(attachfile^, attachfile_size);
          finally
            Stream.Free;
          end;
          }
        end;
      except
        on E: Exception do begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close( );
    end;
  end;
end;

function wms_dta_mail_i1( v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string;
  v_filename: string;
  v_extension: string;
  v_attachfile_size: Longint;
  v_attachfile: Pointer ): LongInt;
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
   socket := dce_findserver('smrposwms');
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
    dce_table := dce_submit('smrposwms','wms_dta_mail_i1',socket);
   end;
   wms_dta_mail_i1 := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_mail_i2( v_workdate: string;
  v_userid: string;
  v_recid: string;
  v_rsltname: string;
  v_text: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_workdate',v_workdate);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_recid',v_recid);
    dce_push_char_NStr(socket,'v_rsltname',v_rsltname);
    dce_push_char_NStr(socket,'v_text',v_text);
    dce_table := dce_submit('smrposwms','wms_dta_mail_i2',socket);
   end;
   wms_dta_mail_i2 := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_upmailacct( v_mailacct: string;
  v_userid: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_mailacct',v_mailacct);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','wms_dta_upmailacct',socket);
   end;
   wms_dta_upmailacct := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function wms_dta_selmailacct( v_userid: string;
  var mailacct: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','wms_dta_selmailacct',socket);
   end;
   wms_dta_selmailacct := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'mailacct',mailacct);
   dce_table_destroy(dce_table);
  }
end;

function pos_dta_hname( v_userid: string;
  var a_hname: Variant;
  var b_deptname: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','pos_dta_hname',socket);
   end;
   pos_dta_hname := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'a_hname',a_hname);
   rv := dce_pop_Narr(dce_table,'b_deptname',b_deptname);
   dce_table_destroy(dce_table);
  }
end;

function cocodemt_sel( var commcode: Variant;
  var codename: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','cocodemt_sel',socket);
   end;
   cocodemt_sel := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'commcode',commcode);
   rv := dce_pop_Narr(dce_table,'codename',codename);
   dce_table_destroy(dce_table);
  }
end;

function gamast1t_sel2( empno: string;
  var htel: Variant;
  var ctel: Variant;
  var hpost: Variant;
  var hjuso: Variant;
  var phone: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'empno',empno);
    dce_table := dce_submit('smrposwms','gamast1t_sel2',socket);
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

function gazipnot_sel( zipcode: string;
  var zipnm: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'zipcode',zipcode);
    dce_table := dce_submit('smrposwms','gazipnot_sel',socket);
   end;
   gazipnot_sel := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'zipnm',zipnm);
   dce_table_destroy(dce_table);
  }
end;

function gamast1t_sel( hosptype: string;
  hname: string;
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
  var phoneno2: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'hosptype',hosptype);
    dce_push_char_NStr(socket,'hname',hname);
    dce_table := dce_submit('smrposwms','gamast1t_sel',socket);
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

function gamast1t_up( v_depttelno: string;
  v_bptelno: string;
  v_telno: string;
  v_zipno: string;
  v_address: string;
  v_handtelno: string;
  v_empno: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_depttelno',v_depttelno);
    dce_push_char_NStr(socket,'v_bptelno',v_bptelno);
    dce_push_char_NStr(socket,'v_telno',v_telno);
    dce_push_char_NStr(socket,'v_zipno',v_zipno);
    dce_push_char_NStr(socket,'v_address',v_address);
    dce_push_char_NStr(socket,'v_handtelno',v_handtelno);
    dce_push_char_NStr(socket,'v_empno',v_empno);
    dce_table := dce_submit('smrposwms','gamast1t_up',socket);
   end;
   gamast1t_up := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function suga_select( v_sugacode: string;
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
  var itemcode: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_select',socket);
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
  }
end;

function suga_cnt( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_cnt',socket);
   end;
   suga_cnt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function suga_cntwj( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_cntwj',socket);
   end;
   suga_cntwj := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function suga_insert( v_sugacode: string;
  v_suganame: string;
  v_sugagrp: string;
  v_recdtype: string;
  v_inputtyp: string;
  v_slipcode: string;
  v_meddept1: string;
  v_meddept2: string;
  v_ordyn: string;
  v_formgubn1: string;
  v_formgubn2: string;
  v_unitqty: string;
  v_icdtcode: string;
  v_efectcode: string;
  v_checkqty: string;
  v_abcino: string;
  v_dostype: string;
  v_drugtype: string;
  v_drugkind: string;
  v_opinion: string;
  v_prexamyn: string;
  v_spccode1: string;
  v_spccode2: string;
  v_unitpri: string;
  v_rsvyn: string;
  v_fitstyn: string;
  v_secondyn: string;
  v_dentyn: string;
  v_appldate: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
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
    dce_table := dce_submit('smrposwms','suga_insert',socket);
   end;
   suga_insert := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function suga_update( v_suganame: string;
  v_sugagrp: string;
  v_recdtype: string;
  v_inputtyp: string;
  v_slipcode: string;
  v_meddept1: string;
  v_meddept2: string;
  v_ordyn: string;
  v_formgubn1: string;
  v_formgubn2: string;
  v_unitqty: string;
  v_icdtcode: string;
  v_efectcode: string;
  v_checkqty: string;
  v_abcino: string;
  v_dostype: string;
  v_drugtype: string;
  v_drugkind: string;
  v_opinion: string;
  v_prexamyn: string;
  v_spccode1: string;
  v_spccode2: string;
  v_unitpri: string;
  v_rsvyn: string;
  v_firstyn: string;
  v_secondyn: string;
  v_dentyn: string;
  v_appldate: string;
  v_sugacode: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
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
    dce_table := dce_submit('smrposwms','suga_update',socket);
   end;
   suga_update := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function suga_delete( v_sugacode: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_delete',socket);
   end;
   suga_delete := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function sugr_select( var sugagrp: Variant;
  var sugagrpnm: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','sugr_select',socket);
   end;
   sugr_select := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'sugagrp',sugagrp);
   rv := dce_pop_Narr(dce_table,'sugagrpnm',sugagrpnm);
   dce_table_destroy(dce_table);
  }
end;

function ex_select( v_userid: string;
  var a_userid: Variant;
  var a_rtblnm: Variant;
  var b_codename: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','ex_select',socket);
   end;
   ex_select := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'a_userid',a_userid);
   rv := dce_pop_Narr(dce_table,'a_rtblnm',a_rtblnm);
   rv := dce_pop_Narr(dce_table,'b_codename',b_codename);
   dce_table_destroy(dce_table);
  }
end;

function ex_cnt( v_userid: string;
  v_rtblnm: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_rtblnm',v_rtblnm);
    dce_table := dce_submit('smrposwms','ex_cnt',socket);
   end;
   ex_cnt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function ex_delete( v_userid: string;
  v_rtblnm: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_rtblnm',v_rtblnm);
    dce_table := dce_submit('smrposwms','ex_delete',socket);
   end;
   ex_delete := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function pannt_delete: LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','pannt_delete',socket);
   end;
   pannt_delete := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
   }
end;

function ex_insert( v_userid: string;
  v_rtblnm: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_push_char_NStr(socket,'v_rtblnm',v_rtblnm);
    dce_table := dce_submit('smrposwms','ex_insert',socket);
   end;
   ex_insert := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function sl_select( var slipcode: Variant;
  var slipname: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','sl_select',socket);
   end;
   sl_select := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'slipcode',slipcode);
   rv := dce_pop_Narr(dce_table,'slipname',slipname);
   dce_table_destroy(dce_table);
  }
end;

function sl_cnt( v_slipcode: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_table := dce_submit('smrposwms','sl_cnt',socket);
   end;
   sl_cnt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function sl_delete( v_slipcode: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_table := dce_submit('smrposwms','sl_delete',socket);
   end;
   sl_delete := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function sl_update( v_slipname: string;
  v_slipcode: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipname',v_slipname);
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_table := dce_submit('smrposwms','sl_update',socket);
   end;
   sl_update := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function sl_insert( v_slipcode: string;
  v_slipname: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_push_char_NStr(socket,'v_slipname',v_slipname);
    dce_table := dce_submit('smrposwms','sl_insert',socket);
   end;
   sl_insert := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function ss_select( v_upslipcd: string;
  var slipcode: Variant;
  var slipname: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
    dce_table := dce_submit('smrposwms','ss_select',socket);
   end;
   ss_select := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'slipcode',slipcode);
   rv := dce_pop_Narr(dce_table,'slipname',slipname);
   dce_table_destroy(dce_table);
  }
end;

function ss_cnt( v_slipcode: string;
  v_upslipcd: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
    dce_table := dce_submit('smrposwms','ss_cnt',socket);
   end;
   ss_cnt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function ss_delete( v_slipcode: string;
  v_upslipcd: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
    dce_table := dce_submit('smrposwms','ss_delete',socket);
   end;
   ss_delete := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function ss_update( v_slipname: string;
  v_slipcode: string;
  v_upslipcd: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipname',v_slipname);
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
    dce_table := dce_submit('smrposwms','ss_update',socket);
   end;
   ss_update := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function ss_insert( v_slipcode: string;
  v_slipname: string;
  v_upslipcd: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_slipcode',v_slipcode);
    dce_push_char_NStr(socket,'v_slipname',v_slipname);
    dce_push_char_NStr(socket,'v_upslipcd',v_upslipcd);
    dce_table := dce_submit('smrposwms','ss_insert',socket);
   end;
   ss_insert := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function smr_dta_mail_cnt( v_recid: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_recid',v_recid);
    dce_table := dce_submit('smrposwms','smr_dta_mail_cnt',socket);
   end;
   smr_dta_mail_cnt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function smr_dta_selmain01( v_userid: string;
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
  var update_need: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','smr_dta_selmain01',socket);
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
  }
end;

function smr_dta_updpass( v_password: string;
  v_pwupdtt: string;
  v_userid: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_password',v_password);
    dce_push_char_NStr(socket,'v_pwupdtt',v_pwupdtt);
    dce_push_char_NStr(socket,'v_userid',v_userid);
    dce_table := dce_submit('smrposwms','smr_dta_updpass',socket);
   end;
   smr_dta_updpass := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function smr_dta_smrfpwck_s01( var checkterm: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','smr_dta_smrfpwck_s01',socket);
   end;
   smr_dta_smrfpwck_s01 := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'checkterm',checkterm);
   dce_table_destroy(dce_table);
  }
end;

function smr_dta_smrfpwck_u01( v_checkterm: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_checkterm',v_checkterm);
    dce_table := dce_submit('smrposwms','smr_dta_smrfpwck_u01',socket);
   end;
   smr_dta_smrfpwck_u01 := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function acsuga_yn( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','acsuga_yn',socket);
   end;
   acsuga_yn := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function suga_acsugamt( v_sugacode: string;
  var sugagrp: Variant;
  var krname: Variant;
  var recdtype: Variant;
  var inputtyp: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_acsugamt',socket);
   end;
   suga_acsugamt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'sugagrp',sugagrp);
   rv := dce_pop_Narr(dce_table,'krname',krname);
   rv := dce_pop_Narr(dce_table,'recdtype',recdtype);
   rv := dce_pop_Narr(dce_table,'inputtyp',inputtyp);
   dce_table_destroy(dce_table);
  }
end;

function suga_slxitemt( v_sugacode: string;
  v_sugagrp: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant;
  var b_prexamyn: Variant;
  var b_spccode1: Variant;
  var b_spccode2: Variant;
  var b_rsvexayn: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
    dce_table := dce_submit('smrposwms','suga_slxitemt',socket);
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
  }
end;

function suga_srxexcdt( v_sugacode: string;
  v_sugagrp: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant;
  var b_opinion: Variant;
  var b_roomcode: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
    dce_table := dce_submit('smrposwms','suga_srxexcdt',socket);
   end;
   suga_srxexcdt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
   rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
   rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
   rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
   rv := dce_pop_Narr(dce_table,'b_opinion',b_opinion);
   rv := dce_pop_Narr(dce_table,'b_roomcode',b_roomcode);
   dce_table_destroy(dce_table);
  }
end;

function suga_sddgcdmt_dg( v_sugacode: string;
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
  var b_hosp3: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_sddgcdmt_dg',socket);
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
  }
end;

function suga_sddgcdmt_ij( v_sugacode: string;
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
  var b_hosp3: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_sddgcdmt_ij',socket);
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
  }
end;

function suga_slxbcodt( v_sugacode: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','suga_slxbcodt',socket);
   end;
   suga_slxbcodt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
   rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
   rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
   rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
   dce_table_destroy(dce_table);
  }
end;

function suga_mdxdiemt( v_sugacode: string;
  v_sugagrp: string;
  var a_krname: Variant;
  var a_recdtype: Variant;
  var a_inputtyp: Variant;
  var b_ordyn: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_push_char_NStr(socket,'v_sugagrp',v_sugagrp);
    dce_table := dce_submit('smrposwms','suga_mdxdiemt',socket);
   end;
   suga_mdxdiemt := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'a_krname',a_krname);
   rv := dce_pop_Narr(dce_table,'a_recdtype',a_recdtype);
   rv := dce_pop_Narr(dce_table,'a_inputtyp',a_inputtyp);
   rv := dce_pop_Narr(dce_table,'b_ordyn',b_ordyn);
   dce_table_destroy(dce_table);
  }
end;

function smr_meddept( var meddept: Variant;
  var deptname: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','smr_meddept',socket);
   end;
   smr_meddept := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'meddept',meddept);
   rv := dce_pop_Narr(dce_table,'deptname',deptname);
   dce_table_destroy(dce_table);
  }
end;

function exec_all( var codegubn: Variant;
  var codename: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','exec_all',socket);
   end;
   exec_all := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'codegubn',codegubn);
   rv := dce_pop_Narr(dce_table,'codename',codename);
   dce_table_destroy(dce_table);
  }
end;

function coexloct_all( var c_deptname: Variant;
  var a_meddept: Variant;
  var a_seqno: Variant;
  var a_examcode: Variant;
  var a_patgoto: Variant;
  var b_examdesc: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','coexloct_all',socket);
   end;
   coexloct_all := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'c_deptname',c_deptname);
   rv := dce_pop_Narr(dce_table,'a_meddept',a_meddept);
   rv := dce_pop_Narr(dce_table,'a_seqno',a_seqno);
   rv := dce_pop_Narr(dce_table,'a_examcode',a_examcode);
   rv := dce_pop_Narr(dce_table,'a_patgoto',a_patgoto);
   rv := dce_pop_Narr(dce_table,'b_examdesc',b_examdesc);
   dce_table_destroy(dce_table);
  }
end;

function copatgot_all( var patgoto: Variant;
  var examdesc: Variant;
  var examdetl: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_table := dce_submit('smrposwms','copatgot_all',socket);
   end;
   copatgot_all := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'patgoto',patgoto);
   rv := dce_pop_Narr(dce_table,'examdesc',examdesc);
   rv := dce_pop_Narr(dce_table,'examdetl',examdetl);
   dce_table_destroy(dce_table);
  }
end;

function ex_execi( v_codegubn: string;
  v_codename: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_codegubn',v_codegubn);
    dce_push_char_NStr(socket,'v_codename',v_codename);
    dce_table := dce_submit('smrposwms','ex_execi',socket);
   end;
   ex_execi := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function coexloct_insert( v_examcode: string;
  v_meddept: string;
  v_seqno: string;
  v_patgoto: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_examcode',v_examcode);
    dce_push_char_NStr(socket,'v_meddept',v_meddept);
    dce_push_char_NStr(socket,'v_seqno',v_seqno);
    dce_push_char_NStr(socket,'v_patgoto',v_patgoto);
    dce_table := dce_submit('smrposwms','coexloct_insert',socket);
   end;
   coexloct_insert := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function copatgot_insert( v_patgoto: string;
  v_examdesc: string;
  v_examdetl: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_patgoto',v_patgoto);
    dce_push_char_NStr(socket,'v_examdesc',v_examdesc);
    dce_push_char_NStr(socket,'v_examdetl',v_examdetl);
    dce_table := dce_submit('smrposwms','copatgot_insert',socket);
   end;
   copatgot_insert := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function ex_execd( v_codegubn: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_codegubn',v_codegubn);
    dce_table := dce_submit('smrposwms','ex_execd',socket);
   end;
   ex_execd := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function copatgot_delete( v_patgoto: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_patgoto',v_patgoto);
    dce_table := dce_submit('smrposwms','copatgot_delete',socket);
   end;
   copatgot_delete := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function coexloct_delete( v_examcode: string;
  v_meddept: string;
  v_seqno: string ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_examcode',v_examcode);
    dce_push_char_NStr(socket,'v_meddept',v_meddept);
    dce_push_char_NStr(socket,'v_seqno',v_seqno);
    dce_table := dce_submit('smrposwms','coexloct_delete',socket);
   end;
   coexloct_delete := dce_pop_long(dce_table,'dce_result');
   dce_table_destroy(dce_table);
  }
end;

function smr_ordyn( v_sugacode: string;
  var outvars_0: Variant ): LongInt;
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
   socket := dce_findserver('smrposwms');
   if (socket > -1) then begin
    dce_push_char_NStr(socket,'v_sugacode',v_sugacode);
    dce_table := dce_submit('smrposwms','smr_ordyn',socket);
   end;
   smr_ordyn := dce_pop_long(dce_table,'dce_result');
   rv := dce_pop_Narr(dce_table,'outvars_0',outvars_0);
   dce_table_destroy(dce_table);
  }
end;

function POS_DTA_COCODEMT_QRY01( i_codegubn: string;
  var v_commcode: Variant;
  var v_codename: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT commcode, codename ' +
        '  FROM cocodemt ' +
        '  WHERE codegubn = :i_codegubn ' +
        '  ORDER BY commcode '
      );
      ParamByName('i_codegubn').Value := i_codegubn;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          v_commcode := VarArrayCreate([0, Result-1], varVariant);
          v_codename := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            v_commcode[i] := Fields[0].AsString;
            v_codename[i] := Fields[1].AsString;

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

