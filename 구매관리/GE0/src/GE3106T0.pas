{==============================================================================
   화일이름 : GE3106T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 구매관리 응찰업체 보증금 등록.
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
   비고 : 응찰가가 있을 땐 삭제 안됨.
          입찰명세에서 낙찰된 자료는 Y를 SET, 입찰대상은 A를 SET한다.
 ==============================================================================}
unit GE3106T0;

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
   DBSumLst,
   Menus,
   shellapi,
   variants,
   ADODB;

type
   TGE3106S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      BitBtn1: TBitBtn;
      Label17: TLabel;
      Label18: TLabel;
      Label19: TLabel;
      Label20: TLabel;
      Label1: TLabel;
      Label5: TLabel;
      Label6: TLabel;
      bbt_Ven_Man: TBitBtn;
      dbgd1: TDBGrid;
      Panel2: TPanel;
      sedYear: TSpinEdit;
      stxType: TStaticText;
      Label30: TLabel;
      stxDept: TStaticText;
      edtNum: TNumEdit;
      Label31: TLabel;
      Label29: TLabel;
      Label28: TLabel;
      bbtSearch: TBitBtn;
      stCnslt_no: TStaticText;
      Label8: TLabel;
      bbtInsertM: TBitBtn;
      bbtDeleteM: TBitBtn;
      bbtSave: TBitBtn;
      DBNavigator1: TDBNavigator;
      dsr2: TDataSource;
      dsr3: TDataSource;
      dbgdDetail: TDBGrid;
      DS_M: TDataSource;
      DS_Vend: TDataSource;
      DBEdit2: TDBEdit;
      Label3: TLabel;
      DTP1: TDateTimePicker;
      DS_T: TDataSource;
      spb0: TSpeedButton;
      stVenNm: TStaticText;
      edtNum_Bidseq: TNumEdit;
      Label4: TLabel;
      bbtNew_Bidseq: TBitBtn;
      PopupMenu1: TPopupMenu;
      N2: TMenuItem;
      N1: TMenuItem;
      N3: TMenuItem;
      bbt3107: TBitBtn;
      CDSet2: TADOQuery;
      CDSet2BID_CLS: TStringField;
      CDSet2DEPT_CD: TStringField;
      CDSet2YR: TStringField;
      CDSet2SEQ: TIntegerField;
      CDSet2NAT_CLS: TStringField;
      CDSet2WRK_DTE: TStringField;
      CDSet2INS_PER: TFloatField;
      CDSet2TOT_MONY: TFloatField;
      CDSet2PROC_END_CD: TStringField;
      CDSet2PROC_END_DTE: TStringField;
      CDSet2CNSLT_NO: TStringField;
      CDSet2BUD_AGRE_NO: TStringField;
      CDSet2BUD_AGRE_MONY: TFloatField;
      CDSet2REM: TStringField;
      CDSet2ID: TStringField;
      CDSet2USER_DATE: TStringField;
      CDSet3: TADOQuery;
      CDS_Vend: TADOQuery;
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
      CDSet3A_BEF_PRC: TFloatField;
      CDSet3A_QTY: TFloatField;
      CDSet3A_SER_PRC: TFloatField;
      CDSet3A_SER_RAT: TFloatField;
      CDSet3A_MONY: TFloatField;
      CDSet3A_WIN_VEN_CD: TStringField;
      CDSet3A_WIN_MONY: TFloatField;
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
      CDSet3lupAccNM: TStringField;
      CDSet3lupMaker1: TStringField;
      CDSet3lupMaker2: TStringField;
      CDSet3lupMaker3: TStringField;
      CDSet3lupMaker4: TStringField;
      CDSet3lupMaker5: TStringField;
      CDSet3BUY_REQ_NO: TStringField;
      CDSet3A_INS_S_MONY: TFloatField;
      CDSet3WIN_MIN_MONY: TFloatField;
      CDSet3WIN_CNT: TIntegerField;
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
      CDS_MA_CASH_CD: TStringField;
      CDS_MA_ID: TStringField;
      CDS_MA_USER_DATE: TStringField;
      CDS_MB_VENDOR_NM: TStringField;
      CDS_MB_PRESI: TStringField;
      CDS_MB_ADDR: TStringField;
      CDS_MB_BIZSNO: TStringField;
      CDS_MB_PHONE1: TStringField;
      CDS_MStateFlg: TStringField;
      CDS_T: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbt_Ven_ManClick(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure dbgd1TitleClick(Column: TColumn);
      procedure dbgd1ColExit(Sender: TObject);
      procedure FormCreate(Sender: TObject);
      procedure bbtDeleteMClick(Sender: TObject);
      procedure bbtInsertMClick(Sender: TObject);
      procedure bbtSaveClick(Sender: TObject);
      procedure CDS_M_1AfterEdit(DataSet: TDataSet);
      procedure CDS_M_1BeforeDelete(DataSet: TDataSet);
      procedure CDS_M_1AfterDelete(DataSet: TDataSet);
      procedure FormActivate(Sender: TObject);
      procedure dbgd1KeyDown(Sender: TObject; var Key: Word;
         Shift: TShiftState);
      procedure spb0Click(Sender: TObject);
      procedure DS_MStateChange(Sender: TObject);
      procedure CDS_M_1BeforeInsert(DataSet: TDataSet);
      procedure bbtNew_BidseqClick(Sender: TObject);
      procedure N2Click(Sender: TObject);
      procedure N1Click(Sender: TObject);
      procedure N3Click(Sender: TObject);
      procedure bbt3107Click(Sender: TObject);
   private
      { Private declarations }
   public

      APP_VEN_NO: string;
      BID_CLS: string;
      DEPT_CD: string;
      YR: string;
      SEQ: string;

      { Public declarations }
   end;

var
   GE3106S0: TGE3106S0;

implementation

uses GE8105T0,
   DBT2,
   ge0_t_01_c_1,
   GeFunc,
   GE8207T0,
   Main,
   DBT1,
   DBT0,
   GE3107T0,
   GE3501T0,
   GEWait,
   GE3502T0;
//GE3501T0, GE3502T0,GE3107T0,

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3106S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   GMAIN.StatusBar1.Panels[0].Text := '';
   GMAIN.StatusBar1.Panels[1].Text := '';

   Action := caFree;
   ge3106S0 := nil;
end;

procedure TGE3106S0.BitBtn1Click(Sender: TObject);
begin
   Close;
end;

procedure TGE3106S0.bbt_Ven_ManClick(Sender: TObject);
begin
   if GE8105S0 = nil then
      Application.CreateForm
         (TGE8105S0, GE8105S0);
end;

procedure TGE3106S0.bbtSearchClick(Sender: TObject);
begin
   ShowWait(1);
   Application.ProcessMessages;

   CDSet2.Active := False;
   CDSet3.Active := False;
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
   HideWait();
   //                showmessage(Inttostr(CDSet3.RecordCount));
   if CDSet2.RecordCount > 0 then
      begin
         stCnslt_no.Caption := COPY((CDSet3.FieldByName('A_CNSLT_NO').AsString), 1, 1)
            + COPY((CDSet3.FieldByName('A_CNSLT_NO').AsString), 2, 5)
            + COPY((CDSet3.FieldByName('A_CNSLT_NO').AsString), 7, 4)
            + COPY((CDSet3.FieldByName('A_CNSLT_NO').AsString), 11, 5);
         dbgd1.SetFocus;
      end
   else
      begin
         ShowMessage('입찰 자료가 없습니다, 확인 후 다시 하세요');
         edtNum.SetFocus;
         GMAIN.StatusBar1.Panels[0].Text := '';
         GMAIN.StatusBar1.Panels[1].Text := '';
         exit;
      end;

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

   CDS_T.Active := False;
   with CDS_T.SQL do
      begin
         Clear;
         ADD('select  A.APP_VEN_NO                           A_APP_VEN_NO,   ');
         ADD('        A.BID_CLS                              A_BID_CLS,      ');
         ADD('        A.DEPT_CD			       A_DEPT_CD,      ');
         ADD('        A.YR				       A_YR,           ');
         ADD('        A.SEQ				       A_SEQ,          ');
         ADD('        convert(char, A.BID_SEQ)			       A_BID_SEQ,      ');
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

   GMAIN.StatusBar1.Panels[0].Text := '보증금종류';
   GMAIN.StatusBar1.Panels[1].Text := '1:증권, 2:현금';

   if (CDS_M.RecordCount <> 0) and
      (CDS_T.RecordCount <> 0) then
      begin                                       // 응찰 자료가 있는 경우
         bbtInsertM.Visible := False;
         bbtDeleteM.Visible := True;              // 삭제
         bbtSave.Visible := True;                 // 저장
         spb0.Enabled := True;                    // 거래처 조회
         //jsr         bbtNew_Bidseq.Enabled := True;  // 새 회차 생성
      end
   else
      begin                                       // 응찰 자료가 없는 경우
         ShowMessage('처음 등록 시 업체코드와 보증금을 입력하신 후 전 응찰업체등록 버튼을 클릭하세요!!');
         bbtInsertM.Visible := True;
         bbtDeleteM.Visible := False;
         bbtSave.Visible := False;
         spb0.Enabled := True;                    // 거래처 조회
      end;

   dbgd1.SetFocus;
end;

procedure TGE3106S0.dbgd1TitleClick(Column: TColumn);
begin
   // DB Gride에서 타이틀 버튼을 클릭 시 Filter작업이 되게 한다.
//   CDS_M.IndexFieldNames := Column.FieldName;
end;

procedure TGE3106S0.dbgd1ColExit(Sender: TObject);
begin
   // tab을 누르면 물품코드로 조회 및 금액계산하는 루틴...
 //  if CDS_M.State = dsInsert then  exit;

   case dbgd1.SelectedIndex of
      0:
         begin
            // 거래처를 조회 한다.
            CDS_Vend.Active := False;
            with CDS_Vend.SQL do
               begin
                  Clear;
                  ADD(' select 	VENDOR_CD,                ');
                  ADD('		VENDOR_NM,                ');
                  ADD('		REG_DEPT_CD,              ');
                  ADD('		REG_USR,                  ');
                  ADD('		REGDTE,                   ');
                  ADD('		VALID,                    ');
                  ADD('		BIZSNO,                   ');
                  ADD('		PRESI,                    ');
                  ADD('		ADDR,                     ');
                  ADD('		ZIPCODE,                  ');
                  ADD('		PHONE1,                   ');
                  ADD('		PHONE2,                   ');
                  ADD('		FAX1,                     ');
                  ADD('		FAX2,                     ');
                  ADD('		BIZ_CLS,                  ');
                  ADD('		BIZ_TYPE,                 ');
                  ADD('		EMAIL,                    ');
                  ADD('		VENDOR_CLS_CD,            ');
                  ADD('		CHK1_YN,                  ');
                  ADD('		CHK2_YN,                  ');
                  ADD('		ACCNO,                    ');
                  ADD('		BNK_CD,                   ');
                  ADD('		SVG_OWNR,                 ');
                  ADD('		OLD_VENDOR_CD             ');
                  ADD('   from                                   ');
                  ADD('	GEVNDIFT                          ');
                  ADD('  where                                   ');
                  ADD('        VENDOR_CD = :I_VENDOR_CD    ');
                  CDS_Vend.Parameters.ParamByName('I_VENDOR_CD').Value
                     := CDS_M.FieldByName('A_APP_VEN_NO').AsString;
               end;
            CDS_Vend.Active := True;

            if CDS_Vend.RecordCount <> 0 then
               begin
                  CDS_M.Edit;

                  CDS_M.FieldByName('B_VENDOR_NM').AsString
                     := CDS_Vend.FieldByName('VENDOR_NM').AsString;
                  CDS_M.FieldByName('B_PRESI').AsString
                     := CDS_Vend.FieldByName('PRESI').AsString;
                  CDS_M.FieldByName('B_BIZSNO').AsString
                     := COPY((CDS_Vend.FieldByName('BIZSNO').AsString), 1, 3) + '-'
                     + COPY((CDS_Vend.FieldByName('BIZSNO').AsString), 4, 2) + '-'
                     + COPY((CDS_Vend.FieldByName('BIZSNO').AsString), 6, 5);
                  CDS_M.FieldByName('B_PHONE1').AsString
                     := CDS_Vend.FieldByName('PHONE1').AsString;
                  CDS_M.FieldByName('B_ADDR').AsString
                     := CDS_Vend.FieldByName('ADDR').AsString;
                  if CDS_M.State = dsInsert then
                     CDS_M.POST;
               end                                // CDS_Vend.RecordCount
            else
               begin
                  ShowMessage('거래처 코드가 존재하지 않습니다, 확인 후 다시 하세요!!');
                  CDS_M.Cancel;                   // record를 삭제
                  dbgd1.SelectedIndex := 0;       // 커서의 위치를 맨앞으로 이동
               end;
         end;                                     { case 1 RecNo end }
      2:
         begin                                    // 응찰보증금 등록
            if CDS_M.FieldByName('A_APP_EVI_MONY').AsFloat = 0 then
               ShowMessage('보증금 입력을 누락 하셨습니다!!');
         end;
   end;                                           // case ends....

end;

procedure TGE3106S0.FormCreate(Sender: TObject);
begin
   DTP1.Date := Date;                             // user date
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));

   stxDept.Caption := 'PU';

   bbtInsertM.Visible := False;
   bbtSave.Visible := False;
   bbtDeleteM.Visible := False;
