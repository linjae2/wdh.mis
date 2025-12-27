unit odet3020; {Delphi 2.0}

interface

uses SysUtils, Classes,Messages, Dialogs, variants;

type
  PTable   = ^Table;
  Table    = record
    tag       : array [0..99] of Char;
    content   : PChar;
    size      : Longint;
    previous  : PTable;
    beginning : PTable;
    endd      : PTable;
  end;

  PSmallint = ^Smallint;
  PInteger  = ^Integer;
  PLongint  = ^Longint;
  PSingle   = ^Single;
  PDouble   = ^Double;
  PPChar    = ^ PChar;

  const
    DCE_NOERROR = 0;

(******************************************************************************)
(*                        Interface to ODET30.DLL                             *)
(******************************************************************************)

function dce_malloc(size: Longint): Pointer; stdcall;
function parse_args(var argc: Integer; argv: PChar; var ode_file: PChar):
                    Integer; stdcall;
function dce_setenv(env_file, login, pword: PChar): Integer; stdcall;
function dce_close_env: Integer; stdcall;
procedure dce_release; stdcall;
function dce_error(msg: PChar): Integer; stdcall;
function dce_errstr: PChar; stdcall;
procedure dce_seterr(errnum: Integer; msg: PChar); stdcall;
procedure dce_set_exit; stdcall;
function dce_should_exit: Integer; stdcall;
procedure dce_log_str(msg: PChar); stdcall;
function dce_err_is_fatal: Integer; stdcall;
function dce_server_is_ded: Integer; stdcall;
procedure dce_unknown_func(func: PChar; table: PTable; socket: Integer); stdcall;
function dce_set_account(name, pword: PChar): Integer; stdcall;
function dce_errnum: Integer; stdcall;
function dce_ignore_input(mode: Integer): Integer; stdcall;
function dce_submit(server, func: PChar; socket: Integer): PTable; stdcall;
function dce_findserver(server: PChar): Integer; stdcall;
function dce_init_server(env_file, server: PChar): Integer; stdcall;
function dce_waitfor_call(socket: Integer; func: PChar): PTable; stdcall;
function dce_retsocket: Integer; stdcall;
procedure dce_spawn(socket, argc: Integer; var argv: array of PChar;
                    env_file, server: PChar); stdcall;
function dce_servername(server: PChar): PChar; stdcall;
function dce_get_len(dce_table: PTable): Integer; stdcall;
function dce_get_width(dce_table: PTable): Integer; stdcall;
function dce_get_rows(dce_table: PTable): Integer; stdcall;
function dce_element_add(dce_table: PTable; element: PChar): PTable; stdcall;
function dce_send_array(num: Integer; data: PChar; dce_table: PTable): Integer; stdcall;
function dce_element_get(dce_table : PTable; str1, str2: PChar; num: Longint):
                         Longint; stdcall;
function dce_table_find(dce_table: PTable; data: PChar): PTable; stdcall;
procedure dce_table_destroy(dce_table: PTable); stdcall;
function dce_table_push(socket: Longint; s1, s2: PChar; n1: Longint): Integer; stdcall;
function dce_table_pop(dce_table: PTable; s1, s2: PChar; n1: Longint): Integer; stdcall;
procedure dce_push_char(socket: Longint; tag: PChar; letter: Char); stdcall;
procedure dce_push_short(socket: Longint; s1: PChar; num: Smallint); stdcall;
procedure dce_push_int(socket: Longint; s1: PChar; num: Integer); stdcall;
procedure dce_push_long(socket: Longint; s1: PChar; num: Longint); stdcall;
procedure dce_push_float(socket: Integer; tag: PChar; num: Single); stdcall;
procedure dce_push_double(socket: Integer; tag: PChar; num: Double); stdcall;
function dce_pop_char(dce_table: PTable; s1: PChar): Char; stdcall;
function dce_pop_short(dce_table: PTable; s1: PChar): Smallint; stdcall;
function dce_pop_int(dce_table: PTable; s1: PChar): Integer; stdcall;
function dce_pop_long(dce_table: PTable; s1: PChar): Longint; stdcall;
function dce_pop_float(dce_table: PTable; tag: PChar): Single; stdcall;
function dce_pop_double(dce_table: PTable; tag: PChar): Double; stdcall;
procedure dce_push_char_str(socket: Integer; tag: PChar; data: String;
                            len: Longint); stdcall;
procedure dce_push_short_str(socket: Integer; tag: PChar; data: Pointer; rows :
                             Longint); stdcall;
procedure dce_push_int_str(socket: Integer; tag: PChar; data: Pointer;
                           rows : Longint); stdcall;
