unit SMRUPASS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls;

type
  TSMRFPASS = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    EditPassword1: TEdit;
    EditPassword2: TEdit;
    BitBtnSave: TBitBtn;
    BitBtnClose: TBitBtn;
    Panel3: TPanel;
    procedure BitBtnCloseClick(Sender: TObject);
    procedure BitBtnSaveClick(Sender: TObject);
    procedure EditPassword1Change(Sender: TObject);
    procedure EditPassword2Change(Sender: TObject);
    procedure BitBtnSaveKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SMRFPASS: TSMRFPASS;

implementation
uses SMRUMAIN,SMRUCOMM,smr_dta_server_c, ComFunc;

{$R *.DFM}

procedure TSMRFPASS.EditPassword1Change(Sender: TObject);
begin
     if Length(EditPassword1.text) = EditPassword1.MaxLength then
        EditPassword2.SetFocus;
end;

procedure TSMRFPASS.EditPassword2Change(Sender: TObject);
begin
     if Length(EditPassword2.text) = EditPassword2.MaxLength then begin
        BitBtnSave.Enabled := True;
        BitBtnSave.SetFocus;
     end;
end;

procedure TSMRFPASS.BitBtnSaveKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if Key = 13 then BitBtnSaveClick(Sender);
end;

procedure TSMRFPASS.BitBtnSaveClick(Sender: TObject);
var  v_password, v_pwupdtt, v_userid : String;
     rows : Integer;
begin
try
     Screen.Cursor := crHourglass;
      
     //두번 입력한 새 비밀번호가 동일한 지 확인
     if EditPassword1.Text <> EditPassword2.Text then begin
        MessageDlg('입력이 잘못 되었습니다. 다시 시도하십시요!',
                    mtInformation,[mbOk], 0);
        EditPassword1.Text := '';
        EditPassword2.Text := '';
        EditPassword1.SetFocus;
        exit;
     end
     else begin
        v_password :=EditPassword1.text ;
	     v_pwupdtt:= SMRFMAIN.EditSysdate.Text;
	     v_userid := g_userid;
        rows := smr_dta_Updpass(v_password,v_pwupdtt,v_userid);
        if IsRpcError('smr_dta_UpdPass',rows) then Exit;

        if rows = 0 then begin
           MessageDlg('PASSWORD 변경 실패!',mtInformation,[mbOk], 0);
           exit;
        end;
        BitBtnClose.SetFocus;
        
     end;

     finally 
        BitBtnSave.Enabled := False;
        Screen.Cursor := crDefault;
     end;
end;

procedure TSMRFPASS.BitBtnCloseClick(Sender: TObject);
begin
     close;
end;

procedure TSMRFPASS.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     release;
end;

procedure TSMRFPASS.FormDestroy(Sender: TObject);
begin
     SMRFPASS := nil;
end;

end.


