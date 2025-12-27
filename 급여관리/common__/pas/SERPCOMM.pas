unit SERPCOMM;

interface

uses
  SysUtils, WinTypes, WinProcs, Classes, Controls, Forms, IniFiles,
  StdCtrls, ExtCtrls, DB,   WinSock, DBTables, DBAccess, Ora, OraSmart, MemDS, OraError,ADODB;

var Query1, Query2, Query3, Query4, Query5,
    Query6, Query7, Query8, Query9, Query0 : TADOQuery;
    Table1   : TADOTable; 
    // 공통변수(STRING) //
    pub_Krname, pub_deptcd, pub_deptnm, Pub_Grants, pub_Formid,
    pub_Locnme, pub_dtlcod, pub_dtlnme, pub_menuid, pub_server,
    pub_ipname, pub_pcsver, pub_progrm, pub_ErrMsg, pub_Data01,
    pub_Data02, pub_Data03, pub_Data04, pub_Formnm, pub_tables,
    pub_gldcod, pub_drcrcd, pub_acttyp, pub_Exptyp, pub_bmptyp,
    pub_resnos, pub_sexage, pub_status, pub_yercnt, pub_moncnt : String;

    // 공통변수(INTEGER) //
    iResult, iMode, iRowNo, Edit_Flag, iRowNum, iDupChk, iCount : LongInt;

    // 공통변수 (Ini File) //
    pub_Locate, pub_Userid, pub_Hostip, pub_Unixid, pub_Unixpw,
    pub_Dwpath, pub_Accunt, pub_Passwd, pub_Oraprt, pub_Orasid : String;

Function  GetLocalIP                               : String   ;
Function  IniFile_Select                           : String   ;
Function  IniFile_Select_Linux                     : String   ;
Function  FileGetSize(Var1 : String)               : LongInt  ;
Function  String_Comma(I,C : String)               : String   ;
Function  KclsLeapYear(nYear : Integer)            : Boolean  ;
Function  KcMonthDays(nMonth, nYear : Integer)     : Integer  ;
Function  KcWeekOfYear(dDate : TDateTime)          : Integer  ;
Function  DateBeginOfWeek(D: TDateTime; W: Integer): TDateTime;
Function  Str_Replace(Source: String)              : String   ;
Function  Str_Replace1(Source: String)             : String   ;
Function  Show_Zero_Adds (Stxt: String; Addlen: Integer)      : String;
Function  Show_Space_Adds(Stxt: String; Addlen: Integer)      : String;
Function  Hangul_Amount(Amt : String)              : String   ;
Function  Check_Jumin(No : String)                 : Boolean  ;
Function  Check_Saupno(No : String)                : Boolean  ;
Function  Age_Cal_Fun(Var1 : String)               : String   ;
Function  Age_Cal_Fun1(Var1 : String)              : String   ;
Function  Gunmu_Cal_Fun(Var1, Var2 : String)       : String   ;

implementation

// IPNAME 찾아오기 //
Function GetLocalIP : String;
var pHostInfo   : pHostEnt;
    pszHostName : Array[0..40] of char;
begin
     Result := '';

     GetHostName(pszHostName, 40);
     pHostInfo := GetHostByName(pszHostName);
     if Assigned(pHostInfo) then
        Result := IntToStr(ord(pHostInfo.h_addr_list^[0])) + '.' +
                  IntToStr(ord(pHostInfo.h_addr_list^[1])) + '.' +
                  IntToStr(ord(pHostInfo.h_addr_list^[2])) + '.' +
                  IntToStr(ord(pHostInfo.h_addr_list^[3]));
end;

// 환경정보(INI) 읽어오기 //
Function  IniFile_Select : String;
var SoleIni : TiniFile;
begin
     SoleIni    := Tinifile.Create(ExtractFilePath(Application.ExeName) + 'SoleTech.INI');
     pub_Locate := SoleIni.ReadString('System Information','Locate','');
     pub_Userid := SoleIni.ReadString('System Information','Userid','');
     pub_Hostip := SoleIni.ReadString('System Information','Hostip','');
     pub_Unixid := SoleIni.ReadString('System Information','Unixid','');
     pub_Unixpw := SoleIni.ReadString('System Information','Unixpw','');
     pub_Dwpath := SoleIni.ReadString('System Information','Dwpath','');
     pub_Accunt := SoleIni.ReadString('System Information','Accunt','');
     pub_Passwd := SoleIni.ReadString('System Information','Passwd','');
     pub_Oraprt := SoleIni.ReadString('System Information','Oraprt','');
     pub_Orasid := SoleIni.ReadString('System Information','Orasid','');
     SoleIni.Free; SoleIni := Nil;
