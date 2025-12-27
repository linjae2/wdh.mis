unit UOcsLib;

interface

uses Grids, BaseGrid, AdvGrid, AdvCGrid, SysUtils, DBTables, Dialogs, Controls,
     Variants, Classes, UResources, DateUtils, Menus, Forms;

function GetClassTypeName2(i_classtype: string): string;

function IsSpecialCarePatient(i_patno: string): Boolean;

function IsUnInsuranceDept(i_deptcode: string): Boolean;

function GetLineCount(i_data: string): Integer;

function IsTestServer: Boolean;

function FillLSpace(i_data: string; i_len: Integer): string;

function GetCareTimeToStr(i_caretime: Integer): string;
function GetCareTimeToHanStr(i_caretime: Integer): string;

function RemoveComma(i_money: string): Integer;

function GetClassTypeName(i_classtype: string): string;

procedure AddMonth(var i_date: TOcsDate; i_add: Integer);

function GetMonthName(i_month: Word): string;
function GetDayName(i_day: TDate): string;

procedure ParserDateTime(var i_date: TOcsDate);
procedure MixupDate(var i_date: TOcsDate);

function GetPatno(i_patno: string): string;
function RemovePatno(i_patno: string): string;
function GetSPatno(i_patno: string): string;

function getNowdate : String;
function getNowdatetime : TDateTime;
function Calc_Age(i_birthdate:String):String;
function Calc_Age2(i_birthdate:String):String;
function Calc_Age3(i_birthdate:String):String;
function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;
function GetOnlyDate(i_datetime: string): string;

function NullToDefault(i_data, i_default: string): string; overload;
function NullToDefault(i_data, i_default: Double): Double; overload;
function NullToDefault(i_data, i_default: Integer): Integer; overload;

function NullToZero(i_data: string): string;
function NullToOne(i_data: string): string;
function ZeroToOne(i_data: string): string;
function NullAndZeroToOne(i_data: string): string;
function NullDate(i_date: string): string;

//function StrToIntDefNull(i_data: string): Variant;
function StrToFloatDefNull(i_data: string): Variant;

function GetInstatCode(i_data: string): string;            overload;
function GetInstatCode(i_data, i_inout: string): string;   overload;
function GetInstatName(i_data: string): string;
function GetInstatFullName(i_data: string): string;

procedure grid_clear(i_grid: TAdvColumnGrid); overload;
procedure grid_clear(i_grid: TStringGrid); overload;

function IsEmptyRow(i_grid: TAdvColumnGrid; ARow: Integer): Boolean;

procedure SQLError(i_message: string);

function Com_GetMeddept(var va_meddept, va_deptname: Variant): Integer;
function Com_GetMeddr(i_workdept: string; var va_userid, va_hname: Variant): Integer;
function Com_GetMeddrAll(i_workdept: string; var va_userid, va_hname: Variant): Integer;
function Com_Get_Doctor_All(i_userid, i_hname: TStrings): Integer;
function Com_Get_Doctor_Team(i_workdept: string; i_userid, i_hname: TStrings): Integer;

function Com_Mdocodet(i_userid, i_codetype: string; var va_codename: Variant): Integer;

function GetLastDay(i_date: TDate): Word; overload;
function GetLastDay(i_date: string): Word; overload;

function IndexToTime(i_index: Word): string;

procedure MyMessageBox(i_msgdlgtype: TMsgDlgType; i_title, i_msg1: string; i_autoclose: Boolean);
procedure MessageBox(i_msgdlgtype: TMsgDlgType; i_title, i_msg1: string; i_autoclose: Boolean);

function RemoveDateMask(i_date: string): string;
function AddDateMask(i_date: string): string;

function EmptyDateMask(i_date: string): Boolean;

procedure begin_work;
procedure commit_work;
procedure abort_work;

function Get_Sugagrp_Name(i_sugagrp: string): string;
function Get_SetItem_Name(i_setcode: string): string;
function Get_SetItem_Code(i_setname: string): string;
function SugaGrpToSetItm(i_sugagrp: string): string;

function Get_Sugrgrp_SetName(i_sugagrp: string): string;

procedure EnableAllMenuItem(i_popmenu: TPopupMenu; i_enable: Boolean);

function CheckIn(i_patno,
                 i_meddate,
                 i_meddept,
                 i_meddr,
                 i_userid,
                 i_stat: string): string;

function CheckOut(i_patno,
                  i_meddate,
                  i_meddept,
                  i_meddr: string): string;

function CheckOutFORCE(i_patno: string): string;

function ConvInstat_ItoO(i_instat: string): string;
function ConvInstat_OtoI(i_instat: string): string;

function GetMethodnm(i_methodcd: string): string;
function GetDefaultMethodcd(i_drugcode: string): string;

function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue: string): string;

function GoBookMark(i_grid: TAdvColumnGrid; i_bookmark: string; aKey: array of Integer): Integer;

function GetJinstatNm(i_jinstat: string): string;

function FunCeil(I_Number: Real): Integer;

function GetHeader(i_classtype: string): string;

function GetStatusName(i_status: string): string;

procedure SetStatus(i_patno, i_meddate, i_status: string); overload;

procedure SetStatus(i_patno, i_meddate, i_status: string; b_showmsg: Boolean); overload;

function IsDisabledCharge(i_pattype, i_typecd: string): Boolean;

function GetPatientName(i_patno: string): string;

//------------------------------------------------------------------------------

implementation

uses UDm, uMessage;

function GetOnlyDate(i_datetime: string): string;
begin
     result := Copy(i_datetime,1,10);
end;

function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;
begin
     if i_condition then
        result := iv_true
     else
         result := iv_false;
end;

function getNowdate : String;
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

function getNowdatetime : TDateTime;
begin
     with DM.Query1 do begin
          Sql.Clear();
          Sql.Add(' select  getdate() sysdate');
          try
             try
                Open();
                result := Fields[0].AsDateTime;

             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := Now;
                    end;
             end;
         finally
                Close;
         end;
     end;
