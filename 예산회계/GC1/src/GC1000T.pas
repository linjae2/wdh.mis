unit GC1000T;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   myDialogs,
   Menus,
   ToolWin,
   ComCtrls,
   StdCtrls,
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   DB,
   ADODB,
   QuickRpt,
   QRCtrls,
   UltraGrid,
   ImgList,
   IdBaseComponent,
   IdComponent,
   IdTCPConnection,
   IdTCPClient,
   IdFTP,
   VerCheckTimer,
   Dialogs;

type
   TGC1000S = class(TForm)
      GCMAINMENU: TMainMenu;
      GC1101: TMenuItem;
      GC1210: TMenuItem;
      GC1220: TMenuItem;
      GC1230: TMenuItem;
      GC1530: TMenuItem;
      N15: TMenuItem;
      GC1560: TMenuItem;
      GC3410: TMenuItem;
      GC3420: TMenuItem;
      GC3430: TMenuItem;
      GC4100: TMenuItem;
      GC4200: TMenuItem;
      GC4300: TMenuItem;
      GC4400: TMenuItem;
      GC1140: TMenuItem;
      GC9000: TMenuItem;
      N3: TMenuItem;
      GC1100: TMenuItem;
      GC9010: TMenuItem;
      CoolBar1: TCoolBar;
      sbt_GC1220S: TSpeedButton;
      ToolBar2: TToolBar;
      ToolButton6: TToolButton;
      ToolButton5: TToolButton;
      ToolButton7: TToolButton;
      ToolButton8: TToolButton;
      URLs: TComboBox;
      N4: TMenuItem;
      m_Vertical: TMenuItem;
      m_Horizontal: TMenuItem;
      m_Cascade: TMenuItem;
      m_ArrangeIcons: TMenuItem;
      N5: TMenuItem;
      m_CloseAll: TMenuItem;
      sbt_GC1100S: TSpeedButton;
      GC1250: TMenuItem;
      N6: TMenuItem;
      GC1240: TMenuItem;
      GC3250: TMenuItem;
      N18: TMenuItem;
      GC3100: TMenuItem;
      GC3120: TMenuItem;
      GC3140: TMenuItem;
      GC3130: TMenuItem;
      N19: TMenuItem;
      GC3110: TMenuItem;
      GC3150: TMenuItem;
      GC3170: TMenuItem;
      GC3160: TMenuItem;
      GC3200: TMenuItem;
      GC3210: TMenuItem;
      GC1900_1: TMenuItem;
      GC1900_4: TMenuItem;
      GC1900_3: TMenuItem;
      N20: TMenuItem;
      GC2100: TMenuItem;
      GC2200: TMenuItem;
      GC3190: TMenuItem;
      N21: TMenuItem;
      GC4500: TMenuItem;
      GC4600: TMenuItem;
      GC1260: TMenuItem;
      GC3510: TMenuItem;
      GC3520: TMenuItem;
      GC3530: TMenuItem;
      GC8500: TMenuItem;
      GC8600: TMenuItem;
      GC1270: TMenuItem;
      sbt_GC3100S: TSpeedButton;
      sbt_GC3200S: TSpeedButton;
      sbt_GC3220S: TSpeedButton;
      sbt_GC1900S1: TSpeedButton;
      sbt_GC1900S4: TSpeedButton;
      sbt_GC1900S3: TSpeedButton;
      N33: TMenuItem;
      N14: TMenuItem;
      X1: TMenuItem;
      GC1900_5: TMenuItem;
      GC8107: TMenuItem;
      GC1280: TMenuItem;
      GC3200N2: TMenuItem;
      N9: TMenuItem;
      GC3220: TMenuItem;
      GC9020: TMenuItem;
      GC6100: TMenuItem;
      GC6300: TMenuItem;
      GC6500: TMenuItem;
      GC6600: TMenuItem;
      GC1290: TMenuItem;
      N13: TMenuItem;
      N23: TMenuItem;
      GC_BASE: TMenuItem;
      GC_SLIP: TMenuItem;
      GC_SEARCH: TMenuItem;
      GC_SAVE: TMenuItem;
      GC_MONY: TMenuItem;
      GC_RESULT: TMenuItem;
      GC_LEASE: TMenuItem;
      GC_OEC: TMenuItem;
      GC_TAX: TMenuItem;
      GC_TAX1: TMenuItem;
      sb_main: TStatusBar;
      sp_Exit: TSpeedButton;
      GC8108: TMenuItem;
      sp_Close: TSpeedButton;
      ToolBar1: TToolBar;
      sbt_GC1101S: TSpeedButton;
      GC1231: TMenuItem;
      N1: TMenuItem;
      SpeedButton1: TSpeedButton;
      QRCompositeReport1: TQRCompositeReport;
      GCRATIO: TMenuItem;
      GC_CREDIT: TMenuItem;
      GC_GREDITMNG: TMenuItem;
      GC_GREDITPRT: TMenuItem;
      SpeedButton2: TSpeedButton;
      ImageList1: TImageList;
      lbl_EnvCaption: TLabel;
      N2: TMenuItem;
    N7: TMenuItem;
    N8: TMenuItem;
    N10: TMenuItem;
    N11: TMenuItem;
    N12: TMenuItem;
    N16: TMenuItem;
    N17: TMenuItem;
    N22: TMenuItem;
    Version: TMenuItem;
    GC9003: TMenuItem;
    GC1900_7: TMenuItem;
    N110: TMenuItem;
    GC1900_8: TMenuItem;
    Adv1: TMenuItem;
    N24: TMenuItem;
      procedure GC3430Click(Sender: TObject);
      procedure m_CloseClick(Sender: TObject);
      procedure N15Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure sbt_GC1101SClick(Sender: TObject);
      procedure sbt_GC1220SClick(Sender: TObject);
      procedure m_CascadeClick(Sender: TObject);
      procedure m_VerticalClick(Sender: TObject);
      procedure m_HorizontalClick(Sender: TObject);
      procedure m_ArrangeIconsClick(Sender: TObject);
      procedure m_CloseAllClick(Sender: TObject);
      procedure sbt_GC1100SClick(Sender: TObject);
      procedure GC9000Click(Sender: TObject);
      procedure GC9010Click(Sender: TObject);
      procedure GC1101Click(Sender: TObject);
      procedure GC1210Click(Sender: TObject);
      procedure GC1220Click(Sender: TObject);
      procedure GC1230Click(Sender: TObject);
      procedure GC1100Click(Sender: TObject);
      procedure GC3410Click(Sender: TObject);
      procedure GC3420Click(Sender: TObject);
      procedure GC4100Click(Sender: TObject);
      procedure GC4300Click(Sender: TObject);
      procedure GC1250Click(Sender: TObject);
      procedure GC1240Click(Sender: TObject);
      procedure GC3250Click(Sender: TObject);
      procedure GC3100Click(Sender: TObject);
      procedure GC3120Click(Sender: TObject);
      procedure GC3140Click(Sender: TObject);
      procedure GC3130Click(Sender: TObject);
      procedure GC3110Click(Sender: TObject);
      procedure GC3150Click(Sender: TObject);
      procedure GC3170Click(Sender: TObject);
      procedure GC3160Click(Sender: TObject);
      procedure GC3200Click(Sender: TObject);
      procedure GC3210Click(Sender: TObject);
      procedure GC3220Click(Sender: TObject);
      procedure GC3230Click(Sender: TObject);
      procedure GC1900_1Click(Sender: TObject);
      procedure GC1900_4Click(Sender: TObject);
      procedure GC1900_3Click(Sender: TObject);
      procedure GC2100Click(Sender: TObject);
      procedure GC2200Click(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure GC3190Click(Sender: TObject);
      procedure GC4500Click(Sender: TObject);
      procedure GC4600Click(Sender: TObject);
      procedure GC1560Click(Sender: TObject);
      procedure GC1260Click(Sender: TObject);
      procedure GC3510Click(Sender: TObject);
      procedure GC3520Click(Sender: TObject);
      procedure GC3530Click(Sender: TObject);
      procedure GC9020Click(Sender: TObject);
      procedure GC1140Click(Sender: TObject);
      procedure GC1530Click(Sender: TObject);
      procedure GC1142Click(Sender: TObject);
      procedure GC8500Click(Sender: TObject);
      procedure GC8600Click(Sender: TObject);
      procedure GC1270Click(Sender: TObject);
      procedure X1Click(Sender: TObject);
      procedure GC1900_5Click(Sender: TObject);
      procedure sbt_GC3100SClick(Sender: TObject);
      procedure sbt_GC3200SClick(Sender: TObject);
      procedure sbt_GC3220SClick(Sender: TObject);
      procedure sbt_GC1900S1Click(Sender: TObject);
      procedure sbt_GC1900S4Click(Sender: TObject);
      procedure sbt_GC1900S3Click(Sender: TObject);
      procedure GC8107Click(Sender: TObject);
      procedure GC1280Click(Sender: TObject);
      procedure GC3200N2Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure GC6100Click(Sender: TObject);
      procedure GC6300Click(Sender: TObject);
      procedure GC6500Click(Sender: TObject);
      procedure GC6600Click(Sender: TObject);
      procedure GC1290Click(Sender: TObject);
      procedure sp_ExitClick(Sender: TObject);
      procedure GC8108Click(Sender: TObject);
      procedure sp_CloseClick(Sender: TObject);
      procedure GC1231Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure SpeedButton1Click(Sender: TObject);
      procedure GCRATIOClick(Sender: TObject);
      procedure GC_GREDITMNGClick(Sender: TObject);
      procedure GC_GREDITPRTClick(Sender: TObject);
      procedure VerCheckTimerTimer(Sender: TObject);
      procedure SpeedButton2Click(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure N8Click(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure GC9003Click(Sender: TObject);
    procedure GC1900_7Click(Sender: TObject);
    procedure N110Click(Sender: TObject);
    procedure GC1900_8Click(Sender: TObject);
    procedure Adv1Click(Sender: TObject);
   private
   public
      procedure GridTitleClick(Column: TColumn);
   end;

var
   GC1000S: TGC1000S;

implementation

uses
   GCCMNDMT,
   GCCommon,
   mUtils,
   GC1101T,
   GC1100T,
   GC1140T,
   GC1520T,
   GC1530T,
   GC1560T,
   GC1900T4,
   GC1900T3,
   GC1900T1,
   GC1900T5,
   GC1210T,
   GC1220T,
   GC1230T,
   GC1240T,
   GC1250T,
   GC1260T,
   GC1270T,
   GC1280T,
   GC1290T,
   GC2100T,
   GC2200T,
   GC3100T,
   GC3110T,
   GC3120T,
   GC3130T,
   GC3140T,
   GC3150T,
   GC3160T,
   GC3170T,
   GC3190T,
   GC3200T,
   GC3210T,
   GC3220T,
   GC3200T2,
   GC3230T,
   GC3250T,
   GC3410T,
   GC3420T,
   GC3430T,
   GC3510T,
   GC3520T,
   GC3530T,
   GC4100T,
   GC4300T,
   GC4500T,
   GC4600T,
   GC8500T,
   GC8600T,
   GC9000T,
   GC9010T,
   GC9030T,
//   GC9020T,
   GC8107T,
   GC6100T,
   GC6300T,
   GC6500T,
   GC6600T,
   GC8108T,
   GC1231T,
   myQRPrev,
   uBoard,
   GC9004T,
   GC8301T,
   uAppEvents,
   uLocks,
   GC8399T, GC1102T, GC2201T, GC2101T, GC1255T, GC9025T, GC9003T, GC1900T7, GC1900T8,
  GCUAUTOOCS, GC1281T;

{$R *.DFM}

procedure TGC1000S.FormShow(Sender: TObject);
var
   sSerDateTime: string;
begin
//   LoadUpdateCheckInfo(VerCheckTimer);
{
   // 기획경영팀의 김숙영,심민경 선생님 요청으로 수정작업 (2005-02-03)
   // 결산관리의 조회프로그램만 권한 열어줌.
   for i := 0 to 16 do
   begin
      if (gUserId = gsWON_AUTH[i]) then
      begin
         GC_BASE.Enabled := False;
         GC_SLIP.Enabled := False;
         GC_SEARCH.Enabled := False;
         GC_SAVE.Enabled := False;
         GC_MONY.Enabled := False;
         GC_Result.Enabled := True;
         GC2100.Enabled := False;
         GC_LEASE.Enabled := False;
         GC_OEC.Enabled := False;
         GC_TAX.Enabled := False;
         GC_TAX1.Enabled := False;
         GC_CREDIT.Enabled := False;
         //Exit;
      end;
   end;

   for i := 0 to 16 do
   begin
      if (gUserId = gsWON_AUTH_2[i]) then
      begin
         // 추가적으로 분개장 총계정원장 재무제표출력메뉴를 사용불가로 처리한다.
         GC1900_1.Enabled := False;
         GC1900_3.Enabled := False;
         GC2200.Enabled := False;
         Exit;
      end;
   end;
}
{
   if not GetAuthority_M(Copy(Trim(Application.ExeName), 1, Pos('.',Trim(Application.ExeName))-1), s_USERID) then
   begin
      GC_BASE.Enabled   := False;      // 기본정보
      GC_SLIP.Enabled   := False;      // 결의관리
      GC_SEARCH.Enabled := False;      // 결의조회
      GC_SAVE.Enabled   := False;      // 예금관리
      GC_MONY.Enabled   := False;      // 자금관리
      GC_Result.Enabled := True;       // 결산관리
      GC2100.Enabled    := False;      // 결산관리화면
      GC_LEASE.Enabled  := False;      // 리스관리
      GC_OEC.Enabled    := False;      // 차입금관리
      GC_TAX.Enabled    := False;      // 세금계산서관리
      GC_TAX1.Enabled   := False;      // 계산서관리
      GC_CREDIT.Enabled := False;      // 신용카드관리

      sbt_GC1101S.Enabled := False;
      sbt_GC1220S.Enabled := False;
      sbt_GC1100S.Enabled := False;
      sbt_GC3100S.Enabled := False;
      sbt_GC3200S.Enabled := False;
      sbt_GC3220S.Enabled := False;
   end;
}

   // 2020.04.07 원무팀이 아닌 경우 회계관리 주요 입력 권한 막음
   if (s_DEPT_CD <> '22BB') then
   begin
      GC_BASE.Enabled   := False;      // 기본정보
      GC_SLIP.Enabled   := False;      // 결의관리
      GC_SEARCH.Enabled := False;      // 결의조회
      GC_SAVE.Enabled   := False;      // 예금관리
      GC_MONY.Enabled   := False;      // 자금관리
      GC_Result.Enabled := True;       // 결산관리
      GC2100.Enabled    := False;      // 결산관리화면
      GC_LEASE.Enabled  := False;      // 리스관리
      GC_OEC.Enabled    := False;      // 차입금관리
      GC_TAX.Enabled    := False;      // 세금계산서관리
      GC_TAX1.Enabled   := False;      // 계산서관리
      GC_CREDIT.Enabled := False;      // 신용카드관리

      sbt_GC1101S.Enabled := False;
      sbt_GC1220S.Enabled := False;
      sbt_GC1100S.Enabled := False;
      sbt_GC3100S.Enabled := False;
      sbt_GC3200S.Enabled := False;
      sbt_GC3220S.Enabled := False;
   end ;
   if (s_UserID = '2024242') then          //2024.04.25 정창우 과장님만 보이게 변경.
   begin
      GC_BASE.Enabled   := True;      // 기본정보
      GC_SLIP.Enabled   := True;      // 결의관리
      GC_SEARCH.Enabled := True;      // 결의조회
      GC_SAVE.Enabled   := True;      // 예금관리
      GC_MONY.Enabled   := True;      // 자금관리
      GC_Result.Enabled := True;       // 결산관리
      GC2100.Enabled    := True;      // 결산관리화면
      GC_LEASE.Enabled  := True;      // 리스관리
      GC_OEC.Enabled    := True;      // 차입금관리
      GC_TAX.Enabled    := True;      // 세금계산서관리
      GC_TAX1.Enabled   := True;      // 계산서관리
      GC_CREDIT.Enabled := True;      // 신용카드관리

      sbt_GC1101S.Enabled := True;
      sbt_GC1220S.Enabled := True;
      sbt_GC1100S.Enabled := True;
      sbt_GC3100S.Enabled := True;
      sbt_GC3200S.Enabled := True;
      sbt_GC3220S.Enabled := True;
   end;

   // 공통코드화면 운영자한테만 열어줌..(04-09-13)
   //if (Copy(s_UserID, 1, 2) <> 'US') then
   //   GC9020.Visible := False
   //else
   //   GC9020.Visible := True;

   Self.Top := 0;
   Self.Left := 0;
   sSerDateTime := GetSysDate;                    // 서버의 현재일시을 변수에 Set
   SetPCSystemTime(StrToDateTime(sSerDateTime));  // Client PC의 날짜를 서버의 날짜로 Setting
   GetSysDateVar;                                 // 날짜변수설정.
   SetDateTimeFormat;                             // 2001-11-08삭제취소날짜형식변경  YYYY-MM-DD
   GC1000S.WindowState := wsMaximized;
end;

//리스정산내역관리

procedure TGC1000S.GC3430Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3430S), TGC3430S, Sender);
end;

//종료

procedure TGC1000S.m_CloseClick(Sender: TObject);
begin
   Close;
end;

//급여 자동결의관리

procedure TGC1000S.N15Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1520S), TGC1520S, Sender);
end;

