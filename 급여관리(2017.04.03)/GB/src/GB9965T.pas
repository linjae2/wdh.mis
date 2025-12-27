unit GB9965T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ComCtrls, StdCtrls, Grids, BaseGrid, AdvGrid, AdvCGrid, DBCtrls,
  Mask, RzEdit, GradRoundBtn, RzPanel, RzRadGrp, ExtCtrls, DB, ADODB;

type
  TGB9965S = class(TForm)
    Panel1: TPanel;
    rg_JobType: TRzRadioGroup;
    RzPanel3: TRzPanel;
    bbt_Query: TGradRoundBtn;
    GradRoundBtn1: TGradRoundBtn;
    Panel2: TPanel;
    StatusBar1: TStatusBar;
    GradRoundBtn2: TGradRoundBtn;
    Pay_dte: TDateTimePicker;
    RzPanel1: TRzPanel;
    RzPanel2: TRzPanel;
    RzPanel4: TRzPanel;
    redtID: TRzEdit;
    redtNm: TRzEdit;
    dblcbx_Pycd: TDBLookupComboBox;
    AdvColumnGrid1: TAdvColumnGrid;
    Pnl_Progress: TPanel;
    Label9: TLabel;
    PgBar: TProgressBar;
    Memo1: TMemo;
    CDSet1: TADOQuery;
    DS1: TDataSource;
    UpdateQuery: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure GradRoundBtn2Click(Sender: TObject);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure AdvColumnGrid1CheckBoxClick(Sender: TObject; ACol,
      ARow: Integer; State: Boolean);
    procedure AdvColumnGrid1KeyPress(Sender: TObject; var Key: Char);
    procedure redtIDChange(Sender: TObject);
    procedure redtIDExit(Sender: TObject);
    procedure redtIDKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GradRoundBtn1Click(Sender: TObject);
  private
    { Private declarations }
    gJobType: String;

    procedure prQueryRet;
    procedure StrGrid_Setting;
    function  DCut_10(x: Integer): Integer;
  public
    { Public declarations }
  end;

var
  GB9965S: TGB9965S;

implementation

uses
   mUtils, comfunc, GBDMT, PCLASS2, GASPLHT;

{$R *.dfm}


procedure TGB9965S.StrGrid_Setting;
var
  i, j: Integer;
begin
   for i := 1 to AdvColumnGrid1.RowCount - 1 do
   begin
      for j := 1 to AdvColumnGrid1.ColCount - 1 do
      begin
         AdvColumnGrid1.Cells[j, i] := '';
      end;
   end;


