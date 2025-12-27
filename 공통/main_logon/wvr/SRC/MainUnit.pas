unit MainUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, JPEG, StdCtrls, ComCtrls, BDE, IdBaseComponent,
  IdComponent, IdTCPConnection, IdTCPClient, IdFTP, IdFTPList, ImgList,
  //GradRoundBtn,
  ActnList, //ShadowUnit, XPMan,
  RzListVw, RzPanel,
  RzPrgres, RzButton, RzEdit, GIFImage;

const
  WM_FORMLOADED    = WM_USER + 7413;
  WM_COPYDATA      = $004A;
  WM_DLLFORM_CLOSE = WM_USER + 8872;
  WM_SHOWMAIL      = WM_USER + 8873;
  WM_UPDATE        = WM_USER + 8874;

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
    FChildProgress, FParentProgress: TRzProgressBar;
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
    constructor Create(FTP: TIdFTP;
                       DownloadList: TList;
                       TitleLabel: TLabel;
                       ChildProgress, ParentProgress: TRzProgressBar;
                       CountLabel: TLabel);

    destructor Destroy(); override;
  end;

  TCopyDataStruct = record
    dwData: DWORD;
    cbData: DWORD;
    lpData: Pointer;
  end;

  TOCSMainForm = class(TForm)
    IdFTP1: TIdFTP;
    IconImageList: TImageList;
    TimerMAIL: TTimer;
    ImageList1: TImageList;
    ActionList1: TActionList;
    ReloginAction: TAction;
    PosAction: TAction;
    UpdateAction: TAction;
    PasswordAction: TAction;
    MailAction: TAction;
    AboutAction: TAction;
    TimerUPDATE: TTimer;
    ViewServerAction: TAction;
    PanelMain: TRzPanel;
    Image5: TImage;
    RzPanel2: TRzPanel;
    Image7: TImage;
    PanelLOGIN: TRzPanel;
    PanelUPDATE: TRzPanel;
    PanelBOARD: TRzPanel;
    PanelPASSWORD: TRzPanel;
    PanelEXIT: TRzPanel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    NameLabel: TLabel;
    WorkGroupLabel: TLabel;
    GrpLabel: TLabel;
    DateLabel: TLabel;
    TimeLabel: TLabel;
    IPLabel: TLabel;
    MeddeptLabel: TLabel;
    RzPanel9: TRzPanel;
    ListView1: TRzListView;
    TitleLabel: TLabel;
    Label1: TLabel;
    LabelServerNameDP: TLabel;
    LabelServerInfo: TLabel;
    LabelServerName: TLabel;
    PanelProgress: TRzPanel;
    ProgressBar1: TRzProgressBar;
    ProgressBar2: TRzProgressBar;
    Label5: TLabel;
    Label2: TLabel;
    Animate1: TAnimate;
    Animate2: TAnimate;
    ButtonSwitch: TRzBitBtn;
    Label3: TLabel;
    ComNameLabel: TLabel;
    PanelNOTICE: TPanel;
    ListBoxEXEFile: TListBox;
    ListBoxEXETitle: TListBox;
    LabelBOARDMSG: TLabel;
    RzPanel1: TRzPanel;
    Image8: TImage;
    Image6: TImage;
    Memo1: TRzRichEdit;
    TreeView1: TTreeView;
    Label4: TLabel;
    Label6: TLabel;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ListView1Click(Sender: TObject);
    procedure Panel1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure TimerMAILTimer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ButtonSwitchClick(Sender: TObject);
    procedure ReloginActionExecute(Sender: TObject);
    procedure PosActionExecute(Sender: TObject);
    procedure UpdateActionExecute(Sender: TObject);
    procedure PasswordActionExecute(Sender: TObject);
    procedure PanelNOTICEClick(Sender: TObject);
    procedure AboutActionExecute(Sender: TObject);
    procedure IdFTP1WorkEnd(Sender: TObject; AWorkMode: TWorkMode);
    procedure TimerUPDATETimer(Sender: TObject);
    procedure ListView1KeyPress(Sender: TObject; var Key: Char);
    procedure ViewServerActionExecute(Sender: TObject);
    procedure PanelEXITClick(Sender: TObject);
    procedure PanelLOGINMouseEnter(Sender: TObject);
    procedure PanelLOGINMouseLeave(Sender: TObject);
    procedure PanelLOGINClick(Sender: TObject);
    procedure PanelBOARDClick(Sender: TObject);
    procedure PanelUPDATEClick(Sender: TObject);
    procedure PanelPASSWORDClick(Sender: TObject);
    
  private
    ExecList: TList; // 허가 된 프로그램 목록

    UpdateList: TList; // 업데이트 해야 할 파일 목록
    DownloadThread: TDownloadThread;
    Transffering: Boolean;
    Relogin: Boolean;
    MailDLLHandle: THandle;
    DoMailMonitor: Boolean; // 메일 모니터 할지 여부
    DoUpdateMonitor: Boolean; // 업데이트 모니터 할지 여부
    LoginTime: string;

    UploadStream: TMemoryStream;
    procedure WMFormLoaded(var msg: TMessage); message WM_FORMLOADED;
    procedure WMDllFormClose(var msg: TMessage); message WM_DLLFORM_CLOSE;
    procedure WMShowMail(var msg: TMessage); message WM_SHOWMAIL;
    procedure WMUpdate(var msg: TMessage); message WM_UPDATE;
    
    procedure ExecListClear(); // 프로그램 목록 삭제(다시 읽을 경우 및 종료시 사용)
    procedure UpdateListClear();
    procedure SetUserInfo();
    procedure ClearUserInfo();

    function GetUserPermission(): Boolean; // 허가된 목록 가져오기
    function ConnectUpdateServer(const VisibleMessage: Boolean): Boolean; // 업데이트 서버에 접속
    function CheckUpdate(const VisibleMessage: Boolean): Boolean; // 업데이트 목록 확인
    function GetDeptName(const meddept: string): string;
    procedure Download();
    procedure Launch();
    procedure LoadProgramList();
    procedure ShowNotice(const ShowEmpty: Boolean);
    procedure CheckNewServer();

    function IsNeedUpdate(const Path: string; const Item: TIdFTPListItem;
      var PUI: PUpdateInfo): Boolean;

    function IsPermissionedFile(const ModuleName: string): Boolean;

    function MakeBatchFile(const FileName, Userid, Password: string): string;

    procedure ThreadTerminate(Sender: TObject);

    procedure ReadMailMonitorSetup();
    procedure WMCopyData(var msg: TMessage); message WM_COPYDATA;

    procedure CheckPasswordValidTerm();
    procedure ReadSettings();
    procedure DestroyUploadStream();

    procedure GetBulletinBoard;

    function GetMeddept(i_id: string): string;
    
  public
    procedure ShowMail();
    procedure StartMailMonitor();
    procedure StopMailMonitor();

    procedure StartUpdateMonitor();
    procedure StopUpdateMonitor();

    procedure DisplayServerType(const IsReal: Boolean);
    procedure ChangeDBServer();
  end;

function Logined(const OwnerHandle: THandle): Boolean;
function LoginedFromId(const OwnerHandle: THandle; const Id, Password, SelectedMeddept: string): Boolean;

var
  OCSMainForm: TOCSMainForm;

  TempDirectory: string;
  SelfUpdated: Boolean; // wvr.exe 가 업데이트 되었는가?
  ConfigChanged: Boolean; // 서버 설정 파일이 업데이트 되었는가?
  ServerUpdatePath: string;
  IsUpdatable: Boolean; // 업데이트 가능한가?

