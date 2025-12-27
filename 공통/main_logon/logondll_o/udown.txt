unit udown;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  starsock, Ftp, Grids, UltraGrid, StdCtrls, ExtCtrls, ShellApi, Inifiles;

type
  TfDown = class(TForm)
    StarFtp1: TStarFtp;
    UltraGridLocal: TUltraGrid;
    UltraGridServer: TUltraGrid;
    Timer1: TTimer;
    Button1: TButton;
    Panel1: TPanel;
    procedure FormCreate(Sender: TObject);
    procedure StarFtp1DirectoryChanged(Sender: TObject);
    procedure StarFtp1DirectoryCreated(Sender: TObject);
    procedure StarFtp1DirectoryDeleted(Sender: TObject);
    procedure StarFtp1ListingDone(Sender: TObject);
    procedure StarFtp1LoggedIn(Sender: TObject);
    procedure StarFtp1FileDeleted(Sender: TObject);
    procedure StarFtp1FileRenamed(Sender: TObject);
    procedure StarFtp1FtpError(Sender: TObject; error: FtpError;
      addinfo: String);
    procedure UpdateLocalListing;
    procedure Cancel;
    procedure StarFtp1FileReceived(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);

  private
    dirCount : integer;
    SourceList: TStrings;
    SourceTime: TStrings;
    todo: LongInt;
    Sending: Boolean;
    FTP_Status : Boolean;
    { Private declarations }
  public
    LocalCount: integer;
    ServerCount: integer;
    procedure DownLoad;
    { Public declarations }
  end;

procedure Check_Wvr_Version; stdcall;

var
  Ini : TIniFile;
  Sections, DirGubn : TStringList;
  LogFile: TextFile;
  MaxDirCount : integer;
  g_IpAddress : string;
  g_Ip1,g_Ip2,g_Ip3,g_Ip4 : string;

implementation
uses NetworkComfunc, {odet3020,} Comfunc, lgn_dta_m01_c;

{$R *.DFM}

procedure Check_Wvr_Version; stdcall;
var  fDown: TfDown;
     ADateAndTime: TDateTime;
     v_sysdatetime: Variant;
begin
   ShortTimeFormat := 'HH:nn:ss';
   ShortDateFormat := 'yyyy/MM/dd';
   LongTimeFormat := 'HH:nn:ss';
   LongDateFormat := 'yyyy/MM/dd';

   if Not GetIPAddress_Part(g_Ip1,g_Ip2,g_Ip3,g_Ip4) then
   begin
      ShowMessage('Network환경을 인식할수가 없습니다! ');
      exit;
   end;

   res := LGN_DTA_SYSDATE_QRY01(v_sysdatetime);
   if not IsError then
   begin
      try
         ADateAndTime := StrToDateTime(v_sysdatetime[0]);
         SetPCSystemTime(ADateAndTime);
      except
         res := 0;
      end;
   end;

   try
      fDown := TfDown.Create (Application);
      fDown.ShowModal;
   finally
      fDown.Free;
   end;
end;

procedure TfDown.Cancel;
begin
        StarFTP1.StopTransfer;
end;

procedure TfDown.UpdateLocalListing;
var
        r: integer;
        f: TSearchRec;
begin
   {get listing of local directory}
   LocalCount := 0;
   if dirCount = 0 then
      r:=FindFirst('wvr.exe',faAnyFile,f)
   else
      r:=FindFirst('Welcome.bmp',faAnyFile,f);

   if r = 0 then
   begin
      inc(LocalCount);
      UltraGridLocal.Cells[0,LocalCount] := f.Name;
      UltraGridLocal.Cells[1,LocalCount] := inttostr(f.Size);
//      UltraGridLocal.Cells[2,LocalCount] := FormatDateTime('mm-dd-yy hh:nnAM/PM',FileDateToDateTime(f.Time));
      UltraGridLocal.Cells[2,LocalCount] := FormatDateTime('yyyy/mm/dd hh:nn',FileDateToDateTime(f.Time));
   end;

   FindClose(f);
end;

