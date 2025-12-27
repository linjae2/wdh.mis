unit DebugPrint;

interface

uses
   SysUtils, Forms, Windows, Controls, Messages, Classes, Graphics, Dialogs,
   StdCtrls, ExtCtrls, Buttons, ComCtrls, shellapi,
   variants, BDE, SysConst, Math, printers, DB, DBTables,  ADODB,
   WinSock;

type
  TLog = class
  private
  { private declarations }
    WSAData: TWSAData;
    mSocket: Integer;
  public
  { public declarations }
    constructor Create;
    destructor Destroy;
    function sendto(msgType, buf: String): Integer;
  end;

procedure sendLog(const msgType: LongWord; const log: String);
procedure SaveLogFile(msgType, Log: string);
function ADODebug(Query: TAdoQuery): string;
function SQLDebug(Query: TAdoQuery): string; overload;
function SQLDebug(Query: TQuery): string; overload;
function SQLReplace(const S, OldPattern, NewPattern: string): string;

var
  log: TLog;

implementation

procedure sendLog(const msgType: LongWord; const log: String);
var
  WSAData: TWSAData;
  server_addr: TSockAddrIn;
  mSocket, optval: Integer;
  sendMsg: String;
begin
  WSAStartup($101, WSAData);
  mSocket := socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
  optval := 1;
  setsockopt(mSocket, SOL_SOCKET, SO_BROADCAST, @optval, SizeOf(optval));
  server_addr.sin_family := AF_INET;
  server_addr.sin_addr.S_addr := inet_addr('172.16.90.10');
  server_addr.sin_port := htons(60000);

  sendMsg := 'SNUDHLOG' + FormatFloat('0000000000:', msgType) + log;
  sendto(mSocket, pChar(sendMsg)[0], Length(sendMsg), 0, server_addr, SizeOf(server_addr));
  closesocket(mSocket);
  WSACleanup;
end;

procedure SaveLogFile(msgType, Log: string);
var
   LogFile: TextFile;
   LogFilePathName: string;
   CurrentDir: string;
begin
//Log := StringReplace(Log, 'from', #13#10 + 'from', [rfReplaceAll, rfIgnoreCase]);
   CurrentDir := GetCurrentDir + '\log';
   if DirectoryExists(CurrentDir) = False then
   begin
      MkDir(CurrentDir);
   end;

   CurrentDir := CurrentDir + '\' +FormatDateTime('YYYYMMDD', Now);
   if DirectoryExists(CurrentDir) = False then
   begin
      MkDir(CurrentDir);
   end;

   LogFilePathName := CurrentDir + '\' + msgType + '_' + FormatDateTime('YYYYMMDD', Now) + '.log';

   if not FileExists(LogFilePathName) then
   begin
      AssignFile(LogFile, LogFilePathName);
      Rewrite(LogFile);
      closefile(LogFile);
   end;

   AssignFile(LogFile, LogFilePathName);
   Append(LogFile);
   Writeln(LogFile, Log);
   CloseFile(LogFile);
end;

function ADODebug(Query: TAdoQuery): string;
var
   i, n: Integer;
   SQL: string;
   name: string;
   value: string;
begin
   SQL := '';
   for i := 0 to Query.SQL.Count - 1 do
      SQL := SQL + Query.SQL[i] + #13#10;

   if Query.Parameters.Count > 0 then
      for i := 0 to Query.Parameters.Count - 1 do
      begin
         name := string(Query.Parameters.Items[i].Name);

         value := Query.Parameters.Items[i].Value;

         case varType(Query.Parameters.Items[i].Value) of
            varOleStr,
               varString: value := '''' + value + '''';
         end;

         SQL := StringReplace(SQL, ':' + name, value, [rfReplaceAll, rfIgnoreCase]);
      end;
   Result := SQL;
end;

function SQLDebug(Query: TAdoQuery): string;
var
   i, n: Integer;
   SQL: string;
   name: string;
   value: string;
   vType: TVarType;
begin
  SQL := '';
  for i := 0 to Query.SQL.Count - 1 do
    SQL := SQL + Query.SQL[i] + #13#10;

  if Query.Parameters.Count > 0 then
  for i := 0 to Query.Parameters.Count - 1 do begin
    name := string(Query.Parameters.Items[i].Name);

    vType := varType(Query.Parameters.Items[i].Value);

    case vType of
      varEmpty: begin
        value := ':' + name
      end;

      varDate: begin
        value := '''' + FormatDateTime('yyyy.mm.dd hh:nn:ss.zzz', Query.Parameters.Items[i].Value) + '''';
      end;

      varOleStr, varString: begin
          value := '''' + Query.Parameters.Items[i].Value + '''';
      end;

      else begin
        value := Query.Parameters.Items[i].Value;
      end;
    end;

    //SQL := SQLReplace(SQL, name, value, [rfReplaceAll, rfIgnoreCase]);
    SQL := SQLReplace(SQL, name, value);
  end;
  Result := SQL;
end;

function SQLDebug(Query: TQuery): string;
var
   i, n: Integer;
   SQL: string;
   name: string;
   value: string;
   vType: TVarType;
begin
  SQL := '';
  for i := 0 to Query.SQL.Count - 1 do
    SQL := SQL + Query.SQL[i] + #13#10;

  if Query.Params.Count > 0 then
  for i := 0 to Query.Params.Count - 1 do begin
    name := string(Query.Params.Items[i].Name);

    vType := varType(Query.Params.Items[i].Value);

    case vType of
      varEmpty: begin
        value := ':' + name
      end;

      varDate: begin
        value := '''' + FormatDateTime('yyyy.mm.dd hh:nn:ss.zzz', Query.Params.Items[i].Value) + '''';
      end;

      varOleStr, varString: begin
          value := '''' + Query.Params.Items[i].Value + '''';
      end;

      else begin
        value := Query.Params.Items[i].Value;
      end;
    end;

    //SQL := SQLReplace(SQL, name, value, [rfReplaceAll, rfIgnoreCase]);
    SQL := SQLReplace(SQL, name, value);
  end;
  Result := SQL;
end;

function SQLReplace(const S, OldPattern, NewPattern: string): string;
var
  buffer_text : array[0..255] of char;
  i, j, c, string_length : integer;
begin
  Result := '';
  string_length := length(S);
  i := 1;
  while i <= string_length do begin
    if S[i] = ':' then begin
      c := i + 1;
      for j := c to string_length do begin
        buffer_text[j-c] := S[j];
        if (S[j + 1] in [#$00, #$0D, #$20, ')', ',']) then begin
          Break;
        end;
      end;
      buffer_text[j + 1 - c] := #00;
      if (OldPattern = buffer_text) then begin
        Result := Result + NewPattern;
      end
      else begin
        Result := Result + Copy(S, c - 1, j + 1 - (c - 1));
      end;
      i := j;
    end
    else begin
      Result := Result + S[i];
    end;
    inc(i);
  end;
end;

{ TLog }

constructor TLog.Create;
var
  optval: Integer;
begin
  WSAStartup($101, WSAData);
  mSocket := socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP);
  optval := 1;
  setsockopt(mSocket, SOL_SOCKET, SO_BROADCAST, @optval, SizeOf(optval));
end;

destructor TLog.Destroy;
begin
  closesocket(mSocket);
  WSACleanup;
end;

function TLog.sendto(msgType, buf: String): Integer;
begin

end;

initialization
  log := TLog.Create;

finalization
  log.Free;
end.
