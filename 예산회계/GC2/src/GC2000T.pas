unit GC2000T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   myDialogs,
   Menus,
   StdCtrls,
   ComCtrls,
   ToolWin,
   ExtCtrls,
   Buttons,
   ImgList,
   IdBaseComponent,
   IdComponent,
   IdTCPConnection,
   IdTCPClient,
   IdFTP,
   VerCheckTimer;

type
   TGC2000S = class(TForm)
      MainMenu1: TMainMenu;
      GC2_SLIP: TMenuItem;
      mb_Close: TMenuItem;
      N2: TMenuItem;
      GC2_8400: TMenuItem;
      GC2_8500: TMenuItem;
      MM2_8300: TMenuItem;
      MM2_8100: TMenuItem;
      GC2_8600: TMenuItem;
      MM2_9003: TMenuItem;
      GC2_BASIC: TMenuItem;
      MM2_8900: TMenuItem;
      Window1: TMenuItem;
      m_CloseAll: TMenuItem;
      MM2_9000: TMenuItem;
      MM2_REPORTS: TMenuItem;
      MM2_9100: TMenuItem;
      MM2_9200: TMenuItem;
      Label1: TLabel;
      Label2: TLabel;
      GC2_1520: TMenuItem;
      sb_main: TStatusBar;
      CoolBar_Manager: TCoolBar;
      sp_GC5220: TSpeedButton;
      sp_GC5101: TSpeedButton;
      sp_Exit: TSpeedButton;
      sp_GC5220_4: TSpeedButton;
      sp_GC5220_5: TSpeedButton;
      sb_GC5120: TSpeedButton;
      sp_Close: TSpeedButton;
      ToolBar1: TToolBar;
      sp_GC5100: TSpeedButton;
      URLs: TComboBox;
      SpeedButton1: TSpeedButton;
      N4: TMenuItem;
      ImageList1: TImageList;
      lbl_EnvCaption: TLabel;
    Vsesion0811041: TMenuItem;
    Vsrsion0905081: TMenuItem;
      procedure FormCreate(Sender: TObject);
      procedure mb_CloseClick(Sender: TObject);
      procedure MM2_8100Click(Sender: TObject);
      procedure MM2_8300Click(Sender: TObject);
      procedure GC2_8400Click(Sender: TObject);
      procedure GC2_8500Click(Sender: TObject);
      procedure GC2_8600Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure MM2_9003Click(Sender: TObject);
      procedure MM2_8900Click(Sender: TObject);
      procedure m_CloseAllClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure MM2_9000Click(Sender: TObject);
      procedure MM2_9100Click(Sender: TObject);
      procedure MM2_9200Click(Sender: TObject);
      procedure GC2_1520Click(Sender: TObject);
      procedure sp_ExitClick(Sender: TObject);
      procedure sp_CloseClick(Sender: TObject);
      procedure N4Click(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure VerCheckTimerTimer(Sender: TObject);
   private
   public
      { Public declarations }
   end;

var
   GC2000S: TGC2000S;

implementation

uses
   mUtils,
   GCCommon,
   GCCMNDMT,
   GC8100T,
   GC8200T,
   GC8300T,
   GC8400T,
   GC8500T,
   GC8600T,
   GC8900T,
   GC9000T,
   GC9003T,
   GC9100T,
   GC9200T,
   GC1520T,
   myQRPrev,
   uBoard,
   GC8100T2,
   uAppEvents;

{$R *.DFM}

// 화면이 뜰때

procedure TGC2000S.FormCreate(Sender: TObject);
var
   i: Integer;
   myAppEvent: TMyAppEvents;
begin
   try
      sb_main.Panels.Items[1].Text := 'Login ' + s_UserNM + ' 【' + s_UserID + '】' + s_Dept_Nm + '(' + s_DEPT_CD + ')';
      sb_main.Panels.Items[3].Text := 'LastUpdate:' + DateTimeToStr(FileDateToDateTime(FileAge(ParamStr(0))));
   except
   end;

   myAppEvent := TMyAppEvents.Create;
   try
      myAppEvent.Init;
   finally
      FreeAndNil(myAppEvent);
   end;

   try
      // 사용자 정의 미리보기화면 사용
      // 처리 안하면 기본미리보기 실행..
      RegisterMyQRPreview;
   except
   end;

  // if SameText(LowerCase(GCCmnDMS.ADOConnection1.DefaultDatabase), 'jmis') then
  if (servername = 'SNUDH') then 
   begin
      lbl_EnvCaption.Caption := '시스템 운영 환경입니다' + #13 + 'DataBase Name is ' + GCCmnDMS.ADOConnection1.DefaultDatabase;
      lbl_EnvCaption.Font.Color := clGreen;
   end
   else
   begin
      lbl_EnvCaption.Caption := '개발및 테스트 환경입니다' + #13 + 'DataBase Name is ' + GCCmnDMS.ADOConnection1.DefaultDatabase;
      lbl_EnvCaption.Font.Color := clRed;
   end;

   if (s_DEPT_CD <> gsAC) then
   begin
      GC2_8400.Visible := False;  // 경과수익비용
      GC2_8500.Visible := False;  // 리스상환내역
      GC2_8600.Visible := False;  // 차입금상환내역
      //    Panel1.Visible   := False;
   end;

   GC2_1520.Visible := GetAuthority_M(Copy(Trim(Application.ExeName), 1, Pos('.',Trim(Application.ExeName))-1), s_USERID);

   // 인사과와 총무과의 직원들에게만 권한을 준다.
{
   for i := 0 to 7 do
   begin
      if (s_USERID = gsPAY_AUTH[i]) then
      begin
         GC2_1520.Visible := True;
         Exit;
      end;
   end;
}

end;

// 종료

procedure TGC2000S.mb_CloseClick(Sender: TObject);
begin
   Close;
end;

// 지출결의관리

procedure TGC2000S.MM2_8100Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8100S), TGC8100S, MM2_8100);
end;

