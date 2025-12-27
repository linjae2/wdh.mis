unit mdo_dta_common_1;

interface

uses SysUtils, Classes, DBTables, Variants;

function mdo_dta_cayhgnmt_qry_100111_007(var va_ynhpdept,
                                             va_ynhpdeptnm: Variant): Integer;

function mdo_dta_mdobookt_qry_091102_006(i_rsvdr,
                                         i_bookdate,
                                         i_jubsuyn: string;
                                         var va_hname,
                                             va_bookdate,
                                             va_patno,
                                             va_patname,
                                             va_birthday,
                                             va_gender,
                                             va_meddate,
                                             va_jubsuyn,
                                             va_medyn,
                                             va_rcpyn,
                                             va_caretime,
                                             va_bookno,
                                             va_bookmemo: Variant): Integer;
                                             
function mdo_dta_sddmetht_qry_090825_005(i_dgijtype,
                                         i_count1: string;
                                         var va_methodcd,
                                             va_methodnm: Variant): Integer;
                                             
function mdo_dta_mdoordrt_qry_090820_004(i_patno,
                                         i_meddate,
                                         i_meddept,
                                         i_orddate: string;
                                         var va_ordserial,
                                             va_ordtext,
                                             va_remark,
                                             va_ynhpdept,
                                             va_freeyn,
                                             va_dccode: Variant): Integer;

function mdo_dta_cousermt_s090807_003(i_hosptype: string;
                                      var va_meddr,
                                          va_meddrnm: Variant): Integer;

function mdo_dta_sddrugmt_s090123_002(i_sugacode: string;
                                      var va_prescription_in_yn,
                                          va_prescription_out_yn: Variant): Integer;

function mdo_dta_acsugamt_s090123_001(i_sugacode,
                                      i_orddate: string;
                                      var va_ordyn,
                                          va_instat1,
                                          va_instat2,
                                          va_instat3,
                                          va_instat4,
                                          va_instat5: Variant): Integer;
                                          
function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue : String) : String;

function mdo_dta_cousermt(i_userid: string;
                          var v_hname,
                              v_groupw,
                              v_groupb,
                              v_licencno: string): Integer;

function mdo_dta_sugagrp(v_sugacode : String;
                         var temp_grp : String;
                         var temp_icdt : String;
                         var temp_dent : String;
                         var temp_ordyn : String;
                         var temp_unitqty : String ) : LongInt;

function mdo_dta_mdofmain_s28(
  v_meddept   : String;
  v_condition : String;
  var va_meddr : Variant;
  var va_hname : Variant ): LongInt;

function mdo_dta_apoejubt_s002(v_patno: String;
	v_meddate: String;
	var meddate: Variant): LongInt;

function mdo_dta_apoejubt_s001(i_patno,
                               i_meddate_cond,
                               i_meddept : string;
	                             var va_patno,
	                                 va_patname,
	                                 va_meddate,
                                   va_meddept,
	                                 va_meddr,
	                                 va_pattype,
	                                 va_pattypnm,
	                                 va_typecd,
                                   va_typecdnm,
	                                 va_fstmedty,
                                   va_fstmedtynm,
	                                 va_rcpyn,
	                                 va_medyn,
	                                 va_patsec,
	                                 va_sex,
	                                 va_birthdate,
	                                 va_deptname,
	                                 va_hname,
	                                 va_spcdryn,
	                                 va_nightype,
	                                 va_custcd,
	                                 va_unioncd,
                                   va_exceptcd,
                                   va_jubtgubn,
                                   va_dccode,
                                   va_status,
                                   va_addfeeyn,
                                   va_nochcd: Variant ): LongInt;
                                   
function mdo_dta_opinion(v_sugacode: String;
	var outvars_0: Variant;
	var outvars_1: Variant;
	var outvars_2: Variant): LongInt;

function mdo_dta_mdofpatd_s12(i_hosptype: string;
                              var meddept: Variant;
	                            var deptname: Variant): LongInt;

function mdo_dta_mdofmain_s31(
  v_patno : String;
  v_meddate : String;
  v_meddept : String;
	var a_patsec  : Variant;
  var a_jubtgubn : Variant ): LongInt;

function mdo_dta_mdofpato_s01(v_patno : String;
                              v_meddept : String): LongInt;

function mdo_dta_mdofpato_s03(
  v_meddate: String;
	v_meddept: String;
	v_meddr: String;
  v_status: string;
//	v_medyn: String;
//	v_spcdryn: String;
	var a_patno: Variant;
	var b_patname: Variant;
	var b_sex: Variant;
	var birthdate: Variant;
	var yearcnt: Variant;
	var monthcnt: Variant;
	var firstyn: Variant;
	var a_medyn: Variant;
	var erdate: Variant;
	var meddatetime: Variant;
	var jubtime: Variant;
	var a_patsec: Variant;
	var a_meddept: Variant;
	var c_deptname: Variant;
	var d_hname: Variant;
	var a_spcdryn: Variant;
	var rsvyn: Variant;
  var cstyn : Variant;
  var telno : Variant;
  var telno2 : Variant;
  var gyojung_no : Variant;
  var pattype : Variant;
  var custcd : Variant;
  var calltime: Variant;
  var status: Variant;
  var bookremark: Variant ): LongInt;

function mdo_dta_mdofxray_s01(
  v_setorder_code : String;
	var va_sugacode : variant;
  var va_suganame : variant  ): LongInt;

function mdo_dta_mdxset_s03(setitm : String;
                            setypecd : String;
                            setorder_code : String;
                            setseqno : String;
                            var sugacode : Variant;
                            var suganame : Variant;
                            var instat : Variant;
                            var ordyn : Variant ) : LongInt;

{
function mdo_dta_mdofsetd_s05(i_hosptype: string;
                              var va_meddept : Variant;
                              var va_deptname : Variant): LongInt;
}                              

function mdo_dta_mdxsetbt_q090102_002(i_setitm,
                                      i_setypecd,
                                      i_setorder_cls_code: string;
                                      var va_setseqno,
                                          va_setname: Variant): LongInt;

function mdo_dta_mdofmain_s27(
  v_userid   : String;
  var va_meddept  : Variant;
  var va_deptname : Variant ): LongInt;

function mdo_dta_cousrdpt(v_userid: String;
	var meddept: Variant;
  var deptname : variant;
  var hname : Variant ): LongInt;

function mdo_dta_mdofmain_s02(v_userid: String;
	v_password: String;
	var readyn: Variant): LongInt;

function mdo_dta_mdofmain_s01(v_userid: String;
                              v_execname: string;
	var a_userid: Variant;
	var a_meddept: Variant;
	var a_workdept: Variant;
	var a_hname: Variant;
	var a_password: Variant;
	var a_hosptype: Variant;
	var a_groupw: Variant;
	var a_groupb: Variant;
	var c_grade: Variant;
	var pwupdtt: Variant;
	var v_getdate: Variant;
	var update_need: Variant;
	var b_meddept: Variant;
	var b_deptname: Variant;
  var a_license: Variant;
  var w_workdeptname: Variant): LongInt;

