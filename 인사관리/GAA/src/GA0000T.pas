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
    N2: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N7: TMenuItem;
    N1: TMenuItem;
    N3: TMenuItem;
    N8: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    procedure N13Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure MenuItem397Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GA8000T,
    GA8001T,
    GA8010T,
    GA8040T,
    GADMCOT,
//    GALOGNT,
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

   // 직종/직급별 정원등록관리
   if GA8000S = nil then
   begin
     GA8000S := TGA8000S.create(Application); //화면을 활성화
     GA8000S.show
   end
   else
   begin
     GA8000S.WindowState := wsNormal;
     GA8000S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N1Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 직종/직급별/부서별 정원등록관리
   if GA8001S = nil then
   begin
     GA8001S := TGA8001S.create(Application); //화면을 활성화
     GA8001S.show
   end
   else
   begin
     GA8001S.WindowState := wsNormal;
     GA8001S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N3Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 
   if GA8010S = nil then
   begin
    GA8010S := TGA8010S.create(Application); //화면을 활성화
    GA8010S.show
   end
   else
   begin
     GA8010S.WindowState := wsNormal;
     GA8010S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N9Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA8040S = nil then
   begin
      GA8040S := TGA8040S.create(Application); //화면을 활성화
      GA8040S.show
   end
   else
   begin
      GA8040S.WindowState := wsNormal;
      GA8040S.Show;
   end;

   Screen.Cursor := crDefault ;//모래시계끝
end;

procedure TGA0000S.N11Click(Sender: TObject);
begin
//  FunctionKey(vk_F1, GA0000S);
end;

procedure TGA0000S.N12Click(Sender: TObject);
begin
//  FunctionKey(vk_F10, GA0000S);
end;

procedure TGA0000S.N13Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N2Click(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N4Click(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N5Click(Sender: TObject);
begin
  ArrangeIcons;
end;


procedure TGA0000S.N7Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N8Click(Sender: TObject);
begin
  Close;
end;

end.
