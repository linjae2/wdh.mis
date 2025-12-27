unit GB2300T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Mask, AxCtrls,SERPCOMM,
  OleCtrls, vcf1, Db, UltraGrid, DBCtrls, ADODB, BaseGrid, AdvGrid ;

type
  TGB2300S = class(TForm)
    Panel1: TPanel;
    bbt_Exit: TBitBtn;
    DS1: TDataSource;
    bbt_Cancel: TBitBtn;
    bbt_Save: TBitBtn;
    Pnl_Progress: TPanel;
    Label9: TLabel;
    PgBar: TProgressBar;
    Panel2: TPanel;
    Label10: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    bbt_Query: TBitBtn;
    ed_Id: TEdit;
    dtp_Pydt: TDateTimePicker;
    ed_Name: TEdit;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    rg_JobType: TRadioGroup;
    rg_File: TRadioGroup;
    bbt_Insert: TBitBtn;
    gbx_Py_T_Sum: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    gbx_D_Mony_Sum: TGroupBox;
    Label5: TLabel;
    Label7: TLabel;
    gbx_Netincom: TGroupBox;
    Label8: TLabel;
    Label11: TLabel;
    bbt_Delete: TBitBtn;
    lb_py_bef: TLabel;
    lb_py_aft: TLabel;
    lb_d_bef: TLabel;
    lb_d_aft: TLabel;
    lb_net_bef: TLabel;
    lb_net_aft: TLabel;
    CDSet1: TADOQuery;
    Memo1: TMemo;
    StatusBar1: TStatusBar;
    stgd_Data: TAdvStringGrid;
    UpdateQuery: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure bbt_SaveClick(Sender: TObject);
    procedure bbt_CancelClick(Sender: TObject);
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
    procedure ed_IdChange(Sender: TObject);
    procedure rg_FileClick(Sender: TObject);
    procedure bbt_DeleteClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure stgd_DataCanEditCell(Sender: TObject; ARow, ACol: Integer;
      var CanEdit: Boolean);
    procedure stgd_DataCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
      State: Boolean);
    procedure stgd_DataCellValidate(Sender: TObject; ACol, ARow: Integer;
      var Value: String; var Valid: Boolean);
    procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);
    procedure stgd_DataGetAlignment(Sender: TObject; ARow, ACol: Integer;
      var HAlign: TAlignment; var VAlign: TVAlignment);
  private
    { Private declarations }
    gJobtype : String;  {처리 직종을 위한 변수}
    procedure prQueryRet;
    procedure StrGrid_Setting;
    procedure Pay_Sum_Calc_Procedure;
  public
    { Public declarations }
  end;

var
  GB2300S: TGB2300S;

implementation
uses mUtils, comfunc,GBDMT, PCLASS2, GASPLHT;

{$R *.DFM}

procedure TGB2300S.FormCreate(Sender: TObject);
begin
     GBDMS.CDSet_Sysdate.Active := True;
     dtp_Pydt.Date := StrToDate2(GBDMS.CDSet_Sysdate.FieldByName('SYS_DATE').AsString);
     GBDMS.CDSet_Sysdate.Active := False;
     dblcbx_Pycd.KeyValue := '1';
     dblcbx_Hospi_Cls.KeyValue := '1';
end;


procedure TGB2300S.StrGrid_Setting;
var
  i,j : Integer;
