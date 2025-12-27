{==============================================================================
   화일이름 : GE3503T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 권혁준
   화일설명 : 구매/재고 응찰업체별 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3504T0;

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
   TGE3504S0 = class(TForm)
      Panel1: TPanel;
      bbt_Exit: TBitBtn;
      bbt_Print: TBitBtn;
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
      { Private declarations }
   public
      AppVenNo: string;
      { Public declarations }
   end;

var
   GE3504S0: TGE3504S0;

implementation

uses GE3504B0,
   DBT2;

{$R *.DFM}

procedure TGE3504S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3504S0 := nil;
end;

procedure TGE3504S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3504S0.bbt_PreviewClick(Sender: TObject);
begin
   GE3504R0 := TGE3504R0.Create(Application);

   with GE3504R0 do
      begin
         CDS_T.Active := False;
         with CDS_T.SQL do
            begin
               Clear;
               ADD('SELECT C.REM            C_REM,                                                        ');
               ADD('       B.BID_SEQ        B_BID_SEQ,                                                   ');
               ADD('       B.BID_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ) BID_NO,               ');
               ADD('       C.ASSET_CLS||''-''||C.MTR_CD||''-''||C.MTR_SUBCD     MTR_NO,               ');
               ADD('       C.BID_CLS_CD     C_BID_CLS_CD,                                                    ');
               ADD('       C.SEQ_NO         C_SEQ_NO,                                                       ');
               ADD('       D.MTR_NM_KOR     D_MTR_NM_KOR,                                                    ');
               ADD('       D.SZ             D_SZ,                                                            ');
               ADD('       D.UNT            D_UNT,                                                           ');
               ADD('       E.VENDOR_NM      E_VENDOR_NM,                                                     ');
               ADD('       C.WIN_MONY       C_WIN_MONY,                                                        ');
               ADD('       C.NOWIN_CNT      C_NOWIN_CNT                                                     ');
               ADD('FROM   GEAPPCDT B, GEBIDDDT C, GEMTCDIT D, GEVNDIFT E                         ');
               ADD('WHERE  B.BID_CLS      = C.BID_CLS                                             ');
               ADD('AND    B.DEPT_CD      = C.DEPT_CD                                             ');
               ADD('AND    B.YR           = C.YR                                                  ');
               ADD('AND    B.SEQ          = C.SEQ                                                 ');
               ADD('AND    B.APP_VEN_NO   = C.WIN_VEN_CD                                          ');
               ADD('AND    B.BID_SEQ      = C.NOWIN_CNT                                           ');
               ADD('AND    C.WIN_VEN_CD   = E.VENDOR_CD                                           ');
               ADD('AND    C.ASSET_CLS    = D.ASSET_CLS                                           ');
               ADD('AND    C.MTR_CD       = D.MTR_CD                                              ');
               ADD('AND    C.MTR_SUBCD    = D.MTR_SUBCD                                           ');
               ADD('AND    C.BID_CLS      = :I_BID_CLS                                            ');
               ADD('AND    C.DEPT_CD      = :I_DEPT_CD                                            ');
               ADD('AND    C.YR           = :I_YR                                                 ');
               ADD('AND    C.SEQ          = convert(integer, :I_SEQ)                                                ');
               ADD('AND    C.NOWIN_CNT    = convert(integer, :I_BID_SEQ)                                            ');
               ADD('AND    B.BID_GRP_CD   = (Case when B.BID_CLS_CD = ''1'' then convert(char, C.LINE_NO)            ');
               ADD('                              when B.BID_CLS_CD = ''2'' then C.BID_GRP_CD         ');
               ADD('                              when B.BID_CLS_CD = ''3'' then convert(char, C.LINE_NO)            ');
               ADD('                              when B.BID_CLS_CD = ''4'' then C.BID_GRP_CD         ');
               ADD('                              when B.BID_CLS_CD = ''5'' then C.BID_GRP_CD end)    ');
               ADD('ORDER BY C.BID_CLS_CD, C.SEQ_NO                                                   ');
            end;
         with CDS_T.Parameters do
            begin
               ParamByName('I_BID_CLS').Value := stxType.Caption;
               ParamByName('I_DEPT_CD').Value := stxDept.Caption;
               ParamByName('I_YR').Value := sedYear.Text;
               ParamByName('I_SEQ').Value := Trim(edtNum.Text);
               ParamByName('I_BID_SEQ').Value := Trim(edtNum_Bidseq.Text);
            end;
         CDS_T.Active := True;
      end;                                        // with GE3504R0 do END

   if (TBitBtn(Sender).Name = 'bbt_Preview') then
      GE3504R0.QuickRep1.Preview
   else
      GE3504R0.QuickRep1.Print;

   GE3504R0.Free;
end;

procedure TGE3504S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

end.
