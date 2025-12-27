//------------------------------------------------------------------------------
// 프로그램명 : 위원회코드관리(GA0120S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA0120T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Db, DBClient, Grids, DBGridEH, Mask, DBCtrls,
  ADODB, DBGrids, AdvDBLookupComboBox, AdvCombo, ColCombo ;//,  PGACLASS1 ;

type
  TGA0120S = class(TForm)
    Panel2: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    bbt_input: TBitBtn;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    DataSource1: TDataSource;
    BitBtn1: TBitBtn;
    CDSet2COMM_CD: TStringField;
    CDSet2COMM_NM: TStringField;
    Memo1: TMemo;
    Memo3: TMemo;
    CDSet1COMM_CD: TStringField;
    CDSet1COMM_NM: TStringField;
    CDSet1COMMENT: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    ADOQuery1: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_PreviewClick(Sender: TObject);
    procedure DBGridEH1CellClick(Column: TColumnEH);
    procedure BitBtn1Click(Sender: TObject);
    procedure cb_deptcdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DataSource1DataChange(Sender: TObject; Field: TField);
  private
    { Private declarations }
    st_DUTYCd : TStringList;
    procedure CDSet1_Open_Procedure(CD : String);
    procedure DisPlay_DataSet_Procedure;
    procedure ItemIndexSetting(Sender: TObject);
    procedure Insert_DataSet;
    procedure Delete_DataSet;
  public
    { Public declarations }
  end;

var
  GA0120S: TGA0120S;

implementation

uses
    GA0120B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}