// 결의관리

procedure TGC1000S.sbt_GC1101SClick(Sender: TObject);
begin
   GC1101Click(GC1101);
end;

// 지출확인처리

procedure TGC1000S.sbt_GC1220SClick(Sender: TObject);
begin
   GC1220Click(GC1220);
end;

//계단식배열

procedure TGC1000S.m_CascadeClick(Sender: TObject);
begin
   Cascade;
end;

//수직배열

procedure TGC1000S.m_VerticalClick(Sender: TObject);
begin
   TileMode := tbVertical;
   Tile;
end;

//수평배열

procedure TGC1000S.m_HorizontalClick(Sender: TObject);
begin
   TileMode := tbHorizontal;
   Tile;
end;

//아이콘정렬

procedure TGC1000S.m_ArrangeIconsClick(Sender: TObject);
begin
   ArrangeIcons;
end;

//창닫기

procedure TGC1000S.m_CloseAllClick(Sender: TObject);
var
   i: Integer;
begin
   with GC1000S do
   begin
      for i := MDIChildCount - 1 downto 0 do
         MDIChildren[i].Close;
   end;
end;

//결산전표조회

procedure TGC1000S.sbt_GC1100SClick(Sender: TObject);
begin
   GC1100Click(GC1100);
end;

//계정과목

