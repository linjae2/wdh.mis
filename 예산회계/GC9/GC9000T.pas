unit GC9000T;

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
   ComCtrls,
   Db,
   ActnList,
   ToolWin,
   ImgList,
   Grids,
   DBGridEH,
   clipbrd,
   StdCtrls,
   Buttons,
   ShellAPI,
   ADODB,
   ExtCtrls,
   VerCheckTimer,
   IdBaseComponent,
   IdComponent,
   IdTCPConnection,
   IdTCPClient,
   IdFTP;

type
   TGC9000S = class(TForm)
      MainMenu1: TMainMenu;
      N1: TMenuItem;
      GC9100: TMenuItem;
      ImageList1: TImageList;
      CdSETCOMM: TADOQuery;
      sb_main: TStatusBar;
      N2: TMenuItem;
      procedure GC9100Click(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure N2Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC9000S: TGC9000S;
   sDEPT_LEVEL: string;

implementation

uses
   GCCommon,
   mUtils,
   GC7DMT,
   GC9100T,
   myQRPrev,
   uBoard,
   uError,
   uAppEvents, GC7420T;

{$R *.dfm}

procedure TGC9000S.GC9100Click(Sender: TObject);
begin
   //감가상각조회
   CreateChildForm(TForm(GC9100S), TGC9100S, Sender);
end;

procedure TGC9000S.FormShow(Sender: TObject);
//var
//   sSerDateTime: string;
begin
   //   LoadUpdateCheckInfo(VerCheckTimer);

      // 관리부서 설정
      //  CdSETCOMM.SQL.Add(' SELECT COST_UNT FROM GCFXMGDT WHERE COST_UNT = ''' + s_DEPT_CD + '''');
      //  CdSETCOMM.Open;

      //  GC7DMS.pc_DbLoad_Fix;
      //   if s_UserGn = '1' then
   if pos('GC9', UpperCase(Application.ExeName)) > 0 then
   begin
      //  부서행정
      //  if CdSETCOMM.RecordCount = 0 then begin
      //  CoolBar_Manager.Visible := False;
      //  N9.Visible := False;
      //  N1.Visible := False;
      //  N2.Visible := False;
      //  N3.Visible := False;
      //  N28.Visible := False;
      //  N7.Visible := False;
      //  N71.Visible := True;
      //  N68.Visible := True;
   end
   else
   begin
      // 관리부서
      //  CoolBar_Manager.Visible := True;
      //  N9.Visible := True;
      N1.Visible := True;
      //  N2.Visible := True;
      //  N3.Visible := True;
      //  N28.Visible := True;
      //  N7.Visible := True;
      //  N71.Visible := False;
      //  N68.Visible := False;
   end;

   // 회계년도산출
   GC7DMS.pc_DbLoad_Fix;
   self.Caption := self.Caption + ' < SERVER : ' + GC7DMS.ADOConnection1.DefaultDatabase + ' >';
   //  Self.Top := 0;
   //  Self.Left := 0;
   //  sSerDateTime := GetSysDate;                    //서버의 현재일시을 변수에 Set
   //  SetDateTimeFormat;                             //2001-11-08삭제취소날짜형식변경  YYYY-MM-DD
   //  SetPCSystemTime(StrToDateTime(sSerDateTime));  //Client PC의 날짜를 서버의 날짜로 Setting
   //  GC7000S.WindowState := wsMaximized;
end;

//procedure TGC9000S.FormShow(Sender: TObject);

//begin
//end;

procedure TGC9000S.FormCreate(Sender: TObject);
var
   myAppEvent: TMyAppEvents;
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

procedure TGC9000S.N2Click(Sender: TObject);
begin
   //부서별고정자산명세
   CreateChildForm(TForm(GC7420S), TGC7420S, Sender);
end;

end.

