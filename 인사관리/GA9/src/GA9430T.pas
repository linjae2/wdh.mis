//------------------------------------------------------------------------------
// 프로그램명 : 주차차량 쿠폰판매현황 조회(GA9430S)
// 서버명     :
// 개발일자   : 2004.06.
// 개발자     : 박정구
//------------------------------------------------------------------------------

unit GA9430T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Db, DBClient, ComCtrls, DBGrids,
  DBCtrls, Mask, Variants, ADODB;

type
  TGA9430S = class(TForm)
    Panel2: TPanel;
    DS2: TDataSource;
    DBGrid1: TDBGrid;
    Label12: TLabel;
    Label3: TLabel;
    cbb_Dept: TComboBox;
    DBLCBox099: TDBLookupComboBox;
    DTP3: TDateTimePicker;
    DTP4: TDateTimePicker;
    dblcbx_POSRK_CD: TDBLookupComboBox;
    Label2: TLabel;
    Label4: TLabel;
    Label1: TLabel;
    Label5: TLabel;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Bevel1: TBevel;
    Panel3: TPanel;
    Bevel2: TBevel;
    Panel4: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    DS1: TDataSource;
    DBNavigator1: TDBNavigator;
    pl_Wait2: TPanel;
    Label17: TLabel;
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
    CDSet2DTE: TStringField;
    CDSet2Ca_NO: TIntegerField;
    CDSet1: TADOQuery;
    CDSet2NO: TBCDField;
    CDSet2CNT: TStringField;
    CDSet1CNTCUM: TIntegerField;
    CDSet1CNTAMT: TIntegerField;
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
    procedure DTP3Change(Sender: TObject);
    procedure DTP4Change(Sender: TObject);
    procedure dblcbx_POSRK_CDClick(Sender: TObject);
    procedure cbb_DeptChange(Sender: TObject);
  private
    gb_cnt : Integer;
    gb_DTE : String;
    st_DeptCd : TStringList;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GA9430S: TGA9430S;

implementation
uses mUtils, GADMCOT, GA9430B;

{$R *.DFM}

procedure TGA9430S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  st_DeptCd.Destroy;
  GA9430S := nil;
  Action := caFree;
end;

procedure TGA9430S.bbt_closeClick(Sender: TObject);
begin
  GA9430S.Close;
  GA9430S.Free;
end;

