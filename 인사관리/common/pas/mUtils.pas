unit mUtils;

interface

uses
    SysUtils, Messages, Dialogs, Windows, Forms, classes, Controls, CLIPBRD, DBGrids, Math,
    AdvGrid, ADODB, graphics, Grids, ShlObj, ShellAPI, IniFiles, WinSock, Variants, ComObj,
    DB, SERPCOMM, UltraGrid, AdvCGrid;

function RemoveComma(i_money: string): Integer;
    
procedure Prc_DateType_FormatSetting;
function OleProvider_Returnn_Value: string;
function DataBaseString_Returnn_Value: string;
function DataBaseString_Returnn_Value2(sValue: string): string;

//김홍찬1
function DateToStr2(dNow: TDateTime): string;
//김홍찬2
function StrToDate2(sNow: string): TDateTime;
//노석추가1 (월을 스트링으로 받아 짧은 영문월명으로 변환하는 함수)
function StrToMMM(sMMM: string): string;
//노석추가2 (월을 스트링으로 받아 긴 영문월명으로 변환하는 함수)
function StrToMMMM(sMMMM: string): string;
//노석추가3 (음력 일자를 양력 일자로 변환 string형식 YYYYMMDD LLeap=0정상,=1윤달)
function Lunar2Solar(LDate: string; LLeap: byte): string;
//노석추가4 (단어 첫자가 모음일때 a, 자음일때 an을 붙이는 함수)
function StrToAorAN(sAN: string): string;
//노석추가5 주민등록번호체크
function SSNcheck(sSSN: string): Boolean;
//노석추가6 날짜체크
function DATEcheck(sDATE: string): Boolean;
//노석추가7 숫자형식문자를 한글표기형태로 변환함
function To_KorNumber(ANumber: Extended): string;

//야정호추가1 (Converts an integer to a string. Function form is often more
             //convenient than the Str procedure)
function NumStr(A, Num: integer): string;

//야정호추가2
procedure sysDelay(aMs: Longint);
//야정호추가3
function InsertBar(s_SystemDate: string): string;

function DeleteBar(s_SystemDate: string): string;
function DeleteBar2(s_SystemDate: string): string;

// 야정호 요일번호를 가져온다.
function dateDayOfWeek(D: TDateTime): Integer;

// 야정호 해당년도와 월의 마지막 일을 갖고 온다.
function kcMonthDays(nMonth, nYear: Integer): Integer;
function kcMonthFirstDate(sDate: string): TDate;
function kcMonthLastDate(sDate: string): TDate;
function kcStrDateMonthDays(nMonth, nYear: Integer): string;
function kcIsLeapYear(nYear: Integer): Boolean;
function InsertComma(sString: string): string;
function DeleteComma(sString: string): string;
function YmToYmm(sYear: string; sMon: string): string;
function JobType1Check(nIndex: Integer): string;
function f_SpaceFillString3(Size: integer; Source: string): string;

function begin_work(aQuery: TADOQuery): Integer;
function commit_work(aQuery: TADOQuery): Integer;
function rollback_work(aQuery: TADOQuery): Integer;
function Return_Dept_Name(aQuery: TADOQuery; DEPT_CD: string): string;
function Return_DeptCD(DEPT_NM: string): string;

procedure StringGrid_DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; i_align: integer);

procedure StringGrid_DrawCell2(Sender: TObject; ACol, ARow: Integer; Rect: TRect; i_align: integer);

procedure AutoSizeGridColumnSync(Grid: TAdvStringGrid; column: integer);
procedure AutoClearGridColumnSync(Grid: TAdvStringGrid; TitleCol: integer);
procedure AutoClearGrid(Grid: TAdvStringGrid);
procedure AutoClearGrid2(Grid: TAdvStringGrid);
procedure AutoClearGrid3(Grid: TAdvStringGrid);
procedure AutoCountRowNumDisplayGrid1(Grid: TAdvStringGrid);
procedure AutoCountRowNumDisplayGrid2(Grid: TAdvStringGrid);

procedure UltraGrid_AutoSizeGridColumn(Grid: TUltraGrid; column: integer = 0);

function Grid_MaxRow_Return(aGrid: TStringGrid): Integer;
function Grid_MaxRow_Return2(aGrid: TStringGrid; aRow: Integer): Integer;
function Grid_MaxRow_Return3(aGrid: TAdvStringGrid; aRow: Integer): Integer;
function Grid_Insert_Value_Checked(aGrid: TStringGrid; sValue: string; nCol: Integer): Integer;

function KRound(nValue: Double): Double;
function nRound(nValue: Integer): Integer;

function GAAPOINT3010_U1(m_ID: Variant): string;

function get_DiffYYMMDD(SValue, EValue: string): string;

function Insert_Checking(YYMM: string): Integer;

function DBGridToTxt_XLS(DBGrid: TDBGrid; Option: Integer; File_nm: string): Boolean;

procedure GridToExcel1(aGrid: TAdvStringGrid);

// 접속한 컴퓨터의 IP를 알아내는 함수
function GetUserIP: string;

procedure CDSToExcel(ACDS: TADOQuery);
procedure GridToExcel(ACDS: TDBGrid);

function Lebel_Up_DeptName(sString: string): string; //상위부서코드 리턴
function OCS_DeptName(sString: string): string; //OCS 부서코드 리턴

function Hangul_Check_Return(sValue: string): Boolean;

function GridToString_Convert(TGrid: TDBGRid; nRow: Integer = 0): string;

// Value의 값을 소숫점 이하 Dot 자리수에서 오림하여 문자열로 Return 하기
function CeilFloatStr(Value: extended; Dot: integer): string;
// Value의 값을 소숫점 이하 Dot 자리수에서 오림하여 실수로 Return 하기
function CeilFloat(Value: extended; Dot: integer): extended;
// ZeroCnt 만큼 '0'문자 만들기
function MekeZeroStr(ZeroCnt: integer): string;

function Update_licencno_Master(sid, slicen: string): string;

function Insert_OcsMasterData_Checking(sid: string): Integer;
//ocs 근무부서만 업데이트
function Update_OcsMasterData_Workdept(sid, sdept: string): Integer;
function gaapoint_maxSeq_Return(sid, sdte: string): Integer;

function Get_SYS_DATE: String;

function Get_Wrok_YYYY(FINDTE, LINDTE: string): Integer;
function Get_Wrok_Month(FINDTE, LINDTE: string): Integer;
function Get_Wrok_Date(FINDTE, LINDTE: string): Integer;
function Get_Add_YYYY(DTE, Add_Value: string): string;
function Get_Add_DATE(DTE, Add_Value: string): string;

function Ocs_Update_work(s_id: string): Integer;
function Return_Master_id(sid: string): string;
function Return_Jobtype_cd(sid: string): string;
function Return_Posrk_cd(sid: string): string;
function Return_Duty_cd(sid: string): string;
function Return_Master_cd(ccd, codgubn,Key_Value: string): string;

function RATC(Asc: Integer): String;

procedure Split(S, Delimiter: string; Strings: TStrings);

function Set_OcsUserData_Update(
    auserid,
    ahname,
    ahosptype,
    anurselvl,
    anurse,
    aworkdept,
    ayyyymmdd,
    agroupw,
    agroupb,
    alicencno,
    ameddept,
    awardno,
    aename: string): Integer;

function Replace(AText: string;
    ATargetStr: string;
    AChangeStr: string): string;

function MinDeleteFile(const DirName: string; const UseRecycleBin: Boolean): Boolean;

///update ftp 정보 확인....
//function LoadUpdateCheckInfo(var VerCheckTimer: TVerCheckTimer): Boolean;

const
    kk: array[0..162, 0..12] of char
    = ('1212122322121', // 1881
        '1212121221220',
        '1121121222120',
        '2112132122122',
        '2112112121220',
        '2121211212120',
        '2212321121212',
        '2122121121210',
        '2122121212120',
        '1232122121212',

        '1212121221220', // 1891
        '1121123221222',
        '1121121212220',
        '1212112121220',
        '2121231212121',
        '2221211212120',
        '1221212121210',
        '2123221212121',
        '2121212212120',
        '1211212232212',

        '1211212122210', // 1901
        '2121121212220',
        '1212132112212',
        '2212112112210',
        '2212211212120',
        '1221412121212',
        '1212122121210',
        '2112212122120',
        '1231212122212',
        '1211212122210',

        '2121123122122', // 1911
        '2121121122120',
        '2212112112120',
        '2212231212112',
        '2122121212120',
        '1212122121210',
        '2132122122121',
        '2112121222120',
        '1211212322122',
        '1211211221220',

        '2121121121220', // 1921
        '2122132112122',
        '1221212121120',
        '2121221212110',
        '2122321221212',
        '1121212212210',
        '2112121221220',
        '1231211221222',
        '1211211212220',
        '1221123121221',

        '2221121121210', // 1931
        '2221212112120',
        '1221241212112',
        '1212212212120',
        '1121212212210',
        '2114121212221',
        '2112112122210',
        '2211211412212',
        '2211211212120',
        '2212121121210',

        '2212214112121', // 1941
        '2122122121120',
        '1212122122120',
        '1121412122122',
        '1121121222120',
        '2112112122120',
        '2231211212122',
        '2121211212120',
        '2212121321212',
        '2122121121210',

        '2122121212120', //1951
        '1212142121212',
        '1211221221220',
        '1121121221220',
        '2114112121222',
        '1212112121220',
        '2121211232122',
        '1221211212120',
        '1221212121210',
        '2121223212121',

        '2121212212120', // 1961
        '1211212212210',
        '2121321212221',
        '2121121212220',
        '1212112112210',
        '2223211211221',
        '2212211212120',
        '1221212321212',
        '1212122121210',
        '2112212122120',

        '1211232122212', // 1971
        '1211212122210',
        '2121121122210',
        '2212312112212',
        '2212112112120',
        '2212121232112',
        '2122121212110',
        '2212122121210',
        '2112124122121',
        '2112121221220',

        '1211211221220', // 1981
        '2121321122122',
        '2121121121220',
        '2122112112322',
        '1221212112120',
        '1221221212110',
        '2122123221212',
        '1121212212210',
        '2112121221220',
        '1211231212222',

        '1211211212220', // 1991
        '1221121121220',
        '1223212112121',
        '2221212112120',
        '1221221232112',
        '1212212122120',
        '1121212212210',
        '2112132212221',
        '2112112122210',
        '2211211212210',

        '2221321121212', //2001
        '2212121121210',
        '2212212112120',
        '1232212122112',
        '1212122122120',
        '1121212322122',
        '1121121222120',
        '2112112122120',
        '2211231212122',
        '2121211212120',

        '2122121121210', // 2011
        '2124212112121',
        '2122121212120',
        '1212121223212',
        '1211212221220',
        '1121121221220',
        '2112132121222',
        '1212112121220',
        '2121211212120',
        '2122321121212',

        '1221212121210', // 2021
        '2121221212120',
        '1232121221212',
        '1211212212210',
        '2121123212221',
        '2121121212220',
        '1212112112220',
        '1221231211221',
        '2212211211220',
        '1212212121210',

        '2123212212121', // 2031
        '2112122122120',
        '1211212322212',
        '1211212122210',
        '2121121122120',
        '2212114112122',
        '2212112112120',
        '2212121211210',
        '2212232121211',
        '2122122121210',

        '2112122122120', // 2041
        '1231212122212',
        '1211211221220');
