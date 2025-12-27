unit GB5500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, Buttons, ExtCtrls, Spin;

type
  TGB5500S = class(TForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label5: TLabel;
    ed_SaveFile: TEdit;
    Svdlg_File: TSaveDialog;
    lbx_Error: TListBox;
    bbt_Exit: TBitBtn;
    bbt_Act: TBitBtn;
    sped_Year: TSpinEdit;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    Rg_1: TRadioGroup;
    Edit1: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_ActClick(Sender: TObject);
    procedure ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure Rg_1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5500S: TGB5500S;

implementation

uses GBDMT, mUtils, gby_p_03, gby_p_03_1, GASPLHT;

{$R *.DFM}

procedure TGB5500S.FormShow(Sender: TObject);
begin
  {system time을 지정진료년월에 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB5500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5500S := nil;
  Action := caFree;
end;

procedure TGB5500S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB5500S.Close;
end;

procedure TGB5500S.ed_SaveFileKeyPress(Sender: TObject; var Key: Char);
begin
  ShowMessage('파일명은 "저장대화창"을 통해서만 입력됩니다.');
end;

procedure TGB5500S.bbt_ActClick(Sender: TObject);
var
  rc: Double;
  oerrmsg: String;
  oerrorid : Variant;
  slText : TStringList;

  svrname: String;
  isvg_filename, iadj_year : String;
  pnt_str, j : integer;
begin
  pnt_str := 0 ;

  if MessageDlg('국세청보고용 근로소득자료를 생성하시겠습니까?',
     mtInformation,[mbYes,mbNo],0) = mrNo then
     Exit;

  if MessageDlg('주의하십시요! ' + #13 +
                '생성시킬 파일명은 영문만 가능합니다.' + #13 +
                '저장될 파일명을 선택하십시요.',mtInformation,
                 [mbYes,mbNo],0) = mrNo then
    Exit;
(*
  /// 저장화일 지정하기 ///
  //Svdlg_File.Execute;
  //Svdlg_File.FileName := ed_SaveFile.Text;
  //ed_SaveFile.Text := ( Svdlg_File.FileName );

  {서버에서 만들어질 화일명은 C:\DownLoad\...등으로 만들어지는 것이 아니라
    화일명만 지정해주면 되기 때문에, 필요한 작업 - From}
  for j := 0 to length(Svdlg_File.FileName) - 1 do
      begin
      if Svdlg_File.FileName[j] = '\' then
         pnt_str := j;
      end;

  svrname := copy(Svdlg_File.FileName, pnt_str + 1,
                                       length(Svdlg_File.FileName) - pnt_str );
  { Svdlg_File.FileName은 Full Path의 파일명이고, svrname은 파일명 }
*)

  if Rg_1.ItemIndex = 0 then
      svrname := 'C:\C1018211.655'
  else
      svrname := 'C:\CA1018211.655';
  {만약 저장할 화일명을 선택하지 않았다면}
  if Length( svrname ) = 0 then
  begin
    ShowMessage('결과값을 저장할 FILE명을 선택하십시요.'+#13+
                '국세청보고용 근로소득자료 생성작업을 취소합니다.');
    Exit;
  end;

  GB5500S.Refresh; //화면이 한동안 불안정해 보이는 것을 막기위해


  isvg_filename := svrname;
  iadj_year := IntToStr( sped_Year.Value );


  Try
     GASPLHS := TGASPLHS.Create(Application);
     GASPLHS.Lbl_Message.Caption := '자료 생성 중입니다...';
     GASPLHS.Show;
     GASPLHS.Refresh;
     // call rpc
     if Rg_1.ItemIndex = 0 then
     begin
         rc := gby_calc03_proc(isvg_filename ,
                               iadj_year     ,
                               lbx_Error     ,
                               edit1.Text,
                               Memo1);
     end
     else
     begin
         rc := gby_calc03_proc_1(isvg_filename ,
                               iadj_year     ,
                               lbx_Error     ,
                               edit1.Text,
                               '1',
                               Memo1);
     end;

  Finally
     GASPLHS.Hide;
     GASPLHS.Free;
  end;

  if rc <> 0 then
     ShowMessage( ' 자료를 생성하였습니다.');
{  if rc = 0 then
  begin
    ShowMessage( ' );
    rc := 1 ;
  end
  else
  begin
    ShowMessage( oerrmsg );
  end;

{  NMFTP1.Host := 'snuh3';
  NMFTP1.UserID   := 'insa';
  NMFTP1.Password := 'insa123';
  NMFTP1.Connect;
  NMFTP1.ChangeDir('/hosp/snuh/app/insa/spool');
  NMFTP1.Download(svrname, Svdlg_File.FileName);

(*
  slText :=  TStringList.Create;
  slText.Add(lbx_Error.Items.Text);
  slText.SaveToFile(ed_SaveFile.Text);
  ShowMessage('파일로 저장 성공 하였습니다');
  sltext.Clear;
*)}
end;

procedure TGB5500S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB5500S.Rg_1Click(Sender: TObject);
begin
  if Rg_1.ItemIndex = 0 then
      ed_SaveFile.Text := 'C:\C1018211.655'
  else
      ed_SaveFile.Text := 'C:\CA1018211.655';
end;

end.
