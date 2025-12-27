unit GB2301T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Mask, AxCtrls,SERPCOMM,
  OleCtrls, vcf1, Db, Variants, DBCtrls, ADODB, BaseGrid, AdvGrid, RzPanel,
  RzRadGrp, RzButton, RzRadChk, AdvObj ;

type
  TGB2301S = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    DS1: TDataSource;
    bbt_Cancel: TBitBtn;
    bbt_Save: TBitBtn;
    Pnl_Progress: TPanel;
    Label9: TLabel;
    PgBar: TProgressBar;
    Panel2: TPanel;
    dtp_Pydt: TDateTimePicker;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    CDSet1: TADOQuery;
    Memo1: TMemo;
    StatusBar1: TStatusBar;
    UpdateQuery: TADOQuery;
    stgd_Data: TAdvStringGrid;
    ListBox1: TListBox;
    bbt_Delete: TBitBtn;
    RzPanel3: TRzPanel;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    RzPanel4: TRzPanel;
    rg_JobType: TRzRadioGroup;
    CheckBoxSPARE: TRzCheckBox;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure stgd_DataSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure rg_FileClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure stgd_DataCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure stgd_DataCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure stgd_DataGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
  private
    { Private declarations }
    gJobtype : String;  {처리 직종을 위한 변수}
    ITEM_LIST     : Variant;
    ITEM_PAY_LIST : Variant;
    procedure StrGrid_Setting;
    procedure Pay_Sum_Calc_Procedure;
  public
    { Public declarations }
  end;

var
  GB2301S: TGB2301S;

implementation
uses mUtils, comfunc,GBDMT, PCLASS2, GASPLHT, gba_sp_01;

{$R *.DFM}

