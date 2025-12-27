// 프로그램명 : 근태사유코드관리(GA1700S)

unit GA0170T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Db, DBClient, DBCtrls, StdCtrls, Mask, DBGrids, Grids, DBGridEH, Buttons,
   ExtCtrls, ADODB, Variants;

type
   TGA0170S = class(TForm)
      GroupBox1: TGroupBox;
      DBGridEH1: TDBGridEH;
      GroupBox2: TGroupBox;
      bbt_delete: TBitBtn;
      bbt_input: TBitBtn;
      bbt_save: TBitBtn;
      DBEditCCD: TDBEdit;
      DBEditCODNAME: TDBEdit;
      DS2: TDataSource;
      bbt_close: TBitBtn;
      Panel5: TPanel;
      Panel1: TPanel;
      Label1: TLabel;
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
      CDSet2EDIT_DTE: TStringField;
      CDSet2EDIT_ID: TStringField;
      CDSet1SORT: TBCDField;
      CDSet1CODNM2: TStringField;
      CDSet2SORT: TBCDField;
      CDSet2MONY: TBCDField;
      DBGrid1: TDBGrid;
      ADOQuery1: TADOQuery;
      StringField1: TStringField;
      StringField2: TStringField;
      StringField3: TStringField;
      StringField4: TStringField;
      StringField5: TStringField;
      StringField6: TStringField;
      BCDField1: TBCDField;
      BCDField2: TBCDField;
      CDSet2RSN_NM: TStringField;
      CDSet2KYUNGJO_NM: TStringField;
      procedure bbt_closeClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_inputClick(Sender: TObject);
      procedure bbt_deleteClick(Sender: TObject);
      procedure bbt_saveClick(Sender: TObject);
      procedure DS2DataChange(Sender: TObject; Field: TField);
      procedure FormShow(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet2NewRecord(DataSet: TDataSet);
      procedure CDSet2BeforePost(DataSet: TDataSet);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GA0170S: TGA0170S;

implementation

uses
   GADMCOT;

{$R *.DFM}

procedure TGA0170S.FormShow(Sender: TObject);
begin
   try
      Screen.Cursor := crHourGlass;

      //--------------------------------------------------
      //  Description	: GADMCOS.CDSet003
      //  공통코드테이블에서 근태구분을 조회한다.
      //  CCCODEST
      //--------------------------------------------------

      CDSet1.Active := False;
      CDSet1.Active := True;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0170S.bbt_closeClick(Sender: TObject);
begin
   GA0170S.Close;
end;

procedure TGA0170S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0170S := nil;
   Action := caFree;
end;

procedure TGA0170S.bbt_inputClick(Sender: TObject);
begin
   //Insert 혹은 Append를 사용하여 새로운 데이터를 추가한다.
   //ApplyUpdates를 호출하기 전에는 DB에 반영되지 않는다.
   CDSet2.Append;
   DBGridEH1.SetFocus;
end;

procedure TGA0170S.bbt_deleteClick(Sender: TObject);
var
   sString: string;
begin
   if CDSet2.RecordCount > 0 then
   begin
      sString := '근태사유 : ' + CDSet2.FieldByName('RSN_NM').AsString;
      case MessageDlg(sString + ' 코드를 삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) of
         mrYes:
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

procedure TGA0170S.bbt_saveClick(Sender: TObject);
var
   sString: string;
begin
   try
      Screen.Cursor := crSQLWait;

      //---------------------------------------------------------------------------
      // Description	: 근태사유테이블에 삽입한다.
      // Relational Table: GAVACCDT
      //---------------------------------------------------------------------------
      if (CDSet2.State in [dsEdit, dsInsert]) then
      begin
         sString := '근태사유 : ' + CDSet2.FieldByName('RSN_NM').AsString;
         CDSet2.Post;
         MessageDlg(sString + '를(을) 저장하였습니다.', mtInformation, [mbOk], 0);
      end;

   finally
      Screen.Cursor := crArrow;
   end;
end;

procedure TGA0170S.DS2DataChange(Sender: TObject; Field: TField);
begin
   if Length(CDSet2.FieldByName('RSN_CD').AsString) > 4 then
      MessageDlg('사유코드를 4자리로 입력하십시오', mtWarning, [mbOk], 0);
end;

procedure TGA0170S.DS1DataChange(Sender: TObject; Field: TField);
begin
   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM GAVACCDT ');
      Sql.Add('WHERE CLS_CD = :CLS_CD ');
      Sql.Add('ORDER BY CONVERT(INTEGER, RSN_CD)');

      Parameters.ParamByName('CLS_CD').Value := CDSet1.Fields.Fields[0].AsVariant;
      open;
   end;
end;

procedure TGA0170S.CDSet2NewRecord(DataSet: TDataSet);
begin
   CDSet2.FieldByName('CLS_CD').AsString := CDSet1.FieldByName('CCD').AsString;
   CDSet2.FieldByName('RSN_CD').AsString := CDSet1.FieldByName('CCD').AsString;
end;

procedure TGA0170S.CDSet2BeforePost(DataSet: TDataSet);
begin
   try
      if (CDSet2.State in [dsEdit, dsInsert]) then
      begin
         with CDSet2 do
         begin
            try
               FieldByName('EDIT_DTE').AsString := GADMCOS.CDSet_Sysdate.FieldValues['SYS_DATE'];
               FieldByName('EDIT_ID').AsString := s_UserID;

            except on E: Exception do
               begin
                  raise;
                  MessageBox(Self.Handle, pchar(E.Message), '확인', MB_ICONINFORMATION + MB_OK);
                  screen.Cursor := crDefault;
                  Exit;
               end;
            end;
         end;
      end
   except on E: Exception do
      begin
         CDSet2.Cancel;
      end;
   end;
end;

procedure TGA0170S.DBGrid1ColExit(Sender: TObject);
begin
   if CDSet2.State in [DsEdit, DsInsert] then
   begin
      if DBGrid1.SelectedIndex = 0 then
      begin
         if Length(DBGrid1.Fields[0].AsString) < 4 then
         begin
            ShowMessage('코드입력이 잘못되었습니다.');
            CDSet2.Cancel;
            Exit;
         end;
         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add('SELECT * FROM GAVACCDT');
            Sql.Add('WHERE CLS_CD = ' + QuotedStr(CDSet1.Fields[0].AsString) + ' ');
            Sql.Add('  AND RSN_CD = ' + QuotedStr(DBGrid1.Fields[0].AsString) + ' ');
            Open;
            if RecordCount > 0 then
            begin
               ShowMessage('중복된 코드입니다. ');
               CDSet2.Cancel;
               Exit;
            end;
         end;
      end;
   end;
end;

procedure TGA0170S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(TDBGrid(Sender).Handle, WM_KEYDOWN, VK_TAB, 0);
end;

end.

