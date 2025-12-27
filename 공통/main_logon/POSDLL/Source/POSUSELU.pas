unit POSUSELU;

interface

uses
  Windows,  Messages, SysUtils, Classes,  Graphics, IniFiles,
  Controls, Forms,    Dialogs,  StdCtrls, Grids,    FmxUtils, Buttons,
  ExtCtrls, UltraGrid;

type
  TPOSFSELU = class(TForm)
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    UltraGrid1: TUltraGrid;
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure StringGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    LoginTime: String;
  public
  end;

var
  POSFSELU: TPOSFSELU;

  
implementation


uses POSUMAIN, POSUMAIL, DLLUnit;

{$R *.DFM}


procedure TPOSFSELU.BitBtn1Click(Sender: TObject);
begin
    POSFMAIL.LabelUSERID.Caption := UltraGrid1.Cells[0,UltraGrid1.Row];
    POSFMAIL.Edit1.Text := UltraGrid1.Cells[1, UltraGrid1.Row];
    POSFMAIL.LabelDEPT.Caption   := UltraGrid1.Cells[2,UltraGrid1.Row];
    close;
end;

procedure TPOSFSELU.BitBtn2Click(Sender: TObject);
begin
    close;
end;

procedure TPOSFSELU.StringGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
    if Key = VK_RETURN then begin
        POSFMAIL.Tag := 1;
        BitBtn1Click(Sender);
    end;
    if Key = VK_ESCAPE then begin
        POSFMAIL.Tag := 0;
        BitBtn2Click(Sender);
    end;
end;

procedure TPOSFSELU.FormShow(Sender: TObject);
begin
  if not LoginWrite(Self.Name, LoginTime) then
    raise Exception.Create(Self.Name+' 로그 기록에 실패하였습니다.');
end;

procedure TPOSFSELU.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  LogoutWrite(Self.Name, LoginTime);
end;

end.
