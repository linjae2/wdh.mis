unit GB1140T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, StdCtrls, Buttons, ExtCtrls, Grids, DBGridEH, Spin,Db,
  Variants, ADODB;

type
  TGB1140S = class(TForm)
    bbt_Exit: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    bbt_Action: TBitBtn;
    DS_Id: TDataSource;
    DS_1140: TDataSource;
    ed_ID: TEdit;
    ed_Old_ID: TEdit;
    DS1: TDataSource;
    BitBtn1: TBitBtn;
    bbt_Query: TBitBtn;
    BitBtn2: TBitBtn;
    dtp_DTE: TDateTimePicker;
    rg_Search: TRadioGroup;
    Bevel3: TBevel;
    Bevel4: TBevel;
    Label4: TLabel;
    DS_1142: TDataSource;
    CDSet_1140: TADOQuery;
    CDSet_1140O_ID: TStringField;
    CDSet_1140O_JOBTYPE_CD: TStringField;
    CDSet_1140O_JOBTYPE_NM: TStringField;
    CDSet_1140O_NM: TStringField;
    CDSet_1140O_SSN: TStringField;
    CDSet_1140O_POSRK_CD: TStringField;
    CDSet_1140O_POSRK_NM: TStringField;
    CDSet_1140O_IN_HOSPI_DT: TStringField;
    CDSet_1140O_OLD_ID: TStringField;
    CDSet_1140O_RET_DT: TStringField;
    CDSet_1140ID: TStringField;
    CDSet_1140JOBTYPE_CD: TStringField;
    CDSet_1140JOBTYPE_NM: TStringField;
    CDSet_1140NM: TStringField;
    CDSet_1140SSN: TStringField;
    CDSet_1140POSRK_CD: TStringField;
    CDSet_1140POSRK_NM: TStringField;
    CDSet_1140IN_HOSPI_DT: TStringField;
    CDSet_1140OLD_ID: TStringField;
    CDSet_1140RET_DT: TStringField;
    CDSet_1142: TADOQuery;
    CDSet_1142O_ID: TStringField;
    CDSet_1142O_JOBTYPE_CD: TStringField;
    CDSet_1142O_JOBTYPE_NM: TStringField;
    CDSet_1142O_NM: TStringField;
    CDSet_1142O_SSN: TStringField;
    CDSet_1142O_POSRK_CD: TStringField;
    CDSet_1142O_POSRK_NM: TStringField;
    CDSet_1142O_IN_HOSPI_DT: TStringField;
    CDSet_1142O_OLD_ID: TStringField;
    CDSet_1142O_RET_DT: TStringField;
    CDSet_1142ID: TStringField;
    CDSet_1142JOBTYPE_CD: TStringField;
    CDSet_1142JOBTYPE_NM: TStringField;
    CDSet_1142NM: TStringField;
    CDSet_1142SSN: TStringField;
    CDSet_1142POSRK_CD: TStringField;
    CDSet_1142POSRK_NM: TStringField;
    CDSet_1142IN_HOSPI_DT: TStringField;
    CDSet_1142OLD_ID: TStringField;
    CDSet_1142RET_DT: TStringField;
    CDSet_1141: TADOQuery;
    CDSet_1141ID: TStringField;
    CDSet_1141JOBTYPE_CD: TStringField;
    CDSet_1141NM: TStringField;
    CDSet_1141SSN: TStringField;
    CDSet_1141POSRK_CD: TStringField;
    CDSet_1141IN_HOSPI_DT: TStringField;
    CDSet_1141RINSU_CP: TStringField;
    CDSet_1141RINSU_NO: TStringField;
    CDSet_1141RET_PEN_CP: TStringField;
    CDSet_1141RET_PEN_NO: TStringField;
    CDSet_1141PYBON_CLS: TStringField;
    CDSet_1141OTH_CLS: TStringField;
    CDSet_1141SPSE: TStringField;
    CDSet_1141DTAX_SPRT: TIntegerField;
    CDSet_1141SPRT: TIntegerField;
    CDSet_1141ROLD_SPRT: TIntegerField;
    CDSet_1141CRIPPLE: TIntegerField;
    CDSet_1141F_HUSEH: TStringField;
    CDSet_1141NO_HOUSE: TStringField;
    CDSet_1141DINCME_D: TStringField;
    CDSet_1141SPARE_1: TFloatField;
    CDSet_1141SPARE_2: TFloatField;
    CDSet_1141DUTY_ALWCD: TStringField;
    CDSet_1141TECH_ALWCD: TStringField;
    CDSet_1141MNTR_ALWCD: TStringField;
    CDSet_1141SPEC_ALWCD: TStringField;
    CDSet_1141SP_C_ALWCD: TStringField;
    CDSet_1141SP_P_ALWCD: TStringField;
    CDSet_1141SP_E_ALWCD: TStringField;
    CDSet_1141AUDT_ALWCD: TStringField;
    CDSet_1141SEC_ALWCD: TStringField;
    CDSet_1141LDR_ALWCD: TStringField;
    CDSet_1141FXMN_ALWCD: TStringField;
    CDSet_1141DNGR_ALWCD: TStringField;
    CDSet_1141DWOO_ALWCD: TStringField;
    CDSet_1141PRMT_ALWCD: TStringField;
    CDSet_1141OTH1_ALWCD: TStringField;
    CDSet_1141OTH2_ALWCD: TStringField;
    CDSet_1141OTH3_ALWCD: TStringField;
    CDSet_1141OTH4_ALWCD: TStringField;
    CDSet_1141OTH5_ALWCD: TStringField;
    CDSet_1141UNFEE_DEDCD: TStringField;
    CDSet_1141DON_DEDCD: TStringField;
    CDSet_1141LFUND_DEDCD: TStringField;
    CDSet_1141ASCN_DEDCD: TStringField;
    CDSet_1141HAMSU_DEDCD: TStringField;
    CDSet_1141PARKI_DEDCD: TStringField;
    CDSet_1141BNKLN_DEDCD: TStringField;
    CDSet_1141TENI_DEDCD: TStringField;
    CDSet_1141DOCT_DEDCD: TStringField;
    CDSet_1141IMMI_DEDCD: TStringField;
    CDSet_1141OTH1_DEDCD: TStringField;
    CDSet_1141OTH2_DEDCD: TStringField;
    CDSet_1141OTH3_DEDCD: TStringField;
    CDSet_1141OTH4_DEDCD: TStringField;
    CDSet_1141OTH5_DEDCD: TStringField;
    CDSet_1141MIDDLE_CLS: TStringField;
    CDSet_1141HIGH_CLS: TStringField;
    CDSet_1141UNIV_FEE: TFloatField;
    CDSet_1141WK_ABS_CLS: TStringField;
    CDSet_1141WK_CUT_CLS: TStringField;
    CDSet_1141WK_CUT_FDT: TStringField;
    CDSet_1141WK_CUT_TDT: TStringField;
    CDSet_1141WK_SIC_CLS: TStringField;
    CDSet_1141WK_SIC_FDT: TStringField;
    CDSet_1141WK_SIC_TDT: TStringField;
    CDSet_1141WK_SUS_CLS: TStringField;
    CDSet_1141WK_SUS_FDT: TStringField;
    CDSet_1141WK_SUS_TDT: TStringField;
    CDSet_1141WK_EDU_FDT: TStringField;
    CDSet_1141WK_EDU_TDT: TStringField;
    CDSet_1141WK_PA_CLS: TStringField;
    CDSet_1141WK_PA_FDT: TStringField;
    CDSet_1141WK_PA_TDT: TStringField;
    CDSet_1141PA_PL_CLS: TStringField;
    CDSet_1141WK_SSP_CLS: TStringField;
    CDSet_1141WK_SSP_FDT: TStringField;
    CDSet_1141WK_SSP_TDT: TStringField;
    CDSet_1141WK_OTH1: TStringField;
    CDSet_1141WK_OTH2: TStringField;
    CDSet_1141WK_OTH3: TStringField;
    CDSet_1141OT_HOL_WK: TIntegerField;
    CDSet_1141OT_OVR_TM: TIntegerField;
    CDSet_1141OT_NGT_TM: TIntegerField;
    CDSet_1141OT_NORMAL: TIntegerField;
    CDSet_1141OT_PTM_WTM: TIntegerField;
    CDSet_1141OT_PTM_OTM: TIntegerField;
    CDSet_1141OT_TM1: TIntegerField;
    CDSet_1141OT_TM2: TIntegerField;
    CDSet_1141OT_TM3: TIntegerField;
    CDSet_1141OT_TM4: TIntegerField;
    CDSet_1141ABS_DAYS: TIntegerField;
    CDSet_1141OTH_PY1: TFloatField;
    CDSet_1141OTH_PY2: TFloatField;
    CDSet_1141TEEN_FEE: TFloatField;
    CDSet_1141TEACH_NO: TStringField;
    CDSet_1141TEACH_NUM: TIntegerField;
    CDSet_1141TEACH_MN: TFloatField;
    CDSet_1141TEACH_LND: TFloatField;
    CDSet_1141NPEN_MONY: TFloatField;
    CDSet_1141NPEN_GRCD: TStringField;
    CDSet_1141NPEN_DCSN: TFloatField;
    CDSet_1141OTH_D_MN1: TFloatField;
    CDSet_1141OTH_D_MN2: TFloatField;
    CDSet_1141DEPOSIT: TFloatField;
    CDSet_1141CAREINS_NO: TStringField;
    CDSet_1141PY_BNK_CD1: TStringField;
    CDSet_1141PY_BOOK_1: TStringField;
    CDSet_1141PY_BNK_CD2: TStringField;
    CDSet_1141PY_BOOK_2: TStringField;
    CDSet_1141B_RATE: TFloatField;
    CDSet_1141RET_DT: TStringField;
    CDSet1: TADOQuery;
    CDSet1ID: TStringField;
    CDSet1JOBTYPE_CD: TStringField;
    CDSet1NM: TStringField;
    CDSet1SSN: TStringField;
    CDSet1JOBTYPE1_CD: TStringField;
    CDSet1POSRK_CD: TStringField;
    CDSet1NEW_PYSTEP: TStringField;
    CDSet1OLD_PYSTEP: TStringField;
    CDSet1CU_DUTY_CD: TStringField;
    CDSet1COST_UNT_CD: TStringField;
    CDSet1PYSTEP_DT: TStringField;
    CDSet1IN_HOSPI_DT: TStringField;
    CDSet1ENTR_CLS_CD: TStringField;
    CDSet1OLD_ID: TStringField;
    CDSet1RINSU_CP: TStringField;
    CDSet1RINSU_NO: TStringField;
    CDSet1RET_PEN_CP: TStringField;
    CDSet1RET_PEN_NO: TStringField;
    CDSet1PYBON_CLS: TStringField;
    CDSet1OTH_CLS: TStringField;
    CDSet1SPSE: TStringField;
    CDSet1DTAX_SPRT: TIntegerField;
    CDSet1SPRT: TIntegerField;
    CDSet1ROLD_SPRT: TIntegerField;
    CDSet1CRIPPLE: TIntegerField;
    CDSet1F_HUSEH: TStringField;
    CDSet1NO_HOUSE: TStringField;
    CDSet1DINCME_D: TStringField;
    CDSet1SPARE_1: TFloatField;
    CDSet1SPARE_2: TFloatField;
    CDSet1DUTY_ALWCD: TStringField;
    CDSet1TECH_ALWCD: TStringField;
    CDSet1MNTR_ALWCD: TStringField;
    CDSet1SPEC_ALWCD: TStringField;
    CDSet1SP_C_ALWCD: TStringField;
    CDSet1SP_P_ALWCD: TStringField;
    CDSet1SP_E_ALWCD: TStringField;
    CDSet1AUDT_ALWCD: TStringField;
    CDSet1SEC_ALWCD: TStringField;
    CDSet1LDR_ALWCD: TStringField;
    CDSet1FXMN_ALWCD: TStringField;
    CDSet1DNGR_ALWCD: TStringField;
    CDSet1DWOO_ALWCD: TStringField;
    CDSet1PRMT_ALWCD: TStringField;
    CDSet1OTH1_ALWCD: TStringField;
    CDSet1OTH2_ALWCD: TStringField;
    CDSet1OTH3_ALWCD: TStringField;
    CDSet1OTH4_ALWCD: TStringField;
    CDSet1OTH5_ALWCD: TStringField;
    CDSet1UNFEE_DEDCD: TStringField;
    CDSet1DON_DEDCD: TStringField;
    CDSet1LFUND_DEDCD: TStringField;
    CDSet1ASCN_DEDCD: TStringField;
    CDSet1HAMSU_DEDCD: TStringField;
    CDSet1PARKI_DEDCD: TStringField;
    CDSet1BNKLN_DEDCD: TStringField;
    CDSet1TENI_DEDCD: TStringField;
    CDSet1DOCT_DEDCD: TStringField;
    CDSet1IMMI_DEDCD: TStringField;
    CDSet1OTH1_DEDCD: TStringField;
    CDSet1OTH2_DEDCD: TStringField;
    CDSet1OTH3_DEDCD: TStringField;
    CDSet1OTH4_DEDCD: TStringField;
    CDSet1OTH5_DEDCD: TStringField;
    CDSet1MIDDLE_CLS: TStringField;
    CDSet1HIGH_CLS: TStringField;
    CDSet1UNIV_FEE: TFloatField;
    CDSet1WK_ABS_CLS: TStringField;
    CDSet1WK_CUT_CLS: TStringField;
    CDSet1WK_CUT_FDT: TStringField;
    CDSet1WK_CUT_TDT: TStringField;
    CDSet1WK_SIC_CLS: TStringField;
    CDSet1WK_SIC_FDT: TStringField;
    CDSet1WK_SIC_TDT: TStringField;
    CDSet1WK_SUS_CLS: TStringField;
    CDSet1WK_SUS_FDT: TStringField;
    CDSet1WK_SUS_TDT: TStringField;
    CDSet1WK_EDU_FDT: TStringField;
    CDSet1WK_EDU_TDT: TStringField;
    CDSet1WK_PA_CLS: TStringField;
    CDSet1WK_PA_FDT: TStringField;
    CDSet1WK_PA_TDT: TStringField;
    CDSet1PA_PL_CLS: TStringField;
    CDSet1WK_SSP_CLS: TStringField;
    CDSet1WK_SSP_FDT: TStringField;
    CDSet1WK_SSP_TDT: TStringField;
    CDSet1WK_OTH1: TStringField;
    CDSet1WK_OTH2: TStringField;
    CDSet1WK_OTH3: TStringField;
    CDSet1OT_HOL_WK: TIntegerField;
    CDSet1OT_OVR_TM: TIntegerField;
    CDSet1OT_NGT_TM: TIntegerField;
    CDSet1OT_NORMAL: TIntegerField;
    CDSet1OT_PTM_WTM: TIntegerField;
    CDSet1OT_PTM_OTM: TIntegerField;
    CDSet1OT_TM1: TIntegerField;
    CDSet1OT_TM2: TIntegerField;
    CDSet1OT_TM3: TIntegerField;
    CDSet1OT_TM4: TIntegerField;
    CDSet1ABS_DAYS: TIntegerField;
    CDSet1OTH_PY1: TFloatField;
    CDSet1OTH_PY2: TFloatField;
    CDSet1TEEN_FEE: TFloatField;
    CDSet1TEACH_NO: TStringField;
    CDSet1TEACH_NUM: TIntegerField;
    CDSet1TEACH_MN: TFloatField;
    CDSet1TEACH_LND: TFloatField;
    CDSet1NPEN_MONY: TFloatField;
    CDSet1NPEN_GRCD: TStringField;
    CDSet1NPEN_DCSN: TFloatField;
    CDSet1OTH_D_MN1: TFloatField;
    CDSet1OTH_D_MN2: TFloatField;
    CDSet1DEPOSIT: TFloatField;
    CDSet1CAREINS_NO: TStringField;
    CDSet1PY_BNK_CD1: TStringField;
    CDSet1PY_BOOK_1: TStringField;
    CDSet1PY_BNK_CD2: TStringField;
    CDSet1PY_BOOK_2: TStringField;
    CDSet1B_RATE: TFloatField;
    CDSet1RET_M_NY: TStringField;
    CDSet1RET_DT: TStringField;
    CDSet1EDIT_DT: TStringField;
    CDSet1EDIT_ID: TStringField;
    Panel3: TPanel;
    Panel7: TPanel;
    Panel8: TPanel;
    stgd_Crnt: TStringGrid;
    Panel4: TPanel;
    Panel9: TPanel;
    stgd_Prev: TStringGrid;
    Panel5: TPanel;
    Panel6: TPanel;
    Panel10: TPanel;
    lbx_Error: TListBox;
    HeaderControl1: THeaderControl;
    Panel11: TPanel;
    Panel12: TPanel;
    HeaderControl2: THeaderControl;
    lb_Error: TListBox;
    Memo1: TMemo;
    Exec_Query: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure ed_IdExit(Sender: TObject);
    procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure bbt_Id_InsertClick(Sender: TObject);
    procedure bbt_QueryClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure bbt_ActionClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    procedure prQueryRet;
    procedure prQueryRetDate;
    procedure prgrid_Clear;
    procedure pr_Error_List(Err_Id : String;Err_Cd : Integer);
    function fn_SameId_Check(Id : String) : Boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB1140S: TGB1140S;