resourcestring
  TEST_SERVERNAME = '개발시스템';
  REAL_SERVERNAME = '운영시스템';
  CHANGE_SERVERNAME= '서버 전환';
  MAIL_COUNT_FORMAT = '%d 개의 새 메일이 있습니다.';
  MAIL_PREVIEW_FORMAT = '[%s:%s] %s'#7'%s'#7'%s'#7'%s';
  UPDATE_FORMAT = '다음 프로그램이 업데이트 되었습니다.'#13+
                  '해당 프로그램을 종료하신 후 업데이트 하십시요.'#13#13;
  UPDATE_CLICK  = '여기를 클릭하시면 지금 업데이트 하실 수 있습니다.';
  CONFIRM_CONNECTION_TEST_SERVER = '현재 접속이 개발서버로 접속되어 있습니다.'#13#13+
                   '개발서버에서 작업 할 경우 심각한 문제가 발생할 수 있습니다.'#13+
                   '개발서버에서 작업 한 후에는 반드시 모든 프로그램을 종료 하시고'#13+
                   'OCS 프로그램을 다시 실행하셔야 합니다.'#13#13+
                   '그래도 개발서버에 접속하시겠습니까?'#13#13+
                   '이 메세지에 대한 자세한 정보를 원하시면 의료정보팀으로 문의하십시요.';
  CHANGE_SERVER_CAPTION = '접속 연결 변경';

implementation

uses IniFiles, ShellAPI, wvr_dta_i01_c,// uModalessMsg,
  uDM, wvr_func, uResources,
  NetworkComfunc, MessageUnit, DateUtils, Registry, wvrum1002, DLLUnit;
//  wvrum1003;

{$R *.dfm}

type
  TShowPOS = procedure(AppHwnd: THandle; DBHandle: hDBIDb; userid, passwd: string); stdcall;

  TCheckNewMailAndNotice = function( AppHwnd: THandle; DBHandle: hDBIDb; userid: string ): LongInt; stdcall;

  TShowNewMail = procedure(AppHwnd: THandle; OwnerHandle: THandle; DBHandle: hDBIDb; userid, passwd: string); stdcall;
  EDLLLoadError = class(Exception);

  TCopyDataRec = record
    MessageString: string;

  end;

const
     IDX_GROUP = 0;
     IDX_UP = 1;

     dtFolder = 0;
     dtExe = 1;

resourcestring
     S_UDPATE_O_PERCENT = '0 %';
     SUpdater_1 = '1 / ';
     S_UPDATE_CURRENTFILE = '%s 을(를) 업데이트 중입니다...';
     CAPTION_UPDIR = '[ .. ]';

  // login.dll 파일도 업데이트 할 수 있도록 동적으로 로딩한다.


function Logined(const OwnerHandle: THandle): Boolean;
type
    TCheck_User = function(AppHwnd: THandle; var Conect_String: string;
                           var UserId: string;
                           var UserName: string;
                           var Password: string;
                           var Grade: string;
                           var Hosptype: string;
                           var Groupw: string;
                           var Groupb: string;
                           var Secret: string;
                           var Pwupdtt: string;
                           var workdept): Boolean; stdcall;

var
   Check_User: TCheck_User;
   dllHandle: THandle;
   Conect_String: string;
begin
     Result := False;

     Conect_String := MIS_DATABASE;
     dllHandle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName) + LOGONDLL));
     try
        if dllHandle = HINSTANCE_ERROR then
           raise Exception.Create('Cannot load ''Logon.dll'' ');

        @Check_User := GetProcAddress(dllHandle, 'Check_User');
        if @Check_User <> nil then begin
           Result := Check_User(OwnerHandle, Conect_String,
                                g_UserId,
                                g_UserName,
                                g_Password,
                                g_Grade,
                                g_Hosptype,
                                g_Groupw,
                                g_Groupb,
                                g_Secret,
                                g_Pwupdtt,
                                g_Workdept);

           g_IpAddr := GetIPAddress;

           if not GetWorkGroupAndComputerName(g_WorkGroup, g_ComputerName) then
              ShowMessage('NetWork상의 WorkGroup과 ComputerName 정보를 읽을수 없습니다!');

           //
           //
           //
           
        end
        else
            raise Exception.Create('Cannot load function ''Check_User'' ');
     finally
            FreeLibrary(dllHandle);
     end;
end;

function LoginedFromId(const OwnerHandle: THandle; const Id, Password, SelectedMeddept: string): Boolean;
type
    TCheck_User_Pass = function(AppHwnd: THandle; var Conect_String: String;
                               var UserId: string;
                               var UserName: string;
                               var Password: string;
                               var Grade: string;
                               var Hosptype: string;
                               var Groupw: string;
                               var Groupb: string;
                               var Secret: string;
                               var Pwupdtt: string;
                               var Workdept: string): Boolean; stdcall;
var
   Check_User_Pass: TCheck_User_Pass;
   dllHandle: THandle;
   Conect_String: string;
begin
     Result := False;
     Conect_String := MIS_DATABASE;
     dllHandle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName)+LOGONDLL));
     try
        g_Userid := Id;
        g_Password := Password;
        g_SelectedMeddept := SelectedMeddept;

        if dllHandle = HINSTANCE_ERROR then
           raise Exception.Create('Cannot load ''logon.dll'' ');
        @Check_User_Pass := GetProcAddress(dllHandle, 'Check_User_Pass');
        if @Check_User_Pass <> nil then begin
           Result := Check_User_Pass(OwnerHandle, Conect_String,
                                     g_Userid,
                                     g_UserName,
                                     g_Password,
                                     g_Grade,
                                     g_Hosptype,
                                     g_Groupw,
                                     g_Groupb,
                                     g_Secret,
                                     g_Pwupdtt,
                                     g_workdept);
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

     ExecList         := TList.Create();
     UpdateList       := TList.Create();
     
     Transffering     := False;
     SelfUpdated      := False;
     ConfigChanged    := False;
     ServerUpdatePath := '';
     MsgForm          := nil;

     ButtonSwitch.Caption    := CHANGE_SERVERNAME;
     LabelServerInfo.Visible := False;
     LabelServerName.Visible := False;
     ButtonSwitch.Visible    := False;
end;

procedure TOCSMainForm.CheckNewServer();
var
   ResourceStream: TResourceStream;
begin
     //Update.ini 파일이 없는 경우는 이전 버전이라고 보고 새 알리아스를 등록하는 과정까지
     //연속으로 실시한다.
     
     if not FileExists(ExtractFilePath(Application.ExeName) + UPDATE_INI) then begin
        ResourceStream := TResourceStream.Create(HInstance, 'UPDATEINFO', RT_RCDATA);
        try
           ResourceStream.SaveToFile(ExtractFilePath(Application.ExeName)+UPDATE_INI);
        finally
               ResourceStream.Free;
        end;
     end;
end;

procedure TOCSMainForm.ExecListClear;
var
   i: Integer;
   pei: PExecInfo;
begin
//     ListBoxEXEFile.Items.Clear;
//     ListBoxEXETitle.Items.Clear;

     for i := ExecList.Count - 1 downto 0 do begin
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
     for i := UpdateList.Count - 1 downto 0 do begin
         pui := PUpdateInfo(UpdateList.Items[i]);
         Dispose(pui);
         UpdateList.Delete(i);
     end;
     
     UpdateList.Clear();
end;

procedure TOCSMainForm.SetUserInfo();
  function ConvIPAddress(i_ip: string): string;
  var
     n: Integer;
  begin
       n := Pos('.', i_ip);
       if n > 0 then begin
          i_ip := Copy(i_ip, n+1, Length(i_ip) - n);
       end;

       n := Pos('.', i_ip);
       if n > 0 then begin
          i_ip := Copy(i_ip, n+1, Length(i_ip) - n);
       end;

       Result := '*.*.' + i_ip;
  end;
var
   vgrpname, vlogintime: Variant;
   res: Integer;

   my_date: TDatetime;
