{==============================================================================
   화일이름 : GE3107T0.PAS
   작 성 일 : 1999년 06월 23일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 응찰현황 조회
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 응찰업체별 조회는 응찰한 내용 만을 보여준다.
          응찰가 등록은 응찰 한 내용 이든 아니든 다 보여준다.
==============================================================================}
unit GE3401T0;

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
   Buttons,
   ExtCtrls,
   Grids,
   DBGrids,
   NumEdit,
   Spin,
   Db,
   Mask,
   DBCtrls,
   ADODB;

type
   TGE3401S0 = class(TForm)
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      GroupBox1: TGroupBox;
      TabSheet2: TTabSheet;
      GroupBox2: TGroupBox;
      dbgd8: TDBGrid;
      Panel3: TPanel;
      bbt_Exit: TBitBtn;
      Label30: TLabel;
      Label31: TLabel;
      Label29: TLabel;
      Label28: TLabel;
      sedYear: TSpinEdit;
      stxType: TStaticText;
      stxDept: TStaticText;
      edtNum: TNumEdit;
      Label4: TLabel;
      bbtSearch: TBitBtn;
      edtNum_Bidseq: TNumEdit;
      dbgd1: TDBGrid;
      PageControl2: TPageControl;
      TabSheet3: TTabSheet;
      dbgd2: TDBGrid;
      TabSheet4: TTabSheet;
      dbgd3: TDBGrid;
      TabSheet5: TTabSheet;
      dbgd4: TDBGrid;
      dbgd41: TDBGrid;
      TabSheet6: TTabSheet;
      dbgd5: TDBGrid;
      dbgd51: TDBGrid;
      TabSheet7: TTabSheet;
      dbgd6: TDBGrid;
      dbgd61: TDBGrid;
      DS_M: TDataSource;
      DS_T: TDataSource;
      DS_GRP: TDataSource;
      dbgd7: TDBGrid;
      dsr2: TDataSource;
      dsr3: TDataSource;
      DS_T1: TDataSource;
      bbt_Print: TBitBtn;
      bbt_Preview: TBitBtn;
      rg2: TRadioGroup;
      rg0: TRadioGroup;
      All_Preview: TBitBtn;
      DS_TT3: TDataSource;
      DS_TT1: TDataSource;
      CDS_M: TADOQuery;
      CDS_MA_APP_VEN_NO: TStringField;
      CDS_MA_BID_CLS: TStringField;
      CDS_MA_DEPT_CD: TStringField;
      CDS_MA_YR: TStringField;
      CDS_MA_SEQ: TIntegerField;
      CDS_MA_NAT_CLS: TStringField;
      CDS_MA_APP_DTE: TStringField;
      CDS_MA_APP_EVI_MONY: TFloatField;
      CDS_MA_APP_TOT_MONY: TFloatField;
      CDS_MA_BID_SEQ: TStringField;
      CDS_MA_REM: TStringField;
      CDS_MA_ID: TStringField;
      CDS_MA_USER_DATE: TStringField;
      CDS_MB_VENDOR_NM: TStringField;
      CDS_MB_PRESI: TStringField;
      CDS_MB_ADDR: TStringField;
      CDS_MB_BIZSNO: TStringField;
      CDS_MB_PHONE1: TStringField;
      CDS_MStateFlg: TStringField;
      CDS_T: TADOQuery;
      CDS_TA_APP_VEN_NO: TStringField;
      CDS_TA_BID_CLS: TStringField;
      CDS_TA_DEPT_CD: TStringField;
      CDS_TA_YR: TStringField;
      CDS_TA_SEQ: TIntegerField;
      CDS_TA_BID_SEQ: TIntegerField;
      CDS_TA_BID_CLS_CD: TStringField;
      CDS_TA_BID_GRP_CD: TStringField;
      CDS_TA_APP_MONY: TFloatField;
      CDS_TA_APP_RAT: TFloatField;
      CDS_TA_WIN_MIN_MONY: TFloatField;
      CDS_TA_WIN_MONY: TFloatField;
      CDS_TA_WIN_CLS_CD: TStringField;
      CDS_TA_MAKER_CD: TStringField;
      CDS_TA_INS_MONY: TFloatField;
      CDS_TA_REM: TStringField;
      CDS_TStateFlag: TStringField;
      CDS_TW_SEQ_NO: TIntegerField;
      CDS_TW_MTR_NM_KOR: TStringField;
      CDS_TW_SZ: TStringField;
      CDS_TW_UNT: TStringField;
      CDS_TW_QTY: TFloatField;
      CDS_TEXP_NM: TStringField;
      CDS_TW_ASSET_CLS: TStringField;
      CDS_TW_MTR_CD: TStringField;
      CDS_TW_MTR_SUBCD: TStringField;
      CDS_TlupMaker: TStringField;
      CDS_GRP: TADOQuery;
      CDS_TT1: TADOQuery;
      CDS_TT3: TADOQuery;
      CDSet2: TADOQuery;
      CDSet3: TADOQuery;
      CDS_T1: TADOQuery;
      CDS_TT1A_APP_VEN_NO: TStringField;
      CDS_TT1A_BID_NO: TStringField;
      CDS_TT1A_BID_CLS: TStringField;
      CDS_TT1A_DEPT_CD: TStringField;
      CDS_TT1A_YR: TStringField;
      CDS_TT1A_SEQ: TIntegerField;
      CDS_TT1A_BID_SEQ: TIntegerField;
      CDS_TT1A_BID_CLS_CD: TStringField;
      CDS_TT1A_BID_GRP_CD: TStringField;
      CDS_TT1A_APP_MONY: TFloatField;
      CDS_TT1A_APP_RAT: TFloatField;
      CDS_TT1A_WIN_MIN_MONY: TFloatField;
      CDS_TT1A_WIN_MONY: TFloatField;
      CDS_TT1A_WIN_CLS_CD: TStringField;
      CDS_TT1A_MAKER_CD: TStringField;
      CDS_TT1A_INS_MONY: TFloatField;
      CDS_TT1A_REM: TStringField;
      CDS_TT1W_MAKER_NM: TStringField;
      CDS_TT1W_VENDOR_NM: TStringField;
      CDS_TT1W_SEQ_NO: TIntegerField;
      CDS_TT1W_QTY: TFloatField;
      CDS_TT1W_MTR_NO: TStringField;
      CDS_TT1W_ASSET_CLS: TStringField;
      CDS_TT1W_MTR_CD: TStringField;
      CDS_TT1W_MTR_SUBCD: TStringField;
      CDS_TT1W_MTR_NM_KOR: TStringField;
      CDS_TT1W_SZ: TStringField;
      CDS_TT1W_UNT: TStringField;
      CDS_TT1StateFlag: TStringField;
      CDS_TT1EXP_NM: TStringField;
      CDS_TT3A_APP_VEN_NO: TStringField;
      CDS_TT3A_BID_NO: TStringField;
      CDS_TT3A_BID_CLS: TStringField;
      CDS_TT3A_DEPT_CD: TStringField;
      CDS_TT3A_YR: TStringField;
      CDS_TT3A_SEQ: TIntegerField;
      CDS_TT3A_BID_SEQ: TIntegerField;
      CDS_TT3A_BID_CLS_CD: TStringField;
      CDS_TT3A_BID_GRP_CD: TStringField;
      CDS_TT3A_APP_MONY: TFloatField;
      CDS_TT3A_APP_RAT: TFloatField;
      CDS_TT3A_WIN_MIN_MONY: TFloatField;
      CDS_TT3A_WIN_MONY: TFloatField;
      CDS_TT3A_WIN_CLS_CD: TStringField;
      CDS_TT3A_MAKER_CD: TStringField;
      CDS_TT3A_INS_MONY: TFloatField;
      CDS_TT3A_REM: TStringField;
      CDS_TT3W_MAKER_NM: TStringField;
      CDS_TT3W_VENDOR_NM: TStringField;
      CDS_TT3W_SEQ_NO: TIntegerField;
      CDS_TT3W_QTY: TFloatField;
      CDS_TT3W_MTR_NO: TStringField;
      CDS_TT3W_ASSET_CLS: TStringField;
      CDS_TT3W_MTR_CD: TStringField;
      CDS_TT3W_MTR_SUBCD: TStringField;
      CDS_TT3W_MTR_NM_KOR: TStringField;
      CDS_TT3W_SZ: TStringField;
      CDS_TT3W_UNT: TStringField;
      CDS_TT3StateFlag: TStringField;
      CDS_TT3EXP_NM: TStringField;
      CDS_GRPA_SEQ_NO: TIntegerField;
      CDS_GRPA_ACCT_CD: TStringField;
      CDS_GRPA_BID_CLS_CD: TStringField;
      CDS_GRPA_BID_GRP_CD: TStringField;
      CDS_GRPA_ASSET_CLS: TStringField;
      CDS_GRPA_MTR_CD: TStringField;
      CDS_GRPA_MTR_SUBCD: TStringField;
      CDS_GRPA_MAKER_CD_1: TStringField;
      CDS_GRPlupMaker1: TStringField;
      CDS_GRPA_INS_M1: TFloatField;
      CDS_GRPA_MAKER_CD_2: TStringField;
      CDS_GRPlupMaker2: TStringField;
      CDS_GRPA_INS_M2: TFloatField;
      CDS_GRPA_MAKER_CD_3: TStringField;
      CDS_GRPlupMaker3: TStringField;
      CDS_GRPA_INS_M3: TFloatField;
      CDS_GRPA_MAKER_CD_4: TStringField;
      CDS_GRPlupMaker4: TStringField;
      CDS_GRPA_INS_M4: TFloatField;
      CDS_GRPA_MAKER_CD_5: TStringField;
      CDS_GRPlupMaker5: TStringField;
      CDS_GRPA_INS_M5: TFloatField;
      CDS_GRPA_INS_MONY: TFloatField;
      CDS_GRPA_INS_BO: TFloatField;
      CDS_GRPA_INS_PER: TFloatField;
      CDS_GRPA_INS_S_MONY: TFloatField;
      CDS_GRPA_BEF_PRC: TFloatField;
      CDS_GRPA_QTY: TFloatField;
      CDS_GRPA_SER_PRC: TFloatField;
      CDS_GRPA_SER_RAT: TFloatField;
      CDS_GRPA_MONY: TFloatField;
      CDS_GRPA_WIN_VEN_CD: TStringField;
      CDS_GRPA_WIN_MONY: TFloatField;
      CDS_GRPA_REM: TStringField;
      CDS_GRPA_BUD_AGRE_NO: TStringField;
      CDS_GRPA_BUD_AGRE_MONY: TFloatField;
      CDS_GRPA_CNSLT_NO: TStringField;
      CDS_GRPA_CONT_NO: TStringField;
      CDS_GRPA_NOWIN_CNT: TIntegerField;
      CDS_GRPA_MID_MAN_YN: TStringField;
      CDS_GRPA_END_YN: TStringField;
      CDS_GRPB_ACCT_CD: TStringField;
      CDS_GRPlupAccNM: TStringField;
      CDS_GRPB_MTR_NM_KOR: TStringField;
      CDS_GRPB_SZ: TStringField;
      CDS_GRPB_UNT: TStringField;
      CDSet3A_BID_CLS: TStringField;
      CDSet3A_DEPT_CD: TStringField;
      CDSet3A_YR: TStringField;
      CDSet3A_SEQ: TIntegerField;
      CDSet3A_LINE_NO: TIntegerField;
      CDSet3A_SEQ_NO: TIntegerField;
      CDSet3A_ACCT_CD: TStringField;
      CDSet3A_BID_CLS_CD: TStringField;
      CDSet3A_BID_GRP_CD: TStringField;
      CDSet3A_ASSET_CLS: TStringField;
      CDSet3A_MTR_CD: TStringField;
      CDSet3A_MTR_SUBCD: TStringField;
      CDSet3A_MAKER_CD_1: TStringField;
      CDSet3A_INS_M1: TFloatField;
      CDSet3A_MAKER_CD_2: TStringField;
      CDSet3A_INS_M2: TFloatField;
      CDSet3A_MAKER_CD_3: TStringField;
      CDSet3A_INS_M3: TFloatField;
      CDSet3A_MAKER_CD_4: TStringField;
      CDSet3A_INS_M4: TFloatField;
      CDSet3A_MAKER_CD_5: TStringField;
      CDSet3A_INS_M5: TFloatField;
      CDSet3A_INS_MONY: TFloatField;
      CDSet3A_INS_BO: TFloatField;
      CDSet3A_INS_PER: TFloatField;
      CDSet3A_INS_S_MONY: TFloatField;
      CDSet3A_BEF_PRC: TFloatField;
      CDSet3A_QTY: TFloatField;
      CDSet3A_SER_PRC: TFloatField;
      CDSet3A_SER_RAT: TFloatField;
      CDSet3A_MONY: TFloatField;
      CDSet3A_WIN_VEN_CD: TStringField;
      CDSet3A_WIN_MONY: TFloatField;
      CDSet3A_WIN_RAT: TFloatField;
      CDSet3A_REM: TStringField;
      CDSet3A_BUD_AGRE_NO: TStringField;
      CDSet3A_BUD_AGRE_MONY: TFloatField;
      CDSet3A_CNSLT_NO: TStringField;
      CDSet3A_CONT_NO: TStringField;
      CDSet3A_NOWIN_CNT: TIntegerField;
      CDSet3A_MID_MAN_YN: TStringField;
      CDSet3A_END_YN: TStringField;
      CDSet3B_ACCT_CD: TStringField;
      CDSet3B_MTR_NM_KOR: TStringField;
      CDSet3B_SZ: TStringField;
      CDSet3B_UNT: TStringField;
      CDSet3WIN_MIN_MONY: TFloatField;
      CDSet3BUY_REQ_NO: TStringField;
      CDSet3WIN_CNT: TIntegerField;
      CDSet3WIN_VEN_NM: TStringField;
      CDSet3A_CHO_MAKER_NO: TIntegerField;
      CDSet3C_MAKER_CD: TStringField;
      CDSet3luMakerNm: TStringField;
      CDSet3C_INS_MO: TFloatField;
      procedure bbt_ExitClick(Sender: TObject);
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtSearchClick(Sender: TObject);
      procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure dbgd1TitleClick(Column: TColumn);
      procedure PageControl2Change(Sender: TObject);
      procedure DS_MDataChange(Sender: TObject; Field: TField);
      procedure DS_TDataChange(Sender: TObject; Field: TField);
      procedure dbgd6TitleClick(Column: TColumn);
      procedure dbgd2TitleClick(Column: TColumn);
      procedure dbgd3TitleClick(Column: TColumn);
      procedure dbgd4TitleClick(Column: TColumn);
      procedure PageControl1Change(Sender: TObject);
      procedure dsr3DataChange(Sender: TObject; Field: TField);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure rg2Click(Sender: TObject);
      procedure All_PreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      procedure CDS_M_OPEN;

      procedure Tab1_open;                        // 품목 별 단가 입찰
      procedure Tab2_open;                        // 품목 별 비율 입찰
      procedure Tab3_open;                        // 그룹 별 비율 입찰
      procedure Tab4_open;                        // 그룹 별 단가 입찰
      procedure Tab5_open;                        // 그룹 금액 총액 입찰

      procedure Open_GE3503R0;                    // 품목 별 단가 입찰
      procedure Open_GE3503R1;                    // 품목 별 비율 입찰
      procedure Open_GE3503R2;                    // 그룹 별 비율 입찰
      procedure Open_GE3503R3;                    // 그룹 별 단가 입찰
      procedure Open_GE3503R4;                    // 그룹 금액 총액 입찰

      { Private declarations }
   public
      AppVenNo: string;
      { Public declarations }
   end;

