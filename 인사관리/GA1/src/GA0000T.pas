unit GA0000T;

interface

uses
   Windows, Messages, SysUtils, Classes , Graphics, Controls, Forms  , Dialogs,
   Menus  , Grids   , Db      , DBCtrls , StdCtrls, Mask    , Buttons,
   DBGrids, ComCtrls, Inifiles, QuickRpt, ToolWin , ImgList , ADODB;

type
   TGA0000S = class(TForm)
      MainMenu1: TMainMenu;
      MenuItem4: TMenuItem;
      MenuItem5: TMenuItem;
      MenuItem7: TMenuItem;
      MenuItem8: TMenuItem;
      MenuItem9: TMenuItem;
      MenuItem11: TMenuItem;
      MenuItem12: TMenuItem;
      MenuItem13: TMenuItem;
      MenuItem14: TMenuItem;
      MenuItem15: TMenuItem;
      MenuItem16: TMenuItem;
      MenuItem17: TMenuItem;
      MenuItem18: TMenuItem;
      MenuItem19: TMenuItem;
      MenuItem20: TMenuItem;
      MenuItem21: TMenuItem;
      MenuItem22: TMenuItem;
      MenuItem23: TMenuItem;
      MenuItem24: TMenuItem;
      MenuItem25: TMenuItem;
      MenuItem38: TMenuItem;
      MenuItem39: TMenuItem;
      MenuItem41: TMenuItem;
      N_1: TMenuItem;
      MenuItem45: TMenuItem;
      MenuItem46: TMenuItem;
      MenuItem53: TMenuItem;
      MenuItem54: TMenuItem;
      MenuItem55: TMenuItem;
      MenuItem56: TMenuItem;
      MenuItem57: TMenuItem;
      MenuItem58: TMenuItem;
      MenuItem59: TMenuItem;
      MenuItem61: TMenuItem;
      MenuItem62: TMenuItem;
      MenuItem108: TMenuItem;
      MenuItem109: TMenuItem;
      MenuItem110: TMenuItem;
      MenuItem111: TMenuItem;
      Window1: TMenuItem;
      N_Tile: TMenuItem;
      N_CasCade: TMenuItem;
      N11: TMenuItem;
      N12: TMenuItem;
      N13: TMenuItem;
      N9: TMenuItem;
      N10: TMenuItem;
      N4: TMenuItem;
      N15: TMenuItem;
      N17: TMenuItem;
      N1111: TMenuItem;
      N188: TMenuItem;
      N2: TMenuItem;
      N7: TMenuItem;
      N6: TMenuItem;
      N8: TMenuItem;
      N16: TMenuItem;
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
      N34: TMenuItem;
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
      N45: TMenuItem;
      N46: TMenuItem;
      N47: TMenuItem;
      N48: TMenuItem;
      N49: TMenuItem;
      N33: TMenuItem;
      N50: TMenuItem;
      N51: TMenuItem;
      N52: TMenuItem;
      N53: TMenuItem;
      N54: TMenuItem;
      N55: TMenuItem;
      N56: TMenuItem;
      N57: TMenuItem;
      N1: TMenuItem;
      N3: TMenuItem;
      N5: TMenuItem;
      N14: TMenuItem;
      N58: TMenuItem;
      N59: TMenuItem;
      N60: TMenuItem;
      N61: TMenuItem;
      N62: TMenuItem;
      N63: TMenuItem;
      N64: TMenuItem;
      N65: TMenuItem;
      N66: TMenuItem;
      N67: TMenuItem;
      N68: TMenuItem;
      N69: TMenuItem;
      N70: TMenuItem;
      N71: TMenuItem;
      N72: TMenuItem;
      D1: TMenuItem;
      N73: TMenuItem;
      N74: TMenuItem;
      N75: TMenuItem;
      N210: TMenuItem;
      N76: TMenuItem;
      N77: TMenuItem;
      StatusBar1: TStatusBar;
      ToolBar1: TToolBar;
      ImageList1: TImageList;
      QRCompositeReport1: TQRCompositeReport;
      SpeedButton1: TSpeedButton;
      SpeedButton2: TSpeedButton;
      ocsmaster1: TMenuItem;
      N78: TMenuItem;
      N79: TMenuItem;
      N80: TMenuItem;
      N81: TMenuItem;
      Button1: TButton;
      Button2: TButton;
      Button3: TButton;
      N310: TMenuItem;
      N82: TMenuItem;
      N83: TMenuItem;
      N84: TMenuItem;
      N85: TMenuItem;
      N87: TMenuItem;
      CAPS1: TMenuItem;
      N86: TMenuItem;
      N88: TMenuItem;
      N89: TMenuItem;
      Button4: TButton;
      n90: TMenuItem;
      N91: TMenuItem;
      N92: TMenuItem;
      CAPS2: TMenuItem;
      N93: TMenuItem;
      N94: TMenuItem;
      Version100317: TMenuItem;
      N96: TMenuItem;
      N97: TMenuItem;
      N99: TMenuItem;
    N211: TMenuItem;
    N95: TMenuItem;

    procedure N116Click(Sender: TObject);
    procedure MenuItem7Click(Sender: TObject);
    procedure MenuItem8Click(Sender: TObject);
    procedure MenuItem9Click(Sender: TObject);
    procedure MenuItem11Click(Sender: TObject);
    procedure MenuItem12Click(Sender: TObject);
    procedure MenuItem14Click(Sender: TObject);
    procedure MenuItem15Click(Sender: TObject);
    procedure MenuItem16Click(Sender: TObject);
    procedure MenuItem19Click(Sender: TObject);
    procedure MenuItem39Click(Sender: TObject);
    procedure MenuItem41Click(Sender: TObject);
    procedure MenuItem21Click(Sender: TObject);
    procedure MenuItem18Click(Sender: TObject);
    procedure MenuItem20Click(Sender: TObject);
    procedure N17Click(Sender: TObject);
    procedure MenuItem23Click(Sender: TObject);
    procedure MenuItem24Click(Sender: TObject);
    procedure MenuItem25Click(Sender: TObject);
    procedure N15Click(Sender: TObject);
    procedure N_1Click(Sender: TObject);
    procedure N188Click(Sender: TObject);
    procedure MenuItem45Click(Sender: TObject);
    procedure MenuItem53Click(Sender: TObject);
    procedure MenuItem54Click(Sender: TObject);
    procedure MenuItem55Click(Sender: TObject);
    procedure N1111Click(Sender: TObject);
    procedure MenuItem57Click(Sender: TObject);
    procedure MenuItem61Click(Sender: TObject);
    procedure MenuItem58Click(Sender: TObject);
    procedure MenuItem59Click(Sender: TObject);
    procedure MenuItem62Click(Sender: TObject);
    procedure N7Click(Sender: TObject);
    procedure MenuItem109Click(Sender: TObject);
    procedure MenuItem110Click(Sender: TObject);
    procedure MenuItem111Click(Sender: TObject);
    procedure N10Click(Sender: TObject);
    procedure N_TileClick(Sender: TObject);
    procedure N_CasCadeClick(Sender: TObject);
    procedure N11Click(Sender: TObject);
    procedure N13Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure N6Click(Sender: TObject);
    procedure N16Click(Sender: TObject);
    procedure N18Click(Sender: TObject);
    procedure N8Click(Sender: TObject);
    procedure N20Click(Sender: TObject);
    procedure N21Click(Sender: TObject);
    procedure N22Click(Sender: TObject);
    procedure N23Click(Sender: TObject);
    procedure N24Click(Sender: TObject);
    procedure N25Click(Sender: TObject);
    procedure N26Click(Sender: TObject);
    procedure N27Click(Sender: TObject);
    procedure N28Click(Sender: TObject);
    procedure N30Click(Sender: TObject);
    procedure N32Click(Sender: TObject);
    procedure N35Click(Sender: TObject);
    procedure N37Click(Sender: TObject);
    procedure N39Click(Sender: TObject);
    procedure N40Click(Sender: TObject);
    procedure N41Click(Sender: TObject);
    procedure N43Click(Sender: TObject);
    procedure N44Click(Sender: TObject);
    procedure N46Click(Sender: TObject);
    procedure N48Click(Sender: TObject);
    procedure N49Click(Sender: TObject);
    procedure N54Click(Sender: TObject);
    procedure N57Click(Sender: TObject);
    procedure N5Click(Sender: TObject);
    procedure N14Click(Sender: TObject);
    procedure N59Click(Sender: TObject);
    procedure N60Click(Sender: TObject);
    procedure N62Click(Sender: TObject);
    procedure N63Click(Sender: TObject);
    procedure N65Click(Sender: TObject);
    procedure N67Click(Sender: TObject);
    procedure N68Click(Sender: TObject);
    procedure N69Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure N72Click(Sender: TObject);
    procedure D1Click(Sender: TObject);
    procedure N73Click(Sender: TObject);
    procedure N74Click(Sender: TObject);
    procedure N75Click(Sender: TObject);
    procedure N210Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ocsmaster1Click(Sender: TObject);
    procedure N79Click(Sender: TObject);
    procedure N80Click(Sender: TObject);
    procedure N81Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure N310Click(Sender: TObject);
    procedure N82Click(Sender: TObject);
    procedure N84Click(Sender: TObject);
    procedure N85Click(Sender: TObject);
    procedure CAPS1Click(Sender: TObject);
    procedure N88Click(Sender: TObject);
    procedure N89Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure n90Click(Sender: TObject);
    procedure N91Click(Sender: TObject);
    procedure N92Click(Sender: TObject);
    procedure N93Click(Sender: TObject);
    procedure N94Click(Sender: TObject);
    procedure N96Click(Sender: TObject);
    procedure N97Click(Sender: TObject);
    procedure N211Click(Sender: TObject);
    procedure N95Click(Sender: TObject);

   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GA0000S: TGA0000S;

