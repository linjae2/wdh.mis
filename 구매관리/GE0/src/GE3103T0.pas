{==============================================================================
   화일이름 : GE3103T0.PAS
   작 성 일 :
   작 성 자 :
   화일설명 : 구매/재고관리 품의대상 선택/ 품의
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
   비    고 : 구매요구 구분이 일반, 단가계약 사항을 처리한다.
              구매요구자산의 고정자산, 부외자산, 직접비용은 일반으로 처리한다.
              접수번호 n에 1개의 품의이기에 1개의 자산관리부서(틀린부서는 안넘어
              가게한다)이고 물품코드는 구매번호가 틀리므로 취합하지 않는다.
              구매요구(자산)의 품의완료가 y인 것은 제외.
              접수no + 자산+물품코드+sub가 같은 경우 cdset3에 제외한다.
              한품의에 특정물품에 대해 요구수량이 n개일 때 n개을 품의 함.
              한 구매번호에 있는 물품코드을 다 품의할 수도 있고 아닐수도 있다.
              구매요구가 없는 추가는 없음.
              구매요구공통에 코드가 y인 경우 품의등록에서 안넘어가게 해야하나
               작업하지 않음.
              비고(a_rem)의 길이는 250자,
           *. 조회 시 구매요구에서 품의누계수량을 가져오며 이수량은 현재읽은 품의
              수량을 차감한 수량이므로 수정 시는 품의수량 + 누계수량하고
              삭제 시는 누계수량을 UPDATE한다.
           *.요구단가가 추정단가 보다 크면 안된다고 하였는데 미품의 시는
           *.선납 시는 타 품목과 묶어서 계약 진행 하면 안된다.
==============================================================================}
unit GE3103T0;

interface

uses
   Windows,
   Messages,
   SysUtils,
   Classes,
   Graphics,
   Controls,
   Forms,
   Dialogs,
   StdCtrls,
   ComCtrls,
   DBCtrls,
   Grids,
   DBGrids,
   Db,
   DBTables,
   ExtCtrls,
   Buttons,
   Mask,
   Spin,
   DBSumLst,
   NumEdit,
   Menus,
   shellapi,
   Variants,
   ADODB, QuickRpt;