procedure dce_push_long_str(socket: Integer; tag: PChar; data: Pointer;
                            rows : Longint); stdcall;
procedure dce_push_float_str(socket: Integer; tag: PChar; data: Pointer;
                             rows : Longint); stdcall;
procedure dce_push_double_str(socket: Integer; tag: PChar; data: Pointer;
                              rows : Longint); stdcall;
procedure dce_push_void_str(socket: Integer; tag: PChar; data: Pointer;
                            len: Longint); stdcall;
procedure dce_pop_char_str(dce_table: PTable; tag: PChar; data: String;
                           len: Longint); stdcall;
procedure dce_pop_short_str(dce_table: PTable; tag: PChar;
                            data: Pointer; rows : Longint); stdcall;
procedure dce_pop_int_str(dce_table: PTable; tag: PChar;
                          data: Pointer; rows : Longint); stdcall;
procedure dce_pop_long_str(dce_table: PTable; tag: PChar;
                           data: Pointer; rows : Longint); stdcall;
procedure dce_pop_float_str(dce_table: PTable; tag: PChar;
                            data: Pointer; rows : Longint); stdcall;
procedure dce_pop_double_str(dce_table: PTable; tag: PChar;
                             data: Pointer; rows : Longint); stdcall;
procedure dce_pop_void_str(dce_table: PTable; tag: PChar;
                           data: Pointer; len: Longint); stdcall;
procedure dce_push_char_Dstr(socket: Integer; tag: PChar; data: String;
                             len: Longint); stdcall;
procedure dce_push_void_Dstr(socket: Integer; tag: PChar;
                             data: Pointer; len: Longint); stdcall;
function dce_pop_void_Dstr(dce_table: PTable; tag: PChar): Pointer; stdcall;
procedure dce_push_char_Nstr(socket: Integer; tag: PChar; data: String); stdcall;
function dce_send(socket: Integer; func : PChar): Integer; stdcall;
function dce_recv_conf(socket: Integer): Integer; stdcall;
function dce_close_socket(socket: Integer): Integer; stdcall;

(******************************************************************************)
(*                        Dedicated Server Functions                          *)
(*****************************************************************************)
procedure dce_dedDisconnect(aServName: PChar); stdcall;
function dce_isDedicated(aServName: PChar): Integer; stdcall;

(******************************************************************************)
(*                      Version compatibility function                        *)
(******************************************************************************)
procedure dce_version(s1: PChar); stdcall;
procedure dce_checkver(major, minor: Integer); stdcall;

(******************************************************************************)
(*    Interface to language support functions.  Implemented in this unit.     *)
(******************************************************************************)
procedure dce_push_short_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
procedure dce_push_long_Dstr(socket: Integer; tag: PChar;  data: Variant; rows: Longint);
procedure dce_push_float_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
procedure dce_push_double_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
procedure dce_push_int_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
procedure dce_pop_char_Dstr(dce_table: PTable; tag: PChar; var data: String;
                            var len: Longint);
procedure dce_pop_short_Dstr(dce_table: PTable; tag: PChar; var data: Variant;
                             var rows: Longint);
procedure dce_pop_int_Dstr(dce_table: PTable; tag: PChar; var data: Variant;
                           var rows: Longint);
procedure dce_pop_long_Dstr(dce_table: PTable; tag: PChar; var data: Variant;
                            var rows: Longint);
procedure dce_pop_float_Dstr(dce_table: PTable; tag: PChar; var data: Variant;
                             var rows: Longint);
procedure dce_pop_double_Dstr(dce_table: PTable; tag: PChar; var data: Variant;
                              var rows: Longint);
procedure dce_pop_char_Nstr(dce_table: PTable; tag: PChar; var data: String);
procedure dce_push_char_arr(socket: Integer; tag: PChar;
                            data: Variant; rows, cols: Longint);
procedure dce_pop_char_arr(dce_table: PTable; tag: PChar; var data: Variant;
                           rows, cols: Longint);
procedure dce_push_char_Darr(socket: Integer; tag: PChar; data: Variant; rows, cols: Longint);
procedure dce_pop_char_Darr(dce_table: PTable; tag: PChar; var data: Variant;
                            var rows, cols: Longint);
function dce_push_Narr(socket: Integer; tag: PChar; data: Variant): Integer;
function dce_pop_Narr(dce_table: PTable; tag: PChar; var data: Variant): Integer;

(******************************************************************************)
(*                             Implementation                                 *)
(******************************************************************************)

implementation

(******************************************************************************)
(*                    functions imported from ODET30.DLL                      *)
(******************************************************************************)

