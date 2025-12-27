unit GB9100T;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGridEH, Spin, Mask, Db,
  DBTables, DBGrids, DBClient, DBCtrls, ADODB;

type
  TGB9100S = class(TForm)
    bbt_Query: TBitBtn;
    DBGridEH1: TDBGridEH;
    Panel1: TPanel;
    Panel2: TPanel;
    bbt_Exit: TBitBtn;
    stgd_Atrrb: TStringGrid;
    stgd_Fldnm: TStringGrid;
    DataSource1: TDataSource;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    Pnl_Progress: TPanel;
    Label1: TLabel;
    Timer1: TTimer;
    Label4: TLabel;
    mskYM: TMaskEdit;
    spbt_YM: TSpinButton;
    cbxList: TComboBox;
    GroupBox1: TGroupBox;
    Label42: TLabel;
    Label45: TLabel;
    dblcbx_Pycd: TDBLookupComboBox;
    dblcbx_Hospi_Cls: TDBLookupComboBox;
    StatusBar1: TStatusBar;
    Panel4: TPanel;
    ed_Condition: TEdit;
    Panel5: TPanel;
    Panel3: TPanel;
    Panel6: TPanel;
    ed_Item: TEdit;
    CDSet_List: TADOQuery;
    CDSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure bbt_ExitClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure stgd_AtrrbSelectCell(Sender: TObject; Col, Row: Integer;
      var CanSelect: Boolean);
    procedure bbt_QueryClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbxListChange(Sender: TObject);
    procedure cbxListEnter(Sender: TObject);
    procedure cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure mskYMEnter(Sender: TObject);
    procedure mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure spbt_YMDownClick(Sender: TObject);
    procedure spbt_YMUpClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsClick(Sender: TObject);
    procedure dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
    procedure dblcbx_PycdClick(Sender: TObject);
    procedure dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  private
    CDSet1JOBTYPELK: TStringField;
    CDSet1POSRK_CDLK: TStringField;
    CDSet1COST_UNT_CDLK: TStringField;

    sDate:string;

    procedure prQueryRet;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GB9100S: TGB9100S;

implementation

uses GBDMT, mUtils, mPayList;

{$R *.DFM}

procedure TGB9100S.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  GB9100S := nil;
  Action := caFree;
end;

procedure TGB9100S.bbt_ExitClick(Sender: TObject);
begin
  // 폼을 닫는다.
  GB9100S.Close;
end;

procedure TGB9100S.FormShow(Sender: TObject);
begin
  GBDMS.CDSet_Sysdate.Active := True;
  mskYM.Text := GBDMS.CDSet_Sysdate.FieldByName('SYS_Y').Value +
                GBDMS.CDSet_Sysdate.FieldByName('SYS_M').Value;
  GBDMS.CDSet_Sysdate.Active := False;
end;

procedure TGB9100S.FormCreate(Sender: TObject);
var
  i,j,nRow,nCol : Integer;
  sFieldNm : String;
