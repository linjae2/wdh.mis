unit GB9030T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ComCtrls, Spin, RzPanel, GradRoundBtn, ExtCtrls;

type
  TGB9030S = class(TForm)
    Panel2: TPanel;
    Label5: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    GradRoundBtn6: TGradRoundBtn;
    GradRoundBtn1: TGradRoundBtn;
    ed_SaveFile: TEdit;
    StaticText1: TStaticText;
    RzPanel1: TRzPanel;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    GroupBox1: TGroupBox;
    lbx_Error: TListBox;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    RzPanel2: TRzPanel;
    rg_Jobtype: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure GradRoundBtn1Click(Sender: TObject);
    procedure GradRoundBtn6Click(Sender: TObject);
    procedure rg_JobtypeClick(Sender: TObject);
  private
    { Private declarations }
     gJobtype : String;
  public
    { Public declarations }
  end;

var
  GB9030S: TGB9030S;

implementation

uses GBDMT, mUtils, comfunc, GASPLHT, P9010_N;//, P9010_F;

{$R *.dfm}

procedure TGB9030S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9030S := nil;
  Action := caFree;
end;

procedure TGB9030S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB9030S.FormShow(Sender: TObject);
begin
   if GBDMS.CDSet_Sysdate.Active = False then
      GBDMS.CDSet_Sysdate.Active := True;
   sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
   sped_Mon.Value  := GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
   GBDMS.CDSet_Sysdate.Active := False;
   gJobtype := '1'; {대분류직종코드용 변수값을 초기화 시킴}
end;

procedure TGB9030S.GradRoundBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGB9030S.GradRoundBtn6Click(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  oerrorid : Variant;
  iact_ym, ijobtype1, iid_calc, iid_wk,nYear,nMonth : String;
  s_YM : String;
  slText : TStringList;
  iym_gb: String;
begin
   if Length(gJobtype) = 0 then
   begin
      ShowMessage('이관작업할 파트를 선택하십시요!');
      Exit;
   end;
   Try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '이관 처리 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      if MessageDlg('주의!!' + #13 +
                    '인사특근자료 이관을 하시겠습니까?',
                    mtWarning,[mbYES,mbNO],0) = mrNo then Exit;
      nYear := '';
      nMonth := '';

      if ( Length(sped_Mon.Text) = 1 ) and ( StrToInt(sped_Mon.Text) < 10 )then
           sped_Mon.Text := '0' + sped_Mon.Text
      else
           sped_Mon.Text := sped_Mon.Text;


      iact_ym      := s_YM;
      iact_ym      := sped_Year.Text + sped_Mon.Text ;
      ijobtype1    := gJobtype;
      iid_calc     := '' ;
      iid_wk       := s_UserId;   //작업자 개인번호
      oerrorid     := VarArrayCreate([0,0],VarOleStr);
   (*
   /*****************************************************************************
   |    1. SYSTEM 명      : 급여관리                                            |
   |    2. SUB-SYSTEM 명  : 인사자료 이관작업                                   |
   |    3. PROGRAM    명  : 인사특근자료 이관작업                               |
   |    4. PROGRAM    ID  :                                                     |
   |    5. 작   성    일  :                         작 성 자 :                  |
   |    6. 1 차 수 정 일  :                         수 정 자 :                  |
   |    7. 환         경  :                                                     |
   |    8. Make File      :                                                     |
   *****************************************************************************/
   *)
      lbx_Error.Clear;

      P9030_CALC01_PROCEDURE( iact_ym      ,
                              ijobtype1    ,
                              iid_calc     ,
                              iid_wk       ,
                              lbx_Error    ,
                              Memo1);

   Finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB9030S.rg_JobtypeClick(Sender: TObject);
begin
  if rg_JobType.ItemIndex = 0 then
    gJobtype := '1'   {일반직 대분류직종코드}
  else if rg_JobType.ItemIndex = 1 then
    gJobtype := '6' ; {특수치료직 대분류직종코드}
end;

end.