procedure TGC1000S.GC9000Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC9000S), TGC9000S, Sender);
end;

//거래처관리

procedure TGC1000S.GC9010Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC9010S), TGC9010S, Sender);
end;

//결의관리

procedure TGC1000S.GC1101Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1101S), TGC1101S, Sender);
end;

//물건비예정관리

procedure TGC1000S.GC1210Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1210S), TGC1210S, Sender);
end;

//지출확인처리

procedure TGC1000S.GC1220Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1220S), TGC1220S, Sender);
end;

//매입처원장조회

procedure TGC1000S.GC1230Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1230S), TGC1230S, Sender);
end;

procedure TGC1000S.GC1231Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1231S), TGC1231S, Sender);
end;

//결산전표조회

procedure TGC1000S.GC1100Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1100S), TGC1100S, Sender);
end;

//리스기본정보관리

procedure TGC1000S.GC3410Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC3410S), TGC3410S, Sender);
end;

//리스상환계획등록

procedure TGC1000S.GC3420Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC3420S), TGC3420S, Sender);
end;

//세금계산서등록

procedure TGC1000S.GC4100Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC4100S), TGC4100S, Sender);
end;

//권별세금계산서조회

procedure TGC1000S.GC4300Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC4300S), TGC4300S, Sender);
end;

// 검수입고분대체관리