end;

procedure TGE3106S0.bbtDeleteMClick(Sender: TObject);
var
   i, rv: integer;
   APP_VEN_NO: Variant;
   ROW_CNT, BID_CLS, DEPT_CD, YR, SEQ: string;

begin
   case MessageDlg('응찰가를 등록한 자료는 삭제가 안됩니다. 전체를 삭제하시겠습니까',
      mtConfirmation, [mbYes, mbNo], 0) of
      mrNo: Exit;
   end;

   BID_CLS := stxType.Caption;
   DEPT_CD := stxDept.Caption;
   YR := sedYear.Text;
   SEQ := edtNum.Text;

   with CDS_M do
      begin
         APP_VEN_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         first;
         i := 0;
         while not Eof do
            begin                                 // 응찰가 등록 자료인지 점검한다.
               if FieldByName('A_APP_TOT_MONY').AsFloat = 0 then
                  begin
                     APP_VEN_NO[i] := FieldByName('A_APP_VEN_NO').AsString;
                     i := i + 1;
                  end
               else
                  begin
                     Showmessage((FieldByName('B_VENDOR_NM').AsString) +
                        '응찰가를 처리한 자료라 삭제가 안됩니다.');
                  end;
               next;
            end;
      end;                                        // CDS_M END

   ROW_CNT := IntToStr(i);

   rv := ge0_t_01_035(ROW_CNT, APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ);

   // 서버를 점검한다.