type
   TGE3103S0 = class(TForm)
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      PageControl1: TPageControl;
      TabSheet2: TTabSheet;
      Panel3: TPanel;
      bbtChoice: TBitBtn;
      bbtExit: TBitBtn;
      Panel2: TPanel;
      TabSheet3: TTabSheet;
      Panel1: TPanel;
      Panel5: TPanel;
      bbtExit1: TBitBtn;
      bbtSave: TBitBtn;
      bbtDelete: TBitBtn;
      dbgd1: TDBGrid;
      Label12: TLabel;
      Label13: TLabel;
      Label14: TLabel;
      dbgd2: TDBGrid;
      bbtBid_Choice: TBitBtn;
      bbtCont: TBitBtn;
      Panel4: TPanel;
      rg1: TRadioGroup;
      rg2: TRadioGroup;
      Panel6: TPanel;
      Label22: TLabel;
      Label47: TLabel;
      Label15: TLabel;
      Label16: TLabel;
      Label21: TLabel;
      Label1: TLabel;
      Label3: TLabel;
      Label5: TLabel;
      Label8: TLabel;
      Label10: TLabel;
      DTP3: TDateTimePicker;
      ST3: TStaticText;
      SE2: TSpinEdit;
      ed_seq: TEdit;
      ED4: TEdit;
      ED5: TEdit;
      Memo1: TMemo;
      rg3: TRadioGroup;
      rg4: TRadioGroup;
      gbx2: TGroupBox;
      Label9: TLabel;
      ST1: TStaticText;
      Label7: TLabel;
      Label2: TLabel;
      SE1: TSpinEdit;
      Label4: TLabel;
      Label11: TLabel;
      gbx1: TGroupBox;
      Label23: TLabel;
      Label29: TLabel;
      DTP2: TDateTimePicker;
      DTP1: TDateTimePicker;
      rg0: TRadioGroup;
      bbtFind: TBitBtn;
      DS1: TDataSource;
      DS3: TDataSource;
      stMtr_cnt: TStaticText;
      stTot_mony: TStaticText;
      DTP4: TDateTimePicker;
      spb1: TSpeedButton;
      Label6: TLabel;
      Label24: TLabel;
      ST5: TStaticText;
      ST6: TStaticText;
      bbtFind1: TBitBtn;
      DS2: TDataSource;
      spb_Detail: TSpeedButton;
      dbgd_Detail: TDBGrid;
      bbtBid_Med: TBitBtn;
      rg6: TRadioGroup;
      Label25: TLabel;
      spb2: TSpeedButton;
      spb0: TSpeedButton;
      DBSumList1: TDBSumList;
      PopupMenu1: TPopupMenu;
      N1: TMenuItem;
      N2: TMenuItem;
      N3: TMenuItem;
      N4: TMenuItem;
      Label26: TLabel;
      N5: TMenuItem;
      spb_change: TSpeedButton;
      edPasswd: TEdit;
      DS_Conv: TDataSource;
      dbgd_change: TDBGrid;
      bbtNew: TBitBtn;
      Label27: TLabel;
      combx_Dept: TComboBox;
      stx_DeptNm: TStaticText;
      spb3: TSpeedButton;
      edSeq1: TEdit;
      edSeq2: TEdit;
      N6: TMenuItem;
      BdMonyNm: TEdit;
      spbDept1: TSpeedButton;
      DS_Dept: TDataSource;
      chk_F: TCheckBox;
      BB_Excel: TBitBtn;
      Edit1: TEdit;
      rg5: TRadioGroup;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      CDSET_Dchk: TADOQuery;
      CDSet3: TADOQuery;
      CDSet_Cloned: TADOQuery;
      CDSet_Detail1: TADOQuery;
      CDS_Dept: TADOQuery;
      CDS_Conv: TADOQuery;
      CDSet1BUY_NO: TStringField;
      CDSet1BUY_CLS: TStringField;
      CDSet1DEPT_CD: TStringField;
      CDSet1YR: TStringField;
      CDSet1SEQ: TIntegerField;
      CDSet1DTE: TStringField;
      CDSet1TOT_MONY: TBCDField;
      CDSet1MTR_CNT: TIntegerField;
      CDSet1BUY_REQ_RSN: TStringField;
      CDSet1REG_CD: TStringField;
      CDSet1BUY_REQ_CLS: TStringField;
      CDSet1BUY_REQ_EXP: TStringField;
      CDSet1ACPTNO: TStringField;
      CDSet1ACPT_NO: TStringField;
      CDSet1ACPT_NO1: TIntegerField;
      CDSet1ACPT_NO2: TIntegerField;
      CDSet1ACPT_DTE: TStringField;
      CDSet1CNSLT_END_CLS: TStringField;
      CDSet1PROC_END_CD: TStringField;
      CDSet1PROC_END_YN: TStringField;
      CDSet1BUD_AGRE_YN: TStringField;
      CDSet1BUD_AGRE_NO: TStringField;
      CDSet1ASSET_CLS: TStringField;
      CDSet1DEPT_NM: TStringField;
      CDSet1StateFlag: TStringField;
      CDSet1StateFlag1: TStringField;
      CDSet2BUY_NO: TStringField;
      CDSet2BUY_CLS: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2YR: TStringField;
      CDSet2SEQ: TIntegerField;
      CDSet2DTE: TStringField;
      CDSet2TOT_MONY: TBCDField;
      CDSet2MTR_CNT: TIntegerField;
      CDSet2BUY_REQ_RSN: TStringField;
      CDSet2REG_CD: TStringField;
      CDSet2BUY_REQ_CLS: TStringField;
      CDSet2BUY_REQ_EXP: TStringField;
      CDSet2ACPTNO: TStringField;
      CDSet2ACPT_NO: TStringField;
      CDSet2ACPT_NO1: TIntegerField;
      CDSet2ACPT_NO2: TIntegerField;
      CDSet2ACPT_DTE: TStringField;
      CDSet2CNSLT_END_CLS: TStringField;
      CDSet2PROC_END_CD: TStringField;
      CDSet2PROC_END_YN: TStringField;
      CDSet2BUD_AGRE_YN: TStringField;
      CDSet2BUD_AGRE_NO: TStringField;
      CDSet2ASSET_CLS: TStringField;
      CDSet2DEPT_NM: TStringField;
      CDSet2StateFlag: TStringField;
      CDSet2StateFlag1: TStringField;
      CDSet3CNSLT_NO: TStringField;
      CDSet3A_CNSLT_CLS: TStringField;
      CDSet3A_DEPT_CD: TStringField;
      CDSet3A_YR: TStringField;
      CDSet3A_SEQ: TIntegerField;
      CDSet3A_OCC_WRK_DTE: TStringField;
      CDSet3A_EXP_NM: TStringField;
      CDSet3A_PURPOSE: TStringField;
      CDSet3A_REM: TStringField;
      CDSet3A_BUY_REQ_CLS: TStringField;
      CDSet3A_CONT_WAY_CD: TStringField;
      CDSet3A_NAT_CLS: TStringField;
      CDSet3A_TOT_MONY: TBCDField;
      CDSet3A_MTR_CNT: TIntegerField;
      CDSet3A_CONT_END_CLS: TStringField;
      CDSet3A_CNSLT_REG_CLS: TStringField;
      CDSet3A_CONT_MTR_CNT: TIntegerField;
      CDSet3A_BUY_REQ_DEPT: TStringField;
      CDSet3A_BUD_MONY_CD: TStringField;
      CDSet3A_ID: TStringField;
      CDSet3A_USER_DATE: TStringField;
      CDSet3A_RE_BID_NO: TStringField;
      CDSet3B_LINE_NO: TIntegerField;
      CDSet3B_CNSLT_CLS_CD: TStringField;
      CDSet3B_CNSLT_GRP: TStringField;
      CDSet3MGT_CLS: TStringField;
      CDSet3B_ASSET_CLS: TStringField;
      CDSet3B_MTR_CD: TStringField;
      CDSet3B_MTR_SUBCD: TStringField;
      CDSet3B_CASE_UNT: TStringField;
      CDSet3B_CONV_QTY: TBCDField;
      CDSet3B_CONSULT_QTY: TBCDField;
      CDSet3B_CNSLT_PRC: TBCDField;
      CDSet3B_CNSLT_MONY: TBCDField;
      CDSet3B_BUY_REQ_NO: TStringField;
      CDSet3B_CONT_NO: TStringField;
      CDSet3B_ACPTNO: TStringField;
      CDSet3B_BUY_REQ_QTY: TBCDField;
      CDSet3B_BID_NO: TStringField;
      CDSet3B_RE_CNSLT_YN: TStringField;
      CDSet3B_LOW_APP_MONY: TBCDField;
      CDSet3C_MTR_NM_KOR: TStringField;
      CDSet3C_SZ: TStringField;
      CDSet3C_UNT: TStringField;
      CDSet3C_ACCT_CD: TStringField;
      CDSet3D_DEPT_NM: TStringField;
      CDSet3StateFlag: TStringField;
      CDSet3StateFlag1: TStringField;
      CDSet3CNSLT_SUM_QTY: TFloatField;
      CDSet_Detail: TADOQuery;
      CDSet_DetailBUY_CLS: TStringField;
      CDSet_DetailDEPT_CD: TStringField;
      CDSet_DetailYR: TStringField;
      CDSet_DetailSEQ: TIntegerField;
      CDSet_DetailLINE_NO: TIntegerField;
      CDSet_DetailASSET_CLS: TStringField;
      CDSet_DetailMTR_CD: TStringField;
      CDSet_DetailMTR_SUBCD: TStringField;
      CDSet_DetailCASE_UNT: TStringField;
      CDSet_DetailCONV_QTY: TBCDField;
      CDSet_DetailREQ_DTE: TStringField;
      CDSet_DetailCURR_STCK_QTY: TBCDField;
      CDSet_DetailREQ_QTY: TBCDField;
      CDSet_DetailAUTH_QTY: TBCDField;
      CDSet_DetailMAYB_PRC: TBCDField;
      CDSet_DetailMONY: TBCDField;
      CDSet_DetailCNSLT_SUM_QTY: TBCDField;
      CDSet_DetailCNSLT_END_CLS: TStringField;
      CDSet_DetailCNSLT_NO: TStringField;
      CDSet_DetailBID_NO: TStringField;
      CDSet_DetailSEQ_NO: TIntegerField;
      CDSet_DetailBID_CLS: TStringField;
      CDSet_DetailFXASSET_MGTNO: TStringField;
      CDSet_DetailCNSLT_GRP: TStringField;
      CDSet_DetailACCT_CD: TStringField;
      CDSet_DetailMTR_NM_KOR: TStringField;
      CDSet_DetailSZ: TStringField;
      CDSet_DetailUNT: TStringField;
      CDSET_DchkBID_CLS: TStringField;
      CDSET_DchkDEPT_CD: TStringField;
      CDSET_DchkYR: TStringField;
      CDSET_DchkSEQ: TIntegerField;
      S_DEPT_CD: TEdit;
      ST4: TEdit;
      Bbt_Excel: TBitBtn;
      BitBtn1: TBitBtn;
      BitBtn2: TBitBtn;
      bbtChoiceAppend: TBitBtn;
      CDSet3StateFlag2: TStringField;
      BitBtn3: TBitBtn;
      Splitter1: TSplitter;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtContClick(Sender: TObject);
      procedure bbtBid_ChoiceClick(Sender: TObject);
      procedure rg0Click(Sender: TObject);
      procedure bbtFindClick(Sender: TObject);
      procedure rg1Click(Sender: TObject);
      procedure rg2Click(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtChoiceClick(Sender: TObject);
      procedure dbgd1TitleClick(Column: TColumn);
      procedure DBSumList1SumListChanged(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure dbgd1CellClick(Column: TColumn);
      procedure bbtNewClick(Sender: TObject);
      procedure bbtExitClick(Sender: TObject);
      procedure bbtSaveClick(Sender: TObject);
      procedure bbtDeleteClick(Sender: TObject);
      procedure bbtFind1Click(Sender: TObject);
      procedure spb_DetailClick(Sender: TObject);
      procedure dbgd2ColExit(Sender: TObject);
      procedure bbtBid_MedClick(Sender: TObject);
      procedure rg3Click(Sender: TObject);
      procedure rg6Click(Sender: TObject);
      procedure spb2Click(Sender: TObject);
      procedure dbgd2KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd_DetailKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure spb0Click(Sender: TObject);
      procedure dbgd1EditButtonClick(Sender: TObject);
      procedure dbgd2EditButtonClick(Sender: TObject);
      procedure rg4Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure ed_seqChange(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure N3Click(Sender: TObject);
      procedure N4Click(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure N5Click(Sender: TObject);
      procedure spb_changeClick(Sender: TObject);
      procedure spb3Click(Sender: TObject);
      procedure edSeq1Change(Sender: TObject);
      procedure N6Click(Sender: TObject);
      procedure spbDept1Click(Sender: TObject);
      procedure combx_DeptKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure chk_FClick(Sender: TObject);
      procedure combx_DeptChange(Sender: TObject);
      procedure DTP3Change(Sender: TObject);
      procedure BB_ExcelClick(Sender: TObject);
      procedure CDSet3AfterEdit(DataSet: TDataSet);
      procedure CDSet3BeforeDelete(DataSet: TDataSet);
      procedure combx_DeptExit(Sender: TObject);
      procedure Bbt_ExcelClick(Sender: TObject);
      procedure FormDestroy(Sender: TObject);
      procedure BitBtn1Click(Sender: TObject);
      procedure BitBtn2Click(Sender: TObject);
      procedure PageControl1Change(Sender: TObject);
      procedure DS3UpdateData(Sender: TObject);
      procedure CDSet_DetailOpen(DataSet: TDataSet);
      procedure BitBtn3Click(Sender: TObject);
   private
      procedure Insert_rtn;
      procedure InsertOrUpdate_rtn;
      procedure Update_rtn;

      procedure Acpt_day;                         // 접수기간 별
      procedure Acpt_no;                          // 접수번호 별

      procedure Choice_rtn(DataSet: TADOQuery; Sender: TObject);
      procedure Detail_open_rtn(DataSet: TADOQuery);
      function Dup_check(sAcptno, sAssetCls, sMtrCd, sSubCd: string): Boolean;
      procedure Cnslt_Sum_Set;
      procedure Delete_ReCnsltNo;
      procedure SetQuery_CDSet3();
   public
      W_NEW: string;
      W_EXP_NM: string;                           // 건명
      rg1_i: string;                              // 자산구분 index
      rg2_i: string;                              // 계약구분 index

      sum: single;

      dOCC_WRK_DTE: string;
      dEXP_NM: string;
      dPURPOSE: string;
      dREM: string;
      dCONT_WAY_CD: string;
      dNAT_CLS: string;
      dTOT_MONY: string;
      dMTR_CNT: string;
      dBUD_MONY_CD: string;
      dID: string;
      dUSER_DATE: string;
      dCNSLT_CLS: string;
      dDEPT_CD: string;
      dYR: string;
      dSEQ: string;
      dLINE_NO: string;
      dCNSLT_SUM_QTY: string;
      dCNSLT_END_CLS: string;
      dCNSLT_NO: string;
      dM_CNSLT_END_CLS: string;
      dBUY_CLS: string;
      dBUY_DEPT_CD: string;
      dBUY_YR: string;
      dBUY_SEQ: string;
      dASSET_CLS: string;
      dMTR_CD: string;
      dMTR_SUBCD: string;

      { Public declarations }
   end;

var
   GE3103S0: TGE3103S0;

implementation

uses DBT2,
   ge0_t_01_c,
   DBT0,
   DBT1,
   GeFunc,
   GEgValue,
   GEWait,
   GE8206T0,
   GE3110T0,
   GE3405T0,
   GE3406T0,
   GE4412T0,
   GE3109T0,
   GE3105T0,
   GE3104T0;

{$R *.DFM}

procedure TGE3103S0.SetQuery_CDSet3();
begin
   with CDSet3 do
   begin
      Active := False;

      //ge0_d_01.sql gec_sel_GECNSTCT_04:
      SQL.Clear;
      SQL.Text := ' select A.CNSLT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) CNSLT_NO, '
         + '        A.CNSLT_CLS                                                         A_CNSLT_CLS,    '
         + '        A.DEPT_CD                                                           A_DEPT_CD,      '
         + '        A.YR                                                                A_YR,           '
         + '        A.SEQ                                                               A_SEQ,          '
         + '        A.OCC_WRK_DTE                                                       A_OCC_WRK_DTE,  '
         + '        A.EXP_NM                                                            A_EXP_NM,       '
         + '        A.PURPOSE                                                           A_PURPOSE,      '
         + '        A.REM                                                               A_REM,          '
         + '        A.BUY_REQ_CLS                                                       A_BUY_REQ_CLS,  '
         + '        A.CONT_WAY_CD                                                       A_CONT_WAY_CD,  '
         + '        A.NAT_CLS                                                           A_NAT_CLS,      '
         + '        A.TOT_MONY                                                          A_TOT_MONY,     '
         + '        A.MTR_CNT                                                           A_MTR_CNT,      '
         + '        A.CONT_END_CLS                                                      A_CONT_END_CLS, '
         + '        A.CNSLT_REG_CLS                                                     A_CNSLT_REG_CLS,'
         + '        A.CONT_MTR_CNT                                                      A_CONT_MTR_CNT, '
         + '        A.BUY_REQ_DEPT                                                      A_BUY_REQ_DEPT, '
         + '        A.BUD_MONY_CD                                                       A_BUD_MONY_CD,  '
         + '        A.ID                                                                A_ID,           '
         + '        A.USER_DATE                                                         A_USER_DATE,    '
         + '        A.RE_BID_NO                                                         A_RE_BID_NO,    '
         + '        B.LINE_NO                                                           B_LINE_NO,      '
         + '        B.CNSLT_CLS_CD                                                      B_CNSLT_CLS_CD, '
         + '        B.CNSLT_GRP                                                         B_CNSLT_GRP,    '
         + '        substring(B.CNSLT_GRP,1,1)                                          MGT_CLS,        '
         + '        B.ASSET_CLS                                                         B_ASSET_CLS,    '
         + '        B.MTR_CD                                                            B_MTR_CD,       '
         + '        B.MTR_SUBCD                                                         B_MTR_SUBCD,    '
         + '        B.CASE_UNT                                                          B_CASE_UNT,     '
         + '        isnull(B.CONV_QTY,1)                                                B_CONV_QTY,     '
         + '        B.CONSULT_QTY                                                       B_CONSULT_QTY,  '
         + '        B.CNSLT_PRC                                                         B_CNSLT_PRC,    '
         + '        B.CNSLT_MONY                                                        B_CNSLT_MONY,   '
         + '        B.BUY_REQ_NO                                                        B_BUY_REQ_NO,   '
         + '        B.CONT_NO                                                           B_CONT_NO,      '
         + '        B.ACPTNO                                                            B_ACPTNO,       '
         + '        B.BUY_REQ_QTY                                                       B_BUY_REQ_QTY,  '
         + '        B.BID_NO                                                            B_BID_NO,       '
         + '        B.RE_CNSLT_YN                                                       B_RE_CNSLT_YN,  '
         + '        B.LOW_APP_MONY                                                      B_LOW_APP_MONY, '
         + '        C.MTR_NM_KOR                                                        C_MTR_NM_KOR,   '
         + '        C.SZ                                                                C_SZ,           '
         + '        C.UNT                                                               C_UNT,          '
         + '        C.ACCT_CD                                                           C_ACCT_CD,      '
         + '        D.DEPT_NM                                                           D_DEPT_NM,      '
         + '        convert(varchar,'''')                                               StateFlag,      '
         + '        convert(varchar,'''')                                               StateFlag1,     '
         + '        convert(varchar,''0'')                                              StateFlag2,     '
         + '        convert(float, 0.0)                                                 CNSLT_SUM_QTY   '
         + '   from                                                                                     '
         + '        GECNSTCT A, GECNSTDT B, GEMTCDIT C, CCDEPART D                                      '
         + '  where                                                                                     '
         + '        B.CNSLT_CLS    = A.CNSLT_CLS                                                        '
         + '    and B.DEPT_CD      = A.DEPT_CD                                                          '
         + '    and B.YR           = A.YR                                                               '
         + '    and B.SEQ          = A.SEQ                                                              '
         + '    and C.ASSET_CLS    = B.ASSET_CLS                                                        '
         + '    and C.MTR_CD       = B.MTR_CD                                                           '
         + '    and C.MTR_SUBCD    = B.MTR_SUBCD                                                        '
         + '    and C.BUY_REQ_YN   = ''Y''                                                              '
         + '    and D.DEPT_CD      = A.BUY_REQ_DEPT                                                     '
         + '    and A.CNSLT_CLS    = :I_CNSLT_CLS                                                       '
         + '    and A.DEPT_CD      = :I_DEPT_CD                                                         '
         + '    and A.YR           = :I_YR                                                              '
         + '    and A.SEQ          = :I_SEQ                                                             ';

   end;
end;

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3103S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   DM0.CDS170.Close;

   CDSet1.Active := False;
   CDSet2.Active := False;
   CDSet3.Active := False;
   CDSet_Detail.Active := False;
   CDSet_Detail1.Active := False;
   CDS_Conv.Active := False;
   CDS_Dept.Active := False;

   Action := caFree;

end;

procedure TGE3103S0.bbtExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3103S0.bbtContClick(Sender: TObject);
begin                                             // 수의계약으로 이동.

   if (GE3109S0 = nil) then
      Application.CreateForm(TGE3109S0, GE3109S0)
   else
      BringWindowToTop(GE3109S0.Handle);

   GE3109S0.bbtDelete_Cont.Visible := False;      // 일반삭제
   GE3109S0.bbtSave_Cont.Visible := False;        // 일반저장
   GE3109S0.bbtDelete_Prc.Visible := False;       // 단가삭제
   GE3109S0.bbtSave_Prc.Visible := False;         // 단가저장

   GE3109S0.gbx1.Visible := True;
   GE3109S0.rg1.ItemIndex := 0;
   GE3109S0.rg1.Enabled := False;
   GE3109S0.bbtSearch1.Visible := True;

   // 계약내용 set
   GE3109S0.stxType1.Caption := ST3.Caption;
   GE3109S0.stxDept1.Text := ST4.Text;
   GE3109S0.sedYear1.Value := SE2.Value;
   GE3109S0.edtNum1.Text := ed_seq.Text;

   Close;

end;

procedure TGE3103S0.FormCreate(Sender: TObject);
begin
   ST4.Text := GetDept(S_UserId);                 // 2020.04.06 세미샘 요청 로그인 유저의 부서코드를 가져가도록....수정
//   ST4.Text := gsPU;                              //구매과
   DTP1.Date := Date;                             // 조회 시작 기간
   DTP2.Date := Date;                             // 조회 끝 기간
   DTP3.Date := Date;                             // 품의일자
   DTP4.Date := Date;                             // SYSTEM DATE

   SE1.Text := FormatDateTime('YYYY', Date);
   SE2.Text := FormatDateTime('YYYY', Date);

   S_DEPT_CD.Text := gsPU;                        // 구매과

   EdSeq1.Text := '';                             // 접수번호 seq1
   EdSeq2.Text := '';                             // 접수번호 seq2

   rg1_i := '1';                                  // 취득구분
   rg2_i := '1';                                  // 계약방법

   // 품의번호의 년도를 SET한다.
   SE1.Value := StrToInt(FormatDateTime('YYYY', Date));
   SE2.Value := StrToInt(FormatDateTime('YYYY', Date));

   {   bbtBid_Choice.Visible := True;
      bbtBid_Med.Visible    := True;
    }
      // 조회 선택에서 전체, 구룹(구룹 관련 내용)
   spb2.Visible := False;
   Label25.Visible := False;
   Edit1.Visible := False;
   PageControl1.ActivePage := TabSheet2;          //품의대상 선택을 먼저보이도록

   with DM2.CDS_Dept do
   begin
      if not (Active) then
         Open;

      First;

      while not EOF do
      begin
         combx_Dept.Items.Add(FieldbyName('DEPT_CD').AsString);

         Next;
      end;
   end;

   TstringGrid(dbgd1).DefaultRowHeight := 20;  // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
   TstringGrid(dbgd2).DefaultRowHeight := 20;  // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.

end;

procedure TGE3103S0.bbtBid_ChoiceClick(Sender: TObject);
begin

   if rg4.ItemIndex <> 0 then                     // 수의계약이 아닐 때
   begin
      if (GE3105S0 = nil) then
         Application.CreateForm(TGE3105S0, GE3105S0)
      else
         BringWindowToTop(GE3105S0.Handle);
      GE3105S0.stxType1.Caption := ST3.Caption;
      GE3105S0.stxDept1.Caption := ST4.Text;
      GE3105S0.sedYear1.Value := SE2.Value;
      GE3105S0.edtNum1.Text := ed_seq.Text;
      if rg3.ItemIndex = 0 then
      begin
         GE3105S0.cbx1.Text := '1';
         GE3105S0.stNatcls.Caption := '내자';
      end
      else
         if rg3.ItemIndex = 1 then
      begin
         GE3105S0.cbx1.Text := '2';
         GE3105S0.stNatcls.Caption := '외자';
      end;
   end                                            // 계약방법 점검.
   else
   begin
      ShowMessage('상단에 선택 하신 계약방법 or 취득구분을 확인 후 다시 작업하세요!!');
   end;

end;

procedure TGE3103S0.bbtBid_MedClick(Sender: TObject);
begin

   if rg4.ItemIndex <> 0 then                     // 수의계약이 아닐 때
   begin
      if (GE3104S0 = nil) then
         Application.CreateForm(TGE3104S0, GE3104S0)
      else
         BringWindowToTop(GE3104S0.Handle);
      GE3104S0.stxType1.Caption := ST3.Caption;
      GE3104S0.stxDept1.Caption := ST4.Text;
      GE3104S0.sedYear1.Value := SE2.Value;
      GE3104S0.edtNum1.Text := ed_seq.Text;
   end                                            // 계약방법 점검.
   else
   begin
      ShowMessage('계약방법이 수의계약입니다(수의계약 시는 계약등록을 선택하세요!!');
   end;

end;

procedure TGE3103S0.rg3Click(Sender: TObject);
begin
   {
      if rg3.ItemIndex = 0 then   // 내자인 경우
         begin
            bbtBid_Choice.Visible := False;
            bbtBid_Med.Visible    := True;
         end
      else
      if rg3.ItemIndex = 1 then   // 외자인 경우
         begin
            bbtBid_Choice.Visible := True;
            bbtBid_Med.Visible    := False;
         end;
        }
end;

procedure TGE3103S0.rg0Click(Sender: TObject);
begin
   // 조회 선택
   case rg0.ItemIndex of
      0:                                          // 접수기간 별
         begin
            gbx1.Visible := True;
            gbx2.Visible := False;
         end;
      1:                                          // 접수번호 별
         begin
            gbx1.Visible := False;
            gbx2.Visible := True;
         end;
   end;

end;

procedure TGE3103S0.bbtFindClick(Sender: TObject);
begin
   BB_Excel.Visible := False;
   spb_Detail.Visible := True;
   dbgd_Detail.Visible := False;

   if DateToStr(DTP1.Date) > DateToStr(DTP2.Date) then
   begin
      ShowMessage('기간을 점검하세요!!(FROM > TO)');
      DS1.DataSet.Close;
      Exit;
   end;

   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try
      // 조회 선택
      case rg0.ItemIndex of
         0:
            begin                                 // 접수기간 별
               Acpt_day;                          //접수기간별 조회 PROC호출
               DS1.DataSet := CDSet1;
            end;
      else                                        // 접수번호 별
         begin
            if (EdSeq1.Text = '') and (EdSeq2.Text = '') then
            begin
               ShowMessage('접수번호를 입력 후 선택하세요!!');
               DS1.DataSet.Close;
               exit;
            end;
            Acpt_no;                              //접수번호별 조회 PRC호출
            DS1.DataSet := CDSet2;
         end;
      end;

      //품의 선택 2003.10.28 kds
      case rg5.ItemIndex of
         0:
            begin                                 // 품의 대상
               DS1.DataSet.Filtered := False;
               DS1.DataSet.Filter := ' (CNSLT_END_CLS <> ''Y'') '; //2004-07-14
               DS1.DataSet.Filtered := True;
            end;
         1:
            begin                                 // 품의 완료
               DS1.DataSet.Filtered := False;

               DS1.DataSet.Filter := 'CNSLT_END_CLS = ''Y''';
               DS1.DataSet.Filtered := True;
            end;
      else
         begin                                    // 전체
            DS1.DataSet.Filtered := False;
            DS1.DataSet.Filter := '';
            DS1.DataSet.Filtered := True;
         end;
      end;

      DS1.DataSet.First;
      bbtChoice.Visible := (DS1.DataSet.RecordCount <> 0);

      TstringGrid(dbgd1).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
      TstringGrid(dbgd2).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.

      if self.CDSet3.Active and (self.CDSet3.RecordCount > 0) then
         bbtChoiceAppend.Visible := (DS1.DataSet.RecordCount <> 0);

      if DS1.DataSet.RecordCount = 0 then
      begin
         ShowMessage('선택하신 조건에 맞는 자료가 존재하지 않습니다');
         DS1.DataSet.Close;
         TstringGrid(dbgd1).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
         TstringGrid(dbgd2).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
         exit;
      end;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3103S0.Acpt_day;
begin
   // 접수 기간 별 조회.
   with CDSet1 do
   begin
      Active := False;
      //ge0_d_01.sql geb_sel_GEBRCMST_09:
      SQL.Clear;
      SQL.Text := ' Select Distinct                                                                            '
         + '   A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,          '
         + '   A.BUY_CLS                                        BUY_CLS,                                '
         + '   A.DEPT_CD                                        DEPT_CD,                                '
         + '   A.YR                                             YR,                                     '
         + '   A.SEQ                                            SEQ,                                    '
         + '   A.DTE                                            DTE,                                    '
         + '   isnull(A.TOT_MONY,0)                             TOT_MONY,                               '
         + '   A.MTR_CNT                                        MTR_CNT,                                '
         + '   A.BUY_REQ_RSN                                    BUY_REQ_RSN,                            '
         + '   A.REG_CD                                         REG_CD,                                 '
         + '   A.BUY_REQ_CLS                                    BUY_REQ_CLS,                            '
         + '   (case A.BUY_REQ_CLS when ''1'' then ''일반''                                             '
         + '                       when ''2'' then ''단가''                                             '
         + '                       when ''3'' then ''선납'' end)    BUY_REQ_EXP,                        '
         + '   A.ACPTNO                                         ACPTNO,                                 '
         + '   substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO, '
         + '   convert(int,rtrim(substring(A.ACPTNO, 7, 4)))    ACPT_NO1,                               '
         + '   convert(int,rtrim(substring(A.ACPTNO, 11, 5)))   ACPT_NO2,                               '
         + '   A.ACPT_DTE                                       ACPT_DTE,                               '
         + '   isnull(B.CNSLT_END_CLS,''N'')                    CNSLT_END_CLS,                          '
         + '   A.PROC_END_CD                                    PROC_END_CD,                            '
         + '   A.PROC_END_YN                                    PROC_END_YN,                            '
         + '   A.BUD_AGRE_YN                                    BUD_AGRE_YN,                            '
         + '   A.BUD_AGRE_NO                                    BUD_AGRE_NO,                            '
         + '   B.ASSET_CLS                                      ASSET_CLS,                              '
         + '   C.DEPT_NM                                        DEPT_NM,                                '
         + '   convert(varchar,'''')                              StateFlag,                            '
         + '   convert(varchar,'''')                              StateFlag1                            '
         + ' from GEBRCMST A, GEBRDEST B, CCDEPART C                                                    '
         + ' where A.BUY_CLS   = B.BUY_CLS                                                              '
         + '   and A.DEPT_CD   = B.DEPT_CD                                                              '
         + '   and A.YR        = B.YR                                                                   '
         + '   and A.SEQ       = B.SEQ                                                                  '
         + '   and A.DEPT_CD   = C.DEPT_CD                                                              '
         + '   and A.ACPTNO    IS NOT  NULL                                                             '
         + '   and A.ACPT_DTE  IS NOT  NULL                                                             '
         + '   and B.ASSET_CLS = :I_ASSET_CLS                                                           '
         + '   and (case when A.BUY_REQ_CLS =''3'' then ''1'' else A.BUY_REQ_CLS end) = :I_BUY_REQ_CLS  '
         + '   and A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)                                 '
         + '   and A.ACPT_DTE between :I_DTE_F  and :I_DTE_T                                            '
         + ' order by ACPT_NO1 , ACPT_NO2                                                               ';

      parameters.ParamByName('I_ASSET_CLS').Value := rg1_i; //초기치는 재고자산
      parameters.ParamByName('I_BUY_REQ_CLS').Value := rg2_i; // 계약구분은 일반
      parameters.ParamByName('I_DTE_F').Value := FormatDateTime('YYYY-MM-DD', DTP1.Date);
      parameters.ParamByName('I_DTE_T').Value := FormatDateTime('YYYY-MM-DD', DTP2.Date);
      parameters.ParamByName('I_DEPT_CD').Value := combx_Dept.Text;

      Active := True;

      Filter := '';

      Filtered := False;

   end;                                           // with cdset1 end
end;

procedure TGE3103S0.Acpt_no;
begin
   // 접수 번호 별 조회.
   with CDSet2 do
   begin
      Active := False;

      //ge0_d_01.sql geb_sel_GEBRCMST_10--EP2
      SQL.Clear;
      SQL.Text := ' Select Distinct                                                                            '
         + '   A.BUY_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(varchar,A.SEQ) BUY_NO,          '
         + '   A.BUY_CLS                               BUY_CLS,                                         '
         + '   A.DEPT_CD                               DEPT_CD,                                         '
         + '   A.YR                                    YR,                                              '
         + '   A.SEQ                                   SEQ,                                             '
         + '   A.DTE                                   DTE,                                             '
         + '   isnull(A.TOT_MONY,0)                    TOT_MONY,                                        '
         + '   A.MTR_CNT                               MTR_CNT,                                         '
         + '   A.BUY_REQ_RSN                           BUY_REQ_RSN,                                     '
         + '   A.REG_CD                                REG_CD,                                          '
         + '   A.BUY_REQ_CLS                           BUY_REQ_CLS,                                     '
         + '   (case A.BUY_REQ_CLS when ''1'' then ''일반''                                             '
         + '                       when ''2'' then ''단가''                                             '
         + '                       when ''3'' then ''선납'' end)    BUY_REQ_EXP,                        '
         + '   A.ACPTNO                                ACPTNO,                                          '
         + '   substring(A.ACPTNO,1,1)||''-''||substring(A.ACPTNO,2,5)||''-''||substring(A.ACPTNO,7,4)||''-''||substring(A.ACPTNO,11,5) ACPT_NO, '
         + '   convert(int,rtrim(substring(A.ACPTNO, 7, 4)))    ACPT_NO1,                               '
         + '   convert(int,rtrim(substring(A.ACPTNO, 11, 5)))   ACPT_NO2,                               '
         + '   A.ACPT_DTE                              ACPT_DTE,                                        '
         + '   isnull(B.CNSLT_END_CLS, ''N'')          CNSLT_END_CLS,                                   ' //2005-01-27
      + '   A.PROC_END_CD                           PROC_END_CD,                                     '
         + '   A.PROC_END_YN                           PROC_END_YN,                                     '
         + '   A.BUD_AGRE_YN                           BUD_AGRE_YN,                                     '
         + '   A.BUD_AGRE_NO                           BUD_AGRE_NO,                                     '
         + '   B.ASSET_CLS                             ASSET_CLS,                                       '
         + '   C.DEPT_NM                               DEPT_NM,                                         '
         + '   convert(varchar,'''')                              StateFlag,                            '
         + '   convert(varchar,'''')                              StateFlag1                            '
         + ' from GEBRCMST A, GEBRDEST B, CCDEPART C                                                    '
         + ' where A.BUY_CLS         = B.BUY_CLS                                                        '
         + '   and A.DEPT_CD         = B.DEPT_CD                                                        '
         + '   and A.YR              = B.YR                                                             '
         + '   and A.SEQ             = B.SEQ                                                            '
         + '   and A.DEPT_CD         = C.DEPT_CD                                                        '
         + '   and A.ACPTNO   IS NOT NULL                                                               '
         + '   and A.ACPT_DTE IS NOT NULL                                                               '
         + '   and B.ASSET_CLS       = :I_ASSET_CLS                                                     '
         + '   and (case when A.BUY_REQ_CLS =''3'' then ''1'' else A.BUY_REQ_CLS end) = :I_BUY_REQ_CLS  '
         + '   and A.DEPT_CD   = isnull(rtrim( :I_DEPT_CD ), A.DEPT_CD)                                 '
         + '   and substring(A.ACPTNO, 1,1) = :ACPT_CLS                                                 '
         + '   and substring(A.ACPTNO, 2,5) = :ACPT_DEPT                                                '
         + '   and substring(A.ACPTNO, 7,4) = :ACPT_YR                                                  '
         + '   and convert(int, substring(A.ACPTNO, 11,5)) between :ACPT_FROM_SEQ and :ACPT_TO_SEQ      '
         + ' order by ACPT_NO1 , ACPT_NO2                                                               ';

      parameters.ParamByName('I_ASSET_CLS').Value := rg1_i;
      parameters.ParamByName('I_BUY_REQ_CLS').Value := rg2_i;
      parameters.ParamByName('I_DEPT_CD').Value := combx_Dept.Text;
      parameters.ParamByName('ACPT_CLS').Value := ST1.Caption;
      parameters.ParamByName('ACPT_DEPT').Value := ConCatDept(S_DEPT_CD.Text);
      parameters.ParamByName('ACPT_YR').Value := SE1.Text;
      parameters.ParamByName('ACPT_FROM_SEQ').Value := StrToIntDef(EdSeq1.Text, 0);
      parameters.ParamByName('ACPT_TO_SEQ').Value := StrToIntDef(EdSeq2.Text, 0);

      SQLWriter(CDSet2);

      Active := True;
      Filter := '';
      Filtered := False;

   end;                                           // with cdset1 end
end;

procedure TGE3103S0.rg1Click(Sender: TObject);
begin
   // 자산구분 index
   case rg1.ItemIndex of
      0: rg1_i := '1';
      1: rg1_i := '2';
      2: rg1_i := '3';
      3: rg1_i := '4';
   end;
end;

procedure TGE3103S0.rg2Click(Sender: TObject);
begin
   // 계약구분 index
   case rg2.ItemIndex of
      0:
         begin                                    // 일반 0, 선납 3
            rg2_i := '1';
            if (combx_Dept.Text = '') or (combx_Dept.Text = 'CS') then
               chk_F.Visible := True
            else
               chk_F.Visible := False;
         end;
      1:
         begin
            rg2_i := '2';
            chk_F.State := cbUnchecked;
            chk_F.Visible := False;
         end;
   end;
end;

procedure TGE3103S0.chk_FClick(Sender: TObject);
begin                                             // 선납 점검
   {
      if chk_F.State = cbchecked then rg2_i := '3'
      else
         begin
            case rg2.ItemIndex of
             0 : rg2_i := '1';
             1 : rg2_i := '2';
            end;
         end;
   }
   { 일반계약인 경우에 선납도 다 가져올 수 있도록 수정
     2000년 4월 6일 -- 배병헌
   }
end;

procedure TGE3103S0.bbtChoiceClick(Sender: TObject);
begin
   ShowWait(8);
   Application.ProcessMessages;

   try

      spb0.Visible := False;                      //선택 취소
      ED4.Text := '';                             // 건명

      // 추가선택이 아니면 클리어한다.
      if Sender = bbtChoice then
      begin
         // 품의서가 조회되어 있으면 클리어해준다.
         CDSet3.Active := False;
         SetQuery_CDSet3;
         with CDSet3 do
         begin
            parameters.ParamByName('I_CNSLT_CLS').Value := ' ';
            parameters.ParamByName('I_DEPT_CD').Value := ' ';
            parameters.ParamByName('I_YR').Value := ' ';
            parameters.ParamByName('I_SEQ').Value := 0;
         end;
      end;

      if not CDSet3.Active then
         CDSet3.Active := True;

      case rg0.ItemIndex of
         0:                                       // 접수기간 별
            begin
               Choice_rtn(CDSet1, Sender);
            end;
         1:                                       // 접수번호 별
            begin
               Choice_rtn(CDSet2, Sender);
            end;
      end;

      case MessageDlg('(정리완료)품의등록에서 작업 하시겠습니까?',
         mtConfirmation, [mbYes, mbNo], 0) of
         mrNo: Exit;
      end;

      if (CDSet3.Active) and (CDSet3.RecordCount > 0) then //품의등록DATASET자료존재시
         bbtSave.Visible := True;

      bbtDelete.Visible := False;
      bbtNew.Visible := False;
      PageControl1.ActivePage := TabSheet3;

      if Sender = bbtChoiceAppend then
         W_NEW := 'Add'
      else
         W_NEW := 'Yes';

      if Sender = bbtChoice then
      begin
         spb1.Visible := True;                    // 전체 선택
         ed_seq.Text := '';
         ED5.Text := '';
         Memo1.Text := '';
      end;
   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      DS1.DataSet.Close;
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3103S0.Detail_open_rtn(DataSet: TADOQuery);
begin
   // 접수 기간 별 접수번호 별 구매요구 명세 자료를 조회.
   with DataSet do
   begin
      CDSet_Detail.Active := False;

      //ge0_d_01.sql geb_sel_GEBRDEST_01:
      CDSet_Detail.SQL.Clear;
      CDSet_Detail.SQL.Text :=
         ' select                                                       '
         + '        A.BUY_CLS               BUY_CLS,                      '
         + '        A.DEPT_CD               DEPT_CD,                      '
         + '        A.YR                    YR,                           '
         + '        A.SEQ                   SEQ,                          '
         + '        A.LINE_NO               LINE_NO,                      '
         + '        A.ASSET_CLS             ASSET_CLS,                    '
         + '        A.MTR_CD                MTR_CD,                       '
         + '        A.MTR_SUBCD             MTR_SUBCD,                    '
         + '        A.CASE_UNT              CASE_UNT,                     '
         + '        isnull(A.CONV_QTY, 1)   CONV_QTY,                     '
         + '        A.REQ_DTE               REQ_DTE,                      '
         + '        A.CURR_STCK_QTY         CURR_STCK_QTY,                '
         + '        isnull(A.REQ_QTY, 0)    REQ_QTY,                      '
         + '        isnull(A.AUTH_QTY, 0)   AUTH_QTY,                     '
         + '        A.MAYB_PRC              MAYB_PRC,                     '
         + '        A.MONY                  MONY,                         '
         + '        isnull(A.CNSLT_SUM_QTY, 0) CNSLT_SUM_QTY,             '
         + '        isnull(A.CNSLT_END_CLS, ''N'')  CNSLT_END_CLS,        '
         + '        substring(A.CNSLT_NO,1,1)||''-''||substring(A.CNSLT_NO,2,5)||''-''||substring(A.CNSLT_NO,7,4)||''-''||substring(A.CNSLT_NO,11,5) CNSLT_NO, '
         + '        A.BID_NO                BID_NO,                       '
         + '        A.SEQ_NO                SEQ_NO,                       '
         + '        A.BID_CLS               BID_CLS,                      '
         + '        A.FXASSET_MGTNO         FXASSET_MGTNO,                '
         + '        A.MGT_CLS               CNSLT_GRP,                    '
         + '        B.ACCT_CD               ACCT_CD,                      '
         + '        B.MTR_NM_KOR            MTR_NM_KOR,                   '
         + '        B.SZ                    SZ,                           '
         + '        B.UNT                   UNT                           '
         + ' from GEBRDEST A, GEMTCDIT B                                  '
         + ' where A.ASSET_CLS  = B.ASSET_CLS                             '
         + '   and A.MTR_CD     = B.MTR_CD                                '
         + '   and A.MTR_SUBCD  = B.MTR_SUBCD                             '
         + '   and B.BUY_REQ_YN = ''Y''                                   '
         + '   and A.BUY_CLS    = :I_BUY_CLS                              '
         + '   and A.DEPT_CD    = :I_DEPT_CD                              '
         + '   and A.YR         = :I_YR                                   '
         + '   and A.SEQ        = :I_SEQ                                  '
         + ' Order By B.ACCT_CD, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD       ';

      CDSet_Detail.parameters.ParamByName('I_BUY_CLS').Value := FieldByName('BUY_CLS').AsString;
      CDSet_Detail.parameters.ParamByName('I_DEPT_CD').Value := FieldByName('DEPT_CD').AsString;
      CDSet_Detail.parameters.ParamByName('I_YR').Value := FieldByName('YR').AsString;
      CDSet_Detail.parameters.ParamByName('I_SEQ').Value := FieldByName('SEQ').AsInteger;

      CDSet_Detail.Active := True;
   end;
end;

procedure TGE3103S0.Choice_rtn(DataSet: TADOQUery; Sender: TObject);
var
   i: integer;
   oldpos: TBookMark;
   lsOldFilter: string;
begin
   // 접수기간 별cdset1 ---> cdset3, 접수번호 별 cdset2 ---> cdset3
   // 자료가 move가능하게 active시킨다.

   {
   // 선택 버튼 클릭 이벤트에서 처리되고있는데 중복인것 같아 막음..
   with CDSet3 do
   begin

      SetQuery_CDSet3;

      parameters.ParamByName('I_CNSLT_CLS').Value := ' ';
      parameters.ParamByName('I_DEPT_CD').Value := ' ';
      parameters.ParamByName('I_YR').Value := ' ';
      parameters.ParamByName('I_SEQ').Value := 0;

      Active := True;
   end;
}
   with DataSet do
   begin
      oldpos := GetBookMark;
      DisableControls;
      lsOldFilter := Filter;                      //2004-07-14

      Filtered := False;
      Filter := '';
      Filtered := True;

      (*2004-07-14 선택처리후 품의상태 설정한 filter문이 해제되는 오류 수정(선택한것들만 나타나게 변경) *)
      Filtered := False;
      Filter := ' StateFlag = ''Y''';
      Filtered := True;

      i := 0;
      First;
      while not EOF do
      begin                                       // while 1 start
         // 구매요구 명세 자료를 읽는다.
         Detail_open_rtn(DataSet);

         CDSet_Detail.First;
         while not CDSet_Detail.EOF do
         begin

            if (CDSet_Detail.FieldByName('CNSLT_END_CLS').AsString <> 'Y') and
               ((CDSet_Detail.FieldByName('AUTH_QTY').AsFloat
               - CDSet_Detail.FieldByName('CNSLT_SUM_QTY').AsFloat) <> 0) then
            begin

               CDSet3.Append;

               // 구매요구 공통 자료를 옮겨준다.
               CDSet3.FieldByName('A_CNSLT_CLS').AsString := 'M';
               CDSet3.FieldByName('A_DEPT_CD').AsString := S_DEPT_CD.Text;
               CDSet3.FieldByName('A_YR').AsString := COPY(DateToStr(DTP3.Date), 1, 4);
               CDSet3.FieldByName('A_OCC_WRK_DTE').AsString := DateToStr(DTP4.Date);
               case rg2.itemindex of
                  0: CDSet3.FieldByName('A_BUY_REQ_CLS').AsString := '1'; // 일반
                  1: CDSet3.FieldByName('A_BUY_REQ_CLS').AsString := '2'; // 단가
               end;
               case rg3.itemindex of
                  0: CDSet3.FieldByName('A_NAT_CLS').AsString := '1'; // 국내
                  1: CDSet3.FieldByName('A_NAT_CLS').AsString := '2'; // 국외
               end;
               case rg4.itemindex of
                  0: CDSet3.FieldByName('A_CONT_WAY_CD').AsString := '5'; // 수의계약
                  1: CDSet3.FieldByName('A_CONT_WAY_CD').AsString := '1'; // 총액입찰
               end;

               // 물품건수 와 합계금액은 sum list로 한다.
               CDSet3.FieldByName('A_BUY_REQ_DEPT').AsString := FieldByName('DEPT_CD').AsString; // 구매요구부서

               CDSet3.FieldByName('A_BUD_MONY_CD').AsString := ''; // 입찰 및 계약방법
               BdMonyNm.Text := '수의계약';

               CDSet3.FieldByName('A_ID').AsString := s_UserId;
               CDSet3.FieldByName('A_USER_DATE').AsString := DateToStr(DTP4.Date);

               // 명세
               CDSet3.FieldByName('B_ASSET_CLS').AsString := CDSet_Detail.FieldByName('ASSET_CLS').AsString;
               CDSet3.FieldByName('B_MTR_CD').AsString := CDSet_Detail.FieldByName('MTR_CD').AsString;
               CDSet3.FieldByName('B_MTR_SUBCD').AsString := CDSet_Detail.FieldByName('MTR_SUBCD').AsString;

               // 구매요구명세의 관리군
               CDSet3.FieldByName('B_CNSLT_GRP').AsString := CDSet_Detail.FieldByName('CNSLT_GRP').AsString;
               CDSet3.FieldByName('B_CASE_UNT').AsString := CDSet_Detail.FieldByName('CASE_UNT').AsString;
               CDSet3.FieldByName('B_CONV_QTY').AsString := CDSet_Detail.FieldByName('CONV_QTY').AsString;

               // 품의누계수량
               CDSet3.FieldByName('CNSLT_SUM_QTY').AsFloat := CDSet_Detail.FieldByName('CNSLT_SUM_QTY').AsFloat;

               // 승인수량 - 품의누계수량 >> 구매요구수량
               CDSet3.FieldByName('B_BUY_REQ_QTY').AsFloat := CDSet_Detail.FieldByName('AUTH_QTY').AsFloat
                  - CDSet_Detail.FieldByName('CNSLT_SUM_QTY').AsFloat;

               // 승인수량 - 품의누계수량 >> 품의수량
               CDSet3.FieldByName('B_CONSULT_QTY').AsFloat := CDSet_Detail.FieldByName('AUTH_QTY').AsFloat
                  - CDSet_Detail.FieldByName('CNSLT_SUM_QTY').AsFloat;

               CDSet3.FieldByName('B_CNSLT_PRC').AsString := CDSet_Detail.FieldByName('MAYB_PRC').AsString;

               CDSet3.FieldByName('B_CNSLT_MONY').AsString := CDSet_Detail.FieldByName('MONY').AsString;

               CDSet3.FieldByName('B_BUY_REQ_NO').AsString := CDSet_Detail.FieldByName('BUY_CLS').AsString
                  + ConCatDept(CDSet_Detail.FieldByName('DEPT_CD').AsString)
                  + CDSet_Detail.FieldByName('YR').AsString
                  + CDSet_Detail.FieldByName('SEQ').AsString;
               CDSet3.FieldByName('B_ACPTNO').AsString := FieldByName('ACPTNO').AsString;
               CDSet3.FieldByName('C_MTR_NM_KOR').AsString := CDSet_Detail.FieldByName('MTR_NM_KOR').AsString;
               CDSet3.FieldByName('C_SZ').AsString := CDSet_Detail.FieldByName('SZ').AsString;
               CDSet3.FieldByName('C_UNT').AsString := CDSet_Detail.FieldByName('UNT').AsString;
               CDSet3.FieldByName('C_ACCT_CD').AsString := CDSet_Detail.FieldByName('ACCT_CD').AsString;
               CDSet3.FieldByName('StateFlag1').AsString := 'I';

               if Dup_check(DataSet.FieldByName('ACPTNO').AsString,
                  CDSet_Detail.FieldByName('ASSET_CLS').AsString,
                  CDSet_Detail.FieldByName('MTR_CD').AsString,
                  CDSet_Detail.FieldByName('MTR_SUBCD').AsString) then
               begin
                  CDSet_Detail.Next;
                  Continue;
               end;

               if Sender = bbtChoice then
               begin
                  if i = 0 then
                  begin
                     ST5.Caption := FieldByName('DEPT_CD').AsString; // 부서 코드
                     ST6.Caption := FieldByName('DEPT_NM').AsString; // 부서 명
                     W_EXP_NM := trim(CDSet_Detail.FieldByName('MTR_NM_KOR').AsString);
                  end;
               end;

               if ST5.Caption <> FieldByName('DEPT_CD').AsString then
               begin
                  ShowMessage('선택하신 자료가 구매요구부서가 틀립니다.');
                  CDSet3.Cancel;
                  CDSet_Detail.Next;
                  Continue;
               end;

               if Sender = bbtChoice then
               begin

                  if i <> 0 then
                     ED4.Text := copy(W_EXP_NM + '외 ' + IntToStr(i) + '종', 1, 50)
                  else
                     ED4.Text := copy(W_EXP_NM, 1, 50);
               end;

               inc(i);                            // 번호 증가
               CDSet3.FieldByName('B_LINE_NO').AsInteger := i; // line_no

               // 저장된 품의 자료를 조회하여 편집중인지 여부..
               // 추가선택을 클릭했을때만...
               // 저장시 추가자료만 구분하여 처리하기위하여..
               if Sender = bbtChoiceAppend then
                  CDSet3.FieldByName('StateFlag2').AsString := '1';

               CDSet3.Post;
            end;                                  // if not y end

            CDSet_Detail.Next;
         end;                                     // while detail end

         Next;                                    // 선택 y이면서 다음.
      end;                                        // While 1 end

      EnableControls;

      (*2004-07-14 선택처리후 품의상태 설정한 filter문이 해제되는 오류 수정(선택한것들만 나타나게 변경) *)
      Filtered := False;
      Filter := lsOldFilter;
      Filtered := True;

      if dataset.BookmarkValid(oldpos) then
         GotoBookMark(oldpos);

      FreeBookMark(oldpos);
   end;                                           // with end
end;

function TGE3103S0.Dup_check(sAcptno, sAssetCls, sMtrCd, sSubCd: string): Boolean;
begin
   // 현재 선택 버튼 클릭 시 cdset3 false and true하므로 의미가 없음.
     // 품의등록에서 dup을 점검한다.
   CDSet_Cloned.Clone(CDSet3);                    // 새로운 DataSet을 생성, 커서를 가짐.

   Result := False;

   // B_로 시작되는 FIELD는 CDSet_Cloned의 field임.
   if CDSet_Cloned.Locate('B_ACPTNO;B_ASSET_CLS;B_MTR_CD;B_MTR_SUBCD',
      VarArrayOf([sAcptno, sAssetCls, sMtrCd, sSubCd]), []) then
   begin

      CDSet3.Cancel;                              // record를 삭제
      dbgd1.SelectedIndex := 0;                   // 커서의 위치를 맨앞으로 이동

      ShowMessage(' 접수번호 ' + sAcptno + '의 물품코드 ' + sMtrCd + ' 자료가 품의등록에 이미 존재합니다.' + #13 +
         ' 해당 물품은 요구수량을 참고하여 수량을 수정하여 주시기 바랍니다.');

      Result := True;
   end;
end;

procedure TGE3103S0.dbgd1TitleClick(Column: TColumn);
begin
   {
      if DS1.DataSet = CDSet1 then
         begin
           if dbgd1.SelectedIndex = 1 then
           CDSet1.IndexFieldNames := 'ACPT_NO1;ACPT_NO2'
           else
           CDSet1.IndexFieldNames := Column.FieldName;
         end
         else
      if DS1.DataSet = CDSet2 then
         begin
           if dbgd1.SelectedIndex = 1 then
           CDSet2.IndexFieldNames := 'ACPT_NO1;ACPT_NO2'
           else
           CDSet2.IndexFieldNames := Column.FieldName;
         end;
    }

end;

procedure TGE3103S0.DBSumList1SumListChanged(Sender: TObject);
begin
   if CDSet3.Active then
   begin
      // 합계금액
    stTot_mony.Caption := format('%m',[DBSumList1.SumCollection.items[0].SumValue]);
    stMtr_cnt.Caption  := IntToStr(CDSet3.RecordCount);
   end;

end;

procedure TGE3103S0.spb1Click(Sender: TObject);
begin
   // 전체 선택 시 set한다.
   CDSet3.First;
   while not CDSet3.EOF do
   begin
      CDSet3.Edit;
      CDSet3.FieldByName('StateFlag').AsString := 'Y';
      CDSet3.Next;
   end;
   CDSet3.First;

   spb1.Visible := False;
   spb0.Visible := True;
end;

procedure TGE3103S0.spb0Click(Sender: TObject);
begin
   // 전체 선택 내용을 취소
   CDSet3.First;
   while not CDSet3.EOF do
   begin
      CDSet3.Edit;
      CDSet3.FieldByName('StateFlag').AsString := '';
      CDSet3.Next;
   end;
   CDSet3.First;

   spb1.Visible := True;
   spb0.Visible := False;

end;

procedure TGE3103S0.dbgd1CellClick(Column: TColumn);
begin
   case dbgd1.SelectedIndex of
      0:                                          // 품의완료가 y인지 점검한다.
         begin
            if CDSet1.Active = True then
            begin
               if (CDSet1.FieldByName('StateFlag').AsString = 'Y') and
                  (CDSet1.FieldByName('CNSLT_END_CLS').AsString = 'Y') then
                  ShowMessage('품의가 완료된 자료라 선택이 불 가능 합니다');
            end;
         end;
   end;
end;

procedure TGE3103S0.bbtNewClick(Sender: TObject);
begin
   W_NEW := 'Yes';
end;

procedure TGE3103S0.bbtSaveClick(Sender: TObject);
begin

   if CDSet3.Active = False then
      Exit;                                       //2004-07-14

   if CDSet3.RecordCount = 0 then
      Exit;                                       //2004-07-14

   ShowWait(2);                                   // 작업 중 판넬을 보여준다(저장 중)
   Application.ProcessMessages;

   try
      if W_NEW = 'Add' then
         InsertOrUpdate_rtn
      else
         if W_NEW = 'Yes' then
         Insert_rtn
      else
         Update_rtn;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3103S0.Update_rtn;
var
   i, rv: integer;

   sum, amt, qty: Double;

   ROW_CNT, CNSLT_CLS, DEPT_CD, YR, SEQ, OCC_WRK_DTE, EXP_NM, PURPOSE, REM,
      CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, BUD_MONY_CD, ID, USER_DATE: string;

   CASE_UNT, LINE_NO, StateFlag1, CONV_QTY, CNSLT_GRP, CONSULT_QTY, CNSLT_PRC,
      CNSLT_MONY, BUY_CLS, BUY_DEPT_CD, BUY_YR, BUY_SEQ, CNSLT_SUM_QTY,
      CNSLT_END_CLS, CNSLT_NO, ASSET_CLS, MTR_CD, MTR_SUBCD: Variant;
begin
   with CDSet3 do
   begin
      DisableControls;

      First;                                      // 잘못 입력된 내용을 취소 하는 routine
      while not Eof do
      begin
         if Trim(FieldByName('B_ACPTNO').AsString) = '' then
            Cancel;

         Next;
      end;                                        // CDSet3 Cancel

      First;

      ROW_CNT := IntToStr(RecordCount);
      MTR_CNT := IntToStr(RecordCount);

      BUD_MONY_CD := BdMonyNm.Text;

      CNSLT_CLS := ST3.Caption;                   // 품의구분
      DEPT_CD := ST4.Text;                        // 품의부서
      YR := SE2.Text;                             // 품의년도
      SEQ := ed_seq.Text;
      OCC_WRK_DTE := DateToStr(DTP3.Date);        // 품의일자
      EXP_NM := ED4.Text;                         // 건명
      PURPOSE := ED5.Text;                        // 용도
      REM := Memo1.Text;                          // 비고
      case rg4.itemindex of                       // 계약방법
         0: CONT_WAY_CD := '5';                   // 수의
         1: CONT_WAY_CD := '1';                   // 초기치로 1
      end;
      case rg3.itemindex of                       // 국적구분
         0: NAT_CLS := '1';                       // 국내(내자)
         1: NAT_CLS := '2';                       // 국외(외자)
      end;

      ID := s_UserId;
      USER_DATE := DateToStr(DTP4.Date);

      CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_GRP := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONSULT_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag1 := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      BUY_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_DEPT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_YR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_SEQ := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      CNSLT_SUM_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_END_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      sum := 0;
      amt := 0;
      qty := 0;

      for i := 0 to RecordCount - 1 do
      begin
         CASE_UNT[i] := FieldByName('B_CASE_UNT').AsString;
         CONV_QTY[i] := FieldByName('B_CONV_QTY').AsString;
         CNSLT_GRP[i] := FieldByName('B_CNSLT_GRP').AsString;
         CONSULT_QTY[i] := FieldByName('B_CONSULT_QTY').AsString;
         CNSLT_PRC[i] := FieldByName('B_CNSLT_PRC').AsString;

         amt := FieldByName('B_CONSULT_QTY').AsFloat
            * FieldByName('B_CNSLT_PRC').AsFloat;

         CNSLT_MONY[i] := FloatToStr(amt);

         LINE_NO[i] := FieldByName('B_LINE_NO').AsString;
         StateFlag1[i] := FieldByName('StateFlag1').AsString;

         // 예전 구매번호를 찾을수 있게 set
         if (COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 1) = '7')
            or (COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 1) = '8')
            or (COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 1) = '9') then
         begin
            BUY_CLS[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
            BUY_DEPT_CD[i] := FieldByName('A_BUY_REQ_DEPT').AsString;

            if COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 1) = '7' then
               BUY_YR[i] := '1997'
            else
               if COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 1) = '8' then
               BUY_YR[i] := '1998'
            else
               if COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 1) = '9' then
               BUY_YR[i] := '1999';

            BUY_SEQ[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 3, 5);
         end
         else
         begin
            BUY_CLS[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
            BUY_DEPT_CD[i] := DeleteBar(COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 5));
            BUY_YR[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 7, 4);
            BUY_SEQ[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 11, 5);
         end;

         qty := FieldByName('CNSLT_SUM_QTY').AsFloat
            + FieldByName('B_CONSULT_QTY').AsFloat;
         CNSLT_SUM_QTY[i] := FloatToStr(qty);

         // 품의누계수량과 승인수량이 같은지 점검한다.
         with CDSet_Detail1 do
         begin
            Active := False;
            //ge0_d_01.sql geb_sel_GEBRDEST_03:
            SQL.Clear;
            SQL.Text := ' select AUTH_QTY,                     '
               + '        CNSLT_SUM_QTY,                '
               + '        isnull(CNSLT_END_CLS, ''N'') CNSLT_END_CLS'
               + '   from GEBRDEST                      '
               + '  where ASSET_CLS = :I_ASSET_CLS      '
               + '    and MTR_CD    = :I_MTR_CD         '
               + '    and MTR_SUBCD = :I_MTR_SUBCD      '
               + '    and BUY_CLS   = :I_BUY_CLS        '
               + '    and DEPT_CD   = :I_DEPT_CD        '
               + '    and YR        = :I_YR             '
               + '    and SEQ       = :I_SEQ            ';

            parameters.ParamByName('I_ASSET_CLS').Value
               := CDSet3.FieldByName('B_ASSET_CLS').AsString;
            parameters.ParamByName('I_MTR_CD').Value
               := CDSet3.FieldByName('B_MTR_CD').AsString;
            parameters.ParamByName('I_MTR_SUBCD').Value
               := CDSet3.FieldByName('B_MTR_SUBCD').AsString;
            parameters.ParamByName('I_BUY_CLS').Value
               := COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
            parameters.ParamByName('I_DEPT_CD').Value
               := DeleteBar(COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 2, 5));
            parameters.ParamByName('I_YR').Value
               := COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 7, 4);
            parameters.ParamByName('I_SEQ').Value
               := StrToIntDef(COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 11, 5), 0);

            Active := True;

            if CDSet_Detail1.RecordCount <> 0 then
            begin                                 // 구매요구에서 누계수량을 읽어서 차감 한 수량을 가진다.
               if FieldByName('AUTH_QTY').AsFloat = qty then
                  CNSLT_END_CLS[i] := 'Y'
               else
                  CNSLT_END_CLS[i] := 'N';
            end;
            Active := False;
         end;                                     //  with CDSet_Detail1 do end

         CNSLT_NO[i] := FieldByName('A_CNSLT_CLS').AsString
            + ConCatDept(FieldByName('A_DEPT_CD').AsString)
            + FieldByName('A_YR').AsString
            + FieldByName('A_SEQ').AsString;
         ASSET_CLS[i] := FieldByName('B_ASSET_CLS').AsString;
         MTR_CD[i] := FieldByName('B_MTR_CD').AsString;
         MTR_SUBCD[i] := FieldByName('B_MTR_SUBCD').AsString;

         sum := sum + FieldByName('B_CNSLT_MONY').AsFloat;
         Next;
      end;                                        // for end
      EnableControls;
   end;                                           // with end

   TOT_MONY := FloatToStr(sum);

   //품의대상선택/품의등록을 명세UPDATE하고    공통을 UPDATE한다.
   rv := ge0_t_01_027(ROW_CNT, CASE_UNT, CONV_QTY, CNSLT_GRP, CONSULT_QTY,
      CNSLT_PRC, CNSLT_MONY, CNSLT_CLS, DEPT_CD, YR, SEQ,
      LINE_NO, StateFlag1, OCC_WRK_DTE, EXP_NM, PURPOSE, REM,
      CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, BUD_MONY_CD, ID,
      USER_DATE, BUY_CLS, BUY_DEPT_CD, BUY_YR, BUY_SEQ,
      CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, ASSET_CLS, MTR_CD,
      MTR_SUBCD);

   if rv <= 0 then
      showmessage('변경 작업이 되지 않았습니다.')
   else
   begin
      showmessage('성공적으로 변경 되었습니다.');
      FlagClear(CDSet3, 'StateFlag');
      FlagClear(CDSet3, 'StateFlag1');
   end;
