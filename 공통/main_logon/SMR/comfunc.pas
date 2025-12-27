unit ComFunc;

interface

uses
  SysUtils, Forms, Windows, Controls, Messages, Classes, Graphics, Dialogs,
  StdCtrls, ExtCtrls, Buttons, ComCtrls, Inifiles, Variants, BDE,
  Grids;

procedure initialize_errcode;
function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
function IsError(AStr: string): Boolean;
function IsRpcError(AStr: string; rows: Integer): Boolean;
function ComboBox_FindItem(AComboBox: TCustomComboBox; AFindStr: string; AStrLen: Integer):
  Boolean;
function ListBox_FindItem(AListBox: TListBox; AFindStr: string; AStrLen: Integer): Boolean;
function Get_Age(AFromDate: TDate; AToDate: TDate): Integer;
function Round_Pos(i_value: Real; i_Pos: integer): Real;
function Find_Code_Global_Variant(in_code: string;
  in_codeset: variant;
  in_codename: variant;
  var out_codename: string): Boolean;
procedure Env_Read;
function Get_Code_APOFM910(in_code: variant;
  in_codename: variant;
  var out_code: string;
  var out_codename: string;
  window_top: integer;
  window_left: integer;
  window_width: Integer = -1;
  window_height: Integer = -1): Boolean;

procedure GridQuickSort(Grid: TStringGrid; nCol: Integer; nStart, nEnd: Integer);

procedure SortStringgrid(Grid: TStringGrid; byColumn: LongInt;
  ascending: Boolean);

function Check_User(AppHwnd: THandle; DBHandle: hDBIDb; var UserId: string; var UserName: string;
  var Password: string; var Grade: string;
  var Hosptype: string; var Groupw: string;
  var Groupb: string; var Secret: string;
  var Pwupdtt: string): Boolean; stdcall;
{far; }external '..\dll\Logon.dll';

function Check_User_Pass(AppHwnd: THandle; DBHandle: hDBIDb; var UserId: string; var UserName:
  string;
  var Password: string; var Grade: string;
  var Hosptype: string; var Groupw: string;
  var Groupb: string; var Secret: string;
  var Pwupdtt: string): Boolean; stdcall;
{far; }external '..\dll\Logon.dll';
function LogIn(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName, UserIp, PCName: string;
  var LoginTime: string): Boolean; stdcall;
external '..\dll\Logon.dll';
function LogOut(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName,
  LoginTime: string): Boolean; stdcall;
external '..\dll\Logon.dll';

var
  res: Longint;
  rv: integer;
  msg: array[0..200] of char;
  g_userid: string;
  g_password: string;
  g_username: string;
  g_hosptype: string;
  g_PREVIEW: string;
  g_ExecName: Variant;
  g_ExecDesc: Variant;
  g_Groupw: string;
  g_Groupb: string;
  g_Secret: string;
  g_workdept: string;

  g_IpAddr,
    g_WorkGroup,
    g_ComputerName,
    g_LoginTime: string;

  av_errcode, av_errmsg: Variant;

  msg_error: string;

  NotInitialized: Boolean;

const
  VCF_FORMULA2x = 1;
  VCF_EXCEL4 = 2;
  VCF_TABBEDTEXT = 3;
  VCF_EXCEL5 = 4;
  VCF_FORMULA = 5;
  VCF_TABBEDTEXTVALUE = 6;

implementation

uses apoum910;

procedure initialize_errcode;
begin
  av_errcode := VarArrayCreate([0, 5], varVariant);
  av_errmsg := VarArrayCreate([0, 5], varVariant);

  av_errcode[0] := -3621;
  av_errmsg[0] := '이미 입력된 자료를 입력하였습니다.';

  av_errcode[1] := -257;
  av_errmsg[1] := '입력된 값의 길이가 너무큽니다.';
end;

function MyMessageBox(Text, Caption: string; Flags: Longint): Integer;
var
  i_text, i_caption: array[0..100] of char;
begin
  strpcopy(i_text, Text);
  strpcopy(i_caption, Caption);
  result := Application.MessageBox(i_text, i_caption, Flags);
end;

function IsError(AStr: string): Boolean;
var
  i: integer;
  s_errmsg: string;
  outvars: Variant;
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

  if res < 0 then begin
    Screen.Cursor := crDefault;

    {if res = -3621 then
    begin
       adhoc('select @@error',outvars);

       s_errmsg := '';
       for i:=0 to 1 do
          if av_errcode[i] = outvars[0] then
             s_errmsg := av_errmsg[i];

       MyMessageBox('sql_error = ' + inttostr(outvars[0]) + chr(13) + s_errmsg ,
                    'DB ERROR ' + AStr ,mb_OK);
       result := True;
       exit;
    end;}

    s_errmsg := '';
    for i := 0 to 1 do
      if av_errcode[i] = res then
        s_errmsg := av_errmsg[i];

    Application.MessageBox(PChar('다음에서 오류가 발생하여 작업이 중지되었습니다.'#13#13 +
      'sql_error = ' + inttostr(res) + chr(13) + msg_error),
      PChar('DB ERROR: ' + AStr), MB_OK + MB_ICONERROR);
    (*
    MyMessageBox('sql_error = ' + inttostr(res) + chr(13) + msg_error{s_errmsg},
                 'DB ERROR: ' + AStr , MB_OK+MB_ICONERROR);
    *)
    result := True;
    exit;
  end;

  result := False;