var
    sStrName: string;
    sForm: string; //어떤 화면인지 알기 위하여
    chk_form: string;
    sUserID: string;
    st_Approval: TStringList;
    SaveDlg: TSaveDialog;

    m: array[0..11] of byte
    = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);

var
  servername: String;

implementation

uses GADMCOT;

function JobType1Check(nIndex: Integer): string;
begin
    Result := '';
    case nIndex of
        1: Result := '1';
        2: Result := '2';
        3: Result := '3';
        4: Result := '4';
    end;
end;

function DateToStr2(dNow: TDateTime): string;
begin
    Result := DateToStr(dNow);
    Delete(Result, 5, 1);
    Delete(Result, 7, 1);
end;

function StrToDate2(sNow: string): TDateTime;
var
    sDate: string;
begin
    sDate := sNow;
    Insert('-', sDate, 5);
    Insert('-', sDate, 8);
    Result := StrToDate(sDate);
end;

function YmToYmm(sYear: string; sMon: string): string;
begin
   {월의 자릿수가 1자리면서 값이 10보다 작을때 앞에 '0'을 붙여주기 위해}
    if (Length(sMon) = 1) and
        (StrToInt(sMon) < 10) then
        Result := sYear + '0' + sMon
    else
        Result := sYear + sMon;
end;

//노석추가1(월을 스트링으로 받아 짧은 영문월명으로 변환하는 함수)

function StrToMMM(sMMM: string): string;
begin
    case StrToInt(sMMM) of
        1: sMMM := 'Jan';
        2: sMMM := 'Feb';
        3: sMMM := 'Mar';
        4: sMMM := 'Apr';
        5: sMMM := 'May';
        6: sMMM := 'Jun';
        7: sMMM := 'Jul';
        8: sMMM := 'Aug';
        9: sMMM := 'Sep';
        10: sMMM := 'Oct';
        11: sMMM := 'Nov';
        12: sMMM := 'Dec';
    end;
    Result := sMMM;
end;

//노석추가2(월을 스트링으로 받아 긴 영문월명으로 변환하는 함수)

function StrToMMMM(sMMMM: string): string;
begin
    case StrToInt(sMMMM) of
        1: sMMMM := 'January';
        2: sMMMM := 'February';
        3: sMMMM := 'March';
        4: sMMMM := 'April';
        5: sMMMM := 'May';
        6: sMMMM := 'June';
        7: sMMMM := 'July';
        8: sMMMM := 'August';
        9: sMMMM := 'September';
        10: sMMMM := 'October';
        11: sMMMM := 'November';
        12: sMMMM := 'December';
    end;
    Result := sMMMM;
end;

// 음력 일자를 양력 일자로 변환 string형식 YYYYMMDD LLeap=0정상,=1윤달

function Lunar2Solar(LDate: string; LLeap: byte): string;
var
    syear, smonth, sday, lyear, lmonth, lday, m1, m2, n2, i, j, i1, j1, jcount,
        ll, w, r, m0, y, k1, k2, td, td0, td1, td2, k11: integer;
    dt: array[0..162] of integer;
begin
    if LDate = '' then
        exit;

    lYear := StrToInt(Copy(lDate, 1, 4));
    lMonth := StrToInt(Copy(lDate, 5, 2));
    lDay := StrToInt(Copy(lDate, 7, 2));

    m1 := -1;
    td := 0;

    if lYear <> 1881 then
    begin
        m1 := lYear - 1882;
        for i := 0 to m1 do
        begin
            for j := 0 to 12 do
                td := td + StrToInt(kk[i][j]);
            if kk[i][12] = '0' then
                td := td + 336
            else
                td := td + 362;
        end;
    end;

    Inc(m1);
    n2 := lmonth - 1;
    m2 := -1;

    r := 2;
    repeat
        Inc(m2);
        if kk[m1][m2] > '2' then
        begin
            td := td + 26 + StrToInt(kk[m1][m2]);
            Inc(n2);
        end
        else if (m2 = n2) then
            break
        else
            td := td + 28 + StrToInt(kk[m1][m2]);
    until r = 1;

    if (LLeap <> 0) then
        td := td + 28 + StrToInt(kk[m1][m2]);
    td := td + lday + 29;
    m1 := 1880;

    r := 2;
    repeat
        inc(m1);
        m2 := 365;
        if ((m1 mod 4 = 0) and not (m1 mod 100 = 0)) or
            (m1 mod 400 = 0) then
            m2 := 366;
        if (td < m2) then
            break;
        td := td - m2;
    until r = 1;

    syear := m1;
    m[1] := m2 - 337;
    m1 := 0;

    r := 2;
    repeat
        Inc(m1);
        if (td <= m[m1 - 1]) then
            break;
        td := td - m[m1 - 1];
    until r = 1;

    smonth := m1;
    sday := td;

    y := sYear - 1;

    td := (y * 365) + Trunc(y / 4) - Trunc(y / 100) + Trunc(y / 400);

    m[1] := 28;
    if ((sYear mod 4 = 0) and not (sYear mod 100 = 0)) or
        (sYear mod 400 = 0) then
        m[1] := 29;

    for i := 0 to smonth - 2 do
        td := td + m[i];

    td := td + sday;

    w := (td mod 7);

    i := (td mod 10);
    i := (i + 4) mod 10;
    j := (td mod 12);
    j := (j + 2) mod 12;
    k1 := (lyear + 6) mod 10; // 육
    k2 := (lyear + 8) mod 12; // 갑

    Lunar2Solar := IntToStr(sYear) + NumStr(2, sMonth) + NumStr(2, sDay);
end;

function NumStr(A, Num: integer): string;
// Converts an integer to a string. Function form is often more
//convenient than the Str procedure
var
    S: string;
begin
    if a > 2 then
    begin
        ShowMessage('System 에러 발생 (NumStr) 문의要');
        Abort;
      //    AbortHalt('System 에러 발생 (NumStr) 문의要');
    end;
    str(Num: a, S);
    case a of
        2: if S[1] = ' ' then
                S := '0' + S[2];
    end;
    NumStr := S;
end;

procedure sysDelay(aMs: Longint);
var
    TickCount: LongInt;
begin
    aMs := aMs * 1000;
    TickCount := GetTickCount;
    while GetTickCount - TickCount < aMs do
        Application.ProcessMessages;
end;

//노석추가4 (단어 첫자가 모음일때 a, 자음일때 an을 붙이는 함수)

function StrToAorAN(sAN: string): string;
begin

    if (Copy(sAN, 1, 1) = 'I') or (Copy(sAN, 1, 1) = 'i') or
        (Copy(sAN, 1, 1) = 'A') or (Copy(sAN, 1, 1) = 'a') or
        (Copy(sAN, 1, 1) = 'E') or (Copy(sAN, 1, 1) = 'e') or
        (Copy(sAN, 1, 1) = 'U') or (Copy(sAN, 1, 1) = 'u') or
        (Copy(sAN, 1, 1) = 'O') or (Copy(sAN, 1, 1) = 'o') then
    begin
        sAN := 'an ' + sAN;
    end;

    if (Copy(sAN, 1, 1) = 'W') or (Copy(sAN, 1, 1) = 'w') or
        (Copy(sAN, 1, 1) = 'Y') or (Copy(sAN, 1, 1) = 'y') or
        (Copy(sAN, 1, 1) = 'Q') or (Copy(sAN, 1, 1) = 'q') or
        (Copy(sAN, 1, 1) = 'T') or (Copy(sAN, 1, 1) = 't') or
        (Copy(sAN, 1, 1) = 'S') or (Copy(sAN, 1, 1) = 's') or
        (Copy(sAN, 1, 1) = 'F') or (Copy(sAN, 1, 1) = 'f') or
        (Copy(sAN, 1, 1) = 'H') or (Copy(sAN, 1, 1) = 'h') or
        (Copy(sAN, 1, 1) = 'K') or (Copy(sAN, 1, 1) = 'k') or
        (Copy(sAN, 1, 1) = 'Z') or (Copy(sAN, 1, 1) = 'z') or
        (Copy(sAN, 1, 1) = 'C') or (Copy(sAN, 1, 1) = 'c') or
        (Copy(sAN, 1, 1) = 'B') or (Copy(sAN, 1, 1) = 'b') or
        (Copy(sAN, 1, 1) = 'M') or (Copy(sAN, 1, 1) = 'm') or
        (Copy(sAN, 1, 1) = 'R') or (Copy(sAN, 1, 1) = 'r') or
        (Copy(sAN, 1, 1) = 'P') or (Copy(sAN, 1, 1) = 'p') or
        (Copy(sAN, 1, 1) = 'D') or (Copy(sAN, 1, 1) = 'd') or
        (Copy(sAN, 1, 1) = 'G') or (Copy(sAN, 1, 1) = 'g') or
        (Copy(sAN, 1, 1) = 'J') or (Copy(sAN, 1, 1) = 'j') or
        (Copy(sAN, 1, 1) = 'L') or (Copy(sAN, 1, 1) = 'l') or
        (Copy(sAN, 1, 1) = 'X') or (Copy(sAN, 1, 1) = 'x') or
        (Copy(sAN, 1, 1) = 'V') or (Copy(sAN, 1, 1) = 'v') or
        (Copy(sAN, 1, 1) = 'N') or (Copy(sAN, 1, 1) = 'n') then
    begin
        sAN := 'a ' + sAN;
    end;

    Result := sAN;