end;

procedure TGE3103S0.Insert_rtn;
var
   i, rv, count: integer;

   sum: Double;

   ROW_CNT, CNSLT_CLS, DEPT_CD, DEPT_CD_BAR, YR, OCC_WRK_DTE, EXP_NM, PURPOSE, EXP_NM_TEMP,
      REM, BUY_REQ_CLS, CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, CONT_END_CLS,
      CNSLT_REG_CLS, CONT_MTR_CNT, BUY_REQ_DEPT, BUD_MONY_CD, ID, USER_DATE: string;

   LINE_NO, CNSLT_CLS_CD, CNSLT_GRP, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT,
      CONV_QTY, CONSULT_QTY, CNSLT_PRC, CNSLT_MONY, BUY_REQ_NO, CONT_NO, ACPTNO,
      BUY_REQ_QTY, BID_NO, RE_CNSLT_YN, B_BID_NO, LOW_APP_MONY, StateFlag1, BUY_CLS,
      BUY_DEPT_CD, BUY_YR, BUY_SEQ, CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, MTR_NM: Variant;
begin
   with CDSet3 do
   begin
      DisableControls;

      First;                                      // 잘못 입력된 내용을 취소 하는 routine
      while not Eof do
      begin
         if Trim(FieldByName('B_ACPTNO').AsString) = '' then
            Cancel;

         Next;
      end;                                        // CDSet3 Cancel

      BUD_MONY_CD := BdMonyNm.Text;

      First;
      CNSLT_CLS := ST3.Caption;                   // 품의구분
      DEPT_CD := ST4.Text;                        // 품의부서
      DEPT_CD_BAR := ConCatDept(ST4.Text);
      YR := SE2.Text;                             // 품의년도
      OCC_WRK_DTE := DateToStr(DTP3.Date);        // 품의일자

      EXP_NM := ED4.Text;                         // 건명

      PURPOSE := ED5.Text;                        // 용도
      REM := Memo1.Text;                          // 비고
      case rg2.itemindex of                       // 구매요구구분
         0: BUY_REQ_CLS := '1';                   // 일반
         1: BUY_REQ_CLS := '2';                   // 단가
      end;
      case rg3.itemindex of                       // 국적구분
         0: NAT_CLS := '1';                       // 국내(내자)
         1: NAT_CLS := '2';                       // 국외(외자)
      end;
      case rg4.itemindex of                       // 계약방법
         0: CONT_WAY_CD := '5';                   // 수의
         1: CONT_WAY_CD := '1';                   // 초기치로 1
      end;
      CONT_END_CLS := '';                         // 계약완료구분
      CONT_MTR_CNT := '0';                        // 계약완료수량
      BUY_REQ_DEPT := ST5.Caption;                // 구매요구부서

      ID := s_UserId;
      USER_DATE := DateToStr(DTP4.Date);

      LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_GRP := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONSULT_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_REQ_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONT_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      ACPTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_REQ_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BID_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      RE_CNSLT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      B_BID_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      LOW_APP_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag1 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_DEPT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_YR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_SEQ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_SUM_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_END_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      MTR_NM := VarArrayCreate([0, RecordCount - 1], VarOleStr); //2003.10.10

      sum := 0;
      count := 0;                                 // 품의대상에서 선택된 내용 만 count
      i := 0;
      First;
      while not Eof do
      begin
         if (FieldByName('StateFlag').AsString = 'Y')
            and (FieldByName('StateFlag1').AsString = 'I') then
         begin
            CNSLT_CLS_CD[i] := FieldByName('B_CNSLT_CLS_CD').AsString;
            CNSLT_GRP[i] := FieldByName('B_CNSLT_GRP').AsString;
            ASSET_CLS[i] := FieldByName('B_ASSET_CLS').AsString;
            MTR_CD[i] := FieldByName('B_MTR_CD').AsString;
            MTR_SUBCD[i] := FieldByName('B_MTR_SUBCD').AsString;
            CASE_UNT[i] := FieldByName('B_CASE_UNT').AsString;
            CONV_QTY[i] := FieldByName('B_CONV_QTY').AsString;
            if FieldByName('B_CONSULT_QTY').AsFloat > FieldByName('B_BUY_REQ_QTY').AsFloat then
            begin
               Showmessage(FieldByName('B_MTR_CD').AsString +
                  FieldByName('B_MTR_SUBCD').AsString +
                  ' 품의수량이 요구수량보다 큽니다!!');
               Exit;
            end;
            CONSULT_QTY[i] := FieldByName('B_CONSULT_QTY').AsString;
            CNSLT_PRC[i] := FieldByName('B_CNSLT_PRC').AsString;
            // tab or return을 누르지 않은 경우
            CNSLT_MONY[i] := FieldByName('B_CONSULT_QTY').AsFloat
               * FieldByName('B_CNSLT_PRC').AsFloat;
            sum := sum
               + (FieldByName('B_CONSULT_QTY').AsFloat *
               FieldByName('B_CNSLT_PRC').AsFloat);
            BUY_REQ_NO[i] := FieldByName('B_BUY_REQ_NO').AsString;
            CONT_NO[i] := FieldByName('B_CONT_NO').AsString;
            ACPTNO[i] := FieldByName('B_ACPTNO').AsString;
            BUY_REQ_QTY[i] := FieldByName('B_BUY_REQ_QTY').AsString;
            B_BID_NO[i] := '';
            BID_NO[i] := FieldByName('B_BID_NO').AsString;
            RE_CNSLT_YN[i] := FieldByName('B_RE_CNSLT_YN').AsString;
            LOW_APP_MONY[i] := FieldByName('B_LOW_APP_MONY').AsString;
            StateFlag1[i] := FieldByName('StateFlag1').AsString;
            // 구매요구자산의 공통과 명세에 update
            BUY_CLS[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
            BUY_DEPT_CD[i] := DeleteBar(COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 5));
            BUY_YR[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 7, 4);
            BUY_SEQ[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 11, 5);
            CNSLT_SUM_QTY[i] := FieldByName('CNSLT_SUM_QTY').AsFloat
               + FieldByName('B_CONSULT_QTY').AsFloat;
            if FieldByName('B_CONSULT_QTY').AsFloat = FieldByName('B_BUY_REQ_QTY').AsFloat then
               CNSLT_END_CLS[i] := 'Y'            // 요구수량을 전부 품의 시
            else
               CNSLT_END_CLS[i] := 'N';           // 일부 품의 시

            //2003.10.11 kds
            MTR_NM[i] := FieldByName('C_MTR_NM_KOR').AsString;
            EXP_NM_TEMP := MTR_NM[0];
            //2003.10.11 kds

            CNSLT_NO[i] := '';                    // 구매요구번호에 품의번호를 set
            count := count + 1;
            LINE_NO[i] := IntToStr(count);
            inc(i);
         end;
         Next;                                    // 다음자료를 Query한다.
      end;                                        // while not Eof do

      //2003.10.11 kds
      if (count - 1) <> 0 then
         EXP_NM := copy(EXP_NM_TEMP + '외 ' + IntToStr(count - 1) + '종', 1, 50)
      else
         EXP_NM := copy(EXP_NM_TEMP, 1, 50);
      //2003.10.11 kds

      EnableControls;
   end;                                           // with end

   ROW_CNT := IntToStr(count);
   MTR_CNT := IntToStr(count);

   TOT_MONY := FloatToStr(sum);

   // 품의서 등록구분 (1: 500 이상, 2는 500 이하)
   if sum > 4999999 then
      CNSLT_REG_CLS := '1'
   else
      CNSLT_REG_CLS := '2';                       // 500이하 시는 계약 통지서와 품의서를
   // 같이 출력한다.

   if count > 0 then
   begin
      //품의대상선택/품의(INSERT)
      rv := ge0_t_01_024(ROW_CNT, CNSLT_CLS, DEPT_CD, DEPT_CD_BAR, YR,
         OCC_WRK_DTE, EXP_NM, PURPOSE, REM, BUY_REQ_CLS,
         CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, CONT_END_CLS,
         CNSLT_REG_CLS, CONT_MTR_CNT, BUY_REQ_DEPT, BUD_MONY_CD,
         ID, USER_DATE, LINE_NO, CNSLT_CLS_CD, CNSLT_GRP,
         ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY,
         CONSULT_QTY, CNSLT_PRC, CNSLT_MONY, BUY_REQ_NO, CONT_NO,
         ACPTNO, BUY_REQ_QTY, BID_NO, RE_CNSLT_YN, B_BID_NO,
         LOW_APP_MONY, StateFlag1, BUY_CLS, BUY_DEPT_CD, BUY_YR,
         BUY_SEQ, CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO);
   end
   else
   begin
      ShowMessage('선택하신 자료가 없습니다');
      exit;
   end;

   if rv <= 0 then
      showmessage('추가작업이 되지 않았습니다.')
   else
   begin
      ed_seq.Text := IntToStr(rv);                // 새로운 seq부여
      showmessage('성공적으로 추가되었습니다.');
      FlagClear(CDSet3, 'StateFlag');
      FlagClear(CDSet3, 'StateFlag1');
      W_NEW := ' ';

      bbtCont.Enabled := True;
      bbtBid_Choice.Enabled := True;
      bbtBid_Med.Enabled := True;

      bbtFind1Click(bbtSave);                     //2003.10.11 kds
   end;
