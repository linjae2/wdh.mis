unit GeCommon;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Db,
   ADODB{,
   Ora},
   IniFiles,
   WinSock;

//INI파일에서 데이터베이스 접속정보가져오기
//function OleProvider_Returnn_Value: string;
//function DataBaseString_Returnn_Value: string;

function begin_work(aQuery : TADOQuery) : Integer;
function commit_work(aQuery : TADOQuery) : Integer;
function rollback_work(aQuery : TADOQuery) : Integer;
//function ora_commit_work(aQuery : TOraQuery) : Integer;
//function ora_rollback_work(aQuery : TOraQuery) : Integer;

// 접속한 컴퓨터의 IP를 알아내는 함수
function GetUserIP : string;
// 접속한 컴퓨터의 컴퓨터명을 알아내는 함수
function GetUserHostName : string;




implementation

// 접속한 컴퓨터의 IP를 알아내는 함수

function GetUserIP : string;
var
   WSAData : TWSAData;
   HostEnt : PHostEnt;
   HostName, Address : string;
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

// 접속한 컴퓨터의 컴퓨터명을 알아내는 함수

function GetUserHostName : string;
var
   WSAData : TWSAData;
   HostName : string;
begin
   Result := '';
   WSAStartup(2, WSAData);
   SetLength(HostName, 255);
   GetHostname(PChar(HostName), 255);
   Result := HostName;
end;
{
function OleProvider_Returnn_Value: string;
var
   CPath, ConnectString, DataBaseName: string;
begin
   CPath := GetCurrentDir();
   ConnectString := '';
   DataBaseName := '';
   DataBaseName := DataBaseString_Returnn_Value;

   if DataBaseName = 'mis' then
      //ConnectString := 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis;Password=mis123;User ID=mis;Data Source=MIS;Persist Security Info=True'
      ConnectString := 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000'
   else
      //ConnectString := 'Provider=Sybase.ASEOLEDBProvider.2;Initial Catalog=mis1;Password=mis123;User ID=mis;Data Source=MIS1;Persist Security Info=True';
      ConnectString := 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.232;Server Port Address=5000';

   Result := ConnectString;
end;

function DataBaseString_Returnn_Value: string;
var
   MyIniFile: TIniFile;
   CPath, DataBaseName: string;
begin
   CPath := GetCurrentDir();
   DataBaseName := '';
   MyIniFile := TIniFile.Create(CPath + '\SNUDH.INI');
   with MyIniFile do
   begin
      DataBaseName := ReadString('CONNECT', 'DATABASE', '');
   end;
   MyIniFile.Free;
   Result := DataBaseName;
end;
}

function begin_work(aQuery : TADOQuery) : Integer;
begin
   Result := 0;
   try
      //      DM0.ADOConnection2.BeginTrans ;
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

function commit_work(aQuery : TADOQuery) : Integer;
begin
   Result := 0;
   try
      //      DM0.ADOConnection2.CommitTrans ;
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

function rollback_work(aQuery : TADOQuery) : Integer;
begin
   Result := 0;
   try
      //      DM0.ADOConnection2.RollbackTrans  ;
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

//function ora_commit_work(aQuery : TOraQuery) : Integer;
//begin
//   Result := 0;
//   try
//      //      DM0.ADOConnection2.CommitTrans ;
//      with aQuery do
//      begin
//         SQL.Clear;
//         SQL.Text := ' COMMIT  ';
//         ExecSQL;
//      end;
//      Result := 1;
//   except
//      Exit;
//   end;
//end;

//function ora_rollback_work(aQuery : TOraQuery) : Integer;
//begin
//   Result := 0;
//   try
//      //      DM0.ADOConnection2.RollbackTrans  ;
//      with aQuery do
//      begin
//         SQL.Clear;
//         SQL.Text := ' ROLLBACK  ';
//         ExecSQL;
//      end;
//      Result := 1;
//   except
//      Exit;
//   end;
//end;
end.
