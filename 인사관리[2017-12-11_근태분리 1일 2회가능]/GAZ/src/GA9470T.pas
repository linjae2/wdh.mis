//------------------------------------------------------------------------------
// 프로그램명 : 월별 직원주차수입금관리(GA9470S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9470T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, StdCtrls, Grids, DBGrids, ComCtrls,
  Buttons, ExtCtrls, Spin, DBCtrls, ADODB;

type
  TGA9470S = class(TForm)
    Panel3: TPanel;
    bbt_find: TBitBtn;
    Label12: TLabel;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    se_Year: TSpinEdit;
    pl_Wait2: TPanel;
    Label17: TLabel;
    CDSet1: TADOQuery;
    CDSet1YYMM: TStringField;
    CDSet1MONY1: TFloatField;
    CDSet1MONY2: TFloatField;
    CDSet1MONY3: TFloatField;
    CDSet1TOTAL: TFloatField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure DTP1KeyPress(Sender: TObject; var Key: Char);
    procedure DTP1CloseUp(Sender: TObject);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_inputClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1MONY1Change(Sender: TField);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    nCnt : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9470S: TGA9470S;

implementation

uses
    GADMCOT,
    mUtils,
    GA9450B,
    GA9470B
    ;

{$R *.DFM}

procedure TGA9470S.bbt_saveClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    exit;

  if CDSet1.State in [dsEdit, dsInsert] then
  begin
    CDSet1.Post;
    ShowMessage('저장되었습니다 !');
  end;
end;

procedure TGA9470S.bbt_deleteClick(Sender: TObject);
var
  nIndex,Cnt : Integer;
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

procedure TGA9470S.bbt_findClick(Sender: TObject);
var
  sDate, sString : String;
  nIndex,Cnt : Integer;
begin
   with CDSet1 do
   begin
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
    begin
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                       [mbYes,mbNo,mbCancel], 0 ) of
          mrYes : bbt_saveClick(Sender);
          mrCancel : Exit;
        end;
    end;
   end;

  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;
    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCTT9470					|
    //	Description	: 직원주차수입금테이블을 조회한다.			|
    //	Relational Table: GAVEHCTT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GAVEHCTT '
              +' WHERE YYMM LIKE ''' + se_Year.Text+'%'' '
              +' ORDER BY YYMM';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;
    
    if (CDSet1.IsEmpty) and (Sender is TBitBtn) then
    begin
      ShowMessage('자료가 없습니다 !');
      Exit;
    end;

  finally
    CDSet1.EnableControls;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9470S.FormCreate(Sender: TObject);
var
  sDate : String;
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  se_Year.Text := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString;

end;

procedure TGA9470S.DTP1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_findClick(Sender);
  end;
end;

procedure TGA9470S.DTP1CloseUp(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA9470S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   try
     if Key = #13 then
     begin
       Key := #0;
       with TDBGrid(Sender) do
       begin
         if SelectedIndex = (FieldCount -1) then
           SelectedIndex := 0
         else if SelectedIndex = 1 then
           SelectedIndex := 0
         else
           SelectedIndex := SelectedIndex + 1;

         if (SelectedIndex = 1) and (Columns[1].ReadOnly) then
         begin
           SelectedIndex := 0;
         end;
       end;
     end;
   finally
   end;
end;

procedure TGA9470S.bbt_inputClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하세요 !');
    Exit;
  end;

  CDSet1.Append;
  DBGrid1.SelectedIndex := 1;
  DBGrid1.SetFocus;
end;

procedure TGA9470S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GA9470S := nil;
  Action := caFree;
end;

procedure TGA9470S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA9470S.bbt_PreviewClick(Sender: TObject);
begin

  if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9470R := TGA9470R.create(Application);

    GA9470R.QRLabelCur.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA9470R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA9470R.QuickRep1.Print;

    GA9470R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9470S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;

        mrCancel : CanClose := False;
    end;
end;

procedure TGA9470S.CDSet1MONY1Change(Sender: TField);
begin
   with CDSet1 do
   begin
      Edit;
      //수입금총액 = 의과계 + 치과계 + 일반직
      FieldByName('TOTAL').AsFloat
         := FieldByName('MONY1').AsFloat + FieldByName('MONY2').AsFloat
          + FieldByName('MONY3').AsFloat ;
   end;

end;

procedure TGA9470S.CDSet1BeforePost(DataSet: TDataSet);
begin
  GADMCOS.CDSet_Sysdate.Active := True;
  CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
end;

end.
