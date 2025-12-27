//------------------------------------------------------------------------------
// 프로그램명 : 인사공통코드관리(GA0900S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA0900T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, DBClient,  StdCtrls, Mask, DBCtrls, Buttons, ExtCtrls,
  ADODB, ComCtrls;

type
  TGA0900S = class(TForm)
    DS1: TDataSource;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    DBEditCCD: TDBEdit;
    DBEditCODNAME: TDBEdit;
    DSga1code: TDataSource;
    Panel5: TPanel;
    Panel1: TPanel;
    CDSetga1code: TADOQuery;
    CDSetga1codeCODEGUBN: TStringField;
    CDSetga1codeCODNAME: TStringField;
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODEGUBN: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1ETC: TStringField;
    CDSet1YN: TStringField;
    CDSet1CODNM2: TStringField;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    bbt_close: TBitBtn;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_printClick(Sender: TObject);
    procedure DSga1codeDataChange(Sender: TObject; Field: TField);
    procedure CDSet1NewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA0900S: TGA0900S;

implementation

uses
    GADMCOT,
    GA0900B
    ;

{$R *.DFM}


procedure TGA0900S.FormShow(Sender: TObject);
begin
//  if (s_INSA_CLS <> '0') then
//    CDSetga1code.ProviderName := 'EPga2code' ;   gaa_sel_CCCODELT02

  Screen.Cursor := crHourGlass;

  //---------------------------------------------------------------------------
  // Description	: 공통코드구분테이블을 조회한다.(인사계용)
  // Relational Table: CCCODELT
  //---------------------------------------------------------------------------
  CDSetga1code.Active    := False;         // gaa_sel_CCCODELT01
  CDSetga1code.Active    := True;

  Screen.Cursor := crDefault;

{
#+------------------------------------------------------------------------------+
#|	RPC Name	: gaa_sel_CCCODELT01					|
#|	Description	: 공통코드구분테이블을 조회한다.(인사계용)		|
#|	Relational Table: CCCODELT						|
#+------------------------------------------------------------------------------+
gaa_sel_CCCODELT01:
select
	[CHAR]	CODEGUBN,
	[CHAR]	CODNAME,
	[CHAR]	CLASS,
	[CHAR]	JOBID
from CCCODELT
where CODEGUBN in ('003','005','006','007','008','009','010',
	'012','013','014','015','016','017','018','019',
	'021','022','023','024','025','026','027','028','029','030',
	'031','032','033','040','041','042','043','044','045','054','055')
order by CODNAME
;

#+------------------------------------------------------------------------------+
#|	RPC Name	: gaa_sel_CCCODELT02					|
#|	Description	: 공통코드구분테이블을 조회한다.(교육연구부용)		|
#|	Relational Table: CCCODELT						|
#+------------------------------------------------------------------------------+
gaa_sel_CCCODELT02:
select 
	[CHAR]	CODEGUBN,
	[CHAR]	CODNAME,
	[CHAR]	CLASS,
	[CHAR]	JOBID
from CCCODELT
where CODEGUBN in ('047','048','049','050')
order by CODNAME
;
}

end;

procedure TGA0900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0900S := nil;
   Action := caFree;
end;

procedure TGA0900S.bbt_closeClick(Sender: TObject);
begin
   GA0900S.Close;
end;

procedure TGA0900S.bbt_saveClick(Sender: TObject);
begin
   Screen.Cursor := crSQLWait;

   //---------------------------------------------------------------------------
	 // Description	: 공통코드테이블에 입력 한다.
   // Relational Table: CCCODEST
   //---------------------------------------------------------------------------
   Try
     if ( CDSet1.State in [ dsEdit, dsInsert] ) then
     begin
       CDSet1.Post;
       MessageDlg('저장하였습니다.', mtInformation, [mbOk], 0);
     end;
     
   Except on E : Exception do
   begin
     raise;
       MessageBox(Self.Handle, pchar(E.Message),'확인',MB_ICONINFORMATION + MB_OK);
       screen.Cursor := crDefault;
       Exit;
     end;
   end;  // End Except

   Screen.Cursor := crDefault;
end;

procedure TGA0900S.bbt_deleteClick(Sender: TObject);
begin
   //---------------------------------------------------------------------------
	 // Description	: 공통코드테이블에 삭제한다.
   // Relational Table: CCCODEST
   //---------------------------------------------------------------------------
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   Try
     if CDSet1.RecordCount > 0 then
     begin
       case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
          mrYes :
            CDSet1.Delete;
        end;
     end;

   Except on E : Exception do
   begin
     raise;
       MessageBox(Self.Handle, pchar(E.Message),'확인',MB_ICONINFORMATION + MB_OK);
       screen.Cursor := crDefault;
       Exit;
     end;
   end;  // End Except 
end;

procedure TGA0900S.bbt_inputClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
  CDSet1.Append;

  DBGrid2.SetFocus;
end;

procedure TGA0900S.DS1DataChange(Sender: TObject; Field: TField);
begin
   if Length(CDSet1.FieldByName('CCD').AsString)  > 4  then
     MessageDlg('코드를 4자리 이하로 입력하십시요', mtWarning, [mbOk], 0);
end;

procedure TGA0900S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
var
  rc : Integer;
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes :
          Post;
        mrCancel :
          CanClose := False;
    end;
end;

procedure TGA0900S.bbt_printClick(Sender: TObject);
begin
   if CDSet1.IsEmpty then
   begin
     MessageDlg('출력할 내용이 없습니다. !', mtInformation, [mbOk], 0);
     Exit;
   end;

   Screen.Cursor := crHourGlass ;

   GA0900R := TGA0900R.create(Application);

   GADMCOS.CDSet_Sysdate.Active := False;
   GADMCOS.CDSet_Sysdate.Active := True;

   with GA0900R do
   begin
     QRLabelSubject.Caption := CDSetga1code.FieldByName('CODNAME').AsString;
     QRLabelDate.Caption    := Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,1,4)
                          +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,5,2)
                          +'-'+Copy(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString,7,2);

     Screen.Cursor := crDefault ;

     if (Sender as TBitBtn).Tag = 1 then
     begin
       QuickRep1.Preview;
       Free;
     end
     else if (Sender as TBitBtn).Tag = 2 then
     begin
       QuickRep1.Print;
       Free;
     end;
   end;
end;

procedure TGA0900S.DSga1codeDataChange(Sender: TObject; Field: TField);
begin
  //---------------------------------------------------------------------------
  // Description	: 공통코드테이블을 조회한다.(전부)
  // Relational Table: CCCODEST
  //---------------------------------------------------------------------------
   with CDSet1 do
   begin
     Close;
     SQL.Clear;
     SQL.Add('SELECT CCD, CODEGUBN, CODNAME, ETC, YN, CODNM2 ');
     SQL.Add('FROM CCCODEST ');
     SQL.Add('WHERE CODEGUBN = :CODEGUBN ');
     SQL.Add('ORDER BY CCD, CODNAME ');

     Parameters.ParamByName('CODEGUBN').Value :=  CDSetga1code.FieldValues['CODEGUBN'];
     
     open;
   end;
end;

procedure TGA0900S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('CODEGUBN').AsString  := CDSetga1code.FieldValues['CODEGUBN'];
   CDSet1.FieldByName('YN').AsString  := 'Y' ;
end;

end.

