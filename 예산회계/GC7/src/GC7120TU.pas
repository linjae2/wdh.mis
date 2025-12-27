//==============================================================================
// 시스템  명 : 일반관리-고정자산관리 (GC7120SU - 자산이동등록(사용부서용))
// 작  성  일 : 2004.04.01
// 작  성  자 : 박찬희
// 수  정  일 :
// 수  정  자 :
// 수정  내용 :
//==============================================================================

unit GC7120TU;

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
   StdCtrls,
   ExtCtrls,
   Buttons,
   Grids,
   DBGridEH,
   ComCtrls,
   Mask,
   DBCtrls,
   Db,
   Variants,
   DBGrids,
   ShellAPI,
   ADODB;

type
   TGC7120SU = class(TForm)
      Panel1 : TPanel;
      Panel2 : TPanel;
      Panel3 : TPanel;
      Label13 : TLabel;
      Edit3 : TEdit;
      DBLCBoxCU : TDBLookupComboBox;
      BitBtnSel : TBitBtn;
      DBGrid1 : TDBGrid;
      DS_1 : TDataSource;
      BitBtnEnd : TBitBtn;
      BitBtnSav : TBitBtn;
      BB_Print : TBitBtn;
      BB_Excel : TBitBtn;
      CDSET_1 : TADOQuery;
      CDSET_1MGTNO : TStringField;
      CDSET_1MODEL_NM : TStringField;
      CDSET_1SZ : TStringField;
      CDSET_1ACQ_DTE : TStringField;
      CDSET_1ACQ_PRC : TFloatField;
      CDSET_1ACCT_CD : TStringField;
      CDSET_1ENDUYR : TIntegerField;
      CDSET_1NEW_DEPT_CD : TStringField;
      CDSET_1lu_newdeptnm : TStringField;
      CDSET_1BLDG : TStringField;
      CDSET_1lu_newbldg : TStringField;
      CDSET_1FLOOR : TStringField;
      CDSET_1PART : TStringField;
      CDSET_1ROOM : TStringField;
      CDSET_1POS : TStringField;
      CDSET_1UPDT_DTE : TStringField;
      CDSET_1UPDTPS : TStringField;
      Memo1 : TMemo;
      CDSET_1NEWUP : TStringField;
      procedure BitBtnEndClick(Sender : TObject);
      procedure FormShow(Sender : TObject);
      procedure BitBtnSavClick(Sender : TObject);
      procedure DBGrid1DrawColumnCell(Sender : TObject; const Rect : TRect;
         DataCol : Integer; Column : TColumn; State : TGridDrawState);
      procedure BitBtnSelClick(Sender : TObject);
      procedure DBLCBoxCUClick(Sender : TObject);
      procedure DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
         Shift : TShiftState);
      procedure FormClose(Sender : TObject; var Action : TCloseAction);
      procedure Edit3Exit(Sender : TObject);
      procedure DBGrid1TitleClick(Column : TColumn);
      procedure BB_PrintClick(Sender : TObject);
      procedure DBLCBoxCUKeyPress(Sender : TObject; var Key : Char);
      procedure BB_ExcelClick(Sender : TObject);
      procedure Edit3KeyPress(Sender : TObject; var Key : Char);
      procedure DBGrid1KeyPress(Sender : TObject; var Key : Char);
      procedure CDSET_1AfterEdit(DataSet : TDataSet);
   private
      { Private declarations }
      procedure pc_Cdset_pro(cdSet : TADOQuery; st_gb : Integer);
   public
      { Public declarations }
   end;

var
   GC7120SU : TGC7120SU;

implementation

uses GC7DMT,
   mUtils,
   GC7120TU1,
   GCCommon;                                      //ccc111p1,

{$R *.DFM}
//------------------------------------------------------------------------------

