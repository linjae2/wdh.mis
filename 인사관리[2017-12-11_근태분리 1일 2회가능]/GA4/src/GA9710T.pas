//------------------------------------------------------------------------------
// 프로그램명 : 근무지이동사항관리(GA9710S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------
unit GA9710T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ComCtrls, ExtCtrls, Grids, DBGridEH, DBGrids,Variants,
  DBCtrls, Db, DBClient, ADODB;

type
  TGA9710S = class(TForm)
    c: TPanel;
    bbt_close: TBitBtn;
    GroupBox1: TGroupBox;
    Label16: TLabel;
    DS1: TDataSource;
    DS2: TDataSource;
    Panel1: TPanel;
    dbgd_Sel: TDBGrid;
    Panel3: TPanel;
    Panel4: TPanel;
    Panel5: TPanel;
    DS3: TDataSource;
    bbt_save: TBitBtn;
    DBLCBox099: TDBLookupComboBox;
    cbb_DEPT2: TComboBox;
    bbt_find: TBitBtn;
    cbb_Dept: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    DTP1: TDateTimePicker;
    dbgd_NotSel: TDBGrid;
    Panel2: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    BitBtn3: TBitBtn;
    DBLCBox_DEPT: TDBLookupComboBox;
    bbt_delete: TBitBtn;
    DS4: TDataSource;
    Label3: TLabel;
    cbb_Cost: TComboBox;
    StatusBar1: TStatusBar;
    CDSet3: TADOQuery;
    CDSet3ID: TStringField;
    CDSet3NM: TStringField;
    CDSet3Lu_JOBTYPE_CD: TStringField;
    CDSet3Lu_POSRK_CD: TStringField;
    CDSet3Ca_NO: TIntegerField;
    CDSet3JOBTYPE_CD: TStringField;
    CDSet3POSRK_CD: TStringField;
    CDSet3DEPT_CD: TStringField;
    CDSet3PYSTEP: TStringField;
    CDSet3JOB_CD: TStringField;
    CDSet3DUTY_CD1: TStringField;
    CDSet3Lu_DUTY_CD1: TStringField;
    CDSet3COST_UNT_CD: TStringField;
    CDSet3Lu_COST_UNT_CD: TStringField;
    CDSet2: TADOQuery;
    CDSet2DEPT_CD: TStringField;
    CDSet2DEPT_NM: TStringField;
    CDSet1: TADOQuery;
    CDSet1DTE: TStringField;
    CDSet1PYSTEP: TStringField;
    CDSet1CTNT: TStringField;
    CDSet1EDTE: TStringField;
    CDSet1DUTY_CD: TStringField;
    CDSet1BLN_CD: TStringField;
    CDSet1WKAT_CD: TStringField;
    CDSet1JOB_CD: TStringField;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1CLS_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet4: TADOQuery;
    CDSet4WKAT_CD: TStringField;
    CDSet3ENG_NM: TStringField;
    CDSet3HANMUN_NM: TStringField;
    CDSet3SSN: TStringField;
    CDSet3BRTH: TStringField;
    CDSet3BRTH_CLS: TStringField;
    CDSet3SEX_CLS: TStringField;
    CDSet3POS_DTE1: TStringField;
    CDSet3POS_EDTE1: TStringField;
    CDSet3DUTY_CD2: TStringField;
    CDSet3POS_DTE2: TStringField;
    CDSet3POS_EDTE2: TStringField;
    CDSet3DUTY_CD3: TStringField;
    CDSet3POS_DTE3: TStringField;
    CDSet3POS_EDTE3: TStringField;
    CDSet3DUTY_CD4: TStringField;
    CDSet3POS_DTE4: TStringField;
    CDSet3POS_EDTE4: TStringField;
    CDSet3DUTY_CD5: TStringField;
    CDSet3POS_DTE5: TStringField;
    CDSet3POS_EDTE5: TStringField;
    CDSet3JIK_CD: TStringField;
    CDSet3BRANCH_CD: TStringField;
    CDSet3ENTR_CLS_CD: TStringField;
    CDSet3PYSTEP_DTE: TStringField;
    CDSet3IN_DTE: TStringField;
    CDSet3BLN_DTE: TStringField;
    CDSet3POSRK_DTE: TStringField;
    CDSet3BOHUN_CD: TStringField;
    CDSet3BOHUN_NO: TStringField;
    CDSet3BOHUN_ORG: TStringField;
    CDSet3HDC_CD: TStringField;
    CDSet3HDC_TYPE: TStringField;
    CDSet3RET_DTE: TStringField;
    CDSet3ADDR1_CD: TStringField;
    CDSet3HOUSE_HNM: TStringField;
    CDSet3RELA_HCD: TStringField;
    CDSet3HOUSEH_NAM: TStringField;
    CDSet3BONKWAN: TStringField;
    CDSet3RLIGN_NM: TStringField;
    CDSet3HOBBY_CD: TStringField;
    CDSet3HOUSING_YN: TStringField;
    CDSet3MRY: TStringField;
    CDSet3HGHT: TBCDField;
    CDSet3BWT: TBCDField;
    CDSet3ABO: TStringField;
    CDSet3ADDR: TStringField;
    CDSet3ADDR_ZIP: TStringField;
    CDSet3HOUSE_TEL: TStringField;
    CDSet3PA_DUTY_YN: TStringField;
    CDSet3PA_PLACE_CD: TStringField;
    CDSet3PA_FROM: TStringField;
    CDSet3PA_TO: TStringField;
    CDSet3SUSPN_YN: TStringField;
    CDSet3SUSPN_FROM: TStringField;
    CDSet3SUSPN_TO: TStringField;
    CDSet3PPTIME_FROM: TStringField;
    CDSet3PPTIME_TO: TStringField;
    CDSet3INTEL: TStringField;
    CDSet3PAGER_NO: TStringField;
    CDSet3HPHONE_NO: TStringField;
    CDSet3ADDR2: TStringField;
    CDSet3PREV_ID: TStringField;
    CDSet3UNION_YN: TStringField;
    CDSet3PTM_WKTM: TBCDField;
    CDSet3LICNO: TStringField;
    CDSet3REGIT_NO: TStringField;
    CDSet3EMAIL_ADDR: TStringField;
    CDSet3JOBTYPE_ENM: TStringField;
    CDSet3GIJANG: TStringField;
    CDSet3SOMEA: TStringField;
    CDSet3GAUN: TStringField;
    CDSet3POS_SDTE1: TStringField;
    CDSet3POS_SDTE2: TStringField;
    CDSet3POS_SDTE3: TStringField;
    CDSet3POS_SDTE4: TStringField;
    CDSet3POS_SDTE5: TStringField;
    CDSet3EDIT_DTE: TStringField;
    CDSet3EDIT_ID: TStringField;
    CDSet3GUN_BO: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    Search_Query: TADOQuery;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_BLN_CD: TStringField;
    CDSet1Lu_WKAT_CD: TStringField;
    CDSet1SEQ: TIntegerField;
    CDSet1WKAT_NM: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure cbb_DeptChange(Sender: TObject);
    procedure CDSet3CalcFields(DataSet: TDataSet);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure bbt_saveClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbgd_SelDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure cbb_DEPT2Exit(Sender: TObject);
    procedure cbb_DEPT2KeyPress(Sender: TObject; var Key: Char);
    procedure bbt_findClick(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure DTP1Change(Sender: TObject);
    procedure DBLCBox_DEPTEnter(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure BitBtn3Click(Sender: TObject);
    procedure dbgd_NotSelColEnter(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure dbgd_SelTitleClick(Column: TColumn);
    procedure cbb_CostKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbb_CostChange(Sender: TObject);
    procedure dbgd_SelDblClick(Sender: TObject);
    procedure dbgd_SelCellClick(Column: TColumn);
    procedure dbgd_SelExit(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet3BeforePost(DataSet: TDataSet);
    procedure DBLCBox_DEPTCloseUp(Sender: TObject);
  private
    { Private declarations }
    st_DeptCd,st_DeptCd2 : TStringList;
    iResult : String;
    procedure CDDataSet_CDSet1_Open_procedure(m_DTE,m_WKAT_CD : String);
    procedure CDDataSet_CDSet2_Open_procedure(m_DEPT_CD : String);
    procedure CDDataSet_CDSet3_Open_procedure(m_DEPT_CD,m_COST_UNT_CD : String);
    procedure CDDataSet_CDSet4_Open_procedure(m_ID : String);
  public
    { Public declarations }
  end;

var
  GA9710S: TGA9710S;

implementation

uses
    mUtils,
    GADMCOT,
    PCLASS2
    ;

{$R *.DFM}

procedure TGA9710S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   st_DeptCd2.Destroy;
   GA9710S := nil;
   Action := caFree;
end;

procedure TGA9710S.bbt_closeClick(Sender: TObject);
begin
   GA9710S.Close;
end;

procedure TGA9710S.CDSet3CalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('Ca_NO').AsInteger := ABS(DataSet.RecNo);
end;

procedure TGA9710S.CDSet1NewRecord(DataSet: TDataSet);
begin
  if CDSet3.IsEmpty then
  begin
    ShowMessage('소속부서원이 없습니다 !');
    CDSet1.Cancel;
    Exit;
  end;

  if cbb_Dept.ItemIndex < 0 then
  begin
    ShowMessage('이동할 부서가 선택되지 않았습니다 !');
    CDSet1.Cancel;
    Exit;
  end;
end;

procedure TGA9710S.bbt_saveClick(Sender: TObject);
begin
  With CDSet1 do
  begin
    if ( State in [dsEdit, dsInsert] ) then
    begin
      Try
        DisableControls;
        First;
        While not eof do
        begin
           if CDSet3.Locate('ID',VarArrayOf([FieldByName('ID').AsString]),[]) then
           begin
             CDSet3.Edit;
             CDSet3.FieldByName('COST_UNT_CD').AsString := DBLCBox_DEPT.KeyValue;
             CDSet3.Post;
           end;
          Next;
        end;
        //Post;
        if iResult = 'OK' then ShowMessage('저장되었습니다 !');
        bbt_findClick(Sender);

        Try
          Screen.Cursor := crSqlWait;
          CDDataSet_CDSet1_Open_procedure(DateToStr2(DTP1.Date),
                                             Trim(DBLCBox_DEPT.KeyValue));
        finally
          Screen.Cursor := crDefault;
        end;
        
      finally
        EnableControls;
      end;
    end;
  end;
end;

procedure TGA9710S.FormShow(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;

    if GADMCOS.CDSet005.Active = False then GADMCOS.CDSet005.Active := True;
    if GADMCOS.CDSet007.Active = False then GADMCOS.CDSet007.Active := True;
    if GADMCOS.CDSet008.Active = False then GADMCOS.CDSet008.Active := True;
    if GADMCOS.CDSet099.Active = False then GADMCOS.CDSet099.Active := True;

    st_DeptCd := TStringList.Create;
    st_DeptCd2 := TStringList.Create;

    if GADMCOS.CDSet_Sysdate.Active = False then
      GADMCOS.CDSet_Sysdate.Active := True;

    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);

    if (s_UserDept = 'DSC') or (s_UserDept = 'DG') then
    begin
          CDDataSet_CDSet2_Open_procedure('DEH');
    end
    else if (s_UserDept = 'CRP4') then
    begin
      CDDataSet_CDSet2_Open_procedure('CRI');
    end
    else
    begin
          CDDataSet_CDSet2_Open_procedure(s_UserDept);
    end;
    DBLCBox099.KeyValue := s_UserDept;

    With GADMCOS.CDSet099 do
    begin
      First;
      While Not Eof do
      begin
        cbb_DEPT2.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd2.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    With CDSet2 do
    begin
      First;
      While Not Eof do
      begin
        cbb_COST.Items.Add(FieldByName('DEPT_NM').AsString);
        cbb_Dept.Items.Add(FieldByName('DEPT_NM').AsString);
        st_DeptCd.Add(FieldByName('DEPT_CD').AsString);
        Next;
      end;
    end;

    CDDataSet_CDSet3_Open_procedure(s_UserDept,'');

  finally
    Screen.Cursor := crDefault;
    GADMCOS.CDSet_Sysdate.Active := False;
  end;
end;

procedure TGA9710S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox_DEPT.KeyValue := st_DeptCd[cbb_Dept.ItemIndex];
      end;
      cbb_Dept.DroppedDown := False;
    end
    else
    begin
      cbb_Dept.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9710S.cbb_DeptChange(Sender: TObject);
begin
  if CDSet1.Active then
  begin
    CDSet1.Active := False;
  end;
end;

procedure TGA9710S.dbgd_SelDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  if (Column.Index = 0) then
  begin
    with (Sender as TDBGrid).Canvas do begin
      Brush.Color := $00CEFFFF;
      FillRect(Rect);
      TextOut(Rect.Left, Rect.Top, Column.Field.AsString);
    end;
  end;
end;

procedure TGA9710S.cbb_DEPT2Exit(Sender: TObject);
begin
  if cbb_Dept2.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCd2[cbb_Dept2.ItemIndex];
  end;
  cbb_Dept2.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA9710S.cbb_DEPT2KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept2.Text)) = 0 then
      Exit;

    if cbb_Dept2.DroppedDown then
    begin
      if cbb_Dept2.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCd2[cbb_Dept2.ItemIndex];
      end;
      cbb_Dept2.DroppedDown := False;
    end
    else
    begin
      cbb_Dept2.DroppedDown := True;
      Key := #0;
    end;
  end;
end;

procedure TGA9710S.bbt_findClick(Sender: TObject);
begin
  try
    Screen.Cursor := crSqlWait;
{
    CDSet2.Active:= False;
    EP2.SelectRPC.Params.ParamByName('iDEPT_CD').Value := DBLCBox099.KeyValue;
    CDSet2.Active:= True;
    if CDSet2.IsEmpty then
    begin
      ShowMessage('하위부서가 없습니다. 화면을 열 권한이 없습니다 !');
      Close;
      Exit;
    end;
    With CDSet2 do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('DEPT_NM').AsString);
        cbb_Cost.Items.Add(FieldByName('DEPT_NM').AsString);
        st_DeptCd.Add(FieldByName('DEPT_CD').AsString);
        Next;
      end;
    end;
}
    if cbb_Cost.ItemIndex >= 0 then
      CDDataSet_CDSet3_Open_procedure(s_UserDept,st_DeptCd[cbb_Cost.ItemIndex])
    else
      CDDataSet_CDSet3_Open_procedure(s_UserDept,'');

    if CDSet3.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('소속부서와 근무지에 해당하는 구성원이 없습니다 !');
      Exit;
    end;
    
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9710S.BitBtn2Click(Sender: TObject);
var
 i : Integer;
begin
  if dbgd_Sel.SelectedRows.Count = 0 then
  begin
    ShowMessage('선택된 내용이 없습니다 !');
    Exit;
  end;

  if (cbb_DEPT.ItemIndex < 0) then
  begin
    ShowMessage('이동할 부서를 선택하세요 !');
    DBLCBox_DEPT.SetFocus;
    Exit;
  end;

  if CDSet1.Active = False then
  begin
    BitBtn3Click(Sender);
  end;

  with dbgd_Sel.SelectedRows do
  begin
    for i := 0 to Count-1 do
    begin
      if IndexOf(Items[i]) > -1 then
      begin
          dbgd_Sel.Datasource.Dataset.Bookmark:= Items[i];
//          if not CDSet1.Locate('ID;DTE',VarArrayOf([CDSet3.FieldByName('ID').AsString,DateToStr2(DTP1.Date)]),[loPartialKey]) then
//          begin
               CDSet1.Append;
               CDSet1.FieldByName('ID').AsString := CDSet3.FieldByName('ID').AsString;
               //발령구분(@발령구분코드중 근무지이동)
               CDSet1.FieldByName('CLS_CD').Value := '51';
               CDSet1.FieldByName('DTE').Value := DateToStr2(DTP1.Date);
               CDSet1.FieldByName('JOBTYPE_CD').Value := CDSet3.FieldByName('JOBTYPE_CD').Value;
               CDSet1.FieldByName('NM').Value     := CDSet3.FieldByName('NM').Value;
               CDSet1.FieldByName('POSRK_CD').Value := CDSet3.FieldByName('POSRK_CD').Value;
               CDSet1.FieldByName('WKAT_CD').Value := DBLCBox_DEPT.KeyValue;
               CDSet1.FieldByName('DUTY_CD').Value := CDSet3.FieldByName('DUTY_CD1').Value;
               CDSet1.FieldByName('PYSTEP').Value := CDSet3.FieldByName('PYSTEP').Value;
               CDSet1.FieldByName('BLN_CD').Value := CDSet3.FieldByName('DEPT_CD').Value;
               CDSet1.FieldByName('JOB_CD').Value := CDSet3.FieldByName('JOB_CD').Value;
               CDSet1.Post;
//          end;
      end;
    end;
    dbgd_Sel.SelectedRows.Clear;
  end;
end;

procedure TGA9710S.BitBtn1Click(Sender: TObject);
var
  i : Integer;
begin
  if CDSet1.IsEmpty then
    exit;

  if dbgd_NotSel.SelectedRows.Count = 0 then
  begin
    ShowMessage('선택된 내용이 없습니다 !');
    Exit;
  end;

  with dbgd_NotSel.SelectedRows do
  begin
    for i := 0 to Count-1 do
    begin
      if IndexOf(Items[i]) > -1 then
      begin
        dbgd_NotSel.Datasource.Dataset.Bookmark:= Items[i];
        iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAAPOINT');

        if iResult = 'OK' then CDSet1.Delete;
      end;
    end;
    dbgd_NotSel.SelectedRows.Clear;
  end;
end;

procedure TGA9710S.DTP1Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9710S.DBLCBox_DEPTEnter(Sender: TObject);
begin
  if (Trim(DBLCBox_DEPT.Text) <> '') then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox_DEPT.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox_DEPT.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA9710S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox_DEPT.KeyValue := st_DeptCd[cbb_Dept.ItemIndex];
  end;

  cbb_Dept.Visible := False;
  DBLCBox_DEPT.Visible := True;
end;

procedure TGA9710S.BitBtn3Click(Sender: TObject);
begin
  if (cbb_DEPT.ItemIndex < 0) then
  begin
    ShowMessage('이동할 부서를 선택하세요 !');
    DBLCBox_DEPT.SetFocus;
    Exit;
  end;

  try
    Screen.Cursor := crSqlWait;

    CDDataSet_CDSet1_Open_procedure(DateToStr2(DTP1.Date), DBLCBox_DEPT.KeyValue);

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9710S.dbgd_NotSelColEnter(Sender: TObject);
begin
  if (dbgd_NotSel.SelectedIndex = 0) or (dbgd_NotSel.SelectedIndex = 1) or
     (dbgd_NotSel.SelectedIndex = 2) then
    dbgd_NotSel.Options := dbgd_NotSel.Options+[dgMultiSelect]-[dgEditing]
  else
    dbgd_NotSel.Options := dbgd_NotSel.Options-[dgMultiSelect]+[dgEditing];

//  if dbgd_NotSel.SelectedIndex <> 4 then
//    dbgd_NotSel.SelectedIndex := 4;
end;

procedure TGA9710S.bbt_deleteClick(Sender: TObject);
var
  sID : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  try
    Screen.Cursor := crSqlWait;

    With CDSet1 do
    begin
       sID := FieldByName('ID').AsString;

       CDDataSet_CDSet4_Open_procedure(Trim(sID));

       iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAHRWRKT');

       if iResult = 'OK' then
       begin
         Delete;
         ShowMessage('삭제되었습니다 !');
       end;

       if CDSet3.Locate('ID',sID,[loPartialKey]) then
       begin
         CDSet3.Edit;
         CDSet3.FieldByName('COST_UNT_CD').AsString := CDSet4.FieldByName('WKAT_CD').AsString;
         CDSet3.Post;
       end;
       
       Screen.Cursor := crDefault;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9710S.dbgd_SelTitleClick(Column: TColumn);
begin
{  try
    sysDelay(1);

    CDSet3.DisableControls;
    if (UpperCase(Column.FieldName) = 'ID') or (UpperCase(Column.FieldName) = 'NM') then
       CDSet3.IndexFieldNames := Column.FieldName;
  finally
    CDSet3.EnableControls;
  end;
}  
end;

procedure TGA9710S.cbb_CostKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    cbb_Cost.ItemIndex := -1;
end;

procedure TGA9710S.cbb_CostChange(Sender: TObject);
begin
  if CDSet3.Active then
    CDSet3.Active := False;
end;

procedure TGA9710S.dbgd_SelDblClick(Sender: TObject);
begin
  if CDSet3.Active = False then
  begin
    ShowMessage('부서구성원을 조회하세요 !');
    Exit;
  end;

  if CDSet3.IsEmpty then
  begin
    ShowMessage('부서구성원이 없습니다 !');
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    if CDSet1.Active = False then
    begin
      BitBtn3Click(Sender);
    end;

    if not CDSet1.Locate('ID;DTE',VarArrayOf([CDSet3.FieldByName('ID').AsString,DateToStr2(DTP1.Date)]),[loPartialKey]) then
    begin
      CDSet1.Append;
      CDSet1.FieldByName('ID').AsString := CDSet3.FieldByName('ID').AsString;
      //발령구분(@발령구분코드중 근무지이동)
      CDSet1.FieldByName('CLS_CD').Value := '51';
      CDSet1.FieldByName('DTE').Value := DateToStr2(DTP1.Date);
      CDSet1.FieldByName('JOBTYPE_CD').Value := CDSet3.FieldByName('JOBTYPE_CD').Value;
      CDSet1.FieldByName('NM').Value := CDSet3.FieldByName('NM').Value;
      CDSet1.FieldByName('POSRK_CD').Value := CDSet3.FieldByName('POSRK_CD').Value;
      CDSet1.FieldByName('WKAT_CD').Value := DBLCBox_DEPT.KeyValue;
      CDSet1.FieldByName('DUTY_CD').Value := CDSet3.FieldByName('DUTY_CD1').Value;
      CDSet1.FieldByName('PYSTEP').Value := CDSet3.FieldByName('PYSTEP').Value;
      CDSet1.FieldByName('BLN_CD').Value := CDSet3.FieldByName('DEPT_CD').Value;
      CDSet1.FieldByName('JOB_CD').Value := CDSet3.FieldByName('JOB_CD').Value;
      CDSet1.Post;
    end;

  finally
    Screen.Cursor := crDefault;
  end;    
end;

procedure TGA9710S.dbgd_SelCellClick(Column: TColumn);
begin
  Keybd_Event(17,0,0,0);
end;

procedure TGA9710S.dbgd_SelExit(Sender: TObject);
begin
  Keybd_Event(17,0,KeyEventf_Keyup,0);
end;


procedure TGA9710S.CDDataSet_CDSet1_Open_procedure(m_DTE, m_WKAT_CD : String);
var
  sString : String;
begin
  //------------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_GAAPOINT9710					|
  //	Description	: 근무지이동대상을 조회한다.				|
  //	Relational Table: GAAPOINT						|
  //------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    CDSet1.SQL.Clear;
    sString := ' SELECT   A.*, B.DEPT_NM WKAT_NM, C.NM NM '
              +' FROM GAAPOINT A, CCDEPART B, GAINSAMT C  '
              +' WHERE A.DTE = ''' + m_DTE + ''' '
              +' AND 	 A.WKAT_CD = ''' + m_WKAT_CD + ''' '
              +' AND   A.WKAT_CD *= B.DEPT_CD '
              +' AND 	 A.CLS_CD = ''51''      '
              +' AND	 A.ID = C.ID            '
              +' AND	 C.RET_DTE IS NULL      '
              +' ORDER BY A.DTE DESC';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA9710S.CDDataSet_CDSet2_Open_procedure(m_DEPT_CD : String);
begin
  //----------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_deptbranch				      |
  //	Description	: 소속부서의 하위부서를 조회한다.		      |
  //	Relational Table: CCDEPART					      |
  //----------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    with CDSet2 do
    begin
      Sql.Clear;
      Sql.Add('  SELECT  DEPT_CD, DEPT_NM  FROM  CCDEPART  ');
      //Sql.Add('  WHERE DEPT_CD in (  SELECT DEPT_CD FROM CCDEPART    ');
      //Sql.Add('                      start with SUP_DEPT_CD = ' + '''' + m_DEPT_CD + ''' or DEPT_CD = ' + '''' + m_DEPT_CD + '''  ');
      //Sql.Add('                           connect by prior DEPT_CD = SUP_DEPT_CD  ');
      //Sql.Add('                   )   ');
      Sql.Add('  ORDER BY SERIALNO   ');

      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA9710S.CDDataSet_CDSet3_Open_procedure(m_DEPT_CD,m_COST_UNT_CD : String);
begin
  //----------------------------------------------------------------------------+
  //	RPC Name	: gaa_sel_gainsamtdept				      |
  //	Description	: 소속부서의 구성원을 조회한다.                       |
  //	Relational Table: GAINSAMT					      |
  //----------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    with CDSet3 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT   A.* ');
      Sql.Add(' FROM  GAINSAMT A,CCCODEST B, CCCODEST C ');
      Sql.Add(' WHERE 1  =  1 ');
      if m_DEPT_CD <> '' then
      Sql.Add('    AND    A.DEPT_CD = ' + '''' + m_DEPT_CD + ''' ');
      if m_COST_UNT_CD <> '' then
      Sql.Add(' AND A.COST_UNT_CD = ''' + m_COST_UNT_CD + ''' ');
      Sql.Add(' AND	A.RET_DTE IS NULL ');
      Sql.Add(' AND	B.CODEGUBN = ''005'' ');
      Sql.Add(' AND	C.CODEGUBN = ''007'' ');
      Sql.Add(' AND A.JOBTYPE_CD = B.CCD ');
      Sql.Add(' AND	A.JOBTYPE_CD NOT IN (''01'',''03'',''10'',''11'',''12'',''13'',''14'',''15'',''16'',''17'',');
      Sql.Add('                              ''20'',''21'',''22'',''23'',''45'',''46'',''80'',  ');
      Sql.Add('                              ''91'',''92'',''95'',''96'',''97'') ');
      Sql.Add(' AND 	A.POSRK_CD = C.CCD ');
      Sql.Add(' ORDER BY B.CCD, C.CCD ');

      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;


procedure TGA9710S.CDDataSet_CDSet4_Open_procedure(m_ID : String);
begin
//#+------------------------------------------------------------------------------+
//#/|	RPC Name	: gaa_sel_GAAPOINT9711					|
//#|	Description	: 개인의 발령사항의 최근 근무지를 가져온다.		|
//#|	AUTHOR		: 야정호				                |
//#|	Relational Table: GAAPOINT						|
//#+------------------------------------------------------------------------------+
  Try
    Screen.Cursor := crHourGlass;

    with CDSet4 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT  WKAT_CD FROM GAAPOINT  ');
      Sql.Add(' WHERE DTE = (SELECT MAX(DTE) FROM GAAPOINT WHERE ID = ' + '''' + m_ID + ''' ) ');
      Sql.Add(' AND ID = ' + '''' + m_ID + '''  ');

      Open;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9710S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GADMCOS.CDSet005.Active = True then GADMCOS.CDSet005.Active := False;
  if GADMCOS.CDSet007.Active = True then GADMCOS.CDSet007.Active := False;
  if GADMCOS.CDSet008.Active = True then GADMCOS.CDSet008.Active := False;
  if GADMCOS.CDSet099.Active = True then GADMCOS.CDSet099.Active := False;
end;

procedure TGA9710S.CDSet1BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    with  Search_Query do
    begin
      Sql.Clear;
      Sql.Add(' SELECT MAX(SEQ) FROM GAAPOINT ');
      Sql.Add(' WHERE ID = :ID ');
      Sql.Add('   AND DTE = :DTE ');
      Parameters.ParamByName('ID').Value := CDSet1.FieldValues['ID'];
      Parameters.ParamByName('DTE').Value := CDSet1.FieldValues['DTE'];
      Open;

      if RecordCount > 0 then
        CDSet1.FieldByName('SEQ').AsInteger := Search_Query.Fields[0].AsInteger + 1
      else
        CDSet1.FieldByName('SEQ').AsInteger := 1;
    end;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
    if CDSet1.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAAPOINT')
    else if CDSet1.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAAPOINT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9710S.CDSet3BeforePost(DataSet: TDataSet);
begin
  Try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet3.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet3.FieldByName('EDIT_ID').Value := s_UserId;
    GADMCOS.CDSet_Sysdate.Active := False;

    if CDSet3.State in [DsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet3,'GAINSAMT')
    else if CDSet3.State in [DsEdit] then
         iResult := FAllTableFieldUpdateQuery_I(CDSet3,'GAINSAMT');

    if iResult <> 'OK' then CDSet3.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9710S.DBLCBox_DEPTCloseUp(Sender: TObject);
begin
  if (Trim(DBLCBox_DEPT.Text) <> '') then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox_DEPT.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox_DEPT.Visible := False;
  cbb_Dept.SetFocus;
end;

end.
