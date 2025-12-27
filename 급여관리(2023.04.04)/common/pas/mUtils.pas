unit mUtils;

interface

uses
    Windows, SysUtils, ExtCtrls, Forms, comctrls, stdctrls, clipbrd, IniFiles, WinSock, ADODB,
    Controls, dialogs, classes, Graphics, AdvGrid, Grids, DBGrids, Variants, ShlObj, Math,
    DB, ShellAPI, ComObj, AdvCGrid{, AdvGridExcel}, RzRadGrp;

type
    TRpcKind = (Sel, Sel2, Ins, Upd, Del, Chk, Prc);
    TPchar = array[0..256] of char;

    TXSLADDType = (ADDSheet, ADDBook);

var
    RpcErrorMsg: TPchar; // 에러메세지
    RpcErrorNo: integer; // 에러번호
    YY, MM, DD: Word;

function IsPayAdmin(i_id: string): Boolean;

function DupRunChk(AClassName: string): Boolean;

procedure Prc_DateType_FormatSetting;

function OleProvider_Returnn_Value: string;
function DataBaseString_Returnn_Value: string;
function DataBaseString_Returnn_Value2(sValue: string): string;

function DateToStr2(dNow: TDateTime): string;
function StrToDate2(sNow: string): TDateTime;
function IncYearOfLastDay(sNow: TDateTime; sYear: Integer): TDateTime;

function StrToGuString(FDTE, LDTE: string): string;

/// 추가 .....2005,05,13,,MOON
function Cut_10_1(nValue: Double): Double;
function Cut_100_1(nValue: Double): Double;
function Cut_1000_1(nValue: Double): Double;
function Cut_10000_1(nValue: Double): Double;

//권혁준이 추가한 부분
function InsertBar(s_SystemDate: string): string;
function DeleteBar(s_SystemDate: string): string;
function DateToYm(d_SystemDate: TDateTime): string;
function DateToYmd(d_SystemDate: TDateTime): string;
function JobType1Check(nIndex: Integer): string;
function JobType1_3Check(nIndex: Integer): string;
function JobType1_3_NCheck(nIndex: Integer): string;
function JobType1_Idx_Check(nIndex: Integer): Integer;
function YmToYmm(sYear: string; sMon: string): string;
function YmdToYmmdd(sYear: string; sMon: string; sDay: string): string;

//야정호가 추가한 부분
procedure sysDelay(aMs: Longint);
function InsertComma1(s_SystemDate: string): string;
function DeleteComma(sString: string): string;
function InsertComma(sString: string): string;
function DeleteSpace(sString: string): string;
//---------------------------------------------

function DeleteBar1(sString: string): string;

//김대현이 추가한 부분
function fnYYm(sDate: string): string;
function fnRadioValue(rg: TRadioGroup): string;
function fnRadioValue_n(rg: TRzRadioGroup): string;
procedure prProgressAct(GBS: TForm; pn: TPanel; an: TAnimate; lb: TLabel);
procedure prProgressStop(pn: TPanel; an: TAnimate; lb: TLabel);

function fnStrToFloatValue(nValue: string): Variant;
function fnStrToFloatReturnStrValue(nValue: Variant): string;
{Source 숫자 or 문자열에대해 Size 만큼 SPACE 을 문자열의 뒤에 채운다}
function f_SpaceFillString(Size: integer; Source: string): string;
function f_SpaceFillString2(Size: integer; Source: string): string;
function f_SpaceFillString3(Size: integer; Source: string): string;
function f_SpaceFillString4(Size: integer; Source: Variant): string;

procedure AutoSizeGridSync(Grid: TAdvStringGrid);
procedure AutoSizeGridColumnSync(Grid: TAdvStringGrid; column: integer);
procedure AutoClearGridColumnSync(Grid: TAdvStringGrid; TitleCol: integer);
procedure AutoClearGrid2(Grid: TAdvStringGrid);
function MaxRow_Return(Grid: TAdvStringGrid): Integer;

function MakeSpace(Handle: HFont; Width: Integer): string;
function AlignedText(Handle: HFont; sText: string; iWidth: Integer; taType: TAlignment): string;
function GetTextWidth(Handle: HFont; str: string): Integer;

{ 년월의 마지막 일수를 구한다}
function f_DaysPerMonth(AYear, AMonth: Integer): Integer;

function f_Str2Date(ADate, AFormat: string): TDateTime;
// =================================================================================
//  Date간의 일수를 년, 월, 일로 ...
// =================================================================================
procedure f_DateDiff(ADate1, ADate2, AFormat: string; var Years, Months, Days: Word);

{ 윤년인지 Check}
function f_IsLeapYear(AYear: Integer): Boolean;

// 접속한 컴퓨터의 IP를 알아내는 함수
function GetUserIP: string;
// 접속한 컴퓨터의 컴퓨터명을 알아내는 함수
function GetUserHostName: string;

function URound(nValue: LongInt): LongInt;

procedure Split(S, Delimiter: string; Strings: TStrings);

procedure StringGrid_DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; i_align: integer);

function f_IsValidIDCardNo(const Cardno: string): Boolean;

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

function Get_DiffYYMMDD(SValue, EValue: string): string;
function Get_DiffYYMMDD2(SValue, EValue: string): string;

function Month(iDate: TDateTime): Word;
function Day(iDate: TDateTime): Word;
function Year(iDate: TDateTime): Word;

function Replace(AText: string;
    ATargetStr: string;
    AChangeStr: string): string;

function dateDayOfWeek(D: TDateTime): Integer;

function StrToGuString1(DTE: string): string;

function DDRound(nValue: Double): LongInt;
function DRound(nValue: LongInt): LongInt;

function ExtractNm(aString: string): string;

function ExtractCd(aString: string): string;

procedure CDSToExcel(ACDS: TADOQuery; AddNewKind: TXSLADDType = ADDBook); overload;
procedure CDSToExcel(ADBG: TDBGrid; AddNewKind: TXSLADDType = ADDBook); overload;
procedure CDSToExcelCore(ACDS: TADOQuery; AddNewKind: TXSLADDType = ADDBook);

function QryToXLS(aFileName: String; Qry: TADOQuery; advGrid: TAdvStringGrid = nil): Boolean; //// 2008-01-09

function Hangul_Check_Return(sValue: string): Boolean;