end;

procedure TGE3103S0.InsertOrUpdate_rtn;
var
   i, rv, count: integer;

   sum: Double;

   ROW_CNT, CNSLT_CLS, DEPT_CD, DEPT_CD_BAR, YR, SEQ, OCC_WRK_DTE, EXP_NM, PURPOSE, EXP_NM_TEMP,
      REM, BUY_REQ_CLS, CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, CONT_END_CLS,
      CNSLT_REG_CLS, CONT_MTR_CNT, BUY_REQ_DEPT, BUD_MONY_CD, ID, USER_DATE: string;

   LINE_NO, CNSLT_CLS_CD, CNSLT_GRP, ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT,
      CONV_QTY, CONSULT_QTY, CNSLT_PRC, CNSLT_MONY, BUY_REQ_NO, CONT_NO, ACPTNO,
      BUY_REQ_QTY, BID_NO, RE_CNSLT_YN, B_BID_NO, LOW_APP_MONY, StateFlag1, StateFlag2, BUY_CLS,
      BUY_DEPT_CD, BUY_YR, BUY_SEQ, CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, MTR_NM: Variant;
begin
   with CDSet3 do
   begin
      DisableControls;

      First;                                      // 잘못 입력된 내용을 취소 하는 routine
      while not Eof do
      begin
         if Trim(FieldByName('B_ACPTNO').AsString) = '' then
            Cancel;

         Next;
      end;                                        // CDSet3 Cancel

      BUD_MONY_CD := BdMonyNm.Text;

      First;
      CNSLT_CLS := ST3.Caption;                   // 품의구분
      DEPT_CD := ST4.Text;                        // 품의부서
      DEPT_CD_BAR := ConCatDept(ST4.Text);
      YR := SE2.Text;                             // 품의년도
      SEQ := Trim(ed_seq.Text);                   // 일련번호
      OCC_WRK_DTE := DateToStr(DTP3.Date);        // 품의일자

      EXP_NM := ED4.Text;                         // 건명

      PURPOSE := ED5.Text;                        // 용도
      REM := Memo1.Text;                          // 비고
      case rg2.itemindex of                       // 구매요구구분
         0: BUY_REQ_CLS := '1';                   // 일반
         1: BUY_REQ_CLS := '2';                   // 단가
      end;
      case rg3.itemindex of                       // 국적구분
         0: NAT_CLS := '1';                       // 국내(내자)
         1: NAT_CLS := '2';                       // 국외(외자)
      end;
      case rg4.itemindex of                       // 계약방법
         0: CONT_WAY_CD := '5';                   // 수의
         1: CONT_WAY_CD := '1';                   // 초기치로 1
      end;
      CONT_END_CLS := '';                         // 계약완료구분
      CONT_MTR_CNT := '0';                        // 계약완료수량
      BUY_REQ_DEPT := ST5.Caption;                // 구매요구부서

      ID := s_UserId;
      USER_DATE := DateToStr(DTP4.Date);

      LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_GRP := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CASE_UNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONV_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONSULT_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_PRC := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_REQ_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CONT_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      ACPTNO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_REQ_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BID_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      RE_CNSLT_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      B_BID_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      LOW_APP_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag1 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      StateFlag2 := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_DEPT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_YR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      BUY_SEQ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_SUM_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_END_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
      CNSLT_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);

      MTR_NM := VarArrayCreate([0, RecordCount - 1], VarOleStr); //2003.10.10

      sum := 0;
      count := 0;                                 // 품의대상에서 선택된 내용 만 count
      i := 0;
      First;
      while not Eof do
      begin
         if (FieldByName('StateFlag').AsString = 'Y') then
         begin
            CNSLT_CLS_CD[i] := FieldByName('B_CNSLT_CLS_CD').AsString;
            CNSLT_GRP[i] := FieldByName('B_CNSLT_GRP').AsString;
            ASSET_CLS[i] := FieldByName('B_ASSET_CLS').AsString;
            MTR_CD[i] := FieldByName('B_MTR_CD').AsString;
            MTR_SUBCD[i] := FieldByName('B_MTR_SUBCD').AsString;
            CASE_UNT[i] := FieldByName('B_CASE_UNT').AsString;
            CONV_QTY[i] := FieldByName('B_CONV_QTY').AsString;
            if FieldByName('B_CONSULT_QTY').AsFloat > FieldByName('B_BUY_REQ_QTY').AsFloat then
            begin
               Showmessage(FieldByName('B_MTR_CD').AsString +
                  FieldByName('B_MTR_SUBCD').AsString +
                  ' 품의수량이 요구수량보다 큽니다!!');
               Exit;
            end;
            CONSULT_QTY[i] := FieldByName('B_CONSULT_QTY').AsString;
            CNSLT_PRC[i] := FieldByName('B_CNSLT_PRC').AsString;
            // tab or return을 누르지 않은 경우
            CNSLT_MONY[i] := FieldByName('B_CONSULT_QTY').AsFloat
               * FieldByName('B_CNSLT_PRC').AsFloat;
            sum := sum
               + (FieldByName('B_CONSULT_QTY').AsFloat *
               FieldByName('B_CNSLT_PRC').AsFloat);
            BUY_REQ_NO[i] := FieldByName('B_BUY_REQ_NO').AsString;
            CONT_NO[i] := FieldByName('B_CONT_NO').AsString;
            ACPTNO[i] := FieldByName('B_ACPTNO').AsString;
            BUY_REQ_QTY[i] := FieldByName('B_BUY_REQ_QTY').AsString;
            B_BID_NO[i] := '';
            BID_NO[i] := FieldByName('B_BID_NO').AsString;
            RE_CNSLT_YN[i] := FieldByName('B_RE_CNSLT_YN').AsString;
            LOW_APP_MONY[i] := FieldByName('B_LOW_APP_MONY').AsString;
            StateFlag1[i] := FieldByName('StateFlag1').AsString;
            StateFlag2[i] := FieldByName('StateFlag2').AsString;
            // 구매요구자산의 공통과 명세에 update
            BUY_CLS[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
            BUY_DEPT_CD[i] := DeleteBar(COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 5));
            BUY_YR[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 7, 4);
            BUY_SEQ[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 11, 5);
            CNSLT_SUM_QTY[i] := FieldByName('CNSLT_SUM_QTY').AsFloat
               + FieldByName('B_CONSULT_QTY').AsFloat;
            if FieldByName('B_CONSULT_QTY').AsFloat = FieldByName('B_BUY_REQ_QTY').AsFloat then
               CNSLT_END_CLS[i] := 'Y'            // 요구수량을 전부 품의 시
            else
               CNSLT_END_CLS[i] := 'N';           // 일부 품의 시

            //2003.10.11 kds
            MTR_NM[i] := FieldByName('C_MTR_NM_KOR').AsString;
            EXP_NM_TEMP := MTR_NM[0];
            //2003.10.11 kds

            CNSLT_NO[i] := '';                    // 구매요구번호에 품의번호를 set
            count := count + 1;
            LINE_NO[i] := FieldByName('B_LINE_NO').AsString;
            inc(i);
         end;
         Next;                                    // 다음자료를 Query한다.
      end;                                        // while not Eof do

      //2003.10.11 kds
      if (count - 1) <> 0 then
         EXP_NM := copy(EXP_NM_TEMP + '외 ' + IntToStr(count - 1) + '종', 1, 50)
      else
         EXP_NM := copy(EXP_NM_TEMP, 1, 50);
      //2003.10.11 kds

      EnableControls;
   end;                                           // with end

   ROW_CNT := IntToStr(count);
   MTR_CNT := IntToStr(count);

   TOT_MONY := FloatToStr(sum);

   // 품의서 등록구분 (1: 500 이상, 2는 500 이하)
   if sum > 4999999 then
      CNSLT_REG_CLS := '1'
   else
      CNSLT_REG_CLS := '2';                       // 500이하 시는 계약 통지서와 품의서를
   // 같이 출력한다.

   if count > 0 then
   begin
      //품의대상선택/품의(APPEND)
      rv := ge0_t_01_024Append(ROW_CNT, CNSLT_CLS, DEPT_CD, DEPT_CD_BAR, YR, SEQ,
         OCC_WRK_DTE, EXP_NM, PURPOSE, REM, BUY_REQ_CLS,
         CONT_WAY_CD, NAT_CLS, TOT_MONY, MTR_CNT, CONT_END_CLS,
         CNSLT_REG_CLS, CONT_MTR_CNT, BUY_REQ_DEPT, BUD_MONY_CD,
         ID, USER_DATE, LINE_NO, CNSLT_CLS_CD, CNSLT_GRP,
         ASSET_CLS, MTR_CD, MTR_SUBCD, CASE_UNT, CONV_QTY,
         CONSULT_QTY, CNSLT_PRC, CNSLT_MONY, BUY_REQ_NO, CONT_NO,
         ACPTNO, BUY_REQ_QTY, BID_NO, RE_CNSLT_YN, B_BID_NO,
         LOW_APP_MONY, StateFlag1, StateFlag2, BUY_CLS, BUY_DEPT_CD, BUY_YR,
         BUY_SEQ, CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO);
   end
   else
   begin
      ShowMessage('선택하신 자료가 없습니다');
      exit;
   end;

   if rv <= 0 then
      showmessage('추가작업이 되지 않았습니다.')
   else
   begin
      ed_seq.Text := IntToStr(rv);                // 새로운 seq부여
      showmessage('성공적으로 추가되었습니다.');
      FlagClear(CDSet3, 'StateFlag');
      FlagClear(CDSet3, 'StateFlag1');
      W_NEW := ' ';

      bbtCont.Enabled := True;
      bbtBid_Choice.Enabled := True;
      bbtBid_Med.Enabled := True;

      bbtFind1Click(bbtSave);                     //2003.10.11 kds
   end;
