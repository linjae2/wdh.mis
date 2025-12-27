//--------------------------------------------------------------------------------//
//  Form Id     : GE4609S0
//  Description : 계정별 불출 부서 현황
//  Remark      :특별한 주의 사항 및 프로그램의 주요 변천사항(log)을 기술
//  DATE        : 1999, 2, 26
//  AUTHOR      : 강 윤 덕
//--------------------------------------------------------------------------------//
unit GE4609T0;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, ComCtrls, DBCtrls, Grids, DBGrids, Db, DBTables, ExtCtrls,
  Buttons, Mask, ADODB, ShellAPI;

type
  TGE4609S0 = class(TForm)
    Panel7: TPanel;
    Panel1: TPanel;
    BitBtn9: TBitBtn;
    BitBtn2: TBitBtn;
    Bbt_Preview: TBitBtn;
    DTP_F: TDateTimePicker;
    DTP_T: TDateTimePicker;
    Label1: TLabel;
    RadioGroup1: TRadioGroup;
    Label11: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label13: TLabel;
    DBLCBx_ACCT_F: TDBLookupComboBox;
    DBLCBx_ACCT_T: TDBLookupComboBox;
    combx_MgtDept: TComboBox;
    stx_MgtDeptNm: TStaticText;
    Bbt_Excel: TBitBtn;
    Memo1: TMemo;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure BitBtn1Click(Sender: TObject);
    procedure Bbt_PreviewClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure combx_MgtDeptClick(Sender: TObject);
    procedure combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GE4609S0: TGE4609S0;

implementation

uses GE4609B0, DBT1, DBT9, GEFunc, DBT0, GEWait; //GE4601B0,

{$R *.DFM}


{==============================================================================
   함수이름 : FormClose
   함수설명 : 화면을 Close할때 사용하던 자원을 반납함
   수정이력 : 수정일자 : 1999, 7, 20
              수 정 자 : 박 선 미
              수정내역 :
 ==============================================================================}
procedure TGE4609S0.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
  GE4609S0 := nil;
end;

procedure TGE4609S0.BitBtn1Click(Sender: TObject);
begin
  release;
  GE4609S0 := nil;
end;

procedure TGE4609S0.Bbt_PreviewClick(Sender: TObject);
var
Sum_Index, sum_mony : String;
sXLS : String;
begin

  //IF (DBLCBx_ACCT_F.Text <> '') AND (DBLCBx_ACCT_T.TEXT = '') THEN
   //  BEGIN
   //  DBLCBx_ACCT_T.TEXT  := DBLCBx_ACCT_F.Text;
   //  END;

  ShowWait(1);
  Application.ProcessMessages;

  GE4609R0 := TGE4609R0.Create(Application);
  with GE4609R0 do
  begin
    CDSet_OutDept.Active := False;
    with CDSet_OutDept.SQL do begin
    	Clear;
      BeginUpdate;
      ADD('SELECT   /*+rule*/                                                                                                                    ');
      ADD('     C.ACCT_CD          ACCT_CD,                                                                                                      ');
      ADD('     E.ACCT_NM          ACCT_NM,                                                                                                      ');
      ADD('     B.RECE_DEPT_CD     RECE_DEPT_CD,                                                                                                 ');
      ADD('     F.DEPT_NM          DEPT_NM,                                                                                                      ');
      ADD('     SUM(isnull(CASE WHEN B.TOUT_CLS=''C'' THEN 0 ELSE A.QTY END, 0)) OUT_QTY,                                                        ');
      ADD('     ROUND(SUM(isnull(CASE WHEN B.TOUT_CLS=''C'' THEN 0 ELSE (A.QTY * floor(D.AVE_PRC)) END, 0)),0) OUTSUM_MONY,                      ');
      ADD('     SUM(isnull(CASE WHEN B.TOUT_CLS=''C'' THEN A.QTY ELSE 0 END, 0)) BACK_QTY,                                                       ');
      ADD('     ROUND(SUM(isnull(CASE WHEN B.TOUT_CLS=''C'' THEN (A.QTY * floor(D.AVE_PRC)) ELSE 0 END, 0)),0) BACK_MONY                         ');
      ADD('FROM GEMDPODT A, GEMDPOCT B, GEMTCDIT C, GCCACCTT E, CCDEPART F, GEMAVPRT D                                                           ');
      ADD('WHERE A.TOUT_CLS     = B.TOUT_CLS                                                                                                     ');
      ADD('  AND A.DEPT_CD      = B.DEPT_CD                                                                                                      ');
      ADD('  AND A.YR           = B.YR                                                                                                           ');
      ADD('  AND A.SEQ          = B.SEQ                                                                                                          ');
      ADD('  AND A.ASSET_CLS    = C.ASSET_CLS                                                                                                    ');
      ADD('  AND A.MTR_CD       = C.MTR_CD                                                                                                       ');
      ADD('  AND A.MTR_SUBCD    = C.MTR_SUBCD                                                                                                    ');
      ADD('  AND C.BUY_REQ_YN   = ''Y''                                                                                                          ');
