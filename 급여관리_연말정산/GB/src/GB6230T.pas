unit GB6230T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, StdCtrls, ComCtrls, Mask, ExtCtrls, Buttons;

type
  TGB6230S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    bbt_FileSave: TBitBtn;
    sped_Year: TSpinEdit;
    ed_SaveFile: TEdit;
    Svdlg_File: TSaveDialog;
    Label5: TLabel;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    ListBox1: TListBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_FileSaveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6230S: TGB6230S;

implementation

uses GB6240B, GB6250B, GBDMT, GASPLHT, gbr_p_05;

{$R *.DFM}

procedure TGB6230S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  sped_Year.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  ed_SaveFile.Text := 'C:\E1018211.655';
end;

procedure TGB6230S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6230S := nil;
  Action := caFree;
end;

procedure TGB6230S.bbt_ExitClick(Sender: TObject);
begin
  GB6230S.Close;
end;

procedure TGB6230S.bbt_FileSaveClick(Sender: TObject);
var
  rc: double;
  oerrmsg, svrname: String;
  isvg_filename, iadjmt_yy: String;
  pnt_str, j : integer;
begin
     pnt_str := 0 ;

     if MessageDlg('국세청보고파일을 생성하시겠습니까?' + #13 +
                     '(생성시킬 파일명은 영문만 가능합니다)',
          mtInformation,[mbYes,mbNo],0) = mrNo then
          Exit;

     /// 저장화일 지정하기 ///
//     if Svdlg_File.Execute = False Then  Exit;
//     ed_SaveFile.Text := ( Svdlg_File.FileName );


     {서버에서 만들어질 화일명은 C:\DownLoad\...등으로 만들어지는 것이 아니라
      화일명만 지정해주면 되기 때문에, 필요한 작업 - From}
//     for j := 0 to length(Svdlg_File.FileName) - 1 do
//     begin
//          if Svdlg_File.FileName[j] = '\' then pnt_str := j;
//     end;
//     svrname := copy(Svdlg_File.FileName, pnt_str + 1,
//                                       length(Svdlg_File.FileName) - pnt_str );
     { Svdlg_File.FileName은 Full Path의 파일명이고, svrname은 파일명 }
     {To}
     svrname := 'C:\E1018211.655';

     if Length( svrname ) = 0 then
     begin
          ShowMessage('작업을 취소합니다.');
          Exit;
     end;

     isvg_filename := svrname;
     iadjmt_yy     := sped_Year.Text ;

     GB6230S.Refresh;

     Try
          GASPLHS := TGASPLHS.Create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 생성 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          rc := gbr_calc05_proc(oerrmsg       ,      //var oerrmsg: String;
                                iadjmt_yy     ,
                                isvg_filename ,
                                Memo1 ,
                                ListBox1);
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     if rc = -1 then
     begin
          ShowMessage( '국세청보고파일 생성 중 문제가 발생하였습니다.');
          Exit;
     end
     else if rc = 0 then
     begin
          ShowMessage( '국세청보고파일로 만들 자료가 없습니다.');
          Exit;
     end
     else
     begin
          ShowMessage( oerrmsg );
     end;

  //NMFTP1.Host     := 'snuh3';
  //NMFTP1.UserID   := 'insa';
  //NMFTP1.Password := 'insa123';
  //NMFTP1.Connect;
  //NMFTP1.ChangeDir('/hosp/snuh/app/insa/spool');
  //NMFTP1.Download(svrname, Svdlg_File.FileName);
end;

procedure TGB6230S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
          if ListBox1.Visible = True then ListBox1.Visible := False
          else ListBox1.Visible := True;
     end;
end;

end.