begin
  stgd_Atrrb.Cells[0,0]  := '결근일수';
  stgd_Atrrb.Cells[1,0]  := '협회비코드';
  stgd_Atrrb.Cells[2,0]  := '감사수당코드';
  stgd_Atrrb.Cells[3,0]  := '은행대출금코드';
  stgd_Atrrb.Cells[4,0]  := '상여지급율';
  stgd_Atrrb.Cells[5,0]  := '의료보험증번호';
  stgd_Atrrb.Cells[6,0]  := '책임회계단위코드';
  stgd_Atrrb.Cells[7,0]  := '장애자';
  stgd_Atrrb.Cells[8,0]  := '현재직책코드';
  stgd_Atrrb.Cells[9,0]  := '정산예치금';
  stgd_Atrrb.Cells[0,1]  := '위험수당코드';
  stgd_Atrrb.Cells[1,1]  := '의국회비코드';
  stgd_Atrrb.Cells[2,1]  := '기숙사비코드';
  stgd_Atrrb.Cells[3,1]  := '세공제부양가족';
  stgd_Atrrb.Cells[4,1]  := '직책수당코드';
  stgd_Atrrb.Cells[5,1]  := '대우수당코드';
  stgd_Atrrb.Cells[6,1]  := '발령구분코드';
  stgd_Atrrb.Cells[7,1]  := '정액수당코드';
  stgd_Atrrb.Cells[8,1]  := '여자세대주';
  stgd_Atrrb.Cells[9,1]  := '함수회비코드';
  stgd_Atrrb.Cells[0,2]  := '고교학자금구분';
  stgd_Atrrb.Cells[1,2]  := '내과임상회비코드';
  stgd_Atrrb.Cells[2,2]  := '반장수당코드';
  stgd_Atrrb.Cells[3,2]  := '장기발전기금코드';
  stgd_Atrrb.Cells[4,2]  := '중학학자금구분';
  stgd_Atrrb.Cells[5,2]  := '출납수당코드';
  stgd_Atrrb.Cells[6,2]  := '최신호봉';
  stgd_Atrrb.Cells[7,2]  := '무주택';
  stgd_Atrrb.Cells[8,2]  := '국민연금결정액';
  stgd_Atrrb.Cells[9,2]  := '국민연금등급코드';
  stgd_Atrrb.Cells[0,3]  := '국민연금';
  stgd_Atrrb.Cells[1,3]  := '이전개인번호';
  stgd_Atrrb.Cells[2,3]  := '구호봉';
  stgd_Atrrb.Cells[3,3]  := '기타수당코드1';
  stgd_Atrrb.Cells[4,3]  := '기타공제코드1';
  stgd_Atrrb.Cells[5,3]  := '기타수당코드2';
  stgd_Atrrb.Cells[6,3]  := '기타공제코드2';
  stgd_Atrrb.Cells[7,3]  := '기타수당코드3';
  stgd_Atrrb.Cells[8,3]  := '기타공제코드3';
  stgd_Atrrb.Cells[9,3]  := '기타수당코드4';
  stgd_Atrrb.Cells[0,4]  := '기타공제코드4';
  stgd_Atrrb.Cells[1,4]  := '기타수당코드5';
  stgd_Atrrb.Cells[2,4]  := '기타공제코드5';
  stgd_Atrrb.Cells[3,4]  := '기타처리구분';
  stgd_Atrrb.Cells[4,4]  := '기타공제금액1';
  stgd_Atrrb.Cells[5,4]  := '기타공제금액2';
  stgd_Atrrb.Cells[6,4]  := '특근휴근일수';
  stgd_Atrrb.Cells[7,4]  := '특근야간근무시간';
  stgd_Atrrb.Cells[8,4]  := '특근통상야근';
  stgd_Atrrb.Cells[9,4]  := '특근시간외근무시간';
  stgd_Atrrb.Cells[0,5]  := '특근단시간시간외시간';
  stgd_Atrrb.Cells[1,5]  := '특근단시간근무시간';
  stgd_Atrrb.Cells[2,5]  := '특근명절근무일수';
  stgd_Atrrb.Cells[3,5]  := '특근시간제주휴일수';
  stgd_Atrrb.Cells[4,5]  := '특근기타시간3';
  stgd_Atrrb.Cells[5,5]  := '특근기타시간4';
  stgd_Atrrb.Cells[6,5]  := '주차요금코드';
  stgd_Atrrb.Cells[7,5]  := '파견지구분';
  stgd_Atrrb.Cells[8,5]  := '직급코드';
  stgd_Atrrb.Cells[9,5]  := '업무보조수당코드';
  stgd_Atrrb.Cells[0,6]  := '급상여처리구분';
  stgd_Atrrb.Cells[1,6]  := '현호봉승급기준일자';
  stgd_Atrrb.Cells[2,6]  := '지급은행코드1';
  stgd_Atrrb.Cells[3,6]  := '지급은행코드2';
  stgd_Atrrb.Cells[4,6]  := '급여이체통장번호1';
  stgd_Atrrb.Cells[5,6]  := '급여이체통장번호2';
  stgd_Atrrb.Cells[6,6]  := '퇴직연금가입회사';
  stgd_Atrrb.Cells[7,6]  := '퇴직연금가입번호';
  stgd_Atrrb.Cells[8,6]  := '단체퇴직보험가입회사';
  stgd_Atrrb.Cells[9,6]  := '단체퇴직보험가입번호';
  stgd_Atrrb.Cells[0,7]  := '경로부양';
  stgd_Atrrb.Cells[1,7]  := '비서수당코드';
  stgd_Atrrb.Cells[2,7]  := '예비1';
  stgd_Atrrb.Cells[3,7]  := '예비2';
  stgd_Atrrb.Cells[4,7]  := '별정수당코드';
  stgd_Atrrb.Cells[5,7]  := '부양가족';
  stgd_Atrrb.Cells[6,7]  := '배우자';
  stgd_Atrrb.Cells[7,7]  := '별정직책수당코드';
  stgd_Atrrb.Cells[8,7]  := '별정전문직수당코드';
  stgd_Atrrb.Cells[9,7]  := '별정업무보조수당코드';
  stgd_Atrrb.Cells[0,8]  := '주민등록번호';
  stgd_Atrrb.Cells[1,8]  := '교원공제대출금';
  stgd_Atrrb.Cells[2,8]  := '교원공제금';
  stgd_Atrrb.Cells[3,8]  := '교원공제구좌수';
  stgd_Atrrb.Cells[4,8]  := '기술수당코드';
  stgd_Atrrb.Cells[5,8]  := '중고학자금';
  stgd_Atrrb.Cells[6,8]  := '테니스회비코드';
  stgd_Atrrb.Cells[7,8]  := '노조회비코드';
  stgd_Atrrb.Cells[8,8]  := '대학학자금';
  stgd_Atrrb.Cells[9,8]  := '근태예비';
  stgd_Atrrb.Cells[0,9]  := '근태감봉구분';
  stgd_Atrrb.Cells[1,9]  := '근태감봉시작일자';
  stgd_Atrrb.Cells[2,9]  := '근태감봉종료일자';
  stgd_Atrrb.Cells[3,9]  := '근태연수구분';
  stgd_Atrrb.Cells[4,9]  := '근태연수시작일자';
  stgd_Atrrb.Cells[5,9]  := '근태연수종료일자';
  stgd_Atrrb.Cells[6,9]  := '근태기타근태코드1';
  stgd_Atrrb.Cells[7,9]  := '근태기타1시작일자';
  stgd_Atrrb.Cells[8,9]  := '근태기타2종료일자';
  stgd_Atrrb.Cells[9,9]  := '근태기타근태코드2';
  stgd_Atrrb.Cells[0,10] := '근태기타근태코드3';
  stgd_Atrrb.Cells[1,10] := '근태파견구분';
  stgd_Atrrb.Cells[2,10] := '근태파견시작일자';
  stgd_Atrrb.Cells[3,10] := '근태파견종료일자';
  stgd_Atrrb.Cells[4,10] := '근태병가구분';
  stgd_Atrrb.Cells[5,10] := '근태병가시작일자';
  stgd_Atrrb.Cells[6,10] := '근태병가종료일자';
  stgd_Atrrb.Cells[7,10] := '근태정직구분';
  stgd_Atrrb.Cells[8,10] := '근태정직시작일자';
  stgd_Atrrb.Cells[9,10] := '근태정직종료일자';
  stgd_Atrrb.Cells[0,11] := '근태휴직구분';
  stgd_Atrrb.Cells[1,11] := '근태휴직시작일자';
  stgd_Atrrb.Cells[2,11] := '근태휴직종료일자';

  stgd_Fldnm.Cells[0,0]  := 'ABS_DAYS';
  stgd_Fldnm.Cells[1,0]  := 'ASCN_DEDCD';
  stgd_Fldnm.Cells[2,0]  := 'AUDT_ALWCD';
  stgd_Fldnm.Cells[3,0]  := 'BNKLN_DEDCD';
  stgd_Fldnm.Cells[4,0]  := 'B_RATE';
  stgd_Fldnm.Cells[5,0]  := 'CAREINS_NO';
  stgd_Fldnm.Cells[6,0]  := 'COST_UNT_CD';
  stgd_Fldnm.Cells[7,0]  := 'CRIPPLE';
  stgd_Fldnm.Cells[8,0]  := 'CU_DUTY_CD';
  stgd_Fldnm.Cells[9,0]  := 'DEPOSIT';
  stgd_Fldnm.Cells[0,1]  := 'DNGR_ALWCD';
  stgd_Fldnm.Cells[1,1]  := 'DOCT_DEDCD';
  stgd_Fldnm.Cells[2,1]  := 'DON_DEDCD';
  stgd_Fldnm.Cells[3,1]  := 'DTAX_SPRT';
  stgd_Fldnm.Cells[4,1]  := 'DUTY_ALWCD';
  stgd_Fldnm.Cells[5,1]  := 'DWOO_ALWCD';
  stgd_Fldnm.Cells[6,1]  := 'ENTR_CLS_CD';
  stgd_Fldnm.Cells[7,1]  := 'FXMN_ALWCD';
  stgd_Fldnm.Cells[8,1]  := 'F_HUSEH';
  stgd_Fldnm.Cells[9,1]  := 'HAMSU_DEDCD';
  stgd_Fldnm.Cells[0,2]  := 'HIGH_CLS';
  stgd_Fldnm.Cells[1,2]  := 'IMMI_DEDCD';
  stgd_Fldnm.Cells[2,2]  := 'LDR_ALWCD';
  stgd_Fldnm.Cells[3,2]  := 'LFUND_DEDCD';
  stgd_Fldnm.Cells[4,2]  := 'MIDDLE_CLS';
  stgd_Fldnm.Cells[5,2]  := 'MNTR_ALWCD';
  stgd_Fldnm.Cells[6,2]  := 'NEW_PYSTEP';
  stgd_Fldnm.Cells[7,2]  := 'NO_HOUSE';
  stgd_Fldnm.Cells[8,2]  := 'NPEN_DCSN';
  stgd_Fldnm.Cells[9,2]  := 'NPEN_GRCD';
  stgd_Fldnm.Cells[0,3]  := 'NPEN_MONY';
  stgd_Fldnm.Cells[1,3]  := 'OLD_ID';
  stgd_Fldnm.Cells[2,3]  := 'OLD_PYSTEP';
  stgd_Fldnm.Cells[3,3]  := 'OTH1_ALWCD';
  stgd_Fldnm.Cells[4,3]  := 'OTH1_DEDCD';
  stgd_Fldnm.Cells[5,3]  := 'OTH2_ALWCD';
  stgd_Fldnm.Cells[6,3]  := 'OTH2_DEDCD';
  stgd_Fldnm.Cells[7,3]  := 'OTH3_ALWCD';
  stgd_Fldnm.Cells[8,3]  := 'OTH3_DEDCD';
  stgd_Fldnm.Cells[9,3]  := 'OTH4_ALWCD';
  stgd_Fldnm.Cells[0,4]  := 'OTH4_DEDCD';
  stgd_Fldnm.Cells[1,4]  := 'OTH5_ALWCD';
  stgd_Fldnm.Cells[2,4]  := 'OTH5_DEDCD';
  stgd_Fldnm.Cells[3,4]  := 'OTH_CLS';
  stgd_Fldnm.Cells[4,4]  := 'OTH_D_MN1';
  stgd_Fldnm.Cells[5,4]  := 'OTH_D_MN2';
  stgd_Fldnm.Cells[6,4]  := 'OT_HOL_WK';
  stgd_Fldnm.Cells[7,4]  := 'OT_NGT_TM';
  stgd_Fldnm.Cells[8,4]  := 'OT_NORMAL';
  stgd_Fldnm.Cells[9,4]  := 'OT_OVR_TM';
  stgd_Fldnm.Cells[0,5]  := 'OT_PTM_OTM';
  stgd_Fldnm.Cells[1,5]  := 'OT_PTM_WTM';
  stgd_Fldnm.Cells[2,5]  := 'OT_TM1';
  stgd_Fldnm.Cells[3,5]  := 'OT_TM2';
  stgd_Fldnm.Cells[4,5]  := 'OT_TM3';
  stgd_Fldnm.Cells[5,5]  := 'OT_TM4';
  stgd_Fldnm.Cells[6,5]  := 'PARKI_DEDCD';
  stgd_Fldnm.Cells[7,5]  := 'PA_PL_CLS';
  stgd_Fldnm.Cells[8,5]  := 'POSRK_CD';
  stgd_Fldnm.Cells[9,5]  := 'PRMT_ALWCD';
  stgd_Fldnm.Cells[0,6]  := 'PYBON_CLS';
  stgd_Fldnm.Cells[1,6]  := 'PYSTEP_DT';
  stgd_Fldnm.Cells[2,6]  := 'PY_BNK_CD1';
  stgd_Fldnm.Cells[3,6]  := 'PY_BNK_CD2';
  stgd_Fldnm.Cells[4,6]  := 'PY_BOOK_1';
  stgd_Fldnm.Cells[5,6]  := 'PY_BOOK_2';
  stgd_Fldnm.Cells[6,6]  := 'RET_PEN_CP';
  stgd_Fldnm.Cells[7,6]  := 'RET_PEN_NO';
  stgd_Fldnm.Cells[8,6]  := 'RINSU_CP';
  stgd_Fldnm.Cells[9,6]  := 'RINSU_NO';
  stgd_Fldnm.Cells[0,7]  := 'ROLD_SPRT';
  stgd_Fldnm.Cells[1,7]  := 'SEC_ALWCD';
  stgd_Fldnm.Cells[2,7]  := 'SPARE_1';
  stgd_Fldnm.Cells[3,7]  := 'SPARE_2';
  stgd_Fldnm.Cells[4,7]  := 'SPEC_ALWCD';
  stgd_Fldnm.Cells[5,7]  := 'SPRT';
  stgd_Fldnm.Cells[6,7]  := 'SPSE';
  stgd_Fldnm.Cells[7,7]  := 'SP_C_ALWCD';
  stgd_Fldnm.Cells[8,7]  := 'SP_E_ALWCD';
  stgd_Fldnm.Cells[9,7]  := 'SP_P_ALWCD';
  stgd_Fldnm.Cells[0,8]  := 'SSN';
  stgd_Fldnm.Cells[1,8]  := 'TEACH_LND';
  stgd_Fldnm.Cells[2,8]  := 'TEACH_MN';
  stgd_Fldnm.Cells[3,8]  := 'TEACH_NUM';
  stgd_Fldnm.Cells[4,8]  := 'TECH_ALWCD';
  stgd_Fldnm.Cells[5,8]  := 'TEEN_FEE';
  stgd_Fldnm.Cells[6,8]  := 'TENI_DEDCD';
  stgd_Fldnm.Cells[7,8]  := 'UNFEE_DEDCD';
  stgd_Fldnm.Cells[8,8]  := 'UNIV_FEE';
  stgd_Fldnm.Cells[9,8]  := 'WK_ABS_CLS';
  stgd_Fldnm.Cells[0,9]  := 'WK_CUT_CLS';
  stgd_Fldnm.Cells[1,9]  := 'WK_CUT_FDT';
  stgd_Fldnm.Cells[2,9]  := 'WK_CUT_TDT';
  stgd_Fldnm.Cells[3,9]  := 'WK_EDU_CLS';
  stgd_Fldnm.Cells[4,9]  := 'WK_EDU_FDT';
  stgd_Fldnm.Cells[5,9]  := 'WK_EDU_TDT';
  stgd_Fldnm.Cells[6,9]  := 'WK_OTH1';
  stgd_Fldnm.Cells[7,9]  := 'WK_OTH1_FDT';
  stgd_Fldnm.Cells[8,9]  := 'WK_OTH1_TDT';
  stgd_Fldnm.Cells[9,9]  := 'WK_OTH2';
  stgd_Fldnm.Cells[0,10]  := 'WK_OTH3';
  stgd_Fldnm.Cells[1,10]  := 'WK_PA_CLS';
  stgd_Fldnm.Cells[2,10]  := 'WK_PA_FDT';
  stgd_Fldnm.Cells[3,10]  := 'WK_PA_TDT';
  stgd_Fldnm.Cells[4,10]  := 'WK_SIC_CLS';
  stgd_Fldnm.Cells[5,10]  := 'WK_SIC_FDT';
  stgd_Fldnm.Cells[6,10]  := 'WK_SIC_TDT';
  stgd_Fldnm.Cells[7,10]  := 'WK_SSP_CLS';
  stgd_Fldnm.Cells[8,10]  := 'WK_SSP_FDT';
  stgd_Fldnm.Cells[9,10]  := 'WK_SSP_TDT';
  stgd_Fldnm.Cells[0,11]  := 'WK_SUS_CLS';
  stgd_Fldnm.Cells[1,11]  := 'WK_SUS_FDT';
  stgd_Fldnm.Cells[2,11]  := 'WK_SUS_TDT';

  try
    try
      CDSet1.Active := False;
      // 필드명을 구한다.
      sFieldNm := stgd_Fldnm.Cells[stgd_Atrrb.Col,stgd_Atrrb.Row];
{
      EP1.SelectRPC.Params.ParamByName('MFIELD').Value := 'A.'+sFieldNm;
      EP1.SelectRPC.Params.ParamByName('DFIELD').Value := 'B.'+sFieldNm;
      EP1.SelectRPC.Params.ParamByName('PY_DT').Value := '';
      EP1.SelectRPC.Params.ParamByName('PY_CD_i').value := dblcbx_Pycd.KeyValue;
      EP1.SelectRPC.Params.ParamByName('HOSPI_CLS_i').value := 1;//dblcbx_Hospital.KeyValue;

      CDSet1.Active := True;

      CDSet1.FieldByName('ID').DisplayLabel := '개인번호';
      CDSet1.FieldByName('ID').DisplayWidth := 9;
      CDSet1.FieldByName('NM').DisplayLabel := '성명';
      CDSet1.FieldByName('NM').DisplayWidth := 16;
      CDSet1.FieldByName('JOBCODNAME').DisplayLabel := '직종';
      CDSet1.FieldByName('JOBCODNAME').DisplayWidth := 18;
      CDSet1.FieldByName('POSRENAME').DisplayLabel := '직책';
      CDSet1.FieldByName('POSRENAME').DisplayWidth := 18;

      CDSet1.FieldByName('NEW_PYSTEP').DisplayLabel := '최신호봉';
      CDSet1.FieldByName('NEW_PYSTEP').DisplayWidth := 9;
      CDSet1.FieldByName('PY_DT1').DisplayLabel := '지급일자';
      CDSet1.FieldByName('PY_DT1').DisplayWidth := 11;
      CDSet1.FieldByName('PY_DT1').EditMask := '!9999-99-99;0;';
      CDSet1.FieldByName('FIELD1').DisplayLabel := stgd_Atrrb.Cells[0,0]+'1';
      CDSet1.FieldByName('FIELD2').DisplayLabel := stgd_Atrrb.Cells[0,0]+'2';
      CDSet1.FieldByName('JOBTYPE_CD').Visible := False;
      CDSet1.FieldByName('POSRK_CD').Visible := False;
      CDSet1.FieldByName('COST_UNT_CD').Visible := False;
}   except
    end;
  finally
  end;