function mdo_dta_aiediift_qry_01(i_hosptype: string;
                                 var v_hospname,
                                     v_address: string): Integer;

Function mdo_dta_mdxset_s01(
  setitm : String;
  setypecd : String;
  var setorder_cls_code : Variant;
  var setorder_cls_name : Variant ) : LongInt;

//------------------------------------------------------------------------------
//
//------------------------------------------------------------------------------

function MyGetNowDate : String;

implementation

uses UDm; //, comfunc;

var
   msg_error: string;

function mdo_dta_mdofmain_s01(v_userid: String;
                              v_execname: string;
	var a_userid: Variant;
	var a_meddept: Variant;
	var a_workdept: Variant;
	var a_hname: Variant;
	var a_password: Variant;
	var a_hosptype: Variant;
	var a_groupw: Variant;
	var a_groupb: Variant;
	var c_grade: Variant;
	var pwupdtt: Variant;
	var v_getdate: Variant;
	var update_need: Variant;
	var b_meddept: Variant;
	var b_deptname: Variant;
  var a_license: Variant;
  var w_workdeptname: Variant): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(  'select  a.userid, a.meddept, isnull(rtrim(a.workdept), a.meddept), a.hname, ' +
                '         a.password, a.hosptype, a.groupw, a.groupb, c.grade, ' +
                '         convert(char(8), a.pwupdtt, 112) pwupdtt, ' +
                '         convert(char(8), getdate(), 112) v_getdate, ' +
                '         case sign(datediff(dd, getdate(), dateadd(mm,1,a.pwupdtt))) ' +
                '           when 1 then ''Y'' ' +
                '           when 0 then ''Y'' ' +
                '           else ''N'' ' +
                '         end  update_need, ' +
                '         b.meddept, ' +
                '         b.deptname, ' +
                '         a.licencno, ' +
                '         w.deptname ' +
                '   from  cousermt a, codeptmt b, coexusrt c, codeptmt w ' +
                '  where  a.userid = :v_userid ' +
                '    and  b.meddept =* a.meddept ' +
                '    and  w.meddept =* a.workdept ' +                
                '    and  c.userid = a.userid ' +
                '    and  c.rtbl = :i_execname ');

      ParamByName('v_userid').Value := v_userid;
      ParamByName('i_execname').Value := v_execname;

      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          a_userid   := VarArrayCreate([0, Result-1], varVariant);
          a_meddept  := VarArrayCreate([0, Result-1], varVariant);
          a_workdept := VarArrayCreate([0, Result-1], varVariant);
          a_hname    := VarArrayCreate([0, Result-1], varVariant);
          a_password := VarArrayCreate([0, Result-1], varVariant);
          a_hosptype := VarArrayCreate([0, Result-1], varVariant);
          a_groupw   := VarArrayCreate([0, Result-1], varVariant);
          a_groupb   := VarArrayCreate([0, Result-1], varVariant);
          c_grade    := VarArrayCreate([0, Result-1], varVariant);
          pwupdtt    := VarArrayCreate([0, Result-1], varVariant);
          v_getdate  := VarArrayCreate([0, Result-1], varVariant);
          update_need:= VarArrayCreate([0, Result-1], varVariant);
          b_meddept  := VarArrayCreate([0, Result-1], varVariant);
          b_deptname := VarArrayCreate([0, Result-1], varVariant);
          a_license := VarArrayCreate([0, Result-1], varVariant);
          w_workdeptname := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              a_userid   [i] := Fields[0].AsString;
              a_meddept  [i] := Fields[1].AsString;
              a_workdept [i] := Fields[2].AsString;
              a_hname    [i] := Fields[3].AsString;
              a_password [i] := Fields[4].AsString;
              a_hosptype [i] := Fields[5].AsString;
              a_groupw   [i] := Fields[6].AsString;
              a_groupb   [i] := Fields[7].AsString;
              c_grade    [i] := Fields[8].AsString;
              pwupdtt    [i] := Fields[9].AsString;
              v_getdate  [i] := Fields[10].AsString;
              update_need[i] := Fields[11].AsString;
              b_meddept  [i] := Fields[12].AsString;
              b_deptname [i] := Fields[13].AsString;
              a_license [i] := Fields[14].AsString;
              w_workdeptname [i] := Fields[15].AsString;

              next;
            end;
        end;
      except
        on E: EDBEngineError do begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_mdofmain_s02(v_userid: String;
	v_password: String;
	var readyn: Variant): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(  ' select  userid' +
                '   from  cousermt' +
                '  where  userid   = :v_userid' +
                '    and  password = :v_password'
              );
      ParamByName('v_userid').Value := v_userid;
      ParamByName('v_password').Value := v_password;

      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          readyn   := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              readyn   [i] := Fields[0].AsString;
              next;
            end;
        end;
      except
        on E: EDBEngineError do begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_aiediift_qry_01(i_hosptype: string;
                                 var v_hospname,
                                     v_address: string): Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear;
             SQL.Add('select hospname, address '
                   + 'from aiediift '
                   + 'where hosptype = :i_hosptype ');

             ParamByName('i_hosptype').Value := i_hosptype;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   v_hospname := Fields[0].AsString;
                   v_address  := Fields[1].AsString;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

function mdo_dta_cousrdpt(v_userid: String;
	var meddept: Variant;
  var deptname : variant;
  var hname : Variant ): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(  ' select  a.workdept, b.deptname, a.hname  '+
                '   from  cousermt a, codeptmt b          '+
                '  where  a.userid = :v_userid            '+
                '    and  a.yyyymmdd > getdate()          '+
                '    and  a.workdept = b.meddept           '
              );

      {
      SQL.Add(  ' select  a.meddept, b.deptname, a.hname  '+
                '   from  cousermt a, codeptmt b          '+
                '  where  a.userid = :v_userid            '+
                '    and  a.yyyymmdd > getdate()          '+
                '    and  a.meddept = b.meddept           '
              );
      }
      ParamByName('v_userid').Value := v_userid;

      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          meddept   := VarArrayCreate([0, Result-1], varVariant);
          deptname  := VarArrayCreate([0, Result-1], varVariant);
          hname     := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              meddept   [i] := Fields[0].AsString;
              deptname  [i] := Fields[1].AsString;
              hname     [i] := Fields[2].AsString;
              next;
            end;
        end;
      except
        on E: EDBEngineError do begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_mdofmain_s27(
  v_userid   : String;
  var va_meddept  : Variant;
  var va_deptname : Variant ): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add('select a.meddept, b.deptname   '+
              '  from apotuser a, codeptmt b  '+
              ' where a.userid = :v_userid    '+
              '   and a.meddept = b.meddept   '
              );
      ParamByName('v_userid').Value := v_userid;
      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          va_meddept    := VarArrayCreate([0, Result-1], varVariant);
          va_deptname   := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              va_meddept   [i] := Fields[0].AsString;
              va_deptname  [i] := Fields[1].AsString;
              next;
            end;
        end;

      except
        on E: EDBEngineError do
        begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_mdxset_s01(
  setitm : String;
  setypecd : String;
  var setorder_cls_code : Variant;
  var setorder_cls_name : Variant ) : LongInt;
