unit wvr_func;

interface

uses Classes, Windows, SysUtils, Forms, Dialogs, uMessage;

type
  TServerType = (stReal, stTest);

procedure SaveConfigFile(isReal: Boolean);
procedure SQLError(i_message: string);
procedure MessageBox(i_msgdlgtype: TMsgDlgType; i_title, i_msg1: string; i_autoclose: Boolean);
function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;

function GetTempDir(): string;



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

var
  g_Grade,
  g_pwupdtt,
  g_SelectedMeddept: string;

  NotInitialized: Boolean;  
  isRealServer: Boolean;   // 운영서버인가 개발서버인가?

  fMessage: TfMessage;

implementation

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

procedure SQLError(i_message: string);
begin
     ShowMessage('SQL Error in ' + i_message);
end;

procedure MessageBox(i_msgdlgtype: TMsgDlgType; i_title, i_msg1: string; i_autoclose: Boolean);
begin
     fMessage := TfMessage.Create(Application);

     try
        case i_msgdlgtype of
             mtWarning    :
               begin
                    fMessage.ImageInformation.Visible := False;
                    fMessage.ImageError.Visible := False;
                    fMessage.ImageWarning.Visible := True;

                    fMessage.PanelMain.FlatColor := $000080FF;
                    fMessage.PanelMain.BorderColor := $000080FF;
               end;

             mtError      :
               begin
                    fMessage.ImageInformation.Visible := False;
                    fMessage.ImageWarning.Visible := False;
                    fMessage.ImageError.Visible := True;

                    fMessage.PanelMain.FlatColor := $007200E3;
                    fMessage.PanelMain.BorderColor := $007200E3;
               end;

             mtInformation:
               begin
                    fMessage.ImageWarning.Visible := False;
                    fMessage.ImageError.Visible := False;
                    fMessage.ImageInformation.Visible := True;

                    fMessage.PanelMain.FlatColor := $00C59E9C;
                    fMessage.PanelMain.BorderColor := $00C59E9C;
               end;
        else
            fMessage.ImageWarning.Visible := False;
            fMessage.ImageError.Visible := False;
            fMessage.ImageInformation.Visible := True;
        end;

        fMessage.MultiLinePanelMSG.Caption := i_title + iif(i_title + i_msg1 <> '', #13, '') + i_msg1;

        fMessage.Timer1.Enabled := i_autoclose;
        //fMessage.ImageClose.Visible := not i_autoclose;
        
        fMessage.ShowModal;
     finally
            fMessage.Release;
     end;
end;

function iif(i_condition: Boolean; iv_true, iv_false: Variant): Variant;
begin
     if i_condition then
        result := iv_true
     else
         result := iv_false;
end;



end.
