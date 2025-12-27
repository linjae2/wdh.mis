unit POSUMAIN;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Buttons, Grids, ExtCtrls, Mask;

//#####################################################################
//#####################################################################
//문자를 숫자로 바꾼다.
function KStrToFloat( tempText: string ): double; export;
//comma를 삽입한다.
procedure MakeComma( Sender: TEdit; tempText: string ); export;
//도움말을 띄워준다.
// 'YYYYMMDD'로 된 두날짜간 날짜 차이를 총일수로
function FromToDATE( Fdate, Tdate: string ): string; export;
//JulianDay로 변경후 날짜차이를 구한다.
function FromToDays( Fdate, Tdate: string ): Integer; export;
//JULIAN DAY를 구한다.
function Julian_Day( i_Date: string ): Integer; export;
//윤년여부
function kclsLeapYear( nYear: Integer ): Boolean; export;
//월별일수
function kcMonthDays( nMonth, nYear: Integer ): Integer; export;
//빈 레코드를 확인한다.
function Is_Null_Record( Sender: TObject; Row: Integer ): Boolean; export;
//#####################################################################
//#####################################################################

var
  coen: string;
  msg_error: string;

implementation

uses DataModuleUnit;

function KStrToFloat( tempText: string ): double;
type
  TWork = set of Char;
var
  Work: TWork;
  len, i: integer;
  temp: string;
  RealTemp: double;
begin
  Work := ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9', '-'];
  len := length( tempText );
  if len = 0 then begin
    tempText := '0';
    len := 1;
  end;

  temp := '';
  for i := 1 to len do begin
    if tempText[i] in Work then
      temp := temp + tempText[i];
  end;

  if temp = '' then temp := '0';
  if temp = '-' then temp := '0';

  RealTemp := StrToFloat( temp );
  result := RealTemp;
end;

procedure MakeComma( Sender: TEdit; tempText: string );
var
  len, com_count, first, i, k: integer;
  temp, temp2: string;
begin
  temp := '';
  k := 0;

  len := length( TempText );
  if len = 0 then tempText := '0';

  com_count := trunc( len / 3 );
  first := len mod 3;

  if first = 0 then
    com_count := com_count - 1;

  if ( len >= 3 ) and ( first = 0 ) then
    first := 3;

  if len <= 3 then
    com_count := 0;

  for i := 1 to first do begin
    temp := temp + temptext[i];
  end;

  if com_count > 0 then begin

    for i := 1 to com_count do begin
      if temp <> '-' then temp := temp + ',';
      temp := temp + tempText[first + 1 + ( 3 * k )];
      temp := temp + tempText[first + 2 + ( 3 * k )];
      temp := temp + tempText[first + 3 + ( 3 * k )];
      k := k + 1;
    end;

  end; //end_if

  temp2 := '';
  for i := 1 to ( Sender.Maxlength - length( temp ) ) do
    temp2 := temp2 + ' ';
  temp2 := temp2 + temp;

  if temp2 = '' then temp2 := '0';

  Sender.Text := temp2;
end;

function FromToDATE( Fdate, Tdate: string ): string;
begin
  Result := FloatToStr( StrToDate( Copy( Tdate, 1, 4 ) + '-' +
    Copy( Tdate, 5, 2 ) + '-' +
    Copy( Tdate, 7, 2 ) ) -
    StrToDate( Copy( Fdate, 1, 4 ) + '-' +
    Copy( Fdate, 5, 2 ) + '-' +
    Copy( Fdate, 7, 2 ) ) );
end;

function FromToDays( Fdate, Tdate: string ): Integer;
var
  i, diff: integer;
begin
  diff := 0;
  diff := Julian_Day( Tdate ) - Julian_Day( Fdate );
  if ( StrToInt( Copy( Tdate, 1, 4 ) ) > StrToInt( Copy( Fdate, 1, 4 ) ) ) then begin
    for i := StrToInt( Copy( Fdate, 1, 4 ) ) to StrToInt( Copy( Tdate, 1, 4 ) ) - 1 do
      diff := diff + Julian_Day( IntToStr( i ) + '1231' );
  end;
  Result := diff;
end;

function Julian_Day( i_Date: string ): Integer;
var
  Days, i: Integer;
begin
  Days := 0;
  for i := 1 to StrToInt( Copy( i_Date, 5, 2 ) ) - 1 do
    Days := Days + kcMonthDays( i, StrToInt( Copy( i_Date, 1, 4 ) ) );
  Days := Days + StrToInt( Copy( i_Date, 7, 2 ) );
  result := Days;
end;

function kclsLeapYear( nYear: Integer ): Boolean;
begin
  Result := ( nYear mod 4 = 0 ) and ( ( nYear mod 100 <> 0 ) or ( nYear mod 400 = 0 ) );
end;

function kcMonthDays( nMonth, nYear: Integer ): Integer;
const
  DaysPerMonth: array[1..12] of Integer = ( 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 );
begin
  Result := DaysPerMonth[nMonth];
  if ( nMonth = 2 ) and kclsLeapYear( nYear ) then
    Inc( Result );
end;

function Is_Null_Record( Sender: TObject; Row: Integer ): Boolean;
var
  col: integer;
  Is_Null: Boolean;
begin
  Is_Null := True;
  for col := 0 to TStringGrid( Sender ).ColCount - 1 do
    if TStringGrid( Sender ).Cells[col, Row] <> '' then
      Is_Null := False;
  result := Is_Null;
end;

end.