implementation

uses
   // 코드관리
    GA0100T // 직종직급코드관리
   ,GA0120T // 위원회코드관리
   ,GA0170T // 근태사유코드관리
   ,GA0900T // 인사공통코드관리
   ,GA0950T // 병역코드관리
   ,GA0160T // 학교코드관리
   ,GA0200T // 사용자관리
   ,GA1000T // 인사기본정보관리
   ,GA1200T // 인물사진정보관리
   ,GA1300T // 성명및주민번호조회
   ,GA1650T // 원내친인척사항관리
   ,GA1250T // 직원조회
   ,GA1400T // 생일자현황
   ,GA9000T // 상근비직원관리
   ,GA9010T // 상근비직원조회
   ,GA1900T // 각종증명서인쇄
   ,GA1800T // 인사통계현황인쇄
   ,GA1850T // 각종인사현황인쇄
   ,GA3000T // 일괄발령
   ,GA3020T // 호봉정기승급대상자관리
   ,GA3050T // 상훈사항일괄입력
   ,GA7900T // 과별겸직교수명단
   ,GA3100T // 발령현황인쇄
   ,GA5200T // 근태사항관리
   ,GA5250T // 근태현황조회
   ,GA5300T // 연간근태현황
   ,GA5900T // 연월차관리
   ,GA5650T // 초과근무확인
   ,GA5750T // 단시간근무자근무시간확인
   ,GA5800T // 근무상황점검표조회
   ,GA5810T // 근무현황인쇄
   ,GA5820T // 근태현황인쇄
   ,GA8000T
   ,GA8001T
   ,GA8010T // 정원현원현황조회
   ,GA8020T // 직종별이직률조회
   ,GA1700T // 위원회관리
   ,GA9800T // 개인정보관리
   ,GA2000T // 채용인원등록
   ,GA2200T // 채용응시자관리
   ,GA2600T // 채용필기시험감독자관리
   ,GA2300T // 채용필기시험성적관리
   ,GA2100T // 채용면접실기위원관리
   ,GA2400T // 채용면접실기성적관리
   ,GA2500T // 채용합격자관리
   ,GA2700T // 임용후보자서열명부조회
   ,GA3060T // 호봉산정
   ,GA2710T // 채용현황인쇄
   ,GA6920T // 고과기준표코드관리
   ,GA6000T // 능력고과자 선정
   ,GA6001T // 상사능력평가자 선정
   ,GA6010T // 능력피고과자조회
   ,GA6100T // 능력고과등급 부여
   ,GA6110T // 능력고과등급 조정
   ,GA6050T // 업적고과자 선정
   ,GA6060T // 업적피고과자 조회
   ,GA6150T // 업적고과등급 부여
   ,GA6160T // 업적고과등급 조정
   ,GA5100T // 부서별근태입력및경조비신청
   ,GA5400T // 부서별초과근무일일명령서입력
   ,GA5600T // 부서별초과근무집계입력
   ,GA5830T // 개인별초과근무현황인쇄
   ,GA5700T // 부서별단시간근무자근무시간입력
   ,GA5710T // 단시간근무자근무시간입력_New
   ,GA9710T // 근무지이동사항관리
   ,GA9100T // 당직자관리(일반직)
   ,GA9200T // 당직관리(의사직)
   ,GA0300T // 결재관리
   ,GALOGNT
   ,GADMCOT
   ,GA0600T
   ,GASPLHT
   ,GA0700T
   ,GA1701T
   ,GA9202T
   ,GA1100T
   ,GA1101R
   ,GA1102R
   ,GA1103R
   ,GA1104R
   ,GA1105R
   ,GA1110T
   ,GA3001T
   ,GA5901T
   ,GAOCSUPDATE
   ,GA9700T
   ,GA5101T
   ,GA6200T
   ,GA1111T
   ,GA5902T
   ,GA5903T
   ,GA5660T
   ,TMGA1000T
   ,GA9870T
   ,GA5670T
   ,GA5671T
   ,GA5672T
   ,GA5673T
   ,GA5674T
   ,GA9820T
   ,GA9830T
   ,GA9840T
   ,GA9850T
   ,GA9860T
   ,GA9815T
   ,GA7700T
   ,GA5720T
   ,GA5676T
   ,GA5677T
   ,GA2013T
   ,GA9880T
   ,GAENTERADM
   ,mUtils
   ,myQRPrev
   ,uAppEvents , GA190729T;

