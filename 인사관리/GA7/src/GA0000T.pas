unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, Grids, Db, DBClient, DBCtrls, StdCtrls, Mask, Buttons, DBGrids,
  ComCtrls, IniFiles, Variants;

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
    N9: TMenuItem;
    N10: TMenuItem;
    N11_1: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N13: TMenuItem;
    N14: TMenuItem;
    N8: TMenuItem;
    N15: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    procedure N11_1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure MenuItem397Click(Sender: TObject);
    procedure MenuItem398Click(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N4Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N12Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N19Click(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N23Click(Sender: TObject);
    procedure N25Click(Sender: TObject);
    procedure N26Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
    procedure N28Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GA0950T,  // 병역코드관리
    GA0900T,  // 자격면허코드관리
    GA9500T,  // 민방위관리
    GA9510T,  // 민방위현황조회
    GA9520T,  // 민방위현황인쇄
    GA9600T,  // 동원인력자원관리
    GA9610T,  // 동원인력자원조회
    GA9620T,  // 동원인력자원현황인쇄
    GA9550T,  // 예비군관리
    GA9560T,  // 예비군현황조회
    GA9400T,  // 주차차량관리
    GA9410T,  // 주차차량현황조회
    GA9420T,  // 주차차량 쿠폰관리
    GA9430T,  // 주차차량쿠폰판매현황조회
    GA9450T,  // 정기권발행대장관리
    GA9460T,  // 일자별 주차수입금관리
    GA9452T,  // (주차수입)입금 통보서인쇄
    GA9470T,  // 월별 직원주차수입금관리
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
{  GALOGNS := TGALOGNS.Create(Self);
  if GALOGNS.ShowModal <> mrOk then
  begin
    GALOGNS.Free;
    Close;
    Exit;
  end;
  GALOGNS.Free;  }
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

procedure TGA0000S.N12Click(Sender: TObject);
begin
  Try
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N16Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 자격면허코드관리
   if GA0900S = nil then
   begin
      GA0900S := TGA0900S.create(Application); //화면을 활성화
      GA0900S.show
   end
   else
   begin
      GA0900S.WindowState := wsNormal;
      GA0900S.Show;
   end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem397Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

    // 민방위관리
    if GA9500S = nil then
    begin
      GA9500S := TGA9500S.create(Application); //화면을 활성화
      GA9500S.show
    end
    else
    begin
      GA9500S.WindowState := wsNormal;
      GA9500S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.MenuItem398Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 민방위현황조회
   if GA9510S = nil then
   begin
     GA9510S := TGA9510S.create(Application); //화면을 활성화
     GA9510S.show
   end
   else
   begin
     GA9510S.WindowState := wsNormal;
     GA9510S.Show;
   end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N1Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 민방위현황인쇄
   if GA9520S = nil then
   begin
     GA9520S := TGA9520S.create(Application); //화면을 활성화
     GA9520S.show
   end
   else
   begin
     GA9520S.WindowState := wsNormal;
     GA9520S.Show;
   end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N9Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    // 동원인력자원관리
    if GA9600S = nil then
    begin
      GA9600S := TGA9600S.create(Application); //화면을 활성화
      GA9600S.show
    end
    else
    begin
      GA9600S.WindowState := wsNormal;
      GA9600S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N10Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    // 동원인력자원조회
    if GA9610S = nil then
    begin
      GA9610S := TGA9610S.create(Application); //화면을 활성화
      GA9610S.show
    end
    else
    begin
      GA9610S.WindowState := wsNormal;
      GA9610S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N11_1Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   // 동원인력자원현황인쇄
   if GA9620S = nil then
   begin
     GA9620S := TGA9620S.create(Application); //화면을 활성화
     GA9620S.show
   end
   else
   begin
     GA9620S.WindowState := wsNormal;
     GA9620S.Show;
   end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N18Click(Sender: TObject);
begin
  Try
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N8Click(Sender: TObject);
begin
  Try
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N19Click(Sender: TObject);
begin
  Try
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N20Click(Sender: TObject);
begin
  Try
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N22Click(Sender: TObject);
begin
  Try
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N23Click(Sender: TObject);
begin
  Try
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N25Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    // 정기권발행대장관리
    if GA9450S = nil then
    begin
      GA9450S := TGA9450S.create(Application); //화면을 활성화
      GA9450S.show
    end
    else
    begin
      GA9450S.WindowState := wsNormal;
      GA9450S.Show;
    end;
      
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N26Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    // 일자별 주차수입금관리
    if GA9460S = nil then
    begin
      GA9460S := TGA9460S.create(Application); //화면을 활성화
      GA9460S.show
    end
    else
    begin
      GA9460S.WindowState := wsNormal;
      GA9460S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N27Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    // (주차수입)입금 통보서인쇄
    if GA9452S = nil then
    begin
      GA9452S := TGA9452S.create(Application); //화면을 활성화
      GA9452S.show
    end
    else
    begin
      GA9452S.WindowState := wsNormal;
      GA9452S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N28Click(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    // 월별 직원주차수입금관리
    if GA9470S = nil then
    begin
      GA9470S := TGA9470S.create(Application); //화면을 활성화
      GA9470S.show
    end
    else
    begin
      GA9470S.WindowState := wsNormal;
      GA9470S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N2Click(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N4Click(Sender: TObject);
begin
  Tile;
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

procedure TGA0000S.N14Click(Sender: TObject);
begin
  Application.Terminate;
end;



end.
