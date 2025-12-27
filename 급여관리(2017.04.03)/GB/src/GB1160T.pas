unit GB1160T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, Buttons, Grids, UltraGrid, Spin, DBGridEH,
  Db, DBClient, DBGrids,Variants, ADODB, BaseGrid, AdvGrid, RzPanel;

type
  TGB1160S = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Query: TBitBtn;
    bbt_Save: TBitBtn;
    bbt_Delete: TBitBtn;
    bbt_Insert: TBitBtn;
    DS1: TDataSource;
    DBGridEH1: TDBGridEH;
    rg_Cls: TRadioGroup;
    gbx_Year: TGroupBox;
    sped_Year: TSpinEdit;
    bbt_Exit: TBitBtn;
    CDSet1: TADOQuery;
    CDSet1Ca_Serial: TStringField;
    CDSet1CLS: TStringField;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1REMARK: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1YEAR: TStringField;
    CDSet2: TADOQuery;
    StatusBar1: TStatusBar;
    Memo1: TMemo;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    spbt_SaveFile: TSpeedButton;
    Svdlg_File: TSaveDialog;
    stgd_Data: TAdvStringGrid;
    Memo2: TMemo;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure DBGridEH1ColEnter(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure DBGridEH1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure rg_ClsClick(Sender: TObject);
    procedure DBGridEH1ColExit(Sender: TObject);
    procedure CDSet1IDChange(Sender: TField);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1AfterInsert(DataSet: TDataSet);
    procedure spbt_SaveFileClick(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    procedure StringGrid_Data_Setting;
  public
    { Public declarations }
  end;

var
  GB1160S: TGB1160S;
  
implementation

uses GBDMT,mUtils, PCLASS2, GASPLHT, GB1112T;

{$R *.DFM}

procedure TGB1160S.FormShow(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := StrToInt(GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
end;

procedure TGB1160S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : begin
                    Post;
                    Refresh;
                end;
        mrCancel : Cancel;
    end;
end;

procedure TGB1160S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1160S := nil;
  Action := caFree;
end;

procedure TGB1160S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1160S.Close;
end;

procedure TGB1160S.bbt_QueryClick(Sender: TObject);
var s_year : String;
    s_cls  : String;
begin
  s_year := '';
  s_cls  := IntToStr(rg_Cls.ItemIndex);

  //if rg_Cls.ItemIndex = 0 then {근로자의 날 미근무자 조회시}
  s_year := sped_Year.Text;

//#+---------------------------------------------------------------------------+
//#|      RPC Name        :
//#|      Description     : 근로자의날 미근무자 및 급여기본정보 테이블을 JOIN하여 조회한다.
//#|                        GB1160T에서 필요함.
//#|      Relational Table: GBSALBCT, GBEXCEPT
//#|      Modify : 19990928 - 교수직 진료수당 예외자 처리도 같이 하기 위해
//#|                          Table의 명칭과 Attribute  변경함.
//#+---------------------------------------------------------------------------+
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          with  CDSet1 do
          begin
               memo1.text := '';
               Sql.Clear;
               Sql.Add('  SELECT A.* ,                                                    ');
{               Sql.Add('           /* 년도      */    A.YEAR               YEAR,          ');
               Sql.Add('           /* 개인번호  */    A.ID                 ID,            ');
               Sql.Add('           /* 대상구분  */    A.CLS                CLS,           ');
               Sql.Add('           /* 비고(40)  */    A.REMARK             REMARK,        ');
}
               Sql.Add('           /* 성명      */    B.NM                 NM,            ');
               Sql.Add('           /* 주민번호  */    B.SSN                SSN,           ');
               Sql.Add('           /* 직종코드  */    B.JOBTYPE_CD         JOBTYPE_CD,    ');
               Sql.Add('           /* 직급      */    B.POSRK_CD           POSRK_CD,      ');
               Sql.Add('           /* 최신호봉  */    B.NEW_PYSTEP         NEW_PYSTEP,    ');
               Sql.Add('           /* 입사일    */    B.IN_HOSPI_DT        IN_HOSPI_DT,   ');
               Sql.Add('           /* 책임회계단위*/  B.COST_UNT_CD        COST_UNT_CD    ');
               Sql.Add('    FROM  GBEXCEPT A, GBSALBCT B                                  ');
               Sql.Add('   WHERE  1 = 1  ');
               if Trim(s_year) <> '' then
               Sql.Add('     AND  A.YEAR =  ISNULL(' + '''' + Trim(s_year) + ''', A.YEAR )      ');
               Sql.Add('     AND  A.CLS  = ' + '''' + Trim(s_cls) + '''                         ');
               Sql.Add('     AND  A.ID   =  B.ID                                          ');
               memo1.text := Sql.Text;
               Open;
          end;
          StringGrid_Data_Setting;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;

  if CDSet1.RecordCount < 1 then
  begin
    if MessageDlg('해당 자료가 없습니다.'+#13+'신규로 저장하시겠습니까?',
                  mtConfirmation, [mbYes,mbNo], 0 ) = mrNo then
      Exit
    else
    begin
      bbt_Save.Enabled := True;
      bbt_Delete.Enabled := True;
      bbt_InsertClick(Sender);
    end;
  end
  else
  begin
    bbt_Delete.Enabled := True;
    bbt_Save.Enabled := True;
  end;
end;

procedure TGB1160S.bbt_SaveClick(Sender: TObject);
begin
  case MessageDlg('현재 내용을 저장하시겠습니까?',mtConfirmation,
                 [mbYes,mbNo],0) of
      mrYes : begin
                  if CDSet1.State in [DsEdit,DsInsert] then
                    CDSet1.Post;
              end;
      mrNo : CDSet1.Cancel;
  end;
end;

procedure TGB1160S.bbt_InsertClick(Sender: TObject);
begin
  if not CDSet1.Active then
  begin
    ShowMessage('조회대상을 선택 조회 후 입력하십시요.');
    exit;
  end;

  CDSet1.Append;

  bbt_Delete.Enabled := True;
  bbt_Save.Enabled := True;
  DBGridEH1.SetFocus;
end;

procedure TGB1160S.bbt_DeleteClick(Sender: TObject);
begin
  if MessageDlg('정말 삭제하시겠습니까?',mtWarning,[mbYES,mbNO],0) = mrYes then
  begin
    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GBEXCEPT');
    if iResult = 'OK' then CDSet1.Delete;

    if CDSet1.RecordCount < 1 then
    begin
      bbt_Delete.Enabled := False;
    end
  end;
end;

procedure TGB1160S.CDSet1NewRecord(DataSet: TDataSet);
begin
  CDSet1.FieldByName('YEAR').AsString := Trim(sped_Year.Text) ;

  DBGridEH1.SelectedField := CDSet1ID ;
  DBGridEH1.EditorMode := True;
  DBGridEH1.Setfocus;
end;

procedure TGB1160S.DBGridEH1ColEnter(Sender: TObject);
begin
  if DBGridEH1.SelectedIndex <> CDSet1ID.Index then
  begin
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_HOME,1);
    DBGridEH1.SelectedIndex := 0;
  end;
end;

procedure TGB1160S.DBGridEH1ColExit(Sender: TObject);
var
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
end;

procedure TGB1160S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated된 column은 정렬이 안된다.}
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

procedure TGB1160S.DBGridEH1KeyPress(Sender: TObject; var Key: Char);
var   s_Year,s_Cls : String;
begin
  if Key = #13 then
  begin
    if DBGridEH1.SelectedIndex = 1 then
    begin
        if Length( CDSet1ID.Value ) = 0 then
          Exit;

        {Duplication check}
        s_year := '';
        s_cls  := IntToStr(rg_Cls.ItemIndex);

        if rg_Cls.ItemIndex = 0 then {근로자의 날 미근무자 조회시}
          s_year := sped_Year.Text;

          GB1112S := TGB1112S.Create(Self);
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               GB1112S := TGB1112S.Create(Application);
               with GB1112S.CDSetnm do
               begin
                     Sql.Clear;
                     Sql.Add(' SELECT * FROM GAINSAMT ');
                     Sql.Add(' WHERE ID LIKE ' + '''' + Trim(CDSet1ID.Value) + '%'' ');
                     Sql.Add('    OR NM LIKE ' + '''' + Trim(CDSet1ID.Value) + '%'' ');
                     Open;
               end;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;

          if GB1112S.CDSetnm.IsEmpty then
          begin
            ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 '+#13+
                        '인사마스터에 없습니다 !');
            GB1112S.Free;
            Exit;
          end
          //동명이인이 있을 경우 화면을 띄운다
          else if GB1112S.CDSetnm.RecordCount = 1 then
          begin
            CDSet1ID.Value := GB1112S.CDSetnm.FieldByName('ID').AsString;
            CDSet1NM.Value := GB1112S.CDSetnmNM.Value;
            GB1112S.Free;
          end
          ELSE if GB1112S.ShowModal = mrOk then
          begin
            CDSet1ID.Value := GB1112S.CDSetnm.FieldByName('ID').AsString;
            CDSet1NM.Value := GB1112S.CDSetnmNM.Value;
            GB1112S.Free;
          end;

        with  CDSet2 do
        begin
           Close;
           Parameters.ParamByName('YEAR_IN').Value :=  s_year;
           Parameters.ParamByName('CLS_IN').Value :=  s_cls;
           Open;
        end;
        if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0],[loCaseInsensitive]) then
        begin
          ShowMessage('같은 개인번호가 존재합니다.');
          CDSet1.Cancel;
          Exit;
        end;

        Screen.Cursor := crSqlWait;
        GBDMS.CDSet_Comm_Open_Procedure(CDSet1ID.Value);
        Screen.Cursor := crArrow;

        if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
        begin
          ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
          Abort;
          CDSet1NM.Value := '';
          CDSet1SSN.Value := '';
          CDSet1JOBTYPE_CD.Value := '';
          CDSet1POSRK_CD.Value := '';
          CDSet1COST_UNT_CD.Value := '';
          CDSet1NEW_PYSTEP.Value := '';
          CDSet1IN_HOSPI_DT.Value := '';
          DBGridEH1.SelectedField := CDSet1ID;
          DBGridEH1.EditorMode := True;
          DBGridEH1.Setfocus;
        end
        else  {급여마스터에 해당 직원이 있을 경우}
        begin
          CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
          CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
          CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
          CDSet1POSRK_CD.Value := GBDMS.CDSet_CommPOSRK_CD.Value;
          CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
          CDSet1NEW_PYSTEP.Value := GBDMS.CDSet_CommNEW_PYSTEP.Value;
          CDSet1IN_HOSPI_DT.Value := GBDMS.CDSet_CommIN_HOSPI_DT.Value;
        end;
    end;
    SendMessage(DBGridEH1.Handle, WM_KEYDOWN, VK_TAB, 0 );
  end;
end;

procedure TGB1160S.CDSet1CalcFields(DataSet: TDataSet);
begin
  with DataSet do
  begin
  if RecNo > 0 then
    FieldByName('Ca_Serial').Value := RecNo
  else
    FieldByName('Ca_Serial').Value := RecordCount + 1;
  end;
end;

procedure TGB1160S.rg_ClsClick(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

{
  if rg_Cls.ItemIndex = 0 then
    gbx_Year.Visible := True
  else
    gbx_Year.Visible := False;
}    
end;

procedure TGB1160S.CDSet1IDChange(Sender: TField);
var   s_Year,s_Cls : String;
begin
  exit;
  if Length( CDSet1ID.Value ) = 0 then
    Exit;

  {Duplication check}
  s_year := '';
  s_cls  := IntToStr(rg_Cls.ItemIndex);

  if rg_Cls.ItemIndex = 0 then {근로자의 날 미근무자 조회시}
    s_year := sped_Year.Text;



  with  CDSet2 do
  begin
     Close;
     Parameters.ParamByName('YEAR_IN').Value :=  s_year;
     Parameters.ParamByName('CLS_IN').Value :=  s_cls;
     Open;
  end;
  if CDSet2.Locate('ID', VarArrayOf([CDSet1.FieldByName('ID').Value])[0],[loCaseInsensitive]) then
  begin
    ShowMessage('같은 개인번호가 존재합니다.');
    CDSet1.Cancel;
    Exit;
  end;

  Screen.Cursor := crSqlWait;
  GBDMS.CDSet_Comm_Open_Procedure(CDSet1ID.Value);
  Screen.Cursor := crArrow;

  if GBDMS.CDSet_Comm.RecordCount < 1 then  {급여마스터에 해당직원이 없다면}
  begin
    ShowMessage('해당 개인번호의 직원이 급여마스터에 없습니다');
    Abort;
    CDSet1NM.Value := '';
    CDSet1SSN.Value := '';
    CDSet1JOBTYPE_CD.Value := '';
    CDSet1POSRK_CD.Value := '';
    CDSet1COST_UNT_CD.Value := '';
    CDSet1NEW_PYSTEP.Value := '';
    CDSet1IN_HOSPI_DT.Value := '';
    DBGridEH1.SelectedField := CDSet1ID;
    DBGridEH1.EditorMode := True;
    DBGridEH1.Setfocus;
  end
  else  {급여마스터에 해당 직원이 있을 경우}
  begin
    CDSet1NM.Value := GBDMS.CDSet_CommNM.Value;
    CDSet1SSN.Value := GBDMS.CDSet_CommSSN.Value;
    CDSet1JOBTYPE_CD.Value := GBDMS.CDSet_CommJOBTYPE_CD.Value;
    CDSet1POSRK_CD.Value := GBDMS.CDSet_CommPOSRK_CD.Value;
    CDSet1COST_UNT_CD.Value := GBDMS.CDSet_CommCOST_UNT_CD.Value;
    CDSet1NEW_PYSTEP.Value := GBDMS.CDSet_CommNEW_PYSTEP.Value;
    CDSet1IN_HOSPI_DT.Value := GBDMS.CDSet_CommIN_HOSPI_DT.Value;
  end;
end;
procedure TGB1160S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB1160S.CDSet1BeforePost(DataSet: TDataSet);
begin
     if CDSet1.State in [dsEdit,dsInsert] then
     begin
          CDSet1.FieldByName('EDIT_ID').AsString := Trim(s_UserId);
          GBDMS.CDSet_Sysdate.Active := True;
          CDSet1.FieldByName('EDIT_DT').Value := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
          GBDMS.CDSet_Sysdate.Active := False;
          CDSet1.FieldByName('CLS').Value := IntToStr( rg_Cls.ItemIndex );
          if CDSet1.State in [dsInsert] then
               iResult := FAllTableFieldInsertQuery_I(CDSet1,'GBEXCEPT')
          else if CDSet1.State in [dsEdit] then
               iResult := FAllTableFieldUpDateQuery_I(CDSet1,'GBEXCEPT');
          if iResult <> 'OK' then  CDSet1.Cancel;
     end;
end;

procedure TGB1160S.CDSet1AfterInsert(DataSet: TDataSet);
begin
  CDSet1.FieldByName('YEAR').AsString := Trim(sped_Year.Text) ;
end;

procedure TGB1160S.spbt_SaveFileClick(Sender: TObject);
var
  i_col, i_row,i : integer;
  outfile : TextFile;
  s_writeln, s_FileName : String;
begin
     if not CDSet1.Active then
     begin
          MessageDlg('조회 후 저장할 수 있습니다.',mtWarning,[mbOK],0);
          Exit;
     end;

     Svdlg_File.Options := [ofAllowMultiSelect, ofFileMustExist];
     Svdlg_File.Filter := 'CSV files (*.csv)|*.csv';
     Svdlg_File.FilterIndex := 1;

     if Svdlg_File.Execute then
     begin
           s_FileName := Svdlg_File.FileName;
           stgd_Data.SaveToCSV(s_FileName + '.csv');
           MessageDlg('조회내용의 PC저장을 완료하였습니다.',mtInformation,[mbOK],0);
           CDSet1.First;
     end
end;



procedure TGB1160S.StringGrid_Data_Setting;
var
  i_Col,i_Row,i : Integer;
begin

     stgd_Data.ColCount :=  CDSet1.FieldCount + 1;
     stgd_Data.RowCount :=  CDSet1.RecordCount;
     i_Col := 1;

     For i_Row := 0 to CDSet1.FieldCount - 1 do
     begin
            stgd_Data.Cells[i_Row + 1,0] := Trim(CDSet1.Fields.Fields[i_Row].DisplayLabel);
     end;

     with CDSet1 do
     begin
        i_Row := 1;
        First;
        While Not Eof do
        begin
            stgd_Data.Cells[0,i_Row] := IntToStr(i_Row);   
            for i := 0 to FieldCount - 1 do
            begin
                    stgd_Data.Cells[i + 1,i_Row] := Trim(Fields[i].AsString)
            end;
            INC(i_Row);
            stgd_Data.RowCount := i_Row;
            Next;
        end;
     end;
      For i := 0 to stgd_Data.ColCount - 1 do
      begin
          AutoSizeGridColumnSync(stgd_Data,i)
      end;
     
end;


end.