procedure TGC7120SU.pc_Cdset_pro(cdSet : TADOQuery; st_gb : Integer);
begin
   with cdSet do
   begin
      Sql.clear;
      Sql.Add(' SELECT                                       ');
      Sql.Add('        A.MGTNO       MGTNO,                  ');
      Sql.Add('        C.MODEL_NM    MODEL_NM,               ');
      Sql.Add('        C.SZ          SZ,                     ');
      Sql.Add('        C.ACQ_DTE     ACQ_DTE,                ');
      Sql.Add('        A.ACQ_PRC     ACQ_PRC,                ');
      Sql.Add('        C.ACCT_CD     ACCT_CD,                ');
      Sql.Add('        B.ENDUYR      ENDUYR,                 ');
      Sql.Add('        D.NEW_DEPT_CD NEW_DEPT_CD,            ');
      Sql.Add('        B.BLDG        BLDG,                   ');
      Sql.Add('        B.FLOOR       FLOOR,                  ');
      Sql.Add('        B.PART        PART,                   ');
      Sql.Add('        B.ROOM        ROOM,                   ');
      Sql.Add('        B.POS         POS,                    ');
      Sql.Add('        B.UPDT_DTE    UPDT_DTE,               ');
      Sql.Add('        B.UPDTPS      UPDTPS,                 ');
      Sql.Add('        ''Q''         NEWUP                   ');
      Sql.Add('   FROM                                       ');
      Sql.Add('        (SELECT                               ');
      Sql.Add('           AA.MGTNO                MGTNO,     ');
      Sql.Add('           SUM(ISNULL(BB.ACQ_PRC, 0)) ACQ_PRC ');
      Sql.Add('         FROM GCFXASTT AA, GCFXASDT BB        ');
      Sql.Add('         WHERE AA.MGTNO = BB.MGTNO            ');
      Sql.Add('           AND CASE ISNULL(BB.DEAL_DTE, '' '') WHEN '' '' THEN  CONVERT(VARCHAR(8), ');
      Sql.Add('                    DATEADD(DD, 1, CONVERT(DATETIME,  CONVERT(VARCHAR(08), GETDATE(), 112), 112)), 112) ');
      Sql.Add('            ELSE  BB.DEAL_DTE END > CONVERT(VARCHAR(08), GETDATE(), 112) ');
      Sql.Add('           AND AA.ASSET_USE_DEPT = ''' + Edit3.Text + '''                                ');
      Sql.Add('         GROUP BY AA.MGTNO   ');
      Sql.Add('        ) A,                 ');
      Sql.Add('        GCFXASTT B,          ');
      Sql.Add('        GCFXASDT C,          ');
      Sql.Add('        (SELECT              ');
      Sql.Add('           MGTNO,            ');
      Sql.Add('           NEW_DEPT_CD       ');
      Sql.Add('         FROM GCFXMVDT       ');
      Sql.Add('         WHERE OCHK_YN = ''N'' ');
      Sql.Add('        ) D                  ');
      Sql.Add(' WHERE A.MGTNO = B.MGTNO     ');
      Sql.Add('   AND B.MGTNO = C.MGTNO     ');
      Sql.Add('   AND C.SEQNO = 1           ');
      Sql.Add('   AND A.MGTNO *= D.MGTNO    ');
      if st_gb = 1 then
         Sql.Add(' ORDER BY A.MGTNO  ')
      else
         Sql.Add(' ORDER BY C.ACCT_CD, A.MGTNO  ');
      //     MEMO1.Visible := True;
      MEMO1.Text := SQL.Text;
      open;
   end;
end;

procedure TGC7120SU.BitBtnEndClick(Sender : TObject);
begin
   Close;
end;

procedure TGC7120SU.FormShow(Sender : TObject);
begin
   GC7DMS.pc_CDSetCU_pro;                         // 부서코드
   GC7DMS.pc_CDSetRoom_pro;
   Edit3.Text := gUserDept;
   DBLCBoxCU.KeyValue := gUserDept;
   Edit3.Text := gUserDept;
   if gUserId = '36054' then
   begin
      Edit3.ReadOnly := False;
      DBLCBoxCU.ReadOnly := False;
      DBLCBoxCU.Enabled := True;
   end;
   Edit3.ReadOnly := False;

end;

procedure TGC7120SU.BitBtnSavClick(Sender : TObject);
var
   lQuery, lQuery1, lQuery2 : TADOQuery;
   llRc, iPrscnt : Integer;
begin
   if not (CDSet_1.Active) then
      Exit;
   if CDSet_1.Recordcount = 0 then
      Exit;
   if CDSet_1.State in [dsEdit, dsInsert] then
      CDSet_1.Post;

   Screen.Cursor := crHourGlass;
   lQuery := TADOQuery.Create(Application);
   lQuery.Connection := GC7DMS.ADOConnection1;
   llRc := begin_work(lQuery);
   CDSet_1.DisableControls;
   try
      with CDSet_1 do
      begin
         First;
         while not Eof do
         begin
            if FieldByName('NEWUP').AsString = 'E' then
            begin
               lQuery.Sql.Clear;
               lQuery.sql.add(' UPDATE 	GCFXASTT               ');
               lQuery.sql.add(' SET                             ');
               lQuery.sql.add('   BLDG	     = rtrim(''' + FieldByName('BLDG').AsString + '''), ');
               lQuery.sql.add('   FLOOR	    = rtrim(''' + FieldByName('FLOOR').AsString + '''), ');
               lQuery.sql.add('   PART      = rtrim(''' + FieldByName('PART').AsString + '''), ');
               lQuery.sql.add('   ROOM      = rtrim(''' + FieldByName('ROOM').AsString + '''), ');
               lQuery.sql.add('   POS	     = rtrim(''' + FieldByName('POS').AsString + '''), ');
               lQuery.sql.add('   UPDT_DTE  = ''' + FormatDateTime('yyyymmdd', Date) + ''',');
               lQuery.sql.add('   UPDTPS    = ''' + gUserId + '''');
               lQuery.sql.add(' WHERE MGTNO = ''' + FieldByName('MGTNO').AsString + '''');
               MEMO1.Text := lQuery.sql.Text;
               lQuery.ExecSQL;
               //             MessageDlgTimer( FieldByName('NEW_DEPT_CD').AsString);
               if FieldByName('NEW_DEPT_CD').AsString <> '' then
               begin
                  lQuery.Sql.Clear;
                  lQuery.sql.add(' SELECT         ');
                  lQuery.sql.add('        MGTNO    ');
                  lQuery.sql.add('   FROM GCFXMVDT   ');
                  lQuery.sql.add('  WHERE MGTNO  = ''' + FieldByName('MGTNO').AsString + '''');
                  lQuery.sql.add('    AND MV_DTE = ''' + FormatDateTime('yyyymmdd', Date) + '''');
                  lQuery.sql.add('    AND REGDTE = ''' + FormatDateTime('yyyymmdd', Date) + '''');
                  //                lQuery.sql.add('    AND OCHK_YN = ''N''       ');
                  lQuery.Open;
                  if lQuery.RecordCount > 0 then
                  begin
                     lQuery.Sql.Clear;
                     lQuery.sql.add(' UPDATE GCFXMVDT ');
                     lQuery.sql.add('    SET           ');
                     lQuery.sql.add('        MV_DTE      = rtrim(''' + FormatDateTime('yyyymmdd', Date) + '''),');
                     lQuery.sql.add('        OLD_DEPT_CD = rtrim(''' + Edit3.Text + '''), ');
                     lQuery.sql.add('        NEW_DEPT_CD = rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), ');
                     lQuery.sql.add('        OCHK_YN     = ''N'', ');
                     lQuery.sql.add('        UPDT_DTE    = ''' + FormatDateTime('yyyymmdd', Date) + ''',');
                     lQuery.sql.add('        UPDTPS      = ''' + gUserId + '''');
                     lQuery.sql.add('  WHERE MGTNO   = ''' + FieldByName('MGTNO').AsString + '''');
                     lQuery.sql.add('    AND MV_DTE = ''' + FormatDateTime('yyyymmdd', Date) + '''');
                     lQuery.sql.add('    AND REGDTE = ''' + FormatDateTime('yyyymmdd', Date) + '''');
                     lQuery.ExecSQL;
                  end
                  else
                  begin
                     lQuery.Sql.Clear;
                     lQuery.sql.add(' INSERT INTO GCFXMVDT  ');
                     lQuery.sql.add('   (       MGTNO,      ');
                     lQuery.sql.add('           MV_DTE,     ');
                     lQuery.sql.add('           REGDTE,     ');
                     lQuery.sql.add('           REG_USR,      ');
                     lQuery.sql.add('           OLD_DEPT_CD,   ');
                     lQuery.sql.add('           NEW_DEPT_CD,   ');
                     lQuery.sql.add('           OCHK_YN)       ');
                     lQuery.sql.add('   VALUES(   ');
                     lQuery.sql.add('         rtrim(''' + FieldByName('MGTNO').AsString + '''),');
                     lQuery.sql.add('  		     rtrim(''' + FormatDateTime('yyyymmdd', Date) + '''),');
                     lQuery.sql.add('  		     rtrim(''' + FormatDateTime('yyyymmdd', Date) + '''),');
                     lQuery.sql.add('  		     ''' + gUserId + ''',');
                     lQuery.sql.add('  		     ''' + Edit3.Text + ''', ');
                     lQuery.sql.add('  		     rtrim(''' + FieldByName('NEW_DEPT_CD').AsString + '''), ');
                     lQuery.sql.add('  		     ''N'') ');
                     lQuery.ExecSQL;
                  end;
               end;
            end;
            next;
         end;
      end;
   except
      on E : Exception do
      begin
         llRc := rollback_work(lQuery);
         MessageDlgTimer('저장중 에러가 발생했습니다.!!' + #13#10 + E.Message);
         lQuery.Destroy;
         CDSet_1.EnableControls;
         Screen.Cursor := crDefault;
         Exit;
      end;
   end;
   CDSet_1.EnableControls;
   llRc := commit_work(lQuery);
   CDSet_1.Close;
   CDSet_1.Open;
   lQuery.Destroy;
   Screen.Cursor := crDefault;
   MessageDlg('자료가 저장되었습니다.!!', mtInformation, [mbOK], 0);

end;

procedure TGC7120SU.DBGrid1DrawColumnCell(Sender : TObject;
   const Rect : TRect; DataCol : Integer; Column : TColumn;
   State : TGridDrawState);
begin
   if Column.ReadOnly then
      Column.Color := $00E8E8E8;
end;

procedure TGC7120SU.BitBtnSelClick(Sender : TObject);
begin
   Screen.Cursor := crHourGlass;
   Application.ProcessMessages;

   // 해당하는 사용부서의 모든 자산관리번호를 보여준다.
   pc_Cdset_pro(CDSet_1, 1);
   Screen.Cursor := crDefault;
end;

procedure TGC7120SU.DBLCBoxCUClick(Sender : TObject);
begin
   Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7120SU.DBLCBoxCUKeyDown(Sender : TObject; var Key : Word;
   Shift : TShiftState);
begin
   if Key = VK_Back then
   begin
      TDBLookupComboBox(Sender).KeyValue := '';
      Edit3.Text := '';
   end;
end;

procedure TGC7120SU.FormClose(Sender : TObject; var Action : TCloseAction);
begin
   //MDI폼에서 Minimize가 아닌 Close를 하게 한다.
   Action := CaFree;
end;

procedure TGC7120SU.Edit3Exit(Sender : TObject);
begin
   //  CDSet6.CloneCursor(GCCmnDMS.CDSetCU, False);
   //  CDSet6.IndexFieldNames := 'DEPT_CD';
   //  CDSet6.FindNearest([Edit3.Text]);
   //  Edit3.Text := CDSet6.FieldByName('DEPT_CD').Value;
   DBLCBoxCU.KeyValue := Edit3.Text;
end;

procedure TGC7120SU.DBGrid1TitleClick(Column : TColumn);
begin
   //  if Column.Index < 8 then
   //    CDSET_1.IndexFieldNames := Column.FieldName + ';MGTNO';
end;

procedure TGC7120SU.BB_PrintClick(Sender : TObject);
begin
   if CDSet_1.Active = False then
      exit;

   if CDSet_1.RecordCount = 0 then
   begin
      MessageDlgTimer('자료가 없습니다.');
      exit;
   end;

   Screen.Cursor := crHourGlass;
   GC7120SU1 := TGC7120SU1.Create(Application);
   pc_Cdset_pro(GC7120SU1.CDS, 2);
   GC7120SU1.QRLabel2.Caption := '사용부서 : ' + Edit3.Text + ' ' + DBLCBoxCU.Text;
   Screen.Cursor := crDefault;
   GC7120SU1.QuickRep1.Preview;

   GC7120SU1.Close;
end;

procedure TGC7120SU.DBLCBoxCUKeyPress(Sender : TObject; var Key : Char);
begin
   if key = #13 then
      Edit3.Text := DBLCBoxCU.KeyValue;
end;

procedure TGC7120SU.BB_ExcelClick(Sender : TObject);
var
   s, sz : string;
   sl : tStringList;
   i : integer;
begin
   if (not CDSet_1.Active) or (CDSet_1.RecordCount < 1) then
      Exit;

   Screen.Cursor := crHourGlass;

   s := '';
   sl := tStringList.Create;
   sl.Add('관리번호' + #9 + '물품명' + #9 + '규격' + #9 + '취득일자' + #9 +
      '취득금액' + #9 + '계정' + #9 + '내용년수' + #9 + '건물' + #9 +
      '층' + #9 + 'PART' + #9 + 'ROOM' + #9 + '재물위치');

   //  CDSet_1.IndexFieldNames := 'ACCT_CD;MGTNO';

   CDSET_1.First;

   for i := 0 to (CDSet_1.RecordCount - 1) do
   begin
      if Pos('"', CDSet_1.FieldByName('SZ').AsString) = 0 then
         sz := '="' + CDSet_1.FieldByName('SZ').AsString + '"'
      else
         sz := CDSet_1.FieldByName('SZ').AsString;

      s := '="' + CDSet_1.FieldByName('MGTNO').AsString + '"' + #9
         + CDSet_1.FieldByName('MODEL_NM').AsString + #9
         + sz + #9
         + CDSet_1.FieldByName('ACQ_DTE').AsString + #9
         + CDSet_1.FieldByName('ACQ_PRC').AsString + #9
         + CDSet_1.FieldByName('ACCT_CD').AsString + #9
         + CDSet_1.FieldByName('ENDUYR').AsString + #9
         + CDSet_1.FieldByName('BLDG').AsString + #9
         + CDSet_1.FieldByName('FLOOR').AsString + #9
         + CDSet_1.FieldByName('PART').AsString + #9
         + CDSet_1.FieldByName('ROOM').AsString + #9
         + CDSet_1.FieldByName('POS').AsString;
      sl.Add(s);
      CDSet_1.Next;
   end;

   sl.SaveToFile('고정자산목록.xls');

   Screen.Cursor := crDefault;

   MessageDlg('엑셀파일로 저장하였습니다!', mtInformation, [mbOK], 0);

   sl.Free;

   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      shellExecute(handle, PChar('OPEN'), PCHAR('고정자산목록.xls'), '', '',
         SW_SHOW);
end;

procedure TGC7120SU.Edit3KeyPress(Sender : TObject; var Key : Char);
begin
   if key = #13 then
      Edit3Exit(Edit3);
end;

procedure TGC7120SU.DBGrid1KeyPress(Sender : TObject; var Key : Char);
begin
   if Key = #13 then
      PostMessage(DBGrid1.Handle, WM_KEYDOWN, VK_Tab, 0);
end;

procedure TGC7120SU.CDSET_1AfterEdit(DataSet : TDataSet);
begin
   with CDSET_1 do
   begin
      if FieldByName('NEWUP').AsString <> 'I' then
         FieldByName('NEWUP').AsString := 'E';
   end;

end;

end.