begin
//     my_date := GetNowDateTime;

     NameLabel.Caption := g_userName;


     DateLabel.Caption := FormatDateTime('yyyy/MM/dd', Now());//FormatDateTime('yyyy/mm/dd', my_date);
     TimeLabel.Caption := FormatDateTime('hh:mm:ss', Now());//FormatDateTime('hh:mm:ss', my_date);

     ComNameLabel.Caption := g_ComputerName;
     WorkGroupLabel.Caption := g_WorkGroup;
     
     IPLabel.Caption := ConvIPAddress(g_IpAddr);
     if g_SelectedMeddept = '' then begin
        MeddeptLabel.Caption := '';
        MeddeptLabel.Visible := False;
     end
     else begin
          MeddeptLabel.Caption := GetDeptName(g_SelectedMeddept);
          MeddeptLabel.Visible := True;
     end;

     res := WVR_DTA_COUSERMT_QRY01(g_userid, vgrpname, vlogintime);
     if res < 0 then begin
        SQLError('WVR_DTA_COUSERMT_QRY01');
        Exit;
     end;

     if res = 0 then begin
        MessageBox(mtWarning, '사용자의 그룹이 잘못 설정되었습니다.', '전산 담당자에게 문의 바랍니다.', False);
        Exit;
     end;

     GrpLabel.Caption  := string(vgrpname[0]);

     DateLabel.Caption := Copy(vlogintime[0], 1, 10);
     TimeLabel.Caption := Copy(vlogintime[0], 12, 8);


     //
     //
     //
//     GetBulletinBoard;
end;

procedure TOCSMainForm.ClearUserInfo();
begin
     g_UserId    := '';
     g_UserName  := '';
     g_Password  := '';
     g_Grade     := '';
     g_Hosptype  := '';
     g_Groupw    := '';
     g_Groupb    := '';
     g_Secret    := '';
     g_Pwupdtt   := '';
     
     NameLabel.Caption := '';
     TimeLabel.Caption := '';
     ComNameLabel.Caption := '';
     WorkGroupLabel.Caption := '';
     IPLabel.Caption := '';
     GrpLabel.Caption := '';
     MeddeptLabel.Caption := '';
     MeddeptLabel.Visible := False;

     LabelServerInfo.Visible := False;
     ButtonSwitch.Visible := False;
     LabelServerName.Visible := False;

     TitleLabel.Caption := '로그인 하십시요.';

     PanelNOTICE.Visible := False;
     Memo1.ReadOnly := True;
end;

procedure TOCSMainForm.FormDestroy(Sender: TObject);
begin
     if Assigned(ResourceStream) then
        FreeAndNil(ResourceStream);

     UpdateListClear();
     ExecListClear();

     UpdateList.Free;
     ExecList.Free;
end;

procedure TOCSMainForm.FormShow(Sender: TObject);
begin
     ReadSettings();

     PostMessage(Handle, WM_FORMLOADED, 0, 0);
end;

procedure TOCSMainForm.WMFormLoaded(var msg: TMessage);
var
   LoginResult: Boolean;
begin
     LoginResult := True;

//     DM.Connect();

     if Relogin then
        LoginResult := Logined(Self.Handle);

     if not LoginResult then begin
        Close();
        Exit;
     end;

     //if not LoginWrite(Self.Name, LoginTime) then
     //  raise Exception.Create(Self.Name + ' 로그 기록에 실패하였습니다.');

     Self.BringToFront();

     SetUserInfo();

     UpdateListClear();
     ExecListClear();

     {
     PanelNOTICE.Visible := g_groupw = 'K1';
     Memo1.ReadOnly := g_groupw <> 'K1';
     }

     Application.ProcessMessages();

     // 비밀번호 유효기간 체크
     CheckPasswordValidTerm();

     SelfUpdated := False;
     ConfigChanged := False;

     if not GetUserPermission() then
        Exit;

     if ConnectUpdateServer(True) then
        CheckUpdate(True);

     Download();

//     dm.Disconnect();
end;

function TOCSMainForm.GetUserPermission: Boolean;
var
   v_rtbl, v_rtblnm: Variant;
   i: Integer;
   pei: PExecInfo;
   res: Integer;
begin
     Result := False;

     res := WVR_DTA_COEXUSRT_QRY01(g_userid, g_grade, g_secret, v_rtbl, v_rtblnm);
     if res < 0 then begin
        SQLError('WVR_DTA_COEXUSRT_QRY01');
        Exit;
     end;
     if res = 0 then begin
        MessageBox(mtWarning, '현재 사용자에게 등록되어 있는 프로그램이 하나도 없습니다.',
                              '전단 담당자에게 문의하세요.', False);
        Exit;
     end;
{
     for i := 0 to res - 1 do begin
         ListBoxEXEFile.Items.Add(v_rtbl[i]);
         ListBoxEXETitle.Items.Add(v_rtblnm[i]);
     end;
}
   for i := 0 to res - 1 do
   begin
      New(pei);
      pei^.ExeName := v_rtbl[i];
      pei^.Title := v_rtblnm[i];

      ExecList.Add(pei);
   end;

   Result := True;
end;

function TOCSMainForm.ConnectUpdateServer(const VisibleMessage: Boolean): Boolean;
begin
     Result := False;

     if VisibleMessage then
        MessageBox(mtInformation, '업데이트 서버에 접속 중입니다.', '잠시만 기다려 주십시요...', True);

     with TIniFile.Create(ExtractFilePath(Application.ExeName) + UPDATE_INI) do begin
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
                 self.Refresh;
                 Free;
          end;

          try
             IdFTP1.Connect();

             Result := True;
          except
                if VisibleMessage then
                   MessageBox(mtWarning, '업데이트 서버에 접속 할 수 없습니다.', '전산담당자에게 연락바랍니다.', False);
                Exit;
          end;
     end;
end;

function TOCSMainForm.CheckUpdate(const VisibleMessage: Boolean): Boolean;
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

   res: Integer;

   v_rtbl, v_rtblnm: Variant;
begin
     Result := False;

     {$IFDEF DEV}
             IsUpdatable := False;
     {$ENDIF}

     if VisibleMessage then
        MessageBox(mtInformation, '업데이트를 확인 중입니다.', '', True);

     tmpList := TStringList.Create();
     DirList := TStringList.Create();


     //가용한 실행파일 가져온다
     ListBoxEXEFile.Items.Clear;
     ListBoxEXETitle.Items.Clear;

     res := WVR_DTA_COEXUSRT_QRY01(g_userid, g_grade, g_secret, v_rtbl, v_rtblnm);
     if res < 0 then begin
        SQLError('WVR_DTA_COEXUSRT_QRY01');
        Exit;
     end;
     if res = 0 then begin
        MessageBox(mtWarning, '현재 사용자에게 등록되어 있는 프로그램이 하나도 없습니다.',
                              '전단 담당자에게 문의하세요.', False);
        Exit;
     end;

     for i := 0 to res - 1 do begin
         ListBoxEXEFile.Items.Add(v_rtbl[i]);
         ListBoxEXETitle.Items.Add(v_rtblnm[i]);
     end;

     try
        try
           if ServerUpdatePath <> '' then
              IdFTP1.ChangeDir(ServerUpdatePath);

           // 업데이트 가능한 경우만 새로 업데이트 확인(메인 업데이트 이후 다시 시작한 경우는
           //  업데이트  확인 할 필요없다. 공지사항만 보이면 된다.
           if IsUpdatable then begin
              IdFTP1.List(tmpList);

              DirList.Clear();

              // 디렉토리 리스트를 가져오고 루트 폴더에 업데이트 할 파일이 있는지 확인한다.
              with IdFTP1.DirectoryListing do begin
                   for i := 0 to Count - 1 do begin
                       if (Items[i].FileName = '..') or (Items[i].FileName = '.') then
                          Continue;

                       case Items[i].ItemType of
                            ditDirectory: if LowerCase(Items[i].FileName) = 'notice' then
                                             Continue
                                          else
                                              DirList.Add(Items[i].FileName);
                            ditFile: begin
                                          if IsNeedUpdate(GetLocalPath(IdFTP1.RetrieveCurrentDir), Items[i], pui) then
                                             UpdateList.Add(pui);
                                     end;
                       end;
                   end;
              end;

              for i := 0 to DirList.Count - 1 do begin
                  IdFTP1.ChangeDir(DirList[i]);
                  IdFTP1.List(tmpList);

                  with IdFTP1.DirectoryListing do begin
                       for j := 0 to Count - 1 do begin
                           if Items[j].ItemType <> ditFile then
                              Continue;

                           if IsNeedUpdate(GetLocalPath(IdFTP1.RetrieveCurrentDir), Items[j], pui) then
                              UpdateList.Add(pui);
                       end;
                  end;

                  IdFTP1.ChangeDir('..');
              end;
           end;   //end of IF IsUpdatable


           // 공지사항 가져오기(날짜 형식의 파일로 가장 큰 날짜의 파일이름만 가져온다.
           {
           max_notice := 1;
           IdFTP1.ChangeDir(ServerUpdatePath + '/notice');
           IdFTP1.List(tmpList);

           with IdFTP1.DirectoryListing do begin
                for i := 0 to Count - 1 do begin
                    case Items[i].ItemType of
                         ditDirectory: Continue;
                         ditFile: begin
                                       Val(Copy(Items[i].FileName, 1, 8), j, code);
                                       if code = 0 then
                                          if j > max_notice then begin
                                             max_notice := j;
                                             noticefile := Items[i].FileName;
                                          end;
                                  end;
                    end;  //end of case
                end;  //end of for i
           end;

           if max_notice > 1 then begin
              tmpStream := TMemoryStream.Create();
              try
                 IdFTP1.Get(noticefile, tmpStream);
                 tmpStream.Position := soFromBeginning;

                 Memo1.Lines.LoadFromStream(tmpStream);
              finally
                     tmpStream.Free;
              end;
           end;
           }
           
           Result := True;
        except
              IdFTP1.Disconnect();
              if VisibleMessage then
                 MessageBox(mtWarning, '업데이트 확인 중 오류가 발생하였습니다.', '전산담당자에게 연락바랍니다.', False);
              Exit;
        end;
     finally
            DirList.Free;
            tmpList.Free;
     end;