var
   GE3401S0: TGE3401S0;

implementation

uses GEFunc,
   GE3503B0,
   GE3503B1,
   GE3503B2,
   GE3503B3,
   GE3503B4,
   GE3503T0,
   DBT2,
   DBT0;

{$R *.DFM}

procedure TGE3401S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3401S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDS_M.Active := False;
   CDS_T.Active := False;
   CDS_GRP.Active := False;
   CDS_T1.Active := False;
   CDS_TT1.Active := False;
   CDS_TT3.Active := False;
   CDSet2.Active := False;
   CDSet3.Active := False;

   GE3401S0 := nil;
   Action := caFree;
end;

procedure TGE3401S0.CDS_M_OPEN;
begin
   CDS_M.Active := False;
   with CDS_M.SQL do
      begin
         Clear;
         ADD(' select A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,                                ');
         ADD('        A.APP_VEN_NO           A_APP_VEN_NO,                                                          ');
         ADD('        A.BID_CLS              A_BID_CLS,                                                             ');
         ADD('        A.DEPT_CD              A_DEPT_CD,                                                             ');
         ADD('        A.YR                   A_YR,                                                                  ');
         ADD('        A.SEQ                  A_SEQ,                                                                 ');
         ADD('        A.NAT_CLS              A_NAT_CLS,                                                             ');
         ADD('        A.APP_DTE              A_APP_DTE,                                                             ');
         ADD('        A.APP_EVI_MONY         A_APP_EVI_MONY,                                                        ');
         ADD('        A.APP_TOT_MONY         A_APP_TOT_MONY,                                                        ');
         ADD('        convert(char, A.BID_SEQ)              A_BID_SEQ,                                                             ');
         ADD('        A.REM                  A_REM,                                                                 ');
         ADD('        A.CASH_CD              A_CASH_CD,                                                             ');
         ADD('        A.ID                   A_ID,                                                                  ');
         ADD('        A.USER_DATE            A_USER_DATE,                                                           ');
         ADD('        B.VENDOR_NM            B_VENDOR_NM,                                                           ');
         ADD('        B.PRESI                B_PRESI,                                                               ');
         ADD('        B.ADDR                 B_ADDR,                                                                ');
         ADD('        Substring(B.BIZSNO,1,3)||''-''||Substring(B.BIZSNO,4,2)||''-''||Substring(B.BIZSNO,6,5) B_BIZSNO,    ');
         ADD('        B.PHONE1               B_PHONE1,                                                                      ');
         ADD('        '' '' StateFlg                                                                   ');
         ADD(' from   GEAPPCCT A, GEVNDIFT B                                                                  ');
         ADD(' where  A.APP_VEN_NO = B.VENDOR_CD                                                              ');
         ADD(' and    A.BID_CLS    = :I_BID_CLS                                                         ');
         ADD(' and    A.DEPT_CD    = :I_DEPT_CD                                                         ');
         ADD(' and    A.YR         = :I_YR                                                              ');
         ADD(' and    A.SEQ        = convert(integer, :I_SEQ)                                                              ');
         CDS_M.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
         CDS_M.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         CDS_M.Parameters.ParamByName('I_YR').Value := sedYear.Text;
         CDS_M.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
      end;
   CDS_M.Active := True;
end;

procedure TGE3401S0.bbtSearchClick(Sender: TObject);
var
   wMony20: Single;
