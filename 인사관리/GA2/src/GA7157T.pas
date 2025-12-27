//------------------------------------------------------------------------------
// 프로그램명 : 년도별 전공의 전형상수관리(GA7157S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA7157T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, DBCtrls, StdCtrls, Spin, Buttons, ExtCtrls, Db, DBClient,
  ComCtrls, ADODB, Excels;

type
  TGA7157S = class(TForm)
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_input: TBitBtn;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    Memo1: TMemo;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1YR: TStringField;
    CDSet1RATE: TFloatField;
    CDSet1NUM1: TFloatField;
    CDSet1NUM2: TFloatField;
    CDSet1FLAG: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    btn_EXCEL: TBitBtn;
    AdvExcel1: TAdvExcel;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure btn_EXCELClick(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
  public
    { Public declarations }
  end;

var
  GA7157S: TGA7157S;

implementation

uses
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA7157S.bbt_inputClick(Sender: TObject);
begin
   CDSet1.Append;
end;

procedure TGA7157S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  With CDSet1 do
  begin
     Delete;
     ShowMessage('삭제되었습니다 !');
  end;
end;

procedure TGA7157S.bbt_saveClick(Sender: TObject);
begin
  With CDSet1 do
  begin
     ShowMessage('저장되었습니다 !');
  end;
end;

procedure TGA7157S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA7157S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA7157S := nil;
   Action := caFree;
end;

procedure TGA7157S.FormShow(Sender: TObject);
begin
  //------------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_GARESART					|
  //	Description	: 레지던트성적환산표테이블을 조회한다.			|
  //	Relational Table: GARESART						|
  //------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;
    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add('SELECT * FROM GARESART   ');
      Open;
    end;

  finally
       Screen.Cursor := crDefault;
  End;
end;

procedure TGA7157S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GARESART')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GARESART');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA7157S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
   begin
      SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
   end;
end;

procedure TGA7157S.btn_EXCELClick(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    pl_Wait2.Visible := True;
    Label17.Caption := '자료변환 중 입니다 !';
    Application.ProcessMessages;

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;

      for iCol := 0 to FieldCount-1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
        if (Fields[iCol].tag = 1) or (Fields[iCol].tag = 2) then
        begin
        // Title
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
        end;
      end;
      iRow := 2;

      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount-1 do
        begin
          if (Fields[iCol].tag <> 1) and (Fields[iCol].tag <> 2) then
          begin
            Continue;
          end;

          if (Fields[iCol].tag = 2) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
      end;
    end;

  finally
    pl_Wait2.Visible := False;
    CDSet1.EnableControls;
    AdvExcel1.EndTable;
    AdvExcel1.Disconnect;
    Screen.Cursor := crDefault;
  end;
end;

end.
