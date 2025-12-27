//------------------------------------------------------------------------------
// 프로그램명 : 주차차량 관리(GA9400S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9400T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Mask, ComCtrls, Db, DBClient, Grids, DBGrids,
  DBCtrls, Variants, ADODB;

type
  TGA9400S = class(TForm)
    Panel1: TPanel;
    bbt_delete: TBitBtn;
    bbt_close: TBitBtn;
    bbt_save: TBitBtn;
    Panel2: TPanel;
    Label1: TLabel;
    chkbx1: TCheckBox;
    bbt_input: TBitBtn;
    BitBtn1: TBitBtn;
    DS1: TDataSource;
    pl_Input: TPanel;
    Label10: TLabel;
    Label11: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label84: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    dbed_NEMP_TEL: TDBEdit;
    dbed_NEMP_SSN: TDBEdit;
    dbed_NEMP_DEPT_NM: TDBEdit;
    dbed_REGDTE: TDBEdit;
    dbed_DUE_DTE: TDBEdit;
    dbed_JOBTYPE: TDBEdit;
    dbed_POSRK: TDBEdit;
    dbed_INSADEPT: TDBEdit;
    dbed_SSN: TDBEdit;
    dbed_TEL: TDBEdit;
    dbed_CAR_TYPE_NM: TDBEdit;
    dbed_CAR_COLOR: TDBEdit;
    DSnm: TDataSource;
    DS2: TDataSource;
    Label81: TLabel;
    dbed_INSANM: TDBEdit;
    Bevel1: TBevel;
    Label2: TLabel;
    dbed_CAR_NO: TDBEdit;
    bbt_Clear: TBitBtn;
    Panel3: TPanel;
    Label5: TLabel;
    Label12: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    cbb_Dept: TComboBox;
    DBLCBox099: TDBLookupComboBox;
    cbb_CAR: TComboBox;
    chkbx_REGDATE: TCheckBox;
    DTP3: TDateTimePicker;
    DTP4: TDateTimePicker;
    chkbx_DUEDATE: TCheckBox;
    DTP1: TDateTimePicker;
    DTP2: TDateTimePicker;
    dblcbx_POSRK_CD: TDBLookupComboBox;
    DBGrid1: TDBGrid;
    Panel12: TPanel;
    Bevel2: TBevel;
    bbt_Find2: TBitBtn;
    ComboBox1: TComboBox;
    pl_Wait2: TPanel;
    Label20: TLabel;
    Animate1: TAnimate;
    CDSetnm: TADOQuery;
    CDSetnmID: TStringField;
    CDSetnmNM: TStringField;
    CDSetnmDEPT_CD: TStringField;
    CDSetnmLu_DEPT_CD: TStringField;
    CDSetnmRET_DTE: TStringField;
    CDSetnmSSN: TStringField;
    CDSetnmJOBTYPE_CD: TStringField;
    CDSetnmPOSRK_CD: TStringField;
    CDSetnmINTEL: TStringField;
    CDSet1: TADOQuery;
    CDSet1Lu_JOBTYPE_CD: TStringField;
    CDSet1Lu_POSRK_CD: TStringField;
    CDSet1Lu_DEPT_CD: TStringField;
    CDSet1CAR_REGNO: TStringField;
    CDSet1ID: TStringField;
    CDSet1CAR_NO: TStringField;
    CDSet1CAR_TYPE_NM: TStringField;
    CDSet1CAR_COLOR: TStringField;
    CDSet1NM: TStringField;
    CDSet1NEMP_DEPT_NM: TStringField;
    CDSet1NEMP_SSN: TStringField;
    CDSet1NEMP_TEL: TStringField;
    CDSet1REGDTE: TStringField;
    CDSet1DUE_DTE: TStringField;
    CDSet1EDIT_DTE: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1EDIT_ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1INSA_NM: TStringField;
    CDSet1INSA_SSN: TStringField;
    CDSet1INTEL: TStringField;
    CDSet2: TADOQuery;
    CDSet2Lu_JOBTYPE_CD: TStringField;
    CDSet2Lu_POSRK_CD: TStringField;
    CDSet2Lu_DEPT_CD: TStringField;
    CDSet2CAR_REGNO: TStringField;
    CDSet2ID: TStringField;
    CDSet2CAR_NO: TStringField;
    CDSet2CAR_TYPE_NM: TStringField;
    CDSet2CAR_COLOR: TStringField;
    CDSet2NM: TStringField;
    CDSet2NEMP_DEPT_NM: TStringField;
    CDSet2NEMP_SSN: TStringField;
    CDSet2NEMP_TEL: TStringField;
    CDSet2REGDTE: TStringField;
    CDSet2DUE_DTE: TStringField;
    CDSet2EDIT_DTE: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2EDIT_ID: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2INSA_NM: TStringField;
    CDSet2INSA_SSN: TStringField;
    CDSet2INTEL: TStringField;
    CDSet2Ca_NM: TStringField;
    CDSet1PUBLIC_YN: TStringField;
    btn_find: TBitBtn;
    btn_CAR: TBitBtn;
    ed_ID: TEdit;
    tmp_CAR_REGNO: TADOQuery;
    tmp_CAR_REGNOCAR_REGNO: TStringField;
    dbed_CAR_REGNO: TDBEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure bbt_inputClick(Sender: TObject);
    procedure bbt_saveClick(Sender: TObject);
    procedure bbt_find2Click(Sender: TObject);
    procedure bbt_deleteClick(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure btn_CARClick(Sender: TObject);
    procedure bbt_ClearClick(Sender: TObject);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure ComboBox1Exit(Sender: TObject);
    procedure ComboBox1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure dbed_INSANMKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btn_findClick(Sender: TObject);
    procedure dbed_CAR_NOExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    db_Chk, bCar : Boolean;
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9400S: TGA9400S;

implementation

uses
    GA1001T,
    GA1300T,
    GA9401T,
    GADMCOT,
    PCLASS2,
    mUtils
    ;

{$R *.DFM}

procedure TGA9400S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   st_DeptCd.Destroy;
   GA9400S := nil;
   Action := caFree;
end;

procedure TGA9400S.bbt_closeClick(Sender: TObject);
begin
  Close;
  Free;
end;

procedure TGA9400S.FormShow(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;

    With GADMCOS.CDSet099 do
    begin
      First;
      While Not Eof do
      begin
        cbb_Dept.Items.Add(FieldByName('CODNAME').AsString);
        st_DeptCd.Add(FieldByName('CCD').AsString);
        Next;
      end;
    end;

    With GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DTP1.Date := kcMonthFirstDate(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP2.Date := kcMonthLastDate(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP3.Date := kcMonthFirstDate(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP4.Date := kcMonthLastDate(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := ' SELECT A.*, '
              +'    B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD	POSRK_CD,     '
              +'    B.DEPT_CD	DEPT_CD,        '
              +'    B.NM		INSA_NM,          '
              +'    B.SSN		INSA_SSN,         '
              +'    B.INTEL		INTEL           '
              +' FROM GAVEHCLT A, GAINSAMT B  '
              +' WHERE 1 = 2';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    dbed_INSANM.SetFocus;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9400S.BitBtn1Click(Sender: TObject);
begin
  if GA1300S = nil then
  begin
     GA1300S := TGA1300S.create(Application); //화면을 활성화
     GA1300S.show
  end
  else
  begin
    GA1300S.WindowState := wsNormal;
    GA1300S.Show;
  end;
end;

procedure TGA9400S.CDSet1NewRecord(DataSet: TDataSet);
begin
  if chkbx1.Checked then
  begin
    dbed_NEMP_TEL.Visible := True;
    dbed_NEMP_SSN.Visible := True;
    dbed_NEMP_DEPT_NM.Visible := True;
    dbed_INSADEPT.Visible := False;
    dbed_SSN.Visible := False;
    dbed_TEL.Visible := False;
    dbed_INSANM.Visible := False;
  end
  else
  begin
    dbed_NEMP_TEL.Visible := False;
    dbed_NEMP_SSN.Visible := False;
    dbed_NEMP_DEPT_NM.Visible := False;
    dbed_INSADEPT.Visible := True;
    dbed_SSN.Visible := True;
    dbed_TEL.Visible := True;
    dbed_INSANM.Visible := True;
  end;
end;

procedure TGA9400S.bbt_inputClick(Sender: TObject);
begin
  CDSet1.Append;
  dbed_INSANM.SetFocus;
end;

procedure TGA9400S.bbt_saveClick(Sender: TObject);
begin
  if Trim(dbed_CAR_REGNO.Text) = '' then
  begin
    ShowMessage('차량등록번호를 입력하십시오. !');
    dbed_CAR_REGNO.SetFocus;
    exit;
  end;

  if CDSet1.State in [dsEdit, dsInsert] then
  begin
    CDSet1.Post;
    ShowMessage('저장되었습니다 !');
    dbed_CAR_REGNO.SelectAll;
    dbed_CAR_REGNO.SetFocus;
  end;
end;

procedure TGA9400S.bbt_find2Click(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCLT9400					|
    //	Description	: 차량테이블을 조회한다.				|
    //	Relational Table: GAVEHCLT						|
    //--------------------------------------------------------------------------
    CDSet2.Active:= False;
    sString := ' select '
              +'    A.CAR_REGNO	CAR_REGNO,		    '   //*차량등록번호*/
              +'    A.ID		ID,			              '   //*직원개인번호*/
              +'    A.CAR_NO	CAR_NO,			        '   //*차량번호*/
              +'    A.CAR_TYPE_NM	CAR_TYPE_NM,		'   //*차종명*/
              +'    A.CAR_COLOR	CAR_COLOR,		    '   //*차량색상*/
              +'    A.NM		NM,			              '   //*성명*/
              +'    A.NEMP_DEPT_NM	NEMP_DEPT_NM,	'   //*비직원소속부서*/
              +'    A.NEMP_SSN	NEMP_SSN,		      '   //*비직원주민등록번호*/
              +'    A.NEMP_TEL	NEMP_TEL,		      '   //*비직원전화번호*/
              +'    A.REGDTE	REGDTE,			        '   //*등록일자*/
              +'    A.DUE_DTE	DUE_DTE,		        '   //*유효일자*/
              +'    A.EDIT_DTE	EDIT_DTE,		      '   //*수정일*/
              +'    A.EDIT_ID	EDIT_ID,            '
              +'    B.JOBTYPE_CD	JOBTYPE_CD,     '
              +'    B.POSRK_CD	POSRK_CD,         '
              +'    B.DEPT_CD	DEPT_CD,            '
              +'    B.NM		INSA_NM,              '
              +'    B.SSN		INSA_SSN,             '
              +'    B.INTEL		INTEL               '
              +'  from GAVEHCLT A, GAINSAMT B     '
              +'  where A.ID *= B.ID              ';

    if chkbx_DUEDATE.Checked then
      sString := sString + ' AND A.DUE_DTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ';
    if chkbx_REGDATE.Checked then
      sString := sString + ' AND A.REGDTE BETWEEN ''' + DateToStr2(DTP3.Date) + ''' AND ''' + DateToStr2(DTP4.Date) + ''' ';
    if cbb_CAR.ItemIndex = 1 then
      sString := sString + ' AND SUBSTRING(A.CAR_REGNO,1,1) = ''7'' '
    else if cbb_CAR.ItemIndex = 2 then
      sString := sString + ' AND SUBSTRING(A.CAR_REGNO,1,1) = ''1'' '
    else if cbb_CAR.ItemIndex = 3 then
      sString := sString + ' AND SUBSTRING(A.CAR_REGNO,1,1) = ''4'' ';
    if dblcbx_POSRK_CD.Text <> '' then
      sString := sString + ' AND B.POSRK_CD = ''' + dblcbx_POSRK_CD.KeyValue + ''' ';
    if DBLCBox099.Text <> '' then
      sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';

    sString := sString + ' ORDER BY CONVERT(INTEGER, A.CAR_REGNO)';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    if CDSet2.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      pl_Wait2.Visible := False;
      ShowMessage('자료가 없습니다 !');
    end;

  finally
    pl_Wait2.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9400S.bbt_deleteClick(Sender: TObject);
var
  iResult : String;
begin
  if CDSet1.IsEmpty then
  begin
    ShowMessage('삭제할 내용이 없습니다 !');
    Exit;
  end;

  if MessageDlg('삭제하시겠습니까 ?',mtConfirmation,[mbYes,mbNo],0) = mrNo then
    Exit;

  With CDSet1 do
  begin
   iResult := FAllTableFieldDeleteQuery_I(CDSet1,'GAVEHCLT');

   if iResult = 'OK' then CDSet1.Delete;
   dbed_CAR_REGNO.SetFocus;
  end;
end;

procedure TGA9400S.DBGrid1DblClick(Sender: TObject);
var
  sString : String;
begin
  with CDSet1 do
  begin
    if (Modified) or ( State in [dsEdit, dsInsert] ) then
    begin
        case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                       [mbYes,mbNo,mbCancel], 0 ) of
          mrYes : bbt_saveClick(Sender);
          mrCancel : Exit;
        end;
    end;

    CDSet1.Close;
    CDSet1.SQL.Clear;
    sString := ' SELECT A.*, '
              +'    B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD	POSRK_CD,     '
              +'    B.DEPT_CD	DEPT_CD,        '
              +'    B.NM		INSA_NM,          '
              +'    B.SSN		INSA_SSN,         '
              +'    B.INTEL		INTEL           '
              +' FROM GAVEHCLT A, GAINSAMT B, '
              +' (                           '
              +'   SELECT CAR_REGNO,CAR_NO,ID,NM FROM GAVEHCLT '
              +' ) C                            '
              +' WHERE A.ID *= B.ID             '
              +' AND A.CAR_REGNO = ''' + CDSet2.FieldByName('CAR_REGNO').AsString + ''' '
              +' AND A.CAR_REGNO *= C.CAR_REGNO';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    db_Chk := False;
    if Length(CDSet1.FieldByName('ID').AsString) = 0 then
    begin
      chkbx1.State := cbChecked;
      //chkbx1.Checked := True;
    end
    else
    begin
      chkbx1.State := cbUnChecked;
      //chkbx1.Checked := False;
    end;
  end;
end;

procedure TGA9400S.CDSet2CalcFields(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ID').AsString) > 0 then
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('INSA_NM').AsString;
  end
  else
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('NM').AsString;
  end;
end;

procedure TGA9400S.btn_CARClick(Sender: TObject);
var
  sString : String;
begin
  Try
    Screen.Cursor := crHourGlass;

    GA9401S := TGA9401S.Create(Self);

    bCar := False;
    if GA9401S.ShowModal = mrOK then
    begin
      ed_ID.Clear;
      ed_ID.Text := GA9401S.CDSet1.FieldByName('ID').AsString;
      bCar := True;
      
      bbt_ClearClick(Sender);
      btn_findClick(Sender);
      GA9401S.Free;
    end;
    
  finally
    Screen.Cursor := crDefault;
  end;

end;

procedure TGA9400S.bbt_ClearClick(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;

    sString := '';
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, '
              +'    B.JOBTYPE_CD	JOBTYPE_CD, '
              +'    B.POSRK_CD	POSRK_CD,     '
              +'    B.DEPT_CD	DEPT_CD,        '
              +'    B.NM		INSA_NM,          '
              +'    B.SSN		INSA_SSN,         '
              +'    B.INTEL		INTEL           '
              +'  FROM GAVEHCLT A, GAINSAMT B '
              +'  WHERE 1 = 2';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    CDSet2.Active := False;

  finally
    dbed_INSANM.SetFocus;
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9400S.DBLCBox099Enter(Sender: TObject);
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

procedure TGA9400S.ComboBox1Exit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex]
  else
    DBLCBox099.KeyValue := '';
    
  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA9400S.ComboBox1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    if Length(Trim(cbb_Dept.Text)) = 0 then
    begin
      Exit;
    end;

    if cbb_Dept.DroppedDown then
    begin
      if cbb_Dept.ItemIndex >= 0 then
      begin
        DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex];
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

procedure TGA9400S.CDSet1BeforePost(DataSet: TDataSet);
var
  iResult : String;
begin
  try
    Screen.Cursor := crHourGlass;

    GADMCOS.CDSet_Sysdate.Active := True;
    CDSet1.FieldByName('EDIT_DTE').Value := GADMCOS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
    CDSet1.FieldByName('EDIT_ID').Value := s_UserId;

    GADMCOS.CDSet_Sysdate.Active := False;
    if CDSet1.State in [DsInsert] then
      iResult := FAllTableFieldInsertQuery_I(CDSet1,'GAVEHCLT')
    else if CDSet1.State in [DsEdit] then
      iResult := FAllTableFieldUpdateQuery_I(CDSet1,'GAVEHCLT');

    if iResult <> 'OK' then CDSet1.Cancel;

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9400S.dbed_INSANMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  sString : String;
begin
  if (Key = VK_Return) then
  begin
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
                +'FROM GAINSAMT   '
                +'WHERE NM LIKE ''' + Trim(dbed_INSANM.Text) + '%''';

      GA1001S.CDSetnm.SQL.Text := sString;
      GA1001S.CDSetnm.Open;

      if GA1001S.CDSetnm.IsEmpty then
      begin
        ShowMessage('동일명이 없습니다 !');
        GA1001S.Free;
        Exit;
      end;

      if ( GA1001S.CDSetnm.RecordCount = 1 ) then
      begin
        ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
        GA1001S.Free;
        btn_findClick(Sender);
        exit;
      end;
      //동명이인이 있을 경우 화면을 띄운다
      if GA1001S.ShowModal = mrOk then
      begin
        ed_ID.Text := GA1001S.CDSetnm.FieldByName('ID').AsString;
        GA1001S.Free;
      end;

      btn_findClick(Sender);
      
    finally
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TGA9400S.btn_findClick(Sender: TObject);
var
  sString : String;
begin
  if ed_ID.Text = '' then
  begin
    ShowMessage('대상자를 조회하십시오. !');
    dbed_INSANM.SetFocus;
    exit;
  end;

  Try
    Screen.Cursor := crHourGlass;

    CDSetnm.Close;
    CDSetnm.SQL.Clear;
    sString :=  ' SELECT * FROM GAINSAMT '
               +' WHERE ID = ''' + ed_ID.Text + ''' ';
    CDSetnm.SQL.Text := sString;
    CDSetnm.Open;

    if CDSetnm.IsEmpty then
    begin
      ShowMessage('인사기본정보에 등록되지 않은 사용자입니다. !');
      Exit;
    end;

    CDSet1.Edit;
    CDSet1.FieldByName('ID').Value         := CDSetnm.FieldByName('ID').Value;
    CDSet1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value;
    CDSet1.FieldByName('POSRK_CD').Value   := CDSetnm.FieldByName('POSRK_CD').Value;
    CDSet1.FieldByName('DEPT_CD').Value    := CDSetnm.FieldByName('DEPT_CD').Value;
    CDSet1.FieldByName('NM').Value         := CDSetnm.FieldByName('NM').Value;
    CDSet1.FieldByName('INTEL').Value      := CDSetnm.FieldByName('INTEL').Value;
    CDSet1.FieldByName('INSA_SSN').Value   := CDSetnm.FieldByName('SSN').Value;

    sString := '';
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT A.*, '
               +'    B.JOBTYPE_CD	JOBTYPE_CD, '
               +'    B.POSRK_CD	POSRK_CD,     '
               +'    B.DEPT_CD	DEPT_CD,      '
               +'    B.NM		    INSA_NM,      '
               +'    B.SSN		  INSA_SSN,     '
               +'    B.INTEL		INTEL         '
               +' FROM GAVEHCLT A, GAINSAMT B, '
               +' (                           '
               +'   SELECT CAR_REGNO,CAR_NO,ID,NM FROM GAVEHCLT '
               +' ) C                            '
               +' WHERE A.ID *= B.ID             '
               +' AND A.ID = ''' + ed_ID.Text + ''' '
               +' AND A.CAR_REGNO *= C.CAR_REGNO';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

    bbt_find2Click(Sender);

    if bCar then  // 등록차량조회에는 차량번호가 등록되어있어 굳이 sql를 탈 필요가 없다.
    begin
      bCar := False;
      exit;
    end;  

    if Not CDSet1.IsEmpty then
      Exit;

    if MessageDlg('등록되지 않은 차량입니다'+#13+'신규입력하시겠습니까 ?',
        mtConfirmation,[mbYes,mbNo],0) = mrYes then
    begin
      tmp_CAR_REGNO.Active := False;
      tmp_CAR_REGNO.Active := True;

      CDSet1.Append;
      CDSet1.FieldByName('ID').Value         := CDSetnm.FieldByName('ID').Value;
      CDSet1.FieldByName('NM').Value         := CDSetnm.FieldByName('NM').Value;
      CDSet1.FieldByName('JOBTYPE_CD').Value := CDSetnm.FieldByName('JOBTYPE_CD').Value;
      CDSet1.FieldByName('POSRK_CD').Value   := CDSetnm.FieldByName('POSRK_CD').Value;
      CDSet1.FieldByName('DEPT_CD').Value    := CDSetnm.FieldByName('DEPT_CD').Value;
      CDSet1.FieldByName('INSA_NM').Value    := CDSetnm.FieldByName('NM').Value;
      CDSet1.FieldByName('INTEL').Value      := CDSetnm.FieldByName('INTEL').Value;
      CDSet1.FieldByName('INSA_SSN').Value   := CDSetnm.FieldByName('SSN').Value;
      CDSet1.FieldByName('CAR_REGNO').Value := tmp_CAR_REGNO.FieldByName('CAR_REGNO').Value;
    end;

  finally
    Screen.Cursor := crDefault;
  end;
end;  

procedure TGA9400S.dbed_CAR_NOExit(Sender: TObject);
var
  sString : String;
begin
{  if Trim(dbed_CAR_NO.Text) <> '' then
  begin
    Try
      Screen.Cursor := crHourGlass;

      CDSet1.Close;
      CDSet1.SQL.Clear;
      sString := ' SELECT A.*, '
                +'    B.JOBTYPE_CD	JOBTYPE_CD, '
                +'    B.POSRK_CD	POSRK_CD,     '
                +'    B.DEPT_CD	DEPT_CD,        '
                +'    B.NM		INSA_NM,          '
                +'    B.SSN		INSA_SSN,         '
                +'    B.INTEL		INTEL           '
                +' FROM GAVEHCLT A, GAINSAMT B, '
                +' (                           '
                +'   SELECT CAR_REGNO,CAR_NO,ID,NM FROM GAVEHCLT '
                +' ) C                            '
                +' WHERE A.ID *= B.ID             '
                +' AND A.CAR_NO = ''' + dbed_CAR_NO.Text + ''' '
                +' AND A.CAR_REGNO *= C.CAR_REGNO';

      CDSet1.SQL.Text := sString;
      CDSet1.Open;

      if Not CDSet1.IsEmpty then
        Exit;

      if MessageDlg('등록되지 않은 차량입니다'+#13+'신규입력하시겠습니까 ?',
         mtConfirmation,[mbYes,mbNo],0) = mrYes then
      begin
        CDSet1.Append;
        CDSet1.FieldByName('CAR_NO').Value := sString;
        dbed_CAR_REGNO.SetFocus;
      end
    end
}
end;



end.
