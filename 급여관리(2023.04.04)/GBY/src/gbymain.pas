unit gbymain;

interface

uses
   Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
   Dialogs, Menus, ToolWin, ComCtrls, sSkinManager, sSkinProvider, ExtCtrls,
   sPanel, GIFImage;

type
   Tgbmain = class(TForm)
      MainMenu1: TMainMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      N3: TMenuItem;
      N4: TMenuItem;
      StatusBar1: TStatusBar;
      N5: TMenuItem;
      N6: TMenuItem;
      sSkinManager1: TsSkinManager;
      sSkinProvider1: TsSkinProvider;
      N7: TMenuItem;
      N8: TMenuItem;
      N9: TMenuItem;
      N10: TMenuItem;
      N11: TMenuItem;
      N12: TMenuItem;
      N13: TMenuItem;
      N14: TMenuItem;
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
    N99: TMenuItem;
    N110: TMenuItem;
    N27: TMenuItem;
      procedure N4Click(Sender: TObject);
      procedure N5Click(Sender: TObject);
      procedure N6Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure N8Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure N11Click(Sender: TObject);
      procedure N12Click(Sender: TObject);
      procedure N13Click(Sender: TObject);
      procedure N14Click(Sender: TObject);
      procedure N16Click(Sender: TObject);
      procedure N17Click(Sender: TObject);
      procedure N19Click(Sender: TObject);
      procedure N20Click(Sender: TObject);
      procedure N22Click(Sender: TObject);
      procedure N23Click(Sender: TObject);
    procedure N110Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
   private
      { Private declarations }
      procedure Memu_endalble(nValue: Boolean);
   public
      { Public declarations }
   end;

var
   gbmain: Tgbmain;

implementation

uses GBDMT, GASPLHT, GB5450T, mutils, GB5460T, myQRPrev, GB54401T, GB5240T,
   GB5410T, GB5420T, GB5430T, GB5500T, GB5510T, GB5600T, GB0200T, GB0300T,
   GB5210T, GBYPROT, GB5243T;

{$R *.dfm}

procedure Tgbmain.N4Click(Sender: TObject);
begin
   Close;
end;

procedure Tgbmain.N5Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5450S = nil then
      begin
         GB5450S := TGB5450S.Create(Application);
         GB5450S.Show;
      end
      else
      begin
         GB5450S.WindowState := wsNormal;
         GB5450S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N6Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5460S = nil then
      begin
         GB5460S := TGB5460S.Create(Application);
         GB5460S.Show;
      end
      else
      begin
         GB5460S.WindowState := wsNormal;
         GB5460S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.FormCreate(Sender: TObject);
begin
   Prc_DateType_FormatSetting;
   RegisterMyQRPreview;
   //gbDebug := True;
end;

procedure Tgbmain.FormShow(Sender: TObject);
begin
  if (s_UserId = '2011091') or (s_UserId = '2009073') then begin  // 장치 권한
    Memu_endalble(True);
  end else
   if ((s_UserId = 'D4405') or (s_UserId = 'D9037')) then
   begin
      Memu_endalble(True);
   end
 //  else if ( (s_UserId = 'D0026') ) then   //연말정산할때까지만 중구씨한테 임시로 연말정산권한줌
  else if ((s_UserId = 'D0025') or (s_UserId = 'D0026')  ) then
   begin
      Memu_endalble(True);
      N25.Visible :=false;
      N5.Visible  :=true;
      N22.Visible :=false;
      N20.Visible :=false;
      N6.Visible  :=false;
      N8.Visible  :=false;
      N16.Visible :=false;
      N17.Visible :=false;
      N19.Visible :=false;
   end
   else
   begin
      Memu_endalble(False);
   end;
{
   if (s_UserId = 'D5025') then
   // 2007-12-04 신정선 : 총무과 최은영 추가지급분 관리만 열어야 한다. 다른곳에 영향을 미칠지도 모르기때문.
   begin
      N11.Enabled := True;
   end;
}

   IF GetUserIP = '172.22.1.6' THEN
      N110.visible := True
   ELSE
      N110.visible := False ;


   if DataBaseString_Returnn_Value = 'jmis' then
      gbmain.Caption := gbmain.Caption + ' - [운영모드]'
   else
      gbmain.Caption := gbmain.Caption + ' - [테스트모드]';

  if (s_UserId = '2011091') or (s_UserId = '2009073') then begin  // 장치 권한
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;

      if GB5450S = nil then
      begin
         GB5450S := TGB5450S.Create(Application);
         GB5450S.Show;
      end
      else
      begin
         GB5450S.WindowState := wsNormal;
         GB5450S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
