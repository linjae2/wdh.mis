unit GB9110T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  AxCtrls, OleCtrls, vcf1, StdCtrls, FileCtrl, Mask, ComCtrls, Buttons, Variants,
  ExtCtrls, Grids, DBGridEH, Db, DBGrids, DBSumLst, DBCtrls,
  ADODB;

type
  TGB9110S = class(TForm)
    bbt_Insert: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Save: TBitBtn;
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
    gbx_yy: TGroupBox;
    Label2: TLabel;
    ed_yy: TEdit;
    GroupBox1: TGroupBox;
    cbx_all: TCheckBox;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1Lu_JobNm: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1BEGIN_DT: TStringField;
    CDSet1END_DT: TStringField;
    CDSet1WORK_MM: TIntegerField;
    CDSet1CREATE_M: TIntegerField;
    CDSet1CREATE_Y: TIntegerField;
    CDSet1CREATE_N: TIntegerField;
    CDSet1JUNG_CLS: TStringField;
    CDSet2: TADOQuery;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1WOK_MM_MID: TBCDField;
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
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure spbt_SaveFileClick(Sender: TObject);
    procedure rg_Find_ConditionClick(Sender: TObject);
    procedure CDSet1IDChange(Sender: TField);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure ed_yyKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbx_allClick(Sender: TObject);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    iResult : String;
    procedure Calc_Routine;
    function  fnMon(fDate:String ; tDate:String):Integer;
  public
    { Public declarations }
  end;

var
  GB9110S: TGB9110S;

implementation

uses GBDMT, mUtils, GASPLHT, PCLASS2;

{$R *.DFM}

procedure TGB9110S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                         Post;
                end;
        mrCancel : CanClose := False;
    end;
    if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
end;

procedure TGB9110S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9110S := nil;
  Action := caFree;
end;

procedure TGB9110S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9110S.Close;
end;

procedure TGB9110S.rg_Find_ConditionClick(Sender: TObject);
begin
  case rg_Find_Condition.ItemIndex of
    0 : begin {전체선택}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := False;
          gbx_yy.Visible   := False;
        end;
    1 : begin {개인번호}
          gbx_Id.Visible   := True ;
          ed_Id.SetFocus;
          ed_Id.SelectAll;
          gbx_Nm.Visible   := False;
          gbx_yy.Visible   := False;
        end;
    2 : begin {성명}
          gbx_Id.Visible   := False ;
          gbx_Nm.Visible   := True;
          ed_Nm.SetFocus;
          ed_Nm.SelectAll;
          gbx_yy.Visible   := False;
        end;
    3 : begin {종료년도}
          gbx_Id.Visible   := False ;
          gbx_yy.Visible   := True;
          ed_yy.SetFocus;
          ed_yy.SelectAll;
          gbx_nm.Visible   := False;
        end;
  end;
end;

procedure TGB9110S.ed_NmKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB9110S.bbt_QueryClick(Sender: TObject);
begin
     if (rg_Find_Condition.ItemIndex = 1) and
        (Length(ed_Id.Text) < 7) then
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
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBBORAMT9110                                |
//#|      Description     : 보라매병원 파견자 정보를 급여기본정보테이블과       |
//#|                        JOIN하여  조회한다.    (GB9110T에서 필요함)         |
//#|      Relational Table: GBBORAMT, GBSALBCT                                  |
//#+----------------------------------------------------------------------------+
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          With CDSet1 do
          begin
               Memo1.text := '';
               Sql.Clear;
               Sql.Add('  SELECT   A.*, ');
               Sql.Add('               /*성명            */   B.NM              NM         ,   ');
               Sql.Add('               /*주민번호        */   B.SSN             SSN        ,   ');
               Sql.Add('               /*소속            */   B.COST_UNT_CD     COST_UNT_CD,   ');
               Sql.Add('               /*직종구분        */   B.JOBTYPE_CD      JOBTYPE_CD     ');