procedure TGB2301S.FormCreate(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_Pydt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     dblcbx_Pycd.KeyValue := '1';
     dblcbx_Hospi_Cls.KeyValue := '1';
end;


procedure TGB2301S.StrGrid_Setting;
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
  stgd_Data.Cells[1,0]  := '';
  stgd_Data.Cells[2,0]  := '급여항목';
  stgd_Data.Cells[3,0]  := '항목필드';
  stgd_Data.Cells[4,0]  := '지급금액';

  stgd_Data.Cells[2,1]  := '본봉100%';            stgd_Data.Cells[3,1]  := 'PYMT_HUND';
  stgd_Data.Cells[2,2]  := '본봉';                stgd_Data.Cells[3,2]  := 'PYMT_BON';
  stgd_Data.Cells[2,3]  := '직책수당';            stgd_Data.Cells[3,3]  := 'DUTY_ALW';
  stgd_Data.Cells[2,4]  := '직무수당';            stgd_Data.Cells[3,4]  := 'JOB_ALW';
  stgd_Data.Cells[2,5]  := '진료수당';            stgd_Data.Cells[3,5]  := 'TRT_ALW';
  stgd_Data.Cells[2,6]  := '선택진료수당';        stgd_Data.Cells[3,6]  := 'PRTRT_ALW';
  stgd_Data.Cells[2,7]  := '기술수당';            stgd_Data.Cells[3,7]  := 'TECH_ALW';
  stgd_Data.Cells[2,8]  := '출납수당';            stgd_Data.Cells[3,8]  := 'MNTR_ALW';
  stgd_Data.Cells[2,9]  := '별정수당';            stgd_Data.Cells[3,9]  := 'SPEC_ALW';
  stgd_Data.Cells[2,10] := '감사수당';            stgd_Data.Cells[3,10] := 'AUDT_ALW';
  stgd_Data.Cells[2,11] := '비서수당';            stgd_Data.Cells[3,11] := 'SEC_ALW';
  stgd_Data.Cells[2,12] := '반장수당';            stgd_Data.Cells[3,12] := 'LDR_ALW';
  stgd_Data.Cells[2,13] := '정액수당';            stgd_Data.Cells[3,13] := 'FXMN_ALW';
  stgd_Data.Cells[2,14] := '장기근속수당';        stgd_Data.Cells[3,14] := 'LTERM_ALW';
  stgd_Data.Cells[2,15] := '가계보조수당';        stgd_Data.Cells[3,15] := 'LVSPRT_ALW';
  stgd_Data.Cells[2,16] := '급식보조비';          stgd_Data.Cells[3,16] := 'MEAL_SPRT_M';
  stgd_Data.Cells[2,17] := '교통보조비';          stgd_Data.Cells[3,17] := 'TRAF_SPRT_M';
  stgd_Data.Cells[2,18] := '가족수당';            stgd_Data.Cells[3,18] := 'FAMLY_ALW';
  stgd_Data.Cells[2,19] := '위험수당';            stgd_Data.Cells[3,19] := 'DNGR_ALW';
  stgd_Data.Cells[2,20] := '대우수당';            stgd_Data.Cells[3,20] := 'DWOO_ALW';
  stgd_Data.Cells[2,21] := '대민업무지원비';      stgd_Data.Cells[3,21] := 'OTH1_ALW';
  stgd_Data.Cells[2,22] := '보건수당';            stgd_Data.Cells[3,22] := 'OTH2_ALW';
  stgd_Data.Cells[2,23] := '기타수당';            stgd_Data.Cells[3,23] := 'OTH3_ALW';
  stgd_Data.Cells[2,24] := '감정수당';            stgd_Data.Cells[3,24] := 'OTHER_PY1';
  stgd_Data.Cells[2,25] := '기타지급';            stgd_Data.Cells[3,25] := 'OTHER_PY2';
  stgd_Data.Cells[2,26] := '중고학자금';          stgd_Data.Cells[3,26] := 'TEEN_FEE';
  stgd_Data.Cells[2,27] := '대학학비보조';        stgd_Data.Cells[3,27] := 'UNIV_SPRT';
  stgd_Data.Cells[2,28] := '업무보조비';          stgd_Data.Cells[3,28] := 'PRMT_ALW';
  stgd_Data.Cells[2,29] := '휴일근무수당';        stgd_Data.Cells[3,29] := 'HOLI_ALW';
  stgd_Data.Cells[2,30] := '시간외수당';          stgd_Data.Cells[3,30] := 'OT_ALW';
  stgd_Data.Cells[2,31] := '야간근무수당';        stgd_Data.Cells[3,31] := 'NGT_ALW';
  stgd_Data.Cells[2,32] := '통상야근수당';        stgd_Data.Cells[3,32] := 'NNGT_ALW';
  stgd_Data.Cells[2,33] := '단시간시간급';        stgd_Data.Cells[3,33] := 'PTM_PTMPY';
  stgd_Data.Cells[2,34] := '단시간ＯＴ수당';      stgd_Data.Cells[3,34] := 'PTM_OTPY';
  stgd_Data.Cells[2,35] := '야간가산금';          stgd_Data.Cells[3,35] := 'COO_TRT_ALW';
  stgd_Data.Cells[2,36] := '상여금';              stgd_Data.Cells[3,36] := 'BNS';
  stgd_Data.Cells[2,37] := '특별상여금';          stgd_Data.Cells[3,37] := 'SPC_BNS';
  stgd_Data.Cells[2,38] := '가계지원비';          stgd_Data.Cells[3,38] := 'PTRAIN_MN';
  stgd_Data.Cells[2,39] := '정근수당';            stgd_Data.Cells[3,39] := 'ATT_ALW';
  stgd_Data.Cells[2,40] := '성과급';              stgd_Data.Cells[3,40] := 'INCNTIV';
  stgd_Data.Cells[2,41] := '연월차수당';          stgd_Data.Cells[3,41] := 'NOREST_ALW';


  stgd_Data.Cells[2,42] := '급여갑근세';          stgd_Data.Cells[3,42] := 'PY_GATAX';
  stgd_Data.Cells[2,43] := '급여세액공제';        stgd_Data.Cells[3,43] := 'PY_TAX_D';
  stgd_Data.Cells[2,44] := '급여기금출연금';      stgd_Data.Cells[3,44] := 'PY_FUND_MN';
  stgd_Data.Cells[2,45] := '갑근세징수액';        stgd_Data.Cells[3,45] := 'PY_GATAX_C';
  stgd_Data.Cells[2,46] := '급여주민세';          stgd_Data.Cells[3,46] := 'PY_RES_TAX';
  stgd_Data.Cells[2,47] := '상여갑근세';          stgd_Data.Cells[3,47] := 'BNS_GATAX';
  stgd_Data.Cells[2,48] := '상여세액공제';        stgd_Data.Cells[3,48] := 'BNS_TAX_D';
  stgd_Data.Cells[2,49] := '상여기금출연';        stgd_Data.Cells[3,49] := 'BNS_FUND_MN';
  stgd_Data.Cells[2,50] := '상여갑근세징수';      stgd_Data.Cells[3,50] := 'BNS_GATAX_C';
  stgd_Data.Cells[2,51] := '상여주민세';          stgd_Data.Cells[3,51] := 'BNS_RES_TAX';
  stgd_Data.Cells[2,52] := '재형저축';            stgd_Data.Cells[3,52] := 'JAEH_SVG';
  stgd_Data.Cells[2,53] := '근로자장기저축';      stgd_Data.Cells[3,53] := 'WKER_SVG';
  stgd_Data.Cells[2,54] := '농어촌특별세';        stgd_Data.Cells[3,54] := 'RURAL_TAX';
  stgd_Data.Cells[2,55] := '비과세';              stgd_Data.Cells[3,55] := 'EXEMPT';
  stgd_Data.Cells[2,56] := '교원공제금';          stgd_Data.Cells[3,56] := 'TEACH_MN';
  stgd_Data.Cells[2,57] := '교원공제대출';        stgd_Data.Cells[3,57] := 'TEACH_LND';
  stgd_Data.Cells[2,58] := '국민연금';            stgd_Data.Cells[3,58] := 'NPEN_MONY';
  stgd_Data.Cells[2,59] := '의료보험료';          stgd_Data.Cells[3,59] := 'CAREINS_MN';
  stgd_Data.Cells[2,60] := '마을금고상환';        stgd_Data.Cells[3,60] := 'VILBNK_RPY';
  stgd_Data.Cells[2,61] := '노조회비';            stgd_Data.Cells[3,61] := 'UNFEE_DED';
  stgd_Data.Cells[2,62] := '기숙사비';            stgd_Data.Cells[3,62] := 'DON_DED';
  stgd_Data.Cells[2,63] := '장기발전기금';        stgd_Data.Cells[3,63] := 'LFUND_DED';
  stgd_Data.Cells[2,64] := '간호협회비';          stgd_Data.Cells[3,64] := 'ASCN_DED';
  stgd_Data.Cells[2,65] := '함수회비';            stgd_Data.Cells[3,65] := 'HAMSU_DED';
  stgd_Data.Cells[2,66] := '주차요금';            stgd_Data.Cells[3,66] := 'PARKI_DED';
  stgd_Data.Cells[2,67] := '은행대출상환';        stgd_Data.Cells[3,67] := 'BNKLN_DED';
  stgd_Data.Cells[2,68] := '기부금';              stgd_Data.Cells[3,68] := 'DONAT_MONY';
  stgd_Data.Cells[2,69] := '의치과회비';          stgd_Data.Cells[3,69] := 'OTH_TENNIS';
  stgd_Data.Cells[2,70] := '정산예치금';          stgd_Data.Cells[3,70] := 'OTH_INLAB';
  stgd_Data.Cells[2,71] := '고용보험';            stgd_Data.Cells[3,71] := 'EMP_INS';
  stgd_Data.Cells[2,72] := '산재보험';            stgd_Data.Cells[3,72] := 'INDI_INS';
  stgd_Data.Cells[2,73] := '공제액계';            stgd_Data.Cells[3,73] := 'D_MONY_SUM';
  stgd_Data.Cells[2,74] := '급여총액';            stgd_Data.Cells[3,74] := 'PY_T_SUM';
  stgd_Data.Cells[2,75] := '실수령액';            stgd_Data.Cells[3,75] := 'NETINCOM';
  stgd_Data.Cells[2,76] := '채권가압류';          stgd_Data.Cells[3,76] := 'CREDIT_FS';
  stgd_Data.Cells[2,77] := '당직비';              stgd_Data.Cells[3,77] := 'ONWTCH_MN';
  stgd_Data.Cells[2,78] := '효도휴가비';          stgd_Data.Cells[3,78] := 'TVAC_BON';
  stgd_Data.Cells[2,79] := '연구보조비';          stgd_Data.Cells[3,79] := 'RSRCH_ALW';
  stgd_Data.Cells[2,80] := '국고교원보조';        stgd_Data.Cells[3,80] := 'NT_TEACH_S';
  stgd_Data.Cells[2,81] := '정액교육지원비';      stgd_Data.Cells[3,81] := 'FX_EDU_S';
  stgd_Data.Cells[2,82] := '교재연구비';          stgd_Data.Cells[3,82] := 'TEXT_RSRCH';
  stgd_Data.Cells[2,83] := '교수직연구비';        stgd_Data.Cells[3,83] := 'PROF_RSRCH';
  stgd_Data.Cells[2,84] := '교수직치과성과급';    stgd_Data.Cells[3,84] := 'PROF_DENBN';
  stgd_Data.Cells[2,85] := '명절근무수당';        stgd_Data.Cells[3,85] := 'TVAC_WKALW';
  stgd_Data.Cells[2,86] := '별정직책수당';        stgd_Data.Cells[3,86] := 'SP_C_ALW';
  stgd_Data.Cells[2,87] := '별정업무보조수당';    stgd_Data.Cells[3,87] := 'SP_P_ALW';
  stgd_Data.Cells[2,88] := '별정전문직수당';      stgd_Data.Cells[3,88] := 'SP_E_ALW';
  stgd_Data.Cells[2,89] := '통상임금';            stgd_Data.Cells[3,89] := 'NORMAL_SAL';
  stgd_Data.Cells[2,90] := '생휴공제';            stgd_Data.Cells[3,90] := 'OTH_D_MN2';
  stgd_Data.Cells[2,91] := '기타공제1';           stgd_Data.Cells[3,91] := 'OTH_D_MN1';
  stgd_Data.Cells[2,92] := '정산예치금';          stgd_Data.Cells[3,92] := 'DEPOSIT';
  stgd_Data.Cells[2,93] := '차액보전금';          stgd_Data.Cells[3,93] := 'OTH_DR';



  for i := 1 to stgd_Data.RowCount - 1 do
  begin
     stgd_Data.AddCheckBox(1,i,True,True);
     stgd_Data.Cells[7,i] := 'N';
     stgd_Data.Cells[0,i] := IntToStr(i);
  end;

//  For i := 1 to stgd_Data.ColCount - 1 do
//  begin
//    AutoSizeGridColumnSync(stgd_Data,i);
//  end;
  stgd_Data.ColWidths[1] := 20;
  stgd_Data.ColWidths[2] := 120;
  stgd_Data.ColWidths[3] := 0;
  stgd_Data.ColWidths[4] := 120;
  stgd_Data.ColWidths[5] := 0;
  stgd_Data.ColWidths[6] := 0;
  stgd_Data.ColWidths[7] := 0;
  stgd_Data.ColWidths[8] := 0;
  stgd_Data.ColWidths[9] := 0;
end;

procedure TGB2301S.FormShow(Sender: TObject);
begin
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
  StrGrid_Setting;
end;

procedure TGB2301S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  with CDSet1 do
    if  ( State in [dsEdit, dsInsert] ) then
      case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                      [mbYes,mbNo,mbCancel], 0 ) of
        mrYes : Post;
        mrCancel : Cancel;
    end;
  if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
  if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := False;
