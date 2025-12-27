unit dateUtil;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,dateUtils;

function FirstOfMonth( Day: TDateTime ):TDateTime;
function LastOfMonth( Day: TDateTime ):TDateTime;
function NthOfWeek( nDay: byte; Day: TDateTime ):TDateTime;
function NthOfNthWeek( nDay,nWeek: byte ; Day: TDateTime ):TDateTime;
function thDayofDate(sDate: string; iMonth, ithWeek, iweekDay: Integer): string;

// 날짜의 월만 발취
function dateMonth(D: String): Integer;
// 윤년인지 검사
function dateLeapYear(D: String): Boolean;
// 월의 마지막 일
function dateDaysInMonth(D: String): Integer;

function dateBeginOfWeek(D: String; Weekday: Integer): String;


function kcWeekOfYear( dDate: TDateTime ): Integer;

function kcMonthDays( nMonth, nYear: Integer ): Integer;

implementation

uses mUtils;

function FirstOfMonth( Day: TDateTime ):TDateTime;
// Day가 포함된 달의 첫째날을 돌려줌
var nDay,nMonth,nYear: word;
begin
  DecodeDate(Day,nYear,nMonth,nDay);
  result := EncodeDate(nYear,nMonth,1);
end;


//한달에 몇일이 있는지를 계산하는 함수 :
function kcMonthDays( nMonth, nYear: Integer ): Integer;
const
  DaysPerMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
  Result := DaysPerMonth[nMonth];
//  if (nMonth = 2) and kcIsLeapYear(nYear) then Inc(Result);
end;


//위의 두 함수를 써서 몇번째 주인지 계산하는 함수 :
function kcWeekOfYear( dDate: TDateTime ): Integer;
var
  X, nDayCount: Integer;
  nMonth, nDay, nYear: Word;
begin
  nDayCount := 0;
  deCodeDate( dDate, nYear, nMonth, nDay );
  For X := 1 to( nMonth - 1 ) do
    nDayCount := nDayCount + kcMonthDays( X, nYear );

  nDayCount := nDayCount + nDay;
  Result := ( ( nDayCount div 7 ) + 1 );
end;

function LastOfMonth( Day: TDateTime ):TDateTime;
// Day가 포함된 달의 마지막날을 돌려줌
//
// (1) 그 달의 첫날을 구하여
// (2) 32일을 더한다 -> 반드시 다음달에 속하는 날이 됨
// (3) 다시 첫날을 구함 -> 다음달의 1일
// (4) 1일을 뺀다. -> 이달의 마지막 날..
begin
  result := FirstOfMonth( FirstOfMonth(Day) + 32 ) - 1;
end;

function NthOfWeek( nDay: byte; Day: TDateTime ):TDateTime;
// Day 가 포함된 주(Week)의 nDay번째 요일의 날짜를 돌려줌
// nDay = 1 (일요일) ~ 7 (토요일)
// 예) 이번주 금요일 := NthOfWeek(6,Date);
//     다음주 화요일 := NthOfWeek(3+7,Date);
begin
  result := Day - DayOfWeek( Day ) + nDay;
end;

function NthOfNthWeek( nDay,nWeek: byte; Day: TDateTime ):TDateTime;
// Day 가 포함된 달의 nWeek번째 주 nDay요일의 날짜를 돌려줌
// 예) 이번달의 2째주 수요일 := NthOfNthWeek(4,2,Date);
// Logic
// 1) 해당월의 첫날을 구함
// 2) if 첫날의 요일 <= 원하는 요일 then nWeek를 1감소
// 3) 첫날이 포함된주의 원하는 요일을 구한다음
//    nWeek주(nWeek*7)를 더함.
var FirstDay: TDateTime;
begin
  FirstDay := FirstOfMonth(Day);
  if DayOfWeek( FirstDay ) <= nDay then dec(nWeek);
  result := NthOfWeek( nDay, FirstDay ) + ( 7 * nWeek );
end;


//-------------------------------------------------------------------------------------------------
// PROCEDURE-NAME : thDayofDate
// PARAMETER      : iMonth   -> 개월수
//                : ithWeek  -> 몇번째
//                : iweekDay -> 요일(1: 일요일 2: 월, 3: 화, 4: 수, 5: 목, 6: 금, 7: 토)
// DESCRIPTION    : sDate(지정된 달)의 ithWeek번째 일요일 날짜을 구한다.
//         사용예 : thDayofDate(sDate, 1, 1, 1); sDate의 한달후 첫번째 일요일
//-------------------------------------------------------------------------------------------------
//sSTring := thDayofDate(SDate,1,2,5);  SDate로부터 1개월 후 2번째주 목요일...
function thDayofDate(sDate: string; iMonth, ithWeek, iweekDay: Integer): string;
var
  iWeek    : Integer;
  iDay     : Integer;
  iTmp     : Integer;
  CalcDate : TDateTime;
  Year, Month, Day: Word;
begin
  CalcDate := EncodeDate(StrToInt(Copy(sDate, 1, 4)),
                         StrToInt(Copy(sDate, 5, 2)),
//                         StrToInt(Copy(sDate, 7, 2)));
                         1);

  CalcDate := incMonth(CalcDate, iMonth);  //  iMonth후의 날짜를 구한다
  iWeek := DayOfWeek(CalcDate);
//  iDay := ((8 - iWeek) mod 7 + iweekDay) mod 7 + (ithWeek - 1) * 7;
  iTmp := ((8 - iWeek) mod 7 + iweekDay) mod 7;
  if iTmp = 0 then
    iTmp := 7;
  iDay := iTmp + (ithWeek - 1) * 7;

  DecodeDate(CalcDate, Year, Month, Day);
  Result := FormatDateTime('yyyymmdd', EncodeDate(Year, Month, iDay));
end;




// 월의 마지막 일
function dateDaysInMonth(D: String): Integer;
const
  DaysPerMonth: array[1..12] of Byte= (31,28,31,30,31,30,31,31,30,31,30,31);
var
  Month: Integer;
begin
  Month := dateMonth(D);
  Result := DaysPerMonth[Month];
  if (Month = 2) and dateLeapYear(D) then Inc(Result);
end;


// 날짜의 월만 발취
function dateMonth(D: String): Integer;
var
  Year, Month, Day: Word;
begin
  DecodeDate(StrToDate2(D), Year, Month, Day);
  Result := Month;
end;

// 윤년인지 검사
function dateLeapYear(D: String): Boolean;
var
Year, Month, Day: Word;
begin
DecodeDate(StrToDate(D), Year, Month, Day);
Result := (Year mod 4 = 0) and ((Year mod 100 <> 0) or (Year mod 400 = 0));
end;

// 주의 시작일
function dateBeginOfWeek(D: String; Weekday: Integer): String;
var
  iResult : TDate;
begin
  iResult := StrToDate2(D);
  while DayOfWeek(iResult) <> Weekday do
    iResult := iResult - 1;
  Result := DateToStr2(iResult);
end;


end.