end;

function TOCSMainForm.IsNeedUpdate(const Path: string; const Item: TIdFTPListItem; var PUI: PUpdateInfo): Boolean;
  function FileAccessDateToDateTime(FileTime: TFileTime): TDateTime;
  var
     LocalTime: tFileTime;
     DOSFileTime: DWord;
  begin
       FileTimeToLocalFileTime(FileTime, LocalTime); // Compensate for time zone
       FileTimeToDosDateTime(LocalTime, LongRec(DOSFileTime).Hi, LongRec(DOSFileTime).Lo);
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
//   LocalFileSize: Int64;
   IsGranted: Boolean;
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
     else begin
          if UpperCase(ExtractFileExt(Item.FileName)) = '.EXE' then begin
          for i := 0 to ListBoxEXEFile.Items.Count - 1 do begin
              if UpperCase(Item.FileName) = UpperCase(ListBoxEXEFile.Items[i] + '.EXE') then begin
                 IsGranted := True;
                 Break;
              end;
          end;
     end
     else begin
          // 환경설정 파일은 다운받지 않는다.
          if (UpperCase(Item.FileName) = UpperCase(ExtractFileName(INI_FILENAME)))
             // 개발 단계에서만 DB 접속 정보는 다운받지 않는다.
             {$IFDEF DEV} or ( UpperCase(Item.FileName) = UpperCase(ExtractFileName(CONFIG_FILENAME)) ){$ENDIF} then
             IsGranted := False
          else
              IsGranted := True;
          end;
     end;

     if not IsGranted then
        Exit;

     r := FindFirst(ExtractFilePath(Application.ExeName) + '..' + APath + '\' + Item.FileName, faAnyFile, sr);
     try
        if r = 0 then begin
           localFileDate := FileDateToDateTime(FileAge(ExtractFilePath(Application.ExeName) + '..' + APath + '\' + sr.Name));
           //localFileSize := sr.Size;
        end;
     finally
            FindClose(sr);
     end;

     // 서버에 있는 파일의 수정일자가 더 최근이거나 또는 로컬에 파일이 없는 경우는 다운을 받는다.
     if (r <> 0) or ((r = 0) and
        ((StrToInt64(FormatDateTime('yyyyMMddhhmmss', Item.ModifiedDate)) >
        StrToInt64(FormatDateTime('yyyyMMddhhmmss', LocalFileDate))))) then begin
        New(pui);
        pui^.Path := Path;
        pui^.ExeName := Item.FileName;
        TitleExists := False;

        {
        ShowMessage(Item.FileName + #13 +
                    '서버 = ' + FormatDateTime('yyyy/MM/dd HH:mm:ss', Item.ModifiedDate) + #13 +
                    '로컬 = ' + FormatDateTime('yyyy/MM/dd HH:mm:ss', localFileDate) );
        }

        if UpperCase(Item.FileName) = UpperCase(ExtractFileName(Application.ExeName)) then begin
           pui^.Title := '메인 프로그램';
           TitleExists := True;
        end
        else begin
             for i := 0 to ListBoxEXEFile.Items.Count - 1 do
                 if UpperCase(Item.FileName) = UpperCase(ListBoxEXEFile.Items[i] + '.EXE') then begin
                    pui^.Title := ListBoxEXETitle.Items[i];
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
     if UpdateList.Count <= 0 then begin
        Launch();
        PanelLOGIN.Enabled := True;
        PanelUPDATE.Enabled := True;
        PanelBOARD.Enabled := True;
     end
     else begin
          Label2.Caption := '';
          Label5.Caption := '';
          ProgressBar1.Percent := 0;
          ProgressBar2.Percent := 0;

          {
          PanelLOGIN.Enabled := False;
          PanelUPDATE.Enabled := False;
          //PanelNOTICE.Enabled := False;
          PanelBOARD.Enabled := False;
          PanelEXIT.Enabled := False;
          }
          
          //ButtonNotice.Enabled := False;

          PanelProgress.Visible := True;
          Animate1.Active := True;
          Animate2.Active := True;
          Application.ProcessMessages;

          DownloadThread := TDownloadThread.Create(IdFTP1,
                                                   UpdateList,
                                                   Label2,
                                                   ProgressBar1,
                                                   ProgressBar2,
                                                   Label5);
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

     for i := 0 to ListBoxEXEFile.Items.Count - 1 do begin
         pei := PExecInfo(ExecList.Items[i]);
         if (AnsiCompareText(UpperCase(pei^.ExeName) + '.EXE', UpperCase(ModuleName)) = 0) then begin
//            and (FileExists(ExtractFilePath(Application.ExeName) + ModuleName)) then begin
            Result := True;
            Break;
         end;
     end;
end;


// Download.ini 파일을 읽어서 사용할 수 있는 업무 리스트를 보여준다.
// 한 분야의 업무만 사용 가능한 경우에는 폴더를 만들지 않고 아이콘을 바로 화면에 보이도록 한다.

procedure TOCSMainForm.Launch();
var
   res, i: Integer;

   v_rtbl, v_rtblnm: Variant;

   Node, ChildNode: TTreeNode;
begin
     IdFTP1.Disconnect();

     TreeView1.Items.Clear();
     TreeView1.Selected := nil;


     // 서버 설정이 변경되었다면
     if ConfigChanged then begin
        MessageBox(mtInformation, 'OCS 서버가 변경되어 변경된 서버로 다시 연결 중입니다.', '잠시만 기다려 주십시오...', True);

        //메일 모니터링 중지
        //StopMailMonitor();
        StopUpdateMonitor();

        // 로그아웃 로그 기록
//        LogoutWrite(Self.Name, LoginTime);

        { 화면 클리어 }
        ListView1.Items.Clear();
        ExecListClear();
        UpdateListClear();
        Memo1.Lines.Clear();
        { 유저 정보는 삭제하지 않는다. 자동 재 로그인 시 필요 }
        //ClearUserInfo();

        ChangeDBServer();

        (*
        { DB 접속 연결 해제 }
        DM.Disconnect();

        { 신규 서버 Sybase 클라이언트에 등록 }
        AddDBServerToSybaseIni();

        { DB 접속 연결 }
        DM.Connect();
        *)
        { DB 접속 오류가 났으면 종료 }
        if not DM.ADOConnection1.Connected then
           Application.Terminate();

        // 로그인 정보를 이용해서 새 서버에 로그인 가능한지 확인


        if not LoginedFromId(Application.Handle, g_userid, g_password, g_SelectedMeddept) then begin
           MessageBox(mtWarning, '변경된 MIS로 로그인 하는데 실패하였습니다.', '전산담당자에게 연락바랍니다.', False);
           Application.Terminate();
        end;

        ConfigChanged := False;
        // 업데이트 체크 및 사용자 권한 체크 등의 작업을 진행한다.
        PostMessage(Handle, WM_FORMLOADED, 0, 0);
     end;

     ListBoxEXEFile.Items.Clear;
     ListBoxEXETitle.Items.Clear;

     res := WVR_DTA_COEXUSRT_QRY01(g_userid, g_grade, g_secret, v_rtbl, v_rtblnm);
     if res < 0 then begin
        SQLError('WVR_DTA_COEXUSRT_QRY01');
        Exit;
     end;
     if res = 0 then begin
        MessageBox(mtWarning, '현재 사용자에게 등록되어 있는 프로그램이 하나도 없습니다.',
                              '전단 담당자에게 문의하세요.', False);
        Exit;
     end;

     for i := 0 to res - 1 do begin
         ListBoxEXEFile.Items.Add(v_rtbl[i]);
         ListBoxEXETitle.Items.Add(v_rtblnm[i]);
     end;


     TreeView1.LoadFromFile(ExtractFilePath(Application.ExeName) + DOWNLOAD_INI);

     // 권한 없는 프로그램은 지운다.
     for i := TreeView1.Items.Count - 1 downto 0 do begin
         if UpperCase(ExtractFileExt(TreeView1.Items[i].Text)) <> '.EXE' then
            Continue;
     
         if not IsPermissionedFile(TreeView1.Items[i].Text) then
            TreeView1.Items[i].Delete;
     end;

     // 폴더 중 하위 프로그램이 없는 빈 폴더는 삭제한다.
     for i := TreeView1.Items.Count - 1 downto 0 do begin
         if UpperCase(ExtractFileExt(TreeView1.Items[i].Text)) = '.EXE' then
            Continue;

         if not TreeView1.Items[i].HasChildren then
            TreeView1.Items[i].Delete;
     end;

     if TreeView1.Items.Count <= 0 then begin
        MessageBox(mtWarning, '사용자 권한 설정이 잘못되었습니다.', '전산담당자에게 연락바랍니다.', False);
        Exit;
     end
     else begin
          Node := TreeView1.Items[0];
          if Node = nil then begin
             MessageBox(mtWarning, '사용자 권한 설정이 잘못되었습니다.', '전산담당자에게 연락바랍니다.', False);
             Exit;
          end;
     end;

     //@@@@@

     // 루트 노드(사용가능한 업무 그룹) 의 개수가 하나 뿐이라면 폴더가 따로 필요없이 바로
     // 하위 프로그램 아이콘이 루트에 나와 주면 된다.
     if Node.getNextSibling = nil then begin
        ChildNode := Node.getFirstChild;
        while ChildNode <> nil do begin
              ChildNode.MoveTo(nil, naAdd);
     
              ChildNode := Node.getFirstChild;
        end;
        Node.Delete;
     end;

     LoadProgramList();

     ReadMailMonitorSetup(); // 메일 모니터 할지 여부 체크

//     ShowNotice(False);
end;

procedure TOCSMainForm.LoadProgramList();
  function GetProgramIcon(const AFileName: TFileName): Integer;
  var
     Icon: TIcon;
     Bitmap: TBitmap;
     SHFileInfo: TSHFileInfo;
  begin
       Icon := TIcon.Create();
       Bitmap := TBitmap.Create();
       try
          SHGetFileInfo(PChar(AFileName), FILE_ATTRIBUTE_NORMAL, SHFileInfo, SizeOf(SHFileInfo), SHGFI_LARGEICON or SHGFI_ICON);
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
       if UpperCase(ExtractFileExt(FolderName)) = '.EXE' then begin

          // 실행 파일이 없으면 추가하지 않는다.
          if not FileExists(ExtractFilePath(Application.ExeName) + UpperCase(FolderName)) then
             Exit;

          for j := 0 to ListBoxEXEFile.Items.Count - 1 do begin
              // 권한 검사
              if UpperCase(ListBoxEXEFile.Items[j] + '.EXE') = UpperCase(FolderName) then begin
                 with ListView1.Items.Add do begin
                      Caption := ListBoxEXETitle.Items[j];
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
       else begin
            with ListView1.Items.Add do begin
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

     TitleLabel.Caption := '원하시는 업무를 선택하십시요.';
     TitleLabel.Update();

//     for i := 0 to ListBoxEXEFile.Items.Count - 1 do begin
//         ItemsAdd(ListBoxEXEFile.Items[i] + '.EXE');
//     end;


     with TreeView1 do begin
          //최상위 폴더
          if Selected = nil then begin
             TitleLabel.Caption := '원하시는 업무를 선택하십시요.';
             TitleLabel.Update();
             Node := TreeView1.Items[0];
             while Node <> nil do begin
                   ItemsAdd(Node.Text);

                   Node := Node.getNextSibling;
             end;
          end

          // 하위 폴더
          else begin
               TitleLabel.Caption := Selected.Text;
               TitleLabel.Update();
               with ListView1.Items.Add do begin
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

{
     if ListView1.Items.Count > 0 then begin
        ListView1.Selected := ListView1.Items[0];
        ListView1.Selected.Focused := True;
        ActiveControl := ListView1;
     end;
}
end;

procedure TOCSMainForm.ShowNotice(const ShowEmpty: Boolean);
var
   LibHandle: THandle;
   ShowPOS: TShowPOS;
   CheckNewMailAndNotice: TCheckNewMailAndNotice;
begin
     StopMailMonitor();
     StopUpdateMonitor();

     LibHandle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName)+POSDLL));
     try
{
        if LibHandle = HINSTANCE_ERROR then
           raise EDLLLoadError.Create('Unable to Load DLL');

        if not ShowEmpty then begin
           @CheckNewMailAndNotice := GetProcAddress(LibHandle, 'CheckNewMailAndNotice');

           if not (@CheckNewMailAndNotice = nil) then begin
              if CheckNewMailAndNotice(Self.Handle, DM.Database1.Handle, g_userid) <= 0 then
                 Exit;
           end;

        end;

        @ShowPOS := GetProcAddress(LibHandle, 'ShowPOS');

        if not (@ShowPOS = nil) then
           ShowPOS(Self.Handle, DM.Database1.Handle, g_userid, g_password)
        else
            ShowMessage(IntToStr(GetLastError));
}
     finally
            FreeLibrary(LibHandle);

            //StartMailMonitor();
            StartUpdateMonitor();
     end;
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
  PanelProgress.Visible := False;
  //ButtonExit.Caption := '종료';
  //ButtonLogin.Enabled := True;
  //ButtonUpdate.Enabled := True;
  //ButtonNotice.Enabled := True;

  // 메인 프로그램이 업데이트 되어서 다운로드 받았다면
  if SelfUpdated then
  begin
    MessageBox(mtInformation, '프로그램을 다시 시작하겠습니다.', '잠시만 기다려 주십시요.', True);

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
    Writeln(BatchFile, 'MOVE /y "' + FileName + '" "' + ExtractFilePath(Application.ExeName) + '"');
    Writeln(BatchFile, 'IF EXIST "' + FileName + '"' + ' GOTO TRYMOVE');
    // 메인 프로그램 실행
    Writeln(BatchFile, '"' + Application.ExeName + '" ' + g_Userid + ' ' + g_Password
            + ' ' + g_SelectedMeddept);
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
   Parameter: string;
   i_meddept: string;
