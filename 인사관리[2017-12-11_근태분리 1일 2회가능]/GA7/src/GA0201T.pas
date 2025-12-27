unit GA0201T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls;

type
  TGA0201S = class(TForm)
    Label2: TLabel;
    Bevel2: TBevel;
    me_Pass: TMaskEdit;
    Label1: TLabel;
    Bevel1: TBevel;
    me_PassNew: TMaskEdit;
    bbt_Ok: TBitBtn;
    BitBtn2: TBitBtn;
    procedure bbt_OkClick(Sender: TObject);
    procedure me_PassNewExit(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure me_PassNewKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0201S: TGA0201S;

implementation
uses
    GADMCOT
    ;

{$R *.DFM}

procedure TGA0201S.bbt_OkClick(Sender: TObject);
begin
  if Length(me_PassNew.Text) = 0 then
  begin
    ShowMessage('비밀번호를 입력하세요 !');
    me_PassNew.SetFocus;
    Exit;
  end;

  if MessageDlg('비밀번호를 변경하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  GADMCOS.CDSetLogDept.Edit;
  GADMCOS.CDSetLogDept.FieldByName('PWD').AsString := me_PassNew.Text;

{  rc := GADMCOS.CDSetLogDept.ApplyUpdates(0);
  if rc <> 0 then
  begin
     GADMCOS.CDSetLogDept.UndoLastChange(True) ;
     ShowMessage('변경 실패하였습니다 !');
     exit;
  end
  else
  begin
    s_PassWrdInsa := me_PassNew.Text;
    ShowMessage('변경되었습니다 !');
    ModalResult := mrOk;
  end; }
end;

procedure TGA0201S.me_PassNewExit(Sender: TObject);
begin
  me_PassNew.Text := Trim(me_PassNew.Text);
end;

procedure TGA0201S.BitBtn2Click(Sender: TObject);
begin
  Close;
end;

procedure TGA0201S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TGA0201S.me_PassNewKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    bbt_OkClick(Sender);
end;

end.