end;

procedure TGE3103S0.Delete_ReCnsltNo;
var
   CNSLT_CLS, DEPT_CD, YR, SEQ, BID_CLS1, DEPT_CD1, YR1, SEQ1: string;
   rv: integer;
begin

   Screen.Cursor := crHourGlass;

   CNSLT_CLS := Trim(ST3.Caption);
   DEPT_CD := Trim(ST4.Text);
   YR := Trim(SE2.Text);
   SEQ := Trim(ed_seq.Text);

   BID_CLS1 := Copy(CDSet3.FieldByName('A_RE_BID_NO').AsString, 1, 1);
   DEPT_CD1 := DeleteBar(Copy(CDSet3.FieldByName('A_RE_BID_NO').AsString, 2, 5));
   YR1 := Copy(CDSet3.FieldByName('A_RE_BID_NO').AsString, 7, 4);
   SEQ1 := Trim(Copy(CDSet3.FieldByName('A_RE_BID_NO').AsString, 11, 15));

   //재품의 한 것을 delete 한다.
   rv := ge0_t_01_049(CNSLT_CLS, DEPT_CD, YR, SEQ,
      BID_CLS1, DEPT_CD1, YR1, SEQ1);
   if rv <= 0 then
   begin
      Screen.Cursor := crDefault;
      MessageDlg('에러가 발생했습니다.!!', mtError, [mbOK], 0)
   end
   else
   begin
      Screen.Cursor := crDefault;
      MessageDlg('재품의번호 <' + CNSLT_CLS + ConCatDept(DEPT_CD) + YR + SEQ + '> 번이 삭제되었습니다.!!', mtInformation, [mbOK], 0);
      ED4.Text := '';
      ED5.Text := '';
      Memo1.Text := '';
      with CDSet3 do
      begin
         Active := False;
         SetQuery_CDSet3;
         parameters.ParamByName('I_CNSLT_CLS').Value := ST3.Caption;
         parameters.ParamByName('I_DEPT_CD').Value := ST4.Text;
         parameters.ParamByName('I_YR').Value := SE2.Text;
         parameters.ParamByName('I_SEQ').Value := '0';
         Active := True;
      end;
   end;
