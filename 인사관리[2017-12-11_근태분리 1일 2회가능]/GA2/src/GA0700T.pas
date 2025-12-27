unit GA0700T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Grids, DBGrids, ExtCtrls, Db, DBClient, ADODB;

type
  TGA0700S = class(TForm)
    Panel1: TPanel;
    DBGrid1: TDBGrid;
    ed_DEPT: TEdit;
    Label1: TLabel;
    bbt_OK: TBitBtn;
    bbt_Cancel: TBitBtn;
    DS_DEPT: TDataSource;
    CDSet_DEPT: TADOQuery;
    CDSet_DEPTDEPT_CD: TStringField;
    CDSet_DEPTDEPT_NM: TStringField;
    procedure bbt_CancelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ed_DEPTKeyPress(Sender: TObject; var Key: Char);
    procedure ed_DEPTChange(Sender: TObject);
    procedure bbt_OKClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0700S: TGA0700S;

implementation

uses GADMCOT;
{$R *.DFM}

procedure TGA0700S.bbt_CancelClick(Sender: TObject);
begin
  Close;
end;

procedure TGA0700S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TGA0700S.ed_DEPTKeyPress(Sender: TObject; var Key: Char);
begin
  if Key <> #13 then
    Exit;

   try
     Screen.Cursor := crSqlWait;
     with CDSet_dept do
     begin
          Sql.Clear;
          Sql.Add(' SELECT 	DEPT_CD,DEPT_NM FROM CCDEPART ');
          Sql.Add(' WHERE  DEPT_NM LIKE ''%' + Trim(ed_DEPT.Text) + '%'' ');
          Sql.Add('   AND GA_YN IS NOT NULL ');
          Open;
     end;
     if CDSet_dept.IsEmpty then
     begin
       ShowMessage('조회결과가 없습니다 !');
        Exit;
     end;
   finally
     Screen.Cursor := crDefault;
   end;

end;

procedure TGA0700S.ed_DEPTChange(Sender: TObject);
begin
  if CDSet_dept.Active then
    CDSet_dept.Active := False;
end;

procedure TGA0700S.bbt_OKClick(Sender: TObject);
begin
  if CDSet_dept.Active = False then
  begin
    ShowMessage('부서명을 조회하세요 !');
    Exit;
  end;

  if CDSet_dept.IsEmpty then
  begin
    ShowMessage('조회결과가 없습니다 !');
    Exit;
  end;

  ModalResult := mrOk;
end;

procedure TGA0700S.DBGrid1DblClick(Sender: TObject);
begin
  bbt_OKClick(Sender);
end;

end.
