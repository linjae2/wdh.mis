unit GC7000T;

interface

uses
   Windows , Messages, SysUtils   , Classes        , Graphics,
   Controls, Forms   , Dialogs    , myDialogs      , Menus   ,
   ComCtrls, Db      , ActnList   , ToolWin        , ImgList ,
   Grids   , DBGridEH, clipbrd    , StdCtrls       , Buttons ,
   ShellAPI, ADODB   , ExtCtrls   , VerCheckTimer  ,
   IdBaseComponent   , IdComponent, IdTCPConnection, IdTCPClient,   IdFTP;

type
   TGC7000S = class(TForm)
      MainMenu1 : TMainMenu;
      N1 : TMenuItem;
      N2 : TMenuItem;
      N3 : TMenuItem;
      GC7100 : TMenuItem;
      GC7120_M : TMenuItem;
      GC7110_M : TMenuItem;
      GC7170 : TMenuItem;
      GC7300 : TMenuItem;
      GC7400 : TMenuItem;
      GC7410 : TMenuItem;
      GC7110_O : TMenuItem;
      N5 : TMenuItem;
      GC7120_O : TMenuItem;
      sb_main : TStatusBar;
      N8 : TMenuItem;
      N9 : TMenuItem;
      m_window : TMenuItem;
      m_cascade : TMenuItem;
      m_vertical : TMenuItem;
      m_horizontal : TMenuItem;
      m_IconArrange : TMenuItem;
      N16 : TMenuItem;
      m_closeall : TMenuItem;
      m_close : TMenuItem;
      N10 : TMenuItem;
      N14 : TMenuItem;
      N19 : TMenuItem;
      GC7110M : TMenuItem;
      GC7110O : TMenuItem;
      GC7110U : TMenuItem;
      GC7120M : TMenuItem;
      GC7120O : TMenuItem;
      GC7120U : TMenuItem;
      N28 : TMenuItem;
      GC7200 : TMenuItem;
      N30 : TMenuItem;
      N31 : TMenuItem;
      N32 : TMenuItem;
      N33 : TMenuItem;
      N17 : TMenuItem;
      N12 : TMenuItem;
      N21 : TMenuItem;
      N34 : TMenuItem;
      N48 : TMenuItem;
      N49 : TMenuItem;
      N50 : TMenuItem;
      N51 : TMenuItem;
      N52 : TMenuItem;
      N38 : TMenuItem;
      N45 : TMenuItem;
      N47 : TMenuItem;
      N53 : TMenuItem;
      GC7309 : TMenuItem;
      N54 : TMenuItem;
      GC7340 : TMenuItem;
      GC7440 : TMenuItem;
      N57 : TMenuItem;
      N4 : TMenuItem;
      N7 : TMenuItem;
      NGC7160 : TMenuItem;
      N18 : TMenuItem;
      N58 : TMenuItem;
      N59 : TMenuItem;
      N60 : TMenuItem;
      N36 : TMenuItem;
      N37 : TMenuItem;
      N20 : TMenuItem;
      GC7108 : TMenuItem;
      N6 : TMenuItem;
      N40 : TMenuItem;
      N41 : TMenuItem;
      N42 : TMenuItem;
      N43 : TMenuItem;
      N44 : TMenuItem;
      N46 : TMenuItem;
      N61 : TMenuItem;
      N62 : TMenuItem;
      N63 : TMenuItem;
      N64 : TMenuItem;
      N65 : TMenuItem;
      N66 : TMenuItem;
      m_EXIT : TMenuItem;
      N67 : TMenuItem;
      CoolBar_Manager : TCoolBar;
      sp_GC7120M : TSpeedButton;
      sp_GC7340 : TSpeedButton;
      sp_GC7309 : TSpeedButton;
      sp_GC7160S : TSpeedButton;
      sp_Exit : TSpeedButton;
      sp_GC7200S : TSpeedButton;
      sp_GC7108 : TSpeedButton;
      sb_GC7110M : TSpeedButton;
      ToolBar1 : TToolBar;
      sp_GC7100 : TSpeedButton;
      ToolBar2 : TToolBar;
      ToolButton6 : TToolButton;
      ToolButton5 : TToolButton;
      ToolButton7 : TToolButton;
      ToolButton8 : TToolButton;
      URLs : TComboBox;
      N68 : TMenuItem;
      N69 : TMenuItem;
      N70 : TMenuItem;
      N71 : TMenuItem;
      N72 : TMenuItem;
      N73 : TMenuItem;
      CdSETCOMM : TADOQuery;
      N74 : TMenuItem;
      N75 : TMenuItem;
      N76 : TMenuItem;
      N77 : TMenuItem;
      N78 : TMenuItem;
      N79 : TMenuItem;
      ImageList1 : TImageList;
      SpeedButton1 : TSpeedButton;
      SpeedButton2 : TSpeedButton;
      N11 : TMenuItem;
      NGC7160_2 : TMenuItem;
      lbl_EnvCaption : TLabel;
    v08161: TMenuItem;
    Version0904021: TMenuItem;
    mngReport: TMenuItem;
      procedure GC7300Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure GC7170Click(Sender : TObject);
      procedure GC7100Click(Sender : TObject);
      procedure m_cascadeClick(Sender : TObject);
      procedure m_verticalClick(Sender : TObject);
      procedure m_horizontalClick(Sender : TObject);
      procedure m_IconArrangeClick(Sender : TObject);
      procedure m_closeallClick(Sender : TObject);
      procedure N10Click(Sender : TObject);
      procedure N14Click(Sender : TObject);
      procedure N19Click(Sender : TObject);
      procedure GC7110MClick(Sender : TObject);
      procedure GC7110OClick(Sender : TObject);
      procedure GC7110UClick(Sender : TObject);
      procedure GC7120MClick(Sender : TObject);
      procedure GC7120OClick(Sender : TObject);
      procedure GC7120UClick(Sender : TObject);
      procedure GC7200Click(Sender : TObject);
      procedure N30Click(Sender : TObject);
      procedure N32Click(Sender : TObject);
      procedure N33Click(Sender : TObject);
      procedure GC7120_MClick(Sender : TObject);
      procedure GC7120_OClick(Sender : TObject);
      procedure N48Click(Sender : TObject);
      procedure N49Click(Sender : TObject);
      procedure N50Click(Sender : TObject);
      procedure N38Click(Sender : TObject);
      procedure N21Click(Sender : TObject);
      procedure GC7309Click(Sender : TObject);
      procedure GC7340Click(Sender : TObject);
      procedure GC7440Click(Sender : TObject);
      procedure N57Click(Sender : TObject);
      procedure N4Click(Sender : TObject);
      procedure N36Click(Sender : TObject);
      procedure N37Click(Sender : TObject);
      procedure NGC7160Click(Sender : TObject);
      procedure N18Click(Sender : TObject);
      procedure N58Click(Sender : TObject);
      procedure N59Click(Sender : TObject);
      procedure GC7400Click(Sender : TObject);
      procedure N17Click(Sender : TObject);
      procedure GC7108Click(Sender : TObject);
      procedure GC7410Click(Sender : TObject);
      procedure N20Click(Sender : TObject);
      procedure N40Click(Sender : TObject);
      procedure N41Click(Sender : TObject);
      procedure N42Click(Sender : TObject);
      procedure N43Click(Sender : TObject);
      procedure N44Click(Sender : TObject);
      procedure N63Click(Sender : TObject);
      procedure N65Click(Sender : TObject);
      procedure N66Click(Sender : TObject);
      procedure m_EXITClick(Sender : TObject);
      procedure N69Click(Sender : TObject);
      procedure N70Click(Sender : TObject);
      procedure N72Click(Sender : TObject);
      procedure N73Click(Sender : TObject);
      procedure N75Click(Sender : TObject);
      procedure N76Click(Sender : TObject);
      procedure N77Click(Sender : TObject);
      procedure N78Click(Sender : TObject);
      procedure N79Click(Sender : TObject);
      procedure FormCreate(Sender : TObject);
      procedure SpeedButton1Click(Sender : TObject);
      procedure N11Click(Sender : TObject);
      procedure sp_GC7100Click(Sender : TObject);
      procedure sb_GC7110MClick(Sender : TObject);
      procedure sp_GC7120MClick(Sender : TObject);
      procedure sp_GC7309Click(Sender : TObject);
      procedure sp_GC7340Click(Sender : TObject);
      procedure sp_GC7200SClick(Sender : TObject);
      procedure sp_GC7108Click(Sender : TObject);
      procedure sp_GC7160SClick(Sender : TObject);
      procedure VerCheckTimerTimer(Sender : TObject);
    procedure mngReportClick(Sender: TObject);
   private
      { Private declarations }
   public
      CloseMode : string;
      { Public declarations }
   end;