end;

procedure TGE3103S0.bbtDeleteClick(Sender: TObject);
var
   i, rv: integer;
   ROW_CNT: string;
   CNSLT_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   M_CNSLT_END_CLS: string;
   LINE_NO: Variant;
   CNSLT_SUM_QTY: Variant;
   CNSLT_END_CLS: Variant;
   CNSLT_NO: Variant;
   BUY_CLS: Variant;
   BUY_DEPT_CD: Variant;
   BUY_YR: Variant;
   BUY_SEQ: Variant;
   ASSET_CLS: Variant;
   MTR_CD: Variant;
   MTR_SUBCD: Variant;
begin
   CDSet_Dchk.Active := False;
   with CDSet_Dchk do
   begin
      //ge0_d_01.sql geb_sel_GEBIDDDT_11:
      SQL.clear;
      SQL.Text := ' select  BID_CLS,                       '
         + '         DEPT_CD,                       '
         + '         YR,                            '
         + '         SEQ                            '
         + '   from GEBIDDDT                        '
         + '  where                                 '
         + '        substring(CNSLT_NO,1,1)             = :I_CNSLT_CLS                    '
         + '    and rtrim(Str_replace(substring(CNSLT_NO,2,5), ''-'','''')) = :I_DEPT_CD  '
         + '    and substring(CNSLT_NO,7,4)             = :I_YR                           '
         + '    and substring(CNSLT_NO,11,5)            = :I_SEQ                          ';

      parameters.ParamByName('I_CNSLT_CLS').Value := Trim(ST3.Caption);
      parameters.ParamByName('I_DEPT_CD').Value := Trim(ST4.Text);
      parameters.ParamByName('I_YR').Value := Trim(SE2.Text);
      parameters.ParamByName('I_SEQ').Value := Trim(ed_seq.Text);
   end;
   CDSet_Dchk.Active := True;
   if CDSet_Dchk.RecordCount > 0 then
   begin
      MessageDlg('입찰번호 <' + CDSet_Dchk.FieldByName('BID_CLS').AsString
         + ConCatDept(CDSet_Dchk.FieldByName('DEPT_CD').AsString)
         + CDSet_Dchk.FieldByName('YR').AsString
         + CDSet_Dchk.FieldByName('SEQ').AsString + '> 번이 생성되어서 삭제할 수 없습니다.!!', mtInformation, [mbOK], 0);

      Exit;
   end;

   if Trim(CDSet3.FieldByName('A_RE_BID_NO').AsString) <> '' then
   begin
      //showmessage(CDSet3.FieldByName('A_RE_BID_NO').AsString);
      showmessage('재품의 삭제');
      {Delete_ReCnsltNo;}
      Exit;
   end;

   case MessageDlg('품의 번호를 삭제 하시겠습니까?',
      mtConfirmation, [mbYes, mbNo], 0) of
      mrNo: Exit;
   end;

   ShowWait(2);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try
      with CDSet3 do
      begin
         DisableControls;

         First;

         ROW_CNT := IntToStr(RecordCount);

         CNSLT_CLS := ST3.Caption;                // 품의구분
         DEPT_CD := ST4.Text;                     // 품의부서
         YR := SE2.Text;                          // 품의년도
         SEQ := ed_seq.Text;                      // 품의순번

         M_CNSLT_END_CLS := '';

         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CNSLT_SUM_QTY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CNSLT_END_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CNSLT_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BUY_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BUY_DEPT_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BUY_YR := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BUY_SEQ := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         ASSET_CLS := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MTR_SUBCD := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         for i := 0 to RecordCount - 1 do
         begin
            if Trim(FieldByName('B_CONT_NO').AsString) <> '' then
            begin
               HideWait;
               ShowMessage(FieldByName('B_CONT_NO').AsString +
                  '에 이미 계약된 내용입니다.(삭제불가)');
               EnableControls;
               Exit;
            end;

            LINE_NO[i] := FieldByName('B_LINE_NO').AsString;
            CNSLT_SUM_QTY[i] := FieldByName('CNSLT_SUM_QTY').AsString;

            if FieldByName('CNSLT_SUM_QTY').AsFloat = 0 then
               CNSLT_END_CLS[i] := ''
            else
               CNSLT_END_CLS[i] := 'N';
            CNSLT_NO[i] := '';

            // 예전구매번호를 찾을수 있게 set
            BUY_CLS[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
            BUY_DEPT_CD[i] := DeleteBar(COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 5));
            BUY_YR[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 7, 4);
            BUY_SEQ[i] := COPY((FieldByName('B_BUY_REQ_NO').AsString), 11, 5);
            ASSET_CLS[i] := FieldByName('B_ASSET_CLS').AsString;
            MTR_CD[i] := FieldByName('B_MTR_CD').AsString;
            MTR_SUBCD[i] := FieldByName('B_MTR_SUBCD').AsString;

            Next;                                 // 다음자료를 Query한다.
         end;                                     // for end

         //품의대상선택/품의등록을 DELETE하고  구매요구를 UPDATE
         rv := ge0_t_01_025(ROW_CNT, CNSLT_CLS, DEPT_CD, YR, SEQ, M_CNSLT_END_CLS,
            LINE_NO, CNSLT_SUM_QTY, CNSLT_END_CLS, CNSLT_NO, BUY_CLS,
            BUY_DEPT_CD, BUY_YR, BUY_SEQ, ASSET_CLS, MTR_CD,
            MTR_SUBCD);

         if rv <= 0 then
         begin
            HideWait;
            showmessage('삭제 작업이 되지 않았습니다.');
            EnableControls;
            Exit;
         end
         else
         begin
            HideWait;
            showmessage('성공적으로 삭제 되었습니다.');
            EnableControls;
            ED4.Text := '';
            ED5.Text := '';
            Memo1.Text := '';
            with CDSet3 do
            begin
               Active := False;
               SetQuery_CDSet3;
               parameters.ParamByName('I_CNSLT_CLS').Value := ST3.Caption;
               parameters.ParamByName('I_DEPT_CD').Value := ST4.Text;
               parameters.ParamByName('I_YR').Value := SE2.Text;
               parameters.ParamByName('I_SEQ').Value := 0;

               Active := True;
            end;
            Exit;
         end;
      end;                                        // with end

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3103S0.bbtFind1Click(Sender: TObject);
begin
   Screen.Cursor := crHourGlass;
   try

   // 품의 번호로 조회 하여 자료를 가져올 때.
   stTot_mony.Caption := formatfloat('#,##0', 0);
   stMtr_cnt.Caption := FloatToStr(0);

   if Sender = bbtFind1 then
      ShowWait(1);                                // 작업 중 판넬을 보여준다(저장 중)
   Application.ProcessMessages;

   try
      with CDSet3 do
      begin
         Active := False;
         SetQuery_CDSet3;
         parameters.ParamByName('I_CNSLT_CLS').Value := ST3.Caption;
         parameters.ParamByName('I_DEPT_CD').Value := ST4.Text;
         parameters.ParamByName('I_YR').Value := SE2.Text;
         parameters.ParamByName('I_SEQ').Value := StrToIntdef(ed_seq.Text, 0);

         Active := True;
      end;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      if Sender = bbtFind1 then
         HideWait;                                // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;

   TstringGrid(dbgd1).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
   TstringGrid(dbgd2).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.

   if CDSet3.RecordCount > 0 then
   begin
      BdMonyNm.Text := CDSet3.FieldByName('A_BUD_MONY_CD').AsString;
      DTP3.Date := StrToDate(CDSet3.FieldByName('A_OCC_WRK_DTE').AsString); // 품의일자
      ED4.Text := CDSet3.FieldByName('A_EXP_NM').AsString; // 건명
      ED5.Text := CDSet3.FieldByName('A_PURPOSE').AsString; // 용도
      Memo1.Text := CDSet3.FieldByName('A_REM').AsString; // 비고

      // 계약방법 5 수의 1총액
      if (CDSet3.FieldByName('A_CONT_WAY_CD').AsString > '0') and
         (CDSet3.FieldByName('A_CONT_WAY_CD').AsString < '5') then
      begin
         rg4.itemindex := 1;
      end
      else
         if CDSet3.FieldByName('A_CONT_WAY_CD').AsString = '5' then
      begin
         rg4.itemindex := 0;
      end;
      // 국적구분 국내(내자), 국외(외자)
      if CDSet3.FieldByName('A_NAT_CLS').AsString = '1' then
      begin
         rg3.itemindex := 0
      end
      else
         if CDSet3.FieldByName('A_NAT_CLS').AsString = '2' then
      begin
         rg3.itemindex := 1;
      end;

      spb1.Visible := False;                      // 전체 선택
      ST5.Caption := CDSet3.FieldByName('A_BUY_REQ_DEPT').AsString;
      ST6.Caption := CDSet3.FieldByName('D_DEPT_NM').AsString;

      // 입찰번호가 있으면 수정, 삭제가 안되게 작업한다.
      if Trim(CDSet3.FieldByName('B_BID_NO').AsString) = '' then
      begin
         bbtNew.Visible := False;
         bbtDelete.Visible := True;
         bbtSave.Visible := True;

         // 입찰, 수의계약 이동 버튼
         bbtCont.Enabled := True;
         bbtBid_Choice.Enabled := True;
         bbtBid_Med.Enabled := True;

         // 구매요구명세의 품의누계수량을 가져와서 set
         // 삭제 및 수정이므로 차감 수량으로 set한다.
         // 삭제 반영 시는 누계수량을 set
         // 수정 시는 누계수량에 더하여 준 후 set한다.
         Cnslt_Sum_Set;
         TstringGrid(dbgd1).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
         TstringGrid(dbgd2).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
      end
      else
      begin
         ShowMessage(CDSet3.FieldByName('B_BID_NO').AsString +
            '에 입찰번호가 있으므로 수정, 삭제가 안됩니다.');
         bbtNew.Visible := False;
         bbtDelete.Visible := False;
         bbtSave.Visible := False;
         // 입찰, 수의계약 이동 버튼
         bbtCont.Enabled := True;
         bbtBid_Choice.Enabled := True;
         bbtBid_Med.Enabled := True;
      end;
   end
   else
   begin
      ShowMessage('해당하는 자료가 없습니다.');
      ed_seq.SetFocus;
      CDSet3.Active := False;
      TstringGrid(dbgd1).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.
      TstringGrid(dbgd2).DefaultRowHeight := 20; // 2020.04.10 : 세미샘 요청 글자가 칸 사이에 겹쳐 잘 안보인다.      
      exit;
   end;
   finally
      Screen.Cursor := crDefault;
   end;
end;

procedure TGE3103S0.Cnslt_Sum_Set;
begin
   // CDSet3에 품의 누계수량을 set
   CDSet3.DisableControls;
   CDSet3.First;
   while not CDSet3.Eof do
   begin
      CDSet3.Edit;

      with CDSet_Detail1 do
      begin
         Active := False;
         //ge0_d_01.sql geb_sel_GEBRDEST_03:
         SQL.Clear;
         SQL.Text := ' select AUTH_QTY,                     '
            + '        CNSLT_SUM_QTY,                '
            + '        isnull(CNSLT_END_CLS, ''N'') CNSLT_END_CLS '
            + '   from GEBRDEST                      '
            + '  where ASSET_CLS = :I_ASSET_CLS      '
            + '    and MTR_CD    = :I_MTR_CD         '
            + '    and MTR_SUBCD = :I_MTR_SUBCD      '
            + '    and BUY_CLS   = :I_BUY_CLS        '
            + '    and DEPT_CD   = :I_DEPT_CD        '
            + '    and YR        = :I_YR             '
            + '    and SEQ       = :I_SEQ            ';
         parameters.ParamByName('I_ASSET_CLS').Value := CDSet3.FieldByName('B_ASSET_CLS').AsString;
         parameters.ParamByName('I_MTR_CD').Value := CDSet3.FieldByName('B_MTR_CD').AsString;
         parameters.ParamByName('I_MTR_SUBCD').Value := CDSet3.FieldByName('B_MTR_SUBCD').AsString;
         parameters.ParamByName('I_BUY_CLS').Value := COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
         parameters.ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 2, 5));
         parameters.ParamByName('I_YR').Value := COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 7, 4);
         parameters.ParamByName('I_SEQ').Value := StrToIntDef(COPY((CDSet3.FieldByName('B_BUY_REQ_NO').AsString), 11, 5), 0);

         Active := True;

         if CDSet_Detail1.RecordCount <> 0 then
         begin                                    // 구매요구에서 누계수량을 읽어서 차감 한 수량을 가진다.
            CDSet3.FieldByName('CNSLT_SUM_QTY').AsFloat
               := FieldByName('CNSLT_SUM_QTY').AsFloat
               - CDSet3.FieldByName('B_CONSULT_QTY').AsFloat;
         end;
         Active := False;
      end;                                        //  with CDSet_Detail1 do end

      CDSet3.Post;

      CDSet3.Next;
   end;                                           //    while not CDSet3.Eof do
   CDSet3.EnableControls;
end;

procedure TGE3103S0.spb_DetailClick(Sender: TObject);
begin

   CDSet_Detail1.Close;

   dbgd_Detail.Visible := not dbgd_Detail.Visible;

   Splitter1.Visible := dbgd_Detail.Visible;
   BB_Excel.Visible := dbgd_Detail.Visible;

   if dbgd_Detail.Visible then
      CDSet_DetailOpen(DS1.DataSet);
end;

procedure TGE3103S0.dbgd2ColExit(Sender: TObject);
var
   sum: Double;
   // 2007-10-01 이주희 (수량 * 단가 = 금액 ======> 금액 부분에 원단위 8 원이 오류 표기됨...)
   // sum에 대한 지역변수 선언....
begin
   if (CDSet3.State <> dsEdit) then
      Exit;

   case dbgd2.SelectedIndex of
      11:
         begin
            if CDSet3.FieldByName('B_BUY_REQ_QTY').AsFloat < CDSet3.FieldByName('B_CONSULT_QTY').AsFloat then
            begin
               showmessage('요구수량보다 품의수량이 큽니다.');
               PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_UP, 0);
               PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_Right, 0);
            end
            else
            begin
               sum := 0;
               sum := CDSet3.FieldByName('B_CONSULT_QTY').AsFloat
                  * CDSet3.FieldByName('B_CNSLT_PRC').AsFloat;
               CDSet3.FieldByName('B_CNSLT_MONY').AsFloat := sum;
            end;
         end;
      12:
         begin
            sum := 0;
            sum := CDSet3.FieldByName('B_CONSULT_QTY').AsFloat
               * CDSet3.FieldByName('B_CNSLT_PRC').AsFloat;
            CDSet3.FieldByName('B_CNSLT_MONY').AsFloat := sum;
         end;
   end;
end;

procedure TGE3103S0.rg6Click(Sender: TObject);
begin
   if rg6.ItemIndex = 0 then                      // 조회 조건
   begin                                          // 전체
      CDSet3.Filtered := False;                   // 만약 필터를 사용했다면 원 상태로 set.
      Label25.Visible := False;
      Edit1.Visible := False;
      spb2.Visible := False;
   end
   else
   begin                                          // 구룹 별
      Label25.Visible := True;
      Edit1.Visible := True;
      spb2.Visible := True;
   end;
end;

procedure TGE3103S0.spb2Click(Sender: TObject);
begin
   if CDSet3.Active then
   begin
      if rg6.ItemIndex = 1 then
      begin                                       // 구룹별 인 경우
         with CDSet3 do
         begin
            Filtered := False;
            Filter := '';
            Filter := Filter + 'B_CNSLT_GRP = ''' + Edit1.Text + '*''';
            //        IndexFieldNames := 'B_CNSLT_GRP';
            Filtered := True;
         end;                                     // with end
      end;
   end;                                           // CDSet3.Active