procedure TGC1000S.GC1250Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1250S), TGC1250S, Sender);
end;

// 검수입고자료생성

procedure TGC1000S.GC1240Click(Sender: TObject);
begin
  // 검수입고자료 생성
  CreateChildForm(TForm(GC1240S), TGC1240S, Sender);
end;

{**********************************결산관리************************************}
// 법인세관리

procedure TGC1000S.GC3250Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3250S), TGC3250S, Sender);
end;

// 예금기본정보관리

procedure TGC1000S.GC3100Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3100S), TGC3100S, Sender);
end;

// 예금해지관리

procedure TGC1000S.GC3120Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3120S), TGC3120S, Sender);
end;

// 미수이자관리

procedure TGC1000S.GC3140Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3140S), TGC3140S, Sender);
end;

// 예금대체결의서

procedure TGC1000S.GC3130Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3130S), TGC3130S, Sender);
end;

// 예금내역조회

procedure TGC1000S.GC3110Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3110S), TGC3110S, Sender);
end;

// 예금거래내역조회

procedure TGC1000S.GC3150Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3150S), TGC3150S, Sender);
end;

// 각종예금현황조회

procedure TGC1000S.GC3170Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3170S), TGC3170S, Sender);
end;

// 일별자금원천관리대장조회

procedure TGC1000S.GC3160Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3160S), TGC3160S, Sender);
end;

