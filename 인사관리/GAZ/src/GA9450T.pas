//------------------------------------------------------------------------------
// 프로그램명 : 주차정기권발행대장관리(GA9450S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9450T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBClient, StdCtrls, Grids, DBGrids, ComCtrls, Buttons, ExtCtrls, Spin,
  DBCtrls, ADODB;

type
  TGA9450S = class(TForm)
    Panel3: TPanel;
    bbt_find: TBitBtn;
    DTP1: TDateTimePicker;
    Label12: TLabel;
    DBNavigator1: TDBNavigator;
    DBGrid1: TDBGrid;
    DS1: TDataSource;
    pl_Wait2: TPanel;
    Label17: TLabel;
    CDSet1: TADOQuery;
    CDSet1DTE: TStringField;
    CDSet1NM: TStringField;
    CDSet1CARNO: TStringField;
    CDSet1SDTE: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1TEL: TStringField;
    CDSet1WORKER: TStringField;
    CDSet1NO: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1GUBUN: TStringField;
    CDSet1MONY: TBCDField;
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
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    nCnt : Integer;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9450S: TGA9450S;

implementation

uses
    GADMCOT,
    mUtils,
    GA9450B
    ;

{$R *.DFM}

procedure TGA9450S.bbt_saveClick(Sender: TObject);
begin
   With CDSet1 do
   begin
     Post;
     ShowMessage('저장되었습니다 !');
   end;
end;

procedure TGA9450S.bbt_deleteClick(Sender: TObject);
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

{  nIndex := ltbx_CarRegNo.Items.IndexOf(CDSet1.FieldByName('CAR_REGNO').AsString);
  if nIndex >= 0 then
  begin
    Cnt := StrToInt(ltbx_Cnt.Items[nIndex]);
    Cnt := Cnt-CDSet1.FieldByName('CNT').AsInteger;

    ltbx_Cnt.Items[nIndex] := IntToStr(Cnt);
  end;
}
  With CDSet1 do
  begin
     Delete;
     ShowMessage('삭제되었습니다 !');
  end;
end;

procedure TGA9450S.bbt_findClick(Sender: TObject);
var
  sDate, sString : String;
  nIndex,Cnt : Integer;
begin
  with CDSet1 do
  begin
    if (Modified)or ( State in [dsEdit, dsInsert] ) then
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
    //	RPC Name	: gaa_sel_GAVEHCRT9450					|
    //	Description	: 정기권발행대장테이블을 조회한다.			|
    //	Relational Table: GAVEHCRT						|
    //--------------------------------------------------------------------------
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT * FROM GAVEHCRT '
              +' WHERE DTE LIKE ''' + DateToStr2(DTP1.DateTime) + ''' '
              +' ORDER BY DTE';
              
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

procedure TGA9450S.FormCreate(Sender: TObject);
var
  sDate : String;
begin
  GADMCOS.CDSet_Sysdate.Active := False;
  GADMCOS.CDSet_Sysdate.Active := True;

  DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

  bbt_findClick(Sender);

end;

procedure TGA9450S.DTP1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    bbt_findClick(Sender);
  end;
end;

procedure TGA9450S.DTP1CloseUp(Sender: TObject);
begin
  bbt_findClick(Sender);
end;

procedure TGA9450S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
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

procedure TGA9450S.bbt_inputClick(Sender: TObject);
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

procedure TGA9450S.FormClose(Sender: TObject; var Action: TCloseAction);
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

  GA9450S := nil;
  Action := caFree;
end;

procedure TGA9450S.bbt_closeClick(Sender: TObject);
begin
  Close;
end;

procedure TGA9450S.bbt_PreviewClick(Sender: TObject);
begin

  if (CDSet1.Active = False) or (CDSet1.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9450R := TGA9450R.create(Application);

    //GA9420R.QRlbl_dept.Caption := DBLCBox099.Text;
    GA9450R.QRLabelDate.Caption := DateToStr(DTP1.Date);

    GA9450R.QRLabelCur.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA9450R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA9450R.QuickRep1.Print;

    GA9450R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9450S.CDSet1NewRecord(DataSet: TDataSet);
begin
   CDSet1.FieldByName('DTE').Value := DateToStr2(DTP1.DateTime) ;
end;

procedure TGA9450S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes :  Post;
        mrCancel : CanClose := False;
    end;
end;

procedure TGA9450S.CDSet1BeforePost(DataSet: TDataSet);
begin
  GADMCOS.CDSet_Sysdate.Active := True;
  CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
end;

end.