//    prCheckConnection;

   if rv <= 0 then
      showmessage('삭제 작업이 되지 않았습니다.')
   else
      begin
         showmessage('삭제가 성공 했습니다 ');
         CDS_M.Active := False;
         CDS_M.Active := True;
      end;
end;

procedure TGE3106S0.bbtInsertMClick(Sender: TObject);
var
   i, rv: integer;
   wGrpcd: string;
   ROW_CNT: string;
   ROW_T_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   NAT_CLS: string;
   APP_DTE: string;
   APP_EVI_MONY: Variant;
   APP_TOT_MONY: string;
   BID_SEQ: string;
   REM: string;
   CASH_CD: string;
   ID: string;
   USER_DATE: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   T_REM: Variant;
begin
   with CDS_M do
      begin
         First;
         while not Eof do
            begin
               if FieldByName('A_APP_EVI_MONY').AsFloat = 0 then
                  begin
                     ShowMessage(FieldByName('A_APP_VEN_NO').AsString +
                        ' 보증금 입력을 누락 하셨습니다!!');
                     Exit;
                  end;
               Next;
            end;                                  // for end
      end;                                        // with end

   // 입찰번호에 대한 전 응찰업체을 추가하는 작업입니다.
   BID_CLS := stxType.Caption;
   DEPT_CD := stxDept.Caption;
   YR := sedYear.Text;
   SEQ := edtNum.Text;
   NAT_CLS := CDSet2.FieldByName('NAT_CLS').AsString;
   APP_DTE := DateToStr(DTP1.Date);
   APP_TOT_MONY := '0';
   BID_SEQ := edtNum_Bidseq.Text;
   REM := CDS_M.FieldByName('A_REM').AsString;
   CASH_CD := CDS_M.FieldByName('A_CASH_CD').AsString;
   ID := s_UserId;
   USER_DATE := DateToStr(DTP1.Date);

   with CDS_M do
      begin
         APP_EVI_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         APP_VEN_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         ROW_CNT := IntToStr(RecordCount);

         First;
         for i := 0 to RecordCount - 1 do
            begin
               APP_EVI_MONY[i] := FieldByName('A_APP_EVI_MONY').AsString;
               APP_VEN_NO[i] := FieldByName('A_APP_VEN_NO').AsString;

               Next;
            end;                                  // for end
      end;                                        // with end

   // 입찰대상은 A를 SET한다.
   with CDSet3 do
      begin
         BID_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BID_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         APP_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         APP_RAT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_MIN_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         INS_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         T_REM := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         //       CDSet3.IndexFieldNames := 'A_BID_CLS_CD;A_BID_GRP_CD';

         i := 0;
         First;
         while not Eof do
            begin
               // 낙찰된 자료는 Y를 SET 입찰예정자료는 ''
               if FieldByName('A_END_YN').AsString = 'Y' then
                  WIN_CLS_CD[i] := 'Y'
               else
                  WIN_CLS_CD[i] := 'N';
               APP_MONY[i] := '0';
               APP_RAT[i] := '0';
               WIN_MIN_MONY[i] := '0';
               WIN_MONY[i] := '0';
               MAKER_CD[i] := '';
               INS_MONY[i] := '';
               T_REM[i] := '';

               if (FieldByName('A_BID_CLS_CD').AsString = '1') or
                  (FieldByName('A_BID_CLS_CD').AsString = '3') then
                  begin                           // 품목 별
                     BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString;
                     BID_GRP_CD[i] := FieldByName('A_LINE_NO').AsString;

                     Inc(i);
                  end;

               if (((FieldByName('A_BID_CLS_CD').AsString = '2') or
                  (FieldByName('A_BID_CLS_CD').AsString = '4') or
                  (FieldByName('A_BID_CLS_CD').AsString = '5')) and
                  (FieldByName('A_BID_GRP_CD').AsString <> wGrpcd)) then
                  begin                           // 구룹 별
                     wGrpcd := FieldByName('A_BID_GRP_CD').AsString;

                     BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString;
                     BID_GRP_CD[i] := FieldByName('A_BID_GRP_CD').AsString;

                     Inc(i);
                  end;

               Next;

            end;                                  // while end
         //       CDSet3.IndexFieldNames := '';
      end;                                        { with end }

   ROW_T_CNT := IntToStr(i);

   rv := ge0_t_01_033(ROW_CNT, ROW_T_CNT, APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ,
      NAT_CLS, APP_DTE, APP_EVI_MONY, APP_TOT_MONY, BID_SEQ, REM,
      CASH_CD, ID, USER_DATE, BID_CLS_CD, BID_GRP_CD, APP_MONY,
      APP_RAT, WIN_MIN_MONY, WIN_MONY, WIN_CLS_CD, MAKER_CD,
      INS_MONY, T_REM);

   // 서버를 점검한다.