var
   GC7000S : TGC7000S;
   sDEPT_LEVEL : string;

implementation

uses
   GCCommon, mUtils  , GC7DMT  ,
   GC7170T , GC7103T , GDA019T , GC7107T , GC7102T ,
   GC7106T , GC7320T , GC7100T , GC7311T , GC7310T ,
   GC7300T , GC7340T , GC7110TM, GC7120TM, GC7309T ,
   GC9020T , GC9010T , GC9011T1, GC7200T , GC7201T ,
   GC7304T , GC7160T , GC7230T , GC7220T , GC7302T ,
   GC7301T , GC7440T , GC7303T , GC7380T , GC7390T ,
   GC7108T , GC7360T , GC7470T , GC7460T , GC7321T ,
   GC7420T , GC7450T , GC7430T , GC7400T , GC7480T ,
   GC7410T , GC7110TO, GC7110TU, GC7120TO, GC7120TU,
   GC7490T , GC7150T , GC7330T , GC7341T , GC7161T ,
   GC7510T , GC7520T ,
   myQRPrev, uBoard  , uError  , uAppEvents, GC7uMngReport;

{$R *.DFM}

procedure TGC7000S.GC7300Click(Sender : TObject);
begin
   //감가상각조회
   CreateChildForm(TForm(GC7300S), TGC7300S, Sender);
