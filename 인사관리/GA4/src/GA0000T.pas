unit GA0000T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Menus, Grids, DBGridEH, Db, DBClient, DBCtrls,
   StdCtrls, Mask, Buttons, DBGrids, ComCtrls, Inifiles, ToolWin, ADODB;

type
   TGA0000S = class(TForm)
      MainMenu1: TMainMenu;
      MenuItem46: TMenuItem;
      MenuItem47: TMenuItem;
      MenuItem49: TMenuItem;
      MenuItem50: TMenuItem;
      MenuItem51: TMenuItem;
      Window1: TMenuItem;
      N_Tile: TMenuItem;
      N_CasCade: TMenuItem;
      N11: TMenuItem;
      N12: TMenuItem;
      N13: TMenuItem;
      N2: TMenuItem;
      N4: TMenuItem;
      N6: TMenuItem;
      N7: TMenuItem;
      N8: TMenuItem;
      N9: TMenuItem;
      N10: TMenuItem;
      N14: TMenuItem;
      N1: TMenuItem;
      N3: TMenuItem;
      N5: TMenuItem;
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
      N27: TMenuItem;
      N28: TMenuItem;
      ToolBar1: TToolBar;
      BitBtn1: TBitBtn;
      N31: TMenuItem;
      N29: TMenuItem;
      CAPS1: TMenuItem;
      Version1002221: TMenuItem;
    CAPS2: TMenuItem;
    N30: TMenuItem;
      procedure N_CasCadeClick(Sender: TObject);
      procedure N_TileClick(Sender: TObject);
      procedure N11Click(Sender: TObject);
      procedure N13Click(Sender: TObject);
      procedure N18Click(Sender: TObject);
      procedure N5401Click(Sender: TObject);
      procedure N51Click(Sender: TObject);
      procedure N5501Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure N133Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure N4Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure N6Click(Sender: TObject);
      procedure N7Click(Sender: TObject);
      procedure N8Click(Sender: TObject);
      procedure N15Click(Sender: TObject);
      procedure MenuItem47Click(Sender: TObject);
      procedure N21Click(Sender: TObject);
      procedure N23Click(Sender: TObject);
      procedure N24Click(Sender: TObject);
      procedure N26Click(Sender: TObject);
      procedure N29Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure N31Click(Sender: TObject);
    procedure CAPS1Click(Sender: TObject);
    procedure CAPS2Click(Sender: TObject);
    procedure N30Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GA0000S: TGA0000S;

implementation

uses
   GA5100T, GA5400T, GA5600T, GA5700T, GADMCOT, mUtils, GA9710T,
   GA9100T, GA0300T, GA9200T, GA5250T, GA5830T, GA7700T, GB8030T, GASPLHT,
   GA5101T, GA5401T, GA0600T, GA9202T, GA9700T, GA5110T, GA5672T,
  GAENTERADM, GA9991T;

{$R *.DFM}

procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
   CasCade;
end;

procedure TGA0000S.N_TileClick(Sender: TObject);
begin
   Tile;
end;

procedure TGA0000S.N11Click(Sender: TObject);
begin
   ArrangeIcons;
end;

procedure TGA0000S.N13Click(Sender: TObject);
var
   i: Integer;
begin
   for i := MDIChildCount - 1 downto 0 do
      MDIChildren[i].Close;
end;

procedure TGA0000S.N18Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5830S = nil then
      begin
         GA5830S := TGA5830S.create(Application);
         GA5830S.show
      end
      else
      begin
         GA5830S.WindowState := wsNormal;
         GA5830S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N5401Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5400S = nil then
      begin
         GA5400S := TGA5400S.create(Application);
         GA5400S.show
      end
      else
      begin
         GA5400S.WindowState := wsNormal;
         GA5400S.Show;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N51Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5600S = nil then
      begin
         GA5600S := TGA5600S.create(Application);
         GA5600S.show
      end
      else
      begin
         GA5600S.WindowState := wsNormal;
         GA5600S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N5501Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5700S = nil then
      begin
         GA5700S := TGA5700S.create(Application);
         GA5700S.show
      end
      else
      begin
         GA5700S.WindowState := wsNormal;
         GA5700S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA0000S.N133Click(Sender: TObject);
begin
   Close;
end;

procedure TGA0000S.FormShow(Sender: TObject);
begin
   try
   if UpperCase(servername) = 'SNUDH' then
        Caption := Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [운영모드]'
   else Caption := Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' - [테스트모드]';


//      if (s_UserId <> '2009073')  then
//      if (s_UserId <> '2015114')  then      //2015.07.16
      if (s_UserId <> '2015114') and (s_UserId <> '2016131') then     //2016.02.22
      begin
         N23.Visible := False;
      end
