unit GB3300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, ExtCtrls, Grids, DBGridEH, Buttons, Spin, DBCtrls,
  Db, Mask, ADODB, BaseGrid, AdvGrid, ExtDlgs;

type
  TGB3300S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    rg_Jobtype1: TRadioGroup;
    bbt_Cancel: TBitBtn;
    bbt_Print: TBitBtn;
    bbt_Preview: TBitBtn;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    Label4: TLabel;
    gbx_3301B: TGroupBox;
    Label2: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    cbx_Jobtype_Cd: TCheckBox;
    cbx_Nm: TCheckBox;
    pn_Seq1: TPanel;
    pn_Seq2: TPanel;
    pn_Seq3: TPanel;
    cbx_New_Pystep: TCheckBox;
    pn_Seq4: TPanel;
    cbx_Ssn: TCheckBox;
    rg_Print_Sel: TRadioGroup;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    CDSet_List: TADOQuery;
    stgd_Data: TAdvStringGrid;
    BitBtn1: TBitBtn;
    Svdlg_File: TSaveDialog;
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
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure Grid_Setting_Procedure;
    procedure Draw_Grid_DataSet_Procedure;
  public
    { Public declarations }
  end;

var
  GB3300S: TGB3300S;

implementation

uses GB3301B, GB3302B, mUtils, GBDMT, mPayList, comfunc;

{$R *.DFM}

procedure TGB3300S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
  Grid_Setting_Procedure;
end;

procedure TGB3300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB3300S := nil;
  Action := caFree;
end;

procedure TGB3300S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB3300S.Close;
end;

procedure TGB3300S.bbt_PrintClick(Sender: TObject);
var
  sDate:string;
  gJobtype : String;