{
   AdvColumnGrid1.Cells[2, 1]  := '본봉100%';         AdvColumnGrid1.Cells[8, 1]  := 'S'; AdvColumnGrid1.Cells[9, 1]  := '';  AdvColumnGrid1.Cells[3, 1]  := 'PYMT_HUND';
   AdvColumnGrid1.Cells[2, 2]  := '본봉';             AdvColumnGrid1.Cells[8, 2]  := 'S'; AdvColumnGrid1.Cells[9, 2]  := '';  AdvColumnGrid1.Cells[3, 2]  := 'PYMT_BON';
   AdvColumnGrid1.Cells[2, 3]  := '상여금';           AdvColumnGrid1.Cells[8, 3]  := 'S'; AdvColumnGrid1.Cells[9, 3]  := '';  AdvColumnGrid1.Cells[3, 3]  := 'BNS';
   AdvColumnGrid1.Cells[2, 4]  := '특별상여금';       AdvColumnGrid1.Cells[8, 4]  := 'S'; AdvColumnGrid1.Cells[9, 4]  := '';  AdvColumnGrid1.Cells[3, 4]  := 'SPC_BNS';
   AdvColumnGrid1.Cells[2, 5]  := '가계지원비';       AdvColumnGrid1.Cells[8, 5]  := 'S'; AdvColumnGrid1.Cells[9, 5]  := '';  AdvColumnGrid1.Cells[3, 5]  := 'PTRAIN_MN';
   AdvColumnGrid1.Cells[2, 6]  := '효도휴가비';       AdvColumnGrid1.Cells[8, 6]  := 'S'; AdvColumnGrid1.Cells[9, 6]  := '';  AdvColumnGrid1.Cells[3, 6]  := 'TVAC_BON';
   AdvColumnGrid1.Cells[2, 7]  := '대민업무지원비';   AdvColumnGrid1.Cells[8, 7]  := 'S'; AdvColumnGrid1.Cells[9, 7]  := '';  AdvColumnGrid1.Cells[3, 7]  := 'OTH1_ALW';
   AdvColumnGrid1.Cells[2, 8]  := '업무보조비';       AdvColumnGrid1.Cells[8, 8]  := 'S'; AdvColumnGrid1.Cells[9, 8]  := '';  AdvColumnGrid1.Cells[3, 8]  := 'PRMT_ALW';
   AdvColumnGrid1.Cells[2, 9]  := '직책수당';         AdvColumnGrid1.Cells[8, 9]  := 'S'; AdvColumnGrid1.Cells[9, 9]  := '';  AdvColumnGrid1.Cells[3, 9]  := 'DUTY_ALW';
   AdvColumnGrid1.Cells[2, 10] := '장기근속수당';     AdvColumnGrid1.Cells[8, 10] := 'S'; AdvColumnGrid1.Cells[9, 10] := '';  AdvColumnGrid1.Cells[3, 10] := 'LTERM_ALW';
   AdvColumnGrid1.Cells[2, 11] := '가계보조수당';     AdvColumnGrid1.Cells[8, 11] := 'S'; AdvColumnGrid1.Cells[9, 11] := '';  AdvColumnGrid1.Cells[3, 11] := 'LVSPRT_ALW';
   AdvColumnGrid1.Cells[2, 12] := '기술수당';         AdvColumnGrid1.Cells[8, 12] := 'S'; AdvColumnGrid1.Cells[9, 12] := '';  AdvColumnGrid1.Cells[3, 12] := 'TECH_ALW';
   AdvColumnGrid1.Cells[2, 13] := '별정수당';         AdvColumnGrid1.Cells[8, 13] := 'S'; AdvColumnGrid1.Cells[9, 13] := '';  AdvColumnGrid1.Cells[3, 13] := 'SPEC_ALW';
   AdvColumnGrid1.Cells[2, 14] := '위험수당';         AdvColumnGrid1.Cells[8, 14] := 'S'; AdvColumnGrid1.Cells[9, 14] := '';  AdvColumnGrid1.Cells[3, 14] := 'DNGR_ALW';
   AdvColumnGrid1.Cells[2, 15] := '가족수당';         AdvColumnGrid1.Cells[8, 15] := 'S'; AdvColumnGrid1.Cells[9, 15] := 'A'; AdvColumnGrid1.Cells[3, 15] := 'FAMLY_ALW';
   AdvColumnGrid1.Cells[2, 16] := '출납수당';         AdvColumnGrid1.Cells[8, 16] := 'S'; AdvColumnGrid1.Cells[9, 16] := '';  AdvColumnGrid1.Cells[3, 16] := 'MNTR_ALW';
   AdvColumnGrid1.Cells[2, 17] := '급식보조비';       AdvColumnGrid1.Cells[8, 17] := 'S'; AdvColumnGrid1.Cells[9, 17] := '';  AdvColumnGrid1.Cells[3, 17] := 'MEAL_SPRT_M';
   AdvColumnGrid1.Cells[2, 18] := '교통보조비';       AdvColumnGrid1.Cells[8, 18] := 'S'; AdvColumnGrid1.Cells[9, 18] := '';  AdvColumnGrid1.Cells[3, 18] := 'TRAF_SPRT_M';
   AdvColumnGrid1.Cells[2, 19] := '중고학자금';       AdvColumnGrid1.Cells[8, 19] := 'S'; AdvColumnGrid1.Cells[9, 19] := 'A'; AdvColumnGrid1.Cells[3, 19] := 'TEEN_FEE';
   AdvColumnGrid1.Cells[2, 20] := '대학학비보조';     AdvColumnGrid1.Cells[8, 20] := 'S'; AdvColumnGrid1.Cells[9, 20] := 'A'; AdvColumnGrid1.Cells[3, 20] := 'UNIV_SPRT';
   AdvColumnGrid1.Cells[2, 21] := '비서수당';         AdvColumnGrid1.Cells[8, 21] := 'S'; AdvColumnGrid1.Cells[9, 21] := '';  AdvColumnGrid1.Cells[3, 21] := 'SEC_ALW';
   AdvColumnGrid1.Cells[2, 22] := '대우수당';         AdvColumnGrid1.Cells[8, 22] := 'S'; AdvColumnGrid1.Cells[9, 22] := '';  AdvColumnGrid1.Cells[3, 22] := 'DWOO_ALW';
   AdvColumnGrid1.Cells[2, 23] := '감사수당';         AdvColumnGrid1.Cells[8, 23] := 'S'; AdvColumnGrid1.Cells[9, 23] := '';  AdvColumnGrid1.Cells[3, 23] := 'AUDT_ALW';
   AdvColumnGrid1.Cells[2, 24] := '휴일근무수당';     AdvColumnGrid1.Cells[8, 24] := 'S'; AdvColumnGrid1.Cells[9, 24] := '';  AdvColumnGrid1.Cells[3, 24] := 'HOLI_ALW';
   AdvColumnGrid1.Cells[2, 25] := '시간외수당';       AdvColumnGrid1.Cells[8, 25] := 'S'; AdvColumnGrid1.Cells[9, 25] := '';  AdvColumnGrid1.Cells[3, 25] := 'OT_ALW';
   AdvColumnGrid1.Cells[2, 26] := '야간근무수당';     AdvColumnGrid1.Cells[8, 26] := 'S'; AdvColumnGrid1.Cells[9, 26] := '';  AdvColumnGrid1.Cells[3, 26] := 'NGT_ALW';
   AdvColumnGrid1.Cells[2, 27] := '통상야근수당';     AdvColumnGrid1.Cells[8, 27] := 'S'; AdvColumnGrid1.Cells[9, 27] := '';  AdvColumnGrid1.Cells[3, 27] := 'NNGT_ALW';
   AdvColumnGrid1.Cells[2, 28] := '야간가산금';       AdvColumnGrid1.Cells[8, 28] := 'S'; AdvColumnGrid1.Cells[9, 28] := '';  AdvColumnGrid1.Cells[3, 28] := 'COO_TRT_ALW';
   AdvColumnGrid1.Cells[2, 29] := '명절근무수당';     AdvColumnGrid1.Cells[8, 29] := 'S'; AdvColumnGrid1.Cells[9, 29] := '';  AdvColumnGrid1.Cells[3, 29] := 'TVAC_WKALW';
   AdvColumnGrid1.Cells[2, 30] := '당직비';           AdvColumnGrid1.Cells[8, 30] := 'S'; AdvColumnGrid1.Cells[9, 30] := '';  AdvColumnGrid1.Cells[3, 30] := 'ONWTCH_MN';
   AdvColumnGrid1.Cells[2, 31] := '감정수당';         AdvColumnGrid1.Cells[8, 31] := 'S'; AdvColumnGrid1.Cells[9, 31] := 'A'; AdvColumnGrid1.Cells[3, 31] := 'OTHER_PY1';
   AdvColumnGrid1.Cells[2, 32] := '직무수당';         AdvColumnGrid1.Cells[8, 32] := 'S'; AdvColumnGrid1.Cells[9, 32] := '';  AdvColumnGrid1.Cells[3, 32] := 'JOB_ALW';
   AdvColumnGrid1.Cells[2, 33] := '진료수당';         AdvColumnGrid1.Cells[8, 33] := 'S'; AdvColumnGrid1.Cells[9, 33] := '';  AdvColumnGrid1.Cells[3, 33] := 'TRT_ALW';
   AdvColumnGrid1.Cells[2, 34] := '선택진료수당';     AdvColumnGrid1.Cells[8, 34] := 'S'; AdvColumnGrid1.Cells[9, 34] := '';  AdvColumnGrid1.Cells[3, 34] := 'PRTRT_ALW';
   AdvColumnGrid1.Cells[2, 35] := '교수직연구비';     AdvColumnGrid1.Cells[8, 35] := 'S'; AdvColumnGrid1.Cells[9, 35] := '';  AdvColumnGrid1.Cells[3, 35] := 'PROF_RSRCH';
   AdvColumnGrid1.Cells[2, 36] := '연구보조비';       AdvColumnGrid1.Cells[8, 36] := 'S'; AdvColumnGrid1.Cells[9, 36] := '';  AdvColumnGrid1.Cells[3, 36] := 'RSRCH_ALW';
   AdvColumnGrid1.Cells[2, 37] := '국고교원보조';     AdvColumnGrid1.Cells[8, 37] := 'S'; AdvColumnGrid1.Cells[9, 37] := '';  AdvColumnGrid1.Cells[3, 37] := 'NT_TEACH_S';
   AdvColumnGrid1.Cells[2, 38] := '교수직치과성과급'; AdvColumnGrid1.Cells[8, 38] := 'S'; AdvColumnGrid1.Cells[9, 38] := 'A'; AdvColumnGrid1.Cells[3, 38] := 'PROF_DENBN';
   AdvColumnGrid1.Cells[2, 39] := '차액보전금';       AdvColumnGrid1.Cells[8, 39] := 'S'; AdvColumnGrid1.Cells[9, 39] := '';  AdvColumnGrid1.Cells[3, 39] := 'OTH_DR';
   AdvColumnGrid1.Cells[2, 40] := '보건수당';         AdvColumnGrid1.Cells[8, 40] := 'S'; AdvColumnGrid1.Cells[9, 40] := '';  AdvColumnGrid1.Cells[3, 40] := 'OTH2_ALW';
   AdvColumnGrid1.Cells[2, 41] := '생휴공제';         AdvColumnGrid1.Cells[8, 41] := 'S'; AdvColumnGrid1.Cells[9, 41] := '';  AdvColumnGrid1.Cells[3, 41] := 'OTH_D_MN2';
   AdvColumnGrid1.Cells[2, 42] := '단시간시간급';     AdvColumnGrid1.Cells[8, 42] := 'S'; AdvColumnGrid1.Cells[9, 42] := '';  AdvColumnGrid1.Cells[3, 42] := 'PTM_PTMPY';
   AdvColumnGrid1.Cells[2, 43] := '단시간ＯＴ수당';   AdvColumnGrid1.Cells[8, 43] := 'S'; AdvColumnGrid1.Cells[9, 43] := '';  AdvColumnGrid1.Cells[3, 43] := 'PTM_OTPY';
   AdvColumnGrid1.Cells[2, 44] := '기타지급';         AdvColumnGrid1.Cells[8, 44] := 'S'; AdvColumnGrid1.Cells[9, 44] := '';  AdvColumnGrid1.Cells[3, 44] := 'OTHER_PY2';
   AdvColumnGrid1.Cells[2, 45] := '연차보전수당';     AdvColumnGrid1.Cells[8, 45] := 'S'; AdvColumnGrid1.Cells[9, 45] := '';  AdvColumnGrid1.Cells[3, 45] := 'NPEN_DCSN';
   AdvColumnGrid1.Cells[2, 46] := '연월차수당';       AdvColumnGrid1.Cells[8, 46] := 'S'; AdvColumnGrid1.Cells[9, 46] := '';  AdvColumnGrid1.Cells[3, 46] := 'NOREST_ALW';
   AdvColumnGrid1.Cells[2, 47] := '통상임금';         AdvColumnGrid1.Cells[8, 47] := 'S'; AdvColumnGrid1.Cells[9, 47] := '';  AdvColumnGrid1.Cells[3, 47] := 'NORMAL_SAL';
   AdvColumnGrid1.Cells[2, 48] := '급여총액';         AdvColumnGrid1.Cells[8, 48] := 'S'; AdvColumnGrid1.Cells[9, 48] := '';  AdvColumnGrid1.Cells[3, 48] := 'PY_T_SUM';
   AdvColumnGrid1.Cells[2, 49] := '급여갑근세';       AdvColumnGrid1.Cells[8, 49] := '';  AdvColumnGrid1.Cells[9, 49] := '';  AdvColumnGrid1.Cells[3, 49] := 'PY_GATAX_C';
   AdvColumnGrid1.Cells[2, 50] := '상여갑근세';       AdvColumnGrid1.Cells[8, 50] := '';  AdvColumnGrid1.Cells[9, 50] := '';  AdvColumnGrid1.Cells[3, 50] := 'BNS_GATAX_C';
   AdvColumnGrid1.Cells[2, 51] := '급여주민세';       AdvColumnGrid1.Cells[8, 51] := 'G'; AdvColumnGrid1.Cells[9, 51] := '';  AdvColumnGrid1.Cells[3, 51] := 'PY_RES_TAX';
   AdvColumnGrid1.Cells[2, 52] := '상여주민세';       AdvColumnGrid1.Cells[8, 52] := 'G'; AdvColumnGrid1.Cells[9, 52] := '';  AdvColumnGrid1.Cells[3, 52] := 'BNS_RES_TAX';
   AdvColumnGrid1.Cells[2, 53] := '건강보험료';       AdvColumnGrid1.Cells[8, 53] := 'G'; AdvColumnGrid1.Cells[9, 53] := '';  AdvColumnGrid1.Cells[3, 53] := 'CAREINS_MN';
   AdvColumnGrid1.Cells[2, 54] := '국민연금';         AdvColumnGrid1.Cells[8, 54] := 'G'; AdvColumnGrid1.Cells[9, 54] := '';  AdvColumnGrid1.Cells[3, 54] := 'NPEN_MONY';
   AdvColumnGrid1.Cells[2, 55] := '고용보험';         AdvColumnGrid1.Cells[8, 55] := 'G'; AdvColumnGrid1.Cells[9, 55] := '';  AdvColumnGrid1.Cells[3, 55] := 'EMP_INS';
   AdvColumnGrid1.Cells[2, 56] := '교원공제금';       AdvColumnGrid1.Cells[8, 56] := 'G'; AdvColumnGrid1.Cells[9, 56] := '';  AdvColumnGrid1.Cells[3, 56] := 'TEACH_MN';
   AdvColumnGrid1.Cells[2, 57] := '교원공제대출';     AdvColumnGrid1.Cells[8, 57] := 'G'; AdvColumnGrid1.Cells[9, 57] := '';  AdvColumnGrid1.Cells[3, 57] := 'TEACH_LND';
   AdvColumnGrid1.Cells[2, 58] := '마을금고상환';     AdvColumnGrid1.Cells[8, 58] := 'G'; AdvColumnGrid1.Cells[9, 58] := '';  AdvColumnGrid1.Cells[3, 58] := 'VILBNK_RPY';
   AdvColumnGrid1.Cells[2, 59] := '노조회비';         AdvColumnGrid1.Cells[8, 59] := 'G'; AdvColumnGrid1.Cells[9, 59] := '';  AdvColumnGrid1.Cells[3, 59] := 'UNFEE_DED';
   AdvColumnGrid1.Cells[2, 60] := '주차요금';         AdvColumnGrid1.Cells[8, 60] := 'G'; AdvColumnGrid1.Cells[9, 60] := '';  AdvColumnGrid1.Cells[3, 60] := 'PARKI_DED';
   AdvColumnGrid1.Cells[2, 61] := '정산예치금';       AdvColumnGrid1.Cells[8, 61] := 'G'; AdvColumnGrid1.Cells[9, 61] := '';  AdvColumnGrid1.Cells[3, 61] := 'DEPOSIT';
   AdvColumnGrid1.Cells[2, 62] := '채권가압류';       AdvColumnGrid1.Cells[8, 62] := 'G'; AdvColumnGrid1.Cells[9, 62] := '';  AdvColumnGrid1.Cells[3, 62] := 'CREDIT_FS';
   AdvColumnGrid1.Cells[2, 63] := '함수회비';         AdvColumnGrid1.Cells[8, 63] := 'G'; AdvColumnGrid1.Cells[9, 63] := '';  AdvColumnGrid1.Cells[3, 63] := 'HAMSU_DED';
   AdvColumnGrid1.Cells[2, 64] := '상조회비';         AdvColumnGrid1.Cells[8, 64] := 'G'; AdvColumnGrid1.Cells[9, 64] := '';  AdvColumnGrid1.Cells[3, 64] := 'OTH_INLAB';
   AdvColumnGrid1.Cells[2, 65] := '의치과회비';       AdvColumnGrid1.Cells[8, 65] := 'G'; AdvColumnGrid1.Cells[9, 65] := '';  AdvColumnGrid1.Cells[3, 65] := 'OTH_TENNIS';
   AdvColumnGrid1.Cells[2, 66] := '기타공제1';        AdvColumnGrid1.Cells[8, 66] := 'G'; AdvColumnGrid1.Cells[9, 66] := '';  AdvColumnGrid1.Cells[3, 66] := 'OTH_D_MN1';
   AdvColumnGrid1.Cells[2, 67] := '농어촌특별세';     AdvColumnGrid1.Cells[8, 67] := 'G'; AdvColumnGrid1.Cells[9, 67] := '';  AdvColumnGrid1.Cells[3, 67] := 'RURAL_TAX';
   AdvColumnGrid1.Cells[2, 68] := '비과세';           AdvColumnGrid1.Cells[8, 68] := 'G'; AdvColumnGrid1.Cells[9, 68] := '';  AdvColumnGrid1.Cells[3, 68] := 'EXEMPT';
   AdvColumnGrid1.Cells[2, 69] := '공제액계';         AdvColumnGrid1.Cells[8, 69] := 'D_MONY_SUM'; AdvColumnGrid1.Cells[9, 69] := ''; AdvColumnGrid1.Cells[3, 69] := 'D_MONY_SUM';
   AdvColumnGrid1.Cells[2, 70] := '실수령액';         AdvColumnGrid1.Cells[8, 70] := 'S'; AdvColumnGrid1.Cells[9, 70] := '';  AdvColumnGrid1.Cells[3, 70] := 'NETINCOM';
   AdvColumnGrid1.Cells[2, 71] := '반장수당';         AdvColumnGrid1.Cells[8, 71] := 'S'; AdvColumnGrid1.Cells[9, 71] := '';  AdvColumnGrid1.Cells[3, 71] := 'LDR_ALW';
   AdvColumnGrid1.Cells[2, 72] := '정액수당';         AdvColumnGrid1.Cells[8, 72] := 'S'; AdvColumnGrid1.Cells[9, 72] := '';  AdvColumnGrid1.Cells[3, 72] := 'FXMN_ALW';
   AdvColumnGrid1.Cells[2, 73] := '기타수당';         AdvColumnGrid1.Cells[8, 73] := 'S'; AdvColumnGrid1.Cells[9, 73] := '';  AdvColumnGrid1.Cells[3, 73] := 'OTH3_ALW';
   AdvColumnGrid1.Cells[2, 74] := '정근수당';         AdvColumnGrid1.Cells[8, 74] := 'S'; AdvColumnGrid1.Cells[9, 74] := '';  AdvColumnGrid1.Cells[3, 74] := 'ATT_ALW';
   AdvColumnGrid1.Cells[2, 75] := '성과급';           AdvColumnGrid1.Cells[8, 75] := 'S'; AdvColumnGrid1.Cells[9, 75] := 'A'; AdvColumnGrid1.Cells[3, 75] := 'INCNTIV';
   AdvColumnGrid1.Cells[2, 76] := '급여세액공제';     AdvColumnGrid1.Cells[8, 76] := '';  AdvColumnGrid1.Cells[9, 76] := '';  AdvColumnGrid1.Cells[3, 76] := 'PY_TAX_D';
   AdvColumnGrid1.Cells[2, 77] := '급여기금출연금';   AdvColumnGrid1.Cells[8, 77] := 'G'; AdvColumnGrid1.Cells[9, 77] := '';  AdvColumnGrid1.Cells[3, 77] := 'PY_FUND_MN';
   AdvColumnGrid1.Cells[2, 78] := '갑근세징수액';     AdvColumnGrid1.Cells[8, 78] := 'G'; AdvColumnGrid1.Cells[9, 78] := '';  AdvColumnGrid1.Cells[3, 78] := 'PY_GATAX';
   AdvColumnGrid1.Cells[2, 79] := '상여세액공제';     AdvColumnGrid1.Cells[8, 79] := '';  AdvColumnGrid1.Cells[9, 79] := '';  AdvColumnGrid1.Cells[3, 79] := 'BNS_TAX_D';
   AdvColumnGrid1.Cells[2, 80] := '상여기금출연';     AdvColumnGrid1.Cells[8, 80] := 'G'; AdvColumnGrid1.Cells[9, 80] := '';  AdvColumnGrid1.Cells[3, 80] := 'BNS_FUND_MN';
   AdvColumnGrid1.Cells[2, 81] := '상여갑근세징수';   AdvColumnGrid1.Cells[8, 81] := 'G'; AdvColumnGrid1.Cells[9, 81] := '';  AdvColumnGrid1.Cells[3, 81] := 'BNS_GATAX';
   AdvColumnGrid1.Cells[2, 82] := '재형저축';         AdvColumnGrid1.Cells[8, 82] := 'G'; AdvColumnGrid1.Cells[9, 82] := '';  AdvColumnGrid1.Cells[3, 82] := 'JAEH_SVG';
   AdvColumnGrid1.Cells[2, 83] := '근로자장기저축';   AdvColumnGrid1.Cells[8, 83] := 'G'; AdvColumnGrid1.Cells[9, 83] := '';  AdvColumnGrid1.Cells[3, 83] := 'WKER_SVG';
   AdvColumnGrid1.Cells[2, 84] := '기숙사비';         AdvColumnGrid1.Cells[8, 84] := 'G'; AdvColumnGrid1.Cells[9, 84] := '';  AdvColumnGrid1.Cells[3, 84] := 'DON_DED';
   AdvColumnGrid1.Cells[2, 85] := '장기발전기금';     AdvColumnGrid1.Cells[8, 85] := 'G'; AdvColumnGrid1.Cells[9, 85] := '';  AdvColumnGrid1.Cells[3, 85] := 'LFUND_DED';
   AdvColumnGrid1.Cells[2, 86] := '간호협회비';       AdvColumnGrid1.Cells[8, 86] := 'G'; AdvColumnGrid1.Cells[9, 86] := '';  AdvColumnGrid1.Cells[3, 86] := 'ASCN_DED';
   AdvColumnGrid1.Cells[2, 87] := '은행대출상환';     AdvColumnGrid1.Cells[8, 87] := 'G'; AdvColumnGrid1.Cells[9, 87] := '';  AdvColumnGrid1.Cells[3, 87] := 'BNKLN_DED';
   AdvColumnGrid1.Cells[2, 88] := '기부금';           AdvColumnGrid1.Cells[8, 88] := 'G'; AdvColumnGrid1.Cells[9, 88] := '';  AdvColumnGrid1.Cells[3, 88] := 'DONAT_MONY';
   AdvColumnGrid1.Cells[2, 89] := '산재보험';         AdvColumnGrid1.Cells[8, 89] := 'G'; AdvColumnGrid1.Cells[9, 89] := '';  AdvColumnGrid1.Cells[3, 89] := 'INDI_INS';
   AdvColumnGrid1.Cells[2, 90] := '업무지원비';       AdvColumnGrid1.Cells[8, 90] := 'S'; AdvColumnGrid1.Cells[9, 90] := '';  AdvColumnGrid1.Cells[3, 90] := 'SP_C_ALW';
   AdvColumnGrid1.Cells[2, 91] := '업무연구수당';     AdvColumnGrid1.Cells[8, 91] := 'S'; AdvColumnGrid1.Cells[9, 91] := '';  AdvColumnGrid1.Cells[3, 91] := 'SP_P_ALW';
   AdvColumnGrid1.Cells[2, 92] := '별정전문직수당';   AdvColumnGrid1.Cells[8, 92] := 'S'; AdvColumnGrid1.Cells[9, 92] := '';  AdvColumnGrid1.Cells[3, 92] := 'SP_E_ALW';
   AdvColumnGrid1.Cells[2, 93] := '보험정산';         AdvColumnGrid1.Cells[8, 93] := 'G'; AdvColumnGrid1.Cells[9, 93] := '';  AdvColumnGrid1.Cells[3, 93] := 'CON_TRT_ALW';
   AdvColumnGrid1.Cells[2, 94] := '정액교육지원비';   AdvColumnGrid1.Cells[8, 94] := 'S'; AdvColumnGrid1.Cells[9, 94] := '';  AdvColumnGrid1.Cells[3, 94] := 'FX_EDU_S';
   AdvColumnGrid1.Cells[2, 95] := '교재연구비';       AdvColumnGrid1.Cells[8, 95] := 'S'; AdvColumnGrid1.Cells[9, 95] := '';  AdvColumnGrid1.Cells[3, 95] := 'TEXT_RSRCH';
   AdvColumnGrid1.Cells[2, 96] := '보육수당';         AdvColumnGrid1.Cells[8, 96] := 'S'; AdvColumnGrid1.Cells[9, 96] := '';  AdvColumnGrid1.Cells[3, 96] := 'HEALTH_ALW';
   //AdvColumnGrid1.Cells[2, 96] := '교재연구비'; AdvColumnGrid1.Cells[8, 95] := 'S'; AdvColumnGrid1.Cells[9, 95] := ''; AdvColumnGrid1.Cells[3, 95] := 'TEXT_RSRCH';
}

   AdvColumnGrid1.Cells[2, 1]  := '본봉100%';         AdvColumnGrid1.Cells[8, 1]  := 'S'; AdvColumnGrid1.Cells[9, 1]  := '';  AdvColumnGrid1.Cells[3, 1]  := 'PYMT_HUND';
   AdvColumnGrid1.Cells[2, 2]  := '본봉';             AdvColumnGrid1.Cells[8, 2]  := 'S'; AdvColumnGrid1.Cells[9, 2]  := '';  AdvColumnGrid1.Cells[3, 2]  := 'PYMT_BON';
   AdvColumnGrid1.Cells[2, 3]  := '상여금';           AdvColumnGrid1.Cells[8, 3]  := 'S'; AdvColumnGrid1.Cells[9, 3]  := '';  AdvColumnGrid1.Cells[3, 3]  := 'BNS';
   AdvColumnGrid1.Cells[2, 4]  := '특별상여금';       AdvColumnGrid1.Cells[8, 4]  := 'S'; AdvColumnGrid1.Cells[9, 4]  := '';  AdvColumnGrid1.Cells[3, 4]  := 'SPC_BNS';
   AdvColumnGrid1.Cells[2, 5]  := '가계지원비';       AdvColumnGrid1.Cells[8, 5]  := 'S'; AdvColumnGrid1.Cells[9, 5]  := '';  AdvColumnGrid1.Cells[3, 5]  := 'PTRAIN_MN';
   AdvColumnGrid1.Cells[2, 6]  := '명절휴가비';       AdvColumnGrid1.Cells[8, 6]  := 'S'; AdvColumnGrid1.Cells[9, 6]  := '';  AdvColumnGrid1.Cells[3, 6]  := 'TVAC_BON';
   AdvColumnGrid1.Cells[2, 7]  := '여름휴가비';       AdvColumnGrid1.Cells[8, 7]  := 'S'; AdvColumnGrid1.Cells[9, 7]  := '';  AdvColumnGrid1.Cells[3, 7]  := 'STVAC_BON';
   AdvColumnGrid1.Cells[2, 8]  := '직책수당';         AdvColumnGrid1.Cells[8, 8]  := 'S'; AdvColumnGrid1.Cells[9, 8]  := '';  AdvColumnGrid1.Cells[3, 8]  := 'DUTY_ALW';
   AdvColumnGrid1.Cells[2, 9]  := '장애인진료수당';   AdvColumnGrid1.Cells[8, 9]  := 'S'; AdvColumnGrid1.Cells[9, 9]  := '';  AdvColumnGrid1.Cells[3, 9]  := 'OTH5_ALW';

   AdvColumnGrid1.Cells[2, 10] := '상여수당';         AdvColumnGrid1.Cells[8, 10] := 'S'; AdvColumnGrid1.Cells[9, 10] := '';  AdvColumnGrid1.Cells[3, 10]  := 'BNS_ALW';

   AdvColumnGrid1.Cells[2, 11] := '가족수당';         AdvColumnGrid1.Cells[8, 11] := 'S'; AdvColumnGrid1.Cells[9, 11] := 'A'; AdvColumnGrid1.Cells[3, 11] := 'FAMLY_ALW';
   AdvColumnGrid1.Cells[2, 12] := '급식보조비';       AdvColumnGrid1.Cells[8, 12] := 'S'; AdvColumnGrid1.Cells[9, 12] := '';  AdvColumnGrid1.Cells[3, 12] := 'MEAL_SPRT_M';
   AdvColumnGrid1.Cells[2, 13] := '교통보조비';       AdvColumnGrid1.Cells[8, 13] := 'S'; AdvColumnGrid1.Cells[9, 13] := '';  AdvColumnGrid1.Cells[3, 13] := 'TRAF_SPRT_M';
   AdvColumnGrid1.Cells[2, 14] := '중고학자금';       AdvColumnGrid1.Cells[8, 14] := 'S'; AdvColumnGrid1.Cells[9, 14] := 'A'; AdvColumnGrid1.Cells[3, 14] := 'TEEN_FEE';
   AdvColumnGrid1.Cells[2, 15] := '대학학비보조';     AdvColumnGrid1.Cells[8, 15] := 'S'; AdvColumnGrid1.Cells[9, 15] := 'A'; AdvColumnGrid1.Cells[3, 15] := 'UNIV_SPRT';
   AdvColumnGrid1.Cells[2, 16] := '휴일근무수당';     AdvColumnGrid1.Cells[8, 16] := 'S'; AdvColumnGrid1.Cells[9, 16] := '';  AdvColumnGrid1.Cells[3, 16] := 'HOLI_ALW';
   AdvColumnGrid1.Cells[2, 17] := '시간외수당';       AdvColumnGrid1.Cells[8, 17] := 'S'; AdvColumnGrid1.Cells[9, 17] := '';  AdvColumnGrid1.Cells[3, 17] := 'OT_ALW';
   AdvColumnGrid1.Cells[2, 18] := '단시간시간급';     AdvColumnGrid1.Cells[8, 18] := 'S'; AdvColumnGrid1.Cells[9, 18] := '';  AdvColumnGrid1.Cells[3, 18] := 'PTM_PTMPY';
   AdvColumnGrid1.Cells[2, 19] := '단시간30분급';     AdvColumnGrid1.Cells[8, 19] := 'S'; AdvColumnGrid1.Cells[9, 19] := '';  AdvColumnGrid1.Cells[3, 19] := 'PTM_PMMPY';
   AdvColumnGrid1.Cells[2, 20] := '무급휴가';         AdvColumnGrid1.Cells[8, 20] := 'S'; AdvColumnGrid1.Cells[9, 20] := '';  AdvColumnGrid1.Cells[3, 20] := 'ABS_ALW';
   AdvColumnGrid1.Cells[2, 21] := '소급적용';         AdvColumnGrid1.Cells[8, 21] := 'S'; AdvColumnGrid1.Cells[9, 21] := '';  AdvColumnGrid1.Cells[3, 21] := 'UNPAY_ALW';
   AdvColumnGrid1.Cells[2, 22] := '실적금';           AdvColumnGrid1.Cells[8, 22] := 'S'; AdvColumnGrid1.Cells[9, 22] := '';  AdvColumnGrid1.Cells[3, 22] := 'RCV_AMT';
   AdvColumnGrid1.Cells[2, 23] := '기타지급';         AdvColumnGrid1.Cells[8, 23] := 'S'; AdvColumnGrid1.Cells[9, 23] := '';  AdvColumnGrid1.Cells[3, 23] := 'OTHER_PY2';
   AdvColumnGrid1.Cells[2, 24] := '연차보전수당';     AdvColumnGrid1.Cells[8, 24] := 'S'; AdvColumnGrid1.Cells[9, 24] := '';  AdvColumnGrid1.Cells[3, 24] := 'NPEN_DCSN';
   AdvColumnGrid1.Cells[2, 25] := '연월차수당';       AdvColumnGrid1.Cells[8, 25] := 'S'; AdvColumnGrid1.Cells[9, 25] := '';  AdvColumnGrid1.Cells[3, 25] := 'NOREST_ALW';
   AdvColumnGrid1.Cells[2, 26] := '통상임금';         AdvColumnGrid1.Cells[8, 26] := 'S'; AdvColumnGrid1.Cells[9, 26] := '';  AdvColumnGrid1.Cells[3, 26] := 'NORMAL_SAL';
   AdvColumnGrid1.Cells[2, 27] := '급여총액';         AdvColumnGrid1.Cells[8, 27] := 'S'; AdvColumnGrid1.Cells[9, 27] := '';  AdvColumnGrid1.Cells[3, 27] := 'PY_T_SUM';
   AdvColumnGrid1.Cells[2, 28] := '급여갑근세';       AdvColumnGrid1.Cells[8, 28] := '';  AdvColumnGrid1.Cells[9, 28] := '';  AdvColumnGrid1.Cells[3, 28] := 'PY_GATAX_C';
   AdvColumnGrid1.Cells[2, 29] := '상여갑근세';       AdvColumnGrid1.Cells[8, 29] := '';  AdvColumnGrid1.Cells[9, 29] := '';  AdvColumnGrid1.Cells[3, 29] := 'BNS_GATAX_C';
   AdvColumnGrid1.Cells[2, 30] := '급여주민세';       AdvColumnGrid1.Cells[8, 30] := 'G'; AdvColumnGrid1.Cells[9, 30] := '';  AdvColumnGrid1.Cells[3, 30] := 'PY_RES_TAX';
   AdvColumnGrid1.Cells[2, 31] := '상여주민세';       AdvColumnGrid1.Cells[8, 31] := 'G'; AdvColumnGrid1.Cells[9, 31] := '';  AdvColumnGrid1.Cells[3, 31] := 'BNS_RES_TAX';
   AdvColumnGrid1.Cells[2, 32] := '건강보험료';       AdvColumnGrid1.Cells[8, 32] := 'G'; AdvColumnGrid1.Cells[9, 32] := '';  AdvColumnGrid1.Cells[3, 32] := 'SPARE_2';
   AdvColumnGrid1.Cells[2, 33] := '장기요양보험';     AdvColumnGrid1.Cells[8, 33] := 'G'; AdvColumnGrid1.Cells[9, 33] := '';  AdvColumnGrid1.Cells[3, 33] := 'SPARE_1';
   AdvColumnGrid1.Cells[2, 34] := '국민연금';         AdvColumnGrid1.Cells[8, 34] := 'G'; AdvColumnGrid1.Cells[9, 34] := '';  AdvColumnGrid1.Cells[3, 34] := 'NPEN_MONY';
   AdvColumnGrid1.Cells[2, 35] := '고용보험';         AdvColumnGrid1.Cells[8, 35] := 'G'; AdvColumnGrid1.Cells[9, 35] := '';  AdvColumnGrid1.Cells[3, 35] := 'EMP_INS';
   AdvColumnGrid1.Cells[2, 36] := '비과세';           AdvColumnGrid1.Cells[8, 36] := 'G'; AdvColumnGrid1.Cells[9, 36] := '';  AdvColumnGrid1.Cells[3, 36] := 'EXEMPT';
   AdvColumnGrid1.Cells[2, 37] := '공제액계';         AdvColumnGrid1.Cells[8, 37] := 'D_MONY_SUM'; AdvColumnGrid1.Cells[9, 37] := ''; AdvColumnGrid1.Cells[3, 37] := 'D_MONY_SUM';
   AdvColumnGrid1.Cells[2, 38] := '실수령액';         AdvColumnGrid1.Cells[8, 38] := 'S'; AdvColumnGrid1.Cells[9, 38] := '';  AdvColumnGrid1.Cells[3, 38] := 'NETINCOM';
   AdvColumnGrid1.Cells[2, 39] := '성과급';           AdvColumnGrid1.Cells[8, 39] := 'S'; AdvColumnGrid1.Cells[9, 39] := 'A'; AdvColumnGrid1.Cells[3, 39] := 'INCNTIV';
   AdvColumnGrid1.Cells[2, 40] := '급여세액공제';     AdvColumnGrid1.Cells[8, 40] := '';  AdvColumnGrid1.Cells[9, 40] := '';  AdvColumnGrid1.Cells[3, 40] := 'PY_TAX_D';
   AdvColumnGrid1.Cells[2, 41] := '갑근세징수액';     AdvColumnGrid1.Cells[8, 41] := 'G'; AdvColumnGrid1.Cells[9, 41] := '';  AdvColumnGrid1.Cells[3, 41] := 'PY_GATAX';
   AdvColumnGrid1.Cells[2, 42] := '상여세액공제';     AdvColumnGrid1.Cells[8, 42] := '';  AdvColumnGrid1.Cells[9, 42] := '';  AdvColumnGrid1.Cells[3, 42] := 'BNS_TAX_D';
   AdvColumnGrid1.Cells[2, 43] := '상여기금출연';     AdvColumnGrid1.Cells[8, 43] := 'G'; AdvColumnGrid1.Cells[9, 43] := '';  AdvColumnGrid1.Cells[3, 43] := 'BNS_FUND_MN';
   AdvColumnGrid1.Cells[2, 44] := '상여갑근세징수';   AdvColumnGrid1.Cells[8, 44] := 'G'; AdvColumnGrid1.Cells[9, 44] := '';  AdvColumnGrid1.Cells[3, 44] := 'BNS_GATAX';
   AdvColumnGrid1.Cells[2, 45] := '기부금';           AdvColumnGrid1.Cells[8, 45] := 'G'; AdvColumnGrid1.Cells[9, 45] := '';  AdvColumnGrid1.Cells[3, 45] := 'DONAT_MONY';
   AdvColumnGrid1.Cells[2, 46] := '보험정산';         AdvColumnGrid1.Cells[8, 46] := 'G'; AdvColumnGrid1.Cells[9, 46] := '';  AdvColumnGrid1.Cells[3, 46] := 'CON_TRT_ALW';