{$R *.DFM}

procedure TGA0000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGA0000S.FormCreate(Sender: TObject);
var
   GAINI: TIniFile;
   myAppEvent: TMyAppEvents;
begin
   try
      Prc_DateType_FormatSetting;

      RegisterMyQRPreview(@QRCompositeReport1);

      st_Approval := TStringList.Create;
      GAINI := TIniFile.Create('..\cfg\GA.INI');

      if not GaIni.SectionExists('APPROVAL') then
      begin
         GaIni.WriteString('APPROVAL', '사원'  , '');
         GaIni.WriteString('APPROVAL', '팀장'  , '');
         GaIni.WriteString('APPROVAL', '과장'  , '');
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
      GAINI.Free;
   end;
end;

procedure TGA0000S.FormShow(Sender: TObject);
begin

   try
      Screen.Cursor := crHourGlass;

      if GA1000S = nil then
      begin
         GA1000S := TGA1000S.create(Application);
         GA1000S.show
      end
      else
      begin
         GA1000S.WindowState := wsNormal;
         GA1000S.Show;
      end;

     if GetUserIP ='192.168.2.204' then
     begin
     N72.Visible  := true;
     //N211.Visible := true;
     end;

   finally
      Screen.Cursor := crDefault;
   end;

   if GADMCOS.ADONAme = 'DEV' then
     statusbar1.Color := clRed;

   if (GADMCOS.DBName = 'DEV') then
   begin
      statusbar1.SimplePanel := True;
      statusbar1.SimpleText  := 'BDE DEV';
   end;

   Caption := Caption + ' [' + GetUserIP + ' 사용자 : ' + s_Userid + ' '+ GADMCOS.ADONAme+'/'+GADMCOS.DBName;