var i : Integer;
begin
   with DM.Query1 do begin
      Close;
      try
         SQL.Clear();
         SQL.Add( 'select setorder_cls_code, setorder_cls_name' +
                  '  from mdxsetat' +
                  ' where setitm = :setitm' +
                  '   and setypecd = :setypecd'+
                  '   and ioflag = ''O'' '+
                  '   and setorder_cls_code < ''99'' '

         );
         ParamByName('setitm').Value := setitm;
         ParamByName('setypecd').Value := setypecd;
         try
            Open;
            Result := RecordCount;

            if Result > 0 then begin
               setorder_cls_code := VarArrayCreate([0, Result-1], varVariant);
               setorder_cls_name := VarArrayCreate([0, Result-1], varVariant);

               for i := 0 to Result-1 do begin
                  setorder_cls_code[i] := Fields[0].AsString;
                  setorder_cls_name[i] := Fields[1].AsString;

                  Next;
               end;
            end;
         except
            on E: EDBEngineError do begin
               msg_error := E.Message;
               Result := -1;
            end;
         end;
      finally
         Close;
      end;
   end;
end;

function mdo_dta_mdxsetbt_q090102_002(i_setitm,
                                      i_setypecd,
                                      i_setorder_cls_code: string;
                                      var va_setseqno,
                                          va_setname: Variant): LongInt;
var
   i: Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add('select setseqno, '
                   + '       setname '
                   + 'from mdxsetbt '
                   + 'where setitm = :i_setitm '
                   + '  and setypecd = :i_setypecd '
                   + '  and ioflag = ''O'' '
                   + '  and setorder_cls_code = :i_setorder_cls_code '
                   + 'order by sort1');

             ParamByName('i_setitm').Value := i_setitm;
             ParamByName('i_setypecd').Value := i_setypecd;
             ParamByName('i_setorder_cls_code').Value := i_setorder_cls_code;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_setseqno := VarArrayCreate([0, Result-1], varVariant);
                   va_setname  := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin
                       va_setseqno[i] := Fields[0].AsString;
                       va_setname[i]  := Fields[1].AsString;

                       Next;
                   end;
                end;

             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

{
function mdo_dta_mdofsetd_s05(i_hosptype: string;
                              var va_meddept : Variant;
                              var va_deptname : Variant): LongInt;
var
	 i : Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear;
             SQL.Add('select meddept, deptname' +
                     '  from codeptmt ' +
                     '  where hosptype = ''D0''' +
                     '   and useyn = ''Y''');
             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_meddept   := VarArrayCreate([0, Result-1], varVariant);
                   va_deptname   := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin
                       va_meddept   [i] := Fields[0].AsString;
                       va_deptname   [i] := Fields[1].AsString;

                       next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;
}

function mdo_dta_mdxset_s03(setitm : String;
                            setypecd : String;
                            setorder_code : String;
                            setseqno : String;
                            var sugacode : Variant;
                            var suganame : Variant;
                            var instat : Variant;
                            var ordyn : Variant ) : LongInt;
var i : Integer;
begin
   with DM.Query1 do begin
      Close;
      try
         SQL.Clear();
         SQL.Add(
                  'select a.sugacode, b.suganame, a.instat, b.ordyn ' +
                  '  from mdxsetdt a, mdxsugat b ' +
                  ' where setorder_cls_code = :setorder_code ' +
                  '   and setitm = :setitm ' +
                  '   and setypecd = :setypecd ' +
                  '   and setseqno = :setseqno ' +
                  '   and a.sugacode = b.sugacode ');

         ParamByName('setitm').Value := setitm;
         ParamByName('setypecd').Value := setypecd;
         ParamByName('setorder_code').Value := setorder_code;
         ParamByName('setseqno').Value := setseqno;

         try
            Open;
            Result := RecordCount;

            if Result > 0 then begin
               sugacode   := VarArrayCreate([0, Result-1], varVariant);
               suganame   := VarArrayCreate([0, Result-1], varVariant);
               instat     := VarArrayCreate([0, Result-1], varVariant);
               ordyn      := VarArrayCreate([0, Result-1], varVariant);

               for i := 0 to Result-1  do begin
                  sugacode[i]   := Fields[0].AsString;
                  suganame[i]    := Fields[1].AsString;
                  instat  [i]    := Fields[2].AsString;
                  ordyn   [i]    := Fields[3].AsString;

                  Next;
               end;
            end;
         except
            on E: EDBEngineError do begin
               msg_error := E.Message;
               Result := -1;
            end;
         end;
      finally
         Close;
      end;
   end;
end;

function mdo_dta_mdofxray_s01(
  v_setorder_code : String;
	var va_sugacode : variant;
  var va_suganame : variant  ): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do
  begin
    Close;
    try
      SQL.Clear;
      SQL.Add( ' select a.sugacode, b.suganame                '+
               '   from mdxsetdt a, mdxsugat b                '+
               '  where setypecd = ''41''                     '+
               '    and setitm = ''60''                       '+
               '    and setorder_cls_code = :v_setorder_code  '+
               '    and a.sugacode = b.sugacode               '+
               '    and b.ordyn = ''Y''               '+                        //@_@
               ' order by setorder_cls_code, setseqno         '
              );
      ParamByName('v_setorder_code').Value := v_setorder_code;
      try
        open;
        Fetchall;
        Result := RecordCount;

        if Result > 0 then
        begin
          va_sugacode   := VarArrayCreate([0, Result-1], varVariant);
          va_suganame   := VarArrayCreate([0, Result-1], varVariant);
            for i := 0 to Result-1  do
            begin
                va_sugacode [i] := Fields[0].AsString;
                va_suganame [i] := Fields[1].AsString;
                next;
            end;
        end;
      except
        on E: EDBEngineError do begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_mdofpato_s03(
  v_meddate: String;
	v_meddept: String;
	v_meddr: String;
	v_status: String;
//	v_medyn: String;
//	v_spcdryn: String;
	var a_patno: Variant;
	var b_patname: Variant;
	var b_sex: Variant;
	var birthdate: Variant;
	var yearcnt: Variant;
	var monthcnt: Variant;
	var firstyn: Variant;
	var a_medyn: Variant;
	var erdate: Variant;
	var meddatetime: Variant;
	var jubtime: Variant;
	var a_patsec: Variant;
	var a_meddept: Variant;
	var c_deptname: Variant;
	var d_hname: Variant;
	var a_spcdryn: Variant;
	var rsvyn: Variant;
  var cstyn : Variant;
  var telno : Variant;
  var telno2 : Variant;
  var gyojung_no : Variant;
  var pattype : Variant;
  var custcd : Variant;
  var calltime: Variant;
  var status: Variant;
  var bookremark: Variant ): LongInt;
