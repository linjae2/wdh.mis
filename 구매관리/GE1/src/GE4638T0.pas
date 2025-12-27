{==============================================================================
   화일이름 : GE4638T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고출력관리 방사선과 수가코드 구입가별 입고현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4638T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask;

type
  TGE4638S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    DTP_F: TDateTimePicker;
    StaticText1: TStaticText;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    RadioGroup1: TRadioGroup;
    Label11: TLabel;
    Label2: TLabel;
    Panel2: TPanel;
    Label3: TLabel;
    Edit1: TEdit;
    Label6: TLabel;
    Edit2: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4638S0: TGE4638S0;

implementation

uses GE4638B0, DBT9, GeFunc, GeWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4638S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4638S0 := nil;
end;

procedure TGE4638S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4638S0 := nil;
end;

procedure TGE4638S0.Bbt_PreviewClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  if (Edit1.Text <> '') and (Edit2.Text = '' ) then Edit2.Text := Edit1.Text;

  GE4638R0 := TGE4638R0.Create(Application);
  with GE4638R0 do begin
    CDSet_4638.Active := False;

    with CDSet_4638.SQL do begin
    	Clear;
      ADD(' select 	                                                               ');
      ADD('	   MAX(C.FEECD)        FEECD,                                          ');
      ADD('	   C.ASSET_CLS         ASSET_CLS,                                      ');
      ADD('	   C.MTR_CD            MTR_CD,                                         ');
      ADD('	   C.MTR_SUBCD         MTR_SUBCD,                                      ');
      ADD('	   MAX(C.MTR_NM_KOR)   MTR_NM_KOR,                                     ');
      ADD('	   MAX(C.MTR_NM_ENG2)  MTR_NM_ENG2,                                    ');
      ADD('	   MAX(C.SZ)           SZ,                                             ');
      ADD('	   MAX(isnull(A.PRC,0))   PRC,                                         ');
      ADD('	   SUM(isnull(A.QTY,0))   QTY,                                         ');
      ADD('	   MAX(B.PUTIN_DTE)    PUTIN_DTE,                                      ');
      ADD('	   MAX(C.SUGA_DTE)     SUGA_DTE,                                       ');
      ADD('	   MAX(C.EDI_NO)       EDI_NO                                          ');
      ADD('	 from                                                                  ');
      ADD('	GEMDPIDT A, GEMDPICT B, GEMTCDIT C                                     ');
      ADD('  Where A.PUTIN_CLS  = B.PUTIN_CLS                                             ');
      ADD('   And  A.DEPT_CD    = B.DEPT_CD                                               ');
      ADD('   And  A.YR         = B.YR                                                    ');
      ADD('   And  A.SEQ        = B.SEQ                                                   ');
      ADD('   And  A.ASSET_CLS  = C.ASSET_CLS                                             ');
      ADD('   And  A.MTR_CD     = C.MTR_CD                                                ');
      ADD('   And  A.MTR_SUBCD  = C.MTR_SUBCD                                             ');
      ADD('   And  C.BUY_REQ_YN = ''Y''                                                   ');
      ADD('   AND  B.DEPT_CD    = '''+combx_MgtDept.Text+'''                              ');
      ADD('   And  B.PUTIN_DTE  BETWEEN '''+FormatDateTime('yyyy-mm-dd', DTP_F.Date)+''' AND '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''                     ');
      	if (Trim(EDIT1.Text) <> '') and (Trim(EDIT2.Text) <> '') then
	      ADD('   AND  C.FEECD between isnull('''+EDIT1.TEXT+''', C.FEECD) and isnull('''+EDIT2.TEXT+''', C.FEECD)');
      ADD('   GROUP BY C.ASSET_CLS, C.MTR_CD, C.MTR_SUBCD                                 ');
      ADD('   ORDER BY FEECD                                 ');

//      ParamByName('I_DEPT_CD').value   := combx_MgtDept.Text;
//      ParamByName('PUTIN_DTE_F').value := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
//      ParamByName('PUTIN_DTE_T').value := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
//      ParamByName('FEECD_F').value     := EDIT1.TEXT;
//      ParamByName('FEECD_T').value     := EDIT2.TEXT;
    end;
    CDSet_4638.Active := True;

//    CDSet_4638.IndexFieldNames := 'FEECD';
  end;

  HideWait;

   // 미리보기 버튼 클릭...
   if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4638R0.QuickRep1.PreviewModal
                                           else GE4638R0.QuickRep1.Print;

   GE4638R0.Close;
end;



procedure TGE4638S0.RadioGroup1Click(Sender: TObject);
begin
  Panel2.Visible := (RadioGroup1.ItemIndex = 1);
  if Panel2.Visible = false then
    begin
    Edit1.Text := '';
    Edit2.Text := '';
    end;
end;

procedure TGE4638S0.FormShow(Sender: TObject);
begin
  Panel2.Visible := false;
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

end.