end;

function Calc_Age(i_birthdate:String):String;
var
   Year,Month :Integer;
   v_Year,v_Month,v_Day: Word;
   i_Year,i_Month,i_Day,s_Year,s_Month,s_Day: integer;
   // 99.01.01 DecodeDate에서 Month가 13값이 들어옴(EncodeDate에서 에러발생)
   // 신생아의경우(1달미만) 수정

   t_Year,t_Month,t_Day, temp : string;
begin
     DecodeDate(getNowdatetime, v_Year,v_Month, v_Day);

     t_Year := Copy(i_birthdate,1,4);
     i_Year  := StrToInt(t_Year);

     t_Month := Copy(i_birthdate,5,2);
     i_Month := StrToInt(t_Month);

     t_Day   := Copy(i_birthdate,7,2);
     i_Day   := StrToInt(t_Day);

     Year := v_Year - i_Year;

     if ( i_Month > v_Month ) or
        ( ( i_Month = v_Month ) and ( i_Day > v_Day ) ) then
     begin
         Dec(Year);
         v_Month := v_Month + 12 ;
     end;

     if i_Day <= v_Day then Month := v_Month - i_Month
     else                   Month := v_Month - i_Month - 1 ;

     Result := Format('%2s%-2s%2s%-4s', [IntToStr(Year),'년',IntToStr(Month),'개월']);

     if ( Year = 0 ) and ( Month = 0 ) then
     begin
          temp := Formatdatetime('yyyymmdd', getNowdatetime);
          t_Year := Copy(temp,1,4);
          s_Year  := StrToInt(t_Year);

          t_Month := Copy(temp,5,2);
          s_Month := StrToInt(t_Month);

          t_Day   := Copy(temp,7,2);
          s_Day   := StrToInt(t_Day);

          Result := Format('%10s', [IntToStr( Trunc(EncodeDate(s_Year,s_Month,s_Day)) -Trunc(EncodeDate(i_Year,i_Month,i_Day)) ) + '일']);
     end;
end;

function Calc_Age2(i_birthdate:String):String;
var
   Year,Month :Integer;
   v_Year,v_Month,v_Day: Word;
   i_Year,i_Month,i_Day,s_Year,s_Month,s_Day: integer;

   t_Year,t_Month,t_Day, temp : string;
begin
     DecodeDate(getNowdatetime, v_Year,v_Month, v_Day);

     t_Year := Copy(i_birthdate,1,4);
     i_Year  := StrToInt(t_Year);

     t_Month := Copy(i_birthdate,5,2);
     i_Month := StrToInt(t_Month);

     t_Day   := Copy(i_birthdate,7,2);
     i_Day   := StrToInt(t_Day);

     Year := v_Year - i_Year;

     if ( i_Month > v_Month ) or
        ( ( i_Month = v_Month ) and ( i_Day > v_Day ) ) then
     begin
         Dec(Year);
         v_Month := v_Month + 12 ;
     end;

     if i_Day <= v_Day then Month := v_Month - i_Month
     else                   Month := v_Month - i_Month - 1 ;

     Result := Format('%2s%-2s%2s%', [IntToStr(Year),'세',IntToStr(Month)]);

     if ( Year = 0 ) and ( Month = 0 ) then
     begin
          temp := Formatdatetime('yyyymmdd', getNowdatetime);
          t_Year := Copy(temp,1,4);
          s_Year  := StrToInt(t_Year);

          t_Month := Copy(temp,5,2);
          s_Month := StrToInt(t_Month);

          t_Day   := Copy(temp,7,2);
          s_Day   := StrToInt(t_Day);

          Result := Format('%10s', [IntToStr( Trunc(EncodeDate(s_Year,s_Month,s_Day)) -Trunc(EncodeDate(i_Year,i_Month,i_Day)) ) + '일']);
     end;
end;

function Calc_Age3(i_birthdate:String):String;
var
   Year,Month :Integer;
   v_Year,v_Month,v_Day: Word;
   i_Year,i_Month,i_Day,s_Year,s_Month,s_Day: integer;

   t_Year,t_Month,t_Day, temp : string;
begin
     DecodeDate(getNowdatetime, v_Year,v_Month, v_Day);

     t_Year := Copy(i_birthdate,1,4);
     i_Year  := StrToInt(t_Year);

     t_Month := Copy(i_birthdate,5,2);
     i_Month := StrToInt(t_Month);

     t_Day   := Copy(i_birthdate,7,2);
     i_Day   := StrToInt(t_Day);

     Year := v_Year - i_Year;

     if ( i_Month > v_Month ) or
        ( ( i_Month = v_Month ) and ( i_Day > v_Day ) ) then
     begin
         Dec(Year);
         v_Month := v_Month + 12 ;
     end;

     if i_Day <= v_Day then Month := v_Month - i_Month
     else                   Month := v_Month - i_Month - 1;

     Result := Format('%2s%-2s%', [IntToStr(Year),'세']);

     if ( Year = 0 ) and ( Month <> 0) then begin
        Result := Format('%2s%', [IntToStr(Month),'개월']);
        Exit;
     end;

     if ( Year = 0 ) and ( Month = 0 ) then
     begin
          temp := Formatdatetime('yyyymmdd', getNowdatetime);
          t_Year := Copy(temp,1,4);
          s_Year  := StrToInt(t_Year);

          t_Month := Copy(temp,5,2);
          s_Month := StrToInt(t_Month);

          t_Day   := Copy(temp,7,2);
          s_Day   := StrToInt(t_Day);

          Result := Format('%10s', [IntToStr( Trunc(EncodeDate(s_Year,s_Month,s_Day)) -Trunc(EncodeDate(i_Year,i_Month,i_Day)) ) + '일']);
     end;
end;

function NullToZero(i_data: string): string;
begin
     result := NullToDefault(i_data, '0');
end;

function NullToOne(i_data: string): string;
begin
     result := NullToDefault(i_data, '1');
end;

