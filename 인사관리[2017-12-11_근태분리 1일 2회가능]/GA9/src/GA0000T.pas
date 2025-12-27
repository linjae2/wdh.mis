unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Grids, DBGridEH, Db, DBClient, DBCtrls,
  StdCtrls, Mask, Buttons, DBGrids, ComCtrls, IniFiles;

type
  TGA0000S = class(TForm)
    MainMenu0: TMainMenu;
    MenuItem393: TMenuItem;
    MenuItem397: TMenuItem;
    MenuItem398: TMenuItem;
    Windows1: TMenuItem;
    N_CasCade: TMenuItem;
    N_Tile: TMenuItem;
    ArrangIcon: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N1: TMenuItem;
    N3: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    procedure N_CasCadeClick(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure MenuItem397Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure MenuItem398Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure ArrangIconClick(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GA9400T,   // 주차차량관리
    GA9410T,   // 주차차량현황조회
    GA9420T,   // 주차차량 쿠폰관리
    GA9430T,   // 주차차량쿠폰판매현황조회
    GADMCOT,
    GALOGNT,
    mUtils
    ;


{$R *.DFM}



procedure TGA0000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA0000S.FormShow(Sender: TObject);
begin
//   GA0000S.Menu := MainMenu1;  // 인사관리
//   GA0000S.Menu := MainMenu2;  // 교육연구부
//   GA0000S.Menu := MainMenu3;  // 교육관리
//   GA0000S.Menu := MainMenu4;  // 부서용
//   GA0000S.Menu := MainMenu5;  // 간호부
//   GA0000S.Menu := MainMenu6;  // 개인용
//   GA0000S.Menu := MainMenu7;  // 민방위
//   GA0000S.Menu := MainMenu8;  // 예비군
//   GA0000S.Menu := MainMenu9;  // 차량
//   GA0000S.Menu := MainMenu0;  // 전체
{
  GALOGNS := TGALOGNS.Create(Self);
  if GALOGNS.ShowModal <> mrOk then
  begin
    GALOGNS.Free;
    Close;
    Exit;
 end;
 GALOGNS.Free;
}
end;

procedure TGA0000S.FormCreate(Sender: TObject);
var
  GAINI : TIniFile;
begin
  try
    st_Approval := TStringList.Create;

    GAINI := TIniFile.Create('..\cfg\GA.INI');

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

procedure TGA0000S.MenuItem397Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 주차차량관리
   if GA9400S = nil then
   begin
    GA9400S := TGA9400S.create(Application); //화면을 활성화
    GA9400S.show
   end
   else
   begin
     GA9400S.WindowState := wsNormal;
     GA9400S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.MenuItem398Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 주차차량현황조회
   if GA9410S = nil then
   begin
    GA9410S := TGA9410S.create(Application); //화면을 활성화
    GA9410S.show
   end
   else
   begin
     GA9410S.WindowState := wsNormal;
     GA9410S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N1Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 주차차량 쿠폰관리
   if GA9420S = nil then
   begin
    GA9420S := TGA9420S.create(Application); //화면을 활성화
    GA9420S.show
   end
   else
   begin
     GA9420S.WindowState := wsNormal;
     GA9420S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N8Click(Sender: TObject);
begin
  Close;
end;

procedure TGA0000S.N9Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 주차차량쿠폰판매현황조회
   if GA9430S = nil then
   begin
    GA9430S := TGA9430S.create(Application); //화면을 활성화
    GA9430S.show
   end
   else
   begin
     GA9430S.WindowState := wsNormal;
     GA9430S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N_TileClick(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.ArrangIconClick(Sender: TObject);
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

procedure TGA0000S.N11Click(Sender: TObject);
begin
//    FunctionKey(vk_F1, GA0000S);
end;

procedure TGA0000S.N12Click(Sender: TObject);
begin
//   FunctionKey(vk_F10, GA0000S);
end;

end.
