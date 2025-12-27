//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7110SU - 불용처분등록(사용부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7110TU;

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
   myDialogs,
   Grids,
   DBGrids,
   StdCtrls,
   Buttons,
   ComCtrls,
   DBCtrls,
   ExtCtrls,
   Db,
   Variants,
   ADODB;

type
   TGC7110SU = class(TForm)
      Panel1 : TPanel;
      Label2 : TLabel;
      ed_dept : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      Panel3 : TPanel;
      BitBtnDel : TBitBtn;
      BitBtnSav : TBitBtn;
      BitBtnNew : TBitBtn;
      BitBtn1 : TBitBtn;
      DS1 : TDataSource;
      DS9 : TDataSource;
      DBGrid1 : TDBGrid;
      DBNavigator1 : TDBNavigator;
      BitBtnEnd : TBitBtn;
      CDSET1 : TADOQuery;
      CDSET1MGTNO : TStringField;
      CDSET1SEQNO : TIntegerField;
      CDSET1MODEL_NM : TStringField;
      CDSET1SZ : TStringField;
      CDSET1ACQ_DTE : TStringField;
      CDSET1ACQ_PRC : TFloatField;
      CDSET1ENDUYR : TStringField;
      CDSET1ASSET_USE_DEPT : TStringField;
      CDSET1DEAL_YN1 : TStringField;
      CDSET9 : TADOQuery;
      CDSET9MGTNO : TStringField;
      CDSET9SEQNO : TIntegerField;
      CDSET9MODEL_NM : TStringField;
      CDSET9SZ : TStringField;
      CDSET9ACQ_DTE : TStringField;
      CDSET9ACQ_PRC : TFloatField;
      CDSET9ASSET_USE_DEPT : TStringField;
      CDSET9ASSET_OPER_DEPT : TStringField;
      CDSET9ENDUYR : TStringField;
      CDSET9DEAL_YN1 : TStringField;
      CDSET9DEAL_DTE : TStringField;
      CDSET9DEPT_NM : TStringField;
      CDSET9DEAL_YN2 : TStringField;
      Memo1 : TMemo;
      CDSET1ASSET_OPER_DEPT : TStringField;
      CDSET1lu_deptnm : TStringField;
      CDSET9lu_deptnm : TStringField;
      CDSET1caASSET_OPER_DEPT : TStringField;
      procedure DBGrid1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBGrid1ColExit(Sender : TObject);
      procedure BitBtn1Click(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure BitBtnEndClick(Sender : TObject);
      procedure BitBtnNewClick(Sender : TObject);
      procedure BitBtnSavClick(Sender : TObject);
      procedure BitBtnDelClick(Sender : TObject);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure ed_deptKeyPress(Sender : TObject; var Key : Char);
      procedure CDSET1BeforeDelete(DataSet : TDataSet);
      procedure FormShow(Sender : TObject);
      //procedure DBGrid1CellClick(Column: TColumn);
      procedure DBGrid1EditButtonClick(Sender : TObject);
      procedure ed_deptExit(Sender : TObject);
      procedure CDSET1CalcFields(DataSet : TDataSet);
   private
      sMgtNoChk : Boolean;
      function fc_MgtNoChk_pro(sMgtNo : string) : Boolean;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7110SU : TGC7110SU;
implementation
uses GC7DMT,
   GCCommon,
   mUtils,
   GC9004T1;
{$R *.DFM}
//------------------------------------------------------------------------------

function TGC7110SU.fc_MgtNoChk_pro(sMgtNo : string) : Boolean;
begin
   if Trim(sMgtNo) = '' then
      Exit;

   Result := True;
   sMgtNoChk := True;
   case DBGrid1.SelectedIndex of
      0 :
         begin
            CDSet1.Edit;
            CDSet9.Active := False;
            with CDSet9 do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                                                  ');
               Sql.Add('        A.MGTNO                               MGTNO,                     ');
               Sql.Add('        1                                     SEQNO,                     ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN  A.MODEL_NM ELSE '''' END) MODEL_NM,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN  A.SZ       ELSE '''' END)       SZ,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN  A.ACQ_DTE  ELSE '''' END) ACQ_DTE,   ');
               Sql.Add('        SUM(A.ACQ_PRC)                        ACQ_PRC,                   ');
               Sql.Add('        MAX(B.ASSET_USE_DEPT)                 ASSET_USE_DEPT,            ');
               Sql.Add('        MAX(B.ASSET_OPER_DEPT)                ASSET_OPER_DEPT,           ');
               Sql.Add('        MAX(C.DEPT_NM)                        DEPT_NM,                   ');
               Sql.Add('        CONVERT(VARCHAR(10), MAX(B.ENDUYR))   ENDUYR,                    ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN ISNULL(A.DEAL_YN1, '' '') ELSE '' '' END ) DEAL_YN1,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN ISNULL(A.DEAL_YN2, '' '') ELSE '' '' END ) DEAL_YN2,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN ISNULL(A.DEAL_DTE, '' '') ELSE '' '' END ) DEAL_DTE   ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, CCDEPART C                               ');
               Sql.Add('  WHERE A.MGTNO          = B.MGTNO                                       ');
               Sql.Add('    AND B.ASSET_USE_DEPT *= C.DEPT_CD                                    ');
               Sql.Add('    AND A.MGTNO          = ''' + sMgtNo + '''            ');
               Sql.Add('  GROUP BY A.MGTNO                                                       ');
               open;
            end;

            CDSet9.Active := True;
            if CDSet9.RecordCount < 1 then
            begin
               MessageDlg('해당코드에 대한 자료가 없습니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               Result := False;
               sMgtNoChk := False;
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end
            else
               if CDSet9.FieldByName('ASSET_USE_DEPT').Value <> ed_dept.Text then
            begin
               MessageDlg('해당 사용부서의 자산이 아닙니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Result := False;
               sMgtNoChk := False;
               Exit;
            end
            else
               if CDSet9.FieldByName('DEAL_DTE').Value <> ' ' then
            begin
               MessageDlg('처분된 자료입니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Result := False;
               sMgtNoChk := False;
               Exit;
            end
            else
               if CDSet9.FieldByName('DEAL_YN1').value = 'N' then
            begin
               MessageDlg('처분요청이 된 자료입니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Result := False;
               sMgtNoChk := False;
               Exit;
            end;
         end;
   end;                                           // case ends....

end;

procedure TGC7110SU.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   ed_dept.Text := gUserDept;
   DBLCBoxCU.KeyValue := gUserDept;
   BitBtn1Click(Sender);
   sMgtNoChk := True;
   { 2004-08-30
     if gUserId = '36054' then begin
       ed_dept.ReadOnly   := False;
       DBLCBoxCU.ReadOnly := False;
       DBLCBoxCU.Enabled  := True;
     end;
   }

end;

procedure TGC7110SU.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
   GC7110SU := nil;
end;

procedure TGC7110SU.DBGrid1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = Vk_Escape then
      CDSet1.Cancel;

   if Key = Vk_Return then
      SendMessage(DBGrid1.handle, WM_KEYDOWN, VK_TAB, 0);

end;

procedure TGC7110SU.DBGrid1ColExit(Sender : TObject);
begin
   if sMgtNoChk = False then
   begin
      sMgtNoChk := True;
      exit;
   end;

   if Trim(DBGrid1.Fields[1].Text) <> '' then
      Exit;

   case DBGrid1.SelectedIndex of
      0 :
         begin
            CDSet1.Edit;
            CDSet9.Active := False;
            with CDSet9 do
            begin
               Sql.Clear;
               Sql.Add(' SELECT                                                                  ');
               Sql.Add('        A.MGTNO                               MGTNO,                     ');
               Sql.Add('        1                                     SEQNO,                     ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN  A.MODEL_NM ELSE '' '' END) MODEL_NM,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN  A.SZ       ELSE '' '' END)       SZ,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN  A.ACQ_DTE  ELSE '' '' END) ACQ_DTE,   ');
               Sql.Add('        SUM(A.ACQ_PRC)                        ACQ_PRC,                   ');
               Sql.Add('        MAX(B.ASSET_USE_DEPT)                 ASSET_USE_DEPT,            ');
               Sql.Add('        MAX(B.ASSET_OPER_DEPT)                ASSET_OPER_DEPT,           ');
               Sql.Add('        MAX(C.DEPT_NM)                        DEPT_NM,                   ');
               Sql.Add('        CONVERT(VARCHAR(10), MAX(B.ENDUYR))   ENDUYR,                    ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN ISNULL(A.DEAL_YN1, '' '') ELSE '' '' END ) DEAL_YN1,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN ISNULL(A.DEAL_YN2, '' '') ELSE '' '' END ) DEAL_YN2,  ');
               Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN ISNULL(A.DEAL_DTE, '' '') ELSE '' '' END ) DEAL_DTE   ');
               Sql.Add('   FROM GCFXASDT A, GCFXASTT B, CCDEPART C                               ');
               Sql.Add('  WHERE A.MGTNO          = B.MGTNO                                       ');
               Sql.Add('    AND B.ASSET_USE_DEPT *= C.DEPT_CD                                    ');
               Sql.Add('    AND A.MGTNO          = ''' + DBGrid1.Fields[0].Text + '''            ');
               Sql.Add('  GROUP BY A.MGTNO                                                       ');
               open;
            end;

            CDSet9.Active := True;
            if CDSet9.RecordCount < 1 then
            begin
               MessageDlg('관리번에 대한 자료가  없습니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end
            else
               if CDSet9.FieldByName('ASSET_USE_DEPT').Value <> ed_dept.Text then
            begin
               MessageDlg('해당 사용부서의 자산이 아닙니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end
            else
               if Trim(CDSet9.FieldByName('DEAL_DTE').Value) <> '' then
            begin
               MessageDlg('처분된 자료입니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end
            else
               if CDSet9.FieldByName('DEAL_YN1').value = 'N' then
            begin
               MessageDlg('처분요청이 된 자료입니다.!!', mtInformation, [mbOK], 0);
               DBGrid1.Fields[0].Text := '';
               CDSet1.Cancel;
               DBGrid1.SelectedIndex := 0;
               Exit;
            end;

            // 해당관리번호에 대한 정보를 세팅
            CDSet1.Edit;
            with DBGrid1.Columns do
            begin
               CDSet1.FieldByName('SEQNO').Value := CDSet9.FieldByName('SEQNO').Value;
               CDSet1.FieldByName('ASSET_OPER_DEPT').Value := CDSet9.FieldByName('ASSET_OPER_DEPT').Value;
               Items[1].Field.Value := CDSet9.FieldByName('MODEL_NM').Value;
               Items[2].Field.Value := CDSet9.FieldByName('SZ').Value;
               Items[3].Field.Value := CDSet9.FieldByName('ACQ_DTE').Value;
               Items[4].Field.Value := CDSet9.FieldByName('ACQ_PRC').Value;
               Items[5].Field.Value := CDSet9.FieldByName('ENDUYR').Value;

               CDSet1.FieldByName('DEAL_YN1').Value := 'N';
               CDSet1.Post
            end;
         end;
   end;                                           // case ends....
end;

procedure TGC7110SU.BitBtn1Click(Sender : TObject);
begin
   if ed_dept.Text = '' then
   begin
      MessageDlg('사용부서를 입력하세요', mtInformation, [mbOK], 0);
      Exit;
   end;
   Screen.Cursor := crHourGlass;
   CDSet1.Active := False;
   with CDSet1 do
   begin
      Sql.Clear;
      Sql.Add(' SELECT A.MGTNO                                MGTNO,                   ');
      Sql.Add('        1                                      SEQNO,                   ');
      Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.MODEL_NM ELSE '' '' END)  MODEL_NM, ');
      Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.SZ       ELSE '' '' END)        SZ, ');
      Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,  ');
      Sql.Add('        SUM(A.ACQ_PRC)                         ACQ_PRC,                 ');
      Sql.Add('        CONVERT(VARCHAR(10), MAX(B.ENDUYR))    ENDUYR,                  ');
      Sql.Add('        MAX(B.ASSET_USE_DEPT)                  ASSET_USE_DEPT,          ');
      Sql.Add('        MAX(B.ASSET_OPER_DEPT)                 ASSET_OPER_DEPT,          '); //2004-08-04요청운영부서 표시
      Sql.Add('        MAX(CASE A.SEQNO WHEN 1 THEN A.DEAL_YN1 ELSE '' '' END)  DEAL_YN1  ');
      Sql.Add('   FROM GCFXASDT A, GCFXASTT B,                               ');
      Sql.Add('        (SELECT                                               ');
      Sql.Add('                P.MGTNO    MGTNO                              ');
      Sql.Add('           FROM GCFXASDT P, GCFXASTT Q                        ');
      Sql.Add('          WHERE P.MGTNO = Q.MGTNO                             ');
      Sql.Add('            AND P.DEAL_YN1 = ''N''                            ');
      Sql.Add('            AND Q.ASSET_USE_DEPT = ''' + ed_dept.Text + '''   ');
      Sql.Add('          GROUP BY P.MGTNO ) C                                ');
      Sql.Add(' WHERE A.MGTNO          = B.MGTNO                             ');
      Sql.Add('   AND B.MGTNO          = C.MGTNO                             ');
      Sql.Add(' GROUP BY A.MGTNO                                             ');
      //    MEMO1.Visible := True;
      //    MEMO1.TEXT := SQL.Text;
      open;

   end;
   CDSet1.Active := True;
   dbgrid1.Enabled := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7110SU.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7110SU.BitBtnNewClick(Sender : TObject);
begin
   CDSET1.Close;
   dbgrid1.Enabled := false;
end;

procedure TGC7110SU.BitBtnSavClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet1.Active) then
      Exit;
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;
   if CDSet1.RecordCount = 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try

      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPDATE GCFXASDT  SET ');
            lQuery.sql.add('   DEAL_YN1    =   Rtrim(''' + FieldByName('DEAL_YN1').AsString + ''')');
            lQuery.sql.add(' Where MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.add('   And SEQNO  = ' + FieldByName('SEQNO').AsString + '');
            lQuery.ExecSQL;

            next;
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
   MessageDlg('자료가 되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7110SU.BitBtnDelClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;
begin
   if not (CDSet1.Active) then
      Exit;
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;
   if CDSet1.RecordCount = 0 then
      Exit;

   if MessageDlg('처분요청전체를 삭제하시겠습니까?', mtConfirmation,
      [mbYes, mbNo], 0) = mrNo then
      exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            lQuery.Sql.Clear;
            lQuery.sql.add(' UPdate GCFXASDT  SET ');
            lQuery.sql.add('   DEAL_DTE       =   null,');
            lQuery.sql.add('   DEAL_MONY      =   0, ');
            lQuery.sql.add('   DEAL_CTNT_CD   =   null,');
            lQuery.sql.add('   DEAL_YN1       =   null,');
            lQuery.sql.add('   DEAL_YN2       =   null,');
            lQuery.sql.add('   DEAL_YN3       =   null,');
            lQuery.sql.add('   UPDT_DTE       =   ''' + FormatDateTime('yyyymmdd', Date) + ''',');
            lQuery.sql.add('   UPDTPS         =   ''' + gUserId + '''');
            lQuery.sql.add(' Where MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
            lQuery.sql.add('   And SEQNO  = ' + FieldByName('SEQNO').AsString + '');
            lQuery.ExecSQL;

            next;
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
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7110SU.DBLCBoxCUClick(Sender : TObject);
begin
   ed_dept.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7110SU.ed_deptKeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      ed_deptExit(Sender);
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7110SU.CDSET1BeforeDelete(DataSet : TDataSet);
var
   lQuery : TADOQuery;
   llRc : Integer;

begin
   if not (CDSet1.Active) then
      Exit;
   if CDSet1.State in [dsEdit, dsInsert] then
      CDSet1.Post;
   if CDSet1.RecordCount = 0 then
      Exit;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   try
      with CDSet1 do
      begin
         lQuery.Sql.Clear;
         lQuery.sql.add(' UPdate GCFXASDT  SET ');
         lQuery.sql.add('   DEAL_DTE       =   null,');
         lQuery.sql.add('   DEAL_MONY      =   0, ');
         lQuery.sql.add('   DEAL_CTNT_CD   =   null,');
         lQuery.sql.add('   DEAL_YN1       =   null,');
         lQuery.sql.add('   DEAL_YN2       =   null,');
         lQuery.sql.add('   DEAL_YN3       =   null,');
         lQuery.sql.add('   UPDT_DTE       =   ''' + FormatDateTime('yyyymmdd', Date) + ''',');
         lQuery.sql.add('   UPDTPS         =   ''' + gUserId + '''');
         lQuery.sql.add(' Where MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
         lQuery.sql.add('   And SEQNO  = ' + FieldByName('SEQNO').AsString + '');
         lQuery.ExecSQL;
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
   MessageDlg('처분요청이 취소되었습니다.!!', mtInformation, [mbOK], 0);

end;
{
procedure TGC7110SU.DBGrid1CellClick(Column: TColumn);
begin
  GCCommon.st_Gb := '3';
  sUseDept   :=  ed_dept.TEXT;
  GC9004S1 := TGC9004S1.Create(Application);
  GC9004S1.ShowModal;
  // 인수를 받는다.
  if Length(GC9004S1.sMgtNo) > 0 then
     DBGrid1.Fields[0].Text   := GC9004S1.sMgtNo;
  GC9004S1.Free;

end;
 }

procedure TGC7110SU.DBGrid1EditButtonClick(Sender : TObject);
begin
   GCCommon.st_Gb := '3';
   sUseDept := ed_dept.TEXT;
   GC9004S1 := TGC9004S1.Create(Application);
   GC9004S1.ShowModal;
   // 인수를 받는다.
   if Length(GC9004S1.sMgtNo) > 0 then
   begin
      if fc_MgtNoChk_pro(GC9004S1.sMgtNo) = False then
         exit;

      CDSET1.Edit;
      CDSET1.FieldByName('MGTNO').AsString := GC9004S1.sMgtNo;
      GC9004S1.Free;
      DBGrid1.SelectedIndex := 1;
      DBGrid1.SelectedIndex := 0;
      DBGrid1.SetFocus;
      Exit;
   end;
   GC9004S1.Free;

end;

procedure TGC7110SU.ed_deptExit(Sender : TObject);
begin
   DBLCBoxCU.KeyValue := Ed_dept.Text
end;

procedure TGC7110SU.CDSET1CalcFields(DataSet : TDataSet);
begin
   with DataSet do
   begin
      FieldByName('caASSET_OPER_DEPT').AsString := FieldByName('ASSET_OPER_DEPT').AsString + ' ' +
         FieldByName('lu_deptnm').AsString;
   end;
end;

end.
