//------------------------------------------------------------------------------
// 프로그램명 : 근태사유코드관리(GA1700S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GB0170T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, DBCtrls, StdCtrls, Mask, DBGrids, Grids, DBGridEH, Buttons,
  ExtCtrls, ADODB, Variants, ComCtrls, RzPanel;

type
  TGB0170S = class(TForm)
    DS2: TDataSource;
    CDSet2: TADOQuery;
    CDSet1: TADOQuery;
    DS1: TDataSource;
    CDSet1CCD: TStringField;
    CDSet1CODEGUBN: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1ETC: TStringField;
    CDSet1YN: TStringField;
    CDSet2CLS_CD: TStringField;
    CDSet2RSN_CD: TStringField;
    CDSet2RSN_NM: TStringField;
    CDSet2KYUNGJO_NM: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet1SORT: TBCDField;
    CDSet1CODNM2: TStringField;
    CDSet2SORT: TBCDField;
    CDSet2MONY: TBCDField;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    GroupBox2: TGroupBox;
    Label1: TLabel;
    DBGridEH2: TDBGridEH;
    bbt_delete: TBitBtn;
    bbt_input: TBitBtn;
    bbt_save: TBitBtn;
    DBEditCCD: TDBEdit;
    DBEditCODNAME: TDBEdit;
    bbt_close: TBitBtn;
    Panel3: TPanel;
    GroupBox1: TGroupBox;
    DBGridEH1: TDBGridEH;
    RzPanel2: TRzPanel;
    RzPanel1: TRzPanel;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure DS2DataChange(Sender: TObject; Field: TField);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DS1DataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB0170S: TGB0170S;

implementation

uses GBDMT     ;

{$R *.DFM}

procedure TGB0170S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    //--------------------------------------------------
    //  Description	: GADMCOS.CDSet003
    //  공통코드테이블에서 근태구분을 조회한다.
    //  CCCODEST
    //--------------------------------------------------

    CDSet1.Active        := False;
    CDSet1.Active        := True;

  finally
    Screen.Cursor := crDefault;
  end;  
end;

procedure TGB0170S.bbt_closeClick(Sender: TObject);
begin
   GB0170S.Close;
//   GA0170S.Free;
end;

procedure TGB0170S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB0170S := nil;
   Action := caFree;
end;

procedure TGB0170S.bbt_inputClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet2.Append;
   DBGridEH1.SetFocus;
end;

procedure TGB0170S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet2.RecordCount > 0 then
   begin
      sString := '근태사유 : ' + CDSet2.FieldByName('RSN_NM').Value;
      case MessageDlg(sString + ' 코드를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          sString := InputBox('삭제 확인', '삭제 비밀번호 입력', '');
          if sString = 'insa' then
          begin
            CDSet2.Delete;
            ShowMessage('삭제하였습니다.');
          end
          else
            ShowMessage('비밀번호를 다시 입력하십시오.');
        end;
      end;
   end;
end;

procedure TGB0170S.bbt_saveClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crSQLWait;

    //---------------------------------------------------------------------------
    // Description	: 근태사유테이블에 삽입한다.
    // Relational Table: GAVACCDT
    //---------------------------------------------------------------------------
    if ( CDSet2.State in [ dsEdit, dsInsert] ) then
    begin
      sString := '근태사유 : ' + CDSet2.FieldByName('RSN_NM').Value;
      CDSet2.Post;
      MessageDlg(sString + '를(을) 저장하였습니다.', mtInformation, [mbOk], 0);
    end;

  finally
    Screen.Cursor := crArrow;
  end;
end;

procedure TGB0170S.DS2DataChange(Sender: TObject; Field: TField);
begin
   if Length(CDSet2.FieldByName('RSN_CD').AsString)  > 4  then
      MessageDlg('사유코드를 4자리로 입력하십시요', mtWarning, [mbOk], 0);
end;

procedure TGB0170S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
{
   with CDSet2 do
     if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                  Post;
                end;
        mrCancel : CanClose := False;
   end;
}
end;

procedure TGB0170S.DS1DataChange(Sender: TObject; Field: TField);
begin
   with CDSet2 do
   begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM GAVACCDT ');
     Sql.Add('WHERE CLS_CD = :CLS_CD ');
     Sql.Add('ORDER BY CONVERT(INTEGER, RSN_CD)');

//     Parameters.ParamByName('RSN_CD').Value :=  CDSet1.Fields.Fields[0].AsVariant;
     Parameters.ParamByName('CLS_CD').Value :=  CDSet1.Fields.Fields[0].AsVariant;
     open;
   end;
end;

end.


