unit GB8240T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     ComCtrls, StdCtrls, ExtCtrls, Grids, DBGridEH, Buttons, Spin, Mask,
     Db, ADODB, DBCtrls, Excels, RzPanel, RzRadGrp;

type
     TGB8240S = class(TForm)
          bbt_Query: TBitBtn;
          Panel: TPanel;
          stgd_List: TStringGrid;
          DS1: TDataSource;
          bbt_Exit: TBitBtn;
          dblcbx_Jobtype: TDBLookupComboBox;
          DS_Jobtype: TDataSource;
          StatusBar1: TStatusBar;
          CDSet_Jobtype: TADOQuery;
          CDSet_List: TADOQuery;
          CDSet1: TADOQuery;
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
          CDSet1CAREINS_MN: TFloatField;
          CDSet1VILBNK_RPY: TFloatField;
          CDSet1UNFEE_DED: TFloatField;
          CDSet1DON_DED: TFloatField;
          CDSet1LFUND_DED: TFloatField;
          CDSet1ASCN_DED: TFloatField;
          CDSet1HAMSU_DED: TFloatField;
          CDSet1PARKI_DED: TFloatField;
          CDSet1BNKLN_DED: TFloatField;
          CDSet1DONAT_MONY: TFloatField;
          CDSet1OTH_TENNIS1: TFloatField;
          CDSet1OTH_TENNIS2: TFloatField;
          CDSet1OTH_DR: TFloatField;
          CDSet1OTH_INLAB: TFloatField;
          CDSet1OTH_D_MN1: TFloatField;
          CDSet1OTH_D_MN2: TFloatField;
          CDSet1DEPOSIT: TFloatField;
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
          CDSet1ONWATCH_TOT: TFloatField;
          CDSet_JobtypeCCD: TStringField;
          CDSet_JobtypeCODEGUBN: TStringField;
          CDSet_JobtypeCODNAME: TStringField;
          CDSet_JobtypeSORT: TBCDField;
          CDSet_JobtypeYN: TStringField;
          Memo1: TMemo;
          CDSet1COO_TRT_ALW: TFloatField;
          BitBtn1: TBitBtn;
          Svdlg_File: TSaveDialog;
          AdvExcel1: TAdvExcel;
    rg_File: TRzRadioGroup;
    RzPanel1: TRzPanel;
    rg_Jobtype1: TRzRadioGroup;
    rg_Query_Cls: TRzRadioGroup;
    gbx_Id: TRzGroupBox;
    Label85: TLabel;
    ed_Id: TEdit;
    gbx_mosalt: TRzGroupBox;
    Label4: TLabel;
    Label42: TLabel;
    Label45: TLabel;
    mskYM: TMaskEdit;
    cbxList: TComboBox;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    spbt_YM: TSpinButton;
    gbx_ysaltt: TRzGroupBox;
    Label2: TLabel;
    sped_Year: TSpinEdit;
    CDSet1OTH5_ALW: TBCDField;
    CDSet1SDAY_ALW: TBCDField;
    CDSet1SPARE_1: TBCDField;
    CDSet1SPARE_2: TBCDField;
    CDSet1STVAC_BON: TBCDField;
    CDSet1OTHER_PY3: TBCDField;
    CDSet1WFARE_ALW: TBCDField;
    CDSet1OTH_WFARE: TBCDField;
    CDSet1BNS_ALW: TBCDField;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_ExitClick(Sender: TObject);
          procedure rg_Query_Cls1Click(Sender: TObject);
          procedure stgd_ListDrawCell(Sender: TObject; Col, Row: Integer;
               Rect: TRect; State: TGridDrawState);
          procedure bbt_QueryClick(Sender: TObject);
          procedure FormShow(Sender: TObject);
          procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure ed_IdExit(Sender: TObject);
          procedure cbxListKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure mskYMKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure cbxListChange(Sender: TObject);
          procedure rg_Jobtype11Click(Sender: TObject);
          procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure dblcbx_PycdClick(Sender: TObject);
          procedure dblcbx_Hospi_ClsClick(Sender: TObject);
          procedure spbt_YMDownClick(Sender: TObject);
          procedure spbt_YMUpClick(Sender: TObject);
          procedure mskYMEnter(Sender: TObject);
          procedure cbxListEnter(Sender: TObject);
          procedure rg_File1Click(Sender: TObject);
          procedure FormKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
          procedure BitBtn1Click(Sender: TObject);
     private
          procedure prQueryRet;
          procedure PMonthPaySelect_Routine; /////월별
          procedure PYearPaySelect_Routine; ///// 누적
          //    procedure prDateUpDn(n_updn:integer);
              { Private declarations }
     public
          { Public declarations }
     end;

var
     GB8240S: TGB8240S;

implementation

uses GBDMT, mUtils, mPayList, GASPLHT;

{$R *.DFM}

procedure TGB8240S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
     if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
     if GBDMS.CDSet_Sysdate.Active = False then GBDMS.CDSet_Sysdate.Active := True;
     sped_Year.Value := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'];
     mskYM.Text := GBDMS.CDSet_Sysdate.FieldValues['SYS_Y'] + GBDMS.CDSet_Sysdate.FieldValues['SYS_M'];
     GBDMS.CDSet_Sysdate.Active := False;
     with CDSet_Jobtype do
     begin
          Sql.Clear;
          Sql.Add('  SELECT CCD, CODEGUBN, CODNAME, ETC, ');
          Sql.Add('      ISNULL(SORT,0) SORT, YN         ');
          Sql.Add('  FROM CCCODEST                       ');
          Sql.Add('  WHERE CODEGUBN = ''005''            ');
          Sql.Add('  AND YN IN (''Y'', ''y'')            ');
          Sql.Add('  ORDER BY SORT, CODNAME              ');
          Open;
     end;

     with stgd_List do
     begin
          Cells[0, 0]  := '본 봉 １００％';
          Cells[0, 1]  := '본          봉';
          Cells[0, 2]  := '직  책  수  당';
          Cells[0, 3]  := '장애인진료수당';
          Cells[0, 4]  := '상  여  수  당';
          Cells[0, 5]  := '행사 지원 수당';
          Cells[0, 6]  := '교 통 보 조 비';
          Cells[0, 7]  := '가  족  수  당';
          Cells[0, 8]  := '보  건  수  당';
          Cells[0, 9]  := '중 고 학 자 금';
          Cells[0, 10] := '대학 학비 보조';
          Cells[0, 11] := '급 여 조 정 액';
          Cells[0, 12] := '';
          Cells[0, 13] := '';

          Cells[2, 0] := '휴일 근무 수당';
          Cells[2, 1] := '시 간 외 수 당';
          Cells[2, 2] := '야간 근무 수당';
          Cells[2, 3] := '단시간  시간급';
          Cells[2, 4] := '상    여    금';
          Cells[2, 5] := '특 별 상 여 금';
          Cells[2, 6] := '연 월 차 수 당';
          Cells[2, 7] := '명 절 휴 가 비';
          Cells[2, 8] := '여 름 휴 가 비';
          Cells[2, 9] := '선 택 적 복 지';
          Cells[2, 10] := '';
          Cells[2, 11] := '';
          Cells[2, 12] := '';
          Cells[2, 13] := '';

          Cells[4, 0]  := '통  상  임  금';
          Cells[4, 1]  := '급 여 갑 근 세';
          Cells[4, 2]  := '급여 세액 공제';
          Cells[4, 3]  := '갑근세  징수액';
          Cells[4, 4]  := '급 여 주 민 세';
          Cells[4, 5]  := '상 여 갑 근 세';
          Cells[4, 6]  := '상여 세액 공제';
          Cells[4, 7]  := '상여갑근세징수';
          Cells[4, 8]  := '상 여 주 민 세';
          Cells[4, 9]  := '농어촌  특별세';
          Cells[4, 10] := '비    과    세';
          Cells[4, 11] := '국  민  연  금';
          Cells[4, 12] := '건 강 보 험 료';
          Cells[4, 13] := '장기요양보험료';

          Cells[6, 0]  := '기    부    금';
          Cells[6, 1]  := '기  타  공  제';
          Cells[6, 2]  := '생  휴  공  제';
          Cells[6, 3]  := '고  용  보  험';
          Cells[6, 4]  := '산  재  보  험';
          Cells[6, 5]  := '공  제  액  계';
          Cells[6, 6]  := '급  여  총  액';
          Cells[6, 7]  := '실  수  령  액';
          Cells[6, 8]  := '채 권 가 압 류';
          Cells[6, 9]  := '선택적복지초과';
          Cells[6, 10] := '';
          Cells[6, 11] := '';
          Cells[6, 12] := '';
          Cells[6, 13] := '';