end;

Function  IniFile_Select_Linux : String;
var SoleIni : TiniFile;
begin
     SoleIni    := Tinifile.Create(ExtractFilePath(Application.ExeName) + 'SoleTech.INI');
     pub_Hostip := SoleIni.ReadString('System Information','Hostip','');     
     pub_Unixid := SoleIni.ReadString('System Information','Unixid','');
     pub_Unixpw := SoleIni.ReadString('System Information','Unixpw','');
     pub_Dwpath := SoleIni.ReadString('System Information','Dwpath','');
     SoleIni.Free; SoleIni := Nil;
end;

// 클라이언트 파일 사이즈 읽어 오기 //
Function FileGetSize(Var1 : String)  : LongInt;
var F : Integer;
begin
     F := FileOpen(Var1, 0);
     FileGetSize := FileSeek(F,0,2);
     FileClose(F);
end;

// 테스트모드 3자리마다 컴마 및 소숫점 찍기 (STRING) //
Function  String_Comma(I, C : String) : String;
begin
     if I = ''  Then String_Comma := '0';
     if C = '0' Then String_Comma := FormatFloat('#,##0'        , StrToFloat(I));
     if C = '1' Then String_Comma := FormatFloat('#,##0.0'      , StrToFloat(I));
     if C = '2' Then String_Comma := FormatFloat('#,##0.00'     , StrToFloat(I));
     if C = '3' Then String_Comma := FormatFloat('#,##0.000'    , StrToFloat(I));
     if C = '4' Then String_Comma := FormatFloat('#,##0.0000'   , StrToFloat(I));
     if C = '5' Then String_Comma := FormatFloat('#,##0.00000'  , StrToFloat(I));
     if C = '6' Then String_Comma := FormatFloat('#,##0.000000' , StrToFloat(I));
     if C = '7' Then String_Comma := FormatFloat('#,##0.0000000', StrToFloat(I));
end;

// 윤년 & 윤달 찾기 //
function  KclsLeapYear(nYear : Integer) : Boolean;
begin
     Result := (nYear mod 4 = 0)       and
               ((nYear mod 100 <> 100) or
                (nYear mod 400 = 0));
end;

// 윤년 & 윤달 찾기 //
function  KcMonthDays(nMonth, nYear : Integer) : Integer;
Const
 DaysPerMonth : Array[1..12] of Integer = (31,28,31,30,31,30,31,31,30,31,30,31);
begin
     Result := DaysPerMonth[nMonth];
     if (nMonth = 2) and KclsLeapYear(nYear) Then Inc(Result);
end;

// 윤년 & 윤달 찾기 //
function  KcWeekOfYear(dDate: TDateTime) : Integer;
var X, nDayCount : Integer;
    nMonth, nDay, nYear : Word;
begin
     nDayCount := 0;
     deCodeDate(dDate, nYear, nMonth, nDay);
     For X := 1 To (nMonth - 1) Do begin
         nDayCount := nDayCount + KcMonthDays(X, nYear);
         nDayCount := nDayCount + nDay;
         Result    := ((nDayCount Div 7) + 1);
     end;
end;

// 날짜 주 찾기 //
function DateBeginOfWeek(D: TDateTime; W: Integer): TDateTime;
begin
     Result := D;
     while DayOfWeek(Result) <> W do
           Result := Result - 1;
end;

// 문자열 치환 하기 //
Function Str_Replace(Source: String): String;
var cData: String;
    i    : Integer;
begin
     For i := 1 to Length(Source) do begin
         if (Copy(Source, i, 1) = ',') Then
             cData := cData + ''
         else
         if (Copy(Source, i, 1) = '.') Then
             cData := cData + ''
         else
         if (Copy(Source, i, 1) = '-') Then
             cData := cData + ''
         else
         if (Copy(Source, i, 1) = '/') Then
             cData := cData + ''
         else
         if (Copy(Source, i, 1) = ':') Then
             cData := cData + ''
         else
             cData := cData + Copy(Source, i, 1);
     end;
     Result := cData;
end;

// 문자열 치환 하기 //
Function Str_Replace1(Source: String): String;
var cData: String;
    I,II : Integer;