procedure SQLWriter(SQL: TStrings; isHidden: Boolean = False); overload;
procedure SQLWriter(DataSet: TADOQuery; isHidden: Boolean = False); overload;
procedure SQLWriter(SQLStatement: string); overload;

procedure Memo_Writer(sid, sMemo_String: string);

procedure Value_Insert(Query: TADOQuery; FieldNo: Integer; var data: Variant);

function CheckJumin(No: string): Boolean;
function MakeJuminCRC(No: string): Char;
function JuminChk2(ssno1: string; ssno2: string): boolean;

// Value의 값을 소숫점 이하 Dot 자리수에서 오림하여 문자열로 Return 하기
function CeilFloatStr(Value: extended; Dot: integer): string;
// Value의 값을 소숫점 이하 Dot 자리수에서 오림하여 실수로 Return 하기
function CeilFloat(Value: extended; Dot: integer): extended;
// ZeroCnt 만큼 '0'문자 만들기
function MekeZeroStr(ZeroCnt: integer): string;


function UserIPExistsINDevIP(asUserIP: string; aArray: array of string): Boolean;

procedure GridToExcel(aGrid: TAdvStringGrid);
function RATC(Asc: Integer): String;


const

    DEVELOPER_COUNT = 33;
    TESTER_COUNT = 5;

    DEVELOPER_IP: array[1..DEVELOPER_COUNT] of string = (
        '172.16.95.64', '172.16.95.65', '172.16.95.66', '172.16.95.67',
        '172.16.95.68', '172.16.95.69', '172.16.95.70', '172.16.95.71',
        '172.16.95.72', '172.16.95.73', '172.16.95.74', '172.16.95.75',
        '172.16.95.76', '172.16.95.77', '172.16.95.78', '172.16.95.79',
        '172.16.95.80', '172.16.95.81', '172.16.95.82', '172.16.95.83',
        '172.16.95.84', '172.16.95.85', '172.16.95.86', '172.16.95.87',
        '172.16.95.88', '172.16.95.89', '172.16.95.90', '172.16.95.91',
        '172.16.95.92', '172.16.95.93', '172.16.95.94', '172.16.95.95',
        '172.16.91.11'
        );

    TESTER_IP: array[1..TESTER_COUNT] of string = (
        '172.16.95.195', '172.16.95.196', '172.16.95.197', '172.16.95.198',
        '172.16.95.199'
        );


var
    sUserId: string;
    gbDebug: Boolean = False;
    sStrName: string;
    sForm: string; //어떤 화면인지 알기 위하여
    chk_form: string;
    st_Approval: TStringList;
    SaveDlg: TSaveDialog;

    m: array[0..11] of byte
    = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);

var
  servername: String;

implementation

uses GBDMT;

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

     with HostEnt^ do begin
          Address := Format('%d.%d.%d.%d', [Byte(h_addr^[0]), Byte(h_addr^[1]), Byte(h_addr^[2]), Byte(h_addr^[3])]);
          Result := Address;
     end;
end;


function UserIPExistsINDevIP(asUserIP: string; aArray: array of string): Boolean;
var
    idx: integer;
begin
    Result := False;
    for idx := 0 to High(aArray) do
    begin
        if SameText(aArray[idx], asUserIP) then
        begin
            Result := True;
            Break;
        end;
    end;
end;


{*******************************************************************************
함 수 명 : SQLWriter(SQL:TStringList)
함수개요 :
작 성 일 : 2005.06.11
수 정 일 :
수정내역 :

procedure SQLWriter(SQL: TStrings); overload;
procedure SQLWriter(DataSet: TADOQuery); overload;
procedure SQLWriter(SQLStatement: string); overload;
*******************************************************************************}

procedure SQLWriter(DataSet: TADOQuery; isHidden: Boolean = False);
var
    SQLStatement: TStringList;
    i: integer;
    ParamName, ParamValue: string;
    OwnerFormInformation: string;
begin

    if not gbDebug then
        Exit;

    SQLStatement := TStringList.Create;
    try
        SQLStatement.Clear;

        try
            if (DataSet.Owner <> nil) and (DataSet.Owner.ClassType = TForm) then
                OwnerFormInformation := '[' + DataSet.Owner.Name + ']' + TForm(DataSet.Owner).Caption;
        except
        end;

        SQLStatement.Add('/********************************************************************/');
        SQLStatement.Add('/* 연결정보 : ' + DataSet.Connection.ConnectionString + '*/');
        SQLStatement.Add('/* 상위폼명 : ' + OwnerFormInformation + '*/');
        SQLStatement.Add('/* 실행시간 : ' + DateTimeToStr(now) + '*/');
        SQLStatement.Add('/*********************************************************************/');

      // 쿼리문장을 가져온다.
        SQLStatement.AddStrings(DataSet.SQL);

      // 인수갯수만큼...
        for i := 0 to DataSet.Parameters.Count - 1 do
        begin
            ParamName := ':' + DataSet.Parameters.Items[i].Name;
         // StringType이면 싱글따옴표를 붙여주도록..
            if DataSet.Parameters.Items[i].DataType in [ftString, ftUnknown, ftMemo, ftFmtMemo, ftWideString] then
                ParamValue := QuotedStr(VarToStr(DataSet.Parameters.Items[i].Value))
            else
                ParamValue := VarToStr(DataSet.Parameters.Items[i].Value);

         // 쿼리문장에 :인수명   형태의 문자열을 실제 값으로 대치한다.
            SQLStatement.CommaText := StringReplace(SQLStatement.CommaText, ParamName, ParamValue, [rfReplaceAll]);
        end;

      // 조합된 쿼리문장을 윈도우 임시 폴더에 저장한다.
        SQLWriter(SQLStatement, isHidden);

    finally
        SQLStatement.Free;
    end;
end;

procedure SQLWriter(SQL: TStrings; isHidden: Boolean = False);
var
    aDir: array[0..255] of Char;
    tempFileName: string;
begin
    if not gbDebug then
        Exit;

    GetTempPath(30, aDir);

    tempFileName := aDir + 'SQL_' + FormatDateTime('yyyyMMddhhmmsszzz', now) + '.sql';

    if FileExists(tempFileName) then
    begin
        sleep(5);
        tempFileName := aDir + 'SQL_' + FormatDateTime('yyyyMMddhhmmsszzz', now) + '.sql';

        if FileExists(tempFileName) then
            DeleteFile(tempFileName);

    end;

    try
        if FileExists(tempFileName) then
            DeleteFile(tempFileName);

        SQL.SaveToFile(tempFileName);

        if not isHidden then
            ShellExecute(Application.MainForm.Handle, 'open', pAnsiChar(tempFileName), nil, nil, SW_NORMAL);

    except
    end;