// 자금수지일(월)보조회

procedure TGC1000S.GC3200Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3200S), TGC3200S, Sender);
end;

// 자금별예금현황조회

procedure TGC1000S.GC3210Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3210S), TGC3210S, Sender);
end;

// 일별자금운용계획관리

procedure TGC1000S.GC3220Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3220S), TGC3220S, Sender);
end;

// 자금지출예정관리

procedure TGC1000S.GC3230Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3230S), TGC3230S, Sender);
end;

// 분개장조회

procedure TGC1000S.GC1900_1Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1900S1), TGC1900S1, Sender);
end;

// 보조부조회

procedure TGC1000S.GC1900_4Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1900S4), TGC1900S4, Sender);
end;

// 총계정원장조회

procedure TGC1000S.GC1900_3Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1900S3), TGC1900S3, Sender);
end;

// 결산자료생성/결산관리

procedure TGC1000S.GC2100Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC2100S), TGC2100S, Sender);
end;

// 재무제표출력

procedure TGC1000S.GC2200Click(Sender: TObject);
begin
     CreateChildForm(TForm(GC2200S), TGC2200S, Sender);
end;

procedure TGC1000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

//각종보고서 출력

procedure TGC1000S.GC3190Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3190S), TGC3190S, Sender);
end;

//세금계산서 합계표

