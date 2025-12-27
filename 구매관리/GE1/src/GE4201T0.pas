{==============================================================================
   화일이름 : GE4201T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 이월관리 자산관리부 이월 작업
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4201T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,  Provider ;

type
  TGE4201S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    bbtExit: TBitBtn;
    Label11: TLabel;
    bbtStart: TBitBtn;
    sed_NowYr: TSpinEdit;
    stx_NextYr: TStaticText;
    SpeedButton1: TSpeedButton;
    Label2: TLabel;
    stx_WorkTime: TStaticText;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbtExitClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure bbtStartClick(Sender: TObject);
    procedure sed_NowYrChange(Sender: TObject);
  private
    { Private declarations }
  public
   check_Year : integer;
    { Public declarations }
  end;

var
  GE4201S0: TGE4201S0;

implementation

uses Main, GeFunc, ge1_t_09_c, GEWait;

{$R *.DFM}

procedure TGE4201S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4201S0 := nil;
end;

procedure TGE4201S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE4201S0.FormCreate(Sender: TObject);
begin
   sed_NowYr.Value    := StrToInt(FormatDateTime('YYYY', Date));
   check_Year         := StrToInt(FormatDateTime('YYYY', Date));
   stx_NextYr.Caption := IntToStr(sed_NowYr.Value + 1);
end;

procedure TGE4201S0.bbtStartClick(Sender: TObject);
var
  rv : integer;
  NEXTYR, NOWYR, CODNAME, CODEGUBN: String;
begin

   stx_WorkTime.Caption := FormatDateTime('yyyy-mm-dd hh:mm:ss', Now);
   CODEGUBN := '183'; // 공통코드관리테이블
   NEXTYR   := stx_NextYr.Caption ;
   NOWYR    := sed_NowYr.Text;
   CODNAME  := FormatDateTime('yyyy-mm-dd hh:mm:ss', Now);

   if MessageDlg('년말 이월작업 작업을 실행하시겠습니까?', mtConfirmation, [mbYES,mbNO],0) = mrYes then
   begin
     ShowWait(1);
     Application.ProcessMessages;

     rv := ge1_t_09_003(CODEGUBN, NOWYR, NEXTYR, CODNAME);

     HideWait;

     if rv <= 0 then
       MessageDlg('작업도중 에러가 발생했습니다.!!', mtError, [mbOK],0)
     else begin
       MessageDlg('년말 이월작업 작업이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK],0);
     end;
   end;
end;

procedure TGE4201S0.sed_NowYrChange(Sender: TObject);
var
  inc_year, dim_year : integer;
begin
   stx_NextYr.Caption := IntToStr(sed_NowYr.Value + 1);
end;

end.