end;

procedure TGA0000S.N116Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA0100S = nil then
      begin
         GA0100S := TGA0100S.create(Application);
         GA0100S.show
      end
      else
      begin
         GA0100S.WindowState := wsNormal;
         GA0100S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem7Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 위원회코드관리
      if GA0120S = nil then
      begin
         GA0120S := TGA0120S.create(Application);
         GA0120S.show
      end
      else
      begin
         GA0120S.WindowState := wsNormal;
         GA0120S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem8Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 근태사유코드관리
      if GA0170S = nil then
      begin
         GA0170S := TGA0170S.create(Application);
         GA0170S.show
      end
      else
      begin
         GA0170S.WindowState := wsNormal;
         GA0170S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem9Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 인사공통코드관리
      if GA0900S = nil then
      begin
         GA0900S := TGA0900S.create(Application);
         GA0900S.show;
      end
      else
      begin
         GA0900S.WindowState := wsNormal;
         GA0900S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem11Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 병역코드관리
      if GA0950S = nil then
      begin
         GA0950S := TGA0950S.create(Application);
         GA0950S.show
      end
      else
      begin
         GA0950S.WindowState := wsNormal;
         GA0950S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem12Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 학교코드관리
      if GA0160S = nil then
      begin
         GA0160S := TGA0160S.create(Application);
         GA0160S.show
      end
      else
      begin
         GA0160S.WindowState := wsNormal;
         GA0160S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem14Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 인사기본정보관리
      if GA1000S = nil then
      begin
         GA1000S := TGA1000S.create(Application);
         GA1000S.show;
      end
      else
      begin
         GA1000S.WindowState := wsNormal;
         GA1000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem15Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 인물사진정보관리
      if GA1200S = nil then
      begin
         GA1200S := TGA1200S.create(Application);
         GA1200S.show
      end
      else
      begin
         GA1200S.WindowState := wsNormal;
         GA1200S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem16Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 셩명및주민번호조회
      if GA1300S = nil then
      begin
         GA1300S := TGA1300S.Create(Application);
         GA1300S.Show;
      end
      else
      begin
         GA1300S.WindowState := wsNormal;
         GA1300S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem18Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 원내친인천사항관리
      if GA1650S = nil then
      begin
         GA1650S := TGA1650S.create(Application);
         GA1650S.show
      end
      else
      begin
         GA1650S.WindowState := wsNormal;
         GA1650S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem19Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 직원조회
      if GA1250S = nil then
      begin
         GA1250S := TGA1250S.create(Application);
         GA1250S.show
      end
      else
      begin
         GA1250S.WindowState := wsNormal;
         GA1250S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem20Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      // 생일자현황
      if GA1400S = nil then
      begin
         GA1400S := TGA1400S.create(Application);
         GA1400S.show
      end
      else
      begin
         GA1400S.WindowState := wsNormal;
         GA1400S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem21Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 상근비직원관리
      if GA9000S = nil then
      begin
         GA9000S := TGA9000S.create(Application);
         GA9000S.show
      end
      else
      begin
         GA9000S.WindowState := wsNormal;
         GA9000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N17Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 상근비직원조회
      if GA9010S = nil then
      begin
         GA9010S := TGA9010S.create(Application);
         GA9010S.show
      end
      else
      begin
         GA9010S.WindowState := wsNormal;
         GA9010S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem23Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 각종증명서인쇄
      if GA1900S = nil then
      begin
         GA1900S := TGA1900S.create(Application);
         GA1900S.show
      end
      else
      begin
         GA1900S.WindowState := wsNormal;
         GA1900S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem24Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 인사통계현황인쇄
      if GA1800S = nil then
      begin
         GA1800S := TGA1800S.create(Application);
         GA1800S.show
      end
      else
      begin
         GA1800S.WindowState := wsNormal;
         GA1800S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem25Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      // 각종인사현황인쇄
      if GA1850S = nil then
      begin
         GA1850S := TGA1850S.create(Application);
         GA1850S.show
      end
      else
      begin
         GA1850S.WindowState := wsNormal;
         GA1850S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N15Click(Sender: TObject);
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