end;

procedure TGC7000S.FormShow(Sender : TObject);
begin
     if pos('GC7', UpperCase(Application.ExeName)) > 0 then begin
        // 부서행정
        //  if CdSETCOMM.RecordCount = 0 then begin
        CoolBar_Manager.Visible := False;
        N9.Visible  := False;
        N1.Visible  := False;
        N2.Visible  := False;
        N3.Visible  := False;
        N28.Visible := False;

        N7.Visible        := True;
        NGC7160.Visible   := False;
        NGC7160_2.Visible := False;
        N77.Visible := False;
        N58.Visible := False;
        N59.Visible := False;
        N44.Visible := False;
        N36.Visible := False;
        N37.Visible := False;
        N78.Visible := False;
        N79.Visible := False;

        N71.Visible := True;
        N68.Visible := True;
     end
     else begin
          // 관리부서
          CoolBar_Manager.Visible := True;
          N9.Visible := True;
          N1.Visible := True;
          N2.Visible := True;
          N3.Visible := True;
          N28.Visible:= True;
          N7.Visible := True;
          N71.Visible:= False;
          N68.Visible:= False;
     end;

     // 회계년도산출
     GC7DMS.pc_DbLoad_Fix;
     if (servername = 'SNUDH') then begin
     //if DataBaseString_Returnn_Value = 'jmis' then begin
        lbl_EnvCaption.Caption := '시스템 운영 환경입니다' + #13 + 'DataBase Name is ' + GC7DMS.ADOConnection1.DefaultDatabase;
        lbl_EnvCaption.Font.Color := clGreen;
     end
     else begin
          lbl_EnvCaption.Caption := '개발및 테스트 환경입니다' + #13 + 'DataBase Name is ' + GC7DMS.ADOConnection1.DefaultDatabase;
          lbl_EnvCaption.Font.Color := clRed;
     end;
end;

procedure TGC7000S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7000S.GC7170Click(Sender : TObject);
begin
   //고정자산관리부서 등록
   CreateChildForm(TForm(GC7170S), TGC7170S, Sender);
end;

procedure TGC7000S.GC7100Click(Sender : TObject);
begin
   //고정자산등록
   CreateChildForm(TForm(GC7100S), TGC7100S, Sender);
end;

procedure TGC7000S.m_cascadeClick(Sender : TObject);
begin
   Cascade;
end;

procedure TGC7000S.m_verticalClick(Sender : TObject);
begin
   TileMode := tbVertical;
   Tile;
end;

procedure TGC7000S.m_horizontalClick(Sender : TObject);
begin
   TileMode := tbHorizontal;
   Tile;
end;

