unit GC7170T;

interface

uses
   Windows , Messages, SysUtils, Classes  , Graphics,
   Controls, Forms   , Dialogs , myDialogs, ExtCtrls,
   StdCtrls, Buttons , Grids   , DBCtrls  , Db      ,
   Variants, DBGrids , ADODB   ;

type
   TGC7170S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label2 : TLabel;
      BitBtnNew : TBitBtn;
      BitBtnDel : TBitBtn;
      BitBtnSav : TBitBtn;
      BitBtnSel : TBitBtn;
      DS1 : TDataSource;
      BitBtnEnd : TBitBtn;
      DBLCBoxCU : TDBLookupComboBox;
      CDSet1 : TADOQuery;
      CDSet1ACCT_CD : TStringField;
      CDSet1LuACCT_CD : TStringField;
      CDSet1COST_UNT : TStringField;
      CDSet1LuCOST_UNT : TStringField;
      CDSet1REGDTE : TStringField;
      CDSet1VALID : TStringField;
      CDSet1REG_USR : TStringField;
      CDSet1ENDU_YR : TIntegerField;
      DBGrid1 : TDBGrid;
      CDSet1NEWUP : TStringField;
      CDSet1ACCT_NM : TStringField;
      CDSet1FXKIND : TStringField;
    Edit1: TEdit;
    Button1: TButton;
    Edit2: TEdit;
    Edit3: TEdit;
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure BitBtnNewClick(Sender : TObject);
      procedure BitBtnDelClick(Sender : TObject);
      procedure BitBtnSavClick(Sender : TObject);
      procedure DBGrid1TitleClick(Column : TColumn);
      procedure FormShow(Sender : TObject);
      procedure DBLCBoxCU11KeyPress(Sender : TObject; var Key : Char);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure EnterKeyPress(Sender : TObject; var Key : Char);
      procedure CDSet1BeforePost(DataSet : TDataSet);
      procedure CDSet1NewRecord(DataSet : TDataSet);
      procedure CDSet1AfterEdit(DataSet : TDataSet);
      procedure FormDestroy(Sender : TObject);
    procedure DBGrid1CellClick(Column: TColumn);
    procedure CDSet1ACCT_NMChange(Sender: TField);
    procedure CDSet1LuACCT_CDChange(Sender: TField);
    procedure Button1Click(Sender: TObject);


    procedure DBGrid1SetText(Sender: TField; const Text: String);
    procedure DBGrid1EditButtonClick(Sender: TObject);



   private
      { Private declarations }

   public
      { Public declarations }
   end;

var
   GC7170S : TGC7170S;

implementation

uses GCCommon, GC7DMT, mUtils;

{$R *.DFM}

procedure TGC7170S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7170S.BitBtnSelClick(Sender : TObject);
var
   st_icost_unit, st_iacct_cd : string;
begin
   if VarIsNull(DBLCBoxCU.KeyValue) = True then
      st_icost_unit := '%'
   else
      st_icost_unit := Trim(DBLCBoxCU.KeyValue + '%');

   st_iacct_cd := '%';

   with CDSet1 do
   begin
      Close;
      Sql.Clear;
      Sql.Add(' SELECT  A.COST_UNT	COST_UNT ');
      Sql.Add(' 	    , A.ACCT_CD	  ACCT_CD  ');
      Sql.Add('	      , B.ACCT_NM	  ACCT_NM  ');
      Sql.Add('	      , A.REGDTE  	REGDTE   ');
      Sql.Add('	      , A.VALID	    VALID	   ');
      Sql.Add('	      , A.REG_USR	  REG_USR  ');
      Sql.Add('	      , A.ENDU_YR	  ENDU_YR  ');
      Sql.Add('	      ,(CASE WHEN A.FXKIND = ''1'' THEN ''1 유형자산'' ');
      Sql.Add('              WHEN A.FXKIND = ''2'' THEN ''2 부외자산'' ELSE '''' END) AS FXKIND  ');
      Sql.Add('	      ,''''      	  NEWUP    ');
      Sql.Add('   FROM GCFXMGDT A, GCCACCTT B   ');
      Sql.Add('  WHERE ( A.VALID IS NULL OR A.VALID = ''Y'')  ');
      Sql.Add('    AND ( A.COST_UNT LIKE :icost_unit )        ');
      Sql.Add('    AND ( A.ACCT_CD  LIKE :iacct_cd )          ');
      Sql.Add('    AND ( A.ACCT_CD = B.ACCT_CD )              ');
      Sql.Add('  ORDER BY A.ACCT_CD                           ');
      Parameters.ParamByName('icost_unit').Value := st_icost_unit;
      Parameters.ParamByName('iacct_cd').Value   := st_iacct_cd;
      Open;
   end;
   CDSet1.Active := True;

