{==============================================================================
   화일이름 : GE4640S0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고출력관리 방사선실별 진료재료 사용현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4640T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask,   ComObj;

type
  TGE4640S0 = class(TForm)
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
    Label2: TLabel;
    Label11: TLabel;
    RadioGroup1: TRadioGroup;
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
  GE4640S0: TGE4640S0;

implementation

uses GE4640B0, GeFunc, GEWait;

{$R *.DFM}

{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}







procedure TGE4640S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4640S0 := nil;
end;


procedure TGE4640S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4640S0 := nil;
end;


procedure TGE4640S0.Bbt_PreviewClick(Sender: TObject);
begin
  ShowWait(1);
  Application.ProcessMessages;

  IF (Edit1.Text <> '') AND (Edit2.Text = '' ) THEN Edit2.Text := Edit1.Text;

  GE4640R0 := TGE4640R0.Create(Application);
  with GE4640R0 do
  begin
    CDSet_4640.Filtered := False;
    CDSet_4640.Active := False;
    with CDSet_4640.SQL do
    begin
    	Clear;
      ADD('select                                                                                                ');
      ADD('         C.ASSET_CLS             C_ASSET_CLS,                                                         ');
      ADD('         C.MTR_CD                C_MTR_CD,                                                            ');
      ADD('         C.MTR_SUBCD             C_MTR_SUBCD,                                                         ');
      ADD('         C.MTR_NM_KOR            C_MTR_NM_KOR,                                                        ');
      ADD('         C.MTR_NM_ENG2           C_MTR_NM_ENG2,                                                       ');
      ADD('         C.LST_PRC               C_LST_PRC,                                                           ');
      ADD('         C.SZ                    C_SZ,                                                                ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DG00'' then A.TOUT_MONY else null end),0)),0) A1,  ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DO00'' then A.TOUT_MONY else null end),0)),0) A2,  ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DE00'' then A.TOUT_MONY else null end),0)),0) A3,  ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DF00'' then A.TOUT_MONY else null end),0)),0) A4,  ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DA00'' then A.TOUT_MONY else null end),0)),0) A5,  ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DU00'' then A.TOUT_MONY else null end),0)),0) A6,  ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DC00'' then A.TOUT_MONY else null end),0)),0) A7,  ');
      ADD('      isnull(SUM(round((case when B.RECE_DEPT_CD=''DM00'' then A.TOUT_MONY else null end),0)),0) A8,	 ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DG00'' then isnull(A.QTY,0) else null end),0) B1,         ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DO00'' then isnull(A.QTY,0) else null end),0) B2,         ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DE00'' then isnull(A.QTY,0) else null end),0) B3,         ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DF00'' then isnull(A.QTY,0) else null end),0) B4,         ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DA00'' then isnull(A.QTY,0) else null end),0) B5,         ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DU00'' then isnull(A.QTY,0) else null end),0) B6,         ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DC00'' then isnull(A.QTY,0) else null end),0) B7,         ');
      ADD('      isnull(SUM(case when B.RECE_DEPT_CD=''DM00'' then isnull(A.QTY,0) else null end),0) B8,         ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DG00'' then isnull(A.QTY,0) else null end),0)             ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DO00'' then isnull(A.QTY,0) else null end),0)             ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DE00'' then isnull(A.QTY,0) else null end),0)             ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DF00'' then isnull(A.QTY,0) else null end),0)             ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DA00'' then isnull(A.QTY,0) else null end),0)             ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DU00'' then isnull(A.QTY,0) else null end),0)             ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DC00'' then isnull(A.QTY,0) else null end),0)             ');
      ADD('     +isnull(SUM(case when B.RECE_DEPT_CD=''DM00'' then isnull(A.QTY,0) else null end),0) zero        ');
      ADD('  from                                                                                                ');
      ADD('	GEMDPODT A, GEMDPOCT B, GEMTCDIT C                                                                   ');
      ADD('  Where A.TOUT_CLS   = B.TOUT_CLS                                                                     ');
      ADD('   And  A.DEPT_CD    = B.DEPT_CD                                                                      ');
      ADD('   And  A.YR         = B.YR                                                                           ');
      ADD('   And  A.SEQ        = B.SEQ                                                                          ');
      ADD('   And  A.ASSET_CLS  = C.ASSET_CLS                                                                    ');
      ADD('   And  A.MTR_CD     = C.MTR_CD                                                                       ');
      ADD('   And  A.MTR_SUBCD  = C.MTR_SUBCD                                                                    ');
      ADD('   And  C.BUY_REQ_YN = ''Y''                                                                          ');
      ADD('   AND  A.DEPT_CD = '''+Trim(combx_MgtDept.Text)+'''                                                  ');
      ADD('   And  B.TOUT_DTE  BETWEEN '''+FormatDateTime('yyyy-mm-dd',DTP_F.Date)+''' AND '''+FormatDateTime('yyyy-mm-dd',DTP_T.Date)+'''               ');
      if (Trim(Edit1.Text) <> '') and (Trim(Edit2.Text) <> '') then
	      ADD('   And  C.MTR_CD BETWEEN isnull('''+Edit1.Text+''', C.MTR_CD) AND isnull('''+Edit2.Text+''', C.MTR_CD)                ');
      ADD('   GROUP BY C.ASSET_CLS, C.MTR_CD, C.MTR_SUBCD, C.MTR_NM_KOR, C.MTR_NM_ENG2, C.LST_PRC, C.SZ          ');
      ADD('   ORDER BY C.MTR_CD       ');
//      ParamByName('I_DEPT_CD').value     := combx_MgtDept.Text;
//      ParamByName('PUTIN_DTE_F').value   := FormatDateTime('yyyy-mm-dd',DTP_F.Date);
//      ParamByName('PUTIN_DTE_T').value   := FormatDateTime('yyyy-mm-dd',DTP_T.Date);
//      ParamByName('MTR_CD_F').value      := Edit1.Text;
//      ParamByName('MTR_CD_T').value      := Edit2.Text;
    end;
    CDSet_4640.Active := True;
    CDSet_4640.First;
//    showmessage(CDSet_4640.Fields[3].AsString);


    CDSet_4640.Filter := 'zero > 0';
    CDSet_4640.Filtered := True;
  end;

  HideWait;

  if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4640R0.QuickRep1.PreviewModal
  else
     GE4640R0.QuickRep1.Print;

  GE4640R0.Close;
end;



procedure TGE4640S0.RadioGroup1Click(Sender: TObject);
begin
  Panel2.Visible := (RadioGroup1.ItemIndex = 1);
  if Panel2.Visible = false then
    begin
    Edit1.Text := '';
    Edit2.Text := '';
    end;
end;


procedure TGE4640S0.FormShow(Sender: TObject);
begin
  Panel2.Visible := false;
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

end.
