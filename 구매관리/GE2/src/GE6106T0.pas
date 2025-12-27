{==============================================================================
   화일이름 : GE6106T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 생산관리 제제원가 조회(제제가 원료원가 세부 조회)
   수정이력 :
              수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE6106T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, Spin,     ADODB ;

type
  TGE6106S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    Label12: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    DBGrid1: TDBGrid;
    Panel2: TPanel;
    bbtFind: TBitBtn;
    DBGrid2: TDBGrid;
    Splitter1: TSplitter;
    DS_6106: TDataSource;
    DS_6106T: TDataSource;
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    Label1: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label6: TLabel;
    DBMemo1: TDBMemo;
    DBMemo2: TDBMemo;
    Label2: TLabel;
    Label3: TLabel;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    edWonga: TEdit;
    CDS_6106: TADOQuery;
    CDS_6106T: TADOQuery;
    CDS_6106TASSET_CLS: TStringField;
    CDS_6106TMTR_CD: TStringField;
    CDS_6106TMTR_SUBCD: TStringField;
    CDS_6106TMTR_NM_KOR: TStringField;
    CDS_6106TMTR_NM_ENG2: TStringField;
    CDS_6106TSZ: TStringField;
    CDS_6106TCONV_UNT: TStringField;
    CDS_6106TCONV_QTY: TFloatField;
    CDS_6106TUNT: TStringField;
    CDS_6106TLST_M_PRC: TFloatField;
    CDS_6106TLST_U_PRC: TFloatField;
    CDS_6106TBASIC_USE: TFloatField;
    CDS_6106TV_WON_GA: TFloatField;
    CDS_6106TVENDOR_CD: TStringField;
    CDS_6106TMAKER_CD: TStringField;
    CDS_6106TLST_CONT_DTE: TStringField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure bbtFindClick(Sender: TObject);
    procedure DS_6106DataChange(Sender: TObject; Field: TField);
    procedure btnPreviewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE6106S0: TGE6106S0;

implementation

uses DBT0, GEFunc, GE6106B0;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE6106S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   CDS_6106.Close;
   CDS_6106T.Close;

   Action := caFree;
   GE6106S0 := nil;
end;

procedure TGE6106S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE6106S0 := nil;
end;

procedure TGE6106S0.bbtFindClick(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   CDS_6106.Close;
   with CDS_6106.SQL do begin
   	Clear;
    ADD('select    A.ASSET_CLS            ASSET_CLS,      ');
    ADD('          A.PROD_CD              PROD_CD,        ');
    ADD('          A.PROD_MTR_SUBCD       PROD_MTR_SUBCD, ');
    ADD('          B.MTR_NM_KOR           MTR_NM_KOR,     ');
    ADD('          B.MTR_NM_ENG2          MTR_NM_ENG2,    ');
    ADD('          B.SZ                   SZ,             ');
    ADD('          B.UNT                  UNT,            ');
    ADD('          A.PROD_SZE             PROD_SZE,       ');
    ADD('          A.PROD_MAKE_WAY        PROD_MAKE_WAY,  ');
    ADD('          A.PROD_AVAR            PROD_AVAR,      ');
    ADD('          A.REM                  REM             ');
    ADD('from   GEPDTBMT A, GEMTCDIT B                    ');
    ADD('WHERE  A.ASSET_CLS      = B.ASSET_CLS            ');
    ADD('AND    A.PROD_CD        = B.MTR_CD               ');
    ADD('AND    A.PROD_MTR_SUBCD = B.MTR_SUBCD            ');
    ADD('AND    B.BUY_REQ_YN     = ''Y''                  ');
    ADD('AND    B.SELF_PROD_CD   = ''Y''                  ');
    ADD(' order by PROD_CD                                ');
   end;
   CDS_6106.Open;
//   CDS_6106.IndexFieldNames := 'PROD_CD';

   if CDS_6106.RecordCount < 1 then
      begin
         btnPrint.Enabled   := False;
         btnPreview.Enabled := False;
         Showmessage('자료가 없습니다, 확인 후 다시 하세요!!');
      end
   else
      begin
         btnPrint.Enabled   := True;
         btnPreview.Enabled := True;
      end;

   CDS_6106.First;

   HideWait(Self);
end;

procedure TGE6106S0.DS_6106DataChange(Sender: TObject; Field: TField);
var sum : double;
begin
   CDS_6106T.Close;
   with CDS_6106T.SQL do  begin
   	Clear;
    ADD('select    A.RAW_ASSET_CLS                           ASSET_CLS,       ');
    ADD('          A.RAW_MTR_CD                              MTR_CD,          ');
    ADD('          A.RAW_MTR_SUBCD                           MTR_SUBCD,       ');
    ADD('          B.MTR_NM_KOR                              MTR_NM_KOR,      ');
    ADD('          B.MTR_NM_ENG2                             MTR_NM_ENG2,     ');
    ADD('          B.SZ                                      SZ,              ');
    ADD('          C.CONV_UNT                                CONV_UNT,        ');
    ADD('        C.CONV_QTY                                CONV_QTY,  ');
    ADD('          C.UNT                                     UNT,             ');
    ADD('        B.LST_PRC                                 LST_M_PRC, ');
    ADD('        (B.LST_PRC / C.CONV_QTY)                  LST_U_PRC, ');
    ADD('        A.BASIC_USE                               BASIC_USE, ');
    ADD('        ((B.LST_PRC / C.CONV_QTY) * A.BASIC_USE)  V_WON_GA,  ');
    ADD('          B.VENDOR_CD                               VENDOR_CD,       ');
    ADD('          B.MAKER_CD                                MAKER_CD,        ');
    ADD('          B.LST_CONT_DTE                            LST_CONT_DTE     ');
    ADD('from   GEPDTBST A, GEMTCDIT B, GEUSDSTT C                            ');
    ADD('where  B.ASSET_CLS           = A.RAW_ASSET_CLS                       ');
    ADD('and    B.MTR_CD              = A.RAW_MTR_CD                          ');
    ADD('and    B.MTR_SUBCD           = A.RAW_MTR_SUBCD                       ');
    ADD('and    B.BUY_REQ_YN          = ''Y''                                   ');
    ADD('and    C.ASSET_CLS           = B.ASSET_CLS                           ');
    ADD('and    C.MTR_CD              = B.MTR_CD                              ');
    ADD('and    C.MTR_SUBCD           = B.MTR_SUBCD                           ');
    ADD('and    C.USE_DEPT_CD         = ''PHMAM''                               ');
    ADD('and    A.PROD_ASSET_CLS      = '''+CDS_6106.FieldByName('ASSET_CLS').AsString+'''                          ');
    ADD('and    A.PROD_CD             = '''+CDS_6106.FieldByName('PROD_CD').AsString+'''                             ');
    ADD('and    A.PROD_MTR_SUBCD      = '''+CDS_6106.FieldByName('PROD_MTR_SUBCD').AsString+'''                          ');
//      ParamByName('I_ASSET_CLS').Value := CDS_6106.FieldByName('ASSET_CLS').AsString;
//      ParamByName('I_MTR_CD').Value    := CDS_6106.FieldByName('PROD_CD').AsString;
//      ParamByName('I_MTR_SUBCD').Value := CDS_6106.FieldByName('PROD_MTR_SUBCD').AsString;
   end;
   CDS_6106T.Open;

   sum := 0;
   with CDS_6106T do
   begin
      First;
      while not Eof do
      begin
         sum := sum + CDS_6106T.FieldByName('V_WON_GA').AsFloat;

         Next;
      end;
      edWonga.Text := FloatToStr(sum);
   end;

end;

procedure TGE6106S0.btnPreviewClick(Sender: TObject);
begin
   GE6106R0 := TGE6106R0.Create(Self);

   GE6106R0.QRL_MtrCd.Caption  := '제제코드 : '
                                + CDS_6106.FieldByName('PROD_CD').AsString;
   GE6106R0.QRL_MtrNm.Caption  := '제 제 명 : '
                                + CDS_6106.FieldByName('MTR_NM_ENG2').AsString;
   GE6106R0.QRL_MtrSz.Caption  := '규 격 : '
                                + CDS_6106.FieldByName('SZ').AsString;
   GE6106R0.QRL_MtrUnt.Caption := '단위 : '
                                + CDS_6106.FieldByName('UNT').AsString;
   GE6106R0.QRL_Sum.Caption    := edWonga.Text;

   if (TBitBtn(Sender).Name = 'btnPreview') then GE6106R0.QuickRep1.PreviewModal
                                            else GE6106R0.QuickRep1.Print;

   GE6106R0.Free;
end;

end.