//   prCheckConnection;

   if rv <= 0 then
      showmessage('추가작업이 되지 않았습니다.')
   else
      begin
         showmessage('성공적으로 추가되었습니다.');
         bbtInsertM.Visible := False;
         bbtDeleteM.Visible := True;
         bbtSave.Visible := True;
      end;
end;

procedure TGE3106S0.bbtSaveClick(Sender: TObject);
var
   i, rv: integer;
   wGrpcd: string;
   ROW_CNT: string;
   ROW_T_CNT: string;
   APP_VEN_NO: Variant;
   BID_CLS: string;
   DEPT_CD: string;
   YR: string;
   SEQ: string;
   NAT_CLS: string;
   APP_DTE: string;
   APP_EVI_MONY: Variant;
   APP_TOT_MONY: string;
   BID_SEQ: string;
   REM: string;
   CASH_CD: string;
   ID: string;
   USER_DATE: string;
   BID_CLS_CD: Variant;
   BID_GRP_CD: Variant;
   APP_MONY: Variant;
   APP_RAT: Variant;
   WIN_MIN_MONY: Variant;
   WIN_MONY: Variant;
   WIN_CLS_CD: Variant;
   MAKER_CD: Variant;
   INS_MONY: Variant;
   T_REM: Variant;
   StateFlag: Variant;

