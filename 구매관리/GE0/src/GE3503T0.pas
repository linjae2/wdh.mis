{==============================================================================
   화일이름 : GE3503T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 권혁준
   화일설명 : 구매/재고 응찰업체별 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3503T0;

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
   QuickRpt,
   ADODB;

type
   TGE3503S0 = class(TForm)
      Panel1: TPanel;
      bbt_Exit: TBitBtn;
      rg0: TRadioGroup;
      bbt_Print: TBitBtn;
      bbt_Preview: TBitBtn;
      DBGrid1: TDBGrid;
      Label2: TLabel;
      DS_M: TDataSource;
      Label30: TLabel;
      Label31: TLabel;
      Label29: TLabel;
      Label28: TLabel;
      Label4: TLabel;
      sedYear: TSpinEdit;
      stxType: TStaticText;
      stxDept: TStaticText;
      edtNum: TNumEdit;
      edtNum_Bidseq: TNumEdit;
      bbtSearch: TBitBtn;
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
      CDS_MBID_NO: TStringField;
      CDS_MA_CASH_CD: TStringField;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure bbtSearchClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      procedure Open_GE3503R0;
      procedure Open_GE3503R1;
      procedure Open_GE3503R2;
      procedure Open_GE3503R3;
      procedure Open_GE3503R4;
      { Private declarations }
   public
      AppVenNo: string;
      { Public declarations }
   end;

var
   GE3503S0: TGE3503S0;

implementation

uses GE3503B0,
   DBT2,
   GE3505B0,
   GE3503B1,
   GE3503B2,
   GE3503B3,
   GE3503B4,
   DBT0,
   GEWait, Main;

{$R *.DFM}

procedure TGE3503S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3503S0 := nil;
end;

procedure TGE3503S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3503S0.bbt_PreviewClick(Sender: TObject);
begin
   GE3503R0 := TGE3503R0.Create(Application);
   GE3503R1 := TGE3503R1.Create(Application);
   GE3503R2 := TGE3503R2.Create(Application);
   GE3503R3 := TGE3503R3.Create(Application);
   GE3503R4 := TGE3503R4.Create(Application);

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

   Open_GE3503R0;                                 // 품목별 단가
   Open_GE3503R1;                                 // 품목별 비율
   Open_GE3503R2;                                 // 그룹별 비율
   Open_GE3503R3;                                 // 그룹별 단가
   Open_GE3503R4;                                 // 금액 총액

   GMAIN.QRCompositeReport1.Reports.Clear;
   GMAIN.QRCompositeReport1.Reports.Add(GE3503R0.QuickRep1);
   GMAIN.QRCompositeReport1.Reports.Add(GE3503R1.QuickRep1);
   GMAIN.QRCompositeReport1.Reports.Add(GE3503R2.QuickRep1);
   GMAIN.QRCompositeReport1.Reports.Add(GE3503R3.QuickRep1);
   GMAIN.QRCompositeReport1.Reports.Add(GE3503R4.QuickRep1);
   if (TBitBtn(Sender).Name = 'bbt_Preview') then
      GMAIN.QRCompositeReport1.Preview
   else
      GMAIN.QRCompositeReport1.Print;

   GE3503R0.Free;
   GE3503R1.Free;
   GE3503R2.Free;
   GE3503R3.Free;
   GE3503R4.Free;
end;

procedure TGE3503S0.Open_GE3503R0;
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

procedure TGE3503S0.Open_GE3503R1;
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
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                                   ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                                         ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)           ');
               ADD('and    A.APP_RAT      > 0                                              ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                                    ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                                    ');
               ADD('and    A.YR            = :I_YR                                         ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)                      ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)                  ');
               ADD('Order  by A.APP_VEN_NO, D.SEQ_NO                                       ');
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

procedure TGE3503S0.Open_GE3503R2;
begin                                             // 그룹별 비율
   with GE3503R2 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select A.APP_VEN_NO                    A_APP_VEN_NO,        ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BID_NO, ');
               ADD('       A.BID_CLS                       A_BID_CLS,           ');
               ADD('       A.DEPT_CD			                  A_DEPT_CD,           ');
               ADD('       A.YR									          A_YR,                ');
               ADD('       A.SEQ									          A_SEQ,               ');
               ADD('       A.BID_SEQ							          A_BID_SEQ,           ');
               ADD('       A.BID_CLS_CD                    A_BID_CLS_CD,        ');
               ADD('       A.BID_GRP_CD                    A_BID_GRP_CD,        ');
               ADD('       A.APP_MONY						          A_APP_MONY,          ');
               ADD('       A.APP_RAT                       A_APP_RAT,           ');
               ADD('       isnull(A.WIN_MIN_MONY, 0)       A_WIN_MIN_MONY,      ');
               ADD('       isnull(A.WIN_MONY, 0) 					A_WIN_MONY,          ');
               ADD('       A.WIN_CLS_CD										A_WIN_CLS_CD,        ');
               ADD('       A.MAKER_CD                      A_MAKER_CD,          ');
               ADD('       A.INS_MONY                      A_INS_MONY,          ');
               ADD('       A.REM														A_REM,           	   ');
               ADD('       B.MAKER_NM                      W_MAKER_NM,          ');
               ADD('       C.VENDOR_NM                     W_VENDOR_NM,         ');
               ADD('       D.SEQ_NO                        W_SEQ_NO,            ');
               ADD('       D.QTY                           W_QTY,               ');
               ADD('       E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO, ');
               ADD('       E.ASSET_CLS                     W_ASSET_CLS,         ');
               ADD('       E.MTR_CD                        W_MTR_CD,            ');
               ADD('       E.MTR_SUBCD                     W_MTR_SUBCD,         ');
               ADD('       E.MTR_NM_KOR                    W_MTR_NM_KOR,        ');
               ADD('       E.SZ                            W_SZ,                ');
               ADD('       E.UNT                           W_UNT,               ');
               ADD('       '''' 														StateFlag,           ');
               ADD('       '''' 														EXP_NM               ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                        ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                       ');
               ADD('and    A.BID_CLS_CD    = ''2''                              ');
               ADD('and    A.BID_CLS       = D.BID_CLS                          ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                          ');
               ADD('and    A.YR            = D.YR                               ');
               ADD('and    A.SEQ           = D.SEQ                              ');
               ADD('and    A.BID_GRP_CD    = D.BID_GRP_CD                       ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                        ');
               ADD('and    D.MTR_CD        = E.MTR_CD                           ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                        ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                              ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO) ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                         ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                         ');
               ADD('and    A.YR            = :I_YR                              ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)           ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ)       ');
               ADD('Order  by A.APP_VEN_NO, A.BID_GRP_CD                        ');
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

