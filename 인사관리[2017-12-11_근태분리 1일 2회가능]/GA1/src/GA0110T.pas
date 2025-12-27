//------------------------------------------------------------------------------
// 프로그램명 : 상훈코드관리(GA0110S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA0110T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, DBGridEH, StdCtrls, Buttons,  ExtCtrls, ADODB;

type
  TGA0110S = class(TForm)
    Panel2: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_input: TBitBtn;
    bbt_find: TBitBtn;
    DBGridEH1: TDBGridEH;
    DS1: TDataSource;
    CDSet1: TADOQuery;
    CDSet1AWARD_CD: TStringField;
    CDSet1AWARD_NM: TStringField;
    CDSet1ADDPTS: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure DBGridEH1TitleBtnClick(Sender: TObject; ACol: Integer;
      Column: TColumnEH);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0110S: TGA0110S;

implementation

uses GADMCOT;

{$R *.DFM}

procedure TGA0110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0110S := nil;
   Action := caFree;
end;

procedure TGA0110S.bbt_closeClick(Sender: TObject);
begin
   GA0110S.Close;
   GA0110S.Free;
end;

procedure TGA0110S.bbt_inputClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet1.Append;
end;

procedure TGA0110S.bbt_findClick(Sender: TObject);
begin
   Screen.Cursor := crHourGlass; //모래시계시작
   CDSet1.Active := True;
   Screen.Cursor := crDefault;   //모래시계끝
end;

procedure TGA0110S.bbt_deleteClick(Sender: TObject);
begin
// Delete를 사용하여 데이터를 삭제한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
  CDSet1.Delete;
//  CDSet1.ApplyUpdates(0);
end;

procedure TGA0110S.bbt_saveClick(Sender: TObject);
begin
   CDSet1.Post;// .ApplyUpdates(0);
end;

procedure TGA0110S.DBGridEH1TitleBtnClick(Sender: TObject; ACol: Integer;
  Column: TColumnEH);
begin
   //CDSet1.IndexFieldNames := column.FieldName; //정열한다
end;

end.