{
          Cells[0, 0] := '본 봉 １００％';
          Cells[0, 1] := '본          봉';
          Cells[0, 2] := '직  책  수  당';
          Cells[0, 3] := '직  무  수  당';
          Cells[0, 4] := '진  료  수  당';
          Cells[0, 5] := '지정 진료 수당';
          Cells[0, 6] := '기  술  수  당';
          Cells[0, 7] := '출  납  수  당';
          Cells[0, 8] := '별  정  수  당';
          Cells[0, 9] := '감  사  수  당';
          Cells[0, 10] := '비  서  수  당';
          Cells[0, 11] := '봉급 조정 수당';
          Cells[0, 12] := '정  액  수  당';
          Cells[0, 13] := '장기 근속 수당';
          Cells[0, 14] := '가계 보조 수당';
          Cells[0, 15] := '급 식 보 조 비';
          Cells[0, 16] := '교 통 보 조 비';
          Cells[0, 17] := '가  족  수  당';
          Cells[0, 18] := '위  험  수  당';
          Cells[0, 19] := '대  우  수  당';
          Cells[0, 20] := '대 민 지 원 비';
          Cells[0, 21] := '보  건  수  당';
          Cells[0, 22] := '기 타 수 당 1';
          Cells[0, 23] := '감  정  수  당';
          Cells[0, 24] := '기 타 지 급 1';
          Cells[0, 25] := '중 고 학 자 금';

          Cells[2, 0] := '대학 학비 보조';
          Cells[2, 1] := '업 무 보 조 비';
          Cells[2, 2] := '휴일 근무 수당';
          Cells[2, 3] := '시 간 외 수 당';
          Cells[2, 4] := '야간 근무 수당';
          Cells[2, 5] := '통상 야근 수당';
          Cells[2, 6] := '야 간 가 산 금';
          Cells[2, 7] := '단시간  시간급';
          Cells[2, 8] := '단시간ＯＴ수당';
          Cells[2, 9] := '상    여    금';
          Cells[2, 10] := '특 별 상 여 금';
          Cells[2, 11] := '가 계 지 원 비';
          Cells[2, 12] := '정  근  수  당';
          Cells[2, 13] := '성    과    급';
          Cells[2, 14] := '연 월 차 수 당';
          Cells[2, 15] := '명 절 휴 가 비';
          Cells[2, 16] := '연 구 보 조 비';
          Cells[2, 17] := '국고 교원 보조';
          Cells[2, 18] := '정액교육지원비';
          Cells[2, 19] := '교 재 연 구 비';
          Cells[2, 20] := '교수직  연구비';
          Cells[2, 21] := '교수치과성과급';
          Cells[2, 22] := '명절 근무 수당';
          Cells[2, 23] := '별정 직책 수당';
          Cells[2, 24] := '별정 업무 보조';
          Cells[2, 25] := '별정전문직수당';

          Cells[4, 0] := '당    직    비';
          Cells[4, 1] := '통  상  임  금';
          Cells[4, 2] := '급 여 갑 근 세';
          Cells[4, 3] := '급여 세액 공제';
          Cells[4, 4] := '급여기금출연금';
          Cells[4, 5] := '갑근세  징수액';
          Cells[4, 6] := '급 여 주 민 세';
          Cells[4, 7] := '상 여 갑 근 세';
          Cells[4, 8] := '상여 세액 공제';
          Cells[4, 9] := '상여 기금 출연';
          Cells[4, 10] := '상여갑근세징수';
          Cells[4, 11] := '상 여 주 민 세';
          Cells[4, 12] := '재  형  저  축';
          Cells[4, 13] := '근로자장기저축';
          Cells[4, 14] := '농어촌  특별세';
          Cells[4, 15] := '비    과    세';
          Cells[4, 16] := '교 원 공 제 금';
          Cells[4, 17] := '교원 공제 대출';
          Cells[4, 18] := '국  민  연  금';
          Cells[4, 19] := '국  민  건  강';
          Cells[4, 20] := '마을 금고 상환';
          Cells[4, 21] := '노  조  회  비';
          Cells[4, 22] := '기  숙  사  비';
          Cells[4, 23] := '장기 발전 기금';
          Cells[4, 24] := '간 호 협 회 비';
          Cells[4, 25] := '함  수  회  비';

          Cells[6, 0] := '주  차  요  금';
          Cells[6, 1] := '은행 대출 상환';
          Cells[6, 2] := '기    부    금';
          Cells[6, 3] := '기  타  공  제';
          Cells[6, 4] := '기  타  의  국';
          Cells[6, 5] := '상  조  회  비';
          Cells[6, 6] := '기타공제금액１';
          Cells[6, 7] := '생  휴  공  제';
          Cells[6, 8] := '정 산 예 치 금';
          Cells[6, 9] := '의과 치과 회비';
          Cells[6, 10] := '고  용  보  험';
          Cells[6, 11] := '산  재  보  험';
          Cells[6, 12] := '공  제  액  계';
          Cells[6, 13] := '급  여  총  액';
          Cells[6, 14] := '실  수  령  액';
          Cells[6, 15] := '채 권 가 압 류';
}
          //Cells[6,25] := '실  당  직  비';
     end;
     dblcbx_Hospi_Cls.KeyValue := '1';
     rg_Jobtype11Click(nil);
end;

procedure TGB8240S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB8240S := nil;
     Action := caFree;
end;

procedure TGB8240S.bbt_ExitClick(Sender: TObject);
begin
     // 폼을 닫는다.
     GB8240S.Close;
end;

procedure TGB8240S.rg_Query_Cls1Click(Sender: TObject);
begin
     if rg_Query_Cls.ItemIndex = 1 then
     begin
          gbx_Id.Visible := True;
          ed_Id.SetFocus;
     end
     else
     begin
          ed_Id.Clear;
          gbx_Id.Visible := False;
     end;
end;

procedure TGB8240S.ed_IdExit(Sender: TObject);
begin
     if (Length(ed_Id.Text) > 0) and
          (Length(ed_Id.Text) < 5) then
     begin
          MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
          ed_Id.SetFocus;
          ed_Id.SelectAll;
          Exit;
     end;
end;

procedure TGB8240S.ed_IdKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (key = vk_Return) and (Length(ed_Id.Text) = 5) then
          bbt_QueryClick(Sender); {5자리이면서 Enter키를 치면 bbt_Query call}
end;

procedure TGB8240S.stgd_ListDrawCell(Sender: TObject; Col, Row: Integer;
     Rect: TRect; State: TGridDrawState);
