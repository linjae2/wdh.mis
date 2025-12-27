unit GC5000T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   myDialogs,
   Menus,
   ToolWin,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   ImgList,
   DBGrids{,
   VerCheckTimer};

type
   TGC5000S = class(TForm)
      MainMenu1: TMainMenu;
      N27: TMenuItem;
      GC5100: TMenuItem;
      GC5110: TMenuItem;
      GC5220: TMenuItem;
      N50: TMenuItem;
      GC5300: TMenuItem;
      GC5310: TMenuItem;
      GC5320: TMenuItem;
      GC5330: TMenuItem;
      m_Window: TMenuItem;
      m_Cascade: TMenuItem;
      m_vetical: TMenuItem;
      m_Horizontal: TMenuItem;
      m_ArrangeIcons: TMenuItem;
      N2: TMenuItem;
      m_closeall: TMenuItem;
      GC5220_2: TMenuItem;
      GC5101: TMenuItem;
      GC52: TMenuItem;
      N4: TMenuItem;
      GC5200: TMenuItem;
      GC5210: TMenuItem;
      GC5340: TMenuItem;
      CoolBar_Manager: TCoolBar;
      sp_GC5300: TSpeedButton;
      sp_GC5220_2: TSpeedButton;
      sp_GC5220: TSpeedButton;
      ToolBar1: TToolBar;
      sp_GC5100: TSpeedButton;
      ToolBar2: TToolBar;
      ToolButton6: TToolButton;
      ToolButton5: TToolButton;
      ToolButton7: TToolButton;
      ToolButton8: TToolButton;
      URLs: TComboBox;
      sp_GC5101: TSpeedButton;
      sp_Exit: TSpeedButton;
      GC5220_4: TMenuItem;
      GC5240: TMenuItem;
      sp_GC5220_4: TSpeedButton;
      GC5220_5: TMenuItem;
      sp_GC5220_5: TSpeedButton;
      GC5120: TMenuItem;
      sb_GC5120: TSpeedButton;
      GC5310_2: TMenuItem;
      GC5350: TMenuItem;
      GC5910: TMenuItem;
      GC5211: TMenuItem;
      N7: TMenuItem;
      N9: TMenuItem;
      m_Exit: TMenuItem;
      N11: TMenuItem;
      N12: TMenuItem;
      N13: TMenuItem;
      N14: TMenuItem;
      N15: TMenuItem;
      GC5250: TMenuItem;
      sb_main: TStatusBar;
      sp_Close: TSpeedButton;
      GC5220_7: TMenuItem;
      GC1280: TMenuItem;
      N3: TMenuItem;
      N1: TMenuItem;
      SpeedButton1: TSpeedButton;
      ImageList1: TImageList;
      lbl_EnvCaption: TLabel;
    Version0811041: TMenuItem;
    Version0812091: TMenuItem;
      procedure N30Click(Sender: TObject);
      procedure N31Click(Sender: TObject);
      procedure N98Click(Sender: TObject);
      procedure GC5100Click(Sender: TObject);
      procedure GC5110Click(Sender: TObject);
      procedure GC5220Click(Sender: TObject);
      procedure GC5300Click(Sender: TObject);
      procedure GC5310Click(Sender: TObject);
      procedure GC5320Click(Sender: TObject);
      procedure GC5330Click(Sender: TObject);
      procedure m_CascadeClick(Sender: TObject);
      procedure m_veticalClick(Sender: TObject);
      procedure m_HorizontalClick(Sender: TObject);
      procedure m_ArrangeIconsClick(Sender: TObject);
      procedure m_closeallClick(Sender: TObject);
      procedure m_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure GC5220_2Click(Sender: TObject);
      procedure GC5101Click(Sender: TObject);
      procedure GC5200Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure GC5340Click(Sender: TObject);
      procedure GC5240Click(Sender: TObject);
      procedure GC5220_4Click(Sender: TObject);
      procedure GC5220_5Click(Sender: TObject);
      procedure GC5210Click(Sender: TObject);
      procedure GC5120Click(Sender: TObject);
      procedure GC5310_2Click(Sender: TObject);
      procedure GC5350Click(Sender: TObject);
      procedure GC5910Click(Sender: TObject);
      procedure GC5211Click(Sender: TObject);
      procedure GC1280Click(Sender: TObject);
      procedure N7Click(Sender: TObject);
      procedure m_ExitClick(Sender: TObject);
      procedure GC5250Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure sp_CloseClick(Sender: TObject);
      procedure GC5220_7Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure VerCheckTimerTimer(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC5000S: TGC5000S;

implementation

uses
   GCCommon,
   GCCmnDMT,
   mUtils,
   GC5100T,
   GC5020T,
   GC5030T,
   GC5110T,
   GC5340T,
   GC5310T2,
   GC5220T,
   GC5220T2,
   GC5300T,
   GC5310T,
   GC5200T,
   GC5210T,
   GC5120T,
   GC1280T,
   GC5211T,
   GC5320T,
   GC5240T,
   GC5330T,
   GC5101T,
   GC5910T,
   GC5220T4,
   GC5350T,
   GC5220T5,
   GC5010T,
   GC5250T,
   GC9000T,
   myQRPrev,
   GC5220T7,
   uBoard,
   uAppEvents;

{$R *.DFM}

procedure TGC5000S.N30Click(Sender: TObject);
begin
   //  GC5200S.Visible := True;
   //  GC5200S.WindowState := wsNormal;
   //  GC5200S.BringToFront;
end;

procedure TGC5000S.N31Click(Sender: TObject);
begin
   //  GC5210S.Visible := True;
   //  GC5210S.WindowState := wsNormal;
   //  GC5210S.BringToFront;
end;

procedure TGC5000S.N98Click(Sender: TObject);
begin
   Close;
end;

procedure TGC5000S.GC5100Click(Sender: TObject);
begin
  //연간예산요구
  CreateChildForm(TForm(GC5100S), TGC5100S, GC5100);
end;

procedure TGC5000S.GC5110Click(Sender: TObject);
begin
  //분기예산배정
  CreateChildForm(TForm(GC5110S), TGC5110S, GC5110);
end;

procedure TGC5000S.GC5220Click(Sender: TObject);
begin
   //예산합의처리-직접입력화면
   CreateChildForm(TForm(GC5220S), TGC5220S, GC5220);
end;

procedure TGC5000S.GC5300Click(Sender: TObject);
begin
   //의료기기예산신청
   CreateChildForm(TForm(GC5300S), TGC5300S, GC5300);
end;

procedure TGC5000S.GC5310Click(Sender: TObject);
begin
   //의료기기예산신청내역조회
   CreateChildForm(TForm(GC5310S), TGC5310S, GC5310);
end;

procedure TGC5000S.GC5320Click(Sender: TObject);
begin
   //장비도입진행현황조회
   CreateChildForm(TForm(GC5320S), TGC5320S, GC5320);
end;

procedure TGC5000S.GC5330Click(Sender: TObject);
begin
   //장비보유현황조회
   CreateChildForm(TForm(GC5330S), TGC5330S, GC5330);
end;

procedure TGC5000S.m_CascadeClick(Sender: TObject);
begin
   Cascade;
end;

procedure TGC5000S.m_veticalClick(Sender: TObject);
begin
  TileMode := tbVertical;
  Tile;
end;

procedure TGC5000S.m_HorizontalClick(Sender: TObject);
begin
  TileMode := tbHorizontal;
  Tile;
end;

procedure TGC5000S.m_ArrangeIconsClick(Sender: TObject);
begin
   ArrangeIcons;
end;

procedure TGC5000S.m_closeallClick(Sender: TObject);
var
   i: Integer;
begin
   with GC5000S do
   begin
      for i := MDIChildCount - 1 downto 0 do
         MDIChildren[i].Close;
   end;
end;

procedure TGC5000S.m_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGC5000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGC5000S.GC5220_2Click(Sender: TObject);
begin
   //합의처리-결의서(비용예산)
   CreateChildForm(TForm(GC5220S2), TGC5220S2, GC5220_2);
end;

procedure TGC5000S.GC5101Click(Sender: TObject);
begin
   //각종 보고서 관리
   CreateChildForm(TForm(GC5101S), TGC5101S, GC5101);
end;

procedure TGC5000S.GC5200Click(Sender: TObject);
begin
   //추가예산 요구 확인배정
   CreateChildForm(TForm(GC5200S), TGC5200S, Sender);
end;

procedure TGC5000S.FormShow(Sender: TObject);
var
  sSerDateTime: string;
begin
  //   LoadUpdateCheckInfo(VerCheckTimer);
  N1.Visible := SameText(gUserID, gsAdmin);

  {서버명 보여주기}
  //  System.Close(ATextFile);
  Self.Top := 0;
  Self.Left := 0;
  sSerDateTime := GetSysDate;                    //서버의 현재일시을 변수에 Set
  SetPCSystemTime(StrToDateTime(sSerDateTime));  //Client PC의 날짜를 서버의 날짜로 Setting
  SetDateTimeFormat;

  // 의공등급 및 검토여부 설정은 기획예산과와 의공부서 외에는 안보임
  GC5340.Visible := ((gUserDept = gsPL) or (gUserDept = gsBE) or (gUserID = '2017147'));

  if (gUserID = '2017147') or (gUserDept = gsPL) then Exit;

  {
    // 의료기기 예산신청화면은 당해년도 8월 ~ 9월말이전만 사용부서에서 사용가능
    if ((StrToDate(Copy(sSerDateTime,1,10))) > (StrToDate(Copy(sSerDateTime, 1, 4) + '-09-30'))) or
    ((StrToDate(Copy(sSerDateTime,1,10))) < (StrToDate(Copy(sSerDateTime, 1, 4) + '-08-01'))) then
    begin
    GC5100.Enabled := False;
    GC5300.Enabled := False;
    sp_GC5300.Visible := False;
    end;
    }
    {
    // 의료기기 예산신청화면은 당해년도 8월 ~ 9월말이전만 사용부서에서 사용가능
    if (StrToDate(gSysDate_1) > StrToDate(Copy(gSysDate_1, 1, 4) + '-09-30')) and
    (StrToDate(gSysDate_1) < StrToDate(Copy(gSysDate_1, 1, 4) + '-08-01')) then
    begin
    GC5300.Enabled := False;
    sp_GC5300.Visible := False;
    end;
  }

  (* 예산합의 메뉴: 기획예산과에서만 보임
     예산관리 메뉴 Caption 사용부서용으로 설정 *)
  GC5100.Caption    := '연간기본예산 요구';
  GC5210.Visible    := False;                       //예산전용관리
  GC5200.Visible    := False;                       //추가예산 요구
  GC5310_2.Visible  := False;                       //의료기기 환율설정
  GC5350.Visible    := False;                       //의료기기예산합의
  GC5910.Visible    := False;                       //추정재무제표 출력
  GC5250.Visible    := True;                        //계정기간별 결의서조회
  GC5200.Visible    := True;                        //추경예산
  GC5210.Visible    := False;
  GC5211.Visible    := False;
  N12.Visible       := False;
  N7.Visible        := False;
  GC5910.Visible    := False;

  GC5220.Visible    := False;                       //예산합의-직접입력
  GC5220_2.Visible  := False;                       //예산합의-결의서합의(비용)
  GC5220_4.Visible  := False;                       //예산합의-구매요구서(수익/비용/자본)
  GC5220_7.Visible  := False;                       //예산합의-단가계약 구매요구서


  GC5910.Visible    := False;                       //추정재무제표

  sp_GC5220.Visible    := False;                    //예산합의-직접입력
  sp_GC5220_2.Visible  := False;                    //예산합의-결의서합의(비용)
  sp_GC5220_4.Visible  := False;                    //예산합의-구매요구서(수익/비용/자본)
end;

procedure TGC5000S.GC5340Click(Sender: TObject);
begin
  //의공등급/검토여부 설정
  CreateChildForm(TForm(GC5340S), TGC5340S, Sender);
end;

procedure TGC5000S.GC5240Click(Sender: TObject);
begin
  //예산합의내역 - 전체
  CreateChildForm(TForm(GC5240S), TGC5240S, Sender);
end;

procedure TGC5000S.GC5220_4Click(Sender: TObject);
begin
  //합의처리-구매요구서(수익/비용/자본예산)
  CreateChildForm(TForm(GC5220S4), TGC5220S4, GC5220_4);
end;

procedure TGC5000S.GC5220_5Click(Sender: TObject);
begin
  //예산집행내역
  CreateChildForm(TForm(GC5220S5), TGC5220S5, GC5220_5);
end;

procedure TGC5000S.GC5210Click(Sender: TObject);
begin
  //예산전용관리
  CreateChildForm(TForm(GC5210S), TGC5210S, Sender);
end;

procedure TGC5000S.GC5120Click(Sender: TObject);
begin
  //계정별 예산현황
  CreateChildForm(TForm(GC5120S), TGC5120S, GC5120);
end;

procedure TGC5000S.GC5310_2Click(Sender: TObject);
begin
  //의료기기환율적용
  CreateChildForm(TForm(GC5310S2), TGC5310S2, Sender);
end;

procedure TGC5000S.GC5350Click(Sender: TObject);
begin
  //의료기기예산합의
  CreateChildForm(TForm(GC5350S), TGC5350S, Sender);
end;

procedure TGC5000S.GC5910Click(Sender: TObject);
begin
  //추정재무제표 조회
  CreateChildForm(TForm(GC5910S), TGC5910S, Sender);
end;

procedure TGC5000S.GC5211Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC5211S), TGC5211S, Sender);
end;