function ZeroToOne(i_data: string): string;
begin
     if i_data = '0' then
        result := '1'
     else
         result := i_data;
end;

function NullAndZeroToOne(i_data: string): string;
begin
     result := ZeroToOne(NullToZero(i_data));
end;

function NullToDefault(i_data, i_default: string): string;
begin
     if Trim(i_data) = '' then
        result := i_default
     else
         result := i_data;
end;

function NullToDefault(i_data, i_default: Double): Double;
begin
     if i_data = 0 then
        result := i_default
     else
         result := i_data;
end;

function NullToDefault(i_data, i_default: Integer): Integer;
begin
     if i_data = 0 then
        result := i_default
     else
         result := i_data;
end;

function GetInstatCode(i_data: string): string;
begin
     if i_data = '급여' then
        result := '1'
     else if i_data = '보험100' then
          result := '2'
     else if i_data = '비급여' then
          result := '3'
     else if i_data = '원외급여' then
          result := '4'
     else if i_data = '원외비급여' then
          result := '5'
     else if i_data = '원외보험100' then
          result := '6'
     else
         result := '1';
end;

function GetInstatCode(i_data, i_inout: string): string;
begin
     if i_inout = '원외' then
        i_data := i_data + i_inout;

     result := GetInstatCode(i_data);
end;

function CheckIn(i_patno,
                 i_meddate,
                 i_meddept,
                 i_meddr,
                 i_userid,
                 i_stat: string): string;
  function GetCheckInStat(i_stat: string): string;
  begin
       if i_stat = 'M' then Result := '진료'
       else if i_stat = 'R' then Result := '수납'
       else if i_stat = 'A' then Result := '청구'
       else if i_stat = 'X' then Result := '다른'
       else Result := '';
  end;
begin
     with DM.Query1 do begin
          Active := False;
          SQL.Clear;
          SQL.Add('select a.userid, b.hname, a.stat, a.ipad, a.intime '
                + 'from apoconct a, cousermt b '
                + 'where a.patno = :i_patno '
                + '  and a.meddate = convert(datetime, :i_meddate) '
                + '  and a.userid = b.userid ');

          ParamByName('i_patno').AsString   := i_patno;
          ParamByName('i_meddate').AsString := i_meddate;

          try try
              Active := True;

              if RecordCount > 0 then begin
                 Result := Fields[2].AsString;
                 MessageBox(mtWarning, Fields[1].AsString + ' 사용자에 의해 '
                                       + GetCheckInStat(Result) + ' 시스템에서 사용중입니다.',
                                       '사용중인 PC는 ' + Fields[3].AsString + ' 입니다.',
                                       False);
                 Exit;
              end;
          except
                Result := 'X';
                Exit;
          end;
          finally
                 Active := False;
          end;


          SQL.Clear;
          SQL.Add('insert into apoconct ( '
                + '       patno, '
                + '       meddate, '
                + '       meddept, '
                + '       meddr, '
                + '       stat, '
                + '       ipad, '
                + '       intime, '
                + '       userid ) '
                + 'values ( '
                + '       :i_patno, '
                + '       convert(datetime, :i_meddate), '
                + '       :i_meddept, '
                + '       :i_meddr, '
                + '       :i_stat, '
                + '       :i_ipad, '
                + '       getdate(), '
                + '       :i_userid ) ');

          ParamByName('i_patno').AsString   := i_patno;
          ParamByName('i_meddate').AsString := i_meddate;
          ParamByName('i_meddept').AsString := i_meddept;
          ParamByName('i_meddr').AsString   := i_meddr;
          ParamByName('i_stat').AsString    := i_stat;
          ParamByName('i_ipad').AsString    := g_IpAddr;
          ParamByName('i_userid').AsString  := i_userid;

          try
             ExecSQL;

             Result := '';
          except
                Result := 'X';
                Exit;
          end;
     end;
end;

function CheckOut(i_patno,
                  i_meddate,
                  i_meddept,
                  i_meddr: string): string;
begin
     with DM.Query1 do begin
          Active := False;
          SQL.Clear;
          SQL.Add('delete from apoconct '
                + 'where patno = :i_patno '
                + '  and meddate = convert(datetime, :i_meddate) '
                + '  and ipad = :i_ipad ');

          ParamByName('i_patno').AsString   := i_patno;
          ParamByName('i_meddate').AsString := i_meddate;
          ParamByName('i_ipad').AsString    := g_IpAddr;

          try
             ExecSQL;
          except
                Result := 'X';
          end;
     end;

     result := '';
end;

function CheckOutFORCE(i_patno: string): string;
begin
     with DM.Query1 do begin
          Active := False;
          SQL.Clear;
          SQL.Add('delete from apoconct '
                + 'where patno = :i_patno ');

          ParamByName('i_patno').AsString   := i_patno;

          try
             ExecSQL;
          except
                Result := 'X';
          end;
     end;

     result := '';
end;

function GetPatno(i_patno: string): string;
var
   i: Integer;
   s: string;
begin
     s := i_patno;

     for i := 1 to 8 - Length(i_patno) do
         s := '0' + s;

     Result := s;
end;

function GetInstatName(i_data: string): string;
begin
     if (i_data = '1') or (i_data = '4') then
        result := '급여'
     else if (i_data = '2') or (i_data = '6') then
          result := '보험100'

     else if (i_data = '3') or (i_data = '5') then
          result := '비급여'
     else
         result := '급여';
end;

function GetInstatFullName(i_data: string): string;
begin
     if i_data = '1' then
        result := '급여'
        
     else if i_data = '2' then
          result := '보험100'

     else if i_data = '3' then
          result := '비급여'

     else if i_data = '4' then
          result := '원외급여'

     else if i_data = '5' then
          result := '원외비급여'

     else if i_data = '6' then
          result := '원외보험100'

     else
         result := '급여';
end;

function IsEmptyRow(i_grid: TAdvColumnGrid; ARow: Integer): Boolean;
var
   c: Integer;