end;

procedure SQLWriter(SQLStatement: string);
var
    SQL: TStringList;
    aDir: array[0..255] of Char;
    tempFileName: string;
begin
    if not gbDebug then
        Exit;

    GetTempPath(30, aDir);
    tempFileName := aDir + 'SQL_' + FormatDateTime('yyyyMMddhhmmsszzz', now) + '.sql';

    SQL := TStringList.Create;

    SQL.Clear;
    SQL.Add(SQLStatement);

    try
        if FileExists(tempFileName) then
            DeleteFile(tempFileName);

        SQL.SaveToFile(tempFileName);

        ShellExecute(Application.MainForm.Handle, 'open', pAnsiChar(tempFileName), nil, nil, SW_NORMAL);

    finally
        SQL.Free;
    end;
end;

procedure Memo_Writer(sid, sMemo_String: string);
var
    SQL: TStringList;
    aDir: array[0..255] of Char;
    tempFileName: string;
begin
    if not gbDebug then
        Exit;

    GetTempPath(30, aDir);
    tempFileName := aDir + '연말정산_' + Trim(sid) + '-' + FormatDateTime('yyyyMMddhhmmsszzz', now) + '.txt';

    SQL := TStringList.Create;

    SQL.Clear;
    SQL.Add(sMemo_String);

    try
        if FileExists(tempFileName) then
            DeleteFile(tempFileName);

        SQL.SaveToFile(tempFileName);
      //ShellExecute(Application.MainForm.Handle, 'open', pAnsiChar(tempFileName), nil, nil, SW_NORMAL);
    finally
        SQL.Free;
    end;
end;

function dateDayOfWeek(D: TDateTime): Integer;
begin
    Result := Pred(DayOfWeek(D));
end;

///반올림...

function URound(nValue: LongInt): LongInt;
var
    nTemp, nTemp1, iResult: LongInt;
begin
    iResult := 0;
    nTemp1 := 0;
    nTemp := Trunc(nValue / 10) * 10;
    nTemp1 := nValue - nTemp;
    if nTemp1 >= 5 then
        iResult := nTemp + 10
    else
        iResult := nTemp;

    result := iResult;
end;

///무조건 절삭

function DRound(nValue: LongInt): LongInt;
var
    nTemp, nTemp1, iResult: LongInt;
begin
    iResult := 0;
    iResult := Trunc(nValue / 10) * 10;
    result := iResult;
end;

///무조건 절삭

function DDRound(nValue: Double): LongInt;
var
    iResult: Double;
    nTemp, nTemp1: Integer;
begin
    nTemp := 0;
    nTemp1 := 0;
    nTemp := Trunc(nValue * 10);

    if ((nTemp mod 10) > 5) then
        nTemp := nTemp + 10
    else
        nTemp := nTemp - (nTemp mod 10);
    nTemp := Trunc(nTemp / 10);
    result := Trunc(nTemp);
end;

function GetTextWidth(Handle: HFont; str: string): Integer;
var
    DC: HDC;
    SaveFont: HFont;
    TextSize: TSize;
begin
    DC := GetDC(0);
    SaveFont := SelectObject(DC, Handle);
    GetTextExtentPoint32(DC, PChar(str), Length(str), TextSize);
    SelectObject(DC, SaveFont);
    ReleaseDC(0, DC);

    Result := TextSize.cx;
end;

function AlignedText(Handle: HFont; sText: string; iWidth: Integer; taType: TAlignment): string;
begin
    case taType of
        taLeftJustify:
            Result := sText;

        taCenter:
            Result := MakeSpace(Handle, (iWidth - GetTextWidth(Handle, Trim(sText))) div 2) + Trim(sText);

        taRightJustify:
            Result := MakeSpace(Handle, iWidth - GetTextWidth(Handle, Trim(sText))) + TrimLeft(sText);
    end;
end;

function MakeSpace(Handle: HFont; Width: Integer): string;
var
    SpaceWidth: Integer;
    i, cnt: Integer;

begin
    Result := '';
    SpaceWidth := GetTextWidth(Handle, ' ');

    cnt := (Width div SpaceWidth) - 1;
    for i := 0 to cnt do
    begin
        Result := Result + ' ';
    end;
end;



procedure AutoSizeGridSync(Grid: TAdvStringGrid);
var
    i: Integer;
begin
    for i := 0 to Grid.ColCount - 1 do
    begin
        AutoSizeGridColumnSync(Grid, i);
    end;
end;

procedure AutoSizeGridColumnSync(Grid: TAdvStringGrid; column: integer);
var
   i: integer;
   temp: integer;
   max: integer;
begin
     max := 0;
     for i := 0 to (Grid.RowCount - 1) do begin
         // Grid Canvas를 기준으로한 지정한 Column의 각 row의 width중
         // 최대값을 구하여 column의 width로 결정한다
         temp := Grid.Canvas.TextWidth(grid.cells[column, i]);
         if temp > max then
             max := temp;
     end;
     
     Grid.ColWidths[column] := max + Grid.GridLineWidth + 20;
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

function MaxRow_Return(Grid: TAdvStringGrid): Integer;
var
    Result_Row, nRow: integer;
begin
    Result_Row := 1;
    for nRow := 1 to (Grid.RowCount - 1) do
    begin
        if Trim(Grid.Cells[1, nRow]) <> '' then Result_Row := nRow;
    end;
    Result := Result_Row;
end;

procedure AutoClearGridColumnSync(Grid: TAdvStringGrid; TitleCol: integer);
var
    nCol, nRow: integer;
begin
    for nRow := TitleCol + 1 to (Grid.RowCount - 1) do
    begin
        for nCol := 0 to (Grid.ColCount - 1) do
            Grid.Cells[nCol, nRow] := '';
    end;
    for nCol := 0 to (Grid.ColCount - 1) do
    begin
        AutoSizeGridColumnSync(Grid, nCol);
    end;

end;

function f_SpaceFillString(Size: integer; Source: string): string;
var
    Tmp: string;
    i: Integer;
begin
    Tmp := Source;
    for i := 1 to Size - Length(Source) do
        Tmp := ' ' + Tmp;
    Result := Tmp;
end;

function f_SpaceFillString4(Size: integer; Source: Variant): string;
var
    Tmp: string;
    i: Integer;
