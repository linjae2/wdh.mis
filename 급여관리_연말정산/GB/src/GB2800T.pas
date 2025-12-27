unit GB2800T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGridEH, Spin, Mask,
  DBCtrls, Db, DBClient, ADODB;

type
  TGB2800S = class(TForm)
    bbt_Query: TBitBtn;
    DBGridEH1: TDBGridEH;
    Panel1: TPanel;
    gbx_Condition1: TGroupBox;
    DS1: TDataSource;
    bbt_Exit: TBitBtn;
    Label7: TLabel;
    cbx_Gongje: TComboBox;
    gbx_Conditon2: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    dblcbx_Hospi_Cls2: TDBLookupComboBox;
    dblcbx_Pycd2: TDBLookupComboBox;
    mskYM2: TMaskEdit;
    spbt_YM2: TSpinButton;
    cbxList2: TComboBox;
    Label4: TLabel;
    mskYM1: TMaskEdit;
    spbt_YM1: TSpinButton;
    cbxList1: TComboBox;
    Label42: TLabel;
    dblcbx_Pycd1: TDBLookupComboBox;
    Label45: TLabel;
    dblcbx_Hospi_Cls1: TDBLookupComboBox;
    rg_Jobtype: TRadioGroup;
    StatusBar1: TStatusBar;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1Lu_JikJong: TStringField;
    CDSet1Lu_JikGub: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1Lu_CostUntNm: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1PY_DT_F: TStringField;
    CDSet1J_MN: TFloatField;
    CDSet1PY_DT_T: TStringField;
    CDSet1D_MN: TFloatField;
    CDSet1Ca_Gap: TFloatField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet_List1: TADOQuery;
    CDSet_List2: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGridEH1TitleClick(Column: TColumnEH);
    procedure cbx_GongjeClick(Sender: TObject);
    procedure cbx_GongjeEnter(Sender: TObject);
    procedure mskYM1Enter(Sender: TObject);
    procedure mskYM1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spbt_YM1DownClick(Sender: TObject);
    procedure spbt_YM1UpClick(Sender: TObject);
    procedure cbxList1Change(Sender: TObject);
    procedure cbxList1Enter(Sender: TObject);
    procedure cbxList1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Hospi_Cls1Click(Sender: TObject);
    procedure dblcbx_Hospi_Cls1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Pycd1Click(Sender: TObject);
    procedure dblcbx_Pycd1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYM2Enter(Sender: TObject);
    procedure mskYM2KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure spbt_YM2DownClick(Sender: TObject);
    procedure spbt_YM2UpClick(Sender: TObject);
    procedure cbxList2Change(Sender: TObject);
    procedure cbxList2Enter(Sender: TObject);
    procedure cbxList2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Hospi_Cls2Click(Sender: TObject);
    procedure dblcbx_Hospi_Cls2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Pycd2Click(Sender: TObject);
    procedure dblcbx_Pycd2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure CDSet1CalcFields(DataSet: TDataSet);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    gJobtype : String; {직종 판단용 변수}
  public
    { Public declarations }
  end;

var
  GB2800S: TGB2800S;

implementation

