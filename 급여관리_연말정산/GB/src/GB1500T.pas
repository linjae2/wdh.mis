unit GB1500T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons,
  ExtCtrls, Grids, DBGridEH,  Db, DBClient, DBGrids, Variants,
  DBSumLst, DBCtrls,  ADODB;

type
  TGB1500S = class(TForm)
    bbt_Insert: TBitBtn;
    bbt_Delete: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    Svdlg_File: TSaveDialog;
    spbt_SaveFile: TSpeedButton;
    Label12: TLabel;
    ed_SaveFile: TEdit;
    rg_Find_Condition: TRadioGroup;
    gbx_Nm: TGroupBox;
    Label1: TLabel;
    ed_Nm: TEdit;
    gbx_Id: TGroupBox;
    lb_Id: TLabel;
    ed_Id: TEdit;
    bbt_Exit: TBitBtn;
    bbt_Save: TBitBtn;
    Label11: TLabel;
    Label2: TLabel;
    DS_Tot: TDataSource;
    dbed_Tot_C_Mony: TDBEdit;
    dbed_Tot_Ret_Pmony: TDBEdit;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1RET_PNO: TStringField;
    CDSet1AVG_PAY: TFloatField;
    CDSet1C_MONY: TFloatField;
    CDSet1RET_PMONY: TFloatField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1SKIP_CLS: TStringField;
    CDSet1PROC_DT: TStringField;
    CDSet1Lu_Bnk_Nm: TStringField;
    CDSet1RET_CP: TStringField;
    CDSet2: TADOQuery;
    CDSet_Tot: TADOQuery;
    CDSet_TotTOT_C_MONY: TFloatField;
    CDSet_TotTOT_RET_PMONY: TFloatField;
    Memo1: TMemo;
    RadioGroup1: TRadioGroup;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure ed_NmKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure rg_Find_ConditionClick(Sender: TObject);
    procedure CDSet1IDChange(Sender: TField);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    iResult : String;
  public
    { Public declarations }
  end;

var
  GB1500S: TGB1500S;

implementation

uses GBDMT, mUtils, GASPLHT, PCLASS2;

{$R *.DFM}

procedure TGB1500S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    Post;
                end;
        mrCancel : Cancel;
    end;
     if GBDMS.CDSet_Bank1.Active = True then GBDMS.CDSet_Bank1.Active := False;
     if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

procedure TGB1500S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1500S := nil;
  Action := caFree;
end;

procedure TGB1500S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1500S.Close;
end;

procedure TGB1500S.rg_Find_ConditionClick(Sender: TObject);
begin
  case rg_Find_Condition.ItemIndex of
    0 : begin {전체선택}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := False;
        end;
    1 : begin {개인번호}
          gbx_Id.Visible   := True ;
          ed_Id.SetFocus;
          ed_Id.SelectAll;
          gbx_Nm.Visible   := False;
        end;
    2 : begin {성명}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := True;
          ed_Nm.SetFocus;
          ed_Nm.SelectAll;
        end;
  end;
end;

procedure TGB1500S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB1500S.bbt_QueryClick(Sender: TObject);
var
  s_Id, s_Nm : String;
begin
     if (rg_Find_Condition.ItemIndex = 1) and
        (Length(ed_Id.Text) < 5) then
     begin
          ShowMessage('개인번호를 정확히 입력하십시요!');
          ed_ID.SelectAll;
          ed_ID.SetFocus;
          exit;
     end;

     if (rg_Find_Condition.ItemIndex = 2) and (Length(ed_NM.Text) = 0) then
     begin
          ShowMessage('성명을 입력하십시요!');
          ed_NM.SelectAll;
          ed_NM.SetFocus;
          exit;
     end;


     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBRETNPT1500                                |
//#|      Description     : 퇴직연금테이블을 급여기본정보테이블과               |
//#|                        JOIN하여  조회한다.    (GB1500T에서 필요함)         |
//#|      Relational Table: GBRETNPT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('  SELECT  A.*,                                                   ');
               Sql.Add('          /* 성명           */   B.NM              NM         ,  ');
               Sql.Add('          /* 주민번호       */   B.SSN             SSN        ,  ');
               Sql.Add('          /* 소속           */   B.COST_UNT_CD     COST_UNT_CD,  ');
               Sql.Add('          /* 직종구분       */   B.JOBTYPE_CD      JOBTYPE_CD    ');
               Sql.Add('    FROM  GBRETNPT A,  GBSALBCT B                                ');
               Sql.Add('   WHERE  1   =   1                                              ');
               Sql.Add('     AND  A.ID = B.ID                                            ');
               if rg_Find_Condition.ItemIndex = 1 then
               Sql.Add('     AND  B.ID  =     ISNULL(' + '''' + Trim(Ed_id.Text) + ''', B.ID)  ');
               if rg_Find_Condition.ItemIndex = 2 then
               Sql.Add('     AND  B.NM  LIKE  ISNULL(' + '''' + Trim(Ed_nm.Text) + ''', B.NM)||''%'' ');
               if  RadioGroup1.ItemIndex = 1 then
                Sql.Add('     AND  A.SKIP_CLS = ''Y'' ')
               else if RadioGroup1.ItemIndex = 2 then
                Sql.Add('     AND  A.SKIP_CLS <> ''Y''  OR A.SKIP_CLS IS NULL ');
               Memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;

