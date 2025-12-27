unit MainUnit;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, ExtCtrls, JPEG, StdCtrls, ComCtrls, IdBaseComponent,
   IdComponent, IdTCPConnection, IdTCPClient, IdFTP, IdFTPList, ImgList,
   //GradRoundBtn, ComFunc, Scrlcapt;
   GradRoundBtn, ComFunc;

const
   WM_FORMLOADED = WM_USER + 7413;
   WM_COPYDATA = $004A;
   WM_DLLFORM_CLOSE = WM_USER + 8872;
   WM_SHOWMAIL = WM_USER + 8873;

type
   PExecInfo = ^TExecInfo;
   TExecInfo = record
      ExeName: string;
      Title: string;
   end;

   PUpdateInfo = ^TUpdateInfo;
   TUpdateInfo = record
      Path: string;
      ExeName: string;
      Title: string;
      Size: Int64;
      ModifiedDate: TDateTime;
   end;

   TDownloadThread = class(TThread)
      FList: TList;
      FTitleLabel: TLabel;
      FChildProgress, FParentProgress: TProgressBar;
      FChildLabel, FParentLabel: TLabel;
      Fftp: TIdFTP;
      FCountLabel: TLabel;

      TotalSize, CurrentSize: LongInt;
      CurrentIndex: Integer;
      TotalTransferedSize, CurrentTransferedSize: LongInt;
      FileName: TFileName;
   protected
      procedure Execute(); override;
   private
      procedure SetParentMax();
      procedure SetCurrentFile();
      procedure SetTransfered();

      procedure IdFTPWork(Sender: TObject; AWorkMode: TWorkMode;
         const AWorkCount: Integer);
   public
      constructor Create(FTP: TIdFTP; DownloadList: TList; TitleLabel: TLabel;
         ChildProgress, ParentProgress: TProgressBar; ChildLabel, ParentLabel,
         CountLabel: TLabel);
      destructor Destroy(); override;
   end;

   TCopyDataStruct = record
      dwData: DWORD;
      cbData: DWORD;
      lpData: Pointer;
   end;

   TOCSMainForm = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      Label1: TLabel;
      Panel3: TPanel;
      NameLabel: TLabel;
      ListView1: TListView;
      IdFTP1: TIdFTP;
      Panel4: TPanel;
      Label2: TLabel;
      ProgressBar1: TProgressBar;
      ProgressBar2: TProgressBar;
      Label3: TLabel;
      Label4: TLabel;
      Label5: TLabel;
      IconImageList: TImageList;
      Panel5: TPanel;
      TitleLabel: TLabel;
      Memo1: TMemo;
      Panel6: TPanel;
      Label6: TLabel;
      TreeView1: TTreeView;
      Label7: TLabel;
      TimeLabel: TLabel;
      Label8: TLabel;
      ComNameLabel: TLabel;
      Label9: TLabel;
      WorkGroupLabel: TLabel;
      IPLabel: TLabel;
      Label11: TLabel;
      Label10: TLabel;
      GrpLabel: TLabel;
      TimerMAIL: TTimer;
      Animate1: TAnimate;
      ButtonExit: TGradRoundBtn;
      ButtonUpdate: TGradRoundBtn;
      ImageList1: TImageList;
      ButtonLogin: TGradRoundBtn;
      Image2: TImage;
      Image3: TImage;
      Label12: TLabel;
      Label13: TLabel;
      ButtonSwitch: TButton;
      Animate2: TAnimate;
      Panel7: TPanel;
      Image1: TImage;
      ButtonPassword: TGradRoundBtn;
      //ScrollingCaption1: TScrollingCaption;
    Label14: TLabel;
      procedure FormCreate(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure ListView1Click(Sender: TObject);
      procedure Panel1MouseDown(Sender: TObject; Button: TMouseButton;
         Shift: TShiftState; X, Y: Integer);
      procedure TimerMAILTimer(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure ButtonExitClick(Sender: TObject);
      procedure ButtonUpdateClick(Sender: TObject);
      procedure ButtonLoginClick(Sender: TObject);
      procedure ButtonNoticeClick(Sender: TObject);
      procedure ButtonPasswordClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure ButtonSwitchClick(Sender: TObject);
   private
      ExecList: TList; // 허가 된 프로그램 목록
      UpdateList: TList; // 업데이트 해야 할 파일 목록
      DownloadThread: TDownloadThread;
      Transffering: Boolean;
      Relogin: Boolean;
      MailDLLHandle: THandle;
      DoMailMonitor: Boolean; // 메일 모니터 할지 여부
      procedure WMFormLoaded(var msg: TMessage); message WM_FORMLOADED;
      procedure WMDllFormClose(var msg: TMessage); message WM_DLLFORM_CLOSE;
      procedure WMShowMail(var msg: TMessage); message WM_SHOWMAIL;
      procedure ExecListClear(); // 프로그램 목록 삭제(다시 읽을 경우 및 종료시 사용)
      procedure UpdateListClear();
      procedure SetUserInfo();
      procedure ClearUserInfo();

      function GetUserPermission(): Boolean; // 허가된 목록 가져오기
      function ConnectUpdateServer(): Boolean; // 업데이트 서버에 접속
      function CheckUpdate(): Boolean; // 업데이트 목록 확인
      procedure Download();
      procedure Launch();
      procedure LoadProgramList();
      procedure ShowNotice();
      procedure CheckNewServer();

      function IsNeedUpdate(const Path: string; const Item: TIdFTPListItem;
         var PUI: PUpdateInfo): Boolean;

      function IsPermissionedFile(const ModuleName: string): Boolean;

      function MakeBatchFile(const FileName, Userid, Password: string): string;

      procedure ThreadTerminate(Sender: TObject);

      procedure StartMailMonitor();
      procedure StopMailMonitor();
      procedure ReadMailMonitorSetup();
      procedure WMCopyData(var msg: TMessage); message WM_COPYDATA;
      procedure WMSettingChange(var msg: TMessage); message WM_SETTINGCHANGE;

      procedure CheckPasswordValidTerm();
   public
      procedure ShowMail();
   end;

function Logined(const OwnerHandle: THandle): Boolean;
function LoginedFromId(const OwnerHandle: THandle; const Id, Password: string): Boolean;

var
   OCSMainForm: TOCSMainForm;

   TempDirectory: string;
   SelfUpdated: Boolean; // wvr.exe 가 업데이트 되었는가?
   ServerUpdatePath: string;
   IsUpdatable: Boolean; // 업데이트 가능한가?

resourcestring
   TEST_SERVERNAME = '개발';
   REAL_SERVERNAME = '운영';
   MAIL_COUNT_FORMAT = '%d 개의 새 메일이 있습니다.';
   MAIL_PREVIEW_FORMAT = '[%s:%s] %s';

implementation

uses IniFiles, ShellAPI, {ComFunc,} wvr_dta_i01_c, uModalessMsg, DMUnit,
   NetworkComfunc, MessageUnit, DateUtils, Registry, wvrum1002;

{$R *.dfm}

type
   //TShowPOS = procedure(AppHwnd: THandle; DBHandle: hDBIDb; userid, passwd: string); stdcall;
   //TShowNewMail = procedure(AppHwnd: THandle; OwnerHandle: THandle; DBHandle: hDBIDb;
   //       userid, passwd: string); stdcall;
   EDLLLoadError = class(Exception);

const
   DOWNLOAD_INI = '..\cfg\Download.ini';
   UPDATE_INI = '..\cfg\Update.ini';

   IDX_GROUP = 0;
   IDX_UP = 1;

   dtFolder = 0;
   dtExe = 1;

   MIS_DATABASE = 'Provider=Sybase.ASEOLEDBProvider.2;Password=mis123;User ID=mis;Persist Security Info=True;Server Name=172.16.90.236;Server Port Address=3000';

resourcestring
   S_UDPATE_O_PERCENT = '0 %';
   SUpdater_1 = '1 / ';
   S_UPDATE_CURRENTFILE = '%s 을(를) 업데이트 중입니다...';
   CAPTION_UPDIR = '[ .. ]';

   // login.dll 파일도 업데이트 할 수 있도록 동적으로 로딩한다.

function Logined(const OwnerHandle: THandle): Boolean;
type
   TCheck_User = function(AppHwnd: THandle; var Conect_String: string; var UserId: string; var
      UserName:
      string;
      var Password: string; var Grade: string;
      var Hosptype: string; var Groupw: string;
      var Groupb: string; var Secret: string;
      var Pwupdtt: string; var Workdept: string): Boolean; stdcall;
var
   Check_User: TCheck_User;
   dllHandle: THandle;
   Conect_String: string;
begin
   Result := False;

   Conect_String := MIS_DATABASE;
   dllHandle := LoadLibrary('..\dll\logon.dll');
   try
      if dllHandle = HINSTANCE_ERROR then
         raise Exception.Create('Cannot load ''logon.dll'' ');
      @Check_User := GetProcAddress(dllHandle, 'Check_User');
      if @Check_User <> nil then
      begin
         Result := Check_User(OwnerHandle, Conect_String, g_UserId, g_UserName,
            g_Password, g_Grade, g_Hosptype, g_Groupw, g_Groupb,
            g_Secret, g_Pwupdtt, g_Workdept);

         g_IpAddr := GetIPAddress;

         if not GetWorkGroupAndComputerName(g_WorkGroup, g_ComputerName) then
            ShowMessage('NetWork상의 WorkGroup과 ComputerName 정보를 읽을수 없습니다!');
      end
      else
         raise Exception.Create('Cannot load function ''Check_User'' ');
   finally
      FreeLibrary(dllHandle);
   end;
end;

function LoginedFromId(const OwnerHandle: THandle; const Id, Password: string): Boolean;
type
   TCheck_User_Pass = function(AppHwnd: THandle; var Conect_String: string; var UserId: string;
      var UserName: string; var Password: string; var Grade: string; var Hosptype: string;
      var Groupw: string; var Groupb: string; var Secret: string;
      var Pwupdtt: string; var Workdept: string): Boolean; stdcall;
var
   Check_User_Pass: TCheck_User_Pass;
   dllHandle: THandle;
   Conect_String: string;
begin
   Result := False;

   dllHandle := LoadLibrary('..\dll\logon.dll');
   try
      g_Userid := Id;
      g_Password := Password;
      Conect_String := DM.ADOConnection1.ConnectionString;

      if dllHandle = HINSTANCE_ERROR then
         raise Exception.Create('Cannot load ''logon.dll'' ');
      @Check_User_Pass := GetProcAddress(dllHandle, 'Check_User_Pass');
      if @Check_User_Pass <> nil then
      begin
         Result := Check_User_Pass(OwnerHandle, Conect_String, g_Userid, g_UserName,
            g_Password, g_Grade, g_Hosptype, g_Groupw, g_Groupb,
            g_Secret, g_Pwupdtt, g_workdept);
         g_IpAddr := GetIPAddress;

         if not GetWorkGroupAndComputerName(g_WorkGroup, g_ComputerName) then
            ShowMessage('NetWork상의 WorkGroup과 ComputerName 정보를 읽을수 없습니다!');
      end
      else
         raise Exception.Create('Cannot load function ''Check_User_Pass'' ');
   finally
      FreeLibrary(dllHandle);
   end;
end;

procedure TOCSMainForm.FormCreate(Sender: TObject);
begin
   Relogin := False;

   ClearUserInfo();

   CheckNewServer();

   ExecList := TList.Create();
   UpdateList := TList.Create();
   Transffering := False;
   SelfUpdated := False;
   ServerUpdatePath := '';
   MsgForm := nil;
   ButtonSwitch.Caption := TEST_SERVERNAME + ' <-> ' + REAL_SERVERNAME;

{$IFNDEF DEV}
   Label12.Visible := False;
   Label13.Visible := False;
   ButtonSwitch.Visible := False;
{$ENDIF}
end;

procedure TOCSMainForm.CheckNewServer();
var
   IniPath: string;
   i: Integer;
   ResourceStream: TResourceStream;
begin
   // Update.ini 파일이 없는 경우는 이전 버전이라고 보고 새 알리아스를 등록하는 과정까지
   // 연속으로 실시한다.
   if not FileExists(UPDATE_INI) then
   begin
      ResourceStream := TResourceStream.Create(HInstance, 'UPDATEINFO', RT_RCDATA);
      try
         ResourceStream.SaveToFile(UPDATE_INI);
      finally
         ResourceStream.Free;
      end;

      if FileExists('C:\Sybase\ini\sql.ini') then
         IniPath := 'C:\Sybase\'
      else
      begin
         with TRegistry.Create() do
         try
            RootKey := HKEY_LOCAL_MACHINE;
            if OpenKey('SoftWare\Sybase\OLE DB', False) then
            begin
               IniPath := ReadString('DefaultDataSourceDirectory');
               if IniPath = '' then
                  Exit;
            end;

            for i := Length(IniPath) downto 1 do
               if IniPath[i] <> '\' then
                  IniPath[i] := ' '
               else
                  Break;
            IniPath := Trim(IniPath);

            if not DirectoryExists(IniPath) then
               Exit;
            if IniPath[Length(IniPath)] <> '\' then
               IniPath := IniPath + '\';
         finally
            Free;
         end;
      end;

      if DirectoryExists(IniPath) then
         with TIniFile.Create(IniPath + 'ini\sql.ini') do
         try
            WriteString('mis', 'master', 'TCP,172.16.90.232,6000');
            WriteString('mis', 'query', 'TCP,172.16.90.232,6000');
         finally
            Free;
         end;

      with TIniFile.Create('..\cfg\ocs.ini') do
      try
         EraseSection('FTP');
         EraseSection('Mail');
      finally
         Free;
      end;
   end;

{$IFNDEF DEV}
   with TStringList.Create() do
   try
      //        LoadFromFile(CONNECT_FILE);
      {
              if UpperCase(Values['DATABASE NAME']) = 'OCS' then
              begin
                Values['DATABASE NAME'] := 'SNUDH_OCS';
                Values['HOST NAME'] := '172.16.90.236,3000';
                Values['SERVER NAME'] := 'SNUDH_OCS';
                Values['USER NAME'] := 'snudh';

                SaveToFile(CONNECT_FILE);
              end;
      }
      if UpperCase(Values['DATABASE NAME']) = 'mis' then
      begin
         Values['DATABASE NAME'] := 'mis';
         Values['HOST NAME'] := 'Local';
         Values['SERVER NAME'] := 'mis';
         Values['USER NAME'] := 'mis';

         SaveToFile(MIS_DATABASE);
      end;
   finally
      Free;
   end;
{$ENDIF}
end;

procedure TOCSMainForm.ExecListClear;
var
   i: Integer;
   pei: PExecInfo;
begin
   for i := ExecList.Count - 1 downto 0 do
   begin
      pei := PExecInfo(ExecList.Items[i]);
      Dispose(pei);
      ExecList.Delete(i);
   end;
   ExecList.Clear;
end;

procedure TOCSMainForm.UpdateListClear();
var
   i: Integer;
   pui: PUpdateInfo;
begin
   for i := UpdateList.Count - 1 downto 0 do
   begin
      pui := PUpdateInfo(UpdateList.Items[i]);
      Dispose(pui);
      UpdateList.Delete(i);
   end;
   UpdateList.Clear();
end;

procedure TOCSMainForm.SetUserInfo();
var
   vgrpname: Variant;
begin
   NameLabel.Caption := g_userName;
   TimeLabel.Caption := FormatDateTime('yyyy/MM/dd hh:mm:ss', Now());
   ComNameLabel.Caption := g_ComputerName;
   WorkGroupLabel.Caption := g_WorkGroup;
   IPLabel.Caption := g_IpAddr;

   res := WVR_DTA_COUSERMT_QRY01(g_userid, vgrpname);
   if IsError('WVR_DTA_COUSERMT_QRY01') then
      Exit;

   if res = 0 then
   begin
      Modalessmsg('사용자의 그룹이 잘못 설정되었습니다.|전산실로 연락바랍니다.', 0);
      Exit;
   end;

   GrpLabel.Caption := string(vgrpname[0]);
end;

procedure TOCSMainForm.ClearUserInfo();
begin
   g_UserId := '';
   g_UserName := '';
   g_Password := '';
   g_Grade := '';
   g_Hosptype := '';
   g_Groupw := '';
   g_Groupb := '';
   g_Secret := '';
   g_Pwupdtt := '';
   NameLabel.Caption := '';
   NameLabel.Caption := '';
   TimeLabel.Caption := '';
   ComNameLabel.Caption := '';
   WorkGroupLabel.Caption := '';
   IPLabel.Caption := '';
   GrpLabel.Caption := '';
{$IFNDEF DEV}
   Label12.Caption := '';
   ButtonSwitch.Visible := False;
{$ENDIF}
   //Label13.Caption := '';
   TitleLabel.Caption := '로그인 하십시요.';
end;

procedure TOCSMainForm.FormDestroy(Sender: TObject);
begin
   UpdateListClear();
   ExecListClear();

   UpdateList.Free;
   ExecList.Free;
end;

procedure TOCSMainForm.FormShow(Sender: TObject);
begin
   Image1.Picture.LoadFromFile('..\media\main2.jpg');

   PostMessage(Handle, WM_FORMLOADED, 0, 0);
end;

procedure TOCSMainForm.WMFormLoaded(var msg: TMessage);
var
   LoginResult: Boolean;
begin
   LoginResult := True;

   if Relogin then
      LoginResult := Logined(Self.Handle);

   if not LoginResult then
   begin
      Close();
      Exit;
   end;

   Self.BringToFront();

   SetUserInfo();

   UpdateListClear();
   ExecListClear();

   Application.ProcessMessages();

   // 비밀번호 유효기간 체크
   //CheckPasswordValidTerm();

   SelfUpdated := False;

   if not GetUserPermission() then
      Exit;

   if ConnectUpdateServer() then
      //if not CheckUpdate( ) then Exit;
      CheckUpdate();

   Download();
end;

function TOCSMainForm.GetUserPermission: Boolean;
var
   v_rtbl, v_rtblnm: Variant;
   i: Integer;
   pei: PExecInfo;
begin
   Result := False;

   Modalessmsg('사용자의 작업 권한을 확인 중입니다.', 1);

   res := WVR_DTA_COEXUSRT_QRY01(g_userid, g_grade, g_secret, v_rtbl, v_rtblnm);
   if IsError('WVR_DTA_COEXUSRT_QRY01') then
      Exit;

   if res = 0 then
   begin
      Modalessmsg('현재 사용자의 권한이 잘못 설정되었습니다.|전산실로 연락바랍니다 11.', 0);
      Exit;
   end;

   for i := 0 to res - 1 do
   begin
      New(pei);
      pei^.ExeName := v_rtbl[i];
      pei^.Title := v_rtblnm[i];

      ExecList.Add(pei);
   end;

   Result := True;
end;

function TOCSMainForm.ConnectUpdateServer(): Boolean;
begin
   Result := False;

   Modalessmsg('업데이트 서버에 접속 중입니다.|잠시만 기다려 주십시요...', 1);

   with TIniFile.Create(UPDATE_INI) do
   try
      IdFTP1.Host := ReadString('FTP', 'Server', 'localhost');
      IdFTP1.Port := ReadInteger('FTP', 'Port', 21);
      IdFTP1.Username := ReadString('FTP', 'username', '');
      IdFTP1.Password := ReadString('FTP', 'password', '');
      ServerUpdatePath := ReadString('FTP', 'Path', '');
      if ServerUpdatePath <> '' then
         if ServerUpdatePath[Length(ServerUpdatePath)] = '/' then
            Delete(ServerUpdatePath, Length(ServerUpdatePath), 1);
   finally
      Free;
   end;

   try
      IdFTP1.Connect();

      Result := True;
   except
      Modalessmsg('업데이트 서버에 접속 할 수 없습니다.|전산실로 연락바랍니다.', 0);
      Exit;
   end;
end;

function TOCSMainForm.CheckUpdate(): Boolean;

   function GetLocalPath(const ServerPath: string): string;
   begin
      Result := StringReplace(ServerPath, ServerUpdatePath, '', []);
      if Result = '' then
         Exit;

      if (Result[1] <> '/') and (Result[1] <> '\') then
         Insert('\', Result, 1);
   end;

var
   DirList, tmpList: TStringList;
   i, j: Integer;
   pui: PUpdateInfo;
   max_notice: Integer;
   noticefile: string;
   code: Integer;
   tmpStream: TMemoryStream;
begin
   Result := False;

   Modalessmsg('업데이트를 확인 중입니다...', 1);

   tmpList := TStringList.Create();
   DirList := TStringList.Create();
   try
      try
         if ServerUpdatePath <> '' then
            IdFTP1.ChangeDir(ServerUpdatePath);

         // 업데이트 가능한 경우만 새로 업데이트 확인(메인 업데이트 이후 다시 시작한 경우는
         //  업데이트  확인 할 필요없다. 공지사항만 보이면 된다.
         if IsUpdatable then
         begin
            IdFTP1.List(tmpList);

            DirList.Clear();

            // 디렉토리 리스트를 가져오고 루트 폴더에 업데이트 할 파일이 있는지 확인한다.
            with IdFTP1.DirectoryListing do
               for i := 0 to Count - 1 do
               begin
                  if (Items[i].FileName = '..') or (Items[i].FileName = '.') then
                     Continue;

                  case Items[i].ItemType of
                     ditDirectory: if LowerCase(Items[i].FileName) = 'notice' then
                           Continue
                        else
                           DirList.Add(Items[i].FileName);
                     ditFile:
                        begin
                           if IsNeedUpdate(GetLocalPath(IdFTP1.RetrieveCurrentDir),
                              Items[i], pui) then
                              UpdateList.Add(pui);
                        end;
                  end;
               end;

            for i := 0 to DirList.Count - 1 do
            begin
               IdFTP1.ChangeDir(DirList[i]);
               IdFTP1.List(tmpList);

               with IdFTP1.DirectoryListing do
                  for j := 0 to Count - 1 do
                  begin
                     if Items[j].ItemType <> ditFile then
                        Continue;

                     if IsNeedUpdate(GetLocalPath(IdFTP1.RetrieveCurrentDir),
                        Items[j], pui) then
                        UpdateList.Add(pui);
                  end;

               IdFTP1.ChangeDir('..');
               //IdFTP1.ChangeDirUp( );
            end;
         end;

         Result := True;

         // 공지사항 가져오기(날짜 형식의 파일로 가장 큰 날짜의 파일이름만 가져온다.
         max_notice := 1;
         //if ServerUpdatePath <> '' then
         IdFTP1.ChangeDir(ServerUpdatePath + '/notice');
         IdFTP1.List(tmpList);

         with IdFTP1.DirectoryListing do
         begin
            for i := 0 to Count - 1 do
            begin
               case Items[i].ItemType of
                  ditDirectory: Continue;
                  ditFile:
                     begin
                        Val(Copy(Items[i].FileName, 1, 8), j, code);
                        if code = 0 then
                           if j > max_notice then
                           begin
                              max_notice := j;
                              noticefile := Items[i].FileName;
                           end;
                     end;
               end;
            end;
         end;

         if max_notice > 1 then
         begin
            tmpStream := TMemoryStream.Create();
            try
               IdFTP1.Get(noticefile, tmpStream);
               tmpStream.Position := soFromBeginning;

               Memo1.Lines.LoadFromStream(tmpStream);
            finally
               tmpStream.Free;
            end;
            {
            ForceDirectories('..\notice');
            if not FileExists('..\notice\'+noticefile) then
              IdFTP1.Get(noticefile, '..\notice\'+noticefile);
            Memo1.Lines.LoadFromFile('..\notice\'+noticefile);
            }
         end;
      except
         IdFTP1.Disconnect();
         Modalessmsg('업데이트 확인 중 오류가 발생하였습니다.|전산실로 연락바랍니다.', 0);
         Exit;
      end;
   finally
      DirList.Free;
      tmpList.Free;
   end;
end;

function TOCSMainForm.IsNeedUpdate(const Path: string; const Item: TIdFTPListItem;
   var PUI: PUpdateInfo): Boolean;

   function FileAccessDateToDateTime(FileTime: TFileTime): TDateTime;
   var
      LocalTime: tFileTime;
      DOSFileTime: DWord;
   begin
      FileTimeToLocalFileTime(FileTime, LocalTime); // Compensate for time zone
      FileTimeToDosDateTime(LocalTime, LongRec(DOSFileTime).Hi,
         LongRec(DOSFileTime).Lo);
      Result := FileDateToDateTime(DOSFileTime);
   end;

   function FileTimeToDateTime(MyFileTime: TFileTime): TDateTime;
   var
      ST: TSystemTime;
      TZ: TTimeZoneInformation;
   begin
      GetTimeZoneInformation(TZ);
      FileTimeToSystemTime(MyFileTime, ST);
      SystemTimeToTzSpecificLocalTime(@TZ, ST, ST);
      Result := SystemTimeToDateTime(ST);
   end;

var
   TitleExists: Boolean;
   i: Integer;
   APath: string;
   r: Integer;
   sr: TSearchRec;

   LocalFileDate: TDateTime;
   LocalFileSize: Int64;
   IsGranted: Boolean;

   ModifiedTime: TFileTime;
   SystemTime: TSystemTime;
begin
   Result := False;

   APath := Path;
   if APath = '' then
      Exit;

   if APath[1] = '/' then
      APath[1] := '\';

   IsGranted := False;
   // 실행 파일이면 권한이 있는지를 체크해서 권한이 없으면 다운 받지 않는다.
   // 실행 파일 외의 파일은 날짜가 크면 무조건 다운 받는다.

   // 자기 자신이 업그레이드 되었다면...
   if UpperCase(Item.FileName) = UpperCase(ExtractFileName(Application.ExeName)) then
      IsGranted := True
   else
   begin
      if UpperCase(ExtractFileExt(Item.FileName)) = '.EXE' then
      begin
         for i := 0 to ExecList.Count - 1 do
         begin
            if UpperCase(Item.FileName) = UpperCase(PExecInfo(ExecList[i])^.ExeName + '.EXE') then
            begin
               IsGranted := True;
               Break;
            end;
         end;
      end
      else
      begin
         // 환경설정 파일은 다운받지 않는다.
         if (UpperCase(Item.FileName) = 'OCS.INI')
            // 개발 단계에서만 DB 접속 정보는 다운받지 않는다.
{$IFDEF DEV} or (UpperCase(Item.FileName) = 'CONNECT.CFG'){$ENDIF} then
            IsGranted := False
         else
            IsGranted := True;
      end;
   end;

   if not IsGranted then
      Exit;

   r := FindFirst(ExtractFilePath(Application.ExeName) + '..' + APath + '\' + Item.FileName,
      faAnyFile, sr);
   try
      if r = 0 then
      begin
         {
         ModifiedTime := sr.FindData.ftCreationTime;// sr.FindData.ftLastWriteTime;
         if FileTimeToSystemTime(ModifiedTime, SystemTime) then
           localFileDate := EncodeDateTime(SystemTime.wYear, SystemTime.wMonth, SystemTime.wDay,
                  SystemTime.wHour, SystemTime.wMinute, SystemTime.wSecond, SystemTime.wMilliseconds);

         localFileDate := DosDateTimeToFileTime( sr.FindData.ftLastWriteTime.dwLowDateTime
         }
         //localFileDate := FileAccessDateToDateTime( sr.FindData.ftLastWriteTime );

         //localFileDate := FileTimeToDateTime( sr.FindData.ftLastWriteTime );
         //localFileDate := FileDateToDateTime( sr.FindData.ftLastWriteTime.dwHighDateTime );
         localFileDate := FileDateToDateTime(
            FileAge(ExtractFilePath(Application.ExeName) + '..' + APath + '\' + sr.Name)
            );
         localFileSize := sr.Size;
      end;
   finally
      FindClose(sr);
   end;

   // 서버에 있는 파일의 수정일자가 더 최근이거나 또는 로컬에 파일이 없는 경우는 다운을 받는다.
   {
   if UpperCase(Item.FileName) = UpperCase(ExtractFileName(Application.ExeName)) then
     Exit;
   }

   if (r <> 0) or ((r = 0) and
      ((StrToInt64(FormatDateTime('yyyyMMddhhmmss', Item.ModifiedDate)) >
      StrToInt64(FormatDateTime('yyyyMMddhhmmss', LocalFileDate))) or
      (Item.Size <> LocalFileSize))) then
   begin
      //if ( ( r = 0 ) and ( Item.ModifiedDate > localFileDate ) ) or ( r <> 0 ) then begin
      New(pui);
      pui^.Path := Path;
      pui^.ExeName := Item.FileName;
      TitleExists := False;

      {
      ShowMessage( Item.FileName + #13 +
                   '서버 = ' + FormatDateTime('yyyy/MM/dd HH:mm:ss', Item.ModifiedDate) + #13 +
                   '로컬 = ' + FormatDateTime('yyyy/MM/dd HH:mm:ss', localFileDate) );
      }

      if UpperCase(Item.FileName) = UpperCase(ExtractFileName(Application.ExeName)) then
      begin
         pui^.Title := '메인 프로그램';
         TitleExists := True;
      end
      else
      begin
         for i := 0 to ExecList.Count - 1 do
            if UpperCase(Item.FileName) =
               UpperCase(PExecInfo(ExecList.Items[i])^.ExeName + '.EXE') then
            begin
               pui^.Title := PExecInfo(ExecList.Items[i])^.Title;
               TitleExists := True;
            end;
      end;

      if not TitleExists then
         pui^.Title := Item.FileName;

      pui^.Size := Item.Size;
      pui^.ModifiedDate := Item.ModifiedDate;
      Result := True;
   end;
end;

procedure TOCSMainForm.Download();
begin
   if UpdateList.Count <= 0 then
   begin
      Launch();
      ButtonLogin.Enabled := True;
      ButtonUpdate.Enabled := True;
      //ButtonNotice.Enabled := True;
   end
   else
   begin
      fModalessMsg.Close();

      Label2.Caption := '';
      Label3.Caption := '';
      Label4.Caption := '';
      Label5.Caption := '';
      ProgressBar1.Position := 0;
      ProgressBar2.Position := 0;
      ButtonExit.Caption := '중지';
      ButtonLogin.Enabled := False;
      ButtonUpdate.Enabled := False;
      //ButtonNotice.Enabled := False;

      Panel4.Visible := True;
      Animate1.Active := True;
      Animate2.Active := True;
      Application.ProcessMessages;

      DownloadThread := TDownloadThread.Create(IdFTP1, UpdateList, Label2,
         ProgressBar1, ProgressBar2, Label3, Label4, Label5);
      DownloadThread.FreeOnTerminate := True;
      DownloadThread.OnTerminate := ThreadTerminate;
      DownloadThread.Resume();

      Transffering := True;
   end;
end;

function TOCSMainForm.IsPermissionedFile(const ModuleName: string): Boolean;
var
   pei: PExecInfo;
   i: Integer;
begin
   Result := False;

   for i := 0 to ExecList.Count - 1 do
   begin
      pei := PExecInfo(ExecList.Items[i]);
      if (AnsiCompareText(UpperCase(pei^.ExeName) + '.EXE', UpperCase(ModuleName)) = 0)
         and (FileExists(ExtractFilePath(Application.ExeName) + ModuleName)) then
      begin
         Result := True;
         Break;
      end;
   end;
end;

// Download.ini 파일을 읽어서 사용할 수 있는 업무 리스트를 보여준다.
// 한 분야의 업무만 사용 가능한 경우에는 폴더를 만들지 않고 아이콘을 바로 화면에 보이도록 한다.

procedure TOCSMainForm.Launch();
var
   i: Integer;
   Node, ChildNode: TTreeNode;
begin
   IdFTP1.Disconnect();

   TreeView1.Items.Clear();
   TreeView1.Selected := nil;

   TreeView1.LoadFromFile(DOWNLOAD_INI);

   // 권한 없는 프로그램은 지운다.
   for i := TreeView1.Items.Count - 1 downto 0 do
   begin
      if UpperCase(ExtractFileExt(TreeView1.Items[i].Text)) <> '.EXE' then
         Continue;

      if not IsPermissionedFile(TreeView1.Items[i].Text) then
         TreeView1.Items[i].Delete;
   end;

   // 폴더 중 하위 프로그램이 없는 빈 폴더는 삭제한다.
   for i := TreeView1.Items.Count - 1 downto 0 do
   begin
      if UpperCase(ExtractFileExt(TreeView1.Items[i].Text)) = '.EXE' then
         Continue;

      if not TreeView1.Items[i].HasChildren then
         TreeView1.Items[i].Delete;
   end;

   Node := TreeView1.TopItem;
   if Node = nil then
   begin
      Modalessmsg('사용자 권한 설정이 잘못되었습니다.|전산실로 연락바랍니다.22', 0);
      Exit;
   end;

   // 루트 노드(사용가능한 업무 그룹) 의 개수가 하나 뿐이라면 폴더가 따로 필요없이 바로
   // 하위 프로그램 아이콘이 루트에 나와 주면 된다.
   if Node.getNextSibling = nil then
   begin
      ChildNode := Node.getFirstChild;
      while ChildNode <> nil do
      begin
         ChildNode.MoveTo(nil, naAdd);

         ChildNode := Node.getFirstChild;
      end;
      Node.Delete;
   end;

   LoadProgramList();

   ReadMailMonitorSetup(); // 메일 모니터 할지 여부 체크

   //ShowNotice();
end;

procedure TOCSMainForm.LoadProgramList();

   function GetProgramIcon(const AFileName: TFileName): Integer;
   var
      Icon: TIcon;
      Bitmap: TBitmap;
      SHFileInfo: TSHFileInfo;
   begin
      Result := -1;

      Icon := TIcon.Create();
      Bitmap := TBitmap.Create();
      try
         SHGetFileInfo(PChar(AFileName),
            FILE_ATTRIBUTE_NORMAL, SHFileInfo, SizeOf(SHFileInfo),
            SHGFI_LARGEICON or SHGFI_ICON);
         Icon.Handle := SHFileInfo.hIcon;
         Bitmap.PixelFormat := pf32bit;
         Bitmap.Canvas.Brush.Style := bsSolid;
         Bitmap.Canvas.Brush.Color := ListView1.Color;
         Bitmap.Width := IconImageList.Width;
         Bitmap.Height := IconImageList.Height;
         Bitmap.Canvas.Draw((Bitmap.Width div 2) - (Icon.Width div 2),
            (Bitmap.Height div 2) - (Icon.Height div 2), Icon);

         Result := IconImageList.Add(Bitmap, nil);
      finally
         Bitmap.Free;
         Icon.Free;
      end;
   end;

   procedure ItemsAdd(const FolderName: string);
   var
      j: Integer;
   begin
      // 실행파일일때
      if UpperCase(ExtractFileExt(FolderName)) = '.EXE' then
      begin
         // 실행 파일이 없으면 추가하지 않는다.
         if not FileExists(ExtractFilePath(Application.ExeName) + UpperCase(FolderName)) then
            Exit;

         for j := 0 to ExecList.Count - 1 do
         begin
            // 권한 검사
            if UpperCase(PExecInfo(ExecList[j])^.ExeName + '.EXE') = UpperCase(FolderName) then
            begin
               with ListView1.Items.Add do
               begin
                  Caption := PExecInfo(ExecList[j])^.Title;
                  ImageIndex := GetProgramIcon(ExtractFilePath(Application.ExeName) + FolderName);
                  StateIndex := -1;
                  Data := Pointer(dtExe);
               end;
               ListView1.Update();
               Break;
            end;
         end;
      end
         // 폴더일때
      else
      begin
         with ListView1.Items.Add do
         begin
            Caption := FolderName;
            ImageIndex := IDX_GROUP;
            StateIndex := -1;
            Data := Pointer(dtFolder);
         end;
         ListView1.Update();
      end;
   end;

var
   i: Integer;
   Node: TTreeNode;
begin
   ListView1.Items.Clear();

   // 상위로 가는 가상 폴더 생성 - 만일의 경우 오류가 나더라도 메인으로 다시 이동할 수
   // 있도록 한다.
   for i := IconImageList.Count - 1 downto 2 do
      IconImageList.Delete(i);

   with TreeView1 do
   begin
      // 최 상위 폴더
      if Selected = nil then
      begin
         TitleLabel.Caption := '원하시는 업무를 선택하십시요.';
         TitleLabel.Update();
         Node := TreeView1.Items[0];
         while Node <> nil do
         begin
            ItemsAdd(Node.Text);

            Node := Node.getNextSibling;
         end;
      end
         // 하위 폴더
      else
      begin
         TitleLabel.Caption := Selected.Text;
         TitleLabel.Update();
         with ListView1.Items.Add do
         begin
            Caption := CAPTION_UPDIR;
            ImageIndex := IDX_UP;
            StateIndex := -1;
            Data := Pointer(dtFolder);
         end;

         ListView1.Update();

         for i := 0 to Selected.Count - 1 do
            ItemsAdd(Selected.Item[i].Text);
      end;
   end;
end;

procedure TOCSMainForm.ShowNotice();
var
   LibHandle: THandle;
   //ShowPOS: TShowPOS;
begin
   StopMailMonitor();

   LibHandle := LoadLibrary('..\dll\POSDLL.DLL');
   try
      (*
          if LibHandle = HINSTANCE_ERROR then
            raise EDLLLoadError.Create('Unable to Load DLL');
          @ShowPOS := GetProcAddress(LibHandle, 'ShowPOS');

          if not (@ShowPOS = nil) then
            ShowPOS(Self.Handle, DM.Database1.Handle, g_userid, g_password)
          else
            ShowMessage(IntToStr(GetLastError));
           *)
   finally
      FreeLibrary(LibHandle);
   end;

   StartMailMonitor();
end;

procedure TOCSMainForm.ThreadTerminate(Sender: TObject);
var
   ProcessInfo: TProcessInformation;
   StartUpInfo: TStartupInfo;
   BatchFileName: string;
begin
   Transffering := False;
   Animate1.Active := False;
   Animate2.Active := False;
   Panel4.Visible := False;
   ButtonExit.Caption := '종료';
   ButtonLogin.Enabled := True;
   ButtonUpdate.Enabled := True;
   //ButtonNotice.Enabled := True;

   // 메인 프로그램이 업데이트 되어서 다운로드 받았다면
   if SelfUpdated then
   begin
      Modalessmsg('프로그램을 다시 시작하겠습니다.|잠시만 기다려 주십시요.', 1);

      BatchFileName := MakeBatchFile(TempDirectory + ExtractFileName(Application.ExeName),
         g_Userid, g_Password);

      FillChar(StartUpInfo, SizeOf(StartUpInfo), $00);
      StartUpInfo.dwFlags := STARTF_USESHOWWINDOW;
      StartUpInfo.wShowWindow := SW_HIDE;

      //ShowMessage('배치 실행합니다.'#13#13+BatchFileName);
      if CreateProcess(nil, PChar(BatchFileName), nil, nil, False, IDLE_PRIORITY_CLASS,
         nil, nil, StartUpInfo, ProcessInfo) then
      begin
         CloseHandle(ProcessInfo.hThread);
         CloseHandle(ProcessInfo.hProcess);
      end;

      Close();
   end
   else
      Launch();
end;

function TOCSMainForm.MakeBatchFile(const FileName, Userid,
   Password: string): string;
var
   BatchFile: TextFile;
begin
   Result := TempDirectory + '$$ocs.bat';

   AssignFile(BatchFile, Result);
   Rewrite(BatchFile);
   try
      // 메인프로그램 삭제
      { 삭제하지 않고 바로 이동한다.
      Writeln( BatchFile, ':TRY' );
      Writeln( BatchFile, 'DEL "' + Application.ExeName + '"' );
      Writeln( BatchFile, 'IF EXIST "' + Application.ExeName + '"' + ' GOTO TRY' );
      }

      Writeln(BatchFile, ':TRYMOVE');
      // 임시 폴더에 다운로드 받아둔 파일을 현재 파일로 대체
      Writeln(BatchFile, 'MOVE /y "' + FileName + '" "' + ExtractFilePath(Application.ExeName) +
         '"');
      Writeln(BatchFile, 'IF EXIST "' + FileName + '"' + ' GOTO TRYMOVE');
      // 메인 프로그램 실행
      Writeln(BatchFile, '"' + Application.ExeName + '" ' + g_Userid + ' ' + g_Password);
      {
      // 배치 파일 삭제
      Writeln( BatchFile, 'DEL "' + Result + '"' );
      }
   finally
      CloseFile(BatchFile);
   end;
end;

procedure TOCSMainForm.ListView1Click(Sender: TObject);
var
   i: Integer;
   Node: TTreeNode;
begin
   if (ListView1.Selected = nil) then
      Exit;

   Screen.Cursor := crHourGlass;
   try
      case Integer(ListView1.Selected.Data) of
         dtFolder:
            begin
               if ListView1.Selected.Caption = CAPTION_UPDIR then
                  TreeView1.Selected := TreeView1.Selected.Parent
               else
               begin
                  if TreeView1.Selected = nil then
                  begin
                     Node := TreeView1.Items[0];
                     while Node <> nil do
                     begin
                        if Node.Text = ListView1.Selected.Caption then
                        begin
                           TreeView1.Selected := Node;
                           Break;
                        end;
                        Node := Node.getNextSibling;
                     end;
                  end
                  else
                  begin
                     Node := TreeView1.Selected.getFirstChild;
                     while Node <> nil do
                     begin
                        if Node.Text = ListView1.Selected.Caption then
                        begin
                           TreeView1.Selected := Node;
                           Break;
                        end;
                        Node := Node.getNextSibling;
                     end;
                  end;
               end;

               LoadProgramList();
            end;
         dtExe:
            begin
               for i := 0 to ExecList.Count - 1 do
                  if UpperCase(ListView1.Selected.Caption) =
                     UpperCase(PExecInfo(ExecList.Items[i])^.Title) then
                  begin
                     //ShowMessage(g_userid + ' ' + g_password + ' ' + g_Hosptype + ' ' + g_Hosptype);
                     ShellExecute(Handle, nil,
                        PChar(ExtractFilePath(Application.ExeName) +
                           PExecInfo(ExecList.Items[i])^.ExeName +
                        '.exe'),
                        //PChar(g_userid + ' ' + g_password), nil, SW_SHOWNORMAL);
                        PChar(g_userid + ' ' + g_password + ' ' + g_Hosptype + ' ' + g_Hosptype),
                           nil,
                        SW_SHOWNORMAL);
                  end;
            end;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TOCSMainForm.Panel1MouseDown(Sender: TObject; Button: TMouseButton;
   Shift: TShiftState; X, Y: Integer);
begin
   ReleaseCapture;

   SendMessage(Handle, WM_NCLBUTTONDOWN, HTCAPTION, 0);
end;

{ TDownloadThread }

constructor TDownloadThread.Create(FTP: TIdFTP; DownloadList: TList;
   TitleLabel: TLabel; ChildProgress, ParentProgress: TProgressBar;
   ChildLabel, ParentLabel, CountLabel: TLabel);
var
   i: Integer;
begin
   inherited Create(True);

   Fftp := FTP;
   FList := DownloadList;
   FTitleLabel := TitleLabel;
   FChildProgress := ChildProgress;
   FParentProgress := ParentProgress;
   FChildLabel := ChildLabel;
   FParentLabel := ParentLabel;
   Fftp.OnWork := IdFTPWork;
   FCountLabel := CountLabel;

   TotalSize := 0;
   CurrentSize := 0;

   for i := 0 to FList.Count - 1 do
      TotalSize := TotalSize + PUpdateInfo(FList.Items[i])^.Size;
end;

destructor TDownloadThread.Destroy;
begin
   inherited Destroy();
end;

procedure TDownloadThread.Execute;

{
  function FileSetDateEx(Handle: Integer; Age: Integer): Integer; overload;
  var
    LocalFileTime, FileTime: TFileTime;
  begin
    Result := 0;
    if DosDateTimeToFileTime(LongRec(Age).Hi, LongRec(Age).Lo, LocalFileTime) and
      LocalFileTimeToFileTime(LocalFileTime, FileTime) and
      SetFileTime(Handle, @FileTime, @FileTime, @FileTime) then Exit;
    Result := GetLastError;
  end;

  function FileSetDateEx(const FileName: string; Age: Integer): Integer; overload;
  var
    f: THandle;
  begin
    f := FileOpen(FileName, fmOpenWrite);
    if f = THandle(-1) then
      Result := GetLastError
    else
    begin
      Result := FileSetDate(f, Age);
      FileClose(f);
    end;
  end;
 }

var
   Path: string;
   ServerFile, LocalFile: string;
begin
   inherited;
   CurrentIndex := 0;
   Synchronize(SetParentMax);
   SelfUpdated := False;

   try
      while (CurrentIndex < FList.Count) and (not Terminated) do
      begin
         CurrentSize := PUpdateInfo(FList.Items[CurrentIndex])^.Size;
         FileName := PUpdateInfo(FList.Items[CurrentIndex])^.ExeName;
         Path := PUpdateInfo(FList.Items[CurrentIndex])^.Path;

         if (Path[1] = '\') or (Path[1] = '/') then
            Delete(Path, 1, 1);

         ServerFile := ServerUpdatePath + '/' + Path + '/' + FileName;
         // 메인프로그램이 업데이트 되었으면 일단 임시 폴더에 다운로드 받아두고
         // 종료시에 덮어씌운 다음 다시 실행 시킨다.
         if UpperCase(FileName) = UpperCase(ExtractFileName(Application.ExeName)) then
         begin
            LocalFile := TempDirectory + FileName;
            SelfUpdated := True;
         end
         else
            LocalFile := ExtractFilePath(Application.ExeName) + '..\' + Path + '\' + FileName;

         Synchronize(SetCurrentFile);
         Sleep(0);

         try
            Fftp.Get(ServerFile, LocalFile, True, False);
         except
            on E: EFCreateError do
            begin
               Application.MessageBox(PChar('다음 프로그램이 실행 중이어서 업데이트 할 수 없습니다.'#13
                  +
                  '프로그램을 종료하신 후에 다시 업데이트 하십시요.'#13#13 +
                  '[ ' + PUpdateInfo(FList.Items[CurrentIndex])^.Title + ' ]'),
                  PChar('업데이트 오류'),
                  MB_OK + MB_ICONINFORMATION);
               Inc(CurrentIndex);
               TotalTransferedSize := TotalTransferedSize + CurrentSize;
               Continue;
            end
         else
            begin
               raise;
               Inc(CurrentIndex);
               TotalTransferedSize := TotalTransferedSize + CurrentSize;
               Continue;
            end;
         end;

         TotalTransferedSize := TotalTransferedSize + CurrentSize;

         //if not Pos('.exe', LowerCase(LocalFile)) > 0 then
         begin
            //if CurrentTransferedSize = CurrentSize then
            begin
               // 파일 수정일자를 서버에 있는 파일의 일자와 동일하게 맞추어 준다.
               FileSetDate(LocalFile,
                  DateTimeToFileDate(PUpdateInfo(FList.Items[CurrentIndex])^.ModifiedDate));
            end;
         end;

         Inc(CurrentIndex);
      end;

   finally
      Fftp.Disconnect();
   end;

   if not Fftp.Connected then
   begin
      if Terminated and (CurrentTransferedSize < CurrentSize) then
         if FileExists(LocalFile) then
            DeleteFile(LocalFile);
   end;
end;

procedure TDownloadThread.IdFTPWork(Sender: TObject; AWorkMode: TWorkMode;
   const AWorkCount: Integer);
begin
   CurrentTransferedSize := AWorkCount;

   Synchronize(SetTransfered);

   if Terminated then
      Fftp.Abort();
end;

procedure TDownloadThread.SetCurrentFile;
begin
   CurrentTransferedSize := 0;
   FChildProgress.Position := 0;
   FChildProgress.Max := CurrentSize;
   FCountLabel.Caption := IntToStr(CurrentIndex + 1) + ' / ' + IntToStr(FList.Count) +
      ' 번째 파일을 다운로드 중입니다.';
   FChildLabel.Caption := S_UDPATE_O_PERCENT;
   FTitleLabel.Caption := Format(S_UPDATE_CURRENTFILE, [PUpdateInfo(FList.Items[CurrentIndex]
         )^.Title]);
end;

procedure TDownloadThread.SetParentMax;
begin
   FParentProgress.Position := 0;
   FParentProgress.Max := TotalSize;
   FChildProgress.Position := 0;
   FParentLabel.Caption := S_UDPATE_O_PERCENT;
   FChildLabel.Caption := S_UDPATE_O_PERCENT;
   FCountLabel.Caption := SUpdater_1 + IntToStr(FList.Count);
   TotalTransferedSize := 0;
   CurrentTransferedSize := 0;
end;

procedure TDownloadThread.SetTransfered;
const
   PERCENT = '%d %%';
begin
   FChildProgress.Position := CurrentTransferedSize;
   FParentProgress.Position := TotalTransferedSize + CurrentTransferedSize;
   FChildLabel.Caption := Format(PERCENT, [Round(CurrentTransferedSize / CurrentSize * 100)]);
   FParentLabel.Caption := Format(PERCENT, [Round((TotalTransferedSize + CurrentTransferedSize)
         / TotalSize * 100)]);
end;

procedure TOCSMainForm.StartMailMonitor;
begin
   if DoMailMonitor then
      TimerMAIL.Enabled := True;
end;

procedure TOCSMainForm.StopMailMonitor;
begin
   TimerMAIL.Enabled := False;

   // 메일이 있으면 창 닫기
   CloseMessage();
end;

procedure TOCSMainForm.TimerMAILTimer(Sender: TObject);
var
   //v_mailcount: Variant;
   v_meddept, v_hname, v_rsltname: Variant;
   CopyData: TCopyDataStruct;
   nLen: integer;
   AData, tmpData: string;
   rows, i: Integer;
begin
   // 읽지 않은 메일 내용 가져오기
   rows := WVR_DTA_MDXMAILT_QRY02(g_userid, v_meddept, v_hname, v_rsltname);
   {
   // 읽지 않은 메일 수가 몇개인가?
   rows := WVR_DTA_MDXMAILT_QRY01(g_userid, v_mailcount);
   }
   // 한번 이라도 쿼리 오류가 발생하면 즉시 모니터링 중지
   if rows < 0 then
   begin
      StopMailMonitor;
      Exit;
   end;

   if rows > 0 then
   begin
      for i := 0 to rows - 1 do
      begin
         if tmpData <> '' then
            tmpData := tmpData + #13;
         tmpData := tmpData + Format(MAIL_PREVIEW_FORMAT, [v_meddept[i], v_hname[i],
            v_rsltname[i]]);
      end;

      AData := tmpData; //Format(MAIL_PREVIEW_FORMAT, [v_meddept[0], v_hname[0], v_rsltname[0]]);
      {
      // 새 메일이 있는 경우
      if v_mailcount[0] > 0 then begin
        AData := Format(MAIL_COUNT_FORMAT, [StrToInt(v_mailcount[0])]);
      }
      nLen := Length(AData) + 1;
      AData := AData + #0;

      with CopyData do
      begin
         cbData := nLen;
         lpData := pChar(AData);
      end;

      SendMessage(Handle, WM_COPYDATA, 0, LongInt(@CopyData));
   end
      // 새 메일이 없는 경우 메세지 창 닫기
   else
      CloseMessage();
end;

procedure TOCSMainForm.WMCopyData(var msg: TMessage);
var
   strReceive: string;
begin
   strReceive := pChar(pCopyDataStruct(Msg.lParam)^.lpData);
   ViewMessage(strReceive);
end;

procedure TOCSMainForm.ShowMail;
//var
  //ShowNewMail: TShowNewMail;
begin
   StopMailMonitor();

   MailDLLHandle := LoadLibrary('..\dll\POSDLL.DLL');
   (*
     if MailDLLHandle = HINSTANCE_ERROR then
       raise EDLLLoadError.Create('Unable to Load DLL');
     @ShowNewMail := GetProcAddress(MailDLLHandle, 'ShowNewMail');

     if not (@ShowNewMail = nil) then
       ShowNewMail(Self.Handle, Self.Handle, DM.Database1.Handle, g_userid, g_password)
     else
       ShowMessage(IntToStr(GetLastError));
      *)
end;

procedure TOCSMainForm.WMDllFormClose(var msg: TMessage);
begin
   Application.ProcessMessages();

   FreeLibrary(MailDLLHandle);
   MailDLLHandle := 0;

   StartMailMonitor();
end;

procedure TOCSMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   StopMailMonitor();
end;

procedure TOCSMainForm.WMShowMail(var msg: TMessage);
begin
   Application.ProcessMessages();

   ShowMail();
end;

procedure TOCSMainForm.ReadMailMonitorSetup;
begin
   if FileExists(UPDATE_INI) then
   begin
      with TIniFile.Create(UPDATE_INI) do
      try // 기본은 모니터링 하지 않는다.
         DoMailMonitor := ReadBool('Mail', 'Monitoring', False);
         if DoMailMonitor then // 디폴트 60초(1분에 한번씩 검사하는 걸로 한다.
            TimerMAIL.Interval := ReadInteger('Mail', 'Interval', 60) * 1000;
      finally
         Free;
      end;
   end
   else
      DoMailMonitor := False;
end;

procedure TOCSMainForm.ButtonExitClick(Sender: TObject);
begin
   if Transffering then
      DownloadThread.Terminate
   else
      Close();
end;

procedure TOCSMainForm.ButtonUpdateClick(Sender: TObject);
begin
   ExecListClear();
   SelfUpdated := False;
   { 2004/09/10  Falco 그 동안에 퍼미션이 변한것이 있는지 다시 조회 해 본다. }
   if not GetUserPermission() then
      Exit;

   UpdateListClear();

   IsUpdatable := True;

   if ConnectUpdateServer() then // 업데이트 가능 여부에 상관없이 다시 업데이트 확인
      if not CheckUpdate() then
         Exit;

   Download();
end;

procedure TOCSMainForm.ButtonLoginClick(Sender: TObject);
begin
   StopMailMonitor();

   ListView1.Items.Clear();
   ExecListClear();
   UpdateListClear();
   Memo1.Lines.Clear();
   ClearUserInfo();

   Relogin := True;
   PostMessage(Handle, WM_FORMLOADED, 0, 0);
end;

procedure TOCSMainForm.ButtonNoticeClick(Sender: TObject);
begin
   //ShowNotice();
end;

procedure TOCSMainForm.ButtonPasswordClick(Sender: TObject);
begin
   with TWVRFM1002.Create(Self) do
   try
      ShowModal();
   finally
      Free;
   end;
end;

procedure TOCSMainForm.CheckPasswordValidTerm;
const
   PASSWORD_INVALID = '비밀번호 유효기간 %d 일이 초과하였습니다.'#13 +
      '보안을 위해서 비밀번호를 변경 해 주십시요.'#13#13 +
      '지금 비밀번호를 변경하시려면 "예"를'#13 +
      '비밀번호 유효기간을 다시 연장하시려면 "아니오"를'#13 +
      //'비밀번호를 변경하지 않으시려면 "취소"를'#13 +
      '선택 해 주십시요.';
   PASSWORD_DELAYED = '비밀번호 유효기간이 앞으로 %d 일간 연장되었습니다.';
var
   va_pwupdtt, va_checkterm: Variant;
   Pwupdtt: TDateTime;
   checkterm: Integer;
begin
   // 최종 비밀번호를 변경한 날짜
   res := WVR_DTA_COUSERMT_QRY02(g_userid, va_pwupdtt);
   if IsError('WVR_DTA_COUSERMT_QRY02') then
      Exit;

   // 비밀번호 유효기간이 기록된 일수
   res := WVR_DTA_COPSWCKT_QRY01(va_checkterm);
   if IsError('WVR_DTA_COPSWCKT_QRY01') then
      Exit;

   // 비밀번호 유효기간이 0 이면 유효기간 체크를 하지 않는다.
   if va_checkterm[0] > 0 then
   begin
      Pwupdtt := StrToDate(va_pwupdtt[0]);
      checkterm := va_checkterm[0];

      // 비밀번호 유효기간이 지났으면
      if DaysBetween(Pwupdtt, Now()) >= checkterm then
      begin
         case MessageBox(Handle, PChar(Format(PASSWORD_INVALID, [checkterm, checkterm])),
            PChar('비밀번호'), MB_ICONEXCLAMATION + MB_YESNOCANCEL) of
            ID_YES:
               begin
                  with TWVRFM1002.Create(Self) do
                  try
                     ShowModal();
                  finally
                     Free;
                  end;
               end;
            ID_NO:
               begin
                  res := WVR_DTA_COUSERMT_UPD02(g_userid);
                  if IsError('WVR_DTA_COUSERMT_UPD02') then
                     Exit;
                  MessageBox(Handle, PChar(Format(PASSWORD_DELAYED, [checkterm])),
                     PChar('비밀번호 연장'), MB_ICONINFORMATION + MB_OK);
               end;
            ID_CANCEL: { DO NOTHING };
         end;
      end;
   end;
end;

procedure TOCSMainForm.WMSettingChange(var msg: TMessage);
begin
   Application.ProcessMessages();

   SetDateTimeFormat();
end;

procedure TOCSMainForm.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if ButtonSwitch.Visible then ButtonSwitch.Visible := False
    else ButtonSwitch.Visible := True;
  end;
end;

procedure TOCSMainForm.ButtonSwitchClick(Sender: TObject);
var
   MyIniFile: TIniFile;
begin
   try
    if ButtonSwitch.Tag = 0 then
      ButtonSwitch.Tag := 1
    else ButtonSwitch.Tag := 0;
      // 모듈이 실행된 위치를 시스템의 기본 경로로 변경한다.
      SetCurrentDir(ExtractFilePath(ParamStr(0)));
   except
      on e: exception do
      begin
         ShowMessage('환경파일 설정중 오류가 발생하였습니다.' + #13 + e.Message);
         Application.Terminate;
         Exit;
      end;
   end;

   // 현재경로로부터 ini파일의 상대경로를 지정하고 ini파일을 open한다.
   MyIniFile := TIniFile.Create('..\cfg\SNUDH.INI');
   try

      with MyIniFile do
      begin
        if ButtonSwitch.Tag = 0 then
        begin
          WriteString('CONNECT', 'DATABASE', 'mis');
          Label14.Visible := False;
        end
        else
        begin
          WriteString('CONNECT', 'DATABASE', 'mis1');
          Label14.Visible := True;
        end;
         // 시스템에서 최종적으로 ini파일을 open하여 사용한 날짜 정보를 체크하기위해서.
         WriteString('INIVERSION', 'LASTUPDATE', DateTimeToStr(now));
      end;

   finally
      MyIniFile.Free;
   end;

end;

end.

