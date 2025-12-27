//------------------------------------------------------------------------------
// 프로그램명 : 이름으로 검색(GA1001S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA1001T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, DBClient, ADODB;

type
  TGA1001S = class(TForm)
    DBGrid1: TDBGrid;
    Panel1: TPanel;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    DSnm: TDataSource;
    CDSetnm: TADOQuery;
    CDSetnmID2: TStringField;
    CDSetnmNM2: TStringField;
    CDSetnmDEPT_CD2: TStringField;
    CDSetnmLu_DEPT_CD2: TStringField;
    CDSetnmJOBTYPE_CD2: TStringField;
    CDSetnmPOSRK_CD2: TStringField;
    CDSetnmLu_JOBTYPE_CD2: TStringField;
    CDSetnmLu_POSRK_CD2: TStringField;
    CDSetnmSSN2: TStringField;
    CDSetnmRET_DTE2: TStringField;
    EPnmv: TADOQuery;
    EPnmvID: TStringField;
    EPnmvNM: TStringField;
    EPnmvSSN: TStringField;
    EPnmvJOBTYPE_CD: TStringField;
    EPnmvPOSRK_CD: TStringField;
    EPnmvDEPT_CD: TStringField;
    EPnmvRET_DTE: TStringField;
    EPnmvLu_DEPT_CD: TStringField;
    EPnmvLu_JOBTYPE_CD: TStringField;
    EPnmvLu_POSRK_CD: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1001S: TGA1001S;

implementation

uses
    GADMCOT,
    mUtils
    ;

{$R *.DFM}


procedure TGA1001S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    with GADMCOS do
    begin
      // 직급
      CDSet007.Active := False;
      CDSet007.Active := True;
      // 직종
      CDSet_jobtype.Active := False;
      CDSet_jobtype.Active := True;

      CDSet099.Active := False;
      CDSet099.Active := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA1001S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := CaFree;
end;

procedure TGA1001S.BitBtn1Click(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TGA1001S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA1001S.DBGrid1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   //enter 키 눌렀을때
   if ( key = vk_return )  then
      BitBtn1Click(Sender);
end;


end.
