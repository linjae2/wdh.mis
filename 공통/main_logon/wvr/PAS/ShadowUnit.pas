unit ShadowUnit;

interface

uses Forms, Controls, Windows;

type
  TShadowForm = class(TForm)
  protected
    procedure CreateParams(var Params: TCreateParams); override;
  end;

implementation

{ TShadowForm }

procedure TShadowForm.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);

  {
  if (GetVersion and $80000000) = 0 then
    Params.WindowClass.Style := Params.WindowClass.Style or CS_DROPSHADOW;
  }
end;

end.

