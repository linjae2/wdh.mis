unit GA0000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Menus, ExtCtrls, ToolWin, ComCtrls;

type
  TGA0000S = class(TForm)
    MainMenu2: TMainMenu;
    MenuItem148: TMenuItem;
    MenuItem149: TMenuItem;
    MenuItem150: TMenuItem;
    MenuItem151: TMenuItem;
    MenuItem152: TMenuItem;
    MenuItem153: TMenuItem;           
    MenuItem154: TMenuItem;
    MenuItem155: TMenuItem;
    MenuItem156: TMenuItem;
    MenuItem157: TMenuItem;
    MenuItem158: TMenuItem;
    MenuItem159: TMenuItem;
    MenuItem242: TMenuItem;
    MenuItem243: TMenuItem;
    MenuItem244: TMenuItem;
    MenuItem245: TMenuItem;
    MenuItem246: TMenuItem;
    MenuItem247: TMenuItem;
    MenuItem248: TMenuItem;
    MenuItem249: TMenuItem;
    MenuItem250: TMenuItem;
    MenuItem251: TMenuItem;
    MenuItem253: TMenuItem;
    N1: TMenuItem;
    Window2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N8: TMenuItem;
    N14: TMenuItem;
    N7: TMenuItem;
    N9: TMenuItem;
    N10: TMenuItem;
    N13: TMenuItem;
    N15: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N18: TMenuItem;
    N19: TMenuItem;
    N20: TMenuItem;
    N21: TMenuItem;
    N22: TMenuItem;
    N23: TMenuItem;
    N24: TMenuItem;
    N25: TMenuItem;
    N26: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N30: TMenuItem;
    N31: TMenuItem;
    N2: TMenuItem;
    N6: TMenuItem;
    N27: TMenuItem;
    N28: TMenuItem;
    N29: TMenuItem;
    N32: TMenuItem;
    N33: TMenuItem;
    N34: TMenuItem;
    N35: TMenuItem;
    procedure MenuItem243Click(Sender: TObject);
    procedure MenuItem244Click(Sender: TObject);
    procedure MenuItem245Click(Sender: TObject);
    procedure MenuItem246Click(Sender: TObject);
    procedure MenuItem247Click(Sender: TObject);
    procedure MenuItem248Click(Sender: TObject);
    procedure MenuItem249Click(Sender: TObject);
    procedure MenuItem250Click(Sender: TObject);
    procedure MenuItem253Click(Sender: TObject);
    procedure MenuItem149Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N1Click(Sender: TObject);
    procedure MenuItem157Click(Sender: TObject);
    procedure MenuItem151Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N3Click(Sender: TObject);
    procedure MenuItem154Click(Sender: TObject);
    procedure N9Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure MenuItem251Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N17Click(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure N23Click(Sender: TObject);
    procedure N26Click(Sender: TObject);
    procedure N29Click(Sender: TObject);
    procedure N28Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N31Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
    procedure N34Click(Sender: TObject);
    procedure N35Click(Sender: TObject);
    procedure MenuItem150Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0000S: TGA0000S;

implementation

uses
    GA7100T,
    GA7150T,
    GA7200T,
    GA7300T,
    GA7700T,
    GA7800T,
    GA7600T,
    GA1000T,
    GA9000T,
    GA7500T,
    GA1901T,
    GA1300T,
    GA0900T,
    GA7400T,
    GA7401T,
    GA7420T,
    GA3040T,
    GA9010T,
    GA7180T,
    GA7110T,
    GA7155T,
    GA7190T,
    GA7156T,
    GA7010T,
    GA7157T,
    GA3045T,
    GA5200T,
    GA9730T,
    GALOGNT,
    mUtils ,
    GADMCOT,
    GA7400_1T, GA7430T, GA3050T, GA3060T, GA3070T, GA1200T;

{$R *.DFM}

procedure TGA0000S.MenuItem243Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7100S = nil then
   begin
      GA7100S := TGA7100S.create(Application); //화면을 활성화
      GA7100S.show
   end
   else
   begin
      GA7100S.WindowState := wsNormal;
      GA7100S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem244Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7150S = nil then
   begin
      GA7150S := TGA7150S.create(Application); //화면을 활성화
      GA7150S.show
   end
   else
   begin
      GA7150S.WindowState := wsNormal;
      GA7150S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem245Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7200S = nil then
   begin
      GA7200S := TGA7200S.create(Application); //화면을 활성화
      GA7200S.show
   end
   else
   begin
      GA7200S.WindowState := wsNormal;
      GA7200S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem246Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7300S = nil then
   begin
      GA7300S := TGA7300S.create(Application); //화면을 활성화
      GA7300S.show
   end
   else
   begin
      GA7300S.WindowState := wsNormal;
      GA7300S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem247Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7400_1S = nil then
   begin
      GA7400_1S := TGA7400_1S.create(Application); //화면을 활성화
      GA7400_1S.show
   end
   else
   begin
      GA7400_1S.WindowState := wsNormal;
      GA7400_1S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N27Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7420S = nil then
   begin
      GA7420S := TGA7420S.create(Application); //화면을 활성화
      GA7420S.show
   end
   else
   begin
      GA7420S.WindowState := wsNormal;
      GA7420S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem248Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7500S = nil then
   begin
      GA7500S := TGA7500S.create(Application); //화면을 활성화
      GA7500S.show
   end
   else
   begin
      GA7500S.WindowState := wsNormal;
      GA7500S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem249Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7700S = nil then
   begin
      GA7700S := TGA7700S.create(Application); //화면을 활성화
      GA7700S.show
   end
   else
   begin
      GA7700S.WindowState := wsNormal;
      GA7700S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem250Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7800S = nil then
   begin
   GA7800S := TGA7800S.create(Application); //화면을 활성화
   GA7800S.show
   end
   else
   begin
    GA7800S.WindowState := wsNormal;
    GA7800S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem253Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7600S = nil then
   begin
    GA7600S := TGA7600S.create(Application); //화면을 활성화
    GA7600S.show
   end
   else
   begin
     GA7600S.WindowState := wsNormal;
     GA7600S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem149Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA1000S = nil then
   begin
    GA1000S := TGA1000S.create(Application); //화면을 활성화
    GA1000S.show
   end
   else
   begin
     GA1000S.WindowState := wsNormal;
     GA1000S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.FormShow(Sender: TObject);
begin
  if DataBaseString_Returnn_Value = 'mis' then
    GA0000S.Caption := GA0000S.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '> - [운영모드]'
  else
    GA0000S.Caption := GA0000S.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '> - [테스트모드]';

(*
//////////////////////////////******************
  GALOGNS := TGALOGNS.Create(Self);
  if GALOGNS.ShowModal <> mrOk then
  begin
    GALOGNS.Free;
    Close;
    Exit;
 end;
 GALOGNS.Free;
///////////////////////////////*****************
*)
end;

procedure TGA0000S.N1Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA9000S = nil then
   begin
      GA9000S := TGA9000S.create(Application); //화면을 활성화
      GA9000S.show
   end
   else
   begin
      GA9000S.WindowState := wsNormal;
      GA9000S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem157Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA1901S = nil then
   begin
    GA1901S := TGA1901S.create(Application); //화면을 활성화
    GA1901S.show
   end
   else
   begin
     GA1901S.WindowState := wsNormal;
     GA1901S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem151Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA1300S = nil then
   begin
    GA1300S := TGA1300S.create(Application); //화면을 활성화
    GA1300S.show
   end
   else
   begin
     GA1300S.WindowState := wsNormal;
     GA1300S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N14Click(Sender: TObject);
begin
  Tile;
end;

procedure TGA0000S.N8Click(Sender: TObject);
begin
  CasCade;
end;

procedure TGA0000S.N5Click(Sender: TObject);
begin
  ArrangeIcons;
end;

procedure TGA0000S.N3Click(Sender: TObject);
var
  i : Integer;
begin
  For i := MDIChildCount -1 Downto 0 Do
    MDIChildren[i].Close;
end;

procedure TGA0000S.MenuItem154Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA9730S = nil then
   begin
    GA9730S := TGA9730S.create(Application); //화면을 활성화
    GA9730S.show
   end
   else
   begin
     GA9730S.WindowState := wsNormal;
     GA9730S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;

end;

procedure TGA0000S.N9Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA0900S = nil then
   begin
      GA0900S := TGA0900S.create(Application); //화면을 활성화
      GA0900S.show;
   end
   else
   begin
      GA0900S.WindowState := wsNormal;
      GA0900S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N10Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7401S = nil then
   begin
      GA7401S := TGA7401S.create(Application); //화면을 활성화
      GA7401S.show
   end
   else
   begin
      GA7401S.WindowState := wsNormal;
      GA7401S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem251Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA3040S = nil then
   begin
      GA3040S := TGA3040S.create(Application); //화면을 활성화
      GA3040S.show;
   end
   else
   begin
      GA3040S.WindowState := wsNormal;
      GA3040S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N13Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA9010S = nil then
   begin
      GA9010S := TGA9010S.create(Application); //화면을 활성화
      GA9010S.show;
   end
   else
   begin
      GA9010S.WindowState := wsNormal;
      GA9010S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N15Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7180S = nil then
   begin
      GA7180S := TGA7180S.create(Application); //화면을 활성화
      GA7180S.show;
   end
   else
   begin
      GA7180S.WindowState := wsNormal;
      GA7180S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N17Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7110S = nil then
   begin
      GA7110S := TGA7110S.create(Application); //화면을 활성화
      GA7110S.show
   end
   else
   begin
      GA7110S.WindowState := wsNormal;
      GA7110S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N18Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7155S = nil then
   begin
      GA7155S := TGA7155S.create(Application); //화면을 활성화
      GA7155S.show
   end
   else
   begin
      GA7155S.WindowState := wsNormal;
      GA7155S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N21Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7190S = nil then
   begin
      GA7190S := TGA7190S.create(Application); //화면을 활성화
      GA7190S.show
   end
   else
   begin
      GA7190S.WindowState := wsNormal;
      GA7190S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N24Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7156S = nil then
   begin
      GA7156S := TGA7156S.create(Application); //화면을 활성화
      GA7156S.show
   end
   else
   begin
      GA7156S.WindowState := wsNormal;
      GA7156S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N23Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7010S = nil then
   begin
      GA7010S := TGA7010S.create(Application); //화면을 활성화
      GA7010S.show
   end
   else
   begin
      GA7010S.WindowState := wsNormal;
      GA7010S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N26Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7157S = nil then
   begin
      GA7157S := TGA7157S.create(Application); //화면을 활성화
      GA7157S.show
   end
   else
   begin
      GA7157S.WindowState := wsNormal;
      GA7157S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N29Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA3050S = nil then
   begin
      GA3050S := TGA3050S.create(Application); //화면을 활성화
      GA3050S.show;
   end
   else
   begin
      GA3050S.WindowState := wsNormal;
      GA3050S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N28Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA7430S = nil then
   begin
      GA7430S := TGA7430S.create(Application); //화면을 활성화
      GA7430S.show;
   end
   else
   begin
      GA7430S.WindowState := wsNormal;
      GA7430S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
//   FunctionKey(vk_F10, GA0000S);
end;

procedure TGA0000S.N11Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA3045S = nil then
   begin
      GA3045S := TGA3045S.create(Application); //화면을 활성화
      GA3045S.show;
   end
   else
   begin
      GA3045S.WindowState := wsNormal;
      GA3045S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N31Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작

   if GA5200S = nil then
   begin
      GA5200S := TGA5200S.create(Application); //화면을 활성화
      GA5200S.show;
   end
   else
   begin
      GA5200S.WindowState := wsNormal;
      GA5200S.Show;
   end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N6Click(Sender: TObject);
begin
   Application.Terminate;
end;



procedure TGA0000S.N34Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA3060S = nil then
   begin
      GA3060S := TGA3060S.create(Application); //화면을 활성화
      GA3060S.show;
   end
   else
   begin
      GA3060S.WindowState := wsNormal;
      GA3060S.Show;
   end;
  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.N35Click(Sender: TObject);
begin
  Try
   Screen.Cursor := crHourGlass ;//모래시계시작
   if GA3070S = nil then
   begin
      GA3070S := TGA3070S.create(Application); //화면을 활성화
      GA3070S.show;
   end
   else
   begin
      GA3070S.WindowState := wsNormal;
      GA3070S.Show;
   end;
  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end
end;

procedure TGA0000S.MenuItem150Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 인물사진정보관리
      if GA1200S = nil then
      begin
         GA1200S := TGA1200S.create(Application); //인물사진정보화면을 활성화
         GA1200S.show
      end
      else
      begin
         GA1200S.WindowState := wsNormal;
         GA1200S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

end.
