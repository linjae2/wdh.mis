unit GB9960T;

interface

uses
     Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
     ComCtrls, Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Mask, AxCtrls, SERPCOMM,
     OleCtrls, vcf1, Db, UltraGrid, DBCtrls, ADODB, BaseGrid, AdvGrid,
  RzPanel, RzRadGrp, AdvObj;

type
     TGB9960S = class(TForm)
          Panel1: TPanel;
          DS1: TDataSource;
          Pnl_Progress: TPanel;
          Label9: TLabel;
          PgBar: TProgressBar;
          Panel2: TPanel;
          Label6: TLabel;
          bbt_Query: TBitBtn;
          ed_Id: TEdit;
          dtp_Pydt: TDateTimePicker;
          ed_Name: TEdit;
          dblcbx_Pycd: TDBLookupComboBox;
          dblcbx_Hospi_Cls: TDBLookupComboBox;
          CDSet1: TADOQuery;
          Memo1: TMemo;
          StatusBar1: TStatusBar;
          UpdateQuery: TADOQuery;
          stgd_Data: TAdvStringGrid;
    bbt_Exit: TBitBtn;
    RzPanel3: TRzPanel;
    rg_JobType: TRzRadioGroup;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    RzPanel4: TRzPanel;
          procedure FormClose(Sender: TObject; var Action: TCloseAction);
          procedure bbt_ExitClick(Sender: TObject);
          procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
          procedure stgd_DataSelectCell(Sender: TObject; Col, Row: Integer;
               var CanSelect: Boolean);
          procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure ed_IdExit(Sender: TObject);
          procedure bbt_QueryClick(Sender: TObject);
          procedure stgd_DataKeyPress(Sender: TObject; var Key: Char);
          procedure FormShow(Sender: TObject);
          procedure FormCreate(Sender: TObject);
          procedure bbt_InsertClick(Sender: TObject);
          procedure rg_FileClick(Sender: TObject);
          procedure FormKeyDown(Sender: TObject; var Key: Word;
               Shift: TShiftState);
          procedure stgd_DataCanEditCell(Sender: TObject; ARow, ACol: Integer;
               var CanEdit: Boolean);
          procedure stgd_DataCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
               State: Boolean);
          procedure stgd_DataGetAlignment(Sender: TObject; ARow, ACol: Integer;
               var HAlign: TAlignment; var VAlign: TVAlignment);
          procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
               Rect: TRect; State: TGridDrawState);
    procedure ed_IdChange(Sender: TObject);
     private
          { Private declarations }
          gJobtype: string; {처리 직종을 위한 변수}
          procedure prQueryRet;
          procedure StrGrid_Setting;
          function DCut_10(x: Integer): Integer;
     public
          { Public declarations }
     end;

var
     GB9960S: TGB9960S;

implementation

uses mUtils, comfunc, GBDMT, PCLASS2, GASPLHT;

{$R *.DFM}

