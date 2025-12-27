unit GG0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Buttons, ExtCtrls, ToolWin, ComCtrls, jpeg, Grids, Calendar,
  StdCtrls, ImgList, StdActns, ActnList, DBActns, MMSystem;

type
  TGG0000S = class(TForm)
    MainMenuGG: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    mm_1010: TMenuItem;
    mm_1080: TMenuItem;
    mm_1100: TMenuItem;
    mm_1130: TMenuItem;
    mm_1160: TMenuItem;
    mm_1200: TMenuItem;
    mm_1220: TMenuItem;
    File1: TMenuItem;
    mm_Exit: TMenuItem;
    GG0000SPopupMenu: TPopupMenu;
    pm_Exit: TMenuItem;
    pm_1040: TMenuItem;
    pm_1010: TMenuItem;
    mm_1230: TMenuItem;
    N4: TMenuItem;
    mm_1020: TMenuItem;
    mm_1030: TMenuItem;
    mm_1040: TMenuItem;
    mm_Close_All: TMenuItem;
    mm_Window: TMenuItem;
    mm_Tile_Vertical: TMenuItem;
    mm_Tile_Horizontal: TMenuItem;
    mm_Cascade: TMenuItem;
    mm_Minimize_All: TMenuItem;
    mm_Normal_All: TMenuItem;
    mm_Previous: TMenuItem;
    mm_Next: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    procedure pm_ExitClick(Sender: TObject);
    procedure mm_ExitClick(Sender: TObject);
    procedure mm_1010Click(Sender: TObject);
    procedure mm_1020Click(Sender: TObject);
    procedure mm_1030Click(Sender: TObject);
    procedure mm_1040Click(Sender: TObject);
    procedure mm_1080Click(Sender: TObject);
    procedure mm_1100Click(Sender: TObject);
    procedure mm_1130Click(Sender: TObject);
    procedure mm_1160Click(Sender: TObject);
    procedure mm_1200Click(Sender: TObject);
    procedure mm_1220Click(Sender: TObject);
    procedure mm_1230Click(Sender: TObject);
    procedure tbt_ExitClick(Sender: TObject);
    procedure tbt_1040Click(Sender: TObject);
    procedure tbt_1010Click(Sender: TObject);
    procedure mm_Close_AllClick(Sender: TObject);
    procedure mm_Tile_VerticalClick(Sender: TObject);
    procedure mm_Tile_HorizontalClick(Sender: TObject);
    procedure mm_CascadeClick(Sender: TObject);
    procedure mm_Minimize_AllClick(Sender: TObject);
    procedure mm_Normal_AllClick(Sender: TObject);
    procedure mm_PreviousClick(Sender: TObject);
    procedure mm_NextClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG0000S: TGG0000S;

implementation

uses  GGDMT,GECommon, GEWait, GG1020T, GG1030T,GG1040T, GG1080T, GG1100T,
  GG1130T, GG1160T, GG1200T, GG1220T, GG1230T;


{$R *.DFM}

procedure TGG0000S.pm_ExitClick(Sender: TObject);
begin
  GG0000S.Close;
  GG0000S.Free;
end;

procedure TGG0000S.mm_ExitClick(Sender: TObject);
begin
  GG0000S.Close;
  GG0000S.Free;
end;

procedure TGG0000S.mm_Close_AllClick(Sender: TObject);
var
  i: Integer;
begin
  with GG0000S do
    for i := MDIChildCount-1 downto 0 do
      MDIChildren[i].Close;
end;

procedure TGG0000S.mm_Tile_VerticalClick(Sender: TObject);
begin
   TileMode := tbVertical;
   Tile;
end;

procedure TGG0000S.mm_Tile_HorizontalClick(Sender: TObject);
begin
   TileMode := tbHorizontal;
   Tile;
end;

procedure TGG0000S.mm_CascadeClick(Sender: TObject);
begin
  Cascade;
end;

procedure TGG0000S.mm_Minimize_AllClick(Sender: TObject);
var
  i: Integer;
begin
  with GG0000S do
    for i := MDIChildCount-1 downto 0 do
      MDIChildren[i].WindowState := wsMinimized;
end;

procedure TGG0000S.mm_Normal_AllClick(Sender: TObject);
var
  i: Integer;
begin
  with GG0000S do
    for i := 0 to MDIChildCount-1 do
      MDIChildren[i].WindowState := wsNormal;
end;

procedure TGG0000S.mm_PreviousClick(Sender: TObject);
begin
  Previous;
end;

procedure TGG0000S.mm_NextClick(Sender: TObject);
begin
  Next;
end;