begin
     if (ListView1.Selected = nil) then
        Exit;

     Screen.Cursor := crHourGlass;
     try
        case Integer(ListView1.Selected.Data) of

             dtFolder: begin
                            if ListView1.Selected.Caption = CAPTION_UPDIR then
                               TreeView1.Selected := TreeView1.Selected.Parent
                            else begin
                                 if TreeView1.Selected = nil then begin
                                    Node := TreeView1.Items[0];
                                    while Node <> nil do begin
                                          if Node.Text = ListView1.Selected.Caption then begin
                                             TreeView1.Selected := Node;
                                             Break;
                                          end;
                                          Node := Node.getNextSibling;
                                    end;
                                 end
                                 else begin
                                      Node := TreeView1.Selected.getFirstChild;
                                      while Node <> nil do begin
                                            if Node.Text = ListView1.Selected.Caption then begin
                                               TreeView1.Selected := Node;
                                               Break;
                                            end;
                                            Node := Node.getNextSibling;
                                      end;
                                 end;
                            end;

                            LoadProgramList();
             end;

             dtExe: begin
                    // 운영서버가 아닐경우 Confirm을 받도록 한다.
{
                    if not isRealServer then
                       if MessageDlg(CONFIRM_CONNECTION_TEST_SERVER, mtConfirmation, [mbYes, mbNo], 0) <> mrYes then
                          Exit;
}                          

                    for i := 0 to ListBoxEXEFile.Items.Count - 1 do
                        if UpperCase(ListView1.Selected.Caption) = UpperCase(ListBoxEXETitle.Items[i]) then begin

                           //
                           //
                           //
                           i_meddept := GetMeddept(g_userid);

                           Parameter := g_userid + ' ' + g_password + ' ' + i_meddept;
                           //if ListBoxEXEFile.Items[i] = 'MDO' then
                           //   Parameter := Parameter + ' ' + g_SelectedMeddept;
                           Parameter := Trim(Parameter);
                           DM.Disconnect;
                           ShellExecute(Handle, nil, PChar(ExtractFilePath(Application.ExeName) +
                                                     ListBoxEXEFile.Items[i] + '.exe'),
                                                     PChar(Parameter), nil, SW_SHOWNORMAL);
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

