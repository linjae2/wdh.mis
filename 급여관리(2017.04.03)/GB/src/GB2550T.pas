unit GB2550T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, ExtCtrls, Grids, DBGridEH, Buttons, ComCtrls, DBCtrls,
  Db, DBClient, Spin, ADODB;

type
  TGB2550S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    StatusBar1: TStatusBar;
    Panel2: TPanel;
    Label4: TLabel;
    rg_Print_File: TRadioGroup;
    rg_Print_Sel: TRadioGroup;
    gbx_3301B: TGroupBox;
    Label1: TLabel;
    Label11: TLabel;
    Label2: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    rg_Jobtype1: TRadioGroup;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    bbt_Cancel: TBitBtn;
    bbt_Preview: TBitBtn;
    bbt_Print: TBitBtn;
    CDSet_List: TADOQuery;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_PrintClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbx_Jobtype_CdClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYMEnter(Sender: TObject);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure rg_Jobtype1Click(Sender: TObject);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
  public
    { Public declarations }
  end;

var
  GB2550S: TGB2550S;

implementation

uses GB2551B, GB2552B, GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB2550S.FormShow(Sender: TObject);
begin
  {system time을 급여지급일자와 전송일자에 보여주기 위한 작업임}
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
end;

procedure TGB2550S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2550S := nil;
  Action := caFree;
end;

procedure TGB2550S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB2550S.Close;
end;