end;

function IsRpcError(AStr: string; rows: Integer): Boolean;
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

  if rows < 0 then begin
    Screen.Cursor := crDefault;
    MyMessageBox('Return Code = ' + inttostr(rows) + #13 + msg_error,
      'Function Error! ' + AStr, mb_OK);
    result := True;
    exit;
  end;

  result := False;
end;

function ComboBox_FindItem(AComboBox: TCustomComboBox; AFindStr: string; AStrLen: Integer):
  Boolean;
var
  i: integer;
begin
  Result := False;
  for i := 0 to AComboBox.Items.Count - 1 do
    if Copy(AComboBox.Items[i], 1, AStrLen) = AFindStr then begin
      AComboBox.ItemIndex := -1;
      AComboBox.ItemIndex := i;
      Result := True;
    end;

  if not Result then
    AComboBox.ItemIndex := -1;
end;

function ListBox_FindItem(AListBox: TListBox; AFindStr: string; AStrLen: Integer): Boolean;
var
  i: integer;
begin
  result := False;
  for i := 0 to AListBox.Items.Count - 1 do
    if Copy(AListBox.Items[i], 0, AStrLen) = AFindStr then begin
      AListBox.ItemIndex := -1;
      AListBox.ItemIndex := i;
      result := True;
    end;
end;

function Get_Age(AFromDate: TDate; AToDate: TDate): Integer;
var
  from_year, from_month, from_day, to_year, to_month, to_day: Word;
  age: integer;
begin
  DecodeDate(AFromDate, from_year, from_month, from_day);
  DecodeDate(AToDate, to_year, to_month, to_day);

  if (AFromDate > AToDate) then begin
    result := -1;
    exit;
  end;

  if (from_year = to_year) then begin
    result := 0;
    exit;
  end;

  age := to_year - from_year - 1;
  if (from_month = to_month) then begin
    if (from_day <= to_day) then inc(age);
  end
  else if (from_month < to_month) then
    inc(age);

  result := age;

end;

procedure Env_Read;
var
  S_PREVIEW: string;
  T_PRINT, Sections: TstringList;
  Ini: TIniFile;
  I: integer;
begin
  Ini := TIniFile.Create('..\cfg\ocs.ini');
  Sections := TStringList.Create;
  T_PRINT := TstringList.Create;

  Sections.LoadFromFile('..\cfg\ocs.ini');

  I := Sections.Count;

  if I = 0 then begin
    showmessage('INI File Not Found.');
    Application.Terminate;
  end;

  Ini.ReadSectionValues('PRINT', T_PRINT);
  if T_PRINT.Count = 0 then begin
    Ini.WriteString('PRINT', 'PREVIEW', 'YES');
    S_PREVIEW := 'YES';
  end
  else begin
    S_PREVIEW := Copy(T_PRINT[0], 1, Pos('=', T_PRINT[0]) - 1);
    S_PREVIEW := Ini.ReadString('PRINT', S_PREVIEW, '');
  end;

  g_PREVIEW := S_PREVIEW;
end;

function Find_Code_Global_Variant(in_code: string;
  in_codeset: variant;
  in_codename: variant;
  var out_codename: string): Boolean;
var
  i: integer;
begin
  result := False;
  for i := 0 to VarArrayHighBound(in_codeset, 1) - 1 do begin
    //       showmessage(in_codeset[i]);
    if in_codeset[i] = in_code then begin
      out_codename := in_codename[i];
      result := True;
      exit;
    end;
  end;
end;

function Round_Pos(i_value: Real; i_Pos: integer): Real;
var
  Temp, i: Integer;
  Temp1: Real;
  TAG: string;
begin
  if (i_value >= 0) then
    TAG := '1'
  else
    TAG := '2';

  i_value := ABS(i_value);

  for i := 0 to i_Pos - 1 do begin
    i_value := i_value * 10;
  end;

  temp1 := i_value;

  if ((temp1 - Round(i_value)) = 0.5) or ((temp1 - Round(i_value)) = -0.5) then begin
    temp1 := temp1 + 0.1;
  end;

  Temp := Round(temp1);

  i_value := Temp;

  for i := 0 to i_Pos - 1 do begin
    i_value := i_value / 10;
  end;

  if (TAG = '2') then
    result := -1 * i_value
  else
    result := i_value;
end;

function Get_Code_APOFM910(in_code: variant;
  in_codename: variant;
  var out_code: string;
  var out_codename: string;
  window_top: integer;
  window_left: integer;
  window_width: Integer = -1;
  window_height: Integer = -1): Boolean;
var
  i: integer;