procedure TGC7000S.m_IconArrangeClick(Sender : TObject);
begin
   ArrangeIcons;
end;

procedure TGC7000S.m_closeallClick(Sender : TObject);
var
   i : Integer;
begin
   with GC7000S do
   begin
      for i := MDIChildCount - 1 downto 0 do
         MDIChildren[i].Close;
   end;
end;

procedure TGC7000S.N10Click(Sender : TObject);
begin
   //고정자산 부서별 감소 현황
   CreateChildForm(TForm(GC7302S), TGC7302S, Sender);
end;

procedure TGC7000S.N14Click(Sender : TObject);
begin
   //고정자산 부서별 중가 현황
   CreateChildForm(TForm(GC7301S), TGC7301S, Sender);
end;

procedure TGC7000S.N19Click(Sender : TObject);
begin
   // 취득구분코드
   // 자금종류코드로 용도및 명칭 변경.
   // 2006.12.14
   CreateChildForm(TForm(GC7102S), TGC7102S, Sender);
end;

procedure TGC7000S.GC7110MClick(Sender : TObject);
begin
   //관리부서불용처분관리
   CreateChildForm(TForm(GC7110SM), TGC7110SM, Sender);
end;

procedure TGC7000S.GC7110OClick(Sender : TObject);
begin
   //운영부서불용처분요청
   CreateChildForm(TForm(GC7110SO), TGC7110SO, Sender);
end;

procedure TGC7000S.GC7110UClick(Sender : TObject);
begin
   //사용부서불용처분요청
   CreateChildForm(TForm(GC7110SU), TGC7110SU, Sender);
end;

procedure TGC7000S.GC7120MClick(Sender : TObject);
begin
   //관리부서변동현황관리
   CreateChildForm(TForm(GC7120SM), TGC7120SM, Sender);
end;

procedure TGC7000S.GC7120OClick(Sender : TObject);
begin
   //운영부서변동현황관리
   CreateChildForm(TForm(GC7120SO), TGC7120SO, Sender);
end;

procedure TGC7000S.GC7120UClick(Sender : TObject);
begin
   //사용부서변동현황요청
   CreateChildForm(TForm(GC7120SU), TGC7120SU, Sender);
end;

procedure TGC7000S.GC7200Click(Sender : TObject);
begin
   //보험등록
   CreateChildForm(TForm(GC7200S), TGC7200S, Sender);
end;

procedure TGC7000S.N30Click(Sender : TObject);
begin
   // 보험코드일괄변경
   CreateChildForm(TForm(GC7201S), TGC7201S, Sender);
end;

procedure TGC7000S.N32Click(Sender : TObject);
begin
   //고정자산 보험가입물품현황
   CreateChildForm(TForm(GC7230S), TGC7230S, Sender);
end;

procedure TGC7000S.N33Click(Sender : TObject);
begin
   //고정자산 보험환급명세
   CreateChildForm(TForm(GC7220S), TGC7220S, Sender);
end;

procedure TGC7000S.GC7120_MClick(Sender : TObject);
begin
   // 계정대체등록
   CreateChildForm(TForm(GC7320S), TGC7320S, Sender);
end;

procedure TGC7000S.GC7120_OClick(Sender : TObject);
begin
   //내용년수 변경등록
   CreateChildForm(TForm(GC7310S), TGC7310S, Sender);
end;

procedure TGC7000S.N48Click(Sender : TObject);
begin
   //자산분류코드조회
   CreateChildForm(TForm(GC7107S), TGC7107S, Sender);
end;

procedure TGC7000S.N49Click(Sender : TObject);
begin
   if not Assigned(GC7103S) then
      GC7103S := TGC7103S.Create(Application);
   try
      GC7103S.WindowState := wsNormal;
      GC7103S.ShowModal;
   finally
      GC7103S.Close;
   end;
end;

procedure TGC7000S.N50Click(Sender : TObject);
begin
   //보험회사코드조회
   CreateChildForm(TForm(GC7106S), TGC7106S, Sender);
end;

procedure TGC7000S.N38Click(Sender : TObject);
begin
   //부서tree
   CreateChildForm(TForm(GDA019S), TGDA019S, Sender);
end;

procedure TGC7000S.N21Click(Sender : TObject);
begin
   //책입회계단위별 감가상각명세
   CreateChildForm(TForm(GC7380S), TGC7380S, Sender);
