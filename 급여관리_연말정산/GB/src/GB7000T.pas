unit GB7000T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   Spin, ComCtrls, Mask, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH,
   Db, DBCtrls, DBGrids, ADODB, //sButtonControl, sCustomButton,
   AdvCombo,
   ColCombo, RzPanel, RzRadGrp;

type
   TGB7000S = class(TForm)
      Panel: TPanel;
      Panel1: TPanel;
      DS1: TDataSource;
      DBGridEH1: TDBGridEH;
      CDSet1: TADOQuery;
      CDSet1ITM_LAR_CD: TStringField;
      CDSet1ITM_SMA_CD: TStringField;
      CDSet1KOR_NM: TStringField;
      CDSet1ITM_NM: TStringField;
      CDSet1ITM_MN: TFloatField;
      CDSet1ITM_OLDMN: TFloatField;
      CDSet1EDIT_DT: TStringField;
      CDSet1EDIT_ID: TStringField;
      AQuery: TADOQuery;
      DataSource1: TDataSource;
      StatusBar1: TStatusBar;
      Memo1: TMemo;
      DBGrid1: TDBGrid;
      ADOQuery2: TADOQuery;
      dblcbx_Cd: TColumnComboBox;
    RzPanel3: TRzPanel;
    rg_SD_YN: TRzRadioGroup;
    RzPanel1: TRzPanel;
    rg_Sele_Cond: TRzRadioGroup;
    bbt_Query: TBitBtn;
    bbt_Exit: TBitBtn;
    bbt_Insert: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Print: TBitBtn;
    CDSet1USE_YN: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure DBGridEH1TitleClick(Column: TColumnEH);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure bbt_Query1Click(Sender: TObject);
      procedure bbt_Insert1Click(Sender: TObject);
      procedure bbt_Delete1Click(Sender: TObject);
      procedure CDSet1BeforePost(DataSet: TDataSet);
      procedure rg_Sele_CondClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure CDSet1BeforeEdit(DataSet: TDataSet);
      procedure bbt_Print1Click(Sender: TObject);
      procedure DS1DataChange(Sender: TObject; Field: TField);
      procedure CDSet1ITM_MNChange(Sender: TField);
      procedure rg_SD_YNClick(Sender: TObject);
      procedure CDSet1NewRecord(DataSet: TDataSet);
      procedure DBGridEH1ColExit(Sender: TObject);
      procedure dblcbx_CdCloseUp(Sender: TObject);
      procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure CDSet1AfterInsert(DataSet: TDataSet);
      procedure DS1StateChange(Sender: TObject);
      procedure DBGridEH1ColEnter(Sender: TObject);
      procedure DBGrid1ColEnter(Sender: TObject);
      procedure DBGrid1ColExit(Sender: TObject);
      procedure DBGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_Save1Click(Sender: TObject);
    procedure dblcbx_CdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_ExitClick(Sender: TObject);
   private
      { Private declarations }
      d_New_To_Old: double;
      s_SDCLS, iResult: string; {조회항목을 선택받는 변수}
      procedure PComboSetting_Routine;
   public
      { Public declarations }
   end;

var
   GB7000S: TGB7000S;

implementation

uses GBDMT, GASPLHT, mUtils, GB7000B, PCLASS2;

{$R *.DFM}

procedure TGB7000S.FormShow(Sender: TObject);
begin
   d_New_To_Old := 0;
   s_SDCLS := 'S'; {조회항목 코드를 'S'로}
   s_SDCLS := '';
   if Trim(s_SDCLS) <> '' then
      PComboSetting_Routine;
end;

procedure TGB7000S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes:
               begin
                  ShowMessage('저장 성공');
               end;
            mrCancel: CanClose := False;
         end;
end;

procedure TGB7000S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   {코드관리화면이므로 종료할 때마다 다시 읽어오는 것으로}
   GB7000S := nil;
   Action := caFree;
end;

