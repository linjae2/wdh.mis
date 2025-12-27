//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7311S - 자산분류작업)
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================
unit GC7311T;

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
   DBGridEH,
   ComCtrls,
   StdCtrls,
   ExtCtrls,
   DBCtrls,
   Buttons,
   Db,
   DBGrids,
   ShellAPI,
   Variants,
   ADODB;

type
   TGC7311S = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label3 : TLabel;
      DBLCBoxCUFA : TDBLookupComboBox;
      cbo_acct_f : TComboBox;
      Label5 : TLabel;
      BitBtnSel : TBitBtn;
      BitBtnEnd : TBitBtn;
      Label1 : TLabel;
      ed_mgtno_f : TEdit;
      ed_mgtno_t : TEdit;
      Label2 : TLabel;
      Label4 : TLabel;
      ed_frct_f : TEdit;
      Label6 : TLabel;
      ed_frct_t : TEdit;
      bbt_Modify : TBitBtn;
      DBGrid1 : TDBGrid;
      DS2 : TDataSource;
      BtnExcel : TBitBtn;
      Edit3 : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      Label7 : TLabel;
      CDSET2 : TADOQuery;
      CDSET2MGTNO : TStringField;
      CDSET2ACCT_CD : TStringField;
      CDSET2MODEL_NM : TStringField;
      CDSET2SZ : TStringField;
      CDSET2ACQ_DTE : TStringField;
      CDSET2ACQ_PRC : TFloatField;
      CDSET2ASSET_OPER_DEPT : TStringField;
      CDSET2DEPT_NM : TStringField;
      CDSET2ASSET_FRCT_CD : TStringField;
      CDSET2LU_FRCT_NM : TStringField;
      CDSET2ENDUYR : TIntegerField;
      CDSET2NEWUP : TStringField;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure DBLCBoxCUFAClick(Sender : TObject);
      procedure BitBtnSelClick(Sender : TObject);
      procedure bbt_ModifyClick(Sender : TObject);
      procedure DBGrid1KeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure BtnExcelClick(Sender : TObject);
      procedure DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure Edit3KeyPress(Sender : TObject; var Key : Char);
      procedure CDSET2AfterEdit(DataSet : TDataSet);
   private
      TempStringLst : TStringList;
      procedure pc_AddTitle(DataSet : TADOQuery);
      procedure pc_PutData(DataSet : TADOQuery);
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GC7311S : TGC7311S;

implementation

uses mUtils,
   GCCommon,
   GC7DMT;

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7311S.pc_AddTitle(DataSet : TADOQuery);
var
   i : Integer;
   sAdd : string;
begin
   TempStringLst := TStringList.Create;
   with DataSet do
   begin
      sAdd := '';
      for i := 0 to (FieldCount - 1) do
      begin
         sAdd := sAdd + (Fields[i].DisplayLabel) + #9;
      end;
      TempStringLst.Add(sAdd);
   end;
end;

//------------------------------------------------------------------------------

procedure TGC7311S.pc_PutData(DataSet : TADOQuery);
var
   i, j : Integer;
   sData : string;
   index : Integer;
begin
   with DataSet do
   begin
      First;

      for j := 0 to (RecordCount - 1) do
      begin
         sData := '';
         for i := 0 to (FieldCount - 1) do
         begin
            if Fields[i].Size = 0 then
               sData := sData + (Fields[i].AsString) + #9
            else
            begin
               index := pos('"', Fields[i].AsString);
               if index > 0 then
                  sData := sData + (Fields[i].AsString) + #9
               else
                  sData := sData + '="' + (Fields[i].AsString) + '"' + #9;
            end;
         end;
         TempStringLst.Add(SData);
         Next;
      end;
   end;

   try
      TempStringLst.SaveToFile('자산분류작업' + '.xls');
      MessageDlg('엑셀파일로 저장하였습니다.!!', mtInformation, [mbOK], 0);
   except
      MessageDlg('저장중 에러가 발생했습니다.!!', mtError, [mbOK], 0);
      Exit;
   end;
end;

procedure TGC7311S.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7311S.FormShow(Sender : TObject);
begin
   // 부서설정
   GC7DMS.pc_CDSetCU_pro;
   // lookup 필드설정
   GC7DMS.pc_CDSet_pro('119', GC7DMS.CDSet19);
   //  자산관리부서 설정
   GC7DMS.pc_CDSET_DEPT_pro;
   DBLCBoxCUFA.ListSource := GC7DMS.DS_DEPT;
   DBLCBoxCUFA.KeyValue := gUserDept;
   // 자산관리 부서해당 계정코드 설정
   DBLCBoxCUFAClick(Sender);

end;

procedure TGC7311S.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   Action := CaFree;
end;

procedure TGC7311S.DBLCBoxCUFAClick(Sender : TObject);
begin
   GC7DMS.pc_CDSET_ACC_pro(DBLCBoxCUFA.KeyValue);
   with GC7DMS.CDSET_ACC do
   begin
      First;
      cbo_acct_f.Clear;
      while not EOF do
      begin
         cbo_acct_f.Items.Add(FieldbyName('acct_cd').AsString); // 계정과목코드
         Next;
      end;
   end;
end;

