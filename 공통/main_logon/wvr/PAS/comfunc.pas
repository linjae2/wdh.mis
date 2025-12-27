unit ComFunc;

interface

uses
  SysUtils, Forms, Windows, Controls, Messages, Classes, Graphics, Dialogs,
  StdCtrls, ExtCtrls, Buttons, ComCtrls, Inifiles, Math, Variants, Registry;

type
  TServerType = (stReal, stTest);

function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
function IsError(AStr: string): Boolean;
function IsRpcError(AStr: string): Boolean;
function ComboBox_FindItem(AComboBox: TCustomComboBox; AFindStr: string; AStrLen: Integer): Boolean;
function ListBox_FindItem(AListBox: TListBox; AFindStr: string; AStrLen: Integer): Boolean;
procedure ModalessMsg(AText: string; AFlag: integer);
procedure ShowModalessmsg(AText: string);
procedure CloseModalessmsg();
function Get_Age(AFromDate: TDate; AToDate: TDate): Integer;
function Find_Code_Global_Variant(in_code: string;
  in_codeset: variant;
  in_codename: variant;
  var out_codename: string): Boolean;
function Change_String(Str: string): string;
function Resize_Row_Fixel(Str: string; Row_Max: Integer; Unit_Row_Height: Integer;
  Default_Row_Height: Integer): Integer;

function Is_LeapYear(AYear: Integer): Boolean;
function Days_PerMonth(AYear, AMonth: Integer): Integer;
function Round_pos(Amount: Real; Pos: Integer): Real;
function round_10(in_number: double): Integer;
function Trunc_pos(Amount: Real; Pos: Integer): Real;
function Trunc_10(Amount: Real): Real;
function Ceil_pos(Amount: Real; Pos: Integer): Real;
function KRound(Amount: Real; Pos: Integer): Integer;
function KTrunc(Amount: Real; Pos: Integer): Integer;
function KCeil(Amount: Real; Pos: Integer): Integer;
procedure Env_Read;
function Date_diff(frdt, todt: TDateTime): Integer;
function atoi(const S: string): Integer;
function atof(const S: string): Double;
//function ExecNewProcess(ProgramName,command: String): Longint;

function strcmp(const Source, Target: string): Boolean;
function strcmpi(const Source, Target: string): Integer;

procedure strcpy(var Target: string; const Source: string);
procedure strcat(var Target: string; const Source: string);

function substr(const Source: string; const iFrom, iTo: Integer): string;

function ExecNewProcess(ProgramName: string): Longint;

function GetTempDir(): string;

procedure begin_work();
procedure commit_work();
procedure abort_work();
procedure SetDateTimeFormat();

procedure AddDBServerToSybaseIni();
function GetSybaseIniFileName(): TFileName;

procedure SaveConfigFile(isReal: Boolean);

var
  res: Longint;
  rv: integer;
  msg: array[0..200] of char;
  g_userid: string;
  g_username: string;
  g_password: string;
  g_Groupw: string;
  g_Groupb: string;
  g_Secret: string;
  g_hosptype: string;
  g_ExecName: Variant;
  g_ExecDesc: Variant;
  g_IpAddr: string;
  g_WorkGroup: string;
  g_ComputerName: string;
  g_Grade: string;
  g_Pwupdtt: string;
  g_Workdept: string;
  g_SelectedMeddept: string;

  av_DCCODE, av_DCCODENM: Variant; // 감액사유
  av_MEDDEPT, av_MEDDEPTNM: Variant; // 입원과
  av_PATTYPE, av_PATTYPNM: Variant; // 환자유형
  av_TYPECD, av_TYPECDNM: Variant; // 유형보조
  av_ARVPATH, av_ARVPATHNM: Variant; // 도착경로
  av_ADMPATH, av_ADMPATHNM: Variant; // 입원경로
  av_IDENTITY, av_IDENTITYNM: Variant; // 자격확인

  g_CONNECT: string;
  g_LPT: string;
  g_COM: string;
  g_PREVIEW: string;

  msg_error: string;
  NotInitialized: Boolean;
  OriginServerName: string;
  isRealServer: Boolean;   // 운영서버인가 개발서버인가?    

