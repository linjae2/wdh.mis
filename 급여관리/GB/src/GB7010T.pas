unit GB7010T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
  Db, DBClient, DBCtrls, DBGrids, ADODB;

type
  TGB7010S = class(TForm)
    Panel: TPanel;
    bbt_Query: TBitBtn;
    DS1: TDataSource;
    Label85: TLabel;
    ed_Grcd: TEdit;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Insert: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1FR_MONY: TFloatField;
    CDSet1TO_MONY: TFloatField;
    CDSet1STD_MONY: TFloatField;
    StatusBar1: TStatusBar;
    CDSet1TOT_MONY: TBCDField;
    CDSet1OFC_MONY: TBCDField;
    CDSet1USR_MONY: TBCDField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    RadioGroup1: TRadioGroup;
    DBGrid1: TDBGrid;
    CDSet1CARE_GRCD: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure ed_GrcdKeyPress(Sender: TObject; var Key: Char);
    procedure ed_GrcdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1CARE_GRCDChange(Sender: TField);
    procedure RadioGroup1Click(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB7010S: TGB7010S;

implementation

uses GBDMT,mUtils, GASPLHT;

{$R *.DFM}

procedure TGB7010S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    Post;
                end;
        mrCancel : Cancel;
    end;
end;

procedure TGB7010S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB7010S := nil;
  Action := caFree;
end;

procedure TGB7010S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB7010S.Close;
end;

procedure TGB7010S.bbt_QueryClick(Sender: TObject);
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with CDSet1 do begin
               Sql.Clear;
               Sql.Add(' SELECT *  from  GBCARECT ');
               if Trim(ed_Grcd.Text) <> '' then
               begin
                  if RadioGroup1.ItemIndex = 0 then
                    Sql.Add(' WHERE  CARE_GRCD LIKE ' + '''' + Trim(ed_Grcd.Text) + ''' ')
                  else
                    Sql.Add(' WHERE  FR_MONY >= ' +  Trim(ed_Grcd.Text) + ' ');
               end;
               Sql.Add(' ORDER BY FR_MONY ');
               open;
          end;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('해당 자료가 없습니다');
               Screen.Cursor := crArrow;
          end
          else
          begin
               bbt_Delete.Enabled := True;
               bbt_Save.Enabled := True;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB7010S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                    CDSet1.Post;
                    //CDSet1.Refresh;
              end;
      mrNo : CDSet1.Cancel;
  end;
end;

procedure TGB7010S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('먼저 조회를 하시기 바랍니다.');
    Exit;
  end;
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGrid1.SelectedField := CDSet1CARE_GRCD;
  DBGrid1.EditorMode := True;
  DBGrid1.Setfocus;
end;

procedure TGB7010S.bbt_DeleteClick(Sender: TObject);
begin
     if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then  begin
          CDSet1.Delete;
          if CDSet1.RecordCount < 1 then
          begin
               bbt_Delete.Enabled := False;
               bbt_Save.Enabled := False;
          end
     end;
end;

procedure TGB7010S.ed_GrcdKeyPress(Sender: TObject; var Key: Char);
begin
  // 코드값을 숫자만 받아들이는 내용
  if ( Sender = ed_Grcd ) and
     ( not ( key in ['0'..'9', #8 ] ) ) then key := #0;
end;

procedure TGB7010S.ed_GrcdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then  bbt_QueryClick(Sender);
end;

procedure TGB7010S.CDSet1CARE_GRCDChange(Sender: TField);
begin
  try
    StrToInt(CDSet1CARE_GRCD.Value)
  except
    if MessageDlg('등급의 형식이 문자입니다. 문자형식으로 저장하시겠습니까?',
                   mtWarning,[mbYes,mbNo],0) = mrNo then
    begin
      CDSet1CARE_GRCD.AsInteger := 0;
      DBGrid1.SelectedIndex := 0;
    end
    else
    begin
      exit;
    end;
  end;
end;

procedure TGB7010S.RadioGroup1Click(Sender: TObject);
begin
  if RadioGroup1.ItemIndex = 0 then Label85.Caption := '조회등급'
  else  Label85.Caption := '보수월액';
end;

procedure TGB7010S.CDSet1BeforePost(DataSet: TDataSet);
begin
    DataSet.Edit;
    if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
    DataSet.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString;
    DataSet.FieldByName('EDIT_ID').Value := s_UserId;
end;

procedure TGB7010S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

end.