function dce_malloc; external 'ODET30.DLL';
function parse_args; external 'ODET30.DLL';
function dce_setenv; external 'ODET30.DLL';
function dce_close_env; external 'ODET30.DLL';
procedure dce_checkver; external 'ODET30.DLL';
procedure dce_version; external 'ODET30.DLL';
procedure dce_release; external 'ODET30.DLL';
function dce_error; external 'ODET30.DLL';
function dce_errstr; external 'ODET30.DLL';
procedure dce_seterr; external 'ODET30.DLL';
procedure dce_set_exit; external 'ODET30.DLL';
function dce_should_exit; external 'ODET30.DLL';
function dce_err_is_fatal; external 'ODET30.DLL';
function dce_server_is_ded; external 'ODET30.DLL';
procedure dce_unknown_func; external 'ODET30.DLL';
function dce_set_account; external 'ODET30.DLL';
function dce_errnum; external 'ODET30.DLL';
procedure dce_log_str; external 'ODET30.DLL';
function dce_ignore_input; external 'ODET30.DLL';
procedure dce_dedDisconnect; external 'ODET30.DLL';
function dce_isDedicated; external 'ODET30.DLL';
function dce_findserver; external 'ODET30.DLL';
function dce_init_server; external 'ODET30.DLL';
function dce_waitfor_call; external 'ODET30.DLL';
function dce_retsocket; external 'ODET30.DLL';
procedure dce_spawn; external 'ODET30.DLL';
function dce_servername; external 'ODET30.DLL';
function dce_get_len; external 'ODET30.DLL';
function dce_get_width; external 'ODET30.DLL';
function dce_get_rows; external 'ODET30.DLL';
function dce_element_add; external 'ODET30.DLL';
function dce_send_array; external 'ODET30.DLL';
function dce_element_get; external 'ODET30.DLL';
function dce_table_find; external 'ODET30.DLL';
procedure dce_table_destroy; external 'ODET30.DLL';
function dce_submit; external 'ODET30.DLL';
function dce_table_push; external 'ODET30.DLL';
function dce_table_pop; external 'ODET30.DLL';
procedure dce_push_char; external 'ODET30.DLL';
procedure dce_push_short; external 'ODET30.DLL';
procedure dce_push_int; external 'ODET30.DLL';
procedure dce_push_long; external 'ODET30.DLL';
procedure dce_push_float; external 'ODET30.DLL';
procedure dce_push_double; external 'ODET30.DLL';
function dce_pop_char; external 'ODET30.DLL';
function dce_pop_short; external 'ODET30.DLL';
function dce_pop_int; external 'ODET30.DLL';
function dce_pop_long; external 'ODET30.DLL';
function dce_pop_float; external 'ODET30.DLL';
function dce_pop_double; external 'ODET30.DLL';
procedure dce_push_char_str; external 'ODET30.DLL';
procedure dce_push_short_str; external 'ODET30.DLL';
procedure dce_push_int_str; external 'ODET30.DLL';
procedure dce_push_long_str; external 'ODET30.DLL';
procedure dce_push_float_str; external 'ODET30.DLL';
procedure dce_push_double_str; external 'ODET30.DLL';
procedure dce_push_void_str; external 'ODET30.DLL' name 'dce_table_push';
procedure dce_pop_char_str; external 'ODET30.DLL';
procedure dce_pop_short_str; external 'ODET30.DLL';
procedure dce_pop_int_str; external 'ODET30.DLL';
procedure dce_pop_long_str; external 'ODET30.DLL';
procedure dce_pop_float_str; external 'ODET30.DLL';
procedure dce_pop_double_str; external 'ODET30.DLL';
procedure dce_pop_void_str; external 'ODET30.DLL' name 'dce_table_pop';
procedure dce_push_char_Dstr; external 'ODET30.DLL' name 'dce_push_char_str';
procedure dce_push_void_Dstr; external 'ODET30.DLL' name 'dce_table_push';
function dce_pop_void_Dstr; external 'ODET30.DLL' name 'dce_pop_Dvoid';
procedure dce_push_char_Nstr; external 'ODET30.DLL';
function dce_send; external 'ODET30.DLL';
function dce_recv_conf; external 'ODET30.DLL';
function dce_close_socket; external 'ODET30.DLL';

(******************************************************************************)
(*                    Implementation of Local Functions                       *)
(******************************************************************************)

function dce_iserror: Integer;
var
  errmsg : array[0..249] of Char;
begin
  dce_iserror := dce_error(errmsg)
end; {function dce_iserror}