procedure TGB9960S.FormCreate(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_Pydt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     dblcbx_Pycd.KeyValue := '1';
     dblcbx_Hospi_Cls.KeyValue := '1';
end;


procedure TGB9960S.StrGrid_Setting;
var
     i, j: Integer;
begin
     for i := 1 to stgd_Data.RowCount - 1 do
     begin
          for j := 1 to stgd_Data.ColCount - 1 do
          begin
               stgd_Data.Cells[j, i] := '';
          end;
     end;

     stgd_Data.Cells[0, 0] := '';
     stgd_Data.Cells[1, 0] := '';
     stgd_Data.Cells[2, 0] := '급여항목';
     stgd_Data.Cells[3, 0] := '항목필드';
     stgd_Data.Cells[4, 0] := '급여내역';
     stgd_Data.Cells[5, 0] := '소급내역';
     stgd_Data.Cells[6, 0] := '소급차액';

     stgd_Data.Cells[2, 1] := '본봉100%'; stgd_Data.Cells[8, 1] := 'S'; stgd_Data.Cells[9, 1] := ''; stgd_Data.Cells[3, 1] := 'PYMT_HUND';
     stgd_Data.Cells[2, 2] := '본봉'; stgd_Data.Cells[8, 2] := 'S'; stgd_Data.Cells[9, 2] := ''; stgd_Data.Cells[3, 2] := 'PYMT_BON';
     stgd_Data.Cells[2, 3] := '상여금'; stgd_Data.Cells[8, 3] := 'S'; stgd_Data.Cells[9, 3] := ''; stgd_Data.Cells[3, 3] := 'BNS';
     stgd_Data.Cells[2, 4] := '특별상여금'; stgd_Data.Cells[8, 4] := 'S'; stgd_Data.Cells[9, 4] := ''; stgd_Data.Cells[3, 4] := 'SPC_BNS';
     stgd_Data.Cells[2, 5] := '가계지원비'; stgd_Data.Cells[8, 5] := 'S'; stgd_Data.Cells[9, 5] := ''; stgd_Data.Cells[3, 5] := 'PTRAIN_MN';
     stgd_Data.Cells[2, 6] := '효도휴가비'; stgd_Data.Cells[8, 6] := 'S'; stgd_Data.Cells[9, 6] := ''; stgd_Data.Cells[3, 6] := 'TVAC_BON';
     stgd_Data.Cells[2, 7] := '대민업무지원비'; stgd_Data.Cells[8, 7] := 'S'; stgd_Data.Cells[9, 7] := ''; stgd_Data.Cells[3, 7] := 'OTH1_ALW';
     stgd_Data.Cells[2, 8] := '업무보조비'; stgd_Data.Cells[8, 8] := 'S'; stgd_Data.Cells[9, 8] := ''; stgd_Data.Cells[3, 8] := 'PRMT_ALW';
     stgd_Data.Cells[2, 9] := '직책수당'; stgd_Data.Cells[8, 9] := 'S'; stgd_Data.Cells[9, 9] := ''; stgd_Data.Cells[3, 9] := 'DUTY_ALW';
     stgd_Data.Cells[2, 10] := '장기근속수당'; stgd_Data.Cells[8, 10] := 'S'; stgd_Data.Cells[9, 10] := ''; stgd_Data.Cells[3, 10] := 'LTERM_ALW';
     stgd_Data.Cells[2, 11] := '가계보조수당'; stgd_Data.Cells[8, 11] := 'S'; stgd_Data.Cells[9, 11] := ''; stgd_Data.Cells[3, 11] := 'LVSPRT_ALW';
     stgd_Data.Cells[2, 12] := '기술수당'; stgd_Data.Cells[8, 12] := 'S'; stgd_Data.Cells[9, 12] := ''; stgd_Data.Cells[3, 12] := 'TECH_ALW';
     stgd_Data.Cells[2, 13] := '별정수당'; stgd_Data.Cells[8, 13] := 'S'; stgd_Data.Cells[9, 13] := ''; stgd_Data.Cells[3, 13] := 'SPEC_ALW';
     stgd_Data.Cells[2, 14] := '위험수당'; stgd_Data.Cells[8, 14] := 'S'; stgd_Data.Cells[9, 14] := ''; stgd_Data.Cells[3, 14] := 'DNGR_ALW';
     stgd_Data.Cells[2, 15] := '가족수당'; stgd_Data.Cells[8, 15] := 'S'; stgd_Data.Cells[9, 15] := 'A'; stgd_Data.Cells[3, 15] := 'FAMLY_ALW';
     stgd_Data.Cells[2, 16] := '출납수당'; stgd_Data.Cells[8, 16] := 'S'; stgd_Data.Cells[9, 16] := ''; stgd_Data.Cells[3, 16] := 'MNTR_ALW';
     stgd_Data.Cells[2, 17] := '급식보조비'; stgd_Data.Cells[8, 17] := 'S'; stgd_Data.Cells[9, 17] := ''; stgd_Data.Cells[3, 17] := 'MEAL_SPRT_M';
     stgd_Data.Cells[2, 18] := '교통보조비'; stgd_Data.Cells[8, 18] := 'S'; stgd_Data.Cells[9, 18] := ''; stgd_Data.Cells[3, 18] := 'TRAF_SPRT_M';
     stgd_Data.Cells[2, 19] := '중고학자금'; stgd_Data.Cells[8, 19] := 'S'; stgd_Data.Cells[9, 19] := 'A'; stgd_Data.Cells[3, 19] := 'TEEN_FEE';
     stgd_Data.Cells[2, 20] := '대학학비보조'; stgd_Data.Cells[8, 20] := 'S'; stgd_Data.Cells[9, 20] := 'A'; stgd_Data.Cells[3, 20] := 'UNIV_SPRT';
     stgd_Data.Cells[2, 21] := '비서수당'; stgd_Data.Cells[8, 21] := 'S'; stgd_Data.Cells[9, 21] := ''; stgd_Data.Cells[3, 21] := 'SEC_ALW';
     stgd_Data.Cells[2, 22] := '대우수당'; stgd_Data.Cells[8, 22] := 'S'; stgd_Data.Cells[9, 22] := ''; stgd_Data.Cells[3, 22] := 'DWOO_ALW';
     stgd_Data.Cells[2, 23] := '감사수당'; stgd_Data.Cells[8, 23] := 'S'; stgd_Data.Cells[9, 23] := ''; stgd_Data.Cells[3, 23] := 'AUDT_ALW';
     stgd_Data.Cells[2, 24] := '휴일근무수당'; stgd_Data.Cells[8, 24] := 'S'; stgd_Data.Cells[9, 24] := ''; stgd_Data.Cells[3, 24] := 'HOLI_ALW';
     stgd_Data.Cells[2, 25] := '시간외수당'; stgd_Data.Cells[8, 25] := 'S'; stgd_Data.Cells[9, 25] := ''; stgd_Data.Cells[3, 25] := 'OT_ALW';
     stgd_Data.Cells[2, 26] := '야간근무수당'; stgd_Data.Cells[8, 26] := 'S'; stgd_Data.Cells[9, 26] := ''; stgd_Data.Cells[3, 26] := 'NGT_ALW';
     stgd_Data.Cells[2, 27] := '통상야근수당'; stgd_Data.Cells[8, 27] := 'S'; stgd_Data.Cells[9, 27] := ''; stgd_Data.Cells[3, 27] := 'NNGT_ALW';
     stgd_Data.Cells[2, 28] := '야간가산금'; stgd_Data.Cells[8, 28] := 'S'; stgd_Data.Cells[9, 28] := ''; stgd_Data.Cells[3, 28] := 'COO_TRT_ALW';
     stgd_Data.Cells[2, 29] := '명절근무수당'; stgd_Data.Cells[8, 29] := 'S'; stgd_Data.Cells[9, 29] := ''; stgd_Data.Cells[3, 29] := 'TVAC_WKALW';
     stgd_Data.Cells[2, 30] := '당직비'; stgd_Data.Cells[8, 30] := 'S'; stgd_Data.Cells[9, 30] := ''; stgd_Data.Cells[3, 30] := 'ONWTCH_MN';
     stgd_Data.Cells[2, 31] := '감정수당'; stgd_Data.Cells[8, 31] := 'S'; stgd_Data.Cells[9, 31] := 'A'; stgd_Data.Cells[3, 31] := 'OTHER_PY1';
     stgd_Data.Cells[2, 32] := '직무수당'; stgd_Data.Cells[8, 32] := 'S'; stgd_Data.Cells[9, 32] := ''; stgd_Data.Cells[3, 32] := 'JOB_ALW';
     stgd_Data.Cells[2, 33] := '진료수당'; stgd_Data.Cells[8, 33] := 'S'; stgd_Data.Cells[9, 33] := ''; stgd_Data.Cells[3, 33] := 'TRT_ALW';
     stgd_Data.Cells[2, 34] := '선택진료수당'; stgd_Data.Cells[8, 34] := 'S'; stgd_Data.Cells[9, 34] := ''; stgd_Data.Cells[3, 34] := 'PRTRT_ALW';
     stgd_Data.Cells[2, 35] := '교수직연구비'; stgd_Data.Cells[8, 35] := 'S'; stgd_Data.Cells[9, 35] := ''; stgd_Data.Cells[3, 35] := 'PROF_RSRCH';
     stgd_Data.Cells[2, 36] := '연구보조비'; stgd_Data.Cells[8, 36] := 'S'; stgd_Data.Cells[9, 36] := ''; stgd_Data.Cells[3, 36] := 'RSRCH_ALW';
     stgd_Data.Cells[2, 37] := '국고교원보조'; stgd_Data.Cells[8, 37] := 'S'; stgd_Data.Cells[9, 37] := ''; stgd_Data.Cells[3, 37] := 'NT_TEACH_S';
     stgd_Data.Cells[2, 38] := '교수직치과성과급'; stgd_Data.Cells[8, 38] := 'S'; stgd_Data.Cells[9, 38] := 'A'; stgd_Data.Cells[3, 38] := 'PROF_DENBN';
     stgd_Data.Cells[2, 39] := '차액보전금'; stgd_Data.Cells[8, 39] := 'S'; stgd_Data.Cells[9, 39] := ''; stgd_Data.Cells[3, 39] := 'OTH_DR';
     stgd_Data.Cells[2, 40] := '보건수당'; stgd_Data.Cells[8, 40] := 'S'; stgd_Data.Cells[9, 40] := ''; stgd_Data.Cells[3, 40] := 'OTH2_ALW';
     stgd_Data.Cells[2, 41] := '생휴공제'; stgd_Data.Cells[8, 41] := 'S'; stgd_Data.Cells[9, 41] := ''; stgd_Data.Cells[3, 41] := 'OTH_D_MN2';
     stgd_Data.Cells[2, 42] := '단시간시간급'; stgd_Data.Cells[8, 42] := 'S'; stgd_Data.Cells[9, 42] := ''; stgd_Data.Cells[3, 42] := 'PTM_PTMPY';
     stgd_Data.Cells[2, 43] := '단시간ＯＴ수당'; stgd_Data.Cells[8, 43] := 'S'; stgd_Data.Cells[9, 43] := ''; stgd_Data.Cells[3, 43] := 'PTM_OTPY';
     stgd_Data.Cells[2, 44] := '기타지급'; stgd_Data.Cells[8, 44] := 'S'; stgd_Data.Cells[9, 44] := ''; stgd_Data.Cells[3, 44] := 'OTHER_PY2';
     stgd_Data.Cells[2, 45] := '연차보전수당'; stgd_Data.Cells[8, 45] := 'S'; stgd_Data.Cells[9, 45] := ''; stgd_Data.Cells[3, 45] := 'NPEN_DCSN';
     stgd_Data.Cells[2, 46] := '연월차수당'; stgd_Data.Cells[8, 46] := 'S'; stgd_Data.Cells[9, 46] := ''; stgd_Data.Cells[3, 46] := 'NOREST_ALW';
     stgd_Data.Cells[2, 47] := '통상임금'; stgd_Data.Cells[8, 47] := 'S'; stgd_Data.Cells[9, 47] := ''; stgd_Data.Cells[3, 47] := 'NORMAL_SAL';
     stgd_Data.Cells[2, 48] := '급여총액'; stgd_Data.Cells[8, 48] := 'S'; stgd_Data.Cells[9, 48] := ''; stgd_Data.Cells[3, 48] := 'PY_T_SUM';
     stgd_Data.Cells[2, 49] := '급여갑근세'; stgd_Data.Cells[8, 49] := ''; stgd_Data.Cells[9, 49] := ''; stgd_Data.Cells[3, 49] := 'PY_GATAX_C';
     stgd_Data.Cells[2, 50] := '상여갑근세'; stgd_Data.Cells[8, 50] := ''; stgd_Data.Cells[9, 50] := ''; stgd_Data.Cells[3, 50] := 'BNS_GATAX_C';
     stgd_Data.Cells[2, 51] := '급여주민세'; stgd_Data.Cells[8, 51] := 'G'; stgd_Data.Cells[9, 51] := ''; stgd_Data.Cells[3, 51] := 'PY_RES_TAX';
     stgd_Data.Cells[2, 52] := '상여주민세'; stgd_Data.Cells[8, 52] := 'G'; stgd_Data.Cells[9, 52] := ''; stgd_Data.Cells[3, 52] := 'BNS_RES_TAX';
     stgd_Data.Cells[2, 53] := '건강보험료'; stgd_Data.Cells[8, 53] := 'G'; stgd_Data.Cells[9, 53] := ''; stgd_Data.Cells[3, 53] := 'CAREINS_MN';
     stgd_Data.Cells[2, 54] := '국민연금'; stgd_Data.Cells[8, 54] := 'G'; stgd_Data.Cells[9, 54] := ''; stgd_Data.Cells[3, 54] := 'NPEN_MONY';
     stgd_Data.Cells[2, 55] := '고용보험'; stgd_Data.Cells[8, 55] := 'G'; stgd_Data.Cells[9, 55] := ''; stgd_Data.Cells[3, 55] := 'EMP_INS';
     stgd_Data.Cells[2, 56] := '교원공제금'; stgd_Data.Cells[8, 56] := 'G'; stgd_Data.Cells[9, 56] := ''; stgd_Data.Cells[3, 56] := 'TEACH_MN';
     stgd_Data.Cells[2, 57] := '교원공제대출'; stgd_Data.Cells[8, 57] := 'G'; stgd_Data.Cells[9, 57] := ''; stgd_Data.Cells[3, 57] := 'TEACH_LND';
     stgd_Data.Cells[2, 58] := '마을금고상환'; stgd_Data.Cells[8, 58] := 'G'; stgd_Data.Cells[9, 58] := ''; stgd_Data.Cells[3, 58] := 'VILBNK_RPY';
     stgd_Data.Cells[2, 59] := '노조회비'; stgd_Data.Cells[8, 59] := 'G'; stgd_Data.Cells[9, 59] := ''; stgd_Data.Cells[3, 59] := 'UNFEE_DED';
     stgd_Data.Cells[2, 60] := '주차요금'; stgd_Data.Cells[8, 60] := 'G'; stgd_Data.Cells[9, 60] := ''; stgd_Data.Cells[3, 60] := 'PARKI_DED';
     stgd_Data.Cells[2, 61] := '정산예치금'; stgd_Data.Cells[8, 61] := 'G'; stgd_Data.Cells[9, 61] := ''; stgd_Data.Cells[3, 61] := 'DEPOSIT';
     stgd_Data.Cells[2, 62] := '채권가압류'; stgd_Data.Cells[8, 62] := 'G'; stgd_Data.Cells[9, 62] := ''; stgd_Data.Cells[3, 62] := 'CREDIT_FS';
     stgd_Data.Cells[2, 63] := '함수회비'; stgd_Data.Cells[8, 63] := 'G'; stgd_Data.Cells[9, 63] := ''; stgd_Data.Cells[3, 63] := 'HAMSU_DED';
     stgd_Data.Cells[2, 64] := '상조회비'; stgd_Data.Cells[8, 64] := 'G'; stgd_Data.Cells[9, 64] := ''; stgd_Data.Cells[3, 64] := 'OTH_INLAB';
     stgd_Data.Cells[2, 65] := '의치과회비'; stgd_Data.Cells[8, 65] := 'G'; stgd_Data.Cells[9, 65] := ''; stgd_Data.Cells[3, 65] := 'OTH_TENNIS';
     stgd_Data.Cells[2, 66] := '기타공제1'; stgd_Data.Cells[8, 66] := 'G'; stgd_Data.Cells[9, 66] := ''; stgd_Data.Cells[3, 66] := 'OTH_D_MN1';
     stgd_Data.Cells[2, 67] := '농어촌특별세'; stgd_Data.Cells[8, 67] := 'G'; stgd_Data.Cells[9, 67] := ''; stgd_Data.Cells[3, 67] := 'RURAL_TAX';
     stgd_Data.Cells[2, 68] := '비과세'; stgd_Data.Cells[8, 68] := 'G'; stgd_Data.Cells[9, 68] := ''; stgd_Data.Cells[3, 68] := 'EXEMPT';
     stgd_Data.Cells[2, 69] := '공제액계'; stgd_Data.Cells[8, 69] := 'D_MONY_SUM'; stgd_Data.Cells[9, 69] := ''; stgd_Data.Cells[3, 69] := 'D_MONY_SUM';
     stgd_Data.Cells[2, 70] := '실수령액'; stgd_Data.Cells[8, 70] := 'S'; stgd_Data.Cells[9, 70] := ''; stgd_Data.Cells[3, 70] := 'NETINCOM';
     stgd_Data.Cells[2, 71] := '반장수당'; stgd_Data.Cells[8, 71] := 'S'; stgd_Data.Cells[9, 71] := ''; stgd_Data.Cells[3, 71] := 'LDR_ALW';
     stgd_Data.Cells[2, 72] := '정액수당'; stgd_Data.Cells[8, 72] := 'S'; stgd_Data.Cells[9, 72] := ''; stgd_Data.Cells[3, 72] := 'FXMN_ALW';
     stgd_Data.Cells[2, 73] := '기타수당'; stgd_Data.Cells[8, 73] := 'S'; stgd_Data.Cells[9, 73] := ''; stgd_Data.Cells[3, 73] := 'OTH3_ALW';
     stgd_Data.Cells[2, 74] := '정근수당'; stgd_Data.Cells[8, 74] := 'S'; stgd_Data.Cells[9, 74] := ''; stgd_Data.Cells[3, 74] := 'ATT_ALW';
     stgd_Data.Cells[2, 75] := '성과급'; stgd_Data.Cells[8, 75] := 'S'; stgd_Data.Cells[9, 75] := 'A'; stgd_Data.Cells[3, 75] := 'INCNTIV';
     stgd_Data.Cells[2, 76] := '급여세액공제'; stgd_Data.Cells[8, 76] := ''; stgd_Data.Cells[9, 76] := ''; stgd_Data.Cells[3, 76] := 'PY_TAX_D';
     stgd_Data.Cells[2, 77] := '급여기금출연금'; stgd_Data.Cells[8, 77] := 'G'; stgd_Data.Cells[9, 77] := ''; stgd_Data.Cells[3, 77] := 'PY_FUND_MN';
     stgd_Data.Cells[2, 78] := '갑근세징수액'; stgd_Data.Cells[8, 78] := 'G'; stgd_Data.Cells[9, 78] := ''; stgd_Data.Cells[3, 78] := 'PY_GATAX';
     stgd_Data.Cells[2, 79] := '상여세액공제'; stgd_Data.Cells[8, 79] := ''; stgd_Data.Cells[9, 79] := ''; stgd_Data.Cells[3, 79] := 'BNS_TAX_D';
     stgd_Data.Cells[2, 80] := '상여기금출연'; stgd_Data.Cells[8, 80] := 'G'; stgd_Data.Cells[9, 80] := ''; stgd_Data.Cells[3, 80] := 'BNS_FUND_MN';
     stgd_Data.Cells[2, 81] := '상여갑근세징수'; stgd_Data.Cells[8, 81] := 'G'; stgd_Data.Cells[9, 81] := ''; stgd_Data.Cells[3, 81] := 'BNS_GATAX';
     stgd_Data.Cells[2, 82] := '재형저축'; stgd_Data.Cells[8, 82] := 'G'; stgd_Data.Cells[9, 82] := ''; stgd_Data.Cells[3, 82] := 'JAEH_SVG';
     stgd_Data.Cells[2, 83] := '근로자장기저축'; stgd_Data.Cells[8, 83] := 'G'; stgd_Data.Cells[9, 83] := ''; stgd_Data.Cells[3, 83] := 'WKER_SVG';
     stgd_Data.Cells[2, 84] := '기숙사비'; stgd_Data.Cells[8, 84] := 'G'; stgd_Data.Cells[9, 84] := ''; stgd_Data.Cells[3, 84] := 'DON_DED';
     stgd_Data.Cells[2, 85] := '장기발전기금'; stgd_Data.Cells[8, 85] := 'G'; stgd_Data.Cells[9, 85] := ''; stgd_Data.Cells[3, 85] := 'LFUND_DED';
     stgd_Data.Cells[2, 86] := '간호협회비'; stgd_Data.Cells[8, 86] := 'G'; stgd_Data.Cells[9, 86] := ''; stgd_Data.Cells[3, 86] := 'ASCN_DED';
     stgd_Data.Cells[2, 87] := '은행대출상환'; stgd_Data.Cells[8, 87] := 'G'; stgd_Data.Cells[9, 87] := ''; stgd_Data.Cells[3, 87] := 'BNKLN_DED';
     stgd_Data.Cells[2, 88] := '기부금'; stgd_Data.Cells[8, 88] := 'G'; stgd_Data.Cells[9, 88] := ''; stgd_Data.Cells[3, 88] := 'DONAT_MONY';
     stgd_Data.Cells[2, 89] := '산재보험'; stgd_Data.Cells[8, 89] := 'G'; stgd_Data.Cells[9, 89] := ''; stgd_Data.Cells[3, 89] := 'INDI_INS';
     stgd_Data.Cells[2, 90] := '업무지원비'; stgd_Data.Cells[8, 90] := 'S'; stgd_Data.Cells[9, 90] := ''; stgd_Data.Cells[3, 90] := 'SP_C_ALW';
     stgd_Data.Cells[2, 91] := '업무연구수당'; stgd_Data.Cells[8, 91] := 'S'; stgd_Data.Cells[9, 91] := ''; stgd_Data.Cells[3, 91] := 'SP_P_ALW';
     stgd_Data.Cells[2, 92] := '별정전문직수당'; stgd_Data.Cells[8, 92] := 'S'; stgd_Data.Cells[9, 92] := ''; stgd_Data.Cells[3, 92] := 'SP_E_ALW';
     stgd_Data.Cells[2, 93] := '보험정산'; stgd_Data.Cells[8, 93] := 'G'; stgd_Data.Cells[9, 93] := ''; stgd_Data.Cells[3, 93] := 'CON_TRT_ALW';
     stgd_Data.Cells[2, 94] := '정액교육지원비'; stgd_Data.Cells[8, 94] := 'S'; stgd_Data.Cells[9, 94] := ''; stgd_Data.Cells[3, 94] := 'FX_EDU_S';
     stgd_Data.Cells[2, 95] := '교재연구비'; stgd_Data.Cells[8, 95] := 'S'; stgd_Data.Cells[9, 95] := ''; stgd_Data.Cells[3, 95] := 'TEXT_RSRCH';
     stgd_Data.Cells[2, 96] := '보육수당'; stgd_Data.Cells[8, 96] := 'S'; stgd_Data.Cells[9, 96] := ''; stgd_Data.Cells[3, 96] := 'HEALTH_ALW';
     //stgd_Data.Cells[2, 96] := '교재연구비'; stgd_Data.Cells[8, 95] := 'S'; stgd_Data.Cells[9, 95] := ''; stgd_Data.Cells[3, 95] := 'TEXT_RSRCH';


     //  For i := 1 to stgd_Data.ColCount - 1 do
     //  begin
     //    AutoSizeGridColumnSync(stgd_Data,i);
     //  end;
     stgd_Data.ColWidths[1] := 0;
     stgd_Data.ColWidths[2] := 120;
     stgd_Data.ColWidths[3] := 0;
     stgd_Data.ColWidths[4] := 120;
     stgd_Data.ColWidths[5] := 120;
     stgd_Data.ColWidths[6] := 120;
     stgd_Data.ColWidths[7] := 0;
     stgd_Data.ColWidths[8] := 0;
     stgd_Data.ColWidths[9] := 0;
end;

procedure TGB9960S.FormShow(Sender: TObject);
begin
     if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
     if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
     StrGrid_Setting;
end;

procedure TGB9960S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
     with CDSet1 do
          if (State in [dsEdit, dsInsert]) then
               case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation,
                    [mbYes, mbNo, mbCancel], 0) of
                    mrYes: Post;
                    mrCancel: Cancel;
               end;
     if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
     if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := False;
