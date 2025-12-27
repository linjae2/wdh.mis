unit uMainMDI;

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
   ImgList,
   ComCtrls,
   DB,
   ADODB,
   StdCtrls,
   Mask,
   DBCtrls,
   Grids,
   DBGrids, ExtCtrls;

type
   TfrmMainMDI = class(TForm)
      MainMenu1: TMainMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      N3: TMenuItem;
      N4: TMenuItem;
      ImageList1: TImageList;
      ADOConnection1: TADOConnection;
      N5: TMenuItem;
      Query1: TMenuItem;
      Query2: TMenuItem;
    pl_Connection: TPanel;
    LockInfo1: TMenuItem;
    DBScripting1: TMenuItem;
    N6: TMenuItem;
      procedure FormCreate(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure FormDestroy(Sender: TObject);
      procedure N4Click(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure N5Click(Sender: TObject);
      procedure Query2Click(Sender: TObject);
    procedure LockInfo1Click(Sender: TObject);
    procedure DBScripting1Click(Sender: TObject);
    procedure N6Click(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   frmMainMDI: TfrmMainMDI;

implementation
uses
   GCCommon,
   uAppEvents,
   myQRPrev,
   uMainForm,
   uQueryForm, uLockInfo, uScripter, uDBScrBackup;

{$R *.dfm}

procedure TfrmMainMDI.FormCreate(Sender: TObject);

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
      //RegisterMyQRPreview(@QRCompositeReport1);
   except
   end;

   self.ADOConnection1.Open;

   if not self.ADOConnection1.Connected then
   begin
      ShowMessage('데이터베이스 연결이 되지 않았습니다.');
   end;

end;

procedure TfrmMainMDI.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   action := cafree;
end;

procedure TfrmMainMDI.FormDestroy(Sender: TObject);
begin
   frmMainMDI := nil;
end;

procedure TfrmMainMDI.N4Click(Sender: TObject);
begin
   Close;
end;

procedure TfrmMainMDI.N2Click(Sender: TObject);
begin
   if not Assigned(frmMainForm) then
      frmMainForm := TfrmMainForm.Create(Self);

   frmMainForm.Show;
   frmMainForm.BringToFront;
end;

procedure TfrmMainMDI.N5Click(Sender: TObject);
var
   conStr: string;
begin
   constr := inputbox('컨넥션 변경', '연결문자를 입력하십시오.', '');
   if not SameText(Trim(Constr), EmptyStr) then
   begin
      self.ADOConnection1.Close;
      self.ADOConnection1.ConnectionString := constr;
      self.ADOConnection1.Open;
   end;
end;

procedure TfrmMainMDI.Query2Click(Sender: TObject);
begin
   if not Assigned(frmQuery) then
      frmQuery := TfrmQuery.Create(Self);

   frmQuery.Show;
   frmQuery.BringToFront;
end;

procedure TfrmMainMDI.LockInfo1Click(Sender: TObject);
begin
   if not Assigned(frmLockInfo) then
      frmLockInfo := TfrmLockInfo.Create(frmLockInfo);

   frmLockInfo.Show;
   frmLockInfo.BringToFront;
end;

procedure TfrmMainMDI.DBScripting1Click(Sender: TObject);
begin
   if not Assigned(frmScripter) then
      frmScripter := TfrmScripter.Create(Self);

   frmScripter.Show;
   frmScripter.BringToFront;
end;

procedure TfrmMainMDI.N6Click(Sender: TObject);
begin
   if not Assigned(frmdbsrcbackup) then
      frmdbsrcbackup := Tfrmdbsrcbackup.Create(Self);

   frmdbsrcbackup.Show;
   frmdbsrcbackup.BringToFront;

end;

end.