begin
   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try

      CDS_M_OPEN;

      if CDS_M.RecordCount < 1 then
         begin                                    // 응찰 자료가 없는 경우
            showmessage('업체 별 응찰 자료가 없습니다, 확인 후 다시 작업하세요!!');
            Exit;
         end;
      CDSet2.Active := False;
      with CDSet2.SQL do
         begin
            Clear;
            ADD('select BID_CLS,                 ');
            ADD('       DEPT_CD,                 ');
            ADD('       YR,                      ');
            ADD('       SEQ,                     ');
            ADD('       NAT_CLS,                 ');
            ADD('       WRK_DTE,                 ');
            ADD('       INS_PER,                 ');
            ADD('       TOT_MONY,                ');
            ADD('       PROC_END_CD,             ');
            ADD('       PROC_END_DTE,            ');
            ADD('       CNSLT_NO,                ');
            ADD('       BUD_AGRE_NO,             ');
            ADD('       BUD_AGRE_MONY,           ');
            ADD('       REM,                     ');
            ADD('       ID,                      ');
            ADD('       USER_DATE                ');
            ADD('from   GEBIDDCT                    ');
            ADD('where  BID_CLS   = :I_BID_CLS      ');
            ADD('and    DEPT_CD   = :I_DEPT_CD      ');
            ADD('and    YR        = :I_YR           ');
            ADD('and    SEQ       = convert(integer, :I_SEQ)           ');
            CDSet2.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
            CDSet2.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
            CDSet2.Parameters.ParamByName('I_YR').Value := sedYear.Text;
            CDSet2.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
         end;
      CDSet3.Active := False;
      with CDSet3.SQL do
         begin
            Clear;
            ADD(' select	A.BID_CLS      A_BID_CLS,                                                      ');
            ADD('	 A.DEPT_CD             A_DEPT_CD,                                         ');
            ADD('	 A.YR                  A_YR,                                              ');
            ADD('	 A.SEQ                 A_SEQ,                                             ');
            ADD('	 A.LINE_NO             A_LINE_NO,                                         ');
            ADD('	 A.SEQ_NO              A_SEQ_NO,                                          ');
            ADD('	 A.ACCT_CD             A_ACCT_CD,                                         ');
            ADD('	 A.BID_CLS_CD          A_BID_CLS_CD,                                      ');
            ADD('	 A.BID_GRP_CD          A_BID_GRP_CD,                                      ');
            ADD('  A.ASSET_CLS||''-''||A.MTR_CD||''-''||A.MTR_SUBCD MTR_NO,	                ');
            ADD('	 A.ASSET_CLS           A_ASSET_CLS,                                       ');
            ADD('	 A.MTR_CD              A_MTR_CD,                                          ');
            ADD('	 A.MTR_SUBCD           A_MTR_SUBCD,                                       ');
            ADD('	 A.MAKER_CD_1          A_MAKER_CD_1,                                      ');
            ADD('	 A.INS_M1              A_INS_M1,                                          ');
            ADD('	 A.MAKER_CD_2          A_MAKER_CD_2,                                      ');
            ADD('	 A.INS_M2              A_INS_M2,                                          ');
            ADD('	 A.MAKER_CD_3          A_MAKER_CD_3,                                      ');
            ADD('	 A.INS_M3              A_INS_M3,                                          ');
            ADD('	 A.MAKER_CD_4          A_MAKER_CD_4,                                      ');
            ADD('	 A.INS_M4              A_INS_M4,                                          ');
            ADD('	 A.MAKER_CD_5          A_MAKER_CD_5,                                      ');
            ADD('	 A.INS_M5              A_INS_M5,                                          ');
            ADD('  A.INS_MONY            A_INS_MONY,                                        ');
            ADD('	 A.INS_BO              A_INS_BO,                                          ');
            ADD('	 A.INS_PER             A_INS_PER,                                         ');
            ADD('	 A.INS_S_MONY          A_INS_S_MONY,                                      ');
            ADD('	 A.BEF_PRC             A_BEF_PRC,                                         ');
            ADD('	 A.QTY                 A_QTY,                                             ');
            ADD('	 A.SER_PRC             A_SER_PRC,                                         ');
            ADD('	 A.SER_RAT             A_SER_RAT,                                         ');
            ADD('	 A.MONY                A_MONY,                                            ');
            ADD('	 A.WIN_VEN_CD          A_WIN_VEN_CD,                                      ');
            ADD('	 isnull(A.WIN_MONY, 0)   A_WIN_MONY,                                      ');
            ADD('  isnull(A.WIN_RAT, 0)    A_WIN_RAT,                                       ');
            ADD('	 A.REM                 A_REM,                                             ');
            ADD('	 A.BUD_AGRE_NO         A_BUD_AGRE_NO,                                     ');
            ADD('	 A.BUD_AGRE_MONY       A_BUD_AGRE_MONY,                                   ');
            ADD('	 A.CNSLT_NO            A_CNSLT_NO,                                        ');
            ADD('	 A.CONT_NO             A_CONT_NO,                                         ');
            ADD('	 isnull(A.NOWIN_CNT,0)  A_NOWIN_CNT,                                      ');
            ADD('	 A.MID_MAN_YN          A_MID_MAN_YN,                                      ');
            ADD('	 A.END_YN              A_END_YN,                                          ');
            ADD('	 isnull(A.CHO_MAKER_NO,0) A_CHO_MAKER_NO,                                 ');
            ADD('	 B.ACCT_CD             B_ACCT_CD,                                         ');
            ADD('	 B.MTR_NM_KOR          B_MTR_NM_KOR,                                      ');
            ADD('	 B.SZ                  B_SZ,                                              ');
            ADD('	 B.UNT                 B_UNT,                                             ');
            ADD('	 isnull(B.INS_PRC,0)      B_INS_PRC,                                      ');
            ADD('	 isnull(A.WIN_MONY,0) -   A.SER_PRC WIN_MIN_MONY,                         ');
            ADD('	 convert(char, '' '') BUY_REQ_NO,                                         ');
            ADD('	 convert(integer, ''0'')   WIN_CNT,                                       ');
            ADD('	 convert(char, '' '') WIN_VEN_NM,                                         ');
            ADD('  C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1             ');
            ADD('                     when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2             ');
            ADD('                     when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3             ');
            ADD('                     when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4             ');
            ADD('                     when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5             ');
            ADD('                     end),																		              ');
            ADD('  C_INS_MO 	= (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)       ');
            ADD('                     when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0)       ');
            ADD('                     end)																		              ');
            ADD('  from	GEBIDDDT A, GEMTCDIT B                                              ');
            ADD('  where   B.ASSET_CLS  = A.ASSET_CLS                                       ');
            ADD('  and     B.MTR_CD     = A.MTR_CD                                          ');
            ADD('  and     B.MTR_SUBCD  = A.MTR_SUBCD                                       ');
            ADD('  and     B.BUY_REQ_YN = ''Y''                                             ');
            ADD('  and     A.BID_CLS    = :I_BID_CLS                                        ');
            ADD('  and     A.DEPT_CD    = :I_DEPT_CD                                        ');
            ADD('  and     A.YR         = :I_YR                                             ');
            ADD('  and     A.SEQ        = convert(integer, :I_SEQ)                          ');
            CDSet3.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
            CDSet3.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
            CDSet3.Parameters.ParamByName('I_YR').Value := sedYear.Text;
            CDSet3.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
         end;

      CDSet2.Active := True;
      CDSet3.Active := True;

      if (CDSet2.RecordCount < 1) or
         (CDSet3.RecordCount < 1) then
         begin
            ShowMessage('입찰 자료가 없습니다, 확인 후 다시 하세요');
            exit;
         end;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3401S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      begin
         PostMessage(dbgd1.Handle, WM_KEYDOWN, VK_Tab, 0);
      end;
end;

procedure TGE3401S0.dbgd1TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;
end;

procedure TGE3401S0.PageControl2Change(Sender: TObject);
begin
   // 자료를 입찰방법에
   case PageControl2.ActivePage.PageIndex of
      0:
         begin                                    // 품목별 단가 입찰( 20배수 금액은 단가* 수량)
            Tab1_open;
         end;
      1:
         begin                                    // 품목별 비율 입찰
            Tab2_open;
         end;
      2:
         begin                                    // 그룹별 비율 입찰
            Tab3_open;
         end;
      3:
         begin                                    // 그룹별 단가 총액입찰 ( 20 배수 금액은 응찰가 / 예정단가 * 총액)
            Tab4_open;
         end;
      4:
         begin                                    // 금액 총액 입찰
            Tab5_open;
         end;
   end;
end;

procedure TGE3401S0.Tab1_open;                    // 품목별 단가 입찰
begin
   with CDS_TT3 do
      begin
         Active := False;
         with SQL do
            begin
               Clear;
               ADD('select A.APP_VEN_NO                            A_APP_VEN_NO,   ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) A_BID_NO,       ');
               ADD('       A.BID_CLS                               A_BID_CLS,      ');
               ADD('       A.DEPT_CD			        A_DEPT_CD,      ');
               ADD('       A.YR					A_YR,           ');
               ADD('       A.SEQ					A_SEQ,          ');
               ADD('       A.BID_SEQ				A_BID_SEQ,      ');
               ADD('       A.BID_CLS_CD                            A_BID_CLS_CD,   ');
               ADD('       A.BID_GRP_CD                            A_BID_GRP_CD,   ');
               ADD('       A.APP_MONY				A_APP_MONY,     ');
               ADD('       A.APP_RAT                               A_APP_RAT,      ');
               ADD('       isnull(A.WIN_MIN_MONY, 0)                  A_WIN_MIN_MONY, ');
               ADD('        isnull(A.WIN_MONY, 0) 			A_WIN_MONY,     ');
               ADD('       A.WIN_CLS_CD				A_WIN_CLS_CD,   ');
               ADD('        A.MAKER_CD                              A_MAKER_CD,     ');
               ADD('        A.INS_MONY                              A_INS_MONY,     ');
               ADD('       A.REM					A_REM,          ');
               ADD('        B.MAKER_NM                              W_MAKER_NM,     ');
               ADD('        C.VENDOR_NM                             W_VENDOR_NM,    ');
               ADD('        D.SEQ_NO                                W_SEQ_NO,       ');
               ADD('        D.QTY                                   W_QTY,          ');
               ADD('       E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO,       ');
               ADD('       E.ASSET_CLS                             W_ASSET_CLS,    ');
               ADD('        E.MTR_CD                                W_MTR_CD,       ');
               ADD('        E.MTR_SUBCD                             W_MTR_SUBCD,    ');
               ADD('        E.MTR_NM_KOR                            W_MTR_NM_KOR,   ');
               ADD('        E.SZ                                    W_SZ,           ');
               ADD('        E.UNT                                   W_UNT,          ');
               ADD('        '''' StateFlag,                                           ');
               ADD('        '''' EXP_NM                                               ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E       ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                                  ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                                 ');
               ADD('and    A.BID_CLS_CD    = ''3''                                            ');
               ADD('and    A.BID_CLS       = D.BID_CLS                                      ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                                      ');
               ADD('and    A.YR            = D.YR                                           ');
               ADD('and    A.SEQ           = D.SEQ                                          ');
               ADD('and    A.BID_GRP_CD    = convert(char, D.LINE_NO)                                      ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                                    ');
               ADD('and    D.MTR_CD        = E.MTR_CD                                       ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                                    ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                                            ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)         ');
               ADD('and    A.APP_MONY      > 0                                              ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                              ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                               ');
               ADD('and    A.YR            = :I_YR                                    ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)                                    ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)                                ');
               ADD('Order  by A.APP_VEN_NO, D.SEQ_NO                                        ');

            end;
         with CDS_TT3.Parameters do
            begin
               ParamByName('I_APP_VEN_NO').Value := CDS_M.FieldByName('A_APP_VEN_NO').AsString;
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := Trim(edtNum.Text);
               ParamByName('I_BID_SEQ').Value := Trim(edtNum_Bidseq.Text);
            end;
         Active := True;
      end;                                        // with CDS_TT3 do