begin
     For I := 1 to Length(Source) do begin
         if (Copy(Source, I, 1) <> '.') Then
             cData := cData + Copy(Source, I, 1)
         else begin
             II := I;
             Break;
         end;
     end;

     pub_bmptyp := '';
     For I := II+1 to Length(Source) do begin
         pub_bmptyp := pub_bmptyp + Copy(Source, I, 1);
     end;

     Result := cData;
end;

// 문자열 제로 넣기 //
Function  Show_Zero_Adds(Stxt: String; Addlen: Integer) : String;
var I, Limit_len: Integer;
begin
    Limit_len := addlen - Length(Stxt);
    if Limit_len = 0  Then
       Result := Stxt
    else
    if Limit_len < 0 Then
       Result := Copy(Stxt, 1, addlen)
    else begin
         For I := 1 to Limit_len do
             Stxt := '0' + Stxt;
         Result := Stxt;
    end;
end;

// 문자열 스페이스 넣기 //
Function  Show_Space_Adds(Stxt: String; Addlen: Integer) : String;
var I, Limit_len: Integer;
begin
    Limit_len := addlen - Length(Stxt);
    if Limit_len = 0  Then
       Result := Stxt
    else
    if Limit_len < 0 Then
       Result := Copy(Stxt, 1, addlen)
    else begin
         For I := 1 to Limit_len do
             Stxt := Stxt + ' ';
         Result := Stxt;
    end;
end;

// 금액숫자를 한글로 변환하기 //
Function Hangul_Amount(Amt : String) : String;
var Amount, CutChat     : String;
    i, sNumber, sLength : Integer;
begin
     For i := 0 to Length(Trim(Amt)) - 1 do  begin
        if (( Copy(Trim(Amt),i+1,1) = '0' ) or
            ( Copy(Trim(Amt),i+1,1) = '1' ) or
            ( Copy(Trim(Amt),i+1,1) = '2' ) or
            ( Copy(Trim(Amt),i+1,1) = '3' ) or
            ( Copy(Trim(Amt),i+1,1) = '4' ) or
            ( Copy(Trim(Amt),i+1,1) = '5' ) or
            ( Copy(Trim(Amt),i+1,1) = '6' ) or
            ( Copy(Trim(Amt),i+1,1) = '7' ) or
            ( Copy(Trim(Amt),i+1,1) = '8' ) or
            ( Copy(Trim(Amt),i+1,1) = '9' ))  Then begin
           sNumber := StrToInt(Copy(Trim(Amt),i+1,1));
           sLength := Length(Trim(Amt)) - i;

           Case sNumber of
             1 : Amount := Amount + '일';
             2 : Amount := Amount + '이';
             3 : Amount := Amount + '삼';
             4 : Amount := Amount + '사';
             5 : Amount := Amount + '오';
             6 : Amount := Amount + '육';
             7 : Amount := Amount + '칠';
             8 : Amount := Amount + '팔';
             9 : Amount := Amount + '구';
             0 : Amount := Amount + '';
           end;

           if sNumber > 0 then
              Case sLength of
                2,10,6 : Amount := Amount + '십';
                3,11,7 : Amount := Amount + '백';
                4,12,8 : Amount := Amount + '천';
                     5 : Amount := Amount + '만';
                     9 : Amount := Amount + '억';
              end
           else
              Case sLength of
                  5 : if Copy(Amount,Length(Amount)-1,2) <> '억' then
                         Amount := Amount + '만';
                  9 : Amount := Amount + '억';
              end;
        end
        else
           Amount := Amount + Copy(Trim(Amt),i+1,1);
     end;

     Result := Amount;
end;

// 주민번호 체크하기 //
Function  Check_Jumin(No : String) : Boolean; 
Const 
     Weight : Packed Array [1..12] of Integer = 
              ( 2, 3, 4, 5, 6, 7, 8, 9, 2, 3, 4, 5 ); 