procedure TGA0000S.MenuItem39Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 일괄발령
      if GA3000S = nil then
      begin
         GA3000S := TGA3000S.create(Application);
         GA3000S.show
      end
      else
      begin
         GA3000S.WindowState := wsNormal;
         GA3000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem41Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 호봉정기승급대상자관리
      if GA3020S = nil then
      begin
         GA3020S := TGA3020S.create(Application);
         GA3020S.show
      end
      else
      begin
         GA3020S.WindowState := wsNormal;
         GA3020S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N_1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 상훈사항일괄입력
      if GA3050S = nil then
      begin
         GA3050S := TGA3050S.create(Application);
         GA3050S.show
      end
      else
      begin
         GA3050S.WindowState := wsNormal;
         GA3050S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N188Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 과별겸직교수명단
      if GA7900S = nil then
      begin
         GA7900S := TGA7900S.create(Application);
         GA7900S.show
      end
      else
      begin
         GA7900S.WindowState := wsNormal;
         GA7900S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem45Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 발령현황인쇄
      if GA3100S = nil then
      begin
         GA3100S := TGA3100S.create(Application);
         GA3100S.show
      end
      else
      begin
         GA3100S.WindowState := wsNormal;
         GA3100S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem53Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 근태사항관리
      if GA5200S = nil then
      begin
         GA5200S := TGA5200S.create(Application);
         GA5200S.show
      end
      else
      begin
         GA5200S.WindowState := wsNormal;
         GA5200S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem54Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 근태현황조회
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

procedure TGA0000S.MenuItem55Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 연간근태현황
      if GA5300S = nil then
      begin
         GA5300S := TGA5300S.create(Application);
         GA5300S.show
      end
      else
      begin
         GA5300S.WindowState := wsNormal;
         GA5300S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N1111Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 연월차관리
      if GA5901S = nil then
      begin
         GA5901S := TGA5901S.create(Application);
         GA5901S.show
      end
      else
      begin
         GA5901S.WindowState := wsNormal;
         GA5901S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem57Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 초과근무확인
      if GA5650S = nil then
      begin
         GA5650S := TGA5650S.create(Application);
         GA5650S.show
      end
      else
      begin
         GA5650S.WindowState := wsNormal;
         GA5650S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem58Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 단시간근무자근무시간확인
      if GA5750S = nil then
      begin
         GA5750S := TGA5750S.create(Application);
         GA5750S.show
      end
      else
      begin
         GA5750S.WindowState := wsNormal;
         GA5750S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem59Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 근무상황점검표조회
      if GA5800S = nil then
      begin
         GA5800S := TGA5800S.create(Application);
         GA5800S.show
      end
      else
      begin
         GA5800S.WindowState := wsNormal;
         GA5800S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem61Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 근무현황인쇄
      if GA5810S = nil then
      begin
         GA5810S := TGA5810S.create(Application);
         GA5810S.show
      end
      else
      begin
         GA5810S.WindowState := wsNormal;
         GA5810S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem62Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 근태현황인쇄
      if GA5820S = nil then
      begin
         GA5820S := TGA5820S.create(Application);
         GA5820S.show
      end
      else
      begin
         GA5820S.WindowState := wsNormal;
         GA5820S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N16Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;

      // 직종/직급별 정원등록관리
      if GA9820S = nil then
      begin
         GA9820S := TGA9820S.create(Application);
         GA9820S.show
      end
      else
      begin
         GA9820S.WindowState := wsNormal;
         GA9820S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N18Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;

      // 직종/직급별 정원등록관리
      if GA9830S = nil then
      begin
         GA9830S  := TGA9830S.create(Application);
         GA9830S.show
      end
      else
      begin
         GA9830S.WindowState := wsNormal;
         GA9830S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N7Click(Sender: TObject);
begin
 try
      Screen.Cursor := crHourGlass;

      // 정원현원현황조회
      if GA9840S = nil then
      begin
         GA9840S := TGA9840S.create(Application);
         GA9840S.show
      end
      else
      begin
         GA9840S.WindowState := wsNormal;
         GA9840S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N6Click(Sender: TObject);
begin
try
      Screen.Cursor := crHourGlass;

      // 정원현원현황조회
      if GA9850S = nil then
      begin
         GA9850S := TGA9850S.create(Application);
         GA9850S.show
      end
      else
      begin
         GA9850S.WindowState := wsNormal;
         GA9850S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
  end;