begin
     Result := True;
     
     for c := i_grid.FixedCols to i_grid.ColCount - 1 do begin
         if i_grid.Cells[c, ARow] <> '' then begin
            Result := False;
            Break;
         end;
     end;
end;

procedure grid_clear(i_grid: TAdvColumnGrid);
begin
     i_grid.ClearNormalCells;
     i_grid.RowCount := 2;
end;

procedure grid_clear(i_grid: TStringGrid);
var
   r, c: Integer;
begin
     for r := i_grid.FixedRows to i_grid.RowCount - 1 do
         for c := 0 to i_grid.ColCount - 1 do
             i_grid.Cells[c, r] := '';

     i_grid.RowCount := 2;
end;

procedure SQLError(i_message: string);
begin
     ShowMessage('SQL Error in ' + i_message);
end;

function Com_GetMeddept(var va_meddept, va_deptname: Variant): Integer;
begin
     with DM.Query1 do begin

          Active := False;
          Sql.Clear;

          Result := 0;
     end;
end;

procedure ParserDateTime(var i_date: TOcsDate);
begin
     i_date.mDate := i_date.mDateTime;
     i_date.mTime := i_date.mDateTime;

     DecodeDate(i_date.mDateTime, i_date.mYear, i_date.mMonth, i_date.mDay);
     DecodeTime(i_date.mDateTime, i_date.mHour, i_date.mMin, i_date.mSec, i_date.mMSec);
end;

function GetMonthName(i_month: Word): string;
begin
     case i_month of
          1: Result := 'January';
          2: Result := 'February';
          3: Result := 'March';
          4: Result := 'April';
          5: Result := 'May';
          6: Result := 'June';
          7: Result := 'July';
          8: Result := 'August';
          9: Result := 'September';
          10: Result := 'October';
          11: Result := 'November';
          12: Result := 'December';
     else
         Result := '***';
     end;
end;

function GetLastDay(i_date: TDate): Word;
var
   nYear, nMonth, nDay: Word;
begin
     DecodeDate(i_date, nYear, nMonth, nDay);

     case nMonth of
          1,3,5,7,8,10,12: Result := 31;
          2: if IsLeapYear(nYear) then
                Result := 29
             else
                 Result := 28;
          4,6,9,11: Result := 30;
     else
         Result := 0;
     end;
end;

function GetLastDay(i_date: string): Word; overload;
var
   nYear, nMonth, nDay: Word;
begin
     DecodeDate(StrToDate(i_date), nYear, nMonth, nDay);

     case nMonth of
          1,3,5,7,8,10,12: Result := 31;
          2: if IsLeapYear(nYear) then
                Result := 29
             else
                 Result := 28;
          4,6,9,11: Result := 30;
     else
         Result := 0;
     end;
end;

function IndexToTime(i_index: Word): string;
begin
     case i_index of
          1: result := '08:30:00';
          2: result := '09:00:00';
          3: result := '09:30:00';
          4: result := '10:00:00';
          5: result := '10:30:00';
          6: result := '11:00:00';
          7: result := '11:30:00';
          8: result := '12:00:00';
          9: result := '12:30:00';
          10: result := '13:00:00';
          11: result := '13:30:00';
          12: result := '14:00:00';
          13: result := '14:30:00';
          14: result := '15:00:00';
          15: result := '15:30:00';
          16: result := '16:00:00';
          17: result := '16:30:00';
          18: result := '17:00:00';
          19: result := '17:30:00';
     else
         result := '00:00:00';
     end;
end;

