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
     Db,
     ADODB,
     Ora,
     IniFiles,
     WinSock,
     DBTables,
     BDE,
     Menus,
     DBGrids,
     ComCtrls,
     Grids,
     VerCheckTimer;

procedure CreateChildForm (var sFrm: TForm; sCls: TFormClass; Menu: TObject =
     nil);

procedure ClearStringGrid (AGrid: TStringGrid; RowCount: Integer);

procedure DBGridSort (AColumn: TColumn);
procedure getSearchDateRange (fromObj, toObj: TDateTimePicker);

//INI파일에서 데이터베이스 접속정보가져오기
function OleProvider_Returnn_Value: string;
function DataBaseString_Returnn_Value: string;

function begin_work (aQuery: TADOQuery): Integer; overload;
function begin_work2 (aQuery: TADOQuery): Integer; overload;
function commit_work (aQuery: TADOQuery): Integer; overload;
function commit_work2 (aQuery: TADOQuery): Integer; overload;
function rollback_work (aQuery: TADOQuery): Integer; overload;
function rollback_work2 (aQuery: TADOQuery): Integer; overload;

function begin_work (aQuery: TQuery): Integer; overload;
function commit_work (aQuery: TQuery): Integer; overload;
function rollback_work (aQuery: TQuery): Integer; overload;

function ora_commit_work (aQuery: TOraQuery): Integer;
function ora_rollback_work (aQuery: TOraQuery): Integer;

// 접속한 컴퓨터의 IP를 알아내는 함수
function GetUserIP: string;
// 접속한 컴퓨터의 컴퓨터명을 알아내는 함수
function GetUserHostName: string;
function getParentCaption (aMenu: TObject): string;

function CheckBDEInstalled: Boolean;
function LoadUpdateCheckInfo (var VerCheckTimer: TVerCheckTimer): Boolean;

const
     MIS_DATABASE =
//          'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';
//            'Provider=Sybase.ASEOLEDBProvider.2;Password="";User ID=sa;Persist Security Info=True;Server Name=192.168.1.28;Server Port Address=5000';
            'Provider=Sybase.ASEOLEDBProvider.2;Password="";User ID=sa;Persist Security Info=True;Server Name=ocs;Server Port Address=5000';
     TEST_MIS_DATABASE =
///          'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.235;Server Port Address=5000';
//            'Provider=Sybase.ASEOLEDBProvider.2;Password="";User ID=sa;Persist Security Info=True;Server Name=192.168.1.28;Server Port Address=5000';
            'Provider=Sybase.ASEOLEDBProvider.2;Password="";User ID=sa;Persist Security Info=True;Server Name=ocs;Server Port Address=5000';

     USE_MDVAN = true;

var
  servername: String;

implementation

uses
     GEUTIL01,
     GeFunc,
     GEgValue;

{*******************************************************************************
  함수명 : LoadUpdateCheckInfo
  개요   : 버젼체크할 파일이 존재하는 업데이트 서버의 접속정보를 ini파일로부터 읽어온다.
  인수값 : VerCheckTimer: TVerCheckTimer    (타이머 컨트롤)
*******************************************************************************}

function LoadUpdateCheckInfo (var VerCheckTimer: TVerCheckTimer): Boolean;
var
     MyIniFile: TIniFile;
     DataBaseName: string;
begin
     try
          SetCurrentDir (ExtractFilePath (ParamStr (0)));
     except
          Result := False;
     end;

     MyIniFile := TIniFile.Create ('..\cfg\update.ini');
     try
          with MyIniFile do
          begin
               with VerCheckTimer do
               begin
                    Host := ReadString ('FTP', 'Server', 'app.snudh.org');
                    Port := ReadString ('FTP', 'Port', '21');
                    UserName := ReadString ('FTP', 'username', 'app');
                    PassWord := ReadString ('FTP', 'password', 'user');

                    ExeDir := ReadString ('FTP', 'Path', '/var/SNUDH_App/mis/')
                         + ReadString ('FTP', 'ExeDir', 'bin/');

                    Interval := ReadInteger ('FTP', 'Interval', 300000);
                    CheckMinute := ReadInteger ('FTP', 'CheckMinute', 10);
               end;
          end;
          Result := True;
     finally
          MyIniFile.Free;
          VerCheckTimer.Enabled := Result;
     end;
end;

{*******************************************************************************
  함수명 : ClearStringGrid
  개요   : 스트링 그리드 Clear
  인수값 : AGrid    : TStringGrid (대상 그리드)
           RowCount : Integer     (그리드 RowCount)
*******************************************************************************}

procedure ClearStringGrid (AGrid: TStringGrid; RowCount: Integer);
var
     i: Integer;
begin
     {
        for i := AGrid.FixedRows to AGrid.RowCount - (1 - AGrid.FixedRows) do
           for j := 0 to AGrid.ColCount - 1 do
              AGrid.Cells[j, i] := '';
     }
     for i := AGrid.FixedRows to AGrid.RowCount - (1 - AGrid.FixedRows) do
          AGrid.Rows[i].Clear;

     AGrid.RowCount := RowCount;
     AGrid.Row := AGrid.FixedRows;