procedure TGG0000S.mm_1010Click(Sender: TObject);
begin
//  if GG1010S0 = nil then
//  begin
//    GG1010S0 := TGG1010S0.Create(Application);
//    GG1010S0.Show;
//  end
//  else
//  begin
//    GG1010S0.WindowState := wsNormal;
//    GG1010S0.Show;
//  end;
end;

procedure TGG0000S.mm_1020Click(Sender: TObject);
begin
  if GG1020S0 = nil then begin
     GG1020S0 := TGG1020S0.Create(Application);
     GG1020S0.Show;
  end
  else begin
    GG1020S0.WindowState := wsNormal;
    GG1020S0.Show;
  end;
end;

procedure TGG0000S.mm_1030Click(Sender: TObject);
begin
  if GG1030S0 = nil then begin
    GG1030S0 := TGG1030S0.Create(Application);
    GG1030S0.Show;
  end else
  begin
    GG1030S0.WindowState := wsNormal;
    GG1030S0.Show;
  end;
end;

procedure TGG0000S.mm_1040Click(Sender: TObject);
begin
  if GG1040S0 = nil then begin
    GG1040S0 := TGG1040S0.Create(Application);
    GG1040S0.Show;
  end else
  begin
    GG1040S0.WindowState := wsNormal;
    GG1040S0.Show;
  end;
end;

procedure TGG0000S.mm_1080Click(Sender: TObject);
begin
  if GG1080S0 = nil then
  begin
    GG1080S0 := TGG1080S0.Create(Application);
    GG1080S0.Show;
  end
  else
  begin
    GG1080S0.WindowState := wsNormal;
    GG1080S0.Show;
  end;
end;

procedure TGG0000S.mm_1100Click(Sender: TObject);
begin
  if GG1100S0 = nil then
  begin
    GG1100S0 := TGG1100S0.Create(Application);
    GG1100S0.Show;
  end
  else
  begin
    GG1100S0.WindowState := wsNormal;
    GG1100S0.Show;
  end;
end;

procedure TGG0000S.mm_1130Click(Sender: TObject);
begin
  if GG1130S0 = nil then
  begin
    GG1130S0 := TGG1130S0.Create(Application);
    GG1130S0.Show;
  end
  else
  begin
    GG1130S0.WindowState := wsNormal;
    GG1130S0.Show;
  end;
end;

procedure TGG0000S.mm_1160Click(Sender: TObject);
begin
  if GG1160S0 = nil then
  begin
    GG1160S0 := TGG1160S0.Create(Application);
    GG1160S0.Show;
  end
  else
  begin
    GG1160S0.WindowState := wsNormal;
    GG1160S0.Show;
  end;
end;

procedure TGG0000S.mm_1200Click(Sender: TObject);
begin
  if GG1200S0 = nil then
  begin
    GG1200S0 := TGG1200S0.Create(Application);
    GG1200S0.Show;
  end
  else
  begin
    GG1200S0.WindowState := wsNormal;
    GG1200S0.Show;
  end;
end;

procedure TGG0000S.mm_1220Click(Sender: TObject);
begin
  if GG1220S0 = nil then
  begin
    GG1220S0 := TGG1220S0.Create(Application);
    GG1220S0.Show;
  end
  else
  begin
    GG1220S0.WindowState := wsNormal;
    GG1220S0.Show;
  end;
end;

procedure TGG0000S.mm_1230Click(Sender: TObject);
begin
  if GG1230S0 = nil then
  begin
    GG1230S0 := TGG1230S0.Create(Application);
    GG1230S0.Show;
  end
  else
  begin
    GG1230S0.WindowState := wsNormal;
    GG1230S0.Show;
  end;
end;

procedure TGG0000S.tbt_ExitClick(Sender: TObject);
begin
  mm_ExitClick(Sender);
end;

procedure TGG0000S.tbt_1010Click(Sender: TObject);
begin
  mm_1010Click(Sender);
end;

procedure TGG0000S.tbt_1040Click(Sender: TObject);
begin
  mm_1040Click(Sender);
end;

procedure TGG0000S.FormShow(Sender: TObject);
begin
  {with GGDMS do
  begin
    CDSET_USER.Active := False;
    EP_USER.SelectRPC.Params.ParamByName('I_ID').value := s_UserId;
    CDSET_USER.Active := True;
    s_UserId := CDSET_USER.FieldByName('ID').AsString;      //'38032'; //
    s_DeptCd := CDSET_USER.FieldByName('DEPT_CD').AsString; //'BE'; //

  end;}
  //SHOWMESSAGE(S_DEPTCD);

end;

procedure TGG0000S.N6Click(Sender: TObject);
begin
//FunctionKey(vk_F1, GG0000S);
end;

procedure TGG0000S.N7Click(Sender: TObject);
begin
//   FunctionKey(vk_F10, GG0000S);
end;

end.


