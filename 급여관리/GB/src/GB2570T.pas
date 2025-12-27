unit GB2570T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, Spin,
  DBCtrls, Db, DBClient, ADODB;

type
  TGB2570S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    bbt_Cancel: TBitBtn;
    bbt_2570R: TBitBtn;
    bbt_Preview: TBitBtn;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Label4: TLabel;
    RadioGroup2: TRadioGroup;
    gbx_3301B: TGroupBox;
    Label1: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_New_Pystep: TCheckBox;
    cbx_Id: TCheckBox;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    rg_Jobtype1: TRadioGroup;
    CDSet_List: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_2570RClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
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
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure rg_Jobtype1Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
  private
    { Private declarations }
    SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  public
    { Public declarations }
  end;

var
  GB2570S: TGB2570S;

implementation

uses GB2570B, GBDMT, mUtils, mPayList, GASPLHT, GB2571B;

{$R *.DFM}

procedure TGB2570S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB2570S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2570S := nil;
  Action := caFree;
end;

procedure TGB2570S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB2570S.Close;
end;

procedure TGB2570S.bbt_2570RClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
     {조회 일자 받아오기}
     sDate := fnDateChk(2,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          {직종판단함수 Call - mUtils}
          gJobtype := JobType1Check(rg_JobType1.ItemIndex);

          GB2570R := TGB2570R.Create(Application);
          GB2570R.QuickRep1.PreviewInitialState :=  wsMaximized;
          with GB2570R do
          begin
               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        : gba_sel_GBMAWULT2570                                |
               //#|      Description     : 마을금고테이블과 월별급여를 JOIN하여 조회한다.      |
               //#|                        (GB2570B에서 필요함)                                |
               //#|      Relational Table: GBMAWULT, GBMOSALT                                  |
               //#+----------------------------------------------------------------------------+
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('    SELECT  /* Y */ /*개인번호*/     A.ID                   ID,          ');
                    Sql.Add('            /* Y */ /*대출일자*/     A.LND_DT               LND_DT,      ');
                    Sql.Add('            /*직종구분        */     A.JOBTYPE1_CD          JOBTYPE1_CD, ');
                    Sql.Add('            /*직종코드        */     B.JOBTYPE_CD           JOBTYPE_CD,  ');
                    Sql.Add('            /*성명            */     B.NM                   NM,          ');
                    Sql.Add('            /*직급            */     B.POSRK_CD             POSRK_CD,    ');
                    Sql.Add('            /*호봉            */     B.NEW_PYSTEP           NEW_PYSTEP,  ');
                    Sql.Add('            /*입사일자        */     B.IN_HOSPI_DT          IN_HOSPI_DT, ');
                    Sql.Add('            /*처리일자        */     A.PROC_DT              PROC_DT,     ');
                    Sql.Add('            /*대출만기일자    */     A.LND_EDT              LND_EDT,     ');
                    Sql.Add('            /*대출기간        */     A.LND_TERM             LND_TERM,    ');
                    Sql.Add('            /*대출금          */     A.LND_MONY             LND_MONY,    ');
                    Sql.Add('            /*금월상환금액    */     A.TMON_MONY            TMON_MONY,   ');
                    Sql.Add('            /*금월상환이자    */     A.TMON_IJA             TMON_IJA,    ');
                    Sql.Add('            /*상환후잔액      */     A.RMAINDR              RMAINDR      ');
                    Sql.Add('      FROM GBMAWULT A, GBMOSALT B                                        ');
                    Sql.Add('     WHERE B.PY_DT       LIKE ' + '''' + Trim(sDate) + '%''         ');
                    if Trim(dblcbx_Pycd.Text) <> '' then
                    Sql.Add('       AND B.PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',B.PY_CD) ');
                    if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                    Sql.Add('       AND B.HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',B.HOSPI_CLS) ');
                    if Trim(gJobtype) <> '' then
                    Sql.Add('       AND B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',B.JOBTYPE1_CD)    ');
                    Sql.Add('       AND B.VILBNK_RPY > 0   /*마을금고 상환액이 있는 사람들만 QUERY한다*/');
                    Sql.Add('       AND A.ID = B.ID                                                   ');
                    Open;
               end;
               {출력순서를 지정함}
               //CDSet1.IndexFieldNames :=  pn_Seq1.Hint+pn_Seq2.Hint
               //                         + pn_Seq3.Hint;
               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('자료가 없습니다.');
                    Screen.Cursor := crArrow;
                    Exit;
               end;

          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB2570R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GB2570R.qrlb_Y_M.Caption := fnYYm(sDate);
          GBDMS.CDSet_Sysdate.Active := False;
          Screen.Cursor := crArrow;

          {출력순서를 레포트에 보여주는 부분}
          GB2570R.qrlb_Sequence.Caption := pn_Seq1.Caption + '  '
                                         + pn_Seq2.Caption + '  '
                                         + pn_Seq3.Caption;

          if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
               GB2570R.QuickRep1.Preview
          else
               GB2570R.QuickRep1.Print;

          GB2570R.Close;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB2570S.cbx_Jobtype_CdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..3, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;
  arr_Pn[3,1]:=pn_Seq3.Caption;
  arr_Pn[3,2]:=pn_Seq3.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 3 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=4 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 3 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 2 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[3,1]:='';
        arr_Pn[3,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
  pn_Seq3.Caption := arr_Pn[3,1];
  pn_Seq3.Hint    := arr_Pn[3,2];
end;

procedure TGB2570S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  cbx_Id.Checked          := False;  {개인번호 Clear}
  cbx_Id.State            := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
end;

procedure TGB2570S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB2570S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB2570S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB2570S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2570S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2570S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2570S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2570S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB2570S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB2570S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2570S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2570S.rg_Jobtype1Click(Sender: TObject);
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

procedure TGB2570S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;
end;

end.
