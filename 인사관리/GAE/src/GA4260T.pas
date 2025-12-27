//------------------------------------------------------------------------------
// 프로그램명 : 교육승인(부서장)(GA4260S)
// 서버명     :
// 개발일자   : 2004.05.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA4260T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Mask, StdCtrls, Spin, Grids, DBGrids, Buttons, ExtCtrls, DBGridEH, Db,
  DBClient, Provider, EntProv, endbclient, eprovider, ADODB;

type
  TGA4260S = class(TForm)
    Panel2: TPanel;
    bbt_close: TBitBtn;
    Panel1: TPanel;
    DBGridEH1: TDBGridEH;
    bbt_find: TBitBtn;
    bbt_save: TBitBtn;
    bbt_delete: TBitBtn;
    EP1: TEnteraProvider;
    DS1: TDataSource;
    Edit1: TEdit;
    Label1: TLabel;
    CDSet1: TADOQuery;
    CDSet1EDU_CRSE_CD: TStringField;
    CDSet1EDU_YR: TStringField;
    CDSet1EDU_ORD_NUM: TIntegerField;
    CDSet1Lu_EDU_CRSE_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1REQ_DTETM: TStringField;
    CDSet1WORDER: TIntegerField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1EDU_APPR_YN: TStringField;
    CDSet1EDU_PLACE: TStringField;
    CDSet1EDU_SDTE: TStringField;
    CDSet1EDU_EDTE: TStringField;
    CDSet1LECT_NM: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure CDSet1BeforeInsert(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure DBGridEH1CellClick(Column: TColumnEH);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA4260S: TGA4260S;

implementation

uses
    GADMCOT,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA4260S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA4260S := nil;
   Action := caFree;
end;

procedure TGA4260S.bbt_closeClick(Sender: TObject);
begin
   GA4260S.Close;
end;

procedure TGA4260S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    //조회버튼을 누르면 Login ID를 이용하여 자기에게 교육승인을
    //요청한 부하직원을 조회한다.
    // Gloval 변수를 대입해야함.
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAEDAPPT02					|
    //	Description	: 부서장의 교육응시자 테이블 조회.			|
    //	Relational Table: GAEDAPPT,GAEDCHAT					|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;
    
    sString := ' SELECT A.*, '
              +'    C.NM NM,               '
              +'    B.EDU_PLACE EDU_PLACE, '		//*교육장소*/
              +'    B.EDU_SDTE EDU_SDTE,	 '		//*교육시작일*/
              +'    B.EDU_EDTE EDU_EDTE,	 '		//*교육종료일*/
              +'    B.LECT_NM  LECT_NM     '
              +' FROM GAEDAPPT A, GAEDCHAT B, GAINSAMT C '
              +' WHERE A.APPR_ID = ''' + Trim(edit1.text) + ''' '
              +' AND A.ID = C.ID '
              +' AND A.EDU_CRSE_CD = B.EDU_CRSE_CD '
              +' AND A.EDU_YR = B.EDU_YR           '
              +' AND A.EDU_ORD_NUM = B.EDU_ORD_NUM';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4260S.bbt_deleteClick(Sender: TObject);
begin
   if CDSet1.Active then
      case MessageDlg('삭제하시겠습니까?', mtConfirmation,
        [mbYes, mbNo], 0) of
         mrYes :
           CDSet1.Delete;
      end;
end;

procedure TGA4260S.bbt_saveClick(Sender: TObject);
begin
  // 변경된 레코드가 존재하면 저장되도록 설정.
  if (CDSet1.State in [dsEdit,dsInsert])  then
  begin
     CDSet1.Post;
     ShowMessage('저장되었습니다');
     exit;
  end;
end;

procedure TGA4260S.CDSet1BeforeInsert(DataSet: TDataSet);
begin
   Abort;
end;

procedure TGA4260S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
     if ( State in [dsEdit, dsInsert] ) then
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                        [mbYes,mbNo,mbCancel], 0) of
           mrYes   : Post;
           mrCancel: CanClose := False;
        end; 
end;

procedure TGA4260S.DBGridEH1CellClick(Column: TColumnEH);
begin
//   ShowMessage(IntToStr(Column.Index));
{   if Column.Index = 8 then
     if CDSet1.FieldByName('APPR_YN').Value = 'N' then
     begin
        CDSet1.Edit;
        CDSet1.FieldByName('APPR_YN').Value := 'Y';
     end
     else
     begin
        CDSet1.Edit;
        CDSet1.FieldByName('APPR_YN').Value := 'N';
     end;      }
end;

procedure TGA4260S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    with GADMCOS do
    begin
      CDSet_edu.Active := False;  //교육과정코드
      CDSet_edu.Active := True;
      CDSet_edu.Active := False;
      CDSet_edu.Active := True;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4260S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAEDAPPT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAEDAPPT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA4260S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAEDAPPT');
    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