end;

procedure TGC7000S.GC7309Click(Sender : TObject);
begin
   //감가상각계산
   CreateChildForm(TForm(GC7309S), TGC7309S, Sender);
end;

procedure TGC7000S.GC7340Click(Sender : TObject);
begin
   //고정자산관리월보
   CreateChildForm(TForm(GC7340S), TGC7340S, Sender);
end;

procedure TGC7000S.GC7440Click(Sender : TObject);
begin
   //월말 감가상각비 계정별 합계
   CreateChildForm(TForm(GC7440S), TGC7440S, Sender);
end;

procedure TGC7000S.N57Click(Sender : TObject);
begin
   //월말불용처분감가상각충당명세
   CreateChildForm(TForm(GC7303S), TGC7303S, Sender);
   GC7303S.Panel4.Visible := True;
   GC7303S.Label7.Visible := True;
end;

procedure TGC7000S.N4Click(Sender : TObject);
begin
   CreateChildForm(TForm(GC7150S), TGC7150S, Sender);
end;

procedure TGC7000S.N36Click(Sender : TObject);
begin
   //고정자산 총괄대장
   CreateChildForm(TForm(GC7400S), TGC7400S, Sender);
end;

procedure TGC7000S.N37Click(Sender : TObject);
begin
   //고정자산 재물조사 명세
   CreateChildForm(TForm(GC7410S), TGC7410S, Sender);
end;

procedure TGC7000S.NGC7160Click(Sender : TObject);
begin
   //주요고정자산조회
   CreateChildForm(TForm(GC7160S), TGC7160S, Sender);

   // 자본적지출명세 조회화면 클릭시.
   GC7160S.cbxCapitalYN.Checked := (Sender = NGC7160_2);

end;

procedure TGC7000S.N18Click(Sender : TObject);
begin
   //부서별고정자산명세
   CreateChildForm(TForm(GC7420S), TGC7420S, Sender);
end;

procedure TGC7000S.N58Click(Sender : TObject);
begin
   //내용년수별 물품명세
   CreateChildForm(TForm(GC7450S), TGC7450S, Sender);
end;

procedure TGC7000S.N59Click(Sender : TObject);
begin
   //자산분류별고정자산명세
   CreateChildForm(TForm(GC7430S), TGC7430S, Sender);
end;

procedure TGC7000S.GC7400Click(Sender : TObject);
begin
   //연말 고정자산감가상각명세
   CreateChildForm(TForm(GC7360S), TGC7360S, Sender);
end;

procedure TGC7000S.N17Click(Sender : TObject);
begin
   //연말 고정자산 내용년수별 집계(세무보고용)
   CreateChildForm(TForm(GC7321S), TGC7321S, Sender);
end;

procedure TGC7000S.GC7108Click(Sender : TObject);
begin
   //년도이월작업
   CreateChildForm(TForm(GC7108S), TGC7108S, Sender);
end;

procedure TGC7000S.GC7410Click(Sender : TObject);
begin
   //연말불용처분감가상각충당명세
   CreateChildForm(TForm(GC7304S), TGC7304S, Sender);
end;

procedure TGC7000S.N20Click(Sender : TObject);
begin
   //년도별 내용년수 집계명세
   CreateChildForm(TForm(GC7460S), TGC7460S, Sender);
end;

procedure TGC7000S.N40Click(Sender : TObject);
begin
   //고정자산 변동현황조회(관리부서용)
   CreateChildForm(TForm(GC7330S), TGC7330S, Sender);
end;

procedure TGC7000S.N41Click(Sender : TObject);
begin
   //자산분류작업
   CreateChildForm(TForm(GC7311S), TGC7311S, Sender);
end;

procedure TGC7000S.N42Click(Sender : TObject);
begin
   //내용년수통계
   CreateChildForm(TForm(GC7390S), TGC7390S, Sender);
end;

procedure TGC7000S.N43Click(Sender : TObject);
begin
   //사업장별 월별집계
   CreateChildForm(TForm(GC7470S), TGC7470S, Sender);
end;

procedure TGC7000S.N44Click(Sender : TObject);
begin
   //고정자산 집계  대장
   CreateChildForm(TForm(GC7480S), TGC7480S, Sender);
end;

