unit GEPassword;

interface

uses
     Windows,
     Messages,
     SysUtils,
     Classes,
     Graphics,
     Controls,
     Forms,
     ExtCtrls,
     StdCtrls,
     Buttons;

type
     TfrmPassword = class (TForm)
          edtPassword: TEdit;
          btnOk: TBitBtn;
          btnCancel: TBitBtn;
          Bevel1: TBevel;
          Label1: TLabel;
          procedure btnOkClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
          procedure edtPasswordKeyDown (Sender: TObject; var Key: Word;
               Shift: TShiftState);
     private
          { Private declarations }
          FCheckCnt: Integer;
     public
          { Public declarations }
     end;

const
     uProUser: string = '36014';
     uMstMana: string = '36014';

var
     frmPassword: TfrmPassword;

implementation

{$R *.DFM}

procedure TfrmPassword.FormCreate (Sender: TObject);
begin
     FCheckCnt := 0;
end;

procedure TfrmPassword.btnOkClick (Sender: TObject);
var
     bTF: Boolean;
begin
     bTF := False;
     case Self.Tag of
          1: bTF := (edtPassword.Text = uProUser);
          2: bTF := (edtPassword.Text = uMstMana);
     end;

     if bTF then
          frmPassword.ModalResult := idOK
     else
     begin
          edtPassword.Text := '';
          Inc (FCheckCnt);
          if (FCheckCnt >= 3) then
               frmPassword.ModalResult := idCancel;
     end;
     edtPassword.SetFocus;
end;

procedure TfrmPassword.edtPasswordKeyDown (Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = Vk_Return then
          btnOkClick (Sender);
end;

end.
