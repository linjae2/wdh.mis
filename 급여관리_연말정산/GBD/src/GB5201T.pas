unit GB5201T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, DBClient, StdCtrls, Buttons, ExtCtrls;

type
  TGB5201S = class(TForm)
    DBGrid1: TDBGrid;
    bbt_Exit: TBitBtn;
    Timer1: TTimer;
    bbt_OK: TBitBtn;
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Timer1Timer(Sender: TObject);
    procedure bbt_OKClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1TitleClick(Column: TColumn);
  private
    ed_Town : TEdit;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB5201S: TGB5201S;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5201S.FormCreate(Sender: TObject);
var
  i : SmallInt;
begin
  with Screen.ActiveForm do
  begin
    for i := 0 to ComponentCount - 1 do
    begin
      if (Components[i] is TEdit) Then
      begin
        if Components[i].Name = 'ed_Town' Then
          ed_Town := (Components[i] as TEdit);
      end;
    end;
  end;

  with GBDMS do
  begin
    CDSet_Zip.Active:= False;
    //EP_Zip.SelectRPC.Params.ParamByName('ZIPCODE_i').Value := '';
    //EP_Zip.SelectRPC.Params.ParamByName('ZIPNM_i').Value := ed_Town.Text;
    CDSet_Zip.Active:= True;

    if CDSet_Zip.RecordCount < 1 Then
    begin
      ShowMessage('해당 이름의 주소가 존재하지 않습니다!');
      GBDMS.CDSet_Zip.Active:= False;
    end;
  end;

  Timer1.Enabled := True;
end;

procedure TGB5201S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Escape Then
    bbt_ExitClick(Sender);
end;

procedure TGB5201S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB5201S := nil;
  Action := caFree;
end;

procedure TGB5201S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
 if key = vk_return Then
   close;
end;

procedure TGB5201S.DBGrid1TitleClick(Column: TColumn);
begin
  GBDMS.CDSet_Zip.IndexName := Column.Field.FieldName;
end;

procedure TGB5201S.bbt_OKClick(Sender: TObject);
begin
  close;
end;

procedure TGB5201S.bbt_ExitClick(Sender: TObject);
begin
  GBDMS.CDSet_Zip.Active:= False;
  Close;
end;

procedure TGB5201S.Timer1Timer(Sender: TObject);
begin
  if GBDMS.CDSet_Zip.Active = False Then
    Close
  else if GBDMS.CDSet_Zip.RecordCount = 1 Then
    Close;

  Timer1.Enabled := False;
end;

end.
