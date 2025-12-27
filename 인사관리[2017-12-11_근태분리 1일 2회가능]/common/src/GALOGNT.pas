unit GALOGNT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls;

type
  TGALOGNS = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    Bevel1: TBevel;
    Bevel2: TBevel;
    Label2: TLabel;
    ed_UserId: TEdit;
    me_Pass: TMaskEdit;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    Bevel3: TBevel;
    Label3: TLabel;
    ed_NM: TEdit;
    procedure BitBtn1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure me_PassKeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn3Click(Sender: TObject);
    procedure me_PassExit(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GALOGNS: TGALOGNS;

implementation

uses
    GA0000T,
    GA0201T,
    GADMCOT,
    mUtils
    ;

{$R *.DFM}

procedure TGALOGNS.BitBtn1Click(Sender: TObject);
begin
{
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

   s_UserID := ed_UserID.Text;

   GA0000S.Show;
   ModalResult := mrOk;
  end;
  }
  GA0000S.Show;
   ModalResult := mrOk;
end;

procedure TGALOGNS.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := CaFree;
end;

procedure TGALOGNS.BitBtn2Click(Sender: TObject);
begin
   if MessageDlg('종료 하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
      Exit;

   Close;
end;

procedure TGALOGNS.FormCreate(Sender: TObject);
begin
{
  if (s_Insa_Cls <> '0') and  (s_Insa_Cls <> '0') andthen
  begin
    Application.Terminate;
  end;
}  
  ed_UserId.Text := s_UserID;
  ed_Nm.Text := s_UserNm;
end;

procedure TGALOGNS.me_PassKeyPress(Sender: TObject; var Key: Char);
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

      GA0000S.Show;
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

procedure TGALOGNS.BitBtn3Click(Sender: TObject);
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

  GA0201S := TGA0201S.Create(Self);
  GA0201S.me_Pass.Text := s_PassWrdInsa;

  if GA0201S.ShowModal = mrOk then
  begin
    me_Pass.Text := s_PassWrdInsa;
  end;

  GA0201S.Free;
end;

procedure TGALOGNS.me_PassExit(Sender: TObject);
begin
  me_Pass.Text := Trim(me_Pass.Text);
end;

end.