begin
   with CDS_M do
      begin
         First;
         while not Eof do
            begin
               if FieldByName('A_APP_EVI_MONY').AsFloat = 0 then
                  begin
                     ShowMessage(FieldByName('A_APP_VEN_NO').AsString +
                        ' 보증금 입력을 누락 하셨습니다!!');
                     Exit;
                  end;
               Next;
            end;                                  // for end
      end;                                        // with end

   // 추가 및 수정을 하는 routine
   BID_CLS := stxType.Caption;
   DEPT_CD := stxDept.Caption;
   YR := sedYear.Text;
   SEQ := edtNum.Text;
   APP_TOT_MONY := '0';
   NAT_CLS := CDSet2.FieldByName('NAT_CLS').AsString;
   APP_DTE := DateToStr(DTP1.Date);
   BID_SEQ := edtNum_Bidseq.Text;
   ID := s_UserId;
   USER_DATE := DateToStr(DTP1.Date);

   with CDS_M do
      begin
         REM := FieldByName('A_REM').AsString;
         CASH_CD := FieldByName('A_CASH_CD').AsString;

         APP_EVI_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         APP_VEN_NO := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         StateFlag := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         ROW_CNT := IntToStr(RecordCount);

         First;
         for i := 0 to RecordCount - 1 do
            begin
               APP_EVI_MONY[i] := FieldByName('A_APP_EVI_MONY').AsString;
               APP_VEN_NO[i] := FieldByName('A_APP_VEN_NO').AsString;
               StateFlag[i] := FieldByName('StateFlg').AsString;

               Next;
            end;                                  // for end
      end;                                        // with end

   with CDSet3 do
      begin
         BID_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         BID_GRP_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         APP_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         APP_RAT := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_MIN_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         WIN_CLS_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         MAKER_CD := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         INS_MONY := VarArrayCreate([0, RecordCount - 1], VarOleStr);
         T_REM := VarArrayCreate([0, RecordCount - 1], VarOleStr);

         //       CDSet3.IndexFieldNames := 'A_BID_CLS_CD;A_BID_GRP_CD';

         i := 0;
         First;
         while not Eof do
            begin
               // 낙찰된 자료는 Y를 SET 입찰예정자료는 ''
               if FieldByName('A_END_YN').AsString = 'Y' then
                  WIN_CLS_CD[i] := 'Y'
               else
                  WIN_CLS_CD[i] := 'N';
               APP_MONY[i] := '0';
               APP_RAT[i] := '0';
               WIN_MIN_MONY[i] := '0';
               WIN_MONY[i] := '0';
               MAKER_CD[i] := '';
               INS_MONY[i] := '';
               T_REM[i] := '';

               if (FieldByName('A_BID_CLS_CD').AsString = '1') or
                  (FieldByName('A_BID_CLS_CD').AsString = '3') then
                  begin                           // 품목 별
                     BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString;
                     BID_GRP_CD[i] := FieldByName('A_LINE_NO').AsString;

                     Inc(i);
                  end;

               if (((FieldByName('A_BID_CLS_CD').AsString = '2') or
                  (FieldByName('A_BID_CLS_CD').AsString = '4') or
                  (FieldByName('A_BID_CLS_CD').AsString = '5')) and
                  (FieldByName('A_BID_GRP_CD').AsString <> wGrpcd)) then
                  begin                           // 구룹 별
                     wGrpcd := FieldByName('A_BID_GRP_CD').AsString;

                     BID_CLS_CD[i] := FieldByName('A_BID_CLS_CD').AsString;
                     BID_GRP_CD[i] := FieldByName('A_BID_GRP_CD').AsString;

                     Inc(i);
                  end;

               Next;

            end;                                  // while end
         //       CDSet3.IndexFieldNames := '';
      end;                                        { with end }

   ROW_T_CNT := IntToStr(i);

   rv := ge0_t_01_034(ROW_CNT, ROW_T_CNT, APP_VEN_NO, BID_CLS, DEPT_CD,
      YR, SEQ, NAT_CLS, APP_DTE, APP_EVI_MONY, APP_TOT_MONY,
      BID_SEQ, REM, CASH_CD, ID, USER_DATE, BID_CLS_CD, BID_GRP_CD,
      APP_MONY, APP_RAT, WIN_MIN_MONY, WIN_MONY, WIN_CLS_CD,
      MAKER_CD, INS_MONY, T_REM, StateFlag);

   // 서버를 점검한다.
