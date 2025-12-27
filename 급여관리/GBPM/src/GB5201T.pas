unit GB5201T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, DBClient, StdCtrls, Buttons, ExtCtrls, ADODB;

type
  TGB5201S = class(TForm)
    DBGrid1: TDBGrid;
    bbt_Exit: TBitBtn;
    Timer1: TTimer;
    bbt_OK: TBitBtn;
    CDSet_Zip: TADOQuery;
    CDSet_ZipZIPCODE: TStringField;
    CDSet_ZipZIPNM: TStringField;
    CDSet_ZipAREANAME: TStringField;
    CDSet_ZipAREACODE: TStringField;
    CDSet_ZipBUNJI: TStringField;
    CDSet_ZipHO: TStringField;
    DS_Zip: TDataSource;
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
    procedure ZipCode_Open_Procedure(ZIPNAME,ZIPCODE : String);
  end;

var
  GB5201S: TGB5201S;

implementation

uses GBDMT;

{$R *.DFM}

procedure TGB5201S.ZipCode_Open_Procedure(ZIPNAME,ZIPCODE : String);
begin
  with CDSet_Zip do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM GAZIPNOT ');
    Sql.Add('WHERE 1  =  1  ');
    if Trim(ZIPNAME) <> '' then
    Sql.Add('  AND ZIPNM LIKE ''%' +  Trim(ZIPNAME) + '%'' ');
    if Trim(ZIPCODE) <> '' then
    Sql.Add('  AND ZIPCODE  LIKE ''%' +  Trim(ZIPCODE) + '%'' ');
    Sql.Add('ORDER BY ZIPCODE, ZIPNM ');
    Open;
  end;
end;


procedure TGB5201S.FormCreate(Sender: TObject);
var
  i : SmallInt;
begin
(*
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
(*
  GBDMS.ZipCode_Open_Procedure(Trim(ed_Town.Text),'');

    if GBDMS.CDSet_Zip.RecordCount < 1 Then
    begin
      ShowMessage('해당 이름의 주소가 존재하지 않습니다!');
      GBDMS.CDSet_Zip.Active:= False;
    end;

  Timer1.Enabled := True;
*)  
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
//  GBDMS.CDSet_Zip.IndexName := Column.Field.FieldName;
end;

procedure TGB5201S.bbt_OKClick(Sender: TObject);
begin
  s_ZipName := CDSet_Zip.FieldByname('ZIPNM').AsString;
  s_ZipCode := CDSet_Zip.FieldByname('ZIPCODE').AsString;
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