procedure TGC7000S.N63Click(Sender : TObject);
begin
   //공통코드관리
   CreateChildForm(TForm(GC9020S), TGC9020S, Sender);
end;

procedure TGC7000S.N65Click(Sender : TObject);
begin
   //거래처관리
   CreateChildForm(TForm(GC9010S), TGC9010S, Sender);
end;

procedure TGC7000S.N66Click(Sender : TObject);
begin
   //거래처관리
   CreateChildForm(TForm(GC9011S1), TGC9011S1, Sender);
end;

procedure TGC7000S.m_EXITClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7000S.N69Click(Sender : TObject);
begin
   //운영부서불용처분요청
   CreateChildForm(TForm(GC7110SO), TGC7110SO, Sender);
end;

procedure TGC7000S.N70Click(Sender : TObject);
begin
   //사용부서불용처분요청
   CreateChildForm(TForm(GC7110SU), TGC7110SU, Sender);
end;

procedure TGC7000S.N72Click(Sender : TObject);
begin
   //운영부서변동현황관리
   CreateChildForm(TForm(GC7120SO), TGC7120SO, Sender);
end;

procedure TGC7000S.N73Click(Sender : TObject);
begin
   //사용부서변동현황요청
   CreateChildForm(TForm(GC7120SU), TGC7120SU, Sender);
end;

procedure TGC7000S.N75Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7000S.N76Click(Sender : TObject);
begin
   CreateChildForm(TForm(GC7341S), TGC7341S, Sender);
end;

procedure TGC7000S.N77Click(Sender : TObject);
begin
   CreateChildForm(TForm(GC7161S), TGC7161S, Sender);
end;

procedure TGC7000S.N78Click(Sender : TObject);
begin
   CreateChildForm(TForm(GC7510S), TGC7510S, Sender);
end;

procedure TGC7000S.N79Click(Sender : TObject);
begin
   CreateChildForm(TForm(GC7520S), TGC7520S, Sender);
end;

procedure TGC7000S.FormCreate(Sender : TObject);
var
   myAppEvent : TMyAppEvents;
begin
   myAppEvent := TMyAppEvents.Create;
   try
      myAppEvent.Init;
   finally
      FreeAndNil(myAppEvent);
   end;

   RegisterMyQRPreview;

   try
      sb_main.Panels.Items[1].Text := 'Login ' + s_UserNM + ' 【' + s_UserID + '】' + s_Dept_Nm + '(' + s_DEPT_CD + ')';
      sb_main.Panels.Items[2].Text := 'LastUpdate:' + DateTimeToStr(FileDateToDateTime(FileAge(ParamStr(0))));
   except
   end;

end;

procedure TGC7000S.SpeedButton1Click(Sender : TObject);
begin
   if Assigned(Self.ActiveMDIChild) then
      Self.ActiveMDIChild.Close;
end;

procedure TGC7000S.N11Click(Sender : TObject);
begin
   if Assigned(frmBoard) then
      frmBoard.Close
   else
      CreateChildForm(TForm(frmBoard), TfrmBoard, Sender);
end;

procedure TGC7000S.sp_GC7100Click(Sender : TObject);
begin
   GC7100.Click;
end;

procedure TGC7000S.sb_GC7110MClick(Sender : TObject);
begin
   GC7110M.Click;
end;

procedure TGC7000S.sp_GC7120MClick(Sender : TObject);
begin
   GC7120_M.Click;
end;

procedure TGC7000S.sp_GC7309Click(Sender : TObject);
begin
   GC7309.Click;
end;

procedure TGC7000S.sp_GC7340Click(Sender : TObject);
begin
   GC7340.Click;
end;

procedure TGC7000S.sp_GC7200SClick(Sender : TObject);
begin
   GC7200.Click;
end;

procedure TGC7000S.sp_GC7108Click(Sender : TObject);
begin
   GC7108.Click;
end;

procedure TGC7000S.sp_GC7160SClick(Sender : TObject);
begin
   NGC7160.Click;
end;

procedure TGC7000S.VerCheckTimerTimer(Sender : TObject);
begin
   Refresh;
end;

procedure TGC7000S.mngReportClick(Sender: TObject);
begin
   //고정자산등록
   CreateChildForm(TForm(MngReportF), TMngReportF, Sender);
end;

end.
