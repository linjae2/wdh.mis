unit GA1001T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGrids, Db, DBClient, Provider,
  EntProv, eprovider, ADODB;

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
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure DBGrid1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA1001S: TGA1001S;

implementation

uses
    GADMCOT
    ;

{$R *.DFM}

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

procedure TGA1001S.FormCreate(Sender: TObject);
begin
        //----------------------------------------------------------------------
        // Description	: 공통부서테이블을 조회한다.(인사사용만)
        // Relational Table: CCDEPART
        //----------------------------------------------------------------------
        with GADMCOS do
        begin
          CDSet099.Active      := False;
          CDSet099.Active      := True;

          // 직종
          CDSet_jobtype.Active := False;
          CDSet_jobtype.Active := True;

          // 직급
          CDSet007.Active      := False;
          CDSet007.Active      := True;
        end;
end;

end.
