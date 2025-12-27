unit DLLUnit;

interface

uses Forms, SysUtils, BDE;

  { Logon.dll 함수 Wrapping }
  function LoginWrite(const ModuleName: String; var LoginTime: String): Boolean;
  function LogoutWrite(const ModuleName, LoginTime: String): Boolean;

  { Logon.dll 함수 선언 }
  {
  function Check_User(AppHwnd: THandle; DBHandle: HDBIDb; var UserId: string; var UserName: string;
    var Password: string; var Grade: string;
    var Hosptype: string; var Groupw: string;
    var Groupb: string; var Secret: string;
    var Pwupdtt: string): Boolean; stdcall; external '..\dll\Logon.dll';
  function Check_User_Pass(AppHwnd: THandle; DBHandle: HDBIDb; var UserId: string;
    var UserName: string; var Password: string; var Grade: string; var Hosptype: string;
    var Groupw: string; var Groupb: string; var Secret: string;
    var Pwupdtt: string): Boolean; stdcall; external '..\dll\Logon.dll';
  function LogIn(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName, UserIp, PCName: String;
    var LoginTime: String): Boolean; stdcall; external '..\dll\Logon.dll';
  function LogOut(AppHwnd: THandle; DBHandle: hDBIDb; const UserID, AppName,
    LoginTime: String): Boolean; stdcall; external '..\dll\Logon.dll';
  }

implementation

uses comfunc, DataModuleUnit, Variants;

function LGN_DTA_SYSDATE_QRY01(var sysdate: Variant): LongInt;
var
  i: Integer;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'SELECT convert(char(10), getdate(), 111)+'' ''+convert(char, getdate(), 108) '
      );
      try
        Open();
        Result := RecordCount;
        if Result > 0 then begin
          sysdate := VarArrayCreate([0, Result-1], varVariant);
          for i := 0 to Result -1 do begin
            sysdate[i] := Fields[0].AsString;

            Next();
          end;
        end;
      except
        on E: Exception do
          Result := -1;
      end;
    finally
      Close();
    end;
  end;
end;

function LGN_DTA_COLGHIST_INS01(i_userid,
  i_rtbl,
  i_userip,
  i_pcname,
  i_lstlogdt: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'INSERT INTO colghist ' +
        '           (userid, ' +
        '            lstlogdt, ' +
        '            rtbl, ' +
        '            userip, ' +
        '            pcname) ' +
        '  VALUES(:i_userid, ' +
        '         convert(datetime, :i_lstlogdt), ' +
        '         :i_rtbl, ' +
        '         :i_userip, ' +
        '         :i_pcname) '
      );
      ParamByName('i_userid').Value := i_userid;
      ParamByName('i_lstlogdt').Value := i_lstlogdt;
      ParamByName('i_rtbl').Value := i_rtbl;
      ParamByName('i_userip').Value := i_userip;
      ParamByName('i_pcname').Value := i_pcname;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do
          Result := -1;
      end;
    finally
      Close();
    end;
  end;
end;

function LGN_DTA_COLGHIST_UPD01(i_userid,
  i_rtbl,
  i_lstlogdt: String): LongInt;
begin
  with DM.Query1 do begin
    Close();
    try
      SQL.Clear();
      SQL.Add(
        'UPDATE colghist ' +
        '  SET todate = getdate() ' +
        '  WHERE userid = :i_userid ' +
        '    AND rtbl = :i_rtbl ' +
        '    AND lstlogdt = convert(datetime, :i_lstlogdt) '
      );
      ParamByName('i_userid').Value := i_userid;
      ParamByName('i_rtbl').Value := i_rtbl;
      ParamByName('i_lstlogdt').Value := i_lstlogdt;
      try
        ExecSQL();

        Result := 1;
      except
        on E: Exception do
          Result := -1;
      end;
    finally
      Close();
    end;
  end;
end;

function LoginWrite(const ModuleName: String; var LoginTime: String): Boolean;
var
  v_sysdate: Variant;
begin
  res := LGN_DTA_SYSDATE_QRY01(v_sysdate);
  if IsError('LGN_DTA_SYSDATE_QRY01') then Exit;

  LoginTime := v_sysdate[0];

  res := LGN_DTA_COLGHIST_INS01(g_userid, ModuleName, g_ipaddr, g_ComputerName,
                      LoginTime);
  if IsError('LGN_DTA_COLGHIST_INS01') then Exit;

  Result := True;

  {
  Result := Login(Application.Handle, DM.Database1.Handle, g_UserId, ModuleName, g_IpAddr,
                    g_ComputerName, LoginTime);
  }
end;

function LogoutWrite(const ModuleName, LoginTime: String): Boolean;
begin
  res := LGN_DTA_COLGHIST_UPD01(g_userid, ModuleName, LoginTime);
  if IsError('LGN_DTA_COLGHIST_UPD01') then Exit;

  Result := True;
  //Result := Logout(Application.Handle, DM.Database1.Handle, g_userid, ModuleName, LoginTime);
end;

end.