procedure TGC5000S.GC1280Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1280S), TGC1280S, Sender);
end;

procedure TGC5000S.N7Click(Sender: TObject);
begin
  //  CreateChildForm(TForm(GC5030S),TGC5030S, Sender );
  // 예산관련 항목에 대한 수정권한을 사용하기위하여 회계쪽 모듈 링크함.
  CreateChildForm(TForm(GC9000S), TGC9000S, Sender);
end;

procedure TGC5000S.m_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGC5000S.GC5250Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC5250S), TGC5250S, Sender);
end;

procedure TGC5000S.FormCreate(Sender: TObject);
var
  myAppEvent: TMyAppEvents;
begin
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

  //if SameText(LowerCase(GCCmnDMS.ADOConnection1.DefaultDatabase), 'jmis') then
  if (servername = 'SNUDH') then begin
    lbl_EnvCaption.Caption := '시스템 운영 환경입니다' + #13 + 'DataBase Name is ' + GCCmnDMS.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clGreen;
  end else
  begin
    lbl_EnvCaption.Caption := '개발및 테스트 환경입니다' + #13 + 'DataBase Name is ' + GCCmnDMS.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clRed;
  end;

  // 기획경영팀만 예산전용관련 메뉴 사용가능하도록한다.
  GC5210.Enabled := (s_Dept_CD = gsPL) OR (s_Dept_CD = gsAC) or (gUserID = '2017147');
  {
    s_UserID     := ParamStr(1);                // 로그인id
    s_PassWord   := ParamStr(2);                // 로그인암호
    s_DEPT_CD    := ParamStr(3);                // 로그인부서
    s_Dept_Nm    := ParamStr(4);                // 로그인부서명
    s_UserNM     := ParamStr(5);                // 로그인명
    s_UserGn     := ParamStr(6);                // 부서행정구분
  }
  try
    sb_main.Panels.Items[1].Text := 'Login ' + s_UserNM + ' 【' + s_UserID + '】' + s_Dept_Nm + '(' + s_DEPT_CD + ')';
    sb_main.Panels.Items[3].Alignment := taRightJustify;
    sb_main.Panels.Items[3].Text := 'LastUpdate : ' + FormatDateTime('YYYY.MM.DD', FileDateToDateTime(FileAge(ParamStr(0))));
  except
  end;
end;

procedure TGC5000S.sp_CloseClick(Sender: TObject);
begin
  if Assigned(ActiveMDIChild) then ActiveMDIChild.Close;
end;

procedure TGC5000S.GC5220_7Click(Sender: TObject);
begin
  //합의처리-구매요구서(수익/비용/자본예산)
  CreateChildForm(TForm(GC5220S7), TGC5220S7, Sender);
end;

procedure TGC5000S.N1Click(Sender: TObject);
begin
  if Assigned(frmBoard) then
    frmBoard.Close else
    CreateChildForm(TForm(frmBoard), TfrmBoard, Sender);
end;

procedure TGC5000S.SpeedButton1Click(Sender: TObject);
begin
   self.N1.Click;
end;

procedure TGC5000S.VerCheckTimerTimer(Sender: TObject);
begin
   Refresh;
end;

end.