//   prCheckConnection;

   if rv <= 0 then
      showmessage('변경 작업이 되지 않았습니다.')
   else
      begin
         showmessage('변경 작업이 완료되었습니다.');
         FlagClear(CDS_M, 'StateFlg');
      end;
end;

procedure TGE3106S0.CDS_M_1AfterEdit(DataSet: TDataSet);
begin
   if CDS_M.FieldByName('StateFlg').Value <> 'I' then
      CDS_M.FieldByName('StateFlg').Value := 'E';
end;

procedure TGE3106S0.CDS_M_1BeforeDelete(DataSet: TDataSet);
begin
   if CDS_M.FieldByName('A_APP_VEN_NO').AsString <> '' then
      begin
         APP_VEN_NO := CDS_M.FieldByName('A_APP_VEN_NO').AsString;
         BID_CLS := stxType.Caption;
         DEPT_CD := stxDept.Caption;
         YR := sedYear.Text;
         SEQ := edtNum.Text;
      end;
end;

procedure TGE3106S0.CDS_M_1AfterDelete(DataSet: TDataSet);
var
   rv: integer;
begin
   if CDS_M.FieldByName('A_APP_TOT_MONY').AsFloat <> 0 then
      begin
         showmessage('응찰가가 등록된 자료라 삭제가 안됩니다.');
         exit;
      end
   else
      begin
         if CDS_M.FieldByName('A_APP_VEN_NO').AsString <> '' then
            begin
               rv := ge0_t_01_036(APP_VEN_NO, BID_CLS, DEPT_CD, YR, SEQ);

               // 서버를 점검한다.
 //              prCheckConnection;

               if rv <= 0 then
                  showmessage('삭제가 되지 않았습니다.')
               else
                  showmessage('성공적으로 삭제되었습니다.');
            end
         else
            begin
               CDS_M.Delete;
            end;
      end;