var
	i : Integer;
  v_fromdate, v_todate : String;
begin
  v_fromdate := v_meddate + ' 00:00:00';
  v_todate   := v_meddate + ' 23:59:59';

  with DM.Query0 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(' select a.patno, b.patname, b.sex, ' +
              '         convert(char(8), b.birthday, 112) birthdate, ' +
              '         (datediff(mm, b.birthday, getdate()) / 12 ) yearcnt, ' +
              '         datediff(mm, b.birthday, getdate())-((datediff(mm, b.birthday, getdate())/12)*12) monthcnt, ' +
              '         case a.fstmedty ' +
              '           when ''0'' then ''Y'' ' +
              '           when ''1'' then ''Y'' ' +
              '           else ''N'' ' +
              '         end  firstyn, ' +
              '         a.medyn, ' +
              '         convert(char(10), a.erdate, 111)+'' ''+convert(char(8), a.erdate, 108) erdate, ' +
              '         a.meddate, ' +
              '         substring(convert(char(8), a.meddate, 108),1,5) jubtime, ' +
              '         a.patsec, a.meddept, c.deptname,d.hname, a.spcdryn, ' +
              '         case a.jubtgubn ' +
              '              when ''1'' then ''당일'' ' +
              '              when ''2'' then ''예약'' ' +
              '              else ''자동'' ' +
              '         end  rsvyn, ' +
              '         isnull(other_dept_yn, ''N'') cstyn, b.telno, b.telno2, b.gyojung_no, ' +
              '         a.pattype, isnull(a.custcd, ''N'' ), ' +
              '         a.calltime, ' +
              '         a.status, ' +
              '         e.bookmemo ' +
              '   from  apoejubt a (index idx_apoejubt_1), appatbat b, ' +
              '         codeptmt c ,cousermt d, mdobookt e (index mdobookt_idx2)' +
              '  where  a.patno >= ''0'' ' +
              '    and  (a.meddate >= :v_fromdate and a.meddate <= :v_todate ) ' +
              '    and  a.rejtyn is null ' +
              '    and  a.admdate is null ' +
              '    and  b.patno = a.patno ' +
              '    and  c.meddept = a.meddept ' +
              '    and  c.hosptype = d.hosptype ' +
              '    and  d.userid = a.meddr ' +
              '    and  a.meddept = isnull(rtrim(:v_meddept), a.meddept) ' +
              '    and  a.meddr = isnull(rtrim(:v_meddr),   a.meddr) ' +
              '    and  isnull(rtrim(a.status), ''A'') in ( ' + v_status + ' ) ' +
              '    and  a.patno *= e.patno ' +
              '    and  a.meddate *= e.meddate ' +
              '    and  isnull(rtrim(e.rejtyn), ''N'') = ''N'' ' +
//              '    and    isnull(rtrim(a.medyn),''N'')   = isnull(rtrim(:v_medyn), isnull(rtrim(a.medyn),''N'')) ' +
//              '    and    isnull(rtrim(a.spcdryn),''N'') = isnull(rtrim(:v_spcdryn),isnull(rtrim(a.spcdryn),''N''))' +
              '    and    a.jubtgubn in (''1'',''2'',''4'') ' +
              '  order by a.meddept, a.jubtgubn desc, jubtime, a.rcpdate, a.rcphmm ');

      ParamByName('v_fromdate').Value := v_fromdate;
      ParamByName('v_todate').Value := v_todate;
      ParamByName('v_meddept').Value := v_meddept;
      ParamByName('v_meddr').Value := v_meddr;
     // ParamByName('v_status').Value := v_status;
      
//      ParamByName('v_medyn').Value := v_medyn;
//      ParamByName('v_spcdryn').Value := v_spcdryn;
      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          a_patno    := VarArrayCreate([0, Result-1], varVariant);
          b_patname  := VarArrayCreate([0, Result-1], varVariant);
          b_sex      := VarArrayCreate([0, Result-1], varVariant);
          birthdate  := VarArrayCreate([0, Result-1], varVariant);
          yearcnt    := VarArrayCreate([0, Result-1], varVariant);
          monthcnt   := VarArrayCreate([0, Result-1], varVariant);
          firstyn    := VarArrayCreate([0, Result-1], varVariant);
          a_medyn    := VarArrayCreate([0, Result-1], varVariant);
          erdate     := VarArrayCreate([0, Result-1], varVariant);
          meddatetime:= VarArrayCreate([0, Result-1], varVariant);
          jubtime    := VarArrayCreate([0, Result-1], varVariant);
          a_patsec   := VarArrayCreate([0, Result-1], varVariant);
          a_meddept  := VarArrayCreate([0, Result-1], varVariant);
          c_deptname := VarArrayCreate([0, Result-1], varVariant);
          d_hname    := VarArrayCreate([0, Result-1], varVariant);
          a_spcdryn  := VarArrayCreate([0, Result-1], varVariant);
          rsvyn      := VarArrayCreate([0, Result-1], varVariant);
          cstyn      := VarArrayCreate([0, Result-1], varVariant);
          telno      := VarArrayCreate([0, Result-1], varVariant);
          telno2     := VarArrayCreate([0, Result-1], varVariant);
          gyojung_no := VarArrayCreate([0, Result-1], varVariant);
          pattype    := VarArrayCreate([0, Result-1], varVariant);
          custcd     := VarArrayCreate([0, Result-1], varVariant);
          calltime   := VarArrayCreate([0, Result-1], varVariant);
          status     := VarArrayCreate([0, Result-1], varVariant);
          bookremark := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              a_patno    [i] := Fields[0].AsString;
              b_patname  [i] := Fields[1].AsString;
              b_sex      [i] := Fields[2].AsString;
              birthdate  [i] := Fields[3].AsString;
              yearcnt    [i] := Fields[4].AsString;
              monthcnt   [i] := Fields[5].AsString;
              firstyn    [i] := Fields[6].AsString;
              a_medyn    [i] := Fields[7].AsString;
              erdate     [i] := Fields[8].AsString;
              meddatetime[i] := Fields[9].AsString;
              jubtime    [i] := Fields[10].AsString;
              a_patsec   [i] := Fields[11].AsString;
              a_meddept  [i] := Fields[12].AsString;
              c_deptname [i] := Fields[13].AsString;
              d_hname    [i] := Fields[14].AsString;
              a_spcdryn  [i] := Fields[15].AsString;
              rsvyn      [i] := Fields[16].AsString;
              cstyn      [i] := Fields[17].AsString;
              telno      [i] := Fields[18].AsString;
              telno2     [i] := Fields[19].AsString;
              gyojung_no [i] := Fields[20].AsString;
              pattype    [i] := Fields[21].AsString;
              custcd     [i] := Fields[22].AsString;
              calltime   [i] := Fields[23].AsString;
              status     [i] := Fields[24].AsString;
              bookremark [i] := Fields[25].AsString;

              next;
            end;
        end;
      except
      on E: EDBEngineError do begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_mdofpato_s01(v_patno : String;
                              v_meddept : String): LongInt;
