{==============================================================================
   화일이름 : GE6314T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 출력관리 약품별 불출 사항 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE6313T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Grids, DBGrids, StdCtrls, ExtCtrls,
  ComCtrls, Buttons, Dialogs, ADODB ;

type
  TGE6313S0 = class(TForm)
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    DS1: TDataSource;
    Panel2: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    btnSearch: TBitBtn;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    DBGrid2: TDBGrid;
    Panel3: TPanel;
    Label2: TLabel;
    St_Mgt_nm: TStaticText;
    edtRec: TEdit;
    Label1: TLabel;
    edMtrCd: TEdit;
    Label3: TLabel;
    CDSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCloseClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure edtRecExit(Sender: TObject);
    procedure CDSet11AfterOpen(DataSet: TDataSet);
    procedure CDSet11BeforeClose(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    is6314 : Boolean;
  end;

var
  GE6313S0: TGE6313S0;

implementation

uses DBT0, GEFunc, GEWait, GE6313B0; //GE6314B0, GE6314T0 

{$R *.DFM}

procedure TGE6313S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;
end;

procedure TGE6313S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE6313S0 := nil;
end;

procedure TGE6313S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6313S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_RETURN) then SelectNext(ActiveControl, True, True);
end;

procedure TGE6313S0.btnPreviewClick(Sender: TObject);
begin
   GE6313R0 := TGE6313R0.Create(Self);

   with GE6313R0 do
   begin
      CDSet1.Close;
       with CDSet1.SQL do begin
          Clear;
          ADD('select    A.TOUT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) TOUT_NO,      ');
          ADD('          A.RECE_DEPT_CD                                    RECE_DEPT_CD, ');
          ADD('          A.SUB_DOC_NO                                      SUB_DOC_NO,   ');
          ADD('          A.TOUT_DTE                                        TOUT_DTE,     ');
          ADD('          A.TOUT_CLS_CD                                     TOUT_CLS_CD,  ');
          ADD('          B.ASSET_CLS                                       ASSET_CLS,    ');
          ADD('          B.MTR_CD                                          MTR_CD,       ');	
          ADD('          B.MTR_SUBCD                                       MTR_SUBCD,    ');
          ADD('          B.QTY                                             QTY,    			 ');
          ADD('          C.MTR_NM_KOR                                      MTR_NM_KOR,   ');
          ADD('          C.MTR_NM_ENG2                                     MTR_NM_ENG2,  ');
          ADD('          C.SZ                                              SZ,           ');
          ADD('          D.UNT                                             UNT           ');
          ADD('from   GEUSDOCT A, GEUSDODT B, GEMTCDIT C, GEUSDSTT D                     ');
          ADD('Where  A.TOUT_CLS     = B.TOUT_CLS                                        ');
          ADD('AND    A.DEPT_CD      = B.DEPT_CD                                         ');
          ADD('AND    A.YR           = B.YR                                              ');
          ADD('AND    A.SEQ          = B.SEQ                                             ');
          ADD('AND    A.DEPT_CD      = ''SVPHC''                                         ');
          ADD('AND    A.TOUT_DTE     between '''+FormatDateTime('yyyy-mm-dd', Dtp_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', Dtp_T.Date)+'''                       ');
          ADD('AND    A.RECE_DEPT_CD = isnull('''+edtRec.Text+''', A.RECE_DEPT_CD)       ');
          ADD('AND    B.MTR_CD       = isnull('''+edMtrCd.Text+''', B.MTR_CD)            ');
          ADD('AND    B.ASSET_CLS    = C.ASSET_CLS                                       ');
          ADD('AND    B.MTR_CD       = C.MTR_CD                                          ');
          ADD('AND    B.MTR_SUBCD    = C.MTR_SUBCD                                       ');
          ADD('AND    C.SELF_PROD_CD = ''Y''                                             ');
          ADD('AND    C.BUY_REQ_YN   = ''Y''                                             ');
          ADD('AND    C.ASSET_CLS    = D.ASSET_CLS                                       ');
          ADD('AND    C.MTR_CD       = D.MTR_CD                                          ');
          ADD('AND    C.MTR_SUBCD    = D.MTR_SUBCD                                       ');
          ADD('AND    D.USE_DEPT_CD  = ''SVPHC''                                         ');
//2005-01-15          ADD('AND    C.MGT_DEPT     = D.MANA_DEPT_CD                                    ');
          ADD('Order  By B.MTR_CD, A.TOUT_DTE, A.SEQ, A.RECE_DEPT_CD                     ');
//      ParamByName('I_DTE_F').Value   := FormatDateTime('yyyy-mm-dd', Dtp_F.Date);
//      ParamByName('I_DTE_T').Value   := FormatDateTime('yyyy-mm-dd', Dtp_T.Date);
//      ParamByName('R_DEPT_CD').Value := edtRec.Text;
//      ParamByName('I_MTR_CD').Value  := edMtrCd.Text;
      end;
      CDSet1.Open;

      QRLabel4.Caption  := '출력기간 : ' + DateToStr(DTP_F.Date)
                         + ' ~ '         + DateToStr(DTP_T.Date);
      QRLabel15.Caption := '부 서 명 : ' + St_Mgt_nm.Caption;

      if (TBitBtn(Sender).Name = 'btnPreview') then QuickRep1.PreviewModal
                                               else QuickRep1.Print;

      CDSet1.Close;

      Free;
   end;
end;

procedure TGE6313S0.btnSearchClick(Sender: TObject);
begin
   if (edtRec.Text = '') or (St_Mgt_nm.Caption = '') then
      begin
         ShowMessage('부서코드가 없습니다, 확인 후 다시 하세요!!');
         Exit;
      end;

   ShowWait(1, Self);
   Application.ProcessMessages;

   CDSet1.Close;
   with CDSet1.SQL do begin
   		Clear;
      ADD('select    A.TOUT_CLS||''-''||A.DEPT_CD||''-''||A.YR||''-''||convert(char, A.SEQ) TOUT_NO,      ');
      ADD('          A.RECE_DEPT_CD                                    RECE_DEPT_CD, ');
      ADD('          A.SUB_DOC_NO                                      SUB_DOC_NO,   ');
      ADD('          A.TOUT_DTE                                        TOUT_DTE,     ');
      ADD('          A.TOUT_CLS_CD                                     TOUT_CLS_CD,  ');
      ADD('          B.ASSET_CLS                                       ASSET_CLS,    ');
      ADD('          B.MTR_CD                                          MTR_CD,       ');	
      ADD('          B.MTR_SUBCD                                       MTR_SUBCD,    ');
      ADD('          B.QTY                                             QTY,    			 ');
      ADD('          C.MTR_NM_KOR                                      MTR_NM_KOR,   ');
      ADD('          C.MTR_NM_ENG2                                     MTR_NM_ENG2,  ');
      ADD('          C.SZ                                              SZ,           ');
      ADD('          D.UNT                                             UNT           ');
      ADD('from   GEUSDOCT A, GEUSDODT B, GEMTCDIT C, GEUSDSTT D                     ');
      ADD('Where  A.TOUT_CLS     = B.TOUT_CLS                                        ');
      ADD('AND    A.DEPT_CD      = B.DEPT_CD                                         ');
      ADD('AND    A.YR           = B.YR                                              ');
      ADD('AND    A.SEQ          = B.SEQ                                             ');
      ADD('AND    A.DEPT_CD      = ''SVPHC''                                          ');
      ADD('AND    A.TOUT_DTE     between '''+FormatDateTime('yyyy-mm-dd', Dtp_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', Dtp_T.Date)+'''                       ');
      ADD('AND    A.RECE_DEPT_CD = isnull('''+edtRec.Text+''', A.RECE_DEPT_CD)                ');
      ADD('AND    B.MTR_CD       = isnull('''+edMtrCd.Text+''', B.MTR_CD)                       ');
      ADD('AND    B.ASSET_CLS    = C.ASSET_CLS                                       ');
      ADD('AND    B.MTR_CD       = C.MTR_CD                                          ');
      ADD('AND    B.MTR_SUBCD    = C.MTR_SUBCD                                       ');
      ADD('AND    C.SELF_PROD_CD = ''Y''                                               ');
      ADD('AND    C.BUY_REQ_YN   = ''Y''                                               ');
      ADD('AND    C.ASSET_CLS    = D.ASSET_CLS                                       ');
      ADD('AND    C.MTR_CD       = D.MTR_CD                                          ');
      ADD('AND    C.MTR_SUBCD    = D.MTR_SUBCD                                       ');
      ADD('AND    D.USE_DEPT_CD  = ''SVPHC''                                           ');
//2005-01-15      ADD('AND    C.MGT_DEPT     = D.MANA_DEPT_CD                                    ');
      ADD('Order  By B.MTR_CD, A.TOUT_DTE, A.SEQ, A.RECE_DEPT_CD                     ');
//      ParamByName('I_DTE_F').Value   := FormatDateTime('yyyy-mm-dd', Dtp_F.Date);
//      ParamByName('I_DTE_T').Value   := FormatDateTime('yyyy-mm-dd', Dtp_T.Date);
//      ParamByName('R_DEPT_CD').Value := edtRec.Text;
//      ParamByName('I_MTR_CD').Value  := edMtrCd.Text;
   end;
   CDSet1.Open;

   if CDSet1.RecordCount < 1 then
      begin
         HideWait(Self);
         Showmessage('해당 조건에 자료가 없습니다, 확인 후 다시 하세요!!');
         Exit;
      end;

   HideWait(Self);
end;

procedure TGE6313S0.edtRecExit(Sender: TObject);
begin
   St_Mgt_nm.Caption := GetDeptNm(edtRec.Text);
end;

procedure TGE6313S0.CDSet11AfterOpen(DataSet: TDataSet);
begin
   btnPrint.Enabled   := (CDSet1.RecordCount > 0);
   btnPreview.Enabled := btnPrint.Enabled;
end;

procedure TGE6313S0.CDSet11BeforeClose(DataSet: TDataSet);
begin
   btnPrint.Enabled   := False;
   btnPreview.Enabled := False;
end;

end.
