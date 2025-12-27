unit GG1110T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls;

type
  TGG1110S0 = class(TForm)
    bbt_Save: TBitBtn;
    bbt_Exit: TBitBtn;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Panel1: TPanel;
    st_req_dtetm: TStaticText;
    st_req_dept: TStaticText;
    st_modelnm: TStaticText;
    st_equip_mgtno: TStaticText;
    st_req_ctnt: TStaticText;
    st_remk: TStaticText;
    st_rsn: TStaticText;
    st_req_psn: TStaticText;
    st_req_no: TStaticText;
    st_sz: TStaticText;
    StaticText15: TStaticText;
    GroupBox3: TGroupBox;
    Label18: TLabel;
    Label19: TLabel;
    dtp_acptdte: TDateTimePicker;
    ed_rep_did: TEdit;
    st_req_psnm: TStaticText;
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure ed_rep_didKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GG1110S0: TGG1110S0;

implementation
uses GG1100T,  GGDMT;
{$R *.DFM}

procedure TGG1110S0.bbt_ExitClick(Sender: TObject);
begin
  GG1110S0.Close;
end;

procedure TGG1110S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GG1110S0 := nil;
  Action := caFree;
end;

procedure TGG1110S0.FormShow(Sender: TObject);
begin
  //Dtp_req_dtetm.Date := Date;
end;

procedure TGG1110S0.bbt_SaveClick(Sender: TObject);
begin
  if ed_rep_did.Text = '' then
  begin
  MessageDlg('수리답당자를 입력하세요.',mtWarning,[mbOK],0 );
  exit;
  end;


  with GG1100S0 do
  begin
    //if CDSet_1100.State in [dsEdit] then CDset_1100.Post;
    CDSet_1100.Edit;
    CDSet_1100.FieldByName('equip_mgtno').value := st_equip_mgtno.Caption;
    CDSet_1100.FieldByName('req_no').value := st_req_no.Caption;
    CDSet_1100.FieldByName('acpt_dte').value := formatdatetime('yyyymmdd',dtp_acptdte.Date);
    CDSet_1100.FieldByName('rep_did').value := ed_rep_did.Text;
    CDSet_1100.FieldByName('edit_id').value := '';
{    rc := CDSet_1100.ApplyUpdates(0);
    if rc <> 0 then
    begin
      showmessage('저장하지 못했습니다 !');
      CDSet_1100.UndoLastChange(True);
      Exit;
    end;}
    showmessage('저장되었습니다 !');
  end;
end;

procedure TGG1110S0.ed_rep_didKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = Vk_Return then
  begin
//  st_req_psnm.Caption := GetPsNm(ed_rep_did.Text);
  end;
end;

end.