end;

procedure TGE3103S0.dbgd2KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
   begin
      key := 0;
      PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_Tab, 0);
      PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_DOWN, 0);
      PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_Left, 0);
   end;
end;

procedure TGE3103S0.dbgd_DetailKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      SendMessage(dbgd_Detail.Handle, WM_KEYDOWN, VK_DOWN, 0);

end;

procedure TGE3103S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   case Key of
      vk_Return:
         SendMessage(dbgd1.Handle, WM_KEYDOWN, VK_DOWN, 0);
   end;

end;

procedure TGE3103S0.dbgd1EditButtonClick(Sender: TObject);
begin
   if CDSet1.Active then
      with CDSet1 do
      begin
         if (FieldByName('StateFlag').AsString = 'Y') or
            (FieldByName('StateFlag').AsString = 'y') then
         begin
            Edit;
            FieldByName('StateFlag').AsString := '';
            Post;
         end
         else
            if UpperCase(Trim(FieldByName('StateFlag').AsString)) <> 'Y' then
         begin
            if FieldByName('CNSLT_END_CLS').AsString = 'Y' then
            begin
               ShowMessage('이미 품의완료된 자료입니다, 확인 후 다시하세요!!');
            end
            else
            begin
               Edit;
               FieldByName('StateFlag').AsString := 'Y';
               Post;
            end;
         end;
      end                                         // with cdset1 end
   else
      if CDSet2.Active then
      with CDSet2 do
      begin
         if (FieldByName('StateFlag').AsString = 'Y') or
            (FieldByName('StateFlag').AsString = 'y') then
         begin
            Edit;
            FieldByName('StateFlag').AsString := '';
            Post;
         end
         else
            if UpperCase(Trim(FieldByName('StateFlag').AsString)) <> 'Y' then
         begin
            if FieldByName('CNSLT_END_CLS').AsString = 'Y' then
            begin
               ShowMessage('이미 품의완료된 자료입니다, 확인 후 다시하세요!!');
            end
            else
            begin
               Edit;
               FieldByName('StateFlag').AsString := 'Y';
               Post;
            end;
         end;
      end;                                        // with cdset2 end
end;

procedure TGE3103S0.dbgd2EditButtonClick(Sender: TObject);
begin
   try
      if not (CDSet3.Active) then
         Exit;

      with CDSet3 do
      begin
         //     showmessage('"' + FieldByName('StateFlag').AsString + '"');
         if (UpperCase(FieldByName('StateFlag').AsString) = 'Y') then
         begin
            Edit;
            FieldByName('StateFlag').AsString := '';
            POST;
         end
         else
            if Trim(FieldByName('StateFlag').AsString) = '' then
         begin
            if (Trim(FieldByName('B_CONT_NO').AsString) <> '')
               or (Trim(FieldByName('B_BID_NO').AsString) <> '') then
            begin
               showmessage('품의가 완료된 자료입니다');
               //      Exit;
            end
            else
            begin
               Edit;
               FieldByName('StateFlag').AsString := 'Y';
               POST;
            end;
         end;
         //  showmessage('"' + FieldByName('StateFlag').AsString + '"');
      end;                                        // with end
   finally
   end;
end;

procedure TGE3103S0.rg4Click(Sender: TObject);
begin                                             // 계약방법 (0 : 수의, 1 : 입찰)
   case rg4.ItemIndex of
      0:
         begin
            bbtCont.Visible := True;
            //           bbtBid_Med.Visible    := False;
            //           bbtBid_Choice.Visible := False;    // 수의
         end;
      1:
         begin
            bbtCont.Visible := False;
            //          bbtBid_Med.Visible    := True;
            //          bbtBid_Choice.Visible := True;   // 수의
         end;
   end;
end;

procedure TGE3103S0.ed_seqChange(Sender: TObject);
begin
   if Length(ed_seq.Text) = ed_seq.MaxLength then
      bbtFind1.SetFocus;
end;

procedure TGE3103S0.N1Click(Sender: TObject);
begin                                             // 물품구입 품의서 조회/ 출력

   if GE3110S0 = nil then
      Application.CreateForm(TGE3110S0, GE3110S0)
   else
      BringWindowToTop(GE3110S0.Handle);

   // 입찰내용 set
   GE3110S0.stxType.Caption := ST3.Caption;
   GE3110S0.stxDept.Text := ST4.Text;
   GE3110S0.sedYear.Value := SE2.Value;
   GE3110S0.edtNum.Text := ed_seq.Text;

   GE3110S0.bbtFindClick(Sender);

end;

procedure TGE3103S0.N2Click(Sender: TObject);
begin
   //(2) PC에 설치된 기본 웝브라우저로 www3.shinbiro.com/~cozykyd/index.htm
   //   사이트를 엽니다.
   ShellExecute(Handle, 'open',
      'www.koexbank.co.kr', nil, nil, SW_SHOWNORMAL);
   //  'www.koexbank.co.kr/change/indexko.html',nil,nil,SW_SHOWNORMAL);
end;

procedure TGE3103S0.N3Click(Sender: TObject);
begin                                             // 품의번호 조회

   if GE4412S0 = nil then
      Application.CreateForm(TGE4412S0, GE4412S0)
   else
      BringWindowToTop(GE4412S0.Handle);

end;

procedure TGE3103S0.N4Click(Sender: TObject);
begin                                             // 입찰번호 조회
   {
      if GE4418S0 = nil then Application.CreateForm(TGE4418S0, GE4418S0)
                        else BringWindowToTop(GE4418S0.Handle);
    }
end;

procedure TGE3103S0.N5Click(Sender: TObject);
begin                                             // 종전가격자료조회

   if GE3405S0 = nil then
      Application.CreateForm(TGE3405S0, GE3405S0)
   else
      BringWindowToTop(GE3405S0.Handle);

   GE3405S0.PageControl1.ActivePage := GE3405S0.TabSheet4;
   GE3405S0.edAsset.Text := CDSet3.FieldByName('B_ASSET_CLS').AsString;
   GE3405S0.edMtr.Text := CDSet3.FieldByName('B_MTR_CD').AsString;
   GE3405S0.edMtrS.Text := CDSet3.FieldByName('B_MTR_SUBCD').AsString;

   GE3405S0.bbtFind4Click(Sender);

end;

procedure TGE3103S0.FormActivate(Sender: TObject);
begin
   // 계약방법을 수의을 제외 한 나머지만 가져오기 위한 작업.
   with DM0 do
   begin
      with CDS170 do
         if not (Active) then
         begin
            parameters.ParamByName('I_CODEGUBN').Value := '170';
            Open;
         end;
   end;
   combx_Dept.Text := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;
end;

procedure TGE3103S0.spb_changeClick(Sender: TObject);
var
   rv, i: Integer;
   ROW_CNT: string;
   MTR_CD: Variant;
   BUY_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   LINE_NO: Variant;

begin
   if edPasswd.Text = '1234' then
   begin                                          // 구매요구명세(자산) 물품코드 update 작업
      if CDSet1.Active then
         with CDS_Conv do
         begin
            Active := False;
            //ge0_d_01.sql geb_sel_GEBRDEST:
            SQL.Clear;
            SQL.Text := ' select BUY_CLS,               '
               + '        DEPT_CD,               '
               + '        YR,                    '
               + '        SEQ,                   '
               + '        LINE_NO,               '
               + '        ASSET_CLS,             '
               + '        MTR_CD,                '
               + '        MTR_SUBCD              '
               + '  from GEBRDEST                '
               + ' where BUY_CLS    = :I_BUY_CLS '
               + '    and DEPT_CD   = :I_DEPT_CD '
               + '    and YR        = :I_YR      '
               + '    and SEQ       = :I_SEQ     ';
            parameters.ParamByName('I_BUY_CLS').Value := CDSet1.FieldByName('BUY_CLS').AsString;
            parameters.ParamByName('I_DEPT_CD').Value := CDSet1.FieldByName('DEPT_CD').AsString;
            parameters.ParamByName('I_YR').Value := CDSet1.FieldByName('YR').AsString;
            parameters.ParamByName('I_SEQ').Value := CDSet1.FieldByName('SEQ').AsString;

            Active := True;

            if RecordCount < 1 then
               Exit;

            BUY_CLS := CDSet1.FieldByName('BUY_CLS').AsString;
            DEPT_CD := CDSet1.FieldByName('DEPT_CD').AsString;
            YR := CDSet1.FieldByName('YR').AsString;
            SEQ := CDSet1.FieldByName('SEQ').AsString;

            LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
            MTR_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);

            i := 0;
            First;
            while not Eof do
            begin
               MTR_CD[i] := '0' +
                  FieldByName('MTR_CD').AsString;
               LINE_NO[i] := FieldByName('LINE_NO').AsString;

               Next;
               Inc(i);
            end;                                  // while end

            ROW_CNT := IntToStr(i);

            //구매요구 명세 물품코드 update
            rv := ge0_t_01_047(ROW_CNT, MTR_CD, BUY_CLS,
               DEPT_CD, YR, SEQ, LINE_NO);

            if rv <= 0 then
               showmessage('변경 작업이 되지 않았습니다.')
            else
               showmessage('성공적으로 변경 되었습니다.');
         end;
   end;
end;

procedure TGE3103S0.spb3Click(Sender: TObject);
begin
   Application.CreateForm(TGE8206S0, GE8206S0);
   GE8206S0.ShowModal;

   // 인수를 받는다.
   combx_Dept.Text := sDeptCd;
   stx_DeptNm.Caption := sDeptNm;
end;

procedure TGE3103S0.edSeq1Change(Sender: TObject);
begin
   EdSeq2.Text := IntToStr(StrToInt(EdSeq1.Text) + 20);
end;

procedure TGE3103S0.N6Click(Sender: TObject);
begin                                             // 지정업체 계약 사항 조회
   if GE3406S0 = nil then
      Application.CreateForm(TGE3406S0, GE3406S0)
   else
      BringWindowToTop(GE3406S0.Handle);
end;

procedure TGE3103S0.spbDept1Click(Sender: TObject);
begin
   if SameText(Trim(combx_Dept.Text), EmptyStr) then
      Exit;

   // 부서코드 조회
   with CDS_Dept do
   begin
      Active := False;
      parameters.ParamByName('DEPTCD').Value := combx_Dept.Text;
      Active := True;

      if RecordCount <> 0 then
      begin
         stx_DeptNm.Caption := FieldByName('DEPT_NM').AsString;
      end
      else
      begin
         ShowMessage('입력 하신 부서코드에 자료가 존재하지 않습니다!!');
         combx_Dept.SetFocus;
      end;
   end;                                           // CDS_Dept end