uses GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB2800S.FormShow(Sender: TObject);
begin
  {system time을 급여지급년월에 현재월과 전월을 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM1.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  mskYM2.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  GBDMS.CDSet_Py_Kind.Active := True;
  GBDMS.CDSet101.Active := True;
end;

procedure TGB2800S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2800S := nil;
  Action := caFree;
end;

procedure TGB2800S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB2800S.Close;
end;

procedure TGB2800S.cbx_GongjeClick(Sender: TObject);
begin
  cbx_Gongje.SelStart:= 1;
  cbx_Gongje.SelLength:= 1;
//  bbt_QueryClick(Sender);
end;

procedure TGB2800S.cbx_GongjeEnter(Sender: TObject);
begin
  cbx_Gongje.DroppedDown := True;
end;

procedure TGB2800S.bbt_QueryClick(Sender: TObject);
var
  sDate_f:string;
  sDate_t:String;
  s_From, s_To, s_GjNm : String;
begin
     if length(cbx_Gongje.Text ) = 0 then
     begin
          ShowMessage('공제항목을 선택하십시오');
          cbx_Gongje.SetFocus;
          Exit;
     end;

     {직종판단함수 Call}
     gJobtype := JobType1Check(rg_JobType.ItemIndex);

     {비교조건1 조회일자 받아오기}
     sDate_f := fnDateChk(0,mskYM1,cbxList1,CDSet_List1);
     if sDate_f = '' Then     exit;

     {비교조건2 조회일자 받아오기}
     sDate_t := fnDateChk(0,mskYM2,cbxList2,CDSet_List2);
     if sDate_t = '' Then     exit;

     s_From := sDate_f;
     s_To   := sDate_t;
     s_GjNm := cbx_Gongje.Text;
     s_GjNm := Copy(s_GjNm,20,11);

     (*#+----------------------------------------------------------------------------+
     #|      RPC Name        : gba_sel_GBMOSALT2800                                |
     #|      Description     : 월별급여테이블의 공제액 차이를 조회한다.            |
     #|                              -GB2800T에서 필요함.                          |
     #|      Relational Table: GBMOSALT                                            |
     #+----------------------------------------------------------------------------+*)
     with CDSet1 do
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('   SELECT  /*개인번호*/    C.ID             ID,         ');
               Sql.Add('           /*성명*/        C.NM             NM,         ');
               Sql.Add('           /*주민번호*/    C.SSN            SSN,        ');
               Sql.Add('           /*직종*/        C.JOBTYPE_CD     JOBTYPE_CD, ');
               Sql.Add('           /*직급*/        C.POSRK_CD       POSRK_CD,   ');
               Sql.Add('           /*호봉*/        C.NEW_PYSTEP     NEW_PYSTEP, ');
               Sql.Add('           /*부서*/        C.COST_UNT_CD    COST_UNT_CD,');
               Sql.Add('           /*입사일자*/    C.IN_HOSPI_DT    IN_HOSPI_DT,');
               Sql.Add('           /*퇴직일자*/    C.RET_DT         RET_DT,     ');
               Sql.Add('           /*년월1*/       F.PY_DT_F        PY_DT_F,    ');
               Sql.Add('           /*년월1의 금액*/F.J_MN           J_MN,       ');
               Sql.Add('           /*년월2*/       F.PY_DT_T        PY_DT_T,    ');
               Sql.Add('           /*년월2의 금액*/F.D_MN           D_MN        ');
               Sql.Add('     FROM GBSALBCT C,                                   ');
               Sql.Add('         ( SELECT ID ,                                  ');
               Sql.Add('                  SUBSTRING(' + '''' + Trim(s_From) + ''',1,4)||''/''||SUBSTRING(' + '''' + Trim(s_From) + ''',5,2)   PY_DT_F, ');
               Sql.Add('                  J_MN ,                                                                   ');
               Sql.Add('                  SUBSTRING(' + '''' + Trim(s_To) + ''',1,4)||''/''||SUBSTRING(' + '''' + Trim(s_To) + ''',5,2)   PY_DT_T, ');
               Sql.Add('                  D_MN                                  ');
               Sql.Add('             FROM                                       ');
               Sql.Add('                 ( SELECT ID,                           ');
               Sql.Add('                          SUM( J_MN )    J_MN,          ');
               Sql.Add('                          SUM( D_MN )    D_MN           ');
               Sql.Add('                     FROM                               ');
               Sql.Add('                        ( SELECT A.ID               ID, ');
               Sql.Add('                                 A.' + Trim(s_GjNm)+'    J_MN, ');
               Sql.Add('                                 0                  D_MN  ');
               Sql.Add('                            FROM GBMOSALT A               ');
               Sql.Add('                           WHERE A.PY_DT = ' + '''' + Trim(s_From) + '''    ');
               Sql.Add('                             AND A.PY_CD = ' + '''' + Trim(dblcbx_Pycd1.KeyValue) + ''' ');
               Sql.Add('                             AND A.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls1.KeyValue) + ''' ');
               Sql.Add('                          UNION ALL                        ');
               Sql.Add('                          SELECT B.ID               ID,    ');
               Sql.Add('                                 0                  J_MN,  ');
               Sql.Add('                                 B.' + Trim(s_GjNm)+'    D_MN   ');
               Sql.Add('                            FROM GBMOSALT B                ');
               Sql.Add('                           WHERE B.PY_DT = ' + '''' + Trim(s_To) + '''    ');
               Sql.Add('                             AND B.PY_CD = ' + '''' + Trim(dblcbx_Pycd2.KeyValue) + '''  ');
               Sql.Add('                             AND B.HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls2.KeyValue) + ''' ');
               Sql.Add('                        ) E                                ');
               Sql.Add('                   GROUP BY ID )   K                       ');
               Sql.Add('           WHERE K.J_MN != K.D_MN                          ');
               Sql.Add('          )  F                                             ');
               Sql.Add('    WHERE C.ID = F.ID                                      ');
               Sql.Add('      AND C.JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''', C.JOBTYPE1_CD ) ');
               Sql.Add('    ORDER BY 1    ');
               Open;
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

     if CDSet1.RecordCount < 1 then
     begin
          ShowMessage('해당 자료가 없습니다' + #13 +
                      '조회 조건을 확인하십시요.');
     end;
end;

procedure TGB2800S.DBGridEH1TitleClick(Column: TColumnEH);
begin
  {calculated된 column은 정렬이 안된다.}
  if not ( Column.Field.Calculated or Column.Field.Lookup ) then
  begin
    //CDSet1.IndexFieldNames := Column.Field.FieldName;
    DBGridEH1.ShowHint := False;
  end
  else
  begin
    DBGridEH1.ShowHint := True;
    DBGridEH1.Hint := '정렬이 안됩니다.';
  end;
end;

procedure TGB2800S.mskYM1Enter(Sender: TObject);
begin
  mskYM1.SelStart := 7;
end;

procedure TGB2800S.mskYM1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,1,0,mskYM1,cbxList1,nil,CDSet_List1)
  else if key = vk_Up then
    spbt_YM1UpClick(Sender)
  else if key = vk_Down then
    spbt_YM1DownClick(Sender);
end;

procedure TGB2800S.spbt_YM1DownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM1.Name then
    mskYM1.SetFocus;
  prDateUpDn(-1,mskYM1,cbxList1,nil,dblcbx_Pycd1,dblcbx_Hospi_Cls1);
end;

procedure TGB2800S.spbt_YM1UpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM1.Name then
    mskYM1.SetFocus;
  prDateUpDn(1,mskYM1,cbxList1,nil,dblcbx_Pycd1,dblcbx_Hospi_Cls1);
end;

procedure TGB2800S.cbxList1Change(Sender: TObject);
begin
  if cbxList1.Text <> '' then
  begin
    CDSet_List1.RecNo := cbxList1.ItemIndex + 1;

    dblcbx_Pycd1.KeyValue := CDSet_List1.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls1.KeyValue := CDSet_List1.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB2800S.cbxList1Enter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM1,cbxList1,nil,CDSet_List1);
end;

procedure TGB2800S.cbxList1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList1.ItemIndex := -1;
end;

procedure TGB2800S.dblcbx_Hospi_Cls1Click(Sender: TObject);
begin
  if CDSet_List1.Active = True Then
    if dblcbx_Hospi_Cls1.KeyValue <> CDSet_List1.FieldByName('HOSPI_CLS').Value Then
       cbxList1.ItemIndex := -1;
end;

procedure TGB2800S.dblcbx_Hospi_Cls1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls1.KeyValue := '';
end;

procedure TGB2800S.dblcbx_Pycd1Click(Sender: TObject);
begin
  if CDSet_List1.Active = True Then
    if dblcbx_Pycd1.KeyValue <> CDSet_List1.FieldByName('PY_CD').Value Then
       cbxList1.ItemIndex := -1;
end;

procedure TGB2800S.dblcbx_Pycd1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd1.KeyValue := '';
end;

procedure TGB2800S.mskYM2Enter(Sender: TObject);
begin
  mskYM2.SelStart := 7;
end;

procedure TGB2800S.mskYM2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,1,0,mskYM2,cbxList2,nil,CDSet_List2)
  else if key = vk_Up then
    spbt_YM2UpClick(Sender)
  else if key = vk_Down then
    spbt_YM2DownClick(Sender);
end;

procedure TGB2800S.spbt_YM2DownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM2.Name then
    mskYM2.SetFocus;
  prDateUpDn(-1,mskYM2,cbxList2,nil,dblcbx_Pycd2,dblcbx_Hospi_Cls2);
end;

procedure TGB2800S.spbt_YM2UpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM2.Name then
    mskYM2.SetFocus;
  prDateUpDn(1,mskYM2,cbxList2,nil,dblcbx_Pycd2,dblcbx_Hospi_Cls2);
end;

procedure TGB2800S.cbxList2Change(Sender: TObject);
begin
  if cbxList2.Text <> '' then
  begin
    CDSet_List2.RecNo := cbxList2.ItemIndex + 1;

    rg_Jobtype.ItemIndex := StrToInt(CDSet_List2.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd2.KeyValue := CDSet_List2.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls2.KeyValue := CDSet_List2.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB2800S.cbxList2Enter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM2,cbxList2,nil,CDSet_List2);
end;

procedure TGB2800S.cbxList2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList2.ItemIndex := -1;
end;

procedure TGB2800S.dblcbx_Hospi_Cls2Click(Sender: TObject);
begin
  if CDSet_List2.Active = True Then
    if dblcbx_Hospi_Cls2.KeyValue <> CDSet_List2.FieldByName('HOSPI_CLS').Value Then
       cbxList2.ItemIndex := -1;
end;

procedure TGB2800S.dblcbx_Hospi_Cls2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls2.KeyValue := '';
end;

procedure TGB2800S.dblcbx_Pycd2Click(Sender: TObject);
begin
  if CDSet_List2.Active = True Then
    if dblcbx_Pycd2.KeyValue <> CDSet_List2.FieldByName('PY_CD').Value Then
       cbxList2.ItemIndex := -1;
end;

procedure TGB2800S.dblcbx_Pycd2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd2.KeyValue := '';
end;

procedure TGB2800S.CDSet1CalcFields(DataSet: TDataSet);
begin
  CDSet1Ca_Gap.Value := CDSet1D_MN.Value - CDSet1J_MN.Value;
end;

procedure TGB2800S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  GBDMS.CDSet_Py_Kind.Active := False;
  GBDMS.CDSet101.Active := False;
end;

end.