implementation

uses GBDMT, mUtils, GASPLHT, GBSALBCT;

{$R *.DFM}

procedure TGB1140S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB1140S := nil;
  Action := caFree;
end;

procedure TGB1140S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB1140S.Close;
end;

procedure TGB1140S.bbt_QueryClick(Sender: TObject);
begin
     lbx_Error.Clear;
     lb_Error.Clear;
     if rg_Search.ItemIndex = 0 then
          prQueryRet
     else
          prQueryRetDate;
end;

procedure TGB1140S.ed_IdExit(Sender: TObject);
begin
  if ( Length( ed_Id.Text) > 0 ) and
     ( Length( ed_Id.Text) < 5 ) then
  begin
    MessageDlg( '개인번호 5자리를 정확히 입력하십시요',mtWarning, [mbOK], 0 );
    ed_Id.Clear;
    ed_Id.SetFocus;
  end;
end;

procedure TGB1140S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( key = vk_Return ) then
  begin
     lbx_Error.Clear;
   if (rg_Search.ItemIndex = 0) and ( Length(Trim(ed_Id.Text)) = 5 ) then
     prQueryRet;
  end;
end;

procedure TGB1140S.bbt_Id_InsertClick(Sender: TObject);
var  m : Integer;
     chk_Id : Boolean;
begin
{
  Screen.Cursor := crSqlWait;
  CDSet_1140.Active := False;
  EP_Id.SelectRPC.Params.ParamByName('iID').Value := ed_Id.Text ;
  CDSet_Id.Active := True;
  Screen.Cursor := 0;

  if CDSet_Id.RecordCount < 1 then
  begin
    ShowMessage('해당 직원이 없읍니다');
    Exit;
  end
  else   //만약에 직원번호로 존재한다면
  begin
    // ultra-grid대신에 db-grid로 할때 필요한 구문(from)
//    if CDSet1.Active then  //만약 CDSet1가 열려있다면-즉,CDSet1에 data가 있다면
//    begin
//        CDSet1.AppendData(CDSet_Id.Data,True);
//    end
//    else  //CDSet1에 처음 data가 들어갈때
//    begin
//      CDSet1.Data := CDSet_Id.Data;
//      CDSet1.Active := True;
//    end;
    // ultra-grid대신에 db-grid로 할때 필요한 구문(to)

    for m := 0 to lbx_1140.Items.Count -1 do
      if copy(lbx_1140.Items.Strings[m],1,5) = CDSet_IdID.Value then
      begin
        MessageDlg('이미 선택된 직원입니다. 확인하세요!',mtWarning,[mbOK],0);
        chk_Id := True;
        Exit;
      end;

    //  선택된 직원이 아니면
    if chk_Id = False then
      lbx_1140.Items.Add( CDSet_IdID.Value + ' - ' +
                          CDSet_IdNM.Value + ' - ' +
                          CDSet_IdRET_DT.Value + ' - ' +
                          CDSet_IdOLD_ID.Value );
  end;

  ed_Id.SetFocus;
}  
end;

