unit GB2310T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     ComCtrls, Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Mask, AxCtrls,
     OleCtrls, vcf1, Db, DBClient, UltraGrid, DBCtrls, Variants, ADODB,
     AdvCombo, ColCombo, RzPanel, RzRadGrp;

type
     TGB2310S = class(TForm)
          Panel1: TPanel;
          DS2: TDataSource;
          Pnl_Progress: TPanel;
          Label9: TLabel;
          PgBar: TProgressBar;
          Panel5: TPanel;
          Label5: TLabel;
          Label7: TLabel;
          Label8: TLabel;
          dblcbx_Pycd: TDBLookupComboBox;
          dblcbx_Hospi_Cls: TDBLookupComboBox;
          dtp_Pydt: TDateTimePicker;
          stgd_List: TStringGrid;
          lb_List: TListBox;
          bbt_Cancel: TBitBtn;
          bbt_Save: TBitBtn;
          CDSet1: TADOQuery;
          CDSet1ID: TStringField;
          CDSet1PYMT_HUND: TFloatField;
          CDSet1PYMT_BON: TFloatField;
          CDSet1DUTY_ALW: TFloatField;
          CDSet1JOB_ALW: TFloatField;
          CDSet1TRT_ALW: TFloatField;
          CDSet1PRTRT_ALW: TFloatField;
          CDSet1TECH_ALW: TFloatField;
          CDSet1MNTR_ALW: TFloatField;
          CDSet1SPEC_ALW: TFloatField;
          CDSet1AUDT_ALW: TFloatField;
          CDSet1SEC_ALW: TFloatField;
          CDSet1LDR_ALW: TFloatField;
          CDSet1FXMN_ALW: TFloatField;
          CDSet1LTERM_ALW: TFloatField;
          CDSet1LVSPRT_ALW: TFloatField;
          CDSet1MEAL_SPRT_M: TFloatField;
          CDSet1TRAF_SPRT_M: TFloatField;
          CDSet1FAMLY_ALW: TFloatField;
          CDSet1DNGR_ALW: TFloatField;
          CDSet1DWOO_ALW: TFloatField;
          CDSet1OTH1_ALW: TFloatField;
          CDSet1OTH2_ALW: TFloatField;
          CDSet1OTH3_ALW: TFloatField;
          CDSet1OTHER_PY1: TFloatField;
          CDSet1OTHER_PY2: TFloatField;
          CDSet1TEEN_FEE: TFloatField;
          CDSet1UNIV_SPRT: TFloatField;
          CDSet1PRMT_ALW: TFloatField;
          CDSet1HOLI_ALW: TFloatField;
          CDSet1OT_ALW: TFloatField;
          CDSet1NGT_ALW: TFloatField;
          CDSet1NNGT_ALW: TFloatField;
          CDSet1PTM_PTMPY: TFloatField;
          CDSet1PTM_OTPY: TFloatField;
          CDSet1BNS: TFloatField;
          CDSet1SPC_BNS: TFloatField;
          CDSet1PTRAIN_MN: TFloatField;
          CDSet1ATT_ALW: TFloatField;
          CDSet1INCNTIV: TFloatField;
          CDSet1NOREST_ALW: TFloatField;
          CDSet1PY_GATAX: TFloatField;
          CDSet1PY_TAX_D: TFloatField;
          CDSet1PY_FUND_MN: TFloatField;
          CDSet1PY_GATAX_C: TFloatField;
          CDSet1PY_RES_TAX: TFloatField;
          CDSet1BNS_GATAX: TFloatField;
          CDSet1BNS_TAX_D: TFloatField;
          CDSet1BNS_FUND_MN: TFloatField;
          CDSet1BNS_GATAX_C: TFloatField;
          CDSet1BNS_RES_TAX: TFloatField;
          CDSet1JAEH_SVG: TFloatField;
          CDSet1WKER_SVG: TFloatField;
          CDSet1RURAL_TAX: TFloatField;
          CDSet1EXEMPT: TFloatField;
          CDSet1TEACH_MN: TFloatField;
          CDSet1TEACH_LND: TFloatField;
          CDSet1NPEN_MONY: TFloatField;
          CDSet1VILBNK_RPY: TFloatField;
          CDSet1UNFEE_DED: TFloatField;
          CDSet1DON_DED: TFloatField;
          CDSet1LFUND_DED: TFloatField;
          CDSet1ASCN_DED: TFloatField;
          CDSet1HAMSU_DED: TFloatField;
          CDSet1PARKI_DED: TFloatField;
          CDSet1BNKLN_DED: TFloatField;
          CDSet1DONAT_MONY: TFloatField;
          CDSet1OTH_TENNIS: TFloatField;
          CDSet1OTH_DR: TFloatField;
          CDSet1OTH_INLAB: TFloatField;
          CDSet1OTH_D_MN1: TFloatField;
          CDSet1OTH_D_MN2: TFloatField;
          CDSet1DEPOSIT: TFloatField;
          CDSet1BOOK_MAGA: TFloatField;
          CDSet1EMP_INS: TFloatField;
          CDSet1INDI_INS: TFloatField;
          CDSet1D_MONY_SUM: TFloatField;
          CDSet1PY_T_SUM: TFloatField;
          CDSet1NETINCOM: TFloatField;
          CDSet1CREDIT_FS: TFloatField;
          CDSet1ONWTCH_MN: TFloatField;
          CDSet1TVAC_BON: TFloatField;
          CDSet1RSRCH_ALW: TFloatField;
          CDSet1NT_TEACH_S: TFloatField;
          CDSet1FX_EDU_S: TFloatField;
          CDSet1TEXT_RSRCH: TFloatField;
          CDSet1PROF_RSRCH: TFloatField;
          CDSet1PROF_DENBN: TFloatField;
          CDSet1TVAC_WKALW: TFloatField;
          CDSet1SP_C_ALW: TFloatField;
          CDSet1SP_P_ALW: TFloatField;
          CDSet1SP_E_ALW: TFloatField;
          CDSet1NORMAL_SAL: TFloatField;
          CDSet1NM: TStringField;
          Memo1: TMemo;
          StatusBar1: TStatusBar;
          CDSet1COO_TRT_ALW: TFloatField;
          ListBox1: TListBox;
          ListBox2: TListBox;
    gbx_mosalt: TGroupBox;
    cbx_Change_Careins: TCheckBox;
    cbx_Change_Npen: TCheckBox;
    cbx_Change_Emp: TCheckBox;
    cbx_Credit: TCheckBox;
    GroupBox1: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    Label85: TLabel;
    ed_Money: TEdit;
    bbt_Id_Insert: TBitBtn;
    bbt_Delete_Id: TBitBtn;
    ed_ID: TEdit;
    bbt_Delete_All: TBitBtn;
    cb_Item: TColumnComboBox;
    CDSet1OTH5_ALW: TBCDField;
    CDSet1STVAC_BON: TBCDField;
    RzPanel3: TRzPanel;
    rg_File: TRzRadioGroup;
    RzPanel1: TRzPanel;
    rg_JobType: TRzRadioGroup;
    CDSet1SDAY_ALW: TBCDField;
    bbt_Exit: TBitBtn;
    CDSet1OTHER_PY3: TBCDField;
    CDSet1SPARE_1: TBCDField;
    CDSet1SPARE_2: TBCDField;
    CDSet1BNS_ALW: TBCDField;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_ExitClick(Sender: TObject);
          procedure bbt_Id_InsertClick(Sender: TObject);
          procedure cb_ItemChange(Sender: TObject);
          procedure bbt_Delete_IdClick(Sender: TObject);
          procedure ed_IDExit(Sender: TObject);
          procedure ed_IDKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure rg_File1Click(Sender: TObject);
          procedure bbt_SaveClick(Sender: TObject);
          procedure bbt_CancelClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure FormCreate(Sender: TObject);
          procedure ed_MoneyKeyPress(Sender: TObject; var Key: Char);
          procedure ed_MoneyExit(Sender: TObject);
          procedure bbt_Delete_AllClick(Sender: TObject);
          procedure stgd_ListSelectCell(Sender: TObject; ACol, ARow: Integer;
               var CanSelect: Boolean);
          procedure stgd_ListKeyPress(Sender: TObject; var Key: Char);
          procedure FormKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
     private
          f_Value1: Real;
          ITEM_LIST: TStringList;
          ITEM_MONEY: TStringList;
          procedure prQueryRet2;
          function fn_SameId_Check(Id: string): Boolean;
          { Private declarations }
     public
          { Public declarations }
     end;

