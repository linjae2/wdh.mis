unit GB5221T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, ComCtrls;

type
  TGB5221S = class(TForm)
    bbt_OK: TBitBtn;
    bbt_Exit: TBitBtn;
    DBGEH_Hospi: TDBGridEH;
    StatusBar1: TStatusBar;
    procedure bbt_OKClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure DBGEH_HospiKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5221S: TGB5221S;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5221S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Pw_Pla.First;
  DBGEH_Hospi.SetFocus;
end;

procedure TGB5221S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5221S := nil;
  Action := caFree;
end;                            

procedure TGB5221S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Escape Then
    bbt_ExitClick(Sender);
end;

procedure TGB5221S.bbt_OKClick(Sender: TObject);
begin
  Close;
end;

procedure TGB5221S.bbt_ExitClick(Sender: TObject);
begin
  GBDMS.CDSet_Pw_Pla.Last;
  GBDMS.CDSet_Pw_Pla.Next;
  Close;
end;

procedure TGB5221S.DBGEH_HospiKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_OKClick(Sender);
end;

end.
