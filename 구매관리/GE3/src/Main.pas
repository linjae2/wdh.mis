unit Main;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Variants,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   Menus,
   StdCtrls,
   NumEdit,
   QRPrntr, ImgList, ComCtrls, ExtCtrls, VerCheckTimer;

type
   TGMAIN = class(TForm)
      MainMenu2: TMainMenu;
      file2: TMenuItem;
      X2: TMenuItem;
      N231: TMenuItem;
      N315: TMenuItem;
      N319: TMenuItem;
      N321: TMenuItem;
      N320: TMenuItem;
      N332: TMenuItem;
      N261: TMenuItem;
      N392: TMenuItem;
      N7: TMenuItem;
      StatusBar1: TStatusBar;
      ImageList1: TImageList;
    lbl_EnvCaption: TLabel;
      procedure N315Click(Sender: TObject);
      procedure N319Click(Sender: TObject);
      procedure N321Click(Sender: TObject);
      procedure N320Click(Sender: TObject);
      procedure N332Click(Sender: TObject);
      procedure X2Click(Sender: TObject);
      procedure N392Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCreate(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure N7Click(Sender: TObject);
      procedure VerCheckTimer1Timer(Sender: TObject);
      procedure VerCheckTimerTimer(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GMAIN: TGMAIN;

implementation

uses GE2107T0,
   GE2105T0,
   GE2104T0,
   GE2103T0,
   GE3306T0,
   GE8102T0,
   DBT0,
   DBT1,
   GE8206T0,
   GeFunc,
   GeCommon,
   myQRPrev;

{$R *.dfm}

procedure TGMAIN.N315Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE2107S0), TGE2107S0, Sender);
end;

procedure TGMAIN.N319Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE2105S0), TGE2105S0, Sender);
end;

procedure TGMAIN.N321Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE2104S0), TGE2104S0, Sender);
end;

procedure TGMAIN.N320Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE2103S0), TGE2103S0, Sender)
end;

procedure TGMAIN.N332Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE3306S0), TGE3306S0, Sender)
end;

procedure TGMAIN.X2Click(Sender: TObject);
begin
   close;
end;

procedure TGMAIN.N392Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE8102S0), TGE8102S0, Sender);
end;

procedure TGMAIN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := Cafree;
end;

procedure TGMAIN.FormCreate(Sender: TObject);
var
   KeyState: TKeyBoardState;
begin
   try
      // 사용자 정의 미리보기화면 사용
      // 처리 안하면 기본미리보기 실행..
      RegisterMyQRPreview;
      //RegisterMyQRPreview(@QRCompositeReport1);
   except
   end;

   // myQRPrev로 대체함.
   // RegisterPreviewClass(TQRQRPPreviewInterface);

   GetKeyBoardState(KeyState);
   if (KeyState[vk_Capital] = 0) then
   begin
      KeyState[vk_Capital] := 1;
      SetKeyBoardState(KeyState);
   end;

   //   s_UserId   := ParamStr(1); // DM1에 선언됨
   //  s_PassWord := ParamStr(2); // DM1에 선언됨
   //  s_UserId   := '02245'; // DM1에 선언됨
   //  s_PassWord := '3832'; // DM1에 선언됨
   //  showmessage(GetDept(S_UserId));

   { if GetDept(S_UserId) = 'PHM' then
      N20.Visible := True
    else
      N20.Visible := True

    }

   StatusBar1.Panels.Items[2].Text := 'LastUpdate:' + DateTimeToStr(FileDateToDateTime(FileAge(ParamStr(0))));

end;

procedure TGMAIN.FormDestroy(Sender: TObject);
begin
   Close;
end;

procedure TGMAIN.FormShow(Sender: TObject);
begin
//   LoadUpdateCheckInfo(VerCheckTimer);
   if DataBaseString_Returnn_Value = 'jmis' then
   //if SameText(LowerCase(DM0.ADOConnection1.DefaultDatabase), 'jmis') then
   begin
      self.Caption := self.Caption + ' [운영모드]';
      lbl_EnvCaption.Caption := '시스템 운영 환경입니다' + #13 + 'DataBase Name is ' + DM0.ADOConnection1.DefaultDatabase;
      lbl_EnvCaption.Font.Color := clGreen;
   end
   else
   begin
      self.Caption := self.Caption + ' [테스트모드]';
      lbl_EnvCaption.Caption := '개발및 테스트 환경입니다' + #13 + 'DataBase Name is ' + DM0.ADOConnection1.DefaultDatabase;
      lbl_EnvCaption.Font.Color := clRed;
   end;
end;

procedure TGMAIN.N7Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE8206S0), TGE8206S0, Sender);
end;

procedure TGMAIN.VerCheckTimer1Timer(Sender: TObject);
begin
   Refresh;
end;

procedure TGMAIN.VerCheckTimerTimer(Sender: TObject);
begin
   Refresh;
end;

end.