begin
  {조회 일자 받아오기}
      
     sDate := fnDateChk(2,mskYM,cbxList,CDSet_List);
     if sDate = '' Then     exit;

     Screen.Cursor := crSQLWait;

     {직종판단함수 Call - mUtils}
     gJobtype := JobType1Check(rg_JobType1.ItemIndex);

     if rg_Print_Sel.ItemIndex = 0  then {'국민연금보험료 및 등급명세서' 선택되었다면}
     begin
          GB3301R := TGB3301R.Create(Application);
          GB3301R.QuickRep1.PreviewInitialState := wsMaximized;
          with GB3301R do
          begin
               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        : gba_sel_GBMOSALT3301                                |
               //#|      Description     : 월별급여테이블을 조회한다.-GB3301B에서 필요함.      |
               //#|      Relational Table: GBMOSALT                                            |
               //#+----------------------------------------------------------------------------+
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add('   SELECT   /*직종코드*/                                    JOBTYPE_CD,  ');
                    Sql.Add('            /*개인번호*/                                    ID,          ');
                    Sql.Add('            /*주민등록번호*/                                SSN,         ');
                    Sql.Add('            /*성명*/                MIN(NM)                 NM,          ');
                    Sql.Add('            /*의료보험NO*/          MAX(CAREINS_NO)         CAREINS_NO,  ');
                    Sql.Add('            /*국민연금등급코드*/    MAX(NPEN_GRCD)          NPEN_GRCD,   ');
                    Sql.Add('            /*국민연금액*/          SUM(NPEN_MONY)          NPEN_MONY    ');
                    Sql.Add('     FROM GBMOSALT                                                       ');
                    Sql.Add('    WHERE 1    =    1  ');
                    if Trim(sDate) <> '' then
                    Sql.Add('      AND PY_DT       LIKE ' + '''' + Trim(sDate) + '%''  ');
                    if Trim(dblcbx_Pycd.Text) <> '' then
                    Sql.Add('      AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''', PY_CD ) ');
                    if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                    Sql.Add('      AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''', HOSPI_CLS ) ');
                    if Trim(gJobtype) <> '' then
                    Sql.Add('      AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''', JOBTYPE1_CD) ');
                    Sql.Add('      AND NPEN_MONY > 0         ');
                    Sql.Add('      AND PY_T_SUM > 0         ');
                    Sql.Add('   GROUP BY JOBTYPE_CD, ID, SSN ');
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;
               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('자료가 없습니다.');
                    GB3301R.Close;
                    GB3301R.Free;
                    Screen.Cursor := crArrow;
                    Exit;
               end;
               BitBtn1.Visible := True;
               Draw_Grid_DataSet_Procedure;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB3301R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GB3301R.qrlb_Y_M.Caption := fnYYm(sDate);
          GBDMS.CDSet_Sysdate.Active := False;
          Screen.Cursor := crArrow;

          {출력순서를 레포트에 보여주는 부분}
          GB3301R.qrlb_Sequence.Caption :=  pn_Seq1.Caption+'  '
                                          + pn_Seq2.Caption+'  '
                                          + pn_Seq3.Caption+'  '
                                          + pn_Seq4.Caption;

          if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
               GB3301R.QuickRep1.Preview
          else
               GB3301R.QuickRep1.Print;

          GB3301R.Close;
     end
     else {'등급별인원 및 연금보험료 집계서' 선택되었다면}
     begin
          GB3302R := TGB3302R.Create(Application);
          GB3302R.QuickRep1.PreviewInitialState := wsMaximized;
          with GB3302R do
          begin
               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        : gba_sel_GBMOSALT3302                                |
               //#|      Description     : 월별급여테이블을 조회한다.-GB3302B에서 필요함.      |
               //#|      Relational Table: GBMOSALT                                            |
               //#+----------------------------------------------------------------------------+
               with CDSet1 do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT    ISNULL(B.NPEN_GRCD,''99'')/*국민연금등급*/	NPEN_GRCD,   ');
                    Sql.Add(' 	     B.NPEN_MONY		/*연금보험료*/		     NPEN_MONY,   ');
                    Sql.Add(' 		SUM(1)			/*인원수*/		     CNT,         ');
                    Sql.Add(' 	     SUM(ISNULL(A.NPEN_MONY,0))	/*본인기여금*/	BONIN_MONY   ');
                    Sql.Add('   FROM GBNPENCT B ,                                                 ');
                    Sql.Add(' 	(  SELECT ID, SUM(ISNULL(NPEN_MONY,0))	NPEN_MONY FROM GBMOSALT');
                    Sql.Add('         WHERE 1   =   1  ');
                    if Trim(sDate) <> '' then
                    Sql.Add(' 	     AND PY_DT       LIKE  ' + '''' + Trim(sDate) + '%'' ');
                    if Trim(dblcbx_Pycd.Text) <> '' then
                    Sql.Add(' 	     AND PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''',PY_CD) ');
                    if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                    Sql.Add('    	     AND HOSPI_CLS   = ISNULL(' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + ''',HOSPI_CLS) ');
                    if Trim(gJobtype) <> '' then
                    Sql.Add(' 	     AND JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''',JOBTYPE1_CD) ');
                    Sql.Add(' 	     AND NPEN_MONY > 0                                         ');
                    Sql.Add(' 	   GROUP BY ID )     A                                         ');
                    Sql.Add('  WHERE B.NPEN_MONY =* A.NPEN_MONY                                   ');
                    Sql.Add('  GROUP BY B.NPEN_GRCD, B.NPEN_MONY                                  ');
                    memo1.Text := '';
                    memo1.Text := Sql.Text;
                    Open;
               end;

               if CDSet1.RecordCount < 1 then
               begin
                    ShowMessage('자료가 없습니다.');
                    GB3302R.Close;
                    GB3302R.Free;
                    Screen.Cursor := crArrow;
                    Exit;
               end;
          end;

          {system-date를 가져와서 레포트에 찍는 루틴}
          GBDMS.CDSet_Sysdate.Active := True;
          GB3302R.qrlb_Sysdate.Caption := InsertBar(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value);
          GB3302R.qrlb_Y_M.Caption := fnYYm(sDate);
          GBDMS.CDSet_Sysdate.Active := False;
          Screen.Cursor := crArrow;

          if TBitBtn(Sender).Name = 'bbt_Preview' then     // 미리보기 버튼 클릭...
               GB3302R.QuickRep1.Preview
          else
               GB3302R.QuickRep1.Print;

          GB3302R.Close;
     end;
