unit GB0200T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, ExtCtrls, DBCtrls, Buttons, DB, ADODB, Grids, DBGrids,
  ComCtrls;

type
  TGB0200S = class(TForm)
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Panel3: TPanel;
    DataSource1: TDataSource;
    DBGrid1: TDBGrid;
    CDSet1: TADOQuery;
    BitBtn5: TBitBtn;
    BitBtn6: TBitBtn;
    BitBtn1: TBitBtn;
    Panel4: TPanel;
    dblcbx_Dept_Cd: TDBLookupComboBox;
    Edit_id: TEdit;
    bbt_Query: TBitBtn;
    rg_Sele_Cond: TRadioGroup;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    Label3: TLabel;
    Edit3: TEdit;
    Label4: TLabel;
    Edit4: TEdit;
    Label5: TLabel;
    Edit5: TEdit;
    Label6: TLabel;
    Edit6: TEdit;
    RadioGroup1: TRadioGroup;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1WK_CLS: TStringField;
    CDSet1DEPT_CD: TStringField;
    CDSet1RET_DTE: TStringField;
    CDSet1JOBNAME: TStringField;
    CDSet1POSRKNAME: TStringField;
    CDSet1DEPTNAME: TStringField;
    CDSet1WKOPS: TStringField;
    CDSet2: TADOQuery;
    CDSet1PASSWD: TStringField;
    CDSet1WKPERS: TStringField;
    CDSet1TRT_DEPT: TStringField;
    CDSet1HOSPI_CLS: TStringField;
    CDSet1GROUP_L: TStringField;
    CDSet1GROUP_S: TStringField;
    CDSet1WK_GRD: TStringField;
    CDSet1NURSE_LVL: TStringField;
    CDSet1NURSE_DEPT: TStringField;
    CDSet1PTR_YN: TStringField;
    CDSet1CLNC_ACT_YN: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1DIS_SEQ: TIntegerField;
    CDSet1LST_UP_DTE: TDateTimeField;
    CDSet1OPCTRLYN: TStringField;
    CDSet1ANTICTRLYN: TStringField;
    CDSet1COMMYN: TStringField;
    CDSet1GRP_UPDTE: TStringField;
    CDSet1GRP_UPUSR: TStringField;
    CDSet2ID: TStringField;
    CDSet2NM: TStringField;
    CDSet2JOBTYPE_CD: TStringField;
    CDSet2POSRK_CD: TStringField;
    CDSet2COST_UNT_CD: TStringField;
    CDSet2DEPT_CD: TStringField;
    CDSet2RET_DTE: TStringField;
    CDSet2PWD: TStringField;
    Memo1: TMemo;
    procedure rg_Sele_CondClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure BitBtn6Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure Edit1KeyPress(Sender: TObject; var Key: Char);
    procedure CDSet1BeforePost(DataSet: TDataSet);
    procedure CDSet1NewRecord(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure Edit3KeyPress(Sender: TObject; var Key: Char);
    procedure BitBtn5Click(Sender: TObject);
    procedure Edit3Change(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
  private
    { Private declarations }
    iResult : String;
    procedure CDDataSet_CDSet1_Open_Procedure(ID,DEPT_CD,NM : String);
    procedure CDDataSet_CDSet2_Open_Procedure(ID,NM : String);
  public
    { Public declarations }
  end;

var
  GB0200S: TGB0200S;

implementation

uses GBDMT, GASPLHT, PCLASS2;

{$R *.dfm}

procedure TGB0200S.rg_Sele_CondClick(Sender: TObject);
begin
  if rg_Sele_Cond.ItemIndex = 0 then
  begin
    dblcbx_Dept_Cd.Visible := True;
    Edit_id.Visible := False;
  end
  else
  begin
    dblcbx_Dept_Cd.Visible := False;
    Edit_id.Visible := True;
  end
end;

procedure TGB0200S.bbt_QueryClick(Sender: TObject);
begin
  if rg_Sele_Cond.ItemIndex = 0 then
  begin
    if Trim(dblcbx_Dept_Cd.Text) <> '' then
      CDDataSet_CDSet1_Open_Procedure('',Trim(dblcbx_Dept_Cd.KeyValue),'')
    else
      CDDataSet_CDSet1_Open_Procedure('','','');
  end
  else if rg_Sele_Cond.ItemIndex = 1 then
    CDDataSet_CDSet1_Open_Procedure(Trim(Edit_id.Text),'','')
  else
    CDDataSet_CDSet1_Open_Procedure('','',Trim(Edit_id.Text));
end;


procedure TGB0200S.CDDataSet_CDSet1_Open_Procedure(ID,DEPT_CD,NM : String);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    with CDSet1 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT ID,A.NM,JOBTYPE_CD,POSRK_CD,COST_UNT_CD,A.DEPT_CD,RET_DTE,PASSWD,B.* FROM GAINSAMT A,CCUSERMT B ');
      Sql.Add(' WHERE A.ID = B.WKPERS  ');
      if Trim(ID) <> '' then
      Sql.Add('   AND ID = ' + '''' + Trim(ID) + ''' ');
      if Trim(NM) <> '' then
      Sql.Add('   AND A.NM LIKE ' + '''' + Trim(NM) + '%'' ');
      if Trim(DEPT_CD) <> '' then
      Sql.Add('   AND A.DEPT_CD = ' + '''' + Trim(DEPT_CD) + ''' ');
      //memo1.Text := '';
      //memo1.Text := Sql.Text;
      Open;
    end;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;


procedure TGB0200S.BitBtn6Click(Sender: TObject);
begin
  Close;
end;

procedure TGB0200S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB0200S := Nil;
  Action := CaFree;
end;

procedure TGB0200S.CDSet1CalcFields(DataSet: TDataSet);
begin
  if DataSet.RecordCount > 0 then
  begin
    if Trim(DataSet.FieldByName('WK_CLS').AsString) = 'A' then
      DataSet.FieldByName('WKOPS').AsString := '전체'
    else
      DataSet.FieldByName('WKOPS').AsString := '조회';
  end;
end;

procedure TGB0200S.FormShow(Sender: TObject);
begin
  if GBDMS.Lockup_Query.Active = False then GBDMS.Lockup_Query.Active := True;
  if GBDMS.CDSet098.Active = False then GBDMS.CDSet098.Active := True;
  //CDDataSet_CDSet1_Open_Procedure('','','');
end;

procedure TGB0200S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.Lockup_Query.Active = True then GBDMS.Lockup_Query.Active := False;
  if GBDMS.CDSet098.Active = True then GBDMS.CDSet098.Active := False;
end;

procedure TGB0200S.CDDataSet_CDSet2_Open_Procedure(ID,NM : String);
begin
  Try
    GASPLHS := TGASPLHS.create(Application);
    GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
    GASPLHS.Show;
    GASPLHS.Refresh;
    with CDSet2 do
    begin
      Sql.Clear;
      Sql.Add(' SELECT A.ID ID,A.NM NM,JOBTYPE_CD,POSRK_CD,COST_UNT_CD,A.DEPT_CD DEPT_CD,A.RET_DTE RET_DTE,A.PWD PWD FROM GAINSAMT A,CCUSERMT B ');
      Sql.Add(' WHERE A.ID = B.WKPERS  ');
      if Trim(ID) <> '' then
      Sql.Add('   AND A.ID = ' + '''' + Trim(ID) + ''' ');
      if Trim(NM) <> '' then
      Sql.Add('   AND A.NM LIKE ' + '''' + Trim(NM) + '%'' ');
      //memo1.Text := '';
      //memo1.Text := Sql.Text;
      Open;
    end;
  Finally
    GASPLHS.Hide;
    GASPLHS.Free;
  end;
end;


procedure TGB0200S.Edit1KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    CDDataSet_CDSet2_Open_Procedure(Trim(Edit1.Text),Trim(Edit2.Text));
    if CDSet2.RecordCount > 0 then
    begin
      if MessageDlg( '급여 관련 권한을 추가하시겠습니까?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
         Exit;
      CDSet1.Append;
    end;
  end;
end;

procedure TGB0200S.CDSet1BeforePost(DataSet: TDataSet);
begin
  if CDSet1.State in [DSInsert,DsEdit] then
  begin
    DataSet.FieldByName('OPCTRLYN').AsString := 'N';
    DataSet.FieldByName('ANTICTRLYN').AsString := 'N';
    DataSet.FieldByName('LST_UP_DTE').AsDateTime := Now;
    if RadioGroup1.ItemIndex = 0 then
      DataSet.FieldByName('WK_CLS').AsString := 'A'
    else
      DataSet.FieldByName('WK_CLS').AsString := 'N';
    //DataSet.FieldByName('RET_DT').AsString := Trim(CDSet2.FieldByName('RET_DTE').AsString);
    if Trim(Edit3.Text) <> '' then
      DataSet.FieldByName('PASSWD').AsString := Edit3.Text;
{    if CDSet1.State in [dsInsert] then
         iResult := FAllTableFieldInsertQuery_I(CDSet1,'CCUSERMT')
    else if CDSet1.State in [dsEdit] then
         iResult := FAllTableFieldUpDateQuery_I(CDSet1,'CCUSERMT');
    if iResult <> 'OK' then  CDSet1.Cancel;
}    
  end;
end;

procedure TGB0200S.CDSet1NewRecord(DataSet: TDataSet);
begin
    DataSet.FieldByName('WKPERS').AsString := CDSet2.FieldByName('ID').AsString;
    DataSet.FieldByName('ID').AsString := CDSet2.FieldByName('ID').AsString;
    DataSet.FieldByName('NM').AsString := CDSet2.FieldByName('NM').AsString;
    DataSet.FieldByName('DEPT_CD').AsString := CDSet2.FieldByName('DEPT_CD').AsString;
    DataSet.FieldByName('TRT_DEPT').AsString := CDSet2.FieldByName('DEPT_CD').AsString;
    DataSet.FieldByName('PASSWD').AsString := CDSet2.FieldByName('PWD').AsString;
end;

procedure TGB0200S.BitBtn1Click(Sender: TObject);
begin
  if CDSet1.State in [DsInsert,DsEdit] then
  begin
    CDSet1.Post;
  end;
end;

procedure TGB0200S.DBGrid1DblClick(Sender: TObject);
begin
  if CDSet1.RecordCount > 0 then
  begin
    Edit1.Text := CDSet1.FieldValues['ID'];
    Edit2.Text := CDSet1.FieldValues['NM'];
    Edit3.Text := CDSet1.FieldValues['PASSWD'];
    Edit4.Text := CDSet1.FieldValues['JOBNAME'];
    Edit5.Text := CDSet1.FieldValues['POSRKNAME'];
    Edit6.Text := CDSet1.FieldValues['DEPTNAME'];
  end;
end;

procedure TGB0200S.Edit3KeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    If CDSet1.Active = False then
    begin
      Showmessage('먼저 개인번호를 선택하시기 바랍니다.');
      exit;
    end;
    if Trim(Edit3.Text) <> '' then
      CDSet1.FieldByName('PASSWD').AsString := Edit3.Text;
  end;
end;

procedure TGB0200S.BitBtn5Click(Sender: TObject);
begin
  if MessageDlg( '급여 관련 권한을 삭제하시겠습니까?',
                 mtConfirmation, [mbYes, mbNo], 0) = mrNo then
    Exit;
  iResult := FAllTableFieldDeleteQuery_I(CDSet1,'CCUSERMT');
  if iResult = 'OK' then CDSet1.Delete;
end;

procedure TGB0200S.Edit3Change(Sender: TObject);
begin
  CDSet1.Edit;
end;

procedure TGB0200S.RadioGroup1Click(Sender: TObject);
begin
  CDSet1.Edit;
end;

end.