procedure TGC1000S.GC4500Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC4500S), TGC4500S, Sender);
end;

//세금계산서-레포트 출력

procedure TGC1000S.GC4600Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC4600S), TGC4600S, Sender);
end;

//유형자산 감가상각 결의관리

procedure TGC1000S.GC1560Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1560S), TGC1560S, Sender);
end;

//고정자산 입고자료생성

procedure TGC1000S.GC1260Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1260S), TGC1260S, Sender);
end;

//차입금기본정보관리

procedure TGC1000S.GC3510Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3510S), TGC3510S, Sender);
end;

//차입금상환계획관리

procedure TGC1000S.GC3520Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3520S), TGC3520S, Sender);
end;
//차입금상환내역현황

procedure TGC1000S.GC3530Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3530S), TGC3530S, Sender);
end;

//공통코드관리

procedure TGC1000S.GC9020Click(Sender: TObject);
begin
//   CreateChildForm(TForm(GC9020S), TGC9020S, Sender);
   CreateChildForm(TForm(GC9025S), TGC9025S, Sender);
end;

//일일의료수입현황

procedure TGC1000S.GC1140Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1140S), TGC1140S, Sender);
end;

//재고자산 불출결의관리

procedure TGC1000S.GC1530Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1530S), TGC1530S, Sender);
end;

procedure TGC1000S.GC1142Click(Sender: TObject);
begin
end;

