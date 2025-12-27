unit GB1370T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
  Db, DBClient, DBCtrls, DBGrids, ADODB, RzPanel;

type
  TGB1370S = class(TForm)
    Panel: TPanel;
    bbt_Query: TBitBtn;
    DS1: TDataSource;
    ed_Account: TEdit;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Insert: TBitBtn;
    pn_Progress: TPanel;
    lb_Save: TLabel;
    lb_Sort: TLabel;
    lb_Query: TLabel;
    ani_Save: TAnimate;
    ProgressBar1: TProgressBar;
    ani_Sort: TAnimate;
    ani_Query: TAnimate;
    DBGrid1: TDBGrid;
    Label1: TLabel;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ACCOUNT: TStringField;
    CDSet1Lu_AcctNm: TStringField;
    CDSet1Lu_Lg_JobNm: TStringField;
    CDSet1PART: TStringField;
    CDSet1JOBTYPE_CDS: TStringField;
    CDSet1GUBUN: TStringField;
    Memo1: TMemo;
    CDSet1COLUMN_NMS: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1DBNAME: TStringField;
    RadioGroup1: TRadioGroup;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    Bevel1: TBevel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure ed_AccountKeyPress(Sender: TObject; var Key: Char);
    procedure ed_AccountKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1ACCOUNTChange(Sender: TField);
    procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    DataSet_State,iResult : String;
  public
    { Public declarations }
  end;

var
  GB1370S: TGB1370S;

implementation

uses GBDMT, PCLASS1,PCLASS2, GASPLHT;

{$R *.DFM}

procedure TGB1370S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     with CDSet1 do
     begin
          if  ( State in [dsEdit, dsInsert] ) then
          begin
               case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                                   [mbYes,mbNo,mbCancel], 0 ) of
                    mrYes : begin
                              Post;
                              Refresh;
                            end;
                    mrCancel : Cancel;
               end;
          end;
     end;
     if GBDMS.CDSET_ACCT.Active = True then GBDMS.CDSET_ACCT.Active := False;
end;

procedure TGB1370S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1370S := nil;
  Action := caFree;
end;

procedure TGB1370S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1370S.Close;
end;

procedure TGB1370S.bbt_QueryClick(Sender: TObject);
begin
     with CDSet1 do
     begin
          Try
               memo1.Text := '';
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add(' SELECT     *      ');
               if RadioGroup1.ItemIndex = 0 then
               begin
                  Sql.Add(' FROM  GBACCTNT');
                  Sql.Add(' WHERE 1 = 1 ');
                  if Trim(ed_Account.Text) <> '' then
                    Sql.Add(' AND ACCOUNT LIKE ' + '''%' + Trim(ed_Account.Text) + '%'' ');
               end
               else
               begin
                  Sql.Add(' FROM  GBACCTNT_TEMP ');
                  Sql.Add(' WHERE 1 = 1 ');
                  if Trim(ed_Account.Text) <> '' then
                    Sql.Add(' AND ACCOUNT LIKE ' + '''%' + Trim(ed_Account.Text) + '%'' ');
               end;
               Sql.Add(' ORDER BY ACCOUNT ');
               Memo1.text := Sql.Text;
               open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 자료가 없습니다');
     end
     else
     begin
           if RadioGroup1.ItemIndex = 1 then
           begin
              bbt_Insert.Enabled := False;
              bbt_Delete.Enabled := False;
              bbt_Save.Enabled := False;
           end
           else
           begin
              bbt_Insert.Enabled := True;
              bbt_Delete.Enabled := True;
              bbt_Save.Enabled := True;
           end;
           //bbt_Delete.Enabled := True;
           //bbt_Save.Enabled := True;
     end;
end;

procedure TGB1370S.bbt_SaveClick(Sender: TObject);
begin
     if  ( CDSet1.State in [dsEdit, dsInsert] ) then begin
          case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                         [mbYes,mbNo],0) of
               mrYes :   begin
                              CDSet1.Post;
                         end;
               mrNo :    CDSet1.Cancel;
          end;
     end;
end;

procedure TGB1370S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('먼저 조회를 하시기 바랍니다.');
    Exit;
  end;
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGrid1.SelectedField := CDSet1ACCOUNT;
  DBGrid1.EditorMode := True;
  DBGrid1.Setfocus;
end;

procedure TGB1370S.bbt_DeleteClick(Sender: TObject);
begin
     if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
     begin
          //FGBACCTNT_D1(CDSet1.FieldByName('ACCOUNT').Value,
          //             CDSet1.FieldByName('PART').Value,
          //             CDSet1.FieldByName('JOBTYPE_CDS').Value);
          CDSet1.Delete;
          if CDSet1.RecordCount < 1 then
          begin
               bbt_Delete.Enabled := False;
               bbt_Save.Enabled := False;
          end
     end;
end;

procedure TGB1370S.ed_AccountKeyPress(Sender: TObject; var Key: Char);
begin
  // 코드값을 숫자만 받아들이는 내용
     if ( Sender = ed_Account ) and
          ( not ( key in ['0'..'9', #8 ] ) ) then key := #0;
end;

procedure TGB1370S.ed_AccountKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if key = VK_RETURN then
          bbt_QueryClick(Sender);
end;

procedure TGB1370S.CDSet1ACCOUNTChange(Sender: TField);
var nResult : String;
begin
     try
          StrToInt(CDSet1ACCOUNT.Value)
     except
          if MessageDlg('등급의 형식이 문자입니다. 문자형식으로 저장하시겠습니까?',
                   mtWarning,[mbYes,mbNo],0) = mrNo then  begin
               CDSet1ACCOUNT.AsInteger := 0;
               DBGrid1.SelectedIndex := 1;
          end
          else
               exit;
     end;
     if Length( CDSet1ACCOUNT.Value ) = 0 then  Exit;

     Screen.Cursor := crSqlWait;
     nResult := FGCCACCTT_S2(Trim(CDSet1ACCOUNT.Value));  ///계정과목 조회...
     Screen.Cursor := crArrow;

     if Trim(nResult) = '' then  {해당코드가 없다면}
     begin
          ShowMessage('해당 계정과목 코드가 없습니다'+#13+'확인하십시요' );
          Abort;
          DBGrid1.SelectedField := CDSet1ACCOUNT;
          Exit;
     end
     else  {있을 경우}
     begin
          //CDSet1ACCT_NM.Value := nResult;
     end;
end;

procedure TGB1370S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;


procedure TGB1370S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSET_ACCT.Active = False then GBDMS.CDSET_ACCT.Active := True;
     RadioGroup1.ItemIndex := 0;
end;

procedure TGB1370S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB1370S.CDSet1BeforePost(DataSet: TDataSet);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
  GBDMS.CDSet_Sysdate.Active := False;
(*
  if CDSet1.State in [dsInsert] then
       iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBACCTNT')
  else if CDSet1.State in [dsEdit] then
       iResult := FAllTableFieldUpDateQuery_I(CDSet1,'GBACCTNT');
  if iResult <> 'OK' then  CDSet1.Cancel;
*)  
end;

end.