end;

procedure getSearchDateRange (fromObj, toObj: TDateTimePicker);
begin
     if not Assigned (GEUTIL01F) then
          GEUTIL01F := TGEUTIL01F.Create (nil);

     GEUTIL01F.FFromObj := fromObj;
     GEUTIL01F.FToObj := toObj;

     GEUTIL01F.ShowModal;
     GEUTIL01F.Close;
end;

(*-----------------------------------------------------------------------------------------------
   프로시져명 : DBGridSort(AColumn : TColumn)
         개요 : 컬럼 클릭시 해당 컬럼으로 오름차순, 내림차순 정렬
       인수값 : AColumn : 클릭된 컬럼.
------------------------------------------------------------------------------------------------*)

procedure DBGridSort (AColumn: TColumn);
var
     sFieldName: string;
begin
     try

          if AColumn.Field.FieldKind = fkLookup then
               sFieldName := AColumn.Field.KeyFields
          else
               sFieldName := AColumn.FieldName;

          //    TCustomADODataSet을 사용하면 TADOQuery, TADOTable, TADODataset, TADOStoredProcedure 에도 적용가능하리라 봄..^^;
         //  with TCustomADODataSet(AColumn.Grid.DataSource.DataSet) do
          with TADOQuery (AColumn.Grid.DataSource.DataSet) do
          begin
               if FindField (sFieldName) = nil then
                    Exit;

               if pos ('ASC', Sort) > 0 then
                    Sort := sFieldName + ' DESC '
               else
                    Sort := sFieldName + ' ASC '
          end;
     except
     end;
end;

{*******************************************************************************
    함수명 : CreateChildForm
    개  요 : MDI Child FormCreate
    사용예 : 동일화면이 떠 있으면 앞으로 보여주고 그렇지 않으면 화면을 생성한다.
*******************************************************************************}

procedure CreateChildForm (var sFrm: TForm; sCls: TFormClass; Menu: TObject =
     nil);
var
     i: integer;
     MainForm: TForm;
begin
     try
          Screen.Cursor := crHourGlass;

          MainForm := Application.MainForm;

          if (MainForm.FormStyle <> fsMDIForm) then
          begin
               MessageDlg ('MDI Form 이 아닙니다.', mtWarning, [mbOk], 0);
               Exit;
          end;

          if MainForm.MDIChildCount > 0 then
          begin
               for i := 0 to MainForm.MDIChildCount - 1 do
               begin
                    if MainForm.MDIChildren[i] = sFrm then
                    begin
                         if MainForm.MDIChildren[i].WindowState = wsMinimized then
                              MainForm.MDIChildren[i].WindowState := wsNormal
                         else
                              MainForm.MDIChildren[i].BringToFront;
                         Screen.Cursor := crDefault;
                         Exit;
                    end;
               end;
          end;

          LockWindowUpdate (Application.MainForm.Handle);

          //Application.CreateForm(sCls, sFrm);

          sFrm := sCls.Create (MainForm);

          if Menu <> nil then
               sFrm.Caption := sFrm.Name + getParentCaption (Menu);

          LockWindowUpdate (0);
{
          // 2004-07-13  (JJY)
          if sFrm.FormStyle = fsMDIChild then
               sFrm.SetBounds (sFrm.Left, 0, sFrm.Width, sFrm.Height)
          else
               sFrm.SetBounds (sFrm.Left, 40, sFrm.Width, sFrm.Height);
}
     finally
          Screen.Cursor := crDefault;
     end;
end;

{*******************************************************************************
  함 수 명 : getParentCaption
  함수개요 : 현재 선택된 메뉴의 단계별 경로 명칭을 가져온다.
  작 성 일 : 2005.06.11
  수 정 일 :
  수정내역 :
*******************************************************************************}

function getParentCaption (aMenu: TObject): string;
begin
     try
          if (TMenuItem (aMenu).HasParent) and (TMenuItem (aMenu).Caption >
               EmptyStr) then
          begin
               Result := getParentCaption (TMenuItem (aMenu).Parent)
                    + ' > ' + TMenuItem (aMenu).Caption;
          end
          else
          begin
               Result := TMenuItem (aMenu).Caption;
          end;
     except
          Result := EmptyStr;
     end;
end;

// 접속한 컴퓨터의 IP를 알아내는 함수

function GetUserIP: string;
var
     WSAData: TWSAData;
     HostEnt: PHostEnt;
     HostName, Address: string;
begin
     Result := '';
     WSAStartup (2, WSAData);
     SetLength (HostName, 255);
     GetHostname (PChar (HostName), 255);

     SetLength (HostName, strLen (PChar (HostName)));
     HostEnt := GetHostbyName (PChar (HostName));

     with HostEnt^ do
     begin
          Address := Format ('%d.%d.%d.%d', [Byte (h_addr^[0]), Byte (h_addr^[1]),
               Byte (h_addr^[2]), Byte (h_addr^[3])]);

          Result := Address;
     end;