end;

procedure TGA0000S.N8Click(Sender: TObject);
begin
  try
         Screen.Cursor := crHourGlass;

       // 정현원표인쇄
         if GA9860S = nil then
         begin
            GA9860S := TGA9860S.create(Application);
            GA9860S.show
         end
         else
         begin
            GA9860S.WindowState := wsNormal;
            GA9860S.Show;
         end;

      finally
         Screen.Cursor := crDefault;
end;

end;

procedure TGA0000S.MenuItem109Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 위원회관리
      if GA1701S = nil then
      begin
         GA1701S := TGA1701S.create(Application);
         GA1701S.show
      end
      else
      begin
         GA1701S.WindowState := wsNormal;
         GA1701S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem110Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;
      if GA9870S = nil then
      begin
         GA9870S  := TGA9870S.create(Application);
         GA9870S.show
      end
      else
      begin
         GA9870S.WindowState := wsNormal;
         GA9870S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.MenuItem111Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N10Click(Sender: TObject);
begin
   GA0200S := TGA0200S.create(Application);
   GA0200S.ShowModal;
   GA0200S.Free;
end;

procedure TGA0000S.N_TileClick(Sender: TObject);
begin
   Tile;     // 바둑판배열
end;

procedure TGA0000S.N_CasCadeClick(Sender: TObject);
begin
   CasCade; // 계산식배열
end;

procedure TGA0000S.N11Click(Sender: TObject);
begin
   ArrangeIcons; // 아이콘정렬
end;

procedure TGA0000S.N13Click(Sender: TObject);
var
   i: Integer;
begin
   for i := MDIChildCount - 1 downto 0 do
      MDIChildren[i].Close;
end;

procedure TGA0000S.N20Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 채용인원등록
      if GA2000S = nil then
      begin
         GA2000S := TGA2000S.create(Application);
         GA2000S.show
      end
      else
      begin
         GA2000S.WindowState := wsNormal;
         GA2000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N21Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 채용응시자관리
      if GA2200S = nil then
      begin
         GA2200S := TGA2200S.create(Application);
         GA2200S.show
      end
      else
      begin
         GA2200S.WindowState := wsNormal;
         GA2200S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N22Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 채용필기시험감독자관리
      if GA2600S = nil then
      begin
         GA2600S := TGA2600S.create(Application);
         GA2600S.show
      end
      else
      begin
         GA2600S.WindowState := wsNormal;
         GA2600S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N23Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 채용필기시험성적관리
      if GA2300S = nil then
      begin
         GA2300S := TGA2300S.create(Application);
         GA2300S.show
      end
      else
      begin
         GA2300S.WindowState := wsNormal;
         GA2300S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N24Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 채용면접실기위원관리
      if GA2100S = nil then
      begin
         GA2100S := TGA2100S.create(Application);
         GA2100S.show
      end
      else
      begin
         GA2100S.WindowState := wsNormal;
         GA2100S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N25Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      //채용면접실기성적관리
      if GA2400S = nil then
      begin
         GA2400S := TGA2400S.create(Application);
         GA2400S.show
      end
      else
      begin
         GA2400S.WindowState := wsNormal;
         GA2400S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N26Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 채용합격자관리
      if GA2500S = nil then
      begin
         GA2500S := TGA2500S.create(Application);
         GA2500S.show
      end
      else
      begin
         GA2500S.WindowState := wsNormal;
         GA2500S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N27Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 임용후보자서열명부조회
      if GA2700S = nil then
      begin
         GA2700S := TGA2700S.create(Application);
         GA2700S.show
      end
      else
      begin
         GA2700S.WindowState := wsNormal;
         GA2700S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N28Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 호봉산정
      if GA3060S = nil then
      begin
         GA3060S := TGA3060S.create(Application);
         GA3060S.show
      end
      else
      begin
         GA3060S.WindowState := wsNormal;
         GA3060S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA0000S.N30Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 채용현황인쇄
      if GA2710S = nil then
      begin
         GA2710S := TGA2710S.create(Application);
         GA2710S.show
      end
      else
      begin
         GA2710S.WindowState := wsNormal;
         GA2710S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N32Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 고과기준표코드관리
      if GA6920S = nil then
      begin
         GA6920S := TGA6920S.create(Application);
         GA6920S.show
      end
      else
      begin
         GA6920S.WindowState := wsNormal;
         GA6920S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N35Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 능력고과자 선정
      if GA6000S = nil then
      begin
         GA6000S := TGA6000S.create(Application);
         GA6000S.show
      end
      else
      begin
         GA6000S.WindowState := wsNormal;
         GA6000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N39Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 상사능력평가자 선정
      if GA6001S = nil then
      begin
         GA6001S := TGA6001S.create(Application);
         GA6001S.show
      end
      else
      begin
         GA6001S.WindowState := wsNormal;
         GA6001S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N37Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 능력피고과자조회
      if GA6010S = nil then
      begin
         GA6010S := TGA6010S.create(Application);
         GA6010S.show
      end
      else
      begin
         GA6010S.WindowState := wsNormal;
         GA6010S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N40Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 능력고과등급 부여
      if GA6100S = nil then
      begin
         GA6100S := TGA6100S.create(Application);
         GA6100S.show
      end
      else
      begin
         GA6100S.WindowState := wsNormal;
         GA6100S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N41Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 능력고과등급 조정
      if GA6110S = nil then
      begin
         GA6110S := TGA6110S.create(Application);
         GA6110S.show
      end
      else
      begin
         GA6110S.WindowState := wsNormal;
         GA6110S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N43Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 업적고과자 선정
      if GA6050S = nil then
      begin
         GA6050S := TGA6050S.create(Application);
         GA6050S.show
      end
      else
      begin
         GA6050S.WindowState := wsNormal;
         GA6050S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N44Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 동료업적평가자 선정
      if GA6001S = nil then
      begin
         GA6001S := TGA6001S.create(Application);
         GA6001S.show
      end
      else
      begin
         GA6001S.WindowState := wsNormal;
         GA6001S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N46Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 업적피고과자 조회
      if GA6060S = nil then
      begin
         GA6060S := TGA6060S.create(Application);
         GA6060S.show
      end
      else
      begin
         GA6060S.WindowState := wsNormal;
         GA6060S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N48Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 업적고과등급 부여
      if GA6150S = nil then
      begin
         GA6150S := TGA6150S.create(Application);
         GA6150S.show
      end
      else
      begin
         GA6150S.WindowState := wsNormal;
         GA6150S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N49Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 업적고과등급 조정
      if GA6160S = nil then
      begin
         GA6160S := TGA6160S.create(Application);
         GA6160S.show
      end
      else
      begin
         GA6160S.WindowState := wsNormal;
         GA6160S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;


