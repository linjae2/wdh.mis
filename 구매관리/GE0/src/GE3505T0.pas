{==============================================================================
   화일이름 : GE3505T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 권혁준
   화일설명 : 구매/재고 구매요구관리 낙찰 물품별 업체별 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3505T0;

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
   QuickRpt;

type
   TGE3505S0 = class(TForm)
      Panel1: TPanel;
      bbt_Print: TBitBtn;
      bbt_Exit: TBitBtn;
      bbt_Preview: TBitBtn;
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
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbt_PreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      procedure Open_GE3505R0;
      procedure Open_GE3505R1;
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3505S0: TGE3505S0;

implementation

uses GE3505B0,
   GE3505B1,
   DBT2,
   DBT0, Main;

{$R *.DFM}

procedure TGE3505S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3505S0 := nil;
end;

procedure TGE3505S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3505S0.bbt_PreviewClick(Sender: TObject);
begin
   GE3505R0 := TGE3505R0.Create(Application);
   GE3505R1 := TGE3505R1.Create(Application);

   Open_GE3505R0;                                 // 낙찰 전 품목별 응찰 목록(품목별 단가)
   Open_GE3505R1;                                 // 낙찰 전 품목별 응찰 목록(품목별 비율)

   GMAIN.QRCompositeReport1.Reports.Clear;
   GMAIN.QRCompositeReport1.Reports.Add(GE3505R0.QuickRep1);
   GMAIN.QRCompositeReport1.Reports.Add(GE3505R1.QuickRep1);
   if (TBitBtn(Sender).Name = 'bbt_Preview') then
      GMAIN.QRCompositeReport1.Preview
   else
      GMAIN.QRCompositeReport1.Print;

   GE3505R0.CDS_T.Active := False;
   GE3505R1.CDS_T.Active := False;

   GE3505R0.Free;
   GE3505R1.Free;
end;

procedure TGE3505S0.Open_GE3505R0;
begin                                             // 품목별 단가
   with GE3505R0 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select    A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,              ');
               ADD('          A.BID_CLS                                        BID_CLS,             ');
               ADD('          A.DEPT_CD                                        DEPT_CD,             ');
               ADD('          A.YR                                             YR,                  ');
               ADD('           A.SEQ                                            SEQ,                ');
               ADD('           A.BID_SEQ                                        BID_SEQ,            ');
               ADD('          A.APP_VEN_NO                                     APP_VEN_NO,          ');
               ADD('          E.VENDOR_NM                                      VENDOR_NM,           ');
               ADD('           D.SEQ_NO                                         SEQ_NO,             ');
               ADD('        D.SER_PRC                                        SER_PRC,               ');
               ADD('        A.APP_MONY                                       APP_MONY,              ');
               ADD('        A.APP_MONY - D.SER_PRC                           WIN_MIN_MONY,          ');
               ADD('        A.APP_RAT                                        APP_RAT,               ');
               ADD('        A.APP_RAT  - D.SER_RAT                           WIN_MIN_RAT,           ');
               ADD('          C.ASSET_CLS||''-''||C.MTR_CD||''-''||C.MTR_SUBCD     MTR_NO,              ');
               ADD('          C.ASSET_CLS                                      ASSET_CLS,           ');
               ADD('          C.MTR_CD                                         MTR_CD,              ');
               ADD('          C.MTR_SUBCD                                      MTR_SUBCD,           ');
               ADD('          C.MTR_NM_KOR                                     MTR_NM_KOR,          ');
               ADD('          C.SZ                                             SZ,                  ');
               ADD('          C.UNT                                            UNT                  ');
               ADD('from   GEAPPCDT A, GEAPPCCT B, GEMTCDIT C, GEBIDDDT D, GEVNDIFT E               ');
               ADD('where  A.APP_VEN_NO = B.APP_VEN_NO                                              ');
               ADD('AND    A.BID_CLS    = B.BID_CLS                                                 ');
               ADD('AND    A.DEPT_CD    = B.DEPT_CD                                                 ');
               ADD('AND    A.YR         = B.YR                                                      ');
               ADD('AND    A.SEQ        = B.SEQ                                                     ');
               ADD('AND    A.BID_CLS    = D.BID_CLS                                                 ');
               ADD('AND    A.DEPT_CD    = D.DEPT_CD                                                 ');
               ADD('AND    A.YR         = D.YR                                                      ');
               ADD('AND    A.SEQ        = D.SEQ                                                     ');
               ADD('AND    D.ASSET_CLS  = C.ASSET_CLS                                               ');
               ADD('AND    D.MTR_CD     = C.MTR_CD                                                  ');
               ADD('AND    D.MTR_SUBCD  = C.MTR_SUBCD                                               ');
               ADD('AND    A.APP_VEN_NO = E.VENDOR_CD                                               ');
               ADD('AND    A.BID_CLS    = :I_BID_CLS                                                ');
               ADD('AND    A.DEPT_CD    = :I_DEPT_CD                                                ');
               ADD('AND    A.YR         = :I_YR                                                     ');
               ADD('AND    A.SEQ        = convert(integer, :I_SEQ)                                                    ');
               ADD('AND    A.BID_SEQ    = convert(integer, :I_BID_SEQ)                                                ');
               ADD('AND    A.BID_CLS_CD = :I_BID_CLS_CD                                             ');
               ADD('AND    A.BID_GRP_CD   = (Case when A.BID_CLS_CD = ''1'' then convert(char, D.LINE_NO)            ');
               ADD('                              when A.BID_CLS_CD = ''2'' then D.BID_GRP_CD         ');
               ADD('                              when A.BID_CLS_CD = ''3'' then convert(char, D.LINE_NO)            ');
               ADD('                              when A.BID_CLS_CD = ''4'' then D.BID_GRP_CD         ');
               ADD('                              when A.BID_CLS_CD = ''5'' then D.BID_GRP_CD end)    ');
               ADD('Order  by C.ASSET_CLS, C.MTR_CD, C.MTR_SUBCD, A.APP_VEN_NO                      ');

            end;
         with CDS_T.Parameters do
            begin
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               ParamByName('I_SEQ').Value := Trim(edtNum.Text);
               ParamByName('I_BID_SEQ').Value := Trim(edtNum_Bidseq.Text);
               ParamByName('I_BID_CLS_CD').Value := '3';
            end;
         CDS_T.Active := True;
      end;                                        // Open_GE3505R0 END
end;

procedure TGE3505S0.Open_GE3505R1;
begin                                             // 품목별 비율
   with GE3505R1 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('select    A.BID_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) BID_NO,              ');
               ADD('          A.BID_CLS                                        BID_CLS,             ');
               ADD('          A.DEPT_CD                                        DEPT_CD,             ');
               ADD('          A.YR                                             YR,                  ');
               ADD('           A.SEQ                                            SEQ,                ');
               ADD('           A.BID_SEQ                                        BID_SEQ,            ');
               ADD('          A.APP_VEN_NO                                     APP_VEN_NO,          ');
               ADD('          E.VENDOR_NM                                      VENDOR_NM,           ');
               ADD('           D.SEQ_NO                                         SEQ_NO,             ');
               ADD('        D.SER_PRC                                        SER_PRC,               ');
               ADD('        A.APP_MONY                                       APP_MONY,              ');
               ADD('        A.APP_MONY - D.SER_PRC                           WIN_MIN_MONY,          ');
               ADD('        A.APP_RAT                                        APP_RAT,               ');
               ADD('        A.APP_RAT  - D.SER_RAT                           WIN_MIN_RAT,           ');
               ADD('          C.ASSET_CLS||''-''||C.MTR_CD||''-''||C.MTR_SUBCD     MTR_NO,              ');
               ADD('          C.ASSET_CLS                                      ASSET_CLS,           ');
               ADD('          C.MTR_CD                                         MTR_CD,              ');
               ADD('          C.MTR_SUBCD                                      MTR_SUBCD,           ');
               ADD('          C.MTR_NM_KOR                                     MTR_NM_KOR,          ');
               ADD('          C.SZ                                             SZ,                  ');
               ADD('          C.UNT                                            UNT                  ');
               ADD('from   GEAPPCDT A, GEAPPCCT B, GEMTCDIT C, GEBIDDDT D, GEVNDIFT E               ');
               ADD('where  A.APP_VEN_NO = B.APP_VEN_NO                                              ');
               ADD('AND    A.BID_CLS    = B.BID_CLS                                                 ');
               ADD('AND    A.DEPT_CD    = B.DEPT_CD                                                 ');
               ADD('AND    A.YR         = B.YR                                                      ');
               ADD('AND    A.SEQ        = B.SEQ                                                     ');
               ADD('AND    A.BID_CLS    = D.BID_CLS                                                 ');
               ADD('AND    A.DEPT_CD    = D.DEPT_CD                                                 ');
               ADD('AND    A.YR         = D.YR                                                      ');
               ADD('AND    A.SEQ        = D.SEQ                                                     ');
               ADD('AND    D.ASSET_CLS  = C.ASSET_CLS                                               ');
               ADD('AND    D.MTR_CD     = C.MTR_CD                                                  ');
               ADD('AND    D.MTR_SUBCD  = C.MTR_SUBCD                                               ');
               ADD('AND    A.APP_VEN_NO = E.VENDOR_CD                                               ');
               ADD('AND    A.BID_CLS    = :I_BID_CLS                                                ');
               ADD('AND    A.DEPT_CD    = :I_DEPT_CD                                                ');
               ADD('AND    A.YR         = :I_YR                                                     ');
               ADD('AND    A.SEQ        = convert(integer, :I_SEQ)                                                    ');
               ADD('AND    A.BID_SEQ    = convert(integer, :I_BID_SEQ)                                                ');
               ADD('AND    A.BID_CLS_CD = :I_BID_CLS_CD                                             ');
               ADD('AND    A.BID_GRP_CD   = (Case when A.BID_CLS_CD = ''1'' then convert(char, D.LINE_NO)            ');
               ADD('                              when A.BID_CLS_CD = ''2'' then D.BID_GRP_CD         ');
               ADD('                              when A.BID_CLS_CD = ''3'' then convert(char, D.LINE_NO)            ');
               ADD('                              when A.BID_CLS_CD = ''4'' then D.BID_GRP_CD         ');
               ADD('                              when A.BID_CLS_CD = ''5'' then D.BID_GRP_CD end)    ');
               ADD('Order  by C.ASSET_CLS, C.MTR_CD, C.MTR_SUBCD, A.APP_VEN_NO                      ');

            end;
         with CDS_T.Parameters do
            begin
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := IntToStr(sedYear.Value);
               ParamByName('I_SEQ').Value := edtNum.Text;
               ParamByName('I_BID_SEQ').Value := edtNum_Bidseq.Text;
               ParamByName('I_BID_CLS_CD').Value := '1';
            end;
         CDS_T.Active := True;
      end;                                        // Open_GE3505R1 END
end;

procedure TGE3505S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

end.
