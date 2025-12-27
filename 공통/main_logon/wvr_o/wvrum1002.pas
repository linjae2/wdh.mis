unit wvrum1002;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls;

type
  TWVRFM1002 = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    ButtonOk: TButton;
    ButtonCancel: TButton;
    Label3: TLabel;
    EditPassword: TEdit;
    Label4: TLabel;
    EditNewPassword: TEdit;
    Label5: TLabel;
    EditConfirmPassword: TEdit;
    procedure EditPasswordChange(Sender: TObject);
    procedure ButtonOkClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
    procedure EditNewPasswordExit(Sender: TObject);
  private
  public
  end;

var
  WVRFM1002: TWVRFM1002;

implementation

uses ComFunc, wvr_dta_i01_c;

{$R *.dfm}

procedure TWVRFM1002.EditPasswordChange(Sender: TObject);
begin
  ButtonOK.Enabled := (EditPassword.Text <> '') and
                      (EditNewPassword.Text <> '') and
                      (EditConfirmPassword.Text <> '') and
                      (EditNewPassword.Text = EditConfirmPassword.Text);
end;

procedure TWVRFM1002.ButtonOkClick(Sender: TObject);
begin

  if EditPassword.Text <> g_password then
  begin
    ModalessMsg('현재 비밀번호가 잘 못 입력되었습니다.|다시 입력하십시요.', 1);
    Exit;
  end;

  if EditNewPassword.Text <> EditConfirmPassword.Text then
  begin
    ModalessMsg('새 비밀번호와 확인 비밀번호가 다릅니다.|같은 비밀번호를 입력하십시요.', 1);
    Exit;
  end;

  if EditPassword.Text <> EditNewPassword.Text then
  begin
    ModalessMsg('현재 비밀번호 와 새 비밀번호 같습니다.|다른 비밀번호를 입력하십시요.', 1);
    Exit;
  end;

  res := WVR_DTA_COUSERMT_UPD01(g_userid, EditNewPassword.Text);
  if IsError('WVR_DTA_COUSERMT_UPD01') then
  begin
    Exit;
  end;

  g_password := EditNewPassword.Text;
  ModalessMsg('비밀번호가 변경되었습니다.', 1);
  
  Close();
end;

procedure TWVRFM1002.ButtonCancelClick(Sender: TObject);
begin
  Close();
end;

procedure TWVRFM1002.EditNewPasswordExit(Sender: TObject);
begin
  if EditNewPassword.SelLength < 4 then begin
    ModalessMsg('비밀번호는 4자리 이상 입력하십시요.', 1);
    Exit;
  end;
end;

end.
