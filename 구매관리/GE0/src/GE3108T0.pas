{==============================================================================
   화일이름 : GE3108T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 응찰업체 물품별 낙찰 등록.
              수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
                         1. ep_count 는 낙찰업체가 단독일 때 유찰이므로 점검한다.
 ==============================================================================}
unit GE3108T0;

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
   NumEdit,
   Menus,
   shellapi,
   UltraGrid,
   ADODB,
   variants;

type
   TGE3108S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label1: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      bbtAuto_Win: TBitBtn;
      Panel2: TPanel;
      Label8: TLabel;
      rg1: TRadioGroup;
      Label30: TLabel;
      Label31: TLabel;
      Label29: TLabel;
      Label28: TLabel;
      sedYear: TSpinEdit;
      stxType: TStaticText;
      stxDept: TStaticText;
      bbtSearch: TBitBtn;
      dsr2: TDataSource;
      dsr3: TDataSource;
      DTP1: TDateTimePicker;
      bbtSave: TBitBtn;
      spb2: TSpeedButton;
      bbtCont_win: TBitBtn;
      bbtCont_loss: TBitBtn;
      edtNum: TNumEdit;
      Label4: TLabel;
      edtNum_Bidseq: TNumEdit;
      DS_W_3: TDataSource;
      PopupMenu1: TPopupMenu;
      N2: TMenuItem;
      PageControl1: TPageControl;
      TabSheet1: TTabSheet;
      TabSheet2: TTabSheet;
      ListBox1: TListBox;
      TabSheet3: TTabSheet;
      dbgd41: TDBGrid;
      TabSheet4: TTabSheet;
      dbgd51: TDBGrid;
      TabSheet5: TTabSheet;
      dbgd61: TDBGrid;
      s: TDBGrid;
      dbgd3: TDBGrid;
      dbgd31: TDBGrid;
      TabSheet6: TTabSheet;
      dbgd21: TDBGrid;
      StringGrid1: TStringGrid;
      StringGrid2: TStringGrid;
      StringGrid3: TStringGrid;
      DS_GRP: TDataSource;
      spb1: TSpeedButton;
      DS_W_1: TDataSource;
      DS_W_4: TDataSource;
      DS_W_5: TDataSource;
      DS_W_2: TDataSource;
      N1: TMenuItem;
      N3: TMenuItem;
      DS_T1: TDataSource;
      gbx1: TGroupBox;
      dbgd8: TDBGrid;
      spb3: TSpeedButton;
      spb4: TSpeedButton;
      N4: TMenuItem;
      N5: TMenuItem;
      N6: TMenuItem;
      dbgd42: TDBGrid;
      dbgd52: TDBGrid;
      dbgd62: TDBGrid;
      spb5: TSpeedButton;
      dbgd7: TDBGrid;
      DS_T2: TDataSource;
      CDS_M_Cnslt: TADOQuery;
      CDS_Vend: TADOQuery;
      CDS_Mak: TADOQuery;
      CDS_GRP: TADOQuery;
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
      CDS_GRPA_WIN_RAT: TFloatField;
      CDS_GRPC_MAKER_CD: TStringField;
      CDS_GRPC_INS_MO: TFloatField;
      CDS_T1: TADOQuery;
      CDS_T2: TADOQuery;
      CDS_T1A_APP_VEN_NO: TStringField;
      CDS_T1A_BID_CLS: TStringField;
      CDS_T1A_DEPT_CD: TStringField;
      CDS_T1A_YR: TStringField;
      CDS_T1A_SEQ: TIntegerField;
      CDS_T1A_BID_SEQ: TIntegerField;
      CDS_T1A_BID_CLS_CD: TStringField;
      CDS_T1A_BID_GRP_CD: TStringField;
      CDS_T1A_APP_MONY: TFloatField;
      CDS_T1A_APP_RAT: TFloatField;
      CDS_T1A_WIN_MIN_MONY: TFloatField;
      CDS_T1A_WIN_MONY: TFloatField;
      CDS_T1A_WIN_CLS_CD: TStringField;
      CDS_T1A_MAKER_CD: TStringField;
      CDS_T1A_INS_MONY: TFloatField;
      CDS_T1A_REM: TStringField;
      CDS_T1B_APP_VEN_NM: TStringField;
      CDS_T1W_BID_CLS_NM: TStringField;
      CDS_Count: TADOQuery;
      CDS_Count1: TADOQuery;
      CDSet2: TADOQuery;
      CDSet3: TADOQuery;
      CDS_W_1: TADOQuery;
      CDS_W_2: TADOQuery;
      CDS_W_3: TADOQuery;
      CDS_W_4: TADOQuery;
      CDS_W_5: TADOQuery;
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
      CDSet3MTR_NO: TStringField;
      CDS_W_2rownum: TIntegerField;
      CDS_W_2A_APP_VEN_NO: TStringField;
      CDS_W_2A_APP_MONY: TFloatField;
      CDS_W_2A_APP_RAT: TFloatField;
      CDS_W_2A_MAKER_CD: TStringField;
      CDS_W_2A_INS_MONY: TFloatField;
      CDS_W_2B_VENDOR_NM: TStringField;
      CDS_W_2C_MAKER_NM: TStringField;
      CDS_W_2EXP_NM: TStringField;
      CDS_W_2ASSET_CLS: TStringField;
      CDS_W_2MTR_CD: TStringField;
      CDS_W_2MTR_SUBCD: TStringField;
      CDS_W_2MTR_NM_KOR: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbtExitClick(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure FormActivate(Sender: TObject);
      procedure bbtAuto_WinClick(Sender: TObject);
      procedure bbtSaveClick(Sender: TObject);
      procedure spb1Click(Sender: TObject);
      procedure spb2Click(Sender: TObject);
      procedure bbtCont_winClick(Sender: TObject);
      procedure bbtCont_lossClick(Sender: TObject);
      procedure sTitleClick(Column: TColumn);
      procedure sKeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure sEditButtonClick(Sender: TObject);
      procedure bbtReCnsltClick(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure PageControl1Change(Sender: TObject);
      procedure StringGrid1Click(Sender: TObject);
      procedure StringGrid2Click(Sender: TObject);
      procedure StringGrid3Click(Sender: TObject);
      procedure StringGrid1DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure StringGrid2DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure StringGrid3DrawCell(Sender: TObject; ACol, ARow: Integer;
         Rect: TRect; State: TGridDrawState);
      procedure N1Click(Sender: TObject);
      procedure N3Click(Sender: TObject);
      procedure spb3Click(Sender: TObject);
      procedure spb4Click(Sender: TObject);
      procedure dsr3DataChange(Sender: TObject; Field: TField);
      procedure N4Click(Sender: TObject);
      procedure N5Click(Sender: TObject);
      procedure N6Click(Sender: TObject);
      procedure StringGrid1SelectCell(Sender: TObject; ACol, ARow: Integer;
         var CanSelect: Boolean);
      procedure StringGrid2SelectCell(Sender: TObject; ACol, ARow: Integer;
         var CanSelect: Boolean);
      procedure StringGrid3SelectCell(Sender: TObject; ACol, ARow: Integer;
         var CanSelect: Boolean);
      procedure spb5Click(Sender: TObject);
   private
      procedure Tab1_open;                        // 품목 별 단가 입찰
      procedure Tab2_open;                        // 품목 별 비율 입찰
      procedure Tab3_open;                        // 그룹 별 비율 입찰
      procedure Tab4_open;                        // 그룹 별 단가 입찰
      procedure Tab5_open;                        // 그룹 금액 총액 입찰
      procedure Tab6_open;                        // 입찰내용(전체)
      { Private declarations }
   public
      sfTime3: string;
      sfTime4: string;
      sfTime5: string;

      wBidclscd: string;
      sGrpMony: Double;
      Check_y: string;
      { Public declarations }
   end;

var
   GE3108S0: TGE3108S0;

implementation

uses DBT1,
   DBT2,
   DBT0,
   ge0_t_01_c_1,
   GE3109T0,
   GEWait,
   GeFunc,
   GE3401T0,
   GE3405T0,
   GE3403T0;
//  ;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3108S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDS_T1.Active := False;
   CDS_T2.Active := False;

   Action := caFree;
   ge3108S0 := nil;
end;

procedure TGE3108S0.bbtExitClick(Sender: TObject);
begin
   release;
   GE3108S0 := nil;
end;

procedure TGE3108S0.FormCreate(Sender: TObject);
begin
   DTP1.Date := Date;                             // user date
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));

   stxDept.Caption := 'PU';
   //---------------------------------------------------------------------------//
   with StringGrid1 do                            // 그룹 별 비율
      begin
         Cells[0, 0] := '';
         ColWidths[0] := 10;
         Cells[1, 0] := '그룹';
         ColWidths[1] := 35;
         Cells[2, 0] := '건  명';
         ColWidths[2] := 220;
         Cells[3, 0] := '제조회사';
         ColWidths[3] := 60;
         Cells[4, 0] := '제조회사 명';
         ColWidths[4] := 150;
         Cells[5, 0] := '보험약가';
         ColWidths[5] := 90;
         Cells[6, 0] := '조사비율';
         ColWidths[6] := 70;
         Cells[7, 0] := '낙찰비율';
         ColWidths[7] := 70;
         Cells[8, 0] := '낙찰수';
         ColWidths[8] := 50;
         Cells[9, 0] := '업체코드';
         ColWidths[9] := 65;
         Cells[10, 0] := '업체명';
         ColWidths[10] := 150;
         Cells[11, 0] := '낙찰';
         ColWidths[11] := 40;
         Cells[12, 0] := '계약번호';
         ColWidths[12] := 120;
         Cells[13, 0] := '상태';
         ColWidths[13] := -1;
      end;                                        // with StringGrid1 do

   with StringGrid2 do                            // 그룹 별 단가
      begin
         Cells[0, 0] := '';
         ColWidths[0] := 10;
         Cells[1, 0] := '그룹';
         ColWidths[1] := 40;
         Cells[2, 0] := '     건  명';
         ColWidths[2] := 220;
         Cells[3, 0] := '제조회사';
         ColWidths[3] := -1;
         Cells[4, 0] := ' 제조회사 명';
         ColWidths[4] := -1;
         Cells[5, 0] := '보험약가';
         ColWidths[5] := -1;
         Cells[6, 0] := '조사가';
         ColWidths[6] := 90;
         Cells[7, 0] := '낙찰가';
         ColWidths[7] := 90;
         Cells[8, 0] := '낙찰수';
         ColWidths[8] := 50;
         Cells[9, 0] := '업체코드';
         ColWidths[9] := 70;
         Cells[10, 0] := '업체명';
         ColWidths[10] := 150;
         Cells[11, 0] := '낙찰';
         ColWidths[11] := 40;
         Cells[12, 0] := '계약번호';
         ColWidths[12] := 120;
         Cells[13, 0] := '상태';
         ColWidths[13] := -1;
      end;                                        // with StringGrid2 do

   with StringGrid3 do                            // 금액 총액
      begin
         Cells[0, 0] := '';
         ColWidths[0] := 10;
         Cells[1, 0] := '그룹';
         ColWidths[1] := 40;
         Cells[2, 0] := '건  명';
         ColWidths[2] := 220;
         Cells[3, 0] := '제조회사';
         ColWidths[3] := -1;
         Cells[4, 0] := ' 제조회사 명';
         ColWidths[4] := -1;
         Cells[5, 0] := '보험약가';
         ColWidths[5] := -1;
         Cells[6, 0] := '조사금액';
         ColWidths[6] := 90;
         Cells[7, 0] := '낙찰금액';
         ColWidths[7] := 90;
         Cells[8, 0] := '낙찰수';
         ColWidths[8] := 50;
         Cells[9, 0] := '업체코드';
         ColWidths[9] := 70;
         Cells[10, 0] := '업체명';
         ColWidths[10] := 150;
         Cells[11, 0] := '낙찰';
         ColWidths[11] := 40;
         Cells[12, 0] := '계약번호';
         ColWidths[12] := 120;
         Cells[13, 0] := '상태';
         ColWidths[13] := -1;
      end;                                        // with StringGrid3 do
end;

procedure TGE3108S0.FormActivate(Sender: TObject);
begin
   edtNum.SetFocus;
end;

procedure TGE3108S0.bbtSearchClick(Sender: TObject);
var
   s2, s21: Integer;
begin
   ShowWait(1);                                   // 작업 중 판넬을 보여준다(조회 중)
   Application.ProcessMessages;

   try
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
      CDSet2.Active := True;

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
      CDSet3.Active := True;

      if (CDSet2.RecordCount < 1) or
         (CDSet3.RecordCount < 1) then
         begin
            ShowMessage('자료가 없습니다, 확인 후 다시 하세요');
            exit;
         end
      else
         begin
            with CDSet3 do
               begin
                  DisableControls;
                  First;
                  while not Eof do
                     begin
                        if FieldByName('A_WIN_MONY').AsFloat = 0 then
                           begin
                              Edit;
                              FieldByName('WIN_MIN_MONY').AsFloat
                                 := 0;
                              Post;
                           end
                        else
                           if FieldByName('A_WIN_VEN_CD').AsString <> '' then
                           begin
                              Edit;

                              CDS_Vend.Active := False;
                              with CDS_Vend.Parameters do
                                 begin
                                    ParamByName('I_VENDOR_CD').Value
                                       := FieldByName('A_WIN_VEN_CD').AsString;
                                 end;             // with end
                              CDS_Vend.Active := True;
                              FieldByName('WIN_VEN_NM').AsString
                                 := CDS_Vend.FieldByName('VENDOR_NM').AsString;
                              CDS_Vend.Active := False;

                              Post;
                           end;                   // if end

                        Next;
                     end;                         // while end

                  for s2 := 1 to StringGrid2.RowCount - 1 do
                     begin
                        for s21 := 1 to 13 do
                           begin
                              StringGrid2.Cells[s21, s2] := '';
                           end;
                     end;

                  // 그룹별 단가(스트링 그리드므로 처음 Setting후 바꾸지 않는다).
                  sfTime3 := 'Y';
                  Tab3_open;
                  sfTime4 := 'Y';
                  Tab4_open;
                  sfTime5 := 'Y';
                  Tab5_open;
                  Tab6_open;
                  spb2.Visible := False;
                  EnableControls;
               end;                               // with end
         end;

   finally                                        // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
      HideWait;                                   // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   end;
end;

procedure TGE3108S0.bbtAuto_WinClick(Sender: TObject);
var
   i, Count: Integer;
   fTime2, fTime4, fTime5, sGrpcd: string;