Var  Loop, Sum, Rest : Integer; 
Begin 
////////////////////////////////////////////////////
//                                                //
// 예) 주민번호 : 710522-1667819 이면             //
//                                                //
// ① 주민번호 각각의 수에 다음과 같은 수를       //
//    곱하여 더합니다.                            //
//                                                //
//     7  1  0  5  2  2 - 1  6  6  7  8  1        //
//   x 2  3  4  5  6  7   8  9  2  3  4  5        //
//                                                //
//   = (7*2)+(1*3)+(0*4)+(5*5)+(2*6)+(2*7)+       //
//     (1*8)+(6*9)+(6*2)+(7*3)+(8*4)+(1*5)= 200   //
//                                                //
// ② 계산한 값을 11로 나눈 나머지를 구합니다.    //
//    (200 mod 11 => 2)                           //
//                                                //
// ③ 11에서 2를 뺀 수가 주민번호의               //
//    마지막 자리의 수와 같아야 됩니다.           //
//                                                //
// if 11-(200 mod 11) = 9 Then  ... True ...      //
//    (주민번호의 마지막 자리의수)                //
//                                                //
////////////////////////////////////////////////////

     if Length(No) <> 13 then
        Result := False
     else begin
         Try
            Sum := 0;
            For Loop := 1 to  12 do
                Sum := Sum + StrToInt(No[Loop]) *
                       Weight[Loop];

            Rest:= 11 - (Sum Mod 11);

            if Rest = 11 then
               Rest := 1;
            if Rest = 10 then
               Rest := 0;

            Result := Char(Rest + 48) = No[13];
         Except
            Result := False;
         end;
     end;
end;

// 사업자번호 체크 //
Function  Check_Saupno(No : String) : Boolean;
Const
     Weight : Packed Array [1..8] of Integer =
              ( 1, 3, 7, 1, 3, 7, 1, 3 );
var TempStr   : String;
    Loop, Sum : Integer;
Begin
     if Length(No) <> 10 then
        Result := False
     else begin
        Result := True;
        Sum    := 0;

        For Loop:= 1 to 8 do
            Sum:= Sum+StrToInt(No[Loop]) * Weight[Loop];

        Loop := StrToInt(No[9]) * 5;
        Sum := Sum + (Loop Div 10) + (Loop Mod 10);
        Sum := Sum Mod 10;

        if Sum = 0 then TempStr:= '0'
        else
           TempStr := IntToStr(10 - Sum);

        if TempStr <> No[10] then Result := False;
     end;
end;

Function  Age_Cal_Fun(Var1 : String) : String;
var Now_year : LongInt;
    ws_year, ws_sextyp : String;
begin
     if Length(Var1) <> 13 Then
        Age_Cal_Fun := '1'
     else begin
        if (Copy(Var1,7,1) = '1') or
           (Copy(Var1,7,1) = '2') Then
            ws_year := '19' + Copy(Var1,1,2)
        else
            ws_year := '20' + Copy(Var1,1,2);
        if (Copy(Var1,7,1) = '1') or
           (Copy(Var1,7,1) = '3') Then
            ws_sextyp := '남자'
        else
            ws_sextyp := '여자';
        Now_year := StrToInt(FormatDateTime('YYYY',Now));
        Age_Cal_Fun := ws_sextyp + ' / 만 ' +
                       IntToStr(Now_year - StrToInt(ws_year) + 1) + '세';
    end;
end;

Function  Age_Cal_Fun1(Var1 : String) : String;
var Now_year : LongInt;
    ws_year  : String;
begin
     if Length(Var1) <> 13 Then
        Age_Cal_Fun1 := '1'
     else begin
        if (Copy(Var1,7,1) = '1') or
           (Copy(Var1,7,1) = '2') Then
            ws_year := '19' + Copy(Var1,1,2)
        else
            ws_year := '20' + Copy(Var1,1,2);
        Now_year := StrToInt(FormatDateTime('YYYY',Now));
        Age_Cal_Fun1 := IntToStr(Now_year - StrToInt(ws_year) + 1);
    end;
end;

Function Gunmu_Cal_Fun(Var1, Var2 : String) : String;
var sDate, eDate, cDate : TDateTime;
begin
     pub_yercnt := '0'; pub_moncnt := '0';
     if Length(Var1) <> 8 Then begin
        Gunmu_Cal_Fun := '1';
        Exit;
     end;
     if Length(Var2) <> 8 Then begin
        Gunmu_Cal_Fun := '1';
        Exit;
     end;
     if Var1 >= Var2 Then begin
        Gunmu_Cal_Fun := '1';
        Exit;
     end;

     sDate := StrToDate(Copy(Var1,1,4) + '-' +
                        Copy(Var1,5,2) + '-' +
                        Copy(Var1,7,2));
     eDate := StrToDate(Copy(Var2,1,4) + '-' +
                        Copy(Var2,5,2) + '-' +
                        Copy(Var2,7,2));
     cDate := eDate - sDate;

     pub_yercnt :=  Copy(FormatDateTime('YYYYMM',cDate),3,2);
     pub_moncnt :=  Copy(FormatDateTime('YYYYMM',cDate),5,2);
end;

end.