begin
     if Col mod 2 = 0 then
     begin {항목 출력}
          with (Sender as TStringGrid).Canvas do
          begin
               Brush.Color := clBtnFace;
               FillRect(Rect);
               if ((Row = 0) and (Col = 4)) or ((Row = 4) and (Col = 6)) or
                    ((Row = 5) and (Col = 6)) or ((Row = 6) and (Col = 6)) or
                    ((Row = 7) and (Col = 6)) then
                    Font.Color := clRed
               else if (Row = 13) and (Col = 6) then
                    Font.Color := clBlue
               else if Col >= 4 then
                    Font.Color := clNavy
               else
                    Font.Color := clBlack;

               TextOut(Rect.Left + 10, Rect.Top + 2, (Sender as TStringGrid).Cells[Col, Row]);
          end;
     end
     else if Col mod 2 = 1 then
     begin {금액 출력}
          with (Sender as TStringGrid).Canvas do
          begin
               Brush.Color := clWhite;
               FillRect(Rect);
               if ((Row = 0) and (Col = 5)) or ((Row = 4) and (Col = 7)) or
                    ((Row = 5) and (Col = 7)) or ((Row = 6) and (Col = 7)) or
                    ((Row = 7) and (Col = 7)) then
                    Font.Color := clRed
               else if (Row = 13) and (Col = 7) then
                    Font.Color := clBlue
               else if Col >= 5 then
                    Font.Color := clNavy
               else
                    Font.Color := clBlack;

               TextOut(Rect.Left + 2, Rect.Top + 2, (Sender as TStringGrid).Cells[Col, Row]);
          end;
     end;

end;

procedure TGB8240S.bbt_QueryClick(Sender: TObject);
begin
     prQueryRet;
end;


procedure TGB8240S.PMonthPaySelect_Routine;
var
     sDate, sYM: string;
     gJobtype: string;
     s_job: string;
begin
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                                 |
     //#|      Description     : 월별급여테이블을 조회한다.                          |
     //#|                        급여항목 조회(GB8240)                               |
     //#|      AUTHOR          : 야정호/수정자 김대현                                |
     //#|      Relational Table: GBMOSALT                                            |
     //#+----------------------------------------------------------------------------+
               {당직비 계산 일자}
     if Length(sDate) > 6 then
          sYM := Copy(sDate, 1, 6)
     else
          sYM := sDate;
     sYM := mskYM.Text;
//     gJobtype := JobType1Check(rg_Jobtype1.ItemIndex);
     gJobtype := JobType1_3_NCheck(rg_Jobtype1.ItemIndex);

