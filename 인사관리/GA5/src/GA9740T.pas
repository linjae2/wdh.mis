//------------------------------------------------------------------------------
// 프로그램명 : 부서별초과근무집계입력(간호부)(GA9740S)
// 서버명     :
// 개발일자   : 2004.03.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9740T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Grids, DBGridEH, Spin, Mask, ComCtrls, Buttons, ExtCtrls,
  DBCtrls, Db, DBClient, DBGrids, Variants, ADODB;

type
  TGA9740S = class(TForm)
    DSnm: TDataSource;
    dbgd_List: TDBGrid;
    DS1: TDataSource;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label13: TLabel;
    Label2: TLabel;
    DTP1: TDateTimePicker;
    DBLCBox099: TDBLookupComboBox;
    bbt_find: TBitBtn;
    GroupBox3: TGroupBox;
    Label1: TLabel;
    Label3: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    cbb_Dept: TComboBox;
    se_Year: TSpinEdit;
    Label11: TLabel;
    se_Month: TSpinEdit;
    Label12: TLabel;
    Label4: TLabel;
    DS2: TDataSource;
    DBNavigator1: TDBNavigator;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_JOBTYPE_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmLu_POSRK_CD: TStringField;
    CDSet1: TADOQuery;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Ca_N_CARRYOVER: TStringField;
    CDSet2: TADOQuery;
    CDSet2N_CARRYOVER: TBCDField;
    CDSetnmCOST_UNT_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSet1ID: TStringField;
    CDSet1DTE: TStringField;
    CDSet1REAPP_CLS: TStringField;
    CDSet1OT: TBCDField;
    CDSet1HOLI: TBCDField;
    CDSet1NGT: TBCDField;
    CDSet1NNGT: TBCDField;
    CDSet1TVAC: TBCDField;
    CDSet1OT_NM: TStringField;
    CDSet1OT_AMT: TStringField;
    CDSet1OT_WORKAT: TStringField;
    CDSet1OT_STM: TStringField;
    CDSet1HOLI_STM: TStringField;
    CDSet1NGT_STM: TStringField;
    CDSet1OT_ETM: TStringField;
    CDSet1HOLI_ETM: TStringField;
    CDSet1NGT_ETM: TStringField;
    CDSet1REM: TStringField;
    CDSet1APPR_YN: TStringField;
    CDSet1APPR_ID: TStringField;
    CDSet1N_EVENING: TBCDField;
    CDSet1N_CARRY: TBCDField;
    CDSet1N_BB: TBCDField;
    CDSet1N_CC: TBCDField;
    CDSet1N_CARRYOVER: TBCDField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1IN_FLAG: TStringField;
    CDSet1NM: TStringField;
    CDSet1N_NIGTH: TBCDField;
    CDSet1CLT_AA: TIntegerField;
    CDSet1CLT_AABBCC: TFloatField;
    CDSet1CLT_SUMCARRY: TFloatField;
    CDSet1CLT_TVAC: TIntegerField;
    CDSet1CLT_TOTAL: TFloatField;
    bbt_input: TBitBtn;
    bbt_delete: TBitBtn;
    bbt_save: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    bbt_close: TBitBtn;
    Label5: TLabel;
    ed_NAME: TEdit;
    ed_ID: TEdit;
    BitBtn1: TBitBtn;
    pl_Wait2: TPanel;
    Label17: TLabel;
    Animate1: TAnimate;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure DTP1Change(Sender: TObject);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1N_EVENINGChange(Sender: TField);
    procedure CDSet1N_NIGTHChange(Sender: TField);
    procedure CDSet1TVACChange(Sender: TField);
    procedure CDSet1N_BBChange(Sender: TField);
    procedure CDSet1N_CCChange(Sender: TField);
    procedure dbgd_ListKeyPress(Sender: TObject; var Key: Char);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure bbt_printClick(Sender: TObject);
    procedure DBLCBox099Click(Sender: TObject);
    procedure se_YearChange(Sender: TObject);
    procedure se_MonthChange(Sender: TObject);
    procedure cbb_DeptChange(Sender: TObject);
    procedure bbt_inputClick(Sender: TObject);
    procedure CDSet1OTChange(Sender: TField);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1BeforeDelete(DataSet: TDataSet);
    procedure ed_NAMEChange(Sender: TObject);
    procedure ed_NAMEKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
    procedure dbgd_ListDblClick(Sender: TObject);
  private
    gb_Date : String;
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9740S: TGA9740S;

