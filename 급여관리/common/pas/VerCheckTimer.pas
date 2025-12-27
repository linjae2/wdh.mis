unit VerCheckTimer;

interface

uses
   Windows,
   Messages,
   SysUtils,
   CommDlg,
   Classes,
   Graphics,
   Controls,
   Forms,
   StdCtrls,
   Printers,
   ExtCtrls,
   Dialogs,
   Comctrls,
   IdBaseComponent,
   IdComponent,
   IdTCPConnection,
   IdTCPClient,
   IdFTP,
   DateUtils;

type
   TVerCheckTimer = class(TTimer)
   private
      { Private declarations }
      FCheckMin: integer;
      FExeDir,
         FPort,
         FHost,
         FUserName,
         FPassWord: string;

      function GetCheckMinute: integer;
      function GetExeDir: string;
      function GetPort: string;
      function GetHost: string;
      function GetUserName: string;
      function GetPassWord: string;

      procedure SetCheckMinute(Value: integer);
      procedure SetExeDir(Value: string);
      procedure SetPort(Value: string);
      procedure SetHost(Value: string);
      procedure SetUserName(Value: string);
      procedure SetPassWord(Value: string);

      procedure Timer; override;
   protected
      { Protected declarations }
   public
      { Public declarations }
      IdFTP1: TIdFTP;

      FLocalDT: TDateTime;
      FServerDT: TDateTime;

      constructor Create(AOwner: TComponent); override;
      destructor Destroy; override;
   published
      { Published declarations }
      property CheckMinute: integer read GetCheckMinute write SetCheckMinute;
      property ExeDir: string read GetExeDir write SetExeDir;
      property Port: string read GetPort write SetPort;
      property Host: string read GetHost write SetHost;
      property UserName: string read GetUserName write SetUserName;
      property PassWord: string read GetPassWord write SetPassWord;
   end;

procedure Register;

implementation

constructor TVerCheckTimer.Create(AOwner: TComponent);
begin
   inherited Create(AOwner);

   SetCheckMinute(10);
   FLocalDT := FileDateToDateTime(FileAge(Application.ExeName));

   IdFTP1 := TIdFTP.Create(nil);
   IdFTP1.Name := 'IdFTP1';
end;

procedure TVerCheckTimer.Timer;
var
   idx: integer;
   iFiles: TStringList;
   ServerDate, LocalDate: int64;
   infoMsg, msgTitle: string;
begin
   try
      try
         with IdFTP1 do
         begin
            Port := strToint(FPort);
            Host := FHost;
            UserName := FUserName;
            Password := FPassWord;

            if not Connected then
               Connect;

            if Connected then
               ChangeDir(FExeDir);

            iFiles := TStringList.Create;
            try
               iFiles.Clear;

               List(iFiles, ExtractFileName(Application.ExeName), True);

               for idx := 0 to DirectoryListing.Count - 1 do
               begin

                  if pos(ExtractFileName(Application.ExeName), DirectoryListing.Items[idx].FileName) > 0 then
                  begin
                     FServerDT := DirectoryListing.Items[idx].ModifiedDate;

                     if (FServerDT > FLocalDT) and
                        (DateUtils.MinuteSpan(FLocalDT, FServerDT) >= Self.FCheckMin) then
                     begin

                        infoMsg := '시스템 변경사항이 있습니다.' + #13 + #10 + '' + #13 + #10 +
                           '현행시스템 다운로드 일시 : ' + DateTimeToStr(FLocalDT) + #13 + #10 +
                           '신규시스템 업 로 드 일시 : ' + DateTimeToStr(FServerDT) + #13 + #10 + #13 + #10 +
                           '작업중인 데이터는 자동저장되지 않습니다. ' + #13 + #10 +
                           '작업중인 자료가 있으면 먼저 저장후 업데이트 하십시오. ' + #13 + #10 + #13 + #10 +
                           '업데이트를 위해 프로그램을 종료하려면 [예:Yes]' + #13 + #10 +
                           '나중에 업데이트 하시려면 [아니오:No]' + #13 + #10 +
                           '업데이트 검사를 취소 하시려면 [취소:Cancel]을 클릭하십시오.     ';

                        msgTitle := 'System Update...';

                        Self.Enabled := False;

                        case MessageBox(0, pAnsiChar(infoMsg), pAnsiChar(msgTitle),
                           MB_ICONQUESTION or MB_YESNOCANCEL or
                           MB_TOPMOST or MB_SYSTEMMODAL or MB_DEFBUTTON2) of
                           idYes: Application.Terminate;
                           idNo: Self.Enabled := True;
                           idCancel: Self.Enabled := False;
                        end;

                     end;

                     Break;
                  end                             // if
               end;                               // for
            finally
               iFiles.Clear;
               iFiles.Free;
            end;

         end;                                     // with

      finally
         inherited Timer;
      end;
   except
      on e: exception do
      begin
         Self.Enabled := False;
      end;
   end;
end;

destructor TVerCheckTimer.Destroy;
begin
   try
      IdFTP1.Free;
   except
   end;

   inherited Destroy;
end;

function TVerCheckTimer.GetExeDir: string;
begin
   Result := FExeDir;
end;

function TVerCheckTimer.GetCheckMinute: integer;
begin
   Result := FCheckMin;
end;

function TVerCheckTimer.GetPort: string;
begin
   Result := FPort;
end;

function TVerCheckTimer.GetHost: string;
begin
   Result := FHost;
end;

function TVerCheckTimer.GetUserName: string;
begin
   Result := FUserName;
end;

function TVerCheckTimer.GetPassWord: string;
begin
   Result := FPassWord;
end;

procedure TVerCheckTimer.SetCheckMinute(Value: integer);
begin
   FCheckMin := Value;
end;

procedure TVerCheckTimer.SetExeDir(Value: string);
begin
   FExeDir := Value;
end;

procedure TVerCheckTimer.SetPort(Value: string);
begin
   FPort := Value;
end;

procedure TVerCheckTimer.SetHost(Value: string);
begin
   FHost := Value;
end;

procedure TVerCheckTimer.SetUserName(Value: string);
begin
   FUserName := Value;
end;

procedure TVerCheckTimer.SetPassWord(Value: string);
begin
   FPassWord := Value;
end;

procedure Register;
begin
   RegisterComponents('system', [TVerCheckTimer]);

end;

end.






