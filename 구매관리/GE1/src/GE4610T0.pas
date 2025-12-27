{==============================================================================
   화일이름 : GE4610T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 출력관리 물품별 수령부서 명세
   수정이력 : 수정일자 : 1999.7.22
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}
unit GE4610T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ShellAPI;

type
  TGE4610S0 = class(TForm)
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    Panel7: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    combx_MgtDept: TComboBox;
    DTP_F: TDateTimePicker;
    stx_MgtDeptNm: TStaticText;
    Label2: TLabel;
    RadioGroup1: TRadioGroup;
    DTP_T: TDateTimePicker;
    Label4: TLabel;
    Panel2: TPanel;
    Label3: TLabel;
    Edit1: TEdit;
    Label1: TLabel;
    Edit2: TEdit;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure RadioGroup1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4610S0: TGE4610S0;

implementation

uses GE4610B0, GEFunc, DBT9, DBT1, GEWait;

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4610S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
   GE4610S0 := nil;
end;

procedure TGE4610S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4610S0 := nil;
end;

procedure TGE4610S0.Bbt_PreviewClick(Sender: TObject);
var sXLS :String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  if (EDIT1.TEXT <> '') and (EDIT2.TEXT = '' ) then begin
      EDIT2.TEXT := EDIT1.TEXT;
  end;


  GE4610R0 := TGE4610R0.Create(Application);
  with GE4610R0 do begin
     CDSet_OUT.Active := False;
     with CDSet_OUT.SQL do begin
        Clear;
      ADD('select                                                                  ');
      ADD('     C.RECE_DEPT_CD                                    RECE_DEPT_CD,    ');
      ADD('     D.DEPT_NM                                         DEPT_NM,         ');
      ADD('     A.ASSET_CLS                                       ASSET_CLS,       ');
      ADD('     A.MTR_CD                                          MTR_CD,          ');
      ADD('     A.MTR_SUBCD                                       MTR_SUBCD,       ');
      ADD('     B.TOUT_CLS||''-''||B.DEPT_CD||''-''||B.YR||''-''||convert(char, B.SEQ) OUT_NO,          ');
      ADD('     C.TOUT_DTE                                        TOUT_DTE,        ');
      ADD('     A.MTR_NM_KOR                                      MTR_NM_KOR,      ');
      ADD('     A.MTR_NM_ENG2                                     MTR_NM_ENG2,     ');
      ADD('     A.SZ                                              SZ,              ');
      ADD('     A.UNT                                             UNT,             ');
      ADD('     isnull(E.AVE_PRC,0)                               AVE_PRC,   ');
      ADD('     isnull(B.QTY,0)                                   QTY,       ');
      ADD('     round(B.QTY*E.AVE_PRC,0)                          MONY       ');
      ADD('from                                                                    ');
      ADD('  (SELECT                                                               ');
      ADD('    ASSET_CLS, MTR_CD, MTR_SUBCD, MTR_NM_KOR, MTR_NM_ENG2, SZ, UNT      ');
      ADD('     FROM GEMTCDIT                                                        ');
      ADD('   WHERE MTR_CD between isnull(rtrim('''+edit1.Text+'''),MTR_CD)          ');
      ADD('                    and isnull(rtrim('''+edit2.text+'''),MTR_CD)          ');
      ADD('     And BUY_REQ_YN = ''Y''                                               ');
      ADD('  ) A,                                                                  ');
      ADD('  GEMDPODT B,                                                           ');
      ADD('  GEMDPOCT C, GEMAVPRT E,                                               ');
      ADD('  CCDEPART D                                                            ');
      ADD('Where A.ASSET_CLS  = B.ASSET_CLS                                      ');
      ADD('  And A.MTR_CD     = B.MTR_CD                                         ');
      ADD('  And A.MTR_SUBCD  = B.MTR_SUBCD                                      ');
      ADD('  AND B.DEPT_CD    = '''+combx_MgtDept.Text+'''                       ');
      ADD('  AND B.TOUT_CLS   = C.TOUT_CLS                                       ');
      ADD('  And B.DEPT_CD    = C.DEPT_CD                                        ');
      ADD('  And B.YR         = C.YR                                             ');
      ADD('  And B.SEQ        = C.SEQ                                            ');
      ADD('  And E.ASSET_CLS  = B.ASSET_CLS                                      ');
      ADD('  And E.MTR_CD     = B.MTR_CD                                         ');
      ADD('  And E.MTR_SUBCD  = B.MTR_SUBCD                                      ');
      ADD('  And E.OCC_DTE    = C.TOUT_DTE                                       ');
      ADD('  and C.RECE_DEPT_CD = D.DEPT_CD                                        ');
      ADD('  And C.TOUT_DTE BETWEEN '''+FormatDateTime('yyyy-mm',DTP_F.Date)+'''||''-01''   ');
      ADD('                     and '''+FormatDateTime('yyyy-mm',DTP_T.Date)+'''||''-31''    ');
      ADD(' ORDER BY A.ASSET_CLS, A.MTR_CD, A.MTR_SUBCD, C.RECE_DEPT_CD, C.TOUT_DTE                           ');

     end;
     CDSet_OUT.Active := True;
  end;

  HideWait;


  if TBitBtn(Sender).Name = 'Bbt_Excel' then
  begin{ 엑셀저장버튼클릭시... }
     AddTitle(GE4610R0.CDSet_OUT);

     sXLS := '물품별 수령부서 명세 출력';

     PutData(GE4610R0.CDSet_OUT, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
  end
  else if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4610R0.QuickRep1.PreviewModal
  else
     GE4610R0.QuickRep1.Print;

   GE4610R0.Close;
end;




procedure TGE4610S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

   with DM9 do
   begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;
     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;
end;

procedure TGE4610S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4610S0.FormCreate(Sender: TObject);
begin
  with DM9.CDSet_onlymgtdept do
  begin
    if not(Active) then Open;
    First;
    while not EOF do
    begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);  
end;

procedure TGE4610S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4610S0.RadioGroup1Click(Sender: TObject);
begin
  Panel2.Visible := (RadioGroup1.ItemIndex = 0 );
  IF RadioGroup1.ItemIndex = 1 THEN
     BEGIN
     EDIT1.TEXT := '';
     EDIT2.TEXT := '';
     END
  ELSE
     EDIT1.SETFOCUS;   
end;

end.
