unit smr_dta_server_c;

interface 

uses SysUtils, Classes, Variants;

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
function cocodemt_sel(var commcode: Variant;
	var codename: Variant): LongInt;
function suga_after(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function ss_delete(v_slipcode: String;
	v_upslipcd: String): LongInt;
function ex_exec_cnt(v_codegubn: String;
  v_recdtype: string;
	var outvars_0: Variant): LongInt;
function gazipnot_sel(zipcode: String;
	var zipnm: Variant): LongInt;
function ss_update(v_slipname: String;
	v_slipcode: String;
	v_upslipcd: String): LongInt;
function ex_execi(v_codegubn: String;
	v_codename: String;
  v_recdtype: string): LongInt;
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
function suga_cnt(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function gamast1t_sel2(empno: String;
	var htel: Variant;
	var ctel: Variant;
	var hpost: Variant;
	var hjuso: Variant;
	var phone: Variant): LongInt;
function sql_prepare_smr_dta_server(db: String;
	login: String;
	pwd: String): LongInt;
function suga_srxexcdt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_opinion: Variant;
	var b_roomcode: Variant): LongInt;
function sl_delete(v_slipcode: String): LongInt;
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
function sl_update(v_slipname: String;
	v_slipcode: String): LongInt;
function ss_select(v_upslipcd: String;
	var slipcode: Variant;
	var slipname: Variant): LongInt;
function ss_insert(v_slipcode: String;
	v_slipname: String;
	v_upslipcd: String): LongInt;
function coexloct_all(var c_deptname: Variant;
	var a_meddept: Variant;
	var a_seqno: Variant;
	var a_examcode: Variant;
	var a_patgoto: Variant;
	var b_examdesc: Variant): LongInt;
function sl_cnt(v_slipcode: String;
	var outvars_0: Variant): LongInt;
function smr_dta_smrfpwck_s01(var checkterm: Variant): LongInt;
function suga_delete(v_sugacode: String): LongInt;
function sl_select(var slipcode: Variant;
	var slipname: Variant): LongInt;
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
function sl_insert(v_slipcode: String;
	v_slipname: String): LongInt;
function gamast1t_up(v_depttelno: String;
	v_bptelno: String;
	v_telno: String;
	v_zipno: String;
	v_address: String;
	v_handtelno: String;
	v_empno: String): LongInt;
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
function copatgot_delete(v_patgoto: String): LongInt;
function smr_dta_smrfpwck_u01(v_checkterm: String): LongInt;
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
function ex_delete(v_userid: String;
	v_rtblnm: String): LongInt;
function copatgot_all(var patgoto: Variant;
	var examdesc: Variant;
	var examdetl: Variant): LongInt;
function suga_slxbcodt(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant): LongInt;
function sql_set_max_rows_smr_dta_server(maxrows: Longint): LongInt;
function ge_gegrapht_photo_insert(division: String;
	itemcode: String;
	phtotype: String;
	photo_size: Longint;
	photo: Pointer;
	userid: String;
	termid: String): LongInt;
function suga_acsugamt(v_sugacode: String;
	var sugagrp: Variant;
	var krname: Variant;
	var recdtype: Variant;
	var inputtyp: Variant): LongInt;
function coexloct_delete(v_examcode: String;
	v_meddept: String;
	v_seqno: String): LongInt;
function ex_cnt(v_userid: String;
	v_rtblnm: String;
	var outvars_0: Variant): LongInt;
function ex_select(v_userid: String;
	var a_userid: Variant;
	var a_rtbl: Variant;
	var b_rtblnm: Variant): LongInt;
function ex_insert(v_userid: String;
	v_rtblnm: String): LongInt;
function copatgot_insert(v_patgoto: String;
	v_examdesc: String;
	v_examdetl: String): LongInt;
function sql_rows_smr_dta_server(maxrows: Longint): LongInt;
function suga_first(var outvars_0: Variant): LongInt;
function suga_cntwj(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function sugr_select(var sugagrp: Variant;
	var sugagrpnm: Variant): LongInt;
function ss_cnt(v_slipcode: String;
	v_upslipcd: String;
	var outvars_0: Variant): LongInt;
function smr_dta_updpass(v_password: String;
	v_pwupdtt: String;
	v_userid: String): LongInt;
function ex_execd(v_codegubn: String): LongInt;
function suga_last(var outvars_0: Variant): LongInt;
function smr_ordyn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function smr_meddept(var meddept: Variant;
	var deptname: Variant): LongInt;
function smr_dta_sel_main01(v_userid: String;
	var userid: Variant;
	var workdept: Variant;
	var hname: Variant;
	var password: Variant;
	var hosptype: Variant;
	var groupw: Variant;
	var groupb: Variant;
	var pwupdtt: Variant;
	var v_getdate: Variant;
	var v_workdate: Variant;
	var update_need: Variant): LongInt;
function suga_before(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function acsuga_yn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
function coexloct_insert(v_examcode: String;
	v_meddept: String;
	v_seqno: String;
	v_patgoto: String): LongInt;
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
function ex_execu(v_codegubn: String;
  v_codename: String): LongInt;
function exec_all(var rtbl: Variant;
	var rtblnm: Variant): LongInt;
function exec_single(
  i_exename: String;
  var rtbl: Variant;
  var rtblnm: Variant): LongInt;

function smr_dta_cousermt_qry03(i_hname: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;
function smr_dta_codeptmt_qry01(
  var grpgubn: Variant;
  var meddept: Variant;
  var deptname: Variant): LongInt;
function smr_dta_cousermt_qry01(
  i_meddept: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;
function smr_dta_cousermt_qry02(
  i_groupw: string;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant): LongInt;    
function smr_dta_coexecut_qry01(
  i_recdtype: String;
  var rtbl: Variant;
  var rtblnm: Variant): LongInt;

function smr_dta_colghist_qry01(
  i_fromdate,
  i_todate,
  i_userid,
  i_rtbl,
  i_ip,
  i_pcname,
  i_recdtype: String;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant;
  var rtbl: Variant;
  var rtblnm: Variant;
  var userip: Variant;
  var pcname: Variant;
  var lstlogdt: Variant;
  var todate: Variant): LongInt;

function smr_dta_colghist_qry02(
  var min_lstlogdt: Variant): LongInt;

function smr_dta_colghist_del01(
  i_fromdate: string): LongInt;

implementation

uses DMUnit, ComFunc;

function sql_prepare_smr_dta_server(db: String;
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'db',db);
		dce_push_char_NStr(socket,'login',login);
		dce_push_char_NStr(socket,'pwd',pwd);
		dce_table := dce_submit('smr_dta_server','sql_prepare_smr_dta_server',socket);
	end;
	sql_prepare_smr_dta_server := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function sql_rows_smr_dta_server(maxrows: Longint): LongInt;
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('smr_dta_server','sql_rows_smr_dta_server',socket);
	end;
	sql_rows_smr_dta_server := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function sql_set_max_rows_smr_dta_server(maxrows: Longint): LongInt;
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_long(socket,'maxrows',maxrows);
		dce_table := dce_submit('smr_dta_server','sql_set_max_rows_smr_dta_server',socket);
	end;
	sql_set_max_rows_smr_dta_server := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function ge_gegrapht_photo_insert(division: String;
	itemcode: String;
	phtotype: String;
	photo_size: Longint;
	photo: Pointer;
	userid: String;
	termid: String): LongInt;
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'division',division);
		dce_push_char_NStr(socket,'itemcode',itemcode);
		dce_push_char_NStr(socket,'phtotype',phtotype);
		dce_push_long(socket,'photo_size',photo_size);
		dce_push_void_Dstr(socket,'photo',photo, Longint(photo_size));
		dce_push_char_NStr(socket,'userid',userid);
		dce_push_char_NStr(socket,'termid',termid);
		dce_table := dce_submit('smr_dta_server','ge_gegrapht_photo_insert',socket);
	end;
	ge_gegrapht_photo_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function suga_before(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select max(sugacode)' +
          '  from   mdxsugat' +
          '  where  sugacode < :v_sugacode '
      );
      ParamByName('v_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function suga_first(var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select min(sugacode)' +
          '  from   mdxsugat' +
          '  where sugacode <> '''''
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function suga_last(var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select max(sugacode)' +
          '  from   mdxsugat' +
          '  where sugacode <> '''''
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function suga_after(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select min(sugacode)' +
          '  from   mdxsugat' +
          '  where  sugacode > :v_sugacode '
      );
      ParamByName('v_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_table := dce_submit('smr_dta_server','cocodemt_sel',socket);
	end;
	cocodemt_sel := dce_pop_long(dce_table,'dce_result');
	rv := dce_pop_Narr(dce_table,'commcode',commcode);
	rv := dce_pop_Narr(dce_table,'codename',codename);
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'empno',empno);
		dce_table := dce_submit('smr_dta_server','gamast1t_sel2',socket);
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'zipcode',zipcode);
		dce_table := dce_submit('smr_dta_server','gazipnot_sel',socket);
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'hosptype',hosptype);
		dce_push_char_NStr(socket,'hname',hname);
		dce_table := dce_submit('smr_dta_server','gamast1t_sel',socket);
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_depttelno',v_depttelno);
		dce_push_char_NStr(socket,'v_bptelno',v_bptelno);
		dce_push_char_NStr(socket,'v_telno',v_telno);
		dce_push_char_NStr(socket,'v_zipno',v_zipno);
		dce_push_char_NStr(socket,'v_address',v_address);
		dce_push_char_NStr(socket,'v_handtelno',v_handtelno);
		dce_push_char_NStr(socket,'v_empno',v_empno);
		dce_table := dce_submit('smr_dta_server','gamast1t_up',socket);
	end;
	gamast1t_up := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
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
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  suganame,' +
          '        sugagrp,' +
          '        recdtype,' +
          '        inputtyp,' +
          '        slipcode,' +
          '        meddept1,' +
          '        meddept2,' +
          '        ordyn,' +
          '        formgubn1,' +
          '        formgubn2,' +
          '        unitqty,' +
          '        icdtcode,' +
          '        efectcode,' +
          '        checkqty,' +
          '        abcino,' +
          '        dostype,' +
          '        drugtype,' +
          '        drugkind,' +
          '        opinion,' +
          '        prexamyn,' +
          '        spccode1,' +
          '        spccode2,' +
          '        unitpri,' +
          '        rsvyn,' +
          '        ''Y'' firstyn,' +
          '        ''Y'' secondyn,' +
          '        dentyn,' +
          '        convert(char(10), appldate, 111),' +
          '        emcyn,' +
          '        ctcode,' +
          '        seqct,' +
          '        slpitmyn,' +
          '        sutkflag,' +
          '        itemcode' +
          '  from  mdxsugat ' +
          '  where sugacode = :i_sugacode '
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          suganame := VarArrayCreate([0, Result-1], varVariant);
          sugagrp := VarArrayCreate([0, Result-1], varVariant);
          recdtype := VarArrayCreate([0, Result-1], varVariant);
          inputtyp := VarArrayCreate([0, Result-1], varVariant);
          slipcode := VarArrayCreate([0, Result-1], varVariant);
          meddept1 := VarArrayCreate([0, Result-1], varVariant);
          meddept2 := VarArrayCreate([0, Result-1], varVariant);
          ordyn := VarArrayCreate([0, Result-1], varVariant);
          formgubn1 := VarArrayCreate([0, Result-1], varVariant);
          formgubn2 := VarArrayCreate([0, Result-1], varVariant);
          unitqty := VarArrayCreate([0, Result-1], varVariant);
          icdtcode := VarArrayCreate([0, Result-1], varVariant);
          efectcode := VarArrayCreate([0, Result-1], varVariant);
          checkqty := VarArrayCreate([0, Result-1], varVariant);
          abcino := VarArrayCreate([0, Result-1], varVariant);
          dostype := VarArrayCreate([0, Result-1], varVariant);
          drugtype := VarArrayCreate([0, Result-1], varVariant);
          drugkind := VarArrayCreate([0, Result-1], varVariant);
          opinion := VarArrayCreate([0, Result-1], varVariant);
          prexamyn := VarArrayCreate([0, Result-1], varVariant);
          spccode1 := VarArrayCreate([0, Result-1], varVariant);
          spccode2 := VarArrayCreate([0, Result-1], varVariant);
          unitpri := VarArrayCreate([0, Result-1], varVariant);
          rsvyn := VarArrayCreate([0, Result-1], varVariant);
          firstyn := VarArrayCreate([0, Result-1], varVariant);
          secondyn := VarArrayCreate([0, Result-1], varVariant);
          dentyn := VarArrayCreate([0, Result-1], varVariant);
          outvars_27 := VarArrayCreate([0, Result-1], varVariant);
          emcyn := VarArrayCreate([0, Result-1], varVariant);
          ctcode := VarArrayCreate([0, Result-1], varVariant);
          seqct := VarArrayCreate([0, Result-1], varVariant);
          slpitmyn := VarArrayCreate([0, Result-1], varVariant);
          sutkflag := VarArrayCreate([0, Result-1], varVariant);
          itemcode := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            suganame[i] := Fields[0].AsString;
            sugagrp[i] := Fields[1].AsString;
            recdtype[i] := Fields[2].AsString;
            inputtyp[i] := Fields[3].AsString;
            slipcode[i] := Fields[4].AsString;
            meddept1[i] := Fields[5].AsString;
            meddept2[i] := Fields[6].AsString;
            ordyn[i] := Fields[7].AsString;
            formgubn1[i] := Fields[8].AsString;
            formgubn2[i] := Fields[9].AsString;
            unitqty[i] := Fields[10].AsString;
            icdtcode[i] := Fields[11].AsString;
            efectcode[i] := Fields[12].AsString;
            checkqty[i] := Fields[13].AsString;
            abcino[i] := Fields[14].AsString;
            dostype[i] := Fields[15].AsString;
            drugtype[i] := Fields[16].AsString;
            drugkind[i] := Fields[17].AsString;
            opinion[i] := Fields[18].AsString;
            prexamyn[i] := Fields[19].AsString;
            spccode1[i] := Fields[20].AsString;
            spccode2[i] := Fields[21].AsString;
            unitpri[i] := Fields[22].AsString;
            rsvyn[i] := Fields[23].AsString;
            firstyn[i] := Fields[24].AsString;
            secondyn[i] := Fields[25].AsString;
            dentyn[i] := Fields[26].AsString;
            outvars_27[i] := Fields[27].AsString;
            emcyn[i] := Fields[28].AsString;
            ctcode[i] := Fields[29].AsString;
            seqct[i] := Fields[30].AsString;
            slpitmyn[i] := Fields[31].AsString;
            sutkflag[i] := Fields[32].AsString;
            itemcode[i] := Fields[33].AsString;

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

function suga_cnt(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select count(*)' +
          '  from   mdxsugat' +
          '  where  sugacode = :i_sugacode '
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function suga_cntwj(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select count(*)' +
          '  from   mdxsugat' +
          '  where  sugacode = :v_sugacode ' +
          '    and  wonyn    =''Y''' +
          '    and  jinjiyn  =''Y'''
      );
      ParamByName('v_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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
	socket := dce_findserver('smr_dta_server');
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
		dce_table := dce_submit('smr_dta_server','suga_insert',socket);
	end;
	suga_insert := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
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
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'update mdxsugat' +
          '  set    suganame  = :v_suganame,' +
          '         sugagrp   = :v_sugagrp,' +
          '         recdtype  = :v_recdtype,' +
          '         inputtyp  = :v_inputtyp,' +
          '         slipcode  = :v_slipcode,' +
          '         meddept1  = :v_meddept1,' +
          '         meddept2  = :v_meddept2,' +
          '         ordyn     = :v_ordyn,' +
          '         formgubn1 = :v_formgubn1,' +
          '         formgubn2 = :v_formgubn2,' +
          '         unitqty   = convert(float,:v_unitqty),' +
          '         icdtcode  = :v_icdtcode,' +
          '         efectcode = :v_efectcode,' +
          '         checkqty  = convert(float,:v_checkqty),' +
          '         abcino    = :v_abcino,' +
          '         dostype   = :v_dostype,' +
          '         drugtype  = :v_drugtype,' +
          '         drugkind  = :v_drugkind,' +
          '         opinion   = :v_opinion,' +
          '         prexamyn  = :v_prexamyn,' +
          '         spccode1  = :v_spccode1,' +
          '         spccode2  = :v_spccode2,' +
          '         unitpri   = convert(float, :v_unitpri),' +
          '         rsvyn     = :v_rsvyn,' +
          //'         firstyn   = :v_firstyn,' +
          //'         secondyn  = :v_secondyn,' +
          '         dentyn    = :v_dentyn,' +
          '         appldate  = convert(datetime, :v_appldate)' +
          '  where  sugacode  = :v_sugacode '
      );
      ParamByName('v_suganame').Value := v_suganame;
      ParamByName('v_sugagrp').Value := v_sugagrp;
      ParamByName('v_recdtype').Value := v_recdtype;
      ParamByName('v_inputtyp').Value := v_inputtyp;
      ParamByName('v_slipcode').Value := v_slipcode;
      ParamByName('v_meddept1').Value := v_meddept1;
      ParamByName('v_meddept2').Value := v_meddept2;
      ParamByName('v_ordyn').Value := v_ordyn;
      ParamByName('v_formgubn1').Value := v_formgubn1;
      ParamByName('v_formgubn2').Value := v_formgubn2;
      ParamByName('v_unitqty').Value := v_unitqty;
      ParamByName('v_icdtcode').Value := v_icdtcode;
      ParamByName('v_efectcode').Value := v_efectcode;
      ParamByName('v_checkqty').Value := v_checkqty;
      ParamByName('v_abcino').Value := v_abcino;
      ParamByName('v_dostype').Value := v_dostype;
      ParamByName('v_drugtype').Value := v_drugtype;
      ParamByName('v_drugkind').Value := v_drugkind;
      ParamByName('v_opinion').Value := v_opinion;
      ParamByName('v_prexamyn').Value := v_prexamyn;
      ParamByName('v_spccode1').Value := v_spccode1;
      ParamByName('v_spccode2').Value := v_spccode2;
      ParamByName('v_unitpri').Value := v_unitpri;
      ParamByName('v_rsvyn').Value := v_rsvyn;
      //ParamByName('v_firstyn').Value := v_firstyn;
      //ParamByName('v_secondyn').Value := v_secondyn;
      ParamByName('v_dentyn').Value := v_dentyn;
      ParamByName('v_appldate').Value := v_appldate;
      ParamByName('v_sugacode').Value := v_sugacode;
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

function suga_delete(v_sugacode: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete' +
          '  from   mdxsugat' +
          '  where  sugacode = :v_sugacode '
      );
      ParamByName('v_sugacode').Value := v_sugacode;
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

function sugr_select(var sugagrp: Variant;
	var sugagrpnm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  sugagrp,' +
          '        sugagrpnm' +
          '  from    mdxsugrt' +
          '  where sugagrp <> ''MDC'''
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          sugagrp := VarArrayCreate([0, Result-1], varVariant);
          sugagrpnm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            sugagrp[i] := Fields[0].AsString;
            sugagrpnm[i] := Fields[1].AsString;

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

function ex_select(v_userid: String;
	var a_userid: Variant;
	var a_rtbl: Variant;
	var b_rtblnm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  a.userid,' +
          '        a.rtbl,' +
          '        b.rtblnm' +
          '   from    coexusrt a , coexecut b' +
          '   where   userid   = :v_userid ' +
          '     and     a.rtbl   = b.rtbl'
      );
      ParamByName('v_userid').Value := v_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_userid := VarArrayCreate([0, Result-1], varVariant);
          a_rtbl := VarArrayCreate([0, Result-1], varVariant);
          b_rtblnm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            a_userid[i] := Fields[0].AsString;
            a_rtbl[i] := Fields[1].AsString;
            b_rtblnm[i] := Fields[2].AsString;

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

function ex_cnt(v_userid: String;
	v_rtblnm: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select count(*)' +
          '  from   coexusrt' +
          '  where  userid = :v_userid ' +
          '    and  rtbl  = :v_rtblnm '
      );
      ParamByName('v_userid').Value := v_userid;
      ParamByName('v_rtblnm').Value := v_rtblnm;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function ex_delete(v_userid: String;
	v_rtblnm: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete from   coexusrt' +
          '  where  userid = :v_userid ' +
          '    and  rtbl   = :v_rtblnm '
      );
      ParamByName('v_userid').Value := v_userid;
      ParamByName('v_rtblnm').Value := v_rtblnm;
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

function ex_insert(v_userid: String;
	v_rtblnm: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'insert into coexusrt(' +
          '          userid,' +
          '          rtbl)' +
          '  values( :v_userid,' +
          '          :v_rtblnm)'
      );
      ParamByName('v_userid').Value := v_userid;
      ParamByName('v_rtblnm').Value := v_rtblnm;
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

function sl_select(var slipcode: Variant;
	var slipname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  slipcode,' +
          '        slipname' +
          '  from  mdxslipt' +
          '  where dtslipyn = ''Y'''
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          slipcode := VarArrayCreate([0, Result-1], varVariant);
          slipname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            slipcode[i] := Fields[0].AsString;
            slipname[i] := Fields[1].AsString;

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

function sl_cnt(v_slipcode: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select count(*)' +
          '  from   mdxslipt' +
          '  where  slipcode = :v_slipcode '
      );
      ParamByName('v_slipcode').Value := v_slipcode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function sl_delete(v_slipcode: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete from   mdxslipt' +
          '  where  slipcode = :v_slipcode ' +
          '    OR   upslipcd = :v_slipcode '
      );
      ParamByName('v_slipcode').Value := v_slipcode;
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

function sl_update(v_slipname: String;
	v_slipcode: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'update mdxslipt' +
          '  set    slipname  = :v_slipname ' +
          '  where  slipcode  = :v_slipcode '
      );
      ParamByName('v_slipname').Value := v_slipname;
      ParamByName('v_slipcode').Value := v_slipcode;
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

function sl_insert(v_slipcode: String;
	v_slipname: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'insert into mdxslipt(' +
          '          slipcode,' +
          '          slipname,' +
          '          upslipcd,' +
          '          dtslipyn)' +
          '  values( :v_slipcode,' +
          '          :v_slipname,' +
          '          NULL,' +
          '          ''Y'')'
      );
      ParamByName('v_slipcode').Value := v_slipcode;
      ParamByName('v_slipname').Value := v_slipname;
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

function ss_select(v_upslipcd: String;
	var slipcode: Variant;
	var slipname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  slipcode,' +
          '        slipname' +
          '  from  mdxslipt' +
          '  where upslipcd = :v_upslipcd '
      );
      ParamByName('v_upslipcd').Value := v_upslipcd;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          slipcode := VarArrayCreate([0, Result-1], varVariant);
          slipname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            slipcode[i] := Fields[0].AsString;
            slipname[i] := Fields[1].AsString;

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

function ss_cnt(v_slipcode: String;
	v_upslipcd: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select count(*)' +
          '  from   mdxslipt' +
          '  where  slipcode = :v_slipcode ' +
          '    and  upslipcd = :v_upslipcd '
      );
      ParamByName('v_slipcode').Value := v_slipcode;
      ParamByName('v_upslipcd').Value := v_upslipcd;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function ss_delete(v_slipcode: String;
	v_upslipcd: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete from   mdxslipt' +
          '  where  slipcode = :v_slipcode ' +
          '    and  upslipcd = :v_upslipcd '
      );
      ParamByName('v_slipcode').Value := v_slipcode;
      ParamByName('v_upslipcd').Value := v_upslipcd;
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

function ss_update(v_slipname: String;
	v_slipcode: String;
	v_upslipcd: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'update mdxslipt' +
          '  set    slipname  = :v_slipname ' +
          '  where  slipcode = :v_slipcode ' +
          '    and  upslipcd = :v_upslipcd '
      );
      ParamByName('v_slipname').Value := v_slipname;
      ParamByName('v_slipcode').Value := v_slipcode;
      ParamByName('v_upslipcd').Value := v_upslipcd;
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

function ss_insert(v_slipcode: String;
	v_slipname: String;
	v_upslipcd: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'insert into mdxslipt(' +
          '          slipcode,' +
          '          slipname,' +
          '          upslipcd,' +
          '          dtslipyn)' +
          '  values( :v_slipcode,' +
          '          :v_slipname,' +
          '          :v_upslipcd,' +
          '          ''N'')'
      );
      ParamByName('v_slipcode').Value := v_slipcode;
      ParamByName('v_slipname').Value := v_slipname;
      ParamByName('v_upslipcd').Value := v_upslipcd;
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

function smr_dta_sel_main01(v_userid: String;
	var userid: Variant;
	var workdept: Variant;
	var hname: Variant;
	var password: Variant;
	var hosptype: Variant;
	var groupw: Variant;
	var groupb: Variant;
	var pwupdtt: Variant;
	var v_getdate: Variant;
	var v_workdate: Variant;
	var update_need: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select userid,' +
          '       workdept,' +
          '       hname,' +
          '       password,' +
          '       hosptype,' +
          '       groupw,' +
          '       groupb,' +
          '       convert(char(8), pwupdtt, 112) pwupdtt,' +
          '       convert(char(8), getdate(), 112) v_getdate,' +
          '       convert(char(8), getdate(), 112)+'' ''+' +
          '       convert(char(8), getdate(), 108) v_workdate,' +
          '       case  sign(datediff(dd, dateadd(mm, 1, pwupdtt), getdate()))' +
          '             when 1 then ''Y''' +
          '             when 0 then ''Y''' +
          '             else ''N''' +
          '       end   update_need' +
          ' from  cousermt' +
          ' where userid = :i_userid '
      );
      ParamByName('i_userid').Value := v_userid;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          userid := VarArrayCreate([0, Result-1], varVariant);
          workdept := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          password := VarArrayCreate([0, Result-1], varVariant);
          hosptype := VarArrayCreate([0, Result-1], varVariant);
          groupw := VarArrayCreate([0, Result-1], varVariant);
          groupb := VarArrayCreate([0, Result-1], varVariant);
          pwupdtt := VarArrayCreate([0, Result-1], varVariant);
          v_getdate := VarArrayCreate([0, Result-1], varVariant);
          v_workdate := VarArrayCreate([0, Result-1], varVariant);
          update_need := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            userid[i] := Fields[0].AsString;
            workdept[i] := Fields[1].AsString;
            hname[i] := Fields[2].AsString;
            password[i] := Fields[3].AsString;
            hosptype[i] := Fields[4].AsString;
            groupw[i] := Fields[5].AsString;
            groupb[i] := Fields[6].AsString;
            pwupdtt[i] := Fields[7].AsString;
            v_getdate[i] := Fields[8].AsString;
            v_workdate[i] := Fields[9].AsString;
            update_need[i] := Fields[10].AsString;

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

function smr_dta_updpass(v_password: String;
	v_pwupdtt: String;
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
	socket := dce_findserver('smr_dta_server');
	if (socket > -1) then begin
		dce_push_char_NStr(socket,'v_password',v_password);
		dce_push_char_NStr(socket,'v_pwupdtt',v_pwupdtt);
		dce_push_char_NStr(socket,'v_userid',v_userid);
		dce_table := dce_submit('smr_dta_server','smr_dta_updpass',socket);
	end;
	smr_dta_updpass := dce_pop_long(dce_table,'dce_result');
	dce_table_destroy(dce_table);
}	
end;

function smr_dta_smrfpwck_s01(var checkterm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select checkterm' +
          '  from   copswckt'
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          checkterm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            checkterm[i] := Fields[0].AsString;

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

function smr_dta_smrfpwck_u01(v_checkterm: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'update copswckt' +
          '  set    checkterm = convert(float, :v_checkterm)'
      );
      ParamByName('v_checkterm').Value := v_checkterm;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do
        begin
          msg_error := E.Message;
          Result := -1;
        end;
      end;
    finally
      Close();
    end;
  end;
end;

function acsuga_yn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select count(*)' +
          '  from   acsugamt' +
          '  where  sugacode = :i_sugacode '
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function suga_acsugamt(v_sugacode: String;
	var sugagrp: Variant;
	var krname: Variant;
	var recdtype: Variant;
	var inputtyp: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select sugagrp,' +
          '       krname,' +
          '       recdtype,' +
          '       inputtyp' +
          '  from   acsugamt' +
          '  where  sugacode = :i_sugacode ' +
          '    and ( ( accucd IN (''04'',''12'',''14'',''25'',''07'',''09'',''10'',''11'',''19'') ) ' +
          '          or ( accucd = ''01'' and   krsuga = ''가1가2'') )'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          sugagrp := VarArrayCreate([0, Result-1], varVariant);
          krname := VarArrayCreate([0, Result-1], varVariant);
          recdtype := VarArrayCreate([0, Result-1], varVariant);
          inputtyp := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            sugagrp[i] := Fields[0].AsString;
            krname[i] := Fields[1].AsString;
            recdtype[i] := Fields[2].AsString;
            inputtyp[i] := Fields[3].AsString;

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
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select a.krname,' +
          '       a.recdtype,' +
          '       a.inputtyp,' +
          '       b.ordyn,' +
          '       b.prexamyn,' +
          '       b.spccode1,' +
          '       b.spccode2,' +
          '       b.rsvexayn' +
          '  from   acsugamt a , slxitemt b' +
          '  where  a.sugacode = :i_sugacode  ' +
          '    and  b.sugagrp  = :i_sugagrp ' +
          '    and  a.sugacode = b.examcode' +
          '    and  b.sugagrp in (''BL1'',''BN1'',''BP1'',''BP2'')'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      ParamByName('i_sugagrp').Value := v_sugagrp;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_krname := VarArrayCreate([0, Result-1], varVariant);
          a_recdtype := VarArrayCreate([0, Result-1], varVariant);
          a_inputtyp := VarArrayCreate([0, Result-1], varVariant);
          b_ordyn := VarArrayCreate([0, Result-1], varVariant);
          b_prexamyn := VarArrayCreate([0, Result-1], varVariant);
          b_spccode1 := VarArrayCreate([0, Result-1], varVariant);
          b_spccode2 := VarArrayCreate([0, Result-1], varVariant);
          b_rsvexayn := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            a_krname[i] := Fields[0].AsString;
            a_recdtype[i] := Fields[1].AsString;
            a_inputtyp[i] := Fields[2].AsString;
            b_ordyn[i] := Fields[3].AsString;
            b_prexamyn[i] := Fields[4].AsString;
            b_spccode1[i] := Fields[5].AsString;
            b_spccode2[i] := Fields[6].AsString;
            b_rsvexayn[i] := Fields[7].AsString;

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

function suga_srxexcdt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant;
	var b_opinion: Variant;
	var b_roomcode: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select a.krname,' +
          '       a.recdtype,' +
          '       a.inputtyp,' +
          '       b.ordyn,' +
          '       b.opinion,' +
          '       b.roomcode' +
          '  from  acsugamt a , slxitemt b' +
          '  where a.sugacode = :i_sugacode' +
          '    and b.sugagrp  = :i_sugagrp' +
          '    and a.sugacode = b.examcode' +
          '    and b.sugagrp in (''BS1'',''BN2'',''BR1'',''PH1'')'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      ParamByName('i_sugagrp').Value := v_sugagrp;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_krname := VarArrayCreate([0, Result-1], varVariant);
          a_recdtype := VarArrayCreate([0, Result-1], varVariant);
          a_inputtyp := VarArrayCreate([0, Result-1], varVariant);
          b_ordyn := VarArrayCreate([0, Result-1], varVariant);
          b_opinion := VarArrayCreate([0, Result-1], varVariant);
          b_roomcode := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            a_krname[i] := Fields[0].AsString;
            a_recdtype[i] := Fields[1].AsString;
            a_inputtyp[i] := Fields[2].AsString;
            b_ordyn[i] := Fields[3].AsString;
            b_opinion[i] := Fields[4].AsString;
            b_roomcode[i] := Fields[5].AsString;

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
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select a.krname,' +
          '       a.recdtype,' +
          '       a.inputtyp,' +
          '       b.ordyn,' +
          '       b.bottunit,' +
          '       b.tablunit,' +
          '       b.tablqty,' +
          '       b.efccode,' +
          '       b.chkqty,' +
          '       b.dostype,' +
          '       b.drugtype,' +
          '       b.drugkind,' +
          '       b.abcino,' +
          '       b.hosp1,' +
          '       b.hosp2,' +
          '       b.hosp3' +
          '  from   acsugamt a , sddgcdmt b' +
          '  where  a.sugacode = :i_sugacode ' +
          '    and  b.dostype in (''1'',''3'')' +
          '    and  a.sugacode = b.drugcode'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_krname := VarArrayCreate([0, Result-1], varVariant);
          a_recdtype := VarArrayCreate([0, Result-1], varVariant);
          a_inputtyp := VarArrayCreate([0, Result-1], varVariant);
          b_ordyn := VarArrayCreate([0, Result-1], varVariant);
          b_bottunit := VarArrayCreate([0, Result-1], varVariant);
          b_tablunit := VarArrayCreate([0, Result-1], varVariant);
          b_tablqty := VarArrayCreate([0, Result-1], varVariant);
          b_efccode := VarArrayCreate([0, Result-1], varVariant);
          b_chkqty := VarArrayCreate([0, Result-1], varVariant);
          b_dostype := VarArrayCreate([0, Result-1], varVariant);
          b_drugtype := VarArrayCreate([0, Result-1], varVariant);
          b_drugkind := VarArrayCreate([0, Result-1], varVariant);
          b_abcino := VarArrayCreate([0, Result-1], varVariant);
          b_hosp1 := VarArrayCreate([0, Result-1], varVariant);
          b_hosp2 := VarArrayCreate([0, Result-1], varVariant);
          b_hosp3 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            a_krname[i] := Fields[0].AsString;
            a_recdtype[i] := Fields[1].AsString;
            a_inputtyp[i] := Fields[2].AsString;
            b_ordyn[i] := Fields[3].AsString;
            b_bottunit[i] := Fields[4].AsString;
            b_tablunit[i] := Fields[5].AsString;
            b_tablqty[i] := Fields[6].AsString;
            b_efccode[i] := Fields[7].AsString;
            b_chkqty[i] := Fields[8].AsString;
            b_dostype[i] := Fields[9].AsString;
            b_drugtype[i] := Fields[10].AsString;
            b_drugkind[i] := Fields[11].AsString;
            b_abcino[i] := Fields[12].AsString;
            b_hosp1[i] := Fields[13].AsString;
            b_hosp2[i] := Fields[14].AsString;
            b_hosp3[i] := Fields[15].AsString;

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
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select a.krname,' +
          '       a.recdtype,' +
          '       a.inputtyp,' +
          '       b.ordyn,' +
          '       b.bottunit,' +
          '       b.tablunit,' +
          '       b.tablqty,' +
          '       b.efccode,' +
          '       b.chkqty,' +
          '       b.dostype,' +
          '       b.drugtype,' +
          '       b.drugkind,' +
          '       b.abcino,' +
          '       b.hosp1,' +
          '       b.hosp2,' +
          '       b.hosp3' +
          '  from   acsugamt a , sddgcdmt b' +
          '  where  a.sugacode = :i_sugacode ' +
          '    and  b.dostype  = ''2'' ' +
          '    and  a.sugacode = b.drugcode'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_krname := VarArrayCreate([0, Result-1], varVariant);
          a_recdtype := VarArrayCreate([0, Result-1], varVariant);
          a_inputtyp := VarArrayCreate([0, Result-1], varVariant);
          b_ordyn := VarArrayCreate([0, Result-1], varVariant);
          b_bottunit := VarArrayCreate([0, Result-1], varVariant);
          b_tablunit := VarArrayCreate([0, Result-1], varVariant);
          b_tablqty := VarArrayCreate([0, Result-1], varVariant);
          b_efccode := VarArrayCreate([0, Result-1], varVariant);
          b_chkqty := VarArrayCreate([0, Result-1], varVariant);
          b_dostype := VarArrayCreate([0, Result-1], varVariant);
          b_drugtype := VarArrayCreate([0, Result-1], varVariant);
          b_drugkind := VarArrayCreate([0, Result-1], varVariant);
          b_abcino := VarArrayCreate([0, Result-1], varVariant);
          b_hosp1 := VarArrayCreate([0, Result-1], varVariant);
          b_hosp2 := VarArrayCreate([0, Result-1], varVariant);
          b_hosp3 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            a_krname[i] := Fields[0].AsString;
            a_recdtype[i] := Fields[1].AsString;
            a_inputtyp[i] := Fields[2].AsString;
            b_ordyn[i] := Fields[3].AsString;
            b_bottunit[i] := Fields[4].AsString;
            b_tablunit[i] := Fields[5].AsString;
            b_tablqty[i] := Fields[6].AsString;
            b_efccode[i] := Fields[7].AsString;
            b_chkqty[i] := Fields[8].AsString;
            b_dostype[i] := Fields[9].AsString;
            b_drugtype[i] := Fields[10].AsString;
            b_drugkind[i] := Fields[11].AsString;
            b_abcino[i] := Fields[12].AsString;
            b_hosp1[i] := Fields[13].AsString;
            b_hosp2[i] := Fields[14].AsString;
            b_hosp3[i] := Fields[15].AsString;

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

function suga_slxbcodt(v_sugacode: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select a.krname,' +
          '       a.recdtype,' +
          '       a.inputtyp,' +
          '       b.ordyn' +
          '  from   acsugamt a , slxbcodt b' +
          '  where  a.sugacode = :i_sugacode ' +
          '    and  a.sugacode = b.bldcode'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_krname := VarArrayCreate([0, Result-1], varVariant);
          a_recdtype := VarArrayCreate([0, Result-1], varVariant);
          a_inputtyp := VarArrayCreate([0, Result-1], varVariant);
          b_ordyn := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            a_krname[i] := Fields[0].AsString;
            a_recdtype[i] := Fields[1].AsString;
            a_inputtyp[i] := Fields[2].AsString;
            b_ordyn[i] := Fields[3].AsString;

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

function suga_mdxdiemt(v_sugacode: String;
	v_sugagrp: String;
	var a_krname: Variant;
	var a_recdtype: Variant;
	var a_inputtyp: Variant;
	var b_ordyn: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select a.krname,' +
          '       a.recdtype,' +
          '       a.inputtyp,' +
          '       b.ordyn' +
          '  from   acsugamt a , mdxdiemt b' +
          '  where  a.sugacode = :i_sugacode ' +
          '    and  b.sugagrp  = :i_sugagrp ' +
          '    and  a.sugacode = b.sugacode'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      ParamByName('i_sugagrp').Value := v_sugagrp;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          a_krname := VarArrayCreate([0, Result-1], varVariant);
          a_recdtype := VarArrayCreate([0, Result-1], varVariant);
          a_inputtyp := VarArrayCreate([0, Result-1], varVariant);
          b_ordyn := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            a_krname[i] := Fields[0].AsString;
            a_recdtype[i] := Fields[1].AsString;
            a_inputtyp[i] := Fields[2].AsString;
            b_ordyn[i] := Fields[3].AsString;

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

function smr_meddept(var meddept: Variant;
	var deptname: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select distinct meddept,' +
          '         deptname' +
          '  from   codeptmt' +
          '  where  medtype in (''A'',''O'') ' +
          '    and  useyn = ''Y''' +
          '  order  by deptname'
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          meddept := VarArrayCreate([0, Result-1], varVariant);
          deptname := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            meddept[i] := Fields[0].AsString;
            deptname[i] := Fields[1].AsString;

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

function coexloct_all(var c_deptname: Variant;
	var a_meddept: Variant;
	var a_seqno: Variant;
	var a_examcode: Variant;
	var a_patgoto: Variant;
	var b_examdesc: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  distinct ' +
          '        c.deptname,' +
          '        a.meddept,' +
          '        a.seqno,' +
          '        a.examcode,' +
          '        a.patgoto,' +
          '        b.examdesc' +
          '  from    coexloct a, ' +
          '          copatgot b, ' +
          '          codeptmt c' +
          '  where   a.patgoto = b.patgoto ' +
          '    and   a.meddept = c.meddept' +
          '  order   by  c.deptname , a.seqno'
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          c_deptname := VarArrayCreate([0, Result-1], varVariant);
          a_meddept := VarArrayCreate([0, Result-1], varVariant);
          a_seqno := VarArrayCreate([0, Result-1], varVariant);
          a_examcode := VarArrayCreate([0, Result-1], varVariant);
          a_patgoto := VarArrayCreate([0, Result-1], varVariant);
          b_examdesc := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            c_deptname[i] := Fields[0].AsString;
            a_meddept[i] := Fields[1].AsString;
            a_seqno[i] := Fields[2].AsString;
            a_examcode[i] := Fields[3].AsString;
            a_patgoto[i] := Fields[4].AsString;
            b_examdesc[i] := Fields[5].AsString;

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

function copatgot_all(var patgoto: Variant;
	var examdesc: Variant;
	var examdetl: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  patgoto,' +
          '        examdesc,' +
          '        examdetl' +
          '  from  copatgot'
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          patgoto := VarArrayCreate([0, Result-1], varVariant);
          examdesc := VarArrayCreate([0, Result-1], varVariant);
          examdetl := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            patgoto[i] := Fields[0].AsString;
            examdesc[i] := Fields[1].AsString;
            examdetl[i] := Fields[2].AsString;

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

function exec_all(var rtbl: Variant;
	var rtblnm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select  rtbl,' +
          '          rtblnm' +
          '  from    coexecut ' +
          '  where recdtype = ''G'' ' +
          '  order by rtbl '
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          rtbl := VarArrayCreate([0, Result-1], varVariant);
          rtblnm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            rtbl[i] := Fields[0].AsString;
            rtblnm[i] := Fields[1].AsString;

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

function exec_single(
  i_exename: String;
  var rtbl: Variant;
  var rtblnm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT rtbl, rtblnm ' +
        '  FROM coexecut ' +
        '  WHERE recdtype = ''S'' ' +
        '    AND rtbl LIKE :i_exename + ''%'' ' +
        '  ORDER BY rtbl '
      );
      ParamByName('i_exename').Value := i_exename;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          rtbl := VarArrayCreate([0, Result-1], varVariant);
          rtblnm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            rtbl[i] := Fields[0].AsString;
            rtblnm[i] := Fields[1].AsString;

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

function ex_exec_cnt(v_codegubn: String;
  v_recdtype: string;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select isnull(count(*),0)' +
          '  from coexecut' +
          '  where rtbl = :v_codegubn ' +
          '    and recdtype = :v_recdtype '
      );
      ParamByName('v_codegubn').Value := v_codegubn;
      ParamByName('v_recdtype').Value := v_recdtype;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function ex_execi(v_codegubn: String;
	v_codename: String;
  v_recdtype: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'insert into coexecut (rtbl, ' +
          '                      rtblnm, ' +
          '                      recdtype)' +
          '  values (:v_codegubn,' +
          '          :v_codename, ' +
          '          :v_recdtype )'
      );
      ParamByName('v_codegubn').Value := v_codegubn;
      ParamByName('v_codename').Value := v_codename;
      ParamByName('v_recdtype').Value := v_recdtype;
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

function ex_execu(v_codegubn: String;
  v_codename: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'update coexecut set' +
          '        rtblnm = :v_codename ' +
          ' where  rtbl   = :v_codegubn '
      );
      ParamByName('v_codename').Value := v_codename;
      ParamByName('v_codegubn').Value := v_codegubn;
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

function coexloct_insert(v_examcode: String;
	v_meddept: String;
	v_seqno: String;
	v_patgoto: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'insert into coexloct(' +
          '            examcode,' +
          '            meddept,' +
          '            seqno,' +
          '            patgoto)' +
          '    values( :v_examcode,' +
          '            :v_meddept,' +
          '            convert(float, :v_seqno),' +
          '            :v_patgoto)'
      );
      ParamByName('v_examcode').Value := v_examcode;
      ParamByName('v_meddept').Value := v_meddept;
      ParamByName('v_seqno').Value := v_seqno;
      ParamByName('v_patgoto').Value := v_patgoto;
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

function ex_execd(v_codegubn: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete from   coexecut' +
          '  where  upper(rtbl) = :v_codegubn '
      );
      ParamByName('v_codegubn').Value := v_codegubn;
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

function copatgot_insert(v_patgoto: String;
	v_examdesc: String;
	v_examdetl: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'insert into copatgot(' +
          '          patgoto,' +
          '          examdesc,' +
          '          examdetl)' +
          '  values( :v_patgoto,' +
          '          :v_examdesc,' +
          '          :v_examdetl)'
      );
      ParamByName('v_patgoto').Value := v_patgoto;
      ParamByName('v_examdesc').Value := v_examdesc;
      ParamByName('v_examdetl').Value := v_examdetl;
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

function copatgot_delete(v_patgoto: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete from   copatgot' +
          '  where  patgoto = :v_patgoto '
      );
      ParamByName('v_patgoto').Value := v_patgoto;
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

function coexloct_delete(v_examcode: String;
	v_meddept: String;
	v_seqno: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'delete from   coexloct' +
          '  where  examcode = :v_examcode ' +
          '    and  meddept  = :v_meddept ' +
          '    and  seqno    = convert(numeric, :v_seqno)'
      );
      ParamByName('v_examcode').Value := v_examcode;
      ParamByName('v_meddept').Value := v_meddept;
      ParamByName('v_seqno').Value := v_seqno;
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

function smr_ordyn(v_sugacode: String;
	var outvars_0: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'select count(*)' +
          '  from acsugamt' +
          '  where insugije =''2''' +
          '    and sugacode = :i_sugacode ' +
          '    and sugacode in (select nextcode ' +
          '                       from acsugast)'
      );
      ParamByName('i_sugacode').Value := v_sugacode;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          outvars_0 := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            outvars_0[i] := Fields[0].AsString;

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

function smr_dta_cousermt_qry03(i_hname: string;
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
          '       CASE isnull(a.meddept, ''*'') WHEN ''*'' THEN c.grpname ELSE b.deptname END deptname' +
          '  FROM cousermt a, codeptmt b, cogrpwmt c'
      );
      if i_hname <> '' then
        SQL.Add('  WHERE a.hname LIKE :i_hname + ''%'' AND ')
      else
        SQL.Add('  WHERE ');
      SQL.Add(
          '        b.meddept =* a.meddept ' +
          '    AND c.groupw =* a.groupw '
      );
      if i_hname <> '' then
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

function smr_dta_codeptmt_qry01(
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

function smr_dta_cousermt_qry01(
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

function smr_dta_cousermt_qry02(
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

function smr_dta_coexecut_qry01(
  i_recdtype: String;
  var rtbl: Variant;
  var rtblnm: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT rtbl, rtblnm FROM coexecut ' +
        '  WHERE recdtype = :i_recdtype ' +
        '  ORDER BY rtbl '
      );
      ParamByName('i_recdtype').Value := i_recdtype;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          rtbl := VarArrayCreate([0, Result-1], varVariant);
          rtblnm := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            rtbl[i] := Fields[0].AsString;
            rtblnm[i] := Fields[1].AsString;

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

function smr_dta_colghist_qry01(
  i_fromdate,
  i_todate,
  i_userid,
  i_rtbl,
  i_ip,
  i_pcname,
  i_recdtype: String;
  var userid: Variant;
  var hname: Variant;
  var deptname: Variant;
  var rtbl: Variant;
  var rtblnm: Variant;
  var userip: Variant;
  var pcname: Variant;
  var lstlogdt: Variant;
  var todate: Variant): LongInt;
var
  tmpStr: String;
  i: Integer;
begin
  if i_fromdate <> '' then
    tmpStr := ' WHERE a.lstlogdt BETWEEN convert(datetime, :i_fromdate + '' 00:00:00'') ' +
              '                      AND convert(datetime, :i_todate + '' 23:59:59'') ';
  if i_userid <> '' then
    if tmpStr = '' then tmpStr := ' WHERE a.userid = :i_userid '
    else tmpStr := tmpStr + ' AND a.userid = :i_userid ';
  if i_rtbl <> '' then
    if tmpStr = '' then tmpStr := ' WHERE a.rtbl LIKE Upper(:i_rtbl) + ''%'' '
    else tmpStr := tmpStr + ' AND a.rtbl LIKE Upper(:i_rtbl) + ''%'' ';
  if i_ip <> '' then
    if tmpStr = '' then tmpStr := ' WHERE a.userip = :i_ip '
    else tmpStr := tmpStr + ' AND a.userip = :i_ip ';
  if i_pcname <> '' then
    if tmpStr = '' then tmpStr := ' WHERE Upper(a.pcname) LIKE ''%'' + Upper(:i_pcname) + ''%'' '
    else tmpStr := tmpStr + ' AND Upper(a.pcname) LIKE ''%'' + Upper(:i_pcname) + ''%'' ';
    
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
          'SELECT a.userid, b.hname,' +
          '       CASE isnull(b.meddept, ''*'')' +
          '         WHEN ''*'' THEN e.grpname' +
          '         ELSE d.deptname' +
          '       END deptname,' +
          '       a.rtbl, c.rtblnm, a.userip, a.pcname, ' +
          '       a.lstlogdt, a.todate' +
          '  FROM colghist a, cousermt b, coexecut c, codeptmt d, cogrpwmt e' +
          tmpStr);
      if i_recdtype <> '' then
        SQL.Add('  AND c.recdtype = :i_recdtype ');
      SQL.Add(
          '    AND a.userid = b.userid' +
          '    AND a.rtbl = c.rtbl' +
          '    AND b.groupw = e.groupw' +
          '    AND d.meddept =* b.meddept' +
          '  ORDER BY a.userid, a.todate DESC, a.rtbl'
      );
      if i_fromdate <> '' then begin
        ParamByName('i_fromdate').Value := i_fromdate;
        ParamByName('i_todate').Value := i_todate;
      end;
      if i_userid <> '' then
        ParamByName('i_userid').Value := i_userid;
      if i_rtbl <> '' then
        ParamByName('i_rtbl').Value := i_rtbl;
      if i_ip <> '' then
        ParamByName('i_ip').Value := i_ip;
      if i_pcname <> '' then
        ParamByName('i_pcname').Value := i_pcname;
      if i_recdtype <> '' then
        ParamByName('i_recdtype').Value := i_recdtype;
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          userid := VarArrayCreate([0, Result-1], varVariant);
          hname := VarArrayCreate([0, Result-1], varVariant);
          deptname := VarArrayCreate([0, Result-1], varVariant);
          rtbl := VarArrayCreate([0, Result-1], varVariant);
          rtblnm := VarArrayCreate([0, Result-1], varVariant);
          userip := VarArrayCreate([0, Result-1], varVariant);
          pcname := VarArrayCreate([0, Result-1], varVariant);
          lstlogdt := VarArrayCreate([0, Result-1], varVariant);
          todate := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            userid[i] := Fields[0].AsString;
            hname[i] := Fields[1].AsString;
            deptname[i] := Fields[2].AsString;
            rtbl[i] := Fields[3].AsString;
            rtblnm[i] := Fields[4].AsString;
            userip[i] := Fields[5].AsString;
            pcname[i] := Fields[6].AsString;
            lstlogdt[i] := Fields[7].AsString;
            todate[i] := Fields[8].AsString;
            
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

function smr_dta_colghist_qry02(
  var min_lstlogdt: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT convert(char(10), min(lstlogdt), 111) as lstlogdt ' +
        '  FROM colghist '
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          min_lstlogdt := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result - 1 do begin
            min_lstlogdt[i] := Fields[0].AsString;
            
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

function smr_dta_colghist_del01(
  i_fromdate: string): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'DELETE FROM colghist ' +
        '  WHERE lstlogdt < convert(date, :i_fromdate) '
      );
      ParamByName('i_fromdate').Value := i_fromdate;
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

end.