var
   SQLString, v_fromdate, v_todate: String;
begin
     v_fromdate := Copy(MyGetNowdate, 1, 10) + ' 00:00:01';
     v_todate   := Copy(MyGetNowdate, 1, 10) + ' 23:59:59';

     with DM.Query1 do begin
          Close;
          try
             SQL.Clear;
             {
             SQLString := ' select *  '+
                          ' from apotdept  '+
                          ' where patno = :v_patno  '+
                          '   and meddeptpt = :v_meddept  '+
                          '   and ( meddate >= :v_fromdate ' +
                          '         and meddate <= :v_todate ) ' +
                          '   and rejtyn is null ';
             }


             //-----------------------------------------------------------------------------------
             //타과의뢰조회에서 연구용은 제외시키려면 이 부분을 활성화 하고 위에것은 remark한다
             //-----------------------------------------------------------------------------------
             SQLString := 'select a.patno '
                        + 'from apotdept a, apoejubt b '
                        + 'where a.patno = :v_patno '
                        + '  and a.meddeptpt = :v_meddept '
                        + '  and ( a.meddate >= :v_fromdate and a.meddate <= :v_todate ) '
                        + '  and a.rejtyn is null '
                        + '  and a.patno = b.patno '
                        + '  and a.editdate = b.meddate '
                        + '  and a.seq = b.serial '
                        + '  and (IsNull(b.rejtyn, ''N'') = ''N'' or b.rejtyn = '''') '
                        + '  and (b.pattype <> ''51'' or IsNull(custcd, ''N'') = ''N'') ';
      
             SQL.Add( SQLString );
             ParamByName('v_patno').Value    := v_patno;
             ParamByName('v_meddept').Value  := v_meddept;
             ParamByName('v_fromdate').Value := v_fromdate;
             ParamByName('v_todate').Value   := v_todate;

             try
                open;
                Fetchall;
                Result := RecordCount;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;

function mdo_dta_mdofmain_s31(
  v_patno : String;
  v_meddate : String;
  v_meddept : String;
	var a_patsec  : Variant;
  var a_jubtgubn : Variant ): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(' select a.patsec, a.jubtgubn                                     ' +
              '   from apoejubt a, apiplist b                                   ' +
              '  where a.patno = :v_patno                                       ' +
              '    and a.meddate = :v_meddate                                   ' +
              '    and a.meddept = :v_meddept                                   ' +
              '    and a.rejtyn is null                                         ' +
              '    and a.admdate is null                                        ' +
              '    and a.patsec <> ''C''                                        ' +
              '    and a.jubtgubn = ''2''                                       ' +
              '    and a.patno = b.patno                                        ' +
              '    and a.meddate >= b.admdate                                   ' +
              '    and b.dschdate = convert(datetime, ''29991231'')             ' +
              '    and isnull(b.rejtyn, ''N'') = ''N''                          '
              );

      ParamByName('v_patno').Value := v_patno;
      ParamByName('v_meddate').Value := v_meddate;
      ParamByName('v_meddept').Value := v_meddept;

      try
        open;
        fetchall;
        Result := RecordCount;

        if Result > 0 then
        begin
            a_patsec   := VarArrayCreate([0, Result-1], varVariant);
            a_jubtgubn := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              a_patsec   [i] := Fields[0].AsString;
              a_jubtgubn [i] := Fields[1].AsString;

              next;
            end;
        end;
      except
        on E: EDBEngineError do
        begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_mdofpatd_s12(i_hosptype: string;
                              var meddept: Variant;
	                            var deptname: Variant): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(  ' select  distinct meddept, deptname   ' +
                '   from  codeptmt                     ' +
                '  where  medtype in (''A'',''O'')     ' +
                '    and  useyn = ''Y''                ' +
                '    and  meddept <= ''30'' ' +
                '    and  hosptype = :i_hosptype ' +
                '  order  by meddept '
              );
      try
         ParamByName('i_hosptype').AsString := i_hosptype;

        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          meddept   := VarArrayCreate([0, Result-1], varVariant);
          deptname  := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              meddept   [i] := Fields[0].AsString;
              deptname  [i] := Fields[1].AsString;
              next;
            end;
        end;
      except
        on E: EDBEngineError do
        begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_opinion(v_sugacode: String;
	var outvars_0: Variant;
	var outvars_1: Variant;
	var outvars_2: Variant): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(  ' select isnull(opinion,''N'') outvars_0,    ' +
                '        isnull(emcyn,''N'') outvars_1,      ' +
                '        isnull(radread,''N'') outvars_2     ' +
                '  from  mdxsugat                            ' +
                ' where  sugacode = :v_sugacode              '
              );
      ParamByName('v_sugacode').Value := v_sugacode;
      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          outvars_0   := VarArrayCreate([0, Result-1], varVariant);
          outvars_1   := VarArrayCreate([0, Result-1], varVariant);
          outvars_2   := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              outvars_0   [i] := Fields[0].AsString;
              outvars_1   [i] := Fields[1].AsString;
              outvars_2   [i] := Fields[2].AsString;
              next;
            end;
        end;
      except
        on E: EDBEngineError do
        begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_apoejubt_s001(i_patno,
                               i_meddate_cond,
                               i_meddept : string;
	                             var va_patno,
	                                 va_patname,
	                                 va_meddate,
                                   va_meddept,
	                                 va_meddr,
	                                 va_pattype,
	                                 va_pattypnm,
	                                 va_typecd,
                                   va_typecdnm,
	                                 va_fstmedty,
                                   va_fstmedtynm,
	                                 va_rcpyn,
	                                 va_medyn,
	                                 va_patsec,
	                                 va_sex,
	                                 va_birthdate,
	                                 va_deptname,
	                                 va_hname,
	                                 va_spcdryn,
	                                 va_nightype,
	                                 va_custcd,
	                                 va_unioncd,
                                   va_exceptcd,
                                   va_jubtgubn,
                                   va_dccode,
                                   va_status,
                                   va_addfeeyn,
                                   va_nochcd: Variant ): LongInt;
var
	 i: Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear;
             SQL.Add(' select  a.patno, ' +
                     '         b.patname, ' +
                     '         a.meddate, ' +
                     '         a.meddept, ' +
                     '         a.meddr, ' +
                     '         a.pattype, ' +
                     '         e.pattypnm, ' +
                     '         a.typecd, ' +
                     '         f.typecdnm, ' + 
                     '         a.fstmedty, ' +
                     '         g.codename, ' +
                     '         a.rcpyn, ' +
                     '         a.medyn, ' +
                     '         a.patsec, ' +
                     '         b.sex, ' +
                     '         convert(char(8), b.birthday, 112) birthdate, ' +
                     '         c.deptname, ' +
                     '         d.hname, ' +
                     '         a.spcdryn, ' +
                     '         a.nightype, ' +
                     '         a.custcd, ' +
                     '         a.unioncd ,' +
                     '         a.exceptcd, ' +
                     '         a.jubtgubn, ' +
                     '         a.dccode, ' +
                     '         a.status, ' +
                     '         a.addfeeyn, ' +
                     '         a.nochcd ' +
                     ' from  apoejubt a, appatbat b, codeptmt c , cousermt d, catypemt e, cabojomt f, cocodemt g ' +
                     ' where a.patno = :i_patno ' +
                         i_meddate_cond + 
//                     '   and a.meddept = :i_meddept ' +
                     '   and isnull(rtrim(a.rejtyn), ''N'') = ''N'' ' +
                     '   and a.admdate is null ' +
                     '   and b.patno = a.patno ' +
                     '   and c.meddept = a.meddept ' +
                     '   and c.hosptype = d.hosptype ' +
                     '   and d.userid = a.meddr ' +
                     '   and e.pattype = a.pattype ' +
                     '   and a.typecd = f.typecd ' +
                     '   and a.fstmedty *= g.commcode ' +
                     '   and g.codegubn = ''001'' ' +                           //001 is 초재진구분
                     ' order by meddate desc ');

             ParamByName('i_patno').Value := i_patno;
//             ParamByName('i_meddept').Value := i_meddept;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_patno     := VarArrayCreate([0, Result-1], varVariant);
                   va_patname   := VarArrayCreate([0, Result-1], varVariant);
                   va_meddate   := VarArrayCreate([0, Result-1], varVariant);
                   va_meddept   := VarArrayCreate([0, Result-1], varVariant);
                   va_meddr     := VarArrayCreate([0, Result-1], varVariant);
                   va_pattype   := VarArrayCreate([0, Result-1], varVariant);
                   va_pattypnm  := VarArrayCreate([0, Result-1], varVariant);
                   va_typecd    := VarArrayCreate([0, Result-1], varVariant);
                   va_typecdnm  := VarArrayCreate([0, Result-1], varVariant);
                   va_fstmedty  := VarArrayCreate([0, Result-1], varVariant);
                   va_fstmedtynm:= VarArrayCreate([0, Result-1], varVariant);
                   va_rcpyn     := VarArrayCreate([0, Result-1], varVariant);
                   va_medyn     := VarArrayCreate([0, Result-1], varVariant);
                   va_patsec    := VarArrayCreate([0, Result-1], varVariant);
                   va_sex       := VarArrayCreate([0, Result-1], varVariant);
                   va_birthdate := VarArrayCreate([0, Result-1], varVariant);
                   va_deptname  := VarArrayCreate([0, Result-1], varVariant);
                   va_hname     := VarArrayCreate([0, Result-1], varVariant);
                   va_spcdryn   := VarArrayCreate([0, Result-1], varVariant);
                   va_nightype  := VarArrayCreate([0, Result-1], varVariant);
                   va_custcd    := VarArrayCreate([0, Result-1], varVariant);
                   va_unioncd   := VarArrayCreate([0, Result-1], varVariant);
                   va_exceptcd  := VarArrayCreate([0, Result-1], varVariant);
                   va_jubtgubn  := VarArrayCreate([0, Result-1], varVariant);
                   va_dccode    := VarArrayCreate([0, Result-1], varVariant);
                   va_status    := VarArrayCreate([0, Result-1], varVariant);
                   va_addfeeyn  := VarArrayCreate([0, Result-1], varVariant);
                   va_nochcd    := VarArrayCreate([0, Result-1], varVariant);
                   
                   for i := 0 to Result - 1  do begin

                       va_patno     [i] := Fields[0].AsString;
                       va_patname   [i] := Fields[1].AsString;
                       va_meddate   [i] := Fields[2].AsString;
                       va_meddept   [i] := Fields[3].AsString;
                       va_meddr     [i] := Fields[4].AsString;
                       va_pattype   [i] := Fields[5].AsString;
                       va_pattypnm  [i] := Fields[6].AsString;
                       va_typecd    [i] := Fields[7].AsString;
                       va_typecdnm  [i] := Fields[8].AsString;
                       va_fstmedty  [i] := Fields[9].AsString;
                       va_fstmedtynm[i] := Fields[10].AsString;
                       va_rcpyn     [i] := Fields[11].AsString;
                       va_medyn     [i] := Fields[12].AsString;
                       va_patsec    [i] := Fields[13].AsString;
                       va_sex       [i] := Fields[14].AsString;
                       va_birthdate [i] := Fields[15].AsString;
                       va_deptname  [i] := Fields[16].AsString;
                       va_hname     [i] := Fields[17].AsString;
                       va_spcdryn   [i] := Fields[18].AsString;
                       va_nightype  [i] := Fields[19].AsString;
                       va_custcd    [i] := Fields[20].AsString;
                       va_unioncd   [i] := Fields[21].AsString;
                       va_exceptcd  [i] := Fields[22].AsString;
                       va_jubtgubn  [i] := Fields[23].AsString;
                       va_dccode    [i] := Fields[24].AsString;
                       va_status    [i] := Fields[25].AsString;
                       va_addfeeyn  [i] := Fields[26].AsString;
                       va_nochcd    [i] := Fields[27].AsString;

                       Next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;

function mdo_dta_apoejubt_s002(v_patno: String;
	v_meddate: String;
	var meddate: Variant): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;
      SQL.Add(  ' select  convert(char(10), meddate, 111) meddate '+
                '   from  apoejubt '+
                '  where  patno = :v_patno ' +                                                
                '    and  meddate < convert(datetime, :v_meddate) '+
                '    and  rejtyn is null  '+
                '  order  by meddate desc,serial desc  '
              );
      ParamByName('v_patno').Value := v_patno;
      ParamByName('v_meddate').Value := v_meddate;

      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          meddate   := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              meddate   [i] := Fields[0].AsString;
              
              next;
            end;
        end;
      except
        on E: EDBEngineError do begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_mdofmain_s28(
  v_meddept   : String;
  v_condition : String;
  var va_meddr : Variant;
  var va_hname : Variant ): LongInt;
var
	i : Integer;
begin
  with DM.Query1 do begin
    Close;
    try
      SQL.Clear;

      SQL.Add('select b.userid, b.hname         '+
              '  from cousermt b    '+
              ' where b.meddept = isnull(rtrim(:v_meddept), b.meddept) '+
              '   and b.groupw = ''DO'' ' +
              '   and b.hosptype = ''D0'' ' +
              '   and b.yyyymmdd > getdate()    '+
              v_condition +
              ' order by convert(numeric, isnull(convert(char, b.seq1), ''99'')), b.hname '
              );

      
      {
      SQL.Add('select a.userid, b.hname         '+
              '  from apotuser a, cousermt b    '+
              ' where a.meddept = isnull(rtrim(:v_meddept), a.meddept) '+
              '   and a.userid = b.userid       '+
              '   and b.groupw = ''DO''         '+
              '   and b.yyyymmdd > getdate()    '+
              v_condition +
              ' order by convert(numeric, isnull(convert(char, a.sort), ''99'')), b.hname '
              );
      }
      ParamByName('v_meddept').Value := v_meddept;
      try
        open;
        Result := RecordCount;

        if Result > 0 then
        begin
          va_meddr    := VarArrayCreate([0, Result-1], varVariant);
          va_hname    := VarArrayCreate([0, Result-1], varVariant);

            for i := 0 to Result-1  do
            begin
              va_meddr   [i] := Fields[0].AsString;
              va_hname   [i] := Fields[1].AsString;
              next;
            end;
        end;

      except
        on E: EDBEngineError do
        begin
           msg_error := E.Message;
           Result := -1;
        end;
      end;
		finally
			Close;
		end;
	end;
end;

function mdo_dta_sugagrp(v_sugacode : String;
                         var temp_grp : string;
                         var temp_icdt : string;
                         var temp_dent : string;
                         var temp_ordyn : string;
                         var temp_unitqty : string ) : LongInt;
begin
     with DM.Query1 do begin
		      Close;
		      try
			       SQL.Clear();
             SQL.Add(' select isnull(sugagrp,''NUL''), '+
                     '        isnull(icdtcode,''NUL''), '+
                     '        case dentyn '+
                     '             when ''Y'' then ''31'' '+
                     '             else ''00'' '+
                     '        end, '+
                     '        isnull(ordyn,''N''), '+
                     '        isnull(unitqty,1) '+
                     ' from  mdxsugat '+
                     ' where  sugacode = ''' + v_sugacode  + ''' ');

             try
				        Open;
                Result := RecordCount;

                if Result > 0 then begin
                   temp_grp      := Fields[0].AsString;
                   temp_icdt     := Fields[1].AsString;
                   temp_dent     := Fields[2].AsString;
                   temp_ordyn    := Fields[3].AsString;
                   temp_unitqty  := Fields[4].AsString;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;

function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue : String) : String;
var
   SQLString: string;
begin
     SQLString := ' select ' + ArgReField +
                  ' from ' + ArgTableName +
                  ' where ' + ArgFieldName + ' = :FIELDVALUE ';
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add(SQLString);
             ParamByName('FIELDVALUE').AsString := ArgFieldValue;
             try
                Open;
                Result := FieldByName(ArgReField).AsString;
                SQL.Clear;
                Close;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

function mdo_dta_cousermt(i_userid: string;
                          var v_hname,
                              v_groupw,
                              v_groupb,
                              v_licencno: string): Integer;
begin
     with DM.Query1 do begin
		      Close;
		      try
			       SQL.Clear();
             SQL.Add('select hname, groupw, groupb, licencno from cousermt '
                   + 'where userid = :i_userid');

             ParamByName('i_userid').Value := i_userid;
             
             try
				        Open;
                Result := RecordCount;

                if Result > 0 then begin
                   v_hname    := Fields[0].AsString;
                   v_groupw   := Fields[1].AsString;
                   v_groupb   := Fields[2].AsString;
                   v_licencno := Fields[3].AsString;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;

function mdo_dta_acsugamt_s090123_001(i_sugacode,
                                      i_orddate: string;
                                      var va_ordyn,
                                          va_instat1,
                                          va_instat2,
                                          va_instat3,
                                          va_instat4,
                                          va_instat5: Variant): Integer;
var
	 i: Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear;
             SQL.Add('select b.ordyn, '
                   + '       a.insuinty, '
                   + '       a.inaiinty, '
                   + '       a.induinty, '
                   + '       a.intrinty, '
                   + '       a.ingninty '
                   + 'from acsugamt a, mdxsugat b '
                   + 'where a.sugacode = :i_sugacode '
                   + '  and a.fromdate <= convert(datetime, :i_orddate) '
                   + '  and a.todate >= convert(datetime, :i_orddate) '
                   + '  and a.sugacode = b.sugacode ');

             ParamByName('i_sugacode').Value := i_sugacode;
             ParamByName('i_orddate').Value := i_orddate;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_ordyn   := VarArrayCreate([0, Result-1], varVariant);
                   va_instat1 := VarArrayCreate([0, Result-1], varVariant);
                   va_instat2 := VarArrayCreate([0, Result-1], varVariant);
                   va_instat3 := VarArrayCreate([0, Result-1], varVariant);
                   va_instat4 := VarArrayCreate([0, Result-1], varVariant);
                   va_instat5 := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin
                       va_ordyn  [i] := Fields[0].AsString;
                       va_instat1[i] := Fields[1].AsString;
                       va_instat2[i] := Fields[2].AsString;
                       va_instat3[i] := Fields[3].AsString;
                       va_instat4[i] := Fields[4].AsString;
                       va_instat5[i] := Fields[5].AsString;

                       next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;

function mdo_dta_sddrugmt_s090123_002(i_sugacode: string;
                                      var va_prescription_in_yn,
                                          va_prescription_out_yn: Variant): Integer;
var
	 i: Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear;
             SQL.Add('select isnull(prescription_in_yn, ''N''), '
                   + '       isnull(prescription_out_yn, ''N'') '
                   + 'from sddgcdmt '
                   + 'where drugcode = :i_sugacode ');

             ParamByName('i_sugacode').Value := i_sugacode;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_prescription_in_yn  := VarArrayCreate([0, Result-1], varVariant);
                   va_prescription_out_yn := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin
                       va_prescription_in_yn [i] := Fields[0].AsString;
                       va_prescription_out_yn[i] := Fields[1].AsString;

                       next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;

function mdo_dta_cousermt_s090807_003(i_hosptype: string;
                                      var va_meddr,
                                          va_meddrnm: Variant): Integer;
var
	 i: Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear;
             SQL.Add('select userid, hname '
                   + 'from cousermt '
                   + 'where groupw = ''DO'' '
                   + '  and hosptype = :i_hosptype '
                   + '  and yyyymmdd >= convert(date, getdate()) '
                   + 'order by seq1, seq2, seq3, seq4 ');

             ParamByName('i_hosptype').AsString := i_hosptype;
              
             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_meddr  := VarArrayCreate([0, Result-1], varVariant);
                   va_meddrnm := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin
                       va_meddr  [i] := Fields[0].AsString;
                       va_meddrnm[i] := Fields[1].AsString;

                       next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
			           Close;
          end;
     end;
end;

function mdo_dta_mdoordrt_qry_090820_004(i_patno,
                                         i_meddate,
                                         i_meddept,
                                         i_orddate: string;
                                         var va_ordserial,
                                             va_ordtext,
                                             va_remark,
                                             va_ynhpdept,
                                             va_freeyn,
                                             va_dccode: Variant): Integer;
var
   i : Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add('select a.ordserial, a.ordtext, a.remark, a.ynhpdept, b.ynhpname, a.freeyn, a.dccode, c.codename '
                   + 'from mdoordrt a, cayhgnmt b, cadccdmt c '
                   + 'where a.patno = :i_patno '
                   + '  and a.meddate = convert(datetime, :i_meddate) '
                   + '  and a.meddept = :i_meddept '
                   + '  and a.orddate = convert(datetime, :i_orddate) '
                   + '  and a.dccode *= c.dccode '
                   + '  and a.ynhpdept *= b.ynhpdept '
                   + 'order by a.ordserial ');

             ParamByName('i_patno').Value := i_patno;
             ParamByName('i_meddate').Value := i_meddate;
             ParamByName('i_meddept').Value := i_meddept;
             ParamByName('i_orddate').Value := i_orddate;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin

                   va_ordserial := VarArrayCreate([0, Result-1], varVariant);
                   va_ordtext   := VarArrayCreate([0, Result-1], varVariant);
                   va_remark    := VarArrayCreate([0, Result-1], varVariant);
                   va_ynhpdept  := VarArrayCreate([0, Result-1], varVariant);
                   va_freeyn    := VarArrayCreate([0, Result-1], varVariant);
                   va_dccode    := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin

                       va_ordserial[i] := Fields[0].AsString;
                       va_ordtext  [i] := Fields[1].AsString;
                       va_remark   [i] := Fields[2].AsString;
                       va_ynhpdept [i] := Trim(Fields[3].AsString + ' ' + Fields[4].AsString);
                       va_freeyn   [i] := Fields[5].AsString;
                       va_dccode   [i] := Trim(Fields[6].AsString + ' ' + Fields[7].AsString);

                       Next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

function mdo_dta_sddmetht_qry_090825_005(i_dgijtype,
                                         i_count1: string;
                                         var va_methodcd,
                                             va_methodnm: Variant): Integer;
var
   i : Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add('select methodcd, convert(varchar(60), envtxt1 + '' '' + envtxt2) methodnm '
                   + 'from sddmetht '
                   + 'where dgijtype = :i_dgijtype '
                   + '  and count1 = convert(numeric, :i_count1) '
                   + 'order by methodcd ');

             ParamByName('i_dgijtype').Value := i_dgijtype;
             ParamByName('i_count1').Value := i_count1;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin

                   va_methodcd := VarArrayCreate([0, Result-1], varVariant);
                   va_methodnm := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin

                       va_methodcd[i] := Fields[0].AsString;
                       va_methodnm[i] := Fields[1].AsString;

                       Next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

function mdo_dta_mdobookt_qry_091102_006(i_rsvdr,
                                         i_bookdate,
                                         i_jubsuyn: string;
                                         var va_hname,
                                             va_bookdate,
                                             va_patno,
                                             va_patname,
                                             va_birthday,
                                             va_gender,
                                             va_meddate,
                                             va_jubsuyn,
                                             va_medyn,
                                             va_rcpyn,
                                             va_caretime,
                                             va_bookno,
                                             va_bookmemo: Variant): Integer;
var
   i : Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add('select b.hname, '
                   + '       a.bookdate, '
                   + '       a.patno, '
                   + '       a.patname, '
                   + '       a.birthday, '
                   + '       a.gender, '
                   + '       a.meddate, '
                   + '       a.jubsuyn, '
                   + '       a.medyn, '
                   + '       a.rcpyn, '
                   + '       a.caretime, '
                   + '       a.bookno, '
                   + '       a.bookmemo '
                   + 'from mdobookt a, cousermt b '
                   + 'where a.bookdate >= convert(datetime, :i_fromdate) '
                   + '  and a.bookdate <= convert(datetime, :i_todate) '
                   + '  and a.rsvdr = isnull(rtrim(:i_rsvdr), a.rsvdr) '
                   + '  and isnull(rtrim(a.jubsuyn), ''N'') = isnull(rtrim(:i_jubsuyn), isnull(rtrim(a.jubsuyn), ''N'')) '
                   + '  and a.rsvdr = b.userid '
                   + 'order by a.bookdate ');

             ParamByName('i_fromdate').Value := i_bookdate + ' 00:00:00';
             ParamByName('i_todate').Value   := i_bookdate + ' 23:59:59';
             ParamByName('i_rsvdr').Value    := i_rsvdr;
             ParamByName('i_jubsuyn').Value  := i_jubsuyn;

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_hname    := VarArrayCreate([0, Result-1], varVariant);
                   va_bookdate := VarArrayCreate([0, Result-1], varVariant);
                   va_patno    := VarArrayCreate([0, Result-1], varVariant);
                   va_patname  := VarArrayCreate([0, Result-1], varVariant);
                   va_birthday := VarArrayCreate([0, Result-1], varVariant);
                   va_gender   := VarArrayCreate([0, Result-1], varVariant);
                   va_meddate  := VarArrayCreate([0, Result-1], varVariant);
                   va_jubsuyn  := VarArrayCreate([0, Result-1], varVariant);
                   va_medyn    := VarArrayCreate([0, Result-1], varVariant);
                   va_rcpyn    := VarArrayCreate([0, Result-1], varVariant);
                   va_caretime := VarArrayCreate([0, Result-1], varVariant);
                   va_bookno   := VarArrayCreate([0, Result-1], varVariant);
                   va_bookmemo := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin
                       va_hname   [i] := Fields[0].AsString;
                       va_bookdate[i] := Fields[1].AsString;
                       va_patno   [i] := Fields[2].AsString;
                       va_patname [i] := Fields[3].AsString;
                       va_birthday[i] := Fields[4].AsString;
                       va_gender  [i] := Fields[5].AsString;
                       va_meddate [i] := Fields[6].AsString;
                       va_jubsuyn [i] := Fields[7].AsString;
                       va_medyn   [i] := Fields[8].AsString;
                       va_rcpyn   [i] := Fields[9].AsString;
                       va_caretime[i] := Fields[10].AsString;
                       va_bookno  [i] := Fields[11].AsString;
                       va_bookmemo[i] := Fields[12].AsString;

                       Next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

function MygetNowdate : String;
begin
     with DM.Query1 do
     begin
         Sql.Clear();
         Sql.Add(' select convert(char(10), getdate(), 111) +'' ''+ convert(char(8), getdate(), 108) sysdate ');
         try
             try
                 Open();
                 result := Fields[0].AsString;

             except on E: EDBEngineError do begin
                 msg_error := E.Message;
             end;
             end;
         finally
             Close();
         end;
     end;
end;

function mdo_dta_cayhgnmt_qry_100111_007(var va_ynhpdept,
                                             va_ynhpdeptnm: Variant): Integer;
var
   i : Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add('select ynhpdept, ynhpname '
                   + 'from cayhgnmt '
                   + 'order by ynhpdept ');

             try
                Open;
                Result := RecordCount;

                if Result > 0 then begin
                   va_ynhpdept   := VarArrayCreate([0, Result-1], varVariant);
                   va_ynhpdeptnm := VarArrayCreate([0, Result-1], varVariant);

                   for i := 0 to Result-1  do begin
                       va_ynhpdept  [i] := Fields[0].AsString;
                       va_ynhpdeptnm[i] := Fields[1].AsString;

                       Next;
                   end;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := -1;
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

end.