begin
    try
        Tmp := IntToStr(Source);
    finally
        Tmp := '0';
    end;
    for i := 1 to Size - Length(IntToStr(Source)) do
        Tmp := ' ' + Tmp;
    Result := Tmp;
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

function f_SpaceFillString2(Size: integer; Source: string): string;
var
    Tmp: string;
    i: Integer;
begin
    Tmp := Source;
    for i := 2 to Size - Length(Source) do
        Tmp := Tmp + ' ';
    Result := Tmp;
end;

function DateToStr2(dNow: TDateTime): string;
begin
    Result := DateToStr(dNow);
    Delete(Result, 5, 1);
    Delete(Result, 7, 1);
end;

function StrToDate2(sNow: string): TDateTime;
var
  Year, Month, Day: Word;
begin
  Result := 0;
  if (Length(sNow) <> 8) then raise Exception.Create('날짜 형식의 자리수가 맞지 않습니다.');
  Year    := StrToInt(Copy(sNow, 1, 4));
  Month   := StrToInt(Copy(sNow, 5, 2));
  Day     := StrToInt(Copy(sNow, 7, 2));
  Result  := EncodeDate(Year, Month, Day);
end;

function IncYearOfLastDay(sNow: TDateTime; sYear: Integer): TDateTime;
var
  DayTable: PDayTable;
  Year, Month, Day: Word;
begin
  DecodeDate(sNow, Year, Month, Day);
  Inc(Year, sYear - Year);
  DayTable                  := @MonthDays[IsLeapYear(Year)];
  if Day > DayTable^[Month] then begin
    Day := DayTable^[Month];
    Result := EncodeDate(Year, Month, Day);
  end
  else begin
    Result := EncodeDate(Year, Month, Day) - 1;
  end;
end;

function InsertComma1(s_SystemDate: string): string;
var
    s_date: string;
begin
    s_date := s_SystemDate;
    Insert('.', s_date, 5);
    Insert('.', s_date, 8);
    Result := s_date;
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

function DateToYm(d_SystemDate: TDateTime): string;
begin
    Result := DateToStr(d_SystemDate);
    Delete(Result, 5, 1);
    Result := copy(Result, 1, 4) + '년 ' + copy(Result, 5, 2) + '월 ';
end;

function DateToYmd(d_SystemDate: TDateTime): string;
begin
    Result := DateToStr(d_SystemDate);
    Delete(Result, 5, 1);
    Delete(Result, 7, 1);
    Result := copy(Result, 1, 4) + '년 ' + copy(Result, 5, 2) + '월 ' + copy(Result, 7, 2) + '일';
end;

function JobType1Check(nIndex: Integer): string;
begin
    Result := '';
    case nIndex of
        1: Result := '1';
        2: Result := '2';
        3: Result := '3';
        4: Result := '4';
        5: Result := '5';
    end;
end;

function JobType1_3Check(nIndex: Integer): string;
begin
    Result := '';
    case nIndex of
        0: Result := '1';
        1: Result := '6';        //2에서 6으로 변경 (특수 촉탁직)
        2: Result := '3';
        3: Result := '4';
        4: Result := '5';
        // 2007-10-29 단시간 처우개선 : 단시간II 5번 항목으로 추가..         
    end;
end;

function JobType1_3_NCheck(nIndex: Integer): string;
begin
    Result := '';
    case nIndex of
        0: Result := '1';        // 일반직
        1: Result := '6';        // 특수치료직
        2: Result := '4';        // 단시간(마취과)
        3: Result := '5';        // 단시간
        4: Result := '7';        // 희망근로
        // 2007-10-29 단시간 처우개선 : 단시간II 5번 항목으로 추가..
    end;
end;

function JobType1_Idx_Check(nIndex: Integer): Integer;
begin
    Result := 0;
    case nIndex of
        1: Result := 0;        // 일반직
        6: Result := 1;        // 특수치료직
        4: Result := 2;        // 단시간(마취과)
        5: Result := 3;        // 단시간
        7: Result := 4;        // 희망근로
        // 2007-10-29 단시간 처우개선 : 단시간II 5번 항목으로 추가..
    end;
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

function YmdToYmmdd(sYear: string; sMon: string; sDay: string): string;
begin
   {월의 자릿수가 2자리면서 값이 10보다 작을때 앞에 '0'을 붙여주기 위해}
    if (Length(sMon) = 1) and
        (StrToInt(sMon) < 10) then
        Result := sYear + '0' + sMon
    else
        Result := sYear + sMon;

   {일의 자릿수가 1자리면서 값이 10보다 작을때 앞에 '0'을 붙여주기 위해}
    if (Length(sDay) = 1) and (StrToInt(sDay) < 10) then
        Result := Result + '0' + sDay
    else
        Result := Result + sDay;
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

function fnYYm(sDate: string): string;
begin
    if Length(sDate) = 4 then
        Result := Copy(sDate, 1, 4) + '년'
    else if Length(sDate) >= 5 then
        Result := Copy(sDate, 1, 4) + '년 ' + Copy(sDate, 5, 2) + '월'
    else
        Result := '';
end;

function fnRadioValue(rg: TRadioGroup): string;
begin
    if rg.itemIndex = -1 then
        Result := ''
    else
        Result := rg.items[rg.itemindex];
end;

function fnRadioValue_n(rg: TRzRadioGroup): string;
begin
    if rg.itemIndex = -1 then
        Result := ''
    else
        Result := rg.items[rg.itemindex];
end;

procedure prProgressAct(GBS: TForm; pn: TPanel; an: TAnimate; lb: TLabel);
begin
   (* GBS : 폼의 이름, pn : 패널의 이름, an : 애니메이트 이름,
      lb  : 레이블 이름 *)
   {진행중 패널을 폼의 가운데로}
    pn.Left := (GBS.Width - pn.Width) div 2;
    pn.Top := (GBS.Height - pn.Height) div 2;
   {애니메이트를 진행중 패널의 가운데로}
    an.Left := (pn.Width - an.Width) div 2;
    an.Top := (pn.Height - an.Height) div 2;
    pn.Visible := True;
    an.Visible := True;
    an.BringToFront;
    an.Active := True;
    lb.Enabled := True;
    lb.Visible := True;

    sysDelay(1);
end;

procedure prProgressStop(pn: TPanel; an: TAnimate; lb: TLabel);
begin
    pn.Visible := False;
    an.Visible := False;
    an.Active := False;
    lb.Enabled := False;
    lb.Visible := False;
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