end;

procedure TGB9965S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB9965S := nil;
   Action := caFree;
end;

procedure TGB9965S.GradRoundBtn2Click(Sender: TObject);
begin
   Close;
end;

procedure TGB9965S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
begin
   with CDSet1 do
      if (State in [dsEdit, dsInsert]) then
         case MessageDlg('변경사항을 저장하시겠습니까?', mtConfirmation, [mbYes, mbNo, mbCancel], 0) of
            mrYes: Post;
            mrCancel: Cancel;
         end;
//   if GBDMS.CDSet_Py_Kind.Active = True then GBDMS.CDSet_Py_Kind.Active := False;
//   if GBDMS.CDSet101.Active = True then GBDMS.CDSet101.Active := False;
end;

procedure TGB9965S.FormShow(Sender: TObject);
begin
   GBDMS.CDSet_Sysdate.Active := True;
   Pay_dte.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
   GBDMS.CDSet_Sysdate.Active := False;
   dblcbx_Pycd.KeyValue       := '1';
//   dblcbx_Hospi_Cls.KeyValue  := '1';

   if GBDMS.CDSet_Py_Kind.Active = False then
      GBDMS.CDSet_Py_Kind.Active := True;
   if GBDMS.CDSet101.Active = False then
      GBDMS.CDSet101.Active := True;
   StrGrid_Setting;
