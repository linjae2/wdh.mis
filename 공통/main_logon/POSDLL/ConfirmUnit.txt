unit ConfirmUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TConfirmForm = class(TForm)
    Label1: TLabel;
    ExecuteButton: TButton;
    SaveButton: TButton;
    CloseButton: TButton;
  private
  public
  end;

var
  ConfirmForm: TConfirmForm;

function CustomMessageBox(const ACaption, AText: string): Integer;

implementation

{$R *.dfm}

function CustomMessageBox(const ACaption, AText: string): Integer;
begin
  with TConfirmForm.Create(Application) do
    try
      Caption := ACaption;
      Label1.Caption := AText;

      Result := ShowModal();
    finally
      Free;  
    end;
end;

end.