function DeleteSpace(sString: string): string;
var
    sSrc: string;
begin
    sSrc := Trim(sString);
    while Pos(' ', sSrc) <> 0 do
    begin
        sSrc := Copy(sSrc, 1, Pos(' ', sSrc) - 1) + Copy(sSrc, Pos(' ', sSrc) + 1, Length(sSrc));
    end;
    Result := sSrc;
end;


function DeleteBar1(sString: string): string;
var
    sSrc: string;
begin
    sSrc := Trim(sString);
    while Pos('-', sSrc) <> 0 do
    begin
        sSrc := Copy(sSrc, 1, Pos('-', sSrc) - 1) + Copy(sSrc, Pos('-', sSrc) + 1, Length(sSrc));
    end;
    Result := sSrc;
end;

function InsertComma(sString: string): string;
var
    sSrc: string;
    nLen: Integer;
begin
    sSrc := DeleteComma(sString);
    nLen := Length(sSrc);
    sSrc := Format('%m', [StrToFloat(sSrc)]);
    Delete(sSrc, 1, 1);
    if Pos('.', sString) > 0 then
    begin
        sSrc := sSrc + Copy(sString, Pos('.', sString), Length(sString));
    end;
    Result := sSrc;
end;

/// 추가 .....2005,05,13,,MOON
//((x)-(x)%10)

function Cut_10_1(nValue: Double): Double;
var
    mValue: double;
begin
    mValue := (nValue - (nValue / 10));
    Result := mValue;
end;

//((x)-(x)%100)

function Cut_100_1(nValue: Double): Double;
var
    mValue: double;
begin
    mValue := (nValue - (nValue / 100));
    Result := mValue;
end;

//((x)-(x)%1000)

function Cut_1000_1(nValue: Double): Double;
var
    mValue: double;
begin
    mValue := (nValue - (nValue / 1000));
    Result := mValue;
end;

//((x)-(x)%10000)

function Cut_10000_1(nValue: Double): Double;
var
    mValue: double;
begin
    nValue := (nValue - (nValue / 10000));
    Result := mValue;
end;

function fnStrToFloatValue(nValue: string): Variant;
var
    i_Result: Variant;
begin
    if Length(Trim(nValue)) = 0 then
        i_Result := 0
    else
        i_Result := StrToFloat(Trim(nValue));
    Result := i_Result;
end;

function fnStrToFloatReturnStrValue(nValue: Variant): string;
var
    i_Result: string;
    m_Result: double;
begin
    if Length(Trim(nValue)) = 0 then
        i_Result := '0'
    else
    begin
        m_Result := ROUND(StrToFloat(Trim(nValue)));
        i_Result := FloatToStr(m_Result);
    end;
    Result := i_Result;
end;

function f_Str2Date(ADate, AFormat: string): TDateTime;
var
    Loc: Byte;
    Buffer: string;
begin
    if Pos('YYYY', Uppercase(AFormat)) > 0 then
    begin
        Loc := Pos('YYYY', Uppercase(AFormat));
        Buffer := Copy(ADate, Loc, 4) + '-';
    end
    else if Pos('YY', Uppercase(AFormat)) > 0 then
    begin
        Loc := Pos('YY', Uppercase(AFormat));
        Buffer := Copy(ADate, Loc, 2) + '-';
    end
    else
    begin
        Result := 0;
        Exit;
    end;

    if Pos('MM', Uppercase(AFormat)) > 0 then
    begin
        Loc := Pos('MM', Uppercase(AFormat));
        Buffer := Buffer + Copy(ADate, Loc, 2) + '-';
    end
    else
    begin
        Result := 0;
        Exit;
    end;

    if Pos('DD', Uppercase(AFormat)) > 0 then
    begin
        Loc := Pos('DD', Uppercase(AFormat));
        Buffer := Buffer + Copy(ADate, Loc, 2);
    end
    else
    begin
        Result := 0;
        Exit;
    end;

    try
        Result := StrToDate(Buffer);
    except
        Result := 0;
    end;
end;
// =================================================================================
//  Date간의 일수를 년, 월, 일로 ...
// =================================================================================

procedure f_DateDiff(ADate1, ADate2, AFormat: string; var Years, Months, Days: Word);
var
    DtSwap, Date1, Date2: TDateTime;
    Day1, Day2, Month1, Month2, Year1, Year2: Word;
begin
    Date1 := f_Str2Date(ADate1, AFormat);
    Date2 := f_Str2Date(ADate2, AFormat);
    if Date1 > Date2 then
    begin
        DtSwap := Date1;
        Date1 := Date2;
        Date2 := DtSwap;
    end;
    DecodeDate(Date1, Year1, Month1, Day1);
    DecodeDate(Date2, Year2, Month2, Day2);
    Years := Year2 - Year1;
    Months := 0;
    Days := 0;
    if Month2 < Month1 then
    begin
        Inc(Months, 12);
        Dec(Years);
    end;
    Inc(Months, Month2 - Month1);
    if Day2 < Day1 then
    begin
        Inc(Days, f_DaysPerMonth(Year1, Month1));
        if Months = 0 then
        begin
            Dec(Years);
            Months := 11;
        end
        else
            Dec(Months);
    end;
    Inc(Days, Day2 - Day1);
end;

function f_DaysPerMonth(AYear, AMonth: Integer): Integer;
const
    DaysInMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
    Result := DaysInMonth[AMonth];
    if (AMonth = 2) and f_IsLeapYear(AYear) then
        Inc(Result);
end;

// =================================================================================
// =================================================================================

function f_IsLeapYear(AYear: Integer): Boolean;
begin
    Result := (AYear mod 4 = 0) and ((AYear mod 100 <> 0) or (AYear mod 400 = 0));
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
        'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;HA Server Name=172.16.90.232;HA Server Port Address=6000';
    Result := ConnectString;
end;

function DataBaseString_Returnn_Value: string;
var
    MyIniFile: TIniFile;
    CPath, MyDataBaseName: string;