END;
end;

procedure Tgbmain.N8Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB54401S = nil then
      begin
         GB54401S := TGB54401S.Create(Application);
         GB54401S.Show;
      end
      else
      begin
         GB54401S.WindowState := wsNormal;
         GB54401S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure Tgbmain.N11Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5240S = nil then
      begin
         GB5240S := TGB5240S.Create(Application);
         GB5240S.Show;
      end
      else
      begin
         GB5240S.WindowState := wsNormal;
         GB5240S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.Memu_endalble(nValue: Boolean);
var
   n, c: Integer;
begin
   for n := 0 to MainMenu1.Items.Count - 1 do
   begin
      for c := 0 to MainMenu1.Items.Items[n].Count - 1 do
      begin
         if MainMenu1.Items.Items[n].Items[c].Tag = 0 then
            MainMenu1.Items.Items[n].Items[c].Enabled := nValue;
      end;
   end;
end;

procedure Tgbmain.N12Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5410S = nil then
      begin
         GB5410S := TGB5410S.Create(Application);
         GB5410S.Show;
      end
      else
      begin
         GB5410S.WindowState := wsNormal;
         GB5410S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N13Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5420S = nil then
      begin
         GB5420S := TGB5420S.Create(Application);
         GB5420S.Show;
      end
      else
      begin
         GB5420S.WindowState := wsNormal;
         GB5420S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N14Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5430S = nil then
      begin
         GB5430S := TGB5430S.Create(Application);
         GB5430S.Show;
      end
      else
      begin
         GB5430S.WindowState := wsNormal;
         GB5430S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N16Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5500S = nil then
      begin
         GB5500S := TGB5500S.Create(Application);
         GB5500S.Show;
      end
      else
      begin
         GB5500S.WindowState := wsNormal;
         GB5500S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N17Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5510S = nil then
      begin
         GB5510S := TGB5510S.Create(Application);
         GB5510S.Show;
      end
      else
      begin
         GB5510S.WindowState := wsNormal;
         GB5510S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N19Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5600S = nil then
      begin
         GB5600S := TGB5600S.Create(Application);
         GB5600S.Show;
      end
      else
      begin
         GB5600S.WindowState := wsNormal;
         GB5600S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N20Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB0200S = nil then
      begin
         GB0200S := TGB0200S.Create(Application);
         GB0200S.Show;
      end
      else
      begin
         GB0200S.WindowState := wsNormal;
         GB0200S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N22Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB0300S = nil then
      begin
         GB0300S := TGB0300S.Create(Application);
         GB0300S.Show;
      end
      else
      begin
         GB0300S.WindowState := wsNormal;
         GB0300S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N23Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5210S = nil then
      begin
         GB5210S := TGB5210S.Create(Application);
         GB5210S.Show;
      end
      else
      begin
         GB5210S.WindowState := wsNormal;
         GB5210S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure Tgbmain.N110Click(Sender: TObject);
begin
   try
    BEGIN
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GBYPROU = nil then
      begin
         GBYPROU := TGBYPROU.Create(Application);
         GBYPROU.Show;
      end
      else
      begin
         GBYPROU.WindowState := wsNormal;
         GBYPROU.Show;
      end;
    END;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;


procedure Tgbmain.N27Click(Sender: TObject);
begin
   try
    BEGIN
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GB5243S = nil then
      begin
         GB5243S := TGB5243S.Create(Application);
         GB5243S.Show;
      end
      else
      begin
         GB5243S.WindowState := wsNormal;
         GB5243S.Show;
      end;
    END;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;

end;

end.

