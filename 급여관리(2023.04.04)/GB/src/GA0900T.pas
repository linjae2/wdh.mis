unit GA0900T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, Db, DBClient,StdCtrls,DBCtrls, Buttons, Mask, ComCtrls,
  ADODB, RzPanel, ExtCtrls;

type
  TGA0900S = class(TForm)
    DS1: TDataSource;
    DSga1code: TDataSource;
    StatusBar1: TStatusBar;
    CDSetga1code: TADOQuery;
    CDSetga1codeCODEGUBN: TStringField;
    CDSetga1codeCODNAME: TStringField;
    CDSet1: TADOQuery;
    CDSet1CCD: TStringField;
    CDSet1CODEGUBN: TStringField;
    CDSet1CODNAME: TStringField;
    CDSet1ETC: TStringField;
    CDSet1YN: TStringField;
    CDSet1CODNM2: TStringField;
    CDSet1SORT: TBCDField;
    Panel1: TPanel;
    GroupBox2: TGroupBox;
    DBGrid2: TDBGrid;
    DBEditCCD: TDBEdit;
    DBEditCODNAME: TDBEdit;
    BitBtn6: TBitBtn;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    DBGrid1: TDBGrid;
    RzPanel2: TRzPanel;
    RzPanel1: TRzPanel;
    bbt_input: TBitBtn;
    bbt_save: TBitBtn;
    ADOQuery1: TADOQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    BCDField1: TBCDField;
    StringField5: TStringField;
    StringField6: TStringField;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure BitBtn6Click(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure DSga1codeDataChange(Sender: TObject; Field: TField);
    procedure DBGrid2ColExit(Sender: TObject);
    procedure DBGrid2KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1BeforePost(DataSet: TDataSet);

  private
    { Private declarations }
    procedure MasterTableSelect_Routine;
    procedure DetailDataSelect_Routine(IN_CODE : String);
  public
    { Public declarations }
  end;

var
  GA0900S: TGA0900S;

implementation

uses GBDMT,mUtils;

{$R *.DFM}


procedure TGA0900S.MasterTableSelect_Routine;
begin
     CDSetga1code.Open;
(*
     with CDSetga1code do begin
          Sql.Clear;
          //Sql.Add(' SELECT CODEGUBN,CODNAME,CLASS,JOBID FROM CCCODELT');
          Sql.Add(' SELECT DISTINCT CODEGUBN,CODNAME FROM CCCODELT');
          Sql.Add(' WHERE CODEGUBN in (''003'',''005'',''006'',''007'',''008'',''009'',''010'',');
          Sql.Add(' ''012'',''013'',''014'',''015'',''016'',''017'',''018'',''019'',');
          Sql.Add(' ''021'',''022'',''023'',''024'',''025'',''026'',''027'',''028'',''029'',''030'',');
          Sql.Add(' ''031'',''032'',''033'',''040'',''041'',''042'',''043'',''044'',''045'',''054'',''055'')');
          Sql.Add(' ORDER BY CODNAME ');
          open;
     end;
     with CDSet1 do  begin
          Sql.Clear;
          Sql.Add(' SELECT CCD,  /*Y*/ /*공통코드*/ CODEGUBN,  /*Y*/	/*공통코드구분*//*공통코드명칭*/');
          Sql.Add(' CODNAME,	ETC,	ISNULL(SORT,0) SORT, YN, CODNM2 FROM CCCODEST');
          Sql.Add(' WHERE CODEGUBN BETWEEN ''002'' AND ''097''');
          //Sql.Add(' AND CODEGUBN =:CODEGUBN ');
          Sql.Add(' ORDER BY SORT,CCD, CODNAME ');
          //Parameters.ParamByName('CODEGUBN').Value    :=  IN_CODE;
          open;
          CDSet1.IndexName :=  'CODEGUBN;CCD';
     end;
*)
     CDSet1.Open;
end;

procedure TGA0900S.DetailDataSelect_Routine(IN_CODE : String);
begin
     CDSet1.Filter := 'CODEGUBN = ' +  IN_CODE;
     CDSet1.Filtered := True;
    //2020.01.31 은행계좌관리기능 추가-start
     if  IN_CODE ='107' then
     begin
     bbt_input.Visible :=true;
     bbt_save.Visible  :=true;
     end
     else
     begin
     bbt_input.Visible :=false;
     bbt_save.Visible  :=false;
     end;
    //2020.01.31 은행계좌관리기능 추가-end

end;


procedure TGA0900S.FormShow(Sender: TObject);
begin

  Screen.Cursor := crHourGlass; //모래시계시작
  Try
     MasterTableSelect_Routine;
     DBGrid1CellClick(DBGrid1.Columns.Items[0]);
  finally
     Screen.Cursor := crDefault;  //모래시계끝
  end;
end;

procedure TGA0900S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GA0900S := nil;
   Action := caFree;
end;

procedure TGA0900S.DBGrid1CellClick(Column: TColumn);
begin
     if Trim(DBGrid1.SelectedField.AsString) <> '' then
          DetailDataSelect_Routine(CDSetga1code.Fields[0].AsString);
end;

procedure TGA0900S.BitBtn6Click(Sender: TObject);
begin
   GA0900S.Close;
end;

procedure TGA0900S.bbt_inputClick(Sender: TObject);
begin
   CDSet1.Append;
   DBGrid2.SetFocus;
end;

procedure TGA0900S.DSga1codeDataChange(Sender: TObject; Field: TField);
begin
   //---------------------------------------------------------------------------
   // Description	: 공통코드테이블을 조회한다.(전부)
   // Relational Table: CCCODEST
   //---------------------------------------------------------------------------
   try
      Screen.Cursor := crHourGlass;

      with CDSet1 do
      begin
         Close;
         SQL.Clear;
         SQL.Text := ' SELECT * FROM CCCODEST '
                   + ' WHERE CODEGUBN = ''' + CDSetga1code.FieldValues['CODEGUBN'] + ''' '
                   + ' ORDER BY CCD, SORT, CODNAME';
         open;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0900S.bbt_saveClick(Sender: TObject);
var
   sString: string;
begin
   try
      Screen.Cursor := crSQLWait;

      //---------------------------------------------------------------------------
      // Description	: 공통코드테이블에 입력 한다.
      // Relational Table: CCCODEST
      //---------------------------------------------------------------------------
      try
         if (CDSet1.State in [dsEdit, dsInsert]) then
         begin
            if Trim(CDSet1.FieldByName('CCD').AsString) = '' then
            begin
               Exit;
            end;

            CDSet1.Post;
            sString := '코드명 : ' + CDSet1.FieldByName('CODNAME').AsString;
            MessageDlg(sString + '를(을) 저장하였습니다.', mtInformation, [mbOk], 0);
         end;

      except on E: Exception do
         begin
            raise;
            MessageBox(Self.Handle, pchar(E.Message), '확인', MB_ICONINFORMATION + MB_OK);
            screen.Cursor := crDefault;
            Exit;
         end;
      end;

   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGA0900S.DBGrid2ColExit(Sender: TObject);
begin
   if CDSet1.State in [DsEdit, DsInsert] then
   begin
      if DBGrid2.SelectedIndex = 0 then
      begin
         with ADOQuery1 do
         begin
            Sql.Clear;
            Sql.Add('SELECT * FROM CCCODEST');
            Sql.Add('WHERE CODEGUBN = ' + QuotedStr(CDSetga1code.Fields[0].AsString) + ' ');
            Sql.Add('  AND CCD = ' + QuotedStr(DBGrid2.Fields[0].AsString) + ' ');
            Open;
            if RecordCount > 0 then
            begin
               ShowMessage('중복된 코드입니다. ');
               CDSet1.Cancel;
               Exit;
            end;
         end;
      end;
   end;
end;

procedure TGA0900S.DBGrid2KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGrid2.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGA0900S.CDSet1BeforePost(DataSet: TDataSet);
begin
   CDSet1.FieldByName('CODEGUBN').AsString := CDSetga1code.FieldValues['CODEGUBN'];
   if Trim(CDSet1.FieldByName('CCD').AsString) = '' then
   begin
      CDSet1.Cancel;
   end;
end;

end.