end;

// 접속한 컴퓨터의 컴퓨터명을 알아내는 함수

function GetUserHostName: string;
var
     WSAData: TWSAData;
     HostName: string;
begin
     Result := '';
     WSAStartup (2, WSAData);
     SetLength (HostName, 255);
     GetHostname (PChar (HostName), 255);
     Result := HostName;
end;
{
function OleProvider_Returnn_Value: string;
var
     CPath, ConnectString, DataBaseName: string;
begin
     //CPath := GetCurrentDir();
     CPath := ExtractFilePath (ParamStr (0));

     ConnectString := '';
     DataBaseName := '';
     DataBaseName := DataBaseString_Returnn_Value;
     //ConnectString := 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;HA Server Name=172.16.90.232;HA Server Port Address=6000';

     if UpperCase (DataBaseName) = 'MIS' then
          ConnectString := MIS_DATABASE
     else
          ConnectString := TEST_MIS_DATABASE;

     Result := ConnectString;
end;
}

function OleProvider_Returnn_Value: string;
var
   ConnectString : string;

   MyIniFile: TIniFile;
   CPath, DataBaseName: string;
begin
  DataBaseName := DataBaseString_Returnn_Value;
  CPath := ExtractFilePath(ParamStr(0));

  MyIniFile := TIniFile.Create('..\cfg\SNUDH.INI');
  if (servername = 'SNUDH') then DataBaseName := 'jmis' else DataBaseName := 'jmis_test';
  with MyIniFile do begin
    if (servername = 'SNUDH') then
      ConnectString := ReadString('CONNECT', 'OPER_DATABASE', '') else
      ConnectString := ReadString('CONNECT', 'TEST_DATABASE', '');
    gsSERVERNAME := DataBaseName;
  end;

  MyIniFile.Free;
  Result := ConnectString;
end;

function DataBaseString_Returnn_Value: string;
var
     MyIniFile: TIniFile;
     DataBaseName: string;
begin
  if (servername = 'SNUDH') then Result := 'jmis' else Result := 'jmis_test';
  exit;
     try
          // 모듈이 실행된 위치를 시스템의 기본 경로로 변경한다.
          SetCurrentDir (ExtractFilePath (ParamStr (0)));
     except
          on e: exception do
          begin
               ShowMessage ('환경파일 설정중 오류가 발생하였습니다.' + #13 +
                    e.Message);
               Application.Terminate;
               Exit;
          end;
     end;

     // 현재경로로부터 ini파일의 상대경로를 지정하고 ini파일을 open한다.
     MyIniFile := TIniFile.Create ('..\cfg\SNUDH.INI');
     try

          with MyIniFile do
          begin
               DataBaseName := ReadString ('CONNECT', 'DATABASE', 'mis');
               DataBaseName := LowerCase (DataBaseName);

               // 품질 테스트팀입니다.
               if pos (GetUserIP,
                    '172.16.95.195,172.16.95.196,172.16.95.197,172.16.95.198,172.16.95.199') >
                    0 then
               begin
                    ShowMessage ('품질테스트 팀 권한으로 접속하셨습니다.');
                    DataBaseName := 'mis1';
               end;

          end;

     finally
          MyIniFile.Free;
          Result := DataBaseName;
     end;
end;

function begin_work (aQuery: TADOQuery): Integer; overload;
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

function begin_work2 (aQuery: TADOQuery): Integer; overload;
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

function commit_work (aQuery: TADOQuery): Integer; overload;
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

function commit_work2 (aQuery: TADOQuery): Integer; overload;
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

function rollback_work (aQuery: TADOQuery): Integer; overload;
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

function rollback_work2 (aQuery: TADOQuery): Integer; overload;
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

function begin_work (aQuery: TQuery): Integer; overload;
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

function commit_work (aQuery: TQuery): Integer; overload;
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

function rollback_work (aQuery: TQuery): Integer; overload;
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

function ora_commit_work (aQuery: TOraQuery): Integer;
begin
     Result := 0;
     try
          //      DM0.ADOConnection2.CommitTrans ;
          with aQuery do
          begin
               SQL.Clear;
               SQL.Text := ' COMMIT  ';
               ExecSQL;
          end;
          Result := 1;
     except
          Exit;
     end;
end;

function ora_rollback_work (aQuery: TOraQuery): Integer;
begin
     Result := 0;
     try
          //      DM0.ADOConnection2.RollbackTrans  ;
          with aQuery do
          begin
               SQL.Clear;
               SQL.Text := ' ROLLBACK  ';
               ExecSQL;
          end;
          Result := 1;
     except
          Exit;
     end;
end;

function CheckBDEInstalled: Boolean;
begin
     Result := (dbiInit (nil) = DBIERR_NONE)
end;

end.