end;

procedure TGB9965S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_F12) then
      Memo1.Visible := not Memo1.Visible;
end;

procedure TGB9965S.AdvColumnGrid1CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := (ARow > 0) and ((ACol = 1) or (ACol = 5));
end;

procedure TGB9965S.AdvColumnGrid1CheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
   if ARow < 1 then exit;

   if State then
      AdvColumnGrid1.Cells[7, ARow] := 'Y'
   else
      AdvColumnGrid1.Cells[7, ARow] := 'N';
end;

procedure TGB9965S.AdvColumnGrid1KeyPress(Sender: TObject; var Key: Char);
var
  f_Value1, f_Value2, f_Value3: Real;
begin
{
   f_Value1 := 0;
   f_Value2 := 0;
   f_Value3 := 0;

   with AdvColumnGrid1 do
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
                  Cells[3, Row] := Alignedtext(Font.handle, '-' + InsertComma(FloatToStr(-(f_Value2))), ColWidths[3], taRightJustify)
               else
                  Cells[3, Row] := Alignedtext(Font.handle, InsertComma(FloatToStr(f_Value2)), ColWidths[3], taRightJustify);

               f_Value3 := f_Value2 + f_Value1;

               if f_Value3 < 0 then
                  Cells[4, Row] := Alignedtext(Font.handle, '-' + InsertComma(FloatToStr(-(f_Value3))), ColWidths[4], taRightJustify)
               else
                  Cells[4, Row] := Alignedtext(Font.handle, InsertComma(FloatToStr(f_Value3)), ColWidths[4], taRightJustify);
            except
                 //ShowMessage('입력형식이 틀립니다 !');
            end;
         end;
      end;
   end;
   }