end;

procedure TGE3401S0.Tab2_open;                    // 품목별 비율 입찰
var
   i: Integer;
begin
   with CDS_TT1 do
      begin
         Active := False;
         with SQL do
            begin
               Clear;
               ADD('select  A.APP_VEN_NO                            A_APP_VEN_NO,     ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) A_BID_NO,         ');
               ADD('       A.BID_CLS                               A_BID_CLS,        ');
               ADD('       A.DEPT_CD			        A_DEPT_CD,        ');
               ADD('       A.YR									A_YR,             ');
               ADD('       A.SEQ									A_SEQ,            ');
               ADD('       A.BID_SEQ							A_BID_SEQ,        ');
               ADD('       A.BID_CLS_CD          A_BID_CLS_CD,     ');
               ADD('       A.BID_GRP_CD          A_BID_GRP_CD,     ');
               ADD('       A.APP_MONY						A_APP_MONY,       ');
               ADD('       A.APP_RAT                               A_APP_RAT,        ');
               ADD('       isnull(A.WIN_MIN_MONY, 0)                  A_WIN_MIN_MONY,   ');
               ADD('       isnull(A.WIN_MONY, 0) 			A_WIN_MONY,       ');
               ADD('       A.WIN_CLS_CD				A_WIN_CLS_CD,     ');
               ADD('       A.MAKER_CD                              A_MAKER_CD,       ');
               ADD('       A.INS_MONY                              A_INS_MONY,       ');
               ADD('       A.REM					A_REM,            ');
               ADD('       B.MAKER_NM                              W_MAKER_NM,       ');
               ADD('       C.VENDOR_NM                             W_VENDOR_NM,      ');
               ADD('       D.SEQ_NO                                W_SEQ_NO,         ');
               ADD('       D.QTY                                   W_QTY,            ');
               ADD('  			E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD    W_MTR_NO,         ');
               ADD('       E.ASSET_CLS                             W_ASSET_CLS,      ');
               ADD('       E.MTR_CD                                W_MTR_CD,         ');
               ADD('       E.MTR_SUBCD                             W_MTR_SUBCD,   	  ');
               ADD('       E.MTR_NM_KOR                            W_MTR_NM_KOR,     ');
               ADD('       E.SZ                                    W_SZ,             ');
               ADD('       E.UNT                                   W_UNT,            ');
               ADD('       '''' StateFlag,                                             ');
               ADD('       '''' EXP_NM                                                 ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E         ');
               ADD('Where  A.MAKER_CD    *= B.MAKER_CD                                      ');
               ADD('and    A.APP_VEN_NO  *= C.VENDOR_CD                                     ');
               ADD('and    A.BID_CLS_CD  = ''1''                                                ');
               ADD('and    A.BID_CLS     = D.BID_CLS                                          ');
               ADD('and    A.DEPT_CD     = D.DEPT_CD                                          ');
               ADD('and    A.YR          = D.YR                                               ');
               ADD('and    A.SEQ         = D.SEQ                                              ');
               ADD('and    A.BID_GRP_CD  = convert(char, D.LINE_NO)                                          ');
               ADD('and    D.ASSET_CLS   = E.ASSET_CLS                                        ');
               ADD('and    D.MTR_CD      = E.MTR_CD                                           ');
               ADD('and    D.MTR_SUBCD   = E.MTR_SUBCD                                        ');
               ADD('and    E.BUY_REQ_YN  = ''Y''                                                ');
               ADD('and    A.APP_VEN_NO  = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)             ');
               ADD('and    A.APP_RAT     > 0                                                  ');
               ADD('and    A.BID_CLS     = :I_BID_CLS                                   ');
               ADD('and    A.DEPT_CD     = :I_DEPT_CD                                   ');
               ADD('and    A.YR          = :I_YR                                        ');
               ADD('and    A.SEQ         = convert(integer, :I_SEQ)                                        ');
               ADD('and    A.BID_SEQ     = convert(integer, :I_BID_SEQ)                                    ');
               ADD('Order  by A.APP_VEN_NO, D.SEQ_NO                                          ');
            end;

         with CDS_TT1.Parameters do
            begin
               ParamByName('I_APP_VEN_NO').Value := CDS_M.FieldByName('A_APP_VEN_NO').AsString;
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
            end;
         Active := True;
      end;                                        // with CDS_TT3 do
end;

procedure TGE3401S0.Tab3_open;                    // 그룹별 비율 입찰
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''2''';
         Filter := Filter + ' And A_APP_RAT <> ''0''';
         Filtered := True;

         First;
         DisableControls;
         while not EOF do
            begin
               Edit;
               with CDS_GRP do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO               A_SEQ_NO,                                                        ');
                           ADD('       A.ACCT_CD              A_ACCT_CD,                                                       ');
                           ADD('       A.BID_CLS_CD           A_BID_CLS_CD,                                                    ');
                           ADD('       A.BID_GRP_CD           A_BID_GRP_CD,                                                    ');
                           ADD('       A.ASSET_CLS            A_ASSET_CLS,                                                     ');
                           ADD('       A.MTR_CD               A_MTR_CD,                                                        ');
                           ADD('       A.MTR_SUBCD            A_MTR_SUBCD,                                                     ');
                           ADD('       A.MAKER_CD_1           A_MAKER_CD_1,                                                    ');
                           ADD('       A.INS_M1               A_INS_M1,                                                        ');
                           ADD('       A.MAKER_CD_2           A_MAKER_CD_2,                                                    ');
                           ADD('       A.INS_M2               A_INS_M2,                                                        ');
                           ADD('       A.MAKER_CD_3           A_MAKER_CD_3,                                                    ');
                           ADD('       A.INS_M3               A_INS_M3,                                                        ');
                           ADD('       A.MAKER_CD_4           A_MAKER_CD_4,                                                    ');
                           ADD('       A.INS_M4               A_INS_M4,                                                        ');
                           ADD('       A.MAKER_CD_5           A_MAKER_CD_5,                                                    ');
                           ADD('       A.INS_M5               A_INS_M5,                                                        ');
                           ADD('       A.INS_MONY             A_INS_MONY,                                                      ');
                           ADD('       A.INS_BO               A_INS_BO,                                                        ');
                           ADD('       A.INS_PER              A_INS_PER,                                                       ');
                           ADD('       A.INS_S_MONY           A_INS_S_MONY,                                                    ');
                           ADD('       A.BEF_PRC              A_BEF_PRC,                                                       ');
                           ADD('       A.QTY                  A_QTY,                                                           ');
                           ADD('       A.SER_PRC              A_SER_PRC,                                                       ');
                           ADD('       A.SER_RAT              A_SER_RAT,                                                       ');
                           ADD('       A.MONY                 A_MONY,                                                          ');
                           ADD('       A.WIN_VEN_CD           A_WIN_VEN_CD,                                                    ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,                                             ');
                           ADD('       isnull(A.WIN_RAT,0)   A_WIN_RAT,                                              ');
                           ADD('       A.REM                 A_REM,                                                               ');
                           ADD('       A.BUD_AGRE_NO        A_BUD_AGRE_NO,                                                       ');
                           ADD('       A.BUD_AGRE_MONY      A_BUD_AGRE_MONY,                                                     ');
                           ADD('       A.CNSLT_NO           A_CNSLT_NO,                                                          ');
                           ADD('       A.CONT_NO            A_CONT_NO,                                                           ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,                                            ');
                           ADD('       A.MID_MAN_YN           A_MID_MAN_YN,                                                    ');
                           ADD('       A.END_YN               A_END_YN,                                                        ');
                           ADD('       B.ACCT_CD              B_ACCT_CD,                                                       ');
                           ADD('       B.MTR_NM_KOR           B_MTR_NM_KOR,                                                    ');
                           ADD('       B.SZ                   B_SZ,                                                            ');
                           ADD('       B.UNT                  B_UNT,                                                           ');
                           ADD('       C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1                               ');
                           ADD('                          when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2                               ');
                           ADD('                          when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3                               ');
                           ADD('                          when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4                               ');
                           ADD('                          when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5 end),                 ');
                           ADD('       C_INS_MO = (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0) end),        	   ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                                             ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                                                     ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                                                        ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                                                     ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                                           ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                                                 ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                                                 ');
                           ADD('and    A.YR             = :I_YR                                                      ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                   ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                                              ');
                           ADD('and    A.BID_GRP_CD     = :I_BID_GRP_CD                                              ');
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_GRP.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_GRP.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;
               if FieldByName('A_APP_RAT').AsFloat > 0 then
                  begin
                     FieldByName('EXP_NM').AsString := CDS_GRP.FieldByName('B_MTR_NM_KOR').AsString
                        + '    외 '
                        + IntToStr(CDS_GRP.RecordCount - 1)
                        + ' 건';
                     FieldByName('W_ASSET_CLS').AsString := CDS_GRP.FieldByName('A_ASSET_CLS').AsString;
                     FieldByName('W_MTR_CD').AsString := CDS_GRP.FieldByName('A_MTR_CD').AsString;
                     FieldByName('W_MTR_SUBCD').AsString := CDS_GRP.FieldByName('A_MTR_SUBCD').AsString;
                  end;
               Post;

               Next;
            end;

         //      IndexFieldNames := 'A_BID_GRP_CD';
         EnableControls;
      end;                                        // with CDS_T do
end;

