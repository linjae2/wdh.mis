unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Grids, DBGridEH, Db, DBClient, DBCtrls,
  StdCtrls, Mask, Buttons, DBGrids, ComCtrls, IniFiles;

type
  TGA0000S = class(TForm)
    MainMenu0: TMainMenu;
    MenuItem282: TMenuItem;
    MenuItem393: TMenuItem;
    MenuItem397: TMenuItem;
    MenuItem398: TMenuItem;
    N1: TMenuItem;
    Windows1: TMenuItem;
    N_CasCade: TMenuItem;
    N_Tile: TMenuItem;
    N11: TMenuItem;
    N6: TMenuItem;
    N13: TMenuItem;
    N8: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    procedure N_CasCadeClick(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N74Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure N82Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GA0300T,
    GA0950T,   // 병역코드관리
    GA9550T,   // 예비군관리
    GA9560T,   // 예비군현황조회
    GADMCOT,
    GALOGNT,
    mUtils
    ;

{$R *.DFM}

procedure TGA0000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA0000S.FormCreate(Sender: TObject);
var
  GAINI : TIniFile;
begin
  try
    st_Approval := TStringList.Create;

    GAINI := TIniFile.Create( '..\cfg\GA.INI');
    if not GaIni.SectionExists('APPROVAL') then
    begin
      GAINI.WriteString('APPROVAL', '계','');
      GAINI.WriteString('APPROVAL', '계장','');
      GAINI.WriteString('APPROVAL', '과장','');
      GAINI.WriteString('APPROVAL', '부장','');
      GAINI.WriteString('APPROVAL', '원장','');

      st_Approval.Add('계');
      st_Approval.Add('계장');
      st_Approval.Add('과장');
      st_Approval.Add('부장');
      st_Approval.Add('원장');
    end
    else
    begin
      GAINI.ReadSection('APPROVAL',st_Approval);
    end;

  finally
    GAINI.Free;
  end;
end;

procedure TGA0000S.N1Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 병역코드관리
   if GA0950S = nil then
   begin
      GA0950S := TGA0950S.create(Application); //화면을 활성화
      GA0950S.show
   end
   else
   begin
      GA0950S.WindowState := wsNormal;
      GA0950S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N74Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 예비군관리
   if GA9550S = nil then
   begin
   GA9550S := TGA9550S.create(Application); //화면을 활성화
   GA9550S.show
   end
   else
   begin
    GA9550S.WindowState := wsNormal;
    GA9550S.Show;
   end;
   
   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N82Click(Sender: TObject);
begin
  Screen.Cursor := crHourGlass ;//모래시계시작

  // 예비군현황조회
  if GA9560S = nil then
  begin
   GA9560S := TGA9560S.create(Application); //화면을 활성화
   GA9560S.show
  end
  else
  begin
    GA9560S.WindowState := wsNormal;
    GA9560S.Show;
  end;

  Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N14Click(Sender: TObject);
begin
  GA0300S := TGA0300S.Create(Self);
  GA0300S.ShowModal;
  GA0300S.Free;
end;


procedure TGA0000S.N_TileClick(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N11Click(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N13Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N8Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.