constructor TDownloadThread.Create(FTP: TIdFTP;
                                   DownloadList: TList;
                                   TitleLabel: TLabel;
                                   ChildProgress,
                                   ParentProgress: TRzProgressBar;
                                   CountLabel: TLabel);
var
   i: Integer;
begin
     inherited Create(True);

     Fftp  := FTP;
     FList := DownloadList;

     FTitleLabel     := TitleLabel;
     FChildProgress  := ChildProgress;
     FParentProgress := ParentProgress;

     Fftp.OnWork := IdFTPWork;
     FCountLabel := CountLabel;

     TotalSize   := 0;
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
     ConfigChanged := False;

     try
        while (CurrentIndex < FList.Count) and (not Terminated) do begin
              CurrentSize := PUpdateInfo(FList.Items[CurrentIndex])^.Size;
              FileName := PUpdateInfo(FList.Items[CurrentIndex])^.ExeName;
              Path := PUpdateInfo(FList.Items[CurrentIndex])^.Path;

              if (Path[1] = '\') or (Path[1] = '/') then
                 Delete(Path, 1, 1);

              ServerFile := ServerUpdatePath + '/' + Path + '/' + FileName;

              // 메인프로그램이 업데이트 되었으면 일단 임시 폴더에 다운로드 받아두고
              // 종료시에 덮어씌운 다음 다시 실행 시킨다.
              if UpperCase(FileName) = UpperCase(ExtractFileName(Application.ExeName)) then begin
                 LocalFile := TempDirectory + FileName;
                 SelfUpdated := True;
              end
              else begin
                   if UpperCase(FileName) = UpperCase(ExtractFileName(CONFIG_FILENAME)) then
                      ConfigChanged := True;

                   LocalFile := ExtractFilePath(Application.ExeName) + '..\' + Path + '\' + FileName;
              end;

              Synchronize(SetCurrentFile);
              Sleep(0);

              try
                 Fftp.Get(ServerFile, LocalFile, True, False);
              except on E: EFCreateError do begin
                        Application.MessageBox(PChar('다음 프로그램이 실행 중이어서 업데이트 할 수 없습니다.'#13 +
                                                     '프로그램을 종료하신 후에 다시 업데이트 하십시요.'#13#13 +
                                                     '[ ' + PUpdateInfo(FList.Items[CurrentIndex])^.Title + ' ]'),
                                                     PChar('업데이트 오류'),
                                                     MB_OK + MB_ICONINFORMATION);
                        Inc(CurrentIndex);
                        TotalTransferedSize := TotalTransferedSize + CurrentSize;
                        Continue;
                     end
                     else begin
                          raise;
                          Inc(CurrentIndex);
                          TotalTransferedSize := TotalTransferedSize + CurrentSize;
                          Continue;
                     end;
              end;

              TotalTransferedSize := TotalTransferedSize + CurrentSize;

              // 파일 수정일자를 서버에 있는 파일의 일자와 동일하게 맞추어 준다.
              FileSetDate(LocalFile, DateTimeToFileDate(PUpdateInfo(FList.Items[CurrentIndex])^.ModifiedDate));

              Inc(CurrentIndex);
        end;

     finally
            Fftp.Disconnect();
     end;

     if not Fftp.Connected then begin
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
     CurrentTransferedSize  := 0;
     FChildProgress.Percent := 0;

     //FChildProgress.Max := CurrentSize;
     FCountLabel.Caption := IntToStr(CurrentIndex + 1) + ' / ' + IntToStr(FList.Count);
     FTitleLabel.Caption := Format(S_UPDATE_CURRENTFILE, [PUpdateInfo(FList.Items[CurrentIndex])^.Title]);
end;

procedure TDownloadThread.SetParentMax;
begin
     FParentProgress.Percent := 0;
     FChildProgress.Percent  := 0;

     FCountLabel.Caption := SUpdater_1 + IntToStr(FList.Count);

     TotalTransferedSize   := 0;
     CurrentTransferedSize := 0;
end;

procedure TDownloadThread.SetTransfered;
const
     PERCENT = '%d %%';
begin
     FChildProgress.Percent := Round(CurrentTransferedSize / CurrentSize * 100);
     FParentProgress.Percent := Round((TotalTransferedSize + CurrentTransferedSize) / TotalSize * 100);
end;

procedure TOCSMainForm.StartMailMonitor;
begin
     //if DoMailMonitor then
     //   TimerMAIL.Enabled := True;
end;

procedure TOCSMainForm.StopMailMonitor;
begin
     TimerMAIL.Enabled := False;

     // 메일이 있으면 창 닫기
     CloseMessage(mtMail);
end;

procedure TOCSMainForm.TimerMAILTimer(Sender: TObject);
{
var
   vworkdate,
   vuserid,
   vreceid,
   v_meddept,
   v_hname,
   v_rsltname: Variant;

   CopyData: TCopyDataStruct;

   nLen: integer;
   AData, tmpData: string;
   rows, i: Integer;
}   
begin
     {
     TimerMAIL.Enabled := False;

     // 읽지 않은 메일 내용 가져오기
     rows := WVR_DTA_MDXMAILT_QRY02(g_userid,
                                    vworkdate,
                                    vuserid,
                                    vreceid,
                                    v_meddept,
                                    v_hname,
                                    v_rsltname);

     // 한번 이라도 쿼리 오류가 발생하면 즉시 모니터링 중지
     if rows < 0 then begin
        StopMailMonitor;
        Exit;
     end;

     if rows > 0 then begin
        for i := 0 to rows - 1 do begin
            if tmpData <> '' then
               tmpData := tmpData + #13;
            tmpData := tmpData + Format(MAIL_PREVIEW_FORMAT,
                                        [v_meddept[i],
                                         v_hname[i],
                                         v_rsltname[i],
                                         vworkdate[i],
                                         vuserid[i],
                                         vreceid[i]]);
        end;

        AData := tmpData;
        nLen := Length(AData) + 1;
        AData := AData + #0;

        with CopyData do begin
             cbData := nLen;
             lpData := pChar(AData);
        end;

        SendMessage(Handle, WM_COPYDATA, LongInt(mtMail), LongInt(@CopyData));
     end

     // 새 메일이 없는 경우 메세지 창 닫기
     else
         CloseMessage(mtMail);

     TimerMAIL.Enabled := True;
     }
end;

procedure TOCSMainForm.WMCopyData(var msg: TMessage);
var
   strReceive: string;
begin
     strReceive := pChar(pCopyDataStruct(Msg.lParam)^.lpData);

     case TMessageType(msg.WParam) of
          //mtMail:   ViewMessage(strReceive, mtMail);
          mtUpdate: ViewMessage(strReceive, mtUpdate);
     end;
end;

procedure TOCSMainForm.ShowMail;
//var
//   ShowNewMail: TShowNewMail;
begin
     {
     StopMailMonitor();

     MailDLLHandle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName)+POSDLL));

     if MailDLLHandle = HINSTANCE_ERROR then
        raise EDLLLoadError.Create('Unable to Load DLL');
     @ShowNewMail := GetProcAddress(MailDLLHandle, 'ShowNewMail');

     if not (@ShowNewMail = nil) then
        ShowNewMail(Self.Handle, Self.Handle, DM.Database1.Handle, g_userid, g_password)
     else
         ShowMessage(IntToStr(GetLastError));
     }