procedure TGA0120S.FormShow(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;



    CDSet2.Active := False;
    CDSet2.Active := True;

    CDSet1.Active := False;
    CDSet1.Active := True;
{    
    st_DUTYCd := TStringList.Create;

      ColumnComboBox1.Clear;
      ColumnComboBox2.Clear;
      ColumnComboBox3.Clear;
      ColumnComboBox4.Clear;
      ColumnComboBox5.Clear;
      ColumnComboBox6.Clear;
      ColumnComboBox7.Clear;
      ColumnComboBox8.Clear;
      ColumnComboBox9.Clear;
      ColumnComboBox10.Clear;
      ColumnComboBox11.Clear;
      ColumnComboBox12.Clear;
      cb_deptcd.Clear;
    With GADMCOS.CDSet008 do
    begin
      First;
      While Not Eof do
      begin
          with cb_deptcd.ComboItems.Add do
          begin
               Strings.Add(FieldByName('CODNAME').AsString);
               Strings.Add(FieldByName('CCD').AsString);
          end;
        Next;
      end;
      ColumnComboBox1.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox2.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox3.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox4.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox5.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox6.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox7.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox8.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox9.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox10.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox11.ComboItems.Assign(cb_deptcd.ComboItems);
      ColumnComboBox12.ComboItems.Assign(cb_deptcd.ComboItems);
    end;
    Clear_Setting;
}
    CDSet1_Open_Procedure(CDSet2.Fields[0].AsString);

   finally
     Screen.Cursor := crDefault;   //모래시계끝
   end;
end;



procedure TGA0120S.DisPlay_DataSet_Procedure;
begin
  with CDSet1 do
  begin
      Memo3.Text := FieldByName('COMMENT').AsString;
  end;
end;

procedure TGA0120S.CDSet1_Open_Procedure(CD : String);
begin
  with CDSet1 do
  begin
    //CDSet1.Filter := '';
    //CDSet1.Filter := 'COMM_CD = ' + '' + Trim(CD) + '';
    //CDSet1.Filtered := True;
    Close;
    //Prepared;
    Sql.Clear;
    Sql.Add(' SELECT * FROM GACOMMITT');
    Sql.Add(' WHERE COMM_CD = ' + '''' + Trim(CD) + ''' ');
    memo1.Text := Sql.Text;
    Open;
  end;
  DisPlay_DataSet_Procedure;
end;

procedure TGA0120S.bbt_closeClick(Sender: TObject);
begin
   Close;
end;

procedure TGA0120S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   //st_DUTYCd.Destroy;

   GA0120S := nil;
   Action := caFree;
end;

procedure TGA0120S.bbt_inputClick(Sender: TObject);
begin
//Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
//ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   //CDSet1.Append;
   //dbed_MOFCOMM_11.SetFocus;
   Memo3.Enabled := True;
   Memo3.SetFocus;
end;

procedure TGA0120S.bbt_deleteClick(Sender: TObject);
var
  sString : String;
begin
   //recordcount가 0보다 큰경우 삭제가 이루어지도록 설정.
   if CDSet1.RecordCount > 0 then
   begin
      sString := '위원회코드 : ' + CDSet1.FieldByName('COMM_CD').Value;
      case MessageDlg(sString + ' 코드를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
        mrYes :
        begin
          sString := InputBox('삭제 확인', '삭제 비밀번호 입력', '');
          if sString = 'insa' then
          begin
            Delete_DataSet;
            CDSet1_Open_Procedure(Trim(CDSet2.FieldByName('COMM_CD').AsString));
            ShowMessage('삭제하였습니다.');
          end
          else
            ShowMessage('비밀번호를 다시 입력하십시오.');
        end;
      end;
   end;
end;

procedure TGA0120S.bbt_saveClick(Sender: TObject);
var
  sString : String;
begin
{
  if Trim(dbed_MOFCOMM_11.Text) = ''  then
  begin
    MessageDlg('위원장을 선택하십시오. !', mtInformation, [mbOk], 0);
    Exit;
  end;

  if Trim(dbed_MOFCOMM_12.Text) = ''  then
  begin
    MessageDlg('간사1를 선택하십시오. !', mtInformation, [mbOk], 0);
    Exit;
  end;

  if Trim(dbed_MOFCOMM_12.Text) = ''  then
  begin
    MessageDlg('간사2를 선택하십시오. !', mtInformation, [mbOk], 0);
    Exit;
  end;
}
  Try
    Screen.Cursor := crHourGlass;
    Insert_DataSet;
    CDSet1_Open_Procedure(Trim(CDSet2.FieldByName('COMM_CD').AsString));
    //클라이언트 데이터셋의 작업내역을 DB에 반영하기 위한 문장.
    //데이터셋의 상태를 감지하여 Insert, Update, Delete를 반영
      sString := '위원회코드 : ' + CDSet1.FieldByName('COMM_CD').AsString;
      MessageDlg(sString + '를(을) 저장하였습니다.', mtInformation, [mbOk], 0);
  finally
    Screen.Cursor := crDefault;   //모래시계끝
    Memo3.Enabled := False;
  end;
end;

procedure TGA0120S.bbt_PreviewClick(Sender: TObject);
begin
   if CDSet2.IsEmpty then
   begin
     MessageDlg('출력할 내용이 없습니다.', mtWarning, [mbOk], 0);
     Exit;
   end;

   Try
     Screen.Cursor := crHourGlass;

     GA0120R := TGA0120R.create(Application);

     GADMCOS.CDSet_Sysdate.Active := False;
     GADMCOS.CDSet_Sysdate.Active := True;

     GA0120R.QRLabelDate.Caption   :=   GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').AsString
                                + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').AsString
                                + '-' + GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').AsString;

     if (Sender as TBitBtn).Tag = 1 then       // 미리보기
     begin
       Screen.Cursor := crDefault;
       GA0120R.QuickRep1.Preview;
       GA0120R.Free;
     end
     else if (Sender as TBitBtn).Tag = 2 then  // 인쇄
     begin
       GA0120R.QuickRep1.Print;
       GA0120R.Free;
     end;

   finally
     Screen.Cursor := crDefault ;//모래시계끝
   end;
end;

procedure TGA0120S.DBGridEH1CellClick(Column: TColumnEH);
begin
  if Trim(CDSet2.FieldByName('COMM_CD').AsString) <> '' then
  CDSet1_Open_Procedure(Trim(CDSet2.FieldByName('COMM_CD').AsString));
end;

procedure TGA0120S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet2.IsEmpty then  exit;
  CDSToExcel(CDSet2);
end;

procedure TGA0120S.cb_deptcdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then ItemIndexSetting(Sender);
end;

procedure TGA0120S.ItemIndexSetting(Sender: TObject);
begin
end;

procedure TGA0120S.Insert_DataSet;
begin
  with ADOQuery1 do
  begin
    Try
        Sql.Clear;
        Sql.ADD('INSERT INTO GACOMMITT (COMM_CD,COMM_NM,COMMENT,EDIT_DTE,EDIT_ID) VALUES ( ');
        Sql.ADD(' ''' + Trim(CDSet2.Fields[0].AsString) + ''', ');
        Sql.ADD(' ''' + Trim(CDSet2.Fields[1].AsString) + ''', ');
        Sql.ADD(' ''' + Trim(Memo3.Text) + ''', ');
        Sql.ADD(' CONVERT(CHAR(8),GETDATE(),112) , ');
        Sql.ADD(' ''' + Trim(s_UserID) + ''') ');
        ExecSql;
    Except on E : Exception do
       begin
        Sql.Clear;
        Sql.ADD('UPDATE GACOMMITT SET  ');
        Sql.ADD(' COMMENT = ''' + Trim(Memo3.Text) + ''' , ');
        Sql.ADD(' EDIT_DTE = CONVERT(CHAR(8),GETDATE(),112),  ');
        Sql.ADD(' EDIT_ID = ''' + Trim(s_UserID) + ''' ');
        Sql.ADD(' WHERE COMM_CD = ''' + Trim(CDSet2.Fields[0].AsString) + ''' ');

        ExecSql;
       end;  // End Except
    end;
  end;
end;


procedure TGA0120S.Delete_DataSet;
begin
  with ADOQuery1 do
  begin
        Sql.Clear;
        Sql.ADD('DELETE FROM GACOMMITT  ');
        Sql.ADD(' WHERE COMM_CD = ''' + Trim(CDSet2.Fields[0].AsString) + ''' ');
        ExecSql;
  end;
end;


procedure TGA0120S.DataSource1DataChange(Sender: TObject; Field: TField);
begin
  Memo3.Enabled := False;
end;

end.
