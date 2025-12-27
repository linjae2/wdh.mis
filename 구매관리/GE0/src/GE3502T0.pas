{==============================================================================
   화일이름 : GE3502T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 권혁준
   화일설명 : 구매/재고 구매관리 입찰업체 입찰조서 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3502T0;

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
   NumEdit,
   Spin,
   ADODB;

type
   TGE3502S0 = class(TForm)
      Panel1: TPanel;
      bbt_Print: TBitBtn;
      bbt_Exit: TBitBtn;
      bbtPreview: TBitBtn;
      Label30: TLabel;
      Label31: TLabel;
      Label29: TLabel;
      Label28: TLabel;
      Label1: TLabel;
      sedYear: TSpinEdit;
      stxType: TStaticText;
      stxDept: TStaticText;
      edtNum: TNumEdit;
      DS1: TDataSource;
      DS2: TDataSource;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure bbt_ExitClick(Sender: TObject);
      procedure bbtPreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3502S0: TGE3502S0;

implementation

uses GE3502B0,
   GeFunc,
   DBT0;

{$R *.DFM}

procedure TGE3502S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3502S0 := nil;
end;

procedure TGE3502S0.bbt_ExitClick(Sender: TObject);
begin
   Close;
end;

procedure TGE3502S0.bbtPreviewClick(Sender: TObject);
begin                                             // 입찰자료를 읽는다.
   CDSet1.Active := False;
   with CDSet1.SQL do
      begin
         Clear;
         ADD('select    A.APP_VEN_NO        A_APP_VEN_NO,     ');
         ADD('          A.BID_CLS           A_BID_CLS,        ');
         ADD('        	A.DEPT_CD           A_DEPT_CD,  ');
         ADD('       	A.YR                A_YR,               ');
         ADD('       	A.SEQ               A_SEQ,              ');
         ADD('          A.APP_DTE           A_APP_DTE,        ');
         ADD('          A.APP_EVI_MONY      A_APP_EVI_MONY,   ');
         ADD('          A.APP_TOT_MONY      A_APP_TOT_MONY,   ');
         ADD('          B.VENDOR_CD         B_VENDOR_CD,      ');
         ADD('          B.VENDOR_NM         B_VENDOR_NM,      ');
         ADD('          B.PRESI             B_PRESI,          ');
         ADD('          B.ADDR              B_ADDR,           ');
         ADD('          C.CNSLT_NO          A_CNSLT_NO        ');
         ADD('from   GEAPPCCT A, GEVNDIFT B, GEBIDDCT C       ');
         ADD('where  (A.APP_VEN_NO = B.VENDOR_CD)             ');
         ADD('and    (A.BID_CLS    = C.BID_CLS)               ');
         ADD('and    (A.DEPT_CD    = C.DEPT_CD)               ');
         ADD('and    (A.YR         = C.YR)                    ');
         ADD('and    (A.SEQ        = C.SEQ)                   ');
         ADD('and    (A.BID_CLS    = :I_BID_CLS)              ');
         ADD('and    (A.DEPT_CD    = :I_DEPT_CD)              ');
         ADD('and    (A.YR         = :I_YR)                   ');
         ADD('and    (A.SEQ        = convert(integer, :I_SEQ))                  ');
      end;
   with CDSet1.Parameters do
      begin
         ParamByName('I_BID_CLS').Value := stxType.Caption;
         ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         ParamByName('I_YR').Value := sedYear.Text;
         ParamByName('I_SEQ').Value := Trim(edtNum.Text);
      end;                                        // with EP1.SelectRPC.Params do
   CDSet1.Active := True;

   // 품의서 자료를 읽는다.
   CDSet2.Active := False;
   with CDSet2.SQL do
      begin
         Clear;
         ADD(' select 	EXP_NM	           			               ');
         ADD('   from                                         ');
         ADD('	GECNSTCT                  			               ');
         ADD('  where                                         ');
         ADD('        CNSLT_CLS = :I_CNSLT_CLS                ');
         ADD('    and DEPT_CD   = :I_DEPT_CD                  ');
         ADD('    and YR        = :I_YR                       ');
         ADD('    and SEQ       = convert(integer, :I_SEQ)    ');
      end;
   with CDSet2.Parameters do
      begin
         ParamByName('I_CNSLT_CLS').Value := COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 1, 1);
         ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 2, 5));
         ParamByName('I_YR').Value := COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 7, 4);
         ParamByName('I_SEQ').Value := COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 11, 4);
      end;                                        // with EP2.SelectRPC.Params do
   CDSet2.Active := True;

   GE3502R0 := TGE3502R0.Create(Application);

   // 버튼 이름을 이용한 것(출력에 click event에 BBPreviewClick로 지정.
   if (TBitBtn(Sender).name = 'bbtPreview') then
      GE3502R0.QuickRep1.Preview
   else
      GE3502R0.QuickRep1.Print;

   GE3502R0.Close;

   CDSet1.Active := False;
   CDSet2.Active := False;
end;

procedure TGE3502S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

end.