begin
{  if (servername = 'SNUDH') then begin
    Result := 'jmis';
  end else Result := 'tmis';
 }
    CPath := ExtractFilePath(ParamStr(0));

    MyDataBaseName := '';

    MyIniFile := TIniFile.Create('..\cfg\SNUDH.ini');

    with MyIniFile do
    begin
        MyDataBaseName := ReadString('CONNECT', 'DATABASE', '');
    end;


    {
    if pos(GetUserIP, '172.16.95.195,172.16.95.196,172.16.95.197,172.16.95.198,172.16.95.199') > 0 then
    begin
        ShowMessage('품질테스트 팀 권한으로 접속하셨습니다.');
        DataBaseName := 'mis1';
    end;
    }

    MyIniFile.Free;
    Result := MyDataBaseName;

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

// 접속한 컴퓨터의 컴퓨터명을 알아내는 함수

function GetUserHostName: string;
var
    WSAData: TWSAData;
    HostName: string;
begin
    Result := '';
    WSAStartup(2, WSAData);
    SetLength(HostName, 255);

    GetHostname(PChar(HostName), 255);
    Result := HostName;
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

function Get_DiffYYMMDD(SValue, EValue: string): string;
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

    if MM2 - CHK = 0 then
        CHK := CHK - 1;

    CHKDATE := EncodeDate(YY2, MM2 - CHK, DD1);

    W_DD := StrToInt(FloatToStr(TDATE - CHKDATE)) + 1;
    Result := f_SpaceFillString3(2, IntToStr(W_YY)) + f_SpaceFillString3(2, IntToStr(W_MM)) + f_SpaceFillString3(2,
        IntToStr(W_DD));
end;

function Get_DiffYYMMDD2(SValue, EValue: string): string;
var
    CHKDATE, FDATE, TDATE: TDateTime;
    W_YY, W_MM, W_DD: LongInt;
    CHK: INTEGER;
begin

    FDATE := StrToDate2(SValue);
    TDATE := StrToDate2(EValue);

    CHK := 0;
    if (MONTH(TDATE) < MONTH(FDATE)) or ((MONTH(TDATE) = MONTH(FDATE)) and (DAY(TDATE) < DAY(FDATE))) then
    begin
        CHK := 1;
    end;
    W_YY := YEAR(TDATE) - YEAR(FDATE) - CHK;

    CHK := 0;
    if (MONTH(TDATE) <= MONTH(FDATE)) and (DAY(TDATE) < DAY(FDATE)) then
        CHK := 11;
    if (MONTH(TDATE) < MONTH(FDATE)) and (DAY(TDATE) >= DAY(FDATE)) then
        CHK := 12;
    if (MONTH(TDATE) > MONTH(FDATE)) and (DAY(TDATE) < DAY(FDATE)) then
        CHK := -1;
    W_MM := MONTH(TDATE) - MONTH(FDATE) + CHK;

    CHK := 0;
    if DAY(TDATE) < DAY(FDATE) then
        CHK := 1;

    CHKDATE := ENCODEDATE(YEAR(TDATE), MONTH(TDATE) - CHK, DAY(FDATE));

    W_DD := STRTOINT(FLOATTOSTR(TDATE - CHKDATE)) + 1;
    Result := f_SpaceFillString3(2, IntToStr(W_YY)) + f_SpaceFillString3(2, IntToStr(W_MM)) + f_SpaceFillString3(2,
        IntToStr(W_DD));
end;

function Year(iDate: TDateTime): Word;
begin
    DecodeDate(iDate, Result, MM, DD)
end;

function Month(iDate: TDateTime): Word;
begin
    DecodeDate(iDate, YY, Result, DD)
end;

function Day(iDate: TDateTime): Word;
begin
    DecodeDate(iDate, YY, MM, Result)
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

function StrToGuString(FDTE, LDTE: string): string;
var
    nTemp: string;
begin
    nTemp := '';
    nTemp := Copy(FDTE, 1, 4) + '년 ' + Copy(FDTE, 5, 2) + '월 ' + Copy(FDTE, 7, 2) + '일 부터 ' +
        Copy(LDTE, 1, 4) + '년 ' + Copy(LDTE, 5, 2) + '월 ' + Copy(LDTE, 7, 2) + '일 까지 ';
    Result := nTemp;
end;

function StrToGuString1(DTE: string): string;
var
    nTemp: string;
begin
    nTemp := '';
    nTemp := Copy(DTE, 1, 4) + '.' + Copy(DTE, 5, 2) + '.' + Copy(DTE, 7, 2);
    Result := nTemp;
end;

function ExtractNm(aString: string): string;
begin
    Result := Copy(aString, Pos('-', aString) + 1, (Length(aString) - Pos('-', aString)));
end;

function ExtractCd(aString: string): string;
begin
    Result := Copy(aString, 1, Pos('-', aString) - 2);
end;

procedure CDSToExcel(ACDS: TADOQuery; AddNewKind: TXSLADDType = ADDBook);
var
   i: Integer;
begin
   try
      // 인수로 받은 쿼리가 속한 폼의 컴포넌트 갯수만큼 처리한다.
      for i := 0 to TForm(ACDS.Owner).ComponentCount - 1 do
      begin
         // 디비 그리드이면...
         if pos('DBGrid', TForm(ACDS.Owner).Components[i].ClassName) > 0 then
         begin
            // 디비그리드의 데이터소스의 데이터셋이 인수로 넘겨받은 쿼리 컴포넌트이면..
            if SameText(ACDS.Name, TDBGrid(TForm(ACDS.Owner).Components[i]).DataSource.DataSet.Name) then
            begin
               // 인수로 받은 컴포넌트가 속한 디비그리드를 디비그리드로 처리하는 함수로 전달한다.
               CDSToExcel(TDBGrid(TForm(ACDS.Owner).Components[i]), AddNewKind);
               Exit;
            end;
         end;
      end;
   except
   end;
   // 검색에 실패하였거나 찾지 못했으면 쿼리 컴포넌트를 가지고 작업을 수행한다.
   CDSToExcelCore(ACDS, AddNewKind);
end;


{*******************************************************************************
    함수명 : CDSToExcel
    개  요 : Client Data Set의 자료를 엑셀로 저장한다.
*******************************************************************************}

procedure CDSToExcel(ADBG: TDBGrid; AddNewKind: TXSLADDType = ADDBook);
var
    Col: integer;
    sFieldName, sFieldCaption: string;
