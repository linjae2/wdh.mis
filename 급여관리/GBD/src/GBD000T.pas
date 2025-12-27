unit GBD000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Grids, DBGrids, Menus, ToolWin,
  ImgList, jpeg;

type
  TGBD000S = class(TForm)
    mm_GB0000: TMainMenu;
    mm_Exit: TMenuItem;
    ImageList1: TImageList;
    mm_1340: TMenuItem;
    procedure mm_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormPaint(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure mm_1340Click(Sender: TObject);
  private
    { Private declarations }
    s_Chk : String;
  public
    { Public declarations }
  end;

var
  GBD000S: TGBD000S;

implementation

uses GBDMT,   GALOGNT, GB1340T , GASPLHT;

{$R *.DFM}

procedure TGBD000S.FormShow(Sender: TObject);
begin
  GASPLHS := TGASPLHS.create(Application);
  GASPLHS.Show;
  GASPLHS.Refresh;


  GASPLHS.Animate1.Visible := False;
  GASPLHS.Animate1.Active  := False;
  GASPLHS.Visible := False;
{
  GALOGNS := TGALOGNS.Create(Self);
  if ( GALOGNS.ShowModal <> mrOk ) then
  begin
    GASPLHS.Close;
    Application.Terminate;
    Exit;
  end;
}
  GASPLHS.Visible := True;
  GASPLHS.Refresh;
  GASPLHS.Animate1.Visible := True;
  GASPLHS.Animate1.Active  := True;


  GASPLHS.Close;

  s_Chk := 'USED'; {화면을 처음에 paint할때만 mm_1110Click시키기 위해}

end;

procedure TGBD000S.FormPaint(Sender: TObject);
begin
  if s_Chk = 'USED' then {화면을 처음에 paint할때만 mm_1110Click시키기 위해}
  begin
    mm_1340Click(Sender);
    s_Chk := '';
  end;
end;

procedure TGBD000S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if MessageDlg('의료보험 시스템을 종료하시겠습니까?',
     mtConfirmation,[mbYes,mbNo],0) = mrNo then
    CanClose := False;
end;

procedure TGBD000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGBD000S.mm_ExitClick(Sender: TObject);
begin
  GBD000S.Close;
end;

procedure TGBD000S.mm_1340Click(Sender: TObject);
begin
  if GB1340S = nil then
  begin
    GB1340S := TGB1340S.Create(Application);
    GB1340S.Show;
  end
  else
  begin
    GB1340S.WindowState := wsNormal;
    GB1340S.Show;
  end;
end;

end.