end;

procedure TGE3103S0.combx_DeptKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = VK_RETURN then
      spbDept1Click(Sender);
end;

procedure TGE3103S0.combx_DeptChange(Sender: TObject);
begin
   if not (combx_Dept.Text = 'CS') then
   begin
      chk_F.State := cbUnchecked;
      case rg2.ItemIndex of
         0: rg2_i := '1';
         1: rg2_i := '2';
      end;
   end;
end;

procedure TGE3103S0.DTP3Change(Sender: TObject);
begin
   if (ed_seq.Text = '') or (ed_seq.Text = '0') then
      SE2.Value := StrToInt(FormatDateTime('YYYY', DTP3.Date));
end;

procedure TGE3103S0.BB_ExcelClick(Sender: TObject);
var
   s: string;
   sl: tStringList;
   i: integer;
begin
   if (not CDSet_Detail.Active) or (CDSet_Detail.RecordCount = 0) then
   begin
      ShowMessage('자료가 없습니다.');
      Exit;
   end;

   sl := tStringList.Create;
   sl.Add('번호' + #9 + '자산구분' + #9 + '물품코드' + #9 + 'SUB' + #9 +
      '물품명' + #9 + '규격' + #9 + '단위' + #9 + '관리군' + #9 +
      '추정단가' + #9 + '요구수량' + #9 + '품의누계수량' + #9 +
      '품의번호' + #9 + '품의');

   CDSet_Detail.First;

   for i := 0 to (CDSet_Detail.RecordCount - 1) do
   begin
      s := CDSet_Detail.FieldByName('LINE_NO').AsString + #9 +
         CDSet_Detail.FieldByName('ASSET_CLS').AsString + #9 +
         CDSet_Detail.FieldByName('MTR_CD').AsString + #9 +
         CDSet_Detail.FieldByName('MTR_SUBCD').AsString + #9 +
         CDSet_Detail.FieldByName('MTR_NM_KOR').AsString + #9 +
         CDSet_Detail.FieldByName('SZ').AsString + #9 +
         CDSet_Detail.FieldByName('UNT').AsString + #9 +
         CDSet_Detail.FieldByName('CNSLT_GRP').AsString + #9 +
         CDSet_Detail.FieldByName('MAYB_PRC').AsString + #9 +
         CDSet_Detail.FieldByName('AUTH_QTY').AsString + #9 +
         CDSet_Detail.FieldByName('CNSLT_SUM_QTY').AsString + #9 +
         CDSet_Detail.FieldByName('CNSLT_NO').AsString + #9 +
         CDSet_Detail.FieldByName('CNSLT_END_CLS').AsString + #9;
      sl.Add(s);
      CDSet_Detail.Next;
   end;

   sl.SaveToFile('구매요구자료.xls');
   sl.Free;
   MessageDlg('엑셀파일로 저장하였습니다!', mtinformation, [mbOK], 0);
   if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
      ShellExecute(handle, PChar('OPEN'), PChar('구매요구자료.xls'), '', '', SW_SHOW);
end;

procedure TGE3103S0.CDSet3AfterEdit(DataSet: TDataSet);
begin
   if CDSet3.FieldByName('StateFlag1').Value <> 'I' then
      CDSet3.FieldByName('StateFlag1').Value := 'E';
end;

procedure TGE3103S0.CDSet3BeforeDelete(DataSet: TDataSet);
var
   vTOT_MONY: Single;
   rv: integer;
begin
   with CDSet3 do
   begin
      if FieldByName('StateFlag1').AsString = 'I' then
         Exit;

      if Trim(FieldByName('B_CONT_NO').AsString) <> '' then
      begin
         ShowMessage(FieldByName('B_CONT_NO').AsString +
            '에 이미 계약된 내용입니다.(삭제불가)');
         Exit;
      end;

      dOCC_WRK_DTE := DateToStr(DTP3.Date);       // 품의일자
      dEXP_NM := ED4.Text;                        // 건명
      dPURPOSE := ED5.Text;                       // 용도
      dREM := Memo1.Text;                         // 비고
      dCONT_WAY_CD := IntToStr(rg4.itemindex);    // 계약방법 5 수의 1총액
      dNAT_CLS := IntToStr(rg3.itemindex);        // 국적구분 국내(내자), 국외(외자)
      dBUD_MONY_CD := FieldByName('A_BUD_MONY_CD').AsString;
      dID := s_UserId;
      dUSER_DATE := DateToStr(DTP4.Date);

      dCNSLT_CLS := ST3.Caption;
      dDEPT_CD := ST4.Text;
      dYR := SE2.Text;
      dSEQ := ed_seq.Text;
      dLINE_NO := FieldByName('B_LINE_NO').AsString;
      dCNSLT_SUM_QTY := FieldByName('CNSLT_SUM_QTY').AsString;

      if dCNSLT_SUM_QTY <> '0' then               // 미품의로  보고서 작업
      begin
         dCNSLT_END_CLS := 'N';
         dCNSLT_NO := '';
      end
      else
      begin
         dCNSLT_END_CLS := '';
         dCNSLT_NO := '';
      end;

      dBUY_CLS := COPY((FieldByName('B_BUY_REQ_NO').AsString), 1, 1);
      dBUY_DEPT_CD := DeleteBar(COPY((FieldByName('B_BUY_REQ_NO').AsString), 2, 5));
      dBUY_YR := COPY((FieldByName('B_BUY_REQ_NO').AsString), 7, 4);
      dBUY_SEQ := COPY((FieldByName('B_BUY_REQ_NO').AsString), 11, 5);
      dASSET_CLS := FieldByName('B_ASSET_CLS').AsString;
      dMTR_CD := FieldByName('B_MTR_CD').AsString;
      dMTR_SUBCD := FieldByName('B_MTR_SUBCD').AsString;

      vTOT_MONY := FieldByName('B_CNSLT_MONY').AsFloat; // 삭제 값

      sum := 0;

      FIRST;
      while not Eof do
      begin
         sum := sum + FieldByName('B_CNSLT_MONY').AsFloat;
         NEXT;
      end;
      sum := sum - vTOT_MONY;
      dTOT_MONY := FloatToStr(sum);
      dMTR_CNT := IntToStr(RecordCount - 1);
      dM_CNSLT_END_CLS := 'N';
   end;

   if CDSet3.RecordCount = 1 then                 //한건있는것을 삭제할경우는 품의번호 삭제처리와 동일하게 처리
   begin
      bbtDeleteClick(nil);
      Exit;
   end;

   //품의대상선택/품의등록을 명세DELETE하고  구매요구를 UPDATE
   rv := ge0_t_01_026(dOCC_WRK_DTE, dEXP_NM, dPURPOSE, dREM, dCONT_WAY_CD,
      dNAT_CLS, dTOT_MONY, dMTR_CNT, dBUD_MONY_CD, dID, dUSER_DATE,
      dCNSLT_CLS, dDEPT_CD, dYR, dSEQ, dLINE_NO, dCNSLT_SUM_QTY,
      dCNSLT_END_CLS, dCNSLT_NO, dM_CNSLT_END_CLS, dBUY_CLS,
      dBUY_DEPT_CD, dBUY_YR, dBUY_SEQ, dASSET_CLS, dMTR_CD,
      dMTR_SUBCD);

   if rv <= 0 then
      showmessage('삭제 작업이 되지 않았습니다.')
   else
   begin
      showmessage('성공적으로 삭제 되었습니다.');
   end;
end;

procedure TGE3103S0.combx_DeptExit(Sender: TObject);
begin
   spbDept1Click(Sender);
end;

procedure TGE3103S0.Bbt_ExcelClick(Sender: TObject);
begin
   if not dbgd2.DataSource.DataSet.Active then
      Exit;
   if DBGridToExcel(dbgd2, 1, '') then
   begin
      Showmessage('엑셀파일 저장되었습니다.');
   end;
end;

procedure TGE3103S0.FormDestroy(Sender: TObject);
begin
   GE3103S0 := nil;
end;

procedure TGE3103S0.BitBtn1Click(Sender: TObject);
begin
   try
      if not (CDSet3.Active) then
         Exit;

      with CDSet3 do
      begin
         First;

         while not Eof do
         begin
            //     showmessage('"' + FieldByName('StateFlag').AsString + '"');
            if (UpperCase(FieldByName('StateFlag').AsString) = 'Y') then
            begin
               Edit;
               FieldByName('StateFlag').AsString := '';
               POST;
            end
            else
               if Trim(FieldByName('StateFlag').AsString) = '' then
            begin
               if (Trim(FieldByName('B_CONT_NO').AsString) <> '')
                  or (Trim(FieldByName('B_BID_NO').AsString) <> '') then
               begin
                  showmessage('품의가 완료된 자료입니다');
                  //      Exit;
               end
               else
               begin
                  Edit;
                  FieldByName('StateFlag').AsString := 'Y';
                  POST;
               end;
            end;
            //  showmessage('"' + FieldByName('StateFlag').AsString + '"');
            Next;
         end;
      end;                                        // with end
   finally
   end;
end;

procedure TGE3103S0.BitBtn2Click(Sender: TObject);
begin
   if CDSet1.Active then
      with CDSet1 do
      begin
         First;
         while not Eof do
         begin
            if (FieldByName('StateFlag').AsString = 'Y') or
               (FieldByName('StateFlag').AsString = 'y') then
            begin
               Edit;
               FieldByName('StateFlag').AsString := '';
               Post;
            end
            else
               if UpperCase(Trim(FieldByName('StateFlag').AsString)) <> 'Y' then
            begin
               if FieldByName('CNSLT_END_CLS').AsString = 'Y' then
               begin
                  ShowMessage('이미 품의완료된 자료입니다, 확인 후 다시하세요!!');
               end
               else
               begin
                  Edit;
                  FieldByName('StateFlag').AsString := 'Y';
                  Post;
               end;
            end;
            Next;
         end;
      end                                         // with cdset1 end
   else
      if CDSet2.Active then
      with CDSet2 do
      begin
         First;
         while not Eof do
         begin
            if (FieldByName('StateFlag').AsString = 'Y') or
               (FieldByName('StateFlag').AsString = 'y') then
            begin
               Edit;
               FieldByName('StateFlag').AsString := '';
               Post;
            end
            else
               if UpperCase(Trim(FieldByName('StateFlag').AsString)) <> 'Y' then
            begin
               if FieldByName('CNSLT_END_CLS').AsString = 'Y' then
               begin
                  ShowMessage('이미 품의완료된 자료입니다, 확인 후 다시하세요!!');
               end
               else
               begin
                  Edit;
                  FieldByName('StateFlag').AsString := 'Y';
                  Post;
               end;
            end;
            Next;
         end;
      end;                                        // with cdset2 end

end;

procedure TGE3103S0.PageControl1Change(Sender: TObject);
begin
   // 품의서가 조회되어있을경우만 추가선택가능하도록...
   if PageControl1.ActivePage = self.TabSheet2 then
      bbtChoiceAppend.Visible := (DS1.DataSet.Active) and (DS1.DataSet.RecordCount <> 0) and (self.CDSet3.Active) and (self.CDSet3.RecordCount > 0);

end;

procedure TGE3103S0.DS3UpdateData(Sender: TObject);
var
   nRowCount: integer;
   SumValue: Double;
   strSumValue: string;
begin

   nRowCount := 0;
   SumValue := 0;

   strSumValue := GetNumeric(stTot_mony.Caption);
   tryStrToFloat(strSumValue, SumValue);
   tryStrToint(stMtr_cnt.Caption, nRowCount);

   if SameText(Trim(CDSet3.FieldByName('StateFlag').AsString), 'Y') then
   begin
      inc(nRowCount);
      SumValue := SumValue + CDSet3.FieldByName('B_CNSLT_MONY').AsFloat;
   end
   else
   begin
      if nRowCount > 0 then
         dec(nRowCount);

      if SumValue > 0 then
         SumValue := SumValue - CDSet3.FieldByName('B_CNSLT_MONY').AsFloat;
   end;

   stTot_mony.Caption := formatfloat('#,##0', SumValue);
   stMtr_cnt.Caption := intToStr(nRowCount);

end;

procedure TGE3103S0.CDSet_DetailOpen(DataSet: TDataSet);
begin
   if spb_Detail.Visible and
      dbgd_Detail.Visible then
   begin

      CDSet_Detail.Active := False;
      //ge0_d_01.sql geb_sel_GEBRDEST_01:
      CDSet_Detail.SQL.Clear;
      CDSet_Detail.SQL.Text :=
         ' select                                                       '
         + '        A.BUY_CLS               BUY_CLS,                      '
         + '        A.DEPT_CD               DEPT_CD,                      '
         + '        A.YR                    YR,                           '
         + '        A.SEQ                   SEQ,                          '
         + '        A.LINE_NO               LINE_NO,                      '
         + '        A.ASSET_CLS             ASSET_CLS,                    '
         + '        A.MTR_CD                MTR_CD,                       '
         + '        A.MTR_SUBCD             MTR_SUBCD,                    '
         + '        A.CASE_UNT              CASE_UNT,                     '
         + '        isnull(A.CONV_QTY, 0)   CONV_QTY,                     '
         + '        A.REQ_DTE               REQ_DTE,                      '
         + '        A.CURR_STCK_QTY         CURR_STCK_QTY,                '
         + '        isnull(A.REQ_QTY, 0)    REQ_QTY,                      '
         + '        isnull(A.AUTH_QTY, 0)   AUTH_QTY,                     '
         + '        A.MAYB_PRC              MAYB_PRC,                     '
         + '        A.MONY                  MONY,                         '
         + '        isnull(A.CNSLT_SUM_QTY, 0) CNSLT_SUM_QTY,             '
         + '        isnull(A.CNSLT_END_CLS,''N'')  CNSLT_END_CLS,         '
         + '        substring(A.CNSLT_NO,1,1)||''-''||substring(A.CNSLT_NO,2,5)||''-''||substring(A.CNSLT_NO,7,4)||''-''||substring(A.CNSLT_NO,11,5) CNSLT_NO, '
         + '        A.BID_NO                BID_NO,                       '
         + '        A.SEQ_NO                SEQ_NO,                       '
         + '        A.BID_CLS               BID_CLS,                      '
         + '        A.FXASSET_MGTNO         FXASSET_MGTNO,                '
         + '        A.MGT_CLS               CNSLT_GRP,                    '
         + '        B.ACCT_CD               ACCT_CD,                      '
         + '        B.MTR_NM_KOR            MTR_NM_KOR,                   '
         + '        B.SZ                    SZ,                           '
         + '        B.UNT                   UNT                           '
         + ' from GEBRDEST A, GEMTCDIT B                                  '
         + ' where A.ASSET_CLS  = B.ASSET_CLS                             '
         + '   and A.MTR_CD     = B.MTR_CD                                '
         + '   and A.MTR_SUBCD  = B.MTR_SUBCD                             '
         + '   and B.BUY_REQ_YN = ''Y''                                   '
         + '   and A.BUY_CLS    = :I_BUY_CLS                              '
         + '   and A.DEPT_CD    = :I_DEPT_CD                              '
         + '   and A.YR         = :I_YR                                   '
         + '   and A.SEQ        = :I_SEQ                                  '
         + ' Order By B.ACCT_CD, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD       ';
      CDSet_Detail.parameters.ParamByName('I_BUY_CLS').Value := DataSet.FieldByName('BUY_CLS').AsString;
      CDSet_Detail.parameters.ParamByName('I_DEPT_CD').Value := DataSet.FieldByName('DEPT_CD').AsString;
      CDSet_Detail.parameters.ParamByName('I_YR').Value := DataSet.FieldByName('YR').AsString;
      CDSet_Detail.parameters.ParamByName('I_SEQ').Value := DataSet.FieldByName('SEQ').AsInteger;

      CDSet_Detail.Active := True;

   end;

end;

procedure TGE3103S0.BitBtn3Click(Sender: TObject);
var
   msg: string;
begin
   try

      try
         msg := CDSet3.FieldByName('B_MTR_CD').AsString + '-';
         msg := msg + CDSet3.FieldByName('C_MTR_NM_KOR').AsString + ' 을(를) 삭제할까요? ';

         if (MessageDlg(pAnsiChar(msg), mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
         begin
            CDSet3.Delete;
         end;
      except

      end;

   finally

   end;
end;

end.

