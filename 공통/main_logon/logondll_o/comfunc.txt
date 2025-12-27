unit ComFunc;

interface

uses
   SysUtils, Messages, Classes, Controls, Windows, Dialogs;

function IsError : Boolean;
function IsRpcError : Boolean;
function SetPCSystemTime(tDati: TDateTime): Boolean;
//NT에서 넘겨받는 dateformat이 (mm-dd-yy hh:nnAM/PM) 한정되있어서 pc용으로 바꾸는 function
function NT_DateConv(in_date : String): String;

var res : Longint;
    rv : integer;
    msg: array[0..200] of char;

implementation

//uses odet3020;

function IsError : Boolean;
begin
   {
   if dce_errnum <> 0 then
   begin
      rv := dce_error(msg);
      ShowMessage(msg);
      result := True;
      exit;
   end;
   }

   if res < 0 then
   begin
      ShowMessage('sql_error = ' + inttostr(res));
      result := True;
      exit;
   end;

   result := False;
end;

function IsRpcError : Boolean;
begin
   {
   if dce_errnum <> 0 then
   begin
      rv := dce_error(msg);
      ShowMessage(msg);
      result := True;
      exit;
   end;
   }

   if res <> 0 then
   begin
      ShowMessage('Return Code = ' + inttostr(res));
      result := True;
      exit;
   end;

   result := False;
end;

function SetPCSystemTime(tDati: TDateTime): Boolean;
var
   tSetDati: TDateTime;
   vDatiBias: Variant;
   tTZI: TTimeZoneInformation;
   tST: TSystemTime;
begin
   GetTimeZoneInformation(tTZI);
   vDatiBias := tTZI.Bias / 1440;
   tSetDati := tDati + vDatiBias;
   with tST do
   begin
        wYear := StrToInt(FormatDateTime('yyyy', tSetDati));
        wMonth := StrToInt(FormatDateTime('mm', tSetDati));
        wDay := StrToInt(FormatDateTime('dd', tSetDati));
        wHour := StrToInt(FormatDateTime('hh', tSetDati));
        wMinute := StrToInt(FormatDateTime('nn', tSetDati));
        wSecond := StrToInt(FormatDateTime('ss', tSetDati));
        wMilliseconds := 0;
   end;
   SetPCSystemTime := SetSystemTime(tST);
end;

function NT_DateConv(in_date : String): String;
var
   v_year, v_month, v_day, v_hour, v_minute : String;
begin
   //in_date : mm-dd-yy hh:nnAM/PM
   v_year  := copy(in_date,7,2);
   v_month := copy(in_date,1,2);
   v_day   := copy(in_date,4,2);
   v_hour  := copy(in_date,10,2);
   v_minute:= copy(in_date,13,2);

   if StrtoInt(v_year)<= 50 then
      v_year := InttoStr(StrtoInt(v_year)+2000)
   else
      v_year := InttoStr(StrtoInt(v_year)+1900);

   if UpperCase(copy(in_date,15,2)) = 'PM' then
   begin
      if v_hour = '12' then
         v_hour := '12'
      else
         v_hour := InttoStr(StrtoInt(v_hour)+12);
   end
   else
   begin
      if v_hour = '12' then
         v_hour := '00';
   end;

   //out_date : yyyy-mm-dd hh24:nn
   Result := v_year+'-'+v_month+'-'+v_day;//+' '+v_hour+':'+v_minute;
end;

end.