procedure TGA0000S.N54Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 기숙사관리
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

procedure TGA0000S.N57Click(Sender: TObject);
begin
   Application.Terminate;
end;

procedure TGA0000S.N5Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 부서별근태입력및경조비신청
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

procedure TGA0000S.N14Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 부서별근태현황조회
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

procedure TGA0000S.N59Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 부서별초과근무일일명령서입력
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

procedure TGA0000S.N60Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 부서별초과근무집계입력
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

procedure TGA0000S.N62Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 개인별초과근무현황인쇄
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

procedure TGA0000S.N63Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 부서별단시간근무자근무시간입력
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

procedure TGA0000S.N65Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 근무지이동사항관리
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

procedure TGA0000S.N67Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 당직관리(일반직)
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


procedure TGA0000S.N68Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 당직관리(의사직)
      if GA9200S = nil then
      begin
         GA9200S := TGA9200S.create(Application);
         GA9200S.show
      end
      else
      begin
         GA9200S.WindowState := wsNormal;
         GA9200S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N69Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 결재관리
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

procedure TGA0000S.N72Click(Sender: TObject);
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

procedure TGA0000S.D1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      if GA0700S = nil then
      begin
         GA0700S := TGA0700S.create(Application);
         GA0700S.show
      end
      else
      begin
         GA0700S.WindowState := wsNormal;
         GA0700S.Show;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N73Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 당직관리(일반직)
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

procedure TGA0000S.N74Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 각종증명서인쇄
      if GA1100S = nil then
      begin
         GA1100S := TGA1100S.create(Application);
         GA1100S.show
      end
      else
      begin
         GA1100S.WindowState := wsNormal;
         GA1100S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N75Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 각종증명서인쇄
      if GA1110S = nil then
      begin
         GA1110S := TGA1110S.create(Application);
         GA1110S.show
      end
      else
      begin
         GA1110S.WindowState := wsNormal;
         GA1110S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N210Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 일괄발령
      if GA3001S = nil then
      begin
         GA3001S := TGA3001S.create(Application);
         GA3001S.show
      end
      else
      begin
         GA3001S.WindowState := wsNormal;
         GA3001S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if ToolBar1.Visible then ToolBar1.Visible := False
    else ToolBar1.Visible := True;
  end;
end;

procedure TGA0000S.ocsmaster1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GAOCSUP = nil then
      begin
         GAOCSUP := TGAOCSUP.create(Application);
         GAOCSUP.show
      end
      else
      begin
         GAOCSUP.WindowState := wsNormal;
         GAOCSUP.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N79Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;
      if GA6200S = nil then
      begin
         GA6200S := TGA6200S.create(Application);
         GA6200S.show
      end
      else
      begin
         GA6200S.WindowState := wsNormal;
         GA6200S.Show;
      end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N80Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 초과근무확인
      if GA5660S = nil then
      begin
         GA5660S := TGA5660S.create(Application);
         GA5660S.show
      end
      else
      begin
         GA5660S.WindowState := wsNormal;
         GA5660S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N81Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;

      // 직종/직급별 정원등록관리
      if GA9815S = nil then
      begin
         GA9815S := TGA9815S.create(Application);
         GA9815S.show
      end
      else
      begin
         GA9815S.WindowState := wsNormal;
         GA9815S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.Button2Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 초과근무확인
      if GA5670S = nil then
      begin
         GA5670S := TGA5670S.create(Application);
         GA5670S.show
      end
      else
      begin
         GA5670S.WindowState := wsNormal;
         GA5670S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.Button3Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 초과근무확인
      if GA5671S = nil then
      begin
         GA5671S := TGA5671S.create(Application);
         GA5671S.show
      end
      else
      begin
         GA5671S.WindowState := wsNormal;
         GA5671S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.Button1Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 초과근무확인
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