procedure TGE3401S0.Tab4_open;                    // 그룹별 단가 입찰
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''4''';
         Filter := Filter + ' And A_APP_MONY <> ''0''';
         Filtered := True;

         First;
         DisableControls;
         while not EOF do
            begin
               Edit;
               with CDS_GRP do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO               A_SEQ_NO,                                                        ');
                           ADD('       A.ACCT_CD              A_ACCT_CD,                                                       ');
                           ADD('       A.BID_CLS_CD           A_BID_CLS_CD,                                                    ');
                           ADD('       A.BID_GRP_CD           A_BID_GRP_CD,                                                    ');
                           ADD('       A.ASSET_CLS            A_ASSET_CLS,                                                     ');
                           ADD('       A.MTR_CD               A_MTR_CD,                                                        ');
                           ADD('       A.MTR_SUBCD            A_MTR_SUBCD,                                                     ');
                           ADD('       A.MAKER_CD_1           A_MAKER_CD_1,                                                    ');
                           ADD('       A.INS_M1               A_INS_M1,                                                        ');
                           ADD('       A.MAKER_CD_2           A_MAKER_CD_2,                                                    ');
                           ADD('       A.INS_M2               A_INS_M2,                                                        ');
                           ADD('       A.MAKER_CD_3           A_MAKER_CD_3,                                                    ');
                           ADD('       A.INS_M3               A_INS_M3,                                                        ');
                           ADD('       A.MAKER_CD_4           A_MAKER_CD_4,                                                    ');
                           ADD('       A.INS_M4               A_INS_M4,                                                        ');
                           ADD('       A.MAKER_CD_5           A_MAKER_CD_5,                                                    ');
                           ADD('       A.INS_M5               A_INS_M5,                                                        ');
                           ADD('       A.INS_MONY             A_INS_MONY,                                                      ');
                           ADD('       A.INS_BO               A_INS_BO,                                                        ');
                           ADD('       A.INS_PER              A_INS_PER,                                                       ');
                           ADD('       A.INS_S_MONY           A_INS_S_MONY,                                                    ');
                           ADD('       A.BEF_PRC              A_BEF_PRC,                                                       ');
                           ADD('       A.QTY                  A_QTY,                                                           ');
                           ADD('       A.SER_PRC              A_SER_PRC,                                                       ');
                           ADD('       A.SER_RAT              A_SER_RAT,                                                       ');
                           ADD('       A.MONY                 A_MONY,                                                          ');
                           ADD('       A.WIN_VEN_CD           A_WIN_VEN_CD,                                                    ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,                                             ');
                           ADD('       isnull(A.WIN_RAT,0)   A_WIN_RAT,                                              ');
                           ADD('       A.REM                 A_REM,                                                               ');
                           ADD('       A.BUD_AGRE_NO        A_BUD_AGRE_NO,                                                       ');
                           ADD('       A.BUD_AGRE_MONY      A_BUD_AGRE_MONY,                                                     ');
                           ADD('       A.CNSLT_NO           A_CNSLT_NO,                                                          ');
                           ADD('       A.CONT_NO            A_CONT_NO,                                                           ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,                                            ');
                           ADD('       A.MID_MAN_YN           A_MID_MAN_YN,                                                    ');
                           ADD('       A.END_YN               A_END_YN,                                                        ');
                           ADD('       B.ACCT_CD              B_ACCT_CD,                                                       ');
                           ADD('       B.MTR_NM_KOR           B_MTR_NM_KOR,                                                    ');
                           ADD('       B.SZ                   B_SZ,                                                            ');
                           ADD('       B.UNT                  B_UNT,                                                           ');
                           ADD('       C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1                               ');
                           ADD('                          when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2                               ');
                           ADD('                          when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3                               ');
                           ADD('                          when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4                               ');
                           ADD('                          when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5 end),                 ');
                           ADD('       C_INS_MO = (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0) end),        	   ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                                             ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                                                     ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                                                        ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                                                     ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                                           ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                                                 ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                                                 ');
                           ADD('and    A.YR             = :I_YR                                                      ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                   ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                                              ');
                           ADD('and    A.BID_GRP_CD     = :I_BID_GRP_CD                                              ');
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_GRP.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_GRP.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;

               if FieldByName('A_APP_MONY').AsFloat > 0 then
                  begin
                     FieldByName('EXP_NM').AsString := CDS_GRP.FieldByName('B_MTR_NM_KOR').AsString
                        + '    외 '
                        + IntToStr(CDS_GRP.RecordCount - 1)
                        + ' 건';
                     FieldByName('W_ASSET_CLS').AsString := CDS_GRP.FieldByName('A_ASSET_CLS').AsString;
                     FieldByName('W_MTR_CD').AsString := CDS_GRP.FieldByName('A_MTR_CD').AsString;
                     FieldByName('W_MTR_SUBCD').AsString := CDS_GRP.FieldByName('A_MTR_SUBCD').AsString;
                  end;
               Post;

               Next;
            end;

         //      IndexFieldNames := 'A_BID_GRP_CD';
         EnableControls;
      end;                                        // with CDS_T do
end;

procedure TGE3401S0.Tab5_open;                    // 금액 총액 입찰
begin
   with CDS_T do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''5''';
         Filter := Filter + ' And A_APP_MONY <> ''0''';
         Filtered := True;

         First;
         DisableControls;
         while not EOF do
            begin
               Edit;
               with CDS_GRP do
                  begin
                     Active := False;
                     with SQL do
                        begin
                           Clear;
                           ADD('select A.SEQ_NO               A_SEQ_NO,                                                        ');
                           ADD('       A.ACCT_CD              A_ACCT_CD,                                                       ');
                           ADD('       A.BID_CLS_CD           A_BID_CLS_CD,                                                    ');
                           ADD('       A.BID_GRP_CD           A_BID_GRP_CD,                                                    ');
                           ADD('       A.ASSET_CLS            A_ASSET_CLS,                                                     ');
                           ADD('       A.MTR_CD               A_MTR_CD,                                                        ');
                           ADD('       A.MTR_SUBCD            A_MTR_SUBCD,                                                     ');
                           ADD('       A.MAKER_CD_1           A_MAKER_CD_1,                                                    ');
                           ADD('       A.INS_M1               A_INS_M1,                                                        ');
                           ADD('       A.MAKER_CD_2           A_MAKER_CD_2,                                                    ');
                           ADD('       A.INS_M2               A_INS_M2,                                                        ');
                           ADD('       A.MAKER_CD_3           A_MAKER_CD_3,                                                    ');
                           ADD('       A.INS_M3               A_INS_M3,                                                        ');
                           ADD('       A.MAKER_CD_4           A_MAKER_CD_4,                                                    ');
                           ADD('       A.INS_M4               A_INS_M4,                                                        ');
                           ADD('       A.MAKER_CD_5           A_MAKER_CD_5,                                                    ');
                           ADD('       A.INS_M5               A_INS_M5,                                                        ');
                           ADD('       A.INS_MONY             A_INS_MONY,                                                      ');
                           ADD('       A.INS_BO               A_INS_BO,                                                        ');
                           ADD('       A.INS_PER              A_INS_PER,                                                       ');
                           ADD('       A.INS_S_MONY           A_INS_S_MONY,                                                    ');
                           ADD('       A.BEF_PRC              A_BEF_PRC,                                                       ');
                           ADD('       A.QTY                  A_QTY,                                                           ');
                           ADD('       A.SER_PRC              A_SER_PRC,                                                       ');
                           ADD('       A.SER_RAT              A_SER_RAT,                                                       ');
                           ADD('       A.MONY                 A_MONY,                                                          ');
                           ADD('       A.WIN_VEN_CD           A_WIN_VEN_CD,                                                    ');
                           ADD('       isnull(A.WIN_MONY,0)  A_WIN_MONY,                                             ');
                           ADD('       isnull(A.WIN_RAT,0)   A_WIN_RAT,                                              ');
                           ADD('       A.REM                 A_REM,                                                               ');
                           ADD('       A.BUD_AGRE_NO        A_BUD_AGRE_NO,                                                       ');
                           ADD('       A.BUD_AGRE_MONY      A_BUD_AGRE_MONY,                                                     ');
                           ADD('       A.CNSLT_NO           A_CNSLT_NO,                                                          ');
                           ADD('       A.CONT_NO            A_CONT_NO,                                                           ');
                           ADD('       isnull(A.NOWIN_CNT,0) A_NOWIN_CNT,                                            ');
                           ADD('       A.MID_MAN_YN           A_MID_MAN_YN,                                                    ');
                           ADD('       A.END_YN               A_END_YN,                                                        ');
                           ADD('       B.ACCT_CD              B_ACCT_CD,                                                       ');
                           ADD('       B.MTR_NM_KOR           B_MTR_NM_KOR,                                                    ');
                           ADD('       B.SZ                   B_SZ,                                                            ');
                           ADD('       B.UNT                  B_UNT,                                                           ');
                           ADD('       C_MAKER_CD = (case when A.CHO_MAKER_NO = 1 then A.MAKER_CD_1                               ');
                           ADD('                          when A.CHO_MAKER_NO = 2 then A.MAKER_CD_2                               ');
                           ADD('                          when A.CHO_MAKER_NO = 3 then A.MAKER_CD_3                               ');
                           ADD('                          when A.CHO_MAKER_NO = 4 then A.MAKER_CD_4                               ');
                           ADD('                          when A.CHO_MAKER_NO = 5 then A.MAKER_CD_5 end),                 ');
                           ADD('       C_INS_MO = (case when A.CHO_MAKER_NO = 1 then isnull(A.INS_M1,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 2 then isnull(A.INS_M2,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 3 then isnull(A.INS_M3,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 4 then isnull(A.INS_M4,0)                   ');
                           ADD('                        when A.CHO_MAKER_NO = 5 then isnull(A.INS_M5,0) end),        	   ');
                           ADD('from   GEBIDDDT A, GEMTCDIT B                                                             ');
                           ADD('where  B.ASSET_CLS      = A.ASSET_CLS                                                     ');
                           ADD('and    B.MTR_CD         = A.MTR_CD                                                        ');
                           ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD                                                     ');
                           ADD('and    B.BUY_REQ_YN     = ''Y''                                                           ');
                           ADD('and    A.BID_CLS        = :I_BID_CLS                                                 ');
                           ADD('and    A.DEPT_CD        = :I_DEPT_CD                                                 ');
                           ADD('and    A.YR             = :I_YR                                                      ');
                           ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                   ');
                           ADD('and    A.BID_CLS_CD     = :I_BID_CLS_CD                                              ');
                           ADD('and    A.BID_GRP_CD     = :I_BID_GRP_CD                                              ');
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS').Value := CDS_T.FieldByName('A_BID_CLS').AsString;
                           CDS_GRP.Parameters.ParamByName('I_DEPT_CD').Value := CDS_T.FieldByName('A_DEPT_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_YR').Value := CDS_T.FieldByName('A_YR').AsString;
                           CDS_GRP.Parameters.ParamByName('I_SEQ').Value := CDS_T.FieldByName('A_SEQ').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_GRP_CD').Value := CDS_T.FieldByName('A_BID_GRP_CD').AsString;
                           CDS_GRP.Parameters.ParamByName('I_BID_CLS_CD').Value := CDS_T.FieldByName('A_BID_CLS_CD').AsString;
                        end;
                     Active := True;
                  end;

               if FieldByName('A_APP_MONY').AsFloat > 0 then
                  begin
                     FieldByName('EXP_NM').AsString := CDS_GRP.FieldByName('B_MTR_NM_KOR').AsString
                        + '    외 '
                        + IntToStr(CDS_GRP.RecordCount - 1)
                        + ' 건';

                     FieldByName('W_ASSET_CLS').AsString := CDS_GRP.FieldByName('A_ASSET_CLS').AsString;
                     FieldByName('W_MTR_CD').AsString := CDS_GRP.FieldByName('A_MTR_CD').AsString;
                     FieldByName('W_MTR_SUBCD').AsString := CDS_GRP.FieldByName('A_MTR_SUBCD').AsString;
                  end;
               Post;

               Next;
            end;

         //      IndexFieldNames := 'A_BID_GRP_CD';
         EnableControls;
      end;                                        // with CDS_T do