end;

procedure TGB3300S.cbx_Jobtype_CdClick(Sender: TObject);
var
  SeqCaption, SeqName : String;  {출력순서를 받기위한 변수}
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
end;

procedure TGB3300S.bbt_CancelClick(Sender: TObject);
begin
  cbx_Jobtype_Cd.Checked := False;   {직    종 Clear}
  cbx_Jobtype_Cd.State   := cbUnchecked;
  cbx_Ssn.Checked          := False;  {연금번호 Clear}
  cbx_Ssn.State            := cbUnchecked;
  cbx_Nm.Checked          := False;  {성    명 Clear}
  cbx_Nm.State            := cbUnchecked;
  cbx_New_Pystep.Checked  := False;  {호    봉 Clear}
  cbx_New_Pystep.State    := cbUnchecked;
  pn_Seq1.Caption := '';
  pn_Seq1.Hint    := '';
  pn_Seq2.Caption := '';
  pn_Seq2.Hint    := '';
  pn_Seq3.Caption := '';
  pn_Seq3.Hint    := '';
  pn_Seq4.Caption := '';
  pn_Seq4.Hint    := '';
end;

procedure TGB3300S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    rg_Jobtype1.ItemIndex := StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value);
    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB3300S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List);
end;

procedure TGB3300S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB3300S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3300S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB3300S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB3300S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

procedure TGB3300S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB3300S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,rg_Jobtype1,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB3300S.rg_Jobtype1Click(Sender: TObject);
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

procedure TGB3300S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB3300S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,rg_Jobtype1,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB3300S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB3300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := False;
end;


procedure TGB3300S.Grid_Setting_Procedure;
var
  i,j : Integer;
begin
  for i := 1 to stgd_Data.RowCount - 1 do
  begin
    for j := 1 to stgd_Data.ColCount - 1 do
    begin
     stgd_Data.Cells[j,i] := '';
    end;
  end;

  stgd_Data.Cells[0,0]  := '';
  stgd_Data.Cells[1,0]  := '개인번호';
  stgd_Data.Cells[2,0]  := '성명';
  stgd_Data.Cells[3,0]  := '주민등록번호';
  stgd_Data.Cells[4,0]  := '등 급';
  stgd_Data.Cells[5,0]  := '금 액';
end;


procedure TGB3300S.Draw_Grid_DataSet_Procedure;
var
  nCol , nRow : Integer;
begin
     if rg_Print_Sel.ItemIndex = 0  then {'국민연금보험료 및 등급명세서' 선택되었다면}
     begin
          with GB3301R do
          begin
               with CDSet1 do
               begin
                  if RecordCount <= 0 then exit;
                  NRow := 1;
                  First;
                  While Not Eof do
                  begin
                      stgd_Data.Cells[1,nRow] := Trim(FieldByName('ID').AsString);
                      stgd_Data.Cells[2,nRow] := Trim(FieldByName('NM').AsString);
                      stgd_Data.Cells[3,nRow] := Trim(FieldByName('SSN').AsString);
                      stgd_Data.Cells[4,nRow] := Trim(FieldByName('NPEN_GRCD').AsString);
                      stgd_Data.Cells[5,nRow] := FormatFloat('###,##0',FieldByName('NPEN_MONY').AsFloat);
                      INC(nRow);
                      stgd_Data.RowCount := nRow;
                      Next;
                  end;
               end;
          end;
     end;
end;

procedure TGB3300S.BitBtn1Click(Sender: TObject);
var
  FileName : String;
begin
  if Svdlg_File.Execute then
  begin
     FileName := Svdlg_File.FileName;
     stgd_Data.SaveToCSV(FileName + '.csv');
     ShowMessage('완료되었습니다.');
     BitBtn1.Visible := False;
     EXIT;
  end;

end;

end.