implementation

uses
    GA1000T,
    GA1001T,
    GA8891B,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA9740S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA9740S := nil;
   Action := caFree;
end;

procedure TGA9740S.bbt_closeClick(Sender: TObject);
begin
   GA9740S.Close;
   GA9740S.Free;
end;

procedure TGA9740S.FormShow(Sender: TObject);
var
  sYYMM, sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    GADMCOS.CDSet_Sysdate.Active := False;
    GADMCOS.CDSet_Sysdate.Active := True;

    se_Year.Value := StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value);
    se_Month.Value:= StrToInt(GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value);

    DTP1.Date := StrToDate2(GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    //DBLCBox099.KeyValue := '';//s_UserDept;
    st_DeptCd := TStringList.Create;

    With GADMCOS.CDSet_dept do
    begin
      Active := True;

      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    CDSetnm.Active := False;
    CDSetnm.Parameters.ParamByName('IN_ID').Value := '1';
    CDSetnm.Active := True;

    //---------------------------------------------------------------------------
    // Description	: 간호사특근사항테이블을 조회한다.
    // Relational Table: GASPWRKT, GAINSAMT
    //---------------------------------------------------------------------------
    sYYMM := Copy(DateToStr2(DTP1.Date),1,6);

    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, B.NM,              '
              +'    0  CLT_AA,                  '
              +'    0  CLT_AABBCC,              '
              +'    0  CLT_SUMCARRY,            '
              +'    0  CLT_TVAC,                '
              +'    0  CLT_TOTAL,               '
              +'    0  N_CARRY                  '
              +' FROM    GASPWRKT A, GAINSAMT B '
              +' WHERE A.ID = B.ID              '
              +' AND   A.DEPT_CD = ''NU'' ';                 //* 간호직만 */

    if Trim(DBLCBox099.Text) <> ''  then
      sString := sString + ' AND A.COST_UNT_CD = ''' + DBLCBox099.KeyValue + ''' ';

    sString := sString +' AND A.DTE LIKE ''' + sYYMM +'%''';  //* 년월에 해당하는 특근일자 */
    sString := sString +' ORDER BY A.DTE DESC';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9740S.bbt_deleteClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  CDSet1.Delete;
  Showmessage('삭제하였습니다.');
end;

procedure TGA9740S.bbt_saveClick(Sender: TObject);
begin
  with CDSet1 do
  begin
    if ( Modified ) or ( State in [dsEdit, dsInsert] ) then
    begin
      Post;
      Showmessage('저장하였습니다.');
    end;
  end;
end;

procedure TGA9740S.bbt_findClick(Sender: TObject);
var
  sYYMM, sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    //---------------------------------------------------------------------------
    // Description	: 간호사특근사항테이블을 조회한다.
    // Relational Table: GASPWRKT, GAINSAMT
    //---------------------------------------------------------------------------
    sYYMM := Copy(DateToStr2(DTP1.Date),1,6);

    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, B.NM,              '
              +'    0  CLT_AA,                  '
              +'    0  CLT_AABBCC,              '
              +'    0  CLT_SUMCARRY,            '
              +'    0  CLT_TVAC,                '
              +'    0  CLT_TOTAL,               '
              +'    0  N_CARRY                  '
              +' FROM    GASPWRKT A, GAINSAMT B '
              +' WHERE A.ID = B.ID              '
              +' AND   A.DEPT_CD = ''NU'' ';                 //* 간호직만 */

    if Trim(ed_NAME.Text) <> '' then
      sString := sString + ' AND A.ID = ''' + ed_ID.Text + ''' ';

    if Trim(DBLCBox099.Text) <> ''  then
      sString := sString + ' AND A.COST_UNT_CD = ''' + DBLCBox099.KeyValue + ''' ';

    sString := sString +' AND A.DTE LIKE ''' + sYYMM +'%''';  //* 년월에 해당하는 특근일자 */
    sString := sString +' ORDER BY A.DTE DESC';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;
    
    if CDSet1.IsEmpty then
    begin
      ShowMessage('자료가 없습니다.');
      Exit;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9740S.DTP1Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9740S.DBLCBox099Enter(Sender: TObject);
begin
  if (DBLCBox099.KeyValue <> null) then
  begin
    cbb_Dept.ItemIndex := st_DeptCd.IndexOf(DBLCBox099.KeyValue);
  end
  else
    cbb_Dept.ItemIndex := -1;

  cbb_Dept.Visible := True;
  DBLCBox099.Visible := False;
  cbb_Dept.SetFocus;
end;

procedure TGA9740S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
  begin
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
  end
  else
  begin
    DBLCBox099.KeyValue := '';
  end;

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA9740S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
      Exit;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
        if CDSet1.Active then
          CDSet1.Active := False;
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

procedure TGA9740S.CDSet1N_EVENINGChange(Sender: TField);
var
  n_carryover : Real;
begin

  if Length(CDSet1.FieldByName('Ca_N_CARRYOVER').AsString) > 0 then
    n_carryover := CDSet1.FieldByName('Ca_N_CARRYOVER').AsFloat
  else
    n_carryover := 0;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);

