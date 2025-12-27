//------------------------------------------------------------------------------
// 프로그램명 : 고과기준표코드관리(GA6920S)
// 서버명     :
// 개발일자   : 2004.04.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA6920T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, ComCtrls, StdCtrls, Mask, Buttons, ExtCtrls, Spin,
  DBCtrls, DBGrids, Db, ADODB;

type
  TGA6920S = class(TForm)
    Panel2: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_search: TBitBtn;
    bbt_save: TBitBtn;
    bbt_input: TBitBtn;
    DS1: TDataSource;
    StatusBar1: TStatusBar;
    DS055: TDataSource;
    CDSet1: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1EVTYPE_CD: TStringField;
    CDSet1Lu_EVTYPE_CD: TStringField;
    CDSet1TYPE_CD: TStringField;
    CDSet1EV_CNT: TStringField;
    CDSet055: TADOQuery;
    CDSet055CCD: TStringField;
    CDSet055CODEGUBN: TStringField;
    CDSet055CODNAME: TStringField;
    CDSet055ETC: TStringField;
    CDSet055SORT: TBCDField;
    CDSet055YN: TStringField;
    CDSet1POINT: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1SEQ: TIntegerField;
    DBGrid1: TDBGrid;
    DBGrid2: TDBGrid;
    GroupBox2: TGroupBox;
    DBMemo1: TDBMemo;
    se_Year: TSpinEdit;
    Label1: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_searchClick(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid2DblClick(Sender: TObject);
  private
    { Private declarations }
    rc : integer;
    iResult : String;
  public
    { Public declarations }
  end;

var
  GA6920S: TGA6920S;

implementation

uses
    GA6000T,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA6920S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA6920S := nil;
   Action := caFree;
end;

procedure TGA6920S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA6920S.FormShow(Sender: TObject);
var
  sString : String;
begin
  CDSet055.Active := False;
  CDSet055.Active := True;
end;

procedure TGA6920S.bbt_inputClick(Sender: TObject);
begin
   CDSet1.Append;
end;

procedure TGA6920S.bbt_deleteClick(Sender: TObject);
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet1.RecordCount > 0 then
   begin
      case MessageDlg('삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAEVTYPT');
          if iResult = 'OK' then CDSet1.Delete;
        end
      end;
   end;
end;

procedure TGA6920S.bbt_saveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes :
      begin
        if CDSet1.State in [DsInsert,DsEdit] then
          CDSet1.Post;
      end;
      
      mrNo : CDSet1.Cancel;
  end;
end;

procedure TGA6920S.bbt_searchClick(Sender: TObject);
var
  sString : String;
begin
//------------------------------------------------------------------------------+
//	RPC Name	: gaa_sel_GAEVTYPT					|
//	Description	: 직군별고과기준표코드테이블을 조회한다.		|
//	Relational Table: GAEVTYPT						|
//------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    CDSet1.SQL.Clear;
    sString := ' SELECT  *  FROM GAEVTYPT '
              +' WHERE YR = ''' + IntToStr(se_Year.Value) + ''' ';

    if CDSet055.FieldByName('CCD').AsString <> '' then
      sString := sString +' AND TYPE_CD = ''' + CDSet055.FieldByName('CCD').AsString + ''' ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA6920S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('YR').AsString := IntToStr(se_Year.Value) ;
   CDSet1.FieldByName('TYPE_CD').AsString
   						:= Trim(CDSet055.FieldByName('CCD').AsString);

end;

procedure TGA6920S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAEVTYPT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAEVTYPT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA6920S.DBGrid2DblClick(Sender: TObject);
begin
   bbt_searchClick(Sender);
end;

end.
