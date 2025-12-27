unit wvrum1002;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, RzButton, RzPanel; //, ShadowUnit;

type
  TWVRFM1002 = class(TForm)
    RzPanel1: TRzPanel;
    Image1: TImage;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditPassword: TEdit;
    EditNewPassword: TEdit;
    EditConfirmPassword: TEdit;
    Shape1: TShape;
    ButtonOk: TRzBitBtn;
    ButtonCancel: TRzBitBtn;
    procedure EditPasswordChange(Sender: TObject);
    procedure ButtonOkClick(Sender: TObject);
    procedure ButtonCancelClick(Sender: TObject);
  private
  public
  end;

var
  WVRFM1002: TWVRFM1002;

implementation

uses wvr_dta_i01_c, uResources, wvr_func;

{$R *.dfm}

procedure TWVRFM1002.EditPasswordChange(Sender: TObject);
begin
     ButtonOK.Enabled := (EditPassword.Text <> '') and
                         (EditNewPassword.Text <> '') and
                         (EditConfirmPassword.Text <> '') and
                         (EditNewPassword.Text = EditConfirmPassword.Text);
end;

procedure TWVRFM1002.ButtonOkClick(Sender: TObject);
var
  res: Integer;
begin
  if EditPassword.Text <> g_password then begin
     MessageBox(mtWarning, '비밀번호가 잘 못 입력되었습니다.', '다시 입력하십시요.', False);
     Exit;
  end;

  if EditNewPassword.Text <> EditConfirmPassword.Text then begin
     MessageBox(mtWarning, '새 비밀번호와 확인 비밀번호가 다릅니다.', '같은 비밀번호를 입력하십시요.', False);
     Exit;
  end;

  res := WVR_DTA_COUSERMT_UPD01(g_userid, EditNewPassword.Text);
  if res < 0 then begin
     SQLError('WVR_DTA_COUSERMT_UPD01');
     Exit;
  end;

  g_password := EditNewPassword.Text;
  MessageBox(mtInformation, '비밀번호가 변경되었습니다.', '', True);

  Close();
end;

procedure TWVRFM1002.ButtonCancelClick(Sender: TObject);
begin
     Close();
end;

end.
