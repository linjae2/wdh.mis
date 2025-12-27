unit GEPassword1;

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
     TfrmPassword1 = class (TForm)
          edtPassword: TEdit;
          btnOk: TBitBtn;
          btnCancel: TBitBtn;
          Bevel1: TBevel;
          procedure btnOkClick (Sender: TObject);
          procedure FormCreate (Sender: TObject);
     private
          { Private declarations }
          FCheckCnt: Integer;
     public
          { Public declarations }
     end;

const
     uProUser: string = '0012';
     uMstMana: string = '0012';

var
     frmPassword1: TfrmPassword1;

implementation

{$R *.DFM}

procedure TfrmPassword1.FormCreate (Sender: TObject);
begin
     FCheckCnt := 0;
end;

procedure TfrmPassword1.btnOkClick (Sender: TObject);
var
     bTF: Boolean;
begin
     bTF := False;
     case Self.Tag of
          1: bTF := (edtPassword.Text = uProUser);
          2: bTF := (edtPassword.Text = uMstMana);
     end;

     if bTF then
          frmPassword1.ModalResult := idOK
     else
     begin
          edtPassword.Text := '';
          Inc (FCheckCnt);
          if (FCheckCnt >= 3) then
               frmPassword1.ModalResult := idCancel;
     end;
     edtPassword.SetFocus;
end;

end.