begin
  result := False;
  if ((VarArrayHighBound(in_code, 1) - 1) >= 0) then begin
    for i := 0 to VarArrayHighBound(in_code, 1) do
      APOFM910.ListBoxCODE.Items.Add(in_code[i] + '  ' + in_codename[i]);
    APOFM910.ListBoxCODE.ItemIndex := 0;
    APOFM910.Top := window_top;
    APOFM910.Left := window_left;
    if window_width > -1 then
      APOFM910.Width := window_width;
    if window_height > -1 then
      APOFM910.Height := window_height;
    if out_code <> '' then
      APOFM910.ItemIndex := APOFM910.ListBoxCODE.Items.IndexOf(out_code);

    APOFM910.ShowModal;
    if (APOFM910.sw = 'Y') then begin
      Exit;
    end;
    out_code := in_code[APOFM910.ItemIndex];
    out_codename := in_codename[APOFM910.ItemIndex];
    result := True;
  end
  else begin
    MessageBox(Application.Handle, PChar('내용이 없습니다!'),
      PChar('코드 선택'), MB_OK + MB_ICONEXCLAMATION);
    exit;
  end;
end;

type
  TMagicGrid = class(TStringGrid);

procedure GridQuickSort(Grid: TStringGrid; nCol: Integer; nStart, nEnd: Integer);
var
  i, j, k, nCnt: Integer;
  sX: string;
  sCols: TStrings;
begin
  nCnt := Grid.RowCount;
  Grid.RowCount := nCnt + 1;
  Grid.RowHeights[nCnt] := -1;
  sCols := Grid.Cols[nCol];

  repeat
    i := nStart;
    j := nEnd;

    sX := sCols.Strings[(nStart + nEnd) shr 1];
    repeat
      while AnsiCompareStr(sCols.Strings[i], sX) < 0 do
        Inc(i);
      while AnsiCompareStr(sCols.Strings[j], sX) > 0 do
        Dec(j);

      if i <= j then begin
        Grid.Rows[nCnt] := Grid.Rows[i];
        Grid.Rows[i] := Grid.Rows[j];
        Grid.Rows[j] := Grid.Rows[nCnt];

        Inc(i);
        Dec(j);
      end;
    until i > j;

    if nStart < j then GridQuickSort(Grid, nCol, nStart, j);
    nStart := i;

  until i >= nEnd;

  TMagicGrid(Grid).DeleteRow(Grid.RowCount - 1);
end;

procedure SortStringgrid(Grid: TStringGrid; byColumn: LongInt;
  ascending: Boolean);

  procedure ExchangeGridRows(i, j: Integer);
  var
    k: Integer;
  begin
    with Grid do
      for k := 0 to ColCount - 1 do
        Cols[k].Exchange(i, j);
  end;

  procedure QuickSort(L, R: Integer);
  var
    I, J: Integer;
    P: string;
  begin
    repeat
      I := L;
      J := R;
      P := Grid.Cells[byColumn, (L + R) shr 1];
      repeat
        while CompareStr(Grid.Cells[byColumn, I], P) < 0 do
          Inc(I);
        while CompareStr(Grid.Cells[byColumn, J], P) > 0 do
          Dec(J);
        if I <= J then begin
          if I <> J then
            ExchangeGridRows(I, J);
          Inc(I);
          Dec(J);
        end;
      until I > J;
      if L < J then QuickSort(L, J);
      L := I;
    until I >= R;
  end;

  procedure InvertGrid;
  var
    i, j: Integer;
  begin
    i := Grid.Fixedrows;
    j := Grid.Rowcount - 1;
    while i < j do begin
      ExchangeGridRows(I, J);
      Inc(i);
      Dec(j);
    end; { While }
  end;

begin
  Screen.Cursor := crHourglass;
  Grid.Perform(WM_SETREDRAW, 0, 0);
  try
    QuickSort(Grid.FixedRows, Grid.Rowcount - 1);
    if not ascending then
      InvertGrid;
  finally
    Grid.Perform(WM_SETREDRAW, 1, 0);
    Grid.Refresh;
    Screen.Cursor := crDefault;
  end;
end;

const
  UniqueAppStr : PChar = 'SMR';
var
  MutHandle: THandle = 0;
  tmpAppHandle: THandle;

initialization
  MutHandle := OpenMutex(MUTEX_ALL_ACCESS, False, UniqueAppStr);
  if MutHandle = 0 then
    CreateMuTex(nil, False, UniqueAppStr);

  if MutHandle <> 0 then
  begin
    tmpAppHandle := FindWindow('TApplication', '전산 코드 관리');
    if tmpAppHandle > 0 then
    begin
      if IsIconic(tmpAppHandle) then
        ShowWindow(tmpAppHandle, SW_RESTORE);
      SetForegroundWindow(tmpAppHandle);
    end;
    NotInitialized := True;
    Exit;
  end;
  DateSeparator := '/';
  ShortTimeFormat := 'hh:nn:ss';
  LongTimeFormat := 'hh:nn:ss';
  ShortDateFormat := 'YYYY/MM/DD';
  LongDateFormat  := 'YYYY/MM/DD tt'; 

end.