procedure TGA0000S.SpeedButton2Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 인사기본정보관리
      if TMGA1000S = nil then
      begin
         TMGA1000S := TTMGA1000S.create(Application);
         TMGA1000S.show;
      end
      else
      begin
         TMGA1000S.WindowState := wsNormal;
         TMGA1000S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N310Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 각종증명서인쇄
      if GA1111S = nil then
      begin
         GA1111S := TGA1111S.create(Application);
         GA1111S.show
      end
      else
      begin
         GA1111S.WindowState := wsNormal;
         GA1111S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N82Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass; //모래시계시작

      // 직종/직급별 정원등록관리
      if GA9870S = nil then
      begin
         GA9870S  := TGA9870S.create(Application);
         GA9870S.show
      end
      else
      begin
         GA9870S.WindowState := wsNormal;
         GA9870S.Show;
      end;

   finally
      Screen.Cursor := crDefault; //모래시계끝
   end;
end;

procedure TGA0000S.N84Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      //월별 초과근무관리(CAPS)
      if GA5670S = nil then
      begin
         GA5670S := TGA5670S.create(Application);
         GA5670S.show
      end
      else
      begin
         GA5670S.WindowState := wsNormal;
         GA5670S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N85Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 초과근무확인
      if GA5671S = nil then
      begin
         GA5671S := TGA5671S.create(Application);
         GA5671S.show
      end
      else
      begin
         GA5671S.WindowState := wsNormal;
         GA5671S.Show;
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

procedure TGA0000S.N88Click(Sender: TObject);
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
   end;
end;

procedure TGA0000S.N89Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 부서별단시간근무자근무시간입력
      if GA5710S = nil then
      begin
         GA5710S := TGA5710S.create(Application);
         GA5710S.show
      end
      else
      begin
         GA5710S.WindowState := wsNormal;
         GA5710S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.Button4Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;

      // 부서별단시간근무자근무시간입력
      if GA5720S = nil then
      begin
         GA5720S := TGA5720S.create(Application);
         GA5720S.show
      end
      else
      begin
         GA5720S.WindowState := wsNormal;
         GA5720S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.n90Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;

      if GA5902S = nil then
      begin
         GA5902S := TGA5902S.create(Application);
         GA5902S.show
      end
      else
      begin
         GA5902S.WindowState := wsNormal;
         GA5902S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N91Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;

      if GA5720S = nil then
      begin
         GA5720S := TGA5720S.create(Application);
         GA5720S.show
      end
      else
      begin
         GA5720S.WindowState := wsNormal;
         GA5720S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N92Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 월별 근무상황 입력
      if GA5673S = nil then
      begin
         GA5673S := TGA5673S.create(Application);
         GA5673S.show
      end
      else
      begin
         GA5673S.WindowState := wsNormal;
         GA5673S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N93Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 월별 초과근무 집계표
      if GA5674S = nil then
      begin
         GA5674S := TGA5674S.create(Application);
         GA5674S.show
      end
      else
      begin
         GA5674S.WindowState := wsNormal;
         GA5674S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N94Click(Sender: TObject);
begin
  try
      Screen.Cursor := crHourGlass;

      if GA5903S = nil then
      begin
         GA5903S := TGA5903S.create(Application);
         GA5903S.show
      end
      else
      begin
         GA5903S.WindowState := wsNormal;
         GA5903S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N96Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 월별근태현황관리
      if GA5676S = nil then
      begin
         GA5676S := TGA5676S.create(Application);
         GA5676S.show
      end
      else
      begin
         GA5676S.WindowState := wsNormal;
         GA5676S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N97Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      // 월별근태현황조회
      if GA5677S = nil then
      begin
         GA5677S := TGA5677S.create(Application);
         GA5677S.show
      end
      else
      begin
         GA5677S.WindowState := wsNormal;
         GA5677S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0000S.N211Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA9880S = nil then
      begin
         GA9880S := TGA9880S.create(Application);
         GA9880S.show
      end
      else
      begin
         GA9880S.WindowState := wsNormal;
         GA9880S.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;

end;

procedure TGA0000S.N95Click(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      if GA190729 = nil then
      begin
         GA190729 := TGA190729.create(Application);
         GA190729.show
      end
      else
      begin
         GA190729.WindowState := wsNormal;
         GA190729.Show;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

end.

