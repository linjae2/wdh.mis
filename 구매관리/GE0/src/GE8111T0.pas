//--------------------------------------------------------------------------------//
//  Form Id     : GE8111S0
//  Description : 관리부서별 제조회사 관리
//  Remark      :
//  DATE        : 1999, 6, 7
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE8111T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   ComCtrls,
   ExtCtrls,
   Grids,
   DBGrids,
   Buttons,
   Mask,
   Db,
   DBCtrls,
   ADODB;

type
   TGE8111S0 = class(TForm)
      Panel1: TPanel;
      Panel2: TPanel;
      dbgd_Maker: TDBGrid;
      DS_Maker: TDataSource;
      bt_Delete: TBitBtn;
      bt_Save: TBitBtn;
      bt_append: TBitBtn;
      Bbt_Close: TBitBtn;
      Panel3: TPanel;
      Label1: TLabel;
      Bbt_Search: TBitBtn;
      combx_MgtDept: TComboBox;
      ADOQuery1: TADOQuery;
      ADOQuery3: TADOQuery;
      ADOQuery1MGT_DEPT_CD: TStringField;
      ADOQuery1MAKER_CD: TStringField;
      ADOQuery1flag: TStringField;
      ADOQuery1MAKER_CD_1: TStringField;
      ADOQuery1LuMakerNm: TStringField;
      ADOQuery2: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bt_SaveClick(Sender: TObject);
      procedure bt_DeleteClick(Sender: TObject);
      procedure bt_appendClick(Sender: TObject);
      procedure dbgd_MakerTitleClick(Column: TColumn);
      procedure Bbt_SearchClick(Sender: TObject);
      procedure dbgd_MakerColExit(Sender: TObject);
      procedure CDSet_MakerNewRecord(DataSet: TDataSet);
      procedure dbgd_MakerKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure FormCreate(Sender: TObject);
      procedure Bbt_CloseClick(Sender: TObject);
      procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ADOQuery1NewRecord(DataSet: TDataSet);
      procedure ADOQuery1AfterEdit(DataSet: TDataSet);
   private
      { Private declarations }
      function IsMakerDup: Boolean;

   public
      { Public declarations }
   end;

var
   GE8111S0: TGE8111S0;

implementation

uses DBT0,
   DBT1,
   GeFunc,
   GeCommon;
//uses DModule1, DBT0, DBT1, GeFunc;

{$R *.DFM}

function TGE8111S0.IsMakerDup: Boolean;
var
   MAKER, MAKER_CD: string;
begin

   Result := False;
   if ADOQuery1.State = dsBrowse then
      exit;
   if not (ADOQuery1.Active) then
      exit;
   if (ADOQuery1.Fields[0].Text = '') then
      exit;

   with ADOQuery1 do
   begin
      MAKER := dbgd_Maker.Fields[0].Text;
      ADOQuery2.Clone(ADOQuery1);
      if ADOQuery2.Locate('MAKER_CD', MAKER, []) then
      begin
         ShowMessage('코드가 이미 존재합니다.!!');
         Cancel;
         dbgd_Maker.SelectedIndex := 0;
         Result := True;
         exit;
      end
      else
         Result := False;
   end;

   {
     Result := False;
     if CDSet_Maker.State = dsBrowse then exit;
     if not(CDSet_Maker.Active) then exit;
     if (dbgd_Maker.Fields[0].AsString = '') then exit;

     with CDSet_Maker do
     begin
       sMaker := dbgd_Maker.Fields[0].AsString ;
       CDSet_Cloned.CloneCursor(CDSet_Maker, False);
       if CDSet_Cloned.Locate('MAKER_CD', sMaker,[]) then
       begin
         ShowMessage('제조회사가 이미 존재합니다.!!');
         Cancel;
         PostMessage(dbgd_Maker.Handle, WM_KEYDOWN, VK_HOME,0);
         Result := True;
         exit;
       end
       else Result := False;
     end;
    }
end;

procedure TGE8111S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM1.CDSet_MgtQry.Active := False;
   Action := cafree;
   GE8111S0 := nil;
end;

