unit apoum910;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls;

type
  TAPOFM910 = class(TForm)
    ListBoxCODE: TListBox;
    procedure ListBoxCODEMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure ListBoxCODEKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    Selected_idx : integer;
    Ck_SW : String;
    procedure SetItemIndex(const Value: Integer);
  public
    property ItemIndex: integer read Selected_idx write SetItemIndex;
    property sw       : String  read Ck_SW;
  end;

var
  APOFM910: TAPOFM910;

implementation

{$R *.DFM}

procedure TAPOFM910.ListBoxCODEMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   Selected_idx := ListBoxCODE.ItemIndex;
   close;
end;

procedure TAPOFM910.ListBoxCODEKeyPress(Sender: TObject; var Key: Char);
begin
   if key = #13 then
      Selected_idx := ListBoxCODE.ItemIndex;
   close;
end;

procedure TAPOFM910.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   ListBoxCODE.Clear;
end;

procedure TAPOFM910.FormShow(Sender: TObject);
begin
   Ck_SW := 'N';
 //   Selected_idx := 0;
end;

procedure TAPOFM910.FormKeyPress(Sender: TObject; var Key: Char);
begin
   if (Key = #27) then
   begin
      Ck_SW := 'Y';
      close;
   end;
end;

procedure TAPOFM910.SetItemIndex(const Value: Integer);
begin
  if Value < ListBoxCODE.Count then
    ListBoxCODE.ItemIndex := Value;
end;

end.