begin
  stgd_Data.RowCount := 94;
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
  stgd_Data.Cells[4,0]  := '변경전';
  stgd_Data.Cells[5,0]  := '가감금액';
  stgd_Data.Cells[6,0]  := '변경후';

  stgd_Data.Cells[2, 1] := '본봉100%';        stgd_Data.Cells[8,1]  := 'N';           stgd_Data.Cells[9,1]  := '';      stgd_Data.Cells[3,1]  := 'PYMT_HUND';
  stgd_Data.Cells[2, 2] := '본봉';            stgd_Data.Cells[8,2]  := 'S';           stgd_Data.Cells[9,2]  := '';      stgd_Data.Cells[3,2]  := 'PYMT_BON';
  stgd_Data.Cells[2, 3] := '직책수당';        stgd_Data.Cells[8,3]  := 'S';           stgd_Data.Cells[9,3]  := '';      stgd_Data.Cells[3,3]  := 'DUTY_ALW';
  stgd_Data.Cells[2, 4] := '직무수당';        stgd_Data.Cells[8,4]  := 'SN';          stgd_Data.Cells[9,4]  := '';      stgd_Data.Cells[3,4]  := 'JOB_ALW';
  stgd_Data.Cells[2, 5] := '진료수당';        stgd_Data.Cells[8,5]  := 'S';           stgd_Data.Cells[9,5]  := '';      stgd_Data.Cells[3,5]  := 'TRT_ALW';
  stgd_Data.Cells[2, 6] := '선택진료수당';    stgd_Data.Cells[8,6]  := 'S';           stgd_Data.Cells[9,6]  := '';      stgd_Data.Cells[3,6]  := 'PRTRT_ALW';
  stgd_Data.Cells[2, 7] := '기술수당';        stgd_Data.Cells[8,7]  := 'SN';          stgd_Data.Cells[9,7]  := '';      stgd_Data.Cells[3,7]  := 'TECH_ALW';
  stgd_Data.Cells[2, 8] := '출납수당';        stgd_Data.Cells[8,8]  := 'SN';          stgd_Data.Cells[9,8]  := '';      stgd_Data.Cells[3,8]  := 'MNTR_ALW';
  stgd_Data.Cells[2, 9] := '별정수당';        stgd_Data.Cells[8,9]  := 'SN';          stgd_Data.Cells[9,9]  := '';      stgd_Data.Cells[3,9]  := 'SPEC_ALW';
  stgd_Data.Cells[2,10] := '감사수당';        stgd_Data.Cells[8,10] := 'S';           stgd_Data.Cells[9,10] := '';      stgd_Data.Cells[3,10] := 'AUDT_ALW';
  stgd_Data.Cells[2,11] := '비서수당';        stgd_Data.Cells[8,11] := 'S';           stgd_Data.Cells[9,11] := '';      stgd_Data.Cells[3,11] := 'SEC_ALW';
  stgd_Data.Cells[2,12] := '반장수당';        stgd_Data.Cells[8,12] := 'S';           stgd_Data.Cells[9,12] := '';      stgd_Data.Cells[3,12] := 'LDR_ALW';
  stgd_Data.Cells[2,13] := '정액수당';        stgd_Data.Cells[8,13] := 'S';           stgd_Data.Cells[9,13] := '';      stgd_Data.Cells[3,13] := 'FXMN_ALW';
  stgd_Data.Cells[2,14] := '장기근속수당';    stgd_Data.Cells[8,14] := 'SN';          stgd_Data.Cells[9,14] := '';      stgd_Data.Cells[3,14] := 'LTERM_ALW';
  stgd_Data.Cells[2,15] := '가계보조수당';    stgd_Data.Cells[8,15] := 'SN';          stgd_Data.Cells[9,15] := '';      stgd_Data.Cells[3,15] := 'LVSPRT_ALW';
  stgd_Data.Cells[2,16] := '급식보조비';      stgd_Data.Cells[8,16] := 'SN';          stgd_Data.Cells[9,16] := '';      stgd_Data.Cells[3,16] := 'MEAL_SPRT_M';
  stgd_Data.Cells[2,17] := '교통보조비';      stgd_Data.Cells[8,17] := 'SN';          stgd_Data.Cells[9,17] := '';      stgd_Data.Cells[3,17] := 'TRAF_SPRT_M';
  stgd_Data.Cells[2,18] := '가족수당';        stgd_Data.Cells[8,18] := 'S';           stgd_Data.Cells[9,18] := 'A';     stgd_Data.Cells[3,18] := 'FAMLY_ALW';
  stgd_Data.Cells[2,19] := '위험수당';        stgd_Data.Cells[8,19] := 'SN';          stgd_Data.Cells[9,19] := '';      stgd_Data.Cells[3,19] := 'DNGR_ALW';
  stgd_Data.Cells[2,20] := '대우수당';        stgd_Data.Cells[8,20] := 'S';           stgd_Data.Cells[9,20] := '';      stgd_Data.Cells[3,20] := 'DWOO_ALW';
  stgd_Data.Cells[2,21] := '대민업무지원비';  stgd_Data.Cells[8,21] := 'S';           stgd_Data.Cells[9,21] := '';      stgd_Data.Cells[3,21] := 'OTH1_ALW';
  stgd_Data.Cells[2,22] := '보건수당';        stgd_Data.Cells[8,22] := 'S';           stgd_Data.Cells[9,22] := '';      stgd_Data.Cells[3,22] := 'OTH2_ALW';
  stgd_Data.Cells[2,23] := '기타수당';        stgd_Data.Cells[8,23] := 'S';           stgd_Data.Cells[9,23] := '';      stgd_Data.Cells[3,23] := 'OTH3_ALW';
  stgd_Data.Cells[2,24] := '감정수당';        stgd_Data.Cells[8,24] := 'S';           stgd_Data.Cells[9,24] := 'A';     stgd_Data.Cells[3,24] := 'OTHER_PY1';
  stgd_Data.Cells[2,25] := '기타지급';        stgd_Data.Cells[8,25] := 'S';           stgd_Data.Cells[9,25] := '';      stgd_Data.Cells[3,25] := 'OTHER_PY2';
  stgd_Data.Cells[2,26] := '중고학자금';      stgd_Data.Cells[8,26] := 'S';           stgd_Data.Cells[9,26] := 'A';     stgd_Data.Cells[3,26] := 'TEEN_FEE';
  stgd_Data.Cells[2,27] := '대학학비보조';    stgd_Data.Cells[8,27] := 'S';           stgd_Data.Cells[9,27] := 'A';     stgd_Data.Cells[3,27] := 'UNIV_SPRT';
  stgd_Data.Cells[2,28] := '업무보조비';      stgd_Data.Cells[8,28] := 'S';           stgd_Data.Cells[9,28] := '';      stgd_Data.Cells[3,28] := 'PRMT_ALW';
  stgd_Data.Cells[2,29] := '휴일근무수당';    stgd_Data.Cells[8,29] := 'S';           stgd_Data.Cells[9,29] := '';      stgd_Data.Cells[3,29] := 'HOLI_ALW';
  stgd_Data.Cells[2,30] := '시간외수당';      stgd_Data.Cells[8,30] := 'S';           stgd_Data.Cells[9,30] := '';      stgd_Data.Cells[3,30] := 'OT_ALW';
  stgd_Data.Cells[2,31] := '야간근무수당';    stgd_Data.Cells[8,31] := 'S';           stgd_Data.Cells[9,31] := '';      stgd_Data.Cells[3,31] := 'NGT_ALW';
  stgd_Data.Cells[2,32] := '통상야근수당';    stgd_Data.Cells[8,32] := 'S';           stgd_Data.Cells[9,32] := '';      stgd_Data.Cells[3,32] := 'NNGT_ALW';
  stgd_Data.Cells[2,33] := '단시간시간급';    stgd_Data.Cells[8,33] := 'S';           stgd_Data.Cells[9,33] := '';      stgd_Data.Cells[3,33] := 'PTM_PTMPY';
  stgd_Data.Cells[2,34] := '단시간ＯＴ수당';  stgd_Data.Cells[8,34] := 'S';           stgd_Data.Cells[9,34] := '';      stgd_Data.Cells[3,34] := 'PTM_OTPY';
  stgd_Data.Cells[2,35] := '야간가산금';      stgd_Data.Cells[8,35] := 'S';           stgd_Data.Cells[9,35] := '';      stgd_Data.Cells[3,35] := 'COO_TRT_ALW';
  stgd_Data.Cells[2,36] := '상여금';          stgd_Data.Cells[8,36] := 'S';           stgd_Data.Cells[9,36] := '';      stgd_Data.Cells[3,36] := 'BNS';
  stgd_Data.Cells[2,37] := '특별상여금';      stgd_Data.Cells[8,37] := 'S';           stgd_Data.Cells[9,37] := '';      stgd_Data.Cells[3,37] := 'SPC_BNS';
  stgd_Data.Cells[2,38] := '가계지원비';      stgd_Data.Cells[8,38] := 'S';           stgd_Data.Cells[9,38] := '';      stgd_Data.Cells[3,38] := 'PTRAIN_MN';
  stgd_Data.Cells[2,39] := '정근수당';        stgd_Data.Cells[8,39] := 'S';           stgd_Data.Cells[9,39] := '';      stgd_Data.Cells[3,39] := 'ATT_ALW';
  stgd_Data.Cells[2,40] := '성과급';          stgd_Data.Cells[8,40] := 'S';           stgd_Data.Cells[9,40] := 'A';     stgd_Data.Cells[3,40] := 'INCNTIV';
  stgd_Data.Cells[2,41] := '연월차수당';      stgd_Data.Cells[8,41] := 'S';           stgd_Data.Cells[9,41] := '';      stgd_Data.Cells[3,41] := 'NOREST_ALW';


  stgd_Data.Cells[2,42] := '급여갑근세';      stgd_Data.Cells[8,42] := '';            stgd_Data.Cells[9,42] := '';      stgd_Data.Cells[3,42] := 'PY_GATAX';
  stgd_Data.Cells[2,43] := '급여세액공제';    stgd_Data.Cells[8,43] := '';            stgd_Data.Cells[9,43] := '';      stgd_Data.Cells[3,43] := 'PY_TAX_D';
  stgd_Data.Cells[2,44] := '급여기금출연금';  stgd_Data.Cells[8,44] := 'G';           stgd_Data.Cells[9,44] := '';      stgd_Data.Cells[3,44] := 'PY_FUND_MN';
  stgd_Data.Cells[2,45] := '갑근세징수액';    stgd_Data.Cells[8,45] := 'G';           stgd_Data.Cells[9,45] := '';      stgd_Data.Cells[3,45] := 'PY_GATAX_C';
  stgd_Data.Cells[2,46] := '급여주민세';      stgd_Data.Cells[8,46] := 'G';           stgd_Data.Cells[9,46] := '';      stgd_Data.Cells[3,46] := 'PY_RES_TAX';
  stgd_Data.Cells[2,47] := '상여갑근세';      stgd_Data.Cells[8,47] := '';            stgd_Data.Cells[9,47] := '';      stgd_Data.Cells[3,47] := 'BNS_GATAX';
  stgd_Data.Cells[2,48] := '상여세액공제';    stgd_Data.Cells[8,48] := '';            stgd_Data.Cells[9,48] := '';      stgd_Data.Cells[3,48] := 'BNS_TAX_D';
  stgd_Data.Cells[2,49] := '상여기금출연';    stgd_Data.Cells[8,49] := 'G';           stgd_Data.Cells[9,49] := '';      stgd_Data.Cells[3,49] := 'BNS_FUND_MN';
  stgd_Data.Cells[2,50] := '상여갑근세징수';  stgd_Data.Cells[8,50] := 'G';           stgd_Data.Cells[9,50] := '';      stgd_Data.Cells[3,50] := 'BNS_GATAX_C';
  stgd_Data.Cells[2,51] := '상여주민세';      stgd_Data.Cells[8,51] := 'G';           stgd_Data.Cells[9,51] := '';      stgd_Data.Cells[3,51] := 'BNS_RES_TAX';
  stgd_Data.Cells[2,52] := '재형저축';        stgd_Data.Cells[8,52] := 'G';           stgd_Data.Cells[9,52] := '';      stgd_Data.Cells[3,52] := 'JAEH_SVG';
  stgd_Data.Cells[2,53] := '근로자장기저축';  stgd_Data.Cells[8,53] := 'G';           stgd_Data.Cells[9,53] := '';      stgd_Data.Cells[3,53] := 'WKER_SVG';
  stgd_Data.Cells[2,54] := '농어촌특별세';    stgd_Data.Cells[8,54] := 'G';           stgd_Data.Cells[9,54] := '';      stgd_Data.Cells[3,54] := 'RURAL_TAX';
  stgd_Data.Cells[2,55] := '비과세';          stgd_Data.Cells[8,55] := 'G';           stgd_Data.Cells[9,55] := '';      stgd_Data.Cells[3,55] := 'EXEMPT';
  stgd_Data.Cells[2,56] := '교원공제금';      stgd_Data.Cells[8,56] := 'G';           stgd_Data.Cells[9,56] := '';      stgd_Data.Cells[3,56] := 'TEACH_MN';
  stgd_Data.Cells[2,57] := '교원공제대출';    stgd_Data.Cells[8,57] := 'G';           stgd_Data.Cells[9,57] := '';      stgd_Data.Cells[3,57] := 'TEACH_LND';
  stgd_Data.Cells[2,58] := '국민연금';        stgd_Data.Cells[8,58] := 'G';           stgd_Data.Cells[9,58] := '';      stgd_Data.Cells[3,58] := 'NPEN_MONY';
  stgd_Data.Cells[2,59] := '의료보험료';      stgd_Data.Cells[8,59] := 'G';           stgd_Data.Cells[9,59] := '';      stgd_Data.Cells[3,59] := 'CAREINS_MN';
  stgd_Data.Cells[2,60] := '마을금고상환';    stgd_Data.Cells[8,60] := 'G';           stgd_Data.Cells[9,60] := '';      stgd_Data.Cells[3,60] := 'VILBNK_RPY';
  stgd_Data.Cells[2,61] := '노조회비';        stgd_Data.Cells[8,61] := 'G';           stgd_Data.Cells[9,61] := '';      stgd_Data.Cells[3,61] := 'UNFEE_DED';
  stgd_Data.Cells[2,62] := '기숙사비';        stgd_Data.Cells[8,62] := 'G';           stgd_Data.Cells[9,62] := '';      stgd_Data.Cells[3,62] := 'DON_DED';
  stgd_Data.Cells[2,63] := '장기발전기금';    stgd_Data.Cells[8,63] := 'G';           stgd_Data.Cells[9,63] := '';      stgd_Data.Cells[3,63] := 'LFUND_DED';
  stgd_Data.Cells[2,64] := '간호협회비';      stgd_Data.Cells[8,64] := 'G';           stgd_Data.Cells[9,64] := '';      stgd_Data.Cells[3,64] := 'ASCN_DED';
  stgd_Data.Cells[2,65] := '함수회비';        stgd_Data.Cells[8,65] := 'G';           stgd_Data.Cells[9,65] := '';      stgd_Data.Cells[3,65] := 'HAMSU_DED';
  stgd_Data.Cells[2,66] := '주차요금';        stgd_Data.Cells[8,66] := 'G';           stgd_Data.Cells[9,66] := '';      stgd_Data.Cells[3,66] := 'PARKI_DED';
  stgd_Data.Cells[2,67] := '은행대출상환';    stgd_Data.Cells[8,67] := 'G';           stgd_Data.Cells[9,67] := '';      stgd_Data.Cells[3,67] := 'BNKLN_DED';
  stgd_Data.Cells[2,68] := '기부금';          stgd_Data.Cells[8,68] := 'G';           stgd_Data.Cells[9,68] := '';      stgd_Data.Cells[3,68] := 'DONAT_MONY';
  stgd_Data.Cells[2,69] := '의치과회비';      stgd_Data.Cells[8,69] := 'G';           stgd_Data.Cells[9,69] := '';      stgd_Data.Cells[3,69] := 'OTH_TENNIS';
  stgd_Data.Cells[2,70] := '정산예치금';      stgd_Data.Cells[8,70] := 'G';           stgd_Data.Cells[9,70] := '';      stgd_Data.Cells[3,70] := 'OTH_INLAB';
  stgd_Data.Cells[2,71] := '고용보험';        stgd_Data.Cells[8,71] := 'G';           stgd_Data.Cells[9,71] := '';      stgd_Data.Cells[3,71] := 'EMP_INS';
  stgd_Data.Cells[2,72] := '산재보험';        stgd_Data.Cells[8,72] := 'G';           stgd_Data.Cells[9,72] := '';      stgd_Data.Cells[3,72] := 'INDI_INS';
  stgd_Data.Cells[2,73] := '공제액계';        stgd_Data.Cells[8,73] := 'D_MONY_SUM';  stgd_Data.Cells[9,73] := '';      stgd_Data.Cells[3,73] := 'D_MONY_SUM';
  stgd_Data.Cells[2,74] := '급여총액';        stgd_Data.Cells[8,74] := 'PY_T_SUM';    stgd_Data.Cells[9,74] := '';      stgd_Data.Cells[3,74] := 'PY_T_SUM';
  stgd_Data.Cells[2,75] := '실수령액';        stgd_Data.Cells[8,75] := 'NETINCOM';    stgd_Data.Cells[9,75] := '';      stgd_Data.Cells[3,75] := 'NETINCOM';
  stgd_Data.Cells[2,76] := '채권가압류';      stgd_Data.Cells[8,76] := 'G';           stgd_Data.Cells[9,76] := '';      stgd_Data.Cells[3,76] := 'CREDIT_FS';
  stgd_Data.Cells[2,77] := '당직비';          stgd_Data.Cells[8,77] := 'S';           stgd_Data.Cells[9,77] := '';      stgd_Data.Cells[3,77] := 'ONWTCH_MN';
  stgd_Data.Cells[2,78] := '효도휴가비';      stgd_Data.Cells[8,78] := 'S';           stgd_Data.Cells[9,78] := '';      stgd_Data.Cells[3,78] := 'TVAC_BON';
  stgd_Data.Cells[2,79] := '연구보조비';      stgd_Data.Cells[8,79] := 'S';           stgd_Data.Cells[9,79] := '';      stgd_Data.Cells[3,79] := 'RSRCH_ALW';
  stgd_Data.Cells[2,80] := '국고교원보조';    stgd_Data.Cells[8,80] := 'S';           stgd_Data.Cells[9,80] := '';      stgd_Data.Cells[3,80] := 'NT_TEACH_S';
  stgd_Data.Cells[2,81] := '정액교육지원비';  stgd_Data.Cells[8,81] := 'S';           stgd_Data.Cells[9,81] := '';      stgd_Data.Cells[3,81] := 'FX_EDU_S';
  stgd_Data.Cells[2,82] := '교재연구비';      stgd_Data.Cells[8,82] := 'S';           stgd_Data.Cells[9,82] := '';      stgd_Data.Cells[3,82] := 'TEXT_RSRCH';
  stgd_Data.Cells[2,83] := '교수직연구비';    stgd_Data.Cells[8,83] := 'S';           stgd_Data.Cells[9,83] := 'A';     stgd_Data.Cells[3,83] := 'PROF_RSRCH';
  stgd_Data.Cells[2,84] := '교수직치과성과급';stgd_Data.Cells[8,84] := 'S';           stgd_Data.Cells[9,84] := 'A';     stgd_Data.Cells[3,84] := 'PROF_DENBN';
  stgd_Data.Cells[2,85] := '명절근무수당';    stgd_Data.Cells[8,85] := 'S';           stgd_Data.Cells[9,85] := '';      stgd_Data.Cells[3,85] := 'TVAC_WKALW';
  stgd_Data.Cells[2,86] := '별정직책수당';    stgd_Data.Cells[8,86] := 'S';           stgd_Data.Cells[9,86] := '';      stgd_Data.Cells[3,86] := 'SP_C_ALW';
  stgd_Data.Cells[2,87] := '별정업무보조수당';stgd_Data.Cells[8,87] := 'S';           stgd_Data.Cells[9,87] := '';      stgd_Data.Cells[3,87] := 'SP_P_ALW';
  stgd_Data.Cells[2,88] := '별정전문직수당';  stgd_Data.Cells[8,88] := 'S';           stgd_Data.Cells[9,88] := '';      stgd_Data.Cells[3,88] := 'SP_E_ALW';
  stgd_Data.Cells[2,89] := '통상임금';        stgd_Data.Cells[8,89] := 'NORMAL_SAL';  stgd_Data.Cells[9,89] := '';      stgd_Data.Cells[3,89] := 'NORMAL_SAL';
  stgd_Data.Cells[2,90] := '생휴공제';        stgd_Data.Cells[8,90] := 'G';           stgd_Data.Cells[9,90] := 'A';     stgd_Data.Cells[3,90] := 'OTH_D_MN2';
  stgd_Data.Cells[2,91] := '기타공제1';       stgd_Data.Cells[8,91] := 'G';           stgd_Data.Cells[9,91] := '';      stgd_Data.Cells[3,91] := 'OTH_D_MN1';
  stgd_Data.Cells[2,92] := '정산예치금';      stgd_Data.Cells[8,92] := 'G';           stgd_Data.Cells[9,92] := '';      stgd_Data.Cells[3,92] := 'DEPOSIT';
  stgd_Data.Cells[2,93] := '차액보전금';      stgd_Data.Cells[8,93] := 'S';           stgd_Data.Cells[9,93] := '';      stgd_Data.Cells[3,93] := 'OTH_DR';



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
  stgd_Data.ColWidths[2] := 120;
  stgd_Data.ColWidths[3] := 0;
  stgd_Data.ColWidths[4] := 120;
  stgd_Data.ColWidths[5] := 120;
  stgd_Data.ColWidths[6] := 120;
  stgd_Data.ColWidths[7] := 0;
  stgd_Data.ColWidths[8] := 0;
  stgd_Data.ColWidths[9] := 0;