//리스상환내역

procedure TGC1000S.GC8500Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8500S), TGC8500S, Sender);
end;

// 차입금상환내역

procedure TGC1000S.GC8600Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8600S), TGC8600S, Sender);
end;

procedure TGC1000S.GC1270Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1270S), TGC1270S, Sender);
end;

procedure TGC1000S.X1Click(Sender: TObject);
begin
   Close;
end;

procedure TGC1000S.GC1900_5Click(Sender: TObject);
begin
  CreateChildForm(TForm(GC1900S5), TGC1900S5, Sender);
end;

procedure TGC1000S.sbt_GC3100SClick(Sender: TObject);
begin
   GC3100Click(GC3100);
end;

procedure TGC1000S.sbt_GC3200SClick(Sender: TObject);
begin
   GC3200Click(GC3200);
end;

procedure TGC1000S.sbt_GC3220SClick(Sender: TObject);
begin
   GC3220Click(GC3220);
end;

procedure TGC1000S.sbt_GC1900S1Click(Sender: TObject);
begin
   GC1900_1Click(GC1900_1);
end;

procedure TGC1000S.sbt_GC1900S4Click(Sender: TObject);
begin
   GC1900_4Click(GC1900_4)
end;

procedure TGC1000S.sbt_GC1900S3Click(Sender: TObject);
begin
   GC1900_3Click(GC1900_3);
end;

// 가맹점관리

procedure TGC1000S.GC8107Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8107S), TGC8107S, Sender);
end;

// 수수료확인관리

procedure TGC1000S.GC1280Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1280S), TGC1280S, Sender);
end;

// 자금수지일보등록

procedure TGC1000S.GC3200N2Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC3200S2), TGC3200S2, Sender);
end;

procedure TGC1000S.FormCreate(Sender: TObject);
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
      //RegisterMyQRPreview;
      RegisterMyQRPreview(@QRCompositeReport1);
   except
   end;

   if (servername = 'SNUDH') then begin
   //if DataBaseString_Returnn_Value = 'jmis' then begin
      lbl_EnvCaption.Caption := '시스템 운영 환경입니다' + #13 + 'DataBase Name is ' + GCCmnDMS.ADOConnection1.DefaultDatabase;
      lbl_EnvCaption.Font.Color := clGreen;
   end
   else
   begin
      lbl_EnvCaption.Caption := '개발및 테스트 환경입니다.일반 사용자에게 이 메시지가 보이는 경우 전산 담당자에게 문의하세요.';
      lbl_EnvCaption.Font.Color := clRed;
   end;

   try
      sb_main.Panels.Items[1].Text := 'Login ' + s_UserNM + ' 【' + s_UserID + '】' + s_Dept_Nm + '(' + s_DEPT_CD + ')';
      sb_main.Panels.Items[3].Text := 'LastUpdate:' + DateTimeToStr(FileDateToDateTime(FileAge(ParamStr(0))));
   except
   end;