procedure TGB1140S.prQueryRet;
var
  n_Row,n_Error : Integer;
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          if Length(Trim(ed_ID.Text)) = 0 then
          begin
               ShowMessage('개인번호를 입력하세요 !');
               Exit;
          end;

          Try
               with CDSet_1140 do
               begin
                    memo1.text := '';
                    Sql.Clear;
                    Sql.Add('  SELECT  ');
                    Sql.Add('  A.ID O_ID, ');
                    Sql.Add('  A.JOBTYPE_CD O_JOBTYPE_CD,      ');
                    Sql.Add('  B.CODNAME O_JOBTYPE_NM,         ');
                    Sql.Add('  A.NM O_NM,                      ');
                    Sql.Add('  A.SSN O_SSN,                    ');
                    Sql.Add('  A.POSRK_CD O_POSRK_CD,          ');
                    Sql.Add('  C.CODNAME O_POSRK_NM,           ');
                    Sql.Add('  A.IN_HOSPI_DT O_IN_HOSPI_DT,    ');
                    Sql.Add('  A.OLD_ID O_OLD_ID,              ');
                    Sql.Add('  A.RET_DT O_RET_DT,              ');
                    Sql.Add('  D.ID ID,                        ');
                    Sql.Add('  D.JOBTYPE_CD JOBTYPE_CD,        ');
                    Sql.Add('  D.JOBTYPE_NM JOBTYPE_NM,        ');
                    Sql.Add('  D.NM NM,                        ');
                    Sql.Add('  D.SSN SSN,                      ');
                    Sql.Add('  D.POSRK_CD POSRK_CD,            ');
                    Sql.Add('  D.POSRK_NM POSRK_NM,            ');
                    Sql.Add('  D.IN_HOSPI_DT IN_HOSPI_DT,      ');
                    Sql.Add('  D.OLD_ID OLD_ID,                ');
                    Sql.Add('  D.RET_DT RET_DT                 ');
                    Sql.Add('  FROM GBSALBCT A,CCCODEST B,CCCODEST C,  ');
                    Sql.Add('  (                               ');
                    Sql.Add('      SELECT                          ');
                    Sql.Add('        A.ID ID,                        ');
                    Sql.Add('        A.JOBTYPE_CD JOBTYPE_CD,        ');
                    Sql.Add('        B.CODNAME JOBTYPE_NM,           ');
                    Sql.Add('        A.NM NM,                        ');
                    Sql.Add('        A.SSN SSN,                      ');
                    Sql.Add('        A.POSRK_CD POSRK_CD,            ');
                    Sql.Add('        C.CODNAME POSRK_NM,             ');
                    Sql.Add('        A.IN_HOSPI_DT IN_HOSPI_DT,      ');
                    Sql.Add('        A.OLD_ID OLD_ID,                ');
                    Sql.Add('        A.RET_DT RET_DT                 ');
                    Sql.Add('      FROM  GBSALBCT A,CCCODEST B,CCCODEST C  ');
                    Sql.Add('      WHERE  1    = 1  ');
                    if Trim(ed_ID.Text) <> '' Then
                         Sql.Add('        AND A.ID = ' + '''' + Trim(ed_ID.Text) + '''  ');
                    Sql.Add('      AND B.CODEGUBN = ''005''     ');
                    Sql.Add('      AND C.CODEGUBN = ''007''     ');
                    Sql.Add('      AND A.JOBTYPE_CD *= B.CCD     ');
                    Sql.Add('      AND A.POSRK_CD *= C.CCD       ');
                    Sql.Add('  ) D                             ');
                    Sql.Add('  WHERE A.SSN = D.SSN             ');
                    //Sql.Add('  AND A.RET_DT = (SELECT MAX(RET_DT) FROM GBSALBCT WHERE SSN = D.SSN) ');
                    Sql.Add('  AND B.CODEGUBN = ''005''    ');
                    Sql.Add('  AND C.CODEGUBN = ''007''    ');
                    Sql.Add('  AND A.JOBTYPE_CD *= B.CCD    ');
                    Sql.Add('  AND A.POSRK_CD *= C.CCD      ');
                    memo1.text := Sql.text;
                    open;
               end;

               if CDSet_1140.RecordCount < 1 then
               begin
                    ShowMessage('해당 자료가 없습니다');
                    pr_Error_List(ed_ID.Text,0);
                    Exit;
               end;

               // 현재개인번호에 퇴직일자가 입력되어 있으면
               if Length(Trim(CDSet_1140RET_DT.Value)) = 8 then
               begin
                    ShowMessage('현재 퇴직처리되어 있습니다 !');
                    pr_Error_List(ed_ID.Text,4);
                    Exit;
               end;

               fn_SameId_Check(ed_ID.Text);

               ed_Old_ID.Text := CDSet_1140O_OLD_ID.Value;

               //if stgd_Crnt.RowCount <> 2 then
               if not ((stgd_Crnt.RowCount = 2) and (Length(stgd_Crnt.Cells[0,1]) = 0)) then
               begin
                    stgd_Crnt.RowCount := stgd_Crnt.RowCount+1;
                    stgd_Prev.RowCount := stgd_Prev.RowCount+1;
               end;

               n_Row := stgd_Crnt.RowCount - 1;
               With stgd_Crnt do
               begin
                    Cells[0,n_Row] := CDSet_1140ID.Value;
                    Cells[1,n_Row] := CDSet_1140NM.Value;
                    Cells[2,n_Row] := CDSet_1140SSN.Value;
                    Cells[3,n_Row] := CDSet_1140JOBTYPE_NM.Value;
                    Cells[4,n_Row] := CDSet_1140POSRK_NM.Value;
                    if Length(CDSet_1140IN_HOSPI_DT.Value) = 8 then
                         Cells[5,n_Row] := InsertBar(CDSet_1140IN_HOSPI_DT.Value);
               end;

               With stgd_Prev do
               begin
                    Cells[0,n_Row] := CDSet_1140O_ID.Value;
                    Cells[1,n_Row] := CDSet_1140O_NM.Value;
                    Cells[2,n_Row] := CDSet_1140O_SSN.Value;
                    Cells[3,n_Row] := CDSet_1140O_JOBTYPE_NM.Value;
                    Cells[4,n_Row] := CDSet_1140O_POSRK_NM.Value;
                    if Length(CDSet_1140O_IN_HOSPI_DT.Value) = 8 then
                         Cells[5,n_Row] := InsertBar(CDSet_1140O_IN_HOSPI_DT.Value);
                    if Length(CDSet_1140O_RET_DT.Value) = 8 then
                         Cells[6,n_Row] := InsertBar(CDSet_1140O_RET_DT.Value);
               end;
          except
          end;
     Finally
          GASPLHS.Hide;
          GASPLHS.Free;
          ed_ID.SetFocus;
     end;
end;

procedure TGB1140S.prQueryRetDate;
var
  n_Row,n_Error : Integer;
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          Try
               with CDSet_1142 do
               begin
                    Sql.Clear;
                    memo1.text := '';
                    Sql.Add(' SELECT ');
                    Sql.Add(' A.ID                O_ID, ');
                    Sql.Add(' A.JOBTYPE_CD        O_JOBTYPE_CD, ');
                    Sql.Add(' B.CODNAME           O_JOBTYPE_NM,   ');
                    Sql.Add(' A.NM                O_NM,           ');
                    Sql.Add(' A.SSN               O_SSN,          ');
                    Sql.Add(' A.POSRK_CD          O_POSRK_CD,     ');
                    Sql.Add(' C.CODNAME           O_POSRK_NM,     ');
                    Sql.Add(' A.IN_HOSPI_DT       O_IN_HOSPI_DT,  ');
                    Sql.Add(' A.OLD_ID            O_OLD_ID,       ');
                    Sql.Add(' A.RET_DT            O_RET_DT,       ');
                    Sql.Add(' D.ID                ID,             ');
                    Sql.Add(' D.JOBTYPE_CD        JOBTYPE_CD,     ');
                    Sql.Add(' D.JOBTYPE_NM        JOBTYPE_NM,     ');
                    Sql.Add(' D.NM                NM,             ');
                    Sql.Add(' D.SSN               SSN,            ');
                    Sql.Add(' D.POSRK_CD          POSRK_CD,       ');
                    Sql.Add(' D.POSRK_NM          POSRK_NM,       ');
                    Sql.Add(' D.IN_HOSPI_DT       IN_HOSPI_DT,    ');
                    Sql.Add(' D.OLD_ID            OLD_ID,         ');
                    Sql.Add(' D.RET_DT            RET_DT          ');
                    Sql.Add(' FROM GBSALBCT A,CCCODEST B,CCCODEST C, ');
                    Sql.Add(' (                                   ');
                    Sql.Add('      SELECT                         ');
                    Sql.Add('      A.ID                ID,        ');
                    Sql.Add('      A.JOBTYPE_CD        JOBTYPE_CD,');
                    Sql.Add('      B.CODNAME           JOBTYPE_NM,');
                    Sql.Add('      A.NM                NM,        ');
                    Sql.Add('      A.SSN               SSN,       ');
                    Sql.Add('      A.POSRK_CD          POSRK_CD,  ');
                    Sql.Add('      C.CODNAME           POSRK_NM,  ');
                    Sql.Add('      A.IN_HOSPI_DT       IN_HOSPI_DT, ');
                    Sql.Add('      A.OLD_ID            OLD_ID,    ');
                    Sql.Add('      A.RET_DT            RET_DT     ');
                    Sql.Add('      FROM GBSALBCT A,CCCODEST B,CCCODEST C ');
                    Sql.Add('      WHERE A.IN_HOSPI_DT =' + '''' + DateToStr2(dtp_DTE.Date) + ''' ');
                    Sql.Add('           AND B.CODEGUBN = ''005''         ');
                    Sql.Add('           AND C.CODEGUBN = ''007''         ');
                    Sql.Add('           AND A.JOBTYPE_CD *= B.CCD         ');
                    Sql.Add('           AND A.POSRK_CD *= C.CCD           ');
                    Sql.Add('           AND (A.RET_DT IS  NULL OR LENGTH(A.RET_DT) = 0) ');
                    Sql.Add(' ) D                     ');
                    Sql.Add(' WHERE A.SSN = D.SSN     ');
                    Sql.Add(' AND A.RET_DT = (SELECT MAX(RET_DT) FROM GBSALBCT WHERE SSN = D.SSN) ');
                    Sql.Add(' AND B.CODEGUBN = ''005''    ');
                    Sql.Add(' AND C.CODEGUBN = ''007''    ');
                    Sql.Add(' AND A.JOBTYPE_CD *= B.CCD   ');
                    Sql.Add(' AND A.POSRK_CD *= C.CCD     ');
                    memo1.text := Sql.text;
                    open;
               end;

               if CDSet_1142.RecordCount < 1 then
               begin
                    ShowMessage('해당 자료가 없습니다');
                    Exit;
               end;

               While not CDSet_1142.Eof do
               begin
                    if Length(Trim(CDSet_1142RET_DT.Value)) = 8 then
                    begin
                         ShowMessage('현재 퇴직처리되어 있습니다 !');
                         pr_Error_List(CDSet_1142NM.Value,4);
                         CDSet_1142.Next;
                         Continue;
                    end;

                    fn_SameId_Check(CDSet_1142ID.Value);

                    if not ((stgd_Crnt.RowCount = 2) and (Length(stgd_Crnt.Cells[0,1]) = 0)) then
                    begin
                         stgd_Crnt.RowCount := stgd_Crnt.RowCount+1;
                         stgd_Prev.RowCount := stgd_Prev.RowCount+1;
                    end;

                    n_Row := stgd_Crnt.RowCount-1;
                    With stgd_Crnt do
                    begin
                         Cells[0,n_Row] := CDSet_1142ID.Value;
                         Cells[1,n_Row] := CDSet_1142NM.Value;
                         Cells[2,n_Row] := CDSet_1142SSN.Value;
                         Cells[3,n_Row] := CDSet_1142JOBTYPE_NM.Value;
                         Cells[4,n_Row] := CDSet_1142POSRK_NM.Value;
                         if Length(CDSet_1142IN_HOSPI_DT.Value) = 8 then
                              Cells[5,n_Row] := InsertBar(CDSet_1142IN_HOSPI_DT.Value);
                    end;

                    With stgd_Prev do
                    begin
                         Cells[0,n_Row] := CDSet_1142O_ID.Value;
                         Cells[1,n_Row] := CDSet_1142O_NM.Value;
                         Cells[2,n_Row] := CDSet_1142O_SSN.Value;
                         Cells[3,n_Row] := CDSet_1142O_JOBTYPE_NM.Value;
                         Cells[4,n_Row] := CDSet_1142O_POSRK_NM.Value;
                         if Length(CDSet_1142O_IN_HOSPI_DT.Value) = 8 then
                              Cells[5,n_Row] := InsertBar(CDSet_1142O_IN_HOSPI_DT.Value);
                         if Length(CDSet_1142O_RET_DT.Value) = 8 then
                              Cells[6,n_Row] := InsertBar(CDSet_1142O_RET_DT.Value);
                    end;
                    CDSet_1142.Next;
               end;
          except
          end;
     Finally
          GASPLHS.Show;
          GASPLHS.Refresh;
          ed_ID.SetFocus;
     end;
end;

procedure TGB1140S.FormCreate(Sender: TObject);
begin

  with stgd_Crnt do
  begin
    Cells[0,0] := '개인번호';
    Cells[1,0] := '성명';
    Cells[2,0] := '주민등록번호';
    Cells[3,0] := '직종';
    Cells[4,0] := '직급';
    Cells[5,0] := '입사일';
    Cells[6,0] := '퇴사일';
  end;

  with stgd_Prev do
  begin
    Cells[0,0] := '개인번호';
    Cells[1,0] := '성명';
    Cells[2,0] := '주민등록번호';
    Cells[3,0] := '직종';
    Cells[4,0] := '직급';
    Cells[5,0] := '입사일';
    Cells[6,0] := '퇴사일';
  end;

  GBDMS.CDSet_Sysdate.Active := True;
  dtp_DTE.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
  GBDMS.CDSet_Sysdate.Active := False;

end;

procedure TGB1140S.prgrid_Clear;
var
  i : Integer;
begin
  ed_Id.Clear;
  ed_Old_ID.Clear;

  with stgd_Crnt do
    for i:= 1 to RowCount - 1 do
    begin
      Rows[i].Clear;
    end;

  with stgd_Prev do
    for i:= 1 to RowCount - 1 do
    begin
      Rows[i].Clear;
    end;
  stgd_Crnt.RowCount := 2;
  stgd_Prev.RowCount := 2;
end;

procedure TGB1140S.pr_Error_List(Err_Id : String;Err_Cd : Integer);
var
  i : Integer;
begin
  ed_Old_ID.Clear;

  for i := 0 to lbx_Error.Items.Count-1 do
  begin
    if Copy(lbx_Error.Items[i],1,5) = Err_Id then
      Exit;
  end;

  With lbx_Error do
  begin
    Case Err_Cd of
      0 : Items.Add(Err_Id+'    '+'현재 개인번호에 대한 자료가 없습니다 !');
      1 : Items.Add(Err_Id+'    '+'이전 개인번호가 입력이 않되어 있습니다 !');
      2 : Items.Add(Err_Id+'    '+'이전 개인번호에 대한 자료가 없습니다 !');
      3 : Items.Add(Err_Id+'    '+'이전 개인번호('+CDSet_1140OLD_ID.Value+')'+
                    '의 퇴직일자가 입력 되어 있지 않습니다 !');
      4 : Items.Add(Err_Id+'    '+'현재 퇴직처리되어 있습니다 !');
    end;
  end;
end;


function TGB1140S.fn_SameId_Check(Id : String) : Boolean;
var
  i,j : Integer;
  Chk : Boolean;
begin
     for i := 1 to stgd_Crnt.RowCount-1 do
          if stgd_Crnt.Cells[0,i] = Id then
          begin
               stgd_Crnt.Row := i;
               fn_SameId_Check := True;
               Chk := True;
               Break;
          end;

     if Chk then
     begin
          if stgd_Crnt.RowCount = 2 then
          begin
               stgd_Crnt.Rows[1].Clear;
               stgd_Prev.Rows[1].Clear;
          end
          else
          begin
               for j := i+1 to stgd_Crnt.RowCount-1 do
               begin
                    stgd_Crnt.Rows[j-1] := stgd_Crnt.Rows[j];
                    stgd_Prev.Rows[j-1] := stgd_Prev.Rows[j];
               end;
               stgd_Crnt.Rows[stgd_Crnt.RowCount-1].Clear;
               stgd_Prev.Rows[stgd_Prev.RowCount-1].Clear;
               stgd_Crnt.RowCount := stgd_Crnt.RowCount-1;
               stgd_Prev.RowCount := stgd_Prev.RowCount-1;
          end;
     end;

     for i := 0 to lbx_Error.Items.Count-1 do
     begin
          if Copy(lbx_Error.Items[i],1,5) = Id then
          begin
               lbx_Error.ItemIndex := i;
               fn_SameId_Check := True;
               lbx_Error.Items.Delete(i);
               Exit;
          end;
     end;
end;

procedure TGB1140S.BitBtn2Click(Sender: TObject);
begin
  if (Length(stgd_Crnt.Cells[0,1]) > 0) then
  begin
    if Messagedlg('내용을 지우시겠습니까 ?',
       mtInformation,[mbYes,mbNo],0) = mrYes then
      prgrid_Clear;
      lbx_Error.Clear;
      lb_Error.Clear;
  end;
end;

procedure TGB1140S.bbt_ActionClick(Sender: TObject);
var
  rv : LongInt;
  Cnt,i : Integer;
  oerrmsg: String;
  ROW_CNT: String;
  UPDATEID: String;
  ITEM_LIST: Variant;
begin
     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '재입사자 이관처리 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          if (stgd_Crnt.RowCount = 2) and (Length(stgd_Crnt.Cells[0,1]) = 0) then
          begin
               ShowMessage('입력된 내용이 없습니다 !');
               Exit;
          end;
          lb_Error.Clear;
          sysDelay(1);

          UPDATEID := s_UserId;

          Cnt := 0;
          ITEM_LIST := VarArrayCreate([0,stgd_Crnt.RowCount - 1],VarOleStr);
          for   i := 1 to stgd_Crnt.RowCount - 1 do
          begin
               ITEM_LIST[Cnt] := Trim(stgd_Prev.Cells[0,i]) + Trim(stgd_Crnt.Cells[0,i]);
               Try
                    with  Exec_Query do
                    begin
                         Close;
                         Sql.Clear;
                         Sql.Add(' SELECT	 RINSU_CP,RINSU_NO,RET_PEN_CP,RET_PEN_NO,  ');
                         Sql.Add('  	     PYBON_CLS,OTH_CLS,SPSE,DTAX_SPRT,              ');
                         Sql.Add('  	     SPRT,ROLD_SPRT,CRIPPLE,F_HUSEH,                ');
                         Sql.Add('  	     NO_HOUSE,DINCME_D,SPARE_1,SPARE_2,             ');
                         Sql.Add('  	     DUTY_ALWCD,TECH_ALWCD,MNTR_ALWCD,SPEC_ALWCD,   ');
                         Sql.Add('  	     SP_C_ALWCD,SP_P_ALWCD,SP_E_ALWCD,AUDT_ALWCD,   ');
                         Sql.Add('  	     SEC_ALWCD,LDR_ALWCD,FXMN_ALWCD,DNGR_ALWCD,     ');
                         Sql.Add('  	     DWOO_ALWCD,PRMT_ALWCD,OTH1_ALWCD,OTH2_ALWCD,   ');
                         Sql.Add('  	     OTH3_ALWCD,OTH4_ALWCD,OTH5_ALWCD,UNFEE_DEDCD,  ');
                         Sql.Add('  	     DON_DEDCD,LFUND_DEDCD,ASCN_DEDCD,HAMSU_DEDCD,  ');
                         Sql.Add('  	     PARKI_DEDCD,BNKLN_DEDCD,TENI_DEDCD,DOCT_DEDCD, ');
                         Sql.Add('  	     IMMI_DEDCD,OTH1_DEDCD,OTH2_DEDCD,OTH3_DEDCD,   ');
                         Sql.Add('  	     OTH4_DEDCD,OTH5_DEDCD,MIDDLE_CLS,HIGH_CLS,     ');
                         Sql.Add('  	     UNIV_FEE,WK_ABS_CLS,WK_CUT_CLS,WK_CUT_FDT,     ');
                         Sql.Add('  	     WK_CUT_TDT,WK_SIC_CLS,WK_SIC_FDT,WK_SIC_TDT,   ');
                         Sql.Add('  	     WK_SUS_CLS,WK_SUS_FDT,WK_SUS_TDT,WK_EDU_FDT,   ');
                         Sql.Add('  	     WK_EDU_TDT,WK_PA_CLS,WK_PA_FDT,WK_PA_TDT,      ');
                         Sql.Add('  	     PA_PL_CLS,WK_SSP_CLS,WK_SSP_FDT,WK_SSP_TDT,    ');
                         Sql.Add('  	     WK_OTH1,WK_OTH2,WK_OTH3,OT_HOL_WK,OT_OVR_TM,   ');
                         Sql.Add('  	     OT_NGT_TM,OT_NORMAL,OT_PTM_WTM,OT_PTM_OTM,     ');
                         Sql.Add('  	     OT_TM1,OT_TM2,OT_TM3,OT_TM4,ABS_DAYS,          ');
                         Sql.Add('  	     OTH_PY1,OTH_PY2,TEEN_FEE,TEACH_NO,TEACH_NUM,   ');
                         Sql.Add('  	     TEACH_MN,TEACH_LND,NPEN_MONY,NPEN_GRCD,        ');
                         Sql.Add('  	     NPEN_DCSN,OTH_D_MN1,OTH_D_MN2,DEPOSIT,         ');
                         Sql.Add('  	     CAREINS_NO,PY_BNK_CD1,PY_BOOK_1,PY_BNK_CD2,    ');
                         Sql.Add('  	     PY_BOOK_2,B_RATE                              ');
                         Sql.Add('  	 FROM GBSALBCT                                  ');
                         Sql.Add('  	 WHERE ID = ' + '''' + Trim(stgd_Prev.Cells[0,i]) + '''   ');
                         Open;
                        tsa_RINSU_CP       := FieldByName('RINSU_CP').AsString   ;
                        tsa_RINSU_NO       := FieldByName('RINSU_NO').AsString   ;
                        tsa_RET_PEN_CP     := FieldByName('RET_PEN_CP').AsString ;
                        tsa_RET_PEN_NO     := FieldByName('RET_PEN_NO').AsString ;
                        tsa_PYBON_CLS      := FieldByName('PYBON_CLS').AsString  ;
                        tsa_OTH_CLS        := FieldByName('OTH_CLS').AsString    ;
                        tsa_SPSE           := FieldByName('SPSE').AsString       ;
                        tsa_DTAX_SPRT      := FieldByName('DTAX_SPRT').AsInteger;
                        tsa_SPRT           := FieldByName('SPRT').AsInteger       ;
                        tsa_ROLD_SPRT      := FieldByName('ROLD_SPRT').AsInteger  ;
                        tsa_CRIPPLE        := FieldByName('CRIPPLE').AsInteger    ;
                        tsa_F_HUSEH        := FieldByName('F_HUSEH').AsString    ;
                        tsa_NO_HOUSE       := FieldByName('NO_HOUSE').AsString   ;
                        tsa_DINCME_D       := FieldByName('DINCME_D').AsString   ;
                        tsa_SPARE_1        := FieldByName('SPARE_1').AsInteger    ;
                        tsa_SPARE_2        := FieldByName('SPARE_2').AsInteger    ;
                        tsa_DUTY_ALWCD     := FieldByName('DUTY_ALWCD').AsString;
                        tsa_TECH_ALWCD     := FieldByName('TECH_ALWCD').AsString ;
                        tsa_MNTR_ALWCD     := FieldByName('MNTR_ALWCD').AsString ;
                        tsa_SPEC_ALWCD     := FieldByName('SPEC_ALWCD').AsString ;
                        tsa_SP_C_ALWCD     := FieldByName('SP_C_ALWCD').AsString ;
                        tsa_SP_P_ALWCD     := FieldByName('SP_P_ALWCD').AsString ;
                        tsa_SP_E_ALWCD     := FieldByName('SP_E_ALWCD').AsString ;
                        tsa_AUDT_ALWCD     := FieldByName('AUDT_ALWCD').AsString ;
                        tsa_SEC_ALWCD      := FieldByName('SEC_ALWCD').AsString  ;
                        tsa_LDR_ALWCD      := FieldByName('LDR_ALWCD').AsString  ;
                        tsa_FXMN_ALWCD     := FieldByName('FXMN_ALWCD').AsString ;
                        tsa_DNGR_ALWCD     := FieldByName('DNGR_ALWCD').AsString ;
                        tsa_DWOO_ALWCD     := FieldByName('DWOO_ALWCD').AsString ;
                        tsa_PRMT_ALWCD     := FieldByName('PRMT_ALWCD').AsString ;
                        tsa_OTH1_ALWCD     := FieldByName('OTH1_ALWCD').AsString ;
                        tsa_OTH2_ALWCD     := FieldByName('OTH2_ALWCD').AsString ;
                        tsa_OTH3_ALWCD     := FieldByName('OTH3_ALWCD').AsString ;
                        tsa_OTH4_ALWCD     := FieldByName('OTH4_ALWCD').AsString ;
                        tsa_OTH5_ALWCD     := FieldByName('OTH5_ALWCD').AsString ;
                        tsa_UNFEE_DEDCD    := FieldByName('UNFEE_DEDCD').AsString;
                        tsa_DON_DEDCD      := FieldByName('DON_DEDCD').AsString  ;
                        tsa_LFUND_DEDCD    := FieldByName('LFUND_DEDCD').AsString;
                        tsa_ASCN_DEDCD     := FieldByName('ASCN_DEDCD').AsString ;
                        tsa_HAMSU_DEDCD    := FieldByName('HAMSU_DEDCD').AsString;
                        tsa_PARKI_DEDCD    := FieldByName('PARKI_DEDCD').AsString;
                        tsa_BNKLN_DEDCD    := FieldByName('BNKLN_DEDCD').AsString;
                        tsa_TENI_DEDCD     := FieldByName('TENI_DEDCD').AsString ;
                        tsa_DOCT_DEDCD     := FieldByName('DOCT_DEDCD').AsString ;
                        tsa_IMMI_DEDCD     := FieldByName('IMMI_DEDCD').AsString ;
                        tsa_OTH1_DEDCD     := FieldByName('OTH1_DEDCD').AsString ;
                        tsa_OTH2_DEDCD     := FieldByName('OTH2_DEDCD').AsString ;
                        tsa_OTH3_DEDCD     := FieldByName('OTH3_DEDCD').AsString ;
                        tsa_OTH4_DEDCD     := FieldByName('OTH4_DEDCD').AsString ;
                        tsa_OTH5_DEDCD     := FieldByName('OTH5_DEDCD').AsString ;
                        tsa_MIDDLE_CLS     := FieldByName('MIDDLE_CLS').AsString ;
                        tsa_HIGH_CLS       := FieldByName('HIGH_CLS').AsString   ;
                        tsa_UNIV_FEE       := FieldByName('UNIV_FEE').AsInteger   ;
                        tsa_WK_ABS_CLS     := FieldByName('WK_ABS_CLS').AsString ;
                        tsa_WK_CUT_CLS     := FieldByName('WK_CUT_CLS').AsString ;
                        tsa_WK_CUT_FDT     := FieldByName('WK_CUT_FDT').AsString ;
                        tsa_WK_CUT_TDT     := FieldByName('WK_CUT_TDT').AsString ;
                        tsa_WK_SIC_CLS     := FieldByName('WK_SIC_CLS').AsString ;
                        tsa_WK_SIC_FDT     := FieldByName('WK_SIC_FDT').AsString ;
                        tsa_WK_SIC_TDT     := FieldByName('WK_SIC_TDT').AsString ;
                        tsa_WK_SUS_CLS     := FieldByName('WK_SUS_CLS').AsString ;
                        tsa_WK_SUS_FDT     := FieldByName('WK_SUS_FDT').AsString ;
                        tsa_WK_SUS_TDT     := FieldByName('WK_SUS_TDT').AsString ;
                        tsa_WK_EDU_FDT     := FieldByName('WK_EDU_FDT').AsString ;
                        tsa_WK_EDU_TDT     := FieldByName('WK_EDU_TDT').AsString ;
                        tsa_WK_PA_CLS      := FieldByName('WK_PA_CLS').AsString  ;
                        tsa_WK_PA_FDT      := FieldByName('WK_PA_FDT').AsString  ;
                        tsa_WK_PA_TDT      := FieldByName('WK_PA_TDT').AsString  ;
                        tsa_PA_PL_CLS      := FieldByName('PA_PL_CLS').AsString  ;
                        tsa_WK_SSP_CLS     := FieldByName('WK_SSP_CLS').AsString ;
                        tsa_WK_SSP_FDT     := FieldByName('WK_SSP_FDT').AsString ;
                        tsa_WK_SSP_TDT     := FieldByName('WK_SSP_TDT').AsString ;
                        tsa_WK_OTH1        := FieldByName('WK_OTH1').AsString    ;
                        tsa_WK_OTH2        := FieldByName('WK_OTH2').AsString    ;
                        tsa_WK_OTH3        := FieldByName('WK_OTH3').AsString    ;
                        tsa_OT_HOL_WK      := FieldByName('OT_HOL_WK').AsInteger  ;
                        tsa_OT_OVR_TM      := FieldByName('OT_OVR_TM').AsInteger  ;
                        tsa_OT_NGT_TM      := FieldByName('OT_NGT_TM').AsInteger  ;
                        tsa_OT_NORMAL      := FieldByName('OT_NORMAL').AsInteger  ;
                        tsa_OT_PTM_WTM     := FieldByName('OT_PTM_WTM').AsInteger ;
                        tsa_OT_PTM_OTM     := FieldByName('OT_PTM_OTM').AsInteger ;
                        tsa_OT_TM1         := FieldByName('OT_TM1').AsInteger     ;
                        tsa_OT_TM2         := FieldByName('OT_TM2').AsInteger     ;
                        tsa_OT_TM3         := FieldByName('OT_TM3').AsInteger     ;
                        tsa_OT_TM4         := FieldByName('OT_TM4').AsInteger     ;
                        tsa_ABS_DAYS       := FieldByName('ABS_DAYS').AsInteger   ;
                        tsa_OTH_PY1        := FieldByName('OTH_PY1').AsInteger    ;
                        tsa_OTH_PY2        := FieldByName('OTH_PY2').AsInteger    ;
                        tsa_TEEN_FEE       := FieldByName('TEEN_FEE').AsInteger   ;
                        tsa_TEACH_NO       := FieldByName('TEACH_NO').AsString   ;
                        tsa_TEACH_NUM      := FieldByName('TEACH_NUM').AsInteger  ;
                        tsa_TEACH_MN       := FieldByName('TEACH_MN').AsInteger   ;
                        tsa_TEACH_LND      := FieldByName('TEACH_LND').AsInteger  ;
                        tsa_NPEN_MONY      := FieldByName('NPEN_MONY').AsInteger  ;
                        tsa_NPEN_GRCD      := FieldByName('NPEN_GRCD').AsString  ;
                        tsa_NPEN_DCSN      := FieldByName('NPEN_DCSN').AsInteger  ;
                        tsa_OTH_D_MN1      := FieldByName('OTH_D_MN1').AsInteger  ;
                        tsa_OTH_D_MN2      := FieldByName('OTH_D_MN2').AsInteger  ;
                        tsa_DEPOSIT        := FieldByName('DEPOSIT').AsInteger    ;
                        tsa_CAREINS_NO     := FieldByName('CAREINS_NO').AsString ;
                        tsa_PY_BNK_CD1     := FieldByName('PY_BNK_CD1').AsString ;
                        tsa_PY_BOOK_1      := FieldByName('PY_BOOK_1').AsString  ;
                        tsa_PY_BNK_CD2     := FieldByName('PY_BNK_CD2').AsString ;
                        tsa_PY_BOOK_2      := FieldByName('PY_BOOK_2').AsString  ;
                        tsa_B_RATE         := FieldByName('B_RATE').AsFloat;

                        Close;
                        Sql.Clear;
                        Sql.Add('  UPDATE GBSALBCT  SET                                      ');
                        Sql.Add(' RINSU_CP    = ltrim(rtrim('''+ tsa_RINSU_CP     +''')),');
                        Sql.Add(' RINSU_NO    = ltrim(rtrim('''+ tsa_RINSU_NO     +''')),');
                        Sql.Add(' RET_PEN_CP  = ltrim(rtrim('''+ tsa_RET_PEN_CP   +''')),');
                        Sql.Add(' RET_PEN_NO  = ltrim(rtrim('''+ tsa_RET_PEN_NO   +''')),');
                        Sql.Add(' PYBON_CLS   = ltrim(rtrim('''+ tsa_PYBON_CLS    +''')),');
                        Sql.Add(' OTH_CLS     = ltrim(rtrim('''+ tsa_OTH_CLS      +''')),');
                        Sql.Add(' SPSE        = ltrim(rtrim('''+ tsa_SPSE         +''')),');
                        Sql.Add(' DTAX_SPRT   = '+ IntToStr(tsa_DTAX_SPRT)+',');
                        Sql.Add(' SPRT        = '+ IntToStr(tsa_SPRT)+',');
                        Sql.Add(' ROLD_SPRT   = '+ IntToStr(tsa_ROLD_SPRT)+',');
                        Sql.Add(' CRIPPLE     = '+ IntToStr(tsa_CRIPPLE)+',');
                        Sql.Add(' F_HUSEH     = ltrim(rtrim('''+ tsa_F_HUSEH      +''')),');
                        Sql.Add(' NO_HOUSE    = ltrim(rtrim('''+ tsa_NO_HOUSE     +''')),');
                        Sql.Add(' DINCME_D    = ltrim(rtrim('''+ tsa_DINCME_D     +''')),');
                        Sql.Add(' SPARE_1     = '+ IntToStr(tsa_SPARE_1)+',');
                        Sql.Add(' SPARE_2     = '+ IntToStr(tsa_SPARE_2)+',');
                        Sql.Add(' DUTY_ALWCD  = ltrim(rtrim('''+ tsa_DUTY_ALWCD   +''')),');
                        Sql.Add(' TECH_ALWCD  = ltrim(rtrim('''+ tsa_TECH_ALWCD   +''')),');
                        Sql.Add(' MNTR_ALWCD  = ltrim(rtrim('''+ tsa_MNTR_ALWCD   +''')),');
                        Sql.Add(' SPEC_ALWCD  = ltrim(rtrim('''+ tsa_SPEC_ALWCD   +''')),');
                        Sql.Add(' SP_C_ALWCD  = ltrim(rtrim('''+ tsa_SP_C_ALWCD   +''')),');
                        Sql.Add(' SP_P_ALWCD  = ltrim(rtrim('''+ tsa_SP_P_ALWCD   +''')),');
                        Sql.Add(' SP_E_ALWCD  = ltrim(rtrim('''+ tsa_SP_E_ALWCD   +''')),');
                        Sql.Add(' AUDT_ALWCD  = ltrim(rtrim('''+ tsa_AUDT_ALWCD   +''')),');
                        Sql.Add(' SEC_ALWCD   = ltrim(rtrim('''+ tsa_SEC_ALWCD    +''')),');
                        Sql.Add(' LDR_ALWCD   = ltrim(rtrim('''+ tsa_LDR_ALWCD    +''')),');
                        Sql.Add(' FXMN_ALWCD  = ltrim(rtrim('''+ tsa_FXMN_ALWCD   +''')),');
                        Sql.Add(' DNGR_ALWCD  = ltrim(rtrim('''+ tsa_DNGR_ALWCD   +''')),');
                        Sql.Add(' DWOO_ALWCD  = ltrim(rtrim('''+ tsa_DWOO_ALWCD   +''')),');
                        Sql.Add(' PRMT_ALWCD  = ltrim(rtrim('''+ tsa_PRMT_ALWCD   +''')),');
                        Sql.Add(' OTH1_ALWCD  = ltrim(rtrim('''+ tsa_OTH1_ALWCD   +''')),');
                        Sql.Add(' OTH2_ALWCD  = ltrim(rtrim('''+ tsa_OTH2_ALWCD   +''')),');
                        Sql.Add(' OTH3_ALWCD  = ltrim(rtrim('''+ tsa_OTH3_ALWCD   +''')),');
                        Sql.Add(' OTH4_ALWCD  = ltrim(rtrim('''+ tsa_OTH4_ALWCD   +''')),');
                        Sql.Add(' OTH5_ALWCD  = ltrim(rtrim('''+ tsa_OTH5_ALWCD   +''')),');
                        Sql.Add(' UNFEE_DEDCD = ltrim(rtrim('''+ tsa_UNFEE_DEDCD  +''')),');
                        Sql.Add(' DON_DEDCD   = ltrim(rtrim('''+ tsa_DON_DEDCD    +''')),');
                        Sql.Add(' LFUND_DEDCD = ltrim(rtrim('''+ tsa_LFUND_DEDCD  +''')),');
                        Sql.Add(' ASCN_DEDCD  = ltrim(rtrim('''+ tsa_ASCN_DEDCD   +''')),');
                        Sql.Add(' HAMSU_DEDCD = ltrim(rtrim('''+ tsa_HAMSU_DEDCD  +''')),');
                        Sql.Add(' PARKI_DEDCD = ltrim(rtrim('''+ tsa_PARKI_DEDCD  +''')),');
                        Sql.Add(' BNKLN_DEDCD = ltrim(rtrim('''+ tsa_BNKLN_DEDCD  +''')),');
                        Sql.Add(' TENI_DEDCD  = ltrim(rtrim('''+ tsa_TENI_DEDCD   +''')),');
                        Sql.Add(' DOCT_DEDCD  = ltrim(rtrim('''+ tsa_DOCT_DEDCD   +''')),');
                        Sql.Add(' IMMI_DEDCD  = ltrim(rtrim('''+ tsa_IMMI_DEDCD   +''')),');
                        Sql.Add(' OTH1_DEDCD  = ltrim(rtrim('''+ tsa_OTH1_DEDCD   +''')),');
                        Sql.Add(' OTH2_DEDCD  = ltrim(rtrim('''+ tsa_OTH2_DEDCD   +''')),');
                        Sql.Add(' OTH3_DEDCD  = ltrim(rtrim('''+ tsa_OTH3_DEDCD   +''')),');
                        Sql.Add(' OTH4_DEDCD  = ltrim(rtrim('''+ tsa_OTH4_DEDCD   +''')),');
                        Sql.Add(' OTH5_DEDCD  = ltrim(rtrim('''+ tsa_OTH5_DEDCD   +''')),');
                        Sql.Add(' MIDDLE_CLS  = ltrim(rtrim('''+ tsa_MIDDLE_CLS   +''')),');
                        Sql.Add(' HIGH_CLS    = ltrim(rtrim('''+ tsa_HIGH_CLS     +''')),');
                        Sql.Add(' UNIV_FEE    = '+ IntToStr(tsa_UNIV_FEE)+',');
                        Sql.Add(' WK_ABS_CLS  = ltrim(rtrim('''+ tsa_WK_ABS_CLS   +''')),');
                        Sql.Add(' WK_CUT_CLS  = ltrim(rtrim('''+ tsa_WK_CUT_CLS   +''')),');
                        Sql.Add(' WK_CUT_FDT  = ltrim(rtrim('''+ tsa_WK_CUT_FDT   +''')),');
                        Sql.Add(' WK_CUT_TDT  = ltrim(rtrim('''+ tsa_WK_CUT_TDT   +''')),');
                        Sql.Add(' WK_SIC_CLS  = ltrim(rtrim('''+ tsa_WK_SIC_CLS   +''')),');
                        Sql.Add(' WK_SIC_FDT  = ltrim(rtrim('''+ tsa_WK_SIC_FDT   +''')),');
                        Sql.Add(' WK_SIC_TDT  = ltrim(rtrim('''+ tsa_WK_SIC_TDT   +''')),');
                        Sql.Add(' WK_SUS_CLS  = ltrim(rtrim('''+ tsa_WK_SUS_CLS   +''')),');
                        Sql.Add(' WK_SUS_FDT  = ltrim(rtrim('''+ tsa_WK_SUS_FDT   +''')),');
                        Sql.Add(' WK_SUS_TDT  = ltrim(rtrim('''+ tsa_WK_SUS_TDT   +''')),');
                        Sql.Add(' WK_EDU_FDT  = ltrim(rtrim('''+ tsa_WK_EDU_FDT   +''')),');
                        Sql.Add(' WK_EDU_TDT  = ltrim(rtrim('''+ tsa_WK_EDU_TDT   +''')),');
                        Sql.Add(' WK_PA_CLS   = ltrim(rtrim('''+ tsa_WK_PA_CLS    +''')),');
                        Sql.Add(' WK_PA_FDT   = ltrim(rtrim('''+ tsa_WK_PA_FDT    +''')),');
                        Sql.Add(' WK_PA_TDT   = ltrim(rtrim('''+ tsa_WK_PA_TDT    +''')),');
                        Sql.Add(' PA_PL_CLS   = ltrim(rtrim('''+ tsa_PA_PL_CLS    +''')),');
                        Sql.Add(' WK_SSP_CLS  = ltrim(rtrim('''+ tsa_WK_SSP_CLS   +''')),');
                        Sql.Add(' WK_SSP_FDT  = ltrim(rtrim('''+ tsa_WK_SSP_FDT   +''')),');
                        Sql.Add(' WK_SSP_TDT  = ltrim(rtrim('''+ tsa_WK_SSP_TDT   +''')),');
                        Sql.Add(' WK_OTH1     = ltrim(rtrim('''+ tsa_WK_OTH1      +''')),');
                        Sql.Add(' WK_OTH2     = ltrim(rtrim('''+ tsa_WK_OTH2      +''')),');
                        Sql.Add(' WK_OTH3     = ltrim(rtrim('''+ tsa_WK_OTH3      +''')),');
                        Sql.Add(' OT_HOL_WK   = '+ IntToStr(tsa_OT_HOL_WK)+',');
                        Sql.Add(' OT_OVR_TM   = '+ IntToStr(tsa_OT_OVR_TM)+',');
                        Sql.Add(' OT_NGT_TM   = '+ IntToStr(tsa_OT_NGT_TM)+',');
                        Sql.Add(' OT_NORMAL   = '+ IntToStr(tsa_OT_NORMAL)+',');
                        Sql.Add(' OT_PTM_WTM  = '+ FloatToStr(tsa_OT_PTM_WTM)+',');
                        Sql.Add(' OT_PTM_OTM  = '+ IntToStr(tsa_OT_PTM_OTM)+',');
                        Sql.Add(' OT_TM1      = '+ IntToStr(tsa_OT_TM1)+',');
                        Sql.Add(' OT_TM2      = '+ IntToStr(tsa_OT_TM2)+',');
                        Sql.Add(' OT_TM3      = '+ IntToStr(tsa_OT_TM3)+',');
                        Sql.Add(' OT_TM4      = '+ IntToStr(tsa_OT_TM4)+',');
                        Sql.Add(' ABS_DAYS    = '+ IntToStr(tsa_ABS_DAYS)+',');
                        Sql.Add(' OTH_PY1     = '+ IntToStr(tsa_OTH_PY1)+',');
                        Sql.Add(' OTH_PY2     = '+ IntToStr(tsa_OTH_PY2)+',');
                        Sql.Add(' TEEN_FEE    = '+ IntToStr(tsa_TEEN_FEE)+',');
                        Sql.Add(' TEACH_NO    = ltrim(rtrim('''+ tsa_TEACH_NO     +''')),');
                        Sql.Add(' TEACH_NUM   = '+ IntToStr(tsa_TEACH_NUM)+',');
                        Sql.Add(' TEACH_MN    = '+ IntToStr(tsa_TEACH_MN)+',');
                        Sql.Add(' TEACH_LND   = '+ IntToStr(tsa_TEACH_LND)+',');
                        Sql.Add(' NPEN_MONY   = '+ IntToStr(tsa_NPEN_MONY)+',');
                        Sql.Add(' NPEN_GRCD   = ltrim(rtrim('''+ tsa_NPEN_GRCD    +''')),');
                        Sql.Add(' NPEN_DCSN   = '+ IntToStr(tsa_NPEN_DCSN)+',');
                        Sql.Add(' OTH_D_MN1   = '+ IntToStr(tsa_OTH_D_MN1)+',');
                        Sql.Add(' OTH_D_MN2   = '+ IntToStr(tsa_OTH_D_MN2)+',');
                        Sql.Add(' DEPOSIT     = '+ IntToStr(tsa_DEPOSIT)+',');
                        Sql.Add(' CAREINS_NO  = ltrim(rtrim('''+ tsa_CAREINS_NO   +''')),');
                        Sql.Add(' PY_BNK_CD1  = ltrim(rtrim('''+ tsa_PY_BNK_CD1   +''')),');
                        Sql.Add(' PY_BOOK_1   = ltrim(rtrim('''+ tsa_PY_BOOK_1    +''')),');
                        Sql.Add(' PY_BNK_CD2  = ltrim(rtrim('''+ tsa_PY_BNK_CD2   +''')),');
                        Sql.Add(' PY_BOOK_2   = ltrim(rtrim('''+ tsa_PY_BOOK_2    +''')),');
                        Sql.Add(' B_RATE      = '+ FloatToStr(tsa_B_RATE)+', ');
                        Sql.Add(' EDIT_DT     =     CONVERT(CHAR(8),GETDATE(),112),                ');
                        Sql.Add(' EDIT_ID    =       ''' + s_UserId + '''                      ');
                        Sql.Add('  WHERE ID = ' + '''' + Trim(stgd_Crnt.Cells[0,i]) + '''   ');
                        ExecSql;
                    end;
               Except
                    on E: Exception  do
                    begin
                         lb_Error.Items.Add(Trim(stgd_Crnt.Cells[0,i]) + ' - 입력오류가 발생되어 작업이 취소되었습니다 !')
                    end;
               end;
               Inc(Cnt);
          end;
          ShowMessage('저장되었습니다 !');
(*
          try
               ROW_CNT := IntToStr(Cnt);
               if Cnt > 0 then
               begin
///*---------------------------------------------------------------------------*/
///*  급여정보MASTER 항목일괄 변경                                          */
///*---------------------------------------------------------------------------*/
                    //rv := gba_p_1400_proc(oerrmsg,
                    //                      'I',
                    //                      ROW_CNT,
                    //                      UPDATEID,
			     //    ITEM_LIST);

                    if rv >= 0 then
                    begin
                         ShowMessage('저장되었습니다 !');
                    end
                    else
                    begin
                         for i := 1 to stgd_Crnt.RowCount-1 do
                         begin
                              if stgd_Crnt.Cells[0,i] = oerrmsg then
                              begin
                                   stgd_Crnt.Row := i;
                                   stgd_Prev.Row := i;
                                   Break;
                              end;
                         end;

                         ShowMessage(oerrmsg+' 입력오류가 발생되어 작업이 취소되었습니다 !');
                              lb_Error.Items.Add(oerrmsg); // 오류 개인번호
                    end;
               end
               else
                    ShowMessage('수정할 내용이 없습니다 !');
          except
          end;
*)          
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;
{
  try
    if (stgd_Crnt.RowCount = 2) or (Length(stgd_Crnt.Cells[0,2]) = 0) then
    begin
      ShowMessage('입력된 내용이 없습니다 !');
      Exit;
    end;

    PgBar.Position := 0;
    PgBar.Max := stgd_Crnt.RowCount-1;
    Pnl_Progress.Visible := True;

    Screen.Cursor := crSQLWait;
    for i := 1 to stgd_Crnt.RowCount-1 do
    begin
      CDSet1.Active := False;
      EP1.SelectRPC.Params.ParamByName('iID').Value := stgd_Crnt.Cells[0,i];
      CDSet1.Active := True;

      CDSet_1141.Active := False;
      EP_1141.SelectRPC.Params.ParamByName('iID').Value := CDSet1OLD_ID.Value;
      CDSet_1141.Active := True;

      CDSet1.Edit;
      CDSet1RINSU_CP.Value := CDSet_1141RINSU_CP.Value;
      CDSet1RINSU_NO.Value := CDSet_1141RINSU_NO.Value;
      CDSet1RET_PEN_CP.Value := CDSet_1141RET_PEN_CP.Value;
      CDSet1RET_PEN_NO.Value := CDSet_1141RET_PEN_NO.Value;
      CDSet1PYBON_CLS.Value := CDSet_1141PYBON_CLS.Value;
      CDSet1OTH_CLS.Value := CDSet_1141OTH_CLS.Value;
      CDSet1SPSE.Value := CDSet_1141SPSE.Value;
      CDSet1DTAX_SPRT.Value := CDSet_1141DTAX_SPRT.Value;
      CDSet1SPRT.Value := CDSet_1141SPRT.Value;
      CDSet1ROLD_SPRT.Value := CDSet_1141ROLD_SPRT.Value;
      CDSet1CRIPPLE.Value := CDSet_1141CRIPPLE.Value;
      CDSet1F_HUSEH.Value := CDSet_1141F_HUSEH.Value;
      CDSet1NO_HOUSE.Value := CDSet_1141NO_HOUSE.Value;
      CDSet1DINCME_D.Value := CDSet_1141DINCME_D.Value;
      CDSet1SPARE_1.Value := CDSet_1141SPARE_1.Value;
      CDSet1SPARE_2.Value := CDSet_1141SPARE_2.Value;
      CDSet1DUTY_ALWCD.Value := CDSet_1141DUTY_ALWCD.Value;
      CDSet1TECH_ALWCD.Value := CDSet_1141TECH_ALWCD.Value;
      CDSet1MNTR_ALWCD.Value := CDSet_1141MNTR_ALWCD.Value;
      CDSet1SPEC_ALWCD.Value := CDSet_1141SPEC_ALWCD.Value;
      CDSet1SP_C_ALWCD.Value := CDSet_1141SP_C_ALWCD.Value;
      CDSet1SP_P_ALWCD.Value := CDSet_1141SP_P_ALWCD.Value;
      CDSet1SP_E_ALWCD.Value := CDSet_1141SP_E_ALWCD.Value;
      CDSet1AUDT_ALWCD.Value := CDSet_1141AUDT_ALWCD.Value;
      CDSet1SEC_ALWCD.Value := CDSet_1141SEC_ALWCD.Value;
      CDSet1LDR_ALWCD.Value := CDSet_1141LDR_ALWCD.Value;
      CDSet1FXMN_ALWCD.Value := CDSet_1141FXMN_ALWCD.Value;
      CDSet1DNGR_ALWCD.Value := CDSet_1141DNGR_ALWCD.Value;
      CDSet1DWOO_ALWCD.Value := CDSet_1141DWOO_ALWCD.Value;
      CDSet1PRMT_ALWCD.Value := CDSet_1141PRMT_ALWCD.Value;
      CDSet1OTH1_ALWCD.Value := CDSet_1141OTH1_ALWCD.Value;
      CDSet1OTH2_ALWCD.Value := CDSet_1141OTH2_ALWCD.Value;
      CDSet1OTH3_ALWCD.Value := CDSet_1141OTH3_ALWCD.Value;
      CDSet1OTH4_ALWCD.Value := CDSet_1141OTH4_ALWCD.Value;
      CDSet1OTH5_ALWCD.Value := CDSet_1141OTH5_ALWCD.Value;
      CDSet1UNFEE_DEDCD.Value := CDSet_1141UNFEE_DEDCD.Value;
      CDSet1DON_DEDCD.Value := CDSet_1141DON_DEDCD.Value;
      CDSet1LFUND_DEDCD.Value := CDSet_1141LFUND_DEDCD.Value;
      CDSet1ASCN_DEDCD.Value := CDSet_1141ASCN_DEDCD.Value;
      CDSet1HAMSU_DEDCD.Value := CDSet_1141HAMSU_DEDCD.Value;
      CDSet1PARKI_DEDCD.Value := CDSet_1141PARKI_DEDCD.Value;
      CDSet1BNKLN_DEDCD.Value := CDSet_1141BNKLN_DEDCD.Value;
      CDSet1TENI_DEDCD.Value := CDSet_1141TENI_DEDCD.Value;
      CDSet1DOCT_DEDCD.Value := CDSet_1141DOCT_DEDCD.Value;
      CDSet1IMMI_DEDCD.Value := CDSet_1141IMMI_DEDCD.Value;
      CDSet1OTH1_DEDCD.Value := CDSet_1141OTH1_DEDCD.Value;
      CDSet1OTH2_DEDCD.Value := CDSet_1141OTH2_DEDCD.Value;
      CDSet1OTH3_DEDCD.Value := CDSet_1141OTH3_DEDCD.Value;
      CDSet1OTH4_DEDCD.Value := CDSet_1141OTH4_DEDCD.Value;
      CDSet1OTH5_DEDCD.Value := CDSet_1141OTH5_DEDCD.Value;
      CDSet1MIDDLE_CLS.Value := CDSet_1141MIDDLE_CLS.Value;
      CDSet1HIGH_CLS.Value := CDSet_1141HIGH_CLS.Value;
      CDSet1UNIV_FEE.Value := CDSet_1141UNIV_FEE.Value;
      CDSet1WK_ABS_CLS.Value := CDSet_1141WK_ABS_CLS.Value;
      CDSet1WK_CUT_CLS.Value := CDSet_1141WK_CUT_CLS.Value;
      CDSet1WK_CUT_FDT.Value := CDSet_1141WK_CUT_FDT.Value;
      CDSet1WK_CUT_TDT.Value := CDSet_1141WK_CUT_TDT.Value;
      CDSet1WK_SIC_CLS.Value := CDSet_1141WK_SIC_CLS.Value;
      CDSet1WK_SIC_FDT.Value := CDSet_1141WK_SIC_FDT.Value;
      CDSet1WK_SIC_TDT.Value := CDSet_1141WK_SIC_TDT.Value;
      CDSet1WK_SUS_CLS.Value := CDSet_1141WK_SUS_CLS.Value;
      CDSet1WK_SUS_FDT.Value := CDSet_1141WK_SUS_FDT.Value;
      CDSet1WK_SUS_TDT.Value := CDSet_1141WK_SUS_TDT.Value;
      CDSet1WK_EDU_FDT.Value := CDSet_1141WK_EDU_FDT.Value;
      CDSet1WK_EDU_TDT.Value := CDSet_1141WK_EDU_TDT.Value;
      CDSet1WK_PA_CLS.Value := CDSet_1141WK_PA_CLS.Value;
      CDSet1WK_PA_FDT.Value := CDSet_1141WK_PA_FDT.Value;
      CDSet1WK_PA_TDT.Value := CDSet_1141WK_PA_TDT.Value;
      CDSet1PA_PL_CLS.Value := CDSet_1141PA_PL_CLS.Value;
      CDSet1WK_SSP_CLS.Value := CDSet_1141WK_SSP_CLS.Value;
      CDSet1WK_SSP_FDT.Value := CDSet_1141WK_SSP_FDT.Value;
      CDSet1WK_SSP_TDT.Value := CDSet_1141WK_SSP_TDT.Value;
      CDSet1WK_OTH1.Value := CDSet_1141WK_OTH1.Value;
      CDSet1WK_OTH2.Value := CDSet_1141WK_OTH2.Value;
      CDSet1WK_OTH3.Value := CDSet_1141WK_OTH3.Value;
      CDSet1OT_HOL_WK.Value := CDSet_1141OT_HOL_WK.Value;
      CDSet1OT_OVR_TM.Value := CDSet_1141OT_OVR_TM.Value;
      CDSet1OT_NGT_TM.Value := CDSet_1141OT_NGT_TM.Value;
      CDSet1OT_NORMAL.Value := CDSet_1141OT_NORMAL.Value;
      CDSet1OT_PTM_WTM.Value := CDSet_1141OT_PTM_WTM.Value;
      CDSet1OT_PTM_OTM.Value := CDSet_1141OT_PTM_OTM.Value;
      CDSet1OT_TM1.Value := CDSet_1141OT_TM1.Value;
      CDSet1OT_TM2.Value := CDSet_1141OT_TM2.Value;
      CDSet1OT_TM3.Value := CDSet_1141OT_TM3.Value;
      CDSet1OT_TM4.Value := CDSet_1141OT_TM4.Value;
      CDSet1ABS_DAYS.Value := CDSet_1141ABS_DAYS.Value;
      CDSet1OTH_PY1.Value := CDSet_1141OTH_PY1.Value;
      CDSet1OTH_PY2.Value := CDSet_1141OTH_PY2.Value;
      CDSet1TEEN_FEE.Value := CDSet_1141TEEN_FEE.Value;
      CDSet1TEACH_NO.Value := CDSet_1141TEACH_NO.Value;
      CDSet1TEACH_NUM.Value := CDSet_1141TEACH_NUM.Value;
      CDSet1TEACH_MN.Value := CDSet_1141TEACH_MN.Value;
      CDSet1TEACH_LND.Value := CDSet_1141TEACH_LND.Value;
      CDSet1NPEN_MONY.Value := CDSet_1141NPEN_MONY.Value;
      CDSet1NPEN_GRCD.Value := CDSet_1141NPEN_GRCD.Value;
      CDSet1NPEN_DCSN.Value := CDSet_1141NPEN_DCSN.Value;
      CDSet1OTH_D_MN1.Value := CDSet_1141OTH_D_MN1.Value;
      CDSet1OTH_D_MN2.Value := CDSet_1141OTH_D_MN2.Value;
      CDSet1DEPOSIT.Value := CDSet_1141DEPOSIT.Value;
      CDSet1CAREINS_NO.Value := CDSet_1141CAREINS_NO.Value;
      CDSet1PY_BNK_CD1.Value := CDSet_1141PY_BNK_CD1.Value;
      CDSet1PY_BOOK_1.Value := CDSet_1141PY_BOOK_1.Value;
      CDSet1PY_BNK_CD2.Value := CDSet_1141PY_BNK_CD2.Value;
      CDSet1PY_BOOK_2.Value := CDSet_1141PY_BOOK_2.Value;
      CDSet1B_RATE.Value := CDSet_1141B_RATE.Value;
      CDSet1EDIT_ID.Value := s_UserId;

      CDSet1.ApplyUpdates(0);
    end;
    Screen.Cursor := crArrow;
    ShowMessage('저장되었습니다.');
    CDSet1.Refresh;
  finally
    Pnl_Progress.Visible := False;
    Screen.Cursor := crArrow;
  end;
}
procedure TGB1140S.BitBtn1Click(Sender: TObject);
var
  rv : LongInt;
  Cnt,i : Integer;
  oerrmsg: String;
  ROW_CNT: String;
  UPDATEID: String;
  ITEM_LIST: Variant;
begin
     if Messagedlg('재입사자의 기본정보사항들을' + #13 +
                '모두 삭제시겠습니까 ?',
                mtWarning,[mbYes,mbNo],0) = mrNo then
          Exit;

     Try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '재입사자 급여정보 삭제 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          if (stgd_Crnt.RowCount = 2) and (Length(stgd_Crnt.Cells[0,1]) = 0) then
          begin
               ShowMessage('입력된 내용이 없습니다 !');
               Exit;
          end;

          lb_Error.Clear;
          sysDelay(1);
          UPDATEID := s_UserId;

          Cnt := 0;
          ITEM_LIST := VarArrayCreate([0,stgd_Crnt.RowCount-1],VarOleStr);
          for   i := 1 to stgd_Crnt.RowCount-1 do
          begin
               ITEM_LIST[Cnt] := Trim(stgd_Prev.Cells[0,i]) + Trim(stgd_Crnt.Cells[0,i]);
               Inc(Cnt);
          end;
               Try
                    with  Exec_Query do
                    begin
                         Sql.Clear;
                         Sql.Add('  UPDATE GBSALBCT   SET   ');
                         Sql.Add('          RINSU_CP= '',   RINSU_NO= '',   RET_PEN_CP= '', RET_PEN_NO= '',      ');
                         Sql.Add('          PYBON_CLS= '',  OTH_CLS= '',    SPSE= '',       DTAX_SPRT= 0,        ');
                         Sql.Add('          SPRT= 0,        ROLD_SPRT= 0,   CRIPPLE= 0,     F_HUSEH= '',         ');
                         Sql.Add('          NO_HOUSE= '',   DINCME_D= '',   SPARE_1= 0,     SPARE_2= 0,          ');
                         Sql.Add('          DUTY_ALWCD= '', TECH_ALWCD= '', MNTR_ALWCD= '', SPEC_ALWCD= '',      ');
                         Sql.Add('          SP_C_ALWCD= '', SP_P_ALWCD= '', SP_E_ALWCD= '', AUDT_ALWCD= '',      ');
                         Sql.Add('          SEC_ALWCD= '',  LDR_ALWCD= '',  FXMN_ALWCD= '', DNGR_ALWCD= '',      ');
                         Sql.Add('          DWOO_ALWCD= '', PRMT_ALWCD= '', OTH1_ALWCD= '', OTH2_ALWCD= '',      ');
                         Sql.Add('          OTH3_ALWCD= '', OTH4_ALWCD= '', OTH5_ALWCD= '', UNFEE_DEDCD= '',     ');
                         Sql.Add('          DON_DEDCD= '',  LFUND_DEDCD= '',ASCN_DEDCD= '', HAMSU_DEDCD= '',     ');
                         Sql.Add('          PARKI_DEDCD= '',BNKLN_DEDCD= '',TENI_DEDCD= '', DOCT_DEDCD= '',      ');
                         Sql.Add('          IMMI_DEDCD= '', OTH1_DEDCD= '', OTH2_DEDCD= '', OTH3_DEDCD= '',      ');
                         Sql.Add('          OTH4_DEDCD= '', OTH5_DEDCD= '', MIDDLE_CLS= '', HIGH_CLS= '',        ');
                         Sql.Add('          UNIV_FEE= 0,    WK_ABS_CLS= '', WK_CUT_CLS= '', WK_CUT_FDT= '',      ');
                         Sql.Add('          WK_CUT_TDT= '', WK_SIC_CLS= '', WK_SIC_FDT= '', WK_SIC_TDT= '',      ');
                         Sql.Add('          WK_SUS_CLS= '', WK_SUS_FDT= '', WK_SUS_TDT= '', WK_EDU_FDT= '',      ');
                         Sql.Add('          WK_EDU_TDT= '', WK_PA_CLS= '',  WK_PA_FDT= '',  WK_PA_TDT= '',       ');
                         Sql.Add('          PA_PL_CLS= '',  WK_SSP_CLS= '', WK_SSP_FDT= '', WK_SSP_TDT= '',      ');
                         Sql.Add('          WK_OTH1= '',    WK_OTH2= '',    WK_OTH3= '',    OT_HOL_WK= 0,   OT_OVR_TM= 0,  ');
                         Sql.Add('          OT_NGT_TM= 0,   OT_NORMAL= 0,   OT_PTM_WTM= 0,  OT_PTM_OTM= 0,                 ');
                         Sql.Add('          OT_TM1= 0,      OT_TM2= 0,      OT_TM3= 0,      OT_TM4= 0,      ABS_DAYS= 0,   ');
                         Sql.Add('          OTH_PY1= 0,     OTH_PY2= 0,     TEEN_FEE= 0,    TEACH_NO= '',   TEACH_NUM= 0,  ');
                         Sql.Add('          TEACH_MN= 0,    TEACH_LND= 0,   NPEN_MONY= 0,   NPEN_GRCD= '',                 ');
                         Sql.Add('          NPEN_DCSN= 0,   OTH_D_MN1= 0,   OTH_D_MN2= 0,   DEPOSIT= 0,                    ');
                         Sql.Add('          CAREINS_NO= '', PY_BNK_CD1= '', PY_BOOK_1= '',  PY_BNK_CD2= '',                ');
                         Sql.Add('          PY_BOOK_2= '',  B_RATE= 0,                                                       ');
                         Sql.Add('          EDIT_ID= ' + '''' + s_UserId + ''',    EDIT_DT = CONVERT(CHAR(8),GETDATE(),112)  ');
                         Sql.Add('  WHERE ID = ' + '''' + Trim(stgd_Crnt.Cells[0,i]) + ''' ');
                         ExecSql;
                         ShowMessage('일괄삭제 되었습니다 !');
                    end;
               Except
                    on E: Exception  do
                    begin
                         lb_Error.Items.Add(Trim(stgd_Crnt.Cells[0,i]) + ' - 입력오류가 발생되어 작업이 취소되었습니다 !')
                    end;
               end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB1140S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.