end;

procedure TGB2300S.FormShow(Sender: TObject);
begin
  if GBDMS.CDSet_Py_Kind.Active = False then GBDMS.CDSet_Py_Kind.Active := True;
  if GBDMS.CDSet101.Active = False then GBDMS.CDSet101.Active := True;
  StrGrid_Setting;
end;

procedure TGB2300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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

procedure TGB2300S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB2300S := nil;
  Action := caFree;
end;

procedure TGB2300S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB2300S.Close;
end;

procedure TGB2300S.bbt_SaveClick(Sender: TObject);
var
  nCol,ARow : Integer;
  sDate,Update_Value : string;
  i_NTMP2 : Double;
  Update_Count : Integer;
begin
  Update_Count := 0;
  sDate := DateToStr2(dtp_Pydt.Date);
  for ARow := 1 to stgd_Data.RowCount - 1 do
  begin
    if stgd_Data.Cells[7,ARow]  = 'Y' then
    begin
      Update_Count := ARow;
    end;
  end;
  if Update_Count <> 0  then
  begin
    with UpdateQuery do
    begin
      Sql.Clear;
      Sql.Add( 'UPDATE GBMOSALT SET ');
      for ARow := 1 to stgd_Data.RowCount - 1 do
      begin
        if Trim(stgd_Data.Cells[7,ARow]) = 'Y' then
        begin
          if Trim(stgd_Data.Cells[6,ARow]) <> '' then
            Update_Value := DeleteComma(Trim(stgd_Data.Cells[6,ARow]))
          else
            Update_Value := '0';
          if Update_Count <> ARow then
          begin
            Sql.Add(Trim(stgd_Data.Cells[3,ARow]) + ' = ' + Update_Value + ',');
          end
          else
          begin
            Sql.Add(Trim(stgd_Data.Cells[3,ARow]) + ' = ' + Update_Value);
          end;
        end;
      end;
      Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
      Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
      Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
      Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr( rg_JobType.ItemIndex + 1)) + '''   ');
      Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
      memo1.Text := Sql.Text;
      ExecSql;
      ShowMessage('변경되어 저장되었습니다 !');
    end;
  end;
(*
     msg_str1 := fnRadioValue( rg_File ); {처리대상 파일 명칭}
     msg_str2 := fnRadioValue( rg_JobType ); {처리대상 직종 명칭}
     {각종 조건을 체크하여 확인받는다.}
     if (lb_Modify.Items.Count > 0) and
          (MessageDlg('처리대상 테이블  → '+msg_str1+#13+
                      '처리대상 직종 → '+msg_str2+'의'+#13+
                      '현재 내용을 저장하시겠습니까?',
                         mtConfirmation,[mbYes,mbNo],0) = mrNo) then  Exit;

     // 변경된 내용이 없으면
     if lb_Modify.Items.Count = 0 then
     begin
          ShowMessage('변경사항이 없습니다.');
          Exit;
     end;

     With CDSet1 do
     begin
          try
               PgBar.Position := 0;
               PgBar.Max := lb_Modify.Items.Count-1;
               Pnl_Progress.Visible := True;
               sysDelay(1);

               // 변경 리스트의 내용을 수정한다.
               for i := 0 to lb_Modify.Items.Count-1 do
               begin
                    try
                         Edit;
                         nRow := StrToInt(lb_Modify.Items[i]);

                         //변경전에 입력된 내용이 없고 변경후에 입력된 내용이 없으면
                         if (Trim(stgd_Data.Cells[2,nRow]) = '0') and
                            (Length(Trim(stgd_Data.Cells[3,nRow])) = 0) then
                         begin
                              Fields[nRow-1].AsFloat := 0;
                         end
                         else if Trim(stgd_Data.Cells[2,nRow]) <> Trim(stgd_Data.Cells[4,nRow]) then
                         begin
                              //Showmessage(lb_Modify.Items.Strings[i]);
                              Fields[nRow-1].Value := StrToFloat(DeleteComma(stgd_Data.Cells[4,nRow]))+0.00;
                         end;

                         // 변경후 내용을 변경전 내용으로 assign하고 초기화 한다.
                         stgd_Data.Cells[2,nRow] := Alignedtext(Font.handle,
                                                    stgd_Data.Cells[4,nRow]
                                                   ,stgd_Data.ColWidths[2],taCenter);
                         stgd_Data.Cells[3,nRow] := '';
                         stgd_Data.Cells[4,nRow] := '';

                    except
                    end;
                    PgBar.Position := PgBar.Position+1;
               end;

               {급여총액구하기}
               CDSet1.FieldByName('PY_T_SUM').AsFloat.Value := (
                                         (CDSet1PYMT_BON.Value)+
                                         (CDSet1DUTY_ALW.Value)+
                                         (CDSet1JOB_ALW.Value)+
                                         (CDSet1TRT_ALW.Value)+
                                         (CDSet1PRTRT_ALW.Value)+
                                         (CDSet1TECH_ALW.Value)+
                                         (CDSet1MNTR_ALW.Value)+
                                         (CDSet1SPEC_ALW.Value)+
                                         (CDSet1AUDT_ALW.Value)+
                                         (CDSet1SEC_ALW.Value)+
                                         (CDSet1COO_TRT_ALW.Value)+
                                         (CDSet1LDR_ALW.Value)+
                                         (CDSet1FXMN_ALW.Value)+
                                         (CDSet1LTERM_ALW.Value)+
                                         (CDSet1LVSPRT_ALW.Value)+
                                         (CDSet1MEAL_SPRT_M.Value)+
                                         (CDSet1TRAF_SPRT_M.Value)+
                                         (CDSet1FAMLY_ALW.Value)+
                                         (CDSet1DNGR_ALW.Value)+
                                         (CDSet1DWOO_ALW.Value)+
                                         (CDSet1OTH1_ALW.Value)+
                                         (CDSet1OTH2_ALW.Value)+
                                         (CDSet1OTH3_ALW.Value)+
                                         (CDSet1OTHER_PY1.Value)+
                                         (CDSet1OTHER_PY2.Value)+
                                         (CDSet1TEEN_FEE.Value)+
                                         (CDSet1UNIV_SPRT.Value)+
                                         (CDSet1PRMT_ALW.Value)+
                                         (CDSet1HOLI_ALW.Value)+
                                         (CDSet1OT_ALW.Value)+
                                         (CDSet1NGT_ALW.Value)+
                                         (CDSet1NNGT_ALW.Value)+
                                         (CDSet1PTM_PTMPY.Value)+
                                         (CDSet1PTM_OTPY.Value)+
                                         (CDSet1BNS.Value)+
                                         (CDSet1SPC_BNS.Value)+
                                         (CDSet1PTRAIN_MN.Value)+
                                         (CDSet1ATT_ALW.Value)+
                                         (CDSet1INCNTIV.Value)+
                                         (CDSet1NOREST_ALW.Value)+
                                         (CDSet1TVAC_BON.Value)+
                                         (CDSet1RSRCH_ALW.Value)+
                                         (CDSet1NT_TEACH_S.Value)+
                                         (CDSet1FX_EDU_S.Value)+
                                         (CDSet1TEXT_RSRCH.Value)+
                                         (CDSet1PROF_RSRCH.Value)+
                                         (CDSet1PROF_DENBN.Value)+
                                         (CDSet1TVAC_WKALW.Value)+
                                         (CDSet1SP_C_ALW.Value)+
                                         (CDSet1SP_P_ALW.Value)+
                                         (CDSet1ONWTCH_MN.Value)+   //당직
                                         (CDSet1SP_E_ALW.Value) );
               {공제총액구하기}
               CDSet1.FieldByName('D_MONY_SUM').AsFloat := (
                                         (CDSet1PY_FUND_MN.Value)+
                                         (CDSet1PY_GATAX_C.Value)+
                                         (CDSet1PY_RES_TAX.Value)+
                                         (CDSet1BNS_FUND_MN.Value)+
                                         (CDSet1BNS_GATAX_C.Value)+
                                         (CDSet1BNS_RES_TAX.Value)+
                                         (CDSet1JAEH_SVG.Value)+
                                         (CDSet1WKER_SVG.Value)+
                                         (CDSet1RURAL_TAX.Value)+
                                         (CDSet1EXEMPT.Value)+
                                         (CDSet1TEACH_MN.Value)+
                                         (CDSet1TEACH_LND.Value)+
                                         (CDSet1NPEN_MONY.Value)+
                                         (CDSet1CAREINS_MN.Value)+
                                         (CDSet1VILBNK_RPY.Value)+
                                         (CDSet1UNFEE_DED.Value)+
                                         (CDSet1DON_DED.Value)+
                                         (CDSet1LFUND_DED.Value)+
                                         (CDSet1ASCN_DED.Value)+
                                         (CDSet1HAMSU_DED.Value)+
                                         (CDSet1PARKI_DED.Value)+
                                         (CDSet1BNKLN_DED.Value)+
                                         (CDSet1DONAT_MONY.Value)+
                                         (CDSet1OTH_TENNIS.Value)+
                                         (CDSet1OTH_DR.Value)+
                                         (CDSet1OTH_INLAB.Value)+
                                         (CDSet1OTH_D_MN1.Value)+
                                         (CDSet1OTH_D_MN2.Value)+
                                         (CDSet1DEPOSIT.Value)+
                                         (CDSet1BOOK_MAGA.Value)+
                                         (CDSet1EMP_INS.Value)+
                                         (CDSet1INDI_INS.Value)+
                                         (CDSet1CREDIT_FS.Value) );
               {통상임금}
               CDSet1NORMAL_SAL.Value := (
                                         (CDSet1PYMT_HUND.Value)+
                                         (CDSet1DUTY_ALW.Value)+
                                         (CDSet1TECH_ALW.Value)+
                                         (CDSet1MNTR_ALW.Value)+
                                         (CDSet1SPEC_ALW.Value)+
                                         (CDSet1LTERM_ALW.Value)+
                                         (CDSet1LVSPRT_ALW.Value)+
                                         (CDSet1MEAL_SPRT_M.Value)+
                                         (CDSet1TRAF_SPRT_M.Value)+
                                         (CDSet1DNGR_ALW.Value));
               {실수령액구하기}
               CDSet1.FieldByName('NETINCOM').AsFloat := (
                                         (CDSet1.FieldByName('PY_T_SUM').AsFloat.Value)-
                                         (CDSet1.FieldByName('D_MONY_SUM').AsFloat) );



               i_NTMP2 := 0;
               if rg_JobType.ItemIndex  = 1 then  //전공의
               begin
               i_NTMP2   :=   ( CDSet1FAMLY_ALW.Value   +   //* 가족수당       PY01-AMT(18)  */
                               CDSet1TEEN_FEE.Value    +   //* 중고학자금     PY01-AMT(25)  */
                               CDSet1UNIV_SPRT.Value   +   //* 대학학비보조   PY01-AMT(26)  */
                               CDSet1PTM_PTMPY.Value   +   //* 시간제시간급?  PY01-AMT(32)  */
                               CDSet1TVAC_WKALW.Value  +   //* 시간제시간급?  PY01-AMT(32)명절근무수당  */
                               CDSet1INCNTIV.Value     );  //* 성과급         PY01-AMT(38)  */
               end
               else if rg_JobType.ItemIndex  = 2 then
               begin
                i_NTMP2  :=  (
                                CDSet1PROF_RSRCH.Value  +   //* 선택진료연구       PY01-AMT(07)  */
                                CDSet1FAMLY_ALW.Value   +   //* 가족수당       PY01-AMT(18)  */
                                CDSet1OTHER_PY1.Value   +   // 감정...
                                CDSet1TEEN_FEE.Value    +   //* 중고학자금     PY01-AMT(25)  */
                                CDSet1UNIV_SPRT.Value   +   //* 대학학비보조   PY01-AMT(26)  */
                                CDSet1PROF_DENBN.Value );   //* 치과교수성과급         PY01-AMT(38)  */

               end
               else if rg_JobType.ItemIndex  = 0 then
               begin
                   i_NTMP2   :=   ( CDSet1FAMLY_ALW.Value   +   //* 가족수당       */
                                    CDSet1TEEN_FEE.Value    +   //* 중고학자금     */
                                    CDSet1UNIV_SPRT.Value   +   //* 대학학비보조   */
                                    CDSet1PRTRT_ALW.Value   +   //* 지정진료수당   */
                                    CDSet1TVAC_WKALW.Value  +   //* 명절근무수당   */
                                    CDSet1INCNTIV.Value     );  //* 성과급         */

               end
               else if rg_JobType.ItemIndex  = 3 then
                   i_NTMP2 := 0;

               CDSet1EMP_INS.Value := KRound(Trunc(( CDSet1.FieldByName('PY_T_SUM').AsFloat.Value - i_NTMP2)* 0.0045)) ;

               {급여총액,공제액계,실수령액을 StringGrid와 statictext에 넣음}
               if (CDSet1.FieldByName('PY_T_SUM').AsFloat.Value) < 0 then
                    stgd_Data.Cells[2,78] := Alignedtext(Font.handle,
                                             '-'+InsertComma(FloatToStr(-(StrToFloat(CDSet1.FieldByName('PY_T_SUM').AsFloat.AsString))))
                                             ,stgd_Data.ColWidths[2],taRightJustify)
               else
                    stgd_Data.Cells[2,78] := Alignedtext(Font.handle,
                                             InsertComma(CDSet1.FieldByName('PY_T_SUM').AsFloat.AsString)
                                             ,stgd_Data.ColWidths[2],taRightJustify);
               lb_py_aft.Caption  := stgd_Data.Cells[2,78];

               if (CDSet1.FieldByName('D_MONY_SUM').AsFloat) < 0 then
                    stgd_Data.Cells[2,77] := Alignedtext(Font.handle,
                                             '-'+InsertComma(FloatToStr(-(StrToFloat(CDSet1D_MONY_SUM.AsString))))
                                             ,stgd_Data.ColWidths[2],taRightJustify)
               else
                    stgd_Data.Cells[2,77] := Alignedtext(Font.handle,
                                             InsertComma(CDSet1D_MONY_SUM.AsString)
                                             ,stgd_Data.ColWidths[2],taRightJustify);
               lb_d_aft.Caption  := stgd_Data.Cells[2,77];

               if (CDSet1.FieldByName('NETINCOM').AsFloat) < 0 then
                    stgd_Data.Cells[2,79] := Alignedtext(Font.handle,
                                             '-'+InsertComma(FloatToStr(-(StrToFloat(CDSet1NETINCOM.AsString))))
                                             ,stgd_Data.ColWidths[2],taRightJustify)
               else
                    stgd_Data.Cells[2,79] := Alignedtext(Font.handle,
                                             InsertComma(CDSet1NETINCOM.AsString)
                                             ,stgd_Data.ColWidths[2],taRightJustify);
               lb_net_aft.Caption  := stgd_Data.Cells[2,79];

               Screen.Cursor := crSQLWait;
               try
                    if CDSet1.State = dsEdit then
                    begin
                         CDSet1.FieldByName('EDIT_ID').AsString := s_UserId;
                    end;

                    Post;
                    ShowMessage('변경되어 저장되었습니다 !');

                    bbt_CancelClick(Sender);
               except
                  on E: Exception do
                  begin
                     ShowMessage('전월데이터 에러.' +#13#10+ '[' + E.Message + ']');
                     Exit;
                  end;
              end;
         finally
          Pnl_Progress.Visible := False;
          Screen.Cursor := crArrow;
     end;
  end;

  ed_Id.SetFocus;
  ed_Id.SelectAll;
*)
end;

procedure TGB2300S.bbt_CancelClick(Sender: TObject);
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

procedure TGB2300S.stgd_DataSelectCell(Sender: TObject; Col, Row: Integer;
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

procedure TGB2300S.ed_IdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if ( key = vk_Return ) and ( Length(Trim(ed_Id.Text)) = 5 ) then
    bbt_QueryClick(Sender);
    // prQueryRet;
end;

procedure TGB2300S.ed_IdExit(Sender: TObject);
begin
  if ( Length( Trim(ed_Id.Text)) > 0 ) and
     ( Length( Trim(ed_Id.Text)) < 5 ) then
  begin
    MessageDlg( '개인번호 5자리를 정확히 입력하십시요',mtWarning, [mbOK], 0 );
    ed_Id.Clear;
    ed_Id.SetFocus;
  end;
end;

procedure TGB2300S.bbt_QueryClick(Sender: TObject);
begin
  StrGrid_Setting;
  if ( Length( ed_Id.Text) > 0 ) and
     ( Length( ed_Id.Text) < 5 ) then
  begin
    MessageDlg( '개인번호 5자리를 정확히 입력하십시요',mtWarning, [mbOK], 0 );
    ed_Id.Clear;
    ed_Id.SetFocus;
  end
  else
    prQueryRet;
end;

procedure TGB2300S.prQueryRet;
var
  i,n_Row : Integer;
  sDate : String;
  s_Year : String;
begin
(*
     // 변경된 내용을 초기화한다.
     for i := 0 to lb_Modify.Items.Count-1 do
     begin
      n_Row := StrToInt(lb_Modify.Items[i]);
      stgd_Data.Cells[3,n_Row] := '';
      stgd_Data.Cells[4,n_Row] := '';
     end;

     lb_Modify.Items.Clear;
*)
     lb_py_bef.Caption := '';
     lb_py_aft.Caption := '';
     lb_d_bef.Caption  := '';
     lb_d_aft.Caption  := '';
     lb_net_bef.Caption:= '';
     lb_net_aft.Caption:= '';

     if Length(Trim(ed_ID.Text)) <> 5 then
     begin
          ShowMessage('개인번호를 입력하세요 !');
          ed_ID.SetFocus;
          Exit;
     end;

     sDate := DateToStr2(dtp_Pydt.Date);


     if rg_File.ItemIndex = 0 then
     begin
//#+----------------------------------------------------------------------------+
//#|      RPC Name        :                                 |
//#|      Description     : 급여데이타 급여변경                                 |
//#|      Relational Table: GBMOSALT                                            |
//#|      AUTHOR          : 야정호                                              |
//#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               Try
                    Memo1.Text := '';
                    GASPLHS := TGASPLHS.create(Application);
                    GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
                    GASPLHS.Show;
                    GASPLHS.Refresh;
                    Sql.Clear;
                    Sql.Add('  SELECT PY_DT,PY_CD,HOSPI_CLS,ID,END_CLS,JOBTYPE_CD,NM,SSN,JOBTYPE1_CD   , ');
                    for i := 1 to stgd_Data.RowCount - 1 do
                    begin
                         Sql.Add('           ISNULL(' + Trim(stgd_Data.Cells[3,i]) + ',0) ' + Trim(stgd_Data.Cells[3,i]) + ',')
                    end;
(*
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
                    Sql.Add('             /*기타지급1*/             OTHER_PY1,   ');
                    Sql.Add('             /*기타지급2*/             OTHER_PY2,   ');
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
                    Sql.Add('             /*가계지원비*/            PTRAIN_MN,   ');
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
                    Sql.Add('             /*의료보험료*/            CAREINS_MN,  ');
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
*)                    
                    Sql.Add('             EDIT_ID     FROM GBMOSALT              ');
                    Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
                    Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                    Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
                    Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr( rg_JobType.ItemIndex + 1)) + '''   ');
                    Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
                    memo1.Text := Sql.text;
                    Open;
               Finally
                    GASPLHS.Hide;
                    GASPLHS.Free;
               end;
          end;
     end
     else
     begin
          s_Year := copy( sDate,1,4);
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_sel_GBYSALTT2300                                |
//#|      Description     : 년별급여집계테이블을 조회한다.                      |
//#|      AUTHOR          : 김대현                                              |
//#|      Relational Table: GBYSALTT                                            |
//#+----------------------------------------------------------------------------+
          with CDSet1 do
          begin
               Try
                    Memo1.Text := '';
                    GASPLHS := TGASPLHS.create(Application);
                    GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
                    GASPLHS.Show;
                    GASPLHS.Refresh;
                    Sql.Clear;
                    Sql.Add('  SELECT A.PY_YR,A.ID,B.NM, ');
                    for i := 1 to stgd_Data.RowCount - 1 do
                    begin
                         Sql.Add('           ISNULL(' + Trim(stgd_Data.Cells[3,i]) + ',0) ' + Trim(stgd_Data.Cells[3,i]) + ',')
                    end;
