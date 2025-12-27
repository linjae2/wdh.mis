unit GB9900T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, Buttons, Grids, UltraGrid, Spin;

type
  TGB9900S = class(TForm)
    rg_Act_Cls: TRadioGroup;
    dtp_dt: TDateTimePicker;
    lb_dt: TLabel;
    Panel1: TPanel;
    bbt_Act: TBitBtn;
    bbt_Exit: TBitBtn;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
  private
    { Private declarations }
    ROW_CNT: String;
    ITEM_LIST: TStringList;
    gJobtype : String;  {급여지급처리 직종을 위한 변수}
  public
    { Public declarations }
  end;

var
  GB9900S: TGB9900S;

implementation

uses GBDMT, mUtils, gbk_p_01, GASPLHT;

{$R *.DFM}

procedure TGB9900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9900S := nil;
  Action := caFree;
end;

procedure TGB9900S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9900S.Close;
end;

procedure TGB9900S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_dt.Date :=  StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;

  gJobtype := ''; {대분류직종코드용 변수값을 초기화 시킴}
end;

procedure TGB9900S.bbt_ActClick(Sender: TObject);
var
  rc: double;
  ipay_dt, ipay_cd, iid_wk : String;
  Cnt : Integer;
begin
     if ( rg_Act_Cls.ItemIndex < 0 ) then
     begin
          MessageDlg('작업을 선택하십시요',mtInformation, [mbOK],0);
          Exit;
     end;

     cnt     := 0;
     ITEM_LIST := TStringList.Create;
     ITEM_LIST.Clear;

     ROW_CNT := IntToStr(Cnt);

     ipay_dt      := DateToStr2( dtp_dt.Date );
     ipay_cd      := '1' ; {그냥 일반급여로 셋팅}
     iid_wk       := s_UserId;   //작업자 개인번호 등록 요!!!!!

     if MessageDlg( '누적급여로 차액계산하여 '+#13+
                    'DB에 저장하는 PG을 실행하시겠습니까?',
            mtInformation,[mbYes,mbNo],0) = mrNo then
          Exit;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 처리 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          rc := gbk_calc01_proc(   ipay_dt      ,
                                   ipay_cd      ,
                                   gJobtype ,
                                   ROW_CNT      ,     // 처리할 개인번호 갯수
                                   ITEM_LIST    ,     // 처리할 개인번호 배열
                                   iid_wk  );
     Finally
          ITEM_LIST.Free;
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

     showmessage( '처리가 완료되었습니다.');

end;

end.
