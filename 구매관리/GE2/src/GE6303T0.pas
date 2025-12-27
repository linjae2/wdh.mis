//--------------------------------------------------------------------------------//
//  Form Id     :  GE6303S0
//  Description : 제제 생산 품목별 월일별 생산내역 출력지시 내역 출력
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 26
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE6303T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,     QRCTRLS, ADODB ;

type
  TGE6303S0 = class(TForm)
    Panel1: TPanel;
    btnPrint: TBitBtn;
    btnPreview: TBitBtn;
    BitBtn9: TBitBtn;
    DS1: TDataSource;
    Panel2: TPanel;
    Label6: TLabel;
    Label7: TLabel;
    Label2: TLabel;
    Bbt_Srch: TBitBtn;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    edtCd: TEdit;
    edtSub: TEdit;
    DBGrid1: TDBGrid;
    DBEdit1: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    Label1: TLabel;
    Label13: TLabel;
    Label3: TLabel;
    CDSet1: TADOQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Bbt_SrchClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure BitBtn9Click(Sender: TObject);
    procedure edtCdChange(Sender: TObject);
    procedure CDSet12AfterOpen(DataSet: TDataSet);
    procedure CDSet12BeforeClose(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE6303S0: TGE6303S0;

implementation

uses
   GE6303B0, DBT0, GEFunc, GEWait, DBT1;

{$R *.DFM}

procedure TGE6303S0.FormCreate(Sender: TObject);
begin
   DTP_F.Date := Date;
   DTP_T.Date := Date;
end;

procedure TGE6303S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE6303S0 := nil;
end;

procedure TGE6303S0.BitBtn9Click(Sender: TObject);
begin
   Close;
end;

procedure TGE6303S0.btnPreviewClick(Sender: TObject);
begin
   GE6303R0 := TGE6303R0.Create(Application);

   GE6303R0.QRLabel4.Caption := '출력기간 : ' + FormatDateTime('yyyy-mm-dd', DTP_F.Date) +
                                        ' ~ ' + FormatDateTime('yyyy-mm-dd', DTP_T.Date);

   if (TBitBtn(Sender).Name = 'btnPreview') then GE6303R0.QuickRep1.PreviewModal
                                            else GE6303R0.QuickRep1.Print;

   GE6303R0.Free;
end;

procedure TGE6303S0.Bbt_SrchClick(Sender: TObject);
begin
   if edtCd.Text = '' then
      begin
         Showmessage('제제코드를 입력 후 작업 하세요!!');
         Exit;
      end;

   ShowWait(1, Self);
   Application.ProcessMessages;

   with CDSet1 do begin
      Close;
      with SQL do begin
      	Clear;
        ADD('select distinct                                                                     ');
        ADD('	   B.PROD_CLS || ''-'' || B.DEPT_CD || ''-'' || B.YR || ''-'' || convert(char, B.SEQ) PRODNUM,   ');
        ADD('	   B.ASSET_CLS           B_ASSET_CLS,                                                       ');
        ADD('	   B.PROD_ODR_CD         B_PROD_ODR_CD,                                                     ');
        ADD('	   B.PROD_ODR_SUBCD      B_PROD_ODR_SUBCD,                                                  ');
        ADD('	   B.PROD_DTE            B_PROD_DTE,                                                        ');
        ADD('	   B.REAL_PROD           B_REAL_PROD,                                                 ');
        ADD('	   C.MTR_NM_KOR          C_MTR_NM_KOR,                                                      ');
        ADD('	   C.SZ                  C_SZ,                                                              ');
        ADD('	   D.UNT                 D_UNT                                                              ');
        ADD('From	GEPDTBST A, GEPDTORT B, GEMTCDIT C, GEUSDSTT D                              ');
        ADD('where	A.PROD_ASSET_CLS = ''1''                                               ');
        ADD('  and	A.PROD_CD        = '''+edtCd.Text+'''                                                  ');
        ADD('  and	A.PROD_MTR_SUBCD = '''+edtSub.Text+'''                                               ');
        ADD('  and	B.ASSET_CLS      = A.PROD_ASSET_CLS                                         ');
        ADD('  and	B.PROD_ODR_CD    = A.PROD_CD                                                ');
        ADD('  and	B.PROD_ODR_SUBCD = A.PROD_MTR_SUBCD                                         ');
        ADD('  and	B.PROD_DTE between '''+FormatDateTime('yyyy-mm-dd', DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''                                 ');
        ADD('  and	C.ASSET_CLS      = B.ASSET_CLS                                              ');
        ADD('  and	C.MTR_CD         = B.PROD_ODR_CD                                            ');
        ADD('  and	C.MTR_SUBCD      = B.PROD_ODR_SUBCD                                         ');
        ADD('  and	D.USE_DEPT_CD    = '''+s_DeptCd+'''                                                ');
        ADD('  and	D.ASSET_CLS      = B.ASSET_CLS                                              ');
        ADD('  and	D.MTR_CD         = B.PROD_ODR_CD                                            ');
        ADD('  and	D.MTR_SUBCD      = B.PROD_ODR_SUBCD                                         ');
        ADD(' order by  B_PROD_DTE, PRODNUM  													   ');
      end;
{      ParamByName('ASSET_CLS').Value := '1';
      ParamByName('MTR_CD').Value    := edtCd.Text;
      ParamByName('MTR_SUBCD').Value := edtSub.Text;
      ParamByName('DTE_F').Value     := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
      ParamByName('DTE_T').Value     := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
      ParamByName('USE_DEPT').Value  := uInfo.s_DeptCd;}
      Open;
   end;
//   CDSet1.IndexFieldNames := 'B_PROD_DTE;PRODNUM';
   
   HideWait(Self);
end;

procedure TGE6303S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
   if (Key = VK_Return) then SelectNext(ActiveControl, True, True);
end;

procedure TGE6303S0.edtCdChange(Sender: TObject);
begin
   edtSub.Text := '01';
end;

procedure TGE6303S0.CDSet12AfterOpen(DataSet: TDataSet);
begin
   btnPrint.Enabled   := (CDSet1.RecordCount > 0);
   btnPreview.Enabled := btnPrint.Enabled;
end;

procedure TGE6303S0.CDSet12BeforeClose(DataSet: TDataSet);
begin
   btnPrint.Enabled   := False;
   btnPreview.Enabled := False;
end;

end.
