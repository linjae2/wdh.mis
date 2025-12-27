unit SERPMSGU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls;

type
  TSERPMSGF = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    pn_programid: TPanel;
    pn_programnm: TPanel;
    mm_errormsgs: TMemo;
    Panel5: TPanel;
    CloseBtn: TPanel;
    pn_tableid: TPanel;
    Panel6: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    Panel9: TPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CloseBtnMouseDown(Sender: TObject; Button: TMouseButton;
              Shift: TShiftState; X, Y: Integer);
    procedure CloseBtnMouseUp(Sender: TObject; Button: TMouseButton;
              Shift: TShiftState; X, Y: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SERPMSGF: TSERPMSGF;

implementation

{$R *.dfm}

procedure TSERPMSGF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
end;

procedure TSERPMSGF.CloseBtnMouseDown(Sender: TObject;
          Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
     CloseBtn.BevelInner := bvLowered;
     CloseBtn.BevelOuter := bvLowered;
end;

procedure TSERPMSGF.CloseBtnMouseUp(Sender: TObject; Button: TMouseButton;
          Shift: TShiftState; X, Y: Integer);
begin
     Close;
end;

end.
