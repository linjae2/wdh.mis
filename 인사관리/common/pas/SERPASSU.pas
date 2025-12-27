unit SERPASSU;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, ComCtrls, StdCtrls, AdvCombo, ColCombo, Grids,   BaseGrid,
  AdvGrid, Buttons, SERPCOMM, COMMCLS1;

type
  TSERPASSF = class(TForm)
    Panel2: TPanel;
    CloseBtn: TPanel;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    ed_oldpas: TEdit;
    Label3: TLabel;
    ed_newpas: TEdit;
    Image2: TImage;
    Image1: TImage;
    Image3: TImage;
    pn_usernm: TPanel;
    Image4: TImage;
    Label4: TLabel;
    pn_locate: TPanel;
    pn_locnme: TPanel;
    pn_userid: TPanel;
    bbt_ok: TBitBtn;
    bbt_no: TBitBtn;
    procedure CloseBtnMouseDown(Sender: TObject; Button: TMouseButton;
              Shift: TShiftState; X, Y: Integer);
    procedure CloseBtnMouseUp(Sender: TObject; Button: TMouseButton;
              Shift: TShiftState; X, Y: Integer);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_noClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_okClick(Sender: TObject);
    procedure ed_oldpasKeyPress(Sender: TObject; var Key: Char);
    procedure ed_oldpasMouseUp(Sender: TObject; Button: TMouseButton;
              Shift: TShiftState; X, Y: Integer);
    procedure ed_newpasMouseUp(Sender: TObject; Button: TMouseButton;
              Shift: TShiftState; X, Y: Integer);
    procedure ed_newpasKeyPress(Sender: TObject; var Key: Char);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SERPASSF: TSERPASSF;

implementation

{$R *.dfm}

procedure TSERPASSF.CloseBtnMouseDown(Sender: TObject;
          Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
     CloseBtn.BevelInner := bvLowered;
     CloseBtn.BevelOuter := bvLowered;
end;

procedure TSERPASSF.CloseBtnMouseUp(Sender: TObject; Button: TMouseButton;
          Shift: TShiftState; X, Y: Integer);
begin
     Close;
end;

procedure TSERPASSF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     Action := caFree;
end;

procedure TSERPASSF.bbt_noClick(Sender: TObject);
begin
     Close;
end;

procedure TSERPASSF.FormShow(Sender: TObject);
begin
     pn_locate.Caption := pub_locate;
     pn_locnme.Caption := pub_locnme;
     pn_userid.Caption := pub_userid;
     pn_usernm.Caption := Pub_Krname;
     ed_oldpas.SetFocus;
end;

procedure TSERPASSF.bbt_okClick(Sender: TObject);
begin
     COMM030T := HCOMM030T.Create;
     iResult  := COMM030T.COMM030T_S1(pn_userid.Caption);
     if iResult <= 0 then begin
        COMM030T.Free; Exit;
     end;
     if COMM030T.sPasswd <> ed_oldpas.Text Then begin
        ShowMessage('▶ 기존 암호가 잘못 되었습니다...');
        ed_oldpas.SetFocus;
        COMM030T.Free; Exit;
     end;
     if ed_newpas.Text = '' Then begin
        ShowMessage('▶ 신규 암호가 잘못 되었습니다...');
        ed_newpas.SetFocus;
        COMM030T.Free; Exit;
     end;
     COMM030T.Free;

     COMM030T := HCOMM030T.Create;
     iResult  := COMM030T.COMM030T_U2(pn_userid.Caption,
                                      ed_newpas.Text,
                                      FormatDateTime('YYYYMMDD HHMMSS',Now));
     if iResult < 0 Then begin
        COMM030T.Free;
        ShowMessage('▶ 암호 수정이 잘못 되었습니다...(COMM030T UPDATE)');
        Screen.Cursor := crDefault;
        Exit;
     end;
     COMM030T.Free;

     ShowMessage('▶ 다음 접속부터 신규암호로 접속됩니다...');
     Close;
end;

procedure TSERPASSF.ed_oldpasMouseUp(Sender: TObject; Button: TMouseButton;
          Shift: TShiftState; X, Y: Integer);
begin
     (Sender As TCusTomEdit).SelectAll;
end;

procedure TSERPASSF.ed_newpasMouseUp(Sender: TObject; Button: TMouseButton;
          Shift: TShiftState; X, Y: Integer);
begin
     (Sender As TCusTomEdit).SelectAll;
end;

procedure TSERPASSF.ed_oldpasKeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 Then begin
        Key := #0;
        ed_newpas.SetFocus;
     end;
end;

procedure TSERPASSF.ed_newpasKeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 Then begin
        Key := #0;
        bbt_ok.OnClick(bbt_ok);
     end;
end;

end.