end;

procedure TGB9965S.redtIDChange(Sender: TObject);
begin
   redtID.Text := UpperCase(redtID.Text);
end;

procedure TGB9965S.redtIDExit(Sender: TObject);
begin
   if (Length(Trim(redtID.Text)) > 0) and (Length(Trim(redtID.Text)) < 7) then
   begin
      MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      redtID.Clear;
      if redtID.CanFocus then
         redtID.SetFocus;
   end;
end;

procedure TGB9965S.redtIDKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (key = vk_Return) and (Length(Trim(redtID.Text)) = 7) then
      GradRoundBtn1Click(Sender);
   // prQueryRet;
end;

procedure TGB9965S.GradRoundBtn1Click(Sender: TObject);
begin
   StrGrid_Setting;
   if (Length(redtID.Text) > 0) and (Length(redtID.Text) < 7) then
   begin
      MessageDlg('개인번호 7자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      redtID.Clear;
      redtID.SetFocus;
   end
   else
      prQueryRet;
end;

procedure TGB9965S.prQueryRet;
var
  i, n_Row: Integer;
  sDate: string;
  s_Year: string;
begin

   if Length(Trim(redtID.Text)) <> 7 then
   begin
      ShowMessage('개인번호를 입력하세요 !');
      if redtID.CanFocus then
         redtID.SetFocus;
      Exit;
   end;

   sDate := DateToStr2(Pay_dte.Date);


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
         for i := 1 to AdvColumnGrid1.RowCount - 1 do
         begin
            if Trim(AdvColumnGrid1.Cells[8, i]) = 'S' then
               Sql.Add('           ISNULL(' + Trim(AdvColumnGrid1.Cells[3, i]) + ',0) ' + Trim(AdvColumnGrid1.Cells[3, i]) + ',')
            else
               Sql.Add('           0     ' + Trim(AdvColumnGrid1.Cells[3, i]) + ',')
         end;
         Sql.Add('             EDIT_ID     FROM GBMOSALT                                             ');
         Sql.Add('   WHERE PY_DT =       ' + '''' + Trim(sDate)                     + '''            ');
         Sql.Add('     AND PY_CD =       ' + '''' + Trim(dblcbx_Pycd.KeyValue)      + '''            ');
//         Sql.Add('     AND HOSPI_CLS =   ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''            ');
         Sql.Add('     AND HOSPI_CLS =   ''1''                                                       ');
         Sql.Add('     AND JOBTYPE1_CD = ' + '''' + JobType1_3_NCheck(rg_JobType.ItemIndex)  + '''   ');
         Sql.Add('     AND ID = ISNULL(  ' + '''' + Trim(redtID.Text)               + ''' , ID)      ');
         Sql.Add('   UNION ALL                                                                       ');
         Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD,           ');
         for i := 1 to AdvColumnGrid1.RowCount - 1 do
         begin
            if Trim(AdvColumnGrid1.Cells[8, i]) = 'S' then
               Sql.Add('           ISNULL(' + Trim(AdvColumnGrid1.Cells[3, i]) + ',0) ' + Trim(AdvColumnGrid1.Cells[3, i]) + ',')
            else
               Sql.Add('           0     ' + Trim(AdvColumnGrid1.Cells[3, i]) + ',')
         end;
         Sql.Add('             EDIT_ID     FROM GBSASOCT                                             ');
         Sql.Add('   WHERE PY_DT =       ' + '''' + Trim(sDate)                        + '''         ');
         Sql.Add('     AND PY_CD =       ' + '''' + Trim(dblcbx_Pycd.KeyValue)         + '''         ');
         Sql.Add('     AND HOSPI_CLS =   ''1''                                                       ');
         Sql.Add('     AND JOBTYPE1_CD = ' + '''' + JobType1_3_NCheck(rg_JobType.ItemIndex)  + '''   ');
         Sql.Add('     AND ID = ISNULL(  ' + '''' + Trim(redtID.Text) + ''' , ID)                    ');
         Sql.Add('   UNION ALL                                                                       ');
         Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD,           ');
         for i := 1 to AdvColumnGrid1.RowCount - 1 do
         begin
            if Trim(AdvColumnGrid1.Cells[8, i]) = 'S' then
               Sql.Add('           ISNULL(' + Trim(AdvColumnGrid1.Cells[3, i]) + ',0) ' + Trim(AdvColumnGrid1.Cells[3, i]) + ',')
            else
               Sql.Add('           0     ' + Trim(AdvColumnGrid1.Cells[3, i]) + ',')
         end;
         Sql.Add('             EDIT_ID     FROM GBCAMOSALT                                           ');
         Sql.Add('   WHERE PY_DT =       ' + '''' + Trim(sDate)                        + '''         ');
         Sql.Add('     AND PY_CD =       ' + '''' + Trim(dblcbx_Pycd.KeyValue)         + '''         ');
//         Sql.Add('     AND HOSPI_CLS =   ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue)    + '''         ');
         Sql.Add('     AND HOSPI_CLS =   ''1''                                                       ');
         Sql.Add('     AND JOBTYPE1_CD = ' + '''' + JobType1_3_NCheck(rg_JobType.ItemIndex)  + '''   ');
         Sql.Add('     AND ID = ISNULL(  ' + '''' + Trim(redtID.Text) + ''' , ID)                    ');
         memo1.Text := Sql.text;
         Open;
      finally
         GASPLHS.Hide;
         GASPLHS.Free;
      end;
   end;

   redtNm.Text := CDSet1.FieldByName('NM').AsString;

   with CDSet1 do
   begin
      n_Row := 4;
      First;
      while not Eof do
      begin
         for i := 1 to AdvColumnGrid1.RowCount - 1 do
         begin
            AdvColumnGrid1.Cells[n_Row, i] := FormatFloat('###,##0', CDSet1.FieldByName(Trim(AdvColumnGrid1.Cells[3, i])).ASFloat);
         end;
         INC(n_Row);
         Next;
      end;
   end;

end;

function TGB9965S.DCut_10(x: Integer): Integer;
begin
   Result := x - (x mod 10);
end;


end.