end;

procedure TGA9740S.CDSet1CalcFields(DataSet: TDataSet);
var
  n_bb,n_carryover : Real;
begin
  // AA
  if DataSet.FieldByName('N_NIGTH').AsInteger  > 0 then
    DataSet.FieldByName('CLT_AA').AsInteger := 0
  else
    DataSet.FieldByName('CLT_AA').AsInteger := DataSet.FieldByName('N_NIGTH').AsInteger;

  if Length(DataSet.FieldByName('N_BB').AsString) > 0 then
    n_bb := DataSet.FieldByName('N_BB').AsFloat
  else
    n_bb := 0;

  DataSet.FieldByName('CLT_AABBCC').AsFloat := DataSet.FieldByName('N_NIGTH').AsInteger+
                                               n_bb+
                                               DataSet.FieldByName('N_CC').AsInteger;

  if Length(DataSet.FieldByName('N_CARRY').AsString) > 0 then
    n_carryover := DataSet.FieldByName('N_CARRY').AsFloat
  else
    n_carryover := 0;

  // 시간외 A
  DataSet.FieldByName('CLT_SUMCARRY').AsFloat := DataSet.FieldByName('CLT_AABBCC').AsFloat+
                                                 n_carryover;
  // 명절시간
  DataSet.FieldByName('CLT_TVAC').AsFloat := DataSet.FieldByName('TVAC').AsInteger * 8;

  // TOTAL
  DataSet.FieldByName('CLT_TOTAL').AsFloat := DataSet.FieldByName('CLT_SUMCARRY').AsFloat+
                                              DataSet.FieldByName('NNGT').AsInteger+
                                              DataSet.FieldByName('CLT_TVAC').AsFloat;
end;

procedure TGA9740S.CDSet1N_NIGTHChange(Sender: TField);
var
  n_carryover : Real;
begin

  if Length(CDSet1.FieldByName('Ca_N_CARRYOVER').AsString) > 0 then
    n_carryover := CDSet1.FieldByName('Ca_N_CARRYOVER').AsFloat
  else
    n_carryover := 0;

  if CDSet1.FieldByName('CLT_SUMCARRY').AsFloat >= 20 then
  begin
    ShowMessage('SUM은 20시간 이내이어야 합니다 !');
    CDSet1.Cancel;
    Exit;
  end;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);

end;

procedure TGA9740S.CDSet1TVACChange(Sender: TField);
var
  n_carryover : Real;
