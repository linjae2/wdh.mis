//------------------------------------------------------------------------------
// 프로그램명 : 주차차량 현황조회(GA9410S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9410T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Db, DBClient, ComCtrls, DBGrids,
  DBCtrls, Variants,  ADODB;

type
  TGA9410S = class(TForm)
    Panel2: TPanel;
    cbb_CAR: TComboBox;
    Label1: TLabel;
    chkbx_REGDATE: TCheckBox;
    DTP3: TDateTimePicker;
    Label12: TLabel;
    DTP4: TDateTimePicker;
    chkbx_DUEDATE: TCheckBox;
    DTP1: TDateTimePicker;
    Label5: TLabel;
    DTP2: TDateTimePicker;
    DS2: TDataSource;
    DBGrid1: TDBGrid;
    Label3: TLabel;
    cbb_Dept: TComboBox;
    DBLCBox099: TDBLookupComboBox;
    Label2: TLabel;
    dblcbx_POSRK_CD: TDBLookupComboBox;
    DBNavigator1: TDBNavigator;
    pl_Wait2: TPanel;
    Label20: TLabel;
    Animate1: TAnimate;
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
    Panel1: TPanel;
    bbt_close: TBitBtn;
    bbt_find: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_print: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_closeClick(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure CDSet2CalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure dblcbx_POSRK_CDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBLCBox099Enter(Sender: TObject);
    procedure cbb_DeptExit(Sender: TObject);
    procedure cbb_DeptKeyPress(Sender: TObject; var Key: Char);
    procedure bbt_PreviewClick(Sender: TObject);
  private
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9410S: TGA9410S;

implementation
uses mUtils, GADMCOT, GA9410B;

{$R *.DFM}

procedure TGA9410S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  st_DeptCd.Destroy;
  GA9410S := nil;
  Action := caFree;
end;

procedure TGA9410S.bbt_closeClick(Sender: TObject);
begin
  GA9410S.Close;
  GA9410S.Free;
end;

procedure TGA9410S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  try
    Screen.Cursor := crSqlWait;
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCLT9410					|
    //	Description	: 차량테이블을 조회한다.				|
    //	Relational Table: GAVEHCLT						|
    //--------------------------------------------------------------------------
    CDSet2.Close;
    CDSet2.SQL.Clear;
    
    sString := ' SELECT                           '
              +'    A.CAR_REGNO	CAR_REGNO,        '
              +'    A.ID		ID,                   '
              +'    A.CAR_NO	CAR_NO,             '
              +'    A.CAR_TYPE_NM	CAR_TYPE_NM,    '
              +'    A.CAR_COLOR	CAR_COLOR,        '
              +'    A.NM		NM,                   '
              +'    A.NEMP_DEPT_NM	NEMP_DEPT_NM, '
              +'    A.NEMP_SSN	NEMP_SSN,         '
              +'    A.NEMP_TEL	NEMP_TEL,         '
              +'    A.REGDTE	REGDTE,             '
              +'    A.DUE_DTE	DUE_DTE,            '
              +'    A.EDIT_DTE	EDIT_DTE,         '
              +'    A.EDIT_ID	EDIT_ID,            '
              +'    B.JOBTYPE_CD	JOBTYPE_CD,     '
              +'    B.POSRK_CD	POSRK_CD,         '
              +'    B.DEPT_CD	DEPT_CD,            '
              +'    B.NM		INSA_NM,              '
              +'    B.SSN		INSA_SSN,             '
              +'    B.INTEL		INTEL               '
              +' FROM GAVEHCLT A, GAINSAMT B      '
              +' WHERE A.ID *= B.ID               ';
    if chkbx_DUEDATE.Checked then
      sString := sString + ' AND A.DUE_DTE BETWEEN ''' + DateToStr2(DTP1.Date) + ''' AND ''' + DateToStr2(DTP2.Date) + ''' ';
    if chkbx_REGDATE.Checked then
      sString := sString + ' AND A.REGDTE BETWEEN ''' + DateToStr2(DTP3.Date) + ''' AND ''' + DateToStr2(DTP4.Date) + ''' ';
    if cbb_CAR.ItemIndex = 1 then
      sString := sString + ' AND SUBSTRING(A.CAR_REGNO,1,1) = ''7'' '
    else if cbb_CAR.ItemIndex = 2 then
      sString := sString + ' AND SUBSTRING(A.CAR_REGNO,1,1) = ''1'' '
    else if cbb_CAR.ItemIndex = 3 then
      sString := sString + ' AND SUBSTRING(A.CAR_REGNO,1,1) = ''4'' '
    else if cbb_CAR.ItemIndex = 4 then
      sString := sString + ' AND SUBSTRING(A.CAR_REGNO,1,1) = ''3'' ';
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

procedure TGA9410S.CDSet2CalcFields(DataSet: TDataSet);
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

procedure TGA9410S.FormCreate(Sender: TObject);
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

    with GADMCOS do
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

  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TGA9410S.dblcbx_POSRK_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    dblcbx_POSRK_CD.KeyValue := '';
end;

procedure TGA9410S.DBLCBox099Enter(Sender: TObject);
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

procedure TGA9410S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex]
  else
    DBLCBox099.KeyValue := '';

  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA9410S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA9410S.bbt_PreviewClick(Sender: TObject);
begin
  if (CDSet2.Active = False) or (CDSet2.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9410R := TGA9410R.create(Application);
    GA9410R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault;
      GA9410R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA9410R.QuickRep1.Print;

    GA9410R.Free;

  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