procedure push_variant_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
var
  ptr : PTable;
  counter, size, maxarr, rv, width : Integer;
  strrows, strsize, strtemp : String;
  thedata : String;
  valSmallint : Smallint;
  valLongint  : Longint;
  valInteger  : Integer;
  valSingle   : Single;
  valDouble   : Double;
begin
  if (dce_iserror() <> 0) then Exit;

  ptr := Nil;
  counter := VarArrayLowBound(data,1);
  size := VarArrayHighBound(data,1) - counter + 1;

  if (size < rows) then begin Str(rows,strrows);
    Str(size,strsize);
    thedata := '<OEC DEL ERROR>  dce_variant_Dstr <';
    thedata := thedata + tag;
    thedata := thedata + '> bad rowsize:  expected at least <';
    thedata := thedata + PChar(strrows);
    thedata := thedata + '> got <';
    thedata := thedata + PChar(strsize);
    thedata := thedata + '>';
    dce_log_str(PChar(thedata));
    dce_seterr(34,'push_variant_Dstr');
    Exit;
  end else
    maxarr := counter + rows;

  while (counter < maxarr) do begin
    case varType(data[counter]) and varTypeMask of
      varOLEStr   : begin
        thedata := data[counter];
      end;
      varSmallint : begin
        valSmallint := data[counter];
        Str(valSmallint:1,thedata);
      end;
      varInteger  : begin
        valInteger := data[counter];
        Str(valInteger:1,thedata);
      end;
      varSingle   : begin
        valSingle := data[counter];
        Str(valSingle,thedata);
      end;
      varDouble   : begin
        valDouble := data[counter];
        Str(valDouble,thedata);
      end;
    end; {case}

    ptr := dce_element_add(ptr, PChar(thedata));
    counter := counter + 1;
  end; {while}

  rv := dce_send_array(socket, tag, ptr);
end; {procedure push_variant_Dstr()}

procedure pop_variant_Dstr(dce_table: PTable; tag: PChar; var data: Variant; var rows: Longint);
var
  ptr : PTable;
  counter, size, maxarr, idx, rv, width : Integer;
  strrows, strsize, strtemp : String;
  thedata : String;
  valSmallint : Smallint;
  valLongint  : Longint;
  valInteger  : Integer;
  valSingle   : Single;
  valDouble   : Double;