var
     GB2310S: TGB2310S;

implementation
uses mUtils, GBDMT, GASPLHT, gb_p_ja_03, gbs_p_ja_03; //gb_p_03, gbs_p_03;

{$R *.DFM}

procedure TGB2310S.FormCreate(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_Pydt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldValues['SYS_DATE']);
     GBDMS.CDSet_Sysdate.Active := False;

     dblcbx_Pycd.KeyValue := '1';
     dblcbx_Hospi_Cls.KeyValue := '1';
     cb_Item.ItemIndex := 0;
end;

procedure TGB2310S.FormShow(Sender: TObject);
var i: Integer;
begin
     stgd_List.Cells[0, 0] := '개인번호';
     stgd_List.Cells[1, 0] := '성명';
     stgd_List.Cells[2, 0] := '변경전';
     stgd_List.Cells[3, 0] := '변경후';

     cb_Item.ComboItems.Clear;
     for i := 0 to ListBox1.Items.Count - 1 do
     begin
          with cb_Item.ComboItems.Add do
          begin
               Strings.Add(Trim(ListBox1.Items.Strings[i]));
               Strings.Add(Trim(ListBox2.Items.Strings[i]));
          end;
     end;
     cb_Item.ItemIndex := 0;


     if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
     if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
end;

procedure TGB2310S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB2310S := nil;
     Action := caFree;
end;

procedure TGB2310S.bbt_ExitClick(Sender: TObject);
begin
     // 폼을 닫는다.
     GB2310S.Close;
end;

procedure TGB2310S.bbt_Id_InsertClick(Sender: TObject);
begin
     if Length(Trim(ed_ID.Text)) <> 7 then
     begin
          ShowMessage('개인번호를 입력하세요 !');
          ed_ID.SetFocus;
          Exit;
     end;

     if fn_SameId_Check(ed_ID.Text) then
          Exit;

     prQueryRet2;
end;

procedure TGB2310S.prQueryRet2;
var
     i, n_Row: Integer;
     sDate: string;
     s_Year: string;
