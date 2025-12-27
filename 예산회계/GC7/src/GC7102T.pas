unit GC7102T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, Db      ,
   Grids   , DBGrids , StdCtrls, Buttons  , Variants,
   ExtCtrls, ADODB;

type
   TGC7102S = class(TForm)
      Panel1 : TPanel;
      DBGrid1 : TDBGrid;
      DS1 : TDataSource;
      CDSET1 : TADOQuery;
      CDSET1CCD : TStringField;
      CDSET1CODNAME : TStringField;
      CDSET1CODEGUBN : TStringField;
      CDSET1ETC : TStringField;
      CdPrint : TADOQuery;
      StringField1 : TStringField;
      StringField2 : TStringField;
      CDSET1NEWUP : TStringField;
      Panel2 : TPanel;
      BitBtn3 : TBitBtn;
      bbt_Insert : TBitBtn;
      bbt_Modify : TBitBtn;
      bbt_Delete : TBitBtn;
      BitBtn2 : TBitBtn;
      rg1 : TRadioGroup;
      ed_asset : TEdit;
      bbt_select : TBitBtn;
      procedure bbt_selectClick(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtn3Click(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure bbt_InsertClick(Sender : TObject);
      procedure DBGrid1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBGrid1ColExit(Sender : TObject);
      procedure bbt_ModifyClick(Sender : TObject);
      procedure bbt_DeleteClick(Sender : TObject);
      procedure CDSET1NewRecord(DataSet : TDataSet);
      procedure ed_assetKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BitBtn2Click(Sender : TObject);
      procedure CDSET1AfterEdit(DataSet : TDataSet);
      procedure DBGrid1TitleClick(Column : TColumn);
   private
      { Private declarations }
      function IsCdDup : Boolean;
   public
      { Public declarations }
   end;

var
   GC7102S : TGC7102S;

implementation

uses GCCommon, GC7102T1, mUtils, GC7DMT;

{$R *.DFM}

procedure TGC7102S.FormShow(Sender : TObject);
begin
   bbt_selectClick(Sender);
end;

procedure TGC7102S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action  := CaFree;
   GC7102S := nil;
end;

function TGC7102S.IsCdDup : Boolean;
var
   CCD, CD : string;
begin
end;

procedure TGC7102S.bbt_selectClick(Sender : TObject);
var
   st_cond, st_gubun, st_dept : string;
begin

   Application.ProcessMessages;
   CDSet1.Active := False;
   st_cond  := Trim(ed_asset.Text + '%');          // 조회조건
   st_gubun := '112';

   // 취득구분코드 조회
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT  ');
      Sql.Add('        B.CODEGUBN CODEGUBN    ');
      Sql.Add('      , B.CCD      CCD         ');
      Sql.Add('      , B.CODNAME  CODNAME     ');
      Sql.Add('      , B.ETC      ETC         ');
      Sql.Add('      , ''''       NEWUP       ');
      Sql.Add(' FROM CCCODELT A, CCCODEST B   ');
      Sql.Add(' WHERE A.CODEGUBN = B.CODEGUBN ');
      Sql.Add(' AND A.CODEGUBN = ''112''      ');

      case rg1.ItemIndex of
         0 : Sql.Add(' AND B.CCD like  ''' + st_cond + ''' ');
         1 : Sql.Add(' AND B.CODNAME like ''' + st_cond + ''' ');
      end;
      Open;
   end;
   CDSet1.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7102S.BitBtn3Click(Sender : TObject);
begin
   Close;
end;

procedure TGC7102S.bbt_InsertClick(Sender : TObject);
begin
   if not (CDSet1.Active) then
      Exit;

   CDSet1.Append;
   DBGrid1.EditorMode    := True;
   DBGrid1.SelectedIndex := 0;
   DBGrid1.SetFocus;
end;

procedure TGC7102S.DBGrid1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_RETURN then
      SendMessage(dbgrid1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC7102S.DBGrid1ColExit(Sender : TObject);
begin
   if DBGrid1.SelectedIndex = 0 then
   begin
      if IsCdDup then
         Exit;
      if DBGrid1.Fields[0].Text = '' then
      begin
         CDSet1.Cancel;
      end;
   end;
end;

procedure TGC7102S.bbt_ModifyClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
   st_etc, st_codegubn : string;

begin
   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet1 do
      begin
         if State in [dsEdit, dsInsert] then
            Post;
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            // 추가일경우
            if FieldByName('NEWUP').AsString = 'I' then
            begin
               lQuery.sql.add(' INSERT INTO CCCODEST   ');
               lQuery.sql.add('             (CODEGUBN, ');
               lQuery.sql.add('              CCD,      ');
               lQuery.sql.add('              CODNAME,  ');
               lQuery.sql.add('              ETC   )   ');
               lQuery.sql.add('       VALUES           ');
               lQuery.sql.add('             (''' + FieldByName('CODEGUBN').AsString + ''',');
               lQuery.sql.add('              ''' + FieldByName('CCD').AsString + ''',');
               if VarIsNull(FieldByName('CODNAME').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('              ''' + st_etc + ''',');
               end
               else
               begin
                  lQuery.sql.add('              ''' + FieldByName('CODNAME').AsString + ''',');
               end;
               if VarIsNull(FieldByName('ETC').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('              ''' + st_etc + ''')');
               end
               else
               begin
                  lQuery.sql.add('              ''' + FieldByName('ETC').AsString + ''')');
               end;
               lQuery.ExecSQL;

            end
            else
               if FieldByName('NEWUP').AsString = 'E' then
            begin
               lQuery.sql.add('           	UPDATE CCCODEST SET ');
               if VarIsNull(FieldByName('CODNAME').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('           	       CODNAME  = ''' + st_etc + ''',');
               end
               else
               begin
                  lQuery.sql.add('           	       CODNAME  = ''' + FieldByName('CODNAME').AsString + ''',');
               end;
               if VarIsNull(FieldByName('ETC').Value) = True then
               begin
                  st_etc := ' ';
                  lQuery.sql.add('           	       ETC      = ''' + st_etc + '''');
               end
               else
               begin
                  lQuery.sql.add('           	       ETC      = ''' + FieldByName('ETC').AsString + '''');
               end;
               lQuery.sql.add('           	 WHERE CODEGUBN = ''' + FieldByName('CODEGUBN').AsString + '''');
               lQuery.sql.add('           	   AND CCD      = ''' + FieldByName('CCD').AsString + '''');
               lQuery.ExecSQL;
            end;
            Next;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet1.EnableControls;
   llRc := commit_work(lQuery);

   CDSet1.Close;
   CDSet1.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7102S.bbt_DeleteClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin

   if (CDSet1.RecordCount = 0) then
      Exit;
   if MessageDlg('정말로 자금종류코드를  삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;
   with CDSet1 do
   begin
      if CDSet1.FieldByName('NEWUP').AsString <> 'I' then
      begin
         lQuery := TADOQuery.Create(Application);
         lQuery.Connection := GC7DMS.ADOConnection1;
         llRc := begin_work(lQuery);
         try
            lQuery.Sql.Clear;
            lQuery.sql.add(' DELETE FROM CCCODEST ');
            lQuery.sql.add('   	  WHERE CODEGUBN = ''' + FieldByName('CODEGUBN').AsString + '''');
            lQuery.sql.add('        AND CCD      = ''' + FieldByName('CCD').AsString + '''     ');
            lQuery.ExecSQL;
         except
            on E : Exception do
            begin
               llRc := rollback_work(lQuery);
               MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
               lQuery.Destroy;
               Exit;
            end;
         end;
         llRc := commit_work(lQuery);
         lQuery.Destroy;
      end;
   end;
   CDSet1.Delete;
   CDSet1.Close;
   CDSet1.Open;
end;

procedure TGC7102S.CDSET1NewRecord(DataSet : TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('CODEGUBN').AsString := '112';
      FieldByName('NEWUP').AsString    := 'I';
   end;
end;

procedure TGC7102S.ed_assetKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if key = vk_return then
      bbt_selectClick(Sender);
end;

procedure TGC7102S.BitBtn2Click(Sender : TObject);
var
   st_cond, st_gubun : string;
begin

   if (not CDSet1.Active) or (CDSet1.RecordCount < 1) then
      exit;
   Application.ProcessMessages;
   CdPrint.Active := False;
   st_cond  := Trim('%' + ed_asset.Text + '%');    // 조회조건
   st_gubun := '112';

   // 취득구분코드 조회
   with CdPrint do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT                         ');
      Sql.Add('        B.CCD      CCD          ');
      Sql.Add('       ,B.CODNAME  CODNAME      ');
      Sql.Add('       ,''''       NEWUP        ');
      Sql.Add(' FROM CCCODELT A, CCCODEST B    ');
      Sql.Add(' WHERE  A.CODEGUBN = B.CODEGUBN ');
      Sql.Add(' AND A.CODEGUBN = :CODEGUBN ');

      case rg1.ItemIndex of
         0 : Sql.Add(' AND B.CCD like  :Search_txt ');
         1 : Sql.Add(' AND B.CODNAME like :Search_txt ');
      end;
      Parameters.ParamByName('Search_txt').Value := st_cond;
      Parameters.ParamByName('CODEGUBN').Value   := st_gubun;
      Close;
      Open;
   end;
   CdPrint.Active := True;
   GC7102S1 := TGC7102S1.Create(Application);
   Screen.Cursor := crDefault;
   GC7102S1.QuickRep1.Preview;

   GC7102S1.Close;
end;

procedure TGC7102S.CDSET1AfterEdit(DataSet : TDataSet);
begin
   with CDSET1 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E';
   end;

end;

procedure TGC7102S.DBGrid1TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

end.