//     s_job := dblcbx_Jobtype.KeyValue;

     try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with CDSet1 do
          begin
               Memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT                                                                     ');
               Sql.Add('                /*본봉100%*/             SUM(A.PYMT_HUND)         PYMT_HUND, ');
               Sql.Add('                /*본봉*/                 SUM(A.PYMT_BON)          PYMT_BON,  ');
               Sql.Add('                /*직책수당*/             SUM(A.DUTY_ALW)          DUTY_ALW,  ');
               Sql.Add('                /*직무수당*/             SUM(A.JOB_ALW)           JOB_ALW,   ');
               Sql.Add('                /*진료수당*/             SUM(A.TRT_ALW)           TRT_ALW,   ');
               Sql.Add('                /*지정진료수당*/         SUM(A.PRTRT_ALW)         PRTRT_ALW, ');
               Sql.Add('                /*기술수당*/             SUM(A.TECH_ALW)          TECH_ALW,  ');
               Sql.Add('                /*출납수당*/             SUM(A.MNTR_ALW)          MNTR_ALW,  ');
               Sql.Add('                /*별정수당*/             SUM(A.SPEC_ALW)          SPEC_ALW,  ');
               Sql.Add('                /*감사수당*/             SUM(A.AUDT_ALW)          AUDT_ALW,  ');
               Sql.Add('                /*비서수당*/             SUM(A.SEC_ALW)           SEC_ALW,   ');
               Sql.Add('                /*반장수당*/             SUM(A.LDR_ALW)           LDR_ALW,   ');
               Sql.Add('                /*정액수당*/             SUM(A.FXMN_ALW)          FXMN_ALW,  ');
               Sql.Add('                /*장기근속수당*/         SUM(A.LTERM_ALW)         LTERM_ALW, ');
               Sql.Add('                /*가계보조수당*/         SUM(A.LVSPRT_ALW)        LVSPRT_ALW,  ');
               Sql.Add('                /*급식보조비*/           SUM(A.MEAL_SPRT_M)       MEAL_SPRT_M, ');
               Sql.Add('                /*교통보조비*/           SUM(A.TRAF_SPRT_M)       TRAF_SPRT_M, ');
               Sql.Add('                /*가족수당*/             SUM(A.FAMLY_ALW)         FAMLY_ALW,  ');
               Sql.Add('                /*위험수당*/             SUM(A.DNGR_ALW)          DNGR_ALW,   ');
               Sql.Add('                /*대우수당*/             SUM(A.DWOO_ALW)          DWOO_ALW,   ');
               Sql.Add('                /*기타수당1*/            SUM(A.OTH1_ALW)          OTH1_ALW,   ');
               Sql.Add('                /*기타수당2*/            SUM(A.OTH2_ALW)          OTH2_ALW,   ');
               Sql.Add('                /*기타수당3*/            SUM(A.OTH3_ALW)          OTH3_ALW,   ');
               Sql.Add('                /*기타수당3*/            SUM(A.OTH5_ALW)          OTH5_ALW,   ');
               Sql.Add('                /*상여수당*/             SUM(A.BNS_ALW)           BNS_ALW,    ');
               Sql.Add('                /*기타수당3*/            SUM(A.SDAY_ALW)          SDAY_ALW,   ');
               Sql.Add('                /*기타지급1*/            SUM(A.OTHER_PY1)         OTHER_PY1,  ');
               Sql.Add('                /*기타지급2*/            SUM(A.OTHER_PY2)         OTHER_PY2,  ');
               Sql.Add('                /*중고학자금*/           SUM(A.TEEN_FEE)          TEEN_FEE,   ');
               Sql.Add('                /*대학학비보조*/         SUM(A.UNIV_SPRT)         UNIV_SPRT,  ');
               Sql.Add('                /*업무보조비*/           SUM(A.PRMT_ALW)          PRMT_ALW,   ');
               Sql.Add('                /*휴일근무수당*/         SUM(A.HOLI_ALW)          HOLI_ALW,   ');
               Sql.Add('                /*시간외수당*/           SUM(A.OT_ALW)            OT_ALW,     ');
               Sql.Add('                /*야간근무수당*/         SUM(A.NGT_ALW)           NGT_ALW,    ');
               Sql.Add('                /*통상야근수당*/         SUM(A.NNGT_ALW)          NNGT_ALW,   ');
               Sql.Add('                /*야간가산금 */          SUM(A.COO_TRT_ALW)       COO_TRT_ALW,');
               Sql.Add('                /*시간제시간급*/         SUM(A.PTM_PTMPY)         PTM_PTMPY,  ');
               Sql.Add('                /*시간제ＯＴ수당*/       SUM(A.PTM_OTPY)          PTM_OTPY,   ');
               Sql.Add('                /*상여금*/               SUM(A.BNS)               BNS,        ');
               Sql.Add('                /*특별상여금*/           SUM(A.SPC_BNS)           SPC_BNS,    ');
               Sql.Add('                /*체력단련비*/           SUM(A.PTRAIN_MN)         PTRAIN_MN,  ');
               Sql.Add('                /*정근수당*/             SUM(A.ATT_ALW)           ATT_ALW,    ');
               Sql.Add('                /*성과급*/               SUM(A.INCNTIV)           INCNTIV,    ');
               Sql.Add('                /*연월차수당*/           SUM(A.NOREST_ALW)        NOREST_ALW, ');
               Sql.Add('                /*선택적복지수당*/       SUM(A.WFARE_ALW)         WFARE_ALW , ');
               if rg_File.ItemIndex = 0 then
                  Sql.Add('                /*선택적복지초과*/       SUM(A.OTH_WFARE)         OTH_WFARE , ')
               else
                  Sql.Add('                /*선택적복지초과*/       0                        OTH_WFARE , ');
               Sql.Add('                /*급여조정액*/           SUM(A.OTHER_PY3)         OTHER_PY3 , ');
               Sql.Add('                /*급여갑근세*/           SUM(A.PY_GATAX)          PY_GATAX,   ');
               Sql.Add('                /*급여세액공제*/         SUM(A.PY_TAX_D)          PY_TAX_D,   ');
               Sql.Add('                /*급여기금출연금*/       SUM(A.PY_FUND_MN)        PY_FUND_MN, ');
               Sql.Add('                /*갑근세징수액*/         SUM(A.PY_GATAX_C)        PY_GATAX_C, ');
               Sql.Add('                /*급여주민세*/           SUM(A.PY_RES_TAX)        PY_RES_TAX, ');
               Sql.Add('                /*상여갑근세*/           SUM(A.BNS_GATAX)         BNS_GATAX,  ');
               Sql.Add('                /*상여세액공제*/         SUM(A.BNS_TAX_D)         BNS_TAX_D,  ');
               Sql.Add('                /*상여기금출연*/         SUM(A.BNS_FUND_MN)       BNS_FUND_MN,');
               Sql.Add('                /*상여갑근세징수*/       SUM(A.BNS_GATAX_C)       BNS_GATAX_C,');
               Sql.Add('                /*상여주민세*/           SUM(A.BNS_RES_TAX)       BNS_RES_TAX,');
               Sql.Add('                /*재형저축*/             SUM(A.JAEH_SVG)          JAEH_SVG,   ');
               Sql.Add('                /*근로자장기저축*/       SUM(A.WKER_SVG)          WKER_SVG,   ');
               Sql.Add('                /*농어촌특별세*/         SUM(A.RURAL_TAX)         RURAL_TAX,  ');
               Sql.Add('                /*비과세*/               SUM(A.EXEMPT)            EXEMPT,     ');
               Sql.Add('                /*교원공제금*/           SUM(A.TEACH_MN)          TEACH_MN,   ');
               Sql.Add('                /*교원공제대출*/         SUM(A.TEACH_LND)         TEACH_LND,  ');
               Sql.Add('                /*국민연금*/             SUM(A.NPEN_MONY)         NPEN_MONY,  ');
               Sql.Add('                /*의료보험료*/           SUM(A.CAREINS_MN)        CAREINS_MN, ');
               Sql.Add('                /*의료보험료*/           SUM(A.SPARE_1)           SPARE_1,    ');
               Sql.Add('                /*의료보험료*/           SUM(A.SPARE_2)           SPARE_2,    ');
               Sql.Add('                /*마을금고상환*/         SUM(A.VILBNK_RPY)        VILBNK_RPY, ');
               Sql.Add('                /*노조회비*/             SUM(A.UNFEE_DED)         UNFEE_DED,  ');
               Sql.Add('                /*기숙사비*/             SUM(A.DON_DED)           DON_DED,    ');
               Sql.Add('                /*장기발전기금*/         SUM(A.LFUND_DED)         LFUND_DED,  ');
               Sql.Add('                /*간호협회비*/           SUM(A.ASCN_DED)          ASCN_DED,   ');
               Sql.Add('                /*함수회비*/             SUM(A.HAMSU_DED)         HAMSU_DED,  ');
               Sql.Add('                /*주차요금*/             SUM(A.PARKI_DED)         PARKI_DED,  ');
               Sql.Add('                /*은행대출상환*/         SUM(A.BNKLN_DED)         BNKLN_DED,  ');
               Sql.Add('                /*기부금*/               SUM(A.DONAT_MONY)        DONAT_MONY, ');
               Sql.Add('                /*기타테니스*/           SUM( CASE A.JOBTYPE1_CD WHEN ''2'' THEN 0 ELSE A.OTH_TENNIS END ) OTH_TENNIS1,  ');
               Sql.Add('                /*기타의국*/             SUM(A.OTH_DR)            OTH_DR,     ');
               Sql.Add('                /*기타내과임상*/         SUM(A.OTH_INLAB)         OTH_INLAB,  ');
               Sql.Add('                /*기타공제금액1*/        SUM(A.OTH_D_MN1)         OTH_D_MN1,  ');
               Sql.Add('                /*기타공제금액2*/        SUM(A.OTH_D_MN2)         OTH_D_MN2,  ');
               Sql.Add('                /*정산예치금*/           SUM(A.DEPOSIT)           DEPOSIT,    ');
               Sql.Add('                /*의과치과회비*/         SUM( CASE A.JOBTYPE1_CD WHEN ''2'' THEN A.OTH_TENNIS ELSE 0 END )  OTH_TENNIS2, ');
               Sql.Add('                /*고용보험*/             SUM(A.EMP_INS)           EMP_INS,     ');
               Sql.Add('                /*산재보험*/             SUM(A.INDI_INS)          INDI_INS,    ');
               Sql.Add('                /*공제액계*/             SUM(A.D_MONY_SUM)        D_MONY_SUM,  ');
               Sql.Add('                /*급여총액*/             SUM(A.PY_T_SUM)          PY_T_SUM,    ');
               Sql.Add('                /*실수령액*/             SUM(A.NETINCOM)          NETINCOM,    ');
               Sql.Add('                /*채권가압류*/           SUM(A.CREDIT_FS)         CREDIT_FS,   ');
               Sql.Add('                /*당직비*/               SUM(A.ONWTCH_MN)         ONWTCH_MN,   ');
               Sql.Add('                /*명절휴가비*/           SUM(A.TVAC_BON)          TVAC_BON,    ');
               Sql.Add('                /*명절휴가비*/           SUM(A.STVAC_BON)         STVAC_BON,   ');
               Sql.Add('                /*연구보조비*/           SUM(A.RSRCH_ALW)         RSRCH_ALW,   ');
               Sql.Add('                /*국고교원보조*/         SUM(A.NT_TEACH_S)        NT_TEACH_S,  ');
               Sql.Add('                /*정액교육지원비*/       SUM(A.FX_EDU_S)          FX_EDU_S,    ');
               Sql.Add('                /*교재연구비*/           SUM(A.TEXT_RSRCH)        TEXT_RSRCH,  ');
               Sql.Add('                /*교수직연구비*/         SUM(A.PROF_RSRCH)        PROF_RSRCH,  ');
               Sql.Add('                /*교수직치과성과급*/     SUM(A.PROF_DENBN)        PROF_DENBN,  ');
               Sql.Add('                /*명절근무수당*/         SUM(A.TVAC_WKALW)        TVAC_WKALW,  ');
               Sql.Add('                /*별정직책수당*/         SUM(A.SP_C_ALW)          SP_C_ALW,    ');
               Sql.Add('                /*별정업무보조수당*/     SUM(A.SP_P_ALW)          SP_P_ALW,    ');
               Sql.Add('                /*별정전문직수당*/       SUM(A.SP_E_ALW)          SP_E_ALW,    ');
               Sql.Add('                /*통상임금*/             SUM(A.NORMAL_SAL)        NORMAL_SAL,  ');
               Sql.Add('                /*당직비계산*/           MAX(B.ONWATCH)           ONWATCH_TOT  ');
               if rg_File.ItemIndex = 0 then
                    Sql.Add('     FROM GBMOSALT A,                                                          ')
               else
                    Sql.Add('     FROM GBSASOCT A,                                                          ');
               Sql.Add('               (  /*당직비 구하기*/                                            ');
               Sql.Add('            SELECT                                                             ');
               Sql.Add('                       SUM(C.ITM_MN * A.ONWATCH1 + D.ITM_MN * A.ONWATCH2)        ONWATCH  ');
               Sql.Add('            FROM GBONWATT A, GBSALBCT B, GBPYNMMT C, GBPYNMMT D                ');
               Sql.Add('            WHERE 1   =    1   ');
               if Trim(sYM) <> '' then
                    Sql.Add('              AND A.YR_MON = ' + '''' + sYM + '''  ');
               if Trim(ed_ID.Text) <> '' then
                    Sql.Add('              AND B.ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', B.ID )  ');
               Sql.Add('              AND B.ID = A.ID                                                  ');
               if Trim(gJobtype) <> '' then
                    Sql.Add('              AND B.JOBTYPE1_CD = ISNULL(' + '''' + gJobtype + ''', B.JOBTYPE1_CD )      ');
//               if Trim(s_job) <> '' then
//                    Sql.Add('              AND B.JOBTYPE_CD  = ISNULL(' + '''' + s_job + ''', B.JOBTYPE_CD)         ');
               Sql.Add('              AND C.ITM_LAR_CD = ''EG''    '); ///* 일직,숙직비 코드가 바뀌면 수정해야 함. */
               Sql.Add('              AND C.ITM_SMA_CD = ''IL''                                        ');
               Sql.Add('              AND D.ITM_LAR_CD = ''EG''                                        ');
               Sql.Add('              AND D.ITM_SMA_CD = ''SUK''  ) B                                  ');
               Sql.Add('   WHERE 1    =   1 ');
               if Trim(sYM) <> '' then
                    Sql.Add('     AND A.PY_DT       LIKE ' + '''' + Trim(sYM) + ''' ||''%''   ');
               if Trim(dblcbx_Pycd.Text) <> '' then
                    Sql.Add('     AND A.PY_CD       = ISNULL(' + '''' + Trim(dblcbx_Pycd.KeyValue) + ''', A.PY_CD) ');
               if Trim(dblcbx_Hospi_Cls.Text) <> '' then
                    Sql.Add('     AND A.HOSPI_CLS   = ISNULL(' + '''' + dblcbx_Hospi_Cls.KeyValue + ''', A.HOSPI_CLS) ');
               if Trim(gJobtype) <> '' then
                    Sql.Add('     AND A.JOBTYPE1_CD = ISNULL(' + '''' + gJobtype + ''', A.JOBTYPE1_CD)');
               if Trim(s_job) <> '' then
                    Sql.Add('     AND A.JOBTYPE_CD  = ISNULL(' + '''' + s_job + ''', A.JOBTYPE_CD) ');
               if Trim(ed_ID.Text) <> '' then
                    Sql.Add('     AND A.ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', A.ID ) ');
               Memo1.Text := Sql.Text;
               Open;
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;


procedure TGB8240S.PYearPaySelect_Routine;
var
     sDate, sYM: string;
     gJobtype: string;
     s_job: string;
begin
     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                                 |
     //#|      Description     : 년별급여집계테이블을 조회한다.(GB8240T에서 필요함)  |
     //#|      AUTHOR          : 김대현                                              |
     //#|      Relational Table: GBYSALTT                                            |
     //#+----------------------------------------------------------------------------+
               {당직비 계산 일자}
     if Length(sDate) > 6 then
          sYM := Copy(sDate, 1, 6)
     else
          sYM := sDate;
     sYM := sped_Year.Text;
//     gJobtype := JobType1Check(rg_Jobtype1.ItemIndex);

     gJobtype := JobType1_3_NCheck(rg_Jobtype1.ItemIndex-1);

//     s_job := dblcbx_Jobtype.KeyValue;

     try
          GASPLHS := TGASPLHS.create(Application);
          GASPLHS.Lbl_Message.Caption := '자료조회 중입니다...';
          GASPLHS.Show;
          GASPLHS.Refresh;

          with CDSet1 do
          begin
               Memo1.Text := '';
               Sql.Clear;
               Sql.Add('  SELECT                                                                       ');
               Sql.Add('                 /*본봉100%*/            SUM(A.PYMT_HUND  )     PYMT_HUND,     ');
               Sql.Add('                 /*본봉*/                SUM(A.PYMT_BON   )     PYMT_BON,      ');
               Sql.Add('                 /*직책수당*/            SUM(A.DUTY_ALW   )     DUTY_ALW,      ');
               Sql.Add('                 /*직무수당*/            SUM(A.JOB_ALW    )     JOB_ALW,       ');
               Sql.Add('                 /*진료수당*/            SUM(A.TRT_ALW    )     TRT_ALW,       ');
               Sql.Add('                 /*지정진료수당*/        SUM(A.PRTRT_ALW  )     PRTRT_ALW,     ');
               Sql.Add('                 /*기술수당*/            SUM(A.TECH_ALW   )     TECH_ALW,      ');
               Sql.Add('                 /*출납수당*/            SUM(A.MNTR_ALW   )     MNTR_ALW,      ');
               Sql.Add('                 /*별정수당*/            SUM(A.SPEC_ALW   )     SPEC_ALW,      ');
               Sql.Add('                 /*감사수당*/            SUM(A.AUDT_ALW   )     AUDT_ALW,      ');
               Sql.Add('                 /*비서수당*/            SUM(A.SEC_ALW    )     SEC_ALW,       ');
               Sql.Add('                 /*반장수당*/            SUM(A.LDR_ALW    )     LDR_ALW,       ');
               Sql.Add('                 /*정액수당*/            SUM(A.FXMN_ALW   )     FXMN_ALW,      ');
               Sql.Add('                 /*장기근속수당*/        SUM(A.LTERM_ALW  )     LTERM_ALW,     ');
               Sql.Add('                 /*가계보조수당*/        SUM(A.LVSPRT_ALW )     LVSPRT_ALW,    ');
               Sql.Add('                 /*급식보조비*/          SUM(A.MEAL_SPRT_M)     MEAL_SPRT_M,   ');
               Sql.Add('                 /*교통보조비*/          SUM(A.TRAF_SPRT_M)     TRAF_SPRT_M,   ');
               Sql.Add('                 /*가족수당*/            SUM(A.FAMLY_ALW  )     FAMLY_ALW,     ');
               Sql.Add('                 /*위험수당*/            SUM(A.DNGR_ALW   )     DNGR_ALW,      ');
               Sql.Add('                 /*대우수당*/            SUM(A.DWOO_ALW   )     DWOO_ALW,      ');
               Sql.Add('                 /*기타수당1*/           SUM(A.OTH1_ALW   )     OTH1_ALW,      ');
               Sql.Add('                 /*기타수당2*/           SUM(A.OTH2_ALW   )     OTH2_ALW,      ');
               Sql.Add('                 /*기타수당3*/           SUM(A.OTH3_ALW   )     OTH3_ALW,      ');
               Sql.Add('                 /*기타수당3*/           SUM(A.OTH5_ALW   )     OTH5_ALW,      ');
               Sql.Add('                 /*상여수당*/            SUM(A.BNS_ALW    )     BNS_ALW,       ');
               Sql.Add('                 /*기타수당3*/           SUM(A.SDAY_ALW   )     SDAY_ALW,      ');
               Sql.Add('                 /*기타지급1*/           SUM(A.OTHER_PY1  )     OTHER_PY1,     ');
               Sql.Add('                 /*기타지급2*/           SUM(A.OTHER_PY2  )     OTHER_PY2,     ');
               Sql.Add('                 /*급여조정*/            SUM(A.OTHER_PY3  )     OTHER_PY3,     ');

               Sql.Add('                 /*선택적복지*/          SUM(A.WFARE_ALW  )     WFARE_ALW,     ');
               Sql.Add('                 /*선택적복지초과*/      SUM(A.OTH_WFARE  )     OTH_WFARE,     ');

               Sql.Add('                 /*중고학자금*/          SUM(A.TEEN_FEE   )     TEEN_FEE,      ');
               Sql.Add('                 /*대학학비보조*/        SUM(A.UNIV_SPRT  )     UNIV_SPRT,     ');
               Sql.Add('                 /*업무보조비*/          SUM(A.PRMT_ALW   )     PRMT_ALW,      ');
               Sql.Add('                 /*휴일근무수당*/        SUM(A.HOLI_ALW   )     HOLI_ALW,      ');
               Sql.Add('                 /*시간외수당*/          SUM(A.OT_ALW     )     OT_ALW,        ');
               Sql.Add('                 /*야간근무수당*/        SUM(A.NGT_ALW    )     NGT_ALW,       ');
               Sql.Add('                 /*통상야근수당*/        SUM(A.NNGT_ALW   )     NNGT_ALW,      ');
               Sql.Add('                /*야간가산금 */          SUM(A.COO_TRT_ALW)     COO_TRT_ALW,   ');
               Sql.Add('                 /*시간제시간급*/        SUM(A.PTM_PTMPY  )     PTM_PTMPY,     ');
               Sql.Add('                 /*시간제ＯＴ수당*/      SUM(A.PTM_OTPY   )     PTM_OTPY,      ');
               Sql.Add('                 /*상여금*/              SUM(A.BNS        )     BNS,           ');
               Sql.Add('                 /*특별상여금*/          SUM(A.SPC_BNS    )     SPC_BNS,       ');
               Sql.Add('                 /*체력단련비*/          SUM(A.PTRAIN_MN  )     PTRAIN_MN,     ');
               Sql.Add('                 /*정근수당*/            SUM(A.ATT_ALW    )     ATT_ALW,       ');
               Sql.Add('                 /*성과급*/              SUM(A.INCNTIV    )     INCNTIV,       ');
               Sql.Add('                 /*연월차수당*/          SUM(A.NOREST_ALW )     NOREST_ALW,    ');
               Sql.Add('                 /*급여갑근세*/          SUM(A.PY_GATAX   )     PY_GATAX,      ');
               Sql.Add('                 /*급여세액공제*/        SUM(A.PY_TAX_D   )     PY_TAX_D,      ');
               Sql.Add('                 /*급여기금출연금*/      SUM(A.PY_FUND_MN )     PY_FUND_MN,    ');
               Sql.Add('                 /*갑근세징수액*/        SUM(A.PY_GATAX_C )     PY_GATAX_C,    ');
               Sql.Add('                 /*급여주민세*/          SUM(A.PY_RES_TAX )     PY_RES_TAX,    ');
               Sql.Add('                 /*상여갑근세*/          SUM(A.BNS_GATAX  )     BNS_GATAX,     ');
               Sql.Add('                 /*상여세액공제*/        SUM(A.BNS_TAX_D  )     BNS_TAX_D,     ');
               Sql.Add('                 /*상여기금출연*/        SUM(A.BNS_FUND_MN)     BNS_FUND_MN,   ');
               Sql.Add('                 /*상여갑근세징수*/      SUM(A.BNS_GATAX_C)     BNS_GATAX_C,   ');
               Sql.Add('                 /*상여주민세*/          SUM(A.BNS_RES_TAX)     BNS_RES_TAX,   ');
               Sql.Add('                 /*재형저축*/            SUM(A.JAEH_SVG   )     JAEH_SVG,      ');
               Sql.Add('                 /*근로자장기저축*/      SUM(A.WKER_SVG   )     WKER_SVG,      ');
               Sql.Add('                 /*농어촌특별세*/        SUM(A.RURAL_TAX  )     RURAL_TAX,     ');
               Sql.Add('                 /*비과세*/              SUM(A.EXEMPT     )     EXEMPT,        ');
               Sql.Add('                 /*교원공제금*/          SUM(A.TEACH_MN   )     TEACH_MN,      ');
               Sql.Add('                 /*교원공제대출*/        SUM(A.TEACH_LND  )     TEACH_LND,     ');
               Sql.Add('                 /*국민연금*/            SUM(A.NPEN_MONY  )     NPEN_MONY,     ');
               Sql.Add('                 /*의료보험료*/          SUM(A.CAREINS_MN )     CAREINS_MN,    ');
               Sql.Add('                 /*의료보험료*/          SUM(A.SPARE_1 )        SPARE_1,       ');
               Sql.Add('                 /*의료보험료*/          SUM(A.SPARE_2 )        SPARE_2,       ');
               Sql.Add('                 /*마을금고상환*/        SUM(A.VILBNK_RPY )     VILBNK_RPY,    ');
               Sql.Add('                 /*노조회비*/            SUM(A.UNFEE_DED  )     UNFEE_DED,     ');
               Sql.Add('                 /*기숙사비*/            SUM(A.DON_DED    )     DON_DED,       ');
               Sql.Add('                 /*장기발전기금*/        SUM(A.LFUND_DED  )     LFUND_DED,     ');
               Sql.Add('                 /*간호협회비*/          SUM(A.ASCN_DED   )     ASCN_DED,      ');
               Sql.Add('                 /*함수회비*/            SUM(A.HAMSU_DED  )     HAMSU_DED,     ');
               Sql.Add('                 /*주차요금*/            SUM(A.PARKI_DED  )     PARKI_DED,     ');
               Sql.Add('                 /*은행대출상환*/        SUM(A.BNKLN_DED  )     BNKLN_DED,     ');
               Sql.Add('                 /*기부금*/              SUM(A.DONAT_MONY )     DONAT_MONY,    ');
               Sql.Add('                 /*기타테니스*/          SUM(CASE A.JOBTYPE1_CD WHEN ''3'' THEN A.OTH_TENNIS ELSE 0 END )   OTH_TENNIS1, ');
               Sql.Add('                 /*기타의국*/            SUM(A.OTH_DR     )     OTH_DR,        ');
               Sql.Add('                 /*기타내과임상*/        SUM(A.OTH_INLAB  )     OTH_INLAB,     ');
               Sql.Add('                 /*기타공제1*/           SUM(A.OTH_D_MN1  )     OTH_D_MN1,     ');
               Sql.Add('                 /*기타공제2*/           SUM(A.OTH_D_MN2  )     OTH_D_MN2,     ');
               Sql.Add('                 /*정산예치금*/          SUM(A.DEPOSIT    )     DEPOSIT,       ');
               Sql.Add('                 /*의과치과회비*/        SUM(CASE A.JOBTYPE1_CD WHEN ''2'' THEN A.OTH_TENNIS ELSE 0 END )   OTH_TENNIS2, ');
               Sql.Add('                 /*고용보험*/            SUM(A.EMP_INS    )     EMP_INS,       ');
               Sql.Add('                 /*산재보험*/            SUM(A.INDI_INS   )     INDI_INS,      ');
               Sql.Add('                 /*공제액계*/            SUM(A.D_MONY_SUM )     D_MONY_SUM,    ');
               Sql.Add('                 /*급여총액*/            SUM(A.PY_T_SUM   )     PY_T_SUM,      ');
               Sql.Add('                 /*실수령액*/            SUM(A.NETINCOM   )     NETINCOM,      ');
               Sql.Add('                 /*채권가압류*/          SUM(A.CREDIT_FS  )     CREDIT_FS,     ');
               Sql.Add('                 /*당직비*/              SUM(A.ONWTCH_MN  )     ONWTCH_MN,     ');
               Sql.Add('                 /*명절휴가비*/          SUM(A.TVAC_BON   )     TVAC_BON,      ');
               Sql.Add('                 /*명절휴가비*/          SUM(A.STVAC_BON   )    STVAC_BON,      ');
               Sql.Add('                 /*연구보조비*/          SUM(A.RSRCH_ALW  )     RSRCH_ALW,     ');
               Sql.Add('                 /*국고교원보조*/        SUM(A.NT_TEACH_S )     NT_TEACH_S,    ');
               Sql.Add('                 /*정액교육지원비*/      SUM(A.FX_EDU_S   )     FX_EDU_S,      ');
               Sql.Add('                 /*교재연구비*/          SUM(A.TEXT_RSRCH )     TEXT_RSRCH,    ');
               Sql.Add('                 /*교수직연구비*/        SUM(A.PROF_RSRCH )     PROF_RSRCH,    ');
               Sql.Add('                 /*교수직치과성과급*/    SUM(A.PROF_DENBN )     PROF_DENBN,    ');
               Sql.Add('                 /*명절근무수당*/        SUM(A.TVAC_WKALW )     TVAC_WKALW,    ');
               Sql.Add('                 /*별정직책수당*/        SUM(A.SP_C_ALW   )     SP_C_ALW,      ');
               Sql.Add('                 /*별정업무보조수당*/    SUM(A.SP_P_ALW   )     SP_P_ALW,      ');
               Sql.Add('                 /*별정전문직수당*/      SUM(A.SP_E_ALW   )     SP_E_ALW,      ');
               Sql.Add('                 /*통상임금*/            SUM(A.NORMAL_SAL )     NORMAL_SAL,    ');
               Sql.Add('                 /*통상임금*/            0                      OTH_WFARE,     ');
               Sql.Add('                                         SUM(0.000)             ONWATCH_TOT   ');
               Sql.Add('    FROM GBYSALTT A                                                            ');
               Sql.Add('   WHERE 1    =   1  ');
               if Trim(sYM) <> '' then
                    Sql.Add('     AND A.PY_YR       =  ' + '''' + Trim(sYM) + '''  ');
               if Trim(gJobtype) <> '' then
                    Sql.Add('     AND A.JOBTYPE1_CD = ISNULL(' + '''' + Trim(gJobtype) + ''', A.JOBTYPE1_CD ) ');
//               if Trim(s_job) <> '' then
//                    Sql.Add('     AND A.JOBTYPE_CD = ISNULL(' + '''' + Trim(s_job) + ''', A.JOBTYPE_CD )  ');
               if Trim(ed_ID.Text) <> '' then
                    Sql.Add('       AND A.ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''', A.ID ) ');
               Memo1.Text := Sql.Text;
               Open;
          end;
     finally
          GASPLHS.Hide;
          GASPLHS.Free;
     end;
end;

procedure TGB8240S.prQueryRet;
begin
     if (gbx_Id.Visible = True) and (Length(ed_id.Text) < 5) then
     begin
          ShowMessage('개인번호를 정확히 입력하여 주십시요!');
          ed_Id.SetFocus;
          ed_Id.SelectAll;
          exit;
     end;
     try
          sysDelay(1);

          if ((rg_File.ItemIndex = 0) or (rg_File.ItemIndex = 1)) then {월별급여 선택시}
               PMonthPaySelect_Routine
          else {누적을 선택시}
               PYearPaySelect_Routine;
          if CDSet1.RecordCount < 1 then
          begin
               ShowMessage('자료가 없습니다');
               Exit;
          end;

          with stgd_List do
          begin
               Cells[1, 0] :=  Format('%16.0n', [CDSet1PYMT_HUND.Value]);
               Cells[1, 1] :=  Format('%16.0n', [CDSet1PYMT_BON.Value]);
               Cells[1, 2] :=  Format('%16.0n', [CDSet1DUTY_ALW.Value]);
               Cells[1, 3] :=  Format('%16.0n', [CDSet1OTH5_ALW.Value]);
               Cells[1, 4] :=  Format('%16.0n', [CDSet1BNS_ALW.Value]);
               Cells[1, 5] :=  Format('%16.0n', [CDSet1SDAY_ALW.Value]);
               Cells[1, 6] :=  Format('%16.0n', [CDSet1TRAF_SPRT_M.Value]);
               Cells[1, 7] :=  Format('%16.0n', [CDSet1FAMLY_ALW.Value]);
               Cells[1, 8] :=  Format('%16.0n', [CDSet1OTH2_ALW.Value]);
               Cells[1, 9] :=  Format('%16.0n', [CDSet1TEEN_FEE.Value]);
               Cells[1, 10] := Format('%16.0n', [CDSet1UNIV_SPRT.Value]);
               Cells[1, 11] := Format('%16.0n', [CDSet1OTHER_PY3.Value]);
               Cells[1, 12] := '';
               Cells[1, 13] := '';

               Cells[3, 0] :=  Format('%16.0n', [CDSet1HOLI_ALW.Value]);   
               Cells[3, 1] :=  Format('%16.0n', [CDSet1OT_ALW.Value]);     
               Cells[3, 2] :=  Format('%16.0n', [CDSet1NGT_ALW.Value]);    
               Cells[3, 3] :=  Format('%16.0n', [CDSet1PTM_PTMPY.Value]);  
               Cells[3, 4] :=  Format('%16.0n', [CDSet1BNS.Value]);        
               Cells[3, 5] :=  Format('%16.0n', [CDSet1SPC_BNS.Value]);                   
               Cells[3, 6] :=  Format('%16.0n', [CDSet1NOREST_ALW.Value]);                
               Cells[3, 7] :=  Format('%16.0n', [CDSet1TVAC_BON.Value]);
               Cells[3, 8] :=  Format('%16.0n', [CDSet1STVAC_BON.Value]);
               Cells[3, 9] :=  Format('%16.0n', [CDSet1WFARE_ALW.Value]);
               Cells[3, 10] := '';                                                        
               Cells[3, 11] := '';                                                        
               Cells[3, 12] := '';
               Cells[3, 13] := '';

               Cells[5, 0] :=  Format('%16.0n', [CDSet1NORMAL_SAL.Value]);
               Cells[5, 1] :=  Format('%16.0n', [CDSet1PY_GATAX.Value]);
               Cells[5, 2] :=  Format('%16.0n', [CDSet1PY_TAX_D.Value]);
               Cells[5, 3] :=  Format('%16.0n', [CDSet1PY_GATAX_C.Value]);
               Cells[5, 4] :=  Format('%16.0n', [CDSet1PY_RES_TAX.Value]);
               Cells[5, 5] :=  Format('%16.0n', [CDSet1BNS_GATAX.Value]);
               Cells[5, 6] :=  Format('%16.0n', [CDSet1BNS_TAX_D.Value]);
               Cells[5, 7] :=  Format('%16.0n', [CDSet1BNS_GATAX_C.Value]);
               Cells[5, 8] :=  Format('%16.0n', [CDSet1BNS_RES_TAX.Value]);
               Cells[5, 9] :=  Format('%16.0n', [CDSet1RURAL_TAX.Value]);
               Cells[5, 10] := Format('%16.0n', [CDSet1EXEMPT.Value]);
               Cells[5, 11] := Format('%16.0n', [CDSet1NPEN_MONY.Value]);
               Cells[5, 12] := Format('%16.0n', [CDSet1SPARE_2.Value]);
               Cells[5, 13] := Format('%16.0n', [CDSet1SPARE_1.Value]);

               Cells[7, 0] :=  Format('%16.0n', [CDSet1DONAT_MONY.Value]);
               Cells[7, 1] :=  Format('%16.0n', [CDSet1OTH_TENNIS1.Value]);
               Cells[7, 2] :=  Format('%16.0n', [CDSet1OTH_D_MN2.Value]);
               Cells[7, 3] :=  Format('%16.0n', [CDSet1EMP_INS.Value]);
               Cells[7, 4] :=  Format('%16.0n', [CDSet1INDI_INS.Value]);
               Cells[7, 5] :=  Format('%16.0n', [CDSet1D_MONY_SUM.Value]);
               Cells[7, 6] :=  Format('%16.0n', [CDSet1PY_T_SUM.Value]);
               Cells[7, 7] :=  Format('%16.0n', [CDSet1NETINCOM.Value]);
               Cells[7, 8] :=  Format('%16.0n', [CDSet1CREDIT_FS.Value]);
               Cells[7, 9] :=  Format('%16.0n', [CDSet1OTH_WFARE.Value]);
               Cells[7, 10] := '';
               Cells[7, 11] := '';
               Cells[7, 12] := '';
               Cells[7, 13] := '';

               //Cells[7,25] := Format('%16.0n',[  CDSet1ONWATCH_TOT.Value]);
          end;
     finally
     end;
end;

procedure TGB8240S.cbxListKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = vk_delete then
          cbxList.ItemIndex := -1;
end;

procedure TGB8240S.mskYMKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = vk_Return then
          prPayList_n(1, 0, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
     else if key = vk_Up then
          spbt_YMUpClick(Sender)
     else if key = vk_Down then
          spbt_YMDownClick(Sender);
end;

procedure TGB8240S.cbxListChange(Sender: TObject);
begin
     if cbxList.Text <> '' then
     begin
          CDSet_List.RecNo := cbxList.ItemIndex + 1;

//          rg_Jobtype1.ItemIndex := JobType1_Idx_Check(CDSet_List.FieldByName('JOBTYPE1_CD').Value)+1;
          dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
//          dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
     end;
end;

procedure TGB8240S.rg_Jobtype11Click(Sender: TObject);
var
     sFilter: string;
begin

//     if rg_Jobtype1.ItemIndex = 0 then
//     begin
//          {'전체'를 선택하면 목록상자, 지급코드, 지급병원, 조회구분을 초기화 시킴}
//          cbxList.ItemIndex := -1;
//          dblcbx_Pycd.KeyValue := '';
//          dblcbx_Hospi_Cls.KeyValue := '';
//          rg_Query_Cls.ItemIndex := 0;
//     end;

     {직종이 바뀌면 목록상자 초기화}
     if CDSet_List.Active = True then
          if rg_Jobtype1.ItemIndex <> StrToInt(CDSet_List.FieldByName('JOBTYPE1_CD').Value) then
               cbxList.ItemIndex := -1;
{
     dblcbx_Jobtype.KeyValue := '';
     case rg_Jobtype1.ItemIndex of
          0: sFilter := '';
          1: sFilter := '(' +
               'CCD <> ''14'' or CCD <> ''15'' or ' +
                    'CCD <> ''16'' or CCD <> ''46'' or ' +
                    'CCD <> ''92'' or CCD <> ''95'' or ' +
                    'CCD <> ''96'' or CCD <> ''97'' or ' +
                    'CCD <> ''10'' or CCD <> ''11'' or ' +
                    'CCD <> ''12'' or CCD <> ''13'' or ' +
                    'CCD <> ''20'' or CCD <> ''21'' or ' +
                    'CCD <> ''22'' or CCD <> ''23'' or ' +
                    'CCD <> ''80'' or CCD <> ''45'' or ' +
                    'CCD <> ''61'' or CCD <> ''62'' or ' +
                    'CCD <> ''63'' )';
          2: sFilter := '(CCD = ''14'' or CCD = ''15'' or ' +
               ' CCD = ''16'' or CCD = ''46'' or ' +
                    ' CCD = ''92'' or CCD = ''95'' or ' +
                    ' CCD = ''96'' or CCD = ''97'')';
          3: sFilter := '(CCD = ''10'' or CCD = ''11'' or ' +
               ' CCD = ''12'' or CCD = ''13'' or ' +
                    ' CCD = ''20'' or CCD = ''21'' or ' +
                    ' CCD = ''22'' or CCD = ''23'' or ' +
                    ' CCD = ''80'' or CCD = ''45'')';
          4: sFilter := '(CCD = ''61'' or CCD = ''62'' or ' +
               ' CCD = ''63'')';

     end;
     CDSet_Jobtype.Filter := '';
     CDSet_Jobtype.Filter := sFilter;
     CDSet_Jobtype.Filtered := True;
}
end;

procedure TGB8240S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = vk_delete then
          dblcbx_Pycd.KeyValue := '';
end;

procedure TGB8240S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if Key = vk_delete then
          dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB8240S.dblcbx_PycdClick(Sender: TObject);
begin
     if CDSet_List.Active = True then
          if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value then
               cbxList.ItemIndex := -1;
end;

procedure TGB8240S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
     if CDSet_List.Active = True then
          if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value then
               cbxList.ItemIndex := -1;
end;

procedure TGB8240S.spbt_YMDownClick(Sender: TObject);
begin
     if ActiveControl.Name <> mskYM.Name then
          mskYM.SetFocus;
     prDateUpDn_n(-1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
     if rg_File.ItemIndex = 0 then
          prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
     else
          prSasoList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TGB8240S.spbt_YMUpClick(Sender: TObject);
begin
     if ActiveControl.Name <> mskYM.Name then
          mskYM.SetFocus;
     prDateUpDn_n(1, mskYM, cbxList, rg_Jobtype1, dblcbx_Pycd, dblcbx_Hospi_Cls);
     if rg_File.ItemIndex = 0 then
          prPayList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List)
     else
          prSasoList_n(1, 1, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TGB8240S.mskYMEnter(Sender: TObject);
begin
     mskYM.SelStart := 7;
end;

procedure TGB8240S.cbxListEnter(Sender: TObject);
begin
     prPayList_n(0, 0, 0, mskYM, cbxList, rg_Jobtype1, CDSet_List);
end;

procedure TGB8240S.rg_File1Click(Sender: TObject);
begin
     if CDSet1.Active then
          CDSet1.Active := False;

     if ((rg_File.ItemIndex = 0) or (rg_File.ItemIndex = 1)) then
     begin
          //CDSet1.ProviderName := EP_MOSALT.Name;
          gbx_mosalt.Visible := True;
          gbx_ysaltt.Visible := False;
     end
     else
     begin
          //CDSet1.ProviderName := EP_YEAR.Name;
          gbx_mosalt.Visible := False;
          gbx_ysaltt.Visible := True;
     end;
end;

procedure TGB8240S.FormKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB8240S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
     if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := False;
end;

procedure TGB8240S.BitBtn1Click(Sender: TObject);
var
     i: LongInt;
     iRow, iCol: integer;
     Cnt: Integer;
begin
     if CDSet1.IsEmpty then
          exit;

     AdvExcel1.Connect;
     if not AdvExcel1.Connected then
     begin
          MessageDlg('Excel을 찾을수 없습니다.', mtError, [mbOk], 0);
          Exit;
     end;

     try
          Screen.Cursor := crHourGlass;
          Application.ProcessMessages;

          AdvExcel1.StartTable;

          with CDSet1 do
          begin
               First;
               DisableControls;
               iRow := 1;
               Cnt := 1;

               for iCol := 0 to FieldCount - 1 do
               begin //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
                    if (Fields[iCol].tag = 0) then
                    begin
                         // Title
                         AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].DisplayName);
                         Inc(Cnt);
                    end;
               end;
               iRow := 2;

               First;
               while not EOF do
               begin
                    Cnt := 1;
                    for iCol := 0 to FieldCount - 1 do
                    begin
                         if (Fields[iCol].tag <> 0) then
                         begin
                              Continue;
                         end;

                         if (Pos('DTE', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, InsertBar(Fields[iCol].AsString))
                         else if (Pos('SSN', UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
                              AdvExcel1.PutStrAt(iRow, Cnt, Copy(Fields[iCol].AsString, 1, 6) + '-' + Copy(Fields[iCol].AsString, 7, 7))
                         else
                              AdvExcel1.PutStrAt(iRow, Cnt, Fields[iCol].AsString);

                         Inc(Cnt);

                    end;
                    Next;
                    iRow := iRow + 1; //다음 row로 이동
               end;
          end;

     finally
          CDSet1.EnableControls;
          AdvExcel1.EndTable;
          AdvExcel1.Disconnect;
          Screen.Cursor := crDefault;
     end;
end;

end.