procedure MyMessageBox(i_msgdlgtype: TMsgDlgType; i_title, i_msg1: string; i_autoclose: Boolean);
begin
     MessageDlg(Trim(i_title + #13 + i_msg1), i_msgdlgtype, [mbOk], 0);
end;

function Com_GetMeddr(i_workdept: string; var va_userid, va_hname: Variant): Integer;
var
   i, Res: Integer;
begin
     with DM.Query1 do begin

          Active := False;
          SQL.Clear;
          SQL.Add('select userid, '
                + '       hname '
                + 'from cousermt '
                + 'where groupw = ''DO'' '      //Delta Oscar : DO
                + '  and hosptype = ''D0'' '    //Delta Zero  : D0
                + '  and convert(char(10), yyyymmdd, 111) >= convert(char(10), getdate(), 111) '
                + '  and workdept = isnull(rtrim(:i_workdept), workdept) '
                + 'order by seq1, seq2, seq3, seq4, hname ');

          ParamByName('i_workdept').AsString := i_workdept;

          try try
              Active := True;

              Res := RecordCount;

              if Res > 0 then begin

                 va_userid := VarArrayCreate([0, Res - 1], VarVariant);
                 va_hname  := VarArrayCreate([0, Res - 1], VarVariant);

                 for i := 0 to Res - 1 do begin
                     va_userid[i] := Fields[0].AsString;
                     va_hname [i] := Fields[1].AsString;

                     Next;
                 end;
              end;

              Result := Res;
          except
                Result := -1;
                Exit;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function Com_GetMeddrAll(i_workdept: string; var va_userid, va_hname: Variant): Integer;
var
   i, Res: Integer;
begin
     with DM.Query1 do begin

          Active := False;
          SQL.Clear;
          SQL.Add('select userid, '
                + '       hname '
                + 'from cousermt '
                + 'where groupw = ''DO'' '      //Delta Oscar : DO
                + '  and hosptype = ''D0'' '    //Delta Zero  : D0
                //+ '  and convert(char(10), yyyymmdd, 111) >= convert(char(10), getdate(), 111) '
                + '  and workdept = isnull(rtrim(:i_workdept), workdept) '
                + 'order by seq1, seq2, seq3, seq4, hname ');

          ParamByName('i_workdept').AsString := i_workdept;

          try try
              Active := True;

              Res := RecordCount;

              if Res > 0 then begin

                 va_userid := VarArrayCreate([0, Res - 1], VarVariant);
                 va_hname  := VarArrayCreate([0, Res - 1], VarVariant);

                 for i := 0 to Res - 1 do begin
                     va_userid[i] := Fields[0].AsString;
                     va_hname [i] := Fields[1].AsString;

                     Next;
                 end;
              end;

              Result := Res;
          except
                Result := -1;
                Exit;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function Com_Get_Doctor_Team(i_workdept: string; i_userid, i_hname: TStrings): Integer;
var
   va_userid, va_hname: Variant;

   rows, i: Integer;
begin
     rows := Com_GetMeddr(i_workdept, va_userid, va_hname);

     i_userid.Clear;
     i_hname.Clear;

     for i := 0 to rows - 1 do begin
         i_userid.Add(va_userid[i]);
         i_hname.Add(va_hname[i]);
     end;

     Result := rows;
end;

function Com_Get_Doctor_All(i_userid, i_hname: TStrings): Integer;
var
   va_userid, va_hname: Variant;

   rows, i: Integer;
begin
     rows := Com_GetMeddr('', va_userid, va_hname);

     i_userid.Clear;
     i_hname.Clear;

     for i := 0 to rows - 1 do begin
         i_userid.Add(va_userid[i]);
         i_hname.Add(va_hname[i]);
     end;

     Result := rows;
end;

function RemoveDateMask(i_date: string): string;
begin
     if Length(i_date) >= 10 then
        Result := Copy(i_date,1,4) + Copy(i_date,6,2) + Copy(i_date,9,2)
     else
         Result := i_date;
end;

function AddDateMask(i_date: string): string;
begin
     if Length(i_date) = 8 then
        Result := Copy(i_date,1,4) + '/' + Copy(i_date,5,2) + '/' + Copy(i_date,7,2)
     else
         Result := i_date;
end;

procedure begin_work;
begin
     DM.Database1.StartTransaction;
end;

procedure commit_work;
begin
     DM.Database1.Commit;
end;

procedure abort_work;
begin
     DM.Database1.Rollback;
end;

function Com_Mdocodet(i_userid, i_codetype: string; var va_codename: Variant): Integer;
var
   i, Res: Integer;
begin
     with DM.Query1 do begin

          Active := False;
          SQL.Clear;
          SQL.Add('select codename '
                + 'from mdocodet '
                + 'where userid = :i_userid '
                + '  and codetype = :i_codetype '
                + 'order by codeseq ');

          try try
              ParamByName('i_userid').AsString := i_userid;
              ParamByName('i_codetype').AsString := i_codetype;
              
              Active := True;

              Res := RecordCount;
              Result := Res;              

              if Res > 0 then begin
                 va_codename := VarArrayCreate([0, Res - 1], VarVariant);

                 for i := 0 to Res - 1 do begin
                     va_codename[i] := Fields[0].AsString;

                     Next;
                 end;
              end;

              Result := Res;
          except
                Result := -1;
                Exit;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function GetDayName(i_day: TDate): string;
begin
     case DayOfWeek(i_day) of
          1: Result := 'Sun';
          2: Result := 'Mon';
          3: Result := 'Tue';
          4: Result := 'Wed';
          5: Result := 'Thu';
          6: Result := 'Fri';
          7: Result := 'Sat';
     else
         Result := '***';
     end;
end;

procedure MixupDate(var i_date: TOcsDate);
begin
     i_date.mDateTime := EncodeDateTime(i_date.mYear, i_date.mMonth, i_date.mDay,
                                        i_date.mHour, i_date.mMin, i_date.mSec, i_date.mMSec);
     i_date.mDate := TDate(i_date.mDateTime);
     i_date.mTime := TTime(i_date.mDateTime);
end;

procedure AddMonth(var i_date: TOcsDate; i_add: Integer);
var
   iMonth: Integer;
begin
     if i_add = 0 then
        Exit;

     iMonth := i_date.mMonth + i_add;

     if i_add > 0 then begin
        if iMonth > 12 then begin
           iMonth := iMonth - 12;
           i_date.mYear  := i_date.mYear + 1;
        end;
     end

     else begin
          if iMonth < 1 then begin
             iMonth := iMonth + 12;
             i_date.mYear  := i_date.mYear - 1;             
          end;
     end;


     if i_date.mDay = 31 then begin
        case iMonth of
             4,6,9,11: begin
                            i_date.mDay := 30;
                       end
        end;
     end;

     if (i_date.mDay >= 29) and (iMonth = 2) then begin
        if IsLeapYear(i_date.mYear) then
           i_date.mDay := 29
        else
            i_date.mDay := 28;
     end;

     i_date.mMonth := iMonth;
     try
        MixupDate(i_date);
     finally
     end;
end;

function EmptyDateMask(i_date: string): Boolean;
begin
     if (i_date = '') or (i_date = '    /  /  ') then
        Result := True
     else
         Result := False;
end;

function NullDate(i_date: string): string;
begin
     if EmptyDateMask(i_date) then
        Result := ''
     else
         Result := i_date;
end;

function Get_Sugagrp_Name(i_sugagrp: string): string;
begin
     if i_sugagrp = 'MA1' then result := '처치/재료'
     else if i_sugagrp = 'DG1' then result := '약'
     else if i_sugagrp = 'IJ1' then result := '주사'
     else if i_sugagrp = 'BR1' then result := '방사선'
     else if i_sugagrp = 'OP1' then result := '수술'
     else if i_sugagrp = 'AN1' then result := '마취'     
     else if i_sugagrp = 'OR1' then result := '수술재료'
     else if (Copy(i_sugagrp, 1, 2) = 'BL') or
             (Copy(i_sugagrp, 1, 2) = 'BN') or
             (Copy(i_sugagrp, 1, 2) = 'BS') then result := '임상검사'
     else if Copy(i_sugagrp, 1, 2) = 'BP' then result := '구강병리'
     else if i_sugagrp = 'WO1' then result := '원무수가'
     else
         result := '기타';
end;

function Get_SetItem_Name(i_setcode: string): string;
begin
     if i_setcode = '10' then result := '약/주사'
     else if i_setcode = '20' then result := '검사'
     else if i_setcode = '30' then result := '수술'
     else if i_setcode = '40' then result := '마취'
     else if i_setcode = '50' then result := '처치/재료'
     else if i_setcode = '60' then result := '방사선'
     else if i_setcode = '70' then result := '상병'
     else if i_setcode = '80' then result := '구강병리'
     else if i_setcode = '90' then result := '원무수가'
     else if i_setcode = '99' then result := '기타'
     else result := '****';
end;

function Get_SetItem_Code(i_setname: string): string;
begin
     if i_setname =      '약/주사'   then result := '10' 
     else if i_setname = '검사'      then result := '20' 
     else if i_setname = '수술'      then result := '30' 
     else if i_setname = '마취'      then result := '40' 
     else if i_setname = '처치/재료' then result := '50' 
     else if i_setname = '방사선'    then result := '60' 
     else if i_setname = '상병'      then result := '70' 
     else if i_setname = '구강병리'  then result := '80' 
     else if i_setname = '원무수가'  then result := '90' 
     else if i_setname = '기타'      then result := '99' 
     else result := '**';
end;

function SugaGrpToSetItm(i_sugagrp: string): string;
begin
     if i_sugagrp = 'MA1' then result := '50'
     else if i_sugagrp = 'DG1' then result := '10'
     else if i_sugagrp = 'IJ1' then result := '10'
     else if i_sugagrp = 'BR1' then result := '60'
     else if i_sugagrp = 'OP1' then result := '30'
     else if i_sugagrp = 'AN1' then result := '40'
     else if i_sugagrp = 'OR1' then result := '50'
     else if (Copy(i_sugagrp, 1, 2) = 'BL') or
             (Copy(i_sugagrp, 1, 2) = 'BN') or
             (Copy(i_sugagrp, 1, 2) = 'BS') then result := '20'
     else if Copy(i_sugagrp, 1, 2) = 'BP' then result := '80'
     else if i_sugagrp = 'WO1' then result := '90'
     else
         result := '99';
end;

function Get_Sugrgrp_SetName(i_sugagrp: string): string;
begin
     result := Get_SetItem_Name(SugaGrpToSetItm(i_sugagrp));
end;

procedure EnableAllMenuItem(i_popmenu: TPopupMenu; i_enable: Boolean);
var
   i: Integer;
begin
     for i := 0 to i_popmenu.Items.Count - 1 do begin
         i_popmenu.Items.Items[i].Enabled := i_enable;
     end;
end;

function ConvInstat_ItoO(i_instat: string): string;
begin
     if i_instat = '1' then
        result := '4'
     else if i_instat = '2' then
          result := '6'
     else if i_instat = '3' then
          result := '5'
     else
         result := i_instat;
end;

function ConvInstat_OtoI(i_instat: string): string;
begin
     if i_instat = '4' then
        result := '1'
     else if i_instat = '5' then
          result := '3'
     else if i_instat = '6' then
          result := '2'
     else
         result := i_instat;
end;

function GetMethodnm(i_methodcd: string): string;
var
    rows: Integer;
begin
     with DM.Query1 do begin

          Active := False;
          SQL.Clear;
          SQL.Add('select convert(varchar(60), envtxt1 + '' '' + envtxt2) methodnm '
                + 'from sddmetht '
                + 'where methodcd = :i_methodcd ');

          try try
              ParamByName('i_methodcd').AsString := i_methodcd;
              
              Active := True;

              rows := RecordCount;

              if rows > 0 then
                 Result := Trim(Fields[0].AsString)
              else
                  Result := '';

          except
                Result := '*';
                Exit;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function GetDefaultMethodcd(i_drugcode: string): string;
var
    rows: Integer;
begin
     with DM.Query1 do begin

          Active := False;
          SQL.Clear;
          SQL.Add('select methodcd '
                + 'from sddgcdmt '
                + 'where drugcode = :i_drugcode ');

          try try
              ParamByName('i_drugcode').AsString := i_drugcode;
              
              Active := True;

              rows := RecordCount;

              if rows > 0 then
                 Result := Fields[0].AsString
              else
                  Result := '';

          except
                Result := '*';
                Exit;
          end;
          finally
                 Active := False;
          end;
     end;
end;

function OneCodeResult(ArgTableName, ArgReField, ArgFieldName, ArgFieldValue: string): string;
var
   SQLString : String;
begin
     SQLString := ' select ' + ArgReField +
                  ' from ' + ArgTableName +
                  ' where ' + ArgFieldName + ' = :FIELDVALUE ';
     Result := '';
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

procedure MessageBox(i_msgdlgtype: TMsgDlgType; i_title, i_msg1: string; i_autoclose: Boolean);
begin
     fMessage := TfMessage.Create(Application);

     try
        case i_msgdlgtype of
             mtWarning    :
               begin
                    fMessage.ImageInformation.Visible := False;
                    fMessage.ImageError.Visible := False;
                    fMessage.ImageWarning.Visible := True;

                    fMessage.PanelMain.FlatColor := $000080FF;
                    fMessage.PanelMain.BorderColor := $000080FF;
               end;

             mtError      :
               begin
                    fMessage.ImageInformation.Visible := False;
                    fMessage.ImageWarning.Visible := False;
                    fMessage.ImageError.Visible := True;

                    fMessage.PanelMain.FlatColor := $007200E3;
                    fMessage.PanelMain.BorderColor := $007200E3;
               end;

             mtInformation:
               begin
                    fMessage.ImageWarning.Visible := False;
                    fMessage.ImageError.Visible := False;
                    fMessage.ImageInformation.Visible := True;

                    fMessage.PanelMain.FlatColor := $00C59E9C;
                    fMessage.PanelMain.BorderColor := $00C59E9C;
               end;
        else
            fMessage.ImageWarning.Visible := False;
            fMessage.ImageError.Visible := False;
            fMessage.ImageInformation.Visible := True;
        end;

        fMessage.MultiLinePanelMSG.Caption := i_title + iif(i_title + i_msg1 <> '', #13, '') + i_msg1;

        fMessage.Timer1.Enabled := i_autoclose;
        //fMessage.ImageClose.Visible := not i_autoclose;
        
        fMessage.ShowModal;
     finally
            fMessage.Release;
     end;
end;

function GoBookMark(i_grid: TAdvColumnGrid; i_bookmark: string; aKey: array of Integer): Integer;
var
   my_bookmark: string;
   i, j, kCnt: Integer;
begin
     result := -1;
     
     kCnt := Length(aKey);

     if i_bookmark = '' then begin
        Result := -1;
        Exit;
     end;

     for i := 1 to i_grid.RowCount - 1 do begin
         my_bookmark := '';
         for j := 0 to kCnt - 1 do begin
             my_bookmark := my_bookmark + i_grid.Cells[aKey[j], i];
         end;

         if i_bookmark = my_bookmark then begin
            i_grid.Row := i;
            Result := i;
            Break;
         end;
     end;
end;

function GetJinstatNm(i_jinstat: string): string;
begin
     if i_jinstat = 'A' then
        result := '예약'
     else if i_jinstat = 'B' then
          result := '접수'
     else if i_jinstat = 'C' then
          result := '실시'
     else if i_jinstat = 'D' then
          result := '완료'
     else if i_jinstat = 'E' then
          result := '보고'
     else
         result := '';
end;

function StrToFloatDefNull(i_data: string): Variant;
begin
     i_data := NullToZero(i_data);

     result := StrToFloatDef(i_data, 0);
end;

function FunCeil(I_Number: Real): Integer;
begin
     if ((I_Number - Trunc(I_Number)) <> 0) then
          result := Trunc(I_Number + 1)
     else
          result := Trunc(I_Number);
end;

function GetHeader(i_classtype: string): string;
begin
     if i_classtype = '행동치료' then
        result := 'A'
     else if i_classtype = '언어치료' then
          result := 'L';
end;

function GetClassTypeName(i_classtype: string): string;
begin
     if i_classtype = 'N' then
        result := ''
     else if i_classtype = 'M' then
          result := '(그현)'
     else if i_classtype = 'G' then
          result := '(그룹)'
     else if i_classtype = 'O' then
          result := '(현장)'
     else if i_classtype = 'C' then
          result := '(상담)'
     else
         result := '';
end;

function RemoveComma(i_money: string): Integer;
var
   i: Integer;
   
   s: string;
begin
     s := '';

     for i := 1 to Length(i_money) do begin
         if i_money[i] = ',' then
            continue
         else
             s := s + i_money[i];
     end;

     Result := StrToIntDef(s, 0);
end;

function GetCareTimeToStr(i_caretime: Integer): string;
begin
     case i_caretime of
          0: result := '15min';
          1: result := '30min';
          2: result := '45min';
          3: result := '1hour';
          4: result := '1h 30m';
          5: result := '2hour';
          6: result := '2h 30m';
          7: result := '3h';
          8: result := '4h';
          9: result := '5h';
          10: result := '6h';
     else
         result := 'over 6h';
     end;
end;

function GetCareTimeToHanStr(i_caretime: Integer): string;
begin
     case i_caretime of
          0: result := '15분';
          1: result := '30분';
          2: result := '45분';
          3: result := '1시간';
          4: result := '1시간 30분';
          5: result := '2시간';
          6: result := '2시간 30분';
          7: result := '3시간';
          8: result := '4시간';
          9: result := '5시간';
          10: result := '6시간';
     else
         result := '6시간초과';
     end;
end;

function FillLSpace(i_data: string; i_len: Integer): string;
var
   i: Integer;
begin
     for i := Length(i_data) to i_len do begin
         i_data := i_data + ' ';
     end;
     i_data := Copy(i_data, 1, i_len);
     result := i_data;
end;

function RemovePatno(i_patno: string): string;
var
   s: string;
   i: Integer;
begin
     s := Copy(i_patno, 1, 1);

     if StrToIntDef(s, -1) = -1 then
        i_patno := Copy(i_patno, 2, Length(i_patno) - 1)
     else
         s := '';

     i := StrToIntDef(i_patno, 0);

     Result := s + IntToStr(i);
end;

function IsTestServer: Boolean;
begin
     if UpperCase(g_ServerName) <> 'JOCS' then
        Result := True
     else
         Result := False;
end;

function GetLineCount(i_data: string): Integer;
var
   nCnt: Integer;
begin
     i_data := Trim(i_data);

     nCnt := 0;
     while Pos(#13, i_data) > 0 do begin
           i_data := StringReplace(i_data, #13, ' ', []);
           i_data := StringReplace(i_data, #10, '', []);

           nCnt := nCnt + 1;

           if nCnt > 100 then
              Break;
     end;

     Result := nCnt + 1;
end;

function GetStatusName(i_status: string): string;
begin
     if i_status = '' then
        Result := '미접수'
     else if i_status = 'A' then
          Result := '접수'
     else if i_status = 'B' then
          Result := '미정의'
     else if i_status = 'C' then
          Result := '호출'
     else if i_status = 'D' then
          Result := '대기'
     else if i_status = 'E' then
          Result := '진료중'
     else if i_status = 'F' then
          Result := '진료완료'
     else if i_status = 'R' then
          Result := '수납완료'
     else
         Result := '상태오류';
end;

function mdo_dta_apoejubt_qry_091208_024(i_patno,
                                         i_meddate: string;
                                         var v_status: string): Integer;
begin
     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add('select status '
                   + 'from apoejubt '
                   + 'where patno = :i_patno '
                   + '  and meddate = convert(datetime, :i_meddate) '
                   + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' ');

             ParamByName('i_patno').AsString   := i_patno;
             ParamByName('i_meddate').AsString := i_meddate;

             try
                Open;
                Result := RecordCount;

                v_status := '';
                if Result > 0 then begin
                   v_status := Fields[0].AsString;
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

function mdo_dta_apoejubt_upd_091208_025(i_patno,
                                         i_meddate,
                                         i_status: string): Integer;
begin
     with DM.Query1 do begin
          try
             SQL.Clear();
             SQL.Add('update apoejubt '
                   + 'set status = :i_status '
                   + 'where patno = :i_patno '
                   + '  and meddate = convert(datetime, :i_meddate) '
                   + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' ');

             ParamByName('i_patno').AsString   := i_patno;
             ParamByName('i_meddate').AsString := i_meddate;
             ParamByName('i_status').AsString := i_status;

             try
                ExecSQL;
                Result := 1;

             except
                   Result := -1;
                   Exit;
             end;
          finally
                 Close;
          end;
    end;
end;

function mdo_dta_mdobookt_upd_100113_026(i_patno,
                                         i_meddate,
                                         i_status: string): Integer;
begin
     with DM.Query1 do begin
          try
             SQL.Clear();
             SQL.Add('update mdobookt '
                   + 'set status = :i_status '
                   + 'where patno = :i_patno '
                   + '  and meddate = convert(datetime, :i_meddate) '
                   + '  and isnull(rtrim(rejtyn), ''N'') = ''N'' ');

             ParamByName('i_patno').AsString   := i_patno;
             ParamByName('i_meddate').AsString := i_meddate;
             ParamByName('i_status').AsString := i_status;

             try
                ExecSQL;
                Result := 1;

             except
                   Result := -1;
                   Exit;
             end;
          finally
                 Close;
          end;
    end;
end;

procedure SetStatus(i_patno, i_meddate, i_status: string);
begin
     SetStatus(i_patno, i_meddate, i_status, False);
end;

procedure SetStatus(i_patno, i_meddate, i_status: string; b_showmsg: Boolean); 
var
   rows: Integer;

   v_status: string;
begin
     //
     //
     //
     rows := mdo_dta_apoejubt_qry_091208_024(i_patno,
                                             i_meddate,
                                             v_status);
     if rows < 0 then begin
        SQLError('mdo_dta_apoejubt_qry_091208_024');
        Exit;
     end

     else if rows = 0 then begin
          if b_showmsg then
             MessageBox(mtError, '환자 접수 정보를 찾을 수 없습니다.', ASK_COMPUTER_MANAGER, False);
          Exit;
     end;

     {
     if v_status > i_status then begin
        if b_showmsg then
           MessageBox(mtWarning, '현재 [' + GetStatusName(v_status) + '] 상태입니다.',
                                 '[' + GetStatusName(i_status) + '] 상태로 변경할 수 없습니다.', False);
        Exit;
     end;
     }
     
     {
     else if v_status = i_status then begin
          if b_showmsg then
             MessageBox(mtWarning, '현재 이미 [' + GetStatusName(v_status) + '] 상태입니다.',
                                   '변경할 필요가 없습니다.', False);
          Exit;
     end;
     }
     
     rows := mdo_dta_apoejubt_upd_091208_025(i_patno,
                                             i_meddate,
                                             i_status);
     if rows < 0 then begin
        SQLError('mdo_dta_apoejubt_upd_091208_025');
        Exit;
     end;


     rows := mdo_dta_mdobookt_upd_100113_026(i_patno,
                                             i_meddate,
                                             i_status);
     if rows < 0 then begin
        SQLError('mdo_dta_mdobookt_upd_100113_026');
        Exit;
     end;
end;

function IsDisabledCharge(i_pattype, i_typecd: string): Boolean;
begin
     //
     if i_pattype = '11' then begin
        if (i_typecd = '22') or (i_typecd = '23') or (i_typecd = '24') or (i_typecd = '25') then
           Result := True
        else
            Result := False;
     end

     else if i_pattype = '23' then begin
          if i_typecd = '05' then
             Result := True
          else
              Result := False;
     end

     else
         Result := False;
end;

function IsUnInsuranceDept(i_deptcode: string): Boolean;
begin
     if i_deptcode <> '' then
        i_deptcode := Copy(i_deptcode, 1, 2);

     //보철과, 교정과, 기타(청구불가)인 경우 True
     if (i_deptcode = '51') or (i_deptcode = '52') or (i_deptcode = '99') then
        Result := True
     else
         Result := False;
end;

function IsSpecialCarePatient(i_patno: string): Boolean;
begin
     //언어치료 또는 행동치료 환자이면 true
     if (Copy(i_patno, 1, 1) = 'S') or (Copy(i_patno, 1, 1) = 'A') then
        Result := True
     else
         Result := False;
end;

function GetClassTypeName2(i_classtype: string): string;
begin
     if i_classtype = 'N' then
        result := '일반'
     else if i_classtype = 'C' then
          result := '상담'
     else if i_classtype = 'O' then
          result := '야외'
     else if i_classtype = 'G' then
          result := '그룹'
     else if i_classtype = 'M' then
          result := '야외/그룹'
     else
         result := '일반';
end;

function GetSPatno(i_patno: string): string;
var
   i: Integer;

   h, s: string;
begin
     if (Length(i_patno) = 8) or (i_patno = '') then begin
        Result := i_patno;
        Exit;
     end;

     h := Copy(i_patno, 1, 1);

     i_patno := Copy(i_patno, 2, Length(i_patno) - 1);
     s := i_patno;
     
     for i := 1 to 7 - Length(i_patno) do
         s := '0' + s;

     Result := h + s;
end;

function GetPatientName(i_patno: string): string;
begin
     if Trim(i_patno) = '' then begin
        Result := '';
        Exit;
     end;

     with DM.Query1 do begin
          Close;
          try
             SQL.Clear();
             SQL.Add('select patname '
                   + 'from appatbat '
                   + 'where patno = :i_patno ');
                   
             ParamByName('i_patno').AsString   := i_patno;

             try
                Open;

                if RecordCount > 0 then begin
                   Result := Fields[0].AsString;
                end;
             except on E: EDBEngineError do begin
                       msg_error := E.Message;
                       Result := '';
                    end;
             end;
          finally
                 Close;
          end;
     end;
end;

end.
