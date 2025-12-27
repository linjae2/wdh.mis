{==============================================================================
   화일이름 : GE3501T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 입찰관리 입찰참가원명부 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE3501T0;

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
   ADODB;

type
   TGE3501S0 = class(TForm)
      Panel7: TPanel;
      Panel1: TPanel;
      bbtExit: TBitBtn;
      bbtPrint: TBitBtn;
      bbtPreview: TBitBtn;
      DS1: TDataSource;
      DS2: TDataSource;
      Label30: TLabel;
      Label31: TLabel;
      Label29: TLabel;
      Label28: TLabel;
      sedYear: TSpinEdit;
      stxType: TStaticText;
      stxDept: TStaticText;
      edtNum: TNumEdit;
      Label1: TLabel;
      CDSet1: TADOQuery;
      CDSet2: TADOQuery;
      procedure FormClose(Sender: TObject; var Action: TCloseAction);
      procedure BitBtn1Click(Sender: TObject);
      procedure bbtPreviewClick(Sender: TObject);
      procedure FormCreate(Sender: TObject);
   private
      { Private declarations }
   public
      { Public declarations }
   end;

var
   GE3501S0: TGE3501S0;

implementation

uses GE3501B0,
   DBT2,
   GeFunc,
   DBT0;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}

procedure TGE3501S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE3501S0 := nil;
end;

procedure TGE3501S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE3501S0 := nil;
end;

procedure TGE3501S0.bbtPreviewClick(Sender: TObject);
begin
   if Trim(edtNum.Text) = '0' then
      begin
         ShowMessage('입찰번호를 입력 후 작업하세요!!');
         Exit;
      end;

   // 입찰자료를 읽는다.
   CDSet1.Active := False;
   with CDSet1.SQL do
      begin
         Clear;
         ADD('select    A.APP_VEN_NO        A_APP_VEN_NO,      ');
         ADD('          A.BID_CLS           A_BID_CLS,         ');
         ADD('        	 A.DEPT_CD           A_DEPT_CD,         ');
         ADD('       	 A.YR                A_YR,              ');
         ADD('       	 A.SEQ               A_SEQ,             ');
         ADD('          A.APP_DTE           A_APP_DTE,         ');
         ADD('          A.APP_EVI_MONY      A_APP_EVI_MONY,    ');
         ADD('          A.APP_TOT_MONY      A_APP_TOT_MONY,    ');
         ADD('          B.VENDOR_CD         B_VENDOR_CD,       ');
         ADD('          B.VENDOR_NM         B_VENDOR_NM,       ');
         ADD('          B.PRESI             B_PRESI,           ');
         ADD('          B.ADDR              B_ADDR,            ');
         ADD('          C.CNSLT_NO          A_CNSLT_NO         ');
         ADD('from   GEAPPCCT A, GEVNDIFT B, GEBIDDCT C              ');
         ADD('where  (A.APP_VEN_NO = B.VENDOR_CD)                    ');
         ADD('and    (A.BID_CLS    = C.BID_CLS)                      ');
         ADD('and    (A.DEPT_CD    = C.DEPT_CD)                      ');
         ADD('and    (A.YR         = C.YR)                           ');
         ADD('and    (A.SEQ        = C.SEQ)                          ');
         ADD('and    (A.BID_CLS    = :I_BID_CLS)               ');
         ADD('and    (A.DEPT_CD    = :I_DEPT_CD)               ');
         ADD('and    (A.YR         = :I_YR)                    ');
         ADD('and    (A.SEQ        = convert(integer, :I_SEQ))                    ');
      end;

   with CDSet1.Parameters do
      begin
         ParamByName('I_BID_CLS').Value := stxType.Caption;
         ParamByName('I_DEPT_CD').Value := stxDept.Caption;
         ParamByName('I_YR').Value := sedYear.Text;
         ParamByName('I_SEQ').Value := Trim(edtNum.Text);
      end;                                        // with EP1.SelectRPC.Params do

   CDSet1.Active := True;
   if CDSet1.RecordCount < 1 then
      begin
         ShowMessage('자료가 없습니다. 확인 후 다시 하세요!!');
         Exit;
      end;

   // 품의서 자료를 읽는다.
   CDSet2.Active := False;
   with CDSet2.SQL do
      begin
         Clear;
         ADD(' select 	EXP_NM	                 ');
         ADD('   from                                  ');
         ADD('	GECNSTCT                         ');
         ADD('     where                                  ');
         ADD('        CNSLT_CLS = :I_CNSLT_CLS   ');
         ADD('    and DEPT_CD   = :I_DEPT_CD     ');
         ADD('    and YR        = :I_YR          ');
         ADD('    and SEQ       = convert(integer, :I_SEQ)         ');
      end;
   with CDSet2.Parameters do
      begin
         ParamByName('I_CNSLT_CLS').Value := COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 1, 1);
         ParamByName('I_DEPT_CD').Value := DeleteBar(COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 2, 5));
         ParamByName('I_YR').Value := COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 7, 4);
         ParamByName('I_SEQ').Value := COPY((CDSet1.FieldbyName('A_CNSLT_NO').Value), 11, 4);
      end;                                        // with EP2.SelectRPC.Params do
   CDSet2.Active := True;

   GE3501R0 := TGE3501R0.Create(Application);

   // 버튼 이름을 이용한 것(출력에 click event에 BBPreviewClick로 지정.
   if (TBitBtn(Sender).name = 'bbtPreview') then
      GE3501R0.QuickRep1.Preview
   else
      GE3501R0.QuickRep1.Print;

   GE3501R0.Close;

   CDSet1.Active := False;
   CDSet2.Active := False;
end;

procedure TGE3501S0.FormCreate(Sender: TObject);
begin
   sedYear.Value := StrToInt(FormatDateTime('YYYY', Date));
end;

end.
