unit GB9000T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, Buttons, Grids, UltraGrid,Variants, Spin,
  //sButtonControl, sCustomButton,
  RzPanel, GradRoundBtn;

type
  TGB9000S = class(TForm)
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    rg_Jobtype: TRadioGroup;
    lbx_Error: TListBox;
    Label5: TLabel;
    ed_SaveFile: TEdit;
    Svdlg_File: TSaveDialog;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    StaticText1: TStaticText;
    RzPanel1: TRzPanel;
    sped_Year: TSpinEdit;
    sped_Mon: TSpinEdit;
    Label1: TLabel;
    Label2: TLabel;
    cbDay: TComboBox;
    RzPanel2: TRzPanel;
    GradRoundBtn6: TGradRoundBtn;
    GradRoundBtn1: TGradRoundBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure rg_JobtypeClick(Sender: TObject);
    procedure ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    gJobtype : String;
  public
    { Public declarations }
  end;

var
  GB9000S: TGB9000S;

implementation

uses GBDMT, mUtils, comfunc, GASPLHT, P9010_N;//, P9010_F;

{$R *.DFM}

procedure TGB9000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9000S := nil;
  Action := caFree;
end;

procedure TGB9000S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9000S.Close;
end;

procedure TGB9000S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     sped_Mon.Value  := GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
     GBDMS.CDSet_Sysdate.Active := False;
     cbDay.Visible   := rg_JobType.ItemIndex = 1;
     gJobtype := '1'; {대분류직종코드용 변수값을 초기화 시킴}
end;

procedure TGB9000S.rg_JobtypeClick(Sender: TObject);
begin
  cbDay.Visible := rg_JobType.ItemIndex = 1;
  if rg_JobType.ItemIndex = 0 then
    gJobtype := '1'  {일반직 대분류직종코드}
  else if rg_JobType.ItemIndex = 1 then
    gJobtype := '4'  {단시간 대분류직종코드}
  else if rg_JobType.ItemIndex = 2 then
    gJobtype := '5'  {단시간 대분류직종코드}
  else if rg_JobType.ItemIndex = 3 then
    gJobtype := '7';  {단시간 대분류직종코드}
end;

procedure TGB9000S.bbt_ActClick(Sender: TObject);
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

          if cbDay.Visible then
             iym_gb := IntToStr(cbDay.ItemIndex + 1)
          else
             iym_gb := '0';

          P9000_CALC01_PROCEDURE( iact_ym      ,
                                  iym_gb       ,
                                  ijobtype1    ,
                                  iid_calc     ,
                                  iid_wk       ,
                                  lbx_Error    ,
                                  Memo1);
          //rc := gbb_p_9000_proc(oerrmsg      ,     //var oerrmsg: String;
          //                      oerrorid     ,
          //                      iact_ym      ,
          //                      ijobtype1    ,
          //                      iid_calc     ,
          //                      iid_wk  );

          //slText :=  TStringList.Create;
          //slText.Add(lbx_Error.Items.Text);
          //slText.SaveToFile(ed_SaveFile.Text);
          //ShowMessage('작업결과를 파일로 저장하였습니다');
          //sltext.Clear;
          //slText.Free;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB9000S.ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
begin
  ShowMessage('파일명은 "저장대화창"을 통해서만 입력됩니다.');
end;

procedure TGB9000S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