end;

procedure TGE3106S0.FormActivate(Sender: TObject);
begin
   edtNum.SetFocus;
   if (GE8207S0 = nil) or (Self.Handle <> GE8207S0.hCallForm) then
      Exit;
   with CDS_M do
      begin
         Edit;
         FieldByName('A_APP_VEN_NO').AsString := GE8207S0.sVenCd;
         dbgd1ColExit(Sender);
         //    POST;
      end;
   stVenNm.Caption := GE8207S0.sVenNm;
end;

procedure TGE3106S0.dbgd1KeyDown(Sender: TObject; var Key: Word;
   Shift: TShiftState);
begin
   // RETURN KEY 입력 시 TAB KEY 값을 넣어서 작동하게 한다.
   if Key = vk_Return then
      begin
         key := 0;
         PostMessage(dbgd1.Handle, WM_KEYDOWN, VK_Tab, 0);
      end;
end;

procedure TGE3106S0.spb0Click(Sender: TObject);
begin
   Application.CreateForm(TGE8207S0, GE8207S0);
   GE8207S0.hCallForm := Self.Handle;
   //  GE8207S0.ShowModal;
                   {
     with CDS_M do
     begin
       Edit;
       FieldByName('A_APP_VEN_NO').AsString := GE8207S0.sVenCd;
       POST;
     end;
     stVenNm.Caption  := GE8207S0.sVenNm;
     }

   //  GE8207S0.Free;
