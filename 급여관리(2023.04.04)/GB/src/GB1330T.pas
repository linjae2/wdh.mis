unit GB1330T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Mask, ComCtrls, Spin, Db,
  DBClient, DBCtrls, ADODB;

type
  TGB1330S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    gbx_3301B: TGroupBox;
    Label2: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cbx_Jobtype1_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_New_Pystep: TCheckBox;
    pn_Seq4: TPanel;
    cbx_Id: TCheckBox;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Cost_Unt_Cd: TCheckBox;
    cbx_Ssn: TCheckBox;
    bbt_Cancel: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    rg_Jobtype1: TRadioGroup;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    Label4: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    StatusBar1: TStatusBar;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype1_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYMEnter(Sender: TObject);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure rg_Jobtype1Click(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SeqCaption, SeqName,Index_String : String;  {출력순서를 받기위한 변수}
    procedure CDDataSet_GB1330R_CDSet1_Open_Procedure(PY_DT,PY_CD,HOSPI_CLS,JOBTYPE1_CD : String);
  public
    { Public declarations }
  end;

var
  GB1330S: TGB1330S;

implementation

uses GB1330B, GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB1330S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
  rg_JobType1.ItemIndex := 0; 
end;

procedure TGB1330S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1330S := nil;
  Action := caFree;
end;

procedure TGB1330S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1330S.Close;
end;

procedure TGB1330S.bbt_PrintClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
  {조회 일자 받아오기}
  sDate := fnDateChk(2,mskYM,cbxList,CDSet_List);
  if sDate = '' Then
     exit;


  {직종판단함수 Call - mUtils}
  gJobtype := JobType1Check(rg_JobType1.ItemIndex);

  GB1330R := TGB1330R.Create(Application);
  GB1330R.QuickRep1.PreviewInitialState :=  wsMaximized;

  CDDataSet_GB1330R_CDSet1_Open_Procedure(sDate,dblcbx_Pycd.KeyValue,dblcbx_Hospi_Cls.KeyValue,gJobtype);
    //CDSet1.IndexFieldNames := pn_Seq1.Hint+pn_Seq2.Hint
    //                         +pn_Seq3.Hint+pn_Seq4.Hint;

    if GB1330R.CDSet1.RecordCount < 1 then
    begin
      ShowMessage('자료가 없습니다.');
      Exit;
    end;


  {system-date를 가져와서 레포트에 찍는 루틴}
  GBDMS.CDSet_Sysdate.Active := True;
  GB1330R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
  GB1330R.qrlb_Y_M.Caption := fnYYm(sDate);
  GBDMS.CDSet_Sysdate.Active := False;

  {출력순서를 레포트에 보여주는 부분}
  GB1330R.qrlb_Sequence.Caption := pn_Seq1.Caption+'  '
                                  +pn_Seq2.Caption+'  '
                                  +pn_Seq3.Caption+'  '
                                  +pn_Seq4.Caption;

  if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
    GB1330R.QuickRep1.Preview
  else
    GB1330R.QuickRep1.Print;

  GB1330R.Close;
end;

procedure TGB1330S.cbx_Jobtype1_CdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..4, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;
  arr_Pn[4,1]:=pn_Seq4.Caption;
  arr_Pn[4,2]:=pn_Seq4.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 4 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=5 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 4 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 3 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[4,1]:='';
        arr_Pn[4,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
  pn_Seq4.Caption := arr_Pn[4,1];
  pn_Seq4.Hint    := arr_Pn[4,2];

  Index_String := '';
  for i :=1 to 4 do
  begin
          if  (i < 4 ) and (arr_Pn[i + 1 ,2] <> '') then
               Index_String := Index_String + arr_Pn[i ,2] + ','
          else
               Index_String := Index_String + arr_Pn[i ,2];
  end;  
end;

procedure TGB1330S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype1_Cd.Checked := False;  {대분직종 Clear}
  cbx_Jobtype1_Cd.State   := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  cbx_Ssn.Checked         := False;  {주민번호 Clear}
  cbx_Ssn.State           := cbUnchecked;
  cbx_Cost_Unt_Cd.Checked := False;  {회계단위 Clear}
  cbx_Cost_Unt_Cd.State   := cbUnchecked;
  cbx_Jobtype_Cd.Checked  := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State    := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

procedure TGB1330S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB1330S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB1330S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB1330S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB1330S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB1330S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB1330S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB1330S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB1330S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB1330S.rg_Jobtype1Click(Sender: TObject);
begin
  if rg_Jobtype1.ItemIndex = 0 Then
  begin
    {'전체'를 선택하면 목록상자, 지급코드, 지급병원, 조회구분을 초기화 시킴}
    cbxList.ItemIndex := -1;
    dblcbx_Pycd.KeyValue := '';
    dblcbx_Hospi_Cls.KeyValue := '';
  end;

  {직종이 바뀌면 목록상자 초기화}
  if CDSet_List.Active = True Then
    if rg_Jobtype1.ItemIndex <> StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) Then
       cbxList.ItemIndex := -1;
end;

procedure TGB1330S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB1330S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;


{#+----------------------------------------------------------------------------+
#|      RPC Name        : gba_sel_GBMOSALT1330                                |
#|      Description     : 급여기본정보테이블과 월별급여테이블의               |
#|                        갱신정보 차이를 조회한다.                           |
#|      Relational Table: GBSALBCT, GBMOSALT                                  |
#|      Author          : 모름/수정자 김대현                                  |
#+----------------------------------------------------------------------------+}
procedure TGB1330S.CDDataSet_GB1330R_CDSet1_Open_Procedure(PY_DT,PY_CD,HOSPI_CLS,JOBTYPE1_CD : String);
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with GB1330R.CDSet1 do
          begin
               Sql.Clear;
               Sql.Add('SELECT    /*대분직종*/            A.JOBTYPE1_CD           JOBTYPE1_CD, ');
               Sql.Add('          /*주민등록번호*/        A.SSN                   SSN,         ');
               Sql.Add('          /*직종*/                A.JOBTYPE_CD            JOBTYPE_CD,  ');
               Sql.Add('          /*개인번호*/            A.ID                    ID,          ');
               Sql.Add('          /*성명*/                A.NM                    NM,          ');
               Sql.Add('          /*책임회계단위*/        A.COST_UNT_CD           COST_UNT_CD, ');
               Sql.Add('          /*직급코드NEW*/         A.POSRK_CD              A_POSRK_CD,  ');
               Sql.Add('          /*직급코드OLD*/         B.POSRK_CD              B_POSRK_CD,  ');
               Sql.Add('          /*최신호봉*/            A.NEW_PYSTEP            A_NEW_PYSTEP,');
               Sql.Add('          /*구호봉*/              B.NEW_PYSTEP            B_NEW_PYSTEP ');
               Sql.Add('  FROM GBSALBCT A, GBMOSALT B                                          ');
               Sql.Add(' WHERE A.ID = B.ID                                                     ');
               Sql.Add('   AND B.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''                ');
               if Trim(PY_CD) <> '' then
               Sql.Add('   AND B.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',B.PY_CD)    ');
               if Trim(HOSPI_CLS) <> '' then
               Sql.Add('   AND B.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',B.HOSPI_CLS)    ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('   AND B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',B.JOBTYPE1_CD )  ');
               //Sql.Add('   AND B.POSRK_CD != A.POSRK_CD                                         ');
               Sql.Add('UNION                                                                   ');
               Sql.Add('SELECT    /*대분직종*/            A.JOBTYPE1_CD           JOBTYPE1_CD,  ');
               Sql.Add('          /*주민등록번호*/        A.SSN                   SSN,          ');
               Sql.Add('          /*직종*/                A.JOBTYPE_CD            JOBTYPE_CD,   ');
               Sql.Add('          /*개인번호*/            A.ID                    ID,           ');
               Sql.Add('          /*성명*/                A.NM                    NM,           ');
               Sql.Add('          /*책임회계단위*/        A.COST_UNT_CD           COST_UNT_CD,  ');
               Sql.Add('          /*직급코드NEW*/         A.POSRK_CD              A_POSRK_CD,   ');
               Sql.Add('          /*직급코드OLD*/         B.POSRK_CD              B_POSRK_CD,   ');
               Sql.Add('          /*최신호봉*/            A.NEW_PYSTEP            A_NEW_PYSTEP, ');
               Sql.Add('          /*구호봉*/              B.NEW_PYSTEP            B_NEW_PYSTEP  ');
               Sql.Add('  FROM GBSALBCT A, GBMOSALT B                                           ');
               Sql.Add(' WHERE A.ID = B.ID                                                      ');
               Sql.Add('   AND B.PY_DT       LIKE ' + '''' + Trim(PY_DT) + '%''                 ');
               if Trim(PY_CD) <> '' then
               Sql.Add('   AND B.PY_CD       = ISNULL(' + '''' + Trim(PY_CD) + ''',B.PY_CD)     ');
               if Trim(HOSPI_CLS) <> '' then
               Sql.Add('   AND B.HOSPI_CLS   = ISNULL(' + '''' + Trim(HOSPI_CLS) + ''',B.HOSPI_CLS)    ');
               if Trim(JOBTYPE1_CD) <> '' then
               Sql.Add('   AND B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(JOBTYPE1_CD) + ''',B.JOBTYPE1_CD )   ');
               //Sql.Add('   AND B.NEW_PYSTEP != A.NEW_PYSTEP  ');
               if Trim(Index_String) <> '' then
               Sql.Add('   ORDER BY ' + Index_String);
               memo1.Text := '';
               memo1.Text := Sql.Text;
               Open;
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;
procedure TGB1330S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;
end;

procedure TGB1330S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