end;

// 계산서등록

procedure TGC1000S.GC6100Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC6100S), TGC6100S, Sender);
end;

// 권별 계산서 조회

procedure TGC1000S.GC6300Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC6300S), TGC6300S, Sender);
end;

// 계산서 합계표

procedure TGC1000S.GC6500Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC6500S), TGC6500S, Sender);
end;

// 계산서관련 레포트 출력

procedure TGC1000S.GC6600Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC6600S), TGC6600S, Sender);
end;

// 비용계정검수입고자료생성

procedure TGC1000S.GC1290Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1290S), TGC1290S, Sender);
end;

procedure TGC1000S.sp_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGC1000S.GC8108Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC8108S), TGC8108S, Sender);
end;

procedure TGC1000S.sp_CloseClick(Sender: TObject);
begin
   if Assigned(ActiveMDIChild) then
      ActiveMDIChild.Close;
end;

procedure TGC1000S.N1Click(Sender: TObject);
begin
   if Assigned(frmBoard) then
      frmBoard.Close
   else
      CreateChildForm(TForm(frmBoard), TfrmBoard, Sender);
end;

procedure TGC1000S.SpeedButton1Click(Sender: TObject);
begin
   self.N1.Click;
end;

procedure TGC1000S.GridTitleClick(Column: TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC1000S.GCRATIOClick(Sender: TObject);
begin
   CreateChildForm(TForm(GC9004S), TGC9004S, Sender);
end;

procedure TGC1000S.GC_GREDITMNGClick(Sender: TObject);
begin
   CreateChildForm(TForm(GC8399S), TGC8399S, Sender);
end;

procedure TGC1000S.GC_GREDITPRTClick(Sender: TObject);
begin
   CreateChildForm(TForm(GC8301S), TGC8301S, Sender);
end;

procedure TGC1000S.VerCheckTimerTimer(Sender: TObject);
begin
   self.sb_main.Panels.Items[1].Text := datetimetostr(now);
   Refresh;
end;

(* --------------------------------- *)
(* ---------잠금기능---------------- *)
(* --------------------------------- *)

procedure TGC1000S.SpeedButton2Click(Sender: TObject);
begin
   self.Hint := inputbox('잠금 비밀번호', '비밀번호를 입력하십시오.', '');
   if not SameText(Trim(self.Hint), EmptyStr) then
   begin
      if not Assigned(frmLock) then
         frmLock := TfrmLock.Create(nil);

      frmLock.Show;
   end;
end;

procedure TGC1000S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   Canclose := not Assigned(frmLock);
end;

(* --------------------------------- *)
(* ---------잠금기능---------------- *)
(* --------------------------------- *)

procedure TGC1000S.N8Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1102S), TGC1102S, Sender);
end;

procedure TGC1000S.N11Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC2201S), TGC2201S, Sender);
end;

procedure TGC1000S.N16Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC2101S), TGC2101S, Sender);
end;

procedure TGC1000S.N22Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1255S), TGC1255S, Sender);
end;

procedure TGC1000S.N24Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1281S), TGC1281S, Sender);
end;

procedure TGC1000S.GC9003Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC9003S), TGC9003S, Sender);
end;

procedure TGC1000S.GC1900_7Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1900S7), TGC1900S7, Sender);
end;

procedure TGC1000S.N110Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC9030S), TGC9030S, Sender);
end;

procedure TGC1000S.GC1900_8Click(Sender: TObject);
begin
   CreateChildForm(TForm(GC1900S8), TGC1900S8, Sender);
end;

procedure TGC1000S.Adv1Click(Sender: TObject);
begin
     //
     //
     //
     CreateChildForm(TForm(GCFAUTOOCS), TGCFAUTOOCS, Sender);
     
end;

end.

