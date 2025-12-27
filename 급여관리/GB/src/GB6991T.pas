unit GB6991T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, StdCtrls, Buttons, Grids, DBGrids, ComCtrls, ADODB;

type
  TGB6991S = class(TForm)
    DBGrid1: TDBGrid;
    bbt_Exit: TBitBtn;
    bbt_OK: TBitBtn;
    DS1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1Lu_JikJong: TStringField;
    CDSet1GB: TStringField;
    CDSet1ID: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1ADJMT_DT: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    StatusBar1: TStatusBar;
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_OKClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB6991S: TGB6991S;

implementation

uses mUtils, GBDMT, GB6990T;

{$R *.DFM}

procedure TGB6991S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB6991S := nil;
  Action  := caFree;
end;

procedure TGB6991S.bbt_ExitClick(Sender: TObject);
begin
  GB6991S.Close;
end;

procedure TGB6991S.DBGrid1TitleClick(Column: TColumn);
begin
  if Not Column.Field.Lookup then
  begin
    Screen.Cursor := crHourglass;
    CDSet1.IndexName := Column.Field.FieldName;
    DBGrid1.ShowHint := False;
    Screen.Cursor := crArrow;
  end
  else
  begin
    DBGrid1.ShowHint := True;
    DBGrid1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB6991S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return Then
    bbt_OKClick(Sender)
  else if Key = vk_Escape Then
    bbt_ExitClick(Sender);
end;

procedure TGB6991S.bbt_OKClick(Sender: TObject);
var
  i : Byte;
begin
  if CDSet1GB.Value = '정규' Then
    i := 0
  else if CDSet1GB.Value = '중간' Then
    i := 1;

  GB6990S.ed_ID.Text := CDSet1ID.AsString;
  GB6990S.ed_NM.Text := CDSet1NM.AsString;
  GB6990S.ADJMT_DT   :=  CDSet1ADJMT_DT.Value;
  GB6990S.rg_GB.ItemIndex := i;

  bbt_ExitClick(Sender);
end;

procedure TGB6991S.FormShow(Sender: TObject);
begin
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB6991S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

end.