end;

procedure TGE3106S0.DS_MStateChange(Sender: TObject);
begin
   with CDS_M do
      if State = dsInsert then
         CDS_M.FieldByName('StateFlg').Value := 'I'; // insert 될때 Flag 을 삽입...\
end;

procedure TGE3106S0.CDS_M_1BeforeInsert(DataSet: TDataSet);
begin
   dbgd1.SelectedIndex := 0;
end;

procedure TGE3106S0.bbtNew_BidseqClick(Sender: TObject);
begin
   ShowMessage('새로운 회차 생성작업은 현재 프로그램 개발 중입니다');
end;

procedure TGE3106S0.N2Click(Sender: TObject);
begin
   //(2) PC에 설치된 기본 웝브라우저로 www3.shinbiro.com/~cozykyd/index.htm
   //   사이트를 엽니다.
   ShellExecute(Handle, 'open',
      'www.koexbank.co.kr/change/indexko.html', nil, nil, SW_SHOWNORMAL);

end;

procedure TGE3106S0.N1Click(Sender: TObject);
begin                                             // 입찰 참가원 명부 출력
   if GE3501S0 = nil then
      Application.CreateForm(TGE3501S0, GE3501S0)
   else
      BringWindowToTop(GE3501S0.Handle);

   // 입찰내용 set
   GE3501S0.stxType.Caption := stxType.Caption;
   GE3501S0.stxDept.Caption := stxDept.Caption;
   GE3501S0.sedYear.Value := sedYear.Value;
   GE3501S0.edtNum.Text := edtNum.Text;

end;

procedure TGE3106S0.N3Click(Sender: TObject);
begin                                             // 입찰 업체 입찰조서 출력
   if GE3502S0 = nil then
      Application.CreateForm(TGE3502S0, GE3502S0)
   else
      BringWindowToTop(GE3502S0.Handle);

   // 입찰내용 set
   GE3502S0.stxType.Caption := stxType.Caption;
   GE3502S0.stxDept.Caption := stxDept.Caption;
   GE3502S0.sedYear.Value := sedYear.Value;
   GE3502S0.edtNum.Text := edtNum.Text;

end;

procedure TGE3106S0.bbt3107Click(Sender: TObject);
begin                                             // 응찰가 등록
   if (GE3107S0 = nil) then
      Application.CreateForm(TGE3107S0, GE3107S0)
   else
      BringWindowToTop(GE3107S0.Handle);

   GE3107S0.stxType.Caption := stxType.Caption;
   GE3107S0.stxDept.Caption := stxDept.Caption;
   GE3107S0.sedYear.Text := sedYear.Text;
   GE3107S0.edtNum.Text := edtNum.Text;

   Close;

end;

end.
