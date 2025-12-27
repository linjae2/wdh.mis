unit GB2300TN;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, ComCtrls, StdCtrls, RzPanel, DBCtrls, RzRadGrp,
  Buttons, ExtCtrls, Grids, AdvObj, BaseGrid, AdvGrid;

type
  TGB2300SN = class(TForm)
    stgd_Data: TAdvStringGrid;
    Panel1: TPanel;
    bbt_Save: TBitBtn;
    bbt_Insert: TBitBtn;
    bbt_Delete: TBitBtn;
    Pnl_Progress: TPanel;
    Label9: TLabel;
    PgBar: TProgressBar;
    Panel2: TPanel;
    Label6: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label10: TLabel;
    rg_JobType: TRzRadioGroup;
    rg_File: TRzRadioGroup;
    bbt_Query: TBitBtn;
    ed_Id: TEdit;
    dtp_Pydt: TDateTimePicker;
    ed_Name: TEdit;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    gbx_Py_T_Sum: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    lb_py_bef: TLabel;
    lb_py_aft: TLabel;
    gbx_D_Mony_Sum: TGroupBox;
    Label5: TLabel;
    Label7: TLabel;
    lb_d_bef: TLabel;
    lb_d_aft: TLabel;
    gbx_Netincom: TGroupBox;
    Label8: TLabel;
    Label11: TLabel;
    lb_net_bef: TLabel;
    lb_net_aft: TLabel;
    RzPanel3: TRzPanel;
    RzPanel1: TRzPanel;
    bbt_Exit: TBitBtn;
    StatusBar1: TStatusBar;
    DS1: TDataSource;
    CDSet1: TADOQuery;
    UpdateQuery: TADOQuery;
    DQuery: TADOQuery;
    Label12: TLabel;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure dtp_PydtChange(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure bbt_InsertClick(Sender: TObject);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure stgd_DataCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: String; var Valid: Boolean);
    procedure stgd_DataCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure stgd_DataGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
    procedure ed_IdChange(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure stgd_DataCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
  private
    { Private declarations }

      gJobtype: string; {처리 직종을 위한 변수}
      procedure prQueryRet;
      procedure StrGrid_Setting;

      procedure Pay_Sum_Calc_Procedure;
      function  Pay_P_Sum_Calc: Integer; //급여총액
      function  DCut_10(x: Integer): Integer;
      Function  GBMOSALT2300N_I1(m_p_ID    ,
                                 m_pPY_DT  ,
                                 m_pPY_CD  ,
                                 m_pRG_FILE,
                                 m_pEDIT_ID,
                                 m_pHOSPI_CLS : Variant ) : integer;

  public
    { Public declarations }

  end;

var
  GB2300SN: TGB2300SN;

implementation

uses mUtils, comfunc, GBDMT, PCLASS2, GASPLHT, GB1112T;

{$R *.dfm}

function TGB2300SN.DCut_10(x: Integer): Integer;
begin
   Result := x - (x mod 10);
end;

procedure TGB2300SN.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB2300SN := nil;
   Action   := caFree;
end;

procedure TGB2300SN.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
            [mbYes, mbNo, mbCancel], 0) of
            mrYes: Post;
            mrCancel: Cancel;
         end;
   if GBDMS.CDSet_Py_Kind.Active = True then
      GBDMS.CDSet_Py_Kind.Active := False;
   if GBDMS.CDSet101.Active = True then
      GBDMS.CDSet101.Active := False;
end;

procedure TGB2300SN.FormShow(Sender: TObject);
begin
   if GBDMS.CDSet_Py_Kind.Active = False then
      GBDMS.CDSet_Py_Kind.Active := True;
   if GBDMS.CDSet101.Active = False then
      GBDMS.CDSet101.Active := True;
   StrGrid_Setting;

   ed_Id.SetFocus;

end;