end;

procedure TGB9100S.stgd_AtrrbSelectCell(Sender: TObject; Col, Row: Integer;
  var CanSelect: Boolean);
begin
  ed_Item.Text := stgd_Atrrb.Cells[Col,Row];
end;

procedure TGB9100S.bbt_QueryClick(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    {목록상자에서 선택 했을경우}
    sDate := CDSet_List.FieldByName('PY_DT').Value
  end
  else
  begin
    {목록상자에서 선택하지 않았을경우}
    sDate := Trim(mskYM.Text);
    if (Length(sDate) < 4) or (Length(sDate) = 5) then
    begin
       ShowMessage('년 또는 년월로 정확히 입력하여 주십시요!');
       mskYM.SetFocus;
       mskYM.SelectAll;
       exit;
    end;
  end;

  if Length(ed_Item.Text) = 0 then
  begin
    ShowMessage('조회항목을 선택하세요 !');
    Exit;
  end;

  ed_Condition.Text := '조회항목 : '+ed_Item.Text+
                       '    지급년월 : '+fnYYm(sDate)+
                       '    지급코드 : '+dblcbx_Pycd.Text+
                       '    지급병원 : '+dblcbx_Hospi_cls.Text;
  try
    Timer1.Enabled := True;
    Label1.Caption := '처리중입니다.';
    prQueryRet;
  finally
    Timer1.Enabled := False;
  end;
end;

procedure TGB9100S.prQueryRet;
var
  nFieldSize : Integer;
  sFieldNm : String;
begin
  // 필드명을 구한다.
  sFieldNm := stgd_Fldnm.Cells[stgd_Atrrb.Col,stgd_Atrrb.Row];

  // 필드 length를 구한다.
  //nFieldSize := StrToInt(Copy(sValue,Pos(',',sValue)+1,Length(sValue)));

  try
    try
      Pnl_Progress.Visible := True;
      sysDelay(2);

      CDSet1.Active := False;
{
      EP1.SelectRPC.Params.ParamByName('MFIELD').Value := 'A.'+sFieldNm;
      EP1.SelectRPC.Params.ParamByName('DFIELD').Value := 'B.'+sFieldNm;
      EP1.SelectRPC.Params.ParamByName('PY_DT').Value := sDate;
      EP1.SelectRPC.Params.ParamByName('PY_CD_i').value := dblcbx_Pycd.KeyValue;
      EP1.SelectRPC.Params.ParamByName('HOSPI_CLS_i').value := dblcbx_Hospi_cls.KeyValue;

      CDSet1.Active := True;

      CDSet1.FieldByName('ID').DisplayLabel := '개인번호';
      CDSet1.FieldByName('ID').DisplayWidth := 9;
      CDSet1.FieldByName('NM').DisplayLabel := '성명';
      CDSet1.FieldByName('NM').DisplayWidth := 16;
      CDSet1.FieldByName('JOBCODNAME').DisplayLabel := '직종';
      CDSet1.FieldByName('JOBCODNAME').DisplayWidth := 18;
      CDSet1.FieldByName('POSRENAME').DisplayLabel := '직책';
      CDSet1.FieldByName('POSRENAME').DisplayWidth := 18;

      CDSet1.FieldByName('NEW_PYSTEP').DisplayLabel := '최신호봉';
      CDSet1.FieldByName('NEW_PYSTEP').DisplayWidth := 9;
      CDSet1.FieldByName('PY_DT1').DisplayLabel := '지급일자';
      CDSet1.FieldByName('PY_DT1').DisplayWidth := 11;
      CDSet1.FieldByName('PY_DT1').EditMask := '!9999-99-99;0;';
      CDSet1.FieldByName('FIELD1').DisplayLabel := stgd_Atrrb.Cells[0,0]+'1';
      CDSet1.FieldByName('FIELD2').DisplayLabel := stgd_Atrrb.Cells[0,0]+'2';
      CDSet1.FieldByName('JOBTYPE_CD').Visible := False;
      CDSet1.FieldByName('POSRK_CD').Visible := False;
      CDSet1.FieldByName('COST_UNT_CD').Visible := False;
}
      if CDSet1.IsEmpty then
      begin
        Pnl_Progress.Visible := False;
        ShowMessage('자료가 없습니다 !');
        Exit;
      end;
    except
      Pnl_Progress.Visible := False;
    end;
  finally
    Pnl_Progress.Visible := False;
  end;
end;

procedure TGB9100S.Timer1Timer(Sender: TObject);
begin
  Label1.Caption := Label1.Caption+'.'
end;

procedure TGB9100S.cbxListChange(Sender: TObject);
begin
  if cbxList.Text <> '' then
  begin
    CDSet_List.RecNo := cbxList.ItemIndex + 1;

    dblcbx_Pycd.KeyValue := CDSet_List.FieldByName('PY_CD').Value;
    dblcbx_Hospi_Cls.KeyValue := CDSet_List.FieldByName('HOSPI_CLS').Value;
  end;
end;

procedure TGB9100S.cbxListEnter(Sender: TObject);
begin
   prPayList(0,0,0,mskYM,cbxList,nil,CDSet_List);
end;

procedure TGB9100S.cbxListKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    cbxList.ItemIndex := -1;
end;

procedure TGB9100S.mskYMEnter(Sender: TObject);
begin
  mskYM.SelStart := 7;
end;

procedure TGB9100S.mskYMKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_Return then
    prPayList(1,0,0,mskYM,cbxList,nil,CDSet_List)
  else if key = vk_Up then
    spbt_YMUpClick(Sender)
  else if key = vk_Down then
    spbt_YMDownClick(Sender);
end;

procedure TGB9100S.spbt_YMDownClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(-1,mskYM,cbxList,nil,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB9100S.spbt_YMUpClick(Sender: TObject);
begin
  if ActiveControl.Name <> mskYM.Name then
    mskYM.SetFocus;
  prDateUpDn(1,mskYM,cbxList,nil,dblcbx_Pycd,dblcbx_Hospi_Cls);
end;

procedure TGB9100S.dblcbx_Hospi_ClsClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Hospi_Cls.KeyValue <> CDSet_List.FieldByName('HOSPI_CLS').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB9100S.dblcbx_Hospi_ClsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Hospi_Cls.KeyValue := '';
end;

procedure TGB9100S.dblcbx_PycdClick(Sender: TObject);
begin
  if CDSet_List.Active = True Then
    if dblcbx_Pycd.KeyValue <> CDSet_List.FieldByName('PY_CD').Value Then
       cbxList.ItemIndex := -1;
end;

procedure TGB9100S.dblcbx_PycdKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_delete then
    dblcbx_Pycd.KeyValue := '';
end;

end.