//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBRETNPT1500                                |
//#|      Description     : 퇴직연금 테이블에서 건수, 추계액, 연금가입금액을    |
//#|                        조회한다.     (GB1500T에서 필요함- 합계금 )         |
//#|                            ★합계금을 구할 때 정산구분이 'Y'이면 제외함 ★ |
//#|      Relational Table: GBRETNPT                                            |
//#+----------------------------------------------------------------------------+
          with CDSet_Tot do
          begin
               Sql.Clear;
               //Sql.Add('     SELECT SUM( CASE A.SKIP_CLS WHEN ''Y'' THEN 0 ELSE 1 END )  ACOUNT,      ');
               //Sql.Add('            SUM( (CASE A.SKIP_CLS WHEN ''Y'' THEN 0 ELSE 1 END) * A.C_MONY )    TOT_C_MONY,  ');
               //Sql.Add('            SUM( (CASE A.SKIP_CLS WHEN ''Y'' THEN 0 ELSE 1 END) * A.RET_PMONY ) TOT_RET_PMONY ');
               Sql.Add('     SELECT SUM( A.C_MONY )    TOT_C_MONY,  ');
               Sql.Add('            SUM( A.RET_PMONY ) TOT_RET_PMONY ');
               Sql.Add('       FROM GBRETNPT A, GBSALBCT B                                                 ');
               Sql.Add('     WHERE  1   =  1                                                               ');
               if rg_Find_Condition.ItemIndex = 1 then
               Sql.Add('     AND  B.ID  =     ISNULL(' + '''' + Trim(Ed_id.Text) + ''', B.ID)  ');
               if rg_Find_Condition.ItemIndex = 2 then
               Sql.Add('     AND  B.NM  LIKE  ISNULL(' + '''' + Trim(Ed_nm.Text) + ''', B.NM)||''%'' ');
               Sql.Add('     AND  A.ID  =  B.ID                                                      ');
               if  RadioGroup1.ItemIndex = 1 then
                Sql.Add('     AND  A.SKIP_CLS = ''Y'' ')
               else if RadioGroup1.ItemIndex = 2 then
                Sql.Add('     AND  ((A.SKIP_CLS <> ''Y'')  OR (A.SKIP_CLS IS NULL)) ');
               Memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
          if CDSet1.RecordCount < 1 then
               ShowMessage('해당 자료가 없습니다')
          else
          begin
               bbt_Delete.Enabled := True;
               bbt_Save.Enabled := True;
          end;
     Finally
               GASPLHS.Hide;
               GASPLHS.Free;
     end;
end;

procedure TGB1500S.bbt_InsertClick(Sender: TObject);
begin
  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGridEH1.FrozenCols := 0;
  DBGridEH1.SelectedField := CDSet1ID ;
  DBGridEH1.SetFocus;
end;

procedure TGB1500S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
     iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBRETNPT');
     if iResult = 'OK' then CDSet1.Delete;

    if CDSet1.RecordCount < 1 then
    begin
      bbt_Delete.Enabled := False;
      bbt_Save.Enabled := False;
    end
  end;
end;

procedure TGB1500S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                  IF CDSet1.State in [DsEdit,DsInsert] then
                  CDSet1.Post;
              end;
    mrNo : CDSet1.Cancel;
  end;
  //DBGridEH1.FrozenCols := 2;
end;

procedure TGB1500S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  if not Column.Field.Calculated then
  begin
    DBGridEH1.ShowHint := False;
    if not Column.Field.Lookup then
      CDSet1.IndexName := Column.Field.FieldName
    else {LookUp filed일 경우 key-field를 가지고 정렬한다.}
      CDSet1.IndexName := Column.Field.KeyFields;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB1500S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGB1500S.spbt_SaveFileClick(Sender: TObject);