begin

    for Col := 0 to ADBG.DataSource.DataSet.FieldCount - 1 do
        TADOQuery(ADBG.DataSource.DataSet).Fields.Fields[Col].Visible := False;

    for Col := 0 to ADBG.Columns.Count - 1 do
    begin
        sFieldName := ADBG.Columns.Items[Col].FieldName;
        sFieldCaption := ADBG.Columns.Items[Col].Title.Caption;

        TADOQuery(ADBG.DataSource.DataSet).FieldByName(sFieldName).DisplayLabel := sFieldCaption;
        TADOQuery(ADBG.DataSource.DataSet).FieldByName(sFieldName).Visible := True;
    end;

    CDSToExcelCore(TADOQuery(ADBG.DataSource.DataSet), AddNewKind);
end;

procedure CDSToExcelCore(ACDS: TADOQuery; AddNewKind: TXSLADDType = ADDBook);
var
   XL, XArr, XTitle: Variant;
   i, j, k: Integer;
   ii, jj: Integer;
   oldExist: Boolean;
   sColumnName: string;
begin
   oldExist := True;

   //엑셀을 실행
   try
      XL := GetActiveOLEObject('Excel.Application'); {기존의 Excel instance 인터페이스를 받는다}
   except
   end;

   if VarIsEmpty(XL) then                         {현재 Excel이 실행되어 있지 않을경우 생성 }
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
            // 영문컬럼명이 그대로 있는 컬럼은 visible 속성을 false로 바꿔서 excel로 내보낼때 제외시킨다.

            sColumnName := Fields[i - 1].DisplayLabel;
            if (sColumnName[1] in ['a'..'z', 'A'..'Z']) then
            begin
               sColumnName := GBDMS.getFieldCaption(SQL.Text, Fields[i - 1].FieldName);
               Fields[i - 1].DisplayLabel := sColumnName;

               Fields[i - 1].Visible := not (sColumnName[1] in ['a'..'z', 'A'..'Z']);
            end;

            // 그리드에 보이는 컬럼 수 조사
            if Fields[i - 1].Visible then
               inc(ii);

            inc(i);
         end;

         //타이틀 처리변수
         XTitle := VarArrayCreate([1, ii], VarVariant);
         //데이타 처리변수
         XArr := VarArrayCreate([1, ii], VarVariant);

         Application.ProcessMessages;

         XL.Visible := False;

         //기존 Excel존재시 Sheet Add,없으면 새로운 페이지 생성
{
         if oldExist then
            XL.WorkSheets.Add
         else
            XL.WorkBooks.Add;
}
         // 내보내기할때 기본적으로 엑셀 워크북을 추가하면서 작업한다.
         if AddNewKind = ADDBook then
            XL.WorkBooks.Add
         else
            XL.WorkSheets.Add;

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
         try
            if (64 + ii) <= 89 then
               XL.Range['A1', CHR(64 + ii) + '1'].Value := XTitle
            else
               XL.Range['A1', 'A' + CHR(64 + ii mod 25) + '1'].Value := XTitle;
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
                     if Fields[j - 1].DataType = ftString then
                        XArr[jj] := '''' + Fields[j - 1].Value // ''''+ Fields[j-1].Value 삭제했음
                     else
                        if Fields[j - 1].DataType = ftFloat then
                        XArr[jj] := FormatFloat('#,##0', Fields[j - 1].AsFloat)
                     else
                        XArr[jj] := Fields[j - 1].Value;

                     inc(jj);
                  end;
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


/////////////////////////// 2008-01-09
function QryToXLS(aFileName: String; Qry: TADOQuery; advGrid: TAdvStringGrid = nil): Boolean;
var
  FExcel: Variant;
  FWorkbook: Variant;
  FWorksheet: Variant;
  FArray: Variant;
  s,z: Integer;
  RangeStr: string;
  newbook: Boolean;
  OldCursor: TCursor;
begin
   Result := False;
   if not Qry.Active then exit;

   OldCursor := Screen.Cursor;
   Screen.Cursor := crHourGlass;

   try
     FExcel := CreateOleObject('excel.application');
   except
     Screen.cursor := crDefault;
     raise EAdvGridError.Create('Excel OLE server not found');
     Exit;
   end;

   newbook := True;

   FWorkBook := FExcel.WorkBooks.Add;
   FWorkSheet := FWorkBook.WorkSheets.Add;

   FArray := VarArrayCreate([0, Qry.RecordCount ,0 , Qry.FieldCount - 1],VarVariant);

   for z := 0 to Qry.FieldCount-1 do
   begin
      if advGrid <> nil then
         FArray[0, z] := advGrid.cells[z, 0]
      else
         FArray[0, z] := Qry.Fields[z].DisplayName;

      if Qry.Fields[z].DataType in [ftString] then
         FWorkSheet.Range[CHR(65 + z) + '2', CHR(65 + z) + IntToStr(Qry.RecordCount+1)].NumberFormatLocal := '@';
   end;

   Qry.First;
   for s := 0 to Qry.RecordCount - 1 do
   begin
      for z := 0 to Qry.FieldCount - 1 do
         FArray[s+1, z] := Qry.Fields[z].Value;

      Qry.Next;
   end;

   RangeStr := 'A1:';

   if Qry.FieldCount > 26 then
   begin
     if (Qry.FieldCount) mod 26 = 0 then
     begin
       RangeStr := RangeStr + Chr(Ord('A') - 2 + ((Qry.FieldCount) div 26));
       RangeStr := RangeStr + 'Z';
     end
     else
     begin
       RangeStr := RangeStr + Chr(Ord('A') - 1 + ((Qry.FieldCount) div 26));
       RangeStr := RangeStr + Chr(Ord('A') - 1 + ((Qry.FieldCount) mod 26));
     end;
   end
   else
     RangeStr := RangeStr + Chr(Ord('A') - 1 + (Qry.FieldCount));

   RangeStr := RangeStr + IntToStr(Qry.RecordCount+1);
   FWorkSheet.Range[rangestr].Value := FArray;
   FWorkSheet.Range[rangestr].Select;
   FExcel.Selection.Columns.AutoFit;
   FWorkSheet.Range['A1', 'A1'].Select;


   if newbook then
     FWorkbook.SaveAs(aFileName)
   else
     FWorkbook.Save;

   FExcel.Quit;
   FExcel := unAssigned;
   Screen.Cursor := OldCursor;
   Result := True;
end;
//////////////////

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

procedure Value_Insert(Query: TADOQuery; FieldNo: Integer; var data: Variant);
var
    i: Integer;
begin
    Query.First;
    Data := VarArrayCreate([0, Query.RecordCount], varVariant);

    i := 0;
    repeat
        Data[i] := Query.Fields[FieldNo].AsString;
        inc(i);
        Query.Next;
    until Query.Eof;