procedure TGE8111S0.bt_SaveClick(Sender: TObject);
begin

   begin_work(ADOQuery3);

   ADOQuery1.First;

   with ADOQuery1 do
   begin
      while not EOF do
      begin
         if ADOQuery1.FieldByName('flag').Value = 'I' then
         begin
            try
               ADOQuery3.SQL.Clear;
               ADOQuery3.Close;
               ADOQuery3.SQL.Add('insert into GEMDMKRT(MGT_DEPT_CD,MAKER_CD) ');
               ADOQuery3.SQL.Add('values (''' + combx_MgtDept.Text + ''',             ');
               ADOQuery3.SQL.Add(' rtrim(''' + ADOQuery1.FieldByName('MAKER_CD').AsString + ''')) ');
               ADOQuery3.ExecSQL;
            except
               on E: Exception do
               begin
                  rollback_work(ADOQuery3);
                  ShowMessage(E.Message);
                  Exit;
               end;
            end;
            ADOQuery1.Edit;
            ADOQuery1.FieldByName('flag').Value := '';
         end
         else
            if ADOQuery1.FieldByName('flag').Value = 'U' then
         begin
            try
               ADOQuery3.SQL.Clear;
               ADOQuery3.Close;
               ADOQuery3.SQL.Add('update GEMDMKRT set MGT_DEPT_CD = ''' + combx_MgtDept.Text + ''', ');
               ADOQuery3.SQL.Add(' MAKER_CD = ''' + ADOQuery1.FieldByName('MAKER_CD').AsString + ''' ');
               ADOQuery3.SQL.Add(' where MGT_DEPT_CD = ''' + combx_MgtDept.Text + ''' and ');
               ADOQuery3.SQL.Add(' MAKER_CD = ''' + ADOQuery1.FieldByName('MAKER_CD_1').AsString + ''' ');
               ADOQuery3.ExecSQL;
            except
               on E: Exception do
               begin
                  rollback_work(ADOQuery3);
                  ShowMessage(E.Message);
                  Exit;
               end;
            end;
            ADOQuery1.Edit;
            ADOQuery1.FieldByName('flag').Value := '';
         end;
         ADOQuery1.Next;
      end;
      commit_work(ADOQuery3);
      MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0)
   end;

   {
       if CDSet_Maker.ApplyUpdates(0) = 0 then
         ShowMessage('저장되었습니다.')
       else
         ShowMessage('저장중 에러가 발생했습니다.');
       }
end;

procedure TGE8111S0.bt_DeleteClick(Sender: TObject);
begin
   if combx_MgtDept.Text <> '' then
      if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      begin
         ADOQuery3.SQL.Clear;
         ADOQuery3.Close;
         ADOQuery3.SQL.Add('delete GEMDMKRT ');
         ADOQuery3.SQL.Add('where MAKER_CD = ''' + ADOQuery1.FieldByName('MAKER_CD').AsString + ''' ');
         ADOQuery3.ExecSQL;
         try
            ADOQuery3.ExecSQL;
         except
            MessageDlg('삭제중 에러가 발생했습니다.!!', mtInformation, [mbOK], 0);
            exit;
         end;

         ADOQuery1.Close;
         ADOQuery1.Parameters.ParamByName('I_MGT_DEPT_CD').Value := combx_MgtDept.Text;
         ADOQuery1.Open;
      end;
   {
      if MessageDlg('삭제 하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0)= mrYes then
      begin
       CDSet_Maker.Edit;
       CDSet_Maker.FieldByName('MGT_DEPT_CD').AsString  := combx_MgtDept.Text;
       CDSet_Maker.Delete;
       if CDSet_Maker.ApplyUpdates(0) = 0 then
         ShowMessage('삭제되었습니다.')
       else
         ShowMessage('삭제중 에러가 발생했습니다.');
      end;
    }
end;

procedure TGE8111S0.bt_appendClick(Sender: TObject);
begin
   //   CDSet_Maker.Append;
   ADOQuery1.Edit;
   ADOQuery1.Insert;
   dbgd_Maker.SelectedIndex := 0;
end;

procedure TGE8111S0.dbgd_MakerTitleClick(Column: TColumn);
begin
   //   CDSet_Maker.IndexFieldNames := Column.FieldName;
end;

procedure TGE8111S0.Bbt_SearchClick(Sender: TObject);
begin
   with ADOQuery1 do
   begin
      Close;
      ADOQuery1.Parameters.ParamByName('I_MGT_DEPT_CD').Value := combx_MgtDept.Text;
      Open;
   end;

end;

procedure TGE8111S0.dbgd_MakerColExit(Sender: TObject);
begin
   if dbgd_Maker.SelectedIndex = 0 then
   begin
      if IsMakerDup then
         exit;
      PostMessage(dbgd_Maker.Handle, WM_KEYDOWN, VK_TAB, 0);
   end;

end;

procedure TGE8111S0.CDSet_MakerNewRecord(DataSet: TDataSet);
begin
   ADOQuery1.Edit;
   ADOQuery1.FieldByName('MGT_DEPT_CD').Value := combx_MgtDept.Text;
end;
(*

procedure TGE8111S0.CDSet_MakerReconcileError(DataSet: TClientDataSet;
  E: EReconcileError; UpdateKind: TUpdateKind;
  var Action: TReconcileAction);
var
  a : integer;
  err, rpcname : string;
  RpcKind : TRpcKind;
begin
   // 에러메세지에서 에러번호를 짤라냄.
   a := pos(':', E.message);
   err := copy(E.message, a + 1,
                     length(E.message)- a);
   // 에러처리
   Case UpdateKind of
      ukModify :
                 begin
                 RpcKind := Upd;
                 rpcname := 'gem_upd_GEMDMKRT01';
                 end;
      ukInsert :
                 begin
                 RpcKind := Ins;
                 rpcname := 'gem_ins_GEMDMKRT01';
                 end;
      ukDelete :
                 begin
                 RpcKind := Del;
                 rpcname := 'gem_del_GEMDMKRT01';
                 end
                 else
   end;
//   RpcCallNoError(RpcKind, StrToInt(err), rpcname, RpcErrorMsg);
   Action := raAbort;

end;
                 *)

procedure TGE8111S0.dbgd_MakerKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
   begin
      SendMessage(dbgd_Maker.Handle, WM_KEYDOWN, VK_TAB, 0);
   end;

end;

procedure TGE8111S0.FormCreate(Sender: TObject);
begin
   dbgd_Maker.Columns[1].ReadOnly := true;
   with DM1.CDSet_MgtQry do
   begin
      if not (Active) then
         Open;
      First;
      while not EOF do
      begin
         combx_MgtDept.Items.Add(FieldByName('MGT_DEPT').Value);
         Next;
      end;
   end;

end;

procedure TGE8111S0.Bbt_CloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE8111S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = Vk_Return then
      Bbt_SearchClick(Bbt_Search);
end;

procedure TGE8111S0.ADOQuery1NewRecord(DataSet: TDataSet);
begin
   ADOQuery1.FieldByName('flag').Value := 'I';
end;

procedure TGE8111S0.ADOQuery1AfterEdit(DataSet: TDataSet);
begin
   with ADOQuery1 do
   begin
      if FieldByName('flag').Value <> 'I' then
         FieldByName('flag').Value := 'U';
   end;
end;

end.