var
  i_col, i_row : integer;
  outfile : TextFile;
  s_writeln, s_FileName : String;
begin
  if not CDSet1.Active then
  begin
    MessageDlg('조회 후 저장할 수 있습니다.',mtWarning,[mbOK],0);
    Exit;
  end;

  Try
       GASPLHS := TGASPLHS.create(Application);
       GASPLHS.Lbl_Message.Caption := '자료 저장 중입니다...';
       GASPLHS.Show;
       GASPLHS.Refresh;

       Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
       Svdlg_File.Filter := 'Text files (*.txt)|*.txt';
       Svdlg_File.FilterIndex := 1;

       if Svdlg_File.Execute then
       begin
         if (pos('.txt', Svdlg_File.FileName ) > 0 ) or
            (pos('.TXT', Svdlg_File.FileName ) > 0 ) then
         begin
           s_FileName := Svdlg_File.FileName;
         end
         else
         begin
           s_FileName := Svdlg_File.FileName+'.TXT';
         end;

         ed_SaveFile.Text := s_FileName ;
         AssignFile( outfile, s_FileName );
         rewrite(outfile);

         {DBGridEH1의 타이틀을 저장주기 위해}
         for i_col := 1 to DBGridEH1.Columns.Count do
         begin
           s_writeln := s_writeln +
                        DBGridEH1.Columns.Items[i_col-1].Title.Caption+ ';';
                             {각 title들의 구분자는 세미콜론이다.}
         end;
         writeln(outfile, s_writeln );

         {ClientDataSet의 첫번째 Row로 이동}
         CDSet1.First;
         for i_row := 1 to CDSet1.RecordCount  do
         begin
           s_writeln := ''; {행 내용의 초기화}
           for i_col := 1 to DBGridEH1.Columns.Count do
           begin
             s_writeln := s_writeln +
                          DBGridEH1.Fields[i_col-1].AsString + ';';
                             {각 field들의 구분자는 세미콜론이다.}
           end;
           writeln(outfile, s_writeln );
           {ClientDataSet의 Row를 증가}
           CDSet1.Next;
         end;
         CloseFile(outfile);

         {작업 중 패널과 animate 실행을 종료시키는 프로시져 실행 - mUtils.pas 참조}
         MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
         CDSet1.First;
       end;
  Finally
          GASPLHS.Hide;
          GASPLHS.Free;
  end;
end;

procedure TGB1500S.CDSet1IDChange(Sender: TField);
begin
  if Length( CDSet1ID.Value ) = 0 then
    Exit;

  {Duplication check}
  CDSet2.Clone( CDSet1 );
  if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0],[loCaseInsensitive]) then
  begin
    ShowMessage('같은 개인번호가 존재합니다.');
    CDSet1.delete;
    Exit;
  end;

  Screen.Cursor := crSqlWait;
  GBDMS.CDSet_Comm_Open_Procedure(Trim(CDSet1ID.Value));
  Screen.Cursor := crArrow;

  if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
  begin
    ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
    Abort;
    DBGridEH1.SelectedField := CDSet1ID;
    DBGridEH1.Setfocus;
    Exit;
  end
  else  {급여마스터에 해당 직원이 있을 경우}
  begin
    CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
    CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
    CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
    CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;

  end;

  DBGridEH1.EditorMode := True;
  DBGridEH1.Setfocus;
end;

procedure TGB1500S.DBGridEH1ColExit(Sender: TObject);
var d_tmp : TDate;
    i_tmp : Integer;
begin
  if ( DBGridEH1.SelectedField = CDSet1ID ) then
  begin
    if ( Length(CDSet1ID.Value ) > 0 ) and
       ( Length(CDSet1ID.Value ) < 5 ) then
    begin
      i_tmp := DBGridEH1.SelectedIndex;
      ShowMessage('개인번호 5자리를 정확히 입력하십시요.');
      DBGridEH1.SelectedIndex := i_tmp;
      Abort;
      Exit;
    end;
  end;

  if ( DBGridEH1.SelectedField = CDSet1PROC_DT ) and
     ( Length(CDSet1PROC_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1PROC_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

end;

procedure TGB1500S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Bank1.Active = False then GBDMS.CDSet_Bank1.Active := True;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB1500S.CDSet1BeforePost(DataSet: TDataSet);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
     GBDMS.CDSet_Sysdate.Active := False;
   if CDSet1.State in [DsInsert] then
     iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBRETNPT')
   else if CDSet1.State in [DsEdit] then
     iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GBRETNPT');
   if iResult <> 'OK' then CDSet1.Cancel;

end;

procedure TGB1500S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