end;

procedure TGC7170S.BitBtnNewClick(Sender : TObject);
begin
   if not (CDSet1.Active) then
      Exit;

   CDSet1.Append;
   DBGrid1.EditorMode    := true;
   DBGrid1.SelectedIndex := 0;
   DBGrid1.SetFocus;
end;

procedure TGC7170S.BitBtnDelClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin

   if (CDSet1.RecordCount = 0) then
      Exit;
   if MessageDlg('정말로 취득코드를  삭제하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrNo then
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
            lQuery.sql.add(' DELETE FROM GCFXMGDT ');
            lQuery.sql.add('  WHERE ACCT_CD  = ''' + FieldByName('ACCT_CD').Value  + '''');
            lQuery.sql.add('    AND REGDTE   = ''' + FieldByName('REGDTE').Value   + '''');
            lQuery.sql.add('    AND COST_UNT = ''' + FieldByName('COST_UNT').Value + '''');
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

procedure TGC7170S.BitBtnSavClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc, in_Endu_Yr, i : Integer;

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
               lQuery.sql.add(' INSERT INTO GCFXMGDT   ');
               lQuery.sql.add('             ( COST_UNT ');
               lQuery.sql.add('             , ACCT_CD  ');
               lQuery.sql.add('             , REGDTE   ');
               lQuery.sql.add('             , VALID    ');
               lQuery.sql.add('             , REG_USR  ');
               lQuery.sql.add('             , ENDU_YR  ');
               lQuery.sql.add('             , FXKIND ) ');
               lQuery.sql.add('       VALUES           ');
               lQuery.sql.add('             (''' + FieldByName('COST_UNT').Value + ''',');
               lQuery.sql.add('              ''' + FieldByName('ACCT_CD').Value  + ''',');
               lQuery.sql.add('               CONVERT(VARCHAR(08), GETDATE(), 112) ,   ');
               lQuery.sql.add('              NULL,                                     ');
               lQuery.sql.add('              ''' + gUserId + ''',                      ');

               if VarIsNull(FieldByName('ENDU_YR').Value) = True then
                  in_Endu_Yr := 0
               else
                  in_Endu_Yr := StrToInt(VarToStr(FieldByName('ENDU_YR').Value));

               lQuery.sql.add('               ' + IntToStr(in_Endu_Yr) + ',');
               lQuery.sql.add('               ''' + COPY(FieldByName('FXKIND').AsString, 1, 1) + ''')');

               lQuery.ExecSQL;

            end
            else
               if FieldByName('NEWUP').AsString = 'E' then
            begin
               if VarIsNull(FieldByName('ENDU_YR').Value) = True then
                  in_Endu_Yr := 0
               else
                  in_Endu_Yr := StrToInt(VarToStr(FieldByName('ENDU_YR').Value));

               lQuery.sql.add('           	UPDATE GCFXMGDT SET    ');
               lQuery.sql.add('           	       VALID    = NULL,');
               lQuery.sql.add('           	       REG_USR  = ''' + gUserId + ''',         ');
               lQuery.sql.add('           	       ENDU_YR  = ' + IntToStr(in_Endu_Yr) + ',');
               lQuery.sql.add('           	       FXKIND   = ''' + COPY(FieldByName('FXKIND').AsString, 1, 1) + '''');
               lQuery.sql.add('           	 WHERE ACCT_CD  = ''' + FieldByName('ACCT_CD').Value  + '''');
               lQuery.sql.add('           	   AND REGDTE   = ''' + FieldByName('REGDTE').Value   + '''');
               lQuery.sql.add('           	   AND COST_UNT = ''' + FieldByName('COST_UNT').Value + '''');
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

procedure TGC7170S.DBGrid1TitleClick(Column : TColumn);
begin
   DBGridSort(Column);
end;

procedure TGC7170S.FormShow(Sender : TObject);
begin
   // 부서코드 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCU.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCU.KeyValue   := gUserDept;

   // 계정코드 설정
   GC7DMS.pc_CDSetFXAC_pro;
   GC7DMS.pc_CDSetCU_pro;

   BitBtnSelClick(Sender);
end;

procedure TGC7170S.DBLCBoxCU11KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
      BitBtnSelClick(Sender);
end;

procedure TGC7170S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := caFree;
end;

procedure TGC7170S.EnterKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7170S.CDSet1BeforePost(DataSet : TDataSet);
begin
   CDSet1.FieldByName('REG_USR').Value := gUserId;
end;

procedure TGC7170S.CDSet1NewRecord(DataSet : TDataSet);
begin
   with CDSet1 do
   begin
      FieldByName('REG_USR').AsString := gUserId;
      FieldByName('NEWUP').AsString   := 'I';
   end;
end;

procedure TGC7170S.CDSet1AfterEdit(DataSet : TDataSet);
begin
   with CDSET1 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E';
   end;
end;

procedure TGC7170S.FormDestroy(Sender : TObject);
begin
   GC7170S := nil;
end;

procedure TGC7170S.DBGrid1CellClick(Column: TColumn);
var
  S : String;
  AField : TField;
  temp_idx : Integer;
begin
{
    if (DBGrid1.SelectedIndex = 0) or (DBGrid1.SelectedIndex = 3) then
    begin
            temp_idx := DBGrid1.SelectedIndex;
            DBGrid1.SelectedIndex := temp_idx - 1;
            DBGrid1.SelectedIndex := temp_idx;

              Edit2.Text := Inttostr(dbgrid1.SelectedIndex ) + '-'
              + Inttostr(TStringGrid(dbgrid1).RowCount) + '-'
              + Inttostr(  TStringGrid( dbgrid1 ).Row );
    end
    else if DBGrid1.SelectedIndex = 2 then
    begin
//            temp_idx := DBGrid1.SelectedIndex;
//            DBGrid1.SelectedIndex := temp_idx - 1;
//            DBGrid1.OnColumnMoved
            DBGrid1.SelectedIndex := 3;

            DBGrid1.Columns.Free;

//              Edit2.Text := Inttostr(dbgrid1.SelectedIndex ) + '-'
//              + Inttostr(TStringGrid(dbgrid1).RowCount) + '-'
//              + Inttostr(  TStringGrid( dbgrid1 ).Row );
    end
    else if DBGrid1.SelectedIndex = 5 then
    begin
            temp_idx := DBGrid1.SelectedIndex;
            DBGrid1.SelectedIndex := temp_idx - 1;
            DBGrid1.SelectedIndex := temp_idx;

              Edit2.Text := Inttostr(dbgrid1.SelectedIndex ) + '-'
              + Inttostr(TStringGrid(dbgrid1).RowCount) + '-'
              + Inttostr(  TStringGrid( dbgrid1 ).Row );
    end;
}    
end;

procedure TGC7170S.CDSet1ACCT_NMChange(Sender: TField);
var
  S : String;
  AField : TField;
begin
end;

procedure TGC7170S.CDSet1LuACCT_CDChange(Sender: TField);
var
  S : String;
  AField : TField;
  x: word;
  TempBookmark: TBookMark;
  i: Integer;
  temp_idx : Integer;
begin
    DBGrid1CellClick(DBGrid1.Columns[0]);
{
  AField := DBGrid1.SelectedField;

  if AField <> Nil then begin
    S := AField.AsString;
//    AField.AsString := S;
    Edit1.Text := S;
    DBGrid1.Fields[5].AsString := Edit1.Text;
  end;
}
//  DBGrid1.SelectedField := 5;
//  DbGrid1.SetFocus;


//  if DBGrid1.SelectedIndex = 5 then
//  begin

//    IF State in [dsEdit, dsInsert]
{
   try
      with CDSet1 do
      begin
         if State in [dsEdit, dsInsert] then
         begin
            temp_idx := DBGrid1.SelectedIndex;
            DBGrid1.SelectedIndex := temp_idx + 1;
            DBGrid1.SelectedIndex := temp_idx;
         end;
      end;
   except
      on E : Exception do
      begin
         CDSet1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
}

//    temp_idx := DBGrid1.SelectedIndex;
//    DBGrid1.SelectedIndex := temp_idx + 1;
//    DBGrid1.SelectedIndex := temp_idx;

{
  Edit2.Text := Inttostr(dbgrid1.SelectedIndex ) + '-'
              + Inttostr(TStringGrid(dbgrid1).RowCount) + '-'
              + Inttostr(  TStringGrid( dbgrid1 ).Row );
}

//    DBGrid1.SelectedRows.Clear;
//  end;

{
  temp_idx := DBGrid1.SelectedIndex;
  IF temp_idx = 5 THEN
  BEGIN
      DBGrid1.SelectedIndex := temp_idx - 1;
      DBGrid1.SelectedIndex := temp_idx;
      DBGrid1.SelectedField := Nil;
  END
  ELSE
  BEGIN
      DBGrid1.SelectedIndex := temp_idx + 1;
      DBGrid1.SelectedIndex := temp_idx;
  END;
}

//  DBGrid1.OnColExit;
//  Exit;

//  DBGrid1.

//  DBGrid1.OnColEnter;



{
  Edit2.Text := Inttostr(dbgrid1.SelectedIndex ) + '-'
              + Inttostr(TStringGrid(dbgrid1).RowCount) + '-'
              + Inttostr(  TStringGrid( dbgrid1 ).Row );
}

//  DBGrid1.TabOrder
//  DBGrid1.Refresh; //.OnColExit;
{
  if (dbgrid1.SelectedIndex = 3) and (TStringGrid( dbgrid1 ).Row = 4) then
  begin
     DBGrid1.SelectedIndex := 2;
//     DBGrid1.SetFocus;
//     CDSet1.MoveBy(-1);
     CDSet1.MoveBy()
  end;
}

//  DBGrid1.SelectedIndex := 0;
//  DBGrid1.SetFocus;


//  DBGrid1SetText(DBGrid1.SelectedField, Edit1.Text);

//  procedure

//  DBGrid1.SelectedField.OnSetText
//  AField.OnChange(self);

//  if AField <> Nil then begin
//    S := AField.AsString;
//    AField.AsString := S;
//    Edit1.Text := S;

//    AField.dis.DisplayText := S;

{
    if (dbgrid1.SelectedIndex = 3) and (TStringGrid( dbgrid1 ).Row = 4) then
    begin
      DBGrid1.Validate; //.AsString := S;
    end;
}
    //:= False;
    //DBGrid1.SelectedField.DisplayText := S;

{
    if TStringGrid(DBGrid1.SelectedField).Row = 4 then
    begin
      DBGrid1.Fields[3].AsString := Edit1.Text;
    end;
}
//  end;



//  TStringGrid( dbgrid1 ).Cells[dbgrid1.SelectedIndex, TStringGrid( dbgrid1 ).Row] := '1';

//  Edit3.Text := TStringGrid( dbgrid1 ).Cells[3, TStringGrid( dbgrid1 ).Row]; // := '1';

//  Edit2.Text := DBGrid1.Fields[3].AsString;
// StringGrid.Cells

{
  For i:= 0 to DBGrid1.SelectedRows.Count do
  begin
     CDSet1.GotoBookmark(TBookmark(DBGrid1.SelectedRows[i]));
     Edit2.Text := CDSet1.FieldByName('LuACCT_CD').AsString;
//     CDSet1.Delete;
  end;
}

//  DBGrid1.SelectedRows.Clear;

//  DBGrid1.SelectedField.Text := Edit1.Text;

//  with DBgrid1.SelectedRows do
//  if count > 0 then
//       DBgrid1.SelectedRows.Items

//  if  AField = CDSet1.FieldByName('LuACCT_CD') Then
//  begin
//    CDSet1.FieldByName('LuACCT_CD').AsString := Edit1.Text;
//  end;

//  DBGrid1.SelectedField.Value := Edit1.Text;

//  DBGrid1.SelectedField

end;

procedure TGC7170S.DBGrid1SetText(Sender: TField; const Text: String);
begin
//   if text = '기계장치' then
//   begin
//     sender.Text := '1111';
//   end;
{
   if (dbgrid1.SelectedIndex = 3) and (TStringGrid( dbgrid1 ).Row = 4) then
   begin
      sender.Text := Text;
   end;
}   
end;

procedure TGC7170S.Button1Click(Sender: TObject);
var
  i: Integer;
  sum : Single;
  temp_idx : Integer;
begin
end;

procedure TGC7170S.DBGrid1EditButtonClick(Sender: TObject);
var
  temp_idx : Integer;
begin
{
            temp_idx := DBGrid1.SelectedIndex;
            DBGrid1.SelectedIndex := temp_idx + 1;
            DBGrid1.SelectedIndex := temp_idx;
}
end;

end.