end;

procedure TOCSMainForm.WMDllFormClose(var msg: TMessage);
begin
     Application.ProcessMessages();

     FreeLibrary(MailDLLHandle);
     MailDLLHandle := 0;
end;

procedure TOCSMainForm.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     StopMailMonitor();
     StopUpdateMonitor();

//     LogoutWrite(Self.Name, LoginTime);
end;

procedure TOCSMainForm.WMShowMail(var msg: TMessage);
begin
     //Application.ProcessMessages();
     //
     //ShowMail();
end;

procedure TOCSMainForm.WMUpdate(var Msg: TMessage);
begin
     if IsIconic(Application.Handle) then
        ShowWindow(Application.Handle, SW_RESTORE);

     SetForegroundWindow(Application.Handle);

     StopUpdateMonitor();

     Application.ProcessMessages();

     PanelUPDATEClick(PanelUPDATE);
end;

procedure TOCSMainForm.ReadMailMonitorSetup;
begin
     if FileExists(ExtractFilePath(Application.ExeName)+UPDATE_INI) then begin
        with TIniFile.Create(ExtractFilePath(Application.ExeName)+UPDATE_INI) do
             try
                {
                DoMailMonitor := ReadBool('Mail', 'Monitoring', False);
                if DoMailMonitor then          // 디폴트 60초(1분에 한번씩 검사하는 걸로 한다.
                   TimerMAIL.Interval := ReadInteger('Mail', 'Interval', 60) * 1000;
                }
                
                DoUpdateMonitor := ReadBool('Update', 'Monitoring', True);
                if DoUpdateMonitor then        // 디폴트 1시간에 한번씩 검사하는 걸로 한다.
                   TimerUPDATE.Interval := ReadInteger('Update', 'Interval', 60) * 60000;
             finally
                    Free;
             end;
     end
     
     else begin
          DoMailMonitor := False;
          DoUpdateMonitor := False;
     end;
end;

procedure TOCSMainForm.ButtonSwitchClick(Sender: TObject);
begin
     ChangeDBServer();
end;

procedure TOCSMainForm.CheckPasswordValidTerm;
const
     PASSWORD_INVALID = '비밀번호 유효기간 %d 일이 초과하였습니다.'#13 +
                        '보안을 위해서 비밀번호를 변경 해 주십시요.'#13#13 +
                        '지금 비밀번호를 변경하시려면 "예"를'#13 +
                        '비밀번호 유효기간을 다시 연장하시려면 "아니오"를'#13 +
                        '비밀번호를 변경하지 않으시려면 "취소"를'#13 +
                        '선택 해 주십시요.';

     PASSWORD_DELAYED = '비밀번호 유효기간이 앞으로 %d 일간 연장되었습니다.';
var
   va_pwupdtt, va_checkterm: Variant;
   Pwupdtt: TDateTime;
   checkterm: Integer;
   res: Integer;
