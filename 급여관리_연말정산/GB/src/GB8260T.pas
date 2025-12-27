unit GB8260T;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, StdCtrls, ComCtrls, CheckLst, Grids, BaseGrid,
  AdvGrid, Excels, Buttons, DB, ADODB, Mask, ExtDlgs;

type
  TGB8260S = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    RadioGroup1: TRadioGroup;
    bbt_close: TBitBtn;
    BitBtn1: TBitBtn;
    bbt_find: TBitBtn;
    AdvExcel1: TAdvExcel;
    AdvStringGrid1: TAdvStringGrid;
    BitBtn2: TBitBtn;
    Panel3: TPanel;
    StatusBar2: TStatusBar;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    Panel4: TPanel;
    CDSet1: TADOQuery;
    AdvStringGrid2: TAdvStringGrid;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Memo1: TMemo;
    MaskEdit2: TMaskEdit;
    MaskEdit1: TMaskEdit;
    SavePictureDialog1: TSavePictureDialog;
    procedure BitBtn2Click(Sender: TObject);
    procedure bbt_closeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure AdvStringGrid2CanEditCell(Sender: TObject; ARow,
      ACol: Integer; var CanEdit: Boolean);
    procedure AdvStringGrid2CheckBoxClick(Sender: TObject; ACol,
      ARow: Integer; State: Boolean);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure bbt_findClick(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    procedure getTableColumnInfo;
    procedure OpenData_Set();
    procedure StringGride_TitleSetting;
    procedure StringGride_Data_Draw;
  public
    { Public declarations }
  end;

var
  GB8260S: TGB8260S;

implementation

{$R *.dfm}

uses GBDMT, GASPLHT, mUtils;

procedure TGB8260S.BitBtn2Click(Sender: TObject);
begin
 if Panel3.Visible then
  Panel3.Visible := False
 else
  Panel3.Visible := True;
end;

procedure TGB8260S.bbt_closeClick(Sender: TObject);
begin
 Close;
end;

procedure TGB8260S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GB8260S := nil;
   Action := caFree;
end;


procedure TGB8260S.getTableColumnInfo;
var
  i : Integer;
begin
  with AdvStringGrid2 do
  begin
    RowCount := 98;
    AddCheckBox(1, 1,True,True); AdvStringGrid2.Cells[2, 1] := '사번';         AdvStringGrid2.Cells[3, 1] := 'ID';           AdvStringGrid2.Cells[4, 1] := 'N';
    AddCheckBox(1, 2,True,True); AdvStringGrid2.Cells[2, 2] := '성명';         AdvStringGrid2.Cells[3, 2] := 'NM';           AdvStringGrid2.Cells[4, 2] := 'N';
    AddCheckBox(1, 3,True,True); AdvStringGrid2.Cells[2, 3] := '부서명';       AdvStringGrid2.Cells[3, 3] := 'DEPT_NAME';    AdvStringGrid2.Cells[4, 3] := 'N';
    AddCheckBox(1, 4,True,True); AdvStringGrid2.Cells[2, 4] := '직급';         AdvStringGrid2.Cells[3, 4] := 'POSRK_NAME';   AdvStringGrid2.Cells[4, 4] := 'N';
    AddCheckBox(1, 5,True,True); AdvStringGrid2.Cells[2, 5] := '직종';         AdvStringGrid2.Cells[3, 5] := 'JOBTYPE_NAME'; AdvStringGrid2.Cells[4, 5] := 'N';
    AddCheckBox(1, 6,True,True); AdvStringGrid2.Cells[2, 6] := '본봉';         AdvStringGrid2.Cells[3, 6] := 'PYMT_BON';     AdvStringGrid2.Cells[4, 6] := 'N';
    AddCheckBox(1, 7,True,True); AdvStringGrid2.Cells[2, 7] := '직책수당';     AdvStringGrid2.Cells[3, 7] := 'DUTY_ALW';     AdvStringGrid2.Cells[4, 7] := 'N';
    AddCheckBox(1, 8,True,True); AdvStringGrid2.Cells[2, 8] := '직무수당';     AdvStringGrid2.Cells[3, 8] := 'JOB_ALW';      AdvStringGrid2.Cells[4, 8] := 'N';
    AddCheckBox(1, 9,True,True); AdvStringGrid2.Cells[2, 9] := '진료수당';     AdvStringGrid2.Cells[3, 9] := 'TRT_ALW';      AdvStringGrid2.Cells[4, 9] := 'N';
    AddCheckBox(1,10,True,True); AdvStringGrid2.Cells[2,10] := '선택진료수당'; AdvStringGrid2.Cells[3,10] := 'PRTRT_ALW';    AdvStringGrid2.Cells[4,10] := 'N';
    AddCheckBox(1,11,True,True); AdvStringGrid2.Cells[2,11] := '기술수당';     AdvStringGrid2.Cells[3,11] := 'TECH_ALW';     AdvStringGrid2.Cells[4,11] := 'N';
    AddCheckBox(1,12,True,True); AdvStringGrid2.Cells[2,12] := '출납수당';     AdvStringGrid2.Cells[3,12] := 'MNTR_ALW';     AdvStringGrid2.Cells[4,12] := 'N';
    AddCheckBox(1,13,True,True); AdvStringGrid2.Cells[2,13] := '별정수당';     AdvStringGrid2.Cells[3,13] := 'SPEC_ALW';     AdvStringGrid2.Cells[4,13] := 'N';
    AddCheckBox(1,14,True,True); AdvStringGrid2.Cells[2,14] := '감사수당';     AdvStringGrid2.Cells[3,14] := 'AUDT_ALW';     AdvStringGrid2.Cells[4,14] := 'N';
    AddCheckBox(1,15,True,True); AdvStringGrid2.Cells[2,15] := '비서수당';     AdvStringGrid2.Cells[3,15] := 'SEC_ALW';      AdvStringGrid2.Cells[4,15] := 'N';
    AddCheckBox(1,16,True,True); AdvStringGrid2.Cells[2,16] := '장기근속수당'; AdvStringGrid2.Cells[3,16] := 'LTERM_ALW';    AdvStringGrid2.Cells[4,16] := 'N';
    AddCheckBox(1,17,True,True); AdvStringGrid2.Cells[2,17] := '가계보조수당'; AdvStringGrid2.Cells[3,17] := 'LVSPRT_ALW';   AdvStringGrid2.Cells[4,17] := 'N';
    AddCheckBox(1,18,True,True); AdvStringGrid2.Cells[2,18] := '급식보조비';   AdvStringGrid2.Cells[3,18] := 'MEAL_SPRT_M';  AdvStringGrid2.Cells[4,18] := 'N';
    AddCheckBox(1,19,True,True); AdvStringGrid2.Cells[2,19] := '교통보조비';   AdvStringGrid2.Cells[3,19] := 'TRAF_SPRT_M';  AdvStringGrid2.Cells[4,19] := 'N';
    AddCheckBox(1,20,True,True); AdvStringGrid2.Cells[2,20] := '가족수당';     AdvStringGrid2.Cells[3,20] := 'FAMLY_ALW';    AdvStringGrid2.Cells[4,20] := 'N';
    AddCheckBox(1,21,True,True); AdvStringGrid2.Cells[2,21] := '위험수당';     AdvStringGrid2.Cells[3,21] := 'DNGR_ALW';     AdvStringGrid2.Cells[4,21] := 'N';
    AddCheckBox(1,22,True,True); AdvStringGrid2.Cells[2,22] := '대우수당';     AdvStringGrid2.Cells[3,22] := 'DWOO_ALW';     AdvStringGrid2.Cells[4,22] := 'N';
    AddCheckBox(1,23,True,True); AdvStringGrid2.Cells[2,23] := '대민업무지원'; AdvStringGrid2.Cells[3,23] := 'OTH1_ALW';     AdvStringGrid2.Cells[4,23] := 'N';
    AddCheckBox(1,24,True,True); AdvStringGrid2.Cells[2,24] := '보건수당';     AdvStringGrid2.Cells[3,24] := 'OTH2_ALW';     AdvStringGrid2.Cells[4,24] := 'N';
    AddCheckBox(1,25,True,True); AdvStringGrid2.Cells[2,25] := '기타지급1';    AdvStringGrid2.Cells[3,25] := 'OTHER_PY1';    AdvStringGrid2.Cells[4,25] := 'N';
    AddCheckBox(1,26,True,True); AdvStringGrid2.Cells[2,26] := '감정수당';     AdvStringGrid2.Cells[3,26] := 'OTHER_PY2';    AdvStringGrid2.Cells[4,26] := 'N';
    AddCheckBox(1,27,True,True); AdvStringGrid2.Cells[2,27] := '중고학자금';   AdvStringGrid2.Cells[3,27] := 'TEEN_FEE';     AdvStringGrid2.Cells[4,27] := 'N';
    AddCheckBox(1,28,True,True); AdvStringGrid2.Cells[2,28] := '대학학자금';   AdvStringGrid2.Cells[3,28] := 'UNIV_SPRT';    AdvStringGrid2.Cells[4,28] := 'N';
    AddCheckBox(1,29,True,True); AdvStringGrid2.Cells[2,29] := '업무보조비';   AdvStringGrid2.Cells[3,29] := 'PRMT_ALW';     AdvStringGrid2.Cells[4,29] := 'N';
    AddCheckBox(1,30,True,True); AdvStringGrid2.Cells[2,30] := '휴일근무';     AdvStringGrid2.Cells[3,30] := 'HOLI_ALW';     AdvStringGrid2.Cells[4,30] := 'N';
    AddCheckBox(1,31,True,True); AdvStringGrid2.Cells[2,31] := '시간외수당';   AdvStringGrid2.Cells[3,31] := 'OT_ALW';       AdvStringGrid2.Cells[4,31] := 'N';
    AddCheckBox(1,32,True,True); AdvStringGrid2.Cells[2,32] := '야간근무';     AdvStringGrid2.Cells[3,32] := 'NGT_ALW';      AdvStringGrid2.Cells[4,32] := 'N';
    AddCheckBox(1,33,True,True); AdvStringGrid2.Cells[2,33] := '통상야근';     AdvStringGrid2.Cells[3,33] := 'NNGT_ALW';     AdvStringGrid2.Cells[4,33] := 'N';
    AddCheckBox(1,34,True,True); AdvStringGrid2.Cells[2,34] := '명절근무';     AdvStringGrid2.Cells[3,34] := 'TVAC_WKALW';   AdvStringGrid2.Cells[4,34] := 'N';
    AddCheckBox(1,35,True,True); AdvStringGrid2.Cells[2,35] := '시간제시급';   AdvStringGrid2.Cells[3,35] := 'PTM_PTMPY';    AdvStringGrid2.Cells[4,35] := 'N';
    AddCheckBox(1,36,True,True); AdvStringGrid2.Cells[2,36] := '시간제OT';     AdvStringGrid2.Cells[3,36] := 'PTM_OTPY';     AdvStringGrid2.Cells[4,36] := 'N';
    AddCheckBox(1,37,True,True); AdvStringGrid2.Cells[2,37] := '일반상여금';   AdvStringGrid2.Cells[3,37] := 'BNS';          AdvStringGrid2.Cells[4,37] := 'N';
    AddCheckBox(1,38,True,True); AdvStringGrid2.Cells[2,38] := '특별상여금';   AdvStringGrid2.Cells[3,38] := 'SPC_BNS';      AdvStringGrid2.Cells[4,38] := 'N';
    AddCheckBox(1,39,True,True); AdvStringGrid2.Cells[2,39] := '가계지원비';   AdvStringGrid2.Cells[3,39] := 'PTRAIN_MN';    AdvStringGrid2.Cells[4,39] := 'N';
    AddCheckBox(1,40,True,True); AdvStringGrid2.Cells[2,40] := '정근수당';     AdvStringGrid2.Cells[3,40] := 'ATT_ALW';      AdvStringGrid2.Cells[4,40] := 'N';
    AddCheckBox(1,41,True,True); AdvStringGrid2.Cells[2,41] := '성과급';       AdvStringGrid2.Cells[3,41] := 'INCNTIV';      AdvStringGrid2.Cells[4,41] := 'N';
    AddCheckBox(1,42,True,True); AdvStringGrid2.Cells[2,42] := '연월차';       AdvStringGrid2.Cells[3,42] := 'NOREST_ALW';   AdvStringGrid2.Cells[4,42] := 'N';
    AddCheckBox(1,43,True,True); AdvStringGrid2.Cells[2,43] := '급여갑근세';   AdvStringGrid2.Cells[3,43] := 'PY_GATAX';     AdvStringGrid2.Cells[4,43] := 'N';
    AddCheckBox(1,44,True,True); AdvStringGrid2.Cells[2,44] := '급여세액공제'; AdvStringGrid2.Cells[3,44] := 'PY_TAX_D';     AdvStringGrid2.Cells[4,44] := 'N';
    AddCheckBox(1,45,True,True); AdvStringGrid2.Cells[2,45] := '급여기금출연'; AdvStringGrid2.Cells[3,45] := 'PY_FUND_MN';   AdvStringGrid2.Cells[4,45] := 'N';
    AddCheckBox(1,46,True,True); AdvStringGrid2.Cells[2,46] := '갑근세징수';   AdvStringGrid2.Cells[3,46] := 'PY_GATAX_C';   AdvStringGrid2.Cells[4,46] := 'N';
    AddCheckBox(1,47,True,True); AdvStringGrid2.Cells[2,47] := '급여주민세';   AdvStringGrid2.Cells[3,47] := 'PY_RES_TAX';   AdvStringGrid2.Cells[4,47] := 'N';
    AddCheckBox(1,48,True,True); AdvStringGrid2.Cells[2,48] := '상여갑근세';   AdvStringGrid2.Cells[3,48] := 'BNS_GATAX';    AdvStringGrid2.Cells[4,48] := 'N';
    AddCheckBox(1,49,True,True); AdvStringGrid2.Cells[2,49] := '상여세액';     AdvStringGrid2.Cells[3,49] := 'BNS_TAX_D';    AdvStringGrid2.Cells[4,49] := 'N';
    AddCheckBox(1,50,True,True); AdvStringGrid2.Cells[2,50] := '상여기금출연'; AdvStringGrid2.Cells[3,50] := 'BNS_FUND_MN';  AdvStringGrid2.Cells[4,50] := 'N';
    AddCheckBox(1,51,True,True); AdvStringGrid2.Cells[2,51] :='상여갑근세징수';AdvStringGrid2.Cells[3,51] := 'BNS_GATAX_C';  AdvStringGrid2.Cells[4,51] := 'N';
    AddCheckBox(1,52,True,True); AdvStringGrid2.Cells[2,52] := '상여주민세';   AdvStringGrid2.Cells[3,52] := 'BNS_RES_TAX';  AdvStringGrid2.Cells[4,52] := 'N';
    AddCheckBox(1,53,True,True); AdvStringGrid2.Cells[2,53] := '재형저축';     AdvStringGrid2.Cells[3,53] := 'JAEH_SVG';     AdvStringGrid2.Cells[4,53] := 'N';
    AddCheckBox(1,54,True,True); AdvStringGrid2.Cells[2,54] := '근로장기저축'; AdvStringGrid2.Cells[3,54] := 'WKER_SVG';     AdvStringGrid2.Cells[4,54] := 'N';
    AddCheckBox(1,55,True,True); AdvStringGrid2.Cells[2,55] := '교원공제';     AdvStringGrid2.Cells[3,55] := 'TEACH_MN';     AdvStringGrid2.Cells[4,55] := 'N';
    AddCheckBox(1,56,True,True); AdvStringGrid2.Cells[2,56] := '교원공제대출'; AdvStringGrid2.Cells[3,56] := 'TEACH_LND';    AdvStringGrid2.Cells[4,56] := 'N';
    AddCheckBox(1,57,True,True); AdvStringGrid2.Cells[2,57] := '국민연금';     AdvStringGrid2.Cells[3,57] := 'NPEN_MONY';    AdvStringGrid2.Cells[4,57] := 'N';
    AddCheckBox(1,58,True,True); AdvStringGrid2.Cells[2,58] := '국민건강';     AdvStringGrid2.Cells[3,58] := 'CAREINS_MN';   AdvStringGrid2.Cells[4,58] := 'N';
    AddCheckBox(1,59,True,True); AdvStringGrid2.Cells[2,59] := '마을금고상환'; AdvStringGrid2.Cells[3,59] := 'VILBNK_RPY';   AdvStringGrid2.Cells[4,59] := 'N';
    AddCheckBox(1,60,True,True); AdvStringGrid2.Cells[2,60] := '노조회비';     AdvStringGrid2.Cells[3,60] := 'UNFEE_DED';    AdvStringGrid2.Cells[4,60] := 'N';
    AddCheckBox(1,61,True,True); AdvStringGrid2.Cells[2,61] := '함춘회비';     AdvStringGrid2.Cells[3,61] := 'HAMSU_DED';    AdvStringGrid2.Cells[4,61] := 'N';
    AddCheckBox(1,62,True,True); AdvStringGrid2.Cells[2,62] := '주차요금';     AdvStringGrid2.Cells[3,62] := 'PARKI_DED';    AdvStringGrid2.Cells[4,62] := 'N';
    AddCheckBox(1,63,True,True); AdvStringGrid2.Cells[2,63] := '은행대출상환'; AdvStringGrid2.Cells[3,63] := 'BNKLN_DED';    AdvStringGrid2.Cells[4,63] := 'N';
    AddCheckBox(1,64,True,True); AdvStringGrid2.Cells[2,64] := '기부금';       AdvStringGrid2.Cells[3,64] := 'DONAT_MONY';   AdvStringGrid2.Cells[4,64] := 'N';
    AddCheckBox(1,65,True,True); AdvStringGrid2.Cells[2,65] := '상조회비';     AdvStringGrid2.Cells[3,65] := 'OTH_INLAB';    AdvStringGrid2.Cells[4,65] := 'N';
    AddCheckBox(1,66,True,True); AdvStringGrid2.Cells[2,66] := '생휴공제';     AdvStringGrid2.Cells[3,66] := 'OTH_D_MN2';    AdvStringGrid2.Cells[4,66] := 'N';
    AddCheckBox(1,67,True,True); AdvStringGrid2.Cells[2,67] := '정산예치금';   AdvStringGrid2.Cells[3,67] := 'DEPOSIT';      AdvStringGrid2.Cells[4,67] := 'N';
    AddCheckBox(1,68,True,True); AdvStringGrid2.Cells[2,68] := '고용보험';     AdvStringGrid2.Cells[3,68] := 'EMP_INS';      AdvStringGrid2.Cells[4,68] := 'N';
    AddCheckBox(1,69,True,True); AdvStringGrid2.Cells[2,69] := '산재보험';     AdvStringGrid2.Cells[3,69] := 'INDI_INS';     AdvStringGrid2.Cells[4,69] := 'N';
    AddCheckBox(1,70,True,True); AdvStringGrid2.Cells[2,70] := '공제액계';     AdvStringGrid2.Cells[3,70] := 'D_MONY_SUM';   AdvStringGrid2.Cells[4,70] := 'N';
    AddCheckBox(1,71,True,True); AdvStringGrid2.Cells[2,71] := '급여총액';     AdvStringGrid2.Cells[3,71] := 'PY_T_SUM';     AdvStringGrid2.Cells[4,71] := 'N';
    AddCheckBox(1,72,True,True); AdvStringGrid2.Cells[2,72] := '실수령액';     AdvStringGrid2.Cells[3,72] := 'NETINCOM';     AdvStringGrid2.Cells[4,72] := 'N';
    AddCheckBox(1,73,True,True); AdvStringGrid2.Cells[2,73] := '채권가압류';   AdvStringGrid2.Cells[3,73] := 'CREDIT_FS';    AdvStringGrid2.Cells[4,73] := 'N';
    AddCheckBox(1,74,True,True); AdvStringGrid2.Cells[2,74] := '당직비';       AdvStringGrid2.Cells[3,74] := 'ONWTCH_MN';    AdvStringGrid2.Cells[4,74] := 'N';
    AddCheckBox(1,75,True,True); AdvStringGrid2.Cells[2,75] := '명절휴가비';   AdvStringGrid2.Cells[3,75] := 'TVAC_BON';     AdvStringGrid2.Cells[4,75] := 'N';
    AddCheckBox(1,76,True,True); AdvStringGrid2.Cells[2,76] := '연구보조비';   AdvStringGrid2.Cells[3,76] := 'RSRCH_ALW';    AdvStringGrid2.Cells[4,76] := 'N';
    AddCheckBox(1,77,True,True); AdvStringGrid2.Cells[2,77] := '국고보조';     AdvStringGrid2.Cells[3,77] := 'NT_TEACH_S';   AdvStringGrid2.Cells[4,77] := 'N';
    AddCheckBox(1,78,True,True); AdvStringGrid2.Cells[2,78] := '정액교육지원'; AdvStringGrid2.Cells[3,78] := 'FX_EDU_S';     AdvStringGrid2.Cells[4,78] := 'N';
    AddCheckBox(1,79,True,True); AdvStringGrid2.Cells[2,79] := '교재연구';     AdvStringGrid2.Cells[3,79] := 'TEXT_RSRCH';   AdvStringGrid2.Cells[4,79] := 'N';
    AddCheckBox(1,80,True,True); AdvStringGrid2.Cells[2,80] := '교수직연구비'; AdvStringGrid2.Cells[3,80] := 'PROF_RSRCH';   AdvStringGrid2.Cells[4,80] := 'N';
    AddCheckBox(1,81,True,True); AdvStringGrid2.Cells[2,81] := '치과성과급';   AdvStringGrid2.Cells[3,81] := 'PROF_DENBN';   AdvStringGrid2.Cells[4,81] := 'N';
    AddCheckBox(1,82,True,True); AdvStringGrid2.Cells[2,82] := '별정직책';     AdvStringGrid2.Cells[3,82] := 'SP_C_ALW';     AdvStringGrid2.Cells[4,82] := 'N';
    AddCheckBox(1,83,True,True); AdvStringGrid2.Cells[2,83] := '별정업무보조'; AdvStringGrid2.Cells[3,83] := 'SP_P_ALW';     AdvStringGrid2.Cells[4,83] := 'N';
    AddCheckBox(1,84,True,True); AdvStringGrid2.Cells[2,84] := '별정전문직';   AdvStringGrid2.Cells[3,84] := 'SP_E_ALW';     AdvStringGrid2.Cells[4,84] := 'N';
    AddCheckBox(1,85,True,True); AdvStringGrid2.Cells[2,85] := '통상임금';     AdvStringGrid2.Cells[3,85] := 'NORMAL_SAL';   AdvStringGrid2.Cells[4,85] := 'N';
    AddCheckBox(1,86,True,True); AdvStringGrid2.Cells[2,86] := '이체통장';     AdvStringGrid2.Cells[3,86] := 'PY_BOOK_1';    AdvStringGrid2.Cells[4,86] := 'N';
    AddCheckBox(1,87,True,True); AdvStringGrid2.Cells[2,87] := '야간가산금';   AdvStringGrid2.Cells[3,87] := 'COO_TRT_ALW';  AdvStringGrid2.Cells[4,87] := 'N';
    AddCheckBox(1,88,True,True); AdvStringGrid2.Cells[2,88] := '기타공제3';    AdvStringGrid2.Cells[3,88] := 'OTH_TENNIS';   AdvStringGrid2.Cells[4,88] := 'N';

    AddCheckBox(1,89,True,True); AdvStringGrid2.Cells[2,89] := '휴일근무시간'; AdvStringGrid2.Cells[3,89] := 'OT_HOL_WK';    AdvStringGrid2.Cells[4,89] := 'N';
    AddCheckBox(1,90,True,True); AdvStringGrid2.Cells[2,90] := '시간외';       AdvStringGrid2.Cells[3,90] := 'OT_OVR_TM';    AdvStringGrid2.Cells[4,90] := 'N';
    AddCheckBox(1,91,True,True); AdvStringGrid2.Cells[2,91] := '야간근무';     AdvStringGrid2.Cells[3,91] := 'OT_NGT_TM';    AdvStringGrid2.Cells[4,91] := 'N';
    AddCheckBox(1,92,True,True); AdvStringGrid2.Cells[2,92] := '야간가산';     AdvStringGrid2.Cells[3,92] := 'OT_TM3';       AdvStringGrid2.Cells[4,92] := 'N';
    AddCheckBox(1,93,True,True); AdvStringGrid2.Cells[2,93] := '통상야근';     AdvStringGrid2.Cells[3,93] := 'OT_NORMAL';    AdvStringGrid2.Cells[4,93] := 'N';
    AddCheckBox(1,94,True,True); AdvStringGrid2.Cells[2,94] := '명절근무';     AdvStringGrid2.Cells[3,94] := 'OT_TM1';       AdvStringGrid2.Cells[4,94] := 'N';
    AddCheckBox(1,95,True,True); AdvStringGrid2.Cells[2,95] := '시간제근무';   AdvStringGrid2.Cells[3,95] := 'OT_PTM_WTM';   AdvStringGrid2.Cells[4,95] := 'N';
    AddCheckBox(1,96,True,True); AdvStringGrid2.Cells[2,96] := '시간제시간외'; AdvStringGrid2.Cells[3,96] := 'OT_PTM_OTM';   AdvStringGrid2.Cells[4,96] := 'N';
    AddCheckBox(1,97,True,True); AdvStringGrid2.Cells[2,97] := '시간제주휴일'; AdvStringGrid2.Cells[3,97] := 'OT_TM2';       AdvStringGrid2.Cells[4,97] := 'N';
  end;

  For i := 1 to AdvStringGrid2.ColCount - 1 do
  begin
    AutoSizeGridColumnSync(AdvStringGrid2,i);
    if i <= 5 then
    begin
     AdvStringGrid2.SetCheckBoxState(1,i,True);
     AdvStringGrid2.Cells[4,i] := 'Y';
    end;
  end;
  AdvStringGrid2.ColWidths[3] := 0;
  AdvStringGrid2.ColWidths[4] := 0;
end;


procedure TGB8260S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  MaskEdit1.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  MaskEdit2.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').Value;
  GBDMS.CDSet_Sysdate.Active := False;

 getTableColumnInfo;
 Button1Click(NIL);
 StringGride_TitleSetting;
end;

procedure TGB8260S.AdvStringGrid2CanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and (ACol = 1) Then
        CanEdit := True;

end;

procedure TGB8260S.AdvStringGrid2CheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then
     begin
        if State = True Then
           AdvStringGrid2.Cells[4,ARow] := 'Y'
        else
           AdvStringGrid2.Cells[4,ARow] := 'N';
     end;
end;

procedure TGB8260S.Button1Click(Sender: TObject);
var
 i : integer;
begin
  For i := 5 to AdvStringGrid2.RowCount - 1 do
  begin
    AdvStringGrid2.Cells[4,i] := 'Y';
    AdvStringGrid2.SetCheckBoxState(1,i,True);
    //AdvStringGrid2.Refresh;
  end;
end;

procedure TGB8260S.Button2Click(Sender: TObject);
var
 i : integer;
begin
  For i := 5 to AdvStringGrid2.RowCount - 1 do
  begin
    AdvStringGrid2.Cells[4,i] := 'N';
    AdvStringGrid2.SetCheckBoxState(1,i,False);
    //AdvStringGrid2.Refresh;
  end;
end;

procedure TGB8260S.OpenData_Set();
var
 FDate,EDate,Sql_String : String;
 ARow : Integer;
begin
 FDate :=  MaskEdit2.Text;
 EDate :=  MaskEdit1.Text;
 Try
     GASPLHS := TGASPLHS.create(Application);
     GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
     GASPLHS.Show;
     GASPLHS.Refresh;

     with CDSet1 do
     begin
      Sql.Clear;
      Sql_String := '';
      Sql.Add(' SELECT A.ID,A.NM,B.DEPT_NAME,B.POSRK_NAME,B.JOBTYPE_NAME,');
      for ARow := 6 to AdvStringGrid2.RowCount - 1 do
      begin
       if Trim(AdvStringGrid2.Cells[4,ARow]) = 'Y' then
       begin
        if ARow <> AdvStringGrid2.RowCount - 1 then
          Sql_String := Sql_String +  Trim(AdvStringGrid2.Cells[3,ARow]) + ' , '
          //Sql_String := Sql_String + 'SUM(' + Trim(AdvStringGrid2.Cells[3,ARow]) + ') , '
        else
          Sql_String := Sql_String + Trim(AdvStringGrid2.Cells[3,ARow]);
       end;
      end;
      Sql.Add(Sql_String);
      Sql.Add(' FROM GBMOSALT A, GAINSAMT_VIEW B ');
      Sql.Add(' WHERE (PY_DT >= ' + '''' + Trim(FDate) + '''  AND  PY_DT <=  ' + '''' + Trim(EDate) + ''')');
      if RadioGroup1.ItemIndex <> 0 then
      Sql.Add('   AND  JOBTYPE1_CD = ' + '''' + IntToStr(RadioGroup1.ItemIndex) + ''' ');
      Sql.Add('   AND  A.ID *= B.ID ');
      Sql.Add(' ORDER BY ID ');
      //Sql.Add(' GROUP BY PY_DT,A.ID,A.NM,B.DEPT_NAME,B.POSRK_NAME,B.JOBTYPE_NAME ');
      Memo1.Text := Sql.Text;
      Open;
     end;
 Finally

      GASPLHS.Hide;
      GASPLHS.Free;
 end;

end;
procedure TGB8260S.bbt_findClick(Sender: TObject);
begin
 StringGride_TitleSetting;
 OpenData_Set();
 StringGride_Data_Draw;
end;



procedure TGB8260S.StringGride_Data_Draw;
var
 ARow,ACol : Integer;
 nValue : Double;
begin
 with CDSet1 do
 begin
  ARow := 1;
  First;
  While Not Eof do
  begin
   with  AdvStringGrid1 do
   begin
    for ACol := 0 to CDSet1.FieldCount - 1 do
    begin
     if (ACol <= 4) or (ACol = CDSet1.FieldCount - 12) then
      AdvStringGrid1.Cells[ACol + 1 , ARow] := CDSet1.Fields[ACol].AsString
     else
     begin
         nValue := 0;
         if CDSet1.Fields[ACol].ASFloat < 0 then
            nValue := 0
         else
            nValue := CDSet1.Fields[ACol].ASFloat;

          AdvStringGrid1.Cells[ACol + 1 , ARow] := FormatFloat('###,###',nValue);
     end;
    end;
   end;
   INC(ARow);
   AdvStringGrid1.RowCount := ARow;
   Next;
  end;
 end;
  For ARow := 1 to AdvStringGrid1.ColCount - 1 do
  begin
    AutoSizeGridColumnSync(AdvStringGrid1,ARow);
  end;
end;



procedure TGB8260S.StringGride_TitleSetting;
var
 ARow,ACol : Integer;
begin
   for ARow := 1 to AdvStringGrid1.RowCount - 1 do
   begin
    for ACol := 1 to AdvStringGrid1.ColCount - 1 do
    begin
     AdvStringGrid1.Cells[ACol,ARow] := '';
    end;
   end;


   AdvStringGrid1.ColCount := AdvStringGrid2.RowCount;
   for ARow := 1 to AdvStringGrid2.RowCount - 1 do
   begin
    if Trim(AdvStringGrid2.Cells[4,ARow]) = 'Y' then
    begin
     AdvStringGrid1.Cells[ARow,0] := Trim(AdvStringGrid2.Cells[2,ARow]) ;
     //AdvStringGrid1.Refresh;
    end;
   end;
end;

procedure TGB8260S.Button3Click(Sender: TObject);
begin
 StringGride_TitleSetting;
 BitBtn2Click(NIL);
end;

procedure TGB8260S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;

end;

procedure TGB8260S.BitBtn1Click(Sender: TObject);
var
  i: LongInt;
  iRow,iCol : integer;
  Cnt : Integer;
  FileName : String;
begin
  if SavePictureDialog1.Execute then
  begin
     FileName := SavePictureDialog1.FileName;
     AdvStringGrid1.SaveToCSV(FileName + '.csv');
     ShowMessage('완료되었습니다.');
     EXIT;
  end;

  if CDSet1.IsEmpty then exit;

  AdvExcel1.Connect;
  if not AdvExcel1.Connected  then
  begin
    MessageDlg('Excel을 찾을수 없습니다.',mtError,[mbOk],0);
    Exit;
  end;

  try
    Screen.Cursor := crHourGlass;
    Application.ProcessMessages;

    sysDelay(1);

    AdvExcel1.StartTable;

    with CDSet1 do
    begin
      First;
      DisableControls;
      iRow := 1;
      Cnt := 1;
      for iCol := 0 to FieldCount - 1 do
      begin  //Dataset의 Fields DisplayWidth 를 이용하여 Excel의 Head를 쓴다
          AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].DisplayName);
          Inc(Cnt);
      end;
      iRow := 2;

      //Gauge1.MinValue := 0;
      //Gauge1.MaxValue := RecordCount;
      //Gauge1.Progress := 0;
      First ;
      while not EOF do
      begin
        Cnt := 1;
        for iCol := 0 to FieldCount - 1 do
        begin
          if (Pos('DTE',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,InsertBar(Fields[iCol].AsString))
          else if (Pos('SSN',UpperCase(Fields[iCol].Name)) > 0) and (Length(Fields[iCol].AsString) > 0) then
            AdvExcel1.PutStrAt(iRow, Cnt,Copy(Fields[iCol].AsString,1,6)+'-'+Copy(Fields[iCol].AsString,7,7))
          else
            AdvExcel1.PutStrAt(iRow, Cnt,Fields[iCol].AsString);
          Inc(Cnt);
        end;
        Next;
        iRow := iRow + 1;  //다음 row로 이동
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