//2005-01-04
//    ADD('  And B.RECE_DEPT_CD *= F.DEPT_CD                                                                                                     ');
      ADD('  AND B.RECE_DEPT_CD = F.DEPT_CD                                                                                                      ');
      ADD('  AND C.ACCT_CD      = E.ACCT_CD                                                                                                      ');
      ADD('  AND A.DEPT_CD      = '''+combx_MgtDept.TEXT+'''                                                                                     ');
      ADD('  AND B.TOUT_DTE  BETWEEN '''+FormatDateTime('YYYY-MM-DD', DTP_F.Date)+''' AND '''+FormatDateTime('YYYY-MM-DD', DTP_T.Date)+'''       ');
      ADD('  AND D.OCC_DTE      = B.TOUT_DTE                                                                                                     ');
      ADD('  AND D.ASSET_CLS    = C.ASSET_CLS                                                                                                    ');
      ADD('  AND D.MTR_CD       = C.MTR_CD                                                                                                       ');
      ADD('  AND D.MTR_SUBCD    = C.MTR_SUBCD                                                                                                    ');
      ADD('  AND C.ACCT_CD between isnull(rtrim('''+DBLCBx_ACCT_F.Text+'''), C.ACCT_CD) and isnull(rtrim('''+DBLCBx_ACCT_T.Text+'''), C.ACCT_CD) ');
      ADD('GROUP BY C.ACCT_CD, E.ACCT_NM, B.RECE_DEPT_CD, F.DEPT_NM                                                                              ');
      Memo1.Text := Text;
      EndUpdate;
    end;
{   EP_OutDept.SelectRPC.Params.ParamByName('I_DEPT_CD').value  := combx_MgtDept.TEXT;
    EP_OutDept.SelectRPC.Params.ParamByName('TOUT_DTE_F').value := FormatDateTime('YYYY-MM-DD', DTP_F.Date);
    EP_OutDept.SelectRPC.Params.ParamByName('TOUT_DTE_T').value := FormatDateTime('YYYY-MM-DD', DTP_T.Date);//DateToStr(IncMonth(DTP_T.Date,1));
    EP_OutDept.SelectRPC.Params.ParamByName('ACCT_CD_F').value  := DBLCBx_ACCT_F.Text;
    EP_OutDept.SelectRPC.Params.ParamByName('ACCT_CD_T').value  := DBLCBx_ACCT_T.Text;
    }
    CDSet_OutDept.Active := True;


    // 출력순서 정하기 order by
    case RadioGroup1.ItemIndex of
      0 : begin
//          CDSet_OutDept.IndexFieldNames := 'ACCT_CD;RECE_DEPT_CD';
          end;
      1 : begin
//          CDSet_OutDept.AddIndex(Sum_Index, 'ACCT_CD;OUTSUM_MONY', [ixDescending]); // 금액을 내림차순으로 정렬
          end;
    end;
  end;

  HideWait;
  if TBitBtn(Sender).Name = 'Bbt_Excel' then
  begin{ 엑셀저장버튼클릭시... }
     AddTitle(GE4609R0.CDSet_OutDept);

     sXLS := '계정별 불출부서현황 출력';

     PutData(GE4609R0.CDSet_OutDept, sXLS);
     if MessageDlg('실행하시겠습니까?', mtConfirmation, [mbYes, mbNo], 0) = mrYES then
         ShellExecute(handle, PChar('OPEN'), PChar(sXLS + '.xls'), '', '', SW_SHOW );
   end
  else if TBitBtn(Sender).Name = 'Bbt_Preview' then     // 미리보기 버튼 클릭...
     GE4609R0.QuickRep1.PreviewModal
  else
     GE4609R0.QuickRep1.Print;

  GE4609R0.Close;
end;

procedure TGE4609S0.FormCreate(Sender: TObject);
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

procedure TGE4609S0.combx_MgtDeptClick(Sender: TObject);
begin
  if combx_MgtDept.Text = '' then exit;
  with DM9 do
    begin
      ADOQuery1.Active := False;
      ADOQuery1.Parameters.ParamByName('DEPTCD').value := combx_MgtDept.Text;
      ADOQuery1.Active := True;
      stx_MgtDeptNm.Caption := ADOQuery1.FieldByName('DEPT_NM').AsString;
    end;

  with DM1 do
    begin
      CDSet_ACCT_CD.Active := False;
      CDSet_ACCT_CD.Parameters.ParamByName('I_MGT_DEPT_CD').value := combx_MgtDept.Text;
      CDSet_ACCT_CD.Parameters.ParamByName('I_ASSET_CLS').value   := '';  //2005-02-14
      CDSet_ACCT_CD.Active := True;
    end;
end;

procedure TGE4609S0.combx_MgtDeptKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then combx_MgtDeptClick(Sender);
end;


procedure TGE4609S0.FormShow(Sender: TObject);
begin
  DTP_F.Date := date;
  DTP_T.Date := date;
end;

procedure TGE4609S0.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_F12 then
  begin
    if Memo1.Visible then Memo1.Visible := False
    else Memo1.Visible := True;
  end;
end;

end.