begin
     // 최종 비밀번호를 변경한 날짜
     res := WVR_DTA_COUSERMT_QRY02(g_userid, va_pwupdtt);
     if res < 0 then begin
        SQLError('WVR_DTA_COUSERMT_QRY02');
        Exit;
     end;

     // 비밀번호 유효기간이 기록된 일수
     res := WVR_DTA_COPSWCKT_QRY01(va_checkterm);
     if res < 0 then begin
        SQLError('WVR_DTA_COPSWCKT_QRY01');
        Exit;
     end;

     // 비밀번호 유효기간이 0 이면 유효기간 체크를 하지 않는다.
     if va_checkterm[0] > 0 then begin
        Pwupdtt := StrToDateTime(va_pwupdtt[0]);
        checkterm := va_checkterm[0];

        // 비밀번호 유효기간이 지났으면
        if DaysBetween(Pwupdtt, Now()) >= checkterm then begin
           case MessageDlg(Format(PASSWORD_INVALID, [checkterm, checkterm]), mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
                mrYes: begin
                            with TWVRFM1002.Create(Self) do
                                 try
                                    ShowModal();
                                 finally
                                        Release;
                                 end;
                       end;

                mrNo:  begin
                            res := WVR_DTA_COUSERMT_UPD02(g_userid);
                            if res < 0 then begin
                               SQLError('WVR_DTA_COUSERMT_UPD02');
                               Exit;
                            end;
                            MessageBox(mtInformation, Format(PASSWORD_DELAYED, [checkterm]), '', False);
                       end;
                mrCancel: { DO NOTHING };
           end;
        end;
     end;
end;

procedure TOCSMainForm.ReloginActionExecute(Sender: TObject);
begin
     PanelLOGINClick(PanelLOGIN);
end;

procedure TOCSMainForm.PosActionExecute(Sender: TObject);
begin
     PanelBOARDClick(PanelBOARD);
end;

procedure TOCSMainForm.UpdateActionExecute(Sender: TObject);
begin
     PanelUPDATEClick(PanelUPDATE);
end;

procedure TOCSMainForm.PasswordActionExecute(Sender: TObject);
begin
     PanelPASSWORDClick(PanelPASSWORD);
end;

procedure TOCSMainForm.ReadSettings;
begin
     {
     with TIniFile.Create(ExtractFilePath(Application.ExeName) + INI_FILENAME) do
          try
             SoundPlayable := ReadBool('Message', 'Sound', True);
             if SoundPlayable then
                ResourceStream := TResourceStream.Create(HInstance, 'NEWMESSAGE', RT_RCDATA);
          finally
                 Free;
          end;
     }
end;

procedure TOCSMainForm.PanelNOTICEClick(Sender: TObject);
begin
     {
     try
        IdFTP1.Connect();
        try
           UploadStream := TMemoryStream.Create();

           Memo1.Lines.SaveToStream(UploadStream);
           UploadStream.Position := soFromBeginning;

           IdFTP1.ChangeDir(ServerUpdatePath + '/notice');
           IdFTP1.Put(UploadStream, FormatDateTime('yyyymmdd', Date()) + '.txt', False);

           ModalessMsg('새 공지사항이 등록되었습니다.', 1);
        finally
               IdFTP1.Disconnect();
        end;
     except on E: Exception do
               MessageBox(Handle, PChar('다음에서 오류가 발생하였습니다.'#13#13 + E.Message),
                                  PChar('오류'), MB_OK + MB_ICONERROR);
     end;
     }
end;

procedure TOCSMainForm.AboutActionExecute(Sender: TObject);
type
    TShowAbout = procedure(const App: TApplication; const MainHandle: THandle); stdcall;
var
   ShowAbout: TShowAbout;
   dllHandle: THandle;
begin
     dllHandle := LoadLibrary(PChar(ExtractFilePath(Application.ExeName)+ABOUTDLL));
     try
        if dllHandle = HINSTANCE_ERROR then
           raise EDLLLoadError.Create('Cannot load dll "aboutdll.dll"');

        @ShowAbout := GetProcAddress(dllHandle, 'ShowAbout');
        if not (@ShowAbout = nil) then
           ShowAbout(Application, Self.Handle)
        else
            ShowMessage(IntToStr(GetLastError));
     finally
            FreeLibrary(dllHandle);
     end;
end;

procedure TOCSMainForm.DestroyUploadStream;
begin
     if Assigned(UploadStream) then
        FreeAndNil(UploadStream);
end;

procedure TOCSMainForm.IdFTP1WorkEnd(Sender: TObject; AWorkMode: TWorkMode);
begin
     DestroyUploadStream();
end;

function TOCSMainForm.GetDeptName(const meddept: string): string;
var
   vdeptname: Variant;
   res: Integer;
begin
     Result := '';

     if meddept = '' then
        Exit;

     res := WVR_DTA_CODEPTMT_QRY02(meddept, vdeptname);
     if res < 0 then begin
        SQLError('WVR_DTA_CODEPTMT_QRY02');
        Exit;
     end;
     
     if res <= 0 then
        Exit;

     Result := string(vdeptname[0]);
end;

procedure TOCSMainForm.StartUpdateMonitor;
begin
     if DoUpdateMonitor then
        TimerUPDATE.Enabled := True;
end;

procedure TOCSMainForm.StopUpdateMonitor;
begin
     TimerUPDATE.Enabled := False;

     CloseMessage(mtUpdate);
end;

procedure TOCSMainForm.TimerUPDATETimer(Sender: TObject);
var
   tmpData: string;
   i, nLength: Integer;
   
   CopyData: TCopyDataStruct;
begin
     TimerUPDATE.Enabled := False;

     try
        UpdateListClear();                        // 업데이트 목록 삭제

        // 업데이트 서버에 접속
        if not ConnectUpdateServer(False) then
           Exit;
           
        // 업데이트 목록 확인
        if not CheckUpdate(False) then
           Exit;

        if UpdateList.Count > 0 then begin
           tmpData := '';
           for i := 0 to UpdateList.Count - 1 do begin
               if tmpData <> '' then
                  tmpData := tmpData + #13;
               tmpData := tmpData + '   ▶ '+ PUpdateInfo(UpdateList[i])^.Title;
           end;

           tmpData := UPDATE_FORMAT + tmpData + #13#13 + UPDATE_CLICK;
           nLength := Length(tmpData) + 1;
           tmpData := tmpData + #0;

           with CopyData do begin
                cbData := nLength;
                lpData := pChar(tmpData);
           end;

           SendMessage(Handle, WM_COPYDATA, LongInt(mtUpdate), LongInt(@CopyData));
        end

        // 새 메일이 없는 경우 메세지 창 닫기
        else
            CloseMessage(mtUpdate);
     finally
            IdFTP1.Disconnect();          // ftp 연결 해제
            UpdateListClear();            // 업데이트 목록 삭제
            TimerUPDATE.Enabled := True;  // 계속 모니터링
     end;
end;

procedure TOCSMainForm.ListView1KeyPress(Sender: TObject; var Key: Char);
begin
     case Key of
          #13: begin
                    Key := #0;
                    ListView1Click(ListView1);
               end;
     end;
end;

procedure TOCSMainForm.DisplayServerType(const IsReal: Boolean);
begin
     if IsReal then begin
        LabelServerName.Caption := REAL_SERVERNAME;
        LabelServerNameDP.Caption := REAL_SERVERNAME;
     end

     else begin
          LabelServerName.Caption := TEST_SERVERNAME;
          LabelServerNameDP.Caption := TEST_SERVERNAME;
     end;
end;

procedure TOCSMainForm.ViewServerActionExecute(Sender: TObject);
begin
     LabelServerInfo.Visible := not ButtonSwitch.Visible;
     LabelServerName.Visible := not ButtonSwitch.Visible;
     ButtonSwitch.Visible := not ButtonSwitch.Visible;
end;

procedure TOCSMainForm.ChangeDBServer;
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
//          Label14.Visible := False;
        end
        else
        begin
          WriteString('CONNECT', 'DATABASE', 'mis1');
//          Label14.Visible := True;
        end;
         // 시스템에서 최종적으로 ini파일을 open하여 사용한 날짜 정보를 체크하기위해서.
         WriteString('INIVERSION', 'LASTUPDATE', DateTimeToStr(now));
      end;

   finally
      MyIniFile.Free;
   end;
end;

procedure TOCSMainForm.PanelEXITClick(Sender: TObject);
begin
     if Transffering then
        DownloadThread.Terminate
     else
         Close;
end;

procedure TOCSMainForm.PanelLOGINMouseEnter(Sender: TObject);
begin
     if not (Sender is TRzPanel) then
        Exit;

     if not TRzPanel(Sender).Enabled then
        Exit;

     TRzPanel(Sender).Color := clWhite;
     TRzPanel(Sender).Font.Color := clBlue;
     TRzPanel(Sender).Font.Style := [fsBold, fsUnderLine];     
end;

procedure TOCSMainForm.PanelLOGINMouseLeave(Sender: TObject);
begin
     if not (Sender is TRzPanel) then
        Exit;

     TRzPanel(Sender).Color := $00D7AD9D;
     TRzPanel(Sender).Font.Color := clWhite;
     TRzPanel(Sender).Font.Style := [fsBold];
end;

procedure TOCSMainForm.PanelLOGINClick(Sender: TObject);
begin
     StopMailMonitor();
     StopUpdateMonitor();

//     LogoutWrite(Self.Name, LoginTime);

     ListView1.Items.Clear();
     ExecListClear();
     UpdateListClear();
     Memo1.Lines.Clear();
     ClearUserInfo();

     Relogin := True;

     PostMessage(Handle, WM_FORMLOADED, 0, 0);
end;

procedure TOCSMainForm.PanelBOARDClick(Sender: TObject);
begin
     ShowNotice(True);
end;

procedure TOCSMainForm.PanelUPDATEClick(Sender: TObject);
begin
     ExecListClear();
     SelfUpdated := False;
     ConfigChanged := False;

     //그 동안에 퍼미션이 변한것이 있는지 다시 조회 해 본다.
     if not GetUserPermission() then
        Exit;

     UpdateListClear();

     IsUpdatable := True;

     //업데이트 가능 여부에 상관없이 다시 업데이트 확인
     if ConnectUpdateServer(True) then
        if not CheckUpdate(True) then
           Exit;

     Download();
end;

procedure TOCSMainForm.PanelPASSWORDClick(Sender: TObject);
begin
     with TWVRFM1002.Create(Self) do
          try
             ShowModal();
          finally
                 Release;
          end;
end;

procedure TOCSMainForm.GetBulletinBoard;
var
   va_workdate,
   va_rsltname,
   va_text,
   va_hname: Variant;

   i_fromdate,
   i_enddate: string;

   rows, i: Integer;
begin
     Memo1.Lines.Clear;

//     i_fromdate := Copy(GetNowDate, 1, 10);
     i_enddate  := i_fromdate + ' 00:00:00';
     i_fromdate := i_fromdate + ' 23:59:59';

     rows := wvr_dta_mdxpannt_qry09(i_fromdate,
                                    i_enddate,
                                    va_workdate,
                                    va_rsltname,
                                    va_text,
                                    va_hname);
     if rows < 0 then begin
        SQLError('wvr_dta_mdxpannt_qry09');
        Exit;
     end;

     if rows = 0 then
        Exit;

     LabelBOARDMSG.Caption := '※ 공지사항 ' + IntToStr(rows) + ' 건';

     for i := 0 to rows - 1 do begin
         if i > 0 then begin
            Memo1.Lines.Add('───────────────────────────────────────');
            Memo1.Lines.Add('');
         end;

         Memo1.Lines.Add('작성일:' + va_workdate[i] + ' 작성자:' + va_hname[i]);
         Memo1.Lines.Add('제  목:' + va_rsltname[i]);
         Memo1.Lines.Add('------------------------------------------------------------------------------');
         Memo1.Lines.Add(va_text[i]);
     end;

     Memo1.JumpTo(1, 1);
end;

function TOCSMainForm.GetMeddept(i_id: string): string;
begin
     with DM.ADOQuery0 do begin
          Active := False;
          SQL.Clear;
          SQL.Add('select DEPT_CD '
                + 'from GAINSAMT '
                + 'where ID = :i_id ');

          Parameters.ParamByName('i_id').Value := i_id;

          Active := True;
          try try
              if RecordCount = 0 then
                 Result := ''
              else
                  Result := Fields[0].AsString;
          except
                Result := '';
                Exit;
          end;
          finally
                 Active := False;
          end;
     end;
end;

end.
