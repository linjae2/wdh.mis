{==============================================================================
   화일이름 : GE6314T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 제제 출력관리 약품별 불출 사항 출력
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE6314T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Db,
      Grids, DBGrids, StdCtrls, ExtCtrls,
  ComCtrls, Buttons,     ADODB;

type
  TGE6314S0 = class(TForm)
    Panel1: TPanel;
    btnClose: TBitBtn;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    DS2: TDataSource;
    DS1: TDataSource;
    Panel2: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    btnSearch: TBitBtn;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Panel_MtrCd: TPanel;
    Label1: TLabel;
    edtCd: TEdit;
    edtSub: TEdit;
    DBGrid2: TDBGrid;
    Splitter1: TSplitter;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    CDSet1: TADOQuery;
    CDSet2: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCloseClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnSearchClick(Sender: TObject);
    procedure DS1DataChange(Sender: TObject; Field: TField);
    procedure edtRecExit(Sender: TObject);
    procedure CDSet12AfterOpen(DataSet: TDataSet);
    procedure CDSet12BeforeClose(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    is6314 : Boolean;
  end;

var
  GE6314S0: TGE6314S0;

implementation

uses GE6314B0, DBT0, GEFunc, GEWait, DBT1;

{$R *.DFM}

procedure TGE6314S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;
end;

procedure TGE6314S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action   := caFree;
   GE6314S0 := nil;
end;

procedure TGE6314S0.btnCloseClick(Sender: TObject);
begin
   Close;
end;

procedure TGE6314S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_RETURN) then SelectNext(ActiveControl, True, True);
end;

procedure TGE6314S0.btnPreviewClick(Sender: TObject);
begin
   GE6314R0 := TGE6314R0.Create(Self);

   GE6314R0.QRLabel4.Caption := '출력기간 : '
                              + DateToStr(DTP_F.Date)
                              + ' ~ '
                              + DateToStr(DTP_T.Date);

   if (TBitBtn(Sender).Name = 'btnPreview') then GE6314R0.QuickRep1.PreviewModal
                                            else GE6314R0.QuickRep1.Print;

   GE6314R0.Free;
end;

procedure TGE6314S0.btnSearchClick(Sender: TObject);
begin
   ShowWait(1, Self);
   Application.ProcessMessages;

   CDSet1.Close;
   with CDSet1.SQL do begin
   	Clear;
      ADD('select distinct                             ');
      ADD('          A.ASSET_CLS       A_ASSET_CLS,                ');
      ADD('          A.MTR_CD          A_MTR_CD,                   ');
      ADD('          A.MTR_SUBCD       A_MTR_SUBCD,                ');
      ADD('          A.MTR_NM_KOR      A_MTR_NM_KOR,               ');
      ADD('          A.SZ              A_SZ,                       ');
      ADD('          B.UNT             B_UNT,                      ');
      ADD('          B.CONV_UNT         B_CONV_UNT                  ');
      ADD('from   GEMTCDIT A, GEUSDSTT B               ');
      ADD('where  A.ASSET_CLS      = ''1''        ');
      ADD('and    A.MTR_CD         like '''+edtCd.Text+''' + ''%''   ');
      ADD('and    A.MTR_SUBCD      like '''+edtSub.Text+''' + ''%''            ');
      ADD('and    B.USE_DEPT_CD    = '''+s_DeptCd+'''         ');
      ADD('and    B.ASSET_CLS      = A.ASSET_CLS       ');
      ADD('and    B.MTR_CD         = A.MTR_CD          ');
      ADD('and    B.MTR_SUBCD      = A.MTR_SUBCD       ');	
      ADD('and    A.BUY_REQ_YN     = ''Y''               ');
      ADD('and    A.SELF_PROD_CD   = ''Y''               ');
      ADD(' order by A_MTR_CD              ');
//      ParamByName('ASSET_CLS').Value      := '1';
//      ParamByName('PROD_ODR_CD').Value    := edtCd.Text  + '%';
//      ParamByName('PROD_ODR_SUBCD').Value := edtSub.Text + '%';
//      ParamByName('USE_DEPT').Value       := s_DeptCd;
   end;
   CDSet1.Open;
//   CDSet1.IndexFieldNames := 'A_MTR_CD';

   HideWait(Self);
end;

procedure TGE6314S0.DS1DataChange(Sender: TObject; Field: TField);
begin
   CDSet2.Close;
   with CDSet2.SQL do begin
   	Clear;
      ADD(' select distinct                                     ');
      ADD('          A.RECE_DEPT_CD     A_RECE_DEPT_CD,           ');
      ADD('          A.TOUT_DTE         A_TOUT_DTE,               ');
      ADD('          B.ASSET_CLS        B_ASSET_CLS,              ');
      ADD('          B.MTR_CD           B_MTR_CD,                 ');
      ADD('          B.MTR_SUBCD        B_MTR_SUBCD,              ');
      ADD('          B.QTY              B_QTY,                    ');
      ADD('          C.DEPT_NM          C_DEPT_NM                 ');
      ADD(' from   GEUSDOCT A, GEUSDODT B, CCDEPART C           ');
      ADD(' where  A.TOUT_DTE          between '''+FormatDateTime('yyyy-mm-dd', Dtp_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', Dtp_T.Date)+''' ');
      ADD(' and    A.RECE_DEPT_CD      like ''%''                ');
      ADD(' and    B.TOUT_CLS          = A.TOUT_CLS              ');
      ADD(' and    B.DEPT_CD           = A.DEPT_CD               ');
      ADD(' and    B.YR                = A.YR                    ');
      ADD(' and    B.SEQ               = A.SEQ                   ');
      ADD(' and    B.ASSET_CLS         = '''+CDSet1.FieldByName('A_ASSET_CLS').AsString+'''              ');
      ADD(' and    B.MTR_CD            = '''+CDSet1.FieldByName('A_MTR_CD').AsString+'''                 ');
      ADD(' and    B.MTR_SUBCD         = '''+CDSet1.FieldByName('A_MTR_SUBCD').AsString+'''              ');
      ADD(' and    C.DEPT_CD           =* A.RECE_DEPT_CD         ');
      ADD(' order by A_TOUT_DTE        ');
//      ParamByName('DTE_F').Value     := FormatDateTime('yyyy-mm-dd', Dtp_F.Date);
//      ParamByName('DTE_T').Value     := FormatDateTime('yyyy-mm-dd', Dtp_T.Date);
//      ParamByName('RECE_DEPT').Value := '%';
//      ParamByName('ASSET_CLS').Value := FieldByName('A_ASSET_CLS').AsString;
//      ParamByName('MTR_CD').Value    := FieldByName('A_MTR_CD').AsString;
//      ParamByName('MTR_SUBCD').Value := FieldByName('A_MTR_SUBCD').AsString;
   end;
   CDSet2.Open;
//   CDSet2.IndexFieldNames := 'A_TOUT_DTE';
end;

procedure TGE6314S0.edtRecExit(Sender: TObject);
begin
//   St_Mgt_nm.Caption := GetDeptNm(edtRec.Text);
end;

procedure TGE6314S0.CDSet12AfterOpen(DataSet: TDataSet);
begin
   btnPrint.Enabled   := (CDSet1.RecordCount > 0);
   btnPreview.Enabled := btnPrint.Enabled;
end;

procedure TGE6314S0.CDSet12BeforeClose(DataSet: TDataSet);
begin
   btnPrint.Enabled   := False;
   btnPreview.Enabled := False;
end;

end.
