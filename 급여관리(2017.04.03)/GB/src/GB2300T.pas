unit GB2300T;

interface

uses
   Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
   ComCtrls, Grids, DBGridEH, StdCtrls, Buttons, ExtCtrls, Mask, AxCtrls, SERPCOMM,
   OleCtrls, vcf1, Db, UltraGrid, DBCtrls, ADODB, BaseGrid, AdvGrid,
  RzPanel, RzRadGrp, AdvObj;

type
   TGB2300S = class(TForm)
      Panel1: TPanel;
      DS1: TDataSource;
      bbt_Cancel: TBitBtn;
      bbt_Save: TBitBtn;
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
      UpdateQuery: TADOQuery;
      stgd_Data: TAdvStringGrid;
      CheckBox1: TCheckBox;
      CheckBox2: TCheckBox;
    RzPanel3: TRzPanel;
    rg_File: TRzRadioGroup;
    RzPanel1: TRzPanel;
    rg_JobType: TRzRadioGroup;
    bbt_Exit: TBitBtn;
    Label1: TLabel;
    Label2: TLabel;
    Label10: TLabel;
    AQuery: TADOQuery;
    BQuery: TADOQuery;
    CQuery: TADOQuery;
    DQuery: TADOQuery;
    cbx_SENDGB: TCheckBox;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_SaveClick(Sender: TObject);
      procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
      procedure stgd_DataSelectCell(Sender: TObject; Col, Row: Integer;
         var CanSelect: Boolean);
      procedure ed_IdKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure ed_IdExit(Sender: TObject);
      procedure bbt_QueryClick(Sender: TObject);
      procedure FormShow(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbt_InsertClick(Sender: TObject);
      procedure ed_IdChange(Sender: TObject);
      procedure rg_File1Click(Sender: TObject);
      procedure bbt_DeleteClick(Sender: TObject);
      procedure FormKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure stgd_DataCanEditCell(Sender: TObject; ARow, ACol: Integer;
         var CanEdit: Boolean);
      procedure stgd_DataCheckBoxClick(Sender: TObject; ACol, ARow: Integer;
         State: Boolean);
      procedure stgd_DataCellValidate(Sender: TObject; ACol, ARow: Integer;
         var Value: string; var Valid: Boolean);
      procedure stgd_DataGetAlignment(Sender: TObject; ARow, ACol: Integer;
         var HAlign: TAlignment; var VAlign: TVAlignment);
      procedure stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
    procedure stgd_DataClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure dtp_PydtChange(Sender: TObject);
   private
      { Private declarations }
      gJobtype: string; {처리 직종을 위한 변수}
      procedure prQueryRet;
      procedure StrGrid_Setting;

      procedure Pay_Sum_Calc_Procedure;
      function Pay_N_Sum_Calc: Integer; //통상임금
      function Pay_P_Sum_Calc: Integer; //급여총액
      function Pay_D_Sum_Calc: Integer; //공제총액
      function Pay_D_GY_Calc: Integer; //고용보험항목합계
      function DCut_10(x: Integer): Integer;
   public
      { Public declarations }
   end;

var
   GB2300S: TGB2300S;

implementation
uses mUtils, comfunc, GBDMT, PCLASS2, GASPLHT, GB1112T;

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
   i, j: Integer;
begin
   stgd_Data.RowCount := 77;
   stgd_Data.Clear();

   stgd_Data.Cells[0, 0] := '';
   stgd_Data.Cells[1, 0] := '';
   stgd_Data.Cells[2, 0] := '급여항목';
   stgd_Data.Cells[3, 0] := '항목필드';
   stgd_Data.Cells[4, 0] := '변경전';
   stgd_Data.Cells[5, 0] := '가감금액';
   stgd_Data.Cells[6, 0] := '변경후';

   stgd_Data.Cells[2, 1] := '본봉100%';
   stgd_Data.Cells[8, 1] := '';
   stgd_Data.Cells[9, 1] := '';
   stgd_Data.Cells[3, 1] := 'PYMT_HUND';

   stgd_Data.Cells[2, 2] := '*본봉';
   stgd_Data.Cells[8, 2] := 'SN';
   stgd_Data.Cells[9, 2] := '';
   stgd_Data.Cells[3, 2] := 'PYMT_BON';
   stgd_Data.Cells[2, 3] := '*상여금';
   stgd_Data.Cells[8, 3] := 'S';
   stgd_Data.Cells[9, 3] := '';
   stgd_Data.Cells[3, 3] := 'BNS';
   stgd_Data.Cells[2, 4] := '특별상여금';
   stgd_Data.Cells[8, 4] := 'S';
   stgd_Data.Cells[9, 4] := '';
   stgd_Data.Cells[3, 4] := 'SPC_BNS';

   stgd_Data.Cells[2, 5] := '명절휴가비';
   stgd_Data.Cells[8, 5] := 'S';
   stgd_Data.Cells[9, 5] := '';
   stgd_Data.Cells[3, 5] := 'TVAC_BON';

   stgd_Data.Cells[2, 6] := '여름휴가비';
   stgd_Data.Cells[8, 6] := 'S';
   stgd_Data.Cells[9, 6] := '';
   stgd_Data.Cells[3, 6] := 'STVAC_BON';
   stgd_Data.Cells[2, 7] := '직책수당';
   stgd_Data.Cells[8, 7] := 'SN';
   stgd_Data.Cells[9, 7] := '';
   stgd_Data.Cells[3, 7] := 'DUTY_ALW';

   stgd_Data.Cells[2, 8] := '장애인진료수당';
   stgd_Data.Cells[8, 8] := 'SN';
   stgd_Data.Cells[9, 8] := 'A';
   stgd_Data.Cells[3, 8] := 'OTH5_ALW';

   stgd_Data.Cells[2, 9] := '상여수당';
   stgd_Data.Cells[8, 9] := 'SN';
   stgd_Data.Cells[9, 9] := 'A';
   stgd_Data.Cells[3, 9] := 'BNS_ALW';


   stgd_Data.Cells[2, 10] := '장애인의날행사수당';
   stgd_Data.Cells[8, 10] := 'S';
   stgd_Data.Cells[9, 10] := 'A';
   stgd_Data.Cells[3, 10] := 'SDAY_ALW';

   stgd_Data.Cells[2, 11] := '*가족수당';
   stgd_Data.Cells[8, 11] := 'SN';
   stgd_Data.Cells[9, 11] := '';
   stgd_Data.Cells[3, 11] := 'FAMLY_ALW';

   stgd_Data.Cells[2, 12] := '휴일근무수당';
   stgd_Data.Cells[8, 12] := 'S';
   stgd_Data.Cells[9, 12] := '';
   stgd_Data.Cells[3, 12] := 'HOLI_ALW';
   stgd_Data.Cells[2, 13] := '시간외수당';
   stgd_Data.Cells[8, 13] := 'S';
   stgd_Data.Cells[9, 13] := '';
   stgd_Data.Cells[3, 13] := 'OT_ALW';
   stgd_Data.Cells[2, 14] := '단시간시간급';
   stgd_Data.Cells[8, 14] := 'S';
   stgd_Data.Cells[9, 14] := '';
   stgd_Data.Cells[3, 14] := 'PTM_PTMPY';
   stgd_Data.Cells[2, 15] := '단시간ＯＴ수당';
   stgd_Data.Cells[8, 15] := 'S';
   stgd_Data.Cells[9, 15] := '';
   stgd_Data.Cells[3, 15] := 'PTM_OTPY';
   stgd_Data.Cells[2, 16] := '기타지급';
   stgd_Data.Cells[8, 16] := 'S';
   stgd_Data.Cells[9, 16] := '';
   stgd_Data.Cells[3, 16] := 'OTHER_PY2';
   stgd_Data.Cells[2, 17] := '*교통보조비';
   stgd_Data.Cells[8, 17] := 'S';
   stgd_Data.Cells[9, 17] := '';
   stgd_Data.Cells[3, 17] := 'TRAF_SPRT_M';
   stgd_Data.Cells[2, 18] := '중고학자금';
   stgd_Data.Cells[8, 18] := 'S';
   stgd_Data.Cells[9, 18] := 'A';
   stgd_Data.Cells[3, 18] := 'TEEN_FEE';
   stgd_Data.Cells[2, 19] := '대학학비보조';
   stgd_Data.Cells[8, 19] := 'S';
   stgd_Data.Cells[9, 19] := 'A';
   stgd_Data.Cells[3, 19] := 'UNIV_SPRT';

   stgd_Data.Cells[2, 20] := '선택적복지수당';
   stgd_Data.Cells[8, 20] := 'S';
   stgd_Data.Cells[9, 20] := '';
   stgd_Data.Cells[3, 20] := 'WFARE_ALW';
   stgd_Data.Cells[2, 21] := '연월차수당';
   stgd_Data.Cells[8, 21] := 'S';
   stgd_Data.Cells[9, 21] := '';
   stgd_Data.Cells[3, 21] := 'NOREST_ALW';
   stgd_Data.Cells[2, 22] := '통상임금';
   stgd_Data.Cells[8, 22] := 'NORMAL_SAL';
   stgd_Data.Cells[9, 22] := '';
   stgd_Data.Cells[3, 22] := 'NORMAL_SAL';
   stgd_Data.Cells[2, 23] := '급여총액';
   stgd_Data.Cells[8, 23] := 'PY_T_SUM';
   stgd_Data.Cells[9, 23] := '';
   stgd_Data.Cells[3, 23] := 'PY_T_SUM';

   stgd_Data.Cells[2, 24] := '*급여갑근세';
   stgd_Data.Cells[8, 24] := 'G';
   stgd_Data.Cells[9, 24] := '';
   stgd_Data.Cells[3, 24] := 'PY_GATAX_C';
   stgd_Data.Cells[2, 25] := '상여갑근세';
   stgd_Data.Cells[8, 25] := 'G';
   stgd_Data.Cells[9, 25] := '';
   stgd_Data.Cells[3, 25] := 'BNS_GATAX_C';
   stgd_Data.Cells[2, 26] := '*급여주민세';
   stgd_Data.Cells[8, 26] := 'G';
   stgd_Data.Cells[9, 26] := '';
   stgd_Data.Cells[3, 26] := 'PY_RES_TAX';
   stgd_Data.Cells[2, 27] := '상여주민세';
   stgd_Data.Cells[8, 27] := 'G';
   stgd_Data.Cells[9, 27] := '';
   stgd_Data.Cells[3, 27] := 'BNS_RES_TAX';

   stgd_Data.Cells[2, 28] := '건강보험료';
   stgd_Data.Cells[8, 28] := 'G';
   stgd_Data.Cells[9, 28] := '';
   stgd_Data.Cells[3, 28] := 'SPARE_2';
   stgd_Data.Cells[2, 29] := '장기요양보험';
   stgd_Data.Cells[8, 29] := 'G';
   stgd_Data.Cells[9, 29] := '';
   stgd_Data.Cells[3, 29] := 'SPARE_1';

   stgd_Data.Cells[2, 30] := '국민연금';
   stgd_Data.Cells[8, 30] := 'G';
   stgd_Data.Cells[9, 30] := '';
   stgd_Data.Cells[3, 30] := 'NPEN_MONY';
   stgd_Data.Cells[2, 31] := '*고용보험';
   stgd_Data.Cells[8, 31] := 'G';
   stgd_Data.Cells[9, 31] := '';
   stgd_Data.Cells[3, 31] := 'EMP_INS';

   stgd_Data.Cells[2, 32] := '채권가압류';
   stgd_Data.Cells[8, 32] := 'G';
   stgd_Data.Cells[9, 32] := '';
   stgd_Data.Cells[3, 32] := 'CREDIT_FS';
   stgd_Data.Cells[2, 33] := '기타공제1';
   stgd_Data.Cells[8, 33] := 'G';
   stgd_Data.Cells[9, 33] := '';
   stgd_Data.Cells[3, 33] := 'OTH_D_MN1';

   stgd_Data.Cells[2, 34] := '농어촌특별세';
   stgd_Data.Cells[8, 34] := 'G';
   stgd_Data.Cells[9, 34] := '';
   stgd_Data.Cells[3, 34] := 'RURAL_TAX';
   stgd_Data.Cells[2, 35] := '*비과세';
   stgd_Data.Cells[8, 35] := ''; //'G';
   stgd_Data.Cells[9, 35] := '';
   stgd_Data.Cells[3, 35] := 'EXEMPT';
   stgd_Data.Cells[2, 36] := '공제액계';
   stgd_Data.Cells[8, 36] := 'D_MONY_SUM';
   stgd_Data.Cells[9, 36] := '';
   stgd_Data.Cells[3, 36] := 'D_MONY_SUM';
   stgd_Data.Cells[2, 37] := '실수령액';
   stgd_Data.Cells[8, 37] := 'NETINCOM';
   stgd_Data.Cells[9, 37] := '';
   stgd_Data.Cells[3, 37] := 'NETINCOM';

   stgd_Data.Cells[2, 38] := '급여조정액';
   stgd_Data.Cells[8, 38] := 'S';
   stgd_Data.Cells[9, 38] := '';
   stgd_Data.Cells[3, 38] := 'OTHER_PY3';
   stgd_Data.Cells[2, 39] := '기타수당';
   stgd_Data.Cells[8, 39] := 'S';
   stgd_Data.Cells[9, 39] := '';
   stgd_Data.Cells[3, 39] := 'OTH3_ALW';
   stgd_Data.Cells[2, 40] := '성과급';
   stgd_Data.Cells[8, 40] := 'S';
   stgd_Data.Cells[9, 40] := 'A';
   stgd_Data.Cells[3, 40] := 'INCNTIV';

   stgd_Data.Cells[2, 41] := '급여세액공제';
   stgd_Data.Cells[8, 41] := '';
   stgd_Data.Cells[9, 41] := '';
   stgd_Data.Cells[3, 41] := 'PY_TAX_D';
   stgd_Data.Cells[2, 42] := '급여기금출연금';
   stgd_Data.Cells[8, 42] := '';//'G';
   stgd_Data.Cells[9, 42] := '';
   stgd_Data.Cells[3, 42] := 'PY_FUND_MN';
   stgd_Data.Cells[2, 43] := '갑근세징수액';
   stgd_Data.Cells[8, 43] := '';//'G';
   stgd_Data.Cells[9, 43] := '';
   stgd_Data.Cells[3, 43] := 'PY_GATAX';
   stgd_Data.Cells[2, 44] := '상여세액공제';
   stgd_Data.Cells[8, 44] := '';
   stgd_Data.Cells[9, 44] := '';
   stgd_Data.Cells[3, 44] := 'BNS_TAX_D';
   stgd_Data.Cells[2, 45] := '상여기금출연';
   stgd_Data.Cells[8, 45] := '';
   stgd_Data.Cells[9, 45] := '';
   stgd_Data.Cells[3, 45] := 'BNS_FUND_MN';
   stgd_Data.Cells[2, 46] := '상여갑근세징수';
   stgd_Data.Cells[8, 46] := '';//'G';
   stgd_Data.Cells[9, 46] := '';
   stgd_Data.Cells[3, 46] := 'BNS_GATAX';

   stgd_Data.Cells[2, 47] := '은행대출상환';
   stgd_Data.Cells[8, 47] := 'G';
   stgd_Data.Cells[9, 47] := '';
   stgd_Data.Cells[3, 47] := 'BNKLN_DED';
   stgd_Data.Cells[2, 48] := '기부금';
   stgd_Data.Cells[8, 48] := 'G';
   stgd_Data.Cells[9, 48] := '';
   stgd_Data.Cells[3, 48] := 'DONAT_MONY';
   stgd_Data.Cells[2, 49] := '산재보험(사용X)';
   stgd_Data.Cells[8, 49] := '';
   stgd_Data.Cells[9, 49] := '';
   stgd_Data.Cells[3, 49] := 'INDI_INS';

   stgd_Data.Cells[2, 50] := '보험정산';
   stgd_Data.Cells[8, 50] := 'G';
   stgd_Data.Cells[9, 50] := '';
   stgd_Data.Cells[3, 50] := 'CON_TRT_ALW';

   stgd_Data.Cells[2, 51] := '차감갑근세';
   stgd_Data.Cells[8, 51] := 'G';
   stgd_Data.Cells[9, 51] := '';
   stgd_Data.Cells[3, 51] := 'RETCOM_ALW';
   stgd_Data.Cells[2, 52] := '차감주민세';
   stgd_Data.Cells[8, 52] := 'G';
   stgd_Data.Cells[9, 52] := '';
   stgd_Data.Cells[3, 52] := 'RETCOM_D_MN';

   stgd_Data.Cells[2, 53] := '건강보험료(전체)';
   stgd_Data.Cells[8, 53] := '';
   stgd_Data.Cells[9, 53] := '';
   stgd_Data.Cells[3, 53] := 'CAREINS_MN';

   //2014.07.14 생휴추가-start
   stgd_Data.Cells[2, 54] := '생휴공제';
   stgd_Data.Cells[8, 54] := 'S';
   stgd_Data.Cells[9, 54] := '';
   stgd_Data.Cells[3, 54] := 'OTH_D_MN2';
   //2014.07.14 생휴추가-end
  //2015.01.27 비과세 표기 -start
   stgd_Data.Cells[2, 55] := '비과세(장치)';
   stgd_Data.Cells[8, 55] := '';
   stgd_Data.Cells[9, 55] := '';
   stgd_Data.Cells[3, 55] := 'EMP_CALC';
  //2015.01.27 비과세 표기 -end

   stgd_Data.Cells[2, 56] := '*가계지원비';
   stgd_Data.Cells[8, 56] := 'S';
   stgd_Data.Cells[9, 56] := '';
   stgd_Data.Cells[3, 56] := 'PTRAIN_MN';
   stgd_Data.Cells[2, 57] := '*대민업무지원비(조정급)';  //2016.01.13 괄호항목 표시 : 서울대학교치과병원 급여체계변경에 따른 수정
   stgd_Data.Cells[8, 57] := 'S';
   stgd_Data.Cells[9, 57] := '';
   stgd_Data.Cells[3, 57] := 'OTH1_ALW';
   stgd_Data.Cells[2, 58] := '*업무보조비';
   stgd_Data.Cells[8, 58] := 'S';
   stgd_Data.Cells[9, 58] := '';
   stgd_Data.Cells[3, 58] := 'PRMT_ALW';
   stgd_Data.Cells[2, 59] := '*장기근속수당';
   stgd_Data.Cells[8, 59] := 'SN';
   stgd_Data.Cells[9, 59] := '';
   stgd_Data.Cells[3, 59] := 'LTERM_ALW';
   stgd_Data.Cells[2, 60] := '가계보조수당';
   stgd_Data.Cells[8, 60] := 'SN';
   stgd_Data.Cells[9, 60] := '';
   stgd_Data.Cells[3, 60] := 'LVSPRT_ALW';
   stgd_Data.Cells[2, 61] := '기술수당';
   stgd_Data.Cells[8, 61] := 'SN';
   stgd_Data.Cells[9, 61] := '';
   stgd_Data.Cells[3, 61] := 'TECH_ALW';
   stgd_Data.Cells[2, 62] := '*별정수당(능력급)';          //2016.01.13 괄호항목 표시 : 서울대학교치과병원 급여체계변경에 따른 수정
   stgd_Data.Cells[8, 62] := 'SN';
   stgd_Data.Cells[9, 62] := '';
   stgd_Data.Cells[3, 62] := 'SPEC_ALW';
   stgd_Data.Cells[2, 63] := '위험수당';
   stgd_Data.Cells[8, 63] := 'SN';
   stgd_Data.Cells[9, 63] := '';
   stgd_Data.Cells[3, 63] := 'DNGR_ALW';
   stgd_Data.Cells[2, 64] := '*급식보조비';
   stgd_Data.Cells[8, 64] := 'SN';
   stgd_Data.Cells[9, 64] := '';
   stgd_Data.Cells[3, 64] := 'MEAL_SPRT_M';
   stgd_Data.Cells[2, 65] := '보건수당';
   stgd_Data.Cells[8, 65] := 'S';
   stgd_Data.Cells[9, 65] := '';
   stgd_Data.Cells[3, 65] := 'OTH2_ALW';
   stgd_Data.Cells[2, 66] := '*업무지원비(근속가산기본급)';   //2016.01.13 괄호항목 표시 : 서울대학교치과병원 급여체계변경에 따른 수정
   stgd_Data.Cells[8, 66] := 'S';
   stgd_Data.Cells[9, 66] := '';
   stgd_Data.Cells[3, 66] := 'SP_C_ALW';
   stgd_Data.Cells[2, 67] := '업무연구수당';
   stgd_Data.Cells[8, 67] := 'S';
   stgd_Data.Cells[9, 67] := '';
   stgd_Data.Cells[3, 67] := 'SP_P_ALW';
   stgd_Data.Cells[2, 68] := '별정수당(신규직원)';
   stgd_Data.Cells[8, 68] := 'SN';
   stgd_Data.Cells[9, 68] := '';
   stgd_Data.Cells[3, 68] := 'SP_E_ALW';
   stgd_Data.Cells[2, 69] := '보육수당';
   stgd_Data.Cells[8, 69] := 'S';
   stgd_Data.Cells[9, 69] := '';
   stgd_Data.Cells[3, 69] := 'HEALTH_ALW';
   stgd_Data.Cells[2, 70] := '*교원공제금';
   stgd_Data.Cells[8, 70] := 'G';
   stgd_Data.Cells[9, 70] := '';
   stgd_Data.Cells[3, 70] := 'TEACH_MN';
   stgd_Data.Cells[2, 71] := '*교원공제대출';
   stgd_Data.Cells[8, 71] := 'G';
   stgd_Data.Cells[9, 71] := '';
   stgd_Data.Cells[3, 71] := 'TEACH_LND';
   stgd_Data.Cells[2, 72] := '마을금고상환';
   stgd_Data.Cells[8, 72] := 'G';
   stgd_Data.Cells[9, 72] := '';
   stgd_Data.Cells[3, 72] := 'VILBNK_RPY';
   stgd_Data.Cells[2, 73] := '*노조회비';
   stgd_Data.Cells[8, 73] := 'G';
   stgd_Data.Cells[9, 73] := '';
   stgd_Data.Cells[3, 73] := 'UNFEE_DED';
   stgd_Data.Cells[2, 74] := '주차요금';
   stgd_Data.Cells[8, 74] := 'G';
   stgd_Data.Cells[9, 74] := '';
   stgd_Data.Cells[3, 74] := 'PARKI_DED';
   stgd_Data.Cells[2, 75] := '함춘회비';
   stgd_Data.Cells[8, 75] := 'G';
   stgd_Data.Cells[9, 75] := '';
   stgd_Data.Cells[3, 75] := 'HAMSU_DED';
   stgd_Data.Cells[2, 76] := '발전후원회';
   stgd_Data.Cells[8, 76] := 'G';
   stgd_Data.Cells[9, 76] := '';
   stgd_Data.Cells[3, 76] := 'LFUND_DED';



   for i := 1 to stgd_Data.RowCount - 1 do
   begin
      stgd_Data.AddCheckBox(1, i, True, True);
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

procedure TGB2300S.FormShow(Sender: TObject);
begin
   if GBDMS.CDSet_Py_Kind.Active = False then
      GBDMS.CDSet_Py_Kind.Active := True;
   if GBDMS.CDSet101.Active = False then
      GBDMS.CDSet101.Active := True;
   StrGrid_Setting;
end;

procedure TGB2300S.FormCloseQuery(Sender: TObject; var CanClose: Boolean);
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
 nCol, ARow: Integer;
 sDate, Update_Value: string;
 i_NTMP2: Double;
 Update_Count: Integer;
 i_jobtype1_cd, v_SEND_GB: string;
begin
     Update_Count := 0;
     sDate := DateToStr2(dtp_Pydt.Date);

     if cbx_SENDGB.Checked = true then
        v_SEND_GB  := 'Y'
     else
        v_SEND_GB  := 'N';


     for ARow := 1 to stgd_Data.RowCount - 1 do begin
         if stgd_Data.Cells[7, ARow] = 'Y' then
         begin
              Update_Count := ARow;
//              showmessage('변경 시 업데이트 되는 항목 : '+stgd_Data.Cells[2, ARow]+', '+stgd_Data.Cells[3, ARow]);
         end;
     end;

     i_jobtype1_cd := JobType1_3_NCheck(rg_JobType.ItemIndex);

     if Update_Count <> 0 then begin

        with UpdateQuery do begin
             //----------------------------------------
             //월별 DATA
             //----------------------------------------
             if rg_File.ItemIndex = 0 then begin
                Sql.Clear;
                Sql.Add('UPDATE GBMOSALT SET ');
                //2014.03.31 파견자 서울대급여구분 추가 -start
                 Sql.Add(' SEND_GB = ' + '''' + v_SEND_GB + ''' ,');
                //2014.03.31 파견자 서울대급여구분 추가 -end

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

                Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
                Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
                Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(i_jobtype1_cd) + '''   ');
                Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
             end

             //----------------------------------------
             //소급 DATA, 누적 DATA
             //----------------------------------------
             else if rg_File.ItemIndex = 1 then begin
                  Sql.Clear;
                  Sql.Add('UPDATE GBSASOCT SET ');
                //2014.03.31 파견자 서울대급여구분 추가 -start
                Sql.Add(' SEND_GB = ' + '''' + v_SEND_GB + ''' ,');
                //2014.03.31 파견자 서울대급여구분 추가 -end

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

                  Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
                  Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
                  Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
                  Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(i_jobtype1_cd) + '''   ');
                  Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
             end;
SQL.SaveToFile('c:/bbt_SaveClick.TXT');
             memo1.Text := Sql.Text;

             ExecSql;
             ShowMessage('변경되어 저장되었습니다 !');
        end;
     end;

//2014.03.31 서울대 파견구분값만 변경가능하도록 -start
  IF Update_Count = 0 THEN
   BEGIN
    AQuery := TADOQuery.Create(Application);
    AQuery.Connection := GBDMS.ADOConnection1;

      with AQuery  do begin
         Close;
         sql.Clear;
         sql.Add('UPDATE GBMOSALT SET  SEND_GB = ' + '''' + v_SEND_GB + '''                ');
         Sql.Add('   WHERE PY_DT      = ' + '''' + Trim(sDate) + '''                        ');
         Sql.Add('     AND PY_CD       = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''        ');
         Sql.Add('     AND HOSPI_CLS   = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
         Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(i_jobtype1_cd) + '''               ');
         Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID)              ');
         ExecSql;
         ShowMessage('변경되어 저장되었습니다 !');
      end;
    END;
//2014.03.31 서울대 파견구분값만 변경가능하도록 -end

end;

procedure TGB2300S.stgd_DataSelectCell(Sender: TObject; Col, Row: Integer;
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

procedure TGB2300S.ed_IdKeyDown(Sender: TObject; var Key: Word;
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

{
  if (key = vk_Return)  then
      bbt_QueryClick(Sender);
 }
end;

procedure TGB2300S.ed_IdExit(Sender: TObject);
begin
{   if (Length(Trim(ed_Id.Text)) > 0) and
      (Length(Trim(ed_Id.Text)) < 7) then
   begin
      MessageDlg('개인번호 5자리를 정확히 입력하십시요', mtWarning, [mbOK], 0);
      ed_Id.Clear;
      ed_Id.SetFocus;
   end;
   }
end;

procedure TGB2300S.bbt_QueryClick(Sender: TObject);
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

procedure TGB2300S.prQueryRet;
var
   i, n_Row: Integer;
   sDate: string;
   s_Year: string;
begin

   cbx_SENDGB.Checked := False ;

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
            Memo1.Text := '';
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
            Sql.Add('             EDIT_ID , isnull(SEND_GB,''N'') SEND_GB    FROM GBMOSALT             ');
            Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''                                     ');
            Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''                      ');
            Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''             ');
            Sql.Add('     AND JOBTYPE1_CD = ' + '''' + JobType1_3_NCheck(rg_JobType.ItemIndex) + '''   ');
            Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID)                      ');
            memo1.Text := Sql.text;
            Open;
         finally
            GASPLHS.Hide;
            GASPLHS.Free;
         end;
      end;
   end ;

      if Trim(Trim(CDSet1.FieldByName('SEND_GB').AsString)) <> 'Y' then
        cbx_SENDGB.Checked := False
      else if Trim(Trim(CDSet1.FieldByName('SEND_GB').AsString)) = 'Y' then
        cbx_SENDGB.Checked := True ;

{   else if rg_File.ItemIndex = 1 then
   begin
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
               Sql.Add('           ISNULL(' + Trim(stgd_Data.Cells[3, i]) + ',0) ' + Trim(stgd_Data.Cells[3, i]) + ',')
            end;
            Sql.Add('             EDIT_ID     FROM GBSASOCT              ');
            Sql.Add('   WHERE PY_DT = ' + '''' + Trim(sDate) + '''             ');
            Sql.Add('     AND PY_CD = ' + '''' + Trim(dblcbx_Pycd.KeyValue) + '''  ');
            Sql.Add('     AND HOSPI_CLS = ' + '''' + Trim(dblcbx_Hospi_Cls.KeyValue) + '''   ');
//            Sql.Add('     AND JOBTYPE1_CD = ' + '''' + Trim(IntToStr(rg_JobType.ItemIndex + 1)) + '''   ');
            Sql.Add('     AND JOBTYPE1_CD = ' + '''' + JobType1_3_NCheck(rg_JobType.ItemIndex) + '''   ');
            Sql.Add('     AND ID = ISNULL(' + '''' + Trim(ed_ID.Text) + ''' , ID) ');
            memo1.Text := Sql.text;
            Open;
         finally
            GASPLHS.Hide;
            GASPLHS.Free;
         end;
      end;
   end
   else
   begin
      s_Year := copy(sDate, 1, 4);
      with CDSet1 do
      begin
         try
            Memo1.Text := '';
            GASPLHS := TGASPLHS.create(Application);
            GASPLHS.Lbl_Message.Caption := '자료 조회중입니다...';
            GASPLHS.Show;
            GASPLHS.Refresh;
            Sql.Clear;
            Sql.Add('  SELECT A.PY_YR,A.ID,B.NM ');
            for i := 1 to stgd_Data.RowCount - 1 do
            begin
               if Trim(stgd_Data.Cells[3, i]) <> 'NPEN_DCSN' then
                  Sql.Add(' , ISNULL(A.' + Trim(stgd_Data.Cells[3, i]) + ',0) ' + Trim(stgd_Data.Cells[3, i]) + '')
               else
                  Sql.Add(' , ISNULL(B.' + Trim(stgd_Data.Cells[3, i]) + ',0) ' + Trim(stgd_Data.Cells[3, i]) + '');
            end;
            Sql.Add('   FROM GBYSALTT A, GBSALBCT B                                        ');
            Sql.Add('   WHERE A.PY_YR   = ' + '''' + s_Year + '''   ');
            Sql.Add('     AND A.ID = ISNULL(' + '''' + Trim(ed_id.Text) + ''', A.ID )      ');
            Sql.Add('     AND B.ID = A.ID                                                  ');
            Memo1.text := Sql.Text;
            Open;
         finally
            GASPLHS.Hide;
            GASPLHS.Free;
         end;
      end;
   end;
}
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

procedure TGB2300S.bbt_InsertClick(Sender: TObject);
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
//#+----------------------------------------------------------------------------+
//#|      RPC Name        : gba_ins_GBMOSALT2300                                |
//#|      Description     : 월별급여테이블에 1RECORD DATA를 추가한다.           |
//#|      Relational Table: GBMOSALT                                            |
//#+----------------------------------------------------------------------------+
   rc := GBMOSALT2300_I1(Trim(ed_Id.Text),
                           DateToStr2(dtp_Pydt.Date),
                           dblcbx_Pycd.KeyValue,
                           rg_File.ItemIndex,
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
   lb_py_bef.Caption := '';
   lb_py_aft.Caption := '';
   lb_d_bef.Caption := '';
   lb_d_aft.Caption := '';
   lb_net_bef.Caption := '';
   lb_net_aft.Caption := '';

end;

procedure TGB2300S.rg_File1Click(Sender: TObject);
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
   s_Id: string;
   s_Pydt: string;
   rc: longint;
   oerrmsg: string;
   ipay_dt, ipay_cd, iid_calc: string;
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
         Query1 := TADOQuery.Create(Application);
         Query1.Connection := GBDMS.ADOConnection1;
         try
            with Query1 do
            begin
               if rg_File.ItemIndex = 0 then
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBMOSALT ');
                  Sql.Add(' WHERE   PY_DT	= ' + '''' + DateToStr2(dtp_Pydt.Date) + '''  ');
                  Sql.Add('   AND   PY_CD	= ' + '''' + dblcbx_Pycd.KeyValue + ''' ');
                  Sql.Add('   AND   HOSPI_CLS = ''1''  ');
                  Sql.Add('   AND   JOBTYPE1_CD = ' + '''' + gJobtype + '''   ');
                  Sql.Add('   AND   ID   =  ISNULL( ' + '''' + Trim(ed_Id.Text) + ''', ID )   ');
                  Sql.Add('   AND   ISNULL(RTRIM(END_CLS),''N'')  !=  ''Y'' ');
               end
               else if rg_file.ItemIndex = 1 then
               begin
                  Sql.Clear;
                  Sql.Add(' DELETE FROM GBSASOCT ');
                  Sql.Add(' WHERE   PY_DT	= ' + '''' + DateToStr2(dtp_Pydt.Date) + '''  ');
                  Sql.Add('   AND   PY_CD	= ' + '''' + dblcbx_Pycd.KeyValue + ''' ');
                  Sql.Add('   AND   HOSPI_CLS = ''1''  ');
                  Sql.Add('   AND   JOBTYPE1_CD = ' + '''' + gJobtype + '''   ');
                  Sql.Add('   AND   ID   =  ISNULL( ' + '''' + Trim(ed_Id.Text) + ''', ID )   ');
                  Sql.Add('   AND   ISNULL(RTRIM(END_CLS),''N'')  !=  ''Y'' ');
               end;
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
         Query1.Close;
         Query1.Free;
      end;
   end;
   { 작업 후 확인하기 위해 }
 //   bbt_QueryClick(Sender);
 lb_py_bef.Caption  := '';
 lb_py_aft.Caption  := '';
 lb_d_bef.Caption   := '';
 lb_d_aft.Caption   := '';
 lb_net_bef.Caption := '';
 lb_net_aft.Caption := '';

 StrGrid_Setting;
end;

procedure TGB2300S.FormKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if (Key = VK_F12) then
   begin
      if Memo1.Visible = True then
         Memo1.Visible := False
      else
         Memo1.Visible := True;
   end;
end;

procedure TGB2300S.stgd_DataCanEditCell(Sender: TObject; ARow,
   ACol: Integer; var CanEdit: Boolean);
begin
   CanEdit := False;
    //2013.04.08 건강보험료 전체 금액은 클릭할수 없도록 -start
    //세금성중에 쓰지않는 항목들 선택할수 없도록
    IF (ARow in [53,34,35,36,37,41,42,43,44,45,46]) and (ARow = ARow)  then
    BEGIN
    CanEdit := False;
    END
    //2013.04.08 건강보험료 전체 금액은 클릭할수 없도록 -end
    ELSE
     BEGIN
      if (ARow > 0) and ((ACol = 1) or (ACol = 5)) then
      CanEdit := True;
     END;
end;

procedure TGB2300S.stgd_DataCheckBoxClick(Sender: TObject; ACol,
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

procedure TGB2300S.stgd_DataCellValidate(Sender: TObject; ACol,
   ARow: Integer; var Value: string; var Valid: Boolean);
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

//급여 총액 재계산
{
function TGB2300S.Pay_P_Sum_Calc: Integer;
var
   ACol, ARow: Integer;
   iResult, i_NTMP1, i_NTMP3,total : Integer;
begin
   iResult := 0;
   i_NTMP1 := 0;
   i_NTMP3 := 0;
  total   := 0;

   //1.서울대직원들 때문에 서울대에만 있는 금액을 갖고있는 값을 갖고온다.-start
      BQuery := TADOQuery.Create(Application);
      BQuery.Connection := GBDMS.ADOConnection1;

        With BQuery Do Begin
             Close;
             SQL.Clear;
             Sql.Add('SELECT                                           ');
             Sql.ADD(' (  isnull(A.PTRAIN_MN,0)   /* 가계지원비  */    ');
             Sql.ADD('  + isnull(A.ATT_ALW  ,0)   /* 정근수당    */    ');
             Sql.ADD('  + isnull(A.OTH1_ALW ,0)   /* 대민지원비  */    ');
             Sql.ADD('  + isnull(A.PRMT_ALW ,0)   /* 업무보조비  */    ');
             Sql.ADD('  + isnull(A.LTERM_ALW,0)   /* 장기근속수당*/    ');
             Sql.ADD('  + isnull(A.LVSPRT_ALW,0)  /* 가계보조수당*/    ');
             Sql.ADD('  + isnull(A.TECH_ALW  ,0)  /* 기술수당    */    ');
             Sql.ADD('  + isnull(A.SPEC_ALW,0)                         ');
             Sql.ADD('  + isnull(A.SP_E_ALW,0)    /* 별정수당    */    ');
             Sql.ADD('  + isnull(A.DNGR_ALW ,0)   /* 위험수당    */    ');
             Sql.ADD('  + isnull(A.MNTR_ALW ,0)   /* 출납수당    */    ');
             Sql.ADD('  + isnull(A.MEAL_SPRT_M,0) /* 급식보조비  */    ');
             Sql.ADD('  + isnull(A.SEC_ALW   ,0)  /* 비서수당    */    ');
             Sql.ADD('  + isnull(A.DWOO_ALW  ,0)  /* 대우수당    */    ');
             Sql.ADD('  + isnull(A.AUDT_ALW  ,0)  /* 감사수당    */    ');
             Sql.ADD('  + isnull(A.NGT_ALW   ,0)  /* 야간근무수당  */  ');
             Sql.ADD('  + isnull(A.NNGT_ALW   ,0) /* 통상야근수당  */  ');
             Sql.ADD('  + isnull(A.COO_TRT_ALW,0) /* 야간가산금    */  ');
             Sql.ADD('  + isnull(A.TVAC_WKALW ,0) /* 명절근무수당  */  ');
             Sql.ADD('  + isnull(A.ONWTCH_MN  ,0) /* 당직비      */    ');
             Sql.ADD('  + isnull(A.OTHER_PY1  ,0) /* 감정수당    */    ');
             Sql.ADD('  + isnull(A.INCNTIV    ,0) /* 기말수당    */    ');
             Sql.ADD('  + isnull(A.TRT_ALW    ,0) /* 진료수당    */    ');
             Sql.ADD('  + isnull(A.PRTRT_ALW  ,0) /* 선택진료수당    */');
             Sql.ADD('  + isnull(A.PROF_RSRCH ,0) /* 선택진료연구수당*/');
             Sql.ADD('  + isnull(A.RSRCH_ALW  ,0) /* 연구보조비      */');
             Sql.ADD('  + isnull(A.LDR_ALW    ,0) /* 국고연구보조비  */');
             Sql.ADD('  + isnull(A.TEXT_RSRCH ,0) /* 교자비        */  ');
             Sql.ADD('  + isnull(A.PROF_DENBN ,0) /* 교수성과급    */  ');
             Sql.ADD('  + isnull(A.NT_TEACH_S ,0) /* 봉급조정      */  ');
             Sql.ADD('  + isnull(A.OTH_DR     ,0) /* 차액보전      */  ');
             Sql.ADD('  + isnull(A.FX_EDU_S   ,0) /* 진료관련연구비*/  ');
             Sql.ADD('  + isnull(A.OTH2_ALW   ,0) /* 보건수당      */  ');
             Sql.ADD('  + isnull(A.OTH_D_MN2  ,0) /* 생휴공제      */  ');
             Sql.ADD('  + isnull(A.BOOK_MAGA,0)   /* 기타지급     */   ');
             Sql.ADD('  + isnull(A.NPEN_DCSN  ,0) /* 연차수당     */   ');
             Sql.ADD('  + isnull(A.UNFEE_MN   ,0) /* 토요진료수당 */   ');
             Sql.ADD('  + isnull(A.SP_P_ALW   ,0) /* 업무연구수당 */   ');
             Sql.ADD('  + isnull(A.SP_C_ALW   ,0) /* 업무지원비   */   ');
             Sql.ADD('  + isnull(A.HEALTH_ALW ,0) /* 보육수당     */   ');
             Sql.ADD('  + isnull(A.JD_ALW     ,0) /* 전담수당*/        ');
             Sql.ADD('  ) total                                        ');
             Sql.ADD('FROM  jmis.dbo.GBMOSALT A                        ');
             Sql.ADD('WHERE A.ID    = ''' + Trim(ed_Id.TEXT) + '''                 ');
             Sql.ADD('AND   A.PY_DT =''' + Trim(DateToStr2(dtp_Pydt.Date)) + '''   ');

             Open;
             first;

             If (BQuery.RecordCount > 0) then
                begin
                total :=BQuery.FieldByName('total').AsInteger ;
                end
             Else
                begin
                total :=0;
                end;
          End;
          BQuery.Close;
          BQuery.Free;
   //1.서울대직원들 때문에 서울대에만 있는 금액을 갖고있는 값을 갖고온다.-end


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

   Result := iResult +total ;
end;
}
//공제 총액 재계산

function TGB2300S.Pay_P_Sum_Calc: Integer;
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
            if (ARow <> 54) then ///생휴공제는 마이너스 처리
               iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0)
            else
               iResult := iResult - StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0);
         end
         else
         begin
            if (ARow <> 54) then ///생휴공제는 마이너스 처리
               iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0)
            else
               iResult := iResult - StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0);
         end;
      end;
   end;
   Result := iResult;
end;

                                                                      
function TGB2300S.Pay_D_Sum_Calc: Integer;
var
   ACol, ARow: Integer;
   iResult, i_NTMP1, i_NTMP3: Integer;
begin
   iResult := 0;
   i_NTMP1 := 0;
   i_NTMP3 := 0;
   for ARow := 1 to stgd_Data.RowCount - 1 do
   begin
      if (Trim(stgd_Data.Cells[8, ARow]) = 'G') then
      begin
         if Trim(stgd_Data.Cells[7, ARow]) = 'Y' then
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0);
         end
         else
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0);
         end;
      end;
   end;
   Result := iResult;
end;

{
function TGB2300S.Pay_D_Sum_Calc: Integer;
var
   ACol, ARow: Integer;
   iResult, i_NTMP1, i_NTMP3,D_MONY_SUM: Integer;
begin
   iResult := 0;
   i_NTMP1 := 0;
   i_NTMP3 := 0;

   D_MONY_SUM := 0;
   //1.서울대직원들 때문에 서울대에만 있는 금액을 갖고있는 값을 갖고온다.-start
      BQuery := TADOQuery.Create(Application);
      BQuery.Connection := GBDMS.ADOConnection1;

        With BQuery Do Begin
             Close;
             SQL.Clear;
             Sql.Add('SELECT (                                             ');
             Sql.ADD('    isnull(A.TEACH_MN,0)   +isnull(A.TEACH_LND,0)  + ');
             Sql.ADD('    isnull(A.VILBNK_RPY,0) +isnull(A.UNFEE_DED,0)  + ');
             Sql.ADD('    isnull(A.PARKI_DED,0)  +isnull(A.DEPOSIT,0)    + ');
             Sql.ADD('    isnull( A.OTH_INLAB,0) +isnull(A.OTH_TENNIS,0) + ');
             Sql.ADD('     isnull(A.LFUND_DED,0) +isnull(A.HAMSU_DED,0)    ');
             Sql.ADD('     )  D_MONY_SUM             ');
             Sql.ADD('FROM  jmis.dbo.GBMOSALT A                              ');
             Sql.ADD('WHERE A.ID    = ''' + Trim(ed_Id.TEXT) + '''                 ');
             Sql.ADD('AND   A.PY_DT =''' + Trim(DateToStr2(dtp_Pydt.Date)) + '''   ');

             Open;
             first;

             If (BQuery.RecordCount > 0) then
                begin
                D_MONY_SUM :=BQuery.FieldByName('D_MONY_SUM').AsInteger ;
                end
             Else
                begin
                D_MONY_SUM :=0;
                end;
          End;
          BQuery.Close;
          BQuery.Free;
   //1.서울대직원들 때문에 서울대에만 있는 금액을 갖고있는 값을 갖고온다.-end




   for ARow := 1 to stgd_Data.RowCount - 1 do
   begin
      if (Trim(stgd_Data.Cells[8, ARow]) = 'G') then
      begin
         if Trim(stgd_Data.Cells[7, ARow]) = 'Y' then
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0);
         end
         else
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0);
         end;
      end;
   end;
   Result := iResult +D_MONY_SUM;
end;
}
//고용보험항목합  재계산

function TGB2300S.Pay_D_GY_Calc: Integer;
var
   ACol, ARow: Integer;
   iResult, i_NTMP1, i_NTMP3: Integer;
begin
   iResult := 0;
   i_NTMP1 := 0;
   i_NTMP3 := 0;
   for ARow := 1 to stgd_Data.RowCount - 1 do
   begin
      if (Trim(stgd_Data.Cells[9, ARow]) = 'A') then
      begin
         if Trim(stgd_Data.Cells[7, ARow]) = 'Y' then
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0);
         end
         else
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0);
         end;
      end;
   end;
   Result := iResult;
end;

function TGB2300S.Pay_N_Sum_Calc: Integer;
var
   ACol, ARow: Integer;
   iResult, i_NTMP1, i_NTMP3: Integer;
begin
   iResult := 0;
   i_NTMP1 := 0;
   i_NTMP3 := 0;
   for ARow := 1 to stgd_Data.RowCount - 1 do
   begin
      if ((Trim(stgd_Data.Cells[8, ARow]) = 'N') or (Trim(stgd_Data.Cells[8, ARow]) = 'SN')) then
      begin
         if Trim(stgd_Data.Cells[7, ARow]) = 'Y' then
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0);
         end
         else
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0);
         end;
      end;
   end;
   Result := iResult;
end;

//통상임금 총액 재계산
{
function TGB2300S.Pay_N_Sum_Calc: Integer;
var
   ACol, ARow: Integer;
   iResult, i_NTMP1, i_NTMP3,nor_amt: Integer;
begin
   iResult := 0;
   i_NTMP1 := 0;
   i_NTMP3 := 0;
   nor_amt := 0;
   //1.서울대직원들 때문에 서울대에만 있는 금액을 갖고있는 값을 갖고온다.-start
      BQuery := TADOQuery.Create(Application);
      BQuery.Connection := GBDMS.ADOConnection1;

        With BQuery Do Begin
             Close;
             SQL.Clear;
             Sql.Add('SELECT (                                              ');
             Sql.ADD('       DNGR_ALW      + /* 위험수당         */         ');
             Sql.ADD('       TRT_ALW       + /* 진료수당         */         ');
             Sql.ADD('       LTERM_ALW     + /* 장기근속수당     */         ');
             Sql.ADD('       TECH_ALW      + /* 기술수당         */         ');
             Sql.ADD('       PRTRT_ALW     + /* 선택진료수당     */         ');
             Sql.ADD('       LVSPRT_ALW    + /* 가계보조수당     */         ');
             Sql.ADD('       SPEC_ALW      + /* 별정수당(3급이상)*/         ');
             Sql.ADD('       SP_E_ALW      + /* 별정수당(신규직원) */       ');
             Sql.ADD('       SEC_ALW       + /* 비서수당         */         ');
             Sql.ADD('       AUDT_ALW      + /* 감사수당         */         ');
             Sql.ADD('       MNTR_ALW      + /* 출납수당         */         ');
             Sql.ADD('       JD_ALW          /* 전담수당         */         ');
             Sql.ADD('  ) nor_amt                                            ');
             Sql.ADD('FROM  jmis.dbo.GBMOSALT A                              ');
             Sql.ADD('WHERE A.ID    = ''' + Trim(ed_Id.TEXT) + '''                 ');
             Sql.ADD('AND   A.PY_DT =''' + Trim(DateToStr2(dtp_Pydt.Date)) + '''   ');

             Open;
             first;

             If (BQuery.RecordCount > 0) then
                begin
                nor_amt :=BQuery.FieldByName('nor_amt').AsInteger ;
                end
             Else
                begin
                nor_amt :=0;
                end;
          End;
          BQuery.Close;
          BQuery.Free;
   //1.서울대직원들 때문에 서울대에만 있는 금액을 갖고있는 값을 갖고온다.-end

   for ARow := 1 to stgd_Data.RowCount - 1 do
   begin
      if ((Trim(stgd_Data.Cells[8, ARow]) = 'N') or (Trim(stgd_Data.Cells[8, ARow]) = 'SN')) then
      begin
         if Trim(stgd_Data.Cells[7, ARow]) = 'Y' then
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[6, ARow])), 0);
         end
         else
         begin
            iResult := iResult + StrToIntDef(DeleteComma(Trim(stgd_Data.Cells[4, ARow])), 0);
         end;
      end;
   end;

   Result := iResult+ nor_amt;
end;
}
procedure TGB2300S.Pay_Sum_Calc_Procedure;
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
   i_NTMP2 := Pay_N_Sum_Calc; //통상임금
   i_NTMP3 := Pay_D_GY_Calc; //고용보험항목합계

   /// 고용보험 변경 유무 확인 -- 급여총액 - 고용보험항목합계 * 0.0045
   if CheckBox1.Checked = True then
   begin
       if copy(DateToStr2(dtp_Pydt.Date),1,6) < '201307' then
        stgd_Data.Cells[6, 28] := FormatFloat('###,##0', DCut_10(Trunc((i_NTMP1 - i_NTMP3) * fn_get_Tax_V_Rate('04','0') * 0.01)))  // 55-> 27
       else
        stgd_Data.Cells[6, 28] := FormatFloat('###,##0', DCut_10(Trunc((i_NTMP1 - i_NTMP3) * 0.0065)));


      stgd_Data.Cells[7, 28] := 'Y';
      stgd_Data.SetCheckBoxState(1, 28, True);
   end;



//2013.04.08 건보료전체금액 =건보료+장기요양급여  -start
 i_CAREINS_MN   :=0;
 i_CAREINS_MN1  :=0;
 i_CAREINS_MN2  :=0;

 //건보료
 if StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[4, 28])), 0)  +StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[5, 28])), 0)  <> 0 then
    i_CAREINS_MN1 := StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[4, 28])), 0)  +StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[5, 28])), 0)
 else
    i_CAREINS_MN1 := 0 ;

    stgd_Data.Cells[6, 28]  :=FormatFloat('###,##0',i_CAREINS_MN1  );//

 //장기요양급여
 if StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[4, 29])), 0)  +StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[5, 29])), 0)  <> 0 then
    i_CAREINS_MN2 := StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[4, 29])), 0)  +StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[5, 29])), 0)
 else
    i_CAREINS_MN2 := 0 ;

    stgd_Data.Cells[6, 29]  :=FormatFloat('###,##0',i_CAREINS_MN2  );//

 //건보료 전체
   i_CAREINS_MN := i_CAREINS_MN1 +i_CAREINS_MN2 ;
   stgd_Data.Cells[6, 53]  :=FormatFloat('###,##0',i_CAREINS_MN  );//

   if Trim(stgd_Data.Cells[4, 53]) <> Trim(stgd_Data.Cells[6, 53]) then
   begin
      stgd_Data.Cells[7, 53] := 'Y';
      stgd_Data.SetCheckBoxState(1, 53, True);
   end;
//2013.04.08 건보료전체금액 =건보료+장기요양급여  -end


   i_NTMP4 := Pay_D_Sum_Calc; //공제총액

   stgd_Data.Cells[6, 36] := FormatFloat('###,##0', i_NTMP4); //'공제액계';  69 -> 35
   stgd_Data.Cells[6, 23] := FormatFloat('###,##0', i_NTMP1); // '급여총액'; 48 -> 22
   stgd_Data.Cells[6, 37] := FormatFloat('###,##0', i_NTMP1 - i_NTMP4); // '실수령액'; 70-> 36
   stgd_Data.Cells[6, 22] := FormatFloat('###,##0', i_NTMP2); //''통상임금'; // 47->21

   lb_d_aft.Caption   := stgd_Data.Cells[6, 36]; //'공제액계';      69->33
   lb_py_aft.Caption  := stgd_Data.Cells[6, 23]; // '급여총액';     48->22
   lb_net_aft.Caption := stgd_Data.Cells[6, 37]; // '급여총액';     70-> 36

   if Trim(stgd_Data.Cells[4, 36]) <> Trim(stgd_Data.Cells[6, 36]) then    //69 -> 35 //공제액계
   begin
      stgd_Data.Cells[7, 36] := 'Y';                                    //69 -> 35
      stgd_Data.SetCheckBoxState(1, 36, True);                          //69 -> 35
   end;
   if Trim(stgd_Data.Cells[4, 23]) <> Trim(stgd_Data.Cells[6, 23]) then    // 48-> 22
   begin
      stgd_Data.Cells[7, 23] := 'Y';                                       // 금여총액
      stgd_Data.SetCheckBoxState(1, 23, True);
   end;
   if Trim(stgd_Data.Cells[4, 37]) <> Trim(stgd_Data.Cells[6, 37]) then    // 70-> 36 // 실수령액
   begin
      stgd_Data.Cells[7, 37] := 'Y';
      stgd_Data.SetCheckBoxState(1, 37, True);
   end;
   if Trim(stgd_Data.Cells[4, 22]) <> Trim(stgd_Data.Cells[6, 22]) then    // 47-> 21 // 통상임금
   begin
      stgd_Data.Cells[7, 22] := 'Y';
      stgd_Data.SetCheckBoxState(1, 22, True);
   end;

 //2015.01.27 비과세 추가
 //2015.01.26 기본급이 100만원이상이면 식대가 있다고 가정하여 비과세를 발생시킨다.-start
 IF (copy(DateToStr2(dtp_Pydt.Date),7,2)='25') THEN
 BEGIN
//  if ( StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[6, 2])), 0) >= 1000000)  then
//2015.12.18 본봉은 안바뀌니까~
  if ( StrToFloatDef(DeleteComma(Trim(stgd_Data.Cells[4, 2])), 0) >= 1000000)  then
     i_EXEMPT :=100000
  else
     i_EXEMPT :=0;

//showmessage('stgd_Data.Cells[6, 1] : '+stgd_Data.Cells[6, 1]);
//showmessage('stgd_Data.Cells[6, 2] : '+stgd_Data.Cells[6, 2]);

   stgd_Data.Cells[7, 35] := 'Y';
   stgd_Data.SetCheckBoxState(1, 35, True);

   stgd_Data.Cells[7, 55] := 'Y';
   stgd_Data.SetCheckBoxState(1, 55, True);

  stgd_Data.Cells[6, 35] :=  FormatFloat('###,##0', i_EXEMPT);  //EXEMPT
  stgd_Data.Cells[6, 55] :=  FormatFloat('###,##0', i_EXEMPT);  //EMP_CALC
  END;
 //2015.01.26 기본급이 100만원이상이면 식대가 있다고 가정하여 비과세를 발생시킨다.-end

{
   if Trim(stgd_Data.Cells[4, 37]) <> Trim(stgd_Data.Cells[6, 37]) then    // 봉급조정수당
   begin                                                                   // 71->37
      stgd_Data.Cells[7, 37] := 'Y';
      stgd_Data.SetCheckBoxState(1, 37, True);
   end;
}
end;

procedure TGB2300S.stgd_DataGetAlignment(Sender: TObject; ARow,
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

function TGB2300S.DCut_10(x: Integer): Integer;
begin
   Result := x - (x mod 10);
end;

procedure TGB2300S.stgd_DataDrawCell(Sender: TObject; ACol, ARow: Integer;
   Rect: TRect; State: TGridDrawState);
begin
   if (ARow = 0) or (ACol = 2) then
   begin
      StringGrid_DrawCell(Sender, ACol, ARow, Rect, 1);
   end;
end;

procedure TGB2300S.stgd_DataClickCell(Sender: TObject; ARow,
  ACol: Integer);
begin
    if (ARow = 53)and (ARow = ARow) then
    begin
    showmessage('건강보험료전체 금액은 건강보험료 또는 장기요양보험료를 수정하셔야 합니다.');
    exit;
    end;

end;

procedure TGB2300S.dtp_PydtChange(Sender: TObject);
begin
 StrGrid_Setting;
end;


end.

