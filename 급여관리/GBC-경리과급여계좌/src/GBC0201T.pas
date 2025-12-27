unit GBC0201T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls;

type
  TGBC0201S = class(TForm)
    Label2: TLabel;
    Bevel2: TBevel;
    me_Pass: TMaskEdit;
    Label1: TLabel;
    Bevel1: TBevel;
    me_PassNew: TMaskEdit;
    bbt_Ok: TBitBtn;
    bbt_Exit: TBitBtn;
    procedure bbt_OkClick(Sender: TObject);
    procedure me_PassNewExit(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure me_PassNewKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    rc : Double;
  public
    { Public declarations }
  end;

var
  GBC0201S: TGBC0201S;

implementation
uses GBDMT;

{$R *.DFM}

procedure TGBC0201S.bbt_OkClick(Sender: TObject);
begin
  if Length(me_PassNew.Text) = 0 then
  begin
    ShowMessage('비밀번호를 입력하세요 !');
    me_PassNew.SetFocus;
    Exit;
  end;

  if MessageDlg('비밀번호를 변경하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  //GBDMT.CDSetLogDept.Edit;
  //GBDMT.CDSetLogDept.FieldByName('PWD').AsString := me_PassNew.Text;

  //rc := GBDMT.CDSetLogDept.ApplyUpdates(0);
  if rc <> 0 then
  begin
     //GBDMT.CDSetLogDept.UndoLastChange(True) ;
     ShowMessage('변경 실패하였습니다 !');
     exit;
  end
  else
  begin
    s_PassWrdInsa := me_PassNew.Text;
    ShowMessage('변경되었습니다 !');
    ModalResult := mrOk;
  end;
end;

procedure TGBC0201S.me_PassNewExit(Sender: TObject);
begin
  me_PassNew.Text := Trim(me_PassNew.Text);
end;

procedure TGBC0201S.bbt_ExitClick(Sender: TObject);
begin
  Close;
end;

procedure TGBC0201S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TGBC0201S.me_PassNewKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    bbt_OkClick(Sender);
end;

end.