end;

procedure TGB2301S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2301S := nil;
  Action := caFree;
end;

procedure TGB2301S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  Close;
end;

procedure TGB2301S.bbt_CancelClick(Sender: TObject);
var
  nRow,i : Integer;
begin
(*
  // 변경된 내용을 초기화한다.
  for i := 0 to lb_Modify.Items.Count-1 do
  begin
    nRow := StrToInt(lb_Modify.Items[i]);
    stgd_Data.Cells[3,nRow] := '';
    stgd_Data.Cells[4,nRow] := '';
  end;

  lb_Modify.Items.Clear;
*)
end;

procedure TGB2301S.stgd_DataSelectCell(Sender: TObject; Col, Row: Integer;
  var CanSelect: Boolean);
begin
  if (Col = 2) or (Col = 4) then
    stgd_Data.Options := stgd_Data.Options-[goEditing]
  else
  begin
    if CDSet1.IsEmpty then
      stgd_Data.Options := stgd_Data.Options-[goEditing]
    else
      stgd_Data.Options := stgd_Data.Options+[goEditing];
  end;
end;


procedure TGB2301S.rg_FileClick(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  //if rg_File.ItemIndex = 0 then
  //  CDSet1.ProviderName := EP_MOSAL.Name
  //else
  //  CDSet1.ProviderName := EP_YSAL.Name;
end;

procedure TGB2301S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB2301S.stgd_DataCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and ((ACol = 1) or (ACol = 4)) Then
        CanEdit := True;
end;

procedure TGB2301S.stgd_DataCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then begin
        if State = True Then
           stgd_Data.Cells[7,ARow] := 'Y'
        else
           stgd_Data.Cells[7,ARow] := 'N';
     end;
end;

procedure TGB2301S.Pay_Sum_Calc_Procedure;
var
 ACol,ARow : Integer;
 G_Sum,Py_Sum,N_Sum,i_NTMP3,i_NTMP1,i_NTMP2 : Double;
begin
  G_Sum  := 0;
  Py_Sum := 0;
  N_Sum  := 0;
  i_NTMP1 := 0;
  i_NTMP2 := 0;
  i_NTMP3 := 0;
  For ARow := 1 to stgd_Data.RowCount - 1 do
  begin
    if Trim(stgd_Data.Cells[4,ARow]) <> '' then
       i_NTMP1 := StrToFloat(DeleteComma(Trim(stgd_Data.Cells[4,ARow])))
    else
       i_NTMP1 := 0;

    if Trim(stgd_Data.Cells[5,ARow]) <> '' then
       i_NTMP3 := StrToFloat(DeleteComma(Trim(stgd_Data.Cells[6,ARow])))
    else
       i_NTMP3 := 0;

    if ((Trim(stgd_Data.Cells[8,ARow]) = 'S') or (Trim(stgd_Data.Cells[8,ARow]) = 'SN')) then
    begin
      if Trim(stgd_Data.Cells[7,ARow]) = 'Y' then
         Py_Sum := Py_Sum + i_NTMP3
      else
         Py_Sum := Py_Sum + i_NTMP1;
    end;
    if ((Trim(stgd_Data.Cells[8,ARow]) = 'N') or (Trim(stgd_Data.Cells[8,ARow]) = 'SN')) then
    begin
      if Trim(stgd_Data.Cells[7,ARow]) = 'Y' then
         N_Sum := N_Sum + i_NTMP3
      else
         N_Sum := N_Sum + i_NTMP1;
    end;
    if ((Trim(stgd_Data.Cells[8,ARow]) = 'G') ) then
    begin
//      if ((rg_JobType.ItemIndex <> 2)  and (stgd_Data.Cells[3,ARow] := 'EMP_INS')) then
      if rg_JobType.ItemIndex <> 2  then
      begin
          if Trim(stgd_Data.Cells[7,ARow]) = 'Y' then
             G_Sum := G_Sum + i_NTMP3
          else
             G_Sum := G_Sum + i_NTMP1;
      end
      else
      begin
        if (stgd_Data.Cells[3,ARow] <> 'EMP_INS') then
        begin
          if Trim(stgd_Data.Cells[7,ARow]) = 'Y' then
             G_Sum := G_Sum + i_NTMP3
          else
             G_Sum := G_Sum + i_NTMP1;
        end;
      end;
    end;

    if (Trim(stgd_Data.Cells[9,ARow]) = 'A')   then
    begin
      if rg_JobType.ItemIndex <> 2  then
      begin
          if Trim(stgd_Data.Cells[7,ARow]) = 'Y' then
             i_NTMP2 := i_NTMP2 + i_NTMP3
          else
             i_NTMP2 := i_NTMP2 + i_NTMP1;
      end;
    end;
  end;
     stgd_Data.Cells[6,73] := FormatFloat('###,##0',G_Sum);  //'공제액계';
     stgd_Data.Cells[6,74] := FormatFloat('###,##0',Py_Sum); // '급여총액';
     stgd_Data.Cells[6,75] := FormatFloat('###,##0',Py_Sum - G_Sum); // '실수령액';
     stgd_Data.Cells[6,89] := FormatFloat('###,##0',N_Sum);  //''통상임금';


     if rg_JobType.ItemIndex <> 2  then
     stgd_Data.Cells[6,71] := FormatFloat('###,##0',KRound(Trunc(( StrToFloat(DeleteComma(Trim(stgd_Data.Cells[6,74]))) - i_NTMP2) * 0.0045))) ;

     if Trim(stgd_Data.Cells[4,73]) <> Trim(stgd_Data.Cells[6,73]) then
     begin
       stgd_Data.Cells[7,73] := 'Y';
       stgd_Data.SetCheckBoxState(1,73,True);
     end;
     if Trim(stgd_Data.Cells[4,74]) <> Trim(stgd_Data.Cells[6,74]) then
     begin
       stgd_Data.Cells[7,74] := 'Y';
       stgd_Data.SetCheckBoxState(1,74,True);
     end;
     if Trim(stgd_Data.Cells[4,75]) <> Trim(stgd_Data.Cells[6,75]) then
     begin
       stgd_Data.Cells[7,75] := 'Y';
       stgd_Data.SetCheckBoxState(1,75,True);
     end;
     if Trim(stgd_Data.Cells[4,89]) <> Trim(stgd_Data.Cells[6,89]) then
     begin
       stgd_Data.Cells[7,89] := 'Y';
       stgd_Data.SetCheckBoxState(1,89,True);
     end;
     if Trim(stgd_Data.Cells[4,71]) <> Trim(stgd_Data.Cells[6,71]) then
     begin
       stgd_Data.Cells[7,71] := 'Y';
       stgd_Data.SetCheckBoxState(1,71,True);
     end;

end;

procedure TGB2301S.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
var
 sTemp : String;
begin
   with stgd_Data.Canvas do
   begin
     if stgd_Data.Cells[7,ARow] = 'Y' then
     begin
       sTemp := Trim(stgd_Data.Cells[2,ARow]);
     end
     else
     begin
     end;
   end;
end;

procedure TGB2301S.stgd_DataGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if (ARow > 0) then
   begin
     if (ACol = 2) or (ACol = 1) then
      HAlign :=  taCenter
     else
      HAlign :=  taRightJustify;
   end
   else
   begin
     if ARow = 0 then
       HAlign :=  taCenter
   end;
end;

procedure TGB2301S.bbt_SaveClick(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  ipay_dt, ipay_cd, ispc_rate,
  ibns_kind, ikita1, ikita2, iid_wk : String;
  Cnt,i,j,iid_unfee : Integer;
  ijobtype1_cd, iid_calc, ijiyul : String;
begin
     if MessageDlg('급여일자 = ' + DateToStr2(dtp_Pydt.Date) + #13 +
                   '지급코드 = ' + dblcbx_Pycd.Text + #13 +
                   '지급병원 = ' + dblcbx_Hospi_Cls.Text + #13 +
                   '월별급여DATA를 생성하시겠습니까?',
                   mtConfirmation, [mbYes,mbNo], 0 ) = mrNo then
        Exit;

     try
        GASPLHS := TGASPLHS.create(Application);
        GASPLHS.Lbl_Message.Caption := '급여 처리 중입니다...';
        GASPLHS.Show;
        GASPLHS.Refresh;

        if rg_JobType.ItemIndex < 0 then begin
           MessageDlg('직종을 선택하십시요',mtWarning,[mbOK],0);
           Exit;
        end;

        {직종판단함수 Call}
        //gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
        gJobtype :=  JobType1_3_NCheck(rg_JobType.ItemIndex);
        ijobtype1_cd := gJobtype ;

        ipay_dt      := DateToStr2( dtp_Pydt.Date );
        ipay_cd      := dblcbx_Pycd.KeyValue;

        ITEM_LIST     := VarArrayCreate([0,0],VarOleStr);
        ITEM_PAY_LIST := VarArrayCreate([0,0],VarOleStr);
        
        ITEM_LIST     := VarArrayCreate([0, stgd_Data.RowCount - 1], VarOleStr);
        ITEM_PAY_LIST := VarArrayCreate([0, stgd_Data.RowCount - 1], VarOleStr);

        for i := 0 to stgd_Data.RowCount - 1 do begin
            ITEM_LIST[i]     :=  Trim(stgd_Data.Cells[3,i + 1]);
            if Trim(stgd_Data.Cells[4,i + 1]) <> '' then
               ITEM_PAY_LIST[i] :=  Trim(stgd_Data.Cells[4,i + 1])
            else
                ITEM_PAY_LIST[i] := '0';
        end;

        
        rc := sp_gba_calc01_proc(ipay_dt,
                                 ipay_cd,
                                 gJobtype,
                                 ITEM_PAY_LIST,                                 // 처리할 개인번호 갯수
                                 ITEM_LIST,
                                 ListBox1,                                      // 처리할 개인번호 배열
                                 CheckBoxSPARE.Checked);                        //건강보험료 생성여부
        if rc <> 0 then begin
           ShowMessage( oerrmsg );
        end
        else
            showmessage( '급여계산이 완료되었습니다.');
     finally
            GASPLHS.Hide;
            GASPLHS.Free;
     end;
end;

procedure TGB2301S.bbt_DeleteClick(Sender: TObject);
var
  rc: longint;
  oerrmsg: String;
  ipay_dt, ipay_cd, ispc_rate,
  ibns_kind, ikita1, ikita2, iid_wk : String;
  Cnt,i,j,iid_unfee : Integer;
  ijobtype1_cd, iid_calc, ijiyul : String;
begin
      if rg_JobType.ItemIndex < 0 then
      begin
           MessageDlg('직종을 선택하십시요',mtWarning,[mbOK],0);
           Exit;
      end;

      {직종판단함수 Call}
      gJobtype := JobType1_3Check(rg_JobType.ItemIndex);
      ijobtype1_cd := gJobtype ;

      ipay_dt      := DateToStr2( dtp_Pydt.Date );
      ipay_cd      := dblcbx_Pycd.KeyValue;
     if MessageDlg(ipay_dt + ' ' + dblcbx_Pycd.Text + ' ' +
                   rg_JobType.Items[rg_JobType.ItemIndex] + ' '
                   + '의' + #13 + '월별급여 DATA를 정말로 삭제하시겠습니까?',
                  mtWarning,[mbYes,mbNo],0) = mrNo then      Exit;

      with UpdateQuery do
      begin
        Sql.Clear;
        Sql.Add('DELETE FROM GBMOSALT ');
        Sql.Add(' WHERE PY_DT = '      + '''' + Trim(ipay_dt) + ''' ');
        Sql.Add('  AND JOBTYPE1_CD = ' + '''' + Trim(ijobtype1_cd) + ''' ');
        Sql.Add('  AND PY_CD = '       + '''' + Trim(ipay_cd) + ''' ');
        ExecSql;
      end;
end;

end.