resourcestring
  DOWNLOAD_INI = '..\cfg\Download.ini';
  UPDATE_INI = '..\cfg\Update.ini';
  INI_FILENAME = '..\cfg\ocs.ini';
  CONFIG_FILENAME = '..\cfg\Connect.cfg';

  LOGONDLL = '..\dll\logon.dll';
  POSDLL   = '..\dll\posdll.dll';
  ABOUTDLL = '..\dll\aboutdll.dll';
  TEST_SERVER_NAME = 'ocs_Dev';
  TEST_SERVER_ADDRESS = '172.16.90.235,5000';

implementation

uses uModalessMsg, uDM;

function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
var
  i_text, i_caption: array[0..100] of char;
begin
  strpcopy(i_text, Text);
  strpcopy(i_caption, Caption);
  result := Application.MessageBox(i_text, i_caption, Flags);
end;

function IsError(AStr: string): Boolean;
begin
  if res < 0 then
  begin
    Screen.Cursor := crDefault;
    Application.MessageBox(PChar('sql_error = ' + inttostr(res) + #13 + msg_error),
      PChar('DB ERROR: ' + AStr),
      MB_OK + MB_ICONERROR);
    result := True;
    exit;
  end;

  result := False;

end;

function IsRpcError(AStr: string): Boolean;
begin
  {
  if dce_errnum <> 0 then
  begin
     rv := dce_error(msg);
     Screen.Cursor := crDefault;
     MyMessageBox(msg,'TCP Error ' + AStr,mb_OK);
     result := True;
     exit;
  end;
  }

  //if res <> 0 then
  if res < 0 then
  begin
    Screen.Cursor := crDefault;
    Application.MessageBox(PChar('Return Code = ' + inttostr(res) + #13 + msg_error),
      PChar('Function Error! ' + AStr),
      MB_OK + MB_ICONERROR);
    {
    MyMessageBox('Return Code = ' + inttostr(res),
                 'Function Error! ' + AStr,mb_OK);
    }
    result := True;
    exit;
  end;

  result := False;
end;

function ComboBox_FindItem(AComboBox: TCustomComboBox; AFindStr: string; AStrLen: Integer): Boolean;
var
  i: integer;
begin
  result := False;
  for i := 0 to AComboBox.Items.Count - 1 do
    if Copy(AComboBox.Items[i], 0, AStrLen) = AFindStr then
    begin
      AComboBox.ItemIndex := i;
      result := True;
    end;
end;

function ListBox_FindItem(AListBox: TListBox; AFindStr: string; AStrLen: Integer): Boolean;
var
  i: integer;
begin
  result := False;
  for i := 0 to AListBox.Items.Count - 1 do
    if Copy(AListBox.Items[i], 0, AStrLen) = AFindStr then
    begin
      AListBox.ItemIndex := i;
      result := True;
    end;
end;

procedure ModalessMsg(AText: string; AFlag: integer);
begin
  fModalessMsg.Timer.Enabled := False;

  fModalessMsg.MultiLinePanelMSG.Caption := AText;
  fModalessMsg.SpeedButtonOK.Visible := AFlag <> 1;
  fModalessMsg.Timer.Enabled := AFlag = 1;
  fModalessMsg.Show;
  fModalessMsg.Update;
end;

procedure ShowModalessmsg(AText: string);
begin
  fModalessMsg.Timer.Enabled := False;

  fModalessMsg.MultiLinePanelMSG.Caption := AText;
  fModalessMsg.SpeedButtonOK.Visible := False;
  fModalessMsg.Show;
  fModalessMsg.Update;
end;

procedure CloseModalessmsg();
begin
  fModalessmsg.Close();
end;

function Get_Age(AFromDate: TDate; AToDate: TDate): Integer;
var
  from_year, from_month, from_day, to_year, to_month, to_day: Word;
  age: integer;
begin
  DecodeDate(AFromDate, from_year, from_month, from_day);
  DecodeDate(AToDate, to_year, to_month, to_day);

  if (AFromDate > AToDate) then
  begin
    result := -1;
    exit;
  end;

  if (from_year = to_year) then
  begin
    result := 0;
    exit;
  end;

  age := to_year - from_year - 1;
  if (from_month = to_month) then
  begin
    if (from_day <= to_day) then
      inc(age);
  end
  else if (from_month < to_month) then
    inc(age);

  result := age;

end;

function Find_Code_Global_Variant(in_code: string;
  in_codeset: variant;
  in_codename: variant;
  var out_codename: string): Boolean;
var
  i: integer;
begin
  result := False;
  for i := 0 to VarArrayHighBound(in_codeset, 1) - 1 do
  begin
    //       showmessage(in_codeset[i]);
    if in_codeset[i] = in_code then
    begin
      out_codename := in_codename[i];
      result := True;
      exit;
    end;
  end;
end;

function Change_String(Str: string): string;
var
  Key: Char;
  O_Str: string;
  I: Integer;
begin

  O_Str := '';

  for I := 1 to Length(Str) do
  begin

    Key := Str[I];

    if (Key <> #13) and (Key <> #10) then
      O_Str := O_Str + Key;

  end;

  Result := O_Str;

end;

function Resize_Row_Fixel(Str: string; Row_Max: Integer; Unit_Row_Height: Integer;
  Default_Row_Height: Integer): Integer;
var
  I_UNIT: Integer;
begin
  if (Str = '') then
    Result := Default_Row_Height
  else
  begin
    I_UNIT := KTrunc((Length(Str) / Row_Max), 0);
    if ((Length(Str) mod Row_Max) > 0) then
      I_UNIT := I_UNIT + 1;
    Result := (I_UNIT - 1) * Unit_Row_Height + Default_Row_Height;
  end;
end;

function Is_LeapYear(AYear: Integer): Boolean;
begin
  Result := (AYear mod 4 = 0) and ((AYear mod 100 <> 0) or (AYear mod 400 = 0));
end;

function Days_PerMonth(AYear, AMonth: Integer): Integer;
const
  DaysInMonth: array[1..12] of Integer = (31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31);
begin
  Result := DaysInMonth[AMonth];
  if (AMonth = 2) and IsLeapYear(AYear) then
    Inc(Result); { leap-year Feb is special }
end;

procedure Env_Read;
var
  S_LPT, S_CONNECT, S_COM, S_PREVIEW: string;
  T_CUSTOMER_DISPLAY, T_PRINT, Sections: TStringList;
  Ini: TIniFile;
  I: integer;
begin
  Ini := TIniFile.Create(ExtractFilePath(Application.ExeName) + INI_FILENAME);
  try
    Sections := nil;
    T_CUSTOMER_DISPLAY := nil;
    T_PRINT := nil;

    Sections := TStringList.Create;
    T_CUSTOMER_DISPLAY := TstringList.Create;
    T_PRINT := TstringList.Create;
    try
      Sections.LoadFromFile(ExtractFilePath(Application.ExeName) + INI_FILENAME);
      I := Sections.Count;

      if I = 0 then
      begin
        showmessage('INI File Not Found.');
        Application.Terminate;
      end;

      Ini.ReadSectionValues('CUSTOMER_DISPLAY', T_CUSTOMER_DISPLAY);

      if (T_CUSTOMER_DISPLAY.Count < 3) then
      begin
        Ini.WriteString('CUSTOMER_DISPLAY', 'COM', 'COM1');
        Ini.WriteString('CUSTOMER_DISPLAY', 'CONNECT', 'YES');
        Ini.WriteString('CUSTOMER_DISPLAY', 'LPT1', 'YES');
      end;

      Ini.ReadSectionValues('CUSTOMER_DISPLAY', T_CUSTOMER_DISPLAY);

      S_COM := Copy(T_CUSTOMER_DISPLAY[0], 1, Pos('=', T_CUSTOMER_DISPLAY[0]) - 1);
      S_COM := Ini.ReadString('CUSTOMER_DISPLAY', S_COM, '');

      S_CONNECT := Copy(T_CUSTOMER_DISPLAY[1], 1, Pos('=', T_CUSTOMER_DISPLAY[1]) - 1);
      S_CONNECT := Ini.ReadString('CUSTOMER_DISPLAY', S_CONNECT, '');

      S_LPT := Copy(T_CUSTOMER_DISPLAY[2], 1, Pos('=', T_CUSTOMER_DISPLAY[2]) - 1);
      S_LPT := Ini.ReadString('CUSTOMER_DISPLAY', S_LPT, '');

      Ini.ReadSectionValues('PRINT', T_PRINT);

      S_PREVIEW := Copy(T_PRINT[0], 1, Pos('=', T_PRINT[0]) - 1);
      S_PREVIEW := Ini.ReadString('PRINT', S_PREVIEW, '');

      g_CONNECT := S_CONNECT;
      g_LPT := S_LPT;
      g_COM := S_COM;
      g_PREVIEW := S_PREVIEW;
    finally
      if Sections <> nil then
        Sections.Free;
      if T_CUSTOMER_DISPLAY <> nil then
        T_CUSTOMER_DISPLAY.Free;
      if T_PRINT <> nil then
        T_PRINT.Free;
    end;
  finally
    Ini.Free;
  end;
end;

function Round_pos(Amount: Real; Pos: Integer): Real;
var
  i, j: Integer;
  aamount: Real;
begin
  if (Amount >= 0) then
  begin
    j := 1;
  end
  else
  begin
    j := -1;
  end;

  if (Pos < 0) or
    (Pos > 11) then
  begin
    result := 0;
  end
  else
  begin

    aamount := Abs(amount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount * 10);
    end;

    if (aamount - trunc(aamount) = 0.5) then
    begin
      aamount := aamount + 0.1;
    end;

    aamount := Round(aamount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount / 10);
    end;

    result := aamount * j;
  end;

end;

function round_10(in_number: double): Integer;
var
  i: Integer;
begin
  if in_number > 0 then
    i := 1
  else
    i := -1;

  in_number := Abs(in_number);

  if frac(in_number / 10) >= 0.5 then
    Result := (trunc(in_number / 10) + 1) * 10
  else
    Result := (trunc(in_number / 10)) * 10;

  Result := Result * i;
end;

function Trunc_pos(Amount: Real; Pos: Integer): Real;
var
  i, j: Integer;
  aamount: Real;
begin
  if (Amount >= 0) then
  begin
    j := 1;
  end
  else
  begin
    j := -1;
  end;

  if (Pos < 0) or
    (Pos > 11) then
  begin
    result := 0;
  end
  else
  begin

    aamount := Abs(amount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount * 10);
    end;

    aamount := Trunc(aamount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount / 10);
    end;

    result := aamount * j;
  end;

end;

function Trunc_10(Amount: Real): Real;
begin
  Result := Trunc(Amount / 10);

  Result := Result * 10;
end;

function Ceil_pos(Amount: Real; Pos: Integer): Real;
var
  i, j: Integer;
  aamount: Real;
begin
  if (Amount >= 0) then
  begin
    j := 1;
  end
  else
  begin
    j := -1;
  end;

  if (Pos < 0) or
    (Pos > 11) then
  begin
    result := 0;
  end
  else
  begin

    aamount := Abs(amount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount * 10);
    end;

    aamount := Ceil(aamount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount / 10);
    end;

    result := aamount * j;
  end;

end;

function KRound(Amount: Real; Pos: Integer): Integer;
var
  i, j: Integer;
  aamount: Integer;
begin
  if (Amount >= 0) then
  begin
    j := 1;
  end
  else
  begin
    j := -1;
  end;

  amount := Abs(amount);

  if (Pos < 0) or
    (Pos > (Trunc(amount) div 10)) then
  begin
    result := 0;
  end
  else
  begin

    for i := 0 to Pos - 1 do
    begin
      amount := (amount / 10);
    end;

    if (amount - trunc(amount) = 0.5) then
    begin
      amount := amount + 0.1;
    end;

    aamount := Round(amount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount * 10);
    end;

    result := aamount * j;
  end;

end;

function KTrunc(Amount: Real; Pos: Integer): Integer;
var
  i, j: Integer;
  aamount: Integer;
begin
  if (Amount >= 0) then
  begin
    j := 1;
  end
  else
  begin
    j := -1;
  end;

  amount := Abs(amount);

  if (Pos < 0) or
    (Pos > (Trunc(amount) div 10)) then
  begin
    result := 0;
  end
  else
  begin

    for i := 0 to Pos - 1 do
    begin
      amount := (amount / 10);
    end;

    aamount := Trunc(amount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount * 10);
    end;

    result := aamount * j;
  end;

end;

function KCeil(Amount: Real; Pos: Integer): Integer;
var
  i, j: Integer;
  aamount: Integer;
begin
  if (Amount >= 0) then
  begin
    j := 1;
  end
  else
  begin
    j := -1;
  end;

  amount := Abs(amount);

  if (Pos < 0) or
    (Pos > (Trunc(amount) div 10)) then
  begin
    result := 0;
  end
  else
  begin

    for i := 0 to Pos - 1 do
    begin
      amount := (amount / 10);
    end;

    aamount := Ceil(amount);

    for i := 0 to Pos - 1 do
    begin
      aamount := (aamount * 10);
    end;

    result := aamount * j;
  end;

end;

function strcmp(const Source, Target: string): Boolean;
begin
  Result := AnsiCompareText(Source, Target) <> 0;
end;

function strcmpi(const Source, Target: string): Integer;
begin
  Result := AnsiCompareText(Source, Target);
end;

procedure strcpy(var Target: string; const Source: string);
begin
  Target := Source;
end;

procedure strcat(var Target: string; const Source: string);
begin
  Target := Target + Source;
end;

function substr(const Source: string; const iFrom, iTo: Integer): string;
begin
  Result := Copy(Source, iFrom, iTo);
end;

function ExecNewProcess(ProgramName: string): Longint;
var
  StartInfo: TStartupInfo;
  ProcInfo: TProcessInformation;
begin
  FillChar(StartInfo, SizeOf(TStartupInfo), #0);
  FillChar(ProcInfo, SizeOf(TProcessInformation), #0);
  StartInfo.cb := SizeOf(TStartupInfo);

  if CreateProcess(nil, PChar(ProgramName), nil, nil, False,
    CREATE_NEW_PROCESS_GROUP + NORMAL_PRIORITY_CLASS, nil, nil, StartInfo,
    ProcInfo) then
    Result := ProcInfo.hProcess
  else
    Result := 0;
end;

function Date_diff(frdt, todt: TDateTime): Integer;
var
  fromdate: TTimeStamp;
  todate: TTimeStamp;

begin

  fromdate := DateTimeToTimeStamp(frdt);
  todate := DateTimeToTimeStamp(todt);

  Result := todate.Date - fromdate.Date + 1;
end;

function atoi(const S: string): Integer;
begin
  Result := StrToIntDef(S, 0)
end;

function atof(const S: string): Double;
begin
  Result := StrToFloatDef(S, 0);
end;

function GetTempDir(): string;
var
  TempDir: array[0..MAX_PATH] of Char;
begin
  Result := '';
  if GetTempPath(MAX_PATH, @TempDir) <> 0 then
  begin
    Result := string(TempDir);
    if Result[Length(Result)] <> '\' then
      Result := Result + '\';
  end;
end;

procedure begin_work();
begin
  commit_work();

  with DM.Database1 do
    StartTransaction();
end;

procedure commit_work();
begin
  with DM.Database1 do
  begin
    if not InTransaction then
      Exit;

    Commit();
  end;
end;

procedure abort_work();
begin
  with DM.Database1 do
  begin
    if not InTransaction then
      Exit;

    Rollback();
  end;
end;

procedure SetDateTimeFormat();
begin
  DateSeparator := '/';
  ShortTimeFormat := 'hh:nn:ss';
  LongTimeFormat := 'hh:nn:ss';
  ShortDateFormat := 'yyyy/mm/dd';
  LongDateFormat := 'yyyy/mm/dd tt';
  Application.UpdateFormatSettings := False;
end;

procedure AddDBServerToSybaseIni();
var
  Ini: TIniFile;
  cfgList: TStringList;
  SybaseIniName: string;
  tmpServerAddress: string;
begin
  {
  SybaseIniName := GetSybaseIniFileName();

  cfgList := TStringList.Create();
  try
    cfgList.LoadFromFile(ExtractFilePath(Application.ExeName) + CONFIG_FILENAME);

    tmpServerAddress := cfgList.Values['HOST NAME'];
    OriginServerName := cfgList.Values['SERVER NAME'];

    Ini := TIniFile.Create(SybaseIniName);
    try
      Ini.WriteString(OriginServerName, 'master', 'TCP,' + tmpServerAddress);
      Ini.WriteString(OriginServerName, 'query', 'TCP,' + tmpServerAddress);

      Ini.WriteString(TEST_SERVER_NAME, 'master', 'TCP,' + TEST_SERVER_ADDRESS);
      Ini.WriteString(TEST_SERVER_NAME, 'query', 'TCP,' + TEST_SERVER_ADDRESS);
    finally
      Ini.Free;
    end;
  finally
    cfgList.Free;
  end;
  }
end;

function GetSybaseIniFileName(): TFileName;
var
  reg: TRegistry;
  SybaseIniDir: string;
begin
  reg := TRegistry.Create();
  try
    reg.RootKey := HKEY_LOCAL_MACHINE;
    reg.OpenKey('Software\Sybase\Setup', False);
    SybaseIniDir := reg.ReadString('SYBASE')
  finally
    reg.Free;
  end;

  if SybaseIniDir = '' then
  begin
    if FileExists('C:\Sybase\ini\sql.ini') then
      SybaseIniDir := 'C:\Sybase\'
    else
      raise Exception.Create('Sybase Interfaces file not found.');
  end;

  SybaseIniDir := Trim(SybaseIniDir);

  if SybaseIniDir = '' then
    raise Exception.Create('Sybase Interfaces file not found.');

  if not DirectoryExists(SybaseIniDir) then
    raise Exception.Create('Sybase Interfaces file not found.');

  if SybaseIniDir[Length(SybaseIniDir)] <> '\' then
    SybaseIniDir := SybaseIniDir + '\';

  Result := SybaseIniDir + 'ini\sql.ini';
  if not FileExists(Result) then
    raise Exception.Create('Sybase Interfaces file not found.');
end;

procedure SaveConfigFile(isReal: Boolean);
var
  ResourceStream: TResourceStream;
  tmpName: String;
begin
  if isReal then tmpName := 'CONNECT_REAL' else tmpName := 'CONNECT_TEST';

  ResourceStream := TResourceStream.Create(HInstance, tmpName, RT_RCDATA);
  try
    ResourceStream.SaveToFile(ExtractFilePath(Application.ExeName)+'..\cfg\Connect.cfg');
  finally
    ResourceStream.Free;
  end;
end;

var
  MutHandle, tmpAppHandle: THandle;
  UniqueAppStr: PChar = 'wvr';

initialization
{$IFNDEF DEV}
  MutHandle := OpenMutex(MUTEX_ALL_ACCESS, False, UniqueAppStr);
  if MutHandle = 0 then
    CreateMuTex(nil, False, UniqueAppStr);
  if MutHandle <> 0 then
  begin
    tmpAppHandle := FindWindow('TApplication', PChar('서울대학교 치과병원 종합의료정보 시스템'));
    if tmpAppHandle > 0 then
    begin
      if IsIconic(tmpAppHandle) then
        ShowWindow(tmpAppHandle, SW_RESTORE);
      SetForegroundWindow(tmpAppHandle);
    end;
    NotInitialized := True;
    Exit;
  end;
{$ENDIF}

  isRealServer := True;
  AddDBServerToSybaseIni();
  SaveConfigFile(isRealServer);

  SetDateTimeFormat();
end.