begin
   fTime2 := 'Y';                                 // 그룹별 비율 입찰
   fTime4 := 'Y';                                 // 그룹별 단가 입찰
   fTime5 := 'Y';                                 // 금액 총액 입찰

   spb1.Visible := True;                          // 낙찰 업체 조회

   PageControl1.ActivePage := TabSheet6;

   //   ShowWait(4); // 작업 중 판넬을 보여준다(set 중)
   //   Application.ProcessMessages;

   //   try

   CDSet3.Filtered := False;
   CDSet3.Filter := '';
   CDSet3.Filtered := True;

   //   CDSet3.IndexFieldNames := 'A_BID_CLS_CD;A_BID_GRP_CD';

   CDSet3.First;
   while not CDSet3.Eof do
      begin
         // 품목별 비율 입찰계약--------------------------------------//
         if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '1' then
            begin                                 // 품목별 비율를 낙찰 하기위한 작업.
               if CDSet3.FieldByName('A_END_YN').AsString = 'N' then
                  begin
                     CDS_W_1.Active := False;
                     with CDS_W_1.SQL do
                        begin
                           Clear;
                           ADD('select  1 rownum,                                                    ');
                           ADD('        A.APP_VEN_NO        A_APP_VEN_NO,                                       ');
                           ADD('        A.APP_RAT           A_APP_RAT,                                          ');
                           ADD('        A.MAKER_CD          A_MAKER_CD,                                         ');
                           ADD('        A.INS_MONY          A_INS_MONY,                                         ');
                           ADD('        C.MAKER_NM          C_MAKER_NM,                                         ');
                           ADD('        B.VENDOR_NM         B_VENDOR_NM,                                        ');
                           ADD('        '''' ASSET_CLS,                                              ');
                           ADD('        '''' MTR_CD,                                                 ');
                           ADD('        '''' MTR_SUBCD,                                              ');
                           ADD('        '''' MTR_NM_KOR                                              ');
                           ADD('From   GEAPPCDT A, GEVNDIFT B, GEMANCOT C                                  ');
                           ADD('where  A.APP_VEN_NO   *= B.VENDOR_CD                                     ');
                           ADD('and    A.MAKER_CD     *= C.MAKER_CD                                      ');
                           ADD('and    A.WIN_CLS_CD  IS NULL                                               ');
                           ADD('and    A.BID_CLS      = :I_BID_CLS                                   ');
                           ADD('and    A.DEPT_CD      = :I_DEPT_CD                                   ');
                           ADD('and    A.YR           = :I_YR                                        ');
                           ADD('and    A.SEQ          = convert(integer, :I_SEQ)                                        ');
                           ADD('and    A.BID_SEQ      = convert(integer, :I_BID_SEQ)                                    ');
                           ADD('and    A.BID_CLS_CD   = :I_BID_CLS_CD                                ');
                           ADD('and    A.BID_GRP_CD   = :I_LINE_NO)                                    ');
                           ADD('and    A.APP_RAT      = (Select Min(A.APP_RAT)                             ');
                           ADD('                         From   GEAPPCDT A, GEBIDDDT B                     ');
                           ADD('                         Where  A.BID_CLS          = B.BID_CLS             ');
                           ADD('                         and    A.DEPT_CD          = B.DEPT_CD             ');
                           ADD('                         and    A.YR               = B.YR                  ');
                           ADD('                         and    A.SEQ              = B.SEQ                 ');
                           ADD('                         and    A.BID_GRP_CD       = B.LINE_NO             ');
                           ADD('                         and    A.WIN_CLS_CD      IS NULL                  ');
                           ADD('                         and    A.APP_RAT         <> 0                     ');
                           ADD('                         and    A.BID_CLS          = :I1_BID_CLS     ');
                           ADD('                         and    A.DEPT_CD          = :I1_DEPT_CD     ');
                           ADD('                         and    A.YR               = :I1_YR          ');
                           ADD('                         and    A.SEQ              = convert(integer, :I1_SEQ)          ');
                           ADD('                         and    A.BID_SEQ          = convert(integer, :I1_BID_SEQ)      ');
                           ADD('                         and    A.BID_CLS_CD       = :I1_BID_CLS_CD  ');
                           ADD('                         and    A.BID_GRP_CD       = :I1_LINE_NO      ');
                           ADD('                         and    A.APP_RAT         <= B.SER_RAT)            ');
                        end;

                     with CDS_W_1.Parameters do
                        begin
                           ParamByName('I_BID_CLS').Value := stxType.Caption;
                           ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                           ParamByName('I_YR').Value := sedYear.Text;
                           ParamByName('I_SEQ').Value := edtNum.Text;
                           ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                           ParamByName('I_BID_CLS_CD').Value := '1';
                           ParamByName('I_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                           // SUB QUERY
                           ParamByName('I1_BID_CLS').Value := stxType.Caption;
                           ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
                           ParamByName('I1_YR').Value := sedYear.Text;
                           ParamByName('I1_SEQ').Value := edtNum.Text;
                           ParamByName('I1_BID_SEQ').Value := edtNum_Bidseq.Text;
                           ParamByName('I1_BID_CLS_CD').Value := '1';
                           ParamByName('I1_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                        end;                      // with EP_WIN end
                     CDS_W_1.Active := True;
                     if CDS_W_1.RecordCount > 1 then
                        for i := 0 to CDS_W_1.RecordCount - 1 do
                           begin
                              CDS_W_1.First;
                              CDS_W_1.FieldByName('rownum').Value := i + 1;
                              CDS_W_1.Next;
                           end;

                     // 응찰업체의 count를 점검한다.
                     Count := 0;
                     CDS_Count.Active := False;
                     with CDS_Count.SQL do
                        begin
                           Clear;
                           ADD(' select count(*) COUNTNUM           ');
                           ADD('   From                                   ');
                           ADD('        GEAPPCDT                          ');
                           ADD('  where                                   ');
                           ADD('        BID_CLS      = :I_BID_CLS   ');
                           ADD('    and DEPT_CD      = :I_DEPT_CD   ');
                           ADD('    and YR           = :I_YR        ');
                           ADD('    and SEQ          = convert(integer, :I_SEQ)        ');
                           ADD('    and BID_SEQ      = convert(integer, :I_BID_SEQ)    ');
                           ADD('    and BID_CLS_CD   = :I_BID_CLS_CD  ');
                           ADD('    and BID_GRP_CD   = :I_BID_GRP_CD  ');
                        end;

                     with CDS_Count.Parameters do
                        begin
                           ParamByName('I_BID_CLS').Value := stxType.Caption;
                           ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                           ParamByName('I_YR').Value := sedYear.Text;
                           ParamByName('I_SEQ').Value := edtNum.Text;
                           ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                           ParamByName('I_BID_CLS_CD').Value := '1';
                           ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                        end;                      // with EP_WIN end
                     CDS_Count.Active := True;
                     if CDS_Count.RecordCount > 0 then
                        begin                     // 자료가 있지만 1인 내용은 유찰이므로 0 set
                           if CDS_Count.FieldByName('COUNTNUM').AsInteger > 1 then
                              Count := CDS_Count.FieldByName('COUNTNUM').AsInteger
                           else
                              Count := 0;
                        end
                     else
                        Count := 0;

                     // 낙찰된 내용을 set한다.
                     if (CDS_W_1.RecordCount > 0) and (Count <> 0) then
                        begin
                           CDS_W_1.Last;          // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                           CDSet3.Edit;

                           CDSet3.FieldByName('WIN_CNT').Value
                              := CDS_W_1.FieldByName('rownum').AsInteger;

                           // 낙찰자가 다수인 경우
                           if CDS_W_1.FieldByName('rownum').AsInteger > 1 then
                              begin
                                 CDSet3.FieldByName('A_WIN_RAT').Value
                                    := CDS_W_1.FieldByName('A_APP_RAT').AsFloat;
                                 // 낙찰 차액은 낙찰가 - 예정가
                                 CDSet3.FieldByName('WIN_MIN_MONY').Value
                                    := CDS_W_1.FieldByName('A_APP_RAT').AsFloat
                                    - CDSet3.FieldByName('A_SER_RAT').AsFloat;
                                 CDSet3.FieldByName('A_END_YN').Value := 'N';
                              end
                           else                   // 낙찰자가 하나인 경우
                              begin
                                 CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                    := CDS_W_1.FieldByName('A_APP_VEN_NO').AsString;
                                 CDSet3.FieldByName('WIN_VEN_NM').Value
                                    := CDS_W_1.FieldByName('B_VENDOR_NM').AsString;
                                 CDSet3.FieldByName('A_WIN_RAT').Value
                                    := CDS_W_1.FieldByName('A_APP_RAT').AsFloat;
                                 // 낙찰 차액은 낙찰가 - 예정가
                                 CDSet3.FieldByName('WIN_MIN_MONY').Value
                                    := CDS_W_1.FieldByName('A_APP_RAT').AsFloat
                                    - CDSet3.FieldByName('A_SER_RAT').AsFloat;
                                 // 선정회사 set
                                 if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                                    = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                                    CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 1
                                 else
                                    if CDSet3.FieldByName('A_MAKER_CD_2').AsString
                                    = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                                    CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 2
                                 else
                                    if CDSet3.FieldByName('A_MAKER_CD_3').AsString
                                    = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                                    CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 3
                                 else
                                    if CDSet3.FieldByName('A_MAKER_CD_4').AsString
                                    = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                                    CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 4
                                 else
                                    if CDSet3.FieldByName('A_MAKER_CD_5').AsString
                                    = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                                    CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 5;

                                 CDSet3.FieldByName('C_MAKER_CD').Value
                                    := CDS_W_1.FieldByName('A_MAKER_CD').AsString;
                                 CDSet3.FieldByName('C_INS_MO').Value
                                    := CDS_W_1.FieldByName('A_INS_MONY').AsFloat;
                                 CDSet3.FieldByName('A_WIN_MONY').Value
                                    := (CDS_W_1.FieldByName('A_INS_MONY').AsFloat
                                    * CDS_W_1.FieldByName('A_APP_RAT').AsFloat)
                                    / 100;
                                 CDSet3.FieldByName('A_END_YN').Value := 'Y';
                              end;

                           CDSet3.Post;
                        end;                      // if CDS_W_1.RecordCount end
                  end;
            end                                   // 1 품목별 비율 입찰 end -----------------------------//
         else
            // 그룹별 비율 입찰계약 -------------------------------------//
            if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '2' then
            begin                                 // 그룹별 비율를 낙찰 하기위한 작업.
               if CDSet3.FieldByName('A_END_YN').AsString = 'N' then
                  begin
                     if (fTime2 = 'Y') or         // 동일 그룹 점검.
                     (CDSet3.FieldByName('A_BID_GRP_CD').AsString <> sGrpcd) then
                        begin
                           fTime2 := 'N';         // 처음 만 실행
                           sGrpcd := CDSet3.FieldByName('A_BID_GRP_CD').AsString;

                           CDS_W_2.Active := False;
                           with CDS_W_2.SQL do
                              begin
                                 Clear;
                                 ADD('select  1 rownum,                                                 ');
                                 ADD('        A.APP_VEN_NO        A_APP_VEN_NO,                                   ');
                                 ADD('        A.APP_MONY          A_APP_MONY,                                     ');
                                 ADD('        A.APP_RAT           A_APP_RAT,                                      ');
                                 ADD('        A.MAKER_CD          A_MAKER_CD,                                     ');
                                 ADD('        A.INS_MONY          A_INS_MONY,                                     ');
                                 ADD('        B.VENDOR_NM         B_VENDOR_NM,                                    ');
                                 ADD('        C.MAKER_NM          C_MAKER_NM,                                     ');
                                 ADD('        '''' EXP_NM,                                              ');
                                 ADD('        '''' ASSET_CLS,                                           ');
                                 ADD('        '''' MTR_CD,                                              ');
                                 ADD('        '''' MTR_SUBCD,                                           ');
                                 ADD('        '''' MTR_NM_KOR                                           ');
                                 ADD('   From                                                                 ');
                                 ADD('        GEAPPCDT A, GEVNDIFT B, GEMANCOT C                              ');
                                 ADD('  where                                                                 ');
                                 ADD('        A.APP_VEN_NO   *= B.VENDOR_CD                                 ');
                                 ADD('    and A.MAKER_CD     *= C.MAKER_CD                                  ');
                                 ADD('    and A.WIN_CLS_CD  IS NULL                                           ');
                                 ADD('    and A.BID_CLS      = :I_BID_CLS                               ');
                                 ADD('    and A.DEPT_CD      = :I_DEPT_CD                               ');
                                 ADD('    and A.YR           = :I_YR                                    ');
                                 ADD('    and A.SEQ          = convert(integer, :I_SEQ)                                    ');
                                 ADD('    and A.BID_SEQ      = convert(integer, :I_BID_SEQ)                                ');
                                 ADD('    and A.BID_CLS_CD   = :I_BID_CLS_CD                            ');
                                 ADD('    and A.BID_GRP_CD   = :I_BID_GRP_CD                            ');
                                 ADD('    and A.APP_RAT      = (Select Min(A.APP_RAT)                         ');
                                 ADD('                            From                                        ');
                                 ADD('                                 GEAPPCDT A, GEBIDDDT B                 ');
                                 ADD('                           Where                                        ');
                                 ADD('                                 A.BID_CLS     = B.BID_CLS              ');
                                 ADD('                             and A.DEPT_CD     = B.DEPT_CD              ');
                                 ADD('                             and A.YR          = B.YR                   ');
                                 ADD('                             and A.SEQ         = B.SEQ                  ');
                                 ADD('                             and A.BID_GRP_CD  = B.BID_GRP_CD           ');
                                 ADD('                             and A.WIN_CLS_CD IS NULL                   ');
                                 ADD('                             and A.APP_RAT    <> 0                      ');
                                 ADD('                             and A.BID_CLS     = :I1_BID_CLS      ');
                                 ADD('                             and A.DEPT_CD     = :I1_DEPT_CD      ');
                                 ADD('                             and A.YR          = :I1_YR           ');
                                 ADD('                             and A.SEQ         = convert(integer, :I1_SEQ)           ');
                                 ADD('                             and A.BID_SEQ     = convert(integer, :I1_BID_SEQ)       ');
                                 ADD('                             and A.BID_CLS_CD  = :I1_BID_CLS_CD   ');
                                 ADD('                             and A.BID_GRP_CD  = :I1_BID_GRP_CD   ');
                                 ADD('                             and A.APP_RAT    <= B.SER_RAT)             ');
                              end;
                           with CDS_W_2.Parameters do
                              begin
                                 ParamByName('I_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I_YR').Value := sedYear.Text;
                                 ParamByName('I_SEQ').Value := edtNum.Text;
                                 ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I_BID_CLS_CD').Value := '2';
                                 ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                                 // SUB QUERY
                                 ParamByName('I1_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I1_YR').Value := sedYear.Text;
                                 ParamByName('I1_SEQ').Value := edtNum.Text;
                                 ParamByName('I1_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I1_BID_CLS_CD').Value := '2';
                                 ParamByName('I1_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                              end;                // with EP_WIN end
                           CDS_W_2.Active := True;
                           if CDS_W_2.RecordCount > 1 then
                              for i := 0 to CDS_W_2.RecordCount - 1 do
                                 begin
                                    CDS_W_2.First;
                                    CDS_W_2.FieldByName('rownum').Value := i + 1;
                                    CDS_W_2.Next;
                                 end;

                           // 응찰업체의 count를 점검한다.
                           Count := 0;
                           CDS_Count.Active := False;
                           with CDS_Count.SQL do
                              begin
                                 Clear;
                                 ADD(' select count(*) COUNTNUM           ');
                                 ADD('   From                                   ');
                                 ADD('        GEAPPCDT                          ');
                                 ADD('  where                                   ');
                                 ADD('        BID_CLS      = :I_BID_CLS   ');
                                 ADD('    and DEPT_CD      = :I_DEPT_CD   ');
                                 ADD('    and YR           = :I_YR        ');
                                 ADD('    and SEQ          = convert(integer, :I_SEQ)        ');
                                 ADD('    and BID_SEQ      = convert(integer, :I_BID_SEQ)    ');
                                 ADD('    and BID_CLS_CD   = :I_BID_CLS_CD  ');
                                 ADD('    and BID_GRP_CD   = :I_BID_GRP_CD  ');
                              end;
                           with CDS_Count.Parameters do
                              begin
                                 ParamByName('I_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I_YR').Value := sedYear.Text;
                                 ParamByName('I_SEQ').Value := edtNum.Text;
                                 ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I_BID_CLS_CD').Value := '2';
                                 ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                              end;                // with EP_WIN end
                           CDS_Count.Active := True;
                           if CDS_Count.RecordCount > 0 then
                              begin               // 자료가 있지만 1인 내용은 유찰이므로 0 set
                                 if CDS_Count.FieldByName('COUNTNUM').AsInteger > 1 then
                                    Count := CDS_Count.FieldByName('COUNTNUM').AsInteger
                                 else
                                    Count := 0;
                              end
                           else
                              Count := 0;

                           // 낙찰된 내용을 set한다.
                           if (CDS_W_2.RecordCount > 0) and (Count <> 0) then
                              begin
                                 CDS_W_2.Last;    // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                                 CDSet3.Edit;
                                 // StringGrid2의 그룹을 찾는다.
                                 for i := 1 to StringGrid1.RowCount - 1 do
                                    begin
                                       if StringGrid1.Cells[1, i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                                          Break;
                                    end;

                                 StringGrid1.Cells[8, i]
                                    := CDS_W_2.FieldByName('rownum').AsString;
                                 CDSet3.FieldByName('WIN_CNT').Value
                                    := CDS_W_2.FieldByName('rownum').AsInteger;

                                 // 낙찰자가 다수인 경우
                                 if CDS_W_2.FieldByName('rownum').AsInteger > 1 then
                                    begin
                                       StringGrid1.Cells[7, i]
                                          := format('%7.2n', [CDS_W_2.FieldByName('A_APP_RAT').AsFloat]);
                                       StringGrid1.Cells[11, i]
                                          := 'N';
                                       CDSet3.FieldByName('A_WIN_RAT').Value
                                          := CDS_W_2.FieldByName('A_APP_RAT').AsFloat;
                                       CDSet3.FieldByName('A_END_YN').Value := 'N';
                                    end
                                 else             // 낙찰자가 하나인 경우
                                    begin
                                       StringGrid1.Cells[7, i]
                                          := format('%7.2n', [CDS_W_2.FieldByName('A_APP_RAT').AsFloat]);
                                       StringGrid1.Cells[9, i]
                                          := CDS_W_2.FieldByName('A_APP_VEN_NO').AsString;
                                       StringGrid1.Cells[10, i]
                                          := Trim(CDS_W_2.FieldByName('B_VENDOR_NM').AsString);
                                       StringGrid1.Cells[11, i]
                                          := 'Y';
                                       StringGrid1.Cells[4, i] // 제조회사 명
                                       := Trim(CDS_W_2.FieldByName('C_MAKER_NM').AsString);
                                       StringGrid1.Cells[3, i] // 제조회사
                                       := CDS_W_2.FieldByName('A_MAKER_CD').AsString;
                                       StringGrid1.Cells[5, i] // 보험약가
                                       := format('%7.0n', [CDS_W_2.FieldByName('A_INS_MONY').AsFloat]);

                                       CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                          := CDS_w_2.FieldByName('A_APP_VEN_NO').AsString;
                                       CDSet3.FieldByName('WIN_VEN_NM').Value
                                          := CDS_w_2.FieldByName('B_VENDOR_NM').AsString;
                                       CDSet3.FieldByName('A_WIN_RAT').Value
                                          := CDS_w_2.FieldByName('A_APP_RAT').AsFloat;
                                       // 낙찰 차액은 낙찰가 - 예정가
                                       CDSet3.FieldByName('WIN_MIN_MONY').Value
                                          := CDS_w_2.FieldByName('A_APP_RAT').AsFloat
                                          - CDSet3.FieldByName('A_SER_RAT').AsFloat;
                                       // 선정회사 set
                                       if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 1
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_2').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 2
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_3').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 3
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_4').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 4
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_5').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 5;

                                       CDSet3.FieldByName('C_MAKER_CD').Value
                                          := CDS_W_2.FieldByName('A_MAKER_CD').AsString;
                                       CDSet3.FieldByName('C_INS_MO').Value
                                          := CDS_W_2.FieldByName('A_INS_MONY').AsFloat;
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := (CDS_W_2.FieldByName('A_INS_MONY').AsFloat
                                          * CDS_W_2.FieldByName('A_APP_RAT').AsFloat)
                                          / 100;
                                       CDSet3.FieldByName('A_END_YN').Value := 'Y';
                                    end;

                                 CDSet3.Post;
                              end;                // if CDS_W_2.RecordCount end
                        end                       // 초기 점검.
                     else
                        begin                     // 그룹이 같은 경우 처리
                           // 낙찰된 내용을 set한다.
                           if CDS_W_2.RecordCount > 0 then
                              begin
                                 CDS_W_2.Last;    // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                                 CDSet3.Edit;

                                 CDSet3.FieldByName('WIN_CNT').Value
                                    := CDS_W_2.FieldByName('rownum').AsInteger;

                                 // 낙찰자가 다수인 경우
                                 if CDS_W_2.FieldByName('rownum').AsInteger > 1 then
                                    begin
                                       CDSet3.FieldByName('A_WIN_RAT').Value
                                          := CDS_W_2.FieldByName('A_APP_RAT').AsFloat;
                                       CDSet3.FieldByName('A_END_YN').Value := 'N';
                                    end
                                 else             // 낙찰자가 하나인 경우
                                    begin
                                       CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                          := CDS_w_2.FieldByName('A_APP_VEN_NO').AsString;
                                       CDSet3.FieldByName('WIN_VEN_NM').Value
                                          := CDS_w_2.FieldByName('B_VENDOR_NM').AsString;
                                       CDSet3.FieldByName('A_WIN_RAT').Value
                                          := CDS_w_2.FieldByName('A_APP_RAT').AsFloat;
                                       // 낙찰 차액은 낙찰가 - 예정가
                                       CDSet3.FieldByName('WIN_MIN_MONY').Value
                                          := CDS_w_2.FieldByName('A_APP_RAT').AsFloat
                                          - CDSet3.FieldByName('A_SER_RAT').AsFloat;
                                       // 선정회사 set
                                       if CDSet3.FieldByName('A_MAKER_CD_1').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 1
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_2').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 2
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_3').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 3
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_4').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 4
                                       else
                                          if CDSet3.FieldByName('A_MAKER_CD_5').AsString
                                          = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                                          CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 5;

                                       CDSet3.FieldByName('C_MAKER_CD').Value
                                          := CDS_w_2.FieldByName('A_MAKER_CD').AsString;
                                       CDSet3.FieldByName('C_INS_MO').Value
                                          := CDS_w_2.FieldByName('A_INS_MONY').AsFloat;
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := (CDS_w_2.FieldByName('A_INS_MONY').AsFloat
                                          * CDS_w_2.FieldByName('A_APP_RAT').AsFloat)
                                          / 100;
                                       CDSet3.FieldByName('A_END_YN').Value := 'Y';
                                    end;

                                 CDSet3.Post;
                              end;                // if CDS_W_2.RecordCount end
                        end;                      // 그룹이 같은 경우 처리 end
                  end;                            // end_yn 점검.
               sGrpcd := '';
            end                                   // 2 그룹별 비율입찰 end-----------------------------//
         else
            // 품목별 단가 입찰계약 -------------------------------------//
            if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '3' then
            begin                                 // 품목별 단가를 낙찰 하기위한 작업.
               if CDSet3.FieldByName('A_END_YN').AsString = 'N' then
                  begin
                     CDS_W_3.Active := False;
                     with CDS_W_3.SQL do
                        begin
                           Clear;
                           ADD('select  1 rownum,                                                  ');
                           ADD('        A.APP_VEN_NO,                                            ');
                           ADD('        A.APP_MONY,                                              ');
                           ADD('        B.VENDOR_NM,                                             ');
                           ADD('        '''' ASSET_CLS,                                            ');
                           ADD('        '''' MTR_CD,                                               ');
                           ADD('        '''' MTR_SUBCD,                                            ');
                           ADD('        '''' MTR_NM_KOR                                            ');
                           ADD('From   GEAPPCDT A, GEVNDIFT B                                            ');
                           ADD('where  A.APP_VEN_NO   = B.VENDOR_CD                                      ');
                           ADD('and    A.WIN_CLS_CD  IS NULL                                             ');
                           ADD('and    A.BID_CLS      = :I_BID_CLS                                 ');
                           ADD('and    A.DEPT_CD      = :I_DEPT_CD                                 ');
                           ADD('and    A.YR           = :I_YR                                      ');
                           ADD('and    A.SEQ          = convert(integer, :I_SEQ)                                      ');
                           ADD('and    A.BID_SEQ      = convert(integer, :I_BID_SEQ)                                  ');
                           ADD('and    A.BID_CLS_CD   = :I_BID_CLS_CD                              ');
                           ADD('and    A.BID_GRP_CD   = :I_LINE_NO                                  ');
                           ADD('and    A.APP_MONY     = (Select Min(A.APP_MONY)                          ');
                           ADD('                         From   GEAPPCDT A, GEBIDDDT B                   ');
                           ADD('                         Where  A.BID_CLS      = B.BID_CLS               ');
                           ADD('                         and    A.DEPT_CD      = B.DEPT_CD               ');
                           ADD('                         and    A.YR           = B.YR                    ');
                           ADD('                         and    A.SEQ          = B.SEQ                   ');
                           ADD('                         and    A.BID_GRP_CD   = convert(char, B.LINE_NO)               ');
                           ADD('                         and    A.WIN_CLS_CD  IS NULL                    ');
                           ADD('                         and    A.APP_MONY    <> 0                       ');
                           ADD('                         and    A.BID_CLS      = :I1_BID_CLS       ');
                           ADD('                         and    A.DEPT_CD      = :I1_DEPT_CD       ');
                           ADD('                         and    A.YR           = :I1_YR            ');
                           ADD('                         and    A.SEQ          = convert(integer, :I1_SEQ)            ');
                           ADD('                         and    A.BID_SEQ      = convert(integer, :I1_BID_SEQ)        ');
                           ADD('                         and    A.BID_CLS_CD   = :I1_BID_CLS_CD    ');
                           ADD('                         and    A.BID_GRP_CD   = :I1_LINE_NO        ');
                           ADD('                         and    A.APP_MONY    <= B.SER_PRC)              ');
                        end;
                     with CDS_W_3.Parameters do
                        begin
                           ParamByName('I_BID_CLS').Value := stxType.Caption;
                           ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                           ParamByName('I_YR').Value := sedYear.Text;
                           ParamByName('I_SEQ').Value := edtNum.Text;
                           ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                           ParamByName('I_BID_CLS_CD').Value := '3';
                           ParamByName('I_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                           // SUB QUERY
                           ParamByName('I1_BID_CLS').Value := stxType.Caption;
                           ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
                           ParamByName('I1_YR').Value := sedYear.Text;
                           ParamByName('I1_SEQ').Value := edtNum.Text;
                           ParamByName('I1_BID_SEQ').Value := edtNum_Bidseq.Text;
                           ParamByName('I1_BID_CLS_CD').Value := '3';
                           ParamByName('I1_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                        end;                      // with EP_WIN end
                     CDS_W_3.Active := True;
                     if CDS_W_3.RecordCount > 1 then
                        for i := 0 to CDS_W_3.RecordCount - 1 do
                           begin
                              CDS_W_3.First;
                              CDS_W_3.FieldByName('rownum').Value := i + 1;
                              CDS_W_3.Next;
                           end;

                     // 응찰업체의 count를 점검한다.
                     Count := 0;
                     CDS_Count.Active := False;
                     with CDS_Count.SQL do
                        begin
                           Clear;
                           ADD(' select count(*) COUNTNUM           ');
                           ADD('   From                                   ');
                           ADD('        GEAPPCDT                          ');
                           ADD('  where                                   ');
                           ADD('        BID_CLS      = :I_BID_CLS   ');
                           ADD('    and DEPT_CD      = :I_DEPT_CD   ');
                           ADD('    and YR           = :I_YR        ');
                           ADD('    and SEQ          = convert(integer, :I_SEQ)        ');
                           ADD('    and BID_SEQ      = convert(integer, :I_BID_SEQ)    ');
                           ADD('    and BID_CLS_CD   = :I_BID_CLS_CD  ');
                           ADD('    and BID_GRP_CD   = :I_BID_GRP_CD  ');
                        end;
                     with CDS_Count.Parameters do
                        begin
                           ParamByName('I_BID_CLS').Value := stxType.Caption;
                           ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                           ParamByName('I_YR').Value := sedYear.Text;
                           ParamByName('I_SEQ').Value := edtNum.Text;
                           ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                           ParamByName('I_BID_CLS_CD').Value := '3';
                           ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                        end;                      // with EP_WIN end
                     CDS_Count.Active := True;
                     if CDS_Count.RecordCount > 0 then
                        begin                     // 자료가 있지만 1인 내용은 유찰이므로 0 set
                           if CDS_Count.FieldByName('COUNTNUM').AsInteger > 1 then
                              Count := CDS_Count.FieldByName('COUNTNUM').AsInteger
                           else
                              Count := 0;
                        end
                     else
                        Count := 0;

                     // 낙찰된 내용을 set한다.
                     if (CDS_W_3.RecordCount > 0) and (Count <> 0) then
                        begin
                           CDS_W_3.Last;          // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                           CDSet3.Edit;

                           CDSet3.FieldByName('WIN_CNT').Value
                              := CDS_W_3.FieldByName('rownum').AsInteger;

                           // 낙찰자가 다수인 경우
                           if CDS_W_3.FieldByName('rownum').AsInteger > 1 then
                              begin
                                 CDSet3.FieldByName('A_WIN_MONY').Value
                                    := CDS_W_3.FieldByName('A_APP_MONY').AsFloat;
                                 // 낙찰 차액은 낙찰가 - 예정가
                                 CDSet3.FieldByName('WIN_MIN_MONY').Value
                                    := CDS_W_3.FieldByName('A_APP_MONY').AsFloat
                                    - CDSet3.FieldByName('A_SER_PRC').AsFloat;
                                 CDSet3.FieldByName('A_END_YN').Value := 'N';
                              end
                           else                   // 낙찰자가 하나인 경우
                              begin
                                 CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                    := CDS_W_3.FieldByName('A_APP_VEN_NO').AsString;
                                 CDSet3.FieldByName('WIN_VEN_NM').Value
                                    := CDS_W_3.FieldByName('B_VENDOR_NM').AsString;
                                 CDSet3.FieldByName('A_WIN_MONY').Value
                                    := CDS_W_3.FieldByName('A_APP_MONY').AsFloat;
                                 // 낙찰 차액은 낙찰가 - 예정가
                                 CDSet3.FieldByName('WIN_MIN_MONY').Value
                                    := CDS_W_3.FieldByName('A_APP_MONY').AsFloat
                                    - CDSet3.FieldByName('A_SER_PRC').AsFloat;
                                 CDSet3.FieldByName('A_END_YN').Value := 'Y';
                              end;

                           CDSet3.Post;
                        end;                      // if CDS_W_3.RecordCount end
                  end;
            end                                   // 3 품목별 단가입찰 end-----------------------------//
         else
            // 그룹별 단가 입찰계약 -------------------------------------//
            if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '4' then
            begin                                 // 그룹별 단가를 낙찰 하기위한 작업.
               if CDSet3.FieldByName('A_END_YN').AsString = 'N' then
                  begin
                     if (fTime4 = 'Y') or
                        (CDSet3.FieldByName('A_BID_GRP_CD').AsString <> sGrpcd) then
                        begin
                           fTime4 := 'N';         // 처음 만 실행
                           sGrpcd := CDSet3.FieldByName('A_BID_GRP_CD').AsString;

                           CDS_W_4.Active := False;
                           with CDS_W_4.SQL do
                              begin
                                 Clear;
                                 ADD('select  1  rownum,                                                                        ');
                                 ADD('        A.APP_VEN_NO      A_APP_VEN_NO,                                                            ');
                                 ADD('        A.APP_MONY        A_APP_MONY,                                                              ');
                                 ADD('        A.MAKER_CD        A_MAKER_CD,                                                              ');
                                 ADD('        A.INS_MONY        A_INS_MONY,                                                              ');
                                 ADD('        B.VENDOR_NM       B_VENDOR_NM,                                                             ');
                                 ADD('        '''' ASSET_CLS,                                                                  ');
                                 ADD('        '''' MTR_CD,                                                                     ');
                                 ADD('        '''' MTR_SUBCD,                                                                  ');
                                 ADD('        '''' MTR_NM_KOR,                                                                 ');
                                 ADD('        '''' EXP_NM                                                                      ');
                                 ADD('   From                                                                                        ');
                                 ADD('        GEAPPCDT A, GEVNDIFT B                                                                 ');
                                 ADD('  where                                                                                        ');
                                 ADD('        A.APP_VEN_NO   = B.VENDOR_CD                                                           ');
                                 ADD('    and A.WIN_CLS_CD  IS NULL                                                                  ');
                                 ADD('    and A.BID_CLS      = :I_BID_CLS                                                      ');
                                 ADD('    and A.DEPT_CD      = :I_DEPT_CD                                                      ');
                                 ADD('    and A.YR           = :I_YR                                                           ');
                                 ADD('    and A.SEQ          = :I_SEQ                                                           ');
                                 ADD('    and A.BID_SEQ      = :I_BID_SEQ                                                       ');
                                 ADD('    and A.BID_CLS_CD   = :I_BID_CLS_CD                                                   ');
                                 ADD('    and A.BID_GRP_CD   = :I_BID_GRP_CD                                                   ');
                                 ADD('    and A.APP_MONY     = (Select Min(A.APP_MONY)                                               ');
                                 ADD('                            From                                                               ');
                                 ADD('                                 GEAPPCDT A, GEBIDDDT B                                        ');
                                 ADD('                           Where                                                               ');
                                 ADD('                                 A.BID_CLS     = B.BID_CLS                                     ');
                                 ADD('                             and A.DEPT_CD     = B.DEPT_CD                                     ');
                                 ADD('                             and A.YR          = B.YR                                          ');
                                 ADD('                             and A.SEQ         = B.SEQ                                         ');
                                 ADD('                             and A.BID_GRP_CD  = B.BID_GRP_CD                                  ');
                                 ADD('                             and A.WIN_CLS_CD IS NULL                                          ');
                                 ADD('                             and A.APP_MONY   <> 0                                             ');
                                 ADD('                             and A.BID_CLS     = :I1_BID_CLS                             ');
                                 ADD('                             and A.DEPT_CD     = :I1_DEPT_CD                             ');
                                 ADD('                             and A.YR          = :I1_YR                                  ');
                                 ADD('                             and A.SEQ         = :I1_SEQ                                  ');
                                 ADD('                             and A.BID_SEQ     = :I1_BID_SEQ                              ');
                                 ADD('                             and A.BID_CLS_CD  = :I1_BID_CLS_CD                          ');
                                 ADD('                             and A.BID_GRP_CD  = :I1_BID_GRP_CD                          ');
                                 ADD('                             and A.APP_MONY   <= (Select Sum(B.SER_PRC)                        ');
                                 ADD('                                                   From                                        ');
                                 ADD('                                                        GEAPPCDT A, GEBIDDDT B                 ');
                                 ADD('                                                   Where                                       ');
                                 ADD('                                                         A.BID_CLS     = B.BID_CLS             ');
                                 ADD('                                                     and A.DEPT_CD     = B.DEPT_CD             ');
                                 ADD('                                                     and A.YR          = B.YR                  ');
                                 ADD('                                                     and A.SEQ         = B.SEQ                 ');
                                 ADD('                                                     and A.BID_CLS_CD  = B.BID_CLS_CD          ');
                                 ADD('                                                     and A.BID_GRP_CD  = B.BID_GRP_CD          ');
                                 ADD('                                                     and A.WIN_CLS_CD IS NULL                  ');
                                 ADD('                                                     and A.BID_CLS     = :I2_BID_CLS     ');
                                 ADD('                                                     and A.DEPT_CD     = :I2_DEPT_CD     ');
                                 ADD('                                                     and A.YR          = :I2_YR          ');
                                 ADD('                                                     and A.SEQ         = :I2_SEQ          ');
                                 ADD('                                                     and A.BID_SEQ     = :I2_BID_SEQ      ');
                                 ADD('                                                     and A.BID_CLS_CD  = :I2_BID_CLS_CD  ');
                                 ADD('                                                     and A.BID_GRP_CD  = :I2_BID_GRP_CD)) ');

                              end;

                           with CDS_W_4.Parameters do
                              begin
                                 ParamByName('I_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I_YR').Value := sedYear.Text;
                                 ParamByName('I_SEQ').Value := edtNum.Text;
                                 ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I_BID_CLS_CD').Value := '4';
                                 ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                                 // SUB QUERY
                                 ParamByName('I1_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I1_YR').Value := sedYear.Text;
                                 ParamByName('I1_SEQ').Value := edtNum.Text;
                                 ParamByName('I1_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I1_BID_CLS_CD').Value := '4';
                                 ParamByName('I1_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                                 // SUB1 QUERY
                                 ParamByName('I2_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I2_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I2_YR').Value := sedYear.Text;
                                 ParamByName('I2_SEQ').Value := edtNum.Text;
                                 ParamByName('I2_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I2_BID_CLS_CD').Value := '4';
                                 ParamByName('I2_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                              end;                // with EP_WIN end
                           CDS_W_4.Active := True;
                           if CDS_W_4.RecordCount > 1 then
                              for i := 0 to CDS_W_4.RecordCount - 1 do
                                 begin
                                    CDS_W_4.First;
                                    CDS_W_4.FieldByName('rownum').Value := i + 1;
                                    CDS_W_4.Next;
                                 end;

                           // 응찰업체의 count를 점검한다.
                           Count := 0;
                           CDS_Count.Active := False;
                           with CDS_Count.SQL do
                              begin
                                 Clear;
                                 ADD(' select count(*) COUNTNUM           ');
                                 ADD('   From                                   ');
                                 ADD('        GEAPPCDT                          ');
                                 ADD('  where                                   ');
                                 ADD('        BID_CLS      = :I_BID_CLS   ');
                                 ADD('    and DEPT_CD      = :I_DEPT_CD   ');
                                 ADD('    and YR           = :I_YR        ');
                                 ADD('    and SEQ          = convert(integer, :I_SEQ)        ');
                                 ADD('    and BID_SEQ      = convert(integer, :I_BID_SEQ)    ');
                                 ADD('    and BID_CLS_CD   = :I_BID_CLS_CD  ');
                                 ADD('    and BID_GRP_CD   = :I_BID_GRP_CD  ');
                              end;
                           with CDS_Count.Parameters do
                              begin
                                 ParamByName('I_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I_YR').Value := sedYear.Text;
                                 ParamByName('I_SEQ').Value := edtNum.Text;
                                 ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I_BID_CLS_CD').Value := '4';
                                 ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
                              end;                // with EP_WIN end
                           CDS_Count.Active := True;
                           if CDS_Count.RecordCount > 0 then
                              begin               // 자료가 있지만 1인 내용은 유찰이므로 0 set
                                 if CDS_Count.FieldByName('COUNTNUM').AsInteger > 1 then
                                    Count := CDS_Count.FieldByName('COUNTNUM').AsInteger
                                 else
                                    Count := 0;
                              end
                           else
                              Count := 0;

                           // 낙찰된 내용을 set한다.
                           if (CDS_W_4.RecordCount > 0) and (Count <> 0) then
                              begin
                                 CDS_W_4.Last;    // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                                 CDSet3.Edit;

                                 // StringGrid2의 그룹을 찾는다.
                                 for i := 1 to StringGrid2.RowCount - 1 do
                                    begin
                                       if StringGrid2.Cells[1, i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                                          Break;
                                    end;

                                 StringGrid2.Cells[8, i]
                                    := CDS_W_4.FieldByName('rownum').AsString;
                                 CDSet3.FieldByName('WIN_CNT').Value
                                    := CDS_W_4.FieldByName('rownum').AsInteger;

                                 // 낙찰자가 다수인 경우
                                 if CDS_W_4.FieldByName('rownum').AsInteger > 1 then
                                    begin
                                       StringGrid2.Cells[7, i]
                                          := format('%7.0n', [CDS_W_4.FieldByName('A_APP_MONY').AsFloat]);
                                       StringGrid2.Cells[11, i]
                                          := 'N';
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_4.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid2.Cells[6, i])));

                                       CDSet3.FieldByName('A_END_YN').Value := 'N';
                                    end
                                 else             // 낙찰자가 하나인 경우
                                    begin
                                       StringGrid2.Cells[7, i]
                                          := format('%7.0n', [CDS_W_4.FieldByName('A_APP_MONY').AsFloat]);
                                       StringGrid2.Cells[9, i]
                                          := CDS_W_4.FieldByName('A_APP_VEN_NO').AsString;
                                       StringGrid2.Cells[10, i]
                                          := CDS_W_4.FieldByName('B_VENDOR_NM').AsString;
                                       StringGrid2.Cells[11, i]
                                          := 'Y';
                                       // 제조회사 명 조회
                                       CDS_Mak.Active := False;
                                       with CDS_Mak.Parameters do
                                          begin
                                             ParamByName('I_MAKER_CD').Value
                                                := CDS_W_4.FieldByName('A_MAKER_CD').AsString;
                                          end;
                                       CDS_Mak.Active := True;
                                       StringGrid2.Cells[4, i] // 제조회사 명
                                       := CDS_Mak.FieldByName('MAKER_NM').AsString;
                                       CDS_Mak.Active := False;

                                       StringGrid2.Cells[3, i] // 제조회사
                                       := CDS_W_4.FieldByName('A_MAKER_CD').AsString;
                                       StringGrid2.Cells[5, i] // 보험약가
                                       := format('%7.0n', [CDS_W_4.FieldByName('A_INS_MONY').AsFloat]);

                                       CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                          := CDS_W_4.FieldByName('A_APP_VEN_NO').AsString;
                                       CDSet3.FieldByName('WIN_VEN_NM').Value
                                          := CDS_W_4.FieldByName('B_VENDOR_NM').AsString;
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_4.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid2.Cells[6, i])));
                                       CDSet3.FieldByName('A_END_YN').Value := 'Y';
                                    end;

                                 CDSet3.Post;
                              end;                // if CDS_W_4.RecordCount end
                        end                       // 초기 점검.
                     else
                        begin                     // 그룹이 같은 경우 처리
                           // 낙찰된 내용을 set한다.
                           if CDS_W_4.RecordCount > 0 then
                              begin
                                 CDS_W_4.Last;    // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                                 CDSet3.Edit;

                                 CDSet3.FieldByName('WIN_CNT').Value
                                    := CDS_W_4.FieldByName('rownum').AsInteger;

                                 for i := 1 to StringGrid2.RowCount - 1 do
                                    begin
                                       if StringGrid2.Cells[1, i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                                          Break;
                                    end;
                                 // 낙찰자가 다수인 경우
                                 if CDS_W_4.FieldByName('rownum').AsInteger > 1 then
                                    begin
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_4.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid2.Cells[6, i])));

                                       CDSet3.FieldByName('A_END_YN').Value := 'N';
                                    end
                                 else             // 낙찰자가 하나인 경우
                                    begin
                                       CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                          := CDS_W_4.FieldByName('A_APP_VEN_NO').AsString;
                                       CDSet3.FieldByName('WIN_VEN_NM').Value
                                          := CDS_W_4.FieldByName('B_VENDOR_NM').AsString;
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_4.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid2.Cells[6, i])));
                                       CDSet3.FieldByName('A_END_YN').Value := 'Y';
                                    end;

                                 CDSet3.Post;
                              end;                // if CDS_W_4.RecordCount end
                        end;                      // 그룹이 같은 경우 처리 end
                  end;                            // end_yn 점검.
               sGrpcd := '';
            end                                   // 4 그룹별 단가입찰 end-----------------------------//
         else
            // 그룹별 금액 총액  -------------------------------------//
            if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '5' then
            begin                                 // 그룹별 총액를 낙찰 하기위한 작업.
               if CDSet3.FieldByName('A_END_YN').AsString = 'N' then
                  begin
                     if (fTime5 = 'Y') or
                        (CDSet3.FieldByName('A_BID_GRP_CD').AsString <> sGrpcd) then
                        begin
                           fTime5 := 'N';         // 처음 만 실행
                           sGrpcd := CDSet3.FieldByName('A_BID_GRP_CD').AsString;

                           CDS_W_5.Active := False;
                           with CDS_W_5.SQL do
                              begin
                                 Clear;
                                 ADD('select  rownum,                                                                            ');
                                 ADD('        A.APP_VEN_NO        A_APP_VEN_NO,                                                                ');
                                 ADD('        A.APP_MONY          A_APP_MONY,                                                                  ');
                                 ADD('        A.MAKER_CD          A_MAKER_CD,                                                                  ');
                                 ADD('        A.INS_MONY          A_INS_MONY,                                                                  ');
                                 ADD('        B.VENDOR_NM         B_VENDOR_NM,                                                                 ');
                                 ADD('        '''' ASSET_CLS,                                                                      ');
                                 ADD('        '''' MTR_CD,                                                                         ');
                                 ADD('        '''' MTR_SUBCD,                                                                      ');
                                 ADD('        '''' MTR_NM_KOR,                                                                     ');
                                 ADD('        '''' EXP_NM                                                                          ');
                                 ADD('   From                                                                                            ');
                                 ADD('        GEAPPCDT A, GEVNDIFT B                                                                     ');
                                 ADD('  where                                                                                            ');
                                 ADD('        A.APP_VEN_NO   = B.VENDOR_CD                                                               ');
                                 ADD('    and A.WIN_CLS_CD  IS NULL                                                                      ');
                                 ADD('    and A.BID_CLS      = :I_BID_CLS                                                          ');
                                 ADD('    and A.DEPT_CD      = :I_DEPT_CD                                                          ');
                                 ADD('    and A.YR           = :I_YR                                                               ');
                                 ADD('    and A.SEQ          = convert(integer, :I_SEQ)                                                               ');
                                 ADD('    and A.BID_SEQ      = convert(integer, :I_BID_SEQ)                                                           ');
                                 ADD('    and A.BID_CLS_CD   = :I_BID_CLS_CD                                                       ');
                                 ADD('    and A.BID_GRP_CD   = :I_BID_GRP_CD                                                       ');
                                 ADD('    and A.APP_MONY     = (Select Min(A.APP_MONY)                                                   ');
                                 ADD('                            From                                                                   ');
                                 ADD('                                 GEAPPCDT A, GEBIDDDT B                                            ');
                                 ADD('                           Where                                                                   ');
                                 ADD('                                 A.BID_CLS     = B.BID_CLS                                         ');
                                 ADD('                             and A.DEPT_CD     = B.DEPT_CD                                         ');
                                 ADD('                             and A.YR          = B.YR                                              ');
                                 ADD('                             and A.SEQ         = B.SEQ                                             ');
                                 ADD('                             and A.BID_GRP_CD  = B.BID_GRP_CD                                      ');
                                 ADD('                             and A.WIN_CLS_CD IS NULL                                              ');
                                 ADD('                             and A.APP_MONY   <> 0                                                 ');
                                 ADD('                             and A.BID_CLS     = :I1_BID_CLS                                 ');
                                 ADD('                             and A.DEPT_CD     = :I1_DEPT_CD                                 ');
                                 ADD('                             and A.YR          = :I1_YR                                      ');
                                 ADD('                             and A.SEQ         = convert(integer, :I1_SEQ)                                      ');
                                 ADD('                             and A.BID_SEQ     = convert(integer, :I1_BID_SEQ)                                  ');
                                 ADD('                             and A.BID_CLS_CD  = :I1_BID_CLS_CD                              ');
                                 ADD('                             and A.BID_GRP_CD  = :I1_BID_GRP_CD                              ');
                                 ADD('                             and A.APP_MONY   <= (Select Sum(B.MONY)                               ');
                                 ADD('                                                   From                                            ');
                                 ADD('                                                        GEAPPCDT A, GEBIDDDT B                     ');
                                 ADD('                                                   Where                                           ');
                                 ADD('                                                         A.BID_CLS     = B.BID_CLS                 ');
                                 ADD('                                                     and A.DEPT_CD     = B.DEPT_CD                 ');
                                 ADD('                                                     and A.YR          = B.YR                      ');
                                 ADD('                                                     and A.SEQ         = B.SEQ                     ');
                                 ADD('                                                     and A.BID_CLS_CD  = B.BID_CLS_CD              ');
                                 ADD('                                                     and A.BID_GRP_CD  = B.BID_GRP_CD              ');
                                 ADD('                                                     and A.WIN_CLS_CD IS NULL                      ');
                                 ADD('                                                     and A.BID_CLS     = :I2_BID_CLS         ');
                                 ADD('                                                     and A.DEPT_CD     = :I2_DEPT_CD         ');
                                 ADD('                                                     and A.YR          = :I2_YR              ');
                                 ADD('                                                     and A.SEQ         = convert(integer, :I2_SEQ)              ');
                                 ADD('                                                     and A.BID_SEQ     = convert(integer, :I2_BID_SEQ)          ');
                                 ADD('                                                     and A.BID_CLS_CD  = :I2_BID_CLS_CD      ');
                                 ADD('                                                     and A.BID_GRP_CD  = :I2_BID_GRP_CD))    ');
                              end;
                           with CDS_W_5.Parameters do
                              begin
                                 ParamByName('I_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I_YR').Value := sedYear.Text;
                                 ParamByName('I_SEQ').Value := edtNum.Text;
                                 ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I_BID_CLS_CD').Value := '5';
                                 ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                                 // SUB QUERY
                                 ParamByName('I1_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I1_YR').Value := sedYear.Text;
                                 ParamByName('I1_SEQ').Value := edtNum.Text;
                                 ParamByName('I1_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I1_BID_CLS_CD').Value := '5';
                                 ParamByName('I1_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                                 // SUB1 QUERY
                                 ParamByName('I2_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I2_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I2_YR').Value := sedYear.Text;
                                 ParamByName('I2_SEQ').Value := edtNum.Text;
                                 ParamByName('I2_BID_SEQ').Value := edtNum_Bidseq.Text;
                                 ParamByName('I2_BID_CLS_CD').Value := '5';
                                 ParamByName('I2_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                              end;                // with EP_WIN end
                           CDS_W_5.Active := True;
                           if CDS_W_5.RecordCount > 1 then
                              for i := 0 to CDS_W_5.RecordCount - 1 do
                                 begin
                                    CDS_W_5.First;
                                    CDS_W_5.FieldByName('rownum').Value := i + 1;
                                    CDS_W_5.Next;
                                 end;

                           // 응찰업체의 count를 점검한다.
                           Count := 0;
                           CDS_Count1.Active := False;
                           with CDS_Count1.SQL do
                              begin
                                 Clear;
                                 ADD(' select count(*) COUNTNUM           ');
                                 ADD('   From                                   ');
                                 ADD('        GEAPPCDT                          ');
                                 ADD('  where                                   ');
                                 ADD('        BID_CLS      = :I_BID_CLS   ');
                                 ADD('    and DEPT_CD      = :I_DEPT_CD   ');
                                 ADD('    and YR           = :I_YR        ');
                                 ADD('    and SEQ          = convert(integer, :I_SEQ)        ');
                                 ADD('    and BID_SEQ      = convert(integer, :I_BID_SEQ)    ');
                                 ADD('    and BID_CLS_CD   = :I_BID_CLS_CD  ');
                              end;
                           with CDS_Count1.Parameters do
                              begin
                                 ParamByName('I_BID_CLS').Value := stxType.Caption;
                                 ParamByName('I_DEPT_CD').Value := stxDept.Caption;
                                 ParamByName('I_YR').Value := sedYear.Text;
                                 ParamByName('I_SEQ').Value := edtNum.Text;
                                 ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Value;
                                 ParamByName('I_BID_CLS_CD').Value := '5';
                              end;                // with EP_Count end
                           CDS_Count1.Active := True;

                           if CDS_Count1.RecordCount > 0 then
                              begin               // 자료가 있지만 1인 내용은 유찰이므로 0 set
                                 if CDS_Count1.FieldByName('COUNTNUM').AsInteger > 1 then
                                    Count := CDS_Count1.FieldByName('COUNTNUM').AsInteger
                                 else
                                    Count := 0;
                              end
                           else
                              Count := 0;

                           // 낙찰된 내용을 set한다.
                           if (CDS_W_5.RecordCount > 0) and (Count <> 0) then
                              begin
                                 CDS_W_5.Last;    // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                                 CDSet3.Edit;

                                 // StringGrid2의 그룹을 찾는다.
                                 for i := 1 to StringGrid3.RowCount - 1 do
                                    begin
                                       if StringGrid3.Cells[1, i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                                          Break;
                                    end;

                                 StringGrid3.Cells[8, i]
                                    := CDS_W_5.FieldByName('rownum').AsString;
                                 CDSet3.FieldByName('WIN_CNT').Value
                                    := CDS_W_5.FieldByName('rownum').AsInteger;

                                 // 낙찰자가 다수인 경우
                                 if CDS_W_5.FieldByName('rownum').AsInteger > 1 then
                                    begin
                                       StringGrid3.Cells[7, i]
                                          := format('%7.0n', [CDS_W_5.FieldByName('A_APP_MONY').AsFloat]);
                                       StringGrid3.Cells[11, i]
                                          := 'N';

                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_5.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid3.Cells[6, i])));
                                       CDSet3.FieldByName('A_END_YN').Value := 'N';
                                    end
                                 else             // 낙찰자가 하나인 경우
                                    begin
                                       StringGrid3.Cells[7, i]
                                          := format('%7.0n', [CDS_W_5.FieldByName('A_APP_MONY').AsFloat]);
                                       StringGrid3.Cells[9, i]
                                          := CDS_W_5.FieldByName('A_APP_VEN_NO').AsString;
                                       StringGrid3.Cells[10, i]
                                          := CDS_W_5.FieldByName('B_VENDOR_NM').AsString;
                                       StringGrid3.Cells[11, i]
                                          := 'Y';

                                       CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                          := CDS_W_5.FieldByName('A_APP_VEN_NO').AsString;
                                       CDSet3.FieldByName('WIN_VEN_NM').Value
                                          := CDS_W_5.FieldByName('B_VENDOR_NM').AsString;
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_5.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid3.Cells[6, i])));
                                       CDSet3.FieldByName('A_END_YN').Value := 'Y';
                                    end;
                              end;                // CDS_W_5.RecordCount <> 0 then
                        end
                     else
                        begin                     // 그룹이 같은 경우 처리
                           // 낙찰된 내용을 set한다.
                           if CDS_W_5.RecordCount > 0 then
                              begin
                                 CDS_W_5.Last;    // 제일 마지막 자료를 set하므로 낙찰자 수를 가져온다.
                                 CDSet3.Edit;

                                 CDSet3.FieldByName('WIN_CNT').Value
                                    := CDS_W_5.FieldByName('rownum').AsInteger;

                                 for i := 1 to StringGrid3.RowCount - 1 do
                                    begin
                                       if StringGrid3.Cells[1, i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                                          Break;
                                    end;
                                 // 낙찰자가 다수인 경우
                                 if CDS_W_5.FieldByName('rownum').AsInteger > 1 then
                                    begin
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_5.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid3.Cells[6, i])));
                                       CDSet3.FieldByName('A_END_YN').Value := 'N';
                                    end
                                 else             // 낙찰자가 하나인 경우
                                    begin
                                       CDSet3.FieldByName('A_WIN_VEN_CD').Value
                                          := CDS_W_5.FieldByName('A_APP_VEN_NO').AsString;
                                       CDSet3.FieldByName('WIN_VEN_NM').Value
                                          := CDS_W_5.FieldByName('B_VENDOR_NM').AsString;
                                       CDSet3.FieldByName('A_WIN_MONY').Value
                                          := CDSet3.FieldByName('A_SER_PRC').Value
                                          * (CDS_W_5.FieldByName('A_APP_MONY').AsFloat
                                          / StrToFloat(GetNumeric(StringGrid3.Cells[6, i])));
                                       CDSet3.FieldByName('A_END_YN').Value := 'Y';
                                    end;
                                 CDSet3.Post;
                              end;                // if CDS_W_5.RecordCount end
                        end;                      // 그룹이 같은 경우 처리 end
                  end;                            // end_yn 점검.
            end;                                  // 5 그룹별 단가입찰 end-----------------------------//

         CDSet3.Next;
      end;                                        // cdset3 while end

   //   finally // try ~ finally는 처리 중 판넬을 죽이고 error 메시지를 보여준다.
   //      HideWait;  // 작업 중 판넬을 죽인다.(exit일 때는 exit문 전에 이 내용을 기술한다)
   //   end;

   //   IndexFieldNames := '';
end;

procedure TGE3108S0.bbtSaveClick(Sender: TObject);
var
   i, rv: integer;
   ROW_CNT: string;
   PROC_END_CD: string;
   PROC_END_DTE: string;
   ID: string;
   USER_DATE: string;
   WIN_VEN_CD: Variant;
   WIN_MONY: Variant;
   WIN_RAT: Variant;
   CHO_MAKER_NO: Variant;
   REM: Variant;
   NOWIN_CNT: Variant;
   MID_MAN_YN: Variant;
   END_YN: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   BID_SEQ: string;
   LINE_NO: Variant;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   WIN_MIN_MONY: Variant;
   WIN_CLS_CD: Variant;

begin
   BID_CLS := stxType.Caption;
   DEPT_CD := stxDept.Caption;
   YR := sedYear.Text;
   SEQ := edtNum.Text;
   BID_SEQ := edtNum_Bidseq.Text;
   ID := s_UserId;
   USER_DATE := DateToStr(DTP1.Date);

   with CDSet3 do
      begin
         WIN_VEN_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_RAT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         CHO_MAKER_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         REM := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         NOWIN_CNT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MID_MAN_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         END_YN := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         LINE_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BID_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BID_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_MIN_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         i := 0;
         check_y := 'N';

         First;
         while not Eof do
            begin
               if FieldByName('A_END_YN').AsString = 'Y' then
                  begin                           // 낙찰 점검
                     END_YN[i] := 'Y';
                     WIN_CLS_CD[i] := 'Y';
                     WIN_MONY[i] := FieldByName('A_WIN_MONY').AsString;
                     WIN_RAT[i] := FieldByName('A_WIN_RAT').AsString;
                     CHO_MAKER_NO[i] := FieldByName('A_CHO_MAKER_NO').AsString;
                     REM[i] := DateToStr(DTP1.Date); // 낙찰일자
                     WIN_MIN_MONY[i] := FieldByName('WIN_MIN_MONY').AsString;
                     MID_MAN_YN[i] := 'Y';
                     WIN_VEN_CD[i] := FieldByName('A_WIN_VEN_CD').AsString;
                  end
               else
                  begin                           // 유찰 점검
                     END_YN[i] := '';
                     WIN_CLS_CD[i] := '';
                     check_y := 'Y';
                  end;

               NOWIN_CNT[i] := Trim(edtNum_Bidseq.Text);
               LINE_NO[i] := FieldByName('A_LINE_NO').AsString;
               BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString;
               // 품목별 입찰 시는 line_no을 옮겨준다.
               if (FieldByName('A_BID_CLS_CD').AsString = '1') or
                  (FieldByName('A_BID_CLS_CD').AsString = '3') then
                  BID_GRP_CD[i] := FieldByName('A_LINE_NO').AsString
               else
                  BID_GRP_CD[i] := FieldByName('A_BID_GRP_CD').AsString;

               Next;
               i := i + 1;
            end;                                  // while end
      end;

   if check_y = 'N' then                          // 전체가 완료인지 점검한다.
      begin
         PROC_END_CD := 'Y';
         PROC_END_DTE := DateToStr(DTP1.Date);
      end
   else
      begin
         PROC_END_CD := '';
         PROC_END_DTE := '';
      end;

   ROW_CNT := IntToStr(i);

   rv := ge0_t_01_038(ROW_CNT, PROC_END_CD, PROC_END_DTE, ID, USER_DATE,
      WIN_VEN_CD, WIN_MONY, WIN_RAT, CHO_MAKER_NO, REM, NOWIN_CNT,
      MID_MAN_YN, END_YN, BID_CLS, DEPT_CD, YR, SEQ, BID_SEQ,
      LINE_NO, BID_CLS_CD, BID_GRP_CD, WIN_MIN_MONY, WIN_CLS_CD);

   if rv <= 0 then
      showmessage('저장 작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 저장 되었습니다.');
      end;
end;

procedure TGE3108S0.spb1Click(Sender: TObject);
var
   i: Integer;
begin
   dbgd21.Visible := False;
   dbgd31.Visible := False;
   dbgd42.Visible := False;
   dbgd52.Visible := False;
   dbgd62.Visible := False;

   if PageControl1.ActivePage = TabSheet1 then    // 품목별 단가 동가 처리
      dbgd21.Visible := True
   else
      if PageControl1.ActivePage = TabSheet2 then // 품목별 비율
      dbgd31.Visible := True
   else
      if PageControl1.ActivePage = TabSheet3 then // 그룹별 비율
      dbgd42.Visible := True
   else
      if PageControl1.ActivePage = TabSheet4 then // 그룹별 단가
      dbgd52.Visible := True
   else
      if PageControl1.ActivePage = TabSheet5 then // 금액 총액
      dbgd62.Visible := True;

   // 여러개의 낙찰된 업체 자료를 조회 한다.
   //------------------- 품목별 비율입찰 시작--------------------------//
   if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '1' then
      begin
         CDS_W_1.Active := False;
         with CDS_W_1.Parameters do
            begin
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_CLS_CD').Value := CDSet3.FieldByName('A_BID_CLS_CD').AsString;
               ParamByName('I_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
               // SUB QUERY
               ParamByName('I1_BID_CLS').Value := stxType.Caption;
               ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I1_YR').Value := sedYear.Text;
               ParamByName('I1_SEQ').Value := edtNum.Text;
               ParamByName('I1_BID_CLS_CD').Value := CDSet3.FieldByName('A_BID_CLS_CD').AsString;
               ParamByName('I1_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
            end;                                  // with EP_W_1 end
         CDS_W_1.Active := True;

         if CDS_W_1.RecordCount <> 0 then
            begin
               CDS_W_1.Edit;

               CDS_W_1.FieldByName('ASSET_CLS').AsString
                  := CDSet3.FieldByName('A_ASSET_CLS').AsString;
               CDS_W_1.FieldByName('MTR_CD').AsString
                  := CDSet3.FieldByName('A_MTR_CD').AsString;
               CDS_W_1.FieldByName('MTR_SUBCD').AsString
                  := CDSet3.FieldByName('A_MTR_SUBCD').AsString;
               CDS_W_1.FieldByName('MTR_NM_KOR').AsString
                  := CDSet3.FieldByName('B_MTR_NM_KOR').AsString;

               CDS_W_1.Post;
            end;
      end                                         // with end
   else

      //------------------- 그룹별 비율 입찰 시작--------------------------//
      if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '2' then
      begin
         CDS_W_2.Active := False;
         with CDS_W_2.Parameters do
            begin
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
               ParamByName('I_BID_CLS_CD').Value := '2';
               ParamByName('I_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
               // SUB QUERY
               ParamByName('I1_BID_CLS').Value := stxType.Caption;
               ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I1_YR').Value := sedYear.Text;
               ParamByName('I1_SEQ').Value := edtNum.Text;
               ParamByName('I1_BID_SEQ').Value := edtNum_Bidseq.Text;
               ParamByName('I1_BID_CLS_CD').Value := '2';
               ParamByName('I1_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
            end;                                  // with EP_WIN end
         CDS_W_2.Active := True;

         if CDS_W_2.RecordCount > 0 then
            begin
               // StringGrid1의 그룹을 찾는다.
               for i := 1 to StringGrid1.RowCount - 1 do
                  begin
                     if StringGrid1.Cells[1, i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                        Break;
                  end;

               CDS_W_2.Edit;

               CDS_W_2.FieldByName('EXP_NM').AsString
                  := StringGrid1.Cells[2, i];
               CDS_W_2.Post;
            end;
      end                                         // 그룹별 비율 입찰 end
   else
      //---------------------- 품목별 비율입찰 시작 --------------------------//
      if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '3' then
      begin
         CDS_W_3.Active := False;
         with CDS_W_3.Parameters do
            begin
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_CLS_CD').Value := '3';
               ParamByName('I_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
               // SUB QUERY
               ParamByName('I1_BID_CLS').Value := stxType.Caption;
               ParamByName('I1_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I1_YR').Value := sedYear.Text;
               ParamByName('I1_SEQ').Value := edtNum.Text;
               ParamByName('I1_BID_CLS_CD').Value := '3';
               ParamByName('I1_LINE_NO').Value := CDSet3.FieldByName('A_LINE_NO').AsString;
            end;                                  // with EP_W_3 end
         CDS_W_3.Active := True;

         if CDS_W_3.RecordCount <> 0 then
            begin
               CDS_W_3.Edit;

               CDS_W_3.FieldByName('ASSET_CLS').AsString
                  := CDSet3.FieldByName('A_ASSET_CLS').AsString;
               CDS_W_3.FieldByName('MTR_CD').AsString
                  := CDSet3.FieldByName('A_MTR_CD').AsString;
               CDS_W_3.FieldByName('MTR_SUBCD').AsString
                  := CDSet3.FieldByName('A_MTR_SUBCD').AsString;
               CDS_W_3.FieldByName('MTR_NM_KOR').AsString
                  := CDSet3.FieldByName('B_MTR_NM_KOR').AsString;

               CDS_W_3.Post;
            end;
      end                                         // 품목별 단가 입찰 end
   else
      //------------------- 그룹별 단가 입찰 시작--------------------------//
      if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '4' then
      begin
         {
                  CDS_W_4.Active := False;
                  with CDS_W_4.Parameters do begin
                     ParamByName('I_BID_CLS').Value     := stxType.Caption;
                     ParamByName('I_DEPT_CD').Value     := stxDept.Caption;
                     ParamByName('I_YR').Value          := sedYear.Text;
                     ParamByName('I_SEQ').Value         := edtNum.Text;
                     ParamByName('I_BID_SEQ').Value     := edtNum_Bidseq.Text;
                     ParamByName('I_BID_CLS_CD').Value  := '4';
                     ParamByName('I_BID_GRP_CD').Value  := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                     // SUB QUERY
                     ParamByName('I1_BID_CLS').Value    := stxType.Caption;
                     ParamByName('I1_DEPT_CD').Value    := stxDept.Caption;
                     ParamByName('I1_YR').Value         := sedYear.Text;
                     ParamByName('I1_SEQ').Value        := edtNum.Text;
                     ParamByName('I1_BID_SEQ').Value    := edtNum_Bidseq.Text;
                     ParamByName('I1_BID_CLS_CD').Value := '4';
                     ParamByName('I1_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                  end; // with EP_WIN end
                  CDS_W_4.Active := True;

                  if CDS_W_4.RecordCount > 0 then
                     begin
                        // StringGrid2의 그룹을 찾는다.
                        for i := 1 to StringGrid2.RowCount -1 do
                        begin
                           if StringGrid2.Cells[1,i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                              Break;
                        end;

                        CDS_W_4.Edit;

                        CDS_W_4.FieldByName('EXP_NM').AsString
                              := StringGrid2.Cells[2,i];
                        CDS_W_4.Post;
                     end;
                     }
      end                                         // 그룹별 비율 입찰 end
   else
      //------------------- 그룹별 단가 입찰 시작--------------------------//
      if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '5' then
      begin
         {
            CDS_W_5.Active := False;
            with CDS_W_5.Parameters do begin
               ParamByName('I_BID_CLS').Value     := stxType.Caption;
               ParamByName('I_DEPT_CD').Value     := stxDept.Caption;
               ParamByName('I_YR').Value          := sedYear.Text;
               ParamByName('I_SEQ').Value         := edtNum.Text;
               ParamByName('I_BID_SEQ').Value     := edtNum_Bidseq.Text;
               ParamByName('I_BID_CLS_CD').Value  := '5';
               ParamByName('I_BID_GRP_CD').Value  := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
               // SUB QUERY
               ParamByName('I1_BID_CLS').Value    := stxType.Caption;
               ParamByName('I1_DEPT_CD').Value    := stxDept.Caption;
               ParamByName('I1_YR').Value         := sedYear.Text;
               ParamByName('I1_SEQ').Value        := edtNum.Text;
               ParamByName('I1_BID_SEQ').Value    := edtNum_Bidseq.Text;
               ParamByName('I1_BID_CLS_CD').Value := '5';
               ParamByName('I1_BID_GRP_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
            end; // with EP_WIN end
            CDS_W_5.Active := True;

            if CDS_W_5.RecordCount > 0 then
               begin
                  // StringGrid3의 그룹을 찾는다.
                  for i := 1 to StringGrid3.RowCount -1 do
                  begin
                     if StringGrid3.Cells[1,i] = CDSet3.FieldByName('A_BID_GRP_CD').AsString then
                        Break;
                  end;

                  CDS_W_5.Edit;

                  CDS_W_5.FieldByName('EXP_NM').AsString
                        := StringGrid3.Cells[2,i];
                  CDS_W_5.Post;
               end;
               }
      end;                                        // 그룹별 비율 입찰 end
end;

procedure TGE3108S0.spb2Click(Sender: TObject);
begin
   {   CDSet3.Edit;
      // 품목별 비율
      if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '1' then
         begin
            CDSet3.FieldByName('A_WIN_VEN_CD').Value
                          := CDS_W_1.FieldByName('A_APP_VEN_NO').AsString;
            CDSet3.FieldByName('WIN_VEN_NM').Value
                          := CDS_W_1.FieldByName('B_VENDOR_NM').AsString;

            if CDSet3.FieldByName('A_MAKER_CD_1').AsString
               = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                 CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 1
            else
            if CDSet3.FieldByName('A_MAKER_CD_2').AsString
               = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                 CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 2
            else
            if CDSet3.FieldByName('A_MAKER_CD_3').AsString
               = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                 CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 3
            else
            if CDSet3.FieldByName('A_MAKER_CD_4').AsString
               = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                 CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 4
            else
            if CDSet3.FieldByName('A_MAKER_CD_5').AsString
               = CDS_W_1.FieldByName('A_MAKER_CD').AsString then
                 CDSet3.FieldByName('A_CHO_MAKER_NO').Value := 5;

            CDSet3.FieldByName('C_MAKER_CD').Value
                          := CDS_W_1.FieldByName('A_MAKER_CD').AsString;
            CDSet3.FieldByName('C_INS_MO').Value
                          := CDS_W_1.FieldByName('A_INS_MONY').AsFloat;

            dbgd31.Visible := False;   // 품목별 비율 동가 처리
         end
      else
      // 품목별 단가
      if CDSet3.FieldByName('A_BID_CLS_CD').AsString = '3' then
         begin
            CDSet3.FieldByName('A_WIN_VEN_CD').Value
                          := CDS_W_3.FieldByName('A_APP_VEN_NO').AsString;
            CDSet3.FieldByName('WIN_VEN_NM').Value
                          := CDS_W_3.FieldByName('B_VENDOR_NM').AsString;

            dbgd21.Visible := False;   // 품목별 단가 동가 처리
         end;

      CDSet3.Post;
      }
end;

procedure TGE3108S0.bbtCont_winClick(Sender: TObject);
begin
   // 계약내역으로 이동.(입찰) 낙찰의 입찰계약인지
   // 낙찰된 품목을 보여 주고 계약처와 일치해서 보여준다.(계약처 유)
   if (GE3109S0 = nil) then
      Application.CreateForm(TGE3109S0, GE3109S0)
   else
      BringWindowToTop(GE3109S0.Handle);

   GE3109S0.chkBx1.State := cbUnchecked;
   GE3109S0.gbx0.Enabled := False;

   GE3109S0.rg1.ItemIndex := 1;                   // 수의 입찰
   GE3109S0.rg1.Enabled := False;

   GE3109S0.gbx1.Visible := False;                // 품의번호
   GE3109S0.bbtSearch1.Visible := False;          //     버튼

   GE3109S0.gbx2.Visible := True;                 // 입찰번호
   GE3109S0.bbtSearch.Visible := True;            //     버튼

   // 입찰내용 set
   GE3109S0.stxType.Caption := stxType.Caption;
   GE3109S0.stxDept.Caption := stxDept.Caption;
   GE3109S0.sedYear.Value := sedYear.Value;
   GE3109S0.edtNum.Text := edtNum.Text;

   // 낙찰 시 우선 선택 되어있는 업체 코드와 명을 3109에 set
   GE3109S0.edVendor_cd.Text := CDSet3.FieldByName('A_WIN_VEN_CD').AsString;
   GE3109S0.edVendor_nm.Text := CDSet3.FieldByName('WIN_VEN_NM').AsString;

   ShowMessage('계약처코드와 명 및 계약구분이 맞는지 확인 후 입찰 조회 버튼을 Click 하세요!!');
   // 계약에서는 선택이 입찰이고 유찰 >> 수의계약이 CHECK가 안된다.
   // 이 상태를 가지고 Filter를 걸어준다.
   // 낙찰 상태가 'Y'이면서 계약번호가 없는 내용에 한해서 계약한다.

   Close;
end;

procedure TGE3108S0.bbtCont_lossClick(Sender: TObject);
begin
   // 계약내역으로 이동.(수의) 유찰의 수의계약인지(field 입찰의 수의여부 점검)
   // 유찰된 내용을 보여주고 선택해서 수의계약 할수 있게 한다.(계약처 무)
   if (GE3109S0 = nil) then
      Application.CreateForm(TGE3109S0, GE3109S0)
   else
      BringWindowToTop(GE3109S0.Handle);

   GE3109S0.rg1.ItemIndex := 1;                   // 수의 입찰
   GE3109S0.rg1.Enabled := False;

   GE3109S0.chkBx1.State := cbchecked;            // 유찰 후 수의계약
   GE3109S0.gbx0.Enabled := False;

   GE3109S0.gbx2.Visible := True;

   GE3109S0.gbx1.Visible := False;                // 품의번호
   GE3109S0.bbtSearch1.Visible := False;          //     버튼

   GE3109S0.gbx2.Visible := True;                 // 입찰번호
   GE3109S0.bbtSearch.Visible := True;            //     버튼

   // 입찰내용 set
   GE3109S0.stxType.Caption := stxType.Caption;
   GE3109S0.stxDept.Caption := stxDept.Caption;
   GE3109S0.sedYear.Value := sedYear.Value;
   GE3109S0.edtNum.Text := edtNum.Text;

   ShowMessage('계약처코드와 명 및 계약구분이 맞는지 확인 후 입찰 조회 버튼을 Click 하세요!!');
   // 낙찰 상태가 ''인 내용 만 점검한다.(계약에서 선택하여 수의계약 한다.)
end;

procedure TGE3108S0.sTitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDSet3.IndexFieldNames := Column.FieldName;
end;

procedure TGE3108S0.sKeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   if Key = vk_Return then
      begin
         key := 0;
         //         PostMessage(dbgd2.Handle, WM_KEYDOWN, VK_Tab,0);
      end;
end;

procedure TGE3108S0.sEditButtonClick(Sender: TObject);
begin
   if CDSet3.Active then
      begin
         with CDSet3 do
            begin
               if FieldByName('A_END_YN').Value = '' then
                  begin
                     Edit;
                     FieldByName('A_END_YN').Value := 'Y';
                     Post;
                  end
               else
                  if (FieldByName('A_END_YN').Value = 'Y') or
                  (FieldByName('A_END_YN').Value = 'y') then
                  begin
                     Edit;
                     FieldByName('A_END_YN').Value := '';
                     Post;
                  end;
            end;                                  // with end
      end;
end;

procedure TGE3108S0.bbtReCnsltClick(Sender: TObject);
begin
   //  유찰 후 수의계약도 안되는 경우 품의로 되돌리는 경우이다.
   //
end;

procedure TGE3108S0.N2Click(Sender: TObject);
begin
   //(2) PC에 설치된 기본 웝브라우저로 www3.shinbiro.com/~cozykyd/index.htm
   //   사이트를 엽니다.
   ShellExecute(Handle, 'open',
      'www.koexbank.co.kr/change/indexko.html', nil, nil, SW_SHOWNORMAL);

end;

procedure TGE3108S0.PageControl1Change(Sender: TObject);
begin
   // 자료를 입찰방법에
   case PageControl1.ActivePage.PageIndex of
      0:
         begin                                    // 품목별 단가 입찰( 20배수 금액은 단가* 수량)
            Tab1_open;

            if spb1.Visible = True then
               begin
                  spb5.Visible := False;
                  spb2.Visible := True;
               end;
         end;
      1:
         begin                                    // 품목별 비율 입찰
            Tab2_open;

            if spb1.Visible = True then
               begin
                  spb5.Visible := False;
                  spb2.Visible := True;
               end;
         end;
      2:
         begin                                    // 그룹별 비율 입찰
            if sfTime3 = 'N' then
               Tab3_open;
            StringGrid1Click(Sender);

            if spb1.Visible = True then
               begin
                  spb5.Visible := True;
                  spb2.Visible := False;
               end;
         end;
      3:
         begin                                    // 그룹별 단가 총액입찰 ( 20 배수 금액은 응찰가 / 예정단가 * 총액)
            if sfTime4 = 'N' then
               Tab4_open;
            StringGrid2Click(Sender);

            if spb1.Visible = True then
               begin
                  spb5.Visible := True;
                  spb2.Visible := False;
               end;
         end;
      4:
         begin                                    // 금액 총액 입찰
            if sfTime5 = 'N' then
               Tab5_open;
            StringGrid3Click(Sender);

            if spb1.Visible = True then
               begin
                  spb5.Visible := True;
                  spb2.Visible := False;
               end;
         end;
      5:
         begin                                    // 입찰내용 (전체)
            Tab6_open;

            spb2.Visible := False;
            spb5.Visible := False;
         end;
   end;
end;

procedure TGE3108S0.Tab1_open;                    // 품목별 단가 입찰
var
   i: Integer;
begin
   dbgd21.Visible := False;                       // 품목별 단가 동가 처리
   dbgd31.Visible := False;                       // 품목별 비율 동가 처리

   with CDSet3 do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''3''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;

      end;                                        // with CDS_T do
end;

procedure TGE3108S0.Tab2_open;                    // 품목별 비율 입찰
var
   i: Integer;
begin
   dbgd21.Visible := False;                       // 품목별 단가 동가 처리
   dbgd31.Visible := False;                       // 품목별 비율 동가 처리

   with CDSet3 do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''1''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;
      end;
end;
//------------------------- 그룹별 비율 입찰 -------------------------//

procedure TGE3108S0.Tab3_open;
var
   nGrpcd, oGrpcd: string;
   i, j: Integer;
begin
   with CDSet3 do
      begin
         wBidclscd := '2';                        // 그룹별 비율
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''2''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;

         i := 0;
         j := 0;
         First;
         StringGrid1.RowCount := 2;

         nGrpcd := 'a';
         oGrpcd := 'a';
         while not EOF do
            begin
               if FieldByName('A_BID_GRP_CD').AsString <> nGrpcd then
                  begin
                     if nGrpcd <> oGrpcd then
                        begin
                           oGrpcd := nGrpcd;
                           StringGrid1.Cells[2, i] := StringGrid1.Cells[2, i]
                              + '  외 ' + IntToStr(j - 1)
                              + ' 건';
                           j := 0;
                        end;

                     // 그룹이 틀릴 때 set
                     i := i + 1;
                     if StringGrid1.cells[i, 1] <> '' then
                        StringGrid1.RowCount := StringGrid1.RowCount + 1;

                     nGrpcd := FieldByName('A_BID_GRP_CD').AsString;

                     StringGrid1.Cells[1, i] := FieldByName('A_BID_GRP_CD').AsString;
                     StringGrid1.Cells[2, i] := FieldByName('B_MTR_NM_KOR').AsString;

                     case FieldByName('A_CHO_MAKER_NO').AsInteger of
                        1:
                           begin
                              StringGrid1.Cells[3, i] := FieldByName('A_MAKER_CD_1').AsString;
                              StringGrid1.Cells[4, i] := FieldByName('A_INS_M1').AsString;
                              StringGrid1.Cells[5, i] := ''; // 제조회사 명
                           end;
                        2:
                           begin
                              StringGrid1.Cells[3, i] := FieldByName('A_MAKER_CD_2').AsString;
                              StringGrid1.Cells[4, i] := FieldByName('A_INS_M2').AsString;
                              StringGrid1.Cells[5, i] := ''; // 제조회사 명
                           end;
                        3:
                           begin
                              StringGrid1.Cells[3, i] := FieldByName('A_MAKER_CD_3').AsString;
                              StringGrid1.Cells[4, i] := FieldByName('A_INS_M3').AsString;
                              StringGrid1.Cells[5, i] := ''; // 제조회사 명
                           end;
                        4:
                           begin
                              StringGrid1.Cells[3, i] := FieldByName('A_MAKER_CD_4').AsString;
                              StringGrid1.Cells[4, i] := FieldByName('A_INS_M4').AsString;
                              StringGrid1.Cells[5, i] := ''; // 제조회사 명
                           end;
                        5:
                           begin
                              StringGrid1.Cells[3, i] := FieldByName('A_MAKER_CD_5').AsString;
                              StringGrid1.Cells[4, i] := FieldByName('A_INS_M5').AsString;
                              StringGrid1.Cells[5, i] := ''; // 제조회사 명
                           end;
                     end;                         // CASE END

                     StringGrid1.Cells[6, i] := format('%7.2n', [FieldByName('A_SER_RAT').AsFloat]);

                     // 입찰에는 그룹별 응찰가, 응찰비율이 없으므로 별도 Query
                     CDS_T2.Active := False;
                     with CDS_T2.SQL do
                        begin
                           Clear;
                           ADD('select APP_VEN_NO                             A_APP_VEN_NO,    ');
                           ADD('       BID_CLS                                A_BID_CLS,       ');
                           ADD('       DEPT_CD				       A_DEPT_CD,       ');
                           ADD('       YR				       A_YR,            ');
                           ADD('       SEQ				       A_SEQ,           ');
                           ADD('       APP_MONY	  		       A_APP_MONY,      ');
                           ADD('       APP_RAT                                A_APP_RAT,       ');
                           ADD('       WIN_CLS_CD			       A_WIN_CLS_CD,    ');
                           ADD('       MAKER_CD                               A_MAKER_CD,      ');
                           ADD('       INS_MONY                               A_INS_MONY       ');
                           ADD('from   GEAPPCDT                                                         ');
                           ADD('Where  APP_VEN_NO   = :I_APP_VEN_NO                               ');
                           ADD('and    BID_CLS      = :I_BID_CLS                                  ');
                           ADD('and    DEPT_CD      = :I_DEPT_CD                                  ');
                           ADD('and    YR           = :I_YR                                       ');
                           ADD('and    SEQ          = convert(integer, :I_SEQ)                                       ');
                           ADD('and    BID_SEQ      = convert(integer, :I_BID_SEQ)                                   ');
                           ADD('and    BID_CLS_CD   = :I_BID_CLS_CD                               ');
                           ADD('and    BID_GRP_CD   = :I_BID_Gl_CD                                ');
                        end;
                     with CDS_T2.Parameters do
                        begin
                           ParamByName('I_APP_VEN_NO').Value := FieldByName('A_WIN_VEN_CD').AsString;
                           ParamByName('I_BID_CLS').Value := FieldByName('A_BID_CLS').AsString;
                           ParamByName('I_DEPT_CD').Value := FieldByName('A_DEPT_CD').AsString;
                           ParamByName('I_YR').Value := FieldByName('A_YR').AsString;
                           ParamByName('I_SEQ').Value := FieldByName('A_SEQ').AsString;
                           ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Value;
                           ParamByName('I_BID_CLS_CD').Value := FieldByName('A_BID_CLS_CD').AsString;
                           ParamByName('I_BID_GL_CD').Value := FieldByName('A_BID_GRP_CD').AsString;
                        end;                      // with end
                     CDS_T2.Active := True;
                     StringGrid1.Cells[7, i] := format('%7.2n', [(CDS_T2.FieldByName('A_APP_RAT').AsFloat)]);
                     CDS_T2.Active := False;

                     StringGrid1.Cells[8, i] := FieldByName('WIN_CNT').AsString;
                     StringGrid1.Cells[9, i] := FieldByName('A_WIN_VEN_CD').AsString;
                     StringGrid1.Cells[10, i] := FieldByName('WIN_VEN_NM').AsString;
                     StringGrid1.Cells[11, i] := FieldByName('A_END_YN').AsString;
                     StringGrid1.Cells[12, i] := FieldByName('A_CONT_NO').AsString;
                  end;

               Next;
               inc(j);
            end;                                  // while not EOF do
         if i <> 0 then                           // 마지막 점검.
            StringGrid1.Cells[2, i] := StringGrid1.Cells[2, i]
               + '  외 ' + IntToStr(j - 1) + ' 건';
      end;                                        // with CDSet3 do
end;

procedure TGE3108S0.StringGrid1Click(Sender: TObject);
var
   nGrpcd, oGrpcd: string;
   i, j: Integer;
begin
   // 그룹별 입찰 시 하단의 내용을 변경하는 작업.
   with CDSet3 do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''2'' ';
         Filter := Filter + 'And A_BID_GRP_CD = '''
            + StringGrid1.Cells[1, StringGrid1.Row] + ''' ';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;

         //      IndexFieldNames := 'A_SEQ_NO';
      end;                                        // with CDSet3 do

end;
//-------------------------  그룹별 단가 입찰 ------------------------//

procedure TGE3108S0.Tab4_open;
var
   nGrpcd, oGrpcd: string;
   i, j: Integer;

begin
   with CDSet3 do
      begin
         wBidclscd := '4';                        // 그룹별 단가
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''4''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;

         i := 0;
         j := 0;
         First;
         StringGrid2.RowCount := 2;
         nGrpcd := 'a';
         oGrpcd := 'a';
         sGrpMony := 0;
         while not EOF do
            begin
               if FieldByName('A_BID_GRP_CD').AsString <> nGrpcd then
                  begin
                     if nGrpcd <> oGrpcd then
                        begin
                           oGrpcd := nGrpcd;
                           StringGrid2.Cells[2, i] := StringGrid2.Cells[2, i]
                              + '  외 ' + IntToStr(j - 1)
                              + ' 건';
                           StringGrid2.Cells[6, i] := format('%7.0n', [sGrpMony]);
                           j := 0;
                        end;

                     // 그룹이 틀릴 때 set
                     inc(i);
                     if StringGrid2.cells[i, 1] <> '' then
                        StringGrid2.RowCount := StringGrid2.RowCount + 1;

                     sGrpMony := 0;

                     nGrpcd := FieldByName('A_BID_GRP_CD').AsString;

                     StringGrid2.Cells[1, i] := FieldByName('A_BID_GRP_CD').AsString;
                     StringGrid2.Cells[2, i] := FieldByName('B_MTR_NM_KOR').AsString;
                     // 그룹단가 입찰이므로 단가 + 단가를 누적 함.
                     sGrpMony := sGrpMony
                        + FieldByName('A_SER_PRC').AsFloat;

                     StringGrid2.Cells[6, i] := FieldByName('A_SER_PRC').AsString;

                     // 입찰에는 그룹별 응찰가, 응찰비율이 없으므로 별도 Query
                     CDS_T2.Active := False;
                     with CDS_T2.SQL do
                        begin
                           Clear;
                           ADD('select APP_VEN_NO                             A_APP_VEN_NO,    ');
                           ADD('       BID_CLS                                A_BID_CLS,       ');
                           ADD('       DEPT_CD				       A_DEPT_CD,       ');
                           ADD('       YR				       A_YR,            ');
                           ADD('       SEQ				       A_SEQ,           ');
                           ADD('       APP_MONY	  		       A_APP_MONY,      ');
                           ADD('       APP_RAT                                A_APP_RAT,       ');
                           ADD('       WIN_CLS_CD			       A_WIN_CLS_CD,    ');
                           ADD('       MAKER_CD                               A_MAKER_CD,      ');
                           ADD('       INS_MONY                               A_INS_MONY       ');
                           ADD('from   GEAPPCDT                                                         ');
                           ADD('Where  APP_VEN_NO   = :I_APP_VEN_NO                               ');
                           ADD('and    BID_CLS      = :I_BID_CLS                                  ');
                           ADD('and    DEPT_CD      = :I_DEPT_CD                                  ');
                           ADD('and    YR           = :I_YR                                       ');
                           ADD('and    SEQ          = convert(integer, :I_SEQ)                                       ');
                           ADD('and    BID_SEQ      = convert(integer, :I_BID_SEQ)                                   ');
                           ADD('and    BID_CLS_CD   = :I_BID_CLS_CD                               ');
                           ADD('and    BID_GRP_CD   = :I_BID_Gl_CD                                ');
                        end;
                     with CDS_T2.Parameters do
                        begin
                           ParamByName('I_APP_VEN_NO').Value := FieldByName('A_WIN_VEN_CD').AsString;
                           ParamByName('I_BID_CLS').Value := FieldByName('A_BID_CLS').AsString;
                           ParamByName('I_DEPT_CD').Value := FieldByName('A_DEPT_CD').AsString;
                           ParamByName('I_YR').Value := FieldByName('A_YR').AsString;
                           ParamByName('I_SEQ').Value := FieldByName('A_SEQ').AsString;
                           ParamByName('I_BID_SEQ').Value := Trim(edtNum_Bidseq.Text);
                           ParamByName('I_BID_CLS_CD').Value := FieldByName('A_BID_CLS_CD').AsString;
                           ParamByName('I_BID_GL_CD').Value := FieldByName('A_BID_GRP_CD').AsString;
                        end;                      // with end
                     CDS_T2.Active := True;
                     StringGrid2.Cells[7, i] := format('%7.0n', [(CDS_T2.FieldByName('A_APP_MONY').AsFloat)]);
                     CDS_T2.Active := False;

                     StringGrid2.Cells[8, i] := FieldByName('WIN_CNT').AsString;
                     StringGrid2.Cells[9, i] := FieldByName('A_WIN_VEN_CD').AsString;
                     StringGrid2.Cells[10, i] := FieldByName('WIN_VEN_NM').AsString;
                     StringGrid2.Cells[11, i] := FieldByName('A_END_YN').AsString;
                     StringGrid2.Cells[12, i] := FieldByName('A_CONT_NO').AsString;
                  end
               else
                  begin                           // 그룹이 같은 경우
                     sGrpMony := sGrpMony
                        + FieldByName('A_SER_PRC').AsFloat;
                  end;

               Next;
               inc(j);
            end;                                  // while not EOF do
         if i <> 0 then                           // 마지막 점검.
            StringGrid2.Cells[2, i] := StringGrid2.Cells[2, i]
               + '  외 ' + IntToStr(j - 1) + ' 건';
         StringGrid2.Cells[6, i] := format('%7.0n', [sGrpMony]);
      end;                                        // with CDSet3 do
end;

procedure TGE3108S0.StringGrid2Click(Sender: TObject);
begin
   with CDSet3 do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''4''';
         Filter := Filter + 'And A_BID_GRP_CD = '''
            + StringGrid2.Cells[1, StringGrid2.Row] + ''' ';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;

         //      IndexFieldNames := 'A_SEQ_NO';
      end;
end;
//------------------------- 금액 총액 입찰-----------------------------//

procedure TGE3108S0.Tab5_open;
var
   nGrpcd, oGrpcd: string;
   i, j: Integer;

begin
   wBidclscd := '5';
   with CDSet3 do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''5''';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;

         i := 0;
         j := 0;
         First;
         StringGrid3.RowCount := 2;
         nGrpcd := 'a';
         oGrpcd := 'a';
         while not EOF do
            begin
               if FieldByName('A_BID_GRP_CD').AsString <> nGrpcd then
                  begin
                     if nGrpcd <> oGrpcd then
                        begin
                           oGrpcd := nGrpcd;
                           StringGrid3.Cells[2, i] := StringGrid3.Cells[2, i]
                              + '  외 ' + IntToStr(j - 1)
                              + ' 건';
                           StringGrid3.Cells[6, i] := format('%7.0n', [sGrpMony]);

                           j := 0;
                        end;

                     // 그룹이 틀릴 때 set
                     inc(i);
                     if StringGrid3.cells[i, 1] <> '' then
                        StringGrid3.RowCount := StringGrid3.RowCount + 1;

                     sGrpMony := 0;

                     nGrpcd := FieldByName('A_BID_GRP_CD').AsString;

                     StringGrid3.Cells[1, i] := FieldByName('A_BID_GRP_CD').AsString;
                     StringGrid3.Cells[2, i] := FieldByName('B_MTR_NM_KOR').AsString;
                     // 금액 총액이므로 단가 * 수량 한 금액을 누적 함.
                     sGrpMony := sGrpMony
                        + (FieldByName('A_SER_PRC').AsFloat
                        * FieldByName('A_QTY').AsFloat);

                     // 입찰에는 그룹별 응찰가, 응찰비율이 없으므로 별도 Query
                     CDS_T2.Active := False;
                     with CDS_T2.SQL do
                        begin
                           Clear;
                           ADD('select APP_VEN_NO                             A_APP_VEN_NO,    ');
                           ADD('       BID_CLS                                A_BID_CLS,       ');
                           ADD('       DEPT_CD				       A_DEPT_CD,       ');
                           ADD('       YR				       A_YR,            ');
                           ADD('       SEQ				       A_SEQ,           ');
                           ADD('       APP_MONY	  		       A_APP_MONY,      ');
                           ADD('       APP_RAT                                A_APP_RAT,       ');
                           ADD('       WIN_CLS_CD			       A_WIN_CLS_CD,    ');
                           ADD('       MAKER_CD                               A_MAKER_CD,      ');
                           ADD('       INS_MONY                               A_INS_MONY       ');
                           ADD('from   GEAPPCDT                                                         ');
                           ADD('Where  APP_VEN_NO   = :I_APP_VEN_NO                               ');
                           ADD('and    BID_CLS      = :I_BID_CLS                                  ');
                           ADD('and    DEPT_CD      = :I_DEPT_CD                                  ');
                           ADD('and    YR           = :I_YR                                       ');
                           ADD('and    SEQ          = convert(integer, :I_SEQ)                                       ');
                           ADD('and    BID_SEQ      = convert(integer, :I_BID_SEQ)                                   ');
                           ADD('and    BID_CLS_CD   = :I_BID_CLS_CD                               ');
                           ADD('and    BID_GRP_CD   = :I_BID_Gl_CD                                ');
                        end;
                     with CDS_T2.Parameters do
                        begin
                           ParamByName('I_APP_VEN_NO').Value := FieldByName('A_WIN_VEN_CD').AsString;
                           ParamByName('I_BID_CLS').Value := FieldByName('A_BID_CLS').AsString;
                           ParamByName('I_DEPT_CD').Value := FieldByName('A_DEPT_CD').AsString;
                           ParamByName('I_YR').Value := FieldByName('A_YR').AsString;
                           ParamByName('I_SEQ').Value := FieldByName('A_SEQ').AsString;
                           ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Value;
                           ParamByName('I_BID_CLS_CD').Value := FieldByName('A_BID_CLS_CD').AsString;
                           ParamByName('I_BID_GL_CD').Value := FieldByName('A_BID_GRP_CD').AsString;
                        end;                      // with end
                     CDS_T2.Active := True;
                     StringGrid3.Cells[7, i] := format('%7.0n', [(CDS_T2.FieldByName('A_APP_MONY').AsFloat)]);
                     CDS_T2.Active := False;

                     StringGrid3.Cells[8, i] := FieldByName('WIN_CNT').AsString;
                     StringGrid3.Cells[9, i] := FieldByName('A_WIN_VEN_CD').AsString;
                     StringGrid3.Cells[10, i] := FieldByName('WIN_VEN_NM').AsString;
                     StringGrid3.Cells[11, i] := FieldByName('A_END_YN').AsString;
                     StringGrid3.Cells[12, i] := FieldByName('A_CONT_NO').AsString;
                  end
               else
                  begin                           // 그룹이 같은 경우
                     sGrpMony := sGrpMony
                        + (FieldByName('A_SER_PRC').AsFloat
                        * FieldByName('A_QTY').AsFloat);
                  end;

               Next;
               inc(j);
            end;                                  // while not EOF do

         if i <> 0 then                           // 마지막 점검.
            begin
               StringGrid3.Cells[2, i] := StringGrid3.Cells[2, i]
                  + '  외 ' + IntToStr(j - 1) + ' 건';
               StringGrid3.Cells[6, i] := format('%7.0n', [sGrpMony]);
            end;
      end;                                        // with CDSet3 do
end;
//--------------------------------------------------------------------//

procedure TGE3108S0.StringGrid3Click(Sender: TObject);
begin
   // 그룹별 입찰 시 하단의 내용을 변경하는 작업.
   with CDSet3 do
      begin
         Filtered := False;
         Filter := '';
         Filter := 'A_BID_CLS_CD = ''5''';
         Filter := Filter + 'And A_BID_GRP_CD = '''
            + StringGrid3.Cells[1, StringGrid3.Row] + ''' ';
         case rg1.ItemIndex of
            0: Filter := Filter + 'And A_END_YN = ''Y''';
            1: Filter := Filter + 'And A_END_YN = ''N''';
         end;
         Filtered := True;

         //      IndexFieldNames := 'A_SEQ_NO';
      end;
end;

procedure TGE3108S0.Tab6_open;                    // 입찰내용(전체)
begin
   dbgd21.Visible := False;                       // 품목별 단가 동가 처리
   dbgd31.Visible := False;                       // 품목별 비율 동가 처리

   with CDSet3 do
      begin
         Filtered := False;
         Filter := '';
         case rg1.ItemIndex of
            0: Filter := 'A_END_YN = ''Y''';
            1: Filter := 'A_END_YN = ''N''';
         end;
         Filtered := True;
      end;
end;

procedure TGE3108S0.StringGrid1DrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
var
   TW: integer;
begin
   with StringGrid1.Canvas do
      begin
         FillRect(Rect);

         TW := TextWidth(StringGrid1.Cells[ACol, ARow]);

         if ARow = 0 then
            TextOut((Rect.Left + Rect.Right - TW) div 2,
               Rect.Top + 2, StringGrid1.Cells[ACol, ARow])
         else
            case ACol of                          // 중앙
               1, 3, 8, 9, 11, 12:
                  begin
                     TextOut((Rect.Left + Rect.Right - TW) div 2,
                        Rect.Top + 2, StringGrid1.Cells[ACol, ARow]);
                  end;
               5, 6, 7:                           // 오른쪽(보험약가, 조사금액, 낙찰금액)
                  begin
                     TextOut(Rect.Right - TW - 2, Rect.Top + 2,
                        StringGrid1.Cells[ACol, ARow]);
                  end;
               2, 4, 10:                          // 왼쪽 (건명)
                  begin
                     TextOut(Rect.Left + 2, Rect.Top + 2, StringGrid1.Cells[ACol, ARow])
                  end;
            end;                                  // case end
      end;                                        // with StringGrid1.Canvas do
end;

procedure TGE3108S0.StringGrid2DrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
var
   TW: integer;

begin
   with StringGrid2.Canvas do
      begin
         FillRect(Rect);

         TW := TextWidth(StringGrid2.Cells[ACol, ARow]);

         if ARow = 0 then
            TextOut((Rect.Left + Rect.Right - TW) div 2,
               Rect.Top + 2, StringGrid2.Cells[ACol, ARow])
         else
            case ACol of                          // 중앙
               1, 3, 8, 9, 11, 12:
                  begin
                     TextOut((Rect.Left + Rect.Right - TW) div 2,
                        Rect.Top + 2, StringGrid2.Cells[ACol, ARow]);
                  end;
               5, 6, 7:                           // 오른쪽(보험약가, 조사금액, 낙찰금액)
                  begin
                     TextOut(Rect.Right - TW - 2, Rect.Top + 2,
                        StringGrid2.Cells[ACol, ARow]);
                  end;
               2, 4, 10:                          // 왼쪽 (건명)
                  begin
                     TextOut(Rect.Left + 2, Rect.Top + 2,
                        StringGrid2.Cells[ACol, ARow])
                  end;
            end;                                  // case end
      end;                                        // with StringGrid1.Canvas do

end;

procedure TGE3108S0.StringGrid3DrawCell(Sender: TObject; ACol,
   ARow: Integer; Rect: TRect; State: TGridDrawState);
var
   TW: integer;

begin
   with StringGrid3.Canvas do
      begin
         FillRect(Rect);

         TW := TextWidth(StringGrid3.Cells[ACol, ARow]);

         if ARow = 0 then
            TextOut((Rect.Left + Rect.Right - TW) div 2,
               Rect.Top + 2, StringGrid3.Cells[ACol, ARow])
         else
            case ACol of                          // 중앙
               1, 3, 8, 9, 11, 12:
                  begin
                     TextOut((Rect.Left + Rect.Right - TW) div 2,
                        Rect.Top + 2, StringGrid3.Cells[ACol, ARow]);
                  end;
               5, 6, 7:                           // 오른쪽(보험약가, 조사금액, 낙찰금액)
                  begin
                     TextOut(Rect.Right - TW - 2, Rect.Top + 2,
                        StringGrid3.Cells[ACol, ARow]);
                  end;
               2, 4, 10:                          // 왼쪽(건명)
                  begin
                     TextOut(Rect.Left + 2, Rect.Top + 2,
                        StringGrid3.Cells[ACol, ARow])
                  end;
            end;                                  // case end
      end;                                        // with StringGrid1.Canvas do
end;

procedure TGE3108S0.N1Click(Sender: TObject);
begin                                             // 응찰 업체별 조회
   if GE3401S0 = nil then
      Application.CreateForm(TGE3401S0, GE3401S0)
   else
      BringWindowToTop(GE3401S0.Handle);

   GE3401S0.PageControl1.ActivePage := GE3401S0.TabSheet1;
   // 입찰내용 set
   GE3401S0.stxType.Caption := stxType.Caption;
   GE3401S0.stxDept.Caption := stxDept.Caption;
   GE3401S0.sedYear.Value := sedYear.Value;
   GE3401S0.edtNum.Text := edtNum.Text;

end;

procedure TGE3108S0.N3Click(Sender: TObject);
begin                                             // 응찰 물품별 조회
   if GE3401S0 = nil then
      Application.CreateForm(TGE3401S0, GE3401S0)
   else
      BringWindowToTop(GE3401S0.Handle);

   GE3401S0.PageControl1.ActivePage := GE3401S0.TabSheet2;
   // 입찰내용 set
   GE3401S0.stxType.Caption := stxType.Caption;
   GE3401S0.stxDept.Caption := stxDept.Caption;
   GE3401S0.sedYear.Value := sedYear.Value;
   GE3401S0.edtNum.Text := edtNum.Text;

end;

procedure TGE3108S0.N4Click(Sender: TObject);
begin                                             // 종전가격자료조회
   if GE3405S0 = nil then
      Application.CreateForm(TGE3405S0, GE3405S0)
   else
      BringWindowToTop(GE3405S0.Handle);

   GE3405S0.PageControl1.ActivePage := GE3405S0.TabSheet4;
   GE3405S0.edAsset.Text := CDSet3.FieldByName('A_ASSET_CLS').AsString;
   GE3405S0.edMtr.Text := CDSet3.FieldByName('A_MTR_CD').AsString;
   GE3405S0.edMtrS.Text := CDSet3.FieldByName('A_MTR_SUBCD').AsString;

   GE3405S0.bbtFind4Click(Sender);
end;

procedure TGE3108S0.N5Click(Sender: TObject);
begin                                             // 낙찰 업체별 조회
   if GE3403S0 = nil then
      Application.CreateForm(TGE3403S0, GE3403S0)
   else
      BringWindowToTop(GE3403S0.Handle);

   GE3403S0.PageControl1.ActivePage := GE3403S0.TabSheet1;
   // 입찰내용 set
   GE3403S0.stxType.Caption := stxType.Caption;
   GE3403S0.stxDept.Caption := stxDept.Caption;
   GE3403S0.sedYear.Value := sedYear.Value;
   GE3403S0.edtNum.Text := edtNum.Text;

end;

procedure TGE3108S0.N6Click(Sender: TObject);
begin                                             // 낙찰 물품별 조회
   if GE3403S0 = nil then
      Application.CreateForm(TGE3403S0, GE3403S0)
   else
      BringWindowToTop(GE3403S0.Handle);

   GE3403S0.PageControl1.ActivePage := GE3403S0.TabSheet2;
   // 입찰내용 set
   GE3403S0.stxType.Caption := stxType.Caption;
   GE3403S0.stxDept.Caption := stxDept.Caption;
   GE3403S0.sedYear.Value := sedYear.Value;
   GE3403S0.edtNum.Text := edtNum.Text;

end;

procedure TGE3108S0.spb3Click(Sender: TObject);
begin
   gbx1.Visible := True;
   dbgd8.Visible := True;
   spb4.Visible := True;
end;

procedure TGE3108S0.spb4Click(Sender: TObject);
begin
   gbx1.Visible := False;
   dbgd8.Visible := True;
   CDS_T1.Active := False;
   spb4.Visible := False;
end;

procedure TGE3108S0.dsr3DataChange(Sender: TObject; Field: TField);
begin
   {
      if gbx1.Visible = True then
         begin
            CDS_T1.Active := False;
            // sql 틀림 이거 아님
            with CDS_T1.SQL do begin
              Clear;
               ADD('select APP_VEN_NO           A_APP_VEN_NO,           ');
               ADD('       BID_CLS              A_BID_CLS,              ');
               ADD('       DEPT_CD				  		 A_DEPT_CD,              ');
               ADD('       YR				       		 A_YR,                   ');
               ADD('       SEQ				       		 A_SEQ,                  ');
               ADD('       APP_MONY	  		     A_APP_MONY,             ');
               ADD('       APP_RAT              A_APP_RAT,              ');
               ADD('       WIN_CLS_CD			     A_WIN_CLS_CD,           ');
               ADD('       MAKER_CD             A_MAKER_CD,             ');
               ADD('       INS_MONY             A_INS_MONY              ');
               ADD('from   GEAPPCDT                                     ');
               ADD('Where                                               ');
   //            ADD('       APP_VEN_NO   = :I_APP_VEN_NO                     ');
               ADD('    BID_CLS      = :I_BID_CLS                       ');
               ADD('and    DEPT_CD      = :I_DEPT_CD                    ');
               ADD('and    YR           = :I_YR                         ');
               ADD('and    SEQ          = convert(integer, :I_SEQ)      ');
               ADD('and    BID_SEQ      = convert(integer, :I_BID_SEQ)  ');
               ADD('and    BID_CLS_CD   = :I_BID_CLS_CD                 ');
               ADD('and    BID_GRP_CD   = :I_BID_Gl_CD                  ');
               CDS_T1.Parameters.ParamByName('I_BID_CLS').Value    := CDSet3.FieldByName('A_BID_CLS').AsString;
               CDS_T1.Parameters.ParamByName('I_DEPT_CD').Value    := CDSet3.FieldByName('A_DEPT_CD').AsString;
               CDS_T1.Parameters.ParamByName('I_YR').Value         := CDSet3.FieldByName('A_YR').AsString;
               CDS_T1.Parameters.ParamByName('I_SEQ').Value        := CDSet3.FieldByName('A_SEQ').AsString;
               CDS_T1.Parameters.ParamByName('I_BID_SEQ').Value    := edtNum_Bidseq.Value;
               CDS_T1.Parameters.ParamByName('I_BID_CLS_CD').Value := CDSet3.FieldByName('A_BID_CLS_CD').AsString;
               if (CDSet3.FieldByName('A_BID_CLS_CD').AsString = '1') or
                  (CDSet3.FieldByName('A_BID_CLS_CD').AsString = '3') then
                   begin
                      CDS_T1.Parameters.ParamByName('I_BID_GL_CD').Value := CDSet3.FieldByName('A_LINE_NO').AsString
                   end
               else
                   begin
                      CDS_T1.Parameters.ParamByName('I_BID_GL_CD').Value := CDSet3.FieldByName('A_BID_GRP_CD').AsString;
                   end;
            end; // with end
            CDS_T1.Active := True;
         end;
    }
end;

procedure TGE3108S0.StringGrid1SelectCell(Sender: TObject; ACol,
   ARow: Integer; var CanSelect: Boolean);
begin                                             // 그룹별 비율
   {  if (ACol <> 11) then
         begin
            CanSelect := False;
            StringGrid1.col := 11;
         end;}
end;

procedure TGE3108S0.StringGrid2SelectCell(Sender: TObject; ACol,
   ARow: Integer; var CanSelect: Boolean);
begin                                             // 그룹별 단가
   {  if (ACol <> 11) then
         begin
            CanSelect := False;
            StringGrid2.col := 11;
         end;}
end;

procedure TGE3108S0.StringGrid3SelectCell(Sender: TObject; ACol,
   ARow: Integer; var CanSelect: Boolean);
begin                                             // 금액 총액
   {  if (ACol <> 11) then
         begin
            CanSelect := False;
            StringGrid3.col := 11;
         end;}
end;

procedure TGE3108S0.spb5Click(Sender: TObject);
var
   i: Integer;
begin                                             // 그룹 동가 선택 시
   {
      if PageControl1.ActivePage = TabSheet3 then // 그룹별 비율 시
         begin
            with CDSet3 do
            begin
               // StringGrid2의 그룹을 찾는다.
               for i := 1 to StringGrid1.RowCount -1 do
               begin
               // 천경아 처음에 1건을 찾고 2번째를 찾았는데 filter가 걸려서
               // 처음으로 i가 set되므로 못 찾음.(그러므로 filter를 지운다
   //                showmessage(IntToStr(i)+#13+#13+
   //                            'StringGrid1.Cells[1,i]               : ' +StringGrid1.Cells[1,i] + #13+ #13+
   //                            'FieldByName(''''A_BID_GRP_CD'''').AsString : ' +FieldByName('A_BID_GRP_CD').AsString );

                  if StringGrid1.Cells[1,i] = FieldByName('A_BID_GRP_CD').AsString then
                     Break;
               end;

               StringGrid1.Cells[7,i]
                   := format('%7.2n', [CDS_W_2.FieldByName('A_APP_RAT').AsFloat]);
               StringGrid1.Cells[9,i]
                   := CDS_W_2.FieldByName('A_APP_VEN_NO').AsString;
               StringGrid1.Cells[10,i]
                   := Trim(CDS_W_2.FieldByName('B_VENDOR_NM').AsString);
               StringGrid1.Cells[11,i]
                   := 'Y';
               StringGrid1.Cells[4,i]    // 제조회사 명
                   := Trim(CDS_W_2.FieldByName('C_MAKER_NM').AsString);
               StringGrid1.Cells[3,i]    // 제조회사
                   := CDS_W_2.FieldByName('A_MAKER_CD').AsString;
               StringGrid1.Cells[5,i]    // 보험약가
                   := format('%7.0n', [CDS_W_2.FieldByName('A_INS_MONY').AsFloat]);

               First;
               while not EOF do
               begin
                  Edit;

                  FieldByName('A_WIN_VEN_CD').Value
                                := CDS_W_2.FieldByName('A_APP_VEN_NO').AsString;
                  FieldByName('WIN_VEN_NM').Value
                                := CDS_W_2.FieldByName('B_VENDOR_NM').AsString;

                  if FieldByName('A_MAKER_CD_1').AsString
                     = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                       FieldByName('A_CHO_MAKER_NO').Value := 1
                  else
                  if FieldByName('A_MAKER_CD_2').AsString
                     = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                       FieldByName('A_CHO_MAKER_NO').Value := 2
                  else
                  if FieldByName('A_MAKER_CD_3').AsString
                     = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                       FieldByName('A_CHO_MAKER_NO').Value := 3
                  else
                  if FieldByName('A_MAKER_CD_4').AsString
                     = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                       FieldByName('A_CHO_MAKER_NO').Value := 4
                  else
                  if FieldByName('A_MAKER_CD_5').AsString
                     = CDS_W_2.FieldByName('A_MAKER_CD').AsString then
                       FieldByName('A_CHO_MAKER_NO').Value := 5;

                  FieldByName('C_MAKER_CD').Value
                                := CDS_W_2.FieldByName('A_MAKER_CD').AsString;
                  FieldByName('C_INS_MO').Value
                                := CDS_W_2.FieldByName('A_INS_MONY').AsFloat;
                  FieldByName('A_WIN_RAT').Value
                      := CDS_w_2.FieldByName('A_APP_RAT').AsFloat;
                  // 낙찰 차액은 낙찰가 - 예정가
                  FieldByName('WIN_MIN_MONY').Value
                      := CDS_w_2.FieldByName('A_APP_RAT').AsFloat
                       - FieldByName('A_SER_RAT').AsFloat;
                  FieldByName('A_WIN_MONY').Value
                      := (CDS_w_2.FieldByName('A_INS_MONY').AsFloat
                       * CDS_w_2.FieldByName('A_APP_RAT').AsFloat)
                       / 100;
                  FieldByName('A_END_YN').Value := 'Y';

                  Post;
                  Next;
               end;  // while end
            end;  // with CDSet3 do end
            dbgd42.Visible := False;
         end;  // 그룹별 비율 시 end
      //------------------------- 그룹 단가 시 ------------------------------//
      if PageControl1.ActivePage = TabSheet4 then // 그룹별 단가 시
         begin
            with CDSet3 do
            begin
               // StringGrid2의 그룹을 찾는다.
               for i := 1 to StringGrid2.RowCount -1 do
               begin
                  if StringGrid2.Cells[1,i] = FieldByName('A_BID_GRP_CD').AsString then
                     Break;
               end;

               StringGrid2.Cells[7,i]
                   := format('%7.2n', [CDS_W_4.FieldByName('A_APP_MONY').AsFloat]);
               StringGrid2.Cells[9,i]
                   := CDS_W_4.FieldByName('A_APP_VEN_NO').AsString;
               StringGrid2.Cells[10,i]
                   := Trim(CDS_W_4.FieldByName('B_VENDOR_NM').AsString);
               StringGrid2.Cells[11,i]
                   := 'Y';

               First;
               while not EOF do
               begin
                  Edit;

                  FieldByName('A_WIN_VEN_CD').Value
                                := CDS_W_4.FieldByName('A_APP_VEN_NO').AsString;
                  FieldByName('WIN_VEN_NM').Value
                                := CDS_W_4.FieldByName('B_VENDOR_NM').AsString;

                  FieldByName('A_WIN_MONY').Value
                      := CDS_W_4.FieldByName('A_APP_MONY').AsFloat;

                  // 낙찰 차액은 낙찰가 - 예정가
                  FieldByName('WIN_MIN_MONY').Value
                      := CDS_W_4.FieldByName('A_APP_MONY').AsFloat
                       - FieldByName('A_SER_PRC').AsFloat;

                  FieldByName('A_WIN_MONY').Value
                      :=  FieldByName('A_SER_PRC').Value
                       * (CDS_W_4.FieldByName('A_APP_MONY').AsFloat
                       /  StrToFloat(GetNumeric(StringGrid2.Cells[6,i])));
                  FieldByName('A_END_YN').Value := 'Y';

                  Post;
                  Next;
               end;  // while end
            end;  // with CDSet3 do end
            dbgd52.Visible := False;
         end;  // 그룹별 비율 시 end
      //------------------------- 금액 총액 시  ------------------------------//
      if PageControl1.ActivePage = TabSheet5 then // 그룹별 총액 시
         begin
            with CDSet3 do
            begin
               // StringGrid3 그룹을 찾는다.
               for i := 1 to StringGrid3.RowCount -1 do
               begin
                  if StringGrid3.Cells[1,i] = FieldByName('A_BID_GRP_CD').AsString then
                     Break;
               end;

               StringGrid3.Cells[7,i]
                   := format('%7.0n', [CDS_W_5.FieldByName('A_APP_MONY').AsFloat]);
               StringGrid3.Cells[9,i]
                   := CDS_W_5.FieldByName('A_APP_VEN_NO').AsString;
               StringGrid3.Cells[10,i]
                   := CDS_W_5.FieldByName('B_VENDOR_NM').AsString;
               StringGrid3.Cells[11,i]
                   := 'Y';

               First;
               while not EOF do
               begin
                  Edit;

                  FieldByName('A_WIN_VEN_CD').Value
                                := CDS_W_5.FieldByName('A_APP_VEN_NO').AsString;
                  FieldByName('WIN_VEN_NM').Value
                                := CDS_W_5.FieldByName('B_VENDOR_NM').AsString;

                  FieldByName('A_WIN_MONY').Value
                      := CDS_W_5.FieldByName('A_APP_MONY').AsFloat;

                  // 낙찰 차액은 낙찰가 - 예정가
                  FieldByName('WIN_MIN_MONY').Value
                      := CDS_W_5.FieldByName('A_APP_MONY').AsFloat
                       - FieldByName('A_SER_PRC').AsFloat;

                  FieldByName('A_WIN_MONY').Value
                      :=  FieldByName('A_SER_PRC').Value
                       * (CDS_W_5.FieldByName('A_APP_MONY').AsFloat
                       /  StrToFloat(GetNumeric(StringGrid3.Cells[6,i])));  // GET 은 FIELD의 ,을 삭제하는 Fuction

                  FieldByName('A_END_YN').Value := 'Y';

                  Post;
                  Next;
               end;  // while end
            end;  // with CDSet3 do end
            dbgd62.Visible := False;
         end;  // 그룹별 비율 시 end
         }
end;

end.