begin
  if Length(CDSet1.FieldByName('Ca_N_CARRYOVER').AsString) > 0 then
    n_carryover := CDSet1.FieldByName('Ca_N_CARRYOVER').AsFloat
  else
    n_carryover := 0;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                          (CDSet1.FieldByName('N_NIGTH').AsInteger*8);

end;

procedure TGA9740S.CDSet1N_BBChange(Sender: TField);
var
  n_carryover : Real;
begin
  if Length(CDSet1.FieldByName('N_CARRY').AsString) > 0 then
    n_carryover := CDSet1.FieldByName('N_CARRY').AsFloat
  else
    n_carryover := 0;

  if CDSet1.FieldByName('CLT_SUMCARRY').AsFloat >= 20 then
  begin
    ShowMessage('SUM은 20시간 이내이어야 합니다 !');
    CDSet1.Cancel;
    Exit;
  end;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);

  if Frac(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat) = 0 then
    CDSet1.FieldByName('N_CARRYOVER').AsString:= ''
  else
    CDSet1.FieldByName('N_CARRYOVER').AsString:= FloatToStr(Frac(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat));
    
end;

procedure TGA9740S.CDSet1N_CCChange(Sender: TField);
var
  n_carryover : Real;
begin

  if Length(CDSet1.FieldByName('Ca_N_CARRYOVER').AsString) > 0 then
    n_carryover := CDSet1.FieldByName('Ca_N_CARRYOVER').AsFloat
  else
    n_carryover := 0;

  if CDSet1.FieldByName('CLT_SUMCARRY').AsFloat >= 20 then
  begin
    ShowMessage('SUM은 20시간 이내이어야 합니다 !');
    CDSet1.Cancel;
    Exit;
  end;

  CDSet1.FieldByName('OT').AsInteger := Trunc(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat);
  CDSet1.FieldByName('NNGT').AsInteger := CDSet1.FieldByName('N_EVENING').AsInteger+
                                         (CDSet1.FieldByName('N_NIGTH').AsInteger*8);

end;

procedure TGA9740S.dbgd_ListKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) then
  begin
    with TDBGrid(Sender) do
    begin
      Key := #0;

      if SelectedIndex < (FieldCount -1) then
      begin
        SelectedIndex := SelectedIndex + 1;
      end
      else
        SelectedIndex := 0;

      if (SelectedIndex = 0) then
      begin
        SelectedIndex := 0;
      end;
    end;
  end;
end;

procedure TGA9740S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes :
        begin
          CDSet1.Post;

          ShowMessage('저장 되었습니다 !');
          Exit;
        end;

        mrCancel : CanClose := False;
    end;
end;