begin
     if Length(Trim(ed_ID.Text)) <> 7 then
     begin
          ShowMessage('개인번호를 입력하세요 !');
          ed_ID.SetFocus;
          Exit;
     end;

     try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료 조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;
          sDate := DateToStr2(dtp_Pydt.Date);
          if rg_File.ItemIndex = 0 then
          begin
               with CDSet1 do
               begin
                    try
                         Memo1.Text := '';
                         Sql.Clear;
                         Sql.Add('      SELECT PY_DT,PY_CD,HOSPI_CLS,NM,EDIT_ID,ID,   ');
                         Sql.Add('             /*본봉100%*/              PYMT_HUND,   ');
                         Sql.Add('             /*본봉*/                  PYMT_BON,    ');
                         Sql.Add('             /*직책수당*/              DUTY_ALW,    ');
                         Sql.Add('             /*직무수당*/              JOB_ALW,     ');
                         Sql.Add('             /*진료수당*/              TRT_ALW,     ');
                         Sql.Add('             /*지정진료수당*/          PRTRT_ALW,   ');
                         Sql.Add('             /*기술수당*/              TECH_ALW,    ');
                         Sql.Add('             /*출납수당*/              MNTR_ALW,    ');
                         Sql.Add('             /*별정수당*/              SPEC_ALW,    ');
                         Sql.Add('             /*감사수당*/              AUDT_ALW,    ');
                         Sql.Add('             /*비서수당*/              SEC_ALW,     ');
                         Sql.Add('             /*반장수당*/              LDR_ALW,     ');
                         Sql.Add('             /*정액수당*/              FXMN_ALW,    ');
                         Sql.Add('             /*장기근속수당*/          LTERM_ALW,   ');
                         Sql.Add('             /*가계보조수당*/          LVSPRT_ALW,  ');
                         Sql.Add('             /*급식보조비*/            MEAL_SPRT_M, ');
                         Sql.Add('             /*교통보조비*/            TRAF_SPRT_M, ');
                         Sql.Add('             /*가족수당*/              FAMLY_ALW,   ');
                         Sql.Add('             /*위험수당*/              DNGR_ALW,    ');
                         Sql.Add('             /*대우수당*/              DWOO_ALW,    ');
                         Sql.Add('             /*기타수당1*/             OTH1_ALW,    ');
                         Sql.Add('             /*기타수당2*/             OTH2_ALW,    ');
                         Sql.Add('             /*기타수당3*/             OTH3_ALW,    ');
                         Sql.Add('             /*장애인진료수당*/        OTH5_ALW,    ');
                         Sql.Add('             /*상여수당*/              BNS_ALW,     ');
                         Sql.Add('             /*장애인의날행사수당*/    SDAY_ALW,    ');
                         Sql.Add('             /*기타지급1*/             OTHER_PY1,   ');
                         Sql.Add('             /*기타지급2*/             OTHER_PY2,   ');
                         Sql.Add('             /*기타지급2*/             OTHER_PY3,   ');
                         Sql.Add('             /*중고학자금*/            TEEN_FEE,    ');
                         Sql.Add('             /*대학학비보조*/          UNIV_SPRT,   ');
                         Sql.Add('             /*업무보조비*/            PRMT_ALW,    ');
                         Sql.Add('             /*휴일근무수당*/          HOLI_ALW,    ');
                         Sql.Add('             /*시간외수당*/            OT_ALW,      ');
                         Sql.Add('             /*야간근무수당*/          NGT_ALW,     ');
                         Sql.Add('             /*통상야근수당*/          NNGT_ALW,    ');
                         Sql.Add('             /*시간제시간급*/          PTM_PTMPY,   ');
                         Sql.Add('             /*시간제ＯＴ수당*/        PTM_OTPY,    ');
                         Sql.Add('             /*상여금*/                BNS,         ');
                         Sql.Add('             /*특별상여금*/            SPC_BNS,     ');
                         Sql.Add('             /*체력단련비*/            PTRAIN_MN,   ');
                         Sql.Add('             /*정근수당*/              ATT_ALW,     ');
                         Sql.Add('             /*성과급*/                INCNTIV,     ');
                         Sql.Add('             /*연월차수당*/            NOREST_ALW,  ');
                         Sql.Add('             /*급여갑근세*/            PY_GATAX,    ');
                         Sql.Add('             /*급여세액공제*/          PY_TAX_D,    ');
                         Sql.Add('             /*급여기금출연금*/        PY_FUND_MN,  ');
                         Sql.Add('             /*갑근세징수액*/          PY_GATAX_C,  ');
                         Sql.Add('             /*급여주민세*/            PY_RES_TAX,  ');
                         Sql.Add('             /*상여갑근세*/            BNS_GATAX,   ');
                         Sql.Add('             /*상여세액공제*/          BNS_TAX_D,   ');
                         Sql.Add('             /*상여기금출연*/          BNS_FUND_MN, ');
                         Sql.Add('             /*상여갑근세징수*/        BNS_GATAX_C, ');
                         Sql.Add('             /*상여주민세*/            BNS_RES_TAX, ');
                         Sql.Add('             /*재형저축*/              JAEH_SVG,    ');
                         Sql.Add('             /*근로자장기저축*/        WKER_SVG,    ');
                         Sql.Add('             /*농어촌특별세*/          RURAL_TAX,   ');
                         Sql.Add('             /*비과세*/                EXEMPT,      ');
                         Sql.Add('             /*교원공제금*/            TEACH_MN,    ');
                         Sql.Add('             /*교원공제대출*/          TEACH_LND,   ');
                         Sql.Add('             /*국민연금*/              NPEN_MONY,   ');
                         Sql.Add('             /*의료보험료*/            SPARE_1,     ');
                         Sql.Add('             /*의료보험료*/            SPARE_2,     ');
                         Sql.Add('             /*마을금고상환*/          VILBNK_RPY,  ');
                         Sql.Add('             /*노조회비*/              UNFEE_DED,   ');
                         Sql.Add('             /*기숙사비*/              DON_DED,     ');
                         Sql.Add('             /*장기발전기금*/          LFUND_DED,   ');
                         Sql.Add('             /*간호협회비*/            ASCN_DED,    ');
                         Sql.Add('             /*함수회비*/              HAMSU_DED,   ');
                         Sql.Add('             /*주차요금*/              PARKI_DED,   ');
                         Sql.Add('             /*은행대출상환*/          BNKLN_DED,   ');
                         Sql.Add('             /*기부금*/                DONAT_MONY,  ');
                         Sql.Add('             /*기타테니스*/            OTH_TENNIS,  ');
                         Sql.Add('             /*기타의국*/              OTH_DR,      ');
                         Sql.Add('             /*기타내과임상*/          OTH_INLAB,   ');
                         Sql.Add('             /*기타공제금액1*/         OTH_D_MN1,   ');
                         Sql.Add('             /*기타공제금액2*/         OTH_D_MN2,   ');
                         Sql.Add('             /*정산예치금*/            DEPOSIT,     ');
                         Sql.Add('             /*도서잡지대*/            BOOK_MAGA,   ');
                         Sql.Add('             /*고용보험*/              EMP_INS,     ');
                         Sql.Add('             /*산재보험*/              INDI_INS,    ');
                         Sql.Add('             /*공제액계*/              D_MONY_SUM,  ');
                         Sql.Add('             /*급여총액*/              PY_T_SUM,    ');
                         Sql.Add('             /*실수령액*/              NETINCOM,    ');
                         Sql.Add('             /*채권가압류*/            CREDIT_FS,   ');
                         Sql.Add('             /*당직비*/                ONWTCH_MN,   ');
                         Sql.Add('             /*명절휴가비*/            TVAC_BON,    ');
                         Sql.Add('             /*여름휴가비*/            STVAC_BON,   ');
                         Sql.Add('             /*연구보조비*/            RSRCH_ALW,   ');
                         Sql.Add('             /*국고교원보조*/          NT_TEACH_S,  ');
                         Sql.Add('             /*정액교육지원비*/        FX_EDU_S,    ');
                         Sql.Add('             /*교재연구비*/            TEXT_RSRCH,  ');
                         Sql.Add('             /*교수직연구비*/          PROF_RSRCH,  ');
                         Sql.Add('             /*교수직치과성과급*/      PROF_DENBN,  ');
                         Sql.Add('             /*명절근무수당*/          TVAC_WKALW,  ');
                         Sql.Add('             /*별정직책수당*/          SP_C_ALW,    ');
                         Sql.Add('             /*별정업무보조수당*/      SP_P_ALW,    ');
                         Sql.Add('             /*별정전문직수당*/        SP_E_ALW,    ');
                         Sql.Add('             /*통상임금*/              NORMAL_SAL,  ');
                         Sql.Add('             /*명절근무수당*/          ISNULL(COO_TRT_ALW,0) COO_TRT_ALW,  ');
                         Sql.Add('             EDIT_ID     FROM GBMOSALT              ');
                         Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
                         Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                         Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');

                         if rg_JobType.ItemIndex = 0 then
                            Sql.Add('     AND JOBTYPE1_CD in (''1'',''2'') ')
                         else
                            Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_JobType.ItemIndex + 1)) + '''  ');
                         Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)  ');
                         Memo1.Text := Sql.Text;
                         Open;
                    finally
                    end;
               end;
          end
          else
               if rg_File.ItemIndex = 1 then //소급
          begin
               with CDSet1 do
               begin
                    try
                         Memo1.Text := '';
                         Sql.Clear;
                         Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,NM,EDIT_ID,ID, ');
                         Sql.Add('             /*본봉100%*/              PYMT_HUND,   ');
                         Sql.Add('             /*본봉*/                  PYMT_BON,    ');
                         Sql.Add('             /*직책수당*/              DUTY_ALW,    ');
                         Sql.Add('             /*직무수당*/              JOB_ALW,     ');
                         Sql.Add('             /*진료수당*/              TRT_ALW,     ');
                         Sql.Add('             /*지정진료수당*/          PRTRT_ALW,   ');
                         Sql.Add('             /*기술수당*/              TECH_ALW,    ');
                         Sql.Add('             /*출납수당*/              MNTR_ALW,    ');
                         Sql.Add('             /*별정수당*/              SPEC_ALW,    ');
                         Sql.Add('             /*감사수당*/              AUDT_ALW,    ');
                         Sql.Add('             /*비서수당*/              SEC_ALW,     ');
                         Sql.Add('             /*반장수당*/              LDR_ALW,     ');
                         Sql.Add('             /*정액수당*/              FXMN_ALW,    ');
                         Sql.Add('             /*장기근속수당*/          LTERM_ALW,   ');
                         Sql.Add('             /*가계보조수당*/          LVSPRT_ALW,  ');
                         Sql.Add('             /*급식보조비*/            MEAL_SPRT_M, ');
                         Sql.Add('             /*교통보조비*/            TRAF_SPRT_M, ');
                         Sql.Add('             /*가족수당*/              FAMLY_ALW,   ');
                         Sql.Add('             /*위험수당*/              DNGR_ALW,    ');
                         Sql.Add('             /*대우수당*/              DWOO_ALW,    ');
                         Sql.Add('             /*기타수당1*/             OTH1_ALW,    ');
                         Sql.Add('             /*기타수당2*/             OTH2_ALW,    ');
                         Sql.Add('             /*기타수당3*/             OTH3_ALW,    ');
                         Sql.Add('             /*장애인진료수당*/        OTH5_ALW,    ');
                         Sql.Add('             /*장애인진료수당*/        BNS_ALW,     ');
                         Sql.Add('             /*장애인진료수당*/        SDAY_ALW,    ');
                         Sql.Add('             /*기타지급1*/             OTHER_PY1,   ');
                         Sql.Add('             /*기타지급2*/             OTHER_PY2,   ');
                         Sql.Add('             /*기타지급2*/             OTHER_PY3,   ');                         
                         Sql.Add('             /*중고학자금*/            TEEN_FEE,    ');
                         Sql.Add('             /*대학학비보조*/          UNIV_SPRT,   ');
                         Sql.Add('             /*업무보조비*/            PRMT_ALW,    ');
                         Sql.Add('             /*휴일근무수당*/          HOLI_ALW,    ');
                         Sql.Add('             /*시간외수당*/            OT_ALW,      ');
                         Sql.Add('             /*야간근무수당*/          NGT_ALW,     ');
                         Sql.Add('             /*통상야근수당*/          NNGT_ALW,    ');
                         Sql.Add('             /*시간제시간급*/          PTM_PTMPY,   ');
                         Sql.Add('             /*시간제ＯＴ수당*/        PTM_OTPY,    ');
                         Sql.Add('             /*상여금*/                BNS,         ');
                         Sql.Add('             /*특별상여금*/            SPC_BNS,     ');
                         Sql.Add('             /*체력단련비*/            PTRAIN_MN,   ');
                         Sql.Add('             /*정근수당*/              ATT_ALW,     ');
                         Sql.Add('             /*성과급*/                INCNTIV,     ');
                         Sql.Add('             /*연월차수당*/            NOREST_ALW,  ');
                         Sql.Add('             /*급여갑근세*/            PY_GATAX,    ');
                         Sql.Add('             /*급여세액공제*/          PY_TAX_D,    ');
                         Sql.Add('             /*급여기금출연금*/        PY_FUND_MN,  ');
                         Sql.Add('             /*갑근세징수액*/          PY_GATAX_C,  ');
                         Sql.Add('             /*급여주민세*/            PY_RES_TAX,  ');
                         Sql.Add('             /*상여갑근세*/            BNS_GATAX,   ');
                         Sql.Add('             /*상여세액공제*/          BNS_TAX_D,   ');
                         Sql.Add('             /*상여기금출연*/          BNS_FUND_MN, ');
                         Sql.Add('             /*상여갑근세징수*/        BNS_GATAX_C, ');
                         Sql.Add('             /*상여주민세*/            BNS_RES_TAX, ');
                         Sql.Add('             /*재형저축*/              JAEH_SVG,    ');
                         Sql.Add('             /*근로자장기저축*/        WKER_SVG,    ');
                         Sql.Add('             /*농어촌특별세*/          RURAL_TAX,   ');
                         Sql.Add('             /*비과세*/                EXEMPT,      ');
                         Sql.Add('             /*교원공제금*/            TEACH_MN,    ');
                         Sql.Add('             /*교원공제대출*/          TEACH_LND,   ');
                         Sql.Add('             /*국민연금*/              NPEN_MONY,   ');
                         Sql.Add('             /*의료보험료*/            SPARE_2,     ');
                         Sql.Add('             /*의료보험료*/            SPARE_1,     ');
                         Sql.Add('             /*마을금고상환*/          VILBNK_RPY,  ');
                         Sql.Add('             /*노조회비*/              UNFEE_DED,   ');
                         Sql.Add('             /*기숙사비*/              DON_DED,     ');
                         Sql.Add('             /*장기발전기금*/          LFUND_DED,   ');
                         Sql.Add('             /*간호협회비*/            ASCN_DED,    ');
                         Sql.Add('             /*함수회비*/              HAMSU_DED,   ');
                         Sql.Add('             /*주차요금*/              PARKI_DED,   ');
                         Sql.Add('             /*은행대출상환*/          BNKLN_DED,   ');
                         Sql.Add('             /*기부금*/                DONAT_MONY,  ');
                         Sql.Add('             /*기타테니스*/            OTH_TENNIS,  ');
                         Sql.Add('             /*기타의국*/              OTH_DR,      ');
                         Sql.Add('             /*기타내과임상*/          OTH_INLAB,   ');
                         Sql.Add('             /*기타공제금액1*/         OTH_D_MN1,   ');
                         Sql.Add('             /*기타공제금액2*/         OTH_D_MN2,   ');
                         Sql.Add('             /*정산예치금*/            DEPOSIT,     ');
                         Sql.Add('             /*도서잡지대*/            BOOK_MAGA,   ');
                         Sql.Add('             /*고용보험*/              EMP_INS,     ');
                         Sql.Add('             /*산재보험*/              INDI_INS,    ');
                         Sql.Add('             /*공제액계*/              D_MONY_SUM,  ');
                         Sql.Add('             /*급여총액*/              PY_T_SUM,    ');
                         Sql.Add('             /*실수령액*/              NETINCOM,    ');
                         Sql.Add('             /*채권가압류*/            CREDIT_FS,   ');
                         Sql.Add('             /*당직비*/                ONWTCH_MN,   ');
                         Sql.Add('             /*명절휴가비*/            TVAC_BON,    ');
                         Sql.Add('             /*여름휴가비*/            STVAC_BON,   ');
                         Sql.Add('             /*연구보조비*/            RSRCH_ALW,   ');
                         Sql.Add('             /*국고교원보조*/          NT_TEACH_S,  ');
                         Sql.Add('             /*정액교육지원비*/        FX_EDU_S,    ');
                         Sql.Add('             /*교재연구비*/            TEXT_RSRCH,  ');
                         Sql.Add('             /*교수직연구비*/          PROF_RSRCH,  ');
                         Sql.Add('             /*교수직치과성과급*/      PROF_DENBN,  ');
                         Sql.Add('             /*명절근무수당*/          TVAC_WKALW,  ');
                         Sql.Add('             /*별정직책수당*/          SP_C_ALW,    ');
                         Sql.Add('             /*별정업무보조수당*/      SP_P_ALW,    ');
                         Sql.Add('             /*별정전문직수당*/        SP_E_ALW,    ');
                         Sql.Add('             /*통상임금*/              NORMAL_SAL,  ');
                         Sql.Add('             /*명절근무수당*/          ISNULL(COO_TRT_ALW,0) COO_TRT_ALW,  ');
                         Sql.Add('             EDIT_ID     FROM GBSASOCT              ');
                         Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
                         Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                         Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''  ');
                         
                         if rg_JobType.ItemIndex = 0 then
                            Sql.Add('     AND JOBTYPE1_CD in (''1'',''2'') ')
                         else
                            Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_JobType.ItemIndex + 1)) + '''  ');
                         Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', ID)  ');
                         Memo1.Text := Sql.Text;
                         Open;
                    finally
                    end;
               end;
          end
          else
          begin
               s_Year := copy(sDate, 1, 4);
               //#+----------------------------------------------------------------------------+
               //#|      RPC Name        : gba_sel_GBYSALTT2300                                |
               //#|      Description     : 년별급여집계테이블을 조회한다.                      |
               //#|      AUTHOR          : 김대현                                              |
               //#|      Relational Table: GBYSALTT                                            |
               //#+----------------------------------------------------------------------------+
               with CDSet1 do
               begin
                    try
                         Memo1.Text := '';
                         Sql.Clear;
                         Sql.Add('  SELECT     /*급여년도*/            A.PY_YR           PY_YR,         ');
                         Sql.Add('             /*개인번호*/            A.ID              ID,            ');
                         Sql.Add('             /*성명*/                B.NM              NM,            ');
                         Sql.Add('             /*본봉100%*/            A.PYMT_HUND       PYMT_HUND,     ');
                         Sql.Add('             /*본봉*/                A.PYMT_BON        PYMT_BON,      ');
                         Sql.Add('             /*직책수당*/            A.DUTY_ALW        DUTY_ALW,      ');
                         Sql.Add('             /*직책수당*/            A.SDAY_ALW        SDAY_ALW,      ');
                         Sql.Add('             /*직무수당*/            A.JOB_ALW         JOB_ALW,       ');
                         Sql.Add('             /*진료수당*/            A.TRT_ALW         TRT_ALW,       ');
                         Sql.Add('             /*지정진료수당*/        A.PRTRT_ALW       PRTRT_ALW,     ');
                         Sql.Add('             /*기술수당*/            A.TECH_ALW        TECH_ALW,      ');
                         Sql.Add('             /*출납수당*/            A.MNTR_ALW        MNTR_ALW,      ');
                         Sql.Add('             /*별정수당*/            A.SPEC_ALW        SPEC_ALW,      ');
                         Sql.Add('             /*감사수당*/            A.AUDT_ALW        AUDT_ALW,      ');
                         Sql.Add('             /*비서수당*/            A.SEC_ALW         SEC_ALW,       ');
                         Sql.Add('             /*반장수당*/            A.LDR_ALW         LDR_ALW,       ');
                         Sql.Add('             /*정액수당*/            A.FXMN_ALW        FXMN_ALW,      ');
                         Sql.Add('             /*장기근속수당*/        A.LTERM_ALW       LTERM_ALW,     ');
                         Sql.Add('             /*가계보조수당*/        A.LVSPRT_ALW      LVSPRT_ALW,    ');
                         Sql.Add('             /*급식보조비*/          A.MEAL_SPRT_M     MEAL_SPRT_M,   ');
                         Sql.Add('             /*교통보조비*/          A.TRAF_SPRT_M     TRAF_SPRT_M,   ');
                         Sql.Add('             /*가족수당*/            A.FAMLY_ALW       FAMLY_ALW,     ');
                         Sql.Add('             /*위험수당*/            A.DNGR_ALW        DNGR_ALW,      ');
                         Sql.Add('             /*대우수당*/            A.DWOO_ALW        DWOO_ALW,      ');
                         Sql.Add('             /*기타수당1*/           A.OTH1_ALW        OTH1_ALW,      ');
                         Sql.Add('             /*기타수당2*/           A.OTH2_ALW        OTH2_ALW,      ');
                         Sql.Add('             /*기타수당3*/           A.OTH3_ALW        OTH3_ALW,      ');
                         Sql.Add('             /*장애인진료*/          A.OTH5_ALW        OTH5_ALW,      ');
                         Sql.Add('             /*장애인진료*/          A.BNS_ALW         BNS_ALW,       ');
                         Sql.Add('             /*기타지급1*/           A.OTHER_PY1       OTHER_PY1,     ');
                         Sql.Add('             /*기타지급2*/           A.OTHER_PY2       OTHER_PY2,     ');
                         Sql.Add('             /*기타지급2*/           A.OTHER_PY3       OTHER_PY3,     ');
                         Sql.Add('             /*중고학자금*/          A.TEEN_FEE        TEEN_FEE,      ');
                         Sql.Add('             /*대학학비보조*/        A.UNIV_SPRT       UNIV_SPRT,     ');
                         Sql.Add('             /*업무보조비*/          A.PRMT_ALW        PRMT_ALW,      ');
                         Sql.Add('             /*휴일근무수당*/        A.HOLI_ALW        HOLI_ALW,      ');
                         Sql.Add('             /*시간외수당*/          A.OT_ALW          OT_ALW,        ');
                         Sql.Add('             /*야간근무수당*/        A.NGT_ALW         NGT_ALW,       ');
                         Sql.Add('             /*통상야근수당*/        A.NNGT_ALW        NNGT_ALW,      ');
                         Sql.Add('             /*시간제시간급*/        A.PTM_PTMPY       PTM_PTMPY,     ');
                         Sql.Add('             /*시간제ＯＴ수당*/      A.PTM_OTPY        PTM_OTPY,      ');
                         Sql.Add('             /*상여금*/              A.BNS             BNS,           ');
                         Sql.Add('             /*특별상여금*/          A.SPC_BNS         SPC_BNS,       ');
                         Sql.Add('             /*체력단련비*/          A.PTRAIN_MN       PTRAIN_MN,     ');
                         Sql.Add('             /*정근수당*/            A.ATT_ALW         ATT_ALW,       ');
                         Sql.Add('             /*성과급*/              A.INCNTIV         INCNTIV,       ');
                         Sql.Add('             /*연월차수당*/          A.NOREST_ALW      NOREST_ALW,    ');
                         Sql.Add('             /*급여갑근세*/          A.PY_GATAX        PY_GATAX,      ');
                         Sql.Add('             /*급여세액공제*/        A.PY_TAX_D        PY_TAX_D,      ');
                         Sql.Add('             /*급여기금출연금*/      A.PY_FUND_MN      PY_FUND_MN,    ');
                         Sql.Add('             /*갑근세징수액*/        A.PY_GATAX_C      PY_GATAX_C,    ');
                         Sql.Add('             /*급여주민세*/          A.PY_RES_TAX      PY_RES_TAX,    ');
                         Sql.Add('             /*상여갑근세*/          A.BNS_GATAX       BNS_GATAX,     ');
                         Sql.Add('             /*상여세액공제*/        A.BNS_TAX_D       BNS_TAX_D,     ');
                         Sql.Add('             /*상여기금출연*/        A.BNS_FUND_MN     BNS_FUND_MN,   ');
                         Sql.Add('             /*상여갑근세징수*/      A.BNS_GATAX_C     BNS_GATAX_C,   ');
                         Sql.Add('             /*상여주민세*/          A.BNS_RES_TAX     BNS_RES_TAX,   ');
                         Sql.Add('             /*재형저축*/            A.JAEH_SVG        JAEH_SVG,      ');
                         Sql.Add('             /*근로자장기저축*/      A.WKER_SVG        WKER_SVG,      ');
                         Sql.Add('             /*농어촌특별세*/        A.RURAL_TAX       RURAL_TAX,     ');
                         Sql.Add('             /*비과세*/              A.EXEMPT          EXEMPT,        ');
                         Sql.Add('             /*교원공제금*/          A.TEACH_MN        TEACH_MN,      ');
                         Sql.Add('             /*교원공제대출*/        A.TEACH_LND       TEACH_LND,     ');
                         Sql.Add('             /*국민연금*/            A.NPEN_MONY       NPEN_MONY,     ');
                         Sql.Add('             /*의료보험료*/          A.SPARE_2         SPARE_2,       ');
                         Sql.Add('             /*의료보험료*/          A.SPARE_1         SPARE_1,       ');
                         Sql.Add('             /*마을금고상환*/        A.VILBNK_RPY      VILBNK_RPY,    ');
                         Sql.Add('             /*노조회비*/            A.UNFEE_DED       UNFEE_DED,     ');
                         Sql.Add('             /*기숙사비*/            A.DON_DED         DON_DED,       ');
                         Sql.Add('             /*장기발전기금*/        A.LFUND_DED       LFUND_DED,     ');
                         Sql.Add('             /*간호협회비*/          A.ASCN_DED        ASCN_DED,      ');
                         Sql.Add('             /*함수회비*/            A.HAMSU_DED       HAMSU_DED,     ');
                         Sql.Add('             /*주차요금*/            A.PARKI_DED       PARKI_DED,     ');
                         Sql.Add('             /*은행대출상환*/        A.BNKLN_DED       BNKLN_DED,     ');
                         Sql.Add('             /*기부금*/              A.DONAT_MONY      DONAT_MONY,    ');
                         Sql.Add('             /*기타테니스*/          A.OTH_TENNIS      OTH_TENNIS,    ');
                         Sql.Add('             /*기타의국*/            A.OTH_DR          OTH_DR,        ');
                         Sql.Add('             /*기타내과임상*/        A.OTH_INLAB       OTH_INLAB,     ');
                         Sql.Add('             /*기타공제1*/           A.OTH_D_MN1       OTH_D_MN1,     ');
                         Sql.Add('             /*기타공제2*/           A.OTH_D_MN2       OTH_D_MN2,     ');
                         Sql.Add('             /*정산예치금*/          A.DEPOSIT         DEPOSIT,       ');
                         Sql.Add('             /*도서잡지대*/          A.BOOK_MAGA       BOOK_MAGA,     ');
                         Sql.Add('             /*고용보험*/            A.EMP_INS         EMP_INS,       ');
                         Sql.Add('             /*산재보험*/            A.INDI_INS        INDI_INS,      ');
                         Sql.Add('             /*공제액계*/            A.D_MONY_SUM      D_MONY_SUM,    ');
                         Sql.Add('             /*급여총액*/            A.PY_T_SUM        PY_T_SUM,      ');
                         Sql.Add('             /*실수령액*/            A.NETINCOM        NETINCOM,      ');
                         Sql.Add('             /*채권가압류*/          A.CREDIT_FS       CREDIT_FS,     ');
                         Sql.Add('             /*당직비*/              A.ONWTCH_MN       ONWTCH_MN,     ');
                         Sql.Add('             /*명절휴가비*/          A.TVAC_BON        TVAC_BON,      ');
                         Sql.Add('             /*여름휴가비*/          A.STVAC_BON       STVAC_BON,     ');
                         Sql.Add('             /*연구보조비*/          A.RSRCH_ALW       RSRCH_ALW,     ');
                         Sql.Add('             /*국고교원보조*/        A.NT_TEACH_S      NT_TEACH_S,    ');
                         Sql.Add('             /*정액교육지원비*/      A.FX_EDU_S        FX_EDU_S,      ');
                         Sql.Add('             /*교재연구비*/          A.TEXT_RSRCH      TEXT_RSRCH,    ');
                         Sql.Add('             /*교수직연구비*/        A.PROF_RSRCH      PROF_RSRCH,    ');
                         Sql.Add('             /*교수직치과성과급*/    A.PROF_DENBN      PROF_DENBN,    ');
                         Sql.Add('             /*명절근무수당*/        A.TVAC_WKALW      TVAC_WKALW,    ');
                         Sql.Add('             /*별정직책수당*/        A.SP_C_ALW        SP_C_ALW,      ');
                         Sql.Add('             /*별정업무보조수당*/    A.SP_P_ALW        SP_P_ALW,      ');
                         Sql.Add('             /*별정전문직수당*/      A.SP_E_ALW        SP_E_ALW,      ');
                         Sql.Add('             /*통상임금*/            A.NORMAL_SAL      NORMAL_SAL,    ');
                         Sql.Add('             /*명절근무수당*/        ISNULL(A.COO_TRT_ALW,0) COO_TRT_ALW,  ');
                         Sql.Add('             /*수정(작성)일*/        A.EDIT_DT         EDIT_DT,       ');
                         Sql.Add('                                     A.EDIT_ID         EDIT_ID        ');
                         Sql.Add('   FROM GBYSALTT A, GBSALBCT B                                        ');
                         Sql.Add('   WHERE A.PY_YR   = ' + '''' + Trim(s_Year) + '''   ');
                         if Trim(ed_ID.Text) <> '' then
                              Sql.Add('     AND A.ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', A.ID )  ');
                         Sql.Add('     AND B.ID = A.ID                                                  ');
                         Memo1.text := Sql.Text;
                         Open;
                    finally
                    end;
               end;
          end;

          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('해당 자료가 없습니다');
               ed_Id.SelectAll;
               ed_Id.SetFocus;
               Exit;
          end;

          if stgd_List.RowCount <> 2 then
          begin
               stgd_List.RowCount := stgd_List.RowCount + 1;
          end
          else
          begin
               if Length(stgd_List.Cells[1, 1]) <> 0 then
               begin
                    stgd_List.RowCount := stgd_List.RowCount + 1;
               end;
          end;
          n_Row := stgd_List.RowCount - 1;
          stgd_List.Cells[0, n_Row] := ed_ID.Text;
          stgd_List.Cells[1, n_Row] := CDSet1.FieldByName('NM').AsString;
//          if CDSet1.Fields[cb_Item.ItemIndex + 1].AsFloat < 0 then
          if CDSet1.FieldByName(Trim(cb_Item.ColumnItems[cb_Item.itemindex, 1])).AsFloat < 0 then
//               stgd_List.Cells[2, n_Row] := '-' + InsertComma(FloatToStr(-(CDSet1.Fields[cb_Item.ItemIndex + 1].AsFloat)))
               stgd_List.Cells[2, n_Row] := '-' + InsertComma(FloatToStr(-(CDSet1.FieldByName(Trim(cb_Item.ColumnItems[cb_Item.itemindex, 1])).AsFloat)))
          else
//               stgd_List.Cells[2, n_Row] := InsertComma(CDSet1.Fields[cb_Item.ItemIndex + 1].AsString);
               stgd_List.Cells[2, n_Row] := InsertComma(CDSet1.FieldByName(Trim(cb_Item.ColumnItems[cb_Item.itemindex, 1])).AsString);
          ed_Id.SelectAll;
          ed_Id.SetFocus;
          stgd_List.Row := stgd_List.RowCount - 1;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

function TGB2310S.fn_SameId_Check(Id: string): Boolean;
var
     i: Integer;
begin
     for i := 1 to stgd_List.RowCount - 1 do
          if stgd_List.Cells[0, i] = Id then
          begin
               ShowMessage('이미 추가한 개인번호입니다 !');
               stgd_List.Row := i;
               fn_SameId_Check := True;
               Exit;
          end
          else
               fn_SameId_Check := False;
end;

procedure TGB2310S.cb_ItemChange(Sender: TObject);
var
     i: Integer;
begin
     // 첫번째 행이면
     if (stgd_List.RowCount >= 2) and (Length(stgd_List.Cells[1, 1]) <> 0) then
     begin
     end;

     for i := 1 to stgd_List.RowCount - 1 do
     begin
          stgd_List.Rows[i].Clear;
     end;
     stgd_List.RowCount := 2;
end;

procedure TGB2310S.bbt_Delete_IdClick(Sender: TObject);
var
     i: Integer;
begin
     if Length(stgd_List.Cells[1, stgd_List.Row]) = 0 then
     begin
          ShowMessage('삭제할 자료가 없습니다.');
          Exit;
     end;

     ed_ID.Clear;
     ed_Id.SetFocus;

     with stgd_List do
     begin
          // 입력이 않되어있으면
          if Length(Cells[1, Row]) = 0 then
               Exit;

          // 첫번째 행이면
          if (RowCount = 2) and (Length(Cells[1, 1]) = 0) then
          begin
               Exit;
          end
          else if (RowCount = 2) and (Length(Cells[1, 1]) <> 0) then
          begin
               Rows[RowCount - 1].Clear;
               Exit;
          end;

          // 행을 위로 옮기고 마지막행을 clear하고 행수를 줄인다.
          for i := Row + 1 to RowCount - 1 do
          begin
               Rows[i - 1] := Rows[i];
          end;
          Rows[RowCount - 1].Clear;
          RowCount := RowCount - 1;
     end;
end;

procedure TGB2310S.bbt_Delete_AllClick(Sender: TObject);
var
     i: Integer;
begin
     ed_ID.Clear;
     ed_Id.SetFocus;
     ed_Money.Clear;

     with stgd_List do
     begin
          for i := 1 to RowCount - 1 do
          begin
               Rows[i].Clear;
          end;
          RowCount := 2;
     end;

end;

procedure TGB2310S.ed_IDExit(Sender: TObject);
begin
     if (Length(Trim(ed_Id.Text)) > 0) and
          (Length(Trim(ed_Id.Text)) < 7) then
     begin
          MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
          ed_Id.Clear;
          ed_Id.SetFocus;
     end;
end;

procedure TGB2310S.ed_IDKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (key = vk_Return) and (Length(Trim(ed_Id.Text)) = 7) then
          bbt_Id_InsertClick(Sender);
end;

procedure TGB2310S.rg_File1Click(Sender: TObject);
begin
     cb_ItemChange(Sender);

     if CDSet1.Active then
          CDSet1.Active := False;

     if rg_File.ItemIndex = 0 then
     begin
          //CDSet1.ProviderName := EP_MOSAL.Name;
          gbx_mosalt.Visible := True;
          gbx_mosalt.Enabled := True;
     end
     else
     begin
          //CDSet1.ProviderName := EP_YSAL.Name;
          gbx_mosalt.Visible := False;
          gbx_mosalt.Enabled := False;
     end;

end;

procedure TGB2310S.bbt_SaveClick(Sender: TObject);
var
     rv: double;
     Cnt, i, n_Row, n_Error: Integer;
     sFieldNm: string;
     sDate: string;
     oerrmsg: string;
     ROW_CNT: string;
     IN_TYPE: string;
     JOB_TYPE1: string;
     IN_FIELD: string;
     PY_CD: string;
     PY_DATE: string;
     HOSPI_CLS: string;
     MONEY: string;
     NPEN_YN: string;
     CARE_YN: string;
     EMP_YN: string;
     CREDIT_YN: string;
     msg_str1: string;
     msg_str2: string;
begin
     rv := 0;
     msg_str1 := fnRadioValue_n(rg_File); {처리대상 파일 명칭}
     msg_str2 := fnRadioValue_n(rg_JobType); {처리대상 직종 명칭}

     {각종 조건을 체크하여 확인받는다.}
     if MessageDlg('처리대상 테이블  → ' + msg_str1 + #13 +
          '처리대상 직종    → ' + msg_str2 + #13 +
          '의 금액을 변경하시겠습니까?',
          mtConfirmation, [mbYes, mbNo], 0) = mrNO then Exit;

     if (length(ed_Money.Text) > 0) then {일괄변경금액에 입력되어 있다면}
     begin
          ed_Money.Text := InsertComma(ed_Money.Text);

          if MessageDlg('금액을 ( ' + ed_Money.Text + ' ) 으로 일괄적으로 변경하시겠습니까?',
               mtInformation, [mbYes, mbNo], 0) = mrNo then Exit;

          try
               StrToFloat(DeleteComma(ed_Money.Text));
          except
               ShowMessage('금액의 입력이 잘못되었습니다 !');
               ed_Money.SetFocus;
               Exit;
          end;
     end;

     if ((rg_File.ItemIndex = 0) or (rg_File.ItemIndex = 1)) then
          IN_TYPE := 'I'
     else
          IN_TYPE := 'J';

     if cbx_Change_Npen.Checked then
          NPEN_YN := '1';
     if cbx_Change_Careins.Checked then
          CARE_YN := '1';
     if cbx_Change_Emp.Checked then
          EMP_YN := '1';
     if cbx_Credit.Checked then
          CREDIT_YN := '1';

     try
          PY_DATE := DateToStr2(dtp_Pydt.Date);
          PgBar.Position := 0;
          PgBar.Max := stgd_List.RowCount - 1;
          Pnl_Progress.Visible := True;
          sysDelay(1);

          //sFieldNm := lb_List.Items[cb_Item.ItemIndex];
          sFieldNm := Trim(cb_Item.ColumnItems[cb_Item.ItemIndex, 1]);
          IN_FIELD := Trim(cb_Item.ColumnItems[cb_Item.ItemIndex, 1]);

          JOB_TYPE1 := IntToStr(rg_JobType.ItemIndex + 1);
          JOB_TYPE1 := IntToStr(rg_JobType.ItemIndex + 1);
          PY_CD := dblcbx_Pycd.KeyValue;
          HOSPI_CLS := dblcbx_Hospi_Cls.KeyValue;

          if (length(ed_Money.Text) > 0) then
               MONEY := DeleteComma(ed_Money.Text)
          else
               MONEY := '';

          Cnt := 0;

          ITEM_LIST := TStringList.Create;
          ITEM_MONEY := TStringList.Create;

          for i := 1 to stgd_List.RowCount - 1 do
          begin
               ITEM_LIST.Add(Trim(stgd_List.Cells[0, i]));
               ITEM_MONEY.Add(DeleteComma(Trim(stgd_List.Cells[3, i])));

               Inc(Cnt);
               PgBar.Position := PgBar.Position + 1;
          end;
          try
               ROW_CNT := IntToStr(Cnt);
               if Cnt > 0 then
               begin
                    if rg_File.ItemIndex = 0 then
                    begin
                         rv := gba_p_2300_proc(
                              ROW_CNT,
                              IN_TYPE,
                              IN_FIELD,
                              NPEN_YN,
                              CARE_YN,
                              EMP_YN,
                              CREDIT_YN,
                              JOB_TYPE1,
                              PY_CD,
                              HOSPI_CLS,
                              PY_DATE,
                              MONEY,
                              ITEM_LIST,
                              ITEM_MONEY,
                              Memo1);
                    end
                    else if rg_File.ItemIndex = 1 then
                    begin
                         rv := gbs_p_2300_proc(
                              ROW_CNT,
                              IN_TYPE,
                              IN_FIELD,
                              NPEN_YN,
                              CARE_YN,
                              EMP_YN,
                              CREDIT_YN,
                              JOB_TYPE1,
                              PY_CD,
                              HOSPI_CLS,
                              PY_DATE,
                              MONEY,
                              ITEM_LIST,
                              ITEM_MONEY,
                              Memo1);
                    end;
                    if rv > 0 then
                    begin
                         ShowMessage('저장되었습니다 !');
                         for i := 1 to stgd_List.RowCount - 1 do
                         begin
                              if (Length(Trim(stgd_List.Cells[0, i])) > 0) and
                                   (Length(ed_Money.Text) > 0) then
                              begin
                                   stgd_List.Cells[2, i] := InsertComma(ed_Money.Text);
                              end
                              else
                              begin
                                   stgd_List.Cells[2, i] := stgd_List.Cells[3, i];
                                   stgd_List.Cells[3, i] := '0';
                              end;
                         end;
                    end
                    else
                    begin
                         for i := 1 to stgd_List.RowCount - 1 do
                         begin
                              if stgd_List.Cells[0, i] = oerrmsg then
                              begin
                                   stgd_List.Row := i;
                                   Break;
                              end;
                         end;
                         ShowMessage(oerrmsg + ' 입력오류가 발생되어 작업이 취소되었습니다!');
                    end;
               end
               else
                    ShowMessage('수정할 내용이 없습니다 !');
          except
          end;
     finally
          Screen.Cursor := crArrow;
          Pnl_Progress.Visible := False;
          ITEM_LIST.Free;
          ITEM_MONEY.Free;
     end;
     ed_Money.Clear; {저장버튼처리후 금액 clear 1999.08.17}
end;

procedure TGB2310S.bbt_CancelClick(Sender: TObject);
var
     i: integer;
begin
     for i := 1 to stgd_List.RowCount - 1 do
     begin
          stgd_List.Rows[i].Clear;
     end;
     stgd_List.RowCount := 2;
     ed_ID.Clear;
     ed_Money.Clear;
end;

procedure TGB2310S.ed_MoneyExit(Sender: TObject);
var i: Integer;
begin
     if Length(ed_Money.Text) = 0 then
          Exit;

     try
          StrToInt(DeleteComma(ed_Money.Text));
     except
          ShowMessage('금액의 입력이 잘못되었거나,  ' + #13 +
               '금액단위(억)를 초과하였습니다!');
          ed_Money.SetFocus;
          ed_Money.Clear;
          Exit;
     end;

     ed_Money.Text := InsertComma(ed_Money.Text);

     MessageDlg('일괄변경금액에 값이 있기 때문에, ' + #13 +
          '개인별 변경금액을 지웁니다.', mtInformation, [mbOK], 0);

     for i := 1 to stgd_List.RowCount - 1 do
     begin
          stgd_List.Cells[3, i] := '';
     end;

end;

procedure TGB2310S.ed_MoneyKeyPress(Sender: TObject; var Key: Char);
begin
     if Key = #13 then {Enter키를 눌렀을 때}
     begin
          //    ed_Money.Text := InsertComma(ed_Money.Text);
          bbt_SaveClick(Sender);
     end;
end;

procedure TGB2310S.stgd_ListSelectCell(Sender: TObject; ACol,
     ARow: Integer; var CanSelect: Boolean);
begin
     (*  if (Col = 4) then
       begin
         stgd_List.Options := stgd_List.Options-[goEditing];
         ShowMessage(IntToStr(ACol));
       end;
       else
       begin
         if CDSet1.IsEmpty then
           stgd_Data.Options := stgd_Data.Options-[goEditing]
         else
           stgd_Data.Options := stgd_Data.Options+[goEditing];
       end;*)
end;

procedure TGB2310S.stgd_ListKeyPress(Sender: TObject; var Key: Char);
begin
     f_Value1 := 0; {값을 초기화}
     with stgd_List do
     begin
          if Key = #13 then
          begin
               if DeleteComma(Cells[3, Row]) <> '0' then
               begin
                    try
                         f_Value1 := StrToFloat(DeleteComma(Cells[3, Row]));
                         if f_Value1 < 0 then
                              Cells[3, Row] := '-' + InsertComma(FloatToStr(-(f_Value1)))
                         else
                              Cells[3, Row] := InsertComma(FloatToStr(f_Value1));
                    except
                         ShowMessage('입력형식이 틀립니다 !');
                    end;
               end;
          end;
     end;
end;

procedure TGB2310S.FormKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

end.