end;

procedure TGE3401S0.DS_MDataChange(Sender: TObject; Field: TField);
begin
   if PageControl2.Enabled = False then
      PageControl2.Enabled := True;
   CDS_T.Active := False;
   with CDS_T.SQL do
      begin
         Clear;
         ADD('select  A.APP_VEN_NO                           A_APP_VEN_NO,   ');
         ADD('        A.BID_CLS                              A_BID_CLS,      ');
         ADD('        A.DEPT_CD			       A_DEPT_CD,      ');
         ADD('        A.YR				       A_YR,           ');
         ADD('        A.SEQ				       A_SEQ,          ');
         ADD('        A.BID_SEQ			       A_BID_SEQ,      ');
         ADD('        A.BID_CLS_CD                           A_BID_CLS_CD,   ');
         ADD('        A.BID_GRP_CD                           A_BID_GRP_CD,   ');
         ADD('        A.APP_MONY			       A_APP_MONY,     ');
         ADD('        A.APP_RAT                              A_APP_RAT,      ');
         ADD('        isnull(A.WIN_MIN_MONY, 0)                 A_WIN_MIN_MONY, ');
         ADD('        isnull(A.WIN_MONY, 0) 		       A_WIN_MONY,     ');
         ADD('        A.WIN_CLS_CD			       A_WIN_CLS_CD,   ');
         ADD('        A.MAKER_CD                             A_MAKER_CD,     ');
         ADD('        A.INS_MONY                             A_INS_MONY,     ');
         ADD('        A.REM				       A_REM,          ');
         ADD('        B.MAKER_NM                             W_MAKER_NM,     ');
         ADD('        C.VENDOR_NM                            W_VENDOR_NM,    ');
         ADD('        convert(char, '' '')  StateFlag,                                         ');
         ADD('        convert(integer, 0)   W_SEQ_NO,                                          ');
         ADD('        convert(char, '' '')  W_MTR_NM_KOR,                                      ');
         ADD('        convert(char, '' '')  W_SZ,                                              ');
         ADD('        convert(char, '' '')  W_UNT,                                             ');
         ADD('        convert(float, 0)		 W_QTY,                                             ');
         ADD('        convert(char, '' '')  EXP_NM,                                            ');
         ADD('        convert(char, '' '')  W_ASSET_CLS,                                       ');
         ADD('        convert(char, '' '')  W_MTR_CD,                                          ');
         ADD('        convert(char, '' '')  W_MTR_SUBCD                                        ');
         ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C                              ');
         ADD('Where  A.MAKER_CD       *= B.MAKER_CD                                ');
         ADD('and    A.APP_VEN_NO     *= C.VENDOR_CD                               ');
         ADD('and    A.APP_VEN_NO     = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)       ');
         ADD('and    A.BID_CLS        = :I_BID_CLS                             ');
         ADD('and    A.DEPT_CD        = :I_DEPT_CD                             ');
         ADD('and    A.YR             = :I_YR                                  ');
         ADD('and    A.SEQ            = convert(integer, :I_SEQ)                                  ');
         ADD('and    A.BID_SEQ        = convert(integer, :I_BID_SEQ)                              ');
         ADD('Order  by A.BID_CLS_CD, A.BID_GRP_CD                                   ');
         CDS_T.Parameters.ParamByName('I_APP_VEN_NO').Value := CDS_M.FieldByName('A_APP_VEN_NO').AsString;
         CDS_T.Parameters.ParamByName('I_BID_CLS').Value := stxType.Caption;
         CDS_T.Parameters.ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         CDS_T.Parameters.ParamByName('I_YR').Value := sedYear.Text;
         CDS_T.Parameters.ParamByName('I_SEQ').Value := Trim(edtNum.Text);
         CDS_T.Parameters.ParamByName('I_BID_SEQ').Value := Trim(edtNum_Bidseq.Text);
      end;
   CDS_T.Active := True;
   PageControl2Change(PageControl2);

end;