(*
               Sql.Add('  SELECT       /* 개인번호       */   A.ID              ID         ,   ');
               Sql.Add('               /*성명            */   B.NM              NM         ,   ');
               Sql.Add('               /*주민번호        */   B.SSN             SSN        ,   ');
               Sql.Add('               /*소속            */   B.COST_UNT_CD     COST_UNT_CD,   ');
               Sql.Add('               /*직종구분        */   B.JOBTYPE_CD      JOBTYPE_CD ,   ');
               Sql.Add('               /* 파견시작일자   */   A.BEGIN_DT        BEGIN_DT   ,   ');
               Sql.Add('               /* 파견종료일자   */   A.END_DT          END_DT     ,   ');
               Sql.Add('               /* 근무개월       */   A.WORK_MM         WORK_MM    ,   ');
               Sql.Add('               /* 발생월차       */   A.CREATE_M        CREATE_M   ,   ');
               Sql.Add('               /* 발생연차       */   A.CREATE_Y        CREATE_Y   ,   ');
               Sql.Add('               /* 발생누진차     */   A.CREATE_N        CREATE_N   ,   ');
               Sql.Add('               /* 정산여부       */   A.JUNG_CLS        JUNG_CLS       ');
*)
               Sql.Add('    FROM  GBBORAMT A, GBSALBCT  B                                      ');
               Sql.Add('   WHERE  1  =   1                                                     ');
               if rg_Find_Condition.ItemIndex = 1 then
                    Sql.Add('     AND  B.ID  =  ISNULL(' + '''' + Trim(ed_id.Text) + ''', B.ID)     ');
               if rg_Find_Condition.ItemIndex = 2 then
                    Sql.Add('     AND  B.NM  LIKE  ISNULL(' + '''' + Trim(ed_id.Text) + ''', B.NM)||''%'' ');
               if rg_Find_Condition.ItemIndex = 3 then
                    Sql.Add('     AND  SUBSTRING(A.END_DT,1,4) = ' + '''' + Trim(ed_yy.Text) + '''  ');
               Sql.Add('     AND  A.ID = B.ID                                                  ');
               Memo1.text := Sql.Text;
               Open;

          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
     if CDSet1.RecordCount < 1 then
          ShowMessage('해당 자료가 없습니다')
     else
     begin
          bbt_Delete.Enabled := True;
          bbt_Save.Enabled := True;
     end;
end;

procedure TGB9110S.bbt_InsertClick(Sender: TObject);
begin
  if CDSet1.Active = False then  exit;

  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;

  CDSet1.Append;
  DBGridEH1.FrozenCols := 0;
  DBGridEH1.SelectedField := CDSet1ID ;
  DBGridEH1.SetFocus;
end;

procedure TGB9110S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBBORAMT');
    if iResult = 'OK' then
    begin
          CDSet1.Delete;
          ShowMessage('삭제되었습니다.');
    end;

    if CDSet1.RecordCount < 1 then
    begin
      bbt_Delete.Enabled := False;
      bbt_Save.Enabled := False;
    end
  end;
end;

procedure TGB9110S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                    CDSet1.Post;
              end;
    mrNo : CDSet1.Cancel;
  end;
  DBGridEH1.FrozenCols := 3;
end;

procedure TGB9110S.DBGridEH1TitleClick(Column: TColumnEH);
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

procedure TGB9110S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
end;

procedure TGB9110S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.RecNo > 0 then
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecNo
  else
    DataSet.FieldByName('Ca_Serial').Value := DataSet.RecordCount + 1;
end;

procedure TGB9110S.spbt_SaveFileClick(Sender: TObject);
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
      s_FileName := Svdlg_File.FileName+'.txt';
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
end;

procedure TGB9110S.CDSet1IDChange(Sender: TField);
begin
  if Length( CDSet1ID.Value ) = 0 then
    Exit;

  {Duplication check}
  CDSet2.Clone(CDSet1);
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

//  DBGridEH1.SelectedField := CDSet1BEGIN_DT;
  DBGridEH1.EditorMode := True;
  DBGridEH1.Setfocus;
end;

procedure TGB9110S.DBGridEH1ColExit(Sender: TObject);
var d_tmp : TDate;
    i_tmp : Integer;
    Year,Months,Day : Word;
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

  if ( DBGridEH1.SelectedField = CDSet1BEGIN_DT ) and
     ( Length(CDSet1BEGIN_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1BEGIN_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if ( DBGridEH1.SelectedField = CDSet1END_DT ) and
     ( Length(CDSet1END_DT.Value ) > 0 ) then
  begin
    i_tmp := DBGridEH1.SelectedIndex;

    try
       d_tmp := StrToDate2( CDSet1END_DT.Value );
    except
       MessageDlg( '날짜 형식을 확인하십시요!', mtWarning,
                  [mbOK],0 );
       Abort;
    end; { try end }
    DBGridEH1.SelectedIndex := i_tmp;
  end; { if end }

  if (CDSet1.State in [DsEdit,DsInsert]) and (DBGridEH1.SelectedIndex >= 6) then
  begin
      f_DateDiff(CDSet1BEGIN_DT.Value,CDSet1END_DT.Value,'YYYYMMDD',Year,Months,Day);
      CDSet1WORK_MM.Value := (Year * 12) + Months;
  end;
end;

procedure TGB9110S.BitBtn1Click(Sender: TObject);
begin
  if CDSet1.Active = false then
  begin
     ShowMessage('해당 자료가 없습니다');
     Abort;
     Exit;
  end;

  if CDSet1.RecordCount < 1 then
  begin
    ShowMessage('해당 자료가 없습니다');
    Abort;
    Exit;
  end;


  if MessageDlg('연월차 계산을 시작 하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrNO then
  begin
    Abort;
    Exit;
  end;


  if cbx_all.Checked then
  begin
     CDSet1.First;
     While Not CDSet1.EOF Do
     begin
        CDSet1.Edit;
        if (CDSet1.FieldByName('JUNG_CLS').AsString = 'Y') or
           (CDSet1.FieldByName('END_DT').AsString = '') then
        begin
           CDSet1.FieldByName('CREATE_M').AsInteger := 0;
           CDSet1.FieldByName('CREATE_Y').AsInteger := 0;
        end
        else
        begin
            Calc_Routine;
        end;
        CDSet1.Post;
        CDSet1.Next;
     end;
  end
  else
  begin
      CDSet1.Edit;
      if (CDSet1.FieldByName('JUNG_CLS').AsString = 'Y') or
         (CDSet1.FieldByName('END_DT').AsString = '') then
      begin
         CDSet1.FieldByName('CREATE_M').AsInteger := 0;
         CDSet1.FieldByName('CREATE_Y').AsInteger := 0;
      end
      else
      begin
           Calc_Routine;
      end;
      CDSet1.Post;
  end;

end;

procedure TGB9110S.Calc_Routine;
var
  mon:Integer;
  last_dte:string;
  tmp_y:double;
begin

   //근무개월수
   mon := fnMon(CDSet1.FieldByName('BEGIN_DT').AsString,CDSet1.FieldByName('END_DT').AsString);
   CDSet1.FieldByName('WORK_MM').AsInteger := mon;

   //이달말일자를구함
   last_dte := datetostr2(  incmonth(StrTodate2(copy(CDSet1.FieldByName('END_DT').AsString,1,6)+'01'),1) -1);


   //월차
   if last_dte = CDSet1.FieldByName('END_DT').AsString then
   begin
      CDSet1.FieldByName('CREATE_M').AsInteger :=  StrToInt(Copy(CDSet1.FieldByName('END_DT').AsString,5,2));
   end
   else
   begin
      CDSet1.FieldByName('CREATE_M').AsInteger :=  StrToInt(Copy(CDSet1.FieldByName('END_DT').AsString,5,2)) -1;
   end;


   //연차
   tmp_y :=  CDSet1.FieldByName('CREATE_M').AsInteger / 12;
   tmp_y :=  tmp_y * 10;
   CDSet1.FieldByName('CREATE_Y').AsInteger := Round(tmp_y);

    //누진차
   CDSet1.FieldByName('CREATE_N').AsInteger :=   StrToInt(Copy(CDSet1.FieldByName('END_DT').AsString,1,4))
                                               - StrToInt(Copy(CDSet1.FieldByName('BEGIN_DT').AsString,1,4));

   IF  StrToInt(Copy(CDSet1.FieldByName('END_DT').AsString,1,4)) <
       StrToInt(Copy(CDSet1.FieldByName('BEGIN_DT').AsString,1,4)) THEN
   begin
       CDSet1.FieldByName('CREATE_N').AsInteger :=   StrToInt(Copy(CDSet1.FieldByName('END_DT').AsString,1,4))
                                                   - StrToInt(Copy(CDSet1.FieldByName('BEGIN_DT').AsString,1,4))
                                                   - 1;
   end;
end;

function TGB9110S.fnMon(fDate:String ; tDate:String):Integer;
begin
  // 년도의 월수 게산
  Result := (StrToInt(Copy(tDate,1,4)) - StrToInt(Copy(fDate,1,4))) * 12;

  Result := Result + StrToInt(Copy(tDate,5,2)) - StrToInt(Copy(fDate,5,2)) + 1;

  if StrToInt(Copy(fDate,7,2)) > 15 Then
    Result := Result - 1;

  if StrToInt(Copy(tDate,7,2)) < 16 Then
    Result := Result - 1;
end;

procedure TGB9110S.BitBtn2Click(Sender: TObject);
begin
  if CDSet1.Active = false then
  begin
     ShowMessage('해당 자료가 없습니다');
     Abort;
     Exit;
  end;

  if CDSet1.RecordCount < 1 then
  begin
    ShowMessage('해당 자료가 없습니다');
    Abort;
    Exit;
  end;

   CDSet1.First;
   While Not CDSet1.EOF Do
   begin
      CDSet1.Edit;
      if CDSet1.FieldByName('JUNG_CLS').AsString <> 'Y' then
      begin
         CDSet1.FieldByName('JUNG_CLS').AsString := 'Y';
      end;
      CDSet1.Post;
      CDSet1.Next;
   end;

end;

procedure TGB9110S.ed_yyKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then
    bbt_QueryClick(Sender);
end;

procedure TGB9110S.cbx_allClick(Sender: TObject);
begin
{
  if rg_Find_Condition.ItemIndex <> 0 then
  begin
     ShowMessage('전체 작업시 전체조회후 작업 하십시요. !');
     cbx_all.Checked := false;
     Abort;
     Exit;
  end;
}

end;

procedure TGB9110S.CDSet1BeforePost(DataSet: TDataSet);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
     CDSet1.FieldByName('EDIT_ID').Value := s_UserId;
     GBDMS.CDSet_Sysdate.Active := False;
     if CDSet1.State in [DSEdit] then
          iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GBBORAMT')
     else if CDSet1.State in [DsInsert] then
          iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBBORAMT');
     if iResult <> 'OK' then CDSet1.Cancel; 
end;

procedure TGB9110S.FormShow(Sender: TObject);
begin
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB9110S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
