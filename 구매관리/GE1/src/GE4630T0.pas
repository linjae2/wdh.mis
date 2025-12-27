{=============================================================================
   화일이름 : GE4630T0.PAS
   작 성 일 : 1998년 11월 30일
   작 성 자 : 김태훈
   화일설명 : 구매/재고 재고 출력관리 계정별 불출부서 현황(1)
   수정이력 : 수정일자 : 1999.7.20
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}
unit GE4630T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ShellAPI;

type
  TGE4630S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    Label13: TLabel;
    combx_MgtDept: TComboBox;
    DTP_F: TDateTimePicker;
    stx_MgtDeptNm: TStaticText;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    RadioGroup1: TRadioGroup;
    Label2: TLabel;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    BitBtn9: TBitBtn;
    Bbt_Excel: TBitBtn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4630S0: TGE4630S0;

implementation

uses GE4630B0, DBT9, GEFunc, DBT1, GEWait;



{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 :
              수 정 자 :
              수정내역 :
 ==============================================================================}
procedure TGE4630S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   Action := caFree;
end;

procedure TGE4630S0.BitBtn1Click(Sender: TObject);
begin
   release;
   GE4630S0 := nil;
end;

procedure TGE4630S0.Bbt_PreviewClick(Sender: TObject);
var
   Sum_Index, sum_mony, sXLS : String;
begin
  ShowWait(1);
  Application.ProcessMessages;

  GE4630R0 := TGE4630R0.Create(Application);
  with GE4630R0 do begin
    CDSet_PHM.Active := False;
    with CDSet_PHM.SQL do begin
    	Clear;
      //2005-01-03 
      ADD('select                                                                                           ');
      ADD('    B.RECE_DEPT_CD                      RECE_DEPT_CD,                                   ');
      ADD('    F.DEPT_NM                           DEPT_NM,                                        ');
      ADD('    SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN 0 ELSE (CASE WHEN C.ACCT_CD=''11311'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) END) AA_OUT,   ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN 0 ELSE (CASE WHEN C.ACCT_CD=''11312'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) END) BB_OUT,   ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN 0 ELSE (CASE WHEN C.ACCT_CD=''11313'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) END) CC_OUT,   ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN 0 ELSE (CASE WHEN C.ACCT_CD=''11314'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) END) DD_OUT,   ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN 0 ELSE (CASE WHEN C.ACCT_CD=''11315'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) END) EE_OUT,   ');
      ADD('    SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN (CASE WHEN C.ACCT_CD=''11311'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) ELSE 0 END) AA_BACK,  ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN (CASE WHEN C.ACCT_CD=''11312'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) ELSE 0 END) BB_BACK,  ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN (CASE WHEN C.ACCT_CD=''11313'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) ELSE 0 END) CC_BACK,  ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN (CASE WHEN C.ACCT_CD=''11314'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) ELSE 0 END) DD_BACK,  ');
      ADD('	   SUM(  CASE WHEN B.TOUT_CLS=''C'' THEN (CASE WHEN C.ACCT_CD=''11315'' THEN ROUND(A.QTY*D.AVE_PRC,0) ELSE 0 END) ELSE 0 END) EE_BACK,  ');          
      ADD('	   SUM(case when B.TOUT_CLS=''C'' then -1*round(A.QTY*D.AVE_PRC,0) else round(A.QTY*D.AVE_PRC,0) end) SUM_MONY   ');
      ADD('  from                                                                                           ');
      ADD('	GEMDPODT A, GEMDPOCT B, GEMTCDIT C, CCDEPART F, GEMAVPRT D                                      ');
      ADD('  Where A.TOUT_CLS   = B.TOUT_CLS                                                                ');
      ADD('   And  A.DEPT_CD    = B.DEPT_CD                                                                 ');
      ADD('   And  A.YR         = B.YR                                                                      ');
      ADD('   And  A.SEQ        = B.SEQ                                                                     ');
      ADD('   And  A.ASSET_CLS  = C.ASSET_CLS                                                               ');
      ADD('   And  A.MTR_CD     = C.MTR_CD                                                                  ');
      ADD('   And  A.MTR_SUBCD  = C.MTR_SUBCD                                                               ');
      ADD('   And  C.BUY_REQ_YN = ''Y''                                                                       ');
      ADD('   And  B.RECE_DEPT_CD = F.DEPT_CD                                                               ');

      ADD('   And  D.ASSET_CLS  = C.ASSET_CLS                                                               ');
      ADD('   And  D.MTR_CD     = C.MTR_CD                                                                  ');
      ADD('   And  D.MTR_SUBCD  = C.MTR_SUBCD                                                               ');
      ADD('   And  D.OCC_DTE    = B.TOUT_DTE                                                                ');

      ADD('   AND  A.DEPT_CD  = '''+combx_MgtDept.TEXT+'''                                                                  ');
      ADD('   And  B.TOUT_DTE  BETWEEN '''+FormatDateTime('yyyy-mm', DTP_F.Date)+'''||''-01'' AND '''+FormatDateTime('yyyy-mm', DTP_T.Date)+'''||''-31'' ');
      ADD('   GROUP BY B.RECE_DEPT_CD, F.DEPT_NM                                                            ');
      case RadioGroup1.ItemIndex of
        0 : ADD(' order by RECE_DEPT_CD        ');
        1 : ADD(' order by  SUM_MONY    '); // 금액을 내림차순으로 정렬
      end;
    end;
    CDSet_PHM.Active := True;
  end;
  HideWait;

  // 미리보기 버튼 클릭...
  if TBitBtn(Sender).Name = 'Bbt_Excel' then
  begin{ 엑셀저장버튼클릭시... }
     AddTitle(GE4630R0.CDSET_PHM);

     sXLS := '계정별 불출부서현황 출력(약제부)';

     PutData(GE4630R0.CDSET_PHM, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
  end
  else if TBitBtn(Sender).Name = 'Bbt_Preview' then GE4630R0.QuickRep1.PreviewModal
                                          else GE4630R0.QuickRep1.Print;

  GE4630R0.Close;
end;



procedure TGE4630S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4630S0.FormCreate(Sender: TObject);
begin
  with DM1.CDSet_onlymgtdept do begin
    if not(Active) then Open;

    First;
    while not EOF do begin
      combx_MgtDept.Items.Add(FieldbyName('MGT_DEPT_CD').AsString); // 관리부서코드
      Next;
    end;
  end;

  combx_MgtDept.Text := s_DeptCD;
  combx_MgtDeptClick(sender);  
end;

procedure TGE4630S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;

   with DM1 do begin
     CDSet_Eqal.Active := False;
     CDSet_Eqal.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
     CDSet_Eqal.Active := True;

     stx_MgtDeptNm.Caption := CDSet_Eqal.FieldByName('DEPT_NM').AsString;
   end;

end;

procedure TGE4630S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then combx_MgtDeptClick(Sender);
end;

procedure TGE4630S0.FormDestroy(Sender: TObject);
begin
  GE4630S0 := nil;
end;

end.
