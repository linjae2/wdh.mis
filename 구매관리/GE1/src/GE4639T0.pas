{==============================================================================
   화일이름 : GE4639S0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고출력관리 방사선과 부서별 진료재료 사용현황
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
unit GE4639T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask;
                                                              
type
  TGE4639S0 = class(TForm)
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
    RadioGroup2: TRadioGroup;
    Label7: TLabel;
    Panel3: TPanel;
    Label3: TLabel;
    Edit1: TEdit;
    Label6: TLabel;
    Edit2: TEdit;
    Panel4: TPanel;
    Label4: TLabel;
    Edit3: TEdit;
    Label5: TLabel;
    Edit4: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4639S0: TGE4639S0;

implementation

uses GE4639B0, DBT9, GeFunc, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4639S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4639S0 := nil;
end;

procedure TGE4639S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4639S0 := nil;
end;

procedure TGE4639S0.Bbt_PreviewClick(Sender: TObject);
begin

  ShowWait(1);
  Application.ProcessMessages;

  if (Edit1.Text <> '') and (Edit2.Text = '' ) then Edit2.Text := Edit1.Text;
  if (Edit3.Text <> '') and (Edit4.Text = '' ) then Edit4.Text := Edit3.Text;

  GE4639R0 := TGE4639R0.Create(Application);
  with GE4639R0 do begin
    CDSet_4639.Active := False;
    with CDSet_4639.SQL do begin
    	Clear;
      ADD('select                                                               ');
      ADD('       A.ASSET_CLS                ASSET_CLS,                         ');
      ADD('     	A.MTR_CD                   MTR_CD,                            ');
      ADD('     	A.MTR_SUBCD                MTR_SUBCD,                         ');
      ADD('     	B.RECE_DEPT_CD             RECE_DEPT_CD,                      ');
      ADD('     	MAX(E.DEPT_NM)             DEPT_NM,                           ');
      ADD('     	MAX(C.MTR_NM_KOR)          MTR_NM_KOR,                        ');
      ADD('     	MAX(C.MTR_NM_ENG2)         MTR_NM_ENG2,                       ');
      ADD('     	MAX(C.SZ)                  SZ,                                ');
      ADD('     	MAX(isnull(A.AVE_PRC,0))      AVE_PRC,                        ');
      ADD('     	SUM(isnull(A.QTY,0))          QTY,                            ');
      ADD('     	SUM(isnull(A.TOUT_MONY,0))	   MONY                           ');
      ADD('   from GEMDPODT A, GEMDPOCT B, GEMTCDIT C, CCDEPART E               ');
      ADD('  Where A.TOUT_CLS     = B.TOUT_CLS                                  ');
      ADD('   And  A.DEPT_CD      = B.DEPT_CD                                   ');
      ADD('   And  A.YR           = B.YR                                        ');
      ADD('   And  A.SEQ          = B.SEQ                                       ');
      ADD('   And  A.ASSET_CLS    = C.ASSET_CLS                                 ');
      ADD('   And  A.MTR_CD       = C.MTR_CD                                    ');
      ADD('   And  A.MTR_SUBCD    = C.MTR_SUBCD                                 ');
      ADD('   And  C.BUY_REQ_YN   = ''Y''                                       ');
      ADD('   AND  B.RECE_DEPT_CD *= E.DEPT_CD                                  ');
      ADD('   AND  C.MGT_DEPT = '''+combx_MgtDept.Text+'''                      ');
      ADD('   And  B.TOUT_DTE between '''+FormatDateTime('yyyy-mm-dd', DTP_F.Date)+''' and '''+FormatDateTime('yyyy-mm-dd', DTP_T.Date)+'''     ');
      if (Trim(Edit1.Text) <> '') and (Trim(Edit2.Text) <> '') then
	      ADD('   And  C.MTR_CD between isnull('''+Edit1.Text+''', C.MTR_CD) and isnull('''+Edit2.Text+''', C.MTR_CD)                      ');
      if (Trim(Edit3.Text) <> '') and (Trim(Edit4.Text) <> '') then
	      ADD('   And  B.RECE_DEPT_CD between isnull('''+Edit3.Text+''', B.RECE_DEPT_CD) and isnull('''+Edit4.Text+''', B.RECE_DEPT_CD) ');
      ADD('  GROUP BY B.RECE_DEPT_CD, A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD                                                 ');
      ADD('  order by RECE_DEPT_CD, MTR_CD  							       ');
//      ParamByName('I_DEPT_CD').value       := combx_MgtDept.Text;
//      ParamByName('PUTIN_DTE_F').value     := FormatDateTime('yyyy-mm-dd', DTP_F.Date);
//      ParamByName('PUTIN_DTE_T').value     := FormatDateTime('yyyy-mm-dd', DTP_T.Date);
//      ParamByName('MTR_CD_F').value        := Edit1.Text;
//      ParamByName('MTR_CD_T').value        := Edit2.Text;
//      ParamByName('RECE_DEPT_CD_F').value  := Edit3.Text;
//      ParamByName('RECE_DEPT_CD_T').value  := Edit4.Text;
    end;
    CDSet_4639.Active := True;
//    CDSet_4639.IndexFieldNames := 'RECE_DEPT_CD;MTR_CD';
  end;

  HideWait;

  // 미리보기 버튼 클릭...
  if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4639R0.QuickRep1.PreviewModal
                                          else GE4639R0.QuickRep1.Print;

  GE4639R0.Close;
end;


procedure TGE4639S0.RadioGroup1Click(Sender: TObject);
begin
  if RadioGroup1.ItemIndex = 0 THEN begin
     Edit1.Text := '6010001';
     Edit2.Text := '6139999';
    end
  else begin
     Edit1.Text := '6140001';
     Edit2.Text := '6999999';
    end;
end;

procedure TGE4639S0.FormShow(Sender: TObject);
begin
  Panel4.Visible := false;
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4639S0.RadioGroup2Click(Sender: TObject);
begin
  Panel4.Visible := (RadioGroup2.ItemIndex = 1);
  if Panel4.Visible = false then
    begin
    Edit3.Text := '';
    Edit4.Text := '';
    end;

end;

end.