procedure TfDown.FormCreate(Sender: TObject);
begin
{   if g_Ip3 = '159' then
      StarFtp1.FtpServer := 'wonmisNT2';}
   DirGubn:=TStringList.Create;
   DirGubn.Add('bin');
   DirGubn.Add('media');
   MaxDirCount := DirGubn.Count - 1;
   dirCount := 0;
   SourceList:=TStringList.Create;
   SourceTime:=TStringList.Create;
   FTP_Status := True;
   StarFtp1.Login;
   StarFtp1.FTPRefresh;
   //PC Directory의 File의 정보를 읽어온다.
   SetCurrentDir('..');
   SetCurrentDir(DirGubn[0]);
   UpdateLocalListing;
   Update;
end;

procedure TfDown.StarFtp1DirectoryChanged(Sender: TObject);
begin
   StarFtp1.FTPRefresh;
end;

procedure TfDown.StarFtp1DirectoryCreated(Sender: TObject);
begin
   StarFtp1.FTPRefresh;
end;

procedure TfDown.StarFtp1DirectoryDeleted(Sender: TObject);
begin
   StarFtp1.FTPRefresh;
end;

procedure TfDown.StarFtp1ListingDone(Sender: TObject);
var i : integer;
    s,fname,fdate,fsize: string;
    IsDir: Boolean;
begin
   ServerCount := StarFTP1.Listing.Count;
   for i:=0 to StarFTP1.Listing.Count-1 do
   begin
      s:=StarFTP1.Listing[i];
      if ParseListingLine(StarFtp1.ServerType,s,fname,fsize,fdate,IsDir) then
      begin
         if Not IsDir then
         begin
            UltraGridServer.Cells[0,i+1] := fname;
            UltraGridServer.Cells[1,i+1] := fsize;
//            UltraGridServer.Cells[2,i+1] := fDate;
            //NT의 dateformat을 pc용으로 바꾼다.
            UltraGridServer.Cells[2,i+1] := NT_DateConv(fDate);
         end;
      end;
   end;
   Timer1.Enabled := True;
end;

procedure TfDown.StarFtp1LoggedIn(Sender: TObject);
begin
   StarFtp1.FTPRefresh;

end;

procedure TfDown.StarFtp1FileDeleted(Sender: TObject);
begin
   StarFtp1.FTPRefresh;

end;

procedure TfDown.StarFtp1FileRenamed(Sender: TObject);
begin
   StarFtp1.FTPRefresh;

end;

procedure TfDown.StarFtp1FtpError(Sender: TObject; error: FtpError;
  addinfo: String);
begin
   case error of
      ftpNoServer:
      begin
          ShowMessage('No server specified');
          close;
      end;

      ftpFileNotFound,ftpFileOpen:
      begin
          ShowMessage('Error opening '+addinfo);
          close;
      end;

      ftpFileRead:
      begin
          ShowMessage('Error reading from '+addinfo);
          close;
      end;

      ftpFileWrite:
      begin
          ShowMessage('Error writing to '+addinfo);
          close;
      end;

      ftpWInsockNotInitialized:
      begin
          ShowMessage('The winsock interface could not be '+
              'initialized. Make sure that winsock is installed on your system.');
          close;
      end;

      ftpNetworkUnreachable,ftpAddressNotAvailable,ftpHostUnreachable,ftpNetworkDown:
      begin
          ShowMessage('The network is '+
              'down. Make sure that you have established a connection to the network.');
          close;
      end;

      ftpInvalidAddress,ftpAddressResolutionError:
      begin
//              ShowMessage('StarMail could not find your FTP mail server. '+
//              'Check that you are connected to your service provider and '+
//              'that your setup information is correct.');
              ShowMessage('File Server 접속에 장애가 발생했습니다.' + #13 +
              '지금부터 수행되는 모든 작업의 정확성을 보장받기 어렵습니다!'+ #13 +
              '전산실로 연락 주십시오!');
              close;
      end;

      ftpInternalError,ftpGeneralWinsockError,ftpUnknown:
      begin
          ShowMessage('An unexpected error occured');
          close;
      end;

      ftpPrematureDisconnect,ftpConnAborted,ftpConnReset:
      begin
          ShowMessage('The connection was unexpectedly closed by the '+
              'remote server');
          close;
      end;

      ftpConnectTimeOut:
      begin
          ShowMessage('The connection attempt to the server timed out.');
          close;
      end;

      ftpOutofSockets:
      begin
          ShowMessage('The winsock is out of sockets. Close a winsock application before trying '+
              'again.');
          close;
      end;

      ftpConnectionRefused:
      begin
          ShowMessage('The mail server refused the connection. Make sure that you have '+
              'entered the correct value in setup for your FTP server.');
          close;
      end;

      ftpProtocolError:
      begin
          ShowMessage('An unexpected response was received from the mail server. Make sure that you '+
              'have entered the correct value in setup for your FTP port.');
          close;
      end;

      ftpCanceled:
      begin
          ShowMessage('The transaction was canceled.');
          close;
      end;

      ftpAccessDenied:
      begin
          ShowMessage('Access denied. Check your user ID and password.');
          close;
      end;

      ftpServerDown:
      begin
          ShowMessage('The FTP server is down.');
          close;
      end;

      ftpDataError:
      begin
          ShowMessage('An error occured while transferring data.');
          close;
      end;

   end;
   Screen.Cursor:=crDefault;