end;

procedure TGB9960S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
     GB9960S := nil;
     Action := caFree;
end;

procedure TGB9960S.bbt_ExitClick(Sender: TObject);
begin
     // 폼을 닫는다.
     Close;
end;

procedure TGB9960S.stgd_DataSelectCell(Sender: TObject; Col, Row: Integer;
     var CanSelect: Boolean);
begin
     if (Col = 2) or (Col = 4) then
          stgd_Data.Options := stgd_Data.Options - [goEditing]
     else
     begin
          if CDSet1.IsEmpty then
               stgd_Data.Options := stgd_Data.Options - [goEditing]
          else
               stgd_Data.Options := stgd_Data.Options + [goEditing];
     end;
end;

procedure TGB9960S.ed_IdKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (key = vk_Return) and (Length(Trim(ed_Id.Text)) = 5) then
          bbt_QueryClick(Sender);
     // prQueryRet;
end;

procedure TGB9960S.ed_IdExit(Sender: TObject);
begin
     if (Length(Trim(ed_Id.Text)) > 0) and
          (Length(Trim(ed_Id.Text)) < 5) then
     begin
          MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
          ed_Id.Clear;
          ed_Id.SetFocus;
     end;
end;

procedure TGB9960S.bbt_QueryClick(Sender: TObject);
begin
     StrGrid_Setting;
     if (Length(ed_Id.Text) > 0) and
          (Length(ed_Id.Text) < 5) then
     begin
          MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
          ed_Id.Clear;
          ed_Id.SetFocus;
     end
     else
          prQueryRet;
