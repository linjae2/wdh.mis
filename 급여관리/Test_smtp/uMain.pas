unit uMain;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, IdBaseComponent, IdComponent, IdTCPConnection,
  IdTCPClient, IdMessageClient, IdSMTP, IdMessage;

type
  TForm2 = class(TForm)
    Button1: TButton;
    SMTP111: TIdSMTP;
    IdSMTP: TIdSMTP;
    IdMessage: TIdMessage;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.Button1Click(Sender: TObject);
begin
  IdSMTP.AuthenticationType := atLogin;
  IdSMTP.Host := '58.233.158.71';
  //IdSMTP.Host := 'gw.snudh.or.kr';
  IdSMTP.Port := 25;
  IdSMTP.UseEhlo := False;
  IdSMTP.Username := '201091';
  IdSMTP.Password := '1';

  //IdSMTP.Username := 'D4406';
  //IdSMTP.Password := '1111';



  IdMessage.Clear();
  IdMessage.Headers.Add('From:201091@58.233.158.71');
  IdMessage.From.Text := '201091@58.233.158.71';
  IdMessage.ReplyTo.EMailAddresses    := '201091@58.233.158.71';
  //IdMessage.Recipients.EMailAddresses := 'injae@snudh.org';
  //IdMessage.Recipients.EMailAddresses := '201091@58.233.158.71';
  IdMessage.Recipients.EMailAddresses := 'linjae2@naver.com';
  IdMessage.Subject := 'TEST';

  IdMessage.Body.Text := 'TEST00000';
  //IdMessage.MessageParts.Clear;
  //IdMessage.MessageParts.Add

  IdSMTP.Connect();
  IdSMTP.Send(IdMessage);
  IdSMTP.Disconnect();


end;

end.