procedure TGA9740S.bbt_printClick(Sender: TObject);
begin
{  if (CDSet1.IsEmpty) then
  begin
     ShowMessage('출력할 내용이 없습니다 !');
     Exit;
  end;

  with CDSet1 do
  begin
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
    begin
      ShowMessage('변경사항된 내용이 있습니다...'+#13+'먼저, 저장하세요 !');
      Exit;
    end;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA8891R := TGA8891R.create(Application);

    Screen.Cursor := crDefault ;//모래시계끝

    with GA8891R do
    begin
      QRlbl_dept.Caption := DBLCBox099.Text;
      QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                  +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                  +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
      if (Sender as TBitBtn).Tag = 1 then
      begin
        Screen.Cursor := crDefault ;//모래시계끝
        QuickRep1.Preview;
      end
      else if (Sender as TBitBtn).Tag = 2 then
        QuickRep1.Print;

      Free;  
    end;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;   }
end;

procedure TGA9740S.DBLCBox099Click(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9740S.se_YearChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9740S.se_MonthChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;
end;

procedure TGA9740S.cbb_DeptChange(Sender: TObject);
begin
  if CDSet1.Active then
     CDSet1.Active := False;
end;

procedure TGA9740S.bbt_inputClick(Sender: TObject);
var
  sString : String;
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하십시오 !');
    Exit;
  end;

  if Trim(ed_NAME.Text) = '' then
  begin
    ShowMessage('성명을 입력한 후 Enter 키를 누르십시오. !');
    ed_NAME.SetFocus;
    Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    CDSetnm.Active:= False;
    CDSetnm.Parameters.ParamByName('IN_ID').Value := ed_ID.Text;
    CDSetnm.Active:= True;

    if CDSetnm.IsEmpty then
    begin
      ShowMessage('인사정보에 등록되지 않은 사번입니다 !');
      CDSet1.Cancel;
      CDSet1.Append;
      Exit;
    end;

    if CDSetnm.FieldByName('DEPT_CD').AsString <> 'NU' then
    begin
      ShowMessage('간호부에 해당하지 않은 개인번호입니다 !');
      CDSet1.Cancel;
      CDSet1.Append;
      Exit;
    end;

    if not ((CDSetnm.FieldByName('JOBTYPE_CD').AsString = '32') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '43') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '51') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '52') or
       (CDSetnm.FieldByName('JOBTYPE_CD').AsString = '72')) then
     begin
       ShowMessage('간호직에 해당하지 않은 개인번호입니다 !');
       CDSet1.Cancel;
       CDSet1.Append;
       Exit;
     end;

    if Length(Trim(CDSetnm.FieldByName('RET_DTE').AsString)) > 0 then
    begin
      ShowMessage('퇴직처리된 사원입니다 !');
      CDSet1.Cancel;
      CDSet1.Append;
      Exit;
    end;

    if CDSet1.Locate('ID', ed_ID.Text, []) then
    begin
      if CDSet1.Locate('DTE', DateToStr2(DTP1.Date), []) then
      begin
        ShowMessage('이미 입력된 사항입니다 !');
        ed_NAME.Clear;
        ed_NAME.SetFocus;
        exit;
      end;
    end;

    CDSet1.Append;
    CDSet1.FieldByName('ID').Value := CDSetnm.FieldByName('ID').Value;
    CDSet1.FieldByName('NM').Value := CDSetnm.FieldByName('NM').Value;

    if CDSetnm.FieldByName('JOBTYPE_CD').AsString <> '' then
      CDSet1.FieldByName('JOBTYPE_CD').Value := Trim(CDSetnm.FieldByName('JOBTYPE_CD').Value);

    if CDSetnm.FieldByName('POSRK_CD').AsString <> '' then
      CDSet1.FieldByName('POSRK_CD').Value   := Trim(CDSetnm.FieldByName('POSRK_CD').Value);

    if CDSetnm.FieldByName('DEPT_CD').AsString <> '' then
      CDSet1.FieldByName('DEPT_CD').Value    := Trim(CDSetnm.FieldByName('DEPT_CD').Value);

    if CDSetnm.FieldByName('COST_UNT_CD').AsString <> '' then
      CDSet1.FieldByName('COST_UNT_CD').Value:= Trim(CDSetnm.FieldByName('COST_UNT_CD').Value);

    CDSet1.FieldByName('REAPP_CLS').Value  := 'N';
    CDSet1.FieldByName('DTE').Value        := DateToStr2(DTP1.Date);

    //--------------------------------------------------------------------------
    // Description	: 간호사특근사항테이블을 조회한다.
    // Relational Table: GASPWRKT
    //--------------------------------------------------------------------------
    CDSet2.SQL.Clear;
    sString := ' SELECT N_CARRYOVER FROM GASPWRKT '
              +' WHERE DTE = (SELECT MAX(DTE) FROM GASPWRKT '
              +'              WHERE ID = ''' + CDSet1.FieldByName('ID').AsString + ''' ) '
              +' AND ID = ''' + CDSet1.FieldByName('ID').AsString + ''' ';
    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    if not CDSet2.IsEmpty then
    begin
      if CDSet2.FieldByName('N_CARRYOVER').AsString <> '' then
        CDSet1.FieldByName('N_CARRYOVER').Value    := Trim(CDSet2.FieldByName('N_CARRYOVER').AsString);

      if CDSet2.FieldByName('N_CARRYOVER').AsString <> '' then
        CDSet1.FieldByName('Ca_N_CARRYOVER').Value := Trim(CDSet2.FieldByName('N_CARRYOVER').AsString);

      if CDSet2.FieldByName('N_CARRYOVER').AsString <> '' then
        CDSet1.FieldByName('N_CARRY').Value        := Trim(CDSet2.FieldByName('N_CARRYOVER').AsString);
    end;

    dbgd_List.SelectedIndex := 5;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9740S.CDSet1OTChange(Sender: TField);
begin
  if Frac(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat) = 0 then
    CDSet1.FieldByName('N_CARRYOVER').AsString:= ''
  else
    CDSet1.FieldByName('N_CARRYOVER').AsString:= FloatToStr(Frac(CDSet1.FieldByName('CLT_SUMCARRY').AsFloat));
end;

procedure TGA9740S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    CDSet1.FieldByName('EDIT_ID').Value := s_UserID;
    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;

    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GASPWRKT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GASPWRKT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9740S.CDSet1BeforeDelete(DataSet: TDataSet);
var
  iResult : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GASPWRKT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9740S.ed_NAMEChange(Sender: TObject);
begin
  if Length(Trim(ed_NAME.Text)) = 0 then
    ed_ID.Clear;
end;

procedure TGA9740S.ed_NAMEKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
  if CDSet1.Active = False then
  begin
    ShowMessage('조회작업을 먼저 하십시오 !');
    Exit;
  end;

  if (Key = VK_Return) then
  begin
    if (Length(Trim(ed_NAME.Text)) = 0) then
    begin
      ShowMessage('성명을 입력후 Enter키를 누르십시오.!');
      ed_NAME.SetFocus;
      exit;
    end;

    Try
      Screen.Cursor := crHourGlass;

      GA1001S := TGA1001S.Create(Self);
      GA1001S.CDSetnm.Close;
      GA1001S.CDSetnm.SQL.Clear;

      sString := ' SELECT '
                +'    ID,	        '    //*Y*/	/*개인번호*/
                +'    NM,		      '    //*성명*/
                +'    SSN,		    '    //*주민등록번호*/
                +'    JOBTYPE_CD,	'    //*현재직종코드*/
                +'    POSRK_CD,	  '    //*현재직급코드*/
                +'    DEPT_CD,    '
                +'    RET_DTE     '
                +' FROM GAINSAMT   '
                +' WHERE NM LIKE ''' + Trim(ed_NAME.Text)+'%'''
                +' AND DEPT_CD = ''NU'' ';

      GA1001S.CDSetnm.SQL.Text := sString;
      GA1001S.CDSetnm.Open;

      if GA1001S.CDSetnm.IsEmpty then
      begin
        ShowMessage('동일명이 없습니다 !');
        GA1001S.Free;
        Exit;
      end;

      //동명이인이 없을경우 조회한다
      if ( GA1001S.CDSetnm.RecordCount = 1 ) then
      begin
        ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
        Exit;
      end;
      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text      := GA1001S.CDSetnm.FieldByName('ID').AsString;
        ed_NAME.Text    := GA1001S.CDSetnm.FieldByName('NM').AsString;
        GA1001S.Free;
      end;

    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA9740S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
begin
  if CDSet1.IsEmpty then   exit;

  CDSToExcel(CDSet1);
end;

procedure TGA9740S.dbgd_ListDblClick(Sender: TObject);
begin
  if CDSet1.IsEmpty then
    Exit;

  Try
    Screen.Cursor := crHourGlass;

    if GA1000S = nil then
    begin
      GA1000S := TGA1000S.create(Application); //인사기본정보화면을 활성화

      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.show;
    end
    else
    begin
      GA1000S.WindowState := wsNormal;

      GA1000S.CDSetnm.Active:= False;
      GA1000S.ed_ID.Text := CDSet1.FieldByName('ID').AsString;
      GA1000S.bbt_findClick(Sender);
      GA1000S.Show;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