end;

function InsertBar(s_SystemDate: string): string;
var
    s_date: string;
begin
    s_date := s_SystemDate;
    Insert('-', s_date, 5);
    Insert('-', s_date, 8);
    Result := s_date;
end;

function DeleteBar(s_SystemDate: string): string;
var
    s_date: string;
begin
    s_date := s_SystemDate;
    Delete(s_date, 5, 1);
    Delete(s_date, 7, 1);
    Result := s_date;
end;

function DeleteBar2(s_SystemDate: string): string;
var
    s_date: string;
begin
    s_date := s_SystemDate;
    Delete(s_date, 5, 10);
    Result := s_date;
end;

// 요일 번호

function dateDayOfWeek(D: TDateTime): Integer;
begin
    Result := Pred(DayOfWeek(D));
end;

function kcMonthFirstDate(sDate: string): TDate;
var
    nYear, nMonth: Word;
begin
    if Length(sDate) >= 6 then
    begin
        nYear := StrToInt(Copy(sDate, 1, 4));
        nMonth := StrToInt(Copy(sDate, 5, 2));
        Result := EncodeDate(nYear, nMonth, 1);
    end
    else
    begin
        Result := 0;
    end;
end;

function kcMonthLastDate(sDate: string): TDate;
const
    DaysPerMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
var
    nResult: Integer;
    nYear, nMonth: Word;
begin
    if Length(sDate) >= 6 then
    begin
        nYear := StrToInt(Copy(sDate, 1, 4));
        nMonth := StrToInt(Copy(sDate, 5, 2));
        nResult := DaysPerMonth[nMonth];
        if (nMonth = 2) and kcIsLeapYear(nYear) then
            Inc(nResult);

        Result := EncodeDate(nYear, nMonth, nResult);
    end
    else
    begin
        Result := 0;
    end;
end;

function kcStrDateMonthDays(nMonth, nYear: Integer): string;
const
    DaysPerMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
var
    nResult: Integer;
begin
    nResult := DaysPerMonth[nMonth];
    if (nMonth = 2) and kcIsLeapYear(nYear) then
        Inc(nResult);

    Result := IntToStr(nYear) + '년 ' + IntToStr(nMonth) + '월 ' + IntToStr(nResult) + '일';
end;

function kcMonthDays(nMonth, nYear: Integer): Integer;
const
    DaysPerMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
    Result := DaysPerMonth[nMonth];
    if (nMonth = 2) and kcIsLeapYear(nYear) then
        Inc(Result);
end;

function kcIsLeapYear(nYear: Integer): Boolean;
begin
    Result := (nYear mod 4 = 0) and ((nYear mod 100 <> 0) or (nYear mod 400 = 0));
end;

function SSNcheck(sSSN: string): Boolean;
var
    Sum: integer;
    A, B, C, D, E, F, G, H, I, J, K, L, M: Integer;
    MResult: integer;
    LastVal: integer;
begin
    if Length(Trim(sSSN)) <> 13 then
    begin
        ShowMessage('주민등록번호 자리수가 부족합니다!  확인하십시오');
        Result := False;
        Exit;
    end;

    for i := 1 to 13 do
    begin
        if (sSSN[i] = '0') or (sSSN[i] = '1') or (sSSN[i] = '2') or
            (sSSN[i] = '3') or (sSSN[i] = '4') or (sSSN[i] = '5') or
            (sSSN[i] = '6') or (sSSN[i] = '7') or (sSSN[i] = '8') or
            (sSSN[i] = '9') then
        else
        begin
            ShowMessage('주민등록번호가 숫자가 부족합니다!  확인하십시오');
            Result := False;
            Exit;
        end;
    end;

    A := StrToInt(sSSN[1]);
    B := StrToInt(sSSN[2]);
    C := StrToInt(sSSN[3]);
    D := StrToInt(sSSN[4]);
    E := StrToInt(sSSN[5]);
    F := StrToInt(sSSN[6]);
    G := StrToInt(sSSN[7]);
    H := StrToInt(sSSN[8]);
    I := StrToInt(sSSN[9]);
    J := StrToInt(sSSN[10]);
    K := StrToInt(sSSN[11]);
    L := StrToInt(sSSN[12]);
    M := StrToInt(sSSN[13]);

    Sum := (A * 2) + (B * 3) + (C * 4) + (D * 5) + (E * 6) + (F * 7)
        + (G * 8) + (H * 9) + (I * 2) + (J * 3) + (K * 4) + (L * 5);
    MResult := 11 - (Sum mod 11);
    LastVal := (MResult mod 10);
    if M = LastVal then
    begin
        Result := True;
    end
    else
    begin
        ShowMessage('주민등록번호가 비정상입니다!  확인하십시오');
        Result := False;
    end;
end;

function DATEcheck(sDATE: string): Boolean;
var
    i: integer;
begin
    if Length(Trim(sDATE)) = 0 then
    begin
        Result := False;
        Exit;
    end;

    if Length(Trim(sDATE)) <> 8 then
    begin
        ShowMessage('날짜 자리수가 부족합니다!  확인하십시오');
        Result := False;
        Exit;
    end;

    for i := 1 to 8 do
    begin
        if (sDATE[i] = '0') or (sDATE[i] = '1') or (sDATE[i] = '2') or
            (sDATE[i] = '3') or (sDATE[i] = '4') or (sDATE[i] = '5') or
            (sDATE[i] = '6') or (sDATE[i] = '7') or (sDATE[i] = '8') or
            (sDATE[i] = '9') then
        else
        begin
            ShowMessage('날짜 자리수가 부족합니다 !  확인하십시오');
            Result := False;
            Exit;
        end;
    end;

    if (StrToInt(Copy(sDATE, 5, 2)) > 12) then
    begin
        ShowMessage('월이 부적합 합니다 !  확인하십시오');
        Result := False;
        Exit;
    end;

    if (StrToInt(Copy(sDATE, 5, 2)) > 12) or (StrToInt(Copy(sDATE, 7, 2)) > 31) then
    begin
        ShowMessage('일자가 부적합 합니다 !  확인하십시오');
        Result := False;
        Exit;
    end;
end;

function InsertComma(sString: string): string;
var
    sSrc: string;
    nLen: Integer;
begin
    sSrc := sString;
    nLen := Length(sSrc);
    sSrc := Format('%m', [StrToFloat(sSrc)]);
    Delete(sSrc, 1, 1);
    if Pos('.', sString) > 0 then
    begin
        sSrc := sSrc + Copy(sString, Pos('.', sString), Length(sString));
    end;
    Result := sSrc;
end;

function DeleteComma(sString: string): string;
var
    sSrc: string;
begin
    sSrc := Trim(sString);
    while Pos(',', sSrc) <> 0 do
    begin
        sSrc := Copy(sSrc, 1, Pos(',', sSrc) - 1) + Copy(sSrc, Pos(',', sSrc) + 1, Length(sSrc));
    end;
    Result := sSrc;
end;

{*******************************************************************************
    함수명 : To_KorNumber
    개  요 : 숫자형식문자를 한글표기형태로 변환함..
    사용예 : 1) '123456'   => '일십이만삼천사백오십육
             2) '123,456'  =>  일십이만삼천사백오십육
*******************************************************************************}

function To_KorNumber(ANumber: Extended): string;
const
    Units: array[0..9] of string = ('', '일', '이', '삼', '사', '오', '육', '칠', '팔', '구');
    Lower: array[0..3] of string = ('', '십', '백', '천');
    Higher: array[0..4] of string = ('', '만', '억', '조', '경');
var
    num, i, j, k: Integer;
    sNumber: string;
begin
    Result := '';

    sNumber := FloatToStr(ANumber);

    k := 0;
    j := 0;

    for i := Length(sNumber) downto 1 do
    begin
        num := StrToInt(Copy(sNumber, i, 1));
        if (j > 3) then
        begin
            j := 0;
            Inc(k);
            Result := Units[num] + Lower[j] + Higher[k] + Result;
        end
        else if num <> 0 then
            Result := Units[num] + Lower[j] + Result;
        inc(j);
    end;
end;

