unit Main;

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
   Menus,
   ComCtrls,
   ExtCtrls,
   StdCtrls,
   Buttons,
   ToolWin,
   ActnList,
   ImgList,
   ShellAPI,
   QRPrev,
   QuickRpt,
   QRPrntr, VerCheckTimer;

type

   // 게시판을 띄운다.
   TShowPOSF = procedure(userid, passwd: string; var coen: string); StdCall; //우편함
   EDLLLoadError = class(Exception); //ERORR CHECK

   TGMAIN = class(TForm)
      MainMenu1: TMainMenu;
      N3: TMenuItem;
      N8: TMenuItem;
      N235: TMenuItem;
      N236: TMenuItem;
      N239: TMenuItem;
      N240: TMenuItem;
      N241: TMenuItem;
      N242: TMenuItem;
      N243: TMenuItem;
      N244: TMenuItem;
      N245: TMenuItem;
      StatusBar1: TStatusBar;
      File1: TMenuItem;
      X1: TMenuItem;
      N2: TMenuItem;
      N5: TMenuItem;
      N6: TMenuItem;
      N7: TMenuItem;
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
      N27: TMenuItem;
      N28: TMenuItem;
      N29: TMenuItem;
      N30: TMenuItem;
      N31: TMenuItem;
      N32: TMenuItem;
      N33: TMenuItem;
      N34: TMenuItem;
      LIST2: TMenuItem;
      N35: TMenuItem;
      N36: TMenuItem;
      N37: TMenuItem;
      N38: TMenuItem;
      N39: TMenuItem;
      N40: TMenuItem;
      N41: TMenuItem;
      N42: TMenuItem;
      N43: TMenuItem;
      N44: TMenuItem;
      N1: TMenuItem;
      N4: TMenuItem;
      N45: TMenuItem;
      N46: TMenuItem;
      N47: TMenuItem;
      N48: TMenuItem;
      N49: TMenuItem;
      N50: TMenuItem;
      N51: TMenuItem;
      N52: TMenuItem;
      N53: TMenuItem;
      N54: TMenuItem;
      N55: TMenuItem;
      N56: TMenuItem;
      N59: TMenuItem;
      N60: TMenuItem;
      N61: TMenuItem;
      ImageList1: TImageList;
      ActionList1: TActionList;
      Action1: TAction;
      Action2: TAction;
      Action3: TAction;
      Action4: TAction;
      Action5: TAction;
      Action6: TAction;
      Action7: TAction;
      Action8: TAction;
      Action9: TAction;
      Action10: TAction;
      Action11: TAction;
      Action12: TAction;
      Action13: TAction;
      N62: TMenuItem;
      ezHospital1: TMenuItem;
      N58: TMenuItem;
      N63: TMenuItem;
      N64: TMenuItem;
      N65: TMenuItem;
      N66: TMenuItem;
      N67: TMenuItem;
      menuExe: TMenuItem;
      N57: TMenuItem;
      Timer1: TTimer;
      QRCompositeReport1: TQRCompositeReport;
    lbl_EnvCaption: TLabel;
    Version0811101: TMenuItem;
    Version0811281: TMenuItem;

      procedure N235Click(Sender: TObject);
      procedure N236Click(Sender: TObject);
      procedure N239Click(Sender: TObject);
      procedure N240Click(Sender: TObject);
      procedure N241Click(Sender: TObject);
      procedure N242Click(Sender: TObject);
      procedure N243Click(Sender: TObject);
      procedure N244Click(Sender: TObject);
      procedure X1Click(Sender: TObject);

      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormCreate(Sender: TObject);
      procedure FormDestroy(Sender: TObject);

      {    procedure N20Click(Sender: TObject);
          procedure N43Click(Sender: TObject);
          procedure N19Click(Sender: TObject);
          procedure N9Click(Sender: TObject);
          procedure N10Click(Sender: TObject);
          procedure N11Click(Sender: TObject);
          procedure N12Click(Sender: TObject);
          procedure N13Click(Sender: TObject);
          procedure N33Click(Sender: TObject);
          procedure N14Click(Sender: TObject);
          procedure N239Click(Sender: TObject);
          procedure LIST2Click(Sender: TObject);
          procedure N1Click(Sender: TObject);
          procedure N4Click(Sender: TObject);
          procedure N61Click(Sender: TObject);
          procedure N35Click(Sender: TObject);
        }
      procedure N22Click(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure N4Click(Sender: TObject);
      procedure N9Click(Sender: TObject);
      procedure N10Click(Sender: TObject);
      procedure N11Click(Sender: TObject);
      procedure N12Click(Sender: TObject);
      procedure N13Click(Sender: TObject);
      procedure N14Click(Sender: TObject);
      procedure N15Click(Sender: TObject);
      procedure N16Click(Sender: TObject);
      procedure N17Click(Sender: TObject);
      procedure N24Click(Sender: TObject);
      procedure N18Click(Sender: TObject);
      procedure N19Click(Sender: TObject);
      procedure N20Click(Sender: TObject);
      procedure N21Click(Sender: TObject);
      procedure N23Click(Sender: TObject);
      procedure N25Click(Sender: TObject);
      procedure N26Click(Sender: TObject);
      procedure N27Click(Sender: TObject);
      procedure N28Click(Sender: TObject);
      procedure N29Click(Sender: TObject);
      procedure N30Click(Sender: TObject);
      procedure N31Click(Sender: TObject);
      procedure N32Click(Sender: TObject);
      procedure N33Click(Sender: TObject);
      procedure N34Click(Sender: TObject);
      procedure LIST2Click(Sender: TObject);
      procedure N245Click(Sender: TObject);
      procedure N43Click(Sender: TObject);
      procedure N44Click(Sender: TObject);
      procedure N35Click(Sender: TObject);
      procedure N36Click(Sender: TObject);
      procedure N37Click(Sender: TObject);
      procedure N38Click(Sender: TObject);
      procedure N39Click(Sender: TObject);
      procedure N40Click(Sender: TObject);
      procedure N41Click(Sender: TObject);
      procedure N42Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure N45Click(Sender: TObject);
      procedure N46Click(Sender: TObject);
      procedure N55Click(Sender: TObject);
      procedure N56Click(Sender: TObject);
      procedure N57Click(Sender: TObject);
      procedure N61Click(Sender: TObject);
      procedure N62Click(Sender: TObject);
      procedure ezHospital1Click(Sender: TObject);
      procedure N63Click(Sender: TObject);
      procedure N64Click(Sender: TObject);
      procedure N65Click(Sender: TObject);
      procedure N66Click(Sender: TObject);
      procedure N67Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure menuExeClick(Sender: TObject);
      procedure VerCheckTimerTimer(Sender: TObject);

   private
      { Private declarations }
   public

      { Public declarations }
   end;

var
   GMAIN: TGMAIN;
implementation

uses
   DBT0,
   DBT1,
   GE3406T0,
   GE2301T0,
   GE3405T0,
   GE3301T0,
   GE3302T0,
   GE3303T0,
   GE3304T0,
   GE3305T0,
   GE3511T0,
   GE3307T0,
   GE8201T0,
   GE3513T0,
   GE3110T0,
   GE3111T0,
   GE8116T0,
   GE3313T0,
   GE3101T0,
   GE3103T0,
   GE2302T0,
   GE3109T0,
   GE3112T0,
   GE3306T0,
   GE8207T0,
   GE8105T0,
   GE8106T0,
   GE8202T0,
   GE8203T0,
   GE8301T0,
   GE8302T0,
   GE8303T0,
   GE8304T0,
   GE8108T0,
   GE3507T0,
   GE3508T0,
   GE3509T0,
   GE3510T0,
   GE3512T0,
   GE3512T1,
   GE3102T0,
   GE3104T0,
   GE3105T0,
   GE3106T0,
   GE3107T0,
   GE3108T0,
   GE3410T0,
   GE3411T0,
   GE3401T0,
   GE3503T0,
   GE3403T0,
   GE3501T0,
   GE3502T0,
   GE3504T0,
   GE3505T0,
   GeFunc,
   GeCommon,
   uBoard,
   uAppEvents,
   myQRPrev;

{$R *.DFM}

//------------------------ 구매요구관리 -------------------------//

procedure TGMAIN.N35Click(Sender: TObject);
begin
   CreateChildForm(TForm(GE3101S0), TGE3101S0, Sender);
end;

procedure TGMAIN.N36Click(Sender: TObject);
begin // 품의대상 선택 / 품의
   CreateChildForm(TForm(GE3103S0), TGE3103S0, Sender);
end;

procedure TGMAIN.N37Click(Sender: TObject);
begin // 내자 입찰예정 가격자료 등록(약품)
   CreateChildForm(TForm(GE3104S0), TGE3104S0, Sender);
end;

procedure TGMAIN.N38Click(Sender: TObject);
begin // 내/외자 입찰예정 가격자료 등록(일반)
   CreateChildForm(TForm(GE3105S0), TGE3105S0, Sender);
end;

procedure TGMAIN.N39Click(Sender: TObject);
begin // 응찰 업체 별 보증금 등록
   CreateChildForm(TForm(GE3106S0), TGE3106S0, Sender);
end;

procedure TGMAIN.N40Click(Sender: TObject);
begin // 응찰 업체 별 응찰가 등록
   CreateChildForm(TForm(GE3107S0), TGE3107S0, Sender);
end;

procedure TGMAIN.N41Click(Sender: TObject);
begin // 응찰 업체 별 낙찰가 등록
   CreateChildForm(TForm(GE3108S0), TGE3108S0, Sender);
end;

procedure TGMAIN.N42Click(Sender: TObject);
begin // 계약 내용 관리
   CreateChildForm(TForm(GE3109S0), TGE3109S0, Sender);
end;

procedure TGMAIN.N1Click(Sender: TObject);
begin // 물품구입 품의서 조회 / 출력
   CreateChildForm(TForm(GE3110S0), TGE3110S0, Sender);
end;

procedure TGMAIN.N4Click(Sender: TObject);
begin // 수의계약 품의서 조회 / 출력
   CreateChildForm(TForm(GE3111S0), TGE3111S0, Sender);
end;

procedure TGMAIN.N45Click(Sender: TObject);
begin // 계약 통지서 조회 / 출력
   CreateChildForm(TForm(GE3112S0), TGE3112S0, Sender);
end;

procedure TGMAIN.N57Click(Sender: TObject);
begin
   CreateChildForm(TForm(frmBoard), TfrmBoard, Sender);
end;
//-------------------------- 외자관리 ------------------------//

procedure TGMAIN.N9Click(Sender: TObject);
begin // 지출결의서 관리
   CreateChildForm(TForm(GE3301S0), TGE3301S0, Sender);
end;

procedure TGMAIN.N10Click(Sender: TObject);
begin // 전도금 지출결의서 관리
   CreateChildForm(TForm(GE3302S0), TGE3302S0, Sender);
end;

procedure TGMAIN.N11Click(Sender: TObject);
begin // 전도금 정산보고서 관리
   CreateChildForm(TForm(GE3303S0), TGE3303S0, Sender);
end;

procedure TGMAIN.N12Click(Sender: TObject);
begin // 수입 결의서 관리
   CreateChildForm(TForm(GE3304S0), TGE3304S0, Sender);
end;

procedure TGMAIN.N13Click(Sender: TObject);
begin // 대체 결의서 관리
   CreateChildForm(TForm(GE3305S0), TGE3305S0, Sender);
end;

procedure TGMAIN.N14Click(Sender: TObject);
begin // 외자계약 지출결의 조회
   CreateChildForm(TForm(GE3307S0), TGE3307S0, Sender);
end;

procedure TGMAIN.N15Click(Sender: TObject);
begin // 외자계약 관리대장 출력
   CreateChildForm(TForm(GE3313S0), TGE3313S0, Sender);
end;
//----------------------------- 조회 ---------------------------//

procedure TGMAIN.N43Click(Sender: TObject);
begin // 구매요구 진행현황 조회
   CreateChildForm(TForm(GE3306S0), TGE3306S0, Sender);
end;

procedure TGMAIN.N44Click(Sender: TObject);
begin // 구매요구 번호 별 진행현황 조회
   CreateChildForm(TForm(GE2301S0), TGE2301S0, Sender);
end;

procedure TGMAIN.N16Click(Sender: TObject);
begin // 응찰 업체 별 조회
   CreateChildForm(TForm(GE3401S0), TGE3401S0, Sender);
   GE3401S0.PageControl1.ActivePage := GE3401S0.TabSheet1;
end;

procedure TGMAIN.N17Click(Sender: TObject);
begin // 응찰 물품 별 조회
   CreateChildForm(TForm(GE3401S0), TGE3401S0, Sender);
   GE3401S0.PageControl1.ActivePage := GE3401S0.TabSheet2;
end;

procedure TGMAIN.N24Click(Sender: TObject);
begin // 낙찰 업체 별 조회
   CreateChildForm(TForm(GE3403S0), TGE3403S0, Sender);
   GE3403S0.PageControl1.ActivePage := GE3403S0.TabSheet1;
end;

procedure TGMAIN.N18Click(Sender: TObject);
begin // 낙찰 물품 별 조회
   CreateChildForm(TForm(GE3403S0), TGE3403S0, Sender);
   GE3403S0.PageControl1.ActivePage := GE3403S0.TabSheet2;
end;

procedure TGMAIN.N20Click(Sender: TObject);
begin // 지정업체 계약사항 조회
   CreateChildForm(TForm(GE3406S0), TGE3406S0, Sender);
end;

procedure TGMAIN.N21Click(Sender: TObject);
begin // 계약이행 및 체결 현황 조회
   CreateChildForm(TForm(GE2302S0), TGE2302S0, Sender);
end;

procedure TGMAIN.N22Click(Sender: TObject);
begin // 내자 입찰예정 가격자료조회(약품)
   CreateChildForm(TForm(GE3410S0), TGE3410S0, Sender);
end;

procedure TGMAIN.N23Click(Sender: TObject);
begin // 내/외자 입찰예정 가격자료조회(일반)
   CreateChildForm(TForm(GE3411S0), TGE3411S0, Sender);
end;

procedure TGMAIN.N19Click(Sender: TObject);
begin // 종전단가 정보 조회
   CreateChildForm(TForm(GE3405S0), TGE3405S0, Sender);
end;
//---------------------------- 출 력 ----------------------------//

procedure TGMAIN.N25Click(Sender: TObject);
begin // 입찰 참가원 명부 출력
   CreateChildForm(TForm(GE3501S0), TGE3501S0, Sender);
end;

procedure TGMAIN.N26Click(Sender: TObject);
begin // 입찰 업체 입찰조서 출력
   CreateChildForm(TForm(GE3502S0), TGE3502S0, Sender);
end;

procedure TGMAIN.N27Click(Sender: TObject);
begin // 응찰 업체 입찰 별 출력
   CreateChildForm(TForm(GE3503S0), TGE3503S0, Sender);
end;

procedure TGMAIN.N55Click(Sender: TObject);
begin // 폼목 별 낙찰자 목록 출력
   CreateChildForm(TForm(GE3504S0), TGE3504S0, Sender);
end;

procedure TGMAIN.N28Click(Sender: TObject);
begin // 낙찰 물품별 업체 별 출력
   CreateChildForm(TForm(GE3505S0), TGE3505S0, Sender);
end;

procedure TGMAIN.N56Click(Sender: TObject);
begin // 입찰 별 품목 별 응찰 목록
   CreateChildForm(TForm(GE3505S0), TGE3505S0, Sender);
end;

procedure TGMAIN.N29Click(Sender: TObject);
begin // 구매요구 접수대장 출력
   CreateChildForm(TForm(GE3507S0), TGE3507S0, Sender);
end;

procedure TGMAIN.N30Click(Sender: TObject);
begin // 계약 대장 출력
   CreateChildForm(TForm(GE3508S0), TGE3508S0, Sender);
end;

procedure TGMAIN.N31Click(Sender: TObject);
begin // 업체 별 집계표 계약현황
   CreateChildForm(TForm(GE3509S0), TGE3509S0, Sender);
end;

procedure TGMAIN.N32Click(Sender: TObject);
begin // 업체별 계약 명세 출력
   CreateChildForm(TForm(GE3510S0), TGE3510S0, Sender);
end;

procedure TGMAIN.N33Click(Sender: TObject);
begin // 제조회사 별 계약명세 출력
   CreateChildForm(TForm(GE3511S0), TGE3511S0, Sender);
end;

procedure TGMAIN.N34Click(Sender: TObject);
begin // 미 계약 명세 출력(I)
   CreateChildForm(TForm(GE3512S0), TGE3512S0, Sender);
end;

procedure TGMAIN.N62Click(Sender: TObject);
begin // 미 계약 공통 출력(II)
   CreateChildForm(TForm(GE3512S1), TGE3512S1, Sender);
end;

procedure TGMAIN.LIST2Click(Sender: TObject);
begin // 계정 별 계약 LIST출력
   CreateChildForm(TForm(GE3513S0), TGE3513S0, Sender);
end;
//-------------------------- 공통 관리 --------------------------//

procedure TGMAIN.N2Click(Sender: TObject);
begin // 거래처 명 조회
   CreateChildForm(TForm(GE8207S0), TGE8207S0, Sender);
end;

procedure TGMAIN.N235Click(Sender: TObject);
begin // 거래처 관리
   CreateChildForm(TForm(GE8105S0), TGE8105S0, Sender);
end;

procedure TGMAIN.N236Click(Sender: TObject);
begin // 제조회사 관리
   CreateChildForm(TForm(GE8106S0), TGE8106S0, Sender);
end;

procedure TGMAIN.N239Click(Sender: TObject);
begin // 물품 조회
   CreateChildForm(TForm(GE8201S0), TGE8201S0, Sender);
end;

procedure TGMAIN.N240Click(Sender: TObject);
begin // 공급처 조회
   CreateChildForm(TForm(GE8202S0), TGE8202S0, Sender);
end;

procedure TGMAIN.N241Click(Sender: TObject);
begin // 제조회사 조회
   CreateChildForm(TForm(GE8203S0), TGE8203S0, Sender);
end;

procedure TGMAIN.N242Click(Sender: TObject);
begin // 물품 대장
   CreateChildForm(TForm(GE8301S0), TGE8301S0, Sender);
end;

procedure TGMAIN.N243Click(Sender: TObject);
begin // 약품대장
   CreateChildForm(TForm(GE8302S0), TGE8302S0, Sender);
end;

procedure TGMAIN.N244Click(Sender: TObject);
begin // 거래처 대장
   CreateChildForm(TForm(GE8303S0), TGE8303S0, Sender);
end;

procedure TGMAIN.N245Click(Sender: TObject);
begin // 제조회사 대장
   CreateChildForm(TForm(GE8304S0), TGE8304S0, Sender);
end;

procedure TGMAIN.N46Click(Sender: TObject);
begin // 선정회사 관리
   CreateChildForm(TForm(GE8108S0), TGE8108S0, Sender);
end;

procedure TGMAIN.N61Click(Sender: TObject);
begin // 종전 단가 정보 관리
   CreateChildForm(TForm(GE8116S0), TGE8116S0, Sender);
end;
//---------------------------------------------------------------//

{
procedure TGMAIN.X1Click(Sender: TObject);
begin
   close;
end;
 }

procedure TGMAIN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := Cafree;
end;

procedure TGMAIN.FormCreate(Sender: TObject);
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

   // myQRPrev로 대체함.
   // RegisterPreviewClass(TQRQRPPreviewInterface);

   //   rv := dce_setenv('..\ENV\ge0_t_01.env', nil, nil);

   StatusBar1.Panels.Items[2].Text := 'LastUpdate:' + DateTimeToStr(FileDateToDateTime(FileAge(ParamStr(0))));

end;

procedure TGMAIN.FormDestroy(Sender: TObject);
begin
   //   dce_close_env();
end;
{
procedure TGMAIN.F11Click(Sender: TObject);
begin
   FunctionKey(vk_F1, GMAIN);
end;

procedure TGMAIN.F101Click(Sender: TObject);
begin
   FunctionKey(vk_F10, GMAIN);
end;
}

procedure TGMAIN.X1Click(Sender: TObject);
begin
   close;
end;

procedure TGMAIN.ezHospital1Click(Sender: TObject);
begin // ez Hohspital 전송내역조회
   CreateChildForm(TForm(GE3102S0), TGE3102S0, Sender);
end;

procedure TGMAIN.N63Click(Sender: TObject);
begin
   Cascade;
end;

procedure TGMAIN.N64Click(Sender: TObject);
begin
   TileMode := tbVertical;
   Tile;
end;

procedure TGMAIN.N65Click(Sender: TObject);
begin
   TileMode := tbHorizontal;
   Tile;
end;

procedure TGMAIN.N66Click(Sender: TObject);
begin
   ArrangeIcons;
end;

procedure TGMAIN.N67Click(Sender: TObject);
var
   i: Integer;
begin
   with GMAIN do
   begin
      for i := MDIChildCount - 1 downto 0 do
         MDIChildren[i].Close;
   end;
end;

procedure TGMAIN.FormShow(Sender: TObject);
begin
//   LoadUpdateCheckInfo(VerCheckTimer);
{
   if SameText(LowerCase(DM0.ADOConnection1.DefaultDatabase), 'jmis') then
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

   SetUseExecute(s_UserId, menuExe);
}
  if (servername = 'SNUDH') then begin
    self.Caption := self.Caption + ' [운영모드]';
    lbl_EnvCaption.Caption :=
          '시스템 운영 환경입니다' + #13 + 'DataBase Name is '
        + DM0.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clGreen;
  end else
  begin
    self.Caption := self.Caption + ' [테스트모드]';
    lbl_EnvCaption.Caption :=
          '개발및 테스트 환경입니다' + #13 + 'DataBase Name is '
        + DM0.ADOConnection1.DefaultDatabase;
    lbl_EnvCaption.Font.Color := clRed;
  end;

  SetUseExecute(s_UserId, menuExe);



end;

procedure TGMAIN.menuExeClick(Sender: TObject);
begin
   if TMenuItem(Sender).Name = 'menuExe' then
      Exit;
   moveApplication(TMenuItem(Sender).Name);
end;

procedure TGMAIN.VerCheckTimerTimer(Sender: TObject);
begin
   Refresh;
end;

end.

