unit GBCLOGNT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls;

type
  TGBCLOGNS = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Label2: TLabel;
    ed_UserId: TEdit;
    me_Pass: TMaskEdit;
    bbt_Enter: TBitBtn;
    bbt_Exit: TBitBtn;
    bbt_ChangePw: TBitBtn;
    Bevel3: TBevel;
    Label3: TLabel;
    ed_NM: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure me_PassExit(Sender: TObject);
    procedure bbt_EnterClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure me_PassKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_ChangePwClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GBCLOGNS: TGBCLOGNS;

implementation

uses mUtils, GBDMT, GB1180T, GBC0201T;

{$R *.DFM}

procedure TGBCLOGNS.FormCreate(Sender: TObject);
begin
  ed_UserId.Text := s_UserID;
  ed_Nm.Text := s_UserNm;
end;

procedure TGBCLOGNS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGBCLOGNS.bbt_EnterClick(Sender: TObject);
begin
  if (Length(Trim(ed_UserId.Text)) = 0) then
  begin
    ShowMessage('User ID를 입력하세요 !');
    ed_UserID.SelectAll;
    ed_UserID.SetFocus;
    Exit;
  end;

  if (Length(Trim(me_Pass.Text)) = 0) then
  begin
    ShowMessage('PassWord를 입력하세요 !');
    me_Pass.SelectAll;
    me_Pass.SetFocus;
    Exit;
  end;

  if (Length(Trim(ed_UserId.Text)) <> 0) and (Length(Trim(me_Pass.Text)) <> 0) then
  begin
   if me_Pass.Text <> s_PassWrdInsa then
   begin
     ShowMessage('PassWord가 틀립니다 !');
     me_Pass.SelectAll;
     me_Pass.SetFocus;
     Exit;
   end;
    sUserID := ed_UserID.Text;

    GB1180S.Show;
    ModalResult := mrOk;
  end;
end;

procedure TGBCLOGNS.bbt_ExitClick(Sender: TObject);
begin
   if MessageDlg('종료 하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
      Exit;
   Close;
end;

procedure TGBCLOGNS.me_PassKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if (Length(Trim(ed_UserId.Text)) <> 0) and (Length(Trim(me_Pass.Text)) <> 0) then
    begin
      if me_Pass.Text <> s_PassWrdInsa then
      begin
        ShowMessage('PassWord가 틀립니다 !');
        me_Pass.SelectAll;
        me_Pass.SetFocus;
        Exit;
      end;

      sUserID := ed_UserID.Text;

      GB1180S.Show;
      ModalResult := mrOk;
    end
    else if (Length(Trim(ed_UserId.Text)) <> 0) then
    begin
      SelectNext(ActiveControl as TWinControl,True,True);
      Key := #0;
    end
    else if (Length(Trim(me_Pass.Text)) <> 0) then
    begin
      SelectNext(ActiveControl as TWinControl,True,True);
      Key := #0;
    end;
  end;
end;

procedure TGBCLOGNS.me_PassExit(Sender: TObject);
begin
  me_Pass.Text := Trim(me_Pass.Text);
end;

procedure TGBCLOGNS.bbt_ChangePwClick(Sender: TObject);
begin
  if Length(Trim(me_Pass.Text)) = 0 then
  begin
    ShowMessage('비밀번호를 입력하세요 !');
    me_Pass.SelectAll;
    me_Pass.SetFocus;
    Exit;
  end;

  if me_Pass.Text <> s_PassWrdInsa then
  begin
    ShowMessage('비밀번호가 틀립니다 !');
    me_Pass.SelectAll;
    me_Pass.SetFocus;
    Exit;
  end;

  GBC0201S := TGBC0201S.Create(Self);
  GBC0201S.me_Pass.Text := s_PassWrdInsa;
  if GBC0201S.ShowModal = mrOk then
  begin
    me_Pass.Text := s_PassWrdInsa;
  end;
  GBC0201S.Free;
end;

end.
