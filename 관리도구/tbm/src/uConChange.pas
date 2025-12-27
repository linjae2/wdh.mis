unit uConChange;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls, ExtCtrls;

type
  TfConChange = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    e_server: TEdit;
    e_port: TEdit;
    e_db: TEdit;
    e_user: TEdit;
    e_password: TEdit;
    sbOk: TSpeedButton;
    sbCancel: TSpeedButton;
    Label6: TLabel;
    e_Alias: TEdit;
    procedure sbCancelClick(Sender: TObject);
    procedure sbOkClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fConChange: TfConChange;

implementation

uses uMainForm;

{$R *.dfm}

procedure TfConChange.sbCancelClick(Sender: TObject);
begin
   self.ModalResult := mrCancel;
end;

procedure TfConChange.sbOkClick(Sender: TObject);
begin
   self.ModalResult := mrOk;
end;

procedure TfConChange.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if key = vk_Return then
      self.SelectNext(Self.ActiveControl, True, True);
end;

end.
