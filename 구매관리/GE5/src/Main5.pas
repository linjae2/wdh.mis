unit Main5;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   ImgList,
   Menus,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   QRPrntr,
   VerCheckTimer;

type
   TGMAIN5 = class(TForm)
      StatusBar1: TStatusBar;
      MainMenu2: TMainMenu;
      N8: TMenuItem;
      SET2: TMenuItem;
      N30: TMenuItem;
      N31: TMenuItem;
      N466: TMenuItem;
      N2: TMenuItem;
      N1: TMenuItem;
      N3: TMenuItem;
      N4: TMenuItem;
      N5: TMenuItem;
      N6: TMenuItem;
      N7: TMenuItem;
      N9: TMenuItem;
      N10: TMenuItem;
      N11: TMenuItem;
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
      N26: TMenuItem;
      OCS1: TMenuItem;
      Window1: TMenuItem;
      N12: TMenuItem;
      N27: TMenuItem;
      N28: TMenuItem;
      N29: TMenuItem;
      N32: TMenuItem;
      N33: TMenuItem;
      Label1: TLabel;
      Label2: TLabel;
      N34: TMenuItem;
      menuExe: TMenuItem;
      N35: TMenuItem;
      N25: TMenuItem;
      N46: TMenuItem;
      ImageList1: TImageList;
    lbl_EnvCaption: TLabel;
    Version0904281: TMenuItem;
    Version0904282: TMenuItem;
    N36: TMenuItem;
      procedure FormCreate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure N2Click(Sender: TObject);
      procedure SET2Click(Sender: TObject);
      procedure N31Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure N3Click(Sender: TObject);
      procedure N5Click(Sender: TObject);
      procedure N7Click(Sender: TObject);
      procedure N9Click(Sender: TObject);
      procedure N10Click(Sender: TObject);
      procedure N11Click(Sender: TObject);
      procedure N13Click(Sender: TObject);
      procedure N26Click(Sender: TObject);
      procedure N24Click(Sender: TObject);
      procedure N18Click(Sender: TObject);
      procedure N15Click(Sender: TObject);
      procedure N20Click(Sender: TObject);
      procedure N22Click(Sender: TObject);
      procedure N21Click(Sender: TObject);
      procedure N12Click(Sender: TObject);
      procedure N27Click(Sender: TObject);
      procedure N28Click(Sender: TObject);
      procedure N29Click(Sender: TObject);
      procedure N32Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure N34Click(Sender: TObject);
      procedure menuExeClick(Sender: TObject);
      procedure N35Click(Sender: TObject);
      procedure N6Click(Sender: TObject);
      procedure N46Click(Sender: TObject);
      procedure N25Click(Sender: TObject);
      procedure VerCheckTimerTimer(Sender: TObject);
    procedure N36Click(Sender: TObject);
   private
      { Private declarations }
      pMsgTitle: PChar;
   public
      { Public declarations }
   end;

var
   GMAIN5: TGMAIN5;

implementation

uses
   GEFunc,
   GE1105T0,
   GE8104T0,
   GE1101T0,
   GE8206T0,
   GE1103T0,
   GE5102T0,
   GE5205T0,
   GE5104T1,
   GE5702T0,
   GE5201T1,
   GE5203T0,
   GE5301T0,
   GE5302T0,
   GE4415T0,
   GE5402T1,
   GE5403T0,
   DBT0,
   DBT1,
   GE5105T1,
   GE5102T1,
   GE1101T1,
   GE8301T0,
   GECommon,
   uBoard,
   myQRPrev, GE1105T1;

{$R *.DFM}

procedure TGMAIN5.FormCreate(Sender: TObject);
var
   KeyState: TKeyboardState;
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

   GetKeyboardState(KeyState);
   if (KeyState[vk_Capital] = 0) then
   begin
      KeyState[vk_Capital] := 1;
      SetKeyboardState(KeyState);
   end;

 // N36.Visible := true;//servername <> 'SNUDH';
end;

procedure TGMAIN5.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGMAIN5.N2Click(Sender: TObject);
begin // 물품청구관리
   CreateChildForm(TForm(GE1101S1), TGE1101S1, Sender);
end;

procedure TGMAIN5.N3Click(Sender: TObject);
begin // 물품청구조회
   CreateChildForm(TForm(GE1103S0), TGE1103S0, Sender);
end;

procedure TGMAIN5.SET2Click(Sender: TObject);
begin // 청구SET관리
   CreateChildForm(TForm(GE1105S0), TGE1105S0, Sender);
