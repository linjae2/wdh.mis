//------------------------------------------------------------------------------
// 프로그램명 : 교육과정관리(GA4200S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus;


type
  TGA0000S = class(TForm)
    MainMenu3: TMainMenu;
    MenuItem85: TMenuItem;
    MenuItem86: TMenuItem;
    MenuItem87: TMenuItem;
    MenuItem88: TMenuItem;
    MenuItem89: TMenuItem;
    MenuItem90: TMenuItem;
    MenuItem91: TMenuItem;
    MenuItem92: TMenuItem;
    MenuItem93: TMenuItem;
    MenuItem94: TMenuItem;
    MenuItem95: TMenuItem;
    MenuItem96: TMenuItem;
    MenuItem97: TMenuItem;
    MenuItem98: TMenuItem;
    MenuItem99: TMenuItem;
    MenuItem100: TMenuItem;
    MenuItem101: TMenuItem;
    MenuItem102: TMenuItem;
    Window1: TMenuItem;
    N_Tile: TMenuItem;
    N_CasCade: TMenuItem;
    N_Arrange: TMenuItem;
    N1: TMenuItem;
    N2: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    procedure N6Click(Sender: TObject);
    procedure MenuItem86Click(Sender: TObject);
    procedure MenuItem87Click(Sender: TObject);
    procedure MenuItem89Click(Sender: TObject);
    procedure MenuItem90Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure MenuItem92Click(Sender: TObject);
    procedure MenuItem93Click(Sender: TObject);
    procedure MenuItem94Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure MenuItem95Click(Sender: TObject);
    procedure MenuItem97Click(Sender: TObject);
    procedure MenuItem98Click(Sender: TObject);
    procedure MenuItem99Click(Sender: TObject);
    procedure MenuItem101Click(Sender: TObject);
    procedure MenuItem102Click(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N_CasCadeClick(Sender: TObject);
    procedure N_ArrangeClick(Sender: TObject);
    procedure N2Click(Sender: TObject);
    procedure N4Click(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GA0400T,  // 교육코드관리
    GA4100T,  // 교육과정등록
    GA4200T,  // 교육과정관리
    GA4250T,  // 교육신청
    GA4260T,  // 교육승인(부서장)
    GA4270T,  // 교육신청서인쇄
    GA4300T,  // 교육신청자관리
    GA4350T,  // 교육성적관리
    GA4400T,  // 개인별교육현황
    GA4460T,  // 부서별 교육현황조회
    GA4450T,  // 교육이수자현황
    GA4500T,  // 해외연수사항관리
    GA4600T,  // 위탁교육자관리
    GA4650T,  // 위탁교육자현황
    GA4700T,  // 원외교육자관리
    GA4800T,
    GADMCOT,
    mUtils    // 보수교육이수자관리
    ;

{$R *.DFM}

procedure TGA0000S.N6Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육코드관리
   if GA0400S = nil then
   begin
      GA0400S := TGA0400S.create(Application); //화면을 활성화
      GA0400S.show
   end
   else
   begin
      GA0400S.WindowState := wsNormal;
      GA0400S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem86Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육과정등록
   if GA4100S = nil then
   begin
      GA4100S := TGA4100S.create(Application); //화면을 활성화
      GA4100S.show
   end
   else
   begin
      GA4100S.WindowState := wsNormal;
      GA4100S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem87Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육과정관리
   if GA4200S = nil then
   begin
      GA4200S := TGA4200S.create(Application); //화면을 활성화
      GA4200S.show
   end
   else
   begin
      GA4200S.WindowState := wsNormal;
      GA4200S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem89Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육신청
   if GA4250S = nil then
   begin
      GA4250S := TGA4250S.create(Application); //화면을 활성화
      GA4250S.show
   end
   else
   begin
      GA4250S.WindowState := wsNormal;
      GA4250S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;


procedure TGA0000S.MenuItem90Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육승인(부서장)
   if GA4260S = nil then
   begin
      GA4260S := TGA4260S.create(Application); //화면을 활성화
      GA4260S.show
   end
   else
   begin
      GA4260S.WindowState := wsNormal;
      GA4260S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;


procedure TGA0000S.N10Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육신청서인쇄
   if GA4270S = nil then
   begin
      GA4270S := TGA4270S.create(Application); //화면을 활성화
      GA4270S.show
   end
   else
   begin
      GA4270S.WindowState := wsNormal;
      GA4270S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem92Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육신청자관리
   if GA4300S = nil then
   begin
      GA4300S := TGA4300S.create(Application); //화면을 활성화
      GA4300S.show
   end
   else
   begin
      GA4300S.WindowState := wsNormal;
      GA4300S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem93Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 교육성적관리
   if GA4350S = nil then
   begin
      GA4350S := TGA4350S.create(Application); //화면을 활성화
      GA4350S.show
   end
   else
   begin
      GA4350S.WindowState := wsNormal;
      GA4350S.Show;
   end;
   
  finally
    Screen.Cursor := crDefault ;
  end;
end;
  
procedure TGA0000S.MenuItem94Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 개인별교육현황
   if GA4400S = nil then
   begin
      GA4400S := TGA4400S.create(Application); //화면을 활성화
      GA4400S.show
   end
   else
   begin
      GA4400S.WindowState := wsNormal;
      GA4400S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.N11Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 부서별 교육현황조회
   if GA4460S = nil then
   begin
      GA4460S := TGA4460S.create(Application); //화면을 활성화
      GA4460S.show
   end
   else
   begin
      GA4460S.WindowState := wsNormal;
      GA4460S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem95Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   //
   if GA4450S = nil then
   begin
      GA4450S := TGA4450S.create(Application); //화면을 활성화
      GA4450S.show
   end
   else
   begin
      GA4450S.WindowState := wsNormal;
      GA4450S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem97Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 해외연수사항관리
   if GA4500S = nil then
   begin
      GA4500S := TGA4500S.create(Application); //화면을 활성화
      GA4500S.show
   end
   else
   begin
      GA4500S.WindowState := wsNormal;
      GA4500S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem98Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 위탁교육자관리
   if GA4600S = nil then
   begin
      GA4600S := TGA4600S.create(Application); //화면을 활성화
      GA4600S.show
   end
   else
   begin
      GA4600S.WindowState := wsNormal;
      GA4600S.Show;
   end;
   
  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem99Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 위탁교육자현황
   if GA4650S = nil then
   begin
      GA4650S := TGA4650S.create(Application); //화면을 활성화
      GA4650S.show
   end
   else
   begin
      GA4650S.WindowState := wsNormal;
      GA4650S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem101Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 원외교육자관리
   if GA4700S = nil then
   begin
      GA4700S := TGA4700S.create(Application); //화면을 활성화
      GA4700S.show
   end
   else
   begin
      GA4700S.WindowState := wsNormal;
      GA4700S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.MenuItem102Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;

   // 보수교육이수자관리
   if GA4800S = nil then
   begin
      GA4800S := TGA4800S.create(Application); //화면을 활성화
      GA4800S.show
   end
   else
   begin
      GA4800S.WindowState := wsNormal;
      GA4800S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;
  end;
end;

procedure TGA0000S.N_TileClick(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N_ArrangeClick(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N2Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.N4Click(Sender: TObject);
begin
  Application.Terminate;
end;

end.
