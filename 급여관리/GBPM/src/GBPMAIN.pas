unit GBPMAIN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus;

type
  TGBPM = class(TForm)
    MainMenu1: TMainMenu;
    N1: TMenuItem;
    N2: TMenuItem;
    N3: TMenuItem;
    N4: TMenuItem;
    N5: TMenuItem;
    N6: TMenuItem;
    procedure N4Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GBPM: TGBPM;

implementation

uses GASPLHT, GB5200T, mutils, GBDMT, GBP000T;

{$R *.dfm}

procedure TGBPM.N4Click(Sender: TObject);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Show;
    GASPLHS.Refresh;
 if GB5200S = nil then
  begin
    GB5200S := TGB5200S.Create(Application);
    GB5200S.Show;
  end
  else
  begin
    GB5200S.WindowState := wsNormal;
    GB5200S.Show;
  end;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;

procedure TGBPM.N6Click(Sender: TObject);
begin
  Close;
end;

procedure TGBPM.FormShow(Sender: TObject);
begin
  if DataBaseString_Returnn_Value = 'mis' then
    GBPM.Caption := GBPM.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '>__운영 접속]'
  else
    GBPM.Caption := GBPM.Caption + ' [' + GetUserIP + ' 사용자 : <' + s_Userid + '>__테스트 접속]';

end;

procedure TGBPM.N3Click(Sender: TObject);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Show;
    GASPLHS.Refresh;
 if GBP000S = nil then
  begin
    GBP000S := TGBP000S.Create(Application);
    GBP000S.Show;
  end
  else
  begin
    GBP000S.WindowState := wsNormal;
    GBP000S.Show;
  end;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;


end.