end;

procedure TGMAIN5.N36Click(Sender: TObject);
begin
  CreateChildForm(TForm(GE1105S1), TGE1105S1, Sender);
end;

procedure TGMAIN5.N31Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE8104S0), TGE8104S0, Sender);
end;

procedure TGMAIN5.N1Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE8206S0), TGE8206S0, Sender);
end;

procedure TGMAIN5.N5Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5201S1), TGE5201S1, Sender);
end;

procedure TGMAIN5.N7Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5102S0), TGE5102S0, Sender);
end;

procedure TGMAIN5.N9Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5205S0), TGE5205S0, Sender);
end;

procedure TGMAIN5.N10Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5104S1), TGE5104S1, Sender);
end;

procedure TGMAIN5.N11Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5702S0), TGE5702S0, Sender);
end;

procedure TGMAIN5.N13Click(Sender: TObject);
begin
   if (GE5203S0 = nil) then
   begin //임상 시험 입고관리
      if Show5203(0, Self) then
   end
   else
      BringToFrontWindow(GE5203S0);
end;

procedure TGMAIN5.N26Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5301S0), TGE5301S0, Sender);
end;

procedure TGMAIN5.N24Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5302S0), TGE5302S0, Sender);
end;

procedure TGMAIN5.N18Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE4415S0), TGE4415S0, Sender);
end;

procedure TGMAIN5.N15Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5402S1), TGE5402S1, Sender);
   with GE5402S1 do
   begin
      if Sender = N15 then
         pgeTab.ActivePage := TabSheet3 //입고내역
      else if Sender = N16 then
         pgeTab.ActivePage := TabSheet1 //재고현황
      else
         pgeTab.ActivePage := TabSheet2; //입출고 현황

      pgeTabChange(sender);
   end;
end;

procedure TGMAIN5.N20Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5402S1), TGE5402S1, Sender);
   with GE5402S1 do
   begin
      pgeTab.ActivePage := TabSheet1; //재고현황
      pgeTabChange(sender);
   end;
end;

procedure TGMAIN5.N22Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5403S0), TGE5403S0, Sender);

end;

procedure TGMAIN5.N21Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5402S1), TGE5402S1, Sender);
   with GE5402S1 do
   begin
      pgeTab.ActivePage := TabSheet2; //입출고 현황
      pgeTabChange(sender);
   end;
end;

procedure TGMAIN5.N12Click(Sender: TObject);
begin
   Cascade;
end;

procedure TGMAIN5.N27Click(Sender: TObject);
begin
   TileMode := tbVertical;
   Tile;
end;

procedure TGMAIN5.N28Click(Sender: TObject);
begin
   TileMode := tbHorizontal;
   Tile;
end;

procedure TGMAIN5.N29Click(Sender: TObject);
begin
   ArrangeIcons;
end;

procedure TGMAIN5.N32Click(Sender: TObject);
var
   i: Integer;
begin
   with GMAIN5 do
   begin
      for i := MDIChildCount - 1 downto 0 do
         MDIChildren[i].Close;
   end;
end;

procedure TGMAIN5.FormShow(Sender: TObject);
begin

  if (servername = 'SNUDH') then begin
    self.Caption := self.Caption + ' [운영모드]';
    lbl_EnvCaption.Caption := '시스템 운영 환경입니다' + #13 + 'DataBase Name is ' + DM0.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clGreen;
  end
  else begin
    self.Caption := self.Caption + ' [테스트모드]';
    lbl_EnvCaption.Caption := '개발및 테스트 환경입니다' + #13 + 'DataBase Name is ' + DM0.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clRed;
  end;

  SetUseExecute(s_UserId, menuExe);
end;

procedure TGMAIN5.N34Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE8206S0), TGE8206S0, Sender);

end;

procedure TGMAIN5.menuExeClick(Sender: TObject);
begin
   if TMenuItem(Sender).Name = 'menuExe' then
      Exit;
   moveApplication(TMenuItem(Sender).Name);
end;

procedure TGMAIN5.N35Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE8301S0), TGE8301S0, Sender);
end;

procedure TGMAIN5.N6Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE5105S1), TGE5105S1, Sender);
end;

procedure TGMAIN5.N46Click(Sender: TObject);
begin
   Close;
end;

procedure TGMAIN5.N25Click(Sender: TObject);
begin
   CreateChildForm(TForm(frmBoard), TfrmBoard, Sender);
end;

procedure TGMAIN5.VerCheckTimerTimer(Sender: TObject);
begin
   refresh;
end;

end.