procedure TGB2550S.bbt_PrintClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
     {조회 일자 받아오기}
     sDate := fnDateChk(0,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          {직종판단함수 Call - mUtils}
          gJobtype := JobType1Check(rg_JobType1.ItemIndex);

          if rg_Print_Sel.ItemIndex = 0 then
          begin          {재형저축불입금 및 기금납입금명세서를 선택한 경우}
               GB2551R := TGB2551R.Create(Application);
               GB2551R.QuickRep1.PreviewInitialState :=  wsMaximized;
               with GB2551R do
               begin
                    //#+------------------------------------------------------------------------------+
                    //#|      RPC Name        : gba_sel_GBJAEHYT2551                                  |
                    //#|      Description     : 재형저축 및 급여기본정보 테이블을 JOIN하여 조회한다.  |
                    //#|                        GB2551R에서 필요.(재형저축 불입금 및 기금 납입명세서) |
                    //#|      Relational Table: GBMOSALT, GBJAEHYT                                    |
                    //#+------------------------------------------------------------------------------+
                    with CDSet1 do
                    begin
                         Sql.Clear;
                         Sql.Add('   SELECT    /* 직종코드        */   B.JOBTYPE_CD                    JOBTYPE_CD,  ');
                         Sql.Add('             /* 개인번호        */   A.ID                            ID,          ');
                         Sql.Add('             /* 성명            */   B.NM                            NM,          ');
                         Sql.Add('             /* 주민번호        */   B.SSN                           SSN,         ');
                         Sql.Add('             /* 직급            */   B.POSRK_CD                      POSRK_CD,    ');
                         Sql.Add('             /* 최신호봉        */   B.NEW_PYSTEP                    NEW_PYSTEP,  ');
                         Sql.Add('             /* 은행보험회사코드*/   A.BNK_CD                        BNK_CD,      ');
                         Sql.Add('             /* 불입년수        */   A.PY_YR                         PY_YR,       ');
                         Sql.Add('             /* 불입개시일자    */   A.PY_SDT                        PY_SDT,      ');
                         Sql.Add('             /* 만기일자        */   A.EDT                           EDT,         ');
                         Sql.Add('             /* 해약일자        */   A.CANCEL_DT                     CANCEL_DT,   ');
                         Sql.Add('             /* 월불입금        */   A.MN_PY_MONY                    MN_PY_MONY,  ');
                         Sql.Add('             /* 기금출연금      */   (B.PY_FUND_MN + B.BNS_FUND_MN)  FUND_MN      ');
                         Sql.Add('     FROM  GBJAEHYT A, GBMOSALT B                                                 ');
                         Sql.Add('    WHERE  ISNULL(A.END_CLS,''N'') =  ''N''                                       ');
                         Sql.Add('      AND  A.SVG_CLS = ''1''                       '); ///* '1'=재형저축, '2'=장기저축*/
                         Sql.Add('      AND  B.ID = A.ID                                                            ');
                         Sql.Add('      AND  B.PY_DT       LIKE ' + '''' + Trim(sDate) + '%''                  ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('      AND  B.PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',B.PY_CD)  ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('      AND  B.HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',B.HOSPI_CLS) ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('      AND  B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',B.JOBTYPE1_CD)             ');
                         Sql.Add('   /*  AND B.RET_DT IS NULL  -> 필요시 해제*/                                     ');
                         Sql.Add('   ORDER BY A.BNK_CD                                                              ');
                         memo1.Text := '';
                         memo1.Text := Sql.Text;
                         Open;
                    end;
                    {출력순서를 지정함}
                    //CDSet1.IndexFieldNames := 'BNK_CD;'+pn_Seq1.Hint+pn_Seq2.Hint;
                    Screen.Cursor := crArrow;

                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Exit;
                    end;
               end;

               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB2551R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GBDMS.CDSet_Sysdate.Active := False;

               {출력순서를 레포트에 보여주는 부분}
               GB2551R.qrlb_Sequence.Caption := '저축기관  ' + pn_Seq1.Caption + '  ' + pn_Seq2.Caption;

               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                    GB2551R.QuickRep1.Preview
               else
                    GB2551R.QuickRep1.Print;

               GB2551R.Close;
          end
          else           {근로자 장기저축불입명세서를 선택한 경우}
          begin
               GB2552R := TGB2552R.Create(Application);
               GB2552R.QuickRep1.PreviewInitialState :=  wsMaximized;
               with GB2552R do
               begin
                    //#+------------------------------------------------------------------------------+
                    //#|      RPC Name        : gba_sel_GBJAEHYT2552                                  |
                    //#|      Description     : 재형저축 및 급여기본정보 테이블을 JOIN하여 조회한다.  |
                    //#|                        GB2552R에서 필요함.(근로자 장기저축 불입명세서)       |
                    //#|      Relational Table: GBMOSALT, GBJAEHYT                                    |
                    //#+------------------------------------------------------------------------------+
                    with CDSet1 do
                    begin
                         Sql.Clear;
                         Sql.Add('   SELECT     /* 직종코드        */   B.JOBTYPE_CD    JOBTYPE_CD, ');
                         Sql.Add('              /* 개인번호        */   A.ID            ID,         ');
                         Sql.Add('              /* 성명            */   B.NM            NM,         ');
                         Sql.Add('              /* 주민번호        */   B.SSN           SSN,        ');
                         Sql.Add('              /* 직급            */   B.POSRK_CD      POSRK_CD,   ');
                         Sql.Add('              /* 최신호봉        */   B.NEW_PYSTEP    NEW_PYSTEP, ');
                         Sql.Add('              /* 은행보험회사코드*/   A.BNK_CD        BNK_CD,     ');
                         Sql.Add('              /* 불입년수        */   A.PY_YR         PY_YR,      ');
                         Sql.Add('              /* 불입개시일자    */   A.PY_SDT        PY_SDT,     ');
                         Sql.Add('              /* 만기일자        */   A.EDT           EDT,        ');
                         Sql.Add('              /* 해약일자        */   A.CANCEL_DT     CANCEL_DT,  ');
                         Sql.Add('              /* 월불입금        */   A.MN_PY_MONY    MN_PY_MONY  ');
                         Sql.Add('     FROM  GBJAEHYT A, GBMOSALT B                                 ');
                         Sql.Add('    WHERE  ISNULL(A.END_CLS,''N'') =  ''N''                       ');
                         Sql.Add('      AND  A.SVG_CLS = ''2''       '); ////* '1'=재형저축, '2'=장기저축*/
                         Sql.Add('      AND  B.ID = A.ID                                            ');
                         Sql.Add('      AND  B.PY_DT       LIKE ' + '''' + Trim(sDate) + '%''  ');
                         if Trim(dblcbx_Pycd.Text) <> '' then
                         Sql.Add('      AND  B.PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',B.PY_CD)  ');
                         if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                         Sql.Add('      AND  B.HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',B.HOSPI_CLS) ');
                         if Trim(gJobtype) <> '' then
                         Sql.Add('      AND  B.JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',B.JOBTYPE1_CD)             ');
                         Sql.Add('   /*  AND B.RET_DT IS NULL  -> 필요시 해제*/             ');
                         Sql.Add('   ORDER BY A.BNK_CD                                      ');
                         memo1.Text := '';
                         memo1.Text := Sql.Text;
                         Open;
                    end;
                    {출력순서를 지정함}
                    //CDSet1.IndexFieldNames := 'BNK_CD;'+pn_Seq1.Hint+pn_Seq2.Hint;
                    Screen.Cursor := crArrow;

                    if CDSet1.RecordCount < 1 then
                    begin
                         ShowMessage('자료가 없습니다.');
                         Exit;
                    end;
               end;

               {system-date를 가져와서 레포트에 찍는 루틴}
               GBDMS.CDSet_Sysdate.Active := True;
               GB2552R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
               GBDMS.CDSet_Sysdate.Active := False;

               {출력순서를 레포트에 보여주는 부분}
               GB2552R.qrlb_Sequence.Caption := '저축기관  ' + pn_Seq1.Caption + '  ' + pn_Seq2.Caption;

               if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
                    GB2552R.QuickRep1.Preview
               else
                    GB2552R.QuickRep1.Print;

               GB2552R.Close;
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB2550S.cbx_Jobtype_CdClick(Sender: TObject);
var
  i,j : Shortint;
  arr_Pn : Array[1..2, 1..2] of String; {출력순서를 저장하는 배열}
begin
  SeqCaption := (Sender as TCheckBox).Caption;
  SeqName    := (Sender as TCheckBox).Hint;
  arr_Pn[1,1]:=pn_Seq1.Caption;
  arr_Pn[1,2]:=pn_Seq1.Hint;
  arr_Pn[2,1]:=pn_Seq2.Caption;
  arr_Pn[2,2]:=pn_Seq2.Hint;

  if ( (Sender as TCheckBox).Checked ) then
  begin
    {선택된 출력순서를 배열에 저장}
    for i:=1 to 2 do
      if arr_Pn[i,1]='' then
      begin
        arr_Pn[i,1]:=SeqCaption;
        arr_Pn[i,2]:=SeqName;

        break;
      end;

      if i=3 then
        (Sender as TCheckBox).Checked := False;
  end
  else
  begin
    {선택 취소된 출력순서를 배열에서 제거 및 중간의 공백 제거(뒤의 순서를 앞으로 당김)}
    for i:=1 to 2 do
      if arr_Pn[i,1]=SeqCaption then
      begin
        for j:=i to 1 do
        begin
          arr_Pn[j,1]:=arr_Pn[j+1,1];
          arr_Pn[j,2]:=arr_Pn[j+1,2];
        end;

        arr_Pn[2,1]:='';
        arr_Pn[2,2]:='';

        break;
      end;
  end;

  pn_Seq1.Caption := arr_Pn[1,1];
  pn_Seq1.Hint    := arr_Pn[1,2];
  pn_Seq2.Caption := arr_Pn[2,1];
  pn_Seq2.Hint    := arr_Pn[2,2];
end;

procedure TGB2550S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;  {직    종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
end;

procedure TGB2550S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB2550S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB2550S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB2550S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB2550S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB2550S.rg_Jobtype1Click(Sender: TObject);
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

procedure TGB2550S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2550S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB2550S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2550S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB2550S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB2550S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB2550S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := false;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := false;
end;

procedure TGB2550S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.