procedure TGB7000S.bbt_Query1Click(Sender: TObject);
begin
   try
      GASPLHS := TGASPLHS.create(Application);
      GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
      GASPLHS.Show;
      GASPLHS.Refresh;
      memo1.text := '';
      with CDSet1 do
      begin
         Sql.BeginUpdate;
         Sql.Clear;
         Sql.Add(' SELECT A.ITM_LAR_CD           ITM_LAR_CD,                     ');
         Sql.Add('        A.ITM_SMA_CD           ITM_SMA_CD,                     ');
         Sql.Add('        B.KOR_NM               KOR_NM,                         ');
         Sql.Add('        A.ITM_NM               ITM_NM,                         ');
         Sql.Add('        ISNULL(A.ITM_MN,0)     ITM_MN,                         ');
         Sql.Add('        ISNULL(A.ITM_OLDMN,0)  ITM_OLDMN,                      ');
         Sql.Add('        A.USE_YN               USE_YN,                         ');
         Sql.Add('        A.EDIT_DT              EDIT_DT,                        ');
         Sql.Add('        A.EDIT_ID              EDIT_ID                         ');
         Sql.Add(' FROM GBPYNMMT A, GBCCODET B                                   ');
         Sql.Add(' WHERE RTRIM(B.LARGRP_CD)       = SUBSTRING(A.ITM_LAR_CD,1,1)  ');
         Sql.Add('   AND RTRIM(B.SMAGRP_CD)       = SUBSTRING(A.ITM_LAR_CD,2,1)  ');
         if rg_Sele_Cond.ItemIndex = 1 then
         begin
            Sql.Add(' AND A.ITM_LAR_CD   = ' + Quotedstr(Trim(dblcbx_Cd.ColumnItems[dblcbx_Cd.ItemIndex, 1])) + ' ');
         end;
         if Trim(s_SDCLS) <> '' then
            Sql.Add(' AND A.ITM_LAR_CD  LIKE ' + '''' + Trim(s_SDCLS) + ''' || ''%'' ');
         Sql.Add(' ORDER BY A.ITM_LAR_CD, A.ITM_SMA_CD   ');
         sql.EndUpdate;
         memo1.text := Sql.text;
         open;
      end;
      Screen.Cursor := 0;

      if CDSet1.RecordCount < 1 then
      begin
         ShowMessage('해당 자료가 없습니다');
      end
      else
      begin
         bbt_Print.Enabled := True;
         bbt_Delete.Enabled := True;
         bbt_Save.Enabled := True;
      end;
   finally
      GASPLHS.Hide;
      GASPLHS.Free;
   end;
end;

procedure TGB7000S.PComboSetting_Routine;
begin
   with AQuery do
   begin
      Sql.Clear;
      Sql.Add(' SELECT DISTINCT LARGRP_CD||SMAGRP_CD  CODE, KOR_NM   ');
      Sql.Add(' FROM GBCCODET ');
      Sql.Add(' WHERE LARGRP_CD = ' + '''' + Trim(s_SDCLS) + '''');
      open;
      if RecordCount > 0 then
      begin
         dblcbx_Cd.ComboItems.Clear;
         First;
         while not Eof do
         begin
            with dblcbx_Cd.ComboItems.Add do
            begin
               Strings.Add(FieldByName('KOR_NM').AsString);
               Strings.Add(FieldByName('CODE').AsString);
            end;
            Next;
         end;
      end;
   end;
   dblcbx_Cd.ItemIndex := -1;
   dblcbx_Cd.Text := '';
end;

procedure TGB7000S.rg_SD_YNClick(Sender: TObject);
begin
   s_SDCLS := '';
   if rg_SD_YN.ItemIndex = 1 then {'수당'을 선택하면}
   begin
      s_SDCLS := 'S'; {조회항목 코드를 'S'로}
   end
   else if rg_SD_YN.ItemIndex = 2 then {'공제'를 선택하면}
   begin
      s_SDCLS := 'T'; {조회항목 코드를 'T'로}
   end
   else if rg_SD_YN.ItemIndex = 3 then {'기타'를 선택하면}
   begin
      s_SDCLS := 'E'; {조회항목 코드를 'E'로}
   end
   else
   begin
      rg_Sele_Cond.ItemIndex := 0;
      rg_Sele_Cond.Visible := False;
      dblcbx_Cd.Visible := False;
   end;
   if rg_SD_YN.ItemIndex <> 0 then
      rg_Sele_CondClick(nil);

   if Trim(s_SDCLS) <> '' then
   begin
      PComboSetting_Routine;
      rg_Sele_Cond.Visible := True;
   end
   else
      rg_Sele_Cond.Visible := False;
end;

procedure TGB7000S.rg_Sele_CondClick(Sender: TObject);
begin
   if rg_Sele_Cond.ItemIndex = 1 then { '일부'를 선택하면}
   begin
      dblcbx_Cd.Visible := True;
      dblcbx_Cd.ItemIndex := 1;
   end
   else { '전체'를 선택하면}
      dblcbx_Cd.Visible := False;
end;

procedure TGB7000S.bbt_Insert1Click(Sender: TObject);
begin
   if dblcbx_Cd.Visible = False then
   begin
      ShowMessage('일부조회조건을 선택한 후 입력하십시오.');
      Exit;
   end;

   bbt_Delete.Enabled := True;
   bbt_Save.Enabled := True;

   CDSet1.Append;
   DBGridEH1.SelectedIndex := 1;
   DBGridEH1.SetFocus;
end;

procedure TGB7000S.bbt_Delete1Click(Sender: TObject);
begin
   if MessageDlg('정말 삭제하시겠습니까?', mtWarning, [mbYES, mbNO], 0) = mrYes then
   begin
      iResult := FAllTableFieldDeleteQuery_I(CDSet1, 'GBPYNMMT');
      if iResult = 'OK' then
         CDSet1.Delete;

      if CDSet1.RecordCount < 1 then
      begin
         bbt_Delete.Enabled := False;
         bbt_Print.Enabled := False;
      end
   end;
end;

procedure TGB7000S.CDSet1BeforePost(DataSet: TDataSet);
begin
   if (CDSet1ITM_LAR_CD.IsNull = True) or
      (CDSet1ITM_SMA_CD.IsNull = True) then
   begin
      ShowMessage('필수입력항목 입력 누락');
      DBGridEH1.SelectedIndex := 1;
      DBGridEH1.SetFocus;
      Abort;
   end;

   GBDMS.CDSet_Sysdate.Active := True;
   CDSet1.FieldByName('USE_YN').Value  := 'Y';
   CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
   CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
   GBDMS.CDSet_Sysdate.Active := False;
   if CDSet1.State in [dsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1, 'GBPYNMMT')
   else if CDSet1.State in [dsEdit] then
      iResult := FAllTableFieldUpDateQuery_I(CDSet1, 'GBPYNMMT');
   if iResult <> 'OK' then
      CDSet1.Cancel;
end;

procedure TGB7000S.DBGridEH1TitleClick(Column: TColumnEH);
begin
   {calculated 또는 Lookup된 column은 정렬이 안된다.}
   if not (Column.Field.Calculated or Column.Field.Lookup) then
   begin
      CDSet1.IndexName := Column.Field.FieldName;
      DBGridEH1.ShowHint := False;
   end
   else
   begin
      DBGridEH1.ShowHint := True;
      DBGridEH1.Hint := '정렬이 안됩니다.';
   end;
end;

procedure TGB7000S.CDSet1BeforeEdit(DataSet: TDataSet);
begin
   d_New_To_Old := CDSet1ITM_MN.Value;
end;

procedure TGB7000S.CDSet1ITM_MNChange(Sender: TField);
begin
   { 급여항목금액-new }
   CDSet1ITM_OLDMN.ReadOnly := False;
   CDSet1ITM_OLDMN.Value := d_New_To_Old;
   CDSet1ITM_OLDMN.ReadOnly := True;
end;

procedure TGB7000S.DBGridEH1ColExit(Sender: TObject);
begin
   {if 로 체크하여 보여주어야 함}
   if (DBGridEH1.SelectedIndex = 1) and
      (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      CDSet1KOR_NM.ReadOnly := False;
      CDSet1KOR_NM.Value := dblcbx_Cd.Text;
      CDSet1KOR_NM.ReadOnly := True;
   end;
end;

procedure TGB7000S.bbt_Print1Click(Sender: TObject);
var
   s_CodeNm: string;
begin
   Screen.Cursor := crSQLWait;
   GB7000R := TGB7000R.Create(Application);
   GB7000R.QuickRep1.PreviewInitialState := wsMaximized;

   Screen.Cursor := crArrow;

   if rg_Sele_Cond.ItemIndex = 0 then
      s_CodeNm := '전체'
   else
      s_CodeNm := dblcbx_Cd.Text;

   GB7000R.qrlb_CodeNm.Caption := s_CodeNm;

   GB7000R.QuickRep1.Preview;
   GB7000R.Close;
end;

procedure TGB7000S.DS1DataChange(Sender: TObject; Field: TField);
begin
   //  DS1.Edit;
     //d_New_To_Old := CDSet1ITM_MN.Value;
end;

procedure TGB7000S.CDSet1NewRecord(DataSet: TDataSet);
begin
   d_New_To_Old := 0; {값을 초기화 해야 이전 금액이 들어가지 않음}

   if dblcbx_Cd.Text = '' then
   begin
      DBGridEH1.SelectedIndex := 0;
   end
   else
   begin
      CDSet1ITM_LAR_CD.Value := Quotedstr(Trim(dblcbx_Cd.ColumnItems[dblcbx_Cd.ItemIndex, 1]));
      DBGridEH1.SelectedIndex := 1;
   end;
end;

procedure TGB7000S.dblcbx_CdCloseUp(Sender: TObject);
begin
   bbt_Query1Click(Sender);
end;

procedure TGB7000S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB7000S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB7000S.CDSet1AfterInsert(DataSet: TDataSet);
begin
   CDSet1.FieldByName('ITM_LAR_CD').AsString := Trim(dblcbx_Cd.ColumnItems[dblcbx_Cd.ItemIndex, 1]);
end;

procedure TGB7000S.DS1StateChange(Sender: TObject);
begin
   if CDSet1.State in [DsEdit, DsInsert] then
   begin
      CDSet1EDIT_DT.ReadOnly := False;
      CDSet1EDIT_ID.ReadOnly := False;
   end
   else
   begin
      CDSet1EDIT_DT.ReadOnly := True;
      CDSet1EDIT_ID.ReadOnly := True;
   end;
end;

procedure TGB7000S.DBGridEH1ColEnter(Sender: TObject);
begin
   if DBGridEH1.SelectedIndex = 4 then
      d_New_To_Old := CDSet1ITM_MN.Value;
end;

procedure TGB7000S.DBGrid1ColEnter(Sender: TObject);
begin
   if DBGrid1.SelectedIndex = 4 then
      d_New_To_Old := CDSet1ITM_MN.Value;
end;

procedure TGB7000S.DBGrid1ColExit(Sender: TObject);
begin
   {if 로 체크하여 보여주어야 함}
   if (DBGrid1.SelectedIndex = 1) and
      (CDSet1.State in [dsInsert, dsEdit]) then
   begin
      CDSet1KOR_NM.ReadOnly := False;
      CDSet1KOR_NM.Value := dblcbx_Cd.Text;
      CDSet1KOR_NM.ReadOnly := True;
   end;

end;

procedure TGB7000S.DBGrid1KeyPress(Sender: TObject; var Key: Char);
begin
   if Key = #13 then
      SendMessage(DBGrid1.Handle, WM_KEYDOWN, VK_TAB, 0);
end;

procedure TGB7000S.bbt_Save1Click(Sender: TObject);
begin
   case MessageDlg('현재 내용을 저장하시겠습니까?', mtConfirmation,
      [mbYes, mbNo], 0) of
      mrYes:
         begin
            CDSet1.Post;
         end;
      mrNo: CDSet1.Cancel;
   end;
end;

procedure TGB7000S.dblcbx_CdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
  begin
    dblcbx_cd.ItemIndex := -1;
    dblcbx_cd.Text := '';
  end;
end;

procedure TGB7000S.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

end.

