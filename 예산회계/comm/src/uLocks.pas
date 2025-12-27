unit uLocks;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   StdCtrls,
   Buttons,
   ExtCtrls;

type
   TfrmLock = class(TForm)
      Label1: TLabel;
      edPwd: TEdit;
      sb_Login: TSpeedButton;
      Bevel: TBevel;
      Timer1: TTimer;
      procedure sb_LoginClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure edPwdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure Timer1Timer(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   frmLock: TfrmLock;

implementation

{$R *.dfm}

procedure TfrmLock.sb_LoginClick(Sender: TObject);
begin
   if SameText(application.MainForm.Hint, Trim(self.edPwd.Text)) then
   begin
      self.Tag := 99;
      Close;
   end
   else
   begin
      if (MessageBox(0, '비밀번호가 틀렸습니다.       ' + #13 + #10 + '' + #13 + #10 + '재무회계시스템을 종료하시겠습니까?      ', '자금 해제 확인', MB_ICONERROR or MB_YESNO or MB_TOPMOST or MB_APPLMODAL or MB_DEFBUTTON2) = idYes) then
      begin
         Application.Terminate;
      end
      else
      begin
         self.edPwd.Clear;
         self.edPwd.SetFocus;
      end;
   end;
end;

procedure TfrmLock.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   CanClose := (self.Tag = 99);
end;

procedure TfrmLock.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TfrmLock.FormDestroy(Sender: TObject);
begin
   Application.MainForm.Enabled := True;
   frmLock := nil;
end;

procedure TfrmLock.edPwdKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if key = vk_Return then
      self.sb_Login.Click;
end;

procedure TfrmLock.FormCreate(Sender: TObject);
begin
   Application.MainForm.Enabled := False;
end;

procedure TfrmLock.Timer1Timer(Sender: TObject);
begin
   if Bevel.Style = bsLowered then
      Bevel.Style := bsRaised
   else
      Bevel.Style := bsLowered;
end;

end.