procedure TGE3401S0.DS_TDataChange(Sender: TObject; Field: TField);
begin                                             // 입찰물품의 입찰방법을 점검하여 응찰을 가져온다.
   {   if not(CDSet3.Active) then Exit;

      CDS_T1.Active := False;
      with EP_T1.SelectRPC.Params do begin
         ParamByName('I_BID_CLS').Value    := stxType.Caption;
         ParamByName('I_DEPT_CD').Value    := stxDept.Caption;
         ParamByName('I_YR').Value         := sedYear.Text;
         ParamByName('I_SEQ').Value        := edtNum.Text;
         ParamByName('I_BID_SEQ').Value    := edtNum_Bidseq.Value;
         ParamByName('I_BID_CLS_CD').Value := CDSet3.FieldByName('A_BID_CLS_CD').AsString;

         if (CDSet3.FieldByName('A_BID_CLS_CD').AsString = '1') or
            (CDSet3.FieldByName('A_BID_CLS_CD').AsString = '3') then
             begin
                ParamByName('I_BID_GL_CD').Value := CDSet3.FieldByName('A_LINE_NO').AsString
             end
         else
             begin
                ParamByName('I_BID_GL_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
             end;
      end;
      CDS_T1.Active := True;}
end;

procedure TGE3401S0.dbgd6TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;
end;

procedure TGE3401S0.dbgd2TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_TT3.IndexFieldNames := Column.FieldName;

end;

procedure TGE3401S0.dbgd3TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_TT1.IndexFieldNames := Column.FieldName;

end;

procedure TGE3401S0.dbgd4TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_T.IndexFieldNames := Column.FieldName;

end;

procedure TGE3401S0.PageControl1Change(Sender: TObject);
begin
   // 응찰현황 조회 구분을 선택한다.
   case PageControl1.ActivePage.PageIndex of
      0:
         begin
         end;
      1:
         begin
         end;
   end;

end;

procedure TGE3401S0.dsr3DataChange(Sender: TObject; Field: TField);
begin
   CDS_T1.Active := False;
   with CDS_T1.SQL do
      begin
         Clear;
         ADD('select A.APP_VEN_NO                           A_APP_VEN_NO,      ');
         ADD('       A.BID_CLS                              A_BID_CLS,         ');
         ADD('       A.DEPT_CD			       A_DEPT_CD,         ');
         ADD('       A.YR				       A_YR,              ');
         ADD('       A.SEQ			    	       A_SEQ,             ');
         ADD('       A.BID_SEQ			       A_BID_SEQ,         ');
         ADD('       A.BID_CLS_CD                           A_BID_CLS_CD,      ');
         ADD('       A.BID_GRP_CD                           A_BID_GRP_CD,      ');
         ADD('       A.APP_MONY			       A_APP_MONY,        ');
         ADD('       A.APP_RAT                              A_APP_RAT,         ');
         ADD('       isnull(A.WIN_MIN_MONY, 0)                 A_WIN_MIN_MONY,    ');
         ADD('       isnull(A.WIN_MONY, 0) 		       A_WIN_MONY,        ');
         ADD('       A.WIN_CLS_CD			       A_WIN_CLS_CD,      ');
         ADD('       A.MAKER_CD                             A_MAKER_CD,        ');
         ADD('       A.INS_MONY                             A_INS_MONY,        ');
         ADD('       A.REM				       A_REM,             ');
         ADD('       B.VENDOR_NM                            B_APP_VEN_NM,      ');
         ADD('       W_BID_CLS_NM = (case when BID_CLS_CD = ''1'' then ''품목 비율''                      ');
         ADD('                            when BID_CLS_CD = ''2'' then ''그룹 비율''                      ');
         ADD('                            when BID_CLS_CD = ''3'' then ''품목 단가''                      ');
         ADD('                            when BID_CLS_CD = ''4'' then ''그룹 단가''                      ');
         ADD('                            when BID_CLS_CD = ''5'' then ''금액 총액'' end)         ');
         ADD('from   GEAPPCDT A, GEVNDIFT B                                             ');
         ADD('Where  A.APP_VEN_NO   *= B.VENDOR_CD                                    ');
         ADD('and    A.BID_CLS      = :I_BID_CLS                                  ');
         ADD('and    A.DEPT_CD      = :I_DEPT_CD                                  ');
         ADD('and    A.YR           = :I_YR                                       ');
         ADD('and    A.SEQ          = convert(integer, :I_SEQ)                                       ');
         ADD('and    A.BID_SEQ      = convert(integer, :I_BID_SEQ)                                  ');
         ADD('and    A.BID_CLS_CD   = :I_BID_CLS_CD                               ');
         ADD('and    A.BID_GRP_CD   = :I_BID_Gl_CD                                ');
         ADD('Order  by A.BID_CLS_CD, A.BID_GRP_CD, A.APP_VEN_NO                        ');
      end;
   with CDS_T1.Parameters do
      begin
         ParamByName('I_BID_CLS').Value := CDSet3.FieldByName('A_BID_CLS').AsString;
         ParamByName('I_DEPT_CD').Value := CDSet3.FieldByName('A_DEPT_CD').AsString;
         ParamByName('I_YR').Value := CDSet3.FieldByName('A_YR').AsString;
         ParamByName('I_SEQ').Value := CDSet3.FieldByName('A_SEQ').AsString;
         ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Value;
         ParamByName('I_BID_CLS_CD').Value := CDSet3.FieldByName('A_BID_CLS_CD').AsString;
         if (CDSet3.FieldByName('A_BID_CLS_CD').AsString = '1') or
            (CDSet3.FieldByName('A_BID_CLS_CD').AsString = '3') then
            begin
               ParamByName('I_BID_GL_CD').Value := CDSet3.FieldByName('A_LINE_NO').AsString
            end
         else
            begin
               ParamByName('I_BID_GL_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
            end;
      end;
   CDS_T1.Active := True;
end;

procedure TGE3401S0.bbt_PreviewClick(Sender: TObject);
begin
   case rg2.ItemIndex of
      0: GE3503R0 := TGE3503R0.Create(Application);
      1: GE3503R1 := TGE3503R1.Create(Application);
      2: GE3503R2 := TGE3503R2.Create(Application);
      3: GE3503R3 := TGE3503R3.Create(Application);
      4: GE3503R4 := TGE3503R4.Create(Application);
   end;

   case rg0.ItemIndex of
      0:
         begin
            AppVenNo := '';
         end;
      1:
         begin
            AppVenNo := CDS_M.FieldByName('A_APP_VEN_NO').AsString;
         end;
   end;

   case rg2.ItemIndex of
      0: Open_GE3503R0;                           // 품목별 단가
      1: Open_GE3503R1;                           // 품목별 비율
      2: Open_GE3503R2;                           // 그룹별 비율
      3: Open_GE3503R3;                           // 그룹별 단가
      4: Open_GE3503R4;                           // 금액 총액
   end;

   if (TBitBtn(Sender).Name = 'bbt_Preview') then
      begin
         case rg2.ItemIndex of
            0: GE3503R0.QuickRep1.Preview;
            1: GE3503R1.QuickRep1.Preview;
            2: GE3503R2.QuickRep1.Preview;
            3: GE3503R3.QuickRep1.Preview;
            4: GE3503R4.QuickRep1.Preview;
         end;
      end
   else
      begin
         case rg2.ItemIndex of
            0: GE3503R0.QuickRep1.Print;
            1: GE3503R1.QuickRep1.Print;
            2: GE3503R2.QuickRep1.Print;
            3: GE3503R3.QuickRep1.Print;
            4: GE3503R4.QuickRep1.Print;
         end;
      end;

   case rg2.ItemIndex of
      0: GE3503R0.Free;
      1: GE3503R1.Free;
      2: GE3503R2.Free;
      3: GE3503R3.Free;
      4: GE3503R4.Free;
   end;
end;

procedure TGE3401S0.Open_GE3503R0;
begin                                             // 품목별 단가
   with GE3503R0 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select  A.APP_VEN_NO                            A_APP_VEN_NO,        ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BID_NO,            ');
               ADD('       A.BID_CLS                               A_BID_CLS,           ');
               ADD('       A.DEPT_CD			        A_DEPT_CD,           ');
               ADD('       A.YR					A_YR,                ');
               ADD('       A.SEQ					A_SEQ,               ');
               ADD('        A.BID_SEQ				A_BID_SEQ,           ');
               ADD('        A.BID_CLS_CD                            A_BID_CLS_CD,        ');
               ADD('        A.BID_GRP_CD                            A_BID_GRP_CD,        ');
               ADD('        A.APP_MONY				A_APP_MONY,          ');
               ADD('        A.APP_RAT                               A_APP_RAT,           ');
               ADD('        isnull(A.WIN_MIN_MONY, 0)                  A_WIN_MIN_MONY,      ');
               ADD('        isnull(A.WIN_MONY, 0) 			A_WIN_MONY,          ');
               ADD('       A.WIN_CLS_CD				A_WIN_CLS_CD,        ');
               ADD('        A.MAKER_CD                              A_MAKER_CD,          ');
               ADD('        A.INS_MONY                              A_INS_MONY,          ');
               ADD('        A.REM					A_REM,               ');
               ADD('        B.MAKER_NM                              W_MAKER_NM,          ');
               ADD('        C.VENDOR_NM                             W_VENDOR_NM,         ');
               ADD('        D.SEQ_NO                                W_SEQ_NO,            ');
               ADD('        D.QTY                                   W_QTY,               ');
               ADD('       E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO,            ');
               ADD('         E.ASSET_CLS                             W_ASSET_CLS,         ');
               ADD('         E.MTR_CD                                W_MTR_CD,            ');
               ADD('         E.MTR_SUBCD                             W_MTR_SUBCD,         ');
               ADD('         E.MTR_NM_KOR                            W_MTR_NM_KOR,        ');
               ADD('         E.SZ                                    W_SZ,                ');
               ADD('         E.UNT                                   W_UNT,               ');
               ADD('         '''' StateFlag,                                                ');
               ADD('         '''' EXP_NM                                                    ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E            ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                                       ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                                      ');
               ADD('and    A.BID_CLS_CD    = ''3''                                                 ');
               ADD('and    A.BID_CLS       = D.BID_CLS                                           ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                                           ');
               ADD('and    A.YR            = D.YR                                                ');
               ADD('and    A.SEQ           = D.SEQ                                               ');
               ADD('and    A.BID_GRP_CD    = convert(char, D.LINE_NO)                                           ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                                         ');
               ADD('and    D.MTR_CD        = E.MTR_CD                                            ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                                         ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                                                 ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)              ');
               ADD('and    A.APP_MONY      > 0                                                   ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                                    ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                                    ');
               ADD('and    A.YR            = :I_YR                                         ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)                                         ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)                                     ');
               ADD('Order  by A.APP_VEN_NO, D.SEQ_NO                                             ');
            end;

         with CDS_T.Parameters do
            begin
               ParamByName('I_APP_VEN_NO').Value := AppVenNo;
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
            end;
         CDS_T.Active := True;
      end;                                        // GE3503R0 END
end;

procedure TGE3401S0.Open_GE3503R1;
begin                                             // 품목별 비율
   with GE3503R1 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select  A.APP_VEN_NO                            A_APP_VEN_NO,        ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BID_NO,            ');
               ADD('       A.BID_CLS                               A_BID_CLS,           ');
               ADD('       A.DEPT_CD			        A_DEPT_CD,           ');
               ADD('       A.YR					A_YR,                ');
               ADD('       A.SEQ					A_SEQ,               ');
               ADD('        A.BID_SEQ				A_BID_SEQ,           ');
               ADD('        A.BID_CLS_CD                            A_BID_CLS_CD,        ');
               ADD('        A.BID_GRP_CD                            A_BID_GRP_CD,        ');
               ADD('        A.APP_MONY				A_APP_MONY,          ');
               ADD('        A.APP_RAT                               A_APP_RAT,           ');
               ADD('        isnull(A.WIN_MIN_MONY, 0)                  A_WIN_MIN_MONY,      ');
               ADD('        isnull(A.WIN_MONY, 0) 			A_WIN_MONY,          ');
               ADD('       A.WIN_CLS_CD				A_WIN_CLS_CD,        ');
               ADD('        A.MAKER_CD                              A_MAKER_CD,          ');
               ADD('        A.INS_MONY                              A_INS_MONY,          ');
               ADD('        A.REM					A_REM,               ');
               ADD('        B.MAKER_NM                              W_MAKER_NM,          ');
               ADD('        C.VENDOR_NM                             W_VENDOR_NM,         ');
               ADD('        D.SEQ_NO                                W_SEQ_NO,            ');
               ADD('        D.QTY                                   W_QTY,               ');
               ADD('        E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO,            ');
               ADD('         E.ASSET_CLS                             W_ASSET_CLS,         ');
               ADD('         E.MTR_CD                                W_MTR_CD,            ');
               ADD('         E.MTR_SUBCD                             W_MTR_SUBCD,         ');
               ADD('         E.MTR_NM_KOR                            W_MTR_NM_KOR,        ');
               ADD('         E.SZ                                    W_SZ,                ');
               ADD('         E.UNT                                   W_UNT,               ');
               ADD('         '''' StateFlag,                                                ');
               ADD('         '''' EXP_NM                                                    ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E            ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                                       ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                                      ');
               ADD('and    A.BID_CLS_CD    = ''1''                                                 ');
               ADD('and    A.BID_CLS       = D.BID_CLS                                           ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                                           ');
               ADD('and    A.YR            = D.YR                                                ');
               ADD('and    A.SEQ           = D.SEQ                                               ');
               ADD('and    A.BID_GRP_CD    = convert(char, D.LINE_NO)                                           ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                                         ');
               ADD('and    D.MTR_CD        = E.MTR_CD                                            ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                                         ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                                                 ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)              ');
               ADD('and    A.APP_RAT      > 0                                                   ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                                    ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                                    ');
               ADD('and    A.YR            = :I_YR                                         ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)                                         ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)                                     ');
               ADD('Order  by A.APP_VEN_NO, D.SEQ_NO                                             ');
            end;
         with CDS_T.Parameters do
            begin
               ParamByName('I_APP_VEN_NO').Value := AppVenNo;
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
            end;
         CDS_T.Active := True;
      end;                                        // with CDS_T do
end;

procedure TGE3401S0.Open_GE3503R2;
begin                                             // 그룹별 비율
   with GE3503R2 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select  A.APP_VEN_NO                            A_APP_VEN_NO,        ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BID_NO,            ');
               ADD('       A.BID_CLS                               A_BID_CLS,           ');
               ADD('       A.DEPT_CD			        A_DEPT_CD,           ');
               ADD('       A.YR					A_YR,                ');
               ADD('       A.SEQ					A_SEQ,               ');
               ADD('        A.BID_SEQ				A_BID_SEQ,           ');
               ADD('        A.BID_CLS_CD                            A_BID_CLS_CD,        ');
               ADD('        A.BID_GRP_CD                            A_BID_GRP_CD,        ');
               ADD('        A.APP_MONY				A_APP_MONY,          ');
               ADD('        A.APP_RAT                               A_APP_RAT,           ');
               ADD('        isnull(A.WIN_MIN_MONY, 0)                  A_WIN_MIN_MONY,      ');
               ADD('        isnull(A.WIN_MONY, 0) 			A_WIN_MONY,          ');
               ADD('       A.WIN_CLS_CD				A_WIN_CLS_CD,        ');
               ADD('        A.MAKER_CD                              A_MAKER_CD,          ');
               ADD('        A.INS_MONY                              A_INS_MONY,          ');
               ADD('        A.REM					A_REM,               ');
               ADD('        B.MAKER_NM                              W_MAKER_NM,          ');
               ADD('        C.VENDOR_NM                             W_VENDOR_NM,         ');
               ADD('        D.SEQ_NO                                W_SEQ_NO,            ');
               ADD('        D.QTY                                   W_QTY,               ');
               ADD('        E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO,            ');
               ADD('         E.ASSET_CLS                             W_ASSET_CLS,         ');
               ADD('         E.MTR_CD                                W_MTR_CD,            ');
               ADD('         E.MTR_SUBCD                             W_MTR_SUBCD,         ');
               ADD('         E.MTR_NM_KOR                            W_MTR_NM_KOR,        ');
               ADD('         E.SZ                                    W_SZ,                ');
               ADD('         E.UNT                                   W_UNT,               ');
               ADD('         '''' StateFlag,                                                ');
               ADD('         '''' EXP_NM                                                    ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E            ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                                       ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                                      ');
               ADD('and    A.BID_CLS_CD    = ''2''                                                 ');
               ADD('and    A.BID_CLS       = D.BID_CLS                                           ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                                           ');
               ADD('and    A.YR            = D.YR                                                ');
               ADD('and    A.SEQ           = D.SEQ                                               ');
               ADD('and    A.BID_GRP_CD    = D.BID_GRP_CD                                           ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                                         ');
               ADD('and    D.MTR_CD        = E.MTR_CD                                            ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                                         ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                                                 ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)              ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                                    ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                                    ');
               ADD('and    A.YR            = :I_YR                                         ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)                                         ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)                                     ');
               ADD('Order  by A.APP_VEN_NO, A.BID_GRP_CD                                             ');
            end;
         with CDS_T.Parameters do
            begin
               ParamByName('I_APP_VEN_NO').Value := AppVenNo;
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
            end;
         CDS_T.Active := True;
      end;                                        // with CDS_T do
end;

procedure TGE3401S0.Open_GE3503R3;
begin                                             // 그룹별 단가
   with GE3503R3 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select  A.APP_VEN_NO                            A_APP_VEN_NO,        ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BID_NO,            ');
               ADD('       A.BID_CLS                               A_BID_CLS,           ');
               ADD('       A.DEPT_CD			        A_DEPT_CD,           ');
               ADD('       A.YR					A_YR,                ');
               ADD('       A.SEQ					A_SEQ,               ');
               ADD('        A.BID_SEQ				A_BID_SEQ,           ');
               ADD('        A.BID_CLS_CD                            A_BID_CLS_CD,        ');
               ADD('        A.BID_GRP_CD                            A_BID_GRP_CD,        ');
               ADD('        A.APP_MONY				A_APP_MONY,          ');
               ADD('        A.APP_RAT                               A_APP_RAT,           ');
               ADD('        isnull(A.WIN_MIN_MONY, 0)                  A_WIN_MIN_MONY,      ');
               ADD('        isnull(A.WIN_MONY, 0) 			A_WIN_MONY,          ');
               ADD('       A.WIN_CLS_CD				A_WIN_CLS_CD,        ');
               ADD('        A.MAKER_CD                              A_MAKER_CD,          ');
               ADD('        A.INS_MONY                              A_INS_MONY,          ');
               ADD('        A.REM					A_REM,               ');
               ADD('        B.MAKER_NM                              W_MAKER_NM,          ');
               ADD('        C.VENDOR_NM                             W_VENDOR_NM,         ');
               ADD('        D.SEQ_NO                                W_SEQ_NO,            ');
               ADD('        D.QTY                                   W_QTY,               ');
               ADD('        E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO,            ');
               ADD('         E.ASSET_CLS                             W_ASSET_CLS,         ');
               ADD('         E.MTR_CD                                W_MTR_CD,            ');
               ADD('         E.MTR_SUBCD                             W_MTR_SUBCD,         ');
               ADD('         E.MTR_NM_KOR                            W_MTR_NM_KOR,        ');
               ADD('         E.SZ                                    W_SZ,                ');
               ADD('         E.UNT                                   W_UNT,               ');
               ADD('         '''' StateFlag,                                                ');
               ADD('         '''' EXP_NM                                                    ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E            ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                                       ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                                      ');
               ADD('and    A.BID_CLS_CD    = ''4''                                                 ');
               ADD('and    A.BID_CLS       = D.BID_CLS                                           ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                                           ');
               ADD('and    A.YR            = D.YR                                                ');
               ADD('and    A.SEQ           = D.SEQ                                               ');
               ADD('and    A.BID_GRP_CD    = D.BID_GRP_CD                                           ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                                         ');
               ADD('and    D.MTR_CD        = E.MTR_CD                                            ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                                         ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                                                 ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)              ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                                    ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                                    ');
               ADD('and    A.YR            = :I_YR                                         ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)                                         ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)                                     ');
               ADD('Order  by A.APP_VEN_NO, A.BID_GRP_CD                                             ');
            end;

         with CDS_T.Parameters do
            begin
               ParamByName('I_APP_VEN_NO').Value := AppVenNo;
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
            end;
         CDS_T.Active := True;
      end;                                        // with CDS_T do
end;

procedure TGE3401S0.Open_GE3503R4;
begin                                             // 금액 총액
   with GE3503R4 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select  A.APP_VEN_NO                            A_APP_VEN_NO,        ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BID_NO,            ');
               ADD('       A.BID_CLS                               A_BID_CLS,           ');
               ADD('       A.DEPT_CD			        A_DEPT_CD,           ');
               ADD('       A.YR					A_YR,                ');
               ADD('       A.SEQ					A_SEQ,               ');
               ADD('        A.BID_SEQ				A_BID_SEQ,           ');
               ADD('        A.BID_CLS_CD                            A_BID_CLS_CD,        ');
               ADD('        A.BID_GRP_CD                            A_BID_GRP_CD,        ');
               ADD('        A.APP_MONY				A_APP_MONY,          ');
               ADD('        A.APP_RAT                               A_APP_RAT,           ');
               ADD('        isnull(A.WIN_MIN_MONY, 0)                  A_WIN_MIN_MONY,      ');
               ADD('        isnull(A.WIN_MONY, 0) 			A_WIN_MONY,          ');
               ADD('       A.WIN_CLS_CD				A_WIN_CLS_CD,        ');
               ADD('        A.MAKER_CD                              A_MAKER_CD,          ');
               ADD('        A.INS_MONY                              A_INS_MONY,          ');
               ADD('        A.REM					A_REM,               ');
               ADD('        B.MAKER_NM                              W_MAKER_NM,          ');
               ADD('        C.VENDOR_NM                             W_VENDOR_NM,         ');
               ADD('        D.SEQ_NO                                W_SEQ_NO,            ');
               ADD('        D.QTY                                   W_QTY,               ');
               ADD('        E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO,            ');
               ADD('         E.ASSET_CLS                             W_ASSET_CLS,         ');
               ADD('         E.MTR_CD                                W_MTR_CD,            ');
               ADD('         E.MTR_SUBCD                             W_MTR_SUBCD,         ');
               ADD('         E.MTR_NM_KOR                            W_MTR_NM_KOR,        ');
               ADD('         E.SZ                                    W_SZ,                ');
               ADD('         E.UNT                                   W_UNT,               ');
               ADD('         '''' StateFlag,                                                ');
               ADD('         '''' EXP_NM                                                    ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E            ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                                       ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                                      ');
               ADD('and    A.BID_CLS_CD    = ''5''                                                 ');
               ADD('and    A.BID_CLS       = D.BID_CLS                                           ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                                           ');
               ADD('and    A.YR            = D.YR                                                ');
               ADD('and    A.SEQ           = D.SEQ                                               ');
               ADD('and    A.BID_GRP_CD    = D.BID_GRP_CD                                           ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                                         ');
               ADD('and    D.MTR_CD        = E.MTR_CD                                            ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                                         ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                                                 ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)              ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                                    ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                                    ');
               ADD('and    A.YR            = :I_YR                                         ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)                                         ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)                                     ');
               ADD('Order  by A.APP_VEN_NO, A.BID_GRP_CD                                             ');
            end;
         with CDS_T.Parameters do
            begin
               ParamByName('I_APP_VEN_NO').Value := AppVenNo;
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
            end;
         CDS_T.Active := True;
      end;                                        // with CDS_T do
end;

procedure TGE3401S0.rg2Click(Sender: TObject);
begin                                             // 출력선택
   case rg2.ItemIndex of
      0: All_Preview.Visible := False;            // 품목별 단가
      1: All_Preview.Visible := False;            // 품목별 비율
      2: All_Preview.Visible := False;            // 그룹별 비율
      3: All_Preview.Visible := False;            // 그룹별 단가
      4: All_Preview.Visible := False;            // 금액 총액
      5: All_Preview.Visible := True;             // 전체 GE3503T0을 띄운다
   end;
end;

procedure TGE3401S0.All_PreviewClick(Sender: TObject);
begin                                             // 출력선택 (전체) GE3503T0 연결
   if GE3503S0 = nil then
      Application.CreateForm(TGE3503S0, GE3503S0)
   else
      BringWindowToTop(GE3503S0.Handle);

   // 입찰내용 set
   GE3503S0.stxType.Caption := stxType.Caption;
   GE3503S0.stxDept.Caption := stxDept.Caption;
   GE3503S0.sedYear.Text := sedYear.Text;
   GE3503S0.edtNum.Text := edtNum.Text;
end;

procedure TGE3401S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

end.