end;

//주민등록번호

function f_IsValidIDCardNo(const Cardno: string): Boolean;
var
    CitizenRegNo: string;
    Value: Word;
begin
    Result := False;
    if Length(CardNo) = 14 then
    begin
        CitizenRegNo := CardNo;
        Delete(CitizenRegNo, 7, 1);
    end
    else if Length(Cardno) = 13 then
        CitizenRegNo := CardNo
    else
    begin
        Result := False;
        Exit;
    end;

    Value := (StrToInt(CitizenRegNo[1]) * 2 + StrToInt(CitizenRegNo[2]) * 3 +
        StrToInt(CitizenRegNo[3]) * 4 + StrToInt(CitizenRegNo[4]) * 5 +
        StrToInt(CitizenRegNo[5]) * 6 + StrToInt(CitizenRegNo[6]) * 7 +
        StrToInt(CitizenRegNo[7]) * 8 + StrToInt(CitizenRegNo[8]) * 9 +
        StrToInt(CitizenRegNo[9]) * 2 + StrToInt(CitizenRegNo[10]) * 3 +
        StrToInt(CitizenRegNo[11]) * 4 + StrToInt(CitizenRegNo[12]) * 5) mod 11;

    if Value = 0 then
        Value := 10;

    if (11 - Value) = StrToInt(CitizenRegNo[13]) then
        Result := True
    else
        Result := False;
end;

function CheckJumin(No: string): Boolean;
const
    Weight: packed array[1..12] of Integer =
    (2, 3, 4, 5, 6, 7, 8, 9, 2, 3, 4, 5);
var
    Loop, Sum, Rest: Integer;
begin
    if Length(No) <> 13 then
        Result := False
    else
    try
        Sum := 0;
        for Loop := 1 to 12 do
            Sum := Sum + StrToInt(No[Loop]) * Weight[Loop];
        Rest := 11 - (Sum mod 11);
        if Rest = 11 then
            Rest := 1;
        if Rest = 10 then
            Rest := 0;
        Result := Char(Rest + 48) = No[13];
    except
        Result := False;
    end;
end;

function MakeJuminCRC(No: string): Char;
const
    Weight: packed array[1..12] of Integer =
    (2, 3, 4, 5, 6, 7, 8, 9, 2, 3, 4, 5);
var
    Loop, Sum, Rest: Integer;
begin
    if Length(No) <> 12 then
        Result := '*'
    else
    try
        Sum := 0;
        for Loop := 1 to 12 do
            Sum := Sum + StrToInt(No[Loop]) * Weight[Loop];
        Rest := 11 - (Sum mod 11);
        if Rest = 11 then
            Rest := 1;
        if Rest = 10 then
            Rest := 0;
        Result := Char(Rest + 48);
    except
        Result := '*';
    end;
end;

function JuminChk2(ssno1: string; ssno2: string): boolean;
var
    DateStr, YearStr: string;
    BirthYear: Byte;
    tval: integer;
    tval2: integer;
begin
    try
        tval := StrToInt(ssno1[1]) * 2 + StrToInt(ssno1[2]) * 3 + StrToInt(ssno1[3]) * 4
            + StrToInt(ssno1[4]) * 5 + StrToInt(ssno1[5]) * 6 + StrToInt(ssno1[6]) * 7
            + StrToInt(ssno2[1]) * 8 + StrToInt(ssno2[2]) * 9 + StrToInt(ssno2[3]) * 2
            + StrToInt(ssno2[4]) * 3 + StrToInt(ssno2[5]) * 4 + StrToInt(ssno2[6]) * 5;
        tval2 := 11 - (tval mod 11);

        if (tval2 = 10) then
            tval2 := 0;

        if (tval2 = 11) then
            tval2 := 1;

        if (StrToInt(ssno2[7]) = tval2) and (ssno2[1] in ['1', '2', '3', '4', '5', '6', '7', '8']) then
            Result := True
        else
            Result := False;

        if ((ssno2 = '1000000') or (ssno2 = '2000000') or (ssno2 = '3000000') or (ssno2 = '4000000') or
            (ssno2 = '5000000') or (ssno2 = '6000000') or (ssno2 = '7000000') or (ssno2 = '8000000')) then
        begin
            Result := True;
            Exit;
        end;
    except
        Result := False;
    end;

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

// Value의 값을 소숫점 이하 Dot 자리수에서 오림하여 문자열로 Return 하기

function CeilFloatStr(Value: extended; Dot: integer): string;
var
    sZero: string;
begin
    Result := '0.0';

    if Dot < 1 then
        Exit;

    Value := Trunc(Value * Power(10, Dot));
    Value := Ceil(Value / 10);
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
    Value := Ceil(Value / 10);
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

function DupRunChk(AClassName: string): Boolean;
var
    MuxHandle: THandle;
begin
    MuxHandle := FindWindow(pAnsiChar(AClassName), nil);

    if MuxHandle <> 0 then
    begin
        if (IDYES <> Application.MessageBox('프로그램이 이미 실행중 입니다.' + #10 + '' + #10 +
            '다시 새로운 프로그램을 실행하시겠습니까?' + #10 + '' + #10 +
            '중복실행으로 인한 오류및 시스템 속도저하가 발생할 수 있습니다.',
            '프로그램 실행 경고!', MB_YESNO + MB_DEFBUTTON2 + MB_ICONEXCLAMATION + MB_APPLMODAL)) then
        begin
            Halt;
        end;
    end;
    DupRunChk := True;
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

procedure GridToExcel(aGrid: TAdvStringGrid);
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
            if ColWidths[rcnt] <> 0 then 
            XTitle[rcnt+1] := Cells[rcnt, 0];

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
                  else if ColWidths[i2-1] <> 0 then
                     XArr[i2] := Cells[i2-1, i1];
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

function IsPayAdmin(i_id: string): Boolean;
begin
     //if ((s_UserId = 'D4405') or (s_UserId = 'D0020') or (s_UserId = 'D5025') or (s_UserId = 'D0045')or (s_UserId = 'D9018')) then
//     if (s_Userid = '2009073') or (s_Userid = '2010085') then
//     if (s_Userid = '2015114') or (s_Userid = '2010085') then       //2015.07.16
     if (s_Userid = '2015114') or (s_Userid = '2017147') then       //2016.02.22
        Result := True
     else
         Result := False;
end;

end.