// 수입결의관리

procedure TGC2000S.MM2_8300Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8300S), TGC8300S, MM2_8300);
end;

// 경과수익비용

procedure TGC2000S.GC2_8400Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8400S), TGC8400S, Sender);
end;

// 리스청구내역

procedure TGC2000S.GC2_8500Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8500S), TGC8500S, Sender);
end;

// 차입금청구내역

procedure TGC2000S.GC2_8600Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8600S), TGC8600S, Sender);
end;

procedure TGC2000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC2000S.MM2_9003Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC9003S), TGC9003S, MM2_9003);
end;

procedure TGC2000S.MM2_8900Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8900S), TGC8900S, MM2_8900);
end;

procedure TGC2000S.m_CloseAllClick(Sender: TObject);
var
   j: Integer;
begin
   with GC2000S do
   begin
      for j := MDIChildCount - 1 downto 0 do
         MDIChildren[j].Close;
   end;
end;

procedure TGC2000S.FormShow(Sender: TObject);
var
   //  DefaultLCID: LCID;
   sSerDateTime: string;
begin
//   LoadUpdateCheckInfo(VerCheckTimer);

   Self.Top := 0;
   Self.Left := 0;
   sSerDateTime := GetSysDate; // 서버의 현재일시을 변수에 Set
   SetPCSystemTime(StrToDateTime(sSerDateTime)); // Client PC의 날짜를 서버의 날짜로 Setting
   GetSysDateVar; // 날짜변수설정.
   //SetDateTimeFormat; // 2001-11-08삭제취소날짜형식변경  YYYY-MM-DD
end;

procedure TGC2000S.MM2_9000Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC9000S), TGC9000S, MM2_9000);
end;

procedure TGC2000S.MM2_9100Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC9100S), TGC9100S, MM2_9100);
end;

procedure TGC2000S.MM2_9200Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC9200S), TGC9200S, Sender);
end;

procedure TGC2000S.GC2_1520Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1520S), TGC1520S, Sender);
end;

procedure TGC2000S.sp_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC2000S.sp_CloseClick(Sender: TObject);
begin
   if Assigned(ActiveMDIChild) then
      ActiveMDIChild.Close;
end;

procedure TGC2000S.N4Click(Sender: TObject);
begin
   if Assigned(frmBoard) then
      frmBoard.Close
   else
      CreateChildForm(TForm(frmBoard), TfrmBoard, Sender);
end;

procedure TGC2000S.SpeedButton1Click(Sender: TObject);
begin
   self.N4.Click;
end;

procedure TGC2000S.VerCheckTimerTimer(Sender: TObject);
begin
   Refresh;
end;

end.

