unit GB1112T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, DBClient, ADODB, ComCtrls;

type
  TGB1112S = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    bbt_Close: TBitBtn;
    bbt_Confirm: TBitBtn;
    DSnm: TDataSource;
    lb_Help: TLabel;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmLu_CostUntNm: TStringField;
    CDSetnmLu_JobNm: TStringField;
    CDSetnmLu_PosrkNm: TStringField;
    CDSetnmPYSTEP: TStringField;
    CDSetnmIN_DTE: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmCOST_UNT_CD: TStringField;
    StatusBar1: TStatusBar;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ConfirmClick(Sender: TObject);
    procedure bbt_CloseClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1TitleClick(Column: TColumn);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1112S: TGB1112S;

implementation

uses  GBDMT;

{$R *.DFM}

procedure TGB1112S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
{GB1110T에서 Free를 하므로 여기서 할 필요가 없다.
 여기서 Free를 하면 Error발생}
//  Action := CaFree;
end;

procedure TGB1112S.bbt_CloseClick(Sender: TObject);
begin
  Close;
end;

procedure TGB1112S.bbt_ConfirmClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TGB1112S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      bbt_ConfirmClick(Sender);
end;

procedure TGB1112S.DBGrid1DblClick(Sender: TObject);
begin
  // DoubleClick시
  bbt_ConfirmClick(Sender);
end;

procedure TGB1112S.DBGrid1TitleClick(Column: TColumn);
begin
  {calculated 또는 Lookup된 column은 정렬이 안된다.}
  if not ( Column.Field.Calculated or Column.Field.Lookup ) then
  begin
    CDSetnm.IndexName := Column.Field.FieldName;
    DBGrid1.ShowHint := False;
  end
  else
  begin
    DBGrid1.ShowHint := True;
    DBGrid1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB1112S.FormCreate(Sender: TObject);
begin
     if GBDMS.CDSet005.Active = False then GBDMS.CDSet005.Active := True;
     if GBDMS.CDSet007.Active = False then GBDMS.CDSet007.Active := True;
     if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
end;

procedure TGB1112S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
//     if GBDMS.CDSet005.Active = True then GBDMS.CDSet005.Active := False;
//     if GBDMS.CDSet007.Active = True then GBDMS.CDSet007.Active := False;
//     if GBDMS.CDSet098.Active = True then GBDMS.CDSet098.Active := False;
end;

end.