end;

procedure TGB9960S.prQueryRet;
var
     i, n_Row: Integer;
     sDate: string;
     s_Year: string;
begin

     if Length(Trim(ed_ID.Text)) <> 5 then
     begin
          ShowMessage('개인번호를 입력하세요 !');
          ed_ID.SetFocus;
          Exit;
     end;

     sDate := DateToStr2(dtp_Pydt.Date);


     //#+----------------------------------------------------------------------------+
     //#|      RPC Name        :                                 |
     //#|      Description     : 급여데이타 급여변경                                 |
     //#|      Relational Table: GBMOSALT                                            |
     //#|      AUTHOR          : 야정호                                              |
     //#+----------------------------------------------------------------------------+
     with CDSet1 do
     begin
          try
               Memo1.Text := '';
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Sql.Clear;
               Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD   , ');
               for i := 1 to stgd_Data.RowCount - 1 do
               begin
                    if Trim(stgd_Data.Cells[8, i]) = 'S' then
                         Sql.Add('           ISNULL(' + Trim(stgd_Data.Cells[3, i]) + ',0) ' + Trim(stgd_Data.Cells[3, i]) + ',')
                    else
                         Sql.Add('           0     ' + Trim(stgd_Data.Cells[3, i]) + ',')
               end;
               Sql.Add('             EDIT_ID     FROM GBMOSALT              ');
               Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
               Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
               Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
               Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_JobType.ItemIndex + 1)) + '''   ');
               Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
               Sql.Add('   UNION ALL  ');
               Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD   , ');
               for i := 1 to stgd_Data.RowCount - 1 do
               begin
                    if Trim(stgd_Data.Cells[8, i]) = 'S' then
                         Sql.Add('           ISNULL(' + Trim(stgd_Data.Cells[3, i]) + ',0) ' + Trim(stgd_Data.Cells[3, i]) + ',')
                    else
                         Sql.Add('           0     ' + Trim(stgd_Data.Cells[3, i]) + ',')
               end;
               Sql.Add('             EDIT_ID     FROM GBSASOCT              ');
               Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
               Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
               Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
               Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_JobType.ItemIndex + 1)) + '''   ');
               Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
               Sql.Add('   UNION ALL  ');
               Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD   , ');
               for i := 1 to stgd_Data.RowCount - 1 do
               begin
                    if Trim(stgd_Data.Cells[8, i]) = 'S' then
                         Sql.Add('           ISNULL(' + Trim(stgd_Data.Cells[3, i]) + ',0) ' + Trim(stgd_Data.Cells[3, i]) + ',')
                    else
                         Sql.Add('           0     ' + Trim(stgd_Data.Cells[3, i]) + ',')
               end;
               Sql.Add('             EDIT_ID     FROM GBCAMOSALT              ');
               Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
               Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
               Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
               Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_JobType.ItemIndex + 1)) + '''   ');
               Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
               memo1.Text := Sql.text;
               Open;
          finally
               GASPLHS.Hide;
               GASPLHS.Free;
          end;
     end;

     ed_Name.Text := CDSet1.FieldByName('NM').AsString;

     with CDSet1 do
     begin
          n_Row := 4;
          First;
          while not Eof do
          begin
               for i := 1 to stgd_Data.RowCount - 1 do
               begin
                    stgd_Data.Cells[n_Row, i] := FormatFloat('###,##0', CDSet1.FieldByName(Trim(stgd_Data.Cells[3, i])).ASFloat);
               end;
               INC(n_Row);
               Next;
          end;
     end;

end;

procedure TGB9960S.stgd_DataKeyPress(Sender: TObject; var Key: Char);
var
     f_Value1, f_Value2, f_Value3: Real;
begin
     f_Value1 := 0;
     f_Value2 := 0;
     f_Value3 := 0;

     with stgd_Data do
     begin
          if Key = #13 then
          begin
               if Length(Trim(Cells[3, Row])) = 0 then
               begin
                    Cells[4, Row] := Cells[2, Row];
                    Exit;
               end;

               if DeleteComma(Cells[3, Row]) <> '0' then
               begin
                    try
                         f_Value1 := StrToFloat(DeleteComma(Cells[2, Row]));
                         f_Value2 := StrToFloat(DeleteComma(Cells[3, Row]));


                         if f_Value2 < 0 then
                              Cells[3, Row] := Alignedtext(Font.handle,
                                   '-' + InsertComma(FloatToStr(-(f_Value2)))
                                   , ColWidths[3], taRightJustify)
                         else
                              Cells[3, Row] := Alignedtext(Font.handle,
                                   InsertComma(FloatToStr(f_Value2))
                                   , ColWidths[3], taRightJustify);

                         f_Value3 := f_Value2 + f_Value1;

                         if f_Value3 < 0 then
                              Cells[4, Row] := Alignedtext(Font.handle,
                                   '-' + InsertComma(FloatToStr(-(f_Value3)))
                                   , ColWidths[4], taRightJustify)
                         else
                              Cells[4, Row] := Alignedtext(Font.handle,
                                   InsertComma(FloatToStr(f_Value3))
                                   , ColWidths[4], taRightJustify);
                    except
                         //ShowMessage('입력형식이 틀립니다 !');
                    end;
               end;
          end;
     end;
end;


procedure TGB9960S.bbt_InsertClick(Sender: TObject);
var
     rc: integer;
     RpcErrorMsg: TPchar;
begin
{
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
 //#+----------------------------------------------------------------------------+
 //#|      RPC Name        : gba_ins_GBMOSALT2300                                |
 //#|      Description     : 월별급여테이블에 1RECORD DATA를 추가한다.           |
 //#|      Relational Table: GBMOSALT                                            |
 //#+----------------------------------------------------------------------------+
{
     rc := GBMOSALT2300_I1(Trim(ed_Id.Text),
          DateToStr2(dtp_Pydt.Date),
          dblcbx_Pycd.KeyValue,
          s_UserId,
          dblcbx_Hospi_Cls.KeyValue);
     memo1.Text := '';
     memo1.Text := Result_Sql_String;
     if rc > -1 then
     begin
          ShowMessage('저장 성공하였습니다.');
          bbt_QueryClick(Sender);
     end
     else
     begin
          ShowMessage('저장실패하였습니다. 확인하십시요.');
     end;
}
end;

procedure TGB9960S.rg_FileClick(Sender: TObject);
begin
     if CDSet1.Active then
          CDSet1.Active := False;

     //if rg_File.ItemIndex = 0 then
     //  CDSet1.ProviderName := EP_MOSAL.Name
     //else
     //  CDSet1.ProviderName := EP_YSAL.Name;
end;

procedure TGB9960S.FormKeyDown(Sender: TObject; var Key: Word;
     Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB9960S.stgd_DataCanEditCell(Sender: TObject; ARow,
     ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and ((ACol = 1) or (ACol = 5)) then
          CanEdit := True;
end;

procedure TGB9960S.stgd_DataCheckBoxClick(Sender: TObject; ACol,
     ARow: Integer; State: Boolean);
begin
     if ARow > 0 then begin
          if State = True then
               stgd_Data.Cells[7, ARow] := 'Y'
          else
               stgd_Data.Cells[7, ARow] := 'N';
     end;
end;

procedure TGB9960S.stgd_DataGetAlignment(Sender: TObject; ARow,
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


function TGB9960S.DCut_10(x: Integer): Integer;
begin
     Result := x - (x mod 10);
end;

procedure TGB9960S.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
     Rect: TRect; State: TGridDrawState);
begin
     if (ARow = 0) or (ACol = 2) then
     begin
          StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
     end;
end;

procedure TGB9960S.ed_IdChange(Sender: TObject);
begin
  ed_Id.Text := UpperCase(ed_Id.Text);
end;

end.