//      else if (s_UserId = '2009073') then
//      else if (s_UserId = '2015114') then    //2015.07.16
      else if (s_Userid = '2015114') or (s_Userid = '2016131') then       //2016.02.22
      begin
         N23.Visible := True;
      end;

   except
      on e: exception do
      begin
         showmessage(e.Message);
      end;
   end;
end;

procedure TGA0000S.N2Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9710S = nil then
      begin
         GA9710S := TGA9710S.create(Application);
         GA9710S.show
      end
      else
      begin
         GA9710S.WindowState := wsNormal;
         GA9710S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N4Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9100S = nil then
      begin
         GA9100S := TGA9100S.create(Application);
         GA9100S.show
      end
      else
      begin
         GA9100S.WindowState := wsNormal;
         GA9100S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.FormCreate(Sender: TObject);
var
   GAINI: TIniFile;
begin
   try
      Screen.Cursor := crHourGlass;

      st_Approval := TStringList.Create;
      GAINI       := TIniFile.Create('..\cfg\GA.INI');

      if not GaIni.SectionExists('APPROVAL') then
      begin
         GaIni.WriteString('APPROVAL', '사원', '');
         GaIni.WriteString('APPROVAL', '팀장', '');
         GaIni.WriteString('APPROVAL', '과장', '');
         GaIni.WriteString('APPROVAL', '병원장', '');

         st_Approval.Add('사원');
         st_Approval.Add('팀장');
         st_Approval.Add('과장');
         st_Approval.Add('병원장');
      end
      else
      begin
         GAINI.ReadSection('APPROVAL', st_Approval);
      end;

   finally
      GaIni.Free;
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N6Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA0300S = nil then
      begin
         GA0300S := TGA0300S.create(Application);
         GA0300S.show
      end
      else
      begin
         GA0300S.WindowState := wsNormal;
         GA0300S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N7Click(Sender: TObject);
begin
   Close;
end;

procedure TGA0000S.N8Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9202S = nil then
      begin
         GA9202S := TGA9202S.create(Application);
         GA9202S.show
      end
      else
      begin
         GA9202S.WindowState := wsNormal;
         GA9202S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N15Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5250S = nil then
      begin
         GA5250S := TGA5250S.create(Application);
         GA5250S.show
      end
      else
      begin
         GA5250S.WindowState := wsNormal;
         GA5250S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem47Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5100S = nil then
      begin
         GA5100S := TGA5100S.create(Application);
         GA5100S.show
      end
      else
      begin
         GA5100S.WindowState := wsNormal;
         GA5100S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N21Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA7700S = nil then
      begin
         GA7700S := TGA7700S.create(Application);
         GA7700S.show
      end
      else
      begin
         GA7700S.WindowState := wsNormal;
         GA7700S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end
end;

procedure TGA0000S.N23Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GB8030S = nil then
      begin
         GB8030S := TGB8030S.create(Application);
         GB8030S.show
      end
      else
      begin
         GB8030S.WindowState := wsNormal;
         GB8030S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end
end;

procedure TGA0000S.N24Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Show;
      GASPLHS.Refresh;
      if GA5101S = nil then
      begin
         GA5101S := TGA5101S.Create(Application);
         GA5101S.Show;
      end
      else
      begin
         GA5101S.WindowState := wsNormal;
         GA5101S.Show;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGA0000S.N26Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      // 신분증발급
      if GA0600S = nil then
      begin
         GA0600S := TGA0600S.create(Application);
         GA0600S.show
      end
      else
      begin
         GA0600S.WindowState := wsNormal;
         GA0600S.Show;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;


procedure TGA0000S.N29Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9700S = nil then
      begin
         GA9700S := TGA9700S.create(Application);
         GA9700S.show
      end
      else
      begin
         GA9700S.WindowState := wsNormal;
         GA9700S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.BitBtn1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5110S = nil then
      begin
         GA5110S := TGA5110S.create(Application);
         GA5110S.show
      end
      else
      begin
         GA5110S.WindowState := wsNormal;
         GA5110S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N31Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9700S = nil then
      begin
         GA9700S := TGA9700S.create(Application);
         GA9700S.show
      end
      else
      begin
         GA9700S.WindowState := wsNormal;
         GA9700S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.CAPS1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA5672S = nil then
      begin
         GA5672S := TGA5672S.create(Application);
         GA5672S.show
      end
      else
      begin
         GA5672S.WindowState := wsNormal;
         GA5672S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.CAPS2Click(Sender: TObject);
begin

    try
      Screen.Cursor := crHourGlass;

      if GAENTERADMT = nil then
      begin
         GAENTERADMT := TGAENTERADMT.create(Application);
         GAENTERADMT.show
      end
      else
      begin
         GAENTERADMT.WindowState := wsNormal;
         GAENTERADMT.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA0000S.N30Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9991S = nil then
      begin
         GA9991S := TGA9991S.create(Application);
         GA9991S.show
      end
      else
      begin
         GA9991S.WindowState := wsNormal;
         GA9991S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

end.