(*
                    Sql.Add('  SELECT     /*급여년도*/            A.PY_YR           PY_YR,         ');
                    Sql.Add('             /*개인번호*/            A.ID              ID,            ');
                    Sql.Add('             /*성명*/                B.NM              NM,            ');
                    Sql.Add('             /*본봉100%*/            A.PYMT_HUND       PYMT_HUND,     ');
                    Sql.Add('             /*본봉*/                A.PYMT_BON        PYMT_BON,      ');
                    Sql.Add('             /*직책수당*/            A.DUTY_ALW        DUTY_ALW,      ');
                    Sql.Add('             /*직무수당*/            A.JOB_ALW         JOB_ALW,       ');
                    Sql.Add('             /*진료수당*/            A.TRT_ALW         TRT_ALW,       ');
                    Sql.Add('             /*지정진료수당*/        A.PRTRT_ALW       PRTRT_ALW,     ');
                    Sql.Add('             /*기술수당*/            A.TECH_ALW        TECH_ALW,      ');
                    Sql.Add('             /*출납수당*/            A.MNTR_ALW        MNTR_ALW,      ');
                    Sql.Add('             /*별정수당*/            A.SPEC_ALW        SPEC_ALW,      ');
                    Sql.Add('             /*감사수당*/            A.AUDT_ALW        AUDT_ALW,      ');
                    Sql.Add('             /*비서수당*/            A.SEC_ALW         SEC_ALW,       ');
                    Sql.Add('             /*명절근무수당*/        A.COO_TRT_ALW     COO_TRT_ALW,  ');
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
                    Sql.Add('             /*기타지급1*/           A.OTHER_PY1       OTHER_PY1,     ');
                    Sql.Add('             /*기타지급2*/           A.OTHER_PY2       OTHER_PY2,     ');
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
                    Sql.Add('             /*가계지원비*/          A.PTRAIN_MN       PTRAIN_MN,     ');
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
                    Sql.Add('             /*의료보험료*/          A.CAREINS_MN      CAREINS_MN,    ');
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
                    Sql.Add('             /*수정(작성)일*/        A.EDIT_DT         EDIT_DT,       ');
                    Sql.Add('                                     A.EDIT_ID         EDIT_ID        ');
*)
                    Sql.Add('   FROM GBYSALTT A, GBSALBCT B                                        ');
                    Sql.Add('   WHERE A.PY_YR   = ' + '''' + s_Year + '''   ');
                    Sql.Add('     AND A.ID = ISNULL(' + '''' + Trim(ed_id.Text) + ''', A.ID )      ');
                    Sql.Add('     AND B.ID = A.ID                                                  ');
                    Memo1.text := Sql.Text;
                    Open;
               Finally
                    GASPLHS.Hide;
                    GASPLHS.Free;
               end;
          end;
     end;
     if CDSet1.RecordCount < 1 then
     begin
          MessageDlg('해당 자료가 없습니다. '+#13+
                      '신규로 입력하시려면 입력버튼을 누르십시요.',
                       mtConfirmation,[mbOk],0);
        for i := 1 to stgd_Data.RowCount -1 do
        begin
          stgd_Data.Cells[2,i] := '';
          stgd_Data.Cells[3,i] := '';
          stgd_Data.Cells[4,i] := '';
        end;
        stgd_Data.Options := stgd_Data.Options - [goEditing];
        Exit;
     end
     else
     begin
        {변경전 금액을 보여준다.}
        if (CDSet1.FieldByName('PY_T_SUM').AsFloat) < 0 then
          lb_py_bef.Caption  :=
            '-' + InsertComma(FloatToStr(-(CDSet1.FieldByName('PY_T_SUM').AsFloat)))
        else
          lb_py_bef.Caption  := InsertComma(FloatToStr(CDSet1.FieldByName('PY_T_SUM').AsFloat));

        if (CDSet1.FieldByName('D_MONY_SUM').AsFloat) < 0 then
          lb_d_bef.Caption  :=
            '-' + InsertComma(FloatToStr(-(CDSet1.FieldByName('D_MONY_SUM').AsFloat)))
        else
          lb_d_bef.Caption  := InsertComma(FloatToStr(CDSet1.FieldByName('D_MONY_SUM').AsFloat));

        if (CDSet1.FieldByName('NETINCOM').AsFloat) < 0 then
          lb_net_bef.Caption  :=
            '-' + InsertComma(FloatToStr(-(CDSet1.FieldByName('NETINCOM').AsFloat)))
        else
          lb_net_bef.Caption  := InsertComma(FloatToStr(CDSet1.FieldByName('NETINCOM').AsFloat));

        stgd_Data.Options := stgd_Data.Options+[goEditing];
     end;

     ed_Name.Text := CDSet1.FieldByName('NM').AsString;

     for i := 1 to stgd_Data.RowCount - 1 do
     begin
          stgd_Data.Cells[4,i] := FormatFloat('###,##0',CDSet1.FieldByName(Trim(stgd_Data.Cells[3,i])).ASFloat);
     end;

end;

procedure TGB2300S.stgd_DataKeyPress(Sender: TObject; var Key: Char);
var
  f_Value1,f_Value2,f_Value3 : Real;
begin
  f_Value1 := 0;
  f_Value2 := 0;
  f_Value3 := 0;

  With stgd_Data do
  begin
    if Key = #13 then
    begin
      if Length(Trim(Cells[3,Row])) = 0 then
      begin
        Cells[4,Row] := Cells[2,Row];
        Exit;
      end;

      if DeleteComma(Cells[3,Row]) <> '0' then
      begin
        try
          f_Value1 := StrToFloat(DeleteComma(Cells[2,Row]));
          f_Value2 := StrToFloat(DeleteComma(Cells[3,Row]));


          if f_Value2 < 0 then
            Cells[3,Row] := Alignedtext(Font.handle,
                '-' + InsertComma(FloatToStr(-(f_Value2)))
                                    , ColWidths[3],taRightJustify)
          else
            Cells[3,Row] := Alignedtext(Font.handle,
            InsertComma(FloatToStr(f_Value2))
                                    , ColWidths[3],taRightJustify);

          f_Value3 := f_Value2 + f_Value1;

          if f_Value3 < 0 then
            Cells[4,Row] := Alignedtext(Font.handle,
                '-' + InsertComma(FloatToStr(-(f_Value3)))
                                    , ColWidths[4],taRightJustify)
          else
            Cells[4,Row] := Alignedtext(Font.handle,
                InsertComma(FloatToStr(f_Value3))
                                    , ColWidths[4],taRightJustify);
        except
          ShowMessage('입력형식이 틀립니다 !');
        end;
      end;
    end;
  end;
end;

procedure TGB2300S.bbt_InsertClick(Sender: TObject);
var
   rc : integer;
   RpcErrorMsg: TPchar;
begin
  if ( Length( ed_Id.Text ) = 0 ) then
  begin
    MessageDlg('개인번호를 정확히 입력하십시요.',mtWarning,[mbOK],0);
    ed_Id.SetFocus;
    Exit;
  end;

  if MessageDlg('급여일자 = ' + DateToStr2(dtp_Pydt.Date) + #13 +
                '지급코드 = ' + dblcbx_Pycd.Text + #13 +
                '지급병원 = ' + dblcbx_Hospi_Cls.Text + #13 +
                '개인번호 = ' + ed_Id.Text + ' 의 조건으로 ' + #13 +
                '월별급여DATA를 생성하시겠습니까?',
                mtConfirmation, [mbYes,mbNo], 0 ) = mrNo then
     Exit;
    {조건에 해당하는 자료 추가}
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_ins_GBMOSALT2300                                |
//#|      Description     : 월별급여테이블에 1RECORD DATA를 추가한다.           |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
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
end;

procedure TGB2300S.ed_IdChange(Sender: TObject);
begin
  {변경전 금액들을 clear한다.}
  lb_py_bef.Caption  := '';
  lb_py_aft.Caption  := '';
  lb_d_bef.Caption   := '';
  lb_d_aft.Caption   := '';
  lb_net_bef.Caption := '';
  lb_net_aft.Caption := '';

end;

procedure TGB2300S.rg_FileClick(Sender: TObject);
begin
  if CDSet1.Active then
    CDSet1.Active := False;

  //if rg_File.ItemIndex = 0 then
  //  CDSet1.ProviderName := EP_MOSAL.Name
  //else
  //  CDSet1.ProviderName := EP_YSAL.Name;
end;

procedure TGB2300S.bbt_DeleteClick(Sender: TObject);
var
  s_Id : String;
  s_Pydt : String;
  rc: longint;
  oerrmsg: String;
  ipay_dt, ipay_cd, iid_calc : String;
begin
     s_Pydt := DateToStr( dtp_Pydt.Date );

     {개인번호 입력여부를 체크한다.}
     if Length( ed_Id.Text) <> 5  then
     begin
          MessageDlg('삭제하고자 하는 개인번호를'+#13+
                     '정확히 입력하십시요.',
                    mtWarning,[mbOK],0);
          ed_Id.SetFocus;
          ed_Id.SelectAll;
          Exit;
     end;

     {직종판단}
     gJobtype := JobType1_3Check(rg_JobType.ItemIndex);

     s_Id := ''; {s_Id의 초기화}
     if length( ed_Id.Text ) > 0 then {개인번호가 입력되어 있으면}
          s_Id := '개인번호 ' + ed_Id.Text ;

     if MessageDlg(s_Pydt + ' ' + dblcbx_Pycd.Text + ' ' +
                   rg_JobType.Items[rg_JobType.ItemIndex] + ' '
                   + s_Id + '의' + #13 + '월별급여 DATA를 정말로 삭제하시겠습니까?',
                  mtWarning,[mbYes,mbNo],0) = mrNo then      Exit
     else
     begin
          Try
               GASPLHS := TGASPLHS.create(Application);
               GASPLHS.Lbl_Message.Caption := '자료 삭제 중입니다...';
               GASPLHS.Show;
               GASPLHS.Refresh;
               Query1 := TADOQuery.Create(Application);
               Query1.Connection := GBDMS.ADOConnection1;
               Try
                    with Query1 do
                    begin
                         Sql.Clear;
                         Sql.Add(' DELETE FROM GBMOSALT ');
                         Sql.Add(' WHERE   PY_DT	= ' + '''' + DateToStr2( dtp_Pydt.Date ) + '''  ');
                         Sql.Add('   AND   PY_CD	= ' + '''' + dblcbx_Pycd.KeyValue + ''' ');
                         Sql.Add('   AND   HOSPI_CLS = ''1''  ');
                         Sql.Add('   AND   JOBTYPE1_CD = ' + '''' + gJobtype + '''   ');
                         Sql.Add('   AND   ID   =  ISNULL( ' + '''' + Trim(ed_Id.Text) + ''', ID )   ');
                         Sql.Add('   AND   ISNULL(END_CLS,''N'')  !=  ''Y'' ');
                         ExecSql;
                    end;
               Except
                    on E: Exception  do
                    begin
                         ShowMessage('월별급여내역의 삭제 에러 발생...');
                    end;
               end;

               ShowMessage('월별급여내역의 해당 자료가 삭제 되었습니다');
          Finally
               GASPLHS.Hide;
               GASPLHS.Free;
               Query1.Close;
               Query1.Free;
          end;
     end;
     { 작업 후 확인하기 위해 }
     bbt_QueryClick(Sender);
end;

procedure TGB2300S.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
     if (Key = VK_F12) then
     begin
          if Memo1.Visible = True then Memo1.Visible := False
          else Memo1.Visible := True;
     end;
end;

procedure TGB2300S.stgd_DataCanEditCell(Sender: TObject; ARow,
  ACol: Integer; var CanEdit: Boolean);
begin
     CanEdit := False;
     if (ARow > 0) and ((ACol = 1) or (ACol = 5)) Then
        CanEdit := True;
end;

procedure TGB2300S.stgd_DataCheckBoxClick(Sender: TObject; ACol,
  ARow: Integer; State: Boolean);
begin
     if ARow > 0 Then begin
        if State = True Then
           stgd_Data.Cells[7,ARow] := 'Y'
        else
           stgd_Data.Cells[7,ARow] := 'N';
     end;
end;

procedure TGB2300S.stgd_DataCellValidate(Sender: TObject; ACol,
  ARow: Integer; var Value: String; var Valid: Boolean);
begin
 if (ARow > 0) and (ACol = 5) then
 begin
  if Valid then
  begin
    stgd_Data.Cells[ACol,ARow] := FormatFloat('###,##0',StrToFloat(Value));
    if StrToFloat(Value) <> 0 then
    begin
       stgd_Data.Cells[6,ARow] := FormatFloat('###,##0',StrToFloat(DeleteComma(stgd_Data.Cells[4,ARow])) + StrToFloat(Value));
       stgd_Data.Cells[7,ARow] := 'Y';
       stgd_Data.SetCheckBoxState(1,ARow,True);
    end
    else
    begin
       stgd_Data.Cells[6,ARow] := '0';
       stgd_Data.Cells[7,ARow] := 'N';
       stgd_Data.SetCheckBoxState(1,ARow,False);
    end;
    Pay_Sum_Calc_Procedure;
  end;
 end;
end;


procedure TGB2300S.Pay_Sum_Calc_Procedure;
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

     lb_d_aft.Caption := FormatFloat('###,##0',G_Sum);  //'공제액계';
     lb_py_aft.Caption := FormatFloat('###,##0',Py_Sum); // '급여총액';
     lb_net_aft.Caption := FormatFloat('###,##0',Py_Sum - G_Sum); // '급여총액';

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

procedure TGB2300S.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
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

procedure TGB2300S.stgd_DataGetAlignment(Sender: TObject; ARow,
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

end.
