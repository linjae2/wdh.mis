unit GB5600T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, ComCtrls, Mask, ExtCtrls, Buttons, Variants;//, Psock, NMFtp;

type
  TGB5600S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label6: TLabel;
    ed_SaveFile: TEdit;
    bbt_Act: TBitBtn;
    Svdlg_File: TSaveDialog;
    lbx_Error: TListBox;
    Label4: TLabel;
    dtp_Adjmt_Dt: TDateTimePicker;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5600S: TGB5600S;

implementation

uses GBDMT, mUtils, gby_p_05, GASPLHT;

{$R *.DFM}

procedure TGB5600S.FormShow(Sender: TObject);
begin
  {system time을 지정진료년월에 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  dtp_Adjmt_Dt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5600S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5600S := nil;
  Action := caFree;
end;

procedure TGB5600S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5600S.Close;
end;

procedure TGB5600S.bbt_ActClick(Sender: TObject);
var
  rc: Double;
  oerrmsg: String;
  oerrorid : Variant;

  svrname: String;
  isvg_filename, iadj_dt : String;
  pnt_str, j : integer;
begin
  pnt_str := 0 ;

  lbx_Error.Clear;

  if MessageDlg('교수직 서울대 자료를 생성하시겠습니까?',
     mtInformation,[mbYes,mbNo],0) = mrNo then
     Exit;

  if MessageDlg('주의하십시요! '+#13+
                '생성시킬 파일명은 영문만 가능합니다.'+#13+
                '저장될 파일명을 선택하십시요.',mtInformation,
                 [mbYes,mbNo],0) = mrNo then
    Exit;

  /// 저장화일 지정하기 ///
  Svdlg_File.Execute;
  ed_SaveFile.Text := ( Svdlg_File.FileName );

  {서버에서 만들어질 화일명은 C:\DownLoad\...등으로 만들어지는 것이 아니라
    화일명만 지정해주면 되기 때문에, 필요한 작업 - From}
  //for j := 0 to length(Svdlg_File.FileName) - 1 do
  for j := 0 to length(ed_SaveFile.Text) - 1 do
      begin
      if Svdlg_File.FileName[j] = '\' then
         pnt_str := j;
      end;

  //svrname := copy(Svdlg_File.FileName, pnt_str + 1,
  //                length(Svdlg_File.FileName) - pnt_str );
  svrname := copy(ed_SaveFile.Text, pnt_str + 1,
                  length(ed_SaveFile.Text) - pnt_str );
  { Svdlg_File.FileName은 Full Path의 파일명이고, svrname은 파일명 }

  {만약 저장할 화일명을 선택하지 않았다면}
  if Length( svrname ) = 0 then
  begin
    ShowMessage('결과값을 저장할 FILE명을 선택하십시요.'+#13+
                '교수직 서울대 제출용 근로소득자료 생성작업을 취소합니다.');
    Exit;
  end;

  GB5600S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해

  //isvg_filename := svrname + '.txt' ;
  isvg_filename := svrname;
  iadj_dt := DateToStr2( dtp_Adjmt_Dt.Date ) ;


  Try
     GASPLHS := TGASPLHS.Create(Application);
     GASPLHS.Lbl_Message.Caption := '자료 생성 중입니다...';
     GASPLHS.Show;
     GASPLHS.Refresh;

     // call rpc
       rc := gby_calc05_proc(isvg_filename ,
                             iadj_dt ,
                             lbx_Error ,
                             Memo1 );
  finally
     GASPLHS.Hide;
     GASPLHS.Free;
  end;

  if rc = 0 then
  begin
    rc := 1 ;
    //DisplayToListBox( GB5600S.lbx_Error, ( rc * 1 ), oerrorid);
  end
  else
  begin
    //DisplayToListBox( GB5600S.lbx_Error,  ( (rc+1) * 1 ), oerrorid);
  end;
{
  NMFTP1.Host := 'snuh3';
  NMFTP1.UserID   := 'insa';
  NMFTP1.Password := 'insa123';
  NMFTP1.Connect;
  NMFTP1.ChangeDir('/hosp/snuh/app/insa/spool');
  NMFTP1.Download(svrname, Svdlg_File.FileName);}
end;

procedure TGB5600S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