procedure TGE3503S0.Open_GE3503R3;
begin                                             // 그룹별 단가
   with GE3503R3 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select A.APP_VEN_NO							A_APP_VEN_NO,        ');
               ADD('       A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ)  A_BID_NO,            ');
               ADD('       A.BID_CLS                 A_BID_CLS,           ');
               ADD('       A.DEPT_CD			   				  A_DEPT_CD,           ');
               ADD('       A.YR											A_YR,                ');
               ADD('       A.SEQ											A_SEQ,               ');
               ADD('       A.BID_SEQ									A_BID_SEQ,           ');
               ADD('       A.BID_CLS_CD              A_BID_CLS_CD,        ');
               ADD('       A.BID_GRP_CD              A_BID_GRP_CD,        ');
               ADD('       A.APP_MONY								A_APP_MONY,          ');
               ADD('       A.APP_RAT                 A_APP_RAT,           ');
               ADD('       isnull(A.WIN_MIN_MONY, 0)   A_WIN_MIN_MONY,    ');
               ADD('       isnull(A.WIN_MONY, 0) 	 	A_WIN_MONY,          ');
               ADD('       A.WIN_CLS_CD							A_WIN_CLS_CD,        ');
               ADD('       A.MAKER_CD                A_MAKER_CD,          ');
               ADD('       A.INS_MONY                A_INS_MONY,          ');
               ADD('       A.REM											A_REM,               ');
               ADD('       B.MAKER_NM                W_MAKER_NM,          ');
               ADD('       C.VENDOR_NM               W_VENDOR_NM,         ');
               ADD('       D.SEQ_NO                  W_SEQ_NO,            ');
               ADD('       D.QTY                     W_QTY,               ');
               ADD('       E.ASSET_CLS||''-''||E.MTR_CD||''-''||E.MTR_SUBCD     W_MTR_NO,  ');
               ADD('       E.ASSET_CLS               W_ASSET_CLS,         ');
               ADD('       E.MTR_CD                  W_MTR_CD,            ');
               ADD('       E.MTR_SUBCD               W_MTR_SUBCD,         ');
               ADD('       E.MTR_NM_KOR              W_MTR_NM_KOR,        ');
               ADD('       E.SZ                      W_SZ,                ');
               ADD('       E.UNT                     W_UNT,               ');
               ADD('       '''' StateFlag,                                ');
               ADD('       '''' EXP_NM                                    ');
               ADD('from   GEAPPCDT A, GEMANCOT B, GEVNDIFT C, GEBIDDDT D, GEMTCDIT E  ');
               ADD('Where  A.MAKER_CD      *= B.MAKER_CD                  ');
               ADD('and    A.APP_VEN_NO    *= C.VENDOR_CD                 ');
               ADD('and    A.BID_CLS_CD    = ''4''                        ');
               ADD('and    A.BID_CLS       = D.BID_CLS                    ');
               ADD('and    A.DEPT_CD       = D.DEPT_CD                    ');
               ADD('and    A.YR            = D.YR                         ');
               ADD('and    A.SEQ           = D.SEQ                        ');
               ADD('and    A.BID_GRP_CD    = D.BID_GRP_CD                 ');
               ADD('and    D.ASSET_CLS     = E.ASSET_CLS                  ');
               ADD('and    D.MTR_CD        = E.MTR_CD                     ');
               ADD('and    D.MTR_SUBCD     = E.MTR_SUBCD                  ');
               ADD('and    E.BUY_REQ_YN    = ''Y''                        ');
               ADD('and    A.APP_VEN_NO    = isnull(:I_APP_VEN_NO, A.APP_VEN_NO)  ');
               ADD('and    A.BID_CLS       = :I_BID_CLS                   ');
               ADD('and    A.DEPT_CD       = :I_DEPT_CD                   ');
               ADD('and    A.YR            = :I_YR                        ');
               ADD('and    A.SEQ           = convert(integer, :I_SEQ)     ');
               ADD('and    A.BID_SEQ       = convert(integer, :I_BID_SEQ) ');
               ADD('Order  by A.APP_VEN_NO, A.BID_GRP_CD                  ');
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

procedure TGE3503S0.Open_GE3503R4;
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

procedure TGE3503S0.bbtSearchClick(Sender: TObject);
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

procedure TGE3503S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

end.