procedure TGB2300SN.FormCreate(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   dtp_Pydt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   GBDMS.CDSet_Sysdate.Active := False;
   dblcbx_Pycd.KeyValue       := '1';
   dblcbx_Hospi_Cls.KeyValue  := '1';
end;

procedure TGB2300SN.StrGrid_Setting;
var
   i, j: Integer;
begin
   stgd_Data.RowCount := 16;
   stgd_Data.Clear();

   stgd_Data.Cells[0, 0] := '';
   stgd_Data.Cells[1, 0] := '';
   stgd_Data.Cells[2, 0] := '급여항목';
   stgd_Data.Cells[3, 0] := '항목필드';
   stgd_Data.Cells[4, 0] := '변경전';
   stgd_Data.Cells[5, 0] := '가감금액';
   stgd_Data.Cells[6, 0] := '변경후';
   stgd_Data.Cells[2, 1] := '기본급';
   stgd_Data.Cells[8, 1] := 'SN';
   stgd_Data.Cells[9, 1] := '';
   stgd_Data.Cells[3, 1] := 'PYMT_BON';
   stgd_Data.Cells[2, 2] := '직책수당';
   stgd_Data.Cells[8, 2] := 'SN';
   stgd_Data.Cells[9, 2] := '';
   stgd_Data.Cells[3, 2] := 'DUTY_ALW';
   stgd_Data.Cells[2, 3] := '장애인진료수당';
   stgd_Data.Cells[8, 3] := 'SN';
   stgd_Data.Cells[9, 3] := 'A';
   stgd_Data.Cells[3, 3] := 'OTH5_ALW';
   stgd_Data.Cells[2, 4] := '휴일근무수당';
   stgd_Data.Cells[8, 4] := 'S';
   stgd_Data.Cells[9, 4] := '';
   stgd_Data.Cells[3, 4] := 'HOLI_ALW';
   stgd_Data.Cells[2, 5] := '시간외수당';
   stgd_Data.Cells[8, 5] := 'S';
   stgd_Data.Cells[9, 5] := '';
   stgd_Data.Cells[3, 5] := 'OT_ALW';
   stgd_Data.Cells[2, 6] := '가족수당';
   stgd_Data.Cells[8, 6] := 'S';
   stgd_Data.Cells[9, 6] := '';
   stgd_Data.Cells[3, 6] := 'FAMLY_ALW';
   stgd_Data.Cells[2, 7] := '성과수당';
   stgd_Data.Cells[8, 7] := 'S';
   stgd_Data.Cells[9, 7] := '';
   stgd_Data.Cells[3, 7] := 'BNS';
   stgd_Data.Cells[2, 8] := '기타지급';
   stgd_Data.Cells[8, 8] := 'S';
   stgd_Data.Cells[9, 8] := '';
   stgd_Data.Cells[3, 8] := 'OTHER_PY2';
   stgd_Data.Cells[2, 9] := '여름휴가비';
   stgd_Data.Cells[8, 9] := 'S';
   stgd_Data.Cells[9, 9] := '';
   stgd_Data.Cells[3, 9] := 'STVAC_BON';
   stgd_Data.Cells[2,10] := '선택적복지수당';
   stgd_Data.Cells[8,10] := 'S';
   stgd_Data.Cells[9,10] := '';
   stgd_Data.Cells[3,10] := 'WFARE_ALW';
   stgd_Data.Cells[2,11] := '연월차수당';
   stgd_Data.Cells[8,11] := 'S';
   stgd_Data.Cells[9,11] := '';
   stgd_Data.Cells[3,11] := 'NOREST_ALW';
   stgd_Data.Cells[2,12] := '명절휴가비';
   stgd_Data.Cells[8,12] := 'S';
   stgd_Data.Cells[9,12] := '';
   stgd_Data.Cells[3,12] := 'TVAC_BON';
   stgd_Data.Cells[2,13] := '격려금';
   stgd_Data.Cells[8,13] := 'S';
   stgd_Data.Cells[9,13] := '';
   stgd_Data.Cells[3,13] := 'INCENTIVE';
   stgd_Data.Cells[2,14] := '급여총액';
   stgd_Data.Cells[8,14] := 'PY_T_SUM';
   stgd_Data.Cells[9,14] := '';
   stgd_Data.Cells[3,14] := 'PY_T_SUM';
   stgd_Data.Cells[2,15] := '자기개발비';
   stgd_Data.Cells[8,15] := 'S';
   stgd_Data.Cells[9,15] := '';
   stgd_Data.Cells[3,15] := 'SELF_DEVELOP';



   for i := 1 to stgd_Data.RowCount - 1 do
   begin
      stgd_Data.AddCheckBox(1, i, False, False);
      stgd_Data.Cells[7, i] := 'N';
      stgd_Data.Cells[0, i] := IntToStr(i);
   end;


   stgd_Data.ColWidths[1] := 20;
   stgd_Data.ColWidths[2] := 180;
   stgd_Data.ColWidths[3] := 0;
   stgd_Data.ColWidths[4] := 120;
   stgd_Data.ColWidths[5] := 120;
   stgd_Data.ColWidths[6] := 120;
   stgd_Data.ColWidths[7] := 0;//60;
   stgd_Data.ColWidths[8] := 0;//60;
   stgd_Data.ColWidths[9] := 0;//60;
end;

procedure TGB2300SN.dtp_PydtChange(Sender: TObject);
begin
StrGrid_Setting;
end;

procedure TGB2300SN.bbt_QueryClick(Sender: TObject);
begin
   StrGrid_Setting;

   if (Length(ed_Id.Text) > 0) and
      (Length(ed_Id.Text) < 7) then
   begin
      MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      ed_Id.Clear;
      ed_Id.SetFocus;
   end
   else
      prQueryRet;
end;

procedure TGB2300SN.prQueryRet;
var
   i, n_Row: Integer;
   sDate : string;
   s_Year: string;
begin

   lb_py_bef.Caption  := '';
   lb_py_aft.Caption  := '';
   lb_d_bef.Caption   := '';
   lb_d_aft.Caption   := '';
   lb_net_bef.Caption := '';
   lb_net_aft.Caption := '';

   if Length(Trim(ed_ID.Text)) <> 7 then
   begin
      ShowMessage('개인번호를 입력하세요 !');
      ed_ID.SetFocus;
      Exit;
   end;

   sDate := DateToStr2(dtp_Pydt.Date);

   if rg_File.ItemIndex = 0 then
   begin
      with CDSet1 do
      begin
         try
            GASPLHS := TGASPLHS.create(Application);
            GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
            GASPLHS.Show;
            GASPLHS.Refresh;
            Sql.Clear;
            Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD   , ');
            for i := 1 to stgd_Data.RowCount - 1 do
            begin
               Sql.Add('           ISNULL(' + Trim(stgd_Data.Cells[3, i]) + ',0) ' + Trim(stgd_Data.Cells[3, i]) + ',')
            end;
            Sql.Add('             EDIT_ID ,isnull(D_MONY_SUM,0) D_MONY_SUM, isnull(NETINCOM,0) NETINCOM ');
            Sql.Add('   FROM GBCAMOSALT             ');
            Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''                                     ');
            Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''                      ');
            Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''             ');
            Sql.Add('     AND JOBTYPE1_CD = ' + '''' + JobType1_3_NCheck(rg_JobType.ItemIndex) + '''   ');
            Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID)                      ');
            Open;
         finally
            GASPLHS.Hide;
            GASPLHS.Free;
         end;
      end;
   end ;


   if CDSet1.RecordCount < 1 then
   begin

      MessageDlg('해당 자료가 없습니다. ' + #13 +
         '신규로 입력하시려면 입력버튼을 누르십시요.',
         mtConfirmation, [mbOk], 0);
      stgd_Data.Options := stgd_Data.Options - [goEditing];
      Exit;
   end
   else
   begin
      {변경전 금액을 보여준다.}
      if (CDSet1.FieldByName('PY_T_SUM').AsFloat) < 0 then
         lb_py_bef.Caption :=
            '-' + InsertComma(FloatToStr(-(CDSet1.FieldByName('PY_T_SUM').AsFloat)))
      else
         lb_py_bef.Caption := InsertComma(FloatToStr(CDSet1.FieldByName('PY_T_SUM').AsFloat));

      if (CDSet1.FieldByName('D_MONY_SUM').AsFloat) < 0 then
         lb_d_bef.Caption :=
            '-' + InsertComma(FloatToStr(-(CDSet1.FieldByName('D_MONY_SUM').AsFloat)))
      else
         lb_d_bef.Caption := InsertComma(FloatToStr(CDSet1.FieldByName('D_MONY_SUM').AsFloat));

      if (CDSet1.FieldByName('NETINCOM').AsFloat) < 0 then
         lb_net_bef.Caption :=
            '-' + InsertComma(FloatToStr(-(CDSet1.FieldByName('NETINCOM').AsFloat)))
      else
         lb_net_bef.Caption := InsertComma(FloatToStr(CDSet1.FieldByName('NETINCOM').AsFloat));

      stgd_Data.Options := stgd_Data.Options + [goEditing];
   end;

   ed_Name.Text := CDSet1.FieldByName('NM').AsString;

   for i := 1 to stgd_Data.RowCount - 1 do
   begin
      stgd_Data.Cells[4, i]      := FormatFloat('###,##0', CDSet1.FieldByName(Trim(stgd_Data.Cells[3, i])).AsFloat);
      stgd_Data.Alignments[4, i] := taRightJustify;
   end;

end;

procedure TGB2300SN.bbt_InsertClick(Sender: TObject);
var
   rc: integer;
   RpcErrorMsg: TPchar;
begin
   if (Length(ed_Id.Text) = 0) then
   begin
      MessageDlg('개인번호를 정확히 입력하십시요.', mtWarning, [mbOK], 0);
      ed_Id.SetFocus;
      Exit;
   end;

   if MessageDlg('급여일자 = ' + DateToStr2(dtp_Pydt.Date) + #13 +
      '지급코드 = ' + dblcbx_Pycd.Text + #13 +
      '지급병원 = ' + dblcbx_Hospi_Cls.Text + #13 +
      '개인번호 = ' + ed_Id.Text + ' 의 조건으로 ' + #13 +
      '월별급여DATA를 생성하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) = mrNo then
      Exit;
   {조건에 해당하는 자료 추가}
   rc := GBMOSALT2300N_I1( Trim(ed_Id.Text)         ,
                           DateToStr2(dtp_Pydt.Date),
                           dblcbx_Pycd.KeyValue     ,
                           rg_File.ItemIndex        ,
                           s_UserId                 ,
                           dblcbx_Hospi_Cls.KeyValue);
   if rc > -1 then
   begin
      ShowMessage('저장 성공하였습니다.');
      bbt_QueryClick(Sender);
   end
   else
   begin
      ShowMessage('저장실패하였습니다. 확인하십시요.');
   end;
end;

Function TGB2300SN.GBMOSALT2300N_I1(m_p_ID      ,
                                    m_pPY_DT    ,
                                    m_pPY_CD    ,
                                    m_pRG_FILE  ,
                                    m_pEDIT_ID  ,
                                    m_pHOSPI_CLS : Variant ) : integer;
var
   DQuery: TADOQuery;

begin
  Result := 0;
  DQuery := TADOQuery.Create(Application);
  DQuery.Connection := GBDMS.ADOConnection1;
  with DQuery do begin
     Try
               Sql.Clear;
               Sql.Add('  INSERT INTO GBCAMOSALT  (  ');
               Sql.ADD('       PY_DT          ');
               Sql.ADD('  ,    PY_CD          ');
               Sql.ADD('  ,    HOSPI_CLS      ');
               Sql.ADD('  ,    END_CLS        ');
               Sql.Add('  ,    ID             ');
               Sql.ADD('  ,    JOBTYPE_CD     ');
               Sql.ADD('  ,    NM             ');
               Sql.ADD('  ,    SSN            ');
               Sql.ADD('  ,    JOBTYPE1_CD    ');
               Sql.ADD('  ,    POSRK_CD       ');
               Sql.ADD('  ,    NEW_PYSTEP     ');
               Sql.ADD('  ,    OLD_PYSTEP     ');
               Sql.ADD('  ,    CU_DUTY_CD     ');
               Sql.ADD('  ,    COST_UNT_CD    ');
               Sql.ADD('  ,    PYSTEP_DT      ');
               Sql.ADD('  ,    IN_HOSPI_DT    ');
               Sql.ADD('  ,    ENTR_CLS_CD    ');
               Sql.ADD('  ,    OLD_ID         ');
               Sql.ADD('  ,    RINSU_CP       ');
               Sql.ADD('  ,    RINSU_NO       ');
               Sql.ADD('  ,    RET_PEN_CP     ');
               Sql.ADD('  ,    RET_PEN_NO     ');
               Sql.ADD('  ,    PYBON_CLS      ');
               Sql.ADD('  ,    OTH_CLS        ');
               Sql.ADD('  ,    SPSE           ');
               Sql.ADD('  ,    DTAX_SPRT      ');
               Sql.ADD('  ,    SPRT           ');
               Sql.ADD('  ,    ROLD_SPRT      ');
               Sql.ADD('  ,    CRIPPLE        ');
               Sql.ADD('  ,    F_HUSEH        ');
               Sql.ADD('  ,    NO_HOUSE       ');
               Sql.ADD('  ,    DINCM_D        ');
               Sql.ADD('  ,    SPARE_1        ');
               Sql.ADD('  ,    SPARE_2        ');
               Sql.ADD('  ,    CAREINS_MN     ');
               Sql.ADD('  ,    DUTY_ALWCD     ');
               Sql.ADD('  ,    TECH_ALWCD     ');
               Sql.ADD('  ,    MNTR_ALWCD     ');
               Sql.ADD('  ,    SPEC_ALWCD     ');
               Sql.ADD('  ,    SP_C_ALWCD     ');
               Sql.ADD('  ,    SP_P_ALWCD     ');
               Sql.ADD('  ,    SP_E_ALWCD     ');
               Sql.ADD('  ,    AUDT_ALWCD     ');
               Sql.ADD('  ,    SEC_ALWCD      ');
               Sql.ADD('  ,    LDR_ALWCD      ');
               Sql.ADD('  ,    FXMN_ALWCD     ');
               Sql.ADD('  ,    DNGR_ALWCD     ');
               Sql.ADD('  ,    DWOO_ALWCD     ');
               Sql.ADD('  ,    PRMT_ALWCD     ');
               Sql.ADD('  ,    OTH1_ALWCD     ');
               Sql.ADD('  ,    OTH2_ALWCD     ');
               Sql.ADD('  ,    OTH3_ALWCD     ');
               Sql.ADD('  ,    OTH4_ALWCD     ');
               Sql.ADD('  ,    OTH5_ALWCD     ');
               Sql.ADD('  ,    UNFEE_DEDCD    ');
               Sql.ADD('  ,    DON_DEDCD      ');
               Sql.ADD('  ,    LFUND_DEDCD    ');
               Sql.ADD('  ,    ASCN_DEDCD     ');
               Sql.ADD('  ,    HAMSU_DEDCD    ');
               Sql.ADD('  ,    PARKI_DEDCD    ');
               Sql.ADD('  ,    BNKLN_DEDCD    ');
               Sql.ADD('  ,    TENI_DEDCD     ');
               Sql.ADD('  ,    DOCT_DEDCD     ');
               Sql.ADD('  ,    IMMI_DEDCD     ');
               Sql.ADD('  ,    OTH1_DEDCD     ');
               Sql.ADD('  ,    OTH2_DEDCD     ');
               Sql.ADD('  ,    OTH3_DEDCD     ');
               Sql.ADD('  ,    OTH4_DEDCD     ');
               Sql.ADD('  ,    OTH5_DEDCD     ');
               Sql.ADD('  ,    MIDDLE_CLS     ');
               Sql.ADD('  ,    HIGH_CLS       ');
               Sql.ADD('  ,    UNIV_FEE       ');
               Sql.ADD('  ,    WK_ABS_CLS     ');
               Sql.ADD('  ,    WK_CUT_CLS     ');
               Sql.ADD('  ,    WK_CUT_FDT     ');
               Sql.ADD('  ,    WK_CUT_TDT     ');
               Sql.ADD('  ,    WK_SIC_CLS     ');
               Sql.ADD('  ,    WK_SIC_FDT     ');
               Sql.ADD('  ,    WK_SIC_TDT     ');
               Sql.ADD('  ,    WK_SUS_CLS     ');
               Sql.ADD('  ,    WK_SUS_FDT     ');
               Sql.ADD('  ,    WK_SUS_TDT     ');
               Sql.ADD('  ,    WK_EDU_CLS     ');
               Sql.ADD('  ,    WK_EDU_FDT     ');
               Sql.ADD('  ,    WK_EDU_TDT     ');
               Sql.ADD('  ,    WK_PA_CLS      ');
               Sql.ADD('  ,    WK_PA_FDT      ');
               Sql.ADD('  ,    WK_PA_TDT      ');
               Sql.ADD('  ,    PA_PL_CLS      ');
               Sql.ADD('  ,    WK_SSP_CLS     ');
               Sql.ADD('  ,    WK_SSP_FDT     ');
               Sql.ADD('  ,    WK_SSP_TDT     ');
               Sql.ADD('  ,    WK_OTH1        ');
               Sql.ADD('  ,    WK_OTH1_FDT    ');
               Sql.ADD('  ,    WK_OTH1_TDT    ');
               Sql.ADD('  ,    WK_OTH2        ');
               Sql.ADD('  ,    WK_OTH3        ');
               Sql.ADD('  ,    OT_HOL_WK      ');
               Sql.ADD('  ,    OT_OVR_TM      ');
               Sql.ADD('  ,    OT_NGT_TM      ');
               Sql.ADD('  ,    OT_NORMAL      ');
               Sql.ADD('  ,    OT_PTM_WTM     ');
               Sql.ADD('  ,    OT_PTM_OTM     ');
               Sql.ADD('  ,    OT_TM1         ');
               Sql.ADD('  ,    OT_TM2         ');
               Sql.ADD('  ,    OT_TM3         ');
               Sql.ADD('  ,    OT_TM4         ');
               Sql.ADD('  ,    ABS_DAYS       ');
               Sql.ADD('  ,    PY_BNK_CD1     ');
               Sql.ADD('  ,    PY_BOOK_1      ');
               Sql.ADD('  )                   ');
               Sql.Add('  SELECT              ');
               Sql.ADD('     :PY_DT             PY_DT          ');
               Sql.ADD('  ,  :PY_CD             PY_CD          ');
               Sql.ADD('  ,  :HOSPI_CLS         HOSPI_CLS      ');
               Sql.ADD('  ,  ''N''              END_CLS        ');
               Sql.Add('  ,  A.ID               ID             ');
               Sql.ADD('  ,  A.JOBTYPE_CD       JOBTYPE_CD     ');
               Sql.ADD('  ,  A.NM               NM             ');
               Sql.ADD('  ,  A.SSN              SSN            ');
               Sql.ADD('  ,  A.JOBTYPE1_CD      JOBTYPE1_CD    ');
               Sql.ADD('  ,  A.POSRK_CD         POSRK_CD       ');
               Sql.ADD('  ,  A.NEW_PYSTEP       NEW_PYSTEP     ');
               Sql.ADD('  ,  A.OLD_PYSTEP       OLD_PYSTEP     ');
               Sql.ADD('  ,  A.CU_DUTY_CD       CU_DUTY_CD     ');
               Sql.ADD('  ,  A.COST_UNT_CD      COST_UNT_CD    ');
               Sql.ADD('  ,  A.PYSTEP_DT        PYSTEP_DT      ');
               Sql.ADD('  ,  A.IN_HOSPI_DT      IN_HOSPI_DT    ');
               Sql.ADD('  ,  A.ENTR_CLS_CD      ENTR_CLS_CD    ');
               Sql.ADD('  ,  A.OLD_ID           OLD_ID         ');
               Sql.ADD('  ,  A.RINSU_CP         RINSU_CP       ');
               Sql.ADD('  ,  A.RINSU_NO         RINSU_NO       ');
               Sql.ADD('  ,  A.RET_PEN_CP       RET_PEN_CP     ');
               Sql.ADD('  ,  A.RET_PEN_NO       RET_PEN_NO     ');
               Sql.ADD('  ,  A.PYBON_CLS        PYBON_CLS      ');
               Sql.ADD('  ,  A.OTH_CLS          OTH_CLS        ');
               Sql.ADD('  ,  A.SPSE             SPSE           ');
               Sql.ADD('  ,  A.DTAX_SPRT        DTAX_SPRT      ');
               Sql.ADD('  ,  A.SPRT             SPRT           ');
               Sql.ADD('  ,  A.ROLD_SPRT        ROLD_SPRT      ');
               Sql.ADD('  ,  A.CRIPPLE          CRIPPLE        ');
               Sql.ADD('  ,  A.F_HUSEH          F_HUSEH        ');
               Sql.ADD('  ,  A.NO_HOUSE         NO_HOUSE       ');
               Sql.ADD('  ,  A.DINCME_D         DINCM_D        ');
               Sql.ADD('  ,  A.SPARE_1          SPARE_1        ');
               Sql.ADD('  ,  A.SPARE_2          SPARE_2        ');
               Sql.ADD('  ,  (A.SPARE_1 +A.SPARE_2)  CAREINS_MN');
               Sql.ADD('  ,  A.DUTY_ALWCD       DUTY_ALWCD     ');
               Sql.ADD('  ,  A.TECH_ALWCD       TECH_ALWCD     ');
               Sql.ADD('  ,  A.MNTR_ALWCD       MNTR_ALWCD     ');
               Sql.ADD('  ,  A.SPEC_ALWCD       SPEC_ALWCD     ');
               Sql.ADD('  ,  A.SP_C_ALWCD       SP_C_ALWCD     ');
               Sql.ADD('  ,  A.SP_P_ALWCD       SP_P_ALWCD     ');
               Sql.ADD('  ,  A.SP_E_ALWCD       SP_E_ALWCD     ');
               Sql.ADD('  ,  A.AUDT_ALWCD       AUDT_ALWCD     ');
               Sql.ADD('  ,  A.SEC_ALWCD        SEC_ALWCD      ');
               Sql.ADD('  ,  A.LDR_ALWCD        LDR_ALWCD      ');
               Sql.ADD('  ,  A.FXMN_ALWCD       FXMN_ALWCD     ');
               Sql.ADD('  ,  A.DNGR_ALWCD       DNGR_ALWCD     ');
               Sql.ADD('  ,  A.DWOO_ALWCD       DWOO_ALWCD     ');
               Sql.ADD('  ,  A.PRMT_ALWCD       PRMT_ALWCD     ');
               Sql.ADD('  ,  A.OTH1_ALWCD       OTH1_ALWCD     ');
               Sql.ADD('  ,  A.OTH2_ALWCD       OTH2_ALWCD     ');
               Sql.ADD('  ,  A.OTH3_ALWCD       OTH3_ALWCD     ');
               Sql.ADD('  ,  A.OTH4_ALWCD       OTH4_ALWCD     ');
               Sql.ADD('  ,  A.OTH5_ALWCD       OTH5_ALWCD     ');
               Sql.ADD('  ,  A.UNFEE_DEDCD      UNFEE_DEDCD    ');
               Sql.ADD('  ,  A.DON_DEDCD        DON_DEDCD      ');
               Sql.ADD('  ,  A.LFUND_DEDCD      LFUND_DEDCD    ');
               Sql.ADD('  ,  A.ASCN_DEDCD       ASCN_DEDCD     ');
               Sql.ADD('  ,  A.HAMSU_DEDCD      HAMSU_DEDCD    ');
               Sql.ADD('  ,  A.PARKI_DEDCD      PARKI_DEDCD    ');
               Sql.ADD('  ,  A.BNKLN_DEDCD      BNKLN_DEDCD    ');
               Sql.ADD('  ,  A.TENI_DEDCD       TENI_DEDCD     ');
               Sql.ADD('  ,  A.DOCT_DEDCD       DOCT_DEDCD     ');
               Sql.ADD('  ,  A.IMMI_DEDCD       IMMI_DEDCD     ');
               Sql.ADD('  ,  A.OTH1_DEDCD       OTH1_DEDCD     ');
               Sql.ADD('  ,  A.OTH2_DEDCD       OTH2_DEDCD     ');
               Sql.ADD('  ,  A.OTH3_DEDCD       OTH3_DEDCD     ');
               Sql.ADD('  ,  A.OTH4_DEDCD       OTH4_DEDCD     ');
               Sql.ADD('  ,  A.OTH5_DEDCD       OTH5_DEDCD     ');
               Sql.ADD('  ,  A.MIDDLE_CLS       MIDDLE_CLS     ');
               Sql.ADD('  ,  A.HIGH_CLS         HIGH_CLS       ');
               Sql.ADD('  ,  A.UNIV_FEE         UNIV_FEE       ');
               Sql.ADD('  ,  A.WK_ABS_CLS       WK_ABS_CLS     ');
               Sql.ADD('  ,  A.WK_CUT_CLS       WK_CUT_CLS     ');
               Sql.ADD('  ,  A.WK_CUT_FDT       WK_CUT_FDT     ');
               Sql.ADD('  ,  A.WK_CUT_TDT       WK_CUT_TDT     ');
               Sql.ADD('  ,  A.WK_SIC_CLS       WK_SIC_CLS     ');
               Sql.ADD('  ,  A.WK_SIC_FDT       WK_SIC_FDT     ');
               Sql.ADD('  ,  A.WK_SIC_TDT       WK_SIC_TDT     ');
               Sql.ADD('  ,  A.WK_SUS_CLS       WK_SUS_CLS     ');
               Sql.ADD('  ,  A.WK_SUS_FDT       WK_SUS_FDT     ');
               Sql.ADD('  ,  A.WK_SUS_TDT       WK_SUS_TDT     ');
               Sql.ADD('  ,  A.WK_EDU_CLS       WK_EDU_CLS     ');
               Sql.ADD('  ,  A.WK_EDU_FDT       WK_EDU_FDT     ');
               Sql.ADD('  ,  A.WK_EDU_TDT       WK_EDU_TDT     ');
               Sql.ADD('  ,  A.WK_PA_CLS        WK_PA_CLS      ');
               Sql.ADD('  ,  A.WK_PA_FDT        WK_PA_FDT      ');
               Sql.ADD('  ,  A.WK_PA_TDT        WK_PA_TDT      ');
               Sql.ADD('  ,  A.PA_PL_CLS        PA_PL_CLS      ');
               Sql.ADD('  ,  A.WK_SSP_CLS       WK_SSP_CLS     ');
               Sql.ADD('  ,  A.WK_SSP_FDT       WK_SSP_FDT     ');
               Sql.ADD('  ,  A.WK_SSP_TDT       WK_SSP_TDT     ');
               Sql.ADD('  ,  A.WK_OTH1          WK_OTH1        ');
               Sql.ADD('  ,  A.WK_OTH1_FDT      WK_OTH1_FDT    ');
               Sql.ADD('  ,  A.WK_OTH1_TDT      WK_OTH1_TDT    ');
               Sql.ADD('  ,  A.WK_OTH2          WK_OTH2        ');
               Sql.ADD('  ,  A.WK_OTH3          WK_OTH3        ');
               Sql.ADD('  ,  A.OT_HOL_WK        OT_HOL_WK      ');
               Sql.ADD('  ,  A.OT_OVR_TM        OT_OVR_TM      ');
               Sql.ADD('  ,  A.OT_NGT_TM        OT_NGT_TM      ');
               Sql.ADD('  ,  A.OT_NORMAL        OT_NORMAL      ');
               Sql.ADD('  ,  A.OT_PTM_WTM       OT_PTM_WTM     ');
               Sql.ADD('  ,  A.OT_PTM_OTM       OT_PTM_OTM     ');
               Sql.ADD('  ,  A.OT_TM1           OT_TM1         ');
               Sql.ADD('  ,  A.OT_TM2           OT_TM2         ');
               Sql.ADD('  ,  A.OT_TM3           OT_TM3         ');
               Sql.ADD('  ,  A.OT_TM4           OT_TM4         ');
               Sql.ADD('  ,  A.ABS_DAYS         ABS_DAYS       ');
               Sql.ADD('  ,  A.PY_BNK_CD1                      ');
               Sql.ADD('  ,  A.PY_BOOK_1                       ');
               Sql.Add('    FROM  GBSALBCT A                   ');
               Sql.Add('  WHERE A.ID = :ID                     ');
               Parameters.ParamByName('ID').Value           :=  m_p_ID;
               Parameters.ParamByName('PY_DT').Value        :=  m_pPY_DT;
               Parameters.ParamByName('PY_CD').Value        :=  m_pPY_CD;
               Parameters.ParamByName('HOSPI_CLS').Value    :=  m_pHOSPI_CLS;
               ExecSql;
     Except
           on E: Exception  do begin
                    Result := -1;
                    Close; Free;
           end;
     end;
     DQuery.Destroy;

  end;
end;


procedure TGB2300SN.bbt_ExitClick(Sender: TObject);
begin
 GB2300SN.Close;
end;

procedure TGB2300SN.bbt_DeleteClick(Sender: TObject);
var
   s_Id: string;
   s_Pydt: string;
   rc: longint;
   oerrmsg: string;
   ipay_dt, ipay_cd, iid_calc: string;
   AQuery: TADOQuery;
begin
   s_Pydt := DateToStr(dtp_Pydt.Date);

   {개인번호 입력여부를 체크한다.}
   if Length(ed_Id.Text) <> 7 then
   begin
      MessageDlg('삭제하고자 하는 개인번호를' + #13 +
         '정확히 입력하십시요.',
         mtWarning, [mbOK], 0);
      ed_Id.SetFocus;
      ed_Id.SelectAll;
      Exit;
   end;

   {직종판단}
   gJobtype := JobType1_3Check(rg_JobType.ItemIndex);

   s_Id := ''; {s_Id의 초기화}
   if length(ed_Id.Text) > 0 then {개인번호가 입력되어 있으면}
      s_Id := '개인번호 ' + ed_Id.Text;

   if MessageDlg(s_Pydt + ' ' + dblcbx_Pycd.Text + ' ' +
      rg_JobType.Items[rg_JobType.ItemIndex] + ' '
      + s_Id + '의' + #13 + '월별급여 DATA를 정말로 삭제하시겠습니까?',
      mtWarning, [mbYes, mbNo], 0) = mrNo then
      Exit
   else
   begin
      try
         GASPLHS := TGASPLHS.create(Application);
         GASPLHS.Lbl_Message.Caption := '자료 삭제 중입니다...';
         GASPLHS.Show;
         GASPLHS.Refresh;
         AQuery := TADOQuery.Create(Application);
         AQuery.Connection := GBDMS.ADOConnection1;
         try
            with AQuery do
            begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBCAMOSALT ');
                  Sql.Add(' WHERE   PY_DT    	  = ' + '''' + DateToStr2(dtp_Pydt.Date) + '''  ');
                  Sql.Add('   AND   PY_CD	      = ' + '''' + dblcbx_Pycd.KeyValue      + '''  ');
                  Sql.Add('   AND   HOSPI_CLS   = ''1''                                       ');
                  Sql.Add('   AND   JOBTYPE1_CD = ' + '''' + gJobtype + '''                   ');
                  Sql.Add('   AND   ID          =  ISNULL( ' + '''' + Trim(ed_Id.Text) + ''', ID )   ');
                  Sql.Add('   AND   ISNULL(RTRIM(END_CLS),''N'')  !=  ''Y'' ');
               ExecSql;
            end;
         except
            on E: Exception do
            begin
               ShowMessage('월별급여내역의 삭제 에러 발생...');
            end;
         end;

         ShowMessage('월별급여내역의 해당 자료가 삭제 되었습니다');
      finally
         GASPLHS.Hide;
         GASPLHS.Free;
         AQuery.Close;
         AQuery.Free;
      end;
   end;

 lb_py_bef.Caption  := '';
 lb_py_aft.Caption  := '';
 lb_d_bef.Caption   := '';
 lb_d_aft.Caption   := '';
 lb_net_bef.Caption := '';
 lb_net_aft.Caption := '';

 StrGrid_Setting;
end;

procedure TGB2300SN.bbt_SaveClick(Sender: TObject);
var
 nCol, ARow: Integer;
 sDate, Update_Value: string;
 i_NTMP2: Double;
 Update_Count: Integer;
 i_jobtype1_cd, v_SEND_GB: string;
begin
     Update_Count := 0;
     sDate := DateToStr2(dtp_Pydt.Date);

     for ARow := 1 to stgd_Data.RowCount - 1 do begin
         if stgd_Data.Cells[7, ARow] = 'Y' then
         begin
              Update_Count := ARow;
         end;
     end;

     i_jobtype1_cd := JobType1_3_NCheck(rg_JobType.ItemIndex);

     if Update_Count <> 0 then begin

        with UpdateQuery do begin
             //----------------------------------------
             //월별 DATA
             //----------------------------------------
                Sql.Clear;
                Sql.Add('UPDATE GBCAMOSALT SET ');

                for ARow := 1 to stgd_Data.RowCount - 1 do begin
                
                    if Trim(stgd_Data.Cells[7, ARow]) = 'Y' then begin
                       if Trim(stgd_Data.Cells[6, ARow]) <> '' then
                          Update_Value := DeleteComma(Trim(stgd_Data.Cells[6, ARow]))
                       else
                           Update_Value := '0';

                       if Update_Count <> ARow then begin
                          Sql.Add(Trim(stgd_Data.Cells[3, ARow]) + ' = ' + Update_Value + ',');
                       end
                       else begin
                            Sql.Add(Trim(stgd_Data.Cells[3, ARow]) + ' = ' + Update_Value);
                       end;
                    end;
                end;

                Sql.Add('   WHERE PY_DT       = ' + '''' + Trim(sDate) + '''                       ');
                Sql.Add('     AND PY_CD       = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''        ');
                Sql.Add('     AND HOSPI_CLS   = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
                Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(i_jobtype1_cd) + '''               ');
                Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID)              ');

             ExecSql;
             ShowMessage('변경되어 저장되었습니다 !');
        end;
     end;

     bbt_QueryClick(Sender);
end;

procedure TGB2300SN.stgd_DataCellValidate(Sender: TObject; ACol,
  ARow: Integer; var Value: String; var Valid: Boolean);
begin
      if (ARow > 0) and (ACol = 5) then begin
        if Valid then begin
           Value := FloatToStr(StrToFloatDef(Value, 0));
           stgd_Data.Cells[ACol, ARow] := FormatFloat('###,##0', StrToFloat(Value));

           if StrToFloat(Value) <> 0 then begin
              stgd_Data.Cells[6, ARow] := FormatFloat('###,##0', StrToFloat(DeleteComma(stgd_Data.Cells[4, ARow])) + StrToFloat(Value));
              stgd_Data.Cells[7, ARow] := 'Y';
              stgd_Data.SetCheckBoxState(1, ARow, True);
           end

           else begin
                stgd_Data.Cells[6, ARow] := '0';
                stgd_Data.Cells[7, ARow] := 'N';
                stgd_Data.SetCheckBoxState(1, ARow, False);
           end;

           Pay_Sum_Calc_Procedure;
        end;
     end;

end;

procedure TGB2300SN.Pay_Sum_Calc_Procedure;
var
   ACol, ARow: Integer;
   i_NTMP4, i_NTMP3, i_NTMP1, i_NTMP2,i_EXEMPT: Double;
   i_CAREINS_MN ,i_CAREINS_MN1,i_CAREINS_MN2 : Double;
begin
   i_NTMP1 := 0;
   i_NTMP2 := 0;
   i_NTMP3 := 0;
   i_NTMP4 := 0;
   i_EXEMPT:= 0;
   i_NTMP1 := Pay_P_Sum_Calc; //급여총액

   stgd_Data.Cells[5, 14] := FormatFloat('###,##0', i_NTMP1 );
   stgd_Data.Cells[6, 14] := FormatFloat('###,##0', i_NTMP1 );

   lb_py_aft.Caption  := stgd_Data.Cells[6, 14]; 
   lb_d_aft.Caption   := '0';
   lb_net_aft.Caption := stgd_Data.Cells[6, 14];

   if Trim(stgd_Data.Cells[4, 14]) <> Trim(stgd_Data.Cells[6, 14]) then
   begin
      stgd_Data.Cells[7, 14] := 'Y';                                       // 급여총액
      stgd_Data.SetCheckBoxState(1, 14, True);
   end;

end;

function TGB2300SN.Pay_P_Sum_Calc: Integer;
var
   ACol, ARow: Integer;
   iResult, i_NTMP1, i_NTMP3: Integer;
begin
   iResult := 0;
   i_NTMP1 := 0;
   i_NTMP3 := 0;
   for ARow := 1 to stgd_Data.RowCount - 1 do
   begin
      if ((Trim(stgd_Data.Cells[8, ARow]) = 'S') or (Trim(stgd_Data.Cells[8, ARow]) = 'SN')) then
      begin
         if Trim(stgd_Data.Cells[7, ARow]) = 'Y' then
         begin
               iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0)
         end
         else
         begin
               iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0)
         end;
      end;
   end;
   Result := iResult;
end;


procedure TGB2300SN.stgd_DataCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
   if ARow > 0 then
   begin
      if State = True then
         stgd_Data.Cells[7, ARow] := 'Y'
      else
         stgd_Data.Cells[7, ARow] := 'N';
   end;

end;

procedure TGB2300SN.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin
   if (ARow = 0) or (ACol = 2) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB2300SN.stgd_DataGetAlignment(Sender: TObject; ARow,
  ACol: Integer; var HAlign: TAlignment; var VAlign: TVAlignment);
begin
   if (ARow > 0) then
   begin
      if (ACol = 2) or (ACol = 1) then
         HAlign := taCenter
      else
         HAlign := taRightJustify;
   end
   else
   begin
      if ARow = 0 then
         HAlign := taCenter
   end;

end;

procedure TGB2300SN.ed_IdChange(Sender: TObject);
begin
   lb_py_bef.Caption  := '';
   lb_py_aft.Caption  := '';
   lb_d_bef.Caption   := '';
   lb_d_aft.Caption   := '';
   lb_net_bef.Caption := '';
   lb_net_aft.Caption := '';
end;

procedure TGB2300SN.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = vk_Return) and (Length(Trim(ed_Id.Text)) > 0) then
     begin
          GB1112S := TGB1112S.Create(Self);
          try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               GB1112S := TGB1112S.Create(Application);
               with GB1112S.CDSetnm do
               begin
                    Sql.Clear;
                    Sql.Add(' SELECT * FROM GAINSAMT                            ');
                    Sql.Add(' WHERE ((ID =' + '''' + Trim(ed_Id.Text) + ''') or ');
                    Sql.Add('       (NM =' + '''' + Trim(ed_Id.Text) + ''') )   ');
                    Open;
               end;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;

          if GB1112S.CDSetnm.IsEmpty then
          begin
               ShowMessage('조회하고자 하는 직원명과 같은 이름의 자료가 ' + #13 +
                    '인사마스터에 없습니다 !');
               GB1112S.Free;
               Exit;
          end;
                //동명이인이 없을경우 조회한다
          if ( GB1112S.CDSetnm.RecordCount = 1 ) then
          begin
              ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
              ed_Name.Text := GB1112S.CDSetnmNM.Value;
              GB1112S.Free;
              bbt_QueryClick(Sender);
              Exit;
          end;
              //동명이인이 있을 경우 화면을 띄운다
          if GB1112S.ShowModal = mrOk then
          begin
               ed_ID.Text := GB1112S.CDSetnm.FieldByName('ID').AsString;
               ed_Name.Text := GB1112S.CDSetnmNM.Value;
               GB1112S.Free;
          end;
          bbt_QueryClick(Sender);
     end;


end;

procedure TGB2300SN.stgd_DataCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin

    IF (ARow in [9]) and (ARow = ARow)  then
    BEGIN
    CanEdit := False;
    END

end;

end.