begin
  if (dce_iserror() <> 0) then exit;

  ptr := dce_table_find(dce_table, tag);
  width := dce_get_width(ptr);
  if (ptr <> Nil) then begin
    size := dce_get_rows(ptr);

    if (size <> rows) then begin
      Str(rows,strrows);
      Str(size,strsize);
      thedata := '<OEC DEL ERROR>  dce_pop_int_Dstr <';
      thedata := thedata + tag;
      thedata := thedata + '> wrong rowsize:  expected <';
      thedata := thedata + PChar(strrows);
      thedata := thedata + '> got <';
      thedata := thedata + PChar(strsize);
      thedata := thedata + '>';
      dce_log_str(PChar(thedata));
      dce_seterr(34,'dce_pop_int_Dstr');
      Exit;
    end else begin
      VarArrayRedim(data,rows);
      counter := VarArrayLowBound(data,1);
      idx := 0;

      while (counter < size) do begin
        thedata := StringOfChar(#0,width);
        if width = 0 then idx := idx + 1
                     else idx := dce_element_get(ptr, tag, PChar(thedata), idx);
        if tag = thedata then
          if (idx = 0) then Exit;

        case varType(data) and varTypeMask of
          varOLEStr : begin
            strtemp := VarToStr(thedata);
            data[counter] := trim(strtemp);
          end;
          varSmallint : begin
            Val(thedata,valSmallint,rv);
            data[counter] := valSmallint;
          end;
          varInteger  : begin
            Val(thedata,valInteger,rv);
            data[counter] := valInteger;
          end;
          varSingle   : begin
            Val(thedata,valSingle,rv);
            data[counter] := valSingle;
          end;
          varDouble   : begin
            Val(thedata,valDouble,rv);
            data[counter] := valDouble;
          end;
        end; {case}

        counter := counter + 1;
      end; {while}
    end; {if}
  end; {if}
end; {local function pop_variant_Dstr()}


(******************************************************************************)
(*                    Implementation of Public Functions                      *)
(******************************************************************************)

procedure dce_push_short_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
begin
  push_variant_Dstr(socket, tag, data, rows);
end; {procedure dce_push_short_Dstr}

procedure dce_push_int_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
begin
  push_variant_Dstr(socket, tag, data, rows);
end; {procedure dce_push_int_Dstr}

procedure dce_push_long_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
begin
  push_variant_Dstr(socket, tag, data, rows);
end; {procedure dce_push_long_Dstr}

procedure dce_push_float_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
begin
  push_variant_Dstr(socket, tag, data, rows);
end; {procedure dce_push_float_Dstr}

procedure dce_push_double_Dstr(socket: Integer; tag: PChar; data: Variant; rows: Longint);
begin
  push_variant_Dstr(socket, tag, data, rows);
end; {procedure dce_push_double_Dstr}

procedure dce_pop_char_Dstr(dce_table: PTable; tag: PChar; var data: String; var len: Longint);
var
  nptr    : PTable;
  tempstr : PChar;
begin
  nptr := dce_table_find(dce_table, tag);

  if (nptr <> nil) then begin
    len := dce_get_len(nptr);
    if (len > 0) then begin
      SetLength(data,len-1);
      dce_pop_char_str(dce_table, tag, data, len);
    end; {if}
  end; {if}
end; {procedure dce_pop_char_Dstr}

procedure dce_pop_short_Dstr(dce_table: PTable; tag: PChar;
                             var data: Variant; var rows: Longint);
begin
  data := VarArrayCreate([0, 0], varSmallint);
  pop_variant_Dstr(dce_table,tag,data,rows);
end; {procedure dce_pop_short_DStr}

procedure dce_pop_int_Dstr(dce_table: PTable; tag: PChar;
                           var data: Variant; var rows: Longint);
begin
  data := VarArrayCreate([0, 0], varInteger);
  pop_variant_Dstr(dce_table,tag,data,rows);
end; {procedure dce_pop_int_Dstr}

procedure dce_pop_long_Dstr(dce_table: PTable; tag: PChar;
                            var data: Variant; var rows: Longint);
begin
  data := VarArrayCreate([0, 0], varInteger);
  pop_variant_Dstr(dce_table,tag,data,rows);
end; {procedure dce_pop_long_Dstr}

procedure dce_pop_float_Dstr(dce_table: PTable; tag: PChar;
                             var data: Variant; var rows: Longint);
begin
  data := VarArrayCreate([0, 0], varSingle);
  pop_variant_Dstr(dce_table,tag,data,rows);
end; {procedure dce_pop_float_Dstr}

procedure dce_pop_double_Dstr(dce_table: PTable; tag: PChar;
                              var data: Variant; var rows: Longint);
begin
  data := VarArrayCreate([0, 0], varDouble);
  pop_variant_Dstr(dce_table,tag,data,rows);
end; {procedure dce_pop_double_Dstr}

procedure dce_pop_char_Nstr(dce_table: PTable; tag: PChar; var data: String);
var
  len : Longint;
begin
  dce_pop_char_Dstr(dce_table, tag, data, len);
end; {procedure dce_pop_char_NStr}

procedure dce_push_char_arr(socket: Integer; tag: PChar; data: Variant;
                            rows, cols: Longint);
begin
  push_variant_Dstr(socket, tag, data, rows);
end; {procedure dce_push_char_arr}

procedure dce_pop_char_arr(dce_table: PTable; tag: PChar; var data: Variant;
                           rows, cols: Longint);
begin
  data := VarArrayCreate([0, 0], varOLEStr);
  pop_variant_Dstr(dce_table,tag,data,rows);
end; {procedure dce_pop_char_arr}

procedure dce_push_char_Darr(socket: Integer; tag: PChar; data: Variant;
                             rows, cols: Longint);
begin
  push_variant_Dstr(socket, tag, data, rows);
end; {procedure dce_push_char_Darr}

procedure dce_pop_char_Darr(dce_table: PTable; tag: PChar; var data: Variant;
                            var rows, cols: Longint);
begin
  data := VarArrayCreate([0, 0], varOLEStr);
  pop_variant_Dstr(dce_table,tag,data,rows);
end; {procedure dce_pop_char_Darr}

function dce_push_Narr(socket: Integer; tag: PChar; data: Variant): Integer;
var
  rows : Longint;
begin
  rows := VarArrayHighBound(data, 1) + 1;
  push_variant_Dstr(socket, tag, data, rows);
end; {function dce_push_Narr}

function dce_pop_Narr(dce_table: PTable; tag: PChar; var data: Variant): Integer;
var
  nptr    : PTable;
  rows    : Longint;
begin
  data := VarArrayCreate([0, 0], varOLEStr);
  nptr := dce_table_find(dce_table, tag);

  if (nptr <> nil) then begin
    rows := dce_get_rows(nptr);
    pop_variant_Dstr(dce_table,tag,data,rows);
  end;{if}

end; {function dce_pop_Narr}

end.