function Return_Dept_Name(aQuery: TADOQuery; DEPT_CD: string): string;
begin
    Result := '';
    try
        with aQuery do
        begin
            SQL.Clear;
            SQL.ADD(' SELECT DEPT_NM FROM CCDEPART ');
            SQL.ADD(' WHERE DEPT_CD = ' + '''' + Trim(DEPT_CD) + ''' ');
            Open
        end;
        Result := aQuery.Fields[0].AsString;
    except
        Exit;
    end;
end;



function Return_DeptCD(DEPT_NM: string): string;
var
    Query: TADOQuery;
begin
    Result := '';
    Query := TADOQuery.Create(Application);
    Query.Connection := GADMCOS.ADOConn;

    try
        with Query do
        begin
            SQL.Clear;
            SQL.ADD(' SELECT DEPT_CD FROM CCDEPART ');
            SQL.ADD(' WHERE DEPT_NM = ' + '''' + Trim(DEPT_NM) + ''' ');
            Open
        end;
        Result := Query.Fields[0].AsString;
    except
        Exit;
    end;
end;


function begin_work(aQuery: TADOQuery): Integer;
begin
    Result := 0;
    try
        with aQuery do
        begin
            SQL.Clear;
            SQL.Text := ' BEGIN TRANSACTION ';
            ExecSQL;
        end;
        Result := 1;
    except
        Exit;
    end;
end;

function commit_work(aQuery: TADOQuery): Integer;
begin
    Result := 0;
    try
        with aQuery do
        begin
            SQL.Clear;
            SQL.Text := ' COMMIT TRANSACTION ';
            ExecSQL;
        end;
        Result := 1;
    except
        Exit;
    end;
end;

function rollback_work(aQuery: TADOQuery): Integer;
begin
    Result := 0;
    try
        with aQuery do
        begin
            SQL.Clear;
            SQL.Text := ' ROLLBACK TRANSACTION ';
            ExecSQL;
        end;
        Result := 1;
    except
        Exit;
    end;
end;



function Ocs_Update_work(s_id: string): Integer;
begin
     Result := 0;                            
     Query1 := TADOQuery.Create(Application);
     Query1.Connection := GADMCOS.ADOConn;
     
     with Query1 do begin
          try
             SQL.Clear;
             SQL.Text := ' EXEC ocsmaster_update ' + QuotedStr(s_id) + ' ';
             ExecSQL;
             Result := 1;
          except
                Exit;
          end;
     end;
end;


// nValue = 0 --삭제   1 = 추가

function GAAPOINT3010_U1(m_ID: Variant): string;
var
    i: integer;
begin
    Result := 'OK';
    Query1 := TADOQuery.Create(Application);
    Query1.Connection := GADMCOS.ADOConn;
    Query2 := TADOQuery.Create(Application);
    Query2.Connection := GADMCOS.ADOConn;
    with Query1 do
    begin
        try
            Sql.Clear;
            Sql.Add('  UPDATE GAINSAMT   ');
            Sql.Add('  SET               ');
            Sql.Add('  DUTY_CD5 = NULL,  ');
            Sql.Add('  DUTY_CD4 = NULL,  ');
            Sql.Add('  DUTY_CD3 = NULL,  ');
            Sql.Add('  DUTY_CD2 = NULL,  ');
            Sql.Add('  DUTY_CD1 = NULL,  ');

            Sql.Add('  POS_DTE5 = NULL,  ');
            Sql.Add('  POS_DTE4 = NULL,  ');
            Sql.Add('  POS_DTE3 = NULL,  ');
            Sql.Add('  POS_DTE2 = NULL,  ');
            Sql.Add('  POS_DTE1 = NULL,  ');

            Sql.Add('  POS_EDTE5 = NULL, ');
            Sql.Add('  POS_EDTE4 = NULL, ');
            Sql.Add('  POS_EDTE3 = NULL, ');
            Sql.Add('  POS_EDTE2 = NULL, ');
            Sql.Add('  POS_EDTE1 = NULL  ');
            Sql.Add('  WHERE ID = ' + '''' + Trim(m_ID) + ''' ');
            ExecSql;

            Sql.Clear;
            Sql.Add('  SELECT  DTE,DUTY_CD,EDTE FROM GAAPOINT ');
            Sql.Add('  WHERE CLS_CD <> ''51'' ');
            Sql.Add('    AND ID = :IN_ID        ');
            Sql.Add('    AND LTRIM(RTRIM(DUTY_CD)) IS NOT NULL        ');
            Sql.Add('  ORDER BY DTE DESC,SEQ DESC ');
            Parameters.ParamByName('IN_ID').Value := m_ID;
            Open;
            if Trim(Fields[0].AsString) <> '' then
            begin
                with Query2 do
                begin
                    i := 0;
                    Query1.First;
                    while not Query1.Eof do
                    begin
                        if i <= 4 then
                        begin
                            Sql.Clear;
                            Sql.Add('  UPDATE  GAINSAMT  SET ');
                            Sql.Add('  DUTY_CD' + IntToStr(i + 1) + ' = ' + '''' + Trim(Query1.Fields[1].AsString) + ''', ');
                            Sql.Add('  POS_DTE' + IntToStr(i + 1) + ' = ' + '''' + Trim(Query1.Fields[0].AsString) + ''', ');
                            Sql.Add('  POS_EDTE' + IntToStr(i + 1) + ' = ' + '''' + Trim(Query1.Fields[2].AsString) + ''' ');
                            Sql.Add('  WHERE ID = ' + '''' + Trim(m_ID) + ''' ');
                            ExecSql;
                        end;
                        INC(i);
                        Query1.Next;
                    end;
                end;
                Query2.Close;
                Query2.Free;
            end;
        except
            on E: Exception do
            begin
                Result := 'False';
                Close;
                Free;
            end;
        end;
    end;
end;

//-----------------------------------------------------------------
// 디렉토리 및 파일을 지운다.
// 하위 디렉토리와 모든 파일도 함께 지워진다.
// 인자 설명
//    - DirName : 지울 디렉토리명
//    - UseRecycleBin : 휴지통을 사용할 것인가 여부 (아니면 영구삭제)
//  리턴값 설명
//    - 성공 여부
//-----------------------------------------------------------------

function MinDeleteFile(const DirName: string; const UseRecycleBin: Boolean): Boolean;
var
    SHFileOpStruct: TSHFileOpStruct;
    DirBuf: array[0..255] of char;
    Directory: string;
begin
    try
        Directory := ExcludeTrailingPathDelimiter(DirName);

        Fillchar(SHFileOpStruct, sizeof(SHFileOpStruct), 0);
        FillChar(DirBuf, sizeof(DirBuf), 0);
        StrPCopy(DirBuf, Directory);

        with SHFileOpStruct do
        begin
            Wnd := 0;
            pFrom := @DirBuf;
            wFunc := FO_DELETE;
            if UseRecycleBin = True then
                fFlags := fFlags or FOF_ALLOWUNDO;
            fFlags := fFlags or FOF_NOCONFIRMATION;
            fFlags := fFlags or FOF_SILENT;
        end;

        Result := (SHFileOperation(SHFileOpStruct) = 0);
    except
        Result := False;
    end;
end;

function OleProvider_Returnn_Value: string;
var
    CPath, ConnectString, DataBaseName: string;
begin
    CPath := GetCurrentDir();
    ConnectString := '';
    DataBaseName := '';
    DataBaseName := DataBaseString_Returnn_Value;
    ConnectString :=
        'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;HA Server Name=172.16.90.232;HA Server Port Address=5000';
    Result := ConnectString;
end;

function DataBaseString_Returnn_Value: string;
var
   MyIniFile: TIniFile;
   CPath, DataBaseName: string;
begin
     CPath := ExtractFilePath(ParamStr(0));

     DataBaseName := '';
     MyIniFile := TIniFile.Create('..\cfg\SNUDH.INI');
     with MyIniFile do
     begin
          DataBaseName := ReadString('CONNECT', 'DATABASE', 'jmis');
     end;

     {
     if pos(GetUserIP, '192.168.2.2') > 0 then
     begin
          ShowMessage('품질테스트 팀 권한으로 접속하셨습니다.');
          DataBaseName := 'mis1';
     end;
     }
     
     MyIniFile.Free;
     Result := DataBaseName;
end;

function DataBaseString_Returnn_Value2(sValue: string): string;
var
   MyIniFile: TIniFile;
   CPath, DataBaseName: string;
begin
     CPath := ExtractFilePath(ParamStr(0));

     DataBaseName := '';
     MyIniFile := TIniFile.Create('..\cfg\SNUDH.INI');

     with MyIniFile do begin
          if sValue = 'SNUDH' then
             DataBaseName := ReadString('CONNECT', 'OPER_DATABASE', '')
          else
              DataBaseName := ReadString('CONNECT', 'TEST_DATABASE', '');
     end;
     

     MyIniFile.Free;
     Result := DataBaseName;
end;

// 접속한 컴퓨터의 IP를 알아내는 함수

function GetUserIP: string;
var
    WSAData: TWSAData;
    HostEnt: PHostEnt;
    HostName, Address: string;
begin
    Result := '';
    WSAStartup(2, WSAData);
    SetLength(HostName, 255);
    GetHostname(PChar(HostName), 255);

    SetLength(HostName, strLen(PChar(HostName)));
    HostEnt := GetHostbyName(PChar(HostName));

    with HostEnt^ do
    begin
        Address := Format('%d.%d.%d.%d', [Byte(h_addr^[0]), Byte(h_addr^[1]),
            Byte(h_addr^[2]), Byte(h_addr^[3])]);

        Result := Address;
    end;
end;

procedure AutoSizeGridColumnSync(Grid: TAdvStringGrid; column: integer);
var
    i: integer;
    temp: integer;
    max: integer;
begin
    max := 0;
    for i := 0 to (Grid.RowCount - 1) do
    begin
      // Grid Canvas를 기준으로한 지정한 Column의 각 row의 width중
      // 최대값을 구하여 column의 width로 결정한다
        temp := Grid.Canvas.TextWidth(grid.cells[column, i]);
        if temp > max then
            max := temp;
    end;
    Grid.ColWidths[column] := max + Grid.GridLineWidth + 20;
end;

function Grid_MaxRow_Return(aGrid: TStringGrid): Integer;
var
    nRow, iResult: Integer;
begin
    iResult := -1;
    for nRow := 1 to aGrid.RowCount - 1 do
    begin
        if Trim(aGrid.Cells[1, nRow]) <> '' then
            Inc(iResult);
    end;
    Result := iResult + 1;
end;

function Grid_MaxRow_Return2(aGrid: TStringGrid; aRow: Integer): Integer;
var
    nRow, iResult: Integer;
begin
    iResult := aRow;
    for nRow := aRow to aGrid.RowCount - 1 do
    begin
        if Trim(aGrid.Cells[1, nRow]) <> '' then
            Inc(iResult);
    end;
    Result := iResult + 1;
end;

function Grid_MaxRow_Return3(aGrid: TAdvStringGrid; aRow: Integer): Integer;
var
    nRow, iResult: Integer;
begin
    iResult := aRow;
    for nRow := aRow to aGrid.RowCount - 1 do
    begin
        if Trim(aGrid.Cells[1, nRow]) <> '' then
            Inc(iResult)
        else
            aGrid.RemoveRows(aGrid.Row, 1);
    end;
    Result := iResult + 1;
end;


function Grid_Insert_Value_Checked(aGrid: TStringGrid; sValue: string; nCol: Integer): Integer;
var
    nRow, iResult: Integer;
begin
    iResult := -1;
    for nRow := 0 to aGrid.RowCount - 1 do
    begin
        if Trim(aGrid.Cells[nCol, nRow]) = Trim(sValue) then
        begin
            iResult := 1;
            Break;
        end;
    end;
    Result := iResult;
end;

procedure UltraGrid_AutoSizeGridColumn(Grid: TUltraGrid; column: integer = 0);
var
    i, j: integer;
    temp: integer;
begin
    for i := 0 to (Grid.RowCount - 1) do
    begin
        for j := 0 to Grid.ColCount - 1 do
        begin
         // Grid Canvas를 기준으로한 지정한 Column의 각 row의 width중
         // 최대값을 구하여 column의 width로 결정한다
            if column > 0 then
            begin
                temp := Grid.Canvas.TextWidth(grid.cells[column, i]);
                Grid.ColWidths[column] := temp + Grid.GridLineWidth + 30;
                Break;
            end
            else
                temp := Grid.Canvas.TextWidth(grid.cells[j, i]);
            Grid.ColWidths[j] := temp + Grid.GridLineWidth + 30;
        end;
    end;
end;

procedure AutoClearGridColumnSync(Grid: TAdvStringGrid; TitleCol: integer);
var
    nCol, nRow: integer;
begin
    for nRow := TitleCol to (Grid.RowCount - 1) do
    begin
        for nCol := 0 to (Grid.ColCount - 1) do
            Grid.Cells[nCol, nRow] := '';
    end;
    for nCol := 0 to (Grid.ColCount - 1) do
    begin
        AutoSizeGridColumnSync(Grid, nCol);
    end;
    Grid.RowCount := TitleCol + 1;
end;

procedure AutoClearGrid(Grid: TAdvStringGrid);
var
    nCol, nRow: integer;
begin
    for nRow := 1 to (Grid.RowCount - 1) do
    begin
        for nCol := 0 to (Grid.ColCount - 1) do
            Grid.Cells[nCol, nRow] := '';
    end;
    for nCol := 0 to (Grid.ColCount - 1) do
    begin
        AutoSizeGridColumnSync(Grid, nCol);
    end;
    Grid.RowCount := 5;
end;


procedure AutoClearGrid2(Grid: TAdvStringGrid);
var
    nCol, nRow: integer;
begin
    for nRow := 1 to (Grid.RowCount - 1) do
    begin
        for nCol := 0 to (Grid.ColCount - 1) do
            Grid.Cells[nCol, nRow] := '';
    end;
    Grid.RowCount := 5;
end;

procedure AutoClearGrid3(Grid: TAdvStringGrid);
var
    nCol, nRow: integer;
begin
    for nRow := 2 to (Grid.RowCount - 1) do
    begin
        for nCol := 0 to (Grid.ColCount - 1) do
            Grid.Cells[nCol, nRow] := '';
    end;
    Grid.RowCount := 5;
end;



procedure AutoCountRowNumDisplayGrid1(Grid: TAdvStringGrid);
var
    nCol, nRow: integer;
begin
    for nRow := 1 to (Grid.RowCount - 1) do
    begin
        Grid.Cells[0, nRow] := IntToStr(nRow);
    end;
end;


procedure AutoCountRowNumDisplayGrid2(Grid: TAdvStringGrid);
var
    nCol, nRow: integer;
begin
    for nRow := 2 to (Grid.RowCount - 1) do
    begin
        Grid.Cells[0, nRow] := IntToStr(nRow - 1);
    end;
end;


function f_SpaceFillString3(Size: integer; Source: string): string;
var
    Tmp: string;
    i: Integer;
begin
    Tmp := Source;
    for i := 1 to Size - Length(Source) do
        Tmp := '0' + Tmp;
   //Tmp := Tmp + ' ';
    Result := Tmp;
end;

///소수점 반올림...

function KRound(nValue: Double): Double;
var
    nTemp, iResult: Double;
begin
    iResult := 0;
    nTemp := Trunc(nValue);
    nTemp := nValue - nTemp;
    if nTemp >= 0.5 then
        iResult := Trunc(nValue) + 1
    else
        iResult := Trunc(nValue);

    result := iResult;
end;

function nRound(nValue: Integer): Integer;
var
    iResult, nTemp1: Integer;
    nTemp: Double;
begin
    iResult := 0;
    nTemp := nValue mod 10;
    if nTemp1 >= 5 then
        iResult := Trunc(nValue) + 1
    else
        iResult := Trunc(nValue);

    result := iResult;
end;

procedure StringGrid_DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; i_align: integer);
var
    LeftPos: Integer;
    TopPos: integer;
    CellStr: string;
begin
    with TAdvStringGrid(Sender).Canvas do
    begin
        CellStr := TAdvStringGrid(Sender).Cells[ACol, ARow];

        TopPos := ((Rect.Top - Rect.Bottom - TAdvStringGrid(Sender).Canvas.TextHeight(CellStr)) div 2) + Rect.Bottom;

        case i_align of
            1: LeftPos := ((Rect.Right - Rect.Left - TAdvStringGrid(Sender).Canvas.TextWidth(CellStr)) div 2) + Rect.Left;
            2: LeftPos := (Rect.Right - Rect.Left - TAdvStringGrid(Sender).Canvas.TextWidth(CellStr)) +
                Rect.Left - 6;
        else
            LeftPos := Rect.Left + 5;
        end;

        FillRect(Rect);
        TextOut(LeftPos, TopPos, CellStr);
    end;
end;

procedure StringGrid_DrawCell2(Sender: TObject; ACol, ARow: Integer; Rect: TRect; i_align: integer);
var
    LeftPos: Integer;
    TopPos: integer;
    CellStr: string;
begin
    with TStringGrid(Sender).Canvas do
    begin
        CellStr := TStringGrid(Sender).Cells[ACol, ARow];

        TopPos := ((Rect.Top - Rect.Bottom - TStringGrid(Sender).Canvas.TextHeight(CellStr)) div 2) + Rect.Bottom;

        case i_align of
            1: LeftPos := ((Rect.Right - Rect.Left - TStringGrid(Sender).Canvas.TextWidth(CellStr)) div 2) + Rect.Left;
            2: LeftPos := (Rect.Right - Rect.Left - TStringGrid(Sender).Canvas.TextWidth(CellStr)) +
                Rect.Left - 6;
        else
            LeftPos := Rect.Left + 5;
        end;

        FillRect(Rect);
        TextOut(LeftPos, TopPos, CellStr);
    end;
end;

function get_DiffYYMMDD(SValue, EValue: string): string;
var
    CHKDATE, FDATE, TDATE: TDateTime;
    YY1, MM1, DD1, YY2, MM2, DD2: Word;
    W_YY, W_MM, W_DD: LongInt;
    CHK: Integer;
begin

    FDATE := StrToDate2(SValue);
    TDATE := StrToDate2(EValue);

    DecodeDate(FDATE, YY1, MM1, DD1);
    DecodeDate(TDATE, YY2, MM2, DD2);

    CHK := 0;
    if ((MM2 < MM1) or (MM2 = MM1) and (DD2 < DD1)) then
        CHK := 1;
    W_YY := YY2 - YY1 - CHK;

    CHK := 0;
    if (MM2 <= MM1) and (DD2 < DD1) then
        CHK := 11;
    if (MM2 < MM1) and (DD2 >= DD1) then
        CHK := 12;
    if (MM2 > MM1) and (DD2 < DD1) then
        CHK := -1;

    W_MM := MM2 - MM1 + CHK;

    CHK := 0;
    if DD2 < DD1 then
        CHK := 1;

    CHKDATE := EncodeDate(YY2, MM2 - CHK, DD1);

    W_DD := StrToInt(FloatToStr(TDATE - CHKDATE)) + 1;
    Result := f_SpaceFillString3(2, IntToStr(W_YY)) + f_SpaceFillString3(2, IntToStr(W_MM)) + f_SpaceFillString3(2,
        IntToStr(W_DD));
end;

function Replace(AText: string;
    ATargetStr: string;
    AChangeStr: string): string;
var
    Idx: integer;
    sSaveStr: string;
begin
    if (ATargetStr = '') and // TARGET과 바꿀문자가 않들어온경우 모든공백을 TRIM
        (AChangeStr = '') then
        for Idx := 1 to Length(AText) do
        begin
            if AText[Idx] <> ' ' then
            begin
                sSaveStr := sSaveStr + Copy(AText, Idx, 1);
            end;
        end
    else
        for Idx := 1 to Length(AText) do
        begin
            begin
                if AText[Idx] = ATargetStr then
                    sSaveStr := sSaveStr + AChangeStr
                else
                    sSaveStr := sSaveStr + Copy(AText, Idx, 1);
            end;
        end; // FOR BEGIN - END
    Result := sSaveStr;
end;

function DBGridToTxt_XLS(DBGrid: TDBGrid; Option: Integer; File_nm: string): Boolean;
var
   //  ExcelObj, TmpVar: Variant;
    Curr_Pos: TBookmark;
    TxtFile: TextFile;
    Col: Integer;
    TmpFileNm: string;
   //  S:String;
begin
    Result := True;

    SaveDlg := TSaveDialog.Create(Application);
    SaveDlg.InitialDir := 'C:\My Documents';
    SaveDlg.DefaultExt := 'Microsoft Excel 통합문서(*.xls)';
    SaveDlg.Filter := 'Microsoft Excel 통합문서(*.xls)|*.xls';

    SaveDlg.FileName := File_nm;
    if not SaveDlg.Execute then
        Exit;
    TmpFileNm := Copy(SaveDlg.FileName, 1, Pos('.', SaveDlg.FileName) - 1);

    try
        AssignFile(TxtFile, saveDlg.FileName);
      //AssignFile(TxtFile, ExtractFilePath(saveDlg.FileName) + TmpFileNm + '.xls');
        Rewrite(TxtFile);

        with DBGrid do
        begin
            DataSource.DataSet.DisableControls;

            if Option = 1 then
            begin
                for Col := 0 to Columns.Count - 1 do
                begin
                    if Columns[Col].Visible then
                        Write(TxtFile, Columns[Col].Title.Caption + Char(VK_TAB));
                end;
                Write(TxtFile, #13);
            end;

            Curr_Pos := DataSource.DataSet.GetBookmark;
            DataSource.DataSet.First;
            while not DataSource.DataSet.Eof do
            begin
                for Col := 0 to Columns.Count - 1 do
                begin
                    if Columns[Col].Visible then
                        Write(TxtFile, Columns[Col].Field.AsString + Char(VK_TAB));
                end;
                Write(TxtFile, #13);
                DataSource.DataSet.Next;
            end;

            DataSource.DataSet.GotoBookmark(Curr_Pos);
            DataSource.DataSet.FreeBookmark(Curr_Pos);
            DataSource.DataSet.EnableControls;

        end;

        CloseFile(TxtFile);
        if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
            ShellExecute(Application.MainForm.Handle, PChar('OPEN'), PChar(SaveDlg.FileName), '', '', SW_SHOW);
    except
        ShowMessage('자료 생성중 Error가 발생하였습니다.');
        Result := False;
    end;

    SaveDlg.Free;
end;

procedure GridToExcel1(aGrid: TAdvStringGrid);
var
    XL, XArr, XTitle: Variant;
    oldExist: Boolean;
    rcnt, i1, i2: Integer;
    ColNM, ColTitle: TStringList;
begin
   if aGrid.RowCount <= 1 then exit;
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;
   if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
   begin
      try
         XL := CreateOLEObject('Excel.Application');
         oldExist := False;
      except
         MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
         Exit;
      end;
   end;
   try
      with aGrid do
      begin
         XArr := VarArrayCreate([1, ColCount], VarVariant);
         Application.ProcessMessages;
         XL.Visible := False;
         XL.WorkBooks.Add;          // 무조건 생성 시키는 걸로 변경...

         XTitle := VarArrayCreate([1, ColCount], VarVariant); //타이틀 처리변수
         XArr := VarArrayCreate([1, ColCount], VarVariant);   //데이타 처리변수
         Application.ProcessMessages;

         XL.Visible := False;

         for rcnt:=0 to ColCount-1 do
         begin
            if ColWidths[rcnt] <> 0 then
               XTitle[rcnt+1] := Cells[rcnt, 0];
         end;

         try      //타이틀처리
            if (64 + rcnt) <= 89 then
            begin
               XL.Range['A1', RATC(rcnt) + '1'].Value := XTitle;
            end
            else begin
               XL.Range['A1', 'A' + RATC(rcnt mod 25) + '1'].Value := XTitle;
            end;
         except
         end;

         for i1:=1 to RowCount do   //row
         begin
            for i2:=1 to ColCount do //col
            begin
               try
                  if (i2 = 1) and (Trim(Cells[1, i1]) = '합       계') then
                     XArr[i2] := ''
                  else begin
                     if ColWidths[i2-1] = 0 then
                        XArr[i2] := ''
                     else
                        XArr[i2] := Cells[i2-1, i1];
                  end;
               except
               end;
            end;
            try
               if (64 + rcnt) <= 89 then
                  XL.Range['A' + IntToStr(i1 + 1), RATC(rcnt) + IntToStr(i1 + 1)].Value := XArr
               else
                  XL.Range['A' + IntToStr(i1 + 1), 'A' + RATC(rcnt mod 25) + IntToStr(i1 + 1)].Value := XArr;
            except
               MessageDlg('Excel이 강제 종료 되었습니다. ', MtWarning, [mbok], 0);
            end;
         end;
      end;
   finally
      try
        //셀 크기 조정
         if (64 + rcnt) <= 89 then
            XL.Range['A1', RATC(rcnt) + IntToStr(i1)].Select
         else
            XL.Range['A1', RATC(rcnt mod 25) + IntToStr(i1)].Select;

         XL.Selection.Columns.AutoFit;
         XL.Range['A1', 'A1'].Select;
      except
      end;
      XL.Visible := True;
   end;
end;


function Lebel_Up_DeptName(sString: string): string;
var
    aQuery: TADOQuery;
    iResult: string;
begin
    try
        iResult := '';
        aQuery := TADOQuery.Create(Application);
        aQuery.Connection := GADMCOS.ADOConn;
        with aQuery do
        begin
            Sql.Clear;
            Sql.ADD(' SELECT LTRIM(SUP_DEPT_CD) SUP_DEPT_CD FROM CCDEPART ');
            Sql.ADD(' WHERE DEPT_CD = ''' + Trim(sString) + ''' ');
            Open;
            iResult := fields[0].AsString;
        end;
    finally
        aQuery.Close;
        aQuery.Free;
    end;
    Result := iResult;
end;

function OCS_DeptName(sString: string): string;
var
    aQuery: TADOQuery;
    iResult: string;
begin
    try
        iResult := '';
        aQuery := TADOQuery.Create(Application);
        aQuery.Connection := GADMCOS.ADOConn;
        with aQuery do
        begin
            Sql.Clear;
            Sql.ADD(' SELECT OCS_DEPT FROM DEPT_CONNECT ');
            Sql.ADD(' WHERE MIS_DEPT = ''' + Trim(sString) + ''' ');
            Open;
            iResult := fields[0].AsString;
        end;
    finally
        aQuery.Close;
        aQuery.Free;
    end;
    Result := iResult;
end;

function gaapoint_maxSeq_Return(sid, sdte: string): Integer;
var
    aQuery: TADOQuery;
    iResult: Integer;
begin
    try
        iResult := 1;
        aQuery := TADOQuery.Create(Application);
        aQuery.Connection := GADMCOS.ADOConn;
        with aQuery do
        begin
            Sql.Clear;
            Sql.ADD(' SELECT MAX(SEQ) FROM GAAPOINT ');
            Sql.ADD(' WHERE ID = ''' + Trim(sid) + ''' ');
            Sql.ADD(' AND   SUBSTRING(DTE,1,4) = ''' + Trim(Copy(sdte, 1, 4)) + ''' ');
            Open;
            iResult := fields[0].AsInteger + 1;
        end;
    finally
        aQuery.Close;
        aQuery.Free;
    end;
    Result := iResult;
end;

function Insert_Checking(YYMM: string): Integer;
var
    iResult: Integer;
    aQuery: TADOQuery;
    CurrDate, compDate: string;
begin
    iResult := 0;
    CurrDate := '';
    try
        aQuery := TADOQuery.Create(Application);
        aQuery.Connection := GADMCOS.ADOConn;
        with aQuery do
        begin
            Sql.Clear;
            Sql.ADD(' SELECT CONVERT(CHAR(6),GETDATE(),112) ');
            Open;
            if Trim(fields[0].AsString) <> '' then
            begin
                CurrDate := fields[0].AsString + '10';
            end;
            if Copy(CurrDate, 1, 6) > Copy(YYMM, 1, 6) then
            begin
                compDate := '';
                Sql.Clear;
                Sql.ADD(' SELECT CONVERT(CHAR(6),DATEADD(MM,+1,CONVERT(DATE,' + QuotedStr(YYMM) + ',112)),112) ');
                Open;
                compDate := Fields[0].AsString + '01';
                Sql.Clear;
                Sql.ADD(' SELECT DATEDIFF(DD,CONVERT(DATETIME, ' + QuotedStr(compDate) + '), CONVERT(DATETIME,' +
                    QuotedStr(CurrDate) + ')) ');
                Open;
                if Fields[0].AsInteger > 10 then
                    iResult := 1;
            end;
        end;
    finally
        aQuery.Close;
        aQuery.Free;
    end;
    result := iResult;
end;

{*******************************************************************************
    함수명 : CDSToExcel
    개  요 : Client Data Set의 자료를 엑셀로 저장한다.
*******************************************************************************}

procedure CDSToExcel(ACDS: TADOQuery);
var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
begin
    oldExist := True;

   //엑셀을 실행
    try
        XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
    except
    end;
    if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
    begin
        try
            XL := CreateOLEObject('Excel.Application');

            oldExist := False;
        except
            MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
            Exit;
        end;
    end;
    try
        with ACDS do
        begin
            DisableControls;

            i := 1;
            ii := 1;
            while i <= FieldCount do
            begin
            // 그리드에 보이는 컬럼 수 조사
                if Hangul_Check_Return(Fields[i - 1].DisplayLabel) then
                    inc(ii)
                else if Fields[i - 1].Visible then
                    Fields[i - 1].Visible := False;

                inc(i);
            end;

         //타이틀 처리변수
            XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
            XArr := VarArrayCreate([1, ii], VarVariant);

            Application.ProcessMessages;

            XL.Visible := False;
         // 무조건 생성 시키는 걸로 변경...
            XL.WorkBooks.Add;
            i := 1;
            ii := 1;
            k := 1;

            while i <= FieldCount do
            begin
            // 그리드에 보이는 컬럼만 추출
                if Fields[i - 1].Visible then
                begin
                    XTitle[ii] := Fields[i - 1].DisplayLabel;
                    Inc(ii);
                end;
                Inc(i);
            end;


         //타이틀처리
            // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경         
            try
              case trunc(ii / 26) of
                0: XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle;
                1: XL.Range['A1', 'A' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                2: XL.Range['A1', 'B' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                3: XL.Range['A1', 'C' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                4: XL.Range['A1', 'D' + CHR(64 + ii mod 26) + '1'].Value := XTitle;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;

            First;
            while not EOF do
            begin
                j := 1;
                jj := 1;
                while j <= FieldCount do
                begin
               // 그리드에 보이는 컬럼만 추출
                    try
                        if Fields[j - 1].Visible then
                        begin
{                        if Fields[j - 1].DataType = ftString then
                            XArr[jj] := '''' + Fields[j - 1].Value // ''''+ Fields[j-1].Value 삭제했음
                        else if Fields[j - 1].DataType = ftFloat then
                            XArr[jj] := Format('%n', [Fields[j - 1].AsFloat])
                        else
}                       if Fields[j - 1].DataType = ftinteger then
                            XArr[jj] := Fields[j - 1].Asinteger
                        else
                            XArr[jj] := Fields[j - 1].AsString;
                            inc(jj);
                        end;
                    except
                  // 행단위 처리시 오류가 발생했을때의 예외사황처리로직...
                    end;
                    Inc(j);
                end;

        // 2008-03-11 ASKII 값을 엑셀컬럼 값으로 받아서 처리...A~Z, AA~AZ, BA~BZ, CA~CZ, DA~DZ 까지 처리 되도록 변경
            try
              case trunc(ii / 26) of
                0: XL.Range['A' + IntToStr(k + 1), CHR(64 + ii) + IntToStr(k + 1)].Value := XArr;
                1: XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                2: XL.Range['A' + IntToStr(k + 1), 'B' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                3: XL.Range['A' + IntToStr(k + 1), 'C' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                4: XL.Range['A' + IntToStr(k + 1), 'D' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;
                else raise Exception.Create('Error 참조');
              end;
            except
            end;


                Next;
                Inc(k);
            end;
        end;

    finally
        try
         //셀 크기 조정
            if (64 + ii) <= 89 then
                XL.Range['A1', CHR(64 + ii) + IntToStr(k)].Select
            else
                XL.Range['A1', CHR(64 + ii mod 25) + IntToStr(k)].Select;

            XL.Selection.Columns.AutoFit;
            XL.Range['A1', 'A1'].Select;
        except
        end;

        ACDS.EnableControls;
        ACDS.First;

        XL.Visible := True;

    end;
end;

{*******************************************************************************
    함수명 : CDSToExcel
    개  요 : Client Data Set의 자료를 엑셀로 저장한다.
*******************************************************************************}

procedure GridToExcel(ACDS: TDBGrid);
var
    XL, XArr, XTitle: Variant;
    i, j, k: Integer;
    ii, jj: Integer;
    oldExist: Boolean;
begin
    oldExist := True;

   //엑셀을 실행
    try
        XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
    except
    end;
    if VarIsEmpty(XL) then {현재 Excel이 실행되어 있지 않을경우 생성 }
    begin
        try
            XL := CreateOLEObject('Excel.Application');

            oldExist := False;
        except
            MessageDlg('Excel이 설치되어 있지 않습니다.', MtWarning, [mbok], 0);
            Exit;
        end;
    end;
    try
        with ACDS do
        begin
            DataSource.DataSet.DisableControls;

            i := 0;
            ii := 1;
            while i <= Columns.Count - 1 do
            begin
            // 그리드에 보이는 컬럼 수 조사
                inc(ii);
                inc(i);
            end;

         //타이틀 처리변수
            XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
            XArr := VarArrayCreate([1, ii], VarVariant);

            Application.ProcessMessages;

            XL.Visible := False;
         {//기존 Excel존재시 Sheet Add,없으면 새로운 페이지 생성
         if oldExist then
            XL.WorkSheets.Add
         else
            XL.WorkBooks.Add; }
         // 무조건 생성 시키는 걸로 변경...
            XL.WorkBooks.Add;
            i := 0;
            ii := 1;
            k := 1;

            while i <= Columns.Count - 1 do
            begin
            // 그리드에 보이는 컬럼만 추출
                XTitle[ii] := Fields[i - 1].DisplayLabel;
                Inc(ii);
                Inc(i);
            end;

         //타이틀처리
            try
                if (64 + ii) <= 89 then
                    XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle
                else
                    XL.Range['A1', 'A' + CHR(64 + ii mod 25) + '1'].Value := XTitle;
            except
            end;

            DataSource.DataSet.First;
            while not DataSource.DataSet.EOF do
            begin
                j := 0;
                jj := 1;
                while j <= Columns.Count - 1 do
                begin
               // 그리드에 보이는 컬럼만 추출
                    try
                        if Fields[j - 1].DataType = ftString then
                            XArr[jj] := '''' + Fields[j - 1].Value // ''''+ Fields[j-1].Value 삭제했음
                        else if Fields[j - 1].DataType = ftFloat then
                            XArr[jj] := Format('%n', [Fields[j - 1].AsFloat])
                        else
                            XArr[jj] := Fields[j - 1].Value;
                        inc(jj);
                    except
                  // 행단위 처리시 오류가 발생했을때의 예외사황처리로직...
                    end;
                    Inc(j);
                end;

            //셀에 값을 넣는다.
            // 셀범위가 A에서 Z범위를 넘거갈경우 AA형태로 바뀌므로..
            // 98(Z)보다 초과되는지 검사후 처리..
                try
                    if (64 + ii) <= 89 then
                        XL.Range['A' + IntToStr(k + 1), CHR(64 + ii) + IntToStr(k + 1)].Value := XArr
                    else
                        XL.Range['A' + IntToStr(k + 1), 'A' + CHR(64 + ii mod 25) + IntToStr(k + 1)].Value := XArr;

                except
                    MessageDlg('Excel이 강제 종료 되었습니다. ', MtWarning, [mbok], 0);
                end;

                DataSource.DataSet.Next;
                Inc(k);
            end;
        end;

    finally
        try
         //셀 크기 조정
            if (64 + ii) <= 89 then
                XL.Range['A1', CHR(64 + ii) + IntToStr(k)].Select
            else
                XL.Range['A1', CHR(64 + ii mod 25) + IntToStr(k)].Select;

            XL.Selection.Columns.AutoFit;
            XL.Range['A1', 'A1'].Select;
        except
        end;

        ACDS.DataSource.DataSet.EnableControls;
        ACDS.DataSource.DataSet.First;

        XL.Visible := True;

    end;
end;

function GridToString_Convert(TGrid: TDBGRid; nRow: Integer = 0): string;
var
    cRow, cCol: Integer;
    sString: string;
begin
    sString := '';
    for cRow := 1 to TGrid.DataSource.DataSet.RecordCount do
    begin
        if nRow = cRow then
        begin
            if TGrid.Columns.Items[0].Field.FieldKind = fkLookup then
                sString := sString + TGrid.Columns.Items[0].Field.KeyFields + '=' + TGrid.Columns.Items[0].Field.DisplayText
                    + ';'
            else
                sString := sString + TGrid.Columns.Items[0].FieldName + '=' + TGrid.Columns.Items[0].Field.DisplayText +
                    ';';
            for cCol := 1 to TGrid.Columns.Count - 1 do
            begin
                if TGrid.Columns.Items[cCol].Field.FieldKind = fkLookup then
                    sString := sString + TGrid.Columns.Items[cCol].Field.KeyFields + '=' +
                        TGrid.Columns.Items[cCol].Field.DisplayText + ';'
                else
                    sString := sString + TGrid.Columns.Items[cCol].FieldName + '=' +
                        TGrid.Columns.Items[cCol].Field.DisplayText + ';';
            end;
            sString := sString + 'phone=;';
            Break;
        end;
    end;
    Result := sString;
end;

// IsDBCSLeadByte()는 double byte character set(DBCS) 의 lead byte인지 감사합니다
// 첫글자가 한글이냐..영문이냐..

function Hangul_Check_Return(sValue: string): Boolean;
var
    i: Integer;
begin
   //if (IsDBCSLeadByte(Byte(sValue[1]))) then
   //   Result := True
   //else
   //   Result := False;
    if sValue[1] in ['a'..'z', 'A'..'Z'] then
        Result := False
    else
        Result := True;
end;

procedure Prc_DateType_FormatSetting;
begin
    DateSeparator := '-';
    ShortTimeFormat := 'hh:nn:ss';
    LongTimeFormat := 'hh:nn:ss';
    ShortDateFormat := 'yyyy-mm-dd';
    LongDateFormat := 'yyyy-mm-dd tt';
    Application.UpdateFormatSettings := False;
end;

function Set_OcsUserData_Update(
    auserid,
    ahname,
    ahosptype,
    anurselvl,
    anurse,
    aworkdept,
    ayyyymmdd,
    agroupw,
    agroupb,
    alicencno,
    ameddept,
    awardno,
    aename: string): Integer;
var
    aQuery: TADOQuery;
    iResult: Integer;
begin
    try
        iResult := 1;
        aQuery := TADOQuery.Create(Application);
        aQuery.Connection := GADMCOS.ADOConn;
        with aQuery do
        begin
            Sql.Clear;
            Sql.ADD(' insert into ocs..cousermt (userid,hname,,hosptype,nurselvl,nurse, ');
            Sql.ADD(' workdept,yyyyymmdd,groupw,groupb,licencno,meddept,ename ) Values ( ');
            Sql.ADD('   :userid,:hname,,:hosptype,:nurselvl,:nurse, ');
            Sql.ADD('   :workdept,:yyyyymmdd,:groupw,:groupb,:licencno,:meddept,:ename ) ');
            Parameters.ParamByName('userid').Value := auserid;
            Parameters.ParamByName('hname').Value := ahname;
            Parameters.ParamByName('hosptype').Value := ahosptype;
            Parameters.ParamByName('nurselvl').Value := anurselvl;
            Parameters.ParamByName('nurse').Value := anurse;
            Parameters.ParamByName('workdept').Value := aworkdept;
            Parameters.ParamByName('yyyyymmdd').Value := ayyyymmdd;
            Parameters.ParamByName('groupw').Value := agroupw;
            Parameters.ParamByName('groupb').Value := agroupb;
            Parameters.ParamByName('licencno').Value := alicencno;
            Parameters.ParamByName('meddept').Value := ameddept;
            Parameters.ParamByName('ename').Value := aename;
            ExecSql;
        end;
    except
        on E: Exception do
        begin
            with aQuery do
            begin
                Sql.Clear;
                Sql.ADD(' update ocs..cousermt set ');
                if Trim(ameddept) <> '' then
                    Sql.ADD(' meddept = ' + QuotedStr(ameddept) + ' , ');
                if Trim(aworkdept) <> '' then
                    Sql.ADD(' workdept = ' + QuotedStr(aworkdept) + ' , ');
                if Trim(ayyyymmdd) <> '' then
                    Sql.ADD(' yyyymmdd = convert(datetime,' + QuotedStr(ayyyymmdd) + ') , ');

                if Trim(agroupw) <> '' then
                    Sql.ADD(' groupw = ' + QuotedStr(agroupw) + ' , ');
                if Trim(agroupb) <> '' then
                    Sql.ADD(' groupb = ' + QuotedStr(agroupb) + ' , ');

                if Trim(anurselvl) <> '' then
                    Sql.ADD(' nurselvl = ' + QuotedStr(anurselvl) + ' , ');
                if Trim(anurse) <> '' then
                    Sql.ADD(' nurse = ' + QuotedStr(anurse) + ' , ');

                Sql.ADD(' WHERE userid = ''' + Trim(auserid) + ''' ');
                ExecSql;
            end;
            aQuery.Close;
            aQuery.Free;
        end;
    end;
    Result := iResult;
end;

function Update_OcsMasterData_Workdept(sid, sdept: string): Integer;
var
    aQuery: TADOQuery;
    iResult: Integer;
    ocsDept: string;
begin
    try
        iResult := 1;
        ocsDept := '';
        ocsDept := OCS_DeptName(sdept);
        aQuery := TADOQuery.Create(Application);
        aQuery.Connection := GADMCOS.ADOConn;
        with aQuery do
        begin
            Sql.Clear;
            Sql.Add('update ocs..cousermt set');
            Sql.Add(' workdept = ' + QuotedStr(ocsDept) + ', ');
            Sql.Add(' meddept  = ' + QuotedStr(ocsDept) + ' ');
            Sql.ADD('where userid = ' + QuotedStr(sid) + ' ');
            ExecSql;
        end;
    except on E: Exception do
        begin
            iResult := -1;
        end;
    end;
    aQuery.Destroy;
    Result := iResult;
end;

function Update_licencno_Master(sid, slicen: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' UPDATE GAINSAMT SET LICNO = ' + QuotedStr(slicen) + ' ');
        Sql.Add(' WHERE ID = ' + QuotedStr(slicen) + ' ');
        ExecSql
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Get_SYS_DATE;
var
   ADOQuery : TADOQuery;
begin
   try
      ADOQuery := TADOQuery.Create(Application);
      ADOQuery.Connection := GADMCOS.ADOConn;
      with ADOQuery do
      begin
         Close;
         Sql.Clear;
         Sql.Text := 'SELECT CONVERT(VARCHAR(10), GETDATE(), 112), Str_replace(CONVERT(VARCHAR(10), GETDATE(), 102), ''.'', ''-'')';
         Open;
         First;
         Result := Fields[1].AsString;        // 2004-04-20
         Close;
      end;
   finally
      ADOQuery.Free;
   end;
end;

function Get_Wrok_YYYY(FINDTE, LINDTE: string): Integer;
var
    wADOQuery: TADOQuery;
    iResult: Integer;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(YY, CONVERT(DATETIME, ' + QuotedStr(Trim(FINDTE))
            + '),CONVERT(DATETIME, ' + QuotedStr(Trim(LINDTE)) + '))) ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


function Get_Wrok_Month(FINDTE, LINDTE: string): Integer;
var
    wADOQuery: TADOQuery;
    iResult: Integer;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(MM, CONVERT(DATETIME, ' + QuotedStr(Trim(FINDTE))
            + '),CONVERT(DATETIME, ' + QuotedStr(Trim(LINDTE)) + '))) ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


function Get_Wrok_Date(FINDTE, LINDTE: string): Integer;
var
    wADOQuery: TADOQuery;
    iResult: Integer;
begin
    iResult := 0;
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEDIFF(DD, CONVERT(DATETIME, ' + '''' + Trim(FINDTE) +
            '''),CONVERT(DATETIME, ' + ''''
            + Trim(LINDTE) + '''))) ');
        Open;
        iResult := Fields[0].AsInteger;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


function Get_Add_DATE(DTE, Add_Value: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '19990101';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(DD, ' + Trim(Add_Value) + ', CONVERT(DATETIME, ' + QuotedStr(Trim(DTE)) + ',112)),112) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


function Get_Add_YYYY(DTE, Add_Value: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '19990101';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CONVERT(VARCHAR(8), DATEADD(YY, ' + Trim(Add_Value) + ', CONVERT(DATETIME, ' + QuotedStr(Trim(DTE)) + ',112)),112) ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


function Insert_OcsMasterData_Checking(sid: string): Integer;
var
    aQuery: TADOQuery;
    iResult: Integer;
begin
    try
        iResult := 1;
        aQuery := TADOQuery.Create(Application);
        aQuery.Connection := GADMCOS.ADOConn;
        with aQuery do
        begin
            Sql.Clear;
            Sql.Add('select distinct userid from ocs..cousermt ');
            Sql.ADD('where userid = ' + QuotedStr(sid) + ' ');
            Open;
            if RecordCount < 0 then
                iResult := -1;
        end;
    except on E: Exception do
        begin
            iResult := -1;
        end;
    end;
    aQuery.Destroy;
    Result := iResult;
end;

// Value의 값을 소숫점 이하 Dot 자리수에서 오림하여 문자열로 Return 하기

function CeilFloatStr(Value: extended; Dot: integer): string;
var
    sZero: string;
begin
    Result := '0.0';

    if Dot < 1 then
        Exit;

    Value := Trunc(Value * Power(10, Dot));
    if Dot > 1 then
        Value := Ceil(Value / 10)
    else
        Value := (Value / 10);
    Value := Value / Power(10, (Dot - 1));
    sZero := MekeZeroStr(Dot - 1);
    Result := FormatFloat('###0.' + sZero, Value);
end;

// Value의 값을 소숫점 이하 Dot 자리수에서 오림하여 실수로 Return 하기

function CeilFloat(Value: extended; Dot: integer): extended;
var
    sZero: string;
begin
    Result := 0.0;

    if Dot < 1 then
        Exit;

    Value := Trunc(Value * Power(10, Dot));
    if Dot > 1 then
        Value := Ceil(Value / 10)
    else
        Value := (Value / 10);
    Value := Value / Power(10, (Dot - 1));
    sZero := MekeZeroStr(Dot - 1);
    Result := StrToFloat(FormatFloat('###0.' + sZero, Value));
end;

// ZeroCnt 만큼 '0'문자 만들기

function MekeZeroStr(ZeroCnt: integer): string;
var
    i: integer;
begin
    Result := '';
    for i := 1 to ZeroCnt do
        Result := Result + '0';
end;


function Return_Jobtype_cd(sid: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT JOBTYPE_CD + ''/'' + JOBTYPE_NAME JOBTYPE_NAME FROM GAINSAMT_VIEW ');
        Sql.Add(' WHERE ID = ' + QuotedStr(sid) + ' ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;


function Return_Posrk_cd(sid: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT POSRK_CD + ''/'' + POSRK_NAME POSRK_NAME FROM GAINSAMT_VIEW ');
        Sql.Add(' WHERE ID = ' + QuotedStr(sid) + ' ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function Return_Master_id(sid: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT ID + ''/'' + NM NAME FROM GAINSAMT ');
        Sql.Add(' WHERE ID = ' + QuotedStr(sid) + ' ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;




function Return_Duty_cd(sid: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        Sql.Add(' SELECT CU_DUTY_CD FROM GBSALBCT ');
        Sql.Add(' WHERE ID = ' + QuotedStr(sid) + ' ');
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;



function Return_Master_cd(ccd, codgubn,Key_Value: string): string;
var
    wADOQuery: TADOQuery;
    iResult: string;
begin
    iResult := '0';
    wADOQuery := TADOQuery.Create(Application);
    wADOQuery.Connection := GADMCOS.ADOConn;
    with wADOQuery do
    begin
        Sql.Clear;
        if Key_Value = 'C' then
        begin
            Sql.Add(' SELECT CCD  CCD FROM CCCODEST ');
            Sql.Add(' WHERE CODNAME = ' + QuotedStr(ccd) + ' ');
            Sql.Add('   AND CODEGUBN = ' + QuotedStr(codgubn) + ' ');
        end
        else
        begin
            Sql.Add(' SELECT CCD + ''/'' + CODNAME NAME FROM CCCODEST ');
            Sql.Add(' WHERE CCD = ' + QuotedStr(ccd) + ' ');
            Sql.Add('   AND CODEGUBN = ' + QuotedStr(codgubn) + ' ');
        end;
        Open;
        iResult := Fields[0].AsString;
    end;
    wADOQuery.Destroy;
    Result := iResult;
end;

function RATC(Asc: Integer): String;
const
  ALPACNT = 26;
var
  tmpi: Integer;
begin
   Result := '';
   tmpi   := Trunc(Asc / (ALPACNT+1));

   if tmpi > 0 then
      Result := CHAR(64+ (tmpi));

   Result := Result + CHAR(64 + (Asc-(tmpi*ALPACNT)));
end;

procedure Split(S, Delimiter: string; Strings: TStrings);
var
    Token: string;
    iPos: integer;
begin
    iPos := Pos(Delimiter, S);
    while iPos > 0 do
    begin
        Token := Copy(S, 1, iPos - 1);
        Strings.Add(Token);
        Delete(S, 1, iPos);
        iPos := Pos(Delimiter, S);
    end;
    if Trim(S) <> '' then
        Strings.Add(S);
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

end.