end;

procedure TfDown.DownLoad;
begin
   if SourceList.Count>0 then
   begin
      FTP_Status := False;
      {transfer first file or Directory}
      StarFTP1.RemoteFile:= SourceList[0];
      StarFTP1.LocalFile:= SourceList[0];
      Sending:=False;
      FTP_Status := False;
      StarFTP1.GetFile;
   end
   else
   begin
      if dirCount < MaxDirCount then
      begin
         UltraGridLocal.Clear;
         UltraGridServer.Clear;
         Inc(dirCount);
         SetCurrentDir('..');
         SetCurrentDir(DirGubn[dirCount]);
         UpdateLocalListing;
         StarFTP1.ChangeDirectory('../'+DirGubn[dirCount]);
      end
      else
         close;
   end;
end;

procedure TfDown.StarFtp1FileReceived(Sender: TObject);
var  Source: Integer; { handles }
begin
   FTP_Status := True;

   SourceList.Delete(0);

   if SourceList.Count>0 then
      DownLoad
   else
   begin
      if dirCount < MaxDirCount then
      begin
         UltraGridLocal.Clear;
         UltraGridServer.Clear;
         Inc(dirCount);
         SetCurrentDir('..');
         SetCurrentDir(DirGubn[dirCount]);
         UpdateLocalListing;
         StarFTP1.ChangeDirectory('../'+DirGubn[dirCount]);
      end
      else
         close;
   end;
end;

procedure TfDown.FormDestroy(Sender: TObject);
begin
   SourceList.Destroy;
end;

procedure TfDown.Timer1Timer(Sender: TObject);
var i,j : integer;
    s_bool : String;
begin
   Timer1.Enabled := False;

   for i := 1 to LocalCount do
   begin
      for j:= 1 to ServerCount do
      begin
{         if(UltraGridLocal.Cells[0,i] = UltraGridServer.Cells[0,j]) and
           (StrToInt(UltraGridLocal.Cells[1,i]) <> StrToInt(UltraGridServer.Cells[1,j])) then}

         {//*****for debug
         if(UltraGridLocal.Cells[0,i] = UltraGridServer.Cells[0,j]) then
         begin
            if (StrtoDatetime(UltraGridLocal.Cells[2,i]) < StrtoDatetime(UltraGridServer.Cells[2,j])) then
               s_bool:= 'Y'
            else
               s_bool:='N';

            showmessage(UltraGridLocal.Cells[0,i]+#13+
                        'server '+UltraGridServer.Cells[2,j]+#13+
                        'local  '+UltraGridLocal.Cells[2,i]+#13+
                        'compare : '+s_bool);
         end;
         //*****for debug}

         //크기가 바뀌거나 server쪽 datetime이 클경우 download
         if(UltraGridLocal.Cells[0,i] = UltraGridServer.Cells[0,j]) and
           ((StrToInt(UltraGridLocal.Cells[1,i]) <> StrToInt(UltraGridServer.Cells[1,j]))or
            (StrtoDatetime(UltraGridLocal.Cells[2,i]) < StrtoDatetime(UltraGridServer.Cells[2,j]))) then
         begin
            SourceList.Add(UltraGridServer.Cells[0,j]);
         end;
      end;
   end;
   if(DirCount = 1) and
     (LocalCount = 0)  then
      SourceList.Add('Welcome.bmp');

   DownLoad;
end;

procedure TfDown.Button1Click(Sender: TObject);
begin
   close;
end;

procedure TfDown.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   SetCurrentDir('..');
   SetCurrentDir(DirGubn[0]);
end;




end.