procedure TGA9430S.FormCreate(Sender: TObject);
begin
  Try
    Screen.Cursor := crHourGlass;

    st_DeptCd := TStringList.Create;

    with GADMCOS do
    begin
      CDSet005.Active := False;
      CDSet005.Active := True;

      CDSet007.Active := False;
      CDSet007.Active := True;

      CDSet_Sysdate.Active := False;
      CDSet_Sysdate.Active := True;

      DTP3.Date := kcMonthFirstDate(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
      DTP4.Date := kcMonthLastDate(CDSet_Sysdate.FieldByName('SYS_DATE').Value);
    end;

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

  finally
    Screen.Cursor := crDefault;
  end
end;

procedure TGA9430S.bbt_findClick(Sender: TObject);
var
  sString : String;
begin
  try
    pl_Wait2.Visible := True;
    Application.ProcessMessages;

    Screen.Cursor := crSqlWait;
    CDSet2.Active:= False;

    //--------------------------------------------------------------------------
    //	RPC Name	: gaa_sel_GAVEHCLT9430					|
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
              +'    B.INTEL		INTEL,              '
              +'    ISNULL(C.CNT, ''0'')	CNT,    '
              +'    C.NO		NO,                   '
              +'    C.DTE		DTE                   '
              +' FROM GAVEHCLT A, GAINSAMT B, GAVEHCMT C '
              +' WHERE A.ID *= B.ID               ';

    if ( DateToStr2(DTP3.Date) <> '') And ( DateToStr2(DTP4.Date) <> '' ) then
      sString := sString + ' AND C.DTE BETWEEN ''' + DateToStr2(DTP3.Date) + ''' AND ''' + DateToStr2(DTP4.Date) + ''' ';
    if dblcbx_POSRK_CD.Text <> '' then
      sString := sString + ' AND B.POSRK_CD = ''' + dblcbx_POSRK_CD.KeyValue + ''' ';
    if DBLCBox099.Text <> '' then
      sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';

    sString := sString + ' AND A.CAR_REGNO = C.CAR_REGNO ';
    sString := sString + ' ORDER BY C.DTE, C.NO DESC, CONVERT(INTEGER, A.CAR_REGNO)';

    CDSet2.SQL.Text := sString;
    CDSet2.Open;

    if CDSet2.IsEmpty then
    begin
      Screen.Cursor := crDefault;
      ShowMessage('자료가 없습니다 !');
    end;

    sString := '';
    CDSet1.Close;
    CDSet1.SQL.Clear;

    sString := ' SELECT  '
              +'    SUM(CONVERT(INTEGER, CNT)) CNTCUM	, '
              +'    SUM(ISNULL(CONVERT(INTEGER,CNT),0)*1000) CNTAMT '
              +' FROM GAVEHCLT A, GAINSAMT B, GAVEHCMT C '
              +' WHERE A.ID *= B.ID ';
    if ( DateToStr2(DTP3.Date) <> '') And ( DateToStr2(DTP4.Date) <> '' ) then
      sString := sString + ' AND C.DTE BETWEEN ''' + DateToStr2(DTP3.Date) + ''' AND ''' + DateToStr2(DTP4.Date) + ''' ';
    if dblcbx_POSRK_CD.Text <> '' then
      sString := sString + ' AND B.POSRK_CD = ''' + dblcbx_POSRK_CD.KeyValue + ''' ';
    if DBLCBox099.Text <> '' then
      sString := sString + ' AND B.DEPT_CD = ''' + DBLCBox099.KeyValue + ''' ';

    sString := sString + ' AND A.CAR_REGNO *= C.CAR_REGNO ';

    CDSet1.SQL.Text := sString;
    CDSet1.Open;

  finally
    Screen.Cursor := crDefault;
    pl_Wait2.Visible := False;
  end;
end;

procedure TGA9430S.CDSet2CalcFields(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ID').AsString) > 0 then
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('INSA_NM').AsString;
  end
  else
  begin
    DataSet.FieldByName('CA_NM').AsString := DataSet.FieldByName('NM').AsString;
  end;
  if DataSet.FieldByName('DTE').AsString <> gb_DTE then
  begin
    gb_DTE := DataSet.FieldByName('DTE').AsString;
    gb_cnt := 1;
  end;
  DataSet.FieldByName('Ca_NO').AsInteger := gb_cnt;
  inc(gb_cnt);
end;

procedure TGA9430S.dblcbx_POSRK_CDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_DELETE then
    dblcbx_POSRK_CD.KeyValue := '';
end;

procedure TGA9430S.DBLCBox099Enter(Sender: TObject);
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

procedure TGA9430S.cbb_DeptExit(Sender: TObject);
begin
  if cbb_Dept.ItemIndex >= 0 then
    DBLCBox099.KeyValue := st_DeptCD[cbb_Dept.ItemIndex]
  else
    DBLCBox099.KeyValue := '';
  cbb_Dept.Visible := False;
  DBLCBox099.Visible := True;
end;

procedure TGA9430S.cbb_DeptKeyPress(Sender: TObject; var Key: Char);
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

procedure TGA9430S.bbt_PreviewClick(Sender: TObject);
begin
  if (CDSet2.Active = False) or (CDSet2.IsEmpty) then
  begin
     ShowMessage(' OCS:<안내> 데이터가 존재하지 않습니다.' + #13
               + '데이터를 조회하신후 인쇄버튼을 누르세요!');
     Exit;
  end;

  Try
    Screen.Cursor := crHourGlass ;//모래시계시작

    GA9430R := TGA9430R.create(Application);

    GA9430R.QRLabel14.Caption := InsertBar(DateToStr2(DTP3.Date));
    GA9430R.QRLabel16.Caption := InsertBar(DateToStr2(DTP4.Date));

    if dblcbx_POSRK_CD.Text = '' then
      GA9430R.QRLabel20.Caption := '전체'
    else
      GA9430R.QRLabel20.Caption := dblcbx_POSRK_CD.Text;

    if DBLCBox099.Text = '' then
      GA9430R.QRLabel3.Caption := '전체'
    else
      GA9430R.QRLabel3.Caption := DBLCBox099.Text;

    GA9430R.QRLabelDate.Caption := GADMCOS.CDSet_Sysdate.FieldByName('SYS_Y').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_M').Value
                                +'-'+GADMCOS.CDSet_Sysdate.FieldByName('SYS_D').Value;
    if (Sender as TBitBtn).Tag = 1 then
    begin
      Screen.Cursor := crDefault ;//모래시계끝
      GA9430R.QuickRep1.Preview;
    end
    else if (Sender as TBitBtn).Tag = 2 then
      GA9430R.QuickRep1.Print;

    GA9430R.Free;

  finally
    Screen.Cursor := crDefault ;//모래시계끝
  end;
end;

procedure TGA9430S.DTP3Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  if CDSet2.Active then
    CDSet2.Active := False;
end;

procedure TGA9430S.DTP4Change(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  if CDSet2.Active then
    CDSet2.Active := False;
end;

procedure TGA9430S.dblcbx_POSRK_CDClick(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  if CDSet2.Active then
    CDSet2.Active := False;
end;

procedure TGA9430S.cbb_DeptChange(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  if CDSet2.Active then
    CDSet2.Active := False;
end;

end.