procedure TGC7311S.BitBtnSelClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   CDSet2.Active := False;
   with CDSet2 do
   begin
      Close;
      Sql.Clear;
      Sql.Add('  SELECT  ');
      Sql.Add('         A.MGTNO                                 MGTNO,');
      Sql.Add('         MAX(B.ACCT_CD)                          ACCT_CD,');
      Sql.Add('         MAX(CASE WHEN A.SEQNO = 1 THEN A.MODEL_NM ELSE '' ''  END) MODEL_NM,');
      Sql.Add('         MAX(CASE WHEN A.SEQNO = 1 THEN A.SZ       ELSE '' '' END)  SZ,');
      Sql.Add('         MAX(CASE WHEN A.SEQNO = 1 THEN A.ACQ_DTE  ELSE '' '' END)  ACQ_DTE,');
      Sql.Add('         MAX(B.ENDUYR)                           ENDUYR,');
      Sql.Add('         SUM(A.ACQ_PRC)                          ACQ_PRC,');
      Sql.Add('         MAX(B.ASSET_OPER_DEPT)                  ASSET_OPER_DEPT,');
      Sql.Add('         MAX(C.DEPT_NM)                          DEPT_NM,');
      Sql.Add('         MAX(B.ASSET_FRCT_CD)                    ASSET_FRCT_CD, ');
      Sql.Add('         ''''                                    NEWUP');
      Sql.Add('    FROM GCFXASDT A, GCFXASTT B, CCDEPART C');
      Sql.Add('   WHERE');
      Sql.Add('         A.MGTNO = B.MGTNO');
      Sql.Add('     AND B.ASSET_OPER_DEPT *= C.DEPT_CD');
      Sql.Add('     AND ISNULL(A.DEAL_DTE, '' '') = '' ''');
      if (Length(ed_mgtno_f.Text) > 0) and (Length(ed_mgtno_t.Text) > 0) then
         Sql.Add('     AND A.MGTNO BETWEEN ''' + ed_mgtno_f.Text + ''' AND ''' + ed_mgtno_t.Text + '''');
      if (Length(ed_frct_f.Text) > 0) and (Length(ed_frct_t.Text) > 0) then
         Sql.Add('     AND B.ASSET_FRCT_CD BETWEEN ''' + ed_frct_f.Text + ''' AND ''' + ed_frct_t.Text + '''');
      if Length(edit3.Text) > 0 then
         Sql.Add('     AND B.ASSET_OPER_DEPT = ''' + edit3.Text + '''');
      if Length(cbo_acct_f.Text) > 0 then
         Sql.Add('     AND B.ACCT_CD = ''' + cbo_acct_f.Text + '''');
      Sql.Add('     AND B.ACCT_CD IN (SELECT ACCT_CD');
      Sql.Add('                             FROM GCFXMGDT');
      Sql.Add('                            WHERE COST_UNT = ''' + VarToStr(DBLCBoxCUFA.KeyValue) + ''')');
      Sql.Add(' GROUP BY A.MGTNO');
      //    Parameters.ParamByName('I_MGTNO_F').Value  := ed_mgtno_f.Text;
      //    Parameters.ParamByName('I_MGTNO_T').Value  := ed_mgtno_t.Text;
      //    Parameters.ParamByName('I_ASSET_FRCT_CD_F').Value  := ed_frct_f.Text;
      //    Parameters.ParamByName('I_ASSET_FRCT_CD_T').Value  := ed_frct_t.Text;
      //    Parameters.ParamByName('I_ASSET_OPER_DEPT').Value  := edit3.Text;
      //    Parameters.ParamByName('I_ACCT_CD_F').Value  := cbo_acct_f.Text;
      //    Parameters.ParamByName('I_COST_UNT').Value := DBLCBoxCUFA.KeyValue;
      Open;
   end;
   //  CDSet2.Active := True;
   Screen.Cursor := crDefault;
end;

procedure TGC7311S.bbt_ModifyClick(Sender : TObject);
var
   lQuery : TADOQuery;
   llRc : Integer;

begin
   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   //---------------------------------------------------------------------------
   try
      with CDSet2 do
      begin
         if State in [dsEdit] then
            Post;
         DisableControls;
         First;
         while not EOF do
         begin
            lQuery.Sql.Clear;
            // 추가일경우
            if FieldByName('NEWUP').AsString = 'E' then
            begin
               lQuery.sql.add('           	UPDATE 	GCFXASTT SET  ');
               lQuery.sql.add('           	       ASSET_FRCT_CD  = ''' + FieldByName('ASSET_FRCT_CD').AsString + '''');
               lQuery.sql.add('           	 WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
               //             MessageDlgTimer(FieldByName('ASSET_FRCT_CD').AsString);
               //             MessageDlgTimer(FieldByName('MGTNO').AsString);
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
         CDSet2.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet2.EnableControls;
   llRc := commit_work(lQuery);
   CDSet2.Close;
   CDSet2.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('저장이 성공적으로 이뤄졌습니다.!!', mtInformation, [mbOK], 0);
end;

procedure TGC7311S.DBGrid1KeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Return then
      SendMessage(dbgrid1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGC7311S.BtnExcelClick(Sender : TObject);
begin
   pc_AddTitle(CDSet2);
   pc_PutData(CDSet2);
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar('자산분류작업' + '.xls'), '', '', SW_SHOW);
end;

procedure TGC7311S.DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Back then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      Edit3.Text := '';
   end;
end;

procedure TGC7311S.DBLCBoxCUClick(Sender : TObject);
begin
   Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7311S.Edit3KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
   begin
      if TEdit(Sender) = Edit3 then
      begin
         DBLCBoxCU.KeyValue := Edit3.Text;
      end;
      PostMessage(TWinControl(Sender).Handle, WM_KeyDown, VK_Tab, VK_Tab);
   end;
end;

procedure TGC7311S.CDSET2AfterEdit(DataSet : TDataSet);
begin
   with CDSET2 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E';
   end;

end;

end.
